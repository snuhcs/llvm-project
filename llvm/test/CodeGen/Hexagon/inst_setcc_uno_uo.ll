; RUN: llc --mtriple=hexagon -mattr=+hvxv79,+hvx-length128b %s -o - | FileCheck %s

define dso_local void @store_isnan_f32(ptr %a, ptr %b, ptr %isnan_cmp) local_unnamed_addr {
entry:
  %arrayidx_a = getelementptr inbounds nuw float, ptr %a, i32 0
  %arrayidx_b = getelementptr inbounds nuw float, ptr %b, i32 0
  %0 = load <32 x float>, ptr %arrayidx_a, align 4
  %1 = load <32 x float>, ptr %arrayidx_b, align 4
  %.vectorized = fcmp uno <32 x float> %0, %1
  %.LS.instance = zext <32 x i1> %.vectorized to <32 x i32>
  %arrayidx1 = getelementptr inbounds nuw i32, ptr %isnan_cmp, i32 0
  store <32 x i32> %.LS.instance, ptr %arrayidx1, align 4
  ret void
}

; CHECK-LABEL: store_isnan_f32
; CHECK: vand(
; CHECK: vcmp.gt({{.*}}.w,{{.*}}.w)
; CHECK-NOT: vcmp.eq({{.*}}.w,{{.*}}.w)

define dso_local void @store_isnan_f16(ptr %a, ptr %b, ptr %isnan_cmp) local_unnamed_addr {
entry:
  %arrayidx_a = getelementptr inbounds nuw half, ptr %a, i32 0
  %arrayidx_b = getelementptr inbounds nuw half, ptr %b, i32 0
  %0 = load <64 x half>, ptr %arrayidx_a, align 2
  %1 = load <64 x half>, ptr %arrayidx_b, align 2
  %.vectorized = fcmp uno <64 x half> %0, %1
  %conv.LS.instance = zext <64 x i1> %.vectorized to <64 x i16>
  %arrayidx1 = getelementptr inbounds nuw i16, ptr %isnan_cmp, i32 0
  store <64 x i16> %conv.LS.instance, ptr %arrayidx1, align 2
  ret void
}
; CHECK-LABEL: store_isnan_f16
; CHECK: vand(
; CHECK: vcmp.gt({{.*}}.h,{{.*}}.h)
; CHECK-NOT: vcmp.eq({{.*}}.h,{{.*}}.h)

define dso_local void @store_isordered_f32(ptr %a, ptr %b, ptr %isordered_cmp) local_unnamed_addr {
entry:
  %arrayidx_a = getelementptr inbounds nuw float, ptr %a, i32 0
  %arrayidx_b = getelementptr inbounds nuw float, ptr %b, i32 0
  %0 = load <32 x float>, ptr %arrayidx_a, align 4
  %1 = load <32 x float>, ptr %arrayidx_b, align 4
  %.vectorized = fcmp ord <32 x float> %0, %1
  %.LS.instance = zext <32 x i1> %.vectorized to <32 x i32>
  %arrayidx1 = getelementptr inbounds nuw i32, ptr %isordered_cmp, i32 0
  store <32 x i32> %.LS.instance, ptr %arrayidx1, align 4
  ret void
}
; CHECK-LABEL: store_isordered_f32
; CHECK: vand(
; CHECK: vcmp.gt({{.*}}.w,{{.*}}.w)
; CHECK-NOT: vcmp.eq({{.*}}.w,{{.*}}.w)

define dso_local void @store_isordered_f16(ptr %a, ptr %b, ptr %isordered_cmp) local_unnamed_addr {
entry:
  %arrayidx_a = getelementptr inbounds nuw half, ptr %a, i32 0
  %arrayidx_b = getelementptr inbounds nuw half, ptr %b, i32 0
  %0 = load <64 x half>, ptr %arrayidx_a, align 2
  %1 = load <64 x half>, ptr %arrayidx_b, align 2
  %.vectorized = fcmp ord <64 x half> %0, %1
  %conv.LS.instance = zext <64 x i1> %.vectorized to <64 x i16>
  %arrayidx1 = getelementptr inbounds nuw i16, ptr %isordered_cmp, i32 0
  store <64 x i16> %conv.LS.instance, ptr %arrayidx1, align 2
  ret void
}
; CHECK-LABEL: store_isordered_f16
; CHECK: vand(
; CHECK: vcmp.gt({{.*}}.h,{{.*}}.h)
; CHECK-NOT: vcmp.eq({{.*}}.h,{{.*}}.h)
