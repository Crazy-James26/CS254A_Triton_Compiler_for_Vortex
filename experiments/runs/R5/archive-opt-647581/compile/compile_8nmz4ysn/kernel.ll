; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/opt-647581/compile/compile_8nmz4ysn/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/opt-647581/compile/compile_8nmz4ysn/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [94 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/opt-647581/compile/compile_8nmz4ysn/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [94 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @attention_transposed, ptr @.str.3, ptr @.str.1, i32 21, ptr null }], section "llvm.metadata"
@llvm.used = appending global [1 x ptr] [ptr @attention_transposed], section "llvm.metadata"

; Function Attrs: mustprogress nounwind
define dso_local void @attention_transposed(ptr noundef %0) #0 {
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
  %59 = alloca ptr, align 4
  store ptr %0, ptr %59, align 4, !tbaa !7
  %60 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %59, ptr nonnull @.str, ptr nonnull @.str.1, i32 21, ptr null)
  %61 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #5, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %58) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %58, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %62 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #5, !srcloc !13
  %63 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %62)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %58) #6
  %64 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #5, !srcloc !14
  %65 = inttoptr i32 %64 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %39) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %39, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %66 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #5, !srcloc !15
  %67 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %66)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %39) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %68 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #5, !srcloc !16
  %69 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %68)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #6
  %70 = add i32 %69, 256
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  %71 = call i32 asm "csrr $0, $1", "=r,i"(i32 3281) #5, !srcloc !17
  %72 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %71)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #6
  %73 = icmp eq i32 %72, 0
  br i1 %73, label %74, label %85

74:                                               ; preds = %1
  %75 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %70, i32 -2147483647) #6, !srcloc !18
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %28) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %28, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  %76 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #5, !srcloc !19
  %77 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %76)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %28) #6
  %78 = shl i32 %77, 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %79 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !20
  %80 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %79)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #6
  %81 = shl i32 %80, 10
  %82 = add i32 %81, %78
  %83 = shl i32 %70, 4
  %84 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %83, i32 0, i32 %82, i32 %64) #6, !srcloc !21
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %84) #6, !srcloc !22
  br label %85

85:                                               ; preds = %74, %1
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %70, i32 %67) #6, !srcloc !23
  %86 = getelementptr inbounds nuw i8, ptr %65, i32 4096
  %87 = icmp ult i32 %61, 2048
  br i1 %87, label %91, label %88

88:                                               ; preds = %91, %85
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %40) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %40, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %40) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  %89 = getelementptr inbounds nuw i8, ptr %65, i32 12288
  %90 = icmp ult i32 %61, 16
  br i1 %90, label %98, label %96

91:                                               ; preds = %85, %91
  %92 = phi i32 [ %94, %91 ], [ %61, %85 ]
  %93 = getelementptr inbounds nuw float, ptr %86, i32 %92
  store float 0.000000e+00, ptr %93, align 4, !tbaa !24
  %94 = add i32 %92, %63
  %95 = icmp ult i32 %94, 2048
  br i1 %95, label %91, label %88, !llvm.loop !26

96:                                               ; preds = %98, %88
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %41) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %41, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %41) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  %97 = getelementptr inbounds nuw i8, ptr %65, i32 12352
  br i1 %90, label %144, label %103

98:                                               ; preds = %88, %98
  %99 = phi i32 [ %101, %98 ], [ %61, %88 ]
  %100 = getelementptr inbounds nuw float, ptr %89, i32 %99
  store float 0xFFF0000000000000, ptr %100, align 4, !tbaa !24
  %101 = add i32 %99, %63
  %102 = icmp ult i32 %101, 16
  br i1 %102, label %98, label %96, !llvm.loop !28

103:                                              ; preds = %144, %96
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %42) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %42, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %42) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  %104 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #5, !srcloc !19
  %105 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %104)
  %106 = shl i32 %105, 4
  %107 = add i32 %106, 16
  %108 = icmp slt i32 %107, 1024
  %109 = getelementptr inbounds nuw i8, ptr %65, i32 12416
  %110 = shl i32 %70, 4
  %111 = or disjoint i32 %110, 1
  %112 = ptrtoint ptr %109 to i32
  %113 = getelementptr inbounds nuw i8, ptr %65, i32 14464
  %114 = shl i32 %61, 7
  %115 = and i32 %114, -512
  %116 = shl i32 %61, 3
  %117 = and i32 %116, -32
  %118 = getelementptr inbounds nuw float, ptr %113, i32 %117
  %119 = getelementptr inbounds nuw i8, ptr %65, i32 14976
  %120 = getelementptr inbounds nuw i8, ptr %65, i32 15040
  %121 = getelementptr inbounds nuw i8, ptr %65, i32 15104
  %122 = icmp ult i32 %61, 128
  %123 = getelementptr inbounds nuw i8, ptr %65, i32 15616
  %124 = or disjoint i32 %110, 2
  %125 = getelementptr inbounds nuw i8, ptr %65, i32 15680
  %126 = and i32 %61, -4
  %127 = getelementptr inbounds nuw half, ptr %125, i32 %117
  %128 = getelementptr inbounds nuw i8, ptr %65, i32 15936
  %129 = getelementptr inbounds nuw i8, ptr %65, i32 16000
  %130 = getelementptr inbounds nuw i8, ptr %65, i32 14468
  %131 = getelementptr inbounds nuw i8, ptr %65, i32 14472
  %132 = getelementptr inbounds nuw i8, ptr %65, i32 14476
  %133 = getelementptr inbounds nuw i8, ptr %65, i32 14480
  %134 = getelementptr inbounds nuw i8, ptr %65, i32 14484
  %135 = getelementptr inbounds nuw i8, ptr %65, i32 14488
  %136 = getelementptr inbounds nuw i8, ptr %65, i32 14492
  %137 = getelementptr inbounds nuw i8, ptr %65, i32 15108
  %138 = getelementptr inbounds nuw i8, ptr %65, i32 15112
  %139 = getelementptr inbounds nuw i8, ptr %65, i32 15116
  %140 = getelementptr inbounds nuw i8, ptr %65, i32 15120
  %141 = getelementptr inbounds nuw i8, ptr %65, i32 15124
  %142 = getelementptr inbounds nuw i8, ptr %65, i32 15128
  %143 = getelementptr inbounds nuw i8, ptr %65, i32 15132
  br label %149

