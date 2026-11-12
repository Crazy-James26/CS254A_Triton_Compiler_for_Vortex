; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645551/compile/compile_l8zwrxy2/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645551/compile/compile_l8zwrxy2/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645551/compile/compile_l8zwrxy2/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @attention, ptr @.str.3, ptr @.str.1, i32 21, ptr null }], section "llvm.metadata"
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
  %62 = alloca ptr, align 4
  store ptr %0, ptr %62, align 4, !tbaa !7
  %63 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %62, ptr nonnull @.str, ptr nonnull @.str.1, i32 21, ptr null)
  %64 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #5, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %61) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %61, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %65 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #5, !srcloc !13
  %66 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %65)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %61) #6
  %67 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #5, !srcloc !14
  %68 = inttoptr i32 %67 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %40) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %40, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %69 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #5, !srcloc !15
  %70 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %69)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %40) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %71 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #5, !srcloc !16
  %72 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %71)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #6
  %73 = add i32 %72, 256
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %38) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %38, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  %74 = call i32 asm "csrr $0, $1", "=r,i"(i32 3281) #5, !srcloc !17
  %75 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %74)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %38) #6
  %76 = icmp eq i32 %75, 0
  br i1 %76, label %77, label %88

77:                                               ; preds = %1
  %78 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %73, i32 -2147483647) #6, !srcloc !18
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %30) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %30, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  %79 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #5, !srcloc !19
  %80 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %79)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %30) #6
  %81 = shl i32 %80, 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %26) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %26, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %82 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !20
  %83 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %82)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %26) #6
  %84 = shl i32 %83, 10
  %85 = add i32 %84, %81
  %86 = shl i32 %73, 4
  %87 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %86, i32 0, i32 %85, i32 %67) #6, !srcloc !21
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %87) #6, !srcloc !22
  br label %88

88:                                               ; preds = %77, %1
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %73, i32 %70) #6, !srcloc !23
  %89 = getelementptr inbounds nuw i8, ptr %68, i32 4096
  %90 = icmp ult i32 %64, 2048
  br i1 %90, label %94, label %91

91:                                               ; preds = %94, %88
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %41) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %41, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %41) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %92 = getelementptr inbounds nuw i8, ptr %68, i32 12288
  %93 = icmp ult i32 %64, 16
  br i1 %93, label %101, label %99

94:                                               ; preds = %88, %94
  %95 = phi i32 [ %97, %94 ], [ %64, %88 ]
  %96 = getelementptr inbounds nuw float, ptr %89, i32 %95
  store float 0.000000e+00, ptr %96, align 4, !tbaa !24
  %97 = add i32 %95, %66
  %98 = icmp ult i32 %97, 2048
  br i1 %98, label %94, label %91, !llvm.loop !26

99:                                               ; preds = %101, %91
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %42) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %42, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %42) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %100 = getelementptr inbounds nuw i8, ptr %68, i32 12352
  br i1 %93, label %151, label %106

101:                                              ; preds = %91, %101
  %102 = phi i32 [ %104, %101 ], [ %64, %91 ]
  %103 = getelementptr inbounds nuw float, ptr %92, i32 %102
  store float 0xFFF0000000000000, ptr %103, align 4, !tbaa !24
  %104 = add i32 %102, %66
  %105 = icmp ult i32 %104, 16
  br i1 %105, label %101, label %99, !llvm.loop !28

106:                                              ; preds = %151, %99
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %107 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #5, !srcloc !19
  %108 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %107)
  %109 = shl i32 %108, 4
  %110 = add i32 %109, 16
  %111 = icmp slt i32 %110, 1024
  %112 = getelementptr inbounds nuw i8, ptr %68, i32 12416
  %113 = icmp ult i32 %64, 1024
  %114 = getelementptr inbounds nuw i8, ptr %63, i32 8
  %115 = getelementptr inbounds nuw i8, ptr %68, i32 14464
  %116 = getelementptr inbounds nuw i8, ptr %68, i32 14976
  %117 = icmp ult i32 %64, 64
  %118 = shl i32 %64, 7
  %119 = and i32 %118, -512
  %120 = ptrtoint ptr %116 to i32
  %121 = shl i32 %64, 3
  %122 = and i32 %121, -32
  %123 = getelementptr inbounds nuw float, ptr %115, i32 %122
  %124 = getelementptr inbounds nuw i8, ptr %68, i32 15104
  %125 = getelementptr inbounds nuw i8, ptr %68, i32 15168
  %126 = getelementptr inbounds nuw i8, ptr %68, i32 15232
  %127 = icmp ult i32 %64, 128
  %128 = getelementptr inbounds nuw i8, ptr %68, i32 15744
  %129 = shl i32 %73, 4
  %130 = or disjoint i32 %129, 1
  %131 = ptrtoint ptr %112 to i32
  %132 = getelementptr inbounds nuw i8, ptr %68, i32 15808
  %133 = and i32 %64, -4
  %134 = getelementptr inbounds nuw half, ptr %132, i32 %122
  %135 = getelementptr inbounds nuw i8, ptr %68, i32 16064
  %136 = getelementptr inbounds nuw i8, ptr %68, i32 16128
  %137 = getelementptr inbounds nuw i8, ptr %68, i32 14468
  %138 = getelementptr inbounds nuw i8, ptr %68, i32 14472
  %139 = getelementptr inbounds nuw i8, ptr %68, i32 14476
  %140 = getelementptr inbounds nuw i8, ptr %68, i32 14480
  %141 = getelementptr inbounds nuw i8, ptr %68, i32 14484
  %142 = getelementptr inbounds nuw i8, ptr %68, i32 14488
  %143 = getelementptr inbounds nuw i8, ptr %68, i32 14492
  %144 = getelementptr inbounds nuw i8, ptr %68, i32 15236
  %145 = getelementptr inbounds nuw i8, ptr %68, i32 15240
  %146 = getelementptr inbounds nuw i8, ptr %68, i32 15244
  %147 = getelementptr inbounds nuw i8, ptr %68, i32 15248
  %148 = getelementptr inbounds nuw i8, ptr %68, i32 15252
  %149 = getelementptr inbounds nuw i8, ptr %68, i32 15256
  %150 = getelementptr inbounds nuw i8, ptr %68, i32 15260
  br label %156

