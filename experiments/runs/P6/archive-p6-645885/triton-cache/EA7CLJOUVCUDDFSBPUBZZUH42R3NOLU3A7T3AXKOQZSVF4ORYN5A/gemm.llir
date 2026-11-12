; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645885/compile/compile_zz2i28du/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645885/compile/compile_zz2i28du/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p6-645885/compile/compile_zz2i28du/kernel.cpp\00", section "llvm.metadata"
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
  br i1 %32, label %91, label %33

33:                                               ; preds = %91, %1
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
  %40 = add i32 %39, 63
  %41 = icmp sgt i32 %40, 63
  br i1 %41, label %42, label %96

42:                                               ; preds = %33
  %43 = getelementptr inbounds nuw i8, ptr %31, i32 512
  %44 = add i32 %35, 256
  %45 = call i32 asm "csrr $0, $1", "=r,i"(i32 3281) #4, !srcloc !22
  %46 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %45)
  %47 = icmp eq i32 %46, 0
  %48 = shl i32 %44, 4
  %49 = ptrtoint ptr %43 to i32
  %50 = getelementptr inbounds nuw i8, ptr %31, i32 2560
  %51 = or disjoint i32 %48, 1
  %52 = ptrtoint ptr %50 to i32
  %53 = getelementptr inbounds nuw i8, ptr %31, i32 3584
  %54 = and i32 %27, 536870908
  %55 = shl i32 %27, 6
  %56 = and i32 %55, -256
  %57 = shl i32 %27, 3
  %58 = and i32 %57, -32
  %59 = getelementptr inbounds nuw float, ptr %53, i32 %58
  %60 = getelementptr inbounds nuw i8, ptr %31, i32 4096
  %61 = getelementptr inbounds nuw half, ptr %43, i32 %56
  %62 = ptrtoint ptr %50 to i32
  %63 = or disjoint i32 %56, 8
  %64 = getelementptr inbounds nuw half, ptr %43, i32 %63
  %65 = getelementptr inbounds nuw i8, ptr %31, i32 2688
  %66 = ptrtoint ptr %65 to i32
  %67 = or disjoint i32 %56, 16
  %68 = getelementptr inbounds nuw half, ptr %43, i32 %67
  %69 = getelementptr inbounds nuw i8, ptr %31, i32 2816
  %70 = ptrtoint ptr %69 to i32
  %71 = or disjoint i32 %56, 24
  %72 = getelementptr inbounds nuw half, ptr %43, i32 %71
  %73 = getelementptr inbounds nuw i8, ptr %31, i32 2944
  %74 = ptrtoint ptr %73 to i32
  %75 = or disjoint i32 %56, 32
  %76 = getelementptr inbounds nuw half, ptr %43, i32 %75
  %77 = getelementptr inbounds nuw i8, ptr %31, i32 3072
  %78 = ptrtoint ptr %77 to i32
  %79 = or disjoint i32 %56, 40
  %80 = getelementptr inbounds nuw half, ptr %43, i32 %79
  %81 = getelementptr inbounds nuw i8, ptr %31, i32 3200
  %82 = ptrtoint ptr %81 to i32
  %83 = or disjoint i32 %56, 48
  %84 = getelementptr inbounds nuw half, ptr %43, i32 %83
  %85 = getelementptr inbounds nuw i8, ptr %31, i32 3328
  %86 = ptrtoint ptr %85 to i32
  %87 = or disjoint i32 %56, 56
  %88 = getelementptr inbounds nuw half, ptr %43, i32 %87
  %89 = getelementptr inbounds nuw i8, ptr %31, i32 3456
  %90 = ptrtoint ptr %89 to i32
  br label %109

91:                                               ; preds = %1, %91
  %92 = phi i32 [ %94, %91 ], [ %27, %1 ]
  %93 = getelementptr inbounds nuw float, ptr %31, i32 %92
  store float 0.000000e+00, ptr %93, align 4, !tbaa !23
  %94 = add i32 %92, %29
  %95 = icmp ult i32 %94, 128
  br i1 %95, label %91, label %33, !llvm.loop !25

