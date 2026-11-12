; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645545/compile/compile_4fq8k9vt/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645545/compile/compile_4fq8k9vt/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645545/compile/compile_4fq8k9vt/kernel.cpp\00", section "llvm.metadata"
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
  %84 = mul i32 %83, 17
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
  %111 = icmp slt i32 %110, 17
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

156:                                              ; preds = %706, %106
  %157 = phi i32 [ 0, %106 ], [ %707, %706 ]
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
  %160 = phi i32 [ %110, %158 ], [ 17, %156 ]
  %161 = icmp slt i32 %157, %160
  br i1 %161, label %168, label %162

162:                                              ; preds = %159
  br i1 %90, label %163, label %715

163:                                              ; preds = %162
  %164 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #5, !srcloc !30
  %165 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %164)
  %166 = shl i32 %165, 7
  %167 = getelementptr inbounds nuw i8, ptr %63, i32 24
  br label %716

168:                                              ; preds = %159
  br i1 %113, label %170, label %169

169:                                              ; preds = %188, %168
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %44) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %44, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %44) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br label %193

170:                                              ; preds = %168, %188
  %171 = phi i32 [ %191, %188 ], [ %64, %168 ]
  %172 = and i32 %171, 7
  %173 = or disjoint i32 %172, %157
  %174 = icmp samesign ult i32 %173, 17
  br i1 %174, label %175, label %188

175:                                              ; preds = %170
  %176 = lshr i32 %171, 3
  %177 = load i64, ptr %114, align 8, !tbaa !31
  %178 = trunc i64 %177 to i32
  %179 = inttoptr i32 %178 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %27) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %27, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %180 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !20
  %181 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %180)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %27) #6
  %182 = mul i32 %181, 17
  %183 = add i32 %182, %173
  %184 = shl i32 %183, 8
  %185 = getelementptr inbounds i8, ptr %179, i32 %184
  %186 = getelementptr inbounds nuw half, ptr %185, i32 %176
  %187 = load half, ptr %186, align 2, !tbaa !34
  br label %188

188:                                              ; preds = %170, %175
  %189 = phi half [ %187, %175 ], [ 0xH0000, %170 ]
  %190 = getelementptr inbounds nuw half, ptr %112, i32 %171
  store half %189, ptr %190, align 2, !tbaa !34
  %191 = add i32 %171, %66
  %192 = icmp ult i32 %191, 1024
  br i1 %192, label %170, label %169, !llvm.loop !36

193:                                              ; preds = %169, %231
  %194 = phi float [ 0.000000e+00, %169 ], [ %263, %231 ]
  %195 = phi float [ 0.000000e+00, %169 ], [ %262, %231 ]
  %196 = phi float [ 0.000000e+00, %169 ], [ %261, %231 ]
  %197 = phi float [ 0.000000e+00, %169 ], [ %260, %231 ]
  %198 = phi float [ 0.000000e+00, %169 ], [ %259, %231 ]
  %199 = phi float [ 0.000000e+00, %169 ], [ %258, %231 ]
  %200 = phi float [ 0.000000e+00, %169 ], [ %257, %231 ]
  %201 = phi i32 [ 0, %169 ], [ %264, %231 ]
  %202 = phi float [ 0.000000e+00, %169 ], [ %256, %231 ]
  br i1 %117, label %266, label %231

203:                                              ; preds = %231
  %204 = and i32 %234, 1
  %205 = shl i32 %235, 3
  %206 = getelementptr inbounds nuw float, ptr %123, i32 %205
  %207 = getelementptr inbounds nuw float, ptr %206, i32 %204
  store float %256, ptr %207, align 4, !tbaa !24
  %208 = getelementptr inbounds nuw i8, ptr %207, i32 64
  store float %257, ptr %208, align 4, !tbaa !24
  %209 = getelementptr inbounds nuw i8, ptr %207, i32 8
  store float %258, ptr %209, align 4, !tbaa !24
  %210 = getelementptr inbounds nuw i8, ptr %207, i32 72
  store float %259, ptr %210, align 4, !tbaa !24
  %211 = getelementptr inbounds nuw i8, ptr %207, i32 16
  store float %260, ptr %211, align 4, !tbaa !24
  %212 = getelementptr inbounds nuw i8, ptr %207, i32 80
  store float %261, ptr %212, align 4, !tbaa !24
  %213 = getelementptr inbounds nuw i8, ptr %207, i32 24
  store float %262, ptr %213, align 4, !tbaa !24
  %214 = getelementptr inbounds nuw i8, ptr %207, i32 88
  store float %263, ptr %214, align 4, !tbaa !24
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br i1 %93, label %215, label %373

215:                                              ; preds = %203
  %216 = icmp samesign ult i32 %157, 17
  %217 = or disjoint i32 %157, 1
  %218 = icmp samesign ult i32 %217, 17
  %219 = or disjoint i32 %157, 2
  %220 = icmp samesign ult i32 %219, 17
  %221 = or disjoint i32 %157, 3
  %222 = icmp samesign ult i32 %221, 17
  %223 = or disjoint i32 %157, 4
  %224 = icmp samesign ult i32 %223, 17
  %225 = or disjoint i32 %157, 5
  %226 = icmp samesign ult i32 %225, 17
  %227 = or disjoint i32 %157, 6
  %228 = icmp samesign ult i32 %227, 17
  %229 = or disjoint i32 %157, 7
  %230 = icmp samesign ult i32 %229, 17
  br label %288

