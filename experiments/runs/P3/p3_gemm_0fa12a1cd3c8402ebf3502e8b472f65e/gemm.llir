; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p3-644540/compile/compile_9feqtszj/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p3-644540/compile/compile_9feqtszj/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p3-644540/compile/compile_9feqtszj/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [94 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @gemm, ptr @.str.3, ptr @.str.1, i32 19, ptr null }], section "llvm.metadata"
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
  %23 = alloca ptr, align 4
  store ptr %0, ptr %23, align 4, !tbaa !7
  %24 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.1, i32 19, ptr null)
  %25 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #4, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %26 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #4, !srcloc !13
  %27 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %26)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #5
  %28 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #4, !srcloc !14
  %29 = inttoptr i32 %28 to ptr
  %30 = icmp ult i32 %25, 128
  br i1 %30, label %49, label %31

31:                                               ; preds = %49, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %32 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #4, !srcloc !15
  %33 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %32)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %34 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #4, !srcloc !16
  %35 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %34)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %33, i32 %35) #5, !srcloc !17
  %36 = getelementptr inbounds nuw i8, ptr %24, i32 32
  %37 = load i32, ptr %36, align 8, !tbaa !18
  %38 = add i32 %37, 15
  %39 = icmp sgt i32 %38, 15
  br i1 %39, label %40, label %54

40:                                               ; preds = %31
  %41 = getelementptr inbounds nuw i8, ptr %29, i32 512
  %42 = icmp ult i32 %25, 256
  %43 = getelementptr inbounds nuw i8, ptr %24, i32 24
  %44 = getelementptr inbounds nuw i8, ptr %29, i32 1024
  %45 = getelementptr inbounds nuw i8, ptr %24, i32 28
  %46 = getelementptr inbounds nuw i8, ptr %24, i32 8
  %47 = getelementptr inbounds nuw i8, ptr %29, i32 1280
  %48 = getelementptr inbounds nuw i8, ptr %29, i32 1792
  br label %67

49:                                               ; preds = %1, %49
  %50 = phi i32 [ %52, %49 ], [ %25, %1 ]
  %51 = getelementptr inbounds nuw float, ptr %29, i32 %50
  store float 0.000000e+00, ptr %51, align 4, !tbaa !22
  %52 = add i32 %50, %27
  %53 = icmp ult i32 %52, 128
  br i1 %53, label %49, label %31, !llvm.loop !24

54:                                               ; preds = %308, %31
  br i1 %30, label %55, label %321

55:                                               ; preds = %54
  %56 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !26
  %57 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %56)
  %58 = shl i32 %57, 4
  %59 = getelementptr inbounds nuw i8, ptr %24, i32 24
  %60 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !27
  %61 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %60)
  %62 = shl i32 %61, 3
  %63 = getelementptr inbounds nuw i8, ptr %24, i32 28
  %64 = getelementptr inbounds nuw i8, ptr %24, i32 16
  %65 = load i32, ptr %59, align 8, !tbaa !28
  %66 = load i32, ptr %63, align 4, !tbaa !29
  br label %322

67:                                               ; preds = %40, %308
  %68 = phi i32 [ %37, %40 ], [ %310, %308 ]
  %69 = phi i32 [ 0, %40 ], [ %309, %308 ]
  br i1 %42, label %70, label %76

70:                                               ; preds = %67
  %71 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !26
  %72 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %71)
  %73 = shl i32 %72, 4
  %74 = shl i32 %69, 4
  %75 = load i32, ptr %43, align 8, !tbaa !28
  br label %84

76:                                               ; preds = %101, %67
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %33, i32 %35) #5, !srcloc !17
  br i1 %30, label %77, label %129

77:                                               ; preds = %76
  %78 = shl i32 %69, 4
  %79 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !27
  %80 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %79)
  %81 = shl i32 %80, 3
  %82 = load i32, ptr %36, align 8, !tbaa !18
  %83 = load i32, ptr %45, align 4, !tbaa !29
  br label %107

