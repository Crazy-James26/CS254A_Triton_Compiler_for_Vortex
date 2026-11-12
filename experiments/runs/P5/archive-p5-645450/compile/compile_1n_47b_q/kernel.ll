; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645450/compile/compile_1n_47b_q/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645450/compile/compile_1n_47b_q/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645450/compile/compile_1n_47b_q/kernel.cpp\00", section "llvm.metadata"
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
  %54 = alloca i32, align 4
  %55 = alloca i32, align 4
  %56 = alloca i32, align 4
  %57 = alloca i32, align 4
  %58 = alloca ptr, align 4
  store ptr %0, ptr %58, align 4, !tbaa !7
  %59 = tail call ptr @llvm.riscv.vx.uniform.p0.p0(ptr %0)
  call void @llvm.var.annotation.p0.p0(ptr nonnull %58, ptr nonnull @.str, ptr nonnull @.str.1, i32 17, ptr null)
  %60 = call noundef i32 asm "csrr $0, $1", "=r,i"(i32 3283) #6, !srcloc !12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %57) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %57, ptr nonnull @.str, ptr nonnull @.str.2, i32 73, ptr null)
  %61 = call i32 asm "csrr $0, $1", "=r,i"(i32 3289) #6, !srcloc !13
  %62 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %61)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %57) #7
  %63 = call i32 asm "csrr $0, $1", "=r,i"(i32 3295) #6, !srcloc !14
  %64 = inttoptr i32 %63 to ptr
  %65 = icmp ult i32 %60, 256
  br i1 %65, label %66, label %74

66:                                               ; preds = %1
  %67 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !15
  %68 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %67)
  %69 = mul i32 %68, 9
  %70 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #6, !srcloc !16
  %71 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %70)
  %72 = shl i32 %71, 4
  %73 = add i32 %69, %72
  br label %81

74:                                               ; preds = %95, %1
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  %75 = call i32 asm "csrr $0, $1", "=r,i"(i32 3280) #6, !srcloc !17
  %76 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %75)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  %77 = call i32 asm "csrr $0, $1", "=r,i"(i32 3282) #6, !srcloc !18
  %78 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %77)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  %79 = getelementptr inbounds nuw i8, ptr %64, i32 512
  %80 = icmp ult i32 %60, 512
  br i1 %80, label %103, label %100

81:                                               ; preds = %66, %95
  %82 = phi i32 [ %60, %66 ], [ %98, %95 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %51) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %51, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %51) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %42) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %42, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %42) #7
  %83 = lshr i32 %82, 4
  %84 = add i32 %83, %73
  %85 = icmp slt i32 %84, 9
  br i1 %85, label %86, label %95

86:                                               ; preds = %81
  %87 = and i32 %82, 15
  %88 = load i64, ptr %59, align 8, !tbaa !20
  %89 = trunc i64 %88 to i32
  %90 = inttoptr i32 %89 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %52) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %52, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %52) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %43) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %43, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %43) #7
  %91 = shl i32 %84, 5
  %92 = getelementptr inbounds i8, ptr %90, i32 %91
  %93 = getelementptr inbounds nuw half, ptr %92, i32 %87
  %94 = load half, ptr %93, align 2, !tbaa !23
  br label %95

95:                                               ; preds = %81, %86
  %96 = phi half [ %94, %86 ], [ 0xH0000, %81 ]
  %97 = getelementptr inbounds nuw half, ptr %64, i32 %82
  store half %96, ptr %97, align 2, !tbaa !23
  %98 = add i32 %82, %62
  %99 = icmp ult i32 %98, 256
  br i1 %99, label %81, label %74, !llvm.loop !25

100:                                              ; preds = %103, %74
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %25) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %25, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %25) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %7) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %7, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %7) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  %101 = getelementptr inbounds nuw i8, ptr %64, i32 2560
  %102 = icmp ult i32 %60, 16
  br i1 %102, label %110, label %108

103:                                              ; preds = %74, %103
  %104 = phi i32 [ %106, %103 ], [ %60, %74 ]
  %105 = getelementptr inbounds nuw float, ptr %79, i32 %104
  store float 0.000000e+00, ptr %105, align 4, !tbaa !27
  %106 = add i32 %104, %62
  %107 = icmp ult i32 %106, 512
  br i1 %107, label %103, label %100, !llvm.loop !29

108:                                              ; preds = %110, %100
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %26) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %26, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %26) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %8) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %8, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %8) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  %109 = getelementptr inbounds nuw i8, ptr %64, i32 2624
  br i1 %102, label %156, label %115

110:                                              ; preds = %100, %110
  %111 = phi i32 [ %113, %110 ], [ %60, %100 ]
  %112 = getelementptr inbounds nuw float, ptr %101, i32 %111
  store float 0xFFF0000000000000, ptr %112, align 4, !tbaa !27
  %113 = add i32 %111, %62
  %114 = icmp ult i32 %113, 16
  br i1 %114, label %110, label %108, !llvm.loop !30