144:                                              ; preds = %96, %144
  %145 = phi i32 [ %147, %144 ], [ %61, %96 ]
  %146 = getelementptr inbounds nuw float, ptr %97, i32 %145
  store float 0.000000e+00, ptr %146, align 4, !tbaa !24
  %147 = add i32 %145, %63
  %148 = icmp ult i32 %147, 16
  br i1 %148, label %144, label %103, !llvm.loop !29

149:                                              ; preds = %703, %103
  %150 = phi i32 [ 0, %103 ], [ %704, %703 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %29) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %29, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %29) #6
  br i1 %108, label %151, label %152

151:                                              ; preds = %149
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %30) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %30, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %30) #6
  br label %152

152:                                              ; preds = %149, %151
  %153 = phi i32 [ %107, %151 ], [ 1024, %149 ]
  %154 = icmp slt i32 %150, %153
  br i1 %154, label %162, label %155

155:                                              ; preds = %152
  br i1 %87, label %156, label %712

156:                                              ; preds = %155
  %157 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #5, !srcloc !30
  %158 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %157)
  %159 = shl i32 %158, 7
  %160 = getelementptr inbounds nuw i8, ptr %60, i32 24
  %161 = shl i32 %105, 11
  br label %713

162:                                              ; preds = %152
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %37) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %37, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %37) #6
  br i1 %73, label %163, label %170

163:                                              ; preds = %162
  %164 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %70, i32 -2147483647) #6, !srcloc !18
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %25) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %25, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %165 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !20
  %166 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %165)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %25) #6
  %167 = shl i32 %166, 10
  %168 = add i32 %167, %150
  %169 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %111, i32 0, i32 %168, i32 %112) #6, !srcloc !21
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %169) #6, !srcloc !22
  br label %170

170:                                              ; preds = %163, %162
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %70, i32 %67) #6, !srcloc !23
  %171 = call i32 asm "csrr $0, $1", "=r,i"(i32 3264) #5
  %172 = lshr i32 %171, 1
  %173 = shl i32 %171, 1
  %174 = and i32 %173, 2
  %175 = shl i32 %172, 7
  %176 = or disjoint i32 %174, %175
  %177 = or disjoint i32 %176, 4
  %178 = add i32 %175, 256
  %179 = or disjoint i32 %178, %174
  %180 = or disjoint i32 %179, 4
  %181 = call i32 asm "csrr $0, $1", "=r,i"(i32 4035) #5
  br label %209

182:                                              ; preds = %209
  %183 = and i32 %171, 1
  %184 = shl i32 %172, 3
  %185 = getelementptr inbounds nuw float, ptr %118, i32 %184
  %186 = getelementptr inbounds nuw float, ptr %185, i32 %183
  store float %235, ptr %186, align 4, !tbaa !24
  %187 = getelementptr inbounds nuw i8, ptr %186, i32 64
  store float %236, ptr %187, align 4, !tbaa !24
  %188 = getelementptr inbounds nuw i8, ptr %186, i32 8
  store float %237, ptr %188, align 4, !tbaa !24
  %189 = getelementptr inbounds nuw i8, ptr %186, i32 72
  store float %238, ptr %189, align 4, !tbaa !24
  %190 = getelementptr inbounds nuw i8, ptr %186, i32 16
  store float %239, ptr %190, align 4, !tbaa !24
  %191 = getelementptr inbounds nuw i8, ptr %186, i32 80
  store float %240, ptr %191, align 4, !tbaa !24
  %192 = getelementptr inbounds nuw i8, ptr %186, i32 24
  store float %241, ptr %192, align 4, !tbaa !24
  %193 = getelementptr inbounds nuw i8, ptr %186, i32 88
  store float %242, ptr %193, align 4, !tbaa !24
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %45) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %45, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %45) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  br i1 %90, label %194, label %331

194:                                              ; preds = %182
  %195 = icmp samesign ult i32 %150, 1024
  %196 = icmp samesign ult i32 %150, 1024
  %197 = or disjoint i32 %150, 2
  %198 = icmp samesign ult i32 %150, 1024
  %199 = or disjoint i32 %150, 3
  %200 = icmp samesign ult i32 %150, 1024
  %201 = or disjoint i32 %150, 4
  %202 = icmp samesign ult i32 %150, 1024
  %203 = or disjoint i32 %150, 5
  %204 = icmp samesign ult i32 %150, 1024
  %205 = or disjoint i32 %150, 6
  %206 = icmp samesign ult i32 %150, 1024
  %207 = or disjoint i32 %150, 7
  %208 = icmp samesign ult i32 %150, 1024
  br label %246

