; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p2-644072/compile/compile_r7m2yo3c/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p2-644072/compile/compile_r7m2yo3c/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p2-644072/compile/compile_r7m2yo3c/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [94 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @affine, ptr @.str.3, ptr @.str.1, i32 13, ptr null }], section "llvm.metadata"
@llvm.used = appending global [1 x ptr] [ptr @affine], section "llvm.metadata"

; Function Attrs: mustprogress nounwind
define dso_local void @affine(ptr noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca ptr, align 4
  store ptr %0, ptr %9, align 4, !tbaa !7
  %10 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.1, i32 13, ptr null)
  %11 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #5, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %12 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #5, !srcloc !13
  %13 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %12)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #6
  %14 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #5, !srcloc !14
  %15 = inttoptr i32 %14 to ptr
  %16 = icmp ult i32 %11, 32
  br i1 %16, label %17, label %23

17:                                               ; preds = %1
  %18 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #5, !srcloc !15
  %19 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %18)
  %20 = shl i32 %19, 5
  %21 = getelementptr inbounds nuw i8, ptr %10, i32 16
  %22 = load i32, ptr %21, align 8, !tbaa !16
  br label %35

23:                                               ; preds = %45, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %24 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #5, !srcloc !20
  %25 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %24)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %26 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #5, !srcloc !21
  %27 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %26)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %25, i32 %27) #6, !srcloc !22
  br i1 %16, label %28, label %50

28:                                               ; preds = %23
  %29 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #5, !srcloc !15
  %30 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %29)
  %31 = shl i32 %30, 5
  %32 = getelementptr inbounds nuw i8, ptr %10, i32 16
  %33 = getelementptr inbounds nuw i8, ptr %10, i32 8
  %34 = load i32, ptr %32, align 8, !tbaa !16
  br label %51

35:                                               ; preds = %17, %45
  %36 = phi i32 [ %11, %17 ], [ %48, %45 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #6
  %37 = or disjoint i32 %20, %36
  %38 = icmp slt i32 %37, %22
  br i1 %38, label %39, label %45

39:                                               ; preds = %35
  %40 = load i64, ptr %10, align 8, !tbaa !23
  %41 = trunc i64 %40 to i32
  %42 = inttoptr i32 %41 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #6
  %43 = getelementptr inbounds float, ptr %42, i32 %37
  %44 = load float, ptr %43, align 4, !tbaa !24
  br label %45

45:                                               ; preds = %35, %39
  %46 = phi float [ %44, %39 ], [ 0.000000e+00, %35 ]
  %47 = getelementptr inbounds nuw float, ptr %15, i32 %36
  store float %46, ptr %47, align 4, !tbaa !24
  %48 = add i32 %36, %13
  %49 = icmp ult i32 %48, 32
  br i1 %49, label %35, label %23, !llvm.loop !26

50:                                               ; preds = %63, %23
  ret void

51:                                               ; preds = %28, %63
  %52 = phi i32 [ %11, %28 ], [ %64, %63 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #6
  %53 = or disjoint i32 %31, %52
  %54 = icmp slt i32 %53, %34
  br i1 %54, label %55, label %63

55:                                               ; preds = %51
  %56 = getelementptr inbounds nuw float, ptr %15, i32 %52
  %57 = load float, ptr %56, align 4, !tbaa !24
  %58 = call float @llvm.fmuladd.f32(float %57, float 1.500000e+00, float 2.000000e+00)
  %59 = load i64, ptr %33, align 8, !tbaa !28
  %60 = trunc i64 %59 to i32
  %61 = inttoptr i32 %60 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #6
  %62 = getelementptr inbounds float, ptr %61, i32 %53
  store float %58, ptr %62, align 4, !tbaa !24
  br label %63

63:                                               ; preds = %51, %55
  %64 = add i32 %52, %13
  %65 = icmp ult i32 %64, 32
  br i1 %65, label %51, label %50, !llvm.loop !29
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.var.annotation.p0.p0(ptr, ptr, ptr, i32, ptr) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #3

; Function Attrs: nofree nosync nounwind memory(none)
declare ptr @llvm.riscv.vx.uniform.p0.p0(ptr) #4

; Function Attrs: nofree nosync nounwind memory(none)
declare i32 @llvm.riscv.vx.uniform.i32.i32(i32) #4

attributes #0 = { mustprogress nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv32" "target-features"="+32bit,+a,+f,+m,+relax,+xvortex,+zaamo,+zalrsc,+zicond,+zicsr,+zmmul,-b,-c,-d,-e,-experimental-sdext,-experimental-sdtrig,-experimental-smctr,-experimental-ssctr,-experimental-svukte,-experimental-xqcia,-experimental-xqciac,-experimental-xqcicli,-experimental-xqcicm,-experimental-xqcics,-experimental-xqcicsr,-experimental-xqciint,-experimental-xqcilo,-experimental-xqcilsm,-experimental-xqcisls,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-experimental-zvbc32e,-experimental-zvkgs,-h,-sha,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smdbltrp,-smepmp,-smmpm,-smnpm,-smrnmi,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssdbltrp,-ssnpm,-sspm,-ssqosid,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-supm,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-svvptc,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xmipscmove,-xmipslsp,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zabha,-zacas,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zca,-zcb,-zcd,-zce,-zcf,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zifencei,-zihintntl,-zihintpause,-zihpm,-zimop,-zk,-zkn,-zknd,-zkne,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nofree nosync nounwind memory(none) }
attributes #5 = { nounwind memory(none) }
attributes #6 = { nounwind }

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
!12 = !{i64 2147652183}
!13 = !{i64 2147653337}
!14 = !{i64 2147664666}
!15 = !{i64 2147652716}
!16 = !{!17, !19, i64 16}
!17 = !{!"_ZTS10KernelArgs", !18, i64 0, !18, i64 8, !19, i64 16}
!18 = !{!"long long", !10, i64 0}
!19 = !{!"int", !10, i64 0}
!20 = !{i64 2147654579}
!21 = !{i64 2147655200}
!22 = !{i64 40733}
!23 = !{!17, !18, i64 0}
!24 = !{!25, !25, i64 0}
!25 = !{!"float", !10, i64 0}
!26 = distinct !{!26, !27}
!27 = !{!"llvm.loop.mustprogress"}
!28 = !{!17, !18, i64 8}
!29 = distinct !{!29, !27}
