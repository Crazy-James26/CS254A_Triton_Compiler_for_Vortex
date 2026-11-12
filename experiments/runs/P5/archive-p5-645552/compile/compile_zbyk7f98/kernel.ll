; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645552/compile/compile_zbyk7f98/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645552/compile/compile_zbyk7f98/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645552/compile/compile_zbyk7f98/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @attention, ptr @.str.3, ptr @.str.1, i32 18, ptr null }], section "llvm.metadata"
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
  %54 = alloca ptr, align 4
  store ptr %0, ptr %54, align 4, !tbaa !7
  %55 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %54, ptr nonnull @.str, ptr nonnull @.str.1, i32 18, ptr null)
  %56 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #5, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %53) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %53, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %57 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #5, !srcloc !13
  %58 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %57)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %53) #6
  %59 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #5, !srcloc !14
  %60 = inttoptr i32 %59 to ptr
  %61 = icmp ult i32 %56, 2048
  br i1 %61, label %62, label %72

62:                                               ; preds = %1
  %63 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !15
  %64 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %63)
  %65 = shl i32 %64, 10
  %66 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #5, !srcloc !16
  %67 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %66)
  %68 = shl i32 %67, 4
  %69 = add i32 %65, %68
  %70 = shl i32 %67, 11
  %71 = shl i32 %64, 18
  br label %78

72:                                               ; preds = %94, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %73 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #5, !srcloc !17
  %74 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %73)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %75 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #5, !srcloc !18
  %76 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %75)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  %77 = getelementptr inbounds nuw i8, ptr %60, i32 4096
  br i1 %61, label %102, label %99

78:                                               ; preds = %62, %94
  %79 = phi i32 [ %56, %62 ], [ %97, %94 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %38) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %38, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %38) #6
  %80 = lshr i32 %79, 7
  %81 = or disjoint i32 %80, %69
  %82 = icmp slt i32 %81, 8192
  br i1 %82, label %83, label %94

83:                                               ; preds = %78
  %84 = and i32 %79, 127
  %85 = load i64, ptr %55, align 8, !tbaa !20
  %86 = trunc i64 %85 to i32
  %87 = inttoptr i32 %86 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %48) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %48, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %48) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %39) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %39, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %39) #6
  %88 = and i32 %79, 1920
  %89 = or disjoint i32 %70, %88
  %90 = getelementptr i8, ptr %87, i32 %71
  %91 = getelementptr half, ptr %90, i32 %89
  %92 = getelementptr inbounds nuw half, ptr %91, i32 %84
  %93 = load half, ptr %92, align 2, !tbaa !23
  br label %94

94:                                               ; preds = %78, %83
  %95 = phi half [ %93, %83 ], [ 0xH0000, %78 ]
  %96 = getelementptr inbounds nuw half, ptr %60, i32 %79
  store half %95, ptr %96, align 2, !tbaa !23
  %97 = add i32 %79, %58
  %98 = icmp ult i32 %97, 2048
  br i1 %98, label %78, label %72, !llvm.loop !25

99:                                               ; preds = %102, %72
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %23) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %23) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  %100 = getelementptr inbounds nuw i8, ptr %60, i32 12288
  %101 = icmp ult i32 %56, 16
  br i1 %101, label %109, label %107

102:                                              ; preds = %72, %102
  %103 = phi i32 [ %105, %102 ], [ %56, %72 ]
  %104 = getelementptr inbounds nuw float, ptr %77, i32 %103
  store float 0.000000e+00, ptr %104, align 4, !tbaa !27
  %105 = add i32 %103, %58
  %106 = icmp ult i32 %105, 2048
  br i1 %106, label %102, label %99, !llvm.loop !29

107:                                              ; preds = %109, %99
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  %108 = getelementptr inbounds nuw i8, ptr %60, i32 12352
  br i1 %101, label %153, label %114

109:                                              ; preds = %99, %109
  %110 = phi i32 [ %112, %109 ], [ %56, %99 ]
  %111 = getelementptr inbounds nuw float, ptr %100, i32 %110
  store float 0xFFF0000000000000, ptr %111, align 4, !tbaa !27
  %112 = add i32 %110, %58
  %113 = icmp ult i32 %112, 16
  br i1 %113, label %109, label %107, !llvm.loop !30