84:                                               ; preds = %70, %101
  %85 = phi i32 [ %25, %70 ], [ %104, %101 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  %86 = lshr i32 %85, 4
  %87 = or disjoint i32 %73, %86
  %88 = icmp slt i32 %87, %75
  %89 = and i32 %85, 15
  %90 = or disjoint i32 %89, %74
  %91 = icmp slt i32 %90, %68
  %92 = and i1 %88, %91
  br i1 %92, label %93, label %101

93:                                               ; preds = %84
  %94 = load i64, ptr %24, align 8, !tbaa !30
  %95 = trunc i64 %94 to i32
  %96 = inttoptr i32 %95 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  %97 = mul i32 %68, %87
  %98 = getelementptr inbounds half, ptr %96, i32 %97
  %99 = getelementptr inbounds half, ptr %98, i32 %90
  %100 = load half, ptr %99, align 2, !tbaa !31
  br label %101

101:                                              ; preds = %84, %93
  %102 = phi half [ %100, %93 ], [ 0xH0000, %84 ]
  %103 = getelementptr inbounds nuw half, ptr %41, i32 %85
  store half %102, ptr %103, align 2, !tbaa !31
  %104 = add i32 %85, %27
  %105 = icmp ult i32 %104, 256
  br i1 %105, label %84, label %76, !llvm.loop !33

106:                                              ; preds = %124
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %33, i32 %35) #5, !srcloc !17
  br label %131

107:                                              ; preds = %77, %124
  %108 = phi i32 [ %25, %77 ], [ %127, %124 ]
  %109 = lshr i32 %108, 3
  %110 = or disjoint i32 %109, %78
  %111 = icmp slt i32 %110, %82
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  %112 = and i32 %108, 7
  %113 = or disjoint i32 %81, %112
  %114 = icmp slt i32 %113, %83
  %115 = and i1 %111, %114
  br i1 %115, label %116, label %124

116:                                              ; preds = %107
  %117 = load i64, ptr %46, align 8, !tbaa !34
  %118 = trunc i64 %117 to i32
  %119 = inttoptr i32 %118 to ptr
  %120 = mul i32 %83, %110
  %121 = getelementptr inbounds half, ptr %119, i32 %120
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  %122 = getelementptr inbounds half, ptr %121, i32 %113
  %123 = load half, ptr %122, align 2, !tbaa !31
  br label %124

124:                                              ; preds = %107, %116
  %125 = phi half [ %123, %116 ], [ 0xH0000, %107 ]
  %126 = getelementptr inbounds nuw half, ptr %44, i32 %108
  store half %125, ptr %126, align 2, !tbaa !31
  %127 = add i32 %108, %27
  %128 = icmp ult i32 %127, 128
  br i1 %128, label %107, label %106, !llvm.loop !35

129:                                              ; preds = %76
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %33, i32 %35) #5, !srcloc !17
  br label %130

130:                                              ; preds = %131, %129
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %33, i32 %35) #5, !srcloc !17
  br i1 %30, label %300, label %307