231:                                              ; preds = %266, %193
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %45) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %45, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %45) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %232 = or disjoint i32 %201, %119
  %233 = getelementptr inbounds nuw half, ptr %68, i32 %232
  %234 = call i32 asm "csrr $0, $1", "=r,i"(i32 3264) #5
  %235 = lshr i32 %234, 1
  %236 = shl i32 %234, 1
  %237 = and i32 %236, 2
  %238 = shl i32 %235, 7
  %239 = getelementptr i16, ptr %233, i32 %237
  %240 = getelementptr i16, ptr %239, i32 %238
  %241 = load float, ptr %240, align 4, !tbaa !24
  %242 = or disjoint i32 %237, %238
  %243 = or disjoint i32 %242, 4
  %244 = getelementptr inbounds nuw i16, ptr %233, i32 %243
  %245 = load float, ptr %244, align 4, !tbaa !24
  %246 = add i32 %238, 256
  %247 = or disjoint i32 %246, %237
  %248 = getelementptr inbounds nuw i16, ptr %233, i32 %247
  %249 = load float, ptr %248, align 4, !tbaa !24
  %250 = or disjoint i32 %247, 4
  %251 = getelementptr inbounds nuw i16, ptr %233, i32 %250
  %252 = load float, ptr %251, align 4, !tbaa !24
  %253 = call i32 asm "csrr $0, $1", "=r,i"(i32 4035) #5
  %254 = sub i32 %120, %253
  %255 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %241, float %245, float %249, float %252, i32 %254, float %202, float %200, float %199, float %198, float %197, float %196, float %195, float %194) #6, !srcloc !37
  %256 = extractvalue { float, float, float, float, float, float, float, float } %255, 0
  %257 = extractvalue { float, float, float, float, float, float, float, float } %255, 1
  %258 = extractvalue { float, float, float, float, float, float, float, float } %255, 2
  %259 = extractvalue { float, float, float, float, float, float, float, float } %255, 3
  %260 = extractvalue { float, float, float, float, float, float, float, float } %255, 4
  %261 = extractvalue { float, float, float, float, float, float, float, float } %255, 5
  %262 = extractvalue { float, float, float, float, float, float, float, float } %255, 6
  %263 = extractvalue { float, float, float, float, float, float, float, float } %255, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %46) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %46, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %46) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %264 = add nuw nsw i32 %201, 8
  %265 = icmp samesign ult i32 %201, 120
  br i1 %265, label %193, label %203, !llvm.loop !38

266:                                              ; preds = %193, %266
  %267 = phi i32 [ %285, %266 ], [ %64, %193 ]
  %268 = lshr i32 %267, 3
  %269 = or disjoint i32 %268, %201
  %270 = shl nuw nsw i32 %269, 3
  %271 = and i32 %267, 7
  %272 = or disjoint i32 %270, %271
  %273 = getelementptr inbounds nuw half, ptr %112, i32 %272
  %274 = load i16, ptr %273, align 2, !tbaa !39
  %275 = and i32 %268, 4
  %276 = and i32 %268, 3
  %277 = lshr i32 %271, 1
  %278 = or disjoint i32 %275, %277
  %279 = shl nuw nsw i32 %278, 3
  %280 = shl nuw nsw i32 %267, 2
  %281 = and i32 %280, 4
  %282 = or disjoint i32 %279, %281
  %283 = or disjoint i32 %282, %276
  %284 = getelementptr inbounds nuw i16, ptr %116, i32 %283
  store i16 %274, ptr %284, align 2, !tbaa !39
  %285 = add i32 %267, %66
  %286 = icmp ult i32 %285, 64
  br i1 %286, label %266, label %231, !llvm.loop !41

287:                                              ; preds = %367
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %48) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %48, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %48) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br label %375

288:                                              ; preds = %215, %367
  %289 = phi i32 [ %64, %215 ], [ %371, %367 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %33) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %33, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %33) #6
  %290 = or disjoint i32 %289, %109
  %291 = icmp sle i32 %157, %290
  %292 = and i1 %216, %291
  br i1 %292, label %293, label %298

293:                                              ; preds = %288
  %294 = shl nuw nsw i32 %289, 5
  %295 = getelementptr inbounds nuw i8, ptr %115, i32 %294
  %296 = load float, ptr %295, align 4, !tbaa !24
  %297 = fmul contract float %296, 0x3FB6A09E60000000
  br label %298

