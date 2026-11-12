; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645399/compile/compile_bjamc0kj/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645399/compile/compile_bjamc0kj/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645399/compile/compile_bjamc0kj/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @attention, ptr @.str.3, ptr @.str.1, i32 20, ptr null }], section "llvm.metadata"
@llvm.used = appending global [1 x ptr] [ptr @attention], section "llvm.metadata"

; Function Attrs: mustprogress nounwind
define dso_local void @attention(ptr noundef %0) #0 {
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
  %27 = alloca i32, align 4
  %28 = alloca i32, align 4
  %29 = alloca i32, align 4
  %30 = alloca i32, align 4
  %31 = alloca i32, align 4
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  %34 = alloca i32, align 4
  %35 = alloca i32, align 4
  %36 = alloca i32, align 4
  %37 = alloca i32, align 4
  %38 = alloca i32, align 4
  %39 = alloca i32, align 4
  %40 = alloca i32, align 4
  %41 = alloca i32, align 4
  %42 = alloca i32, align 4
  %43 = alloca i32, align 4
  %44 = alloca i32, align 4
  %45 = alloca i32, align 4
  %46 = alloca i32, align 4
  %47 = alloca i32, align 4
  %48 = alloca i32, align 4
  %49 = alloca i32, align 4
  %50 = alloca i32, align 4
  %51 = alloca i32, align 4
  %52 = alloca i32, align 4
  %53 = alloca i32, align 4
  %54 = alloca i32, align 4
  %55 = alloca i32, align 4
  %56 = alloca i32, align 4
  %57 = alloca i32, align 4
  %58 = alloca i32, align 4
  %59 = alloca i32, align 4
  %60 = alloca i32, align 4
  %61 = alloca i32, align 4
  %62 = alloca i32, align 4
  %63 = alloca i32, align 4
  %64 = alloca ptr, align 4
  store ptr %0, ptr %64, align 4, !tbaa !7
  %65 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %64, ptr nonnull @.str, ptr nonnull @.str.1, i32 20, ptr null)
  %66 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #6, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %63) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %63, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %67 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #6, !srcloc !13
  %68 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %67)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %63) #7
  %69 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #6, !srcloc !14
  %70 = inttoptr i32 %69 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %42) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %42, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %71 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #6, !srcloc !15
  %72 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %71)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %42) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %73 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #6, !srcloc !16
  %74 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %73)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #7
  %75 = add i32 %74, 256
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %40) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %40, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  %76 = call i32 asm "csrr $0, $1", "=r,i"(i32 3281) #6, !srcloc !17
  %77 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %76)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %40) #7
  %78 = icmp eq i32 %77, 0
  br i1 %78, label %79, label %90

79:                                               ; preds = %1
  %80 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %75, i32 -2147483647) #7, !srcloc !18
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %30) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %30, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  %81 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #6, !srcloc !19
  %82 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %81)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %30) #7
  %83 = shl i32 %82, 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %26) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %26, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %84 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !20
  %85 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %84)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %26) #7
  %86 = mul i32 %85, 17
  %87 = add i32 %86, %83
  %88 = shl i32 %75, 4
  %89 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %88, i32 0, i32 %87, i32 %69) #7, !srcloc !21
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %89) #7, !srcloc !22
  br label %90

90:                                               ; preds = %79, %1
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %75, i32 %72) #7, !srcloc !23
  %91 = getelementptr inbounds nuw i8, ptr %70, i32 2048
  %92 = icmp ult i32 %66, 512
  br i1 %92, label %96, label %93

93:                                               ; preds = %96, %90
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %94 = getelementptr inbounds nuw i8, ptr %70, i32 4096
  %95 = icmp ult i32 %66, 16
  br i1 %95, label %103, label %101

96:                                               ; preds = %90, %96
  %97 = phi i32 [ %99, %96 ], [ %66, %90 ]
  %98 = getelementptr inbounds nuw float, ptr %91, i32 %97
  store float 0.000000e+00, ptr %98, align 4, !tbaa !24
  %99 = add i32 %97, %68
  %100 = icmp ult i32 %99, 512
  br i1 %100, label %96, label %93, !llvm.loop !26

101:                                              ; preds = %103, %93
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %44) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %44, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %44) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %102 = getelementptr inbounds nuw i8, ptr %70, i32 4160
  br i1 %95, label %157, label %108

103:                                              ; preds = %93, %103
  %104 = phi i32 [ %106, %103 ], [ %66, %93 ]
  %105 = getelementptr inbounds nuw float, ptr %94, i32 %104
  store float 0xFFF0000000000000, ptr %105, align 4, !tbaa !24
  %106 = add i32 %104, %68
  %107 = icmp ult i32 %106, 16
  br i1 %107, label %103, label %101, !llvm.loop !28

108:                                              ; preds = %157, %101
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %45) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %45, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %45) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %109 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #6, !srcloc !19
  %110 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %109)
  %111 = shl i32 %110, 4
  %112 = add i32 %111, 16
  %113 = icmp slt i32 %112, 17
  %114 = getelementptr inbounds nuw i8, ptr %70, i32 4224
  %115 = getelementptr inbounds nuw i8, ptr %65, i32 8
  %116 = getelementptr inbounds nuw i8, ptr %70, i32 5248
  %117 = getelementptr inbounds nuw i8, ptr %70, i32 5760
  %118 = icmp ult i32 %66, 64
  %119 = shl i32 %66, 6
  %120 = and i32 %119, -256
  %121 = ptrtoint ptr %117 to i32
  %122 = shl i32 %66, 3
  %123 = and i32 %122, -32
  %124 = getelementptr inbounds nuw float, ptr %116, i32 %123
  %125 = getelementptr inbounds nuw i8, ptr %70, i32 5888
  %126 = getelementptr inbounds nuw i8, ptr %70, i32 5952
  %127 = getelementptr inbounds nuw i8, ptr %70, i32 6016
  %128 = shl i32 %75, 4
  %129 = or disjoint i32 %128, 1
  %130 = ptrtoint ptr %127 to i32
  %131 = getelementptr inbounds nuw i8, ptr %70, i32 6528
  %132 = icmp ult i32 %66, 128
  %133 = getelementptr inbounds nuw i8, ptr %70, i32 6784
  %134 = getelementptr inbounds nuw i8, ptr %70, i32 8832
  %135 = and i32 %66, -4
  %136 = getelementptr inbounds nuw half, ptr %131, i32 %123
  %137 = ptrtoint ptr %134 to i32
  %138 = shl i32 %66, 5
  %139 = and i32 %138, -128
  %140 = getelementptr inbounds nuw i8, ptr %70, i32 8960
  %141 = getelementptr inbounds nuw i8, ptr %70, i32 11008
  %142 = getelementptr inbounds nuw i8, ptr %70, i32 11072
  %143 = getelementptr inbounds nuw i8, ptr %70, i32 5252
  %144 = getelementptr inbounds nuw i8, ptr %70, i32 5256
  %145 = getelementptr inbounds nuw i8, ptr %70, i32 5260
  %146 = getelementptr inbounds nuw i8, ptr %70, i32 5264
  %147 = getelementptr inbounds nuw i8, ptr %70, i32 5268
  %148 = getelementptr inbounds nuw i8, ptr %70, i32 5272
  %149 = getelementptr inbounds nuw i8, ptr %70, i32 5276
  %150 = getelementptr inbounds nuw i8, ptr %70, i32 5252
  %151 = getelementptr inbounds nuw i8, ptr %70, i32 5256
  %152 = getelementptr inbounds nuw i8, ptr %70, i32 5260
  %153 = getelementptr inbounds nuw i8, ptr %70, i32 5264
  %154 = getelementptr inbounds nuw i8, ptr %70, i32 5268
  %155 = getelementptr inbounds nuw i8, ptr %70, i32 5272
  %156 = getelementptr inbounds nuw i8, ptr %70, i32 5276
  br label %162

