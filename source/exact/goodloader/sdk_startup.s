// The exact code of goodloader/sdk_startup.c, function by function. Assembled, it is byte for byte what the original has.
	.include "goodloader/names.inc"
	.intel_syntax noprefix

.ifndef FROM_C_kernel_rest
	.section .text.kernel_rest,"ax",@progbits
	.globl kernel_rest
	.type kernel_rest,@function
kernel_rest:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	.byte 0x67,0xe8,0xf1,0x9f,0x05,0x00
	test rax, rax
	je .L3ec57
	vmovaps xmm0, xmmword ptr [rip + block_dc350]
	mov rbx, qword ptr [rax + 16]
	mov rax, qword ptr [rax + 24]
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 16], 0
	vmovaps xmmword ptr [rbp - 64], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 32], xmm0
	test rbx, rbx
	je .L3ec57
	mov edi, dword ptr [rbx]
	test edi, edi
	js .L3ec57
	mov rcx, rax
	shr rcx, 48
	cmp ecx, 65535
	jb .L3ec57
	cmp dword ptr [rbx + 4], 0
	js .L3ec57
	add rax, 12
	lea rcx, [rbp - 32]
	mov esi, 41
	mov edx, 46
	mov r8d, 20
	mov qword ptr [rbp - 32], rax
	call qword ptr [rip + setsockopt_ptr]
	test eax, eax
	jne .L3ec57
	mov edi, dword ptr [rbx + 4]
	lea rcx, [rbp - 64]
	mov esi, 41
	mov edx, 46
	mov r8d, 20
	call qword ptr [rip + setsockopt_ptr]
.L3ec57:
	add rsp, 56
	pop rbx
	pop rbp
	ret
	int3
	int3
	.size kernel_rest, . - kernel_rest
.endif

.ifndef FROM_C_kernel_function
	.section .text.kernel_function,"ax",@progbits
	.globl kernel_function
	.type kernel_function,@function
kernel_function:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea r14, [rip + aLibkernelSprx]
	mov rbx, rsi
	lea rdx, [rbp - 44]
	mov r15d, edi
	mov r13d, 2147483648
	mov dword ptr [rbp - 44], 0
	mov rsi, r14
	.byte 0x67,0xe8,0xfb,0x30,0x05,0x00
	test eax, eax
	jne .L496da
	mov esi, dword ptr [rbp - 44]
	mov edi, r15d
	mov rdx, rbx
	.byte 0x67,0xe8,0x28,0x24,0x05,0x00
	cmp rax, r13
	jb .L496da
	mov r12, rax
	shr rax, 47
	je .L497b1
.L496da:
	lea r14, [rip + aLibkernelPrx]
	lea rdx, [rbp - 44]
	mov edi, r15d
	mov dword ptr [rbp - 44], 0
	mov rsi, r14
	.byte 0x67,0xe8,0xb8,0x30,0x05,0x00
	test eax, eax
	jne .L4971d
	mov esi, dword ptr [rbp - 44]
	mov edi, r15d
	mov rdx, rbx
	.byte 0x67,0xe8,0xe5,0x23,0x05,0x00
	cmp rax, r13
	jb .L4971d
	mov r12, rax
	shr rax, 47
	je .L497b1
.L4971d:
	lea r14, [rip + aLibkernelWebSp_0]
	lea rdx, [rbp - 44]
	mov edi, r15d
	mov dword ptr [rbp - 44], 0
	mov rsi, r14
	.byte 0x67,0xe8,0x75,0x30,0x05,0x00
	test eax, eax
	jne .L4975c
	mov esi, dword ptr [rbp - 44]
	mov edi, r15d
	mov rdx, rbx
	.byte 0x67,0xe8,0xa2,0x23,0x05,0x00
	cmp rax, r13
	jb .L4975c
	mov r12, rax
	shr rax, 47
	je .L497b1
.L4975c:
	lea r14, [rip + aLibkernelSysSp]
	lea rdx, [rbp - 44]
	mov edi, r15d
	mov dword ptr [rbp - 44], 0
	mov rsi, r14
	.byte 0x67,0xe8,0x36,0x30,0x05,0x00
	test eax, eax
	jne .L4979b
	mov esi, dword ptr [rbp - 44]
	mov edi, r15d
	mov rdx, rbx
	.byte 0x67,0xe8,0x63,0x23,0x05,0x00
	cmp rax, r13
	jb .L4979b
	mov r12, rax
	shr rax, 47
	je .L497b1
.L4979b:
	lea rdi, [rip + aSNotFound]
	mov rsi, rbx
	xor eax, eax
	xor r12d, r12d
	call say
	jmp .L497c8
.L497b1:
	lea rdi, [rip + aS0xLlxS]
	mov rsi, rbx
	mov rdx, r12
	mov rcx, r14
	xor eax, eax
	call say
.L497c8:
	mov rax, r12
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_function, . - kernel_function
.endif

.ifndef FROM_C_syscall
	.section .text.syscall,"ax",@progbits
	.globl syscall
	.type syscall,@function
syscall:
	mov rax, rdi
	mov rdi, rsi
	mov rsi, rdx
	mov rdx, rcx
	mov r10, r8
	mov r8, r9
	mov r9, qword ptr [rsp + 8]
	syscall
	ret
	.size syscall, . - syscall
.endif

.ifndef FROM_C_sys___syscall
	.section .text.sys___syscall,"ax",@progbits
	.globl sys___syscall
	.type sys___syscall,@function
sys___syscall:
	mov rax, rdi
	mov rdi, rsi
	mov rsi, rdx
	mov rdx, rcx
	mov r10, r8
	mov r8, r9
	mov r9, qword ptr [rsp + 8]
	syscall
	ret
	.size sys___syscall, . - sys___syscall
.endif

.ifndef FROM_C__start
	.section .text._start,"ax",@progbits
	.globl _start
	.type _start,@function
_start:
	mov qword ptr [rip + __crt_reg_backup], rsp
	and rsp, -16
	call __crt_start
	mov rsp, qword ptr [rip + __crt_reg_backup]
	ret
	int3
	int3
	int3
	int3
	.size _start, . - _start
.endif

.ifndef FROM_C_payload_exit
	.section .text.payload_exit,"ax",@progbits
	.globl payload_exit
	.type payload_exit,@function
payload_exit:
	mov rax, qword ptr [rip + payload_args]
	mov rax, qword ptr [rax + 40]
	test rax, rax
	je .L98b92
	mov dword ptr [rax], edi
.L98b92:
	push rbp
	mov rbp, qword ptr [rip + jmpbuf]
	mov rax, qword ptr [rip + long_7c7458]
	mov rsp, qword ptr [rip + long_7c7460]
	jmp rax
	ud2
	int3
	int3
	int3
	int3
	.size payload_exit, . - payload_exit
.endif

.ifndef FROM_C_payload_get_args
	.section .text.payload_get_args,"ax",@progbits
	.globl payload_get_args
	.type payload_get_args,@function
payload_get_args:
	mov rax, qword ptr [rip + payload_args]
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size payload_get_args, . - payload_get_args
.endif

.ifndef FROM_C___crt_start
	.section .text.__crt_start,"ax",@progbits
	.globl __crt_start
	.type __crt_start,@function
__crt_start:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	lea rax, [rip + data_671d10]
	cmp rax, qword ptr [rip + _end_ptr]
	jae .L98bfb
	lea rcx, [rip + data_7c7d80]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L98bf0:
	mov byte ptr [rax], 0
	inc rax
	cmp rax, rcx
	jb .L98bf0
.L98bfb:
	mov qword ptr [rip + payload_args], r14
	mov rdi, r14
	.byte 0x67,0xe8,0x35,0x03,0x00,0x00
	test eax, eax
	jne .L98c86
	mov rdi, r14
	.byte 0x67,0xe8,0xd8,0x20,0x00,0x00
	test eax, eax
	jne .L98c86
	.byte 0x67,0xe8,0x2e,0x07,0x00,0x00
	test eax, eax
	jne .L98c86
	lea rdx, [rip + aIsthreaded]
	mov ebx, 4294967295
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xae,0x2e,0x00,0x00
	test rax, rax
	je .L98c62
	mov dword ptr [rax], 1
	.byte 0x67,0xe8,0x8d,0x83,0x00,0x00
	test eax, eax
	je .L98c6b
	mov ebx, eax
	lea rdi, [rip + aUnableToInitia]
	jmp .L98c7e
.L98c62:
	lea rdi, [rip + aUnableToResolv]
	jmp .L98c7e
.L98c6b:
	.byte 0x67,0xe8,0xef,0x59,0x00,0x00
	test eax, eax
	je .L98c9e
	mov ebx, eax
	lea rdi, [rip + aUnableToInitia_0]
.L98c7e:
	.byte 0x67,0xe8,0x3c,0x05,0x00,0x00
	mov eax, ebx
.L98c86:
	test eax, eax
	je .L98ca4
.L98c8a:
	mov rcx, qword ptr [r14 + 40]
	test rcx, rcx
	je .L98e5a
	mov dword ptr [rcx], eax
	jmp .L98e5a
.L98c9e:
	xor eax, eax
	test eax, eax
	jne .L98c8a
.L98ca4:
	mov qword ptr [rbp - 48], r14
	mov qword ptr [rip + jmpbuf], rbp
	mov qword ptr [rip + long_7c7460], rsp
	lea rax, [rip + inside_98cd0]
	mov qword ptr [rip + long_7c7458], rax
	xor eax, eax
	test eax, eax
	jne .L98e5a
	jmp .L98cdd
	.globl inside_98cd0
inside_98cd0:
	mov eax, 1
	test eax, eax
	jne .L98e5a
.L98cdd:
	lea rdx, [rip + aGetargc]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0xfc,0x2d,0x00,0x00
	mov rbx, rax
	test rax, rax
	jne .L98d1b
	lea rdx, [rip + aGetargc]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0xdd,0x2d,0x00,0x00
	mov rbx, rax
	test rax, rax
	je .L98d66
.L98d1b:
	lea rdx, [rip + aGetargv]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0xbe,0x2d,0x00,0x00
	mov r15, rax
	test rax, rax
	jne .L98d59
	lea rdx, [rip + aGetargv]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x9f,0x2d,0x00,0x00
	mov r15, rax
	test rax, rax
	je .L98d66
.L98d59:
	call rbx
	mov r14d, eax
	call r15
	mov rbx, rax
	jmp .L98d6b
.L98d66:
	xor ebx, ebx
	xor r14d, r14d
.L98d6b:
	lea rdx, [rip + aEnviron]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0x6e,0x2d,0x00,0x00
	mov r12, rax
	test rax, rax
	jne .L98da4
	lea rdx, [rip + aEnviron]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x4f,0x2d,0x00,0x00
	mov r12, rax
.L98da4:
	lea rdx, [rip + aProgname]
	mov r15d, 4294967295
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0x2f,0x2d,0x00,0x00
	test rax, rax
	jne .L98dee
	lea rdx, [rip + aProgname]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x13,0x2d,0x00,0x00
	mov rcx, rax
	test rax, rax
	lea rax, [rip + data_d2228]
	cmovne rax, rcx
.L98dee:
	mov rdi, rax
	.byte 0x67,0xe8,0x79,0x71,0x00,0x00
	test rax, rax
	je .L98e45
	mov r13, rax
	mov rdi, rax
	.byte 0x67,0xe8,0xb8,0x7c,0x00,0x00
	mov rdi, r13
	.byte 0x67,0xe8,0x2f,0x54,0x00,0x00
	test eax, eax
	je .L98e1a
	mov r15d, eax
	jmp .L98e3c
.L98e1a:
	mov rdi, r13
	mov esi, r14d
	mov rdx, rbx
	mov rcx, r12
	.byte 0x67,0xe8,0x44,0x55,0x00,0x00
	test eax, eax
	je .L98e87
	mov r15d, eax
	mov rdi, r13
	.byte 0x67,0xe8,0x24,0x57,0x00,0x00
.L98e3c:
	mov rdi, r13
	.byte 0x67,0xe8,0x0b,0x58,0x00,0x00
.L98e45:
	test r15d, r15d
	je .L98e5a
.L98e4a:
	mov rax, qword ptr [rbp - 48]
	mov rax, qword ptr [rax + 40]
	test rax, rax
	je .L98e5a
	mov dword ptr [rax], r15d
.L98e5a:
	lea rdx, [rip + aScekerneldlsym]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x7f,0x2c,0x00,0x00
	test rax, rax
	je .L98ed9
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L98e87:
	mov edi, r14d
	mov rsi, rbx
	mov rdx, r12
	.byte 0x67,0xe8,0xea,0xd9,0xf9,0xff
	mov rcx, qword ptr [rip + payload_args]
	mov rcx, qword ptr [rcx + 40]
	test rcx, rcx
	je .L98ea8
	mov dword ptr [rcx], eax
.L98ea8:
	mov rdi, r13
	.byte 0x67,0xe8,0x5f,0x56,0x00,0x00
	mov ebx, eax
	mov rdi, r13
	.byte 0x67,0xe8,0xa4,0x56,0x00,0x00
	mov r15d, eax
	mov rdi, r13
	.byte 0x67,0xe8,0x88,0x57,0x00,0x00
	test ebx, ebx
	cmovne r15d, ebx
	test r15d, r15d
	jne .L98e4a
	jmp .L98e5a
.L98ed9:
	mov rax, qword ptr [rip + payload_args]
	mov rax, qword ptr [rax + 40]
	xor ebx, ebx
	test rax, rax
	je .L98eed
	mov ebx, dword ptr [rax]
.L98eed:
	lea rdx, [rip + aExit]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xec,0x2b,0x00,0x00
	test rax, rax
	je .L98f0d
	mov edi, ebx
	call rax
.L98f0d:
	ud2
	ud2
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
	.size __crt_start, . - __crt_start
.endif

.ifndef FROM_C___crt_syscall
	.section .text.__crt_syscall,"ax",@progbits
	.globl __crt_syscall
	.type __crt_syscall,@function
__crt_syscall:
	mov rax, rdi
	mov rdi, rsi
	mov rsi, rdx
	mov rdx, rcx
	mov r10, r8
	mov r8, r9
	mov r9, qword ptr [rsp + 8]
	call qword ptr [rip + ptr_syscall]
	ret
	.size __crt_syscall, . - __crt_syscall
.endif

.ifndef FROM_C___crt_syscall_init
	.section .text.__crt_syscall_init,"ax",@progbits
	.globl __crt_syscall_init
	.type __crt_syscall_init,@function
__crt_syscall_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov qword ptr [rbp - 16], 0
	lea rsi, [rip + aScekerneldlsym]
	lea rdx, [rbp - 16]
	mov edi, 1
	call qword ptr [rbx]
	test eax, eax
	je .L98f79
	lea rsi, [rip + aScekerneldlsym]
	lea rdx, [rbp - 16]
	mov edi, 8193
	call qword ptr [rbx]
.L98f79:
	mov rax, qword ptr [rbx]
	cmp qword ptr [rbp - 16], rax
	je .L98f8b
	mov qword ptr [rip + ptr_syscall], rax
	jmp .L98fb9
.L98f8b:
	lea rsi, [rip + aGetpid_0]
	lea rdx, [rip + ptr_syscall]
	mov edi, 1
	call rax
	test eax, eax
	je .L98fb9
	lea rsi, [rip + aGetpid_0]
	lea rdx, [rip + ptr_syscall]
	mov edi, 8193
	call qword ptr [rbx]
.L98fb9:
	mov rax, qword ptr [rip + ptr_syscall]
	test rax, rax
	je .L98fd4
	add rax, 10
	mov qword ptr [rip + ptr_syscall], rax
	xor eax, eax
	jmp .L98fd9
.L98fd4:
	mov eax, 4294967295
.L98fd9:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size __crt_syscall_init, . - __crt_syscall_init
.endif

.ifndef FROM_C_klog_printf
	.section .text.klog_printf,"ax",@progbits
	.globl klog_printf
	.type klog_printf,@function
klog_printf:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1272
	mov r10, rdi
	mov qword ptr [rbp - 248], rsi
	mov qword ptr [rbp - 240], rdx
	mov qword ptr [rbp - 232], rcx
	mov qword ptr [rbp - 224], r8
	mov qword ptr [rbp - 216], r9
	test al, al
	je .L99051
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovaps xmmword ptr [rbp - 192], xmm1
	vmovaps xmmword ptr [rbp - 176], xmm2
	vmovaps xmmword ptr [rbp - 160], xmm3
	vmovaps xmmword ptr [rbp - 144], xmm4
	vmovaps xmmword ptr [rbp - 128], xmm5
	vmovaps xmmword ptr [rbp - 112], xmm6
	vmovaps xmmword ptr [rbp - 96], xmm7
.L99051:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 288], ymm0
	vmovups ymmword ptr [rbp - 320], ymm0
	vmovups ymmword ptr [rbp - 352], ymm0
	vmovups ymmword ptr [rbp - 384], ymm0
	vmovups ymmword ptr [rbp - 416], ymm0
	vmovups ymmword ptr [rbp - 448], ymm0
	vmovups ymmword ptr [rbp - 480], ymm0
	vmovups ymmword ptr [rbp - 512], ymm0
	vmovups ymmword ptr [rbp - 544], ymm0
	vmovups ymmword ptr [rbp - 576], ymm0
	vmovups ymmword ptr [rbp - 608], ymm0
	vmovups ymmword ptr [rbp - 640], ymm0
	vmovups ymmword ptr [rbp - 672], ymm0
	vmovups ymmword ptr [rbp - 704], ymm0
	vmovups ymmword ptr [rbp - 736], ymm0
	vmovups ymmword ptr [rbp - 768], ymm0
	lea rax, [rbp - 256]
	mov qword ptr [rbp - 32], rax
	lea rax, [rbp + 16]
	mov qword ptr [rbp - 40], rax
	movabs rax, 206158430216
	mov qword ptr [rbp - 48], rax
	lea rdi, [rbp - 768]
	lea rcx, [rbp - 48]
	mov esi, 512
	mov rdx, r10
	vzeroupper
	call qword ptr [rip + vsnprintf_0]
	mov r14, qword ptr [rip + snprintf_0]
	lea r15, [rip + __crt_syscall]
	mov edi, 20
	xor eax, eax
	call r15
	mov rbx, rax
	mov byte ptr [rbp - 80], 0
	lea rdx, [rbp - 80]
	mov edi, 616
	mov ecx, 32
	mov esi, ebx
	xor eax, eax
	call r15
	cmp byte ptr [rbp - 80], 0
	jne .L99166
	lea rdx, [rip + aPidD]
	lea rdi, [rbp - 80]
	mov esi, 32
	mov ecx, ebx
	xor eax, eax
	call qword ptr [rip + snprintf_0]
.L99166:
	lea rdx, [rip + a118SS]
	lea rbx, [rbp - 1296]
	lea rcx, [rbp - 80]
	lea r8, [rbp - 768]
	mov esi, 528
	mov rdi, rbx
	xor eax, eax
	call r14
	mov edi, 601
	mov esi, 7
	mov rdx, rbx
	xor ecx, ecx
	xor eax, eax
	.byte 0x67,0xe8,0x7d,0xfd,0xff,0xff
	add rsp, 1272
	pop rbx
	pop r14
	pop r15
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
	int3
	int3
	.size klog_printf, . - klog_printf
.endif

.ifndef FROM_C_klog_puts
	.section .text.klog_puts,"ax",@progbits
	.globl klog_puts
	.type klog_puts,@function
klog_puts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 544
	mov rbx, rdi
	mov r15, qword ptr [rip + snprintf_0]
	lea r12, [rip + __crt_syscall]
	mov edi, 20
	xor eax, eax
	call r12
	mov r14, rax
	mov byte ptr [rbp - 64], 0
	lea rdx, [rbp - 64]
	mov edi, 616
	mov ecx, 32
	mov esi, r14d
	xor eax, eax
	call r12
	cmp byte ptr [rbp - 64], 0
	jne .L9922b
	lea rdx, [rip + aPidD]
	lea rdi, [rbp - 64]
	mov esi, 32
	mov ecx, r14d
	xor eax, eax
	call qword ptr [rip + snprintf_0]
.L9922b:
	lea rdx, [rip + a118SS_0]
	lea r14, [rbp - 576]
	lea rcx, [rbp - 64]
	mov esi, 512
	mov rdi, r14
	mov r8, rbx
	xor eax, eax
	call r15
	mov edi, 601
	mov esi, 7
	mov rdx, r14
	xor ecx, ecx
	xor eax, eax
	.byte 0x67,0xe8,0xbc,0xfc,0xff,0xff
	add rsp, 544
	pop rbx
	pop r12
	pop r14
	pop r15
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
	.size klog_puts, . - klog_puts
.endif

.ifndef FROM_C_klog_perror
	.section .text.klog_perror,"ax",@progbits
	.globl klog_perror
	.type klog_perror,@function
klog_perror:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 544
	mov rbx, rdi
	mov r15, qword ptr [rip + snprintf_0]
	lea r12, [rip + __crt_syscall]
	mov edi, 20
	xor eax, eax
	call r12
	mov r14, rax
	mov byte ptr [rbp - 64], 0
	lea rdx, [rbp - 64]
	mov edi, 616
	mov ecx, 32
	mov esi, r14d
	xor eax, eax
	call r12
	cmp byte ptr [rbp - 64], 0
	jne .L992eb
	lea rdx, [rip + aPidD]
	lea rdi, [rbp - 64]
	mov esi, 32
	mov ecx, r14d
	xor eax, eax
	call qword ptr [rip + snprintf_0]
.L992eb:
	mov r14, qword ptr [rip + strerror_0]
	call qword ptr [rip + __error_1]
	mov edi, dword ptr [rax]
	call r14
	lea rdx, [rip + a118SSS]
	lea r14, [rbp - 576]
	lea rcx, [rbp - 64]
	mov esi, 512
	mov rdi, r14
	mov r8, rbx
	mov r9, rax
	xor eax, eax
	call r15
	mov edi, 601
	mov esi, 7
	mov rdx, r14
	xor ecx, ecx
	xor eax, eax
	.byte 0x67,0xe8,0xe7,0xfb,0xff,0xff
	add rsp, 544
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size klog_perror, . - klog_perror
.endif

.ifndef FROM_C___klog_init
	.section .text.__klog_init,"ax",@progbits
	.globl __klog_init
	.type __klog_init,@function