209:                                              ; preds = %170, %209
  %210 = phi i32 [ 0, %170 ], [ %243, %209 ]
  %211 = phi float [ 0.000000e+00, %170 ], [ %235, %209 ]
  %212 = phi float [ 0.000000e+00, %170 ], [ %236, %209 ]
  %213 = phi float [ 0.000000e+00, %170 ], [ %237, %209 ]
  %214 = phi float [ 0.000000e+00, %170 ], [ %238, %209 ]
  %215 = phi float [ 0.000000e+00, %170 ], [ %239, %209 ]
  %216 = phi float [ 0.000000e+00, %170 ], [ %240, %209 ]
  %217 = phi float [ 0.000000e+00, %170 ], [ %241, %209 ]
  %218 = phi float [ 0.000000e+00, %170 ], [ %242, %209 ]
  %219 = or disjoint i32 %210, %115
  %220 = getelementptr inbounds nuw half, ptr %65, i32 %219
  %221 = getelementptr i16, ptr %220, i32 %174
  %222 = getelementptr i16, ptr %221, i32 %175
  %223 = load float, ptr %222, align 4, !tbaa !24
  %224 = getelementptr inbounds nuw i16, ptr %220, i32 %177
  %225 = load float, ptr %224, align 4, !tbaa !24
  %226 = getelementptr inbounds nuw i16, ptr %220, i32 %179
  %227 = load float, ptr %226, align 4, !tbaa !24
  %228 = getelementptr inbounds nuw i16, ptr %220, i32 %180
  %229 = load float, ptr %228, align 4, !tbaa !24
  %230 = getelementptr inbounds nuw half, ptr %109, i32 %210
  %231 = ptrtoint ptr %230 to i32
  %232 = sub i32 %231, %181
  %233 = or i32 %232, 16777216
  %234 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %223, float %225, float %227, float %229, i32 %233, float %211, float %212, float %213, float %214, float %215, float %216, float %217, float %218) #6, !srcloc !31
  %235 = extractvalue { float, float, float, float, float, float, float, float } %234, 0
  %236 = extractvalue { float, float, float, float, float, float, float, float } %234, 1
  %237 = extractvalue { float, float, float, float, float, float, float, float } %234, 2
  %238 = extractvalue { float, float, float, float, float, float, float, float } %234, 3
  %239 = extractvalue { float, float, float, float, float, float, float, float } %234, 4
  %240 = extractvalue { float, float, float, float, float, float, float, float } %234, 5
  %241 = extractvalue { float, float, float, float, float, float, float, float } %234, 6
  %242 = extractvalue { float, float, float, float, float, float, float, float } %234, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %44) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %44, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %44) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  %243 = add nuw nsw i32 %210, 8
  %244 = icmp samesign ult i32 %210, 120
  br i1 %244, label %209, label %182, !llvm.loop !32

245:                                              ; preds = %325
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %46) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %46, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %46) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  br label %335

246:                                              ; preds = %194, %325
  %247 = phi i32 [ %61, %194 ], [ %329, %325 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %31) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %31, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %31) #6
  %248 = or disjoint i32 %247, %106
  %249 = icmp sle i32 %150, %248
  %250 = and i1 %195, %249
  br i1 %250, label %251, label %256

251:                                              ; preds = %246
  %252 = shl nuw nsw i32 %247, 5
  %253 = getelementptr inbounds nuw i8, ptr %113, i32 %252
  %254 = load float, ptr %253, align 4, !tbaa !24
  %255 = fmul contract float %254, 0x3FB6A09E60000000
  br label %256

256:                                              ; preds = %246, %251
  %257 = phi contract float [ %255, %251 ], [ 0xFFF0000000000000, %246 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %32) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %32, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %32) #6
  %258 = icmp slt i32 %150, %248
  %259 = and i1 %258, %196
  br i1 %259, label %260, label %265

260:                                              ; preds = %256
  %261 = shl nuw nsw i32 %247, 5
  %262 = getelementptr inbounds nuw i8, ptr %130, i32 %261
  %263 = load float, ptr %262, align 4, !tbaa !24
  %264 = fmul contract float %263, 0x3FB6A09E60000000
  br label %265

265:                                              ; preds = %256, %260
  %266 = phi contract float [ %264, %260 ], [ 0xFFF0000000000000, %256 ]
  %267 = call contract float @llvm.maxnum.f32(float %257, float %266)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %32) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %32, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %32) #6
  %268 = icmp sle i32 %197, %248
  %269 = and i1 %268, %198
  br i1 %269, label %270, label %275

270:                                              ; preds = %265
  %271 = shl nuw nsw i32 %247, 5
  %272 = getelementptr inbounds nuw i8, ptr %131, i32 %271
  %273 = load float, ptr %272, align 4, !tbaa !24
  %274 = fmul contract float %273, 0x3FB6A09E60000000
  br label %275

275:                                              ; preds = %270, %265
  %276 = phi contract float [ %274, %270 ], [ 0xFFF0000000000000, %265 ]
  %277 = call contract float @llvm.maxnum.f32(float %267, float %276)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %32) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %32, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %32) #6
  %278 = icmp sle i32 %199, %248
  %279 = and i1 %278, %200
  br i1 %279, label %280, label %285

280:                                              ; preds = %275
  %281 = shl nuw nsw i32 %247, 5
  %282 = getelementptr inbounds nuw i8, ptr %132, i32 %281
  %283 = load float, ptr %282, align 4, !tbaa !24
  %284 = fmul contract float %283, 0x3FB6A09E60000000
  br label %285

285:                                              ; preds = %280, %275
  %286 = phi contract float [ %284, %280 ], [ 0xFFF0000000000000, %275 ]
  %287 = call contract float @llvm.maxnum.f32(float %277, float %286)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %32) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %32, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %32) #6
  %288 = icmp sle i32 %201, %248
  %289 = and i1 %288, %202
  br i1 %289, label %290, label %295

290:                                              ; preds = %285
  %291 = shl nuw nsw i32 %247, 5
  %292 = getelementptr inbounds nuw i8, ptr %133, i32 %291
  %293 = load float, ptr %292, align 4, !tbaa !24
  %294 = fmul contract float %293, 0x3FB6A09E60000000
  br label %295

295:                                              ; preds = %290, %285
  %296 = phi contract float [ %294, %290 ], [ 0xFFF0000000000000, %285 ]
  %297 = call contract float @llvm.maxnum.f32(float %287, float %296)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %32) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %32, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %32) #6
  %298 = icmp sle i32 %203, %248
  %299 = and i1 %298, %204
  br i1 %299, label %300, label %305

300:                                              ; preds = %295
  %301 = shl nuw nsw i32 %247, 5
  %302 = getelementptr inbounds nuw i8, ptr %134, i32 %301
  %303 = load float, ptr %302, align 4, !tbaa !24
  %304 = fmul contract float %303, 0x3FB6A09E60000000
  br label %305

305:                                              ; preds = %300, %295
  %306 = phi contract float [ %304, %300 ], [ 0xFFF0000000000000, %295 ]
  %307 = call contract float @llvm.maxnum.f32(float %297, float %306)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %32) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %32, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %32) #6
  %308 = icmp sle i32 %205, %248
  %309 = and i1 %308, %206
  br i1 %309, label %310, label %315

