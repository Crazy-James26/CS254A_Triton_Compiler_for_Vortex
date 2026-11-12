; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p4-sweep-645140/compile/compile_exy9aemk/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p4-sweep-645140/compile/compile_exy9aemk/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [99 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p4-sweep-645140/compile/compile_exy9aemk/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @gemm, ptr @.str.3, ptr @.str.1, i32 22, ptr null }], section "llvm.metadata"
@llvm.used = appending global [1 x ptr] [ptr @gemm], section "llvm.metadata"

; Function Attrs: mustprogress nounwind
define dso_local void @gemm(ptr noundef %0) #0 {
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
  call void @llvm.var.annotation.p0.p0(ptr nonnull %25, ptr nonnull @.str, ptr nonnull @.str.1, i32 22, ptr null)
  %27 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #4, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %28 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #4, !srcloc !13
  %29 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %28)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #5
  %30 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #4, !srcloc !14
  %31 = inttoptr i32 %30 to ptr
  %32 = icmp ult i32 %27, 128
  br i1 %32, label %66, label %33

33:                                               ; preds = %66, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %34 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #4, !srcloc !15
  %35 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %34)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %36 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #4, !srcloc !16
  %37 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %36)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %38 = getelementptr inbounds nuw i8, ptr %26, i32 32
  %39 = load i32, ptr %38, align 8, !tbaa !18
  %40 = add i32 %39, 15
  %41 = icmp sgt i32 %40, 15
  br i1 %41, label %42, label %71

42:                                               ; preds = %33
  %43 = getelementptr inbounds nuw i8, ptr %31, i32 512
  %44 = add i32 %35, 256
  %45 = call i32 asm "csrr $0, $1", "=r,i"(i32 3281) #4, !srcloc !22
  %46 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %45)
  %47 = icmp eq i32 %46, 0
  %48 = shl i32 %44, 4
  %49 = ptrtoint ptr %43 to i32
  %50 = getelementptr inbounds nuw i8, ptr %31, i32 1024
  %51 = or disjoint i32 %48, 1
  %52 = ptrtoint ptr %50 to i32
  %53 = getelementptr inbounds nuw i8, ptr %31, i32 1280
  %54 = and i32 %27, 536870908
  %55 = shl i32 %27, 4
  %56 = and i32 %55, -64
  %57 = shl i32 %27, 3
  %58 = and i32 %57, -32
  %59 = getelementptr inbounds nuw float, ptr %53, i32 %58
  %60 = getelementptr inbounds nuw i8, ptr %31, i32 1792
  %61 = getelementptr inbounds nuw half, ptr %43, i32 %56
  %62 = or disjoint i32 %56, 8
  %63 = getelementptr inbounds nuw half, ptr %43, i32 %62
  %64 = getelementptr inbounds nuw i8, ptr %31, i32 1152
  %65 = ptrtoint ptr %64 to i32
  br label %84

66:                                               ; preds = %1, %66
  %67 = phi i32 [ %69, %66 ], [ %27, %1 ]
  %68 = getelementptr inbounds nuw float, ptr %31, i32 %67
  store float 0.000000e+00, ptr %68, align 4, !tbaa !23
  %69 = add i32 %67, %29
  %70 = icmp ult i32 %69, 128
  br i1 %70, label %66, label %33, !llvm.loop !25

71:                                               ; preds = %202, %33
  br i1 %32, label %72, label %215

72:                                               ; preds = %71
  %73 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !27
  %74 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %73)
  %75 = shl i32 %74, 4
  %76 = getelementptr inbounds nuw i8, ptr %26, i32 24
  %77 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !28
  %78 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %77)
  %79 = shl i32 %78, 3
  %80 = getelementptr inbounds nuw i8, ptr %26, i32 28
  %81 = getelementptr inbounds nuw i8, ptr %26, i32 16
  %82 = load i32, ptr %76, align 8, !tbaa !29
  %83 = load i32, ptr %80, align 4, !tbaa !30
  br label %216

