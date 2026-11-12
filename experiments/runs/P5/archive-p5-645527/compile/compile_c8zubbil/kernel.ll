; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645527/compile/compile_c8zubbil/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645527/compile/compile_c8zubbil/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645527/compile/compile_c8zubbil/kernel.cpp\00", section "llvm.metadata"
@.str.2 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/node-env/vortex/sw/kernel/include/vx_spawn2.h\00", section "llvm.metadata"
@.str.3 = private unnamed_addr constant [14 x i8] c"vortex.kernel\00", section "llvm.metadata"
@llvm.global.annotations = appending global [1 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @attention, ptr @.str.3, ptr @.str.1, i32 17, ptr null }], section "llvm.metadata"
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
  call void @llvm.var.annotation.p0.p0(ptr nonnull %54, ptr nonnull @.str, ptr nonnull @.str.1, i32 17, ptr null)
  %56 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #6, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %53) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %53, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %57 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #6, !srcloc !13
  %58 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %57)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %53) #7
  %59 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #6, !srcloc !14
  %60 = inttoptr i32 %59 to ptr
  %61 = icmp ult i32 %56, 256
  br i1 %61, label %62, label %70

62:                                               ; preds = %1
  %63 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !15
  %64 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %63)
  %65 = mul i32 %64, 9
  %66 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #6, !srcloc !16
  %67 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %66)
  %68 = shl i32 %67, 4
  %69 = add i32 %65, %68
  br label %76

70:                                               ; preds = %90, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %71 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #6, !srcloc !17
  %72 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %71)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %73 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #6, !srcloc !18
  %74 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %73)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  %75 = getelementptr inbounds nuw i8, ptr %60, i32 512
  br i1 %61, label %98, label %95

76:                                               ; preds = %62, %90
  %77 = phi i32 [ %56, %62 ], [ %93, %90 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %38) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %38, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %38) #7
  %78 = lshr i32 %77, 4
  %79 = add i32 %78, %69
  %80 = icmp slt i32 %79, 9
  br i1 %80, label %81, label %90

81:                                               ; preds = %76
  %82 = and i32 %77, 15
  %83 = load i64, ptr %55, align 8, !tbaa !20
  %84 = trunc i64 %83 to i32
  %85 = inttoptr i32 %84 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %48) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %48, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %48) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %39) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %39, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %39) #7
  %86 = shl i32 %79, 5
  %87 = getelementptr inbounds i8, ptr %85, i32 %86
  %88 = getelementptr inbounds nuw half, ptr %87, i32 %82
  %89 = load half, ptr %88, align 2, !tbaa !23
  br label %90

90:                                               ; preds = %76, %81
  %91 = phi half [ %89, %81 ], [ 0xH0000, %76 ]
  %92 = getelementptr inbounds nuw half, ptr %60, i32 %77
  store half %91, ptr %92, align 2, !tbaa !23
  %93 = add i32 %77, %58
  %94 = icmp ult i32 %93, 256
  br i1 %94, label %76, label %70, !llvm.loop !25

95:                                               ; preds = %98, %70
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %23) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %23) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  %96 = getelementptr inbounds nuw i8, ptr %60, i32 1536
  %97 = icmp ult i32 %56, 16
  br i1 %97, label %105, label %103

98:                                               ; preds = %70, %98
  %99 = phi i32 [ %101, %98 ], [ %56, %70 ]
  %100 = getelementptr inbounds nuw float, ptr %75, i32 %99
  store float 0.000000e+00, ptr %100, align 4, !tbaa !27
  %101 = add i32 %99, %58
  %102 = icmp ult i32 %101, 256
  br i1 %102, label %98, label %95, !llvm.loop !29

103:                                              ; preds = %105, %95
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  %104 = getelementptr inbounds nuw i8, ptr %60, i32 1600
  br i1 %97, label %148, label %110

105:                                              ; preds = %95, %105
  %106 = phi i32 [ %108, %105 ], [ %56, %95 ]
  %107 = getelementptr inbounds nuw float, ptr %96, i32 %106
  store float 0xFFF0000000000000, ptr %107, align 4, !tbaa !27
  %108 = add i32 %106, %58
  %109 = icmp ult i32 %108, 16
  br i1 %109, label %105, label %103, !llvm.loop !30