115:                                              ; preds = %156, %108
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %27) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %27, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %27) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %9) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %9, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %9) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  %116 = call i32 asm "csrr $0, $1", "=r,i"(i32 3286) #6, !srcloc !16
  %117 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %116)
  %118 = shl i32 %117, 4
  %119 = add i32 %118, 16
  %120 = icmp slt i32 %119, 9
  %121 = getelementptr inbounds nuw i8, ptr %64, i32 2688
  %122 = icmp ult i32 %60, 128
  %123 = getelementptr inbounds nuw i8, ptr %59, i32 8
  %124 = getelementptr inbounds nuw i8, ptr %64, i32 2944
  %125 = getelementptr inbounds nuw i8, ptr %64, i32 3456
  %126 = getelementptr inbounds nuw i8, ptr %64, i32 3520
  %127 = getelementptr inbounds nuw i8, ptr %64, i32 3584
  %128 = getelementptr inbounds nuw i8, ptr %64, i32 4096
  %129 = getelementptr inbounds nuw i8, ptr %64, i32 4160
  %130 = getelementptr inbounds nuw i8, ptr %59, i32 16
  %131 = getelementptr inbounds nuw i8, ptr %64, i32 4672
  %132 = getelementptr inbounds nuw i8, ptr %64, i32 6720
  %133 = getelementptr inbounds nuw i8, ptr %64, i32 8768
  %134 = getelementptr inbounds nuw i8, ptr %64, i32 8832
  %135 = getelementptr inbounds nuw i8, ptr %64, i32 2948
  %136 = getelementptr inbounds nuw i8, ptr %64, i32 2952
  %137 = getelementptr inbounds nuw i8, ptr %64, i32 2956
  %138 = getelementptr inbounds nuw i8, ptr %64, i32 2960
  %139 = getelementptr inbounds nuw i8, ptr %64, i32 2964
  %140 = getelementptr inbounds nuw i8, ptr %64, i32 2968
  %141 = getelementptr inbounds nuw i8, ptr %64, i32 2972
  %142 = getelementptr inbounds nuw i8, ptr %64, i32 3588
  %143 = getelementptr inbounds nuw i8, ptr %64, i32 3592
  %144 = getelementptr inbounds nuw i8, ptr %64, i32 3596
  %145 = getelementptr inbounds nuw i8, ptr %64, i32 3600
  %146 = getelementptr inbounds nuw i8, ptr %64, i32 3604
  %147 = getelementptr inbounds nuw i8, ptr %64, i32 3608
  %148 = getelementptr inbounds nuw i8, ptr %64, i32 3612
  %149 = getelementptr inbounds nuw i8, ptr %64, i32 3588
  %150 = getelementptr inbounds nuw i8, ptr %64, i32 3592
  %151 = getelementptr inbounds nuw i8, ptr %64, i32 3596
  %152 = getelementptr inbounds nuw i8, ptr %64, i32 3600
  %153 = getelementptr inbounds nuw i8, ptr %64, i32 3604
  %154 = getelementptr inbounds nuw i8, ptr %64, i32 3608
  %155 = getelementptr inbounds nuw i8, ptr %64, i32 3612
  br label %161

156:                                              ; preds = %108, %156
  %157 = phi i32 [ %159, %156 ], [ %60, %108 ]
  %158 = getelementptr inbounds nuw float, ptr %109, i32 %157
  store float 0.000000e+00, ptr %158, align 4, !tbaa !27
  %159 = add i32 %157, %62
  %160 = icmp ult i32 %159, 16
  br i1 %160, label %156, label %115, !llvm.loop !31

161:                                              ; preds = %714, %115
  %162 = phi i32 [ 0, %115 ], [ %715, %714 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %44) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %44, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %44) #7
  br i1 %120, label %163, label %164

163:                                              ; preds = %161
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %45) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %45, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %45) #7
  br label %164

164:                                              ; preds = %161, %163
  %165 = phi i32 [ %119, %163 ], [ 9, %161 ]
  %166 = icmp slt i32 %162, %165
  br i1 %166, label %173, label %167

167:                                              ; preds = %164
  br i1 %80, label %168, label %723

168:                                              ; preds = %167
  %169 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #6, !srcloc !32
  %170 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %169)
  %171 = shl i32 %170, 5
  %172 = getelementptr inbounds nuw i8, ptr %59, i32 24
  br label %724

173:                                              ; preds = %164
  br i1 %122, label %175, label %364

174:                                              ; preds = %193
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %28) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %28, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %28) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br label %198

175:                                              ; preds = %173, %193
  %176 = phi i32 [ %196, %193 ], [ %60, %173 ]
  %177 = and i32 %176, 7
  %178 = or disjoint i32 %177, %162
  %179 = icmp samesign ult i32 %178, 9
  br i1 %179, label %180, label %193

180:                                              ; preds = %175
  %181 = lshr i32 %176, 3
  %182 = load i64, ptr %123, align 8, !tbaa !33
  %183 = trunc i64 %182 to i32
  %184 = inttoptr i32 %183 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %53) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %53, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %185 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !15
  %186 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %185)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %53) #7
  %187 = mul i32 %186, 9
  %188 = add i32 %187, %178
  %189 = shl i32 %188, 5
  %190 = getelementptr inbounds i8, ptr %184, i32 %189
  %191 = getelementptr inbounds nuw half, ptr %190, i32 %181
  %192 = load half, ptr %191, align 2, !tbaa !23
  br label %193

193:                                              ; preds = %175, %180
  %194 = phi half [ %192, %180 ], [ 0xH0000, %175 ]
  %195 = getelementptr inbounds nuw half, ptr %121, i32 %176
  store half %194, ptr %195, align 2, !tbaa !23
  %196 = add i32 %176, %62
  %197 = icmp ult i32 %196, 128
  br i1 %197, label %175, label %174, !llvm.loop !34