96:                                               ; preds = %341, %33
  br i1 %32, label %97, label %354

97:                                               ; preds = %96
  %98 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !27
  %99 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %98)
  %100 = shl i32 %99, 4
  %101 = getelementptr inbounds nuw i8, ptr %26, i32 24
  %102 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !28
  %103 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %102)
  %104 = shl i32 %103, 3
  %105 = getelementptr inbounds nuw i8, ptr %26, i32 28
  %106 = getelementptr inbounds nuw i8, ptr %26, i32 16
  %107 = load i32, ptr %101, align 8, !tbaa !29
  %108 = load i32, ptr %105, align 4, !tbaa !30
  br label %355

109:                                              ; preds = %42, %341
  %110 = phi i32 [ 0, %42 ], [ %342, %341 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  br i1 %47, label %111, label %124

111:                                              ; preds = %109
  %112 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %44, i32 -2147483647) #5, !srcloc !31
  %113 = shl i32 %110, 6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  %114 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !27
  %115 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %114)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  %116 = shl i32 %115, 4
  %117 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %48, i32 %113, i32 %116, i32 %49) #5, !srcloc !32
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %117) #5, !srcloc !33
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
  %118 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %44, i32 -2147483647) #5, !srcloc !31
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %119 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !28
  %120 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %119)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  %121 = shl i32 %120, 3
  %122 = shl i32 %110, 6
  %123 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %51, i32 %121, i32 %122, i32 %52) #5, !srcloc !32
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %123) #5, !srcloc !33
  br label %125

124:                                              ; preds = %109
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
  br label %125

