// The exact code of loader/notifications.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Logs a message and shows it as a console notification starting with Leonida.
.ifndef FROM_C_notify_and_log
	.section .text.notify_and_log,"ax",@progbits
	.globl notify_and_log
	.type notify_and_log,@function
notify_and_log:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 3320
	mov r14, rdi
	mov qword ptr [rbp - 216], rsi
	mov qword ptr [rbp - 208], rdx
	mov qword ptr [rbp - 200], rcx
	mov qword ptr [rbp - 192], r8
	mov qword ptr [rbp - 184], r9
	test al, al
	je .L1245b
	vmovaps xmmword ptr [rbp - 176], xmm0
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovaps xmmword ptr [rbp - 144], xmm2
	vmovaps xmmword ptr [rbp - 128], xmm3
	vmovaps xmmword ptr [rbp - 112], xmm4
	vmovaps xmmword ptr [rbp - 96], xmm5
	vmovaps xmmword ptr [rbp - 80], xmm6
	vmovaps xmmword ptr [rbp - 64], xmm7
.L1245b:
	lea rbx, [rbp - 3344]
	mov edx, 3120
	xor esi, esi
	mov rdi, rbx
	call qword ptr [rip + memset_ptr]
	movabs rax, 4206753930927891788
	lea rdx, [rbp - 224]
	lea rcx, [rbp + 16]
	lea rdi, [rbp - 3290]
	mov esi, 3066
	lea r15, [rbp - 3299]
	mov word ptr [rbp - 3291], 32
	mov qword ptr [rbp - 3299], rax
	mov qword ptr [rbp - 32], rdx
	mov qword ptr [rbp - 40], rcx
	movabs rax, 206158430216
	lea rcx, [rbp - 48]
	mov rdx, r14
	mov qword ptr [rbp - 48], rax
	call qword ptr [rip + vsnprintf_ptr]
	mov rdi, r15
	call log_line
	mov edx, 3120
	xor edi, edi
	mov rsi, rbx
	xor ecx, ecx
	call qword ptr [rip + sceKernelSendNotificationRequest_ptr]
	add rsp, 3320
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
	.size notify_and_log, . - notify_and_log
.endif

// Logs a message and shows it as a console notification starting with Leonida.
.ifndef FROM_C_notify_and_log_7efb0
	.section .text.notify_and_log_7efb0,"ax",@progbits
	.globl notify_and_log_7efb0
	.type notify_and_log_7efb0,@function
notify_and_log_7efb0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 3320
	mov r14, rdi
	mov qword ptr [rbp - 216], rsi
	mov qword ptr [rbp - 208], rdx
	mov qword ptr [rbp - 200], rcx
	mov qword ptr [rbp - 192], r8
	mov qword ptr [rbp - 184], r9
	test al, al
	je .L7f01b
	vmovaps xmmword ptr [rbp - 176], xmm0
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovaps xmmword ptr [rbp - 144], xmm2
	vmovaps xmmword ptr [rbp - 128], xmm3
	vmovaps xmmword ptr [rbp - 112], xmm4
	vmovaps xmmword ptr [rbp - 96], xmm5
	vmovaps xmmword ptr [rbp - 80], xmm6
	vmovaps xmmword ptr [rbp - 64], xmm7
.L7f01b:
	lea rbx, [rbp - 3344]
	mov edx, 3120
	xor esi, esi
	mov rdi, rbx
	call qword ptr [rip + memset_ptr]
	movabs rax, 4206753930927891788
	lea rdx, [rbp - 224]
	lea rcx, [rbp + 16]
	lea rdi, [rbp - 3290]
	mov esi, 3066
	lea r15, [rbp - 3299]
	mov word ptr [rbp - 3291], 32
	mov qword ptr [rbp - 3299], rax
	mov qword ptr [rbp - 32], rdx
	mov qword ptr [rbp - 40], rcx
	movabs rax, 206158430216
	lea rcx, [rbp - 48]
	mov rdx, r14
	mov qword ptr [rbp - 48], rax
	call qword ptr [rip + vsnprintf_ptr]
	mov rdi, r15
	call log_line_7ede0
	mov edx, 3120
	xor edi, edi
	mov rsi, rbx
	xor ecx, ecx
	call qword ptr [rip + sceKernelSendNotificationRequest_ptr]
	add rsp, 3320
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
	.size notify_and_log_7efb0, . - notify_and_log_7efb0
.endif
