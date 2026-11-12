; ModuleID = '/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645399/compile/compile_gaac3x6h/kernel.cpp'
source_filename = "/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645399/compile/compile_gaac3x6h/kernel.cpp"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown-elf"

@.str = private unnamed_addr constant [15 x i8] c"vortex.uniform\00", section "llvm.metadata"
@.str.1 = private unnamed_addr constant [93 x i8] c"/scratch/jameszhang23/Triton_2_Vortex_Compiler/p5-645399/compile/compile_gaac3x6h/kernel.cpp\00", section "llvm.metadata"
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
  %86 = mul i32 %85, 9
  %87 = add i32 %86, %83
  %88 = shl i32 %75, 4
  %89 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %88, i32 0, i32 %87, i32 %69) #7, !srcloc !21
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %89) #7, !srcloc !22
  br label %90

90:                                               ; preds = %79, %1
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %75, i32 %72) #7, !srcloc !23
  %91 = getelementptr inbounds nuw i8, ptr %70, i32 512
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
  %94 = getelementptr inbounds nuw i8, ptr %70, i32 2560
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
  %102 = getelementptr inbounds nuw i8, ptr %70, i32 2624
  br i1 %95, label %160, label %108

103:                                              ; preds = %93, %103
  %104 = phi i32 [ %106, %103 ], [ %66, %93 ]
  %105 = getelementptr inbounds nuw float, ptr %94, i32 %104
  store float 0xFFF0000000000000, ptr %105, align 4, !tbaa !24
  %106 = add i32 %104, %68
  %107 = icmp ult i32 %106, 16
  br i1 %107, label %103, label %101, !llvm.loop !28

108:                                              ; preds = %160, %101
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
  %113 = icmp slt i32 %112, 9
  %114 = getelementptr inbounds nuw i8, ptr %70, i32 2688
  %115 = icmp ult i32 %66, 128
  %116 = getelementptr inbounds nuw i8, ptr %65, i32 8
  %117 = getelementptr inbounds nuw i8, ptr %70, i32 2944
  %118 = getelementptr inbounds nuw i8, ptr %70, i32 3456
  %119 = icmp ult i32 %66, 64
  %120 = shl i32 %66, 4
  %121 = and i32 %120, -64
  %122 = ptrtoint ptr %118 to i32
  %123 = shl i32 %66, 3
  %124 = and i32 %123, -32
  %125 = getelementptr inbounds nuw float, ptr %117, i32 %124
  %126 = getelementptr inbounds nuw i8, ptr %70, i32 3584
  %127 = getelementptr inbounds nuw i8, ptr %70, i32 3648
  %128 = getelementptr inbounds nuw i8, ptr %70, i32 3712
  %129 = shl i32 %75, 4
  %130 = or disjoint i32 %129, 1
  %131 = ptrtoint ptr %128 to i32
  %132 = getelementptr inbounds nuw i8, ptr %70, i32 4224
  %133 = getelementptr inbounds nuw i8, ptr %70, i32 4480
  %134 = getelementptr inbounds nuw i8, ptr %70, i32 6528
  %135 = and i32 %66, -4
  %136 = getelementptr inbounds nuw half, ptr %132, i32 %124
  %137 = ptrtoint ptr %134 to i32
  %138 = shl i32 %66, 5
  %139 = and i32 %138, -128
  %140 = getelementptr inbounds nuw i8, ptr %70, i32 6656
  %141 = getelementptr inbounds nuw i8, ptr %70, i32 8704
  %142 = getelementptr inbounds nuw i8, ptr %70, i32 8768
  %143 = getelementptr inbounds nuw half, ptr %70, i32 %121
  %144 = or disjoint i32 %121, 8
  %145 = getelementptr inbounds nuw half, ptr %70, i32 %144
  %146 = getelementptr inbounds nuw i8, ptr %70, i32 2948
  %147 = getelementptr inbounds nuw i8, ptr %70, i32 2952
  %148 = getelementptr inbounds nuw i8, ptr %70, i32 2956
  %149 = getelementptr inbounds nuw i8, ptr %70, i32 2960
  %150 = getelementptr inbounds nuw i8, ptr %70, i32 2964
  %151 = getelementptr inbounds nuw i8, ptr %70, i32 2968
  %152 = getelementptr inbounds nuw i8, ptr %70, i32 2972
  %153 = getelementptr inbounds nuw i8, ptr %70, i32 2948
  %154 = getelementptr inbounds nuw i8, ptr %70, i32 2952
  %155 = getelementptr inbounds nuw i8, ptr %70, i32 2956
  %156 = getelementptr inbounds nuw i8, ptr %70, i32 2960
  %157 = getelementptr inbounds nuw i8, ptr %70, i32 2964
  %158 = getelementptr inbounds nuw i8, ptr %70, i32 2968
  %159 = getelementptr inbounds nuw i8, ptr %70, i32 2972
  br label %165

160:                                              ; preds = %101, %160
  %161 = phi i32 [ %163, %160 ], [ %66, %101 ]
  %162 = getelementptr inbounds nuw float, ptr %102, i32 %161
  store float 0.000000e+00, ptr %162, align 4, !tbaa !24
  %163 = add i32 %161, %68
  %164 = icmp ult i32 %163, 16
  br i1 %164, label %160, label %108, !llvm.loop !29

165:                                              ; preds = %746, %108
  %166 = phi i32 [ 0, %108 ], [ %747, %746 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %31) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %31, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %31) #7
  br i1 %113, label %167, label %168

167:                                              ; preds = %165
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %32) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %32, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %32) #7
  br label %168

168:                                              ; preds = %165, %167
  %169 = phi i32 [ %112, %167 ], [ 9, %165 ]
  %170 = icmp slt i32 %166, %169
  br i1 %170, label %177, label %171

171:                                              ; preds = %168
  br i1 %92, label %172, label %755

172:                                              ; preds = %171
  %173 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #6, !srcloc !30
  %174 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %173)
  %175 = shl i32 %174, 5
  %176 = getelementptr inbounds nuw i8, ptr %65, i32 24
  br label %756

177:                                              ; preds = %168
  br i1 %115, label %179, label %178

178:                                              ; preds = %197, %177
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %10) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %10, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %10) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %46) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %46, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %46) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br i1 %119, label %298, label %218