__klog_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdx, [rip + aSnprintf_0]
	mov ebx, 4294967295
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x7e,0x27,0x00,0x00
	mov qword ptr [rip + snprintf_0], rax
	test rax, rax
	je .L99410
	lea rdx, [rip + aStrerror_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x57,0x27,0x00,0x00
	mov qword ptr [rip + strerror_0], rax
	test rax, rax
	je .L99410
	lea rdx, [rip + aVsnprintf_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x34,0x27,0x00,0x00
	mov qword ptr [rip + vsnprintf_0], rax
	test rax, rax
	je .L99410
	lea rdx, [rip + aError_0]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0x11,0x27,0x00,0x00
	mov qword ptr [rip + __error_1], rax
	test rax, rax
	jne .L9940e
	lea rdx, [rip + aError_0]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0xee,0x26,0x00,0x00
	mov qword ptr [rip + __error_1], rax
	test rax, rax
	je .L99410
.L9940e:
	xor ebx, ebx
.L99410:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __klog_init, . - __klog_init
.endif

.ifndef FROM_C_nid_encode
	.section .text.nid_encode,"ax",@progbits
	.globl nid_encode
	.type nid_encode,@function
nid_encode:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov rbx, rsi
	mov r14, rdi
	vmovaps xmm0, xmmword ptr [rip + block_cfc20]
	vmovups xmmword ptr [rbp - 136], xmm0
	mov eax, 3285377520
	mov qword ptr [rbp - 120], rax
	mov dword ptr [rbp - 112], 0
	mov r12, -1
	mov eax, 4294967288
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L99470:
	add eax, 8
	cmp byte ptr [r14 + r12 + 1], 0
	lea r12, [r12 + 1]
	jne .L99470
	mov dword ptr [rbp - 116], eax
	mov rax, r12
	shr rax, 29
	add dword ptr [rbp - 112], eax
	cmp r12, 64
	jb .L99509
	lea rsi, [rbp - 108]
	xor eax, eax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L994a0:
	movzx ecx, byte ptr [r14 + rax]
	mov byte ptr [rbp + rax - 108], cl
	inc rax
	cmp rax, 64
	jne .L994a0
	lea rdi, [rbp - 136]
	call SHA1Transform
	mov r13d, 64
	cmp r12, 128
	jb .L994ff
	mov r13d, 191
	lea r15, [rbp - 136]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L994e0:
	lea esi, [r13 - 127]
	add rsi, r14
	mov rdi, r15
	call SHA1Transform
	mov eax, r13d
	add r13d, 64
	cmp r12, rax
	ja .L994e0
	add r13d, -127
.L994ff:
	mov eax, r13d
	sub r12, rax
	jne .L99510
	jmp .L99531
.L99509:
	xor eax, eax
	sub r12, rax
	je .L99531
.L99510:
	add r14, rax
	xor eax, eax
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L99520:
	movzx ecx, byte ptr [r14 + rax]
	mov byte ptr [rbp + rax - 108], cl
	inc rax
	cmp r12, rax
	jne .L99520
.L99531:
	mov eax, dword ptr [rbp - 116]
	mov ecx, eax
	shr ecx, 7
	lea edx, [rax + 128]
	mov dword ptr [rbp - 116], edx
	cmp ecx, 33554431
	jb .L9954d
	inc dword ptr [rbp - 112]
.L9954d:
	mov ecx, 1539
	bextr eax, eax, ecx
	cmp eax, 48
	jb .L995aa
	lea rcx, [rbp + rax - 108]
	mov r14d, 64
	sub r14d, eax
	xor eax, eax
	lea rdx, [rip + data_cfeb0]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L99580:
	movzx esi, byte ptr [rax + rdx]
	mov byte ptr [rcx + rax], sil
	inc rax
	cmp r14, rax
	jne .L99580
	lea rsi, [rbp - 108]
	lea rdi, [rbp - 136]
	call SHA1Transform
	xor eax, eax
	cmp r14d, 16
	jne .L995b3
	jmp .L995ea
.L995aa:
	xor r14d, r14d
	cmp r14d, 16
	je .L995ea
.L995b3:
	lea rax, [rbp + rax - 108]
	xor ecx, ecx
	lea rdx, [rip + data_cfeb0]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L995d0:
	lea rsi, [r14 + rcx]
	movzx esi, byte ptr [rdx + rsi]
	mov byte ptr [rax + rcx], sil
	lea rsi, [r14 + rcx + 1]
	inc rcx
	cmp rsi, 16
	jne .L995d0
.L995ea:
	mov byte ptr [rbp - 41], -128
	xor eax, eax
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L99600:
	xor edx, edx
	cmp rcx, 4
	setb dl
	mov esi, eax
	not sil
	and sil, 24
	shrx edx, dword ptr [rbp + 4*rdx - 116], esi
	mov byte ptr [rbp + rcx - 168], dl
	inc rcx
	add eax, 8
	cmp rcx, 8
	jne .L99600
	mov eax, dword ptr [rbp - 116]
	mov ecx, eax
	shr ecx, 3
	lea edx, [rax + 8]
	mov dword ptr [rbp - 116], edx
	cmp ecx, 536870911
	jb .L99645
	inc dword ptr [rbp - 112]
.L99645:
	mov ecx, 1539
	bextr eax, eax, ecx
	cmp eax, 63
	jne .L9967c
	lea rsi, [rbp - 108]
	mov byte ptr [rbp + rax - 108], -128
	mov r14d, 64
	sub r14d, eax
	lea rdi, [rbp - 136]
	call SHA1Transform
	xor eax, eax
	cmp r14d, 1
	jne .L99685
	jmp .L996b0
.L9967c:
	xor r14d, r14d
	cmp r14d, 1
	je .L996b0
.L99685:
	mov ecx, 1
	sub rcx, r14
	lea rdx, [rbp + r14 - 41]
	lea rax, [rbp + rax - 108]
	xor esi, esi
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L996a0:
	movzx edi, byte ptr [rdx + rsi]
	mov byte ptr [rax + rsi], dil
	inc rsi
	cmp rcx, rsi
	jne .L996a0
.L996b0:
	mov eax, dword ptr [rbp - 116]
	mov ecx, eax
	and ecx, 504
	cmp ecx, 448
	jne .L99801
.L996c7:
	lea ecx, [rax + 64]
	mov dword ptr [rbp - 116], ecx
	cmp eax, -64
	jb .L996d5
	inc dword ptr [rbp - 112]
.L996d5:
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L996e0:
	movzx ecx, byte ptr [rbp + rax - 168]
	mov byte ptr [rbp + rax - 52], cl
	inc rax
	cmp rax, 8
	jne .L996e0
	lea rsi, [rbp - 108]
	lea rdi, [rbp - 136]
	call SHA1Transform
	xor eax, eax
	xor ecx, ecx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L99710:
	mov edx, ecx
	and edx, -4
	mov esi, eax
	not sil
	and sil, 24
	shrx edx, dword ptr [rbp + rdx - 136], esi
	mov byte ptr [rbp + rcx - 160], dl
	inc rcx
	add eax, 8
	cmp rcx, 20
	jne .L99710
	mov rax, qword ptr [rbp - 160]
	movbe qword ptr [rbp - 160], rax
	mov eax, 8
.L99750:
	mov byte ptr [rbp + rax - 160], 0
	inc rax
	cmp rax, 16
	jne .L99750
	mov rax, -4
	lea rcx, [rbp - 158]
	lea rdx, [rip + aAbcdefghijklmn]
	mov esi, 1548
	mov edi, 1542
.L99780:
	movzx r8d, byte ptr [rcx - 2]
	movzx r9d, byte ptr [rcx - 1]
	movzx r10d, byte ptr [rcx]
	mov r11d, r8d
	shl r11d, 16
	shl r9d, 8
	lea r14d, [r9 + r10]
	bextr r14d, r14d, edi
	or r9d, r11d
	bextr r9d, r9d, esi
	shr r8d, 2
	movzx r8d, byte ptr [r8 + rdx]
	mov byte ptr [rbx + rax + 4], r8b
	movzx r8d, byte ptr [r9 + rdx]
	mov byte ptr [rbx + rax + 5], r8b
	movzx r8d, byte ptr [r14 + rdx]
	mov byte ptr [rbx + rax + 6], r8b
	and r10d, 63
	movzx r8d, byte ptr [r10 + rdx]
	mov byte ptr [rbx + rax + 7], r8b
	add rax, 4
	add rcx, 3
	cmp rax, 7
	jb .L99780
	mov byte ptr [rbx + 11], 0
	mov rax, rbx
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L99801:
	lea r14, [rbp - 108]
	mov r12d, 1539
	lea r15, [rbp - 136]
	jmp .L99837
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L99820:
	mov eax, dword ptr [rbp - 116]
	mov ecx, eax
	and ecx, 504
	cmp ecx, 448
	je .L996c7
.L99837:
	mov byte ptr [rbp - 41], 0
	lea ecx, [rax + 8]
	mov dword ptr [rbp - 116], ecx
	cmp eax, -8
	jb .L99849
	inc dword ptr [rbp - 112]
.L99849:
	bextr eax, eax, r12d
	cmp eax, 63
	jne .L99880
	mov byte ptr [rbp + rax - 108], 0
	mov r13d, 64
	sub r13d, eax
	mov rdi, r15
	mov rsi, r14
	call SHA1Transform
	xor eax, eax
	cmp r13d, 1
	je .L99820
	jmp .L99889
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L99880:
	xor r13d, r13d
	cmp r13d, 1
	je .L99820
.L99889:
	mov ecx, 1
	sub rcx, r13
	lea rdx, [rbp + r13 - 41]
	lea rax, [rbp + rax - 108]
	xor esi, esi
	nop dword ptr [rax]
.L998a0:
	movzx edi, byte ptr [rdx + rsi]
	mov byte ptr [rax + rsi], dil
	inc rsi
	cmp rcx, rsi
	jne .L998a0
	jmp .L99820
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
	.size nid_encode, . - nid_encode
.endif

.ifndef FROM_C_SHA1Transform
	.section .text.SHA1Transform,"ax",@progbits
	.globl SHA1Transform
	.type SHA1Transform,@function
SHA1Transform:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r11d, dword ptr [rdi]
	mov r10d, dword ptr [rdi + 4]
	mov r9d, dword ptr [rdi + 8]
	mov r8d, dword ptr [rdi + 12]
	mov qword ptr [rsp + 48], rdi
	mov edx, dword ptr [rdi + 16]
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L998f0:
	mov ecx, dword ptr [rsi + 4*rax]
	movbe dword ptr [rsp + 4*rax - 48], ecx
	inc rax
	cmp rax, 16
	jne .L998f0
	andn eax, r10d, r8d
	mov ecx, r9d
	and ecx, r10d
	or ecx, eax
	rorx eax, r11d, 27
	add eax, edx
	add eax, ecx
	mov edi, dword ptr [rsp - 48]
	mov esi, dword ptr [rsp - 44]
	mov dword ptr [rsp - 108], esi
	lea ecx, [rdi + rax + 1518500249]
	mov r15, rdi
	mov dword ptr [rsp + 20], edx
	rorx edx, r10d, 2
	andn eax, r11d, r9d
	mov ebx, r8d
	mov dword ptr [rsp + 16], r8d
	mov r8d, edx
	and r8d, r11d
	or r8d, eax
	rorx eax, ecx, 27
	add r8d, ebx
	add r8d, esi
	lea r8d, [rax + r8 + 1518500249]
	rorx eax, r11d, 2
	mov r14, r9
	mov qword ptr [rsp + 32], r9
	andn r9d, ecx, edx
	mov qword ptr [rsp + 40], r10
	mov r10d, eax
	and r10d, ecx
	or r10d, r9d
	mov esi, dword ptr [rsp - 40]
	mov qword ptr [rsp - 64], rsi
	add r10d, r14d
	add r10d, esi
	rorx r9d, r8d, 27
	lea r9d, [r9 + r10 + 1518500249]
	rorx ecx, ecx, 2
	mov r10d, ecx
	and r10d, r8d
	mov qword ptr [rsp + 24], r11
	andn r11d, r8d, eax
	or r10d, r11d
	mov r12d, dword ptr [rsp - 36]
	add edx, r12d
	add edx, r10d
	rorx r10d, r9d, 27
	lea r10d, [r10 + rdx + 1518500249]
	rorx edx, r8d, 2
	mov r8d, edx
	and r8d, r9d
	andn r11d, r9d, ecx
	or r8d, r11d
	mov r13d, dword ptr [rsp - 32]
	add eax, r13d
	add eax, r8d
	rorx r8d, r10d, 27
	lea r8d, [r8 + rax + 1518500249]
	rorx eax, r9d, 2
	mov r9d, eax
	and r9d, r10d
	andn r11d, r10d, edx
	or r9d, r11d
	mov esi, dword ptr [rsp - 28]
	mov dword ptr [rsp - 72], esi
	add ecx, esi
	add ecx, r9d
	rorx r9d, r8d, 27
	lea r9d, [r9 + rcx + 1518500249]
	rorx ecx, r10d, 2
	mov r10d, ecx
	and r10d, r8d
	andn r11d, r8d, eax
	or r10d, r11d
	mov esi, dword ptr [rsp - 24]
	mov dword ptr [rsp - 92], esi
	add edx, esi
	add edx, r10d
	rorx r10d, r9d, 27
	lea r10d, [r10 + rdx + 1518500249]
	rorx edx, r8d, 2
	mov r8d, edx
	and r8d, r9d
	andn r11d, r9d, ecx
	or r8d, r11d
	mov esi, dword ptr [rsp - 20]
	mov dword ptr [rsp - 112], esi
	add eax, esi
	add eax, r8d
	rorx r8d, r10d, 27
	lea r8d, [r8 + rax + 1518500249]
	rorx eax, r9d, 2
	mov r9d, eax
	and r9d, r10d
	andn r11d, r10d, edx
	or r9d, r11d
	mov edi, dword ptr [rsp - 16]
	add ecx, edi
	mov dword ptr [rsp - 68], edi
	add ecx, r9d
	rorx r9d, r8d, 27
	lea r9d, [r9 + rcx + 1518500249]
	rorx ecx, r10d, 2
	mov r10d, ecx
	and r10d, r8d
	andn r11d, r8d, eax
	or r10d, r11d
	mov esi, dword ptr [rsp - 12]
	mov dword ptr [rsp - 124], esi
	add edx, esi
	add edx, r10d
	rorx r10d, r9d, 27
	lea r10d, [r10 + rdx + 1518500249]
	rorx edx, r8d, 2
	mov r8d, edx
	and r8d, r9d
	andn r11d, r9d, ecx
	or r8d, r11d
	mov esi, dword ptr [rsp - 8]
	mov dword ptr [rsp - 116], esi
	add eax, esi
	add eax, r8d
	rorx r8d, r10d, 27
	lea r11d, [r8 + rax + 1518500249]
	rorx eax, r9d, 2
	mov r8d, eax
	and r8d, r10d
	andn r9d, r10d, edx
	or r8d, r9d
	mov esi, dword ptr [rsp - 4]
	mov dword ptr [rsp - 128], esi
	add ecx, esi
	add ecx, r8d
	rorx r8d, r11d, 27
	lea ecx, [r8 + rcx + 1518500249]
	rorx r8d, r10d, 2
	mov r9d, r8d
	and r9d, r11d
	andn r10d, r11d, eax
	or r9d, r10d
	mov esi, dword ptr [rsp]
	mov dword ptr [rsp - 120], esi
	add edx, esi
	add edx, r9d
	rorx r9d, ecx, 27
	lea r10d, [r9 + rdx + 1518500249]
	rorx edx, r11d, 2
	mov r9d, edx
	and r9d, ecx
	andn r11d, ecx, r8d
	or r9d, r11d
	mov esi, dword ptr [rsp + 4]
	add eax, esi
	mov dword ptr [rsp - 96], esi
	add eax, r9d
	rorx r9d, r10d, 27
	lea r11d, [r9 + rax + 1518500249]
	rorx ecx, ecx, 2
	mov eax, ecx
	and eax, r10d
	andn r9d, r10d, edx
	or eax, r9d
	mov ebp, dword ptr [rsp + 8]
	add r8d, ebp
	mov dword ptr [rsp - 100], ebp
	add r8d, eax
	rorx eax, r11d, 27
	lea r9d, [rax + r8 + 1518500249]
	rorx ebx, r10d, 2
	mov r8d, ebx
	and r8d, r11d
	andn r10d, r11d, ecx
	or r8d, r10d
	mov r14d, dword ptr [rsp + 12]
	add edx, r14d
	mov dword ptr [rsp - 104], r14d
	add edx, r8d
	rorx r8d, r9d, 27
	lea r8d, [r8 + rdx + 1518500249]
	rorx edx, r11d, 2
	mov r10d, edx
	and r10d, r9d
	andn r11d, r9d, ebx
	or r10d, r11d
	mov rax, r15
	xor eax, dword ptr [rsp - 64]
	xor edi, esi
	xor edi, eax
	rorx r15d, edi, 31
	add ecx, r15d
	mov dword ptr [rsp - 76], r15d
	add ecx, r10d
	rorx edi, r8d, 27
	lea edi, [rdi + rcx + 1518500249]
	rorx ecx, r9d, 2
	mov r10d, ecx
	and r10d, r8d
	andn r9d, r8d, edx
	or r10d, r9d
	mov esi, dword ptr [rsp - 108]
	xor esi, r12d
	mov r9d, dword ptr [rsp - 124]
	xor r9d, ebp
	xor r9d, esi
	rorx r11d, r9d, 31
	add ebx, r11d
	mov dword ptr [rsp - 80], r11d
	add ebx, r10d
	rorx esi, edi, 27
	lea eax, [rsi + rbx + 1518500249]
	rorx esi, r8d, 2
	mov r8d, esi
	and r8d, edi
	andn r10d, edi, ecx
	or r8d, r10d
	mov r9, qword ptr [rsp - 64]
	xor r9d, r13d
	mov r10d, dword ptr [rsp - 116]
	xor r10d, r14d
	xor r10d, r9d
	rorx r9d, r10d, 31
	add edx, r9d
	mov ebx, r9d
	mov dword ptr [rsp - 88], r9d
	add edx, r8d
	rorx r8d, eax, 27
	lea r8d, [r8 + rdx + 1518500249]
	rorx edx, edi, 2
	mov edi, edx
	and edi, eax
	andn r10d, eax, esi
	or edi, r10d
	mov r10d, dword ptr [rsp - 72]
	xor r12d, r10d
	xor r12d, dword ptr [rsp - 128]
	xor r12d, r15d
	rorx r15d, r12d, 31
	add ecx, r15d
	add ecx, edi
	rorx edi, r8d, 27
	lea edi, [rdi + rcx + 1518500249]
	rorx eax, eax, 2
	mov ecx, eax
	xor ecx, edx
	xor ecx, r8d
	mov r9d, dword ptr [rsp - 92]
	xor r13d, r9d
	xor r13d, dword ptr [rsp - 120]
	xor r13d, r11d
	rorx r12d, r13d, 31
	add esi, r12d
	add esi, ecx
	rorx ecx, edi, 27
	lea esi, [rcx + rsi + 1859775393]
	rorx ecx, r8d, 2
	mov r8d, ecx
	xor r8d, eax
	xor r8d, edi
	mov ebp, dword ptr [rsp - 112]
	xor r10d, ebp
	xor r10d, dword ptr [rsp - 96]
	xor r10d, ebx
	rorx r14d, r10d, 31
	add edx, r14d
	add edx, r8d
	rorx r8d, esi, 27
	lea r8d, [r8 + rdx + 1859775393]
	rorx edx, edi, 2
	mov edi, edx
	xor edi, ecx
	xor edi, esi
	mov r10d, dword ptr [rsp - 68]
	xor r9d, r10d
	xor r9d, dword ptr [rsp - 100]
	xor r9d, r15d
	rorx r13d, r9d, 31
	add eax, r13d
	add eax, edi
	rorx edi, r8d, 27
	lea edi, [rdi + rax + 1859775393]
	rorx eax, esi, 2
	mov esi, eax
	xor esi, edx
	xor esi, r8d
	mov r9d, ebp
	mov r11d, dword ptr [rsp - 124]
	xor r9d, r11d
	mov ebp, r11d
	xor r9d, dword ptr [rsp - 104]
	xor r9d, r12d
	rorx r9d, r9d, 31
	add ecx, r9d
	mov ebx, r9d
	mov dword ptr [rsp - 84], r9d
	add ecx, esi
	rorx esi, edi, 27
	lea esi, [rsi + rcx + 1859775393]
	rorx ecx, r8d, 2
	mov r8d, ecx
	xor r8d, eax
	xor r8d, edi
	mov r11d, dword ptr [rsp - 116]
	mov r9d, r10d
	xor r9d, r11d
	xor r9d, dword ptr [rsp - 76]
	xor r9d, r14d
	rorx r9d, r9d, 31
	mov dword ptr [rsp - 112], r9d
	add edx, r9d
	add edx, r8d
	rorx r8d, esi, 27
	lea r8d, [r8 + rdx + 1859775393]
	rorx edx, edi, 2
	mov edi, edx
	xor edi, ecx
	xor edi, esi
	mov r10d, dword ptr [rsp - 128]
	mov r9d, ebp
	xor r9d, r10d
	xor r9d, dword ptr [rsp - 80]
	xor r9d, r13d
	rorx r9d, r9d, 31
	mov dword ptr [rsp - 108], r9d
	add eax, r9d
	add eax, edi
	rorx edi, r8d, 27
	lea edi, [rdi + rax + 1859775393]
	rorx eax, esi, 2
	mov esi, eax
	xor esi, edx
	xor esi, r8d
	mov r9d, r11d
	mov r11d, dword ptr [rsp - 120]
	xor r9d, r11d
	xor r9d, dword ptr [rsp - 88]
	xor r9d, ebx
	rorx r9d, r9d, 31
	add ecx, r9d
	mov ebp, r9d
	mov dword ptr [rsp - 72], r9d
	add ecx, esi
	rorx esi, edi, 27
	lea esi, [rsi + rcx + 1859775393]
	rorx ecx, r8d, 2
	mov r8d, ecx
	xor r8d, eax
	xor r8d, edi
	mov r9d, r10d
	mov r10d, dword ptr [rsp - 96]
	xor r9d, r10d
	xor r9d, r15d
	xor r9d, dword ptr [rsp - 112]
	rorx r9d, r9d, 31
	mov dword ptr [rsp - 124], r9d
	add edx, r9d
	add edx, r8d
	rorx r8d, esi, 27
	lea r8d, [r8 + rdx + 1859775393]
	rorx edx, edi, 2
	mov edi, edx
	xor edi, ecx
	xor edi, esi
	mov r9d, r11d
	mov r11d, dword ptr [rsp - 100]
	xor r9d, r11d
	xor r9d, r12d
	xor r9d, dword ptr [rsp - 108]
	rorx r9d, r9d, 31
	mov dword ptr [rsp - 120], r9d
	add eax, r9d
	add eax, edi
	rorx edi, r8d, 27
	lea edi, [rdi + rax + 1859775393]
	rorx r9d, esi, 2
	mov esi, r9d
	xor esi, edx
	xor esi, r8d
	mov eax, r10d
	mov ebx, dword ptr [rsp - 104]
	xor eax, ebx
	xor eax, r14d
	xor eax, ebp
	rorx ebp, eax, 31
	add ecx, ebp
	mov dword ptr [rsp - 92], ebp
	add ecx, esi
	rorx esi, edi, 27
	lea esi, [rsi + rcx + 1859775393]
	rorx ecx, r8d, 2
	mov r8d, ecx
	xor r8d, r9d
	xor r8d, edi
	mov r10d, dword ptr [rsp - 76]
	xor r11d, r10d
	xor r11d, r13d
	xor r11d, dword ptr [rsp - 124]
	rorx eax, r11d, 31
	mov dword ptr [rsp - 64], eax
	add edx, eax
	add edx, r8d
	rorx r8d, esi, 27
	lea r8d, [r8 + rdx + 1859775393]
	rorx edx, edi, 2
	mov edi, edx
	xor edi, ecx
	xor edi, esi
	mov eax, ebx
	mov ebx, dword ptr [rsp - 80]
	xor eax, ebx
	xor eax, dword ptr [rsp - 84]
	xor eax, dword ptr [rsp - 120]
	rorx eax, eax, 31
	mov dword ptr [rsp - 116], eax
	add r9d, eax
	add r9d, edi
	rorx edi, r8d, 27
	lea edi, [rdi + r9 + 1859775393]
	mov r9d, r10d
	mov dword ptr [rsp - 48], r10d
	rorx eax, esi, 2
	mov esi, eax
	xor esi, edx
	xor esi, r8d
	mov r10d, dword ptr [rsp - 88]
	xor r9d, r10d
	xor r9d, dword ptr [rsp - 112]
	xor r9d, ebp
	rorx r11d, r9d, 31
	add ecx, r11d
	mov ebp, r11d
	mov dword ptr [rsp - 104], r11d
	add ecx, esi
	rorx esi, edi, 27
	lea r11d, [rsi + rcx + 1859775393]
	mov r9d, ebx
	mov dword ptr [rsp - 44], ebx
	rorx ecx, r8d, 2
	mov esi, ecx
	xor esi, eax
	xor esi, edi
	xor r9d, r15d
	xor r9d, dword ptr [rsp - 108]
	xor r9d, dword ptr [rsp - 64]
	rorx r8d, r9d, 31
	add edx, r8d
	mov dword ptr [rsp - 100], r8d
	add edx, esi
	rorx esi, r11d, 27
	lea r9d, [rsi + rdx + 1859775393]
	mov dword ptr [rsp - 40], r10d
	rorx edx, edi, 2
	mov esi, edx
	xor esi, ecx
	xor esi, r11d
	xor r10d, r12d
	xor r10d, dword ptr [rsp - 72]
	xor r10d, dword ptr [rsp - 116]
	rorx edi, r10d, 31
	mov dword ptr [rsp - 128], edi
	add eax, edi
	add eax, esi
	rorx esi, r9d, 27
	lea edi, [rsi + rax + 1859775393]
	mov dword ptr [rsp - 36], r15d
	rorx eax, r11d, 2
	mov esi, eax
	xor esi, edx
	xor esi, r9d
	xor r15d, r14d
	xor r15d, dword ptr [rsp - 124]
	xor r15d, ebp
	rorx r10d, r15d, 31
	add ecx, r10d
	mov dword ptr [rsp - 80], r10d
	add ecx, esi
	rorx esi, edi, 27
	lea r11d, [rsi + rcx + 1859775393]
	mov dword ptr [rsp - 32], r12d
	rorx ecx, r9d, 2
	mov esi, ecx
	xor esi, eax
	xor esi, edi
	xor r12d, r13d
	xor r12d, dword ptr [rsp - 120]
	xor r12d, r8d
	rorx r12d, r12d, 31
	add edx, r12d
	add edx, esi
	rorx esi, r11d, 27
	lea ebx, [rsi + rdx + 1859775393]
	mov dword ptr [rsp - 28], r14d
	rorx edx, edi, 2
	mov esi, edx
	xor esi, ecx
	xor esi, r11d
	mov ebp, dword ptr [rsp - 84]
	xor r14d, ebp
	xor r14d, dword ptr [rsp - 92]
	xor r14d, dword ptr [rsp - 128]
	rorx r15d, r14d, 31
	add eax, r15d
	mov dword ptr [rsp - 76], r15d
	add eax, esi
	rorx esi, ebx, 27
	lea esi, [rsi + rax + 1859775393]
	mov dword ptr [rsp - 24], r13d
	rorx edi, r11d, 2
	mov eax, edi
	xor eax, edx
	xor eax, ebx
	mov r11d, dword ptr [rsp - 112]
	xor r13d, r11d
	xor r13d, dword ptr [rsp - 64]
	xor r13d, r10d
	rorx r14d, r13d, 31
	add ecx, r14d
	mov dword ptr [rsp - 88], r14d
	add ecx, eax
	rorx eax, esi, 27
	lea r9d, [rax + rcx + 1859775393]
	mov r8d, ebp
	mov dword ptr [rsp - 20], ebp
	rorx eax, ebx, 2
	mov ecx, eax
	xor ecx, edi
	xor ecx, esi
	mov r10d, dword ptr [rsp - 108]
	xor r8d, r10d
	xor r8d, dword ptr [rsp - 116]
	xor r8d, r12d
	rorx r8d, r8d, 31
	add edx, r8d
	mov r13d, r8d
	mov dword ptr [rsp - 96], r8d
	add edx, ecx
	rorx ecx, r9d, 27
	lea ecx, [rcx + rdx + 1859775393]
	rorx edx, esi, 2
	mov esi, r9d
	and esi, edx
	mov r8d, r9d
	or r8d, edx
	and r8d, eax
	or r8d, esi
	mov esi, r11d
	mov dword ptr [rsp - 16], r11d
	mov ebx, dword ptr [rsp - 72]
	xor esi, ebx
	xor esi, dword ptr [rsp - 104]
	xor esi, r15d
	rorx esi, esi, 31
	add edi, esi
	mov ebp, esi
	mov dword ptr [rsp - 112], esi
	add edi, r8d
	rorx esi, ecx, 27
	lea esi, [rsi + rdi - 1894007588]
	rorx edi, r9d, 2
	mov r8d, ecx
	and r8d, edi
	mov r9d, ecx
	or r9d, edi
	and r9d, edx
	or r9d, r8d
	mov r8d, r10d
	mov dword ptr [rsp - 12], r10d
	mov r11d, dword ptr [rsp - 124]
	xor r8d, r11d
	xor r8d, dword ptr [rsp - 100]
	xor r8d, r14d
	rorx r15d, r8d, 31
	add eax, r15d
	mov dword ptr [rsp - 68], r15d
	add eax, r9d
	rorx r8d, esi, 27
	lea eax, [r8 + rax - 1894007588]
	rorx r10d, ecx, 2
	mov ecx, esi
	and ecx, r10d
	mov r8d, esi
	or r8d, r10d
	and r8d, edi
	or r8d, ecx
	mov ecx, ebx
	mov dword ptr [rsp - 8], ebx
	mov r9d, dword ptr [rsp - 120]
	xor ecx, r9d
	xor ecx, dword ptr [rsp - 128]
	xor ecx, r13d
	rorx ecx, ecx, 31
	add edx, ecx
	mov r13d, ecx
	mov dword ptr [rsp - 84], ecx
	add edx, r8d
	rorx ecx, eax, 27
	lea ecx, [rcx + rdx - 1894007588]
	rorx edx, esi, 2
	mov esi, eax
	and esi, edx
	mov r8d, eax
	or r8d, edx
	and r8d, r10d
	or r8d, esi
	mov esi, r11d
	mov dword ptr [rsp - 4], r11d
	mov ebx, dword ptr [rsp - 92]
	xor esi, ebx
	xor esi, dword ptr [rsp - 80]
	xor esi, ebp
	rorx r14d, esi, 31
	add edi, r14d
	mov dword ptr [rsp - 124], r14d
	add edi, r8d
	rorx esi, ecx, 27
	lea esi, [rsi + rdi - 1894007588]
	rorx edi, eax, 2
	mov eax, ecx
	and eax, edi
	mov r8d, ecx
	or r8d, edi
	and r8d, edx
	or r8d, eax
	mov eax, r9d
	mov dword ptr [rsp], r9d
	mov r11d, dword ptr [rsp - 64]
	xor eax, r11d
	xor eax, r12d
	xor eax, r15d
	rorx ebp, eax, 31
	add r10d, ebp
	mov dword ptr [rsp - 120], ebp
	add r10d, r8d
	rorx eax, esi, 27
	lea r8d, [rax + r10 - 1894007588]
	rorx eax, ecx, 2
	mov ecx, esi
	and ecx, eax
	mov r9d, esi
	or r9d, eax
	and r9d, edi
	or r9d, ecx
	mov dword ptr [rsp + 4], ebx
	mov r10d, dword ptr [rsp - 116]
	xor ebx, r10d
	xor ebx, dword ptr [rsp - 76]
	xor ebx, r13d
	rorx r13d, ebx, 31
	add edx, r13d
	add edx, r9d
	rorx ecx, r8d, 27
	lea ecx, [rcx + rdx - 1894007588]
	rorx edx, esi, 2
	mov esi, r8d
	and esi, edx
	mov r9d, r8d
	or r9d, edx
	and r9d, eax
	or r9d, esi
	mov esi, r11d
	mov dword ptr [rsp + 8], r11d
	mov ebx, dword ptr [rsp - 104]
	xor esi, ebx
	xor esi, dword ptr [rsp - 88]
	xor esi, r14d
	rorx esi, esi, 31
	add edi, esi
	mov r15d, esi
	mov dword ptr [rsp - 64], esi
	add edi, r9d
	rorx esi, ecx, 27
	lea esi, [rsi + rdi - 1894007588]
	rorx edi, r8d, 2
	mov r8d, ecx
	and r8d, edi
	mov r9d, ecx
	or r9d, edi
	and r9d, edx
	or r9d, r8d
	mov r8d, r10d
	mov r11d, dword ptr [rsp - 100]
	xor r8d, r11d
	xor r8d, dword ptr [rsp - 96]
	xor r8d, ebp
	rorx r8d, r8d, 31
	add eax, r8d
	mov ebp, r8d
	mov dword ptr [rsp - 116], r8d
	add eax, r9d
	rorx r8d, esi, 27
	lea r8d, [r8 + rax - 1894007588]
	rorx r9d, ecx, 2
	mov ecx, esi
	and ecx, r9d
	mov r10d, esi
	or r10d, r9d
	and r10d, edi
	or r10d, ecx
	mov ecx, ebx
	mov ebx, dword ptr [rsp - 128]
	xor ecx, ebx
	xor ecx, dword ptr [rsp - 112]
	mov dword ptr [rsp - 52], r13d
	xor ecx, r13d
	rorx r14d, ecx, 31
	add edx, r14d
	mov dword ptr [rsp - 108], r14d
	add edx, r10d
	rorx ecx, r8d, 27
	lea r10d, [rcx + rdx - 1894007588]
	rorx edx, esi, 2
	mov ecx, r8d
	and ecx, edx
	mov esi, r8d
	or esi, edx
	and esi, r9d
	or esi, ecx
	mov ecx, r11d
	mov r11d, dword ptr [rsp - 80]
	xor ecx, r11d
	xor ecx, dword ptr [rsp - 68]
	xor ecx, r15d
	rorx ecx, ecx, 31
	add edi, ecx
	mov r15d, ecx
	mov dword ptr [rsp - 100], ecx
	add edi, esi
	rorx ecx, r10d, 27
	lea esi, [rcx + rdi - 1894007588]
	rorx ecx, r8d, 2
	mov edi, r10d
	and edi, ecx
	mov r8d, r10d
	or r8d, ecx
	and r8d, edx
	or r8d, edi
	xor ebx, r12d
	xor ebx, dword ptr [rsp - 84]
	xor ebx, ebp
	rorx eax, ebx, 31
	mov dword ptr [rsp - 128], eax
	add r9d, eax
	add r9d, r8d
	rorx edi, esi, 27
	lea edi, [rdi + r9 - 1894007588]
	rorx eax, r10d, 2
	mov r8d, esi
	and r8d, eax
	mov r10d, esi
	or r10d, eax
	and r10d, ecx
	or r10d, r8d
	mov r9d, dword ptr [rsp - 76]
	mov r8d, r11d
	xor r8d, r9d
	xor r8d, dword ptr [rsp - 124]
	xor r8d, r14d
	rorx ebp, r8d, 31
	add edx, ebp
	mov dword ptr [rsp - 104], ebp
	add edx, r10d
	rorx r8d, edi, 27
	lea r8d, [r8 + rdx - 1894007588]
	rorx edx, esi, 2
	mov esi, edi
	and esi, edx
	mov r10d, edi
	or r10d, edx
	and r10d, eax
	or r10d, esi
	mov r11d, dword ptr [rsp - 88]
	xor r12d, r11d
	xor r12d, dword ptr [rsp - 120]
	xor r12d, r15d
	rorx r12d, r12d, 31
	add ecx, r12d
	mov dword ptr [rsp - 92], r12d
	add ecx, r10d
	rorx esi, r8d, 27
	lea esi, [rsi + rcx - 1894007588]
	rorx ecx, edi, 2
	mov edi, r8d
	and edi, ecx
	mov r10d, r8d
	or r10d, ecx
	and r10d, edx
	or r10d, edi
	mov edi, r9d
	mov ebx, dword ptr [rsp - 96]
	xor edi, ebx
	xor edi, r13d
	xor edi, dword ptr [rsp - 128]
	rorx r13d, edi, 31
	add eax, r13d
	mov dword ptr [rsp - 72], r13d
	add eax, r10d
	rorx edi, esi, 27
	lea edi, [rdi + rax - 1894007588]
	rorx eax, r8d, 2
	mov r8d, esi
	and r8d, eax
	mov r10d, esi
	or r10d, eax
	and r10d, ecx
	or r10d, r8d
	mov r8d, r11d
	mov r14d, dword ptr [rsp - 112]
	xor r8d, r14d
	xor r8d, dword ptr [rsp - 64]
	xor r8d, ebp
	rorx r8d, r8d, 31
	mov dword ptr [rsp - 88], r8d
	add edx, r8d
	add edx, r10d
	rorx r8d, edi, 27
	lea r8d, [r8 + rdx - 1894007588]
	rorx edx, esi, 2
	mov esi, edi
	and esi, edx
	mov r11d, edi
	or r11d, edx
	and r11d, eax
	or r11d, esi
	mov r15d, dword ptr [rsp - 68]
	mov esi, ebx
	xor esi, r15d
	xor esi, dword ptr [rsp - 116]
	xor esi, r12d
	rorx esi, esi, 31
	add ecx, esi
	mov ebx, esi
	mov dword ptr [rsp - 96], esi
	add ecx, r11d
	rorx esi, r8d, 27
	lea esi, [rsi + rcx - 1894007588]
	rorx ecx, edi, 2
	mov edi, r8d
	and edi, ecx
	mov r11d, r8d
	or r11d, ecx
	and r11d, edx
	or r11d, edi
	mov r9d, dword ptr [rsp - 84]
	xor r14d, r9d
	xor r14d, dword ptr [rsp - 108]
	xor r14d, r13d
	rorx edi, r14d, 31
	add eax, edi
	mov r12d, edi
	mov dword ptr [rsp - 76], edi
	add eax, r11d
	rorx edi, esi, 27
	lea ebp, [rdi + rax - 1894007588]
	rorx eax, r8d, 2
	mov edi, esi
	and edi, eax
	mov r8d, esi
	or r8d, eax
	and r8d, ecx
	or r8d, edi
	mov r10d, dword ptr [rsp - 124]
	mov edi, r15d
	xor edi, r10d
	xor edi, dword ptr [rsp - 100]
	mov r15d, dword ptr [rsp - 88]
	xor edi, r15d
	rorx edi, edi, 31
	add edx, edi
	mov r14d, edi
	add edx, r8d
	rorx edi, ebp, 27
	lea r8d, [rdi + rdx - 1894007588]
	rorx edx, esi, 2
	mov esi, ebp
	and esi, edx
	mov edi, ebp
	or edi, edx
	and edi, eax
	or edi, esi
	mov esi, r9d
	mov r9d, dword ptr [rsp - 120]
	xor esi, r9d
	xor esi, dword ptr [rsp - 128]
	xor esi, ebx
	rorx esi, esi, 31
	add ecx, esi
	mov ebx, esi
	mov dword ptr [rsp - 112], esi
	add ecx, edi
	rorx esi, r8d, 27
	lea esi, [rsi + rcx - 1894007588]
	rorx ecx, ebp, 2
	mov edi, r8d
	and edi, ecx
	mov ebp, r8d
	or ebp, ecx
	and ebp, edx
	or ebp, edi
	mov edi, r10d
	mov r10d, dword ptr [rsp - 52]
	xor edi, r10d
	xor edi, dword ptr [rsp - 104]
	xor edi, r12d
	rorx edi, edi, 31
	mov dword ptr [rsp - 84], edi
	add eax, edi
	add eax, ebp
	rorx edi, esi, 27
	lea edi, [rdi + rax - 1894007588]
	rorx eax, r8d, 2
	mov r8d, eax
	xor r8d, ecx
	xor r8d, esi
	mov r11d, dword ptr [rsp - 64]
	xor r9d, r11d
	xor r9d, dword ptr [rsp - 92]
	xor r9d, r14d
	mov dword ptr [rsp - 68], r14d
	rorx r9d, r9d, 31
	add edx, r9d
	mov r13d, r9d
	mov dword ptr [rsp - 124], r9d
	add edx, r8d
	rorx r8d, edi, 27
	lea r8d, [r8 + rdx - 899497514]
	rorx edx, esi, 2
	mov esi, edx
	xor esi, eax
	xor esi, edi
	mov r9d, r10d
	mov ebp, dword ptr [rsp - 116]
	xor r9d, ebp
	xor r9d, dword ptr [rsp - 72]
	xor r9d, ebx
	rorx r9d, r9d, 31
	add ecx, r9d
	mov r12d, r9d
	mov dword ptr [rsp - 120], r9d
	add ecx, esi
	rorx esi, r8d, 27
	lea esi, [rsi + rcx - 899497514]
	rorx ecx, edi, 2
	mov edi, ecx
	xor edi, edx
	xor edi, r8d
	mov r10d, dword ptr [rsp - 108]
	xor r11d, r10d
	xor r11d, r15d
	mov r15d, dword ptr [rsp - 84]
	xor r11d, r15d
	rorx ebx, r11d, 31
	add eax, ebx
	mov dword ptr [rsp - 64], ebx
	add eax, edi
	rorx edi, esi, 27
	lea edi, [rdi + rax - 899497514]
	rorx eax, r8d, 2
	mov r8d, eax
	xor r8d, ecx
	xor r8d, esi
	mov r11d, dword ptr [rsp - 100]
	mov r9d, ebp
	xor r9d, r11d
	xor r9d, dword ptr [rsp - 96]
	xor r9d, r13d
	rorx ebp, r9d, 31
	add edx, ebp
	mov dword ptr [rsp - 80], ebp
	add edx, r8d
	rorx r8d, edi, 27
	lea edx, [r8 + rdx - 899497514]
	rorx r13d, esi, 2
	mov esi, r13d
	xor esi, eax
	xor esi, edi
	mov r8d, r10d
	mov r10d, dword ptr [rsp - 128]
	xor r8d, r10d
	xor r8d, dword ptr [rsp - 76]
	xor r8d, r12d
	rorx r8d, r8d, 31
	add ecx, r8d
	mov r12d, r8d
	mov dword ptr [rsp - 108], r8d
	add ecx, esi
	rorx esi, edx, 27
	lea esi, [rsi + rcx - 899497514]
	rorx ecx, edi, 2
	mov edi, ecx
	xor edi, r13d
	xor edi, edx
	mov r8d, r11d
	mov r11d, dword ptr [rsp - 104]
	xor r8d, r11d
	xor r8d, r14d
	xor r8d, ebx
	rorx r9d, r8d, 31
	add eax, r9d
	mov dword ptr [rsp - 116], r9d
	add eax, edi
	rorx edi, esi, 27
	lea r8d, [rdi + rax - 899497514]
	rorx edx, edx, 2
	mov eax, edx
	xor eax, ecx
	xor eax, esi
	mov edi, r10d
	mov r10d, dword ptr [rsp - 92]
	xor edi, r10d
	xor edi, dword ptr [rsp - 112]
	xor edi, ebp
	rorx ebp, edi, 31
	add r13d, ebp
	mov dword ptr [rsp - 52], ebp
	add r13d, eax
	rorx eax, r8d, 27
	lea r13d, [rax + r13 - 899497514]
	rorx eax, esi, 2
	mov esi, eax
	xor esi, edx
	xor esi, r8d
	mov edi, r11d
	mov r11d, dword ptr [rsp - 72]
	xor edi, r11d
	xor edi, r15d
	xor edi, r12d
	rorx edi, edi, 31
	add ecx, edi
	mov r15d, edi
	mov dword ptr [rsp - 100], edi
	add ecx, esi
	rorx esi, r13d, 27
	lea esi, [rsi + rcx - 899497514]
	rorx ecx, r8d, 2
	mov edi, ecx
	xor edi, eax
	xor edi, r13d
	mov r8d, r10d
	mov ebx, dword ptr [rsp - 88]
	xor r8d, ebx
	xor r8d, dword ptr [rsp - 124]
	xor r8d, r9d
	rorx r14d, r8d, 31
	add edx, r14d
	mov dword ptr [rsp - 104], r14d
	add edx, edi
	rorx edi, esi, 27
	lea r8d, [rdi + rdx - 899497514]
	rorx edx, r13d, 2
	mov edi, edx
	xor edi, ecx
	xor edi, esi
	mov r10d, r11d
	mov r11d, dword ptr [rsp - 96]
	xor r10d, r11d
	xor r10d, dword ptr [rsp - 120]
	xor r10d, ebp
	rorx r12d, r10d, 31
	add eax, r12d
	mov dword ptr [rsp - 92], r12d
	add eax, edi
	rorx edi, r8d, 27
	lea edi, [rdi + rax - 899497514]
	rorx r13d, esi, 2
	mov eax, r13d
	xor eax, edx
	xor eax, r8d
	mov esi, ebx
	mov ebx, dword ptr [rsp - 76]
	xor esi, ebx
	xor esi, dword ptr [rsp - 64]
	xor esi, r15d
	rorx r9d, esi, 31
	add ecx, r9d
	add ecx, eax
	rorx eax, edi, 27
	lea r15d, [rax + rcx - 899497514]
	rorx eax, r8d, 2
	mov ecx, eax
	xor ecx, r13d
	xor ecx, edi
	mov esi, r11d
	mov r11d, dword ptr [rsp - 68]
	xor esi, r11d
	xor esi, dword ptr [rsp - 80]
	xor esi, r14d
	rorx esi, esi, 31
	mov dword ptr [rsp - 128], esi
	add edx, esi
	add edx, ecx
	rorx ecx, r15d, 27
	lea ecx, [rcx + rdx - 899497514]
	rorx r10d, edi, 2
	mov edx, r10d
	xor edx, eax
	xor edx, r15d
	mov ebp, dword ptr [rsp - 112]
	mov esi, ebx
	xor esi, ebp
	mov r14d, dword ptr [rsp - 108]
	xor esi, r14d
	xor esi, r12d
	rorx esi, esi, 31
	add r13d, esi
	add r13d, edx
	rorx edx, ecx, 27
	lea r12d, [rdx + r13 - 899497514]
	rorx r8d, r15d, 2
	mov edi, r8d
	xor edi, r10d
	xor edi, ecx
	mov edx, dword ptr [rsp - 84]
	mov ebx, r11d
	xor ebx, edx
	mov r11d, dword ptr [rsp - 116]
	xor ebx, r11d
	xor ebx, r9d
	rorx r13d, ebx, 31
	add eax, r13d
	add eax, edi
	mov ebx, r12d
	mov dword ptr [rsp - 96], r12d
	rorx edi, r12d, 27
	lea r12d, [rdi + rax - 899497514]
	mov dword ptr [rsp - 48], r14d
	mov dword ptr [rsp - 44], r11d
	mov eax, dword ptr [rsp - 52]
	mov dword ptr [rsp - 40], eax
	mov r15d, dword ptr [rsp - 124]
	mov r11d, ebp
	xor r11d, r15d
	xor r11d, eax
	rorx edi, ecx, 2
	mov ecx, edi
	xor ecx, r8d
	xor ecx, ebx
	mov ebp, dword ptr [rsp - 128]
	xor r11d, ebp
	rorx r14d, r11d, 31
	add r10d, r14d
	add r10d, ecx
	rorx ecx, r12d, 27
	lea r11d, [rcx + r10 - 899497514]
	mov eax, dword ptr [rsp - 100]
	mov dword ptr [rsp - 36], eax
	mov ecx, edx
	mov ebx, dword ptr [rsp - 120]
	xor ecx, ebx
	xor ecx, eax
	mov edx, dword ptr [rsp - 104]
	mov dword ptr [rsp - 32], edx
	mov eax, dword ptr [rsp - 92]
	mov dword ptr [rsp - 28], eax
	mov dword ptr [rsp - 24], r9d
	mov dword ptr [rsp - 20], ebp
	mov dword ptr [rsp - 16], esi
	xor ecx, esi
	mov esi, ecx
	mov ecx, r15d
	mov r10d, dword ptr [rsp - 64]
	xor ecx, r10d
	xor ecx, edx
	mov dword ptr [rsp - 12], r13d
	xor ecx, r13d
	mov edx, ecx
	mov ebp, dword ptr [rsp - 80]
	mov ecx, ebx
	xor ecx, ebp
	xor ecx, eax
	mov dword ptr [rsp - 8], r14d
	xor ecx, r14d
	mov r15d, ecx
	mov eax, dword ptr [rsp - 108]
	xor eax, r10d
	xor eax, r9d
	rorx ecx, dword ptr [rsp - 96], 2
	rorx r10d, esi, 31
	mov dword ptr [rsp - 4], r10d
	rorx esi, edx, 31
	mov dword ptr [rsp], esi
	rorx ebx, r12d, 2
	rorx edx, r11d, 2
	mov r14d, edx
	xor r14d, ebx
	rorx r15d, r15d, 31
	mov dword ptr [rsp + 4], r15d
	xor eax, r10d
	rorx r9d, eax, 31
	mov dword ptr [rsp + 8], r9d
	add r9d, ebx
	xor ebx, ecx
	add r15d, ecx
	xor ecx, edi
	xor ecx, r12d
	add r8d, r10d
	add r8d, ecx
	rorx eax, r11d, 27
	lea eax, [rax + r8 - 899497514]
	xor ebx, r11d
	add edi, esi
	add edi, ebx
	rorx ecx, eax, 27
	lea edi, [rcx + rdi - 899497514]
	xor r14d, eax
	add r15d, r14d
	rorx ecx, edi, 27
	lea ecx, [rcx + r15 - 899497514]
	rorx eax, eax, 2
	mov r8d, eax
	xor r8d, edx
	xor r8d, edi
	add r9d, r8d
	rorx r8d, ecx, 27
	lea r10d, [r8 + r9 - 899497514]
	add r9d, r8d
	mov r8d, dword ptr [rsp - 116]
	xor r8d, ebp
	xor r8d, dword ptr [rsp - 128]
	xor r8d, esi
	rorx edi, edi, 2
	rorx esi, r8d, 31
	mov r8, qword ptr [rsp + 24]
	add r8d, esi
	add r8d, edx
	mov edx, edi
	xor edx, eax
	xor edx, ecx
	add r8d, edx
	rorx edx, r10d, 27
	lea edx, [rdx + r8 - 899497514]
	mov r8, qword ptr [rsp + 48]
	mov dword ptr [r8], edx
	mov rdx, qword ptr [rsp + 40]
	lea edx, [rdx + r9 - 899497514]
	mov dword ptr [r8 + 4], edx
	rorx ecx, ecx, 2
	add ecx, dword ptr [rsp + 32]
	mov dword ptr [r8 + 8], ecx
	add edi, dword ptr [rsp + 16]
	mov dword ptr [r8 + 12], edi
	add eax, dword ptr [rsp + 20]
	mov dword ptr [r8 + 16], eax
	mov dword ptr [rsp + 12], esi
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size SHA1Transform, . - SHA1Transform
.endif

.ifndef FROM_C_kernel_get_fw_version
	.section .text.kernel_get_fw_version,"ax",@progbits
	.globl kernel_get_fw_version
	.type kernel_get_fw_version,@function
kernel_get_fw_version:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov qword ptr [rbp - 16], 0
	xor ebx, ebx
	lea rcx, [rbp - 16]
	mov edi, 649
	mov esi, 2
	mov edx, 8
	xor eax, eax
	.byte 0x67,0xe8,0x55,0xe2,0xff,0xff
	test rax, rax
	jne .L9acdc
	mov rax, qword ptr [rbp - 16]
	test rax, rax
	je .L9acdc
	mov ebx, dword ptr [rax + 20]
.L9acdc:
	mov eax, ebx
	add rsp, 8
	pop rbx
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
	.size kernel_get_fw_version, . - kernel_get_fw_version
.endif

.ifndef FROM_C___kernel_init
	.section .text.__kernel_init,"ax",@progbits
	.globl __kernel_init
	.type __kernel_init,@function
__kernel_init:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rcx, qword ptr [rdi + 16]
	mov edx, dword ptr [rcx]
	mov dword ptr [rip + rw_pair_0], edx
	mov eax, 4294967287
	test edx, edx
	js .L9ba06
	mov ecx, dword ptr [rcx + 4]
	mov dword ptr [rip + rw_pair_1], ecx
	test ecx, ecx
	js .L9ba06
	mov rcx, qword ptr [rdi + 8]
	mov edx, dword ptr [rcx]
	mov dword ptr [rip + rw_pipe_0], edx
	test edx, edx
	js .L9ba06
	mov ecx, dword ptr [rcx + 4]
	mov dword ptr [rip + rw_pipe_1], ecx
	test ecx, ecx
	js .L9ba06
	mov rcx, qword ptr [rdi + 24]
	mov qword ptr [rip + pipe_addr], rcx
	mov eax, 4294967282
	test rcx, rcx
	je .L9ba06
	mov rcx, qword ptr [rdi + 32]
	lea rbx, [rip + data_7c7588]
	mov qword ptr [rbx], rcx
	test rcx, rcx
	je .L9ba06
	mov qword ptr [rbp - 32], 0
	xor r14d, r14d
	lea rcx, [rbp - 32]
	mov edi, 649
	mov esi, 2
	mov edx, 8
	xor eax, eax
	.byte 0x67,0xe8,0x80,0xe1,0xff,0xff
	test rax, rax
	jne .L9adb2
	mov rax, qword ptr [rbp - 32]
	test rax, rax
	je .L9adb2
	mov r14d, dword ptr [rax + 20]
.L9adb2:
	and r14d, 4294901760
	mov eax, 4294967218
	cmp r14d, 123797503
	jg .L9ae70
	cmp r14d, 52428799
	jle .L9aed0
	cmp r14d, 84934655
	jle .L9b002
	cmp r14d, 117440511
	jg .L9b0c7
	cmp r14d, 100663295
	jle .L9b6bd
	cmp r14d, 100663296
	je .L9ae1e
	cmp r14d, 100794368
	je .L9ae1e
	cmp r14d, 105906176
	jne .L9ba06
.L9ae1e:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 12976128]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 42376480]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 106522860]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 108655888]
	lea rdx, [rip + data_7c75a8]
	mov qword ptr [rdx], rcx
	add rax, 33265352
	jmp .L9b85f
