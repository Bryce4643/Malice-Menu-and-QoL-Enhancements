// The exact code of goodloader/messages.c, function by function. Assembled, it is byte for byte what the original has.
	.include "goodloader/names.inc"
	.intel_syntax noprefix

.ifndef FROM_C_notice
	.section .text.notice,"ax",@progbits
	.globl notice
	.type notice,@function
notice:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 3320
	mov r15, rdi
	mov qword ptr [rbp - 216], rsi
	mov qword ptr [rbp - 208], rdx
	mov qword ptr [rbp - 200], rcx
	mov qword ptr [rbp - 192], r8
	mov qword ptr [rbp - 184], r9
	test al, al
	je .L3a8ab
	vmovaps xmmword ptr [rbp - 176], xmm0
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovaps xmmword ptr [rbp - 144], xmm2
	vmovaps xmmword ptr [rbp - 128], xmm3
	vmovaps xmmword ptr [rbp - 112], xmm4
	vmovaps xmmword ptr [rbp - 96], xmm5
	vmovaps xmmword ptr [rbp - 80], xmm6
	vmovaps xmmword ptr [rbp - 64], xmm7
.L3a8ab:
	lea r14, [rbp - 3344]
	mov edx, 3120
	xor esi, esi
	mov rdi, r14
	call qword ptr [rip + memset_ptr]
	movabs rax, 7233184850426949447
	movabs rcx, 9071462256501103
	movabs rdx, 206158430216
	lea rdi, [rbp - 3287]
	mov esi, 3063
	lea rbx, [rbp - 3299]
	mov qword ptr [rbp - 3299], rax
	mov qword ptr [rbp - 3294], rcx
	lea rcx, [rbp + 16]
	mov qword ptr [rbp - 48], rdx
	lea rax, [rbp - 224]
	mov rdx, r15
	mov qword ptr [rbp - 40], rcx
	lea rcx, [rbp - 48]
	mov qword ptr [rbp - 32], rax
	call qword ptr [rip + vsnprintf_ptr]
	mov edx, 3120
	xor edi, edi
	mov rsi, r14
	xor ecx, ecx
	call qword ptr [rip + sceKernelSendNotificationRequest_ptr]
	mov rdi, rbx
	mov esi, 10
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L3a973
	mov r14, qword ptr [rip + strchr_ptr]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3a960:
	mov rdi, rax
	mov esi, 10
	mov byte ptr [rax], 32
	call r14
	test rax, rax
	jne .L3a960
.L3a973:
	lea rdi, [rip + aNoticeS]
	mov rsi, rbx
	xor eax, eax
	call say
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
	int3
	int3
	int3
	.size notice, . - notice
.endif

.ifndef FROM_C_say
	.section .text.say,"ax",@progbits
	.globl say
	.type say,@function
say:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov rbx, rdi
	mov qword ptr [rbp - 248], rsi
	mov qword ptr [rbp - 240], rdx
	mov qword ptr [rbp - 232], rcx
	mov qword ptr [rbp - 224], r8
	mov qword ptr [rbp - 216], r9
	test al, al
	je .L3aa15
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovaps xmmword ptr [rbp - 192], xmm1
	vmovaps xmmword ptr [rbp - 176], xmm2
	vmovaps xmmword ptr [rbp - 160], xmm3
	vmovaps xmmword ptr [rbp - 144], xmm4
	vmovaps xmmword ptr [rbp - 128], xmm5
	vmovaps xmmword ptr [rbp - 112], xmm6
	vmovaps xmmword ptr [rbp - 96], xmm7
.L3aa15:
	lea rdi, [rip + g_say_lock]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	movabs rax, 206158430216
	lea rdx, [rbp + 16]
	lea rcx, [rbp - 256]
	lea r14, [rip + say_part]
	mov esi, 1400
	mov qword ptr [rbp - 80], rax
	mov rax, qword ptr [rip + say_used]
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 64], rcx
	lea rcx, [rbp - 80]
	mov rdx, rbx
	lea rdi, [r14 + rax]
	sub rsi, rax
	call qword ptr [rip + vsnprintf_ptr]
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	mov qword ptr [rip + say_used], rax
	cmp rax, 1399
	jne .L3aa89
	mov byte ptr [rip + byte_672e26], 10
.L3aa89:
	lea rbx, [rip + say_part]
	mov esi, 10
	mov rdi, rbx
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L3ab7d
	mov r14, qword ptr [rip + memmove_ptr]
	mov r15, qword ptr [rip + strchr_ptr]
	mov r12, rax
	lea r13, [rip + data_d2228]
	nop
.L3aac0:
	lea rdi, [rbp - 56]
	xor esi, esi
	mov byte ptr [r12], 0
	call qword ptr [rip + gettimeofday_ptr]
	movabs rax, 2361183241434822607
	imul rcx, qword ptr [rbp - 56], 1000
	mov rsi, r13
	imul qword ptr [rbp - 48]
	mov rdi, rdx
	sar rdx, 7
	shr rdi, 63
	add rdi, rdx
	xor edx, edx
	add rdi, rcx
	mov rcx, rbx
	call say_line
	mov rcx, qword ptr [rip + say_used]
	inc r12
	mov rax, rbx
	mov rdi, rbx
	sub rax, r12
	mov rsi, r12
	lea rdx, [rcx + rax]
	mov qword ptr [rip + say_used], rdx
	lea rdx, [rcx + rax + 1]
	call r14
	mov rdi, rbx
	mov esi, 10
	call r15
	mov r12, rax
	test rax, rax
	jne .L3aac0
	lea rbx, [rip + g_say_lock]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rip + g_say_all]
	mov esi, 1
	call say_write
	lea rdi, [rip + data_672e38]
	xor esi, esi
	call say_write
.L3ab7d:
	lea rdi, [rip + g_say_lock]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	add rsp, 216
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
	.size say, . - say
.endif

.ifndef FROM_C_print_log
	.section .text.print_log,"ax",@progbits
	.globl print_log
	.type print_log,@function
