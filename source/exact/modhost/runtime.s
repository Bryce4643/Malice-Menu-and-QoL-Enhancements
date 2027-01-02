// The exact code of modhost/runtime.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

.ifndef FROM_C_mod_host_header
	.section .text.mod_host_header,"ax",@progbits
	.globl mod_host_header
	.type mod_host_header,@function
mod_host_header:
	.byte 0x56
	.byte 0x48
	.byte 0x53
	.byte 0x54
	.byte 0x1b
	.byte 0x00
	.byte 0x00
	.byte 0x00
.if GAME_VERSION == 1002
	.byte 0x1c
.else
	.byte 0x3c
.endif
	.byte 0x23
	.byte 0x11
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
.if GAME_VERSION == 1002
	.byte 0x58
.else
	.byte 0x48
.endif
.if GAME_VERSION == 1002
	.byte 0xa2
.else
	.byte 0xa3
.endif
	.byte 0x1f
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_18
inside_18:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0xd0
	.byte 0x48
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
.if GAME_VERSION == 1002
	.byte 0x35
.else
	.byte 0x55
.endif
	.byte 0x23
	.byte 0x11
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_30
inside_30:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_38
inside_38:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_40
inside_40:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_48
inside_48:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_50
inside_50:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
.if GAME_VERSION == 1002
	.byte 0x58
.else
	.byte 0x78
.endif
	.byte 0x23
	.byte 0x11
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
.if GAME_VERSION == 1002
	.byte 0x60
.else
	.byte 0x50
.endif
.if GAME_VERSION == 1002
	.byte 0xa2
.else
	.byte 0xa3
.endif
	.byte 0x1f
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_68
inside_68:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_70
inside_70:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_88
inside_88:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x40
	.byte 0xbd
	.byte 0x1f
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_98
inside_98:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_a0
inside_a0:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_a8
inside_a8:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_b0
inside_b0:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x50
	.byte 0xaf
	.byte 0x02
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_c0
inside_c0:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_c8
inside_c8:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_d0
inside_d0:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_d8
inside_d8:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_e0
inside_e0:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_e8
inside_e8:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_f0
inside_f0:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_f8
inside_f8:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_100
inside_100:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_108
inside_108:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
.if GAME_VERSION == 1002
	.byte 0xa8
.else
	.byte 0x98
.endif
.if GAME_VERSION == 1002
	.byte 0xa6
.else
	.byte 0xa7
.endif
	.byte 0x1f
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
.if GAME_VERSION == 1002
	.byte 0x24
.else
	.byte 0x34
.endif
.if GAME_VERSION == 1002
	.byte 0x87
.else
	.byte 0xad
.endif
.if GAME_VERSION == 1002
	.byte 0x0c
.else
	.byte 0x0b
.endif
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_120
inside_120:
.if GAME_VERSION == 1002
	.byte 0x24
.else
	.byte 0x34
.endif
.if GAME_VERSION == 1002
	.byte 0x87
.else
	.byte 0xad
.endif
.if GAME_VERSION == 1002
	.byte 0x0c
.else
	.byte 0x0b
.endif
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_128
inside_128:
.if GAME_VERSION == 1002
	.byte 0xe0
.else
	.byte 0xf0
.endif
.if GAME_VERSION == 1002
	.byte 0x82
.else
	.byte 0xa8
.endif
.if GAME_VERSION == 1002
	.byte 0x0c
.else
	.byte 0x0b
.endif
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_130
inside_130:
	.byte 0x11
	.byte 0x01
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_138
inside_138:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_140
inside_140:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_148
inside_148:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_150
inside_150:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_158
inside_158:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
.if GAME_VERSION == 1002
	.byte 0x11
.else
	.byte 0xf9
.endif
.if GAME_VERSION == 1002
	.byte 0x4a
.else
	.byte 0x4d
.endif
	.byte 0x0f
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_178
inside_178:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
.if GAME_VERSION == 1002
	.byte 0x8a
.else
	.byte 0x90
.endif
	.byte 0x1c
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_188
inside_188:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0xb0
	.byte 0x42
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
.if GAME_VERSION == 1002
	.byte 0x74
.else
	.byte 0x94
.endif
	.byte 0x23
	.byte 0x11
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_1a0
inside_1a0:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_1a8
inside_1a8:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_1b0
inside_1b0:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_1b8
inside_1b8:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_1c0
inside_1c0:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_1c8
inside_1c8:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_1d0
inside_1d0:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x40
	.byte 0x43
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_1e0
inside_1e0:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_1e8
inside_1e8:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.globl inside_1f0
inside_1f0:
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.byte 0x00
	.size mod_host_header, . - mod_host_header
.endif

// Returns true when the current stack address is a multiple of 16.
.ifndef FROM_C_is_stack_aligned_16
	.section .text.is_stack_aligned_16,"ax",@progbits
	.globl is_stack_aligned_16
	.type is_stack_aligned_16,@function
is_stack_aligned_16:
	push rbp
	mov rbp, rsp
	mov rax, rbp
	test al, 15
	sete al
	pop rbp
	ret
	.byte 0x66,0x90
	.size is_stack_aligned_16, . - is_stack_aligned_16
.endif

// Always returns 0.
.ifndef FROM_C_return_zero_stub
	.section .text.return_zero_stub,"ax",@progbits
	.globl return_zero_stub
	.type return_zero_stub,@function
return_zero_stub:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + inside_88]
	pop rbp
	ret
	nop dword ptr [rax]
	.size return_zero_stub, . - return_zero_stub
.endif

// Ignores its arguments and returns 0.
.ifndef FROM_C_return_zero_two_args_stub
	.section .text.return_zero_two_args_stub,"ax",@progbits
	.globl return_zero_two_args_stub
	.type return_zero_two_args_stub,@function
return_zero_two_args_stub:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov r14, rsi
	mov r15, rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 32], 0
	xor ebx, ebx
	lea rdx, [rbp - 96]
	mov ecx, 72
	xor esi, esi
	call query_memory_region_import
	test eax, eax
	jne .L5ef0
	cmp qword ptr [rbp - 96], r15
	ja .L5ef0
	add r14, r15
	cmp r14, qword ptr [rbp - 88]
	jbe .L5ee7
	xor ebx, ebx
	jmp .L5ef0
.L5ee7:
	movzx ebx, byte ptr [rbp - 72]
	and bl, 2
	shr bl
.L5ef0:
	mov eax, ebx
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size return_zero_two_args_stub, . - return_zero_two_args_stub
.endif

// Empty routine.
.ifndef FROM_C_do_nothing_stub
	.section .text.do_nothing_stub,"ax",@progbits
	.globl do_nothing_stub
	.type do_nothing_stub,@function
do_nothing_stub:
	push rbp
	mov rbp, rsp
	mov rsi, qword ptr [rip + data_205728]
	xor edx, edx
	pop rbp
	jmp inside_6790
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size do_nothing_stub, . - do_nothing_stub
.endif

// Unsure: writes the address of a local into the given location.
.ifndef FROM_C_store_stack_frame_pointer
	.section .text.store_stack_frame_pointer,"ax",@progbits
	.globl store_stack_frame_pointer
	.type store_stack_frame_pointer,@function
store_stack_frame_pointer:
	push rbp
	push rbx
	push r12
	push r13
	push r14
	push r15
	mov qword ptr [rdi], rsp
	mov rsp, rsi
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size store_stack_frame_pointer, . - store_stack_frame_pointer
.endif

// Calls a function under fault protection and counts successes and faults.
.ifndef FROM_C_guard_call_with_fault_catch
	.section .text.guard_call_with_fault_catch,"ax",@progbits
	.globl guard_call_with_fault_catch
	.type guard_call_with_fault_catch,@function
guard_call_with_fault_catch:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rax, rdi
	mov qword ptr [rip + runtime_long_20f830], 0
	mov rdi, rsi
	mov esi, edx
	call rax
	test rax, rax
	je .Ld11a
	mov rbx, rax
	lea rsi, [rax + 56]
	lea rdi, [rbp - 48]
	mov edx, 2
	call memcpy_import
	movzx eax, word ptr [rbp - 48]
	cmp eax, 512
	jne .Ld111
	lea rsi, [rbx + 58]
	lea rdi, [rbp - 48]
	mov edx, 2
	call memcpy_import
	movzx eax, word ptr [rbp - 48]
	cmp eax, 512
	jne .Ld111
	lea rsi, [rbx + 62]
	lea rdi, [rbp - 48]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 48], 1
	jne .Ld111
	lea rsi, [rbx + 63]
	lea rdi, [rbp - 48]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 48], 77
	jne .Ld111
	add rbx, 24
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	cmp qword ptr [rbp - 48], 0
	je .Ld111
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rax
	mov r13d, 512
	lea rbx, [rip + runtime_data_16e770]
	mov r14d, 32768
	mov r15d, 131072
	mov r12d, 65536
	mov dword ptr [rbp - 56], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lcfa0:
	mov eax, r13d
	shr eax, 3
	mov ecx, r13d
	shr ecx
	and ecx, 256
	mov edx, r12d
	and edx, 512
	mov esi, r14d
	and esi, 192
	or esi, edx
	and eax, 48
	mov edi, r15d
	and edi, 30720
	or edi, esi
	or edi, eax
	or edi, ecx
	add rdi, qword ptr [rbp - 64]
	mov edx, 8
	mov rsi, rbx
	call memcmp
	test eax, eax
	jne .Ld01b
	cmp r13, 559
	lea rax, [r13 + 1]
	setae cl
	mov dword ptr [rbp - 56], ecx
	add rbx, 8
	add r14d, 64
	add r15d, 256
	sub r12d, -128
	mov r13, rax
	cmp rax, 560
	jne .Lcfa0
.Ld01b:
	test byte ptr [rbp - 56], 1
	jne .Ld15b
	lea rsi, [rip + data_16d770]
	xor eax, eax
	xor r13d, r13d
	xor r14d, r14d
	xor r12d, r12d
	mov rbx, qword ptr [rbp - 64]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Ld040:
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 56], rax
	mov eax, r12d
	shr eax, 3
	mov ecx, r12d
	shr ecx
	and ecx, 256
	mov rdx, qword ptr [rbp - 56]
	and edx, 512
	mov r8d, r12d
	and r8d, 1024
	or r8d, edx
	mov edx, r13d
	and edx, 2048
	mov edi, r14d
	and edi, 192
	or edi, r8d
	or edi, edx
	and eax, 48
	or eax, edi
	or eax, ecx
	mov ecx, r12d
	shr ecx, 8
	and ecx, 56
	mov r15d, r12d
	shr r15d, 4
	and r15d, 7
	or r15d, ecx
	shl r15d, 12
	or r15d, eax
	lea rdi, [rbx + r15]
	mov edx, 8
	call memcpy_import
	lea rdi, [rbx + r15]
	add rdi, 8
	mov edx, 8
	lea rsi, [rip + runtime_data_184406]
	call memcpy_import
	mov rsi, qword ptr [rbp - 72]
	mov rax, qword ptr [rbp - 56]
	inc r12
	add rsi, 8
	add r14d, 64
	add r13d, 256
	sub eax, -128
	cmp r12, 11520
	jne .Ld040
	mov rax, qword ptr [rbp - 64]
	mov rbx, rax
	and rbx, -64
	lea r14, [rax + 262144]
	jmp .Ld136
.Ld111:
	inc qword ptr [rip + runtime_long_20f848]
	jmp .Ld121
.Ld11a:
	inc qword ptr [rip + runtime_data_20f840]
.Ld121:
	xor eax, eax
.Ld123:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ld132:
	add rbx, 64
.Ld136:
	cmp rbx, r14
	jae .Ld151
	clflush byte ptr [rbx]
	mov rax, qword ptr [rip + long_1fbc98]
	test rax, rax
	je .Ld132
	mov rdi, rbx
	call rax
	jmp .Ld132
.Ld151:
	mfence
	inc qword ptr [rip + runtime_block_20f838]
.Ld15b:
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rip + runtime_long_20f830], rax
	mov al, 1
	jmp .Ld123
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size guard_call_with_fault_catch, . - guard_call_with_fault_catch
.endif

// Returns true while a guarded call is running.
.ifndef FROM_C_is_inside_guarded_call
	.section .text.is_inside_guarded_call,"ax",@progbits
	.globl is_inside_guarded_call
	.type is_inside_guarded_call,@function
is_inside_guarded_call:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + runtime_long_20f830], 0
	setne al
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_inside_guarded_call, . - is_inside_guarded_call
.endif

// Returns the pointer of the active guarded call.
.ifndef FROM_C_get_guard_context
	.section .text.get_guard_context,"ax",@progbits
	.globl get_guard_context
	.type get_guard_context,@function
get_guard_context:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + runtime_long_20f830]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_guard_context, . - get_guard_context
.endif

// Copies the counters of guarded calls and faults.
.ifndef FROM_C_get_guard_statistics
	.section .text.get_guard_statistics,"ax",@progbits
	.globl get_guard_statistics
	.type get_guard_statistics,@function
get_guard_statistics:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rcx, qword ptr [rip + runtime_long_20f848]
	mov qword ptr [rdi + 16], rcx
	movups xmm0, xmmword ptr [rip + runtime_block_20f838]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x66,0x90
	.size get_guard_statistics, . - get_guard_statistics
.endif

// Clears the active guard context.
.ifndef FROM_C_reset_guard_state
	.section .text.reset_guard_state,"ax",@progbits
	.globl reset_guard_state
	.type reset_guard_state,@function
reset_guard_state:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + runtime_long_20f830], 0
	lea rdi, [rip + runtime_block_20f838]
	mov edx, 24
	xor esi, esi
	pop rbp
	jmp memset
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size reset_guard_state, . - reset_guard_state
.endif

// Empty callback.
.ifndef FROM_C_do_nothing_callback
	.section .text.do_nothing_callback,"ax",@progbits
	.globl do_nothing_callback
	.type do_nothing_callback,@function
do_nothing_callback:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size do_nothing_callback, . - do_nothing_callback
.endif

// Always returns 0.
.ifndef FROM_C_return_zero_texture_stub
	.section .text.return_zero_texture_stub,"ax",@progbits
	.globl return_zero_texture_stub
	.type return_zero_texture_stub,@function
return_zero_texture_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size return_zero_texture_stub, . - return_zero_texture_stub
.endif

// Callback that always returns true.
.ifndef FROM_C_accept_texture_callback
	.section .text.accept_texture_callback,"ax",@progbits
	.globl accept_texture_callback
	.type accept_texture_callback,@function
accept_texture_callback:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, qword ptr [rdi + 8]
	mov qword ptr [rbp - 8], rax
	lea rdi, [rdx + 24]
	lea rsi, [rbp - 8]
	mov edx, 8
	call memcpy_import
	mov al, 1
	add rsp, 16
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size accept_texture_callback, . - accept_texture_callback
.endif

// Always returns 2.
.ifndef FROM_C_return_two_stub
	.section .text.return_two_stub,"ax",@progbits
	.globl return_two_stub
	.type return_two_stub,@function
return_two_stub:
	push rbp
	mov rbp, rsp
	mov eax, 2
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size return_two_stub, . - return_two_stub
.endif

// Calls the function passed in.
.ifndef FROM_C_call_given_callback
	.section .text.call_given_callback,"ax",@progbits
	.globl call_given_callback
	.type call_given_callback,@function
call_given_callback:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp rdi
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size call_given_callback, . - call_given_callback
.endif

// Exported wrapper that does nothing.
.ifndef FROM_C_export_empty_wrapper
	.section .text.export_empty_wrapper,"ax",@progbits
	.globl export_empty_wrapper
	.type export_empty_wrapper,@function
export_empty_wrapper:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp do_nothing_callback
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_empty_wrapper, . - export_empty_wrapper
.endif

// Calls the given function with one argument.
.ifndef FROM_C_call_routine_with_context
	.section .text.call_routine_with_context,"ax",@progbits
	.globl call_routine_with_context
	.type call_routine_with_context,@function
call_routine_with_context:
	push rbp
	mov rbp, rsp
	and rsp, -16
	mov rax, rdi
	mov rdi, rsi
	call rax
	mov rsp, rbp
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size call_routine_with_context, . - call_routine_with_context
.endif

// Unsure: exported wrapper that forwards two values to a helper.
.ifndef FROM_C_export_two_argument_helper
	.section .text.export_two_argument_helper,"ax",@progbits
	.globl export_two_argument_helper
	.type export_two_argument_helper,@function
export_two_argument_helper:
	push rbp
	mov rbp, rsp
	call add_after_hook_listener
	movzx eax, al
	pop rbp
	ret
	.byte 0x66,0x90
	.size export_two_argument_helper, . - export_two_argument_helper
.endif

// Reallocates a long std::string with more capacity and copies old parts around an inserted gap.
.ifndef FROM_C_string_grow_and_replace
	.section .text.string_grow_and_replace,"ax",@progbits
	.globl string_grow_and_replace
	.type string_grow_and_replace,@function
string_grow_and_replace:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdi
	mov rax, -10
	sub rax, rsi
	cmp rax, rdx
	jb .L372ad
	mov r15, r8
	test byte ptr [rbx], 1
	je .L371a9
	mov rax, qword ptr [rbx + 16]
	jmp .L371ad
.L371a9:
	lea rax, [rbx + 1]
.L371ad:
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 64], r9
	mov qword ptr [rbp - 56], rcx
	mov r13, -9
	movabs rax, 9223372036854775794
	cmp rsi, rax
	ja .L37203
	add rdx, rsi
	lea rax, [rsi + rsi]
	cmp rdx, rax
	cmovbe rdx, rax
	mov rax, rdx
	or rax, 7
	lea rcx, [rax + 1]
	cmp rax, 23
	mov eax, 26
	cmovne rax, rcx
	cmp rdx, 23
	mov r13d, 23
	cmovae r13, rax
.L37203:
	mov qword ptr [rbp - 72], rsi
	mov r14, qword ptr [rbp + 16]
	mov rdi, r13
	call operator_new
	mov r12, rax
	test r15, r15
	je .L3722a
	mov rdi, r12
	mov rsi, qword ptr [rbp - 48]
	mov rdx, r15
	call memmove
.L3722a:
	test r14, r14
	je .L3723f
	mov rsi, qword ptr [rbp + 24]
	lea rdi, [r12 + r15]
	mov rdx, r14
	call memcpy_import
.L3723f:
	mov rsi, qword ptr [rbp - 64]
	lea rax, [rsi + r15]
	mov rdx, qword ptr [rbp - 56]
	sub rdx, rax
	mov qword ptr [rbp - 56], rdx
	je .L37270
	mov rax, qword ptr [rbp - 48]
	add rax, r15
	add rsi, rax
	mov rdi, r12
	add rdi, r15
	add rdi, r14
	call memmove
	mov rdx, qword ptr [rbp - 56]
.L37270:
	cmp qword ptr [rbp - 72], 22
	je .L37284
	mov rdi, qword ptr [rbp - 48]
	call operator_delete
	mov rdx, qword ptr [rbp - 56]
.L37284:
	mov qword ptr [rbx + 16], r12
	or r13, 1
	mov qword ptr [rbx], r13
	add r14, r15
	add r14, rdx
	mov qword ptr [rbx + 8], r14
	mov byte ptr [r12 + r14], 0
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L372ad:
	mov rdi, rbx
	call basic_string_append
	int3
	.size string_grow_and_replace, . - string_grow_and_replace
.endif

// Unsure: small string helper with two arguments, likely appending a C string to a std::string.
.ifndef FROM_C_string_append_cstring
	.section .text.string_append_cstring,"ax",@progbits
	.globl string_append_cstring
	.type string_append_cstring,@function
string_append_cstring:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rdi, rsi
	call strlen
	mov rdi, r14
	mov rsi, rbx
	mov rdx, rax
	pop rbx
	pop r14
	pop rbp
	jmp inside_370bc
	int3
	.size string_append_cstring, . - string_append_cstring
.endif

// Appends one character to a std::string, growing it when full.
.ifndef FROM_C_string_push_back
	.section .text.string_push_back,"ax",@progbits
	.globl string_push_back
	.type string_push_back,@function
string_push_back:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	mov r14, rdi
	movzx ecx, byte ptr [rdi]
	test cl, 1
	jne .L37312
	mov r15d, 22
	cmp ecx, 44
	je .L37325
	mov eax, ecx
	shr eax
	add ecx, 2
	mov byte ptr [r14], cl
	inc r14
	mov rcx, r14
	jmp .L37355
.L37312:
	mov r15, qword ptr [r14]
	mov rax, qword ptr [r14 + 8]
	and r15, -2
	dec r15
	cmp rax, r15
	jne .L37349
.L37325:
	mov qword ptr [rsp], 0
	mov edx, 1
	mov rdi, r14
	mov rsi, r15
	mov rcx, r15
	mov r8, r15
	xor r9d, r9d
	call string_insert_buffer
	mov rax, r15
.L37349:
	mov rcx, qword ptr [r14 + 16]
	lea rdx, [rax + 1]
	mov qword ptr [r14 + 8], rdx
.L37355:
	mov byte ptr [rcx + rax], bl
	mov byte ptr [rcx + rax + 1], 0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size string_push_back, . - string_push_back
.endif

// Replaces a std::string's contents with a buffer of given length, reallocating if needed.
.ifndef FROM_C_string_assign_buffer
	.section .text.string_assign_buffer,"ax",@progbits
	.globl string_assign_buffer
	.type string_assign_buffer,@function
string_assign_buffer:
	push rbp
	mov rbp, rsp
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_37372
inside_37372:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdx
	mov rax, rsi
	mov rbx, rdi
	mov rcx, qword ptr [rdi]
	mov rdx, rcx
	and rdx, -2
	dec rdx
	test byte ptr [rdi], 1
	mov esi, 22
	cmovne rsi, rdx
	mov rdx, r14
	sub rdx, rsi
	jbe .L373b1
	test cl, 1
	je .L373bc
	mov rcx, qword ptr [rbx + 8]
	jmp .L373c1
.L373b1:
	test cl, 1
	je .L373d8
	mov r15, qword ptr [rbx + 16]
	jmp .L373dc
.L373bc:
	shr ecx
	and ecx, 127
.L373c1:
	mov rdi, rbx
	xor r8d, r8d
	mov r9, rcx
	push rax
	push r14
	call string_grow_and_replace
	add rsp, 16
	jmp .L37407
.L373d8:
	lea r15, [rbx + 1]
.L373dc:
	test r14, r14
	je .L373f1
	mov rdi, r15
	mov rsi, rax
	mov rdx, r14
	call memmove
	mov cl, byte ptr [rbx]
.L373f1:
	test cl, 1
	jne .L373fe
	lea eax, [r14 + r14]
	mov byte ptr [rbx], al
	jmp .L37402
.L373fe:
	mov qword ptr [rbx + 8], r14
.L37402:
	mov byte ptr [r15 + r14], 0
.L37407:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size string_assign_buffer, . - string_assign_buffer
.endif

// Unsure: two-argument wrapper that likely assigns a C string to a std::string.
.ifndef FROM_C_string_assign_cstring
	.section .text.string_assign_cstring,"ax",@progbits
	.globl string_assign_cstring
	.type string_assign_cstring,@function
string_assign_cstring:
	push rbp
	mov rbp, rsp
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rdi, rsi
	call strlen
	mov rdi, r14
	mov rsi, rbx
	mov rdx, rax
	pop rbx
	pop r14
	pop rbp
	jmp inside_37372
	int3
	.size string_assign_cstring, . - string_assign_cstring
.endif

// Replaces a range inside a std::string with new characters, growing if needed.
.ifndef FROM_C_string_replace_range
	.section .text.string_replace_range,"ax",@progbits
	.globl string_replace_range
	.type string_replace_range,@function
string_replace_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rcx
	mov r12, rdx
	mov r13, rsi
	mov rbx, rdi
	movzx eax, byte ptr [rdi]
	test al, 1
	je .L3746f
	mov r14, qword ptr [rbx + 8]
	jmp .L37475
.L3746f:
	mov r14d, eax
	shr r14d
.L37475:
	cmp r14, r13
	jb .L37553
	mov rcx, qword ptr [rbx]
	mov rdx, rcx
	and rdx, -2
	dec rdx
	test al, 1
	mov esi, 22
	cmovne rsi, rdx
	mov rax, rsi
	sub rax, r14
	cmp rax, r15
	jae .L374c3
	lea rdx, [r14 + r15]
	sub rdx, rsi
	mov rdi, rbx
	mov rcx, r14
	mov r8, r13
	xor r9d, r9d
	push r12
	push r15
	call string_grow_and_replace
	add rsp, 16
	jmp .L37541
.L374c3:
	test r15, r15
	je .L37541
	test cl, 1
	je .L374d3
	mov rax, qword ptr [rbx + 16]
	jmp .L374d7
.L374d3:
	lea rax, [rbx + 1]
.L374d7:
	mov rdx, r14
	sub rdx, r13
	mov qword ptr [rbp - 48], rax
	je .L37513
	lea rsi, [rax + r13]
	mov rax, qword ptr [rbp - 48]
	add rax, r14
	xor ecx, ecx
	cmp rax, r12
	mov eax, 0
	cmova rax, r15
	cmp rsi, r12
	cmova rax, rcx
	add r12, rax
	lea rdi, [rsi + r15]
	call memmove
	mov rax, qword ptr [rbp - 48]
.L37513:
	add r13, rax
	mov rdi, r13
	mov rsi, r12
	mov rdx, r15
	call memmove
	add r14, r15
	test byte ptr [rbx], 1
	jne .L37534
	lea eax, [r14 + r14]
	mov byte ptr [rbx], al
	jmp .L37538
.L37534:
	mov qword ptr [rbx + 8], r14
.L37538:
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [rax + r14], 0
.L37541:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L37553:
	mov rdi, rbx
	call throw_string_out_of_range
	int3
	.size string_replace_range, . - string_replace_range
.endif

// Measures a C string and replaces a range of a std::string with it.
.ifndef FROM_C_string_replace_with_cstring
	.section .text.string_replace_with_cstring,"ax",@progbits
	.globl string_replace_with_cstring
	.type string_replace_with_cstring,@function
string_replace_with_cstring:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	mov rdi, rdx
	call strlen
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	mov rcx, rax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp string_replace_range
	.size string_replace_with_cstring, . - string_replace_with_cstring
.endif

// Gets a std::string's data and size and searches backwards for a character.
.ifndef FROM_C_string_rfind_char
	.section .text.string_rfind_char,"ax",@progbits
	.globl string_rfind_char
	.type string_rfind_char,@function
string_rfind_char:
	movzx r8d, byte ptr [rdi]
	lea rcx, [rdi + 1]
	mov eax, r8d
	shr eax
	test r8b, 1
	cmovne rcx, qword ptr [rdi + 16]
	cmovne rax, qword ptr [rdi + 8]
	test rax, rax
	.byte 0x74,0x24
	.size string_rfind_char, . - string_rfind_char
.endif

// Searches backwards from a position for a byte and returns its index or -1.
.ifndef FROM_C_memory_rfind_byte
	.section .text.memory_rfind_byte,"ax",@progbits
	.globl memory_rfind_byte
	.type memory_rfind_byte,@function
memory_rfind_byte:
	push rbp
	mov rbp, rsp
	lea rdi, [rdx + 1]
	cmp rax, rdx
	cmovbe rdi, rax
.L375c1:
	test rdi, rdi
	je .L375de
	lea rax, [rdi - 1]
	cmp byte ptr [rcx + rdi - 1], sil
	mov rdi, rax
	jne .L375c1
	jmp .L375e5
	.globl inside_375d6
inside_375d6:
	mov rax, -1
	ret
.L375de:
	mov rax, -1
.L375e5:
	pop rbp
	ret
	int3
	.size memory_rfind_byte, . - memory_rfind_byte
.endif

// Inserts a C string into a std::string at a position, growing the buffer when needed.
.ifndef FROM_C_string_insert_buffer
	.section .text.string_insert_buffer,"ax",@progbits
	.globl string_insert_buffer
	.type string_insert_buffer,@function
string_insert_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	mov rax, -9
	sub rax, rsi
	cmp rax, rdx
	jb .L376ec
	mov r13, r8
	mov r14, rsi
	test byte ptr [rbx], 1
	je .L37620
	mov rax, qword ptr [rbx + 16]
	jmp .L37624
.L37620:
	lea rax, [rbx + 1]
.L37624:
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 64], r9
	mov r15, -9
	movabs rax, 9223372036854775794
	cmp r14, rax
	ja .L3767a
	add rdx, r14
	lea rax, [r14 + r14]
	cmp rdx, rax
	cmovbe rdx, rax
	mov rax, rdx
	or rax, 7
	lea rcx, [rax + 1]
	cmp rax, 23
	mov eax, 26
	cmovne rax, rcx
	cmp rdx, 23
	mov r15d, 23
	cmovae r15, rax
.L3767a:
	mov rdi, r15
	call operator_new
	mov r12, rax
	test r13, r13
	je .L37699
	mov rdi, r12
	mov rsi, qword ptr [rbp - 48]
	mov rdx, r13
	call memmove
.L37699:
	mov rsi, qword ptr [rbp - 64]
	lea rax, [rsi + r13]
	mov rdx, qword ptr [rbp - 56]
	sub rdx, rax
	je .L376c3
	mov rax, qword ptr [rbp - 48]
	add rax, r13
	add rsi, rax
	mov rdi, r12
	add rdi, r13
	add rdi, qword ptr [rbp + 16]
	call memmove
.L376c3:
	cmp r14, 22
	je .L376d2
	mov rdi, qword ptr [rbp - 48]
	call operator_delete
.L376d2:
	mov qword ptr [rbx + 16], r12
	or r15, 1
	mov qword ptr [rbx], r15
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L376ec:
	mov rdi, rbx
	call basic_string_append
	.globl inside_376f4
inside_376f4:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rdx
	mov rbx, rdi
	mov qword ptr [rbp - 56], rsi
	mov rdi, rsi
	call strlen
	mov r12, rax
	movzx r15d, byte ptr [r14]
	test r15b, 1
	je .L3772a
	mov r15, qword ptr [r14 + 8]
	jmp .L3772d
.L3772a:
	shr r15d
.L3772d:
	lea rsi, [r15 + r12]
	lea rdx, [rbp - 41]
	mov rdi, rbx
	call string_resize_or_reserve
	test byte ptr [rbx], 1
	je .L37748
	mov r13, qword ptr [rbx + 16]
	jmp .L3774c
.L37748:
	lea r13, [rbx + 1]
.L3774c:
	test r12, r12
	je .L37760
	mov rdi, r13
	mov rsi, qword ptr [rbp - 56]
	mov rdx, r12
	call memmove
.L37760:
	add r13, r12
	test r15, r15
	je .L37785
	test byte ptr [r14], 1
	je .L37774
	mov r14, qword ptr [r14 + 16]
	jmp .L37777
.L37774:
	inc r14
.L37777:
	mov rdi, r13
	mov rsi, r14
	mov rdx, r15
	call memmove
.L37785:
	mov byte ptr [r13 + r15], 0
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size string_insert_buffer, . - string_insert_buffer
.endif

// Unsure: changes a std::string's capacity or size, moving between short and long form.
.ifndef FROM_C_string_resize_or_reserve
	.section .text.string_resize_or_reserve,"ax",@progbits
	.globl string_resize_or_reserve
	.type string_resize_or_reserve,@function
string_resize_or_reserve:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	cmp rsi, -8
	jae .L3780b
	mov r14, rsi
	cmp rsi, 22
	ja .L377d0
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], 0
	add r14b, r14b
	mov byte ptr [rbx], r14b
	jmp .L37800
.L377d0:
	mov rax, r14
	or rax, 7
	lea rcx, [rax + 1]
	cmp rax, 23
	mov r15d, 26
	cmovne r15, rcx
	mov rdi, r15
	call operator_new
	or r15, 1
	mov qword ptr [rbx], r15
	mov qword ptr [rbx + 16], rax
	mov qword ptr [rbx + 8], r14
.L37800:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L3780b:
	mov rdi, rbx
	call basic_string_append
	.globl inside_37813
inside_37813:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 456
	mov r10, rdi
	lea rdi, [rbp - 208]
	mov qword ptr [rdi + 8], rsi
	mov qword ptr [rdi + 16], rdx
	mov qword ptr [rdi + 24], rcx
	mov qword ptr [rdi + 32], r8
	mov qword ptr [rdi + 40], r9
	test al, al
	je .L37867
	movaps xmmword ptr [rbp - 160], xmm0
	movaps xmmword ptr [rbp - 144], xmm1
	movaps xmmword ptr [rbp - 128], xmm2
	movaps xmmword ptr [rbp - 112], xmm3
	movaps xmmword ptr [rbp - 96], xmm4
	movaps xmmword ptr [rbp - 80], xmm5
	movaps xmmword ptr [rbp - 64], xmm6
	movaps xmmword ptr [rbp - 48], xmm7
.L37867:
	lea rcx, [rbp - 32]
	mov qword ptr [rcx + 16], rdi
	lea rax, [rbp + 16]
	mov qword ptr [rcx + 8], rax
	movabs rax, 206158430216
	mov qword ptr [rcx], rax
	lea rbx, [rbp - 464]
	mov esi, 256
	mov rdi, rbx
	mov rdx, r10
	call import_thunk_libc_0e0
	mov rdi, rbx
	call write_log_line_39870
	ud2
	.size string_resize_or_reserve, . - string_resize_or_reserve
.endif

// Constructs a std::string from a C string by measuring it and copying.
.ifndef FROM_C_string_construct_from_cstring
	.section .text.string_construct_from_cstring,"ax",@progbits
	.globl string_construct_from_cstring
	.type string_construct_from_cstring,@function
string_construct_from_cstring:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rcx, rsi
	mov rbx, rdi
	lea rdx, [rip + aLu]
	lea r14, [rbp - 48]
	mov esi, 32
	mov rdi, r14
	xor eax, eax
	call measure_text_length_import
	movsxd rdx, eax
	mov rdi, rbx
	mov rsi, r14
	call string_init_with_length
	mov rax, rbx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size string_construct_from_cstring, . - string_construct_from_cstring
.endif

// Returns the next prime at or above the given number, as hash tables need it.
.ifndef FROM_C_next_prime_number
	.section .text.next_prime_number,"ax",@progbits
	.globl next_prime_number
	.type next_prime_number,@function
next_prime_number:
	push rbp
	mov rbp, rsp
	cmp rdi, 3
	jb .L3792f
	or rdi, 1
	mov rax, rdi
.L378fb:
	mov rdi, rax
	cmp rax, 9
	jb .L3792f
	mov ecx, 3