179:                                              ; preds = %177, %197
  %180 = phi i32 [ %200, %197 ], [ %66, %177 ]
  %181 = and i32 %180, 7
  %182 = or disjoint i32 %181, %166
  %183 = icmp samesign ult i32 %182, 9
  br i1 %183, label %184, label %197

184:                                              ; preds = %179
  %185 = lshr i32 %180, 3
  %186 = load i64, ptr %116, align 8, !tbaa !31
  %187 = trunc i64 %186 to i32
  %188 = inttoptr i32 %187 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %27) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %27, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %189 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !20
  %190 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %189)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %27) #7
  %191 = mul i32 %190, 9
  %192 = add i32 %191, %182
  %193 = shl i32 %192, 5
  %194 = getelementptr inbounds i8, ptr %188, i32 %193
  %195 = getelementptr inbounds nuw half, ptr %194, i32 %185
  %196 = load half, ptr %195, align 2, !tbaa !34
  br label %197

197:                                              ; preds = %179, %184
  %198 = phi half [ %196, %184 ], [ 0xH0000, %179 ]
  %199 = getelementptr inbounds nuw half, ptr %114, i32 %180
  store half %198, ptr %199, align 2, !tbaa !34
  %200 = add i32 %180, %68
  %201 = icmp ult i32 %200, 128
  br i1 %201, label %179, label %178, !llvm.loop !36

202:                                              ; preds = %268
  %203 = icmp samesign ult i32 %166, 9
  %204 = or disjoint i32 %166, 1
  %205 = icmp samesign ult i32 %204, 9
  %206 = or disjoint i32 %166, 2
  %207 = icmp samesign ult i32 %206, 9
  %208 = or disjoint i32 %166, 3
  %209 = icmp samesign ult i32 %208, 9
  %210 = or disjoint i32 %166, 4
  %211 = icmp samesign ult i32 %210, 9
  %212 = or disjoint i32 %166, 5
  %213 = icmp samesign ult i32 %212, 9
  %214 = or disjoint i32 %166, 6
  %215 = icmp samesign ult i32 %214, 9
  %216 = or disjoint i32 %166, 7
  %217 = icmp samesign ult i32 %216, 9
  br label %332

218:                                              ; preds = %298, %178
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %219 = call i32 asm "csrr $0, $1", "=r,i"(i32 3264) #6
  %220 = lshr i32 %219, 1
  %221 = shl i32 %219, 1
  %222 = and i32 %221, 2
  %223 = shl i32 %220, 4
  %224 = getelementptr i16, ptr %143, i32 %222
  %225 = getelementptr i16, ptr %224, i32 %223
  %226 = load float, ptr %225, align 4, !tbaa !24
  %227 = or disjoint i32 %222, %223
  %228 = or disjoint i32 %227, 4
  %229 = getelementptr inbounds nuw i16, ptr %143, i32 %228
  %230 = load float, ptr %229, align 4, !tbaa !24
  %231 = add i32 %223, 32
  %232 = or disjoint i32 %231, %222
  %233 = getelementptr inbounds nuw i16, ptr %143, i32 %232
  %234 = load float, ptr %233, align 4, !tbaa !24
  %235 = or disjoint i32 %232, 4
  %236 = getelementptr inbounds nuw i16, ptr %143, i32 %235
  %237 = load float, ptr %236, align 4, !tbaa !24
  %238 = call i32 asm "csrr $0, $1", "=r,i"(i32 4035) #6
  %239 = sub i32 %122, %238
  %240 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %226, float %230, float %234, float %237, i32 %239, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 0.000000e+00) #7, !srcloc !37
  %241 = extractvalue { float, float, float, float, float, float, float, float } %240, 0
  %242 = extractvalue { float, float, float, float, float, float, float, float } %240, 1
  %243 = extractvalue { float, float, float, float, float, float, float, float } %240, 2
  %244 = extractvalue { float, float, float, float, float, float, float, float } %240, 3
  %245 = extractvalue { float, float, float, float, float, float, float, float } %240, 4
  %246 = extractvalue { float, float, float, float, float, float, float, float } %240, 5
  %247 = extractvalue { float, float, float, float, float, float, float, float } %240, 6
  %248 = extractvalue { float, float, float, float, float, float, float, float } %240, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %48) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %48, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %48) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br i1 %119, label %249, label %268

249:                                              ; preds = %218, %249
  %250 = phi i32 [ %266, %249 ], [ %66, %218 ]
  %251 = lshr i32 %250, 3
  %252 = or disjoint i32 %250, 64
  %253 = getelementptr inbounds nuw half, ptr %114, i32 %252
  %254 = load i16, ptr %253, align 2, !tbaa !38
  %255 = and i32 %251, 4
  %256 = and i32 %251, 3
  %257 = lshr i32 %250, 1
  %258 = and i32 %257, 3
  %259 = or disjoint i32 %255, %258
  %260 = shl nuw nsw i32 %259, 3
  %261 = shl nuw nsw i32 %250, 2
  %262 = and i32 %261, 4
  %263 = or disjoint i32 %260, %262
  %264 = or disjoint i32 %263, %256
  %265 = getelementptr inbounds nuw i16, ptr %118, i32 %264
  store i16 %254, ptr %265, align 2, !tbaa !38
  %266 = add i32 %250, %68
  %267 = icmp ult i32 %266, 64
  br i1 %267, label %249, label %268, !llvm.loop !40

