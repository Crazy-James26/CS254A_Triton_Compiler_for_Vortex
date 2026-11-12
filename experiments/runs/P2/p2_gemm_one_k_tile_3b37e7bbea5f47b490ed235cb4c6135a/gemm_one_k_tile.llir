; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_e0a_0rxc/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_e0a_0rxc/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [94 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/exp-645537/compile/compile_e0a_0rxc/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @gemm_one_k_tile, ptr @.str.3, ptr @.str.1, i32 20, ptr null }], section "llvm.metadata"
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
  %17 = alloca ptr, align 4
  store ptr %0, ptr %17, align 4, !tbaa !7
  %18 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.1, i32 20, ptr null)
  %19 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #4, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %20 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #4, !srcloc !13
  %21 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %20)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #5
  %22 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #4, !srcloc !14
  %23 = inttoptr i32 %22 to ptr
  %24 = icmp ult i32 %19, 256
  br i1 %24, label %25, label %33

25:                                               ; preds = %1
  %26 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %27 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %26)
  %28 = shl i32 %27, 4
  %29 = getelementptr inbounds nuw i8, ptr %18, i32 24
  %30 = getelementptr inbounds nuw i8, ptr %18, i32 32
  %31 = load i32, ptr %29, align 8, !tbaa !16
  %32 = load i32, ptr %30, align 8, !tbaa !20
  br label %49

33:                                               ; preds = %65, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %34 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #4, !srcloc !21
  %35 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %34)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %36 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #4, !srcloc !22
  %37 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %36)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !23
  %38 = getelementptr inbounds nuw i8, ptr %23, i32 512
  %39 = icmp ult i32 %19, 128
  br i1 %39, label %40, label %70

40:                                               ; preds = %33
  %41 = getelementptr inbounds nuw i8, ptr %18, i32 32
  %42 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !24
  %43 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %42)
  %44 = shl i32 %43, 3
  %45 = getelementptr inbounds nuw i8, ptr %18, i32 28
  %46 = getelementptr inbounds nuw i8, ptr %18, i32 8
  %47 = load i32, ptr %41, align 8, !tbaa !20
  %48 = load i32, ptr %45, align 4, !tbaa !25
  br label %72

