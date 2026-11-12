; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p3-644540/compile/compile_kg_vv_sj/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p3-644540/compile/compile_kg_vv_sj/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p3-644540/compile/compile_kg_vv_sj/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [94 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p0-643899/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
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
  %17 = alloca i32, align 4
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca i32, align 4
  %21 = alloca ptr, align 4
  store ptr %0, ptr %21, align 4, !tbaa !7
  %22 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.1, i32 20, ptr null)
  %23 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #4, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %24 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #4, !srcloc !13
  %25 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %24)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #5
  %26 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #4, !srcloc !14
  %27 = inttoptr i32 %26 to ptr
  %28 = icmp ult i32 %23, 256
  br i1 %28, label %29, label %37

29:                                               ; preds = %1
  %30 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %31 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %30)
  %32 = shl i32 %31, 4
  %33 = getelementptr inbounds nuw i8, ptr %22, i32 24
  %34 = getelementptr inbounds nuw i8, ptr %22, i32 32
  %35 = load i32, ptr %33, align 8, !tbaa !16
  %36 = load i32, ptr %34, align 8, !tbaa !20
  br label %53

37:                                               ; preds = %69, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %38 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #4, !srcloc !21
  %39 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %38)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %40 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #4, !srcloc !22
  %41 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %40)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %39, i32 %41) #5, !srcloc !23
  %42 = getelementptr inbounds nuw i8, ptr %27, i32 512
  %43 = icmp ult i32 %23, 128
  br i1 %43, label %44, label %74

44:                                               ; preds = %37
  %45 = getelementptr inbounds nuw i8, ptr %22, i32 32
  %46 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !24
  %47 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %46)
  %48 = shl i32 %47, 3
  %49 = getelementptr inbounds nuw i8, ptr %22, i32 28
  %50 = getelementptr inbounds nuw i8, ptr %22, i32 8
  %51 = load i32, ptr %45, align 8, !tbaa !20
  %52 = load i32, ptr %49, align 4, !tbaa !25
  br label %81

53:                                               ; preds = %29, %69
  %54 = phi i32 [ %23, %29 ], [ %72, %69 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #5
  %55 = lshr i32 %54, 4
  %56 = or disjoint i32 %32, %55
  %57 = icmp slt i32 %56, %35
  %58 = and i32 %54, 15
  %59 = icmp slt i32 %58, %36
  %60 = and i1 %57, %59
  br i1 %60, label %61, label %69

61:                                               ; preds = %53
  %62 = load i64, ptr %22, align 8, !tbaa !26
  %63 = trunc i64 %62 to i32
  %64 = inttoptr i32 %63 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #5
  %65 = mul i32 %36, %56
  %66 = getelementptr inbounds half, ptr %64, i32 %65
  %67 = getelementptr inbounds nuw half, ptr %66, i32 %58
  %68 = load half, ptr %67, align 2, !tbaa !27
  br label %69

69:                                               ; preds = %53, %61
  %70 = phi half [ %68, %61 ], [ 0xH0000, %53 ]
  %71 = getelementptr inbounds nuw half, ptr %27, i32 %54
  store half %70, ptr %71, align 2, !tbaa !27
  %72 = add i32 %54, %25
  %73 = icmp ult i32 %72, 256
  br i1 %73, label %53, label %37, !llvm.loop !29

74:                                               ; preds = %97, %37
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %39, i32 %41) #5, !srcloc !23
  %75 = getelementptr inbounds nuw i8, ptr %27, i32 768
  %76 = getelementptr inbounds nuw i8, ptr %27, i32 1280
  %77 = icmp ult i32 %23, 64
  %78 = shl i32 %23, 4
  %79 = and i32 %78, -64
  %80 = ptrtoint ptr %76 to i32
  br i1 %77, label %201, label %114