198:                                              ; preds = %174, %198
  %199 = phi i32 [ %362, %198 ], [ %60, %174 ]
  %200 = shl nuw nsw i32 %199, 1
  %201 = and i32 %200, 240
  %202 = and i32 %199, 7
  %203 = getelementptr inbounds nuw half, ptr %64, i32 %201
  %204 = load half, ptr %203, align 2, !tbaa !23
  %205 = fpext contract half %204 to float
  %206 = getelementptr inbounds nuw half, ptr %121, i32 %202
  %207 = load half, ptr %206, align 2, !tbaa !23
  %208 = fpext contract half %207 to float
  %209 = fmul contract float %205, %208
  %210 = fadd contract float %209, 0.000000e+00
  %211 = or disjoint i32 %201, 1
  %212 = getelementptr inbounds nuw half, ptr %64, i32 %211
  %213 = load half, ptr %212, align 2, !tbaa !23
  %214 = fpext contract half %213 to float
  %215 = or disjoint i32 %202, 8
  %216 = getelementptr inbounds nuw half, ptr %121, i32 %215
  %217 = load half, ptr %216, align 2, !tbaa !23
  %218 = fpext contract half %217 to float
  %219 = fmul contract float %214, %218
  %220 = fadd contract float %210, %219
  %221 = or disjoint i32 %201, 2
  %222 = getelementptr inbounds nuw half, ptr %64, i32 %221
  %223 = load half, ptr %222, align 2, !tbaa !23
  %224 = fpext contract half %223 to float
  %225 = or disjoint i32 %202, 16
  %226 = getelementptr inbounds nuw half, ptr %121, i32 %225
  %227 = load half, ptr %226, align 2, !tbaa !23
  %228 = fpext contract half %227 to float
  %229 = fmul contract float %224, %228
  %230 = fadd contract float %220, %229
  %231 = or disjoint i32 %201, 3
  %232 = getelementptr inbounds nuw half, ptr %64, i32 %231
  %233 = load half, ptr %232, align 2, !tbaa !23
  %234 = fpext contract half %233 to float
  %235 = or disjoint i32 %202, 24
  %236 = getelementptr inbounds nuw half, ptr %121, i32 %235
  %237 = load half, ptr %236, align 2, !tbaa !23
  %238 = fpext contract half %237 to float
  %239 = fmul contract float %234, %238
  %240 = fadd contract float %230, %239
  %241 = or disjoint i32 %201, 4
  %242 = getelementptr inbounds nuw half, ptr %64, i32 %241
  %243 = load half, ptr %242, align 2, !tbaa !23
  %244 = fpext contract half %243 to float
  %245 = or disjoint i32 %202, 32
  %246 = getelementptr inbounds nuw half, ptr %121, i32 %245
  %247 = load half, ptr %246, align 2, !tbaa !23
  %248 = fpext contract half %247 to float
  %249 = fmul contract float %244, %248
  %250 = fadd contract float %240, %249
  %251 = or disjoint i32 %201, 5
  %252 = getelementptr inbounds nuw half, ptr %64, i32 %251
  %253 = load half, ptr %252, align 2, !tbaa !23
  %254 = fpext contract half %253 to float
  %255 = or disjoint i32 %202, 40
  %256 = getelementptr inbounds nuw half, ptr %121, i32 %255
  %257 = load half, ptr %256, align 2, !tbaa !23
  %258 = fpext contract half %257 to float
  %259 = fmul contract float %254, %258
  %260 = fadd contract float %250, %259
  %261 = or disjoint i32 %201, 6
  %262 = getelementptr inbounds nuw half, ptr %64, i32 %261
  %263 = load half, ptr %262, align 2, !tbaa !23
  %264 = fpext contract half %263 to float
  %265 = or disjoint i32 %202, 48
  %266 = getelementptr inbounds nuw half, ptr %121, i32 %265
  %267 = load half, ptr %266, align 2, !tbaa !23
  %268 = fpext contract half %267 to float
  %269 = fmul contract float %264, %268
  %270 = fadd contract float %260, %269
  %271 = or disjoint i32 %201, 7
  %272 = getelementptr inbounds nuw half, ptr %64, i32 %271
  %273 = load half, ptr %272, align 2, !tbaa !23
  %274 = fpext contract half %273 to float
  %275 = or disjoint i32 %202, 56
  %276 = getelementptr inbounds nuw half, ptr %121, i32 %275
  %277 = load half, ptr %276, align 2, !tbaa !23
  %278 = fpext contract half %277 to float
  %279 = fmul contract float %274, %278
  %280 = fadd contract float %270, %279
  %281 = or disjoint i32 %201, 8
  %282 = getelementptr inbounds nuw half, ptr %64, i32 %281
  %283 = load half, ptr %282, align 2, !tbaa !23
  %284 = fpext contract half %283 to float
  %285 = or disjoint i32 %202, 64
  %286 = getelementptr inbounds nuw half, ptr %121, i32 %285
  %287 = load half, ptr %286, align 2, !tbaa !23
  %288 = fpext contract half %287 to float
  %289 = fmul contract float %284, %288
  %290 = fadd contract float %280, %289
  %291 = or disjoint i32 %201, 9
  %292 = getelementptr inbounds nuw half, ptr %64, i32 %291
  %293 = load half, ptr %292, align 2, !tbaa !23
  %294 = fpext contract half %293 to float
  %295 = or disjoint i32 %202, 72
  %296 = getelementptr inbounds nuw half, ptr %121, i32 %295
  %297 = load half, ptr %296, align 2, !tbaa !23
  %298 = fpext contract half %297 to float
  %299 = fmul contract float %294, %298
  %300 = fadd contract float %290, %299
  %301 = or disjoint i32 %201, 10
  %302 = getelementptr inbounds nuw half, ptr %64, i32 %301
  %303 = load half, ptr %302, align 2, !tbaa !23
  %304 = fpext contract half %303 to float
  %305 = or disjoint i32 %202, 80
  %306 = getelementptr inbounds nuw half, ptr %121, i32 %305
  %307 = load half, ptr %306, align 2, !tbaa !23
  %308 = fpext contract half %307 to float
  %309 = fmul contract float %304, %308
  %310 = fadd contract float %300, %309
  %311 = or disjoint i32 %201, 11
  %312 = getelementptr inbounds nuw half, ptr %64, i32 %311
  %313 = load half, ptr %312, align 2, !tbaa !23
  %314 = fpext contract half %313 to float
  %315 = or disjoint i32 %202, 88
  %316 = getelementptr inbounds nuw half, ptr %121, i32 %315
  %317 = load half, ptr %316, align 2, !tbaa !23
  %318 = fpext contract half %317 to float
  %319 = fmul contract float %314, %318
  %320 = fadd contract float %310, %319
  %321 = or disjoint i32 %201, 12
  %322 = getelementptr inbounds nuw half, ptr %64, i32 %321
  %323 = load half, ptr %322, align 2, !tbaa !23
  %324 = fpext contract half %323 to float
  %325 = or disjoint i32 %202, 96
  %326 = getelementptr inbounds nuw half, ptr %121, i32 %325
  %327 = load half, ptr %326, align 2, !tbaa !23
  %328 = fpext contract half %327 to float
  %329 = fmul contract float %324, %328
  %330 = fadd contract float %320, %329
  %331 = or disjoint i32 %201, 13
  %332 = getelementptr inbounds nuw half, ptr %64, i32 %331
  %333 = load half, ptr %332, align 2, !tbaa !23
  %334 = fpext contract half %333 to float
  %335 = or disjoint i32 %202, 104
  %336 = getelementptr inbounds nuw half, ptr %121, i32 %335
  %337 = load half, ptr %336, align 2, !tbaa !23
  %338 = fpext contract half %337 to float
  %339 = fmul contract float %334, %338
  %340 = fadd contract float %330, %339
  %341 = or i32 %200, 14
  %342 = getelementptr inbounds nuw half, ptr %64, i32 %341
  %343 = load half, ptr %342, align 2, !tbaa !23
  %344 = fpext contract half %343 to float
  %345 = or disjoint i32 %202, 112
  %346 = getelementptr inbounds nuw half, ptr %121, i32 %345
  %347 = load half, ptr %346, align 2, !tbaa !23
  %348 = fpext contract half %347 to float
  %349 = fmul contract float %344, %348
  %350 = fadd contract float %340, %349
  %351 = or i32 %200, 15
  %352 = getelementptr inbounds nuw half, ptr %64, i32 %351
  %353 = load half, ptr %352, align 2, !tbaa !23
  %354 = fpext contract half %353 to float
  %355 = or i32 %199, 120
  %356 = getelementptr inbounds nuw half, ptr %121, i32 %355
  %357 = load half, ptr %356, align 2, !tbaa !23
  %358 = fpext contract half %357 to float
  %359 = fmul contract float %354, %358
  %360 = fadd contract float %350, %359
  %361 = getelementptr inbounds nuw float, ptr %124, i32 %199
  store float %360, ptr %361, align 4, !tbaa !27
  %362 = add i32 %199, %62
  %363 = icmp ult i32 %362, 128
  br i1 %363, label %198, label %365, !llvm.loop !35