151:                                              ; preds = %99, %151
  %152 = phi i32 [ %154, %151 ], [ %64, %99 ]
  %153 = getelementptr inbounds nuw float, ptr %100, i32 %152
  store float 0.000000e+00, ptr %153, align 4, !tbaa !24
  %154 = add i32 %152, %66
  %155 = icmp ult i32 %154, 16
  br i1 %155, label %151, label %106, !llvm.loop !29

156:                                              ; preds = %704, %106
  %157 = phi i32 [ 0, %106 ], [ %705, %704 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %31) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %31, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %31) #6
  br i1 %111, label %158, label %159

158:                                              ; preds = %156
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %32) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %32, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %32) #6
  br label %159

159:                                              ; preds = %156, %158
  %160 = phi i32 [ %110, %158 ], [ 1024, %156 ]
  %161 = icmp slt i32 %157, %160
  br i1 %161, label %169, label %162

162:                                              ; preds = %159
  br i1 %90, label %163, label %713

163:                                              ; preds = %162
  %164 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #5, !srcloc !30
  %165 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %164)
  %166 = shl i32 %165, 7
  %167 = getelementptr inbounds nuw i8, ptr %63, i32 24
  %168 = shl i32 %108, 11
  br label %714

169:                                              ; preds = %159
  br i1 %113, label %170, label %175

170:                                              ; preds = %169
  %171 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !20
  %172 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %171)
  %173 = shl i32 %172, 10
  %174 = or i32 %173, %157
  br label %176

175:                                              ; preds = %176, %169
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %44) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %44, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %44) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br label %191

176:                                              ; preds = %170, %176
  %177 = phi i32 [ %64, %170 ], [ %189, %176 ]
  %178 = load i64, ptr %114, align 8, !tbaa !31
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %27) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %27, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %27) #6
  %179 = trunc i64 %178 to i32
  %180 = inttoptr i32 %179 to ptr
  %181 = and i32 %177, 7
  %182 = or i32 %181, %174
  %183 = shl i32 %182, 8
  %184 = getelementptr inbounds i8, ptr %180, i32 %183
  %185 = lshr i32 %177, 3
  %186 = getelementptr inbounds nuw half, ptr %184, i32 %185
  %187 = load half, ptr %186, align 2, !tbaa !34
  %188 = getelementptr inbounds nuw half, ptr %112, i32 %177
  store half %187, ptr %188, align 2, !tbaa !34
  %189 = add i32 %177, %66
  %190 = icmp ult i32 %189, 1024
  br i1 %190, label %176, label %175, !llvm.loop !36

191:                                              ; preds = %175, %228
  %192 = phi float [ 0.000000e+00, %175 ], [ %260, %228 ]
  %193 = phi float [ 0.000000e+00, %175 ], [ %259, %228 ]
  %194 = phi float [ 0.000000e+00, %175 ], [ %258, %228 ]
  %195 = phi float [ 0.000000e+00, %175 ], [ %257, %228 ]
  %196 = phi float [ 0.000000e+00, %175 ], [ %256, %228 ]
  %197 = phi float [ 0.000000e+00, %175 ], [ %255, %228 ]
  %198 = phi float [ 0.000000e+00, %175 ], [ %254, %228 ]
  %199 = phi i32 [ 0, %175 ], [ %261, %228 ]
  %200 = phi float [ 0.000000e+00, %175 ], [ %253, %228 ]
  br i1 %117, label %263, label %228

201:                                              ; preds = %228
  %202 = and i32 %231, 1
  %203 = shl i32 %232, 3
  %204 = getelementptr inbounds nuw float, ptr %123, i32 %203
  %205 = getelementptr inbounds nuw float, ptr %204, i32 %202
  store float %253, ptr %205, align 4, !tbaa !24
  %206 = getelementptr inbounds nuw i8, ptr %205, i32 64
  store float %254, ptr %206, align 4, !tbaa !24
  %207 = getelementptr inbounds nuw i8, ptr %205, i32 8
  store float %255, ptr %207, align 4, !tbaa !24
  %208 = getelementptr inbounds nuw i8, ptr %205, i32 72
  store float %256, ptr %208, align 4, !tbaa !24
  %209 = getelementptr inbounds nuw i8, ptr %205, i32 16
  store float %257, ptr %209, align 4, !tbaa !24
  %210 = getelementptr inbounds nuw i8, ptr %205, i32 80
  store float %258, ptr %210, align 4, !tbaa !24
  %211 = getelementptr inbounds nuw i8, ptr %205, i32 24
  store float %259, ptr %211, align 4, !tbaa !24
  %212 = getelementptr inbounds nuw i8, ptr %205, i32 88
  store float %260, ptr %212, align 4, !tbaa !24
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br i1 %93, label %213, label %370

213:                                              ; preds = %201
  %214 = icmp samesign ult i32 %157, 1024
  %215 = icmp samesign ult i32 %157, 1024
  %216 = or disjoint i32 %157, 2
  %217 = icmp samesign ult i32 %157, 1024
  %218 = or disjoint i32 %157, 3
  %219 = icmp samesign ult i32 %157, 1024
  %220 = or disjoint i32 %157, 4
  %221 = icmp samesign ult i32 %157, 1024
  %222 = or disjoint i32 %157, 5
  %223 = icmp samesign ult i32 %157, 1024
  %224 = or disjoint i32 %157, 6
  %225 = icmp samesign ult i32 %157, 1024
  %226 = or disjoint i32 %157, 7
  %227 = icmp samesign ult i32 %157, 1024
  br label %285