.L37909:
	mov rax, rdi
	xor edx, edx
	div rcx
	test rdx, rdx
	je .L37926
	add rcx, 2
	mov rax, rcx
	imul rax, rcx
	cmp rax, rdi
	jbe .L37909
.L37926:
	lea rax, [rdi + 2]
	test rdx, rdx
	je .L378fb
.L3792f:
	mov rax, rdi
	pop rbp
	ret
	.size next_prime_number, . - next_prime_number
.endif

// Heap-sorts an array of 64-bit values.
.ifndef FROM_C_sort_heap_u64
	.section .text.sort_heap_u64,"ax",@progbits
	.globl sort_heap_u64
	.type sort_heap_u64,@function
sort_heap_u64:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rsi
	sub r15, rdi
	sar r15, 3
	cmp r15, 1
	jle .L37a57
	mov rbx, rsi
	mov r14, rdi
	lea r13, [r15 - 2]
	shr r13
	lea r12, [rdi + 8*r13]
	inc r13
.L3796a:
	mov rdi, r14
	lea rsi, [rbp - 41]
	mov rdx, r15
	mov rcx, r12
	call heap_sift_down
	add r12, -8
	dec r13
	jne .L3796a
.L37985:
	mov rcx, qword ptr [r14]
	lea rdx, [r15 - 2]
	shr rdx
	mov rsi, r14
	xor r8d, r8d
.L37995:
	lea rax, [rsi + 8*r8]
	add rax, 8
	lea rdi, [2*r8 + 1]
	lea r9, [2*r8 + 2]
	cmp r9, r15
	jge .L379d3
	lea r8, [rsi + 8*r8]
	lea r10, [r8 + 16]
	mov r11, qword ptr [r8 + 8]
	mov r8, qword ptr [r8 + 16]
	cmp r11, r8
	cmova r8, r11
	cmovb rax, r10
	cmovb rdi, r9
	jmp .L379d6
.L379d3:
	mov r8, qword ptr [rax]
.L379d6:
	mov qword ptr [rsi], r8
	mov rsi, rax
	mov r8, rdi
	cmp rdi, rdx
	jle .L37995
	add rbx, -8
	cmp rax, rbx
	je .L37a43
	mov rdx, qword ptr [rbx]
	mov qword ptr [rax], rdx
	mov qword ptr [rbx], rcx
	mov rcx, rax
	sub rcx, r14
	add rcx, 8
	sar rcx, 3
	cmp rcx, 2
	jl .L37a46
	add rcx, -2
	shr rcx
	mov rsi, qword ptr [r14 + 8*rcx]
	mov rdx, qword ptr [rax]
	cmp rsi, rdx
	jae .L37a46
	lea rdi, [r14 + 8*rcx]
.L37a21:
	mov qword ptr [rax], rsi
	mov rax, rdi
	test rcx, rcx
	je .L37a3e
	dec rcx
	shr rcx
	lea rdi, [r14 + 8*rcx]
	mov rsi, qword ptr [rdi]
	cmp rsi, rdx
	jb .L37a21
.L37a3e:
	mov qword ptr [rax], rdx
	jmp .L37a46
.L37a43:
	mov qword ptr [rax], rcx
.L37a46:
	lea rax, [r15 - 1]
	cmp r15, 2
	mov r15, rax
	jg .L37985
.L37a57:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sort_heap_u64, . - sort_heap_u64
.endif

// Initializes a std::string with a copy of a buffer of known length.
.ifndef FROM_C_string_init_with_length
	.section .text.string_init_with_length,"ax",@progbits
	.globl string_init_with_length
	.type string_init_with_length,@function
string_init_with_length:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rdi
	cmp rdx, -8
	jae .L37b21
	mov rbx, rdx
	mov r15, rsi
	cmp rdx, 23
	jae .L37ad2
	lea eax, [rbx + rbx]
	mov byte ptr [r14], al
	inc r14
	test rbx, rbx
	jne .L37b05
	jmp .L37b13
.L37ad2:
	mov rax, rbx
	or rax, 7
	lea rcx, [rax + 1]
	cmp rax, 23
	mov r12d, 26
	cmovne r12, rcx
	mov rdi, r12
	call operator_new
	mov qword ptr [r14 + 16], rax
	or r12, 1
	mov qword ptr [r14], r12
	mov qword ptr [r14 + 8], rbx
	mov r14, rax
.L37b05:
	mov rdi, r14
	mov rsi, r15
	mov rdx, rbx
	call memmove
.L37b13:
	mov byte ptr [r14 + rbx], 0
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L37b21:
	mov rdi, r14
	call basic_string_append
	.size string_init_with_length, . - string_init_with_length
.endif

// Checks whether a heap node has children and sifts it down.
.ifndef FROM_C_heap_sift_down
	.section .text.heap_sift_down,"ax",@progbits
	.globl heap_sift_down
	.type heap_sift_down,@function
heap_sift_down:
	cmp rdx, 2
	jl inside_37bf1
	mov r9, rcx
	sub r9, rdi
	mov rsi, r9
	sar rsi, 3
	lea rax, [rdx - 2]
	shr rax
	cmp rax, rsi
	jl inside_37bf1
	.size heap_sift_down, . - heap_sift_down
.endif

// Moves one element down a max-heap of 64-bit values until it fits.
.ifndef FROM_C_sift_down_heap_element
	.section .text.sift_down_heap_element,"ax",@progbits
	.globl sift_down_heap_element
	.type sift_down_heap_element,@function
sift_down_heap_element:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sar r9, 2
	lea r10, [r9 + 1]
	lea rsi, [rdi + 8*r9]
	add rsi, 8
	add r9, 2
	cmp r9, rdx
	jge .L37b8c
	lea r11, [rsi + 8]
	mov rbx, qword ptr [rsi]
	mov r8, qword ptr [rsi + 8]
	cmp rbx, r8
	cmova r8, rbx
	cmovb rsi, r11
	cmovb r10, r9
	jmp .L37b8f
.L37b8c:
	mov r8, qword ptr [rsi]
.L37b8f:
	mov r9, qword ptr [rcx]
	cmp r8, r9
	jb .L37bed
.L37b97:
	mov qword ptr [rcx], r8
	mov rcx, rsi
	cmp rax, r10
	jl .L37bea
	lea rsi, [r10 + r10]
	lea r11, [2*r10 + 1]
	lea rsi, [rdi + 8*rsi]
	add rsi, 8
	lea r10, [2*r10 + 2]
	cmp r10, rdx
	jge .L37bdf
	lea rbx, [rsi + 8]
	mov r14, qword ptr [rsi]
	mov r8, qword ptr [rsi + 8]
	cmp r14, r8
	cmova r8, r14
	cmovb rsi, rbx
	cmovb r11, r10
	jmp .L37be2
.L37bdf:
	mov r8, qword ptr [rsi]
.L37be2:
	mov r10, r11
	cmp r8, r9
	jae .L37b97
.L37bea:
	mov qword ptr [rcx], r9
.L37bed:
	pop rbx
	pop r14
	pop rbp
	.globl inside_37bf1
inside_37bf1:
	ret
	.size sift_down_heap_element, . - sift_down_heap_element
.endif

// Unsure: empty function that only returns.
.ifndef FROM_C_do_nothing_stub_37bf2
	.section .text.do_nothing_stub_37bf2,"ax",@progbits
	.globl do_nothing_stub_37bf2
	.type do_nothing_stub_37bf2,@function
do_nothing_stub_37bf2:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size do_nothing_stub_37bf2, . - do_nothing_stub_37bf2
.endif

// Sort comparison that returns the difference of two leading integers.
.ifndef FROM_C_compare_first_int
	.section .text.compare_first_int,"ax",@progbits
	.globl compare_first_int
	.type compare_first_int,@function
compare_first_int:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rdi]
	sub eax, dword ptr [rsi]
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size compare_first_int, . - compare_first_int
.endif

// Unsure: stub with one argument that does nothing visible.
.ifndef FROM_C_ignore_one_argument
	.section .text.ignore_one_argument,"ax",@progbits
	.globl ignore_one_argument
	.type ignore_one_argument,@function
ignore_one_argument:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp set_frame_count_source
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size ignore_one_argument, . - ignore_one_argument
.endif

// Unsure: stub with one argument that does nothing visible.
.ifndef FROM_C_ignore_value_hook
	.section .text.ignore_value_hook,"ax",@progbits
	.globl ignore_value_hook
	.type ignore_value_hook,@function
ignore_value_hook:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp block_keys_for_frames
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size ignore_value_hook, . - ignore_value_hook
.endif

// Unsure: stub that does nothing visible.
.ifndef FROM_C_return_without_effect
	.section .text.return_without_effect,"ax",@progbits
	.globl return_without_effect
	.type return_without_effect,@function
return_without_effect:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + has_nonempty_host_text]
	pop rbp
	jmp set_main_routine_marker
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size return_without_effect, . - return_without_effect
.endif

// Allocates memory and aborts with out of memory when that fails.
.ifndef FROM_C_operator_new
	.section .text.operator_new,"ax",@progbits
	.globl operator_new
	.type operator_new,@function
operator_new:
	push rbp
	mov rbp, rsp
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	push rbp
	mov rbp, rsp
	cmp rdi, 1
	adc rdi, 0
	call malloc
	test rax, rax
	je .L3ea81
	pop rbp
	ret
.L3ea81:
	lea rdi, [rip + aOutOfMemory]
	call fail_out_of_memory
	.globl inside_3ea8d
inside_3ea8d:
	push rbp
	mov rbp, rsp
	cmp rdi, 1
	adc rdi, 0
	pop rbp
	jmp malloc
	.size operator_new, . - operator_new
.endif

// Releases memory allocated with operator new.
.ifndef FROM_C_operator_delete
	.section .text.operator_delete,"ax",@progbits
	.globl operator_delete
	.type operator_delete,@function
operator_delete:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp free
	.size operator_delete, . - operator_delete
.endif

// Ends the program after a failed allocation.
.ifndef FROM_C_fail_out_of_memory
	.section .text.fail_out_of_memory,"ax",@progbits
	.globl fail_out_of_memory
	.type fail_out_of_memory,@function
fail_out_of_memory:
	push rbp
	mov rbp, rsp
	call write_log_line_39870
	ud2
	.size fail_out_of_memory, . - fail_out_of_memory
.endif

// Stub that returns zero.
.ifndef FROM_C_return_zero
	.section .text.return_zero,"ax",@progbits
	.globl return_zero
	.type return_zero,@function
return_zero:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero, . - return_zero
.endif

// Stub that returns one.
.ifndef FROM_C_return_one
	.section .text.return_one,"ax",@progbits
	.globl return_one
	.type return_one,@function
return_one:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size return_one, . - return_one
.endif

// Stub that returns zero.
.ifndef FROM_C_return_zero_stub_44b04
	.section .text.return_zero_stub_44b04,"ax",@progbits
	.globl return_zero_stub_44b04
	.type return_zero_stub_44b04,@function
return_zero_stub_44b04:
	xor eax, eax
	ret
	.size return_zero_stub_44b04, . - return_zero_stub_44b04
.endif

// Returns a text from an offset table by index.
.ifndef FROM_C_get_message_by_index
	.section .text.get_message_by_index,"ax",@progbits
	.globl get_message_by_index
	.type get_message_by_index,@function
get_message_by_index:
	push rbp
	mov rbp, rsp
	movsxd rax, edi
	lea rcx, [rip + runtime_data_186cac]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	pop rbp
	ret
	.size get_message_by_index, . - get_message_by_index
.endif

// Constructs a std::string from a C string.
.ifndef FROM_C_string_assign_from_cstring
	.section .text.string_assign_from_cstring,"ax",@progbits
	.globl string_assign_from_cstring
	.type string_assign_from_cstring,@function
string_assign_from_cstring:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, rsi
	mov rbx, rdi
	mov rdi, rsi
	call strlen
	cmp rax, -8
	jae .L46607
	mov r14, rax
	cmp rax, 23
	jae .L465b8
	lea eax, [r14 + r14]
	mov byte ptr [rbx], al
	inc rbx
	test r14, r14
	jne .L465eb
	jmp .L465f9
.L465b8:
	mov rax, r14
	or rax, 7
	lea rcx, [rax + 1]
	cmp rax, 23
	mov r12d, 26
	cmovne r12, rcx
	mov rdi, r12
	call operator_new
	mov qword ptr [rbx + 16], rax
	or r12, 1
	mov qword ptr [rbx], r12
	mov qword ptr [rbx + 8], r14
	mov rbx, rax
.L465eb:
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
	call memmove
.L465f9:
	mov byte ptr [rbx + r14], 0
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L46607:
	mov rdi, rbx
	call basic_string_append
	int3
	.size string_assign_from_cstring, . - string_assign_from_cstring
.endif

// Throws the vector length error for a list of 4-byte items.
.ifndef FROM_C_throw_vector_length_error_u32
	.section .text.throw_vector_length_error_u32,"ax",@progbits
	.globl throw_vector_length_error_u32
	.type throw_vector_length_error_u32,@function
throw_vector_length_error_u32:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_u32, . - throw_vector_length_error_u32
.endif

// Checks the count and allocates an array of 4-byte items.
.ifndef FROM_C_allocate_u32_array
	.section .text.allocate_u32_array,"ax",@progbits
	.globl allocate_u32_array
	.type allocate_u32_array,@function
allocate_u32_array:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	shr rax, 62
	jne .L4b52f
	mov rbx, rsi
	lea rdi, [4*rsi]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L4b52f:
	call throw_bad_array_new_length
	.size allocate_u32_array, . - allocate_u32_array
.endif

// Throws the vector length error for a list of 8-byte items.
.ifndef FROM_C_throw_vector_length_error_u64
	.section .text.throw_vector_length_error_u64,"ax",@progbits
	.globl throw_vector_length_error_u64
	.type throw_vector_length_error_u64,@function
throw_vector_length_error_u64:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_u64, . - throw_vector_length_error_u64
.endif

// Checks the count and allocates an array of 8-byte items.
.ifndef FROM_C_allocate_u64_array
	.section .text.allocate_u64_array,"ax",@progbits
	.globl allocate_u64_array
	.type allocate_u64_array,@function
allocate_u64_array:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	shr rax, 61
	jne .L4b56d
	mov rbx, rsi
	lea rdi, [8*rsi]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L4b56d:
	call throw_bad_array_new_length
	.size allocate_u64_array, . - allocate_u64_array
.endif

// Links a new node into a tree map and rebalances it.
.ifndef FROM_C_tree_link_shape_node
	.section .text.tree_link_shape_node,"ax",@progbits
	.globl tree_link_shape_node
	.type tree_link_shape_node,@function
tree_link_shape_node:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rcx], xmm0
	mov qword ptr [rcx + 16], rsi
	mov qword ptr [rdx], rcx
	mov rax, qword ptr [rdi]
	mov rax, qword ptr [rax]
	test rax, rax
	je .L4b68d
	mov qword ptr [rbx], rax
	mov rcx, qword ptr [rdx]
.L4b68d:
	mov rdi, qword ptr [rbx + 8]
	mov rsi, rcx
	call tree_rebalance_after_insert_checked
	inc qword ptr [rbx + 16]
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size tree_link_shape_node, . - tree_link_shape_node
.endif

// Colors a new tree node and rebalances unless it is the root.
.ifndef FROM_C_tree_rebalance_after_insert_checked
	.section .text.tree_rebalance_after_insert_checked,"ax",@progbits
	.globl tree_rebalance_after_insert_checked
	.type tree_rebalance_after_insert_checked,@function
tree_rebalance_after_insert_checked:
	cmp rsi, rdi
	sete byte ptr [rsi + 24]
	je inside_4b7fe
	.size tree_rebalance_after_insert_checked, . - tree_rebalance_after_insert_checked
.endif

// Restores red-black tree balance after an insert with rotations.
.ifndef FROM_C_tree_rebalance_after_insert
	.section .text.tree_rebalance_after_insert,"ax",@progbits
	.globl tree_rebalance_after_insert
	.type tree_rebalance_after_insert,@function
tree_rebalance_after_insert:
	push rbp
	mov rbp, rsp
	mov dl, 1
.L4b6b7:
	mov rcx, qword ptr [rsi + 16]
	cmp byte ptr [rcx + 24], 0
	jne .L4b7fd
	mov rax, qword ptr [rcx + 16]
	mov r8, qword ptr [rax]
	cmp r8, rcx
	je .L4b6df
	test r8, r8
	je .L4b70a
	cmp byte ptr [r8 + 24], 0
	je .L4b6ef
	jmp .L4b70a
.L4b6df:
	mov r8, qword ptr [rax + 8]
	test r8, r8
	je .L4b714
	cmp byte ptr [r8 + 24], 0
	jne .L4b714
.L4b6ef:
	add r8, 24
	mov byte ptr [rcx + 24], dl
	mov rsi, rax
	cmp rax, rdi
	sete byte ptr [rax + 24]
	mov byte ptr [r8], dl
	jne .L4b6b7
	jmp .L4b7fd
.L4b70a:
	cmp qword ptr [rcx], rsi
	je .L4b75d
	mov rsi, rcx
	jmp .L4b78f
.L4b714:
	cmp qword ptr [rcx], rsi
	je .L4b7c5
	mov rdx, qword ptr [rcx + 8]
	mov rdi, qword ptr [rdx]
	mov qword ptr [rcx + 8], rdi
	mov rsi, rcx
	test rdi, rdi
	je .L4b73b
	mov qword ptr [rdi + 16], rcx
	mov rax, qword ptr [rcx + 16]
	mov rsi, qword ptr [rax]
.L4b73b:
	mov qword ptr [rdx + 16], rax
	lea rdi, [rax + 8]
	cmp rsi, rcx
	cmove rdi, rax
	mov qword ptr [rdi], rdx
	mov qword ptr [rdx], rcx
	mov qword ptr [rcx + 16], rdx
	mov rax, qword ptr [rdx + 16]
	mov rcx, qword ptr [rax]
	jmp .L4b7c8
.L4b75d:
	mov rdx, qword ptr [rsi + 8]
	mov qword ptr [rcx], rdx
	test rdx, rdx
	je .L4b771
	mov qword ptr [rdx + 16], rcx
	mov rax, qword ptr [rcx + 16]
.L4b771:
	mov qword ptr [rsi + 16], rax
	lea rdx, [rax + 8]
	cmp qword ptr [rax], rcx
	cmove rdx, rax
	mov qword ptr [rdx], rsi
	mov qword ptr [rsi + 8], rcx
	mov qword ptr [rcx + 16], rsi
	mov rax, qword ptr [rsi + 16]
.L4b78f:
	mov byte ptr [rsi + 24], 1
	mov byte ptr [rax + 24], 0
	mov rcx, qword ptr [rax + 8]
	mov rdx, qword ptr [rcx]
	mov qword ptr [rax + 8], rdx
	test rdx, rdx
	je .L4b7ab
	mov qword ptr [rdx + 16], rax
.L4b7ab:
	mov rdx, qword ptr [rax + 16]
	mov qword ptr [rcx + 16], rdx
	xor esi, esi
	cmp qword ptr [rdx], rax
	setne sil
	mov qword ptr [rdx + 8*rsi], rcx
	mov qword ptr [rcx], rax
	jmp .L4b7f9
.L4b7c5:
	mov rdx, rcx
.L4b7c8:
	mov byte ptr [rdx + 24], 1
	mov byte ptr [rax + 24], 0
	mov rdx, qword ptr [rcx + 8]
	mov qword ptr [rax], rdx
	test rdx, rdx
	je .L4b7e0
	mov qword ptr [rdx + 16], rax
.L4b7e0:
	mov rdx, qword ptr [rax + 16]
	mov qword ptr [rcx + 16], rdx
	xor esi, esi
	cmp qword ptr [rdx], rax
	setne sil
	mov qword ptr [rdx + 8*rsi], rcx
	mov qword ptr [rcx + 8], rax
.L4b7f9:
	mov qword ptr [rax + 16], rcx
.L4b7fd:
	pop rbp
	.globl inside_4b7fe
inside_4b7fe:
	ret
	int3
	.size tree_rebalance_after_insert, . - tree_rebalance_after_insert
.endif

// Links a new node into a tree map and rebalances it.
.ifndef FROM_C_tree_link_placement_node
	.section .text.tree_link_placement_node,"ax",@progbits
	.globl tree_link_placement_node
	.type tree_link_placement_node,@function
tree_link_placement_node:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rcx], xmm0
	mov qword ptr [rcx + 16], rsi
	mov qword ptr [rdx], rcx
	mov rax, qword ptr [rdi]
	mov rax, qword ptr [rax]
	test rax, rax
	je .L4bd3f
	mov qword ptr [rbx], rax
	mov rcx, qword ptr [rdx]
.L4bd3f:
	mov rdi, qword ptr [rbx + 8]
	mov rsi, rcx
	call tree_rebalance_after_insert_checked
	inc qword ptr [rbx + 16]
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size tree_link_placement_node, . - tree_link_placement_node
.endif

// Throws the vector length error for a list of 60-byte items.
.ifndef FROM_C_throw_vector_length_error_60b
	.section .text.throw_vector_length_error_60b,"ax",@progbits
	.globl throw_vector_length_error_60b
	.type throw_vector_length_error_60b,@function
throw_vector_length_error_60b:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_60b, . - throw_vector_length_error_60b
.endif

// Checks the count and allocates an array of 60-byte items.
.ifndef FROM_C_allocate_array_60b
	.section .text.allocate_array_60b,"ax",@progbits
	.globl allocate_array_60b
	.type allocate_array_60b,@function
allocate_array_60b:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 307445734561825861
	cmp rsi, rax
	jae .L4bd91
	mov rbx, rsi
	imul rdi, rsi, 60
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L4bd91:
	call throw_bad_array_new_length
	.size allocate_array_60b, . - allocate_array_60b
.endif

// Destroys a tree when the node pointer is not null.
.ifndef FROM_C_destroy_tree_if_set
	.section .text.destroy_tree_if_set,"ax",@progbits
	.globl destroy_tree_if_set
	.type destroy_tree_if_set,@function
destroy_tree_if_set:
	test rsi, rsi
	.byte 0x74,0x2d
	.size destroy_tree_if_set, . - destroy_tree_if_set
.endif

// Recursively frees both children and the node of a tree.
.ifndef FROM_C_destroy_tree_nodes
	.section .text.destroy_tree_nodes,"ax",@progbits
	.globl destroy_tree_nodes
	.type destroy_tree_nodes,@function
destroy_tree_nodes:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rsi, qword ptr [rsi]
	call destroy_tree_if_set
	mov rsi, qword ptr [rbx + 8]
	mov rdi, r14
	call destroy_tree_if_set
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp operator_delete
	.size destroy_tree_nodes, . - destroy_tree_nodes
.endif

// Empty function.
.ifndef FROM_C_nullsub_2
	.section .text.nullsub_2,"ax",@progbits
	.globl nullsub_2
	.type nullsub_2,@function
nullsub_2:
	ret
	int3
	.size nullsub_2, . - nullsub_2
.endif

// Links a new node into a tree map and rebalances it.
.ifndef FROM_C_tree_link_font_node
	.section .text.tree_link_font_node,"ax",@progbits
	.globl tree_link_font_node
	.type tree_link_font_node,@function
tree_link_font_node:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rcx], xmm0
	mov qword ptr [rcx + 16], rsi
	mov qword ptr [rdx], rcx
	mov rax, qword ptr [rdi]
	mov rax, qword ptr [rax]
	test rax, rax
	je .L4bea7
	mov qword ptr [rbx], rax
	mov rcx, qword ptr [rdx]
.L4bea7:
	mov rdi, qword ptr [rbx + 8]
	mov rsi, rcx
	call tree_rebalance_after_insert_checked
	inc qword ptr [rbx + 16]
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size tree_link_font_node, . - tree_link_font_node
.endif

// Links a new string node into a tree map and rebalances it.
.ifndef FROM_C_tree_link_name_node
	.section .text.tree_link_name_node,"ax",@progbits
	.globl tree_link_name_node
	.type tree_link_name_node,@function
tree_link_name_node:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rcx], xmm0
	mov qword ptr [rcx + 16], rsi
	mov qword ptr [rdx], rcx
	mov rax, qword ptr [rdi]
	mov rax, qword ptr [rax]
	test rax, rax
	je .L4c067
	mov qword ptr [rbx], rax
	mov rcx, qword ptr [rdx]
.L4c067:
	mov rdi, qword ptr [rbx + 8]
	mov rsi, rcx
	call tree_rebalance_after_insert_checked
	inc qword ptr [rbx + 16]
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size tree_link_name_node, . - tree_link_name_node
.endif

// Tells whether one std::string sorts before another.
.ifndef FROM_C_compare_strings_less
	.section .text.compare_strings_less,"ax",@progbits
	.globl compare_strings_less
	.type compare_strings_less,@function
compare_strings_less:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movzx ecx, byte ptr [rdx]
	lea rax, [rdx + 1]
	mov ebx, ecx
	shr ebx
	test cl, 1
	cmovne rax, qword ptr [rdx + 16]
	cmovne rbx, qword ptr [rdx + 8]
	mov rdi, rsi
	movzx r14d, byte ptr [rsi]
	test r14b, 1
	je .L4c0b4
	mov r14, qword ptr [rdi + 8]
	mov rdi, qword ptr [rdi + 16]
	jmp .L4c0ba
.L4c0b4:
	shr r14d
	inc rdi
.L4c0ba:
	cmp rbx, r14
	mov rdx, r14
	cmovb rdx, rbx
	mov rsi, rax
	call memcmp
	xor edx, edx
	cmp r14, rbx
	setb dl
	xor ecx, ecx
	test eax, eax
	sets cl
	cmove ecx, edx
	mov eax, ecx
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	.size compare_strings_less, . - compare_strings_less
.endif

// Grows or shrinks a list of 4-byte items.
.ifndef FROM_C_vector_resize_u32
	.section .text.vector_resize_u32,"ax",@progbits
	.globl vector_resize_u32
	.type vector_resize_u32,@function
vector_resize_u32:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rdi]
	mov r8, qword ptr [rdi + 8]
	sub r8, rcx
	sar r8, 2
	mov rax, rsi
	sub rax, r8
	jbe .L4c227
	mov rsi, rax
	pop rbp
	jmp inside_4c454
.L4c227:
	jae .L4c231
	lea rax, [rcx + 4*rsi]
	mov qword ptr [rdi + 8], rax
.L4c231:
	pop rbp
	ret
	int3
	.size vector_resize_u32, . - vector_resize_u32
.endif

// Throws the vector length error for a list of 88-byte items.
.ifndef FROM_C_throw_vector_length_error_88b
	.section .text.throw_vector_length_error_88b,"ax",@progbits
	.globl throw_vector_length_error_88b
	.type throw_vector_length_error_88b,@function
throw_vector_length_error_88b:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_88b, . - throw_vector_length_error_88b
.endif

// Checks the count and allocates an array of 88-byte items.
.ifndef FROM_C_allocate_array_88b
	.section .text.allocate_array_88b,"ax",@progbits
	.globl allocate_array_88b
	.type allocate_array_88b,@function
allocate_array_88b:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 209622091746699451
	cmp rsi, rax
	jae .L4c38f
	mov rbx, rsi
	imul rdi, rsi, 88
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L4c38f:
	call throw_bad_array_new_length
	.size allocate_array_88b, . - allocate_array_88b
.endif

// Throws the vector length error for a list of integers.
.ifndef FROM_C_throw_vector_length_error_int
	.section .text.throw_vector_length_error_int,"ax",@progbits
	.globl throw_vector_length_error_int
	.type throw_vector_length_error_int,@function
throw_vector_length_error_int:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_int, . - throw_vector_length_error_int
.endif

// Checks size and appends zeroed 4-byte items to a list, growing it.
.ifndef FROM_C_vector_append_zero_u32
	.section .text.vector_append_zero_u32,"ax",@progbits
	.globl vector_append_zero_u32
	.type vector_append_zero_u32,@function
vector_append_zero_u32:
.L4c426:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	shr rax, 62
	jne .L4c44f
	mov rbx, rsi
	lea rdi, [4*rsi]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L4c44f:
	call throw_bad_array_new_length
	.globl inside_4c454
inside_4c454:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, rdx
	mov r14, rsi
	mov rbx, rdi
	mov r12, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi + 16]
	mov rcx, rax
	sub rcx, r12
	sar rcx, 2
	cmp rcx, rsi
	jae .L4c4d5
	mov rcx, qword ptr [rbx]
	sub r12, rcx
	sar r12, 2
	lea rdx, [r12 + r14]
	mov rsi, rdx
	shr rsi, 62
	jne .L4c570
	movabs rdi, 4611686018427387903
	sub rax, rcx
	mov rsi, rax
	sar rsi
	cmp rsi, rdx
	cmovbe rsi, rdx
	movabs rcx, 9223372036854775804
	cmp rax, rcx
	cmovae rsi, rdi
	test rsi, rsi
	je .L4c501
	lea rdi, [rbx + 16]
	call .L4c426
	jmp .L4c505
.L4c4d5:
	test r14, r14
	je .L4c4fb
	lea rax, [r12 + 4*r14]
	movss xmm0, dword ptr [r15]
	shl r14, 2
	xor ecx, ecx
.L4c4e9:
	movss dword ptr [r12 + rcx], xmm0
	add rcx, 4
	cmp r14, rcx
	jne .L4c4e9
	mov r12, rax
.L4c4fb:
	mov qword ptr [rbx + 8], r12
	jmp .L4c567
.L4c501:
	xor eax, eax
	xor edx, edx
.L4c505:
	lea rsi, [rax + 4*r12]
	lea rcx, [rsi + 4*r14]
	movss xmm0, dword ptr [r15]
	shl r14, 2
	xor edi, edi
.L4c518:
	movss dword ptr [rsi + rdi], xmm0
	add rdi, 4
	cmp r14, rdi
	jne .L4c518
	lea rax, [rax + 4*rdx]
	mov rdi, qword ptr [rbx]
	mov rdx, qword ptr [rbx + 8]
.L4c531:
	cmp rdx, rdi
	je .L4c54a
	movss xmm0, dword ptr [rdx - 4]
	add rdx, -4
	movss dword ptr [rsi - 4], xmm0
	add rsi, -4
	jmp .L4c531
.L4c54a:
	mov qword ptr [rbx], rsi
	mov qword ptr [rbx + 8], rcx
	mov qword ptr [rbx + 16], rax
	test rdi, rdi
	je .L4c567
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L4c567:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L4c570:
	mov rdi, rbx
	call throw_vector_length_error_int
	.size vector_append_zero_u32, . - vector_append_zero_u32
.endif

// Throws the vector length error for a list of 112-byte items.
.ifndef FROM_C_throw_vector_length_error_112b
	.section .text.throw_vector_length_error_112b,"ax",@progbits
	.globl throw_vector_length_error_112b
	.type throw_vector_length_error_112b,@function
throw_vector_length_error_112b:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_112b, . - throw_vector_length_error_112b
.endif

// Checks the count and allocates an array of 112-byte items.
.ifndef FROM_C_allocate_array_112b
	.section .text.allocate_array_112b,"ax",@progbits
	.globl allocate_array_112b
	.type allocate_array_112b,@function
allocate_array_112b:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 164703072086692426
	cmp rsi, rax
	jae .L4c6f1
	mov rbx, rsi
	imul rdi, rsi, 112
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L4c6f1:
	call throw_bad_array_new_length
	.size allocate_array_112b, . - allocate_array_112b
.endif

// Throws the vector length error for a list of 72-byte items.
.ifndef FROM_C_throw_vector_length_error_72b
	.section .text.throw_vector_length_error_72b,"ax",@progbits
	.globl throw_vector_length_error_72b
	.type throw_vector_length_error_72b,@function
throw_vector_length_error_72b:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_72b, . - throw_vector_length_error_72b
.endif

// Checks the count and allocates an array of 72-byte items.
.ifndef FROM_C_allocate_array_72b
	.section .text.allocate_array_72b,"ax",@progbits
	.globl allocate_array_72b
	.type allocate_array_72b,@function
allocate_array_72b:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 256204778801521551
	cmp rsi, rax
	jae .L4c909
	mov rbx, rsi
	lea rax, [8*rsi]
	lea rdi, [rax + 8*rax]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L4c909:
	call throw_bad_array_new_length
	.size allocate_array_72b, . - allocate_array_72b
.endif

// Throws the vector length error for a list of 28-byte items.
.ifndef FROM_C_throw_vector_length_error_28b
	.section .text.throw_vector_length_error_28b,"ax",@progbits
	.globl throw_vector_length_error_28b
	.type throw_vector_length_error_28b,@function
throw_vector_length_error_28b:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_28b, . - throw_vector_length_error_28b
.endif

// Checks the count and allocates an array of 28-byte items.
.ifndef FROM_C_allocate_array_28b
	.section .text.allocate_array_28b,"ax",@progbits
	.globl allocate_array_28b
	.type allocate_array_28b,@function
allocate_array_28b:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 658812288346769701
	cmp rsi, rax
	jae .L4c950
	mov rbx, rsi
	lea rax, [rsi + 8*rsi]
	lea rdi, [rax + 2*rax]
	add rdi, rsi
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L4c950:
	call throw_bad_array_new_length
	int3
	.size allocate_array_28b, . - allocate_array_28b
.endif

// Allocates a list's storage for a number of 4-byte items.
.ifndef FROM_C_vector_allocate_u32
	.section .text.vector_allocate_u32,"ax",@progbits
	.globl vector_allocate_u32
	.type vector_allocate_u32,@function
vector_allocate_u32:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rax, rsi
	shr rax, 62
	jne .L4c987
	lea rdi, [rbx + 16]
	call allocate_u32_array
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	lea rax, [rax + 4*rdx]
	mov qword ptr [rbx + 16], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L4c987:
	mov rdi, rbx
	call throw_vector_length_error_u32
	int3
	.size vector_allocate_u32, . - vector_allocate_u32
.endif

// Throws the vector length error for a byte list.
.ifndef FROM_C_throw_vector_length_error_byte
	.section .text.throw_vector_length_error_byte,"ax",@progbits
	.globl throw_vector_length_error_byte
	.type throw_vector_length_error_byte,@function
throw_vector_length_error_byte:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_byte, . - throw_vector_length_error_byte
.endif

// Extends a byte list with zeros, growing the buffer when needed.
.ifndef FROM_C_vector_append_zero_bytes
	.section .text.vector_append_zero_bytes,"ax",@progbits
	.globl vector_append_zero_bytes
	.type vector_append_zero_bytes,@function