print_log:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 600
	mov esi, 144
	add rsi, qword ptr [rip + base_glob]
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbp - 80]
	mov ecx, 16
	mov ebx, edi
	vmovaps xmmword ptr [rbp - 80], xmm0
	.byte 0x67,0xe8,0xf6,0x57,0x06,0x00
	test eax, eax
	je .L3b497
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L3b700
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x25,0x18,0x06,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L3b700
	mov edi, ebx
	.byte 0x67,0xe8,0xfd,0x18,0x06,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0xce,0x19,0x06,0x00
	jmp .L3b700
.L3b497:
	mov rax, qword ptr [rbp - 72]
	mov r14, qword ptr [rip + g_log_seen]
	mov rdx, rax
	sub rdx, r14
	jbe .L3b700
	cmp rdx, 32769
	jb .L3b4e0
	add rdx, -32768
	lea rsi, [rip + aLluLettersOfTh]
	xor edi, edi
	xor eax, eax
	call say_for
	mov rax, qword ptr [rbp - 72]
	lea r14, [rax - 32768]
	mov qword ptr [rip + g_log_seen], r14
.L3b4e0:
	cmp r14, rax
	jae .L3b6c8
	lea r15, [rip + g_say_lock]
	lea r13, [rip + say_ring_line]
	mov dword ptr [rbp - 52], ebx
	jmp .L3b52e
	.byte 0x0f,0x1f,0x40,0x00
.L3b500:
	lea r15, [rip + g_say_lock]
	mov rdi, r15
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	add r14, qword ptr [rip + g_log_seen]
	mov rax, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 52]
	mov qword ptr [rip + g_log_seen], r14
	cmp r14, rax
	jae .L3b6c8
.L3b52e:
	mov esi, r14d
	sub rax, r14
	mov r14d, 32768
	mov edi, ebx
	lea rdx, [rbp - 640]
	and esi, 32767
	sub r14, rsi
	cmp rax, r14
	cmovb r14, rax
	mov eax, 512
	cmp r14, 512
	cmovae r14, rax
	add rsi, qword ptr [rbp - 80]
	mov rcx, r14
	call mem_read
	test eax, eax
	jne .L3b6c8
	mov rdi, r15
	call qword ptr [rip + pthread_mutex_lock_ptr]
	xor r15d, r15d
	lea rbx, [rip + nptr]
	jmp .L3b5a4
.L3b58c:
	xor ecx, ecx
.L3b58e:
	add rax, rcx
	mov qword ptr [rip + say_ring_used], rax
.L3b598:
	inc r15
	cmp r14, r15
	je .L3b500
.L3b5a4:
	movzx ecx, byte ptr [rbp + r15 - 640]
	cmp ecx, 1
	je .L3b670
	cmp ecx, 10
	jne .L3b680
	mov rax, qword ptr [rip + say_ring_used]
	mov rdi, r13
	mov esi, 2
	mov qword ptr [rip + say_ring_used], 0
	mov qword ptr [rbp - 48], rbx
	mov byte ptr [rax + r13], 0
	call qword ptr [rip + strchr_ptr]
	cmp byte ptr [rip + say_ring_line], 1
	jne .L3b598
	mov r12, rax
	test rax, rax
	je .L3b598
	lea r13, [rbp - 48]
	mov rdi, rbx
	mov edx, 16
	mov byte ptr [r12], 0
	mov rsi, r13
	call qword ptr [rip + strtoll_ptr]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r13
	mov edx, 16
	mov rbx, rax
	call qword ptr [rip + strtoul_ptr]
	mov rcx, rax
	mov esi, 24
	lea rdi, [rbp - 112]
	lea rdx, [rip + aLu]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, qword ptr [rbp - 48]
	xor eax, eax
	cmp byte ptr [rdi], 32
	sete al
	cmp byte ptr [rdi + rax], 0
	je .L3b6a1
	add rdi, rax
	call say_owner
	mov rdx, rax
	jmp .L3b6a3
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3b670:
	xor eax, eax
	jmp .L3b693
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3b680:
	mov rax, qword ptr [rip + say_ring_used]
	cmp rax, 1398
	ja .L3b58c
.L3b693:
	mov byte ptr [rax + r13], cl
	mov ecx, 1
	jmp .L3b58e
.L3b6a1:
	xor edx, edx
.L3b6a3:
	inc r12
	mov rdi, rbx
	lea rsi, [rbp - 112]
	mov rcx, r12
	call say_line
	lea rbx, [rip + nptr]
	lea r13, [rip + say_ring_line]
	jmp .L3b598
.L3b6c8:
	lea rbx, [rip + g_say_lock]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rip + g_say_all]
	mov esi, 1
	call say_write
	lea rdi, [rip + data_672e38]
	xor esi, esi
	call say_write
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.L3b700:
	add rsp, 600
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
	.size print_log, . - print_log
.endif

.ifndef FROM_C_say_line
	.section .text.say_line,"ax",@progbits
	.globl say_line
	.type say_line,@function
say_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1896
	mov r12, rcx
	movabs rcx, 2361183241434822607
	mov rax, rdi
	mov rbx, rdx
	mov r15, rsi
	mov r14, rdi
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 112]
	imul rcx
	vmovups ymmword ptr [rbp - 88], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	mov r13, rdx
	mov rax, rdx
	shr rax, 63
	sar r13, 7
	add r13, rax
	mov qword ptr [rbp - 48], r13
	vzeroupper
	.byte 0x67,0xe8,0xbc,0xed,0x01,0x00
	imul eax, r13d, 1000
	mov ecx, dword ptr [rbp - 104]
	mov r9d, dword ptr [rbp - 112]
	mov r8d, dword ptr [rbp - 108]
	lea r10, [rip + text_d311b]
	mov r11, rbx
	lea r13, [rip + text_d5a52]
	lea rdx, [rip + a02d02d02d03dSS]
	lea rdi, [rbp - 1936]
	mov esi, 1560
	sub r14d, eax
	test rbx, rbx
	lea rax, [rip + data_d2228]
	cmove r10, rax
	cmove r11, rax
	cmove r13, rax
	xor eax, eax
	push r12
	push r13
	push r11
	push r10
	push r15
	push r14
	call qword ptr [rip + snprintf_ptr]
	add rsp, 48
	cmp eax, 1560
	jl .L3ee1e
	mov eax, 1559
	mov byte ptr [rbp - 378], 10