268:                                              ; preds = %249, %218
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %11) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %11, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %11) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %47) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %47, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %47) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %269 = getelementptr i16, ptr %145, i32 %222
  %270 = getelementptr i16, ptr %269, i32 %223
  %271 = load float, ptr %270, align 4, !tbaa !24
  %272 = getelementptr inbounds nuw i16, ptr %145, i32 %228
  %273 = load float, ptr %272, align 4, !tbaa !24
  %274 = getelementptr inbounds nuw i16, ptr %145, i32 %232
  %275 = load float, ptr %274, align 4, !tbaa !24
  %276 = getelementptr inbounds nuw i16, ptr %145, i32 %235
  %277 = load float, ptr %276, align 4, !tbaa !24
  %278 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %271, float %273, float %275, float %277, i32 %239, float %241, float %242, float %243, float %244, float %245, float %246, float %247, float %248) #7, !srcloc !37
  %279 = extractvalue { float, float, float, float, float, float, float, float } %278, 0
  %280 = extractvalue { float, float, float, float, float, float, float, float } %278, 1
  %281 = extractvalue { float, float, float, float, float, float, float, float } %278, 2
  %282 = extractvalue { float, float, float, float, float, float, float, float } %278, 3
  %283 = extractvalue { float, float, float, float, float, float, float, float } %278, 4
  %284 = extractvalue { float, float, float, float, float, float, float, float } %278, 5
  %285 = extractvalue { float, float, float, float, float, float, float, float } %278, 6
  %286 = extractvalue { float, float, float, float, float, float, float, float } %278, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %12) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %12, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %12) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %48) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %48, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %48) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %287 = and i32 %219, 1
  %288 = shl i32 %220, 3
  %289 = getelementptr inbounds nuw float, ptr %125, i32 %288
  %290 = getelementptr inbounds nuw float, ptr %289, i32 %287
  store float %279, ptr %290, align 4, !tbaa !24
  %291 = getelementptr inbounds nuw i8, ptr %290, i32 64
  store float %280, ptr %291, align 4, !tbaa !24
  %292 = getelementptr inbounds nuw i8, ptr %290, i32 8
  store float %281, ptr %292, align 4, !tbaa !24
  %293 = getelementptr inbounds nuw i8, ptr %290, i32 72
  store float %282, ptr %293, align 4, !tbaa !24
  %294 = getelementptr inbounds nuw i8, ptr %290, i32 16
  store float %283, ptr %294, align 4, !tbaa !24
  %295 = getelementptr inbounds nuw i8, ptr %290, i32 80
  store float %284, ptr %295, align 4, !tbaa !24
  %296 = getelementptr inbounds nuw i8, ptr %290, i32 24
  store float %285, ptr %296, align 4, !tbaa !24
  %297 = getelementptr inbounds nuw i8, ptr %290, i32 88
  store float %286, ptr %297, align 4, !tbaa !24
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %13) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %13, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %13) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %49) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %49, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %49) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br i1 %95, label %202, label %417

298:                                              ; preds = %178, %298
  %299 = phi i32 [ %314, %298 ], [ %66, %178 ]
  %300 = lshr i32 %299, 3
  %301 = getelementptr inbounds nuw half, ptr %114, i32 %299
  %302 = load i16, ptr %301, align 2, !tbaa !38
  %303 = and i32 %300, 4
  %304 = and i32 %300, 3
  %305 = lshr i32 %299, 1
  %306 = and i32 %305, 3
  %307 = or disjoint i32 %303, %306
  %308 = shl nuw nsw i32 %307, 3
  %309 = shl nuw nsw i32 %299, 2
  %310 = and i32 %309, 4
  %311 = or disjoint i32 %308, %310
  %312 = or disjoint i32 %311, %304
  %313 = getelementptr inbounds nuw i16, ptr %118, i32 %312
  store i16 %302, ptr %313, align 2, !tbaa !38
  %314 = add i32 %299, %68
  %315 = icmp ult i32 %314, 64
  br i1 %315, label %298, label %218, !llvm.loop !40

316:                                              ; preds = %411
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %50) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %50, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %50) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %317 = icmp samesign ult i32 %166, 9
  %318 = or disjoint i32 %166, 1
  %319 = icmp samesign ult i32 %318, 9
  %320 = or disjoint i32 %166, 2
  %321 = icmp samesign ult i32 %320, 9
  %322 = or disjoint i32 %166, 3
  %323 = icmp samesign ult i32 %322, 9
  %324 = or disjoint i32 %166, 4
  %325 = icmp samesign ult i32 %324, 9
  %326 = or disjoint i32 %166, 5
  %327 = icmp samesign ult i32 %326, 9
  %328 = or disjoint i32 %166, 6
  %329 = icmp samesign ult i32 %328, 9
  %330 = or disjoint i32 %166, 7
  %331 = icmp samesign ult i32 %330, 9
  br label %419

332:                                              ; preds = %202, %411
  %333 = phi i32 [ %66, %202 ], [ %415, %411 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %33) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %33, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %33) #7
  %334 = or disjoint i32 %333, %111
  %335 = icmp sle i32 %166, %334
  %336 = and i1 %203, %335
  br i1 %336, label %337, label %342

337:                                              ; preds = %332
  %338 = shl nuw nsw i32 %333, 5
  %339 = getelementptr inbounds nuw i8, ptr %117, i32 %338
  %340 = load float, ptr %339, align 4, !tbaa !24
  %341 = fmul contract float %340, 2.500000e-01
  br label %342