81:                                               ; preds = %44, %97
  %82 = phi i32 [ %23, %44 ], [ %100, %97 ]
  %83 = lshr i32 %82, 3
  %84 = icmp slt i32 %83, %51
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #5
  %85 = and i32 %82, 7
  %86 = or disjoint i32 %48, %85
  %87 = icmp slt i32 %86, %52
  %88 = and i1 %84, %87
  br i1 %88, label %89, label %97

89:                                               ; preds = %81
  %90 = load i64, ptr %50, align 8, !tbaa !31
  %91 = trunc i64 %90 to i32
  %92 = inttoptr i32 %91 to ptr
  %93 = mul i32 %52, %83
  %94 = getelementptr inbounds half, ptr %92, i32 %93
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #5
  %95 = getelementptr inbounds half, ptr %94, i32 %86
  %96 = load half, ptr %95, align 2, !tbaa !27
  br label %97

97:                                               ; preds = %81, %89
  %98 = phi half [ %96, %89 ], [ 0xH0000, %81 ]
  %99 = getelementptr inbounds nuw half, ptr %42, i32 %82
  store half %98, ptr %99, align 2, !tbaa !27
  %100 = add i32 %82, %25
  %101 = icmp ult i32 %100, 128
  br i1 %101, label %81, label %74, !llvm.loop !32

102:                                              ; preds = %165
  %103 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #4, !srcloc !15
  %104 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %103)
  %105 = shl i32 %104, 4
  %106 = getelementptr inbounds nuw i8, ptr %22, i32 24
  %107 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #4, !srcloc !24
  %108 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %107)
  %109 = shl i32 %108, 3
  %110 = getelementptr inbounds nuw i8, ptr %22, i32 28
  %111 = getelementptr inbounds nuw i8, ptr %22, i32 16
  %112 = load i32, ptr %106, align 8, !tbaa !16
  %113 = load i32, ptr %110, align 4, !tbaa !25
  br label %220

114:                                              ; preds = %201, %74
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %39, i32 %41) #5, !srcloc !23
  %115 = getelementptr inbounds nuw half, ptr %27, i32 %79
  %116 = call i32 asm "csrr $0, $1", "=r,i"(i32 3264) #4
  %117 = shl i32 %116, 1
  %118 = and i32 %117, 2
  %119 = shl i32 %116, 3
  %120 = and i32 %119, -16
  %121 = getelementptr i16, ptr %115, i32 %118
  %122 = getelementptr i16, ptr %121, i32 %120
  %123 = load float, ptr %122, align 4, !tbaa !33
  %124 = or disjoint i32 %118, %120
  %125 = or disjoint i32 %124, 4
  %126 = getelementptr inbounds nuw i16, ptr %115, i32 %125
  %127 = load float, ptr %126, align 4, !tbaa !33
  %128 = add i32 %120, 32
  %129 = or disjoint i32 %128, %118
  %130 = getelementptr inbounds nuw i16, ptr %115, i32 %129
  %131 = load float, ptr %130, align 4, !tbaa !33
  %132 = or disjoint i32 %129, 4
  %133 = getelementptr inbounds nuw i16, ptr %115, i32 %132
  %134 = load float, ptr %133, align 4, !tbaa !33
  %135 = call i32 asm "csrr $0, $1", "=r,i"(i32 4035) #4
  %136 = sub i32 %80, %135
  %137 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %123, float %127, float %131, float %134, i32 %136, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00) #5, !srcloc !35
  %138 = extractvalue { float, float, float, float, float, float, float, float } %137, 0
  %139 = extractvalue { float, float, float, float, float, float, float, float } %137, 1
  %140 = extractvalue { float, float, float, float, float, float, float, float } %137, 2
  %141 = extractvalue { float, float, float, float, float, float, float, float } %137, 3
  %142 = extractvalue { float, float, float, float, float, float, float, float } %137, 4
  %143 = extractvalue { float, float, float, float, float, float, float, float } %137, 5
  %144 = extractvalue { float, float, float, float, float, float, float, float } %137, 6
  %145 = extractvalue { float, float, float, float, float, float, float, float } %137, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %39, i32 %41) #5, !srcloc !23
  br i1 %77, label %146, label %165

