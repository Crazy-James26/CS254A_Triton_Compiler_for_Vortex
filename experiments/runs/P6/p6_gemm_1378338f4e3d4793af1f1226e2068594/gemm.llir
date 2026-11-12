; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645885/compile/compile_s7ijl48h/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645885/compile/compile_s7ijl48h/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645885/compile/compile_s7ijl48h/kernel.cpp\00", section "llvm.metadata"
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
  br i1 %32, label %74, label %33

33:                                               ; preds = %74, %1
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
  %40 = add i32 %39, 31
  %41 = icmp sgt i32 %40, 31
  br i1 %41, label %42, label %79

42:                                               ; preds = %33
  %43 = getelementptr inbounds nuw i8, ptr %31, i32 512
  %44 = add i32 %35, 256
  %45 = call i32 asm "csrr $0, $1", "=r,i"(i32 3281) #4, !srcloc !22
  %46 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %45)
  %47 = icmp eq i32 %46, 0
  %48 = shl i32 %44, 4
  %49 = ptrtoint ptr %43 to i32
  %50 = getelementptr inbounds nuw i8, ptr %31, i32 1536
  %51 = or disjoint i32 %48, 1
  %52 = ptrtoint ptr %50 to i32
  %53 = getelementptr inbounds nuw i8, ptr %31, i32 2048
  %54 = and i32 %27, 536870908
  %55 = shl i32 %27, 5
  %56 = and i32 %55, -128
  %57 = shl i32 %27, 3
  %58 = and i32 %57, -32
  %59 = getelementptr inbounds nuw float, ptr %53, i32 %58
  %60 = getelementptr inbounds nuw i8, ptr %31, i32 2560
  %61 = getelementptr inbounds nuw half, ptr %43, i32 %56
  %62 = or disjoint i32 %56, 8
  %63 = getelementptr inbounds nuw half, ptr %43, i32 %62
  %64 = getelementptr inbounds nuw i8, ptr %31, i32 1664
  %65 = ptrtoint ptr %64 to i32
  %66 = or disjoint i32 %56, 16
  %67 = getelementptr inbounds nuw half, ptr %43, i32 %66
  %68 = getelementptr inbounds nuw i8, ptr %31, i32 1792
  %69 = ptrtoint ptr %68 to i32
  %70 = or disjoint i32 %56, 24
  %71 = getelementptr inbounds nuw half, ptr %43, i32 %70
  %72 = getelementptr inbounds nuw i8, ptr %31, i32 1920
  %73 = ptrtoint ptr %72 to i32
  br label %92

74:                                               ; preds = %1, %74
  %75 = phi i32 [ %77, %74 ], [ %27, %1 ]
  %76 = getelementptr inbounds nuw float, ptr %31, i32 %75
  store float 0.000000e+00, ptr %76, align 4, !tbaa !23
  %77 = add i32 %75, %29
  %78 = icmp ult i32 %77, 128
  br i1 %78, label %74, label %33, !llvm.loop !25

79:                                               ; preds = %248, %33
  br i1 %32, label %80, label %261

80:                                               ; preds = %79
  %81 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !27
  %82 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %81)
  %83 = shl i32 %82, 4
  %84 = getelementptr inbounds nuw i8, ptr %26, i32 24
  %85 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !28
  %86 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %85)
  %87 = shl i32 %86, 3
  %88 = getelementptr inbounds nuw i8, ptr %26, i32 28
  %89 = getelementptr inbounds nuw i8, ptr %26, i32 16
  %90 = load i32, ptr %84, align 8, !tbaa !29
  %91 = load i32, ptr %88, align 4, !tbaa !30
  br label %262

92:                                               ; preds = %42, %248
  %93 = phi i32 [ 0, %42 ], [ %249, %248 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  br i1 %47, label %94, label %107

94:                                               ; preds = %92
  %95 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %44, i32 -2147483647) #5, !srcloc !31
  %96 = shl i32 %93, 5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  %97 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !27
  %98 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %97)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  %99 = shl i32 %98, 4
  %100 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %48, i32 %96, i32 %99, i32 %49) #5, !srcloc !32
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %100) #5, !srcloc !33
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
  %101 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %44, i32 -2147483647) #5, !srcloc !31
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %102 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !28
  %103 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %102)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  %104 = shl i32 %103, 3
  %105 = shl i32 %93, 5
  %106 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %51, i32 %104, i32 %105, i32 %52) #5, !srcloc !32
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %106) #5, !srcloc !33
  br label %108

107:                                              ; preds = %92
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
  br label %108