vector_append_zero_bytes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12, rsi
	mov rbx, rdi
	mov r14, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi + 16]
	mov rcx, rax
	sub rcx, r14
	cmp rcx, rsi
	jae .L4ca20
	mov r15, qword ptr [rbx]
	mov r13, r14
	sub r13, r15
	mov rcx, r13
	add rcx, r12
	js .L4caca
	sub rax, r15
	lea rdx, [rax + rax]
	cmp rdx, rcx
	cmova rcx, rdx
	movabs rdx, 4611686018427387903
	cmp rax, rdx
	movabs rdx, 9223372036854775807
	cmovb rdx, rcx
	test rdx, rdx
	je .L4ca3f
	mov qword ptr [rbp - 48], rdx
	mov rdi, qword ptr [rbp - 48]
	call operator_new
	mov rdx, qword ptr [rbp - 48]
	jmp .L4ca41
.L4ca20:
	test r12, r12
	je .L4ca39
	lea r15, [r14 + r12]
	mov rdi, r14
	xor esi, esi
	mov rdx, r12
	call memset
	mov r14, r15
.L4ca39:
	mov qword ptr [rbx + 8], r14
	jmp .L4cabb
.L4ca3f:
	xor eax, eax
.L4ca41:
	mov qword ptr [rbp - 56], rax
	add r13, rax
	add rdx, rax
	mov qword ptr [rbp - 48], rdx
	lea rcx, [r12 + r13]
	mov qword ptr [rbp - 64], rcx
	mov rdi, r13
	xor esi, esi
	mov rdx, r12
	call memset
	cmp r14, r15
	je .L4ca8d
	mov rax, r15
	not rax
	mov r13, qword ptr [rbp - 56]
	add rax, r13
	add rax, r14
.L4ca79:
	mov cl, byte ptr [r14 - 1]
	dec r14
	mov byte ptr [rax], cl
	dec rax
	cmp r14, r15
	jne .L4ca79
	mov r14, qword ptr [rbx]
.L4ca8d:
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbx], r13
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [rbx + 8], rcx
	mov qword ptr [rbx + 16], rax
	test r14, r14
	je .L4cabb
	mov rdi, r14
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L4cabb:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4caca:
	mov rdi, rbx
	call throw_vector_length_error_byte
	.size vector_append_zero_bytes, . - vector_append_zero_bytes
.endif

// Throws the vector length error for a list of 64-byte items.
.ifndef FROM_C_throw_vector_length_error_64b
	.section .text.throw_vector_length_error_64b,"ax",@progbits
	.globl throw_vector_length_error_64b
	.type throw_vector_length_error_64b,@function
throw_vector_length_error_64b:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_64b, . - throw_vector_length_error_64b
.endif

// Checks the count and allocates an array of 64-byte items.
.ifndef FROM_C_allocate_array_64b
	.section .text.allocate_array_64b,"ax",@progbits
	.globl allocate_array_64b
	.type allocate_array_64b,@function
allocate_array_64b:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	shr rax, 58
	jne .L4cbd8
	mov rbx, rsi
	mov rdi, rsi
	shl rdi, 6
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L4cbd8:
	call throw_bad_array_new_length
	int3
	.size allocate_array_64b, . - allocate_array_64b
.endif

// Move-assigns one list into another, freeing the old one.
.ifndef FROM_C_move_assign_vector_in_sort
	.section .text.move_assign_vector_in_sort,"ax",@progbits
	.globl move_assign_vector_in_sort
	.type move_assign_vector_in_sort,@function
move_assign_vector_in_sort:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rdi, qword ptr [rdi]
	test rdi, rdi
	je .L4ee77
	mov qword ptr [r14 + 8], rdi
	call operator_delete
	xorps xmm0, xmm0
	movups xmmword ptr [r14], xmm0
	mov qword ptr [r14 + 16], 0
.L4ee77:
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [r14], xmm0
	mov rax, qword ptr [rbx + 16]
	mov qword ptr [r14 + 16], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], 0
	pop rbx
	pop r14
	pop rbp
	ret
	.size move_assign_vector_in_sort, . - move_assign_vector_in_sort
.endif

// Move-assigns a list, releasing the previous contents.
.ifndef FROM_C_move_assign_vector
	.section .text.move_assign_vector,"ax",@progbits
	.globl move_assign_vector
	.type move_assign_vector,@function
move_assign_vector:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rdi, qword ptr [rdi]
	test rdi, rdi
	je .L4f04f
	mov qword ptr [r14 + 8], rdi
	call operator_delete
	xorps xmm0, xmm0
	movups xmmword ptr [r14], xmm0
	mov qword ptr [r14 + 16], 0
.L4f04f:
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [r14], xmm0
	mov rax, qword ptr [rbx + 16]
	mov qword ptr [r14 + 16], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], 0
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	.size move_assign_vector, . - move_assign_vector
.endif

// Grows or shrinks a list of 28-byte items.
.ifndef FROM_C_vector_resize_28b
	.section .text.vector_resize_28b,"ax",@progbits
	.globl vector_resize_28b
	.type vector_resize_28b,@function
vector_resize_28b:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rdi]
	mov rax, qword ptr [rdi + 8]
	sub rax, rcx
	sar rax, 2
	movabs rdx, 7905747460161236407
	imul rdx, rax
	mov rax, rsi
	sub rax, rdx
	jbe .L4f22d
	mov rsi, rax
	pop rbp
	.byte 0xe9,0x17,0x00,0x00,0x00
.L4f22d:
	jae .L4f241
	lea rax, [rsi + 8*rsi]
	lea rax, [rax + 2*rax]
	add rax, rsi
	add rcx, rax
	mov qword ptr [rdi + 8], rcx
.L4f241:
	pop rbp
	ret
	int3
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, rsi
	mov rbx, rdi
	mov r14, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi + 16]
	mov rdx, rax
	sub rdx, r14
	sar rdx, 2
	movabs rcx, 7905747460161236407
	imul rdx, rcx
	cmp rdx, rsi
	jae .L4f2d9
	movabs rsi, 658812288346769700
	mov rdi, qword ptr [rbx]
	sub r14, rdi
	sar r14, 2
	imul r14, rcx
	lea rdx, [r14 + r15]
	cmp rdx, rsi
	ja .L4f3e9
	sub rax, rdi
	sar rax, 2
	imul rax, rcx
	lea rcx, [rax + rax]
	cmp rcx, rdx
	cmova rdx, rcx
	movabs rcx, 329406144173384850
	cmp rax, rcx
	cmovb rsi, rdx
	test rsi, rsi
	je .L4f32e
	lea rdi, [rbx + 16]
	call allocate_array_28b_checked
	mov r12, rax
	jmp .L4f333
.L4f2d9:
	test r15, r15
	je .L4f325
	lea rax, [r15 + 8*r15]
	lea rax, [rax + 2*rax]
	add rax, r15
	add rax, -28
	shr rax, 2
	movabs rcx, 5270498306774157605
	mul rcx
	shr rdx
	lea rax, [rdx + 8*rdx]
	lea rax, [rax + 2*rax]
	lea r15, [rax + rdx]
	add rdx, rax
	add rdx, 28
	mov rdi, r14
	xor esi, esi
	call memset
	add r14, r15
	add r14, 28
.L4f325:
	mov qword ptr [rbx + 8], r14
	jmp .L4f3e0
.L4f32e:
	xor r12d, r12d
	xor edx, edx
.L4f333:
	lea rax, [r14 + 8*r14]
	lea rax, [rax + 2*rax]
	add r14, r12
	add r14, rax
	lea rax, [rdx + 8*rdx]
	lea rax, [rax + 2*rax]
	add r12, rdx
	add r12, rax
	lea rax, [r15 + 8*r15]
	lea rax, [rax + 2*rax]
	add rax, r15
	add rax, -28
	shr rax, 2
	movabs rcx, 5270498306774157605
	mul rcx
	shr rdx
	lea rax, [rdx + 8*rdx]
	lea rax, [rax + 2*rax]
	lea r15, [rdx + rax]
	add r15, 28
	mov rdi, r14
	xor esi, esi
	mov rdx, r15
	call memset
	add r15, r14
	mov rax, qword ptr [rbx]
	mov rdi, qword ptr [rbx + 8]
	cmp rdi, rax
	je .L4f3c3
.L4f39e:
	movups xmm0, xmmword ptr [rdi - 28]
	movups xmm1, xmmword ptr [rdi - 16]
	lea rcx, [rdi - 28]
	movups xmmword ptr [r14 - 16], xmm1
	movups xmmword ptr [r14 - 28], xmm0
	add r14, -28
	mov rdi, rcx
	cmp rcx, rax
	jne .L4f39e
	mov rdi, qword ptr [rbx]
.L4f3c3:
	mov qword ptr [rbx], r14
	mov qword ptr [rbx + 8], r15
	mov qword ptr [rbx + 16], r12
	test rdi, rdi
	je .L4f3e0
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L4f3e0:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L4f3e9:
	mov rdi, rbx
	call throw_vector_length_error_28b_points
	int3
	.size vector_resize_28b, . - vector_resize_28b
.endif

// Throws the vector length error when resizing a 28-byte list.
.ifndef FROM_C_throw_vector_length_error_28b_points
	.section .text.throw_vector_length_error_28b_points,"ax",@progbits
	.globl throw_vector_length_error_28b_points
	.type throw_vector_length_error_28b_points,@function
throw_vector_length_error_28b_points:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_28b_points, . - throw_vector_length_error_28b_points
.endif

// Checks the count and allocates 28-byte items for a list.
.ifndef FROM_C_allocate_array_28b_checked
	.section .text.allocate_array_28b_checked,"ax",@progbits
	.globl allocate_array_28b_checked
	.type allocate_array_28b_checked,@function
allocate_array_28b_checked:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 658812288346769701
	cmp rsi, rax
	jae .L4f434
	mov rbx, rsi
	lea rax, [rsi + 8*rsi]
	lea rdi, [rax + 2*rax]
	add rdi, rsi
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L4f434:
	call throw_bad_array_new_length
	.size allocate_array_28b_checked, . - allocate_array_28b_checked
.endif

// Allocates the largest temporary buffer it can for stable sorting.
.ifndef FROM_C_get_temporary_sort_buffer
	.section .text.get_temporary_sort_buffer,"ax",@progbits
	.globl get_temporary_sort_buffer
	.type get_temporary_sort_buffer,@function
get_temporary_sort_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	test rsi, rsi
	jle .L4f490
	movabs r15, 329406144173384850
	cmp rsi, r15
	cmovl r15, rsi
	lea r14, [rip + runtime_data_186c48]
.L4f469:
	lea rax, [r15 + 8*r15]
	lea rdi, [rax + 2*rax]
	add rdi, r15
	mov rsi, r14
	call inside_3ea8d
	test rax, rax
	jne .L4f499
	mov rax, r15
	shr rax
	cmp r15, 1
	mov r15, rax
	ja .L4f469
.L4f490:
	mov qword ptr [rbx], 0
	jmp .L4f4a0
.L4f499:
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], r15
.L4f4a0:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_temporary_sort_buffer, . - get_temporary_sort_buffer
.endif

// Rotates a range of 28-byte records and returns the new bounds.
.ifndef FROM_C_rotate_record_range
	.section .text.rotate_record_range,"ax",@progbits
	.globl rotate_record_range
	.type rotate_record_range,@function
rotate_record_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rcx
	mov rbx, rdi
	cmp rsi, rdx
	je .L4fd66
	mov r15, rsi
	cmp rdx, r14
	je .L4fd6e
	lea rax, [r15 + 28]
	cmp rax, rdx
	je .L4fd7a
	lea rax, [rdx + 28]
	cmp rax, r14
	je .L4fdb8
	mov rdi, r15
	mov rsi, rdx
	mov rdx, r14
	call rotate_records_general
	mov r12, rax
	jmp .L4fdfb
.L4fd66:
	mov qword ptr [rbx], r14
	jmp .L4fdfe
.L4fd6e:
	mov qword ptr [rbx], r15
	mov qword ptr [rbx + 8], rdx
	jmp .L4fe02
.L4fd7a:
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 12]
	movups xmmword ptr [rbp - 68], xmm1
	movaps xmmword ptr [rbp - 80], xmm0
	mov r13, r14
	sub r13, rdx
	mov rdi, r15
	mov rsi, rdx
	mov rdx, r13
	call memmove
	lea r12, [r15 + r13]
	movaps xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [r15 + r13], xmm0
	movups xmm0, xmmword ptr [rbp - 68]
	movups xmmword ptr [r15 + r13 + 12], xmm0
	jmp .L4fdfb
.L4fdb8:
	lea rdx, [r14 - 28]
	mov rax, rdx
	sub rax, r15
	mov r12, r14
	sub r12, rax
	movups xmm0, xmmword ptr [r14 - 28]
	movups xmm1, xmmword ptr [r14 - 16]
	movups xmmword ptr [rbp - 68], xmm1
	movaps xmmword ptr [rbp - 80], xmm0
	sub rdx, r15
	je .L4fdea
	mov rdi, r12
	mov rsi, r15
	call memmove
.L4fdea:
	movups xmm0, xmmword ptr [rbp - 68]
	movups xmmword ptr [r15 + 12], xmm0
	movaps xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [r15], xmm0
.L4fdfb:
	mov qword ptr [rbx], r12
.L4fdfe:
	mov qword ptr [rbx + 8], r14
.L4fe02:
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size rotate_record_range, . - rotate_record_range
.endif

// Rotates 28-byte records by cycles or block swaps.
.ifndef FROM_C_rotate_records_general
	.section .text.rotate_records_general,"ax",@progbits
	.globl rotate_records_general
	.type rotate_records_general,@function
rotate_records_general:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov rcx, rdx
	mov rax, rsi
	sub rsi, rdi
	mov r8, rsi
	sar r8, 2
	movabs r9, 7905747460161236407
	imul r8, r9
	mov r10, rdx
	sub r10, rax
	mov rdx, r10
	sar rdx, 2
	imul rdx, r9
	cmp r8, rdx
	jne .L4febd
	cmp rdi, rax
	je .L4ff6b
	cmp rax, rcx
	je .L4ff6b
	add rdi, 28
	lea rdx, [rax + 28]
.L4fe6f:
	movups xmm0, xmmword ptr [rdi - 28]
	movups xmm1, xmmword ptr [rdi - 16]
	movups xmmword ptr [rbp - 68], xmm1
	movaps xmmword ptr [rbp - 80], xmm0
	movups xmm0, xmmword ptr [rdx - 28]
	movups xmm1, xmmword ptr [rdx - 16]
	movups xmmword ptr [rdi - 16], xmm1
	movups xmmword ptr [rdi - 28], xmm0
	movups xmm0, xmmword ptr [rbp - 68]
	movups xmmword ptr [rdx - 16], xmm0
	movaps xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [rdx - 28], xmm0
	cmp rdi, rax
	je .L4ff6b
	add rdi, 28
	lea rsi, [rdx + 28]
	cmp rdx, rcx
	mov rdx, rsi
	jne .L4fe6f
	jmp .L4ff6b
.L4febd:
	mov r11, r8
.L4fec0:
	mov rax, r11
	mov r11, rdx
	cqo
	idiv r11
	test rdx, rdx
	jne .L4fec0
	lea rax, [r11 + 8*r11]
	lea rax, [rax + 2*rax]
	add r11, rdi
	add r11, rax
	lea rax, [r8 + 8*r8]
	lea rax, [rax + 2*rax]
	add rax, r8
.L4fee9:
	movups xmm0, xmmword ptr [r11 - 28]
	movups xmm1, xmmword ptr [r11 - 16]
	lea r14, [r11 + rsi]
	add r14, -28
	add r11, -28
	movups xmmword ptr [rbp - 68], xmm1
	movaps xmmword ptr [rbp - 80], xmm0
	mov rbx, r11
.L4ff0a:
	mov rdx, r14
	mov r15, rcx
	sub r15, r14
	sar r15, 2
	imul r15, r9
	mov r14, r8
	sub r14, r15
	lea r12, [rdx + rax]
	lea r13, [r14 + 8*r14]
	lea r13, [r13 + 2*r13]
	add r14, r13
	add r14, rdi
	cmp r8, r15
	movups xmm0, xmmword ptr [rdx]
	movups xmm1, xmmword ptr [rdx + 12]
	movups xmmword ptr [rbx + 12], xmm1
	movups xmmword ptr [rbx], xmm0
	cmovl r14, r12
	mov rbx, rdx
	cmp r14, r11
	jne .L4ff0a
	movups xmm0, xmmword ptr [rbp - 68]
	movups xmmword ptr [rdx + 12], xmm0
	movaps xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [rdx], xmm0
	cmp r11, rdi
	jne .L4fee9
	add rdi, r10
	mov rax, rdi
.L4ff6b:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size rotate_records_general, . - rotate_records_general
.endif

// Throws the vector length error for a list of 56-byte items.
.ifndef FROM_C_throw_vector_length_error_56b
	.section .text.throw_vector_length_error_56b,"ax",@progbits
	.globl throw_vector_length_error_56b
	.type throw_vector_length_error_56b,@function
throw_vector_length_error_56b:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_56b, . - throw_vector_length_error_56b
.endif

// Checks the count and allocates an array of 56-byte items.
.ifndef FROM_C_allocate_array_56b
	.section .text.allocate_array_56b,"ax",@progbits
	.globl allocate_array_56b
	.type allocate_array_56b,@function
allocate_array_56b:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 329406144173384851
	cmp rsi, rax
	jae .L5007f
	mov rbx, rsi
	imul rdi, rsi, 56
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L5007f:
	call throw_bad_array_new_length
	.size allocate_array_56b, . - allocate_array_56b
.endif

// Fills a list with a number of copies of one value.
.ifndef FROM_C_vector_assign_u32_value
	.section .text.vector_assign_u32_value,"ax",@progbits
	.globl vector_assign_u32_value
	.type vector_assign_u32_value,@function
vector_assign_u32_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, rdx
	mov r14, rsi
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	mov rax, qword ptr [rbx + 16]
	mov rcx, rax
	sub rcx, rdi
	sar rcx, 2
	cmp rcx, rsi
	jae .L50193
	test rdi, rdi
	je .L50137
	mov qword ptr [rbx + 8], rdi
	call operator_delete
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], 0
	xor eax, eax
.L50137:
	mov rcx, r14
	shr rcx, 62
	jne .L50203
	movabs rcx, 4611686018427387903
	mov rsi, rax
	sar rsi
	cmp rsi, r14
	cmovbe rsi, r14
	movabs rdx, 9223372036854775804
	cmp rax, rdx
	cmovae rsi, rcx
	mov rdi, rbx
	call vector_allocate_u32
	mov rcx, qword ptr [rbx + 8]
	lea rax, [rcx + 4*r14]
	mov edx, dword ptr [r15]
	shl r14, 2
	xor esi, esi
.L50185:
	mov dword ptr [rcx + rsi], edx
	add rsi, 4
	cmp r14, rsi
	jne .L50185
	jmp .L501f4
.L50193:
	mov rax, qword ptr [rbx + 8]
	mov rcx, rax
	sub rcx, rdi
	sar rcx, 2
	cmp rcx, r14
	mov rdx, r14
	cmovb rdx, rcx
	test rdx, rdx
	je .L501c2
	mov esi, dword ptr [r15]
	xor r8d, r8d
.L501b6:
	mov dword ptr [rdi + 4*r8], esi
	inc r8
	cmp rdx, r8
	jne .L501b6
.L501c2:
	mov rdx, r14
	sub rdx, rcx
	jbe .L501f0
	lea rdx, [rax + 4*rdx]
	mov esi, dword ptr [r15]
	shl r14, 2
	shl rcx, 2
	sub r14, rcx
	xor ecx, ecx
.L501de:
	mov dword ptr [rax + rcx], esi
	add rcx, 4
	cmp r14, rcx
	jne .L501de
	mov qword ptr [rbx + 8], rdx
	jmp .L501f8
.L501f0:
	lea rax, [rdi + 4*r14]
.L501f4:
	mov qword ptr [rbx + 8], rax
.L501f8:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L50203:
	mov rdi, rbx
	call throw_vector_length_error_u32
	.size vector_assign_u32_value, . - vector_assign_u32_value
.endif

// Throws the vector length error for a list of 20-byte items.
.ifndef FROM_C_throw_vector_length_error_20b
	.section .text.throw_vector_length_error_20b,"ax",@progbits
	.globl throw_vector_length_error_20b
	.type throw_vector_length_error_20b,@function
throw_vector_length_error_20b:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_20b, . - throw_vector_length_error_20b
.endif

// Checks the count and allocates an array of 20-byte items.
.ifndef FROM_C_allocate_array_20b
	.section .text.allocate_array_20b,"ax",@progbits
	.globl allocate_array_20b
	.type allocate_array_20b,@function
allocate_array_20b:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 922337203685477581
	cmp rsi, rax
	jae .L513cb
	mov rbx, rsi
	lea rax, [4*rsi]
	lea rdi, [rax + 4*rax]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L513cb:
	call throw_bad_array_new_length
	.size allocate_array_20b, . - allocate_array_20b
.endif

// Fills a list with a number of copies of one integer.
.ifndef FROM_C_vector_assign_int_value
	.section .text.vector_assign_int_value,"ax",@progbits
	.globl vector_assign_int_value
	.type vector_assign_int_value,@function
vector_assign_int_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, rdx
	mov r14, rsi
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	mov rax, qword ptr [rbx + 16]
	mov rcx, rax
	sub rcx, rdi
	sar rcx, 2
	cmp rcx, rsi
	jae .L51477
	test rdi, rdi
	je .L51417
	mov qword ptr [rbx + 8], rdi
	call operator_delete
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], 0
	xor eax, eax
.L51417:
	mov rcx, r14
	shr rcx, 62
	jne .L514ed
	movabs rcx, 4611686018427387903
	mov rsi, rax
	sar rsi
	cmp rsi, r14
	cmovbe rsi, r14
	movabs rdx, 9223372036854775804
	cmp rax, rdx
	cmovae rsi, rcx
	mov rdi, rbx
	call vector_allocate_int
	mov rcx, qword ptr [rbx + 8]
	lea rax, [rcx + 4*r14]
	movss xmm0, dword ptr [r15]
	shl r14, 2
	xor edx, edx
.L51467:
	movss dword ptr [rcx + rdx], xmm0
	add rdx, 4
	cmp r14, rdx
	jne .L51467
	jmp .L514de
.L51477:
	mov rax, qword ptr [rbx + 8]
	mov rcx, rax
	sub rcx, rdi
	sar rcx, 2
	cmp rcx, r14
	mov rdx, r14
	cmovb rdx, rcx
	test rdx, rdx
	je .L514a8
	movss xmm0, dword ptr [r15]
	xor esi, esi
.L5149b:
	movss dword ptr [rdi + 4*rsi], xmm0
	inc rsi
	cmp rdx, rsi
	jne .L5149b
.L514a8:
	mov rdx, r14
	sub rdx, rcx
	jbe .L514da
	lea rdx, [rax + 4*rdx]
	movss xmm0, dword ptr [r15]
	shl r14, 2
	shl rcx, 2
	sub r14, rcx
	xor ecx, ecx
.L514c6:
	movss dword ptr [rax + rcx], xmm0
	add rcx, 4
	cmp r14, rcx
	jne .L514c6
	mov qword ptr [rbx + 8], rdx
	jmp .L514e2
.L514da:
	lea rax, [rdi + 4*r14]
.L514de:
	mov qword ptr [rbx + 8], rax
.L514e2:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L514ed:
	mov rdi, rbx
	call throw_vector_length_error_int
	int3
	.size vector_assign_int_value, . - vector_assign_int_value
.endif

// Allocates a list's storage for a number of integers.
.ifndef FROM_C_vector_allocate_int
	.section .text.vector_allocate_int,"ax",@progbits
	.globl vector_allocate_int
	.type vector_allocate_int,@function
vector_allocate_int:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rax, rsi
	shr rax, 62
	jne .L51527
	lea rdi, [rbx + 16]
	call vector_append_zero_u32
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	lea rax, [rax + 4*rdx]
	mov qword ptr [rbx + 16], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L51527:
	mov rdi, rbx
	call throw_vector_length_error_int
	int3
	.size vector_allocate_int, . - vector_allocate_int
.endif

// Throws the vector length error for a list of edge crossings.
.ifndef FROM_C_throw_vector_length_error_edges
	.section .text.throw_vector_length_error_edges,"ax",@progbits
	.globl throw_vector_length_error_edges
	.type throw_vector_length_error_edges,@function
throw_vector_length_error_edges:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_edges, . - throw_vector_length_error_edges
.endif

// Checks the count and allocates 8-byte crossing items.
.ifndef FROM_C_allocate_edge_array
	.section .text.allocate_edge_array,"ax",@progbits
	.globl allocate_edge_array
	.type allocate_edge_array,@function
allocate_edge_array:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	shr rax, 61
	jne .L51569
	mov rbx, rsi
	lea rdi, [8*rsi]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L51569:
	call throw_bad_array_new_length
	.size allocate_edge_array, . - allocate_edge_array
.endif

// Empty function.
.ifndef FROM_C_nullsub_3
	.section .text.nullsub_3,"ax",@progbits
	.globl nullsub_3
	.type nullsub_3,@function
nullsub_3:
	ret
	int3
	.size nullsub_3, . - nullsub_3
.endif

// Throws the vector length error for a list of points.
.ifndef FROM_C_throw_vector_length_error_points
	.section .text.throw_vector_length_error_points,"ax",@progbits
	.globl throw_vector_length_error_points
	.type throw_vector_length_error_points,@function
throw_vector_length_error_points:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_points, . - throw_vector_length_error_points
.endif

// Checks the count and allocates 8-byte point items.
.ifndef FROM_C_allocate_point_array
	.section .text.allocate_point_array,"ax",@progbits
	.globl allocate_point_array
	.type allocate_point_array,@function
allocate_point_array:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	shr rax, 61
	jne .L5247b
	mov rbx, rsi
	lea rdi, [8*rsi]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L5247b:
	call throw_bad_array_new_length
	.size allocate_point_array, . - allocate_point_array
.endif

// Throws the vector length error while laying out glyphs.
.ifndef FROM_C_throw_vector_length_error_glyphs
	.section .text.throw_vector_length_error_glyphs,"ax",@progbits
	.globl throw_vector_length_error_glyphs
	.type throw_vector_length_error_glyphs,@function
throw_vector_length_error_glyphs:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_glyphs, . - throw_vector_length_error_glyphs
.endif

// Checks the count and allocates 8-byte items.
.ifndef FROM_C_allocate_glyph_run_array
	.section .text.allocate_glyph_run_array,"ax",@progbits
	.globl allocate_glyph_run_array
	.type allocate_glyph_run_array,@function
allocate_glyph_run_array:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	shr rax, 61
	jne .L524b9
	mov rbx, rsi
	lea rdi, [8*rsi]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L524b9:
	call throw_bad_array_new_length
	.size allocate_glyph_run_array, . - allocate_glyph_run_array
.endif

// Allocates the largest temporary buffer it can for stable sorting of indexes.
.ifndef FROM_C_get_temporary_index_buffer
	.section .text.get_temporary_index_buffer,"ax",@progbits
	.globl get_temporary_index_buffer
	.type get_temporary_index_buffer,@function
get_temporary_index_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	test rsi, rsi
	jle .L52512
	movabs r15, 2305843009213693951
	cmp rsi, r15
	cmovl r15, rsi
	lea r14, [rip + runtime_data_186c48]
.L524ee:
	lea rdi, [4*r15]
	mov rsi, r14
	call inside_3ea8d
	test rax, rax
	jne .L5251b
	mov rax, r15
	shr rax
	cmp r15, 1
	mov r15, rax
	ja .L524ee
.L52512:
	mov qword ptr [rbx], 0
	jmp .L52522
.L5251b:
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], r15
.L52522:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_temporary_index_buffer, . - get_temporary_index_buffer
.endif

// Rotates a range of 32-bit indexes and returns the new bounds.
.ifndef FROM_C_rotate_index_range
	.section .text.rotate_index_range,"ax",@progbits
	.globl rotate_index_range
	.type rotate_index_range,@function
rotate_index_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rcx
	mov rbx, rdi
	cmp rsi, rdx
	je .L52d18
	mov r15, rsi
	cmp rdx, r14
	je .L52d1d
	lea rax, [r15 + 4]
	cmp rax, rdx
	je .L52d26
	lea rax, [rdx + 4]
	cmp rax, r14
	je .L52d4d
	mov rdi, r15
	mov rsi, rdx
	mov rdx, r14
	call rotate_indexes_general
	mov r12, rax
	jmp .L52d74
.L52d18:
	mov qword ptr [rbx], r14
	jmp .L52d77
.L52d1d:
	mov qword ptr [rbx], r15
	mov qword ptr [rbx + 8], rdx
	jmp .L52d7b
.L52d26:
	mov eax, dword ptr [r15]
	mov dword ptr [rbp - 44], eax
	mov r13, r14
	sub r13, rdx
	mov rdi, r15
	mov rsi, rdx
	mov rdx, r13
	call memmove
	lea r12, [r15 + r13]
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [r15 + r13], eax
	jmp .L52d74
.L52d4d:
	lea rdx, [r14 - 4]
	mov rax, rdx
	sub rax, r15
	mov r12, r14
	sub r12, rax
	mov r13d, dword ptr [r14 - 4]
	sub rdx, r15
	je .L52d71
	mov rdi, r12
	mov rsi, r15
	call memmove
.L52d71:
	mov dword ptr [r15], r13d
.L52d74:
	mov qword ptr [rbx], r12
.L52d77:
	mov qword ptr [rbx + 8], r14
.L52d7b:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size rotate_index_range, . - rotate_index_range
.endif

// Rotates 32-bit indexes by cycles.
.ifndef FROM_C_rotate_indexes_general
	.section .text.rotate_indexes_general,"ax",@progbits
	.globl rotate_indexes_general
	.type rotate_indexes_general,@function
rotate_indexes_general:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rcx, rdx
	mov rax, rsi
	sub rsi, rdi
	mov r9, rsi
	sar r9, 2
	mov r8, rdx
	sub r8, rax
	mov rdx, r8
	sar rdx, 2
	cmp r9, rdx
	jne .L52df5
	cmp rdi, rax
	je .L52e59
	cmp rax, rcx
	je .L52e59
	add rdi, 4
	lea rdx, [rax + 4]
.L52dd0:
	mov esi, dword ptr [rdi - 4]
	mov r8d, dword ptr [rdx - 4]
	mov dword ptr [rdi - 4], r8d
	mov dword ptr [rdx - 4], esi
	cmp rdi, rax
	je .L52e59
	add rdi, 4
	lea rsi, [rdx + 4]
	cmp rdx, rcx
	mov rdx, rsi
	jne .L52dd0
	jmp .L52e59
.L52df5:
	mov r10, r9
.L52df8:
	mov rax, r10
	mov r10, rdx
	cqo
	idiv r10
	test rdx, rdx
	jne .L52df8
	lea rax, [rdi + 4*r10]
.L52e0c:
	mov edx, dword ptr [rax - 4]
	lea r11, [rax + rsi]
	add r11, -4
	add rax, -4
	mov rbx, rax
.L52e1e:
	mov r10, r11
	mov r11d, dword ptr [r11]
	mov dword ptr [rbx], r11d
	mov r11, rcx
	sub r11, r10
	sar r11, 2
	mov rbx, r9
	sub rbx, r11
	lea r14, [r10 + 4*r9]
	lea r11, [rdi + 4*rbx]
	cmovl r11, r14
	mov rbx, r10
	cmp r11, rax
	jne .L52e1e
	mov dword ptr [r10], edx
	cmp rax, rdi
	jne .L52e0c
	add rdi, r8
	mov rax, rdi
.L52e59:
	pop rbx
	pop r14
	pop rbp
	ret
	.size rotate_indexes_general, . - rotate_indexes_general
.endif

// Grows the capacity of a byte vector.
.ifndef FROM_C_reserve_byte_vector
	.section .text.reserve_byte_vector,"ax",@progbits
	.globl reserve_byte_vector
	.type reserve_byte_vector,@function
reserve_byte_vector:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, qword ptr [rdi]
	mov rax, qword ptr [rdi + 16]
	sub rax, rbx
	cmp rax, rsi
	jae .L6057e
	mov r15, rsi
	mov r14, rdi
	test rsi, rsi
	js .L60587
	mov r12, qword ptr [r14 + 8]
	mov rdi, r15
	call operator_new
	add r15, rax
	mov rcx, r12
	sub rcx, rbx
	lea rcx, [rax + rcx]
	mov rdx, rcx
	je .L6055e
	mov rsi, rbx
	not rsi
	mov rdx, rax
	add rdx, r12
	add rdx, rsi
.L60548:
	mov sil, byte ptr [r12 - 1]
	dec r12
	mov byte ptr [rdx], sil
	dec rdx
	cmp r12, rbx
	jne .L60548
	mov rdx, rax
.L6055e:
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rcx
	mov qword ptr [r14 + 16], r15
	test rbx, rbx
	je .L6057e
	mov rdi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L6057e:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L60587:
	mov rdi, r14
	call throw_vector_length_error_byte
	int3
	.size reserve_byte_vector, . - reserve_byte_vector
.endif

// Raises the vector length error.
.ifndef FROM_C_throw_vector_length_error
	.section .text.throw_vector_length_error,"ax",@progbits
	.globl throw_vector_length_error
	.type throw_vector_length_error,@function
throw_vector_length_error:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error, . - throw_vector_length_error
.endif

// Allocates room for vector elements of 16 bytes.
.ifndef FROM_C_allocate_vector_of_16
	.section .text.allocate_vector_of_16,"ax",@progbits
	.globl allocate_vector_of_16
	.type allocate_vector_of_16,@function
allocate_vector_of_16:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	shr rax, 60
	jne .L60d1a
	mov rbx, rsi
	mov rdi, rsi
	shl rdi, 4
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L60d1a:
	call throw_bad_array_new_length
	int3
	.size allocate_vector_of_16, . - allocate_vector_of_16
.endif

// Unsure: passes the text vector on to the heap push routine.
.ifndef FROM_C_push_heap_with_vector_name
	.section .text.push_heap_with_vector_name,"ax",@progbits
	.globl push_heap_with_vector_name
	.type push_heap_with_vector_name,@function
push_heap_with_vector_name:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size push_heap_with_vector_name, . - push_heap_with_vector_name
.endif

// Sifts a new 16-byte element up a heap.
.ifndef FROM_C_push_heap_of_nodes
	.section .text.push_heap_of_nodes,"ax",@progbits
	.globl push_heap_of_nodes
	.type push_heap_of_nodes,@function
push_heap_of_nodes:
	cmp rdx, 2
	jl .L60dd6
	add rdx, -2
	mov r8, rdx
	shr r8
	mov rcx, r8
	shl rcx, 4
	mov rax, qword ptr [rsi - 16]
	mov r10, qword ptr [rdi + rcx]
	cmp rax, r10
	jae .L60dc6
	mov r9d, dword ptr [rsi - 8]
	mov r11d, dword ptr [rdi + rcx + 8]
