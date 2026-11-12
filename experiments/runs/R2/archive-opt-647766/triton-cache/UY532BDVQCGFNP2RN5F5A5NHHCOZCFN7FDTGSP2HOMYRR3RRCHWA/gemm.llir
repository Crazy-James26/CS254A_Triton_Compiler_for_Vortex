; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/opt-647766/compile/compile_3ejpkp14/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/opt-647766/compile/compile_3ejpkp14/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [94 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/opt-647766/compile/compile_3ejpkp14/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [94 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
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
  %21 = alloca ptr, align 4
  store ptr %0, ptr %21, align 4, !tbaa !7
  %22 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.1, i32 22, ptr null)
  %23 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #4, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %24 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #4, !srcloc !13
  %25 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %24)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  %26 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #4, !srcloc !14
  %27 = inttoptr i32 %26 to ptr
  %28 = icmp ult i32 %23, 128
  br i1 %28, label %82, label %29

29:                                               ; preds = %82, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %30 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #4, !srcloc !15
  %31 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %30)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %32 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #4, !srcloc !16
  %33 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %32)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %34 = getelementptr inbounds nuw i8, ptr %22, i32 32
  %35 = load i32, ptr %34, align 8, !tbaa !18
  %36 = add i32 %35, 63
  %37 = icmp sgt i32 %36, 63
  br i1 %37, label %38, label %87

38:                                               ; preds = %29
  %39 = getelementptr inbounds nuw i8, ptr %27, i32 512
  %40 = icmp ult i32 %23, 1024
  %41 = getelementptr inbounds nuw i8, ptr %22, i32 24
  %42 = getelementptr inbounds nuw i8, ptr %27, i32 2560
  %43 = icmp ult i32 %23, 512
  %44 = getelementptr inbounds nuw i8, ptr %22, i32 28
  %45 = getelementptr inbounds nuw i8, ptr %22, i32 8
  %46 = and i32 %23, 536870908
  %47 = shl i32 %23, 6
  %48 = and i32 %47, -256
  %49 = shl i32 %23, 3
  %50 = and i32 %49, -32
  %51 = getelementptr inbounds nuw float, ptr %27, i32 %50
  %52 = getelementptr inbounds nuw half, ptr %39, i32 %48
  %53 = ptrtoint ptr %42 to i32
  %54 = or disjoint i32 %48, 8
  %55 = getelementptr inbounds nuw half, ptr %39, i32 %54
  %56 = getelementptr inbounds nuw i8, ptr %27, i32 2688
  %57 = ptrtoint ptr %56 to i32
  %58 = or disjoint i32 %48, 16
  %59 = getelementptr inbounds nuw half, ptr %39, i32 %58
  %60 = getelementptr inbounds nuw i8, ptr %27, i32 2816
  %61 = ptrtoint ptr %60 to i32
  %62 = or disjoint i32 %48, 24
  %63 = getelementptr inbounds nuw half, ptr %39, i32 %62
  %64 = getelementptr inbounds nuw i8, ptr %27, i32 2944
  %65 = ptrtoint ptr %64 to i32
  %66 = or disjoint i32 %48, 32
  %67 = getelementptr inbounds nuw half, ptr %39, i32 %66
  %68 = getelementptr inbounds nuw i8, ptr %27, i32 3072
  %69 = ptrtoint ptr %68 to i32
  %70 = or disjoint i32 %48, 40
  %71 = getelementptr inbounds nuw half, ptr %39, i32 %70
  %72 = getelementptr inbounds nuw i8, ptr %27, i32 3200
  %73 = ptrtoint ptr %72 to i32
  %74 = or disjoint i32 %48, 48
  %75 = getelementptr inbounds nuw half, ptr %39, i32 %74
  %76 = getelementptr inbounds nuw i8, ptr %27, i32 3328
  %77 = ptrtoint ptr %76 to i32
  %78 = or disjoint i32 %48, 56
  %79 = getelementptr inbounds nuw half, ptr %39, i32 %78
  %80 = getelementptr inbounds nuw i8, ptr %27, i32 3456
  %81 = ptrtoint ptr %80 to i32
  br label %100

