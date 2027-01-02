// The exact code of loader/log.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Formats a message, prefixes it with the process id and writes it to the kernel log.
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
	je .L4c1
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovaps xmmword ptr [rbp - 192], xmm1
	vmovaps xmmword ptr [rbp - 176], xmm2
	vmovaps xmmword ptr [rbp - 160], xmm3
	vmovaps xmmword ptr [rbp - 144], xmm4
	vmovaps xmmword ptr [rbp - 128], xmm5
	vmovaps xmmword ptr [rbp - 112], xmm6
	vmovaps xmmword ptr [rbp - 96], xmm7
.L4c1:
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
	call qword ptr [rip + libc_vsnprintf]
	mov r14, qword ptr [rip + libc_snprintf]
	lea r15, [rip + do_syscall]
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
	jne .L5d6
	lea rdx, [rip + aPidD]
	lea rdi, [rbp - 80]
	mov esi, 32
	mov ecx, ebx
	xor eax, eax
	call qword ptr [rip + libc_snprintf]
.L5d6:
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

// Writes a plain text line with the process id to the kernel log.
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
	mov r15, qword ptr [rip + libc_snprintf]
	lea r12, [rip + do_syscall]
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
	jne .L69b
	lea rdx, [rip + aPidD]
	lea rdi, [rbp - 64]
	mov esi, 32
	mov ecx, r14d
	xor eax, eax
	call qword ptr [rip + libc_snprintf]
.L69b:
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

// Writes a text plus the current error string to the kernel log.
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
	mov r15, qword ptr [rip + libc_snprintf]
	lea r12, [rip + do_syscall]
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
	jne .L75b
	lea rdx, [rip + aPidD]
	lea rdi, [rbp - 64]
	mov esi, 32
	mov ecx, r14d
	xor eax, eax
	call qword ptr [rip + libc_snprintf]
.L75b:
	mov r14, qword ptr [rip + libc_strerror]
	call qword ptr [rip + libc_error_function]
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

// Resolves snprintf, strerror, vsnprintf and __error.
.ifndef FROM_C_resolve_log_functions
	.section .text.resolve_log_functions,"ax",@progbits
	.globl resolve_log_functions
	.type resolve_log_functions,@function