110:                                              ; preds = %148, %103
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %25) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %25, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %25) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  %111 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #6, !srcloc !16
  %112 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %111)
  %113 = shl i32 %112, 4
  %114 = add i32 %113, 16
  %115 = icmp slt i32 %114, 9
  %116 = getelementptr inbounds nuw i8, ptr %60, i32 1664
  %117 = icmp ult i32 %56, 128
  %118 = getelementptr inbounds nuw i8, ptr %55, i32 8
  %119 = getelementptr inbounds nuw i8, ptr %60, i32 1920
  %120 = getelementptr inbounds nuw i8, ptr %60, i32 2432
  %121 = getelementptr inbounds nuw i8, ptr %60, i32 2496
  %122 = getelementptr inbounds nuw i8, ptr %60, i32 2560
  %123 = getelementptr inbounds nuw i8, ptr %60, i32 3072
  %124 = getelementptr inbounds nuw i8, ptr %55, i32 16
  %125 = getelementptr inbounds nuw i8, ptr %60, i32 3136
  %126 = getelementptr inbounds nuw i8, ptr %60, i32 3200
  %127 = getelementptr inbounds nuw i8, ptr %60, i32 1924
  %128 = getelementptr inbounds nuw i8, ptr %60, i32 1928
  %129 = getelementptr inbounds nuw i8, ptr %60, i32 1932
  %130 = getelementptr inbounds nuw i8, ptr %60, i32 1936
  %131 = getelementptr inbounds nuw i8, ptr %60, i32 1940
  %132 = getelementptr inbounds nuw i8, ptr %60, i32 1944
  %133 = getelementptr inbounds nuw i8, ptr %60, i32 1948
  %134 = getelementptr inbounds nuw i8, ptr %60, i32 2564
  %135 = getelementptr inbounds nuw i8, ptr %60, i32 2568
  %136 = getelementptr inbounds nuw i8, ptr %60, i32 2572
  %137 = getelementptr inbounds nuw i8, ptr %60, i32 2576
  %138 = getelementptr inbounds nuw i8, ptr %60, i32 2580
  %139 = getelementptr inbounds nuw i8, ptr %60, i32 2584
  %140 = getelementptr inbounds nuw i8, ptr %60, i32 2588
  %141 = getelementptr inbounds nuw i8, ptr %60, i32 2564
  %142 = getelementptr inbounds nuw i8, ptr %60, i32 2568
  %143 = getelementptr inbounds nuw i8, ptr %60, i32 2572
  %144 = getelementptr inbounds nuw i8, ptr %60, i32 2576
  %145 = getelementptr inbounds nuw i8, ptr %60, i32 2580
  %146 = getelementptr inbounds nuw i8, ptr %60, i32 2584
  %147 = getelementptr inbounds nuw i8, ptr %60, i32 2588
  br label %153

148:                                              ; preds = %103, %148
  %149 = phi i32 [ %151, %148 ], [ %56, %103 ]
  %150 = getelementptr inbounds nuw float, ptr %104, i32 %149
  store float 0.000000e+00, ptr %150, align 4, !tbaa !27
  %151 = add i32 %149, %58
  %152 = icmp ult i32 %151, 16
  br i1 %152, label %148, label %110, !llvm.loop !31

153:                                              ; preds = %688, %110
  %154 = phi i32 [ 0, %110 ], [ %689, %688 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %40) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %40, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %40) #7
  br i1 %115, label %155, label %156

155:                                              ; preds = %153
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %41) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %41, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %41) #7
  br label %156

156:                                              ; preds = %153, %155
  %157 = phi i32 [ %114, %155 ], [ 9, %153 ]
  %158 = icmp slt i32 %154, %157
  br i1 %158, label %165, label %159

159:                                              ; preds = %156
  br i1 %61, label %160, label %697

160:                                              ; preds = %159
  %161 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #6, !srcloc !32
  %162 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %161)
  %163 = shl i32 %162, 4
  %164 = getelementptr inbounds nuw i8, ptr %55, i32 24
  br label %698

165:                                              ; preds = %156
  br i1 %117, label %167, label %356

166:                                              ; preds = %185
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %26) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %26, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %26) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br label %190

167:                                              ; preds = %165, %185
  %168 = phi i32 [ %188, %185 ], [ %56, %165 ]
  %169 = and i32 %168, 7
  %170 = or disjoint i32 %169, %154
  %171 = icmp samesign ult i32 %170, 9
  br i1 %171, label %172, label %185

172:                                              ; preds = %167
  %173 = lshr i32 %168, 3
  %174 = load i64, ptr %118, align 8, !tbaa !33
  %175 = trunc i64 %174 to i32
  %176 = inttoptr i32 %175 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %49) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %49, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %177 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !15
  %178 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %177)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %49) #7
  %179 = mul i32 %178, 9
  %180 = add i32 %179, %170
  %181 = shl i32 %180, 5
  %182 = getelementptr inbounds i8, ptr %176, i32 %181
  %183 = getelementptr inbounds nuw half, ptr %182, i32 %173
  %184 = load half, ptr %183, align 2, !tbaa !23
  br label %185

185:                                              ; preds = %167, %172
  %186 = phi half [ %184, %172 ], [ 0xH0000, %167 ]
  %187 = getelementptr inbounds nuw half, ptr %116, i32 %168
  store half %186, ptr %187, align 2, !tbaa !23
  %188 = add i32 %168, %58
  %189 = icmp ult i32 %188, 128
  br i1 %189, label %167, label %166, !llvm.loop !34