.L9ae70:
	cmp r14d, 291504127
	jle .L9af23
	cmp r14d, 322961407
	jle .L9b048
	cmp r14d, 337641471
	jg .L9b100
	cmp r14d, 325058559
	jle .L9b72f
	cmp r14d, 325058560
	je .L9ba1c
	cmp r14d, 335544320
	je .L9b812
	cmp r14d, 336592896
	je .L9b812
	jmp .L9ba06
.L9aed0:
	cmp r14d, 33554431
	jg .L9af76
	cmp r14d, 17825791
	jle .L9b139
	cmp r14d, 17956863
	jle .L9b42c
	cmp r14d, 17956864
	je .L9b442
	cmp r14d, 18022400
	je .L9b442
	cmp r14d, 18087936
	je .L9b442
	jmp .L9ba06
.L9af23:
	cmp r14d, 157286399
	jg .L9afbc
	cmp r14d, 140509183
	jle .L9b165
	cmp r14d, 151322623
	jle .L9b494
	cmp r14d, 151322624
	je .L9b286
	cmp r14d, 153092096
	je .L9b286
	cmp r14d, 155189248
	je .L9b286
	jmp .L9ba06
.L9af76:
	cmp r14d, 36700159
	jle .L9b191
	cmp r14d, 40894463
	jle .L9b51d
	cmp r14d, 40894464
	je .L9b533
	cmp r14d, 50331648
	je .L9b20c
	cmp r14d, 51380224
	je .L9b20c
	jmp .L9ba06
.L9afbc:
	cmp r14d, 272629759
	jle .L9b1bd
	cmp r14d, 285212671
	jle .L9b585
	cmp r14d, 285212672
	je .L9b2c8
	cmp r14d, 287309824
	je .L9b2c8
	cmp r14d, 289406976
	je .L9b2c8
	jmp .L9ba06
.L9b002:
	cmp r14d, 67305471
	jle .L9b1e9
	cmp r14d, 72417279
	jle .L9b5ed
	cmp r14d, 72417280
	je .L9b603
	cmp r14d, 83886080
	je .L9b6d3
	cmp r14d, 84017152
	je .L9b6d3
	jmp .L9ba06
.L9b048:
	cmp r14d, 306184191
	jle .L9b25e
	cmp r14d, 309329919
	jle .L9b655
	cmp r14d, 309329920
	je .L9b66b
	cmp r14d, 318767104
	je .L9b085
	cmp r14d, 320864256
	jne .L9ba06
.L9b085:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 13303808]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 42753536]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 14258276]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 51590416]
	jmp .L9b782
.L9b0c7:
	cmp r14d, 119537663
	jle .L9b797
	cmp r14d, 119537664
	je .L9b7ad
	cmp r14d, 121634816
	je .L9b7ad
	cmp r14d, 123731968
	je .L9b7ad
	jmp .L9ba06
.L9b100:
	cmp r14d, 337838079
	jle .L9b7fc
	cmp r14d, 337838080
	je .L9b812
	cmp r14d, 339738624
	je .L9b812
	cmp r14d, 339869696
	je .L9b812
	jmp .L9ba06
.L9b139:
	cmp r14d, 16908287
	jg .L9b31a
	cmp r14d, 16777216
	je .L9b335
	cmp r14d, 16842752
	je .L9b335
	jmp .L9ba06
.L9b165:
	cmp r14d, 136314879
	jg .L9b391
	cmp r14d, 123797504
	je .L9b7ad
	cmp r14d, 134217728
	je .L9b4db
	jmp .L9ba06
.L9b191:
	cmp r14d, 35979263
	jg .L9b3b0
	cmp r14d, 33554432
	je .L9b533
	cmp r14d, 35651584
	je .L9b533
	jmp .L9ba06
.L9b1bd:
	cmp r14d, 268500991
	jg .L9b3cf
	cmp r14d, 157286400
	je .L9b286
	cmp r14d, 268435456
	je .L9b59b
	jmp .L9ba06
.L9b1e9:
	cmp r14d, 67108863
	jg .L9b3ee
	cmp r14d, 52428800
	je .L9b20c
	cmp r14d, 52494336
	jne .L9ba06
.L9b20c:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 12386304]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 41344088]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 105276532]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 108704960]
	lea rdx, [rip + data_7c75a8]
	mov qword ptr [rdx], rcx
	add rax, 31397496
	jmp .L9b720
.L9b25e:
	cmp r14d, 302120959
	jg .L9b40d
	cmp r14d, 291504128
	je .L9b2c8
	cmp r14d, 301989888
	je .L9b66b
	jmp .L9ba06
.L9b286:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 13238272]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 41246032]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 14102628]
.L9b2b2:
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 50181392]
	jmp .L9b5d8
.L9b2c8:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 13828096]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 42425712]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 14205028]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 51082512]
	lea rdx, [rip + data_7c75a8]
	mov qword ptr [rdx], rcx
	add rax, 34035480
	jmp .L9b85f
.L9b31a:
	cmp r14d, 16908288
	je .L9b335
	cmp r14d, 17104896
	je .L9b442
	jmp .L9ba06
.L9b335:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 28573696]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 40705016]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 103026804]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 106321216]
	lea rdx, [rip + data_7c75a8]
	mov qword ptr [rdx], rcx
	add rax, 30856312
	mov ecx, 704
	mov edx, 448
	jmp .L9b869
.L9b391:
	cmp r14d, 136314880
	je .L9b4db
	cmp r14d, 138412032
	je .L9b4db
	jmp .L9ba06
.L9b3b0:
	cmp r14d, 35979264
	je .L9b533
	cmp r14d, 36044800
	je .L9b533
	jmp .L9ba06
.L9b3cf:
	cmp r14d, 268500992
	je .L9b59b
	cmp r14d, 270532608
	je .L9b59b
	jmp .L9ba06
.L9b3ee:
	cmp r14d, 67108864
	je .L9b603
	cmp r14d, 67239936
	je .L9b603
	jmp .L9ba06
.L9b40d:
	cmp r14d, 302120960
	je .L9b66b
	cmp r14d, 304087040
	je .L9b66b
	jmp .L9ba06
.L9b42c:
	cmp r14d, 17825792
	je .L9b442
	cmp r14d, 17891328
	jne .L9ba06
.L9b442:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 28573696]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 40705048]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 103026804]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 106321216]
	lea rdx, [rip + data_7c75a8]
	mov qword ptr [rdx], rcx
	add rax, 30856327
	jmp .L9b720
.L9b494:
	cmp r14d, 140509184
	je .L9b4db
	cmp r14d, 150994944
	jne .L9ba06
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 13238272]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 41246032]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 14098532]
	jmp .L9b2b2
.L9b4db:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 13041664]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 42425680]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 11284580]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 51361040]
	jmp .L9b7ea
.L9b51d:
	cmp r14d, 36700160
	je .L9b533
	cmp r14d, 38797312
	jne .L9ba06
.L9b533:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 28835840]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 40901672]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 104731252]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 108082368]
	lea rdx, [rip + data_7c75a8]
	mov qword ptr [rdx], rcx
	add rax, 31003768
	jmp .L9b720
.L9b585:
	cmp r14d, 272629760
	je .L9b59b
	cmp r14d, 274726912
	jne .L9ba06
.L9b59b:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 13369344]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 41311600]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 14127204]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 49952016]
.L9b5d8:
	lea rdx, [rip + data_7c75a8]
	mov qword ptr [rdx], rcx
	add rax, 32921368
	jmp .L9b85f
.L9b5ed:
	cmp r14d, 67305472
	je .L9b603
	cmp r14d, 72351744
	jne .L9ba06
.L9b603:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 12582912]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 41868472]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 105931892]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 107902144]
	lea rdx, [rip + data_7c75a8]
	mov qword ptr [rdx], rcx
	add rax, 31889016
	jmp .L9b720
.L9b655:
	cmp r14d, 306184192
	je .L9b66b
	cmp r14d, 308281344
	jne .L9ba06
.L9b66b:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 13959168]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 42491392]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 14168164]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 51213584]
	lea rdx, [rip + data_7c75a8]
	mov qword ptr [rdx], rcx
	add rax, 34035688
	jmp .L9b85f
.L9b6bd:
	cmp r14d, 84934656
	je .L9b6d3
	cmp r14d, 89128960
	jne .L9ba06
.L9b6d3:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 12845056]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 43113728]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 107243244]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 109393168]
	lea rdx, [rip + data_7c75a8]
	mov qword ptr [rdx], rcx
	add rax, 33134280
.L9b720:
	mov ecx, 736
	mov edx, 456
	jmp .L9b869
.L9b72f:
	cmp r14d, 322961408
	je .L9b745
	cmp r14d, 323092480
	jne .L9ba06
.L9b745:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 13303808]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 42770048]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 14258276]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 51606800]
.L9b782:
	lea rdx, [rip + data_7c75a8]
	mov qword ptr [rdx], rcx
	add rax, 34177512
	jmp .L9b85f
.L9b797:
	cmp r14d, 117440512
	je .L9b7ad
	cmp r14d, 117506048
	jne .L9ba06
.L9b7ad:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 12910592]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 42310992]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 11305060]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 51148048]
.L9b7ea:
	lea rdx, [rip + data_7c75a8]
	mov qword ptr [rdx], rcx
	add rax, 33183512
	jmp .L9b85f
.L9b7fc:
	cmp r14d, 337641472
	je .L9b812
	cmp r14d, 337772544
	jne .L9ba06
.L9b812:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 13500416]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 42835616]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 14303332]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 51754256]
	lea rdx, [rip + data_7c75a8]
	mov qword ptr [rdx], rcx
	add rax, 34244728
.L9b85f:
	mov ecx, 744
	mov edx, 464
.L9b869:
	lea rsi, [rip + data_7c75d8]
	mov qword ptr [rsi], rax
	lea rax, [rip + data_7c75e0]
	mov qword ptr [rax], rdx
	lea r14, [rip + data_7c75e8]
	mov qword ptr [r14], rcx
	lea rax, [rip + data_7c75b0]
	mov rax, qword ptr [rax]
	lea rcx, [rax + 9]
	lea rdx, [rip + data_7c75d0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 36]
	lea rdx, [rip + data_7c75c8]
	mov qword ptr [rdx], rcx
	add rax, 140
	lea rcx, [rip + data_7c75c0]
	mov qword ptr [rcx], rax
	mov qword ptr [rbp - 40], 0
	mov qword ptr [rbp - 32], 0
	xor ebx, ebx
	xor edi, edi
	call kernel_get_proc
	test rax, rax
	je .L9b8fc
	add rax, 64
	lea rsi, [rbp - 32]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9b8fa
	mov rbx, qword ptr [rbp - 32]
	jmp .L9b8fc
.L9b8fa:
	xor ebx, ebx
.L9b8fc:
	test rbx, rbx
	je .L9b920
	add rbx, 48
	lea rsi, [rbp - 40]
	mov edx, 8
	mov rdi, rbx
	call kernel_copyout
	test eax, eax
	jne .L9b920
	mov rax, qword ptr [rbp - 40]
	jmp .L9b922
.L9b920:
	xor eax, eax
.L9b922:
	lea rcx, [rip + data_7c75b8]
	mov qword ptr [rcx], rax
	xor ebx, ebx
	xor edi, edi
	call kernel_get_proc
	test rax, rax
	je .L9b993
	add rax, 512
	lea rsi, [rbp - 32]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9b991
	mov rax, qword ptr [rbp - 32]
	mov rcx, qword ptr [r14]
	lea rdi, [rax + rcx + 32]
	lea rsi, [rbp - 40]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	jne .L9b991
	mov rax, qword ptr [rbp - 32]
	mov rcx, qword ptr [r14]
	lea rdi, [rax + rcx + 40]
	lea rsi, [rbp - 48]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	je .L9ba0f
.L9b991:
	xor ebx, ebx
.L9b993:
	mov eax, 4294967218
	lea rcx, [rip + data_7c7590]
	mov qword ptr [rcx], rbx
	test rbx, rbx
	je .L9ba06
	lea rdi, [rip + aError_0]
	lea rbx, [rbp - 32]
	mov rsi, rbx
	.byte 0x67,0xe8,0x65,0xda,0xff,0xff
	mov edi, 4294967295
	mov esi, 1
	mov rdx, rbx
	call kernel_dynlib_resolve
	mov qword ptr [rip + __error_0], rax
	test rax, rax
	jne .L9ba04
	lea rdx, [rip + aError_0]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x00,0x01,0x00,0x00
	mov rcx, rax
	mov eax, 4294967295
	mov qword ptr [rip + __error_0], rcx
	test rcx, rcx
	je .L9ba06
.L9ba04:
	xor eax, eax
.L9ba06:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
.L9ba0f:
	mov rbx, qword ptr [rbp - 40]
	sub rbx, qword ptr [rbp - 48]
	jmp .L9b993
.L9ba1c:
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 13369344]
	lea rdx, [rip + data_7c7580]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 42770048]
	lea rdx, [rip + data_7c75a0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 14270564]
	lea rdx, [rip + data_7c75b0]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + 51688720]
	lea rdx, [rip + data_7c75a8]
	mov qword ptr [rdx], rcx
	add rax, 34177576
	jmp .L9b85f
	int3
	int3
	.size __kernel_init, . - __kernel_init
.endif

.ifndef FROM_C_kernel_get_ucred_prison
	.section .text.kernel_get_ucred_prison,"ax",@progbits
	.globl kernel_get_ucred_prison
	.type kernel_get_ucred_prison,@function
kernel_get_ucred_prison:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 8], 0
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9bab6
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9bab6
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L9babd
	jmp .L9bad9
.L9bab6:
	xor edi, edi
	test rdi, rdi
	je .L9bad9
.L9babd:
	add rdi, 48
	lea rsi, [rbp - 8]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	jne .L9bad9
	mov rax, qword ptr [rbp - 8]
	jmp .L9badb
.L9bad9:
	xor eax, eax
.L9badb:
	add rsp, 16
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
	int3
	int3
	.size kernel_get_ucred_prison, . - kernel_get_ucred_prison
.endif

.ifndef FROM_C_kernel_dynlib_dlsym
	.section .text.kernel_dynlib_dlsym,"ax",@progbits
	.globl kernel_dynlib_dlsym
	.type kernel_dynlib_dlsym,@function
kernel_dynlib_dlsym:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov ebx, esi
	mov r14d, edi
	lea r15, [rbp - 36]
	mov rdi, rdx
	mov rsi, r15
	.byte 0x67,0xe8,0x0e,0xd9,0xff,0xff
	mov edi, r14d
	mov esi, ebx
	mov rdx, r15
	call kernel_dynlib_resolve
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_dynlib_dlsym, . - kernel_dynlib_dlsym
.endif

.ifndef FROM_C_kernel_copyin
	.section .text.kernel_copyin,"ax",@progbits
	.globl kernel_copyin
	.type kernel_copyin,@function
kernel_copyin:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov dword ptr [rbp - 48], 0
	test rdi, rdi
	je .L9bb98
	test rsi, rsi
	je .L9bb98
	test rdx, rdx
	je .L9bb98
	mov qword ptr [rbp - 52], 1073741824
	mov rax, qword ptr [rip + pipe_addr]
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov dword ptr [rbp - 80], 0
	mov rcx, rax
	shr rcx, 48
	jne .L9bbb4
	mov rax, qword ptr [rip + __error_0]
	test rax, rax
	je .L9bbed
	call rax
	mov dword ptr [rax], 14
	jmp .L9bbed
.L9bb98:
	mov rax, qword ptr [rip + __error_0]
	mov r15d, 4294967295
	test rax, rax
	je .L9bbf3
	call rax
	mov dword ptr [rax], 22
	jmp .L9bbf3
.L9bbb4:
	mov r12, rsi
	mov r14, rdi
	mov rbx, rdx
	mov qword ptr [rbp - 96], rax
	mov esi, dword ptr [rip + rw_pair_0]
	lea r8, [rbp - 96]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0x38,0xd3,0xff,0xff
	test rax, rax
	je .L9bc03
.L9bbed:
	mov r15d, 4294967295
.L9bbf3:
	mov eax, r15d
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L9bc03:
	mov esi, dword ptr [rip + rw_pair_1]
	lea r8, [rbp - 64]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0xf6,0xd2,0xff,0xff
	mov r15d, 4294967295
	test rax, rax
	jne .L9bbf3
	movabs rcx, 281474976710656
	mov dword ptr [rbp - 64], 1073741824
	mov qword ptr [rbp - 60], r12
	mov qword ptr [rbp - 52], 0
	mov rax, qword ptr [rip + pipe_addr]
	add rax, 12
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov dword ptr [rbp - 80], 0
	cmp rax, rcx
	jae .L9bc8f
	mov rax, qword ptr [rip + __error_0]
	test rax, rax
	je .L9bbf3
	call rax
	mov dword ptr [rax], 14
	jmp .L9bbf3
.L9bc8f:
	mov qword ptr [rbp - 96], rax
	mov esi, dword ptr [rip + rw_pair_0]
	lea r8, [rbp - 96]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0x66,0xd2,0xff,0xff
	test rax, rax
	jne .L9bbf3
	mov esi, dword ptr [rip + rw_pair_1]
	lea r8, [rbp - 64]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0x36,0xd2,0xff,0xff
	test rax, rax
	jne .L9bbf3
	mov esi, dword ptr [rip + rw_pipe_1]
	mov edi, 4
	mov rdx, r14
	mov rcx, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x14,0xd2,0xff,0xff
	mov r15, rax
	sar r15, 63
	jmp .L9bbf3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_copyin, . - kernel_copyin
.endif

.ifndef FROM_C_kernel_copyout
	.section .text.kernel_copyout,"ax",@progbits
	.globl kernel_copyout
	.type kernel_copyout,@function
kernel_copyout:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov dword ptr [rbp - 48], 0
	test rdi, rdi
	je .L9bd8e
	test rsi, rsi
	je .L9bd8e
	test rdx, rdx
	je .L9bd8e
	movabs rax, 4611686019501129728
	mov qword ptr [rbp - 64], rax
	mov rax, qword ptr [rip + pipe_addr]
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov dword ptr [rbp - 80], 0
	mov rcx, rax
	shr rcx, 48
	jne .L9bdaa
	mov rax, qword ptr [rip + __error_0]
	test rax, rax
	je .L9bde3
	call rax
	mov dword ptr [rax], 14
	jmp .L9bde3
.L9bd8e:
	mov rax, qword ptr [rip + __error_0]
	mov r15d, 4294967295
	test rax, rax
	je .L9bde9
	call rax
	mov dword ptr [rax], 22
	jmp .L9bde9
.L9bdaa:
	mov r12, rdi
	mov r14, rsi
	mov rbx, rdx
	mov qword ptr [rbp - 96], rax
	mov esi, dword ptr [rip + rw_pair_0]
	lea r8, [rbp - 96]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0x42,0xd1,0xff,0xff
	test rax, rax
	je .L9bdf9
.L9bde3:
	mov r15d, 4294967295
.L9bde9:
	mov eax, r15d
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L9bdf9:
	mov esi, dword ptr [rip + rw_pair_1]
	lea r8, [rbp - 64]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0x00,0xd1,0xff,0xff
	mov r15d, 4294967295
	test rax, rax
	jne .L9bde9
	movabs rcx, 281474976710656
	mov dword ptr [rbp - 64], 1073741824
	mov qword ptr [rbp - 60], r12
	mov qword ptr [rbp - 52], 0
	mov rax, qword ptr [rip + pipe_addr]
	add rax, 12
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov dword ptr [rbp - 80], 0
	cmp rax, rcx
	jae .L9be85
	mov rax, qword ptr [rip + __error_0]
	test rax, rax
	je .L9bde9
	call rax
	mov dword ptr [rax], 14
	jmp .L9bde9
.L9be85:
	mov qword ptr [rbp - 96], rax
	mov esi, dword ptr [rip + rw_pair_0]
	lea r8, [rbp - 96]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0x70,0xd0,0xff,0xff
	test rax, rax
	jne .L9bde9
	mov esi, dword ptr [rip + rw_pair_1]
	lea r8, [rbp - 64]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0x40,0xd0,0xff,0xff
	test rax, rax
	jne .L9bde9
	mov esi, dword ptr [rip + rw_pipe_0]
	mov edi, 3
	mov rdx, r14
	mov rcx, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x1e,0xd0,0xff,0xff
	mov r15, rax
	sar r15, 63
	jmp .L9bde9
	int3
	int3
	.size kernel_copyout, . - kernel_copyout
.endif

.ifndef FROM_C_kernel_setlong
	.section .text.kernel_setlong,"ax",@progbits
	.globl kernel_setlong
	.type kernel_setlong,@function
kernel_setlong:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, rdi
	mov qword ptr [rbp - 8], rsi
	lea rdi, [rbp - 8]
	mov edx, 8
	mov rsi, rax
	call kernel_copyin
	add rsp, 16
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
	.size kernel_setlong, . - kernel_setlong
.endif

.ifndef FROM_C_kernel_setint
	.section .text.kernel_setint,"ax",@progbits
	.globl kernel_setint
	.type kernel_setint,@function
kernel_setint:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, rdi
	mov dword ptr [rbp - 4], esi
	lea rdi, [rbp - 4]
	mov edx, 4
	mov rsi, rax
	call kernel_copyin
	add rsp, 16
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
	.size kernel_setint, . - kernel_setint
.endif

.ifndef FROM_C_kernel_setshort
	.section .text.kernel_setshort,"ax",@progbits
	.globl kernel_setshort
	.type kernel_setshort,@function
kernel_setshort:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, rdi
	mov word ptr [rbp - 2], si
	lea rdi, [rbp - 2]
	mov edx, 2
	mov rsi, rax
	call kernel_copyin
	add rsp, 16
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
	.size kernel_setshort, . - kernel_setshort
.endif

.ifndef FROM_C_kernel_setchar
	.section .text.kernel_setchar,"ax",@progbits
	.globl kernel_setchar
	.type kernel_setchar,@function
kernel_setchar:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, rdi
	mov byte ptr [rbp - 1], sil
	lea rdi, [rbp - 1]
	mov edx, 1
	mov rsi, rax
	call kernel_copyin
	add rsp, 16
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
	.size kernel_setchar, . - kernel_setchar
.endif

.ifndef FROM_C_kernel_getlong
	.section .text.kernel_getlong,"ax",@progbits
	.globl kernel_getlong
	.type kernel_getlong,@function
kernel_getlong:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 8], 0
	lea rsi, [rbp - 8]
	mov edx, 8
	call kernel_copyout
	mov rax, qword ptr [rbp - 8]
	add rsp, 16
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
	.size kernel_getlong, . - kernel_getlong
.endif

.ifndef FROM_C_kernel_getint
	.section .text.kernel_getint,"ax",@progbits
	.globl kernel_getint
	.type kernel_getint,@function
kernel_getint:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov dword ptr [rbp - 4], 0
	lea rsi, [rbp - 4]
	mov edx, 4
	call kernel_copyout
	mov eax, dword ptr [rbp - 4]
	add rsp, 16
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
	.size kernel_getint, . - kernel_getint
.endif

.ifndef FROM_C_kernel_getshort
	.section .text.kernel_getshort,"ax",@progbits
	.globl kernel_getshort
	.type kernel_getshort,@function
kernel_getshort:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov word ptr [rbp - 2], 0
	lea rsi, [rbp - 2]
	mov edx, 2
	call kernel_copyout
	movzx eax, word ptr [rbp - 2]
	add rsp, 16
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
	.size kernel_getshort, . - kernel_getshort
.endif

.ifndef FROM_C_kernel_getchar
	.section .text.kernel_getchar,"ax",@progbits
	.globl kernel_getchar
	.type kernel_getchar,@function
kernel_getchar:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov byte ptr [rbp - 1], 0
	lea rsi, [rbp - 1]
	mov edx, 1
	call kernel_copyout
	movzx eax, byte ptr [rbp - 1]
	add rsp, 16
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
	.size kernel_getchar, . - kernel_getchar
.endif

.ifndef FROM_C_kernel_get_qaflags
	.section .text.kernel_get_qaflags,"ax",@progbits
	.globl kernel_get_qaflags
	.type kernel_get_qaflags,@function
kernel_get_qaflags:
	mov rsi, rdi
	lea rax, [rip + data_7c75c8]
	mov rdi, qword ptr [rax]
	mov edx, 16
	jmp kernel_copyout
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_get_qaflags, . - kernel_get_qaflags
.endif

.ifndef FROM_C_kernel_set_qaflags
	.section .text.kernel_set_qaflags,"ax",@progbits
	.globl kernel_set_qaflags
	.type kernel_set_qaflags,@function
kernel_set_qaflags:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov qword ptr [rbp - 16], 0
	lea rcx, [rbp - 16]
	mov edi, 649
	mov esi, 2
	mov edx, 8
	xor eax, eax
	.byte 0x67,0xe8,0x44,0xce,0xff,0xff
	test rax, rax
	je .L9c0ff
.L9c0e1:
	lea rax, [rip + data_7c75c8]
	mov rsi, qword ptr [rax]
	mov edx, 16
	mov rdi, rbx
	call kernel_copyin
.L9c0f8:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L9c0ff:
	mov rax, qword ptr [rbp - 16]
	test rax, rax
	je .L9c0e1
	cmp dword ptr [rax + 20], 117440512
	jb .L9c0e1
	lea rax, [rip + data_7c75c8]
	mov rsi, qword ptr [rax]
	mov edx, 16
	mov rdi, rbx
	.byte 0x67,0xe8,0x27,0x5a,0x00,0x00
	jmp .L9c0f8
	int3
	int3
	int3
	int3
	int3
	.size kernel_set_qaflags, . - kernel_set_qaflags
.endif

.ifndef FROM_C_kernel_get_secflags
	.section .text.kernel_get_secflags,"ax",@progbits
	.globl kernel_get_secflags
	.type kernel_get_secflags,@function
kernel_get_secflags:
	mov rsi, rdi
	lea rax, [rip + data_7c75b0]
	mov rdi, qword ptr [rax]
	mov edx, 4
	jmp kernel_copyout
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_get_secflags, . - kernel_get_secflags
.endif

.ifndef FROM_C_kernel_set_secflags
	.section .text.kernel_set_secflags,"ax",@progbits
	.globl kernel_set_secflags
	.type kernel_set_secflags,@function
kernel_set_secflags:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov dword ptr [rbp - 4], edi
	mov qword ptr [rbp - 16], 0
	lea rcx, [rbp - 16]
	mov edi, 649
	mov esi, 2
	mov edx, 8
	xor eax, eax
	.byte 0x67,0xe8,0xa2,0xcd,0xff,0xff
	test rax, rax
	je .L9c1a1
.L9c183:
	lea rax, [rip + data_7c75b0]
	mov rsi, qword ptr [rax]
	lea rdi, [rbp - 4]
	mov edx, 4
	call kernel_copyin
.L9c19b:
	add rsp, 16
	pop rbp
	ret
.L9c1a1:
	mov rax, qword ptr [rbp - 16]
	test rax, rax
	je .L9c183
	cmp dword ptr [rax + 20], 117440512
	jb .L9c183
	lea rax, [rip + data_7c75b0]
	mov rsi, qword ptr [rax]
	lea rdi, [rbp - 4]
	mov edx, 4
	.byte 0x67,0xe8,0x84,0x59,0x00,0x00
	jmp .L9c19b
	int3
	int3
	.size kernel_set_secflags, . - kernel_set_secflags
.endif

.ifndef FROM_C_kernel_get_targetid
	.section .text.kernel_get_targetid,"ax",@progbits
	.globl kernel_get_targetid
	.type kernel_get_targetid,@function
kernel_get_targetid:
	mov rsi, rdi
	lea rax, [rip + data_7c75d0]
	mov rdi, qword ptr [rax]
	mov edx, 1
	jmp kernel_copyout
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_get_targetid, . - kernel_get_targetid
.endif

.ifndef FROM_C_kernel_set_targetid
	.section .text.kernel_set_targetid,"ax",@progbits
	.globl kernel_set_targetid
	.type kernel_set_targetid,@function
kernel_set_targetid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov byte ptr [rbp - 1], dil
	mov qword ptr [rbp - 16], 0
	lea rcx, [rbp - 16]
	mov edi, 649
	mov esi, 2
	mov edx, 8
	xor eax, eax
	.byte 0x67,0xe8,0x01,0xcd,0xff,0xff
	test rax, rax
	je .L9c242
.L9c224:
	lea rax, [rip + data_7c75d0]
	mov rsi, qword ptr [rax]
	lea rdi, [rbp - 1]
	mov edx, 1
	call kernel_copyin
.L9c23c:
	add rsp, 16
	pop rbp
	ret
.L9c242:
	mov rax, qword ptr [rbp - 16]
	test rax, rax
	je .L9c224
	cmp dword ptr [rax + 20], 117440512
	jb .L9c224
	lea rax, [rip + data_7c75d0]
	mov rsi, qword ptr [rax]
	lea rdi, [rbp - 1]
	mov edx, 1
	.byte 0x67,0xe8,0xe3,0x58,0x00,0x00
	jmp .L9c23c
	int3
	.size kernel_set_targetid, . - kernel_set_targetid
.endif

.ifndef FROM_C_kernel_get_utokflags
	.section .text.kernel_get_utokflags,"ax",@progbits
	.globl kernel_get_utokflags
	.type kernel_get_utokflags,@function
kernel_get_utokflags:
	mov rsi, rdi
	lea rax, [rip + data_7c75c0]
	mov rdi, qword ptr [rax]
	mov edx, 1
	jmp kernel_copyout
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_get_utokflags, . - kernel_get_utokflags
.endif

.ifndef FROM_C_kernel_set_utokflags
	.section .text.kernel_set_utokflags,"ax",@progbits
	.globl kernel_set_utokflags
	.type kernel_set_utokflags,@function
kernel_set_utokflags:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov byte ptr [rbp - 1], dil
	mov qword ptr [rbp - 16], 0
	lea rcx, [rbp - 16]
	mov edi, 649
	mov esi, 2
	mov edx, 8
	xor eax, eax
	.byte 0x67,0xe8,0x61,0xcc,0xff,0xff
	test rax, rax
	je .L9c2e2
.L9c2c4:
	lea rax, [rip + data_7c75c0]
	mov rsi, qword ptr [rax]
	lea rdi, [rbp - 1]
	mov edx, 1
	call kernel_copyin
.L9c2dc:
	add rsp, 16
	pop rbp
	ret
.L9c2e2:
	mov rax, qword ptr [rbp - 16]
	test rax, rax
	je .L9c2c4
	cmp dword ptr [rax + 20], 117440512
	jb .L9c2c4
	lea rax, [rip + data_7c75c0]
	mov rsi, qword ptr [rax]
	lea rdi, [rbp - 1]
	mov edx, 1
	.byte 0x67,0xe8,0x43,0x58,0x00,0x00
	jmp .L9c2dc
	int3
	.size kernel_set_utokflags, . - kernel_set_utokflags
.endif

.ifndef FROM_C_kernel_get_root_vnode
	.section .text.kernel_get_root_vnode,"ax",@progbits
	.globl kernel_get_root_vnode
	.type kernel_get_root_vnode,@function
kernel_get_root_vnode:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 8], 0
	lea rax, [rip + data_7c75a8]
	mov rdi, qword ptr [rax]
	lea rsi, [rbp - 8]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	jne .L9c342
	mov rax, qword ptr [rbp - 8]
	jmp .L9c344
.L9c342:
	xor eax, eax
.L9c344:
	add rsp, 16
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_get_root_vnode, . - kernel_get_root_vnode
.endif

.ifndef FROM_C_kernel_get_proc
	.section .text.kernel_get_proc,"ax",@progbits
	.globl kernel_get_proc
	.type kernel_get_proc,@function
kernel_get_proc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov ebx, edi
	mov dword ptr [rbp - 36], 0
	mov qword ptr [rbp - 32], 0
	mov qword ptr [rbp - 48], 0
	test edi, edi
	jle .L9c388
	cmp dword ptr [rip + proc_cache], ebx
	jne .L9c3a0
.L9c382:
	xor eax, eax
	xor ecx, ecx
	jmp .L9c3cf
.L9c388:
	mov edi, 20
	xor eax, eax
	.byte 0x67,0xe8,0x8b,0xcb,0xff,0xff
	mov rbx, rax
	cmp dword ptr [rip + proc_cache], ebx
	je .L9c382
.L9c3a0:
	lea rcx, [rip + data_7c7610]
	xor eax, eax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L9c3b0:
	cmp rax, 99
	je .L9c3e5
	lea rdx, [rcx + 16]
	inc rax
	cmp dword ptr [rcx], ebx
	mov rcx, rdx
	jne .L9c3b0
	lea rcx, [rax - 1]
	cmp rcx, 99
	setae cl
.L9c3cf:
	shl rax, 4
	lea rdx, [rip + proc_cache]
	mov rax, qword ptr [rax + rdx + 8]
	test cl, cl
	jne .L9c3ec
	jmp .L9c40a
.L9c3e5:
	setae cl
	test cl, cl
	je .L9c40a
