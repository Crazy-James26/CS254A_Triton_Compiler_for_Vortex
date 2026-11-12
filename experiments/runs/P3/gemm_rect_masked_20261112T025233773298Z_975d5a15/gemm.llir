; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p3-sweep-644674/compile/compile_7kbc12kx/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p3-sweep-644674/compile/compile_7kbc12kx/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [99 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p3-sweep-644674/compile/compile_7kbc12kx/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [94 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @gemm, ptr @.str.3, ptr @.str.1, i32 20, ptr null }], section "llvm.metadata"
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
  %25 = alloca i32, align 4
  %26 = alloca i32, align 4
  %27 = alloca ptr, align 4
  store ptr %0, ptr %27, align 4, !tbaa !7
  %28 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %27, ptr nonnull @.str, ptr nonnull @.str.1, i32 20, ptr null)
  %29 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #4, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %26) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %26, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %30 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #4, !srcloc !13
  %31 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %30)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %26) #5
  %32 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #4, !srcloc !14
  %33 = inttoptr i32 %32 to ptr
  %34 = icmp ult i32 %29, 128
  br i1 %34, label %65, label %35

35:                                               ; preds = %65, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %36 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #4, !srcloc !15
  %37 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %36)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %38 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #4, !srcloc !16
  %39 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %38)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %37, i32 %39) #5, !srcloc !17
  %40 = getelementptr inbounds nuw i8, ptr %28, i32 32
  %41 = load i32, ptr %40, align 8, !tbaa !18
  %42 = add i32 %41, 15
  %43 = icmp sgt i32 %42, 15
  br i1 %43, label %44, label %70

44:                                               ; preds = %35
  %45 = getelementptr inbounds nuw i8, ptr %33, i32 512
  %46 = icmp ult i32 %29, 256
  %47 = getelementptr inbounds nuw i8, ptr %28, i32 24
  %48 = getelementptr inbounds nuw i8, ptr %33, i32 1024
  %49 = getelementptr inbounds nuw i8, ptr %28, i32 28
  %50 = getelementptr inbounds nuw i8, ptr %28, i32 8
  %51 = getelementptr inbounds nuw i8, ptr %33, i32 1280
  %52 = getelementptr inbounds nuw i8, ptr %33, i32 1792
  %53 = and i32 %29, 536870908
  %54 = icmp ult i32 %29, 64
  %55 = shl i32 %29, 4
  %56 = and i32 %55, -64
  %57 = ptrtoint ptr %52 to i32
  %58 = shl i32 %29, 3
  %59 = and i32 %58, -32
  %60 = getelementptr inbounds nuw float, ptr %51, i32 %59
  %61 = getelementptr inbounds nuw i8, ptr %33, i32 1920
  %62 = getelementptr inbounds nuw half, ptr %45, i32 %56
  %63 = or disjoint i32 %56, 8
  %64 = getelementptr inbounds nuw half, ptr %45, i32 %63
  br label %83

65:                                               ; preds = %1, %65
  %66 = phi i32 [ %68, %65 ], [ %29, %1 ]
  %67 = getelementptr inbounds nuw float, ptr %33, i32 %66
  store float 0.000000e+00, ptr %67, align 4, !tbaa !22
  %68 = add i32 %66, %31
  %69 = icmp ult i32 %68, 128
  br i1 %69, label %65, label %35, !llvm.loop !24

70:                                               ; preds = %284, %35
  br i1 %34, label %71, label %297

71:                                               ; preds = %70
  %72 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !26
  %73 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %72)
  %74 = shl i32 %73, 4
  %75 = getelementptr inbounds nuw i8, ptr %28, i32 24
  %76 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !27
  %77 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %76)
  %78 = shl i32 %77, 3
  %79 = getelementptr inbounds nuw i8, ptr %28, i32 28
  %80 = getelementptr inbounds nuw i8, ptr %28, i32 16
  %81 = load i32, ptr %75, align 8, !tbaa !28
  %82 = load i32, ptr %79, align 4, !tbaa !29
  br label %298

83:                                               ; preds = %44, %284
  %84 = phi i32 [ %41, %44 ], [ %286, %284 ]
  %85 = phi i32 [ 0, %44 ], [ %285, %284 ]
  br i1 %46, label %86, label %92