84:                                               ; preds = %42, %202
  %85 = phi i32 [ 0, %42 ], [ %203, %202 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  br i1 %47, label %86, label %99

86:                                               ; preds = %84
  %87 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %44, i32 -2147483647) #5, !srcloc !31
  %88 = shl i32 %85, 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  %89 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !27
  %90 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %89)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  %91 = shl i32 %90, 4
  %92 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %48, i32 %88, i32 %91, i32 %49) #5, !srcloc !32
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %92) #5, !srcloc !33
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %44, i32 %37) #5, !srcloc !17
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  %93 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %44, i32 -2147483647) #5, !srcloc !31
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %94 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !28
  %95 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %94)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  %96 = shl i32 %95, 3
  %97 = shl i32 %85, 4
  %98 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %51, i32 %96, i32 %97, i32 %52) #5, !srcloc !32
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %98) #5, !srcloc !33
  br label %100

99:                                               ; preds = %84
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %44, i32 %37) #5, !srcloc !17
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  br label %100

100:                                              ; preds = %99, %86
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %44, i32 %37) #5, !srcloc !17
  %101 = call i32 asm "csrr $0, $1", "=r,i"(i32 3264) #4, !srcloc !34
  %102 = lshr i32 %101, 1
  %103 = add nuw i32 %102, %54
  %104 = and i32 %101, 1
  %105 = shl i32 %103, 3
  %106 = or disjoint i32 %105, %104
  %107 = getelementptr inbounds nuw float, ptr %31, i32 %106
  %108 = load float, ptr %107, align 4, !tbaa !23
  %109 = shl i32 %103, 3
  %110 = add i32 %109, 16
  %111 = or disjoint i32 %110, %104
  %112 = getelementptr inbounds nuw float, ptr %31, i32 %111
  %113 = load float, ptr %112, align 4, !tbaa !23
  %114 = or disjoint i32 %104, 2
  %115 = or disjoint i32 %105, %114
  %116 = getelementptr inbounds nuw float, ptr %31, i32 %115
  %117 = load float, ptr %116, align 4, !tbaa !23
  %118 = or disjoint i32 %110, %114
  %119 = getelementptr inbounds nuw float, ptr %31, i32 %118
  %120 = load float, ptr %119, align 4, !tbaa !23
  %121 = or disjoint i32 %104, 4
  %122 = or disjoint i32 %105, %121
  %123 = getelementptr inbounds nuw float, ptr %31, i32 %122
  %124 = load float, ptr %123, align 4, !tbaa !23
  %125 = or disjoint i32 %110, %121
  %126 = getelementptr inbounds nuw float, ptr %31, i32 %125
  %127 = load float, ptr %126, align 4, !tbaa !23
  %128 = or disjoint i32 %104, 6
  %129 = or disjoint i32 %105, %128
  %130 = getelementptr inbounds nuw float, ptr %31, i32 %129
  %131 = load float, ptr %130, align 4, !tbaa !23
  %132 = or disjoint i32 %110, %128
  %133 = getelementptr inbounds nuw float, ptr %31, i32 %132
  %134 = load float, ptr %133, align 4, !tbaa !23
  %135 = shl i32 %101, 1
  %136 = and i32 %135, 2
  %137 = shl i32 %102, 4
  %138 = or disjoint i32 %136, %137
  %139 = or disjoint i32 %138, 4
  %140 = add i32 %137, 32
  %141 = or disjoint i32 %140, %136
  %142 = or disjoint i32 %141, 4
  %143 = call i32 asm "csrr $0, $1", "=r,i"(i32 4035) #4, !srcloc !35
  %144 = getelementptr i16, ptr %61, i32 %136
  %145 = getelementptr i16, ptr %144, i32 %137
  %146 = load float, ptr %145, align 4, !tbaa !23
  %147 = getelementptr inbounds nuw i16, ptr %61, i32 %139
  %148 = load float, ptr %147, align 4, !tbaa !23
  %149 = getelementptr inbounds nuw i16, ptr %61, i32 %141
  %150 = load float, ptr %149, align 4, !tbaa !23
  %151 = getelementptr inbounds nuw i16, ptr %61, i32 %142
  %152 = load float, ptr %151, align 4, !tbaa !23
  %153 = sub i32 %52, %143
  %154 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %146, float %148, float %150, float %152, i32 %153, float %108, float %113, float %117, float %120, float %124, float %127, float %131, float %134) #5, !srcloc !36
  %155 = extractvalue { float, float, float, float, float, float, float, float } %154, 0
  %156 = extractvalue { float, float, float, float, float, float, float, float } %154, 1
  %157 = extractvalue { float, float, float, float, float, float, float, float } %154, 2
  %158 = extractvalue { float, float, float, float, float, float, float, float } %154, 3
  %159 = extractvalue { float, float, float, float, float, float, float, float } %154, 4
  %160 = extractvalue { float, float, float, float, float, float, float, float } %154, 5
  %161 = extractvalue { float, float, float, float, float, float, float, float } %154, 6
  %162 = extractvalue { float, float, float, float, float, float, float, float } %154, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %163 = getelementptr i16, ptr %63, i32 %136
  %164 = getelementptr i16, ptr %163, i32 %137
  %165 = load float, ptr %164, align 4, !tbaa !23
  %166 = getelementptr inbounds nuw i16, ptr %63, i32 %139
  %167 = load float, ptr %166, align 4, !tbaa !23
  %168 = getelementptr inbounds nuw i16, ptr %63, i32 %141
  %169 = load float, ptr %168, align 4, !tbaa !23
  %170 = getelementptr inbounds nuw i16, ptr %63, i32 %142
  %171 = load float, ptr %170, align 4, !tbaa !23
  %172 = sub i32 %65, %143
  %173 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %165, float %167, float %169, float %171, i32 %172, float %155, float %156, float %157, float %158, float %159, float %160, float %161, float %162) #5, !srcloc !36
  %174 = extractvalue { float, float, float, float, float, float, float, float } %173, 0
  %175 = extractvalue { float, float, float, float, float, float, float, float } %173, 1
  %176 = extractvalue { float, float, float, float, float, float, float, float } %173, 2
  %177 = extractvalue { float, float, float, float, float, float, float, float } %173, 3
  %178 = extractvalue { float, float, float, float, float, float, float, float } %173, 4
  %179 = extractvalue { float, float, float, float, float, float, float, float } %173, 5
  %180 = extractvalue { float, float, float, float, float, float, float, float } %173, 6
  %181 = extractvalue { float, float, float, float, float, float, float, float } %173, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %182 = shl i32 %101, 2
  %183 = and i32 %182, -8
  %184 = getelementptr inbounds nuw float, ptr %59, i32 %183
  %185 = getelementptr inbounds nuw float, ptr %184, i32 %104
  store float %174, ptr %185, align 4, !tbaa !23
  %186 = getelementptr inbounds nuw i8, ptr %185, i32 64
  store float %175, ptr %186, align 4, !tbaa !23
  %187 = getelementptr inbounds nuw i8, ptr %185, i32 8
  store float %176, ptr %187, align 4, !tbaa !23
  %188 = getelementptr inbounds nuw i8, ptr %185, i32 72
  store float %177, ptr %188, align 4, !tbaa !23
  %189 = getelementptr inbounds nuw i8, ptr %185, i32 16
  store float %178, ptr %189, align 4, !tbaa !23
  %190 = getelementptr inbounds nuw i8, ptr %185, i32 80
  store float %179, ptr %190, align 4, !tbaa !23
  %191 = getelementptr inbounds nuw i8, ptr %185, i32 24
  store float %180, ptr %191, align 4, !tbaa !23
  %192 = getelementptr inbounds nuw i8, ptr %185, i32 88
  store float %181, ptr %192, align 4, !tbaa !23
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  br i1 %32, label %194, label %201

