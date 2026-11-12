; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_omiyp6ti/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_omiyp6ti/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [94 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_omiyp6ti/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @vector_add, ptr @.str.3, ptr @.str.1, i32 16, ptr null }], section "llvm.metadata"
@llvm.used = appending global [1 x ptr] [ptr @vector_add], section "llvm.metadata"

; Function Attrs: mustprogress nounwind
define dso_local void @vector_add(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  %12 = alloca i32, align 4
  %13 = alloca ptr, align 4
  store ptr %0, ptr %13, align 4, !tbaa !7
  %14 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.1, i32 16, ptr null)
  %15 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #4, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %16 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #4, !srcloc !13
  %17 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %16)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #5
  %18 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #4, !srcloc !14
  %19 = inttoptr i32 %18 to ptr
  %20 = icmp ult i32 %15, 32
  br i1 %20, label %21, label %27

21:                                               ; preds = %1
  %22 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %23 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %22)
  %24 = shl i32 %23, 5
  %25 = getelementptr inbounds nuw i8, ptr %14, i32 24
  %26 = load i32, ptr %25, align 8, !tbaa !16
  br label %40

27:                                               ; preds = %50, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %28 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #4, !srcloc !20
  %29 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %28)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %30 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #4, !srcloc !21
  %31 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %30)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %29, i32 %31) #5, !srcloc !22
  %32 = getelementptr inbounds nuw i8, ptr %19, i32 128
  br i1 %20, label %33, label %77

33:                                               ; preds = %27
  %34 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %35 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %34)
  %36 = shl i32 %35, 5
  %37 = getelementptr inbounds nuw i8, ptr %14, i32 24
  %38 = getelementptr inbounds nuw i8, ptr %14, i32 8
  %39 = load i32, ptr %37, align 8, !tbaa !16
  br label %62

40:                                               ; preds = %21, %50
  %41 = phi i32 [ %15, %21 ], [ %53, %50 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  %42 = or disjoint i32 %24, %41
  %43 = icmp slt i32 %42, %26
  br i1 %43, label %44, label %50

44:                                               ; preds = %40
  %45 = load i64, ptr %14, align 8, !tbaa !23
  %46 = trunc i64 %45 to i32
  %47 = inttoptr i32 %46 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  %48 = getelementptr inbounds float, ptr %47, i32 %42
  %49 = load float, ptr %48, align 4, !tbaa !24
  br label %50

50:                                               ; preds = %40, %44
  %51 = phi contract float [ %49, %44 ], [ 0.000000e+00, %40 ]
  %52 = getelementptr inbounds nuw float, ptr %19, i32 %41
  store float %51, ptr %52, align 4, !tbaa !24
  %53 = add i32 %41, %17
  %54 = icmp ult i32 %53, 32
  br i1 %54, label %40, label %27, !llvm.loop !26

55:                                               ; preds = %72
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %29, i32 %31) #5, !srcloc !22
  %56 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %57 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %56)
  %58 = shl i32 %57, 5
  %59 = getelementptr inbounds nuw i8, ptr %14, i32 24
  %60 = getelementptr inbounds nuw i8, ptr %14, i32 16
  %61 = load i32, ptr %59, align 8, !tbaa !16
  br label %79

62:                                               ; preds = %33, %72
  %63 = phi i32 [ %15, %33 ], [ %75, %72 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  %64 = or disjoint i32 %36, %63
  %65 = icmp slt i32 %64, %39
  br i1 %65, label %66, label %72

66:                                               ; preds = %62
  %67 = load i64, ptr %38, align 8, !tbaa !28
  %68 = trunc i64 %67 to i32
  %69 = inttoptr i32 %68 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  %70 = getelementptr inbounds float, ptr %69, i32 %64
  %71 = load float, ptr %70, align 4, !tbaa !24
  br label %72

72:                                               ; preds = %62, %66
  %73 = phi contract float [ %71, %66 ], [ 0.000000e+00, %62 ]
  %74 = getelementptr inbounds nuw float, ptr %32, i32 %63
  store float %73, ptr %74, align 4, !tbaa !24
  %75 = add i32 %63, %17
  %76 = icmp ult i32 %75, 32
  br i1 %76, label %62, label %55, !llvm.loop !29

77:                                               ; preds = %27
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %29, i32 %31) #5, !srcloc !22
  br label %78

78:                                               ; preds = %93, %77
  ret void

79:                                               ; preds = %55, %93
  %80 = phi i32 [ %15, %55 ], [ %94, %93 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  %81 = or disjoint i32 %58, %80
  %82 = icmp slt i32 %81, %61
  br i1 %82, label %83, label %93

83:                                               ; preds = %79
  %84 = getelementptr inbounds nuw float, ptr %19, i32 %80
  %85 = load float, ptr %84, align 4, !tbaa !24
  %86 = getelementptr inbounds nuw float, ptr %32, i32 %80
  %87 = load float, ptr %86, align 4, !tbaa !24
  %88 = fadd contract float %85, %87
  %89 = load i64, ptr %60, align 8, !tbaa !30
  %90 = trunc i64 %89 to i32
  %91 = inttoptr i32 %90 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  %92 = getelementptr inbounds float, ptr %91, i32 %81
  store float %88, ptr %92, align 4, !tbaa !24
  br label %93

93:                                               ; preds = %79, %83
  %94 = add i32 %80, %17
  %95 = icmp ult i32 %94, 32
  br i1 %95, label %79, label %78, !llvm.loop !31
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
!12 = !{i64 2147653001}
!13 = !{i64 2147654155}
!14 = !{i64 2148696037}
!15 = !{i64 2147653534}
!16 = !{!17, !19, i64 24}
!17 = !{!"_ZTS10KernelArgs", !18, i64 0, !18, i64 8, !18, i64 16, !19, i64 24}
!18 = !{!"long long", !10, i64 0}
!19 = !{!"int", !10, i64 0}
!20 = !{i64 2147655397}
!21 = !{i64 2147656018}
!22 = !{i64 41551}
!23 = !{!17, !18, i64 0}
!24 = !{!25, !25, i64 0}
!25 = !{!"float", !10, i64 0}
!26 = distinct !{!26, !27}
!27 = !{!"llvm.loop.mustprogress"}
!28 = !{!17, !18, i64 8}
!29 = distinct !{!29, !27}
!30 = !{!17, !18, i64 16}
!31 = distinct !{!31, !27}