131:                                              ; preds = %106, %131
  %132 = phi i32 [ %297, %131 ], [ %25, %106 ]
  %133 = and i32 %132, 7
  %134 = getelementptr inbounds nuw float, ptr %29, i32 %132
  %135 = load float, ptr %134, align 4, !tbaa !22
  %136 = shl nuw nsw i32 %132, 1
  %137 = and i32 %136, 240
  %138 = getelementptr inbounds nuw half, ptr %41, i32 %137
  %139 = load half, ptr %138, align 2, !tbaa !31
  %140 = fpext contract half %139 to float
  %141 = getelementptr inbounds nuw half, ptr %44, i32 %133
  %142 = load half, ptr %141, align 2, !tbaa !31
  %143 = fpext contract half %142 to float
  %144 = fmul contract float %140, %143
  %145 = fadd contract float %135, %144
  %146 = or disjoint i32 %137, 1
  %147 = getelementptr inbounds nuw half, ptr %41, i32 %146
  %148 = load half, ptr %147, align 2, !tbaa !31
  %149 = fpext contract half %148 to float
  %150 = or disjoint i32 %133, 8
  %151 = getelementptr inbounds nuw half, ptr %44, i32 %150
  %152 = load half, ptr %151, align 2, !tbaa !31
  %153 = fpext contract half %152 to float
  %154 = fmul contract float %149, %153
  %155 = fadd contract float %145, %154
  %156 = or disjoint i32 %137, 2
  %157 = getelementptr inbounds nuw half, ptr %41, i32 %156
  %158 = load half, ptr %157, align 2, !tbaa !31
  %159 = fpext contract half %158 to float
  %160 = or disjoint i32 %133, 16
  %161 = getelementptr inbounds nuw half, ptr %44, i32 %160
  %162 = load half, ptr %161, align 2, !tbaa !31
  %163 = fpext contract half %162 to float
  %164 = fmul contract float %159, %163
  %165 = fadd contract float %155, %164
  %166 = or disjoint i32 %137, 3
  %167 = getelementptr inbounds nuw half, ptr %41, i32 %166
  %168 = load half, ptr %167, align 2, !tbaa !31
  %169 = fpext contract half %168 to float
  %170 = or disjoint i32 %133, 24
  %171 = getelementptr inbounds nuw half, ptr %44, i32 %170
  %172 = load half, ptr %171, align 2, !tbaa !31
  %173 = fpext contract half %172 to float
  %174 = fmul contract float %169, %173
  %175 = fadd contract float %165, %174
  %176 = or disjoint i32 %137, 4
  %177 = getelementptr inbounds nuw half, ptr %41, i32 %176
  %178 = load half, ptr %177, align 2, !tbaa !31
  %179 = fpext contract half %178 to float
  %180 = or disjoint i32 %133, 32
  %181 = getelementptr inbounds nuw half, ptr %44, i32 %180
  %182 = load half, ptr %181, align 2, !tbaa !31
  %183 = fpext contract half %182 to float
  %184 = fmul contract float %179, %183
  %185 = fadd contract float %175, %184
  %186 = or disjoint i32 %137, 5
  %187 = getelementptr inbounds nuw half, ptr %41, i32 %186
  %188 = load half, ptr %187, align 2, !tbaa !31
  %189 = fpext contract half %188 to float
  %190 = or disjoint i32 %133, 40
  %191 = getelementptr inbounds nuw half, ptr %44, i32 %190
  %192 = load half, ptr %191, align 2, !tbaa !31
  %193 = fpext contract half %192 to float
  %194 = fmul contract float %189, %193
  %195 = fadd contract float %185, %194
  %196 = or disjoint i32 %137, 6
  %197 = getelementptr inbounds nuw half, ptr %41, i32 %196
  %198 = load half, ptr %197, align 2, !tbaa !31
  %199 = fpext contract half %198 to float
  %200 = or disjoint i32 %133, 48
  %201 = getelementptr inbounds nuw half, ptr %44, i32 %200
  %202 = load half, ptr %201, align 2, !tbaa !31
  %203 = fpext contract half %202 to float
  %204 = fmul contract float %199, %203
  %205 = fadd contract float %195, %204
  %206 = or disjoint i32 %137, 7
  %207 = getelementptr inbounds nuw half, ptr %41, i32 %206
  %208 = load half, ptr %207, align 2, !tbaa !31
  %209 = fpext contract half %208 to float
  %210 = or disjoint i32 %133, 56
  %211 = getelementptr inbounds nuw half, ptr %44, i32 %210
  %212 = load half, ptr %211, align 2, !tbaa !31
  %213 = fpext contract half %212 to float
  %214 = fmul contract float %209, %213
  %215 = fadd contract float %205, %214
  %216 = or disjoint i32 %137, 8
  %217 = getelementptr inbounds nuw half, ptr %41, i32 %216
  %218 = load half, ptr %217, align 2, !tbaa !31
  %219 = fpext contract half %218 to float
  %220 = or disjoint i32 %133, 64
  %221 = getelementptr inbounds nuw half, ptr %44, i32 %220
  %222 = load half, ptr %221, align 2, !tbaa !31
  %223 = fpext contract half %222 to float
  %224 = fmul contract float %219, %223
  %225 = fadd contract float %215, %224
  %226 = or disjoint i32 %137, 9
  %227 = getelementptr inbounds nuw half, ptr %41, i32 %226
  %228 = load half, ptr %227, align 2, !tbaa !31
  %229 = fpext contract half %228 to float
  %230 = or disjoint i32 %133, 72
  %231 = getelementptr inbounds nuw half, ptr %44, i32 %230
  %232 = load half, ptr %231, align 2, !tbaa !31
  %233 = fpext contract half %232 to float
  %234 = fmul contract float %229, %233
  %235 = fadd contract float %225, %234
  %236 = or disjoint i32 %137, 10
  %237 = getelementptr inbounds nuw half, ptr %41, i32 %236
  %238 = load half, ptr %237, align 2, !tbaa !31
  %239 = fpext contract half %238 to float
  %240 = or disjoint i32 %133, 80
  %241 = getelementptr inbounds nuw half, ptr %44, i32 %240
  %242 = load half, ptr %241, align 2, !tbaa !31
  %243 = fpext contract half %242 to float
  %244 = fmul contract float %239, %243
  %245 = fadd contract float %235, %244
  %246 = or disjoint i32 %137, 11
  %247 = getelementptr inbounds nuw half, ptr %41, i32 %246
  %248 = load half, ptr %247, align 2, !tbaa !31
  %249 = fpext contract half %248 to float
  %250 = or disjoint i32 %133, 88
  %251 = getelementptr inbounds nuw half, ptr %44, i32 %250
  %252 = load half, ptr %251, align 2, !tbaa !31
  %253 = fpext contract half %252 to float
  %254 = fmul contract float %249, %253
  %255 = fadd contract float %245, %254
  %256 = or disjoint i32 %137, 12
  %257 = getelementptr inbounds nuw half, ptr %41, i32 %256
  %258 = load half, ptr %257, align 2, !tbaa !31
  %259 = fpext contract half %258 to float
  %260 = or disjoint i32 %133, 96
  %261 = getelementptr inbounds nuw half, ptr %44, i32 %260
  %262 = load half, ptr %261, align 2, !tbaa !31
  %263 = fpext contract half %262 to float
  %264 = fmul contract float %259, %263
  %265 = fadd contract float %255, %264
  %266 = or disjoint i32 %137, 13
  %267 = getelementptr inbounds nuw half, ptr %41, i32 %266
  %268 = load half, ptr %267, align 2, !tbaa !31
  %269 = fpext contract half %268 to float
  %270 = or disjoint i32 %133, 104
  %271 = getelementptr inbounds nuw half, ptr %44, i32 %270
  %272 = load half, ptr %271, align 2, !tbaa !31
  %273 = fpext contract half %272 to float
  %274 = fmul contract float %269, %273
  %275 = fadd contract float %265, %274
  %276 = or i32 %136, 14
  %277 = getelementptr inbounds nuw half, ptr %41, i32 %276
  %278 = load half, ptr %277, align 2, !tbaa !31
  %279 = fpext contract half %278 to float
  %280 = or disjoint i32 %133, 112
  %281 = getelementptr inbounds nuw half, ptr %44, i32 %280
  %282 = load half, ptr %281, align 2, !tbaa !31
  %283 = fpext contract half %282 to float
  %284 = fmul contract float %279, %283
  %285 = fadd contract float %275, %284
  %286 = or i32 %136, 15
  %287 = getelementptr inbounds nuw half, ptr %41, i32 %286
  %288 = load half, ptr %287, align 2, !tbaa !31
  %289 = fpext contract half %288 to float
  %290 = or i32 %132, 120
  %291 = getelementptr inbounds nuw half, ptr %44, i32 %290
  %292 = load half, ptr %291, align 2, !tbaa !31
  %293 = fpext contract half %292 to float
  %294 = fmul contract float %289, %293
  %295 = fadd contract float %285, %294
  %296 = getelementptr inbounds nuw float, ptr %47, i32 %132
  store float %295, ptr %296, align 4, !tbaa !22
  %297 = add i32 %132, %27
  %298 = icmp ult i32 %297, 128
  br i1 %298, label %131, label %130, !llvm.loop !36