193:                                              ; preds = %194
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  br label %208

194:                                              ; preds = %100, %194
  %195 = phi i32 [ %199, %194 ], [ %27, %100 ]
  %196 = getelementptr inbounds nuw float, ptr %53, i32 %195
  %197 = load float, ptr %196, align 4, !tbaa !23
  %198 = getelementptr inbounds nuw float, ptr %60, i32 %195
  store float %197, ptr %198, align 4, !tbaa !23
  %199 = add i32 %195, %29
  %200 = icmp ult i32 %199, 128
  br i1 %200, label %194, label %193, !llvm.loop !37

201:                                              ; preds = %100
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  br label %202

202:                                              ; preds = %208, %201
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %23) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %23) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %203 = add nuw nsw i32 %85, 1
  %204 = load i32, ptr %38, align 8, !tbaa !18
  %205 = add i32 %204, 15
  %206 = sdiv i32 %205, 16
  %207 = icmp slt i32 %203, %206
  br i1 %207, label %84, label %71, !llvm.loop !38

208:                                              ; preds = %193, %208
  %209 = phi i32 [ %213, %208 ], [ %27, %193 ]
  %210 = getelementptr inbounds nuw float, ptr %60, i32 %209
  %211 = load float, ptr %210, align 4, !tbaa !23
  %212 = getelementptr inbounds nuw float, ptr %31, i32 %209
  store float %211, ptr %212, align 4, !tbaa !23
  %213 = add i32 %209, %29
  %214 = icmp ult i32 %213, 128
  br i1 %214, label %208, label %202, !llvm.loop !39