157:                                              ; preds = %101, %157
  %158 = phi i32 [ %160, %157 ], [ %66, %101 ]
  %159 = getelementptr inbounds nuw float, ptr %102, i32 %158
  store float 0.000000e+00, ptr %159, align 4, !tbaa !24
  %160 = add i32 %158, %68
  %161 = icmp ult i32 %160, 16
  br i1 %161, label %157, label %108, !llvm.loop !29

162:                                              ; preds = %723, %108
  %163 = phi i32 [ 0, %108 ], [ %724, %723 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %31) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %31, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %31) #7
  br i1 %113, label %164, label %165

164:                                              ; preds = %162
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %32) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %32, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %32) #7
  br label %165

165:                                              ; preds = %162, %164
  %166 = phi i32 [ %112, %164 ], [ 17, %162 ]
  %167 = icmp slt i32 %163, %166
  br i1 %167, label %174, label %168

168:                                              ; preds = %165
  br i1 %92, label %169, label %732

169:                                              ; preds = %168
  %170 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #6, !srcloc !30
  %171 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %170)
  %172 = shl i32 %171, 5
  %173 = getelementptr inbounds nuw i8, ptr %65, i32 24
  br label %733

174:                                              ; preds = %165
  br i1 %92, label %176, label %175

175:                                              ; preds = %194, %174
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %46) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %46, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %46) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br label %199

176:                                              ; preds = %174, %194
  %177 = phi i32 [ %197, %194 ], [ %66, %174 ]
  %178 = and i32 %177, 7
  %179 = or disjoint i32 %178, %163
  %180 = icmp samesign ult i32 %179, 17
  br i1 %180, label %181, label %194

181:                                              ; preds = %176
  %182 = lshr i32 %177, 3
  %183 = load i64, ptr %115, align 8, !tbaa !31
  %184 = trunc i64 %183 to i32
  %185 = inttoptr i32 %184 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %27) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %27, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %186 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !20
  %187 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %186)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %27) #7
  %188 = mul i32 %187, 17
  %189 = add i32 %188, %179
  %190 = shl i32 %189, 7
  %191 = getelementptr inbounds i8, ptr %185, i32 %190
  %192 = getelementptr inbounds nuw half, ptr %191, i32 %182
  %193 = load half, ptr %192, align 2, !tbaa !34
  br label %194

194:                                              ; preds = %176, %181
  %195 = phi half [ %193, %181 ], [ 0xH0000, %176 ]
  %196 = getelementptr inbounds nuw half, ptr %114, i32 %177
  store half %195, ptr %196, align 2, !tbaa !34
  %197 = add i32 %177, %68
  %198 = icmp ult i32 %197, 512
  br i1 %198, label %176, label %175, !llvm.loop !36

199:                                              ; preds = %175, %237
  %200 = phi float [ 0.000000e+00, %175 ], [ %269, %237 ]
  %201 = phi float [ 0.000000e+00, %175 ], [ %268, %237 ]
  %202 = phi float [ 0.000000e+00, %175 ], [ %267, %237 ]
  %203 = phi float [ 0.000000e+00, %175 ], [ %266, %237 ]
  %204 = phi float [ 0.000000e+00, %175 ], [ %265, %237 ]
  %205 = phi float [ 0.000000e+00, %175 ], [ %264, %237 ]
  %206 = phi float [ 0.000000e+00, %175 ], [ %263, %237 ]
  %207 = phi i32 [ 0, %175 ], [ %270, %237 ]
  %208 = phi float [ 0.000000e+00, %175 ], [ %262, %237 ]
  br i1 %118, label %272, label %237

209:                                              ; preds = %237
  %210 = and i32 %240, 1
  %211 = shl i32 %241, 3
  %212 = getelementptr inbounds nuw float, ptr %124, i32 %211
  %213 = getelementptr inbounds nuw float, ptr %212, i32 %210
  store float %262, ptr %213, align 4, !tbaa !24
  %214 = getelementptr inbounds nuw i8, ptr %213, i32 64
  store float %263, ptr %214, align 4, !tbaa !24
  %215 = getelementptr inbounds nuw i8, ptr %213, i32 8
  store float %264, ptr %215, align 4, !tbaa !24
  %216 = getelementptr inbounds nuw i8, ptr %213, i32 72
  store float %265, ptr %216, align 4, !tbaa !24
  %217 = getelementptr inbounds nuw i8, ptr %213, i32 16
  store float %266, ptr %217, align 4, !tbaa !24
  %218 = getelementptr inbounds nuw i8, ptr %213, i32 80
  store float %267, ptr %218, align 4, !tbaa !24
  %219 = getelementptr inbounds nuw i8, ptr %213, i32 24
  store float %268, ptr %219, align 4, !tbaa !24
  %220 = getelementptr inbounds nuw i8, ptr %213, i32 88
  store float %269, ptr %220, align 4, !tbaa !24
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %49) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %49, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %49) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br i1 %95, label %221, label %394

221:                                              ; preds = %209
  %222 = icmp samesign ult i32 %163, 17
  %223 = or disjoint i32 %163, 1
  %224 = icmp samesign ult i32 %223, 17
  %225 = or disjoint i32 %163, 2
  %226 = icmp samesign ult i32 %225, 17
  %227 = or disjoint i32 %163, 3
  %228 = icmp samesign ult i32 %227, 17
  %229 = or disjoint i32 %163, 4
  %230 = icmp samesign ult i32 %229, 17
  %231 = or disjoint i32 %163, 5
  %232 = icmp samesign ult i32 %231, 17
  %233 = or disjoint i32 %163, 6
  %234 = icmp samesign ult i32 %233, 17
  %235 = or disjoint i32 %163, 7
  %236 = icmp samesign ult i32 %235, 17
  br label %309