.L60d61:
	push rbp
	mov rbp, rsp
	add rcx, rdi
	mov qword ptr [rsi - 16], r10
	mov dword ptr [rsi - 8], r11d
	cmp rdx, 2
	jae .L60d7b
.L60d76:
	mov rdx, rcx
	jmp .L60dbd
.L60d7b:
	mov rsi, r8
	dec rsi
	mov r8, rsi
	shr r8
	mov rdx, r8
	shl rdx, 4
	mov r10, qword ptr [rdi + rdx]
	cmp rax, r10
	jae .L60d9e
	mov r11d, dword ptr [rdi + rdx + 8]
	jmp .L60daa
.L60d9e:
	ja .L60d76
	mov r11d, dword ptr [rdi + rdx + 8]
	cmp r9d, r11d
	jge .L60d76
.L60daa:
	add rdx, rdi
	mov qword ptr [rcx], r10
	mov dword ptr [rcx + 8], r11d
	mov rcx, rdx
	cmp rsi, 1
	ja .L60d7b
.L60dbd:
	mov qword ptr [rdx], rax
	mov dword ptr [rdx + 8], r9d
	pop rbp
	ret
.L60dc6:
	ja .L60dd6
	mov r9d, dword ptr [rsi - 8]
	mov r11d, dword ptr [rdi + rcx + 8]
	cmp r9d, r11d
	jl .L60d61
.L60dd6:
	ret
	int3
	.size push_heap_of_nodes, . - push_heap_of_nodes
.endif

// Raises the vector length error for 8-byte elements.
.ifndef FROM_C_throw_vector_length_error_8
	.section .text.throw_vector_length_error_8,"ax",@progbits
	.globl throw_vector_length_error_8
	.type throw_vector_length_error_8,@function
throw_vector_length_error_8:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_8, . - throw_vector_length_error_8
.endif

// Allocates room for 8-byte vector elements.
.ifndef FROM_C_allocate_vector_of_8
	.section .text.allocate_vector_of_8,"ax",@progbits
	.globl allocate_vector_of_8
	.type allocate_vector_of_8,@function
allocate_vector_of_8:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	shr rax, 61
	jne .L60e11
	mov rbx, rsi
	lea rdi, [8*rsi]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L60e11:
	call throw_bad_array_new_length
	.size allocate_vector_of_8, . - allocate_vector_of_8
.endif

// Sorts an array of integer pairs.
.ifndef FROM_C_sort_pairs_introsort
	.section .text.sort_pairs_introsort,"ax",@progbits
	.globl sort_pairs_introsort
	.type sort_pairs_introsort,@function
sort_pairs_introsort:
.L60e16:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov dword ptr [rbp - 44], r8d
	mov r15, rcx
	mov rbx, rdx
	mov r12, rsi
	mov r14, rdi
.L60e37:
	mov eax, 1
	sub rax, r15
	lea rcx, [r12 - 8]
	mov qword ptr [rbp - 56], rcx
	lea rcx, [r12 - 16]
	mov qword ptr [rbp - 80], rcx
	lea rcx, [r12 - 24]
	mov qword ptr [rbp - 72], rcx
	mov r15, rax
	mov qword ptr [rbp - 88], r12
.L60e61:
	mov rax, r12
	sub rax, r14
	sar rax, 3
	cmp rax, 5
	jbe .L60fec
	cmp rax, 23
	jle .L61079
	cmp r15, 1
	je .L6108f
	mov qword ptr [rbp - 64], r15
	mov r15, rax
	shr r15
	lea r13, [r14 + 8*r15]
	cmp rax, 129
	jb .L60f0c
	mov rdi, r14
	mov rsi, r13
	mov rdx, qword ptr [rbp - 56]
	mov rcx, rbx
	call sort_three_pairs
	lea rdi, [r14 + 8]
	lea r12, [r14 + 8*r15]
	add r12, -8
	mov rsi, r12
	mov rdx, qword ptr [rbp - 80]
	mov rcx, rbx
	call sort_three_pairs
	lea rdi, [r14 + 16]
	lea r15, [r14 + 8*r15]
	add r15, 8
	mov rsi, r15
	mov rdx, qword ptr [rbp - 72]
	mov rcx, rbx
	call sort_three_pairs
	mov rdi, r12
	mov r12, qword ptr [rbp - 88]
	mov rsi, r13
	mov rdx, r15
	mov rcx, rbx
	call sort_three_pairs
	mov rax, qword ptr [r14]
	mov rcx, qword ptr [r15 - 8]
	mov qword ptr [r14], rcx
	mov qword ptr [r15 - 8], rax
	jmp .L60f1e
.L60f0c:
	mov rdi, r13
	mov rsi, r14
	mov rdx, qword ptr [rbp - 56]
	mov rcx, rbx
	call sort_three_pairs
.L60f1e:
	test byte ptr [rbp - 44], 1
	mov r15, qword ptr [rbp - 64]
	jne .L60f58
	mov eax, dword ptr [r14 - 8]
	mov ecx, dword ptr [r14]
	cmp eax, ecx
	jb .L60f58
	ja .L60f3f
	mov eax, dword ptr [r14 - 4]
	cmp eax, dword ptr [r14 + 4]
	jl .L60f58
.L60f3f:
	mov rdi, r14
	mov rsi, r12
	mov rdx, rbx
	call partition_pairs_equal_left
	mov r14, rax
	inc r15
	jmp .L60e61
.L60f58:
	lea rdi, [rbp - 104]
	mov rsi, r14
	mov rdx, r12
	mov rcx, rbx
	call partition_pairs_equal_right
	mov r13, qword ptr [rbp - 104]
	neg r15
	cmp byte ptr [rbp - 96], 0
	je .L60fb9
	mov rdi, r14
	mov rsi, r13
	mov rdx, rbx
	call try_insertion_sort_pairs
	mov byte ptr [rbp - 64], al
	lea rdi, [r13 + 8]
	mov qword ptr [rbp - 56], rdi
	mov rsi, r12
	mov rdx, rbx
	call try_insertion_sort_pairs
	test al, al
	je .L60faa
	cmp byte ptr [rbp - 64], 0
	je .L60fe4
	jmp .L610c8
.L60faa:
	cmp byte ptr [rbp - 64], 0
	je .L60fb9
	mov r13, r12
	mov r14, qword ptr [rbp - 56]
	jmp .L60fe4
.L60fb9:
	mov eax, dword ptr [rbp - 44]
	and al, 1
	movzx r8d, al
	mov rdi, r14
	mov rsi, r13
	mov rdx, rbx
	mov rcx, r15
	call .L60e16
	mov r14, r13
	add r14, 8
	mov dword ptr [rbp - 44], 0
	mov r13, r12
.L60fe4:
	mov r12, r13
	jmp .L60e37
.L60fec:
	lea rcx, [rip + jpt_60FFA]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov eax, dword ptr [r12 - 8]
	mov ecx, dword ptr [r14]
	cmp eax, ecx
	jae .L610a7
.L6100c:
	mov dword ptr [r14], eax
	mov dword ptr [r12 - 8], ecx
	mov eax, dword ptr [r14 + 4]
	mov ecx, dword ptr [r12 - 4]
	mov dword ptr [r14 + 4], ecx
	mov dword ptr [r12 - 4], eax
	jmp .L610c8
	lea rsi, [r14 + 8]
	mov rdi, r14
	mov rdx, qword ptr [rbp - 56]
	mov rcx, rbx
	call sort_three_pairs
	jmp .L610c8
	lea rsi, [r14 + 8]
	lea rdx, [r14 + 16]
	lea rcx, [r14 + 24]
	mov rdi, r14
	mov r8, qword ptr [rbp - 56]
	mov r9, rbx
	call sort_five_pairs
	jmp .L610c8
	lea rsi, [r14 + 8]
	lea rdx, [r14 + 16]
	mov rdi, r14
	mov rcx, qword ptr [rbp - 56]
	mov r8, rbx
	call sort_four_pairs
	jmp .L610c8
.L61079:
	test byte ptr [rbp - 44], 1
	jne .L610ba
	mov rdi, r14
	mov rsi, r12
	mov rdx, rbx
	call insertion_sort_unguarded_check
	jmp .L610c8
.L6108f:
	cmp r14, r12
	je .L610c8
	mov rdi, r14
	mov rsi, r12
	mov rdx, r12
	mov rcx, rbx
	call heap_sort_range_check
	jmp .L610c8
.L610a7:
	ja .L610c8
	mov edx, dword ptr [r12 - 4]
	cmp edx, dword ptr [r14 + 4]
	jl .L6100c
	jmp .L610c8
.L610ba:
	mov rdi, r14
	mov rsi, r12
	mov rdx, rbx
	call insertion_sort_pairs_guarded
.L610c8:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sort_pairs_introsort, . - sort_pairs_introsort
.endif

// Skips ranges under two elements, else runs the insertion sort.
.ifndef FROM_C_insertion_sort_pairs_guarded
	.section .text.insertion_sort_pairs_guarded,"ax",@progbits
	.globl insertion_sort_pairs_guarded
	.type insertion_sort_pairs_guarded,@function
insertion_sort_pairs_guarded:
	cmp rdi, rsi
	je inside_61190
	lea r8, [rdi + 8]
	cmp r8, rsi
	je inside_61190
	.size insertion_sort_pairs_guarded, . - insertion_sort_pairs_guarded
.endif

// Sorts a short range of integer pairs by insertion.
.ifndef FROM_C_insertion_sort_pairs
	.section .text.insertion_sort_pairs,"ax",@progbits
	.globl insertion_sort_pairs
	.type insertion_sort_pairs,@function
insertion_sort_pairs:
	push rbp
	mov rbp, rsp
	push rbx
	xor eax, eax
	mov rcx, rdi
.L610f7:
	mov rdx, rcx
	mov rcx, r8
	mov r10d, dword ptr [rdx]
	mov r8d, dword ptr [rdx + 8]
	cmp r8d, r10d
	jae .L61160
.L61109:
	mov r8, qword ptr [rdx + 8]
	mov r9, r8
	shr r9, 32
	mov dword ptr [rdx + 8], r10d
	mov r10d, dword ptr [rdx + 4]
	mov dword ptr [rcx + 4], r10d
	mov r10, rdi
	cmp rdx, rdi
	je .L61176
	mov r10, rax
.L6112b:
	mov r11d, dword ptr [rdi + r10 - 8]
	cmp r11d, r8d
	jbe .L6113c
	mov ebx, dword ptr [rdi + r10 - 4]
	jmp .L61148
.L6113c:
	jb .L6116e
	mov ebx, dword ptr [rdi + r10 - 4]
	cmp ebx, r9d
	jle .L61173
.L61148:
	add rdx, -8
	mov dword ptr [rdi + r10], r11d
	mov dword ptr [rdi + r10 + 4], ebx
	add r10, -8
	jne .L6112b
	mov r10, rdi
	jmp .L61176
.L61160:
	ja .L6117d
	mov r8d, dword ptr [rdx + 12]
	cmp r8d, dword ptr [rdx + 4]
	jl .L61109
	jmp .L6117d
.L6116e:
	mov r10, rdx
	jmp .L61176
.L61173:
	add r10, rdi
.L61176:
	mov dword ptr [r10], r8d
	mov dword ptr [r10 + 4], r9d
.L6117d:
	lea r8, [rcx + 8]
	add rax, 8
	cmp r8, rsi
	jne .L610f7
	pop rbx
	pop rbp
	.globl inside_61190
inside_61190:
	ret
	.size insertion_sort_pairs, . - insertion_sort_pairs
.endif

// Skips ranges under two elements, else runs the unguarded insertion sort.
.ifndef FROM_C_insertion_sort_unguarded_check
	.section .text.insertion_sort_unguarded_check,"ax",@progbits
	.globl insertion_sort_unguarded_check
	.type insertion_sort_unguarded_check,@function
insertion_sort_unguarded_check:
	cmp rdi, rsi
	.byte 0x74,0x63
	lea rax, [rdi + 8]
	cmp rax, rsi
	.byte 0x74,0x5a
	.size insertion_sort_unguarded_check, . - insertion_sort_unguarded_check
.endif

// Insertion sort of pairs without a lower bound check.
.ifndef FROM_C_insertion_sort_pairs_unguarded
	.section .text.insertion_sort_pairs_unguarded,"ax",@progbits
	.globl insertion_sort_pairs_unguarded
	.type insertion_sort_pairs_unguarded,@function
insertion_sort_pairs_unguarded:
	push rbp
	mov rbp, rsp
.L611a3:
	mov rcx, rdi
	mov rdi, rax
	mov eax, dword ptr [rcx]
	mov edx, dword ptr [rcx + 8]
	cmp edx, eax
	jae .L611e5
.L611b2:
	mov rdx, qword ptr [rdi]
	mov r8, rdx
	shr r8, 32
.L611bc:
	mov r9, rcx
	mov dword ptr [rcx + 8], eax
	mov eax, dword ptr [rcx - 8]
	mov ecx, dword ptr [rcx + 4]
	mov dword ptr [r9 + 12], ecx
	lea rcx, [r9 - 8]
	cmp eax, edx
	ja .L611bc
	jb .L611dc
	cmp dword ptr [r9 - 4], r8d
	jg .L611bc
.L611dc:
	mov dword ptr [r9], edx
	mov dword ptr [r9 + 4], r8d
	jmp .L611ef
.L611e5:
	ja .L611ef
	mov edx, dword ptr [rcx + 12]
	cmp edx, dword ptr [rcx + 4]
	jl .L611b2
.L611ef:
	lea rax, [rdi + 8]
	cmp rax, rsi
	jne .L611a3
	pop rbp
	.globl inside_611f9
inside_611f9:
	ret
	.size insertion_sort_pairs_unguarded, . - insertion_sort_pairs_unguarded
.endif

// Puts three integer pairs in order.
.ifndef FROM_C_sort_three_pairs
	.section .text.sort_three_pairs,"ax",@progbits
	.globl sort_three_pairs
	.type sort_three_pairs,@function
sort_three_pairs:
	mov ecx, dword ptr [rsi]
	mov eax, dword ptr [rdi]
	cmp ecx, eax
	jae .L6121e
.L61202:
	mov r8d, dword ptr [rdx]
	cmp r8d, ecx
	jae .L61263
.L6120a:
	mov dword ptr [rdi], r8d
	mov dword ptr [rdx], eax
	add rdi, 4
	add rdx, 4
	mov eax, 1
	jmp .L6129d
.L6121e:
	ja .L6122a
	mov r8d, dword ptr [rsi + 4]
	cmp r8d, dword ptr [rdi + 4]
	jl .L61202
.L6122a:
	mov r8d, dword ptr [rdx]
	cmp r8d, ecx
	.byte 0x73,0x7c
	.globl inside_61232
inside_61232:
	mov dword ptr [rsi], r8d
	mov dword ptr [rdx], ecx
	lea rcx, [rsi + 4]
	mov eax, dword ptr [rsi + 4]
	mov r8d, dword ptr [rdx + 4]
	mov dword ptr [rsi + 4], r8d
	mov dword ptr [rdx + 4], eax
	mov edx, dword ptr [rsi]
	mov r8d, dword ptr [rdi]
	cmp edx, r8d
	.byte 0x73,0x72
	.globl inside_61253
inside_61253:
	mov dword ptr [rdi], edx
	mov dword ptr [rsi], r8d
	add rdi, 4
	mov eax, 2
	.byte 0xeb,0x3d
.L61263:
	ja .L6126f
	mov r9d, dword ptr [rdx + 4]
	cmp r9d, dword ptr [rsi + 4]
	jl .L6120a
.L6126f:
	mov dword ptr [rdi], ecx
	mov dword ptr [rsi], eax
	mov r8d, dword ptr [rdi + 4]
	mov eax, dword ptr [rsi + 4]
	mov dword ptr [rdi + 4], eax
	mov dword ptr [rsi + 4], r8d
	mov edi, dword ptr [rdx]
	mov ecx, dword ptr [rsi]
	cmp edi, ecx
	.byte 0x73,0x52
	.globl inside_61289
inside_61289:
	mov dword ptr [rsi], edi
	add rsi, 4
	mov dword ptr [rdx], ecx
	add rdx, 4
	mov eax, 2
	mov rdi, rsi
.L6129d:
	mov rcx, rdx
	.size sort_three_pairs, . - sort_three_pairs
.endif

// Swaps two integers.
.ifndef FROM_C_swap_two_integers
	.section .text.swap_two_integers,"ax",@progbits
	.globl swap_two_integers
	.type swap_two_integers,@function
swap_two_integers:
	push rbp
	mov rbp, rsp
	mov edx, dword ptr [rdi]
	mov esi, dword ptr [rcx]
	mov dword ptr [rdi], esi
	mov dword ptr [rcx], edx
	pop rbp
.L612ad:
	ret
	.globl inside_612ae
inside_612ae:
	xor eax, eax
	cmp ecx, r8d
	jb .L612ad
	mov r9d, dword ptr [rdx + 4]
	cmp r9d, dword ptr [rsi + 4]
	jl inside_61232
	jmp .L612ad
	.globl inside_612c5
inside_612c5:
	mov eax, 1
	ja .L612ad
	mov r9d, dword ptr [rcx]
	cmp r9d, dword ptr [rdi + 4]
	jl inside_61253
	jmp .L612ad
	.globl inside_612db
inside_612db:
	mov eax, 1
	ja .L612ad
	cmp dword ptr [rdx + 4], r8d
	.byte 0x7c,0xa1
	jmp .L612ad
	.size swap_two_integers, . - swap_two_integers
.endif

// Partitions pairs around the first element, equal ones to the left.
.ifndef FROM_C_partition_pairs_equal_left
	.section .text.partition_pairs_equal_left,"ax",@progbits
	.globl partition_pairs_equal_left
	.type partition_pairs_equal_left,@function
partition_pairs_equal_left:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rdi]
	mov rdx, rcx
	shr rdx, 32
	mov r8d, dword ptr [rsi - 8]
	cmp r8d, ecx
	jbe .L61322
.L61301:
	lea rax, [rdi + 8]
	mov r9d, dword ptr [rdi + 8]
.L61309:
	cmp r9d, ecx
	ja .L61343
	cmp r9d, ecx
	jb .L61318
	cmp dword ptr [rax + 4], edx
	jg .L61343
.L61318:
	mov r9d, dword ptr [rax + 8]
	add rax, 8
	jmp .L61309
.L61322:
	jb .L61329
	cmp dword ptr [rsi - 4], edx
	jg .L61301
.L61329:
	lea rax, [rdi + 8]
.L6132d:
	cmp rax, rsi
	jae .L61343
	cmp dword ptr [rax], ecx
	ja .L61343
	jb .L6133d
	cmp dword ptr [rax + 4], edx
	jg .L61343
.L6133d:
	add rax, 8
	jmp .L6132d
.L61343:
	cmp rax, rsi
	jae .L6135e
.L61348:
	add rsi, -8
	cmp r8d, ecx
	ja .L61358
	jb .L6135e
	cmp dword ptr [rsi + 4], edx
	jle .L6135e
.L61358:
	mov r8d, dword ptr [rsi - 8]
	jmp .L61348
.L6135e:
	cmp rax, rsi
	jae .L613ae
	mov r8d, dword ptr [rax]
	mov r9d, dword ptr [rsi]
.L61369:
	mov dword ptr [rax], r9d
	mov dword ptr [rsi], r8d
	mov r8d, dword ptr [rax + 4]
	mov r9d, dword ptr [rsi + 4]
	mov dword ptr [rax + 4], r9d
	mov dword ptr [rsi + 4], r8d
.L6137f:
	mov r8d, dword ptr [rax + 8]
	add rax, 8
	cmp r8d, ecx
	ja .L61396
	cmp r8d, ecx
	jb .L6137f
	cmp dword ptr [rax + 4], edx
	jle .L6137f
.L61396:
	add rsi, -8
	mov r9d, dword ptr [rsi]
	cmp r9d, ecx
	ja .L61396
	jb .L613a9
	cmp dword ptr [rsi + 4], edx
	jg .L61396
.L613a9:
	cmp rax, rsi
	jb .L61369
.L613ae:
	lea rsi, [rax - 8]
	cmp rsi, rdi
	je .L613c2
	mov esi, dword ptr [rax - 8]
	mov dword ptr [rdi], esi
	mov esi, dword ptr [rax - 4]
	mov dword ptr [rdi + 4], esi
.L613c2:
	mov dword ptr [rax - 8], ecx
	mov dword ptr [rax - 4], edx
	pop rbp
	ret
	.size partition_pairs_equal_left, . - partition_pairs_equal_left
.endif

// Partitions pairs around a pivot and tells whether they were already in order.
.ifndef FROM_C_partition_pairs_equal_right
	.section .text.partition_pairs_equal_right,"ax",@progbits
	.globl partition_pairs_equal_right
	.type partition_pairs_equal_right,@function
partition_pairs_equal_right:
	push rbp
	mov rbp, rsp
	push rbx
	mov rax, rdi
	mov rcx, qword ptr [rsi]
	mov rdi, rcx
	shr rdi, 32
	mov r10d, 8
.L613e2:
	mov r9d, dword ptr [rsi + r10]
	cmp r9d, ecx
	jb .L613f4
	ja .L613fa
	cmp dword ptr [rsi + r10 + 4], edi
	jge .L613fa
.L613f4:
	add r10, 8
	jmp .L613e2
.L613fa:
	lea r8, [rsi + r10]
	cmp r10, 8
	je .L61434
.L61404:
	mov r10d, dword ptr [rdx - 8]
	add rdx, -8
	cmp r10d, ecx
	jb .L61439
	cmp r10d, ecx
	ja .L61404
	cmp dword ptr [rdx + 4], edi
	jge .L61404
	jmp .L61439
.L6141d:
	mov r10d, dword ptr [rdx - 8]
	add rdx, -8
	cmp r10d, ecx
	jb .L61439
	cmp r10d, ecx
	ja .L61434
	cmp dword ptr [rdx + 4], edi
	jl .L61439
.L61434:
	cmp r8, rdx
	jb .L6141d
.L61439:
	mov r10, r8
	cmp r8, rdx
	jae .L6148e
	mov ebx, dword ptr [rdx]
	mov r10, r8
	mov r11, rdx
.L61449:
	mov dword ptr [r10], ebx
	mov dword ptr [r11], r9d
	mov r9d, dword ptr [r10 + 4]
	mov ebx, dword ptr [r11 + 4]
	mov dword ptr [r10 + 4], ebx
	mov dword ptr [r11 + 4], r9d
.L6145f:
	add r10, 8
	mov r9d, dword ptr [r10]
	cmp r9d, ecx
	jb .L6145f
	ja .L61473
	cmp dword ptr [r10 + 4], edi
	jl .L6145f
.L61473:
	mov ebx, dword ptr [r11 - 8]
	add r11, -8
	cmp ebx, ecx
	jb .L61489
	cmp ebx, ecx
	ja .L61473
	cmp dword ptr [r11 + 4], edi
	jge .L61473
.L61489:
	cmp r10, r11
	jb .L61449
.L6148e:
	lea r9, [r10 - 8]
	cmp r9, rsi
	je .L614a6
	mov r11d, dword ptr [r10 - 8]
	mov dword ptr [rsi], r11d
	mov r11d, dword ptr [r10 - 4]
	mov dword ptr [rsi + 4], r11d
.L614a6:
	cmp r8, rdx
	mov dword ptr [r10 - 8], ecx
	mov dword ptr [r10 - 4], edi
	mov qword ptr [rax], r9
	setae byte ptr [rax + 8]
	pop rbx
	pop rbp
	ret
	.size partition_pairs_equal_right, . - partition_pairs_equal_right
.endif

// Sorts small or nearly sorted pair ranges and reports whether it finished.
.ifndef FROM_C_try_insertion_sort_pairs
	.section .text.try_insertion_sort_pairs,"ax",@progbits
	.globl try_insertion_sort_pairs
	.type try_insertion_sort_pairs,@function
try_insertion_sort_pairs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r9, rdx
	mov r14, rsi
	mov r15, rdi
	mov rax, rsi
	sub rax, rdi
	sar rax, 3
	mov bl, 1
	cmp rax, 5
	ja .L61557
	lea rcx, [rip + jpt_614EF]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov eax, dword ptr [r14 - 8]
	mov ecx, dword ptr [r15]
	cmp eax, ecx
	jae .L61636
.L61500:
	mov dword ptr [r15], eax
	mov dword ptr [r14 - 8], ecx
	mov eax, dword ptr [r15 + 4]
	mov ecx, dword ptr [r14 - 4]
	mov dword ptr [r15 + 4], ecx
	mov dword ptr [r14 - 4], eax
	jmp .L6162b
	lea rsi, [r15 + 8]
	add r14, -8
	mov rdi, r15
	mov rdx, r14
	mov rcx, r9
	call sort_three_pairs
	jmp .L6162b
	lea rsi, [r15 + 8]
	lea rdx, [r15 + 16]
	lea rcx, [r15 + 24]
	add r14, -8
	mov rdi, r15
	mov r8, r14
	call sort_five_pairs
	jmp .L6162b
.L61557:
	lea r12, [r15 + 16]
	lea rsi, [r15 + 8]
	mov rdi, r15
	mov rdx, r12
	mov rcx, r9
	call sort_three_pairs
	lea rax, [r15 + 24]
	cmp rax, r14
	je .L6162b
	xor ecx, ecx
	mov rdx, -16
.L61583:
	mov esi, dword ptr [rax]
	mov r8d, dword ptr [r12]
	cmp esi, r8d
	jae .L615ec
.L6158e:
	mov rsi, qword ptr [rax]
	mov rdi, rsi
	shr rdi, 32
	mov dword ptr [rax], r8d
	mov r8d, dword ptr [r12 + 4]
	mov dword ptr [rax + 4], r8d
	mov r8, rdx
.L615a7:
	mov r9d, dword ptr [r12 - 8]
	cmp r9d, esi
	jbe .L615b8
	mov r10d, dword ptr [r12 - 4]
	jmp .L615c4
.L615b8:
	jb .L615da
	mov r10d, dword ptr [r12 - 4]
	cmp r10d, edi
	jle .L615da
.L615c4:
	mov dword ptr [r12], r9d
	mov dword ptr [r12 + 4], r10d
	add r12, -8
	add r8, 8
	jne .L615a7
	mov r12, r15
.L615da:
	mov dword ptr [r12], esi
	mov dword ptr [r12 + 4], edi
	inc ecx
	cmp ecx, 8
	jne .L615f8
	jmp .L61648
.L615ec:
	ja .L615f8
	mov esi, dword ptr [rax + 4]
	cmp esi, dword ptr [r12 + 4]
	jl .L6158e
.L615f8:
	mov r12, rax
	lea rsi, [rax + 8]
	add rdx, -8
	mov rax, rsi
	cmp rsi, r14
	jne .L61583
	jmp .L6162b
	lea rsi, [r15 + 8]
	lea rdx, [r15 + 16]
	add r14, -8
	mov rdi, r15
	mov rcx, r14
	mov r8, r9
	call sort_four_pairs
.L6162b:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L61636:
	ja .L6162b
	mov edx, dword ptr [r14 - 4]
	cmp edx, dword ptr [r15 + 4]
	jl .L61500
	jmp .L6162b
.L61648:
	add rax, 8
	cmp rax, r14
	sete bl
	jmp .L6162b
	.size try_insertion_sort_pairs, . - try_insertion_sort_pairs
.endif

// Puts four integer pairs in order.
.ifndef FROM_C_sort_four_pairs
	.section .text.sort_four_pairs,"ax",@progbits
	.globl sort_four_pairs
	.type sort_four_pairs,@function
sort_four_pairs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12, rcx
	mov r15, rdx
	mov rbx, rsi
	mov r14, rdi
	mov rcx, r8
	call sort_three_pairs
	mov eax, dword ptr [r12]
	mov ecx, dword ptr [r15]
	cmp eax, ecx
	jae .L616d1
.L6167e:
	mov dword ptr [r15], eax
	mov dword ptr [r12], ecx
	mov eax, dword ptr [r15 + 4]
	mov ecx, dword ptr [r12 + 4]
	mov dword ptr [r15 + 4], ecx
	mov dword ptr [r12 + 4], eax
	mov eax, dword ptr [r15]
	mov ecx, dword ptr [rbx]
	cmp eax, ecx
	jae .L616e0
.L616a0:
	mov dword ptr [rbx], eax
	mov dword ptr [r15], ecx
	mov eax, dword ptr [rbx + 4]
	mov ecx, dword ptr [r15 + 4]
	mov dword ptr [rbx + 4], ecx
	mov dword ptr [r15 + 4], eax
	mov eax, dword ptr [rbx]
	mov ecx, dword ptr [r14]
	cmp eax, ecx
	jae .L616ed
.L616bc:
	mov dword ptr [r14], eax
	mov dword ptr [rbx], ecx
	mov eax, dword ptr [r14 + 4]
	mov ecx, dword ptr [rbx + 4]
	mov dword ptr [r14 + 4], ecx
	mov dword ptr [rbx + 4], eax
	jmp .L616f8
.L616d1:
	ja .L616f8
	mov edx, dword ptr [r12 + 4]
	cmp edx, dword ptr [r15 + 4]
	jl .L6167e
	jmp .L616f8
.L616e0:
	ja .L616f8
	mov edx, dword ptr [r15 + 4]
	cmp edx, dword ptr [rbx + 4]
	jl .L616a0
	jmp .L616f8
.L616ed:
	ja .L616f8
	mov edx, dword ptr [rbx + 4]
	cmp edx, dword ptr [r14 + 4]
	jl .L616bc
.L616f8:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size sort_four_pairs, . - sort_four_pairs
.endif

// Puts five integer pairs in order.
.ifndef FROM_C_sort_five_pairs
	.section .text.sort_five_pairs,"ax",@progbits
	.globl sort_five_pairs
	.type sort_five_pairs,@function
sort_five_pairs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, r8
	mov r12, rcx
	mov r15, rdx
	mov rbx, rsi
	mov r14, rdi
	mov r8, r9
	call sort_four_pairs
	mov eax, dword ptr [r13]
	mov ecx, dword ptr [r12]
	cmp eax, ecx
	jae .L617aa
.L61732:
	mov dword ptr [r12], eax
	mov dword ptr [r13], ecx
	mov eax, dword ptr [r12 + 4]
	mov ecx, dword ptr [r13 + 4]
	mov dword ptr [r12 + 4], ecx
	mov dword ptr [r13 + 4], eax
	mov eax, dword ptr [r12]
	mov ecx, dword ptr [r15]
	cmp eax, ecx
	jae .L617bd
.L61757:
	mov dword ptr [r15], eax
	mov dword ptr [r12], ecx
	mov eax, dword ptr [r15 + 4]
	mov ecx, dword ptr [r12 + 4]
	mov dword ptr [r15 + 4], ecx
	mov dword ptr [r12 + 4], eax
	mov eax, dword ptr [r15]
	mov ecx, dword ptr [rbx]
	cmp eax, ecx
	jae .L617cc
.L61779:
	mov dword ptr [rbx], eax
	mov dword ptr [r15], ecx
	mov eax, dword ptr [rbx + 4]
	mov ecx, dword ptr [r15 + 4]
	mov dword ptr [rbx + 4], ecx
	mov dword ptr [r15 + 4], eax
	mov eax, dword ptr [rbx]
	mov ecx, dword ptr [r14]
	cmp eax, ecx
	jae .L617d9
.L61795:
	mov dword ptr [r14], eax
	mov dword ptr [rbx], ecx
	mov eax, dword ptr [r14 + 4]
	mov ecx, dword ptr [rbx + 4]
	mov dword ptr [r14 + 4], ecx
	mov dword ptr [rbx + 4], eax
	jmp .L617e4
.L617aa:
	ja .L617e4
	mov edx, dword ptr [r13 + 4]
	cmp edx, dword ptr [r12 + 4]
	jl .L61732
	jmp .L617e4
.L617bd:
	ja .L617e4
	mov edx, dword ptr [r12 + 4]
	cmp edx, dword ptr [r15 + 4]
	jl .L61757
	jmp .L617e4
.L617cc:
	ja .L617e4
	mov edx, dword ptr [r15 + 4]
	cmp edx, dword ptr [rbx + 4]
	jl .L61779
	jmp .L617e4
.L617d9:
	ja .L617e4
	mov edx, dword ptr [rbx + 4]
	cmp edx, dword ptr [r14 + 4]
	jl .L61795
.L617e4:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sort_five_pairs, . - sort_five_pairs
.endif

// Skips an empty range, else runs the heap sort.
.ifndef FROM_C_heap_sort_range_check
	.section .text.heap_sort_range_check,"ax",@progbits
	.globl heap_sort_range_check
	.type heap_sort_range_check,@function
heap_sort_range_check:
	mov rax, rdx
	cmp rdi, rsi
	je inside_61959
	.size heap_sort_range_check, . - heap_sort_range_check
.endif

// Sorts integer pairs with a heap sort.
.ifndef FROM_C_heap_sort_pairs
	.section .text.heap_sort_pairs,"ax",@progbits
	.globl heap_sort_pairs
	.type heap_sort_pairs,@function
heap_sort_pairs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15, rdi
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 64], rsi
	mov r12, rsi
	sub r12, rdi
	sar r12, 3
	cmp r12, 2
	jl .L61860
	lea rbx, [r12 - 2]
	shr rbx
	lea r13, [r15 + 8*rbx]
	inc rbx
.L6183a:
	mov rdi, r15
	mov rsi, rcx
	mov rdx, r12
	mov r14, r12
	mov r12, rcx
	mov rcx, r13
	call sift_down_pairs_check
	mov rcx, r12
	mov r12, r14
	add r13, -8
	dec rbx
	jne .L6183a
.L61860:
	mov r14, qword ptr [rbp - 64]
	mov rax, r14
	mov rsi, qword ptr [rbp - 48]
	cmp r14, rsi
	mov rbx, rcx
	je .L618c7
	mov r13, r14
.L61876:
	mov eax, dword ptr [r13]
	mov ecx, dword ptr [r15]
	cmp eax, ecx
	jae .L618af
.L61881:
	mov dword ptr [r13], ecx
	mov dword ptr [r15], eax
	mov eax, dword ptr [r13 + 4]
	mov ecx, dword ptr [r15 + 4]
	mov dword ptr [r13 + 4], ecx
	mov dword ptr [r15 + 4], eax
	mov rdi, r15
	mov rsi, rbx
	mov rdx, r12
	mov rcx, r15
	call sift_down_pairs_check
	mov rsi, qword ptr [rbp - 48]
	jmp .L618bb