.L9c3ec:
	lea rax, [rip + data_7c75a0]
	mov rdi, qword ptr [rax]
	lea rsi, [rbp - 32]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	je .L9c415
.L9c408:
	xor eax, eax
.L9c40a:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L9c415:
	mov rdi, qword ptr [rbp - 32]
	test rdi, rdi
	je .L9c46f
	lea r14, [rbp - 36]
	lea r15, [rbp - 48]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9c430:
	add rdi, 188
	mov edx, 4
	mov rsi, r14
	call kernel_copyout
	test eax, eax
	jne .L9c408
	cmp ebx, dword ptr [rbp - 36]
	je .L9c46f
	mov rdi, qword ptr [rbp - 32]
	mov edx, 8
	mov rsi, r15
	call kernel_copyout
	test eax, eax
	jne .L9c408
	mov rdi, qword ptr [rbp - 48]
	mov qword ptr [rbp - 32], rdi
	test rdi, rdi
	jne .L9c430
.L9c46f:
	mov rax, qword ptr [rbp - 32]
	test rax, rax
	je .L9c4aa
	mov ecx, dword ptr [rip + proc_cache_counter]
	lea edx, [rcx + 1]
	xor esi, esi
	cmp ecx, 99
	cmovl esi, edx
	mov dword ptr [rip + proc_cache_counter], esi
	movsxd rcx, esi
	shl rcx, 4
	lea rdx, [rip + proc_cache]
	mov dword ptr [rcx + rdx], ebx
	mov qword ptr [rcx + rdx + 8], rax
	jmp .L9c40a
.L9c4aa:
	mov rax, qword ptr [rip + __error_0]
	test rax, rax
	je .L9c408
	call rax
	mov dword ptr [rax], 3
	jmp .L9c408
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_get_proc, . - kernel_get_proc
.endif

.ifndef FROM_C_kernel_get_proc_thread
	.section .text.kernel_get_proc_thread,"ax",@progbits
	.globl kernel_get_proc_thread
	.type kernel_get_proc_thread,@function
kernel_get_proc_thread:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov dword ptr [rbp - 28], esi
	call kernel_get_proc
	test rax, rax
	je .L9c59d
	cmp dword ptr [rbp - 28], 0
	jns .L9c509
	lea rsi, [rbp - 28]
	mov edi, 432
	mov rbx, rax
	xor eax, eax
	.byte 0x67,0xe8,0x1a,0xca,0xff,0xff
	mov rax, rbx
.L9c509:
	add rax, 16
	mov qword ptr [rbp - 24], 0
	lea rsi, [rbp - 24]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	mov rbx, qword ptr [rbp - 24]
	test rbx, rbx
	je .L9c589
	lea r14, [rbp - 24]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9c540:
	lea rdi, [rbx + 156]
	mov qword ptr [rbp - 24], 0
	mov edx, 8
	mov rsi, r14
	call kernel_copyout
	mov eax, dword ptr [rbp - 28]
	cmp eax, dword ptr [rbp - 24]
	je .L9c59f
	add rbx, 16
	mov qword ptr [rbp - 24], 0
	mov edx, 8
	mov rdi, rbx
	mov rsi, r14
	call kernel_copyout
	mov rbx, qword ptr [rbp - 24]
	test rbx, rbx
	jne .L9c540
.L9c589:
	mov rax, qword ptr [rip + __error_0]
	test rax, rax
	je .L9c59d
	call rax
	mov dword ptr [rax], 22
.L9c59d:
	xor ebx, ebx
.L9c59f:
	mov rax, rbx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size kernel_get_proc_thread, . - kernel_get_proc_thread
.endif

.ifndef FROM_C_kernel_dynlib_obj
	.section .text.kernel_dynlib_obj,"ax",@progbits
	.globl kernel_dynlib_obj
	.type kernel_dynlib_obj,@function
kernel_dynlib_obj:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdx
	mov r12d, esi
	call kernel_get_proc
	mov ebx, 4294967295
	test rax, rax
	je .L9c664
	add rax, 1000
	lea rsi, [rbp - 48]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	js .L9c664
	lea r15, [r14 + 40]
	mov r13d, r12d
	lea r12, [rbp - 48]
	nop dword ptr [rax]
.L9c600:
	mov rdi, qword ptr [rbp - 48]
	mov edx, 8
	mov rsi, r12
	call kernel_copyout
	test eax, eax
	js .L9c664
	mov rdi, qword ptr [rbp - 48]
	test rdi, rdi
	je .L9c650
	add rdi, 40
	mov edx, 8
	mov rsi, r15
	call kernel_copyout
	test eax, eax
	js .L9c664
	cmp qword ptr [r15], r13
	jne .L9c600
	mov rdi, qword ptr [rbp - 48]
	mov edx, 384
	mov rsi, r14
	call kernel_copyout
	mov ebx, eax
	sar ebx, 31
	jmp .L9c664
.L9c650:
	mov rax, qword ptr [rip + __error_0]
	test rax, rax
	je .L9c664
	call rax
	mov dword ptr [rax], 22
.L9c664:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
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
	.size kernel_dynlib_obj, . - kernel_dynlib_obj
.endif

.ifndef FROM_C_kernel_dynlib_find_handle
	.section .text.kernel_dynlib_find_handle,"ax",@progbits
	.globl kernel_dynlib_find_handle
	.type kernel_dynlib_find_handle,@function
kernel_dynlib_find_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rdx
	mov r15, rsi
	call kernel_get_proc
	mov ebx, 4294967295
	test rax, rax
	je .L9c79d
	add rax, 1000
	lea rsi, [rbp - 48]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	js .L9c79d
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rbp - 48]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	js .L9c79d
	mov qword ptr [rbp - 56], r14
	lea r12, [rbp - 80]
	lea r13, [rbp - 72]
	lea r14, [rbp - 48]
	jmp .L9c719
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9c700:
	mov rdi, qword ptr [rbp - 48]
	mov edx, 8
	mov rsi, r14
	call kernel_copyout
	test eax, eax
	js .L9c79d
.L9c719:
	mov rdi, qword ptr [rbp - 48]
	test rdi, rdi
	je .L9c789
	add rdi, 48
	mov edx, 8
	mov rsi, r12
	call kernel_copyout
	test eax, eax
	js .L9c79d
	mov rdi, qword ptr [rbp - 48]
	add rdi, 56
	mov edx, 8
	mov rsi, r13
	call kernel_copyout
	test eax, eax
	js .L9c79d
	mov rax, qword ptr [rbp - 80]
	cmp rax, r15
	ja .L9c700
	add rax, qword ptr [rbp - 72]
	cmp rax, r15
	jb .L9c700
	mov rdi, qword ptr [rbp - 48]
	add rdi, 40
	lea rsi, [rbp - 64]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	js .L9c79d
	mov eax, dword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rcx], eax
	xor ebx, ebx
	jmp .L9c79d
.L9c789:
	mov rax, qword ptr [rip + __error_0]
	test rax, rax
	je .L9c79d
	call rax
	mov dword ptr [rax], 22
.L9c79d:
	mov eax, ebx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size kernel_dynlib_find_handle, . - kernel_dynlib_find_handle
.endif

.ifndef FROM_C_kernel_dynlib_handle
	.section .text.kernel_dynlib_handle,"ax",@progbits
	.globl kernel_dynlib_handle
	.type kernel_dynlib_handle,@function
kernel_dynlib_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1064
	mov r12, rdx
	mov r15, rsi
	call kernel_get_proc
	mov ebx, 4294967295
	test rax, rax
	je .L9c970
	add rax, 1000
	lea rsi, [rbp - 48]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	js .L9c970
	xor r14d, r14d
	nop
.L9c800:
	cmp byte ptr [r15 + r14], 0
	lea r14, [r14 + 1]
	jne .L9c800
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rbp - 48]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	js .L9c970
	mov qword ptr [rbp - 56], r12
	lea r13, [r14 - 1]
	mov eax, 2
	sub rax, r14
	mov qword ptr [rbp - 64], rax
	lea r12, [rbp - 1104]
	sub r12, r14
	jmp .L9c86c
.L9c845:
	sub edi, r8d
	mov ecx, edi
.L9c84a:
	test ecx, ecx
	je .L9c965
.L9c852:
	mov rdi, qword ptr [rbp - 48]
	mov edx, 8
	lea rsi, [rbp - 48]
	call kernel_copyout
	test eax, eax
	js .L9c970
.L9c86c:
	mov rdi, qword ptr [rbp - 48]
	test rdi, rdi
	je .L9c94f
	add rdi, 8
	mov edx, 8
	lea rsi, [rbp - 80]
	call kernel_copyout
	test eax, eax
	js .L9c970
	mov rdi, qword ptr [rbp - 80]
	mov edx, 1024
	lea rsi, [rbp - 1104]
	call kernel_copyout
	test eax, eax
	js .L9c970
	mov rdi, qword ptr [rbp - 48]
	add rdi, 40
	mov edx, 8
	lea rsi, [rbp - 72]
	call kernel_copyout
	test eax, eax
	js .L9c970
	mov rcx, -1
	mov rax, r12
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9c8e0:
	inc rax
	cmp byte ptr [rbp + rcx - 1103], 0
	lea rcx, [rcx + 1]
	jne .L9c8e0
	cmp rcx, r13
	jbe .L9c852
	cmp byte ptr [rax - 1], 47
	jne .L9c852
	xor ecx, ecx
	cmp r14, 1
	je .L9c84a
	mov rdx, qword ptr [rbp - 64]
	mov rsi, r15
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9c920:
	movzx edi, byte ptr [rax]
	movzx r8d, byte ptr [rsi]
	cmp dil, r8b
	jne .L9c845
	test edi, edi
	je .L9c84a
	inc rsi
	inc rax
	lea rdi, [rdx + 1]
	test rdx, rdx
	mov rdx, rdi
	jne .L9c920
	jmp .L9c84a
.L9c94f:
	mov rax, qword ptr [rip + __error_0]
	test rax, rax
	je .L9c970
	call rax
	mov dword ptr [rax], 22
	jmp .L9c970
.L9c965:
	mov eax, dword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rcx], eax
	xor ebx, ebx
.L9c970:
	mov eax, ebx
	add rsp, 1064
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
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
	.size kernel_dynlib_handle, . - kernel_dynlib_handle
.endif

.ifndef FROM_C_kernel_dynlib_fini_addr
	.section .text.kernel_dynlib_fini_addr,"ax",@progbits
	.globl kernel_dynlib_fini_addr
	.type kernel_dynlib_fini_addr,@function
kernel_dynlib_fini_addr:
	push rbp
	mov rbp, rsp
	sub rsp, 384
	lea rdx, [rbp - 384]
	call kernel_dynlib_obj
	test eax, eax
	jne .L9c9b4
	mov rax, qword ptr [rbp - 144]
	jmp .L9c9b6
.L9c9b4:
	xor eax, eax
.L9c9b6:
	add rsp, 384
	pop rbp
	ret
	int3
	.size kernel_dynlib_fini_addr, . - kernel_dynlib_fini_addr
.endif

.ifndef FROM_C_kernel_dynlib_path
	.section .text.kernel_dynlib_path,"ax",@progbits
	.globl kernel_dynlib_path
	.type kernel_dynlib_path,@function
kernel_dynlib_path:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 392
	mov rbx, rdx
	cmp rcx, 1024
	mov r14d, 1024
	cmovb r14, rcx
	lea rdx, [rbp - 408]
	call kernel_dynlib_obj
	mov r15d, 4294967295
	test eax, eax
	jne .L9ca19
	mov rdi, qword ptr [rbp - 400]
	mov rsi, rbx
	mov rdx, r14
	call kernel_copyout
	test eax, eax
	js .L9ca19
	mov byte ptr [rbx + r14 - 1], 0
	xor r15d, r15d
.L9ca19:
	mov eax, r15d
	add rsp, 392
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_dynlib_path, . - kernel_dynlib_path
.endif

.ifndef FROM_C_kernel_dynlib_init_addr
	.section .text.kernel_dynlib_init_addr,"ax",@progbits
	.globl kernel_dynlib_init_addr
	.type kernel_dynlib_init_addr,@function
kernel_dynlib_init_addr:
	push rbp
	mov rbp, rsp
	sub rsp, 384
	lea rdx, [rbp - 384]
	call kernel_dynlib_obj
	test eax, eax
	jne .L9ca54
	mov rax, qword ptr [rbp - 152]
	jmp .L9ca56
.L9ca54:
	xor eax, eax
.L9ca56:
	add rsp, 384
	pop rbp
	ret
	int3
	.size kernel_dynlib_init_addr, . - kernel_dynlib_init_addr
.endif

.ifndef FROM_C_kernel_dynlib_entry_addr
	.section .text.kernel_dynlib_entry_addr,"ax",@progbits
	.globl kernel_dynlib_entry_addr
	.type kernel_dynlib_entry_addr,@function
kernel_dynlib_entry_addr:
	push rbp
	mov rbp, rsp
	sub rsp, 384
	lea rdx, [rbp - 384]
	call kernel_dynlib_obj
	test eax, eax
	jne .L9ca84
	mov rax, qword ptr [rbp - 280]
	jmp .L9ca86
.L9ca84:
	xor eax, eax
.L9ca86:
	add rsp, 384
	pop rbp
	ret
	int3
	.size kernel_dynlib_entry_addr, . - kernel_dynlib_entry_addr
.endif

.ifndef FROM_C_kernel_dynlib_mapbase_addr
	.section .text.kernel_dynlib_mapbase_addr,"ax",@progbits
	.globl kernel_dynlib_mapbase_addr
	.type kernel_dynlib_mapbase_addr,@function
kernel_dynlib_mapbase_addr:
	push rbp
	mov rbp, rsp
	sub rsp, 384
	lea rdx, [rbp - 384]
	call kernel_dynlib_obj
	test eax, eax
	jne .L9cab4
	mov rax, qword ptr [rbp - 336]
	jmp .L9cab6
.L9cab4:
	xor eax, eax
.L9cab6:
	add rsp, 384
	pop rbp
	ret
	int3
	.size kernel_dynlib_mapbase_addr, . - kernel_dynlib_mapbase_addr
.endif

.ifndef FROM_C_kernel_dynlib_resolve
	.section .text.kernel_dynlib_resolve,"ax",@progbits
	.globl kernel_dynlib_resolve
	.type kernel_dynlib_resolve,@function
kernel_dynlib_resolve:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 680
	mov r14, rdx
	lea rdx, [rbp - 712]
	call kernel_dynlib_obj
	test eax, eax
	je .L9caff
.L9cae7:
	xor r12d, r12d
.L9caea:
	mov rax, r12
	add rsp, 680
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9caff:
	mov rdi, qword ptr [rbp - 384]
	lea rsi, [rbp - 328]
	mov edx, 288
	call kernel_copyout
	test eax, eax
	js .L9cae7
	mov rbx, qword ptr [rbp - 264]
	add rbx, qword ptr [rbp - 280]
	mov qword ptr [rsp], 0
	xor r12d, r12d
	mov edi, 477
	xor esi, esi
	mov rdx, rbx
	mov ecx, 3
	mov r8d, 4098
	mov r9d, 4294967295
	xor eax, eax
	.byte 0x67,0xe8,0xc9,0xc3,0xff,0xff
	cmp rax, -1
	je .L9caea
	mov r15, rax
	mov rdi, qword ptr [rbp - 288]
	mov r12, qword ptr [rbp - 280]
	mov rsi, rax
	mov rdx, r12
	call kernel_copyout
	test eax, eax
	js .L9cbb9
	mov r13, r15
	add r13, r12
	mov rdi, qword ptr [rbp - 272]
	mov rdx, qword ptr [rbp - 264]
	mov rsi, r13
	call kernel_copyout
	test eax, eax
	js .L9cbb9
	mov rdx, qword ptr [rbp - 280]
	movabs rax, -6148914691236517205
	mulx rax, rax, rax
	cmp rdx, 24
	jae .L9cbd4
.L9cbb9:
	xor r12d, r12d
.L9cbbc:
	mov edi, 73
	mov rsi, r15
	mov rdx, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x51,0xc3,0xff,0xff
	jmp .L9caea
.L9cbd4:
	shr rax, 4
	xor ecx, ecx
	jmp .L9cbee
.L9cbdc:
	sub r8d, edi
	mov edi, r8d
.L9cbe2:
	test edi, edi
	je .L9cc34
.L9cbe6:
	inc rcx
	cmp rcx, rax
	je .L9cbb9
.L9cbee:
	lea rdx, [8*rcx]
	lea rdx, [rdx + 2*rdx]
	mov r12, qword ptr [r15 + rdx + 8]
	test r12, r12
	je .L9cbe6
	mov edx, dword ptr [r15 + rdx]
	add rdx, r13
	xor esi, esi
	nop dword ptr [rax]
.L9cc10:
	movzx r8d, byte ptr [r14 + rsi]
	movzx edi, byte ptr [rdx + rsi]
	cmp r8b, dil
	jne .L9cbdc
	xor edi, edi
	test r8d, r8d
	je .L9cbe2
	lea r8, [rsi + 1]
	cmp rsi, 10
	mov rsi, r8
	jne .L9cc10
	jmp .L9cbe2
.L9cc34:
	add r12, qword ptr [rbp - 664]
	jmp .L9cbbc
	.size kernel_dynlib_resolve, . - kernel_dynlib_resolve
.endif

.ifndef FROM_C_kernel_get_proc_ucred
	.section .text.kernel_get_proc_ucred,"ax",@progbits
	.globl kernel_get_proc_ucred
	.type kernel_get_proc_ucred,@function
kernel_get_proc_ucred:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 8], 0
	call kernel_get_proc
	test rax, rax
	je .L9cc79
	add rax, 64
	lea rsi, [rbp - 8]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9cc79
	mov rax, qword ptr [rbp - 8]
	jmp .L9cc7b
.L9cc79:
	xor eax, eax
.L9cc7b:
	add rsp, 16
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
	int3
	int3
	.size kernel_get_proc_ucred, . - kernel_get_proc_ucred
.endif

.ifndef FROM_C_kernel_get_ucred_authid
	.section .text.kernel_get_ucred_authid,"ax",@progbits
	.globl kernel_get_ucred_authid
	.type kernel_get_ucred_authid,@function
kernel_get_ucred_authid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 8], 0
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9ccd6
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9ccd6
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L9ccdd
	jmp .L9ccf9
.L9ccd6:
	xor edi, edi
	test rdi, rdi
	je .L9ccf9
.L9ccdd:
	add rdi, 88
	lea rsi, [rbp - 8]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	jne .L9ccf9
	mov rax, qword ptr [rbp - 8]
	jmp .L9ccfb
.L9ccf9:
	xor eax, eax
.L9ccfb:
	add rsp, 16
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
	int3
	int3
	.size kernel_get_ucred_authid, . - kernel_get_ucred_authid
.endif

.ifndef FROM_C_kernel_set_ucred_prison
	.section .text.kernel_set_ucred_prison,"ax",@progbits
	.globl kernel_set_ucred_prison
	.type kernel_set_ucred_prison,@function
kernel_set_ucred_prison:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 16], rsi
	mov qword ptr [rbp - 8], 0
	call kernel_get_proc
	test rax, rax
	je .L9cd57
	add rax, 64
	lea rsi, [rbp - 8]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9cd57
	mov rsi, qword ptr [rbp - 8]
	test rsi, rsi
	jne .L9cd5e
.L9cd50:
	mov eax, 4294967295
	jmp .L9cd74
.L9cd57:
	xor esi, esi
	test rsi, rsi
	je .L9cd50
.L9cd5e:
	add rsi, 48
	lea rdi, [rbp - 16]
	mov edx, 8
	call kernel_copyin
	neg eax
	sbb eax, eax
.L9cd74:
	add rsp, 16
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_set_ucred_prison, . - kernel_set_ucred_prison
.endif

.ifndef FROM_C_kernel_set_ucred_authid
	.section .text.kernel_set_ucred_authid,"ax",@progbits
	.globl kernel_set_ucred_authid
	.type kernel_set_ucred_authid,@function
kernel_set_ucred_authid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 16], rsi
	mov qword ptr [rbp - 8], 0
	call kernel_get_proc
	test rax, rax
	je .L9cdc7
	add rax, 64
	lea rsi, [rbp - 8]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9cdc7
	mov rsi, qword ptr [rbp - 8]
	test rsi, rsi
	jne .L9cdce
.L9cdc0:
	mov eax, 4294967295
	jmp .L9cde4
.L9cdc7:
	xor esi, esi
	test rsi, rsi
	je .L9cdc0
.L9cdce:
	add rsi, 88
	lea rdi, [rbp - 16]
	mov edx, 8
	call kernel_copyin
	neg eax
	sbb eax, eax
.L9cde4:
	add rsp, 16
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_set_ucred_authid, . - kernel_set_ucred_authid
.endif

.ifndef FROM_C_kernel_get_ucred_caps
	.section .text.kernel_get_ucred_caps,"ax",@progbits
	.globl kernel_get_ucred_caps
	.type kernel_get_ucred_caps,@function
kernel_get_ucred_caps:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9ce34
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9ce34
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L9ce3b
.L9ce2d:
	mov eax, 4294967295
	jmp .L9ce50
.L9ce34:
	xor edi, edi
	test rdi, rdi
	je .L9ce2d
.L9ce3b:
	add rdi, 96
	mov edx, 16
	mov rsi, rbx
	call kernel_copyout
	neg eax
	sbb eax, eax
.L9ce50:
	add rsp, 8
	pop rbx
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
	.size kernel_get_ucred_caps, . - kernel_get_ucred_caps
.endif

.ifndef FROM_C_kernel_set_ucred_caps
	.section .text.kernel_set_ucred_caps,"ax",@progbits
	.globl kernel_set_ucred_caps
	.type kernel_set_ucred_caps,@function
kernel_set_ucred_caps:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9cea4
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9cea4
	mov rsi, qword ptr [rbp - 16]
	test rsi, rsi
	jne .L9ceab
.L9ce9d:
	mov eax, 4294967295
	jmp .L9cec0
.L9cea4:
	xor esi, esi
	test rsi, rsi
	je .L9ce9d
.L9ceab:
	add rsi, 96
	mov edx, 16
	mov rdi, rbx
	call kernel_copyin
	neg eax
	sbb eax, eax
.L9cec0:
	add rsp, 8
	pop rbx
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
	.size kernel_set_ucred_caps, . - kernel_set_ucred_caps
.endif

.ifndef FROM_C_kernel_get_ucred_attrs
	.section .text.kernel_get_ucred_attrs,"ax",@progbits
	.globl kernel_get_ucred_attrs
	.type kernel_get_ucred_attrs,@function
kernel_get_ucred_attrs:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9cf14
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9cf14
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L9cf1b
.L9cf0d:
	mov eax, 4294967295
	jmp .L9cf30
.L9cf14:
	xor edi, edi
	test rdi, rdi
	je .L9cf0d
.L9cf1b:
	sub rdi, -128
	mov edx, 32
	mov rsi, rbx
	call kernel_copyout
	neg eax
	sbb eax, eax
.L9cf30:
	add rsp, 8
	pop rbx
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
	.size kernel_get_ucred_attrs, . - kernel_get_ucred_attrs
.endif

.ifndef FROM_C_kernel_set_ucred_attrs
	.section .text.kernel_set_ucred_attrs,"ax",@progbits
	.globl kernel_set_ucred_attrs
	.type kernel_set_ucred_attrs,@function
kernel_set_ucred_attrs:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9cf84
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9cf84
	mov rsi, qword ptr [rbp - 16]
	test rsi, rsi
	jne .L9cf8b
.L9cf7d:
	mov eax, 4294967295
	jmp .L9cfa0
.L9cf84:
	xor esi, esi
	test rsi, rsi
	je .L9cf7d
.L9cf8b:
	sub rsi, -128
	mov edx, 32
	mov rdi, rbx
	call kernel_copyin
	neg eax
	sbb eax, eax
.L9cfa0:
	add rsp, 8
	pop rbx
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
	.size kernel_set_ucred_attrs, . - kernel_set_ucred_attrs
.endif

.ifndef FROM_C_kernel_get_ucred_uid
	.section .text.kernel_get_ucred_uid,"ax",@progbits
	.globl kernel_get_ucred_uid
	.type kernel_get_ucred_uid,@function
kernel_get_ucred_uid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov dword ptr [rbp - 4], 4294967295
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9cffa
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9cffa
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L9d001
.L9cff3:
	mov eax, 4294967295
	jmp .L9d01a
.L9cffa:
	xor edi, edi
	test rdi, rdi
	je .L9cff3
.L9d001:
	add rdi, 4
	lea rsi, [rbp - 4]
	mov edx, 4
	call kernel_copyout
	neg eax
	sbb eax, eax
	or eax, dword ptr [rbp - 4]
.L9d01a:
	add rsp, 16
	pop rbp
	ret
	.size kernel_get_ucred_uid, . - kernel_get_ucred_uid
.endif

.ifndef FROM_C_kernel_set_ucred_uid
	.section .text.kernel_set_ucred_uid,"ax",@progbits
	.globl kernel_set_ucred_uid
	.type kernel_set_ucred_uid,@function
kernel_set_ucred_uid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov dword ptr [rbp - 4], esi
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9d066
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d066
	mov rsi, qword ptr [rbp - 16]
	test rsi, rsi
	jne .L9d06d
.L9d05f:
	mov eax, 4294967295
	jmp .L9d083
.L9d066:
	xor esi, esi
	test rsi, rsi
	je .L9d05f
.L9d06d:
	add rsi, 4
	lea rdi, [rbp - 4]
	mov edx, 4
	call kernel_copyin
	neg eax
	sbb eax, eax
.L9d083:
	add rsp, 16
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_set_ucred_uid, . - kernel_set_ucred_uid
.endif

.ifndef FROM_C_kernel_get_ucred_ruid
	.section .text.kernel_get_ucred_ruid,"ax",@progbits
	.globl kernel_get_ucred_ruid
	.type kernel_get_ucred_ruid,@function
kernel_get_ucred_ruid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov dword ptr [rbp - 4], 4294967295
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9d0da
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d0da
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L9d0e1
.L9d0d3:
	mov eax, 4294967295
	jmp .L9d0fa
.L9d0da:
	xor edi, edi
	test rdi, rdi
	je .L9d0d3
.L9d0e1:
	add rdi, 8
	lea rsi, [rbp - 4]
	mov edx, 4
	call kernel_copyout
	neg eax
	sbb eax, eax
	or eax, dword ptr [rbp - 4]
.L9d0fa:
	add rsp, 16
	pop rbp
	ret
	.size kernel_get_ucred_ruid, . - kernel_get_ucred_ruid
.endif

.ifndef FROM_C_kernel_set_ucred_ruid
	.section .text.kernel_set_ucred_ruid,"ax",@progbits
	.globl kernel_set_ucred_ruid
	.type kernel_set_ucred_ruid,@function
kernel_set_ucred_ruid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov dword ptr [rbp - 4], esi
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9d146
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d146
	mov rsi, qword ptr [rbp - 16]
	test rsi, rsi
	jne .L9d14d
.L9d13f:
	mov eax, 4294967295
	jmp .L9d163
.L9d146:
	xor esi, esi
	test rsi, rsi
	je .L9d13f
.L9d14d:
	add rsi, 8
	lea rdi, [rbp - 4]
	mov edx, 4
	call kernel_copyin
	neg eax
	sbb eax, eax
.L9d163:
	add rsp, 16
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_set_ucred_ruid, . - kernel_set_ucred_ruid
.endif

.ifndef FROM_C_kernel_get_ucred_svuid
	.section .text.kernel_get_ucred_svuid,"ax",@progbits
	.globl kernel_get_ucred_svuid
	.type kernel_get_ucred_svuid,@function
kernel_get_ucred_svuid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov dword ptr [rbp - 4], 4294967295
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9d1ba
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d1ba
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L9d1c1
.L9d1b3:
	mov eax, 4294967295
	jmp .L9d1da
.L9d1ba:
	xor edi, edi
	test rdi, rdi
	je .L9d1b3
.L9d1c1:
	add rdi, 12
	lea rsi, [rbp - 4]
	mov edx, 4
	call kernel_copyout
	neg eax
	sbb eax, eax
	or eax, dword ptr [rbp - 4]
.L9d1da:
	add rsp, 16
	pop rbp
	ret
	.size kernel_get_ucred_svuid, . - kernel_get_ucred_svuid
.endif

.ifndef FROM_C_kernel_set_ucred_svuid
	.section .text.kernel_set_ucred_svuid,"ax",@progbits
	.globl kernel_set_ucred_svuid
	.type kernel_set_ucred_svuid,@function
kernel_set_ucred_svuid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov dword ptr [rbp - 4], esi
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9d226
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d226
	mov rsi, qword ptr [rbp - 16]
	test rsi, rsi
	jne .L9d22d
.L9d21f:
	mov eax, 4294967295
	jmp .L9d243
.L9d226:
	xor esi, esi
	test rsi, rsi
	je .L9d21f
.L9d22d:
	add rsi, 12
	lea rdi, [rbp - 4]
	mov edx, 4
	call kernel_copyin
	neg eax
	sbb eax, eax
.L9d243:
	add rsp, 16
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_set_ucred_svuid, . - kernel_set_ucred_svuid
.endif

.ifndef FROM_C_kernel_get_ucred_rgid
	.section .text.kernel_get_ucred_rgid,"ax",@progbits
	.globl kernel_get_ucred_rgid
	.type kernel_get_ucred_rgid,@function
kernel_get_ucred_rgid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov dword ptr [rbp - 4], 4294967295
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9d29a
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d29a
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L9d2a1
.L9d293:
	mov eax, 4294967295
	jmp .L9d2ba
.L9d29a:
	xor edi, edi
	test rdi, rdi
	je .L9d293
.L9d2a1:
	add rdi, 20
	lea rsi, [rbp - 4]
	mov edx, 4
	call kernel_copyout
	neg eax
	sbb eax, eax
	or eax, dword ptr [rbp - 4]
.L9d2ba:
	add rsp, 16
	pop rbp
	ret
	.size kernel_get_ucred_rgid, . - kernel_get_ucred_rgid
.endif

.ifndef FROM_C_kernel_set_ucred_rgid
	.section .text.kernel_set_ucred_rgid,"ax",@progbits
	.globl kernel_set_ucred_rgid
	.type kernel_set_ucred_rgid,@function
kernel_set_ucred_rgid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov dword ptr [rbp - 4], esi
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9d306
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d306
	mov rsi, qword ptr [rbp - 16]
	test rsi, rsi
	jne .L9d30d
.L9d2ff:
	mov eax, 4294967295
	jmp .L9d323
.L9d306:
	xor esi, esi
	test rsi, rsi
	je .L9d2ff
.L9d30d:
	add rsi, 20
	lea rdi, [rbp - 4]
	mov edx, 4
	call kernel_copyin
	neg eax
	sbb eax, eax
.L9d323:
	add rsp, 16
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_set_ucred_rgid, . - kernel_set_ucred_rgid
.endif

.ifndef FROM_C_kernel_get_ucred_svgid
	.section .text.kernel_get_ucred_svgid,"ax",@progbits
	.globl kernel_get_ucred_svgid
	.type kernel_get_ucred_svgid,@function
kernel_get_ucred_svgid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov dword ptr [rbp - 4], 4294967295
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9d37a
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d37a
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L9d381
.L9d373:
	mov eax, 4294967295
	jmp .L9d39a
.L9d37a:
	xor edi, edi
	test rdi, rdi
	je .L9d373
.L9d381:
	add rdi, 24
	lea rsi, [rbp - 4]
	mov edx, 4
	call kernel_copyout
	neg eax
	sbb eax, eax
	or eax, dword ptr [rbp - 4]
.L9d39a:
	add rsp, 16
	pop rbp
	ret
	.size kernel_get_ucred_svgid, . - kernel_get_ucred_svgid
.endif

.ifndef FROM_C_kernel_set_ucred_svgid
	.section .text.kernel_set_ucred_svgid,"ax",@progbits
	.globl kernel_set_ucred_svgid
	.type kernel_set_ucred_svgid,@function
kernel_set_ucred_svgid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov dword ptr [rbp - 4], esi
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9d3e6
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d3e6
	mov rsi, qword ptr [rbp - 16]
	test rsi, rsi
	jne .L9d3ed
.L9d3df:
	mov eax, 4294967295
	jmp .L9d403
.L9d3e6:
	xor esi, esi
	test rsi, rsi
	je .L9d3df
.L9d3ed:
	add rsi, 24
	lea rdi, [rbp - 4]
	mov edx, 4
	call kernel_copyin
	neg eax
	sbb eax, eax
.L9d403:
	add rsp, 16
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_set_ucred_svgid, . - kernel_set_ucred_svgid
.endif

.ifndef FROM_C_kernel_get_proc_filedesc
	.section .text.kernel_get_proc_filedesc,"ax",@progbits
	.globl kernel_get_proc_filedesc
	.type kernel_get_proc_filedesc,@function
kernel_get_proc_filedesc:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 8], 0
	call kernel_get_proc
	test rax, rax
	je .L9d449
	add rax, 72
	lea rsi, [rbp - 8]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d449
	mov rax, qword ptr [rbp - 8]
	jmp .L9d44b
.L9d449:
	xor eax, eax
.L9d44b:
	add rsp, 16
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
	int3
	int3
	.size kernel_get_proc_filedesc, . - kernel_get_proc_filedesc
.endif

.ifndef FROM_C_kernel_get_vmem_entry
	.section .text.kernel_get_vmem_entry,"ax",@progbits
	.globl kernel_get_vmem_entry
	.type kernel_get_vmem_entry,@function
kernel_get_vmem_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov rbx, rsi
	call kernel_get_proc
	test rax, rax
	je .L9d4b7
	add rax, 512
	lea rsi, [rbp - 64]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d4b7
	lea rax, [rip + data_7c75e0]
	mov rdi, qword ptr [rax]
	add rdi, qword ptr [rbp - 64]
	lea rsi, [rbp - 40]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	je .L9d4c6
.L9d4b7:
	xor eax, eax
.L9d4b9:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L9d4c6:
	mov rdi, qword ptr [rbp - 40]
	test rdi, rdi
	.byte 0x0f,0x84,0x7f,0x00,0x00,0x00
	lea r14, [rbp - 56]
	lea r15, [rbp - 48]
	lea r12, [rbp - 40]
	nop
.L9d4e0:
	add rdi, 32
	mov edx, 8
	mov rsi, r14
	call kernel_copyout
	test eax, eax
	jne .L9d4b7
	mov rdi, qword ptr [rbp - 40]
	add rdi, 40
	mov edx, 8
	mov rsi, r15
	call kernel_copyout
	test eax, eax
	jne .L9d4b7
	cmp qword ptr [rbp - 56], rbx
	jbe .L9d523
	mov rdi, qword ptr [rbp - 40]
	add rdi, 16
	mov edx, 8
	jmp .L9d539
.L9d523:
	mov rax, qword ptr [rbp - 40]
	cmp qword ptr [rbp - 48], rbx
	ja .L9d4b9
	add rax, 24
	mov edx, 8
	mov rdi, rax
.L9d539:
	mov rsi, r12
	call kernel_copyout
	test eax, eax
	jne .L9d4b7
	mov rdi, qword ptr [rbp - 40]
	test rdi, rdi
	jne .L9d4e0
	mov rax, qword ptr [rip + __error_0]
	test rax, rax
	je .L9d4b7
	call rax
	mov dword ptr [rax], 14
	jmp .L9d4b7
	int3
	.size kernel_get_vmem_entry, . - kernel_get_vmem_entry
.endif

.ifndef FROM_C_kernel_get_vmem_protection
	.section .text.kernel_get_vmem_protection,"ax",@progbits
	.globl kernel_get_vmem_protection
	.type kernel_get_vmem_protection,@function
kernel_get_vmem_protection:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdx
	mov r14, rsi
	call kernel_get_vmem_entry
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L9d664
	add rbx, r14
	mov r12d, 4294967295
	mov r15b, 1
	mov r13d, 4294967295
	jmp .L9d5d4
	nop dword ptr [rax]
.L9d5b0:
	mov r12d, eax
.L9d5b3:
	mov rdi, qword ptr [rbp - 56]
	add rdi, 8
	mov edx, 8
	lea rsi, [rbp - 56]
	call kernel_copyout
	xor r15d, r15d
	test eax, eax
	jne .L9d68c
