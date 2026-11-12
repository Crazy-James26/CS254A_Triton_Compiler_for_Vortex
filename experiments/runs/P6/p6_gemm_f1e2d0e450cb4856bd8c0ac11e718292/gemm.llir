; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-646016/compile/compile_rtbgrlgz/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-646016/compile/compile_rtbgrlgz/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-646016/compile/compile_rtbgrlgz/kernel.cpp\00", section "llvm.metadata"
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
  %21 = alloca ptr, align 4
  store ptr %0, ptr %21, align 4, !tbaa !7
  %22 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.1, i32 23, ptr null)
  %23 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #4, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %24 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #4, !srcloc !13
  %25 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %24)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  %26 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #4, !srcloc !14
  %27 = inttoptr i32 %26 to ptr
  %28 = icmp ult i32 %23, 128
  br i1 %28, label %85, label %29

29:                                               ; preds = %85, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %30 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #4, !srcloc !15
  %31 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %30)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %32 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #4, !srcloc !16
  %33 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %32)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %34 = getelementptr inbounds nuw i8, ptr %22, i32 32
  %35 = load i32, ptr %34, align 8, !tbaa !18
  %36 = add i32 %35, 63
  %37 = icmp sgt i32 %36, 63
  br i1 %37, label %38, label %90

38:                                               ; preds = %29
  %39 = getelementptr inbounds nuw i8, ptr %27, i32 512
  %40 = add i32 %31, 256
  %41 = call i32 asm "csrr $0, $1", "=r,i"(i32 3281) #4, !srcloc !22
  %42 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %41)
  %43 = icmp eq i32 %42, 0
  %44 = shl i32 %40, 4
  %45 = ptrtoint ptr %39 to i32
  %46 = getelementptr inbounds nuw i8, ptr %27, i32 2560
  %47 = or disjoint i32 %44, 1
  %48 = ptrtoint ptr %46 to i32
  %49 = and i32 %23, 536870908
  %50 = shl i32 %23, 6
  %51 = and i32 %50, -256
  %52 = shl i32 %23, 3
  %53 = and i32 %52, -32
  %54 = getelementptr inbounds nuw float, ptr %27, i32 %53
  %55 = getelementptr inbounds nuw half, ptr %39, i32 %51
  %56 = ptrtoint ptr %46 to i32
  %57 = or disjoint i32 %51, 8
  %58 = getelementptr inbounds nuw half, ptr %39, i32 %57
  %59 = getelementptr inbounds nuw i8, ptr %27, i32 2688
  %60 = ptrtoint ptr %59 to i32
  %61 = or disjoint i32 %51, 16
  %62 = getelementptr inbounds nuw half, ptr %39, i32 %61
  %63 = getelementptr inbounds nuw i8, ptr %27, i32 2816
  %64 = ptrtoint ptr %63 to i32
  %65 = or disjoint i32 %51, 24
  %66 = getelementptr inbounds nuw half, ptr %39, i32 %65
  %67 = getelementptr inbounds nuw i8, ptr %27, i32 2944
  %68 = ptrtoint ptr %67 to i32
  %69 = or disjoint i32 %51, 32
  %70 = getelementptr inbounds nuw half, ptr %39, i32 %69
  %71 = getelementptr inbounds nuw i8, ptr %27, i32 3072
  %72 = ptrtoint ptr %71 to i32
  %73 = or disjoint i32 %51, 40
  %74 = getelementptr inbounds nuw half, ptr %39, i32 %73
  %75 = getelementptr inbounds nuw i8, ptr %27, i32 3200
  %76 = ptrtoint ptr %75 to i32
  %77 = or disjoint i32 %51, 48
  %78 = getelementptr inbounds nuw half, ptr %39, i32 %77
  %79 = getelementptr inbounds nuw i8, ptr %27, i32 3328
  %80 = ptrtoint ptr %79 to i32
  %81 = or disjoint i32 %51, 56
  %82 = getelementptr inbounds nuw half, ptr %39, i32 %81
  %83 = getelementptr inbounds nuw i8, ptr %27, i32 3456
  %84 = ptrtoint ptr %83 to i32
  br label %103

