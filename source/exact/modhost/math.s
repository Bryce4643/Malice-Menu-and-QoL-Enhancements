// The exact code of modhost/math.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_260
	.section .text.import_thunk_math_260,"ax",@progbits
	.globl import_thunk_math_260
	.type import_thunk_math_260,@function
import_thunk_math_260:
	movabs r11, GAME_A7EB260
	jmp qword ptr [r11]
	.size import_thunk_math_260, . - import_thunk_math_260
.endif

// Unsure: import thunk of a second math library routine.
.ifndef FROM_C_import_thunk_math_1d8
	.section .text.import_thunk_math_1d8,"ax",@progbits
	.globl import_thunk_math_1d8
	.type import_thunk_math_1d8,@function
import_thunk_math_1d8:
	movabs r11, GAME_A7EB1D8
	jmp qword ptr [r11]
	.size import_thunk_math_1d8, . - import_thunk_math_1d8
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_288
	.section .text.import_thunk_math_288,"ax",@progbits
	.globl import_thunk_math_288
	.type import_thunk_math_288,@function
import_thunk_math_288:
	movabs r11, GAME_A7EB288
	jmp qword ptr [r11]
	.size import_thunk_math_288, . - import_thunk_math_288
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_1a0
	.section .text.import_thunk_math_1a0,"ax",@progbits
	.globl import_thunk_math_1a0
	.type import_thunk_math_1a0,@function
import_thunk_math_1a0:
	movabs r11, GAME_A7EB1A0
	jmp qword ptr [r11]
	.size import_thunk_math_1a0, . - import_thunk_math_1a0
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_190
	.section .text.import_thunk_math_190,"ax",@progbits
	.globl import_thunk_math_190
	.type import_thunk_math_190,@function
import_thunk_math_190:
	movabs r11, GAME_A7EB190
	jmp qword ptr [r11]
	.size import_thunk_math_190, . - import_thunk_math_190
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_1b0
	.section .text.import_thunk_math_1b0,"ax",@progbits
	.globl import_thunk_math_1b0
	.type import_thunk_math_1b0,@function
import_thunk_math_1b0:
	movabs r11, GAME_A7EB1B0
	jmp qword ptr [r11]
	.size import_thunk_math_1b0, . - import_thunk_math_1b0
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_1c0
	.section .text.import_thunk_math_1c0,"ax",@progbits
	.globl import_thunk_math_1c0
	.type import_thunk_math_1c0,@function
import_thunk_math_1c0:
	movabs r11, GAME_A7EB1C0
	jmp qword ptr [r11]
	.size import_thunk_math_1c0, . - import_thunk_math_1c0
.endif

// Unsure: import thunk of a float math routine.
.ifndef FROM_C_import_thunk_math_268
	.section .text.import_thunk_math_268,"ax",@progbits
	.globl import_thunk_math_268
	.type import_thunk_math_268,@function
import_thunk_math_268:
	movabs r11, GAME_A7EB268
	jmp qword ptr [r11]
	.size import_thunk_math_268, . - import_thunk_math_268
.endif

// Unsure: import thunk of a float math routine.
.ifndef FROM_C_import_thunk_math_1e0
	.section .text.import_thunk_math_1e0,"ax",@progbits
	.globl import_thunk_math_1e0
	.type import_thunk_math_1e0,@function
import_thunk_math_1e0:
	movabs r11, GAME_A7EB1E0
	jmp qword ptr [r11]
	.size import_thunk_math_1e0, . - import_thunk_math_1e0
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_290
	.section .text.import_thunk_math_290,"ax",@progbits
	.globl import_thunk_math_290
	.type import_thunk_math_290,@function
import_thunk_math_290:
	movabs r11, GAME_A7EB290
	jmp qword ptr [r11]
	.size import_thunk_math_290, . - import_thunk_math_290
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_1a8
	.section .text.import_thunk_math_1a8,"ax",@progbits
	.globl import_thunk_math_1a8
	.type import_thunk_math_1a8,@function
import_thunk_math_1a8:
	movabs r11, GAME_A7EB1A8
	jmp qword ptr [r11]
	.size import_thunk_math_1a8, . - import_thunk_math_1a8
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_198
	.section .text.import_thunk_math_198,"ax",@progbits
	.globl import_thunk_math_198
	.type import_thunk_math_198,@function
import_thunk_math_198:
	movabs r11, GAME_A7EB198
	jmp qword ptr [r11]
	.size import_thunk_math_198, . - import_thunk_math_198
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_1b8
	.section .text.import_thunk_math_1b8,"ax",@progbits
	.globl import_thunk_math_1b8
	.type import_thunk_math_1b8,@function
import_thunk_math_1b8:
	movabs r11, GAME_A7EB1B8
	jmp qword ptr [r11]
	.size import_thunk_math_1b8, . - import_thunk_math_1b8
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_1c8
	.section .text.import_thunk_math_1c8,"ax",@progbits
	.globl import_thunk_math_1c8
	.type import_thunk_math_1c8,@function
import_thunk_math_1c8:
	movabs r11, GAME_A7EB1C8
	jmp qword ptr [r11]
	.size import_thunk_math_1c8, . - import_thunk_math_1c8
.endif

// Unsure: import thunk of a double math routine.
.ifndef FROM_C_import_thunk_math_250
	.section .text.import_thunk_math_250,"ax",@progbits
	.globl import_thunk_math_250
	.type import_thunk_math_250,@function
import_thunk_math_250:
	movabs r11, GAME_A7EB250
	jmp qword ptr [r11]
	.size import_thunk_math_250, . - import_thunk_math_250
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_258
	.section .text.import_thunk_math_258,"ax",@progbits
	.globl import_thunk_math_258
	.type import_thunk_math_258,@function
import_thunk_math_258:
	movabs r11, GAME_A7EB258
	jmp qword ptr [r11]
	.size import_thunk_math_258, . - import_thunk_math_258
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_1e8
	.section .text.import_thunk_math_1e8,"ax",@progbits
	.globl import_thunk_math_1e8
	.type import_thunk_math_1e8,@function
import_thunk_math_1e8:
	movabs r11, GAME_A7EB1E8
	jmp qword ptr [r11]
	.size import_thunk_math_1e8, . - import_thunk_math_1e8
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_1f0
	.section .text.import_thunk_math_1f0,"ax",@progbits
	.globl import_thunk_math_1f0
	.type import_thunk_math_1f0,@function
import_thunk_math_1f0:
	movabs r11, GAME_A7EB1F0
	jmp qword ptr [r11]
	.size import_thunk_math_1f0, . - import_thunk_math_1f0
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_220
	.section .text.import_thunk_math_220,"ax",@progbits
	.globl import_thunk_math_220
	.type import_thunk_math_220,@function
import_thunk_math_220:
	movabs r11, GAME_A7EB220
	jmp qword ptr [r11]
	.size import_thunk_math_220, . - import_thunk_math_220
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_228
	.section .text.import_thunk_math_228,"ax",@progbits
	.globl import_thunk_math_228
	.type import_thunk_math_228,@function
import_thunk_math_228:
	movabs r11, GAME_A7EB228
	jmp qword ptr [r11]
	.size import_thunk_math_228, . - import_thunk_math_228
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_238
	.section .text.import_thunk_math_238,"ax",@progbits
	.globl import_thunk_math_238
	.type import_thunk_math_238,@function
import_thunk_math_238:
	movabs r11, GAME_A7EB238
	jmp qword ptr [r11]
	.size import_thunk_math_238, . - import_thunk_math_238
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_208
	.section .text.import_thunk_math_208,"ax",@progbits
	.globl import_thunk_math_208
	.type import_thunk_math_208,@function
import_thunk_math_208:
	movabs r11, GAME_A7EB208
	jmp qword ptr [r11]
	.size import_thunk_math_208, . - import_thunk_math_208
.endif

// Unsure: import thunk of a math library routine.
.ifndef FROM_C_import_thunk_math_210
	.section .text.import_thunk_math_210,"ax",@progbits
	.globl import_thunk_math_210
	.type import_thunk_math_210,@function
import_thunk_math_210:
	movabs r11, GAME_A7EB210
	jmp qword ptr [r11]
	.size import_thunk_math_210, . - import_thunk_math_210
.endif

// Sets the exponent to zero and, for non-zero input, splits it into fraction and exponent.
.ifndef FROM_C_frexp_or_zero
	.section .text.frexp_or_zero,"ax",@progbits
	.globl frexp_or_zero
	.type frexp_or_zero,@function
frexp_or_zero:
	mov dword ptr [rdi], 0
	xorpd xmm1, xmm1
	ucomisd xmm0, xmm1
	.byte 0x75,0x03
	.byte 0x7a,0x01
	ret
	.size frexp_or_zero, . - frexp_or_zero
.endif

// Splits a double into a fraction and a power of two.
.ifndef FROM_C_frexp
	.section .text.frexp,"ax",@progbits
	.globl frexp
	.type frexp,@function
frexp:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rdi
	movabs r15, 9218868437227405312
	lea rsi, [rbp - 48]
	movsd qword ptr [rsi], xmm0
	lea r14, [rbp - 40]
	mov edx, 8
	mov rdi, r14
	movsd qword ptr [rbp - 32], xmm0
	call memcpy_import
	mov rax, qword ptr [r14]
	not rax
	test rax, r15
	jne .L3a26b
	movsd xmm0, qword ptr [rbp - 32]
	jmp .L3a348
.L3a26b:
	lea rsi, [rbp - 48]
	movsd xmm0, qword ptr [rbp - 32]
	movsd qword ptr [rsi], xmm0
	mov edx, 8
	mov rdi, r14
	call memcpy_import
	test qword ptr [r14], r15
	je .L3a291
	movsd xmm0, qword ptr [rbp - 32]
	jmp .L3a2bf
.L3a291:
	movabs rax, 4895412794951729152
	lea rsi, [rbp - 48]
	mov qword ptr [rsi], rax
	mov edx, 8
	mov rdi, r14
	call memcpy_import
	movsd xmm0, qword ptr [rbp - 32]
	mulsd xmm0, qword ptr [r14]
	mov dword ptr [rbx], 4294967232
.L3a2bf:
	movsd qword ptr [rbp - 32], xmm0
	lea r14, [rbp - 48]
	movsd qword ptr [r14], xmm0
	lea r15, [rbp - 40]
	mov edx, 8
	mov rdi, r15
	mov rsi, r14
	call memcpy_import
	mov rax, qword ptr [r15]
	shr rax, 52
	and eax, 2047
	mov ecx, dword ptr [rbx]
	add eax, ecx
	add eax, 4294966274
	mov dword ptr [rbx], eax
	movsd xmm0, qword ptr [rbp - 32]
	movsd qword ptr [r14], xmm0
	lea rbx, [rbp - 40]
	mov edx, 8
	mov rdi, rbx
	mov rsi, r14
	call memcpy_import
	movabs rax, -9218868437227405313
	and rax, qword ptr [rbx]
	movabs rcx, 4602678819172646912
	or rcx, rax
	mov qword ptr [r14], rcx
	lea rsi, [rbp - 48]
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	movsd xmm0, qword ptr [rbx]
.L3a348:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size frexp, . - frexp
.endif

// Multiplies a double by a power of two, handling out of range exponents.
.ifndef FROM_C_scalbn
	.section .text.scalbn,"ax",@progbits
	.globl scalbn
	.type scalbn,@function
scalbn:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov ebx, edi
	cmp edi, 1024
	movsd qword ptr [rbp - 48], xmm0
	jl .L3a3fd
	movabs r12, 9218868437227405312
	movabs r13, 9214364837600034816
	lea r14, [rbp - 56]
	lea r15, [rbp - 64]
.L3a393:
	mov qword ptr [rbp - 64], r13
	mov edx, 8
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	movsd xmm0, qword ptr [rbp - 48]
	mulsd xmm0, qword ptr [rbp - 56]
	ucomisd xmm0, qword ptr [rip + long_16d148]
	jne .L3a3c1
	jnp .L3a48b
.L3a3c1:
	movsd qword ptr [rbp - 48], xmm0
	movsd qword ptr [rbp - 64], xmm0
	mov edx, 8
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	not rax
	test r12, rax
	je .L3a486
	lea eax, [rbx - 1023]
	cmp ebx, 2046
	mov ebx, eax
	ja .L3a393
	jmp .L3a45a
.L3a3fd:
	cmp ebx, 4294966273
	jg .L3a458
	movabs r12, 4503599627370496
	lea r14, [rbp - 56]
	lea r15, [rbp - 64]
.L3a417:
	mov qword ptr [rbp - 64], r12
	mov edx, 8
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	movsd xmm0, qword ptr [rbp - 48]
	mulsd xmm0, qword ptr [rbp - 56]
	ucomisd xmm0, qword ptr [rip + long_16d148]
	jne .L3a441
	jnp .L3a48b
.L3a441:
	movsd qword ptr [rbp - 48], xmm0
	lea eax, [rbx + 1022]
	cmp ebx, 4294965252
	mov ebx, eax
	jl .L3a417
	jmp .L3a45a
.L3a458:
	mov eax, ebx
.L3a45a:
	add eax, 1023
	shl rax, 52
	lea rsi, [rbp - 64]
	mov qword ptr [rsi], rax
	lea rbx, [rbp - 56]
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	movsd xmm0, qword ptr [rbp - 48]
	mulsd xmm0, qword ptr [rbx]
	jmp .L3a48b
.L3a486:
	movsd xmm0, qword ptr [rbp - 48]
.L3a48b:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size scalbn, . - scalbn
.endif

// Wrapper that scales a double by a power of two.
.ifndef FROM_C_ldexp
	.section .text.ldexp,"ax",@progbits
	.globl ldexp
	.type ldexp,@function
ldexp:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp scalbn
	.size ldexp, . - ldexp
.endif

// Splits a double into its whole and fractional parts.
.ifndef FROM_C_modf
	.section .text.modf,"ax",@progbits
	.globl modf
	.type modf,@function
modf:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rbx, rdi
	movaps xmmword ptr [rbp - 48], xmm0
	lea rsi, [rbp - 32]
	movsd qword ptr [rsi], xmm0
	lea r14, [rbp - 24]
	mov edx, 8
	mov rdi, r14
	call memcpy_import
	movapd xmm2, xmmword ptr [rbp - 48]
	mov rax, qword ptr [r14]
	not rax
	movabs r14, 9218868437227405312
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	andpd xmm1, xmm2
	movsd xmm0, qword ptr [rip + math_long_16d0b0]
	cmpnlesd xmm0, xmm1
	test rax, r14
	jne .L3a508
	movapd xmm1, xmm2
	jmp .L3a515
.L3a508:
	cvttsd2si rax, xmm2
	xorps xmm1, xmm1
	cvtsi2sd xmm1, rax
.L3a515:
	andpd xmm1, xmm0
	andnpd xmm0, xmm2
	orpd xmm0, xmm1
	movlpd qword ptr [rbx], xmm0
	lea rsi, [rbp - 32]
	movsd qword ptr [rsi], xmm2
	lea rdi, [rbp - 24]
	mov edx, 8
	call memcpy_import
	movapd xmm1, xmmword ptr [rbp - 48]
	ucomisd xmm1, xmm1
	jp .L3a556
	mov rax, qword ptr [rbp - 24]
	and rax, r14
	xorpd xmm0, xmm0
	cmp rax, r14
	je .L3a55e
.L3a556:
	movapd xmm0, xmm1
	subsd xmm0, qword ptr [rbx]
.L3a55e:
	andpd xmm1, xmmword ptr [rip + block_16c180]
	andpd xmm0, xmmword ptr [rip + block_16b0e0]
	orpd xmm0, xmm1
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size modf, . - modf
.endif

// Unsure: reduces a double by a constant period using the rounded quotient.
.ifndef FROM_C_fmod_by_constant
	.section .text.fmod_by_constant,"ax",@progbits
	.globl fmod_by_constant
	.type fmod_by_constant,@function
fmod_by_constant:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	movsd qword ptr [rbp - 24], xmm0
	call import_thunk_math_220
	movapd xmm2, xmm0
	divsd xmm2, qword ptr [rip + math_long_16d110]
	xorpd xmm0, xmm0
	xor eax, eax
	ucomisd xmm0, xmm2
	seta al
	lea rcx, [rip + data_16b370]
	movsd xmm0, qword ptr [rcx + 8*rax]
	addsd xmm0, xmm2
	cvttsd2si rax, xmm0
	cvtsi2sd xmm1, rax
	movapd xmm0, xmm2
	subsd xmm0, xmm1
	andpd xmm0, xmmword ptr [rip + block_16b0e0]
	movsd xmm3, qword ptr [rip + math_long_16d130]
	ucomisd xmm3, xmm0
	jbe .L3a608
	movsd xmm0, qword ptr [rip + long_16d188]
	movsd qword ptr [rbp - 16], xmm2
	movsd qword ptr [rbp - 8], xmm1
	call import_thunk_math_250
	movsd xmm1, qword ptr [rbp - 8]
	movsd xmm2, qword ptr [rbp - 16]
	ucomisd xmm0, qword ptr [rbp - 24]
	jne .L3a608
	jnp .L3a60c
.L3a608:
	movapd xmm1, xmm2
.L3a60c:
	movapd xmm0, xmm1
	add rsp, 32
	pop rbp
	ret
	.size fmod_by_constant, . - fmod_by_constant
.endif

// Unsure: passes a double to an imported math routine.
.ifndef FROM_C_call_math_import_for_double
	.section .text.call_math_import_for_double,"ax",@progbits
	.globl call_math_import_for_double
	.type call_math_import_for_double,@function
call_math_import_for_double:
	push rbp
	mov rbp, rsp
	movaps xmm1, xmm0
	movsd xmm0, qword ptr [rip + math_long_16d080]
	pop rbp
	jmp import_thunk_math_250
	.size call_math_import_for_double, . - call_math_import_for_double
.endif

// Unsure: handles small magnitudes of a double specially before a math step.
.ifndef FROM_C_expm1_or_passthrough
	.section .text.expm1_or_passthrough,"ax",@progbits
	.globl expm1_or_passthrough
	.type expm1_or_passthrough,@function
expm1_or_passthrough:
	movapd xmm1, xmm0
	movapd xmm0, xmmword ptr [rip + block_16b0e0]
	andpd xmm0, xmm1
	movsd xmm2, qword ptr [rip + math_long_16d350]
	ucomisd xmm2, xmm0
	.byte 0x76,0x29
	movapd xmm0, xmm1
	mulsd xmm0, xmm1
	movsd xmm2, qword ptr [rip + long_16d1c8]
	mulsd xmm2, xmm0
	addsd xmm2, xmm1
	mulsd xmm0, xmm1
	divsd xmm0, qword ptr [rip + math_long_16d048]
	addsd xmm0, xmm2
	ret
	.size expm1_or_passthrough, . - expm1_or_passthrough
.endif

// Unsure: adds a constant to a double.
.ifndef FROM_C_add_constant_to_double
	.section .text.add_constant_to_double,"ax",@progbits
	.globl add_constant_to_double
	.type add_constant_to_double,@function
add_constant_to_double:
	push rbp
	mov rbp, rsp
	movapd xmm0, xmm1
	call import_thunk_math_1e8
	addsd xmm0, qword ptr [rip + long_16d040]
	pop rbp
	ret
	.size add_constant_to_double, . - add_constant_to_double
.endif

// Unsure: adds one to a value and calls a correction unless precision is lost.
.ifndef FROM_C_compute_log1p_guarded
	.section .text.compute_log1p_guarded,"ax",@progbits
	.globl compute_log1p_guarded
	.type compute_log1p_guarded,@function
compute_log1p_guarded:
	movapd xmm2, xmm0
	movsd xmm1, qword ptr [rip + long_16d138]
	addsd xmm0, xmm1
	ucomisd xmm0, xmm1
	.byte 0x75,0x07
	.byte 0x7a,0x05
	movapd xmm0, xmm2
	ret
	.size compute_log1p_guarded, . - compute_log1p_guarded
.endif

// Scales a result by the ratio of the true input to the rounded one.
.ifndef FROM_C_correct_log_rounding
	.section .text.correct_log_rounding,"ax",@progbits
	.globl correct_log_rounding
	.type correct_log_rounding,@function
correct_log_rounding:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	movsd xmm1, qword ptr [rip + long_16d040]
	addsd xmm1, xmm0
	movsd qword ptr [rbp - 8], xmm1
	movsd qword ptr [rbp - 16], xmm2
	call import_thunk_math_220
	movsd xmm2, qword ptr [rbp - 8]
	movsd xmm1, qword ptr [rbp - 16]
	ucomisd xmm2, xmm1
	lea rsp, [rsp + 16]
	pop rbp
	jne .L3a6e2
	jp .L3a6e2
	ret
.L3a6e2:
	mulsd xmm0, xmm1
	divsd xmm0, xmm2
	ret
	.size correct_log_rounding, . - correct_log_rounding
.endif

// Unsure: calls a hyperbolic helper only for magnitudes below a limit.
.ifndef FROM_C_compute_sinh_guarded
	.section .text.compute_sinh_guarded,"ax",@progbits
	.globl compute_sinh_guarded
	.type compute_sinh_guarded,@function
compute_sinh_guarded:
	movapd xmm2, xmmword ptr [rip + block_16b0e0]
	andpd xmm2, xmm0
	movsd xmm1, qword ptr [rip + math_long_16d350]
	ucomisd xmm1, xmm2
	.byte 0x76,0x1a
	movapd xmm1, xmm0
	mulsd xmm1, xmm0
	mulsd xmm1, xmm0
	divsd xmm1, qword ptr [rip + math_long_16d048]
	addsd xmm1, xmm0
	.byte 0xeb,0x3f
	.size compute_sinh_guarded, . - compute_sinh_guarded
.endif

// Unsure: computes half of a difference, as in a hyperbolic sine.
.ifndef FROM_C_halve_exp_difference
	.section .text.halve_exp_difference,"ax",@progbits
	.globl halve_exp_difference
	.type halve_exp_difference,@function
halve_exp_difference:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	movapd xmmword ptr [rbp - 16], xmm0
	call import_thunk_math_1e8
	movapd xmmword ptr [rbp - 32], xmm0
	movapd xmm0, xmmword ptr [rbp - 16]
	xorpd xmm0, xmmword ptr [rip + block_16c180]
	call import_thunk_math_1e8
	movapd xmm1, xmmword ptr [rbp - 32]
	subsd xmm1, xmm0
	mulsd xmm1, qword ptr [rip + long_16d1c8]
	add rsp, 32
	pop rbp
	.globl inside_3a75e
inside_3a75e:
	movapd xmm0, xmm1
	ret
	.size halve_exp_difference, . - halve_exp_difference
.endif

// Unsure: returns a value minus itself times a constant for out of range input.
.ifndef FROM_C_make_nan_or_zero
	.section .text.make_nan_or_zero,"ax",@progbits
	.globl make_nan_or_zero
	.type make_nan_or_zero,@function
make_nan_or_zero:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	movaps xmmword ptr [rbp - 32], xmm0
	call import_thunk_math_1e8
	movsd qword ptr [rbp - 8], xmm0
	movapd xmm0, xmmword ptr [rbp - 32]
	xorpd xmm0, xmmword ptr [rip + block_16c180]
	call import_thunk_math_1e8
	addsd xmm0, qword ptr [rbp - 8]
	mulsd xmm0, qword ptr [rip + long_16d1c8]
	add rsp, 32
	pop rbp
	ret
	.size make_nan_or_zero, . - make_nan_or_zero
.endif

// Unsure: calls a helper only when a double lies inside a given range.
.ifndef FROM_C_check_atanh_domain
	.section .text.check_atanh_domain,"ax",@progbits
	.globl check_atanh_domain
	.type check_atanh_domain,@function
check_atanh_domain:
	movapd xmm2, xmm0
	movapd xmm0, xmmword ptr [rip + block_16b0e0]
	andpd xmm0, xmm2
	movsd xmm1, qword ptr [rip + math_long_16d350]
	ucomisd xmm1, xmm0
	jbe .L3a7d5
	movapd xmm0, xmm2
	mulsd xmm0, xmm2
	mulsd xmm0, xmm2
	divsd xmm0, qword ptr [rip + math_long_16d088]
	addsd xmm0, xmm2
	ret
.L3a7d5:
	ucomisd xmm2, qword ptr [rip + math_long_16d358]
	jbe .L3a7e8
	movsd xmm0, qword ptr [rip + long_16d138]
	ret
.L3a7e8:
	movsd xmm0, qword ptr [rip + long_16d238]
	ucomisd xmm0, xmm2
	.byte 0x76,0x09
	movsd xmm0, qword ptr [rip + long_16d040]
	ret
	.size check_atanh_domain, . - check_atanh_domain
.endif

// Computes a difference divided by a sum, as in a hyperbolic tangent.
.ifndef FROM_C_compute_ratio_difference_sum
	.section .text.compute_ratio_difference_sum,"ax",@progbits
	.globl compute_ratio_difference_sum
	.type compute_ratio_difference_sum,@function
compute_ratio_difference_sum:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	movapd xmm0, xmm2
	movapd xmmword ptr [rbp - 16], xmm2
	call import_thunk_math_1e8
	movapd xmmword ptr [rbp - 32], xmm0
	movapd xmm0, xmmword ptr [rip + block_16c180]
	xorpd xmm0, xmmword ptr [rbp - 16]
	movapd xmmword ptr [rbp - 48], xmm0
	call import_thunk_math_1e8
	movapd xmm1, xmmword ptr [rbp - 32]
	subsd xmm1, xmm0
	movapd xmmword ptr [rbp - 32], xmm1
	movaps xmm0, xmmword ptr [rbp - 16]
	call import_thunk_math_1e8
	movsd qword ptr [rbp - 16], xmm0
	movapd xmm0, xmmword ptr [rbp - 48]
	call import_thunk_math_1e8
	addsd xmm0, qword ptr [rbp - 16]
	movapd xmm1, xmmword ptr [rbp - 32]
	divsd xmm1, xmm0
	movapd xmm0, xmm1
	add rsp, 48
	pop rbp
	ret
	.size compute_ratio_difference_sum, . - compute_ratio_difference_sum
.endif

// Computes the inverse hyperbolic sine keeping the sign of the input.
.ifndef FROM_C_asinh
	.section .text.asinh,"ax",@progbits
	.globl asinh
	.type asinh,@function
asinh:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	andpd xmm1, xmm0
	ucomisd xmm1, qword ptr [rip + math_long_16cff0]
	movapd xmmword ptr [rbp - 48], xmm0
	jbe .L3a8a5
	movapd xmm0, xmm1
	call import_thunk_math_220
	addsd xmm0, qword ptr [rip + math_long_16d2b0]
	jmp .L3a8e7
.L3a8a5:
	movapd xmm2, xmm0
	mulsd xmm2, xmm0
	movapd xmmword ptr [rbp - 32], xmm2
	movapd xmm0, xmm2
	addsd xmm0, qword ptr [rip + long_16d138]
	movapd xmmword ptr [rbp - 16], xmm1
	call crt_sqrt
	addsd xmm0, qword ptr [rip + long_16d138]
	movapd xmm1, xmmword ptr [rbp - 32]
	divsd xmm1, xmm0
	addsd xmm1, qword ptr [rbp - 16]
	movapd xmm0, xmm1
	call compute_log1p_guarded
.L3a8e7:
	movapd xmm1, xmmword ptr [rbp - 48]
	andpd xmm1, xmmword ptr [rip + block_16c180]
	andpd xmm0, xmmword ptr [rip + block_16b0e0]
	orpd xmm0, xmm1
	add rsp, 48
	pop rbp
	ret
	.size asinh, . - asinh
.endif

// Unsure: computes an inverse hyperbolic function with a square root and large-value shortcut.
.ifndef FROM_C_acosh
	.section .text.acosh,"ax",@progbits
	.globl acosh
	.type acosh,@function
acosh:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	ucomisd xmm0, qword ptr [rip + math_long_16cff0]
	jbe .L3a92b
	call import_thunk_math_220
	addsd xmm0, qword ptr [rip + math_long_16d2b0]
	add rsp, 16
	pop rbp
	ret
.L3a92b:
	movsd qword ptr [rbp - 8], xmm0
	mulsd xmm0, xmm0
	addsd xmm0, qword ptr [rip + long_16d040]
	call crt_sqrt
	addsd xmm0, qword ptr [rbp - 8]
	add rsp, 16
	pop rbp
	jmp import_thunk_math_220
	.size acosh, . - acosh
.endif

// Computes the inverse hyperbolic tangent keeping the sign.
.ifndef FROM_C_atanh
	.section .text.atanh,"ax",@progbits
	.globl atanh
	.type atanh,@function
atanh:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	movapd xmmword ptr [rbp - 16], xmm0
	andpd xmm0, xmmword ptr [rip + block_16b0e0]
	movsd xmm1, qword ptr [rip + long_16d138]
	subsd xmm1, xmm0
	addsd xmm0, xmm0
	divsd xmm0, xmm1
	call compute_log1p_guarded
	mulsd xmm0, qword ptr [rip + long_16d1c8]
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	andpd xmm0, xmm1
	andnpd xmm1, xmmword ptr [rbp - 16]
	orpd xmm0, xmm1
	add rsp, 16
	pop rbp
	ret
	.size atanh, . - atanh
.endif

// Calls the cube root routine unless the input is zero.
.ifndef FROM_C_cbrt_if_nonzero
	.section .text.cbrt_if_nonzero,"ax",@progbits
	.globl cbrt_if_nonzero
	.type cbrt_if_nonzero,@function
cbrt_if_nonzero:
	xorpd xmm1, xmm1
	ucomisd xmm0, xmm1
	.byte 0x75,0x03
	.byte 0x7a,0x01
	ret
	.size cbrt_if_nonzero, . - cbrt_if_nonzero
.endif

// Unsure: refines a root by polynomial steps, keeping the sign, likely a cube root.
.ifndef FROM_C_cbrt
	.section .text.cbrt,"ax",@progbits
	.globl cbrt
	.type cbrt,@function
cbrt:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	lea rsi, [rbp - 64]
	movsd qword ptr [rsi], xmm0
	lea rbx, [rbp - 56]
	mov edx, 8
	mov rdi, rbx
	movapd xmmword ptr [rbp - 32], xmm0
	call memcpy_import
	mov rax, qword ptr [rbx]
	not rax
	movabs rcx, 9218868437227405312
	test rax, rcx
	jne .L3a9f1
	movapd xmm0, xmmword ptr [rbp - 32]
	jmp .L3aa4e
.L3a9f1:
	movapd xmm0, xmmword ptr [rbp - 32]
	andpd xmm0, xmmword ptr [rip + block_16b0e0]
	movapd xmmword ptr [rbp - 48], xmm0
	movsd xmm1, qword ptr [rip + math_long_16d0d8]
	call import_thunk_math_250
	movapd xmm1, xmm0
	mulsd xmm1, xmm0
	mulsd xmm1, xmm0
	subsd xmm1, qword ptr [rbp - 48]
	movsd xmm2, qword ptr [rip + math_long_16d088]
	mulsd xmm2, xmm0
	mulsd xmm2, xmm0
	divsd xmm1, xmm2
	addsd xmm1, xmm0
	movapd xmm0, xmmword ptr [rip + block_16b0e0]
	andpd xmm1, xmm0
	andnpd xmm0, xmmword ptr [rbp - 32]
	orpd xmm0, xmm1
.L3aa4e:
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size cbrt, . - cbrt
.endif

// Rounds a float to the nearest integer away from zero.
.ifndef FROM_C_round_float_to_int
	.section .text.round_float_to_int,"ax",@progbits
	.globl round_float_to_int
	.type round_float_to_int,@function
round_float_to_int:
	push rbp
	mov rbp, rsp
	xorps xmm1, xmm1
	xor eax, eax
	ucomiss xmm1, xmm0
	seta al
	lea rcx, [rip + data_16d108]
	addss xmm0, dword ptr [rcx + 4*rax]
	cvttss2si rax, xmm0
	pop rbp
	ret
	.size round_float_to_int, . - round_float_to_int
.endif