.L3ee1e:
	mov rcx, qword ptr [rip + __stdoutp_ptr]
	movsxd r14, eax
	lea rdi, [rbp - 1936]
	mov esi, 1
	mov rdx, r14
	mov rcx, qword ptr [rcx]
	call qword ptr [rip + fwrite_ptr]
	mov rax, qword ptr [rip + long_66c260]
	lea rcx, [rax + r14]
	cmp rcx, 16385
	jb .L3ee69
	lea rdi, [rip + g_say_all]
	xor esi, esi
	call say_write
	mov rax, qword ptr [rip + long_66c260]
.L3ee69:
	lea rcx, [rip + g_say_all]
	lea rsi, [rbp - 1936]
	mov rdx, r14
	lea rdi, [rax + rcx + 264]
	call qword ptr [rip + memcpy_ptr]
	add qword ptr [rip + long_66c260], r14
	test rbx, rbx
	je .L3ef39
	lea r15, [rbp - 368]
	lea rdx, [rip + aDataLeonidaLog]
	mov esi, 256
	mov rcx, rbx
	xor eax, eax
	mov rdi, r15
	call qword ptr [rip + snprintf_ptr]
	lea rbx, [rip + data_672e38]
	mov rdi, r15
	mov rsi, rbx
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .L3eef1
	lea r15, [rip + data_672e38]
	xor esi, esi
	mov rdi, r15
	call say_write
	lea rsi, [rbp - 368]
	mov rdi, r15
	call qword ptr [rip + strcpy_ptr]
.L3eef1:
	mov rax, qword ptr [rip + long_672f38]
	lea rcx, [rax + r14]
	cmp rcx, 16385
	jb .L3ef1a
	lea rdi, [rip + data_672e38]
	xor esi, esi
	call say_write
	mov rax, qword ptr [rip + long_672f38]
.L3ef1a:
	lea rdi, [rax + rbx + 264]
	lea rsi, [rbp - 1936]
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	add qword ptr [rip + long_672f38], r14
.L3ef39:
	add rsp, 1896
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
	.size say_line, . - say_line
.endif

.ifndef FROM_C_say_write
	.section .text.say_write,"ax",@progbits
	.globl say_write
	.type say_write,@function
say_write:
	cmp qword ptr [rdi + 256], 0
	je .L3f132
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 392
	mov dword ptr [rbp - 44], esi
	mov esi, 521
	mov edx, 438
	xor eax, eax
	mov rbx, rdi
	call qword ptr [rip + open_ptr]
	mov r15d, eax
	test eax, eax
	jns .L3f04b
	vmovups xmm0, xmmword ptr [rip + data_d310b]
	vmovups xmm1, xmmword ptr [rip + block_d30fd]
	lea rdi, [rbp - 303]
	mov esi, 47
	vmovups xmmword ptr [rbp - 290], xmm0
	vmovaps xmmword ptr [rbp - 304], xmm1
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L3f019
	mov r13, qword ptr [rip + mkdir_ptr]
	mov r14, qword ptr [rip + strchr_ptr]
	mov r15, rax
	lea r12, [rbp - 304]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3eff0:
	mov rdi, r12
	mov esi, 511
	mov byte ptr [r15], 0
	call r13
	mov byte ptr [r15], 47
	inc r15
	mov esi, 47
	mov rdi, r15
	call r14
	mov r15, rax
	test rax, rax
	jne .L3eff0
.L3f019:
	lea rdi, [rbp - 304]
	mov esi, 511
	call qword ptr [rip + mkdir_ptr]
	mov rdi, rbx
	mov esi, 521
	mov edx, 438
	xor eax, eax
	call qword ptr [rip + open_ptr]
	mov r15d, eax
	test eax, eax
	js .L3f116
.L3f04b:
	lea rsi, [rbp - 424]
	mov edi, r15d
	call qword ptr [rip + fstat_ptr]
	test eax, eax
	jne .L3f0cc
	mov rax, qword ptr [rbp - 352]
	test rax, rax
	je .L3f0cc
	add rax, qword ptr [rbx + 256]
	cmp rax, 1048577
	jl .L3f0cc
	mov edi, r15d
	call qword ptr [rip + close_ptr]
	lea r15, [rbp - 304]
	lea rdx, [rip + aS1]
	mov esi, 258
	mov rcx, rbx
	xor eax, eax
	mov rdi, r15
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	mov rsi, r15
	call qword ptr [rip + rename_ptr]
	mov rdi, rbx
	mov esi, 521
	mov edx, 438
	xor eax, eax
	call qword ptr [rip + open_ptr]
	mov r15d, eax
	test eax, eax
	js .L3f116
.L3f0cc:
	mov r14, qword ptr [rip + write_ptr]
	lea r12, [rbx + 264]
	xor r13d, r13d
	nop dword ptr [rax]
.L3f0e0:
	mov rdx, qword ptr [rbx + 256]
	sub rdx, r13
	jbe .L3f0fe
	lea rsi, [r12 + r13]
	mov edi, r15d
	call r14
	add r13, rax
	test rax, rax
	jg .L3f0e0
.L3f0fe:
	cmp dword ptr [rbp - 44], 0
	je .L3f10d
	mov edi, r15d
	call qword ptr [rip + fsync_ptr]
.L3f10d:
	mov edi, r15d
	call qword ptr [rip + close_ptr]
.L3f116:
	mov qword ptr [rbx + 256], 0
	add rsp, 392
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L3f132:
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
	.size say_write, . - say_write
.endif

.ifndef FROM_C_prepare_say
	.section .text.prepare_say,"ax",@progbits
	.globl prepare_say
	.type prepare_say,@function
