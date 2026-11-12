; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645885/compile/compile_sm9b1q_o/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645885/compile/compile_sm9b1q_o/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645885/compile/compile_sm9b1q_o/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @gemm, ptr @.str.3, ptr @.str.1, i32 23, ptr null }], section "llvm.metadata"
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
  call void @llvm.var.annotation.p0.p0(ptr nonnull %25, ptr nonnull @.str, ptr nonnull @.str.1, i32 23, ptr null)
  %27 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #4, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %28 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #4, !srcloc !13
  %29 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %28)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #5
  %30 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #4, !srcloc !14
  %31 = inttoptr i32 %30 to ptr
  %32 = icmp ult i32 %27, 128
  br i1 %32, label %60, label %33

33:                                               ; preds = %60, %1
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
  %40 = add i32 %39, 7
  %41 = icmp sgt i32 %40, 7
  br i1 %41, label %42, label %65

42:                                               ; preds = %33
  %43 = getelementptr inbounds nuw i8, ptr %31, i32 512
  %44 = add i32 %35, 256
  %45 = call i32 asm "csrr $0, $1", "=r,i"(i32 3281) #4, !srcloc !22
  %46 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %45)
  %47 = icmp eq i32 %46, 0
  %48 = shl i32 %44, 4
  %49 = ptrtoint ptr %43 to i32
  %50 = getelementptr inbounds nuw i8, ptr %31, i32 768
  %51 = or disjoint i32 %48, 1
  %52 = ptrtoint ptr %50 to i32
  %53 = getelementptr inbounds nuw i8, ptr %31, i32 896
  %54 = and i32 %27, 536870908
  %55 = shl i32 %27, 3
  %56 = and i32 %55, -32
  %57 = getelementptr inbounds nuw half, ptr %43, i32 %56
  %58 = getelementptr inbounds nuw float, ptr %53, i32 %56
  %59 = getelementptr inbounds nuw i8, ptr %31, i32 1408
  br label %78

60:                                               ; preds = %1, %60
  %61 = phi i32 [ %63, %60 ], [ %27, %1 ]
  %62 = getelementptr inbounds nuw float, ptr %31, i32 %61
  store float 0.000000e+00, ptr %62, align 4, !tbaa !23
  %63 = add i32 %61, %29
  %64 = icmp ult i32 %63, 128
  br i1 %64, label %60, label %33, !llvm.loop !25

65:                                               ; preds = %175, %33
  br i1 %32, label %66, label %188

66:                                               ; preds = %65
  %67 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !27
  %68 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %67)
  %69 = shl i32 %68, 4
  %70 = getelementptr inbounds nuw i8, ptr %26, i32 24
  %71 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !28
  %72 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %71)
  %73 = shl i32 %72, 3
  %74 = getelementptr inbounds nuw i8, ptr %26, i32 28
  %75 = getelementptr inbounds nuw i8, ptr %26, i32 16
  %76 = load i32, ptr %70, align 8, !tbaa !29
  %77 = load i32, ptr %74, align 4, !tbaa !30
  br label %189

78:                                               ; preds = %42, %175
  %79 = phi i32 [ 0, %42 ], [ %176, %175 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  br i1 %47, label %80, label %93

80:                                               ; preds = %78
  %81 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %44, i32 -2147483647) #5, !srcloc !31
  %82 = shl i32 %79, 3
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  %83 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !27
  %84 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %83)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  %85 = shl i32 %84, 4
  %86 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %48, i32 %82, i32 %85, i32 %49) #5, !srcloc !32
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %86) #5, !srcloc !33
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
  %87 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %44, i32 -2147483647) #5, !srcloc !31
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %88 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !28
  %89 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %88)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  %90 = shl i32 %89, 3
  %91 = shl i32 %79, 3
  %92 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %51, i32 %90, i32 %91, i32 %52) #5, !srcloc !32
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %92) #5, !srcloc !33
  br label %94

93:                                               ; preds = %78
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
  br label %94

