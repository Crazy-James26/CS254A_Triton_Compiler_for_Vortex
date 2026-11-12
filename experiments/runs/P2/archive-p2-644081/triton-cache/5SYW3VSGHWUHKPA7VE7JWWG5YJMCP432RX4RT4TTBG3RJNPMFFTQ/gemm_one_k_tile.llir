; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p2-644081/compile/compile_4fwlaz9d/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p2-644081/compile/compile_4fwlaz9d/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p2-644081/compile/compile_4fwlaz9d/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [94 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @gemm_one_k_tile, ptr @.str.3, ptr @.str.1, i32 19, ptr null }], section "llvm.metadata"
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
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.1, i32 19, ptr null)
  %19 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #5, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %20 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #5, !srcloc !13
  %21 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %20)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #6
  %22 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #5, !srcloc !14
  %23 = inttoptr i32 %22 to ptr
  %24 = icmp ult i32 %19, 256
  br i1 %24, label %25, label %33

25:                                               ; preds = %1
  %26 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #5, !srcloc !15
  %27 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %26)
  %28 = shl i32 %27, 4
  %29 = getelementptr inbounds nuw i8, ptr %18, i32 24
  %30 = getelementptr inbounds nuw i8, ptr %18, i32 32
  %31 = load i32, ptr %29, align 8, !tbaa !16
  %32 = load i32, ptr %30, align 8, !tbaa !20
  br label %49

33:                                               ; preds = %65, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %34 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #5, !srcloc !21
  %35 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %34)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %36 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #5, !srcloc !22
  %37 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %36)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #6, !srcloc !23
  %38 = getelementptr inbounds nuw i8, ptr %23, i32 512
  %39 = icmp ult i32 %19, 128
  br i1 %39, label %40, label %70

40:                                               ; preds = %33
  %41 = getelementptr inbounds nuw i8, ptr %18, i32 32
  %42 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !24
  %43 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %42)
  %44 = shl i32 %43, 3
  %45 = getelementptr inbounds nuw i8, ptr %18, i32 28
  %46 = getelementptr inbounds nuw i8, ptr %18, i32 8
  %47 = load i32, ptr %41, align 8, !tbaa !20
  %48 = load i32, ptr %45, align 4, !tbaa !25
  br label %72