237:                                              ; preds = %272, %199
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %238 = or disjoint i32 %207, %120
  %239 = getelementptr inbounds nuw half, ptr %70, i32 %238
  %240 = call i32 asm "csrr $0, $1", "=r,i"(i32 3264) #6
  %241 = lshr i32 %240, 1
  %242 = shl i32 %240, 1
  %243 = and i32 %242, 2
  %244 = shl i32 %241, 6
  %245 = getelementptr i16, ptr %239, i32 %243
  %246 = getelementptr i16, ptr %245, i32 %244
  %247 = load float, ptr %246, align 4, !tbaa !24
  %248 = or disjoint i32 %243, %244
  %249 = or disjoint i32 %248, 4
  %250 = getelementptr inbounds nuw i16, ptr %239, i32 %249
  %251 = load float, ptr %250, align 4, !tbaa !24
  %252 = add i32 %244, 128
  %253 = or disjoint i32 %252, %243
  %254 = getelementptr inbounds nuw i16, ptr %239, i32 %253
  %255 = load float, ptr %254, align 4, !tbaa !24
  %256 = or disjoint i32 %253, 4
  %257 = getelementptr inbounds nuw i16, ptr %239, i32 %256
  %258 = load float, ptr %257, align 4, !tbaa !24
  %259 = call i32 asm "csrr $0, $1", "=r,i"(i32 4035) #6
  %260 = sub i32 %121, %259
  %261 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %247, float %251, float %255, float %258, i32 %260, float %208, float %206, float %205, float %204, float %203, float %202, float %201, float %200) #7, !srcloc !37
  %262 = extractvalue { float, float, float, float, float, float, float, float } %261, 0
  %263 = extractvalue { float, float, float, float, float, float, float, float } %261, 1
  %264 = extractvalue { float, float, float, float, float, float, float, float } %261, 2
  %265 = extractvalue { float, float, float, float, float, float, float, float } %261, 3
  %266 = extractvalue { float, float, float, float, float, float, float, float } %261, 4
  %267 = extractvalue { float, float, float, float, float, float, float, float } %261, 5
  %268 = extractvalue { float, float, float, float, float, float, float, float } %261, 6
  %269 = extractvalue { float, float, float, float, float, float, float, float } %261, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %48) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %48, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %48) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %270 = add nuw nsw i32 %207, 8
  %271 = icmp samesign ult i32 %207, 56
  br i1 %271, label %199, label %209, !llvm.loop !38

272:                                              ; preds = %199, %272
  %273 = phi i32 [ %291, %272 ], [ %66, %199 ]
  %274 = lshr i32 %273, 3
  %275 = or disjoint i32 %274, %207
  %276 = shl nuw nsw i32 %275, 3
  %277 = and i32 %273, 7
  %278 = or disjoint i32 %276, %277
  %279 = getelementptr inbounds nuw half, ptr %114, i32 %278
  %280 = load i16, ptr %279, align 2, !tbaa !39
  %281 = and i32 %274, 4
  %282 = and i32 %274, 3
  %283 = lshr i32 %277, 1
  %284 = or disjoint i32 %281, %283
  %285 = shl nuw nsw i32 %284, 3
  %286 = shl nuw nsw i32 %273, 2
  %287 = and i32 %286, 4
  %288 = or disjoint i32 %285, %287
  %289 = or disjoint i32 %288, %282
  %290 = getelementptr inbounds nuw i16, ptr %117, i32 %289
  store i16 %280, ptr %290, align 2, !tbaa !39
  %291 = add i32 %273, %68
  %292 = icmp ult i32 %291, 64
  br i1 %292, label %272, label %237, !llvm.loop !41

293:                                              ; preds = %388
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %50) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %50, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %50) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %294 = icmp samesign ult i32 %163, 17
  %295 = or disjoint i32 %163, 1
  %296 = icmp samesign ult i32 %295, 17
  %297 = or disjoint i32 %163, 2
  %298 = icmp samesign ult i32 %297, 17
  %299 = or disjoint i32 %163, 3
  %300 = icmp samesign ult i32 %299, 17
  %301 = or disjoint i32 %163, 4
  %302 = icmp samesign ult i32 %301, 17
  %303 = or disjoint i32 %163, 5
  %304 = icmp samesign ult i32 %303, 17
  %305 = or disjoint i32 %163, 6
  %306 = icmp samesign ult i32 %305, 17
  %307 = or disjoint i32 %163, 7
  %308 = icmp samesign ult i32 %307, 17
  br label %396

309:                                              ; preds = %221, %388
  %310 = phi i32 [ %66, %221 ], [ %392, %388 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %33) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %33, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %33) #7
  %311 = or disjoint i32 %310, %111
  %312 = icmp sle i32 %163, %311
  %313 = and i1 %222, %312
  br i1 %313, label %314, label %319

314:                                              ; preds = %309
  %315 = shl nuw nsw i32 %310, 5
  %316 = getelementptr inbounds nuw i8, ptr %116, i32 %315
  %317 = load float, ptr %316, align 4, !tbaa !24
  %318 = fmul contract float %317, 1.250000e-01
  br label %319