342:                                              ; preds = %332, %337
  %343 = phi contract float [ %341, %337 ], [ 0xFFF0000000000000, %332 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  %344 = icmp slt i32 %166, %334
  %345 = and i1 %344, %205
  br i1 %345, label %346, label %351

346:                                              ; preds = %342
  %347 = shl nuw nsw i32 %333, 5
  %348 = getelementptr inbounds nuw i8, ptr %146, i32 %347
  %349 = load float, ptr %348, align 4, !tbaa !24
  %350 = fmul contract float %349, 2.500000e-01
  br label %351

351:                                              ; preds = %342, %346
  %352 = phi contract float [ %350, %346 ], [ 0xFFF0000000000000, %342 ]
  %353 = call contract float @llvm.maxnum.f32(float %343, float %352)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  %354 = icmp sle i32 %206, %334
  %355 = and i1 %354, %207
  br i1 %355, label %356, label %361

356:                                              ; preds = %351
  %357 = shl nuw nsw i32 %333, 5
  %358 = getelementptr inbounds nuw i8, ptr %147, i32 %357
  %359 = load float, ptr %358, align 4, !tbaa !24
  %360 = fmul contract float %359, 2.500000e-01
  br label %361

361:                                              ; preds = %356, %351
  %362 = phi contract float [ %360, %356 ], [ 0xFFF0000000000000, %351 ]
  %363 = call contract float @llvm.maxnum.f32(float %353, float %362)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  %364 = icmp sle i32 %208, %334
  %365 = and i1 %364, %209
  br i1 %365, label %366, label %371

366:                                              ; preds = %361
  %367 = shl nuw nsw i32 %333, 5
  %368 = getelementptr inbounds nuw i8, ptr %148, i32 %367
  %369 = load float, ptr %368, align 4, !tbaa !24
  %370 = fmul contract float %369, 2.500000e-01
  br label %371

371:                                              ; preds = %366, %361
  %372 = phi contract float [ %370, %366 ], [ 0xFFF0000000000000, %361 ]
  %373 = call contract float @llvm.maxnum.f32(float %363, float %372)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  %374 = icmp sle i32 %210, %334
  %375 = and i1 %374, %211
  br i1 %375, label %376, label %381

376:                                              ; preds = %371
  %377 = shl nuw nsw i32 %333, 5
  %378 = getelementptr inbounds nuw i8, ptr %149, i32 %377
  %379 = load float, ptr %378, align 4, !tbaa !24
  %380 = fmul contract float %379, 2.500000e-01
  br label %381

381:                                              ; preds = %376, %371
  %382 = phi contract float [ %380, %376 ], [ 0xFFF0000000000000, %371 ]
  %383 = call contract float @llvm.maxnum.f32(float %373, float %382)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  %384 = icmp sle i32 %212, %334
  %385 = and i1 %384, %213
  br i1 %385, label %386, label %391

386:                                              ; preds = %381
  %387 = shl nuw nsw i32 %333, 5
  %388 = getelementptr inbounds nuw i8, ptr %150, i32 %387
  %389 = load float, ptr %388, align 4, !tbaa !24
  %390 = fmul contract float %389, 2.500000e-01
  br label %391

391:                                              ; preds = %386, %381
  %392 = phi contract float [ %390, %386 ], [ 0xFFF0000000000000, %381 ]
  %393 = call contract float @llvm.maxnum.f32(float %383, float %392)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  %394 = icmp sle i32 %214, %334
  %395 = and i1 %394, %215
  br i1 %395, label %396, label %401

396:                                              ; preds = %391
  %397 = shl nuw nsw i32 %333, 5
  %398 = getelementptr inbounds nuw i8, ptr %151, i32 %397
  %399 = load float, ptr %398, align 4, !tbaa !24
  %400 = fmul contract float %399, 2.500000e-01
  br label %401

401:                                              ; preds = %396, %391
  %402 = phi contract float [ %400, %396 ], [ 0xFFF0000000000000, %391 ]
  %403 = call contract float @llvm.maxnum.f32(float %393, float %402)
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %34) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %34, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %34) #7
  %404 = icmp sle i32 %216, %334
  %405 = and i1 %404, %217
  br i1 %405, label %406, label %411

406:                                              ; preds = %401
  %407 = shl nuw nsw i32 %333, 5
  %408 = getelementptr inbounds nuw i8, ptr %152, i32 %407
  %409 = load float, ptr %408, align 4, !tbaa !24
  %410 = fmul contract float %409, 2.500000e-01
  br label %411

411:                                              ; preds = %406, %401
  %412 = phi contract float [ %410, %406 ], [ 0xFFF0000000000000, %401 ]
  %413 = call contract float @llvm.maxnum.f32(float %403, float %412)
  %414 = getelementptr inbounds nuw float, ptr %126, i32 %333
  store float %413, ptr %414, align 4, !tbaa !24
  %415 = add i32 %333, %68
  %416 = icmp ult i32 %415, 16
  br i1 %416, label %332, label %316, !llvm.loop !41

417:                                              ; preds = %268
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %14, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %50) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %50, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %50) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br label %418

418:                                              ; preds = %517, %417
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
  br i1 %78, label %525, label %535

419:                                              ; preds = %316, %517
  %420 = phi i32 [ %66, %316 ], [ %523, %517 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %35) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %35, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %35) #7
  %421 = or disjoint i32 %420, %111
  %422 = icmp sle i32 %166, %421
  %423 = and i1 %317, %422
  br i1 %423, label %424, label %429

424:                                              ; preds = %419
  %425 = shl nuw nsw i32 %420, 5
  %426 = getelementptr inbounds nuw i8, ptr %117, i32 %425
  %427 = load float, ptr %426, align 4, !tbaa !24
  %428 = fmul contract float %427, 2.500000e-01
  br label %429

429:                                              ; preds = %419, %424
  %430 = phi contract float [ %428, %424 ], [ 0xFFF0000000000000, %419 ]
  %431 = getelementptr inbounds nuw float, ptr %94, i32 %420
  %432 = load float, ptr %431, align 4, !tbaa !24
  %433 = getelementptr inbounds nuw float, ptr %126, i32 %420
  %434 = load float, ptr %433, align 4, !tbaa !24
  %435 = call contract float @llvm.maxnum.f32(float %432, float %434)
  %436 = fsub contract float %430, %435
  %437 = call contract float @expf(float noundef %436) #7, !tbaa !42
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  %438 = icmp slt i32 %166, %421
  %439 = and i1 %438, %319
  br i1 %439, label %440, label %445

440:                                              ; preds = %429
  %441 = shl nuw nsw i32 %420, 5
  %442 = getelementptr inbounds nuw i8, ptr %153, i32 %441
  %443 = load float, ptr %442, align 4, !tbaa !24
  %444 = fmul contract float %443, 2.500000e-01
  br label %445

445:                                              ; preds = %429, %440
  %446 = phi contract float [ %444, %440 ], [ 0xFFF0000000000000, %429 ]
  %447 = fsub contract float %446, %435
  %448 = call contract float @expf(float noundef %447) #7, !tbaa !42
  %449 = fadd contract float %437, %448
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  %450 = icmp sle i32 %320, %421
  %451 = and i1 %450, %321
  br i1 %451, label %452, label %457

452:                                              ; preds = %445
  %453 = shl nuw nsw i32 %420, 5
  %454 = getelementptr inbounds nuw i8, ptr %154, i32 %453
  %455 = load float, ptr %454, align 4, !tbaa !24
  %456 = fmul contract float %455, 2.500000e-01
  br label %457

457:                                              ; preds = %452, %445
  %458 = phi contract float [ %456, %452 ], [ 0xFFF0000000000000, %445 ]
  %459 = fsub contract float %458, %435
  %460 = call contract float @expf(float noundef %459) #7, !tbaa !42
  %461 = fadd contract float %449, %460
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  %462 = icmp sle i32 %322, %421
  %463 = and i1 %462, %323
  br i1 %463, label %464, label %469