364:                                              ; preds = %173
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %28) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %28, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %28) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br label %365

365:                                              ; preds = %198, %364
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %29) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %29, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %29) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br i1 %102, label %366, label %468

366:                                              ; preds = %365
  %367 = icmp samesign ult i32 %162, 9
  %368 = or disjoint i32 %162, 1
  %369 = icmp samesign ult i32 %368, 9
  %370 = or disjoint i32 %162, 2
  %371 = icmp samesign ult i32 %370, 9
  %372 = or disjoint i32 %162, 3
  %373 = icmp samesign ult i32 %372, 9
  %374 = or disjoint i32 %162, 4
  %375 = icmp samesign ult i32 %374, 9
  %376 = or disjoint i32 %162, 5
  %377 = icmp samesign ult i32 %376, 9
  %378 = or disjoint i32 %162, 6
  %379 = icmp samesign ult i32 %378, 9
  %380 = or disjoint i32 %162, 7
  %381 = icmp samesign ult i32 %380, 9
  br label %383

382:                                              ; preds = %462
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %30) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %30, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %30) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br label %470

383:                                              ; preds = %366, %462
  %384 = phi i32 [ %60, %366 ], [ %466, %462 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %46) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %46, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %46) #7
  %385 = or disjoint i32 %384, %118
  %386 = icmp sle i32 %162, %385
  %387 = and i1 %367, %386
  br i1 %387, label %388, label %393

388:                                              ; preds = %383
  %389 = shl nuw nsw i32 %384, 5
  %390 = getelementptr inbounds nuw i8, ptr %124, i32 %389
  %391 = load float, ptr %390, align 4, !tbaa !27
  %392 = fmul contract float %391, 2.500000e-01
  br label %393