190:                                              ; preds = %166, %190
  %191 = phi i32 [ %354, %190 ], [ %56, %166 ]
  %192 = shl nuw nsw i32 %191, 1
  %193 = and i32 %192, 240
  %194 = and i32 %191, 7
  %195 = getelementptr inbounds nuw half, ptr %60, i32 %193
  %196 = load half, ptr %195, align 2, !tbaa !23
  %197 = fpext contract half %196 to float
  %198 = getelementptr inbounds nuw half, ptr %116, i32 %194
  %199 = load half, ptr %198, align 2, !tbaa !23
  %200 = fpext contract half %199 to float
  %201 = fmul contract float %197, %200
  %202 = fadd contract float %201, 0.000000e+00
  %203 = or disjoint i32 %193, 1
  %204 = getelementptr inbounds nuw half, ptr %60, i32 %203
  %205 = load half, ptr %204, align 2, !tbaa !23
  %206 = fpext contract half %205 to float
  %207 = or disjoint i32 %194, 8
  %208 = getelementptr inbounds nuw half, ptr %116, i32 %207
  %209 = load half, ptr %208, align 2, !tbaa !23
  %210 = fpext contract half %209 to float
  %211 = fmul contract float %206, %210
  %212 = fadd contract float %202, %211
  %213 = or disjoint i32 %193, 2
  %214 = getelementptr inbounds nuw half, ptr %60, i32 %213
  %215 = load half, ptr %214, align 2, !tbaa !23
  %216 = fpext contract half %215 to float
  %217 = or disjoint i32 %194, 16
  %218 = getelementptr inbounds nuw half, ptr %116, i32 %217
  %219 = load half, ptr %218, align 2, !tbaa !23
  %220 = fpext contract half %219 to float
  %221 = fmul contract float %216, %220
  %222 = fadd contract float %212, %221
  %223 = or disjoint i32 %193, 3
  %224 = getelementptr inbounds nuw half, ptr %60, i32 %223
  %225 = load half, ptr %224, align 2, !tbaa !23
  %226 = fpext contract half %225 to float
  %227 = or disjoint i32 %194, 24
  %228 = getelementptr inbounds nuw half, ptr %116, i32 %227
  %229 = load half, ptr %228, align 2, !tbaa !23
  %230 = fpext contract half %229 to float
  %231 = fmul contract float %226, %230
  %232 = fadd contract float %222, %231
  %233 = or disjoint i32 %193, 4
  %234 = getelementptr inbounds nuw half, ptr %60, i32 %233
  %235 = load half, ptr %234, align 2, !tbaa !23
  %236 = fpext contract half %235 to float
  %237 = or disjoint i32 %194, 32
  %238 = getelementptr inbounds nuw half, ptr %116, i32 %237
  %239 = load half, ptr %238, align 2, !tbaa !23
  %240 = fpext contract half %239 to float
  %241 = fmul contract float %236, %240
  %242 = fadd contract float %232, %241
  %243 = or disjoint i32 %193, 5
  %244 = getelementptr inbounds nuw half, ptr %60, i32 %243
  %245 = load half, ptr %244, align 2, !tbaa !23
  %246 = fpext contract half %245 to float
  %247 = or disjoint i32 %194, 40
  %248 = getelementptr inbounds nuw half, ptr %116, i32 %247
  %249 = load half, ptr %248, align 2, !tbaa !23
  %250 = fpext contract half %249 to float
  %251 = fmul contract float %246, %250
  %252 = fadd contract float %242, %251
  %253 = or disjoint i32 %193, 6
  %254 = getelementptr inbounds nuw half, ptr %60, i32 %253
  %255 = load half, ptr %254, align 2, !tbaa !23
  %256 = fpext contract half %255 to float
  %257 = or disjoint i32 %194, 48
  %258 = getelementptr inbounds nuw half, ptr %116, i32 %257
  %259 = load half, ptr %258, align 2, !tbaa !23
  %260 = fpext contract half %259 to float
  %261 = fmul contract float %256, %260
  %262 = fadd contract float %252, %261
  %263 = or disjoint i32 %193, 7
  %264 = getelementptr inbounds nuw half, ptr %60, i32 %263
  %265 = load half, ptr %264, align 2, !tbaa !23
  %266 = fpext contract half %265 to float
  %267 = or disjoint i32 %194, 56
  %268 = getelementptr inbounds nuw half, ptr %116, i32 %267
  %269 = load half, ptr %268, align 2, !tbaa !23
  %270 = fpext contract half %269 to float
  %271 = fmul contract float %266, %270
  %272 = fadd contract float %262, %271
  %273 = or disjoint i32 %193, 8
  %274 = getelementptr inbounds nuw half, ptr %60, i32 %273
  %275 = load half, ptr %274, align 2, !tbaa !23
  %276 = fpext contract half %275 to float
  %277 = or disjoint i32 %194, 64
  %278 = getelementptr inbounds nuw half, ptr %116, i32 %277
  %279 = load half, ptr %278, align 2, !tbaa !23
  %280 = fpext contract half %279 to float
  %281 = fmul contract float %276, %280
  %282 = fadd contract float %272, %281
  %283 = or disjoint i32 %193, 9
  %284 = getelementptr inbounds nuw half, ptr %60, i32 %283
  %285 = load half, ptr %284, align 2, !tbaa !23
  %286 = fpext contract half %285 to float
  %287 = or disjoint i32 %194, 72
  %288 = getelementptr inbounds nuw half, ptr %116, i32 %287
  %289 = load half, ptr %288, align 2, !tbaa !23
  %290 = fpext contract half %289 to float
  %291 = fmul contract float %286, %290
  %292 = fadd contract float %282, %291
  %293 = or disjoint i32 %193, 10
  %294 = getelementptr inbounds nuw half, ptr %60, i32 %293
  %295 = load half, ptr %294, align 2, !tbaa !23
  %296 = fpext contract half %295 to float
  %297 = or disjoint i32 %194, 80
  %298 = getelementptr inbounds nuw half, ptr %116, i32 %297
  %299 = load half, ptr %298, align 2, !tbaa !23
  %300 = fpext contract half %299 to float
  %301 = fmul contract float %296, %300
  %302 = fadd contract float %292, %301
  %303 = or disjoint i32 %193, 11
  %304 = getelementptr inbounds nuw half, ptr %60, i32 %303
  %305 = load half, ptr %304, align 2, !tbaa !23
  %306 = fpext contract half %305 to float
  %307 = or disjoint i32 %194, 88
  %308 = getelementptr inbounds nuw half, ptr %116, i32 %307
  %309 = load half, ptr %308, align 2, !tbaa !23
  %310 = fpext contract half %309 to float
  %311 = fmul contract float %306, %310
  %312 = fadd contract float %302, %311
  %313 = or disjoint i32 %193, 12
  %314 = getelementptr inbounds nuw half, ptr %60, i32 %313
  %315 = load half, ptr %314, align 2, !tbaa !23
  %316 = fpext contract half %315 to float
  %317 = or disjoint i32 %194, 96
  %318 = getelementptr inbounds nuw half, ptr %116, i32 %317
  %319 = load half, ptr %318, align 2, !tbaa !23
  %320 = fpext contract half %319 to float
  %321 = fmul contract float %316, %320
  %322 = fadd contract float %312, %321
  %323 = or disjoint i32 %193, 13
  %324 = getelementptr inbounds nuw half, ptr %60, i32 %323
  %325 = load half, ptr %324, align 2, !tbaa !23
  %326 = fpext contract half %325 to float
  %327 = or disjoint i32 %194, 104
  %328 = getelementptr inbounds nuw half, ptr %116, i32 %327
  %329 = load half, ptr %328, align 2, !tbaa !23
  %330 = fpext contract half %329 to float
  %331 = fmul contract float %326, %330
  %332 = fadd contract float %322, %331
  %333 = or i32 %192, 14
  %334 = getelementptr inbounds nuw half, ptr %60, i32 %333
  %335 = load half, ptr %334, align 2, !tbaa !23
  %336 = fpext contract half %335 to float
  %337 = or disjoint i32 %194, 112
  %338 = getelementptr inbounds nuw half, ptr %116, i32 %337
  %339 = load half, ptr %338, align 2, !tbaa !23
  %340 = fpext contract half %339 to float
  %341 = fmul contract float %336, %340
  %342 = fadd contract float %332, %341
  %343 = or i32 %192, 15
  %344 = getelementptr inbounds nuw half, ptr %60, i32 %343
  %345 = load half, ptr %344, align 2, !tbaa !23
  %346 = fpext contract half %345 to float
  %347 = or i32 %191, 120
  %348 = getelementptr inbounds nuw half, ptr %116, i32 %347
  %349 = load half, ptr %348, align 2, !tbaa !23
  %350 = fpext contract half %349 to float
  %351 = fmul contract float %346, %350
  %352 = fadd contract float %342, %351
  %353 = getelementptr inbounds nuw float, ptr %119, i32 %191
  store float %352, ptr %353, align 4, !tbaa !27
  %354 = add i32 %191, %58
  %355 = icmp ult i32 %354, 128
  br i1 %355, label %190, label %357, !llvm.loop !35

