// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vrtlsim_shim.h for the primary calling header

#include "Vrtlsim_shim__pch.h"
#include "Vrtlsim_shim_VX_lmem_switch__pi34.h"
#include "Vrtlsim_shim__Syms.h"

extern const VlWide<11>/*351:0*/ Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0;
extern const VlWide<11>/*351:0*/ Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0;

VL_INLINE_OPT void Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__0__KET____DOT__lmem_switch__0(Vrtlsim_shim_VX_lmem_switch__pi34* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vrtlsim_shim__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__0__KET____DOT__lmem_switch__0\n"); );
    auto &vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSymsp->TOP.reset)))) {
        if (vlSymsp->_vm_contextp__->assertOnGet(2, 1)) {
            if (VL_UNLIKELY((1U & (~ ((1U != (~ (0U 
                                                 != (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                      | (((0U != (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)) 
                                          & ((IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in) 
                                             >> (1U 
                                                 & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))) 
                                         & ((((IData)(vlSelfRef.__VdfgRegularize_h71f1bbcb_6_0) 
                                              << 1U) 
                                             | (1U 
                                                & (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))) 
                                            == (3U 
                                                & ((IData)(1U) 
                                                   << 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))))))) {
                VL_WRITEF_NX("[%0t] %%Error: VX_generic_arbiter.sv:115: Assertion failed in %Nrtlsim_shim.vortex.g_clusters[0].cluster.g_sockets[0].socket.g_cores[0].core.mem_unit.g_lmem_switches[0].lmem_switch.rsp_arb.g_input_select.g_arbiter.arbiter: invalid arbiter grant!\n",0,
                             64,VL_TIME_UNITED_Q(1),
                             -12,vlSymsp->name());
                VL_STOP_MT("/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/hw/rtl/libs/VX_generic_arbiter.sv", 115, "");
            }
        }
    }
    vlSelfRef.__PVT__is_addr_local_mask = ((8U & (IData)(vlSelfRef.__PVT__is_addr_local_mask)) 
                                           | ((4U & 
                                               (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[1U] 
                                                >> 6U)) 
                                              | ((2U 
                                                  & (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[0U] 
                                                     >> 0x17U)) 
                                                 | (1U 
                                                    & (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[0U] 
                                                       >> 8U)))));
    vlSelfRef.__PVT__is_addr_local_mask = ((7U & (IData)(vlSelfRef.__PVT__is_addr_local_mask)) 
                                           | (8U & 
                                              (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[1U] 
                                               >> 0x15U)));
    if (vlSelfRef.__PVT__req_local_ready) {
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[1U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[1U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[2U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[2U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[3U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[3U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[4U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[4U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[5U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[5U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[6U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[6U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[7U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[7U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[8U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[8U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[9U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[9U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0xaU] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0xaU] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU]);
    }
    if (vlSymsp->TOP.reset) {
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst = 0U;
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst = 0U;
    } else {
        if (vlSelfRef.__PVT__req_global_ready) {
            vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst 
                = (1U & (vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
                         >> 0x13U));
        }
        if (vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) {
            vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst 
                = (1U & (vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
                         >> 0xbU));
        }
    }
    if (vlSelfRef.__PVT__req_global_ready) {
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[1U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[1U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[2U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[2U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[3U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[3U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[4U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[4U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[5U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[5U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[6U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[6U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[7U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[7U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[8U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[8U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[9U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[9U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0xaU] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0xaU] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU]);
    }
    vlSelfRef.__PVT__global_mask = (0xfU & (((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[0xaU] 
                                              << 0x11U) 
                                             | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[0xaU] 
                                                >> 0xfU)) 
                                            & (~ (IData)(vlSelfRef.__PVT__is_addr_local_mask))));
    vlSelfRef.__PVT__local_mask = (((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[0xaU] 
                                     << 0x11U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[0xaU] 
                                                  >> 0xfU)) 
                                   & (IData)(vlSelfRef.__PVT__is_addr_local_mask));
    if (vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) {
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[1U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[2U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[3U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[4U] 
            = (0x7ffU & vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U]);
    }
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[0U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[1U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[1U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[2U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[2U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[3U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[3U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[4U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[4U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[5U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[5U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[6U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[6U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[7U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[7U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[8U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[8U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[9U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[9U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
        = ((((~ (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__g_lsu_scheduler__BRA__0__KET____DOT__lsu_scheduler__DOT__mem_scheduler__DOT__g_req_queue_rw__DOT__req_queue__DOT__g_ebN__DOT__fifo_queue__DOT__pending_size__DOT__g_size_gt1__DOT__empty_r)) 
             & (0U != (IData)(vlSelfRef.__PVT__global_mask))) 
            << 0x13U) | (((IData)(vlSelfRef.__PVT__global_mask) 
                          << 0xfU) | (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0xaU] 
                                      & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[0xaU])));
    vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w 
        = (1U & ((~ (IData)(vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst)) 
                 | (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__execute__DOT__lsu_unit__DOT__g_blocks__BRA__0__KET____DOT__lsu_slice__DOT__rsp_buf__DOT__g_eb2__DOT__stream_buffer__DOT__g_buffer__DOT__valid_in_r)));
}

VL_INLINE_OPT void Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__0__KET____DOT__lmem_switch__1(Vrtlsim_shim_VX_lmem_switch__pi34* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vrtlsim_shim__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__0__KET____DOT__lmem_switch__1\n"); );
    auto &vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__req_global_ready = (1U & ((~ (IData)(vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst)) 
                                               | (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_coalescing__DOT__g_coalescers__BRA__0__KET____DOT__mem_coalescer__DOT__in_req_ready_n)));
    if (vlSymsp->TOP.reset) {
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst = 0U;
    } else if (vlSelfRef.__PVT__req_local_ready) {
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst 
            = (1U & (vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
                     >> 0x13U));
    }
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[0U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[1U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[1U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[2U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[2U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[3U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[3U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[4U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[4U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[5U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[5U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[6U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[6U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[7U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[7U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[8U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[8U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[9U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[9U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
        = ((((~ (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__g_lsu_scheduler__BRA__0__KET____DOT__lsu_scheduler__DOT__mem_scheduler__DOT__g_req_queue_rw__DOT__req_queue__DOT__g_ebN__DOT__fifo_queue__DOT__pending_size__DOT__g_size_gt1__DOT__empty_r)) 
             & (0U != (IData)(vlSelfRef.__PVT__local_mask))) 
            << 0x13U) | (((IData)(vlSelfRef.__PVT__local_mask) 
                          << 0xfU) | (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0xaU] 
                                      & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_data[0xaU])));
    vlSelfRef.__PVT__req_local_ready = (1U & ((~ (IData)(vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst)) 
                                              | (IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__0__KET____DOT__lmem_adapter.__Vcellout__stream_unpack__ready_in)));
    vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__0__KET__.req_ready 
        = (1U & (((~ (IData)((0U != (IData)(vlSelfRef.__PVT__global_mask)))) 
                  | (IData)(vlSelfRef.__PVT__req_global_ready)) 
                 & ((~ (IData)((0U != (IData)(vlSelfRef.__PVT__local_mask)))) 
                    | (IData)(vlSelfRef.__PVT__req_local_ready))));
}

VL_INLINE_OPT void Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__0__KET____DOT__lmem_switch__2(Vrtlsim_shim_VX_lmem_switch__pi34* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vrtlsim_shim__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__0__KET____DOT__lmem_switch__2\n"); );
    auto &vlSelfRef = std::ref(*vlSelf).get();
    // Init
    VlWide<10>/*zero-extended padding*/ __Vtemp_4{};
    VlWide<5>/*159:0*/ __Vtemp_7;
    // Body
    vlSelfRef.__Vcellinp__rsp_arb__valid_in = (((IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__0__KET____DOT__lmem_adapter.__PVT__stream_pack__DOT__g_pack__DOT__arbiter__DOT__g_priority__DOT__priority_arbiter__DOT__g_encoder__DOT__grant_sel__DOT__g_lsb__DOT__g_model1__DOT__lzc__DOT__g_lzc__DOT__find_first__DOT__valid_r) 
                                                << 1U) 
                                               | (0U 
                                                  != (IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_dcache_adapters__BRA__0__KET____DOT__dcache_adapter.__PVT__rsp_valid_out)));
    vlSelfRef.__VdfgRegularize_h71f1bbcb_6_0 = (IData)(
                                                       (2U 
                                                        == (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)));
    __Vtemp_4[0U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__0__KET__.rsp_data[0U];
    __Vtemp_4[1U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__0__KET__.rsp_data[1U];
    __Vtemp_4[2U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__0__KET__.rsp_data[2U];
    __Vtemp_4[3U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__0__KET__.rsp_data[3U];
    __Vtemp_4[4U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__0__KET____DOT__lmem_adapter.__PVT__rsp_data_out[0U] 
                      << 0x10U) | (((IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__0__KET____DOT__lmem_adapter.__Vcellout__stream_pack__tag_out) 
                                    << 0xaU) | vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__0__KET__.rsp_data[4U]));
    __Vtemp_4[5U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__0__KET____DOT__lmem_adapter.__PVT__rsp_data_out[0U] 
                      >> 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__0__KET____DOT__lmem_adapter.__PVT__rsp_data_out[1U] 
                                   << 0x10U));
    __Vtemp_4[6U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__0__KET____DOT__lmem_adapter.__PVT__rsp_data_out[1U] 
                      >> 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__0__KET____DOT__lmem_adapter.__PVT__rsp_data_out[2U] 
                                   << 0x10U));
    __Vtemp_4[7U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__0__KET____DOT__lmem_adapter.__PVT__rsp_data_out[2U] 
                      >> 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__0__KET____DOT__lmem_adapter.__PVT__rsp_data_out[3U] 
                                   << 0x10U));
    __Vtemp_4[8U] = (((IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__0__KET____DOT__lmem_adapter.__Vcellout__stream_pack__mask_out) 
                      << 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__0__KET____DOT__lmem_adapter.__PVT__rsp_data_out[3U] 
                                   >> 0x10U));
    if ((0x113U >= (0x1ffU & ((IData)(0x8aU) * (1U 
                                                & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))) {
        __Vtemp_7[0U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(1U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[(0xfU & (((IData)(0x8aU) 
                                                * (1U 
                                                   & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                               >> 5U))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[1U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(2U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(1U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[2U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(3U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(2U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[3U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(4U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(3U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[4U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(5U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(4U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
    } else {
        __Vtemp_7[0U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[0U];
        __Vtemp_7[1U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[1U];
        __Vtemp_7[2U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[2U];
        __Vtemp_7[3U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[3U];
        __Vtemp_7[4U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[4U];
    }
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U] 
        = __Vtemp_7[0U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U] 
        = __Vtemp_7[1U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U] 
        = __Vtemp_7[2U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U] 
        = __Vtemp_7[3U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
        = (((IData)((0U != (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))) 
            << 0xbU) | ((0x400U & ((~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)) 
                                   << 0xaU)) | (0x3ffU 
                                                & __Vtemp_7[4U])));
    vlSelfRef.__Vcellout__rsp_arb__ready_in = ((((IData)(vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) 
                                                 & (IData)(vlSelfRef.__VdfgRegularize_h71f1bbcb_6_0)) 
                                                << 1U) 
                                               | ((IData)(vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) 
                                                  & (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)));
}

VL_INLINE_OPT void Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__1__KET____DOT__lmem_switch__0(Vrtlsim_shim_VX_lmem_switch__pi34* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vrtlsim_shim__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__1__KET____DOT__lmem_switch__0\n"); );
    auto &vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSymsp->TOP.reset)))) {
        if (vlSymsp->_vm_contextp__->assertOnGet(2, 1)) {
            if (VL_UNLIKELY((1U & (~ ((1U != (~ (0U 
                                                 != (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                      | (((0U != (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)) 
                                          & ((IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in) 
                                             >> (1U 
                                                 & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))) 
                                         & ((((IData)(vlSelfRef.__VdfgRegularize_h71f1bbcb_6_0) 
                                              << 1U) 
                                             | (1U 
                                                & (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))) 
                                            == (3U 
                                                & ((IData)(1U) 
                                                   << 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))))))) {
                VL_WRITEF_NX("[%0t] %%Error: VX_generic_arbiter.sv:115: Assertion failed in %Nrtlsim_shim.vortex.g_clusters[0].cluster.g_sockets[0].socket.g_cores[0].core.mem_unit.g_lmem_switches[1].lmem_switch.rsp_arb.g_input_select.g_arbiter.arbiter: invalid arbiter grant!\n",0,
                             64,VL_TIME_UNITED_Q(1),
                             -12,vlSymsp->name());
                VL_STOP_MT("/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/hw/rtl/libs/VX_generic_arbiter.sv", 115, "");
            }
        }
    }
    vlSelfRef.__PVT__is_addr_local_mask = ((8U & (IData)(vlSelfRef.__PVT__is_addr_local_mask)) 
                                           | ((4U & 
                                               (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[1U] 
                                                >> 6U)) 
                                              | ((2U 
                                                  & (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[0U] 
                                                     >> 0x17U)) 
                                                 | (1U 
                                                    & (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[0U] 
                                                       >> 8U)))));
    vlSelfRef.__PVT__is_addr_local_mask = ((7U & (IData)(vlSelfRef.__PVT__is_addr_local_mask)) 
                                           | (8U & 
                                              (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[1U] 
                                               >> 0x15U)));
    if (vlSelfRef.__PVT__req_local_ready) {
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[1U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[1U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[2U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[2U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[3U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[3U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[4U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[4U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[5U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[5U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[6U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[6U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[7U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[7U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[8U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[8U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[9U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[9U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0xaU] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0xaU] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU]);
    }
    if (vlSymsp->TOP.reset) {
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst = 0U;
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst = 0U;
    } else {
        if (vlSelfRef.__PVT__req_global_ready) {
            vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst 
                = (1U & (vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
                         >> 0x13U));
        }
        if (vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) {
            vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst 
                = (1U & (vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
                         >> 0xbU));
        }
    }
    if (vlSelfRef.__PVT__req_global_ready) {
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[1U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[1U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[2U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[2U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[3U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[3U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[4U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[4U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[5U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[5U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[6U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[6U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[7U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[7U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[8U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[8U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[9U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[9U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0xaU] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0xaU] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU]);
    }
    vlSelfRef.__PVT__global_mask = (0xfU & (((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[0xaU] 
                                              << 0x11U) 
                                             | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[0xaU] 
                                                >> 0xfU)) 
                                            & (~ (IData)(vlSelfRef.__PVT__is_addr_local_mask))));
    vlSelfRef.__PVT__local_mask = (((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[0xaU] 
                                     << 0x11U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[0xaU] 
                                                  >> 0xfU)) 
                                   & (IData)(vlSelfRef.__PVT__is_addr_local_mask));
    if (vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) {
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[1U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[2U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[3U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[4U] 
            = (0x7ffU & vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U]);
    }
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[0U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[1U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[1U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[2U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[2U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[3U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[3U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[4U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[4U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[5U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[5U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[6U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[6U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[7U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[7U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[8U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[8U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[9U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[9U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
        = ((((~ (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__g_lsu_scheduler__BRA__1__KET____DOT__lsu_scheduler__DOT__mem_scheduler__DOT__g_req_queue_rw__DOT__req_queue__DOT__g_ebN__DOT__fifo_queue__DOT__pending_size__DOT__g_size_gt1__DOT__empty_r)) 
             & (0U != (IData)(vlSelfRef.__PVT__global_mask))) 
            << 0x13U) | (((IData)(vlSelfRef.__PVT__global_mask) 
                          << 0xfU) | (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0xaU] 
                                      & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[0xaU])));
    vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w 
        = (1U & ((~ (IData)(vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst)) 
                 | (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__execute__DOT__lsu_unit__DOT__g_blocks__BRA__1__KET____DOT__lsu_slice__DOT__rsp_buf__DOT__g_eb2__DOT__stream_buffer__DOT__g_buffer__DOT__valid_in_r)));
}

VL_INLINE_OPT void Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__1__KET____DOT__lmem_switch__1(Vrtlsim_shim_VX_lmem_switch__pi34* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vrtlsim_shim__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__1__KET____DOT__lmem_switch__1\n"); );
    auto &vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__req_global_ready = (1U & ((~ (IData)(vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst)) 
                                               | (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_coalescing__DOT__g_coalescers__BRA__1__KET____DOT__mem_coalescer__DOT__in_req_ready_n)));
    if (vlSymsp->TOP.reset) {
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst = 0U;
    } else if (vlSelfRef.__PVT__req_local_ready) {
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst 
            = (1U & (vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
                     >> 0x13U));
    }
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[0U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[1U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[1U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[2U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[2U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[3U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[3U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[4U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[4U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[5U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[5U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[6U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[6U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[7U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[7U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[8U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[8U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[9U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[9U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
        = ((((~ (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__g_lsu_scheduler__BRA__1__KET____DOT__lsu_scheduler__DOT__mem_scheduler__DOT__g_req_queue_rw__DOT__req_queue__DOT__g_ebN__DOT__fifo_queue__DOT__pending_size__DOT__g_size_gt1__DOT__empty_r)) 
             & (0U != (IData)(vlSelfRef.__PVT__local_mask))) 
            << 0x13U) | (((IData)(vlSelfRef.__PVT__local_mask) 
                          << 0xfU) | (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0xaU] 
                                      & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_data[0xaU])));
    vlSelfRef.__PVT__req_local_ready = (1U & ((~ (IData)(vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst)) 
                                              | (IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__1__KET____DOT__lmem_adapter.__Vcellout__stream_unpack__ready_in)));
    vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__1__KET__.req_ready 
        = (1U & (((~ (IData)((0U != (IData)(vlSelfRef.__PVT__global_mask)))) 
                  | (IData)(vlSelfRef.__PVT__req_global_ready)) 
                 & ((~ (IData)((0U != (IData)(vlSelfRef.__PVT__local_mask)))) 
                    | (IData)(vlSelfRef.__PVT__req_local_ready))));
}

VL_INLINE_OPT void Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__1__KET____DOT__lmem_switch__2(Vrtlsim_shim_VX_lmem_switch__pi34* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vrtlsim_shim__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__1__KET____DOT__lmem_switch__2\n"); );
    auto &vlSelfRef = std::ref(*vlSelf).get();
    // Init
    VlWide<10>/*zero-extended padding*/ __Vtemp_4{};
    VlWide<5>/*159:0*/ __Vtemp_7;
    // Body
    vlSelfRef.__Vcellinp__rsp_arb__valid_in = (((IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__1__KET____DOT__lmem_adapter.__PVT__stream_pack__DOT__g_pack__DOT__arbiter__DOT__g_priority__DOT__priority_arbiter__DOT__g_encoder__DOT__grant_sel__DOT__g_lsb__DOT__g_model1__DOT__lzc__DOT__g_lzc__DOT__find_first__DOT__valid_r) 
                                                << 1U) 
                                               | (0U 
                                                  != (IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_dcache_adapters__BRA__1__KET____DOT__dcache_adapter.__PVT__rsp_valid_out)));
    vlSelfRef.__VdfgRegularize_h71f1bbcb_6_0 = (IData)(
                                                       (2U 
                                                        == (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)));
    __Vtemp_4[0U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__1__KET__.rsp_data[0U];
    __Vtemp_4[1U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__1__KET__.rsp_data[1U];
    __Vtemp_4[2U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__1__KET__.rsp_data[2U];
    __Vtemp_4[3U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__1__KET__.rsp_data[3U];
    __Vtemp_4[4U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__1__KET____DOT__lmem_adapter.__PVT__rsp_data_out[0U] 
                      << 0x10U) | (((IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__1__KET____DOT__lmem_adapter.__Vcellout__stream_pack__tag_out) 
                                    << 0xaU) | vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__1__KET__.rsp_data[4U]));
    __Vtemp_4[5U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__1__KET____DOT__lmem_adapter.__PVT__rsp_data_out[0U] 
                      >> 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__1__KET____DOT__lmem_adapter.__PVT__rsp_data_out[1U] 
                                   << 0x10U));
    __Vtemp_4[6U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__1__KET____DOT__lmem_adapter.__PVT__rsp_data_out[1U] 
                      >> 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__1__KET____DOT__lmem_adapter.__PVT__rsp_data_out[2U] 
                                   << 0x10U));
    __Vtemp_4[7U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__1__KET____DOT__lmem_adapter.__PVT__rsp_data_out[2U] 
                      >> 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__1__KET____DOT__lmem_adapter.__PVT__rsp_data_out[3U] 
                                   << 0x10U));
    __Vtemp_4[8U] = (((IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__1__KET____DOT__lmem_adapter.__Vcellout__stream_pack__mask_out) 
                      << 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__1__KET____DOT__lmem_adapter.__PVT__rsp_data_out[3U] 
                                   >> 0x10U));
    if ((0x113U >= (0x1ffU & ((IData)(0x8aU) * (1U 
                                                & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))) {
        __Vtemp_7[0U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(1U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[(0xfU & (((IData)(0x8aU) 
                                                * (1U 
                                                   & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                               >> 5U))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[1U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(2U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(1U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[2U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(3U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(2U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[3U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(4U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(3U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[4U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(5U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(4U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
    } else {
        __Vtemp_7[0U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[0U];
        __Vtemp_7[1U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[1U];
        __Vtemp_7[2U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[2U];
        __Vtemp_7[3U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[3U];
        __Vtemp_7[4U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[4U];
    }
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U] 
        = __Vtemp_7[0U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U] 
        = __Vtemp_7[1U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U] 
        = __Vtemp_7[2U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U] 
        = __Vtemp_7[3U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
        = (((IData)((0U != (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))) 
            << 0xbU) | ((0x400U & ((~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)) 
                                   << 0xaU)) | (0x3ffU 
                                                & __Vtemp_7[4U])));
    vlSelfRef.__Vcellout__rsp_arb__ready_in = ((((IData)(vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) 
                                                 & (IData)(vlSelfRef.__VdfgRegularize_h71f1bbcb_6_0)) 
                                                << 1U) 
                                               | ((IData)(vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) 
                                                  & (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)));
}

VL_INLINE_OPT void Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__2__KET____DOT__lmem_switch__0(Vrtlsim_shim_VX_lmem_switch__pi34* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vrtlsim_shim__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__2__KET____DOT__lmem_switch__0\n"); );
    auto &vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSymsp->TOP.reset)))) {
        if (vlSymsp->_vm_contextp__->assertOnGet(2, 1)) {
            if (VL_UNLIKELY((1U & (~ ((1U != (~ (0U 
                                                 != (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                      | (((0U != (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)) 
                                          & ((IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in) 
                                             >> (1U 
                                                 & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))) 
                                         & ((((IData)(vlSelfRef.__VdfgRegularize_h71f1bbcb_6_0) 
                                              << 1U) 
                                             | (1U 
                                                & (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))) 
                                            == (3U 
                                                & ((IData)(1U) 
                                                   << 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))))))) {
                VL_WRITEF_NX("[%0t] %%Error: VX_generic_arbiter.sv:115: Assertion failed in %Nrtlsim_shim.vortex.g_clusters[0].cluster.g_sockets[0].socket.g_cores[0].core.mem_unit.g_lmem_switches[2].lmem_switch.rsp_arb.g_input_select.g_arbiter.arbiter: invalid arbiter grant!\n",0,
                             64,VL_TIME_UNITED_Q(1),
                             -12,vlSymsp->name());
                VL_STOP_MT("/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/hw/rtl/libs/VX_generic_arbiter.sv", 115, "");
            }
        }
    }
    vlSelfRef.__PVT__is_addr_local_mask = ((8U & (IData)(vlSelfRef.__PVT__is_addr_local_mask)) 
                                           | ((4U & 
                                               (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[1U] 
                                                >> 6U)) 
                                              | ((2U 
                                                  & (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[0U] 
                                                     >> 0x17U)) 
                                                 | (1U 
                                                    & (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[0U] 
                                                       >> 8U)))));
    vlSelfRef.__PVT__is_addr_local_mask = ((7U & (IData)(vlSelfRef.__PVT__is_addr_local_mask)) 
                                           | (8U & 
                                              (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[1U] 
                                               >> 0x15U)));
    if (vlSelfRef.__PVT__req_local_ready) {
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[1U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[1U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[2U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[2U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[3U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[3U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[4U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[4U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[5U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[5U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[6U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[6U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[7U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[7U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[8U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[8U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[9U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[9U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0xaU] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0xaU] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU]);
    }
    if (vlSymsp->TOP.reset) {
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst = 0U;
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst = 0U;
    } else {
        if (vlSelfRef.__PVT__req_global_ready) {
            vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst 
                = (1U & (vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
                         >> 0x13U));
        }
        if (vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) {
            vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst 
                = (1U & (vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
                         >> 0xbU));
        }
    }
    if (vlSelfRef.__PVT__req_global_ready) {
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[1U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[1U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[2U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[2U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[3U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[3U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[4U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[4U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[5U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[5U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[6U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[6U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[7U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[7U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[8U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[8U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[9U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[9U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0xaU] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0xaU] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU]);
    }
    vlSelfRef.__PVT__global_mask = (0xfU & (((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[0xaU] 
                                              << 0x11U) 
                                             | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[0xaU] 
                                                >> 0xfU)) 
                                            & (~ (IData)(vlSelfRef.__PVT__is_addr_local_mask))));
    vlSelfRef.__PVT__local_mask = (((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[0xaU] 
                                     << 0x11U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[0xaU] 
                                                  >> 0xfU)) 
                                   & (IData)(vlSelfRef.__PVT__is_addr_local_mask));
    if (vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) {
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[1U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[2U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[3U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[4U] 
            = (0x7ffU & vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U]);
    }
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[0U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[1U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[1U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[2U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[2U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[3U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[3U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[4U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[4U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[5U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[5U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[6U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[6U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[7U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[7U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[8U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[8U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[9U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[9U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
        = ((((~ (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__g_lsu_scheduler__BRA__2__KET____DOT__lsu_scheduler__DOT__mem_scheduler__DOT__g_req_queue_rw__DOT__req_queue__DOT__g_ebN__DOT__fifo_queue__DOT__pending_size__DOT__g_size_gt1__DOT__empty_r)) 
             & (0U != (IData)(vlSelfRef.__PVT__global_mask))) 
            << 0x13U) | (((IData)(vlSelfRef.__PVT__global_mask) 
                          << 0xfU) | (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0xaU] 
                                      & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[0xaU])));
    vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w 
        = (1U & ((~ (IData)(vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst)) 
                 | (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__execute__DOT__lsu_unit__DOT__g_blocks__BRA__2__KET____DOT__lsu_slice__DOT__rsp_buf__DOT__g_eb2__DOT__stream_buffer__DOT__g_buffer__DOT__valid_in_r)));
}

VL_INLINE_OPT void Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__2__KET____DOT__lmem_switch__1(Vrtlsim_shim_VX_lmem_switch__pi34* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vrtlsim_shim__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__2__KET____DOT__lmem_switch__1\n"); );
    auto &vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__req_global_ready = (1U & ((~ (IData)(vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst)) 
                                               | (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_coalescing__DOT__g_coalescers__BRA__2__KET____DOT__mem_coalescer__DOT__in_req_ready_n)));
    if (vlSymsp->TOP.reset) {
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst = 0U;
    } else if (vlSelfRef.__PVT__req_local_ready) {
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst 
            = (1U & (vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
                     >> 0x13U));
    }
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[0U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[1U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[1U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[2U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[2U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[3U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[3U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[4U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[4U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[5U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[5U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[6U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[6U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[7U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[7U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[8U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[8U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[9U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[9U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
        = ((((~ (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__g_lsu_scheduler__BRA__2__KET____DOT__lsu_scheduler__DOT__mem_scheduler__DOT__g_req_queue_rw__DOT__req_queue__DOT__g_ebN__DOT__fifo_queue__DOT__pending_size__DOT__g_size_gt1__DOT__empty_r)) 
             & (0U != (IData)(vlSelfRef.__PVT__local_mask))) 
            << 0x13U) | (((IData)(vlSelfRef.__PVT__local_mask) 
                          << 0xfU) | (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0xaU] 
                                      & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_data[0xaU])));
    vlSelfRef.__PVT__req_local_ready = (1U & ((~ (IData)(vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst)) 
                                              | (IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__2__KET____DOT__lmem_adapter.__Vcellout__stream_unpack__ready_in)));
    vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__2__KET__.req_ready 
        = (1U & (((~ (IData)((0U != (IData)(vlSelfRef.__PVT__global_mask)))) 
                  | (IData)(vlSelfRef.__PVT__req_global_ready)) 
                 & ((~ (IData)((0U != (IData)(vlSelfRef.__PVT__local_mask)))) 
                    | (IData)(vlSelfRef.__PVT__req_local_ready))));
}

VL_INLINE_OPT void Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__2__KET____DOT__lmem_switch__2(Vrtlsim_shim_VX_lmem_switch__pi34* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vrtlsim_shim__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__2__KET____DOT__lmem_switch__2\n"); );
    auto &vlSelfRef = std::ref(*vlSelf).get();
    // Init
    VlWide<10>/*zero-extended padding*/ __Vtemp_4{};
    VlWide<5>/*159:0*/ __Vtemp_7;
    // Body
    vlSelfRef.__Vcellinp__rsp_arb__valid_in = (((IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__2__KET____DOT__lmem_adapter.__PVT__stream_pack__DOT__g_pack__DOT__arbiter__DOT__g_priority__DOT__priority_arbiter__DOT__g_encoder__DOT__grant_sel__DOT__g_lsb__DOT__g_model1__DOT__lzc__DOT__g_lzc__DOT__find_first__DOT__valid_r) 
                                                << 1U) 
                                               | (0U 
                                                  != (IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_dcache_adapters__BRA__2__KET____DOT__dcache_adapter.__PVT__rsp_valid_out)));
    vlSelfRef.__VdfgRegularize_h71f1bbcb_6_0 = (IData)(
                                                       (2U 
                                                        == (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)));
    __Vtemp_4[0U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__2__KET__.rsp_data[0U];
    __Vtemp_4[1U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__2__KET__.rsp_data[1U];
    __Vtemp_4[2U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__2__KET__.rsp_data[2U];
    __Vtemp_4[3U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__2__KET__.rsp_data[3U];
    __Vtemp_4[4U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__2__KET____DOT__lmem_adapter.__PVT__rsp_data_out[0U] 
                      << 0x10U) | (((IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__2__KET____DOT__lmem_adapter.__Vcellout__stream_pack__tag_out) 
                                    << 0xaU) | vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__2__KET__.rsp_data[4U]));
    __Vtemp_4[5U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__2__KET____DOT__lmem_adapter.__PVT__rsp_data_out[0U] 
                      >> 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__2__KET____DOT__lmem_adapter.__PVT__rsp_data_out[1U] 
                                   << 0x10U));
    __Vtemp_4[6U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__2__KET____DOT__lmem_adapter.__PVT__rsp_data_out[1U] 
                      >> 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__2__KET____DOT__lmem_adapter.__PVT__rsp_data_out[2U] 
                                   << 0x10U));
    __Vtemp_4[7U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__2__KET____DOT__lmem_adapter.__PVT__rsp_data_out[2U] 
                      >> 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__2__KET____DOT__lmem_adapter.__PVT__rsp_data_out[3U] 
                                   << 0x10U));
    __Vtemp_4[8U] = (((IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__2__KET____DOT__lmem_adapter.__Vcellout__stream_pack__mask_out) 
                      << 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__2__KET____DOT__lmem_adapter.__PVT__rsp_data_out[3U] 
                                   >> 0x10U));
    if ((0x113U >= (0x1ffU & ((IData)(0x8aU) * (1U 
                                                & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))) {
        __Vtemp_7[0U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(1U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[(0xfU & (((IData)(0x8aU) 
                                                * (1U 
                                                   & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                               >> 5U))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[1U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(2U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(1U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[2U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(3U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(2U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[3U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(4U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(3U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[4U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(5U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(4U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
    } else {
        __Vtemp_7[0U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[0U];
        __Vtemp_7[1U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[1U];
        __Vtemp_7[2U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[2U];
        __Vtemp_7[3U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[3U];
        __Vtemp_7[4U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[4U];
    }
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U] 
        = __Vtemp_7[0U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U] 
        = __Vtemp_7[1U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U] 
        = __Vtemp_7[2U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U] 
        = __Vtemp_7[3U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
        = (((IData)((0U != (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))) 
            << 0xbU) | ((0x400U & ((~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)) 
                                   << 0xaU)) | (0x3ffU 
                                                & __Vtemp_7[4U])));
    vlSelfRef.__Vcellout__rsp_arb__ready_in = ((((IData)(vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) 
                                                 & (IData)(vlSelfRef.__VdfgRegularize_h71f1bbcb_6_0)) 
                                                << 1U) 
                                               | ((IData)(vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) 
                                                  & (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)));
}

VL_INLINE_OPT void Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__3__KET____DOT__lmem_switch__0(Vrtlsim_shim_VX_lmem_switch__pi34* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vrtlsim_shim__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__3__KET____DOT__lmem_switch__0\n"); );
    auto &vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1U & (~ (IData)(vlSymsp->TOP.reset)))) {
        if (vlSymsp->_vm_contextp__->assertOnGet(2, 1)) {
            if (VL_UNLIKELY((1U & (~ ((1U != (~ (0U 
                                                 != (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                      | (((0U != (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)) 
                                          & ((IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in) 
                                             >> (1U 
                                                 & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))) 
                                         & ((((IData)(vlSelfRef.__VdfgRegularize_h71f1bbcb_6_0) 
                                              << 1U) 
                                             | (1U 
                                                & (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))) 
                                            == (3U 
                                                & ((IData)(1U) 
                                                   << 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))))))) {
                VL_WRITEF_NX("[%0t] %%Error: VX_generic_arbiter.sv:115: Assertion failed in %Nrtlsim_shim.vortex.g_clusters[0].cluster.g_sockets[0].socket.g_cores[0].core.mem_unit.g_lmem_switches[3].lmem_switch.rsp_arb.g_input_select.g_arbiter.arbiter: invalid arbiter grant!\n",0,
                             64,VL_TIME_UNITED_Q(1),
                             -12,vlSymsp->name());
                VL_STOP_MT("/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/hw/rtl/libs/VX_generic_arbiter.sv", 115, "");
            }
        }
    }
    vlSelfRef.__PVT__is_addr_local_mask = ((8U & (IData)(vlSelfRef.__PVT__is_addr_local_mask)) 
                                           | ((4U & 
                                               (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[1U] 
                                                >> 6U)) 
                                              | ((2U 
                                                  & (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[0U] 
                                                     >> 0x17U)) 
                                                 | (1U 
                                                    & (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[0U] 
                                                       >> 8U)))));
    vlSelfRef.__PVT__is_addr_local_mask = ((7U & (IData)(vlSelfRef.__PVT__is_addr_local_mask)) 
                                           | (8U & 
                                              (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[1U] 
                                               >> 0x15U)));
    if (vlSelfRef.__PVT__req_local_ready) {
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[1U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[1U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[2U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[2U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[3U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[3U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[4U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[4U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[5U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[5U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[6U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[6U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[7U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[7U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[8U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[8U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[9U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[9U] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U]);
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0xaU] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0xaU] 
               & vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU]);
    }
    if (vlSymsp->TOP.reset) {
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst = 0U;
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst = 0U;
    } else {
        if (vlSelfRef.__PVT__req_global_ready) {
            vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst 
                = (1U & (vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
                         >> 0x13U));
        }
        if (vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) {
            vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst 
                = (1U & (vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
                         >> 0xbU));
        }
    }
    if (vlSelfRef.__PVT__req_global_ready) {
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[1U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[1U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[2U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[2U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[3U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[3U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[4U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[4U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[5U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[5U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[6U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[6U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[7U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[7U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[8U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[8U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[9U] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[9U] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U]);
        vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0xaU] 
            = (Vrtlsim_shim__ConstPool__CONST_hfcc4ede4_0[0xaU] 
               & vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU]);
    }
    vlSelfRef.__PVT__global_mask = (0xfU & (((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[0xaU] 
                                              << 0x11U) 
                                             | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[0xaU] 
                                                >> 0xfU)) 
                                            & (~ (IData)(vlSelfRef.__PVT__is_addr_local_mask))));
    vlSelfRef.__PVT__local_mask = (((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[0xaU] 
                                     << 0x11U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[0xaU] 
                                                  >> 0xfU)) 
                                   & (IData)(vlSelfRef.__PVT__is_addr_local_mask));
    if (vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) {
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[0U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[1U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[2U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[3U] 
            = vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U];
        vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_free[4U] 
            = (0x7ffU & vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U]);
    }
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[0U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[1U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[1U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[2U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[2U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[3U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[3U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[4U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[4U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[5U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[5U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[6U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[6U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[7U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[7U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[8U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[8U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[9U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[9U]);
    vlSelfRef.req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
        = ((((~ (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__g_lsu_scheduler__BRA__3__KET____DOT__lsu_scheduler__DOT__mem_scheduler__DOT__g_req_queue_rw__DOT__req_queue__DOT__g_ebN__DOT__fifo_queue__DOT__pending_size__DOT__g_size_gt1__DOT__empty_r)) 
             & (0U != (IData)(vlSelfRef.__PVT__global_mask))) 
            << 0x13U) | (((IData)(vlSelfRef.__PVT__global_mask) 
                          << 0xfU) | (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0xaU] 
                                      & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[0xaU])));
    vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w 
        = (1U & ((~ (IData)(vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst)) 
                 | (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__execute__DOT__lsu_unit__DOT__g_blocks__BRA__3__KET____DOT__lsu_slice__DOT__rsp_buf__DOT__g_eb2__DOT__stream_buffer__DOT__g_buffer__DOT__valid_in_r)));
}

VL_INLINE_OPT void Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__3__KET____DOT__lmem_switch__1(Vrtlsim_shim_VX_lmem_switch__pi34* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vrtlsim_shim__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__3__KET____DOT__lmem_switch__1\n"); );
    auto &vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__req_global_ready = (1U & ((~ (IData)(vlSelfRef.__PVT__req_global_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst)) 
                                               | (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_coalescing__DOT__g_coalescers__BRA__3__KET____DOT__mem_coalescer__DOT__in_req_ready_n)));
    if (vlSymsp->TOP.reset) {
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst = 0U;
    } else if (vlSelfRef.__PVT__req_local_ready) {
        vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst 
            = (1U & (vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
                     >> 0x13U));
    }
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[0U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[1U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[1U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[2U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[2U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[3U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[3U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[4U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[4U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[5U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[5U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[5U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[6U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[6U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[6U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[7U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[7U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[7U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[8U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[8U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[8U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[9U] 
        = (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[9U] 
           & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[9U]);
    vlSelfRef.req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0xaU] 
        = ((((~ (IData)(vlSymsp->TOP.rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__g_lsu_scheduler__BRA__3__KET____DOT__lsu_scheduler__DOT__mem_scheduler__DOT__g_req_queue_rw__DOT__req_queue__DOT__g_ebN__DOT__fifo_queue__DOT__pending_size__DOT__g_size_gt1__DOT__empty_r)) 
             & (0U != (IData)(vlSelfRef.__PVT__local_mask))) 
            << 0x13U) | (((IData)(vlSelfRef.__PVT__local_mask) 
                          << 0xfU) | (Vrtlsim_shim__ConstPool__CONST_hfc3c6de4_0[0xaU] 
                                      & vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_data[0xaU])));
    vlSelfRef.__PVT__req_local_ready = (1U & ((~ (IData)(vlSelfRef.__PVT__req_local_buf__DOT__g_eb1__DOT__pipe_buffer__DOT__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__DOT__g_pipe__DOT__g_partial_reset__DOT__pipe_rst)) 
                                              | (IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__3__KET____DOT__lmem_adapter.__Vcellout__stream_unpack__ready_in)));
    vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__lsu_mem_if__BRA__3__KET__.req_ready 
        = (1U & (((~ (IData)((0U != (IData)(vlSelfRef.__PVT__global_mask)))) 
                  | (IData)(vlSelfRef.__PVT__req_global_ready)) 
                 & ((~ (IData)((0U != (IData)(vlSelfRef.__PVT__local_mask)))) 
                    | (IData)(vlSelfRef.__PVT__req_local_ready))));
}

VL_INLINE_OPT void Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__3__KET____DOT__lmem_switch__2(Vrtlsim_shim_VX_lmem_switch__pi34* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vrtlsim_shim__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vrtlsim_shim_VX_lmem_switch__pi34___nba_sequent__TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_switches__BRA__3__KET____DOT__lmem_switch__2\n"); );
    auto &vlSelfRef = std::ref(*vlSelf).get();
    // Init
    VlWide<10>/*zero-extended padding*/ __Vtemp_4{};
    VlWide<5>/*159:0*/ __Vtemp_7;
    // Body
    vlSelfRef.__Vcellinp__rsp_arb__valid_in = (((IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__3__KET____DOT__lmem_adapter.__PVT__stream_pack__DOT__g_pack__DOT__arbiter__DOT__g_priority__DOT__priority_arbiter__DOT__g_encoder__DOT__grant_sel__DOT__g_lsb__DOT__g_model1__DOT__lzc__DOT__g_lzc__DOT__find_first__DOT__valid_r) 
                                                << 1U) 
                                               | (0U 
                                                  != (IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_dcache_adapters__BRA__3__KET____DOT__dcache_adapter.__PVT__rsp_valid_out)));
    vlSelfRef.__VdfgRegularize_h71f1bbcb_6_0 = (IData)(
                                                       (2U 
                                                        == (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)));
    __Vtemp_4[0U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__3__KET__.rsp_data[0U];
    __Vtemp_4[1U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__3__KET__.rsp_data[1U];
    __Vtemp_4[2U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__3__KET__.rsp_data[2U];
    __Vtemp_4[3U] = vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__3__KET__.rsp_data[3U];
    __Vtemp_4[4U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__3__KET____DOT__lmem_adapter.__PVT__rsp_data_out[0U] 
                      << 0x10U) | (((IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__3__KET____DOT__lmem_adapter.__Vcellout__stream_pack__tag_out) 
                                    << 0xaU) | vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__lsu_dcache_if__BRA__3__KET__.rsp_data[4U]));
    __Vtemp_4[5U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__3__KET____DOT__lmem_adapter.__PVT__rsp_data_out[0U] 
                      >> 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__3__KET____DOT__lmem_adapter.__PVT__rsp_data_out[1U] 
                                   << 0x10U));
    __Vtemp_4[6U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__3__KET____DOT__lmem_adapter.__PVT__rsp_data_out[1U] 
                      >> 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__3__KET____DOT__lmem_adapter.__PVT__rsp_data_out[2U] 
                                   << 0x10U));
    __Vtemp_4[7U] = ((vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__3__KET____DOT__lmem_adapter.__PVT__rsp_data_out[2U] 
                      >> 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__3__KET____DOT__lmem_adapter.__PVT__rsp_data_out[3U] 
                                   << 0x10U));
    __Vtemp_4[8U] = (((IData)(vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__3__KET____DOT__lmem_adapter.__Vcellout__stream_pack__mask_out) 
                      << 0x10U) | (vlSymsp->TOP__rtlsim_shim__DOT__vortex__DOT__g_clusters__BRA__0__KET____DOT__cluster__DOT__g_sockets__BRA__0__KET____DOT__socket__DOT__g_cores__BRA__0__KET____DOT__core__DOT__mem_unit__DOT__g_lmem_adapters__BRA__3__KET____DOT__lmem_adapter.__PVT__rsp_data_out[3U] 
                                   >> 0x10U));
    if ((0x113U >= (0x1ffU & ((IData)(0x8aU) * (1U 
                                                & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))) {
        __Vtemp_7[0U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(1U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[(0xfU & (((IData)(0x8aU) 
                                                * (1U 
                                                   & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                               >> 5U))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[1U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(2U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(1U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[2U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(3U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(2U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[3U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(4U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(3U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
        __Vtemp_7[4U] = (((0U == (0x1fU & ((IData)(0x8aU) 
                                           * (1U & 
                                              (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))))))
                           ? 0U : (__Vtemp_4[((IData)(5U) 
                                              + (0xfU 
                                                 & (((IData)(0x8aU) 
                                                     * 
                                                     (1U 
                                                      & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                    >> 5U)))] 
                                   << ((IData)(0x20U) 
                                       - (0x1fU & ((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))))) 
                         | (__Vtemp_4[((IData)(4U) 
                                       + (0xfU & (((IData)(0x8aU) 
                                                   * 
                                                   (1U 
                                                    & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))) 
                                                  >> 5U)))] 
                            >> (0x1fU & ((IData)(0x8aU) 
                                         * (1U & (~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)))))));
    } else {
        __Vtemp_7[0U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[0U];
        __Vtemp_7[1U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[1U];
        __Vtemp_7[2U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[2U];
        __Vtemp_7[3U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[3U];
        __Vtemp_7[4U] = vlSelfRef.rsp_arb__DOT____Vxrand_hee792900__0[4U];
    }
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[0U] 
        = __Vtemp_7[0U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[1U] 
        = __Vtemp_7[1U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[2U] 
        = __Vtemp_7[2U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[3U] 
        = __Vtemp_7[3U];
    vlSelfRef.rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__g_out_buf__BRA__0__KET____DOT__out_buf__DOT__g_eb1__DOT__pipe_buffer__DOT____Vcellinp__g_register__DOT__g_pipe_regs__BRA__0__KET____DOT__pipe_register__data_in[4U] 
        = (((IData)((0U != (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in))) 
            << 0xbU) | ((0x400U & ((~ (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)) 
                                   << 0xaU)) | (0x3ffU 
                                                & __Vtemp_7[4U])));
    vlSelfRef.__Vcellout__rsp_arb__ready_in = ((((IData)(vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) 
                                                 & (IData)(vlSelfRef.__VdfgRegularize_h71f1bbcb_6_0)) 
                                                << 1U) 
                                               | ((IData)(vlSelfRef.__PVT__rsp_arb__DOT__g_input_select__DOT__g_arbiter__DOT__ready_out_w) 
                                                  & (IData)(vlSelfRef.__Vcellinp__rsp_arb__valid_in)));
}
