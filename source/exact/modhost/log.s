// The exact code of modhost/log.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Takes the next 32-byte record out of a ring of recorded events.
.ifndef FROM_C_pop_present_hook_record
	.section .text.pop_present_hook_record,"ax",@progbits
	.globl pop_present_hook_record
	.type pop_present_hook_record,@function
pop_present_hook_record:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + int_20c97c]
	mov ecx, dword ptr [rip + int_20c978]
	mov edx, eax
	sub edx, ecx
	je .Laf75
	lea esi, [rax - 32]
	cmp edx, 33
	cmovb esi, ecx
	lea edx, [rsi + 1]
	mov dword ptr [rip + int_20c978], edx
	and esi, 31
	shl esi, 5
	lea rdx, [rip + aOrporationWwwM]
	movups xmm0, xmmword ptr [rsi + rdx]
	movups xmm1, xmmword ptr [rsi + rdx + 16]
	movups xmmword ptr [rdi + 16], xmm1
	movups xmmword ptr [rdi], xmm0
.Laf75:
	cmp eax, ecx
	setne al
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size pop_present_hook_record, . - pop_present_hook_record
.endif

// Formats one line with a time stamp and writes it to the host's log.
.ifndef FROM_C_write_log_line
	.section .text.write_log_line,"ax",@progbits
	.globl write_log_line
	.type write_log_line,@function
write_log_line:
	test rdi, rdi
	je .L1730b
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 176
	mov rbx, rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	lea rdi, [rbp - 48]
	xor esi, esi
	call snprintf_import
	mov byte ptr [rbp - 208], 1
	imul rcx, qword ptr [rbp - 48], 1000
	mov eax, dword ptr [rbp - 40]
	imul rax, rax, 274877907
	shr rax, 38
	add rax, rcx
	mov edx, 1
	cmp rax, 16
	jb .L16f37
	mov edx, 2
	cmp rax, 256
	jb .L16f37
	mov edx, 3
	cmp rax, 4096
	jb .L16f37
	mov edx, 4
	cmp rax, 65536
	jb .L16f37
	mov edx, 5
	cmp rax, 1048576
	jb .L16f37
	mov edx, 6
	cmp rax, 16777216
	jb .L16f37
	mov edx, 7
	cmp rax, 268435456
	jb .L16f37
	mov rcx, rax
	shr rcx, 32
	mov edx, 8
	je .L16f37
	mov rcx, rax
	shr rcx, 36
	mov edx, 9
	je .L16f37
	mov rcx, rax
	shr rcx, 40
	mov edx, 10
	je .L16f37
	mov rcx, rax
	shr rcx, 44
	mov edx, 11
	je .L16f37
	mov rcx, rax
	shr rcx, 48
	mov edx, 12
	je .L16f37
	mov rcx, rax
	shr rcx, 52
	mov edx, 13
	je .L16f37
	mov rcx, rax
	shr rcx, 56
	mov edx, 14
	je .L16f37
	mov rcx, rax
	shr rcx, 60
	cmp rcx, 1
	mov edx, 16
	sbb rdx, 0
.L16f37:
	mov r15d, 4294967295
	lea r12d, [rdx + r15]
	lea r14, [rbp - 205]
	test dl, 1
	jne .L16f61
	lea rsi, [rbp - 207]
	mov rcx, r14
	test r12, r12
	jne .L16f98
	jmp .L17006
.L16f61:
	dec rdx
	lea ecx, [4*rdx]
	mov rsi, rax
	shr rsi, cl
	and esi, 15
	lea rcx, [rip + a0123456789abcd]
	movzx ecx, byte ptr [rsi + rcx]
	lea rsi, [rbp - 206]
	mov byte ptr [rbp - 207], cl
	lea rcx, [rbp - 204]
	test r12, r12
	je .L17006
.L16f98:
	lea rdi, [r12 + rbp]
	add rdi, -208
	dec rcx
	lea r8, [r15 + 4*rdx]
	add r8, -3
	lea rdx, [4*rdx - 8]
	lea r9, [rip + a0123456789abcd]
	mov r14, rcx
.L16fc0:
	mov ecx, r8d
	and cl, -4
	mov r10, rax
	shr r10, cl
	mov r11, rsi
	and r10d, 15
	movzx ecx, byte ptr [r10 + r9]
	mov byte ptr [rsi], cl
	mov ecx, edx
	and cl, -4
	mov rsi, rax
	shr rsi, cl
	and esi, 15
	movzx ecx, byte ptr [rsi + r9]
	mov byte ptr [r11 + 1], cl
	lea rsi, [r11 + 2]
	add r14, 2
	add r8, -8
	add rdx, -8
	cmp r11, rdi
	jne .L16fc0
.L17006:
	mov byte ptr [rsi], 32
	call get_frame_count
	mov ecx, 1
	cmp rax, 16
	jb .L170f5
	mov ecx, 2
	cmp rax, 256
	jb .L170f5
	mov ecx, 3
	cmp rax, 4096
	jb .L170f5
	mov ecx, 4
	cmp rax, 65536
	jb .L170f5
	mov ecx, 5
	cmp rax, 1048576
	jb .L170f5
	mov ecx, 6
	cmp rax, 16777216
	jb .L170f5
	mov ecx, 7
	cmp rax, 268435456
	jb .L170f5
	mov rcx, rax
	shr rcx, 32
	mov ecx, 8
	je .L170f5
	mov rcx, rax
	shr rcx, 36
	mov ecx, 9
	je .L170f5
	mov rcx, rax
	shr rcx, 40
	mov ecx, 10
	je .L170f5
	mov rcx, rax
	shr rcx, 44
	mov ecx, 11
	je .L170f5
	mov rcx, rax
	shr rcx, 48
	mov ecx, 12
	je .L170f5
	mov rcx, rax
	shr rcx, 52
	mov ecx, 13
	je .L170f5
	mov rcx, rax
	shr rcx, 56
	mov ecx, 14
	je .L170f5
	mov rcx, rax
	shr rcx, 60
	cmp rcx, 1
	mov ecx, 16
	sbb rcx, 0
.L170f5:
	add r15d, ecx
	add r14, r15
	lea rsi, [4*rcx - 4]
	lea rcx, [rbp - 208]
	lea rdx, [r12 + rcx]
	add rdx, 2
	lea rdi, [rip + a0123456789abcd]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L17120:
	mov ecx, esi
	and cl, -4
	mov r8, rax
	shr r8, cl
	and r8d, 15
	movzx ecx, byte ptr [r8 + rdi]
	mov byte ptr [rdx + 1], cl
	inc rdx
	add rsi, -4
	cmp rdx, r14
	jne .L17120
	add r14, 2
	mov byte ptr [rdx + 1], 32
	cmp dword ptr [rip + long_203d40], 0
	je .L171b0
	mov r15, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	cmp r15, rax
	jne .L171b0
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .L171b0
	dec eax
	lea rcx, [rax + 2*rax]
	shl rcx, 6
	lea rdx, [rip + long_203d40]
	movzx eax, byte ptr [rcx + rdx + 352]
	test al, al
	je .L171b0
	add rcx, rdx
	add rcx, 353
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L171a0:
	mov byte ptr [r14], al
	inc r14
	movzx eax, byte ptr [rcx]
	inc rcx
	test al, al
	jne .L171a0
.L171b0:
	mov word ptr [r14], 2
	mov eax, 200000
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L171c0:
	mov ecx, 1
	xchg dword ptr [rip + log_int_21d200], ecx
	test ecx, ecx
	je .L1721a
	pause
	mov ecx, 1
	xchg dword ptr [rip + log_int_21d200], ecx
	test ecx, ecx
	je .L1721a
	pause
	mov ecx, 1
	xchg dword ptr [rip + log_int_21d200], ecx
	test ecx, ecx
	je .L1721a
	pause
	mov ecx, 1
	xchg dword ptr [rip + log_int_21d200], ecx
	test ecx, ecx
	je .L1721a
	pause
	mov ecx, 1
	xchg dword ptr [rip + log_int_21d200], ecx
	test ecx, ecx
	je .L1721a
	pause
	add eax, -5
	jne .L171c0
.L1721a:
	mov r8, qword ptr [rip + inside_98]
	movzx eax, byte ptr [rbp - 208]
	lea rcx, [rbp - 207]
	lea rdx, [rip + data_1fbd40]
	mov esi, 32
	jmp .L1726c
	nop dword ptr [rax]
.L17240:
	lea r8, [rdi + 1]
	mov r9d, edi
	and r9d, 32767
	mov byte ptr [r9 + rdx], 10
	xor r9d, r9d
	cmp byte ptr [rbx], 10
	sete r9b
	cmp byte ptr [rbx + r9], 0
	lea rbx, [rbx + r9]
	.byte 0x0f,0x84,0x7c,0x00,0x00,0x00
.L1726c:
	test al, al
	je .L172a0
	mov r9, rcx
	mov r10d, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L17280:
	lea rdi, [r8 + 1]
	and r8d, 32767
	mov byte ptr [r8 + rdx], r10b
	movzx r10d, byte ptr [r9]
	inc r9
	mov r8, rdi
	test r10b, r10b
	jne .L17280
	jmp .L172d0
.L172a0:
	mov rdi, r8
	jmp .L172d0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L172b0:
	movzx r8d, r8b
	cmp r8b, 33
	cmovb r8d, esi
	lea r9, [rdi + 1]
	and edi, 32767
	mov byte ptr [rdi + rdx], r8b
	inc rbx
	mov rdi, r9
.L172d0:
	movzx r8d, byte ptr [rbx]
	test r8d, r8d
	je .L17240
	cmp r8d, 10
	jne .L172b0
	jmp .L17240
	inc rdi
	mov qword ptr [rip + inside_98], rdi
	mov dword ptr [rip + log_int_21d200], 0
	add rsp, 176
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L1730b:
	ret
	int3
	int3
	int3
	int3
	.size write_log_line, . - write_log_line
.endif

// Writes a detailed line about a spawn, whether the model was valid and loaded.
.ifndef FROM_C_log_spawn_result
	.section .text.log_spawn_result,"ax",@progbits
	.globl log_spawn_result
	.type log_spawn_result,@function
log_spawn_result:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 360
	mov r15, r9
	mov r14d, r8d
	mov r13, rdx
	mov rbx, rsi
	mov r12d, edi
	test rcx, rcx
	je .L1d558
	mov edx, 16
	mov rdi, rcx
	mov rsi, r13
	call memcpy_import
.L1d558:
	test r14b, r14b
	je .L1d56b
	mov edi, r12d
	mov rsi, rbx
	mov rdx, r13
	call record_spawn_request
.L1d56b:
	mov qword ptr [rbp - 80], rbx
	mov eax, r12d
	lea rcx, [rip + log_pointer_1be0e0]
	mov rbx, qword ptr [rcx + 8*rax]
	call get_frame_count
	mov r12, rax
	lea rdi, [rbp - 192]
	call get_spawn_diagnostics
	mov dword ptr [rbp - 400], 2002874483
	mov word ptr [rbp - 396], 14958
	lea rdi, [rbp - 393]
	mov byte ptr [rbp - 394], 32
	test r14b, r14b
	je .L1d774
	sub r12d, r15d
	mov ecx, dword ptr [rip + log_int_226038]
	add ecx, r12d
	mov dword ptr [rip + log_int_226038], ecx
	cmp dword ptr [rip + log_int_22603c], r12d
	jae .L1d5dd
	mov dword ptr [rip + log_int_22603c], r12d
.L1d5dd:
	mov r8d, dword ptr [rip + log_int_226034]
	inc r8d
	mov dword ptr [rip + log_int_226034], r8d
	cmp r8d, 25
	jb .L1e781
	mov dword ptr [rbp - 68], r14d
	mov esi, r8d
	xor r9d, r9d
	lea r14, [rip + a0123456789abcd]
	movabs r15, -3689348814741910323
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1d620:
	mov rax, rsi
	mul r15
	shr rdx, 3
	lea rax, [rdx + rdx]
	lea rax, [rax + 4*rax]
	mov r10, rsi
	sub r10, rax
	movzx eax, byte ptr [r14 + r10]
	mov byte ptr [rbp + r9 - 64], al
	inc r9
	cmp rsi, 9
	mov rsi, rdx
	ja .L1d620
	test r9d, r9d
	mov edx, 1
	cmovle edx, r9d
	mov eax, r9d
	sub eax, edx
	cmp eax, 31
	jb .L1e040
	movsxd rdx, r9d
	test rdx, rdx
	mov esi, 1
	cmovle rsi, rdx
	lea edx, [r9 - 1]
	sub esi, r9d
	add esi, r9d
	dec esi
	cmp esi, edx
	ja .L1e040
	inc rax
	lea r10, [r9 - 1]
	mov rsi, rax
	and rsi, -32
	test r9d, r9d
	mov ebx, 1
	cmovle ebx, r9d
	mov edx, r9d
	sub edx, ebx
	inc rdx
	and rdx, -32
	mov r11, r9
	sub r11, rdx
	lea rdx, [rdi + rsi]
	sub r9d, ebx
	inc r9
	and r9, -32
	xor ebx, ebx
	pxor xmm0, xmm0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1d6d0:
	mov r12d, r10d
	movdqu xmm1, xmmword ptr [rbp + r12 - 95]
	movdqu xmm2, xmmword ptr [rbp + r12 - 79]
	movdqa xmm3, xmm2
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm2, xmm0
	pshufd xmm2, xmm2, 78
	pshuflw xmm2, xmm2, 27
	pshufhw xmm2, xmm2, 27
	packuswb xmm2, xmm3
	movdqa xmm3, xmm1
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm1, xmm0
	pshufd xmm1, xmm1, 78
	pshuflw xmm1, xmm1, 27
	pshufhw xmm1, xmm1, 27
	packuswb xmm1, xmm3
	movdqu xmmword ptr [rbp + rbx - 393], xmm2
	movdqu xmmword ptr [rbp + rbx - 377], xmm1
	add rbx, 32
	add r10, -32
	cmp r9, rbx
	jne .L1d6d0
	cmp rax, rsi
	jne .L1e03a
	add rsi, rdi
	dec rsi
	jmp .L1e07b
.L1d774:
	movzx eax, byte ptr [rbx]
	test al, al
	je .L1d78f
	inc rbx
	.byte 0x66,0x90
.L1d780:
	mov byte ptr [rdi], al
	inc rdi
	movzx eax, byte ptr [rbx]
	inc rbx
	test al, al
	jne .L1d780
.L1d78f:
	mov word ptr [rdi], 12320
	mov byte ptr [rdi + 2], 120
	lea rax, [rdi + 3]
	xor r9d, r9d
	lea rsi, [rip + a0123456789abcd]
	mov rdx, qword ptr [rbp - 80]
	mov rcx, rdx
	nop dword ptr [rax]