356:                                              ; preds = %165
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %26) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %26, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %26) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br label %357

357:                                              ; preds = %190, %356
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %27) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %27, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %27) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br i1 %97, label %358, label %460

358:                                              ; preds = %357
  %359 = icmp samesign ult i32 %154, 9
  %360 = or disjoint i32 %154, 1
  %361 = icmp samesign ult i32 %360, 9
  %362 = or disjoint i32 %154, 2
  %363 = icmp samesign ult i32 %362, 9
  %364 = or disjoint i32 %154, 3
  %365 = icmp samesign ult i32 %364, 9
  %366 = or disjoint i32 %154, 4
  %367 = icmp samesign ult i32 %366, 9
  %368 = or disjoint i32 %154, 5
  %369 = icmp samesign ult i32 %368, 9
  %370 = or disjoint i32 %154, 6
  %371 = icmp samesign ult i32 %370, 9
  %372 = or disjoint i32 %154, 7
  %373 = icmp samesign ult i32 %372, 9
  br label %375

374:                                              ; preds = %454
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %28) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %28, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %28) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br label %462

375:                                              ; preds = %358, %454
  %376 = phi i32 [ %56, %358 ], [ %458, %454 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %42) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %42, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %42) #7
  %377 = or disjoint i32 %376, %113
  %378 = icmp sle i32 %154, %377
  %379 = and i1 %359, %378
  br i1 %379, label %380, label %385

380:                                              ; preds = %375
  %381 = shl nuw nsw i32 %376, 5
  %382 = getelementptr inbounds nuw i8, ptr %119, i32 %381
  %383 = load float, ptr %382, align 4, !tbaa !27
  %384 = fmul contract float %383, 2.500000e-01
  br label %385