464:                                              ; preds = %457
  %465 = shl nuw nsw i32 %420, 5
  %466 = getelementptr inbounds nuw i8, ptr %155, i32 %465
  %467 = load float, ptr %466, align 4, !tbaa !24
  %468 = fmul contract float %467, 2.500000e-01
  br label %469

469:                                              ; preds = %464, %457
  %470 = phi contract float [ %468, %464 ], [ 0xFFF0000000000000, %457 ]
  %471 = fsub contract float %470, %435
  %472 = call contract float @expf(float noundef %471) #7, !tbaa !42
  %473 = fadd contract float %461, %472
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  %474 = icmp sle i32 %324, %421
  %475 = and i1 %474, %325
  br i1 %475, label %476, label %481

476:                                              ; preds = %469
  %477 = shl nuw nsw i32 %420, 5
  %478 = getelementptr inbounds nuw i8, ptr %156, i32 %477
  %479 = load float, ptr %478, align 4, !tbaa !24
  %480 = fmul contract float %479, 2.500000e-01
  br label %481

481:                                              ; preds = %476, %469
  %482 = phi contract float [ %480, %476 ], [ 0xFFF0000000000000, %469 ]
  %483 = fsub contract float %482, %435
  %484 = call contract float @expf(float noundef %483) #7, !tbaa !42
  %485 = fadd contract float %473, %484
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  %486 = icmp sle i32 %326, %421
  %487 = and i1 %486, %327
  br i1 %487, label %488, label %493

488:                                              ; preds = %481
  %489 = shl nuw nsw i32 %420, 5
  %490 = getelementptr inbounds nuw i8, ptr %157, i32 %489
  %491 = load float, ptr %490, align 4, !tbaa !24
  %492 = fmul contract float %491, 2.500000e-01
  br label %493

493:                                              ; preds = %488, %481
  %494 = phi contract float [ %492, %488 ], [ 0xFFF0000000000000, %481 ]
  %495 = fsub contract float %494, %435
  %496 = call contract float @expf(float noundef %495) #7, !tbaa !42
  %497 = fadd contract float %485, %496
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  %498 = icmp sle i32 %328, %421
  %499 = and i1 %498, %329
  br i1 %499, label %500, label %505

500:                                              ; preds = %493
  %501 = shl nuw nsw i32 %420, 5
  %502 = getelementptr inbounds nuw i8, ptr %158, i32 %501
  %503 = load float, ptr %502, align 4, !tbaa !24
  %504 = fmul contract float %503, 2.500000e-01
  br label %505

505:                                              ; preds = %500, %493
  %506 = phi contract float [ %504, %500 ], [ 0xFFF0000000000000, %493 ]
  %507 = fsub contract float %506, %435
  %508 = call contract float @expf(float noundef %507) #7, !tbaa !42
  %509 = fadd contract float %497, %508
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %36) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %36, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %36) #7
  %510 = icmp sle i32 %330, %421
  %511 = and i1 %510, %331
  br i1 %511, label %512, label %517

512:                                              ; preds = %505
  %513 = shl nuw nsw i32 %420, 5
  %514 = getelementptr inbounds nuw i8, ptr %159, i32 %513
  %515 = load float, ptr %514, align 4, !tbaa !24
  %516 = fmul contract float %515, 2.500000e-01
  br label %517

517:                                              ; preds = %512, %505
  %518 = phi contract float [ %516, %512 ], [ 0xFFF0000000000000, %505 ]
  %519 = fsub contract float %518, %435
  %520 = call contract float @expf(float noundef %519) #7, !tbaa !42
  %521 = fadd contract float %509, %520
  %522 = getelementptr inbounds nuw float, ptr %127, i32 %420
  store float %521, ptr %522, align 4, !tbaa !24
  %523 = add i32 %420, %68
  %524 = icmp ult i32 %523, 16
  br i1 %524, label %419, label %418, !llvm.loop !44

525:                                              ; preds = %418
  %526 = call i32 asm sideeffect ".insn r $1, 6, 0, $0, $2, $3", "=r,i,r,r,~{memory}"(i32 11, i32 %75, i32 -2147483647) #7, !srcloc !18
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %4, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  %527 = call i32 asm "csrr $0, $1", "=r,i"(i32 3288) #6, !srcloc !30
  %528 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %527)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4) #7
  %529 = shl i32 %528, 5
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %28) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %28, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %530 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !20
  %531 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %530)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %28) #7
  %532 = mul i32 %531, 9
  %533 = add i32 %532, %166
  %534 = call i32 asm sideeffect ".insn r4 $1, 0, $2, $0, $3, $4, $5", "={x31},i,i,r,r,r,{x31}"(i32 43, i32 0, i32 %130, i32 %529, i32 %533, i32 %131) #7, !srcloc !21
  call void asm sideeffect ".insn r $0, 0, $1, x0, $2, x0\0A\09", "i,i,{x31},~{memory}"(i32 11, i32 3, i32 %534) #7, !srcloc !22
  br label %535

535:                                              ; preds = %525, %418
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %75, i32 %72) #7, !srcloc !23
  br i1 %115, label %573, label %536

536:                                              ; preds = %586, %535
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %16) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %16, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %16) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %53) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %53, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %53) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %537 = add i32 %220, %135
  %538 = or disjoint i32 %288, 4
  %539 = getelementptr i16, ptr %136, i32 %222
  %540 = getelementptr i16, ptr %539, i32 %288
  %541 = or disjoint i32 %222, %538
  %542 = getelementptr inbounds nuw i16, ptr %136, i32 %541
  %543 = add i32 %288, 16
  %544 = or disjoint i32 %543, %222
  %545 = getelementptr inbounds nuw i16, ptr %136, i32 %544
  %546 = or disjoint i32 %544, 4
  %547 = getelementptr inbounds nuw i16, ptr %136, i32 %546
  %548 = shl i32 %220, 7
  %549 = getelementptr i8, ptr %133, i32 %548
  %550 = getelementptr float, ptr %549, i32 %287
  %551 = shl i32 %537, 5
  %552 = getelementptr float, ptr %91, i32 %551
  %553 = getelementptr inbounds nuw float, ptr %94, i32 %537
  %554 = getelementptr inbounds nuw float, ptr %126, i32 %537
  %555 = add i32 %537, 2
  %556 = shl i32 %555, 5
  %557 = getelementptr float, ptr %91, i32 %556
  %558 = getelementptr inbounds nuw float, ptr %94, i32 %555
  %559 = getelementptr inbounds nuw float, ptr %126, i32 %555
  %560 = or disjoint i32 %551, 2
  %561 = getelementptr float, ptr %91, i32 %560
  %562 = or disjoint i32 %556, 2
  %563 = getelementptr float, ptr %91, i32 %562
  %564 = or disjoint i32 %551, 4
  %565 = getelementptr float, ptr %91, i32 %564
  %566 = or disjoint i32 %556, 4
  %567 = getelementptr float, ptr %91, i32 %566
  %568 = or disjoint i32 %551, 6
  %569 = getelementptr float, ptr %91, i32 %568
  %570 = or disjoint i32 %556, 6
  %571 = getelementptr float, ptr %91, i32 %570
  %572 = sub i32 %137, %238
  br label %600