resolve_log_functions:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdx, [rip + aSnprintf_0]
	mov ebx, 4294967295
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xee,0x23,0x00,0x00
	mov qword ptr [rip + libc_snprintf], rax
	test rax, rax
	je .L880
	lea rdx, [rip + aStrerror_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xc7,0x23,0x00,0x00
	mov qword ptr [rip + libc_strerror], rax
	test rax, rax
	je .L880
	lea rdx, [rip + aVsnprintf_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xa4,0x23,0x00,0x00
	mov qword ptr [rip + libc_vsnprintf], rax
	test rax, rax
	je .L880
	lea rdx, [rip + aError_0]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0x81,0x23,0x00,0x00
	mov qword ptr [rip + libc_error_function], rax
	test rax, rax
	jne .L87e
	lea rdx, [rip + aError_0]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x5e,0x23,0x00,0x00
	mov qword ptr [rip + libc_error_function], rax
	test rax, rax
	je .L880
.L87e:
	xor ebx, ebx
.L880:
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
	.size resolve_log_functions, . - resolve_log_functions
.endif

// Appends a time stamped line to the loader log file.
.ifndef FROM_C_log_line
	.section .text.log_line,"ax",@progbits
	.globl log_line
	.type log_line,@function
log_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 112
	mov rbx, rdi
	lea rdi, [rip + old]
	lea rsi, [rip + aA]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	jne .L12286
	call create_data_folders
	lea rdi, [rip + old]
	lea rsi, [rip + aA]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	jne .L12286
	lea rdi, [rip + aDataLeonidaLoa_0]
	lea rsi, [rip + aA]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L1231d
.L12286:
	xor edi, edi
	mov r14, rax
	call qword ptr [rip + time_ptr]
	lea r15, [rbp - 136]
	lea rdi, [rbp - 40]
	mov qword ptr [rbp - 40], rax
	mov rsi, r15
	.byte 0x67,0xe8,0xa7,0x12,0x06,0x00
	lea r12, [rbp - 80]
	lea rdx, [rip + aYMDHMS]
	mov esi, 32
	mov rcx, r15
	mov rdi, r12
	call qword ptr [rip + strftime_ptr]
	lea rsi, [rip + aSS_1]
	mov rdi, r14
	mov rdx, r12
	mov rcx, rbx
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	.byte 0x67,0xe8,0x74,0xfd,0xfe,0xff
	cmp eax, 335544320
	jb .L1231d
	lea rdi, [rip + old]
	mov esi, 1
	xor eax, eax
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L1231d
	mov edi, eax
	mov ebx, eax
	call qword ptr [rip + fsync_ptr]
	mov edi, ebx
	call qword ptr [rip + close_ptr]
.L1231d:
	add rsp, 112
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
	.size log_line, . - log_line
.endif

// Formats a message and writes it as a loader log line.
.ifndef FROM_C_log_printf
	.section .text.log_printf,"ax",@progbits
	.globl log_printf
	.type log_printf,@function
log_printf:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 712
	mov r10, rdi
	mov qword ptr [rbp - 200], rsi
	mov qword ptr [rbp - 192], rdx
	mov qword ptr [rbp - 184], rcx
	mov qword ptr [rbp - 176], r8
	mov qword ptr [rbp - 168], r9
	test al, al
	je .L12394
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovaps xmmword ptr [rbp - 144], xmm1
	vmovaps xmmword ptr [rbp - 128], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm3
	vmovaps xmmword ptr [rbp - 96], xmm4
	vmovaps xmmword ptr [rbp - 80], xmm5
	vmovaps xmmword ptr [rbp - 64], xmm6
	vmovaps xmmword ptr [rbp - 48], xmm7
.L12394:
	lea rax, [rbp - 208]
	lea rcx, [rbp + 16]
	lea rbx, [rbp - 720]
	mov esi, 512
	mov rdx, r10
	mov qword ptr [rbp - 16], rax
	mov qword ptr [rbp - 24], rcx
	movabs rax, 206158430216
	lea rcx, [rbp - 32]
	mov rdi, rbx
	mov qword ptr [rbp - 32], rax
	call qword ptr [rip + vsnprintf_ptr]
	mov rdi, rbx
	call log_line
	add rsp, 712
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
	.size log_printf, . - log_printf
.endif

// Copies the menu's black box record into a file, keeping the previous one.
.ifndef FROM_C_save_menu_blackbox
	.section .text.save_menu_blackbox,"ax",@progbits
	.globl save_menu_blackbox
	.type save_menu_blackbox,@function
save_menu_blackbox:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1272
	mov eax, 1952
	add rax, qword ptr [rip + menu_mailbox_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L24426
	lea rsi, [rbp - 80]
	mov rdi, rax
	mov edx, 32
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L2451e
	jmp .L24445
.L24426:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 80]
	mov rsi, rax
	mov ecx, 32
	call read_game_memory
	test eax, eax
	jne .L2451e
.L24445:
	mov eax, 1952
	add rax, qword ptr [rip + menu_mailbox_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L2447a
	lea rsi, [rbp - 208]
	mov rdi, rax
	mov edx, 32
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L2451e
	jmp .L2449c
.L2447a:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 208]
	mov rsi, rax
	mov ecx, 32
	call read_game_memory
	test eax, eax
	jne .L2451e
.L2449c:
	vmovdqu ymm0, ymmword ptr [rbp - 80]
	vpxor ymm0, ymm0, ymmword ptr [rbp - 208]
	vptest ymm0, ymm0
	jne .L2451e
	mov eax, 827867714
	mov ecx, dword ptr [rbp - 72]
	xor eax, dword ptr [rbp - 80]
	mov edx, dword ptr [rbp - 68]
	xor ecx, 2048
	xor edx, 64
	or ecx, eax
	mov rax, qword ptr [rbp - 64]
	or edx, ecx
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L2451e
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L24500
	lea rsi, [rbp - 44]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct
	jmp .L2451a
.L24500:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 44]
	mov rsi, rax
	mov ecx, 4
	vzeroupper
	call read_game_memory
.L2451a:
	test eax, eax
	je .L24533
.L2451e:
	add rsp, 1272
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L24533:
	mov edi, dword ptr [rip + menu_blackbox_file]
	test edi, edi
	js .L24566
	mov eax, dword ptr [rbp - 76]
	cmp eax, dword ptr [rip + log_int_443df00]
	jne .L24560
	mov rax, qword ptr [rbp - 64]
	cmp rax, qword ptr [rip + log_long_443df08]
	jne .L24560
	mov ebx, dword ptr [rip + blackbox_saved_at]
	jmp .L245f7
.L24560:
	call qword ptr [rip + close_ptr]
.L24566:
	lea rdi, [rip + aDataLeonidaLog_1]
	lea rsi, [rbp - 1312]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L2459c
	cmp qword ptr [rbp - 1240], 65
	jl .L2459c
	lea rdi, [rip + aDataLeonidaLog_1]
	lea rsi, [rip + aDataLeonidaLog_2]
	call qword ptr [rip + rename_ptr]
.L2459c:
	lea rdi, [rip + aDataLeonidaLog_1]
	mov esi, 1538
	mov edx, 438
	xor eax, eax
	xor ebx, ebx
	call qword ptr [rip + open_ptr]
	mov dword ptr [rip + menu_blackbox_file], eax
	test eax, eax
	js .L2451e
	mov eax, dword ptr [rbp - 76]
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rip + blackbox_saved_at], 0
	mov dword ptr [rip + blackbox_byte_count], 0
	mov dword ptr [rip + blackbox_slow_until], 0
	mov dword ptr [rip + log_int_443df00], eax
	mov qword ptr [rip + log_long_443df08], rcx
.L245f7:
	cmp dword ptr [rbp - 44], ebx
	je .L2451e
	lea rsi, [rbp - 1312]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 1304]
	movabs rax, 2361183241434822607
	shr rdx, 3
	mulx rax, rax, rax
	mov r12d, dword ptr [rbp - 44]
	mov qword ptr [rbp - 112], rax
	mov eax, dword ptr [rip + blackbox_saved_at]
	cmp r12d, eax
	js .L24649
	xor ecx, ecx
	sub eax, 16
	cmovb eax, ecx
	jmp .L2464b
.L24649:
	xor eax, eax
.L2464b:
	mov edx, r12d
	mov rcx, qword ptr [rbp - 1312]
	lea ebx, [r12 - 2048]
	sub edx, eax
	cmp edx, 2049
	cmovb ebx, eax
	mov qword ptr [rbp - 104], rcx
	cmp ebx, r12d
	jne .L247b6
	mov r13d, r12d
.L24678:
	mov r14, qword ptr [rbp - 112]
	lea rsi, [rbp - 96]
	mov edi, 4
	shr r14, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 88]
	movabs rcx, 2361183241434822607
	mov eax, dword ptr [rbp - 96]
	shr rdx, 3
	mulx rbx, rbx, rcx
	sub eax, dword ptr [rbp - 104]
	shr rbx, 4
	sub ebx, r14d
	imul eax, eax, 1000000
	add ebx, eax
	cmp dword ptr [rip + blackbox_slow_until], ebx
	jae .L246c9
	mov dword ptr [rip + blackbox_slow_until], ebx
.L246c9:
	lea rsi, [rbp - 96]
	xor edi, edi
	call qword ptr [rip + clock_gettime_ptr]
	mov rdi, qword ptr [rip + menu_mailbox_address]
	lea rsi, [rbp - 1312]
	mov edx, 1104
	call read_menu_memory
	mov ecx, 0
	test eax, eax
	jne .L246fc
	mov ecx, dword ptr [rbp - 1304]