114:                                              ; preds = %153, %107
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %25) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %25, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %25) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  %115 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #5, !srcloc !16
  %116 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %115)
  %117 = shl i32 %116, 4
  %118 = add i32 %117, 16
  %119 = icmp slt i32 %118, 1024
  %120 = getelementptr inbounds nuw i8, ptr %60, i32 12416
  %121 = icmp ult i32 %56, 1024
  %122 = getelementptr inbounds nuw i8, ptr %55, i32 8
  %123 = getelementptr inbounds nuw i8, ptr %60, i32 14464
  %124 = icmp ult i32 %56, 128
  %125 = getelementptr inbounds nuw i8, ptr %60, i32 14976
  %126 = getelementptr inbounds nuw i8, ptr %60, i32 15040
  %127 = getelementptr inbounds nuw i8, ptr %60, i32 15104
  %128 = getelementptr inbounds nuw i8, ptr %60, i32 15616
  %129 = getelementptr inbounds nuw i8, ptr %55, i32 16
  %130 = getelementptr inbounds nuw i8, ptr %60, i32 15680
  %131 = getelementptr inbounds nuw i8, ptr %60, i32 15744
  %132 = getelementptr inbounds nuw i8, ptr %60, i32 14468
  %133 = getelementptr inbounds nuw i8, ptr %60, i32 14472
  %134 = getelementptr inbounds nuw i8, ptr %60, i32 14476
  %135 = getelementptr inbounds nuw i8, ptr %60, i32 14480
  %136 = getelementptr inbounds nuw i8, ptr %60, i32 14484
  %137 = getelementptr inbounds nuw i8, ptr %60, i32 14488
  %138 = getelementptr inbounds nuw i8, ptr %60, i32 14492
  %139 = getelementptr inbounds nuw i8, ptr %60, i32 15108
  %140 = getelementptr inbounds nuw i8, ptr %60, i32 15112
  %141 = getelementptr inbounds nuw i8, ptr %60, i32 15116
  %142 = getelementptr inbounds nuw i8, ptr %60, i32 15120
  %143 = getelementptr inbounds nuw i8, ptr %60, i32 15124
  %144 = getelementptr inbounds nuw i8, ptr %60, i32 15128
  %145 = getelementptr inbounds nuw i8, ptr %60, i32 15132
  %146 = getelementptr inbounds nuw i8, ptr %60, i32 15108
  %147 = getelementptr inbounds nuw i8, ptr %60, i32 15112
  %148 = getelementptr inbounds nuw i8, ptr %60, i32 15116
  %149 = getelementptr inbounds nuw i8, ptr %60, i32 15120
  %150 = getelementptr inbounds nuw i8, ptr %60, i32 15124
  %151 = getelementptr inbounds nuw i8, ptr %60, i32 15128
  %152 = getelementptr inbounds nuw i8, ptr %60, i32 15132
  br label %158

153:                                              ; preds = %107, %153
  %154 = phi i32 [ %156, %153 ], [ %56, %107 ]
  %155 = getelementptr inbounds nuw float, ptr %108, i32 %154
  store float 0.000000e+00, ptr %155, align 4, !tbaa !27
  %156 = add i32 %154, %58
  %157 = icmp ult i32 %156, 16
  br i1 %157, label %153, label %114, !llvm.loop !31

158:                                              ; preds = %649, %114
  %159 = phi i32 [ 0, %114 ], [ %650, %649 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %40) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %40, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %40) #6
  br i1 %119, label %160, label %161

160:                                              ; preds = %158
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %41) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %41, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %41) #6
  br label %161

161:                                              ; preds = %158, %160
  %162 = phi i32 [ %118, %160 ], [ 1024, %158 ]
  %163 = icmp slt i32 %159, %162
  br i1 %163, label %171, label %164

164:                                              ; preds = %161
  br i1 %61, label %165, label %658

165:                                              ; preds = %164
  %166 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #5, !srcloc !32
  %167 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %166)
  %168 = shl i32 %167, 7
  %169 = getelementptr inbounds nuw i8, ptr %55, i32 24
  %170 = shl i32 %116, 11
  br label %659

171:                                              ; preds = %161
  br i1 %121, label %172, label %177

172:                                              ; preds = %171
  %173 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !15
  %174 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %173)
  %175 = shl i32 %174, 10
  %176 = or i32 %175, %159
  br label %178

177:                                              ; preds = %178, %171
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %26) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %26, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %26) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  br i1 %124, label %193, label %198

178:                                              ; preds = %172, %178
  %179 = phi i32 [ %56, %172 ], [ %191, %178 ]
  %180 = load i64, ptr %122, align 8, !tbaa !33
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %49) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %49, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %49) #6
  %181 = trunc i64 %180 to i32
  %182 = inttoptr i32 %181 to ptr
  %183 = and i32 %179, 7
  %184 = or i32 %183, %176
  %185 = shl i32 %184, 8
  %186 = getelementptr inbounds i8, ptr %182, i32 %185
  %187 = lshr i32 %179, 3
  %188 = getelementptr inbounds nuw half, ptr %186, i32 %187
  %189 = load half, ptr %188, align 2, !tbaa !23
  %190 = getelementptr inbounds nuw half, ptr %120, i32 %179
  store half %189, ptr %190, align 2, !tbaa !23
  %191 = add i32 %179, %58
  %192 = icmp ult i32 %191, 1024
  br i1 %192, label %178, label %177, !llvm.loop !34

193:                                              ; preds = %177, %214
  %194 = phi i32 [ %216, %214 ], [ %56, %177 ]
  %195 = shl nuw nsw i32 %194, 4
  %196 = and i32 %195, 1920
  %197 = and i32 %194, 7
  br label %218

198:                                              ; preds = %214, %177
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %27) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %27, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %27) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  br i1 %101, label %199, label %320

199:                                              ; preds = %198
  %200 = icmp samesign ult i32 %159, 1024
  %201 = icmp samesign ult i32 %159, 1024
  %202 = or disjoint i32 %159, 2
  %203 = icmp samesign ult i32 %159, 1024
  %204 = or disjoint i32 %159, 3
  %205 = icmp samesign ult i32 %159, 1024
  %206 = or disjoint i32 %159, 4
  %207 = icmp samesign ult i32 %159, 1024
  %208 = or disjoint i32 %159, 5
  %209 = icmp samesign ult i32 %159, 1024
  %210 = or disjoint i32 %159, 6
  %211 = icmp samesign ult i32 %159, 1024
  %212 = or disjoint i32 %159, 7
  %213 = icmp samesign ult i32 %159, 1024
  br label %235