228:                                              ; preds = %263, %191
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %45) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %45, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %45) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %229 = or disjoint i32 %199, %119
  %230 = getelementptr inbounds nuw half, ptr %68, i32 %229
  %231 = call i32 asm "csrr $0, $1", "=r,i"(i32 3264) #5
  %232 = lshr i32 %231, 1
  %233 = shl i32 %231, 1
  %234 = and i32 %233, 2
  %235 = shl i32 %232, 7
  %236 = getelementptr i16, ptr %230, i32 %234
  %237 = getelementptr i16, ptr %236, i32 %235
  %238 = load float, ptr %237, align 4, !tbaa !24
  %239 = or disjoint i32 %234, %235
  %240 = or disjoint i32 %239, 4
  %241 = getelementptr inbounds nuw i16, ptr %230, i32 %240
  %242 = load float, ptr %241, align 4, !tbaa !24
  %243 = add i32 %235, 256
  %244 = or disjoint i32 %243, %234
  %245 = getelementptr inbounds nuw i16, ptr %230, i32 %244
  %246 = load float, ptr %245, align 4, !tbaa !24
  %247 = or disjoint i32 %244, 4
  %248 = getelementptr inbounds nuw i16, ptr %230, i32 %247
  %249 = load float, ptr %248, align 4, !tbaa !24
  %250 = call i32 asm "csrr $0, $1", "=r,i"(i32 4035) #5
  %251 = sub i32 %120, %250
  %252 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %238, float %242, float %246, float %249, i32 %251, float %200, float %198, float %197, float %196, float %195, float %194, float %193, float %192) #6, !srcloc !37
  %253 = extractvalue { float, float, float, float, float, float, float, float } %252, 0
  %254 = extractvalue { float, float, float, float, float, float, float, float } %252, 1
  %255 = extractvalue { float, float, float, float, float, float, float, float } %252, 2
  %256 = extractvalue { float, float, float, float, float, float, float, float } %252, 3
  %257 = extractvalue { float, float, float, float, float, float, float, float } %252, 4
  %258 = extractvalue { float, float, float, float, float, float, float, float } %252, 5
  %259 = extractvalue { float, float, float, float, float, float, float, float } %252, 6
  %260 = extractvalue { float, float, float, float, float, float, float, float } %252, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %46) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %46, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %46) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %261 = add nuw nsw i32 %199, 8
  %262 = icmp samesign ult i32 %199, 120
  br i1 %262, label %191, label %201, !llvm.loop !38

263:                                              ; preds = %191, %263
  %264 = phi i32 [ %282, %263 ], [ %64, %191 ]
  %265 = lshr i32 %264, 3
  %266 = or disjoint i32 %265, %199
  %267 = shl nuw nsw i32 %266, 3
  %268 = and i32 %264, 7
  %269 = or disjoint i32 %267, %268
  %270 = getelementptr inbounds nuw half, ptr %112, i32 %269
  %271 = load i16, ptr %270, align 2, !tbaa !39
  %272 = and i32 %265, 4
  %273 = and i32 %265, 3
  %274 = lshr i32 %268, 1
  %275 = or disjoint i32 %272, %274
  %276 = shl nuw nsw i32 %275, 3
  %277 = shl nuw nsw i32 %264, 2
  %278 = and i32 %277, 4
  %279 = or disjoint i32 %276, %278
  %280 = or disjoint i32 %279, %273
  %281 = getelementptr inbounds nuw i16, ptr %116, i32 %280
  store i16 %271, ptr %281, align 2, !tbaa !39
  %282 = add i32 %264, %66
  %283 = icmp ult i32 %282, 64
  br i1 %283, label %263, label %228, !llvm.loop !41

284:                                              ; preds = %364
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %48) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %48, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %48) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br label %374

285:                                              ; preds = %213, %364
  %286 = phi i32 [ %64, %213 ], [ %368, %364 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %33) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %33, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %33) #6
  %287 = or disjoint i32 %286, %109
  %288 = icmp sle i32 %157, %287
  %289 = and i1 %214, %288
  br i1 %289, label %290, label %295

290:                                              ; preds = %285
  %291 = shl nuw nsw i32 %286, 5
  %292 = getelementptr inbounds nuw i8, ptr %115, i32 %291
  %293 = load float, ptr %292, align 4, !tbaa !24
  %294 = fmul contract float %293, 0x3FB6A09E60000000
  br label %295