573:                                              ; preds = %535, %586
  %574 = phi i32 [ %597, %586 ], [ %66, %535 ]
  %575 = and i32 %574, 7
  %576 = or disjoint i32 %575, %166
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %37) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %37, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %37) #7
  %577 = lshr i32 %574, 3
  %578 = or disjoint i32 %577, %111
  %579 = icmp sle i32 %576, %578
  %580 = icmp samesign ult i32 %576, 9
  %581 = and i1 %579, %580
  br i1 %581, label %582, label %586

582:                                              ; preds = %573
  %583 = getelementptr inbounds nuw float, ptr %117, i32 %574
  %584 = load float, ptr %583, align 4, !tbaa !24
  %585 = fmul contract float %584, 2.500000e-01
  br label %586

586:                                              ; preds = %573, %582
  %587 = phi contract float [ %585, %582 ], [ 0xFFF0000000000000, %573 ]
  %588 = getelementptr inbounds nuw float, ptr %94, i32 %577
  %589 = load float, ptr %588, align 4, !tbaa !24
  %590 = getelementptr inbounds nuw float, ptr %126, i32 %577
  %591 = load float, ptr %590, align 4, !tbaa !24
  %592 = call contract float @llvm.maxnum.f32(float %589, float %591)
  %593 = fsub contract float %587, %592
  %594 = call contract float @expf(float noundef %593) #7, !tbaa !42
  %595 = fptrunc contract float %594 to half
  %596 = getelementptr inbounds nuw half, ptr %132, i32 %574
  store half %595, ptr %596, align 2, !tbaa !34
  %597 = add i32 %574, %68
  %598 = icmp ult i32 %597, 128
  br i1 %598, label %573, label %536, !llvm.loop !45

599:                                              ; preds = %645
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %19) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %19, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %19) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %56) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %56, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %56) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br i1 %92, label %691, label %690

600:                                              ; preds = %536, %645
  %601 = phi i32 [ 0, %536 ], [ %668, %645 ]
  %602 = or disjoint i32 %287, %601
  %603 = getelementptr float, ptr %552, i32 %602
  %604 = load float, ptr %603, align 4, !tbaa !24
  %605 = load float, ptr %553, align 4, !tbaa !24
  %606 = load float, ptr %554, align 4, !tbaa !24
  %607 = call contract float @llvm.maxnum.f32(float %605, float %606)
  %608 = fsub contract float %605, %607
  %609 = call contract float @expf(float noundef %608) #7, !tbaa !42
  %610 = fmul contract float %604, %609
  %611 = getelementptr float, ptr %557, i32 %602
  %612 = load float, ptr %611, align 4, !tbaa !24
  %613 = load float, ptr %558, align 4, !tbaa !24
  %614 = load float, ptr %559, align 4, !tbaa !24
  %615 = call contract float @llvm.maxnum.f32(float %613, float %614)
  %616 = fsub contract float %613, %615
  %617 = call contract float @expf(float noundef %616) #7, !tbaa !42
  %618 = fmul contract float %612, %617
  %619 = getelementptr float, ptr %561, i32 %602
  %620 = load float, ptr %619, align 4, !tbaa !24
  %621 = call contract float @expf(float noundef %608) #7, !tbaa !42
  %622 = fmul contract float %620, %621
  %623 = getelementptr float, ptr %563, i32 %602
  %624 = load float, ptr %623, align 4, !tbaa !24
  %625 = call contract float @expf(float noundef %616) #7, !tbaa !42
  %626 = fmul contract float %624, %625
  %627 = getelementptr float, ptr %565, i32 %602
  %628 = load float, ptr %627, align 4, !tbaa !24
  %629 = call contract float @expf(float noundef %608) #7, !tbaa !42
  %630 = fmul contract float %628, %629
  %631 = getelementptr float, ptr %567, i32 %602
  %632 = load float, ptr %631, align 4, !tbaa !24
  %633 = call contract float @expf(float noundef %616) #7, !tbaa !42
  %634 = fmul contract float %632, %633
  %635 = getelementptr float, ptr %569, i32 %602
  %636 = load float, ptr %635, align 4, !tbaa !24
  %637 = call contract float @expf(float noundef %608) #7, !tbaa !42
  %638 = fmul contract float %636, %637
  %639 = getelementptr float, ptr %571, i32 %602
  %640 = load float, ptr %639, align 4, !tbaa !24
  %641 = call contract float @expf(float noundef %616) #7, !tbaa !42
  %642 = fmul contract float %640, %641
  br i1 %119, label %643, label %645

643:                                              ; preds = %600
  %644 = getelementptr inbounds nuw half, ptr %128, i32 %601
  br label %670