49:                                               ; preds = %25, %65
  %50 = phi i32 [ %19, %25 ], [ %68, %65 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #6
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
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #6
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
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #6, !srcloc !23
  %71 = getelementptr inbounds nuw i8, ptr %23, i32 768
  br i1 %39, label %93, label %255

72:                                               ; preds = %40, %88
  %73 = phi i32 [ %19, %40 ], [ %91, %88 ]
  %74 = lshr i32 %73, 3
  %75 = icmp slt i32 %74, %47
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #6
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
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #6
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
  %94 = phi i32 [ %241, %93 ], [ %19, %70 ]
  %95 = shl nuw nsw i32 %94, 1
  %96 = and i32 %95, 240
  %97 = and i32 %94, 7
  %98 = getelementptr inbounds nuw half, ptr %23, i32 %96
  %99 = load half, ptr %98, align 2, !tbaa !27
  %100 = fpext half %99 to float
  %101 = getelementptr inbounds nuw half, ptr %38, i32 %97
  %102 = load half, ptr %101, align 2, !tbaa !27
  %103 = fpext half %102 to float
  %104 = call float @llvm.fmuladd.f32(float %100, float %103, float 0.000000e+00)
  %105 = or disjoint i32 %96, 1
  %106 = getelementptr inbounds nuw half, ptr %23, i32 %105
  %107 = load half, ptr %106, align 2, !tbaa !27
  %108 = fpext half %107 to float
  %109 = or disjoint i32 %97, 8
  %110 = getelementptr inbounds nuw half, ptr %38, i32 %109
  %111 = load half, ptr %110, align 2, !tbaa !27
  %112 = fpext half %111 to float
  %113 = call float @llvm.fmuladd.f32(float %108, float %112, float %104)
  %114 = or disjoint i32 %96, 2
  %115 = getelementptr inbounds nuw half, ptr %23, i32 %114
  %116 = load half, ptr %115, align 2, !tbaa !27
  %117 = fpext half %116 to float
  %118 = or disjoint i32 %97, 16
  %119 = getelementptr inbounds nuw half, ptr %38, i32 %118
  %120 = load half, ptr %119, align 2, !tbaa !27
  %121 = fpext half %120 to float
  %122 = call float @llvm.fmuladd.f32(float %117, float %121, float %113)
  %123 = or disjoint i32 %96, 3
  %124 = getelementptr inbounds nuw half, ptr %23, i32 %123
  %125 = load half, ptr %124, align 2, !tbaa !27
  %126 = fpext half %125 to float
  %127 = or disjoint i32 %97, 24
  %128 = getelementptr inbounds nuw half, ptr %38, i32 %127
  %129 = load half, ptr %128, align 2, !tbaa !27
  %130 = fpext half %129 to float
  %131 = call float @llvm.fmuladd.f32(float %126, float %130, float %122)
  %132 = or disjoint i32 %96, 4
  %133 = getelementptr inbounds nuw half, ptr %23, i32 %132
  %134 = load half, ptr %133, align 2, !tbaa !27
  %135 = fpext half %134 to float
  %136 = or disjoint i32 %97, 32
  %137 = getelementptr inbounds nuw half, ptr %38, i32 %136
  %138 = load half, ptr %137, align 2, !tbaa !27
  %139 = fpext half %138 to float
  %140 = call float @llvm.fmuladd.f32(float %135, float %139, float %131)
  %141 = or disjoint i32 %96, 5
  %142 = getelementptr inbounds nuw half, ptr %23, i32 %141
  %143 = load half, ptr %142, align 2, !tbaa !27
  %144 = fpext half %143 to float
  %145 = or disjoint i32 %97, 40
  %146 = getelementptr inbounds nuw half, ptr %38, i32 %145
  %147 = load half, ptr %146, align 2, !tbaa !27
  %148 = fpext half %147 to float
  %149 = call float @llvm.fmuladd.f32(float %144, float %148, float %140)
  %150 = or disjoint i32 %96, 6
  %151 = getelementptr inbounds nuw half, ptr %23, i32 %150
  %152 = load half, ptr %151, align 2, !tbaa !27
  %153 = fpext half %152 to float
  %154 = or disjoint i32 %97, 48
  %155 = getelementptr inbounds nuw half, ptr %38, i32 %154
  %156 = load half, ptr %155, align 2, !tbaa !27
  %157 = fpext half %156 to float
  %158 = call float @llvm.fmuladd.f32(float %153, float %157, float %149)
  %159 = or disjoint i32 %96, 7
  %160 = getelementptr inbounds nuw half, ptr %23, i32 %159
  %161 = load half, ptr %160, align 2, !tbaa !27
  %162 = fpext half %161 to float
  %163 = or disjoint i32 %97, 56
  %164 = getelementptr inbounds nuw half, ptr %38, i32 %163
  %165 = load half, ptr %164, align 2, !tbaa !27
  %166 = fpext half %165 to float
  %167 = call float @llvm.fmuladd.f32(float %162, float %166, float %158)
  %168 = or disjoint i32 %96, 8
  %169 = getelementptr inbounds nuw half, ptr %23, i32 %168
  %170 = load half, ptr %169, align 2, !tbaa !27
  %171 = fpext half %170 to float
  %172 = or disjoint i32 %97, 64
  %173 = getelementptr inbounds nuw half, ptr %38, i32 %172
  %174 = load half, ptr %173, align 2, !tbaa !27
  %175 = fpext half %174 to float
  %176 = call float @llvm.fmuladd.f32(float %171, float %175, float %167)
  %177 = or disjoint i32 %96, 9
  %178 = getelementptr inbounds nuw half, ptr %23, i32 %177
  %179 = load half, ptr %178, align 2, !tbaa !27
  %180 = fpext half %179 to float
  %181 = or disjoint i32 %97, 72
  %182 = getelementptr inbounds nuw half, ptr %38, i32 %181
  %183 = load half, ptr %182, align 2, !tbaa !27
  %184 = fpext half %183 to float
  %185 = call float @llvm.fmuladd.f32(float %180, float %184, float %176)
  %186 = or disjoint i32 %96, 10
  %187 = getelementptr inbounds nuw half, ptr %23, i32 %186
  %188 = load half, ptr %187, align 2, !tbaa !27
  %189 = fpext half %188 to float
  %190 = or disjoint i32 %97, 80
  %191 = getelementptr inbounds nuw half, ptr %38, i32 %190
  %192 = load half, ptr %191, align 2, !tbaa !27
  %193 = fpext half %192 to float
  %194 = call float @llvm.fmuladd.f32(float %189, float %193, float %185)
  %195 = or disjoint i32 %96, 11
  %196 = getelementptr inbounds nuw half, ptr %23, i32 %195
  %197 = load half, ptr %196, align 2, !tbaa !27
  %198 = fpext half %197 to float
  %199 = or disjoint i32 %97, 88
  %200 = getelementptr inbounds nuw half, ptr %38, i32 %199
  %201 = load half, ptr %200, align 2, !tbaa !27
  %202 = fpext half %201 to float
  %203 = call float @llvm.fmuladd.f32(float %198, float %202, float %194)
  %204 = or disjoint i32 %96, 12
  %205 = getelementptr inbounds nuw half, ptr %23, i32 %204
  %206 = load half, ptr %205, align 2, !tbaa !27
  %207 = fpext half %206 to float
  %208 = or disjoint i32 %97, 96
  %209 = getelementptr inbounds nuw half, ptr %38, i32 %208
  %210 = load half, ptr %209, align 2, !tbaa !27
  %211 = fpext half %210 to float
  %212 = call float @llvm.fmuladd.f32(float %207, float %211, float %203)
  %213 = or disjoint i32 %96, 13
  %214 = getelementptr inbounds nuw half, ptr %23, i32 %213
  %215 = load half, ptr %214, align 2, !tbaa !27
  %216 = fpext half %215 to float
  %217 = or disjoint i32 %97, 104
  %218 = getelementptr inbounds nuw half, ptr %38, i32 %217
  %219 = load half, ptr %218, align 2, !tbaa !27
  %220 = fpext half %219 to float
  %221 = call float @llvm.fmuladd.f32(float %216, float %220, float %212)
  %222 = or i32 %95, 14
  %223 = getelementptr inbounds nuw half, ptr %23, i32 %222
  %224 = load half, ptr %223, align 2, !tbaa !27
  %225 = fpext half %224 to float
  %226 = or disjoint i32 %97, 112
  %227 = getelementptr inbounds nuw half, ptr %38, i32 %226
  %228 = load half, ptr %227, align 2, !tbaa !27
  %229 = fpext half %228 to float
  %230 = call float @llvm.fmuladd.f32(float %225, float %229, float %221)
  %231 = or i32 %95, 15
  %232 = getelementptr inbounds nuw half, ptr %23, i32 %231
  %233 = load half, ptr %232, align 2, !tbaa !27
  %234 = fpext half %233 to float
  %235 = or i32 %94, 120
  %236 = getelementptr inbounds nuw half, ptr %38, i32 %235
  %237 = load half, ptr %236, align 2, !tbaa !27
  %238 = fpext half %237 to float
  %239 = call float @llvm.fmuladd.f32(float %234, float %238, float %230)
  %240 = getelementptr inbounds nuw float, ptr %71, i32 %94
  store float %239, ptr %240, align 4, !tbaa !33
  %241 = add i32 %94, %21
  %242 = icmp ult i32 %241, 128
  br i1 %242, label %93, label %243, !llvm.loop !35

243:                                              ; preds = %93
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #6, !srcloc !23
  %244 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #5, !srcloc !15
  %245 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %244)
  %246 = shl i32 %245, 4
  %247 = getelementptr inbounds nuw i8, ptr %18, i32 24
  %248 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !24
  %249 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %248)
  %250 = shl i32 %249, 3
  %251 = getelementptr inbounds nuw i8, ptr %18, i32 28
  %252 = getelementptr inbounds nuw i8, ptr %18, i32 16
  %253 = load i32, ptr %247, align 8, !tbaa !16
  %254 = load i32, ptr %251, align 4, !tbaa !25
  br label %257