82:                                               ; preds = %1, %82
  %83 = phi i32 [ %85, %82 ], [ %23, %1 ]
  %84 = getelementptr inbounds nuw float, ptr %27, i32 %83
  store float 0.000000e+00, ptr %84, align 4, !tbaa !22
  %85 = add i32 %83, %25
  %86 = icmp ult i32 %85, 128
  br i1 %86, label %82, label %29, !llvm.loop !24

87:                                               ; preds = %139, %29
  br i1 %28, label %88, label %382

88:                                               ; preds = %87
  %89 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !26
  %90 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %89)
  %91 = shl i32 %90, 4
  %92 = getelementptr inbounds nuw i8, ptr %22, i32 24
  %93 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !27
  %94 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %93)
  %95 = shl i32 %94, 3
  %96 = getelementptr inbounds nuw i8, ptr %22, i32 28
  %97 = getelementptr inbounds nuw i8, ptr %22, i32 16
  %98 = load i32, ptr %92, align 8, !tbaa !28
  %99 = load i32, ptr %96, align 4, !tbaa !29
  br label %383

100:                                              ; preds = %38, %139
  %101 = phi i32 [ %35, %38 ], [ %347, %139 ]
  %102 = phi i32 [ 0, %38 ], [ %346, %139 ]
  br i1 %40, label %103, label %109

103:                                              ; preds = %100
  %104 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !26
  %105 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %104)
  %106 = shl i32 %105, 4
  %107 = shl i32 %102, 6
  %108 = load i32, ptr %41, align 8, !tbaa !28
  br label %117

109:                                              ; preds = %134, %100
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  br i1 %43, label %110, label %139

110:                                              ; preds = %109
  %111 = shl i32 %102, 6
  %112 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !27
  %113 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %112)
  %114 = shl i32 %113, 3
  %115 = load i32, ptr %34, align 8, !tbaa !18
  %116 = load i32, ptr %44, align 4, !tbaa !29
  br label %351