146:                                              ; preds = %114, %146
  %147 = phi i32 [ %163, %146 ], [ %23, %114 ]
  %148 = lshr i32 %147, 3
  %149 = or disjoint i32 %147, 64
  %150 = getelementptr inbounds nuw half, ptr %42, i32 %149
  %151 = load i16, ptr %150, align 2, !tbaa !36
  %152 = and i32 %148, 4
  %153 = and i32 %148, 3
  %154 = lshr i32 %147, 1
  %155 = and i32 %154, 3
  %156 = or disjoint i32 %152, %155
  %157 = shl nuw nsw i32 %156, 3
  %158 = shl nuw nsw i32 %147, 2
  %159 = and i32 %158, 4
  %160 = or disjoint i32 %157, %159
  %161 = or disjoint i32 %160, %153
  %162 = getelementptr inbounds nuw i16, ptr %76, i32 %161
  store i16 %151, ptr %162, align 2, !tbaa !36
  %163 = add i32 %147, %25
  %164 = icmp ult i32 %163, 64
  br i1 %164, label %146, label %165, !llvm.loop !38

165:                                              ; preds = %146, %114
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %39, i32 %41) #5, !srcloc !23
  %166 = or disjoint i32 %79, 8
  %167 = getelementptr inbounds nuw half, ptr %27, i32 %166
  %168 = getelementptr i16, ptr %167, i32 %118
  %169 = getelementptr i16, ptr %168, i32 %120
  %170 = load float, ptr %169, align 4, !tbaa !33
  %171 = getelementptr inbounds nuw i16, ptr %167, i32 %125
  %172 = load float, ptr %171, align 4, !tbaa !33
  %173 = getelementptr inbounds nuw i16, ptr %167, i32 %129
  %174 = load float, ptr %173, align 4, !tbaa !33
  %175 = getelementptr inbounds nuw i16, ptr %167, i32 %132
  %176 = load float, ptr %175, align 4, !tbaa !33
  %177 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %170, float %172, float %174, float %176, i32 %136, float %138, float %139, float %140, float %141, float %142, float %143, float %144, float %145) #5, !srcloc !35
  %178 = extractvalue { float, float, float, float, float, float, float, float } %177, 0
  %179 = extractvalue { float, float, float, float, float, float, float, float } %177, 1
  %180 = extractvalue { float, float, float, float, float, float, float, float } %177, 2
  %181 = extractvalue { float, float, float, float, float, float, float, float } %177, 3
  %182 = extractvalue { float, float, float, float, float, float, float, float } %177, 4
  %183 = extractvalue { float, float, float, float, float, float, float, float } %177, 5
  %184 = extractvalue { float, float, float, float, float, float, float, float } %177, 6
  %185 = extractvalue { float, float, float, float, float, float, float, float } %177, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %39, i32 %41) #5, !srcloc !23
  %186 = shl i32 %23, 3
  %187 = and i32 %186, -32
  %188 = getelementptr inbounds nuw float, ptr %75, i32 %187
  %189 = and i32 %116, 1
  %190 = shl i32 %116, 2
  %191 = and i32 %190, -8
  %192 = getelementptr inbounds nuw float, ptr %188, i32 %191
  %193 = getelementptr inbounds nuw float, ptr %192, i32 %189
  store float %178, ptr %193, align 4, !tbaa !33
  %194 = getelementptr inbounds nuw i8, ptr %193, i32 64
  store float %179, ptr %194, align 4, !tbaa !33
  %195 = getelementptr inbounds nuw i8, ptr %193, i32 8
  store float %180, ptr %195, align 4, !tbaa !33
  %196 = getelementptr inbounds nuw i8, ptr %193, i32 72
  store float %181, ptr %196, align 4, !tbaa !33
  %197 = getelementptr inbounds nuw i8, ptr %193, i32 16
  store float %182, ptr %197, align 4, !tbaa !33
  %198 = getelementptr inbounds nuw i8, ptr %193, i32 80
  store float %183, ptr %198, align 4, !tbaa !33
  %199 = getelementptr inbounds nuw i8, ptr %193, i32 24
  store float %184, ptr %199, align 4, !tbaa !33
  %200 = getelementptr inbounds nuw i8, ptr %193, i32 88
  store float %185, ptr %200, align 4, !tbaa !33
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #5
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %39, i32 %41) #5, !srcloc !23
  br i1 %43, label %102, label %219

