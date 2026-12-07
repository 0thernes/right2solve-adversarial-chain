; SPDX-License-Identifier: Apache-2.0
; Copyright (c) 2026 Alexander Stephen Donahue
;
; Hand-written x86-64 NASM Assembly kernels (Microsoft x64 ABI: rcx, rdx, r8, r9)
; for `right2solve-adversarial-chain` ISO C11 + x86-64 ASM differential oracle.

default rel
section .text

global asm_fnv1a64_mix
global asm_s4_is_derangement
global asm_alltop_hessian_det_mod5
global asm_qbw_q2_excess

; uint64_t asm_fnv1a64_mix(uint64_t hash /*rcx*/, uint64_t val /*rdx*/)
; Mixes all 8 little-endian bytes of `val` into FNV-1a64 `hash`.
asm_fnv1a64_mix:
    mov rax, rcx
    mov r8, 0x00000100000001b3
    mov r9d, 8
.mix_loop:
    movzx r10d, dl
    xor rax, r10
    imul rax, r8
    shr rdx, 8
    dec r9d
    jnz .mix_loop
    ret

; uint64_t asm_s4_is_derangement(uint32_t u_packed /*ecx*/, uint32_t v_packed /*edx*/)
; Each permutation of {0..3} is packed into 4 bytes (byte k = p(k)).
; Returns 1 iff all 4 bytes differ, 0 otherwise.
asm_s4_is_derangement:
    xor ecx, edx
    mov eax, 1
    test cl, cl
    jz .not_der
    shr ecx, 8
    test cl, cl
    jz .not_der
    shr ecx, 8
    test cl, cl
    jz .not_der
    shr ecx, 8
    test cl, cl
    jz .not_der
    ret
.not_der:
    xor eax, eax
    ret

; uint64_t asm_alltop_hessian_det_mod5(uint64_t u1 /*rcx*/, uint64_t u2 /*rdx*/)
; Computes exact mod-5 Hessian determinant `2*(u1^2 + 3*u2^2) % 5` for Link 4.
asm_alltop_hessian_det_mod5:
    mov rax, rcx
    imul rax, rcx        ; u1^2
    mov r8, rdx
    imul r8, rdx         ; u2^2
    imul r8, 3           ; 3*u2^2
    add rax, r8
    shl rax, 1           ; 2*(u1^2 + 3*u2^2)
    xor rdx, rdx
    mov r9, 5
    div r9               ; remainder in rdx
    mov rax, rdx
    ret

; int64_t asm_qbw_q2_excess(int64_t p /*rcx*/, int64_t r /*rdx*/)
; Exact 64-bit signed evaluation of `4*p^2*r^4*(r-p)^2*(p^2+2*r^2)*(5*p^2+2*p*r+5*r^2)`
; for bounded (p, r) such as q = 2 (p = 2, r = 1 -> 2784).
asm_qbw_q2_excess:
    mov r8, rcx
    imul r8, rcx         ; r8 = p^2
    mov r9, rdx
    imul r9, rdx         ; r9 = r^2
    ; D1 = p^2 + 2*r^2
    mov r10, r9
    shl r10, 1
    add r10, r8          ; r10 = p^2 + 2*r^2
    ; D2 = 5*p^2 + 2*p*r + 5*r^2
    mov r11, r8
    add r11, r9
    imul r11, 5
    mov rax, rcx
    imul rax, rdx
    shl rax, 1
    add r11, rax         ; r11 = 5*p^2 + 2*p*r + 5*r^2
    imul r10, r11        ; r10 = D(p, r)
    ; (r - p)^2
    mov rax, rdx
    sub rax, rcx
    imul rax, rax        ; rax = (r - p)^2
    ; 4 * p^2 * r^4 * (r - p)^2 * D
    shl rax, 2           ; 4*(r-p)^2
    imul rax, r8         ; * p^2
    imul rax, r9         ; * r^2
    imul rax, r9         ; * r^2  (= r^4)
    imul rax, r10        ; * D(p, r)
    ret