295:                                              ; preds = %285, %290
  %296 = phi contract float [ %294, %290 ], [ 0xFFF0000000000000, %285 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %297 = icmp slt i32 %157, %287
  %298 = and i1 %297, %215
  br i1 %298, label %299, label %304

299:                                              ; preds = %295
  %300 = shl nuw nsw i32 %286, 5
  %301 = getelementptr inbounds nuw i8, ptr %137, i32 %300
  %302 = load float, ptr %301, align 4, !tbaa !24
  %303 = fmul contract float %302, 0x3FB6A09E60000000
  br label %304

304:                                              ; preds = %295, %299
  %305 = phi contract float [ %303, %299 ], [ 0xFFF0000000000000, %295 ]
  %306 = call contract float @llvm.maxnum.f32(float %296, float %305)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %307 = icmp sle i32 %216, %287
  %308 = and i1 %307, %217
  br i1 %308, label %309, label %314

309:                                              ; preds = %304
  %310 = shl nuw nsw i32 %286, 5
  %311 = getelementptr inbounds nuw i8, ptr %138, i32 %310
  %312 = load float, ptr %311, align 4, !tbaa !24
  %313 = fmul contract float %312, 0x3FB6A09E60000000
  br label %314

314:                                              ; preds = %309, %304
  %315 = phi contract float [ %313, %309 ], [ 0xFFF0000000000000, %304 ]
  %316 = call contract float @llvm.maxnum.f32(float %306, float %315)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %317 = icmp sle i32 %218, %287
  %318 = and i1 %317, %219
  br i1 %318, label %319, label %324

319:                                              ; preds = %314
  %320 = shl nuw nsw i32 %286, 5
  %321 = getelementptr inbounds nuw i8, ptr %139, i32 %320
  %322 = load float, ptr %321, align 4, !tbaa !24
  %323 = fmul contract float %322, 0x3FB6A09E60000000
  br label %324

324:                                              ; preds = %319, %314
  %325 = phi contract float [ %323, %319 ], [ 0xFFF0000000000000, %314 ]
  %326 = call contract float @llvm.maxnum.f32(float %316, float %325)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %327 = icmp sle i32 %220, %287
  %328 = and i1 %327, %221
  br i1 %328, label %329, label %334

329:                                              ; preds = %324
  %330 = shl nuw nsw i32 %286, 5
  %331 = getelementptr inbounds nuw i8, ptr %140, i32 %330
  %332 = load float, ptr %331, align 4, !tbaa !24
  %333 = fmul contract float %332, 0x3FB6A09E60000000
  br label %334

334:                                              ; preds = %329, %324
  %335 = phi contract float [ %333, %329 ], [ 0xFFF0000000000000, %324 ]
  %336 = call contract float @llvm.maxnum.f32(float %326, float %335)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %337 = icmp sle i32 %222, %287
  %338 = and i1 %337, %223
  br i1 %338, label %339, label %344

339:                                              ; preds = %334
  %340 = shl nuw nsw i32 %286, 5
  %341 = getelementptr inbounds nuw i8, ptr %141, i32 %340
  %342 = load float, ptr %341, align 4, !tbaa !24
  %343 = fmul contract float %342, 0x3FB6A09E60000000
  br label %344

344:                                              ; preds = %339, %334
  %345 = phi contract float [ %343, %339 ], [ 0xFFF0000000000000, %334 ]
  %346 = call contract float @llvm.maxnum.f32(float %336, float %345)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %347 = icmp sle i32 %224, %287
  %348 = and i1 %347, %225
  br i1 %348, label %349, label %354

349:                                              ; preds = %344
  %350 = shl nuw nsw i32 %286, 5
  %351 = getelementptr inbounds nuw i8, ptr %142, i32 %350
  %352 = load float, ptr %351, align 4, !tbaa !24
  %353 = fmul contract float %352, 0x3FB6A09E60000000
  br label %354

354:                                              ; preds = %349, %344
  %355 = phi contract float [ %353, %349 ], [ 0xFFF0000000000000, %344 ]
  %356 = call contract float @llvm.maxnum.f32(float %346, float %355)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %357 = icmp sle i32 %226, %287
  %358 = and i1 %357, %227
  br i1 %358, label %359, label %364

359:                                              ; preds = %354
  %360 = shl nuw nsw i32 %286, 5
  %361 = getelementptr inbounds nuw i8, ptr %143, i32 %360
  %362 = load float, ptr %361, align 4, !tbaa !24
  %363 = fmul contract float %362, 0x3FB6A09E60000000
  br label %364

364:                                              ; preds = %359, %354
  %365 = phi contract float [ %363, %359 ], [ 0xFFF0000000000000, %354 ]
  %366 = call contract float @llvm.maxnum.f32(float %356, float %365)
  %367 = getelementptr inbounds nuw float, ptr %124, i32 %286
  store float %366, ptr %367, align 4, !tbaa !24
  %368 = add i32 %286, %66
  %369 = icmp ult i32 %368, 16
  br i1 %369, label %285, label %284, !llvm.loop !42

370:                                              ; preds = %201
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %48) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %48, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %48) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br label %371

371:                                              ; preds = %430, %370
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %49) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %49, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %49) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br i1 %127, label %372, label %435

372:                                              ; preds = %371
  %373 = icmp samesign ult i32 %157, 1024
  br label %436

374:                                              ; preds = %284, %430
  %375 = phi i32 [ %433, %430 ], [ %64, %284 ]
  %376 = getelementptr inbounds nuw float, ptr %92, i32 %375
  %377 = load float, ptr %376, align 4, !tbaa !24
  %378 = getelementptr inbounds nuw float, ptr %124, i32 %375
  %379 = load float, ptr %378, align 4, !tbaa !24
  %380 = call contract float @llvm.maxnum.f32(float %377, float %379)
  %381 = fsub contract float %377, %380
  %382 = fcmp uno float %381, 0.000000e+00
  br i1 %382, label %430, label %383

383:                                              ; preds = %374
  %384 = fcmp contract ogt float %381, 0x40562E4300000000
  br i1 %384, label %430, label %385

385:                                              ; preds = %383
  %386 = fcmp contract olt float %381, 0xC059FE36A0000000
  br i1 %386, label %430, label %387

387:                                              ; preds = %385
  %388 = fmul contract float %381, 0x3FF7154760000000
  %389 = fcmp contract oge float %388, 0.000000e+00
  %390 = select contract i1 %389, float 5.000000e-01, float -5.000000e-01
  %391 = fadd contract float %388, %390
  %392 = fptosi float %391 to i32
  %393 = sitofp i32 %392 to float
  %394 = fmul contract float %393, 0x3FE62E4000000000
  %395 = fsub contract float %381, %394
  %396 = fmul contract float %393, 0x3EB7F7D1C0000000
  %397 = fsub contract float %395, %396
  %398 = fmul contract float %397, 0x3EFA01A020000000
  %399 = fadd contract float %398, 0x3F2A01A020000000
  %400 = fmul contract float %397, %399
  %401 = fadd contract float %400, 0x3F56C16C20000000
  %402 = fmul contract float %397, %401
  %403 = fadd contract float %402, 0x3F81111120000000
  %404 = fmul contract float %397, %403
  %405 = fadd contract float %404, 0x3FA5555560000000
  %406 = fmul contract float %397, %405
  %407 = fadd contract float %406, 0x3FC5555560000000
  %408 = fmul contract float %397, %407
  %409 = fadd contract float %408, 5.000000e-01
  %410 = fmul contract float %397, %409
  %411 = fadd contract float %410, 1.000000e+00
  %412 = fmul contract float %397, %411
  %413 = fadd contract float %412, 1.000000e+00
  %414 = icmp sgt i32 %392, 127
  br i1 %414, label %415, label %418