299:                                              ; preds = %300
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %33, i32 %35) #5, !srcloc !17
  br label %314

300:                                              ; preds = %130, %300
  %301 = phi i32 [ %305, %300 ], [ %25, %130 ]
  %302 = getelementptr inbounds nuw float, ptr %47, i32 %301
  %303 = load float, ptr %302, align 4, !tbaa !22
  %304 = getelementptr inbounds nuw float, ptr %48, i32 %301
  store float %303, ptr %304, align 4, !tbaa !22
  %305 = add i32 %301, %27
  %306 = icmp ult i32 %305, 128
  br i1 %306, label %300, label %299, !llvm.loop !37

307:                                              ; preds = %130
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %33, i32 %35) #5, !srcloc !17
  br label %308

308:                                              ; preds = %314, %307
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %33, i32 %35) #5, !srcloc !17
  %309 = add nuw nsw i32 %69, 1
  %310 = load i32, ptr %36, align 8, !tbaa !18
  %311 = add i32 %310, 15
  %312 = sdiv i32 %311, 16
  %313 = icmp slt i32 %309, %312
  br i1 %313, label %67, label %54, !llvm.loop !38

314:                                              ; preds = %299, %314
  %315 = phi i32 [ %319, %314 ], [ %25, %299 ]
  %316 = getelementptr inbounds nuw float, ptr %48, i32 %315
  %317 = load float, ptr %316, align 4, !tbaa !22
  %318 = getelementptr inbounds nuw float, ptr %29, i32 %315
  store float %317, ptr %318, align 4, !tbaa !22
  %319 = add i32 %315, %27
  %320 = icmp ult i32 %319, 128
  br i1 %320, label %314, label %308, !llvm.loop !39