319:                                              ; preds = %309, %314
  %320 = phi contract float [ %318, %314 ], [ 0xFFF0000000000000, %309 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  %321 = icmp slt i32 %163, %311
  %322 = and i1 %321, %224
  br i1 %322, label %323, label %328

323:                                              ; preds = %319
  %324 = shl nuw nsw i32 %310, 5
  %325 = getelementptr inbounds nuw i8, ptr %143, i32 %324
  %326 = load float, ptr %325, align 4, !tbaa !24
  %327 = fmul contract float %326, 1.250000e-01
  br label %328

328:                                              ; preds = %319, %323
  %329 = phi contract float [ %327, %323 ], [ 0xFFF0000000000000, %319 ]
  %330 = call contract float @llvm.maxnum.f32(float %320, float %329)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  %331 = icmp sle i32 %225, %311
  %332 = and i1 %331, %226
  br i1 %332, label %333, label %338

333:                                              ; preds = %328
  %334 = shl nuw nsw i32 %310, 5
  %335 = getelementptr inbounds nuw i8, ptr %144, i32 %334
  %336 = load float, ptr %335, align 4, !tbaa !24
  %337 = fmul contract float %336, 1.250000e-01
  br label %338

338:                                              ; preds = %333, %328
  %339 = phi contract float [ %337, %333 ], [ 0xFFF0000000000000, %328 ]
  %340 = call contract float @llvm.maxnum.f32(float %330, float %339)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  %341 = icmp sle i32 %227, %311
  %342 = and i1 %341, %228
  br i1 %342, label %343, label %348

343:                                              ; preds = %338
  %344 = shl nuw nsw i32 %310, 5
  %345 = getelementptr inbounds nuw i8, ptr %145, i32 %344
  %346 = load float, ptr %345, align 4, !tbaa !24
  %347 = fmul contract float %346, 1.250000e-01
  br label %348

348:                                              ; preds = %343, %338
  %349 = phi contract float [ %347, %343 ], [ 0xFFF0000000000000, %338 ]
  %350 = call contract float @llvm.maxnum.f32(float %340, float %349)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  %351 = icmp sle i32 %229, %311
  %352 = and i1 %351, %230
  br i1 %352, label %353, label %358

353:                                              ; preds = %348
  %354 = shl nuw nsw i32 %310, 5
  %355 = getelementptr inbounds nuw i8, ptr %146, i32 %354
  %356 = load float, ptr %355, align 4, !tbaa !24
  %357 = fmul contract float %356, 1.250000e-01
  br label %358

358:                                              ; preds = %353, %348
  %359 = phi contract float [ %357, %353 ], [ 0xFFF0000000000000, %348 ]
  %360 = call contract float @llvm.maxnum.f32(float %350, float %359)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  %361 = icmp sle i32 %231, %311
  %362 = and i1 %361, %232
  br i1 %362, label %363, label %368

363:                                              ; preds = %358
  %364 = shl nuw nsw i32 %310, 5
  %365 = getelementptr inbounds nuw i8, ptr %147, i32 %364
  %366 = load float, ptr %365, align 4, !tbaa !24
  %367 = fmul contract float %366, 1.250000e-01
  br label %368

368:                                              ; preds = %363, %358
  %369 = phi contract float [ %367, %363 ], [ 0xFFF0000000000000, %358 ]
  %370 = call contract float @llvm.maxnum.f32(float %360, float %369)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  %371 = icmp sle i32 %233, %311
  %372 = and i1 %371, %234
  br i1 %372, label %373, label %378

373:                                              ; preds = %368
  %374 = shl nuw nsw i32 %310, 5
  %375 = getelementptr inbounds nuw i8, ptr %148, i32 %374
  %376 = load float, ptr %375, align 4, !tbaa !24
  %377 = fmul contract float %376, 1.250000e-01
  br label %378

378:                                              ; preds = %373, %368
  %379 = phi contract float [ %377, %373 ], [ 0xFFF0000000000000, %368 ]
  %380 = call contract float @llvm.maxnum.f32(float %370, float %379)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  %381 = icmp sle i32 %235, %311
  %382 = and i1 %381, %236
  br i1 %382, label %383, label %388

383:                                              ; preds = %378
  %384 = shl nuw nsw i32 %310, 5
  %385 = getelementptr inbounds nuw i8, ptr %149, i32 %384
  %386 = load float, ptr %385, align 4, !tbaa !24
  %387 = fmul contract float %386, 1.250000e-01
  br label %388

388:                                              ; preds = %383, %378
  %389 = phi contract float [ %387, %383 ], [ 0xFFF0000000000000, %378 ]
  %390 = call contract float @llvm.maxnum.f32(float %380, float %389)
  %391 = getelementptr inbounds nuw float, ptr %125, i32 %310
  store float %390, ptr %391, align 4, !tbaa !24
  %392 = add i32 %310, %68
  %393 = icmp ult i32 %392, 16
  br i1 %393, label %309, label %293, !llvm.loop !42

394:                                              ; preds = %209
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %50) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %50, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %50) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br label %395

395:                                              ; preds = %494, %394
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %51) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %51, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %51) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %52) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %52, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %52) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %41) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %41, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %41) #7
  br i1 %78, label %502, label %512

396:                                              ; preds = %293, %494
  %397 = phi i32 [ %66, %293 ], [ %500, %494 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %35) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %35, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %35) #7
  %398 = or disjoint i32 %397, %111
  %399 = icmp sle i32 %163, %398
  %400 = and i1 %294, %399
  br i1 %400, label %401, label %406

401:                                              ; preds = %396
  %402 = shl nuw nsw i32 %397, 5
  %403 = getelementptr inbounds nuw i8, ptr %116, i32 %402
  %404 = load float, ptr %403, align 4, !tbaa !24
  %405 = fmul contract float %404, 1.250000e-01
  br label %406

406:                                              ; preds = %396, %401
  %407 = phi contract float [ %405, %401 ], [ 0xFFF0000000000000, %396 ]
  %408 = getelementptr inbounds nuw float, ptr %94, i32 %397
  %409 = load float, ptr %408, align 4, !tbaa !24
  %410 = getelementptr inbounds nuw float, ptr %125, i32 %397
  %411 = load float, ptr %410, align 4, !tbaa !24
  %412 = call contract float @llvm.maxnum.f32(float %409, float %411)
  %413 = fsub contract float %407, %412
  %414 = call contract float @expf(float noundef %413) #7, !tbaa !43
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  %415 = icmp slt i32 %163, %398
  %416 = and i1 %415, %296
  br i1 %416, label %417, label %422

417:                                              ; preds = %406
  %418 = shl nuw nsw i32 %397, 5
  %419 = getelementptr inbounds nuw i8, ptr %150, i32 %418
  %420 = load float, ptr %419, align 4, !tbaa !24
  %421 = fmul contract float %420, 1.250000e-01
  br label %422

422:                                              ; preds = %406, %417
  %423 = phi contract float [ %421, %417 ], [ 0xFFF0000000000000, %406 ]
  %424 = fsub contract float %423, %412
  %425 = call contract float @expf(float noundef %424) #7, !tbaa !43
  %426 = fadd contract float %414, %425
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  %427 = icmp sle i32 %297, %398
  %428 = and i1 %427, %298
  br i1 %428, label %429, label %434

429:                                              ; preds = %422
  %430 = shl nuw nsw i32 %397, 5
  %431 = getelementptr inbounds nuw i8, ptr %151, i32 %430
  %432 = load float, ptr %431, align 4, !tbaa !24
  %433 = fmul contract float %432, 1.250000e-01
  br label %434

434:                                              ; preds = %429, %422
  %435 = phi contract float [ %433, %429 ], [ 0xFFF0000000000000, %422 ]
  %436 = fsub contract float %435, %412
  %437 = call contract float @expf(float noundef %436) #7, !tbaa !43
  %438 = fadd contract float %426, %437
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  %439 = icmp sle i32 %299, %398
  %440 = and i1 %439, %300
  br i1 %440, label %441, label %446

