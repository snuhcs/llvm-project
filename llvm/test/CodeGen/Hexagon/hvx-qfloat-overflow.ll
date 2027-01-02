; RUN: llc -mtriple=hexagon -mcpu=hexagonv73 -mattr=+hvxv73,+hvx-length128b,+hvx-qfloat < %s | FileCheck %s --check-prefixes=CHECK,FIX
; RUN: llc -mtriple=hexagon -mcpu=hexagonv75 -mattr=+hvxv75,+hvx-length128b,+hvx-qfloat < %s | FileCheck %s --check-prefixes=CHECK,FIX
; RUN: llc -mtriple=hexagon -mcpu=hexagonv79 -mattr=+hvxv79,+hvx-length128b,+hvx-qfloat < %s | FileCheck %s --check-prefixes=CHECK,V79

; Before v79 an overflowing qfloat result converts to a NaN encoding. It is
; replaced with the infinity of the same sign. v79 needs no correction.

; CHECK-LABEL: fadd_half64:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <64 x half> @fadd_half64(<64 x half> %a, <64 x half> %b) {
  %r = fadd <64 x half> %a, %b
  ret <64 x half> %r
}

; CHECK-LABEL: fsub_half64:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <64 x half> @fsub_half64(<64 x half> %a, <64 x half> %b) {
  %r = fsub <64 x half> %a, %b
  ret <64 x half> %r
}

; CHECK-LABEL: fmul_half64:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <64 x half> @fmul_half64(<64 x half> %a, <64 x half> %b) {
  %r = fmul <64 x half> %a, %b
  ret <64 x half> %r
}

; CHECK-LABEL: fadd_half128:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <128 x half> @fadd_half128(<128 x half> %a, <128 x half> %b) {
  %r = fadd <128 x half> %a, %b
  ret <128 x half> %r
}

; CHECK-LABEL: fsub_half128:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <128 x half> @fsub_half128(<128 x half> %a, <128 x half> %b) {
  %r = fsub <128 x half> %a, %b
  ret <128 x half> %r
}

; CHECK-LABEL: fmul_half128:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <128 x half> @fmul_half128(<128 x half> %a, <128 x half> %b) {
  %r = fmul <128 x half> %a, %b
  ret <128 x half> %r
}

; CHECK-LABEL: fadd_half32:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <32 x half> @fadd_half32(<32 x half> %a, <32 x half> %b) {
  %r = fadd <32 x half> %a, %b
  ret <32 x half> %r
}

; CHECK-LABEL: fsub_half32:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <32 x half> @fsub_half32(<32 x half> %a, <32 x half> %b) {
  %r = fsub <32 x half> %a, %b
  ret <32 x half> %r
}

; CHECK-LABEL: fmul_half32:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <32 x half> @fmul_half32(<32 x half> %a, <32 x half> %b) {
  %r = fmul <32 x half> %a, %b
  ret <32 x half> %r
}

; CHECK-LABEL: fadd_float32:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <32 x float> @fadd_float32(<32 x float> %a, <32 x float> %b) {
  %r = fadd <32 x float> %a, %b
  ret <32 x float> %r
}

; CHECK-LABEL: fsub_float32:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <32 x float> @fsub_float32(<32 x float> %a, <32 x float> %b) {
  %r = fsub <32 x float> %a, %b
  ret <32 x float> %r
}

; CHECK-LABEL: fmul_float32:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <32 x float> @fmul_float32(<32 x float> %a, <32 x float> %b) {
  %r = fmul <32 x float> %a, %b
  ret <32 x float> %r
}

; CHECK-LABEL: fadd_float64:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <64 x float> @fadd_float64(<64 x float> %a, <64 x float> %b) {
  %r = fadd <64 x float> %a, %b
  ret <64 x float> %r
}

; CHECK-LABEL: fsub_float64:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <64 x float> @fsub_float64(<64 x float> %a, <64 x float> %b) {
  %r = fsub <64 x float> %a, %b
  ret <64 x float> %r
}

; CHECK-LABEL: fmul_float64:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <64 x float> @fmul_float64(<64 x float> %a, <64 x float> %b) {
  %r = fmul <64 x float> %a, %b
  ret <64 x float> %r
}

; CHECK-LABEL: fadd_float16:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <16 x float> @fadd_float16(<16 x float> %a, <16 x float> %b) {
  %r = fadd <16 x float> %a, %b
  ret <16 x float> %r
}

; CHECK-LABEL: fsub_float16:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <16 x float> @fsub_float16(<16 x float> %a, <16 x float> %b) {
  %r = fsub <16 x float> %a, %b
  ret <16 x float> %r
}

; CHECK-LABEL: fmul_float16:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <16 x float> @fmul_float16(<16 x float> %a, <16 x float> %b) {
  %r = fmul <16 x float> %a, %b
  ret <16 x float> %r
}

; CHECK-LABEL: fptrunc64:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <64 x half> @fptrunc64(<64 x float> %a) {
  %r = fptrunc <64 x float> %a to <64 x half>
  ret <64 x half> %r
}

; CHECK-LABEL: fptrunc128:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <128 x half> @fptrunc128(<128 x float> %a) {
  %r = fptrunc <128 x float> %a to <128 x half>
  ret <128 x half> %r
}

; CHECK-LABEL: fptrunc32:
; FIX: vcmp.gt
; FIX: vmux
; V79-NOT: vmux
; CHECK: jumpr r31
define <32 x half> @fptrunc32(<32 x float> %a) {
  %r = fptrunc <32 x float> %a to <32 x half>
  ret <32 x half> %r
}

; CHECK-LABEL: fadd_ninf:
; CHECK-NOT: vmux
; CHECK: jumpr r31
define <64 x half> @fadd_ninf(<64 x half> %a, <64 x half> %b) {
  %r = fadd ninf <64 x half> %a, %b
  ret <64 x half> %r
}