645:                                              ; preds = %670, %600
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %17) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %17, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %17) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %54) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %54, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %54) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %646 = load float, ptr %540, align 4, !tbaa !24
  %647 = load float, ptr %542, align 4, !tbaa !24
  %648 = load float, ptr %545, align 4, !tbaa !24
  %649 = load float, ptr %547, align 4, !tbaa !24
  %650 = call contract { float, float, float, float, float, float, float, float } asm sideeffect ".insn r $8, 1, 2, x$9, x$10, x$11", "={f0},={f1},={f2},={f3},={f4},={f5},={f6},={f7},i,i,i,i,{f24},{f25},{f26},{f27},{x11},{f0},{f1},{f2},{f3},{f4},{f5},{f6},{f7}"(i32 11, i32 0, i32 2, i32 0, float %646, float %647, float %648, float %649, i32 %572, float %610, float %618, float %622, float %626, float %630, float %634, float %638, float %642) #7, !srcloc !37
  %651 = extractvalue { float, float, float, float, float, float, float, float } %650, 0
  %652 = extractvalue { float, float, float, float, float, float, float, float } %650, 1
  %653 = extractvalue { float, float, float, float, float, float, float, float } %650, 2
  %654 = extractvalue { float, float, float, float, float, float, float, float } %650, 3
  %655 = extractvalue { float, float, float, float, float, float, float, float } %650, 4
  %656 = extractvalue { float, float, float, float, float, float, float, float } %650, 5
  %657 = extractvalue { float, float, float, float, float, float, float, float } %650, 6
  %658 = extractvalue { float, float, float, float, float, float, float, float } %650, 7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %18) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %18, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %18) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %55) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %55, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %55) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %659 = or disjoint i32 %601, %139
  %660 = getelementptr float, ptr %550, i32 %659
  store float %651, ptr %660, align 4, !tbaa !24
  %661 = getelementptr inbounds nuw i8, ptr %660, i32 256
  store float %652, ptr %661, align 4, !tbaa !24
  %662 = getelementptr inbounds nuw i8, ptr %660, i32 8
  store float %653, ptr %662, align 4, !tbaa !24
  %663 = getelementptr inbounds nuw i8, ptr %660, i32 264
  store float %654, ptr %663, align 4, !tbaa !24
  %664 = getelementptr inbounds nuw i8, ptr %660, i32 16
  store float %655, ptr %664, align 4, !tbaa !24
  %665 = getelementptr inbounds nuw i8, ptr %660, i32 272
  store float %656, ptr %665, align 4, !tbaa !24
  %666 = getelementptr inbounds nuw i8, ptr %660, i32 24
  store float %657, ptr %666, align 4, !tbaa !24
  %667 = getelementptr inbounds nuw i8, ptr %660, i32 280
  store float %658, ptr %667, align 4, !tbaa !24
  %668 = add nuw nsw i32 %601, 8
  %669 = icmp samesign ult i32 %601, 24
  br i1 %669, label %600, label %599, !llvm.loop !46

670:                                              ; preds = %643, %670
  %671 = phi i32 [ %688, %670 ], [ %66, %643 ]
  %672 = lshr i32 %671, 3
  %673 = shl nuw nsw i32 %672, 5
  %674 = and i32 %671, 7
  %675 = or disjoint i32 %673, %674
  %676 = getelementptr inbounds nuw half, ptr %644, i32 %675
  %677 = load i16, ptr %676, align 2, !tbaa !38
  %678 = and i32 %672, 4
  %679 = and i32 %672, 3
  %680 = lshr i32 %674, 1
  %681 = or disjoint i32 %678, %680
  %682 = shl nuw nsw i32 %681, 3
  %683 = shl nuw nsw i32 %671, 2
  %684 = and i32 %683, 4
  %685 = or disjoint i32 %682, %684
  %686 = or disjoint i32 %685, %679
  %687 = getelementptr inbounds nuw i16, ptr %134, i32 %686
  store i16 %677, ptr %687, align 2, !tbaa !38
  %688 = add i32 %671, %68
  %689 = icmp ult i32 %688, 64
  br i1 %689, label %670, label %645, !llvm.loop !47

690:                                              ; preds = %691, %599
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %20, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %57) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %57, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %57) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br i1 %95, label %699, label %709

691:                                              ; preds = %599, %691
  %692 = phi i32 [ %696, %691 ], [ %66, %599 ]
  %693 = getelementptr inbounds nuw float, ptr %133, i32 %692
  %694 = load float, ptr %693, align 4, !tbaa !24
  %695 = getelementptr inbounds nuw float, ptr %140, i32 %692
  store float %694, ptr %695, align 4, !tbaa !24
  %696 = add i32 %692, %68
  %697 = icmp ult i32 %696, 512
  br i1 %697, label %691, label %690, !llvm.loop !48

698:                                              ; preds = %699
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %58) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %58, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %58) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br label %711

699:                                              ; preds = %690, %699
  %700 = phi i32 [ %707, %699 ], [ %66, %690 ]
  %701 = getelementptr inbounds nuw float, ptr %94, i32 %700
  %702 = load float, ptr %701, align 4, !tbaa !24
  %703 = getelementptr inbounds nuw float, ptr %126, i32 %700
  %704 = load float, ptr %703, align 4, !tbaa !24
  %705 = call contract float @llvm.maxnum.f32(float %702, float %704)
  %706 = getelementptr inbounds nuw float, ptr %141, i32 %700
  store float %705, ptr %706, align 4, !tbaa !24
  %707 = add i32 %700, %68
  %708 = icmp ult i32 %707, 16
  br i1 %708, label %699, label %698, !llvm.loop !49

709:                                              ; preds = %690
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %21, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %58) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %58, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %58) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br label %710

710:                                              ; preds = %711, %709
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %22) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %22, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %22) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %59) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %59, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %59) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br i1 %92, label %730, label %729

711:                                              ; preds = %698, %711
  %712 = phi i32 [ %727, %711 ], [ %66, %698 ]
  %713 = getelementptr inbounds nuw float, ptr %94, i32 %712
  %714 = load float, ptr %713, align 4, !tbaa !24
  %715 = getelementptr inbounds nuw float, ptr %126, i32 %712
  %716 = load float, ptr %715, align 4, !tbaa !24
  %717 = call contract float @llvm.maxnum.f32(float %714, float %716)
  %718 = fsub contract float %714, %717
  %719 = call contract float @expf(float noundef %718) #7, !tbaa !42
  %720 = getelementptr inbounds nuw float, ptr %102, i32 %712
  %721 = load float, ptr %720, align 4, !tbaa !24
  %722 = fmul contract float %719, %721
  %723 = getelementptr inbounds nuw float, ptr %127, i32 %712
  %724 = load float, ptr %723, align 4, !tbaa !24
  %725 = fadd contract float %722, %724
  %726 = getelementptr inbounds nuw float, ptr %142, i32 %712
  store float %725, ptr %726, align 4, !tbaa !24
  %727 = add i32 %712, %68
  %728 = icmp ult i32 %727, 16
  br i1 %728, label %711, label %710, !llvm.loop !50