441:                                              ; preds = %434
  %442 = shl nuw nsw i32 %397, 5
  %443 = getelementptr inbounds nuw i8, ptr %152, i32 %442
  %444 = load float, ptr %443, align 4, !tbaa !24
  %445 = fmul contract float %444, 1.250000e-01
  br label %446

446:                                              ; preds = %441, %434
  %447 = phi contract float [ %445, %441 ], [ 0xFFF0000000000000, %434 ]
  %448 = fsub contract float %447, %412
  %449 = call contract float @expf(float noundef %448) #7, !tbaa !43
  %450 = fadd contract float %438, %449
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  %451 = icmp sle i32 %301, %398
  %452 = and i1 %451, %302
  br i1 %452, label %453, label %458

453:                                              ; preds = %446
  %454 = shl nuw nsw i32 %397, 5
  %455 = getelementptr inbounds nuw i8, ptr %153, i32 %454
  %456 = load float, ptr %455, align 4, !tbaa !24
  %457 = fmul contract float %456, 1.250000e-01
  br label %458

458:                                              ; preds = %453, %446
  %459 = phi contract float [ %457, %453 ], [ 0xFFF0000000000000, %446 ]
  %460 = fsub contract float %459, %412
  %461 = call contract float @expf(float noundef %460) #7, !tbaa !43
  %462 = fadd contract float %450, %461
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  %463 = icmp sle i32 %303, %398
  %464 = and i1 %463, %304
  br i1 %464, label %465, label %470

465:                                              ; preds = %458
  %466 = shl nuw nsw i32 %397, 5
  %467 = getelementptr inbounds nuw i8, ptr %154, i32 %466
  %468 = load float, ptr %467, align 4, !tbaa !24
  %469 = fmul contract float %468, 1.250000e-01
  br label %470

470:                                              ; preds = %465, %458
  %471 = phi contract float [ %469, %465 ], [ 0xFFF0000000000000, %458 ]
  %472 = fsub contract float %471, %412
  %473 = call contract float @expf(float noundef %472) #7, !tbaa !43
  %474 = fadd contract float %462, %473
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  %475 = icmp sle i32 %305, %398
  %476 = and i1 %475, %306
  br i1 %476, label %477, label %482

477:                                              ; preds = %470
  %478 = shl nuw nsw i32 %397, 5
  %479 = getelementptr inbounds nuw i8, ptr %155, i32 %478
  %480 = load float, ptr %479, align 4, !tbaa !24
  %481 = fmul contract float %480, 1.250000e-01
  br label %482

482:                                              ; preds = %477, %470
  %483 = phi contract float [ %481, %477 ], [ 0xFFF0000000000000, %470 ]
  %484 = fsub contract float %483, %412
  %485 = call contract float @expf(float noundef %484) #7, !tbaa !43
  %486 = fadd contract float %474, %485
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  %487 = icmp sle i32 %307, %398
  %488 = and i1 %487, %308
  br i1 %488, label %489, label %494

489:                                              ; preds = %482
  %490 = shl nuw nsw i32 %397, 5
  %491 = getelementptr inbounds nuw i8, ptr %156, i32 %490
  %492 = load float, ptr %491, align 4, !tbaa !24
  %493 = fmul contract float %492, 1.250000e-01
  br label %494

494:                                              ; preds = %489, %482
  %495 = phi contract float [ %493, %489 ], [ 0xFFF0000000000000, %482 ]
  %496 = fsub contract float %495, %412
  %497 = call contract float @expf(float noundef %496) #7, !tbaa !43
  %498 = fadd contract float %486, %497
  %499 = getelementptr inbounds nuw float, ptr %126, i32 %397
  store float %498, ptr %499, align 4, !tbaa !24
  %500 = add i32 %397, %68
  %501 = icmp ult i32 %500, 16
  br i1 %501, label %396, label %395, !llvm.loop !45

502:                                              ; preds = %395
  %503 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %75, i32 -2147483647) #7, !srcloc !18
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  %504 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #6, !srcloc !30
  %505 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %504)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #7
  %506 = shl i32 %505, 5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %28) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %28, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %507 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !20
  %508 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %507)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %28) #7
  %509 = mul i32 %508, 17
  %510 = add i32 %509, %163
  %511 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %129, i32 %506, i32 %510, i32 %130) #7, !srcloc !21
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %511) #7, !srcloc !22
  br label %512

512:                                              ; preds = %502, %395
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %75, i32 %72) #7, !srcloc !23
  br i1 %132, label %550, label %513

513:                                              ; preds = %563, %512
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %53) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %53, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %53) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %514 = add i32 %241, %135
  %515 = or disjoint i32 %211, 4
  %516 = getelementptr i16, ptr %136, i32 %243
  %517 = getelementptr i16, ptr %516, i32 %211
  %518 = or disjoint i32 %243, %515
  %519 = getelementptr inbounds nuw i16, ptr %136, i32 %518
  %520 = add i32 %211, 16
  %521 = or disjoint i32 %520, %243
  %522 = getelementptr inbounds nuw i16, ptr %136, i32 %521
  %523 = or disjoint i32 %521, 4
  %524 = getelementptr inbounds nuw i16, ptr %136, i32 %523
  %525 = shl i32 %241, 7
  %526 = getelementptr i8, ptr %133, i32 %525
  %527 = getelementptr float, ptr %526, i32 %210
  %528 = shl i32 %514, 5
  %529 = getelementptr float, ptr %91, i32 %528
  %530 = getelementptr inbounds nuw float, ptr %94, i32 %514
  %531 = getelementptr inbounds nuw float, ptr %125, i32 %514
  %532 = add i32 %514, 2
  %533 = shl i32 %532, 5
  %534 = getelementptr float, ptr %91, i32 %533
  %535 = getelementptr inbounds nuw float, ptr %94, i32 %532
  %536 = getelementptr inbounds nuw float, ptr %125, i32 %532
  %537 = or disjoint i32 %528, 2
  %538 = getelementptr float, ptr %91, i32 %537
  %539 = or disjoint i32 %533, 2
  %540 = getelementptr float, ptr %91, i32 %539
  %541 = or disjoint i32 %528, 4
  %542 = getelementptr float, ptr %91, i32 %541
  %543 = or disjoint i32 %533, 4
  %544 = getelementptr float, ptr %91, i32 %543
  %545 = or disjoint i32 %528, 6
  %546 = getelementptr float, ptr %91, i32 %545
  %547 = or disjoint i32 %533, 6
  %548 = getelementptr float, ptr %91, i32 %547
  %549 = sub i32 %137, %259
  br label %577