117:                                              ; preds = %103, %134
  %118 = phi i32 [ %23, %103 ], [ %137, %134 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  %119 = lshr i32 %118, 6
  %120 = or disjoint i32 %106, %119
  %121 = icmp slt i32 %120, %108
  %122 = and i32 %118, 63
  %123 = or disjoint i32 %122, %107
  %124 = icmp slt i32 %123, %101
  %125 = and i1 %121, %124
  br i1 %125, label %126, label %134

126:                                              ; preds = %117
  %127 = load i64, ptr %22, align 8, !tbaa !30
  %128 = trunc i64 %127 to i32
  %129 = inttoptr i32 %128 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  %130 = mul i32 %101, %120
  %131 = getelementptr inbounds half, ptr %129, i32 %130
  %132 = getelementptr inbounds half, ptr %131, i32 %123
  %133 = load half, ptr %132, align 2, !tbaa !31
  br label %134

134:                                              ; preds = %117, %126
  %135 = phi half [ %133, %126 ], [ 0xH0000, %117 ]
  %136 = getelementptr inbounds nuw half, ptr %39, i32 %118
  store half %135, ptr %136, align 2, !tbaa !31
  %137 = add i32 %118, %25
  %138 = icmp ult i32 %137, 1024
  br i1 %138, label %117, label %109, !llvm.loop !33

139:                                              ; preds = %368, %109
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %140 = call i32 asm "csrr $0, $1", "=r,i"(i32 3264) #4, !srcloc !34
  %141 = call i32 asm "csrr $0, $1", "=r,i"(i32 4035) #4, !srcloc !35
  %142 = lshr i32 %140, 1
  %143 = shl i32 %142, 6
  %144 = add i32 %143, 128
  %145 = shl i32 %140, 1
  %146 = and i32 %145, 2
  %147 = or disjoint i32 %144, %146
  %148 = or disjoint i32 %147, 4
  %149 = or disjoint i32 %146, %143
  %150 = or disjoint i32 %149, 4
  %151 = add nuw i32 %142, %46
  %152 = shl i32 %151, 3
  %153 = add i32 %152, 16
  %154 = and i32 %140, 1
  %155 = or disjoint i32 %154, 6
  %156 = or disjoint i32 %153, %155
  %157 = getelementptr inbounds nuw float, ptr %27, i32 %156
  %158 = load float, ptr %157, align 4, !tbaa !22
  %159 = shl i32 %151, 3
  %160 = or disjoint i32 %159, %155
  %161 = getelementptr inbounds nuw float, ptr %27, i32 %160
  %162 = load float, ptr %161, align 4, !tbaa !22
  %163 = or disjoint i32 %154, 4
  %164 = or disjoint i32 %153, %163
  %165 = getelementptr inbounds nuw float, ptr %27, i32 %164
  %166 = load float, ptr %165, align 4, !tbaa !22
  %167 = or disjoint i32 %159, %163
  %168 = getelementptr inbounds nuw float, ptr %27, i32 %167
  %169 = load float, ptr %168, align 4, !tbaa !22
  %170 = or disjoint i32 %154, 2
  %171 = or disjoint i32 %153, %170
  %172 = getelementptr inbounds nuw float, ptr %27, i32 %171
  %173 = load float, ptr %172, align 4, !tbaa !22
  %174 = or disjoint i32 %159, %170
  %175 = getelementptr inbounds nuw float, ptr %27, i32 %174
  %176 = load float, ptr %175, align 4, !tbaa !22
  %177 = or disjoint i32 %153, %154
  %178 = getelementptr inbounds nuw float, ptr %27, i32 %177
  %179 = load float, ptr %178, align 4, !tbaa !22
  %180 = or disjoint i32 %159, %154
  %181 = getelementptr inbounds nuw float, ptr %27, i32 %180
  %182 = load float, ptr %181, align 4, !tbaa !22
  %183 = getelementptr i16, ptr %52, i32 %146
  %184 = getelementptr i16, ptr %183, i32 %143
  %185 = load float, ptr %184, align 4, !tbaa !22
  %186 = getelementptr inbounds nuw i16, ptr %52, i32 %150
  %187 = load float, ptr %186, align 4, !tbaa !22
  %188 = getelementptr inbounds nuw i16, ptr %52, i32 %147
  %189 = load float, ptr %188, align 4, !tbaa !22
  %190 = getelementptr inbounds nuw i16, ptr %52, i32 %148
  %191 = load float, ptr %190, align 4, !tbaa !22
  %192 = sub i32 %53, %141
  %193 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %185, float %187, float %189, float %191, i32 %192, float %182, float %179, float %176, float %173, float %169, float %166, float %162, float %158) #5, !srcloc !36
  %194 = extractvalue { float, float, float, float, float, float, float, float } %193, 0
  %195 = extractvalue { float, float, float, float, float, float, float, float } %193, 1
  %196 = extractvalue { float, float, float, float, float, float, float, float } %193, 2
  %197 = extractvalue { float, float, float, float, float, float, float, float } %193, 3
  %198 = extractvalue { float, float, float, float, float, float, float, float } %193, 4
  %199 = extractvalue { float, float, float, float, float, float, float, float } %193, 5
  %200 = extractvalue { float, float, float, float, float, float, float, float } %193, 6
  %201 = extractvalue { float, float, float, float, float, float, float, float } %193, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %202 = getelementptr i16, ptr %55, i32 %146
  %203 = getelementptr i16, ptr %202, i32 %143
  %204 = load float, ptr %203, align 4, !tbaa !22
  %205 = getelementptr inbounds nuw i16, ptr %55, i32 %150
  %206 = load float, ptr %205, align 4, !tbaa !22
  %207 = getelementptr inbounds nuw i16, ptr %55, i32 %147
  %208 = load float, ptr %207, align 4, !tbaa !22
  %209 = getelementptr inbounds nuw i16, ptr %55, i32 %148
  %210 = load float, ptr %209, align 4, !tbaa !22
  %211 = sub i32 %57, %141
  %212 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %204, float %206, float %208, float %210, i32 %211, float %194, float %195, float %196, float %197, float %198, float %199, float %200, float %201) #5, !srcloc !36
  %213 = extractvalue { float, float, float, float, float, float, float, float } %212, 0
  %214 = extractvalue { float, float, float, float, float, float, float, float } %212, 1
  %215 = extractvalue { float, float, float, float, float, float, float, float } %212, 2
  %216 = extractvalue { float, float, float, float, float, float, float, float } %212, 3
  %217 = extractvalue { float, float, float, float, float, float, float, float } %212, 4
  %218 = extractvalue { float, float, float, float, float, float, float, float } %212, 5
  %219 = extractvalue { float, float, float, float, float, float, float, float } %212, 6
  %220 = extractvalue { float, float, float, float, float, float, float, float } %212, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %221 = getelementptr i16, ptr %59, i32 %146
  %222 = getelementptr i16, ptr %221, i32 %143
  %223 = load float, ptr %222, align 4, !tbaa !22
  %224 = getelementptr inbounds nuw i16, ptr %59, i32 %150
  %225 = load float, ptr %224, align 4, !tbaa !22
  %226 = getelementptr inbounds nuw i16, ptr %59, i32 %147
  %227 = load float, ptr %226, align 4, !tbaa !22
  %228 = getelementptr inbounds nuw i16, ptr %59, i32 %148
  %229 = load float, ptr %228, align 4, !tbaa !22
  %230 = sub i32 %61, %141
  %231 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %223, float %225, float %227, float %229, i32 %230, float %213, float %214, float %215, float %216, float %217, float %218, float %219, float %220) #5, !srcloc !36
  %232 = extractvalue { float, float, float, float, float, float, float, float } %231, 0
  %233 = extractvalue { float, float, float, float, float, float, float, float } %231, 1
  %234 = extractvalue { float, float, float, float, float, float, float, float } %231, 2
  %235 = extractvalue { float, float, float, float, float, float, float, float } %231, 3
  %236 = extractvalue { float, float, float, float, float, float, float, float } %231, 4
  %237 = extractvalue { float, float, float, float, float, float, float, float } %231, 5
  %238 = extractvalue { float, float, float, float, float, float, float, float } %231, 6
  %239 = extractvalue { float, float, float, float, float, float, float, float } %231, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %240 = getelementptr i16, ptr %63, i32 %146
  %241 = getelementptr i16, ptr %240, i32 %143
  %242 = load float, ptr %241, align 4, !tbaa !22
  %243 = getelementptr inbounds nuw i16, ptr %63, i32 %150
  %244 = load float, ptr %243, align 4, !tbaa !22
  %245 = getelementptr inbounds nuw i16, ptr %63, i32 %147
  %246 = load float, ptr %245, align 4, !tbaa !22
  %247 = getelementptr inbounds nuw i16, ptr %63, i32 %148
  %248 = load float, ptr %247, align 4, !tbaa !22
  %249 = sub i32 %65, %141
  %250 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %242, float %244, float %246, float %248, i32 %249, float %232, float %233, float %234, float %235, float %236, float %237, float %238, float %239) #5, !srcloc !36
  %251 = extractvalue { float, float, float, float, float, float, float, float } %250, 0
  %252 = extractvalue { float, float, float, float, float, float, float, float } %250, 1
  %253 = extractvalue { float, float, float, float, float, float, float, float } %250, 2
  %254 = extractvalue { float, float, float, float, float, float, float, float } %250, 3
  %255 = extractvalue { float, float, float, float, float, float, float, float } %250, 4
  %256 = extractvalue { float, float, float, float, float, float, float, float } %250, 5
  %257 = extractvalue { float, float, float, float, float, float, float, float } %250, 6
  %258 = extractvalue { float, float, float, float, float, float, float, float } %250, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %259 = getelementptr i16, ptr %67, i32 %146
  %260 = getelementptr i16, ptr %259, i32 %143
  %261 = load float, ptr %260, align 4, !tbaa !22
  %262 = getelementptr inbounds nuw i16, ptr %67, i32 %150
  %263 = load float, ptr %262, align 4, !tbaa !22
  %264 = getelementptr inbounds nuw i16, ptr %67, i32 %147
  %265 = load float, ptr %264, align 4, !tbaa !22
  %266 = getelementptr inbounds nuw i16, ptr %67, i32 %148
  %267 = load float, ptr %266, align 4, !tbaa !22
  %268 = sub i32 %69, %141
  %269 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %261, float %263, float %265, float %267, i32 %268, float %251, float %252, float %253, float %254, float %255, float %256, float %257, float %258) #5, !srcloc !36
  %270 = extractvalue { float, float, float, float, float, float, float, float } %269, 0
  %271 = extractvalue { float, float, float, float, float, float, float, float } %269, 1
  %272 = extractvalue { float, float, float, float, float, float, float, float } %269, 2
  %273 = extractvalue { float, float, float, float, float, float, float, float } %269, 3
  %274 = extractvalue { float, float, float, float, float, float, float, float } %269, 4
  %275 = extractvalue { float, float, float, float, float, float, float, float } %269, 5
  %276 = extractvalue { float, float, float, float, float, float, float, float } %269, 6
  %277 = extractvalue { float, float, float, float, float, float, float, float } %269, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %278 = getelementptr i16, ptr %71, i32 %146
  %279 = getelementptr i16, ptr %278, i32 %143
  %280 = load float, ptr %279, align 4, !tbaa !22
  %281 = getelementptr inbounds nuw i16, ptr %71, i32 %150
  %282 = load float, ptr %281, align 4, !tbaa !22
  %283 = getelementptr inbounds nuw i16, ptr %71, i32 %147
  %284 = load float, ptr %283, align 4, !tbaa !22
  %285 = getelementptr inbounds nuw i16, ptr %71, i32 %148
  %286 = load float, ptr %285, align 4, !tbaa !22
  %287 = sub i32 %73, %141
  %288 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %280, float %282, float %284, float %286, i32 %287, float %270, float %271, float %272, float %273, float %274, float %275, float %276, float %277) #5, !srcloc !36
  %289 = extractvalue { float, float, float, float, float, float, float, float } %288, 0
  %290 = extractvalue { float, float, float, float, float, float, float, float } %288, 1
  %291 = extractvalue { float, float, float, float, float, float, float, float } %288, 2
  %292 = extractvalue { float, float, float, float, float, float, float, float } %288, 3
  %293 = extractvalue { float, float, float, float, float, float, float, float } %288, 4
  %294 = extractvalue { float, float, float, float, float, float, float, float } %288, 5
  %295 = extractvalue { float, float, float, float, float, float, float, float } %288, 6
  %296 = extractvalue { float, float, float, float, float, float, float, float } %288, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %297 = getelementptr i16, ptr %75, i32 %146
  %298 = getelementptr i16, ptr %297, i32 %143
  %299 = load float, ptr %298, align 4, !tbaa !22
  %300 = getelementptr inbounds nuw i16, ptr %75, i32 %150
  %301 = load float, ptr %300, align 4, !tbaa !22
  %302 = getelementptr inbounds nuw i16, ptr %75, i32 %147
  %303 = load float, ptr %302, align 4, !tbaa !22
  %304 = getelementptr inbounds nuw i16, ptr %75, i32 %148
  %305 = load float, ptr %304, align 4, !tbaa !22
  %306 = sub i32 %77, %141
  %307 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %299, float %301, float %303, float %305, i32 %306, float %289, float %290, float %291, float %292, float %293, float %294, float %295, float %296) #5, !srcloc !36
  %308 = extractvalue { float, float, float, float, float, float, float, float } %307, 0
  %309 = extractvalue { float, float, float, float, float, float, float, float } %307, 1
  %310 = extractvalue { float, float, float, float, float, float, float, float } %307, 2
  %311 = extractvalue { float, float, float, float, float, float, float, float } %307, 3
  %312 = extractvalue { float, float, float, float, float, float, float, float } %307, 4
  %313 = extractvalue { float, float, float, float, float, float, float, float } %307, 5
  %314 = extractvalue { float, float, float, float, float, float, float, float } %307, 6
  %315 = extractvalue { float, float, float, float, float, float, float, float } %307, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %316 = getelementptr i16, ptr %79, i32 %146
  %317 = getelementptr i16, ptr %316, i32 %143
  %318 = load float, ptr %317, align 4, !tbaa !22
  %319 = getelementptr inbounds nuw i16, ptr %79, i32 %150
  %320 = load float, ptr %319, align 4, !tbaa !22
  %321 = getelementptr inbounds nuw i16, ptr %79, i32 %147
  %322 = load float, ptr %321, align 4, !tbaa !22
  %323 = getelementptr inbounds nuw i16, ptr %79, i32 %148
  %324 = load float, ptr %323, align 4, !tbaa !22
  %325 = sub i32 %81, %141
  %326 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %318, float %320, float %322, float %324, i32 %325, float %308, float %309, float %310, float %311, float %312, float %313, float %314, float %315) #5, !srcloc !36
  %327 = extractvalue { float, float, float, float, float, float, float, float } %326, 0
  %328 = extractvalue { float, float, float, float, float, float, float, float } %326, 1
  %329 = extractvalue { float, float, float, float, float, float, float, float } %326, 2
  %330 = extractvalue { float, float, float, float, float, float, float, float } %326, 3
  %331 = extractvalue { float, float, float, float, float, float, float, float } %326, 4
  %332 = extractvalue { float, float, float, float, float, float, float, float } %326, 5
  %333 = extractvalue { float, float, float, float, float, float, float, float } %326, 6
  %334 = extractvalue { float, float, float, float, float, float, float, float } %326, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %335 = shl i32 %140, 2
  %336 = and i32 %335, -8
  %337 = getelementptr inbounds nuw float, ptr %51, i32 %336
  %338 = getelementptr inbounds nuw float, ptr %337, i32 %154
  store float %327, ptr %338, align 4, !tbaa !22
  %339 = getelementptr inbounds nuw i8, ptr %338, i32 64
  store float %328, ptr %339, align 4, !tbaa !22
  %340 = getelementptr inbounds nuw i8, ptr %338, i32 8
  store float %329, ptr %340, align 4, !tbaa !22
  %341 = getelementptr inbounds nuw i8, ptr %338, i32 72
  store float %330, ptr %341, align 4, !tbaa !22
  %342 = getelementptr inbounds nuw i8, ptr %338, i32 16
  store float %331, ptr %342, align 4, !tbaa !22
  %343 = getelementptr inbounds nuw i8, ptr %338, i32 80
  store float %332, ptr %343, align 4, !tbaa !22
  %344 = getelementptr inbounds nuw i8, ptr %338, i32 24
  store float %333, ptr %344, align 4, !tbaa !22
  %345 = getelementptr inbounds nuw i8, ptr %338, i32 88
  store float %334, ptr %345, align 4, !tbaa !22
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %31, i32 %33) #5, !srcloc !17
  %346 = add nuw nsw i32 %102, 1
  %347 = load i32, ptr %34, align 8, !tbaa !18
  %348 = add i32 %347, 63
  %349 = sdiv i32 %348, 64
  %350 = icmp slt i32 %346, %349
  br i1 %350, label %100, label %87, !llvm.loop !37