.L618af:
	ja .L618bb
	mov edx, dword ptr [r13 + 4]
	cmp edx, dword ptr [r15 + 4]
	jl .L61881
.L618bb:
	add r13, 8
	cmp r13, rsi
	jne .L61876
	mov rax, rsi
.L618c7:
	cmp r12, 2
	jl .L6194b
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 72], rbx
	add r14, -8
.L618d9:
	mov r13, qword ptr [r15]
	mov rbx, r13
	shr rbx, 32
	mov rdi, r15
	mov rdx, r12
	mov r12, qword ptr [rbp - 72]
	mov rsi, r12
	mov qword ptr [rbp - 48], rdx
	call move_heap_hole_down
	cmp r14, rax
	je .L6192f
	mov ecx, dword ptr [r14]
	mov dword ptr [rax], ecx
	mov ecx, dword ptr [r14 + 4]
	mov dword ptr [rax + 4], ecx
	add rax, 8
	mov dword ptr [r14], r13d
	mov dword ptr [r14 + 4], ebx
	mov rcx, rax
	sub rcx, r15
	sar rcx, 3
	mov rdi, r15
	mov rsi, rax
	mov rdx, r12
	call sift_up_pairs_check
	jmp .L61935
.L6192f:
	mov dword ptr [rax], r13d
	mov dword ptr [rax + 4], ebx
.L61935:
	mov rcx, qword ptr [rbp - 48]
	lea r12, [rcx - 1]
	add r14, -8
	cmp rcx, 2
	jg .L618d9
	mov rax, qword ptr [rbp - 56]
.L6194b:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_61959
inside_61959:
	ret
	.size heap_sort_pairs, . - heap_sort_pairs
.endif

// Checks whether an element needs sifting down the heap.
.ifndef FROM_C_sift_down_pairs_check
	.section .text.sift_down_pairs_check,"ax",@progbits
	.globl sift_down_pairs_check
	.type sift_down_pairs_check,@function
sift_down_pairs_check:
	cmp rdx, 2
	jl inside_61a02
	mov r9, rcx
	sub r9, rdi
	mov rsi, r9
	sar rsi, 3
	lea rax, [rdx - 2]
	shr rax
	cmp rax, rsi
	jl inside_61a02
	.size sift_down_pairs_check, . - sift_down_pairs_check
.endif

// Sifts an element down a heap of pairs.
.ifndef FROM_C_sift_down_pairs
	.section .text.sift_down_pairs,"ax",@progbits
	.globl sift_down_pairs
	.type sift_down_pairs,@function
sift_down_pairs:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sar r9, 2
	lea r10, [r9 + 1]
	lea rsi, [rdi + 8*r9]
	add rsi, 8
	lea r8, [r9 + 2]
	cmp r8, rdx
	jge .L619c0
	mov r11d, dword ptr [rsi]
	mov ebx, dword ptr [rsi + 8]
	cmp r11d, ebx
	jae .L619b2
.L619ac:
	add rsi, 8
	jmp .L619c3
.L619b2:
	ja .L619c0
	mov r11d, dword ptr [rdi + 8*r9 + 12]
	cmp r11d, dword ptr [rdi + 8*r9 + 20]
	jl .L619ac
.L619c0:
	mov r8, r10
.L619c3:
	mov r11d, dword ptr [rsi]
	mov r9d, dword ptr [rcx]
	cmp r11d, r9d
	jb .L619fe
	ja .L619da
	mov r9d, dword ptr [rsi + 4]
	cmp r9d, dword ptr [rcx + 4]
	jl .L619fe
.L619da:
	mov r9, qword ptr [rcx]
	mov r10, r9
	shr r10, 32
	mov dword ptr [rcx], r11d
	mov r11d, dword ptr [rsi + 4]
	mov dword ptr [rcx + 4], r11d
	cmp rax, r8
	jge .L61a03
.L619f4:
	mov rcx, rsi
.L619f7:
	mov dword ptr [rcx], r9d
	mov dword ptr [rcx + 4], r10d
.L619fe:
	pop rbx
	pop r14
	pop rbp
	.globl inside_61a02
inside_61a02:
	ret
.L61a03:
	lea rcx, [r8 + r8]
	lea r11, [2*r8 + 1]
	lea rcx, [rdi + 8*rcx]
	add rcx, 8
	lea r8, [2*r8 + 2]
	cmp r8, rdx
	jge .L61a43
	mov ebx, dword ptr [rcx]
	mov r14d, dword ptr [rcx + 8]
	cmp ebx, r14d
	jae .L61a35
.L61a2f:
	add rcx, 8
	jmp .L61a46
.L61a35:
	ja .L61a43
	mov ebx, dword ptr [rdi + 8*r11 + 4]
	cmp ebx, dword ptr [rdi + 8*r11 + 12]
	jl .L61a2f
.L61a43:
	mov r8, r11
.L61a46:
	mov r11d, dword ptr [rcx]
	cmp r11d, r9d
	jb .L619f4
	ja .L61a56
	cmp dword ptr [rcx + 4], r10d
	jl .L619f4
.L61a56:
	mov dword ptr [rsi], r11d
	mov r11d, dword ptr [rcx + 4]
	mov dword ptr [rsi + 4], r11d
	mov rsi, rcx
	cmp rax, r8
	jge .L61a03
	jmp .L619f7
	.size sift_down_pairs, . - sift_down_pairs
.endif

// Moves the hole at the top of a heap down to a leaf.
.ifndef FROM_C_move_heap_hole_down
	.section .text.move_heap_hole_down,"ax",@progbits
	.globl move_heap_hole_down
	.type move_heap_hole_down,@function
move_heap_hole_down:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	lea rcx, [rdx - 2]
	shr rcx, 63
	add rcx, rdx
	add rcx, -2
	sar rcx
	xor r9d, r9d
.L61a87:
	mov rsi, rax
	lea rax, [rax + 8*r9]
	add rax, 8
	lea rdi, [2*r9 + 1]
	lea r8, [2*r9 + 2]
	cmp r8, rdx
	jge .L61ad0
	lea r9, [rsi + 8*r9]
	mov r10d, dword ptr [r9 + 8]
	mov r11d, dword ptr [r9 + 16]
	cmp r10d, r11d
	jae .L61ac4
.L61ab8:
	add r9, 16
	mov rax, r9
	mov rdi, r8
	jmp .L61ad0
.L61ac4:
	ja .L61ad0
	mov r10d, dword ptr [r9 + 12]
	cmp r10d, dword ptr [r9 + 20]
	jl .L61ab8
.L61ad0:
	mov r8d, dword ptr [rax]
	mov dword ptr [rsi], r8d
	mov r8d, dword ptr [rax + 4]
	mov dword ptr [rsi + 4], r8d
	mov r9, rdi
	cmp rdi, rcx
	jle .L61a87
	pop rbp
	ret
	.size move_heap_hole_down, . - move_heap_hole_down
.endif

// Checks whether the last heap element must move up.
.ifndef FROM_C_sift_up_pairs_check
	.section .text.sift_up_pairs_check,"ax",@progbits
	.globl sift_up_pairs_check
	.type sift_up_pairs_check,@function
sift_up_pairs_check:
	cmp rcx, 2
	jl empty_after_pair_sift
	add rcx, -2
	mov rax, rcx
	shr rax
	mov r10d, dword ptr [rdi + 8*rax]
	mov edx, dword ptr [rsi - 8]
	cmp r10d, edx
	.byte 0x73,0x6e
	.size sift_up_pairs_check, . - sift_up_pairs_check
.endif

// Moves an element up a heap of pairs.
.ifndef FROM_C_sift_up_pairs
	.section .text.sift_up_pairs,"ax",@progbits
	.globl sift_up_pairs
	.type sift_up_pairs,@function
sift_up_pairs:
.L61b08:
	push rbp
	mov rbp, rsp
	lea r9, [rdi + 8*rax]
	mov rdx, qword ptr [rsi - 8]
	mov r8, rdx
	shr r8, 32
	mov dword ptr [rsi - 8], r10d
	mov r10d, dword ptr [r9 + 4]
	mov dword ptr [rsi - 4], r10d
	cmp rcx, 2
	jae .L61b32
.L61b2d:
	mov rsi, r9
	jmp .L61b6e
.L61b32:
	mov rcx, rax
	dec rcx
	mov rax, rcx
	shr rax
	mov r10d, dword ptr [rdi + 8*rax]
	cmp r10d, edx
	jae .L61b4e
	mov r11d, dword ptr [rdi + 8*rax + 4]
	jmp .L61b5a
.L61b4e:
	ja .L61b2d
	mov r11d, dword ptr [rdi + 8*rax + 4]
	cmp r11d, r8d
	jge .L61b2d
.L61b5a:
	lea rsi, [rdi + 8*rax]
	mov dword ptr [r9], r10d
	mov dword ptr [r9 + 4], r11d
	mov r9, rsi
	cmp rcx, 1
	ja .L61b32
.L61b6e:
	mov dword ptr [rsi], edx
	mov dword ptr [rsi + 4], r8d
	pop rbp
	ret
	.globl inside_61b76
inside_61b76:
	.byte 0x77,0x09
	mov edx, dword ptr [rdi + 8*rax + 4]
	cmp edx, dword ptr [rsi - 4]
	jl .L61b08
	.size sift_up_pairs, . - sift_up_pairs
.endif

// Does nothing.
.ifndef FROM_C_empty_after_pair_sift
	.section .text.empty_after_pair_sift,"ax",@progbits
	.globl empty_after_pair_sift
	.type empty_after_pair_sift,@function
empty_after_pair_sift:
	ret
	.size empty_after_pair_sift, . - empty_after_pair_sift
.endif

// Unsure: passes the text vector on to a heap push routine.
.ifndef FROM_C_push_distance_tree_heap
	.section .text.push_distance_tree_heap,"ax",@progbits
	.globl push_distance_tree_heap
	.type push_distance_tree_heap,@function
push_distance_tree_heap:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size push_distance_tree_heap, . - push_distance_tree_heap
.endif

// Checks a new node against its heap parent and sifts it up.
.ifndef FROM_C_push_heap_distance_nodes
	.section .text.push_heap_distance_nodes,"ax",@progbits
	.globl push_heap_distance_nodes
	.type push_heap_distance_nodes,@function
push_heap_distance_nodes:
	cmp rdx, 2
	jl empty_after_node_push
	add rdx, -2
	mov r8, rdx
	shr r8
	mov rcx, r8
	shl rcx, 4
	mov rax, qword ptr [rsi - 16]
	mov r10, qword ptr [rdi + rcx]
	cmp rax, r10
	.byte 0x73,0x6e
	mov r9d, dword ptr [rsi - 8]
	mov r11d, dword ptr [rdi + rcx + 8]
	.size push_heap_distance_nodes, . - push_heap_distance_nodes
.endif

// Moves a node up the heap.
.ifndef FROM_C_sift_up_distance_node
	.section .text.sift_up_distance_node,"ax",@progbits
	.globl sift_up_distance_node
	.type sift_up_distance_node,@function
sift_up_distance_node:
.L61c1f:
	push rbp
	mov rbp, rsp
	add rcx, rdi
	mov qword ptr [rsi - 16], r10
	mov dword ptr [rsi - 8], r11d
	cmp rdx, 2
	jae .L61c39
.L61c34:
	mov rdx, rcx
	jmp .L61c7b
.L61c39:
	mov rsi, r8
	dec rsi
	mov r8, rsi
	shr r8
	mov rdx, r8
	shl rdx, 4
	mov r10, qword ptr [rdi + rdx]
	cmp rax, r10
	jae .L61c5c
	mov r11d, dword ptr [rdi + rdx + 8]
	jmp .L61c68
.L61c5c:
	ja .L61c34
	mov r11d, dword ptr [rdi + rdx + 8]
	cmp r9d, r11d
	jge .L61c34
.L61c68:
	add rdx, rdi
	mov qword ptr [rcx], r10
	mov dword ptr [rcx + 8], r11d
	mov rcx, rdx
	cmp rsi, 1
	ja .L61c39
.L61c7b:
	mov qword ptr [rdx], rax
	mov dword ptr [rdx + 8], r9d
	pop rbp
	ret
	.globl inside_61c84
inside_61c84:
	.byte 0x77,0x0e
	mov r9d, dword ptr [rsi - 8]
	mov r11d, dword ptr [rdi + rcx + 8]
	cmp r9d, r11d
	jl .L61c1f
	.size sift_up_distance_node, . - sift_up_distance_node
.endif

// Does nothing.
.ifndef FROM_C_empty_after_node_push
	.section .text.empty_after_node_push,"ax",@progbits
	.globl empty_after_node_push
	.type empty_after_node_push,@function
empty_after_node_push:
	ret
	int3
	.size empty_after_node_push, . - empty_after_node_push
.endif

// Allocates a byte vector of a given size.
.ifndef FROM_C_initialize_byte_vector
	.section .text.initialize_byte_vector,"ax",@progbits
	.globl initialize_byte_vector
	.type initialize_byte_vector,@function
initialize_byte_vector:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	test rsi, rsi
	js .L61cc3
	mov r14, rsi
	mov rdi, rsi
	call operator_new
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	add rax, r14
	mov qword ptr [rbx + 16], rax
	pop rbx
	pop r14
	pop rbp
	ret
.L61cc3:
	mov rdi, rbx
	call throw_vector_length_error_byte
	int3
	.size initialize_byte_vector, . - initialize_byte_vector
.endif

// Inserts a range of bytes into a vector.
.ifndef FROM_C_insert_range_into_vector_first
	.section .text.insert_range_into_vector_first,"ax",@progbits
	.globl insert_range_into_vector_first
	.type insert_range_into_vector_first,@function
insert_range_into_vector_first:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12, r8
	mov r8, rsi
	mov r15, rsi
	test r12, r12
	jle .L61ed1
	mov rbx, rcx
	mov r9, rdx
	mov rsi, rdi
	mov r13, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi + 16]
	mov rcx, rax
	sub rcx, r13
	cmp rcx, r12
	jge .L61d78
	mov qword ptr [rbp - 80], r15
	mov r14, qword ptr [rsi]
	mov rcx, r13
	sub rcx, r14
	add rcx, r12
	js .L61ee3
	mov qword ptr [rbp - 72], r8
	mov r15, r8
	sub r15, r14
	sub rax, r14
	lea rdx, [rax + rax]
	cmp rdx, rcx
	cmova rcx, rdx
	movabs rdx, 4611686018427387903
	cmp rax, rdx
	movabs rdi, 9223372036854775807
	cmovb rdi, rcx
	test rdi, rdi
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 56], rdi
	je .L61e38
	mov rbx, r9
	call operator_new
	mov r9, rbx
	mov rbx, rax
	jmp .L61e3a
.L61d78:
	mov r14, r13
	sub r14, r8
	cmp r14, r12
	jge .L61dcf
	lea rax, [r9 + r14]
	sub rbx, rax
	je .L61dba
	mov rdi, r13
	mov qword ptr [rbp - 64], rsi
	mov rsi, rax
	mov rdx, rbx
	mov qword ptr [rbp - 72], r8
	mov qword ptr [rbp - 48], r9
	mov qword ptr [rbp - 56], rax
	call memmove
	mov rax, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 64]
.L61dba:
	add rbx, r13
	mov qword ptr [rsi + 8], rbx
	test r14, r14
	jle .L61ed1
	mov r14, rax
	jmp .L61dd6
.L61dcf:
	lea r14, [r9 + r12]
	mov rbx, r13
.L61dd6:
	add r8, r12
	mov rax, rbx
	sub rax, r12
	mov rcx, rbx
	cmp rax, r13
	jae .L61df9
	mov rcx, rbx
.L61dea:
	mov dl, byte ptr [rax]
	mov byte ptr [rcx], dl
	inc rax
	inc rcx
	cmp rax, r13
	jb .L61dea
.L61df9:
	mov qword ptr [rsi + 8], rcx
	cmp rbx, r8
	je .L61e1c
	mov rdx, rbx
	sub rdx, r8
	sub rbx, rdx
	mov rdi, rbx
	mov rsi, r15
	mov rbx, r9
	call memmove
	mov r9, rbx
.L61e1c:
	sub r14, r9
	je .L61ed1
	mov rdi, r15
	mov rsi, r9
	mov rdx, r14
	call memmove
	jmp .L61ed1
.L61e38:
	xor ebx, ebx
.L61e3a:
	lea rdi, [rbx + r15]
	mov qword ptr [rbp - 48], rdi
	mov rsi, r9
	mov rdx, r12
	call memcpy_import
	mov rdx, qword ptr [rbp - 72]
	cmp r14, rdx
	je .L61e7d
	mov rsi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
.L61e62:
	mov al, byte ptr [r14 + r15 - 1]
	mov byte ptr [rbx + r15 - 1], al
	dec r15
	jne .L61e62
	mov r14, qword ptr [rcx + 8]
	add r15, rbx
	mov r13, r14
	jmp .L61e8f
.L61e7d:
	mov r14, r13
	mov rsi, qword ptr [rbp - 48]
	mov r15, rsi
	mov rcx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
.L61e8f:
	add rbx, rdi
	add r12, rsi
	sub r14, rdx
	cmp r13, rdx
	je .L61eb2
	mov rdi, r12
	mov r13, rcx
	mov rsi, qword ptr [rbp - 80]
	mov rdx, r14
	call memmove
	mov rcx, r13
.L61eb2:
	add r12, r14
	mov rdi, qword ptr [rcx]
	mov qword ptr [rcx], r15
	mov qword ptr [rcx + 8], r12
	mov qword ptr [rcx + 16], rbx
	test rdi, rdi
	je .L61ecd
	call operator_delete
.L61ecd:
	mov r15, qword ptr [rbp - 48]
.L61ed1:
	mov rax, r15
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L61ee3:
	mov rdi, rsi
	call throw_vector_length_error_byte
	int3
	.size insert_range_into_vector_first, . - insert_range_into_vector_first
.endif

// Passes the vector name to the next routine.
.ifndef FROM_C_throw_code_length_vector_error
	.section .text.throw_code_length_vector_error,"ax",@progbits
	.globl throw_code_length_vector_error
	.type throw_code_length_vector_error,@function
throw_code_length_vector_error:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_code_length_vector_error, . - throw_code_length_vector_error
.endif

// Unsure: passes the text vector on to a heap push routine.
.ifndef FROM_C_push_code_length_heap
	.section .text.push_code_length_heap,"ax",@progbits
	.globl push_code_length_heap
	.type push_code_length_heap,@function
push_code_length_heap:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size push_code_length_heap, . - push_code_length_heap
.endif

// Checks a new node against its heap parent and sifts it up.
.ifndef FROM_C_push_heap_length_nodes
	.section .text.push_heap_length_nodes,"ax",@progbits
	.globl push_heap_length_nodes
	.type push_heap_length_nodes,@function
push_heap_length_nodes:
	cmp rdx, 2
	jl empty_after_length_push
	add rdx, -2
	mov r8, rdx
	shr r8
	mov rcx, r8
	shl rcx, 4
	mov rax, qword ptr [rsi - 16]
	mov r10, qword ptr [rdi + rcx]
	cmp rax, r10
	.byte 0x73,0x6e
	mov r9d, dword ptr [rsi - 8]
	mov r11d, dword ptr [rdi + rcx + 8]
	.size push_heap_length_nodes, . - push_heap_length_nodes
.endif

// Moves a node up the heap.
.ifndef FROM_C_sift_up_length_node
	.section .text.sift_up_length_node,"ax",@progbits
	.globl sift_up_length_node
	.type sift_up_length_node,@function
sift_up_length_node:
.L61f97:
	push rbp
	mov rbp, rsp
	add rcx, rdi
	mov qword ptr [rsi - 16], r10
	mov dword ptr [rsi - 8], r11d
	cmp rdx, 2
	jae .L61fb1
.L61fac:
	mov rdx, rcx
	jmp .L61ff3
.L61fb1:
	mov rsi, r8
	dec rsi
	mov r8, rsi
	shr r8
	mov rdx, r8
	shl rdx, 4
	mov r10, qword ptr [rdi + rdx]
	cmp rax, r10
	jae .L61fd4
	mov r11d, dword ptr [rdi + rdx + 8]
	jmp .L61fe0
.L61fd4:
	ja .L61fac
	mov r11d, dword ptr [rdi + rdx + 8]
	cmp r9d, r11d
	jge .L61fac
.L61fe0:
	add rdx, rdi
	mov qword ptr [rcx], r10
	mov dword ptr [rcx + 8], r11d
	mov rcx, rdx
	cmp rsi, 1
	ja .L61fb1
.L61ff3:
	mov qword ptr [rdx], rax
	mov dword ptr [rdx + 8], r9d
	pop rbp
	ret
	.globl inside_61ffc
inside_61ffc:
	.byte 0x77,0x0e
	mov r9d, dword ptr [rsi - 8]
	mov r11d, dword ptr [rdi + rcx + 8]
	cmp r9d, r11d
	jl .L61f97
	.size sift_up_length_node, . - sift_up_length_node
.endif

// Does nothing.
.ifndef FROM_C_empty_after_length_push
	.section .text.empty_after_length_push,"ax",@progbits
	.globl empty_after_length_push
	.type empty_after_length_push,@function
empty_after_length_push:
	ret
	int3
	.size empty_after_length_push, . - empty_after_length_push
.endif

// Inserts a range of bytes into a vector.
.ifndef FROM_C_insert_range_into_vector
	.section .text.insert_range_into_vector,"ax",@progbits
	.globl insert_range_into_vector
	.type insert_range_into_vector,@function
insert_range_into_vector:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12, r8
	mov r8, rsi
	mov r15, rsi
	test r12, r12
	jle .L62213
	mov rbx, rcx
	mov r9, rdx
	mov rsi, rdi
	mov r13, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi + 16]
	mov rcx, rax
	sub rcx, r13
	cmp rcx, r12
	jge .L620ba
	mov qword ptr [rbp - 80], r15
	mov r14, qword ptr [rsi]
	mov rcx, r13
	sub rcx, r14
	add rcx, r12
	js .L62225
	mov qword ptr [rbp - 72], r8
	mov r15, r8
	sub r15, r14
	sub rax, r14
	lea rdx, [rax + rax]
	cmp rdx, rcx
	cmova rcx, rdx
	movabs rdx, 4611686018427387903
	cmp rax, rdx
	movabs rdi, 9223372036854775807
	cmovb rdi, rcx
	test rdi, rdi
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 56], rdi
	je .L6217a
	mov rbx, r9
	call operator_new
	mov r9, rbx
	mov rbx, rax
	jmp .L6217c
.L620ba:
	mov r14, r13
	sub r14, r8
	cmp r14, r12
	jge .L62111
	lea rax, [r9 + r14]
	sub rbx, rax
	je .L620fc
	mov rdi, r13
	mov qword ptr [rbp - 64], rsi
	mov rsi, rax
	mov rdx, rbx
	mov qword ptr [rbp - 72], r8
	mov qword ptr [rbp - 48], r9
	mov qword ptr [rbp - 56], rax
	call memmove
	mov rax, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 64]
.L620fc:
	add rbx, r13
	mov qword ptr [rsi + 8], rbx
	test r14, r14
	jle .L62213
	mov r14, rax
	jmp .L62118
.L62111:
	lea r14, [r9 + r12]
	mov rbx, r13
.L62118:
	add r8, r12
	mov rax, rbx
	sub rax, r12
	mov rcx, rbx
	cmp rax, r13
	jae .L6213b
	mov rcx, rbx
.L6212c:
	mov dl, byte ptr [rax]
	mov byte ptr [rcx], dl
	inc rax
	inc rcx
	cmp rax, r13
	jb .L6212c
.L6213b:
	mov qword ptr [rsi + 8], rcx
	cmp rbx, r8
	je .L6215e
	mov rdx, rbx
	sub rdx, r8
	sub rbx, rdx
	mov rdi, rbx
	mov rsi, r15
	mov rbx, r9
	call memmove
	mov r9, rbx
.L6215e:
	sub r14, r9
	je .L62213
	mov rdi, r15
	mov rsi, r9
	mov rdx, r14
	call memmove
	jmp .L62213
.L6217a:
	xor ebx, ebx
.L6217c:
	lea rdi, [rbx + r15]
	mov qword ptr [rbp - 48], rdi
	mov rsi, r9
	mov rdx, r12
	call memcpy_import
	mov rdx, qword ptr [rbp - 72]
	cmp r14, rdx
	je .L621bf
	mov rsi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
.L621a4:
	mov al, byte ptr [r14 + r15 - 1]
	mov byte ptr [rbx + r15 - 1], al
	dec r15
	jne .L621a4
	mov r14, qword ptr [rcx + 8]
	add r15, rbx
	mov r13, r14
	jmp .L621d1
.L621bf:
	mov r14, r13
	mov rsi, qword ptr [rbp - 48]
	mov r15, rsi
	mov rcx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
.L621d1:
	add rbx, rdi
	add r12, rsi
	sub r14, rdx
	cmp r13, rdx
	je .L621f4
	mov rdi, r12
	mov r13, rcx
	mov rsi, qword ptr [rbp - 80]
	mov rdx, r14
	call memmove
	mov rcx, r13
.L621f4:
	add r12, r14
	mov rdi, qword ptr [rcx]
	mov qword ptr [rcx], r15
	mov qword ptr [rcx + 8], r12
	mov qword ptr [rcx + 16], rbx
	test rdi, rdi
	je .L6220f
	call operator_delete
.L6220f:
	mov r15, qword ptr [rbp - 48]
.L62213:
	mov rax, r15
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L62225:
	mov rdi, rsi
	call throw_vector_length_error_byte
	int3
	.size insert_range_into_vector, . - insert_range_into_vector
.endif

// Replaces the content of a byte vector with a given range.
.ifndef FROM_C_assign_bytes_to_vector
	.section .text.assign_bytes_to_vector,"ax",@progbits
	.globl assign_bytes_to_vector
	.type assign_bytes_to_vector,@function
assign_bytes_to_vector:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, rcx
	mov r14, rdx
	mov r15, rsi
	mov rbx, rdi
	mov r12, qword ptr [rdi]
	mov rax, qword ptr [rdi + 16]
	mov rcx, rax
	sub rcx, r12
	cmp rcx, r13
	jae .L622b8
	test r12, r12
	je .L6227b
	mov qword ptr [rbx + 8], r12
	mov rdi, r12
	call operator_delete
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], 0
	xor eax, eax
.L6227b:
	test r13, r13
	js .L62315
	lea rcx, [rax + rax]
	cmp rcx, r13
	cmova r13, rcx
	movabs rcx, 4611686018427387903
	cmp rax, rcx
	movabs rsi, 9223372036854775807
	cmovb rsi, r13
	mov rdi, rbx
	call initialize_byte_vector
	mov r12, qword ptr [rbx + 8]
	jmp .L622ec
.L622b8:
	mov rax, qword ptr [rbx + 8]
	mov rdx, rax
	sub rdx, r12
	cmp rdx, r13
	jae .L622ec
	lea r13, [r15 + rdx]
	cmp rax, r12
	je .L622df
	mov rdi, r12
	mov rsi, r15
	call memmove
	mov r12, qword ptr [rbx + 8]
.L622df:
	sub r14, r13
	je .L622ff
	mov rdi, r12
	mov rsi, r13
	jmp .L622f7
.L622ec:
	sub r14, r15
	je .L622ff
	mov rdi, r12
	mov rsi, r15
.L622f7:
	mov rdx, r14
	call memmove
.L622ff:
	add r12, r14
	mov qword ptr [rbx + 8], r12
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L62315:
	mov rdi, rbx
	call throw_vector_length_error_byte
	.globl inside_6231d
inside_6231d:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov qword ptr [rbp - 56], rdi
	xor eax, eax
	xor r15d, r15d
	xor r14d, r14d
	xor r13d, r13d
	xor ecx, ecx
	mov qword ptr [rbp - 48], rcx
.L62346:
	mov qword ptr [rbp - 64], rax
	movzx eax, al
	imul eax, eax, 171
	shr eax, 11
	lea ecx, [rax + rax]
	shl eax, 5
	sub eax, ecx
	lea ecx, [r15 - 30]
	cmp r13, 6
	cmovb ecx, r15d
	add ecx, eax
	shl ecx, 16
	add rcx, qword ptr [rbp - 56]
	mov eax, r14d
	and eax, 61440
	lea r12, [rax + rcx]
	add r12, 1984
	clflush byte ptr [r12]
	mfence
	mov edx, 64
	mov rdi, r12
	mov rsi, rbx
	call strncasecmp
	test eax, eax
	je .L623ce
	movups xmm0, xmmword ptr [r12]
	movups xmm1, xmmword ptr [r12 + 16]
	movups xmm2, xmmword ptr [r12 + 32]
	movups xmm3, xmmword ptr [r12 + 48]
	movups xmmword ptr [rbx + 48], xmm3
	movups xmmword ptr [rbx + 32], xmm2
	movups xmmword ptr [rbx + 16], xmm1
	movups xmmword ptr [rbx], xmm0
	mov al, 1
	mov qword ptr [rbp - 48], rax
.L623ce:
	inc r13
	add r14, 28672
	add r15d, 5
	mov rax, qword ptr [rbp - 64]
	add al, 17
	add rbx, 64
	cmp r13, 12
	jne .L62346
	mov rax, qword ptr [rbp - 48]
	and al, 1
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size assign_bytes_to_vector, . - assign_bytes_to_vector
.endif

// Destroys an object holding three vectors.
.ifndef FROM_C_free_three_vectors
	.section .text.free_three_vectors,"ax",@progbits
	.globl free_three_vectors
	.type free_three_vectors,@function
free_three_vectors:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 48]
	test rdi, rdi
	je .L66013
	mov qword ptr [rbx + 56], rdi
	call operator_delete
.L66013:
	mov rdi, qword ptr [rbx + 24]
	test rdi, rdi
	je .L66025
	mov qword ptr [rbx + 32], rdi
	call operator_delete
.L66025:
	mov rdi, qword ptr [rbx]
	test rdi, rdi
	je .L6603c
	mov qword ptr [rbx + 8], rdi
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
.L6603c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size free_three_vectors, . - free_three_vectors
.endif

// Creates a vector of 24-byte entries of a given length.
.ifndef FROM_C_resize_store_entry_vector
	.section .text.resize_store_entry_vector,"ax",@progbits
	.globl resize_store_entry_vector
	.type resize_store_entry_vector,@function
resize_store_entry_vector:
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	test rsi, rsi
	je .L67635
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rsi
	mov rbx, rdi
	call reserve_entry_vector
	mov r15, qword ptr [rbx + 8]
	lea rax, [r14 + 2*r14]
	lea rax, [8*rax - 24]
	movabs rcx, -6148914691236517205
	mul rcx
	shr rdx, 4
	lea r14, [rdx + 2*rdx]
	lea rdx, [8*r14 + 24]
	mov rdi, r15
	xor esi, esi
	call memset
	lea rax, [r15 + 8*r14]
	add rax, 24
	mov qword ptr [rbx + 8], rax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
.L67635:
	ret
	.size resize_store_entry_vector, . - resize_store_entry_vector
.endif

// Passes the vector name on to the error routine.
.ifndef FROM_C_throw_font_vector_error
	.section .text.throw_font_vector_error,"ax",@progbits
	.globl throw_font_vector_error
	.type throw_font_vector_error,@function
throw_font_vector_error:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_font_vector_error, . - throw_font_vector_error
.endif

// Raises the vector length error.
.ifndef FROM_C_throw_entry_vector_length_error
	.section .text.throw_entry_vector_length_error,"ax",@progbits
	.globl throw_entry_vector_length_error
	.type throw_entry_vector_length_error,@function
throw_entry_vector_length_error:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_entry_vector_length_error, . - throw_entry_vector_length_error
.endif

// Allocates room for 8-byte elements.
.ifndef FROM_C_allocate_pointer_vector
	.section .text.allocate_pointer_vector,"ax",@progbits
	.globl allocate_pointer_vector
	.type allocate_pointer_vector,@function
allocate_pointer_vector:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	shr rax, 61
	jne .L680b9
	mov rbx, rsi
	lea rdi, [8*rsi]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L680b9:
	call throw_bad_array_new_length
	.size allocate_pointer_vector, . - allocate_pointer_vector
.endif

// Allocates a vector of 24-byte elements.
.ifndef FROM_C_reserve_entry_vector
	.section .text.reserve_entry_vector,"ax",@progbits
	.globl reserve_entry_vector
	.type reserve_entry_vector,@function
reserve_entry_vector:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	movabs rax, 768614336404564651
	cmp rsi, rax
	jae .L680f9
	lea rdi, [rbx + 16]
	call allocate_store_entries
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	lea rcx, [rdx + 2*rdx]
	lea rax, [rax + 8*rcx]
	mov qword ptr [rbx + 16], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L680f9:
	mov rdi, rbx
	call throw_entry_vector_error
	int3
	.size reserve_entry_vector, . - reserve_entry_vector
.endif

// Passes the vector name to the allocator.
.ifndef FROM_C_throw_entry_vector_error
	.section .text.throw_entry_vector_error,"ax",@progbits
	.globl throw_entry_vector_error
	.type throw_entry_vector_error,@function
throw_entry_vector_error:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_entry_vector_error, . - throw_entry_vector_error
.endif

// Allocates room for 24-byte elements.
.ifndef FROM_C_allocate_store_entries
	.section .text.allocate_store_entries,"ax",@progbits
	.globl allocate_store_entries
	.type allocate_store_entries,@function
allocate_store_entries:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 768614336404564651
	cmp rsi, rax
	jae .L68145
	mov rbx, rsi
	lea rax, [8*rsi]
	lea rdi, [rax + 2*rax]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L68145:
	call throw_bad_array_new_length
	.size allocate_store_entries, . - allocate_store_entries
.endif

// Sorts 24-byte entries by their first value.
.ifndef FROM_C_sort_store_entries
	.section .text.sort_store_entries,"ax",@progbits
	.globl sort_store_entries
	.type sort_store_entries,@function
sort_store_entries:
.L6814a:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov dword ptr [rbp - 68], ecx
	mov r12, rdx
	mov r13, rsi
	mov r15, rdi
.L68167:
	lea rax, [r13 - 24]
	mov qword ptr [rbp - 80], rax
	lea rax, [r13 - 48]
	mov qword ptr [rbp - 128], rax
	lea rax, [r13 - 72]
	mov qword ptr [rbp - 120], rax
	mov rbx, r15
	mov qword ptr [rbp - 88], r13