298:                                              ; preds = %288, %293
  %299 = phi contract float [ %297, %293 ], [ 0xFFF0000000000000, %288 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %300 = icmp slt i32 %157, %290
  %301 = and i1 %300, %218
  br i1 %301, label %302, label %307

302:                                              ; preds = %298
  %303 = shl nuw nsw i32 %289, 5
  %304 = getelementptr inbounds nuw i8, ptr %137, i32 %303
  %305 = load float, ptr %304, align 4, !tbaa !24
  %306 = fmul contract float %305, 0x3FB6A09E60000000
  br label %307

307:                                              ; preds = %298, %302
  %308 = phi contract float [ %306, %302 ], [ 0xFFF0000000000000, %298 ]
  %309 = call contract float @llvm.maxnum.f32(float %299, float %308)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %310 = icmp sle i32 %219, %290
  %311 = and i1 %310, %220
  br i1 %311, label %312, label %317

312:                                              ; preds = %307
  %313 = shl nuw nsw i32 %289, 5
  %314 = getelementptr inbounds nuw i8, ptr %138, i32 %313
  %315 = load float, ptr %314, align 4, !tbaa !24
  %316 = fmul contract float %315, 0x3FB6A09E60000000
  br label %317

317:                                              ; preds = %312, %307
  %318 = phi contract float [ %316, %312 ], [ 0xFFF0000000000000, %307 ]
  %319 = call contract float @llvm.maxnum.f32(float %309, float %318)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %320 = icmp sle i32 %221, %290
  %321 = and i1 %320, %222
  br i1 %321, label %322, label %327

322:                                              ; preds = %317
  %323 = shl nuw nsw i32 %289, 5
  %324 = getelementptr inbounds nuw i8, ptr %139, i32 %323
  %325 = load float, ptr %324, align 4, !tbaa !24
  %326 = fmul contract float %325, 0x3FB6A09E60000000
  br label %327

327:                                              ; preds = %322, %317
  %328 = phi contract float [ %326, %322 ], [ 0xFFF0000000000000, %317 ]
  %329 = call contract float @llvm.maxnum.f32(float %319, float %328)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %330 = icmp sle i32 %223, %290
  %331 = and i1 %330, %224
  br i1 %331, label %332, label %337

332:                                              ; preds = %327
  %333 = shl nuw nsw i32 %289, 5
  %334 = getelementptr inbounds nuw i8, ptr %140, i32 %333
  %335 = load float, ptr %334, align 4, !tbaa !24
  %336 = fmul contract float %335, 0x3FB6A09E60000000
  br label %337

337:                                              ; preds = %332, %327
  %338 = phi contract float [ %336, %332 ], [ 0xFFF0000000000000, %327 ]
  %339 = call contract float @llvm.maxnum.f32(float %329, float %338)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %340 = icmp sle i32 %225, %290
  %341 = and i1 %340, %226
  br i1 %341, label %342, label %347

342:                                              ; preds = %337
  %343 = shl nuw nsw i32 %289, 5
  %344 = getelementptr inbounds nuw i8, ptr %141, i32 %343
  %345 = load float, ptr %344, align 4, !tbaa !24
  %346 = fmul contract float %345, 0x3FB6A09E60000000
  br label %347

347:                                              ; preds = %342, %337
  %348 = phi contract float [ %346, %342 ], [ 0xFFF0000000000000, %337 ]
  %349 = call contract float @llvm.maxnum.f32(float %339, float %348)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %350 = icmp sle i32 %227, %290
  %351 = and i1 %350, %228
  br i1 %351, label %352, label %357

352:                                              ; preds = %347
  %353 = shl nuw nsw i32 %289, 5
  %354 = getelementptr inbounds nuw i8, ptr %142, i32 %353
  %355 = load float, ptr %354, align 4, !tbaa !24
  %356 = fmul contract float %355, 0x3FB6A09E60000000
  br label %357

357:                                              ; preds = %352, %347
  %358 = phi contract float [ %356, %352 ], [ 0xFFF0000000000000, %347 ]
  %359 = call contract float @llvm.maxnum.f32(float %349, float %358)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %360 = icmp sle i32 %229, %290
  %361 = and i1 %360, %230
  br i1 %361, label %362, label %367

362:                                              ; preds = %357
  %363 = shl nuw nsw i32 %289, 5
  %364 = getelementptr inbounds nuw i8, ptr %143, i32 %363
  %365 = load float, ptr %364, align 4, !tbaa !24
  %366 = fmul contract float %365, 0x3FB6A09E60000000
  br label %367

367:                                              ; preds = %362, %357
  %368 = phi contract float [ %366, %362 ], [ 0xFFF0000000000000, %357 ]
  %369 = call contract float @llvm.maxnum.f32(float %359, float %368)
  %370 = getelementptr inbounds nuw float, ptr %124, i32 %289
  store float %369, ptr %370, align 4, !tbaa !24
  %371 = add i32 %289, %66
  %372 = icmp ult i32 %371, 16
  br i1 %372, label %288, label %287, !llvm.loop !42

373:                                              ; preds = %203
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %48) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %48, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %48) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br label %374

374:                                              ; preds = %431, %373
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %49) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %49, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %49) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br i1 %127, label %437, label %436