108:                                              ; preds = %107, %94
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %44, i32 %37) #5, !srcloc !17
  %109 = call i32 asm "csrr $0, $1", "=r,i"(i32 3264) #4, !srcloc !34
  %110 = lshr i32 %109, 1
  %111 = add nuw i32 %110, %54
  %112 = and i32 %109, 1
  %113 = shl i32 %111, 3
  %114 = or disjoint i32 %113, %112
  %115 = getelementptr inbounds nuw float, ptr %31, i32 %114
  %116 = load float, ptr %115, align 4, !tbaa !23
  %117 = shl i32 %111, 3
  %118 = add i32 %117, 16
  %119 = or disjoint i32 %118, %112
  %120 = getelementptr inbounds nuw float, ptr %31, i32 %119
  %121 = load float, ptr %120, align 4, !tbaa !23
  %122 = or disjoint i32 %112, 2
  %123 = or disjoint i32 %113, %122
  %124 = getelementptr inbounds nuw float, ptr %31, i32 %123
  %125 = load float, ptr %124, align 4, !tbaa !23
  %126 = or disjoint i32 %118, %122
  %127 = getelementptr inbounds nuw float, ptr %31, i32 %126
  %128 = load float, ptr %127, align 4, !tbaa !23
  %129 = or disjoint i32 %112, 4
  %130 = or disjoint i32 %113, %129
  %131 = getelementptr inbounds nuw float, ptr %31, i32 %130
  %132 = load float, ptr %131, align 4, !tbaa !23
  %133 = or disjoint i32 %118, %129
  %134 = getelementptr inbounds nuw float, ptr %31, i32 %133
  %135 = load float, ptr %134, align 4, !tbaa !23
  %136 = or disjoint i32 %112, 6
  %137 = or disjoint i32 %113, %136
  %138 = getelementptr inbounds nuw float, ptr %31, i32 %137
  %139 = load float, ptr %138, align 4, !tbaa !23
  %140 = or disjoint i32 %118, %136
  %141 = getelementptr inbounds nuw float, ptr %31, i32 %140
  %142 = load float, ptr %141, align 4, !tbaa !23
  %143 = shl i32 %109, 1
  %144 = and i32 %143, 2
  %145 = shl i32 %110, 5
  %146 = or disjoint i32 %144, %145
  %147 = or disjoint i32 %146, 4
  %148 = add i32 %145, 64
  %149 = or disjoint i32 %148, %144
  %150 = or disjoint i32 %149, 4
  %151 = call i32 asm "csrr $0, $1", "=r,i"(i32 4035) #4, !srcloc !35
  %152 = getelementptr i16, ptr %61, i32 %144
  %153 = getelementptr i16, ptr %152, i32 %145
  %154 = load float, ptr %153, align 4, !tbaa !23
  %155 = getelementptr inbounds nuw i16, ptr %61, i32 %147
  %156 = load float, ptr %155, align 4, !tbaa !23
  %157 = getelementptr inbounds nuw i16, ptr %61, i32 %149
  %158 = load float, ptr %157, align 4, !tbaa !23
  %159 = getelementptr inbounds nuw i16, ptr %61, i32 %150
  %160 = load float, ptr %159, align 4, !tbaa !23
  %161 = sub i32 %52, %151
  %162 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %154, float %156, float %158, float %160, i32 %161, float %116, float %121, float %125, float %128, float %132, float %135, float %139, float %142) #5, !srcloc !36
  %163 = extractvalue { float, float, float, float, float, float, float, float } %162, 0
  %164 = extractvalue { float, float, float, float, float, float, float, float } %162, 1
  %165 = extractvalue { float, float, float, float, float, float, float, float } %162, 2
  %166 = extractvalue { float, float, float, float, float, float, float, float } %162, 3
  %167 = extractvalue { float, float, float, float, float, float, float, float } %162, 4
  %168 = extractvalue { float, float, float, float, float, float, float, float } %162, 5
  %169 = extractvalue { float, float, float, float, float, float, float, float } %162, 6
  %170 = extractvalue { float, float, float, float, float, float, float, float } %162, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %171 = getelementptr i16, ptr %63, i32 %144
  %172 = getelementptr i16, ptr %171, i32 %145
  %173 = load float, ptr %172, align 4, !tbaa !23
  %174 = getelementptr inbounds nuw i16, ptr %63, i32 %147
  %175 = load float, ptr %174, align 4, !tbaa !23
  %176 = getelementptr inbounds nuw i16, ptr %63, i32 %149
  %177 = load float, ptr %176, align 4, !tbaa !23
  %178 = getelementptr inbounds nuw i16, ptr %63, i32 %150
  %179 = load float, ptr %178, align 4, !tbaa !23
  %180 = sub i32 %65, %151
  %181 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %173, float %175, float %177, float %179, i32 %180, float %163, float %164, float %165, float %166, float %167, float %168, float %169, float %170) #5, !srcloc !36
  %182 = extractvalue { float, float, float, float, float, float, float, float } %181, 0
  %183 = extractvalue { float, float, float, float, float, float, float, float } %181, 1
  %184 = extractvalue { float, float, float, float, float, float, float, float } %181, 2
  %185 = extractvalue { float, float, float, float, float, float, float, float } %181, 3
  %186 = extractvalue { float, float, float, float, float, float, float, float } %181, 4
  %187 = extractvalue { float, float, float, float, float, float, float, float } %181, 5
  %188 = extractvalue { float, float, float, float, float, float, float, float } %181, 6
  %189 = extractvalue { float, float, float, float, float, float, float, float } %181, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %190 = getelementptr i16, ptr %67, i32 %144
  %191 = getelementptr i16, ptr %190, i32 %145
  %192 = load float, ptr %191, align 4, !tbaa !23
  %193 = getelementptr inbounds nuw i16, ptr %67, i32 %147
  %194 = load float, ptr %193, align 4, !tbaa !23
  %195 = getelementptr inbounds nuw i16, ptr %67, i32 %149
  %196 = load float, ptr %195, align 4, !tbaa !23
  %197 = getelementptr inbounds nuw i16, ptr %67, i32 %150
  %198 = load float, ptr %197, align 4, !tbaa !23
  %199 = sub i32 %69, %151
  %200 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %192, float %194, float %196, float %198, i32 %199, float %182, float %183, float %184, float %185, float %186, float %187, float %188, float %189) #5, !srcloc !36
  %201 = extractvalue { float, float, float, float, float, float, float, float } %200, 0
  %202 = extractvalue { float, float, float, float, float, float, float, float } %200, 1
  %203 = extractvalue { float, float, float, float, float, float, float, float } %200, 2
  %204 = extractvalue { float, float, float, float, float, float, float, float } %200, 3
  %205 = extractvalue { float, float, float, float, float, float, float, float } %200, 4
  %206 = extractvalue { float, float, float, float, float, float, float, float } %200, 5
  %207 = extractvalue { float, float, float, float, float, float, float, float } %200, 6
  %208 = extractvalue { float, float, float, float, float, float, float, float } %200, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %209 = getelementptr i16, ptr %71, i32 %144
  %210 = getelementptr i16, ptr %209, i32 %145
  %211 = load float, ptr %210, align 4, !tbaa !23
  %212 = getelementptr inbounds nuw i16, ptr %71, i32 %147
  %213 = load float, ptr %212, align 4, !tbaa !23
  %214 = getelementptr inbounds nuw i16, ptr %71, i32 %149
  %215 = load float, ptr %214, align 4, !tbaa !23
  %216 = getelementptr inbounds nuw i16, ptr %71, i32 %150
  %217 = load float, ptr %216, align 4, !tbaa !23
  %218 = sub i32 %73, %151
  %219 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %211, float %213, float %215, float %217, i32 %218, float %201, float %202, float %203, float %204, float %205, float %206, float %207, float %208) #5, !srcloc !36
  %220 = extractvalue { float, float, float, float, float, float, float, float } %219, 0
  %221 = extractvalue { float, float, float, float, float, float, float, float } %219, 1
  %222 = extractvalue { float, float, float, float, float, float, float, float } %219, 2
  %223 = extractvalue { float, float, float, float, float, float, float, float } %219, 3
  %224 = extractvalue { float, float, float, float, float, float, float, float } %219, 4
  %225 = extractvalue { float, float, float, float, float, float, float, float } %219, 5
  %226 = extractvalue { float, float, float, float, float, float, float, float } %219, 6
  %227 = extractvalue { float, float, float, float, float, float, float, float } %219, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %228 = shl i32 %109, 2
  %229 = and i32 %228, -8
  %230 = getelementptr inbounds nuw float, ptr %59, i32 %229
  %231 = getelementptr inbounds nuw float, ptr %230, i32 %112
  store float %220, ptr %231, align 4, !tbaa !23
  %232 = getelementptr inbounds nuw i8, ptr %231, i32 64
  store float %221, ptr %232, align 4, !tbaa !23
  %233 = getelementptr inbounds nuw i8, ptr %231, i32 8
  store float %222, ptr %233, align 4, !tbaa !23
  %234 = getelementptr inbounds nuw i8, ptr %231, i32 72
  store float %223, ptr %234, align 4, !tbaa !23
  %235 = getelementptr inbounds nuw i8, ptr %231, i32 16
  store float %224, ptr %235, align 4, !tbaa !23
  %236 = getelementptr inbounds nuw i8, ptr %231, i32 80
  store float %225, ptr %236, align 4, !tbaa !23
  %237 = getelementptr inbounds nuw i8, ptr %231, i32 24
  store float %226, ptr %237, align 4, !tbaa !23
  %238 = getelementptr inbounds nuw i8, ptr %231, i32 88
  store float %227, ptr %238, align 4, !tbaa !23
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  br i1 %32, label %240, label %247