.L1d7b0:
	mov r8d, edx
	and r8d, 15
	movzx r8d, byte ptr [r8 + rsi]
	mov byte ptr [rbp + r9 - 64], r8b
	inc r9
	shr rcx, 4
	cmp rdx, 15
	mov rdx, rcx
	ja .L1d7b0
	cmp r9, 32
	jb .L1d80f
	lea r8, [r9 - 1]
	mov rcx, r8
	shr rcx, 32
	jne .L1d80f
	lea rcx, [rdi + r9]
	add rcx, 3
	lea rdx, [r9 + rbp]
	add rdx, -64
	lea r10, [rbp - 64]
	cmp r10, rcx
	setb cl
	cmp rax, rdx
	jae .L1daf6
	test cl, cl
	je .L1daf6
.L1d80f:
	mov rcx, r9
	mov rdx, rax
.L1d815:
	lea rax, [rdi + r9]
	add rax, 2
	dec rcx
	mov r8, rdx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1d830:
	mov edx, ecx
	movzx r10d, byte ptr [rbp + rdx - 64]
	lea rdx, [r8 + 1]
	mov byte ptr [r8], r10b
	dec rcx
	cmp rax, r8
	mov r8, rdx
	jne .L1d830
.L1d84a:
	lea r11, [rdi + r9]
	add r11, 36
	mov byte ptr [rdx], 58
	movdqa xmm0, xmmword ptr [rip + log_block_16b250]
	movdqu xmmword ptr [rdi + r9 + 4], xmm0
	mov ecx, dword ptr [rbp - 156]
	mov eax, 1
	xor r10d, r10d
	movabs r8, -3689348814741910323
	xor r12d, r12d
	nop
.L1d880:
	mov r13, r12
	mov r15, rax
	mov rax, rcx
	mul r8
	shr rdx, 3
	lea rax, [rdx + rdx]
	lea rax, [rax + 4*rax]
	mov rbx, rcx
	sub rbx, rax
	movzx eax, byte ptr [rsi + rbx]
	inc r12
	mov byte ptr [rbp + r13 - 64], al
	lea rax, [r15 + 1]
	inc r10d
	cmp rcx, 9
	mov rcx, rdx
	ja .L1d880
	lea rax, [rdi + r9]
	add rax, 20
	test r15d, r15d
	mov ebx, 1
	cmovle ebx, r15d
	mov edx, 1
	mov ecx, r15d
	sub ecx, ebx
	cmp ecx, 31
	jb .L1d8f3
	test r15d, r15d
	cmovle edx, r15d
	sub edx, r15d
	add edx, r13d
	cmp edx, r13d
	jbe .L1db7b
.L1d8f3:
	mov rdx, r15
.L1d8f6:
	mov rbx, qword ptr [rbp - 80]
.L1d8fa:
	lea ecx, [rdx + 1]
	dec edx
	lea r9, [rdx + rbp]
	add r9, -64
	xor edi, edi
	mov rdx, rax
	.byte 0x0f,0x1f,0x40,0x00
.L1d910:
	movzx r10d, byte ptr [r9 + rdi]
	mov byte ptr [rdx], r10b
	inc rdx
	dec ecx
	dec rdi
	cmp ecx, 1
	jg .L1d910
	not rdi
	add rdi, rax
	mov rax, rdx
.L1d92e:
	mov byte ptr [rax], 44
	mov dword ptr [rdi + 2], 1635021600
	mov word ptr [rdi + 6], 25972
	mov byte ptr [rdi + 8], 32
	movzx ecx, byte ptr [rbp - 134]
	xor r9d, r9d
	.byte 0x0f,0x1f,0x40,0x00
.L1d950:
	mov rax, rcx
	mul r8
	shr rdx, 3
	lea rax, [rdx + rdx]
	lea rax, [rax + 4*rax]
	mov r10, rcx
	sub r10, rax
	movzx eax, byte ptr [rsi + r10]
	mov byte ptr [rbp + r9 - 64], al
	inc r9
	cmp rcx, 9
	mov rcx, rdx
	ja .L1d950
	test r9d, r9d
	mov edx, 1
	cmovle edx, r9d
	lea rax, [rdi + 9]
	mov ecx, r9d
	sub ecx, edx
	cmp ecx, 31
	jb .L1dd07
	movsxd rdx, r9d
	test rdx, rdx
	mov r10d, 1
	cmovle r10, rdx
	lea edx, [r9 - 1]
	sub r10d, r9d
	add r10d, r9d
	dec r10d
	cmp r10d, edx
	ja .L1dd07
	mov r12d, r14d
	lea rdx, [r9 - 1]
	test r9d, r9d
	mov r11d, 1
	cmovle r11d, r9d
	mov ebx, 1
	mov r10d, edx
	lea r14, [r10 + rbp]
	add r14, -63
	cmp rax, r14
	jae .L1da0c
	mov r14d, r9d
	sub r14d, r11d
	lea r11, [rdi + r14]
	add r11, 10
	sub r10, r14
	add r10, rbp
	add r10, -64
	cmp r10, r11
	jb .L1dd00
.L1da0c:
	inc rcx
	mov r11, rcx
	and r11, -32
	test r9d, r9d
	cmovle ebx, r9d
	mov r10d, r9d
	sub r10d, ebx
	inc r10
	and r10, -32
	mov r15, r9
	sub r15, r10
	lea r10, [rax + r11]
	sub r9d, ebx
	inc r9
	and r9, -32
	xor ebx, ebx
	pxor xmm0, xmm0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1da50:
	mov r14d, edx
	movdqu xmm1, xmmword ptr [rbp + r14 - 95]
	movdqu xmm2, xmmword ptr [rbp + r14 - 79]
	movdqa xmm3, xmm2
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm2, xmm0
	pshufd xmm2, xmm2, 78
	pshuflw xmm2, xmm2, 27
	pshufhw xmm2, xmm2, 27
	packuswb xmm2, xmm3
	movdqa xmm3, xmm1
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm1, xmm0
	pshufd xmm1, xmm1, 78
	pshuflw xmm1, xmm1, 27
	pshufhw xmm1, xmm1, 27
	packuswb xmm1, xmm3
	movdqu xmmword ptr [rdi + rbx + 9], xmm2
	movdqu xmmword ptr [rdi + rbx + 25], xmm1
	add rbx, 32
	add rdx, -32
	cmp r9, rbx
	jne .L1da50
	cmp rcx, r11
	jne .L1dcfa
	lea rdi, [rax + r11]
	dec rdi
	mov r14d, r12d
	mov rbx, qword ptr [rbp - 80]
	jmp .L1dd3b
.L1daf6:
	mov r15d, r14d
	movabs r10, 9223372036854775792
	and r10, r9
	mov ecx, r9d
	and ecx, 15
	lea rdx, [rax + r10]
	mov r11, r9
	and r11, -16
	xor ebx, ebx
	pxor xmm0, xmm0
	nop dword ptr [rax]
.L1db20:
	mov r14d, r8d
	movdqu xmm1, xmmword ptr [rbp + r14 - 79]
	movdqa xmm2, xmm1
	punpcklbw xmm2, xmm0
	pshufd xmm2, xmm2, 78
	pshuflw xmm2, xmm2, 27
	pshufhw xmm2, xmm2, 27
	punpckhbw xmm1, xmm0
	pshufd xmm1, xmm1, 78
	pshuflw xmm1, xmm1, 27
	pshufhw xmm1, xmm1, 27
	packuswb xmm1, xmm2
	movdqu xmmword ptr [rax + rbx], xmm1
	add rbx, 16
	add r8, -16
	cmp r11, rbx
	jne .L1db20
	cmp r9, r10
	mov r14d, r15d
	jne .L1d815
	jmp .L1d84a
.L1db7b:
	mov dword ptr [rbp - 68], r14d
	test r15d, r15d
	mov r14d, 1
	cmovle r14d, r15d
	test r10d, r10d
	mov ebx, 1
	cmovle ebx, r10d
	mov edx, r13d
	lea r13, [rdx + rbp]
	add r13, -63
	cmp rax, r13
	jae .L1dbda
	mov r13d, r15d
	sub r13d, r14d
	mov r14d, r10d
	sub r14d, ebx
	add r14, rdi
	lea rbx, [r9 + r14]
	add rbx, 21
	sub rdx, r13
	add rdx, rbp
	add rdx, -64
	cmp rdx, rbx
	jae .L1dbda
	mov rdx, r15
	mov r14d, dword ptr [rbp - 68]
	jmp .L1d8f6
.L1dbda:
	inc rcx
	mov r13, rcx
	and r13, -32
	mov rdx, r15
	sub rdx, r13
	test r10d, r10d
	mov eax, 1
	cmovle eax, r10d
	mov ebx, r10d
	sub ebx, eax
	inc rbx
	and rbx, -32
	add rbx, rdi
	lea rax, [r9 + rbx]
	add rax, 20
	test r15d, r15d
	mov ebx, 1
	cmovle ebx, r15d
	sub r15d, ebx
	inc r15
	and r15, -32
	mov rbx, -1
	pxor xmm0, xmm0
	.byte 0x66,0x90
.L1dc30:
	lea r14d, [r12 + rbx]
	movdqu xmm1, xmmword ptr [rbp + r14 - 95]
	movdqu xmm2, xmmword ptr [rbp + r14 - 79]
	movdqa xmm3, xmm2
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm2, xmm0
	pshufd xmm2, xmm2, 78
	pshuflw xmm2, xmm2, 27
	pshufhw xmm2, xmm2, 27
	packuswb xmm2, xmm3
	movdqa xmm3, xmm1
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm1, xmm0
	pshufd xmm1, xmm1, 78
	pshuflw xmm1, xmm1, 27
	pshufhw xmm1, xmm1, 27
	packuswb xmm1, xmm3
	movdqu xmmword ptr [r11 - 16], xmm2
	movdqu xmmword ptr [r11], xmm1
	add r11, 32
	lea r14, [r15 + rbx]
	add r14, -32
	add rbx, -32
	cmp r14, -1
	jne .L1dc30
	test r10d, r10d
	mov r11d, 1
	cmovle r11d, r10d
	cmp rcx, r13
	mov r14d, dword ptr [rbp - 68]
	mov rbx, qword ptr [rbp - 80]
	jne .L1d8fa
	sub r10d, r11d
	inc r10
	and r10, -32
	add rdi, r10
	add rdi, r9
	add rdi, 19
	jmp .L1d92e
.L1dcfa:
	mov r9, r15
	mov rax, r10
.L1dd00:
	mov r14d, r12d
	mov rbx, qword ptr [rbp - 80]
.L1dd07:
	lea ecx, [r9 + 1]
	dec r9d
	lea rdx, [r9 + rbp]
	add rdx, -64
	xor edi, edi
	mov r10, rax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1dd20:
	movzx r9d, byte ptr [rdx + rdi]
	mov byte ptr [r10], r9b
	inc r10
	dec ecx
	dec rdi
	cmp ecx, 1
	jg .L1dd20
	not rdi
	add rdi, rax
.L1dd3b:
	mov byte ptr [r10], 44
	movabs rax, 2338324151996147232
	mov qword ptr [rdi + 2], rax
	mov ecx, dword ptr [rbp - 160]
	xor r9d, r9d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1dd60:
	mov rax, rcx
	mul r8
	shr rdx, 3
	lea rax, [rdx + rdx]
	lea rax, [rax + 4*rax]
	mov r10, rcx
	sub r10, rax
	movzx eax, byte ptr [rsi + r10]
	mov byte ptr [rbp + r9 - 64], al
	inc r9
	cmp rcx, 9
	mov rcx, rdx
	ja .L1dd60
	test r9d, r9d
	mov ecx, 1
	cmovle ecx, r9d
	lea r15, [rdi + 10]
	mov eax, r9d
	sub eax, ecx
	cmp eax, 31
	jb .L1de11
	movsxd rcx, r9d
	test rcx, rcx
	mov edx, 1
	cmovle rdx, rcx
	lea ecx, [r9 - 1]
	sub edx, r9d
	add edx, r9d
	dec edx
	cmp edx, ecx
	ja .L1de11
	lea rcx, [r9 - 1]
	test r9d, r9d
	mov esi, 1
	cmovle esi, r9d
	mov r8d, 1
	mov edx, ecx
	lea r10, [rdx + rbp]
	add r10, -63
	cmp r15, r10
	jae .L1df65
	mov r10d, r9d
	sub r10d, esi
	lea rsi, [rdi + r10]
	add rsi, 11
	sub rdx, r10
	add rdx, rbp
	add rdx, -64
	cmp rdx, rsi
	jae .L1df65
.L1de11:
	mov rdx, r9
.L1de14:
	lea eax, [rdx + 1]
	dec edx
	lea rcx, [rdx + rbp]
	add rcx, -64
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1de30:
	movzx edx, byte ptr [rcx]
	mov byte ptr [r15], dl
	inc r15
	dec eax
	dec rcx
	cmp eax, 1
	jg .L1de30
.L1de43:
	movabs rdi, -8173188412727342808
	call begin_native_call_context
	mov rdi, rbx
	call add_native_call_argument
	call run_prepared_native_handler
	test rax, rax
	je .L1de7d
	mov rax, qword ptr [rax]
	test eax, eax
	lea rcx, [rip + aIsNotInTheGame]
	lea rax, [rip + aIsInTheGame]
	cmove rax, rcx
	jmp .L1de84
.L1de7d:
	lea rax, [rip + aIsNotInTheGame]
.L1de84:
	movzx ecx, byte ptr [rax]
	test cl, cl
	je .L1dea0
	inc rax
	.byte 0x66,0x90
.L1de90:
	mov byte ptr [r15], cl
	inc r15
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	jne .L1de90
.L1dea0:
	movabs rdi, -555929555457314191
	call begin_native_call_context
	mov rdi, rbx
	call add_native_call_argument
	call run_prepared_native_handler
	test rax, rax
	je .L1deda
	mov rax, qword ptr [rax]
	test eax, eax
	lea rcx, [rip + aNotValid]
	lea rax, [rip + aValid]
	cmove rax, rcx
	jmp .L1dee1
.L1deda:
	lea rax, [rip + aNotValid]
.L1dee1:
	movzx ecx, byte ptr [rax]
	test cl, cl
	je .L1df00
	inc rax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1def0:
	mov byte ptr [r15], cl
	inc r15
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	jne .L1def0
.L1df00:
	movabs rdi, 7073517059790620487
	call begin_native_call_context
	mov rdi, rbx
	call add_native_call_argument
	call run_prepared_native_handler
	test rax, rax
	je .L1df3a
	mov rax, qword ptr [rax]
	test eax, eax
	lea rcx, [rip + aNotLoaded]
	lea rax, [rip + aLoaded]
	cmove rax, rcx
	jmp .L1df41