.L246fc:
	vmovdqa xmm0, xmmword ptr [rip + log_block_ab7300]
	mov eax, dword ptr [rbp - 44]
	movabs rdx, 4835703278458516699
	vpinsrd xmm0, xmm0, dword ptr [rbp - 76], 3
	vmovdqa xmmword ptr [rbp - 176], xmm0
	mov dword ptr [rbp - 160], eax
	mov dword ptr [rbp - 156], ecx
	mov rcx, qword ptr [rbp - 56]
	imul rax, qword ptr [rbp - 96], 1000
	mov qword ptr [rbp - 152], rcx
	mulx rcx, rcx, qword ptr [rbp - 88]
	mov esi, dword ptr [rip + blackbox_byte_count]
	mov edx, dword ptr [rip + blackbox_slow_until]
	mov edi, dword ptr [rip + menu_blackbox_file]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rbp - 144], rcx
	mov dword ptr [rbp - 136], esi
	mov dword ptr [rbp - 132], ebx
	mov dword ptr [rbp - 128], edx
	lea rsi, [rbp - 176]
	mov edx, 64
	xor ecx, ecx
	mov qword ptr [rbp - 124], 0
	mov dword ptr [rbp - 116], 0
	call qword ptr [rip + pwrite_ptr]
	mov eax, dword ptr [rbp - 44]
	mov ecx, eax
	sub ecx, r13d
	add r13d, 16
	cmp ecx, 17
	cmovb r13d, eax
	mov dword ptr [rip + blackbox_saved_at], r13d
	jmp .L2451e
.L247b6:
	mov r13d, r12d
.L247b9:
	mov r15d, ebx
	mov eax, 2048
	sub r12d, ebx
	mov rsi, qword ptr [rbp - 64]
	and r15d, 2047
	sub eax, r15d
	cmp eax, r12d
	cmovb r12d, eax
	shl r15d, 6
	mov r14d, r12d
	add r15, 64
	add rsi, r15
	shl r14d, 6
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L2480a
	mov rdi, rsi
	lea rsi, [rip + blackbox_read_buffer]
	mov edx, r14d
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L2481f
.L2480a:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + blackbox_read_buffer]
	mov ecx, r14d
	call read_game_memory
.L2481f:
	test eax, eax
	jne .L2451e
	mov rdi, qword ptr [rbp - 64]
	lea rsi, [rbp - 48]
	mov edx, 4
	call read_menu_memory
	test eax, eax
	jne .L2451e
	mov eax, dword ptr [rbp - 48]
	xor ecx, ecx
	mov r8d, ebx
	lea rdx, [rip + blackbox_read_buffer]
	mov rsi, r12
	sub eax, ebx
	jmp .L2487f
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L24860:
	cmp r8d, r13d
	cmovns r8d, r13d
	cmp edi, r9d
	cmove r8d, r13d
	mov r13d, r8d
.L24871:
	add rdx, 64
	dec eax
	dec rsi
	mov r8d, edi
	je .L248a2
.L2487f:
	mov r9d, dword ptr [rdx]
	lea edi, [r8 + 1]
	cmp eax, 2049
	jl .L24860
	xor r8d, r8d
	cmp edi, r9d
	mov dword ptr [rdx], 0
	sete r8b
	add ecx, r8d
	jmp .L24871
.L248a2:
	add dword ptr [rip + blackbox_byte_count], ecx
	mov edi, dword ptr [rip + menu_blackbox_file]
	lea rsi, [rip + blackbox_read_buffer]
	mov rdx, r14
	mov rcx, r15
	call qword ptr [rip + pwrite_ptr]
	test rax, rax
	js .L2451e
	add ebx, r12d
	mov r12d, dword ptr [rbp - 44]
	cmp ebx, r12d
	jne .L247b9
	jmp .L24678
	int3
	.size save_menu_blackbox, . - save_menu_blackbox
.endif

// Appends a time stamped line to the television log with size rotation.
.ifndef FROM_C_log_tv_message
	.section .text.log_tv_message,"ax",@progbits
	.globl log_tv_message
	.type log_tv_message,@function
log_tv_message:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 704
	mov rbx, rdi
	test al, al
	je .L27c7c
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovaps xmmword ptr [rbp - 192], xmm1
	vmovaps xmmword ptr [rbp - 176], xmm2
	vmovaps xmmword ptr [rbp - 160], xmm3
	vmovaps xmmword ptr [rbp - 144], xmm4
	vmovaps xmmword ptr [rbp - 128], xmm5
	vmovaps xmmword ptr [rbp - 112], xmm6
	vmovaps xmmword ptr [rbp - 96], xmm7
.L27c7c:
	mov qword ptr [rbp - 248], rsi
	mov qword ptr [rbp - 240], rdx
	mov qword ptr [rbp - 232], rcx
	mov qword ptr [rbp - 224], r8
	mov qword ptr [rbp - 216], r9
	cmp qword ptr [rip + log_data_36bee90], 0
	jne .L27cc2
	lea r14, [rip + log_data_36bee98]
	xor esi, esi
	mov rdi, r14
	call qword ptr [rip + pthread_mutex_init_ptr]
	mov qword ptr [rip + log_data_36bee90], r14