86:                                               ; preds = %83
  %87 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !26
  %88 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %87)
  %89 = shl i32 %88, 4
  %90 = shl i32 %85, 4
  %91 = load i32, ptr %47, align 8, !tbaa !28
  br label %100

92:                                               ; preds = %117, %83
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %37, i32 %39) #5, !srcloc !17
  br i1 %34, label %93, label %122

93:                                               ; preds = %92
  %94 = shl i32 %85, 4
  %95 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !27
  %96 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %95)
  %97 = shl i32 %96, 3
  %98 = load i32, ptr %40, align 8, !tbaa !18
  %99 = load i32, ptr %49, align 4, !tbaa !29
  br label %165

100:                                              ; preds = %86, %117
  %101 = phi i32 [ %29, %86 ], [ %120, %117 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  %102 = lshr i32 %101, 4
  %103 = or disjoint i32 %89, %102
  %104 = icmp slt i32 %103, %91
  %105 = and i32 %101, 15
  %106 = or disjoint i32 %105, %90
  %107 = icmp slt i32 %106, %84
  %108 = and i1 %104, %107
  br i1 %108, label %109, label %117

109:                                              ; preds = %100
  %110 = load i64, ptr %28, align 8, !tbaa !30
  %111 = trunc i64 %110 to i32
  %112 = inttoptr i32 %111 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  %113 = mul i32 %84, %103
  %114 = getelementptr inbounds half, ptr %112, i32 %113
  %115 = getelementptr inbounds half, ptr %114, i32 %106
  %116 = load half, ptr %115, align 2, !tbaa !31
  br label %117

117:                                              ; preds = %100, %109
  %118 = phi half [ %116, %109 ], [ 0xH0000, %100 ]
  %119 = getelementptr inbounds nuw half, ptr %45, i32 %101
  store half %118, ptr %119, align 2, !tbaa !31
  %120 = add i32 %101, %31
  %121 = icmp ult i32 %120, 256
  br i1 %121, label %100, label %92, !llvm.loop !33

122:                                              ; preds = %182, %92
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %37, i32 %39) #5, !srcloc !17
  %123 = call i32 asm "csrr $0, $1", "=r,i"(i32 3264) #4, !srcloc !34
  %124 = lshr i32 %123, 1
  %125 = add nuw i32 %124, %53
  %126 = and i32 %123, 1
  %127 = shl i32 %125, 3
  %128 = or disjoint i32 %127, %126
  %129 = getelementptr inbounds nuw float, ptr %33, i32 %128
  %130 = load float, ptr %129, align 4, !tbaa !22
  %131 = shl i32 %125, 3
  %132 = add i32 %131, 16
  %133 = or disjoint i32 %132, %126
  %134 = getelementptr inbounds nuw float, ptr %33, i32 %133
  %135 = load float, ptr %134, align 4, !tbaa !22
  %136 = or disjoint i32 %126, 2
  %137 = or disjoint i32 %127, %136
  %138 = getelementptr inbounds nuw float, ptr %33, i32 %137
  %139 = load float, ptr %138, align 4, !tbaa !22
  %140 = or disjoint i32 %132, %136
  %141 = getelementptr inbounds nuw float, ptr %33, i32 %140
  %142 = load float, ptr %141, align 4, !tbaa !22
  %143 = or disjoint i32 %126, 4
  %144 = or disjoint i32 %127, %143
  %145 = getelementptr inbounds nuw float, ptr %33, i32 %144
  %146 = load float, ptr %145, align 4, !tbaa !22
  %147 = or disjoint i32 %132, %143
  %148 = getelementptr inbounds nuw float, ptr %33, i32 %147
  %149 = load float, ptr %148, align 4, !tbaa !22
  %150 = or disjoint i32 %126, 6
  %151 = or disjoint i32 %127, %150
  %152 = getelementptr inbounds nuw float, ptr %33, i32 %151
  %153 = load float, ptr %152, align 4, !tbaa !22
  %154 = or disjoint i32 %132, %150
  %155 = getelementptr inbounds nuw float, ptr %33, i32 %154
  %156 = load float, ptr %155, align 4, !tbaa !22
  %157 = shl i32 %123, 1
  %158 = and i32 %157, 2
  %159 = shl i32 %124, 4
  %160 = or disjoint i32 %158, %159
  %161 = or disjoint i32 %160, 4
  %162 = add i32 %159, 32
  %163 = or disjoint i32 %162, %158
  %164 = or disjoint i32 %163, 4
  br i1 %54, label %257, label %187