85:                                               ; preds = %1, %85
  %86 = phi i32 [ %88, %85 ], [ %23, %1 ]
  %87 = getelementptr inbounds nuw float, ptr %27, i32 %86
  store float 0.000000e+00, ptr %87, align 4, !tbaa !23
  %88 = add i32 %86, %25
  %89 = icmp ult i32 %88, 128
  br i1 %89, label %85, label %29, !llvm.loop !25

90:                                               ; preds = %119, %29
  br i1 %28, label %91, label %331

91:                                               ; preds = %90
  %92 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !27
  %93 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %92)
  %94 = shl i32 %93, 4
  %95 = getelementptr inbounds nuw i8, ptr %22, i32 24
  %96 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !28
  %97 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %96)
  %98 = shl i32 %97, 3
  %99 = getelementptr inbounds nuw i8, ptr %22, i32 28
  %100 = getelementptr inbounds nuw i8, ptr %22, i32 16
  %101 = load i32, ptr %95, align 8, !tbaa !29
  %102 = load i32, ptr %99, align 4, !tbaa !30
  br label %332

103:                                              ; preds = %38, %119
  %104 = phi i32 [ 0, %38 ], [ %326, %119 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  br i1 %43, label %105, label %118

105:                                              ; preds = %103
  %106 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %40, i32 -2147483647) #5, !srcloc !31
  %107 = shl i32 %104, 6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  %108 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !27
  %109 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %108)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  %110 = shl i32 %109, 4
  %111 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %44, i32 %107, i32 %110, i32 %45) #5, !srcloc !32
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %111) #5, !srcloc !33
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %40, i32 %33) #5, !srcloc !17
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  %112 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %40, i32 -2147483647) #5, !srcloc !31
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %113 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !28
  %114 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %113)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  %115 = shl i32 %114, 3
  %116 = shl i32 %104, 6
  %117 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %47, i32 %115, i32 %116, i32 %48) #5, !srcloc !32
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %117) #5, !srcloc !33
  br label %119

118:                                              ; preds = %103
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %40, i32 %33) #5, !srcloc !17
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  br label %119