393:                                              ; preds = %383, %388
  %394 = phi contract float [ %392, %388 ], [ 0xFFF0000000000000, %383 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #7
  %395 = icmp slt i32 %162, %385
  %396 = and i1 %395, %369
  br i1 %396, label %397, label %402

397:                                              ; preds = %393
  %398 = shl nuw nsw i32 %384, 5
  %399 = getelementptr inbounds nuw i8, ptr %135, i32 %398
  %400 = load float, ptr %399, align 4, !tbaa !27
  %401 = fmul contract float %400, 2.500000e-01
  br label %402

402:                                              ; preds = %393, %397
  %403 = phi contract float [ %401, %397 ], [ 0xFFF0000000000000, %393 ]
  %404 = call contract float @llvm.maxnum.f32(float %394, float %403)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #7
  %405 = icmp sle i32 %370, %385
  %406 = and i1 %405, %371
  br i1 %406, label %407, label %412

407:                                              ; preds = %402
  %408 = shl nuw nsw i32 %384, 5
  %409 = getelementptr inbounds nuw i8, ptr %136, i32 %408
  %410 = load float, ptr %409, align 4, !tbaa !27
  %411 = fmul contract float %410, 2.500000e-01
  br label %412

412:                                              ; preds = %407, %402
  %413 = phi contract float [ %411, %407 ], [ 0xFFF0000000000000, %402 ]
  %414 = call contract float @llvm.maxnum.f32(float %404, float %413)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #7
  %415 = icmp sle i32 %372, %385
  %416 = and i1 %415, %373
  br i1 %416, label %417, label %422

417:                                              ; preds = %412
  %418 = shl nuw nsw i32 %384, 5
  %419 = getelementptr inbounds nuw i8, ptr %137, i32 %418
  %420 = load float, ptr %419, align 4, !tbaa !27
  %421 = fmul contract float %420, 2.500000e-01
  br label %422

422:                                              ; preds = %417, %412
  %423 = phi contract float [ %421, %417 ], [ 0xFFF0000000000000, %412 ]
  %424 = call contract float @llvm.maxnum.f32(float %414, float %423)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #7
  %425 = icmp sle i32 %374, %385
  %426 = and i1 %425, %375
  br i1 %426, label %427, label %432

427:                                              ; preds = %422
  %428 = shl nuw nsw i32 %384, 5
  %429 = getelementptr inbounds nuw i8, ptr %138, i32 %428
  %430 = load float, ptr %429, align 4, !tbaa !27
  %431 = fmul contract float %430, 2.500000e-01
  br label %432

432:                                              ; preds = %427, %422
  %433 = phi contract float [ %431, %427 ], [ 0xFFF0000000000000, %422 ]
  %434 = call contract float @llvm.maxnum.f32(float %424, float %433)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #7
  %435 = icmp sle i32 %376, %385
  %436 = and i1 %435, %377
  br i1 %436, label %437, label %442

437:                                              ; preds = %432
  %438 = shl nuw nsw i32 %384, 5
  %439 = getelementptr inbounds nuw i8, ptr %139, i32 %438
  %440 = load float, ptr %439, align 4, !tbaa !27
  %441 = fmul contract float %440, 2.500000e-01
  br label %442

442:                                              ; preds = %437, %432
  %443 = phi contract float [ %441, %437 ], [ 0xFFF0000000000000, %432 ]
  %444 = call contract float @llvm.maxnum.f32(float %434, float %443)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #7
  %445 = icmp sle i32 %378, %385
  %446 = and i1 %445, %379
  br i1 %446, label %447, label %452

447:                                              ; preds = %442
  %448 = shl nuw nsw i32 %384, 5
  %449 = getelementptr inbounds nuw i8, ptr %140, i32 %448
  %450 = load float, ptr %449, align 4, !tbaa !27
  %451 = fmul contract float %450, 2.500000e-01
  br label %452

452:                                              ; preds = %447, %442
  %453 = phi contract float [ %451, %447 ], [ 0xFFF0000000000000, %442 ]
  %454 = call contract float @llvm.maxnum.f32(float %444, float %453)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #7
  %455 = icmp sle i32 %380, %385
  %456 = and i1 %455, %381
  br i1 %456, label %457, label %462

457:                                              ; preds = %452
  %458 = shl nuw nsw i32 %384, 5
  %459 = getelementptr inbounds nuw i8, ptr %141, i32 %458
  %460 = load float, ptr %459, align 4, !tbaa !27
  %461 = fmul contract float %460, 2.500000e-01
  br label %462

462:                                              ; preds = %457, %452
  %463 = phi contract float [ %461, %457 ], [ 0xFFF0000000000000, %452 ]
  %464 = call contract float @llvm.maxnum.f32(float %454, float %463)
  %465 = getelementptr inbounds nuw float, ptr %125, i32 %384
  store float %464, ptr %465, align 4, !tbaa !27
  %466 = add i32 %384, %62
  %467 = icmp ult i32 %466, 16
  br i1 %467, label %383, label %382, !llvm.loop !36

468:                                              ; preds = %365
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %30) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %30, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %30) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br label %469

469:                                              ; preds = %470, %468
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %31) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %31, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %31) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br i1 %122, label %483, label %482

470:                                              ; preds = %382, %470
  %471 = phi i32 [ %480, %470 ], [ %60, %382 ]
  %472 = getelementptr inbounds nuw float, ptr %101, i32 %471
  %473 = load float, ptr %472, align 4, !tbaa !27
  %474 = getelementptr inbounds nuw float, ptr %125, i32 %471
  %475 = load float, ptr %474, align 4, !tbaa !27
  %476 = call contract float @llvm.maxnum.f32(float %473, float %475)
  %477 = fsub contract float %473, %476
  %478 = call contract float @expf(float noundef %477) #7, !tbaa !37
  %479 = getelementptr inbounds nuw float, ptr %126, i32 %471
  store float %478, ptr %479, align 4, !tbaa !27
  %480 = add i32 %471, %62
  %481 = icmp ult i32 %480, 16
  br i1 %481, label %470, label %469, !llvm.loop !39

482:                                              ; preds = %496, %469
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %32) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %32, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %32) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br i1 %102, label %516, label %508

483:                                              ; preds = %469, %496
  %484 = phi i32 [ %506, %496 ], [ %60, %469 ]
  %485 = and i32 %484, 7
  %486 = or disjoint i32 %485, %162
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %48) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %48, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %48) #7
  %487 = lshr i32 %484, 3
  %488 = or disjoint i32 %487, %118
  %489 = icmp sle i32 %486, %488
  %490 = icmp samesign ult i32 %486, 9
  %491 = and i1 %489, %490
  br i1 %491, label %492, label %496

492:                                              ; preds = %483
  %493 = getelementptr inbounds nuw float, ptr %124, i32 %484
  %494 = load float, ptr %493, align 4, !tbaa !27
  %495 = fmul contract float %494, 2.500000e-01
  br label %496