94:                                               ; preds = %93, %80
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %44, i32 %37) #5, !srcloc !17
  %95 = call i32 asm "csrr $0, $1", "=r,i"(i32 3264) #4, !srcloc !34
  %96 = lshr i32 %95, 1
  %97 = add nuw i32 %96, %54
  %98 = and i32 %95, 1
  %99 = shl i32 %97, 3
  %100 = or disjoint i32 %99, %98
  %101 = getelementptr inbounds nuw float, ptr %31, i32 %100
  %102 = load float, ptr %101, align 4, !tbaa !23
  %103 = shl i32 %97, 3
  %104 = add i32 %103, 16
  %105 = or disjoint i32 %104, %98
  %106 = getelementptr inbounds nuw float, ptr %31, i32 %105
  %107 = load float, ptr %106, align 4, !tbaa !23
  %108 = or disjoint i32 %98, 2
  %109 = or disjoint i32 %99, %108
  %110 = getelementptr inbounds nuw float, ptr %31, i32 %109
  %111 = load float, ptr %110, align 4, !tbaa !23
  %112 = or disjoint i32 %104, %108
  %113 = getelementptr inbounds nuw float, ptr %31, i32 %112
  %114 = load float, ptr %113, align 4, !tbaa !23
  %115 = or disjoint i32 %98, 4
  %116 = or disjoint i32 %99, %115
  %117 = getelementptr inbounds nuw float, ptr %31, i32 %116
  %118 = load float, ptr %117, align 4, !tbaa !23
  %119 = or disjoint i32 %104, %115
  %120 = getelementptr inbounds nuw float, ptr %31, i32 %119
  %121 = load float, ptr %120, align 4, !tbaa !23
  %122 = or disjoint i32 %98, 6
  %123 = or disjoint i32 %99, %122
  %124 = getelementptr inbounds nuw float, ptr %31, i32 %123
  %125 = load float, ptr %124, align 4, !tbaa !23
  %126 = or disjoint i32 %104, %122
  %127 = getelementptr inbounds nuw float, ptr %31, i32 %126
  %128 = load float, ptr %127, align 4, !tbaa !23
  %129 = shl i32 %95, 1
  %130 = and i32 %129, 2
  %131 = shl i32 %96, 3
  %132 = getelementptr i16, ptr %57, i32 %130
  %133 = getelementptr i16, ptr %132, i32 %131
  %134 = load float, ptr %133, align 4, !tbaa !23
  %135 = or disjoint i32 %130, %131
  %136 = or disjoint i32 %135, 4
  %137 = getelementptr inbounds nuw i16, ptr %57, i32 %136
  %138 = load float, ptr %137, align 4, !tbaa !23
  %139 = add i32 %131, 16
  %140 = or disjoint i32 %139, %130
  %141 = getelementptr inbounds nuw i16, ptr %57, i32 %140
  %142 = load float, ptr %141, align 4, !tbaa !23
  %143 = or disjoint i32 %140, 4
  %144 = getelementptr inbounds nuw i16, ptr %57, i32 %143
  %145 = load float, ptr %144, align 4, !tbaa !23
  %146 = call i32 asm "csrr $0, $1", "=r,i"(i32 4035) #4, !srcloc !35
  %147 = sub i32 %52, %146
  %148 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %134, float %138, float %142, float %145, i32 %147, float %102, float %107, float %111, float %114, float %118, float %121, float %125, float %128) #5, !srcloc !36
  %149 = extractvalue { float, float, float, float, float, float, float, float } %148, 0
  %150 = extractvalue { float, float, float, float, float, float, float, float } %148, 1
  %151 = extractvalue { float, float, float, float, float, float, float, float } %148, 2
  %152 = extractvalue { float, float, float, float, float, float, float, float } %148, 3
  %153 = extractvalue { float, float, float, float, float, float, float, float } %148, 4
  %154 = extractvalue { float, float, float, float, float, float, float, float } %148, 5
  %155 = extractvalue { float, float, float, float, float, float, float, float } %148, 6
  %156 = extractvalue { float, float, float, float, float, float, float, float } %148, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %157 = getelementptr inbounds nuw float, ptr %58, i32 %131
  %158 = getelementptr inbounds nuw float, ptr %157, i32 %98
  store float %149, ptr %158, align 4, !tbaa !23
  %159 = getelementptr inbounds nuw i8, ptr %158, i32 64
  store float %150, ptr %159, align 4, !tbaa !23
  %160 = getelementptr inbounds nuw i8, ptr %158, i32 8
  store float %151, ptr %160, align 4, !tbaa !23
  %161 = getelementptr inbounds nuw i8, ptr %158, i32 72
  store float %152, ptr %161, align 4, !tbaa !23
  %162 = getelementptr inbounds nuw i8, ptr %158, i32 16
  store float %153, ptr %162, align 4, !tbaa !23
  %163 = getelementptr inbounds nuw i8, ptr %158, i32 80
  store float %154, ptr %163, align 4, !tbaa !23
  %164 = getelementptr inbounds nuw i8, ptr %158, i32 24
  store float %155, ptr %164, align 4, !tbaa !23
  %165 = getelementptr inbounds nuw i8, ptr %158, i32 88
  store float %156, ptr %165, align 4, !tbaa !23
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  br i1 %32, label %167, label %174