255:                                              ; preds = %70
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %35, i32 %37) #6, !srcloc !23
  br label %256

256:                                              ; preds = %275, %255
  ret void

257:                                              ; preds = %243, %275
  %258 = phi i32 [ %19, %243 ], [ %276, %275 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #6
  %259 = lshr i32 %258, 3
  %260 = or disjoint i32 %246, %259
  %261 = icmp slt i32 %260, %253
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #6
  %262 = and i32 %258, 7
  %263 = or disjoint i32 %250, %262
  %264 = icmp slt i32 %263, %254
  %265 = and i1 %261, %264
  br i1 %265, label %266, label %275

266:                                              ; preds = %257
  %267 = getelementptr inbounds nuw float, ptr %71, i32 %258
  %268 = load float, ptr %267, align 4, !tbaa !33
  %269 = load i64, ptr %252, align 8, !tbaa !36
  %270 = trunc i64 %269 to i32
  %271 = inttoptr i32 %270 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #6
  %272 = mul i32 %254, %260
  %273 = getelementptr inbounds float, ptr %271, i32 %272
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #6
  %274 = getelementptr inbounds float, ptr %273, i32 %263
  store float %268, ptr %274, align 4, !tbaa !33
  br label %275

275:                                              ; preds = %257, %266
  %276 = add i32 %258, %21
  %277 = icmp ult i32 %276, 128
  br i1 %277, label %257, label %256, !llvm.loop !37
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.var.annotation.p0.p0(ptr, ptr, ptr, i32, ptr) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #3

; Function Attrs: nofree nosync nounwind memory(none)
declare ptr @llvm.riscv.vx.uniform.p0.p0(ptr) #4

; Function Attrs: nofree nosync nounwind memory(none)
declare i32 @llvm.riscv.vx.uniform.i32.i32(i32) #4

attributes #0 = { mustprogress nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv32" "target-features"="+32bit,+a,+f,+m,+relax,+xvortex,+zaamo,+zalrsc,+zicond,+zicsr,+zmmul,-b,-c,-d,-e,-experimental-sdext,-experimental-sdtrig,-experimental-smctr,-experimental-ssctr,-experimental-svukte,-experimental-xqcia,-experimental-xqciac,-experimental-xqcicli,-experimental-xqcicm,-experimental-xqcics,-experimental-xqcicsr,-experimental-xqciint,-experimental-xqcilo,-experimental-xqcilsm,-experimental-xqcisls,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-experimental-zvbc32e,-experimental-zvkgs,-h,-sha,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smdbltrp,-smepmp,-smmpm,-smnpm,-smrnmi,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssdbltrp,-ssnpm,-sspm,-ssqosid,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-supm,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-svvptc,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xmipscmove,-xmipslsp,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zabha,-zacas,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zca,-zcb,-zcd,-zce,-zcf,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zifencei,-zihintntl,-zihintpause,-zihpm,-zimop,-zk,-zkn,-zknd,-zkne,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nofree nosync nounwind memory(none) }
attributes #5 = { nounwind memory(none) }
attributes #6 = { nounwind }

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
!12 = !{i64 2147655125}
!13 = !{i64 2147656279}
!14 = !{i64 2147667725}
!15 = !{i64 2147655658}
!16 = !{!17, !19, i64 24}
!17 = !{!"_ZTS10KernelArgs", !18, i64 0, !18, i64 8, !18, i64 16, !19, i64 24, !19, i64 28, !19, i64 32}
!18 = !{!"long long", !10, i64 0}
!19 = !{!"int", !10, i64 0}
!20 = !{!17, !19, i64 32}
!21 = !{i64 2147657521}
!22 = !{i64 2147658142}
!23 = !{i64 43675}
!24 = !{i64 2147655865}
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
