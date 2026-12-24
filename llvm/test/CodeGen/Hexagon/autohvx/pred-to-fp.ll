; RUN: llc -mtriple=hexagon < %s | FileCheck %s

; Converting a vector predicate to floating point is a mux of two splats:
; 1.0 (unsigned) or -1.0 (signed) where it is true, 0.0 elsewhere.

; CHECK-LABEL: u32f32:
; CHECK-DAG: [[ONE:r[0-9]+]] = ##1065353216
; CHECK-DAG: [[Q:q[0-3]]] = vcmp.gt(v0.w,{{v[0-9]+}}.w)
; CHECK-DAG: [[V:v[0-9]+]] = vsplat([[ONE]])
; CHECK: v0 = vmux([[Q]],[[V]],{{v[0-9]+}})
define <32 x float> @u32f32(<32 x i32> %a) #0 {
  %c = icmp sgt <32 x i32> %a, zeroinitializer
  %r = uitofp <32 x i1> %c to <32 x float>
  ret <32 x float> %r
}

; CHECK-LABEL: s32f32:
; CHECK: r{{[0-9]+}} = ##-1082130432
; CHECK: vmux
define <32 x float> @s32f32(<32 x i32> %a) #0 {
  %c = icmp sgt <32 x i32> %a, zeroinitializer
  %r = sitofp <32 x i1> %c to <32 x float>
  ret <32 x float> %r
}

; CHECK-LABEL: u64f16:
; CHECK: r{{[0-9]+}} = #15360
; CHECK: vmux
define <64 x half> @u64f16(<64 x i16> %a) #0 {
  %c = icmp sgt <64 x i16> %a, zeroinitializer
  %r = uitofp <64 x i1> %c to <64 x half>
  ret <64 x half> %r
}

; A pair of vectors, from one predicate and from two.
; CHECK-LABEL: u64f32:
; CHECK: vmux
; CHECK: vmux
define <64 x float> @u64f32(<64 x i16> %a) #0 {
  %c = icmp sgt <64 x i16> %a, zeroinitializer
  %r = uitofp <64 x i1> %c to <64 x float>
  ret <64 x float> %r
}

; CHECK-LABEL: u128f16:
; CHECK: vmux
; CHECK: vmux
define <128 x half> @u128f16(<128 x i16> %a) #0 {
  %c = icmp sgt <128 x i16> %a, zeroinitializer
  %r = uitofp <128 x i1> %c to <128 x half>
  ret <128 x half> %r
}

attributes #0 = { "target-cpu"="hexagonv79" "target-features"="+hvxv79,+hvx-length128b,+hvx-qfloat" }