prepare_say:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12d, dword ptr [rip + int_6a0748]
	mov rbx, rsi
	test r12d, r12d
	jle .L3f18b
	mov r15, rdi
	lea r14, [rip + g_mods]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3f170:
	mov rdi, r14
	mov rsi, r15
	call cfg_same
	test eax, eax
	jne .L3f18e
	add r14, 664
	dec r12
	jne .L3f170
.L3f18b:
	xor r14d, r14d
.L3f18e:
	lea rsi, [rip + aS_1]
	mov rdi, r14
	mov rdx, rbx
	xor eax, eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp say_for
	int3
	int3
	int3
	int3
	int3
	int3
	.size prepare_say, . - prepare_say
.endif

.ifndef FROM_C_prepare_notice
	.section .text.prepare_notice,"ax",@progbits
	.globl prepare_notice
	.type prepare_notice,@function
prepare_notice:
	mov rsi, rdi
	lea rdi, [rip + aS_1]
	xor eax, eax
	jmp notice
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
	.size prepare_notice, . - prepare_notice
.endif

.ifndef FROM_C_say_for
	.section .text.say_for,"ax",@progbits
	.globl say_for
	.type say_for,@function
say_for:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 1632
	mov r10, rsi
	mov r14, rdi
	mov qword ptr [rbp - 240], rdx
	mov qword ptr [rbp - 232], rcx
	mov qword ptr [rbp - 224], r8
	mov qword ptr [rbp - 216], r9
	test al, al
	je .L3f32f
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovaps xmmword ptr [rbp - 192], xmm1
	vmovaps xmmword ptr [rbp - 176], xmm2
	vmovaps xmmword ptr [rbp - 160], xmm3
	vmovaps xmmword ptr [rbp - 144], xmm4
	vmovaps xmmword ptr [rbp - 128], xmm5
	vmovaps xmmword ptr [rbp - 112], xmm6
	vmovaps xmmword ptr [rbp - 96], xmm7
.L3f32f:
	lea rax, [rbp - 256]
	lea rcx, [rbp + 16]
	lea r15, [rbp - 1664]
	mov esi, 1400
	mov rdx, r10
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 72], rcx
	movabs rax, 206158430224
	lea rcx, [rbp - 80]
	mov rdi, r15
	mov qword ptr [rbp - 80], rax
	call qword ptr [rip + vsnprintf_ptr]
	mov r12, qword ptr [rip + pthread_mutex_lock_ptr]
	lea rbx, [rip + g_say_lock]
	mov rdi, rbx
	call r12
	lea rdi, [rbp - 48]
	xor esi, esi
	call qword ptr [rip + gettimeofday_ptr]
	movabs rax, 2361183241434822607
	imul rcx, qword ptr [rbp - 48], 1000
	lea rsi, [rip + data_d2228]
	imul qword ptr [rbp - 40]
	mov rdi, rdx
	sar rdx, 7
	shr rdi, 63
	add rdi, rdx
	mov rdx, r14
	add rdi, rcx
	mov rcx, r15
	call say_line
	mov r14, qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, rbx
	call r14
	mov rdi, rbx
	call r12
	lea rdi, [rip + g_say_all]
	mov esi, 1
	call say_write
	lea rdi, [rip + data_672e38]
	xor esi, esi
	call say_write
	mov rdi, rbx
	call r14
	add rsp, 1632
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	.size say_for, . - say_for
.endif

.ifndef FROM_C_state_write
	.section .text.state_write,"ax",@progbits
	.globl state_write
	.type state_write,@function
state_write:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 744
	movsxd rax, dword ptr [rip + int_6a0748]
	imul rdi, rax, 728
	add rdi, 1456
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L40739
	xor edi, edi
	mov r15, rax
	call qword ptr [rip + time_ptr]
	lea r14, [rbp - 112]
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 56]
	mov qword ptr [rbp - 56], rax
	mov rsi, r14
	vmovups ymmword ptr [rbp - 88], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x97,0xd6,0x01,0x00
	lea rdx, [rip + aGoodloader01Wr]
	mov esi, 728
	mov rdi, r15
	mov rcx, r14
	call qword ptr [rip + strftime_ptr]
	mov r14d, dword ptr [rip + int_6a0748]
	mov r13, rax
	test r14d, r14d
	jle .L406f9
	mov r12, qword ptr [rip + strchr_ptr]
	xor ebx, ebx
	mov qword ptr [rbp - 48], r15
	jmp .L405d7
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L40510:
	mov eax, dword ptr [rbp - 128]
	lea rcx, [rip + data_dcbe4]
	lea rdi, [r15 + r13]
	mov r15, qword ptr [rip + snprintf_ptr]
	mov esi, 728
	lea rdx, [rip + aSSSS]
	lea r8, [rbp - 680]
	mov qword ptr [rsp], r14
	movsxd r9, dword ptr [rcx + 4*rax]
	xor eax, eax
	add r9, rcx
	lea rcx, [rbp - 776]
	call r15
	movsxd r14, eax
	mov rax, qword ptr [rbp - 48]
	lea rsi, [rip + text_d5ecd]
	lea rcx, [rip + aUU]
	add r14, r13
	cmp dword ptr [rbp - 128], 2
	mov rdx, rsi
	lea rdi, [rax + r14]
	mov eax, dword ptr [rbp - 124]
	cmove rdx, rcx
	cmp dword ptr [rip + int_6a0768], 0
	cmove rdx, rsi
	imul r8, rax, 1374389535
	imul rcx, rax, 274877907
	mov esi, 728
	shr r8, 37
	shr rcx, 38
	imul rax, r8, 429496730
	shr rax, 32
	add eax, eax
	lea eax, [rax + 4*rax]
	sub r8d, eax
	xor eax, eax
	call r15
	movsxd r13, eax
	mov r15, qword ptr [rbp - 48]
	add r13, r14
	mov r14d, dword ptr [rip + int_6a0748]
.L405c8:
	inc rbx
	movsxd rax, r14d
	cmp rbx, rax
	jge .L406f9