125:                                              ; preds = %124, %111
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %44, i32 %37) #5, !srcloc !17
  %126 = call i32 asm "csrr $0, $1", "=r,i"(i32 3264) #4, !srcloc !34
  %127 = call i32 asm "csrr $0, $1", "=r,i"(i32 4035) #4, !srcloc !35
  %128 = lshr i32 %126, 1
  %129 = shl i32 %128, 6
  %130 = add i32 %129, 128
  %131 = shl i32 %126, 1
  %132 = and i32 %131, 2
  %133 = or disjoint i32 %130, %132
  %134 = or disjoint i32 %133, 4
  %135 = or disjoint i32 %132, %129
  %136 = or disjoint i32 %135, 4
  %137 = add nuw i32 %128, %54
  %138 = shl i32 %137, 3
  %139 = add i32 %138, 16
  %140 = and i32 %126, 1
  %141 = or disjoint i32 %140, 6
  %142 = or disjoint i32 %139, %141
  %143 = getelementptr inbounds nuw float, ptr %31, i32 %142
  %144 = load float, ptr %143, align 4, !tbaa !23
  %145 = shl i32 %137, 3
  %146 = or disjoint i32 %145, %141
  %147 = getelementptr inbounds nuw float, ptr %31, i32 %146
  %148 = load float, ptr %147, align 4, !tbaa !23
  %149 = or disjoint i32 %140, 4
  %150 = or disjoint i32 %139, %149
  %151 = getelementptr inbounds nuw float, ptr %31, i32 %150
  %152 = load float, ptr %151, align 4, !tbaa !23
  %153 = or disjoint i32 %145, %149
  %154 = getelementptr inbounds nuw float, ptr %31, i32 %153
  %155 = load float, ptr %154, align 4, !tbaa !23
  %156 = or disjoint i32 %140, 2
  %157 = or disjoint i32 %139, %156
  %158 = getelementptr inbounds nuw float, ptr %31, i32 %157
  %159 = load float, ptr %158, align 4, !tbaa !23
  %160 = or disjoint i32 %145, %156
  %161 = getelementptr inbounds nuw float, ptr %31, i32 %160
  %162 = load float, ptr %161, align 4, !tbaa !23
  %163 = or disjoint i32 %139, %140
  %164 = getelementptr inbounds nuw float, ptr %31, i32 %163
  %165 = load float, ptr %164, align 4, !tbaa !23
  %166 = or disjoint i32 %145, %140
  %167 = getelementptr inbounds nuw float, ptr %31, i32 %166
  %168 = load float, ptr %167, align 4, !tbaa !23
  %169 = getelementptr i16, ptr %61, i32 %132
  %170 = getelementptr i16, ptr %169, i32 %129
  %171 = load float, ptr %170, align 4, !tbaa !23
  %172 = getelementptr inbounds nuw i16, ptr %61, i32 %136
  %173 = load float, ptr %172, align 4, !tbaa !23
  %174 = getelementptr inbounds nuw i16, ptr %61, i32 %133
  %175 = load float, ptr %174, align 4, !tbaa !23
  %176 = getelementptr inbounds nuw i16, ptr %61, i32 %134
  %177 = load float, ptr %176, align 4, !tbaa !23
  %178 = sub i32 %62, %127
  %179 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %171, float %173, float %175, float %177, i32 %178, float %168, float %165, float %162, float %159, float %155, float %152, float %148, float %144) #5, !srcloc !36
  %180 = extractvalue { float, float, float, float, float, float, float, float } %179, 0
  %181 = extractvalue { float, float, float, float, float, float, float, float } %179, 1
  %182 = extractvalue { float, float, float, float, float, float, float, float } %179, 2
  %183 = extractvalue { float, float, float, float, float, float, float, float } %179, 3
  %184 = extractvalue { float, float, float, float, float, float, float, float } %179, 4
  %185 = extractvalue { float, float, float, float, float, float, float, float } %179, 5
  %186 = extractvalue { float, float, float, float, float, float, float, float } %179, 6
  %187 = extractvalue { float, float, float, float, float, float, float, float } %179, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %188 = getelementptr i16, ptr %64, i32 %132
  %189 = getelementptr i16, ptr %188, i32 %129
  %190 = load float, ptr %189, align 4, !tbaa !23
  %191 = getelementptr inbounds nuw i16, ptr %64, i32 %136
  %192 = load float, ptr %191, align 4, !tbaa !23
  %193 = getelementptr inbounds nuw i16, ptr %64, i32 %133
  %194 = load float, ptr %193, align 4, !tbaa !23
  %195 = getelementptr inbounds nuw i16, ptr %64, i32 %134
  %196 = load float, ptr %195, align 4, !tbaa !23
  %197 = sub i32 %66, %127
  %198 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %190, float %192, float %194, float %196, i32 %197, float %180, float %181, float %182, float %183, float %184, float %185, float %186, float %187) #5, !srcloc !36
  %199 = extractvalue { float, float, float, float, float, float, float, float } %198, 0
  %200 = extractvalue { float, float, float, float, float, float, float, float } %198, 1
  %201 = extractvalue { float, float, float, float, float, float, float, float } %198, 2
  %202 = extractvalue { float, float, float, float, float, float, float, float } %198, 3
  %203 = extractvalue { float, float, float, float, float, float, float, float } %198, 4
  %204 = extractvalue { float, float, float, float, float, float, float, float } %198, 5
  %205 = extractvalue { float, float, float, float, float, float, float, float } %198, 6
  %206 = extractvalue { float, float, float, float, float, float, float, float } %198, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %207 = getelementptr i16, ptr %68, i32 %132
  %208 = getelementptr i16, ptr %207, i32 %129
  %209 = load float, ptr %208, align 4, !tbaa !23
  %210 = getelementptr inbounds nuw i16, ptr %68, i32 %136
  %211 = load float, ptr %210, align 4, !tbaa !23
  %212 = getelementptr inbounds nuw i16, ptr %68, i32 %133
  %213 = load float, ptr %212, align 4, !tbaa !23
  %214 = getelementptr inbounds nuw i16, ptr %68, i32 %134
  %215 = load float, ptr %214, align 4, !tbaa !23
  %216 = sub i32 %70, %127
  %217 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %209, float %211, float %213, float %215, i32 %216, float %199, float %200, float %201, float %202, float %203, float %204, float %205, float %206) #5, !srcloc !36
  %218 = extractvalue { float, float, float, float, float, float, float, float } %217, 0
  %219 = extractvalue { float, float, float, float, float, float, float, float } %217, 1
  %220 = extractvalue { float, float, float, float, float, float, float, float } %217, 2
  %221 = extractvalue { float, float, float, float, float, float, float, float } %217, 3
  %222 = extractvalue { float, float, float, float, float, float, float, float } %217, 4
  %223 = extractvalue { float, float, float, float, float, float, float, float } %217, 5
  %224 = extractvalue { float, float, float, float, float, float, float, float } %217, 6
  %225 = extractvalue { float, float, float, float, float, float, float, float } %217, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %226 = getelementptr i16, ptr %72, i32 %132
  %227 = getelementptr i16, ptr %226, i32 %129
  %228 = load float, ptr %227, align 4, !tbaa !23
  %229 = getelementptr inbounds nuw i16, ptr %72, i32 %136
  %230 = load float, ptr %229, align 4, !tbaa !23
  %231 = getelementptr inbounds nuw i16, ptr %72, i32 %133
  %232 = load float, ptr %231, align 4, !tbaa !23
  %233 = getelementptr inbounds nuw i16, ptr %72, i32 %134
  %234 = load float, ptr %233, align 4, !tbaa !23
  %235 = sub i32 %74, %127
  %236 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %228, float %230, float %232, float %234, i32 %235, float %218, float %219, float %220, float %221, float %222, float %223, float %224, float %225) #5, !srcloc !36
  %237 = extractvalue { float, float, float, float, float, float, float, float } %236, 0
  %238 = extractvalue { float, float, float, float, float, float, float, float } %236, 1
  %239 = extractvalue { float, float, float, float, float, float, float, float } %236, 2
  %240 = extractvalue { float, float, float, float, float, float, float, float } %236, 3
  %241 = extractvalue { float, float, float, float, float, float, float, float } %236, 4
  %242 = extractvalue { float, float, float, float, float, float, float, float } %236, 5
  %243 = extractvalue { float, float, float, float, float, float, float, float } %236, 6
  %244 = extractvalue { float, float, float, float, float, float, float, float } %236, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %245 = getelementptr i16, ptr %76, i32 %132
  %246 = getelementptr i16, ptr %245, i32 %129
  %247 = load float, ptr %246, align 4, !tbaa !23
  %248 = getelementptr inbounds nuw i16, ptr %76, i32 %136
  %249 = load float, ptr %248, align 4, !tbaa !23
  %250 = getelementptr inbounds nuw i16, ptr %76, i32 %133
  %251 = load float, ptr %250, align 4, !tbaa !23
  %252 = getelementptr inbounds nuw i16, ptr %76, i32 %134
  %253 = load float, ptr %252, align 4, !tbaa !23
  %254 = sub i32 %78, %127
  %255 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %247, float %249, float %251, float %253, i32 %254, float %237, float %238, float %239, float %240, float %241, float %242, float %243, float %244) #5, !srcloc !36
  %256 = extractvalue { float, float, float, float, float, float, float, float } %255, 0
  %257 = extractvalue { float, float, float, float, float, float, float, float } %255, 1
  %258 = extractvalue { float, float, float, float, float, float, float, float } %255, 2
  %259 = extractvalue { float, float, float, float, float, float, float, float } %255, 3
  %260 = extractvalue { float, float, float, float, float, float, float, float } %255, 4
  %261 = extractvalue { float, float, float, float, float, float, float, float } %255, 5
  %262 = extractvalue { float, float, float, float, float, float, float, float } %255, 6
  %263 = extractvalue { float, float, float, float, float, float, float, float } %255, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %264 = getelementptr i16, ptr %80, i32 %132
  %265 = getelementptr i16, ptr %264, i32 %129
  %266 = load float, ptr %265, align 4, !tbaa !23
  %267 = getelementptr inbounds nuw i16, ptr %80, i32 %136
  %268 = load float, ptr %267, align 4, !tbaa !23
  %269 = getelementptr inbounds nuw i16, ptr %80, i32 %133
  %270 = load float, ptr %269, align 4, !tbaa !23
  %271 = getelementptr inbounds nuw i16, ptr %80, i32 %134
  %272 = load float, ptr %271, align 4, !tbaa !23
  %273 = sub i32 %82, %127
  %274 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %266, float %268, float %270, float %272, i32 %273, float %256, float %257, float %258, float %259, float %260, float %261, float %262, float %263) #5, !srcloc !36
  %275 = extractvalue { float, float, float, float, float, float, float, float } %274, 0
  %276 = extractvalue { float, float, float, float, float, float, float, float } %274, 1
  %277 = extractvalue { float, float, float, float, float, float, float, float } %274, 2
  %278 = extractvalue { float, float, float, float, float, float, float, float } %274, 3
  %279 = extractvalue { float, float, float, float, float, float, float, float } %274, 4
  %280 = extractvalue { float, float, float, float, float, float, float, float } %274, 5
  %281 = extractvalue { float, float, float, float, float, float, float, float } %274, 6
  %282 = extractvalue { float, float, float, float, float, float, float, float } %274, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %283 = getelementptr i16, ptr %84, i32 %132
  %284 = getelementptr i16, ptr %283, i32 %129
  %285 = load float, ptr %284, align 4, !tbaa !23
  %286 = getelementptr inbounds nuw i16, ptr %84, i32 %136
  %287 = load float, ptr %286, align 4, !tbaa !23
  %288 = getelementptr inbounds nuw i16, ptr %84, i32 %133
  %289 = load float, ptr %288, align 4, !tbaa !23
  %290 = getelementptr inbounds nuw i16, ptr %84, i32 %134
  %291 = load float, ptr %290, align 4, !tbaa !23
  %292 = sub i32 %86, %127
  %293 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %285, float %287, float %289, float %291, i32 %292, float %275, float %276, float %277, float %278, float %279, float %280, float %281, float %282) #5, !srcloc !36
  %294 = extractvalue { float, float, float, float, float, float, float, float } %293, 0
  %295 = extractvalue { float, float, float, float, float, float, float, float } %293, 1
  %296 = extractvalue { float, float, float, float, float, float, float, float } %293, 2
  %297 = extractvalue { float, float, float, float, float, float, float, float } %293, 3
  %298 = extractvalue { float, float, float, float, float, float, float, float } %293, 4
  %299 = extractvalue { float, float, float, float, float, float, float, float } %293, 5
  %300 = extractvalue { float, float, float, float, float, float, float, float } %293, 6
  %301 = extractvalue { float, float, float, float, float, float, float, float } %293, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %302 = getelementptr i16, ptr %88, i32 %132
  %303 = getelementptr i16, ptr %302, i32 %129
  %304 = load float, ptr %303, align 4, !tbaa !23
  %305 = getelementptr inbounds nuw i16, ptr %88, i32 %136
  %306 = load float, ptr %305, align 4, !tbaa !23
  %307 = getelementptr inbounds nuw i16, ptr %88, i32 %133
  %308 = load float, ptr %307, align 4, !tbaa !23
  %309 = getelementptr inbounds nuw i16, ptr %88, i32 %134
  %310 = load float, ptr %309, align 4, !tbaa !23
  %311 = sub i32 %90, %127
  %312 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %304, float %306, float %308, float %310, i32 %311, float %294, float %295, float %296, float %297, float %298, float %299, float %300, float %301) #5, !srcloc !36
  %313 = extractvalue { float, float, float, float, float, float, float, float } %312, 0
  %314 = extractvalue { float, float, float, float, float, float, float, float } %312, 1
  %315 = extractvalue { float, float, float, float, float, float, float, float } %312, 2
  %316 = extractvalue { float, float, float, float, float, float, float, float } %312, 3
  %317 = extractvalue { float, float, float, float, float, float, float, float } %312, 4
  %318 = extractvalue { float, float, float, float, float, float, float, float } %312, 5
  %319 = extractvalue { float, float, float, float, float, float, float, float } %312, 6
  %320 = extractvalue { float, float, float, float, float, float, float, float } %312, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %321 = shl i32 %126, 2
  %322 = and i32 %321, -8
  %323 = getelementptr inbounds nuw float, ptr %59, i32 %322
  %324 = getelementptr inbounds nuw float, ptr %323, i32 %140
  store float %313, ptr %324, align 4, !tbaa !23
  %325 = getelementptr inbounds nuw i8, ptr %324, i32 64
  store float %314, ptr %325, align 4, !tbaa !23
  %326 = getelementptr inbounds nuw i8, ptr %324, i32 8
  store float %315, ptr %326, align 4, !tbaa !23
  %327 = getelementptr inbounds nuw i8, ptr %324, i32 72
  store float %316, ptr %327, align 4, !tbaa !23
  %328 = getelementptr inbounds nuw i8, ptr %324, i32 16
  store float %317, ptr %328, align 4, !tbaa !23
  %329 = getelementptr inbounds nuw i8, ptr %324, i32 80
  store float %318, ptr %329, align 4, !tbaa !23
  %330 = getelementptr inbounds nuw i8, ptr %324, i32 24
  store float %319, ptr %330, align 4, !tbaa !23
  %331 = getelementptr inbounds nuw i8, ptr %324, i32 88
  store float %320, ptr %331, align 4, !tbaa !23
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  br i1 %32, label %333, label %340