// Returns the square root of a double.
.ifndef FROM_C_crt_sqrt
	.section .text.crt_sqrt,"ax",@progbits
	.globl crt_sqrt
	.type crt_sqrt,@function
crt_sqrt:
	push rbp
	mov rbp, rsp
	sqrtsd xmm0, xmm0
	pop rbp
	ret
	.size crt_sqrt, . - crt_sqrt
.endif

// Returns the length of a two-dimensional vector of doubles.
.ifndef FROM_C_hypot
	.section .text.hypot,"ax",@progbits
	.globl hypot
	.type hypot,@function
hypot:
	push rbp
	mov rbp, rsp
	mulsd xmm1, xmm1
	mulsd xmm0, xmm0
	addsd xmm0, xmm1
	sqrtsd xmm0, xmm0
	pop rbp
	ret
	.size hypot, . - hypot
.endif

// Writes the sine and cosine of an angle to two outputs.
.ifndef FROM_C_compute_sincos_floats
	.section .text.compute_sincos_floats,"ax",@progbits
	.globl compute_sincos_floats
	.type compute_sincos_floats,@function
compute_sincos_floats:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rsi
	mov r14, rdi
	movss dword ptr [rbp - 20], xmm0
	call import_thunk_math_268
	movss dword ptr [r14], xmm0
	movss xmm0, dword ptr [rbp - 20]
	call import_thunk_math_1e0
	movss dword ptr [rbx], xmm0
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size compute_sincos_floats, . - compute_sincos_floats
.endif

// Returns the length of a two-dimensional float vector.
.ifndef FROM_C_hypotf
	.section .text.hypotf,"ax",@progbits
	.globl hypotf
	.type hypotf,@function
hypotf:
	push rbp
	mov rbp, rsp
	mulss xmm1, xmm1
	mulss xmm0, xmm0
	addss xmm0, xmm1
	sqrtss xmm0, xmm0
	pop rbp
	ret
	.size hypotf, . - hypotf
.endif

// Converts an RGB colour into a perceptual colour space.
.ifndef FROM_C_convert_color_to_perceptual
	.section .text.convert_color_to_perceptual,"ax",@progbits
	.globl convert_color_to_perceptual
	.type convert_color_to_perceptual,@function
convert_color_to_perceptual:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, edi
	mov eax, edi
	shr eax, 16
	movzx eax, al
	cvtsi2ss xmm0, eax
	divss xmm0, dword ptr [rip + int_16c898]
	movss xmm1, dword ptr [rip + math_int_16c8a4]
	ucomiss xmm1, xmm0
	jae .L6dae1
	addss xmm0, dword ptr [rip + int_16c7d4]
	divss xmm0, dword ptr [rip + math_int_16c8f4]
	movss xmm1, dword ptr [rip + math_int_16c5ac]
	call import_thunk_math_258
	movss xmm1, dword ptr [rip + math_int_16c8a4]
	jmp .L6dae9
.L6dae1:
	divss xmm0, dword ptr [rip + math_int_16c954]
.L6dae9:
	movss dword ptr [rbp - 12], xmm0
	movzx eax, bh
	cvtsi2ss xmm4, eax
	divss xmm4, dword ptr [rip + int_16c898]
	ucomiss xmm1, xmm4
	jae .L6db2f
	addss xmm4, dword ptr [rip + int_16c7d4]
	divss xmm4, dword ptr [rip + math_int_16c8f4]
	movss xmm1, dword ptr [rip + math_int_16c5ac]
	movaps xmm0, xmm4
	call import_thunk_math_258
	movss xmm1, dword ptr [rip + math_int_16c8a4]
	movaps xmm4, xmm0
	jmp .L6db37
.L6db2f:
	divss xmm4, dword ptr [rip + math_int_16c954]
.L6db37:
	movzx eax, bl
	cvtsi2ss xmm3, eax
	divss xmm3, dword ptr [rip + int_16c898]
	ucomiss xmm1, xmm3
	movss dword ptr [rbp - 16], xmm4
	jae .L6db7a
	addss xmm3, dword ptr [rip + int_16c7d4]
	divss xmm3, dword ptr [rip + math_int_16c8f4]
	movss xmm1, dword ptr [rip + math_int_16c5ac]
	movaps xmm0, xmm3
	call import_thunk_math_258
	movss xmm4, dword ptr [rbp - 16]
	movaps xmm3, xmm0
	jmp .L6db82
.L6db7a:
	divss xmm3, dword ptr [rip + math_int_16c954]
.L6db82:
	movss xmm2, dword ptr [rbp - 12]
	movss xmm0, dword ptr [rip + math_int_16c830]
	mulss xmm0, xmm4
	movss xmm1, dword ptr [rip + math_int_16c8d4]
	mulss xmm1, xmm2
	addss xmm1, xmm0
	movss xmm0, dword ptr [rip + math_int_16c850]
	mulss xmm0, xmm3
	addss xmm0, xmm1
	divss xmm0, dword ptr [rip + math_int_16c60c]
	ucomiss xmm0, dword ptr [rip + math_int_16c994]
	movss dword ptr [rbp - 20], xmm3
	jbe .L6dbe7
	movss xmm1, dword ptr [rip + math_int_16c668]
	call import_thunk_math_258
	movss xmm4, dword ptr [rbp - 16]
	movss xmm3, dword ptr [rbp - 20]
	movss xmm2, dword ptr [rbp - 12]
	jmp .L6dbf7
.L6dbe7:
	mulss xmm0, dword ptr [rip + math_int_16c620]
	addss xmm0, dword ptr [rip + math_int_16c75c]
.L6dbf7:
	movaps xmmword ptr [rbp - 48], xmm0
	movss xmm0, dword ptr [rip + math_int_16c854]
	mulss xmm0, xmm4
	movss xmm1, dword ptr [rip + math_int_16c9c0]
	mulss xmm1, xmm2
	addss xmm1, xmm0
	movss xmm5, dword ptr [rip + math_int_16c958]
	mulss xmm5, xmm3
	addss xmm5, xmm1
	ucomiss xmm5, dword ptr [rip + math_int_16c994]
	jbe .L6dc54
	movss xmm1, dword ptr [rip + math_int_16c668]
	movaps xmm0, xmm5
	call import_thunk_math_258
	movss xmm4, dword ptr [rbp - 16]
	movss xmm3, dword ptr [rbp - 20]
	movss xmm2, dword ptr [rbp - 12]
	movaps xmm5, xmm0
	jmp .L6dc64
.L6dc54:
	mulss xmm5, dword ptr [rip + math_int_16c620]
	addss xmm5, dword ptr [rip + math_int_16c75c]
.L6dc64:
	mulss xmm4, dword ptr [rip + math_int_16c95c]
	mulss xmm2, dword ptr [rip + math_int_16c7f8]
	mulss xmm3, dword ptr [rip + math_int_16c7fc]
	addss xmm2, xmm4
	addss xmm3, xmm2
	divss xmm3, dword ptr [rip + math_int_16c6c4]
	ucomiss xmm3, dword ptr [rip + math_int_16c994]
	jbe .L6dcb4
	movss xmm1, dword ptr [rip + math_int_16c668]
	movaps xmm0, xmm3
	movss dword ptr [rbp - 12], xmm5
	call import_thunk_math_258
	movss xmm5, dword ptr [rbp - 12]
	movaps xmm3, xmm0
	jmp .L6dcc4
.L6dcb4:
	mulss xmm3, dword ptr [rip + math_int_16c620]
	addss xmm3, dword ptr [rip + math_int_16c75c]
.L6dcc4:
	movss xmm0, dword ptr [rip + math_int_16c92c]
	mulss xmm0, xmm5
	addss xmm0, dword ptr [rip + int_16c800]
	movaps xmm1, xmmword ptr [rbp - 48]
	subss xmm1, xmm5
	mulss xmm1, dword ptr [rip + math_int_16c5e4]
	insertps xmm0, xmm1, 16
	subss xmm5, xmm3
	mulss xmm5, dword ptr [rip + math_int_16c858]
	movaps xmm1, xmm5
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size convert_color_to_perceptual, . - convert_color_to_perceptual
.endif

// Tells whether vector values are finite.
.ifndef FROM_C_check_numbers_finite
	.section .text.check_numbers_finite,"ax",@progbits
	.globl check_numbers_finite
	.type check_numbers_finite,@function
check_numbers_finite:
	push rbp
	mov rbp, rsp
	movss xmm0, dword ptr [rbp + 16]
	movss xmm1, dword ptr [rip + int_16c820]
	movss xmm2, dword ptr [rip + int_16c81c]
	cmpltps xmm2, xmm0
	cmpltps xmm0, xmm1
	andps xmm0, xmm2
	movd eax, xmm0
	pop rbp
	.globl inside_71e19
inside_71e19:
	and al, 1
	ret
	.size check_numbers_finite, . - check_numbers_finite
.endif

// Checks that eight floats are all finite.
.ifndef FROM_C_are_draw_values_finite
	.section .text.are_draw_values_finite,"ax",@progbits
	.globl are_draw_values_finite
	.type are_draw_values_finite,@function
are_draw_values_finite:
	push rbp
	mov rbp, rsp
	insertps xmm4, xmm5, 16
	insertps xmm4, xmm6, 32
	insertps xmm4, xmm7, 48
	insertps xmm1, xmm0, 16
	insertps xmm1, xmm2, 32
	insertps xmm1, xmm3, 48
	movaps xmm0, xmmword ptr [rip + block_16bde0]
	andps xmm1, xmm0
	andps xmm4, xmm0
	movaps xmm2, xmmword ptr [rip + block_16b970]
	movaps xmm3, xmm4
	cmpeqps xmm3, xmm2
	cmpunordps xmm4, xmm2
	orps xmm4, xmm3
	movaps xmm3, xmm1
	cmpeqps xmm3, xmm2
	cmpunordps xmm1, xmm2
	orps xmm1, xmm3
	packssdw xmm1, xmm4
	pmovmskb eax, xmm1
	test eax, eax
	sete cl
	movss xmm1, dword ptr [rbp + 16]
	andps xmm1, xmm0
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	setne al
	and al, cl
	pop rbp
	ret
	.size are_draw_values_finite, . - are_draw_values_finite
.endif

// Stores the smaller of two numbers and returns one.
.ifndef FROM_C_store_smaller_value
	.section .text.store_smaller_value,"ax",@progbits
	.globl store_smaller_value
	.type store_smaller_value,@function
store_smaller_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, ecx
	mov r14, rdi
	cmp esi, ecx
	cmovb ebx, esi
	mov rsi, rdx
	mov rdx, rbx
	call memcpy_import
	mov dword ptr [r14], ebx
	mov eax, 1
	pop rbx
	pop r14
	pop rbp
	.globl inside_97374
inside_97374:
	ret
	.size store_smaller_value, . - store_smaller_value
.endif

// Computes a 64 bit hash of a string.
.ifndef FROM_C_hash_string_64
	.section .text.hash_string_64,"ax",@progbits
	.globl hash_string_64
	.type hash_string_64,@function
hash_string_64:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	movabs r14, -8663945395140668459
	movabs r12, 5545529020109919103
	call strlen
	xor r9d, r9d
	xorps xmm0, xmm0
	mov edx, 47
	xor edi, edi
	xor r8d, r8d
.L9bfc6:
	movaps xmmword ptr [rbp - 64], xmm0
	lea r10, [rbx + rdi]
	xor r11d, r11d
	xor r13d, r13d
.L9bfd4:
	lea rcx, [rdi + r13]
	cmp rcx, rax
	jae .L9c023
	movzx ecx, byte ptr [r10 + r13]
	lea esi, [rcx - 65]
	mov r15d, ecx
	or r15b, 32
	cmp cl, 92
	cmove ecx, edx
	cmp sil, 26
	movzx esi, r15b
	cmovae esi, ecx
	movzx esi, sil
	mov ecx, r11d
	and cl, 56
	shl rsi, cl
	mov rcx, r13
	and rcx, -8
	or qword ptr [rbp + rcx - 64], rsi
	inc r13
	add r11, 8
	cmp r13, 16
	jne .L9bfd4
.L9c023:
	add rdi, 16
	cmp rdi, rax
	jbe .L9c052
	mov rsi, qword ptr [rbp - 56]
	mov rcx, rsi
	imul rcx, r12
	movabs r10, 5659660229084708864
	imul rsi, r10
	shr rcx, 31
	or rcx, rsi
	imul rcx, r14
	jmp .L9c054
.L9c052:
	xor ecx, ecx
.L9c054:
	xor rcx, r9
	mov rsi, qword ptr [rbp - 64]
	mov r9, rsi
	imul r9, r14
	movabs r10, -8601547726154366976
	imul rsi, r10
	shr r9, 33
	or r9, rsi
	imul r9, r12
	xor r9, r8
	cmp rdi, rax
	ja .L9c0df
	rol r9, 27
	add r9, rcx
	lea rsi, [r9 + 4*r9]
	lea r8, [r9 + 4*r9]
	add r8, 1390208809
	mov r9, qword ptr [rbp - 56]
	mov r10, r9
	imul r10, r12
	movabs r11, 5659660229084708864
	imul r9, r11
	shr r10, 31
	or r10, r9
	imul r10, r14
	xor r10, rcx
	rol r10, 31
	lea rcx, [r10 + rsi]
	add rcx, 1390208809
	lea r9, [rcx + 4*rcx]
	add r9, 944331445
	jmp .L9bfc6
.L9c0df:
	xor r9, rax
	xor rcx, rax
	add r9, rcx
	add rcx, r9
	mov rax, r9
	shr rax, 33
	xor rax, r9
	movabs rdx, -49064778989728563
	imul rax, rdx
	mov rsi, rax
	shr rsi, 33
	xor rsi, rax
	movabs rax, -4265267296055464877
	imul rsi, rax
	mov rdi, rsi
	shr rdi, 33
	xor rdi, rsi
	mov rsi, rcx
	shr rsi, 33
	xor rsi, rcx
	imul rsi, rdx
	mov rcx, rsi
	shr rcx, 33
	xor rcx, rsi
	imul rcx, rax
	mov rax, rcx
	shr rax, 33
	xor rax, rcx
	add rax, rdi
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size hash_string_64, . - hash_string_64
.endif

// Turns three angles in degrees into a rotation quaternion.
.ifndef FROM_C_convert_euler_to_quaternion
	.section .text.convert_euler_to_quaternion,"ax",@progbits
	.globl convert_euler_to_quaternion
	.type convert_euler_to_quaternion,@function
convert_euler_to_quaternion:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	mov rbx, rsi
	mov r14, rdi
	movss xmm0, dword ptr [rdi]
	mulss xmm0, dword ptr [rip + int_16ca34]
	movss dword ptr [rbp - 48], xmm0
	call import_thunk_math_1e0
	movaps xmmword ptr [rbp - 80], xmm0
	movss xmm0, dword ptr [rbp - 48]
	call import_thunk_math_268
	movaps xmmword ptr [rbp - 64], xmm0
	movss xmm0, dword ptr [r14 + 4]
	mulss xmm0, dword ptr [rip + int_16ca34]
	movss dword ptr [rbp - 48], xmm0
	call import_thunk_math_1e0
	movss dword ptr [rbp - 28], xmm0
	movss xmm0, dword ptr [rbp - 48]
	call import_thunk_math_268
	movss dword ptr [rbp - 24], xmm0
	movss xmm0, dword ptr [rip + int_16ca34]
	mulss xmm0, dword ptr [r14 + 8]
	movss dword ptr [rbp - 20], xmm0
	call import_thunk_math_1e0
	movaps xmmword ptr [rbp - 48], xmm0
	movss xmm0, dword ptr [rbp - 20]
	call import_thunk_math_268
	movaps xmm7, xmmword ptr [rbp - 64]
	movaps xmm1, xmm7
	movss xmm6, dword ptr [rbp - 28]
	mulss xmm1, xmm6
	movaps xmm5, xmmword ptr [rbp - 80]
	movaps xmm4, xmm5
	movss xmm8, dword ptr [rbp - 24]
	mulss xmm4, xmm8
	movaps xmm3, xmmword ptr [rip + block_16c1e0]
	movaps xmm2, xmm0
	insertps xmm2, xmm1, 16
	insertps xmm1, xmm4, 16
	xorps xmm4, xmm3
	mulss xmm5, xmm6
	movaps xmm6, xmm5
	movaps xmm5, xmm7
	mulss xmm5, xmm8
	xorps xmm3, xmm5
	movaps xmm7, xmm5
	insertps xmm2, dword ptr [rbp - 48], 32
	movaps xmm5, xmm2
	insertps xmm5, xmm7, 48
	insertps xmm4, xmm0, 28
	movlhps xmm4, xmm3
	insertps xmm4, xmm0, 48
	mulps xmm4, xmm5
	shufps xmm1, xmm6, 4
	shufps xmm2, xmm2, 138
	mulps xmm2, xmm1
	addps xmm2, xmm4
	movups xmmword ptr [rbx], xmm2
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size convert_euler_to_quaternion, . - convert_euler_to_quaternion
.endif

// Complex exponential.
.ifndef FROM_C_cexp
	.section .text.cexp,"ax",@progbits
	.globl cexp
	.type cexp,@function
cexp:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 200
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm0, qword ptr [rdx]
	movsd xmm1, qword ptr [rdx + 8]
	movsd qword ptr [rbp - 208], xmm1
	call import_thunk_math_1e8
	movapd xmm1, xmm0
	xorpd xmm0, xmm0
	movsd xmm2, qword ptr [rbp - 208]
	ucomisd xmm2, xmm0
	movapd xmm0, xmm2
	jne .Lafd4e
	jnp .Lafd88
.Lafd4e:
	movsd qword ptr [rbp - 200], xmm1
	call import_thunk_math_1d8
	mulsd xmm0, qword ptr [rbp - 200]
	movsd qword ptr [rbp - 216], xmm0
	movsd xmm0, qword ptr [rbp - 208]
	call import_thunk_math_260
	mulsd xmm0, qword ptr [rbp - 200]
	movsd xmm1, qword ptr [rbp - 216]
.Lafd88:
	movsd qword ptr [rbx], xmm1
	movsd qword ptr [rbx + 8], xmm0
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size cexp, . - cexp
.endif

// Complex exponential for floats.
.ifndef FROM_C_cexpf
	.section .text.cexpf,"ax",@progbits
	.globl cexpf
	.type cexpf,@function
cexpf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 192
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	shr rcx, 32
	movd xmm1, ecx
	movdqa xmmword ptr [rbp - 192], xmm1
	call import_thunk_math_1e8
	movaps xmm2, xmmword ptr [rbp - 192]
	movaps xmm1, xmm0
	xorps xmm0, xmm0
	ucomiss xmm2, xmm0
	jne .Lafe53
	jnp .Lafea3
.Lafe53:
	xorps xmm0, xmm0
	cvtss2sd xmm0, xmm2
	movsd qword ptr [rbp - 200], xmm0
	movsd qword ptr [rbp - 192], xmm1
	call import_thunk_math_1d8
	mulsd xmm0, qword ptr [rbp - 192]
	movsd qword ptr [rbp - 208], xmm0
	movsd xmm0, qword ptr [rbp - 200]
	call import_thunk_math_260
	mulsd xmm0, qword ptr [rbp - 192]
	xorps xmm2, xmm2
	cvtsd2ss xmm2, xmm0
	movsd xmm1, qword ptr [rbp - 208]
.Lafea3:
	xorps xmm0, xmm0
	cvtsd2ss xmm0, xmm1
	insertps xmm0, xmm2, 16
	movq rax, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 192
	pop rdi
	pop rsi
	pop rbp
	ret
	.size cexpf, . - cexpf
.endif

// Complex natural logarithm.
.ifndef FROM_C_clog
	.section .text.clog,"ax",@progbits
	.globl clog
	.type clog,@function
clog:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm0, qword ptr [rdx]
	movsd xmm1, qword ptr [rdx + 8]
	call compute_complex_logarithm
	movsd qword ptr [rbx], xmm0
	movsd qword ptr [rbx + 8], xmm1
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size clog, . - clog
.endif

// Complex natural logarithm for floats.
.ifndef FROM_C_clogf
	.section .text.clogf,"ax",@progbits
	.globl clogf
	.type clogf,@function
clogf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	shr rcx, 32
	movd xmm1, ecx
	cvtss2sd xmm1, xmm1
	call compute_complex_logarithm
	movlhps xmm0, xmm1
	cvtpd2ps xmm0, xmm0
	movq rax, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size clogf, . - clogf
.endif

// Complex base 10 logarithm.
.ifndef FROM_C_clog10
	.section .text.clog10,"ax",@progbits
	.globl clog10
	.type clog10,@function
clog10:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm0, qword ptr [rdx]
	movsd xmm1, qword ptr [rdx + 8]
	call compute_complex_logarithm
	unpcklpd xmm0, xmm1
	divpd xmm0, xmmword ptr [rip + math_block_16c500]
	movupd xmmword ptr [rbx], xmm0
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size clog10, . - clog10
.endif

// Complex base 10 logarithm for floats.
.ifndef FROM_C_clog10f
	.section .text.clog10f,"ax",@progbits
	.globl clog10f
	.type clog10f,@function
clog10f:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	shr rcx, 32
	movd xmm1, ecx
	cvtss2sd xmm1, xmm1
	call compute_complex_logarithm
	movlhps xmm0, xmm1
	divpd xmm0, xmmword ptr [rip + math_block_16c500]
	cvtpd2ps xmm0, xmm0
	movq rax, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size clog10f, . - clog10f
.endif

// Complex square root.
.ifndef FROM_C_csqrt
	.section .text.csqrt,"ax",@progbits
	.globl csqrt
	.type csqrt,@function
csqrt:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm0, qword ptr [rdx]
	movsd xmm1, qword ptr [rdx + 8]
	call compute_complex_square_root
	movsd qword ptr [rbx], xmm0
	movsd qword ptr [rbx + 8], xmm1
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size csqrt, . - csqrt
.endif

// Complex square root for floats.
.ifndef FROM_C_csqrtf
	.section .text.csqrtf,"ax",@progbits
	.globl csqrtf
	.type csqrtf,@function
csqrtf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	shr rcx, 32
	movd xmm1, ecx
	cvtss2sd xmm1, xmm1
	call compute_complex_square_root
	movlhps xmm0, xmm1
	cvtpd2ps xmm0, xmm0
	movq rax, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size csqrtf, . - csqrtf
.endif

// Complex hyperbolic sine.
.ifndef FROM_C_csinh
	.section .text.csinh,"ax",@progbits
	.globl csinh
	.type csinh,@function
csinh:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 232
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm1, qword ptr [rdx]
	movsd qword ptr [rbp - 224], xmm1
	movsd xmm0, qword ptr [rdx + 8]
	movsd qword ptr [rbp - 200], xmm0
	movaps xmm0, xmm1
	call compute_sinh_guarded
	movaps xmmword ptr [rbp - 256], xmm0
	movsd xmm0, qword ptr [rbp - 200]
	call import_thunk_math_1d8
	movaps xmmword ptr [rbp - 240], xmm0
	movsd xmm0, qword ptr [rbp - 224]
	call make_nan_or_zero
	movaps xmmword ptr [rbp - 224], xmm0
	movsd xmm0, qword ptr [rbp - 200]
	call import_thunk_math_260
	movapd xmm1, xmmword ptr [rbp - 240]
	unpcklpd xmm1, xmm0
	movapd xmm0, xmmword ptr [rbp - 256]
	unpcklpd xmm0, xmmword ptr [rbp - 224]
	mulpd xmm0, xmm1
	movupd xmmword ptr [rbx], xmm0
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 232
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size csinh, . - csinh
.endif

// Complex hyperbolic sine for floats.
.ifndef FROM_C_csinhf
	.section .text.csinhf,"ax",@progbits
	.globl csinhf
	.type csinhf,@function
csinhf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 224
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	movsd qword ptr [rbp - 208], xmm0
	shr rcx, 32
	movd xmm1, ecx
	cvtss2sd xmm1, xmm1
	movsd qword ptr [rbp - 184], xmm1
	call compute_sinh_guarded
	movaps xmmword ptr [rbp - 240], xmm0
	movsd xmm0, qword ptr [rbp - 184]
	call import_thunk_math_1d8
	movaps xmmword ptr [rbp - 224], xmm0
	movsd xmm0, qword ptr [rbp - 208]
	call make_nan_or_zero
	movaps xmmword ptr [rbp - 208], xmm0
	movsd xmm0, qword ptr [rbp - 184]
	call import_thunk_math_260
	movapd xmm1, xmmword ptr [rbp - 224]
	unpcklpd xmm1, xmm0
	movapd xmm0, xmmword ptr [rbp - 240]
	unpcklpd xmm0, xmmword ptr [rbp - 208]
	mulpd xmm0, xmm1
	cvtpd2ps xmm0, xmm0
	movq rax, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 224
	pop rdi
	pop rsi
	pop rbp
	ret
	.size csinhf, . - csinhf
.endif

// Complex hyperbolic cosine.
.ifndef FROM_C_ccosh
	.section .text.ccosh,"ax",@progbits
	.globl ccosh
	.type ccosh,@function
ccosh:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 232
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm1, qword ptr [rdx]
	movsd qword ptr [rbp - 224], xmm1
	movsd xmm0, qword ptr [rdx + 8]
	movsd qword ptr [rbp - 200], xmm0
	movaps xmm0, xmm1
	call make_nan_or_zero
	movaps xmmword ptr [rbp - 256], xmm0
	movsd xmm0, qword ptr [rbp - 200]
	call import_thunk_math_1d8
	movaps xmmword ptr [rbp - 240], xmm0
	movsd xmm0, qword ptr [rbp - 224]
	call compute_sinh_guarded
	movaps xmmword ptr [rbp - 224], xmm0
	movsd xmm0, qword ptr [rbp - 200]
	call import_thunk_math_260
	movapd xmm1, xmmword ptr [rbp - 240]
	unpcklpd xmm1, xmm0
	movapd xmm0, xmmword ptr [rbp - 256]
	unpcklpd xmm0, xmmword ptr [rbp - 224]
	mulpd xmm0, xmm1
	movupd xmmword ptr [rbx], xmm0
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 232
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size ccosh, . - ccosh
.endif

// Complex hyperbolic cosine for floats.
.ifndef FROM_C_ccoshf
	.section .text.ccoshf,"ax",@progbits
	.globl ccoshf
	.type ccoshf,@function
ccoshf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 224
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	movsd qword ptr [rbp - 208], xmm0
	shr rcx, 32
	movd xmm1, ecx
	cvtss2sd xmm1, xmm1
	movsd qword ptr [rbp - 184], xmm1
	call make_nan_or_zero
	movaps xmmword ptr [rbp - 240], xmm0
	movsd xmm0, qword ptr [rbp - 184]
	call import_thunk_math_1d8
	movaps xmmword ptr [rbp - 224], xmm0
	movsd xmm0, qword ptr [rbp - 208]
	call compute_sinh_guarded
	movaps xmmword ptr [rbp - 208], xmm0
	movsd xmm0, qword ptr [rbp - 184]
	call import_thunk_math_260
	movapd xmm1, xmmword ptr [rbp - 224]
	unpcklpd xmm1, xmm0
	movapd xmm0, xmmword ptr [rbp - 240]
	unpcklpd xmm0, xmmword ptr [rbp - 208]
	mulpd xmm0, xmm1
	cvtpd2ps xmm0, xmm0
	movq rax, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 224
	pop rdi
	pop rsi
	pop rbp
	ret
	.size ccoshf, . - ccoshf
.endif

// Complex hyperbolic tangent.
.ifndef FROM_C_ctanh
	.section .text.ctanh,"ax",@progbits
	.globl ctanh
	.type ctanh,@function
ctanh:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm0, qword ptr [rdx]
	movsd xmm1, qword ptr [rdx + 8]
	call compute_complex_hyperbolic_tangent
	movsd qword ptr [rbx], xmm0
	movsd qword ptr [rbx + 8], xmm1
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size ctanh, . - ctanh
.endif

// Complex hyperbolic tangent for floats.
.ifndef FROM_C_ctanhf
	.section .text.ctanhf,"ax",@progbits
	.globl ctanhf
	.type ctanhf,@function
ctanhf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	shr rcx, 32
	movd xmm1, ecx
	cvtss2sd xmm1, xmm1
	call compute_complex_hyperbolic_tangent
	movlhps xmm0, xmm1
	cvtpd2ps xmm0, xmm0
	movq rax, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size ctanhf, . - ctanhf
.endif

// Complex sine.
.ifndef FROM_C_csin
	.section .text.csin,"ax",@progbits
	.globl csin
	.type csin,@function
csin:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 232
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm0, qword ptr [rdx]
	movsd qword ptr [rbp - 200], xmm0
	movsd xmm0, qword ptr [rdx + 8]
	xorps xmm0, xmmword ptr [rip + block_16c180]
	movaps xmmword ptr [rbp - 224], xmm0
	call compute_sinh_guarded
	movaps xmmword ptr [rbp - 256], xmm0
	movsd xmm0, qword ptr [rbp - 200]
	call import_thunk_math_1d8
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmm0, xmmword ptr [rbp - 224]
	call make_nan_or_zero
	movaps xmmword ptr [rbp - 224], xmm0
	movsd xmm0, qword ptr [rbp - 200]
	call import_thunk_math_260
	movapd xmm1, xmmword ptr [rbp - 240]
	xorpd xmm1, xmmword ptr [rip + block_16c180]
	unpcklpd xmm0, xmmword ptr [rbp - 256]
	movapd xmm2, xmmword ptr [rbp - 224]
	unpcklpd xmm2, xmm1
	mulpd xmm2, xmm0
	movupd xmmword ptr [rbx], xmm2
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 232
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size csin, . - csin
.endif

// Complex sine for floats.
.ifndef FROM_C_csinf
	.section .text.csinf,"ax",@progbits
	.globl csinf
	.type csinf,@function
csinf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 224
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	movsd qword ptr [rbp - 184], xmm0
	shr rcx, 32
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	xorps xmm0, xmmword ptr [rip + block_16c180]
	movaps xmmword ptr [rbp - 208], xmm0
	call compute_sinh_guarded
	movaps xmmword ptr [rbp - 240], xmm0
	movsd xmm0, qword ptr [rbp - 184]
	call import_thunk_math_1d8
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmm0, xmmword ptr [rbp - 208]
	call make_nan_or_zero
	movaps xmmword ptr [rbp - 208], xmm0
	movsd xmm0, qword ptr [rbp - 184]
	call import_thunk_math_260
	movapd xmm1, xmmword ptr [rbp - 224]
	xorpd xmm1, xmmword ptr [rip + block_16c180]
	unpcklpd xmm0, xmmword ptr [rbp - 240]
	movapd xmm2, xmmword ptr [rbp - 208]
	unpcklpd xmm2, xmm1
	mulpd xmm2, xmm0
	cvtpd2ps xmm0, xmm2
	movq rax, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 224
	pop rdi
	pop rsi
	pop rbp
	ret
	.size csinf, . - csinf
.endif

// Complex cosine.
.ifndef FROM_C_ccos
	.section .text.ccos,"ax",@progbits
	.globl ccos
	.type ccos,@function
ccos:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 232
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm0, qword ptr [rdx]
	movsd qword ptr [rbp - 200], xmm0
	movsd xmm0, qword ptr [rdx + 8]
	xorps xmm0, xmmword ptr [rip + block_16c180]
	movaps xmmword ptr [rbp - 224], xmm0
	call make_nan_or_zero
	movaps xmmword ptr [rbp - 256], xmm0
	movsd xmm0, qword ptr [rbp - 200]
	call import_thunk_math_1d8
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmm0, xmmword ptr [rbp - 224]
	call compute_sinh_guarded
	movaps xmmword ptr [rbp - 224], xmm0
	movsd xmm0, qword ptr [rbp - 200]
	call import_thunk_math_260
	movapd xmm1, xmmword ptr [rbp - 240]
	unpcklpd xmm1, xmm0
	movapd xmm0, xmmword ptr [rbp - 256]
	unpcklpd xmm0, xmmword ptr [rbp - 224]
	mulpd xmm0, xmm1
	movupd xmmword ptr [rbx], xmm0
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 232
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size ccos, . - ccos
.endif