415:                                              ; preds = %387
  %416 = fmul contract float %413, 0x47E0000000000000
  %417 = fmul contract float %416, 2.000000e+00
  br label %430

418:                                              ; preds = %387
  %419 = icmp slt i32 %392, -126
  %420 = shl i32 %392, 23
  br i1 %419, label %421, label %426

421:                                              ; preds = %418
  %422 = add i32 %420, 1266679808
  %423 = bitcast i32 %422 to float
  %424 = fmul contract float %413, %423
  %425 = fmul contract float %424, 0x3E70000000000000
  br label %430

426:                                              ; preds = %418
  %427 = add nsw i32 %420, 1065353216
  %428 = bitcast i32 %427 to float
  %429 = fmul contract float %413, %428
  br label %430

430:                                              ; preds = %374, %383, %385, %415, %421, %426
  %431 = phi float [ %381, %374 ], [ 0x7FF0000000000000, %383 ], [ 0.000000e+00, %385 ], [ %417, %415 ], [ %425, %421 ], [ %429, %426 ]
  %432 = getelementptr inbounds nuw float, ptr %125, i32 %375
  store float %431, ptr %432, align 4, !tbaa !24
  %433 = add i32 %375, %66
  %434 = icmp ult i32 %433, 16
  br i1 %434, label %374, label %371, !llvm.loop !43

435:                                              ; preds = %504, %371
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %50) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %50, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %50) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br i1 %93, label %510, label %509

436:                                              ; preds = %372, %504
  %437 = phi i32 [ %64, %372 ], [ %507, %504 ]
  %438 = and i32 %437, 7
  %439 = or disjoint i32 %438, %157
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %35) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %35, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %35) #6
  %440 = lshr i32 %437, 3
  %441 = or disjoint i32 %440, %109
  %442 = icmp sle i32 %439, %441
  %443 = and i1 %373, %442
  br i1 %443, label %444, label %448

444:                                              ; preds = %436
  %445 = getelementptr inbounds nuw float, ptr %115, i32 %437
  %446 = load float, ptr %445, align 4, !tbaa !24
  %447 = fmul contract float %446, 0x3FB6A09E60000000
  br label %448

448:                                              ; preds = %436, %444
  %449 = phi contract float [ %447, %444 ], [ 0xFFF0000000000000, %436 ]
  %450 = getelementptr inbounds nuw float, ptr %92, i32 %440
  %451 = load float, ptr %450, align 4, !tbaa !24
  %452 = getelementptr inbounds nuw float, ptr %124, i32 %440
  %453 = load float, ptr %452, align 4, !tbaa !24
  %454 = call contract float @llvm.maxnum.f32(float %451, float %453)
  %455 = fsub contract float %449, %454
  %456 = fcmp uno float %455, 0.000000e+00
  br i1 %456, label %504, label %457

457:                                              ; preds = %448
  %458 = fcmp contract ogt float %455, 0x40562E4300000000
  br i1 %458, label %504, label %459

459:                                              ; preds = %457
  %460 = fcmp contract olt float %455, 0xC059FE36A0000000
  br i1 %460, label %504, label %461

461:                                              ; preds = %459
  %462 = fmul contract float %455, 0x3FF7154760000000
  %463 = fcmp contract oge float %462, 0.000000e+00
  %464 = select contract i1 %463, float 5.000000e-01, float -5.000000e-01
  %465 = fadd contract float %462, %464
  %466 = fptosi float %465 to i32
  %467 = sitofp i32 %466 to float
  %468 = fmul contract float %467, 0x3FE62E4000000000
  %469 = fsub contract float %455, %468
  %470 = fmul contract float %467, 0x3EB7F7D1C0000000
  %471 = fsub contract float %469, %470
  %472 = fmul contract float %471, 0x3EFA01A020000000
  %473 = fadd contract float %472, 0x3F2A01A020000000
  %474 = fmul contract float %471, %473
  %475 = fadd contract float %474, 0x3F56C16C20000000
  %476 = fmul contract float %471, %475
  %477 = fadd contract float %476, 0x3F81111120000000
  %478 = fmul contract float %471, %477
  %479 = fadd contract float %478, 0x3FA5555560000000
  %480 = fmul contract float %471, %479
  %481 = fadd contract float %480, 0x3FC5555560000000
  %482 = fmul contract float %471, %481
  %483 = fadd contract float %482, 5.000000e-01
  %484 = fmul contract float %471, %483
  %485 = fadd contract float %484, 1.000000e+00
  %486 = fmul contract float %471, %485
  %487 = fadd contract float %486, 1.000000e+00
  %488 = icmp sgt i32 %466, 127
  br i1 %488, label %489, label %492

489:                                              ; preds = %461
  %490 = fmul contract float %487, 0x47E0000000000000
  %491 = fmul contract float %490, 2.000000e+00
  br label %504

492:                                              ; preds = %461
  %493 = icmp slt i32 %466, -126
  %494 = shl i32 %466, 23
  br i1 %493, label %495, label %500

495:                                              ; preds = %492
  %496 = add i32 %494, 1266679808
  %497 = bitcast i32 %496 to float
  %498 = fmul contract float %487, %497
  %499 = fmul contract float %498, 0x3E70000000000000
  br label %504

500:                                              ; preds = %492
  %501 = add nsw i32 %494, 1065353216
  %502 = bitcast i32 %501 to float
  %503 = fmul contract float %487, %502
  br label %504

504:                                              ; preds = %448, %457, %459, %489, %495, %500
  %505 = phi float [ %455, %448 ], [ 0x7FF0000000000000, %457 ], [ 0.000000e+00, %459 ], [ %491, %489 ], [ %499, %495 ], [ %503, %500 ]
  %506 = getelementptr inbounds nuw float, ptr %126, i32 %437
  store float %505, ptr %506, align 4, !tbaa !24
  %507 = add i32 %437, %66
  %508 = icmp ult i32 %507, 128
  br i1 %508, label %436, label %435, !llvm.loop !44