214:                                              ; preds = %218
  %215 = getelementptr inbounds nuw float, ptr %123, i32 %194
  store float %231, ptr %215, align 4, !tbaa !27
  %216 = add i32 %194, %58
  %217 = icmp ult i32 %216, 128
  br i1 %217, label %193, label %198, !llvm.loop !35

218:                                              ; preds = %193, %218
  %219 = phi i32 [ 0, %193 ], [ %232, %218 ]
  %220 = phi float [ 0.000000e+00, %193 ], [ %231, %218 ]
  %221 = or disjoint i32 %219, %196
  %222 = getelementptr inbounds nuw half, ptr %60, i32 %221
  %223 = load half, ptr %222, align 2, !tbaa !23
  %224 = fpext contract half %223 to float
  %225 = shl nuw nsw i32 %219, 3
  %226 = or disjoint i32 %225, %197
  %227 = getelementptr inbounds nuw half, ptr %120, i32 %226
  %228 = load half, ptr %227, align 2, !tbaa !23
  %229 = fpext contract half %228 to float
  %230 = fmul contract float %224, %229
  %231 = fadd contract float %220, %230
  %232 = add nuw nsw i32 %219, 1
  %233 = icmp eq i32 %232, 128
  br i1 %233, label %214, label %218, !llvm.loop !36

234:                                              ; preds = %314
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %28) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %28, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %28) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  br label %324

235:                                              ; preds = %199, %314
  %236 = phi i32 [ %56, %199 ], [ %318, %314 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %42) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %42, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %42) #6
  %237 = or disjoint i32 %236, %117
  %238 = icmp sle i32 %159, %237
  %239 = and i1 %200, %238
  br i1 %239, label %240, label %245

240:                                              ; preds = %235
  %241 = shl nuw nsw i32 %236, 5
  %242 = getelementptr inbounds nuw i8, ptr %123, i32 %241
  %243 = load float, ptr %242, align 4, !tbaa !27
  %244 = fmul contract float %243, 0x3FB6A09E60000000
  br label %245

245:                                              ; preds = %235, %240
  %246 = phi contract float [ %244, %240 ], [ 0xFFF0000000000000, %235 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #6
  %247 = icmp slt i32 %159, %237
  %248 = and i1 %247, %201
  br i1 %248, label %249, label %254

249:                                              ; preds = %245
  %250 = shl nuw nsw i32 %236, 5
  %251 = getelementptr inbounds nuw i8, ptr %132, i32 %250
  %252 = load float, ptr %251, align 4, !tbaa !27
  %253 = fmul contract float %252, 0x3FB6A09E60000000
  br label %254

254:                                              ; preds = %245, %249
  %255 = phi contract float [ %253, %249 ], [ 0xFFF0000000000000, %245 ]
  %256 = call contract float @llvm.maxnum.f32(float %246, float %255)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #6
  %257 = icmp sle i32 %202, %237
  %258 = and i1 %257, %203
  br i1 %258, label %259, label %264

259:                                              ; preds = %254
  %260 = shl nuw nsw i32 %236, 5
  %261 = getelementptr inbounds nuw i8, ptr %133, i32 %260
  %262 = load float, ptr %261, align 4, !tbaa !27
  %263 = fmul contract float %262, 0x3FB6A09E60000000
  br label %264

264:                                              ; preds = %259, %254
  %265 = phi contract float [ %263, %259 ], [ 0xFFF0000000000000, %254 ]
  %266 = call contract float @llvm.maxnum.f32(float %256, float %265)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #6
  %267 = icmp sle i32 %204, %237
  %268 = and i1 %267, %205
  br i1 %268, label %269, label %274

269:                                              ; preds = %264
  %270 = shl nuw nsw i32 %236, 5
  %271 = getelementptr inbounds nuw i8, ptr %134, i32 %270
  %272 = load float, ptr %271, align 4, !tbaa !27
  %273 = fmul contract float %272, 0x3FB6A09E60000000
  br label %274

274:                                              ; preds = %269, %264
  %275 = phi contract float [ %273, %269 ], [ 0xFFF0000000000000, %264 ]
  %276 = call contract float @llvm.maxnum.f32(float %266, float %275)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #6
  %277 = icmp sle i32 %206, %237
  %278 = and i1 %277, %207
  br i1 %278, label %279, label %284

279:                                              ; preds = %274
  %280 = shl nuw nsw i32 %236, 5
  %281 = getelementptr inbounds nuw i8, ptr %135, i32 %280
  %282 = load float, ptr %281, align 4, !tbaa !27
  %283 = fmul contract float %282, 0x3FB6A09E60000000
  br label %284

284:                                              ; preds = %279, %274
  %285 = phi contract float [ %283, %279 ], [ 0xFFF0000000000000, %274 ]
  %286 = call contract float @llvm.maxnum.f32(float %276, float %285)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #6
  %287 = icmp sle i32 %208, %237
  %288 = and i1 %287, %209
  br i1 %288, label %289, label %294

289:                                              ; preds = %284
  %290 = shl nuw nsw i32 %236, 5
  %291 = getelementptr inbounds nuw i8, ptr %136, i32 %290
  %292 = load float, ptr %291, align 4, !tbaa !27
  %293 = fmul contract float %292, 0x3FB6A09E60000000
  br label %294

294:                                              ; preds = %289, %284
  %295 = phi contract float [ %293, %289 ], [ 0xFFF0000000000000, %284 ]
  %296 = call contract float @llvm.maxnum.f32(float %286, float %295)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #6
  %297 = icmp sle i32 %210, %237
  %298 = and i1 %297, %211
  br i1 %298, label %299, label %304

299:                                              ; preds = %294
  %300 = shl nuw nsw i32 %236, 5
  %301 = getelementptr inbounds nuw i8, ptr %137, i32 %300
  %302 = load float, ptr %301, align 4, !tbaa !27
  %303 = fmul contract float %302, 0x3FB6A09E60000000
  br label %304

304:                                              ; preds = %299, %294
  %305 = phi contract float [ %303, %299 ], [ 0xFFF0000000000000, %294 ]
  %306 = call contract float @llvm.maxnum.f32(float %296, float %305)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #6
  %307 = icmp sle i32 %212, %237
  %308 = and i1 %307, %213
  br i1 %308, label %309, label %314

309:                                              ; preds = %304
  %310 = shl nuw nsw i32 %236, 5
  %311 = getelementptr inbounds nuw i8, ptr %138, i32 %310
  %312 = load float, ptr %311, align 4, !tbaa !27
  %313 = fmul contract float %312, 0x3FB6A09E60000000
  br label %314

314:                                              ; preds = %309, %304
  %315 = phi contract float [ %313, %309 ], [ 0xFFF0000000000000, %304 ]
  %316 = call contract float @llvm.maxnum.f32(float %306, float %315)
  %317 = getelementptr inbounds nuw float, ptr %125, i32 %236
  store float %316, ptr %317, align 4, !tbaa !27
  %318 = add i32 %236, %58
  %319 = icmp ult i32 %318, 16
  br i1 %319, label %235, label %234, !llvm.loop !37

320:                                              ; preds = %198
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %28) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %28, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %28) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  br label %321