310:                                              ; preds = %305
  %311 = shl nuw nsw i32 %247, 5
  %312 = getelementptr inbounds nuw i8, ptr %135, i32 %311
  %313 = load float, ptr %312, align 4, !tbaa !24
  %314 = fmul contract float %313, 0x3FB6A09E60000000
  br label %315

315:                                              ; preds = %310, %305
  %316 = phi contract float [ %314, %310 ], [ 0xFFF0000000000000, %305 ]
  %317 = call contract float @llvm.maxnum.f32(float %307, float %316)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %32) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %32, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %32) #6
  %318 = icmp sle i32 %207, %248
  %319 = and i1 %318, %208
  br i1 %319, label %320, label %325

320:                                              ; preds = %315
  %321 = shl nuw nsw i32 %247, 5
  %322 = getelementptr inbounds nuw i8, ptr %136, i32 %321
  %323 = load float, ptr %322, align 4, !tbaa !24
  %324 = fmul contract float %323, 0x3FB6A09E60000000
  br label %325

325:                                              ; preds = %320, %315
  %326 = phi contract float [ %324, %320 ], [ 0xFFF0000000000000, %315 ]
  %327 = call contract float @llvm.maxnum.f32(float %317, float %326)
  %328 = getelementptr inbounds nuw float, ptr %119, i32 %247
  store float %327, ptr %328, align 4, !tbaa !24
  %329 = add i32 %247, %63
  %330 = icmp ult i32 %329, 16
  br i1 %330, label %246, label %245, !llvm.loop !33

331:                                              ; preds = %182
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %46) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %46, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %46) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  br label %332

332:                                              ; preds = %391, %331
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  br i1 %122, label %333, label %396

333:                                              ; preds = %332
  %334 = icmp samesign ult i32 %150, 1024
  br label %397

335:                                              ; preds = %245, %391
  %336 = phi i32 [ %394, %391 ], [ %61, %245 ]
  %337 = getelementptr inbounds nuw float, ptr %89, i32 %336
  %338 = load float, ptr %337, align 4, !tbaa !24
  %339 = getelementptr inbounds nuw float, ptr %119, i32 %336
  %340 = load float, ptr %339, align 4, !tbaa !24
  %341 = call contract float @llvm.maxnum.f32(float %338, float %340)
  %342 = fsub contract float %338, %341
  %343 = fcmp uno float %342, 0.000000e+00
  br i1 %343, label %391, label %344

344:                                              ; preds = %335
  %345 = fcmp contract ogt float %342, 0x40562E4300000000
  br i1 %345, label %391, label %346

346:                                              ; preds = %344
  %347 = fcmp contract olt float %342, 0xC059FE36A0000000
  br i1 %347, label %391, label %348

348:                                              ; preds = %346
  %349 = fmul contract float %342, 0x3FF7154760000000
  %350 = fcmp contract oge float %349, 0.000000e+00
  %351 = select contract i1 %350, float 5.000000e-01, float -5.000000e-01
  %352 = fadd contract float %349, %351
  %353 = fptosi float %352 to i32
  %354 = sitofp i32 %353 to float
  %355 = fmul contract float %354, 0x3FE62E4000000000
  %356 = fsub contract float %342, %355
  %357 = fmul contract float %354, 0x3EB7F7D1C0000000
  %358 = fsub contract float %356, %357
  %359 = fmul contract float %358, 0x3EFA01A020000000
  %360 = fadd contract float %359, 0x3F2A01A020000000
  %361 = fmul contract float %358, %360
  %362 = fadd contract float %361, 0x3F56C16C20000000
  %363 = fmul contract float %358, %362
  %364 = fadd contract float %363, 0x3F81111120000000
  %365 = fmul contract float %358, %364
  %366 = fadd contract float %365, 0x3FA5555560000000
  %367 = fmul contract float %358, %366
  %368 = fadd contract float %367, 0x3FC5555560000000
  %369 = fmul contract float %358, %368
  %370 = fadd contract float %369, 5.000000e-01
  %371 = fmul contract float %358, %370
  %372 = fadd contract float %371, 1.000000e+00
  %373 = fmul contract float %358, %372
  %374 = fadd contract float %373, 1.000000e+00
  %375 = icmp sgt i32 %353, 127
  br i1 %375, label %376, label %379

376:                                              ; preds = %348
  %377 = fmul contract float %374, 0x47E0000000000000
  %378 = fmul contract float %377, 2.000000e+00
  br label %391

379:                                              ; preds = %348
  %380 = icmp slt i32 %353, -126
  %381 = shl i32 %353, 23
  br i1 %380, label %382, label %387

382:                                              ; preds = %379
  %383 = add i32 %381, 1266679808
  %384 = bitcast i32 %383 to float
  %385 = fmul contract float %374, %384
  %386 = fmul contract float %385, 0x3E70000000000000
  br label %391

387:                                              ; preds = %379
  %388 = add nsw i32 %381, 1065353216
  %389 = bitcast i32 %388 to float
  %390 = fmul contract float %374, %389
  br label %391

391:                                              ; preds = %335, %344, %346, %376, %382, %387
  %392 = phi float [ %342, %335 ], [ 0x7FF0000000000000, %344 ], [ 0.000000e+00, %346 ], [ %378, %376 ], [ %386, %382 ], [ %390, %387 ]
  %393 = getelementptr inbounds nuw float, ptr %120, i32 %336
  store float %392, ptr %393, align 4, !tbaa !24
  %394 = add i32 %336, %63
  %395 = icmp ult i32 %394, 16
  br i1 %395, label %335, label %332, !llvm.loop !34

396:                                              ; preds = %465, %332
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %48) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %48, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %48) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  br i1 %90, label %471, label %470

397:                                              ; preds = %333, %465
  %398 = phi i32 [ %61, %333 ], [ %468, %465 ]
  %399 = and i32 %398, 7
  %400 = or disjoint i32 %399, %150
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %33) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %33, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %33) #6
  %401 = lshr i32 %398, 3
  %402 = or disjoint i32 %401, %106
  %403 = icmp sle i32 %400, %402
  %404 = and i1 %334, %403
  br i1 %404, label %405, label %409