.L405d7:
	imul rsi, rbx, 664
	lea rax, [rip + g_mods]
	mov edx, 664
	lea rdi, [rbp - 776]
	add rsi, rax
	call qword ptr [rip + memcpy_ptr]
	cmp dword ptr [rbp - 120], 0
	je .L405c8
	xor eax, eax
	cmp dword ptr [rip + g_code_count], 0
	je .L40670
	cmp dword ptr [rbp - 116], 0
	jne .L40670
	lea rdi, [rbp - 680]
	call qword ptr [rip + strlen_ptr]
	mov r14, rax
	cmp rax, 5
	jb .L40663
	lea rax, [rbp - 684]
	lea rsi, [rip + aAsi]
	lea r15, [rax + r14]
	mov rdi, r15
	.byte 0x67,0xe8,0xde,0xd3,0x01,0x00
	test eax, eax
	je .L4065d
	mov rdi, r15
	lea rsi, [rip + aDll]
	.byte 0x67,0xe8,0xca,0xd3,0x01,0x00
	mov rcx, r14
	test eax, eax
	jne .L40666
.L4065d:
	lea rcx, [r14 - 4]
	jmp .L40666
.L40663:
	mov rcx, r14
.L40666:
	mov r15, qword ptr [rbp - 48]
	cmp rcx, r14
	sete al
.L40670:
	cmp byte ptr [rbp - 424], 0
	lea r14, [rbp - 424]
	jne .L406a3
	cmp dword ptr [rbp - 128], 0
	jne .L406a3
	test al, al
	lea rsi, [rip + aStartsWithTheG]
	lea rcx, [rip + aScriptsAnother]
	mov rdi, r14
	cmovne rsi, rcx
	call qword ptr [rip + strcpy_ptr]
.L406a3:
	lea rdi, [rbp - 680]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L406b0:
	mov esi, 124
	call r12
	test rax, rax
	je .L406d0
	mov byte ptr [rax], 95
	mov rdi, rax
	jmp .L406b0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L406d0:
	mov rdi, r14
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L406e0:
	mov esi, 124
	call r12
	test rax, rax
	je .L40510
	mov byte ptr [rax], 95
	mov rdi, rax
	jmp .L406e0
.L406f9:
	lea rdi, [rip + aDataLeonidaMod_8]
	mov rsi, r15
	mov rdx, r13
	call replace_file
	test eax, eax
	je .L40730
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rdx, rax
	lea rsi, [rip + aStateCouldNotW]
	xor edi, edi
	xor eax, eax
	call say_for
.L40730:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
.L40739:
	add rsp, 744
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
	.size state_write, . - state_write
.endif

.ifndef FROM_C_say_owner
	.section .text.say_owner,"ax",@progbits
	.globl say_owner
	.type say_owner,@function
say_owner:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov eax, dword ptr [rip + g_code_count]
	test eax, eax
	jle .L44c1f
	lea rcx, [rip + data_6b2f31]
	xor edx, edx
	lea rsi, [rip + data_6b2f30]
	mov r8d, 47
	nop
.L44b60:
	imul r9, rdx, 100
	mov r10, rdi
	mov r11d, 0
	movzx ebx, byte ptr [r9 + rsi]
	test bl, bl
	je .L44be4
	mov r11, rcx
	mov r10, rdi
	.byte 0x0f,0x1f,0x40,0x00
.L44b80:
	mov r15d, ebx
	lea r14d, [rbx - 65]
	movzx r12d, bl
	or r15b, 32
	cmp bl, 92
	cmove r12d, r8d
	cmp r14b, 26
	movzx r14d, byte ptr [r10]
	movzx ebx, r15b
	cmovae ebx, r12d
	mov r12d, r14d
	lea r15d, [r14 - 65]
	or r12b, 32
	cmp r14b, 92
	cmove r14d, r8d
	cmp r15b, 26
	movzx r15d, r12b
	cmovae r15d, r14d
	cmp bl, r15b
	jne .L44be0
	movzx ebx, byte ptr [r11]
	inc r10
	inc r11
	test bl, bl
	jne .L44b80
	xor r11d, r11d
	jmp .L44be4
	nop dword ptr [rax]
.L44be0:
	movzx r11d, bl
.L44be4:
	movzx r10d, byte ptr [r10]
	mov r14d, r10d
	lea ebx, [r10 - 65]
	or r14b, 32
	cmp r10b, 92
	cmove r10d, r8d
	cmp bl, 26
	movzx ebx, r14b
	cmovae ebx, r10d
	movzx r10d, bl
	cmp r11d, r10d
	je .L44c3c
	inc rdx
	add rcx, 100
	cmp rdx, rax
	jne .L44b60
.L44c1f:
	mov esi, 47
	mov rbx, rdi
	call qword ptr [rip + strrchr_ptr]
	mov rcx, rax
	inc rax
	test rcx, rcx
	cmove rax, rbx
	jmp .L44c52
.L44c3c:
	movsxd rax, dword ptr [r9 + rsi + 96]
	imul rcx, rax, 664
	lea rax, [rip + g_mods]
	add rax, rcx
.L44c52:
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
	.size say_owner, . - say_owner
.endif

.ifndef FROM_C_store_read
	.section .text.store_read,"ax",@progbits
	.globl store_read
	.type store_read,@function
store_read:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r14, qword ptr [rip + pread_ptr]
	mov r12, rdx
	mov r13d, esi
	mov rbx, rdi
	xor r15d, r15d
	mov qword ptr [rbp - 72], rdx
	and r12, -4096
	nop
.L49990:
	cmp r15, 15
	ja .L499d0
	mov edx, 16
	lea rsi, [rbp + r15 - 96]
	mov edi, r13d
	mov rcx, r15
	sub rdx, r15
	call r14
	add r15, rax
	test rax, rax
	jg .L49990
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rbx + 16], 0
	lea rax, [rip + aCannotBeRead]
	vmovupd xmmword ptr [rbx], xmm0
	jmp .L49a96