321:                                              ; preds = %380, %320
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %29) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %29, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %29) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  br i1 %124, label %322, label %385

322:                                              ; preds = %321
  %323 = icmp samesign ult i32 %159, 1024
  br label %386

324:                                              ; preds = %234, %380
  %325 = phi i32 [ %383, %380 ], [ %56, %234 ]
  %326 = getelementptr inbounds nuw float, ptr %100, i32 %325
  %327 = load float, ptr %326, align 4, !tbaa !27
  %328 = getelementptr inbounds nuw float, ptr %125, i32 %325
  %329 = load float, ptr %328, align 4, !tbaa !27
  %330 = call contract float @llvm.maxnum.f32(float %327, float %329)
  %331 = fsub contract float %327, %330
  %332 = fcmp uno float %331, 0.000000e+00
  br i1 %332, label %380, label %333

333:                                              ; preds = %324
  %334 = fcmp contract ogt float %331, 0x40562E4300000000
  br i1 %334, label %380, label %335

335:                                              ; preds = %333
  %336 = fcmp contract olt float %331, 0xC059FE36A0000000
  br i1 %336, label %380, label %337

337:                                              ; preds = %335
  %338 = fmul contract float %331, 0x3FF7154760000000
  %339 = fcmp contract oge float %338, 0.000000e+00
  %340 = select contract i1 %339, float 5.000000e-01, float -5.000000e-01
  %341 = fadd contract float %338, %340
  %342 = fptosi float %341 to i32
  %343 = sitofp i32 %342 to float
  %344 = fmul contract float %343, 0x3FE62E4000000000
  %345 = fsub contract float %331, %344
  %346 = fmul contract float %343, 0x3EB7F7D1C0000000
  %347 = fsub contract float %345, %346
  %348 = fmul contract float %347, 0x3EFA01A020000000
  %349 = fadd contract float %348, 0x3F2A01A020000000
  %350 = fmul contract float %347, %349
  %351 = fadd contract float %350, 0x3F56C16C20000000
  %352 = fmul contract float %347, %351
  %353 = fadd contract float %352, 0x3F81111120000000
  %354 = fmul contract float %347, %353
  %355 = fadd contract float %354, 0x3FA5555560000000
  %356 = fmul contract float %347, %355
  %357 = fadd contract float %356, 0x3FC5555560000000
  %358 = fmul contract float %347, %357
  %359 = fadd contract float %358, 5.000000e-01
  %360 = fmul contract float %347, %359
  %361 = fadd contract float %360, 1.000000e+00
  %362 = fmul contract float %347, %361
  %363 = fadd contract float %362, 1.000000e+00
  %364 = icmp sgt i32 %342, 127
  br i1 %364, label %365, label %368

365:                                              ; preds = %337
  %366 = fmul contract float %363, 0x47E0000000000000
  %367 = fmul contract float %366, 2.000000e+00
  br label %380

368:                                              ; preds = %337
  %369 = icmp slt i32 %342, -126
  %370 = shl i32 %342, 23
  br i1 %369, label %371, label %376

371:                                              ; preds = %368
  %372 = add i32 %370, 1266679808
  %373 = bitcast i32 %372 to float
  %374 = fmul contract float %363, %373
  %375 = fmul contract float %374, 0x3E70000000000000
  br label %380