405:                                              ; preds = %397
  %406 = getelementptr inbounds nuw float, ptr %113, i32 %398
  %407 = load float, ptr %406, align 4, !tbaa !24
  %408 = fmul contract float %407, 0x3FB6A09E60000000
  br label %409

409:                                              ; preds = %397, %405
  %410 = phi contract float [ %408, %405 ], [ 0xFFF0000000000000, %397 ]
  %411 = getelementptr inbounds nuw float, ptr %89, i32 %401
  %412 = load float, ptr %411, align 4, !tbaa !24
  %413 = getelementptr inbounds nuw float, ptr %119, i32 %401
  %414 = load float, ptr %413, align 4, !tbaa !24
  %415 = call contract float @llvm.maxnum.f32(float %412, float %414)
  %416 = fsub contract float %410, %415
  %417 = fcmp uno float %416, 0.000000e+00
  br i1 %417, label %465, label %418

418:                                              ; preds = %409
  %419 = fcmp contract ogt float %416, 0x40562E4300000000
  br i1 %419, label %465, label %420

420:                                              ; preds = %418
  %421 = fcmp contract olt float %416, 0xC059FE36A0000000
  br i1 %421, label %465, label %422

422:                                              ; preds = %420
  %423 = fmul contract float %416, 0x3FF7154760000000
  %424 = fcmp contract oge float %423, 0.000000e+00
  %425 = select contract i1 %424, float 5.000000e-01, float -5.000000e-01
  %426 = fadd contract float %423, %425
  %427 = fptosi float %426 to i32
  %428 = sitofp i32 %427 to float
  %429 = fmul contract float %428, 0x3FE62E4000000000
  %430 = fsub contract float %416, %429
  %431 = fmul contract float %428, 0x3EB7F7D1C0000000
  %432 = fsub contract float %430, %431
  %433 = fmul contract float %432, 0x3EFA01A020000000
  %434 = fadd contract float %433, 0x3F2A01A020000000
  %435 = fmul contract float %432, %434
  %436 = fadd contract float %435, 0x3F56C16C20000000
  %437 = fmul contract float %432, %436
  %438 = fadd contract float %437, 0x3F81111120000000
  %439 = fmul contract float %432, %438
  %440 = fadd contract float %439, 0x3FA5555560000000
  %441 = fmul contract float %432, %440
  %442 = fadd contract float %441, 0x3FC5555560000000
  %443 = fmul contract float %432, %442
  %444 = fadd contract float %443, 5.000000e-01
  %445 = fmul contract float %432, %444
  %446 = fadd contract float %445, 1.000000e+00
  %447 = fmul contract float %432, %446
  %448 = fadd contract float %447, 1.000000e+00
  %449 = icmp sgt i32 %427, 127
  br i1 %449, label %450, label %453

450:                                              ; preds = %422
  %451 = fmul contract float %448, 0x47E0000000000000
  %452 = fmul contract float %451, 2.000000e+00
  br label %465

453:                                              ; preds = %422
  %454 = icmp slt i32 %427, -126
  %455 = shl i32 %427, 23
  br i1 %454, label %456, label %461

456:                                              ; preds = %453
  %457 = add i32 %455, 1266679808
  %458 = bitcast i32 %457 to float
  %459 = fmul contract float %448, %458
  %460 = fmul contract float %459, 0x3E70000000000000
  br label %465

461:                                              ; preds = %453
  %462 = add nsw i32 %455, 1065353216
  %463 = bitcast i32 %462 to float
  %464 = fmul contract float %448, %463
  br label %465

465:                                              ; preds = %409, %418, %420, %450, %456, %461
  %466 = phi float [ %416, %409 ], [ 0x7FF0000000000000, %418 ], [ 0.000000e+00, %420 ], [ %452, %450 ], [ %460, %456 ], [ %464, %461 ]
  %467 = getelementptr inbounds nuw float, ptr %121, i32 %398
  store float %466, ptr %467, align 4, !tbaa !24
  %468 = add i32 %398, %63
  %469 = icmp ult i32 %468, 128
  br i1 %469, label %397, label %396, !llvm.loop !35

470:                                              ; preds = %471, %396
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %49) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %49, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %49) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %50) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %50, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %50) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %38) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %38, ptr nonnull @.str, ptr nonnull @.str.2, i32 138, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %38) #6
  br i1 %73, label %500, label %510

471:                                              ; preds = %396, %471
  %472 = phi i32 [ %498, %471 ], [ %61, %396 ]
  %473 = shl nuw nsw i32 %472, 5
  %474 = getelementptr inbounds nuw i8, ptr %121, i32 %473
  %475 = load float, ptr %474, align 4, !tbaa !24
  %476 = getelementptr inbounds nuw i8, ptr %137, i32 %473
  %477 = load float, ptr %476, align 4, !tbaa !24
  %478 = fadd contract float %475, %477
  %479 = getelementptr inbounds nuw i8, ptr %138, i32 %473
  %480 = load float, ptr %479, align 4, !tbaa !24
  %481 = fadd contract float %478, %480
  %482 = getelementptr inbounds nuw i8, ptr %139, i32 %473
  %483 = load float, ptr %482, align 4, !tbaa !24
  %484 = fadd contract float %481, %483
  %485 = getelementptr inbounds nuw i8, ptr %140, i32 %473
  %486 = load float, ptr %485, align 4, !tbaa !24
  %487 = fadd contract float %484, %486
  %488 = getelementptr inbounds nuw i8, ptr %141, i32 %473
  %489 = load float, ptr %488, align 4, !tbaa !24
  %490 = fadd contract float %487, %489
  %491 = getelementptr inbounds nuw i8, ptr %142, i32 %473
  %492 = load float, ptr %491, align 4, !tbaa !24
  %493 = fadd contract float %490, %492
  %494 = getelementptr inbounds nuw i8, ptr %143, i32 %473
  %495 = load float, ptr %494, align 4, !tbaa !24
  %496 = fadd contract float %493, %495
  %497 = getelementptr inbounds nuw float, ptr %123, i32 %472
  store float %496, ptr %497, align 4, !tbaa !24
  %498 = add i32 %472, %63
  %499 = icmp ult i32 %498, 16
  br i1 %499, label %471, label %470, !llvm.loop !36