.L68186:
	mov r15, rbx
	mov rax, r13
	sub rax, rbx
	mov r14, rax
	sar r14, 3
	movabs rcx, -6148914691236517205
	imul r14, rcx
	cmp r14, 5
	jbe .L68492
	cmp rax, 575
	jle .L68643
	test r12, r12
	je .L686d7
	shr r14
	lea rcx, [r14 + 2*r14]
	lea rbx, [r15 + 8*rcx]
	cmp rax, 3073
	jb .L68268
	mov rdi, r15
	mov rsi, rbx
	mov rdx, qword ptr [rbp - 80]
	call sort_three_entries
	lea rdi, [r15 + 24]
	shl r14, 3
	mov r13, r12
	lea r12, [r14 + 2*r14]
	lea r14, [r15 + r12]
	add r14, -24
	mov rsi, r14
	mov rdx, qword ptr [rbp - 128]
	call sort_three_entries
	lea rdi, [r15 + 48]
	add r12, r15
	add r12, 24
	mov rsi, r12
	mov rdx, qword ptr [rbp - 120]
	call sort_three_entries
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	mov r12, r13
	mov r13, qword ptr [rbp - 88]
	call sort_three_entries
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [r15]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rax, qword ptr [rbx + 16]
	mov qword ptr [r15 + 16], rax
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [r15], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbx + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rbx], xmm0
	jmp .L68277
.L68268:
	mov rdi, rbx
	mov rsi, r15
	mov rdx, qword ptr [rbp - 80]
	call sort_three_entries
.L68277:
	dec r12
	mov rax, qword ptr [r15]
	cmp byte ptr [rbp - 68], 0
	jne .L68289
	cmp qword ptr [r15 - 24], rax
	jae .L682d5
.L68289:
	movups xmm0, xmmword ptr [r15 + 8]
	movaps xmmword ptr [rbp - 112], xmm0
	xor edx, edx
.L68294:
	mov rcx, rdx
	add rdx, 24
	cmp qword ptr [r15 + rcx + 24], rax
	jb .L68294
	lea rcx, [r15 + rdx]
	mov rsi, r13
	cmp rdx, 24
	je .L682be
.L682af:
	lea rdx, [rsi - 24]
	cmp qword ptr [rsi - 24], rax
	mov rsi, rdx
	jae .L682af
	jmp .L68300
.L682be:
	mov rsi, r13
.L682c1:
	cmp rcx, rsi
	jae .L682fd
	lea rdx, [rsi - 24]
	cmp qword ptr [rsi - 24], rax
	mov rsi, rdx
	jae .L682c1
	jmp .L68300
.L682d5:
	movups xmm0, xmmword ptr [r15 + 8]
	movaps xmmword ptr [rbp - 112], xmm0
	cmp rax, qword ptr [r13 - 24]
	jae .L683db
	mov rcx, r15
.L682eb:
	lea rbx, [rcx + 24]
	cmp rax, qword ptr [rcx + 24]
	mov rcx, rbx
	jae .L682eb
	jmp .L683f0
.L682fd:
	mov rdx, rsi
.L68300:
	mov rbx, rcx
	cmp rcx, rdx
	jae .L68359
	mov rbx, rcx
	mov rsi, rdx
.L6830e:
	mov rdi, qword ptr [rbx + 16]
	mov qword ptr [rbp - 48], rdi
	movups xmm0, xmmword ptr [rbx]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rdi, qword ptr [rsi + 16]
	mov qword ptr [rbx + 16], rdi
	movups xmm0, xmmword ptr [rsi]
	movups xmmword ptr [rbx], xmm0
	mov rdi, qword ptr [rbp - 48]
	mov qword ptr [rsi + 16], rdi
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rsi], xmm0
.L6833a:
	mov rdi, rbx
	add rbx, 24
	cmp qword ptr [rdi + 24], rax
	jb .L6833a
.L68347:
	mov rdi, rsi
	add rsi, -24
	cmp qword ptr [rdi - 24], rax
	jae .L68347
	cmp rbx, rsi
	jb .L6830e
.L68359:
	lea r14, [rbx - 24]
	cmp r14, r15
	je .L68372
	mov rsi, qword ptr [r14 + 16]
	mov qword ptr [r15 + 16], rsi
	movups xmm0, xmmword ptr [r14]
	movups xmmword ptr [r15], xmm0
.L68372:
	mov qword ptr [rbx - 24], rax
	movaps xmm0, xmmword ptr [rbp - 112]
	movups xmmword ptr [rbx - 16], xmm0
	cmp rcx, rdx
	jb .L683b8
	mov r13, r12
	mov rdi, r15
	mov rsi, r14
	call try_insertion_sort_entries
	mov r12d, eax
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 88]
	call try_insertion_sort_entries
	test al, al
	jne .L6847e
	test r12b, r12b
	mov r12, r13
	mov r13, qword ptr [rbp - 88]
	jne .L68186
.L683b8:
	xor ecx, ecx
	cmp byte ptr [rbp - 68], 0
	setne cl
	mov rdi, r15
	mov rsi, r14
	mov rdx, r12
	call .L6814a
	mov dword ptr [rbp - 68], 0
	jmp .L68186
.L683db:
	lea rcx, [r15 + 24]
.L683df:
	mov rbx, rcx
	cmp rcx, r13
	jae .L683f0
	lea rcx, [rbx + 24]
	cmp rax, qword ptr [rbx]
	jae .L683df
.L683f0:
	mov rcx, r13
	cmp rbx, r13
	jae .L68450
	mov rdx, r13
.L683fb:
	lea rcx, [rdx - 24]
	cmp rax, qword ptr [rdx - 24]
	mov rdx, rcx
	jb .L683fb
	jmp .L68450
.L6840a:
	mov rdx, qword ptr [rbx + 16]
	mov qword ptr [rbp - 48], rdx
	movups xmm0, xmmword ptr [rbx]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rdx, qword ptr [rcx + 16]
	mov qword ptr [rbx + 16], rdx
	movups xmm0, xmmword ptr [rcx]
	movups xmmword ptr [rbx], xmm0
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rcx + 16], rdx
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rcx], xmm0
.L68436:
	mov rdx, rbx
	add rbx, 24
	cmp rax, qword ptr [rdx + 24]
	jae .L68436
.L68443:
	mov rdx, rcx
	add rcx, -24
	cmp rax, qword ptr [rdx - 24]
	jb .L68443
.L68450:
	cmp rbx, rcx
	jb .L6840a
	lea rcx, [rbx - 24]
	cmp rcx, r15
	je .L6846d
	mov rdx, qword ptr [rcx + 16]
	mov qword ptr [r15 + 16], rdx
	movups xmm0, xmmword ptr [rcx]
	movups xmmword ptr [r15], xmm0
.L6846d:
	mov qword ptr [rbx - 24], rax
	movaps xmm0, xmmword ptr [rbp - 112]
	movups xmmword ptr [rbx - 16], xmm0
	jmp .L68186
.L6847e:
	test r12b, r12b
	mov r12, r13
	mov r13, r14
	je .L68167
	jmp .L68960
.L68492:
	lea rax, [rip + jpt_684A0]
	movsxd rcx, dword ptr [rax + 4*r14]
	add rcx, rax
	jmp rcx
	mov rax, qword ptr [r13 - 24]
	cmp rax, qword ptr [r15]
	jae .L68960
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [r15]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rcx, qword ptr [rbp - 80]
	mov rax, qword ptr [rcx + 16]
	mov qword ptr [r15 + 16], rax
	movups xmm0, xmmword ptr [rcx]
	movups xmmword ptr [r15], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rcx + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rcx], xmm0
	jmp .L68960
	lea rsi, [r15 + 24]
	mov rdi, r15
	mov rdx, qword ptr [rbp - 80]
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp sort_three_entries
	lea rbx, [r15 + 24]
	lea r12, [r15 + 48]
	lea r14, [r15 + 72]
	mov rdi, r15
	mov rsi, rbx
	mov rdx, r12
	mov rcx, r14
	call sort_four_entries
	mov rax, qword ptr [r13 - 24]
	cmp rax, qword ptr [r15 + 72]
	jae .L68960
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [r14]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rcx, qword ptr [rbp - 80]
	mov rax, qword ptr [rcx + 16]
	mov qword ptr [r14 + 16], rax
	movups xmm0, xmmword ptr [rcx]
	movups xmmword ptr [r14], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rcx + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rcx], xmm0
	mov rax, qword ptr [r14]
	cmp rax, qword ptr [r12]
	jae .L68960
	mov rax, qword ptr [r12 + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [r12]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [r12 + 16], rax
	movups xmm0, xmmword ptr [r14]
	movups xmmword ptr [r12], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r14 + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [r14], xmm0
	mov rax, qword ptr [r12]
	cmp rax, qword ptr [rbx]
	jae .L68960
	mov rax, qword ptr [rbx + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [rbx]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rax, qword ptr [r12 + 16]
	mov qword ptr [rbx + 16], rax
	movups xmm0, xmmword ptr [r12]
	movups xmmword ptr [rbx], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r12 + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [r12], xmm0
	mov rax, qword ptr [r15 + 24]
	cmp rax, qword ptr [r15]
	jae .L68960
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [r15]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rax, qword ptr [rbx + 16]
	mov qword ptr [r15 + 16], rax
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [r15], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbx + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rbx], xmm0
	jmp .L68960
	lea rsi, [r15 + 24]
	lea rdx, [r15 + 48]
	mov rdi, r15
	mov rcx, qword ptr [rbp - 80]
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp sort_four_entries
.L68643:
	cmp r15, r13
	sete dl
	lea rcx, [r15 + 24]
	cmp rcx, r13
	sete al
	or al, dl
	cmp byte ptr [rbp - 68], 0
	je .L68908
	test al, al
	jne .L68960
	mov eax, 24
	mov rsi, r15
.L6866f:
	mov rdx, rcx
	mov rcx, qword ptr [rsi + 24]
	cmp rcx, qword ptr [rsi]
	jae .L686c2
	movups xmm0, xmmword ptr [rsi + 32]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rdi, rax
.L68686:
	mov rsi, qword ptr [r15 + rdi - 8]
	mov qword ptr [r15 + rdi + 16], rsi
	movups xmm0, xmmword ptr [r15 + rdi - 24]
	movups xmmword ptr [r15 + rdi], xmm0
	cmp rdi, 24
	je .L686b4
	lea rsi, [rdi - 24]
	cmp rcx, qword ptr [r15 + rdi - 48]
	mov rdi, rsi
	jb .L68686
	add rsi, r15
	jmp .L686b7
.L686b4:
	mov rsi, r15
.L686b7:
	mov qword ptr [rsi], rcx
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rsi + 8], xmm0
.L686c2:
	lea rcx, [rdx + 24]
	add rax, 24
	mov rsi, rdx
	cmp rcx, r13
	jne .L6866f
	jmp .L68960
.L686d7:
	cmp r15, r13
	je .L68960
	lea rcx, [r14 - 2]
	shr rcx
	mov rdx, rcx
.L686ea:
	cmp rcx, rdx
	jl .L687b0
	lea r8, [2*rdx + 1]
	lea rsi, [r8 + 2*r8]
	lea rsi, [r15 + 8*rsi]
	lea rdi, [2*rdx + 2]
	cmp rdi, r14
	jge .L6872c
	lea r9, [rsi + 24]
	mov r11, qword ptr [rsi]
	mov r10, qword ptr [rsi + 24]
	cmp r11, r10
	cmova r10, r11
	cmovb rsi, r9
	cmovb r8, rdi
	jmp .L6872f
.L6872c:
	mov r10, qword ptr [rsi]
.L6872f:
	lea rdi, [rdx + 2*rdx]
	lea rdi, [r15 + 8*rdi]
	mov r9, qword ptr [rdi]
	cmp r10, r9
	jb .L687b0
	movups xmm0, xmmword ptr [rdi + 8]
	movaps xmmword ptr [rbp - 64], xmm0
.L68747:
	mov r10, rdi
	mov rdi, rsi
	mov rsi, qword ptr [rsi + 16]
	mov qword ptr [r10 + 16], rsi
	movups xmm0, xmmword ptr [rdi]
	movups xmmword ptr [r10], xmm0
	cmp rcx, r8
	jl .L687a5
	lea r10, [2*r8 + 1]
	lea rsi, [r10 + 2*r10]
	lea rsi, [r15 + 8*rsi]
	lea r8, [2*r8 + 2]
	cmp r8, r14
	jge .L6879a
	lea rbx, [rsi + 24]
	mov r12, qword ptr [rsi]
	mov r11, qword ptr [rsi + 24]
	cmp r12, r11
	cmova r11, r12
	cmovb rsi, rbx
	cmovb r10, r8
	jmp .L6879d
.L6879a:
	mov r11, qword ptr [rsi]
.L6879d:
	mov r8, r10
	cmp r11, r9
	jae .L68747
.L687a5:
	mov qword ptr [rdi], r9
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rdi + 8], xmm0
.L687b0:
	sub rdx, 1
	jae .L686ea
	movabs rcx, -6148914691236517205
	mul rcx
	mov rcx, rdx
	shr rcx, 4
.L687ce:
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [r15]
	movaps xmmword ptr [rbp - 64], xmm0
	lea rax, [rcx - 2]
	shr rax
	mov rdx, r15
	xor r8d, r8d
.L687eb:
	lea r9, [r8 + 2*r8]
	lea rsi, [rdx + 8*r9]
	add rsi, 24
	lea rdi, [2*r8 + 1]
	lea r8, [2*r8 + 2]
	cmp r8, rcx
	jge .L68824
	lea r9, [rdx + 8*r9]
	mov r10, qword ptr [r9 + 24]
	cmp r10, qword ptr [r9 + 48]
	jae .L68824
	add r9, 48
	mov rsi, r9
	mov rdi, r8
.L68824:
	mov r8, qword ptr [rsi + 16]
	mov qword ptr [rdx + 16], r8
	movups xmm0, xmmword ptr [rsi]
	movups xmmword ptr [rdx], xmm0
	mov rdx, rsi
	mov r8, rdi
	cmp rdi, rax
	jle .L687eb
	add r13, -24
	cmp rsi, r13
	je .L688e6
	mov rax, qword ptr [r13 + 16]
	mov qword ptr [rsi + 16], rax
	movups xmm0, xmmword ptr [r13]
	movups xmmword ptr [rsi], xmm0
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [r13], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r13 + 16], rax
	mov rax, rsi
	sub rax, r15
	add rax, 24
	cmp rax, 25
	jl .L688f5
	movabs rdx, -6148914691236517205
	mul rdx
	shr rdx, 4
	add rdx, -2
	shr rdx
	lea rdi, [rdx + 2*rdx]
	mov rax, qword ptr [rsi]
	cmp qword ptr [r15 + 8*rdi], rax
	jae .L688f5
	lea rdi, [r15 + 8*rdi]
	movups xmm0, xmmword ptr [rsi + 8]
	movaps xmmword ptr [rbp - 112], xmm0
.L688ac:
	mov r8, rsi
	mov rsi, rdi
	mov rdi, qword ptr [rdi + 16]
	mov qword ptr [r8 + 16], rdi
	movups xmm0, xmmword ptr [rsi]
	movups xmmword ptr [r8], xmm0
	test rdx, rdx
	je .L688d9
	dec rdx
	shr rdx
	lea rdi, [rdx + 2*rdx]
	lea rdi, [r15 + 8*rdi]
	cmp qword ptr [rdi], rax
	jb .L688ac
.L688d9:
	mov qword ptr [rsi], rax
	movaps xmm0, xmmword ptr [rbp - 112]
	movups xmmword ptr [rsi + 8], xmm0
	jmp .L688f5
.L688e6:
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rsi + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rsi], xmm0
.L688f5:
	lea rax, [rcx - 1]
	cmp rcx, 2
	mov rcx, rax
	jg .L687ce
	jmp .L68960
.L68908:
	test al, al
	jne .L68960
	lea rax, [r15 + 32]
.L68910:
	mov rdx, rcx
	mov rcx, qword ptr [r15 + 24]
	cmp rcx, qword ptr [r15]
	jae .L68950
	movups xmm0, xmmword ptr [r15 + 32]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rsi, rax
.L68928:
	mov rdi, rsi
	mov rsi, qword ptr [rsi - 16]
	mov qword ptr [rdi + 8], rsi
	movups xmm0, xmmword ptr [rdi - 32]
	movups xmmword ptr [rdi - 8], xmm0
	lea rsi, [rdi - 24]
	cmp rcx, qword ptr [rdi - 56]
	jb .L68928
	mov qword ptr [rsi - 8], rcx
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rsi], xmm0
.L68950:
	lea rcx, [rdx + 24]
	add rax, 24
	mov r15, rdx
	cmp rcx, r13
	jne .L68910
.L68960:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sort_store_entries, . - sort_store_entries
.endif

// Puts three 24-byte entries in order.
.ifndef FROM_C_sort_three_entries
	.section .text.sort_three_entries,"ax",@progbits
	.globl sort_three_entries
	.type sort_three_entries,@function
sort_three_entries:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rsi]
	mov rcx, qword ptr [rdx]
	cmp rax, qword ptr [rdi]
	jae .L689a9
	cmp rcx, rax
	jae .L68a18
	mov rax, qword ptr [rdi + 16]
	mov qword ptr [rbp - 16], rax
	movups xmm0, xmmword ptr [rdi]
	movaps xmmword ptr [rbp - 32], xmm0
	mov rax, qword ptr [rdx + 16]
	mov qword ptr [rdi + 16], rax
	movups xmm0, xmmword ptr [rdx]
	movups xmmword ptr [rdi], xmm0
	jmp .L68a69
.L689a9:
	cmp rcx, rax
	jae .L68a78
	mov rax, qword ptr [rsi + 16]
	mov qword ptr [rbp - 16], rax
	movups xmm0, xmmword ptr [rsi]
	movaps xmmword ptr [rbp - 32], xmm0
	mov rax, qword ptr [rdx + 16]
	mov qword ptr [rsi + 16], rax
	movups xmm0, xmmword ptr [rdx]
	movups xmmword ptr [rsi], xmm0
	mov rax, qword ptr [rbp - 16]
	mov qword ptr [rdx + 16], rax
	movaps xmm0, xmmword ptr [rbp - 32]
	movups xmmword ptr [rdx], xmm0
	mov rax, qword ptr [rsi]
	cmp rax, qword ptr [rdi]
	jae .L68a78
	mov rax, qword ptr [rdi + 16]
	mov qword ptr [rbp - 16], rax
	movups xmm0, xmmword ptr [rdi]
	movaps xmmword ptr [rbp - 32], xmm0
	mov rax, qword ptr [rsi + 16]
	mov qword ptr [rdi + 16], rax
	movups xmm0, xmmword ptr [rsi]
	movups xmmword ptr [rdi], xmm0
	mov rax, qword ptr [rbp - 16]
	mov qword ptr [rsi + 16], rax
	movaps xmm0, xmmword ptr [rbp - 32]
	movups xmmword ptr [rsi], xmm0
	jmp .L68a78
.L68a18:
	mov rax, qword ptr [rdi + 16]
	mov qword ptr [rbp - 16], rax
	movups xmm0, xmmword ptr [rdi]
	movaps xmmword ptr [rbp - 32], xmm0
	mov rax, qword ptr [rsi + 16]
	mov qword ptr [rdi + 16], rax
	movups xmm0, xmmword ptr [rsi]
	movups xmmword ptr [rdi], xmm0
	mov rax, qword ptr [rbp - 16]
	mov qword ptr [rsi + 16], rax
	movaps xmm0, xmmword ptr [rbp - 32]
	movups xmmword ptr [rsi], xmm0
	mov rax, qword ptr [rdx]
	cmp rax, qword ptr [rsi]
	jae .L68a78
	mov rax, qword ptr [rsi + 16]
	mov qword ptr [rbp - 16], rax
	movups xmm0, xmmword ptr [rsi]
	movaps xmmword ptr [rbp - 32], xmm0
	mov rax, qword ptr [rdx + 16]
	mov qword ptr [rsi + 16], rax
	movups xmm0, xmmword ptr [rdx]
	movups xmmword ptr [rsi], xmm0
.L68a69:
	mov rax, qword ptr [rbp - 16]
	mov qword ptr [rdx + 16], rax
	movaps xmm0, xmmword ptr [rbp - 32]
	movups xmmword ptr [rdx], xmm0
.L68a78:
	pop rbp
	ret
	.size sort_three_entries, . - sort_three_entries
.endif

// Sorts small or nearly sorted entry ranges and reports success.
.ifndef FROM_C_try_insertion_sort_entries
	.section .text.try_insertion_sort_entries,"ax",@progbits
	.globl try_insertion_sort_entries
	.type try_insertion_sort_entries,@function
try_insertion_sort_entries:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15, rsi
	mov r14, rdi
	mov rcx, rsi
	sub rcx, rdi
	sar rcx, 3
	movabs rax, -6148914691236517205
	imul rax, rcx
	mov bl, 1
	cmp rax, 5
	ja .L68c4c
	lea rcx, [rip + jpt_68AC3]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov rax, qword ptr [r15 - 24]
	cmp rax, qword ptr [r14]
	jae .L68cf6
	add r15, -24
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [r14]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [r14 + 16], rax
	movups xmm0, xmmword ptr [r15]
	movups xmmword ptr [r14], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r15 + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [r15], xmm0
	jmp .L68cf6
	lea rsi, [r14 + 24]
	add r15, -24
	mov rdi, r14
	mov rdx, r15
	call sort_three_entries
	jmp .L68cf6
	lea rsi, [r14 + 24]
	lea r13, [r14 + 48]
	lea r12, [r14 + 72]
	mov rdi, r14
	mov qword ptr [rbp - 72], rsi
	mov rdx, r13
	mov rcx, r12
	call sort_four_entries
	mov rax, qword ptr [r15 - 24]
	cmp rax, qword ptr [r14 + 72]
	jae .L68cf6
	add r15, -24
	mov rax, qword ptr [r12 + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [r12]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [r12 + 16], rax
	movups xmm0, xmmword ptr [r15]
	movups xmmword ptr [r12], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r15 + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [r15], xmm0
	mov rax, qword ptr [r12]
	cmp rax, qword ptr [r13]
	jae .L68cf6
	mov rax, qword ptr [r13 + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [r13]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rax, qword ptr [r12 + 16]
	mov qword ptr [r13 + 16], rax
	movups xmm0, xmmword ptr [r12]
	movups xmmword ptr [r13], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r12 + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [r12], xmm0
	mov rax, qword ptr [r13]
	mov rcx, qword ptr [rbp - 72]
	cmp rax, qword ptr [rcx]
	jae .L68cf6
	mov rax, qword ptr [rcx + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rax, qword ptr [r13 + 16]
	mov qword ptr [rcx + 16], rax
	movups xmm0, xmmword ptr [r13]
	movups xmmword ptr [rcx], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r13 + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [r13], xmm0
	mov rax, qword ptr [r14 + 24]
	cmp rax, qword ptr [r14]
	jae .L68cf6
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [r14]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rax, qword ptr [rcx + 16]
	mov qword ptr [r14 + 16], rax
	movups xmm0, xmmword ptr [rcx]
	movups xmmword ptr [r14], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rcx + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rcx], xmm0
	jmp .L68cf6
.L68c4c:
	lea r12, [r14 + 48]
	lea rsi, [r14 + 24]
	mov rdi, r14
	mov rdx, r12
	call sort_three_entries
	lea rax, [r14 + 72]
	cmp rax, r15
	je .L68cf6
	xor ecx, ecx
	mov edx, 72
.L68c73:
	mov rsi, qword ptr [rax]
	cmp rsi, qword ptr [r12]
	jae .L68cca
	movups xmm0, xmmword ptr [rax + 8]
	movaps xmmword ptr [rbp - 64], xmm0
	mov r8, rdx
.L68c87:
	mov rdi, qword ptr [r14 + r8 - 8]
	mov qword ptr [r14 + r8 + 16], rdi
	movups xmm0, xmmword ptr [r14 + r8 - 24]
	movups xmmword ptr [r14 + r8], xmm0
	cmp r8, 24
	je .L68cb5
	lea rdi, [r8 - 24]
	cmp rsi, qword ptr [r14 + r8 - 48]
	mov r8, rdi
	jb .L68c87
	add rdi, r14
	jmp .L68cb8
.L68cb5:
	mov rdi, r14
.L68cb8:
	mov qword ptr [rdi], rsi
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rdi + 8], xmm0
	inc ecx
	cmp ecx, 8
	je .L68d07
.L68cca:
	mov r12, rax
	lea rsi, [rax + 24]
	add rdx, 24
	mov rax, rsi
	cmp rsi, r15
	jne .L68c73
	jmp .L68cf6
	lea rsi, [r14 + 24]
	lea rdx, [r14 + 48]
	add r15, -24
	mov rdi, r14
	mov rcx, r15
	call sort_four_entries
.L68cf6:
	mov eax, ebx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L68d07:
	add rax, 24
	cmp rax, r15
	sete bl
	jmp .L68cf6
	.size try_insertion_sort_entries, . - try_insertion_sort_entries
.endif

// Puts four 24-byte entries in order.
.ifndef FROM_C_sort_four_entries
	.section .text.sort_four_entries,"ax",@progbits
	.globl sort_four_entries
	.type sort_four_entries,@function
sort_four_entries:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r12, rcx
	mov r15, rdx
	mov rbx, rsi
	mov r14, rdi
	call sort_three_entries
	mov rax, qword ptr [r12]
	cmp rax, qword ptr [r15]
	jae .L68de0
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [r15]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rax, qword ptr [r12 + 16]
	mov qword ptr [r15 + 16], rax
	movups xmm0, xmmword ptr [r12]
	movups xmmword ptr [r15], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r12 + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [r12], xmm0
	mov rax, qword ptr [r15]
	cmp rax, qword ptr [rbx]
	jae .L68de0
	mov rax, qword ptr [rbx + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [rbx]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [rbx + 16], rax
	movups xmm0, xmmword ptr [r15]
	movups xmmword ptr [rbx], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r15 + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [r15], xmm0
	mov rax, qword ptr [rbx]
	cmp rax, qword ptr [r14]
	jae .L68de0
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [r14]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rax, qword ptr [rbx + 16]
	mov qword ptr [r14 + 16], rax
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [r14], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbx + 16], rax
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rbx], xmm0
.L68de0:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size sort_four_entries, . - sort_four_entries
.endif

// Clears some globals and registers an exit handler.
.ifndef FROM_C_initialize_timer_globals
	.section .text.initialize_timer_globals,"ax",@progbits
	.globl initialize_timer_globals
	.type initialize_timer_globals,@function
initialize_timer_globals:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xorps xmm0, xmm0
	movups xmmword ptr [rip + runtime_block_35d368], xmm0
	movups xmmword ptr [rip + runtime_block_35d358], xmm0
	movups xmmword ptr [rip + runtime_block_35d348], xmm0
	movups xmmword ptr [rip + runtime_block_35d338], xmm0
	movups xmmword ptr [rip + runtime_block_35d328], xmm0
	lea rsi, [rip + runtime_block_35d328]
	lea rdi, [rip + free_three_vectors]
	lea rbx, [rip + data_29a780]
	mov rdx, rbx
	call return_zero
	lea r14, [rip + do_nothing_stub_37bf2]
	lea rsi, [rip + runtime_data_35d378]
	mov rdi, r14
	mov rdx, rbx
	call return_zero
	lea rsi, [rip + runtime_data_35d380]
	mov rdi, r14
	mov rdx, rbx
	pop rbx
	pop r14
	pop rbp
	jmp return_zero
	.size initialize_timer_globals, . - initialize_timer_globals
.endif

// Frees a vector's storage.
.ifndef FROM_C_free_vector_storage_first
	.section .text.free_vector_storage_first,"ax",@progbits
	.globl free_vector_storage_first
	.type free_vector_storage_first,@function
free_vector_storage_first:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rdi, qword ptr [rdi]
	test rdi, rdi
	je .L6bd11
	mov qword ptr [rax + 8], rdi
	pop rbp
	jmp operator_delete
.L6bd11:
	pop rbp
	ret
	.size free_vector_storage_first, . - free_vector_storage_first
.endif

// Destroys a tree node if it exists.
.ifndef FROM_C_destroy_string_tree_check
	.section .text.destroy_string_tree_check,"ax",@progbits
	.globl destroy_string_tree_check
	.type destroy_string_tree_check,@function
destroy_string_tree_check:
	test rsi, rsi
	.byte 0x74,0x3c
	.size destroy_string_tree_check, . - destroy_string_tree_check
.endif

// Recursively frees a tree with strings.
.ifndef FROM_C_destroy_string_tree
	.section .text.destroy_string_tree,"ax",@progbits
	.globl destroy_string_tree
	.type destroy_string_tree,@function
destroy_string_tree:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rsi, qword ptr [rsi]
	call destroy_string_tree_check
	mov rsi, qword ptr [rbx + 8]
	mov rdi, r14
	call destroy_string_tree_check
	test byte ptr [rbx + 32], 1
	je .L6bebf
	mov rdi, qword ptr [rbx + 48]
	call operator_delete
.L6bebf:
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp operator_delete
	.size destroy_string_tree, . - destroy_string_tree
.endif

// Does nothing.
.ifndef FROM_C_empty_after_string_tree
	.section .text.empty_after_string_tree,"ax",@progbits
	.globl empty_after_string_tree
	.type empty_after_string_tree,@function
empty_after_string_tree:
	ret
	.size empty_after_string_tree, . - empty_after_string_tree
.endif

// Destroys a tree node if it exists.
.ifndef FROM_C_destroy_vector_tree_check
	.section .text.destroy_vector_tree_check,"ax",@progbits
	.globl destroy_vector_tree_check
	.type destroy_vector_tree_check,@function
destroy_vector_tree_check:
	test rsi, rsi
	.byte 0x74,0x3f
	.size destroy_vector_tree_check, . - destroy_vector_tree_check
.endif

// Recursively frees a tree whose nodes hold vectors.
.ifndef FROM_C_destroy_vector_tree
	.section .text.destroy_vector_tree,"ax",@progbits
	.globl destroy_vector_tree
	.type destroy_vector_tree,@function
destroy_vector_tree:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rsi, qword ptr [rsi]
	call destroy_vector_tree_check
	mov rsi, qword ptr [rbx + 8]
	mov rdi, r14
	call destroy_vector_tree_check
	mov rdi, qword ptr [rbx + 40]
	test rdi, rdi
	je .L6bf04
	mov qword ptr [rbx + 48], rdi
	call operator_delete
.L6bf04:
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp operator_delete
	.size destroy_vector_tree, . - destroy_vector_tree
.endif

// Does nothing.
.ifndef FROM_C_empty_after_vector_tree
	.section .text.empty_after_vector_tree,"ax",@progbits
	.globl empty_after_vector_tree
	.type empty_after_vector_tree,@function
empty_after_vector_tree:
	ret
	int3
	.size empty_after_vector_tree, . - empty_after_vector_tree
.endif

// Destroys a tree node if it exists.
.ifndef FROM_C_destroy_object_tree_check
	.section .text.destroy_object_tree_check,"ax",@progbits
	.globl destroy_object_tree_check
	.type destroy_object_tree_check,@function
destroy_object_tree_check:
	test rsi, rsi
	.byte 0x74,0x36
	.size destroy_object_tree_check, . - destroy_object_tree_check
.endif

// Recursively frees a tree whose nodes hold objects.
.ifndef FROM_C_destroy_object_tree
	.section .text.destroy_object_tree,"ax",@progbits
	.globl destroy_object_tree
	.type destroy_object_tree,@function
destroy_object_tree:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rsi, qword ptr [rsi]
	call destroy_object_tree_check
	mov rsi, qword ptr [rbx + 8]
	mov rdi, r14
	call destroy_object_tree_check
	lea rdi, [rbx + 32]
	call destroy_shape_record
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp operator_delete
	.size destroy_object_tree, . - destroy_object_tree
.endif

// Does nothing.
.ifndef FROM_C_empty_after_object_tree
	.section .text.empty_after_object_tree,"ax",@progbits
	.globl empty_after_object_tree
	.type empty_after_object_tree,@function
empty_after_object_tree:
	ret
	.size empty_after_object_tree, . - empty_after_object_tree
.endif

// Raises the vector length error.
.ifndef FROM_C_throw_font_index_vector_error
	.section .text.throw_font_index_vector_error,"ax",@progbits
	.globl throw_font_index_vector_error
	.type throw_font_index_vector_error,@function
throw_font_index_vector_error:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_font_index_vector_error, . - throw_font_index_vector_error
.endif

// Allocates room for 4-byte elements.
.ifndef FROM_C_allocate_integer_vector
	.section .text.allocate_integer_vector,"ax",@progbits
	.globl allocate_integer_vector
	.type allocate_integer_vector,@function
allocate_integer_vector:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	shr rax, 62
	jne .L6c8d1
	mov rbx, rsi
	lea rdi, [4*rsi]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L6c8d1:
	call throw_bad_array_new_length
	push rbp
	mov rbp, rsp
	mov rcx, rdx
	mov edx, esi
	mov esi, edi
	lea rdi, [rip + block_366490]
	pop rbp
	jmp inside_4821e
	mov rcx, rdx
	test rdx, rdx
	.byte 0x74,0x16
	.size allocate_integer_vector, . - allocate_integer_vector
.endif

// Recursively frees a tree of strings.
.ifndef FROM_C_destroy_name_tree
	.section .text.destroy_name_tree,"ax",@progbits
	.globl destroy_name_tree
	.type destroy_name_tree,@function
destroy_name_tree:
.L6ec80:
	test rdi, rdi
	je .L6ecbc
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	call .L6ec80
	mov rdi, qword ptr [rbx + 8]
	call .L6ec80
	test byte ptr [rbx + 32], 1
	je .L6ecae
	mov rdi, qword ptr [rbx + 48]
	call operator_delete
.L6ecae:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
.L6ecbc:
	ret
	.size destroy_name_tree, . - destroy_name_tree
.endif

// Builds a string object from a character range.
.ifndef FROM_C_construct_string_from_range
	.section .text.construct_string_from_range,"ax",@progbits
	.globl construct_string_from_range
	.type construct_string_from_range,@function
construct_string_from_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	cmp rcx, -8
	jae .L6ed75
	mov r12, rcx
	mov r14, rdx
	mov r15, rsi
	cmp rcx, 22
	ja .L6ed40
	add r12b, r12b
	mov byte ptr [rbx], r12b
	jmp .L6ed85
.L6ed40:
	mov rax, r12
	or rax, 7
	lea rcx, [rax + 1]
	cmp rax, 23
	mov r13d, 26
	cmovne r13, rcx
	mov rdi, r13
	call operator_new
	mov qword ptr [rbx + 16], rax
	or r13, 1
	mov qword ptr [rbx], r13
	mov qword ptr [rbx + 8], r12
	mov rbx, rax
	jmp .L6ed88