385:                                              ; preds = %375, %380
  %386 = phi contract float [ %384, %380 ], [ 0xFFF0000000000000, %375 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #7
  %387 = icmp slt i32 %154, %377
  %388 = and i1 %387, %361
  br i1 %388, label %389, label %394

389:                                              ; preds = %385
  %390 = shl nuw nsw i32 %376, 5
  %391 = getelementptr inbounds nuw i8, ptr %127, i32 %390
  %392 = load float, ptr %391, align 4, !tbaa !27
  %393 = fmul contract float %392, 2.500000e-01
  br label %394

394:                                              ; preds = %385, %389
  %395 = phi contract float [ %393, %389 ], [ 0xFFF0000000000000, %385 ]
  %396 = call contract float @llvm.maxnum.f32(float %386, float %395)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #7
  %397 = icmp sle i32 %362, %377
  %398 = and i1 %397, %363
  br i1 %398, label %399, label %404

399:                                              ; preds = %394
  %400 = shl nuw nsw i32 %376, 5
  %401 = getelementptr inbounds nuw i8, ptr %128, i32 %400
  %402 = load float, ptr %401, align 4, !tbaa !27
  %403 = fmul contract float %402, 2.500000e-01
  br label %404

404:                                              ; preds = %399, %394
  %405 = phi contract float [ %403, %399 ], [ 0xFFF0000000000000, %394 ]
  %406 = call contract float @llvm.maxnum.f32(float %396, float %405)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #7
  %407 = icmp sle i32 %364, %377
  %408 = and i1 %407, %365
  br i1 %408, label %409, label %414

409:                                              ; preds = %404
  %410 = shl nuw nsw i32 %376, 5
  %411 = getelementptr inbounds nuw i8, ptr %129, i32 %410
  %412 = load float, ptr %411, align 4, !tbaa !27
  %413 = fmul contract float %412, 2.500000e-01
  br label %414

414:                                              ; preds = %409, %404
  %415 = phi contract float [ %413, %409 ], [ 0xFFF0000000000000, %404 ]
  %416 = call contract float @llvm.maxnum.f32(float %406, float %415)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #7
  %417 = icmp sle i32 %366, %377
  %418 = and i1 %417, %367
  br i1 %418, label %419, label %424

419:                                              ; preds = %414
  %420 = shl nuw nsw i32 %376, 5
  %421 = getelementptr inbounds nuw i8, ptr %130, i32 %420
  %422 = load float, ptr %421, align 4, !tbaa !27
  %423 = fmul contract float %422, 2.500000e-01
  br label %424

424:                                              ; preds = %419, %414
  %425 = phi contract float [ %423, %419 ], [ 0xFFF0000000000000, %414 ]
  %426 = call contract float @llvm.maxnum.f32(float %416, float %425)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #7
  %427 = icmp sle i32 %368, %377
  %428 = and i1 %427, %369
  br i1 %428, label %429, label %434

429:                                              ; preds = %424
  %430 = shl nuw nsw i32 %376, 5
  %431 = getelementptr inbounds nuw i8, ptr %131, i32 %430
  %432 = load float, ptr %431, align 4, !tbaa !27
  %433 = fmul contract float %432, 2.500000e-01
  br label %434

434:                                              ; preds = %429, %424
  %435 = phi contract float [ %433, %429 ], [ 0xFFF0000000000000, %424 ]
  %436 = call contract float @llvm.maxnum.f32(float %426, float %435)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #7
  %437 = icmp sle i32 %370, %377
  %438 = and i1 %437, %371
  br i1 %438, label %439, label %444

439:                                              ; preds = %434
  %440 = shl nuw nsw i32 %376, 5
  %441 = getelementptr inbounds nuw i8, ptr %132, i32 %440
  %442 = load float, ptr %441, align 4, !tbaa !27
  %443 = fmul contract float %442, 2.500000e-01
  br label %444

444:                                              ; preds = %439, %434
  %445 = phi contract float [ %443, %439 ], [ 0xFFF0000000000000, %434 ]
  %446 = call contract float @llvm.maxnum.f32(float %436, float %445)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #7
  %447 = icmp sle i32 %372, %377
  %448 = and i1 %447, %373
  br i1 %448, label %449, label %454

449:                                              ; preds = %444
  %450 = shl nuw nsw i32 %376, 5
  %451 = getelementptr inbounds nuw i8, ptr %133, i32 %450
  %452 = load float, ptr %451, align 4, !tbaa !27
  %453 = fmul contract float %452, 2.500000e-01
  br label %454

454:                                              ; preds = %449, %444
  %455 = phi contract float [ %453, %449 ], [ 0xFFF0000000000000, %444 ]
  %456 = call contract float @llvm.maxnum.f32(float %446, float %455)
  %457 = getelementptr inbounds nuw float, ptr %120, i32 %376
  store float %456, ptr %457, align 4, !tbaa !27
  %458 = add i32 %376, %58
  %459 = icmp ult i32 %458, 16
  br i1 %459, label %375, label %374, !llvm.loop !36

460:                                              ; preds = %357
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %28) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %28, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %28) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br label %461

461:                                              ; preds = %462, %460
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %29) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %29, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %29) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br i1 %117, label %475, label %474

462:                                              ; preds = %374, %462
  %463 = phi i32 [ %472, %462 ], [ %56, %374 ]
  %464 = getelementptr inbounds nuw float, ptr %96, i32 %463
  %465 = load float, ptr %464, align 4, !tbaa !27
  %466 = getelementptr inbounds nuw float, ptr %120, i32 %463
  %467 = load float, ptr %466, align 4, !tbaa !27
  %468 = call contract float @llvm.maxnum.f32(float %465, float %467)
  %469 = fsub contract float %465, %468
  %470 = call contract float @expf(float noundef %469) #7, !tbaa !37
  %471 = getelementptr inbounds nuw float, ptr %121, i32 %463
  store float %470, ptr %471, align 4, !tbaa !27
  %472 = add i32 %463, %58
  %473 = icmp ult i32 %472, 16
  br i1 %473, label %462, label %461, !llvm.loop !39

474:                                              ; preds = %488, %461
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %30) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %30, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %30) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br i1 %97, label %508, label %500

475:                                              ; preds = %461, %488
  %476 = phi i32 [ %498, %488 ], [ %56, %461 ]
  %477 = and i32 %476, 7
  %478 = or disjoint i32 %477, %154
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %44) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %44, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %44) #7
  %479 = lshr i32 %476, 3
  %480 = or disjoint i32 %479, %113
  %481 = icmp sle i32 %478, %480
  %482 = icmp samesign ult i32 %478, 9
  %483 = and i1 %481, %482
  br i1 %483, label %484, label %488