500:                                              ; preds = %470
  %501 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %70, i32 -2147483647) #6, !srcloc !18
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  %502 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #5, !srcloc !30
  %503 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %502)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #6
  %504 = shl i32 %503, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %26) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %26, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %505 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !20
  %506 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %505)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %26) #6
  %507 = shl i32 %506, 10
  %508 = add i32 %507, %150
  %509 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %124, i32 %504, i32 %508, i32 %112) #6, !srcloc !21
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %509) #6, !srcloc !22
  br label %510

510:                                              ; preds = %500, %470
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %70, i32 %67) #6, !srcloc !23
  br i1 %122, label %561, label %511

511:                                              ; preds = %561, %510
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %51) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %51, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %51) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  %512 = add i32 %172, %126
  %513 = getelementptr i16, ptr %127, i32 %174
  %514 = getelementptr i16, ptr %513, i32 %184
  %515 = or disjoint i32 %174, %184
  %516 = or disjoint i32 %515, 4
  %517 = getelementptr inbounds nuw i16, ptr %127, i32 %516
  %518 = add i32 %184, 16
  %519 = or disjoint i32 %518, %174
  %520 = getelementptr inbounds nuw i16, ptr %127, i32 %519
  %521 = or disjoint i32 %519, 4
  %522 = getelementptr inbounds nuw i16, ptr %127, i32 %521
  %523 = shl i32 %172, 9
  %524 = getelementptr i8, ptr %86, i32 %523
  %525 = getelementptr float, ptr %524, i32 %183
  %526 = shl i32 %512, 7
  %527 = getelementptr float, ptr %86, i32 %526
  %528 = getelementptr inbounds nuw float, ptr %120, i32 %512
  %529 = add i32 %512, 2
  %530 = shl i32 %529, 7
  %531 = getelementptr float, ptr %86, i32 %530
  %532 = getelementptr inbounds nuw float, ptr %120, i32 %529
  %533 = or disjoint i32 %526, 2
  %534 = getelementptr float, ptr %86, i32 %533
  %535 = or disjoint i32 %530, 2
  %536 = getelementptr float, ptr %86, i32 %535
  %537 = or disjoint i32 %526, 4
  %538 = getelementptr float, ptr %86, i32 %537
  %539 = or disjoint i32 %530, 4
  %540 = getelementptr float, ptr %86, i32 %539
  %541 = or disjoint i32 %526, 6
  %542 = getelementptr float, ptr %86, i32 %541
  %543 = or disjoint i32 %530, 6
  %544 = getelementptr float, ptr %86, i32 %543
  %545 = or disjoint i32 %526, 8
  %546 = getelementptr float, ptr %86, i32 %545
  %547 = or disjoint i32 %530, 8
  %548 = getelementptr float, ptr %86, i32 %547
  %549 = or disjoint i32 %526, 10
  %550 = getelementptr float, ptr %86, i32 %549
  %551 = or disjoint i32 %530, 10
  %552 = getelementptr float, ptr %86, i32 %551
  %553 = or disjoint i32 %526, 12
  %554 = getelementptr float, ptr %86, i32 %553
  %555 = or disjoint i32 %530, 12
  %556 = getelementptr float, ptr %86, i32 %555
  %557 = or disjoint i32 %526, 14
  %558 = getelementptr float, ptr %86, i32 %557
  %559 = or disjoint i32 %530, 14
  %560 = getelementptr float, ptr %86, i32 %559
  br label %570

561:                                              ; preds = %510, %561
  %562 = phi i32 [ %567, %561 ], [ %61, %510 ]
  %563 = getelementptr inbounds nuw float, ptr %121, i32 %562
  %564 = load float, ptr %563, align 4, !tbaa !24
  %565 = fptrunc contract float %564 to half
  %566 = getelementptr inbounds nuw half, ptr %125, i32 %562
  store half %565, ptr %566, align 2, !tbaa !37
  %567 = add i32 %562, %63
  %568 = icmp ult i32 %567, 128
  br i1 %568, label %561, label %511, !llvm.loop !39

569:                                              ; preds = %570
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %53) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %53, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %53) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  br i1 %90, label %669, label %679