165:                                              ; preds = %93, %182
  %166 = phi i32 [ %29, %93 ], [ %185, %182 ]
  %167 = lshr i32 %166, 3
  %168 = or disjoint i32 %167, %94
  %169 = icmp slt i32 %168, %98
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  %170 = and i32 %166, 7
  %171 = or disjoint i32 %97, %170
  %172 = icmp slt i32 %171, %99
  %173 = and i1 %169, %172
  br i1 %173, label %174, label %182

174:                                              ; preds = %165
  %175 = load i64, ptr %50, align 8, !tbaa !35
  %176 = trunc i64 %175 to i32
  %177 = inttoptr i32 %176 to ptr
  %178 = mul i32 %99, %168
  %179 = getelementptr inbounds half, ptr %177, i32 %178
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  %180 = getelementptr inbounds half, ptr %179, i32 %171
  %181 = load half, ptr %180, align 2, !tbaa !31
  br label %182

182:                                              ; preds = %165, %174
  %183 = phi half [ %181, %174 ], [ 0xH0000, %165 ]
  %184 = getelementptr inbounds nuw half, ptr %48, i32 %166
  store half %183, ptr %184, align 2, !tbaa !31
  %185 = add i32 %166, %31
  %186 = icmp ult i32 %185, 128
  br i1 %186, label %165, label %122, !llvm.loop !36

187:                                              ; preds = %257, %122
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %37, i32 %39) #5, !srcloc !17
  %188 = getelementptr i16, ptr %62, i32 %158
  %189 = getelementptr i16, ptr %188, i32 %159
  %190 = load float, ptr %189, align 4, !tbaa !22
  %191 = getelementptr inbounds nuw i16, ptr %62, i32 %161
  %192 = load float, ptr %191, align 4, !tbaa !22
  %193 = getelementptr inbounds nuw i16, ptr %62, i32 %163
  %194 = load float, ptr %193, align 4, !tbaa !22
  %195 = getelementptr inbounds nuw i16, ptr %62, i32 %164
  %196 = load float, ptr %195, align 4, !tbaa !22
  %197 = call i32 asm "csrr $0, $1", "=r,i"(i32 4035) #4
  %198 = sub i32 %57, %197
  %199 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %190, float %192, float %194, float %196, i32 %198, float %130, float %135, float %139, float %142, float %146, float %149, float %153, float %156) #5, !srcloc !37
  %200 = extractvalue { float, float, float, float, float, float, float, float } %199, 0
  %201 = extractvalue { float, float, float, float, float, float, float, float } %199, 1
  %202 = extractvalue { float, float, float, float, float, float, float, float } %199, 2
  %203 = extractvalue { float, float, float, float, float, float, float, float } %199, 3
  %204 = extractvalue { float, float, float, float, float, float, float, float } %199, 4
  %205 = extractvalue { float, float, float, float, float, float, float, float } %199, 5
  %206 = extractvalue { float, float, float, float, float, float, float, float } %199, 6
  %207 = extractvalue { float, float, float, float, float, float, float, float } %199, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %37, i32 %39) #5, !srcloc !17
  br i1 %54, label %208, label %227

208:                                              ; preds = %187, %208
  %209 = phi i32 [ %225, %208 ], [ %29, %187 ]
  %210 = lshr i32 %209, 3
  %211 = or disjoint i32 %209, 64
  %212 = getelementptr inbounds nuw half, ptr %48, i32 %211
  %213 = load i16, ptr %212, align 2, !tbaa !38
  %214 = and i32 %210, 4
  %215 = and i32 %210, 3
  %216 = lshr i32 %209, 1
  %217 = and i32 %216, 3
  %218 = or disjoint i32 %214, %217
  %219 = shl nuw nsw i32 %218, 3
  %220 = shl nuw nsw i32 %209, 2
  %221 = and i32 %220, 4
  %222 = or disjoint i32 %219, %221
  %223 = or disjoint i32 %222, %215
  %224 = getelementptr inbounds nuw i16, ptr %52, i32 %223
  store i16 %213, ptr %224, align 2, !tbaa !38
  %225 = add i32 %209, %31
  %226 = icmp ult i32 %225, 64
  br i1 %226, label %208, label %227, !llvm.loop !40