375:                                              ; preds = %287, %431
  %376 = phi i32 [ %434, %431 ], [ %64, %287 ]
  %377 = getelementptr inbounds nuw float, ptr %92, i32 %376
  %378 = load float, ptr %377, align 4, !tbaa !24
  %379 = getelementptr inbounds nuw float, ptr %124, i32 %376
  %380 = load float, ptr %379, align 4, !tbaa !24
  %381 = call contract float @llvm.maxnum.f32(float %378, float %380)
  %382 = fsub contract float %378, %381
  %383 = fcmp uno float %382, 0.000000e+00
  br i1 %383, label %431, label %384

384:                                              ; preds = %375
  %385 = fcmp contract ogt float %382, 0x40562E4300000000
  br i1 %385, label %431, label %386

386:                                              ; preds = %384
  %387 = fcmp contract olt float %382, 0xC059FE36A0000000
  br i1 %387, label %431, label %388

388:                                              ; preds = %386
  %389 = fmul contract float %382, 0x3FF7154760000000
  %390 = fcmp contract oge float %389, 0.000000e+00
  %391 = select contract i1 %390, float 5.000000e-01, float -5.000000e-01
  %392 = fadd contract float %389, %391
  %393 = fptosi float %392 to i32
  %394 = sitofp i32 %393 to float
  %395 = fmul contract float %394, 0x3FE62E4000000000
  %396 = fsub contract float %382, %395
  %397 = fmul contract float %394, 0x3EB7F7D1C0000000
  %398 = fsub contract float %396, %397
  %399 = fmul contract float %398, 0x3EFA01A020000000
  %400 = fadd contract float %399, 0x3F2A01A020000000
  %401 = fmul contract float %398, %400
  %402 = fadd contract float %401, 0x3F56C16C20000000
  %403 = fmul contract float %398, %402
  %404 = fadd contract float %403, 0x3F81111120000000
  %405 = fmul contract float %398, %404
  %406 = fadd contract float %405, 0x3FA5555560000000
  %407 = fmul contract float %398, %406
  %408 = fadd contract float %407, 0x3FC5555560000000
  %409 = fmul contract float %398, %408
  %410 = fadd contract float %409, 5.000000e-01
  %411 = fmul contract float %398, %410
  %412 = fadd contract float %411, 1.000000e+00
  %413 = fmul contract float %398, %412
  %414 = fadd contract float %413, 1.000000e+00
  %415 = icmp sgt i32 %393, 127
  br i1 %415, label %416, label %419

416:                                              ; preds = %388
  %417 = fmul contract float %414, 0x47E0000000000000
  %418 = fmul contract float %417, 2.000000e+00
  br label %431

419:                                              ; preds = %388
  %420 = icmp slt i32 %393, -126
  %421 = shl i32 %393, 23
  br i1 %420, label %422, label %427

422:                                              ; preds = %419
  %423 = add i32 %421, 1266679808
  %424 = bitcast i32 %423 to float
  %425 = fmul contract float %414, %424
  %426 = fmul contract float %425, 0x3E70000000000000
  br label %431

427:                                              ; preds = %419
  %428 = add nsw i32 %421, 1065353216
  %429 = bitcast i32 %428 to float
  %430 = fmul contract float %414, %429
  br label %431

431:                                              ; preds = %375, %384, %386, %416, %422, %427
  %432 = phi float [ %382, %375 ], [ 0x7FF0000000000000, %384 ], [ 0.000000e+00, %386 ], [ %418, %416 ], [ %426, %422 ], [ %430, %427 ]
  %433 = getelementptr inbounds nuw float, ptr %125, i32 %376
  store float %432, ptr %433, align 4, !tbaa !24
  %434 = add i32 %376, %66
  %435 = icmp ult i32 %434, 16
  br i1 %435, label %375, label %374, !llvm.loop !43

436:                                              ; preds = %506, %374
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %50) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %50, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %50) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br i1 %93, label %512, label %511

437:                                              ; preds = %374, %506
  %438 = phi i32 [ %509, %506 ], [ %64, %374 ]
  %439 = and i32 %438, 7
  %440 = or disjoint i32 %439, %157
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %35) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %35, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %35) #6
  %441 = lshr i32 %438, 3
  %442 = or disjoint i32 %441, %109
  %443 = icmp sle i32 %440, %442
  %444 = icmp samesign ult i32 %440, 17
  %445 = and i1 %443, %444
  br i1 %445, label %446, label %450

446:                                              ; preds = %437
  %447 = getelementptr inbounds nuw float, ptr %115, i32 %438
  %448 = load float, ptr %447, align 4, !tbaa !24
  %449 = fmul contract float %448, 0x3FB6A09E60000000
  br label %450

450:                                              ; preds = %437, %446
  %451 = phi contract float [ %449, %446 ], [ 0xFFF0000000000000, %437 ]
  %452 = getelementptr inbounds nuw float, ptr %92, i32 %441
  %453 = load float, ptr %452, align 4, !tbaa !24
  %454 = getelementptr inbounds nuw float, ptr %124, i32 %441
  %455 = load float, ptr %454, align 4, !tbaa !24
  %456 = call contract float @llvm.maxnum.f32(float %453, float %455)
  %457 = fsub contract float %451, %456
  %458 = fcmp uno float %457, 0.000000e+00
  br i1 %458, label %506, label %459