.L499d0:
	mov edx, dword ptr [rbp - 88]
	mov eax, dword ptr [rbp - 84]
	lea rcx, [rdx + 2*rdx]
	lea esi, [rdx - 1]
	lea rcx, [rax + 8*rcx + 16]
	cmp esi, 2097151
	ja .L49a7a
	cmp rcx, r12
	jae .L49a7a
	mov qword ptr [rbp - 56], r12
	mov r12, rdx
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 80], rdx
	shl r12, 4
	mov rdi, r12
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbp - 64], rax
	test rax, rax
	je .L49a46
	xor r15d, r15d
	nop
.L49a20:
	mov rdx, r12
	sub rdx, r15
	jbe .L49ab7
	mov rax, qword ptr [rbp - 64]
	lea rcx, [r15 + 16]
	mov edi, r13d
	lea rsi, [rax + r15]
	call r14
	add r15, rax
	test rax, rax
	jg .L49a20
.L49a46:
	mov rdi, qword ptr [rbp - 64]
	call qword ptr [rip + free_ptr]
	mov rax, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [rbx], eax
	lea rax, [rip + aItsTableCannot]
	mov dword ptr [rbx + 4], 0
	mov qword ptr [rbx + 8], rcx
	mov qword ptr [rbx + 16], 0
.L49a74:
	mov r12, qword ptr [rbp - 56]
	jmp .L49a96
.L49a7a:
	lea rax, [rip + aItsTableDoesNo]
	mov dword ptr [rbx], edx
	mov dword ptr [rbx + 4], 0
	mov qword ptr [rbx + 8], rcx
	mov qword ptr [rbx + 16], 0
.L49a96:
	xor r13d, r13d
.L49a99:
	mov qword ptr [rbx + 24], r12
	mov qword ptr [rbx + 32], r13
	mov qword ptr [rbx + 40], rax
	mov rax, rbx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L49ab7:
	mov r15, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 64]
	test r15d, r15d
	je .L49ada
	cmp r15d, 17
	jae .L49aec
	mov rcx, -1
	xor eax, eax
	xor edx, edx
	jmp .L49d60
.L49ada:
	mov r14, qword ptr [rbp - 48]
	mov rcx, -1
	xor eax, eax
	jmp .L49da6
.L49aec:
	vpbroadcastd xmm9, dword ptr [rip + int_da7f0]
	vpbroadcastq ymm0, qword ptr [rip + long_cfaa0]
	mov eax, r15d
	mov ecx, 16
	vpcmpeqd ymm1, ymm1, ymm1
	vpxor xmm5, xmm5, xmm5
	vpxor xmm10, xmm10, xmm10
	vpxor xmm7, xmm7, xmm7
	vpxor xmm6, xmm6, xmm6
	vpcmpeqd ymm4, ymm4, ymm4
	vpcmpeqd ymm3, ymm3, ymm3
	vpcmpeqd ymm2, ymm2, ymm2
	and eax, 15
	cmovne rcx, rax
	mov rax, r15
	sub rax, rcx
	lea rcx, [rdi + 200]
	mov rdx, rax
	.byte 0x66,0x90
.L49b40:
	vpbroadcastq xmm8, qword ptr [rip + long_cfa28]
	vmovdqu xmm11, xmmword ptr [rcx - 192]
	vmovdqu xmm12, xmmword ptr [rcx - 128]
	vmovdqu xmm13, xmmword ptr [rcx - 64]
	vmovdqu xmm14, xmmword ptr [rcx]
	vpermd ymm15, ymm8, ymmword ptr [rcx - 160]
	vpunpckldq xmm11, xmm11, xmmword ptr [rcx - 176]
	vpunpckldq xmm12, xmm12, xmmword ptr [rcx - 112]
	vpunpckldq xmm13, xmm13, xmmword ptr [rcx - 48]
	vpunpckldq xmm14, xmm14, xmmword ptr [rcx + 16]
	vpblendd xmm11, xmm11, xmm15, 12
	vpermd ymm15, ymm8, ymmword ptr [rcx - 96]
	vpand xmm11, xmm11, xmm9
	vpblendd xmm12, xmm12, xmm15, 12
	vpermd ymm15, ymm8, ymmword ptr [rcx - 32]
	vpand xmm12, xmm12, xmm9
	vpmovzxdq ymm12, xmm12
	vpsllq ymm12, ymm12, 12
	vpblendd xmm13, xmm13, xmm15, 12
	vpermd ymm15, ymm8, ymmword ptr [rcx + 32]
	add rcx, 256
	add rdx, -16
	vpand xmm13, xmm13, xmm9
	vpmovzxdq ymm13, xmm13
	vpsllq ymm13, ymm13, 12
	vpblendd xmm14, xmm14, xmm15, 12
	vpmovzxdq ymm15, xmm11
	vpand xmm14, xmm14, xmm9
	vpmovzxdq ymm11, xmm14
	vpsllq ymm14, ymm15, 12
	vpxor ymm15, ymm1, ymm0
	vpor ymm8, ymm14, ymm0
	vpcmpgtq ymm15, ymm15, ymm8
	vpsllq ymm11, ymm11, 12
	vblendvpd ymm1, ymm1, ymm14, ymm15
	vpxor ymm15, ymm5, ymm0
	vpcmpgtq ymm8, ymm8, ymm15
	vpor ymm15, ymm12, ymm0
	vblendvpd ymm5, ymm5, ymm14, ymm8
	vpxor ymm8, ymm4, ymm0
	vpcmpgtq ymm8, ymm8, ymm15
	vblendvpd ymm4, ymm4, ymm12, ymm8
	vpxor ymm8, ymm10, ymm0
	vpcmpgtq ymm8, ymm15, ymm8
	vblendvpd ymm10, ymm10, ymm12, ymm8
	vpxor ymm8, ymm3, ymm0
	vpor ymm12, ymm13, ymm0
	vpcmpgtq ymm8, ymm8, ymm12
	vblendvpd ymm3, ymm3, ymm13, ymm8
	vpxor ymm8, ymm7, ymm0
	vpcmpgtq ymm8, ymm12, ymm8
	vpor ymm12, ymm11, ymm0
	vblendvpd ymm7, ymm7, ymm13, ymm8
	vpxor ymm8, ymm2, ymm0
	vpcmpgtq ymm8, ymm8, ymm12
	vblendvpd ymm2, ymm2, ymm11, ymm8
	vpxor ymm8, ymm6, ymm0
	vpcmpgtq ymm8, ymm12, ymm8
	vblendvpd ymm6, ymm6, ymm11, ymm8
	jne .L49b40
	vxorpd ymm8, ymm10, ymm0
	vxorpd ymm9, ymm5, ymm0
	vpcmpgtq ymm8, ymm9, ymm8
	vxorpd ymm9, ymm7, ymm0
	vblendvpd ymm5, ymm10, ymm5, ymm8
	vxorpd ymm8, ymm5, ymm0
	vpcmpgtq ymm8, ymm8, ymm9
	vblendvpd ymm5, ymm7, ymm5, ymm8
	vxorpd ymm8, ymm6, ymm0
	vxorpd ymm7, ymm5, ymm0
	vpcmpgtq ymm7, ymm7, ymm8
	vblendvpd ymm5, ymm6, ymm5, ymm7
	vextractf128 xmm6, ymm5, 1
	vxorpd xmm8, xmm5, xmm0
	vxorpd xmm7, xmm6, xmm0
	vpcmpgtq xmm7, xmm8, xmm7
	vblendvpd xmm5, xmm6, xmm5, xmm7
	vshufps xmm6, xmm5, xmm5, 238
	vxorpd xmm7, xmm5, xmm0
	vxorpd xmm8, xmm6, xmm0
	vpcmpgtq xmm7, xmm7, xmm8
	vblendvpd xmm5, xmm6, xmm5, xmm7
	vxorpd ymm6, ymm4, ymm0
	vmovq rdx, xmm5
	vxorpd ymm5, ymm1, ymm0
	vpcmpgtq ymm5, ymm6, ymm5
	vblendvpd ymm1, ymm4, ymm1, ymm5
	vxorpd ymm5, ymm3, ymm0
	vxorpd ymm4, ymm1, ymm0
	vpcmpgtq ymm4, ymm5, ymm4
	vblendvpd ymm1, ymm3, ymm1, ymm4
	vxorpd ymm4, ymm2, ymm0
	vxorpd ymm3, ymm1, ymm0
	vpcmpgtq ymm3, ymm4, ymm3
	vblendvpd ymm1, ymm2, ymm1, ymm3
	vextractf128 xmm2, ymm1, 1
	vxorpd xmm3, xmm1, xmm0
	vxorpd xmm4, xmm2, xmm0
	vpcmpgtq xmm3, xmm4, xmm3
	vblendvpd xmm1, xmm2, xmm1, xmm3
	vshufps xmm2, xmm1, xmm1, 238
	vxorpd xmm3, xmm1, xmm0
	vxorpd xmm0, xmm2, xmm0
	vpcmpgtq xmm0, xmm0, xmm3
	vblendvpd xmm0, xmm2, xmm1, xmm0
	vmovq rcx, xmm0