49:                                               ; preds = %25, %65
  %50 = phi i32 [ %19, %25 ], [ %68, %65 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #5
  %51 = lshr i32 %50, 4
  %52 = or disjoint i32 %28, %51
  %53 = icmp slt i32 %52, %31
  %54 = and i32 %50, 15
  %55 = icmp slt i32 %54, %32
  %56 = and i1 %53, %55
  br i1 %56, label %57, label %65

57:                                               ; preds = %49
  %58 = load i64, ptr %18, align 8, !tbaa !26
  %59 = trunc i64 %58 to i32
  %60 = inttoptr i32 %59 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  %61 = mul i32 %32, %52
  %62 = getelementptr inbounds half, ptr %60, i32 %61
  %63 = getelementptr inbounds nuw half, ptr %62, i32 %54
  %64 = load half, ptr %63, align 2, !tbaa !27
  br label %65

65:                                               ; preds = %49, %57
  %66 = phi half [ %64, %57 ], [ 0xH0000, %49 ]
  %67 = getelementptr inbounds nuw half, ptr %23, i32 %50
  store half %66, ptr %67, align 2, !tbaa !27
  %68 = add i32 %50, %21
  %69 = icmp ult i32 %68, 256
  br i1 %69, label %49, label %33, !llvm.loop !29

70:                                               ; preds = %88, %33
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !23
  %71 = getelementptr inbounds nuw i8, ptr %23, i32 768
  br i1 %39, label %93, label %271

72:                                               ; preds = %40, %88
  %73 = phi i32 [ %19, %40 ], [ %91, %88 ]
  %74 = lshr i32 %73, 3
  %75 = icmp slt i32 %74, %47
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  %76 = and i32 %73, 7
  %77 = or disjoint i32 %44, %76
  %78 = icmp slt i32 %77, %48
  %79 = and i1 %75, %78
  br i1 %79, label %80, label %88

80:                                               ; preds = %72
  %81 = load i64, ptr %46, align 8, !tbaa !31
  %82 = trunc i64 %81 to i32
  %83 = inttoptr i32 %82 to ptr
  %84 = mul i32 %48, %74
  %85 = getelementptr inbounds half, ptr %83, i32 %84
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  %86 = getelementptr inbounds half, ptr %85, i32 %77
  %87 = load half, ptr %86, align 2, !tbaa !27
  br label %88

88:                                               ; preds = %72, %80
  %89 = phi half [ %87, %80 ], [ 0xH0000, %72 ]
  %90 = getelementptr inbounds nuw half, ptr %38, i32 %73
  store half %89, ptr %90, align 2, !tbaa !27
  %91 = add i32 %73, %21
  %92 = icmp ult i32 %91, 128
  br i1 %92, label %72, label %70, !llvm.loop !32

93:                                               ; preds = %70, %93
  %94 = phi i32 [ %257, %93 ], [ %19, %70 ]
  %95 = shl nuw nsw i32 %94, 1
  %96 = and i32 %95, 240
  %97 = and i32 %94, 7
  %98 = getelementptr inbounds nuw half, ptr %23, i32 %96
  %99 = load half, ptr %98, align 2, !tbaa !27
  %100 = fpext contract half %99 to float
  %101 = getelementptr inbounds nuw half, ptr %38, i32 %97
  %102 = load half, ptr %101, align 2, !tbaa !27
  %103 = fpext contract half %102 to float
  %104 = fmul contract float %100, %103
  %105 = fadd contract float %104, 0.000000e+00
  %106 = or disjoint i32 %96, 1
  %107 = getelementptr inbounds nuw half, ptr %23, i32 %106
  %108 = load half, ptr %107, align 2, !tbaa !27
  %109 = fpext contract half %108 to float
  %110 = or disjoint i32 %97, 8
  %111 = getelementptr inbounds nuw half, ptr %38, i32 %110
  %112 = load half, ptr %111, align 2, !tbaa !27
  %113 = fpext contract half %112 to float
  %114 = fmul contract float %109, %113
  %115 = fadd contract float %105, %114
  %116 = or disjoint i32 %96, 2
  %117 = getelementptr inbounds nuw half, ptr %23, i32 %116
  %118 = load half, ptr %117, align 2, !tbaa !27
  %119 = fpext contract half %118 to float
  %120 = or disjoint i32 %97, 16
  %121 = getelementptr inbounds nuw half, ptr %38, i32 %120
  %122 = load half, ptr %121, align 2, !tbaa !27
  %123 = fpext contract half %122 to float
  %124 = fmul contract float %119, %123
  %125 = fadd contract float %115, %124
  %126 = or disjoint i32 %96, 3
  %127 = getelementptr inbounds nuw half, ptr %23, i32 %126
  %128 = load half, ptr %127, align 2, !tbaa !27
  %129 = fpext contract half %128 to float
  %130 = or disjoint i32 %97, 24
  %131 = getelementptr inbounds nuw half, ptr %38, i32 %130
  %132 = load half, ptr %131, align 2, !tbaa !27
  %133 = fpext contract half %132 to float
  %134 = fmul contract float %129, %133
  %135 = fadd contract float %125, %134
  %136 = or disjoint i32 %96, 4
  %137 = getelementptr inbounds nuw half, ptr %23, i32 %136
  %138 = load half, ptr %137, align 2, !tbaa !27
  %139 = fpext contract half %138 to float
  %140 = or disjoint i32 %97, 32
  %141 = getelementptr inbounds nuw half, ptr %38, i32 %140
  %142 = load half, ptr %141, align 2, !tbaa !27
  %143 = fpext contract half %142 to float
  %144 = fmul contract float %139, %143
  %145 = fadd contract float %135, %144
  %146 = or disjoint i32 %96, 5
  %147 = getelementptr inbounds nuw half, ptr %23, i32 %146
  %148 = load half, ptr %147, align 2, !tbaa !27
  %149 = fpext contract half %148 to float
  %150 = or disjoint i32 %97, 40
  %151 = getelementptr inbounds nuw half, ptr %38, i32 %150
  %152 = load half, ptr %151, align 2, !tbaa !27
  %153 = fpext contract half %152 to float
  %154 = fmul contract float %149, %153
  %155 = fadd contract float %145, %154
  %156 = or disjoint i32 %96, 6
  %157 = getelementptr inbounds nuw half, ptr %23, i32 %156
  %158 = load half, ptr %157, align 2, !tbaa !27
  %159 = fpext contract half %158 to float
  %160 = or disjoint i32 %97, 48
  %161 = getelementptr inbounds nuw half, ptr %38, i32 %160
  %162 = load half, ptr %161, align 2, !tbaa !27
  %163 = fpext contract half %162 to float
  %164 = fmul contract float %159, %163
  %165 = fadd contract float %155, %164
  %166 = or disjoint i32 %96, 7
  %167 = getelementptr inbounds nuw half, ptr %23, i32 %166
  %168 = load half, ptr %167, align 2, !tbaa !27
  %169 = fpext contract half %168 to float
  %170 = or disjoint i32 %97, 56
  %171 = getelementptr inbounds nuw half, ptr %38, i32 %170
  %172 = load half, ptr %171, align 2, !tbaa !27
  %173 = fpext contract half %172 to float
  %174 = fmul contract float %169, %173
  %175 = fadd contract float %165, %174
  %176 = or disjoint i32 %96, 8
  %177 = getelementptr inbounds nuw half, ptr %23, i32 %176
  %178 = load half, ptr %177, align 2, !tbaa !27
  %179 = fpext contract half %178 to float
  %180 = or disjoint i32 %97, 64
  %181 = getelementptr inbounds nuw half, ptr %38, i32 %180
  %182 = load half, ptr %181, align 2, !tbaa !27
  %183 = fpext contract half %182 to float
  %184 = fmul contract float %179, %183
  %185 = fadd contract float %175, %184
  %186 = or disjoint i32 %96, 9
  %187 = getelementptr inbounds nuw half, ptr %23, i32 %186
  %188 = load half, ptr %187, align 2, !tbaa !27
  %189 = fpext contract half %188 to float
  %190 = or disjoint i32 %97, 72
  %191 = getelementptr inbounds nuw half, ptr %38, i32 %190
  %192 = load half, ptr %191, align 2, !tbaa !27
  %193 = fpext contract half %192 to float
  %194 = fmul contract float %189, %193
  %195 = fadd contract float %185, %194
  %196 = or disjoint i32 %96, 10
  %197 = getelementptr inbounds nuw half, ptr %23, i32 %196
  %198 = load half, ptr %197, align 2, !tbaa !27
  %199 = fpext contract half %198 to float
  %200 = or disjoint i32 %97, 80
  %201 = getelementptr inbounds nuw half, ptr %38, i32 %200
  %202 = load half, ptr %201, align 2, !tbaa !27
  %203 = fpext contract half %202 to float
  %204 = fmul contract float %199, %203
  %205 = fadd contract float %195, %204
  %206 = or disjoint i32 %96, 11
  %207 = getelementptr inbounds nuw half, ptr %23, i32 %206
  %208 = load half, ptr %207, align 2, !tbaa !27
  %209 = fpext contract half %208 to float
  %210 = or disjoint i32 %97, 88
  %211 = getelementptr inbounds nuw half, ptr %38, i32 %210
  %212 = load half, ptr %211, align 2, !tbaa !27
  %213 = fpext contract half %212 to float
  %214 = fmul contract float %209, %213
  %215 = fadd contract float %205, %214
  %216 = or disjoint i32 %96, 12
  %217 = getelementptr inbounds nuw half, ptr %23, i32 %216
  %218 = load half, ptr %217, align 2, !tbaa !27
  %219 = fpext contract half %218 to float
  %220 = or disjoint i32 %97, 96
  %221 = getelementptr inbounds nuw half, ptr %38, i32 %220
  %222 = load half, ptr %221, align 2, !tbaa !27
  %223 = fpext contract half %222 to float
  %224 = fmul contract float %219, %223
  %225 = fadd contract float %215, %224
  %226 = or disjoint i32 %96, 13
  %227 = getelementptr inbounds nuw half, ptr %23, i32 %226
  %228 = load half, ptr %227, align 2, !tbaa !27
  %229 = fpext contract half %228 to float
  %230 = or disjoint i32 %97, 104
  %231 = getelementptr inbounds nuw half, ptr %38, i32 %230
  %232 = load half, ptr %231, align 2, !tbaa !27
  %233 = fpext contract half %232 to float
  %234 = fmul contract float %229, %233
  %235 = fadd contract float %225, %234
  %236 = or i32 %95, 14
  %237 = getelementptr inbounds nuw half, ptr %23, i32 %236
  %238 = load half, ptr %237, align 2, !tbaa !27
  %239 = fpext contract half %238 to float
  %240 = or disjoint i32 %97, 112
  %241 = getelementptr inbounds nuw half, ptr %38, i32 %240
  %242 = load half, ptr %241, align 2, !tbaa !27
  %243 = fpext contract half %242 to float
  %244 = fmul contract float %239, %243
  %245 = fadd contract float %235, %244
  %246 = or i32 %95, 15
  %247 = getelementptr inbounds nuw half, ptr %23, i32 %246
  %248 = load half, ptr %247, align 2, !tbaa !27
  %249 = fpext contract half %248 to float
  %250 = or i32 %94, 120
  %251 = getelementptr inbounds nuw half, ptr %38, i32 %250
  %252 = load half, ptr %251, align 2, !tbaa !27
  %253 = fpext contract half %252 to float
  %254 = fmul contract float %249, %253
  %255 = fadd contract float %245, %254
  %256 = getelementptr inbounds nuw float, ptr %71, i32 %94
  store float %255, ptr %256, align 4, !tbaa !33
  %257 = add i32 %94, %21
  %258 = icmp ult i32 %257, 128
  br i1 %258, label %93, label %259, !llvm.loop !35

259:                                              ; preds = %93
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !23
  %260 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %261 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %260)
  %262 = shl i32 %261, 4
  %263 = getelementptr inbounds nuw i8, ptr %18, i32 24
  %264 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !24
  %265 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %264)
  %266 = shl i32 %265, 3
  %267 = getelementptr inbounds nuw i8, ptr %18, i32 28
  %268 = getelementptr inbounds nuw i8, ptr %18, i32 16
  %269 = load i32, ptr %263, align 8, !tbaa !16
  %270 = load i32, ptr %267, align 4, !tbaa !25
  br label %273