459:                                              ; preds = %450
  %460 = fcmp contract ogt float %457, 0x40562E4300000000
  br i1 %460, label %506, label %461

461:                                              ; preds = %459
  %462 = fcmp contract olt float %457, 0xC059FE36A0000000
  br i1 %462, label %506, label %463

463:                                              ; preds = %461
  %464 = fmul contract float %457, 0x3FF7154760000000
  %465 = fcmp contract oge float %464, 0.000000e+00
  %466 = select contract i1 %465, float 5.000000e-01, float -5.000000e-01
  %467 = fadd contract float %464, %466
  %468 = fptosi float %467 to i32
  %469 = sitofp i32 %468 to float
  %470 = fmul contract float %469, 0x3FE62E4000000000
  %471 = fsub contract float %457, %470
  %472 = fmul contract float %469, 0x3EB7F7D1C0000000
  %473 = fsub contract float %471, %472
  %474 = fmul contract float %473, 0x3EFA01A020000000
  %475 = fadd contract float %474, 0x3F2A01A020000000
  %476 = fmul contract float %473, %475
  %477 = fadd contract float %476, 0x3F56C16C20000000
  %478 = fmul contract float %473, %477
  %479 = fadd contract float %478, 0x3F81111120000000
  %480 = fmul contract float %473, %479
  %481 = fadd contract float %480, 0x3FA5555560000000
  %482 = fmul contract float %473, %481
  %483 = fadd contract float %482, 0x3FC5555560000000
  %484 = fmul contract float %473, %483
  %485 = fadd contract float %484, 5.000000e-01
  %486 = fmul contract float %473, %485
  %487 = fadd contract float %486, 1.000000e+00
  %488 = fmul contract float %473, %487
  %489 = fadd contract float %488, 1.000000e+00
  %490 = icmp sgt i32 %468, 127
  br i1 %490, label %491, label %494

491:                                              ; preds = %463
  %492 = fmul contract float %489, 0x47E0000000000000
  %493 = fmul contract float %492, 2.000000e+00
  br label %506

494:                                              ; preds = %463
  %495 = icmp slt i32 %468, -126
  %496 = shl i32 %468, 23
  br i1 %495, label %497, label %502

497:                                              ; preds = %494
  %498 = add i32 %496, 1266679808
  %499 = bitcast i32 %498 to float
  %500 = fmul contract float %489, %499
  %501 = fmul contract float %500, 0x3E70000000000000
  br label %506

502:                                              ; preds = %494
  %503 = add nsw i32 %496, 1065353216
  %504 = bitcast i32 %503 to float
  %505 = fmul contract float %489, %504
  br label %506

506:                                              ; preds = %450, %459, %461, %491, %497, %502
  %507 = phi float [ %457, %450 ], [ 0x7FF0000000000000, %459 ], [ 0.000000e+00, %461 ], [ %493, %491 ], [ %501, %497 ], [ %505, %502 ]
  %508 = getelementptr inbounds nuw float, ptr %126, i32 %438
  store float %507, ptr %508, align 4, !tbaa !24
  %509 = add i32 %438, %66
  %510 = icmp ult i32 %509, 128
  br i1 %510, label %437, label %436, !llvm.loop !44

511:                                              ; preds = %512, %436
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
  br i1 %76, label %541, label %551

512:                                              ; preds = %436, %512
  %513 = phi i32 [ %539, %512 ], [ %64, %436 ]
  %514 = shl nuw nsw i32 %513, 5
  %515 = getelementptr inbounds nuw i8, ptr %126, i32 %514
  %516 = load float, ptr %515, align 4, !tbaa !24
  %517 = getelementptr inbounds nuw i8, ptr %144, i32 %514
  %518 = load float, ptr %517, align 4, !tbaa !24
  %519 = fadd contract float %516, %518
  %520 = getelementptr inbounds nuw i8, ptr %145, i32 %514
  %521 = load float, ptr %520, align 4, !tbaa !24
  %522 = fadd contract float %519, %521
  %523 = getelementptr inbounds nuw i8, ptr %146, i32 %514
  %524 = load float, ptr %523, align 4, !tbaa !24
  %525 = fadd contract float %522, %524
  %526 = getelementptr inbounds nuw i8, ptr %147, i32 %514
  %527 = load float, ptr %526, align 4, !tbaa !24
  %528 = fadd contract float %525, %527
  %529 = getelementptr inbounds nuw i8, ptr %148, i32 %514
  %530 = load float, ptr %529, align 4, !tbaa !24
  %531 = fadd contract float %528, %530
  %532 = getelementptr inbounds nuw i8, ptr %149, i32 %514
  %533 = load float, ptr %532, align 4, !tbaa !24
  %534 = fadd contract float %531, %533
  %535 = getelementptr inbounds nuw i8, ptr %150, i32 %514
  %536 = load float, ptr %535, align 4, !tbaa !24
  %537 = fadd contract float %534, %536
  %538 = getelementptr inbounds nuw float, ptr %128, i32 %513
  store float %537, ptr %538, align 4, !tbaa !24
  %539 = add i32 %513, %66
  %540 = icmp ult i32 %539, 16
  br i1 %540, label %512, label %511, !llvm.loop !45

