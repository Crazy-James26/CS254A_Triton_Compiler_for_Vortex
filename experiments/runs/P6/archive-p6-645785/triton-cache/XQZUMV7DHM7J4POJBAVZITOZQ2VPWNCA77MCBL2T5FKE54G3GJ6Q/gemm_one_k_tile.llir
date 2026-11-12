; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645785/compile/compile_88b72o_g/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645785/compile/compile_88b72o_g/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645785/compile/compile_88b72o_g/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @gemm_one_k_tile, ptr @.str.3, ptr @.str.1, i32 23, ptr null }], section "llvm.metadata"
@llvm.used = appending global [1 x ptr] [ptr @gemm_one_k_tile], section "llvm.metadata"

; Function Attrs: mustprogress nounwind
define dso_local void @gemm_one_k_tile(ptr noundef %0) #0 {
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
  %19 = alloca ptr, align 4
  store ptr %0, ptr %19, align 4, !tbaa !7
  %20 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.1, i32 23, ptr null)
  %21 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #4, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %22 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #4, !srcloc !13
  %23 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %22)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  %24 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #4, !srcloc !14
  %25 = inttoptr i32 %24 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %26 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #4, !srcloc !15
  %27 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %26)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %28 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #4, !srcloc !16
  %29 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %28)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  %30 = add i32 %29, 256
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  %31 = call i32 asm "csrr $0, $1", "=r,i"(i32 3281) #4, !srcloc !17
  %32 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %31)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #5
  %33 = icmp eq i32 %32, 0
  br i1 %33, label %34, label %41

34:                                               ; preds = %1
  %35 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %30, i32 -2147483647) #5, !srcloc !18
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  %36 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !19
  %37 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %36)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  %38 = shl i32 %37, 4
  %39 = shl i32 %30, 4
  %40 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %39, i32 0, i32 %38, i32 %24) #5, !srcloc !20
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %40) #5, !srcloc !21
  br label %41

41:                                               ; preds = %34, %1
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %30, i32 %27) #5, !srcloc !22
  %42 = getelementptr inbounds nuw i8, ptr %25, i32 512
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  br i1 %33, label %45, label %43

43:                                               ; preds = %41
  %44 = ptrtoint ptr %42 to i32
  br label %54

45:                                               ; preds = %41
  %46 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %30, i32 -2147483647) #5, !srcloc !18
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %47 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !23
  %48 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %47)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  %49 = shl i32 %48, 3
  %50 = shl i32 %30, 4
  %51 = or disjoint i32 %50, 1
  %52 = ptrtoint ptr %42 to i32
  %53 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %51, i32 %49, i32 0, i32 %52) #5, !srcloc !20
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %53) #5, !srcloc !21
  br label %54

