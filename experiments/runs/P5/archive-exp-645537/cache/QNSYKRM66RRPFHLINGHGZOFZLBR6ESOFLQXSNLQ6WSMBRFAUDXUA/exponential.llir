; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_snmnvg5t/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_snmnvg5t/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [94 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_snmnvg5t/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @exponential, ptr @.str.3, ptr @.str.1, i32 15, ptr null }], section "llvm.metadata"
@llvm.used = appending global [1 x ptr] [ptr @exponential], section "llvm.metadata"

; Function Attrs: mustprogress nounwind
define dso_local void @exponential(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca ptr, align 4
  store ptr %0, ptr %11, align 4, !tbaa !7
  %12 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.1, i32 15, ptr null)
  %13 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #4, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %14 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #4, !srcloc !13
  %15 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %14)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  %16 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #4, !srcloc !14
  %17 = inttoptr i32 %16 to ptr
  %18 = icmp ult i32 %13, 32
  br i1 %18, label %19, label %25

19:                                               ; preds = %1
  %20 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %21 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %20)
  %22 = shl i32 %21, 5
  %23 = getelementptr inbounds nuw i8, ptr %12, i32 16
  %24 = load i32, ptr %23, align 8, !tbaa !16
  br label %31

25:                                               ; preds = %41, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %26 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #4, !srcloc !20
  %27 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %26)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %28 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #4, !srcloc !21
  %29 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %28)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %27, i32 %29) #5, !srcloc !22
  %30 = getelementptr inbounds nuw i8, ptr %17, i32 128
  br i1 %18, label %53, label %110

31:                                               ; preds = %19, %41
  %32 = phi i32 [ %13, %19 ], [ %44, %41 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  %33 = or disjoint i32 %22, %32
  %34 = icmp slt i32 %33, %24
  br i1 %34, label %35, label %41

35:                                               ; preds = %31
  %36 = load i64, ptr %12, align 8, !tbaa !23
  %37 = trunc i64 %36 to i32
  %38 = inttoptr i32 %37 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  %39 = getelementptr inbounds float, ptr %38, i32 %33
  %40 = load float, ptr %39, align 4, !tbaa !24
  br label %41

41:                                               ; preds = %31, %35
  %42 = phi contract float [ %40, %35 ], [ 0.000000e+00, %31 ]
  %43 = getelementptr inbounds nuw float, ptr %17, i32 %32
  store float %42, ptr %43, align 4, !tbaa !24
  %44 = add i32 %32, %15
  %45 = icmp ult i32 %44, 32
  br i1 %45, label %31, label %25, !llvm.loop !26

46:                                               ; preds = %105
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %27, i32 %29) #5, !srcloc !22
  %47 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %48 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %47)
  %49 = shl i32 %48, 5
  %50 = getelementptr inbounds nuw i8, ptr %12, i32 16
  %51 = getelementptr inbounds nuw i8, ptr %12, i32 8
  %52 = load i32, ptr %50, align 8, !tbaa !16
  br label %112

53:                                               ; preds = %25, %105
  %54 = phi i32 [ %108, %105 ], [ %13, %25 ]
  %55 = getelementptr inbounds nuw float, ptr %17, i32 %54
  %56 = load float, ptr %55, align 4, !tbaa !24
  %57 = fcmp uno float %56, 0.000000e+00
  br i1 %57, label %105, label %58

58:                                               ; preds = %53
  %59 = fcmp contract ogt float %56, 0x40562E4300000000
  br i1 %59, label %105, label %60

60:                                               ; preds = %58
  %61 = fcmp contract olt float %56, 0xC059FE36A0000000
  br i1 %61, label %105, label %62

62:                                               ; preds = %60
  %63 = fmul contract float %56, 0x3FF7154760000000
  %64 = fcmp contract oge float %63, 0.000000e+00
  %65 = select contract i1 %64, float 5.000000e-01, float -5.000000e-01
  %66 = fadd contract float %63, %65
  %67 = fptosi float %66 to i32
  %68 = sitofp i32 %67 to float
  %69 = fmul contract float %68, 0x3FE62E4000000000
  %70 = fsub contract float %56, %69
  %71 = fmul contract float %68, 0x3EB7F7D1C0000000
  %72 = fsub contract float %70, %71
  %73 = fmul contract float %72, 0x3EFA01A020000000
  %74 = fadd contract float %73, 0x3F2A01A020000000
  %75 = fmul contract float %72, %74
  %76 = fadd contract float %75, 0x3F56C16C20000000
  %77 = fmul contract float %72, %76
  %78 = fadd contract float %77, 0x3F81111120000000
  %79 = fmul contract float %72, %78
  %80 = fadd contract float %79, 0x3FA5555560000000
  %81 = fmul contract float %72, %80
  %82 = fadd contract float %81, 0x3FC5555560000000
  %83 = fmul contract float %72, %82
  %84 = fadd contract float %83, 5.000000e-01
  %85 = fmul contract float %72, %84
  %86 = fadd contract float %85, 1.000000e+00
  %87 = fmul contract float %72, %86
  %88 = fadd contract float %87, 1.000000e+00
  %89 = icmp sgt i32 %67, 127
  br i1 %89, label %90, label %93

90:                                               ; preds = %62
  %91 = fmul contract float %88, 0x47E0000000000000
  %92 = fmul contract float %91, 2.000000e+00
  br label %105

93:                                               ; preds = %62
  %94 = icmp slt i32 %67, -126
  %95 = shl i32 %67, 23
  br i1 %94, label %96, label %101

