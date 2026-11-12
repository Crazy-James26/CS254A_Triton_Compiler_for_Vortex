; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645785/compile/compile_9lowact2/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645785/compile/compile_9lowact2/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645785/compile/compile_9lowact2/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @copy_even_columns, ptr @.str.3, ptr @.str.1, i32 16, ptr null }], section "llvm.metadata"
@llvm.used = appending global [1 x ptr] [ptr @copy_even_columns], section "llvm.metadata"

; Function Attrs: mustprogress nounwind
define dso_local void @copy_even_columns(ptr noundef %0) #0 {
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
  %13 = alloca i32, align 4
  %14 = alloca ptr, align 4
  store ptr %0, ptr %14, align 4, !tbaa !7
  %15 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.1, i32 16, ptr null)
  %16 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #4, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %17 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #4, !srcloc !13
  %18 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %17)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  %19 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #4, !srcloc !14
  %20 = inttoptr i32 %19 to ptr
  %21 = icmp ult i32 %16, 128
  br i1 %21, label %22, label %33

22:                                               ; preds = %1
  %23 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %24 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %23)
  %25 = shl i32 %24, 4
  %26 = getelementptr inbounds nuw i8, ptr %15, i32 16
  %27 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !16
  %28 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %27)
  %29 = shl i32 %28, 3
  %30 = getelementptr inbounds nuw i8, ptr %15, i32 20
  %31 = load i32, ptr %26, align 8, !tbaa !17
  %32 = load i32, ptr %30, align 4, !tbaa !21
  br label %50

33:                                               ; preds = %70, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %34 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #4, !srcloc !22
  %35 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %34)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %36 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #4, !srcloc !23
  %37 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %36)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !24
  br i1 %21, label %38, label %75

38:                                               ; preds = %33
  %39 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %40 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %39)
  %41 = shl i32 %40, 4
  %42 = getelementptr inbounds nuw i8, ptr %15, i32 16
  %43 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !16
  %44 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %43)
  %45 = shl i32 %44, 3
  %46 = getelementptr inbounds nuw i8, ptr %15, i32 20
  %47 = getelementptr inbounds nuw i8, ptr %15, i32 8
  %48 = load i32, ptr %42, align 8, !tbaa !17
  %49 = load i32, ptr %46, align 4, !tbaa !21
  br label %76

50:                                               ; preds = %22, %70
  %51 = phi i32 [ %16, %22 ], [ %73, %70 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  %52 = lshr i32 %51, 3
  %53 = or disjoint i32 %25, %52
  %54 = icmp sge i32 %53, %31
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  %55 = and i32 %51, 7
  %56 = or disjoint i32 %29, %55
  %57 = icmp sge i32 %56, %32
  %58 = or i1 %54, %57
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  %59 = and i32 %51, 1
  %60 = icmp ne i32 %59, 0
  %61 = or i1 %60, %58
  br i1 %61, label %70, label %62

62:                                               ; preds = %50
  %63 = load i64, ptr %15, align 8, !tbaa !25
  %64 = trunc i64 %63 to i32
  %65 = inttoptr i32 %64 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  %66 = mul i32 %32, %53
  %67 = getelementptr inbounds half, ptr %65, i32 %66
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  %68 = getelementptr inbounds half, ptr %67, i32 %56
  %69 = load half, ptr %68, align 2, !tbaa !26
  br label %70

70:                                               ; preds = %50, %62
  %71 = phi half [ %69, %62 ], [ 0xH0000, %50 ]
  %72 = getelementptr inbounds nuw half, ptr %20, i32 %51
  store half %71, ptr %72, align 2, !tbaa !26
  %73 = add i32 %51, %18
  %74 = icmp ult i32 %73, 128
  br i1 %74, label %50, label %33, !llvm.loop !28

75:                                               ; preds = %94, %33
  ret void

76:                                               ; preds = %38, %94
  %77 = phi i32 [ %16, %38 ], [ %95, %94 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  %78 = lshr i32 %77, 3
  %79 = or disjoint i32 %41, %78
  %80 = icmp slt i32 %79, %48
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  %81 = and i32 %77, 7
  %82 = or disjoint i32 %45, %81
  %83 = icmp slt i32 %82, %49
  %84 = and i1 %80, %83
  br i1 %84, label %85, label %94

85:                                               ; preds = %76
  %86 = getelementptr inbounds nuw half, ptr %20, i32 %77
  %87 = load half, ptr %86, align 2, !tbaa !26
  %88 = load i64, ptr %47, align 8, !tbaa !30
  %89 = trunc i64 %88 to i32
  %90 = inttoptr i32 %89 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #5
  %91 = mul i32 %49, %79
  %92 = getelementptr inbounds half, ptr %90, i32 %91
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  %93 = getelementptr inbounds half, ptr %92, i32 %82
  store half %87, ptr %93, align 2, !tbaa !26
  br label %94

94:                                               ; preds = %76, %85
  %95 = add i32 %77, %18
  %96 = icmp ult i32 %95, 128
  br i1 %96, label %76, label %75, !llvm.loop !31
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
!12 = !{i64 2147654266}
!13 = !{i64 2147655420}
!14 = !{i64 2148697302}
!15 = !{i64 2147654799}
!16 = !{i64 2147655006}
!17 = !{!18, !20, i64 16}
!18 = !{!"_ZTS10KernelArgs", !19, i64 0, !19, i64 8, !20, i64 16, !20, i64 20}
!19 = !{!"long long", !10, i64 0}
!20 = !{!"int", !10, i64 0}
!21 = !{!18, !20, i64 20}
!22 = !{i64 2147656662}
!23 = !{i64 2147657283}
!24 = !{i64 42816}
!25 = !{!18, !19, i64 0}
!26 = !{!27, !27, i64 0}
!27 = !{!"_Float16", !10, i64 0}
!28 = distinct !{!28, !29}
!29 = !{!"llvm.loop.mustprogress"}
!30 = !{!18, !19, i64 8}
!31 = distinct !{!31, !29}