376:                                              ; preds = %368
  %377 = add nsw i32 %370, 1065353216
  %378 = bitcast i32 %377 to float
  %379 = fmul contract float %363, %378
  br label %380

380:                                              ; preds = %324, %333, %335, %365, %371, %376
  %381 = phi float [ %331, %324 ], [ 0x7FF0000000000000, %333 ], [ 0.000000e+00, %335 ], [ %367, %365 ], [ %375, %371 ], [ %379, %376 ]
  %382 = getelementptr inbounds nuw float, ptr %126, i32 %325
  store float %381, ptr %382, align 4, !tbaa !27
  %383 = add i32 %325, %58
  %384 = icmp ult i32 %383, 16
  br i1 %384, label %324, label %321, !llvm.loop !38

385:                                              ; preds = %454, %321
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %30) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %30, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %30) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  br i1 %101, label %468, label %459

386:                                              ; preds = %322, %454
  %387 = phi i32 [ %56, %322 ], [ %457, %454 ]
  %388 = and i32 %387, 7
  %389 = or disjoint i32 %388, %159
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %44) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %44, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %44) #6
  %390 = lshr i32 %387, 3
  %391 = or disjoint i32 %390, %117
  %392 = icmp sle i32 %389, %391
  %393 = and i1 %323, %392
  br i1 %393, label %394, label %398

394:                                              ; preds = %386
  %395 = getelementptr inbounds nuw float, ptr %123, i32 %387
  %396 = load float, ptr %395, align 4, !tbaa !27
  %397 = fmul contract float %396, 0x3FB6A09E60000000
  br label %398

398:                                              ; preds = %386, %394
  %399 = phi contract float [ %397, %394 ], [ 0xFFF0000000000000, %386 ]
  %400 = getelementptr inbounds nuw float, ptr %100, i32 %390
  %401 = load float, ptr %400, align 4, !tbaa !27
  %402 = getelementptr inbounds nuw float, ptr %125, i32 %390
  %403 = load float, ptr %402, align 4, !tbaa !27
  %404 = call contract float @llvm.maxnum.f32(float %401, float %403)
  %405 = fsub contract float %399, %404
  %406 = fcmp uno float %405, 0.000000e+00
  br i1 %406, label %454, label %407

407:                                              ; preds = %398
  %408 = fcmp contract ogt float %405, 0x40562E4300000000
  br i1 %408, label %454, label %409

409:                                              ; preds = %407
  %410 = fcmp contract olt float %405, 0xC059FE36A0000000
  br i1 %410, label %454, label %411

411:                                              ; preds = %409
  %412 = fmul contract float %405, 0x3FF7154760000000
  %413 = fcmp contract oge float %412, 0.000000e+00
  %414 = select contract i1 %413, float 5.000000e-01, float -5.000000e-01
  %415 = fadd contract float %412, %414
  %416 = fptosi float %415 to i32
  %417 = sitofp i32 %416 to float
  %418 = fmul contract float %417, 0x3FE62E4000000000
  %419 = fsub contract float %405, %418
  %420 = fmul contract float %417, 0x3EB7F7D1C0000000
  %421 = fsub contract float %419, %420
  %422 = fmul contract float %421, 0x3EFA01A020000000
  %423 = fadd contract float %422, 0x3F2A01A020000000
  %424 = fmul contract float %421, %423
  %425 = fadd contract float %424, 0x3F56C16C20000000
  %426 = fmul contract float %421, %425
  %427 = fadd contract float %426, 0x3F81111120000000
  %428 = fmul contract float %421, %427
  %429 = fadd contract float %428, 0x3FA5555560000000
  %430 = fmul contract float %421, %429
  %431 = fadd contract float %430, 0x3FC5555560000000
  %432 = fmul contract float %421, %431
  %433 = fadd contract float %432, 5.000000e-01
  %434 = fmul contract float %421, %433
  %435 = fadd contract float %434, 1.000000e+00
  %436 = fmul contract float %421, %435
  %437 = fadd contract float %436, 1.000000e+00
  %438 = icmp sgt i32 %416, 127
  br i1 %438, label %439, label %442

439:                                              ; preds = %411
  %440 = fmul contract float %437, 0x47E0000000000000
  %441 = fmul contract float %440, 2.000000e+00
  br label %454

442:                                              ; preds = %411
  %443 = icmp slt i32 %416, -126
  %444 = shl i32 %416, 23
  br i1 %443, label %445, label %450

445:                                              ; preds = %442
  %446 = add i32 %444, 1266679808
  %447 = bitcast i32 %446 to float
  %448 = fmul contract float %437, %447
  %449 = fmul contract float %448, 0x3E70000000000000
  br label %454

450:                                              ; preds = %442
  %451 = add nsw i32 %444, 1065353216
  %452 = bitcast i32 %451 to float
  %453 = fmul contract float %437, %452
  br label %454

454:                                              ; preds = %398, %407, %409, %439, %445, %450
  %455 = phi float [ %405, %398 ], [ 0x7FF0000000000000, %407 ], [ 0.000000e+00, %409 ], [ %441, %439 ], [ %449, %445 ], [ %453, %450 ]
  %456 = getelementptr inbounds nuw float, ptr %127, i32 %387
  store float %455, ptr %456, align 4, !tbaa !27
  %457 = add i32 %387, %58
  %458 = icmp ult i32 %457, 128
  br i1 %458, label %386, label %385, !llvm.loop !39