541:                                              ; preds = %511
  %542 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %73, i32 -2147483647) #6, !srcloc !18
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  %543 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #5, !srcloc !30
  %544 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %543)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #6
  %545 = shl i32 %544, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %28) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %28, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %546 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !20
  %547 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %546)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %28) #6
  %548 = mul i32 %547, 17
  %549 = add i32 %548, %157
  %550 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %130, i32 %545, i32 %549, i32 %131) #6, !srcloc !21
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %550) #6, !srcloc !22
  br label %551

551:                                              ; preds = %541, %511
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %73, i32 %70) #6, !srcloc !23
  br i1 %127, label %586, label %552

552:                                              ; preds = %586, %551
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %53) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %53, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %53) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %553 = add i32 %235, %133
  %554 = or disjoint i32 %205, 4
  %555 = getelementptr i16, ptr %134, i32 %237
  %556 = getelementptr i16, ptr %555, i32 %205
  %557 = or disjoint i32 %237, %554
  %558 = getelementptr inbounds nuw i16, ptr %134, i32 %557
  %559 = add i32 %205, 16
  %560 = or disjoint i32 %559, %237
  %561 = getelementptr inbounds nuw i16, ptr %134, i32 %560
  %562 = or disjoint i32 %560, 4
  %563 = getelementptr inbounds nuw i16, ptr %134, i32 %562
  %564 = shl i32 %235, 9
  %565 = getelementptr i8, ptr %89, i32 %564
  %566 = getelementptr float, ptr %565, i32 %204
  %567 = shl i32 %553, 7
  %568 = getelementptr float, ptr %89, i32 %567
  %569 = getelementptr inbounds nuw float, ptr %125, i32 %553
  %570 = add i32 %553, 2
  %571 = shl i32 %570, 7
  %572 = getelementptr float, ptr %89, i32 %571
  %573 = getelementptr inbounds nuw float, ptr %125, i32 %570
  %574 = or disjoint i32 %567, 2
  %575 = getelementptr float, ptr %89, i32 %574
  %576 = or disjoint i32 %571, 2
  %577 = getelementptr float, ptr %89, i32 %576
  %578 = or disjoint i32 %567, 4
  %579 = getelementptr float, ptr %89, i32 %578
  %580 = or disjoint i32 %571, 4
  %581 = getelementptr float, ptr %89, i32 %580
  %582 = or disjoint i32 %567, 6
  %583 = getelementptr float, ptr %89, i32 %582
  %584 = or disjoint i32 %571, 6
  %585 = getelementptr float, ptr %89, i32 %584
  br label %595

586:                                              ; preds = %551, %586
  %587 = phi i32 [ %592, %586 ], [ %64, %551 ]
  %588 = getelementptr inbounds nuw float, ptr %126, i32 %587
  %589 = load float, ptr %588, align 4, !tbaa !24
  %590 = fptrunc contract float %589 to half
  %591 = getelementptr inbounds nuw half, ptr %132, i32 %587
  store half %590, ptr %591, align 2, !tbaa !34
  %592 = add i32 %587, %66
  %593 = icmp ult i32 %592, 128
  br i1 %593, label %586, label %552, !llvm.loop !46

594:                                              ; preds = %626
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %56) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %56, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %56) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br i1 %93, label %672, label %682

595:                                              ; preds = %552, %626
  %596 = phi i32 [ 0, %552 ], [ %649, %626 ]
  %597 = or disjoint i32 %204, %596
  %598 = getelementptr float, ptr %568, i32 %597
  %599 = load float, ptr %598, align 4, !tbaa !24
  %600 = load float, ptr %569, align 4, !tbaa !24
  %601 = fmul contract float %599, %600
  %602 = getelementptr float, ptr %572, i32 %597
  %603 = load float, ptr %602, align 4, !tbaa !24
  %604 = load float, ptr %573, align 4, !tbaa !24
  %605 = fmul contract float %603, %604
  %606 = getelementptr float, ptr %575, i32 %597
  %607 = load float, ptr %606, align 4, !tbaa !24
  %608 = fmul contract float %607, %600
  %609 = getelementptr float, ptr %577, i32 %597
  %610 = load float, ptr %609, align 4, !tbaa !24
  %611 = fmul contract float %610, %604
  %612 = getelementptr float, ptr %579, i32 %597
  %613 = load float, ptr %612, align 4, !tbaa !24
  %614 = fmul contract float %613, %600
  %615 = getelementptr float, ptr %581, i32 %597
  %616 = load float, ptr %615, align 4, !tbaa !24
  %617 = fmul contract float %616, %604
  %618 = getelementptr float, ptr %583, i32 %597
  %619 = load float, ptr %618, align 4, !tbaa !24
  %620 = fmul contract float %619, %600
  %621 = getelementptr float, ptr %585, i32 %597
  %622 = load float, ptr %621, align 4, !tbaa !24
  %623 = fmul contract float %622, %604
  br i1 %117, label %624, label %626