.L1df3a:
	lea rax, [rip + aNotLoaded]
.L1df41:
	movzx ecx, byte ptr [rax]
	test cl, cl
	je .L1e771
	inc rax
	nop
.L1df50:
	mov byte ptr [r15], cl
	inc r15
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	jne .L1df50
	jmp .L1e771
.L1df65:
	inc rax
	mov rsi, rax
	and rsi, -32
	test r9d, r9d
	cmovle r8d, r9d
	mov r10d, r9d
	sub r10d, r8d
	inc r10
	and r10, -32
	mov rdx, r9
	sub rdx, r10
	add r15, rsi
	sub r9d, r8d
	inc r9
	and r9, -32
	xor r8d, r8d
	pxor xmm0, xmm0
	nop dword ptr [rax]
.L1dfa0:
	mov r10d, ecx
	movdqu xmm1, xmmword ptr [rbp + r10 - 95]
	movdqu xmm2, xmmword ptr [rbp + r10 - 79]
	movdqa xmm3, xmm2
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm2, xmm0
	pshufd xmm2, xmm2, 78
	pshuflw xmm2, xmm2, 27
	pshufhw xmm2, xmm2, 27
	packuswb xmm2, xmm3
	movdqa xmm3, xmm1
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm1, xmm0
	pshufd xmm1, xmm1, 78
	pshuflw xmm1, xmm1, 27
	pshufhw xmm1, xmm1, 27
	packuswb xmm1, xmm3
	movdqu xmmword ptr [rdi + r8 + 10], xmm2
	movdqu xmmword ptr [rdi + r8 + 26], xmm1
	add r8, 32
	add rcx, -32
	cmp r9, r8
	jne .L1dfa0
	cmp rax, rsi
	je .L1de43
	jmp .L1de14
.L1e03a:
	mov r9, r11
	mov rdi, rdx
.L1e040:
	lea eax, [r9 + 1]
	dec r9d
	add r9, rbp
	add r9, -64
	xor esi, esi
	mov rdx, rdi
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1e060:
	movzx r10d, byte ptr [r9 + rsi]
	mov byte ptr [rdx], r10b
	inc rdx
	dec eax
	dec rsi
	cmp eax, 1
	jg .L1e060
	not rsi
	add rsi, rdi
.L1e07b:
	mov byte ptr [rdx], 32
	movdqa xmm0, xmmword ptr [rip + log_block_16b160]
	movdqu xmmword ptr [rsi + 2], xmm0
	movabs rax, 2334385650090210913
	mov qword ptr [rsi + 18], rax
	xor edi, edi
	mov eax, ecx
	xor edx, edx
	div r8d
	mov ecx, eax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1e0b0:
	mov rax, rcx
	mul r15
	shr rdx, 3
	lea rax, [rdx + rdx]
	lea rax, [rax + 4*rax]
	mov r8, rcx
	sub r8, rax
	movzx eax, byte ptr [r14 + r8]
	mov byte ptr [rbp + rdi - 64], al
	inc rdi
	cmp rcx, 9
	mov rcx, rdx
	ja .L1e0b0
	test edi, edi
	mov edx, 1
	cmovle edx, edi
	lea rax, [rsi + 26]
	mov ecx, edi
	sub ecx, edx
	cmp ecx, 31
	jb .L1e23d
	movsxd rdx, edi
	test rdx, rdx
	mov r8d, 1
	cmovle r8, rdx
	lea edx, [rdi - 1]
	sub r8d, edi
	add r8d, edi
	dec r8d
	cmp r8d, edx
	ja .L1e23d
	lea rdx, [rdi - 1]
	test edi, edi
	mov r9d, 1
	cmovle r9d, edi
	mov r11d, 1
	mov r8d, edx
	lea r10, [r8 + rbp]
	add r10, -63
	cmp rax, r10
	jae .L1e164
	mov r10d, edi
	sub r10d, r9d
	lea r9, [rsi + r10]
	add r9, 27
	sub r8, r10
	add r8, rbp
	add r8, -64
	cmp r8, r9
	jb .L1e23d
.L1e164:
	inc rcx
	mov r9, rcx
	and r9, -32
	test edi, edi
	cmovle r11d, edi
	mov r8d, edi
	sub r8d, r11d
	inc r8
	and r8, -32
	mov r10, rdi
	sub r10, r8
	lea r8, [rax + r9]
	sub edi, r11d
	inc rdi
	and rdi, -32
	xor r11d, r11d
	pxor xmm0, xmm0
	.byte 0x0f,0x1f,0x40,0x00
.L1e1a0:
	mov ebx, edx
	movdqu xmm1, xmmword ptr [rbp + rbx - 95]
	movdqu xmm2, xmmword ptr [rbp + rbx - 79]
	movdqa xmm3, xmm2
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm2, xmm0
	pshufd xmm2, xmm2, 78
	pshuflw xmm2, xmm2, 27
	pshufhw xmm2, xmm2, 27
	packuswb xmm2, xmm3
	movdqa xmm3, xmm1
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm1, xmm0
	pshufd xmm1, xmm1, 78
	pshuflw xmm1, xmm1, 27
	pshufhw xmm1, xmm1, 27
	packuswb xmm1, xmm3
	movdqu xmmword ptr [rsi + r11 + 26], xmm2
	movdqu xmmword ptr [rsi + r11 + 42], xmm1
	add r11, 32
	add rdx, -32
	cmp rdi, r11
	jne .L1e1a0
	cmp rcx, r9
	jne .L1e237
	lea rsi, [rax + r9]
	dec rsi
	jmp .L1e26a
.L1e237:
	mov rdi, r10
	mov rax, r8
.L1e23d:
	lea ecx, [rdi + 1]
	dec edi
	lea rdx, [rdi + rbp]
	add rdx, -64
	xor esi, esi
	mov r8, rax
	nop
.L1e250:
	movzx edi, byte ptr [rdx + rsi]
	mov byte ptr [r8], dil
	inc r8
	dec ecx
	dec rsi
	cmp ecx, 1
	jg .L1e250
	not rsi
	add rsi, rax
.L1e26a:
	mov byte ptr [r8], 44
	movabs rax, 8028918818672243744
	mov qword ptr [rsi + 2], rax
	mov dword ptr [rsi + 10], 1953719671
	mov byte ptr [rsi + 14], 32
	mov ecx, dword ptr [rip + log_int_22603c]
	xor edi, edi
	nop
.L1e290:
	mov rax, rcx
	mul r15
	shr rdx, 3
	lea rax, [rdx + rdx]
	lea rax, [rax + 4*rax]
	mov r8, rcx
	sub r8, rax
	movzx eax, byte ptr [r14 + r8]
	mov byte ptr [rbp + rdi - 64], al
	inc rdi
	cmp rcx, 9
	mov rcx, rdx
	ja .L1e290
	test edi, edi
	mov edx, 1
	cmovle edx, edi
	lea rax, [rsi + 15]
	mov ecx, edi
	sub ecx, edx
	cmp ecx, 31
	jb .L1e420
	movsxd rdx, edi
	test rdx, rdx
	mov r8d, 1
	cmovle r8, rdx
	lea edx, [rdi - 1]
	sub r8d, edi
	add r8d, edi
	dec r8d
	cmp r8d, edx
	ja .L1e420
	lea rdx, [rdi - 1]
	test edi, edi
	mov r9d, 1
	cmovle r9d, edi
	mov r10d, 1
	mov r8d, edx
	lea r11, [r8 + rbp]
	add r11, -63
	cmp rax, r11
	jae .L1e344
	mov r11d, edi
	sub r11d, r9d
	lea r9, [rsi + r11]
	add r9, 16
	sub r8, r11
	add r8, rbp
	add r8, -64
	cmp r8, r9
	jb .L1e420
.L1e344:
	inc rcx
	mov r8, rcx
	and r8, -32
	test edi, edi
	cmovle r10d, edi
	mov r11d, edi
	sub r11d, r10d
	inc r11
	and r11, -32
	mov r9, rdi
	sub r9, r11
	lea r13, [rax + r8]
	sub edi, r10d
	inc rdi
	and rdi, -32
	xor r10d, r10d
	pxor xmm0, xmm0
	.byte 0x0f,0x1f,0x40,0x00
.L1e380:
	mov r11d, edx
	movdqu xmm1, xmmword ptr [rbp + r11 - 95]
	movdqu xmm2, xmmword ptr [rbp + r11 - 79]
	movdqa xmm3, xmm2
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm2, xmm0
	pshufd xmm2, xmm2, 78
	pshuflw xmm2, xmm2, 27
	pshufhw xmm2, xmm2, 27
	packuswb xmm2, xmm3
	movdqa xmm3, xmm1
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm1, xmm0
	pshufd xmm1, xmm1, 78
	pshuflw xmm1, xmm1, 27
	pshufhw xmm1, xmm1, 27
	packuswb xmm1, xmm3
	movdqu xmmword ptr [rsi + r10 + 15], xmm2
	movdqu xmmword ptr [rsi + r10 + 31], xmm1
	add r10, 32
	add rdx, -32
	cmp rdi, r10
	jne .L1e380
	cmp rcx, r8
	jne .L1e41a
	lea r12, [rax + r8]
	dec r12
	jmp .L1e45c
.L1e41a:
	mov rdi, r9
	mov rax, r13
.L1e420:
	lea ecx, [rdi + 1]
	dec edi
	lea rdx, [rdi + rbp]
	add rdx, -64
	xor r12d, r12d
	mov r13, rax
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1e440:
	movzx esi, byte ptr [rdx + r12]
	mov byte ptr [r13], sil
	inc r13
	dec ecx
	dec r12
	cmp ecx, 1
	jg .L1e440
	not r12
	add r12, rax
.L1e45c:
	call get_pending_ped_counts
	mov ecx, edx
	mov byte ptr [r13], 59
	movabs rdx, 7521328472533331232
	mov qword ptr [r12 + 2], rdx
	mov dword ptr [r12 + 10], 543449445
	mov esi, eax
	xor edi, edi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1e490:
	mov rax, rsi
	mul r15
	shr rdx, 3
	lea rax, [rdx + rdx]
	lea rax, [rax + 4*rax]
	mov r8, rsi
	sub r8, rax
	movzx eax, byte ptr [r14 + r8]
	mov byte ptr [rbp + rdi - 64], al
	inc rdi
	cmp rsi, 9
	mov rsi, rdx
	ja .L1e490
	test edi, edi
	mov esi, 1
	cmovle esi, edi
	lea rax, [r12 + 14]
	mov edx, edi
	sub edx, esi
	cmp edx, 31
	jb .L1e61d
	movsxd rsi, edi
	test rsi, rsi
	mov r8d, 1
	cmovle r8, rsi
	lea esi, [rdi - 1]
	sub r8d, edi
	add r8d, edi
	dec r8d
	cmp r8d, esi
	ja .L1e61d
	lea rsi, [rdi - 1]
	test edi, edi
	mov r9d, 1
	cmovle r9d, edi
	mov r11d, 1
	mov r8d, esi
	lea r10, [r8 + rbp]
	add r10, -63
	cmp rax, r10
	jae .L1e545
	mov r10d, edi
	sub r10d, r9d
	lea r9, [r12 + r10]
	add r9, 15
	sub r8, r10
	add r8, rbp
	add r8, -64
	cmp r8, r9
	jb .L1e61d
.L1e545:
	inc rdx
	mov r9, rdx
	and r9, -32
	test edi, edi
	cmovle r11d, edi
	mov r8d, edi
	sub r8d, r11d
	inc r8
	and r8, -32
	mov r10, rdi
	sub r10, r8
	lea r8, [rax + r9]
	sub edi, r11d
	inc rdi
	and rdi, -32
	xor r11d, r11d
	pxor xmm0, xmm0
	nop dword ptr [rax]
.L1e580:
	mov ebx, esi
	movdqu xmm1, xmmword ptr [rbp + rbx - 95]
	movdqu xmm2, xmmword ptr [rbp + rbx - 79]
	movdqa xmm3, xmm2
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm2, xmm0
	pshufd xmm2, xmm2, 78
	pshuflw xmm2, xmm2, 27
	pshufhw xmm2, xmm2, 27
	packuswb xmm2, xmm3
	movdqa xmm3, xmm1
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm1, xmm0
	pshufd xmm1, xmm1, 78
	pshuflw xmm1, xmm1, 27
	pshufhw xmm1, xmm1, 27
	packuswb xmm1, xmm3
	movdqu xmmword ptr [r12 + r11 + 14], xmm2
	movdqu xmmword ptr [r12 + r11 + 30], xmm1
	add r11, 32
	add rsi, -32
	cmp rdi, r11
	jne .L1e580
	cmp rdx, r9
	jne .L1e617
	lea rsi, [rax + r9]
	dec rsi
	jmp .L1e64b
.L1e617:
	mov rdi, r10
	mov rax, r8
.L1e61d:
	lea edx, [rdi + 1]
	dec edi
	add rdi, rbp
	add rdi, -64
	xor esi, esi
	mov r8, rax
	.byte 0x66,0x90
.L1e630:
	movzx r9d, byte ptr [rdi + rsi]
	mov byte ptr [r8], r9b
	inc r8
	dec edx
	dec rsi
	cmp edx, 1
	jg .L1e630
	not rsi
	add rsi, rax
.L1e64b:
	mov byte ptr [r8], 44
	movabs rax, 7234316355399672864
	mov qword ptr [rsi + 2], rax
	mov byte ptr [rsi + 10], 32
	mov ecx, ecx
	xor edi, edi
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1e670:
	mov rax, rcx
	mul r15
	shr rdx, 3
	lea rax, [rdx + rdx]
	lea rax, [rax + 4*rax]
	mov r8, rcx
	sub r8, rax
	movzx eax, byte ptr [r14 + r8]
	mov byte ptr [rbp + rdi - 64], al
	inc rdi
	cmp rcx, 9
	mov rcx, rdx
	ja .L1e670
	test edi, edi
	mov ecx, 1
	cmovle ecx, edi
	lea r15, [rsi + 11]
	mov eax, edi
	sub eax, ecx
	cmp eax, 31
	jae .L1e6bd
	mov rdx, rdi
	mov r14d, dword ptr [rbp - 68]
	jmp .L1e726