.L9d5d4:
	mov rdi, qword ptr [rbp - 56]
	test rdi, rdi
	je .L9d66c
	add rdi, 32
	mov edx, 8
	lea rsi, [rbp - 64]
	call kernel_copyout
	test eax, eax
	jne .L9d68c
	mov rcx, qword ptr [rbp - 64]
	cmp rcx, r14
	setae al
	cmp rcx, rbx
	jae .L9d66c
	or r15b, al
	test r15b, 1
	je .L9d66c
	mov rdi, qword ptr [rbp - 56]
	add rdi, 100
	mov edx, 1
	lea rsi, [rbp - 41]
	call kernel_copyout
	test eax, eax
	jne .L9d68c
	movzx eax, byte ptr [rbp - 41]
	test r12d, r12d
	js .L9d5b0
	andn eax, eax, r12d
	je .L9d5b3
	mov rax, qword ptr [rip + __error_0]
	mov ebx, 22
	mov r12d, 4294967295
	mov r13d, 4294967295
	test rax, rax
	jne .L9d685
	jmp .L9d68c
.L9d664:
	mov r13d, 4294967295
	jmp .L9d68c
.L9d66c:
	test r12d, r12d
	jns .L9d689
	mov rax, qword ptr [rip + __error_0]
	mov ebx, 14
	mov r13d, r12d
	test rax, rax
	je .L9d68c
.L9d685:
	call rax
	mov dword ptr [rax], ebx
.L9d689:
	mov r13d, r12d
.L9d68c:
	mov eax, r13d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size kernel_get_vmem_protection, . - kernel_get_vmem_protection
.endif

.ifndef FROM_C_kernel_set_vmem_protection
	.section .text.kernel_set_vmem_protection,"ax",@progbits
	.globl kernel_set_vmem_protection
	.type kernel_set_vmem_protection,@function
kernel_set_vmem_protection:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov byte ptr [rbp - 41], cl
	test ecx, ecx
	js .L9d769
	mov rbx, rdx
	mov r14, rsi
	call kernel_get_vmem_entry
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L9d761
	add rbx, r14
	mov r12b, 1
	lea r15, [rbp - 64]
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9d6f0:
	mov rdi, qword ptr [rbp - 56]
	test rdi, rdi
	je .L9d783
	add rdi, 32
	mov edx, 8
	mov rsi, r15
	call kernel_copyout
	test eax, eax
	jne .L9d761
	mov rcx, qword ptr [rbp - 64]
	cmp rcx, r14
	setae al
	cmp rcx, rbx
	jae .L9d783
	or r12b, al
	test r12b, 1
	je .L9d783
	mov rsi, qword ptr [rbp - 56]
	add rsi, 100
	mov edx, 1
	lea rdi, [rbp - 41]
	call kernel_copyin
	test eax, eax
	jne .L9d761
	mov rdi, qword ptr [rbp - 56]
	add rdi, 8
	mov edx, 8
	lea rsi, [rbp - 56]
	call kernel_copyout
	xor r12d, r12d
	test eax, eax
	je .L9d6f0
.L9d761:
	mov r13d, 4294967295
	jmp .L9d783
.L9d769:
	mov rax, qword ptr [rip + __error_0]
	mov r13d, 4294967295
	test rax, rax
	je .L9d783
	call rax
	mov dword ptr [rax], 22
.L9d783:
	mov eax, r13d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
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
	.size kernel_set_vmem_protection, . - kernel_set_vmem_protection
.endif

.ifndef FROM_C_kernel_mprotect
	.section .text.kernel_mprotect,"ax",@progbits
	.globl kernel_mprotect
	.type kernel_mprotect,@function
kernel_mprotect:
	jmp kernel_set_vmem_protection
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
	.size kernel_mprotect, . - kernel_mprotect
.endif

.ifndef FROM_C_kernel_get_proc_file
	.section .text.kernel_get_proc_file,"ax",@progbits
	.globl kernel_get_proc_file
	.type kernel_get_proc_file,@function
kernel_get_proc_file:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, esi
	call kernel_get_proc
	test rax, rax
	je .L9d830
	add rax, 72
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d830
	mov rdi, qword ptr [rbp - 16]
	lea rsi, [rbp - 40]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	jne .L9d830
	shl ebx, 4
	lea eax, [rbx + 2*rbx + 8]
	movsxd rdi, eax
	add rdi, qword ptr [rbp - 40]
	lea rsi, [rbp - 32]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	jne .L9d830
	mov rdi, qword ptr [rbp - 32]
	lea rsi, [rbp - 24]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	jne .L9d830
	mov rax, qword ptr [rbp - 24]
	jmp .L9d832
.L9d830:
	xor eax, eax
.L9d832:
	add rsp, 40
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_get_proc_file, . - kernel_get_proc_file
.endif

.ifndef FROM_C_kernel_overlap_sockets
	.section .text.kernel_overlap_sockets,"ax",@progbits
	.globl kernel_overlap_sockets
	.type kernel_overlap_sockets,@function
kernel_overlap_sockets:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r14d, edx
	mov ebx, esi
	mov r15d, edi
	call kernel_get_proc_file
	test rax, rax
	je .L9d879
	mov r12, rax
	lea rsi, [rbp - 40]
	mov edx, 4
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	je .L9d88b
.L9d879:
	mov eax, 4294967295
.L9d87e:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L9d88b:
	inc dword ptr [rbp - 40]
	lea rdi, [rbp - 40]
	mov edx, 4
	mov rsi, r12
	call kernel_copyin
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L9d87e
	mov edi, r15d
	mov esi, ebx
	call kernel_get_proc_file
	test rax, rax
	je .L9d8f3
	add rax, 24
	lea rsi, [rbp - 48]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d8f3
	mov edi, 288
	add rdi, qword ptr [rbp - 48]
	lea rsi, [rbp - 40]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	jne .L9d8f3
	mov rbx, qword ptr [rbp - 40]
	jmp .L9d8f5
.L9d8f3:
	xor ebx, ebx
.L9d8f5:
	mov eax, 4294967295
	test rbx, rbx
	je .L9d87e
	mov edi, r15d
	mov esi, r14d
	call kernel_get_proc_file
	test rax, rax
	je .L9d879
	mov r12, rax
	lea rsi, [rbp - 40]
	mov edx, 4
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d879
	inc dword ptr [rbp - 40]
	lea rdi, [rbp - 40]
	mov edx, 4
	mov rsi, r12
	call kernel_copyin
	test eax, eax
	jne .L9d879
	mov edi, r15d
	mov esi, r14d
	call kernel_get_proc_file
	test rax, rax
	je .L9d999
	add rax, 24
	lea rsi, [rbp - 48]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9d999
	mov edi, 288
	add rdi, qword ptr [rbp - 48]
	lea rsi, [rbp - 40]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	jne .L9d999
	mov rax, qword ptr [rbp - 40]
	jmp .L9d99b
.L9d999:
	xor eax, eax
.L9d99b:
	test rax, rax
	je .L9d879
	add rax, 16
	mov qword ptr [rbp - 40], rax
	lea rsi, [rbx + 16]
	lea rdi, [rbp - 40]
	mov edx, 8
	call kernel_copyin
	test eax, eax
	mov eax, 4294967295
	jne .L9d87e
	mov dword ptr [rbp - 48], 322371584
	add rbx, 192
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, rbx
	call kernel_copyin
	neg eax
	sbb eax, eax
	jmp .L9d87e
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
	.size kernel_overlap_sockets, . - kernel_overlap_sockets
.endif

.ifndef FROM_C_kernel_get_proc_rootdir
	.section .text.kernel_get_proc_rootdir,"ax",@progbits
	.globl kernel_get_proc_rootdir
	.type kernel_get_proc_rootdir,@function
kernel_get_proc_rootdir:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 8], 0
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9da46
	add rax, 72
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9da46
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L9da4d
	jmp .L9da69
.L9da46:
	xor edi, edi
	test rdi, rdi
	je .L9da69
.L9da4d:
	add rdi, 16
	lea rsi, [rbp - 8]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	jne .L9da69
	mov rax, qword ptr [rbp - 8]
	jmp .L9da6b
.L9da69:
	xor eax, eax
.L9da6b:
	add rsp, 16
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
	int3
	int3
	.size kernel_get_proc_rootdir, . - kernel_get_proc_rootdir
.endif

.ifndef FROM_C_kernel_get_proc_jaildir
	.section .text.kernel_get_proc_jaildir,"ax",@progbits
	.globl kernel_get_proc_jaildir
	.type kernel_get_proc_jaildir,@function
kernel_get_proc_jaildir:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 8], 0
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	test rax, rax
	je .L9dac6
	add rax, 72
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9dac6
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L9dacd
	jmp .L9dae9
.L9dac6:
	xor edi, edi
	test rdi, rdi
	je .L9dae9
.L9dacd:
	add rdi, 24
	lea rsi, [rbp - 8]
	mov edx, 8
	call kernel_copyout
	test eax, eax
	jne .L9dae9
	mov rax, qword ptr [rbp - 8]
	jmp .L9daeb
.L9dae9:
	xor eax, eax
.L9daeb:
	add rsp, 16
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
	int3
	int3
	.size kernel_get_proc_jaildir, . - kernel_get_proc_jaildir
.endif

.ifndef FROM_C_kernel_set_proc_rootdir
	.section .text.kernel_set_proc_rootdir,"ax",@progbits
	.globl kernel_set_proc_rootdir
	.type kernel_set_proc_rootdir,@function
kernel_set_proc_rootdir:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 24], rsi
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	xor ebx, ebx
	test rax, rax
	je .L9db45
	add rax, 72
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9db45
	mov rsi, qword ptr [rbp - 16]
	test rsi, rsi
	jne .L9db4c
	jmp .L9db62
.L9db45:
	xor esi, esi
	test rsi, rsi
	je .L9db62
.L9db4c:
	add rsi, 16
	lea rdi, [rbp - 24]
	mov edx, 8
	call kernel_copyin
	neg eax
	sbb ebx, ebx
.L9db62:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size kernel_set_proc_rootdir, . - kernel_set_proc_rootdir
.endif

.ifndef FROM_C_kernel_set_proc_jaildir
	.section .text.kernel_set_proc_jaildir,"ax",@progbits
	.globl kernel_set_proc_jaildir
	.type kernel_set_proc_jaildir,@function
kernel_set_proc_jaildir:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 24], rsi
	mov qword ptr [rbp - 16], 0
	call kernel_get_proc
	xor ebx, ebx
	test rax, rax
	je .L9dbb5
	add rax, 72
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call kernel_copyout
	test eax, eax
	jne .L9dbb5
	mov rsi, qword ptr [rbp - 16]
	test rsi, rsi
	jne .L9dbbc
	jmp .L9dbd2
.L9dbb5:
	xor esi, esi
	test rsi, rsi
	je .L9dbd2
.L9dbbc:
	add rsi, 24
	lea rdi, [rbp - 24]
	mov edx, 8
	call kernel_copyin
	neg eax
	sbb ebx, ebx
.L9dbd2:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size kernel_set_proc_jaildir, . - kernel_set_proc_jaildir
.endif

.ifndef FROM_C___rtld_find_file
	.section .text.__rtld_find_file,"ax",@progbits
	.globl __rtld_find_file
	.type __rtld_find_file,@function
__rtld_find_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1544
	mov qword ptr [rbp - 48], 255
	mov r15d, 4294967295
	test rdi, rdi
	je .L9df7d
	mov rbx, rsi
	test rsi, rsi
	je .L9df7d
	mov r14, rdi
	cmp byte ptr [rdi], 0
	je .L9df7d
	mov byte ptr [rbx], 0
	cmp byte ptr [r14], 47
	jne .L9dc60
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, r14
	xor eax, eax
	.byte 0x67,0xe8,0xdd,0xb2,0xff,0xff
	mov r15, rax
	test r15d, r15d
	jne .L9df7d
	mov rdi, rbx
	mov rsi, r14
	call qword ptr [rip + strcpy_3]
	jmp .L9df7d