119:                                              ; preds = %118, %105
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %40, i32 %33) #5, !srcloc !17
  %120 = call i32 asm "csrr $0, $1", "=r,i"(i32 3264) #4, !srcloc !34
  %121 = call i32 asm "csrr $0, $1", "=r,i"(i32 4035) #4, !srcloc !35
  %122 = lshr i32 %120, 1
  %123 = shl i32 %122, 6
  %124 = add i32 %123, 128
  %125 = shl i32 %120, 1
  %126 = and i32 %125, 2
  %127 = or disjoint i32 %124, %126
  %128 = or disjoint i32 %127, 4
  %129 = or disjoint i32 %126, %123
  %130 = or disjoint i32 %129, 4
  %131 = add nuw i32 %122, %49
  %132 = shl i32 %131, 3
  %133 = add i32 %132, 16
  %134 = and i32 %120, 1
  %135 = or disjoint i32 %134, 6
  %136 = or disjoint i32 %133, %135
  %137 = getelementptr inbounds nuw float, ptr %27, i32 %136
  %138 = load float, ptr %137, align 4, !tbaa !23
  %139 = shl i32 %131, 3
  %140 = or disjoint i32 %139, %135
  %141 = getelementptr inbounds nuw float, ptr %27, i32 %140
  %142 = load float, ptr %141, align 4, !tbaa !23
  %143 = or disjoint i32 %134, 4
  %144 = or disjoint i32 %133, %143
  %145 = getelementptr inbounds nuw float, ptr %27, i32 %144
  %146 = load float, ptr %145, align 4, !tbaa !23
  %147 = or disjoint i32 %139, %143
  %148 = getelementptr inbounds nuw float, ptr %27, i32 %147
  %149 = load float, ptr %148, align 4, !tbaa !23
  %150 = or disjoint i32 %134, 2
  %151 = or disjoint i32 %133, %150
  %152 = getelementptr inbounds nuw float, ptr %27, i32 %151
  %153 = load float, ptr %152, align 4, !tbaa !23
  %154 = or disjoint i32 %139, %150
  %155 = getelementptr inbounds nuw float, ptr %27, i32 %154
  %156 = load float, ptr %155, align 4, !tbaa !23
  %157 = or disjoint i32 %133, %134
  %158 = getelementptr inbounds nuw float, ptr %27, i32 %157
  %159 = load float, ptr %158, align 4, !tbaa !23
  %160 = or disjoint i32 %139, %134
  %161 = getelementptr inbounds nuw float, ptr %27, i32 %160
  %162 = load float, ptr %161, align 4, !tbaa !23
  %163 = getelementptr i16, ptr %55, i32 %126
  %164 = getelementptr i16, ptr %163, i32 %123
  %165 = load float, ptr %164, align 4, !tbaa !23
  %166 = getelementptr inbounds nuw i16, ptr %55, i32 %130
  %167 = load float, ptr %166, align 4, !tbaa !23
  %168 = getelementptr inbounds nuw i16, ptr %55, i32 %127
  %169 = load float, ptr %168, align 4, !tbaa !23
  %170 = getelementptr inbounds nuw i16, ptr %55, i32 %128
  %171 = load float, ptr %170, align 4, !tbaa !23
  %172 = sub i32 %56, %121
  %173 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %165, float %167, float %169, float %171, i32 %172, float %162, float %159, float %156, float %153, float %149, float %146, float %142, float %138) #5, !srcloc !36
  %174 = extractvalue { float, float, float, float, float, float, float, float } %173, 0
  %175 = extractvalue { float, float, float, float, float, float, float, float } %173, 1
  %176 = extractvalue { float, float, float, float, float, float, float, float } %173, 2
  %177 = extractvalue { float, float, float, float, float, float, float, float } %173, 3
  %178 = extractvalue { float, float, float, float, float, float, float, float } %173, 4
  %179 = extractvalue { float, float, float, float, float, float, float, float } %173, 5
  %180 = extractvalue { float, float, float, float, float, float, float, float } %173, 6
  %181 = extractvalue { float, float, float, float, float, float, float, float } %173, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %182 = getelementptr i16, ptr %58, i32 %126
  %183 = getelementptr i16, ptr %182, i32 %123
  %184 = load float, ptr %183, align 4, !tbaa !23
  %185 = getelementptr inbounds nuw i16, ptr %58, i32 %130
  %186 = load float, ptr %185, align 4, !tbaa !23
  %187 = getelementptr inbounds nuw i16, ptr %58, i32 %127
  %188 = load float, ptr %187, align 4, !tbaa !23
  %189 = getelementptr inbounds nuw i16, ptr %58, i32 %128
  %190 = load float, ptr %189, align 4, !tbaa !23
  %191 = sub i32 %60, %121
  %192 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %184, float %186, float %188, float %190, i32 %191, float %174, float %175, float %176, float %177, float %178, float %179, float %180, float %181) #5, !srcloc !36
  %193 = extractvalue { float, float, float, float, float, float, float, float } %192, 0
  %194 = extractvalue { float, float, float, float, float, float, float, float } %192, 1
  %195 = extractvalue { float, float, float, float, float, float, float, float } %192, 2
  %196 = extractvalue { float, float, float, float, float, float, float, float } %192, 3
  %197 = extractvalue { float, float, float, float, float, float, float, float } %192, 4
  %198 = extractvalue { float, float, float, float, float, float, float, float } %192, 5
  %199 = extractvalue { float, float, float, float, float, float, float, float } %192, 6
  %200 = extractvalue { float, float, float, float, float, float, float, float } %192, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %201 = getelementptr i16, ptr %62, i32 %126
  %202 = getelementptr i16, ptr %201, i32 %123
  %203 = load float, ptr %202, align 4, !tbaa !23
  %204 = getelementptr inbounds nuw i16, ptr %62, i32 %130
  %205 = load float, ptr %204, align 4, !tbaa !23
  %206 = getelementptr inbounds nuw i16, ptr %62, i32 %127
  %207 = load float, ptr %206, align 4, !tbaa !23
  %208 = getelementptr inbounds nuw i16, ptr %62, i32 %128
  %209 = load float, ptr %208, align 4, !tbaa !23
  %210 = sub i32 %64, %121
  %211 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %203, float %205, float %207, float %209, i32 %210, float %193, float %194, float %195, float %196, float %197, float %198, float %199, float %200) #5, !srcloc !36
  %212 = extractvalue { float, float, float, float, float, float, float, float } %211, 0
  %213 = extractvalue { float, float, float, float, float, float, float, float } %211, 1
  %214 = extractvalue { float, float, float, float, float, float, float, float } %211, 2
  %215 = extractvalue { float, float, float, float, float, float, float, float } %211, 3
  %216 = extractvalue { float, float, float, float, float, float, float, float } %211, 4
  %217 = extractvalue { float, float, float, float, float, float, float, float } %211, 5
  %218 = extractvalue { float, float, float, float, float, float, float, float } %211, 6
  %219 = extractvalue { float, float, float, float, float, float, float, float } %211, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %220 = getelementptr i16, ptr %66, i32 %126
  %221 = getelementptr i16, ptr %220, i32 %123
  %222 = load float, ptr %221, align 4, !tbaa !23
  %223 = getelementptr inbounds nuw i16, ptr %66, i32 %130
  %224 = load float, ptr %223, align 4, !tbaa !23
  %225 = getelementptr inbounds nuw i16, ptr %66, i32 %127
  %226 = load float, ptr %225, align 4, !tbaa !23
  %227 = getelementptr inbounds nuw i16, ptr %66, i32 %128
  %228 = load float, ptr %227, align 4, !tbaa !23
  %229 = sub i32 %68, %121
  %230 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %222, float %224, float %226, float %228, i32 %229, float %212, float %213, float %214, float %215, float %216, float %217, float %218, float %219) #5, !srcloc !36
  %231 = extractvalue { float, float, float, float, float, float, float, float } %230, 0
  %232 = extractvalue { float, float, float, float, float, float, float, float } %230, 1
  %233 = extractvalue { float, float, float, float, float, float, float, float } %230, 2
  %234 = extractvalue { float, float, float, float, float, float, float, float } %230, 3
  %235 = extractvalue { float, float, float, float, float, float, float, float } %230, 4
  %236 = extractvalue { float, float, float, float, float, float, float, float } %230, 5
  %237 = extractvalue { float, float, float, float, float, float, float, float } %230, 6
  %238 = extractvalue { float, float, float, float, float, float, float, float } %230, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %239 = getelementptr i16, ptr %70, i32 %126
  %240 = getelementptr i16, ptr %239, i32 %123
  %241 = load float, ptr %240, align 4, !tbaa !23
  %242 = getelementptr inbounds nuw i16, ptr %70, i32 %130
  %243 = load float, ptr %242, align 4, !tbaa !23
  %244 = getelementptr inbounds nuw i16, ptr %70, i32 %127
  %245 = load float, ptr %244, align 4, !tbaa !23
  %246 = getelementptr inbounds nuw i16, ptr %70, i32 %128
  %247 = load float, ptr %246, align 4, !tbaa !23
  %248 = sub i32 %72, %121
  %249 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %241, float %243, float %245, float %247, i32 %248, float %231, float %232, float %233, float %234, float %235, float %236, float %237, float %238) #5, !srcloc !36
  %250 = extractvalue { float, float, float, float, float, float, float, float } %249, 0
  %251 = extractvalue { float, float, float, float, float, float, float, float } %249, 1
  %252 = extractvalue { float, float, float, float, float, float, float, float } %249, 2
  %253 = extractvalue { float, float, float, float, float, float, float, float } %249, 3
  %254 = extractvalue { float, float, float, float, float, float, float, float } %249, 4
  %255 = extractvalue { float, float, float, float, float, float, float, float } %249, 5
  %256 = extractvalue { float, float, float, float, float, float, float, float } %249, 6
  %257 = extractvalue { float, float, float, float, float, float, float, float } %249, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %258 = getelementptr i16, ptr %74, i32 %126
  %259 = getelementptr i16, ptr %258, i32 %123
  %260 = load float, ptr %259, align 4, !tbaa !23
  %261 = getelementptr inbounds nuw i16, ptr %74, i32 %130
  %262 = load float, ptr %261, align 4, !tbaa !23
  %263 = getelementptr inbounds nuw i16, ptr %74, i32 %127
  %264 = load float, ptr %263, align 4, !tbaa !23
  %265 = getelementptr inbounds nuw i16, ptr %74, i32 %128
  %266 = load float, ptr %265, align 4, !tbaa !23
  %267 = sub i32 %76, %121
  %268 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %260, float %262, float %264, float %266, i32 %267, float %250, float %251, float %252, float %253, float %254, float %255, float %256, float %257) #5, !srcloc !36
  %269 = extractvalue { float, float, float, float, float, float, float, float } %268, 0
  %270 = extractvalue { float, float, float, float, float, float, float, float } %268, 1
  %271 = extractvalue { float, float, float, float, float, float, float, float } %268, 2
  %272 = extractvalue { float, float, float, float, float, float, float, float } %268, 3
  %273 = extractvalue { float, float, float, float, float, float, float, float } %268, 4
  %274 = extractvalue { float, float, float, float, float, float, float, float } %268, 5
  %275 = extractvalue { float, float, float, float, float, float, float, float } %268, 6
  %276 = extractvalue { float, float, float, float, float, float, float, float } %268, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %277 = getelementptr i16, ptr %78, i32 %126
  %278 = getelementptr i16, ptr %277, i32 %123
  %279 = load float, ptr %278, align 4, !tbaa !23
  %280 = getelementptr inbounds nuw i16, ptr %78, i32 %130
  %281 = load float, ptr %280, align 4, !tbaa !23
  %282 = getelementptr inbounds nuw i16, ptr %78, i32 %127
  %283 = load float, ptr %282, align 4, !tbaa !23
  %284 = getelementptr inbounds nuw i16, ptr %78, i32 %128
  %285 = load float, ptr %284, align 4, !tbaa !23
  %286 = sub i32 %80, %121
  %287 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %279, float %281, float %283, float %285, i32 %286, float %269, float %270, float %271, float %272, float %273, float %274, float %275, float %276) #5, !srcloc !36
  %288 = extractvalue { float, float, float, float, float, float, float, float } %287, 0
  %289 = extractvalue { float, float, float, float, float, float, float, float } %287, 1
  %290 = extractvalue { float, float, float, float, float, float, float, float } %287, 2
  %291 = extractvalue { float, float, float, float, float, float, float, float } %287, 3
  %292 = extractvalue { float, float, float, float, float, float, float, float } %287, 4
  %293 = extractvalue { float, float, float, float, float, float, float, float } %287, 5
  %294 = extractvalue { float, float, float, float, float, float, float, float } %287, 6
  %295 = extractvalue { float, float, float, float, float, float, float, float } %287, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %296 = getelementptr i16, ptr %82, i32 %126
  %297 = getelementptr i16, ptr %296, i32 %123
  %298 = load float, ptr %297, align 4, !tbaa !23
  %299 = getelementptr inbounds nuw i16, ptr %82, i32 %130
  %300 = load float, ptr %299, align 4, !tbaa !23
  %301 = getelementptr inbounds nuw i16, ptr %82, i32 %127
  %302 = load float, ptr %301, align 4, !tbaa !23
  %303 = getelementptr inbounds nuw i16, ptr %82, i32 %128
  %304 = load float, ptr %303, align 4, !tbaa !23
  %305 = sub i32 %84, %121
  %306 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %298, float %300, float %302, float %304, i32 %305, float %288, float %289, float %290, float %291, float %292, float %293, float %294, float %295) #5, !srcloc !36
  %307 = extractvalue { float, float, float, float, float, float, float, float } %306, 0
  %308 = extractvalue { float, float, float, float, float, float, float, float } %306, 1
  %309 = extractvalue { float, float, float, float, float, float, float, float } %306, 2
  %310 = extractvalue { float, float, float, float, float, float, float, float } %306, 3
  %311 = extractvalue { float, float, float, float, float, float, float, float } %306, 4
  %312 = extractvalue { float, float, float, float, float, float, float, float } %306, 5
  %313 = extractvalue { float, float, float, float, float, float, float, float } %306, 6
  %314 = extractvalue { float, float, float, float, float, float, float, float } %306, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %315 = shl i32 %120, 2
  %316 = and i32 %315, -8
  %317 = getelementptr inbounds nuw float, ptr %54, i32 %316
  %318 = getelementptr inbounds nuw float, ptr %317, i32 %134
  store float %307, ptr %318, align 4, !tbaa !23
  %319 = getelementptr inbounds nuw i8, ptr %318, i32 64
  store float %308, ptr %319, align 4, !tbaa !23
  %320 = getelementptr inbounds nuw i8, ptr %318, i32 8
  store float %309, ptr %320, align 4, !tbaa !23
  %321 = getelementptr inbounds nuw i8, ptr %318, i32 72
  store float %310, ptr %321, align 4, !tbaa !23
  %322 = getelementptr inbounds nuw i8, ptr %318, i32 16
  store float %311, ptr %322, align 4, !tbaa !23
  %323 = getelementptr inbounds nuw i8, ptr %318, i32 80
  store float %312, ptr %323, align 4, !tbaa !23
  %324 = getelementptr inbounds nuw i8, ptr %318, i32 24
  store float %313, ptr %324, align 4, !tbaa !23
  %325 = getelementptr inbounds nuw i8, ptr %318, i32 88
  store float %314, ptr %325, align 4, !tbaa !23
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %326 = add nuw nsw i32 %104, 1
  %327 = load i32, ptr %34, align 8, !tbaa !18
  %328 = add i32 %327, 63
  %329 = sdiv i32 %328, 64
  %330 = icmp slt i32 %326, %329
  br i1 %330, label %103, label %90, !llvm.loop !37