.L1e6bd:
	movsxd rcx, edi
	test rcx, rcx
	mov edx, 1
	cmovle rdx, rcx
	lea ecx, [rdi - 1]
	sub edx, edi
	add edx, edi
	dec edx
	cmp edx, ecx
	mov r14d, dword ptr [rbp - 68]
	ja .L1e723
	lea rcx, [rdi - 1]
	test edi, edi
	mov r8d, 1
	cmovle r8d, edi
	mov r9d, 1
	mov edx, ecx
	lea r10, [rdx + rbp]
	add r10, -63
	cmp r15, r10
	jae .L1e796
	mov r10d, edi
	sub r10d, r8d
	lea r8, [rsi + r10]
	add r8, 12
	sub rdx, r10
	add rdx, rbp
	add rdx, -64
	cmp rdx, r8
	jae .L1e796
.L1e723:
	mov rdx, rdi
.L1e726:
	lea eax, [rdx + 1]
	dec edx
	lea rcx, [rdx + rbp]
	add rcx, -64
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1e740:
	movzx edx, byte ptr [rcx]
	mov byte ptr [r15], dl
	inc r15
	dec eax
	dec rcx
	cmp eax, 1
	jg .L1e740
.L1e753:
	mov dword ptr [rip + log_int_22603c], 0
	mov dword ptr [rip + log_int_226038], 0
	mov dword ptr [rip + log_int_226034], 0
.L1e771:
	mov byte ptr [r15], 0
	lea rdi, [rbp - 400]
	call write_log_line
.L1e781:
	mov eax, r14d
	add rsp, 360
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1e796:
	inc rax
	mov r8, rax
	and r8, -32
	test edi, edi
	cmovle r9d, edi
	mov r10d, edi
	sub r10d, r9d
	inc r10
	and r10, -32
	mov rdx, rdi
	sub rdx, r10
	add r15, r8
	sub edi, r9d
	inc rdi
	and rdi, -32
	xor r9d, r9d
	pxor xmm0, xmm0
	nop dword ptr [rax]
.L1e7d0:
	mov r10d, ecx
	movdqu xmm1, xmmword ptr [rbp + r10 - 95]
	movdqu xmm2, xmmword ptr [rbp + r10 - 79]
	movdqa xmm3, xmm2
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm2, xmm0
	pshufd xmm2, xmm2, 78
	pshuflw xmm2, xmm2, 27
	pshufhw xmm2, xmm2, 27
	packuswb xmm2, xmm3
	movdqa xmm3, xmm1
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm1, xmm0
	pshufd xmm1, xmm1, 78
	pshuflw xmm1, xmm1, 27
	pshufhw xmm1, xmm1, 27
	packuswb xmm1, xmm3
	movdqu xmmword ptr [rsi + r9 + 11], xmm2
	movdqu xmmword ptr [rsi + r9 + 27], xmm1
	add r9, 32
	add rcx, -32
	cmp rdi, r9
	jne .L1e7d0
	cmp rax, r8
	je .L1e753
	jmp .L1e726
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size log_spawn_result, . - log_spawn_result
.endif

// Copies the timing counters into the caller's record and resets them.
.ifndef FROM_C_get_frame_timing_report
	.section .text.get_frame_timing_report,"ax",@progbits
	.globl get_frame_timing_report
	.type get_frame_timing_report,@function
get_frame_timing_report:
	push rbp
	mov rbp, rsp
	rdtsc
	shl rdx, 32
	or rdx, rax
	mov rax, rdx
	sub rax, qword ptr [rip + long_2260b8]
	cmp rax, qword ptr [rip + data_226068]
	jbe .L25a00
	mov qword ptr [rip + data_226068], rax
	mov rax, qword ptr [rip + long_2260c0]
	mov qword ptr [rip + block_226070], rax
	mov qword ptr [rip + data_226078], 0
.L25a00:
	movups xmm0, xmmword ptr [rip + block_226070]
	movups xmmword ptr [rdi + 48], xmm0
	movups xmm0, xmmword ptr [rip + block_226060]
	movups xmmword ptr [rdi + 32], xmm0
	movups xmm0, xmmword ptr [rip + block_226050]
	movups xmmword ptr [rdi + 16], xmm0
	movups xmm0, xmmword ptr [rip + block_226040]
	movups xmmword ptr [rdi], xmm0
	mov rax, rdx
	sub rax, qword ptr [rip + log_long_2260b0]
	mov qword ptr [rdi + 8], rax
	movaps xmm0, xmmword ptr [rip + block_226860]
	movups xmmword ptr [rdi + 64], xmm0
	mov qword ptr [rip + block_226860], 0
	mov dword ptr [rip + data_226868], 0
	movaps xmm0, xmmword ptr [rip + block_226870]
	movups xmmword ptr [rdi + 80], xmm0
	mov qword ptr [rip + block_226870], 0
	mov dword ptr [rip + data_226878], 0
	movaps xmm0, xmmword ptr [rip + block_226880]
	movups xmmword ptr [rdi + 96], xmm0
	mov qword ptr [rip + block_226880], 0
	mov dword ptr [rip + data_226888], 0
	mov qword ptr [rip + long_2260b8], rdx
	mov qword ptr [rip + log_long_2260b0], rdx
	mov qword ptr [rip + long_2260c0], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rip + block_226040], xmm0
	movups xmmword ptr [rip + block_226050], xmm0
	movups xmmword ptr [rip + block_226060], xmm0
	movups xmmword ptr [rip + block_226070], xmm0
	movups xmmword ptr [rip + log_block_226080], xmm0
	movups xmmword ptr [rip + log_block_226090], xmm0
	movups xmmword ptr [rip + log_block_2260a0], xmm0
	cmp dword ptr [rdi + 16], 0
	je .L25f70
	movaps xmmword ptr [rip + block_2260d0], xmm0
	mov qword ptr [rip + log_long_2260e0], 0
	movups xmmword ptr [rip + log_block_2260e8], xmm0
	mov qword ptr [rip + log_long_2260f8], 0
	movaps xmmword ptr [rip + log_block_226100], xmm0
	mov qword ptr [rip + log_long_226110], 0
	movups xmmword ptr [rip + log_block_226118], xmm0
	mov qword ptr [rip + log_long_226128], 0
	movaps xmmword ptr [rip + log_block_226130], xmm0
	mov qword ptr [rip + log_long_226140], 0
	movups xmmword ptr [rip + log_block_226148], xmm0
	mov qword ptr [rip + log_long_226158], 0
	movaps xmmword ptr [rip + log_block_226160], xmm0
	mov qword ptr [rip + log_long_226170], 0
	movups xmmword ptr [rip + log_block_226178], xmm0
	mov qword ptr [rip + log_long_226188], 0
	movaps xmmword ptr [rip + log_block_226190], xmm0
	mov qword ptr [rip + log_long_2261a0], 0
	movups xmmword ptr [rip + log_block_2261a8], xmm0
	mov qword ptr [rip + log_long_2261b8], 0
	movaps xmmword ptr [rip + log_block_2261c0], xmm0
	mov qword ptr [rip + log_long_2261d0], 0
	movups xmmword ptr [rip + log_block_2261d8], xmm0
	mov qword ptr [rip + log_long_2261e8], 0
	movaps xmmword ptr [rip + log_block_2261f0], xmm0
	mov qword ptr [rip + log_long_226200], 0
	movups xmmword ptr [rip + log_block_226208], xmm0
	mov qword ptr [rip + log_long_226218], 0
	movaps xmmword ptr [rip + log_block_226220], xmm0
	mov qword ptr [rip + log_long_226230], 0
	movups xmmword ptr [rip + log_block_226238], xmm0
	mov qword ptr [rip + log_long_226248], 0
	movaps xmmword ptr [rip + log_block_226250], xmm0
	mov qword ptr [rip + log_long_226260], 0
	movups xmmword ptr [rip + log_block_226268], xmm0
	mov qword ptr [rip + log_long_226278], 0
	movaps xmmword ptr [rip + log_block_226280], xmm0
	mov qword ptr [rip + log_long_226290], 0
	movups xmmword ptr [rip + log_block_226298], xmm0
	mov qword ptr [rip + log_long_2262a8], 0
	movaps xmmword ptr [rip + log_block_2262b0], xmm0
	mov qword ptr [rip + log_long_2262c0], 0
	movups xmmword ptr [rip + log_block_2262c8], xmm0
	mov qword ptr [rip + log_long_2262d8], 0
	movaps xmmword ptr [rip + log_block_2262e0], xmm0
	mov qword ptr [rip + log_long_2262f0], 0
	movups xmmword ptr [rip + log_block_2262f8], xmm0
	mov qword ptr [rip + log_long_226308], 0
	movaps xmmword ptr [rip + log_block_226310], xmm0
	mov qword ptr [rip + log_long_226320], 0
	movups xmmword ptr [rip + log_block_226328], xmm0
	mov qword ptr [rip + log_long_226338], 0
	movaps xmmword ptr [rip + log_block_226340], xmm0
	mov qword ptr [rip + log_long_226350], 0
	movups xmmword ptr [rip + log_block_226358], xmm0
	mov qword ptr [rip + log_long_226368], 0
	movaps xmmword ptr [rip + log_block_226370], xmm0
	mov qword ptr [rip + log_long_226380], 0
	movups xmmword ptr [rip + log_block_226388], xmm0
	mov qword ptr [rip + log_long_226398], 0
	movaps xmmword ptr [rip + log_block_2263a0], xmm0
	mov qword ptr [rip + log_long_2263b0], 0
	movups xmmword ptr [rip + log_block_2263b8], xmm0
	mov qword ptr [rip + log_long_2263c8], 0
	movaps xmmword ptr [rip + log_block_2263d0], xmm0
	mov qword ptr [rip + log_long_2263e0], 0
	movups xmmword ptr [rip + log_block_2263e8], xmm0
	mov qword ptr [rip + log_long_2263f8], 0
	movaps xmmword ptr [rip + log_block_226400], xmm0
	mov qword ptr [rip + log_long_226410], 0
	movups xmmword ptr [rip + log_block_226418], xmm0
	mov qword ptr [rip + log_long_226428], 0
	movaps xmmword ptr [rip + log_block_226430], xmm0
	mov qword ptr [rip + log_long_226440], 0
	movups xmmword ptr [rip + log_block_226448], xmm0
	mov qword ptr [rip + log_long_226458], 0
	movaps xmmword ptr [rip + log_block_226460], xmm0
	mov qword ptr [rip + log_long_226470], 0
	movups xmmword ptr [rip + log_block_226478], xmm0
	mov qword ptr [rip + log_long_226488], 0
	movaps xmmword ptr [rip + log_block_226490], xmm0
	mov qword ptr [rip + log_long_2264a0], 0
	movups xmmword ptr [rip + log_block_2264a8], xmm0
	mov qword ptr [rip + log_long_2264b8], 0
	movaps xmmword ptr [rip + log_block_2264c0], xmm0
	mov qword ptr [rip + log_long_2264d0], 0
	movups xmmword ptr [rip + log_block_2264d8], xmm0
	mov qword ptr [rip + log_long_2264e8], 0
	movaps xmmword ptr [rip + log_block_2264f0], xmm0
	mov qword ptr [rip + log_long_226500], 0
	movups xmmword ptr [rip + log_block_226508], xmm0
	mov qword ptr [rip + log_long_226518], 0
	movaps xmmword ptr [rip + log_block_226520], xmm0
	mov qword ptr [rip + log_long_226530], 0
	movups xmmword ptr [rip + log_block_226538], xmm0
	mov qword ptr [rip + log_long_226548], 0
	movaps xmmword ptr [rip + log_block_226550], xmm0
	mov qword ptr [rip + log_long_226560], 0
	movups xmmword ptr [rip + log_block_226568], xmm0
	mov qword ptr [rip + log_long_226578], 0
	movaps xmmword ptr [rip + log_block_226580], xmm0
	mov qword ptr [rip + log_long_226590], 0
	movups xmmword ptr [rip + log_block_226598], xmm0
	mov qword ptr [rip + log_long_2265a8], 0
	movaps xmmword ptr [rip + log_block_2265b0], xmm0
	mov qword ptr [rip + log_long_2265c0], 0
	movups xmmword ptr [rip + log_block_2265c8], xmm0
	mov qword ptr [rip + log_long_2265d8], 0
	movaps xmmword ptr [rip + log_block_2265e0], xmm0
	mov qword ptr [rip + log_long_2265f0], 0
	movups xmmword ptr [rip + log_block_2265f8], xmm0
	mov qword ptr [rip + log_long_226608], 0
	movaps xmmword ptr [rip + log_block_226610], xmm0
	mov qword ptr [rip + log_long_226620], 0
	movups xmmword ptr [rip + log_block_226628], xmm0
	mov qword ptr [rip + log_long_226638], 0
	movaps xmmword ptr [rip + log_block_226640], xmm0
	mov qword ptr [rip + log_long_226650], 0
	movups xmmword ptr [rip + log_block_226658], xmm0
	mov qword ptr [rip + log_long_226668], 0
	movaps xmmword ptr [rip + log_block_226670], xmm0
	mov qword ptr [rip + log_long_226680], 0
	movups xmmword ptr [rip + log_block_226688], xmm0
	mov qword ptr [rip + log_long_226698], 0
	movaps xmmword ptr [rip + log_block_2266a0], xmm0
	mov qword ptr [rip + log_long_2266b0], 0
	movups xmmword ptr [rip + log_block_2266b8], xmm0
	mov qword ptr [rip + log_long_2266c8], 0
.L25f70:
	mov rax, rdi
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_frame_timing_report, . - get_frame_timing_report
.endif

// Writes a line of text to the host's log.
.ifndef FROM_C_write_log_line_39870
	.section .text.write_log_line_39870,"ax",@progbits
	.globl write_log_line_39870
	.type write_log_line_39870,@function
write_log_line_39870:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp write_log_line
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size write_log_line_39870, . - write_log_line_39870
.endif

// Takes one of 32 slots that track the running mods.
.ifndef FROM_C_register_mod_slot
	.section .text.register_mod_slot,"ax",@progbits
	.globl register_mod_slot
	.type register_mod_slot,@function
register_mod_slot:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, dword ptr [rip + int_203d50]
	xor eax, eax
	cmp r14, 32
	je .L44cf5
	mov rsi, rdi
	lea rax, [r14 + 2*r14]
	shl rax, 6
	lea rcx, [rip + long_203d40]
	lea rbx, [rax + rcx]
	add rbx, 352
	mov edx, 95
	mov rdi, rbx
	call strncpy
	lea eax, [r14 + 1]
	mov dword ptr [rip + int_203d50], eax
	mov dword ptr [rbx + 96], 0
	lock
	inc dword ptr [rip + log_int_203d54]
	mov eax, dword ptr [rip + int_203d50]
.L44cf5:
	pop rbx
	pop r14
	pop rbp
	ret
	.size register_mod_slot, . - register_mod_slot