459:                                              ; preds = %468, %385
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %31) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %31, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %31) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  br i1 %121, label %460, label %497

460:                                              ; preds = %459
  %461 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !15
  %462 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %461)
  %463 = shl i32 %462, 10
  %464 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #5, !srcloc !32
  %465 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %464)
  %466 = shl i32 %465, 7
  %467 = shl i32 %462, 18
  br label %498

468:                                              ; preds = %385, %468
  %469 = phi i32 [ %495, %468 ], [ %56, %385 ]
  %470 = shl nuw nsw i32 %469, 5
  %471 = getelementptr inbounds nuw i8, ptr %127, i32 %470
  %472 = load float, ptr %471, align 4, !tbaa !27
  %473 = getelementptr inbounds nuw i8, ptr %139, i32 %470
  %474 = load float, ptr %473, align 4, !tbaa !27
  %475 = fadd contract float %472, %474
  %476 = getelementptr inbounds nuw i8, ptr %140, i32 %470
  %477 = load float, ptr %476, align 4, !tbaa !27
  %478 = fadd contract float %475, %477
  %479 = getelementptr inbounds nuw i8, ptr %141, i32 %470
  %480 = load float, ptr %479, align 4, !tbaa !27
  %481 = fadd contract float %478, %480
  %482 = getelementptr inbounds nuw i8, ptr %142, i32 %470
  %483 = load float, ptr %482, align 4, !tbaa !27
  %484 = fadd contract float %481, %483
  %485 = getelementptr inbounds nuw i8, ptr %143, i32 %470
  %486 = load float, ptr %485, align 4, !tbaa !27
  %487 = fadd contract float %484, %486
  %488 = getelementptr inbounds nuw i8, ptr %144, i32 %470
  %489 = load float, ptr %488, align 4, !tbaa !27
  %490 = fadd contract float %487, %489
  %491 = getelementptr inbounds nuw i8, ptr %145, i32 %470
  %492 = load float, ptr %491, align 4, !tbaa !27
  %493 = fadd contract float %490, %492
  %494 = getelementptr inbounds nuw float, ptr %128, i32 %469
  store float %493, ptr %494, align 4, !tbaa !27
  %495 = add i32 %469, %58
  %496 = icmp ult i32 %495, 16
  br i1 %496, label %468, label %459, !llvm.loop !40

497:                                              ; preds = %517, %459
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %32) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %32, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %32) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  br i1 %61, label %523, label %522

498:                                              ; preds = %460, %517
  %499 = phi i32 [ %56, %460 ], [ %520, %517 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %50) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %50, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %50) #6
  %500 = lshr i32 %499, 7
  %501 = or disjoint i32 %500, %159
  %502 = add i32 %463, %501
  %503 = icmp slt i32 %502, 8192
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #6
  %504 = and i32 %499, 127
  %505 = or disjoint i32 %466, %504
  %506 = icmp slt i32 %505, 128
  %507 = and i1 %503, %506
  br i1 %507, label %508, label %517

508:                                              ; preds = %498
  %509 = load i64, ptr %129, align 8, !tbaa !41
  %510 = trunc i64 %509 to i32
  %511 = inttoptr i32 %510 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %51) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %51, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %51) #6
  %512 = getelementptr i8, ptr %511, i32 %467
  %513 = shl i32 %501, 8
  %514 = getelementptr i8, ptr %512, i32 %513
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #6
  %515 = getelementptr inbounds half, ptr %514, i32 %505
  %516 = load half, ptr %515, align 2, !tbaa !23
  br label %517

517:                                              ; preds = %498, %508
  %518 = phi half [ %516, %508 ], [ 0xH0000, %498 ]
  %519 = getelementptr inbounds nuw half, ptr %120, i32 %499
  store half %518, ptr %519, align 2, !tbaa !23
  %520 = add i32 %499, %58
  %521 = icmp ult i32 %520, 1024
  br i1 %521, label %498, label %497, !llvm.loop !42

522:                                              ; preds = %523, %497
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %33) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %33, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %33) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  br i1 %101, label %615, label %625