96:                                               ; preds = %93
  %97 = add i32 %95, 1266679808
  %98 = bitcast i32 %97 to float
  %99 = fmul contract float %88, %98
  %100 = fmul contract float %99, 0x3E70000000000000
  br label %105

101:                                              ; preds = %93
  %102 = add nsw i32 %95, 1065353216
  %103 = bitcast i32 %102 to float
  %104 = fmul contract float %88, %103
  br label %105

105:                                              ; preds = %53, %58, %60, %90, %96, %101
  %106 = phi float [ %56, %53 ], [ 0x7FF0000000000000, %58 ], [ 0.000000e+00, %60 ], [ %92, %90 ], [ %100, %96 ], [ %104, %101 ]
  %107 = getelementptr inbounds nuw float, ptr %30, i32 %54
  store float %106, ptr %107, align 4, !tbaa !24
  %108 = add i32 %54, %15
  %109 = icmp ult i32 %108, 32
  br i1 %109, label %53, label %46, !llvm.loop !28

110:                                              ; preds = %25
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %27, i32 %29) #5, !srcloc !22
  br label %111

111:                                              ; preds = %123, %110
  ret void

112:                                              ; preds = %46, %123
  %113 = phi i32 [ %13, %46 ], [ %124, %123 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  %114 = or disjoint i32 %49, %113
  %115 = icmp slt i32 %114, %52
  br i1 %115, label %116, label %123

116:                                              ; preds = %112
  %117 = getelementptr inbounds nuw float, ptr %30, i32 %113
  %118 = load float, ptr %117, align 4, !tbaa !24
  %119 = load i64, ptr %51, align 8, !tbaa !29
  %120 = trunc i64 %119 to i32
  %121 = inttoptr i32 %120 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  %122 = getelementptr inbounds float, ptr %121, i32 %114
  store float %118, ptr %122, align 4, !tbaa !24
  br label %123

123:                                              ; preds = %112, %116
  %124 = add i32 %113, %15
  %125 = icmp ult i32 %124, 32
  br i1 %125, label %112, label %111, !llvm.loop !30
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.var.annotation.p0.p0(ptr, ptr, ptr, i32, ptr) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: nofree nosync nounwind memory(none)
declare ptr @llvm.riscv.vx.uniform.p0.p0(ptr) #3

; Function Attrs: nofree nosync nounwind memory(none)
declare i32 @llvm.riscv.vx.uniform.i32.i32(i32) #3

attributes #0 = { mustprogress nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv32" "target-features"="+32bit,+a,+f,+m,+relax,+xvortex,+zaamo,+zalrsc,+zicond,+zicsr,+zmmul,-b,-c,-d,-e,-experimental-sdext,-experimental-sdtrig,-experimental-smctr,-experimental-ssctr,-experimental-svukte,-experimental-xqcia,-experimental-xqciac,-experimental-xqcicli,-experimental-xqcicm,-experimental-xqcics,-experimental-xqcicsr,-experimental-xqciint,-experimental-xqcilo,-experimental-xqcilsm,-experimental-xqcisls,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-experimental-zvbc32e,-experimental-zvkgs,-h,-sha,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smdbltrp,-smepmp,-smmpm,-smnpm,-smrnmi,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssdbltrp,-ssnpm,-sspm,-ssqosid,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-supm,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-svvptc,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xmipscmove,-xmipslsp,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zabha,-zacas,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zca,-zcb,-zcd,-zce,-zcf,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zifencei,-zihintntl,-zihintpause,-zihpm,-zimop,-zk,-zkn,-zknd,-zkne,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { nofree nosync nounwind memory(none) }
attributes #4 = { nounwind memory(none) }
attributes #5 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !4, !5}
!llvm.ident = !{!6}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 1, !"target-abi", !"ilp32f"}
!2 = !{i32 6, !"riscv-isa", !3}
!3 = !{!"rv32i2p1_m2p0_a2p1_f2p2_zicond1p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_xvortex1p0"}
!4 = !{i32 1, !"Code Model", i32 3}
!5 = !{i32 8, !"SmallDataLimit", i32 0}
!6 = !{!"clang version 20.1.8 (https://github.com/vortexgpgpu/llvm.git a81a5957f4060a2474ac372ff9eb98a64491aa0f)"}
!7 = !{!8, !8, i64 0}
!8 = !{!"p1 _ZTS10KernelArgs", !9, i64 0}
!9 = !{!"any pointer", !10, i64 0}
!10 = !{!"omnipotent char", !11, i64 0}
!11 = !{!"Simple C++ TBAA"}
!12 = !{i64 2147652369}
!13 = !{i64 2147653523}
!14 = !{i64 2148701049}
!15 = !{i64 2147652902}
!16 = !{!17, !19, i64 16}
!17 = !{!"_ZTS10KernelArgs", !18, i64 0, !18, i64 8, !19, i64 16}
!18 = !{!"long long", !10, i64 0}
!19 = !{!"int", !10, i64 0}
!20 = !{i64 2147654765}
!21 = !{i64 2147655386}
!22 = !{i64 40919}
!23 = !{!17, !18, i64 0}
!24 = !{!25, !25, i64 0}
!25 = !{!"float", !10, i64 0}
!26 = distinct !{!26, !27}
!27 = !{!"llvm.loop.mustprogress"}
!28 = distinct !{!28, !27}
!29 = !{!17, !18, i64 8}
!30 = distinct !{!30, !27}