.endif

// Stores the module record of a mod slot.
.ifndef FROM_C_set_mod_module
	.section .text.set_mod_module,"ax",@progbits
	.globl set_mod_module
	.type set_mod_module,@function
set_mod_module:
	push rbp
	mov rbp, rsp
	test edi, edi
	je .L44d0f
	dec edi
	lea rax, [rip + log_data_2a3150]
	mov qword ptr [rax + 8*rdi], rsi
.L44d0f:
	pop rbp
	ret
	.size set_mod_module, . - set_mod_module
.endif

// Marks a mod slot as started or done and bumps the change count.
.ifndef FROM_C_mark_mod_slot_finished
	.section .text.mark_mod_slot_finished,"ax",@progbits
	.globl mark_mod_slot_finished
	.type mark_mod_slot_finished,@function
mark_mod_slot_finished:
	push rbp
	mov rbp, rsp
	test edi, edi
	je .L44d3c
	dec edi
	lea rax, [rdi + 2*rdi]
	shl rax, 6
	lea rcx, [rip + long_203d40]
	mov dword ptr [rax + rcx + 448], 1
	lock
	inc dword ptr [rip + log_int_203d54]
.L44d3c:
	pop rbp
	ret
	.size mark_mod_slot_finished, . - mark_mod_slot_finished
.endif

// Formats why a mod does not run, logs it and marks the slot failed.
.ifndef FROM_C_report_mod_not_running
	.section .text.report_mod_not_running,"ax",@progbits
	.globl report_mod_not_running
	.type report_mod_not_running,@function
report_mod_not_running:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 304
	mov r10, rsi
	mov ebx, edi
	lea rsi, [rbp - 320]
	mov qword ptr [rsi + 16], rdx
	mov qword ptr [rsi + 24], rcx
	mov qword ptr [rsi + 32], r8
	mov qword ptr [rsi + 40], r9
	test al, al
	je .L44da4
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 256], xmm1
	movaps xmmword ptr [rbp - 240], xmm2
	movaps xmmword ptr [rbp - 224], xmm3
	movaps xmmword ptr [rbp - 208], xmm4
	movaps xmmword ptr [rbp - 192], xmm5
	movaps xmmword ptr [rbp - 176], xmm6
	movaps xmmword ptr [rbp - 160], xmm7
.L44da4:
	lea rcx, [rbp - 48]
	mov qword ptr [rcx + 16], rsi
	lea rax, [rbp + 16]
	mov qword ptr [rcx + 8], rax
	movabs rax, 206158430224
	mov qword ptr [rcx], rax
	lea r14, [rbp - 144]
	mov esi, 92
	mov rdi, r14
	mov rdx, r10
	call import_thunk_libc_0e0
	lea rdi, [rbp - 20]
	mov esi, ebx
	xor edx, edx
	call enter_mod_context
	lea rdi, [rip + aDoesNotRunS]
	mov rsi, r14
	xor eax, eax
	call write_log_line_cc1cc
	test ebx, ebx
	je .L44e33
	dec ebx
	lea rax, [rbx + 2*rbx]
	shl rax, 6
	lea rcx, [rip + long_203d40]
	lea rbx, [rax + rcx]
	add rbx, 452
	lea rsi, [rbp - 144]
	mov rdi, rbx
	call copy_string_bounded_import
	mov dword ptr [rbx - 4], 2
	lock
	inc dword ptr [rip + log_int_203d54]
.L44e33:
	lea rdi, [rbp - 20]
	call leave_mod_context
	add rsp, 304
	pop rbx
	pop r14
	pop rbp
	ret
	.size report_mod_not_running, . - report_mod_not_running
.endif

// Makes a mod the current one on this thread and adds up its time.
.ifndef FROM_C_enter_mod_context
	.section .text.enter_mod_context,"ax",@progbits
	.globl enter_mod_context
	.type enter_mod_context,@function
enter_mod_context:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edx
	mov r14d, esi
	mov r15, rdi
	cmp dword ptr [rip + long_203d40], 0
	je .L44e7f
	mov r12, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	xor ecx, ecx
	cmp r12, rax
	jne .L44e81
	mov ecx, dword ptr [rip + long_203d40]
	jmp .L44e81
.L44e7f:
	xor ecx, ecx
.L44e81:
	mov dword ptr [r15], ecx
	test r14d, r14d
	je .L44eec
	shl ebx, 8
	or ebx, r14d
	call get_thread_block_pointer
	mov rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + long_203d68], rcx
	jne .L44ed2
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .L44ed2
	mov rsi, rdx
	sub rsi, qword ptr [rip + long_2a3250]
	dec eax
	lea rdi, [rip + data_2a3260]
	add qword ptr [rdi + 8*rax], rsi
	add qword ptr [rip + long_2056c8], rsi
.L44ed2:
	mov qword ptr [rip + long_2a3250], rdx
	mov qword ptr [rip + long_203d68], rcx
	mov dword ptr [rip + long_203d40], ebx
	mov dword ptr [rip + data_203d44], ebx
.L44eec:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size enter_mod_context, . - enter_mod_context
.endif

// Restores the previous current mod after a call into one.
.ifndef FROM_C_leave_mod_context
	.section .text.leave_mod_context,"ax",@progbits
	.globl leave_mod_context
	.type leave_mod_context,@function
leave_mod_context:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, dword ptr [rdi]
	call get_thread_block_pointer
	mov rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + long_203d68], rcx
	jne .L44f41
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .L44f41
	mov rsi, rdx
	sub rsi, qword ptr [rip + long_2a3250]
	dec eax
	lea rdi, [rip + data_2a3260]
	add qword ptr [rdi + 8*rax], rsi
	add qword ptr [rip + long_2056c8], rsi
.L44f41:
	mov qword ptr [rip + long_2a3250], rdx
	mov qword ptr [rip + long_203d68], rcx
	mov dword ptr [rip + long_203d40], ebx
	test ebx, ebx
	je .L44f5f
	mov dword ptr [rip + data_203d44], ebx
.L44f5f:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size leave_mod_context, . - leave_mod_context
.endif

// Records that the program ended by itself with code 0.
.ifndef FROM_C_note_game_ended_itself
	.section .text.note_game_ended_itself,"ax",@progbits
	.globl note_game_ended_itself
	.type note_game_ended_itself,@function
note_game_ended_itself:
	movups xmm0, xmmword ptr [rip + log_data_164724]
	movups xmmword ptr [rip + log_data_203e1c], xmm0
	movups xmm0, xmmword ptr [rip + log_block_164718]
	movups xmmword ptr [rip + log_block_203e10], xmm0
	movups xmm0, xmmword ptr [rip + log_block_164708]
	movups xmmword ptr [rip + log_block_203e00], xmm0
	cmp dword ptr [rip + long_203d40], 0
	.byte 0x74,0x29
	.size note_game_ended_itself, . - note_game_ended_itself
.endif

// Stores which mod was running when the program ended.
.ifndef FROM_C_record_exit_mod
	.section .text.record_exit_mod,"ax",@progbits
	.globl record_exit_mod
	.type record_exit_mod,@function
record_exit_mod:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	xor ecx, ecx
	cmp rbx, rax
	movzx eax, byte ptr [rip + long_203d40]
	cmovne eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	jmp .L44fc4
	.globl inside_44fc2
inside_44fc2:
	xor eax, eax
.L44fc4:
	mov dword ptr [rip + log_int_203d4c], eax
	mov dword ptr [rip + log_int_203d48], 2
	ret
	.size record_exit_mod, . - record_exit_mod
.endif

// Returns the mod number when mods are registered, else zero.
.ifndef FROM_C_find_current_caller_mod
	.section .text.find_current_caller_mod,"ax",@progbits
	.globl find_current_caller_mod
	.type find_current_caller_mod,@function
find_current_caller_mod:
	mov ecx, dword ptr [rip + int_203d50]
	test rcx, rcx
	.byte 0x74,0x3d
	.size find_current_caller_mod, . - find_current_caller_mod
.endif

// Returns the number of the mod whose image contains an address.
.ifndef FROM_C_find_mod_by_address
	.section .text.find_mod_by_address,"ax",@progbits
	.globl find_mod_by_address
	.type find_mod_by_address,@function
find_mod_by_address:
	push rbp
	mov rbp, rsp
	shl rcx, 3
	mov eax, 1
	xor edx, edx
	lea rsi, [rip + log_data_2a3150]
.L44ff6:
	mov r8, qword ptr [rdx + rsi]
	test r8, r8
	je .L4500e
	mov r9, rdi
	sub r9, qword ptr [r8]
	mov r8d, dword ptr [r8 + 8]
	cmp r9, r8
	jb .L4501b
.L4500e:
	inc eax
	add rdx, 8
	cmp rcx, rdx
	jne .L44ff6
	xor eax, eax
.L4501b:
	pop rbp
	ret
	.globl inside_4501d
inside_4501d:
	xor eax, eax
	ret
	.size find_mod_by_address, . - find_mod_by_address
.endif

// Unsure: tells whether an address is below a fixed table of the host.
.ifndef FROM_C_is_below_host_limit
	.section .text.is_below_host_limit,"ax",@progbits
	.globl is_below_host_limit
	.type is_below_host_limit,@function
is_below_host_limit:
	push rbp
	mov rbp, rsp
	lea rax, [rip + mod_host_header]
	sub rdi, rax
	lea rcx, [rip + log_data_13c2b8]
	sub rcx, rax
	cmp rdi, rcx
	setb al
	pop rbp
	ret
	.size is_below_host_limit, . - is_below_host_limit
.endif

// Names the module and offset of an address, mod or game.
.ifndef FROM_C_describe_code_address
	.section .text.describe_code_address,"ax",@progbits
	.globl describe_code_address
	.type describe_code_address,@function
describe_code_address:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdx
	mov r15, rdi
	mov eax, dword ptr [rip + int_203d50]
	test rax, rax
	je .L450a6
	mov r8d, esi
	shl rax, 3
	lea r12, [rip + data_203ea0]
	mov r14d, 1
	xor ecx, ecx
	lea rdx, [rip + log_data_2a3150]
.L4507c:
	mov rsi, qword ptr [rcx + rdx]
	test rsi, rsi
	je .L45093
	mov rdi, r15
	sub rdi, qword ptr [rsi]
	mov esi, dword ptr [rsi + 8]
	cmp rdi, rsi
	jb .L450f6
.L45093:
	add rcx, 8
	add r12, 192
	inc r14d
	cmp rax, rcx
	jne .L4507c
.L450a6:
	lea rax, [rip + mod_host_header]
	mov r13, r15
	sub r13, rax
	lea rcx, [rip + log_data_13c2b8]
	sub rcx, rax
	xor r14d, r14d
	cmp r13, rcx
	jae .L450d1
	lea rcx, [rip + aGoodloader]
	jmp .L4516c
.L450d1:
	mov rax, qword ptr [rip + inside_1c0]
	mov r13, r15
	sub r13, rax
	mov rcx, qword ptr [rip + inside_1c8]
	sub rcx, rax
	cmp r13, rcx
	jae .L45136
	lea rcx, [rip + aGame]
	jmp .L4516c
.L450f6:
	mov rdi, qword ptr [rcx + rdx]
	mov r13, r15
	sub r13, qword ptr [rdi]
	mov rsi, r15
	mov r15d, r8d
	call find_function_table_entry
	test r15b, r15b
	je .L4511c
	test rax, rax
	je .L4518c
	mov eax, dword ptr [rax]
	cmp r13, rax
	je .L4518c
.L4511c:
	mov rdi, r12
	mov esi, 47
	call strrchr
	lea rcx, [rax + 1]
	test rax, rax
	cmove rcx, r12
	jmp .L4516c
.L45136:
	call get_game_image_base
	mov r14, r15
	sub r14, rax
	call get_game_image_size
	cmp r14, rax
	jae .L4518c
	mov rdi, r15
	call is_listed_image_page
	xor r14d, r14d
	test al, al
	je .L4517a
	call get_game_image_base
	sub r15, rax
	lea rcx, [rip + aGameExe]
	mov r13, r15
.L4516c:
	mov qword ptr [rbx], rcx
	mov qword ptr [rbx + 8], r13
	mov dword ptr [rbx + 16], r14d
	mov r14b, 1
.L4517a:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4518c:
	xor r14d, r14d
	jmp .L4517a
	.size describe_code_address, . - describe_code_address
.endif

// Skips the crash report in one state, else writes it.
.ifndef FROM_C_start_crash_report_check
	.section .text.start_crash_report_check,"ax",@progbits
	.globl start_crash_report_check
	.type start_crash_report_check,@function
start_crash_report_check:
	cmp dword ptr [rip + int_35ce10], 3
	jne inside_65dc8
	.size start_crash_report_check, . - start_crash_report_check
.endif

// Logs a crash with signal, addresses, registers and call frames.
.ifndef FROM_C_report_fatal_crash
	.section .text.report_fatal_crash,"ax",@progbits
	.globl report_fatal_crash
	.type report_fatal_crash,@function
report_fatal_crash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1720
	mov r14d, ecx
	mov r15, rdx
	mov r12, rsi
	mov r13d, edi
	mov dword ptr [rbp - 44], r8d
	mov eax, dword ptr [rip + log_int_203d48]
	test eax, eax
	jne .L65671
	mov rbx, qword ptr [rip + log_long_35d178]
	call get_thread_block_pointer
	cmp rbx, rax
	je .L6566b
	mov dword ptr [rip + log_int_35d170], 0
.L6566b:
	mov eax, dword ptr [rip + log_int_203d48]
.L65671:
	cmp eax, 2
	je .L65d6c
	mov rbx, qword ptr [rip + log_long_35d178]
	call get_thread_block_pointer
	cmp rbx, rax
	je .L65d6c
	mov ebx, 1
	mov eax, 1
	lock
	xadd dword ptr [rip + log_int_35d170], eax
	cmp eax, 3
	jg .L65d6c
	mov qword ptr [rbp - 64], r12
	mov dword ptr [rbp - 68], r14d
	call get_thread_block_pointer
	mov qword ptr [rip + log_long_35d178], rax
	lock
	xadd dword ptr [rip + log_int_35d174], ebx
	lea rax, [rbp - 608]
	xor ecx, ecx
	lea rdx, [rip + data_31cc60]
	mov r14d, ebx