.L9dc60:
	lea rsi, [rip + aSystemPrivLibS]
	xor r15d, r15d
	mov rdi, rbx
	mov rdx, r14
	xor eax, eax
	call qword ptr [rip + sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x91,0xb2,0xff,0xff
	test rax, rax
	je .L9df7d
	lea rsi, [rip + aSystemCommonLi]
	xor r15d, r15d
	mov rdi, rbx
	mov rdx, r14
	xor eax, eax
	call qword ptr [rip + sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x59,0xb2,0xff,0xff
	test rax, rax
	je .L9df7d
	lea rsi, [rip + aSystemExPrivEx]
	xor r15d, r15d
	mov rdi, rbx
	mov rdx, r14
	xor eax, eax
	call qword ptr [rip + sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x21,0xb2,0xff,0xff
	test rax, rax
	je .L9df7d
	lea rsi, [rip + aSystemExCommon]
	xor r15d, r15d
	mov rdi, rbx
	mov rdx, r14
	xor eax, eax
	call qword ptr [rip + sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xe9,0xb1,0xff,0xff
	test rax, rax
	je .L9df7d
	xor r15d, r15d
	lea rdx, [rbp - 560]
	lea rcx, [rbp - 48]
	mov edi, 602
	xor esi, esi
	xor eax, eax
	.byte 0x67,0xe8,0xc3,0xb1,0xff,0xff
	test rax, rax
	je .L9de8c
.L9dd66:
	lea rdi, [rip + aLdLibraryPath]
	call qword ptr [rip + getenv_0]
	test rax, rax
	je .L9dde9
	mov r12, rax
	movzx eax, byte ptr [rax]
	test al, al
	je .L9dde9
	inc r12
	xor r15d, r15d
	lea r13, [rip + __crt_syscall]
	jmp .L9ddd1
.L9dd91:
	mov word ptr [rbx + r15 + 1], 47
	mov rdi, rbx
	mov rsi, r14
	call qword ptr [rip + strcat]
	xor r15d, r15d
	mov edi, 188
	mov rsi, rbx
	lea rdx, [rbp - 304]
	xor eax, eax
	call r13
	test rax, rax
	je .L9df7d
.L9ddc5:
	movzx eax, byte ptr [r12]
	inc r12
	test al, al
	je .L9dde9
.L9ddd1:
	mov byte ptr [rbx + r15], al
	cmp byte ptr [rbx + r15 + 1], 58
	je .L9dd91
	cmp byte ptr [r12], 0
	je .L9dd91
	inc r15
	jmp .L9ddc5
.L9dde9:
	lea rsi, [rip + aUserHomebrewLi]
	xor r15d, r15d
	mov rdi, rbx
	mov rdx, r14
	xor eax, eax
	call qword ptr [rip + sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x08,0xb1,0xff,0xff
	test rax, rax
	je .L9df7d
	xor r15d, r15d
	lea rsi, [rbp - 1584]
	mov edi, 326
	mov edx, 1024
	xor eax, eax
	.byte 0x67,0xe8,0xe3,0xb0,0xff,0xff
	test rax, rax
	jne .L9de7e
	lea rsi, [rip + aSS_0]
	lea rdx, [rbp - 1584]
	mov rdi, rbx
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xab,0xb0,0xff,0xff
	test rax, rax
	je .L9df7d
.L9de7e:
	mov byte ptr [rbx], 0
	mov r15d, 4294967295
	jmp .L9df7d
.L9de8c:
	lea rsi, [rip + aSPrivLibS]
	lea rdx, [rbp - 560]
	mov rdi, rbx
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x61,0xb0,0xff,0xff
	test rax, rax
	je .L9df7d
	lea rsi, [rip + aSCommonLibS]
	xor r15d, r15d
	lea rdx, [rbp - 560]
	mov rdi, rbx
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x22,0xb0,0xff,0xff
	test rax, rax
	je .L9df7d
	lea rsi, [rip + aSPrivExLibS]
	xor r15d, r15d
	lea rdx, [rbp - 560]
	mov rdi, rbx
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xe7,0xaf,0xff,0xff
	test rax, rax
	je .L9df7d
	lea rsi, [rip + aSCommonExLibS]
	xor r15d, r15d
	lea rdx, [rbp - 560]
	mov rdi, rbx
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xac,0xaf,0xff,0xff
	test rax, rax
	jne .L9dd66
.L9df7d:
	mov eax, r15d
	add rsp, 1544
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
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
	int3
	.size __rtld_find_file, . - __rtld_find_file
.endif

.ifndef FROM_C___rtld_lib_new
	.section .text.__rtld_lib_new,"ax",@progbits
	.globl __rtld_lib_new
	.type __rtld_lib_new,@function
__rtld_lib_new:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1032
	mov r14, rsi
	mov rbx, rdi
	mov rax, rdi
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L9dfc0:
	mov r15, rax
	test rax, rax
	je .L9dfd4
	mov rax, qword ptr [r15 + 1104]
	test rax, rax
	jne .L9dfc0
.L9dfd4:
	lea rsi, [rbp - 1056]
	mov rdi, r14
	call __rtld_find_file
	test eax, eax
	je .L9dff7
	lea rdi, [rbp - 1056]
	mov rsi, r14
	call qword ptr [rip + strcpy_3]
.L9dff7:
	lea rsi, [rbp - 1056]
	mov rdi, r15
	call __rtld_lib_soname2lib
	test rax, rax
	je .L9e0bc
	mov r15, rax
	mov edi, 1
	mov esi, 1136
	call qword ptr [rip + calloc_4]
	mov r14, rax
	mov qword ptr [rax + 1104], rbx
	mov qword ptr [rax + 1128], r15
	lea rax, [rip + ref_open]
	mov qword ptr [r14], rax
	lea rax, [rip + ref_init]
	mov qword ptr [r14 + 8], rax
	lea rax, [rip + ref_sym2addr]
	mov qword ptr [r14 + 16], rax
	lea rax, [rip + ref_addr2sym]
	mov qword ptr [r14 + 24], rax
	lea rax, [rip + ref_fini]
	mov qword ptr [r14 + 32], rax
	lea rax, [rip + ref_close]
	mov qword ptr [r14 + 40], rax
	lea rax, [rip + ref_destroy]
	mov qword ptr [r14 + 48], rax
	mov dword ptr [r14 + 1096], 0
	mov rax, qword ptr [r15 + 1080]
	mov qword ptr [r14 + 1080], rax
	mov rax, qword ptr [r15 + 1088]
	mov qword ptr [r14 + 1088], rax
	lea rdi, [r14 + 56]
	add r15, 56
	mov rsi, r15
	call qword ptr [rip + strcpy_3]
	mov rax, r14
	jmp .L9e103
.L9e0bc:
	lea rdi, [rip + aSprx]
	call qword ptr [rip + strlen_0]
	mov r15, rax
	mov rdi, r14
	call qword ptr [rip + strlen_0]
	cmp rax, r15
	jb .L9e0f7
	add rax, r14
	sub rax, r15
	lea rsi, [rip + aSprx]
	mov rdi, rax
	mov rdx, r15
	call qword ptr [rip + strncmp_1]
	test eax, eax
	je .L9e111
.L9e0f7:
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0xfd,0x06,0x00,0x00
.L9e103:
	add rsp, 1032
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L9e111:
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0x23,0x16,0x00,0x00
	jmp .L9e103
	int3
	.size __rtld_lib_new, . - __rtld_lib_new
.endif

.ifndef FROM_C___rtld_lib_soname2lib
	.section .text.__rtld_lib_soname2lib,"ax",@progbits
	.globl __rtld_lib_soname2lib
	.type __rtld_lib_soname2lib,@function
__rtld_lib_soname2lib:
.L9e120:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .L9e17b
	mov r14, rsi
	mov rbx, rdi
	add rdi, 56
	call qword ptr [rip + strcmp_3]
	test eax, eax
	je .L9e182
	mov r15, qword ptr [rbx + 1112]
	xor ebx, ebx
	test r15, r15
	je .L9e182
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9e160:
	mov rdi, qword ptr [r15]
	mov rsi, r14
	call .L9e120
	test rax, rax
	jne .L9e17f
	mov r15, qword ptr [r15 + 8]
	test r15, r15
	jne .L9e160
	jmp .L9e182
.L9e17b:
	xor ebx, ebx
	jmp .L9e182
.L9e17f:
	mov rbx, rax
.L9e182:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size __rtld_lib_soname2lib, . - __rtld_lib_soname2lib
.endif

.ifndef FROM_C_ref_open
	.section .text.ref_open,"ax",@progbits
	.globl ref_open
	.type ref_open,@function
ref_open:
	mov rdi, qword ptr [rdi + 1128]
	test rdi, rdi
	je .L9e1b2
	mov ecx, dword ptr [rdi + 1096]
	lea eax, [rcx + 1]
	mov dword ptr [rdi + 1096], eax
	xor eax, eax
	test ecx, ecx
	je .L9e1b8
	ret
.L9e1b2:
	mov eax, 4294967295
	ret
.L9e1b8:
	jmp qword ptr [rdi]
	int3
	int3
	int3
	int3
	int3
	int3
	.size ref_open, . - ref_open
.endif

.ifndef FROM_C_ref_init
	.section .text.ref_init,"ax",@progbits
	.globl ref_init
	.type ref_init,@function
ref_init:
	xor eax, eax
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
	.size ref_init, . - ref_init
.endif

.ifndef FROM_C_ref_sym2addr
	.section .text.ref_sym2addr,"ax",@progbits
	.globl ref_sym2addr
	.type ref_sym2addr,@function
ref_sym2addr:
	test rsi, rsi
	je .L9e1e7
	mov rdi, qword ptr [rdi + 1128]
	test rdi, rdi
	je .L9e1e7
	mov rax, qword ptr [rdi + 16]
	jmp rax
.L9e1e7:
	xor eax, eax
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size ref_sym2addr, . - ref_sym2addr
.endif

.ifndef FROM_C_ref_addr2sym
	.section .text.ref_addr2sym,"ax",@progbits
	.globl ref_addr2sym
	.type ref_addr2sym,@function
ref_addr2sym:
	test rsi, rsi
	je .L9e207
	mov rdi, qword ptr [rdi + 1128]
	test rdi, rdi
	je .L9e207
	mov rax, qword ptr [rdi + 24]
	jmp rax
.L9e207:
	xor eax, eax
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size ref_addr2sym, . - ref_addr2sym
.endif

.ifndef FROM_C_ref_fini
	.section .text.ref_fini,"ax",@progbits
	.globl ref_fini
	.type ref_fini,@function
ref_fini:
	xor eax, eax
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
	.size ref_fini, . - ref_fini
.endif

.ifndef FROM_C_ref_close
	.section .text.ref_close,"ax",@progbits
	.globl ref_close
	.type ref_close,@function
ref_close:
	mov rdi, qword ptr [rdi + 1128]
	jmp __rtld_lib_close
	int3
	int3
	int3
	int3
	.size ref_close, . - ref_close
.endif

.ifndef FROM_C_ref_destroy
	.section .text.ref_destroy,"ax",@progbits
	.globl ref_destroy
	.type ref_destroy,@function
ref_destroy:
	jmp qword ptr [rip + free_4]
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
	.size ref_destroy, . - ref_destroy
.endif

.ifndef FROM_C___rtld_lib_open
	.section .text.__rtld_lib_open,"ax",@progbits
	.globl __rtld_lib_open
	.type __rtld_lib_open,@function
__rtld_lib_open:
	test rdi, rdi
	je .L9e25b
	mov ecx, dword ptr [rdi + 1096]
	lea eax, [rcx + 1]
	mov dword ptr [rdi + 1096], eax
	xor eax, eax
	test ecx, ecx
	je .L9e261
	ret
.L9e25b:
	mov eax, 4294967295
	ret
.L9e261:
	jmp qword ptr [rdi]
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
	.size __rtld_lib_open, . - __rtld_lib_open
.endif

.ifndef FROM_C___rtld_lib_append_dep
	.section .text.__rtld_lib_append_dep,"ax",@progbits
	.globl __rtld_lib_append_dep
	.type __rtld_lib_append_dep,@function
__rtld_lib_append_dep:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, 4294967295
	test rdi, rdi
	je .L9e2d7
	mov r15, rsi
	test rsi, rsi
	je .L9e2d7
	mov rbx, rdi
	mov edi, 1
	mov esi, 24
	call qword ptr [rip + calloc_4]
	test rax, rax
	je .L9e2d7
	mov qword ptr [rax], r15
	cmp qword ptr [rbx + 1112], 0
	jne .L9e2b9
	mov qword ptr [rbx + 1112], rax
.L9e2b9:
	mov rcx, qword ptr [rbx + 1120]
	test rcx, rcx
	je .L9e2cd
	mov qword ptr [rax + 16], rcx
	mov qword ptr [rcx + 8], rax
.L9e2cd:
	mov qword ptr [rbx + 1120], rax
	xor r14d, r14d
.L9e2d7:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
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
	.size __rtld_lib_append_dep, . - __rtld_lib_append_dep
.endif

.ifndef FROM_C___rtld_lib_remove_dep
	.section .text.__rtld_lib_remove_dep,"ax",@progbits
	.globl __rtld_lib_remove_dep
	.type __rtld_lib_remove_dep,@function
__rtld_lib_remove_dep:
	mov eax, 4294967295
	test rdi, rdi
	je .L9e36d
	test rsi, rsi
	je .L9e36d
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, qword ptr [rdi + 1112]
	.byte 0x0f,0x1f,0x40,0x00
.L9e310:
	test rax, rax
	sete bl
	je .L9e362
	cmp qword ptr [rax], rsi
	je .L9e323
	mov rax, qword ptr [rax + 8]
	jmp .L9e310
.L9e323:
	lea rcx, [rdi + 1112]
	mov rdx, qword ptr [rax + 8]
	mov rsi, qword ptr [rax + 16]
	lea r8, [rsi + 8]
	test rsi, rsi
	cmove r8, rcx
	mov qword ptr [r8], rdx
	mov rcx, qword ptr [rax + 8]
	add rdi, 1120
	lea rdx, [rcx + 16]
	test rcx, rcx
	cmove rdx, rdi
	mov qword ptr [rdx], rsi
	mov rdi, rax
	call qword ptr [rip + free_4]
.L9e362:
	movzx eax, bl
	neg eax
	add rsp, 8
	pop rbx
	pop rbp
.L9e36d:
	ret
	int3
	int3
	.size __rtld_lib_remove_dep, . - __rtld_lib_remove_dep
.endif

.ifndef FROM_C___rtld_lib_init
	.section .text.__rtld_lib_init,"ax",@progbits
	.globl __rtld_lib_init
	.type __rtld_lib_init,@function
__rtld_lib_init:
.L9e370:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdi, rdi
	je .L9e3cb
	mov rbx, rcx
	mov r14, rdx
	mov r15d, esi
	mov qword ptr [rbp - 48], rdi
	mov r12, qword ptr [rdi + 1120]
	test r12, r12
	sete r13b
	je .L9e3d2
.L9e3a0:
	mov rdi, qword ptr [r12]
	mov esi, r15d
	mov rdx, r14
	mov rcx, rbx
	call .L9e370
	test eax, eax
	jne .L9e3c4
	mov r12, qword ptr [r12 + 16]
	test r12, r12
	sete r13b
	jne .L9e3a0
.L9e3c4:
	test r13b, r13b
	jne .L9e3d7
	jmp .L9e3f8
.L9e3cb:
	mov eax, 4294967295
	jmp .L9e3f8
.L9e3d2:
	test r13b, r13b
	je .L9e3f8
.L9e3d7:
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rdi + 8]
	mov esi, r15d
	mov rdx, r14
	mov rcx, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
.L9e3f8:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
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
	.size __rtld_lib_init, . - __rtld_lib_init
.endif

.ifndef FROM_C___rtld_lib_sym2lib
	.section .text.__rtld_lib_sym2lib,"ax",@progbits
	.globl __rtld_lib_sym2lib
	.type __rtld_lib_sym2lib,@function
__rtld_lib_sym2lib:
.L9e410:
	xor eax, eax
	test rdi, rdi
	je .L9e46f
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	test rsi, rsi
	je .L9e46b
	mov r14, rdi
	mov rsi, rbx
	call qword ptr [rdi + 16]
	test rax, rax
	je .L9e439
	mov rax, r14
	jmp .L9e46b
.L9e439:
	mov r14, qword ptr [r14 + 1112]
	test r14, r14
	je .L9e469
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9e450:
	mov rdi, qword ptr [r14]
	mov rsi, rbx
	call .L9e410
	test rax, rax
	jne .L9e46b
	mov r14, qword ptr [r14 + 8]
	test r14, r14
	jne .L9e450
.L9e469:
	xor eax, eax
.L9e46b:
	pop rbx
	pop r14
	pop rbp
.L9e46f:
	ret
	.size __rtld_lib_sym2lib, . - __rtld_lib_sym2lib
.endif

.ifndef FROM_C___rtld_lib_addr2lib
	.section .text.__rtld_lib_addr2lib,"ax",@progbits
	.globl __rtld_lib_addr2lib
	.type __rtld_lib_addr2lib,@function
__rtld_lib_addr2lib:
.L9e470:
	xor eax, eax
	test rdi, rdi
	je .L9e4cf
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	test rsi, rsi
	je .L9e4cb
	mov rax, qword ptr [rdi + 1080]
	cmp rax, rbx
	ja .L9e4a3
	add rax, qword ptr [rdi + 1088]
	cmp rax, rbx
	jbe .L9e4a3
	mov rax, rdi
	jmp .L9e4cb
.L9e4a3:
	mov r14, qword ptr [rdi + 1112]
	test r14, r14
	je .L9e4c9
	nop
.L9e4b0:
	mov rdi, qword ptr [r14]
	mov rsi, rbx
	call .L9e470
	test rax, rax
	jne .L9e4cb
	mov r14, qword ptr [r14 + 8]
	test r14, r14
	jne .L9e4b0
.L9e4c9:
	xor eax, eax
.L9e4cb:
	pop rbx
	pop r14
	pop rbp
.L9e4cf:
	ret
	.size __rtld_lib_addr2lib, . - __rtld_lib_addr2lib
.endif

.ifndef FROM_C___rtld_lib_sym2addr
	.section .text.__rtld_lib_sym2addr,"ax",@progbits
	.globl __rtld_lib_sym2addr
	.type __rtld_lib_sym2addr,@function
__rtld_lib_sym2addr:
	test rdi, rdi
	je .L9e4e0
	test rsi, rsi
	je .L9e4e0
	mov rax, qword ptr [rdi + 16]
	jmp rax
.L9e4e0:
	xor eax, eax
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
	.size __rtld_lib_sym2addr, . - __rtld_lib_sym2addr
.endif

.ifndef FROM_C___rtld_lib_addr2sym
	.section .text.__rtld_lib_addr2sym,"ax",@progbits
	.globl __rtld_lib_addr2sym
	.type __rtld_lib_addr2sym,@function
__rtld_lib_addr2sym:
	test rdi, rdi
	je .L9e500
	test rsi, rsi
	je .L9e500
	mov rax, qword ptr [rdi + 24]
	jmp rax
.L9e500:
	xor eax, eax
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
	.size __rtld_lib_addr2sym, . - __rtld_lib_addr2sym
.endif

.ifndef FROM_C___rtld_lib_fini
	.section .text.__rtld_lib_fini,"ax",@progbits
	.globl __rtld_lib_fini
	.type __rtld_lib_fini,@function
__rtld_lib_fini:
.L9e510:
	test rdi, rdi
	je .L9e52c
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call qword ptr [rdi + 32]
	test eax, eax
	je .L9e532
.L9e525:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L9e52c:
	mov eax, 4294967295
	ret
.L9e532:
	mov rbx, qword ptr [rbx + 1112]
	xor eax, eax
	test rbx, rbx
	je .L9e525
.L9e540:
	mov rdi, qword ptr [rbx]
	call .L9e510
	test eax, eax
	jne .L9e525
	mov rbx, qword ptr [rbx + 8]
	test rbx, rbx
	jne .L9e540
	xor eax, eax
	jmp .L9e525
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __rtld_lib_fini, . - __rtld_lib_fini
.endif

.ifndef FROM_C___rtld_lib_close
	.section .text.__rtld_lib_close,"ax",@progbits
	.globl __rtld_lib_close
	.type __rtld_lib_close,@function
__rtld_lib_close:
.L9e560:
	test rdi, rdi
	je .L9e5f4
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov ecx, dword ptr [rdi + 1096]
	lea eax, [rcx - 1]
	mov dword ptr [rdi + 1096], eax
	xor eax, eax
	cmp ecx, 1
	jg .L9e63c
	mov r15, qword ptr [rbx + 1120]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9e5a0:
	mov r14, r15
	test r15, r15
	je .L9e5b8
	mov rdi, qword ptr [r14]
	mov r15, qword ptr [r14 + 16]
	call .L9e560
	test eax, eax
	je .L9e5a0
.L9e5b8:
	test r14, r14
	jne .L9e63c
	mov rdi, rbx
	call qword ptr [rbx + 40]
	test eax, eax
	jne .L9e63c
	mov rcx, qword ptr [rbx + 1104]
	mov eax, 0
	test rcx, rcx
	je .L9e63c
	mov rdi, qword ptr [rcx + 1112]
	nop
.L9e5e0:
	test rdi, rdi
	sete r14b
	je .L9e636
	cmp qword ptr [rdi], rbx
	je .L9e5fa
	mov rdi, qword ptr [rdi + 8]
	jmp .L9e5e0
.L9e5f4:
	mov eax, 4294967295
	ret
.L9e5fa:
	lea rax, [rcx + 1112]
	mov rdx, qword ptr [rdi + 8]
	mov rsi, qword ptr [rdi + 16]
	lea r8, [rsi + 8]
	test rsi, rsi
	cmove r8, rax
	mov qword ptr [r8], rdx
	mov rax, qword ptr [rdi + 8]
	add rcx, 1120
	lea rdx, [rax + 16]
	test rax, rax
	cmove rdx, rcx
	mov qword ptr [rdx], rsi
	call qword ptr [rip + free_4]
.L9e636:
	movzx eax, r14b
	neg eax
.L9e63c:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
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
	.size __rtld_lib_close, . - __rtld_lib_close
.endif

.ifndef FROM_C___rtld_lib_destroy
	.section .text.__rtld_lib_destroy,"ax",@progbits
	.globl __rtld_lib_destroy
	.type __rtld_lib_destroy,@function
__rtld_lib_destroy:
	test rdi, rdi
	je .L9e658
	jmp qword ptr [rdi + 48]
.L9e658:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __rtld_lib_destroy, . - __rtld_lib_destroy
.endif

.ifndef FROM_C___rtld_init
	.section .text.__rtld_init,"ax",@progbits
	.globl __rtld_init
	.type __rtld_init,@function
__rtld_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdx, [rip + aStrcpy_0]
	mov ebx, 4294967295
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x6e,0xd4,0xff,0xff
	mov qword ptr [rip + strcpy_3], rax
	test rax, rax
	je .L9e7e2
	lea rdx, [rip + aStrcat]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x47,0xd4,0xff,0xff
	mov qword ptr [rip + strcat], rax
	test rax, rax
	je .L9e7e2
	lea rdx, [rip + aStrcmp_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x20,0xd4,0xff,0xff
	mov qword ptr [rip + strcmp_3], rax
	test rax, rax
	je .L9e7e2
	lea rdx, [rip + aStrncmp_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xf9,0xd3,0xff,0xff
	mov qword ptr [rip + strncmp_1], rax
	test rax, rax
	je .L9e7e2
	lea rdx, [rip + aStrlen_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xd2,0xd3,0xff,0xff
	mov qword ptr [rip + strlen_0], rax
	test rax, rax
	je .L9e7e2
	lea rdx, [rip + aSprintf]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xab,0xd3,0xff,0xff
	mov qword ptr [rip + sprintf], rax
	test rax, rax
	je .L9e7e2
	lea rdx, [rip + aCalloc_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x84,0xd3,0xff,0xff
	mov qword ptr [rip + calloc_4], rax
	test rax, rax
	je .L9e7e2
	lea rdx, [rip + aFree_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x61,0xd3,0xff,0xff
	mov qword ptr [rip + free_4], rax
	test rax, rax
	je .L9e7e2
	lea rdx, [rip + aGetenv_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x3e,0xd3,0xff,0xff
	mov qword ptr [rip + getenv_0], rax
	test rax, rax
	je .L9e7e2
	.byte 0x67,0xe8,0xdc,0x15,0x00,0x00
	mov ebx, eax
	test eax, eax
	jne .L9e7e2
	.byte 0x67,0xe8,0x70,0x0d,0x00,0x00
	mov ebx, eax
	test eax, eax
	jne .L9e7e2
	.byte 0x67,0xe8,0xd4,0x1f,0x00,0x00
	mov ebx, eax
	test eax, eax
	je .L9e7eb
.L9e7e2:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L9e7eb:
	add rsp, 8
	pop rbx
	pop rbp
	jmp __rtld_dlfcn_init
	nop
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __rtld_init, . - __rtld_init
.endif

.ifndef FROM_C___rtld_so_new
	.section .text.__rtld_so_new,"ax",@progbits
	.globl __rtld_so_new
	.type __rtld_so_new,@function
__rtld_so_new:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	mov edi, 1
	mov esi, 1232
	call qword ptr [rip + calloc_0]
	mov r15, rax
	mov qword ptr [rax + 1104], r14
	lea rax, [rip + so_open]
	mov qword ptr [r15], rax
	lea rax, [rip + so_init]
	mov qword ptr [r15 + 8], rax
	lea rax, [rip + so_sym2addr]
	mov qword ptr [r15 + 16], rax
	lea rax, [rip + so_addr2sym]
	mov qword ptr [r15 + 24], rax
	lea rax, [rip + so_fini]
	mov qword ptr [r15 + 32], rax
	lea rax, [rip + so_close]
	mov qword ptr [r15 + 40], rax
	lea rax, [rip + so_destroy]
	mov qword ptr [r15 + 48], rax
	mov dword ptr [r15 + 1096], 0
	lea rdi, [r15 + 56]
	mov rsi, rbx
	call qword ptr [rip + strcpy_0]
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size __rtld_so_new, . - __rtld_so_new
.endif

.ifndef FROM_C_so_open
	.section .text.so_open,"ax",@progbits
	.globl so_open
	.type so_open,@function
so_open:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1112
	mov r14, rdi
	lea rbx, [rdi + 56]
	lea rsi, [rbp - 1136]
	mov rdi, rbx
	.byte 0x67,0xe8,0x15,0xf3,0xff,0xff
	test eax, eax
	jne .L9f1f4
	mov qword ptr [rbp - 48], rbx
	lea rsi, [rbp - 1136]
	mov edi, 5
	xor edx, edx
	xor eax, eax
	.byte 0x67,0xe8,0x33,0xa6,0xff,0xff
	mov r15, rax
	test r15d, r15d
	js .L9e9b4
	mov edi, 478
	mov esi, r15d
	xor edx, edx
	mov ecx, 2
	xor eax, eax
	.byte 0x67,0xe8,0x10,0xa6,0xff,0xff
	test rax, rax
	js .L9e992
	mov rbx, rax
	mov edi, 478
	mov esi, r15d
	xor edx, edx
	xor ecx, ecx
	xor eax, eax
	.byte 0x67,0xe8,0xf4,0xa5,0xff,0xff
	test rax, rax
	js .L9e992
	mov rdi, rbx
	call qword ptr [rip + malloc_1]
	test rax, rax
	je .L9eff8
	mov r12, rax
	mov edi, 3
	mov esi, r15d
	mov rdx, rax
	mov rcx, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xc4,0xa5,0xff,0xff
	cmp rax, rbx
	jne .L9f004
	mov edi, 6
	mov esi, r15d
	xor eax, eax
	.byte 0x67,0xe8,0xab,0xa5,0xff,0xff
	test rax, rax
	jns .L9e9c4
	lea rdi, [rip + aClose_0]
	.byte 0x67,0xe8,0xf9,0xa8,0xff,0xff
	mov rdi, r12
	call qword ptr [rip + free_0]
	jmp .L9e9c1
.L9e992:
	lea rdi, [rip + aLseek_0]
.L9e999:
	.byte 0x67,0xe8,0xe1,0xa8,0xff,0xff
.L9e99f:
	xor r12d, r12d
	mov edi, 6
	mov esi, r15d
	xor eax, eax
	.byte 0x67,0xe8,0x6e,0xa5,0xff,0xff
	jmp .L9e9c4
.L9e9b4:
	lea rdi, [rip + aOpen_0]
	.byte 0x67,0xe8,0xbf,0xa8,0xff,0xff
.L9e9c1:
	xor r12d, r12d
.L9e9c4:
	mov rsi, qword ptr [rbp - 48]
	mov qword ptr [r14 + 1128], r12
	mov eax, 4294967295
	test r12, r12
	je .L9f1f4
	mov qword ptr [r14 + 1136], r12
	mov rax, qword ptr [r12 + 32]
	lea rcx, [r12 + rax]
	mov qword ptr [r14 + 1144], rcx
	mov rcx, qword ptr [r12 + 40]
	add rcx, r12
	mov qword ptr [r14 + 1152], rcx
	movzx ecx, word ptr [r12 + 56]
	test rcx, rcx
	je .L9ea6c
	imul rcx, rcx, 56
	lea r9, [rax + r12 + 40]
	mov rax, -1
	xor edi, edi
	xor edx, edx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9ea30:
	mov r8, rdx
	mov rdx, qword ptr [r9 + rdi - 24]
	cmp rdx, rax
	cmovb rax, rdx
	add rdx, qword ptr [r9 + rdi]
	cmp r8, rdx
	cmova rdx, r8
	add rdi, 56
	cmp rcx, rdi
	jne .L9ea30
	and rax, -16384
	add rdx, 16383
	and rdx, -16384
	sub rdx, rax
	jmp .L9ea71
.L9ea6c:
	mov edx, 16384
.L9ea71:
	mov qword ptr [r14 + 1088], rdx
	cmp word ptr [r12 + 16], 3
	jne .L9efe4
	mov qword ptr [rsp], 0
	mov edi, 477
	xor esi, esi
	mov ecx, 3
	mov r8d, 4098
	mov r9d, 4294967295
	xor eax, eax
	.byte 0x67,0xe8,0x73,0xa4,0xff,0xff
	mov qword ptr [r14 + 1080], rax
	cmp rax, -1
	je .L9f1ef
	mov rax, qword ptr [r14 + 1136]
	cmp word ptr [rax + 56], 0
	mov qword ptr [rbp - 64], r14
	mov edi, 0
	je .L9ed8c
	lea r15, [rip + jpt_9EB84]
	xor ebx, ebx
	xor edi, edi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9eaf0:
	mov r8, qword ptr [r14 + 1144]
	imul rcx, rbx, 56
	mov eax, dword ptr [r8 + rcx]
	cmp eax, 2
	je .L9eb50
	cmp eax, 1
	jne .L9ed71
	xor edi, edi
	cmp qword ptr [r8 + rcx + 40], 0
	je .L9ed71
	mov rdx, qword ptr [r8 + rcx + 32]
	test rdx, rdx
	je .L9ed71
	mov rdi, qword ptr [r14 + 1080]
	mov rsi, qword ptr [r14 + 1128]
	add rdi, qword ptr [r8 + rcx + 16]
	add rsi, qword ptr [r8 + rcx + 8]
	call qword ptr [rip + memcpy_1]
	xor edi, edi
	jmp .L9ed71
	.byte 0x66,0x90
.L9eb50:
	mov rax, qword ptr [r14 + 1128]
	mov rcx, qword ptr [r8 + rcx + 8]
	lea rsi, [rax + rcx + 8]
	xor edx, edx
	jmp .L9eb73
	mov rdi, qword ptr [rsi]
	mov qword ptr [r14 + 1224], rdi
.L9eb6f:
	add rsi, 16
.L9eb73:
	mov rdi, qword ptr [rsi - 8]
	cmp rdi, 28
	ja .L9eb96
	movsxd rdi, dword ptr [r15 + 4*rdi]
	add rdi, r15
	jmp rdi
	mov rdi, qword ptr [rsi]
	mov qword ptr [r14 + 1192], rdi
	add rsi, 16
	jmp .L9eb73
.L9eb96:
	cmp rdi, 1879047925
	jne .L9eb6f
	mov rdx, qword ptr [r8 + 8]
	add rdx, rax
	add rdx, qword ptr [rsi]
	add rsi, 16
	jmp .L9eb73
	mov rdi, qword ptr [r14 + 1080]
	add rdi, qword ptr [rsi]
	mov qword ptr [r14 + 1200], rdi
	add rsi, 16
	jmp .L9eb73
	mov rdi, qword ptr [rsi]
	mov qword ptr [r14 + 1208], rdi
	add rsi, 16
	jmp .L9eb73
	mov rdi, qword ptr [r8 + 8]
	add rdi, rax
	add rdi, qword ptr [rsi]
	mov qword ptr [r14 + 1184], rdi
	add rsi, 16
	jmp .L9eb73
	mov rdi, qword ptr [r14 + 1080]
	add rdi, qword ptr [rsi]
	mov qword ptr [r14 + 1216], rdi
	add rsi, 16
	jmp .L9eb73
	mov rdi, qword ptr [r8 + 8]
	add rdi, rax
	add rdi, qword ptr [rsi]
	mov qword ptr [r14 + 1168], rdi
	add rsi, 16
	jmp .L9eb73
	mov rdi, qword ptr [r8 + 8]
	add rdi, rax
	add rdi, qword ptr [rsi]
	mov qword ptr [r14 + 1160], rdi
	add rsi, 16
	jmp .L9eb73
	.byte 0x0f,0x1f,0x44,0x00,0x00
	mov qword ptr [rbp - 72], rbx
	test rdx, rdx
	je .L9ecc6
	mov esi, dword ptr [rdx]
	test rsi, rsi
	je .L9ecba
	mov edi, dword ptr [rdx + 4]
	mov r8d, dword ptr [rdx + 8]
	lea rdx, [rdx + 8*r8]
	lea r8, [rdx + 4*rsi + 16]
	neg edi
	xor r10d, r10d
	xor r9d, r9d
	jmp .L9ec78
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L9ec70:
	inc r10
	cmp r10, rsi
	je .L9ecad
.L9ec78:
	mov r11d, dword ptr [rdx + 4*r10 + 16]
	test r11d, r11d
	je .L9ec70
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9ec90:
	lea ebx, [rdi + r11]
	inc r11d
	test byte ptr [r8 + 4*rbx], 1
	je .L9ec90
	dec r11d
	cmp r11d, r9d
	cmovbe r11d, r9d
	mov r9d, r11d
	jmp .L9ec70
.L9ecad:
	inc r9d
	shl r9, 3
	lea rdx, [r9 + 2*r9]
	jmp .L9ecbf
.L9ecba:
	mov edx, 24
.L9ecbf:
	mov qword ptr [r14 + 1176], rdx
.L9ecc6:
	mov rdx, qword ptr [rax + rcx]
	test rdx, rdx
	setne r14b
	je .L9ed60
	lea rbx, [rax + rcx + 16]
	mov r14b, 1
	jmp .L9ed19
.L9ece1:
	lea rdi, [rip + aSUnableToLoadS]
	mov rsi, qword ptr [rbp - 48]
	mov rdx, r13
	xor eax, eax
	.byte 0x67,0xe8,0xe9,0xa2,0xff,0xff
	mov rdi, r12
	.byte 0x67,0xe8,0x50,0xf9,0xff,0xff
	mov eax, 4294967295
.L9ed05:
	test eax, eax
	jne .L9ed60
.L9ed09:
	mov rdx, qword ptr [rbx]
	add rbx, 16
	test rdx, rdx
	setne r14b
	je .L9ed60
.L9ed19:
	cmp rdx, 1
	jne .L9ed09
	mov rdi, qword ptr [rbp - 64]
	mov r13, qword ptr [rdi + 1160]
	add r13, qword ptr [rbx - 8]
	mov rsi, r13
	.byte 0x67,0xe8,0x69,0xf2,0xff,0xff
	mov r12, rax
	mov eax, 4294967295
	test r12, r12
	je .L9ed05
	mov rdi, r12
	.byte 0x67,0xe8,0xf3,0xf4,0xff,0xff
	test eax, eax
	jne .L9ece1
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r12
	.byte 0x67,0xe8,0x12,0xf5,0xff,0xff
	jmp .L9ed05
.L9ed60:
	movzx edi, r14b
	and edi, 1
	neg edi
	mov r14, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 72]
.L9ed71:
	inc rbx
	mov rax, qword ptr [r14 + 1136]
	movzx eax, word ptr [rax + 56]
	cmp rbx, rax
	jae .L9ed8c
	test edi, edi
	je .L9eaf0
.L9ed8c:
	mov rax, qword ptr [r14 + 1136]
	cmp word ptr [rax + 60], 0
	sete al
	test edi, edi
	setne cl
	or cl, al
	jne .L9f045
	xor ecx, ecx
	lea rbx, [rip + jpt_9EE51]
	xor edx, edx
	jmp .L9ede8
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9edc0:
	mov rdx, qword ptr [rbp - 80]
	inc rdx
	mov rax, qword ptr [r14 + 1136]
	movzx eax, word ptr [rax + 60]
	cmp rdx, rax
	setae al
	test edi, edi
	setne cl
	or cl, al
	cmp cl, 1
	je .L9f045
.L9ede8:
	mov rax, qword ptr [r14 + 1152]
	mov rsi, rdx
	shl rsi, 6
	cmp dword ptr [rax + rsi + 4], 4
	mov qword ptr [rbp - 80], rdx
	jne .L9edc0
	cmp qword ptr [rax + rsi + 32], 24
	jb .L9edc0
	test edi, edi
	jne .L9edc0
	mov qword ptr [rbp - 96], rcx
	mov r15, qword ptr [r14 + 1128]
	add r15, qword ptr [rax + rsi + 24]
	xor r13d, r13d
	mov qword ptr [rbp - 72], rsi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9ee30:
	lea r12, [r13 + 2*r13]
	mov rax, qword ptr [r15 + 8*r12 + 8]
	lea ecx, [rax - 1]
	cmp ecx, 7
	ja .L9f01f
	lea rsi, [r15 + 8*r12]
	movsxd rcx, dword ptr [rbx + 4*rcx]
	add rcx, rbx
	jmp rcx
	mov rdi, r14
	call r_glob_dat
	mov edi, eax
	jmp .L9efab
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	mov rcx, qword ptr [r14 + 1168]
	shr rax, 32
	mov rdx, r14
	lea r14, [rax + 2*rax]
	mov r8, qword ptr [rdx + 1080]
	mov rbx, qword ptr [rdx + 1160]
	mov qword ptr [rbp - 104], rcx
	mov eax, dword ptr [rcx + 8*r14]
	mov rcx, qword ptr [rsi]
	mov qword ptr [rbp - 56], 0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9eeb0:
	mov rdi, rdx
	mov rdx, qword ptr [rdx + 1104]
	test rdx, rdx
	jne .L9eeb0
	add rbx, rax
	add r8, rcx
	mov qword ptr [rbp - 88], r8
	mov rsi, rbx
	.byte 0x67,0xe8,0x3e,0xf5,0xff,0xff
	test rax, rax
	je .L9eeec
	mov rdi, rax
	mov rsi, rbx
	.byte 0x67,0xe8,0xed,0xf5,0xff,0xff
	mov qword ptr [rbp - 56], rax
	test rax, rax
	jne .L9ef13
.L9eeec:
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rbx
	.byte 0x67,0xe8,0x17,0xf5,0xff,0xff
	test rax, rax
	je .L9ef69
	mov rdi, rax
	mov rsi, rbx
	.byte 0x67,0xe8,0xc6,0xf5,0xff,0xff
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L9ef69
.L9ef13:
	add rax, qword ptr [r15 + 8*r12 + 16]
	mov qword ptr [rbp - 56], rax
	mov edx, 8
	mov rdi, qword ptr [rbp - 88]
	lea rsi, [rbp - 56]
	call qword ptr [rip + memcpy_1]
	xor edi, edi
	jmp .L9efa0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	mov rax, qword ptr [r14 + 1080]
	mov rdi, qword ptr [rsi]
	add rdi, rax
	add rax, qword ptr [r15 + 8*r12 + 16]
	mov qword ptr [rbp - 56], rax
	mov edx, 8
	lea rsi, [rbp - 56]
	call qword ptr [rip + memcpy_1]
	xor edi, edi
	jmp .L9efab
.L9ef69:
	mov rax, qword ptr [rbp - 104]
	movzx eax, byte ptr [rax + 8*r14 + 4]
	and al, -16
	xor edi, edi
	cmp al, 32
	je .L9efa0
	lea rdi, [rip + aSUnableToResol]
	mov rsi, qword ptr [rbp - 48]
	mov rdx, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x4f,0xa0,0xff,0xff
	mov edi, 4294967295
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9efa0:
	mov r14, qword ptr [rbp - 64]
	lea rbx, [rip + jpt_9EE51]
.L9efab:
	mov rax, qword ptr [r14 + 1152]
	movabs rdx, -6148914691236517205
	mov rcx, qword ptr [rbp - 72]
	mulx rax, rax, qword ptr [rax + rcx + 32]
	test edi, edi
	jne .L9edc0
	inc r13
	shr rax, 4
	cmp rax, r13
	ja .L9ee30
	jmp .L9edc0
.L9efe4:
	lea rdi, [rip + aSNotASharedObj]
	xor eax, eax
	.byte 0x67,0xe8,0xed,0x9f,0xff,0xff
	jmp .L9f1ef
.L9eff8:
	lea rdi, [rip + aMalloc_0]
	jmp .L9e999
.L9f004:
	lea rdi, [rip + aRead_0]
	.byte 0x67,0xe8,0x6f,0xa2,0xff,0xff
	mov rdi, r12
	call qword ptr [rip + free_0]
	jmp .L9e99f
.L9f01f:
	mov rax, qword ptr [rbp - 80]
	lea rax, [rax + 2*rax]
	mov rsi, qword ptr [r15 + 8*rax + 8]
	mov rbx, rdi
	lea rdi, [rip + aUnsupportedRel]
	xor eax, eax
	.byte 0x67,0xe8,0xa2,0x9f,0xff,0xff
	mov rdi, rbx
	mov rcx, qword ptr [rbp - 96]
.L9f045:
	test cl, 1
	je .L9f1ef
	mov qword ptr [rbp - 64], rdi
	cmp qword ptr [r14 + 1192], 24
	jae .L9f187
.L9f060:
	mov rcx, qword ptr [r14 + 1136]
	mov r12, qword ptr [rbp - 64]
	test r12d, r12d
	sete al
	cmp word ptr [rcx + 56], 0
	je .L9f169
	test r12d, r12d
	jne .L9f169
	mov ebx, 1
	lea r13, [rip + aMprotect]
	xor r15d, r15d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9f0a0:
	mov rax, qword ptr [r14 + 1144]
	cmp dword ptr [rax + r15], 1
	.byte 0x0f,0x85,0x7e,0x00,0x00,0x00
	mov rdx, qword ptr [rax + r15 + 40]
	test rdx, rdx
	je .L9f130
	mov rsi, qword ptr [r14 + 1080]
	add rsi, qword ptr [rax + r15 + 16]
	add rdx, 16383
	and rdx, -16384
	movzx eax, byte ptr [rax + r15 + 4]
	rol al, 4
	mov ecx, eax
	and cl, 51
	shl cl, 2
	shr al, 2
	and al, 51
	or al, cl
	mov ecx, eax
	and cl, 85
	add cl, cl
	shr al
	and al, 85
	or al, cl
	mov edi, eax
	sar dil, 5
	shr al, 5
	movzx ecx, al
	test dil, dil
	js .L9f158
	mov edi, 74
	xor eax, eax
	.byte 0x67,0xe8,0x07,0x9e,0xff,0xff
	test eax, eax
	je .L9f130
.L9f11d:
	mov rdi, r13
	.byte 0x67,0xe8,0x5a,0xa1,0xff,0xff
	mov r12d, 1
	.byte 0x0f,0x1f,0x40,0x00
.L9f130:
	mov rax, qword ptr [r14 + 1136]
	movzx ecx, word ptr [rax + 56]
	test r12d, r12d
	sete al
	cmp rbx, rcx
	jae .L9f169
	add r15, 56
	inc rbx
	test r12d, r12d
	je .L9f0a0
	jmp .L9f169
.L9f158:
	mov edi, 4294967295
	.byte 0x67,0xe8,0x3d,0xe6,0xff,0xff
	test eax, eax
	jne .L9f11d
	jmp .L9f130
.L9f169:
	test al, al
	mov rdi, qword ptr [rbp - 48]
	mov eax, 4294967295
	je .L9f1f4
	lea rsi, [rbp - 1136]
	call qword ptr [rip + strcpy_0]
	xor eax, eax
	jmp .L9f1f4
.L9f187:
	movabs rbx, -6148914691236517205
	lea r13, [rip + klog_printf]
	xor r15d, r15d
	xor r12d, r12d
	jmp .L9f1cf
.L9f1a0:
	lea rdi, [rip + aUnsupportedPlt]
	mov rsi, rax
	xor eax, eax
	call r13
.L9f1af:
	inc r12
	mov rdx, rbx
	mulx rax, rax, qword ptr [r14 + 1192]
	shr rax, 4
	add r15, 24
	cmp rax, r12
	jbe .L9f060
.L9f1cf:
	mov rsi, qword ptr [r14 + 1184]
	mov rax, qword ptr [rsi + r15 + 8]
	cmp eax, 7
	jne .L9f1a0
	add rsi, r15
	mov rdi, r14
	call r_glob_dat
	test eax, eax
	je .L9f1af
.L9f1ef:
	mov eax, 4294967295
.L9f1f4:
	add rsp, 1112
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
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
	.size so_open, . - so_open
.endif

.ifndef FROM_C_so_init
	.section .text.so_init,"ax",@progbits
	.globl so_init
	.type so_init,@function
so_init:
	cmp qword ptr [rdi + 1208], 8
	jb .L9f277
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rcx
	mov r14, rdx
	mov r15d, esi
	mov r12, rdi
	xor r13d, r13d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9f240:
	mov rax, qword ptr [r12 + 1200]
	mov edi, r15d
	mov rsi, r14
	mov rdx, rbx
	call qword ptr [rax + 8*r13]
	inc r13
	mov rax, qword ptr [r12 + 1208]
	shr rax, 3
	cmp r13, rax
	jb .L9f240
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L9f277:
	xor eax, eax
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size so_init, . - so_init
.endif

.ifndef FROM_C_so_sym2addr
	.section .text.so_sym2addr,"ax",@progbits
	.globl so_sym2addr
	.type so_sym2addr,@function
so_sym2addr:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp qword ptr [rdi + 1168], 0
	je .L9f2b9
	mov r14, rdi
	cmp qword ptr [rdi + 1160], 0
	je .L9f2b9
	cmp qword ptr [r14 + 1080], 0
	je .L9f2b9
	cmp qword ptr [r14 + 1176], 24
	jae .L9f2cd
.L9f2b9:
	xor ebx, ebx
.L9f2bb:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9f2cd:
	mov r15, rsi
	xor ebx, ebx
	xor r13d, r13d
	xor r12d, r12d
	jmp .L9f303
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L9f2e0:
	inc r12
	movabs rdx, -6148914691236517205
	mulx rax, rax, qword ptr [r14 + 1176]
	shr rax, 4
	add r13, 24
	cmp r12, rax
	jae .L9f2bb
.L9f303:
	mov rax, qword ptr [r14 + 1168]
	cmp qword ptr [rax + r13 + 16], 0
	je .L9f2e0
	mov esi, dword ptr [rax + r13]
	add rsi, qword ptr [r14 + 1160]
	mov rdi, r15
	call qword ptr [rip + strcmp_0]
	test eax, eax
	jne .L9f2e0
	mov rbx, qword ptr [r14 + 1080]
	mov rax, qword ptr [r14 + 1168]
	add rbx, qword ptr [rax + r13 + 8]
	jmp .L9f2bb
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
	.size so_sym2addr, . - so_sym2addr
.endif

.ifndef FROM_C_so_addr2sym
	.section .text.so_addr2sym,"ax",@progbits
	.globl so_addr2sym
	.type so_addr2sym,@function
so_addr2sym:
	mov rcx, qword ptr [rdi + 1168]
	test rcx, rcx
	je .L9f3a6
	mov r8, qword ptr [rdi + 1160]
	test r8, r8
	je .L9f3a6
	mov r9, qword ptr [rdi + 1080]
	xor eax, eax
	test r9, r9
	je .L9f3a8
	cmp r9, rsi
	ja .L9f3a8
	mov rax, qword ptr [rdi + 1088]
	add rax, r9
	cmp rax, rsi
	jb .L9f3a6
	mov rdx, qword ptr [rdi + 1176]
	movabs rax, -6148914691236517205
	mulx rdi, rdi, rax
	cmp rdx, 24
	jae .L9f3a9
.L9f3a6:
	xor eax, eax
.L9f3a8:
	ret
.L9f3a9:
	shr rdi, 4
	add rcx, 16
	xor eax, eax
	jmp .L9f3c9
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9f3c0:
	add rcx, 24
	dec rdi
	je .L9f3a8
.L9f3c9:
	mov rdx, qword ptr [rcx]
	test rdx, rdx
	je .L9f3c0
	mov r10, qword ptr [rcx - 8]
	add r10, r9
	cmp r10, rsi
	ja .L9f3c0
	add r10, rdx
	cmp r10, rsi
	jb .L9f3c0
	mov eax, dword ptr [rcx - 16]
	add r8, rax
	mov rax, r8
	ret
	int3
	.size so_addr2sym, . - so_addr2sym
.endif

.ifndef FROM_C_so_fini
	.section .text.so_fini,"ax",@progbits
	.globl so_fini
	.type so_fini,@function
so_fini:
	cmp qword ptr [rdi + 1224], 8
	jb .L9f432
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	xor r14d, r14d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9f410:
	mov rax, qword ptr [rbx + 1216]
	call qword ptr [rax + 8*r14]
	inc r14
	mov rax, qword ptr [rbx + 1224]
	shr rax, 3
	cmp r14, rax
	jb .L9f410
	pop rbx
	pop r14
	pop rbp
.L9f432:
	xor eax, eax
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
	.size so_fini, . - so_fini
.endif

.ifndef FROM_C_so_close
	.section .text.so_close,"ax",@progbits
	.globl so_close
	.type so_close,@function
so_close:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 1128]
	test rdi, rdi
	je .L9f45b
	call qword ptr [rip + free_0]
.L9f45b:
	mov rsi, qword ptr [rbx + 1080]
	test rsi, rsi
	je .L9f47b
	mov rdx, qword ptr [rbx + 1088]
	mov edi, 73
	xor eax, eax
	.byte 0x67,0xe8,0xa5,0x9a,0xff,0xff
.L9f47b:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 1128], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + 1160], xmm0
	mov qword ptr [rbx + 1176], 0
	vmovups xmmword ptr [rbx + 1080], xmm0
	xor eax, eax
	add rsp, 8
	pop rbx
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
	int3
	.size so_close, . - so_close
.endif

.ifndef FROM_C_so_destroy
	.section .text.so_destroy,"ax",@progbits
	.globl so_destroy
	.type so_destroy,@function
so_destroy:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 1128]
	test rdi, rdi
	je .L9f4db
	call qword ptr [rip + free_0]
.L9f4db:
	mov rsi, qword ptr [rbx + 1080]
	test rsi, rsi
	je .L9f4fb
	mov rdx, qword ptr [rbx + 1088]
	mov edi, 73
	xor eax, eax
	.byte 0x67,0xe8,0x25,0x9a,0xff,0xff
.L9f4fb:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 1128], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + 1160], xmm0
	mov qword ptr [rbx + 1176], 0
	vmovups xmmword ptr [rbx + 1080], xmm0
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	vzeroupper
	jmp qword ptr [rip + free_0]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size so_destroy, . - so_destroy
.endif

.ifndef FROM_C___rtld_so_init
	.section .text.__rtld_so_init,"ax",@progbits
	.globl __rtld_so_init
	.type __rtld_so_init,@function
__rtld_so_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdx, [rip + aStrcmp_0]
	mov ebx, 4294967295
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x8e,0xc5,0xff,0xff
	mov qword ptr [rip + strcmp_0], rax
	test rax, rax
	je .L9f626
	lea rdx, [rip + aStrcpy_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x67,0xc5,0xff,0xff
	mov qword ptr [rip + strcpy_0], rax
	test rax, rax
	je .L9f626
	lea rdx, [rip + aMalloc_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x40,0xc5,0xff,0xff
	mov qword ptr [rip + malloc_1], rax
	test rax, rax
	je .L9f626
	lea rdx, [rip + aCalloc_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x1d,0xc5,0xff,0xff
	mov qword ptr [rip + calloc_0], rax
	test rax, rax
	je .L9f626
	lea rdx, [rip + aMemcpy_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xfa,0xc4,0xff,0xff
	mov qword ptr [rip + memcpy_1], rax
	test rax, rax
	je .L9f626
	lea rdx, [rip + aFree_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xd7,0xc4,0xff,0xff
	mov qword ptr [rip + free_0], rax
	cmp rax, 1
	sbb ebx, ebx
.L9f626:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	.size __rtld_so_init, . - __rtld_so_init
.endif

.ifndef FROM_C_r_glob_dat
	.section .text.r_glob_dat,"ax",@progbits
	.globl r_glob_dat
	.type r_glob_dat,@function
r_glob_dat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	mov r12, qword ptr [rdi + 1168]
	mov rax, qword ptr [rsi]
	mov rcx, qword ptr [rsi + 8]
	shr rcx, 32
	lea r13, [rcx + 2*rcx]
	mov r15, qword ptr [rdi + 1080]
	mov r14, qword ptr [rdi + 1160]
	mov ecx, dword ptr [r12 + 8*r13]
	mov qword ptr [rbp - 48], 0
	mov rdx, rdi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9f680:
	mov rdi, rdx
	mov rdx, qword ptr [rdx + 1104]
	test rdx, rdx
	jne .L9f680
	add r14, rcx
	add r15, rax
	mov rsi, r14
	.byte 0x67,0xe8,0x72,0xed,0xff,0xff
	test rax, rax
	je .L9f6b8
	mov rdi, rax
	mov rsi, r14
	.byte 0x67,0xe8,0x21,0xee,0xff,0xff
	mov qword ptr [rbp - 48], rax
	test rax, rax
	jne .L9f6de
.L9f6b8:
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0x4c,0xed,0xff,0xff
	test rax, rax
	je .L9f6f4
	mov rdi, rax
	mov rsi, r14
	.byte 0x67,0xe8,0xfb,0xed,0xff,0xff
	mov qword ptr [rbp - 48], rax
	test rax, rax
	je .L9f6f4
.L9f6de:
	lea rsi, [rbp - 48]
	mov edx, 8
	mov rdi, r15
	call qword ptr [rip + memcpy_1]
	xor eax, eax
	jmp .L9f722
.L9f6f4:
	movzx ecx, byte ptr [r12 + 8*r13 + 4]
	and cl, -16
	xor eax, eax
	cmp cl, 32
	je .L9f722
	add rbx, 56
	lea rdi, [rip + aSUnableToResol]
	mov rsi, rbx
	mov rdx, r14
	xor eax, eax
	.byte 0x67,0xe8,0xc3,0x98,0xff,0xff
	mov eax, 4294967295
.L9f722:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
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
	int3
	int3
	.size r_glob_dat, . - r_glob_dat
.endif

.ifndef FROM_C___rtld_sprx_new
	.section .text.__rtld_sprx_new,"ax",@progbits
	.globl __rtld_sprx_new
	.type __rtld_sprx_new,@function
__rtld_sprx_new:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	mov edi, 1
	mov esi, 1168
	call qword ptr [rip + calloc_1]
	mov r15, rax
	mov qword ptr [rax + 1104], r14
	lea rax, [rip + sprx_open]
	mov qword ptr [r15], rax
	lea rax, [rip + sprx_init]
	mov qword ptr [r15 + 8], rax
	lea rax, [rip + sprx_sym2addr]
	mov qword ptr [r15 + 16], rax
	lea rax, [rip + sprx_addr2sym]
	mov qword ptr [r15 + 24], rax
	lea rax, [rip + sprx_fini]
	mov qword ptr [r15 + 32], rax
	lea rax, [rip + sprx_close]
	mov qword ptr [r15 + 40], rax
	lea rax, [rip + sprx_destroy]
	mov qword ptr [r15 + 48], rax
	mov dword ptr [r15 + 1096], 0
	lea rdi, [r15 + 56]
	mov rsi, rbx
	call qword ptr [rip + strcpy_1]
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size __rtld_sprx_new, . - __rtld_sprx_new
.endif

.ifndef FROM_C_sprx_open
	.section .text.sprx_open,"ax",@progbits
	.globl sprx_open
	.type sprx_open,@function
sprx_open:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1720
	mov rbx, rdi
	mov dword ptr [rbp - 44], 0
	lea r15, [rdi + 56]
	lea rsi, [rip + aLibkernelSprx]
	mov rdi, r15
	call qword ptr [rip + strcmp_1]
	test eax, eax
	je .L9f920
	lea rsi, [rip + aLibkernelWebSp_0]
	mov rdi, r15
	call qword ptr [rip + strcmp_1]
	test eax, eax
	je .L9f920
	lea rsi, [rip + aLibkernelSysSp]
	mov rdi, r15
	call qword ptr [rip + strcmp_1]
	test eax, eax
	je .L9f920
	mov r14d, 4294967295
	lea rdx, [rbp - 44]
	mov edi, 4294967295
	mov rsi, r15
	.byte 0x67,0xe8,0x4e,0xcf,0xff,0xff
	test eax, eax
	jns .L9f94c
	lea rsi, [rbp - 1760]
	mov rdi, r15
	.byte 0x67,0xe8,0x66,0xe3,0xff,0xff
	test eax, eax
	jne .L9fa75
	mov qword ptr [rbp - 56], rbx
	lea r13, [rip + data_cece8]
	xor ebx, ebx
	xor r12d, r12d
	jmp .L9f8be
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9f8a0:
	cmp rbx, 136
	lea rax, [rbx + 1]
	setae r12b
	add r13, 16
	mov rbx, rax
	cmp rax, 137
	je .L9f8f8
.L9f8be:
	mov rsi, qword ptr [r13 - 8]
	mov rdi, r15
	call qword ptr [rip + strcmp_1]
	test eax, eax
	jne .L9f8a0
	mov edi, dword ptr [r13]
	call qword ptr [rip + sceSysmoduleLoadModuleInternal]
	test eax, eax
	je .L9f8a0
	lea rdi, [rip + aScesysmodulelo]
	mov esi, eax
	xor eax, eax
	.byte 0x67,0xe8,0xf2,0x96,0xff,0xff
	test r12b, 1
	je .L9fa75
.L9f8f8:
	lea rdi, [rbp - 1760]
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + sceKernelLoadStartModule]
	mov dword ptr [rbp - 44], eax
	mov r13d, 1
	mov rbx, qword ptr [rbp - 56]
	jmp .L9f952
.L9f920:
	lea rdx, [rip + aScekerneldlsym]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0xb9,0xc1,0xff,0xff
	test rax, rax
	je .L9f945
	mov dword ptr [rbp - 44], 1
	jmp .L9f94c
.L9f945:
	mov dword ptr [rbp - 44], 8193
.L9f94c:
	mov r12b, 1
	xor r13d, r13d
.L9f952:
	mov esi, dword ptr [rbp - 44]
	mov r14d, 4294967295
	lea rdx, [rbp - 728]
	mov edi, 4294967295
	.byte 0x67,0xe8,0x43,0xcc,0xff,0xff
	test eax, eax
	js .L9fa68
	mov rdi, qword ptr [rbp - 720]
	mov edx, 1024
	mov rsi, r15
	.byte 0x67,0xe8,0x96,0xc3,0xff,0xff
	test eax, eax
	js .L9fa68
	mov rdi, qword ptr [rbp - 400]
	lea rsi, [rbp - 344]
	mov edx, 288
	.byte 0x67,0xe8,0x75,0xc3,0xff,0xff
	test eax, eax
	js .L9fa68
	mov rdi, qword ptr [rbp - 280]
	call qword ptr [rip + malloc_0]
	mov qword ptr [rbx + 1136], rax
	test rax, rax
	je .L9fa8a
	mov rdi, qword ptr [rbp - 288]
	mov rdx, qword ptr [rbp - 280]
	mov rsi, rax
	.byte 0x67,0xe8,0x39,0xc3,0xff,0xff
	test eax, eax
	js .L9fa68
	mov rdi, qword ptr [rbp - 296]
	call qword ptr [rip + malloc_0]
	mov qword ptr [rbx + 1144], rax
	test rax, rax
	je .L9fa8a
	mov rdi, qword ptr [rbp - 304]
	mov rdx, qword ptr [rbp - 296]
	mov rsi, rax
	.byte 0x67,0xe8,0x01,0xc3,0xff,0xff
	test eax, eax
	setns al
	test r12b, al
	je .L9fa68
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbx + 1128], eax
	mov dword ptr [rbx + 1160], r13d
	mov rax, qword ptr [rbp - 680]
	mov qword ptr [rbx + 1080], rax
	mov rax, qword ptr [rbp - 672]
	mov qword ptr [rbx + 1088], rax
	mov rax, qword ptr [rbp - 296]
	mov qword ptr [rbx + 1152], rax
	xor r14d, r14d
	jmp .L9fa75
.L9fa68:
	lea rdi, [rip + aUnknownKernelI]
	.byte 0x67,0xe8,0x4b,0x97,0xff,0xff
.L9fa75:
	mov eax, r14d
	add rsp, 1720
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9fa8a:
	lea rdi, [rip + aMalloc_0]
	.byte 0x67,0xe8,0xe9,0x97,0xff,0xff
	jmp .L9fa75
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size sprx_open, . - sprx_open
.endif

.ifndef FROM_C_sprx_init
	.section .text.sprx_init,"ax",@progbits
	.globl sprx_init
	.type sprx_init,@function
sprx_init:
	xor eax, eax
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
	.size sprx_init, . - sprx_init
.endif

.ifndef FROM_C_sprx_sym2addr
	.section .text.sprx_sym2addr,"ax",@progbits
	.globl sprx_sym2addr
	.type sprx_sym2addr,@function
sprx_sym2addr:
	cmp qword ptr [rdi + 1144], 0
	je .L9fb0d
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	cmp qword ptr [rdi + 1136], 0
	je .L9fafc
	cmp qword ptr [rbx + 1080], 0
	je .L9fafc
	mov r14, rsi
	lea rsi, [rbp - 52]
	mov rdi, r14
	.byte 0x67,0xe8,0x2e,0x99,0xff,0xff
	cmp qword ptr [rbx + 1152], 24
	jae .L9fb10
.L9fafc:
	xor eax, eax
.L9fafe:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9fb0d:
	xor eax, eax
	ret
.L9fb10:
	movabs r15, -6148914691236517205
	xor r13d, r13d
	xor r12d, r12d
	jmp .L9fb4c
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9fb30:
	inc r12
	mov rdx, r15
	mulx rax, rax, qword ptr [rbx + 1152]
	shr rax, 4
	add r13, 24
	cmp r12, rax
	jae .L9fafc
.L9fb4c:
	mov rax, qword ptr [rbx + 1144]
	cmp qword ptr [rax + r13 + 16], 0
	je .L9fb30
	mov esi, dword ptr [rax + r13]
	add rsi, qword ptr [rbx + 1136]
	mov edx, 11
	lea rdi, [rbp - 52]
	call qword ptr [rip + strncmp_0]
	test eax, eax
	je .L9fb9d
	mov rax, qword ptr [rbx + 1144]
	mov esi, dword ptr [rax + r13]
	add rsi, qword ptr [rbx + 1136]
	mov edx, 11
	mov rdi, r14
	call qword ptr [rip + strncmp_0]
	test eax, eax
	jne .L9fb30
.L9fb9d:
	mov rax, qword ptr [rbx + 1080]
	mov rcx, qword ptr [rbx + 1144]
	add rax, qword ptr [rcx + r13 + 8]
	jmp .L9fafe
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
	.size sprx_sym2addr, . - sprx_sym2addr
.endif

.ifndef FROM_C_sprx_addr2sym
	.section .text.sprx_addr2sym,"ax",@progbits
	.globl sprx_addr2sym
	.type sprx_addr2sym,@function
sprx_addr2sym:
	mov rcx, qword ptr [rdi + 1144]
	test rcx, rcx
	je .L9fc16
	mov r8, qword ptr [rdi + 1136]
	test r8, r8
	je .L9fc16
	mov r9, qword ptr [rdi + 1080]
	xor eax, eax
	test r9, r9
	je .L9fc18
	cmp r9, rsi
	ja .L9fc18
	mov rax, qword ptr [rdi + 1088]
	add rax, r9
	cmp rax, rsi
	jb .L9fc16
	mov rdx, qword ptr [rdi + 1152]
	movabs rax, -6148914691236517205
	mulx rdi, rdi, rax
	cmp rdx, 24
	jae .L9fc19
.L9fc16:
	xor eax, eax
.L9fc18:
	ret
.L9fc19:
	shr rdi, 4
	add rcx, 16
	xor eax, eax
	jmp .L9fc39
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9fc30:
	add rcx, 24
	dec rdi
	je .L9fc18
.L9fc39:
	mov rdx, qword ptr [rcx]
	test rdx, rdx
	je .L9fc30
	mov r10, qword ptr [rcx - 8]
	add r10, r9
	cmp r10, rsi
	ja .L9fc30
	add r10, rdx
	cmp r10, rsi
	jb .L9fc30
	mov eax, dword ptr [rcx - 16]
	add r8, rax
	mov rax, r8
	ret
	int3
	.size sprx_addr2sym, . - sprx_addr2sym
.endif

.ifndef FROM_C_sprx_fini
	.section .text.sprx_fini,"ax",@progbits
	.globl sprx_fini
	.type sprx_fini,@function
sprx_fini:
	xor eax, eax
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
	.size sprx_fini, . - sprx_fini
.endif

.ifndef FROM_C_sprx_close
	.section .text.sprx_close,"ax",@progbits
	.globl sprx_close
	.type sprx_close,@function
sprx_close:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	cmp dword ptr [rdi + 1160], 0
	je .L9fc9e
	mov edi, dword ptr [rbx + 1128]
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + sceKernelStopUnloadModule]
	test eax, eax
	jne .L9fcf7
.L9fc9e:
	mov rdi, qword ptr [rbx + 1136]
	test rdi, rdi
	je .L9fcb0
	call qword ptr [rip + free_1]
.L9fcb0:
	mov rdi, qword ptr [rbx + 1144]
	test rdi, rdi
	je .L9fcc2
	call qword ptr [rip + free_1]
.L9fcc2:
	mov dword ptr [rbx + 1128], 4294967295
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + 1136], xmm0
	mov qword ptr [rbx + 1152], 0
	vmovups xmmword ptr [rbx + 1080], xmm0
	mov dword ptr [rbx + 1160], 0
	xor eax, eax
.L9fcf7:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	.size sprx_close, . - sprx_close
.endif

.ifndef FROM_C_sprx_destroy
	.section .text.sprx_destroy,"ax",@progbits
	.globl sprx_destroy
	.type sprx_destroy,@function
sprx_destroy:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	cmp dword ptr [rdi + 1160], 0
	je .L9fd38
	mov edi, dword ptr [rbx + 1128]
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + sceKernelStopUnloadModule]
	test eax, eax
	je .L9fd38
	mov dword ptr [rbx + 1160], 0
.L9fd38:
	mov rdi, qword ptr [rbx + 1136]
	test rdi, rdi
	je .L9fd4a
	call qword ptr [rip + free_1]
.L9fd4a:
	mov rdi, qword ptr [rbx + 1144]
	test rdi, rdi
	je .L9fd5c
	call qword ptr [rip + free_1]
.L9fd5c:
	mov dword ptr [rbx + 1128], 4294967295
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + 1136], xmm0
	mov qword ptr [rbx + 1152], 0
	vmovups xmmword ptr [rbx + 1080], xmm0
	mov dword ptr [rbx + 1160], 0
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp qword ptr [rip + free_1]
	int3
	int3
	.size sprx_destroy, . - sprx_destroy
.endif

.ifndef FROM_C___rtld_sprx_init
	.section .text.__rtld_sprx_init,"ax",@progbits
	.globl __rtld_sprx_init
	.type __rtld_sprx_init,@function
__rtld_sprx_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rdx, [rip + aScekerneldlsym]
	lea r15, [rip + kernel_dynlib_dlsym]
	mov ebx, 4294967295
	mov edi, 4294967295
	mov esi, 1
	call r15
	xor r14d, r14d
	test rax, rax
	sete r14b
	shl r14d, 13
	or r14d, 1
	lea rdx, [rip + aScekernelloads]
	mov edi, 4294967295
	mov esi, r14d
	call r15
	mov qword ptr [rip + sceKernelLoadStartModule], rax
	test rax, rax
	je .L9ff61
	lea rdx, [rip + aScekernelstopu]
	mov edi, 4294967295
	mov esi, r14d
	.byte 0x67,0xe8,0xdd,0xbc,0xff,0xff
	mov qword ptr [rip + sceKernelStopUnloadModule], rax
	test rax, rax
	je .L9ff61
	lea rdx, [rip + aStrcpy_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xb6,0xbc,0xff,0xff
	mov qword ptr [rip + strcpy_1], rax
	test rax, rax
	je .L9ff61
	lea rdx, [rip + aStrcmp_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x8f,0xbc,0xff,0xff
	mov qword ptr [rip + strcmp_1], rax
	test rax, rax
	je .L9ff61
	lea rdx, [rip + aStrncmp_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x68,0xbc,0xff,0xff
	mov qword ptr [rip + strncmp_0], rax
	test rax, rax
	je .L9ff61
	lea rdx, [rip + aCalloc_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x41,0xbc,0xff,0xff
	mov qword ptr [rip + calloc_1], rax
	test rax, rax
	je .L9ff61
	lea rdx, [rip + aMalloc_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x1a,0xbc,0xff,0xff
	mov qword ptr [rip + malloc_0], rax
	test rax, rax
	je .L9ff61
	lea rdx, [rip + aFree_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xf7,0xbb,0xff,0xff
	mov qword ptr [rip + free_1], rax
	test rax, rax
	je .L9ff61
	lea rsi, [rip + aLibscesysmodul]
	lea rdx, [rbp - 28]
	mov edi, 4294967295
	.byte 0x67,0xe8,0x95,0xc8,0xff,0xff
	test eax, eax
	je .L9ff3f
	lea rdi, [rip + aSystemCommonLi_0]
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + sceKernelLoadStartModule]
	mov dword ptr [rbp - 28], eax
	test eax, eax
	je .L9ff61
.L9ff3f:
	mov esi, dword ptr [rbp - 28]
	lea rdx, [rip + aScesysmodulelo_0]
	mov edi, 4294967295
	.byte 0x67,0xe8,0x9c,0xbb,0xff,0xff
	mov qword ptr [rip + sceSysmoduleLoadModuleInternal], rax
	cmp rax, 1
	sbb ebx, ebx
.L9ff61:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size __rtld_sprx_init, . - __rtld_sprx_init
.endif

.ifndef FROM_C___rtld_payload_new
	.section .text.__rtld_payload_new,"ax",@progbits
	.globl __rtld_payload_new
	.type __rtld_payload_new,@function
__rtld_payload_new:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	mov edi, 1
	mov esi, 1152
	call qword ptr [rip + calloc_2]
	mov rbx, rax
	lea r13, [rip + __crt_syscall]
	mov edi, 20
	xor eax, eax
	call r13
	mov r15, rax
	lea rax, [rip + payload_open]
	mov qword ptr [rbx], rax
	lea rax, [rip + payload_init]
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + payload_sym2addr]
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + payload_addr2sym]
	mov qword ptr [rbx + 24], rax
	lea rax, [rip + payload_fini]
	mov qword ptr [rbx + 32], rax
	lea rax, [rip + payload_close]
	mov qword ptr [rbx + 40], rax
	lea rax, [rip + payload_destroy]
	mov qword ptr [rbx + 48], rax
	mov dword ptr [rbx + 1096], 0
	lea rax, [rip + convert__cost_of]
	mov qword ptr [rbx + 1080], rax
	lea rcx, [rip + data_7c7d80]
	sub rcx, rax
	mov qword ptr [rbx + 1088], rcx
	lea r12, [rbx + 56]
	mov rdi, r12
	mov rsi, r14
	call qword ptr [rip + strcpy_2]
	mov edi, 616
	mov esi, r15d
	mov rdx, r12
	mov ecx, 1024
	xor eax, eax
	call r13
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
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
	.size __rtld_payload_new, . - __rtld_payload_new
.endif

.ifndef FROM_C_payload_open
	.section .text.payload_open,"ax",@progbits
	.globl payload_open
	.type payload_open,@function
payload_open:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rdi
	lea r12, [rip + record_668000]
	lea rcx, [r12 + 8]
	xor eax, eax
	lea rdi, [rip + jpt_A00B8]
	xor edx, edx
	xor esi, esi
	mov qword ptr [rbp - 88], rsi
	xor r15d, r15d
	xor esi, esi
	mov qword ptr [rbp - 80], rsi
	jmp .La00a7
	mov rsi, qword ptr [rcx]
	mov qword ptr [rbp - 88], rsi
.La00a3:
	add rcx, 16
.La00a7:
	mov rsi, qword ptr [rcx - 8]
	cmp rsi, 23
	ja .La00d1
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov rsi, qword ptr [rbx + 1080]
	add rsi, qword ptr [rcx]
	mov qword ptr [rbx + 1136], rsi
	add rcx, 16
	jmp .La00a7
.La00d1:
	cmp rsi, 1879047925
	jne .La00a3
	mov rax, qword ptr [rbx + 1080]
	add rax, qword ptr [rcx]
	add rcx, 16
	jmp .La00a7
	mov rdx, qword ptr [rcx]
	add rcx, 16
	jmp .La00a7
	mov rsi, qword ptr [rbx + 1080]
	add rsi, qword ptr [rcx]
	mov qword ptr [rbx + 1128], rsi
	add rcx, 16
	jmp .La00a7
	mov r15, qword ptr [rbx + 1080]
	add r15, qword ptr [rcx]
	add rcx, 16
	jmp .La00a7
	mov rsi, qword ptr [rbx + 1080]
	add rsi, qword ptr [rcx]
	mov qword ptr [rbp - 80], rsi
	add rcx, 16
	jmp .La00a7
	test rax, rax
	je .La01b5
	mov ecx, dword ptr [rax]
	test rcx, rcx
	je .La01a9
	mov r11d, dword ptr [rax + 4]
	mov esi, dword ptr [rax + 8]
	lea rax, [rax + 8*rsi]
	lea rsi, [rax + 4*rcx + 16]
	neg r11d
	xor r8d, r8d
	xor edi, edi
	jmp .La0168
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La0160:
	inc r8
	cmp r8, rcx
	je .La019d
.La0168:
	mov r9d, dword ptr [rax + 4*r8 + 16]
	test r9d, r9d
	je .La0160
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La0180:
	lea r10d, [r11 + r9]
	inc r9d
	test byte ptr [rsi + 4*r10], 1
	je .La0180
	dec r9d
	cmp r9d, edi
	cmovbe r9d, edi
	mov edi, r9d
	jmp .La0160
.La019d:
	inc edi
	shl rdi, 3
	lea rax, [rdi + 2*rdi]
	jmp .La01ae
.La01a9:
	mov eax, 24
.La01ae:
	mov qword ptr [rbx + 1144], rax
.La01b5:
	add r12, 8
	mov qword ptr [rbp - 64], r15
	jmp .La01cd
	nop
.La01c0:
	test rax, rax
	je .La0268
.La01c9:
	add r12, 16
.La01cd:
	mov rax, qword ptr [r12 - 8]
	cmp rax, 1
	jne .La01c0
	mov r15, rdx
	mov r13, qword ptr [rbx + 1136]
	mov r14, r12
	add r13, qword ptr [r12]
	mov rdi, rbx
	mov rsi, r13
	.byte 0x67,0xe8,0xab,0xdd,0xff,0xff
	test rax, rax
	je .La0218
	mov r12, rax
	mov rdi, rax
	.byte 0x67,0xe8,0x3a,0xe0,0xff,0xff
	test eax, eax
	js .La022c
	mov rdi, rbx
	mov rsi, r12
	.byte 0x67,0xe8,0x5a,0xe0,0xff,0xff
	jmp .La024c
.La0218:
	lea rdi, [rip + aUnableToLoadS]
	mov rsi, r13
	xor eax, eax
	.byte 0x67,0xe8,0xb6,0x8d,0xff,0xff
	jmp .La0247
.La022c:
	lea rdi, [rip + aUnableToLoadS_0]
	mov rsi, r13
	xor eax, eax
	.byte 0x67,0xe8,0xa2,0x8d,0xff,0xff
	mov rdi, r12
	.byte 0x67,0xe8,0x09,0xe4,0xff,0xff
.La0247:
	mov eax, 4294967295
.La024c:
	test eax, eax
	mov rdx, r15
	mov r15, qword ptr [rbp - 64]
	mov r12, r14
	je .La01c9
.La025e:
	mov eax, 4294967295
	jmp .La0543
.La0268:
	movabs rax, -6148914691236517205
	mulx r14, r14, rax
	cmp rdx, 24
	jae .La03b4
.La0281:
	mov rdx, qword ptr [rbp - 88]
	movabs rax, -6148914691236517205
	mulx r12, r12, rax
	cmp rdx, 24
	setae dl
	jb .La053b
	shr r12, 4
	mov rcx, qword ptr [rbp - 80]
	add rcx, 8
	mov r13, r12
	neg r13
	mov r14d, 1
	mov qword ptr [rbp - 72], r12
	mov qword ptr [rbp - 64], r13
	jmp .La0301
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La02d0:
	mov r15, rcx
	lea rdi, [rip + aUnsupportedPlt_0]
	xor eax, eax
	.byte 0x67,0xe8,0xfe,0x8c,0xff,0xff
.La02e2:
	cmp r12, r14
	seta dl
	mov rcx, r15
	add rcx, 24
	lea rax, [r13 + r14 + 1]
	inc r14
	cmp rax, 1
	je .La053b
.La0301:
	mov rsi, qword ptr [rcx]
	cmp esi, 7
	jne .La02d0
	mov byte ptr [rbp - 41], dl
	mov rdx, qword ptr [rbx + 1128]
	mov rax, qword ptr [rcx]
	shr rax, 32
	lea rax, [rax + 2*rax]
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 80], rax
	mov r12d, dword ptr [rdx + 8*rax]
	add r12, qword ptr [rbx + 1136]
	mov r13, qword ptr [rbx + 1080]
	mov r15, rcx
	add r13, qword ptr [rcx - 8]
	mov qword ptr [rbp - 56], 0
	mov rdi, rbx
	mov rsi, r12
	.byte 0x67,0xe8,0xbd,0xe0,0xff,0xff
	test rax, rax
	je .La0390
	mov rdi, rax
	mov rsi, r12
	.byte 0x67,0xe8,0x6c,0xe1,0xff,0xff
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .La0390
	mov edx, 8
	mov rdi, r13
	lea rsi, [rbp - 56]
	call qword ptr [rip + memcpy_0]
	mov r13, qword ptr [rbp - 64]
	jmp .La03ab
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La0390:
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 80]
	movzx eax, byte ptr [rax + 8*rcx + 4]
	and al, -16
	cmp al, 32
	mov r13, qword ptr [rbp - 64]
	jne .La0525
.La03ab:
	mov r12, qword ptr [rbp - 72]
	jmp .La02e2
.La03b4:
	shr r14, 4
	jmp .La03e4
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.La03c0:
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 72]
	movzx eax, byte ptr [rax + 8*rcx + 4]
	and al, -16
	cmp al, 32
	jne .La0519
.La03d7:
	add r15, 24
	dec r14
	je .La0281
.La03e4:
	mov rsi, qword ptr [r15 + 8]
	lea eax, [rsi - 1]
	cmp eax, 7
	ja .La0552
	lea rcx, [rip + jpt_A0402]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov rcx, qword ptr [rbx + 1128]
	mov rax, qword ptr [r15 + 8]
	shr rax, 32
	lea rax, [rax + 2*rax]
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 72], rax
	mov r12d, dword ptr [rcx + 8*rax]
	add r12, qword ptr [rbx + 1136]
	mov r13, qword ptr [rbx + 1080]
	add r13, qword ptr [r15]
	mov qword ptr [rbp - 56], 0
	mov rdi, rbx
	mov rsi, r12
	.byte 0x67,0xe8,0xc8,0xdf,0xff,0xff
	test rax, rax
	je .La03c0
	mov rdi, rax
	mov rsi, r12
	.byte 0x67,0xe8,0x73,0xe0,0xff,0xff
	mov qword ptr [rbp - 56], rax
	test rax, rax
	jne .La04de
	jmp .La03c0
	.byte 0x0f,0x1f,0x44,0x00,0x00
	mov rcx, qword ptr [rbx + 1128]
	mov rax, qword ptr [r15 + 8]
	shr rax, 32
	lea rax, [rax + 2*rax]
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 72], rax
	mov r12d, dword ptr [rcx + 8*rax]
	add r12, qword ptr [rbx + 1136]
	mov r13, qword ptr [rbx + 1080]
	add r13, qword ptr [r15]
	mov qword ptr [rbp - 56], 0
	mov rdi, rbx
	mov rsi, r12
	.byte 0x67,0xe8,0x5c,0xdf,0xff,0xff
	test rax, rax
	je .La03c0
	mov rdi, rax
	mov rsi, r12
	.byte 0x67,0xe8,0x07,0xe0,0xff,0xff
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .La03c0
	add rax, qword ptr [r15 + 16]
	mov qword ptr [rbp - 56], rax