.L27cc2:
	lea rax, [rbp - 256]
	lea rcx, [rbp + 16]
	lea rdi, [rbp - 720]
	mov esi, 400
	mov rdx, rbx
	mov qword ptr [rbp - 32], rax
	mov qword ptr [rbp - 40], rcx
	movabs rax, 206158430216
	lea rcx, [rbp - 48]
	mov qword ptr [rbp - 48], rax
	call qword ptr [rip + vsnprintf_ptr]
	xor edi, edi
	call qword ptr [rip + time_ptr]
	lea rbx, [rbp - 312]
	lea rdi, [rbp - 24]
	mov qword ptr [rbp - 24], rax
	mov rsi, rbx
	.byte 0x67,0xe8,0x34,0xb8,0x04,0x00
	lea rdx, [rip + aYMDHMS]
	lea rdi, [rbp - 80]
	mov esi, 32
	mov rcx, rbx
	call qword ptr [rip + strftime_ptr]
	mov rdi, qword ptr [rip + log_data_36bee90]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rip + aDataLeonidaTvm]
	lea rsi, [rip + aA]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L27dcd
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + ftell_ptr]
	cmp rax, 262145
	jl .L27da7
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	lea rbx, [rip + aDataLeonidaTvm]
	lea rsi, [rip + aDataLeonidaTvm_0]
	mov rdi, rbx
	call qword ptr [rip + rename_ptr]
	lea rsi, [rip + aA]
	mov rdi, rbx
	call qword ptr [rip + fopen_ptr]
	mov rbx, rax
	test rax, rax
	je .L27dcd
.L27da7:
	lea rsi, [rip + aSS_1]
	lea rdx, [rbp - 80]
	lea rcx, [rbp - 720]
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
.L27dcd:
	mov rdi, qword ptr [rip + log_data_36bee90]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	add rsp, 704
	pop rbx
	pop r14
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
	.size log_tv_message, . - log_tv_message
.endif

// Appends the menu's log text to menu.log with size rotation.
.ifndef FROM_C_append_menu_log
	.section .text.append_menu_log,"ax",@progbits
	.globl append_menu_log
	.type append_menu_log,@function
append_menu_log:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rcx, qword ptr [rip + stream]
	mov rbx, rsi
	mov r14, rdi
	test rcx, rcx
	je .L34e25
	mov rax, qword ptr [rip + menu_log_length]
	jmp .L34e74
.L34e25:
	lea rdi, [rip + aDataLeonidaLog_3]
	lea rsi, [rip + aA]
	call qword ptr [rip + fopen_ptr]
	mov qword ptr [rip + stream], rax
	test rax, rax
	je .L34ee6
	mov rdi, rax
	xor esi, esi
	mov edx, 2
	call qword ptr [rip + fseek_ptr]
	mov rdi, qword ptr [rip + stream]
	call qword ptr [rip + ftell_ptr]
	mov rcx, qword ptr [rip + stream]
	mov qword ptr [rip + menu_log_length], rax
.L34e74:
	add rax, rbx
	cmp rax, 262145
	jl .L34ec9
	mov rdi, rcx
	call qword ptr [rip + fclose_ptr]
	lea r15, [rip + aDataLeonidaLog_3]
	lea rsi, [rip + aDataLeonidaLog_4]
	mov rdi, r15
	call qword ptr [rip + rename_ptr]
	lea rsi, [rip + aA]
	mov rdi, r15
	call qword ptr [rip + fopen_ptr]
	mov qword ptr [rip + stream], rax
	test rax, rax
	je .L34ee6
	mov rcx, rax
	mov qword ptr [rip + menu_log_length], 0
.L34ec9:
	mov esi, 1
	mov rdi, r14
	mov rdx, rbx
	call qword ptr [rip + fwrite_ptr]
	cmp rax, rbx
	jne .L34ee6
	add qword ptr [rip + menu_log_length], rbx
.L34ee6:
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
	int3
	int3
	int3
	int3
	.size append_menu_log, . - append_menu_log
.endif

// Appends a time stamped line to the loader log file.
.ifndef FROM_C_log_line_7ede0
	.section .text.log_line_7ede0,"ax",@progbits
	.globl log_line_7ede0
	.type log_line_7ede0,@function
log_line_7ede0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 112
	mov rbx, rdi
	lea rdi, [rip + old]
	lea rsi, [rip + aA]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	jne .L7ee46
	call create_data_folders_92cf0
	lea rdi, [rip + old]
	lea rsi, [rip + aA]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	jne .L7ee46
	lea rdi, [rip + aDataLeonidaLoa_0]
	lea rsi, [rip + aA]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L7eedd
.L7ee46:
	xor edi, edi
	mov r14, rax
	call qword ptr [rip + time_ptr]
	lea r15, [rbp - 136]
	lea rdi, [rbp - 40]
	mov qword ptr [rbp - 40], rax
	mov rsi, r15
	.byte 0x67,0xe8,0xe7,0x46,0xff,0xff
	lea r12, [rbp - 80]
	lea rdx, [rip + aYMDHMS]
	mov esi, 32
	mov rcx, r15
	mov rdi, r12
	call qword ptr [rip + strftime_ptr]
	lea rsi, [rip + aSS_1]
	mov rdi, r14
	mov rdx, r12
	mov rcx, rbx
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	.byte 0x67,0xe8,0xb4,0x31,0xf8,0xff
	cmp eax, 335544320
	jb .L7eedd
	lea rdi, [rip + old]
	mov esi, 1
	xor eax, eax
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L7eedd
	mov edi, eax
	mov ebx, eax
	call qword ptr [rip + fsync_ptr]
	mov edi, ebx
	call qword ptr [rip + close_ptr]
.L7eedd:
	add rsp, 112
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
	.size log_line_7ede0, . - log_line_7ede0
.endif

// Formats a message and writes it as a loader log line.
.ifndef FROM_C_log_printf_7eef0
	.section .text.log_printf_7eef0,"ax",@progbits
	.globl log_printf_7eef0
	.type log_printf_7eef0,@function
log_printf_7eef0:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 712
	mov r10, rdi
	mov qword ptr [rbp - 200], rsi
	mov qword ptr [rbp - 192], rdx
	mov qword ptr [rbp - 184], rcx
	mov qword ptr [rbp - 176], r8
	mov qword ptr [rbp - 168], r9
	test al, al
	je .L7ef54
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovaps xmmword ptr [rbp - 144], xmm1
	vmovaps xmmword ptr [rbp - 128], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm3
	vmovaps xmmword ptr [rbp - 96], xmm4
	vmovaps xmmword ptr [rbp - 80], xmm5
	vmovaps xmmword ptr [rbp - 64], xmm6
	vmovaps xmmword ptr [rbp - 48], xmm7