321:                                              ; preds = %340, %54
  ret void

322:                                              ; preds = %55, %340
  %323 = phi i32 [ %25, %55 ], [ %341, %340 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  %324 = lshr i32 %323, 3
  %325 = or disjoint i32 %58, %324
  %326 = icmp slt i32 %325, %65
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  %327 = and i32 %323, 7
  %328 = or disjoint i32 %62, %327
  %329 = icmp slt i32 %328, %66
  %330 = and i1 %326, %329
  br i1 %330, label %331, label %340

331:                                              ; preds = %322
  %332 = getelementptr inbounds nuw float, ptr %29, i32 %323
  %333 = load float, ptr %332, align 4, !tbaa !22
  %334 = load i64, ptr %64, align 8, !tbaa !40
  %335 = trunc i64 %334 to i32
  %336 = inttoptr i32 %335 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  %337 = mul i32 %66, %325
  %338 = getelementptr inbounds float, ptr %336, i32 %337
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  %339 = getelementptr inbounds float, ptr %338, i32 %328
  store float %333, ptr %339, align 4, !tbaa !22
  br label %340

340:                                              ; preds = %322, %331
  %341 = add i32 %323, %27
  %342 = icmp ult i32 %341, 128
  br i1 %342, label %322, label %321, !llvm.loop !41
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
!12 = !{i64 2147656529}
!13 = !{i64 2147657683}
!14 = !{i64 2147669129}
!15 = !{i64 2147658925}
!16 = !{i64 2147659546}
!17 = !{i64 45079}
!18 = !{!19, !21, i64 32}
!19 = !{!"_ZTS10KernelArgs", !20, i64 0, !20, i64 8, !20, i64 16, !21, i64 24, !21, i64 28, !21, i64 32}
!20 = !{!"long long", !10, i64 0}
!21 = !{!"int", !10, i64 0}
!22 = !{!23, !23, i64 0}
!23 = !{!"float", !10, i64 0}
!24 = distinct !{!24, !25}
!25 = !{!"llvm.loop.mustprogress"}
!26 = !{i64 2147657062}
!27 = !{i64 2147657269}
!28 = !{!19, !21, i64 24}
!29 = !{!19, !21, i64 28}
!30 = !{!19, !20, i64 0}
!31 = !{!32, !32, i64 0}
!32 = !{!"_Float16", !10, i64 0}
!33 = distinct !{!33, !25}
!34 = !{!19, !20, i64 8}
!35 = distinct !{!35, !25}
!36 = distinct !{!36, !25}
!37 = distinct !{!37, !25}
!38 = distinct !{!38, !25}
!39 = distinct !{!39, !25}
!40 = !{!19, !20, i64 16}
!41 = distinct !{!41, !25}