// Complex cosine for floats.
.ifndef FROM_C_ccosf
	.section .text.ccosf,"ax",@progbits
	.globl ccosf
	.type ccosf,@function
ccosf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 224
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	movsd qword ptr [rbp - 184], xmm0
	shr rcx, 32
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	xorps xmm0, xmmword ptr [rip + block_16c180]
	movaps xmmword ptr [rbp - 208], xmm0
	call make_nan_or_zero
	movaps xmmword ptr [rbp - 240], xmm0
	movsd xmm0, qword ptr [rbp - 184]
	call import_thunk_math_1d8
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmm0, xmmword ptr [rbp - 208]
	call compute_sinh_guarded
	movaps xmmword ptr [rbp - 208], xmm0
	movsd xmm0, qword ptr [rbp - 184]
	call import_thunk_math_260
	movapd xmm1, xmmword ptr [rbp - 224]
	unpcklpd xmm1, xmm0
	movapd xmm0, xmmword ptr [rbp - 240]
	unpcklpd xmm0, xmmword ptr [rbp - 208]
	mulpd xmm0, xmm1
	cvtpd2ps xmm0, xmm0
	movq rax, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 224
	pop rdi
	pop rsi
	pop rbp
	ret
	.size ccosf, . - ccosf
.endif

// Complex tangent.
.ifndef FROM_C_ctan
	.section .text.ctan,"ax",@progbits
	.globl ctan
	.type ctan,@function
ctan:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm1, qword ptr [rdx]
	movsd xmm0, qword ptr [rdx + 8]
	xorps xmm0, xmmword ptr [rip + block_16c180]
	call compute_complex_hyperbolic_tangent
	xorps xmm0, xmmword ptr [rip + block_16c180]
	movsd qword ptr [rbx], xmm1
	movlps qword ptr [rbx + 8], xmm0
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size ctan, . - ctan
.endif

// Complex tangent for floats.
.ifndef FROM_C_ctanf
	.section .text.ctanf,"ax",@progbits
	.globl ctanf
	.type ctanf,@function
ctanf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm1, xmm0
	shr rcx, 32
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	xorps xmm0, xmmword ptr [rip + block_16c180]
	call compute_complex_hyperbolic_tangent
	cvtsd2ss xmm1, xmm1
	cvtsd2ss xmm0, xmm0
	xorps xmm0, xmmword ptr [rip + block_16c1e0]
	unpcklps xmm1, xmm0
	movq rax, xmm1
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size ctanf, . - ctanf
.endif

// Complex inverse hyperbolic sine.
.ifndef FROM_C_casinh
	.section .text.casinh,"ax",@progbits
	.globl casinh
	.type casinh,@function
casinh:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm0, qword ptr [rdx]
	movsd xmm1, qword ptr [rdx + 8]
	call compute_complex_inverse_sinh
	movsd qword ptr [rbx], xmm0
	movsd qword ptr [rbx + 8], xmm1
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size casinh, . - casinh
.endif

// Complex inverse hyperbolic sine for floats.
.ifndef FROM_C_casinhf
	.section .text.casinhf,"ax",@progbits
	.globl casinhf
	.type casinhf,@function
casinhf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	shr rcx, 32
	movd xmm1, ecx
	cvtss2sd xmm1, xmm1
	call compute_complex_inverse_sinh
	movlhps xmm0, xmm1
	cvtpd2ps xmm0, xmm0
	movq rax, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size casinhf, . - casinhf
.endif

// Complex inverse hyperbolic cosine.
.ifndef FROM_C_cacosh
	.section .text.cacosh,"ax",@progbits
	.globl cacosh
	.type cacosh,@function
cacosh:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm0, qword ptr [rdx]
	movsd xmm1, qword ptr [rdx + 8]
	call compute_complex_inverse_cosh
	movsd qword ptr [rbx], xmm0
	movsd qword ptr [rbx + 8], xmm1
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size cacosh, . - cacosh
.endif

// Complex inverse hyperbolic cosine for floats.
.ifndef FROM_C_cacoshf
	.section .text.cacoshf,"ax",@progbits
	.globl cacoshf
	.type cacoshf,@function
cacoshf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	shr rcx, 32
	movd xmm1, ecx
	cvtss2sd xmm1, xmm1
	call compute_complex_inverse_cosh
	movlhps xmm0, xmm1
	cvtpd2ps xmm0, xmm0
	movq rax, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size cacoshf, . - cacoshf
.endif

// Complex inverse hyperbolic tangent.
.ifndef FROM_C_catanh
	.section .text.catanh,"ax",@progbits
	.globl catanh
	.type catanh,@function
catanh:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm0, qword ptr [rdx]
	movsd xmm1, qword ptr [rdx + 8]
	call compute_complex_inverse_tanh
	movsd qword ptr [rbx], xmm0
	movsd qword ptr [rbx + 8], xmm1
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size catanh, . - catanh
.endif

// Complex inverse hyperbolic tangent for floats.
.ifndef FROM_C_catanhf
	.section .text.catanhf,"ax",@progbits
	.globl catanhf
	.type catanhf,@function
catanhf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	shr rcx, 32
	movd xmm1, ecx
	cvtss2sd xmm1, xmm1
	call compute_complex_inverse_tanh
	movlhps xmm0, xmm1
	cvtpd2ps xmm0, xmm0
	movq rax, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size catanhf, . - catanhf
.endif

// Complex inverse sine.
.ifndef FROM_C_casin
	.section .text.casin,"ax",@progbits
	.globl casin
	.type casin,@function
casin:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm1, qword ptr [rdx]
	movsd xmm0, qword ptr [rdx + 8]
	xorps xmm0, xmmword ptr [rip + block_16c180]
	call compute_complex_inverse_sinh
	xorps xmm0, xmmword ptr [rip + block_16c180]
	movsd qword ptr [rbx], xmm1
	movlps qword ptr [rbx + 8], xmm0
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size casin, . - casin
.endif

// Complex inverse sine for floats.
.ifndef FROM_C_casinf
	.section .text.casinf,"ax",@progbits
	.globl casinf
	.type casinf,@function
casinf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm1, xmm0
	shr rcx, 32
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	xorps xmm0, xmmword ptr [rip + block_16c180]
	call compute_complex_inverse_sinh
	cvtsd2ss xmm1, xmm1
	cvtsd2ss xmm0, xmm0
	xorps xmm0, xmmword ptr [rip + block_16c1e0]
	unpcklps xmm1, xmm0
	movq rax, xmm1
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size casinf, . - casinf
.endif

// Complex inverse cosine.
.ifndef FROM_C_cacos
	.section .text.cacos,"ax",@progbits
	.globl cacos
	.type cacos,@function
cacos:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm1, qword ptr [rdx]
	movsd xmm0, qword ptr [rdx + 8]
	xorps xmm0, xmmword ptr [rip + block_16c180]
	call compute_complex_inverse_sinh
	movsd xmm2, qword ptr [rip + math_long_16d308]
	subsd xmm2, xmm1
	movsd qword ptr [rbx], xmm2
	movsd qword ptr [rbx + 8], xmm0
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size cacos, . - cacos
.endif

// Complex inverse cosine for floats.
.ifndef FROM_C_cacosf
	.section .text.cacosf,"ax",@progbits
	.globl cacosf
	.type cacosf,@function
cacosf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm1, xmm0
	shr rcx, 32
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	xorps xmm0, xmmword ptr [rip + block_16c180]
	call compute_complex_inverse_sinh
	movsd xmm2, qword ptr [rip + math_long_16d308]
	subsd xmm2, xmm1
	unpcklpd xmm2, xmm0
	cvtpd2ps xmm0, xmm2
	movq rax, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size cacosf, . - cacosf
.endif

// Complex inverse tangent.
.ifndef FROM_C_catan
	.section .text.catan,"ax",@progbits
	.globl catan
	.type catan,@function
catan:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm1, qword ptr [rdx]
	movsd xmm0, qword ptr [rdx + 8]
	xorps xmm0, xmmword ptr [rip + block_16c180]
	call compute_complex_inverse_tanh
	xorps xmm0, xmmword ptr [rip + block_16c180]
	movsd qword ptr [rbx], xmm1
	movlps qword ptr [rbx + 8], xmm0
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size catan, . - catan
.endif

// Complex inverse tangent for floats.
.ifndef FROM_C_catanf
	.section .text.catanf,"ax",@progbits
	.globl catanf
	.type catanf,@function
catanf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm1, xmm0
	shr rcx, 32
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	xorps xmm0, xmmword ptr [rip + block_16c180]
	call compute_complex_inverse_tanh
	cvtsd2ss xmm1, xmm1
	cvtsd2ss xmm0, xmm0
	xorps xmm0, xmmword ptr [rip + block_16c1e0]
	unpcklps xmm1, xmm0
	movq rax, xmm1
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size catanf, . - catanf
.endif

// Projects a complex number onto the Riemann sphere.
.ifndef FROM_C_cproj
	.section .text.cproj,"ax",@progbits
	.globl cproj
	.type cproj,@function
cproj:
	push rbp
	mov rbp, rsp
	movupd xmm0, xmmword ptr [rdx]
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	andpd xmm1, xmm0
	cmpeqpd xmm1, xmmword ptr [rip + math_block_16c0d0]
	mov rax, rcx
	movmskpd ecx, xmm1
	movsd xmm1, qword ptr [rdx + 8]
	test ecx, ecx
	je .Lb17b4
	andps xmm1, xmmword ptr [rip + block_16c180]
	movsd xmm0, qword ptr [rip + long_16d0d0]
.Lb17b4:
	movsd qword ptr [rax], xmm0
	movsd qword ptr [rax + 8], xmm1
	pop rbp
	ret
	.size cproj, . - cproj
.endif

// Float form of the complex projection.
.ifndef FROM_C_cprojf
	.section .text.cprojf,"ax",@progbits
	.globl cprojf
	.type cprojf,@function
cprojf:
	push rbp
	mov rbp, rsp
	movd xmm2, ecx
	shr rcx, 32
	movd xmm0, ecx
	cvtss2sd xmm3, xmm0
	movdqa xmm4, xmmword ptr [rip + block_16bde0]
	pand xmm4, xmm2
	movss xmm1, dword ptr [rip + int_16c7dc]
	ucomiss xmm4, xmm1
	andps xmm3, xmmword ptr [rip + block_16b0e0]
	setae al
	ucomisd xmm3, qword ptr [rip + long_16d0d0]
	setae cl
	or cl, al
	test cl, cl
	jne .Lb1809
	movdqa xmm1, xmm2
.Lb1809:
	je .Lb1812
	andps xmm0, xmmword ptr [rip + block_16c1e0]
.Lb1812:
	insertps xmm1, xmm0, 16
	movq rax, xmm1
	pop rbp
	ret
	.size cprojf, . - cprojf
.endif

// Complex conjugate.
.ifndef FROM_C_conj
	.section .text.conj,"ax",@progbits
	.globl conj
	.type conj,@function
conj:
	push rbp
	mov rbp, rsp
	mov rax, rcx
	movsd xmm0, qword ptr [rdx + 8]
	xorps xmm0, xmmword ptr [rip + block_16c180]
	movsd xmm1, qword ptr [rdx]
	movsd qword ptr [rcx], xmm1
	movlps qword ptr [rcx + 8], xmm0
	pop rbp
	ret
	.size conj, . - conj
.endif

// Complex conjugate for floats.
.ifndef FROM_C_conjf
	.section .text.conjf,"ax",@progbits
	.globl conjf
	.type conjf,@function
conjf:
	push rbp
	mov rbp, rsp
	movq xmm0, rcx
	shr rcx, 32
	add ecx, 2147483648
	movd xmm1, ecx
	insertps xmm0, xmm1, 16
	movq rax, xmm0
	pop rbp
	ret
	.size conjf, . - conjf
.endif

// Complex power.
.ifndef FROM_C_cpow
	.section .text.cpow,"ax",@progbits
	.globl cpow
	.type cpow,@function
cpow:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movsd xmm0, qword ptr [rdx]
	movsd xmm1, qword ptr [rdx + 8]
	movsd xmm2, qword ptr [r8]
	movsd xmm3, qword ptr [r8 + 8]
	call compute_complex_power
	movsd qword ptr [rbx], xmm0
	movsd qword ptr [rbx + 8], xmm1
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size cpow, . - cpow
.endif

// Complex power for floats.
.ifndef FROM_C_cpowf
	.section .text.cpowf,"ax",@progbits
	.globl cpowf
	.type cpowf,@function
cpowf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	shr rcx, 32
	movd xmm1, ecx
	cvtss2sd xmm1, xmm1
	movd xmm2, edx
	cvtss2sd xmm2, xmm2
	shr rdx, 32
	movd xmm3, edx
	cvtss2sd xmm3, xmm3
	call compute_complex_power
	movlhps xmm0, xmm1
	cvtpd2ps xmm0, xmm0
	movq rax, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size cpowf, . - cpowf
.endif

// Complex magnitude.
.ifndef FROM_C_cabs
	.section .text.cabs,"ax",@progbits
	.globl cabs
	.type cabs,@function
cabs:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movsd xmm0, qword ptr [rcx]
	movsd xmm1, qword ptr [rcx + 8]
	call hypot
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size cabs, . - cabs
.endif

// Complex magnitude for floats.
.ifndef FROM_C_cabsf
	.section .text.cabsf,"ax",@progbits
	.globl cabsf
	.type cabsf,@function
cabsf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	shr rcx, 32
	movd xmm1, ecx
	cvtss2sd xmm1, xmm1
	call hypot
	cvtsd2ss xmm0, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size cabsf, . - cabsf
.endif

// Complex angle.
.ifndef FROM_C_carg
	.section .text.carg,"ax",@progbits
	.globl carg
	.type carg,@function
carg:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movsd xmm1, qword ptr [rcx]
	movsd xmm0, qword ptr [rcx + 8]
	call import_thunk_math_1c0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size carg, . - carg
.endif

// Complex angle for floats.
.ifndef FROM_C_cargf
	.section .text.cargf,"ax",@progbits
	.globl cargf
	.type cargf,@function
cargf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movd xmm0, ecx
	cvtss2sd xmm1, xmm0
	shr rcx, 32
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	call import_thunk_math_1c0
	cvtsd2ss xmm0, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size cargf, . - cargf
.endif

// Real part of a complex number.
.ifndef FROM_C_creal
	.section .text.creal,"ax",@progbits
	.globl creal
	.type creal,@function
creal:
	push rbp
	mov rbp, rsp
	movsd xmm0, qword ptr [rcx]
	pop rbp
	ret
	.size creal, . - creal
.endif

// Real part of a float complex number.
.ifndef FROM_C_crealf
	.section .text.crealf,"ax",@progbits
	.globl crealf
	.type crealf,@function
crealf:
	push rbp
	mov rbp, rsp
	movd xmm0, ecx
	pop rbp
	ret
	.size crealf, . - crealf
.endif

// Imaginary part of a complex number.
.ifndef FROM_C_cimag
	.section .text.cimag,"ax",@progbits
	.globl cimag
	.type cimag,@function
cimag:
	push rbp
	mov rbp, rsp
	movsd xmm0, qword ptr [rcx + 8]
	pop rbp
	ret
	.size cimag, . - cimag
.endif

// Imaginary part of a float complex number.
.ifndef FROM_C_cimagf
	.section .text.cimagf,"ax",@progbits
	.globl cimagf
	.type cimagf,@function
cimagf:
	push rbp
	mov rbp, rsp
	shr rcx, 32
	movd xmm0, ecx
	pop rbp
	ret
	.size cimagf, . - cimagf
.endif

// Squared magnitude.
.ifndef FROM_C_norm
	.section .text.norm,"ax",@progbits
	.globl norm
	.type norm,@function
norm:
	push rbp
	mov rbp, rsp
	movsd xmm0, qword ptr [rcx]
	movsd xmm1, qword ptr [rcx + 8]
	mulsd xmm1, xmm1
	mulsd xmm0, xmm0
	addsd xmm0, xmm1
	pop rbp
	ret
	.size norm, . - norm
.endif

// Squared magnitude for floats.
.ifndef FROM_C_normf
	.section .text.normf,"ax",@progbits
	.globl normf
	.type normf,@function
normf:
	push rbp
	mov rbp, rsp
	movd xmm0, ecx
	cvtss2sd xmm0, xmm0
	shr rcx, 32
	movd xmm1, ecx
	cvtss2sd xmm1, xmm1
	mulsd xmm1, xmm1
	mulsd xmm0, xmm0
	addsd xmm0, xmm1
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size normf, . - normf
.endif

// Magnitude of a complex record.
.ifndef FROM_C__cabs
	.section .text._cabs,"ax",@progbits
	.globl _cabs
	.type _cabs,@function
_cabs:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movsd xmm0, qword ptr [rcx]
	movsd xmm1, qword ptr [rcx + 8]
	call hypot
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size _cabs, . - _cabs
.endif

// Builds a complex number from two doubles.
.ifndef FROM_C__Cbuild
	.section .text._Cbuild,"ax",@progbits
	.globl _Cbuild
	.type _Cbuild,@function
_Cbuild:
	push rbp
	mov rbp, rsp
	mov rax, rcx
	movsd qword ptr [rcx], xmm1
	movsd qword ptr [rcx + 8], xmm2
	pop rbp
	ret
	.size _Cbuild, . - _Cbuild
.endif

// Builds a float complex number.
.ifndef FROM_C__FCbuild
	.section .text._FCbuild,"ax",@progbits
	.globl _FCbuild
	.type _FCbuild,@function
_FCbuild:
	push rbp
	mov rbp, rsp
	movd eax, xmm0
	movd ecx, xmm1
	shl rcx, 32
	or rax, rcx
	pop rbp
	ret
	.size _FCbuild, . - _FCbuild
.endif

// Multiplies two complex numbers.
.ifndef FROM_C__Cmulcc
	.section .text._Cmulcc,"ax",@progbits
	.globl _Cmulcc
	.type _Cmulcc,@function
_Cmulcc:
	push rbp
	mov rbp, rsp
	mov rax, rcx
	movsd xmm0, qword ptr [rdx + 8]
	movapd xmm1, xmmword ptr [rip + block_16c180]
	xorpd xmm1, xmm0
	movupd xmm2, xmmword ptr [r8]
	unpcklpd xmm1, xmm0
	movddup xmm0, qword ptr [rdx]
	mulpd xmm0, xmm2
	shufpd xmm2, xmm2, 1
	mulpd xmm2, xmm1
	addpd xmm0, xmm2
	movupd xmmword ptr [rcx], xmm0
	pop rbp
	ret
	.size _Cmulcc, . - _Cmulcc
.endif

// Multiplies two float complex numbers.
.ifndef FROM_C__FCmulcc
	.section .text._FCmulcc,"ax",@progbits
	.globl _FCmulcc
	.type _FCmulcc,@function
_FCmulcc:
	push rbp
	mov rbp, rsp
	movd xmm0, ecx
	shr rcx, 32
	movd xmm1, ecx
	movd xmm2, edx
	shr rdx, 32
	movd xmm3, edx
	movdqa xmm4, xmm1
	mulss xmm4, xmm3
	movdqa xmm5, xmm0
	mulss xmm5, xmm2
	subss xmm5, xmm4
	mulss xmm1, xmm2
	mulss xmm0, xmm3
	addss xmm0, xmm1
	movd eax, xmm5
	movd ecx, xmm0
	shl rcx, 32
	or rax, rcx
	pop rbp
	ret
	.size _FCmulcc, . - _FCmulcc
.endif

// Multiplies a complex number by a real.
.ifndef FROM_C__Cmulcr
	.section .text._Cmulcr,"ax",@progbits
	.globl _Cmulcr
	.type _Cmulcr,@function
_Cmulcr:
	push rbp
	mov rbp, rsp
	mov rax, rcx
	movupd xmm0, xmmword ptr [rdx]
	movddup xmm1, xmm2
	mulpd xmm1, xmm0
	movupd xmmword ptr [rcx], xmm1
	pop rbp
	ret
	.size _Cmulcr, . - _Cmulcr
.endif

// Multiplies a float complex number by a real.
.ifndef FROM_C__FCmulcr
	.section .text._FCmulcr,"ax",@progbits
	.globl _FCmulcr
	.type _FCmulcr,@function
_FCmulcr:
	push rbp
	mov rbp, rsp
	movd xmm0, ecx
	shr rcx, 32
	movd xmm2, ecx
	mulss xmm0, xmm1
	mulss xmm2, xmm1
	movd eax, xmm0
	movd ecx, xmm2
	shl rcx, 32
	or rax, rcx
	pop rbp
	ret
	int3
	lea rax, [rip + _j0]
	jmp inside_434d7
	lea rax, [rip + _j1]
	jmp inside_434d7
	.size _FCmulcr, . - _FCmulcr
.endif

// Bessel function of the first kind of order n.
.ifndef FROM_C__jn
	.section .text._jn,"ax",@progbits
	.globl _jn
	.type _jn,@function
_jn:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movaps xmm0, xmm1
	mov edi, ecx
	call compute_bessel_first_kind
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	lea rax, [rip + _y0]
	jmp inside_434d7
	lea rax, [rip + _y1]
	jmp inside_434d7
	.size _jn, . - _jn
.endif

// Bessel function of the second kind of order n.
.ifndef FROM_C__yn
	.section .text._yn,"ax",@progbits
	.globl _yn
	.type _yn,@function
_yn:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movaps xmm0, xmm1
	mov edi, ecx
	call compute_bessel_second_kind
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size _yn, . - _yn
.endif

// Scales a double by a power of two and classifies it.
.ifndef FROM_C__dscale
	.section .text._dscale,"ax",@progbits
	.globl _dscale
	.type _dscale,@function
_dscale:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov edi, edx
	mov rbx, rcx
	movsd xmm0, qword ptr [rcx]
	call ldexp
	movsd qword ptr [rbx], xmm0
	ucomisd xmm0, xmm0
	jp .Lb209f
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	andpd xmm1, xmm0
	mov ax, 1
	ucomisd xmm1, qword ptr [rip + long_16d0d0]
	jae .Lb2057
	xorpd xmm2, xmm2
	ucomisd xmm0, xmm2
	jne .Lb2044
	jp .Lb2044
	xor eax, eax
	jmp .Lb2057
.Lb2044:
	movsd xmm0, qword ptr [rip + math_long_16d0e8]
	xor eax, eax
	ucomisd xmm0, xmm1
	seta al
	not eax
.Lb2057:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
.Lb209f:
	mov ax, 2
	jmp .Lb2057
	int3
	.size _dscale, . - _dscale
.endif

// Scales a float by a power of two and classifies it.
.ifndef FROM_C__fdscale
	.section .text._fdscale,"ax",@progbits
	.globl _fdscale
	.type _fdscale,@function
_fdscale:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov edi, edx
	mov rbx, rcx
	cvtss2sd xmm0, dword ptr [rcx]
	call ldexp
	cvtsd2ss xmm0, xmm0
	movss dword ptr [rbx], xmm0
	ucomiss xmm0, xmm0
	jp .Lb2196
	movaps xmm1, xmmword ptr [rip + block_16bde0]
	andps xmm1, xmm0
	mov ax, 1
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	jae .Lb214e
	xorps xmm2, xmm2
	ucomiss xmm0, xmm2
	jne .Lb2134
	jp .Lb2134
	xor eax, eax
	jmp .Lb214e
.Lb2134:
	xorps xmm0, xmm0
	cvtss2sd xmm0, xmm1
	movsd xmm1, qword ptr [rip + math_long_16d068]
	xor eax, eax
	ucomisd xmm1, xmm0
	seta al
	not eax
.Lb214e:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
.Lb2196:
	mov ax, 2
	jmp .Lb214e
	.size _fdscale, . - _fdscale
.endif

// Multiplies by a factor, scales by a power of two and classifies.
.ifndef FROM_C__dexp
	.section .text._dexp,"ax",@progbits
	.globl _dexp
	.type _dexp,@function
_dexp:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 176
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov ebx, r8d
	movsd qword ptr [rbp - 200], xmm1
	mov r14, rcx
	movsd xmm0, qword ptr [rcx]
	call import_thunk_math_1e8
	mulsd xmm0, qword ptr [rbp - 200]
	mov edi, ebx
	call ldexp
	movsd qword ptr [r14], xmm0
	ucomisd xmm0, xmm0
	jp .Lb22a4
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	andpd xmm1, xmm0
	mov ax, 1
	ucomisd xmm1, qword ptr [rip + long_16d0d0]
	jae .Lb225a
	xorpd xmm2, xmm2
	ucomisd xmm0, xmm2
	jne .Lb2247
	jp .Lb2247
	xor eax, eax
	jmp .Lb225a
.Lb2247:
	movsd xmm0, qword ptr [rip + math_long_16d0e8]
	xor eax, eax
	ucomisd xmm0, xmm1
	seta al
	not eax
.Lb225a:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
.Lb22a4:
	mov ax, 2
	jmp .Lb225a
	.size _dexp, . - _dexp
.endif

// Float form of the scaled multiply.
.ifndef FROM_C__fdexp
	.section .text._fdexp,"ax",@progbits
	.globl _fdexp
	.type _fdexp,@function
_fdexp:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 176
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov ebx, r8d
	movss dword ptr [rbp - 196], xmm1
	mov r14, rcx
	cvtss2sd xmm0, dword ptr [rcx]
	call import_thunk_math_1e8
	xorps xmm1, xmm1
	cvtss2sd xmm1, dword ptr [rbp - 196]
	mulsd xmm0, xmm1
	mov edi, ebx
	call ldexp
	cvtsd2ss xmm0, xmm0
	movss dword ptr [r14], xmm0
	ucomiss xmm0, xmm0
	jp .Lb23be
	movaps xmm1, xmmword ptr [rip + block_16bde0]
	andps xmm1, xmm0
	mov ax, 1
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	jae .Lb2374
	xorps xmm2, xmm2
	ucomiss xmm0, xmm2
	jne .Lb235a
	jp .Lb235a
	xor eax, eax
	jmp .Lb2374
.Lb235a:
	xorps xmm0, xmm0
	cvtss2sd xmm0, xmm1
	movsd xmm1, qword ptr [rip + math_long_16d068]
	xor eax, eax
	ucomisd xmm1, xmm0
	seta al
	not eax
.Lb2374:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
.Lb23be:
	mov ax, 2
	jmp .Lb2374
	.size _fdexp, . - _fdexp
.endif

// Logarithm helper with a base choice.
.ifndef FROM_C__dlog
	.section .text._dlog,"ax",@progbits
	.globl _dlog
	.type _dlog,@function
_dlog:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	test edx, edx
	je .Lb2415
	call fmod_by_constant
	jmp .Lb241a
.Lb2415:
	call import_thunk_math_220
.Lb241a:
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size _dlog, . - _dlog
.endif

// Float logarithm helper with a base choice.
.ifndef FROM_C__fdlog
	.section .text._fdlog,"ax",@progbits
	.globl _fdlog
	.type _fdlog,@function
_fdlog:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	cvtss2sd xmm0, xmm0
	test edx, edx
	je .Lb24b3
	call fmod_by_constant
	jmp .Lb24b8
.Lb24b3:
	call import_thunk_math_220
.Lb24b8:
	cvtsd2ss xmm0, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size _fdlog, . - _fdlog
.endif

// Evaluates a polynomial in double.
.ifndef FROM_C__dpoly
	.section .text._dpoly,"ax",@progbits
	.globl _dpoly
	.type _dpoly,@function
_dpoly:
	push rbp
	mov rbp, rsp
	movapd xmm1, xmm0
	movsd xmm0, qword ptr [rdx]
	test r8d, r8d
	jle .Lb252a
	inc r8d
	mov eax, 1
.Lb2519:
	mulsd xmm0, xmm1
	addsd xmm0, qword ptr [rdx + 8*rax]
	inc rax
	cmp r8, rax
	jne .Lb2519
.Lb252a:
	pop rbp
	ret
	.size _dpoly, . - _dpoly
.endif

// Evaluates a polynomial in float.
.ifndef FROM_C__fdpoly
	.section .text._fdpoly,"ax",@progbits
	.globl _fdpoly
	.type _fdpoly,@function
_fdpoly:
	push rbp
	mov rbp, rsp
	movaps xmm1, xmm0
	movss xmm0, dword ptr [rdx]
	test r8d, r8d
	jle .Lb2555
	inc r8d
	mov eax, 1
.Lb2544:
	mulss xmm0, xmm1
	addss xmm0, dword ptr [rdx + 4*rax]
	inc rax
	cmp r8, rax
	jne .Lb2544
.Lb2555:
	pop rbp
	ret
	int3
	.size _fdpoly, . - _fdpoly
.endif

// Returns sine or cosine by quadrant.
.ifndef FROM_C__dsin
	.section .text._dsin,"ax",@progbits
	.globl _dsin
	.type _dsin,@function
_dsin:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov ebx, edx
	test bl, 1
	jne .Lb25b0
	call import_thunk_math_260
	jmp .Lb25b5
.Lb25b0:
	call import_thunk_math_1d8
.Lb25b5:
	test bl, 2
	je .Lb25c1
	xorps xmm0, xmmword ptr [rip + block_16c180]
.Lb25c1:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	int3
	.size _dsin, . - _dsin
.endif

// Float form of the quadrant sine.
.ifndef FROM_C__fdsin
	.section .text._fdsin,"ax",@progbits
	.globl _fdsin
	.type _fdsin,@function
_fdsin:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov ebx, edx
	cvtss2sd xmm0, xmm0
	test bl, 1
	jne .Lb2666
	call import_thunk_math_260
	jmp .Lb266b
.Lb2666:
	call import_thunk_math_1d8
.Lb266b:
	test bl, 2
	je .Lb2677
	xorps xmm0, xmmword ptr [rip + block_16c180]
.Lb2677:
	cvtsd2ss xmm0, xmm0
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	int3
	.size _fdsin, . - _fdsin
.endif

// Splits a double into fraction and exponent.
.ifndef FROM_C__dunscale
	.section .text._dunscale,"ax",@progbits
	.globl _dunscale
	.type _dunscale,@function
_dunscale:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 176
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movaps xmmword ptr [rbp - 208], xmm6
	mov rbx, rcx
	mov dword ptr [rbp - 212], 0
	movsd xmm0, qword ptr [rdx]
	ucomisd xmm0, xmm0
	jp .Lb27ed
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	andpd xmm1, xmm0
	ucomisd xmm1, qword ptr [rip + long_16d0d0]
	jb .Lb2751
	mov r14w, 1
.Lb274d:
	xor eax, eax
	jmp .Lb2796
.Lb2751:
	xorpd xmm2, xmm2
	ucomisd xmm0, xmm2
	jne .Lb2764
	jp .Lb2764
	xor eax, eax
	xor r14d, r14d
	jmp .Lb2796
.Lb2764:
	mov r15, rdx
	movsd xmm2, qword ptr [rip + math_long_16d0e8]
	xor r14d, r14d
	ucomisd xmm2, xmm1
	seta r14b
	not r14d
	lea r12, [rbp - 212]
	mov rdi, r12
	call frexp_or_zero
	movsd qword ptr [r15], xmm0
	movzx eax, word ptr [r12]
.Lb2796:
	mov word ptr [rbx], ax
	mov eax, r14d
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm7, xmmword ptr [rbp - 192]
	movaps xmm8, xmmword ptr [rbp - 176]
	movaps xmm9, xmmword ptr [rbp - 160]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm11, xmmword ptr [rbp - 128]
	movaps xmm12, xmmword ptr [rbp - 112]
	movaps xmm13, xmmword ptr [rbp - 96]
	movaps xmm14, xmmword ptr [rbp - 80]
	movaps xmm15, xmmword ptr [rbp - 64]
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lb27ed:
	mov r14w, 2
	jmp .Lb274d
	int3
	.size _dunscale, . - _dunscale
.endif

// Splits a float into fraction and exponent.
.ifndef FROM_C__fdunscale
	.section .text._fdunscale,"ax",@progbits
	.globl _fdunscale
	.type _fdunscale,@function