.L7ef54:
	lea rax, [rbp - 208]
	lea rcx, [rbp + 16]
	lea rbx, [rbp - 720]
	mov esi, 512
	mov rdx, r10
	mov qword ptr [rbp - 16], rax
	mov qword ptr [rbp - 24], rcx
	movabs rax, 206158430216
	lea rcx, [rbp - 32]
	mov rdi, rbx
	mov qword ptr [rbp - 32], rax
	call qword ptr [rip + vsnprintf_ptr]
	mov rdi, rbx
	call log_line_7ede0
	add rsp, 712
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
	.size log_printf_7eef0, . - log_printf_7eef0
.endif

// Copies the menu's black box record into a file, keeping the previous one.
.ifndef FROM_C_save_menu_blackbox_90fa0
	.section .text.save_menu_blackbox_90fa0,"ax",@progbits
	.globl save_menu_blackbox_90fa0
	.type save_menu_blackbox_90fa0,@function
save_menu_blackbox_90fa0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1272
	mov eax, 1952
	add rax, qword ptr [rip + menu_mailbox_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L90fe6
	lea rsi, [rbp - 80]
	mov rdi, rax
	mov edx, 32
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L910de
	jmp .L91005
.L90fe6:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 80]
	mov rsi, rax
	mov ecx, 32
	call read_game_memory_81670
	test eax, eax
	jne .L910de
.L91005:
	mov eax, 1952
	add rax, qword ptr [rip + menu_mailbox_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L9103a
	lea rsi, [rbp - 208]
	mov rdi, rax
	mov edx, 32
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L910de
	jmp .L9105c
.L9103a:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 208]
	mov rsi, rax
	mov ecx, 32
	call read_game_memory_81670
	test eax, eax
	jne .L910de
.L9105c:
	vmovdqu ymm0, ymmword ptr [rbp - 80]
	vpxor ymm0, ymm0, ymmword ptr [rbp - 208]
	vptest ymm0, ymm0
	jne .L910de
	mov eax, 827867714
	mov ecx, dword ptr [rbp - 72]
	xor eax, dword ptr [rbp - 80]
	mov edx, dword ptr [rbp - 68]
	xor ecx, 2048
	xor edx, 64
	or ecx, eax
	mov rax, qword ptr [rbp - 64]
	or edx, ecx
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L910de
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L910c0
	lea rsi, [rbp - 44]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct_944a0
	jmp .L910da
.L910c0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 44]
	mov rsi, rax
	mov ecx, 4
	vzeroupper
	call read_game_memory_81670
.L910da:
	test eax, eax
	je .L910f3
.L910de:
	add rsp, 1272
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L910f3:
	mov edi, dword ptr [rip + menu_blackbox_file_v1003]
	test edi, edi
	js .L91126
	mov eax, dword ptr [rbp - 76]
	cmp eax, dword ptr [rip + log_int_5214420]
	jne .L91120
	mov rax, qword ptr [rbp - 64]
	cmp rax, qword ptr [rip + log_long_5214428]
	jne .L91120
	mov ebx, dword ptr [rip + blackbox_saved_at_v1003]
	jmp .L911b7
.L91120:
	call qword ptr [rip + close_ptr]
.L91126:
	lea rdi, [rip + aDataLeonidaLog_1]
	lea rsi, [rbp - 1312]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L9115c
	cmp qword ptr [rbp - 1240], 65
	jl .L9115c
	lea rdi, [rip + aDataLeonidaLog_1]
	lea rsi, [rip + aDataLeonidaLog_2]
	call qword ptr [rip + rename_ptr]
.L9115c:
	lea rdi, [rip + aDataLeonidaLog_1]
	mov esi, 1538
	mov edx, 438
	xor eax, eax
	xor ebx, ebx
	call qword ptr [rip + open_ptr]
	mov dword ptr [rip + menu_blackbox_file_v1003], eax
	test eax, eax
	js .L910de
	mov eax, dword ptr [rbp - 76]
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rip + blackbox_saved_at_v1003], 0
	mov dword ptr [rip + blackbox_byte_count_v1003], 0
	mov dword ptr [rip + blackbox_slow_until_v1003], 0
	mov dword ptr [rip + log_int_5214420], eax
	mov qword ptr [rip + log_long_5214428], rcx
.L911b7:
	cmp dword ptr [rbp - 44], ebx
	je .L910de
	lea rsi, [rbp - 1312]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 1304]
	movabs rax, 2361183241434822607
	shr rdx, 3
	mulx rax, rax, rax
	mov r12d, dword ptr [rbp - 44]
	mov qword ptr [rbp - 112], rax
	mov eax, dword ptr [rip + blackbox_saved_at_v1003]
	cmp r12d, eax
	js .L91209
	xor ecx, ecx
	sub eax, 16
	cmovb eax, ecx
	jmp .L9120b
.L91209:
	xor eax, eax
.L9120b:
	mov edx, r12d
	mov rcx, qword ptr [rbp - 1312]
	lea ebx, [r12 - 2048]
	sub edx, eax
	cmp edx, 2049
	cmovb ebx, eax
	mov qword ptr [rbp - 104], rcx
	cmp ebx, r12d
	jne .L91376
	mov r13d, r12d
.L91238:
	mov r14, qword ptr [rbp - 112]
	lea rsi, [rbp - 96]
	mov edi, 4
	shr r14, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 88]
	movabs rcx, 2361183241434822607
	mov eax, dword ptr [rbp - 96]
	shr rdx, 3
	mulx rbx, rbx, rcx
	sub eax, dword ptr [rbp - 104]
	shr rbx, 4
	sub ebx, r14d
	imul eax, eax, 1000000
	add ebx, eax
	cmp dword ptr [rip + blackbox_slow_until_v1003], ebx
	jae .L91289
	mov dword ptr [rip + blackbox_slow_until_v1003], ebx