509:                                              ; preds = %510, %435
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %51) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %51, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %51) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %52) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %52, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %52) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %39) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %39, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %39) #6
  br i1 %76, label %539, label %549

510:                                              ; preds = %435, %510
  %511 = phi i32 [ %537, %510 ], [ %64, %435 ]
  %512 = shl nuw nsw i32 %511, 5
  %513 = getelementptr inbounds nuw i8, ptr %126, i32 %512
  %514 = load float, ptr %513, align 4, !tbaa !24
  %515 = getelementptr inbounds nuw i8, ptr %144, i32 %512
  %516 = load float, ptr %515, align 4, !tbaa !24
  %517 = fadd contract float %514, %516
  %518 = getelementptr inbounds nuw i8, ptr %145, i32 %512
  %519 = load float, ptr %518, align 4, !tbaa !24
  %520 = fadd contract float %517, %519
  %521 = getelementptr inbounds nuw i8, ptr %146, i32 %512
  %522 = load float, ptr %521, align 4, !tbaa !24
  %523 = fadd contract float %520, %522
  %524 = getelementptr inbounds nuw i8, ptr %147, i32 %512
  %525 = load float, ptr %524, align 4, !tbaa !24
  %526 = fadd contract float %523, %525
  %527 = getelementptr inbounds nuw i8, ptr %148, i32 %512
  %528 = load float, ptr %527, align 4, !tbaa !24
  %529 = fadd contract float %526, %528
  %530 = getelementptr inbounds nuw i8, ptr %149, i32 %512
  %531 = load float, ptr %530, align 4, !tbaa !24
  %532 = fadd contract float %529, %531
  %533 = getelementptr inbounds nuw i8, ptr %150, i32 %512
  %534 = load float, ptr %533, align 4, !tbaa !24
  %535 = fadd contract float %532, %534
  %536 = getelementptr inbounds nuw float, ptr %128, i32 %511
  store float %535, ptr %536, align 4, !tbaa !24
  %537 = add i32 %511, %66
  %538 = icmp ult i32 %537, 16
  br i1 %538, label %510, label %509, !llvm.loop !45

539:                                              ; preds = %509
  %540 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %73, i32 -2147483647) #6, !srcloc !18
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  %541 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #5, !srcloc !30
  %542 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %541)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #6
  %543 = shl i32 %542, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %28) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %28, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %544 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !20
  %545 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %544)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %28) #6
  %546 = shl i32 %545, 10
  %547 = add i32 %546, %157
  %548 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %130, i32 %543, i32 %547, i32 %131) #6, !srcloc !21
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %548) #6, !srcloc !22
  br label %549

549:                                              ; preds = %539, %509
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %73, i32 %70) #6, !srcloc !23
  br i1 %127, label %584, label %550

550:                                              ; preds = %584, %549
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %53) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %53, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %53) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %551 = add i32 %232, %133
  %552 = or disjoint i32 %203, 4
  %553 = getelementptr i16, ptr %134, i32 %234
  %554 = getelementptr i16, ptr %553, i32 %203
  %555 = or disjoint i32 %234, %552
  %556 = getelementptr inbounds nuw i16, ptr %134, i32 %555
  %557 = add i32 %203, 16
  %558 = or disjoint i32 %557, %234
  %559 = getelementptr inbounds nuw i16, ptr %134, i32 %558
  %560 = or disjoint i32 %558, 4
  %561 = getelementptr inbounds nuw i16, ptr %134, i32 %560
  %562 = shl i32 %232, 9
  %563 = getelementptr i8, ptr %89, i32 %562
  %564 = getelementptr float, ptr %563, i32 %202
  %565 = shl i32 %551, 7
  %566 = getelementptr float, ptr %89, i32 %565
  %567 = getelementptr inbounds nuw float, ptr %125, i32 %551
  %568 = add i32 %551, 2
  %569 = shl i32 %568, 7
  %570 = getelementptr float, ptr %89, i32 %569
  %571 = getelementptr inbounds nuw float, ptr %125, i32 %568
  %572 = or disjoint i32 %565, 2
  %573 = getelementptr float, ptr %89, i32 %572
  %574 = or disjoint i32 %569, 2
  %575 = getelementptr float, ptr %89, i32 %574
  %576 = or disjoint i32 %565, 4
  %577 = getelementptr float, ptr %89, i32 %576
  %578 = or disjoint i32 %569, 4
  %579 = getelementptr float, ptr %89, i32 %578
  %580 = or disjoint i32 %565, 6
  %581 = getelementptr float, ptr %89, i32 %580
  %582 = or disjoint i32 %569, 6
  %583 = getelementptr float, ptr %89, i32 %582
  br label %593

584:                                              ; preds = %549, %584
  %585 = phi i32 [ %590, %584 ], [ %64, %549 ]
  %586 = getelementptr inbounds nuw float, ptr %126, i32 %585
  %587 = load float, ptr %586, align 4, !tbaa !24
  %588 = fptrunc contract float %587 to half
  %589 = getelementptr inbounds nuw half, ptr %132, i32 %585
  store half %588, ptr %589, align 2, !tbaa !34
  %590 = add i32 %585, %66
  %591 = icmp ult i32 %590, 128
  br i1 %591, label %584, label %550, !llvm.loop !46

592:                                              ; preds = %624
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %56) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %56, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %56) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br i1 %93, label %670, label %680