54:                                               ; preds = %43, %45
  %55 = phi i32 [ %44, %43 ], [ %52, %45 ]
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %30, i32 %27) #5, !srcloc !22
  %56 = shl i32 %21, 4
  %57 = and i32 %56, -64
  %58 = call i32 asm "csrr $0, $1", "=r,i"(i32 3264) #4
  %59 = shl i32 %58, 1
  %60 = and i32 %59, 2
  %61 = shl i32 %58, 3
  %62 = and i32 %61, -16
  %63 = or disjoint i32 %60, %62
  %64 = or disjoint i32 %63, 4
  %65 = add i32 %62, 32
  %66 = or disjoint i32 %65, %60
  %67 = or disjoint i32 %66, 4
  %68 = call i32 asm "csrr $0, $1", "=r,i"(i32 4035) #4, !srcloc !24
  %69 = getelementptr inbounds nuw half, ptr %25, i32 %57
  %70 = getelementptr i16, ptr %69, i32 %60
  %71 = getelementptr i16, ptr %70, i32 %62
  %72 = load float, ptr %71, align 4, !tbaa !25
  %73 = getelementptr inbounds nuw i16, ptr %69, i32 %64
  %74 = load float, ptr %73, align 4, !tbaa !25
  %75 = getelementptr inbounds nuw i16, ptr %69, i32 %66
  %76 = load float, ptr %75, align 4, !tbaa !25
  %77 = getelementptr inbounds nuw i16, ptr %69, i32 %67
  %78 = load float, ptr %77, align 4, !tbaa !25
  %79 = sub i32 %55, %68
  %80 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %72, float %74, float %76, float %78, i32 %79, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00) #5, !srcloc !27
  %81 = extractvalue { float, float, float, float, float, float, float, float } %80, 0
  %82 = extractvalue { float, float, float, float, float, float, float, float } %80, 1
  %83 = extractvalue { float, float, float, float, float, float, float, float } %80, 2
  %84 = extractvalue { float, float, float, float, float, float, float, float } %80, 3
  %85 = extractvalue { float, float, float, float, float, float, float, float } %80, 4
  %86 = extractvalue { float, float, float, float, float, float, float, float } %80, 5
  %87 = extractvalue { float, float, float, float, float, float, float, float } %80, 6
  %88 = extractvalue { float, float, float, float, float, float, float, float } %80, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %29, i32 %27) #5, !srcloc !22
  %89 = or disjoint i32 %57, 8
  %90 = getelementptr inbounds nuw half, ptr %25, i32 %89
  %91 = getelementptr i16, ptr %90, i32 %60
  %92 = getelementptr i16, ptr %91, i32 %62
  %93 = load float, ptr %92, align 4, !tbaa !25
  %94 = getelementptr inbounds nuw i16, ptr %90, i32 %64
  %95 = load float, ptr %94, align 4, !tbaa !25
  %96 = getelementptr inbounds nuw i16, ptr %90, i32 %66
  %97 = load float, ptr %96, align 4, !tbaa !25
  %98 = getelementptr inbounds nuw i16, ptr %90, i32 %67
  %99 = load float, ptr %98, align 4, !tbaa !25
  %100 = getelementptr inbounds nuw i8, ptr %25, i32 640
  %101 = ptrtoint ptr %100 to i32
  %102 = sub i32 %101, %68
  %103 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %93, float %95, float %97, float %99, i32 %102, float %81, float %82, float %83, float %84, float %85, float %86, float %87, float %88) #5, !srcloc !27
  %104 = extractvalue { float, float, float, float, float, float, float, float } %103, 0
  %105 = extractvalue { float, float, float, float, float, float, float, float } %103, 1
  %106 = extractvalue { float, float, float, float, float, float, float, float } %103, 2
  %107 = extractvalue { float, float, float, float, float, float, float, float } %103, 3
  %108 = extractvalue { float, float, float, float, float, float, float, float } %103, 4
  %109 = extractvalue { float, float, float, float, float, float, float, float } %103, 5
  %110 = extractvalue { float, float, float, float, float, float, float, float } %103, 6
  %111 = extractvalue { float, float, float, float, float, float, float, float } %103, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %29, i32 %27) #5, !srcloc !22
  %112 = getelementptr inbounds nuw i8, ptr %25, i32 768
  %113 = shl i32 %21, 3
  %114 = and i32 %113, -32
  %115 = getelementptr inbounds nuw float, ptr %112, i32 %114
  %116 = and i32 %58, 1
  %117 = shl i32 %58, 2
  %118 = and i32 %117, -8
  %119 = getelementptr inbounds nuw float, ptr %115, i32 %118
  %120 = getelementptr inbounds nuw float, ptr %119, i32 %116
  store float %104, ptr %120, align 4, !tbaa !25
  %121 = getelementptr inbounds nuw i8, ptr %120, i32 64
  store float %105, ptr %121, align 4, !tbaa !25
  %122 = getelementptr inbounds nuw i8, ptr %120, i32 8
  store float %106, ptr %122, align 4, !tbaa !25
  %123 = getelementptr inbounds nuw i8, ptr %120, i32 72
  store float %107, ptr %123, align 4, !tbaa !25
  %124 = getelementptr inbounds nuw i8, ptr %120, i32 16
  store float %108, ptr %124, align 4, !tbaa !25
  %125 = getelementptr inbounds nuw i8, ptr %120, i32 80
  store float %109, ptr %125, align 4, !tbaa !25
  %126 = getelementptr inbounds nuw i8, ptr %120, i32 24
  store float %110, ptr %126, align 4, !tbaa !25
  %127 = getelementptr inbounds nuw i8, ptr %120, i32 88
  store float %111, ptr %127, align 4, !tbaa !25
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %29, i32 %27) #5, !srcloc !22
  %128 = icmp ult i32 %21, 128
  br i1 %128, label %129, label %141