201:                                              ; preds = %74, %201
  %202 = phi i32 [ %217, %201 ], [ %23, %74 ]
  %203 = lshr i32 %202, 3
  %204 = getelementptr inbounds nuw half, ptr %42, i32 %202
  %205 = load i16, ptr %204, align 2, !tbaa !36
  %206 = and i32 %203, 4
  %207 = and i32 %203, 3
  %208 = lshr i32 %202, 1
  %209 = and i32 %208, 3
  %210 = or disjoint i32 %206, %209
  %211 = shl nuw nsw i32 %210, 3
  %212 = shl nuw nsw i32 %202, 2
  %213 = and i32 %212, 4
  %214 = or disjoint i32 %211, %213
  %215 = or disjoint i32 %214, %207
  %216 = getelementptr inbounds nuw i16, ptr %76, i32 %215
  store i16 %205, ptr %216, align 2, !tbaa !36
  %217 = add i32 %202, %25
  %218 = icmp ult i32 %217, 64
  br i1 %218, label %201, label %114, !llvm.loop !38

219:                                              ; preds = %238, %165
  ret void

220:                                              ; preds = %102, %238
  %221 = phi i32 [ %23, %102 ], [ %239, %238 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #5
  %222 = lshr i32 %221, 3
  %223 = or disjoint i32 %105, %222
  %224 = icmp slt i32 %223, %112
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #5
  %225 = and i32 %221, 7
  %226 = or disjoint i32 %109, %225
  %227 = icmp slt i32 %226, %113
  %228 = and i1 %224, %227
  br i1 %228, label %229, label %238

229:                                              ; preds = %220
  %230 = getelementptr inbounds nuw float, ptr %75, i32 %221
  %231 = load float, ptr %230, align 4, !tbaa !33
  %232 = load i64, ptr %111, align 8, !tbaa !39
  %233 = trunc i64 %232 to i32
  %234 = inttoptr i32 %233 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #5
  %235 = mul i32 %113, %223
  %236 = getelementptr inbounds float, ptr %234, i32 %235
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #5
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #5
  %237 = getelementptr inbounds float, ptr %236, i32 %226
  store float %231, ptr %237, align 4, !tbaa !33
  br label %238

238:                                              ; preds = %220, %229
  %239 = add i32 %221, %25
  %240 = icmp ult i32 %239, 128
  br i1 %240, label %220, label %219, !llvm.loop !40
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
!12 = !{i64 2147655935}
!13 = !{i64 2147657089}
!14 = !{i64 2148788011}
!15 = !{i64 2147656468}
!16 = !{!17, !19, i64 24}
!17 = !{!"_ZTS10KernelArgs", !18, i64 0, !18, i64 8, !18, i64 16, !19, i64 24, !19, i64 28, !19, i64 32}
!18 = !{!"long long", !10, i64 0}
!19 = !{!"int", !10, i64 0}
!20 = !{!17, !19, i64 32}
!21 = !{i64 2147658331}
!22 = !{i64 2147658952}
!23 = !{i64 44485}
!24 = !{i64 2147656675}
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
!35 = !{i64 237729}
!36 = !{!37, !37, i64 0}
!37 = !{!"short", !10, i64 0}
!38 = distinct !{!38, !30}
!39 = !{!17, !18, i64 16}
!40 = distinct !{!40, !30}