593:                                              ; preds = %550, %624
  %594 = phi i32 [ 0, %550 ], [ %647, %624 ]
  %595 = or disjoint i32 %202, %594
  %596 = getelementptr float, ptr %566, i32 %595
  %597 = load float, ptr %596, align 4, !tbaa !24
  %598 = load float, ptr %567, align 4, !tbaa !24
  %599 = fmul contract float %597, %598
  %600 = getelementptr float, ptr %570, i32 %595
  %601 = load float, ptr %600, align 4, !tbaa !24
  %602 = load float, ptr %571, align 4, !tbaa !24
  %603 = fmul contract float %601, %602
  %604 = getelementptr float, ptr %573, i32 %595
  %605 = load float, ptr %604, align 4, !tbaa !24
  %606 = fmul contract float %605, %598
  %607 = getelementptr float, ptr %575, i32 %595
  %608 = load float, ptr %607, align 4, !tbaa !24
  %609 = fmul contract float %608, %602
  %610 = getelementptr float, ptr %577, i32 %595
  %611 = load float, ptr %610, align 4, !tbaa !24
  %612 = fmul contract float %611, %598
  %613 = getelementptr float, ptr %579, i32 %595
  %614 = load float, ptr %613, align 4, !tbaa !24
  %615 = fmul contract float %614, %602
  %616 = getelementptr float, ptr %581, i32 %595
  %617 = load float, ptr %616, align 4, !tbaa !24
  %618 = fmul contract float %617, %598
  %619 = getelementptr float, ptr %583, i32 %595
  %620 = load float, ptr %619, align 4, !tbaa !24
  %621 = fmul contract float %620, %602
  br i1 %117, label %622, label %624

622:                                              ; preds = %593
  %623 = getelementptr inbounds nuw half, ptr %112, i32 %594
  br label %649

624:                                              ; preds = %649, %593
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %54) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %54, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %54) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %625 = load float, ptr %554, align 4, !tbaa !24
  %626 = load float, ptr %556, align 4, !tbaa !24
  %627 = load float, ptr %559, align 4, !tbaa !24
  %628 = load float, ptr %561, align 4, !tbaa !24
  %629 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %625, float %626, float %627, float %628, i32 %251, float %599, float %603, float %606, float %609, float %612, float %615, float %618, float %621) #6, !srcloc !37
  %630 = extractvalue { float, float, float, float, float, float, float, float } %629, 0
  %631 = extractvalue { float, float, float, float, float, float, float, float } %629, 1
  %632 = extractvalue { float, float, float, float, float, float, float, float } %629, 2
  %633 = extractvalue { float, float, float, float, float, float, float, float } %629, 3
  %634 = extractvalue { float, float, float, float, float, float, float, float } %629, 4
  %635 = extractvalue { float, float, float, float, float, float, float, float } %629, 5
  %636 = extractvalue { float, float, float, float, float, float, float, float } %629, 6
  %637 = extractvalue { float, float, float, float, float, float, float, float } %629, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %55) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %55, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %55) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %638 = or disjoint i32 %594, %119
  %639 = getelementptr float, ptr %564, i32 %638
  store float %630, ptr %639, align 4, !tbaa !24
  %640 = getelementptr inbounds nuw i8, ptr %639, i32 1024
  store float %631, ptr %640, align 4, !tbaa !24
  %641 = getelementptr inbounds nuw i8, ptr %639, i32 8
  store float %632, ptr %641, align 4, !tbaa !24
  %642 = getelementptr inbounds nuw i8, ptr %639, i32 1032
  store float %633, ptr %642, align 4, !tbaa !24
  %643 = getelementptr inbounds nuw i8, ptr %639, i32 16
  store float %634, ptr %643, align 4, !tbaa !24
  %644 = getelementptr inbounds nuw i8, ptr %639, i32 1040
  store float %635, ptr %644, align 4, !tbaa !24
  %645 = getelementptr inbounds nuw i8, ptr %639, i32 24
  store float %636, ptr %645, align 4, !tbaa !24
  %646 = getelementptr inbounds nuw i8, ptr %639, i32 1048
  store float %637, ptr %646, align 4, !tbaa !24
  %647 = add nuw nsw i32 %594, 8
  %648 = icmp samesign ult i32 %594, 120
  br i1 %648, label %593, label %592, !llvm.loop !47

649:                                              ; preds = %622, %649
  %650 = phi i32 [ %667, %649 ], [ %64, %622 ]
  %651 = lshr i32 %650, 3
  %652 = shl nuw nsw i32 %651, 7
  %653 = and i32 %650, 7
  %654 = or disjoint i32 %652, %653
  %655 = getelementptr inbounds nuw half, ptr %623, i32 %654
  %656 = load i16, ptr %655, align 2, !tbaa !39
  %657 = and i32 %651, 4
  %658 = and i32 %651, 3
  %659 = lshr i32 %653, 1
  %660 = or disjoint i32 %657, %659
  %661 = shl nuw nsw i32 %660, 3
  %662 = shl nuw nsw i32 %650, 2
  %663 = and i32 %662, 4
  %664 = or disjoint i32 %661, %663
  %665 = or disjoint i32 %664, %658
  %666 = getelementptr inbounds nuw i16, ptr %116, i32 %665
  store i16 %656, ptr %666, align 2, !tbaa !39
  %667 = add i32 %650, %66
  %668 = icmp ult i32 %667, 64
  br i1 %668, label %649, label %624, !llvm.loop !48

669:                                              ; preds = %670
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %57) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %57, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %57) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br label %682

670:                                              ; preds = %592, %670
  %671 = phi i32 [ %678, %670 ], [ %64, %592 ]
  %672 = getelementptr inbounds nuw float, ptr %92, i32 %671
  %673 = load float, ptr %672, align 4, !tbaa !24
  %674 = getelementptr inbounds nuw float, ptr %124, i32 %671
  %675 = load float, ptr %674, align 4, !tbaa !24
  %676 = call contract float @llvm.maxnum.f32(float %673, float %675)
  %677 = getelementptr inbounds nuw float, ptr %135, i32 %671
  store float %676, ptr %677, align 4, !tbaa !24
  %678 = add i32 %671, %66
  %679 = icmp ult i32 %678, 16
  br i1 %679, label %670, label %669, !llvm.loop !49

680:                                              ; preds = %592
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %57) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %57, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %57) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br label %681

681:                                              ; preds = %682, %680
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %23) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %23) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %58) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %58, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %58) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br i1 %93, label %696, label %703

