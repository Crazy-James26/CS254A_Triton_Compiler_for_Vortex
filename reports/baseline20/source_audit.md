# Host parallelism in the pinned SimX source

Upstream revision: `942e381aadd9660128470dc5c0d18ad27d7e0a4b`.

- `external/vortex/sim/simx/types.h` defines `SIMX_MT=0` unless explicitly supplied;
  `SIMX_NUM_WORKERS` becomes one when that setting is zero or one.
- `external/vortex/sim/simx/processor.cpp` passes this worker count to SimPlatform.
- `external/vortex/sim/common/simobject.h::init_mt` limits the executor to the
  minimum of requested workers, domain count and the topology safety limit.
  It creates persistent worker threads and uses two barriers per simulated cycle.
- `external/vortex/sim/simx/socket.cpp` places an entire socket, including its
  core and L1 caches, in one execution domain. The fixed experimental hardware
  has one cluster, one socket and one core; requesting eight workers does not
  split this core into eight independently executed pieces.
- `external/vortex/sw/runtime/simx/vortex.cpp` also launches the processor through
  `std::async`. A serial executor therefore does not mean the whole host process
  has only one OS thread. The driver and simulator can overlap on separate CPUs.

The current build stamps omit SIMX_MT. Source inspection establishes available
parallelism, but does not establish a speedup. See `cpu_scaling.md` for controlled
measurements using the existing runtime and an isolated SIMX_MT=8 build, with
unchanged device binaries, modeled hardware, reference outputs and counters.

Verified MT startup reports two domains and two active execution workers. The
loader paths in the retained MT JSON records confirm the isolated runtime was
used. Earlier probes that loaded the existing plugin have no verified path field
and are excluded from the summary. Current-runtime rows have three repetitions;
MT rows list their smaller number of verified repetitions explicitly.