215:                                              ; preds = %234, %71
  ret void

216:                                              ; preds = %72, %234
  %217 = phi i32 [ %27, %72 ], [ %235, %234 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  %218 = lshr i32 %217, 3
  %219 = or disjoint i32 %75, %218
  %220 = icmp slt i32 %219, %82
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  %221 = and i32 %217, 7
  %222 = or disjoint i32 %79, %221
  %223 = icmp slt i32 %222, %83
  %224 = and i1 %220, %223
  br i1 %224, label %225, label %234

225:                                              ; preds = %216
  %226 = getelementptr inbounds nuw float, ptr %31, i32 %217
  %227 = load float, ptr %226, align 4, !tbaa !23
  %228 = load i64, ptr %81, align 8, !tbaa !40
  %229 = trunc i64 %228 to i32
  %230 = inttoptr i32 %229 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  %231 = mul i32 %83, %219
  %232 = getelementptr inbounds float, ptr %230, i32 %231
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  %233 = getelementptr inbounds float, ptr %232, i32 %222
  store float %227, ptr %233, align 4, !tbaa !23
  br label %234

234:                                              ; preds = %216, %225
  %235 = add i32 %217, %29
  %236 = icmp ult i32 %235, 128
  br i1 %236, label %216, label %215, !llvm.loop !41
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
!12 = !{i64 2147654832}
!13 = !{i64 2147655986}
!14 = !{i64 2148819575}
!15 = !{i64 2147657228}
!16 = !{i64 2147657849}
!17 = !{i64 43382}
!18 = !{!19, !21, i64 32}
!19 = !{!"_ZTS10KernelArgs", !20, i64 0, !20, i64 8, !20, i64 16, !21, i64 24, !21, i64 28, !21, i64 32}
!20 = !{!"long long", !10, i64 0}
!21 = !{!"int", !10, i64 0}
!22 = !{i64 2147657642}
!23 = !{!24, !24, i64 0}
!24 = !{!"float", !10, i64 0}
!25 = distinct !{!25, !26}
!26 = !{!"llvm.loop.mustprogress"}
!27 = !{i64 2147655365}
!28 = !{i64 2147655572}
!29 = !{!19, !21, i64 24}
!30 = !{!19, !21, i64 28}
!31 = !{i64 59054}
!32 = !{i64 2147654354}
!33 = !{i64 2148806155, i64 2148806187}
!34 = !{i64 2147651922}
!35 = !{i64 2148786232}
!36 = !{i64 236626}
!37 = distinct !{!37, !26}
!38 = distinct !{!38, !26}
!39 = distinct !{!39, !26}
!40 = !{!19, !20, i64 16}
!41 = distinct !{!41, !26}