.L656d9:
	mov esi, dword ptr [rcx + rdx]
	mov edi, dword ptr [rcx + rdx + 68]
	mov rsi, qword ptr [r15 + rsi]
	mov qword ptr [rbp + 2*rcx - 752], rsi
	movups xmm0, xmmword ptr [r15 + rdi]
	movups xmmword ptr [rax + 4*rcx], xmm0
	add rcx, 4
	cmp rcx, 64
	jne .L656d9
	mov eax, dword ptr [rip + int_31cca0]
	mov rcx, qword ptr [r15 + rax]
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 624], rcx
	mov rax, qword ptr [r15 + rax + 16]
	mov qword ptr [rbp - 616], rax
	mov rdi, qword ptr [rbp - 720]
	add rdi, 7
	and rdi, -8
	call skip_stack_guard_start
	mov r12, rax
	lea rdi, [rbp - 144]
	mov rsi, rax
	call find_memory_region
	cmp byte ptr [rbp - 44], 0
	mov dword ptr [rbp - 96], r13d
	je .L657b0
	cmp byte ptr [rbp - 127], 0
	jne .L657b0
	mov bl, 1
	lea r13, [rbp - 1360]
.L6575f:
	mov r15, r12
	mov r12, qword ptr [rbp - 136]
	mov rax, r12
	sub rax, r15
	cmp rax, 65536
	jae .L657b3
	mov rdi, r13
	mov rsi, r12
	call find_memory_region
	mov rax, qword ptr [rbp - 1344]
	mov qword ptr [rbp - 128], rax
	movups xmm0, xmmword ptr [rbp - 1360]
	movaps xmmword ptr [rbp - 144], xmm0
	cmp byte ptr [rbp - 127], 0
	sete al
	mov r15, r12
	test bl, al
	mov ebx, 0
	jne .L6575f
	jmp .L657b3
.L657b0:
	mov r15, r12
.L657b3:
	cmp byte ptr [rbp - 128], 0
	mov r12, r15
	je .L657c7
	mov rdi, r15
	call find_mod_stack_top
	mov r12, rax
.L657c7:
	mov rax, qword ptr [rbp - 136]
	mov rcx, rax
	sub rcx, r15
	mov edx, 65536
	lea rsi, [r15 + rdx]
	cmp rcx, rdx
	cmovb rsi, rax
	test r12, r12
	cmovne rsi, r12
	mov qword ptr [rbp - 80], rsi
	lea rax, [rip + aNoCodeWeKnow]
	lea rdx, [rbp - 168]
	mov qword ptr [rdx], rax
	mov rdi, qword ptr [rbp - 56]
	mov qword ptr [rdx + 8], rdi
	mov dword ptr [rdx + 16], 0
	xor ebx, ebx
	xor esi, esi
	call describe_code_address
	cmp dword ptr [rip + long_203d40], 0
	mov r13d, 0
	je .L65846
	mov rbx, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	xor r13d, r13d
	cmp rbx, rax
	mov eax, dword ptr [rip + long_203d40]
	cmove r13d, eax
	movzx ebx, al
.L65846:
	mov qword ptr [rbp - 176], rbx
	test r12, r12
	sete r12b
	call get_crash_time_stamp
	mov qword ptr [rbp - 192], rax
	call get_time_adjustment
	mov qword ptr [rbp - 184], rax
	mov ebx, dword ptr [rbp - 152]
	lea rdi, [rbp - 352]
	mov edx, 160
	xor esi, esi
	call memset
	test r13d, r13d
	sete cl
	test ebx, ebx
	sete al
	test r12b, cl
	mov dword ptr [rbp - 56], r13d
	jne .L65906
	test ebx, ebx
	jne .L65906
	lea r12, [rbp - 120]
	mov rcx, r15
.L658a4:
	lea r13, [rcx + 8]
	cmp r13, qword ptr [rbp - 80]
	ja .L658fe
	mov rdi, qword ptr [rcx]
	mov esi, 1
	mov rdx, r12
	call describe_code_address
	mov rcx, r13
	test al, al
	je .L658a4
	mov ebx, dword ptr [rbp - 104]
	mov rcx, r13
	test ebx, ebx
	je .L658a4
	mov rcx, qword ptr [rbp - 120]
	mov r8, qword ptr [rbp - 112]
	lea rdx, [rip + aCalledFromSLlx]
	lea rdi, [rbp - 352]
	mov esi, 160
	xor eax, eax
	call measure_text_length_import
	mov r11, qword ptr [rbp - 64]
	mov r13d, dword ptr [rbp - 96]
	jmp .L659ea
.L658fe:
	mov al, 1
	xor ebx, ebx
	mov r13d, dword ptr [rbp - 56]
.L65906:
	mov r12, qword ptr [rbp - 192]
	sub r12, qword ptr [rbp - 184]
	test r13d, r13d
	je .L65971
	test al, al
	mov r11, qword ptr [rbp - 64]
	mov r13d, dword ptr [rbp - 96]
	je .L65979
	movzx ebx, byte ptr [rbp - 56]
	lea eax, [rbx - 1]
	lea rax, [rax + 2*rax]
	shl rax, 6
	cmp ebx, 1
	lea rcx, [rip + long_203d40]
	lea rax, [rax + rcx + 352]
	mov ecx, 0
	cmovae rcx, rax
	lea rdx, [rip + aWhileSRan]
	lea rdi, [rbp - 352]
	mov esi, 160
	xor eax, eax
	mov r13, r11
	call measure_text_length_import
	mov r11, r13
	jmp .L65975
.L65971:
	mov r11, qword ptr [rbp - 64]
.L65975:
	mov r13d, dword ptr [rbp - 96]
.L65979:
	cmp r12, 10000001
	jb .L659ea
	test ebx, ebx
	jne .L659ea
	mov rax, r12
	mov r12, qword ptr [rbp - 176]
	test r12d, r12d
	je .L659ea
	lea ecx, [r12 - 1]
	lea rdx, [rcx + 2*rcx]
	shl rdx, 6
	lea rcx, [rip + long_203d40]
	add rcx, rdx
	add rcx, 352
	movabs rdx, 4835703278458516699
	mul rdx
	mov r8, rdx
	shr r8, 18
	lea rdx, [rip + aAfterSHadNotGi]
	lea rdi, [rbp - 352]
	mov esi, 160
	xor eax, eax
	mov rbx, r11
	call measure_text_length_import
	mov r11, rbx
	mov ebx, r12d
.L659ea:
	mov r8, qword ptr [rbp - 168]
	mov r9, qword ptr [rbp - 160]
	lea r10, [rip + aTheStackIsUsed]
	lea rax, [rip + data_15b0c2]
	cmp byte ptr [rbp - 44], 0
	cmove r10, rax
	sub rsp, 8
	lea rdx, [rip + aSignalDAtSLlxS]
	lea rdi, [rbp - 1760]
	mov esi, 400
	mov ecx, r13d
	xor eax, eax
	push r10
	push qword ptr [r11 + 24]
	lea r10, [rbp - 352]
	push r10
	call measure_text_length_import
	add rsp, 32
	cmp dword ptr [rip + log_int_203d48], 0
	jne .L65a69
	lea rdi, [rip + log_block_203e00]
	lea rsi, [rbp - 1760]
	mov edx, 159
	call strncpy
	mov dword ptr [rip + log_int_203d4c], ebx
.L65a69:
	movsd xmm0, qword ptr [rip + long_203d40]
	movaps xmmword ptr [rbp - 96], xmm0
	mov rax, qword ptr [rip + long_203d68]
	mov qword ptr [rbp - 64], rax
	mov r12d, dword ptr [rbp - 56]
	and r12d, 4294967040
	or r12d, ebx
	test ebx, ebx
	cmove r12d, ebx
	call get_thread_block_pointer
	mov rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + long_203d68], rcx
	jne .L65ad7
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .L65ad7
	mov rsi, rdx
	sub rsi, qword ptr [rip + long_2a3250]
	dec eax
	lea rdi, [rip + data_2a3260]
	add qword ptr [rdi + 8*rax], rsi
	add qword ptr [rip + long_2056c8], rsi
.L65ad7:
	inc r14d
	mov qword ptr [rip + long_2a3250], rdx
	mov qword ptr [rip + long_203d68], rcx
	mov dword ptr [rip + long_203d40], r12d
	test r12d, r12d
	je .L65afb
	mov dword ptr [rip + data_203d44], r12d
.L65afb:
	lea rdi, [rip + aCrashDS]
	lea rdx, [rbp - 1760]
	mov esi, r14d
	xor eax, eax
	call write_log_line_cc1cc
	mov r12, -4
	lea r13, [rip + log_pointer_1ea6f0]
	lea rbx, [rip + aCrashDSLlxSLlx]
.L65b28:
	mov rdx, qword ptr [r13 + 8*r12 + 32]
	mov r8, qword ptr [r13 + 8*r12 + 40]
	mov rcx, qword ptr [rbp + 8*r12 - 720]
	mov r9, qword ptr [rbp + 8*r12 - 712]
	mov rdi, rbx
	mov esi, r14d
	xor eax, eax
	push qword ptr [rbp + 8*r12 - 696]
	push qword ptr [r13 + 8*r12 + 56]
	push qword ptr [rbp + 8*r12 - 704]
	push qword ptr [r13 + 8*r12 + 48]
	call write_log_line_cc1cc
	add rsp, 32
	add r12, 4
	cmp r12, 12
	jb .L65b28
	mov rcx, qword ptr [rbp - 168]
	mov r8, qword ptr [rbp - 160]
	lea rdx, [rip + a0SLlx]
	lea rdi, [rbp - 1360]
	mov esi, 600
	xor eax, eax
	call measure_text_length_import
	mov r12d, eax
	lea rax, [r15 + 8]
	mov bl, 1
	cmp rax, qword ptr [rbp - 80]
	ja .L65cc5
	mov rdi, qword ptr [rbp - 168]
	lea rsi, [rip + aGame]
	call strcmp
	test eax, eax
	setne r13b
	mov ebx, 1
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 44], r14d
.L65bdb:
	mov rdi, qword ptr [r15]
	mov esi, 1
	lea rdx, [rbp - 120]
	call describe_code_address
	test al, al
	je .L65ca7
	test r13b, 1
	jne .L65c1b
	mov rdi, qword ptr [rbp - 120]
	lea rsi, [rip + aGame]
	call strcmp
	test eax, eax
	je .L65c1b
	cmp dword ptr [rbp - 104], 0
	setne al
	mov dword ptr [rbp - 56], eax
	mov r13b, 1
.L65c1b:
	test bl, 3
	je .L65c4c
	movsxd rax, r12d
	lea rdi, [rax + rbp]
	add rdi, -1360
	mov esi, 600
	sub rsi, rax
	test eax, eax
	lea rcx, [rip + log_text_159e8d]
	lea rax, [rip + data_15b0c2]
	cmove rcx, rax
	jmp .L65c79
.L65c4c:
	xor r12d, r12d
	lea rdi, [rip + aCrashDFramesS]
	mov esi, r14d
	lea r14, [rbp - 1360]
	mov rdx, r14
	xor eax, eax
	call write_log_line_cc1cc
	mov esi, 600
	mov rdi, r14
	lea rcx, [rip + data_15b0c2]
.L65c79:
	lea r14d, [rbx + 1]
	mov r9, qword ptr [rbp - 120]
	sub rsp, 8
	lea rdx, [rip + aSDSLlx]
	mov r8d, ebx
	xor eax, eax
	push qword ptr [rbp - 112]
	call measure_text_length_import
	add rsp, 16
	add r12d, eax
	mov ebx, r14d
	mov r14d, dword ptr [rbp - 44]
.L65ca7:
	lea rax, [r15 + 16]
	cmp rax, qword ptr [rbp - 80]
	ja .L65cbe
	add r15, 8
	cmp ebx, 40
	jl .L65bdb
.L65cbe:
	test byte ptr [rbp - 56], 1
	sete bl
.L65cc5:
	lea rdi, [rip + aCrashDFramesS]
	lea rdx, [rbp - 1360]
	mov esi, r14d
	xor eax, eax
	call write_log_line_cc1cc
	call get_bridge_value_for_thread
	test rax, rax
	je .L65d12
	mov edx, dword ptr [rax + 24]
	movzx ecx, byte ptr [rax + 29]
	add rax, 8
	lea rdi, [rip + aCrashDInsideTh]
	mov esi, r14d
	mov r8, rax
	mov r9d, edx
	xor eax, eax
	call write_log_line_cc1cc
	mov ebx, r14d
	mov r14d, dword ptr [rbp - 68]
	jmp .L65d2d
.L65d12:
	test bl, bl
	mov ebx, r14d
	mov r14d, dword ptr [rbp - 68]
	jne .L65d2d
	lea rdi, [rip + aCrashDTheModCa]
	mov esi, ebx
	xor eax, eax
	call write_log_line_cc1cc
.L65d2d:
	mov rdx, qword ptr [rip + inside_1c0]
	lea rcx, [rip + mod_host_header]
	lea rdi, [rip + aCrashDGame0IsL]
	mov esi, ebx
	xor eax, eax
	call write_log_line_cc1cc
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rip + long_203d68], rax
	movaps xmm0, xmmword ptr [rbp - 96]
	movlps qword ptr [rip + long_203d40], xmm0
	mov qword ptr [rip + log_long_35d178], 0
.L65d6c:
	mov ecx, 1
	xor eax, eax
	lock
	cmpxchg dword ptr [rip + log_int_203d48], ecx
	call get_crash_time_stamp
	test r14b, r14b
	je .L65db7
	mov rbx, rax
	mov r14d, 4294967295
.L65d8e:
	mov eax, dword ptr [rip + log_int_203d48]
	cmp eax, 3
	je .L65db7
	call get_crash_time_stamp
	sub rax, rbx
	cmp rax, 2999999
	ja .L65db7
	pause
	inc r14d
	cmp r14d, 39999999
	jb .L65d8e
.L65db7:
	add rsp, 1720
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_65dc8
inside_65dc8:
	ret
	int3
	int3
	int3
	.size report_fatal_crash, . - report_fatal_crash
.endif

// Writes a line to the log and to the mod's own log file.
.ifndef FROM_C_modLog
	.section .text.modLog,"ax",@progbits
	.globl modLog
	.type modLog,@function
modLog:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 264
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
	test rcx, rcx
	je .L6f8b1
	lea rdi, [rip + aS_5]
	mov rsi, rbx
	xor eax, eax
	call write_log_line_cc1cc
.L6f8b1:
	mov rdi, qword ptr [rbp + 8]
	lea rsi, [rip + aLog]
	lea rdx, [rbp - 288]
	call build_module_file_path
	mov ecx, eax
	xor eax, eax
	test cl, cl
	je .L6f8df
	lea rdi, [rbp - 288]
	mov rsi, rbx
	call append_line_to_log_file
.L6f8df:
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
	add rsp, 264
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	int3
	lea rax, [rip + write_named_mod_log]
	jmp inside_434d7
	.size modLog, . - modLog
.endif