129:                                              ; preds = %54
  %130 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !19
  %131 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %130)
  %132 = shl i32 %131, 4
  %133 = getelementptr inbounds nuw i8, ptr %20, i32 24
  %134 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !23
  %135 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %134)
  %136 = shl i32 %135, 3
  %137 = getelementptr inbounds nuw i8, ptr %20, i32 28
  %138 = getelementptr inbounds nuw i8, ptr %20, i32 16
  %139 = load i32, ptr %133, align 8, !tbaa !28
  %140 = load i32, ptr %137, align 4, !tbaa !32
  br label %142

141:                                              ; preds = %160, %54
  ret void

142:                                              ; preds = %129, %160
  %143 = phi i32 [ %21, %129 ], [ %161, %160 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  %144 = lshr i32 %143, 3
  %145 = or disjoint i32 %132, %144
  %146 = icmp slt i32 %145, %139
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  %147 = and i32 %143, 7
  %148 = or disjoint i32 %136, %147
  %149 = icmp slt i32 %148, %140
  %150 = and i1 %146, %149
  br i1 %150, label %151, label %160

151:                                              ; preds = %142
  %152 = getelementptr inbounds nuw float, ptr %112, i32 %143
  %153 = load float, ptr %152, align 4, !tbaa !25
  %154 = load i64, ptr %138, align 8, !tbaa !33
  %155 = trunc i64 %154 to i32
  %156 = inttoptr i32 %155 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  %157 = mul i32 %140, %145
  %158 = getelementptr inbounds float, ptr %156, i32 %157
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  %159 = getelementptr inbounds float, ptr %158, i32 %148
  store float %153, ptr %159, align 4, !tbaa !25
  br label %160

160:                                              ; preds = %142, %151
  %161 = add i32 %143, %23
  %162 = icmp ult i32 %161, 128
  br i1 %162, label %142, label %141, !llvm.loop !34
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
!12 = !{i64 2147653925}
!13 = !{i64 2147655079}
!14 = !{i64 2149219790}
!15 = !{i64 2147656942}
!16 = !{i64 2147656321}
!17 = !{i64 2147656735}
!18 = !{i64 58147}
!19 = !{i64 2147654458}
!20 = !{i64 2147653447}
!21 = !{i64 2149206370, i64 2149206402}
!22 = !{i64 42475}
!23 = !{i64 2147654665}
!24 = !{i64 2149186447}
!25 = !{!26, !26, i64 0}
!26 = !{!"float", !10, i64 0}
!27 = !{i64 1266233}
!28 = !{!29, !31, i64 24}
!29 = !{!"_ZTS10KernelArgs", !30, i64 0, !30, i64 8, !30, i64 16, !31, i64 24, !31, i64 28, !31, i64 32}
!30 = !{!"long long", !10, i64 0}
!31 = !{!"int", !10, i64 0}
!32 = !{!29, !31, i64 28}
!33 = !{!29, !30, i64 16}
!34 = distinct !{!34, !35}
!35 = !{!"llvm.loop.mustprogress"}