496:                                              ; preds = %483, %492
  %497 = phi contract float [ %495, %492 ], [ 0xFFF0000000000000, %483 ]
  %498 = getelementptr inbounds nuw float, ptr %101, i32 %487
  %499 = load float, ptr %498, align 4, !tbaa !27
  %500 = getelementptr inbounds nuw float, ptr %125, i32 %487
  %501 = load float, ptr %500, align 4, !tbaa !27
  %502 = call contract float @llvm.maxnum.f32(float %499, float %501)
  %503 = fsub contract float %497, %502
  %504 = call contract float @expf(float noundef %503) #7, !tbaa !37
  %505 = getelementptr inbounds nuw float, ptr %127, i32 %484
  store float %504, ptr %505, align 4, !tbaa !27
  %506 = add i32 %484, %62
  %507 = icmp ult i32 %506, 128
  br i1 %507, label %483, label %482, !llvm.loop !40

508:                                              ; preds = %516, %482
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %33) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %33, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %33) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %15) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %15, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %15) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br i1 %65, label %509, label %545

509:                                              ; preds = %508
  %510 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !15
  %511 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %510)
  %512 = mul i32 %511, 9
  %513 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #6, !srcloc !32
  %514 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %513)
  %515 = shl i32 %514, 5
  br label %546

516:                                              ; preds = %482, %516
  %517 = phi i32 [ %543, %516 ], [ %60, %482 ]
  %518 = shl nuw nsw i32 %517, 5
  %519 = getelementptr inbounds nuw i8, ptr %127, i32 %518
  %520 = load float, ptr %519, align 4, !tbaa !27
  %521 = getelementptr inbounds nuw i8, ptr %142, i32 %518
  %522 = load float, ptr %521, align 4, !tbaa !27
  %523 = fadd contract float %520, %522
  %524 = getelementptr inbounds nuw i8, ptr %143, i32 %518
  %525 = load float, ptr %524, align 4, !tbaa !27
  %526 = fadd contract float %523, %525
  %527 = getelementptr inbounds nuw i8, ptr %144, i32 %518
  %528 = load float, ptr %527, align 4, !tbaa !27
  %529 = fadd contract float %526, %528
  %530 = getelementptr inbounds nuw i8, ptr %145, i32 %518
  %531 = load float, ptr %530, align 4, !tbaa !27
  %532 = fadd contract float %529, %531
  %533 = getelementptr inbounds nuw i8, ptr %146, i32 %518
  %534 = load float, ptr %533, align 4, !tbaa !27
  %535 = fadd contract float %532, %534
  %536 = getelementptr inbounds nuw i8, ptr %147, i32 %518
  %537 = load float, ptr %536, align 4, !tbaa !27
  %538 = fadd contract float %535, %537
  %539 = getelementptr inbounds nuw i8, ptr %148, i32 %518
  %540 = load float, ptr %539, align 4, !tbaa !27
  %541 = fadd contract float %538, %540
  %542 = getelementptr inbounds nuw float, ptr %128, i32 %517
  store float %541, ptr %542, align 4, !tbaa !27
  %543 = add i32 %517, %62
  %544 = icmp ult i32 %543, 16
  br i1 %544, label %516, label %508, !llvm.loop !41

545:                                              ; preds = %564, %508
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br i1 %80, label %570, label %662

546:                                              ; preds = %509, %564
  %547 = phi i32 [ %60, %509 ], [ %567, %564 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %54) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %54, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %54) #7
  %548 = lshr i32 %547, 5
  %549 = or disjoint i32 %548, %162
  %550 = add i32 %512, %549
  %551 = icmp slt i32 %550, 9
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %2, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #7
  %552 = and i32 %547, 31
  %553 = or disjoint i32 %515, %552
  %554 = icmp slt i32 %553, 16
  %555 = and i1 %551, %554
  br i1 %555, label %556, label %564

556:                                              ; preds = %546
  %557 = load i64, ptr %130, align 8, !tbaa !42
  %558 = trunc i64 %557 to i32
  %559 = inttoptr i32 %558 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %55) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %55, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %55) #7
  %560 = shl i32 %550, 5
  %561 = getelementptr inbounds i8, ptr %559, i32 %560
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %3, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #7
  %562 = getelementptr inbounds half, ptr %561, i32 %553
  %563 = load half, ptr %562, align 2, !tbaa !23
  br label %564

564:                                              ; preds = %546, %556
  %565 = phi half [ %563, %556 ], [ 0xH0000, %546 ]
  %566 = getelementptr inbounds nuw half, ptr %129, i32 %547
  store half %565, ptr %566, align 2, !tbaa !23
  %567 = add i32 %547, %62
  %568 = icmp ult i32 %567, 256
  br i1 %568, label %546, label %545, !llvm.loop !43

569:                                              ; preds = %570
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %35) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %35, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %35) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br label %664