239:                                              ; preds = %240
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  br label %254

240:                                              ; preds = %108, %240
  %241 = phi i32 [ %245, %240 ], [ %27, %108 ]
  %242 = getelementptr inbounds nuw float, ptr %53, i32 %241
  %243 = load float, ptr %242, align 4, !tbaa !23
  %244 = getelementptr inbounds nuw float, ptr %60, i32 %241
  store float %243, ptr %244, align 4, !tbaa !23
  %245 = add i32 %241, %29
  %246 = icmp ult i32 %245, 128
  br i1 %246, label %240, label %239, !llvm.loop !37

247:                                              ; preds = %108
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  br label %248

248:                                              ; preds = %254, %247
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %23) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %23) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %249 = add nuw nsw i32 %93, 1
  %250 = load i32, ptr %38, align 8, !tbaa !18
  %251 = add i32 %250, 31
  %252 = sdiv i32 %251, 32
  %253 = icmp slt i32 %249, %252
  br i1 %253, label %92, label %79, !llvm.loop !38

254:                                              ; preds = %239, %254
  %255 = phi i32 [ %259, %254 ], [ %27, %239 ]
  %256 = getelementptr inbounds nuw float, ptr %60, i32 %255
  %257 = load float, ptr %256, align 4, !tbaa !23
  %258 = getelementptr inbounds nuw float, ptr %31, i32 %255
  store float %257, ptr %258, align 4, !tbaa !23
  %259 = add i32 %255, %29
  %260 = icmp ult i32 %259, 128
  br i1 %260, label %254, label %248, !llvm.loop !39