.L49d60:
	mov r14, qword ptr [rbp - 48]
	mov rsi, r15
	sub rsi, rax
	shl rax, 4
	lea r8, [rax + rdi + 8]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L49d80:
	mov eax, dword ptr [r8]
	and eax, 2097151
	shl rax, 12
	cmp rax, rcx
	cmovb rcx, rax
	cmp rax, rdx
	cmovbe rax, rdx
	add r8, 16
	dec rsi
	mov rdx, rax
	jne .L49d80
.L49da6:
	lea rdx, [r14 + 4095]
	xor r13d, r13d
	and rdx, -4096
	test rcx, rcx
	sete sil
	cmove r13, rdx
	cmp rcx, r14
	setae cl
	or cl, sil
	cmp cl, 1
	jne .L49eb2
	add rax, r13
	cmp rax, qword ptr [rbp - 56]
	jae .L49eb2
	mov rax, qword ptr [rbp - 72]
	mov edi, 1
	mov qword ptr [rbp - 48], r13
	shr rax, 12
	mov esi, eax
	mov qword ptr [rbp - 72], rax
	vzeroupper
	call qword ptr [rip + calloc_ptr]
	test rax, rax
	je .L49f3a
	mov rdi, qword ptr [rbp - 64]
	mov r13, rax
	test r15d, r15d
	je .L49ed9
	mov rax, qword ptr [rbp - 48]
	xor ecx, ecx
	mov edx, 1795
	mov esi, 3591
	shr rax, 12
	add rax, r13
	jmp .L49e60
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L49e40:
	xor r8d, r8d
.L49e43:
	mov r9d, dword ptr [rdi + rcx + 8]
	or r8b, -128
	add rcx, 16
	and r9d, 2097151
	mov byte ptr [rax + r9], r8b
	cmp r12, rcx
	je .L49ed9
.L49e60:
	mov r8d, dword ptr [rdi + rcx + 4]
	test r8d, 251658240
	jne .L49e40
	bextr r10d, r8d, edx
	lea r9d, [r10 - 70]
	cmp r9d, 12
	jae .L49e86
	mov r8b, 2
	bt esi, r9d
	jb .L49e43
.L49e86:
	lea r8d, [r10 - 73]
	lea r9d, [r10 - 82]
	cmp r8d, 6
	setb r8b
	cmp r9d, 3
	setb r9b
	add r10d, -94
	or r9b, r8b
	cmp r10d, 6
	setb r8b
	or r8b, r9b
	jmp .L49e43
.L49eb2:
	vzeroupper
	call qword ptr [rip + free_ptr]
	mov dword ptr [rbx], r15d
	mov dword ptr [rbx + 4], 0
	mov qword ptr [rbx + 8], r14
	mov qword ptr [rbx + 16], r13
	lea rax, [rip + aItsOffsetsDoNo]
	jmp .L49a74