570:                                              ; preds = %545, %570
  %571 = phi i32 [ %660, %570 ], [ %60, %545 ]
  %572 = lshr i32 %571, 5
  %573 = and i32 %571, 31
  %574 = getelementptr inbounds nuw float, ptr %79, i32 %571
  %575 = load float, ptr %574, align 4, !tbaa !27
  %576 = getelementptr inbounds nuw float, ptr %126, i32 %572
  %577 = load float, ptr %576, align 4, !tbaa !27
  %578 = fmul contract float %575, %577
  %579 = and i32 %571, 480
  %580 = getelementptr inbounds nuw i8, ptr %127, i32 %579
  %581 = load float, ptr %580, align 4, !tbaa !27
  %582 = fptrunc contract float %581 to half
  %583 = fpext contract half %582 to float
  %584 = getelementptr inbounds nuw half, ptr %129, i32 %573
  %585 = load half, ptr %584, align 2, !tbaa !23
  %586 = fpext contract half %585 to float
  %587 = fmul contract float %583, %586
  %588 = fadd contract float %578, %587
  %589 = getelementptr inbounds nuw i8, ptr %149, i32 %579
  %590 = load float, ptr %589, align 4, !tbaa !27
  %591 = fptrunc contract float %590 to half
  %592 = fpext contract half %591 to float
  %593 = or disjoint i32 %573, 32
  %594 = getelementptr inbounds nuw half, ptr %129, i32 %593
  %595 = load half, ptr %594, align 2, !tbaa !23
  %596 = fpext contract half %595 to float
  %597 = fmul contract float %592, %596
  %598 = fadd contract float %588, %597
  %599 = getelementptr inbounds nuw i8, ptr %150, i32 %579
  %600 = load float, ptr %599, align 4, !tbaa !27
  %601 = fptrunc contract float %600 to half
  %602 = fpext contract half %601 to float
  %603 = or disjoint i32 %573, 64
  %604 = getelementptr inbounds nuw half, ptr %129, i32 %603
  %605 = load half, ptr %604, align 2, !tbaa !23
  %606 = fpext contract half %605 to float
  %607 = fmul contract float %602, %606
  %608 = fadd contract float %598, %607
  %609 = getelementptr inbounds nuw i8, ptr %151, i32 %579
  %610 = load float, ptr %609, align 4, !tbaa !27
  %611 = fptrunc contract float %610 to half
  %612 = fpext contract half %611 to float
  %613 = or disjoint i32 %573, 96
  %614 = getelementptr inbounds nuw half, ptr %129, i32 %613
  %615 = load half, ptr %614, align 2, !tbaa !23
  %616 = fpext contract half %615 to float
  %617 = fmul contract float %612, %616
  %618 = fadd contract float %608, %617
  %619 = getelementptr inbounds nuw i8, ptr %152, i32 %579
  %620 = load float, ptr %619, align 4, !tbaa !27
  %621 = fptrunc contract float %620 to half
  %622 = fpext contract half %621 to float
  %623 = or disjoint i32 %573, 128
  %624 = getelementptr inbounds nuw half, ptr %129, i32 %623
  %625 = load half, ptr %624, align 2, !tbaa !23
  %626 = fpext contract half %625 to float
  %627 = fmul contract float %622, %626
  %628 = fadd contract float %618, %627
  %629 = getelementptr inbounds nuw i8, ptr %153, i32 %579
  %630 = load float, ptr %629, align 4, !tbaa !27
  %631 = fptrunc contract float %630 to half
  %632 = fpext contract half %631 to float
  %633 = or disjoint i32 %573, 160
  %634 = getelementptr inbounds nuw half, ptr %129, i32 %633
  %635 = load half, ptr %634, align 2, !tbaa !23
  %636 = fpext contract half %635 to float
  %637 = fmul contract float %632, %636
  %638 = fadd contract float %628, %637
  %639 = getelementptr inbounds nuw i8, ptr %154, i32 %579
  %640 = load float, ptr %639, align 4, !tbaa !27
  %641 = fptrunc contract float %640 to half
  %642 = fpext contract half %641 to float
  %643 = or disjoint i32 %573, 192
  %644 = getelementptr inbounds nuw half, ptr %129, i32 %643
  %645 = load half, ptr %644, align 2, !tbaa !23
  %646 = fpext contract half %645 to float
  %647 = fmul contract float %642, %646
  %648 = fadd contract float %638, %647
  %649 = getelementptr inbounds nuw i8, ptr %155, i32 %579
  %650 = load float, ptr %649, align 4, !tbaa !27
  %651 = fptrunc contract float %650 to half
  %652 = fpext contract half %651 to float
  %653 = or disjoint i32 %573, 224
  %654 = getelementptr inbounds nuw half, ptr %129, i32 %653
  %655 = load half, ptr %654, align 2, !tbaa !23
  %656 = fpext contract half %655 to float
  %657 = fmul contract float %652, %656
  %658 = fadd contract float %648, %657
  %659 = getelementptr inbounds nuw float, ptr %131, i32 %571
  store float %658, ptr %659, align 4, !tbaa !27
  %660 = add i32 %571, %62
  %661 = icmp ult i32 %660, 512
  br i1 %661, label %570, label %569, !llvm.loop !44

662:                                              ; preds = %545
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %35) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %35, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %35) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br label %663

663:                                              ; preds = %664, %662
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br i1 %102, label %672, label %682

664:                                              ; preds = %569, %664
  %665 = phi i32 [ %669, %664 ], [ %60, %569 ]
  %666 = getelementptr inbounds nuw float, ptr %131, i32 %665
  %667 = load float, ptr %666, align 4, !tbaa !27
  %668 = getelementptr inbounds nuw float, ptr %132, i32 %665
  store float %667, ptr %668, align 4, !tbaa !27
  %669 = add i32 %665, %62
  %670 = icmp ult i32 %669, 512
  br i1 %670, label %664, label %663, !llvm.loop !45

671:                                              ; preds = %672
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %37) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %37, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %37) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br label %684

672:                                              ; preds = %663, %672
  %673 = phi i32 [ %680, %672 ], [ %60, %663 ]
  %674 = getelementptr inbounds nuw float, ptr %101, i32 %673
  %675 = load float, ptr %674, align 4, !tbaa !27
  %676 = getelementptr inbounds nuw float, ptr %125, i32 %673
  %677 = load float, ptr %676, align 4, !tbaa !27
  %678 = call contract float @llvm.maxnum.f32(float %675, float %677)
  %679 = getelementptr inbounds nuw float, ptr %133, i32 %673
  store float %678, ptr %679, align 4, !tbaa !27
  %680 = add i32 %673, %62
  %681 = icmp ult i32 %680, 16
  br i1 %681, label %672, label %671, !llvm.loop !46