// Adds a timestamped line to a log file, rotating it when large.
.ifndef FROM_C_append_line_to_log_file
	.section .text.append_line_to_log_file,"ax",@progbits
	.globl append_line_to_log_file
	.type append_line_to_log_file,@function
append_line_to_log_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov r12, rsi
	mov rbx, rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	cmp byte ptr [rip + log_byte_367aa8], 0
	je .L70a5f
.L70890:
	xor r15d, r15d
	test r12, r12
	je .L70a4a
	mov rdi, r12
	call strlen
	mov r13, rax
	add rax, -1048545
	cmp rax, -1048577
	jb .L70a4a
	mov qword ptr [rbp - 48], rbx
	lea rsi, [rbp - 80]
	mov rcx, rsi
	call qword ptr [rip + log_long_367aa0]
	movzx ecx, word ptr [rsi]
	movzx r8d, word ptr [rsi + 2]
	movzx r9d, word ptr [rsi + 6]
	movzx eax, word ptr [rsi + 8]
	movzx edx, word ptr [rsi + 10]
	movzx esi, word ptr [rsi + 12]
	mov dword ptr [rsp + 16], esi
	mov dword ptr [rsp + 8], edx
	mov dword ptr [rsp], eax
	lea rdx, [rip + a04u02u02u02u02]
	xor r15d, r15d
	lea rdi, [rbp - 144]
	mov esi, 32
	xor eax, eax
	call measure_text_length_import
	movsxd rbx, eax
	lea rdi, [rbx + r13]
	add rdi, 2
	mov qword ptr [rbp - 64], rdi
	call malloc
	test rax, rax
	je .L70a4a
	mov r14, rax
	lea rsi, [rbp - 144]
	mov rdi, rax
	mov rdx, rbx
	call memcpy_import
	mov qword ptr [rbp - 56], r14
	add r14, rbx
	mov rdi, r14
	mov rsi, r12
	mov rdx, r13
	call memcpy_import
	mov word ptr [r13 + r14], 2573
	xor r12d, r12d
	lea r15, [rbp - 112]
	mov qword ptr [r15 + 16], r12
	xorps xmm0, xmm0
	movaps xmmword ptr [r15], xmm0
	mov r14, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, r15
	call find_file_info
	mov r15, qword ptr [r15]
	test al, al
	cmovne r12, r15
	add r13, rbx
	lea rax, [r12 + r13]
	add rax, -1048575
	cmp rax, -1048578
	ja .L709e7
	mov rdi, r14
	call strlen
	lea ecx, [rax - 4]
	lea rdx, [rip + aSOldLog]
	lea rdi, [rbp - 240]
	mov esi, 96
	mov r8, r14
	xor eax, eax
	call measure_text_length_import
	cmp eax, 95
	jg .L70a21
	lea rbx, [rbp - 240]
	mov rdi, rbx
	call delete_virtual_file
	mov rdi, qword ptr [rbp - 48]
	mov rsi, rbx
	mov r14, qword ptr [rbp - 48]
	call rename_virtual_file
	jmp .L70a29
.L709e7:
	test r12, r12
	je .L70a00
	cmp dword ptr [rbp - 96], 0
	js .L70a00
	mov r14, qword ptr [rbp - 48]
	mov rdi, r14
	call open_file_for_writing
	jmp .L70a09
.L70a00:
	test r12, r12
	mov r14, qword ptr [rbp - 48]
	je .L70a29
.L70a09:
	mov rdi, r14
	mov rsi, r15
	mov r14, qword ptr [rbp - 56]
	mov rdx, r14
	mov rcx, qword ptr [rbp - 64]
	call write_virtual_file_range
	jmp .L70a3c
.L70a21:
	mov rdi, r14
	call delete_virtual_file
.L70a29:
	mov rdi, r14
	mov r14, qword ptr [rbp - 56]
	mov rsi, r14
	mov rdx, qword ptr [rbp - 64]
	call write_virtual_file
.L70a3c:
	mov ebx, eax
	mov rdi, r14
	call free
	movzx r15d, bl
.L70a4a:
	mov eax, r15d
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L70a5f:
	lea rdi, [rip + aGetlocaltime]
	call find_builtin_windows_function
	mov qword ptr [rip + log_long_367aa0], rax
	mov byte ptr [rip + log_byte_367aa8], 1
	jmp .L70890
	.size append_line_to_log_file, . - append_line_to_log_file
.endif

// Writes a line to a log file chosen by name.
.ifndef FROM_C_write_named_mod_log
	.section .text.write_named_mod_log,"ax",@progbits
	.globl write_named_mod_log
	.type write_named_mod_log,@function
write_named_mod_log:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 104
	mov rbx, rsi
	lea rsi, [rip + aLog]
	lea rdx, [rbp - 112]
	call build_named_file_path
	mov ecx, eax
	xor eax, eax
	test cl, cl
	je .L70aae
	lea rdi, [rbp - 112]
	mov rsi, rbx
	call append_line_to_log_file
.L70aae:
	add rsp, 104
	pop rbx
	pop rbp
	ret
	int3
	lea rax, [rip + forward_nonnull_native_helper]
	jmp inside_434d7
	ucomiss xmm0, dword ptr [rip + int_16c81c]
	jbe inside_70bb3
	movss xmm4, dword ptr [rip + int_16c820]
	ucomiss xmm4, xmm0
	jbe inside_70bb3
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe inside_70bb3
	ucomiss xmm4, xmm1
	jbe inside_70bb3
	ucomiss xmm2, dword ptr [rip + int_16c81c]
	jbe inside_70bb3
	ucomiss xmm4, xmm2
	jbe inside_70bb3
	ucomiss xmm3, dword ptr [rip + int_16c81c]
	jbe inside_70bb3
	ucomiss xmm4, xmm3
	jbe inside_70bb3
	.size write_named_mod_log, . - write_named_mod_log
.endif

// Logs a refusal once per function name.
.ifndef FROM_C_log_unsupported_picture_call
	.section .text.log_unsupported_picture_call,"ax",@progbits
	.globl log_unsupported_picture_call
	.type log_unsupported_picture_call,@function
log_unsupported_picture_call:
	push rbp
	mov rbp, rsp
	mov rdx, rsi
	mov rsi, rdi
	xor eax, eax
	lea rcx, [rip + log_data_369820]
.L77256:
	mov rdi, qword ptr [rax + rcx]
	cmp rdi, rsi
	je .L7726e
	test rdi, rdi
	je .L77270
	add rax, 8
	cmp rax, 32
	jne .L77256
.L7726e:
	pop rbp
	ret
.L77270:
	mov qword ptr [rax + rcx], rsi
	lea rdi, [rip + aPicturesSS]
	xor eax, eax
	pop rbp
	jmp write_log_line_cc1cc
	.size log_unsupported_picture_call, . - log_unsupported_picture_call
.endif

// Logs a plugin message and keeps it in a ring buffer.
.ifndef FROM_C_write_vise_log
	.section .text.write_vise_log,"ax",@progbits
	.globl write_vise_log
	.type write_vise_log,@function
write_vise_log:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 200
	movaps xmmword ptr [rbp - 80], xmm15
	movaps xmmword ptr [rbp - 96], xmm14
	movaps xmmword ptr [rbp - 112], xmm13
	movaps xmmword ptr [rbp - 128], xmm12
	movaps xmmword ptr [rbp - 144], xmm11
	movaps xmmword ptr [rbp - 160], xmm10
	movaps xmmword ptr [rbp - 176], xmm9
	movaps xmmword ptr [rbp - 192], xmm8
	movaps xmmword ptr [rbp - 208], xmm7
	movaps xmmword ptr [rbp - 224], xmm6
	mov r14, r8
	cmp qword ptr [r8], 0
	je .L915fe
	cmp edx, 4
	jbe .L91612
	jmp .L9173b
.L915fe:
	cmp edx, 4
	ja .L9173b
	cmp qword ptr [r14 + 8], 0
	jne .L9173b
.L91612:
	test rcx, rcx
	mov dword ptr [rbp - 228], edx
	je .L91630
	mov rax, qword ptr [rcx + 240]
	mov rdi, qword ptr [rax]
	call find_current_caller_mod
	mov esi, eax
	jmp .L91632
.L91630:
	xor esi, esi
.L91632:
	lea rdi, [rbp - 232]
	mov edx, 1
	call enter_mod_context
	mov rax, qword ptr [r14]
	mov rcx, qword ptr [r14 + 8]
	test rax, rax
	lea rdx, [rip + data_15b0c2]
	cmovne rdx, rax
	mov qword ptr [rbp - 240], rdx
	mov r15d, 2048
	cmp rcx, r15
	mov qword ptr [rbp - 248], rcx
	cmovb r15, rcx
	mov r13, qword ptr [rip + log_long_3a62c0]
	mov ebx, r13d
	and ebx, 511
	shl ebx, 5
	lea r14, [rip + log_data_3a22c0]
	mov rdi, qword ptr [rbx + r14 + 24]
	call free
	inc r13
	mov qword ptr [rip + log_long_3a62c0], r13
	lea rdi, [r15 + 1]
	call malloc
	mov qword ptr [rbx + r14], r13
	mov r13d, dword ptr [rbp - 228]
	mov dword ptr [rbx + r14 + 8], r13d
	mov qword ptr [rbx + r14 + 16], r15
	mov qword ptr [rbx + r14 + 24], rax
	test rax, rax
	je .L916eb
	mov r12, rax
	mov rdi, rax
	mov rbx, qword ptr [rbp - 240]
	mov rsi, rbx
	mov rdx, r15
	call memcpy_import
	mov byte ptr [r12 + r15], 0
	mov rcx, rbx
	jmp .L916fd
.L916eb:
	add r14, rbx
	mov qword ptr [r14 + 16], 0
	mov rcx, qword ptr [rbp - 240]
.L916fd:
	mov eax, r13d
	lea rdx, [rip + log_data_1a0888]
	movsxd rsi, dword ptr [rdx + 4*rax]
	add rsi, rdx
	mov edx, 900
	mov rax, qword ptr [rbp - 248]
	cmp rax, rdx
	cmovb rdx, rax
	lea rdi, [rip + aViseSS]
	xor eax, eax
	call write_log_line_cc1cc
	lea rdi, [rbp - 232]
	call leave_mod_context
.L9173b:
	movaps xmm6, xmmword ptr [rbp - 224]
	movaps xmm7, xmmword ptr [rbp - 208]
	movaps xmm8, xmmword ptr [rbp - 192]
	movaps xmm9, xmmword ptr [rbp - 176]
	movaps xmm10, xmmword ptr [rbp - 160]
	movaps xmm11, xmmword ptr [rbp - 144]
	movaps xmm12, xmmword ptr [rbp - 128]
	movaps xmm13, xmmword ptr [rbp - 112]
	movaps xmm14, xmmword ptr [rbp - 96]
	movaps xmm15, xmmword ptr [rbp - 80]
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size write_vise_log, . - write_vise_log
.endif

// Hands new log lines from the 512 entry ring to a callback.
.ifndef FROM_C_read_vise_log
	.section .text.read_vise_log,"ax",@progbits
	.globl read_vise_log
	.type read_vise_log,@function
read_vise_log:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 56
	mov rsi, r9
	mov rdi, r8
	mov r12, qword ptr [rbp + 48]
	test r12, r12
	je .L9397c
	mov qword ptr [r12], rdx
.L9397c:
	mov eax, 1
	test rcx, rcx
	je .L93a0c
	test rdi, rdi
	je .L93a0c
	mov r13, qword ptr [rip + log_long_3a62c0]
	xor eax, eax
	mov rcx, r13
	sub rcx, 512
	mov ebx, 0
	cmovae rbx, rcx
	cmp rbx, rdx
	cmovbe rbx, rdx
	cmp rbx, r13
	jae .L93a0c
	lea r14, [rip + log_data_3a22c0]
.L939be:
	mov eax, ebx
	and eax, 511
	mov ecx, eax
	shl ecx, 5
	mov r15, qword ptr [rcx + r14]
	inc rbx
	cmp rbx, r15
	jne .L93a05
	shl eax, 5
	mov r8d, dword ptr [rax + r14 + 8]
	mov rcx, qword ptr [rax + r14 + 24]
	mov qword ptr [rbp - 72], rcx
	mov rax, qword ptr [rax + r14 + 16]
	mov qword ptr [rbp - 64], rax
	mov rcx, rsi
	mov rdx, r15
	lea r9, [rbp - 72]
	call rdi
	test r12, r12
	je .L93a05
	mov qword ptr [r12], r15
.L93a05:
	cmp r13, rbx
	jne .L939be
	xor eax, eax
.L93a0c:
	add rsp, 56
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_vise_log, . - read_vise_log
.endif

// Writes the collected console line of one stream to the log.
.ifndef FROM_C_flush_console_line_to_log
	.section .text.flush_console_line_to_log,"ax",@progbits
	.globl flush_console_line_to_log
	.type flush_console_line_to_log,@function
flush_console_line_to_log:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movsxd rax, edi
	imul rax, rax, 416
	lea rcx, [rip + log_data_3bfa90]
	lea rsi, [rcx + rax]
	lea rbx, [rax + rcx]
	add rbx, 400
	mov rax, qword ptr [rbx]
	mov byte ptr [rax + rsi], 0
	cmp qword ptr [rbx], 0
	je .La7562
	lea rdi, [rip + aSaysS]
	xor eax, eax
	call write_log_line_cc1cc
.La7562:
	mov qword ptr [rbx], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size flush_console_line_to_log, . - flush_console_line_to_log
.endif

// Collects written bytes into lines per stream and logs each finished line.
.ifndef FROM_C_write_console_bytes
	.section .text.write_console_bytes,"ax",@progbits
	.globl write_console_bytes
	.type write_console_bytes,@function
write_console_bytes:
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
	movsxd rax, edi
	imul rcx, rax, 416
	lea rdx, [rip + log_data_3bfa90]
	cmp dword ptr [rip + long_203d40], 0
	je .La75d1
	mov r15, qword ptr [rip + long_203d68]
	mov r12, rcx
	mov r13, rdx
	call get_thread_block_pointer
	mov rdx, r13
	xor ecx, ecx
	cmp r15, rax
	mov eax, dword ptr [rip + long_203d40]
	movzx esi, al
	cmovne esi, ecx
	mov rcx, r12
	test eax, eax
	sete al
	jmp .La75d5
.La75d1:
	xor esi, esi
	mov al, 1