351:                                              ; preds = %110, %368
  %352 = phi i32 [ %23, %110 ], [ %380, %368 ]
  %353 = lshr i32 %352, 3
  %354 = or disjoint i32 %353, %111
  %355 = icmp slt i32 %354, %115
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  %356 = and i32 %352, 7
  %357 = or disjoint i32 %114, %356
  %358 = icmp slt i32 %357, %116
  %359 = and i1 %355, %358
  br i1 %359, label %360, label %368

360:                                              ; preds = %351
  %361 = load i64, ptr %45, align 8, !tbaa !38
  %362 = trunc i64 %361 to i32
  %363 = inttoptr i32 %362 to ptr
  %364 = mul i32 %116, %354
  %365 = getelementptr inbounds half, ptr %363, i32 %364
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  %366 = getelementptr inbounds half, ptr %365, i32 %357
  %367 = load half, ptr %366, align 2, !tbaa !31
  br label %368

368:                                              ; preds = %351, %360
  %369 = phi half [ %367, %360 ], [ 0xH0000, %351 ]
  %370 = and i32 %353, 60
  %371 = and i32 %353, 3
  %372 = lshr i32 %356, 1
  %373 = or disjoint i32 %370, %372
  %374 = shl nuw nsw i32 %373, 3
  %375 = shl nuw nsw i32 %352, 2
  %376 = and i32 %375, 4
  %377 = or disjoint i32 %374, %376
  %378 = or disjoint i32 %377, %371
  %379 = getelementptr inbounds nuw half, ptr %42, i32 %378
  store half %369, ptr %379, align 2, !tbaa !31
  %380 = add i32 %352, %25
  %381 = icmp ult i32 %380, 512
  br i1 %381, label %351, label %139, !llvm.loop !39