550:                                              ; preds = %512, %563
  %551 = phi i32 [ %574, %563 ], [ %66, %512 ]
  %552 = and i32 %551, 7
  %553 = or disjoint i32 %552, %163
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %37) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %37, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %37) #7
  %554 = lshr i32 %551, 3
  %555 = or disjoint i32 %554, %111
  %556 = icmp sle i32 %553, %555
  %557 = icmp samesign ult i32 %553, 17
  %558 = and i1 %556, %557
  br i1 %558, label %559, label %563

559:                                              ; preds = %550
  %560 = getelementptr inbounds nuw float, ptr %116, i32 %551
  %561 = load float, ptr %560, align 4, !tbaa !24
  %562 = fmul contract float %561, 1.250000e-01
  br label %563

563:                                              ; preds = %550, %559
  %564 = phi contract float [ %562, %559 ], [ 0xFFF0000000000000, %550 ]
  %565 = getelementptr inbounds nuw float, ptr %94, i32 %554
  %566 = load float, ptr %565, align 4, !tbaa !24
  %567 = getelementptr inbounds nuw float, ptr %125, i32 %554
  %568 = load float, ptr %567, align 4, !tbaa !24
  %569 = call contract float @llvm.maxnum.f32(float %566, float %568)
  %570 = fsub contract float %564, %569
  %571 = call contract float @expf(float noundef %570) #7, !tbaa !43
  %572 = fptrunc contract float %571 to half
  %573 = getelementptr inbounds nuw half, ptr %131, i32 %551
  store half %572, ptr %573, align 2, !tbaa !34
  %574 = add i32 %551, %68
  %575 = icmp ult i32 %574, 128
  br i1 %575, label %550, label %513, !llvm.loop !46

576:                                              ; preds = %622
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %56) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %56, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %56) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br i1 %92, label %668, label %667

577:                                              ; preds = %513, %622
  %578 = phi i32 [ 0, %513 ], [ %645, %622 ]
  %579 = or disjoint i32 %210, %578
  %580 = getelementptr float, ptr %529, i32 %579
  %581 = load float, ptr %580, align 4, !tbaa !24
  %582 = load float, ptr %530, align 4, !tbaa !24
  %583 = load float, ptr %531, align 4, !tbaa !24
  %584 = call contract float @llvm.maxnum.f32(float %582, float %583)
  %585 = fsub contract float %582, %584
  %586 = call contract float @expf(float noundef %585) #7, !tbaa !43
  %587 = fmul contract float %581, %586
  %588 = getelementptr float, ptr %534, i32 %579
  %589 = load float, ptr %588, align 4, !tbaa !24
  %590 = load float, ptr %535, align 4, !tbaa !24
  %591 = load float, ptr %536, align 4, !tbaa !24
  %592 = call contract float @llvm.maxnum.f32(float %590, float %591)
  %593 = fsub contract float %590, %592
  %594 = call contract float @expf(float noundef %593) #7, !tbaa !43
  %595 = fmul contract float %589, %594
  %596 = getelementptr float, ptr %538, i32 %579
  %597 = load float, ptr %596, align 4, !tbaa !24
  %598 = call contract float @expf(float noundef %585) #7, !tbaa !43
  %599 = fmul contract float %597, %598
  %600 = getelementptr float, ptr %540, i32 %579
  %601 = load float, ptr %600, align 4, !tbaa !24
  %602 = call contract float @expf(float noundef %593) #7, !tbaa !43
  %603 = fmul contract float %601, %602
  %604 = getelementptr float, ptr %542, i32 %579
  %605 = load float, ptr %604, align 4, !tbaa !24
  %606 = call contract float @expf(float noundef %585) #7, !tbaa !43
  %607 = fmul contract float %605, %606
  %608 = getelementptr float, ptr %544, i32 %579
  %609 = load float, ptr %608, align 4, !tbaa !24
  %610 = call contract float @expf(float noundef %593) #7, !tbaa !43
  %611 = fmul contract float %609, %610
  %612 = getelementptr float, ptr %546, i32 %579
  %613 = load float, ptr %612, align 4, !tbaa !24
  %614 = call contract float @expf(float noundef %585) #7, !tbaa !43
  %615 = fmul contract float %613, %614
  %616 = getelementptr float, ptr %548, i32 %579
  %617 = load float, ptr %616, align 4, !tbaa !24
  %618 = call contract float @expf(float noundef %593) #7, !tbaa !43
  %619 = fmul contract float %617, %618
  br i1 %118, label %620, label %622

620:                                              ; preds = %577
  %621 = getelementptr inbounds nuw half, ptr %127, i32 %578
  br label %647

622:                                              ; preds = %647, %577
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %54) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %54, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %54) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %623 = load float, ptr %517, align 4, !tbaa !24
  %624 = load float, ptr %519, align 4, !tbaa !24
  %625 = load float, ptr %522, align 4, !tbaa !24
  %626 = load float, ptr %524, align 4, !tbaa !24
  %627 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %623, float %624, float %625, float %626, i32 %549, float %587, float %595, float %599, float %603, float %607, float %611, float %615, float %619) #7, !srcloc !37
  %628 = extractvalue { float, float, float, float, float, float, float, float } %627, 0
  %629 = extractvalue { float, float, float, float, float, float, float, float } %627, 1
  %630 = extractvalue { float, float, float, float, float, float, float, float } %627, 2
  %631 = extractvalue { float, float, float, float, float, float, float, float } %627, 3
  %632 = extractvalue { float, float, float, float, float, float, float, float } %627, 4
  %633 = extractvalue { float, float, float, float, float, float, float, float } %627, 5
  %634 = extractvalue { float, float, float, float, float, float, float, float } %627, 6
  %635 = extractvalue { float, float, float, float, float, float, float, float } %627, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %55) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %55, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %55) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %636 = or disjoint i32 %578, %139
  %637 = getelementptr float, ptr %527, i32 %636
  store float %628, ptr %637, align 4, !tbaa !24
  %638 = getelementptr inbounds nuw i8, ptr %637, i32 256
  store float %629, ptr %638, align 4, !tbaa !24
  %639 = getelementptr inbounds nuw i8, ptr %637, i32 8
  store float %630, ptr %639, align 4, !tbaa !24
  %640 = getelementptr inbounds nuw i8, ptr %637, i32 264
  store float %631, ptr %640, align 4, !tbaa !24
  %641 = getelementptr inbounds nuw i8, ptr %637, i32 16
  store float %632, ptr %641, align 4, !tbaa !24
  %642 = getelementptr inbounds nuw i8, ptr %637, i32 272
  store float %633, ptr %642, align 4, !tbaa !24
  %643 = getelementptr inbounds nuw i8, ptr %637, i32 24
  store float %634, ptr %643, align 4, !tbaa !24
  %644 = getelementptr inbounds nuw i8, ptr %637, i32 280
  store float %635, ptr %644, align 4, !tbaa !24
  %645 = add nuw nsw i32 %578, 8
  %646 = icmp samesign ult i32 %578, 24
  br i1 %646, label %577, label %576, !llvm.loop !47