_fdunscale:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 176
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movaps xmmword ptr [rbp - 208], xmm6
	mov rbx, rcx
	mov dword ptr [rbp - 212], 0
	movss xmm0, dword ptr [rdx]
	ucomiss xmm0, xmm0
	jp .Lb2927
	movaps xmm1, xmmword ptr [rip + block_16bde0]
	andps xmm1, xmm0
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	jb .Lb2881
	mov r14w, 1
.Lb287d:
	xor eax, eax
	jmp .Lb28d0
.Lb2881:
	xorps xmm2, xmm2
	ucomiss xmm0, xmm2
	jne .Lb2892
	jp .Lb2892
	xor eax, eax
	xor r14d, r14d
	jmp .Lb28d0
.Lb2892:
	mov r15, rdx
	cvtss2sd xmm1, xmm1
	movsd xmm2, qword ptr [rip + math_long_16d068]
	xor r14d, r14d
	ucomisd xmm2, xmm1
	seta r14b
	not r14d
	cvtss2sd xmm0, xmm0
	lea r12, [rbp - 212]
	mov rdi, r12
	call frexp_or_zero
	cvtsd2ss xmm0, xmm0
	movss dword ptr [r15], xmm0
	movzx eax, word ptr [r12]
.Lb28d0:
	mov word ptr [rbx], ax
	mov eax, r14d
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm7, xmmword ptr [rbp - 192]
	movaps xmm8, xmmword ptr [rbp - 176]
	movaps xmm9, xmmword ptr [rbp - 160]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm11, xmmword ptr [rbp - 128]
	movaps xmm12, xmmword ptr [rbp - 112]
	movaps xmm13, xmmword ptr [rbp - 96]
	movaps xmm14, xmmword ptr [rbp - 80]
	movaps xmm15, xmmword ptr [rbp - 64]
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lb2927:
	mov r14w, 2
	jmp .Lb287d
	int3
	movsd xmm0, qword ptr [rcx]
	ucomisd xmm0, xmm0
	jp inside_b2a7a
	.size _fdunscale, . - _fdunscale
.endif

// Unsure: rounds a scaled double to its integer part and reports a remaining fraction.
.ifndef FROM_C_split_double_integer_part
	.section .text.split_double_integer_part,"ax",@progbits
	.globl split_double_integer_part
	.type split_double_integer_part,@function
split_double_integer_part:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 176
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movq rax, xmm0
	btr rax, 63
	movabs rcx, 9218868437227405312
	cmp rax, rcx
	sete cl
	test rax, rax
	sete al
	or al, cl
	je .Lb29e5
	movapd xmm2, xmmword ptr [rip + block_16b0e0]
	andpd xmm2, xmm0
	mov ax, 1
	ucomisd xmm2, qword ptr [rip + long_16d0d0]
	jae .Lb2a1b
	xorpd xmm1, xmm1
	ucomisd xmm0, xmm1
	jne .Lb2a65
	jp .Lb2a65
	xor eax, eax
	jmp .Lb2a1b
.Lb29e5:
	movsx r14d, dx
	mov edi, r14d
	movaps xmmword ptr [rbp - 208], xmm0
	call ldexp
	roundsd xmm0, xmm0, 11
	neg r14d
	mov edi, r14d
	call ldexp
	movsd qword ptr [rbx], xmm0
	cmpneqsd xmm0, qword ptr [rbp - 208]
	movq rax, xmm0
.Lb2a1b:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
.Lb2a65:
	movsd xmm1, qword ptr [rip + math_long_16d0e8]
	xor eax, eax
	ucomisd xmm1, xmm2
	seta al
	not eax
	jmp .Lb2a1b
	.globl inside_b2a7a
inside_b2a7a:
	mov ax, 2
	ret
	int3
	movss xmm2, dword ptr [rcx]
	ucomiss xmm2, xmm2
	jp inside_b2bc6
	.size split_double_integer_part, . - split_double_integer_part
.endif

// Unsure: float form of the integer part split.
.ifndef FROM_C_split_float_integer_part
	.section .text.split_float_integer_part,"ax",@progbits
	.globl split_float_integer_part
	.type split_float_integer_part,@function
split_float_integer_part:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 176
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rcx
	movd eax, xmm2
	and eax, 2147483647
	cmp eax, 2139095040
	sete cl
	test eax, eax
	sete al
	or al, cl
	je .Lb2b23
	movaps xmm0, xmmword ptr [rip + block_16bde0]
	andps xmm0, xmm2
	mov ax, 1
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	jae .Lb2b63
	xorps xmm1, xmm1
	ucomiss xmm2, xmm1
	jne .Lb2bad
	jp .Lb2bad
	xor eax, eax
	jmp .Lb2b63
.Lb2b23:
	cvtss2sd xmm0, xmm2
	movsx r14d, dx
	mov edi, r14d
	movaps xmmword ptr [rbp - 208], xmm2
	call ldexp
	roundsd xmm0, xmm0, 11
	neg r14d
	mov edi, r14d
	call ldexp
	cvtsd2ss xmm0, xmm0
	movss dword ptr [rbx], xmm0
	movaps xmm1, xmmword ptr [rbp - 208]
	cmpneqss xmm1, xmm0
	movd eax, xmm1
.Lb2b63:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
.Lb2bad:
	cvtss2sd xmm0, xmm0
	movsd xmm1, qword ptr [rip + math_long_16d068]
	xor eax, eax
	ucomisd xmm1, xmm0
	seta al
	not eax
	jmp .Lb2b63
	.globl inside_b2bc6
inside_b2bc6:
	mov ax, 2
	ret
	int3
	.size split_float_integer_part, . - split_float_integer_part
.endif

// Normalizes a double and returns its exponent.
.ifndef FROM_C__dnorm
	.section .text._dnorm,"ax",@progbits
	.globl _dnorm
	.type _dnorm,@function
_dnorm:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 176
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov dword ptr [rbp - 196], 0
	movsd xmm0, qword ptr [rcx]
	ucomisd xmm0, xmm0
	jp .Lb2c53
	mov rbx, rcx
	movq rax, xmm0
	btr rax, 63
	movabs rcx, 9218868437227405312
	cmp rax, rcx
	sete cl
	test rax, rax
	sete al
	or al, cl
	je .Lb2c57
.Lb2c53:
	xor eax, eax
	jmp .Lb2c6e
.Lb2c57:
	lea r14, [rbp - 196]
	mov rdi, r14
	call frexp_or_zero
	movsd qword ptr [rbx], xmm0
	movzx eax, word ptr [r14]
.Lb2c6e:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size _dnorm, . - _dnorm
.endif

// Normalizes a float and returns its exponent.
.ifndef FROM_C__fdnorm
	.section .text._fdnorm,"ax",@progbits
	.globl _fdnorm
	.type _fdnorm,@function
_fdnorm:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 176
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov dword ptr [rbp - 196], 0
	movss xmm0, dword ptr [rcx]
	ucomiss xmm0, xmm0
	jp .Lb2d34
	mov rbx, rcx
	movd eax, xmm0
	and eax, 2147483647
	cmp eax, 2139095040
	sete cl
	test eax, eax
	sete al
	or al, cl
	je .Lb2d38
.Lb2d34:
	xor eax, eax
	jmp .Lb2d57
.Lb2d38:
	cvtss2sd xmm0, xmm0
	lea r14, [rbp - 196]
	mov rdi, r14
	call frexp_or_zero
	cvtsd2ss xmm0, xmm0
	movss dword ptr [rbx], xmm0
	movzx eax, word ptr [r14]
.Lb2d57:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size _fdnorm, . - _fdnorm
.endif

// Shared core of the complex logarithm.
.ifndef FROM_C_compute_complex_logarithm
	.section .text.compute_complex_logarithm,"ax",@progbits
	.globl compute_complex_logarithm
	.type compute_complex_logarithm,@function
compute_complex_logarithm:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	movapd xmmword ptr [rbp - 48], xmm0
	movapd xmmword ptr [rbp - 32], xmm1
	call hypot
	ucomisd xmm0, qword ptr [rip + long_16d1c8]
	jbe .Lb2e40
	movsd xmm1, qword ptr [rip + math_long_16d080]
	ucomisd xmm1, xmm0
	jbe .Lb2e40
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	movapd xmm2, xmmword ptr [rbp - 48]
	andpd xmm2, xmm1
	andpd xmm1, xmmword ptr [rbp - 32]
	movapd xmm0, xmm2
	cmpunordsd xmm0, xmm2
	movapd xmm3, xmm0
	andpd xmm3, xmm1
	movapd xmm4, xmm1
	minsd xmm4, xmm2
	andnpd xmm0, xmm4
	orpd xmm0, xmm3
	ucomisd xmm2, xmm2
	jp .Lb2e11
	maxsd xmm1, xmm2
.Lb2e11:
	movsd xmm2, qword ptr [rip + long_16d040]
	addsd xmm2, xmm1
	addsd xmm1, qword ptr [rip + long_16d138]
	mulsd xmm1, xmm2
	mulsd xmm0, xmm0
	addsd xmm0, xmm1
	call compute_log1p_guarded
	mulsd xmm0, qword ptr [rip + long_16d1c8]
	jmp .Lb2e45
.Lb2e40:
	call import_thunk_math_220
.Lb2e45:
	movsd qword ptr [rbp - 8], xmm0
	movaps xmm0, xmmword ptr [rbp - 32]
	movaps xmm1, xmmword ptr [rbp - 48]
	call import_thunk_math_1c0
	movaps xmm1, xmm0
	movsd xmm0, qword ptr [rbp - 8]
	add rsp, 48
	pop rbp
	ret
	.size compute_complex_logarithm, . - compute_complex_logarithm
.endif

// Returns early for zero, else computes the complex square root.
.ifndef FROM_C_compute_complex_square_root
	.section .text.compute_complex_square_root,"ax",@progbits
	.globl compute_complex_square_root
	.type compute_complex_square_root,@function
compute_complex_square_root:
	movapd xmm3, xmm0
	xorpd xmm0, xmm0
	ucomisd xmm3, xmm0
	.byte 0x75,0x0f
	.byte 0x7a,0x0d
	xorpd xmm2, xmm2
	ucomisd xmm1, xmm2
	.byte 0x75,0x03
	.byte 0x7a,0x01
	ret
	.size compute_complex_square_root, . - compute_complex_square_root
.endif

// Computes the complex square root of a nonzero value.
.ifndef FROM_C_compute_nonzero_square_root
	.section .text.compute_nonzero_square_root,"ax",@progbits
	.globl compute_nonzero_square_root
	.type compute_nonzero_square_root,@function
compute_nonzero_square_root:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	movapd xmm0, xmmword ptr [rip + block_16b0e0]
	andpd xmm0, xmm3
	movapd xmmword ptr [rbp - 32], xmm0
	movapd xmm0, xmm3
	movapd xmmword ptr [rbp - 16], xmm1
	movapd xmmword ptr [rbp - 48], xmm3
	call hypot
	addsd xmm0, qword ptr [rbp - 32]
	mulsd xmm0, qword ptr [rip + long_16d1c8]
	sqrtsd xmm0, xmm0
	xorpd xmm1, xmm1
	movapd xmm2, xmmword ptr [rbp - 48]
	ucomisd xmm2, xmm1
	jae .Lb2f01
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	movapd xmm4, xmmword ptr [rbp - 16]
	movapd xmm2, xmm4
	andpd xmm2, xmm1
	movapd xmm3, xmm0
	addsd xmm3, xmm0
	divsd xmm2, xmm3
	andpd xmm0, xmm1
	andnpd xmm1, xmm4
	orpd xmm1, xmm0
	movapd xmm0, xmm2
	jmp .Lb2f16
.Lb2f01:
	movapd xmm1, xmm0
	addsd xmm1, xmm0
	movapd xmm2, xmmword ptr [rbp - 16]
	divsd xmm2, xmm1
	movapd xmm1, xmm2
.Lb2f16:
	add rsp, 48
	pop rbp
	ret
	.size compute_nonzero_square_root, . - compute_nonzero_square_root
.endif

// Shared core of ctanh and ctan.
.ifndef FROM_C_compute_complex_hyperbolic_tangent
	.section .text.compute_complex_hyperbolic_tangent,"ax",@progbits
	.globl compute_complex_hyperbolic_tangent
	.type compute_complex_hyperbolic_tangent,@function
compute_complex_hyperbolic_tangent:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	movapd xmm2, xmm1
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	andpd xmm1, xmm0
	ucomisd xmm1, qword ptr [rip + math_long_16d358]
	jbe .Lb2fa9
	andpd xmm0, xmmword ptr [rip + block_16c180]
	orpd xmm0, xmmword ptr [rip + block_16bed0]
	movapd xmmword ptr [rbp - 48], xmm0
	movapd xmm0, xmm2
	movapd xmmword ptr [rbp - 32], xmm1
	movsd qword ptr [rbp - 56], xmm2
	call import_thunk_math_260
	mulsd xmm0, qword ptr [rip + math_long_16d070]
	movsd qword ptr [rbp - 8], xmm0
	movsd xmm0, qword ptr [rbp - 56]
	call import_thunk_math_1d8
	mulsd xmm0, qword ptr [rbp - 8]
	movsd qword ptr [rbp - 8], xmm0
	movapd xmm0, xmmword ptr [rbp - 32]
	mulsd xmm0, qword ptr [rip + math_long_16d140]
	call import_thunk_math_1e8
	movapd xmm1, xmm0
	mulsd xmm1, qword ptr [rbp - 8]
	unpcklpd xmm1, xmmword ptr [rbp - 48]
	jmp .Lb3013
.Lb2fa9:
	movapd xmmword ptr [rbp - 48], xmm0
	movapd xmm0, xmm2
	call import_thunk_math_288
	movapd xmmword ptr [rbp - 32], xmm0
	movapd xmm0, xmmword ptr [rbp - 48]
	call compute_sinh_guarded
	movapd xmm4, xmmword ptr [rbp - 32]
	movapd xmm1, xmm4
	mulsd xmm1, xmm4
	movsd xmm2, qword ptr [rip + long_16d138]
	addsd xmm1, xmm2
	movapd xmm3, xmm0
	mulsd xmm3, xmm0
	addsd xmm3, xmm2
	sqrtsd xmm3, xmm3
	mulsd xmm3, xmm1
	mulsd xmm1, xmm0
	mulsd xmm1, xmm0
	addsd xmm1, xmm2
	mulsd xmm3, xmm0
	unpcklpd xmm4, xmm3
	movddup xmm0, xmm1
	movapd xmm1, xmm4
	divpd xmm1, xmm0
.Lb3013:
	movapd xmm0, xmm1
	unpckhpd xmm0, xmm1
	add rsp, 64
	pop rbp
	ret
	.size compute_complex_hyperbolic_tangent, . - compute_complex_hyperbolic_tangent
.endif

// Shared core of the complex inverse sine family.
.ifndef FROM_C_compute_complex_inverse_sinh
	.section .text.compute_complex_inverse_sinh,"ax",@progbits
	.globl compute_complex_inverse_sinh
	.type compute_complex_inverse_sinh,@function
compute_complex_inverse_sinh:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	movapd xmmword ptr [rbp - 80], xmm0
	movapd xmm4, xmmword ptr [rip + block_16c180]
	movapd xmm3, xmm0
	xorpd xmm3, xmm4
	movapd xmmword ptr [rbp - 64], xmm3
	movapd xmm2, xmm1
	xorpd xmm2, xmm4
	movapd xmm5, xmm3
	maxsd xmm5, xmm0
	movapd xmmword ptr [rbp - 32], xmm5
	movapd xmm4, xmm0
	cmpltsd xmm4, xmm3
	andpd xmm2, xmm4
	andnpd xmm4, xmm1
	orpd xmm4, xmm2
	movapd xmmword ptr [rbp - 48], xmm4
	movsd xmm0, qword ptr [rip + long_16d138]
	subsd xmm0, xmm4
	movapd xmm1, xmm5
	call compute_complex_square_root
	movsd qword ptr [rbp - 16], xmm0
	movsd qword ptr [rbp - 8], xmm1
	movsd xmm0, qword ptr [rip + long_16d138]
	addsd xmm0, qword ptr [rbp - 48]
	movapd xmm1, xmmword ptr [rbp - 32]
	xorpd xmm1, xmmword ptr [rip + block_16c180]
	call compute_complex_square_root
	movapd xmm3, xmm1
	movsd xmm4, qword ptr [rbp - 8]
	mulsd xmm3, xmm4
	movsd xmm5, qword ptr [rbp - 16]
	movapd xmm2, xmm5
	mulsd xmm2, xmm0
	subsd xmm2, xmm3
	mulsd xmm4, xmm0
	mulsd xmm1, xmm5
	addsd xmm1, xmm4
	addsd xmm2, qword ptr [rbp - 32]
	addsd xmm1, qword ptr [rbp - 48]
	movapd xmm0, xmm2
	call compute_complex_logarithm
	movapd xmm2, xmmword ptr [rbp - 64]
	ucomisd xmm2, qword ptr [rbp - 80]
	jbe .Lb3109
	movapd xmm2, xmmword ptr [rip + block_16c180]
	xorpd xmm0, xmm2
	xorpd xmm1, xmm2
.Lb3109:
	add rsp, 80
	pop rbp
	ret
	.size compute_complex_inverse_sinh, . - compute_complex_inverse_sinh
.endif

// Shared core of cacosh.
.ifndef FROM_C_compute_complex_inverse_cosh
	.section .text.compute_complex_inverse_cosh,"ax",@progbits
	.globl compute_complex_inverse_cosh
	.type compute_complex_inverse_cosh,@function
compute_complex_inverse_cosh:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	movsd qword ptr [rbp - 8], xmm1
	movapd xmm2, xmm0
	movsd qword ptr [rbp - 16], xmm0
	movsd xmm0, qword ptr [rip + long_16d138]
	addsd xmm0, xmm2
	call compute_complex_square_root
	movsd qword ptr [rbp - 32], xmm0
	movsd qword ptr [rbp - 24], xmm1
	movsd xmm0, qword ptr [rip + long_16d040]
	addsd xmm0, qword ptr [rbp - 16]
	movsd xmm1, qword ptr [rbp - 8]
	call compute_complex_square_root
	movapd xmm3, xmm1
	movsd xmm4, qword ptr [rbp - 24]
	mulsd xmm3, xmm4
	movsd xmm5, qword ptr [rbp - 32]
	movapd xmm2, xmm5
	mulsd xmm2, xmm0
	subsd xmm2, xmm3
	mulsd xmm4, xmm0
	mulsd xmm1, xmm5
	addsd xmm1, xmm4
	addsd xmm2, qword ptr [rbp - 16]
	addsd xmm1, qword ptr [rbp - 8]
	movapd xmm0, xmm2
	add rsp, 32
	pop rbp
	jmp compute_complex_logarithm
	.size compute_complex_inverse_cosh, . - compute_complex_inverse_cosh
.endif

// Shared core of the complex inverse tangent family.
.ifndef FROM_C_compute_complex_inverse_tanh
	.section .text.compute_complex_inverse_tanh,"ax",@progbits
	.globl compute_complex_inverse_tanh
	.type compute_complex_inverse_tanh,@function
compute_complex_inverse_tanh:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	movaps xmmword ptr [rbp - 32], xmm1
	movsd qword ptr [rbp - 8], xmm0
	addsd xmm0, qword ptr [rip + long_16d138]
	call compute_complex_logarithm
	movapd xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 48], xmm1
	movsd xmm0, qword ptr [rip + long_16d138]
	subsd xmm0, qword ptr [rbp - 8]
	movapd xmm1, xmmword ptr [rbp - 32]
	xorpd xmm1, xmmword ptr [rip + block_16c180]
	call compute_complex_logarithm
	movapd xmm2, xmmword ptr [rbp - 64]
	unpcklpd xmm2, xmmword ptr [rbp - 48]
	unpcklpd xmm0, xmm1
	subpd xmm2, xmm0
	mulpd xmm2, xmmword ptr [rip + math_block_16b510]
	movapd xmm1, xmm2
	movapd xmm0, xmm2
	unpckhpd xmm1, xmm2
	add rsp, 64
	pop rbp
	ret
	.size compute_complex_inverse_tanh, . - compute_complex_inverse_tanh
.endif

// Shared core of cpow.
.ifndef FROM_C_compute_complex_power
	.section .text.compute_complex_power,"ax",@progbits
	.globl compute_complex_power
	.type compute_complex_power,@function
compute_complex_power:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	xorpd xmm4, xmm4
	ucomisd xmm0, xmm4
	jne .Lb324e
	jp .Lb324e
	ucomisd xmm1, xmm4
	jne .Lb324e
	jp .Lb324e
	xorpd xmm1, xmm1
	cmpeqpd xmm3, xmm1
	cmpeqpd xmm2, xmm1
	andpd xmm2, xmm3
	movd eax, xmm2
	test al, 1
	jne .Lb32d2
	xorpd xmm0, xmm0
	jmp .Lb32da
.Lb324e:
	movaps xmmword ptr [rbp - 16], xmm2
	movaps xmmword ptr [rbp - 32], xmm3
	call compute_complex_logarithm
	movapd xmm3, xmmword ptr [rbp - 16]
	movapd xmm2, xmm3
	mulsd xmm3, xmm1
	movapd xmm4, xmmword ptr [rbp - 32]
	mulsd xmm1, xmm4
	mulsd xmm2, xmm0
	subsd xmm2, xmm1
	mulsd xmm0, xmm4
	addsd xmm3, xmm0
	movapd xmmword ptr [rbp - 32], xmm3
	movapd xmm0, xmm2
	call import_thunk_math_1e8
	movapd xmm1, xmmword ptr [rbp - 32]
	ucomisd xmm1, qword ptr [rip + long_16d148]
	jne .Lb32a0
	jnp .Lb32da
.Lb32a0:
	movapd xmmword ptr [rbp - 16], xmm0
	movapd xmm0, xmm1
	call import_thunk_math_1d8
	mulsd xmm0, qword ptr [rbp - 16]
	movsd qword ptr [rbp - 40], xmm0
	movapd xmm0, xmmword ptr [rbp - 32]
	call import_thunk_math_260
	movapd xmm1, xmm0
	mulsd xmm1, qword ptr [rbp - 16]
	movsd xmm0, qword ptr [rbp - 40]
	jmp .Lb32da
.Lb32d2:
	movsd xmm0, qword ptr [rip + long_16d138]
.Lb32da:
	add rsp, 48
	pop rbp
	ret
	.size compute_complex_power, . - compute_complex_power
.endif

// Bessel function of the first kind of order 0.
.ifndef FROM_C__j0
	.section .text._j0,"ax",@progbits
	.globl _j0
	.type _j0,@function
_j0:
	push rbp
	mov rbp, rsp
	xor edi, edi
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size _j0, . - _j0
.endif

// Computes Bessel J of any order.
.ifndef FROM_C_compute_bessel_first_kind
	.section .text.compute_bessel_first_kind,"ax",@progbits
	.globl compute_bessel_first_kind
	.type compute_bessel_first_kind,@function
compute_bessel_first_kind:
.Lb32ec:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 1312
	test edi, edi
	js .Lb3306
	mov ebx, edi
	jmp .Lb331a
.Lb3306:
	mov ebx, edi
.Lb3308:
	neg ebx
	test dil, 1
	jne .Lb33e5
	test edi, edi
	mov edi, ebx
	jg .Lb3308
.Lb331a:
	xorpd xmm1, xmm1
	ucomisd xmm1, xmm0
	jbe .Lb334d
	movapd xmm1, xmmword ptr [rip + block_16c180]
	movapd xmm2, xmm0
.Lb3330:
	test bl, 1
	jne .Lb33dd
	movapd xmm3, xmm2
	xorpd xmm3, xmm1
	ucomisd xmm2, xmm3
	movapd xmm2, xmm3
	ja .Lb3330
	jmp .Lb3351
.Lb334d:
	movapd xmm3, xmm0
.Lb3351:
	ucomisd xmm3, xmm3
	jp .Lb35b3
	xorpd xmm0, xmm0
	ucomisd xmm3, xmm0
	jne .Lb3367
	jnp .Lb33bb
.Lb3367:
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	andpd xmm1, xmm3
	ucomisd xmm1, qword ptr [rip + long_16d0d0]
	jae .Lb33bb
	movsd xmm0, qword ptr [rip + math_long_16d000]
	ucomisd xmm0, xmm3
	jbe .Lb33fd
	xorpd xmm2, xmm2
	cmp ebx, 159
	ja .Lb35af
	lea rdi, [rbp - 1344]
	movapd xmm0, xmm3
	call fill_bessel_recurrence_table
	mov eax, ebx
	movsd xmm2, qword ptr [rbp + 8*rax - 1344]
	jmp .Lb35af
.Lb33bb:
	ucomisd xmm3, xmm0
	setnp al
	sete cl
	and cl, al
	test ebx, ebx
	sete al
	and al, cl
	movzx eax, al
	xorps xmm3, xmm3
	cvtsi2sd xmm3, eax
	jmp .Lb35b3
.Lb33dd:
	xorpd xmm0, xmmword ptr [rip + block_16c180]
.Lb33e5:
	mov edi, ebx
	call .Lb32ec
	movapd xmm3, xmm0
	xorpd xmm3, xmmword ptr [rip + block_16c180]
	jmp .Lb35b3
.Lb33fd:
	lea r14, [rbp - 48]
	lea r12, [rbp - 1344]
	movapd xmm0, xmm3
	xor edi, edi
	mov rsi, r14
	mov rdx, r12
	movapd xmmword ptr [rbp - 64], xmm3
	call compute_bessel_asymptotic
	lea r15, [rbp - 40]
	movapd xmm0, xmmword ptr [rbp - 64]
	mov edi, 1
	mov rsi, r15
	mov rdx, r12
	call compute_bessel_asymptotic
	cmp ebx, 1
	ja .Lb344c
	test ebx, ebx
	cmove r15, r14
	movsd xmm2, qword ptr [r15]
	jmp .Lb35af
.Lb344c:
	xorps xmm0, xmm0
	cvtsi2sd xmm0, ebx
	movapd xmm9, xmmword ptr [rbp - 64]
	ucomisd xmm9, xmm0
	jbe .Lb34a2
	movsd xmm2, qword ptr [rbp - 40]
	cmp ebx, 2
	jl .Lb35af
	movsd xmm0, qword ptr [rbp - 48]
	dec ebx
	mov eax, 2
.Lb347a:
	movapd xmm1, xmm2
	xorps xmm2, xmm2
	cvtsi2sd xmm2, eax
	divsd xmm2, xmm9
	mulsd xmm2, xmm1
	subsd xmm2, xmm0
	add eax, 2
	movapd xmm0, xmm1
	dec ebx
	jne .Lb347a
	jmp .Lb35af
.Lb34a2:
	mulsd xmm0, qword ptr [rip + math_long_16d268]
	sqrtsd xmm0, xmm0
	cvttsd2si ecx, xmm0
	lea eax, [rbx + rcx]
	add eax, 40
	test eax, eax
	jle .Lb3560
	add ebx, 41
	add eax, eax
	movsd xmm1, qword ptr [rip + math_long_16d2c8]
	xorpd xmm5, xmm5
	movapd xmm2, xmmword ptr [rip + block_16b0e0]
	movsd xmm3, qword ptr [rip + math_long_16d050]
	movsd xmm4, qword ptr [rip + math_long_16d340]
	xorpd xmm0, xmm0
.Lb34ed:
	xorps xmm6, xmm6
	cvtsi2sd xmm6, eax
	divsd xmm6, xmm9
	mulsd xmm6, xmm1
	subsd xmm6, xmm0
	movapd xmm7, xmm6
	andpd xmm7, xmm2
	ucomisd xmm7, xmm3
	jbe .Lb3513
	mulsd xmm1, xmm4
.Lb3513:
	movapd xmm0, xmm1
	jbe .Lb351d
	mulsd xmm5, xmm4
.Lb351d:
	movapd xmm8, xmm6
	mulsd xmm8, xmm4
	movapd xmm1, xmm3
	cmpltsd xmm1, xmm7
	andpd xmm8, xmm1
	andnpd xmm1, xmm6
	orpd xmm1, xmm8
	movapd xmm6, xmm1
	cmp ecx, -39
	je .Lb354b
	movapd xmm6, xmm5
.Lb354b:
	lea edx, [rbx + rcx]
	dec edx
	dec ecx
	add eax, -2
	movapd xmm5, xmm6
	cmp edx, 1
	ja .Lb34ed
	jmp .Lb3570
.Lb3560:
	movsd xmm1, qword ptr [rip + math_long_16d2c8]
	xorpd xmm0, xmm0
	xorpd xmm6, xmm6
.Lb3570:
	movsd xmm3, qword ptr [rbp - 48]
	movapd xmm2, xmmword ptr [rip + block_16b0e0]
	movapd xmm4, xmm6
	mulsd xmm4, xmm3
	andpd xmm3, xmm2
	movsd xmm5, qword ptr [rbp - 40]
	andpd xmm2, xmm5
	cmpltsd xmm2, xmm3
	divsd xmm4, xmm1
	mulsd xmm6, xmm5
	divsd xmm6, xmm0
	andpd xmm4, xmm2
	andnpd xmm2, xmm6
	orpd xmm2, xmm4
.Lb35af:
	movapd xmm3, xmm2
.Lb35b3:
	movapd xmm0, xmm3
	add rsp, 1312
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size compute_bessel_first_kind, . - compute_bessel_first_kind
.endif

// Fills 160 Bessel values by backward recurrence and normalizes them.
.ifndef FROM_C_fill_bessel_recurrence_table
	.section .text.fill_bessel_recurrence_table,"ax",@progbits
	.globl fill_bessel_recurrence_table
	.type fill_bessel_recurrence_table,@function
fill_bessel_recurrence_table:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	movsd qword ptr [rbp - 24], xmm0
	xor r14d, r14d
	mov edx, 1280
	xor esi, esi
	call memset
	movsd xmm8, qword ptr [rbp - 24]
	movsd xmm5, qword ptr [rip + math_long_16d2c8]
	xorpd xmm6, xmm6
	mov eax, 159
	movapd xmm0, xmmword ptr [rip + block_16b0e0]
	movsd xmm1, qword ptr [rip + math_long_16d050]
	movsd xmm2, qword ptr [rip + math_long_16d340]
	movapd xmm3, xmmword ptr [rip + math_block_16b220]
	xorpd xmm4, xmm4
.Lb3624:
	movsd qword ptr [rbx + 8*rax], xmm5
	test al, 1
	jne .Lb3644
	movapd xmm7, xmm5
	test rax, rax
	je .Lb363e
	movapd xmm7, xmm5
	addsd xmm7, xmm5
.Lb363e:
	addsd xmm4, xmm7
	je .Lb36b2
.Lb3644:
	lea ecx, [rax + rax]
	xorps xmm7, xmm7
	cvtsi2sd xmm7, ecx
	divsd xmm7, xmm8
	mulsd xmm7, xmm5
	subsd xmm7, xmm6
.Lb365b:
	movapd xmm6, xmm7
	andpd xmm6, xmm0
	ucomisd xmm6, xmm1
	unpcklpd xmm4, xmm5
	jbe .Lb3697
	mulsd xmm7, xmm2
	mulpd xmm4, xmm3
	mov rcx, r14
.Lb3678:
	movsd xmm5, qword ptr [rbx + 8*rcx + 1272]
	mulsd xmm5, xmm2
	movsd qword ptr [rbx + 8*rcx + 1272], xmm5
	inc rcx
	cmp rcx, 1
	jne .Lb3678
.Lb3697:
	dec r14
	movapd xmm6, xmm4
	unpckhpd xmm6, xmm4
	movapd xmm5, xmm7
	sub rax, 1
	jae .Lb3624
	jmp .Lb36b8
.Lb36b2:
	xorpd xmm7, xmm7
	jmp .Lb365b
.Lb36b8:
	movddup xmm0, xmm4
	xor eax, eax
.Lb36be:
	movupd xmm1, xmmword ptr [rbx + 8*rax]
	divpd xmm1, xmm0
	movupd xmmword ptr [rbx + 8*rax], xmm1
	add rax, 2
	cmp rax, 160
	jne .Lb36be
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size fill_bessel_recurrence_table, . - fill_bessel_recurrence_table
.endif

