; RUN: llc -mtriple=hexagon < %s | FileCheck %s

; HVX float vectors lower llvm.maximum and llvm.minimum to one vmax or vmin.

; CHECK-LABEL: max_f16:
; CHECK-NOT: vcmp
; CHECK: v0.hf = vmax(v0.hf,v1.hf)
; CHECK-NOT: vmux
define <64 x half> @max_f16(<64 x half> %a, <64 x half> %b) #0 {
  %r = call <64 x half> @llvm.maximum.v64f16(<64 x half> %a, <64 x half> %b)
  ret <64 x half> %r
}

; CHECK-LABEL: min_f16:
; CHECK-NOT: vcmp
; CHECK: v0.hf = vmin(v0.hf,v1.hf)
; CHECK-NOT: vmux
define <64 x half> @min_f16(<64 x half> %a, <64 x half> %b) #0 {
  %r = call <64 x half> @llvm.minimum.v64f16(<64 x half> %a, <64 x half> %b)
  ret <64 x half> %r
}

; CHECK-LABEL: max_f32:
; CHECK-NOT: vcmp
; CHECK: v0.sf = vmax(v0.sf,v1.sf)
; CHECK-NOT: vmux
define <32 x float> @max_f32(<32 x float> %a, <32 x float> %b) #0 {
  %r = call <32 x float> @llvm.maximum.v32f32(<32 x float> %a, <32 x float> %b)
  ret <32 x float> %r
}

; CHECK-LABEL: min_f32:
; CHECK-NOT: vcmp
; CHECK: v0.sf = vmin(v0.sf,v1.sf)
; CHECK-NOT: vmux
define <32 x float> @min_f32(<32 x float> %a, <32 x float> %b) #0 {
  %r = call <32 x float> @llvm.minimum.v32f32(<32 x float> %a, <32 x float> %b)
  ret <32 x float> %r
}

; CHECK-LABEL: max_pair_f16:
; CHECK-COUNT-2: vmax(
define <128 x half> @max_pair_f16(<128 x half> %a, <128 x half> %b) #0 {
  %r = call <128 x half> @llvm.maximum.v128f16(<128 x half> %a, <128 x half> %b)
  ret <128 x half> %r
}

; CHECK-LABEL: max_ieee_f16:
; CHECK: v0.hf = vmax(v0.hf,v1.hf)
define <64 x half> @max_ieee_f16(<64 x half> %a, <64 x half> %b) #1 {
  %r = call <64 x half> @llvm.maximum.v64f16(<64 x half> %a, <64 x half> %b)
  ret <64 x half> %r
}

declare <64 x half> @llvm.maximum.v64f16(<64 x half>, <64 x half>)
declare <64 x half> @llvm.minimum.v64f16(<64 x half>, <64 x half>)
declare <32 x float> @llvm.maximum.v32f32(<32 x float>, <32 x float>)
declare <32 x float> @llvm.minimum.v32f32(<32 x float>, <32 x float>)
declare <128 x half> @llvm.maximum.v128f16(<128 x half>, <128 x half>)

attributes #0 = { "target-cpu"="hexagonv79" "target-features"="+hvxv79,+hvx-length128b,+hvx-qfloat" }
attributes #1 = { "target-cpu"="hexagonv79" "target-features"="+hvxv79,+hvx-length128b,+hvx-ieee-fp" }