682:                                              ; preds = %669, %682
  %683 = phi i32 [ %693, %682 ], [ %64, %669 ]
  %684 = getelementptr inbounds nuw float, ptr %125, i32 %683
  %685 = load float, ptr %684, align 4, !tbaa !24
  %686 = getelementptr inbounds nuw float, ptr %100, i32 %683
  %687 = load float, ptr %686, align 4, !tbaa !24
  %688 = fmul contract float %685, %687
  %689 = getelementptr inbounds nuw float, ptr %128, i32 %683
  %690 = load float, ptr %689, align 4, !tbaa !24
  %691 = fadd contract float %688, %690
  %692 = getelementptr inbounds nuw float, ptr %136, i32 %683
  store float %691, ptr %692, align 4, !tbaa !24
  %693 = add i32 %683, %66
  %694 = icmp ult i32 %693, 16
  br i1 %694, label %682, label %681, !llvm.loop !50

695:                                              ; preds = %696
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %59) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %59, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %59) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br label %706

696:                                              ; preds = %681, %696
  %697 = phi i32 [ %701, %696 ], [ %64, %681 ]
  %698 = getelementptr inbounds nuw float, ptr %135, i32 %697
  %699 = load float, ptr %698, align 4, !tbaa !24
  %700 = getelementptr inbounds nuw float, ptr %92, i32 %697
  store float %699, ptr %700, align 4, !tbaa !24
  %701 = add i32 %697, %66
  %702 = icmp ult i32 %701, 16
  br i1 %702, label %696, label %695, !llvm.loop !51

703:                                              ; preds = %681
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %59) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %59, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %59) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br label %704

704:                                              ; preds = %706, %703
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %25) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %25, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %25) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %60) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %60, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %60) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %705 = add nuw nsw i32 %157, 8
  br label %156, !llvm.loop !52

706:                                              ; preds = %695, %706
  %707 = phi i32 [ %711, %706 ], [ %64, %695 ]
  %708 = getelementptr inbounds nuw float, ptr %136, i32 %707
  %709 = load float, ptr %708, align 4, !tbaa !24
  %710 = getelementptr inbounds nuw float, ptr %100, i32 %707
  store float %709, ptr %710, align 4, !tbaa !24
  %711 = add i32 %707, %66
  %712 = icmp ult i32 %711, 16
  br i1 %712, label %706, label %704, !llvm.loop !53

713:                                              ; preds = %740, %162
  ret void

714:                                              ; preds = %163, %740
  %715 = phi i32 [ %64, %163 ], [ %741, %740 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #6
  %716 = lshr i32 %715, 7
  %717 = or disjoint i32 %716, %109
  %718 = icmp slt i32 %717, 1024
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #6
  %719 = and i32 %715, 127
  %720 = or disjoint i32 %166, %719
  %721 = icmp slt i32 %720, 128
  %722 = and i1 %718, %721
  br i1 %722, label %723, label %740

723:                                              ; preds = %714
  %724 = getelementptr inbounds nuw float, ptr %89, i32 %715
  %725 = load float, ptr %724, align 4, !tbaa !24
  %726 = getelementptr inbounds nuw float, ptr %100, i32 %716
  %727 = load float, ptr %726, align 4, !tbaa !24
  %728 = fdiv contract float %725, %727
  %729 = load i64, ptr %167, align 8, !tbaa !54
  %730 = trunc i64 %729 to i32
  %731 = inttoptr i32 %730 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %29) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %29, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %732 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !20
  %733 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %732)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %29) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %37) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %37, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %37) #6
  %734 = and i32 %715, 1920
  %735 = or disjoint i32 %734, %168
  %736 = shl i32 %733, 19
  %737 = getelementptr i8, ptr %731, i32 %736
  %738 = getelementptr float, ptr %737, i32 %735
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #6
  %739 = getelementptr inbounds float, ptr %738, i32 %720
  store float %728, ptr %739, align 4, !tbaa !24
  br label %740

740:                                              ; preds = %714, %723
  %741 = add i32 %715, %66
  %742 = icmp ult i32 %741, 2048
  br i1 %742, label %714, label %713, !llvm.loop !55
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.var.annotation.p0.p0(ptr, ptr, ptr, i32, ptr) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.maxnum.f32(float, float) #3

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
!12 = !{i64 2147662086}
!13 = !{i64 2147663240}
!14 = !{i64 2149233556}
!15 = !{i64 2147665103}
!16 = !{i64 2147664482}
!17 = !{i64 2147664896}
!18 = !{i64 66308}
!19 = !{i64 2147662619}
!20 = !{i64 2147662826}
!21 = !{i64 2147661608}
!22 = !{i64 2149214531, i64 2149214563}
!23 = !{i64 50636}
!24 = !{!25, !25, i64 0}
!25 = !{!"float", !10, i64 0}
!26 = distinct !{!26, !27}
!27 = !{!"llvm.loop.mustprogress"}
!28 = distinct !{!28, !27}
!29 = distinct !{!29, !27}
!30 = !{i64 2147663033}
!31 = !{!32, !33, i64 8}
!32 = !{!"_ZTS10KernelArgs", !33, i64 0, !33, i64 8, !33, i64 16, !33, i64 24}
!33 = !{!"long long", !10, i64 0}
!34 = !{!35, !35, i64 0}
!35 = !{!"_Float16", !10, i64 0}
!36 = distinct !{!36, !27}
!37 = !{i64 1274394}
!38 = distinct !{!38, !27}
!39 = !{!40, !40, i64 0}
!40 = !{!"short", !10, i64 0}
!41 = distinct !{!41, !27}
!42 = distinct !{!42, !27}
!43 = distinct !{!43, !27}
!44 = distinct !{!44, !27}
!45 = distinct !{!45, !27}
!46 = distinct !{!46, !27}
!47 = distinct !{!47, !27}
!48 = distinct !{!48, !27}
!49 = distinct !{!49, !27}
!50 = distinct !{!50, !27}
!51 = distinct !{!51, !27}
!52 = distinct !{!52, !27}
!53 = distinct !{!53, !27}
!54 = !{!32, !33, i64 24}
!55 = distinct !{!55, !27}