523:                                              ; preds = %497, %523
  %524 = phi i32 [ %612, %523 ], [ %56, %497 ]
  %525 = lshr i32 %524, 7
  %526 = and i32 %524, 127
  %527 = getelementptr inbounds nuw float, ptr %77, i32 %524
  %528 = load float, ptr %527, align 4, !tbaa !27
  %529 = getelementptr inbounds nuw float, ptr %126, i32 %525
  %530 = load float, ptr %529, align 4, !tbaa !27
  %531 = fmul contract float %528, %530
  %532 = shl nuw nsw i32 %525, 5
  %533 = getelementptr inbounds nuw i8, ptr %127, i32 %532
  %534 = load float, ptr %533, align 4, !tbaa !27
  %535 = fptrunc contract float %534 to half
  %536 = fpext contract half %535 to float
  %537 = getelementptr inbounds nuw half, ptr %120, i32 %526
  %538 = load half, ptr %537, align 2, !tbaa !23
  %539 = fpext contract half %538 to float
  %540 = fmul contract float %536, %539
  %541 = fadd contract float %531, %540
  %542 = getelementptr inbounds nuw i8, ptr %146, i32 %532
  %543 = load float, ptr %542, align 4, !tbaa !27
  %544 = fptrunc contract float %543 to half
  %545 = fpext contract half %544 to float
  %546 = or disjoint i32 %526, 128
  %547 = getelementptr inbounds nuw half, ptr %120, i32 %546
  %548 = load half, ptr %547, align 2, !tbaa !23
  %549 = fpext contract half %548 to float
  %550 = fmul contract float %545, %549
  %551 = fadd contract float %541, %550
  %552 = getelementptr inbounds nuw i8, ptr %147, i32 %532
  %553 = load float, ptr %552, align 4, !tbaa !27
  %554 = fptrunc contract float %553 to half
  %555 = fpext contract half %554 to float
  %556 = or disjoint i32 %526, 256
  %557 = getelementptr inbounds nuw half, ptr %120, i32 %556
  %558 = load half, ptr %557, align 2, !tbaa !23
  %559 = fpext contract half %558 to float
  %560 = fmul contract float %555, %559
  %561 = fadd contract float %551, %560
  %562 = getelementptr inbounds nuw i8, ptr %148, i32 %532
  %563 = load float, ptr %562, align 4, !tbaa !27
  %564 = fptrunc contract float %563 to half
  %565 = fpext contract half %564 to float
  %566 = or disjoint i32 %526, 384
  %567 = getelementptr inbounds nuw half, ptr %120, i32 %566
  %568 = load half, ptr %567, align 2, !tbaa !23
  %569 = fpext contract half %568 to float
  %570 = fmul contract float %565, %569
  %571 = fadd contract float %561, %570
  %572 = getelementptr inbounds nuw i8, ptr %149, i32 %532
  %573 = load float, ptr %572, align 4, !tbaa !27
  %574 = fptrunc contract float %573 to half
  %575 = fpext contract half %574 to float
  %576 = or disjoint i32 %526, 512
  %577 = getelementptr inbounds nuw half, ptr %120, i32 %576
  %578 = load half, ptr %577, align 2, !tbaa !23
  %579 = fpext contract half %578 to float
  %580 = fmul contract float %575, %579
  %581 = fadd contract float %571, %580
  %582 = getelementptr inbounds nuw i8, ptr %150, i32 %532
  %583 = load float, ptr %582, align 4, !tbaa !27
  %584 = fptrunc contract float %583 to half
  %585 = fpext contract half %584 to float
  %586 = or disjoint i32 %526, 640
  %587 = getelementptr inbounds nuw half, ptr %120, i32 %586
  %588 = load half, ptr %587, align 2, !tbaa !23
  %589 = fpext contract half %588 to float
  %590 = fmul contract float %585, %589
  %591 = fadd contract float %581, %590
  %592 = getelementptr inbounds nuw i8, ptr %151, i32 %532
  %593 = load float, ptr %592, align 4, !tbaa !27
  %594 = fptrunc contract float %593 to half
  %595 = fpext contract half %594 to float
  %596 = or disjoint i32 %526, 768
  %597 = getelementptr inbounds nuw half, ptr %120, i32 %596
  %598 = load half, ptr %597, align 2, !tbaa !23
  %599 = fpext contract half %598 to float
  %600 = fmul contract float %595, %599
  %601 = fadd contract float %591, %600
  %602 = getelementptr inbounds nuw i8, ptr %152, i32 %532
  %603 = load float, ptr %602, align 4, !tbaa !27
  %604 = fptrunc contract float %603 to half
  %605 = fpext contract half %604 to float
  %606 = or disjoint i32 %526, 896
  %607 = getelementptr inbounds nuw half, ptr %120, i32 %606
  %608 = load half, ptr %607, align 2, !tbaa !23
  %609 = fpext contract half %608 to float
  %610 = fmul contract float %605, %609
  %611 = fadd contract float %601, %610
  store float %611, ptr %527, align 4, !tbaa !27
  %612 = add i32 %524, %58
  %613 = icmp ult i32 %612, 2048
  br i1 %613, label %523, label %522, !llvm.loop !43

614:                                              ; preds = %615
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  br label %627

615:                                              ; preds = %522, %615
  %616 = phi i32 [ %623, %615 ], [ %56, %522 ]
  %617 = getelementptr inbounds nuw float, ptr %100, i32 %616
  %618 = load float, ptr %617, align 4, !tbaa !27
  %619 = getelementptr inbounds nuw float, ptr %125, i32 %616
  %620 = load float, ptr %619, align 4, !tbaa !27
  %621 = call contract float @llvm.maxnum.f32(float %618, float %620)
  %622 = getelementptr inbounds nuw float, ptr %130, i32 %616
  store float %621, ptr %622, align 4, !tbaa !27
  %623 = add i32 %616, %58
  %624 = icmp ult i32 %623, 16
  br i1 %624, label %615, label %614, !llvm.loop !44

625:                                              ; preds = %522
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  br label %626

626:                                              ; preds = %627, %625
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %35) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %35, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %35) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  br i1 %101, label %641, label %648

627:                                              ; preds = %614, %627
  %628 = phi i32 [ %638, %627 ], [ %56, %614 ]
  %629 = getelementptr inbounds nuw float, ptr %126, i32 %628
  %630 = load float, ptr %629, align 4, !tbaa !27
  %631 = getelementptr inbounds nuw float, ptr %108, i32 %628
  %632 = load float, ptr %631, align 4, !tbaa !27
  %633 = fmul contract float %630, %632
  %634 = getelementptr inbounds nuw float, ptr %128, i32 %628
  %635 = load float, ptr %634, align 4, !tbaa !27
  %636 = fadd contract float %633, %635
  %637 = getelementptr inbounds nuw float, ptr %131, i32 %628
  store float %636, ptr %637, align 4, !tbaa !27
  %638 = add i32 %628, %58
  %639 = icmp ult i32 %638, 16
  br i1 %639, label %627, label %626, !llvm.loop !45