382:                                              ; preds = %401, %87
  ret void

383:                                              ; preds = %88, %401
  %384 = phi i32 [ %23, %88 ], [ %402, %401 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  %385 = lshr i32 %384, 3
  %386 = or disjoint i32 %91, %385
  %387 = icmp slt i32 %386, %98
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  %388 = and i32 %384, 7
  %389 = or disjoint i32 %95, %388
  %390 = icmp slt i32 %389, %99
  %391 = and i1 %387, %390
  br i1 %391, label %392, label %401

392:                                              ; preds = %383
  %393 = getelementptr inbounds nuw float, ptr %27, i32 %384
  %394 = load float, ptr %393, align 4, !tbaa !22
  %395 = load i64, ptr %97, align 8, !tbaa !40
  %396 = trunc i64 %395 to i32
  %397 = inttoptr i32 %396 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  %398 = mul i32 %99, %386
  %399 = getelementptr inbounds float, ptr %397, i32 %398
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  %400 = getelementptr inbounds float, ptr %399, i32 %389
  store float %394, ptr %400, align 4, !tbaa !22
  br label %401

401:                                              ; preds = %383, %392
  %402 = add i32 %384, %25
  %403 = icmp ult i32 %402, 128
  br i1 %403, label %383, label %382, !llvm.loop !41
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
!12 = !{i64 2147656938}
!13 = !{i64 2147658092}
!14 = !{i64 2149190136}
!15 = !{i64 2147659334}
!16 = !{i64 2147659955}
!17 = !{i64 45488}
!18 = !{!19, !21, i64 32}
!19 = !{!"_ZTS10KernelArgs", !20, i64 0, !20, i64 8, !20, i64 16, !21, i64 24, !21, i64 28, !21, i64 32}
!20 = !{!"long long", !10, i64 0}
!21 = !{!"int", !10, i64 0}
!22 = !{!23, !23, i64 0}
!23 = !{!"float", !10, i64 0}
!24 = distinct !{!24, !25}
!25 = !{!"llvm.loop.mustprogress"}
!26 = !{i64 2147657471}
!27 = !{i64 2147657678}
!28 = !{!19, !21, i64 24}
!29 = !{!19, !21, i64 28}
!30 = !{!19, !20, i64 0}
!31 = !{!32, !32, i64 0}
!32 = !{!"_Float16", !10, i64 0}
!33 = distinct !{!33, !25}
!34 = !{i64 2147654028}
!35 = !{i64 2149189460}
!36 = !{i64 1269246}
!37 = distinct !{!37, !25}
!38 = !{!19, !20, i64 8}
!39 = distinct !{!39, !25}
!40 = !{!19, !20, i64 16}
!41 = distinct !{!41, !25}