271:                                              ; preds = %70
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #5, !srcloc !23
  br label %272

272:                                              ; preds = %291, %271
  ret void

273:                                              ; preds = %259, %291
  %274 = phi i32 [ %19, %259 ], [ %292, %291 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #5
  %275 = lshr i32 %274, 3
  %276 = or disjoint i32 %262, %275
  %277 = icmp slt i32 %276, %269
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  %278 = and i32 %274, 7
  %279 = or disjoint i32 %266, %278
  %280 = icmp slt i32 %279, %270
  %281 = and i1 %277, %280
  br i1 %281, label %282, label %291

282:                                              ; preds = %273
  %283 = getelementptr inbounds nuw float, ptr %71, i32 %274
  %284 = load float, ptr %283, align 4, !tbaa !33
  %285 = load i64, ptr %268, align 8, !tbaa !36
  %286 = trunc i64 %285 to i32
  %287 = inttoptr i32 %286 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  %288 = mul i32 %270, %276
  %289 = getelementptr inbounds float, ptr %287, i32 %288
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  %290 = getelementptr inbounds float, ptr %289, i32 %279
  store float %284, ptr %290, align 4, !tbaa !33
  br label %291

291:                                              ; preds = %273, %282
  %292 = add i32 %274, %21
  %293 = icmp ult i32 %292, 128
  br i1 %293, label %273, label %272, !llvm.loop !37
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
!12 = !{i64 2147655143}
!13 = !{i64 2147656297}
!14 = !{i64 2148698257}
!15 = !{i64 2147655676}
!16 = !{!17, !19, i64 24}
!17 = !{!"_ZTS10KernelArgs", !18, i64 0, !18, i64 8, !18, i64 16, !19, i64 24, !19, i64 28, !19, i64 32}
!18 = !{!"long long", !10, i64 0}
!19 = !{!"int", !10, i64 0}
!20 = !{!17, !19, i64 32}
!21 = !{i64 2147657539}
!22 = !{i64 2147658160}
!23 = !{i64 43693}
!24 = !{i64 2147655883}
!25 = !{!17, !19, i64 28}
!26 = !{!17, !18, i64 0}
!27 = !{!28, !28, i64 0}
!28 = !{!"_Float16", !10, i64 0}
!29 = distinct !{!29, !30}
!30 = !{!"llvm.loop.mustprogress"}
!31 = !{!17, !18, i64 8}
!32 = distinct !{!32, !30}
!33 = !{!34, !34, i64 0}
!34 = !{!"float", !10, i64 0}
!35 = distinct !{!35, !30}
!36 = !{!17, !18, i64 16}
!37 = distinct !{!37, !30}