227:                                              ; preds = %208, %187
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %37, i32 %39) #5, !srcloc !17
  %228 = getelementptr i16, ptr %64, i32 %158
  %229 = getelementptr i16, ptr %228, i32 %159
  %230 = load float, ptr %229, align 4, !tbaa !22
  %231 = getelementptr inbounds nuw i16, ptr %64, i32 %161
  %232 = load float, ptr %231, align 4, !tbaa !22
  %233 = getelementptr inbounds nuw i16, ptr %64, i32 %163
  %234 = load float, ptr %233, align 4, !tbaa !22
  %235 = getelementptr inbounds nuw i16, ptr %64, i32 %164
  %236 = load float, ptr %235, align 4, !tbaa !22
  %237 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %230, float %232, float %234, float %236, i32 %198, float %200, float %201, float %202, float %203, float %204, float %205, float %206, float %207) #5, !srcloc !37
  %238 = extractvalue { float, float, float, float, float, float, float, float } %237, 0
  %239 = extractvalue { float, float, float, float, float, float, float, float } %237, 1
  %240 = extractvalue { float, float, float, float, float, float, float, float } %237, 2
  %241 = extractvalue { float, float, float, float, float, float, float, float } %237, 3
  %242 = extractvalue { float, float, float, float, float, float, float, float } %237, 4
  %243 = extractvalue { float, float, float, float, float, float, float, float } %237, 5
  %244 = extractvalue { float, float, float, float, float, float, float, float } %237, 6
  %245 = extractvalue { float, float, float, float, float, float, float, float } %237, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %37, i32 %39) #5, !srcloc !17
  %246 = shl i32 %123, 2
  %247 = and i32 %246, -8
  %248 = getelementptr inbounds nuw float, ptr %60, i32 %247
  %249 = getelementptr inbounds nuw float, ptr %248, i32 %126
  store float %238, ptr %249, align 4, !tbaa !22
  %250 = getelementptr inbounds nuw i8, ptr %249, i32 64
  store float %239, ptr %250, align 4, !tbaa !22
  %251 = getelementptr inbounds nuw i8, ptr %249, i32 8
  store float %240, ptr %251, align 4, !tbaa !22
  %252 = getelementptr inbounds nuw i8, ptr %249, i32 72
  store float %241, ptr %252, align 4, !tbaa !22
  %253 = getelementptr inbounds nuw i8, ptr %249, i32 16
  store float %242, ptr %253, align 4, !tbaa !22
  %254 = getelementptr inbounds nuw i8, ptr %249, i32 80
  store float %243, ptr %254, align 4, !tbaa !22
  %255 = getelementptr inbounds nuw i8, ptr %249, i32 24
  store float %244, ptr %255, align 4, !tbaa !22
  %256 = getelementptr inbounds nuw i8, ptr %249, i32 88
  store float %245, ptr %256, align 4, !tbaa !22
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %23) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %23) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %37, i32 %39) #5, !srcloc !17
  br i1 %34, label %276, label %283

257:                                              ; preds = %122, %257
  %258 = phi i32 [ %273, %257 ], [ %29, %122 ]
  %259 = lshr i32 %258, 3
  %260 = getelementptr inbounds nuw half, ptr %48, i32 %258
  %261 = load i16, ptr %260, align 2, !tbaa !38
  %262 = and i32 %259, 4
  %263 = and i32 %259, 3
  %264 = lshr i32 %258, 1
  %265 = and i32 %264, 3
  %266 = or disjoint i32 %262, %265
  %267 = shl nuw nsw i32 %266, 3
  %268 = shl nuw nsw i32 %258, 2
  %269 = and i32 %268, 4
  %270 = or disjoint i32 %267, %269
  %271 = or disjoint i32 %270, %263
  %272 = getelementptr inbounds nuw i16, ptr %52, i32 %271
  store i16 %261, ptr %272, align 2, !tbaa !38
  %273 = add i32 %258, %31
  %274 = icmp ult i32 %273, 64
  br i1 %274, label %257, label %187, !llvm.loop !40

275:                                              ; preds = %276
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %37, i32 %39) #5, !srcloc !17
  br label %290