332:                                              ; preds = %333
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  br label %347

333:                                              ; preds = %125, %333
  %334 = phi i32 [ %338, %333 ], [ %27, %125 ]
  %335 = getelementptr inbounds nuw float, ptr %53, i32 %334
  %336 = load float, ptr %335, align 4, !tbaa !23
  %337 = getelementptr inbounds nuw float, ptr %60, i32 %334
  store float %336, ptr %337, align 4, !tbaa !23
  %338 = add i32 %334, %29
  %339 = icmp ult i32 %338, 128
  br i1 %339, label %333, label %332, !llvm.loop !37

340:                                              ; preds = %125
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  br label %341

341:                                              ; preds = %347, %340
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %23) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %23) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !17
  %342 = add nuw nsw i32 %110, 1
  %343 = load i32, ptr %38, align 8, !tbaa !18
  %344 = add i32 %343, 63
  %345 = sdiv i32 %344, 64
  %346 = icmp slt i32 %342, %345
  br i1 %346, label %109, label %96, !llvm.loop !38

347:                                              ; preds = %332, %347
  %348 = phi i32 [ %352, %347 ], [ %27, %332 ]
  %349 = getelementptr inbounds nuw float, ptr %60, i32 %348
  %350 = load float, ptr %349, align 4, !tbaa !23
  %351 = getelementptr inbounds nuw float, ptr %31, i32 %348
  store float %350, ptr %351, align 4, !tbaa !23
  %352 = add i32 %348, %29
  %353 = icmp ult i32 %352, 128
  br i1 %353, label %347, label %341, !llvm.loop !39