682:                                              ; preds = %663
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %37) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %37, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %37) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br label %683

683:                                              ; preds = %684, %682
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %38) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %38, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %38) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br i1 %80, label %698, label %697

684:                                              ; preds = %671, %684
  %685 = phi i32 [ %695, %684 ], [ %60, %671 ]
  %686 = getelementptr inbounds nuw float, ptr %126, i32 %685
  %687 = load float, ptr %686, align 4, !tbaa !27
  %688 = getelementptr inbounds nuw float, ptr %109, i32 %685
  %689 = load float, ptr %688, align 4, !tbaa !27
  %690 = fmul contract float %687, %689
  %691 = getelementptr inbounds nuw float, ptr %128, i32 %685
  %692 = load float, ptr %691, align 4, !tbaa !27
  %693 = fadd contract float %690, %692
  %694 = getelementptr inbounds nuw float, ptr %134, i32 %685
  store float %693, ptr %694, align 4, !tbaa !27
  %695 = add i32 %685, %62
  %696 = icmp ult i32 %695, 16
  br i1 %696, label %684, label %683, !llvm.loop !47

697:                                              ; preds = %698, %683
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %39) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %39, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %39) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br i1 %102, label %706, label %713

698:                                              ; preds = %683, %698
  %699 = phi i32 [ %703, %698 ], [ %60, %683 ]
  %700 = getelementptr inbounds nuw float, ptr %132, i32 %699
  %701 = load float, ptr %700, align 4, !tbaa !27
  %702 = getelementptr inbounds nuw float, ptr %79, i32 %699
  store float %701, ptr %702, align 4, !tbaa !27
  %703 = add i32 %699, %62
  %704 = icmp ult i32 %703, 512
  br i1 %704, label %698, label %697, !llvm.loop !48

705:                                              ; preds = %706
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %40) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %40, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %40) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br label %716

706:                                              ; preds = %697, %706
  %707 = phi i32 [ %711, %706 ], [ %60, %697 ]
  %708 = getelementptr inbounds nuw float, ptr %133, i32 %707
  %709 = load float, ptr %708, align 4, !tbaa !27
  %710 = getelementptr inbounds nuw float, ptr %101, i32 %707
  store float %709, ptr %710, align 4, !tbaa !27
  %711 = add i32 %707, %62
  %712 = icmp ult i32 %711, 16
  br i1 %712, label %706, label %705, !llvm.loop !49

713:                                              ; preds = %697
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %40) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %40, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %40) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  br label %714

714:                                              ; preds = %716, %713
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %41) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %41, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %41) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %23) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %23) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %76, i32 %78) #7, !srcloc !19
  %715 = add nuw nsw i32 %162, 8
  br label %161, !llvm.loop !50

716:                                              ; preds = %705, %716
  %717 = phi i32 [ %721, %716 ], [ %60, %705 ]
  %718 = getelementptr inbounds nuw float, ptr %134, i32 %717
  %719 = load float, ptr %718, align 4, !tbaa !27
  %720 = getelementptr inbounds nuw float, ptr %109, i32 %717
  store float %719, ptr %720, align 4, !tbaa !27
  %721 = add i32 %717, %62
  %722 = icmp ult i32 %721, 16
  br i1 %722, label %716, label %714, !llvm.loop !51

723:                                              ; preds = %749, %167
  ret void

724:                                              ; preds = %168, %749
  %725 = phi i32 [ %60, %168 ], [ %750, %749 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %49) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %49, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %49) #7
  %726 = lshr i32 %725, 5
  %727 = or disjoint i32 %726, %118
  %728 = icmp slt i32 %727, 9
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #7
  %729 = and i32 %725, 31
  %730 = or disjoint i32 %171, %729
  %731 = icmp slt i32 %730, 16
  %732 = and i1 %728, %731
  br i1 %732, label %733, label %749

733:                                              ; preds = %724
  %734 = getelementptr inbounds nuw float, ptr %79, i32 %725
  %735 = load float, ptr %734, align 4, !tbaa !27
  %736 = getelementptr inbounds nuw float, ptr %109, i32 %726
  %737 = load float, ptr %736, align 4, !tbaa !27
  %738 = fdiv contract float %735, %737
  %739 = load i64, ptr %172, align 8, !tbaa !52
  %740 = trunc i64 %739 to i32
  %741 = inttoptr i32 %740 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %56) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %56, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %742 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !15
  %743 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %742)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %56) #7
  %744 = mul i32 %743, 9
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %50) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %50, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %50) #7
  %745 = add i32 %744, %727
  %746 = shl i32 %745, 6
  %747 = getelementptr inbounds i8, ptr %741, i32 %746
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #7
  %748 = getelementptr inbounds float, ptr %747, i32 %730
  store float %738, ptr %748, align 4, !tbaa !27
  br label %749

749:                                              ; preds = %724, %733
  %750 = add i32 %725, %62
  %751 = icmp ult i32 %750, 512
  br i1 %751, label %724, label %723, !llvm.loop !53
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
!12 = !{i64 2147662908}
!13 = !{i64 2147664062}
!14 = !{i64 2148705944}
!15 = !{i64 2147663648}
!16 = !{i64 2147663441}
!17 = !{i64 2147665304}
!18 = !{i64 2147665925}
!19 = !{i64 51458}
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
!32 = !{i64 2147663855}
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
!50 = distinct !{!50, !26}
!51 = distinct !{!51, !26}
!52 = !{!21, !22, i64 24}
!53 = distinct !{!53, !26}