276:                                              ; preds = %227, %276
  %277 = phi i32 [ %281, %276 ], [ %29, %227 ]
  %278 = getelementptr inbounds nuw float, ptr %51, i32 %277
  %279 = load float, ptr %278, align 4, !tbaa !22
  %280 = getelementptr inbounds nuw float, ptr %61, i32 %277
  store float %279, ptr %280, align 4, !tbaa !22
  %281 = add i32 %277, %31
  %282 = icmp ult i32 %281, 128
  br i1 %282, label %276, label %275, !llvm.loop !41

283:                                              ; preds = %227
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %37, i32 %39) #5, !srcloc !17
  br label %284

284:                                              ; preds = %290, %283
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %25) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %25, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %25) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %37, i32 %39) #5, !srcloc !17
  %285 = add nuw nsw i32 %85, 1
  %286 = load i32, ptr %40, align 8, !tbaa !18
  %287 = add i32 %286, 15
  %288 = sdiv i32 %287, 16
  %289 = icmp slt i32 %285, %288
  br i1 %289, label %83, label %70, !llvm.loop !42

290:                                              ; preds = %275, %290
  %291 = phi i32 [ %295, %290 ], [ %29, %275 ]
  %292 = getelementptr inbounds nuw float, ptr %61, i32 %291
  %293 = load float, ptr %292, align 4, !tbaa !22
  %294 = getelementptr inbounds nuw float, ptr %33, i32 %291
  store float %293, ptr %294, align 4, !tbaa !22
  %295 = add i32 %291, %31
  %296 = icmp ult i32 %295, 128
  br i1 %296, label %290, label %284, !llvm.loop !43

297:                                              ; preds = %316, %70
  ret void

298:                                              ; preds = %71, %316
  %299 = phi i32 [ %29, %71 ], [ %317, %316 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  %300 = lshr i32 %299, 3
  %301 = or disjoint i32 %74, %300
  %302 = icmp slt i32 %301, %81
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  %303 = and i32 %299, 7
  %304 = or disjoint i32 %78, %303
  %305 = icmp slt i32 %304, %82
  %306 = and i1 %302, %305
  br i1 %306, label %307, label %316

307:                                              ; preds = %298
  %308 = getelementptr inbounds nuw float, ptr %33, i32 %299
  %309 = load float, ptr %308, align 4, !tbaa !22
  %310 = load i64, ptr %80, align 8, !tbaa !44
  %311 = trunc i64 %310 to i32
  %312 = inttoptr i32 %311 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  %313 = mul i32 %82, %301
  %314 = getelementptr inbounds float, ptr %312, i32 %313
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  %315 = getelementptr inbounds float, ptr %314, i32 %304
  store float %309, ptr %315, align 4, !tbaa !22
  br label %316

316:                                              ; preds = %298, %307
  %317 = add i32 %299, %31
  %318 = icmp ult i32 %317, 128
  br i1 %318, label %298, label %297, !llvm.loop !45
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
!12 = !{i64 2147657412}
!13 = !{i64 2147658566}
!14 = !{i64 2148789488}
!15 = !{i64 2147659808}
!16 = !{i64 2147660429}
!17 = !{i64 45962}
!18 = !{!19, !21, i64 32}
!19 = !{!"_ZTS10KernelArgs", !20, i64 0, !20, i64 8, !20, i64 16, !21, i64 24, !21, i64 28, !21, i64 32}
!20 = !{!"long long", !10, i64 0}
!21 = !{!"int", !10, i64 0}
!22 = !{!23, !23, i64 0}
!23 = !{!"float", !10, i64 0}
!24 = distinct !{!24, !25}
!25 = !{!"llvm.loop.mustprogress"}
!26 = !{i64 2147657945}
!27 = !{i64 2147658152}
!28 = !{!19, !21, i64 24}
!29 = !{!19, !21, i64 28}
!30 = !{!19, !20, i64 0}
!31 = !{!32, !32, i64 0}
!32 = !{!"_Float16", !10, i64 0}
!33 = distinct !{!33, !25}
!34 = !{i64 2147654502}
!35 = !{!19, !20, i64 8}
!36 = distinct !{!36, !25}
!37 = !{i64 239206}
!38 = !{!39, !39, i64 0}
!39 = !{!"short", !10, i64 0}
!40 = distinct !{!40, !25}
!41 = distinct !{!41, !25}
!42 = distinct !{!42, !25}
!43 = distinct !{!43, !25}
!44 = !{!19, !20, i64 16}
!45 = distinct !{!45, !25}
