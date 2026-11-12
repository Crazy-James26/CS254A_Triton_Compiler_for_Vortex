; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_a8_gxhjx/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_a8_gxhjx/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [94 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_a8_gxhjx/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @copy_grid, ptr @.str.3, ptr @.str.1, i32 14, ptr null }], section "llvm.metadata"
@llvm.used = appending global [1 x ptr] [ptr @copy_grid], section "llvm.metadata"

; Function Attrs: mustprogress nounwind
define dso_local void @copy_grid(ptr noundef %0) #0 {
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
  %14 = alloca i32, align 4
  %15 = alloca i32, align 4
  %16 = alloca i32, align 4
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = alloca i32, align 4
  %23 = alloca i32, align 4
  %24 = alloca i32, align 4
  %25 = alloca ptr, align 4
  store ptr %0, ptr %25, align 4, !tbaa !7
  %26 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %25, ptr nonnull @.str, ptr nonnull @.str.1, i32 14, ptr null)
  %27 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #4, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %28 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #4, !srcloc !13
  %29 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %28)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #5
  %30 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #4, !srcloc !14
  %31 = inttoptr i32 %30 to ptr
  %32 = icmp ult i32 %27, 32
  br i1 %32, label %33, label %51

33:                                               ; preds = %1
  %34 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %35 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %34)
  %36 = call i32 asm "csrr $0, $1", "=r,i"(i32 3292) #4, !srcloc !16
  %37 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %36)
  %38 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !17
  %39 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %38)
  %40 = call i32 asm "csrr $0, $1", "=r,i"(i32 3293) #4, !srcloc !18
  %41 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %40)
  %42 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #4, !srcloc !19
  %43 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %42)
  %44 = mul i32 %43, %41
  %45 = add i32 %44, %39
  %46 = mul i32 %45, %37
  %47 = add i32 %46, %35
  %48 = shl i32 %47, 5
  %49 = getelementptr inbounds nuw i8, ptr %26, i32 16
  %50 = load i32, ptr %49, align 8, !tbaa !20
  br label %75

51:                                               ; preds = %85, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %52 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #4, !srcloc !24
  %53 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %52)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %54 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #4, !srcloc !25
  %55 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %54)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %53, i32 %55) #5, !srcloc !26
  br i1 %32, label %56, label %90

56:                                               ; preds = %51
  %57 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %58 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %57)
  %59 = call i32 asm "csrr $0, $1", "=r,i"(i32 3292) #4, !srcloc !16
  %60 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %59)
  %61 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !17
  %62 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %61)
  %63 = call i32 asm "csrr $0, $1", "=r,i"(i32 3293) #4, !srcloc !18
  %64 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %63)
  %65 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #4, !srcloc !19
  %66 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %65)
  %67 = mul i32 %66, %64
  %68 = add i32 %67, %62
  %69 = mul i32 %68, %60
  %70 = add i32 %69, %58
  %71 = shl i32 %70, 5
  %72 = getelementptr inbounds nuw i8, ptr %26, i32 16
  %73 = getelementptr inbounds nuw i8, ptr %26, i32 8
  %74 = load i32, ptr %72, align 8, !tbaa !20
  br label %91

75:                                               ; preds = %33, %85
  %76 = phi i32 [ %27, %33 ], [ %88, %85 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 96, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 103, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  %77 = or disjoint i32 %48, %76
  %78 = icmp slt i32 %77, %50
  br i1 %78, label %79, label %85

79:                                               ; preds = %75
  %80 = load i64, ptr %26, align 8, !tbaa !27
  %81 = trunc i64 %80 to i32
  %82 = inttoptr i32 %81 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 96, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 103, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  %83 = getelementptr inbounds float, ptr %82, i32 %77
  %84 = load float, ptr %83, align 4, !tbaa !28
  br label %85

85:                                               ; preds = %75, %79
  %86 = phi contract float [ %84, %79 ], [ 0.000000e+00, %75 ]
  %87 = getelementptr inbounds nuw float, ptr %31, i32 %76
  store float %86, ptr %87, align 4, !tbaa !28
  %88 = add i32 %76, %29
  %89 = icmp ult i32 %88, 32
  br i1 %89, label %75, label %51, !llvm.loop !30

90:                                               ; preds = %102, %51
  ret void

91:                                               ; preds = %56, %102
  %92 = phi i32 [ %27, %56 ], [ %103, %102 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 96, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 103, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  %93 = or disjoint i32 %71, %92
  %94 = icmp slt i32 %93, %74
  br i1 %94, label %95, label %102

95:                                               ; preds = %91
  %96 = getelementptr inbounds nuw float, ptr %31, i32 %92
  %97 = load float, ptr %96, align 4, !tbaa !28
  %98 = load i64, ptr %73, align 8, !tbaa !32
  %99 = trunc i64 %98 to i32
  %100 = inttoptr i32 %99 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %23) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %23) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 96, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 103, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  %101 = getelementptr inbounds float, ptr %100, i32 %93
  store float %97, ptr %101, align 4, !tbaa !28
  br label %102

102:                                              ; preds = %91, %95
  %103 = add i32 %92, %29
  %104 = icmp ult i32 %103, 32
  br i1 %104, label %91, label %90, !llvm.loop !33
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
!12 = !{i64 2147653587}
!13 = !{i64 2147654741}
!14 = !{i64 2148696584}
!15 = !{i64 2147654120}
!16 = !{i64 2147655362}
!17 = !{i64 2147654327}
!18 = !{i64 2147655569}
!19 = !{i64 2147654534}
!20 = !{!21, !23, i64 16}
!21 = !{!"_ZTS10KernelArgs", !22, i64 0, !22, i64 8, !23, i64 16}
!22 = !{!"long long", !10, i64 0}
!23 = !{!"int", !10, i64 0}
!24 = !{i64 2147655983}
!25 = !{i64 2147656604}
!26 = !{i64 42137}
!27 = !{!21, !22, i64 0}
!28 = !{!29, !29, i64 0}
!29 = !{!"float", !10, i64 0}
!30 = distinct !{!30, !31}
!31 = !{!"llvm.loop.mustprogress"}
!32 = !{!21, !22, i64 8}
!33 = distinct !{!33, !31}