354:                                              ; preds = %373, %96
  ret void

355:                                              ; preds = %97, %373
  %356 = phi i32 [ %27, %97 ], [ %374, %373 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  %357 = lshr i32 %356, 3
  %358 = or disjoint i32 %100, %357
  %359 = icmp slt i32 %358, %107
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  %360 = and i32 %356, 7
  %361 = or disjoint i32 %104, %360
  %362 = icmp slt i32 %361, %108
  %363 = and i1 %359, %362
  br i1 %363, label %364, label %373

364:                                              ; preds = %355
  %365 = getelementptr inbounds nuw float, ptr %31, i32 %356
  %366 = load float, ptr %365, align 4, !tbaa !23
  %367 = load i64, ptr %106, align 8, !tbaa !40
  %368 = trunc i64 %367 to i32
  %369 = inttoptr i32 %368 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  %370 = mul i32 %108, %358
  %371 = getelementptr inbounds float, ptr %369, i32 %370
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  %372 = getelementptr inbounds float, ptr %371, i32 %361
  store float %366, ptr %372, align 4, !tbaa !23
  br label %373

373:                                              ; preds = %355, %364
  %374 = add i32 %356, %29
  %375 = icmp ult i32 %374, 128
  br i1 %375, label %355, label %354, !llvm.loop !41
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