166:                                              ; preds = %167
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  br label %181

167:                                              ; preds = %94, %167
  %168 = phi i32 [ %172, %167 ], [ %27, %94 ]
  %169 = getelementptr inbounds nuw float, ptr %53, i32 %168
  %170 = load float, ptr %169, align 4, !tbaa !23
  %171 = getelementptr inbounds nuw float, ptr %59, i32 %168
  store float %170, ptr %171, align 4, !tbaa !23
  %172 = add i32 %168, %29
  %173 = icmp ult i32 %172, 128
  br i1 %173, label %167, label %166, !llvm.loop !37

174:                                              ; preds = %94
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  br label %175

175:                                              ; preds = %181, %174
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %23) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %23) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %176 = add nuw nsw i32 %79, 1
  %177 = load i32, ptr %38, align 8, !tbaa !18
  %178 = add i32 %177, 7
  %179 = sdiv i32 %178, 8
  %180 = icmp slt i32 %176, %179
  br i1 %180, label %78, label %65, !llvm.loop !38

181:                                              ; preds = %166, %181
  %182 = phi i32 [ %186, %181 ], [ %27, %166 ]
  %183 = getelementptr inbounds nuw float, ptr %59, i32 %182
  %184 = load float, ptr %183, align 4, !tbaa !23
  %185 = getelementptr inbounds nuw float, ptr %31, i32 %182
  store float %184, ptr %185, align 4, !tbaa !23
  %186 = add i32 %182, %29
  %187 = icmp ult i32 %186, 128
  br i1 %187, label %181, label %175, !llvm.loop !39

188:                                              ; preds = %207, %65
  ret void

189:                                              ; preds = %66, %207
  %190 = phi i32 [ %27, %66 ], [ %208, %207 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  %191 = lshr i32 %190, 3
  %192 = or disjoint i32 %69, %191
  %193 = icmp slt i32 %192, %76
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  %194 = and i32 %190, 7
  %195 = or disjoint i32 %73, %194
  %196 = icmp slt i32 %195, %77
  %197 = and i1 %193, %196
  br i1 %197, label %198, label %207

198:                                              ; preds = %189
  %199 = getelementptr inbounds nuw float, ptr %31, i32 %190
  %200 = load float, ptr %199, align 4, !tbaa !23
  %201 = load i64, ptr %75, align 8, !tbaa !40
  %202 = trunc i64 %201 to i32
  %203 = inttoptr i32 %202 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  %204 = mul i32 %77, %192
  %205 = getelementptr inbounds float, ptr %203, i32 %204
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  %206 = getelementptr inbounds float, ptr %205, i32 %195
  store float %200, ptr %206, align 4, !tbaa !23
  br label %207

207:                                              ; preds = %189, %198
  %208 = add i32 %190, %29
  %209 = icmp ult i32 %208, 128
  br i1 %209, label %189, label %188, !llvm.loop !41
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
!12 = !{i64 2147654840}
!13 = !{i64 2147655994}
!14 = !{i64 2149220705}
!15 = !{i64 2147657236}
!16 = !{i64 2147657857}
!17 = !{i64 43390}
!18 = !{!19, !21, i64 32}
!19 = !{!"_ZTS10KernelArgs", !20, i64 0, !20, i64 8, !20, i64 16, !21, i64 24, !21, i64 28, !21, i64 32}
!20 = !{!"long long", !10, i64 0}
!21 = !{!"int", !10, i64 0}
!22 = !{i64 2147657650}
!23 = !{!24, !24, i64 0}
!24 = !{!"float", !10, i64 0}
!25 = distinct !{!25, !26}
!26 = !{!"llvm.loop.mustprogress"}
!27 = !{i64 2147655373}
!28 = !{i64 2147655580}
!29 = !{!19, !21, i64 24}
!30 = !{!19, !21, i64 28}
!31 = !{i64 59062}
!32 = !{i64 2147654362}
!33 = !{i64 2149207285, i64 2149207317}
!34 = !{i64 2147651930}
!35 = !{i64 2149187362}
!36 = !{i64 1267148}
!37 = distinct !{!37, !26}
!38 = distinct !{!38, !26}
!39 = distinct !{!39, !26}
!40 = !{!19, !20, i64 16}
!41 = distinct !{!41, !26}