.L6ed75:
	mov rdi, rbx
	call basic_string_append
.L6ed7d:
	mov al, byte ptr [r15]
	mov byte ptr [rbx], al
	inc r15
.L6ed85:
	inc rbx
.L6ed88:
	cmp r15, r14
	jne .L6ed7d
	mov byte ptr [rbx], 0
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size construct_string_from_range, . - construct_string_from_range
.endif

// Creates a vector of 24-byte elements of a given length.
.ifndef FROM_C_create_string_vector
	.section .text.create_string_vector,"ax",@progbits
	.globl create_string_vector
	.type create_string_vector,@function
create_string_vector:
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	test rsi, rsi
	je .L6ee15
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rsi
	mov rbx, rdi
	call reserve_string_vector
	mov r15, qword ptr [rbx + 8]
	lea rax, [r14 + 2*r14]
	lea rax, [8*rax - 24]
	movabs rcx, -6148914691236517205
	mul rcx
	shr rdx, 4
	lea r14, [rdx + 2*rdx]
	lea rdx, [8*r14 + 24]
	mov rdi, r15
	xor esi, esi
	call memset
	lea rax, [r15 + 8*r14]
	add rax, 24
	mov qword ptr [rbx + 8], rax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
.L6ee15:
	ret
	.size create_string_vector, . - create_string_vector
.endif

// Grows or shrinks a vector of 24-byte elements.
.ifndef FROM_C_resize_string_vector
	.section .text.resize_string_vector,"ax",@progbits
	.globl resize_string_vector
	.type resize_string_vector,@function
resize_string_vector:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rdi]
	mov rax, qword ptr [rdi + 8]
	sub rax, rcx
	sar rax, 3
	movabs rdx, -6148914691236517205
	imul rdx, rax
	mov rax, rsi
	sub rax, rdx
	jbe .L6ee47
	mov rsi, rax
	pop rbp
	jmp inside_6eee4
.L6ee47:
	jae .L6ee55
	lea rax, [rsi + 2*rsi]
	lea rax, [rcx + 8*rax]
	mov qword ptr [rdi + 8], rax
.L6ee55:
	pop rbp
	ret
	int3
	.size resize_string_vector, . - resize_string_vector
.endif

// Allocates a vector of 24-byte elements.
.ifndef FROM_C_reserve_string_vector
	.section .text.reserve_string_vector,"ax",@progbits
	.globl reserve_string_vector
	.type reserve_string_vector,@function
reserve_string_vector:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	movabs rax, 768614336404564651
	cmp rsi, rax
	jae .L6ee93
	lea rdi, [rbx + 16]
	call append_default_strings
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	lea rcx, [rdx + 2*rdx]
	lea rax, [rax + 8*rcx]
	mov qword ptr [rbx + 16], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L6ee93:
	mov rdi, rbx
	call throw_string_vector_error
	int3
	.size reserve_string_vector, . - reserve_string_vector
.endif

// Raises the vector length error.
.ifndef FROM_C_throw_string_vector_error
	.section .text.throw_string_vector_error,"ax",@progbits
	.globl throw_string_vector_error
	.type throw_string_vector_error,@function
throw_string_vector_error:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_string_vector_error, . - throw_string_vector_error
.endif

// Adds empty elements to the vector, growing if needed.
.ifndef FROM_C_append_default_strings
	.section .text.append_default_strings,"ax",@progbits
	.globl append_default_strings
	.type append_default_strings,@function
append_default_strings:
.L6eeac:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 768614336404564651
	cmp rsi, rax
	jae .L6eedf
	mov rbx, rsi
	lea rax, [8*rsi]
	lea rdi, [rax + 2*rax]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L6eedf:
	call throw_bad_array_new_length
	.globl inside_6eee4
inside_6eee4:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rsi
	mov rbx, rdi
	mov r14, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi + 16]
	mov rcx, rax
	sub rcx, r14
	sar rcx, 3
	movabs r12, -6148914691236517205
	imul rcx, r12
	cmp rcx, rsi
	jae .L6ef79
	movabs rsi, 768614336404564650
	mov rdx, qword ptr [rbx]
	sub r14, rdx
	sar r14, 3
	imul r14, r12
	lea rcx, [r14 + r15]
	cmp rcx, rsi
	ja .L6f05f
	sub rax, rdx
	sar rax, 3
	imul rax, r12
	lea rdx, [rax + rax]
	cmp rdx, rcx
	cmova rcx, rdx
	movabs rdx, 384307168202282325
	cmp rax, rdx
	cmovb rsi, rcx
	test rsi, rsi
	je .L6efb8
	lea rdi, [rbx + 16]
	call .L6eeac
	jmp .L6efbc
.L6ef79:
	test r15, r15
	je .L6efaf
	lea rax, [r15 + 2*r15]
	lea rax, [8*rax - 24]
	mul r12
	shr rdx, 4
	lea r15, [rdx + 2*rdx]
	lea rdx, [8*r15 + 24]
	mov rdi, r14
	xor esi, esi
	call memset
	lea r14, [r14 + 8*r15]
	add r14, 24
.L6efaf:
	mov qword ptr [rbx + 8], r14
	jmp .L6f050
.L6efb8:
	xor eax, eax
	xor edx, edx
.L6efbc:
	lea rcx, [r14 + 2*r14]
	lea r14, [rax + 8*rcx]
	lea rcx, [rdx + 2*rdx]
	lea r13, [rax + 8*rcx]
	lea rax, [r15 + 2*r15]
	lea rax, [8*rax - 24]
	mul r12
	shr rdx, 4
	lea r15, [rdx + 2*rdx]
	lea rdx, [8*r15 + 24]
	mov rdi, r14
	xor esi, esi
	call memset
	lea rax, [r14 + 8*r15]
	add rax, 24
	mov rcx, qword ptr [rbx]
	mov rdi, qword ptr [rbx + 8]
	cmp rdi, rcx
	je .L6f02d
.L6f009:
	mov rdx, qword ptr [rdi - 8]
	mov qword ptr [r14 - 8], rdx
	movups xmm0, xmmword ptr [rdi - 24]
	lea rdx, [rdi - 24]
	movups xmmword ptr [r14 - 24], xmm0
	add r14, -24
	mov rdi, rdx
	cmp rdx, rcx
	jne .L6f009
	mov rdi, qword ptr [rbx]
.L6f02d:
	mov qword ptr [rbx], r14
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 16], r13
	test rdi, rdi
	je .L6f050
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L6f050:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6f05f:
	mov rdi, rbx
	call throw_string_vector_error
	.globl inside_6f067
inside_6f067:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, rdi
	movzx eax, byte ptr [rip + block_366680]
	test al, 1
	je .L6f084
	mov rcx, qword ptr [rip + data_366688]
	jmp .L6f088
.L6f084:
	mov ecx, eax
	shr ecx
.L6f088:
	test rcx, rcx
	je .L6f09a
	test al, 1
	je .L6f09e
	mov rdi, qword ptr [rip + long_366690]
	jmp .L6f0a5
.L6f09a:
	xor eax, eax
	pop rbp
	ret
.L6f09e:
	lea rdi, [rip + data_366681]
.L6f0a5:
	pop rbp
	jmp copy_text_to_buffer
	xor eax, eax
	lea rcx, [rip + data_366580]
	xorps xmm0, xmm0
.L6f0b7:
	movaps xmmword ptr [rax + rcx], xmm0
	mov qword ptr [rax + rcx + 16], 0
	add rax, 32
	cmp rax, 256
	jne .L6f0b7
	.size append_default_strings, . - append_default_strings
.endif

// Clears a static vector and registers cleanup.
.ifndef FROM_C_initialize_catalog_globals
	.section .text.initialize_catalog_globals,"ax",@progbits
	.globl initialize_catalog_globals
	.type initialize_catalog_globals,@function
initialize_catalog_globals:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdi, [rip + destroy_static_name_strings]
	lea rbx, [rip + data_29a780]
	xor esi, esi
	mov rdx, rbx
	call return_zero
	xorps xmm0, xmm0
	movups xmmword ptr [rip + block_366680], xmm0
	mov qword ptr [rip + long_366690], 0
	lea rsi, [rip + block_366680]
	lea rdi, [rip + inside_36e46]
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp return_zero
	.size initialize_catalog_globals, . - initialize_catalog_globals
.endif

// Frees a vector held inside an object.
.ifndef FROM_C_free_vector_at_offset_first
	.section .text.free_vector_at_offset_first,"ax",@progbits
	.globl free_vector_at_offset_first
	.type free_vector_at_offset_first,@function
free_vector_at_offset_first:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rdi, qword ptr [rdi + 24]
	test rdi, rdi
	je .L7697a
	mov qword ptr [rax + 32], rdi
	pop rbp
	jmp operator_delete
.L7697a:
	pop rbp
	ret
	.size free_vector_at_offset_first, . - free_vector_at_offset_first
.endif

// Clears a static vector and registers cleanup.
.ifndef FROM_C_initialize_capture_globals
	.section .text.initialize_capture_globals,"ax",@progbits
	.globl initialize_capture_globals
	.type initialize_capture_globals,@function
initialize_capture_globals:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	movups xmmword ptr [rip + block_367ae8], xmm0
	mov qword ptr [rip + long_367af8], 0
	lea rsi, [rip + long_367ad0]
	lea rdi, [rip + free_vector_at_offset_first]
	lea rdx, [rip + data_29a780]
	pop rbp
	jmp return_zero
	.size initialize_capture_globals, . - initialize_capture_globals
.endif

// Frees a vector held inside an object.
.ifndef FROM_C_free_vector_at_offset_second
	.section .text.free_vector_at_offset_second,"ax",@progbits
	.globl free_vector_at_offset_second
	.type free_vector_at_offset_second,@function
free_vector_at_offset_second:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rdi, qword ptr [rdi + 24]
	test rdi, rdi
	je .L7fd34
	mov qword ptr [rax + 32], rdi
	pop rbp
	jmp operator_delete
.L7fd34:
	pop rbp
	ret
	.size free_vector_at_offset_second, . - free_vector_at_offset_second
.endif

// Frees the nodes and buckets of a hash map.
.ifndef FROM_C_destroy_picture_hash_map
	.section .text.destroy_picture_hash_map,"ax",@progbits
	.globl destroy_picture_hash_map
	.type destroy_picture_hash_map,@function
destroy_picture_hash_map:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.globl inside_82e74
inside_82e74:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 16]
	test rdi, rdi
	je .L82e97
.L82e87:
	mov r14, qword ptr [rdi]
	call operator_delete
	mov rdi, r14
	test r14, r14
	jne .L82e87
.L82e97:
	mov rdi, qword ptr [rbx]
	mov qword ptr [rbx], 0
	test rdi, rdi
	je .L82eaf
	pop rbx
	pop r14
	pop rbp
	jmp operator_delete
.L82eaf:
	pop rbx
	pop r14
	pop rbp
	ret
	.size destroy_picture_hash_map, . - destroy_picture_hash_map
.endif

// Looks up a number in a hash map.
.ifndef FROM_C_find_picture_map_node
	.section .text.find_picture_map_node,"ax",@progbits
	.globl find_picture_map_node
	.type find_picture_map_node,@function
find_picture_map_node:
	mov r8, qword ptr [rdi + 8]
	test r8, r8
	je .L82f2b
	movsxd rcx, dword ptr [rsi]
	mov rax, r8
	shr rax
	movabs rdx, 6148914691236517205
	and rdx, rax
	mov rax, r8
	sub rax, rdx
	movabs rdx, 3689348814741910323
	mov rsi, rax
	and rsi, rdx
	shr rax, 2
	and rax, rdx
	add rax, rsi
	mov rdx, rax
	shr rdx, 4
	add rdx, rax
	movabs rax, 1085102592571150095
	and rax, rdx
	movabs r9, 72340172838076673
	imul r9, rax
	shr r9, 56
	cmp r9, 1
	ja .L82f2f
	lea rsi, [r8 - 1]
	and rsi, rcx
	.byte 0xeb,0x17
.L82f2b:
	xor edi, edi
	.byte 0xeb,0x67
.L82f2f:
	mov rsi, rcx
	cmp r8, rcx
	.byte 0x77,0x0b
	mov rax, rcx
	xor edx, edx
	div r8
	mov rsi, rdx
	.size find_picture_map_node, . - find_picture_map_node
.endif

// Unsure: walks one hash bucket and returns the node whose key matches.
.ifndef FROM_C_find_hash_table_node
	.section .text.find_hash_table_node,"ax",@progbits
	.globl find_hash_table_node
	.type find_hash_table_node,@function
find_hash_table_node:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi]
	mov rax, qword ptr [rax + 8*rsi]
	test rax, rax
	je .L82f93
	mov rdi, qword ptr [rax]
	test rdi, rdi
	je .L82f93
	lea r10, [r8 - 1]
.L82f5e:
	mov rax, qword ptr [rdi + 8]
	cmp rax, rcx
	jne .L82f6e
	cmp dword ptr [rdi + 16], ecx
	jne .L82f8b
	jmp .L82f95
.L82f6e:
	cmp r9d, 1
	ja .L82f79
	and rax, r10
	jmp .L82f86
.L82f79:
	cmp rax, r8
	jb .L82f86
	xor edx, edx
	div r8
	mov rax, rdx
.L82f86:
	cmp rax, rsi
	jne .L82f93
.L82f8b:
	mov rdi, qword ptr [rdi]
	test rdi, rdi
	jne .L82f5e
.L82f93:
	xor edi, edi
.L82f95:
	pop rbp
	.globl inside_82f96
inside_82f96:
	mov rax, rdi
	ret
	.size find_hash_table_node, . - find_hash_table_node
.endif

// Unsure: inserts a key into a hash table if missing and returns the node and an inserted flag.
.ifndef FROM_C_insert_unique_hash_entry
	.section .text.insert_unique_hash_entry,"ax",@progbits
	.globl insert_unique_hash_entry
	.type insert_unique_hash_entry,@function
insert_unique_hash_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	movsxd r12, dword ptr [rdx]
	mov rbx, qword ptr [rsi + 8]
	test rbx, rbx
	mov qword ptr [rbp - 56], rdi
	je .L83026
	mov rax, rbx
	shr rax
	movabs rcx, 6148914691236517205
	and rcx, rax
	mov rax, rbx
	sub rax, rcx
	movabs rcx, 3689348814741910323
	mov rdx, rax
	and rdx, rcx
	shr rax, 2
	and rax, rcx
	add rax, rdx
	mov rcx, rax
	shr rcx, 4
	add rcx, rax
	movabs rax, 1085102592571150095
	and rax, rcx
	movabs rcx, 72340172838076673
	imul rcx, rax
	shr rcx, 56
	cmp rcx, 1
	ja .L8302e
	lea r9, [rbx - 1]
	and r9, r12
	jmp .L83041
.L83026:
	mov r13, rsi
	mov r14, r8
	jmp .L8309b
.L8302e:
	mov r9, r12
	cmp rbx, r12
	ja .L83041
	mov rax, r12
	xor edx, edx
	div rbx
	mov r9, rdx
.L83041:
	mov rax, qword ptr [rsi]
	mov rax, qword ptr [rax + 8*r9]
	test rax, rax
	mov qword ptr [rbp - 48], r9
	je .L83095
	mov r15, qword ptr [rax]
	test r15, r15
	je .L83095
	lea rdi, [rbx - 1]
.L8305d:
	mov rax, qword ptr [r15 + 8]
	cmp rax, r12
	jne .L83071
	cmp dword ptr [r15 + 16], r12d
	jne .L8308d
	jmp .L83214
.L83071:
	cmp ecx, 1
	ja .L8307b
	and rax, rdi
	jmp .L83088
.L8307b:
	cmp rax, rbx
	jb .L83088
	xor edx, edx
	div rbx
	mov rax, rdx
.L83088:
	cmp rax, r9
	jne .L83095
.L8308d:
	mov r15, qword ptr [r15]
	test r15, r15
	jne .L8305d
.L83095:
	mov r13, rsi
	mov r14, r8
.L8309b:
	mov edi, 24
	call operator_new
	mov r15, rax
	mov qword ptr [rax], 0
	mov qword ptr [rax + 8], r12
	mov rax, qword ptr [r14]
	mov eax, dword ptr [rax]
	mov dword ptr [r15 + 16], eax
	mov dword ptr [r15 + 20], 0
	mov rax, qword ptr [r13 + 24]
	inc rax
	js .L830d4
	cvtsi2ss xmm0, rax
	jmp .L830e9
.L830d4:
	mov rcx, rax
	shr rcx
	and eax, 1
	or rax, rcx
	cvtsi2ss xmm0, rax
	addss xmm0, xmm0
.L830e9:
	mov rcx, rbx
	shr rcx
	mov eax, ebx
	and eax, 1
	or rax, rcx
	test rbx, rbx
	mov rdx, qword ptr [rbp - 48]
	js .L83107
	cvtsi2ss xmm2, rbx
	jmp .L83110
.L83107:
	cvtsi2ss xmm2, rax
	addss xmm2, xmm2
.L83110:
	movss xmm1, dword ptr [r13 + 32]
	je .L83121
	mulss xmm2, xmm1
	ucomiss xmm0, xmm2
	jbe .L8319b
.L83121:
	lea rcx, [rbx + rbx]
	mov eax, 1
	cmp rbx, 3
	jb .L8313c
	lea rdx, [rbx - 1]
	xor eax, eax
	test rbx, rdx
	setne al
.L8313c:
	or rax, rcx
	divss xmm0, xmm1
	roundss xmm0, xmm0, 10
	cvttss2si rcx, xmm0
	mov rdx, rcx
	sar rdx, 63
	subss xmm0, dword ptr [rip + int_16c770]
	cvttss2si rsi, xmm0
	and rsi, rdx
	or rsi, rcx
	cmp rax, rsi
	cmova rsi, rax
	mov rdi, r13
	call rehash_hash_table
	mov rbx, qword ptr [r13 + 8]
	lea rdx, [rbx - 1]
	test rbx, rdx
	jne .L83189
	and rdx, r12
	jmp .L8319b
.L83189:
	cmp rbx, r12
	jbe .L83193
	mov rdx, r12
	jmp .L8319b
.L83193:
	mov rax, r12
	xor edx, edx
	div rbx
.L8319b:
	mov rcx, qword ptr [r13]
	mov rax, qword ptr [rcx + 8*rdx]
	test rax, rax
	je .L831b0
	mov rcx, qword ptr [rax]
	mov qword ptr [r15], rcx
	jmp .L831f2
.L831b0:
	lea rax, [r13 + 16]
	mov rsi, qword ptr [r13 + 16]
	mov qword ptr [r15], rsi
	mov qword ptr [r13 + 16], r15
	mov qword ptr [rcx + 8*rdx], rax
	mov rax, qword ptr [r15]
	test rax, rax
	je .L831f5
	mov rax, qword ptr [rax + 8]
	lea rcx, [rbx - 1]
	test rbx, rcx
	jne .L831dd
	and rax, rcx
	jmp .L831ea
.L831dd:
	cmp rax, rbx
	jb .L831ea
	xor edx, edx
	div rbx
	mov rax, rdx
.L831ea:
	shl rax, 3
	add rax, qword ptr [r13]
.L831f2:
	mov qword ptr [rax], r15
.L831f5:
	inc qword ptr [r13 + 24]
	mov cl, 1
.L831fb:
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rax], r15
	mov byte ptr [rax + 8], cl
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L83214:
	xor ecx, ecx
	jmp .L831fb
	.size insert_unique_hash_entry, . - insert_unique_hash_entry
.endif

// Changes a hash table's bucket count and relinks every node.
.ifndef FROM_C_rehash_hash_table
	.section .text.rehash_hash_table,"ax",@progbits
	.globl rehash_hash_table
	.type rehash_hash_table,@function
rehash_hash_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov r14d, 2
	cmp rsi, 1
	je .L8324a
	lea rax, [rsi - 1]
	test rsi, rax
	jne .L8323f
	mov r14, rsi
	jmp .L8324a
.L8323f:
	mov rdi, rsi
	call next_prime_number
	mov r14, rax
.L8324a:
	mov r15, qword ptr [rbx + 8]
	cmp r14, r15
	jbe .L83268
.L83253:
	mov rdi, rbx
	mov rsi, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp .L83368
.L83268:
	jae .L8335c
	mov rax, qword ptr [rbx + 24]
	test rax, rax
	js .L8327e
	cvtsi2ss xmm0, rax
	jmp .L83293
.L8327e:
	mov rcx, rax
	shr rcx
	and eax, 1
	or rax, rcx
	cvtsi2ss xmm0, rax
	addss xmm0, xmm0
.L83293:
	divss xmm0, dword ptr [rbx + 32]
	roundss xmm0, xmm0, 10
	cvttss2si rax, xmm0
	mov rcx, rax
	subss xmm0, dword ptr [rip + int_16c770]
	cvttss2si rdi, xmm0
	sar rcx, 63
	and rdi, rcx
	or rdi, rax
	cmp r15, 3
	jb .L83347
	mov rax, r15
	shr rax
	movabs rcx, 6148914691236517205
	and rcx, rax
	mov rax, r15
	sub rax, rcx
	movabs rcx, 3689348814741910323
	mov rdx, rax
	shr rdx, 2
	and rax, rcx
	and rdx, rcx
	add rdx, rax
	mov rax, rdx
	shr rax, 4
	add rax, rdx
	movabs rcx, 1085102592571150095
	and rcx, rax
	movabs rax, 72340172838076673
	imul rax, rcx
	shr rax, 56
	cmp eax, 1
	ja .L83347
	lea rax, [rdi - 1]
	bsr rcx, rax
	xor ecx, 63
	neg cl
	mov eax, 1
	shl rax, cl
	cmp rdi, 2
	cmovb rax, rdi
	jmp .L8334c
.L83347:
	call next_prime_number
.L8334c:
	cmp r14, rax
	cmovbe r14, rax
	cmp r14, r15
	jb .L83253
.L8335c:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
.L83368:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	test rsi, rsi
	je .L83441
	mov r14, rsi
	mov rax, rsi
	shr rax, 61
	jne .L834ed
	lea rdi, [8*r14]
	call operator_new
	mov rdi, qword ptr [rbx]
	mov qword ptr [rbx], rax
	test rdi, rdi
	je .L833a8
	call operator_delete
.L833a8:
	mov qword ptr [rbx + 8], r14
	xor eax, eax
.L833ae:
	mov rcx, qword ptr [rbx]
	mov qword ptr [rcx + 8*rax], 0
	inc rax
	cmp r14, rax
	jne .L833ae
	mov rsi, qword ptr [rbx + 16]
	test rsi, rsi
	je .L834e8
	lea r8, [rbx + 16]
	mov rcx, qword ptr [rsi + 8]
	mov rax, r14
	shr rax
	movabs rdx, 6148914691236517205
	and rdx, rax
	mov rax, r14
	sub rax, rdx
	movabs rdx, 3689348814741910323
	mov rdi, rax
	and rdi, rdx
	shr rax, 2
	and rax, rdx
	add rax, rdi
	mov rdx, rax
	shr rdx, 4
	add rdx, rax
	movabs rax, 1085102592571150095
	and rax, rdx
	movabs rdi, 72340172838076673
	imul rdi, rax
	shr rdi, 56
	cmp rdi, 1
	ja .L83462
	lea rax, [r14 - 1]
	and rcx, rax
	jmp .L83472
.L83441:
	mov rdi, qword ptr [rbx]
	mov qword ptr [rbx], 0
	test rdi, rdi
	je .L83455
	call operator_delete
.L83455:
	mov qword ptr [rbx + 8], 0
	jmp .L834e8
.L83462:
	cmp rcx, r14
	jb .L83472
	mov rax, rcx
	xor edx, edx
	div r14
	mov rcx, rdx
.L83472:
	mov rax, qword ptr [rbx]
	mov qword ptr [rax + 8*rcx], r8
	mov r8, qword ptr [rsi]
	test r8, r8
	je .L834e8
	lea r9, [r14 - 1]
.L83485:
	mov rax, qword ptr [r8 + 8]
	cmp edi, 1
	ja .L83493
	and rax, r9
	jmp .L834a0
.L83493:
	cmp rax, r14
	jb .L834a0
	xor edx, edx
	div r14
	mov rax, rdx
.L834a0:
	cmp rax, rcx
	je .L834cf
	mov rdx, qword ptr [rbx]
	cmp qword ptr [rdx + 8*rax], 0
	je .L834e2
	mov rdx, qword ptr [r8]
	mov qword ptr [rsi], rdx
	mov rdx, qword ptr [rbx]
	mov rdx, qword ptr [rdx + 8*rax]
	mov rdx, qword ptr [rdx]
	mov qword ptr [r8], rdx
	mov rdx, qword ptr [rbx]
	mov rax, qword ptr [rdx + 8*rax]
	mov qword ptr [rax], r8
	mov r8, rsi
.L834cf:
	mov rax, rcx
.L834d2:
	mov rsi, r8
	mov r8, qword ptr [r8]
	mov rcx, rax
	test r8, r8
	jne .L83485
	jmp .L834e8
.L834e2:
	mov qword ptr [rdx + 8*rax], rsi
	jmp .L834d2
.L834e8:
	pop rbx
	pop r14
	pop rbp
	ret
.L834ed:
	call throw_bad_array_new_length
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xorps xmm0, xmm0
	movups xmmword ptr [rip + block_383b90], xmm0
	xor r15d, r15d
	mov qword ptr [rip + long_383ba0], r15
	lea rsi, [rip + block_383b90]
	lea rdi, [rip + destroy_picture_pointer_vector]
	lea rbx, [rip + data_29a780]
	mov rdx, rbx
	call return_zero
	xorps xmm0, xmm0
	movups xmmword ptr [rip + block_383ba8], xmm0
	movups xmmword ptr [rip + runtime_data_383bb8], xmm0
	movups xmmword ptr [rip + block_383bc8], xmm0
	lea rsi, [rip + block_383ba8]
	lea rdi, [rip + free_vector_at_offset_second]
	mov rdx, rbx
	call return_zero
	xorps xmm0, xmm0
	movups xmmword ptr [rip + block_383bd8], xmm0
	mov qword ptr [rip + long_383be8], r15
	lea rsi, [rip + block_383bd8]
	lea r14, [rip + inside_36e46]
	mov rdi, r14
	mov rdx, rbx
	call return_zero
	xorps xmm0, xmm0
	movups xmmword ptr [rip + block_383bf0], xmm0
	mov qword ptr [rip + long_383c00], r15
	lea rsi, [rip + block_383bf0]
	mov rdi, r14
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp return_zero
	.size rehash_hash_table, . - rehash_hash_table
.endif

// Returns true.
.ifndef FROM_C_return_true_stub
	.section .text.return_true_stub,"ax",@progbits
	.globl return_true_stub
	.type return_true_stub,@function
return_true_stub:
.if GAME_VERSION == 1002
	push rbp
	mov rbp, rsp
	mov al, 1
	pop rbp
	ret
	lea rax, [rip + list_script_function_entries]
	jmp inside_434d7
	lea rax, [rip + forward_script_function_query]
	jmp inside_434d7
	lea rax, [rip + call_game_script_function]
	jmp inside_434d7
	lea rax, [rip + invoke_native_in_script]
	jmp inside_434d7
.else
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rsi, [rip + data_164afe_v3]
	call strcmp
	test eax, eax
	je .Lv3_867a3
	lea rsi, [rip + data_162344_v3]
	mov rdi, rbx
	call strcmp
	test eax, eax
	sete al
	jmp .Lv3_867a5
.Lv3_867a3:
	mov al, 1
.Lv3_867a5:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	lea rax, [rip + list_script_function_entries]
	jmp inside_434d7
	lea rax, [rip + forward_script_function_query]
	jmp inside_434d7
	lea rax, [rip + call_game_script_function]
	jmp inside_434d7
	lea rax, [rip + invoke_native_in_script]
	jmp inside_434d7
.endif
	.size return_true_stub, . - return_true_stub
.endif

// Returns true in a script when the argument is zero.
.ifndef FROM_C_is_null_id_in_script
	.section .text.is_null_id_in_script,"ax",@progbits
	.globl is_null_id_in_script
	.type is_null_id_in_script,@function
is_null_id_in_script:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call is_on_script_thread
	test ebx, ebx
	sete cl
	and cl, al
	movzx eax, cl
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_null_id_in_script, . - is_null_id_in_script
.endif

// Returns zero.
.ifndef FROM_C_return_zero_stub_8a9cc
	.section .text.return_zero_stub_8a9cc,"ax",@progbits
	.globl return_zero_stub_8a9cc
	.type return_zero_stub_8a9cc,@function
return_zero_stub_8a9cc:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_stub_8a9cc, . - return_zero_stub_8a9cc
.endif

// Returns minus one.
.ifndef FROM_C_return_minus_one_stub_8a9d4
	.section .text.return_minus_one_stub_8a9d4,"ax",@progbits
	.globl return_minus_one_stub_8a9d4
	.type return_minus_one_stub_8a9d4,@function
return_minus_one_stub_8a9d4:
	push rbp
	mov rbp, rsp
	mov eax, 4294967295
	pop rbp
	ret
	.size return_minus_one_stub_8a9d4, . - return_minus_one_stub_8a9d4
.endif

// Frees the storage of a vector.
.ifndef FROM_C_destroy_picture_vector
	.section .text.destroy_picture_vector,"ax",@progbits
	.globl destroy_picture_vector
	.type destroy_picture_vector,@function
destroy_picture_vector:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rdi, qword ptr [rdi]
	test rdi, rdi
	je .L8aa51
	mov qword ptr [rax + 8], rdi
	pop rbp
	jmp operator_delete
.L8aa51:
	pop rbp
	ret
	int3
	.size destroy_picture_vector, . - destroy_picture_vector
.endif

// Frees the storage of another vector.
.ifndef FROM_C_destroy_sprite_swap_vector
	.section .text.destroy_sprite_swap_vector,"ax",@progbits
	.globl destroy_sprite_swap_vector
	.type destroy_sprite_swap_vector,@function
destroy_sprite_swap_vector:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rdi, qword ptr [rdi]
	test rdi, rdi
	je .L8aa6d
	mov qword ptr [rax + 8], rdi
	pop rbp
	jmp operator_delete
.L8aa6d:
	pop rbp
	ret
	int3
	.size destroy_sprite_swap_vector, . - destroy_sprite_swap_vector
.endif

// Unsure: enumerates items and writes their names and values into a caller's array.
.ifndef FROM_C_fill_enumerated_entry_list
	.section .text.fill_enumerated_entry_list,"ax",@progbits
	.globl fill_enumerated_entry_list
	.type fill_enumerated_entry_list,@function
fill_enumerated_entry_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov dword ptr [rbp - 52], edx
	mov rbx, rsi
	mov r14d, edi
	xor r15d, r15d
	lea rsi, [rbp - 80]
	xor edi, edi
	call get_loose_file_info
	test al, al
	je .L8aceb
	mov r13d, 1
	xor r15d, r15d
	mov dword ptr [rbp - 48], r14d
	mov qword ptr [rbp - 88], rbx
.L8abdf:
	cmp byte ptr [rbp - 64], 0
	mov r12d, 67
	jne .L8abef
	mov r12d, dword ptr [rbp - 72]
.L8abef:
	test r14d, r14d
	je .L8abfd
	cmp r12d, r14d
	jne .L8acd4
.L8abfd:
	test rbx, rbx
	je .L8acd1
	cmp r15d, dword ptr [rbp - 52]
	jge .L8acd1
	mov dword ptr [rbp - 44], r15d
	mov r15, qword ptr [rbp - 80]
	mov rdi, r15
	mov esi, 47
	call strrchr
	lea rbx, [rax + 1]
	test rax, rax
	cmove rbx, r15
	mov rdi, rbx
	mov esi, 46
	call strrchr
	test rax, rax
	je .L8ac47
	sub rax, rbx
	jmp .L8ac4f
.L8ac47:
	mov rdi, rbx
	call strlen
.L8ac4f:
	mov ecx, dword ptr [rbp - 44]
	movsxd rcx, ecx
	imul r14, rcx, 280
	mov r9, qword ptr [rbp - 88]
	lea r15, [r9 + r14]
	mov esi, 256
	mov rdi, r15
	lea rdx, [rip + aS_0]
	mov ecx, eax
	mov r8, rbx
	mov rbx, r9
	xor eax, eax
	call measure_text_length_import
	mov rdi, r15
	call hash_name_if_present
	mov dword ptr [rbx + r14 + 256], eax
	mov dword ptr [rbx + r14 + 260], r12d
	mov rdi, r15
	mov r15d, dword ptr [rbp - 44]
	call hash_picture_name
	mov qword ptr [rbx + r14 + 264], rax
	mov eax, dword ptr [rbp - 68]
	mov dword ptr [rbx + r14 + 272], eax
	cmp byte ptr [rbp - 63], 1
	mov eax, 2
	sbb eax, 0
	mov dword ptr [rbx + r14 + 276], eax
	mov r14d, dword ptr [rbp - 48]
.L8acd1:
	inc r15d
.L8acd4:
	mov edi, r13d
	lea rsi, [rbp - 80]
	call get_loose_file_info
	inc r13d
	test al, al
	jne .L8abdf
.L8aceb:
	mov eax, r15d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_enumerated_entry_list, . - fill_enumerated_entry_list
.endif

// Unsure: small thunk raising the vector length error.
.ifndef FROM_C_throw_vector_length_error_8c2fc
	.section .text.throw_vector_length_error_8c2fc,"ax",@progbits
	.globl throw_vector_length_error_8c2fc
	.type throw_vector_length_error_8c2fc,@function
throw_vector_length_error_8c2fc:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_8c2fc, . - throw_vector_length_error_8c2fc
.endif

// Unsure: small thunk raising the vector length error.
.ifndef FROM_C_throw_swap_list_length_error
	.section .text.throw_swap_list_length_error,"ax",@progbits
	.globl throw_swap_list_length_error
	.type throw_swap_list_length_error,@function
throw_swap_list_length_error:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_swap_list_length_error, . - throw_swap_list_length_error
.endif

// Inserts a range of pointers into a vector.
.ifndef FROM_C_insert_pointer_range
	.section .text.insert_pointer_range,"ax",@progbits
	.globl insert_pointer_range
	.type insert_pointer_range,@function