// Computes both Bessel kinds by asymptotic series for large arguments.
.ifndef FROM_C_compute_bessel_asymptotic
	.section .text.compute_bessel_asymptotic,"ax",@progbits
	.globl compute_bessel_asymptotic
	.type compute_bessel_asymptotic,@function
compute_bessel_asymptotic:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov rbx, rdx
	mov r14, rsi
	cvtsi2sd xmm1, edi
	movsd xmm2, qword ptr [rip + math_long_16d070]
	mulsd xmm2, xmm1
	mulsd xmm2, xmm1
	xorpd xmm11, xmm11
	movsd xmm10, qword ptr [rip + long_16d138]
	mov eax, 1
	mov ecx, 8
	movapd xmm3, xmmword ptr [rip + block_16b0e0]
	movsd xmm4, qword ptr [rip + math_long_16d0c8]
	movapd xmm5, xmmword ptr [rip + block_16c180]
	movsd xmm6, qword ptr [rip + long_16d1d0]
	mov edx, 1
	movapd xmm7, xmm10
.Lb3748:
	movapd xmm9, xmm7
	mov esi, eax
	imul esi, eax
	xorps xmm8, xmm8
	cvtsi2sd xmm8, esi
	movapd xmm7, xmm2
	subsd xmm7, xmm8
	xorps xmm8, xmm8
	cvtsi2sd xmm8, ecx
	mulsd xmm7, xmm9
	mulsd xmm8, xmm0
	divsd xmm7, xmm8
	movapd xmm8, xmm7
	andpd xmm8, xmm3
	andpd xmm9, xmm3
	ucomisd xmm8, xmm9
	ja .Lb37de
	ucomisd xmm4, xmm8
	ja .Lb37de
	movapd xmm8, xmm7
	test dl, 2
	je .Lb37ad
	movapd xmm8, xmm7
	xorpd xmm8, xmm5
.Lb37ad:
	movapd xmm9, xmm6
	test dl, 1
	je .Lb37bc
	movapd xmm9, xmm8
.Lb37bc:
	je .Lb37c3
	movapd xmm8, xmm6
.Lb37c3:
	addsd xmm11, xmm9
	addsd xmm10, xmm8
	inc edx
	add eax, 2
	add ecx, 8
	cmp edx, 30
	jne .Lb3748
.Lb37de:
	movsd qword ptr [rbp - 32], xmm10
	movsd qword ptr [rbp - 48], xmm11
	mulsd xmm1, qword ptr [rip + long_16d1c8]
	addsd xmm1, qword ptr [rip + math_long_16d1f8]
	movsd xmm2, qword ptr [rip + long_16d380]
	mulsd xmm1, xmm2
	movapd xmm3, xmm0
	subsd xmm3, xmm1
	movsd qword ptr [rbp - 24], xmm3
	mulsd xmm0, xmm2
	movsd xmm1, qword ptr [rip + math_long_16d080]
	divsd xmm1, xmm0
	xorps xmm0, xmm0
	sqrtsd xmm0, xmm1
	movsd qword ptr [rbp - 56], xmm0
	movapd xmm0, xmm3
	call import_thunk_math_1d8
	movsd qword ptr [rbp - 40], xmm0
	movsd xmm0, qword ptr [rbp - 24]
	call import_thunk_math_260
	movsd xmm2, qword ptr [rbp - 32]
	movapd xmm1, xmm2
	mulsd xmm2, xmm0
	movsd xmm3, qword ptr [rbp - 48]
	mulsd xmm0, xmm3
	movsd xmm4, qword ptr [rbp - 40]
	mulsd xmm1, xmm4
	subsd xmm1, xmm0
	movsd xmm0, qword ptr [rbp - 56]
	mulsd xmm1, xmm0
	movsd qword ptr [r14], xmm1
	mulsd xmm4, xmm3
	movapd xmm1, xmm2
	addsd xmm1, xmm4
	mulsd xmm1, xmm0
	movsd qword ptr [rbx], xmm1
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.size compute_bessel_asymptotic, . - compute_bessel_asymptotic
.endif

// Bessel function of the first kind of order 1.
.ifndef FROM_C__j1
	.section .text._j1,"ax",@progbits
	.globl _j1
	.type _j1,@function
_j1:
	push rbp
	mov rbp, rsp
	mov edi, 1
	pop rbp
	jmp compute_bessel_first_kind
	.size _j1, . - _j1
.endif

// Bessel function of the second kind of order 0.
.ifndef FROM_C__y0
	.section .text._y0,"ax",@progbits
	.globl _y0
	.type _y0,@function
_y0:
	push rbp
	mov rbp, rsp
	xor edi, edi
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size _y0, . - _y0
.endif

// Computes Bessel Y of any order.
.ifndef FROM_C_compute_bessel_second_kind
	.section .text.compute_bessel_second_kind,"ax",@progbits
	.globl compute_bessel_second_kind
	.type compute_bessel_second_kind,@function
compute_bessel_second_kind:
.Lb38b0:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 1312
	movapd xmm2, xmm0
	test edi, edi
	js .Lb38ca
	mov ebx, edi
	jmp .Lb38da
.Lb38ca:
	mov ebx, edi
.Lb38cc:
	neg ebx
	test dil, 1
	jne .Lb3912
	test edi, edi
	mov edi, ebx
	jg .Lb38cc
.Lb38da:
	xorpd xmm0, xmm0
	ucomisd xmm2, xmm0
	jae .Lb38f9
	call _errno
	mov dword ptr [rax], 33
	movsd xmm0, qword ptr [rip + math_long_16d278]
	jmp .Lb393d
.Lb38f9:
	jne .Lb3927
	jp .Lb3927
	call _errno
	mov dword ptr [rax], 34
	movsd xmm0, qword ptr [rip + math_long_16d178]
	jmp .Lb393d
.Lb3912:
	mov edi, ebx
	movapd xmm0, xmm2
	call .Lb38b0
	xorpd xmm0, xmmword ptr [rip + block_16c180]
	jmp .Lb393d
.Lb3927:
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	andpd xmm1, xmm2
	ucomisd xmm1, qword ptr [rip + long_16d0d0]
	jb .Lb3949
.Lb393d:
	add rsp, 1312
	pop rbx
	pop r14
	pop rbp
	ret
.Lb3949:
	movsd xmm0, qword ptr [rip + math_long_16d000]
	ucomisd xmm0, xmm2
	movapd xmmword ptr [rbp - 48], xmm2
	lea r14, [rbp - 1328]
	jbe .Lb3a5f
	movapd xmm0, xmm2
	mov rdi, r14
	call fill_bessel_recurrence_table
	movsd xmm0, qword ptr [rip + long_16d1c8]
	mulsd xmm0, qword ptr [rbp - 48]
	call import_thunk_math_220
	addsd xmm0, qword ptr [rip + math_long_16d388]
	movsd xmm2, qword ptr [rip + math_long_16d348]
	movapd xmm1, xmm0
	mulsd xmm1, xmm2
	movsd xmm3, qword ptr [r14]
	mulsd xmm1, xmm3
	movsd xmm4, qword ptr [rip + long_16d380]
	mulsd xmm4, qword ptr [rbp - 48]
	movsd xmm5, qword ptr [rip + math_long_16d140]
	divsd xmm5, xmm4
	addsd xmm0, qword ptr [rip + long_16d040]
	mulsd xmm0, xmm2
	mulsd xmm0, qword ptr [r14 + 8]
	mulsd xmm5, xmm3
	addsd xmm5, xmm0
	unpcklpd xmm1, xmm5
	mov eax, 2
	mov ecx, 1
	movapd xmm0, xmmword ptr [rip + math_block_16c380]
.Lb39ef:
	mov edx, ecx
	and edx, 1
	neg edx
	or edx, 1
	xorps xmm3, xmm3
	cvtsi2sd xmm3, ecx
	lea esi, [rax + 1]
	inc ecx
	xorps xmm4, xmm4
	cvtsi2sd xmm4, ecx
	mulsd xmm4, xmm3
	movd xmm5, edx
	pinsrd xmm5, esi, 1
	cvtdq2pd xmm5, xmm5
	movapd xmm6, xmm5
	mulsd xmm6, xmm2
	movapd xmm7, xmm0
	unpcklpd xmm7, xmm6
	mulpd xmm7, xmm5
	mulpd xmm7, xmmword ptr [rbp + 8*rax - 1328]
	unpcklpd xmm3, xmm4
	divpd xmm7, xmm3
	subpd xmm1, xmm7
	add rax, 2
	cmp rax, 160
	jne .Lb39ef
	movhpd qword ptr [rbp - 32], xmm1
	movlpd qword ptr [rbp - 24], xmm1
	jmp .Lb3a87
.Lb3a5f:
	lea rdx, [rbp - 24]
	movapd xmm0, xmm2
	xor edi, edi
	mov rsi, r14
	call compute_bessel_asymptotic
	lea rdx, [rbp - 32]
	movapd xmm0, xmmword ptr [rbp - 48]
	mov edi, 1
	mov rsi, r14
	call compute_bessel_asymptotic
.Lb3a87:
	test ebx, ebx
	je .Lb3ad1
	movsd xmm0, qword ptr [rbp - 32]
	cmp ebx, 2
	jl .Lb393d
	movsd xmm1, qword ptr [rbp - 24]
	dec ebx
	mov eax, 2
	movapd xmm3, xmmword ptr [rbp - 48]
.Lb3aaa:
	movapd xmm2, xmm0
	xorps xmm0, xmm0
	cvtsi2sd xmm0, eax
	divsd xmm0, xmm3
	mulsd xmm0, xmm2
	subsd xmm0, xmm1
	add eax, 2
	movapd xmm1, xmm2
	dec ebx
	jne .Lb3aaa
	jmp .Lb393d
.Lb3ad1:
	movsd xmm0, qword ptr [rbp - 24]
	jmp .Lb393d
	.size compute_bessel_second_kind, . - compute_bessel_second_kind
.endif

// Bessel function of the second kind of order 1.
.ifndef FROM_C__y1
	.section .text._y1,"ax",@progbits
	.globl _y1
	.type _y1,@function
_y1:
	push rbp
	mov rbp, rsp
	mov edi, 1
	pop rbp
	jmp compute_bessel_second_kind
	.size _y1, . - _y1
.endif

// Returns a table of names used by the function lookup.
.ifndef FROM_C_get_complex_export_table
	.section .text.get_complex_export_table,"ax",@progbits
	.globl get_complex_export_table
	.type get_complex_export_table,@function
get_complex_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + math_pointer_1f0870]
	pop rbp
	ret
	int3
	lea rax, [rip + call_sine]
	jmp inside_434d7
	lea rax, [rip + import_thunk_math_268]
	jmp inside_434d7
	lea rax, [rip + call_cosine]
	jmp inside_434d7
	lea rax, [rip + import_thunk_math_1e0]
	jmp inside_434d7
	lea rax, [rip + call_tangent]
	jmp inside_434d7
	lea rax, [rip + import_thunk_math_290]
	jmp inside_434d7
	lea rax, [rip + call_arc_sine]
	jmp inside_434d7
	lea rax, [rip + import_thunk_math_1a8]
	jmp inside_434d7
	lea rax, [rip + call_arc_cosine]
	jmp inside_434d7
	lea rax, [rip + import_thunk_math_198]
	jmp inside_434d7
	lea rax, [rip + call_arc_tangent]
	jmp inside_434d7
	lea rax, [rip + import_thunk_math_1b8]
	jmp inside_434d7
	lea rax, [rip + call_arc_tangent2]
	jmp inside_434d7
	lea rax, [rip + import_thunk_math_1c8]
	jmp inside_434d7
	lea rax, [rip + call_hyperbolic_sine]
	jmp inside_434d7
	lea rax, [rip + import_thunk_math_258]
	jmp inside_434d7
	lea rax, [rip + call_hyperbolic_cosine]
	jmp inside_434d7
	lea rax, [rip + import_thunk_math_1f0]
	jmp inside_434d7
	lea rax, [rip + call_hyperbolic_tangent]
	jmp inside_434d7
	lea rax, [rip + import_thunk_math_228]
	jmp inside_434d7
	lea rax, [rip + call_inverse_hyperbolic_routine]
	jmp inside_434d7
	lea rax, [rip + import_thunk_math_210]
	jmp inside_434d7
	lea rax, [rip + call_exponential_family_double]
	jmp inside_434d7
	lea rax, [rip + call_exponential_family_float]
	jmp inside_434d7
	lea rax, [rip + return_inline_math_result]
	jmp inside_434d7
	lea rax, [rip + call_hyperbolic_kernel_float]
	jmp inside_434d7
	lea rax, [rip + call_binary_math_double]
	jmp inside_434d7
	lea rax, [rip + call_binary_math_float]
	jmp inside_434d7
	lea rax, [rip + call_unary_math_double]
	jmp inside_434d7
	lea rax, [rip + call_unary_math_float]
	jmp inside_434d7
	lea rax, [rip + return_second_inline_result]
	jmp inside_434d7
	lea rax, [rip + call_second_unary_float]
	jmp inside_434d7
	lea rax, [rip + call_second_binary_double]
	jmp inside_434d7
	lea rax, [rip + call_second_binary_float]
	jmp inside_434d7
	lea rax, [rip + fma_double]
	jmp inside_434d7
	lea rax, [rip + fma_float]
	jmp inside_434d7
	lea rax, [rip + call_third_unary_double]
	jmp inside_434d7
	lea rax, [rip + return_float_from_inline_math]
	jmp inside_434d7
	lea rax, [rip + call_argumentless_math_routine]
	jmp inside_434d7
	lea rax, [rip + return_float_unchanged]
	jmp inside_434d7
	lea rax, [rip + log_double]
	jmp inside_434d7
	lea rax, [rip + log_float]
	jmp inside_434d7
	lea rax, [rip + log1p_double]
	jmp inside_434d7
	lea rax, [rip + log1p_float]
	jmp inside_434d7
	lea rax, [rip + compute_binary_exponent]
	jmp inside_434d7
	lea rax, [rip + logbf]
	jmp inside_434d7
	lea rax, [rip + crt_sqrt_b4a5b]
	jmp inside_434d7
	lea rax, [rip + crt_sqrtf]
	jmp inside_434d7
	lea rax, [rip + cbrt_b4a70]
	jmp inside_434d7
	lea rax, [rip + cbrtf]
	jmp inside_434d7
	lea rax, [rip + hypot_b4a8d]
	jmp inside_434d7
	lea rax, [rip + hypotf_b4a98]
	jmp inside_434d7
	lea rax, [rip + crt_fabs]
	jmp inside_434d7
	lea rax, [rip + crt_fabsf]
	jmp inside_434d7
	lea rax, [rip + floor]
	jmp inside_434d7
	lea rax, [rip + floorf]
	jmp inside_434d7
	lea rax, [rip + ceil]
	jmp inside_434d7
	lea rax, [rip + ceilf]
	jmp inside_434d7
	lea rax, [rip + trunc]
	jmp inside_434d7
	lea rax, [rip + truncf]
	jmp inside_434d7
	lea rax, [rip + round]
	jmp inside_434d7
	lea rax, [rip + roundf]
	jmp inside_434d7
	lea rax, [rip + nearbyint]
	jmp inside_434d7
	lea rax, [rip + nearbyintf]
	jmp inside_434d7
	lea rax, [rip + copysign]
	jmp inside_434d7
	lea rax, [rip + copysignf]
	jmp inside_434d7
	lea rax, [rip + fmin]
	jmp inside_434d7
	lea rax, [rip + fminf]
	jmp inside_434d7
	lea rax, [rip + fmax]
	jmp inside_434d7
	lea rax, [rip + fmaxf]
	jmp inside_434d7
	lea rax, [rip + fdim]
	jmp inside_434d7
	lea rax, [rip + fdimf]
	jmp inside_434d7
	lea rax, [rip + remainder]
	jmp inside_434d7
	lea rax, [rip + remainderf]
	jmp inside_434d7
	.size get_complex_export_table, . - get_complex_export_table
.endif

// Remainder with quotient bits.
.ifndef FROM_C_remquo
	.section .text.remquo,"ax",@progbits
	.globl remquo
	.type remquo,@function
remquo:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	mov rdi, r8
	call compute_remainder_quotient
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size remquo, . - remquo
.endif

// Float remainder with quotient bits.
.ifndef FROM_C_remquof
	.section .text.remquof,"ax",@progbits
	.globl remquof
	.type remquof,@function
remquof:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	mov rdi, r8
	cvtss2sd xmm0, xmm0
	cvtss2sd xmm1, xmm1
	call compute_remainder_quotient
	cvtsd2ss xmm0, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	lea rax, [rip + fma]
	jmp inside_434d7
	lea rax, [rip + fmaf]
	jmp inside_434d7
	.size remquof, . - remquof
.endif

// Splits a number into fraction and exponent.
.ifndef FROM_C_frexp_b3fb8
	.section .text.frexp_b3fb8,"ax",@progbits
	.globl frexp_b3fb8
	.type frexp_b3fb8,@function
frexp_b3fb8:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	mov rdi, rdx
	call frexp_or_zero
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size frexp_b3fb8, . - frexp_b3fb8
.endif

// Float form of frexp.
.ifndef FROM_C_frexpf
	.section .text.frexpf,"ax",@progbits
	.globl frexpf
	.type frexpf,@function
frexpf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	mov rdi, rdx
	cvtss2sd xmm0, xmm0
	call frexp_or_zero
	cvtsd2ss xmm0, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size frexpf, . - frexpf
.endif

// Scales by a power of two.
.ifndef FROM_C_ldexp_b40e4
	.section .text.ldexp_b40e4,"ax",@progbits
	.globl ldexp_b40e4
	.type ldexp_b40e4,@function
ldexp_b40e4:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	mov edi, edx
	call ldexp
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	int3
	.size ldexp_b40e4, . - ldexp_b40e4
.endif

// Float form of ldexp.
.ifndef FROM_C_ldexpf
	.section .text.ldexpf,"ax",@progbits
	.globl ldexpf
	.type ldexpf,@function
ldexpf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	mov edi, edx
	cvtss2sd xmm0, xmm0
	call ldexp
	cvtsd2ss xmm0, xmm0
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	int3
	lea rax, [rip + erf]
	jmp inside_434d7
	lea rax, [rip + erff]
	jmp inside_434d7
	lea rax, [rip + erfc]
	jmp inside_434d7
	lea rax, [rip + erfcf]
	jmp inside_434d7
	lea rax, [rip + tgamma]
	jmp inside_434d7
	lea rax, [rip + tgammaf]
	jmp inside_434d7
	lea rax, [rip + lgamma]
	jmp inside_434d7
	lea rax, [rip + lgammaf]
	jmp inside_434d7
	lea rax, [rip + nextafter]
	jmp inside_434d7
	lea rax, [rip + nextafterf]
	jmp inside_434d7
	lea rax, [rip + nexttowardf]
	jmp inside_434d7
	.size ldexpf, . - ldexpf
.endif

// Splits into integer and fraction parts.
.ifndef FROM_C_modf_b4294
	.section .text.modf_b4294,"ax",@progbits
	.globl modf_b4294
	.type modf_b4294,@function
modf_b4294:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	mov rdi, rdx
	call modf
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size modf_b4294, . - modf_b4294
.endif

// Float form of modf.
.ifndef FROM_C_modff
	.section .text.modff,"ax",@progbits
	.globl modff
	.type modff,@function
modff:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 176
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rdx
	cvtss2sd xmm0, xmm0
	lea r14, [rbp - 200]
	mov rdi, r14
	call modf
	cvtsd2ss xmm1, qword ptr [r14]
	movss dword ptr [rbx], xmm1
	cvtsd2ss xmm0, xmm0
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	int3
	lea rax, [rip + ilogb]
	jmp inside_434d7
	lea rax, [rip + ilogbf]
	jmp inside_434d7
	lea rax, [rip + nan]
	jmp inside_434d7
	lea rax, [rip + nanf]
	jmp inside_434d7
	lea rax, [rip + _chgsign]
	jmp inside_434d7
	lea rax, [rip + _chgsignf]
	jmp inside_434d7
	lea rax, [rip + lround]
	jmp inside_434d7
	lea rax, [rip + lroundf]
	jmp inside_434d7
	lea rax, [rip + llround]
	jmp inside_434d7
	lea rax, [rip + llroundf]
	jmp inside_434d7
	lea rax, [rip + lrint]
	jmp inside_434d7
	lea rax, [rip + lrintf]
	jmp inside_434d7
	lea rax, [rip + llrint]
	jmp inside_434d7
	lea rax, [rip + llrintf]
	jmp inside_434d7
	ucomisd xmm0, xmm0
	.byte 0x7a,0x3e
	.size modff, . - modff
.endif

// Classifies a double.
.ifndef FROM_C__dtest
	.section .text._dtest,"ax",@progbits
	.globl _dtest
	.type _dtest,@function
_dtest:
	push rbp
	mov rbp, rsp
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	andpd xmm1, xmm0
	mov ax, 1
	ucomisd xmm1, qword ptr [rip + long_16d0d0]
	jae .Lb44ca
	xorpd xmm2, xmm2
	xor eax, eax
	ucomisd xmm0, xmm2
	jne .Lb44ba
	jnp .Lb44ca
.Lb44ba:
	ucomisd xmm1, qword ptr [rip + math_long_16d0e8]
	setae al
	or eax, 65534
.Lb44ca:
	pop rbp
	ret
	.globl inside_b44cc
inside_b44cc:
	mov ax, 2
	ret
	int3
	ucomiss xmm0, xmm0
	.byte 0x7a,0x38
	.size _dtest, . - _dtest
.endif

// Classifies a float.
.ifndef FROM_C__fdtest
	.section .text._fdtest,"ax",@progbits
	.globl _fdtest
	.type _fdtest,@function
_fdtest:
	push rbp
	mov rbp, rsp
	movaps xmm1, xmmword ptr [rip + block_16bde0]
	andps xmm1, xmm0
	mov ax, 1
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	jae .Lb450d
	xorps xmm2, xmm2
	xor eax, eax
	ucomiss xmm0, xmm2
	jne .Lb44fe
	jnp .Lb450d
.Lb44fe:
	ucomiss xmm1, dword ptr [rip + math_int_16c9d0]
	setae al
	or eax, 65534
.Lb450d:
	pop rbp
	ret
	.globl inside_b450f
inside_b450f:
	mov ax, 2
	ret
	movsd xmm1, qword ptr [rcx]
	ucomisd xmm1, xmm1
	.byte 0x7a,0x3e
	.size _fdtest, . - _fdtest
.endif

// Unsure: classifies the double passed as second argument.
.ifndef FROM_C_classify_second_double_argument
	.section .text.classify_second_double_argument,"ax",@progbits
	.globl classify_second_double_argument
	.type classify_second_double_argument,@function
classify_second_double_argument:
	push rbp
	mov rbp, rsp
	movapd xmm0, xmmword ptr [rip + block_16b0e0]
	andpd xmm0, xmm1
	mov ax, 1
	ucomisd xmm0, qword ptr [rip + long_16d0d0]
	jae .Lb455a
	xorpd xmm2, xmm2
	xor eax, eax
	ucomisd xmm1, xmm2
	jne .Lb454a
	jnp .Lb455a
.Lb454a:
	ucomisd xmm0, qword ptr [rip + math_long_16d0e8]
	setae al
	or eax, 65534
.Lb455a:
	pop rbp
	ret
	.globl inside_b455c
inside_b455c:
	mov ax, 2
	ret
	int3
	movss xmm1, dword ptr [rcx]
	ucomiss xmm1, xmm1
	.byte 0x7a,0x38
	.size classify_second_double_argument, . - classify_second_double_argument
.endif

// Unsure: classifies the float passed as second argument.
.ifndef FROM_C_classify_second_float_argument
	.section .text.classify_second_float_argument,"ax",@progbits
	.globl classify_second_float_argument
	.type classify_second_float_argument,@function
classify_second_float_argument:
	push rbp
	mov rbp, rsp
	movaps xmm0, xmmword ptr [rip + block_16bde0]
	andps xmm0, xmm1
	mov ax, 1
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	jae .Lb45a1
	xorps xmm2, xmm2
	xor eax, eax
	ucomiss xmm1, xmm2
	jne .Lb4592
	jnp .Lb45a1
.Lb4592:
	ucomiss xmm0, dword ptr [rip + math_int_16c9d0]
	setae al
	or eax, 65534
.Lb45a1:
	pop rbp
	ret
	.globl inside_b45a3
inside_b45a3:
	mov ax, 2
	ret
	lea rax, [rip + _dsign]
	jmp inside_434d7
	lea rax, [rip + _fdsign]
	jmp inside_434d7
	lea rax, [rip + _dpcomp]
	jmp inside_434d7
	lea rax, [rip + _fdpcomp]
	jmp inside_434d7
	lea rax, [rip + _finite]
	jmp inside_434d7
	lea rax, [rip + _finitef]
	jmp inside_434d7
	lea rax, [rip + return_false_for_double_test]
	jmp inside_434d7
	lea rax, [rip + return_false_for_second_test]
	jmp inside_434d7
	lea rax, [rip + _fpclass]
	jmp inside_434d7
	lea rax, [rip + abs]
	jmp inside_434d7
	lea rax, [rip + llabs]
	jmp inside_434d7
	.size classify_second_float_argument, . - classify_second_float_argument
.endif

// Integer quotient and remainder.
.ifndef FROM_C_div
	.section .text.div,"ax",@progbits
	.globl div
	.type div,@function
div:
	push rbp
	mov rbp, rsp
	mov r8d, edx
	mov eax, ecx
	cdq
	idiv r8d
	shl rdx, 32
	or rax, rdx
	pop rbp
	ret
	.size div, . - div
.endif

// 64-bit quotient and remainder.
.ifndef FROM_C_lldiv
	.section .text.lldiv,"ax",@progbits
	.globl lldiv
	.type lldiv,@function
lldiv:
	push rbp
	mov rbp, rsp
	mov rax, rdx
	cqo
	idiv r8
	mov qword ptr [rcx], rax
	mov qword ptr [rcx + 8], rdx
	mov rax, rcx
	pop rbp
	ret
	.size lldiv, . - lldiv
.endif

// Swaps the two bytes of a 16-bit value.
.ifndef FROM_C_crt_byteswap_ushort
	.section .text.crt_byteswap_ushort,"ax",@progbits
	.globl crt_byteswap_ushort
	.type crt_byteswap_ushort,@function
crt_byteswap_ushort:
	push rbp
	mov rbp, rsp
	mov eax, ecx
	rol ax, 8
	pop rbp
	ret
	lea rax, [rip + crt_byteswap_ulong]
	jmp inside_434d7
	lea rax, [rip + crt_byteswap_uint64]
	jmp inside_434d7
	lea rax, [rip + crt_rotl]
	jmp inside_434d7
	lea rax, [rip + crt_rotl64]
	jmp inside_434d7
	lea rax, [rip + crt_rotr]
	jmp inside_434d7
	lea rax, [rip + crt_rotr64]
	jmp inside_434d7
	lea rax, [rip + _control87]
	jmp inside_434d7
	lea rax, [rip + inside_b585a]
	jmp inside_434d7
	lea rax, [rip + _controlfp_s]
	jmp inside_434d7
	lea rax, [rip + _controlfp]
	jmp inside_434d7
	lea rax, [rip + _clearfp]
	jmp inside_434d7
	lea rax, [rip + _statusfp]
	jmp inside_434d7
	lea rax, [rip + _fpreset]
	jmp inside_434d7
	lea rax, [rip + fegetround]
	jmp inside_434d7
	lea rax, [rip + fesetround]
	jmp inside_434d7
	lea rax, [rip + feclearexcept]
	jmp inside_434d7
	lea rax, [rip + fetestexcept]
	jmp inside_434d7
	lea rax, [rip + fegetenv]
	jmp inside_434d7
	lea rax, [rip + fesetenv]
	jmp inside_434d7
	lea rax, [rip + reset_float_environment]
	jmp inside_434d7
	lea rax, [rip + feupdateenv]
	jmp inside_434d7
	lea rax, [rip + fegetexceptflag]
	jmp inside_434d7
	lea rax, [rip + fesetexceptflag]
	jmp inside_434d7
	lea rax, [rip + feraiseexcept]
	jmp inside_434d7
	lea rax, [rip + __fpe_flt_rounds]
	jmp inside_434d7
	lea rax, [rip + _matherr]
	jmp inside_434d7
	lea rax, [rip + _set_SSE2_enable]
	jmp inside_434d7
	lea rax, [rip + get_sse2_enable_flag]
	jmp inside_434d7
	lea rax, [rip + _logbf]
	jmp inside_434d7
	lea rax, [rip + _fpclassf]
	jmp inside_434d7
	.size crt_byteswap_ushort, . - crt_byteswap_ushort
.endif

// Passes to the sine routine.
.ifndef FROM_C_call_sine
	.section .text.call_sine,"ax",@progbits
	.globl call_sine
	.type call_sine,@function
call_sine:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp import_thunk_math_260
	.size call_sine, . - call_sine
.endif

// Passes to the cosine routine.
.ifndef FROM_C_call_cosine
	.section .text.call_cosine,"ax",@progbits
	.globl call_cosine
	.type call_cosine,@function
call_cosine:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp import_thunk_math_1d8
	.size call_cosine, . - call_cosine
.endif

// Unsure: passes to the routine after cosine, probably tangent.
.ifndef FROM_C_call_tangent
	.section .text.call_tangent,"ax",@progbits
	.globl call_tangent
	.type call_tangent,@function
call_tangent:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp import_thunk_math_288
	.size call_tangent, . - call_tangent
.endif

// Unsure: passes to a math routine, probably arc sine.
.ifndef FROM_C_call_arc_sine
	.section .text.call_arc_sine,"ax",@progbits
	.globl call_arc_sine
	.type call_arc_sine,@function
call_arc_sine:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp import_thunk_math_1a0
	.size call_arc_sine, . - call_arc_sine
.endif

// Unsure: passes to a math routine, probably arc cosine.
.ifndef FROM_C_call_arc_cosine
	.section .text.call_arc_cosine,"ax",@progbits
	.globl call_arc_cosine
	.type call_arc_cosine,@function
call_arc_cosine:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp import_thunk_math_190
	.size call_arc_cosine, . - call_arc_cosine
.endif

// Unsure: passes to a math routine, probably arc tangent.
.ifndef FROM_C_call_arc_tangent
	.section .text.call_arc_tangent,"ax",@progbits
	.globl call_arc_tangent
	.type call_arc_tangent,@function
call_arc_tangent:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp import_thunk_math_1b0
	.size call_arc_tangent, . - call_arc_tangent
.endif

// Passes to the two argument arc tangent routine.
.ifndef FROM_C_call_arc_tangent2
	.section .text.call_arc_tangent2,"ax",@progbits
	.globl call_arc_tangent2
	.type call_arc_tangent2,@function
call_arc_tangent2:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp import_thunk_math_1c0
	.size call_arc_tangent2, . - call_arc_tangent2
.endif

// Unsure: passes to a math routine, probably hyperbolic sine.
.ifndef FROM_C_call_hyperbolic_sine
	.section .text.call_hyperbolic_sine,"ax",@progbits
	.globl call_hyperbolic_sine
	.type call_hyperbolic_sine,@function
call_hyperbolic_sine:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp import_thunk_math_250
	.size call_hyperbolic_sine, . - call_hyperbolic_sine
.endif

// Unsure: passes to a math routine, probably hyperbolic cosine.
.ifndef FROM_C_call_hyperbolic_cosine
	.section .text.call_hyperbolic_cosine,"ax",@progbits
	.globl call_hyperbolic_cosine
	.type call_hyperbolic_cosine,@function
call_hyperbolic_cosine:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp import_thunk_math_1e8
	.size call_hyperbolic_cosine, . - call_hyperbolic_cosine
.endif

// Unsure: passes to a math routine, probably hyperbolic tangent.
.ifndef FROM_C_call_hyperbolic_tangent
	.section .text.call_hyperbolic_tangent,"ax",@progbits
	.globl call_hyperbolic_tangent
	.type call_hyperbolic_tangent,@function
