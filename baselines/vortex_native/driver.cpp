#include <vortex2.h>
#include <VX_types.h>
#include <algorithm>
#include <chrono>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

#ifdef WORKLOAD_GEMM
#include <dxa.h>
#include <tensor_cfg.h>
#include "common.h"
#else
#include "abi.h"
#endif

static void check(int result) {
  if (result != VX_SUCCESS)
    throw std::runtime_error(vx_result_string(static_cast<vx_result_t>(result)));
}

static std::vector<char> read_input(const std::string& path, size_t bytes) {
  std::ifstream file(path, std::ios::binary | std::ios::ate);
  if (!file || file.tellg() != std::streampos(bytes))
    throw std::runtime_error("input size mismatch: " + path);
  file.seekg(0);
  std::vector<char> values(bytes);
  if (!file.read(values.data(), bytes)) throw std::runtime_error("read failed: " + path);
  return values;
}

struct Session {
  vx_device_h device = nullptr;
  vx_queue_h queue = nullptr;
  vx_module_h module = nullptr;
  std::vector<vx_buffer_h> buffers;
  std::vector<vx_kernel_h> kernels;
  uint64_t cycles = 0, instructions = 0;

  explicit Session(const char* binary) {
    check(vx_device_open(0, &device));
    vx_queue_info_t info{sizeof(info), nullptr, VX_QUEUE_PRIORITY_NORMAL, 0};
    check(vx_queue_create(device, &info, &queue));
    check(vx_module_load_file(device, binary, &module));
  }

  ~Session() {
    for (auto kernel : kernels) vx_kernel_release(kernel);
    for (auto buffer : buffers) vx_buffer_release(buffer);
    if (module) vx_module_release(module);
    if (queue) vx_queue_release(queue);
    if (device) vx_device_release(device);
  }

  vx_buffer_h allocate(size_t bytes, uint32_t flags, uint64_t& address) {
    vx_buffer_h buffer = nullptr;
    check(vx_buffer_create(device, bytes, flags, &buffer));
    buffers.push_back(buffer);
    check(vx_buffer_address(buffer, &address));
    return buffer;
  }

  void upload(vx_buffer_h buffer, const std::vector<char>& values) {
    vx_event_h event = nullptr;
    check(vx_enqueue_write(queue, buffer, 0, values.data(), values.size(), 0, nullptr, &event));
    check(vx_event_wait_value(event, 1, VX_TIMEOUT_INFINITE));
    vx_event_release(event);
  }

  void launch(const char* name, vx_launch_info_t info) {
    vx_kernel_h kernel = nullptr;
    check(vx_module_get_kernel(module, name, &kernel));
    kernels.push_back(kernel);
    info.kernel = kernel;
    vx_event_h event = nullptr;
    check(vx_enqueue_launch(queue, &info, 0, nullptr, &event));
    check(vx_event_wait_value(event, 1, VX_TIMEOUT_INFINITE));
    vx_event_release(event);
    uint64_t cycle_count = 0, instruction_count = 0;
    check(vx_device_mpm_query(device, 0, VX_CSR_MCYCLE, 0, &cycle_count));
    check(vx_device_mpm_query(device, 0, VX_CSR_MINSTRET, 0, &instruction_count));
    // SimX resets counters per launch; sum each stage after waiting for it.
    cycles += cycle_count;
    instructions += instruction_count;
    std::cout << "STAGE " << name << " cycles=" << cycle_count << '\n';
  }

  void download(vx_buffer_h buffer, const char* path, size_t count) {
    std::vector<float> result(count);
    vx_event_h event = nullptr;
    check(vx_enqueue_read(queue, result.data(), buffer, 0, count * sizeof(float),
                          0, nullptr, &event));
    check(vx_event_wait_value(event, 1, VX_TIMEOUT_INFINITE));
    vx_event_release(event);
    std::ofstream file(path, std::ios::binary);
    if (!file.write(reinterpret_cast<const char*>(result.data()), count * sizeof(float)))
      throw std::runtime_error("output write failed");
  }
};