.L49ed9:
	mov rax, qword ptr [rbp - 72]
	mov r12, qword ptr [rbp - 56]
	test eax, eax
	je .L49f17
	mov eax, eax
	xor ecx, ecx
	xor edx, edx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L49ef0:
	movzx esi, byte ptr [r13 + rcx]
	movzx edx, dl
	mov r8d, esi
	and r8b, 127
	test sil, sil
	movzx esi, r8b
	cmovs edx, esi
	mov byte ptr [r13 + rcx], dl
	inc rcx
	cmp rax, rcx
	jne .L49ef0
.L49f17:
	call qword ptr [rip + free_ptr]
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rbx], r15d
	mov dword ptr [rbx + 4], 0
	mov qword ptr [rbx + 8], r14
	mov qword ptr [rbx + 16], rax
	xor eax, eax
	jmp .L49a99
.L49f3a:
	mov rdi, qword ptr [rbp - 64]
	call qword ptr [rip + free_ptr]
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rbx], r15d
	mov dword ptr [rbx + 4], 0
	mov qword ptr [rbx + 8], r14
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + aOutOfMemory]
	jmp .L49a74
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
	.size store_read, . - store_read
.endif

.ifndef FROM_C_store_front
	.section .text.store_front,"ax",@progbits
	.globl store_front
	.type store_front,@function
store_front:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, qword ptr [rdi + 16]
	mov r15, qword ptr [rdi + 24]
	mov edi, 1
	sub r15, r14
	lea r12, [r15 + 65535]
	shr r12, 16
	lea ebx, [8*r12 + 4127]
	and ebx, 4294963200
	mov dword ptr [rsi], ebx
	mov rsi, rbx
	call qword ptr [rip + calloc_ptr]
	test rax, rax
	je .L4a1b1
	mov rcx, r15
	mov edx, ebx
	inc r12d
	mov dword ptr [rax], 894649426
	shr rcx, 32
	shr edx, 8
	mov dword ptr [rax + 4], r12d
	mov dword ptr [rax + 8], r15d
	mov dword ptr [rax + 12], ecx
	mov dword ptr [rax + 16], edx
	test r12d, r12d
	je .L4a1b1
	add r14, rbx
	mov ecx, r12d
	xor edx, edx
	cmp r12d, 8
	jb .L4a140
	lea rsi, [rcx - 536870913]
	cmp rsi, -536870912
	jb .L4a140
	vpbroadcastq ymm5, qword ptr [rip + long_cfaa0]
	vmovq xmm0, rcx
	vmovdqa ymm2, ymmword ptr [rip + block_dc2e0]
	vmovdqa ymm3, ymmword ptr [rip + block_dc100]
	vpbroadcastq ymm7, qword ptr [rip + long_cf9e0]
	vpbroadcastd ymm8, dword ptr [rip + int_da7b0]
	vmovq xmm1, r14
	mov edx, ecx
	xor esi, esi
	vpcmpeqd ymm4, ymm4, ymm4
	and edx, 1073741816
	mov rdi, rdx
	vpbroadcastq ymm6, xmm0
	vmovq xmm0, r15
	vpbroadcastq ymm1, xmm1
	vpbroadcastq ymm0, xmm0
	vpor ymm6, ymm6, ymm5
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4a070:
	vpsubq ymm9, ymm2, ymm4
	vpsubq ymm10, ymm3, ymm4
	vpsllq ymm11, ymm3, 16
	vpsllq ymm12, ymm2, 16
	mov r8d, esi
	vpaddq ymm3, ymm3, ymm7
	vpaddq ymm2, ymm2, ymm7
	add rsi, 64
	vpxor ymm10, ymm10, ymm5
	vpxor ymm9, ymm9, ymm5
	and r8d, -64
	add rdi, -8
	vpcmpgtq ymm10, ymm6, ymm10
	vpcmpgtq ymm9, ymm6, ymm9
	vblendvpd ymm9, ymm0, ymm12, ymm9
	vblendvpd ymm10, ymm0, ymm11, ymm10
	vpaddq ymm11, ymm10, ymm1
	vpaddq ymm12, ymm9, ymm1
	vperm2i128 ymm13, ymm11, ymm12, 49
	vinserti128 ymm11, ymm11, xmm12, 1
	vperm2f128 ymm12, ymm10, ymm9, 49
	vinsertf128 ymm9, ymm10, xmm9, 1
	vpsrlq ymm11, ymm11, 8
	vshufps ymm10, ymm9, ymm12, 136
	vpsrlq ymm13, ymm13, 8
	vpsrlq ymm12, ymm12, 14
	vpsrlq ymm9, ymm9, 14
	vpslld ymm10, ymm10, 18
	vshufps ymm11, ymm11, ymm13, 136
	vshufps ymm9, ymm9, ymm12, 136
	vpand ymm10, ymm10, ymm8
	vpor ymm10, ymm10, ymm11
	vpunpckhdq ymm11, ymm10, ymm9
	vpunpckldq ymm9, ymm10, ymm9
	vperm2i128 ymm10, ymm9, ymm11, 32
	vperm2i128 ymm9, ymm9, ymm11, 49
	vmovdqu ymmword ptr [rax + r8 + 56], ymm9
	vmovdqu ymmword ptr [rax + r8 + 24], ymm10
	jne .L4a070
	cmp rdx, rcx
	je .L4a1b1
.L4a140:
	mov rdi, rdx
	mov r8, rcx
	lea rsi, [8*rdx]
	inc rdx
	shl rdi, 16
	neg r8
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4a160:
	cmp rdx, rcx
	mov r9, r15
	cmovb r9, rdi
	add rdi, 65536
	mov r11d, r9d
	lea r10, [r14 + r9]
	shr r9, 14
	shl r11d, 18
	shr r10, 8
	and r11d, 3221225472
	or r11d, r10d
	mov r10d, esi
	add rsi, 8
	and r10d, -8
	mov dword ptr [rax + r10 + 24], r11d
	mov dword ptr [rax + r10 + 28], r9d
	lea r10, [r8 + rdx + 1]
	inc rdx
	cmp r10, 1
	jne .L4a160
.L4a1b1:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	int3
	int3
	int3
	.size store_front, . - store_front
.endif