640:                                              ; preds = %641
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  br label %651

641:                                              ; preds = %626, %641
  %642 = phi i32 [ %646, %641 ], [ %56, %626 ]
  %643 = getelementptr inbounds nuw float, ptr %130, i32 %642
  %644 = load float, ptr %643, align 4, !tbaa !27
  %645 = getelementptr inbounds nuw float, ptr %100, i32 %642
  store float %644, ptr %645, align 4, !tbaa !27
  %646 = add i32 %642, %58
  %647 = icmp ult i32 %646, 16
  br i1 %647, label %641, label %640, !llvm.loop !46

648:                                              ; preds = %626
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  br label %649

649:                                              ; preds = %651, %648
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %37) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %37, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %37) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #6
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %76) #6, !srcloc !19
  %650 = add nuw nsw i32 %159, 8
  br label %158, !llvm.loop !47

651:                                              ; preds = %640, %651
  %652 = phi i32 [ %656, %651 ], [ %56, %640 ]
  %653 = getelementptr inbounds nuw float, ptr %131, i32 %652
  %654 = load float, ptr %653, align 4, !tbaa !27
  %655 = getelementptr inbounds nuw float, ptr %108, i32 %652
  store float %654, ptr %655, align 4, !tbaa !27
  %656 = add i32 %652, %58
  %657 = icmp ult i32 %656, 16
  br i1 %657, label %651, label %649, !llvm.loop !48

658:                                              ; preds = %685, %164
  ret void

659:                                              ; preds = %165, %685
  %660 = phi i32 [ %56, %165 ], [ %686, %685 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %45) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %45, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %45) #6
  %661 = lshr i32 %660, 7
  %662 = or disjoint i32 %661, %117
  %663 = icmp slt i32 %662, 1024
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #6
  %664 = and i32 %660, 127
  %665 = or disjoint i32 %168, %664
  %666 = icmp slt i32 %665, 128
  %667 = and i1 %663, %666
  br i1 %667, label %668, label %685

668:                                              ; preds = %659
  %669 = getelementptr inbounds nuw float, ptr %77, i32 %660
  %670 = load float, ptr %669, align 4, !tbaa !27
  %671 = getelementptr inbounds nuw float, ptr %108, i32 %661
  %672 = load float, ptr %671, align 4, !tbaa !27
  %673 = fdiv contract float %670, %672
  %674 = load i64, ptr %169, align 8, !tbaa !49
  %675 = trunc i64 %674 to i32
  %676 = inttoptr i32 %675 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %52) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %52, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %677 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #5, !srcloc !15
  %678 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %677)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %52) #6
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %46) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %46, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %46) #6
  %679 = and i32 %660, 1920
  %680 = or disjoint i32 %679, %170
  %681 = shl i32 %678, 19
  %682 = getelementptr i8, ptr %676, i32 %681
  %683 = getelementptr float, ptr %682, i32 %680
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #6
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #6
  %684 = getelementptr inbounds float, ptr %683, i32 %665
  store float %673, ptr %684, align 4, !tbaa !27
  br label %685

685:                                              ; preds = %659, %668
  %686 = add i32 %660, %58
  %687 = icmp ult i32 %686, 2048
  br i1 %687, label %659, label %658, !llvm.loop !50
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
!12 = !{i64 2147662672}
!13 = !{i64 2147663826}
!14 = !{i64 2148711391}
!15 = !{i64 2147663412}
!16 = !{i64 2147663205}
!17 = !{i64 2147665068}
!18 = !{i64 2147665689}
!19 = !{i64 51222}
!20 = !{!21, !22, i64 0}
!21 = !{!"_ZTS10KernelArgs", !22, i64 0, !22, i64 8, !22, i64 16, !22, i64 24}
!22 = !{!"long long", !10, i64 0}
!23 = !{!24, !24, i64 0}
!24 = !{!"_Float16", !10, i64 0}
!25 = distinct !{!25, !26}
!26 = !{!"llvm.loop.mustprogress"}
!27 = !{!28, !28, i64 0}
!28 = !{!"float", !10, i64 0}
!29 = distinct !{!29, !26}
!30 = distinct !{!30, !26}
!31 = distinct !{!31, !26}
!32 = !{i64 2147663619}
!33 = !{!21, !22, i64 8}
!34 = distinct !{!34, !26}
!35 = distinct !{!35, !26}
!36 = distinct !{!36, !26}
!37 = distinct !{!37, !26}
!38 = distinct !{!38, !26}
!39 = distinct !{!39, !26}
!40 = distinct !{!40, !26}
!41 = !{!21, !22, i64 16}
!42 = distinct !{!42, !26}
!43 = distinct !{!43, !26}
!44 = distinct !{!44, !26}
!45 = distinct !{!45, !26}
!46 = distinct !{!46, !26}
!47 = distinct !{!47, !26}
!48 = distinct !{!48, !26}
!49 = !{!21, !22, i64 24}
!50 = distinct !{!50, !26}