331:                                              ; preds = %350, %90
  ret void

332:                                              ; preds = %91, %350
  %333 = phi i32 [ %23, %91 ], [ %351, %350 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  %334 = lshr i32 %333, 3
  %335 = or disjoint i32 %94, %334
  %336 = icmp slt i32 %335, %101
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  %337 = and i32 %333, 7
  %338 = or disjoint i32 %98, %337
  %339 = icmp slt i32 %338, %102
  %340 = and i1 %336, %339
  br i1 %340, label %341, label %350

341:                                              ; preds = %332
  %342 = getelementptr inbounds nuw float, ptr %27, i32 %333
  %343 = load float, ptr %342, align 4, !tbaa !23
  %344 = load i64, ptr %100, align 8, !tbaa !38
  %345 = trunc i64 %344 to i32
  %346 = inttoptr i32 %345 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  %347 = mul i32 %102, %335
  %348 = getelementptr inbounds float, ptr %346, i32 %347
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  %349 = getelementptr inbounds float, ptr %348, i32 %338
  store float %343, ptr %349, align 4, !tbaa !23
  br label %350

350:                                              ; preds = %332, %341
  %351 = add i32 %333, %25
  %352 = icmp ult i32 %351, 128
  br i1 %352, label %332, label %331, !llvm.loop !39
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
!12 = !{i64 2147654482}
!13 = !{i64 2147655636}
!14 = !{i64 2149220347}
!15 = !{i64 2147656878}
!16 = !{i64 2147657499}
!17 = !{i64 43032}
!18 = !{!19, !21, i64 32}
!19 = !{!"_ZTS10KernelArgs", !20, i64 0, !20, i64 8, !20, i64 16, !21, i64 24, !21, i64 28, !21, i64 32}
!20 = !{!"long long", !10, i64 0}
!21 = !{!"int", !10, i64 0}
!22 = !{i64 2147657292}
!23 = !{!24, !24, i64 0}
!24 = !{!"float", !10, i64 0}
!25 = distinct !{!25, !26}
!26 = !{!"llvm.loop.mustprogress"}
!27 = !{i64 2147655015}
!28 = !{i64 2147655222}
!29 = !{!19, !21, i64 24}
!30 = !{!19, !21, i64 28}
!31 = !{i64 58704}
!32 = !{i64 2147654004}
!33 = !{i64 2149206927, i64 2149206959}
!34 = !{i64 2147651572}
!35 = !{i64 2149187004}
!36 = !{i64 1266790}
!37 = distinct !{!37, !26}
!38 = !{!19, !20, i64 16}
!39 = distinct !{!39, !26}
