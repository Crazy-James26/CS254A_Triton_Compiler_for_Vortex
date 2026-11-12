; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_xsif_o4t/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_xsif_o4t/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [94 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_xsif_o4t/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @integer_add, ptr @.str.3, ptr @.str.1, i32 16, ptr null }], section "llvm.metadata"
@llvm.used = appending global [1 x ptr] [ptr @integer_add], section "llvm.metadata"

; Function Attrs: mustprogress nounwind
define dso_local void @integer_add(ptr noundef %0) #0 {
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
  br i1 %20, label %21, label %26

21:                                               ; preds = %1
  %22 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %23 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %22)
  %24 = shl i32 %23, 5
  %25 = getelementptr inbounds nuw i8, ptr %14, i32 24
  br label %38

26:                                               ; preds = %49, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %27 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #4, !srcloc !16
  %28 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %27)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %29 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #4, !srcloc !17
  %30 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %29)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %28, i32 %30) #5, !srcloc !18
  %31 = getelementptr inbounds nuw i8, ptr %19, i32 128
  br i1 %20, label %32, label %76

32:                                               ; preds = %26
  %33 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %34 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %33)
  %35 = shl i32 %34, 5
  %36 = getelementptr inbounds nuw i8, ptr %14, i32 24
  %37 = getelementptr inbounds nuw i8, ptr %14, i32 8
  br label %60

38:                                               ; preds = %21, %49
  %39 = phi i32 [ %15, %21 ], [ %52, %49 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  %40 = or disjoint i32 %24, %39
  %41 = load i32, ptr %25, align 8, !tbaa !19
  %42 = icmp slt i32 %40, %41
  br i1 %42, label %43, label %49

43:                                               ; preds = %38
  %44 = load i64, ptr %14, align 8, !tbaa !23
  %45 = trunc i64 %44 to i32
  %46 = inttoptr i32 %45 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  %47 = getelementptr inbounds i32, ptr %46, i32 %40
  %48 = load i32, ptr %47, align 4, !tbaa !24
  br label %49

49:                                               ; preds = %38, %43
  %50 = phi i32 [ %48, %43 ], [ 0, %38 ]
  %51 = getelementptr inbounds nuw i32, ptr %19, i32 %39
  store i32 %50, ptr %51, align 4, !tbaa !24
  %52 = add i32 %39, %17
  %53 = icmp ult i32 %52, 32
  br i1 %53, label %38, label %26, !llvm.loop !25

54:                                               ; preds = %71
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %28, i32 %30) #5, !srcloc !18
  %55 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %56 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %55)
  %57 = shl i32 %56, 5
  %58 = getelementptr inbounds nuw i8, ptr %14, i32 24
  %59 = getelementptr inbounds nuw i8, ptr %14, i32 16
  br label %78

60:                                               ; preds = %32, %71
  %61 = phi i32 [ %15, %32 ], [ %74, %71 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  %62 = or disjoint i32 %35, %61
  %63 = load i32, ptr %36, align 8, !tbaa !19
  %64 = icmp slt i32 %62, %63
  br i1 %64, label %65, label %71

65:                                               ; preds = %60
  %66 = load i64, ptr %37, align 8, !tbaa !27
  %67 = trunc i64 %66 to i32
  %68 = inttoptr i32 %67 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  %69 = getelementptr inbounds i32, ptr %68, i32 %62
  %70 = load i32, ptr %69, align 4, !tbaa !24
  br label %71

71:                                               ; preds = %60, %65
  %72 = phi i32 [ %70, %65 ], [ 0, %60 ]
  %73 = getelementptr inbounds nuw i32, ptr %31, i32 %61
  store i32 %72, ptr %73, align 4, !tbaa !24
  %74 = add i32 %61, %17
  %75 = icmp ult i32 %74, 32
  br i1 %75, label %60, label %54, !llvm.loop !28

76:                                               ; preds = %26
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %28, i32 %30) #5, !srcloc !18
  br label %77

77:                                               ; preds = %93, %76
  ret void

78:                                               ; preds = %54, %93
  %79 = phi i32 [ %15, %54 ], [ %94, %93 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  %80 = or disjoint i32 %57, %79
  %81 = load i32, ptr %58, align 8, !tbaa !19
  %82 = icmp slt i32 %80, %81
  br i1 %82, label %83, label %93

83:                                               ; preds = %78
  %84 = getelementptr inbounds nuw i32, ptr %19, i32 %79
  %85 = load i32, ptr %84, align 4, !tbaa !24
  %86 = getelementptr inbounds nuw i32, ptr %31, i32 %79
  %87 = load i32, ptr %86, align 4, !tbaa !24
  %88 = add i32 %87, %85
  %89 = load i64, ptr %59, align 8, !tbaa !29
  %90 = trunc i64 %89 to i32
  %91 = inttoptr i32 %90 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  %92 = getelementptr inbounds i32, ptr %91, i32 %80
  store i32 %88, ptr %92, align 4, !tbaa !24
  br label %93

93:                                               ; preds = %78, %83
  %94 = add i32 %79, %17
  %95 = icmp ult i32 %94, 32
  br i1 %95, label %78, label %77, !llvm.loop !30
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
!12 = !{i64 2147653074}
!13 = !{i64 2147654228}
!14 = !{i64 2148696110}
!15 = !{i64 2147653607}
!16 = !{i64 2147655470}
!17 = !{i64 2147656091}
!18 = !{i64 41624}
!19 = !{!20, !22, i64 24}
!20 = !{!"_ZTS10KernelArgs", !21, i64 0, !21, i64 8, !21, i64 16, !22, i64 24}
!21 = !{!"long long", !10, i64 0}
!22 = !{!"int", !10, i64 0}
!23 = !{!20, !21, i64 0}
!24 = !{!22, !22, i64 0}
!25 = distinct !{!25, !26}
!26 = !{!"llvm.loop.mustprogress"}
!27 = !{!20, !21, i64 8}
!28 = distinct !{!28, !26}
!29 = !{!20, !21, i64 16}
!30 = distinct !{!30, !26}