647:                                              ; preds = %620, %647
  %648 = phi i32 [ %665, %647 ], [ %66, %620 ]
  %649 = lshr i32 %648, 3
  %650 = shl nuw nsw i32 %649, 5
  %651 = and i32 %648, 7
  %652 = or disjoint i32 %650, %651
  %653 = getelementptr inbounds nuw half, ptr %621, i32 %652
  %654 = load i16, ptr %653, align 2, !tbaa !39
  %655 = and i32 %649, 4
  %656 = and i32 %649, 3
  %657 = lshr i32 %651, 1
  %658 = or disjoint i32 %655, %657
  %659 = shl nuw nsw i32 %658, 3
  %660 = shl nuw nsw i32 %648, 2
  %661 = and i32 %660, 4
  %662 = or disjoint i32 %659, %661
  %663 = or disjoint i32 %662, %656
  %664 = getelementptr inbounds nuw i16, ptr %134, i32 %663
  store i16 %654, ptr %664, align 2, !tbaa !39
  %665 = add i32 %648, %68
  %666 = icmp ult i32 %665, 64
  br i1 %666, label %647, label %622, !llvm.loop !48

667:                                              ; preds = %668, %576
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %57) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %57, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %57) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br i1 %95, label %676, label %686

668:                                              ; preds = %576, %668
  %669 = phi i32 [ %673, %668 ], [ %66, %576 ]
  %670 = getelementptr inbounds nuw float, ptr %133, i32 %669
  %671 = load float, ptr %670, align 4, !tbaa !24
  %672 = getelementptr inbounds nuw float, ptr %140, i32 %669
  store float %671, ptr %672, align 4, !tbaa !24
  %673 = add i32 %669, %68
  %674 = icmp ult i32 %673, 512
  br i1 %674, label %668, label %667, !llvm.loop !49

675:                                              ; preds = %676
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %58) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %58, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %58) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br label %688

676:                                              ; preds = %667, %676
  %677 = phi i32 [ %684, %676 ], [ %66, %667 ]
  %678 = getelementptr inbounds nuw float, ptr %94, i32 %677
  %679 = load float, ptr %678, align 4, !tbaa !24
  %680 = getelementptr inbounds nuw float, ptr %125, i32 %677
  %681 = load float, ptr %680, align 4, !tbaa !24
  %682 = call contract float @llvm.maxnum.f32(float %679, float %681)
  %683 = getelementptr inbounds nuw float, ptr %141, i32 %677
  store float %682, ptr %683, align 4, !tbaa !24
  %684 = add i32 %677, %68
  %685 = icmp ult i32 %684, 16
  br i1 %685, label %676, label %675, !llvm.loop !50

686:                                              ; preds = %667
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %58) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %58, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %58) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br label %687

687:                                              ; preds = %688, %686
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %59) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %59, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %59) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br i1 %92, label %707, label %706

688:                                              ; preds = %675, %688
  %689 = phi i32 [ %704, %688 ], [ %66, %675 ]
  %690 = getelementptr inbounds nuw float, ptr %94, i32 %689
  %691 = load float, ptr %690, align 4, !tbaa !24
  %692 = getelementptr inbounds nuw float, ptr %125, i32 %689
  %693 = load float, ptr %692, align 4, !tbaa !24
  %694 = call contract float @llvm.maxnum.f32(float %691, float %693)
  %695 = fsub contract float %691, %694
  %696 = call contract float @expf(float noundef %695) #7, !tbaa !43
  %697 = getelementptr inbounds nuw float, ptr %102, i32 %689
  %698 = load float, ptr %697, align 4, !tbaa !24
  %699 = fmul contract float %696, %698
  %700 = getelementptr inbounds nuw float, ptr %126, i32 %689
  %701 = load float, ptr %700, align 4, !tbaa !24
  %702 = fadd contract float %699, %701
  %703 = getelementptr inbounds nuw float, ptr %142, i32 %689
  store float %702, ptr %703, align 4, !tbaa !24
  %704 = add i32 %689, %68
  %705 = icmp ult i32 %704, 16
  br i1 %705, label %688, label %687, !llvm.loop !51

706:                                              ; preds = %707, %687
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %23) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %23) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %60) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %60, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %60) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br i1 %95, label %715, label %722

707:                                              ; preds = %687, %707
  %708 = phi i32 [ %712, %707 ], [ %66, %687 ]
  %709 = getelementptr inbounds nuw float, ptr %140, i32 %708
  %710 = load float, ptr %709, align 4, !tbaa !24
  %711 = getelementptr inbounds nuw float, ptr %91, i32 %708
  store float %710, ptr %711, align 4, !tbaa !24
  %712 = add i32 %708, %68
  %713 = icmp ult i32 %712, 512
  br i1 %713, label %707, label %706, !llvm.loop !52

714:                                              ; preds = %715
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %61) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %61, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %61) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br label %725

715:                                              ; preds = %706, %715
  %716 = phi i32 [ %720, %715 ], [ %66, %706 ]
  %717 = getelementptr inbounds nuw float, ptr %141, i32 %716
  %718 = load float, ptr %717, align 4, !tbaa !24
  %719 = getelementptr inbounds nuw float, ptr %94, i32 %716
  store float %718, ptr %719, align 4, !tbaa !24
  %720 = add i32 %716, %68
  %721 = icmp ult i32 %720, 16
  br i1 %721, label %715, label %714, !llvm.loop !53

722:                                              ; preds = %706
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %61) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %61, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %61) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br label %723

723:                                              ; preds = %725, %722
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %25) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %25, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %25) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %62) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %62, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %62) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %724 = add nuw nsw i32 %163, 8
  br label %162, !llvm.loop !54

725:                                              ; preds = %714, %725
  %726 = phi i32 [ %730, %725 ], [ %66, %714 ]
  %727 = getelementptr inbounds nuw float, ptr %142, i32 %726
  %728 = load float, ptr %727, align 4, !tbaa !24
  %729 = getelementptr inbounds nuw float, ptr %102, i32 %726
  store float %728, ptr %729, align 4, !tbaa !24
  %730 = add i32 %726, %68
  %731 = icmp ult i32 %730, 16
  br i1 %731, label %725, label %723, !llvm.loop !55