.La04de:
	mov edx, 8
	mov rdi, r13
	jmp .La050a
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	mov rax, qword ptr [rbx + 1080]
	mov rdi, qword ptr [r15]
	add rdi, rax
	add rax, qword ptr [r15 + 16]
	mov qword ptr [rbp - 56], rax
	mov edx, 8
.La050a:
	lea rsi, [rbp - 56]
	call qword ptr [rip + memcpy_0]
	jmp .La03d7
.La0519:
	lea rdi, [rip + aUnableToResolv_0]
	mov rsi, r12
	jmp .La0559
.La0525:
	lea rdi, [rip + aUnableToResolv_0]
	mov rsi, r12
	xor eax, eax
	.byte 0x67,0xe8,0xa9,0x8a,0xff,0xff
	movzx edx, byte ptr [rbp - 41]
.La053b:
	movzx eax, dl
	and eax, 1
	neg eax
.La0543:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La0552:
	lea rdi, [rip + aUnsupportedRel]
.La0559:
	xor eax, eax
	.byte 0x67,0xe8,0x7f,0x8a,0xff,0xff
	jmp .La025e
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
	.size payload_open, . - payload_open
.endif

.ifndef FROM_C_payload_init
	.section .text.payload_init,"ax",@progbits
	.globl payload_init
	.type payload_init,@function
payload_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea r12, [rip + data_664718]
	sub r12, qword ptr [rip + __init_array_start_ptr]
	je .La05cc
	mov rbx, rcx
	mov r14, rdx
	mov r15d, esi
	sar r12, 3
	cmp r12, 1
	adc r12, 0
	xor r13d, r13d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La05b0:
	mov edi, r15d
	mov rsi, r14
	mov rdx, rbx
	lea rax, [rip + __init_array_start]
	call qword ptr [rax + 8*r13]
	inc r13
	cmp r12, r13
	jne .La05b0
.La05cc:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	.size payload_init, . - payload_init
.endif

.ifndef FROM_C_payload_sym2addr
	.section .text.payload_sym2addr,"ax",@progbits
	.globl payload_sym2addr
	.type payload_sym2addr,@function
payload_sym2addr:
	cmp qword ptr [rdi + 1128], 0
	je .La0620
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	cmp qword ptr [rdi + 1136], 0
	je .La060f
	cmp qword ptr [r14 + 1144], 24
	jae .La0623
.La060f:
	xor eax, eax
.La0611:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La0620:
	xor eax, eax
	ret
.La0623:
	mov r15, rsi
	movabs r12, -6148914691236517205
	xor r13d, r13d
	xor ebx, ebx
	jmp .La065c
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La0640:
	inc rbx
	mov rdx, r12
	mulx rax, rax, qword ptr [r14 + 1144]
	shr rax, 4
	add r13, 24
	cmp rbx, rax
	jae .La060f
.La065c:
	mov rax, qword ptr [r14 + 1128]
	cmp qword ptr [rax + r13 + 16], 0
	je .La0640
	mov esi, dword ptr [rax + r13]
	add rsi, qword ptr [r14 + 1136]
	mov rdi, r15
	call qword ptr [rip + strcmp_2]
	test eax, eax
	jne .La0640
	mov rax, qword ptr [r14 + 1080]
	mov rcx, qword ptr [r14 + 1128]
	add rax, qword ptr [rcx + r13 + 8]
	jmp .La0611
	int3
	int3
	int3
	int3
	int3
	.size payload_sym2addr, . - payload_sym2addr
.endif

.ifndef FROM_C_payload_addr2sym
	.section .text.payload_addr2sym,"ax",@progbits
	.globl payload_addr2sym
	.type payload_addr2sym,@function
payload_addr2sym:
	mov rcx, qword ptr [rdi + 1128]
	test rcx, rcx
	je .La06ef
	mov r8, qword ptr [rdi + 1136]
	test r8, r8
	je .La06ef
	mov r9, qword ptr [rdi + 1080]
	cmp r9, rsi
	ja .La06ef
	mov rax, qword ptr [rdi + 1088]
	add rax, r9
	cmp rax, rsi
	jb .La06ef
	mov rdx, qword ptr [rdi + 1144]
	movabs rax, -6148914691236517205
	mulx rdi, rdi, rax
	cmp rdx, 24
	jae .La06f2
.La06ef:
	xor eax, eax
.La06f1:
	ret
.La06f2:
	shr rdi, 4
	add rcx, 16
	xor eax, eax
	jmp .La0709
	.byte 0x66,0x90
.La0700:
	add rcx, 24
	dec rdi
	je .La06f1
.La0709:
	mov rdx, qword ptr [rcx]
	test rdx, rdx
	je .La0700
	mov r10, qword ptr [rcx - 8]
	add r10, r9
	cmp r10, rsi
	ja .La0700
	add r10, rdx
	cmp r10, rsi
	jb .La0700
	mov eax, dword ptr [rcx - 16]
	add r8, rax
	mov rax, r8
	ret
	int3
	.size payload_addr2sym, . - payload_addr2sym
.endif

.ifndef FROM_C_payload_fini
	.section .text.payload_fini,"ax",@progbits
	.globl payload_fini
	.type payload_fini,@function
payload_fini:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rax, [rip + data_664718]
	sub rax, qword ptr [rip + __init_array_end_ptr]
	je .La077c
	sar rax, 3
	xor ebx, ebx
	cmp rax, 1
	mov r14d, 0
	sbb r14, rax
	lea rcx, [rip + data_664718]
	lea r15, [rcx + 8*rax - 8]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.La0770:
	call qword ptr [r15 + 8*rbx]
	dec rbx
	cmp r14, rbx
	jne .La0770
.La077c:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size payload_fini, . - payload_fini
.endif

.ifndef FROM_C_payload_close
	.section .text.payload_close,"ax",@progbits
	.globl payload_close
	.type payload_close,@function
payload_close:
	xor eax, eax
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
	.size payload_close, . - payload_close
.endif

.ifndef FROM_C_payload_destroy
	.section .text.payload_destroy,"ax",@progbits
	.globl payload_destroy
	.type payload_destroy,@function
payload_destroy:
	jmp qword ptr [rip + free_2]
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
	.size payload_destroy, . - payload_destroy
.endif

.ifndef FROM_C___rtld_payload_init
	.section .text.__rtld_payload_init,"ax",@progbits
	.globl __rtld_payload_init
	.type __rtld_payload_init,@function