484:                                              ; preds = %475
  %485 = getelementptr inbounds nuw float, ptr %119, i32 %476
  %486 = load float, ptr %485, align 4, !tbaa !27
  %487 = fmul contract float %486, 2.500000e-01
  br label %488

488:                                              ; preds = %475, %484
  %489 = phi contract float [ %487, %484 ], [ 0xFFF0000000000000, %475 ]
  %490 = getelementptr inbounds nuw float, ptr %96, i32 %479
  %491 = load float, ptr %490, align 4, !tbaa !27
  %492 = getelementptr inbounds nuw float, ptr %120, i32 %479
  %493 = load float, ptr %492, align 4, !tbaa !27
  %494 = call contract float @llvm.maxnum.f32(float %491, float %493)
  %495 = fsub contract float %489, %494
  %496 = call contract float @expf(float noundef %495) #7, !tbaa !37
  %497 = getelementptr inbounds nuw float, ptr %122, i32 %476
  store float %496, ptr %497, align 4, !tbaa !27
  %498 = add i32 %476, %58
  %499 = icmp ult i32 %498, 128
  br i1 %499, label %475, label %474, !llvm.loop !40

500:                                              ; preds = %508, %474
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %31) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %31, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %31) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br i1 %117, label %501, label %537

501:                                              ; preds = %500
  %502 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !15
  %503 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %502)
  %504 = mul i32 %503, 9
  %505 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #6, !srcloc !32
  %506 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %505)
  %507 = shl i32 %506, 4
  br label %538

508:                                              ; preds = %474, %508
  %509 = phi i32 [ %535, %508 ], [ %56, %474 ]
  %510 = shl nuw nsw i32 %509, 5
  %511 = getelementptr inbounds nuw i8, ptr %122, i32 %510
  %512 = load float, ptr %511, align 4, !tbaa !27
  %513 = getelementptr inbounds nuw i8, ptr %134, i32 %510
  %514 = load float, ptr %513, align 4, !tbaa !27
  %515 = fadd contract float %512, %514
  %516 = getelementptr inbounds nuw i8, ptr %135, i32 %510
  %517 = load float, ptr %516, align 4, !tbaa !27
  %518 = fadd contract float %515, %517
  %519 = getelementptr inbounds nuw i8, ptr %136, i32 %510
  %520 = load float, ptr %519, align 4, !tbaa !27
  %521 = fadd contract float %518, %520
  %522 = getelementptr inbounds nuw i8, ptr %137, i32 %510
  %523 = load float, ptr %522, align 4, !tbaa !27
  %524 = fadd contract float %521, %523
  %525 = getelementptr inbounds nuw i8, ptr %138, i32 %510
  %526 = load float, ptr %525, align 4, !tbaa !27
  %527 = fadd contract float %524, %526
  %528 = getelementptr inbounds nuw i8, ptr %139, i32 %510
  %529 = load float, ptr %528, align 4, !tbaa !27
  %530 = fadd contract float %527, %529
  %531 = getelementptr inbounds nuw i8, ptr %140, i32 %510
  %532 = load float, ptr %531, align 4, !tbaa !27
  %533 = fadd contract float %530, %532
  %534 = getelementptr inbounds nuw float, ptr %123, i32 %509
  store float %533, ptr %534, align 4, !tbaa !27
  %535 = add i32 %509, %58
  %536 = icmp ult i32 %535, 16
  br i1 %536, label %508, label %500, !llvm.loop !41

537:                                              ; preds = %556, %500
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %32) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %32, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %32) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br i1 %61, label %562, label %561

538:                                              ; preds = %501, %556
  %539 = phi i32 [ %56, %501 ], [ %559, %556 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %50) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %50, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %50) #7
  %540 = lshr i32 %539, 4
  %541 = or disjoint i32 %540, %154
  %542 = add i32 %504, %541
  %543 = icmp slt i32 %542, 9
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #7
  %544 = and i32 %539, 15
  %545 = or disjoint i32 %507, %544
  %546 = icmp slt i32 %545, 16
  %547 = and i1 %543, %546
  br i1 %547, label %548, label %556

548:                                              ; preds = %538
  %549 = load i64, ptr %124, align 8, !tbaa !42
  %550 = trunc i64 %549 to i32
  %551 = inttoptr i32 %550 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %51) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %51, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %51) #7
  %552 = shl i32 %542, 5
  %553 = getelementptr inbounds i8, ptr %551, i32 %552
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #7
  %554 = getelementptr inbounds half, ptr %553, i32 %545
  %555 = load half, ptr %554, align 2, !tbaa !23
  br label %556

556:                                              ; preds = %538, %548
  %557 = phi half [ %555, %548 ], [ 0xH0000, %538 ]
  %558 = getelementptr inbounds nuw half, ptr %116, i32 %539
  store half %557, ptr %558, align 2, !tbaa !23
  %559 = add i32 %539, %58
  %560 = icmp ult i32 %559, 128
  br i1 %560, label %538, label %537, !llvm.loop !43

561:                                              ; preds = %562, %537
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %33) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %33, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %33) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br i1 %97, label %654, label %664