call_hyperbolic_tangent:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp import_thunk_math_220
	.size call_hyperbolic_tangent, . - call_hyperbolic_tangent
.endif

// Unsure: passes to another math routine.
.ifndef FROM_C_call_inverse_hyperbolic_routine
	.section .text.call_inverse_hyperbolic_routine,"ax",@progbits
	.globl call_inverse_hyperbolic_routine
	.type call_inverse_hyperbolic_routine,@function
call_inverse_hyperbolic_routine:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp import_thunk_math_208
	.size call_inverse_hyperbolic_routine, . - call_inverse_hyperbolic_routine
.endif

// Unsure: passes its argument to a math routine used by the complex functions.
.ifndef FROM_C_call_exponential_family_double
	.section .text.call_exponential_family_double,"ax",@progbits
	.globl call_exponential_family_double
	.type call_exponential_family_double,@function
call_exponential_family_double:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp compute_sinh_guarded
	.size call_exponential_family_double, . - call_exponential_family_double
.endif

// Unsure: float wrapper of that routine.
.ifndef FROM_C_call_exponential_family_float
	.section .text.call_exponential_family_float,"ax",@progbits
	.globl call_exponential_family_float
	.type call_exponential_family_float,@function
call_exponential_family_float:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call compute_sinh_guarded
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size call_exponential_family_float, . - call_exponential_family_float
.endif

// Unsure: short math routine whose body the card does not show.
.ifndef FROM_C_return_inline_math_result
	.section .text.return_inline_math_result,"ax",@progbits
	.globl return_inline_math_result
	.type return_inline_math_result,@function
return_inline_math_result:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp make_nan_or_zero
	int3
	.size return_inline_math_result, . - return_inline_math_result
.endif

// Unsure: float wrapper of a math routine used by the complex functions.
.ifndef FROM_C_call_hyperbolic_kernel_float
	.section .text.call_hyperbolic_kernel_float,"ax",@progbits
	.globl call_hyperbolic_kernel_float
	.type call_hyperbolic_kernel_float,@function
call_hyperbolic_kernel_float:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call make_nan_or_zero
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size call_hyperbolic_kernel_float, . - call_hyperbolic_kernel_float
.endif

// Unsure: passes two doubles to a math routine.
.ifndef FROM_C_call_binary_math_double
	.section .text.call_binary_math_double,"ax",@progbits
	.globl call_binary_math_double
	.type call_binary_math_double,@function
call_binary_math_double:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp check_atanh_domain
	int3
	.size call_binary_math_double, . - call_binary_math_double
.endif

// Unsure: float wrapper of that two argument routine.
.ifndef FROM_C_call_binary_math_float
	.section .text.call_binary_math_float,"ax",@progbits
	.globl call_binary_math_float
	.type call_binary_math_float,@function
call_binary_math_float:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call check_atanh_domain
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size call_binary_math_float, . - call_binary_math_float
.endif

// Unsure: passes one double to a math routine.
.ifndef FROM_C_call_unary_math_double
	.section .text.call_unary_math_double,"ax",@progbits
	.globl call_unary_math_double
	.type call_unary_math_double,@function
call_unary_math_double:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp asinh
	int3
	.size call_unary_math_double, . - call_unary_math_double
.endif

// Unsure: float wrapper of that routine.
.ifndef FROM_C_call_unary_math_float
	.section .text.call_unary_math_float,"ax",@progbits
	.globl call_unary_math_float
	.type call_unary_math_float,@function
call_unary_math_float:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call asinh
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size call_unary_math_float, . - call_unary_math_float
.endif

// Unsure: short math routine whose body the card does not show.
.ifndef FROM_C_return_second_inline_result
	.section .text.return_second_inline_result,"ax",@progbits
	.globl return_second_inline_result
	.type return_second_inline_result,@function
return_second_inline_result:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp acosh
	int3
	.size return_second_inline_result, . - return_second_inline_result
.endif

// Unsure: float wrapper of another one argument math routine.
.ifndef FROM_C_call_second_unary_float
	.section .text.call_second_unary_float,"ax",@progbits
	.globl call_second_unary_float
	.type call_second_unary_float,@function
call_second_unary_float:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call acosh
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size call_second_unary_float, . - call_second_unary_float
.endif

// Unsure: passes two doubles to another math routine.
.ifndef FROM_C_call_second_binary_double
	.section .text.call_second_binary_double,"ax",@progbits
	.globl call_second_binary_double
	.type call_second_binary_double,@function
call_second_binary_double:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp atanh
	int3
	.size call_second_binary_double, . - call_second_binary_double
.endif

// Unsure: float wrapper of that routine.
.ifndef FROM_C_call_second_binary_float
	.section .text.call_second_binary_float,"ax",@progbits
	.globl call_second_binary_float
	.type call_second_binary_float,@function
call_second_binary_float:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call atanh
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size call_second_binary_float, . - call_second_binary_float
.endif

// Passes three doubles to the fused multiply add routine.
.ifndef FROM_C_fma_double
	.section .text.fma_double,"ax",@progbits
	.globl fma_double
	.type fma_double,@function
fma_double:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp expm1_or_passthrough
	int3
	.size fma_double, . - fma_double
.endif

// Float wrapper of the three argument routine.
.ifndef FROM_C_fma_float
	.section .text.fma_float,"ax",@progbits
	.globl fma_float
	.type fma_float,@function
fma_float:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call expm1_or_passthrough
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size fma_float, . - fma_float
.endif

// Unsure: passes one double to another math routine.
.ifndef FROM_C_call_third_unary_double
	.section .text.call_third_unary_double,"ax",@progbits
	.globl call_third_unary_double
	.type call_third_unary_double,@function
call_third_unary_double:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp call_math_import_for_double
	int3
	.size call_third_unary_double, . - call_third_unary_double
.endif

// Unsure: float routine that returns its value through an inline step.
.ifndef FROM_C_return_float_from_inline_math
	.section .text.return_float_from_inline_math,"ax",@progbits
	.globl return_float_from_inline_math
	.type return_float_from_inline_math,@function
return_float_from_inline_math:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call call_math_import_for_double
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size return_float_from_inline_math, . - return_float_from_inline_math
.endif

// Unsure: passes to another math routine.
.ifndef FROM_C_call_argumentless_math_routine
	.section .text.call_argumentless_math_routine,"ax",@progbits
	.globl call_argumentless_math_routine
	.type call_argumentless_math_routine,@function
call_argumentless_math_routine:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp import_thunk_math_238
	int3
	.size call_argumentless_math_routine, . - call_argumentless_math_routine
.endif

// Returns its float argument.
.ifndef FROM_C_return_float_unchanged
	.section .text.return_float_unchanged,"ax",@progbits
	.globl return_float_unchanged
	.type return_float_unchanged,@function
return_float_unchanged:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call import_thunk_math_238
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size return_float_unchanged, . - return_float_unchanged
.endif

// Passes to the logarithm routine.
.ifndef FROM_C_log_double
	.section .text.log_double,"ax",@progbits
	.globl log_double
	.type log_double,@function
log_double:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp fmod_by_constant
	int3
	.size log_double, . - log_double
.endif

// Float wrapper of the logarithm.
.ifndef FROM_C_log_float
	.section .text.log_float,"ax",@progbits
	.globl log_float
	.type log_float,@function
log_float:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call fmod_by_constant
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size log_float, . - log_float
.endif

// Unsure: passes to the routine used like log1p by clog.
.ifndef FROM_C_log1p_double
	.section .text.log1p_double,"ax",@progbits
	.globl log1p_double
	.type log1p_double,@function
log1p_double:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp compute_log1p_guarded
	int3
	.size log1p_double, . - log1p_double
.endif

// Unsure: float wrapper of that routine.
.ifndef FROM_C_log1p_float
	.section .text.log1p_float,"ax",@progbits
	.globl log1p_float
	.type log1p_float,@function
log1p_float:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call compute_log1p_guarded
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size log1p_float, . - log1p_float
.endif

// Handles zero and infinity before extracting the exponent.
.ifndef FROM_C_compute_binary_exponent
	.section .text.compute_binary_exponent,"ax",@progbits
	.globl compute_binary_exponent
	.type compute_binary_exponent,@function
compute_binary_exponent:
	xorpd xmm1, xmm1
	ucomisd xmm0, xmm1
	jne .Lb499b
	jp .Lb499b
	movsd xmm1, qword ptr [rip + math_long_16d178]
	.byte 0xeb,0x57
.Lb499b:
	movapd xmm2, xmmword ptr [rip + block_16b0e0]
	andpd xmm2, xmm0
	movsd xmm1, qword ptr [rip + long_16d0d0]
	ucomisd xmm2, xmm1
	.byte 0x73,0x3d
	ucomisd xmm0, xmm0
	.byte 0x7a,0x3c
	ucomisd xmm2, qword ptr [rip + long_16d0d0]
	.byte 0x74,0x25
	.size compute_binary_exponent, . - compute_binary_exponent
.endif

// Returns the binary exponent of a number as a double.
.ifndef FROM_C_return_exponent_as_double
	.section .text.return_exponent_as_double,"ax",@progbits
	.globl return_exponent_as_double
	.type return_exponent_as_double,@function
return_exponent_as_double:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 12]
	mov rdi, rbx
	call frexp_or_zero
	mov eax, dword ptr [rbx]
	dec eax
	xorps xmm1, xmm1
	cvtsi2sd xmm1, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp .Lb49f2
	.globl inside_b49ea
inside_b49ea:
	movsd xmm1, qword ptr [rip + long_16d228]
	.globl inside_b49f2
inside_b49f2:
.Lb49f2:
	movapd xmm0, xmm1
	ret
	.globl inside_b49f7
inside_b49f7:
	movapd xmm1, xmm0
	jmp .Lb49f2
	.size return_exponent_as_double, . - return_exponent_as_double
.endif

// Returns the binary exponent as an integer with special values.
.ifndef FROM_C_ilogb
	.section .text.ilogb,"ax",@progbits
	.globl ilogb
	.type ilogb,@function
ilogb:
	mov eax, 2147483648
	xorpd xmm1, xmm1
	ucomisd xmm0, xmm1
	jne .Lb4a0f
	jp .Lb4a0f
	ret
.Lb4a0f:
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	andpd xmm1, xmm0
	ucomisd xmm1, qword ptr [rip + long_16d0d0]
	.byte 0x74,0x1d
	.size ilogb, . - ilogb
.endif

// Gets the exponent with frexp and subtracts one.
.ifndef FROM_C_extract_integer_exponent
	.section .text.extract_integer_exponent,"ax",@progbits
	.globl extract_integer_exponent
	.type extract_integer_exponent,@function
extract_integer_exponent:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 12]
	mov rdi, rbx
	call frexp_or_zero
	mov eax, dword ptr [rbx]
	dec eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.globl inside_b4a42
inside_b4a42:
	mov eax, 2147483647
	ret
	.size extract_integer_exponent, . - extract_integer_exponent
.endif

// Float form of logb.
.ifndef FROM_C_logbf
	.section .text.logbf,"ax",@progbits
	.globl logbf
	.type logbf,@function
logbf:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call compute_binary_exponent
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size logbf, . - logbf
.endif

// Square root.
.ifndef FROM_C_crt_sqrt_b4a5b
	.section .text.crt_sqrt_b4a5b,"ax",@progbits
	.globl crt_sqrt_b4a5b
	.type crt_sqrt_b4a5b,@function
crt_sqrt_b4a5b:
	push rbp
	mov rbp, rsp
	sqrtsd xmm0, xmm0
	pop rbp
	ret
	int3
	.size crt_sqrt_b4a5b, . - crt_sqrt_b4a5b
.endif

// Float square root.
.ifndef FROM_C_crt_sqrtf
	.section .text.crt_sqrtf,"ax",@progbits
	.globl crt_sqrtf
	.type crt_sqrtf,@function
crt_sqrtf:
	push rbp
	mov rbp, rsp
	sqrtss xmm0, xmm0
	pop rbp
	ret
	.size crt_sqrtf, . - crt_sqrtf
.endif

// Unsure: passes to a math routine, probably the cube root.
.ifndef FROM_C_cbrt_b4a70
	.section .text.cbrt_b4a70,"ax",@progbits
	.globl cbrt_b4a70
	.type cbrt_b4a70,@function
cbrt_b4a70:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp cbrt_if_nonzero
	.size cbrt_b4a70, . - cbrt_b4a70
.endif

// Unsure: float wrapper, probably of the cube root.
.ifndef FROM_C_cbrtf
	.section .text.cbrtf,"ax",@progbits
	.globl cbrtf
	.type cbrtf,@function
cbrtf:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call cbrt_if_nonzero
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size cbrtf, . - cbrtf
.endif

// Passes to the hypotenuse routine.
.ifndef FROM_C_hypot_b4a8d
	.section .text.hypot_b4a8d,"ax",@progbits
	.globl hypot_b4a8d
	.type hypot_b4a8d,@function
hypot_b4a8d:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp hypot
	int3
	.size hypot_b4a8d, . - hypot_b4a8d
.endif

// Float hypotenuse.
.ifndef FROM_C_hypotf_b4a98
	.section .text.hypotf_b4a98,"ax",@progbits
	.globl hypotf_b4a98
	.type hypotf_b4a98,@function
hypotf_b4a98:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	cvtss2sd xmm1, xmm1
	call hypot
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size hypotf_b4a98, . - hypotf_b4a98
.endif

// Clears the sign of a double.
.ifndef FROM_C_crt_fabs
	.section .text.crt_fabs,"ax",@progbits
	.globl crt_fabs
	.type crt_fabs,@function
crt_fabs:
	push rbp
	mov rbp, rsp
	andps xmm0, xmmword ptr [rip + block_16b0e0]
	pop rbp
	ret
	.size crt_fabs, . - crt_fabs
.endif

// Clears the sign of a float.
.ifndef FROM_C_crt_fabsf
	.section .text.crt_fabsf,"ax",@progbits
	.globl crt_fabsf
	.type crt_fabsf,@function
crt_fabsf:
	push rbp
	mov rbp, rsp
	andps xmm0, xmmword ptr [rip + block_16bde0]
	pop rbp
	ret
	.size crt_fabsf, . - crt_fabsf
.endif

// Rounds a double down.
.ifndef FROM_C_floor
	.section .text.floor,"ax",@progbits
	.globl floor
	.type floor,@function
floor:
	push rbp
	mov rbp, rsp
	roundsd xmm0, xmm0, 9
	pop rbp
	ret
	int3
	.size floor, . - floor
.endif

// Rounds a float down.
.ifndef FROM_C_floorf
	.section .text.floorf,"ax",@progbits
	.globl floorf
	.type floorf,@function
floorf:
	push rbp
	mov rbp, rsp
	roundss xmm0, xmm0, 9
	pop rbp
	ret
	.size floorf, . - floorf
.endif

// Rounds a double up.
.ifndef FROM_C_ceil
	.section .text.ceil,"ax",@progbits
	.globl ceil
	.type ceil,@function
ceil:
	push rbp
	mov rbp, rsp
	roundsd xmm0, xmm0, 10
	pop rbp
	ret
	.size ceil, . - ceil
.endif

// Rounds a float up.
.ifndef FROM_C_ceilf
	.section .text.ceilf,"ax",@progbits
	.globl ceilf
	.type ceilf,@function
ceilf:
	push rbp
	mov rbp, rsp
	roundss xmm0, xmm0, 10
	pop rbp
	ret
	.size ceilf, . - ceilf
.endif

// Rounds a double toward zero.
.ifndef FROM_C_trunc
	.section .text.trunc,"ax",@progbits
	.globl trunc
	.type trunc,@function
trunc:
	push rbp
	mov rbp, rsp
	roundsd xmm0, xmm0, 11
	pop rbp
	ret
	.size trunc, . - trunc
.endif

// Rounds a float toward zero.
.ifndef FROM_C_truncf
	.section .text.truncf,"ax",@progbits
	.globl truncf
	.type truncf,@function
truncf:
	push rbp
	mov rbp, rsp
	roundss xmm0, xmm0, 11
	pop rbp
	ret
	.size truncf, . - truncf
.endif

// Rounds a double to nearest, halves away from zero.
.ifndef FROM_C_round
	.section .text.round,"ax",@progbits
	.globl round
	.type round,@function
round:
	push rbp
	mov rbp, rsp
	movapd xmm1, xmm0
	roundsd xmm0, xmm0, 11
	subsd xmm1, xmm0
	ucomisd xmm1, qword ptr [rip + long_16d1c8]
	jae .Lb4b55
	movsd xmm2, qword ptr [rip + long_16d040]
	addsd xmm2, xmm0
	cmplesd xmm1, qword ptr [rip + math_long_16d190]
	andpd xmm2, xmm1
	andnpd xmm1, xmm0
	orpd xmm1, xmm2
	movapd xmm0, xmm1
	jmp .Lb4b5d
.Lb4b55:
	addsd xmm0, qword ptr [rip + long_16d138]
.Lb4b5d:
	pop rbp
	ret
	int3
	.size round, . - round
.endif

// Float form of round.
.ifndef FROM_C_roundf
	.section .text.roundf,"ax",@progbits
	.globl roundf
	.type roundf,@function
roundf:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm1, xmm0
	xorps xmm0, xmm0
	roundsd xmm0, xmm1, 11
	subsd xmm1, xmm0
	ucomisd xmm1, qword ptr [rip + long_16d1c8]
	jae .Lb4ba6
	movsd xmm2, qword ptr [rip + long_16d040]
	addsd xmm2, xmm0
	cmplesd xmm1, qword ptr [rip + math_long_16d190]
	andpd xmm2, xmm1
	andnpd xmm1, xmm0
	orpd xmm1, xmm2
	movapd xmm0, xmm1
	jmp .Lb4bae
.Lb4ba6:
	addsd xmm0, qword ptr [rip + long_16d138]
.Lb4bae:
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size roundf, . - roundf
.endif

// Rounds a double in the current mode.
.ifndef FROM_C_nearbyint
	.section .text.nearbyint,"ax",@progbits
	.globl nearbyint
	.type nearbyint,@function
nearbyint:
	push rbp
	mov rbp, rsp
	roundsd xmm0, xmm0, 4
	pop rbp
	ret
	.size nearbyint, . - nearbyint
.endif

// Rounds a float in the current mode.
.ifndef FROM_C_nearbyintf
	.section .text.nearbyintf,"ax",@progbits
	.globl nearbyintf
	.type nearbyintf,@function
nearbyintf:
	push rbp
	mov rbp, rsp
	roundss xmm0, xmm0, 4
	pop rbp
	ret
	.size nearbyintf, . - nearbyintf
.endif

// Joins magnitude and sign of two doubles.
.ifndef FROM_C_copysign
	.section .text.copysign,"ax",@progbits
	.globl copysign
	.type copysign,@function
copysign:
	push rbp
	mov rbp, rsp
	andps xmm1, xmmword ptr [rip + block_16c180]
	andps xmm0, xmmword ptr [rip + block_16b0e0]
	orps xmm0, xmm1
	pop rbp
	ret
	int3
	.size copysign, . - copysign
.endif

// Joins magnitude and sign of two floats.
.ifndef FROM_C_copysignf
	.section .text.copysignf,"ax",@progbits
	.globl copysignf
	.type copysignf,@function
copysignf:
	push rbp
	mov rbp, rsp
	andps xmm1, xmmword ptr [rip + block_16c1e0]
	andps xmm0, xmmword ptr [rip + block_16bde0]
	orps xmm0, xmm1
	pop rbp
	ret
	.size copysignf, . - copysignf
.endif

// Smaller of two doubles, ignoring NaN.
.ifndef FROM_C_fmin
	.section .text.fmin,"ax",@progbits
	.globl fmin
	.type fmin,@function
fmin:
	push rbp
	mov rbp, rsp
	movapd xmm2, xmm0
	cmpunordsd xmm2, xmm0
	movapd xmm3, xmm2
	andpd xmm3, xmm1
	minsd xmm1, xmm0
	andnpd xmm2, xmm1
	orpd xmm2, xmm3
	movapd xmm0, xmm2
	pop rbp
	ret
	.size fmin, . - fmin
.endif

// Smaller of two floats.
.ifndef FROM_C_fminf
	.section .text.fminf,"ax",@progbits
	.globl fminf
	.type fminf,@function
fminf:
	push rbp
	mov rbp, rsp
	movaps xmm2, xmm0
	cmpunordss xmm2, xmm0
	movaps xmm3, xmm2
	andps xmm3, xmm1
	minss xmm1, xmm0
	andnps xmm2, xmm1
	orps xmm2, xmm3
	movaps xmm0, xmm2
	pop rbp
	ret
	.size fminf, . - fminf
.endif

// Larger of two doubles.
.ifndef FROM_C_fmax
	.section .text.fmax,"ax",@progbits
	.globl fmax
	.type fmax,@function
fmax:
	push rbp
	mov rbp, rsp
	movapd xmm2, xmm0
	cmpunordsd xmm2, xmm0
	movapd xmm3, xmm2
	andpd xmm3, xmm1
	maxsd xmm1, xmm0
	andnpd xmm2, xmm1
	orpd xmm2, xmm3
	movapd xmm0, xmm2
	pop rbp
	ret
	.size fmax, . - fmax
.endif

// Larger of two floats.
.ifndef FROM_C_fmaxf
	.section .text.fmaxf,"ax",@progbits
	.globl fmaxf
	.type fmaxf,@function
fmaxf:
	push rbp
	mov rbp, rsp
	movaps xmm2, xmm0
	cmpunordss xmm2, xmm0
	movaps xmm3, xmm2
	andps xmm3, xmm1
	maxss xmm1, xmm0
	andnps xmm2, xmm1
	orps xmm2, xmm3
	movaps xmm0, xmm2
	pop rbp
	ret
	.size fmaxf, . - fmaxf
.endif

// Positive difference of doubles.
.ifndef FROM_C_fdim
	.section .text.fdim,"ax",@progbits
	.globl fdim
	.type fdim,@function
fdim:
	push rbp
	mov rbp, rsp
	ucomisd xmm0, xmm1
	jp .Lb4cac
	movapd xmm2, xmm0
	subsd xmm2, xmm1
	cmpltsd xmm1, xmm0
	andpd xmm1, xmm2
	movapd xmm0, xmm1
.Lb4caa:
	pop rbp
	ret
.Lb4cac:
	addsd xmm0, xmm1
	jmp .Lb4caa
	.size fdim, . - fdim
.endif

// Positive difference of floats.
.ifndef FROM_C_fdimf
	.section .text.fdimf,"ax",@progbits
	.globl fdimf
	.type fdimf,@function
fdimf:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm2, xmm0
	cvtss2sd xmm3, xmm1
	ucomiss xmm0, xmm1
	jp .Lb4cd8
	ja .Lb4ccb
	xorpd xmm2, xmm2
	jmp .Lb4ccf
.Lb4ccb:
	subsd xmm2, xmm3
.Lb4ccf:
	xorps xmm0, xmm0
	cvtsd2ss xmm0, xmm2
	pop rbp
	ret
.Lb4cd8:
	addsd xmm2, xmm3
	jmp .Lb4ccf
	.size fdimf, . - fdimf
.endif

// IEEE remainder of doubles.
.ifndef FROM_C_remainder
	.section .text.remainder,"ax",@progbits
	.globl remainder
	.type remainder,@function
remainder:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rdi, [rbp - 4]
	call compute_remainder_quotient
	add rsp, 16
	pop rbp
	ret
	.size remainder, . - remainder
.endif

// Computes remainder and quotient bits.
.ifndef FROM_C_compute_remainder_quotient
	.section .text.compute_remainder_quotient,"ax",@progbits
	.globl compute_remainder_quotient
	.type compute_remainder_quotient,@function
compute_remainder_quotient:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov rbx, rdi
	movapd xmm2, xmm0
	movapd xmm0, xmmword ptr [rip + block_16b0e0]
	movapd xmmword ptr [rbp - 64], xmm1
	andpd xmm1, xmm0
	movapd xmmword ptr [rbp - 32], xmm1
	movapd xmmword ptr [rbp - 48], xmm2
	andpd xmm0, xmm2
	mulsd xmm1, qword ptr [rip + math_long_16d120]
	call import_thunk_math_208
	movapd xmm2, xmmword ptr [rbp - 32]
	xor ecx, ecx
	mov edx, 4
	xor eax, eax
.Lb4d3f:
	xorps xmm1, xmm1
	cvtsi2sd xmm1, edx
	mulsd xmm1, xmm2
	ucomisd xmm0, xmm1
	jb .Lb4d54
	subsd xmm0, xmm1
.Lb4d54:
	mov esi, edx
	cmovb esi, ecx
	add eax, esi
	mov esi, edx
	shr esi, 31
	add esi, edx
	sar esi
	inc edx
	cmp edx, 3
	mov edx, esi
	jae .Lb4d3f
	movapd xmm1, xmm0
	addsd xmm1, xmm0
	ucomisd xmm1, xmm2
	ja .Lb4d8a
	ucomisd xmm1, xmm2
	jne .Lb4d90
	jp .Lb4d90
	mov ecx, eax
	and ecx, 1
	je .Lb4d90
.Lb4d8a:
	subsd xmm0, xmm2
	inc eax
.Lb4d90:
	xorpd xmm1, xmm1
	movapd xmm2, xmmword ptr [rbp - 64]
	cmpnltpd xmm2, xmm1
	movdqa xmm3, xmmword ptr [rbp - 48]
	movq rcx, xmm3
	cmpltpd xmm3, xmm1
	xorpd xmm3, xmm2
	movd edx, xmm3
	mov esi, eax
	neg esi
	test dl, 1
	cmovne esi, eax
	mov dword ptr [rbx], esi
	test rcx, rcx
	jns .Lb4dce
	xorpd xmm0, xmmword ptr [rip + block_16c180]
.Lb4dce:
	add rsp, 56
	pop rbx
	pop rbp
	ret
	int3
	.size compute_remainder_quotient, . - compute_remainder_quotient
.endif

// IEEE remainder of floats.
.ifndef FROM_C_remainderf
	.section .text.remainderf,"ax",@progbits
	.globl remainderf
	.type remainderf,@function
remainderf:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	cvtss2sd xmm0, xmm0
	cvtss2sd xmm1, xmm1
	lea rdi, [rbp - 4]
	call compute_remainder_quotient
	cvtsd2ss xmm0, xmm0
	add rsp, 16
	pop rbp
	ret
	.size remainderf, . - remainderf
.endif

// Multiplies and adds.
.ifndef FROM_C_fma
	.section .text.fma,"ax",@progbits
	.globl fma
	.type fma,@function
fma:
	push rbp
	mov rbp, rsp
	vfmadd213sd xmm0, xmm1, xmm2
	pop rbp
	ret
	.size fma, . - fma
.endif

// Float multiply and add.
.ifndef FROM_C_fmaf
	.section .text.fmaf,"ax",@progbits
	.globl fmaf
	.type fmaf,@function
fmaf:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	cvtss2sd xmm1, xmm1
	cvtss2sd xmm2, xmm2
	call fma
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size fmaf, . - fmaf
.endif

// Error function.
.ifndef FROM_C_erf
	.section .text.erf,"ax",@progbits
	.globl erf
	.type erf,@function
erf:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	movapd xmm6, xmm0
	ucomisd xmm0, xmm0
	jp .Lb4eba
	movapd xmm3, xmmword ptr [rip + block_16b0e0]
	andpd xmm3, xmm6
	ucomisd xmm3, qword ptr [rip + math_long_16d080]
	jbe .Lb4e62
	ucomisd xmm3, qword ptr [rip + math_long_16d048]
	jbe .Lb4ec3
	movsd xmm0, qword ptr [rip + long_16d138]
	jmp .Lb4f39
.Lb4e62:
	movapd xmm0, xmmword ptr [rip + block_16c180]
	xorpd xmm0, xmm6
	mulsd xmm0, xmm6
	movsd xmm1, qword ptr [rip + long_16d138]
	mov eax, 3
	movapd xmm2, xmm1
	movapd xmm3, xmm6
.Lb4e87:
	movapd xmm4, xmm0
	divsd xmm4, xmm2
	mulsd xmm3, xmm4
	xorps xmm4, xmm4
	cvtsi2sd xmm4, eax
	movapd xmm5, xmm3
	divsd xmm5, xmm4
	addsd xmm6, xmm5
	addsd xmm2, xmm1
	add eax, 2
	cmp eax, 121
	jne .Lb4e87
	mulsd xmm6, qword ptr [rip + math_long_16d018]
.Lb4eba:
	movapd xmm0, xmm6
	jmp .Lb4f4d
.Lb4ec3:
	movapd xmmword ptr [rbp - 48], xmm6
	xorpd xmm2, xmm2
	mov eax, 61
	movsd xmm0, qword ptr [rip + long_16d1c8]
.Lb4ed9:
	dec eax
	movapd xmm1, xmm2
	xorps xmm2, xmm2
	cvtsi2sd xmm2, eax
	mulsd xmm2, xmm0
	addsd xmm1, xmm3
	divsd xmm2, xmm1
	cmp eax, 1
	ja .Lb4ed9
	movapd xmm0, xmmword ptr [rip + block_16c180]
	xorpd xmm0, xmm3
	mulsd xmm0, xmm3
	movapd xmmword ptr [rbp - 32], xmm3
	movsd qword ptr [rbp - 8], xmm2
	call import_thunk_math_1e8
	divsd xmm0, qword ptr [rip + math_long_16d0f0]
	movsd xmm1, qword ptr [rbp - 8]
	addsd xmm1, qword ptr [rbp - 32]
	divsd xmm0, xmm1
	addsd xmm0, qword ptr [rip + long_16d138]
	movapd xmm6, xmmword ptr [rbp - 48]
.Lb4f39:
	andpd xmm6, xmmword ptr [rip + block_16c180]
	andpd xmm0, xmmword ptr [rip + block_16b0e0]
	orpd xmm0, xmm6
.Lb4f4d:
	add rsp, 48
	pop rbp
	ret
	int3
	.size erf, . - erf
.endif

// Float error function.
.ifndef FROM_C_erff
	.section .text.erff,"ax",@progbits
	.globl erff
	.type erff,@function
erff:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call erf
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size erff, . - erff
.endif

// Complementary error function.
.ifndef FROM_C_erfc
	.section .text.erfc,"ax",@progbits
	.globl erfc
	.type erfc,@function
erfc:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	movapd xmm3, xmm0
	ucomisd xmm0, qword ptr [rip + math_long_16d080]
	jbe .Lb4ff1
	xorpd xmm0, xmm0
	ucomisd xmm3, qword ptr [rip + math_long_16d248]
	ja .Lb500a
	xorpd xmm2, xmm2
	mov eax, 61
	movsd xmm0, qword ptr [rip + long_16d1c8]
.Lb4f9c:
	dec eax
	movapd xmm1, xmm2
	xorps xmm2, xmm2
	cvtsi2sd xmm2, eax
	mulsd xmm2, xmm0
	addsd xmm1, xmm3
	divsd xmm2, xmm1
	cmp eax, 1
	ja .Lb4f9c
	movapd xmm0, xmmword ptr [rip + block_16c180]
	xorpd xmm0, xmm3
	mulsd xmm0, xmm3
	movapd xmmword ptr [rbp - 32], xmm3
	movsd qword ptr [rbp - 8], xmm2
	call import_thunk_math_1e8
	divsd xmm0, qword ptr [rip + math_long_16d200]
	movsd xmm1, qword ptr [rbp - 8]
	addsd xmm1, qword ptr [rbp - 32]
	divsd xmm0, xmm1
	jmp .Lb500a
.Lb4ff1:
	movapd xmm0, xmm3
	call erf
	movapd xmm1, xmm0
	movsd xmm0, qword ptr [rip + long_16d138]
	subsd xmm0, xmm1
.Lb500a:
	add rsp, 32
	pop rbp
	ret
	.size erfc, . - erfc
.endif

// Float complementary error function.
.ifndef FROM_C_erfcf
	.section .text.erfcf,"ax",@progbits
	.globl erfcf
	.type erfcf,@function
erfcf:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call erfc
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size erfcf, . - erfcf
.endif