261:                                              ; preds = %280, %79
  ret void

262:                                              ; preds = %80, %280
  %263 = phi i32 [ %27, %80 ], [ %281, %280 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  %264 = lshr i32 %263, 3
  %265 = or disjoint i32 %83, %264
  %266 = icmp slt i32 %265, %90
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  %267 = and i32 %263, 7
  %268 = or disjoint i32 %87, %267
  %269 = icmp slt i32 %268, %91
  %270 = and i1 %266, %269
  br i1 %270, label %271, label %280

271:                                              ; preds = %262
  %272 = getelementptr inbounds nuw float, ptr %31, i32 %263
  %273 = load float, ptr %272, align 4, !tbaa !23
  %274 = load i64, ptr %89, align 8, !tbaa !40
  %275 = trunc i64 %274 to i32
  %276 = inttoptr i32 %275 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  %277 = mul i32 %91, %265
  %278 = getelementptr inbounds float, ptr %276, i32 %277
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  %279 = getelementptr inbounds float, ptr %278, i32 %268
  store float %273, ptr %279, align 4, !tbaa !23
  br label %280

280:                                              ; preds = %262, %271
  %281 = add i32 %263, %29
  %282 = icmp ult i32 %281, 128
  br i1 %282, label %262, label %261, !llvm.loop !41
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
!12 = !{i64 2147654850}
!13 = !{i64 2147656004}
!14 = !{i64 2149220715}
!15 = !{i64 2147657246}
!16 = !{i64 2147657867}
!17 = !{i64 43400}
!18 = !{!19, !21, i64 32}
!19 = !{!"_ZTS10KernelArgs", !20, i64 0, !20, i64 8, !20, i64 16, !21, i64 24, !21, i64 28, !21, i64 32}
!20 = !{!"long long", !10, i64 0}
!21 = !{!"int", !10, i64 0}
!22 = !{i64 2147657660}
!23 = !{!24, !24, i64 0}
!24 = !{!"float", !10, i64 0}
!25 = distinct !{!25, !26}
!26 = !{!"llvm.loop.mustprogress"}
!27 = !{i64 2147655383}
!28 = !{i64 2147655590}
!29 = !{!19, !21, i64 24}
!30 = !{!19, !21, i64 28}
!31 = !{i64 59072}
!32 = !{i64 2147654372}
!33 = !{i64 2149207295, i64 2149207327}
!34 = !{i64 2147651940}
!35 = !{i64 2149187372}
!36 = !{i64 1267158}
!37 = distinct !{!37, !26}
!38 = distinct !{!38, !26}
!39 = distinct !{!39, !26}
!40 = !{!19, !20, i64 16}
!41 = distinct !{!41, !26}