.L91289:
	lea rsi, [rbp - 96]
	xor edi, edi
	call qword ptr [rip + clock_gettime_ptr]
	mov rdi, qword ptr [rip + menu_mailbox_address_v1003]
	lea rsi, [rbp - 1312]
	mov edx, 1104
	call read_menu_memory_908c0
	mov ecx, 0
	test eax, eax
	jne .L912bc
	mov ecx, dword ptr [rbp - 1304]
.L912bc:
	vmovdqa xmm0, xmmword ptr [rip + log_block_ab7300]
	mov eax, dword ptr [rbp - 44]
	movabs rdx, 4835703278458516699
	vpinsrd xmm0, xmm0, dword ptr [rbp - 76], 3
	vmovdqa xmmword ptr [rbp - 176], xmm0
	mov dword ptr [rbp - 160], eax
	mov dword ptr [rbp - 156], ecx
	mov rcx, qword ptr [rbp - 56]
	imul rax, qword ptr [rbp - 96], 1000
	mov qword ptr [rbp - 152], rcx
	mulx rcx, rcx, qword ptr [rbp - 88]
	mov esi, dword ptr [rip + blackbox_byte_count_v1003]
	mov edx, dword ptr [rip + blackbox_slow_until_v1003]
	mov edi, dword ptr [rip + menu_blackbox_file_v1003]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rbp - 144], rcx
	mov dword ptr [rbp - 136], esi
	mov dword ptr [rbp - 132], ebx
	mov dword ptr [rbp - 128], edx
	lea rsi, [rbp - 176]
	mov edx, 64
	xor ecx, ecx
	mov qword ptr [rbp - 124], 0
	mov dword ptr [rbp - 116], 0
	call qword ptr [rip + pwrite_ptr]
	mov eax, dword ptr [rbp - 44]
	mov ecx, eax
	sub ecx, r13d
	add r13d, 16
	cmp ecx, 17
	cmovb r13d, eax
	mov dword ptr [rip + blackbox_saved_at_v1003], r13d
	jmp .L910de
.L91376:
	mov r13d, r12d
.L91379:
	mov r15d, ebx
	mov eax, 2048
	sub r12d, ebx
	mov rsi, qword ptr [rbp - 64]
	and r15d, 2047
	sub eax, r15d
	cmp eax, r12d
	cmovb r12d, eax
	shl r15d, 6
	mov r14d, r12d
	add r15, 64
	add rsi, r15
	shl r14d, 6
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L913ca
	mov rdi, rsi
	lea rsi, [rip + blackbox_read_buffer_v1003]
	mov edx, r14d
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L913df
.L913ca:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + blackbox_read_buffer_v1003]
	mov ecx, r14d
	call read_game_memory_81670
.L913df:
	test eax, eax
	jne .L910de
	mov rdi, qword ptr [rbp - 64]
	lea rsi, [rbp - 48]
	mov edx, 4
	call read_menu_memory_908c0
	test eax, eax
	jne .L910de
	mov eax, dword ptr [rbp - 48]
	xor ecx, ecx
	mov r8d, ebx
	lea rdx, [rip + blackbox_read_buffer_v1003]
	mov rsi, r12
	sub eax, ebx
	jmp .L9143f
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L91420:
	cmp r8d, r13d
	cmovns r8d, r13d
	cmp edi, r9d
	cmove r8d, r13d
	mov r13d, r8d
.L91431:
	add rdx, 64
	dec eax
	dec rsi
	mov r8d, edi
	je .L91462
.L9143f:
	mov r9d, dword ptr [rdx]
	lea edi, [r8 + 1]
	cmp eax, 2049
	jl .L91420
	xor r8d, r8d
	cmp edi, r9d
	mov dword ptr [rdx], 0
	sete r8b
	add ecx, r8d
	jmp .L91431
.L91462:
	add dword ptr [rip + blackbox_byte_count_v1003], ecx
	mov edi, dword ptr [rip + menu_blackbox_file_v1003]
	lea rsi, [rip + blackbox_read_buffer_v1003]
	mov rdx, r14
	mov rcx, r15
	call qword ptr [rip + pwrite_ptr]
	test rax, rax
	js .L910de
	add ebx, r12d
	mov r12d, dword ptr [rbp - 44]
	cmp ebx, r12d
	jne .L91379
	jmp .L91238
	int3
	.size save_menu_blackbox_90fa0, . - save_menu_blackbox_90fa0
.endif

// Appends a time stamped line to the television log with size rotation.
.ifndef FROM_C_log_tv_message_947f0
	.section .text.log_tv_message_947f0,"ax",@progbits
	.globl log_tv_message_947f0
	.type log_tv_message_947f0,@function
log_tv_message_947f0:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 704
	mov rbx, rdi
	test al, al
	je .L9483c
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovaps xmmword ptr [rbp - 192], xmm1
	vmovaps xmmword ptr [rbp - 176], xmm2
	vmovaps xmmword ptr [rbp - 160], xmm3
	vmovaps xmmword ptr [rbp - 144], xmm4
	vmovaps xmmword ptr [rbp - 128], xmm5
	vmovaps xmmword ptr [rbp - 112], xmm6
	vmovaps xmmword ptr [rbp - 96], xmm7
.L9483c:
	mov qword ptr [rbp - 248], rsi
	mov qword ptr [rbp - 240], rdx
	mov qword ptr [rbp - 232], rcx
	mov qword ptr [rbp - 224], r8
	mov qword ptr [rbp - 216], r9
	cmp qword ptr [rip + log_data_44953b0], 0
	jne .L94882
	lea r14, [rip + log_data_44953b8]
	xor esi, esi
	mov rdi, r14
	call qword ptr [rip + pthread_mutex_init_ptr]
	mov qword ptr [rip + log_data_44953b0], r14