624:                                              ; preds = %595
  %625 = getelementptr inbounds nuw half, ptr %112, i32 %596
  br label %651

626:                                              ; preds = %651, %595
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %54) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %54, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %54) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %627 = load float, ptr %556, align 4, !tbaa !24
  %628 = load float, ptr %558, align 4, !tbaa !24
  %629 = load float, ptr %561, align 4, !tbaa !24
  %630 = load float, ptr %563, align 4, !tbaa !24
  %631 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %627, float %628, float %629, float %630, i32 %254, float %601, float %605, float %608, float %611, float %614, float %617, float %620, float %623) #6, !srcloc !37
  %632 = extractvalue { float, float, float, float, float, float, float, float } %631, 0
  %633 = extractvalue { float, float, float, float, float, float, float, float } %631, 1
  %634 = extractvalue { float, float, float, float, float, float, float, float } %631, 2
  %635 = extractvalue { float, float, float, float, float, float, float, float } %631, 3
  %636 = extractvalue { float, float, float, float, float, float, float, float } %631, 4
  %637 = extractvalue { float, float, float, float, float, float, float, float } %631, 5
  %638 = extractvalue { float, float, float, float, float, float, float, float } %631, 6
  %639 = extractvalue { float, float, float, float, float, float, float, float } %631, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %55) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %55, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %55) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %640 = or disjoint i32 %596, %119
  %641 = getelementptr float, ptr %566, i32 %640
  store float %632, ptr %641, align 4, !tbaa !24
  %642 = getelementptr inbounds nuw i8, ptr %641, i32 1024
  store float %633, ptr %642, align 4, !tbaa !24
  %643 = getelementptr inbounds nuw i8, ptr %641, i32 8
  store float %634, ptr %643, align 4, !tbaa !24
  %644 = getelementptr inbounds nuw i8, ptr %641, i32 1032
  store float %635, ptr %644, align 4, !tbaa !24
  %645 = getelementptr inbounds nuw i8, ptr %641, i32 16
  store float %636, ptr %645, align 4, !tbaa !24
  %646 = getelementptr inbounds nuw i8, ptr %641, i32 1040
  store float %637, ptr %646, align 4, !tbaa !24
  %647 = getelementptr inbounds nuw i8, ptr %641, i32 24
  store float %638, ptr %647, align 4, !tbaa !24
  %648 = getelementptr inbounds nuw i8, ptr %641, i32 1048
  store float %639, ptr %648, align 4, !tbaa !24
  %649 = add nuw nsw i32 %596, 8
  %650 = icmp samesign ult i32 %596, 120
  br i1 %650, label %595, label %594, !llvm.loop !47

651:                                              ; preds = %624, %651
  %652 = phi i32 [ %669, %651 ], [ %64, %624 ]
  %653 = lshr i32 %652, 3
  %654 = shl nuw nsw i32 %653, 7
  %655 = and i32 %652, 7
  %656 = or disjoint i32 %654, %655
  %657 = getelementptr inbounds nuw half, ptr %625, i32 %656
  %658 = load i16, ptr %657, align 2, !tbaa !39
  %659 = and i32 %653, 4
  %660 = and i32 %653, 3
  %661 = lshr i32 %655, 1
  %662 = or disjoint i32 %659, %661
  %663 = shl nuw nsw i32 %662, 3
  %664 = shl nuw nsw i32 %652, 2
  %665 = and i32 %664, 4
  %666 = or disjoint i32 %663, %665
  %667 = or disjoint i32 %666, %660
  %668 = getelementptr inbounds nuw i16, ptr %116, i32 %667
  store i16 %658, ptr %668, align 2, !tbaa !39
  %669 = add i32 %652, %66
  %670 = icmp ult i32 %669, 64
  br i1 %670, label %651, label %626, !llvm.loop !48

671:                                              ; preds = %672
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %57) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %57, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %57) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br label %684

672:                                              ; preds = %594, %672
  %673 = phi i32 [ %680, %672 ], [ %64, %594 ]
  %674 = getelementptr inbounds nuw float, ptr %92, i32 %673
  %675 = load float, ptr %674, align 4, !tbaa !24
  %676 = getelementptr inbounds nuw float, ptr %124, i32 %673
  %677 = load float, ptr %676, align 4, !tbaa !24
  %678 = call contract float @llvm.maxnum.f32(float %675, float %677)
  %679 = getelementptr inbounds nuw float, ptr %135, i32 %673
  store float %678, ptr %679, align 4, !tbaa !24
  %680 = add i32 %673, %66
  %681 = icmp ult i32 %680, 16
  br i1 %681, label %672, label %671, !llvm.loop !49

682:                                              ; preds = %594
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %57) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %57, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %57) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br label %683

683:                                              ; preds = %684, %682
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %23) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %23) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %58) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %58, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %58) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br i1 %93, label %698, label %705