562:                                              ; preds = %537, %562
  %563 = phi i32 [ %651, %562 ], [ %56, %537 ]
  %564 = lshr i32 %563, 4
  %565 = and i32 %563, 15
  %566 = getelementptr inbounds nuw float, ptr %75, i32 %563
  %567 = load float, ptr %566, align 4, !tbaa !27
  %568 = getelementptr inbounds nuw float, ptr %121, i32 %564
  %569 = load float, ptr %568, align 4, !tbaa !27
  %570 = fmul contract float %567, %569
  %571 = shl nuw nsw i32 %564, 5
  %572 = getelementptr inbounds nuw i8, ptr %122, i32 %571
  %573 = load float, ptr %572, align 4, !tbaa !27
  %574 = fptrunc contract float %573 to half
  %575 = fpext contract half %574 to float
  %576 = getelementptr inbounds nuw half, ptr %116, i32 %565
  %577 = load half, ptr %576, align 2, !tbaa !23
  %578 = fpext contract half %577 to float
  %579 = fmul contract float %575, %578
  %580 = fadd contract float %570, %579
  %581 = getelementptr inbounds nuw i8, ptr %141, i32 %571
  %582 = load float, ptr %581, align 4, !tbaa !27
  %583 = fptrunc contract float %582 to half
  %584 = fpext contract half %583 to float
  %585 = or disjoint i32 %565, 16
  %586 = getelementptr inbounds nuw half, ptr %116, i32 %585
  %587 = load half, ptr %586, align 2, !tbaa !23
  %588 = fpext contract half %587 to float
  %589 = fmul contract float %584, %588
  %590 = fadd contract float %580, %589
  %591 = getelementptr inbounds nuw i8, ptr %142, i32 %571
  %592 = load float, ptr %591, align 4, !tbaa !27
  %593 = fptrunc contract float %592 to half
  %594 = fpext contract half %593 to float
  %595 = or disjoint i32 %565, 32
  %596 = getelementptr inbounds nuw half, ptr %116, i32 %595
  %597 = load half, ptr %596, align 2, !tbaa !23
  %598 = fpext contract half %597 to float
  %599 = fmul contract float %594, %598
  %600 = fadd contract float %590, %599
  %601 = getelementptr inbounds nuw i8, ptr %143, i32 %571
  %602 = load float, ptr %601, align 4, !tbaa !27
  %603 = fptrunc contract float %602 to half
  %604 = fpext contract half %603 to float
  %605 = or disjoint i32 %565, 48
  %606 = getelementptr inbounds nuw half, ptr %116, i32 %605
  %607 = load half, ptr %606, align 2, !tbaa !23
  %608 = fpext contract half %607 to float
  %609 = fmul contract float %604, %608
  %610 = fadd contract float %600, %609
  %611 = getelementptr inbounds nuw i8, ptr %144, i32 %571
  %612 = load float, ptr %611, align 4, !tbaa !27
  %613 = fptrunc contract float %612 to half
  %614 = fpext contract half %613 to float
  %615 = or disjoint i32 %565, 64
  %616 = getelementptr inbounds nuw half, ptr %116, i32 %615
  %617 = load half, ptr %616, align 2, !tbaa !23
  %618 = fpext contract half %617 to float
  %619 = fmul contract float %614, %618
  %620 = fadd contract float %610, %619
  %621 = getelementptr inbounds nuw i8, ptr %145, i32 %571
  %622 = load float, ptr %621, align 4, !tbaa !27
  %623 = fptrunc contract float %622 to half
  %624 = fpext contract half %623 to float
  %625 = or disjoint i32 %565, 80
  %626 = getelementptr inbounds nuw half, ptr %116, i32 %625
  %627 = load half, ptr %626, align 2, !tbaa !23
  %628 = fpext contract half %627 to float
  %629 = fmul contract float %624, %628
  %630 = fadd contract float %620, %629
  %631 = getelementptr inbounds nuw i8, ptr %146, i32 %571
  %632 = load float, ptr %631, align 4, !tbaa !27
  %633 = fptrunc contract float %632 to half
  %634 = fpext contract half %633 to float
  %635 = or disjoint i32 %565, 96
  %636 = getelementptr inbounds nuw half, ptr %116, i32 %635
  %637 = load half, ptr %636, align 2, !tbaa !23
  %638 = fpext contract half %637 to float
  %639 = fmul contract float %634, %638
  %640 = fadd contract float %630, %639
  %641 = getelementptr inbounds nuw i8, ptr %147, i32 %571
  %642 = load float, ptr %641, align 4, !tbaa !27
  %643 = fptrunc contract float %642 to half
  %644 = fpext contract half %643 to float
  %645 = or disjoint i32 %565, 112
  %646 = getelementptr inbounds nuw half, ptr %116, i32 %645
  %647 = load half, ptr %646, align 2, !tbaa !23
  %648 = fpext contract half %647 to float
  %649 = fmul contract float %644, %648
  %650 = fadd contract float %640, %649
  store float %650, ptr %566, align 4, !tbaa !27
  %651 = add i32 %563, %58
  %652 = icmp ult i32 %651, 256
  br i1 %652, label %562, label %561, !llvm.loop !44

653:                                              ; preds = %654
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br label %666

654:                                              ; preds = %561, %654
  %655 = phi i32 [ %662, %654 ], [ %56, %561 ]
  %656 = getelementptr inbounds nuw float, ptr %96, i32 %655
  %657 = load float, ptr %656, align 4, !tbaa !27
  %658 = getelementptr inbounds nuw float, ptr %120, i32 %655
  %659 = load float, ptr %658, align 4, !tbaa !27
  %660 = call contract float @llvm.maxnum.f32(float %657, float %659)
  %661 = getelementptr inbounds nuw float, ptr %125, i32 %655
  store float %660, ptr %661, align 4, !tbaa !27
  %662 = add i32 %655, %58
  %663 = icmp ult i32 %662, 16
  br i1 %663, label %654, label %653, !llvm.loop !45