// Gamma function.
.ifndef FROM_C_tgamma
	.section .text.tgamma,"ax",@progbits
	.globl tgamma
	.type tgamma,@function
tgamma:
.Lb5023:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	movapd xmm2, xmm0
	xorpd xmm0, xmm0
	ucomisd xmm0, xmm2
	xorps xmm0, xmm0
	roundsd xmm0, xmm2, 9
	jb .Lb5077
	ucomisd xmm0, xmm2
	jne .Lb5077
	jp .Lb5077
	xorpd xmm0, xmm0
	ucomisd xmm2, xmm0
	jne .Lb50df
	jp .Lb50df
	andpd xmm2, xmmword ptr [rip + block_16c180]
	orpd xmm2, xmmword ptr [rip + math_block_16c0d0]
	movapd xmm0, xmm2
	jmp .Lb51e8
.Lb5077:
	movsd xmm1, qword ptr [rip + long_16d1c8]
	ucomisd xmm1, xmm2
	jbe .Lb50c8
	movapd xmm0, xmm2
	mulsd xmm0, qword ptr [rip + long_16d380]
	movapd xmmword ptr [rbp - 32], xmm2
	call import_thunk_math_260
	movsd qword ptr [rbp - 8], xmm0
	movsd xmm0, qword ptr [rip + long_16d138]
	subsd xmm0, qword ptr [rbp - 32]
	call .Lb5023
	movsd xmm3, qword ptr [rip + long_16d380]
	mulsd xmm0, qword ptr [rbp - 8]
	divsd xmm3, xmm0
	jmp .Lb51e4
.Lb50c8:
	ucomisd xmm2, qword ptr [rip + math_long_16d280]
	jbe .Lb50ec
	movsd xmm3, qword ptr [rip + long_16d0d0]
	jmp .Lb51e4
.Lb50df:
	movsd xmm3, qword ptr [rip + math_long_16d278]
	jmp .Lb51e4
.Lb50ec:
	movsd xmm1, qword ptr [rip + math_long_16d098]
	ucomisd xmm1, xmm2
	jbe .Lb5137
	ucomisd xmm0, xmm2
	jne .Lb5137
	jp .Lb5137
	ucomisd xmm2, qword ptr [rip + math_long_16d080]
	jbe .Lb51dc
	movsd xmm0, qword ptr [rip + math_long_16d080]
	movsd xmm1, qword ptr [rip + long_16d138]
	movapd xmm3, xmm1
.Lb5124:
	mulsd xmm3, xmm0
	addsd xmm0, xmm1
	ucomisd xmm2, xmm0
	ja .Lb5124
	jmp .Lb51e4
.Lb5137:
	movsd xmm0, qword ptr [rip + math_long_16d198]
	addsd xmm0, xmm2
	movapd xmmword ptr [rbp - 64], xmm0
	movsd xmm1, qword ptr [rip + math_long_16d190]
	addsd xmm1, xmm2
	mulsd xmm1, qword ptr [rip + long_16d1c8]
	movapd xmmword ptr [rbp - 32], xmm2
	call import_thunk_math_250
	movsd xmm1, qword ptr [rip + math_long_16d270]
	movsd qword ptr [rbp - 8], xmm0
	mulsd xmm1, xmm0
	movsd qword ptr [rbp - 40], xmm1
	movapd xmm0, xmmword ptr [rbp - 64]
	xorpd xmm0, xmmword ptr [rip + block_16c180]
	call import_thunk_math_1e8
	movapd xmm4, xmmword ptr [rbp - 32]
	mulsd xmm0, qword ptr [rbp - 40]
	movsd xmm1, qword ptr [rip + math_long_16d288]
	lea rax, [rip + math_data_1bba60]
	xor ecx, ecx
.Lb51a9:
	movsd xmm2, qword ptr [rax]
	xorps xmm3, xmm3
	cvtsi2sd xmm3, ecx
	addsd xmm3, xmm4
	divsd xmm2, xmm3
	addsd xmm1, xmm2
	inc rcx
	add rax, 8
	cmp rcx, 8
	jne .Lb51a9
	movsd xmm3, qword ptr [rbp - 8]
	mulsd xmm3, xmm0
	mulsd xmm3, xmm1
	jmp .Lb51e4
.Lb51dc:
	movsd xmm3, qword ptr [rip + long_16d138]
.Lb51e4:
	movapd xmm0, xmm3
.Lb51e8:
	add rsp, 64
	pop rbp
	ret
	.size tgamma, . - tgamma
.endif

// Float gamma function.
.ifndef FROM_C_tgammaf
	.section .text.tgammaf,"ax",@progbits
	.globl tgammaf
	.type tgammaf,@function
tgammaf:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call tgamma
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size tgammaf, . - tgammaf
.endif

// Logarithm of the gamma function.
.ifndef FROM_C_lgamma
	.section .text.lgamma,"ax",@progbits
	.globl lgamma
	.type lgamma,@function
lgamma:
.Lb5201:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	movapd xmm1, xmm0
	movapd xmm0, xmmword ptr [rip + block_16b0e0]
	andpd xmm0, xmm1
	ucomisd xmm0, qword ptr [rip + long_16d0d0]
	je .Lb524b
	xorpd xmm0, xmm0
	ucomisd xmm0, xmm1
	jb .Lb5254
	xorps xmm0, xmm0
	roundsd xmm0, xmm1, 9
	ucomisd xmm0, xmm1
	jne .Lb5254
	jp .Lb5254
	movsd xmm1, qword ptr [rip + long_16d0d0]
	jmp .Lb5344
.Lb524b:
	mulsd xmm1, xmm1
	jmp .Lb5344
.Lb5254:
	movsd xmm0, qword ptr [rip + long_16d1c8]
	ucomisd xmm0, xmm1
	movapd xmmword ptr [rbp - 32], xmm1
	jbe .Lb52ba
	movapd xmm0, xmm1
	mulsd xmm0, qword ptr [rip + long_16d380]
	call import_thunk_math_260
	andpd xmm0, xmmword ptr [rip + block_16b0e0]
	movsd xmm1, qword ptr [rip + long_16d380]
	divsd xmm1, xmm0
	movapd xmm0, xmm1
	call import_thunk_math_220
	movsd qword ptr [rbp - 8], xmm0
	movsd xmm0, qword ptr [rip + long_16d138]
	subsd xmm0, qword ptr [rbp - 32]
	call .Lb5201
	movsd xmm1, qword ptr [rbp - 8]
	subsd xmm1, xmm0
	jmp .Lb5344
.Lb52ba:
	movsd xmm0, qword ptr [rip + math_long_16d198]
	addsd xmm0, xmm1
	movsd xmm2, qword ptr [rip + math_long_16d190]
	addsd xmm2, xmm1
	movsd qword ptr [rbp - 40], xmm2
	movsd qword ptr [rbp - 8], xmm0
	call import_thunk_math_220
	movapd xmm3, xmmword ptr [rbp - 32]
	movapd xmm4, xmm0
	mulsd xmm4, qword ptr [rbp - 40]
	addsd xmm4, qword ptr [rip + math_long_16d328]
	movsd xmm0, qword ptr [rip + math_long_16d288]
	lea rax, [rip + math_data_1bba60]
	xor ecx, ecx
.Lb5308:
	movsd xmm1, qword ptr [rax]
	xorps xmm2, xmm2
	cvtsi2sd xmm2, ecx
	addsd xmm2, xmm3
	divsd xmm1, xmm2
	addsd xmm0, xmm1
	inc rcx
	add rax, 8
	cmp rcx, 8
	jne .Lb5308
	subsd xmm4, qword ptr [rbp - 8]
	movsd qword ptr [rbp - 32], xmm4
	call import_thunk_math_220
	movapd xmm1, xmm0
	addsd xmm1, qword ptr [rbp - 32]
.Lb5344:
	movapd xmm0, xmm1
	add rsp, 48
	pop rbp
	ret
	.size lgamma, . - lgamma
.endif

// Float log gamma.
.ifndef FROM_C_lgammaf
	.section .text.lgammaf,"ax",@progbits
	.globl lgammaf
	.type lgammaf,@function
lgammaf:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call lgamma
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size lgammaf, . - lgammaf
.endif

// Next double toward a target.
.ifndef FROM_C_nextafter
	.section .text.nextafter,"ax",@progbits
	.globl nextafter
	.type nextafter,@function
nextafter:
	push rbp
	mov rbp, rsp
	ucomisd xmm0, xmm1
	jp .Lb53ba
	jne .Lb536f
	jnp .Lb53b4
.Lb536f:
	xorpd xmm2, xmm2
	ucomisd xmm0, xmm2
	jne .Lb538d
	jp .Lb538d
	andpd xmm1, xmmword ptr [rip + block_16c180]
	orpd xmm1, xmmword ptr [rip + math_block_16c2d0]
	jmp .Lb53b4
.Lb538d:
	movq rax, xmm0
	cmpnltpd xmm2, xmm0
	cmpltpd xmm0, xmm1
	xorpd xmm0, xmm2
	movq rcx, xmm0
	not rcx
	or rcx, 1
	add rcx, rax
	movq xmm1, rcx
.Lb53b4:
	movdqa xmm0, xmm1
	pop rbp
	ret
.Lb53ba:
	addsd xmm1, xmm0
	jmp .Lb53b4
	.size nextafter, . - nextafter
.endif

// Next float toward a target.
.ifndef FROM_C_nextafterf
	.section .text.nextafterf,"ax",@progbits
	.globl nextafterf
	.type nextafterf,@function
nextafterf:
	push rbp
	mov rbp, rsp
	ucomiss xmm0, xmm1
	jp .Lb540b
	jne .Lb53cd
	jnp .Lb5405
.Lb53cd:
	xorps xmm2, xmm2
	ucomiss xmm0, xmm2
	jne .Lb53e7
	jp .Lb53e7
	andps xmm1, xmmword ptr [rip + block_16c1e0]
	orps xmm1, xmmword ptr [rip + block_16b810]
	jmp .Lb5405
.Lb53e7:
	movd eax, xmm0
	cmpnltps xmm2, xmm0
	cmpltps xmm0, xmm1
	xorps xmm0, xmm2
	movd ecx, xmm0
	not ecx
	or ecx, 1
	add ecx, eax
	movd xmm1, ecx
.Lb5405:
	movdqa xmm0, xmm1
	pop rbp
	ret
.Lb540b:
	addss xmm1, xmm0
	jmp .Lb5405
	.size nextafterf, . - nextafterf
.endif

// Next float toward a double target.
.ifndef FROM_C_nexttowardf
	.section .text.nexttowardf,"ax",@progbits
	.globl nexttowardf
	.type nexttowardf,@function
nexttowardf:
	push rbp
	mov rbp, rsp
	movaps xmm2, xmm0
	cvtss2sd xmm3, xmm0
	ucomisd xmm3, xmm1
	ja .Lb5427
	movaps xmm0, xmm2
	jmp .Lb542f
.Lb5427:
	movss xmm0, dword ptr [rip + math_int_16c624]
.Lb542f:
	ucomisd xmm1, xmm3
	jbe .Lb543d
	movss xmm0, dword ptr [rip + int_16c7dc]
.Lb543d:
	ucomiss xmm0, xmm2
	jp .Lb5481
	jne .Lb5446
	jnp .Lb547f
.Lb5446:
	xorpd xmm1, xmm1
	ucomiss xmm2, xmm1
	jne .Lb5461
	jp .Lb5461
	andps xmm0, xmmword ptr [rip + block_16c1e0]
	orps xmm0, xmmword ptr [rip + block_16b810]
	jmp .Lb547f
.Lb5461:
	movd eax, xmm2
	cmpnltps xmm1, xmm2
	cmpltps xmm2, xmm0
	xorps xmm2, xmm1
	movd ecx, xmm2
	not ecx
	or ecx, 1
	add ecx, eax
	movd xmm0, ecx
.Lb547f:
	pop rbp
	ret
.Lb5481:
	addss xmm0, xmm2
	jmp .Lb547f
	.size nexttowardf, . - nexttowardf
.endif

// Integer binary exponent of a float.
.ifndef FROM_C_ilogbf
	.section .text.ilogbf,"ax",@progbits
	.globl ilogbf
	.type ilogbf,@function
ilogbf:
	mov eax, 2147483648
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jne .Lb5497
	jp .Lb5497
	ret
.Lb5497:
	cvtss2sd xmm0, xmm0
	movaps xmm1, xmmword ptr [rip + block_16b0e0]
	andps xmm1, xmm0
	ucomisd xmm1, qword ptr [rip + long_16d0d0]
	.byte 0x74,0x1d
	.size ilogbf, . - ilogbf
.endif

// Gets the exponent with frexp and subtracts one.
.ifndef FROM_C_extract_float_exponent
	.section .text.extract_float_exponent,"ax",@progbits
	.globl extract_float_exponent
	.type extract_float_exponent,@function
extract_float_exponent:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 12]
	mov rdi, rbx
	call frexp_or_zero
	mov eax, dword ptr [rbx]
	dec eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.globl inside_b54cc
inside_b54cc:
	mov eax, 2147483647
	ret
	.size extract_float_exponent, . - extract_float_exponent
.endif

// Returns a double NaN.
.ifndef FROM_C_nan
	.section .text.nan,"ax",@progbits
	.globl nan
	.type nan,@function
nan:
	push rbp
	mov rbp, rsp
	movsd xmm0, qword ptr [rip + math_long_16d278]
	pop rbp
	ret
	.size nan, . - nan
.endif

// Returns a float NaN.
.ifndef FROM_C_nanf
	.section .text.nanf,"ax",@progbits
	.globl nanf
	.type nanf,@function
nanf:
	push rbp
	mov rbp, rsp
	movss xmm0, dword ptr [rip + math_int_16ca38]
	pop rbp
	ret
	.size nanf, . - nanf
.endif

// Flips the sign of a double.
.ifndef FROM_C__chgsign
	.section .text._chgsign,"ax",@progbits
	.globl _chgsign
	.type _chgsign,@function
_chgsign:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmmword ptr [rip + block_16c180]
	pop rbp
	ret
	int3
	.size _chgsign, . - _chgsign
.endif

// Flips the sign of a float.
.ifndef FROM_C__chgsignf
	.section .text._chgsignf,"ax",@progbits
	.globl _chgsignf
	.type _chgsignf,@function
_chgsignf:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmmword ptr [rip + block_16c1e0]
	pop rbp
	ret
	.size _chgsignf, . - _chgsignf
.endif

// Rounds a double to a long.
.ifndef FROM_C_lround
	.section .text.lround,"ax",@progbits
	.globl lround
	.type lround,@function
lround:
	push rbp
	mov rbp, rsp
	roundsd xmm1, xmm0, 11
	subsd xmm0, xmm1
	ucomisd xmm0, qword ptr [rip + long_16d1c8]
	jae .Lb5548
	movsd xmm2, qword ptr [rip + long_16d040]
	addsd xmm2, xmm1
	cmplesd xmm0, qword ptr [rip + math_long_16d190]
	andpd xmm2, xmm0
	andnpd xmm0, xmm1
	orpd xmm0, xmm2
	movapd xmm1, xmm0
	jmp .Lb5550
.Lb5548:
	addsd xmm1, qword ptr [rip + long_16d138]
.Lb5550:
	cvttsd2si eax, xmm1
	pop rbp
	ret
	.size lround, . - lround
.endif

// Rounds a float to a long.
.ifndef FROM_C_lroundf
	.section .text.lroundf,"ax",@progbits
	.globl lroundf
	.type lroundf,@function
lroundf:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm1, xmm0
	xorps xmm0, xmm0
	roundsd xmm0, xmm1, 11
	subsd xmm1, xmm0
	ucomisd xmm1, qword ptr [rip + long_16d1c8]
	jae .Lb559c
	movsd xmm2, qword ptr [rip + long_16d040]
	addsd xmm2, xmm0
	cmplesd xmm1, qword ptr [rip + math_long_16d190]
	andpd xmm2, xmm1
	andnpd xmm1, xmm0
	orpd xmm1, xmm2
	movapd xmm0, xmm1
	jmp .Lb55a4
.Lb559c:
	addsd xmm0, qword ptr [rip + long_16d138]
.Lb55a4:
	cvttsd2si eax, xmm0
	pop rbp
	ret
	.size lroundf, . - lroundf
.endif

// Rounds a double to a long long.
.ifndef FROM_C_llround
	.section .text.llround,"ax",@progbits
	.globl llround
	.type llround,@function
llround:
	push rbp
	mov rbp, rsp
	roundsd xmm1, xmm0, 11
	subsd xmm0, xmm1
	ucomisd xmm0, qword ptr [rip + long_16d1c8]
	jae .Lb55e9
	movsd xmm2, qword ptr [rip + long_16d040]
	addsd xmm2, xmm1
	cmplesd xmm0, qword ptr [rip + math_long_16d190]
	andpd xmm2, xmm0
	andnpd xmm0, xmm1
	orpd xmm0, xmm2
	movapd xmm1, xmm0
	jmp .Lb55f1
.Lb55e9:
	addsd xmm1, qword ptr [rip + long_16d138]
.Lb55f1:
	cvttsd2si rax, xmm1
	pop rbp
	ret
	.size llround, . - llround
.endif

// Rounds a float to a long long.
.ifndef FROM_C_llroundf
	.section .text.llroundf,"ax",@progbits
	.globl llroundf
	.type llroundf,@function
llroundf:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm1, xmm0
	xorps xmm0, xmm0
	roundsd xmm0, xmm1, 11
	subsd xmm1, xmm0
	ucomisd xmm1, qword ptr [rip + long_16d1c8]
	jae .Lb563e
	movsd xmm2, qword ptr [rip + long_16d040]
	addsd xmm2, xmm0
	cmplesd xmm1, qword ptr [rip + math_long_16d190]
	andpd xmm2, xmm1
	andnpd xmm1, xmm0
	orpd xmm1, xmm2
	movapd xmm0, xmm1
	jmp .Lb5646
.Lb563e:
	addsd xmm0, qword ptr [rip + long_16d138]
.Lb5646:
	cvttsd2si rax, xmm0
	pop rbp
	ret
	.size llroundf, . - llroundf
.endif

// Converts a double to long in the current rounding mode.
.ifndef FROM_C_lrint
	.section .text.lrint,"ax",@progbits
	.globl lrint
	.type lrint,@function
lrint:
	push rbp
	mov rbp, rsp
	roundsd xmm0, xmm0, 4
	cvttsd2si eax, xmm0
	pop rbp
	ret
	.size lrint, . - lrint
.endif

// Float form of lrint.
.ifndef FROM_C_lrintf
	.section .text.lrintf,"ax",@progbits
	.globl lrintf
	.type lrintf,@function
lrintf:
	push rbp
	mov rbp, rsp
	roundss xmm0, xmm0, 4
	cvttss2si eax, xmm0
	pop rbp
	ret
	.size lrintf, . - lrintf
.endif

// Converts a double to long long in the current mode.
.ifndef FROM_C_llrint
	.section .text.llrint,"ax",@progbits
	.globl llrint
	.type llrint,@function
llrint:
	push rbp
	mov rbp, rsp
	roundsd xmm0, xmm0, 4
	cvttsd2si rax, xmm0
	pop rbp
	ret
	.size llrint, . - llrint
.endif

// Float form of llrint.
.ifndef FROM_C_llrintf
	.section .text.llrintf,"ax",@progbits
	.globl llrintf
	.type llrintf,@function
llrintf:
	push rbp
	mov rbp, rsp
	roundss xmm0, xmm0, 4
	cvttss2si rax, xmm0
	pop rbp
	ret
	.size llrintf, . - llrintf
.endif

// Returns the sign bit of a double.
.ifndef FROM_C__dsign
	.section .text._dsign,"ax",@progbits
	.globl _dsign
	.type _dsign,@function
_dsign:
	push rbp
	mov rbp, rsp
	movmskpd eax, xmm0
	and eax, 1
	shl eax, 15
	pop rbp
	ret
	.size _dsign, . - _dsign
.endif

// Returns the sign bit of a float.
.ifndef FROM_C__fdsign
	.section .text._fdsign,"ax",@progbits
	.globl _fdsign
	.type _fdsign,@function
_fdsign:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	movmskpd eax, xmm0
	and eax, 1
	shl eax, 15
	pop rbp
	ret
	.size _fdsign, . - _fdsign
.endif

// Returns less, equal or greater flags for doubles.
.ifndef FROM_C__dpcomp
	.section .text._dpcomp,"ax",@progbits
	.globl _dpcomp
	.type _dpcomp,@function
_dpcomp:
	push rbp
	mov rbp, rsp
	xor eax, eax
	ucomisd xmm1, xmm0
	seta al
	movapd xmm2, xmm0
	cmpeqsd xmm2, xmm1
	movq rcx, xmm2
	and ecx, 1
	lea eax, [rax + 2*rcx]
	xor ecx, ecx
	ucomisd xmm0, xmm1
	seta cl
	lea eax, [rax + 4*rcx]
	pop rbp
	ret
	.size _dpcomp, . - _dpcomp
.endif

// Returns comparison flags for floats.
.ifndef FROM_C__fdpcomp
	.section .text._fdpcomp,"ax",@progbits
	.globl _fdpcomp
	.type _fdpcomp,@function
_fdpcomp:
	push rbp
	mov rbp, rsp
	xor eax, eax
	ucomiss xmm1, xmm0
	seta al
	movaps xmm2, xmm0
	cmpeqss xmm2, xmm1
	movd ecx, xmm2
	and ecx, 1
	lea eax, [rax + 2*rcx]
	xor ecx, ecx
	ucomiss xmm0, xmm1
	seta cl
	lea eax, [rax + 4*rcx]
	pop rbp
	ret
	.size _fdpcomp, . - _fdpcomp
.endif

// Tests that a double is not infinite.
.ifndef FROM_C__finite
	.section .text._finite,"ax",@progbits
	.globl _finite
	.type _finite,@function
_finite:
	push rbp
	mov rbp, rsp
	andpd xmm0, xmmword ptr [rip + block_16b0e0]
	xor eax, eax
	ucomisd xmm0, qword ptr [rip + long_16d0d0]
	setne al
	pop rbp
	ret
	.size _finite, . - _finite
.endif

// Tests that a float is not infinite.
.ifndef FROM_C__finitef
	.section .text._finitef,"ax",@progbits
	.globl _finitef
	.type _finitef,@function
_finitef:
	push rbp
	mov rbp, rsp
	andps xmm0, xmmword ptr [rip + block_16bde0]
	xor eax, eax
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	setne al
	pop rbp
	ret
	.size _finitef, . - _finitef
.endif

// Unsure: double test that always returns zero.
.ifndef FROM_C_return_false_for_double_test
	.section .text.return_false_for_double_test,"ax",@progbits
	.globl return_false_for_double_test
	.type return_false_for_double_test,@function
return_false_for_double_test:
	push rbp
	mov rbp, rsp
	xor eax, eax
	ucomisd xmm0, xmm0
	setp al
	pop rbp
	ret
	.size return_false_for_double_test, . - return_false_for_double_test
.endif

// Unsure: second double test that returns zero.
.ifndef FROM_C_return_false_for_second_test
	.section .text.return_false_for_second_test,"ax",@progbits
	.globl return_false_for_second_test
	.type return_false_for_second_test,@function
return_false_for_second_test:
	push rbp
	mov rbp, rsp
	xor eax, eax
	ucomiss xmm0, xmm0
	setp al
	pop rbp
	ret
	.size return_false_for_second_test, . - return_false_for_second_test
.endif

// Passes to the classification routine.
.ifndef FROM_C__fpclass
	.section .text._fpclass,"ax",@progbits
	.globl _fpclass
	.type _fpclass,@function
_fpclass:
	ucomisd xmm0, xmm0
	.byte 0x7a,0x75
	.size _fpclass, . - _fpclass
.endif

// Returns the _fpclass bits of a double.
.ifndef FROM_C_classify_floating_point_value
	.section .text.classify_floating_point_value,"ax",@progbits
	.globl classify_floating_point_value
	.type classify_floating_point_value,@function
classify_floating_point_value:
	push rbp
	mov rbp, rsp
	movq rcx, xmm0
	movapd xmm1, xmmword ptr [rip + block_16b0e0]
	andpd xmm1, xmm0
	ucomisd xmm1, qword ptr [rip + long_16d0d0]
	jb .Lb5795
	test rcx, rcx
	mov ecx, 512
	mov eax, 4
.Lb5790:
	cmovns eax, ecx
	jmp .Lb57af
.Lb5795:
	xorpd xmm2, xmm2
	ucomisd xmm0, xmm2
	jne .Lb57b1
	jp .Lb57b1
	xor eax, eax
	test rcx, rcx
	setns al
	shl eax, 5
	add eax, 32
.Lb57af:
	pop rbp
	ret
.Lb57b1:
	ucomisd xmm1, qword ptr [rip + math_long_16d0e8]
	jae .Lb57ca
	test rcx, rcx
	mov ecx, 128
	mov eax, 16
	jmp .Lb5790
.Lb57ca:
	test rcx, rcx
	mov ecx, 256
	mov eax, 8
	jmp .Lb5790
	.globl inside_b57d9
inside_b57d9:
	mov eax, 2
	ret
	.size classify_floating_point_value, . - classify_floating_point_value
.endif

// Absolute value of an int.
.ifndef FROM_C_abs
	.section .text.abs,"ax",@progbits
	.globl abs
	.type abs,@function
abs:
	push rbp
	mov rbp, rsp
	mov eax, edi
	neg eax
	cmovs eax, edi
	pop rbp
	ret
	.size abs, . - abs
.endif

// Absolute value of a 64-bit integer.
.ifndef FROM_C_llabs
	.section .text.llabs,"ax",@progbits
	.globl llabs
	.type llabs,@function
llabs:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	neg rax
	cmovs rax, rdi
	pop rbp
	ret
	.size llabs, . - llabs
.endif

// Reverses the bytes of a 32-bit value.
.ifndef FROM_C_crt_byteswap_ulong
	.section .text.crt_byteswap_ulong,"ax",@progbits
	.globl crt_byteswap_ulong
	.type crt_byteswap_ulong,@function
crt_byteswap_ulong:
	push rbp
	mov rbp, rsp
	mov eax, edi
	bswap eax
	pop rbp
	ret
	.size crt_byteswap_ulong, . - crt_byteswap_ulong
.endif

// Reverses the bytes of a 64-bit value.
.ifndef FROM_C_crt_byteswap_uint64
	.section .text.crt_byteswap_uint64,"ax",@progbits
	.globl crt_byteswap_uint64
	.type crt_byteswap_uint64,@function
crt_byteswap_uint64:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	bswap rax
	pop rbp
	ret
	.size crt_byteswap_uint64, . - crt_byteswap_uint64
.endif

// Rotates 32 bits left.
.ifndef FROM_C_crt_rotl
	.section .text.crt_rotl,"ax",@progbits
	.globl crt_rotl
	.type crt_rotl,@function
crt_rotl:
	push rbp
	mov rbp, rsp
	mov ecx, esi
	mov eax, edi
	rol eax, cl
	pop rbp
	ret
	.size crt_rotl, . - crt_rotl
.endif

// Rotates 64 bits left.
.ifndef FROM_C_crt_rotl64
	.section .text.crt_rotl64,"ax",@progbits
	.globl crt_rotl64
	.type crt_rotl64,@function
crt_rotl64:
	push rbp
	mov rbp, rsp
	mov ecx, esi
	mov rax, rdi
	rol rax, cl
	pop rbp
	ret
	.size crt_rotl64, . - crt_rotl64
.endif

// Rotates 32 bits right.
.ifndef FROM_C_crt_rotr
	.section .text.crt_rotr,"ax",@progbits
	.globl crt_rotr
	.type crt_rotr,@function
crt_rotr:
	push rbp
	mov rbp, rsp
	mov ecx, esi
	mov eax, edi
	neg ecx
	rol eax, cl
	pop rbp
	ret
	.size crt_rotr, . - crt_rotr
.endif

// Rotates 64 bits right.
.ifndef FROM_C_crt_rotr64
	.section .text.crt_rotr64,"ax",@progbits
	.globl crt_rotr64
	.type crt_rotr64,@function
crt_rotr64:
	push rbp
	mov rbp, rsp
	mov ecx, esi
	mov rax, rdi
	neg ecx
	rol rax, cl
	pop rbp
	ret
	.size crt_rotr64, . - crt_rotr64
.endif

// Changes the floating point control bits through MXCSR.
.ifndef FROM_C__control87
	.section .text._control87,"ax",@progbits
	.globl _control87
	.type _control87,@function
_control87:
	push rbp
	mov rbp, rsp
	and esi, 4294443007
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_b585a
inside_b585a:
	push rbp
	mov rbp, rsp
	mov eax, edi
	stmxcsr dword ptr [rbp - 8]
	xor edi, edi
	mov r8d, 4
	mov ecx, dword ptr [rbp - 8]
	lea rdx, [rip + math_data_1bbaa0]
.Lb5876:
	mov r9b, byte ptr [r8 + rdx]
	add r9b, 7
	movzx r9d, r9b
	bt ecx, r9d
	jae .Lb588d
	or edi, dword ptr [r8 + rdx - 4]
.Lb588d:
	add r8, 8
	cmp r8, 52
	jne .Lb5876
	movsx r8d, cx
	mov r9d, ecx
	not r9d
	and r8d, 50331648
	test cl, 64
	mov r10d, 33554432
	cmove r10d, r8d
	test r9d, 32832
	mov r8d, 16777216
	cmovne r8d, r10d
	mov r9d, ecx
	shr r9d, 5
	and r9d, 768
	or r9d, r8d
	or r9d, edi
	mov edi, esi
	not edi
	and edi, r9d
	and eax, esi
	and eax, 50856735
	or eax, edi
	test esi, esi
	je .Lb5969
	mov edi, eax
	and edi, 50331648
	xor esi, esi
	mov r8d, 4
.Lb58fe:
	test dword ptr [r8 + rdx - 4], eax
	je .Lb5911
	mov r9b, byte ptr [r8 + rdx]
	add r9b, 7
	bts esi, r9d
.Lb5911:
	add r8, 8
	cmp r8, 52
	jne .Lb58fe
	and ecx, 63
	mov edx, eax
	shl edx, 5
	and edx, 24576
	or edx, ecx
	cmp edi, 16777216
	sete cl
	cmp edi, 50331648
	sete r8b
	or r8b, cl
	movzx r8d, r8b
	shl r8d, 15
	or r8d, edx
	cmp edi, 33554432
	sete dl
	or dl, cl
	movzx ecx, dl
	shl ecx, 6
	or ecx, r8d
	or ecx, esi
	mov dword ptr [rbp - 4], ecx
	ldmxcsr dword ptr [rbp - 4]
.Lb5969:
	pop rbp
	ret
	.size _control87, . - _control87
.endif

// Changes the control word with argument checks.
.ifndef FROM_C__controlfp_s
	.section .text._controlfp_s,"ax",@progbits
	.globl _controlfp_s
	.type _controlfp_s,@function
_controlfp_s:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov eax, esi
	and eax, edx
	test eax, 4243651808
	je .Lb599f
	test rbx, rbx
	je .Lb598f
	xor edi, edi
	xor esi, esi
	call inside_b585a
	mov dword ptr [rbx], eax
.Lb598f:
	mov edi, 22
	add rsp, 8
	pop rbx
	pop rbp
	jmp set_errno_value
.Lb599f:
	and edx, 4294443007
	mov edi, esi
	mov esi, edx
	call inside_b585a
	test rbx, rbx
	je .Lb59b5
	mov dword ptr [rbx], eax
.Lb59b5:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _controlfp_s, . - _controlfp_s
.endif

// Changes the control word.
.ifndef FROM_C__controlfp
	.section .text._controlfp,"ax",@progbits
	.globl _controlfp
	.type _controlfp,@function
_controlfp:
	push rbp
	mov rbp, rsp
	and esi, 4294443007
	pop rbp
	jmp inside_b585a
	.size _controlfp, . - _controlfp
.endif

// Returns and clears the floating point status flags.
.ifndef FROM_C__clearfp
	.section .text._clearfp,"ax",@progbits
	.globl _clearfp
	.type _clearfp,@function