729:                                              ; preds = %730, %710
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %23) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %23, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %23) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %60) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %60, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %60) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br i1 %95, label %738, label %745

730:                                              ; preds = %710, %730
  %731 = phi i32 [ %735, %730 ], [ %66, %710 ]
  %732 = getelementptr inbounds nuw float, ptr %140, i32 %731
  %733 = load float, ptr %732, align 4, !tbaa !24
  %734 = getelementptr inbounds nuw float, ptr %91, i32 %731
  store float %733, ptr %734, align 4, !tbaa !24
  %735 = add i32 %731, %68
  %736 = icmp ult i32 %735, 512
  br i1 %736, label %730, label %729, !llvm.loop !51

737:                                              ; preds = %738
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %61) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %61, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %61) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br label %748

738:                                              ; preds = %729, %738
  %739 = phi i32 [ %743, %738 ], [ %66, %729 ]
  %740 = getelementptr inbounds nuw float, ptr %141, i32 %739
  %741 = load float, ptr %740, align 4, !tbaa !24
  %742 = getelementptr inbounds nuw float, ptr %94, i32 %739
  store float %741, ptr %742, align 4, !tbaa !24
  %743 = add i32 %739, %68
  %744 = icmp ult i32 %743, 16
  br i1 %744, label %738, label %737, !llvm.loop !52

745:                                              ; preds = %729
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %24) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %24, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %24) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %61) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %61, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %61) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  br label %746

746:                                              ; preds = %748, %745
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %25) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %25, ptr nonnull @.str, ptr nonnull @.str.2, i32 122, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %25) #7
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %62) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %62, ptr nonnull @.str, ptr nonnull @.str.2, i32 143, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %62) #7
  call void asm sideeffect ".insn r $0, 4, 0, x0, $1, $2", "i,r,r,~{memory}"(i32 11, i32 %74, i32 %72) #7, !srcloc !23
  %747 = add nuw nsw i32 %166, 8
  br label %165, !llvm.loop !53

748:                                              ; preds = %737, %748
  %749 = phi i32 [ %753, %748 ], [ %66, %737 ]
  %750 = getelementptr inbounds nuw float, ptr %142, i32 %749
  %751 = load float, ptr %750, align 4, !tbaa !24
  %752 = getelementptr inbounds nuw float, ptr %102, i32 %749
  store float %751, ptr %752, align 4, !tbaa !24
  %753 = add i32 %749, %68
  %754 = icmp ult i32 %753, 16
  br i1 %754, label %748, label %746, !llvm.loop !54

755:                                              ; preds = %781, %171
  ret void

756:                                              ; preds = %172, %781
  %757 = phi i32 [ %66, %172 ], [ %782, %781 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %38) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %38, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %38) #7
  %758 = lshr i32 %757, 5
  %759 = or disjoint i32 %758, %111
  %760 = icmp slt i32 %759, 9
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %5, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5) #7
  %761 = and i32 %757, 31
  %762 = or disjoint i32 %175, %761
  %763 = icmp slt i32 %762, 16
  %764 = and i1 %760, %763
  br i1 %764, label %765, label %781

765:                                              ; preds = %756
  %766 = getelementptr inbounds nuw float, ptr %91, i32 %757
  %767 = load float, ptr %766, align 4, !tbaa !24
  %768 = getelementptr inbounds nuw float, ptr %102, i32 %758
  %769 = load float, ptr %768, align 4, !tbaa !24
  %770 = fdiv contract float %767, %769
  %771 = load i64, ptr %176, align 8, !tbaa !55
  %772 = trunc i64 %771 to i32
  %773 = inttoptr i32 %772 to ptr
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %29) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %29, ptr nonnull @.str, ptr nonnull @.str.2, i32 57, ptr null)
  %774 = call i32 asm "csrr $0, $1", "=r,i"(i32 3287) #6, !srcloc !20
  %775 = call noundef i32 @llvm.riscv.vx.uniform.i32.i32(i32 %774)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %29) #7
  %776 = mul i32 %775, 9
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %39) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %39, ptr nonnull @.str, ptr nonnull @.str.2, i32 50, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %39) #7
  %777 = add i32 %776, %759
  %778 = shl i32 %777, 6
  %779 = getelementptr inbounds i8, ptr %773, i32 %778
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6) #7
  call void @llvm.var.annotation.p0.p0(ptr nonnull %6, ptr nonnull @.str, ptr nonnull @.str.2, i32 64, ptr null)
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6) #7
  %780 = getelementptr inbounds float, ptr %779, i32 %762
  store float %770, ptr %780, align 4, !tbaa !24
  br label %781

781:                                              ; preds = %756, %765
  %782 = add i32 %757, %68
  %783 = icmp ult i32 %782, 512
  br i1 %783, label %756, label %755, !llvm.loop !56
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
!12 = !{i64 2147663693}
!13 = !{i64 2147664847}
!14 = !{i64 2149229480}
!15 = !{i64 2147666710}
!16 = !{i64 2147666089}
!17 = !{i64 2147666503}
!18 = !{i64 67915}
!19 = !{i64 2147664226}
!20 = !{i64 2147664433}
!21 = !{i64 2147663215}
!22 = !{i64 2149216138, i64 2149216170}
!23 = !{i64 52243}
!24 = !{!25, !25, i64 0}
!25 = !{!"float", !10, i64 0}
!26 = distinct !{!26, !27}
!27 = !{!"llvm.loop.mustprogress"}
!28 = distinct !{!28, !27}
!29 = distinct !{!29, !27}
!30 = !{i64 2147664640}
!31 = !{!32, !33, i64 8}
!32 = !{!"_ZTS10KernelArgs", !33, i64 0, !33, i64 8, !33, i64 16, !33, i64 24}
!33 = !{!"long long", !10, i64 0}
!34 = !{!35, !35, i64 0}
!35 = !{!"_Float16", !10, i64 0}
!36 = distinct !{!36, !27}
!37 = !{i64 1276001}
!38 = !{!39, !39, i64 0}
!39 = !{!"short", !10, i64 0}
!40 = distinct !{!40, !27}
!41 = distinct !{!41, !27}
!42 = !{!43, !43, i64 0}
!43 = !{!"int", !10, i64 0}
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
!54 = distinct !{!54, !27}
!55 = !{!32, !33, i64 24}
!56 = distinct !{!56, !27}