664:                                              ; preds = %561
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br label %665

665:                                              ; preds = %666, %664
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %35) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %35, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %35) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br i1 %97, label %680, label %687

666:                                              ; preds = %653, %666
  %667 = phi i32 [ %677, %666 ], [ %56, %653 ]
  %668 = getelementptr inbounds nuw float, ptr %121, i32 %667
  %669 = load float, ptr %668, align 4, !tbaa !27
  %670 = getelementptr inbounds nuw float, ptr %104, i32 %667
  %671 = load float, ptr %670, align 4, !tbaa !27
  %672 = fmul contract float %669, %671
  %673 = getelementptr inbounds nuw float, ptr %123, i32 %667
  %674 = load float, ptr %673, align 4, !tbaa !27
  %675 = fadd contract float %672, %674
  %676 = getelementptr inbounds nuw float, ptr %126, i32 %667
  store float %675, ptr %676, align 4, !tbaa !27
  %677 = add i32 %667, %58
  %678 = icmp ult i32 %677, 16
  br i1 %678, label %666, label %665, !llvm.loop !46

679:                                              ; preds = %680
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br label %690

680:                                              ; preds = %665, %680
  %681 = phi i32 [ %685, %680 ], [ %56, %665 ]
  %682 = getelementptr inbounds nuw float, ptr %125, i32 %681
  %683 = load float, ptr %682, align 4, !tbaa !27
  %684 = getelementptr inbounds nuw float, ptr %96, i32 %681
  store float %683, ptr %684, align 4, !tbaa !27
  %685 = add i32 %681, %58
  %686 = icmp ult i32 %685, 16
  br i1 %686, label %680, label %679, !llvm.loop !47

687:                                              ; preds = %665
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  br label %688

688:                                              ; preds = %690, %687
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %37) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %37, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %37) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %72, i32 %74) #7, !srcloc !19
  %689 = add nuw nsw i32 %154, 8
  br label %153, !llvm.loop !48

690:                                              ; preds = %679, %690
  %691 = phi i32 [ %695, %690 ], [ %56, %679 ]
  %692 = getelementptr inbounds nuw float, ptr %126, i32 %691
  %693 = load float, ptr %692, align 4, !tbaa !27
  %694 = getelementptr inbounds nuw float, ptr %104, i32 %691
  store float %693, ptr %694, align 4, !tbaa !27
  %695 = add i32 %691, %58
  %696 = icmp ult i32 %695, 16
  br i1 %696, label %690, label %688, !llvm.loop !49

697:                                              ; preds = %723, %159
  ret void

698:                                              ; preds = %160, %723
  %699 = phi i32 [ %56, %160 ], [ %724, %723 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %45) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %45, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %45) #7
  %700 = lshr i32 %699, 4
  %701 = or disjoint i32 %700, %113
  %702 = icmp slt i32 %701, 9
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #7
  %703 = and i32 %699, 15
  %704 = or disjoint i32 %163, %703
  %705 = icmp slt i32 %704, 16
  %706 = and i1 %702, %705
  br i1 %706, label %707, label %723

707:                                              ; preds = %698
  %708 = getelementptr inbounds nuw float, ptr %75, i32 %699
  %709 = load float, ptr %708, align 4, !tbaa !27
  %710 = getelementptr inbounds nuw float, ptr %104, i32 %700
  %711 = load float, ptr %710, align 4, !tbaa !27
  %712 = fdiv contract float %709, %711
  %713 = load i64, ptr %164, align 8, !tbaa !50
  %714 = trunc i64 %713 to i32
  %715 = inttoptr i32 %714 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %52) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %52, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %716 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !15
  %717 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %716)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %52) #7
  %718 = mul i32 %717, 9
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %46) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %46, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %46) #7
  %719 = add i32 %718, %701
  %720 = shl i32 %719, 6
  %721 = getelementptr inbounds i8, ptr %715, i32 %720
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #7
  %722 = getelementptr inbounds float, ptr %721, i32 %704
  store float %712, ptr %722, align 4, !tbaa !27
  br label %723

723:                                              ; preds = %698, %707
  %724 = add i32 %699, %58
  %725 = icmp ult i32 %724, 256
  br i1 %725, label %698, label %697, !llvm.loop !51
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
!12 = !{i64 2147662518}
!13 = !{i64 2147663672}
!14 = !{i64 2148705554}
!15 = !{i64 2147663258}
!16 = !{i64 2147663051}
!17 = !{i64 2147664914}
!18 = !{i64 2147665535}
!19 = !{i64 51068}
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
!32 = !{i64 2147663465}
!33 = !{!21, !22, i64 8}
!34 = distinct !{!34, !26}
!35 = distinct !{!35, !26}
!36 = distinct !{!36, !26}
!37 = !{!38, !38, i64 0}
!38 = !{!"int", !10, i64 0}
!39 = distinct !{!39, !26}
!40 = distinct !{!40, !26}
!41 = distinct !{!41, !26}
!42 = !{!21, !22, i64 16}
!43 = distinct !{!43, !26}
!44 = distinct !{!44, !26}
!45 = distinct !{!45, !26}
!46 = distinct !{!46, !26}
!47 = distinct !{!47, !26}
!48 = distinct !{!48, !26}
!49 = distinct !{!49, !26}
!50 = !{!21, !22, i64 24}
!51 = distinct !{!51, !26}