.L94882:
	lea rax, [rbp - 256]
	lea rcx, [rbp + 16]
	lea rdi, [rbp - 720]
	mov esi, 400
	mov rdx, rbx
	mov qword ptr [rbp - 32], rax
	mov qword ptr [rbp - 40], rcx
	movabs rax, 206158430216
	lea rcx, [rbp - 48]
	mov qword ptr [rbp - 48], rax
	call qword ptr [rip + vsnprintf_ptr]
	xor edi, edi
	call qword ptr [rip + time_ptr]
	lea rbx, [rbp - 312]
	lea rdi, [rbp - 24]
	mov qword ptr [rbp - 24], rax
	mov rsi, rbx
	.byte 0x67,0xe8,0x74,0xec,0xfd,0xff
	lea rdx, [rip + aYMDHMS]
	lea rdi, [rbp - 80]
	mov esi, 32
	mov rcx, rbx
	call qword ptr [rip + strftime_ptr]
	mov rdi, qword ptr [rip + log_data_44953b0]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rip + aDataLeonidaTvm]
	lea rsi, [rip + aA]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L9498d
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + ftell_ptr]
	cmp rax, 262145
	jl .L94967
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	lea rbx, [rip + aDataLeonidaTvm]
	lea rsi, [rip + aDataLeonidaTvm_0]
	mov rdi, rbx
	call qword ptr [rip + rename_ptr]
	lea rsi, [rip + aA]
	mov rdi, rbx
	call qword ptr [rip + fopen_ptr]
	mov rbx, rax
	test rax, rax
	je .L9498d
.L94967:
	lea rsi, [rip + aSS_1]
	lea rdx, [rbp - 80]
	lea rcx, [rbp - 720]
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
.L9498d:
	mov rdi, qword ptr [rip + log_data_44953b0]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	add rsp, 704
	pop rbx
	pop r14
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
	.size log_tv_message_947f0, . - log_tv_message_947f0
.endif

// Appends the menu's log text to menu.log with size rotation.
.ifndef FROM_C_append_menu_log_a19c0
	.section .text.append_menu_log_a19c0,"ax",@progbits
	.globl append_menu_log_a19c0
	.type append_menu_log_a19c0,@function
append_menu_log_a19c0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rcx, qword ptr [rip + long_447af60]
	mov rbx, rsi
	mov r14, rdi
	test rcx, rcx
	je .La19e5
	mov rax, qword ptr [rip + menu_log_length_v1003]
	jmp .La1a34
.La19e5:
	lea rdi, [rip + aDataLeonidaLog_3]
	lea rsi, [rip + aA]
	call qword ptr [rip + fopen_ptr]
	mov qword ptr [rip + long_447af60], rax
	test rax, rax
	je .La1aa6
	mov rdi, rax
	xor esi, esi
	mov edx, 2
	call qword ptr [rip + fseek_ptr]
	mov rdi, qword ptr [rip + long_447af60]
	call qword ptr [rip + ftell_ptr]
	mov rcx, qword ptr [rip + long_447af60]
	mov qword ptr [rip + menu_log_length_v1003], rax
.La1a34:
	add rax, rbx
	cmp rax, 262145
	jl .La1a89
	mov rdi, rcx
	call qword ptr [rip + fclose_ptr]
	lea r15, [rip + aDataLeonidaLog_3]
	lea rsi, [rip + aDataLeonidaLog_4]
	mov rdi, r15
	call qword ptr [rip + rename_ptr]
	lea rsi, [rip + aA]
	mov rdi, r15
	call qword ptr [rip + fopen_ptr]
	mov qword ptr [rip + long_447af60], rax
	test rax, rax
	je .La1aa6
	mov rcx, rax
	mov qword ptr [rip + menu_log_length_v1003], 0
.La1a89:
	mov esi, 1
	mov rdi, r14
	mov rdx, rbx
	call qword ptr [rip + fwrite_ptr]
	cmp rax, rbx
	jne .La1aa6
	add qword ptr [rip + menu_log_length_v1003], rbx
.La1aa6:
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
	int3
	int3
	int3
	int3
	.size append_menu_log_a19c0, . - append_menu_log_a19c0
.endif

// Appends a timestamped line to airplay_rx.log.
.ifndef FROM_C_write_airplay_log
	.section .text.write_airplay_log,"ax",@progbits
	.globl write_airplay_log
	.type write_airplay_log,@function
write_airplay_log:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 112
	mov rbx, rdi
	lea rdi, [rip + aDataLeonidaAir]
	lea rsi, [rip + aA]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .Lef3eb
	xor edi, edi
	mov r14, rax
	call qword ptr [rip + time_ptr]
	lea r15, [rbp - 136]
	lea rdi, [rbp - 40]
	mov qword ptr [rbp - 40], rax
	mov rsi, r15
	.byte 0x67,0xe8,0xa2,0x41,0xf8,0xff
	lea r12, [rbp - 80]
	lea rdx, [rip + aYMDHMS]
	mov esi, 32
	mov rcx, r15
	mov rdi, r12
	call qword ptr [rip + strftime_ptr]
	lea rsi, [rip + aSS_1]
	mov rdi, r14
	mov rdx, r12
	mov rcx, rbx
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
.Lef3eb:
	add rsp, 112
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
	.size write_airplay_log, . - write_airplay_log
.endif

// Formats a line and writes it to the AirPlay log.
.ifndef FROM_C_write_airplay_logf
	.section .text.write_airplay_logf,"ax",@progbits
	.globl write_airplay_logf
	.type write_airplay_logf,@function