int main(int argc, char** argv) {
  try {
    if (argc < 7) throw std::runtime_error("usage: driver kernel input_dir output dims...");
    const std::string input = argv[2];
    Session session(argv[1]);
    vx_launch_info_t launch{};
    launch.struct_size = sizeof(launch);
    vx_buffer_h output = nullptr;
    size_t output_count = 0;
#ifdef WORKLOAD_GEMM
    using cfg = vortex::tensor::wgmma_config_t<VX_CFG_NUM_THREADS,
                  vortex::tensor::fp16, vortex::tensor::fp32, 8>;
    kernel_arg_t arg{};
    arg.M = std::stoul(argv[4]); arg.N = std::stoul(argv[5]); arg.K = std::stoul(argv[6]);
    uint64_t warps = 0, issue = 0, threads = 0;
    check(vx_device_query(session.device, VX_CAPS_NUM_WARPS, &warps));
    check(vx_device_query(session.device, VX_CAPS_ISSUE_WIDTH, &issue));
    check(vx_device_query(session.device, VX_CAPS_NUM_THREADS, &threads));
    if (warps != VX_CFG_NUM_WARPS || issue != VX_CFG_ISSUE_WIDTH || threads != VX_CFG_NUM_THREADS)
      throw std::runtime_error("runtime/application configuration mismatch");
    const uint32_t cta_m = issue * cfg::xtileM;
    arg.mc_group_size = warps / issue;
    if (arg.M % (cta_m * arg.mc_group_size) || arg.N % cfg::xtileN || arg.K % cfg::tileK)
      throw std::runtime_error("unsupported native multicast tile boundary");
    auto a = read_input(input+"/a.bin", size_t(arg.M)*arg.K*2);
    auto b = read_input(input+"/b.bin", size_t(arg.K)*arg.N*2);
    auto a_buffer = session.allocate(a.size(), VX_MEM_READ | VX_MEM_PHYS, arg.A_addr);
    auto b_buffer = session.allocate(b.size(), VX_MEM_READ | VX_MEM_PHYS, arg.B_addr);
    output_count = size_t(arg.M) * arg.N;
    output = session.allocate(output_count*4, VX_MEM_WRITE, arg.C_addr);
    session.upload(a_buffer, a); session.upload(b_buffer, b);
    check(vortex::dxa::program_2d(session.device, 0, arg.A_addr, arg.K, arg.M,
                                 arg.K*2, cfg::tileK, cta_m, 2));
    check(vortex::dxa::program_2d(session.device, 1, arg.B_addr, arg.N, arg.K,
                                 arg.N*2, cfg::xtileN, cfg::tileK, 2));
    check(vortex::dxa::set_layout(session.device, 1, vortex::dxa::Layout::BlockMajor, 2, 2));
    check(vortex::dxa::set_tile_geometry(session.device, 1, cfg::tcN, cfg::b_blk_k));
    launch.lmem_size = (cta_m + cfg::xtileN)*cfg::tileK*2;
    check(vortex::dxa::set_multicast(session.device, 1, launch.lmem_size));
    launch.args_host = &arg; launch.args_size = sizeof(arg); launch.ndim = 2;
    launch.grid_dim[0] = arg.N / cfg::xtileN; launch.grid_dim[1] = arg.M / cta_m;
    launch.block_dim[0] = issue * threads; launch.block_dim[1] = 1;
    launch.cluster_dim[0] = 1; launch.cluster_dim[1] = arg.mc_group_size;
    session.launch("main", launch);
#else
    if (argc != 8) throw std::runtime_error("attention expects B H S D");
    attention_args arg{};
    arg.B = std::stoul(argv[4]); arg.H = std::stoul(argv[5]);
    arg.S = std::stoul(argv[6]); arg.D = std::stoul(argv[7]);
    output_count = size_t(arg.B)*arg.H*arg.S*arg.D;
    auto q = read_input(input+"/q.bin", output_count*2);
    auto k = read_input(input+"/k.bin", output_count*2);
    auto v = read_input(input+"/v.bin", output_count*2);
    auto qb = session.allocate(q.size(), VX_MEM_READ, arg.Q);
    auto kb = session.allocate(k.size(), VX_MEM_READ, arg.K);
    auto vb = session.allocate(v.size(), VX_MEM_READ, arg.V);
    session.upload(qb, q); session.upload(kb, k); session.upload(vb, v);
    size_t score_count = size_t(arg.B)*arg.H*arg.S*arg.S;
    session.allocate(score_count*4, VX_MEM_READ_WRITE, arg.scores);
    session.allocate(score_count*4, VX_MEM_READ_WRITE, arg.probabilities);
    output = session.allocate(output_count*4, VX_MEM_WRITE, arg.output);
    launch.args_host = &arg; launch.args_size = sizeof(arg); launch.ndim = 1;
    launch.block_dim[0] = VX_CFG_NUM_THREADS * VX_CFG_ISSUE_WIDTH;
    const char* names[] = {"qk_main", "softmax_main", "pv_main"};
    size_t counts[] = {score_count, size_t(arg.B)*arg.H*arg.S, output_count};
    for (int i = 0; i < 3; ++i) {
      launch.grid_dim[0] = (counts[i] + launch.block_dim[0] - 1) / launch.block_dim[0];
      session.launch(names[i], launch);
    }
#endif
    session.download(output, argv[3], output_count);
    std::cout << "MEASUREMENT {\"device_cycles\":" << session.cycles
              << ",\"retired_instructions\":" << session.instructions << "}\n";
    return 0;
  } catch (const std::exception& error) {
    std::cerr << "ERROR: " << error.what() << '\n';
    return 1;
  }
}