570:                                              ; preds = %511, %570
  %571 = phi i32 [ 0, %511 ], [ %666, %570 ]
  %572 = or disjoint i32 %183, %571
  %573 = getelementptr float, ptr %527, i32 %572
  %574 = load float, ptr %573, align 4, !tbaa !24
  %575 = load float, ptr %528, align 4, !tbaa !24
  %576 = fmul contract float %574, %575
  %577 = getelementptr float, ptr %531, i32 %572
  %578 = load float, ptr %577, align 4, !tbaa !24
  %579 = load float, ptr %532, align 4, !tbaa !24
  %580 = fmul contract float %578, %579
  %581 = getelementptr float, ptr %534, i32 %572
  %582 = load float, ptr %581, align 4, !tbaa !24
  %583 = fmul contract float %582, %575
  %584 = getelementptr float, ptr %536, i32 %572
  %585 = load float, ptr %584, align 4, !tbaa !24
  %586 = fmul contract float %585, %579
  %587 = getelementptr float, ptr %538, i32 %572
  %588 = load float, ptr %587, align 4, !tbaa !24
  %589 = fmul contract float %588, %575
  %590 = getelementptr float, ptr %540, i32 %572
  %591 = load float, ptr %590, align 4, !tbaa !24
  %592 = fmul contract float %591, %579
  %593 = getelementptr float, ptr %542, i32 %572
  %594 = load float, ptr %593, align 4, !tbaa !24
  %595 = fmul contract float %594, %575
  %596 = getelementptr float, ptr %544, i32 %572
  %597 = load float, ptr %596, align 4, !tbaa !24
  %598 = fmul contract float %597, %579
  %599 = getelementptr float, ptr %546, i32 %572
  %600 = load float, ptr %599, align 4, !tbaa !24
  %601 = fmul contract float %600, %575
  %602 = getelementptr float, ptr %548, i32 %572
  %603 = load float, ptr %602, align 4, !tbaa !24
  %604 = fmul contract float %603, %579
  %605 = getelementptr float, ptr %550, i32 %572
  %606 = load float, ptr %605, align 4, !tbaa !24
  %607 = fmul contract float %606, %575
  %608 = getelementptr float, ptr %552, i32 %572
  %609 = load float, ptr %608, align 4, !tbaa !24
  %610 = fmul contract float %609, %579
  %611 = getelementptr float, ptr %554, i32 %572
  %612 = load float, ptr %611, align 4, !tbaa !24
  %613 = fmul contract float %612, %575
  %614 = getelementptr float, ptr %556, i32 %572
  %615 = load float, ptr %614, align 4, !tbaa !24
  %616 = fmul contract float %615, %579
  %617 = getelementptr float, ptr %558, i32 %572
  %618 = load float, ptr %617, align 4, !tbaa !24
  %619 = fmul contract float %618, %575
  %620 = getelementptr float, ptr %560, i32 %572
  %621 = load float, ptr %620, align 4, !tbaa !24
  %622 = fmul contract float %621, %579
  %623 = load float, ptr %514, align 4, !tbaa !24
  %624 = load float, ptr %517, align 4, !tbaa !24
  %625 = load float, ptr %520, align 4, !tbaa !24
  %626 = load float, ptr %522, align 4, !tbaa !24
  %627 = shl nuw nsw i32 %571, 4
  %628 = getelementptr inbounds nuw i8, ptr %109, i32 %627
  %629 = ptrtoint ptr %628 to i32
  %630 = sub i32 %629, %181
  %631 = or i32 %630, 1048576
  %632 = call contract { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } asm sideeffect ".insn r $16, 1, 2, x$17, x$18, x$19", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},={f8},={f9},={f10},={f11},={f12},={f13},={f14},={f15},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7},{f8},{f9},{f10},{f11},{f12},{f13},{f14},{f15}"(i32 11, i32 0, i32 2, i32 2, float %623, float %624, float %625, float %626, i32 %631, float %576, float %580, float %583, float %586, float %589, float %592, float %595, float %598, float %601, float %604, float %607, float %610, float %613, float %616, float %619, float %622) #6, !srcloc !40
  %633 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 0
  %634 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 1
  %635 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 2
  %636 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 3
  %637 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 4
  %638 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 5
  %639 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 6
  %640 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 7
  %641 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 8
  %642 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 9
  %643 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 10
  %644 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 11
  %645 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 12
  %646 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 13
  %647 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 14
  %648 = extractvalue { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float } %632, 15
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %52) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %52, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %52) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  %649 = or disjoint i32 %571, %115
  %650 = getelementptr float, ptr %525, i32 %649
  store float %633, ptr %650, align 4, !tbaa !24
  %651 = getelementptr inbounds nuw i8, ptr %650, i32 1024
  store float %634, ptr %651, align 4, !tbaa !24
  %652 = getelementptr inbounds nuw i8, ptr %650, i32 8
  store float %635, ptr %652, align 4, !tbaa !24
  %653 = getelementptr inbounds nuw i8, ptr %650, i32 1032
  store float %636, ptr %653, align 4, !tbaa !24
  %654 = getelementptr inbounds nuw i8, ptr %650, i32 16
  store float %637, ptr %654, align 4, !tbaa !24
  %655 = getelementptr inbounds nuw i8, ptr %650, i32 1040
  store float %638, ptr %655, align 4, !tbaa !24
  %656 = getelementptr inbounds nuw i8, ptr %650, i32 24
  store float %639, ptr %656, align 4, !tbaa !24
  %657 = getelementptr inbounds nuw i8, ptr %650, i32 1048
  store float %640, ptr %657, align 4, !tbaa !24
  %658 = getelementptr inbounds nuw i8, ptr %650, i32 32
  store float %641, ptr %658, align 4, !tbaa !24
  %659 = getelementptr inbounds nuw i8, ptr %650, i32 1056
  store float %642, ptr %659, align 4, !tbaa !24
  %660 = getelementptr inbounds nuw i8, ptr %650, i32 40
  store float %643, ptr %660, align 4, !tbaa !24
  %661 = getelementptr inbounds nuw i8, ptr %650, i32 1064
  store float %644, ptr %661, align 4, !tbaa !24
  %662 = getelementptr inbounds nuw i8, ptr %650, i32 48
  store float %645, ptr %662, align 4, !tbaa !24
  %663 = getelementptr inbounds nuw i8, ptr %650, i32 1072
  store float %646, ptr %663, align 4, !tbaa !24
  %664 = getelementptr inbounds nuw i8, ptr %650, i32 56
  store float %647, ptr %664, align 4, !tbaa !24
  %665 = getelementptr inbounds nuw i8, ptr %650, i32 1080
  store float %648, ptr %665, align 4, !tbaa !24
  %666 = add nuw nsw i32 %571, 16
  %667 = icmp samesign ult i32 %571, 112
  br i1 %667, label %570, label %569, !llvm.loop !41

668:                                              ; preds = %669
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %54) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %54, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %54) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  br label %681

669:                                              ; preds = %569, %669
  %670 = phi i32 [ %677, %669 ], [ %61, %569 ]
  %671 = getelementptr inbounds nuw float, ptr %89, i32 %670
  %672 = load float, ptr %671, align 4, !tbaa !24
  %673 = getelementptr inbounds nuw float, ptr %119, i32 %670
  %674 = load float, ptr %673, align 4, !tbaa !24
  %675 = call contract float @llvm.maxnum.f32(float %672, float %674)
  %676 = getelementptr inbounds nuw float, ptr %128, i32 %670
  store float %675, ptr %676, align 4, !tbaa !24
  %677 = add i32 %670, %63
  %678 = icmp ult i32 %677, 16
  br i1 %678, label %669, label %668, !llvm.loop !42