_clearfp:
	push rbp
	mov rbp, rsp
	stmxcsr dword ptr [rbp - 12]
	xor eax, eax
	mov ecx, 4
	mov edx, dword ptr [rbp - 12]
	lea rsi, [rip + math_data_1bbaa0]
.Lb59e7:
	mov edi, dword ptr [rcx + rsi]
	bt edx, edi
	jae .Lb59f3
	or eax, dword ptr [rcx + rsi - 4]
.Lb59f3:
	add rcx, 8
	cmp rcx, 52
	jne .Lb59e7
	stmxcsr dword ptr [rbp - 8]
	mov ecx, dword ptr [rbp - 8]
	and ecx, -64
	mov dword ptr [rbp - 4], ecx
	ldmxcsr dword ptr [rbp - 4]
	pop rbp
	ret
	.size _clearfp, . - _clearfp
.endif

// Returns the floating point status flags.
.ifndef FROM_C__statusfp
	.section .text._statusfp,"ax",@progbits
	.globl _statusfp
	.type _statusfp,@function
_statusfp:
	push rbp
	mov rbp, rsp
	stmxcsr dword ptr [rbp - 4]
	xor eax, eax
	mov ecx, 4
	mov edx, dword ptr [rbp - 4]
	lea rsi, [rip + math_data_1bbaa0]
.Lb5a29:
	mov edi, dword ptr [rcx + rsi]
	bt edx, edi
	jae .Lb5a35
	or eax, dword ptr [rcx + rsi - 4]
.Lb5a35:
	add rcx, 8
	cmp rcx, 52
	jne .Lb5a29
	pop rbp
	ret
	.size _statusfp, . - _statusfp
.endif

// Resets the floating point unit.
.ifndef FROM_C__fpreset
	.section .text._fpreset,"ax",@progbits
	.globl _fpreset
	.type _fpreset,@function
_fpreset:
	push rbp
	mov rbp, rsp
	mov dword ptr [rbp - 4], 8064
	ldmxcsr dword ptr [rbp - 4]
	pop rbp
	ret
	.size _fpreset, . - _fpreset
.endif

// Returns the rounding mode.
.ifndef FROM_C_fegetround
	.section .text.fegetround,"ax",@progbits
	.globl fegetround
	.type fegetround,@function
fegetround:
	push rbp
	mov rbp, rsp
	xor edi, edi
	xor esi, esi
	call inside_b585a
	and eax, 768
	pop rbp
	ret
	.size fegetround, . - fegetround
.endif

// Checks a rounding mode value.
.ifndef FROM_C_fesetround
	.section .text.fesetround,"ax",@progbits
	.globl fesetround
	.type fesetround,@function
fesetround:
	mov eax, 1
	test edi, 4294966527
	.byte 0x74,0x01
	ret
	.size fesetround, . - fesetround
.endif

// Sets the rounding mode bits.
.ifndef FROM_C_apply_rounding_mode
	.section .text.apply_rounding_mode,"ax",@progbits
	.globl apply_rounding_mode
	.type apply_rounding_mode,@function
apply_rounding_mode:
	push rbp
	mov rbp, rsp
	mov esi, 768
	call inside_b585a
	xor eax, eax
	pop rbp
	ret
	.size apply_rounding_mode, . - apply_rounding_mode
.endif

// Clears chosen exception flags.
.ifndef FROM_C_feclearexcept
	.section .text.feclearexcept,"ax",@progbits
	.globl feclearexcept
	.type feclearexcept,@function
feclearexcept:
	push rbp
	mov rbp, rsp
	stmxcsr dword ptr [rbp - 8]
	mov eax, dword ptr [rbp - 8]
	and edi, 31
	xor ecx, ecx
	mov edx, 4
	lea rsi, [rip + math_data_1bbaa0]
.Lb5aa2:
	test dword ptr [rdx + rsi - 4], edi
	je .Lb5ab0
	mov r8b, byte ptr [rdx + rsi]
	bts ecx, r8d
.Lb5ab0:
	add rdx, 8
	cmp rdx, 52
	jne .Lb5aa2
	not ecx
	and eax, ecx
	mov dword ptr [rbp - 4], eax
	ldmxcsr dword ptr [rbp - 4]
	xor eax, eax
	pop rbp
	ret
	.size feclearexcept, . - feclearexcept
.endif

// Returns which chosen exception flags are set.
.ifndef FROM_C_fetestexcept
	.section .text.fetestexcept,"ax",@progbits
	.globl fetestexcept
	.type fetestexcept,@function
fetestexcept:
	push rbp
	mov rbp, rsp
	mov eax, edi
	stmxcsr dword ptr [rbp - 4]
	xor ecx, ecx
	mov edx, 4
	mov esi, dword ptr [rbp - 4]
	lea rdi, [rip + math_data_1bbaa0]
.Lb5ae4:
	mov r8d, dword ptr [rdx + rdi]
	bt esi, r8d
	jae .Lb5af2
	or ecx, dword ptr [rdx + rdi - 4]
.Lb5af2:
	add rdx, 8
	cmp rdx, 52
	jne .Lb5ae4
	and eax, ecx
	and eax, 31
	pop rbp
	ret
	.size fetestexcept, . - fetestexcept
.endif

// Saves control word and status flags.
.ifndef FROM_C_fegetenv
	.section .text.fegetenv,"ax",@progbits
	.globl fegetenv
	.type fegetenv,@function
fegetenv:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	xor r14d, r14d
	xor edi, edi
	xor esi, esi
	call inside_b585a
	stmxcsr dword ptr [rbp - 20]
	mov ecx, 4
	mov edx, dword ptr [rbp - 20]
	lea rsi, [rip + math_data_1bbaa0]
.Lb5b30:
	mov edi, dword ptr [rcx + rsi]
	bt edx, edi
	jae .Lb5b3d
	or r14d, dword ptr [rcx + rsi - 4]
.Lb5b3d:
	add rcx, 8
	cmp rcx, 52
	jne .Lb5b30
	mov dword ptr [rbx], eax
	mov dword ptr [rbx + 4], r14d
	xor eax, eax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size fegetenv, . - fegetenv
.endif

// Restores control word and status flags.
.ifndef FROM_C_fesetenv
	.section .text.fesetenv,"ax",@progbits
	.globl fesetenv
	.type fesetenv,@function
fesetenv:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rax, rdi
	mov edi, 524319
	xor ebx, ebx
	mov r14d, 0
	cmp rax, 2
	jb .Lb5b7f
	mov edi, dword ptr [rax]
	mov r14d, dword ptr [rax + 4]
.Lb5b7f:
	mov esi, 4294967295
	call inside_b585a
	stmxcsr dword ptr [rbp - 24]
	mov ecx, 4
	mov eax, dword ptr [rbp - 24]
	lea rdx, [rip + math_data_1bbaa0]
.Lb5b9c:
	test dword ptr [rcx + rdx - 4], r14d
	je .Lb5baa
	mov sil, byte ptr [rcx + rdx]
	bts ebx, esi
.Lb5baa:
	add rcx, 8
	cmp rcx, 52
	jne .Lb5b9c
	and eax, -64
	or ebx, eax
	mov dword ptr [rbp - 20], ebx
	ldmxcsr dword ptr [rbp - 20]
	xor eax, eax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size fesetenv, . - fesetenv
.endif

// Unsure: applies the default control word.
.ifndef FROM_C_reset_float_environment
	.section .text.reset_float_environment,"ax",@progbits
	.globl reset_float_environment
	.type reset_float_environment,@function
reset_float_environment:
	push rbp
	mov rbp, rsp
	call fegetenv
	mov edi, 31
	call feclearexcept
	mov edi, 524319
	mov esi, 524319
	call inside_b585a
	xor eax, eax
	pop rbp
	ret
	.size reset_float_environment, . - reset_float_environment
.endif

// Restores an environment while keeping raised exceptions.
.ifndef FROM_C_feupdateenv
	.section .text.feupdateenv,"ax",@progbits
	.globl feupdateenv
	.type feupdateenv,@function
feupdateenv:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	stmxcsr dword ptr [rbp - 28]
	xor ebx, ebx
	mov eax, 4
	mov ecx, dword ptr [rbp - 28]
	lea r14, [rip + math_data_1bbaa0]
.Lb5c11:
	mov edx, dword ptr [rax + r14]
	bt ecx, edx
	jae .Lb5c1f
	or ebx, dword ptr [rax + r14 - 4]
.Lb5c1f:
	add rax, 8
	cmp rax, 52
	jne .Lb5c11
	and ebx, 31
	call fesetenv
	stmxcsr dword ptr [rbp - 24]
	xor eax, eax
	mov edx, 4
	mov ecx, dword ptr [rbp - 24]
.Lb5c3f:
	test dword ptr [rdx + r14 - 4], ebx
	je .Lb5c4d
	mov sil, byte ptr [rdx + r14]
	bts eax, esi
.Lb5c4d:
	add rdx, 8
	cmp rdx, 52
	jne .Lb5c3f
	or eax, ecx
	mov dword ptr [rbp - 20], eax
	ldmxcsr dword ptr [rbp - 20]
	xor eax, eax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size feupdateenv, . - feupdateenv
.endif

// Stores chosen exception flags.
.ifndef FROM_C_fegetexceptflag
	.section .text.fegetexceptflag,"ax",@progbits
	.globl fegetexceptflag
	.type fegetexceptflag,@function
fegetexceptflag:
	push rbp
	mov rbp, rsp
	stmxcsr dword ptr [rbp - 4]
	xor eax, eax
	mov ecx, 4
	mov edx, dword ptr [rbp - 4]
	lea r8, [rip + math_data_1bbaa0]
.Lb5c84:
	mov r9d, dword ptr [rcx + r8]
	bt edx, r9d
	jae .Lb5c93
	or eax, dword ptr [rcx + r8 - 4]
.Lb5c93:
	add rcx, 8
	cmp rcx, 52
	jne .Lb5c84
	and esi, eax
	and esi, 31
	mov dword ptr [rdi], esi
	xor eax, eax
	pop rbp
	ret
	.size fegetexceptflag, . - fegetexceptflag
.endif

// Restores saved exception flags.
.ifndef FROM_C_fesetexceptflag
	.section .text.fesetexceptflag,"ax",@progbits
	.globl fesetexceptflag
	.type fesetexceptflag,@function
fesetexceptflag:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, esi
	mov r14, rdi
	mov edi, esi
	call feclearexcept
	stmxcsr dword ptr [rbp - 24]
	mov eax, dword ptr [rbp - 24]
	and ebx, dword ptr [r14]
	and ebx, 31
	xor ecx, ecx
	mov edx, 4
	lea rsi, [rip + math_data_1bbaa0]
.Lb5cda:
	test dword ptr [rdx + rsi - 4], ebx
	je .Lb5ce7
	mov dil, byte ptr [rdx + rsi]
	bts ecx, edi
.Lb5ce7:
	add rdx, 8
	cmp rdx, 52
	jne .Lb5cda
	or ecx, eax
	mov dword ptr [rbp - 20], ecx
	ldmxcsr dword ptr [rbp - 20]
	xor eax, eax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size fesetexceptflag, . - fesetexceptflag
.endif

// Raises chosen exception flags.
.ifndef FROM_C_feraiseexcept
	.section .text.feraiseexcept,"ax",@progbits
	.globl feraiseexcept
	.type feraiseexcept,@function
feraiseexcept:
	push rbp
	mov rbp, rsp
	stmxcsr dword ptr [rbp - 8]
	mov eax, dword ptr [rbp - 8]
	and edi, 31
	xor ecx, ecx
	mov edx, 4
	lea rsi, [rip + math_data_1bbaa0]
.Lb5d21:
	test dword ptr [rdx + rsi - 4], edi
	je .Lb5d2f
	mov r8b, byte ptr [rdx + rsi]
	bts ecx, r8d
.Lb5d2f:
	add rdx, 8
	cmp rdx, 52
	jne .Lb5d21
	or ecx, eax
	mov dword ptr [rbp - 4], ecx
	ldmxcsr dword ptr [rbp - 4]
	xor eax, eax
	pop rbp
	ret
	.size feraiseexcept, . - feraiseexcept
.endif

// Returns the rounding behavior value.
.ifndef FROM_C___fpe_flt_rounds
	.section .text.__fpe_flt_rounds,"ax",@progbits
	.globl __fpe_flt_rounds
	.type __fpe_flt_rounds,@function
__fpe_flt_rounds:
	push rbp
	mov rbp, rsp
	xor edi, edi
	xor esi, esi
	call inside_b585a
	shr eax, 6
	and eax, 12
	lea rcx, [rip + math_data_1bbad0]
	mov eax, dword ptr [rax + rcx]
	pop rbp
	ret
	.size __fpe_flt_rounds, . - __fpe_flt_rounds
.endif

// Returns zero.
.ifndef FROM_C__matherr
	.section .text._matherr,"ax",@progbits
	.globl _matherr
	.type _matherr,@function
_matherr:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size _matherr, . - _matherr
.endif

// Stores the SSE2 switch and returns the old value.
.ifndef FROM_C__set_SSE2_enable
	.section .text._set_SSE2_enable,"ax",@progbits
	.globl _set_SSE2_enable
	.type _set_SSE2_enable,@function
_set_SSE2_enable:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + math_int_1f1400]
	xor ecx, ecx
	test edi, edi
	setne cl
	mov dword ptr [rip + math_int_1f1400], ecx
	pop rbp
	ret
	.size _set_SSE2_enable, . - _set_SSE2_enable
.endif

// Returns the SSE2 switch.
.ifndef FROM_C_get_sse2_enable_flag
	.section .text.get_sse2_enable_flag,"ax",@progbits
	.globl get_sse2_enable_flag
	.type get_sse2_enable_flag,@function
get_sse2_enable_flag:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + math_int_1f1400]
	pop rbp
	ret
	.size get_sse2_enable_flag, . - get_sse2_enable_flag
.endif

// Second float form of logb.
.ifndef FROM_C__logbf
	.section .text._logbf,"ax",@progbits
	.globl _logbf
	.type _logbf,@function
_logbf:
	push rbp
	mov rbp, rsp
	cvtss2sd xmm0, xmm0
	call compute_binary_exponent
	cvtsd2ss xmm0, xmm0
	pop rbp
	ret
	.size _logbf, . - _logbf
.endif

// Returns the class of a float, handling the easy cases first.
.ifndef FROM_C__fpclassf
	.section .text._fpclassf,"ax",@progbits
	.globl _fpclassf
	.type _fpclassf,@function
_fpclassf:
	ucomiss xmm0, xmm0
	jp inside_b5e5c
	movd eax, xmm0
	mov ecx, eax
	and ecx, 2147483647
	cmp ecx, 2139095040
	sete dl
	test ecx, ecx
	sete sil
	or sil, dl
	add ecx, 4286578688
	cmp ecx, 2130706432
	setb cl
	or cl, sil
	.byte 0x74,0x28
	.size _fpclassf, . - _fpclassf
.endif

// Returns the _fpclass bits for zero, denormal and other special floats.
.ifndef FROM_C_classify_float_value
	.section .text.classify_float_value,"ax",@progbits
	.globl classify_float_value
	.type classify_float_value,@function
classify_float_value:
	push rbp
	mov rbp, rsp
	movaps xmm1, xmmword ptr [rip + block_16bde0]
	andps xmm1, xmm0
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	jb .Lb5e18
	test eax, eax
	mov ecx, 512
	mov eax, 4
.Lb5e03:
	cmovns eax, ecx
	jmp .Lb5e2d
	.globl inside_b5e08
inside_b5e08:
	test eax, eax
	mov ecx, 128
	mov eax, 16
	cmovns eax, ecx
	ret
.Lb5e18:
	xorps xmm2, xmm2
	ucomiss xmm0, xmm2
	jne .Lb5e2f
	jp .Lb5e2f
	not eax
	shr eax, 26
	and eax, -32
	add eax, 32
.Lb5e2d:
	pop rbp
	ret
.Lb5e2f:
	xorps xmm0, xmm0
	cvtss2sd xmm0, xmm1
	ucomisd xmm0, qword ptr [rip + math_long_16d0e8]
	jae .Lb5e4e
	test eax, eax
	mov ecx, 128
	mov eax, 16
	jmp .Lb5e03
.Lb5e4e:
	test eax, eax
	mov ecx, 256
	mov eax, 8
	jmp .Lb5e03
	.globl inside_b5e5c
inside_b5e5c:
	mov eax, 2
	ret
	.size classify_float_value, . - classify_float_value
.endif

// Returns a table of names used by the function lookup.
.ifndef FROM_C_get_math_export_table
	.section .text.get_math_export_table,"ax",@progbits
	.globl get_math_export_table
	.type get_math_export_table,@function
get_math_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + math_pointer_1f1408]
	pop rbp
	ret
	int3
	lea rax, [rip + memcmp]
	jmp inside_434d7
	lea rax, [rip + memcmp_b6d60]
	jmp inside_434d7
	lea rax, [rip + _memicmp]
	jmp inside_434d7
	lea rax, [rip + memmove_s]
	jmp inside_434d7
	lea rax, [rip + wmemmove_s]
	jmp inside_434d7
	lea rax, [rip + wmemcpy_s]
	jmp inside_434d7
	lea rax, [rip + strlen_b6ea3]
	jmp inside_434d7
	lea rax, [rip + wcslen]
	jmp inside_434d7
	lea rax, [rip + strnlen]
	jmp inside_434d7
	lea rax, [rip + wcsnlen]
	jmp inside_434d7
	lea rax, [rip + strcmp_b6f1f]
	jmp inside_434d7
	lea rax, [rip + wcscmp]
	jmp inside_434d7
	lea rax, [rip + strncmp_b6f49]
	jmp inside_434d7
	lea rax, [rip + wcsncmp]
	jmp inside_434d7
	lea rax, [rip + _stricmp]
	jmp inside_434d7
	lea rax, [rip + _wcsicmp]
	jmp inside_434d7
	lea rax, [rip + _strnicmp]
	jmp inside_434d7
	lea rax, [rip + inside_b7081]
	jmp inside_434d7
	lea rax, [rip + strcpy]
	jmp inside_434d7
	lea rax, [rip + wcscpy]
	jmp inside_434d7
	lea rax, [rip + strncpy_b7169]
	jmp inside_434d7
	lea rax, [rip + wcsncpy]
	jmp inside_434d7
	lea rax, [rip + strcat]
	jmp inside_434d7
	lea rax, [rip + wcscat]
	jmp inside_434d7
	lea rax, [rip + strncat]
	jmp inside_434d7
	lea rax, [rip + wcsncat]
	jmp inside_434d7
	lea rax, [rip + strxfrm]
	jmp inside_434d7
	lea rax, [rip + wcsxfrm]
	jmp inside_434d7
	lea rax, [rip + strcpy_s]
	jmp inside_434d7
	lea rax, [rip + wcscpy_s]
	jmp inside_434d7
	lea rax, [rip + strcat_s]
	jmp inside_434d7
	lea rax, [rip + wcscat_s]
	jmp inside_434d7
	lea rax, [rip + inside_b73a9]
	jmp inside_434d7
	lea rax, [rip + inside_b7452]
	jmp inside_434d7
	lea rax, [rip + inside_b7506]
	jmp inside_434d7
	lea rax, [rip + inside_b75df]
	jmp inside_434d7
	lea rax, [rip + strchr_b76b1]
	jmp inside_434d7
	lea rax, [rip + wcschr]
	jmp inside_434d7
	lea rax, [rip + strrchr_b76fb]
	jmp inside_434d7
	lea rax, [rip + wcsrchr]
	jmp inside_434d7
	lea rax, [rip + strstr_b772e]
	jmp inside_434d7
	lea rax, [rip + wcsstr]
	jmp inside_434d7
	lea rax, [rip + strpbrk]
	jmp inside_434d7
	lea rax, [rip + inside_b78a7]
	jmp inside_434d7
	lea rax, [rip + inside_b7946]
	jmp inside_434d7
	lea rax, [rip + inside_b7981]
	jmp inside_434d7
	lea rax, [rip + strspn]
	jmp inside_434d7
	lea rax, [rip + wcsspn]
	jmp inside_434d7
	lea rax, [rip + strtok]
	jmp inside_434d7
	lea rax, [rip + wcstok]
	jmp inside_434d7
	lea rax, [rip + inside_b79ec]
	jmp inside_434d7
	lea rax, [rip + inside_b7ac4]
	jmp inside_434d7
	lea rax, [rip + _strdup]
	jmp inside_434d7
	lea rax, [rip + _wcsdup]
	jmp inside_434d7
	lea rax, [rip + _strlwr]
	jmp inside_434d7
	lea rax, [rip + _wcslwr]
	jmp inside_434d7
	lea rax, [rip + _strupr]
	jmp inside_434d7
	lea rax, [rip + _wcsupr]
	jmp inside_434d7
	lea rax, [rip + _strlwr_s]
	jmp inside_434d7
	lea rax, [rip + _wcslwr_s]
	jmp inside_434d7
	lea rax, [rip + _strupr_s]
	jmp inside_434d7
	lea rax, [rip + _wcsupr_s]
	jmp inside_434d7
	lea rax, [rip + _strrev]
	jmp inside_434d7
	lea rax, [rip + _wcsrev]
	jmp inside_434d7
	lea rax, [rip + _strset]
	jmp inside_434d7
	lea rax, [rip + _wcsset]
	jmp inside_434d7
	lea rax, [rip + isalpha]
	jmp inside_434d7
	lea rax, [rip + isupper]
	jmp inside_434d7
	lea rax, [rip + islower]
	jmp inside_434d7
	lea rax, [rip + isdigit]
	jmp inside_434d7
	lea rax, [rip + isxdigit]
	jmp inside_434d7
	lea rax, [rip + isspace]
	jmp inside_434d7
	lea rax, [rip + ispunct]
	jmp inside_434d7
	lea rax, [rip + isalnum]
	jmp inside_434d7
	lea rax, [rip + isprint]
	jmp inside_434d7
	lea rax, [rip + isgraph]
	jmp inside_434d7
	lea rax, [rip + iscntrl]
	jmp inside_434d7
	lea rax, [rip + isblank]
	jmp inside_434d7
	lea rax, [rip + isascii]
	jmp inside_434d7
	lea rax, [rip + _isctype]
	jmp inside_434d7
	.size get_math_export_table, . - get_math_export_table
.endif

// Computes the signed distance of a point to a polygon.
.ifndef FROM_C_measure_distance_to_outline
	.section .text.measure_distance_to_outline,"ax",@progbits
	.globl measure_distance_to_outline
	.type measure_distance_to_outline,@function
measure_distance_to_outline:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, dword ptr [rdi + 8]
	test eax, eax
	jle .Lb9b93
	movaps xmm4, xmm1
	movss xmm3, dword ptr [rdi + 24]
	mov rcx, qword ptr [rdi]
	lea rdx, [rcx + 12]
	movss xmm1, dword ptr [rip + math_int_16c99c]
	xor esi, esi
	xorps xmm5, xmm5
	movss xmm6, dword ptr [rip + int_16c594]
	movss xmm7, dword ptr [rip + int_16c700]
	movaps xmm11, xmmword ptr [rip + block_16c1e0]
	movaps xmm9, xmm1
	movss dword ptr [rbp - 20], xmm3
.Lb992f:
	test rsi, rsi
	jne .Lb99a8
	ucomiss xmm3, xmm5
	jbe .Lb99a8
	mov rdi, qword ptr [rcx]
	movaps xmm2, xmm0
	subss xmm2, dword ptr [rdi]
	movaps xmm8, xmm4
	subss xmm8, dword ptr [rdi + 4]
	mulss xmm8, xmm8
	mulss xmm2, xmm2
	addss xmm2, xmm8
	xorps xmm10, xmm10
	ucomiss xmm10, xmm2
	jae .Lb998e
	movaps xmm8, xmm2
	maxss xmm8, xmm6
	mov edi, 16
.Lb9973:
	movaps xmm10, xmm2
	divss xmm10, xmm8
	addss xmm10, xmm8
	mulss xmm10, xmm7
	movaps xmm8, xmm10
	dec edi
	jne .Lb9973
.Lb998e:
	subss xmm10, xmm3
	movaps xmm2, xmm10
	xorps xmm2, xmm11
	maxss xmm2, xmm10
	mov rdi, rdx
	jmp .Lb9b78
.Lb99a8:
	mov rdi, rsi
	shl rdi, 4
	mov r8d, dword ptr [rcx + rdi + 8]
	movaps xmm10, xmm1
	test r8d, r8d
	jle .Lb9b01
	lea ebx, [r8 - 1]
	mov r9, qword ptr [rcx + rdi]
	xor r10d, r10d
	movaps xmm3, xmm1
	movaps xmm10, xmm1
	xor r11d, r11d
.Lb99d6:
	movaps xmm2, xmm10
	movss xmm14, dword ptr [r9 + 8*r10]
	movss xmm15, dword ptr [r9 + 8*r10 + 4]
	movsxd rbx, ebx
	movss xmm8, dword ptr [r9 + 8*rbx + 4]
	movaps xmm10, xmm0
	insertps xmm10, dword ptr [r9 + 8*rbx], 16
	movsldup xmm11, xmm14
	subps xmm10, xmm11
	movaps xmm11, xmm4
	insertps xmm11, xmm8, 16
	movsldup xmm12, xmm15
	subps xmm11, xmm12
	movshdup xmm12, xmm11
	movshdup xmm13, xmm10
	cmp r8d, 3
	jb .Lb9a69
	movaps xmm1, xmm4
	cmpnltps xmm1, xmm8
	movaps xmm8, xmm4
	cmpltps xmm8, xmm15
	xorps xmm8, xmm1
	movd ebx, xmm8
	test bl, 1
	jne .Lb9a69
	movaps xmm1, xmm11
	mulss xmm1, xmm13
	divss xmm1, xmm12
	addss xmm14, xmm1
	ucomiss xmm14, xmm0
	jbe .Lb9a69
	not r11b
	and r11b, 1
.Lb9a69:
	movaps xmm1, xmm12
	mulps xmm1, xmm11
	movaps xmm8, xmm10
	mulps xmm8, xmm13
	addps xmm8, xmm1
	movshdup xmm1, xmm8
	divss xmm8, xmm1
	xorps xmm14, xmm14
	cmpltss xmm14, xmm1
	andps xmm14, xmm8
	movaps xmm1, xmm6
	minss xmm1, xmm14
	cmpltss xmm14, xmm5
	andnps xmm14, xmm1
	mulss xmm13, xmm14
	subss xmm10, xmm13
	mulss xmm14, xmm12
	subss xmm11, xmm14
	mulss xmm11, xmm11
	mulss xmm10, xmm10
	addss xmm10, xmm11
	minss xmm10, xmm2
	mov ebx, r10d
	lea r14, [r10 + 1]
	mov r10, r14
	cmp r8, r14
	jne .Lb99d6
	xorps xmm2, xmm2
	test r11b, 1
	jne .Lb9b2d
	ucomiss xmm2, xmm10
	movaps xmm1, xmm3
	movss xmm3, dword ptr [rbp - 20]
	movaps xmm11, xmmword ptr [rip + block_16c1e0]
	jae .Lb9b71
.Lb9b01:
	movaps xmm8, xmm10
	maxss xmm8, xmm6
	mov r8d, 16
.Lb9b10:
	movaps xmm2, xmm10
	divss xmm2, xmm8
	addss xmm2, xmm8
	mulss xmm2, xmm7
	movaps xmm8, xmm2
	dec r8d
	jne .Lb9b10
	jmp .Lb9b71
.Lb9b2d:
	ucomiss xmm2, xmm10
	movaps xmm1, xmm3
	movaps xmm11, xmmword ptr [rip + block_16c1e0]
	jae .Lb9b68
	movaps xmm8, xmm10
	maxss xmm8, xmm6
	mov r8d, 16
.Lb9b4d:
	movaps xmm2, xmm10
	divss xmm2, xmm8
	addss xmm2, xmm8
	mulss xmm2, xmm7
	movaps xmm8, xmm2
	dec r8d
	jne .Lb9b4d
.Lb9b68:
	xorps xmm2, xmm11
	movss xmm3, dword ptr [rbp - 20]
.Lb9b71:
	add rdi, rcx
	add rdi, 12
.Lb9b78:
	subss xmm2, dword ptr [rdi]
	minss xmm2, xmm9
	inc rsi
	movaps xmm9, xmm2
	cmp rsi, rax
	jne .Lb992f
	jmp .Lb9b9b
.Lb9b93:
	movss xmm2, dword ptr [rip + math_int_16c99c]
.Lb9b9b:
	movaps xmm0, xmm2
	pop rbx
	pop r14
	pop rbp
	ret
	.size measure_distance_to_outline, . - measure_distance_to_outline
.endif

// Copies a point list and applies a 2x3 matrix to each point.
.ifndef FROM_C_transform_path_points
	.section .text.transform_path_points,"ax",@progbits
	.globl transform_path_points
	.type transform_path_points,@function
transform_path_points:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdx
	mov r15, rsi
	mov rbx, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	mov r12, qword ptr [rsi]
	mov r13, qword ptr [rsi + 8]
	sub r13, r12
	je .Lc4c17
	js .Lc4cdc
	mov rdi, r13
	call operator_new
	mov qword ptr [rbx], rax
	lea rcx, [rax + r13]
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbx + 16], rcx
	mov rdi, rax
	mov rsi, r12
	mov rdx, r13
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbx + 8], rax
	xorps xmm0, xmm0
.Lc4c17:
	movups xmmword ptr [rbx + 24], xmm0
	mov qword ptr [rbx + 40], 0
	mov r12, qword ptr [r15 + 24]
	mov r13, qword ptr [r15 + 32]
	sub r13, r12
	je .Lc4c68
	js .Lc4ce4
	mov rdi, r13
	call operator_new
	mov qword ptr [rbx + 24], rax
	mov qword ptr [rbx + 32], rax
	lea rcx, [rax + r13]
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbx + 40], rcx
	mov rdi, rax
	mov rsi, r12
	mov rdx, r13
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbx + 32], rax
.Lc4c68:
	lea rdi, [rbx + 48]
	add r15, 48
	mov rsi, r15
	call copy_bit_vector
	mov rax, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	cmp rax, rcx
	je .Lc4cca
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc4c90:
	movss xmm0, dword ptr [rax]
	movss xmm1, dword ptr [rax + 4]
	movsldup xmm1, xmm1
	movsd xmm2, qword ptr [r14]
	movsd xmm3, qword ptr [r14 + 8]
	mulps xmm3, xmm1
	movsd xmm1, qword ptr [r14 + 16]
	movsldup xmm0, xmm0
	mulps xmm0, xmm2
	addps xmm0, xmm3
	addps xmm0, xmm1
	movlps qword ptr [rax], xmm0
	add rax, 8
	cmp rax, rcx
	jne .Lc4c90
.Lc4cca:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lc4cdc:
	mov rdi, rbx
	call throw_vector_length_error_c4e10
.Lc4ce4:
	add rbx, 24
	mov rdi, rbx
	call throw_vector_length_error_u32
	.size transform_path_points, . - transform_path_points
.endif

// Multiplies two numbers and divides with rounding, checking overflow.
.ifndef FROM_C_MulDiv
	.section .text.MulDiv,"ax",@progbits
	.globl MulDiv
	.type MulDiv,@function
MulDiv:
	push rbp
	mov rbp, rsp
	test edx, edx
	je .Le1f0e
	movsxd rax, edi
	movsxd rcx, esi
	imul rcx, rax
	movsxd rsi, edx
	mov rdx, rsi
	neg rdx
	cmovs rdx, rsi
	shr rdx
	mov rax, rdx
	neg rax
	test rcx, rcx
	cmovns rax, rdx
	add rax, rcx
	cqo
	idiv rsi
	mov rcx, rax
	movsxd rax, ecx
	cmp rax, rcx
	mov ecx, 4294967295
	cmovne eax, ecx
	jmp .Le1f13
.Le1f0e:
	mov eax, 4294967295
.Le1f13:
	pop rbp
	ret
	.size MulDiv, . - MulDiv
.endif