732:                                              ; preds = %758, %168
  ret void

733:                                              ; preds = %169, %758
  %734 = phi i32 [ %66, %169 ], [ %759, %758 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %38) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %38, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %38) #7
  %735 = lshr i32 %734, 5
  %736 = or disjoint i32 %735, %111
  %737 = icmp slt i32 %736, 17
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #7
  %738 = and i32 %734, 31
  %739 = or disjoint i32 %172, %738
  %740 = icmp slt i32 %739, 64
  %741 = and i1 %737, %740
  br i1 %741, label %742, label %758

742:                                              ; preds = %733
  %743 = getelementptr inbounds nuw float, ptr %91, i32 %734
  %744 = load float, ptr %743, align 4, !tbaa !24
  %745 = getelementptr inbounds nuw float, ptr %102, i32 %735
  %746 = load float, ptr %745, align 4, !tbaa !24
  %747 = fdiv contract float %744, %746
  %748 = load i64, ptr %173, align 8, !tbaa !56
  %749 = trunc i64 %748 to i32
  %750 = inttoptr i32 %749 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %29) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %29, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %751 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !20
  %752 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %751)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %29) #7
  %753 = mul i32 %752, 17
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %39) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %39, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %39) #7
  %754 = add i32 %753, %736
  %755 = shl i32 %754, 8
  %756 = getelementptr inbounds i8, ptr %750, i32 %755
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #7
  %757 = getelementptr inbounds float, ptr %756, i32 %739
  store float %747, ptr %757, align 4, !tbaa !24
  br label %758

758:                                              ; preds = %733, %742
  %759 = add i32 %734, %68
  %760 = icmp ult i32 %759, 512
  br i1 %760, label %733, label %732, !llvm.loop !57
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.var.annotation.p0.p0(ptr, ptr, ptr, i32, ptr) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.maxnum.f32(float, float) #3

; Function Attrs: mustprogress nofree nounwind willreturn memory(write)
declare dso_local float @expf(float noundef) local_unnamed_addr #4

; Function Attrs: nofree nosync nounwind memory(none)
declare ptr @llvm.riscv.vx.uniform.p0.p0(ptr) #5

; Function Attrs: nofree nosync nounwind memory(none)
declare i32 @llvm.riscv.vx.uniform.i32.i32(i32) #5

attributes #0 = { mustprogress nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv32" "target-features"="+32bit,+a,+f,+m,+relax,+xvortex,+zaamo,+zalrsc,+zicond,+zicsr,+zmmul,-b,-c,-d,-e,-experimental-sdext,-experimental-sdtrig,-experimental-smctr,-experimental-ssctr,-experimental-svukte,-experimental-xqcia,-experimental-xqciac,-experimental-xqcicli,-experimental-xqcicm,-experimental-xqcics,-experimental-xqcicsr,-experimental-xqciint,-experimental-xqcilo,-experimental-xqcilsm,-experimental-xqcisls,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-experimental-zvbc32e,-experimental-zvkgs,-h,-sha,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smdbltrp,-smepmp,-smmpm,-smnpm,-smrnmi,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssdbltrp,-ssnpm,-sspm,-ssqosid,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-supm,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-svvptc,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xmipscmove,-xmipslsp,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zabha,-zacas,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zca,-zcb,-zcd,-zce,-zcf,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zifencei,-zihintntl,-zihintpause,-zihpm,-zimop,-zk,-zkn,-zknd,-zkne,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nofree nounwind willreturn memory(write) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv32" "target-features"="+32bit,+a,+f,+m,+relax,+xvortex,+zaamo,+zalrsc,+zicond,+zicsr,+zmmul,-b,-c,-d,-e,-experimental-sdext,-experimental-sdtrig,-experimental-smctr,-experimental-ssctr,-experimental-svukte,-experimental-xqcia,-experimental-xqciac,-experimental-xqcicli,-experimental-xqcicm,-experimental-xqcics,-experimental-xqcicsr,-experimental-xqciint,-experimental-xqcilo,-experimental-xqcilsm,-experimental-xqcisls,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-experimental-zvbc32e,-experimental-zvkgs,-h,-sha,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smdbltrp,-smepmp,-smmpm,-smnpm,-smrnmi,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssdbltrp,-ssnpm,-sspm,-ssqosid,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-supm,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-svvptc,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xmipscmove,-xmipslsp,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zabha,-zacas,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zca,-zcb,-zcd,-zce,-zcf,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zifencei,-zihintntl,-zihintpause,-zihpm,-zimop,-zk,-zkn,-zknd,-zkne,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #5 = { nofree nosync nounwind memory(none) }
attributes #6 = { nounwind memory(none) }
attributes #7 = { nounwind }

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
!12 = !{i64 2147663709}
!13 = !{i64 2147664863}
!14 = !{i64 2149229496}
!15 = !{i64 2147666726}
!16 = !{i64 2147666105}
!17 = !{i64 2147666519}
!18 = !{i64 67931}
!19 = !{i64 2147664242}
!20 = !{i64 2147664449}
!21 = !{i64 2147663231}
!22 = !{i64 2149216154, i64 2149216186}
!23 = !{i64 52259}
!24 = !{!25, !25, i64 0}
!25 = !{!"float", !10, i64 0}
!26 = distinct !{!26, !27}
!27 = !{!"llvm.loop.mustprogress"}
!28 = distinct !{!28, !27}
!29 = distinct !{!29, !27}
!30 = !{i64 2147664656}
!31 = !{!32, !33, i64 8}
!32 = !{!"_ZTS10KernelArgs", !33, i64 0, !33, i64 8, !33, i64 16, !33, i64 24}
!33 = !{!"long long", !10, i64 0}
!34 = !{!35, !35, i64 0}
!35 = !{!"_Float16", !10, i64 0}
!36 = distinct !{!36, !27}
!37 = !{i64 1276017}
!38 = distinct !{!38, !27}
!39 = !{!40, !40, i64 0}
!40 = !{!"short", !10, i64 0}
!41 = distinct !{!41, !27}
!42 = distinct !{!42, !27}
!43 = !{!44, !44, i64 0}
!44 = !{!"int", !10, i64 0}
!45 = distinct !{!45, !27}
!46 = distinct !{!46, !27}
!47 = distinct !{!47, !27}
!48 = distinct !{!48, !27}
!49 = distinct !{!49, !27}
!50 = distinct !{!50, !27}
!51 = distinct !{!51, !27}
!52 = distinct !{!52, !27}
!53 = distinct !{!53, !27}
!54 = distinct !{!54, !27}
!55 = distinct !{!55, !27}
!56 = !{!32, !33, i64 24}
!57 = distinct !{!57, !27}