__rtld_payload_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdx, [rip + aCalloc_0]
	mov ebx, 4294967295
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x1e,0xb3,0xff,0xff
	mov qword ptr [rip + calloc_2], rax
	test rax, rax
	je .La086f
	lea rdx, [rip + aMemcpy_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xf7,0xb2,0xff,0xff
	mov qword ptr [rip + memcpy_0], rax
	test rax, rax
	je .La086f
	lea rdx, [rip + aFree_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xd4,0xb2,0xff,0xff
	mov qword ptr [rip + free_2], rax
	test rax, rax
	je .La086f
	lea rdx, [rip + aStrcpy_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xb1,0xb2,0xff,0xff
	mov qword ptr [rip + strcpy_2], rax
	test rax, rax
	je .La086f
	lea rdx, [rip + aStrcmp_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x8e,0xb2,0xff,0xff
	mov qword ptr [rip + strcmp_2], rax
	cmp rax, 1
	sbb ebx, ebx
.La086f:
	mov eax, ebx
	add rsp, 8
	pop rbx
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
	.size __rtld_payload_init, . - __rtld_payload_init
.endif

.ifndef FROM_C___rtld_dlfcn_setroot
	.section .text.__rtld_dlfcn_setroot,"ax",@progbits
	.globl __rtld_dlfcn_setroot
	.type __rtld_dlfcn_setroot,@function
__rtld_dlfcn_setroot:
	mov qword ptr [rip + g_root], rdi
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __rtld_dlfcn_setroot, . - __rtld_dlfcn_setroot
.endif

.ifndef FROM_C___rtld_dlfcn_init
	.section .text.__rtld_dlfcn_init,"ax",@progbits
	.globl __rtld_dlfcn_init
	.type __rtld_dlfcn_init,@function
__rtld_dlfcn_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdx, [rip + aCalloc_0]
	mov ebx, 4294967295
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xfe,0xaf,0xff,0xff
	mov qword ptr [rip + calloc_3], rax
	test rax, rax
	je .La0c28
	lea rdx, [rip + aFree_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xd7,0xaf,0xff,0xff
	mov qword ptr [rip + free_3], rax
	test rax, rax
	je .La0c28
	lea rdx, [rip + aStrerror_1]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xb0,0xaf,0xff,0xff
	mov qword ptr [rip + _Strerror], rax
	test rax, rax
	je .La0c28
	lea rdx, [rip + aGetargc]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0x89,0xaf,0xff,0xff
	mov qword ptr [rip + getargc], rax
	test rax, rax
	jne .La0b9a
	lea rdx, [rip + aGetargc]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x66,0xaf,0xff,0xff
	mov qword ptr [rip + getargc], rax
	test rax, rax
	je .La0c28
.La0b9a:
	lea rdx, [rip + aGetargv]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0x3f,0xaf,0xff,0xff
	mov qword ptr [rip + getargv], rax
	test rax, rax
	jne .La0be0
	lea rdx, [rip + aGetargv]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x1c,0xaf,0xff,0xff
	mov qword ptr [rip + getargv], rax
	test rax, rax
	je .La0c28
.La0be0:
	lea rdx, [rip + aEnviron]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0xf9,0xae,0xff,0xff
	mov qword ptr [rip + environ], rax
	test rax, rax
	jne .La0c26
	lea rdx, [rip + aEnviron]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0xd6,0xae,0xff,0xff
	mov qword ptr [rip + environ], rax
	test rax, rax
	je .La0c28
.La0c26:
	xor ebx, ebx
.La0c28:
	mov eax, ebx
	add rsp, 8
	pop rbx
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
	int3
	int3
	.size __rtld_dlfcn_init, . - __rtld_dlfcn_init
.endif

.ifndef FROM_C_mdbg_copyout
	.section .text.mdbg_copyout,"ax",@progbits
	.globl mdbg_copyout
	.type mdbg_copyout,@function
mdbg_copyout:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov dword ptr [rbp - 32], edi
	mov qword ptr [rbp - 24], rsi
	mov qword ptr [rbp - 16], rdx
	mov qword ptr [rbp - 8], rcx
	lea rsi, [rbp - 32]
	mov edi, 18
	call mdbg_memop
	add rsp, 32
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size mdbg_copyout, . - mdbg_copyout
.endif

.ifndef FROM_C_mdbg_memop
	.section .text.mdbg_memop,"ax",@progbits
	.globl mdbg_memop
	.type mdbg_memop,@function
mdbg_memop:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r15, rsi
	mov r14d, edi
	mov edi, 20
	xor eax, eax
	.byte 0x67,0xe8,0x8c,0x82,0xff,0xff
	mov rbx, rax
	mov qword ptr [rbp - 80], 1
	mov eax, r14d
	mov qword ptr [rbp - 72], rax
	cmp dword ptr [r15], 0
	jns .La0caf
	mov dword ptr [r15], ebx
.La0caf:
	lea rsi, [rbp - 96]
	mov edi, ebx
	.byte 0x67,0xe8,0x35,0xc1,0xff,0xff
	mov r14d, 4294967295
	test eax, eax
	je .La0cd7
.La0cc5:
	mov eax, r14d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La0cd7:
	mov edi, ebx
	.byte 0x67,0xe8,0xb1,0xbf,0xff,0xff
	test rax, rax
	je .La0cc5
	mov qword ptr [rbp - 64], rax
	movabs rsi, 5188146770730811398
	mov edi, ebx
	.byte 0x67,0xe8,0x86,0xc0,0xff,0xff
	test eax, eax
	jne .La0cc5
	lea rsi, [rip + data_664700]
	mov edi, ebx
	.byte 0x67,0xe8,0x53,0xc1,0xff,0xff
	test eax, eax
	jne .La0cc5
	lea r12, [rbp - 56]
	lea r13, [rip + __crt_syscall]
	.byte 0x0f,0x1f,0x40,0x00
.La0d20:
	mov dword ptr [rbp - 56], 0
	mov qword ptr [rbp - 48], 0
	mov edi, 573
	lea rsi, [rbp - 80]
	mov rdx, r15
	mov rcx, r12
	xor eax, eax
	call r13
	cmp rax, -1
	je .La0d73
	mov rcx, qword ptr [rbp - 48]
	add qword ptr [r15 + 8], rcx
	add qword ptr [r15 + 16], rcx
	mov rdx, qword ptr [r15 + 24]
	mov rsi, rdx
	sub rsi, rcx
	mov qword ptr [r15 + 24], rsi
	cmp dword ptr [rbp - 56], 0
	je .La0d73
	test rcx, rcx
	je .La0d73
	cmp rdx, rcx
	jne .La0d20
.La0d73:
	mov r15, rax
	mov edi, ebx
	mov rsi, qword ptr [rbp - 64]
	.byte 0x67,0xe8,0xfe,0xbf,0xff,0xff
	test eax, eax
	jne .La0cc5
	lea rsi, [rbp - 96]
	mov edi, ebx
	.byte 0x67,0xe8,0xca,0xc0,0xff,0xff
	neg eax
	sbb r14d, r14d
	or r14d, r15d
	jmp .La0cc5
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
	.size mdbg_memop, . - mdbg_memop
.endif

.ifndef FROM_C_mdbg_copyin
	.section .text.mdbg_copyin,"ax",@progbits
	.globl mdbg_copyin
	.type mdbg_copyin,@function
mdbg_copyin:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov dword ptr [rbp - 32], edi
	mov qword ptr [rbp - 24], rdx
	mov qword ptr [rbp - 16], rsi
	mov qword ptr [rbp - 8], rcx
	lea rsi, [rbp - 32]
	mov edi, 19
	call mdbg_memop
	add rsp, 32
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size mdbg_copyin, . - mdbg_copyin
.endif

.ifndef FROM_C_mdbg_setchar
	.section .text.mdbg_setchar,"ax",@progbits
	.globl mdbg_setchar
	.type mdbg_setchar,@function
mdbg_setchar:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov byte ptr [rbp - 1], dl
	mov dword ptr [rbp - 40], edi
	mov qword ptr [rbp - 32], rsi
	lea rax, [rbp - 1]
	mov qword ptr [rbp - 24], rax
	mov qword ptr [rbp - 16], 1
	lea rsi, [rbp - 40]
	mov edi, 19
	call mdbg_memop
	add rsp, 48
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
	.size mdbg_setchar, . - mdbg_setchar
.endif

.ifndef FROM_C_mdbg_setshort
	.section .text.mdbg_setshort,"ax",@progbits
	.globl mdbg_setshort
	.type mdbg_setshort,@function
mdbg_setshort:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov word ptr [rbp - 2], dx
	mov dword ptr [rbp - 40], edi
	mov qword ptr [rbp - 32], rsi
	lea rax, [rbp - 2]
	mov qword ptr [rbp - 24], rax
	mov qword ptr [rbp - 16], 2
	lea rsi, [rbp - 40]
	mov edi, 19
	call mdbg_memop
	add rsp, 48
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
	.size mdbg_setshort, . - mdbg_setshort
.endif

.ifndef FROM_C_mdbg_setint
	.section .text.mdbg_setint,"ax",@progbits
	.globl mdbg_setint
	.type mdbg_setint,@function
mdbg_setint:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov dword ptr [rbp - 4], edx
	mov dword ptr [rbp - 40], edi
	mov qword ptr [rbp - 32], rsi
	lea rax, [rbp - 4]
	mov qword ptr [rbp - 24], rax
	mov qword ptr [rbp - 16], 4
	lea rsi, [rbp - 40]
	mov edi, 19
	call mdbg_memop
	add rsp, 48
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
	.size mdbg_setint, . - mdbg_setint
.endif

.ifndef FROM_C_mdbg_setlong
	.section .text.mdbg_setlong,"ax",@progbits
	.globl mdbg_setlong
	.type mdbg_setlong,@function
mdbg_setlong:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov qword ptr [rbp - 8], rdx
	mov dword ptr [rbp - 40], edi
	mov qword ptr [rbp - 32], rsi
	lea rax, [rbp - 8]
	mov qword ptr [rbp - 24], rax
	mov qword ptr [rbp - 16], 8
	lea rsi, [rbp - 40]
	mov edi, 19
	call mdbg_memop
	add rsp, 48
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
	.size mdbg_setlong, . - mdbg_setlong
.endif

.ifndef FROM_C_mdbg_getlong
	.section .text.mdbg_getlong,"ax",@progbits
	.globl mdbg_getlong
	.type mdbg_getlong,@function
mdbg_getlong:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov qword ptr [rbp - 8], 0
	mov dword ptr [rbp - 40], edi
	mov qword ptr [rbp - 32], rsi
	lea rax, [rbp - 8]
	mov qword ptr [rbp - 24], rax
	mov qword ptr [rbp - 16], 8
	lea rsi, [rbp - 40]
	mov edi, 18
	call mdbg_memop
	mov rax, qword ptr [rbp - 8]
	add rsp, 48
	pop rbp
	ret
	int3
	.size mdbg_getlong, . - mdbg_getlong
.endif

.ifndef FROM_C_mdbg_getint
	.section .text.mdbg_getint,"ax",@progbits
	.globl mdbg_getint
	.type mdbg_getint,@function
mdbg_getint:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov dword ptr [rbp - 4], 0
	mov dword ptr [rbp - 40], edi
	mov qword ptr [rbp - 32], rsi
	lea rax, [rbp - 4]
	mov qword ptr [rbp - 24], rax
	mov qword ptr [rbp - 16], 4
	lea rsi, [rbp - 40]
	mov edi, 18
	call mdbg_memop
	mov eax, dword ptr [rbp - 4]
	add rsp, 48
	pop rbp
	ret
	int3
	int3
	int3
	.size mdbg_getint, . - mdbg_getint
.endif

.ifndef FROM_C_mdbg_getshort
	.section .text.mdbg_getshort,"ax",@progbits
	.globl mdbg_getshort
	.type mdbg_getshort,@function
mdbg_getshort:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov word ptr [rbp - 2], 0
	mov dword ptr [rbp - 40], edi
	mov qword ptr [rbp - 32], rsi
	lea rax, [rbp - 2]
	mov qword ptr [rbp - 24], rax
	mov qword ptr [rbp - 16], 2
	lea rsi, [rbp - 40]
	mov edi, 18
	call mdbg_memop
	movzx eax, word ptr [rbp - 2]
	add rsp, 48
	pop rbp
	ret
	int3
	int3
	int3
	.size mdbg_getshort, . - mdbg_getshort
.endif

.ifndef FROM_C_mdbg_getchar
	.section .text.mdbg_getchar,"ax",@progbits
	.globl mdbg_getchar
	.type mdbg_getchar,@function
mdbg_getchar:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov byte ptr [rbp - 1], 0
	mov dword ptr [rbp - 40], edi
	mov qword ptr [rbp - 32], rsi
	lea rax, [rbp - 1]
	mov qword ptr [rbp - 24], rax
	mov qword ptr [rbp - 16], 1
	lea rsi, [rbp - 40]
	mov edi, 18
	call mdbg_memop
	movzx eax, byte ptr [rbp - 1]
	add rsp, 48
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size mdbg_getchar, . - mdbg_getchar
.endif

.ifndef FROM_C___patch_init
	.section .text.__patch_init,"ax",@progbits
	.globl __patch_init
	.type __patch_init,@function
__patch_init:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov edi, 20
	xor eax, eax
	.byte 0x67,0xe8,0x28,0x7f,0xff,0xff
	mov r14, rax
	lea rsi, [rbp - 32]
	mov edi, r14d
	.byte 0x67,0xe8,0xe8,0xbd,0xff,0xff
	mov ebx, 4294967295
	test eax, eax
	jne .La1043
	lea rsi, [rbp - 64]
	mov edi, r14d
	.byte 0x67,0xe8,0xb2,0xbe,0xff,0xff
	test eax, eax
	jne .La1043
	mov byte ptr [rbp - 27], 28
	mov byte ptr [rbp - 25], 64
	or byte ptr [rbp - 17], 64
	or byte ptr [rbp - 61], -128
	lea rsi, [rbp - 32]
	mov edi, r14d
	.byte 0x67,0xe8,0x21,0xbe,0xff,0xff
	test eax, eax
	je .La1052
.La1043:
	test ebx, ebx
	je .La1067
.La1047:
	mov eax, ebx
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
.La1052:
	lea rsi, [rbp - 64]
	mov edi, r14d
	.byte 0x67,0xe8,0xe1,0xbe,0xff,0xff
	neg eax
	sbb ebx, ebx
	test ebx, ebx
	jne .La1047
.La1067:
	mov edi, 20
	xor eax, eax
	.byte 0x67,0xe8,0xac,0x7e,0xff,0xff
	mov edi, eax
	.byte 0x67,0xe8,0xd4,0xb2,0xff,0xff
	mov ebx, 4294967295
	test rax, rax
	je .La1047
	add rax, 1000
	lea rsi, [rbp - 64]
	mov edx, 8
	mov rdi, rax
	.byte 0x67,0xe8,0x82,0xac,0xff,0xff
	test eax, eax
	js .La1047
	mov qword ptr [rbp - 32], 0
	mov esi, 240
	add rsi, qword ptr [rbp - 64]
	lea rdi, [rbp - 32]
	mov edx, 8
	.byte 0x67,0xe8,0x6e,0xaa,0xff,0xff
	test eax, eax
	js .La1047
	mov qword ptr [rbp - 32], -1
	mov esi, 248
	add rsi, qword ptr [rbp - 64]
	lea rdi, [rbp - 32]
	mov edx, 8
	.byte 0x67,0xe8,0x4a,0xaa,0xff,0xff
	mov ebx, eax
	sar ebx, 31
	jmp .La1047
	.size __patch_init, . - __patch_init
.endif

.ifndef FROM_C_kernel_proc_getpaddr
	.section .text.kernel_proc_getpaddr,"ax",@progbits
	.globl kernel_proc_getpaddr
	.type kernel_proc_getpaddr,@function
kernel_proc_getpaddr:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	lea r13, [rip + data_7c75e8]
	mov r14d, 4294967295
	cmp qword ptr [r13], 0
	je .La1189
	mov rbx, rcx
	mov r15, rdx
	mov r12, rsi
	.byte 0x67,0xe8,0x2c,0xb2,0xff,0xff
	test rax, rax
	je .La1189
	lea rcx, [rip + data_664580]
	add rax, qword ptr [rcx]
	lea rsi, [rbp - 64]
	mov edx, 8
	mov rdi, rax
	.byte 0x67,0xe8,0xdb,0xab,0xff,0xff
	test eax, eax
	jne .La1189
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [r13]
	lea rdi, [rax + rcx + 32]
	lea rsi, [rbp - 72]
	mov edx, 8
	.byte 0x67,0xe8,0xbb,0xab,0xff,0xff
	test eax, eax
	jne .La1189
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [r13]
	lea rdi, [rax + rcx + 40]
	lea rsi, [rbp - 56]
	mov edx, 8
	.byte 0x67,0xe8,0x9b,0xab,0xff,0xff
	test eax, eax
	je .La119b
.La1189:
	mov eax, r14d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La119b:
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 48], rax
	mov r13d, 48
.La11a9:
	lea eax, [r13 - 9]
	shrx rax, r12, rax
	shl eax, 3
	and eax, 4088
	mov rdi, qword ptr [rbp - 48]
	movabs rcx, 4503599627366400
	and rdi, rcx
	mov qword ptr [rbp - 48], rdi
	or rdi, rax
	add rdi, qword ptr [rbp - 72]
	sub rdi, qword ptr [rbp - 56]
	mov edx, 8
	lea rsi, [rbp - 48]
	.byte 0x67,0xe8,0x37,0xab,0xff,0xff
	test eax, eax
	jne .La1189
	mov rax, qword ptr [rbp - 48]
	test al, 1
	je .La1189
	cmp r13, 21
	je .La1214
	mov ecx, eax
	and ecx, 128
	jne .La1214
	add r13, -9
	cmp r13, 20
	ja .La11a9
	jmp .La1189
.La1214:
	add r13b, -9
	mov ecx, 1
	shlx rcx, rcx, r13
	movabs rdx, 4503599627366400
	sub rdx, rcx
	add rdx, 4096
	and rax, rdx
	mov rcx, -1
	bzhi rcx, rcx, r13
	bzhi rdx, r12, r13
	or rdx, rax
	mov qword ptr [r15], rdx
	or rcx, rax
	sub rcx, rdx
	inc rcx
	mov qword ptr [rbx], rcx
	xor r14d, r14d
	jmp .La1189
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
	.size kernel_proc_getpaddr, . - kernel_proc_getpaddr
.endif

.ifndef FROM_C_kernel_proc_copyin
	.section .text.kernel_proc_copyin,"ax",@progbits
	.globl kernel_proc_copyin
	.type kernel_proc_copyin,@function
kernel_proc_copyin:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r13, rcx
	mov rbx, rdx
	mov r12d, edi
	mov qword ptr [rbp - 72], rsi
	.byte 0x67,0xe8,0x1c,0xfb,0xff,0xff
	test eax, eax
	je .La12c3
	test r13, r13
	setne r15b
	je .La12b8
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 48]
	mov edi, r12d
	mov rsi, rbx
	call kernel_proc_getpaddr
	test eax, eax
	je .La12d4
.La12b8:
	movzx eax, r15b
	and eax, 1
	neg eax
	jmp .La12c5
.La12c3:
	xor eax, eax
.La12c5:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La12d4:
	mov qword ptr [rbp - 64], rbx
	xor r14d, r14d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.La12e0:
	mov rax, qword ptr [rbp - 48]
	mov rbx, r13
	sub rbx, r14
	cmp rax, rbx
	cmovb rbx, rax
	mov qword ptr [rbp - 48], rbx
	mov rax, qword ptr [rbp - 72]
	lea rdi, [rax + r14]
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rip + data_7c7590]
	add rsi, qword ptr [rax]
	mov rdx, rbx
	.byte 0x67,0xe8,0x1c,0xa8,0xff,0xff
	test eax, eax
	jne .La12b8
	add r14, rbx
	cmp r14, r13
	setb r15b
	jae .La12b8
	mov rax, qword ptr [rbp - 64]
	lea rsi, [r14 + rax]
	mov edi, r12d
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 48]
	call kernel_proc_getpaddr
	test eax, eax
	je .La12e0
	jmp .La12b8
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
	.size kernel_proc_copyin, . - kernel_proc_copyin
.endif

.ifndef FROM_C_kernel_proc_copyout
	.section .text.kernel_proc_copyout,"ax",@progbits
	.globl kernel_proc_copyout
	.type kernel_proc_copyout,@function
kernel_proc_copyout:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r13, rcx
	mov rbx, rsi
	mov r12d, edi
	mov qword ptr [rbp - 72], rdx
	.byte 0x67,0xe8,0xcc,0xf8,0xff,0xff
	test eax, eax
	je .La13a3
	test r13, r13
	setne r14b
	je .La1398
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 48]
	mov edi, r12d
	mov rsi, rbx
	call kernel_proc_getpaddr
	test eax, eax
	je .La13b4
.La1398:
	movzx eax, r14b
	and eax, 1
	neg eax
	jmp .La13a5
.La13a3:
	xor eax, eax
.La13a5:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La13b4:
	mov qword ptr [rbp - 64], rbx
	xor r15d, r15d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.La13c0:
	mov rax, qword ptr [rbp - 48]
	mov rbx, r13
	sub rbx, r15
	cmp rax, rbx
	cmovb rbx, rax
	mov qword ptr [rbp - 48], rbx
	mov rdi, qword ptr [rbp - 56]
	lea rax, [rip + data_7c7590]
	add rdi, qword ptr [rax]
	mov rax, qword ptr [rbp - 72]
	lea rsi, [rax + r15]
	mov rdx, rbx
	.byte 0x67,0xe8,0x2c,0xa9,0xff,0xff
	test eax, eax
	jne .La1398
	add r15, rbx
	cmp r15, r13
	setb r14b
	jae .La1398
	mov rax, qword ptr [rbp - 64]
	lea rsi, [r15 + rax]
	mov edi, r12d
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 48]
	call kernel_proc_getpaddr
	test eax, eax
	je .La13c0
	jmp .La1398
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
	.size kernel_proc_copyout, . - kernel_proc_copyout
.endif

.ifndef FROM_C_kernel_proc_setchar
	.section .text.kernel_proc_setchar,"ax",@progbits
	.globl kernel_proc_setchar
	.type kernel_proc_setchar,@function
kernel_proc_setchar:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14d, edi
	mov byte ptr [rbp - 41], dl
	lea rsi, [rbp - 41]
	mov ecx, 1
	mov rdx, rbx
	.byte 0x67,0xe8,0x54,0xf9,0xff,0xff
	test eax, eax
	je .La1514
	lea rdx, [rbp - 64]
	lea rcx, [rbp - 56]
	mov edi, r14d
	mov rsi, rbx
	call kernel_proc_getpaddr
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .La1516
	xor r15d, r15d
	cmp qword ptr [rbp - 56], 0
	setne r15b
	mov qword ptr [rbp - 56], r15
	lea r12, [rip + data_7c7590]
	mov rsi, qword ptr [rbp - 64]
	add rsi, qword ptr [r12]
	lea rdi, [rbp - 41]
	mov rdx, r15
	.byte 0x67,0xe8,0x7e,0xa6,0xff,0xff
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .La1516
	xor r13d, r13d
.La14c0:
	mov rax, r13
	mov r13, r15
	add r13, rax
	jne .La150c
	mov edi, r14d
	mov rsi, rbx
	lea rdx, [rbp - 64]
	lea rcx, [rbp - 56]
	call kernel_proc_getpaddr
	test eax, eax
	jne .La150c
	xor r15d, r15d
	cmp qword ptr [rbp - 56], 0
	setne r15b
	mov qword ptr [rbp - 56], r15
	lea rdi, [rbp + r13 - 41]
	mov rsi, qword ptr [rbp - 64]
	add rsi, qword ptr [r12]
	mov rdx, r15
	.byte 0x67,0xe8,0x28,0xa6,0xff,0xff
	test eax, eax
	je .La14c0
.La150c:
	cmp r13, 1
	sbb eax, eax
	jmp .La1516
.La1514:
	xor eax, eax
.La1516:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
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
	.size kernel_proc_setchar, . - kernel_proc_setchar
.endif

.ifndef FROM_C_kernel_proc_setshort
	.section .text.kernel_proc_setshort,"ax",@progbits
	.globl kernel_proc_setshort
	.type kernel_proc_setshort,@function
kernel_proc_setshort:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14d, edi
	mov word ptr [rbp - 42], dx
	lea rsi, [rbp - 42]
	mov ecx, 2
	mov rdx, rbx
	.byte 0x67,0xe8,0x53,0xf8,0xff,0xff
	test eax, eax
	je .La1632
	lea rdx, [rbp - 64]
	lea rcx, [rbp - 56]
	mov edi, r14d
	mov rsi, rbx
	call kernel_proc_getpaddr
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .La1634
	mov r15, qword ptr [rbp - 56]
	cmp r15, 2
	mov eax, 2
	cmovae r15, rax
	mov qword ptr [rbp - 56], r15
	lea r12, [rip + data_7c7590]
	mov rsi, qword ptr [rbp - 64]
	add rsi, qword ptr [r12]
	lea rdi, [rbp - 42]
	mov rdx, r15
	.byte 0x67,0xe8,0x78,0xa5,0xff,0xff
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .La1634
	xor r13d, r13d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La15d0:
	mov rax, r13
	mov r13, r15
	add r13, rax
	cmp r13, 1
	ja .La162a
	lea rsi, [r13 + rbx]
	mov edi, r14d
	lea rdx, [rbp - 64]
	lea rcx, [rbp - 56]
	call kernel_proc_getpaddr
	test eax, eax
	jne .La162a
	mov rax, qword ptr [rbp - 56]
	mov r15d, 2
	sub r15, r13
	cmp rax, r15
	cmovb r15, rax
	mov qword ptr [rbp - 56], r15
	lea rdi, [rbp + r13 - 42]
	mov rsi, qword ptr [rbp - 64]
	add rsi, qword ptr [r12]
	mov rdx, r15
	.byte 0x67,0xe8,0x0a,0xa5,0xff,0xff
	test eax, eax
	je .La15d0
.La162a:
	cmp r13, 2
	sbb eax, eax
	jmp .La1634
.La1632:
	xor eax, eax
.La1634:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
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
	.size kernel_proc_setshort, . - kernel_proc_setshort
.endif

.ifndef FROM_C_kernel_proc_setint
	.section .text.kernel_proc_setint,"ax",@progbits
	.globl kernel_proc_setint
	.type kernel_proc_setint,@function
kernel_proc_setint:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14d, edi
	mov dword ptr [rbp - 44], edx
	lea rsi, [rbp - 44]
	mov ecx, 4
	mov rdx, rbx
	.byte 0x67,0xe8,0x34,0xf7,0xff,0xff
	test eax, eax
	je .La1752
	lea rdx, [rbp - 64]
	lea rcx, [rbp - 56]
	mov edi, r14d
	mov rsi, rbx
	call kernel_proc_getpaddr
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .La1754
	mov r15, qword ptr [rbp - 56]
	cmp r15, 4
	mov eax, 4
	cmovae r15, rax
	mov qword ptr [rbp - 56], r15
	lea r12, [rip + data_7c7590]
	mov rsi, qword ptr [rbp - 64]
	add rsi, qword ptr [r12]
	lea rdi, [rbp - 44]
	mov rdx, r15
	.byte 0x67,0xe8,0x59,0xa4,0xff,0xff
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .La1754
	xor r13d, r13d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La16f0:
	mov rax, r13
	mov r13, r15
	add r13, rax
	cmp r13, 3
	ja .La174a
	lea rsi, [r13 + rbx]
	mov edi, r14d
	lea rdx, [rbp - 64]
	lea rcx, [rbp - 56]
	call kernel_proc_getpaddr
	test eax, eax
	jne .La174a
	mov rax, qword ptr [rbp - 56]
	mov r15d, 4
	sub r15, r13
	cmp rax, r15
	cmovb r15, rax
	mov qword ptr [rbp - 56], r15
	lea rdi, [rbp + r13 - 44]
	mov rsi, qword ptr [rbp - 64]
	add rsi, qword ptr [r12]
	mov rdx, r15
	.byte 0x67,0xe8,0xea,0xa3,0xff,0xff
	test eax, eax
	je .La16f0
.La174a:
	cmp r13, 4
	sbb eax, eax
	jmp .La1754
.La1752:
	xor eax, eax
.La1754:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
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
	.size kernel_proc_setint, . - kernel_proc_setint
.endif

.ifndef FROM_C_kernel_proc_setlong
	.section .text.kernel_proc_setlong,"ax",@progbits
	.globl kernel_proc_setlong
	.type kernel_proc_setlong,@function
kernel_proc_setlong:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14d, edi
	mov qword ptr [rbp - 56], rdx
	lea rsi, [rbp - 56]
	mov ecx, 8
	mov rdx, rbx
	.byte 0x67,0xe8,0x13,0xf6,0xff,0xff
	test eax, eax
	je .La1872
	lea rdx, [rbp - 64]
	lea rcx, [rbp - 48]
	mov edi, r14d
	mov rsi, rbx
	call kernel_proc_getpaddr
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .La1874
	mov r15, qword ptr [rbp - 48]
	cmp r15, 8
	mov eax, 8
	cmovae r15, rax
	mov qword ptr [rbp - 48], r15
	lea r12, [rip + data_7c7590]
	mov rsi, qword ptr [rbp - 64]
	add rsi, qword ptr [r12]
	lea rdi, [rbp - 56]
	mov rdx, r15
	.byte 0x67,0xe8,0x38,0xa3,0xff,0xff
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .La1874
	xor r13d, r13d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La1810:
	mov rax, r13
	mov r13, r15
	add r13, rax
	cmp r13, 7
	ja .La186a
	lea rsi, [r13 + rbx]
	mov edi, r14d
	lea rdx, [rbp - 64]
	lea rcx, [rbp - 48]
	call kernel_proc_getpaddr
	test eax, eax
	jne .La186a
	mov rax, qword ptr [rbp - 48]
	mov r15d, 8
	sub r15, r13
	cmp rax, r15
	cmovb r15, rax
	mov qword ptr [rbp - 48], r15
	lea rdi, [rbp + r13 - 56]
	mov rsi, qword ptr [rbp - 64]
	add rsi, qword ptr [r12]
	mov rdx, r15
	.byte 0x67,0xe8,0xca,0xa2,0xff,0xff
	test eax, eax
	je .La1810
.La186a:
	cmp r13, 8
	sbb eax, eax
	jmp .La1874
.La1872:
	xor eax, eax
.La1874:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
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
	.size kernel_proc_setlong, . - kernel_proc_setlong
.endif

.ifndef FROM_C_kernel_proc_getchar
	.section .text.kernel_proc_getchar,"ax",@progbits
	.globl kernel_proc_getchar
	.type kernel_proc_getchar,@function
kernel_proc_getchar:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14d, edi
	mov byte ptr [rbp - 41], 0
	lea rdx, [rbp - 41]
	mov ecx, 1
	.byte 0x67,0xe8,0x86,0xf3,0xff,0xff
	test eax, eax
	je .La1924
	xor r15d, r15d
	lea r12, [rbp - 56]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La18d0:
	lea rsi, [r15 + rbx]
	mov edi, r14d
	lea rdx, [rbp - 64]
	mov rcx, r12
	call kernel_proc_getpaddr
	test eax, eax
	jne .La1924
	mov rax, qword ptr [rbp - 56]
	mov r13d, 1
	sub r13, r15
	cmp rax, r13
	cmovb r13, rax
	mov qword ptr [rbp - 56], r13
	mov rdi, qword ptr [rbp - 64]
	lea rax, [rip + data_7c7590]
	add rdi, qword ptr [rax]
	lea rsi, [rbp + r15 - 41]
	mov rdx, r13
	.byte 0x67,0xe8,0x05,0xa4,0xff,0xff
	add r15, r13
	jne .La1924
	test eax, eax
	je .La18d0
.La1924:
	movzx eax, byte ptr [rbp - 41]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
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
	.size kernel_proc_getchar, . - kernel_proc_getchar
.endif

.ifndef FROM_C_kernel_proc_getshort
	.section .text.kernel_proc_getshort,"ax",@progbits
	.globl kernel_proc_getshort
	.type kernel_proc_getshort,@function
kernel_proc_getshort:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14d, edi
	mov word ptr [rbp - 42], 0
	lea rdx, [rbp - 42]
	mov ecx, 2
	.byte 0x67,0xe8,0xd4,0xf2,0xff,0xff
	test eax, eax
	je .La19d8
	xor r15d, r15d
	lea r12, [rbp - 56]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La1980:
	lea rsi, [r15 + rbx]
	mov edi, r14d
	lea rdx, [rbp - 64]
	mov rcx, r12
	call kernel_proc_getpaddr
	test eax, eax
	jne .La19d8
	mov rax, qword ptr [rbp - 56]
	mov r13d, 2
	sub r13, r15
	cmp rax, r13
	cmovb r13, rax
	mov qword ptr [rbp - 56], r13
	mov rdi, qword ptr [rbp - 64]
	lea rax, [rip + data_7c7590]
	add rdi, qword ptr [rax]
	lea rsi, [rbp + r15 - 42]
	mov rdx, r13
	.byte 0x67,0xe8,0x55,0xa3,0xff,0xff
	add r15, r13
	cmp r15, 1
	ja .La19d8
	test eax, eax
	je .La1980
.La19d8:
	movzx eax, word ptr [rbp - 42]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size kernel_proc_getshort, . - kernel_proc_getshort
.endif

.ifndef FROM_C_kernel_proc_getint
	.section .text.kernel_proc_getint,"ax",@progbits
	.globl kernel_proc_getint
	.type kernel_proc_getint,@function
kernel_proc_getint:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14d, edi
	mov dword ptr [rbp - 44], 0
	lea rdx, [rbp - 44]
	mov ecx, 4
	.byte 0x67,0xe8,0x23,0xf2,0xff,0xff
	test eax, eax
	je .La1a88
	xor r15d, r15d
	lea r12, [rbp - 56]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La1a30:
	lea rsi, [r15 + rbx]
	mov edi, r14d
	lea rdx, [rbp - 64]
	mov rcx, r12
	call kernel_proc_getpaddr
	test eax, eax
	jne .La1a88
	mov rax, qword ptr [rbp - 56]
	mov r13d, 4
	sub r13, r15
	cmp rax, r13
	cmovb r13, rax
	mov qword ptr [rbp - 56], r13
	mov rdi, qword ptr [rbp - 64]
	lea rax, [rip + data_7c7590]
	add rdi, qword ptr [rax]
	lea rsi, [rbp + r15 - 44]
	mov rdx, r13
	.byte 0x67,0xe8,0xa5,0xa2,0xff,0xff
	add r15, r13
	cmp r15, 3
	ja .La1a88
	test eax, eax
	je .La1a30
.La1a88:
	mov eax, dword ptr [rbp - 44]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size kernel_proc_getint, . - kernel_proc_getint
.endif

.ifndef FROM_C_kernel_proc_getlong
	.section .text.kernel_proc_getlong,"ax",@progbits
	.globl kernel_proc_getlong
	.type kernel_proc_getlong,@function
kernel_proc_getlong:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14d, edi
	mov qword ptr [rbp - 48], 0
	lea rdx, [rbp - 48]
	mov ecx, 8
	.byte 0x67,0xe8,0x72,0xf1,0xff,0xff
	test eax, eax
	je .La1b38
	xor r15d, r15d
	lea r12, [rbp - 56]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.La1ae0:
	lea rsi, [r15 + rbx]
	mov edi, r14d
	lea rdx, [rbp - 64]
	mov rcx, r12
	call kernel_proc_getpaddr
	test eax, eax
	jne .La1b38
	mov rax, qword ptr [rbp - 56]
	mov r13d, 8
	sub r13, r15
	cmp rax, r13
	cmovb r13, rax
	mov qword ptr [rbp - 56], r13
	mov rdi, qword ptr [rbp - 64]
	lea rax, [rip + data_7c7590]
	add rdi, qword ptr [rax]
	lea rsi, [rbp + r15 - 48]
	mov rdx, r13
	.byte 0x67,0xe8,0xf5,0xa1,0xff,0xff
	add r15, r13
	cmp r15, 7
	ja .La1b38
	test eax, eax
	je .La1ae0
.La1b38:
	mov rax, qword ptr [rbp - 48]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size kernel_proc_getlong, . - kernel_proc_getlong
.endif

.ifndef FROM_C_kernel_iommu_copyin
	.section .text.kernel_iommu_copyin,"ax",@progbits
	.globl kernel_iommu_copyin
	.type kernel_iommu_copyin,@function
kernel_iommu_copyin:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov eax, 4294967295
	mov qword ptr [rbp - 72], rdi
	test rdi, rdi
	je .La1de0
	mov r13, rsi
	test rsi, rsi
	je .La1de0
	mov r12, rdx
	test rdx, rdx
	je .La1de0
	cmp qword ptr [rip + iommu_mmio_kaddr], 0
	je .La1d8d
.La1b99:
	xor r15d, r15d
	mov qword ptr [rbp - 88], r12
	mov qword ptr [rbp - 80], r13
	jmp .La1be0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La1bb0:
	mov rsi, qword ptr [rbp - 64]
	mov qword ptr [rbp - 48], rsi
	add r13, qword ptr [rbp - 56]
	mov rdi, r13
	call iommu_write8
	test eax, eax
	jne .La1d86
.La1bcc:
	add r15, r14
	mov r12, qword ptr [rbp - 88]
	cmp r15, r12
	mov r13, qword ptr [rbp - 80]
	jae .La1dde
.La1be0:
	lea rsi, [r15 + r13]
	xor edi, edi
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 96]
	.byte 0x67,0xe8,0xfc,0xf4,0xff,0xff
	test eax, eax
	jne .La1d86
	mov r14, r12
	sub r14, r15
	mov rax, qword ptr [rbp - 96]
	cmp r14, rax
	cmovae r14, rax
	mov rdi, qword ptr [rbp - 56]
	mov rax, rdi
	and rax, 7
	je .La1cb0
	mov ebx, 8
	sub ebx, eax
	cmp ebx, r14d
	cmovae ebx, r14d
	and rdi, -8
	lea rax, [rip + data_7c7590]
	add rdi, qword ptr [rax]
	mov edx, 8
	lea rsi, [rbp - 48]
	.byte 0x67,0xe8,0xd7,0xa0,0xff,0xff
	test eax, eax
	jne .La1d86
	mov rax, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 56]
	mov qword ptr [rbp - 64], rax
	mov ebx, ebx
	test r14d, r14d
	je .La1c95
	mov rax, qword ptr [rbp - 72]
	add rax, r15
	mov ecx, edi
	and ecx, 7
	xor edx, edx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La1c80:
	movzx esi, byte ptr [rax + rdx]
	lea r8d, [rcx + rdx]
	mov byte ptr [rbp + r8 - 64], sil
	inc rdx
	cmp rbx, rdx
	jne .La1c80
.La1c95:
	mov rsi, qword ptr [rbp - 64]
	mov qword ptr [rbp - 48], rsi
	and rdi, -8
	call iommu_write8
	test eax, eax
	je .La1cb2
	jmp .La1d86
	nop
.La1cb0:
	xor ebx, ebx
.La1cb2:
	lea rax, [rbx + 8]
	cmp rax, r14
	jbe .La1cc0
	mov r13, rbx
	jmp .La1d14
.La1cc0:
	lea r12, [rbx + r15]
	add r12, qword ptr [rbp - 72]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La1cd0:
	mov r13, rax
	xor eax, eax
	mov rcx, r12
	xor esi, esi
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.La1ce0:
	movzx edx, byte ptr [rcx]
	shlx rdx, rdx, rax
	or rsi, rdx
	inc rcx
	add rax, 8
	cmp rax, 64
	jne .La1ce0
	add rbx, qword ptr [rbp - 56]
	mov rdi, rbx
	call iommu_write8
	lea rax, [r13 + 8]
	add r12, 8
	mov rbx, r13
	cmp rax, r14
	jbe .La1cd0
.La1d14:
	mov rbx, r14
	sub rbx, r13
	jbe .La1bcc
	lea rax, [rip + data_7c7590]
	mov rdi, qword ptr [rax]
	add rdi, r13
	add rdi, qword ptr [rbp - 56]
	mov edx, 8
	lea rsi, [rbp - 48]
	.byte 0x67,0xe8,0xe0,0x9f,0xff,0xff
	test eax, eax
	jne .La1d86
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rax
	test ebx, ebx
	je .La1bb0
	mov rax, qword ptr [rbp - 72]
	add rax, r15
	add rax, r13
	mov ecx, ebx
	xor edx, edx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La1d70:
	movzx esi, byte ptr [rax + rdx]
	mov byte ptr [rbp + rdx - 64], sil
	inc rdx
	cmp rcx, rdx
	jne .La1d70
	jmp .La1bb0
.La1d86:
	mov eax, 4294967295
	jmp .La1de0
.La1d8d:
	lea rbx, [rip + data_7c7598]
	mov rdi, qword ptr [rbx]
	test rdi, rdi
	je .La1de0
	lea rax, [rip + data_7c7590]
	mov ecx, 4258791424
	add rcx, qword ptr [rax]
	mov qword ptr [rip + iommu_mmio_kaddr], rcx
	sub rdi, -128
	lea rsi, [rip + iommu_cb_base]
	mov edx, 8
	.byte 0x67,0xe8,0x58,0x9f,0xff,0xff
	test eax, eax
	mov eax, 4294967295
	je .La1def
.La1dd1:
	mov qword ptr [rip + iommu_mmio_kaddr], 0
	jmp .La1de0
.La1dde:
	xor eax, eax
.La1de0:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La1def:
	mov eax, 136
	add rax, qword ptr [rbx]
	mov qword ptr [rip + iommu_cb_index], rax
	mov eax, 4294967295
	cmp qword ptr [rip + iommu_cb_base], 0
	jne .La1b99
	jmp .La1dd1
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
	.size kernel_iommu_copyin, . - kernel_iommu_copyin
.endif

.ifndef FROM_C_iommu_write8
	.section .text.iommu_write8,"ax",@progbits
	.globl iommu_write8
	.type iommu_write8,@function
iommu_write8:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov eax, edi
	and eax, -8
	or eax, 5
	mov dword ptr [rbp - 64], eax
	shr rdi, 32
	and edi, 1048575
	or edi, 268435456
	mov dword ptr [rbp - 60], edi
	mov dword ptr [rbp - 56], esi
	shr rsi, 32
	mov dword ptr [rbp - 52], esi
	mov edi, 57352
	add rdi, qword ptr [rip + iommu_mmio_kaddr]
	lea rsi, [rbp - 88]
	mov edx, 8
	.byte 0x67,0xe8,0xac,0x9e,0xff,0xff
	test eax, eax
	jne .La1edb
	mov rsi, qword ptr [rbp - 88]
	lea eax, [rsi + 16]
	and eax, 8191
	mov qword ptr [rbp - 48], rax
	add rsi, qword ptr [rip + iommu_cb_base]
	lea rdi, [rbp - 64]
	mov edx, 16
	.byte 0x67,0xe8,0x92,0x9c,0xff,0xff
	test eax, eax
	jne .La1edb
	mov esi, 57352
	add rsi, qword ptr [rip + iommu_mmio_kaddr]
	lea rdi, [rbp - 48]
	mov edx, 8
	.byte 0x67,0xe8,0x73,0x9c,0xff,0xff
	test eax, eax
	jne .La1edb
	mov rsi, qword ptr [rip + iommu_cb_index]
	lea rdi, [rbp - 48]
	mov edx, 8
	.byte 0x67,0xe8,0x59,0x9c,0xff,0xff
	test eax, eax
	je .La1eef
.La1edb:
	mov eax, 4294967295
.La1ee0:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La1eef:
	mov r15d, 57344
	lea rbx, [rbp - 80]
	lea r12, [rip + kernel_copyout]
	mov r13d, 57352
	lea r14, [rbp - 72]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.La1f10:
	mov rdi, qword ptr [rip + iommu_mmio_kaddr]
	add rdi, r15
	mov edx, 8
	mov rsi, rbx
	call r12
	test eax, eax
	jne .La1edb
	mov rdi, qword ptr [rip + iommu_mmio_kaddr]
	add rdi, r13
	mov edx, 8
	mov rsi, r14
	call r12
	test eax, eax
	jne .La1edb
	mov rcx, qword ptr [rbp - 80]
	xor eax, eax
	cmp rcx, qword ptr [rbp - 72]
	jne .La1f10
	jmp .La1ee0
	.size iommu_write8, . - iommu_write8
.endif

.ifndef FROM_C_kernel_iommu_setlong
	.section .text.kernel_iommu_setlong,"ax",@progbits
	.globl kernel_iommu_setlong
	.type kernel_iommu_setlong,@function
kernel_iommu_setlong:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, rdi
	mov qword ptr [rbp - 8], rsi
	lea rdi, [rbp - 8]
	mov edx, 8
	mov rsi, rax
	call kernel_iommu_copyin
	add rsp, 16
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
	.size kernel_iommu_setlong, . - kernel_iommu_setlong
.endif

.ifndef FROM_C_kernel_iommu_setint
	.section .text.kernel_iommu_setint,"ax",@progbits
	.globl kernel_iommu_setint
	.type kernel_iommu_setint,@function
kernel_iommu_setint:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, rdi
	mov dword ptr [rbp - 4], esi
	lea rdi, [rbp - 4]
	mov edx, 4
	mov rsi, rax
	call kernel_iommu_copyin
	add rsp, 16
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
	.size kernel_iommu_setint, . - kernel_iommu_setint
.endif

.ifndef FROM_C_kernel_iommu_setshort
	.section .text.kernel_iommu_setshort,"ax",@progbits
	.globl kernel_iommu_setshort
	.type kernel_iommu_setshort,@function
kernel_iommu_setshort:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, rdi
	mov word ptr [rbp - 2], si
	lea rdi, [rbp - 2]
	mov edx, 2
	mov rsi, rax
	call kernel_iommu_copyin
	add rsp, 16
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
	.size kernel_iommu_setshort, . - kernel_iommu_setshort
.endif

.ifndef FROM_C_kernel_iommu_setchar
	.section .text.kernel_iommu_setchar,"ax",@progbits
	.globl kernel_iommu_setchar
	.type kernel_iommu_setchar,@function
kernel_iommu_setchar:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, rdi
	mov byte ptr [rbp - 1], sil
	lea rdi, [rbp - 1]
	mov edx, 1
	mov rsi, rax
	call kernel_iommu_copyin
	add rsp, 16
	pop rbp
	ret
	.size kernel_iommu_setchar, . - kernel_iommu_setchar
.endif