684:                                              ; preds = %671, %684
  %685 = phi i32 [ %695, %684 ], [ %64, %671 ]
  %686 = getelementptr inbounds nuw float, ptr %125, i32 %685
  %687 = load float, ptr %686, align 4, !tbaa !24
  %688 = getelementptr inbounds nuw float, ptr %100, i32 %685
  %689 = load float, ptr %688, align 4, !tbaa !24
  %690 = fmul contract float %687, %689
  %691 = getelementptr inbounds nuw float, ptr %128, i32 %685
  %692 = load float, ptr %691, align 4, !tbaa !24
  %693 = fadd contract float %690, %692
  %694 = getelementptr inbounds nuw float, ptr %136, i32 %685
  store float %693, ptr %694, align 4, !tbaa !24
  %695 = add i32 %685, %66
  %696 = icmp ult i32 %695, 16
  br i1 %696, label %684, label %683, !llvm.loop !50

697:                                              ; preds = %698
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %59) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %59, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %59) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br label %708

698:                                              ; preds = %683, %698
  %699 = phi i32 [ %703, %698 ], [ %64, %683 ]
  %700 = getelementptr inbounds nuw float, ptr %135, i32 %699
  %701 = load float, ptr %700, align 4, !tbaa !24
  %702 = getelementptr inbounds nuw float, ptr %92, i32 %699
  store float %701, ptr %702, align 4, !tbaa !24
  %703 = add i32 %699, %66
  %704 = icmp ult i32 %703, 16
  br i1 %704, label %698, label %697, !llvm.loop !51

705:                                              ; preds = %683
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %59) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %59, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %59) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  br label %706

706:                                              ; preds = %708, %705
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %25) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %25, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %25) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %60) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %60, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %60) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %70) #6, !srcloc !23
  %707 = add nuw nsw i32 %157, 8
  br label %156, !llvm.loop !52

708:                                              ; preds = %697, %708
  %709 = phi i32 [ %713, %708 ], [ %64, %697 ]
  %710 = getelementptr inbounds nuw float, ptr %136, i32 %709
  %711 = load float, ptr %710, align 4, !tbaa !24
  %712 = getelementptr inbounds nuw float, ptr %100, i32 %709
  store float %711, ptr %712, align 4, !tbaa !24
  %713 = add i32 %709, %66
  %714 = icmp ult i32 %713, 16
  br i1 %714, label %708, label %706, !llvm.loop !53

715:                                              ; preds = %741, %162
  ret void

716:                                              ; preds = %163, %741
  %717 = phi i32 [ %64, %163 ], [ %742, %741 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #6
  %718 = lshr i32 %717, 7
  %719 = or disjoint i32 %718, %109
  %720 = icmp slt i32 %719, 17
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #6
  %721 = and i32 %717, 127
  %722 = or disjoint i32 %166, %721
  %723 = icmp slt i32 %722, 128
  %724 = and i1 %720, %723
  br i1 %724, label %725, label %741

725:                                              ; preds = %716
  %726 = getelementptr inbounds nuw float, ptr %89, i32 %717
  %727 = load float, ptr %726, align 4, !tbaa !24
  %728 = getelementptr inbounds nuw float, ptr %100, i32 %718
  %729 = load float, ptr %728, align 4, !tbaa !24
  %730 = fdiv contract float %727, %729
  %731 = load i64, ptr %167, align 8, !tbaa !54
  %732 = trunc i64 %731 to i32
  %733 = inttoptr i32 %732 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %29) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %29, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %734 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !20
  %735 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %734)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %29) #6
  %736 = mul i32 %735, 17
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %37) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %37, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %37) #6
  %737 = add i32 %736, %719
  %738 = shl i32 %737, 9
  %739 = getelementptr inbounds i8, ptr %733, i32 %738
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #6
  %740 = getelementptr inbounds float, ptr %739, i32 %722
  store float %730, ptr %740, align 4, !tbaa !24
  br label %741

741:                                              ; preds = %716, %725
  %742 = add i32 %717, %66
  %743 = icmp ult i32 %742, 2048
  br i1 %743, label %716, label %715, !llvm.loop !55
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
!12 = !{i64 2147662064}
!13 = !{i64 2147663218}
!14 = !{i64 2149233534}
!15 = !{i64 2147665081}
!16 = !{i64 2147664460}
!17 = !{i64 2147664874}
!18 = !{i64 66286}
!19 = !{i64 2147662597}
!20 = !{i64 2147662804}
!21 = !{i64 2147661586}
!22 = !{i64 2149214509, i64 2149214541}
!23 = !{i64 50614}
!24 = !{!25, !25, i64 0}
!25 = !{!"float", !10, i64 0}
!26 = distinct !{!26, !27}
!27 = !{!"llvm.loop.mustprogress"}
!28 = distinct !{!28, !27}
!29 = distinct !{!29, !27}
!30 = !{i64 2147663011}
!31 = !{!32, !33, i64 8}
!32 = !{!"_ZTS10KernelArgs", !33, i64 0, !33, i64 8, !33, i64 16, !33, i64 24}
!33 = !{!"long long", !10, i64 0}
!34 = !{!35, !35, i64 0}
!35 = !{!"_Float16", !10, i64 0}
!36 = distinct !{!36, !27}
!37 = !{i64 1274372}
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