write_airplay_logf:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 712
	mov r10, rdi
	mov qword ptr [rbp - 200], rsi
	mov qword ptr [rbp - 192], rdx
	mov qword ptr [rbp - 184], rcx
	mov qword ptr [rbp - 176], r8
	mov qword ptr [rbp - 168], r9
	test al, al
	je .Lef464
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovaps xmmword ptr [rbp - 144], xmm1
	vmovaps xmmword ptr [rbp - 128], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm3
	vmovaps xmmword ptr [rbp - 96], xmm4
	vmovaps xmmword ptr [rbp - 80], xmm5
	vmovaps xmmword ptr [rbp - 64], xmm6
	vmovaps xmmword ptr [rbp - 48], xmm7
.Lef464:
	lea rax, [rbp - 208]
	lea rcx, [rbp + 16]
	lea rbx, [rbp - 720]
	mov esi, 512
	mov rdx, r10
	mov qword ptr [rbp - 16], rax
	mov qword ptr [rbp - 24], rcx
	movabs rax, 206158430216
	lea rcx, [rbp - 32]
	mov rdi, rbx
	mov qword ptr [rbp - 32], rax
	call qword ptr [rip + vsnprintf_ptr]
	mov rdi, rbx
	call write_airplay_log
	add rsp, 712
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
	.size write_airplay_logf, . - write_airplay_logf
.endif

// Formats a message and passes it to the receiver's log callback.
.ifndef FROM_C_log_airplay_receiver
	.section .text.log_airplay_receiver,"ax",@progbits
	.globl log_airplay_receiver
	.type log_airplay_receiver,@function
log_airplay_receiver:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 808
	test al, al
	je .Lf557e
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovaps xmmword ptr [rbp - 144], xmm1
	vmovaps xmmword ptr [rbp - 128], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm3
	vmovaps xmmword ptr [rbp - 96], xmm4
	vmovaps xmmword ptr [rbp - 80], xmm5
	vmovaps xmmword ptr [rbp - 64], xmm6
	vmovaps xmmword ptr [rbp - 48], xmm7
.Lf557e:
	mov qword ptr [rbp - 200], rsi
	mov qword ptr [rbp - 192], rdx
	mov qword ptr [rbp - 184], rcx
	mov qword ptr [rbp - 176], r8
	mov qword ptr [rbp - 168], r9
	cmp qword ptr [rip + data_54a1618], 0
	je .Lf55f4
	mov r10, rdi
	lea rax, [rbp - 208]
	lea rcx, [rbp + 16]
	lea rbx, [rbp - 816]
	mov esi, 600
	mov qword ptr [rbp - 16], rax
	mov qword ptr [rbp - 24], rcx
	movabs rax, 206158430216
	lea rcx, [rbp - 32]
	mov rdi, rbx
	mov rdx, r10
	mov qword ptr [rbp - 32], rax
	call qword ptr [rip + vsnprintf_ptr]
	mov rdi, rbx
	call qword ptr [rip + data_54a1618]
.Lf55f4:
	add rsp, 808
	pop rbx
	pop rbp
	ret
	int3
	int3
	.size log_airplay_receiver, . - log_airplay_receiver
.endif

// Formats a message and passes it to the responder's log callback.
.ifndef FROM_C_log_mdns
	.section .text.log_mdns,"ax",@progbits
	.globl log_mdns
	.type log_mdns,@function
log_mdns:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 504
	test al, al
	je .Lf941e
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovaps xmmword ptr [rbp - 144], xmm1
	vmovaps xmmword ptr [rbp - 128], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm3
	vmovaps xmmword ptr [rbp - 96], xmm4
	vmovaps xmmword ptr [rbp - 80], xmm5
	vmovaps xmmword ptr [rbp - 64], xmm6
	vmovaps xmmword ptr [rbp - 48], xmm7
.Lf941e:
	mov qword ptr [rbp - 200], rsi
	mov qword ptr [rbp - 192], rdx
	mov qword ptr [rbp - 184], rcx
	mov qword ptr [rbp - 176], r8
	mov qword ptr [rbp - 168], r9
	cmp qword ptr [rip + mdns_log_function], 0
	je .Lf9494
	mov r10, rdi
	lea rax, [rbp - 208]
	lea rcx, [rbp + 16]
	lea rbx, [rbp - 512]
	mov esi, 300
	mov qword ptr [rbp - 16], rax
	mov qword ptr [rbp - 24], rcx
	movabs rax, 206158430216
	lea rcx, [rbp - 32]
	mov rdi, rbx
	mov rdx, r10
	mov qword ptr [rbp - 32], rax
	call qword ptr [rip + vsnprintf_ptr]
	mov rdi, rbx
	call qword ptr [rip + mdns_log_function]
.Lf9494:
	add rsp, 504
	pop rbx
	pop rbp
	ret
	int3
	int3
	.size log_mdns, . - log_mdns
.endif

// FFmpeg log callback that records a limited number of errors.
.ifndef FROM_C_log_ffmpeg_message
	.section .text.log_ffmpeg_message,"ax",@progbits
	.globl log_ffmpeg_message
	.type log_ffmpeg_message,@function
log_ffmpeg_message:
	cmp esi, 24
	jg .L130c20
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 248
	lea r15, [rip + ffmpeg_log_function]
	cmp qword ptr [r15], 0
	je .L130c13
	cmp dword ptr [rip + log_int_54b1710], 79
	jg .L130c13
	lea rbx, [rbp - 272]
	mov r14d, esi
	mov esi, 240
	mov rdi, rbx
	call qword ptr [rip + vsnprintf_ptr]
	lea rsi, [rip + text_a9ccba]
	mov rdi, rbx
	call qword ptr [rip + strcspn_ptr]
	inc dword ptr [rip + log_int_54b1710]
	mov byte ptr [rbp + rax - 272], 0
	lea rdi, [rip + aDecFfmpegDS]
	mov esi, r14d
	mov rdx, rbx
	xor eax, eax
	call qword ptr [r15]
.L130c13:
	add rsp, 248
	pop rbx
	pop r14
	pop r15
	pop rbp
.L130c20:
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
	.size log_ffmpeg_message, . - log_ffmpeg_message
.endif