.La75d5:
	lea r15, [rdx + rcx]
	lea r13, [rcx + rdx]
	add r13, 400
	cmp qword ptr [r13], 0
	je .La773d
	mov r12d, dword ptr [rcx + rdx + 408]
	cmp r12d, esi
	je .La773d
	mov dword ptr [rbp - 52], esi
	xor esi, esi
	test al, al
	mov qword ptr [rbp - 64], rcx
	jne .La763b
	lea rax, [rcx + rdx]
	add rax, 408
	mov qword ptr [rbp - 48], rax
	mov r12, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	xor esi, esi
	cmp r12, rax
	jne .La7634
	mov esi, dword ptr [rip + long_203d40]
.La7634:
	mov rax, qword ptr [rbp - 48]
	mov r12d, dword ptr [rax]
.La763b:
	mov dword ptr [rbp - 48], esi
	call get_thread_block_pointer
	mov rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + long_203d68], rcx
	jne .La7681
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .La7681
	mov rsi, rdx
	sub rsi, qword ptr [rip + long_2a3250]
	dec eax
	lea rdi, [rip + data_2a3260]
	add qword ptr [rdi + 8*rax], rsi
	add qword ptr [rip + long_2056c8], rsi
.La7681:
	mov qword ptr [rip + long_2a3250], rdx
	mov qword ptr [rip + long_203d68], rcx
	mov dword ptr [rip + long_203d40], r12d
	test r12d, r12d
	je .La76a2
	mov dword ptr [rip + data_203d44], r12d
.La76a2:
	mov rax, qword ptr [r13]
	mov byte ptr [r15 + rax], 0
	cmp qword ptr [r13], 0
	je .La76c3
	lea rdi, [rip + aSaysS]
	mov rsi, r15
	xor eax, eax
	call write_log_line_cc1cc
.La76c3:
	mov qword ptr [r13], 0
	call get_thread_block_pointer
	mov rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + long_203d68], rcx
	jne .La770e
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .La770e
	mov rsi, rdx
	sub rsi, qword ptr [rip + long_2a3250]
	dec eax
	lea rdi, [rip + data_2a3260]
	add qword ptr [rdi + 8*rax], rsi
	add qword ptr [rip + long_2056c8], rsi
.La770e:
	mov qword ptr [rip + long_2a3250], rdx
	mov qword ptr [rip + long_203d68], rcx
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rip + long_203d40], eax
	test eax, eax
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [rip + log_data_3bfa90]
	mov esi, dword ptr [rbp - 52]
	je .La773d
	mov dword ptr [rip + data_203d44], eax
.La773d:
	mov dword ptr [rcx + rdx + 408], esi
	test rbx, rbx
	je .La77ac
	xor r12d, r12d
.La774c:
	mov al, byte ptr [r14 + r12]
	mov rcx, qword ptr [r13]
	cmp al, 10
	je .La7761
	cmp rcx, 399
	jne .La778c
.La7761:
	mov byte ptr [r15 + rcx], 0
	cmp qword ptr [r13], 0
	je .La777e
	lea rdi, [rip + aSaysS]
	mov rsi, r15
	xor eax, eax
	call write_log_line_cc1cc
.La777e:
	mov qword ptr [r13], 0
	mov al, byte ptr [r14 + r12]
	xor ecx, ecx
.La778c:
	cmp al, 10
	je .La77a4
	movzx edx, al
	cmp edx, 13
	je .La77a4
	lea rdx, [rcx + 1]
	mov qword ptr [r13], rdx
	mov byte ptr [r15 + rcx], al
.La77a4:
	inc r12
	cmp rbx, r12
	jne .La774c
.La77ac:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size write_console_bytes, . - write_console_bytes
.endif

// Logs why the mod stops itself and closes the game.
.ifndef FROM_C_stop_game_for_mod_failure
	.section .text.stop_game_for_mod_failure,"ax",@progbits
	.globl stop_game_for_mod_failure
	.type stop_game_for_mod_failure,@function
stop_game_for_mod_failure:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	lea rdi, [rip + aTheModStopsIts]
	xor eax, eax
	call write_log_line_cc1cc
	ud2
	.size stop_game_for_mod_failure, . - stop_game_for_mod_failure
.endif

// Formats a message with its arguments and writes it to the log.
.ifndef FROM_C_write_log_line_cc1cc
	.section .text.write_log_line_cc1cc,"ax",@progbits
	.globl write_log_line_cc1cc
	.type write_log_line_cc1cc,@function
write_log_line_cc1cc:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 1224
	mov r10, rdi
	lea rdi, [rbp - 208]
	mov qword ptr [rdi + 8], rsi
	mov qword ptr [rdi + 16], rdx
	mov qword ptr [rdi + 24], rcx
	mov qword ptr [rdi + 32], r8
	mov qword ptr [rdi + 40], r9
	test al, al
	je .Lcc220
	movaps xmmword ptr [rbp - 160], xmm0
	movaps xmmword ptr [rbp - 144], xmm1
	movaps xmmword ptr [rbp - 128], xmm2
	movaps xmmword ptr [rbp - 112], xmm3
	movaps xmmword ptr [rbp - 96], xmm4
	movaps xmmword ptr [rbp - 80], xmm5
	movaps xmmword ptr [rbp - 64], xmm6
	movaps xmmword ptr [rbp - 48], xmm7
.Lcc220:
	lea rcx, [rbp - 32]
	mov qword ptr [rcx + 16], rdi
	lea rax, [rbp + 16]
	mov qword ptr [rcx + 8], rax
	movabs rax, 206158430216
	mov qword ptr [rcx], rax
	lea rbx, [rbp - 1232]
	mov esi, 1024
	mov rdi, rbx
	mov rdx, r10
	call import_thunk_libc_0e0
	mov rdi, rbx
	call write_log_line_39870
	add rsp, 1224
	pop rbx
	pop rbp
	ret
	.size write_log_line_cc1cc, . - write_log_line_cc1cc
.endif

// Writes a mod's debug string to the log output.
.ifndef FROM_C_output_debug_string
	.section .text.output_debug_string,"ax",@progbits
	.globl output_debug_string
	.type output_debug_string,@function
output_debug_string:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp write_log_line_39870
	.size output_debug_string, . - output_debug_string
.endif

// Converts a wide debug string and passes it to OutputDebugStringA.
.ifndef FROM_C_output_debug_string_wide
	.section .text.output_debug_string_wide,"ax",@progbits
	.globl output_debug_string_wide
	.type output_debug_string_wide,@function
output_debug_string_wide:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 544
	mov rbx, rdi
	cmp byte ptr [rip + log_byte_3e1ac8], 0
	je .Ld2e9e
.Ld2e3b:
	test rbx, rbx
	je .Ld2e92
	xor ecx, ecx
.Ld2e42:
	cmp word ptr [rbx + 2*rcx], 0
	lea rcx, [rcx + 1]
	jne .Ld2e42
	dec ecx
	mov eax, 160
	cmp ecx, eax
	cmovge ecx, eax
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	lea r14, [rbp - 528]
	mov edi, 65001
	xor esi, esi
	mov rdx, rbx
	mov r8, r14
	mov r9d, 511
	call convert_utf16_if_no_length
	cdqe
	mov byte ptr [rbp + rax - 528], 0
	mov rcx, r14
	call qword ptr [rip + log_long_3e1ac0]
.Ld2e92:
	add rsp, 544
	pop rbx
	pop r14
	pop rbp
	ret
.Ld2e9e:
	lea rdi, [rip + aOutputdebugstr]
	call find_builtin_windows_function
	mov qword ptr [rip + log_long_3e1ac0], rax
	mov byte ptr [rip + log_byte_3e1ac8], 1
	jmp .Ld2e3b
	.size output_debug_string_wide, . - output_debug_string_wide
.endif

// Logs an action that is refused, only once per caller.
.ifndef FROM_C_log_refused_action_once
	.section .text.log_refused_action_once,"ax",@progbits
	.globl log_refused_action_once
	.type log_refused_action_once,@function
log_refused_action_once:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov r14, rsi
	mov rbx, rdi
	cmp dword ptr [rip + long_203d40], 0
	je .Ldafae
	mov r15, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	cmp r15, rax
	jne .Ldafae
	movzx ecx, byte ptr [rip + long_203d40]
	test ecx, ecx
	je .Ldafae
	xor ecx, 2166136261
	mov qword ptr [rbp - 40], rbx
	jmp .Ldafcb
.Ldafae:
	mov rdi, r14
	call find_module_by_address
	mov qword ptr [rbp - 40], rbx
	mov ecx, 2166136261
	test rax, rax
	je .Ldafcb
	mov rsi, qword ptr [rax]
	xor edx, edx
	jmp .Ldafd6
.Ldafcb:
	lea rsi, [rip + data_15b0c2]
	mov dl, 1
	xor eax, eax
.Ldafd6:
	mov qword ptr [rbp - 32], rsi
	xor esi, esi
.Ldafdc:
	mov rdi, qword ptr [rbp + rsi - 40]
	mov r8b, byte ptr [rdi]
	test r8b, r8b
	je .Ldb005
	inc rdi
.Ldafec:
	movzx r8d, r8b
	xor r8d, ecx
	imul ecx, r8d, 16777619
	mov r8b, byte ptr [rdi]
	inc rdi
	test r8b, r8b
	jne .Ldafec
.Ldb005:
	add rsi, 8
	cmp rsi, 16
	jne .Ldafdc
	movsxd rsi, dword ptr [rip + log_int_3e1ce0]
	lea rdi, [rip + log_data_3e1b60]
	test rsi, rsi
	jle .Ldb045
	mov r8d, esi
	lea r9, [4*r8]
	xor r10d, r10d
.Ldb030:
	cmp dword ptr [r10 + rdi], ecx
	je .Ldb090
	add r10, 4
	cmp r9, r10
	jne .Ldb030
	cmp r8d, 95
	jg .Ldb053
.Ldb045:
	lea r8d, [rsi + 1]
	mov dword ptr [rip + log_int_3e1ce0], r8d
	mov dword ptr [rdi + 4*rsi], ecx
.Ldb053:
	test dl, dl
	je .Ldb072
	lea rdi, [rip + aRefusedS]
	mov rsi, rbx
	xor eax, eax
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp write_log_line_cc1cc
.Ldb072:
	mov rdx, qword ptr [rax]
	lea rdi, [rip + aRefusedSS]
	mov rsi, rbx
	xor eax, eax
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp write_log_line_cc1cc
.Ldb090:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size log_refused_action_once, . - log_refused_action_once
.endif

// Builds a narrow program description and logs the refused start.
.ifndef FROM_C_log_refused_program_start
	.section .text.log_refused_program_start,"ax",@progbits
	.globl log_refused_program_start
	.type log_refused_program_start,@function
log_refused_program_start:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 464
	mov rbx, rdx
	mov r14, rsi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 176], xmm0
	movaps xmmword ptr [rbp - 192], xmm0
	movaps xmmword ptr [rbp - 208], xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	movaps xmmword ptr [rbp - 272], xmm0
	mov qword ptr [rbp - 160], 0
	cmp rdi, 65536
	jb .Lddad2
	mov rcx, rdi
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 272]
	mov esi, 120
	xor eax, eax
	call measure_text_length_import
	xorps xmm0, xmm0
.Lddad2:
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	mov qword ptr [rbp - 32], 0
	cmp r14, 65536
	jb .Lddb1f
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 144]
	mov esi, 120
	mov rcx, r14
	xor eax, eax
	call measure_text_length_import
.Lddb1f:
	lea rax, [rbp - 272]
	cmp byte ptr [rax], 0
	lea rcx, [rbp - 144]
	cmovne rcx, rax
	lea rdx, [rip + aStartingAProgr]
	lea r14, [rbp - 472]
	mov esi, 200
	mov rdi, r14
	xor eax, eax
	call measure_text_length_import
	mov rdi, r14
	mov rsi, rbx
	call log_refused_action_once
	add rsp, 464
	pop rbx
	pop r14
	pop rbp
	ret
	.size log_refused_program_start, . - log_refused_program_start
.endif

// Converts wide program names and logs the refused start.
.ifndef FROM_C_log_refused_program_start_wide
	.section .text.log_refused_program_start_wide,"ax",@progbits
	.globl log_refused_program_start_wide
	.type log_refused_program_start_wide,@function
log_refused_program_start_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 448
	mov rbx, rdx
	mov r14, rsi
	mov rsi, rdi
	lea r15, [rbp - 272]
	mov rdi, r15
	call convert_wide_name_for_log
	lea r12, [rbp - 152]
	mov rdi, r12
	mov rsi, r14
	call convert_wide_name_for_log
	cmp byte ptr [r15], 0
	cmove r15, r12
	lea rdx, [rip + aStartingAProgr]
	lea r14, [rbp - 472]
	mov esi, 200
	mov rdi, r14
	mov rcx, r15
	xor eax, eax
	call measure_text_length_import
	mov rdi, r14
	mov rsi, rbx
	call log_refused_action_once
	add rsp, 448
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size log_refused_program_start_wide, . - log_refused_program_start_wide
.endif

// Converts a wide string to a short UTF-8 buffer.
.ifndef FROM_C_convert_wide_name_for_log
	.section .text.convert_wide_name_for_log,"ax",@progbits
	.globl convert_wide_name_for_log
	.type convert_wide_name_for_log,@function
convert_wide_name_for_log:
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 96], xmm0
	movups xmmword ptr [rdi + 80], xmm0
	movups xmmword ptr [rdi + 64], xmm0
	movups xmmword ptr [rdi + 48], xmm0
	movups xmmword ptr [rdi + 32], xmm0
	movups xmmword ptr [rdi + 16], xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 112], 0
	cmp rsi, 65536
	.byte 0x72,0x55
	.size convert_wide_name_for_log, . - convert_wide_name_for_log
.endif

// Converts at most 39 wide characters into the buffer.
.ifndef FROM_C_convert_wide_prefix_to_utf8
	.section .text.convert_wide_prefix_to_utf8,"ax",@progbits
	.globl convert_wide_prefix_to_utf8
	.type convert_wide_prefix_to_utf8,@function
convert_wide_prefix_to_utf8:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rdx, rsi
	mov rbx, rdi
	xor eax, eax
.Lddc28:
	lea rcx, [rax + 1]
	cmp word ptr [rdx + 2*rax], 0
	je .Lddc3c
	cmp rax, 38
	mov rax, rcx
	jb .Lddc28
.Lddc3c:
	cmp ecx, 1
	je .Lddc66
	dec rcx
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov r8, rbx
	mov r9d, 119
	call convert_utf16_if_no_length
	cdqe
	mov byte ptr [rbx + rax], 0
.Lddc66:
	add rsp, 24
	pop rbx
	pop rbp
	.globl inside_ddc6c
inside_ddc6c:
	ret
	.size convert_wide_prefix_to_utf8, . - convert_wide_prefix_to_utf8
.endif