679:                                              ; preds = %569
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %54) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %54, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %54) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  br label %680

680:                                              ; preds = %681, %679
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %55) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %55, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %55) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  br i1 %90, label %695, label %702

681:                                              ; preds = %668, %681
  %682 = phi i32 [ %692, %681 ], [ %61, %668 ]
  %683 = getelementptr inbounds nuw float, ptr %120, i32 %682
  %684 = load float, ptr %683, align 4, !tbaa !24
  %685 = getelementptr inbounds nuw float, ptr %97, i32 %682
  %686 = load float, ptr %685, align 4, !tbaa !24
  %687 = fmul contract float %684, %686
  %688 = getelementptr inbounds nuw float, ptr %123, i32 %682
  %689 = load float, ptr %688, align 4, !tbaa !24
  %690 = fadd contract float %687, %689
  %691 = getelementptr inbounds nuw float, ptr %129, i32 %682
  store float %690, ptr %691, align 4, !tbaa !24
  %692 = add i32 %682, %63
  %693 = icmp ult i32 %692, 16
  br i1 %693, label %681, label %680, !llvm.loop !43

694:                                              ; preds = %695
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %56) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %56, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %56) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  br label %705

695:                                              ; preds = %680, %695
  %696 = phi i32 [ %700, %695 ], [ %61, %680 ]
  %697 = getelementptr inbounds nuw float, ptr %128, i32 %696
  %698 = load float, ptr %697, align 4, !tbaa !24
  %699 = getelementptr inbounds nuw float, ptr %89, i32 %696
  store float %698, ptr %699, align 4, !tbaa !24
  %700 = add i32 %696, %63
  %701 = icmp ult i32 %700, 16
  br i1 %701, label %695, label %694, !llvm.loop !44

702:                                              ; preds = %680
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %56) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %56, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %56) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  br label %703

703:                                              ; preds = %705, %702
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %23) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %23) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %57) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %57, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %57) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %69, i32 %67) #6, !srcloc !23
  %704 = add nuw nsw i32 %150, 8
  br label %149, !llvm.loop !45

705:                                              ; preds = %694, %705
  %706 = phi i32 [ %710, %705 ], [ %61, %694 ]
  %707 = getelementptr inbounds nuw float, ptr %129, i32 %706
  %708 = load float, ptr %707, align 4, !tbaa !24
  %709 = getelementptr inbounds nuw float, ptr %97, i32 %706
  store float %708, ptr %709, align 4, !tbaa !24
  %710 = add i32 %706, %63
  %711 = icmp ult i32 %710, 16
  br i1 %711, label %705, label %703, !llvm.loop !46

712:                                              ; preds = %739, %155
  ret void

713:                                              ; preds = %156, %739
  %714 = phi i32 [ %61, %156 ], [ %740, %739 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  %715 = lshr i32 %714, 7
  %716 = or disjoint i32 %715, %106
  %717 = icmp slt i32 %716, 1024
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #6
  %718 = and i32 %714, 127
  %719 = or disjoint i32 %159, %718
  %720 = icmp slt i32 %719, 128
  %721 = and i1 %717, %720
  br i1 %721, label %722, label %739

722:                                              ; preds = %713
  %723 = getelementptr inbounds nuw float, ptr %86, i32 %714
  %724 = load float, ptr %723, align 4, !tbaa !24
  %725 = getelementptr inbounds nuw float, ptr %97, i32 %715
  %726 = load float, ptr %725, align 4, !tbaa !24
  %727 = fdiv contract float %724, %726
  %728 = load i64, ptr %160, align 8, !tbaa !47
  %729 = trunc i64 %728 to i32
  %730 = inttoptr i32 %729 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %27) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %27, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %731 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !20
  %732 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %731)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %27) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %35) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %35, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %35) #6
  %733 = and i32 %714, 1920
  %734 = or disjoint i32 %733, %161
  %735 = shl i32 %732, 19
  %736 = getelementptr i8, ptr %730, i32 %735
  %737 = getelementptr float, ptr %736, i32 %734
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #6
  %738 = getelementptr inbounds float, ptr %737, i32 %719
  store float %727, ptr %738, align 4, !tbaa !24
  br label %739

739:                                              ; preds = %713, %722
  %740 = add i32 %714, %63
  %741 = icmp ult i32 %740, 2048
  br i1 %741, label %713, label %712, !llvm.loop !50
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
!12 = !{i64 2147660729}
!13 = !{i64 2147661883}
!14 = !{i64 2149232199}
!15 = !{i64 2147663746}
!16 = !{i64 2147663125}
!17 = !{i64 2147663539}
!18 = !{i64 64951}
!19 = !{i64 2147661262}
!20 = !{i64 2147661469}
!21 = !{i64 2147660251}
!22 = !{i64 2149213174, i64 2149213206}
!23 = !{i64 49279}
!24 = !{!25, !25, i64 0}
!25 = !{!"float", !10, i64 0}
!26 = distinct !{!26, !27}
!27 = !{!"llvm.loop.mustprogress"}
!28 = distinct !{!28, !27}
!29 = distinct !{!29, !27}
!30 = !{i64 2147661676}
!31 = !{i64 1273037}
!32 = distinct !{!32, !27}
!33 = distinct !{!33, !27}
!34 = distinct !{!34, !27}
!35 = distinct !{!35, !27}
!36 = distinct !{!36, !27}
!37 = !{!38, !38, i64 0}
!38 = !{!"_Float16", !10, i64 0}
!39 = distinct !{!39, !27}
!40 = !{i64 1271671}
!41 = distinct !{!41, !27}
!42 = distinct !{!42, !27}
!43 = distinct !{!43, !27}
!44 = distinct !{!44, !27}
!45 = distinct !{!45, !27}
!46 = distinct !{!46, !27}
!47 = !{!48, !49, i64 24}
!48 = !{!"_ZTS10KernelArgs", !49, i64 0, !49, i64 8, !49, i64 16, !49, i64 24}
!49 = !{!"long long", !10, i64 0}
!50 = distinct !{!50, !27}