insert_pointer_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12, r8
	mov r8, rsi
	test r12, r12
	jle .L8cb16
	mov rbx, rcx
	mov r15, rdx
	mov r9, rdi
	mov r13, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi + 16]
	mov rcx, rax
	sub rcx, r13
	sar rcx, 3
	cmp rcx, r12
	jge .L8c9b5
	mov rcx, qword ptr [r9]
	sub r13, rcx
	sar r13, 3
	add r13, r12
	mov rdx, r13
	shr rdx, 61
	jne .L8cb28
	mov rbx, r8
	sub rbx, rcx
	sub rax, rcx
	mov rsi, rax
	sar rsi, 2
	cmp rsi, r13
	cmovbe rsi, r13
	movabs rcx, 2305843009213693951
	movabs rdx, 9223372036854775800
	cmp rax, rdx
	cmovae rsi, rcx
	sar rbx, 3
	test rsi, rsi
	mov qword ptr [rbp - 48], r9
	je .L8ca84
	lea rdi, [r9 + 16]
	mov r14, r8
	call allocate_pointer_vector
	mov r8, r14
	jmp .L8ca88
.L8c9b5:
	mov r10, r13
	sub r10, r8
	mov r14, r10
	sar r14, 3
	cmp r14, r12
	jge .L8ca06
	add r10, r15
	sub rbx, r10
	je .L8c9f5
	mov rdi, r13
	mov rsi, r10
	mov rdx, rbx
	mov qword ptr [rbp - 64], r8
	mov qword ptr [rbp - 48], r9
	mov qword ptr [rbp - 56], r10
	call memmove
	mov r10, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 64]
.L8c9f5:
	add rbx, r13
	mov qword ptr [r9 + 8], rbx
	test r14, r14
	jg .L8ca0d
	jmp .L8cb16
.L8ca06:
	lea r10, [r15 + 8*r12]
	mov rbx, r13
.L8ca0d:
	lea rax, [r8 + 8*r12]
	shl r12, 3
	mov rcx, rbx
	sub rcx, r12
	mov rdx, rbx
	cmp rcx, r13
	jae .L8ca39
	mov rdx, rbx
.L8ca26:
	mov rsi, qword ptr [rcx]
	mov qword ptr [rdx], rsi
	add rcx, 8
	add rdx, 8
	cmp rcx, r13
	jb .L8ca26
.L8ca39:
	mov qword ptr [r9 + 8], rdx
	cmp rbx, rax
	je .L8ca62
	mov rdx, rbx
	sub rdx, rax
	sub rbx, rdx
	mov rdi, rbx
	mov rsi, r8
	mov rbx, r8
	mov r14, r10
	call memmove
	mov r10, r14
	mov r8, rbx
.L8ca62:
	sub r10, r15
	je .L8cb16
	mov rdi, r8
	mov rsi, r15
	mov rdx, r10
	mov rbx, r8
	call memmove
	mov r8, rbx
	jmp .L8cb16
.L8ca84:
	xor eax, eax
	xor edx, edx
.L8ca88:
	lea r13, [rax + 8*rbx]
	lea rbx, [8*r12]
	add rbx, r13
	shl r12, 3
	xor ecx, ecx
.L8ca9d:
	mov rsi, qword ptr [r15 + rcx]
	mov qword ptr [r13 + rcx], rsi
	add rcx, 8
	cmp r12, rcx
	jne .L8ca9d
	mov r9, qword ptr [rbp - 48]
	mov rcx, qword ptr [r9]
	mov r15, r13
	cmp rcx, r8
	je .L8cad9
	mov r15, r13
	mov rsi, r8
.L8cac4:
	mov rdi, qword ptr [rsi - 8]
	add rsi, -8
	mov qword ptr [r15 - 8], rdi
	add r15, -8
	cmp rsi, rcx
	jne .L8cac4
.L8cad9:
	lea r12, [rax + 8*rdx]
	mov r14, qword ptr [r9 + 8]
	sub r14, r8
	je .L8caf8
	mov rdi, rbx
	mov rsi, r8
	mov rdx, r14
	call memmove
	mov r9, qword ptr [rbp - 48]
.L8caf8:
	add rbx, r14
	mov rdi, qword ptr [r9]
	mov qword ptr [r9], r15
	mov qword ptr [r9 + 8], rbx
	mov qword ptr [r9 + 16], r12
	test rdi, rdi
	je .L8cb13
	call operator_delete
.L8cb13:
	mov r8, r13
.L8cb16:
	mov rax, r8
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L8cb28:
	mov rdi, r9
	call throw_entry_vector_length_error
	.size insert_pointer_range, . - insert_pointer_range
.endif

// Fills a C++ string object with a number of bytes.
.ifndef FROM_C_assign_string_bytes
	.section .text.assign_string_bytes,"ax",@progbits
	.globl assign_string_bytes
	.type assign_string_bytes,@function
assign_string_bytes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	cmp rsi, -8
	jae .L9c1de
	mov r15d, edx
	mov r14, rsi
	cmp rsi, 23
	jae .L9c18e
	lea eax, [r14 + r14]
	mov byte ptr [rbx], al
	inc rbx
	test r14, r14
	jne .L9c1c1
	jmp .L9c1d0
.L9c18e:
	mov rax, r14
	or rax, 7
	lea rcx, [rax + 1]
	cmp rax, 23
	mov r12d, 26
	cmovne r12, rcx
	mov rdi, r12
	call operator_new
	mov qword ptr [rbx + 16], rax
	or r12, 1
	mov qword ptr [rbx], r12
	mov qword ptr [rbx + 8], r14
	mov rbx, rax
.L9c1c1:
	movzx esi, r15b
	mov rdi, rbx
	mov rdx, r14
	call memset
.L9c1d0:
	mov byte ptr [rbx + r14], 0
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L9c1de:
	mov rdi, rbx
	call basic_string_append
	.size assign_string_bytes, . - assign_string_bytes
.endif

// Copies a vector of bits.
.ifndef FROM_C_copy_bit_vector
	.section .text.copy_bit_vector,"ax",@progbits
	.globl copy_bit_vector
	.type copy_bit_vector,@function
copy_bit_vector:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	mov r15, qword ptr [rsi + 8]
	test r15, r15
	je .Lc4dee
	mov rbx, rdi
	js .Lc4df9
	mov r14, rsi
	dec r15
	shr r15, 6
	lea rdi, [8*r15 + 8]
	inc r15
	call operator_new
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], 0
	mov qword ptr [rbx + 16], r15
	mov rdx, qword ptr [r14]
	mov rcx, qword ptr [r14 + 8]
	mov esi, ecx
	and esi, 63
	mov qword ptr [rbx + 8], rcx
	lea r8, [rcx - 1]
	shr r8, 6
	xor edi, edi
	cmp rcx, 65
	mov r9d, 0
	cmovae r9, r8
	mov qword ptr [rax + 8*r9], 0
	cmp rcx, 63
	ja .Lc4d81
	test esi, esi
	je .Lc4dee
.Lc4d81:
	shr rcx, 6
	lea r8, [rdx + 8*rcx]
	xor ecx, ecx
	xor r9d, r9d
	.byte 0x66,0x90
.Lc4d90:
	mov r11, qword ptr [rdx]
	mov r10d, 1
	shl r10, cl
	bt r11, r9
	jae .Lc4db0
	or r10, qword ptr [rax]
	jmp .Lc4db6
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc4db0:
	not r10
	and r10, qword ptr [rax]
.Lc4db6:
	mov qword ptr [rax], r10
	xor r10d, r10d
	cmp r9d, 63
	lea r9d, [r9 + 1]
	sete r10b
	lea rdx, [rdx + 8*r10]
	cmove r9d, edi
	xor r10d, r10d
	cmp ecx, 63
	lea ecx, [rcx + 1]
	sete r10b
	lea rax, [rax + 8*r10]
	cmove ecx, edi
	cmp r9d, esi
	jne .Lc4d90
	cmp rdx, r8
	jne .Lc4d90
.Lc4dee:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lc4df9:
	mov rdi, rbx
	call fill_graphics_path
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size copy_bit_vector, . - copy_bit_vector
.endif

// Raises the length error of a vector.
.ifndef FROM_C_throw_vector_length_error_c4e10
	.section .text.throw_vector_length_error_c4e10,"ax",@progbits
	.globl throw_vector_length_error_c4e10
	.type throw_vector_length_error_c4e10,@function
throw_vector_length_error_c4e10:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_vector_length_error_c4e10, . - throw_vector_length_error_c4e10
.endif

// Copies a vector of 24-byte items.
.ifndef FROM_C_copy_vector_24_byte_items
	.section .text.copy_vector_24_byte_items,"ax",@progbits
	.globl copy_vector_24_byte_items
	.type copy_vector_24_byte_items,@function
copy_vector_24_byte_items:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	mov r14, qword ptr [rsi]
	mov r12, qword ptr [rsi + 8]
	sub r12, r14
	je .Lc9df3
	mov rbx, rdi
	mov rax, r12
	sar rax, 3
	movabs rsi, -6148914691236517205
	imul rsi, rax
	call reserve_24_byte_items
	mov r15, qword ptr [rbx + 8]
	lea rdx, [r12 - 3]
	mov rdi, r15
	mov rsi, r14
	call memmove
	add r15, r12
	mov qword ptr [rbx + 8], r15
.Lc9df3:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_vector_24_byte_items, . - copy_vector_24_byte_items
.endif

// Copies a vector of 28-byte items.
.ifndef FROM_C_copy_vector_28_byte_items
	.section .text.copy_vector_28_byte_items,"ax",@progbits
	.globl copy_vector_28_byte_items
	.type copy_vector_28_byte_items,@function
copy_vector_28_byte_items:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	mov r15, qword ptr [rsi]
	mov r14, qword ptr [rsi + 8]
	sub r14, r15
	je .Lc9e57
	mov rbx, rdi
	mov rax, r14
	sar rax, 2
	movabs rsi, 7905747460161236407
	imul rsi, rax
	call reserve_28_byte_items
	mov r12, qword ptr [rbx + 8]
	mov rdi, r12
	mov rsi, r15
	mov rdx, r14
	call memmove
	add r12, r14
	mov qword ptr [rbx + 8], r12
.Lc9e57:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_vector_28_byte_items, . - copy_vector_28_byte_items
.endif

// Copies a vector of 20-byte items.
.ifndef FROM_C_copy_vector_20_byte_items
	.section .text.copy_vector_20_byte_items,"ax",@progbits
	.globl copy_vector_20_byte_items
	.type copy_vector_20_byte_items,@function
copy_vector_20_byte_items:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	mov r15, qword ptr [rsi]
	mov r14, qword ptr [rsi + 8]
	sub r14, r15
	je .Lc9ebb
	mov rbx, rdi
	mov rax, r14
	sar rax, 2
	movabs rsi, -3689348814741910323
	imul rsi, rax
	call reserve_20_byte_items
	mov r12, qword ptr [rbx + 8]
	mov rdi, r12
	mov rsi, r15
	mov rdx, r14
	call memmove
	add r12, r14
	mov qword ptr [rbx + 8], r12
.Lc9ebb:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_vector_20_byte_items, . - copy_vector_20_byte_items
.endif

// Copies a vector of 12-byte items.
.ifndef FROM_C_copy_vector_12_byte_items
	.section .text.copy_vector_12_byte_items,"ax",@progbits
	.globl copy_vector_12_byte_items
	.type copy_vector_12_byte_items,@function
copy_vector_12_byte_items:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	mov r15, qword ptr [rsi]
	mov r14, qword ptr [rsi + 8]
	sub r14, r15
	je .Lc9f1f
	mov rbx, rdi
	mov rax, r14
	sar rax, 2
	movabs rsi, -6148914691236517205
	imul rsi, rax
	call reserve_12_byte_items
	mov r12, qword ptr [rbx + 8]
	mov rdi, r12
	mov rsi, r15
	mov rdx, r14
	call memmove
	add r12, r14
	mov qword ptr [rbx + 8], r12
.Lc9f1f:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_vector_12_byte_items, . - copy_vector_12_byte_items
.endif

// Allocates storage for a vector of 112-byte items.
.ifndef FROM_C_reserve_glyph_entry_vector
	.section .text.reserve_glyph_entry_vector,"ax",@progbits
	.globl reserve_glyph_entry_vector
	.type reserve_glyph_entry_vector,@function
reserve_glyph_entry_vector:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	movabs rax, 164703072086692426
	cmp rsi, rax
	jae .Lc9fc2
	lea rdi, [rbx + 16]
	call allocate_112_byte_items
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	imul rcx, rdx, 112
	add rcx, rax
	mov qword ptr [rbx + 16], rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lc9fc2:
	mov rdi, rbx
	call .Lc9fca
.Lc9fca:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size reserve_glyph_entry_vector, . - reserve_glyph_entry_vector
.endif

// Allocates an array of 112-byte items.
.ifndef FROM_C_allocate_112_byte_items
	.section .text.allocate_112_byte_items,"ax",@progbits
	.globl allocate_112_byte_items
	.type allocate_112_byte_items,@function
allocate_112_byte_items:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 164703072086692426
	cmp rsi, rax
	jae .Lca005
	mov rbx, rsi
	imul rdi, rsi, 112
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lca005:
	call throw_bad_array_new_length
	.size allocate_112_byte_items, . - allocate_112_byte_items
.endif

// Copies a vector of 16-byte items.
.ifndef FROM_C_copy_vector_16_byte_items
	.section .text.copy_vector_16_byte_items,"ax",@progbits
	.globl copy_vector_16_byte_items
	.type copy_vector_16_byte_items,@function
copy_vector_16_byte_items:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	mov r15, qword ptr [rsi]
	mov r14, qword ptr [rsi + 8]
	sub r14, r15
	je .Lca0d3
	mov rbx, rdi
	mov rsi, r14
	sar rsi, 4
	call reserve_16_byte_items
	mov r12, qword ptr [rbx + 8]
	mov rdi, r12
	mov rsi, r15
	mov rdx, r14
	call memmove
	add r12, r14
	mov qword ptr [rbx + 8], r12
.Lca0d3:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_vector_16_byte_items, . - copy_vector_16_byte_items
.endif

// Allocates storage for a vector of 16-byte items.
.ifndef FROM_C_reserve_16_byte_items
	.section .text.reserve_16_byte_items,"ax",@progbits
	.globl reserve_16_byte_items
	.type reserve_16_byte_items,@function
reserve_16_byte_items:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rax, rsi
	shr rax, 60
	jne .Lca110
	lea rdi, [rbx + 16]
	call allocate_16_byte_items
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	shl rdx, 4
	add rdx, rax
	mov qword ptr [rbx + 16], rdx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lca110:
	mov rdi, rbx
	call .Lca118
.Lca118:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size reserve_16_byte_items, . - reserve_16_byte_items
.endif

// Allocates an array of 16-byte items.
.ifndef FROM_C_allocate_16_byte_items
	.section .text.allocate_16_byte_items,"ax",@progbits
	.globl allocate_16_byte_items
	.type allocate_16_byte_items,@function
allocate_16_byte_items:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	shr rax, 60
	jne .Lca150
	mov rbx, rsi
	mov rdi, rsi
	shl rdi, 4
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lca150:
	call throw_bad_array_new_length
	int3
	.size allocate_16_byte_items, . - allocate_16_byte_items
.endif

// Allocates storage for a vector of 24-byte items.
.ifndef FROM_C_reserve_24_byte_items
	.section .text.reserve_24_byte_items,"ax",@progbits
	.globl reserve_24_byte_items
	.type reserve_24_byte_items,@function
reserve_24_byte_items:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	movabs rax, 768614336404564651
	cmp rsi, rax
	jae .Lca191
	lea rdi, [rbx + 16]
	call allocate_24_byte_items
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	lea rcx, [rdx + 2*rdx]
	lea rax, [rax + 8*rcx]
	mov qword ptr [rbx + 16], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lca191:
	mov rdi, rbx
	call throw_length_error_24_byte_items
	int3
	.size reserve_24_byte_items, . - reserve_24_byte_items
.endif

// Raises the vector length error for 24-byte items.
.ifndef FROM_C_throw_length_error_24_byte_items
	.section .text.throw_length_error_24_byte_items,"ax",@progbits
	.globl throw_length_error_24_byte_items
	.type throw_length_error_24_byte_items,@function
throw_length_error_24_byte_items:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_length_error_24_byte_items, . - throw_length_error_24_byte_items
.endif

// Allocates an array of 24-byte items.
.ifndef FROM_C_allocate_24_byte_items
	.section .text.allocate_24_byte_items,"ax",@progbits
	.globl allocate_24_byte_items
	.type allocate_24_byte_items,@function
allocate_24_byte_items:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 768614336404564651
	cmp rsi, rax
	jae .Lca1dd
	mov rbx, rsi
	lea rax, [8*rsi]
	lea rdi, [rax + 2*rax]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lca1dd:
	call throw_bad_array_new_length
	.size allocate_24_byte_items, . - allocate_24_byte_items
.endif

// Allocates storage for a vector of 28-byte items.
.ifndef FROM_C_reserve_28_byte_items
	.section .text.reserve_28_byte_items,"ax",@progbits
	.globl reserve_28_byte_items
	.type reserve_28_byte_items,@function
reserve_28_byte_items:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	movabs rax, 658812288346769701
	cmp rsi, rax
	jae .Lca223
	lea rdi, [rbx + 16]
	call allocate_28_byte_items
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	lea rcx, [rdx + 8*rdx]
	lea rcx, [rcx + 2*rcx]
	add rax, rdx
	add rax, rcx
	mov qword ptr [rbx + 16], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lca223:
	mov rdi, rbx
	call throw_length_error_28_byte_items
	int3
	.size reserve_28_byte_items, . - reserve_28_byte_items
.endif

// Raises the vector length error for 28-byte items.
.ifndef FROM_C_throw_length_error_28_byte_items
	.section .text.throw_length_error_28_byte_items,"ax",@progbits
	.globl throw_length_error_28_byte_items
	.type throw_length_error_28_byte_items,@function
throw_length_error_28_byte_items:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_length_error_28_byte_items, . - throw_length_error_28_byte_items
.endif

// Allocates an array of 28-byte items.
.ifndef FROM_C_allocate_28_byte_items
	.section .text.allocate_28_byte_items,"ax",@progbits
	.globl allocate_28_byte_items
	.type allocate_28_byte_items,@function
allocate_28_byte_items:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 658812288346769701
	cmp rsi, rax
	jae .Lca26e
	mov rbx, rsi
	lea rax, [rsi + 8*rsi]
	lea rdi, [rax + 2*rax]
	add rdi, rsi
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lca26e:
	call throw_bad_array_new_length
	int3
	.size allocate_28_byte_items, . - allocate_28_byte_items
.endif

// Allocates storage for a vector of 20-byte items.
.ifndef FROM_C_reserve_20_byte_items
	.section .text.reserve_20_byte_items,"ax",@progbits
	.globl reserve_20_byte_items
	.type reserve_20_byte_items,@function
reserve_20_byte_items:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	movabs rax, 922337203685477581
	cmp rsi, rax
	jae .Lca2af
	lea rdi, [rbx + 16]
	call allocate_20_byte_items
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	lea rcx, [rdx + 4*rdx]
	lea rax, [rax + 4*rcx]
	mov qword ptr [rbx + 16], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lca2af:
	mov rdi, rbx
	call throw_length_error_20_byte_items
	int3
	.size reserve_20_byte_items, . - reserve_20_byte_items
.endif

// Raises the vector length error for 20-byte items.
.ifndef FROM_C_throw_length_error_20_byte_items
	.section .text.throw_length_error_20_byte_items,"ax",@progbits
	.globl throw_length_error_20_byte_items
	.type throw_length_error_20_byte_items,@function
throw_length_error_20_byte_items:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_length_error_20_byte_items, . - throw_length_error_20_byte_items
.endif

// Allocates an array of 20-byte items.
.ifndef FROM_C_allocate_20_byte_items
	.section .text.allocate_20_byte_items,"ax",@progbits
	.globl allocate_20_byte_items
	.type allocate_20_byte_items,@function
allocate_20_byte_items:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 922337203685477581
	cmp rsi, rax
	jae .Lca2fb
	mov rbx, rsi
	lea rax, [4*rsi]
	lea rdi, [rax + 4*rax]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lca2fb:
	call throw_bad_array_new_length
	.size allocate_20_byte_items, . - allocate_20_byte_items
.endif

// Allocates storage for a vector of 12-byte items.
.ifndef FROM_C_reserve_12_byte_items
	.section .text.reserve_12_byte_items,"ax",@progbits
	.globl reserve_12_byte_items
	.type reserve_12_byte_items,@function
reserve_12_byte_items:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	movabs rax, 1537228672809129302
	cmp rsi, rax
	jae .Lca33b
	lea rdi, [rbx + 16]
	call measure_gdiplus_string
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	lea rcx, [rdx + 2*rdx]
	lea rax, [rax + 4*rcx]
	mov qword ptr [rbx + 16], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lca33b:
	mov rdi, rbx
	call throw_length_error_12_byte_items
	int3
	.size reserve_12_byte_items, . - reserve_12_byte_items
.endif

// Raises the vector length error for 12-byte items.
.ifndef FROM_C_throw_length_error_12_byte_items
	.section .text.throw_length_error_12_byte_items,"ax",@progbits
	.globl throw_length_error_12_byte_items
	.type throw_length_error_12_byte_items,@function
throw_length_error_12_byte_items:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.size throw_length_error_12_byte_items, . - throw_length_error_12_byte_items
.endif

// Never returns: raises a standard library error with a fixed text.
.ifndef FROM_C_throw_length_error_127580
	.section .text.throw_length_error_127580,"ax",@progbits
	.globl throw_length_error_127580
	.type throw_length_error_127580,@function
throw_length_error_127580:
	push rbp
	lea rax, [rip + pointer_1bd4d0]
	movabs rdi, GAME_FFF0A4C5
	mov rbp, rsp
	add rdi, rax
	call throw_length_error
	ud2
	int3
	.size throw_length_error_127580, . - throw_length_error_127580
.endif

// Finds a key in a standard hash map or inserts a new node.
.ifndef FROM_C_hash_map_find_or_insert
	.section .text.hash_map_find_or_insert,"ax",@progbits
	.globl hash_map_find_or_insert
	.type hash_map_find_or_insert,@function
hash_map_find_or_insert:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r9, qword ptr [rdx]
	mov rbx, qword ptr [rsi + 8]
	mov qword ptr [rbp - 56], rdi
	mov qword ptr [rbp - 48], r9
	test rbx, rbx
	je .L1275d9
	popcnt rcx, rbx
	cmp rcx, 1
	ja .L1275e1
	lea r13, [rbx - 1]
	and r13, r9
	jmp .L1275f4
.L1275d9:
	mov r12, rsi
	mov r14, r8
	jmp .L127658
.L1275e1:
	mov r13, r9
	cmp r9, rbx
	jb .L1275f4
	mov rax, r9
	xor edx, edx
	div rbx
	mov r13, rdx
.L1275f4:
	mov rax, qword ptr [rsi]
	mov rax, qword ptr [rax + 8*r13]
	test rax, rax
	je .L127652
	mov r15, qword ptr [rax]
	test r15, r15
	je .L127652
	lea rdi, [rbx - 1]
	jmp .L127622
	.byte 0x66,0x90
.L127610:
	cmp qword ptr [r15 + 16], r9
	je .L12779f
.L12761a:
	mov r15, qword ptr [r15]
	test r15, r15
	je .L127652
.L127622:
	mov rax, qword ptr [r15 + 8]
	cmp rax, r9
	je .L127610
	cmp ecx, 1
	ja .L127640
	and rax, rdi
	jmp .L12764d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L127640:
	cmp rax, rbx
	jb .L12764d
	xor edx, edx
	div rbx
	mov rax, rdx
.L12764d:
	cmp rax, r13
	je .L12761a
.L127652:
	mov r12, rsi
	mov r14, r8
.L127658:
	mov edi, 64
	call operator_new
	mov r8, qword ptr [rbp - 48]
	mov qword ptr [rax], 0
	mov r15, rax
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rax + 8], r8
	mov rax, qword ptr [r14]
	mov rax, qword ptr [rax]
	mov qword ptr [r15 + 16], rax
	vmovups ymmword ptr [r15 + 24], ymm0
	mov qword ptr [r15 + 56], 0
	mov rax, qword ptr [r12 + 24]
	inc rax
	js .L1276a1
	vcvtsi2ss xmm0, xmm1, rax
	jmp .L1276b6
.L1276a1:
	mov rcx, rax
	and eax, 1
	shr rcx
	or rax, rcx
	vcvtsi2ss xmm0, xmm1, rax
	vaddss xmm0, xmm0, xmm0
.L1276b6:
	mov eax, ebx
	mov rcx, rbx
	shr rcx
	and eax, 1
	or rax, rcx
	test rbx, rbx
	js .L1276d9
	vcvtsi2ss xmm2, xmm1, rbx
	vmovss xmm1, dword ptr [r12 + 32]
	jne .L1276eb
	jmp .L1276f9
.L1276d9:
	vcvtsi2ss xmm1, xmm1, rax
	vaddss xmm2, xmm1, xmm1
	vmovss xmm1, dword ptr [r12 + 32]
	je .L1276f9
.L1276eb:
	vmulss xmm2, xmm1, xmm2
	vucomiss xmm0, xmm2
	jbe .L127862
.L1276f9:
	vdivss xmm0, xmm0, xmm1
	cmp rbx, 3
	mov esi, 2
	setb al
	blsr rcx, rbx
	setne cl
	or cl, al
	movzx eax, cl
	lea rax, [rax + 2*rbx]
	vroundss xmm0, xmm0, xmm0, 10
	vcvttss2si rcx, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_16c770]
	mov rdx, rcx
	sar rdx, 63
	vcvttss2si rdi, xmm0
	and rdi, rdx
	or rdi, rcx
	cmp rax, rdi
	cmova rdi, rax
	cmp rdi, 1
	je .L127756
	blsr rax, rdi
	jne .L12776f
	mov rsi, rdi
.L127756:
	cmp rsi, rbx
	jbe .L127788
.L12775b:
	mov rdi, r12
	vzeroupper
	call hash_map_rehash
	mov r8, qword ptr [rbp - 48]
	jmp .L127838
.L12776f:
	vzeroupper
	call next_prime_number
	mov r8, qword ptr [rbp - 48]
	mov rbx, qword ptr [r12 + 8]
	mov rsi, rax
	cmp rsi, rbx
	ja .L12775b
.L127788:
	jae .L127838
	mov rax, qword ptr [r12 + 24]
	test rax, rax
	js .L1277a6
	vcvtsi2ss xmm0, xmm3, rax
	jmp .L1277bb
.L12779f:
	xor ecx, ecx
	jmp .L1278c7
.L1277a6:
	mov rcx, rax
	and eax, 1
	shr rcx
	or rax, rcx
	vcvtsi2ss xmm0, xmm3, rax
	vaddss xmm0, xmm0, xmm0
.L1277bb:
	vdivss xmm0, xmm0, dword ptr [r12 + 32]
	vroundss xmm0, xmm0, xmm0, 10
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_16c770]
	mov rcx, rax
	sar rcx, 63
	vcvttss2si rdi, xmm0
	and rdi, rcx
	or rdi, rax
	cmp rbx, 3
	jb .L127816
	popcnt rax, rbx
	cmp eax, 1
	ja .L127816
	lea rax, [rdi - 1]
	mov ecx, 1
	lzcnt rax, rax
	neg al
	cmp rdi, 2
	shlx rax, rcx, rax
	cmovb rax, rdi
	jmp .L127828
.L127816:
	mov r13, rsi
	vzeroupper
	call next_prime_number
	mov r8, qword ptr [rbp - 48]
	mov rsi, r13
.L127828:
	cmp rsi, rax
	cmovbe rsi, rax
	cmp rsi, rbx
	jb .L12775b
.L127838:
	mov rbx, qword ptr [r12 + 8]
	blsr rax, rbx
	jne .L12784d
	lea r13, [rbx - 1]
	and r13, r8
	jmp .L127862
.L12784d:
	cmp r8, rbx
	jae .L127857
	mov r13, r8
	jmp .L127862
.L127857:
	mov rax, r8
	xor edx, edx
	div rbx
	mov r13, rdx
.L127862:
	mov rcx, qword ptr [r12]
	mov rax, qword ptr [rcx + 8*r13]
	test rax, rax
	je .L127877
	mov rcx, qword ptr [rax]
	mov qword ptr [r15], rcx
	jmp .L1278bd
.L127877:
	mov rdx, qword ptr [r12 + 16]
	lea rax, [r12 + 16]
	mov qword ptr [r15], rdx
	mov qword ptr [r12 + 16], r15
	mov qword ptr [rcx + 8*r13], rax
	mov rax, qword ptr [r15]
	test rax, rax
	je .L1278c0
	mov rax, qword ptr [rax + 8]
	blsr rcx, rbx
	jne .L1278a8
	dec rbx
	and rax, rbx
	jmp .L1278b5
.L1278a8:
	cmp rax, rbx
	jb .L1278b5
	xor edx, edx
	div rbx
	mov rax, rdx
.L1278b5:
	shl rax, 3
	add rax, qword ptr [r12]
.L1278bd:
	mov qword ptr [rax], r15
.L1278c0:
	inc qword ptr [r12 + 24]
	mov cl, 1
.L1278c7:
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rax], r15
	mov byte ptr [rax + 8], cl
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size hash_map_find_or_insert, . - hash_map_find_or_insert
.endif

// Allocates a new bucket array and relinks all nodes.
.ifndef FROM_C_hash_map_rehash
	.section .text.hash_map_rehash,"ax",@progbits
	.globl hash_map_rehash
	.type hash_map_rehash,@function
hash_map_rehash:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	test rsi, rsi
	je .L12797c
	mov rax, rsi
	mov r14, rsi
	shr rax, 61
	jne .L127a37
	lea rdi, [8*r14]
	call operator_new
	mov rdi, qword ptr [rbx]
	mov qword ptr [rbx], rax
	test rdi, rdi
	je .L12792c
	call operator_delete
.L12792c:
	xor eax, eax
	mov qword ptr [rbx + 8], r14
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L127940:
	mov rcx, qword ptr [rbx]
	mov qword ptr [rcx + 8*rax], 0
	inc rax
	cmp r14, rax
	jne .L127940
	mov rdi, qword ptr [rbx + 16]
	test rdi, rdi
	je .L127a32
	mov rcx, qword ptr [rdi + 8]
	lea r8, [rbx + 16]
	popcnt rsi, r14
	cmp rsi, 1
	ja .L12799d
	lea rax, [r14 - 1]
	and rcx, rax
	jmp .L1279ad
.L12797c:
	mov rdi, qword ptr [rbx]
	mov qword ptr [rbx], 0
	test rdi, rdi
	je .L127990
	call operator_delete
.L127990:
	mov qword ptr [rbx + 8], 0
	jmp .L127a32
.L12799d:
	cmp rcx, r14
	jb .L1279ad
	mov rax, rcx
	xor edx, edx
	div r14
	mov rcx, rdx
.L1279ad:
	mov rax, qword ptr [rbx]
	mov qword ptr [rax + 8*rcx], r8
	mov r8, qword ptr [rdi]
	test r8, r8
	je .L127a32
	lea r9, [r14 - 1]
	jmp .L127a01
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1279d0:
	mov rdx, qword ptr [r8]
	mov qword ptr [rdi], rdx
	mov rdx, qword ptr [rbx]
	mov rdx, qword ptr [rdx + 8*rax]
	mov rdx, qword ptr [rdx]
	mov qword ptr [r8], rdx
	mov rdx, qword ptr [rbx]
	mov rax, qword ptr [rdx + 8*rax]
	mov qword ptr [rax], r8
	mov r8, rdi
.L1279f0:
	mov rax, rcx
.L1279f3:
	mov rdi, r8
	mov r8, qword ptr [r8]
	mov rcx, rax
	test r8, r8
	je .L127a32
.L127a01:
	mov rax, qword ptr [r8 + 8]
	cmp esi, 1
	ja .L127a10
	and rax, r9
	jmp .L127a1d
	nop
.L127a10:
	cmp rax, r14
	jb .L127a1d
	xor edx, edx
	div r14
	mov rax, rdx
.L127a1d:
	cmp rax, rcx
	je .L1279f0
	mov rdx, qword ptr [rbx]
	cmp qword ptr [rdx + 8*rax], 0
	jne .L1279d0
	mov qword ptr [rdx + 8*rax], rdi
	jmp .L1279f3
.L127a32:
	pop rbx
	pop r14
	pop rbp
	ret
.L127a37:
	call throw_bad_array_new_length
	ud2
	int3
	int3
	.size hash_map_rehash, . - hash_map_rehash
.endif

// Grows the storage of a bit array.
.ifndef FROM_C_reserve_bit_vector
	.section .text.reserve_bit_vector,"ax",@progbits
	.globl reserve_bit_vector
	.type reserve_bit_vector,@function
reserve_bit_vector:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rax, qword ptr [rdi + 16]
	shl rax, 6
	cmp rax, rsi
	jae .L13c29f
	mov r14, rsi
	mov rbx, rdi
	test rsi, rsi
	js .L13c2ae
	dec r14
	shr r14, 6
	lea rdi, [8*r14 + 8]
	inc r14
	call operator_new
	mov rsi, qword ptr [rbx + 8]
	mov rdi, qword ptr [rbx]
	xor edx, edx
	mov r9d, 0
	mov ecx, esi
	lea r8, [rsi - 1]
	and ecx, 63
	shr r8, 6
	cmp rsi, 65
	cmovae r9, r8
	mov qword ptr [rax + 8*r9], 0
	cmp rsi, 63
	ja .L13c1ff
	test ecx, ecx
	je .L13c280
.L13c1ff:
	shr rsi, 6
	mov r8d, 1
	mov r9, rax
	xor r11d, r11d
	mov r10, rdi
	xor r15d, r15d
	lea rsi, [rdi + 8*rsi]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L13c220:
	mov r13, qword ptr [r10]
	shlx r12, r8, r11
	bt r13, r15
	jae .L13c240
	or r12, qword ptr [r9]
	jmp .L13c245
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13c240:
	andn r12, r12, qword ptr [r9]
.L13c245:
	mov qword ptr [r9], r12
	xor r12d, r12d
	cmp r15d, 63
	lea r15d, [r15 + 1]
	sete r12b
	cmove r15d, edx
	lea r10, [r10 + 8*r12]
	xor r12d, r12d
	cmp r11d, 63
	lea r11d, [r11 + 1]
	sete r12b
	cmove r11d, edx
	lea r9, [r9 + 8*r12]
	cmp r15d, ecx
	jne .L13c220
	cmp r10, rsi
	jne .L13c220
.L13c280:
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 16], r14
	test rdi, rdi
	je .L13c29f
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L13c29f:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13c2ae:
	mov rdi, rbx
	call fill_graphics_path
	ud2
	.size reserve_bit_vector, . - reserve_bit_vector
.endif
