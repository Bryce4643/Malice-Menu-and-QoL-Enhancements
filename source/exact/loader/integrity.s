// The exact code of loader/integrity.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Hashes a buffer with SHA-256 in one call.
.ifndef FROM_C_compute_sha256
	.section .text.compute_sha256,"ax",@progbits
	.globl compute_sha256
	.type compute_sha256,@function
compute_sha256:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 112
	vmovaps ymm0, ymmword ptr [rip + block_ae98e0]
	lea r14, [rbp - 128]
	mov rbx, rdx
	mov rdx, rsi
	mov rsi, rdi
	mov qword ptr [rbp - 128], 0
	mov dword ptr [rbp - 24], 0
	mov rdi, r14
	vmovups ymmword ptr [rbp - 120], ymm0
	vzeroupper
	call update_sha256
	mov rdi, r14
	mov rsi, rbx
	call finish_sha256
	add rsp, 112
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
	int3
	int3
	int3
	.size compute_sha256, . - compute_sha256
.endif

// Unsure: builds 32 bytes by XORing built in constants into the output.
.ifndef FROM_C_decode_hidden_32_bytes
	.section .text.decode_hidden_32_bytes,"ax",@progbits
	.globl decode_hidden_32_bytes
	.type decode_hidden_32_bytes,@function
decode_hidden_32_bytes:
	vmovd xmm0, dword ptr [rip + integrity_int_b00cfc]
	vpinsrd xmm0, xmm0, dword ptr [rip + integrity_int_b00cf0], 1
	vpinsrd xmm0, xmm0, dword ptr [rip + integrity_int_b00d04], 2
	vpinsrd xmm0, xmm0, dword ptr [rip + integrity_int_b00cf8], 3
	vmovd xmm1, dword ptr [rip + integrity_int_b00d0c]
	vpinsrd xmm1, xmm1, dword ptr [rip + integrity_int_b00d00], 1
	vpinsrd xmm1, xmm1, dword ptr [rip + integrity_int_b00cf4], 2
	vpinsrd xmm1, xmm1, dword ptr [rip + integrity_int_b00d08], 3
	vinserti128 ymm0, ymm0, xmm1, 1
	vpxor ymm0, ymm0, ymmword ptr [rip + integrity_block_aebba0]
	vmovdqu ymmword ptr [rdi], ymm0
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
	.size decode_hidden_32_bytes, . - decode_hidden_32_bytes
.endif

// Finds the seal section in the carried menu image and copies out its checked record.
.ifndef FROM_C_read_menu_seal_record
	.section .text.read_menu_seal_record,"ax",@progbits
	.globl read_menu_seal_record
	.type read_menu_seal_record,@function
read_menu_seal_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	lea r10, [rip + data_b4d1c0]
	mov eax, 2
	movzx edx, word ptr [r10 + 62]
	movzx esi, word ptr [r10 + 60]
	cmp dx, si
	jae .L14eda
	mov r11, qword ptr [r10 + 40]
	shl edx, 6
	lea rcx, [r10 + r11]
	mov r8, qword ptr [rdx + rcx + 24]
	mov r9, qword ptr [rdx + rcx + 32]
	lea rdx, [rip + data_e1bab8]
	sub rdx, r10
	mov rbx, rdx
	sub rbx, r8
	setb r14b
	cmp r9, rbx
	seta bl
	or bl, r14b
	je .L14ee3
.L14eda:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L14ee3:
	add r8, r10
	lea r11, [r11 + r10 + 32]
	shl esi, 6
	xor r10d, r10d
	movabs rbx, 7017850042386312238
	movabs r14, 30506385839972708
	jmp .L14f19
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14f10:
	add r10, 64
	cmp rsi, r10
	je .L14eda
.L14f19:
	mov r15d, dword ptr [r11 + r10 - 32]
	mov r12, r9
	sub r12, r15
	jbe .L14f10
	cmp r12, 14
	jb .L14f10
	mov r12, qword ptr [r8 + r15]
	mov r15, qword ptr [r8 + r15 + 6]
	xor r12, rbx
	xor r15, r14
	or r15, r12
	jne .L14f10
	mov rsi, qword ptr [r10 + rcx + 24]
	sub rdx, rsi
	setb r8b
	cmp dword ptr [r10 + rcx + 4], 1
	jne .L14eda
	mov rcx, qword ptr [r10 + rcx + 32]
	cmp rcx, 488
	jb .L14eda
	test r8b, r8b
	jne .L14eda
	cmp rcx, rdx
	ja .L14eda
	add rsi, qword ptr [rip + pointer_a728a8]
	mov edx, 488
	mov rbx, rdi
	call qword ptr [rip + memcpy_ptr]
	cmp dword ptr [rbx], 1279346003
	mov eax, 3
	jne .L14eda
	cmp dword ptr [rbx + 4], 1
	jne .L14eda
	xor eax, eax
	cmp dword ptr [rbx + 56], 9
	setae al
	lea eax, [rax + 2*rax]
	jmp .L14eda
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_menu_seal_record, . - read_menu_seal_record
.endif

// Unsure: checks the menu image's section count and stored values against the seal.
.ifndef FROM_C_verify_menu_seal_record
	.section .text.verify_menu_seal_record,"ax",@progbits
	.globl verify_menu_seal_record
	.type verify_menu_seal_record,@function
verify_menu_seal_record:
	sub rsp, 280
	lea rdx, [rip + data_b4d1c0]
	mov qword ptr [rsp - 120], rsi
	mov eax, 4
	movzx ecx, word ptr [rdx + 56]
	cmp dword ptr [rdi + 56], ecx
	jne .L150d5
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rsp + 240], ymm0
	vmovups ymmword ptr [rsp + 208], ymm0
	vmovups ymmword ptr [rsp + 176], ymm0
	vmovups ymmword ptr [rsp + 144], ymm0
	vmovups ymmword ptr [rsp + 112], ymm0
	vmovups ymmword ptr [rsp + 80], ymm0
	vmovups ymmword ptr [rsp + 48], ymm0
	vmovups ymmword ptr [rsp + 16], ymm0
	vmovups ymmword ptr [rsp - 16], ymm0
	vmovups ymmword ptr [rsp - 48], ymm0
	vmovups ymmword ptr [rsp - 80], ymm0
	vmovups ymmword ptr [rsp - 112], ymm0
	test rcx, rcx
	je .L150e0
	add rdx, qword ptr [rdx + 32]
	mov eax, ecx
	xor esi, esi
	shl eax, 4
	lea rax, [rax + 2*rax]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15060:
	mov r8, qword ptr [rdx]
	vmovups xmm0, xmmword ptr [rdx + 8]
	vmovups xmm1, xmmword ptr [rdx + 32]
	mov qword ptr [rsp + rsi - 112], r8
	mov r8, qword ptr [rdx + 48]
	add rdx, 56
	vmovups xmmword ptr [rsp + rsi - 104], xmm0
	vmovups xmmword ptr [rsp + rsi - 88], xmm1
	mov qword ptr [rsp + rsi - 72], r8
	add rsi, 48
	cmp rax, rsi
	jne .L15060
	shl ecx, 4
	xor r9d, r9d
	xor esi, esi
	lea rax, [rdi + 64]
	lea rdx, [rsp - 112]
	lea rcx, [rcx + 2*rcx]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L150b0:
	movzx r8d, byte ptr [rax + rsi]
	xor r8b, byte ptr [rdx + rsi]
	inc rsi
	movzx r8d, r8b
	or r8d, r9d
	mov r9d, r8d
	cmp rcx, rsi
	jne .L150b0
	mov eax, 5
	test r8d, r8d
	je .L150e9
.L150d5:
	add rsp, 280
	vzeroupper
	ret
.L150e0:
	lea rax, [rdi + 64]
	lea rcx, [rsp - 112]
.L150e9:
	add rdi, 448
	lea rax, [rsp - 120]
	movzx ecx, byte ptr [rdi]
	xor cl, byte ptr [rax]
	movzx ecx, cl
	movzx edx, byte ptr [rdi + 1]
	xor dl, byte ptr [rax + 1]
	movzx edx, dl
	or edx, ecx
	movzx ecx, byte ptr [rdi + 2]
	xor cl, byte ptr [rax + 2]
	movzx ecx, cl
	or ecx, edx
	movzx edx, byte ptr [rdi + 3]
	xor dl, byte ptr [rax + 3]
	movzx edx, dl
	or edx, ecx
	movzx ecx, byte ptr [rdi + 4]
	xor cl, byte ptr [rax + 4]
	movzx ecx, cl
	or ecx, edx
	movzx edx, byte ptr [rdi + 5]
	xor dl, byte ptr [rax + 5]
	movzx edx, dl
	or edx, ecx
	movzx ecx, byte ptr [rdi + 6]
	xor cl, byte ptr [rax + 6]
	movzx ecx, cl
	or ecx, edx
	movzx edx, byte ptr [rdi + 7]
	xor dl, byte ptr [rax + 7]
	mov eax, 6
	movzx edx, dl
	or edx, ecx
	test edx, edx
	cmove eax, edx
	add rsp, 280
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
	.size verify_menu_seal_record, . - verify_menu_seal_record
.endif

// Feeds more data into a running SHA-256 hash.
.ifndef FROM_C_update_sha256
	.section .text.update_sha256,"ax",@progbits
	.globl update_sha256
	.type update_sha256,@function
update_sha256:
	add qword ptr [rdi], rdx
	test rdx, rdx
	je .L16e01
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov eax, dword ptr [rdi + 104]
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	lea r13, [rdi + 40]
	jmp .L16b2c
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16b20:
	add r14, r12
	sub rbx, r12
	je .L16df0
.L16b2c:
	mov r12d, 64
	mov edi, eax
	mov rsi, r14
	sub r12d, eax
	cmp rbx, r12
	cmovb r12, rbx
	add rdi, r13
	mov rdx, r12
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [r15 + 104]
	add eax, r12d
	mov dword ptr [r15 + 104], eax
	cmp eax, 64
	jne .L16b20
	vmovdqu xmm0, xmmword ptr [r15 + 40]
	vmovd xmm5, dword ptr [rip + block_ab8530]
	vmovdqu xmm1, xmmword ptr [r15 + 56]
	vmovd xmm6, dword ptr [rip + block_ab6bc0]
	vmovd xmm7, dword ptr [rip + block_ab58d0]
	mov eax, 16
	mov qword ptr [rbp - 48], r12
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 64], rbx
	vpshufb xmm2, xmm1, xmm5
	vpshufb xmm3, xmm0, xmm5
	vpshufb xmm4, xmm0, xmm6
	vpshufb xmm0, xmm0, xmm7
	vpunpckldq xmm2, xmm3, xmm2
	vpshufb xmm3, xmm1, xmm6
	vpshufb xmm1, xmm1, xmm7
	vpunpckldq xmm0, xmm0, xmm1
	vmovdqu ymm1, ymmword ptr [r15 + 40]
	vpmovzxbd ymm2, xmm2
	vpunpckldq xmm3, xmm4, xmm3
	vpmovzxbd ymm0, xmm0
	vpslld ymm2, ymm2, 16
	vpslld ymm1, ymm1, 24
	vpor ymm1, ymm2, ymm1
	vpmovzxbd ymm2, xmm3
	vpslld ymm2, ymm2, 8
	vpor ymm0, ymm2, ymm0
	vpor ymm0, ymm1, ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu xmm0, xmmword ptr [r15 + 72]
	vmovdqu xmm1, xmmword ptr [r15 + 88]
	vpshufb xmm2, xmm1, xmm5
	vpshufb xmm3, xmm0, xmm5
	vpshufb xmm4, xmm0, xmm6
	vpshufb xmm0, xmm0, xmm7
	vpunpckldq xmm2, xmm3, xmm2
	vpshufb xmm3, xmm1, xmm6
	vpshufb xmm1, xmm1, xmm7
	vpunpckldq xmm0, xmm0, xmm1
	vmovdqu ymm1, ymmword ptr [r15 + 72]
	vpunpckldq xmm3, xmm4, xmm3
	vpmovzxbd ymm2, xmm2
	vpmovzxbd ymm3, xmm3
	vpmovzxbd ymm0, xmm0
	vpslld ymm2, ymm2, 16
	vpslld ymm3, ymm3, 8
	vpor ymm0, ymm3, ymm0
	vpslld ymm1, ymm1, 24
	vpor ymm1, ymm2, ymm1
	vpor ymm0, ymm1, ymm0
	vmovdqu ymmword ptr [rbp - 288], ymm0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16c70:
	mov ecx, dword ptr [rbp + 4*rax - 380]
	mov edx, dword ptr [rbp + 4*rax - 328]
	rorx esi, ecx, 7
	rorx edi, ecx, 18
	shr ecx, 3
	xor edi, esi
	rorx esi, edx, 17
	xor ecx, edi
	add ecx, dword ptr [rbp + 4*rax - 384]
	rorx edi, edx, 19
	shr edx, 10
	add ecx, dword ptr [rbp + 4*rax - 348]
	xor edi, esi
	xor edx, edi
	add ecx, edx
	mov dword ptr [rbp + 4*rax - 320], ecx
	inc rax
	cmp rax, 64
	jne .L16c70
	vmovdqu xmm1, xmmword ptr [r15 + 8]
	vmovdqu xmm0, xmmword ptr [r15 + 24]
	mov r11d, dword ptr [r15 + 8]
	mov edi, dword ptr [r15 + 12]
	mov r8d, dword ptr [r15 + 16]
	mov r9d, dword ptr [r15 + 20]
	mov eax, dword ptr [r15 + 24]
	mov ecx, dword ptr [r15 + 28]
	mov r13d, dword ptr [r15 + 32]
	mov esi, dword ptr [r15 + 36]
	xor r10d, r10d
	lea r12, [rip + integrity_data_b02950]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L16d00:
	mov ebx, esi
	mov esi, r13d
	mov r13d, ecx
	mov ecx, eax
	mov eax, r9d
	mov r9d, r8d
	mov r8d, edi
	mov edi, r11d
	rorx r11d, ecx, 6
	rorx r14d, ecx, 11
	mov edx, r13d
	xor r14d, r11d
	rorx r11d, ecx, 25
	and edx, ecx
	xor r11d, r14d
	andn r14d, ecx, esi
	or r14d, edx
	rorx edx, edi, 2
	add r14d, ebx
	mov ebx, r9d
	add r14d, r11d
	add r14d, dword ptr [r10 + r12]
	rorx r11d, edi, 13
	xor ebx, r8d
	add r14d, dword ptr [rbp + r10 - 320]
	xor r11d, edx
	rorx edx, edi, 22
	and ebx, edi
	add r10, 4
	xor edx, r11d
	mov r11d, r9d
	and r11d, r8d
	xor r11d, ebx
	add r11d, edx
	add eax, r14d
	add r11d, r14d
	cmp r10, 256
	jne .L16d00
	vmovd xmm2, r11d
	mov rbx, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 56]
	mov r12, qword ptr [rbp - 48]
	vpinsrd xmm2, xmm2, edi, 1
	vpinsrd xmm2, xmm2, r8d, 2
	vpinsrd xmm2, xmm2, r9d, 3
	vpaddd xmm1, xmm2, xmm1
	vmovdqu xmmword ptr [r15 + 8], xmm1
	vmovd xmm1, eax
	xor eax, eax
	vpinsrd xmm1, xmm1, ecx, 1
	vpinsrd xmm1, xmm1, r13d, 2
	lea r13, [r15 + 40]
	vpinsrd xmm1, xmm1, esi, 3
	vpaddd xmm0, xmm1, xmm0
	vmovdqu xmmword ptr [r15 + 24], xmm0
	mov dword ptr [r15 + 104], 0
	jmp .L16b20
.L16df0:
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L16e01:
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
	.size update_sha256, . - update_sha256
.endif

// Pads the SHA-256 state and writes out the 32 byte digest.
.ifndef FROM_C_finish_sha256
	.section .text.finish_sha256,"ax",@progbits
	.globl finish_sha256
	.type finish_sha256,@function
finish_sha256:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r12, qword ptr [rdi]
	mov rbx, rsi
	lea rsi, [rbp - 33]
	mov edx, 1
	mov r14, rdi
	mov byte ptr [rbp - 33], -128
	call update_sha256
	mov byte ptr [rbp - 33], 0
	cmp dword ptr [r14 + 104], 56
	je .L16e67
	lea r15, [rbp - 33]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L16e50:
	mov edx, 1
	mov rdi, r14
	mov rsi, r15
	call update_sha256
	cmp dword ptr [r14 + 104], 56
	jne .L16e50
.L16e67:
	shl r12, 3
	lea rsi, [rbp - 41]
	mov edx, 8
	mov rdi, r14
	movbe qword ptr [rbp - 41], r12
	call update_sha256
	movzx eax, byte ptr [r14 + 11]
	mov byte ptr [rbx], al
	movzx eax, byte ptr [r14 + 10]
	mov byte ptr [rbx + 1], al
	movzx eax, byte ptr [r14 + 9]
	mov byte ptr [rbx + 2], al
	movzx eax, byte ptr [r14 + 8]
	mov byte ptr [rbx + 3], al
	movzx eax, byte ptr [r14 + 15]
	mov byte ptr [rbx + 4], al
	movzx eax, byte ptr [r14 + 14]
	mov byte ptr [rbx + 5], al
	movzx eax, byte ptr [r14 + 13]
	mov byte ptr [rbx + 6], al
	movzx eax, byte ptr [r14 + 12]
	mov byte ptr [rbx + 7], al
	movzx eax, byte ptr [r14 + 19]
	mov byte ptr [rbx + 8], al
	movzx eax, byte ptr [r14 + 18]
	mov byte ptr [rbx + 9], al
	movzx eax, byte ptr [r14 + 17]
	mov byte ptr [rbx + 10], al
	movzx eax, byte ptr [r14 + 16]
	mov byte ptr [rbx + 11], al
	movzx eax, byte ptr [r14 + 23]
	mov byte ptr [rbx + 12], al
	movzx eax, byte ptr [r14 + 22]
	mov byte ptr [rbx + 13], al
	movzx eax, byte ptr [r14 + 21]
	mov byte ptr [rbx + 14], al
	movzx eax, byte ptr [r14 + 20]
	mov byte ptr [rbx + 15], al
	movzx eax, byte ptr [r14 + 27]
	mov byte ptr [rbx + 16], al
	movzx eax, byte ptr [r14 + 26]
	mov byte ptr [rbx + 17], al
	movzx eax, byte ptr [r14 + 25]
	mov byte ptr [rbx + 18], al
	movzx eax, byte ptr [r14 + 24]
	mov byte ptr [rbx + 19], al
	movzx eax, byte ptr [r14 + 31]
	mov byte ptr [rbx + 20], al
	movzx eax, byte ptr [r14 + 30]
	mov byte ptr [rbx + 21], al
	movzx eax, byte ptr [r14 + 29]
	mov byte ptr [rbx + 22], al
	movzx eax, byte ptr [r14 + 28]
	mov byte ptr [rbx + 23], al
	movzx eax, byte ptr [r14 + 35]
	mov byte ptr [rbx + 24], al
	movzx eax, byte ptr [r14 + 34]
	mov byte ptr [rbx + 25], al
	movzx eax, byte ptr [r14 + 33]
	mov byte ptr [rbx + 26], al
	movzx eax, byte ptr [r14 + 32]
	mov byte ptr [rbx + 27], al
	movzx eax, byte ptr [r14 + 39]
	mov byte ptr [rbx + 28], al
	movzx eax, byte ptr [r14 + 38]
	mov byte ptr [rbx + 29], al
	movzx eax, byte ptr [r14 + 37]
	mov byte ptr [rbx + 30], al
	movzx eax, byte ptr [r14 + 36]
	mov byte ptr [rbx + 31], al
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size finish_sha256, . - finish_sha256
.endif

// Hashes a buffer with SHA-256 in one call.
.ifndef FROM_C_compute_sha256_81970
	.section .text.compute_sha256_81970,"ax",@progbits
	.globl compute_sha256_81970
	.type compute_sha256_81970,@function
compute_sha256_81970:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 112
	vmovaps ymm0, ymmword ptr [rip + block_ae98e0]
	lea r14, [rbp - 128]
	mov rbx, rdx
	mov rdx, rsi
	mov rsi, rdi
	mov qword ptr [rbp - 128], 0
	mov dword ptr [rbp - 24], 0
	mov rdi, r14
	vmovups ymmword ptr [rbp - 120], ymm0
	vzeroupper
	call update_sha256_836a0
	mov rdi, r14
	mov rsi, rbx
	call finish_sha256_839d0
	add rsp, 112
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
	int3
	int3
	int3
	.size compute_sha256_81970, . - compute_sha256_81970
.endif

// Unsure: builds 32 bytes by XORing built in constants into the output.
.ifndef FROM_C_decode_hidden_32_bytes_819d0
	.section .text.decode_hidden_32_bytes_819d0,"ax",@progbits
	.globl decode_hidden_32_bytes_819d0
	.type decode_hidden_32_bytes_819d0,@function
decode_hidden_32_bytes_819d0:
	vmovd xmm0, dword ptr [rip + integrity_int_b469bc]
	vpinsrd xmm0, xmm0, dword ptr [rip + integrity_int_b469b0], 1
	vpinsrd xmm0, xmm0, dword ptr [rip + integrity_int_b469c4], 2
	vpinsrd xmm0, xmm0, dword ptr [rip + integrity_int_b469b8], 3
	vmovd xmm1, dword ptr [rip + integrity_int_b469cc]
	vpinsrd xmm1, xmm1, dword ptr [rip + integrity_int_b469c0], 1
	vpinsrd xmm1, xmm1, dword ptr [rip + integrity_int_b469b4], 2
	vpinsrd xmm1, xmm1, dword ptr [rip + integrity_int_b469c8], 3
	vinserti128 ymm0, ymm0, xmm1, 1
	vpxor ymm0, ymm0, ymmword ptr [rip + integrity_block_aebba0]
	vmovdqu ymmword ptr [rdi], ymm0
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
	.size decode_hidden_32_bytes_819d0, . - decode_hidden_32_bytes_819d0
.endif

// Finds the seal section in the carried menu image and copies out its checked record.
.ifndef FROM_C_read_menu_seal_record_81a40
	.section .text.read_menu_seal_record_81a40,"ax",@progbits
	.globl read_menu_seal_record_81a40
	.type read_menu_seal_record_81a40,@function
read_menu_seal_record_81a40:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	lea r10, [rip + data_e1bac0]
	mov eax, 2
	movzx edx, word ptr [r10 + 62]
	movzx esi, word ptr [r10 + 60]
	cmp dx, si
	jae .L81a9a
	mov r11, qword ptr [r10 + 40]
	shl edx, 6
	lea rcx, [r10 + r11]
	mov r8, qword ptr [rdx + rcx + 24]
	mov r9, qword ptr [rdx + rcx + 32]
	lea rdx, [rip + data_10ea3c8]
	sub rdx, r10
	mov rbx, rdx
	sub rbx, r8
	setb r14b
	cmp r9, rbx
	seta bl
	or bl, r14b
	je .L81aa3
.L81a9a:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L81aa3:
	add r8, r10
	lea r11, [r11 + r10 + 32]
	shl esi, 6
	xor r10d, r10d
	movabs rbx, 7017850042386312238
	movabs r14, 30506385839972708
	jmp .L81ad9
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L81ad0:
	add r10, 64
	cmp rsi, r10
	je .L81a9a
.L81ad9:
	mov r15d, dword ptr [r11 + r10 - 32]
	mov r12, r9
	sub r12, r15
	jbe .L81ad0
	cmp r12, 14
	jb .L81ad0
	mov r12, qword ptr [r8 + r15]
	mov r15, qword ptr [r8 + r15 + 6]
	xor r12, rbx
	xor r15, r14
	or r15, r12
	jne .L81ad0
	mov rsi, qword ptr [r10 + rcx + 24]
	sub rdx, rsi
	setb r8b
	cmp dword ptr [r10 + rcx + 4], 1
	jne .L81a9a
	mov rcx, qword ptr [r10 + rcx + 32]
	cmp rcx, 488
	jb .L81a9a
	test r8b, r8b
	jne .L81a9a
	cmp rcx, rdx
	ja .L81a9a
	add rsi, qword ptr [rip + pointer_a72bc0]
	mov edx, 488
	mov rbx, rdi
	call qword ptr [rip + memcpy_ptr]
	cmp dword ptr [rbx], 1279346003
	mov eax, 3
	jne .L81a9a
	cmp dword ptr [rbx + 4], 1
	jne .L81a9a
	xor eax, eax
	cmp dword ptr [rbx + 56], 9
	setae al
	lea eax, [rax + 2*rax]
	jmp .L81a9a
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_menu_seal_record_81a40, . - read_menu_seal_record_81a40
.endif

// Unsure: checks the menu image's section count and stored values against the seal.
.ifndef FROM_C_verify_menu_seal_record_81b80
	.section .text.verify_menu_seal_record_81b80,"ax",@progbits
	.globl verify_menu_seal_record_81b80
	.type verify_menu_seal_record_81b80,@function
verify_menu_seal_record_81b80:
	sub rsp, 280
	lea rdx, [rip + data_e1bac0]
	mov qword ptr [rsp - 120], rsi
	mov eax, 4
	movzx ecx, word ptr [rdx + 56]
	cmp dword ptr [rdi + 56], ecx
	jne .L81c95
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rsp + 240], ymm0
	vmovups ymmword ptr [rsp + 208], ymm0
	vmovups ymmword ptr [rsp + 176], ymm0
	vmovups ymmword ptr [rsp + 144], ymm0
	vmovups ymmword ptr [rsp + 112], ymm0
	vmovups ymmword ptr [rsp + 80], ymm0
	vmovups ymmword ptr [rsp + 48], ymm0
	vmovups ymmword ptr [rsp + 16], ymm0
	vmovups ymmword ptr [rsp - 16], ymm0
	vmovups ymmword ptr [rsp - 48], ymm0
	vmovups ymmword ptr [rsp - 80], ymm0
	vmovups ymmword ptr [rsp - 112], ymm0
	test rcx, rcx
	je .L81ca0
	add rdx, qword ptr [rdx + 32]
	mov eax, ecx
	xor esi, esi
	shl eax, 4
	lea rax, [rax + 2*rax]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L81c20:
	mov r8, qword ptr [rdx]
	vmovups xmm0, xmmword ptr [rdx + 8]
	vmovups xmm1, xmmword ptr [rdx + 32]
	mov qword ptr [rsp + rsi - 112], r8
	mov r8, qword ptr [rdx + 48]
	add rdx, 56
	vmovups xmmword ptr [rsp + rsi - 104], xmm0
	vmovups xmmword ptr [rsp + rsi - 88], xmm1
	mov qword ptr [rsp + rsi - 72], r8
	add rsi, 48
	cmp rax, rsi
	jne .L81c20
	shl ecx, 4
	xor r9d, r9d
	xor esi, esi
	lea rax, [rdi + 64]
	lea rdx, [rsp - 112]
	lea rcx, [rcx + 2*rcx]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L81c70:
	movzx r8d, byte ptr [rax + rsi]
	xor r8b, byte ptr [rdx + rsi]
	inc rsi
	movzx r8d, r8b
	or r8d, r9d
	mov r9d, r8d
	cmp rcx, rsi
	jne .L81c70
	mov eax, 5
	test r8d, r8d
	je .L81ca9
.L81c95:
	add rsp, 280
	vzeroupper
	ret
.L81ca0:
	lea rax, [rdi + 64]
	lea rcx, [rsp - 112]
.L81ca9:
	add rdi, 448
	lea rax, [rsp - 120]
	movzx ecx, byte ptr [rdi]
	xor cl, byte ptr [rax]
	movzx ecx, cl
	movzx edx, byte ptr [rdi + 1]
	xor dl, byte ptr [rax + 1]
	movzx edx, dl
	or edx, ecx
	movzx ecx, byte ptr [rdi + 2]
	xor cl, byte ptr [rax + 2]
	movzx ecx, cl
	or ecx, edx
	movzx edx, byte ptr [rdi + 3]
	xor dl, byte ptr [rax + 3]
	movzx edx, dl
	or edx, ecx
	movzx ecx, byte ptr [rdi + 4]
	xor cl, byte ptr [rax + 4]
	movzx ecx, cl
	or ecx, edx
	movzx edx, byte ptr [rdi + 5]
	xor dl, byte ptr [rax + 5]
	movzx edx, dl
	or edx, ecx
	movzx ecx, byte ptr [rdi + 6]
	xor cl, byte ptr [rax + 6]
	movzx ecx, cl
	or ecx, edx
	movzx edx, byte ptr [rdi + 7]
	xor dl, byte ptr [rax + 7]
	mov eax, 6
	movzx edx, dl
	or edx, ecx
	test edx, edx
	cmove eax, edx
	add rsp, 280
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
	.size verify_menu_seal_record_81b80, . - verify_menu_seal_record_81b80
.endif

// Feeds more data into a running SHA-256 hash.
.ifndef FROM_C_update_sha256_836a0
	.section .text.update_sha256_836a0,"ax",@progbits
	.globl update_sha256_836a0
	.type update_sha256_836a0,@function
update_sha256_836a0:
	add qword ptr [rdi], rdx
	test rdx, rdx
	je .L839c1
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov eax, dword ptr [rdi + 104]
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	lea r13, [rdi + 40]
	jmp .L836ec
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L836e0:
	add r14, r12
	sub rbx, r12
	je .L839b0
.L836ec:
	mov r12d, 64
	mov edi, eax
	mov rsi, r14
	sub r12d, eax
	cmp rbx, r12
	cmovb r12, rbx
	add rdi, r13
	mov rdx, r12
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [r15 + 104]
	add eax, r12d
	mov dword ptr [r15 + 104], eax
	cmp eax, 64
	jne .L836e0
	vmovdqu xmm0, xmmword ptr [r15 + 40]
	vmovd xmm5, dword ptr [rip + block_ab8530]
	vmovdqu xmm1, xmmword ptr [r15 + 56]
	vmovd xmm6, dword ptr [rip + block_ab6bc0]
	vmovd xmm7, dword ptr [rip + block_ab58d0]
	mov eax, 16
	mov qword ptr [rbp - 48], r12
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 64], rbx
	vpshufb xmm2, xmm1, xmm5
	vpshufb xmm3, xmm0, xmm5
	vpshufb xmm4, xmm0, xmm6
	vpshufb xmm0, xmm0, xmm7
	vpunpckldq xmm2, xmm3, xmm2
	vpshufb xmm3, xmm1, xmm6
	vpshufb xmm1, xmm1, xmm7
	vpunpckldq xmm0, xmm0, xmm1
	vmovdqu ymm1, ymmword ptr [r15 + 40]
	vpmovzxbd ymm2, xmm2
	vpunpckldq xmm3, xmm4, xmm3
	vpmovzxbd ymm0, xmm0
	vpslld ymm2, ymm2, 16
	vpslld ymm1, ymm1, 24
	vpor ymm1, ymm2, ymm1
	vpmovzxbd ymm2, xmm3
	vpslld ymm2, ymm2, 8
	vpor ymm0, ymm2, ymm0
	vpor ymm0, ymm1, ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu xmm0, xmmword ptr [r15 + 72]
	vmovdqu xmm1, xmmword ptr [r15 + 88]
	vpshufb xmm2, xmm1, xmm5
	vpshufb xmm3, xmm0, xmm5
	vpshufb xmm4, xmm0, xmm6
	vpshufb xmm0, xmm0, xmm7
	vpunpckldq xmm2, xmm3, xmm2
	vpshufb xmm3, xmm1, xmm6
	vpshufb xmm1, xmm1, xmm7
	vpunpckldq xmm0, xmm0, xmm1
	vmovdqu ymm1, ymmword ptr [r15 + 72]
	vpunpckldq xmm3, xmm4, xmm3
	vpmovzxbd ymm2, xmm2
	vpmovzxbd ymm3, xmm3
	vpmovzxbd ymm0, xmm0
	vpslld ymm2, ymm2, 16
	vpslld ymm3, ymm3, 8
	vpor ymm0, ymm3, ymm0
	vpslld ymm1, ymm1, 24
	vpor ymm1, ymm2, ymm1
	vpor ymm0, ymm1, ymm0
	vmovdqu ymmword ptr [rbp - 288], ymm0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L83830:
	mov ecx, dword ptr [rbp + 4*rax - 380]
	mov edx, dword ptr [rbp + 4*rax - 328]
	rorx esi, ecx, 7
	rorx edi, ecx, 18
	shr ecx, 3
	xor edi, esi
	rorx esi, edx, 17
	xor ecx, edi
	add ecx, dword ptr [rbp + 4*rax - 384]
	rorx edi, edx, 19
	shr edx, 10
	add ecx, dword ptr [rbp + 4*rax - 348]
	xor edi, esi
	xor edx, edi
	add ecx, edx
	mov dword ptr [rbp + 4*rax - 320], ecx
	inc rax
	cmp rax, 64
	jne .L83830
	vmovdqu xmm1, xmmword ptr [r15 + 8]
	vmovdqu xmm0, xmmword ptr [r15 + 24]
	mov r11d, dword ptr [r15 + 8]
	mov edi, dword ptr [r15 + 12]
	mov r8d, dword ptr [r15 + 16]
	mov r9d, dword ptr [r15 + 20]
	mov eax, dword ptr [r15 + 24]
	mov ecx, dword ptr [r15 + 28]
	mov r13d, dword ptr [r15 + 32]
	mov esi, dword ptr [r15 + 36]
	xor r10d, r10d
	lea r12, [rip + integrity_data_b48620]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L838c0:
	mov ebx, esi
	mov esi, r13d
	mov r13d, ecx
	mov ecx, eax
	mov eax, r9d
	mov r9d, r8d
	mov r8d, edi
	mov edi, r11d
	rorx r11d, ecx, 6
	rorx r14d, ecx, 11
	mov edx, r13d
	xor r14d, r11d
	rorx r11d, ecx, 25
	and edx, ecx
	xor r11d, r14d
	andn r14d, ecx, esi
	or r14d, edx
	rorx edx, edi, 2
	add r14d, ebx
	mov ebx, r9d
	add r14d, r11d
	add r14d, dword ptr [r10 + r12]
	rorx r11d, edi, 13
	xor ebx, r8d
	add r14d, dword ptr [rbp + r10 - 320]
	xor r11d, edx
	rorx edx, edi, 22
	and ebx, edi
	add r10, 4
	xor edx, r11d
	mov r11d, r9d
	and r11d, r8d
	xor r11d, ebx
	add r11d, edx
	add eax, r14d
	add r11d, r14d
	cmp r10, 256
	jne .L838c0
	vmovd xmm2, r11d
	mov rbx, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 56]
	mov r12, qword ptr [rbp - 48]
	vpinsrd xmm2, xmm2, edi, 1
	vpinsrd xmm2, xmm2, r8d, 2
	vpinsrd xmm2, xmm2, r9d, 3
	vpaddd xmm1, xmm2, xmm1
	vmovdqu xmmword ptr [r15 + 8], xmm1
	vmovd xmm1, eax
	xor eax, eax
	vpinsrd xmm1, xmm1, ecx, 1
	vpinsrd xmm1, xmm1, r13d, 2
	lea r13, [r15 + 40]
	vpinsrd xmm1, xmm1, esi, 3
	vpaddd xmm0, xmm1, xmm0
	vmovdqu xmmword ptr [r15 + 24], xmm0
	mov dword ptr [r15 + 104], 0
	jmp .L836e0
.L839b0:
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L839c1:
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
	.size update_sha256_836a0, . - update_sha256_836a0
.endif

// Pads the SHA-256 state and writes out the 32 byte digest.
.ifndef FROM_C_finish_sha256_839d0
	.section .text.finish_sha256_839d0,"ax",@progbits
	.globl finish_sha256_839d0
	.type finish_sha256_839d0,@function
finish_sha256_839d0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r12, qword ptr [rdi]
	mov rbx, rsi
	lea rsi, [rbp - 33]
	mov edx, 1
	mov r14, rdi
	mov byte ptr [rbp - 33], -128
	call update_sha256_836a0
	mov byte ptr [rbp - 33], 0
	cmp dword ptr [r14 + 104], 56
	je .L83a27
	lea r15, [rbp - 33]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L83a10:
	mov edx, 1
	mov rdi, r14
	mov rsi, r15
	call update_sha256_836a0
	cmp dword ptr [r14 + 104], 56
	jne .L83a10
.L83a27:
	shl r12, 3
	lea rsi, [rbp - 41]
	mov edx, 8
	mov rdi, r14
	movbe qword ptr [rbp - 41], r12
	call update_sha256_836a0
	movzx eax, byte ptr [r14 + 11]
	mov byte ptr [rbx], al
	movzx eax, byte ptr [r14 + 10]
	mov byte ptr [rbx + 1], al
	movzx eax, byte ptr [r14 + 9]
	mov byte ptr [rbx + 2], al
	movzx eax, byte ptr [r14 + 8]
	mov byte ptr [rbx + 3], al
	movzx eax, byte ptr [r14 + 15]
	mov byte ptr [rbx + 4], al
	movzx eax, byte ptr [r14 + 14]
	mov byte ptr [rbx + 5], al
	movzx eax, byte ptr [r14 + 13]
	mov byte ptr [rbx + 6], al
	movzx eax, byte ptr [r14 + 12]
	mov byte ptr [rbx + 7], al
	movzx eax, byte ptr [r14 + 19]
	mov byte ptr [rbx + 8], al
	movzx eax, byte ptr [r14 + 18]
	mov byte ptr [rbx + 9], al
	movzx eax, byte ptr [r14 + 17]
	mov byte ptr [rbx + 10], al
	movzx eax, byte ptr [r14 + 16]
	mov byte ptr [rbx + 11], al
	movzx eax, byte ptr [r14 + 23]
	mov byte ptr [rbx + 12], al
	movzx eax, byte ptr [r14 + 22]
	mov byte ptr [rbx + 13], al
	movzx eax, byte ptr [r14 + 21]
	mov byte ptr [rbx + 14], al
	movzx eax, byte ptr [r14 + 20]
	mov byte ptr [rbx + 15], al
	movzx eax, byte ptr [r14 + 27]
	mov byte ptr [rbx + 16], al
	movzx eax, byte ptr [r14 + 26]
	mov byte ptr [rbx + 17], al
	movzx eax, byte ptr [r14 + 25]
	mov byte ptr [rbx + 18], al
	movzx eax, byte ptr [r14 + 24]
	mov byte ptr [rbx + 19], al
	movzx eax, byte ptr [r14 + 31]
	mov byte ptr [rbx + 20], al
	movzx eax, byte ptr [r14 + 30]
	mov byte ptr [rbx + 21], al
	movzx eax, byte ptr [r14 + 29]
	mov byte ptr [rbx + 22], al
	movzx eax, byte ptr [r14 + 28]
	mov byte ptr [rbx + 23], al
	movzx eax, byte ptr [r14 + 35]
	mov byte ptr [rbx + 24], al
	movzx eax, byte ptr [r14 + 34]
	mov byte ptr [rbx + 25], al
	movzx eax, byte ptr [r14 + 33]
	mov byte ptr [rbx + 26], al
	movzx eax, byte ptr [r14 + 32]
	mov byte ptr [rbx + 27], al
	movzx eax, byte ptr [r14 + 39]
	mov byte ptr [rbx + 28], al
	movzx eax, byte ptr [r14 + 38]
	mov byte ptr [rbx + 29], al
	movzx eax, byte ptr [r14 + 37]
	mov byte ptr [rbx + 30], al
	movzx eax, byte ptr [r14 + 36]
	mov byte ptr [rbx + 31], al
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size finish_sha256_839d0, . - finish_sha256_839d0
.endif

// Unsure: hashes a plugin related file and compares it with a given SHA-256.
.ifndef FROM_C_check_plugin_file_hash
	.section .text.check_plugin_file_hash,"ax",@progbits
	.globl check_plugin_file_hash
	.type check_plugin_file_hash,@function
check_plugin_file_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 424
	mov dword ptr [rbp - 84], edi
	mov rdi, rsi
	mov qword ptr [rbp - 96], rdx
	mov r14, rsi
	call qword ptr [rip + strlen_ptr]
	vmovaps ymm0, ymmword ptr [rip + block_ae98e0]
	lea r12, [rbp - 456]
	mov rsi, r14
	mov rdx, rax
	mov qword ptr [rbp - 456], 0
	mov dword ptr [rbp - 352], 0
	mov rdi, r12
	vmovups ymmword ptr [rbp - 448], ymm0
	vzeroupper
	call sha256_update
	lea rsi, [rbp - 80]
	mov rdi, r12
	call sha256_final
	movzx eax, byte ptr [rbp - 64]
	lea r13, [rip + a0123456789abcd]
	movzx r14d, byte ptr [rbp - 63]
	movzx ebx, byte ptr [rbp - 62]
	movzx r11d, byte ptr [rbp - 61]
	movzx r10d, byte ptr [rbp - 60]
	movzx r9d, byte ptr [rbp - 59]
	movzx r8d, byte ptr [rbp - 58]
	movzx edi, byte ptr [rbp - 57]
	movzx esi, byte ptr [rbp - 56]
	movzx edx, byte ptr [rbp - 55]
	movzx ecx, byte ptr [rbp - 54]
	movzx r12d, byte ptr [rbp - 76]
	movzx r15d, byte ptr [rbp - 75]
	mov qword ptr [rbp - 256], rax
	shr eax, 4
	mov qword ptr [rbp - 248], r14
	mov qword ptr [rbp - 240], rbx
	mov qword ptr [rbp - 232], r11
	mov qword ptr [rbp - 224], r10
	mov qword ptr [rbp - 216], r9
	mov qword ptr [rbp - 208], r8
	mov qword ptr [rbp - 200], rdi
	mov qword ptr [rbp - 192], rsi
	mov qword ptr [rbp - 184], rdx
	mov qword ptr [rbp - 176], rcx
	movzx eax, byte ptr [rax + r13]
	vmovd xmm0, eax
	mov eax, r14d
	movzx r14d, byte ptr [rbp - 74]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 1
	mov eax, ebx
	movzx ebx, byte ptr [rbp - 73]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 2
	mov eax, r11d
	movzx r11d, byte ptr [rbp - 72]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 3
	mov eax, r10d
	movzx r10d, byte ptr [rbp - 71]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 4
	mov eax, r9d
	movzx r9d, byte ptr [rbp - 70]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 5
	mov eax, r8d
	movzx r8d, byte ptr [rbp - 69]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 6
	mov eax, edi
	movzx edi, byte ptr [rbp - 68]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 7
	mov eax, esi
	movzx esi, byte ptr [rbp - 67]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 8
	mov eax, edx
	movzx edx, byte ptr [rbp - 66]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 9
	mov eax, ecx
	movzx ecx, byte ptr [rbp - 65]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 10
	movzx eax, byte ptr [rbp - 53]
	mov qword ptr [rbp - 168], rax
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 11
	movzx eax, byte ptr [rbp - 52]
	mov qword ptr [rbp - 160], rax
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 12
	movzx eax, byte ptr [rbp - 51]
	mov qword ptr [rbp - 152], rax
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 13
	movzx eax, byte ptr [rbp - 50]
	mov qword ptr [rbp - 144], rax
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 14
	movzx eax, byte ptr [rbp - 49]
	mov qword ptr [rbp - 136], rax
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 15
	movzx eax, byte ptr [rbp - 80]
	mov qword ptr [rbp - 128], rax
	shr eax, 4
	movzx eax, byte ptr [rax + r13]
	vmovd xmm1, eax
	movzx eax, byte ptr [rbp - 79]
	mov qword ptr [rbp - 120], rax
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 1
	movzx eax, byte ptr [rbp - 78]
	mov qword ptr [rbp - 112], rax
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 2
	movzx eax, byte ptr [rbp - 77]
	mov qword ptr [rbp - 104], rax
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 3
	mov eax, r12d
	and r12d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 4
	mov eax, r15d
	and r15d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 5
	mov eax, r14d
	and r14d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 6
	mov eax, ebx
	and ebx, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 7
	mov eax, r11d
	and r11d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 8
	mov eax, r10d
	and r10d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 9
	mov eax, r9d
	and r9d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 10
	mov eax, r8d
	and r8d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 11
	mov eax, edi
	and edi, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 12
	mov eax, esi
	and esi, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 13
	mov eax, edx
	and edx, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 14
	mov eax, ecx
	and ecx, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 15
	mov rax, qword ptr [rbp - 256]
	and eax, 15
	movzx eax, byte ptr [rax + r13]
	vinserti128 ymm0, ymm1, xmm0, 1
	vmovd xmm2, eax
	mov rax, qword ptr [rbp - 248]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 1
	mov rax, qword ptr [rbp - 240]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 2
	mov rax, qword ptr [rbp - 232]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 3
	mov rax, qword ptr [rbp - 224]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 4
	mov rax, qword ptr [rbp - 216]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 5
	mov rax, qword ptr [rbp - 208]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 6
	mov rax, qword ptr [rbp - 200]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 7
	mov rax, qword ptr [rbp - 192]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 8
	mov rax, qword ptr [rbp - 184]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 9
	mov rax, qword ptr [rbp - 176]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 10
	mov rax, qword ptr [rbp - 168]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 11
	mov rax, qword ptr [rbp - 160]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 12
	mov rax, qword ptr [rbp - 152]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 13
	mov rax, qword ptr [rbp - 144]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 14
	mov rax, qword ptr [rbp - 136]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + r13], 15
	mov rax, qword ptr [rbp - 128]
	and eax, 15
	movzx eax, byte ptr [rax + r13]
	vmovd xmm3, eax
	mov rax, qword ptr [rbp - 120]
	and eax, 15
	vpinsrb xmm3, xmm3, byte ptr [rax + r13], 1
	mov rax, qword ptr [rbp - 112]
	and eax, 15
	vpinsrb xmm3, xmm3, byte ptr [rax + r13], 2
	mov rax, qword ptr [rbp - 104]
	and eax, 15
	vpinsrb xmm3, xmm3, byte ptr [rax + r13], 3
	mov eax, dword ptr [rbp - 84]
	vpinsrb xmm3, xmm3, byte ptr [r12 + r13], 4
	vpinsrb xmm3, xmm3, byte ptr [r15 + r13], 5
	vpinsrb xmm3, xmm3, byte ptr [r14 + r13], 6
	vpinsrb xmm3, xmm3, byte ptr [rbx + r13], 7
	vpinsrb xmm3, xmm3, byte ptr [r11 + r13], 8
	vpinsrb xmm3, xmm3, byte ptr [r10 + r13], 9
	vpinsrb xmm3, xmm3, byte ptr [r9 + r13], 10
	vpinsrb xmm3, xmm3, byte ptr [r8 + r13], 11
	vpinsrb xmm3, xmm3, byte ptr [rdi + r13], 12
	vpinsrb xmm3, xmm3, byte ptr [rsi + r13], 13
	vpinsrb xmm3, xmm3, byte ptr [rdx + r13], 14
	vpinsrb xmm3, xmm3, byte ptr [rcx + r13], 15
	vinserti128 ymm1, ymm3, xmm2, 1
	vpunpckhbw ymm2, ymm0, ymm1
	vpunpcklbw ymm0, ymm0, ymm1
	vperm2i128 ymm1, ymm0, ymm2, 32
	vperm2i128 ymm0, ymm0, ymm2, 49
	vmovdqu ymmword ptr [rbp - 304], ymm0
	vmovdqu ymmword ptr [rbp - 336], ymm1
	mov dword ptr [rbp - 272], 1819042094
	mov dword ptr [rbp - 269], 7827308
	test eax, eax
	js .Le43cc
	mov edi, eax
	lea rsi, [rbp - 336]
	mov edx, 260
	xor eax, eax
	xor r14d, r14d
	vzeroupper
	call qword ptr [rip + _openat_ptr]
	test eax, eax
	js .Le43cf
	lea rsi, [rbp - 456]
	mov edi, eax
	mov r15d, eax
	call qword ptr [rip + fstat_ptr]
	xor r14d, r14d
	test eax, eax
	je .Le43e7
.Le43be:
	mov edi, r15d
	vzeroupper
	call qword ptr [rip + close_ptr]
	jmp .Le43cf
.Le43cc:
	xor r14d, r14d
.Le43cf:
	mov eax, r14d
	add rsp, 424
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Le43e7:
	cmp word ptr [rbp - 448], 36863
	jg .Le43be
	cmp qword ptr [rbp - 384], 32
	jne .Le43be
	lea rsi, [rbp - 80]
	mov edx, 32
	mov edi, r15d
	call qword ptr [rip + read_ptr]
	cmp rax, 32
	jne .Le43be
	mov rax, qword ptr [rbp - 96]
	test rax, rax
	je .Le4434
	vmovdqu ymm0, ymmword ptr [rbp - 80]
	xor r14d, r14d
	vpxor ymm0, ymm0, ymmword ptr [rax]
	vptest ymm0, ymm0
	sete r14b
	jmp .Le43be
.Le4434:
	mov r14d, 1
	jmp .Le43be
	int3
	int3
	int3
	int3
	.size check_plugin_file_hash, . - check_plugin_file_hash
.endif

// Computes the SHA-256 of one buffer.
.ifndef FROM_C_sha256_hash
	.section .text.sha256_hash,"ax",@progbits
	.globl sha256_hash
	.type sha256_hash,@function
sha256_hash:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 112
	vmovaps ymm0, ymmword ptr [rip + block_ae98e0]
	lea r14, [rbp - 128]
	mov rbx, rdx
	mov rdx, rsi
	mov rsi, rdi
	mov qword ptr [rbp - 128], 0
	mov dword ptr [rbp - 24], 0
	mov rdi, r14
	vmovups ymmword ptr [rbp - 120], ymm0
	vzeroupper
	call sha256_update
	mov rdi, r14
	mov rsi, rbx
	call sha256_final
	add rsp, 112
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
	int3
	int3
	int3
	.size sha256_hash, . - sha256_hash
.endif

// Feeds data into a SHA-256 state.
.ifndef FROM_C_sha256_update
	.section .text.sha256_update,"ax",@progbits
	.globl sha256_update
	.type sha256_update,@function
sha256_update:
	add qword ptr [rdi], rdx
	test rdx, rdx
	je .Le47c1
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov eax, dword ptr [rdi + 104]
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	lea r13, [rdi + 40]
	jmp .Le44ec
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le44e0:
	add r14, r12
	sub rbx, r12
	je .Le47b0
.Le44ec:
	mov r12d, 64
	mov edi, eax
	mov rsi, r14
	sub r12d, eax
	cmp rbx, r12
	cmovb r12, rbx
	add rdi, r13
	mov rdx, r12
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [r15 + 104]
	add eax, r12d
	mov dword ptr [r15 + 104], eax
	cmp eax, 64
	jne .Le44e0
	vmovdqu xmm0, xmmword ptr [r15 + 40]
	vmovd xmm5, dword ptr [rip + block_ab8530]
	vmovdqu xmm1, xmmword ptr [r15 + 56]
	vmovd xmm6, dword ptr [rip + block_ab6bc0]
	vmovd xmm7, dword ptr [rip + block_ab58d0]
	mov eax, 16
	mov qword ptr [rbp - 48], r12
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 64], rbx
	vpshufb xmm2, xmm1, xmm5
	vpshufb xmm3, xmm0, xmm5
	vpshufb xmm4, xmm0, xmm6
	vpshufb xmm0, xmm0, xmm7
	vpunpckldq xmm2, xmm3, xmm2
	vpshufb xmm3, xmm1, xmm6
	vpshufb xmm1, xmm1, xmm7
	vpunpckldq xmm0, xmm0, xmm1
	vmovdqu ymm1, ymmword ptr [r15 + 40]
	vpmovzxbd ymm2, xmm2
	vpunpckldq xmm3, xmm4, xmm3
	vpmovzxbd ymm0, xmm0
	vpslld ymm2, ymm2, 16
	vpslld ymm1, ymm1, 24
	vpor ymm1, ymm2, ymm1
	vpmovzxbd ymm2, xmm3
	vpslld ymm2, ymm2, 8
	vpor ymm0, ymm2, ymm0
	vpor ymm0, ymm1, ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu xmm0, xmmword ptr [r15 + 72]
	vmovdqu xmm1, xmmword ptr [r15 + 88]
	vpshufb xmm2, xmm1, xmm5
	vpshufb xmm3, xmm0, xmm5
	vpshufb xmm4, xmm0, xmm6
	vpshufb xmm0, xmm0, xmm7
	vpunpckldq xmm2, xmm3, xmm2
	vpshufb xmm3, xmm1, xmm6
	vpshufb xmm1, xmm1, xmm7
	vpunpckldq xmm0, xmm0, xmm1
	vmovdqu ymm1, ymmword ptr [r15 + 72]
	vpunpckldq xmm3, xmm4, xmm3
	vpmovzxbd ymm2, xmm2
	vpmovzxbd ymm3, xmm3
	vpmovzxbd ymm0, xmm0
	vpslld ymm2, ymm2, 16
	vpslld ymm3, ymm3, 8
	vpor ymm0, ymm3, ymm0
	vpslld ymm1, ymm1, 24
	vpor ymm1, ymm2, ymm1
	vpor ymm0, ymm1, ymm0
	vmovdqu ymmword ptr [rbp - 288], ymm0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le4630:
	mov ecx, dword ptr [rbp + 4*rax - 380]
	mov edx, dword ptr [rbp + 4*rax - 328]
	rorx esi, ecx, 7
	rorx edi, ecx, 18
	shr ecx, 3
	xor edi, esi
	rorx esi, edx, 17
	xor ecx, edi
	add ecx, dword ptr [rbp + 4*rax - 384]
	rorx edi, edx, 19
	shr edx, 10
	add ecx, dword ptr [rbp + 4*rax - 348]
	xor edi, esi
	xor edx, edi
	add ecx, edx
	mov dword ptr [rbp + 4*rax - 320], ecx
	inc rax
	cmp rax, 64
	jne .Le4630
	vmovdqu xmm1, xmmword ptr [r15 + 8]
	vmovdqu xmm0, xmmword ptr [r15 + 24]
	mov r11d, dword ptr [r15 + 8]
	mov edi, dword ptr [r15 + 12]
	mov r8d, dword ptr [r15 + 16]
	mov r9d, dword ptr [r15 + 20]
	mov eax, dword ptr [r15 + 24]
	mov ecx, dword ptr [r15 + 28]
	mov r13d, dword ptr [r15 + 32]
	mov esi, dword ptr [r15 + 36]
	xor r10d, r10d
	lea r12, [rip + integrity_data_b4cf50]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Le46c0:
	mov ebx, esi
	mov esi, r13d
	mov r13d, ecx
	mov ecx, eax
	mov eax, r9d
	mov r9d, r8d
	mov r8d, edi
	mov edi, r11d
	rorx r11d, ecx, 6
	rorx r14d, ecx, 11
	mov edx, r13d
	xor r14d, r11d
	rorx r11d, ecx, 25
	and edx, ecx
	xor r11d, r14d
	andn r14d, ecx, esi
	or r14d, edx
	rorx edx, edi, 2
	add r14d, ebx
	mov ebx, r9d
	add r14d, r11d
	add r14d, dword ptr [r10 + r12]
	rorx r11d, edi, 13
	xor ebx, r8d
	add r14d, dword ptr [rbp + r10 - 320]
	xor r11d, edx
	rorx edx, edi, 22
	and ebx, edi
	add r10, 4
	xor edx, r11d
	mov r11d, r9d
	and r11d, r8d
	xor r11d, ebx
	add r11d, edx
	add eax, r14d
	add r11d, r14d
	cmp r10, 256
	jne .Le46c0
	vmovd xmm2, r11d
	mov rbx, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 56]
	mov r12, qword ptr [rbp - 48]
	vpinsrd xmm2, xmm2, edi, 1
	vpinsrd xmm2, xmm2, r8d, 2
	vpinsrd xmm2, xmm2, r9d, 3
	vpaddd xmm1, xmm2, xmm1
	vmovdqu xmmword ptr [r15 + 8], xmm1
	vmovd xmm1, eax
	xor eax, eax
	vpinsrd xmm1, xmm1, ecx, 1
	vpinsrd xmm1, xmm1, r13d, 2
	lea r13, [r15 + 40]
	vpinsrd xmm1, xmm1, esi, 3
	vpaddd xmm0, xmm1, xmm0
	vmovdqu xmmword ptr [r15 + 24], xmm0
	mov dword ptr [r15 + 104], 0
	jmp .Le44e0
.Le47b0:
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.Le47c1:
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
	.size sha256_update, . - sha256_update
.endif

// Pads the SHA-256 state and writes the 32 byte digest.
.ifndef FROM_C_sha256_final
	.section .text.sha256_final,"ax",@progbits
	.globl sha256_final
	.type sha256_final,@function
sha256_final:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r12, qword ptr [rdi]
	mov rbx, rsi
	lea rsi, [rbp - 33]
	mov edx, 1
	mov r14, rdi
	mov byte ptr [rbp - 33], -128
	call sha256_update
	mov byte ptr [rbp - 33], 0
	cmp dword ptr [r14 + 104], 56
	je .Le4827
	lea r15, [rbp - 33]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Le4810:
	mov edx, 1
	mov rdi, r14
	mov rsi, r15
	call sha256_update
	cmp dword ptr [r14 + 104], 56
	jne .Le4810
.Le4827:
	shl r12, 3
	lea rsi, [rbp - 41]
	mov edx, 8
	mov rdi, r14
	movbe qword ptr [rbp - 41], r12
	call sha256_update
	movzx eax, byte ptr [r14 + 11]
	mov byte ptr [rbx], al
	movzx eax, byte ptr [r14 + 10]
	mov byte ptr [rbx + 1], al
	movzx eax, byte ptr [r14 + 9]
	mov byte ptr [rbx + 2], al
	movzx eax, byte ptr [r14 + 8]
	mov byte ptr [rbx + 3], al
	movzx eax, byte ptr [r14 + 15]
	mov byte ptr [rbx + 4], al
	movzx eax, byte ptr [r14 + 14]
	mov byte ptr [rbx + 5], al
	movzx eax, byte ptr [r14 + 13]
	mov byte ptr [rbx + 6], al
	movzx eax, byte ptr [r14 + 12]
	mov byte ptr [rbx + 7], al
	movzx eax, byte ptr [r14 + 19]
	mov byte ptr [rbx + 8], al
	movzx eax, byte ptr [r14 + 18]
	mov byte ptr [rbx + 9], al
	movzx eax, byte ptr [r14 + 17]
	mov byte ptr [rbx + 10], al
	movzx eax, byte ptr [r14 + 16]
	mov byte ptr [rbx + 11], al
	movzx eax, byte ptr [r14 + 23]
	mov byte ptr [rbx + 12], al
	movzx eax, byte ptr [r14 + 22]
	mov byte ptr [rbx + 13], al
	movzx eax, byte ptr [r14 + 21]
	mov byte ptr [rbx + 14], al
	movzx eax, byte ptr [r14 + 20]
	mov byte ptr [rbx + 15], al
	movzx eax, byte ptr [r14 + 27]
	mov byte ptr [rbx + 16], al
	movzx eax, byte ptr [r14 + 26]
	mov byte ptr [rbx + 17], al
	movzx eax, byte ptr [r14 + 25]
	mov byte ptr [rbx + 18], al
	movzx eax, byte ptr [r14 + 24]
	mov byte ptr [rbx + 19], al
	movzx eax, byte ptr [r14 + 31]
	mov byte ptr [rbx + 20], al
	movzx eax, byte ptr [r14 + 30]
	mov byte ptr [rbx + 21], al
	movzx eax, byte ptr [r14 + 29]
	mov byte ptr [rbx + 22], al
	movzx eax, byte ptr [r14 + 28]
	mov byte ptr [rbx + 23], al
	movzx eax, byte ptr [r14 + 35]
	mov byte ptr [rbx + 24], al
	movzx eax, byte ptr [r14 + 34]
	mov byte ptr [rbx + 25], al
	movzx eax, byte ptr [r14 + 33]
	mov byte ptr [rbx + 26], al
	movzx eax, byte ptr [r14 + 32]
	mov byte ptr [rbx + 27], al
	movzx eax, byte ptr [r14 + 39]
	mov byte ptr [rbx + 28], al
	movzx eax, byte ptr [r14 + 38]
	mov byte ptr [rbx + 29], al
	movzx eax, byte ptr [r14 + 37]
	mov byte ptr [rbx + 30], al
	movzx eax, byte ptr [r14 + 36]
	mov byte ptr [rbx + 31], al
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size sha256_final, . - sha256_final
.endif

// Multiplies two 16 limb field numbers modulo 2^255-19.
.ifndef FROM_C_ed25519_field_multiply
	.section .text.ed25519_field_multiply,"ax",@progbits
	.globl ed25519_field_multiply
	.type ed25519_field_multiply,@function
ed25519_field_multiply:
	sub rsp, 120
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
	vmovups ymmword ptr [rsp + 88], ymm0
	vmovups ymmword ptr [rsp + 64], ymm0
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	vmovups ymmword ptr [rsp - 32], ymm0
	vmovups ymmword ptr [rsp - 64], ymm0
	vmovups ymmword ptr [rsp - 96], ymm0
	vmovups ymmword ptr [rsp - 128], ymm0
	vmovdqu ymm0, ymmword ptr [rdx]
	vmovdqu ymm1, ymmword ptr [rdx + 32]
	vmovdqu ymm2, ymmword ptr [rdx + 64]
	vmovdqu ymm3, ymmword ptr [rdx + 96]
	vpsrlq ymm4, ymm0, 32
	vpsrlq ymm5, ymm1, 32
	vpsrlq ymm6, ymm2, 32
	vpsrlq ymm7, ymm3, 32
.Leb090:
	vpbroadcastq ymm8, qword ptr [rsi + 8*rax]
	vpsrlq ymm10, ymm8, 32
	vpmuludq ymm9, ymm8, ymm4
	vpmuludq ymm12, ymm8, ymm2
	vpmuludq ymm11, ymm10, ymm0
	vpaddq ymm9, ymm11, ymm9
	vpmuludq ymm11, ymm8, ymm0
	vpsllq ymm9, ymm9, 32
	vpaddq ymm9, ymm11, ymm9
	vpaddq ymm9, ymm9, ymmword ptr [rsp + 8*rax - 128]
	vpmuludq ymm11, ymm10, ymm1
	vmovdqu ymmword ptr [rsp + 8*rax - 128], ymm9
	vpmuludq ymm9, ymm8, ymm5
	vpaddq ymm9, ymm11, ymm9
	vpmuludq ymm11, ymm8, ymm1
	vpsllq ymm9, ymm9, 32
	vpaddq ymm9, ymm11, ymm9
	vpaddq ymm9, ymm9, ymmword ptr [rsp + 8*rax - 96]
	vpmuludq ymm11, ymm10, ymm2
	vpmuludq ymm10, ymm10, ymm3
	vmovdqu ymmword ptr [rsp + 8*rax - 96], ymm9
	vpmuludq ymm9, ymm8, ymm6
	vpaddq ymm9, ymm11, ymm9
	vpsllq ymm9, ymm9, 32
	vpaddq ymm9, ymm12, ymm9
	vpaddq ymm9, ymm9, ymmword ptr [rsp + 8*rax - 64]
	vmovdqu ymmword ptr [rsp + 8*rax - 64], ymm9
	vpmuludq ymm9, ymm8, ymm7
	vpmuludq ymm8, ymm8, ymm3
	vpaddq ymm9, ymm10, ymm9
	vpsllq ymm9, ymm9, 32
	vpaddq ymm8, ymm8, ymm9
	vpaddq ymm8, ymm8, ymmword ptr [rsp + 8*rax - 32]
	vmovdqu ymmword ptr [rsp + 8*rax - 32], ymm8
	inc rax
	cmp rax, 16
	jne .Leb090
	vpbroadcastq ymm0, qword ptr [rip + integrity_long_aee940]
	vmovdqu ymm1, ymmword ptr [rsp]
	vmovdqu ymm2, ymmword ptr [rsp + 32]
	vmovdqu ymm3, ymmword ptr [rsp + 64]
	vpmuludq ymm4, ymm1, ymm0
	vpsrlq ymm1, ymm1, 32
	vpmuludq ymm1, ymm1, ymm0
	vpsllq ymm1, ymm1, 32
	vpaddq ymm1, ymm4, ymm1
	vpaddq ymm1, ymm1, ymmword ptr [rsp - 128]
	vmovdqu ymmword ptr [rsp - 128], ymm1
	vpmuludq ymm1, ymm2, ymm0
	vpsrlq ymm2, ymm2, 32
	vpmuludq ymm2, ymm2, ymm0
	vpsllq ymm2, ymm2, 32
	vpaddq ymm1, ymm1, ymm2
	vpaddq ymm1, ymm1, ymmword ptr [rsp - 96]
	vpsrlq ymm2, ymm3, 32
	vpmuludq ymm2, ymm2, ymm0
	vpsllq ymm2, ymm2, 32
	vmovdqu ymmword ptr [rsp - 96], ymm1
	vpmuludq ymm1, ymm3, ymm0
	vpaddq ymm1, ymm1, ymm2
	vpaddq ymm1, ymm1, ymmword ptr [rsp - 64]
	vmovdqu ymmword ptr [rsp - 64], ymm1
	vmovdqa xmm1, xmmword ptr [rsp + 96]
	vpmuludq xmm2, xmm1, xmm0
	vpsrlq xmm1, xmm1, 32
	vpmuludq xmm0, xmm1, xmm0
	vpsllq xmm0, xmm0, 32
	vpaddq xmm0, xmm2, xmm0
	vpaddq xmm0, xmm0, xmmword ptr [rsp - 32]
	vmovdqa xmmword ptr [rsp - 32], xmm0
	imul rax, qword ptr [rsp + 112], 38
	add qword ptr [rsp - 16], rax
	mov eax, 1
	vmovups ymm0, ymmword ptr [rsp - 128]
	vmovups ymmword ptr [rdi], ymm0
	vmovups ymm0, ymmword ptr [rsp - 96]
	mov rcx, qword ptr [rdi]
	vmovups ymmword ptr [rdi + 32], ymm0
	vmovups ymm0, ymmword ptr [rsp - 64]
	vmovups ymmword ptr [rdi + 64], ymm0
	vmovups xmm0, xmmword ptr [rsp - 32]
	vmovups xmmword ptr [rdi + 96], xmm0
	vmovups xmm0, xmmword ptr [rsp - 16]
	vmovups xmmword ptr [rdi + 112], xmm0
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Leb240:
	mov rsi, qword ptr [rdi + 8*rax]
	lea rdx, [rcx + 65536]
	movzx ecx, cx
	sar rdx, 16
	lea rdx, [rdx + rsi - 1]
	mov qword ptr [rdi + 8*rax], rdx
	mov qword ptr [rdi + 8*rax - 8], rcx
	inc rax
	mov rcx, rdx
	cmp rax, 16
	jne .Leb240
	mov rcx, qword ptr [rdi + 120]
	lea rdx, [rcx + 65536]
	movzx ecx, cx
	sar rdx, 16
	lea rax, [rdx - 1]
	lea rsi, [rax + 8*rax]
	add rax, qword ptr [rdi]
	lea rdx, [rdx + 4*rsi - 1]
	add rax, rdx
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 120], rcx
	mov ecx, 1
	nop dword ptr [rax]
.Leb2a0:
	mov rsi, qword ptr [rdi + 8*rcx]
	lea rdx, [rax + 65536]
	movzx eax, ax
	sar rdx, 16
	lea rdx, [rdx + rsi - 1]
	mov qword ptr [rdi + 8*rcx], rdx
	mov qword ptr [rdi + 8*rcx - 8], rax
	inc rcx
	mov rax, rdx
	cmp rcx, 16
	jne .Leb2a0
	mov rax, qword ptr [rdi + 120]
	lea rcx, [rax + 65536]
	movzx eax, ax
	sar rcx, 16
	lea rdx, [rcx - 1]
	lea rsi, [rdx + 8*rdx]
	add rdx, qword ptr [rdi]
	lea rcx, [rcx + 4*rsi - 1]
	add rdx, rcx
	mov qword ptr [rdi], rdx
	mov qword ptr [rdi + 120], rax
	add rsp, 120
	vzeroupper
	ret
	.size ed25519_field_multiply, . - ed25519_field_multiply
.endif

// Reduces a field number fully and writes it as 32 bytes.
.ifndef FROM_C_ed25519_field_pack
	.section .text.ed25519_field_pack,"ax",@progbits
	.globl ed25519_field_pack
	.type ed25519_field_pack,@function
ed25519_field_pack:
	push rax
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymm1, ymmword ptr [rsi + 32]
	vmovups ymm2, ymmword ptr [rsi + 64]
	vmovups ymm3, ymmword ptr [rsi + 96]
	mov eax, 1
	vmovups ymmword ptr [rsp - 128], ymm0
	vmovups ymmword ptr [rsp - 32], ymm3
	vmovups ymmword ptr [rsp - 64], ymm2
	vmovups ymmword ptr [rsp - 96], ymm1
	mov rcx, qword ptr [rsp - 128]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Leb340:
	mov rsi, qword ptr [rsp + 8*rax - 128]
	lea rdx, [rcx + 65536]
	movzx ecx, cx
	sar rdx, 16
	lea rdx, [rdx + rsi - 1]
	mov qword ptr [rsp + 8*rax - 128], rdx
	mov qword ptr [rsp + 8*rax - 136], rcx
	inc rax
	mov rcx, rdx
	cmp rax, 16
	jne .Leb340
	mov rcx, qword ptr [rsp - 8]
	lea rdx, [rcx + 65536]
	movzx ecx, cx
	sar rdx, 16
	lea rax, [rdx - 1]
	lea rsi, [rax + 8*rax]
	add rax, qword ptr [rsp - 128]
	lea rdx, [rdx + 4*rsi - 1]
	add rax, rdx
	mov qword ptr [rsp - 128], rax
	mov qword ptr [rsp - 8], rcx
	mov ecx, 1
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Leb3b0:
	mov rsi, qword ptr [rsp + 8*rcx - 128]
	lea rdx, [rax + 65536]
	movzx eax, ax
	sar rdx, 16
	lea rdx, [rdx + rsi - 1]
	mov qword ptr [rsp + 8*rcx - 128], rdx
	mov qword ptr [rsp + 8*rcx - 136], rax
	inc rcx
	mov rax, rdx
	cmp rcx, 16
	jne .Leb3b0
	mov rcx, qword ptr [rsp - 8]
	lea rdx, [rcx + 65536]
	movzx ecx, cx
	sar rdx, 16
	lea rax, [rdx - 1]
	lea rsi, [rax + 8*rax]
	add rax, qword ptr [rsp - 128]
	lea rdx, [rdx + 4*rsi - 1]
	add rax, rdx
	mov qword ptr [rsp - 128], rax
	mov qword ptr [rsp - 8], rcx
	mov ecx, 1
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Leb420:
	mov rsi, qword ptr [rsp + 8*rcx - 128]
	lea rdx, [rax + 65536]
	movzx eax, ax
	sar rdx, 16
	lea rdx, [rdx + rsi - 1]
	mov qword ptr [rsp + 8*rcx - 128], rdx
	mov qword ptr [rsp + 8*rcx - 136], rax
	inc rcx
	mov rax, rdx
	cmp rcx, 16
	jne .Leb420
	mov rax, qword ptr [rsp - 8]
	lea rcx, [rax + 65536]
	movzx eax, ax
	sar rcx, 16
	lea r10, [rcx - 1]
	lea rdx, [r10 + 8*r10]
	add r10, qword ptr [rsp - 128]
	lea r11, [rcx + 4*rdx - 1]
	lea rcx, [r10 + r11]
	lea r11, [r10 + r11 - 65517]
	mov qword ptr [rsp - 128], rcx
	mov qword ptr [rsp - 8], rax
	vmovq xmm1, r11
	shl r11, 47
	mov r10, qword ptr [rsp - 120]
	sar r11, 63
	mov r9, qword ptr [rsp - 48]
	mov r8, qword ptr [rsp - 40]
	mov rsi, qword ptr [rsp - 32]
	mov rdx, qword ptr [rsp - 24]
	mov rcx, qword ptr [rsp - 16]
	lea r10, [r10 + r11 - 65535]
	mov r11, qword ptr [rsp - 112]
	vmovq xmm2, r10
	shl r10, 47
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 104]
	vpunpcklqdq xmm1, xmm1, xmm2
	vmovq xmm3, r10
	shl r10, 47
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 96]
	vmovq xmm4, r10
	shl r10, 47
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 88]
	vpunpcklqdq xmm2, xmm3, xmm4
	vmovq xmm6, r10
	shl r10, 47
	vinserti128 ymm1, ymm1, xmm2, 1
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 80]
	vmovq xmm7, r10
	shl r10, 47
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 72]
	vpunpcklqdq xmm6, xmm6, xmm7
	vmovq xmm8, r10
	shl r10, 47
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 64]
	vmovq xmm9, r10
	shl r10, 47
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 56]
	vpunpcklqdq xmm7, xmm8, xmm9
	vmovq xmm0, r10
	shl r10, 47
	vinserti128 ymm6, ymm6, xmm7, 1
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	vmovq xmm10, r10
	shl r10, 47
	sar r10, 63
	lea r9, [r9 + r10 - 65535]
	vmovq xmm11, r9
	shl r9, 47
	vpunpcklqdq xmm0, xmm0, xmm10
	sar r9, 63
	lea r8, [r8 + r9 - 65535]
	vmovq xmm12, r8
	shl r8, 47
	sar r8, 63
	lea rsi, [rsi + r8 - 65535]
	vmovq xmm5, rsi
	shl rsi, 47
	vpunpcklqdq xmm10, xmm11, xmm12
	sar rsi, 63
	vinserti128 ymm10, ymm0, xmm10, 1
	vpxor xmm0, xmm0, xmm0
	lea rdx, [rdx + rsi - 65535]
	mov esi, 0
	vpblendw ymm1, ymm1, ymm0, 238
	vpblendw ymm6, ymm6, ymm0, 238
	vmovq xmm14, rdx
	shl rdx, 47
	vpblendw ymm10, ymm10, ymm0, 238
	sar rdx, 63
	lea rcx, [rcx + rdx - 65535]
	movzx edx, cx
	shl rcx, 47
	vpunpcklqdq xmm14, xmm5, xmm14
	sar rcx, 63
	vmovd xmm15, edx
	lea rcx, [rax + rcx - 32767]
	xor eax, eax
	bt ecx, 16
	vmovq xmm5, rcx
	mov rcx, -65517
	adc esi, -1
	movsxd rsi, esi
	vmovq xmm13, rsi
	vpunpcklqdq xmm15, xmm15, xmm5
	vpxor xmm5, xmm5, xmm5
	vpblendw xmm14, xmm14, xmm5, 238
	vinserti128 ymm14, ymm14, xmm15, 1
	vpbroadcastq ymm13, xmm13
	vpandn ymm2, ymm13, ymmword ptr [rsp - 128]
	vpandn ymm3, ymm13, ymmword ptr [rsp - 96]
	vpand ymm1, ymm13, ymm1
	vpor ymm1, ymm1, ymm2
	vpand ymm2, ymm13, ymm6
	vpor ymm2, ymm2, ymm3
	vmovdqu ymmword ptr [rsp - 128], ymm1
	vpand ymm3, ymm10, ymm13
	vmovdqu ymmword ptr [rsp - 96], ymm2
	vpandn ymm4, ymm13, ymmword ptr [rsp - 64]
	vpandn ymm6, ymm13, ymmword ptr [rsp - 32]
	vpor ymm3, ymm3, ymm4
	vpand ymm4, ymm14, ymm13
	vpor ymm4, ymm4, ymm6
	vmovdqu ymmword ptr [rsp - 64], ymm3
	vmovdqu ymmword ptr [rsp - 32], ymm4
	add rcx, qword ptr [rsp - 128]
	mov rsi, qword ptr [rsp - 120]
	mov r8, qword ptr [rsp - 112]
	mov r9, qword ptr [rsp - 104]
	mov r10, qword ptr [rsp - 96]
	mov rdx, qword ptr [rsp - 8]
	mov r11, rcx
	shl r11, 47
	sar r11, 63
	lea rsi, [rsi + r11 - 65535]
	mov r11, rsi
	shl r11, 47
	sar r11, 63
	lea r8, [r8 + r11 - 65535]
	mov r11, r8
	shl r11, 47
	sar r11, 63
	lea r9, [r9 + r11 - 65535]
	mov r11, r9
	shl r11, 47
	sar r11, 63
	lea r11, [r10 + r11 - 65535]
	mov r10, qword ptr [rsp - 88]
	vmovq xmm6, r11
	shl r11, 47
	sar r11, 63
	lea r10, [r10 + r11 - 65535]
	mov r11, qword ptr [rsp - 80]
	vmovq xmm7, r10
	shl r10, 47
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 72]
	vpunpcklqdq xmm6, xmm6, xmm7
	vmovq xmm8, r10
	shl r10, 47
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 64]
	vmovq xmm9, r10
	shl r10, 47
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 56]
	vpunpcklqdq xmm7, xmm8, xmm9
	vmovq xmm10, r10
	shl r10, 47
	vinserti128 ymm6, ymm6, xmm7, 1
	sar r10, 63
	vpblendw ymm6, ymm6, ymm0, 238
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 48]
	vmovq xmm11, r10
	shl r10, 47
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 40]
	vpunpcklqdq xmm10, xmm10, xmm11
	vmovq xmm11, rsi
	vmovq xmm12, r10
	shl r10, 47
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 32]
	vmovq xmm13, r10
	shl r10, 47
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 24]
	vpunpcklqdq xmm12, xmm12, xmm13
	vmovq xmm13, rcx
	vmovq xmm14, r10
	shl r10, 47
	vinserti128 ymm10, ymm10, xmm12, 1
	sar r10, 63
	vpblendw ymm9, ymm10, ymm0, 238
	vpunpcklqdq xmm10, xmm13, xmm11
	lea r10, [r11 + r10 - 65535]
	mov r11, qword ptr [rsp - 16]
	vmovq xmm15, r10
	shl r10, 47
	sar r10, 63
	lea r10, [r11 + r10 - 65535]
	vpunpcklqdq xmm14, xmm14, xmm15
	mov r11, r10
	movzx r10d, r10w
	vpblendw xmm5, xmm14, xmm5, 238
	shl r11, 47
	vmovd xmm15, r10d
	sar r11, 63
	lea rdx, [rdx + r11 - 32767]
	vmovq xmm14, rdx
	bt edx, 16
	adc eax, -1
	cdqe
	vpunpcklqdq xmm14, xmm15, xmm14
	vmovq xmm15, r8
	vmovq xmm12, rax
	vinserti128 ymm5, ymm5, xmm14, 1
	vmovq xmm14, r9
	vpbroadcastq ymm8, xmm12
	vpunpcklqdq xmm7, xmm15, xmm14
	vinserti128 ymm7, ymm10, xmm7, 1
	vpandn ymm1, ymm8, ymm1
	vpandn ymm2, ymm8, ymm2
	vpand ymm6, ymm8, ymm6
	vpor ymm2, ymm6, ymm2
	vpblendw ymm7, ymm7, ymm0, 238
	vpand ymm7, ymm8, ymm7
	vpor ymm1, ymm7, ymm1
	vmovdqu ymmword ptr [rsp - 128], ymm1
	vmovdqu ymmword ptr [rsp - 96], ymm2
	vpandn ymm1, ymm8, ymm3
	vpand ymm2, ymm9, ymm8
	vpand ymm3, ymm8, ymm5
	vpor ymm1, ymm2, ymm1
	vpandn ymm2, ymm8, ymm4
	vpor ymm2, ymm3, ymm2
	vmovdqu ymmword ptr [rsp - 64], ymm1
	vmovdqu ymmword ptr [rsp - 32], ymm2
	vpblendw ymm1, ymm0, ymmword ptr [rsp - 32], 17
	vpblendw ymm2, ymm0, ymmword ptr [rsp - 64], 17
	vpblendw ymm3, ymm0, ymmword ptr [rsp - 96], 17
	vpblendw ymm0, ymm0, ymmword ptr [rsp - 128], 17
	vpackusdw ymm1, ymm2, ymm1
	vpackusdw ymm0, ymm0, ymm3
	vpermq ymm1, ymm1, 216
	vpermq ymm0, ymm0, 216
	vpackusdw ymm0, ymm0, ymm1
	vpermq ymm0, ymm0, 216
	vmovdqu ymmword ptr [rdi], ymm0
	pop rax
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
	.size ed25519_field_pack, . - ed25519_field_pack
.endif

// Processes 128 byte blocks into a SHA-512 state.
.ifndef FROM_C_sha512_transform
	.section .text.sha512_transform,"ax",@progbits
	.globl sha512_transform
	.type sha512_transform,@function
sha512_transform:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov r8, rdx
	xor eax, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Leb9b0:
	mov rcx, qword ptr [rdi + 8*rax]
	movbe qword ptr [rsp + 8*rax - 16], rcx
	movbe qword ptr [rsp + 8*rax - 80], rcx
	inc rax
	cmp rax, 8
	jne .Leb9b0
	cmp r8, 127
	jbe .Lebc40
	mov qword ptr [rsp + 48], rdi
	mov rax, qword ptr [rsp - 80]
	mov rdi, qword ptr [rsp - 64]
	mov rcx, qword ptr [rsp - 56]
	mov r12, qword ptr [rsp - 16]
	mov r15, qword ptr [rsp - 8]
	mov rdx, qword ptr [rsp]
	mov r9, qword ptr [rsp + 8]
	mov r14, qword ptr [rsp + 16]
	mov r11, qword ptr [rsp + 24]
	mov rbp, qword ptr [rsp + 32]
	mov r13, qword ptr [rsp + 40]
	mov rbx, qword ptr [rsp - 72]
	mov r10, qword ptr [rsp - 32]
	mov qword ptr [rsp - 96], rax
	mov qword ptr [rsp - 88], rdi
	mov qword ptr [rsp - 120], rcx
	mov rdi, qword ptr [rsp - 48]
	mov rcx, qword ptr [rsp - 40]
	mov rax, qword ptr [rsp - 24]
	mov qword ptr [rsp - 112], rdi
	mov qword ptr [rsp - 104], rcx
	jmp .Lebada
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Leba50:
	mov rdi, qword ptr [rsp - 96]
	mov rdx, qword ptr [rsp - 88]
	mov r9, qword ptr [rsp + 80]
	mov r15, qword ptr [rsp - 112]
	mov r11, qword ptr [rsp - 104]
	add rdi, r12
	mov r12, qword ptr [rsp - 120]
	add rdx, r10
	mov r10, qword ptr [rsp + 56]
	add r9, r8
	mov r8, qword ptr [rsp + 88]
	add r15, r14
	add r11, rcx
	mov qword ptr [rsp - 112], r15
	mov r14, r15
	mov qword ptr [rsp - 104], r11
	mov qword ptr [rsp - 88], rdx
	mov qword ptr [rsp - 96], rdi
	add r12, rax
	mov rax, qword ptr [rsp + 64]
	add r10, rbx
	mov rbx, r9
	add r8, -128
	mov rbp, r10
	mov qword ptr [rsp - 120], r12
	mov r9, r12
	mov r15, rbx
	mov r12, rdi
	add rax, rsi
	mov rsi, qword ptr [rsp + 72]
	mov r13, rax
	sub rsi, -128
	cmp r8, 127
	jbe .Lebc51
.Lebada:
	mov qword ptr [rsp + 64], rax
	xor eax, eax
	mov qword ptr [rsp + 56], r10
	mov qword ptr [rsp + 80], rbx
	mov qword ptr [rsp + 88], r8
.Lebaf0:
	mov rcx, qword ptr [rsi + 8*rax]
	movbe qword ptr [rsp + 8*rax + 96], rcx
	inc rax
	cmp rax, 16
	jne .Lebaf0
	xor edi, edi
	mov qword ptr [rsp + 72], rsi
	jmp .Lebb65
	nop dword ptr [rax]
.Lebb10:
	rorx r11, r8, 28
	rorx r14, r8, 34
	rorx r15, r8, 39
	mov r12, rax
	inc rdi
	mov r13, rsi
	mov rbp, rbx
	xor r14, r11
	and r12, r10
	mov r11, rcx
	xor r15, r14
	mov r14, rax
	xor r14, r10
	and r14, r8
	xor r12, r14
	mov r14, r9
	mov r9, rax
	add r12, r15
	add r14, rdx
	mov r15, r8
	add r12, rdx
	mov rdx, r10
	cmp rdi, 80
	je .Leba50
.Lebb65:
	mov rax, rdx
	mov rbx, r11
	rorx rdx, r14, 14
	rorx r11, r14, 18
	mov rcx, r14
	rorx r14, r14, 41
	mov r10, r15
	lea r15, [rip + integrity_data_347fa70]
	mov r8, r12
	mov rsi, rbp
	xor r11, rdx
	andn rdx, rcx, rbp
	xor r14, r11
	mov r11, rbx
	and r11, rcx
	add r11, r13
	add rdx, r11
	mov r11d, edi
	and r11d, 15
	add rdx, r14
	add rdx, qword ptr [r15 + 8*rdi]
	mov r14d, r11d
	add rdx, qword ptr [rsp + 8*r14 + 96]
	cmp r11, 15
	jne .Lebb10
	mov r11d, 14
	nop dword ptr [rax]
.Lebbd0:
	lea r15d, [r11 - 13]
	lea r14d, [r11 - 5]
	and r15d, 15
	and r14d, 15
	mov r15, qword ptr [rsp + 8*r15 + 96]
	rorx r12, r15, 1
	rorx r13, r15, 8
	shr r15, 7
	xor r13, r12
	mov r12d, r11d
	and r12d, 15
	xor r15, r13
	mov r12, qword ptr [rsp + 8*r12 + 96]
	rorx r13, r12, 19
	rorx rbp, r12, 61
	shr r12, 6
	xor rbp, r13
	xor r12, rbp
	mov rbp, qword ptr [rsp + 8*r11 - 16]
	add rbp, qword ptr [rsp + 8*r14 + 96]
	add rbp, r12
	add rbp, r15
	mov qword ptr [rsp + 8*r11 - 16], rbp
	inc r11
	cmp r11, 30
	jne .Lebbd0
	jmp .Lebb10
.Lebc40:
	mov rdx, qword ptr [rsp - 80]
	mov rbx, qword ptr [rsp - 72]
	mov rcx, qword ptr [rsp - 64]
	jmp .Lebcbe
.Lebc51:
	mov rdx, qword ptr [rsp - 96]
	mov rcx, qword ptr [rsp - 88]
	mov r9, qword ptr [rsp - 120]
	mov rdi, qword ptr [rsp - 112]
	mov rsi, qword ptr [rsp - 104]
	mov qword ptr [rsp - 16], rdx
	mov qword ptr [rsp - 8], rbx
	mov qword ptr [rsp], rcx
	mov qword ptr [rsp + 8], r9
	mov qword ptr [rsp + 16], rdi
	mov qword ptr [rsp - 80], rdx
	mov qword ptr [rsp - 72], rbx
	mov qword ptr [rsp - 64], rcx
	mov qword ptr [rsp - 56], r9
	mov qword ptr [rsp - 48], rdi
	mov rdi, qword ptr [rsp + 48]
	mov qword ptr [rsp + 24], rsi
	mov qword ptr [rsp + 32], r10
	mov qword ptr [rsp - 40], rsi
	mov qword ptr [rsp - 32], r10
	mov qword ptr [rsp + 40], rax
	mov qword ptr [rsp - 24], rax
.Lebcbe:
	mov rax, rdx
	movbe dword ptr [rdi + 4], edx
	shr rax, 32
	mov byte ptr [rdi + 3], al
	mov rax, rdx
	shr rax, 40
	mov byte ptr [rdi + 2], al
	mov rax, rdx
	shr rdx, 56
	shr rax, 48
	mov byte ptr [rdi + 1], al
	mov eax, ebx
	mov byte ptr [rdi], dl
	mov byte ptr [rdi + 15], bl
	mov byte ptr [rdi + 14], bh
	shr eax, 16
	mov byte ptr [rdi + 13], al
	mov eax, ebx
	shr eax, 24
	mov byte ptr [rdi + 12], al
	mov rax, rbx
	shr rax, 32
	mov byte ptr [rdi + 11], al
	mov rax, rbx
	shr rax, 40
	mov byte ptr [rdi + 10], al
	mov rax, rbx
	shr rbx, 56
	shr rax, 48
	mov byte ptr [rdi + 9], al
	mov eax, ecx
	mov byte ptr [rdi + 8], bl
	mov byte ptr [rdi + 23], cl
	mov byte ptr [rdi + 22], ch
	shr eax, 16
	mov byte ptr [rdi + 21], al
	mov eax, ecx
	shr eax, 24
	mov byte ptr [rdi + 20], al
	mov rax, rcx
	shr rax, 32
	mov byte ptr [rdi + 19], al
	mov rax, rcx
	shr rax, 40
	mov byte ptr [rdi + 18], al
	mov rax, rcx
	shr rcx, 56
	shr rax, 48
	mov byte ptr [rdi + 17], al
	mov byte ptr [rdi + 16], cl
	mov rax, qword ptr [rsp - 56]
	movbe qword ptr [rdi + 24], rax
	mov rax, qword ptr [rsp - 48]
	movbe qword ptr [rdi + 32], rax
	mov rax, qword ptr [rsp - 40]
	movbe qword ptr [rdi + 40], rax
	mov rax, qword ptr [rsp - 32]
	movbe qword ptr [rdi + 48], rax
	mov rax, qword ptr [rsp - 24]
	movbe qword ptr [rdi + 56], rax
	mov eax, r8d
	add rsp, 232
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
	.size sha512_transform, . - sha512_transform
.endif

// Computes the SHA-512 of a buffer.
.ifndef FROM_C_sha512_hash
	.section .text.sha512_hash,"ax",@progbits
	.globl sha512_hash
	.type sha512_hash,@function
sha512_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 320
	vmovups ymm0, ymmword ptr [rip + integrity_block_347fcf0]
	vmovups ymm1, ymmword ptr [rip + integrity_block_347fd10]
	mov rbx, rdi
	lea rdi, [rbp - 96]
	mov r14, rdx
	mov r15, rsi
	vmovups ymmword ptr [rbp - 96], ymm0
	vmovups ymmword ptr [rbp - 64], ymm1
	vzeroupper
	call sha512_transform
	mov r12, r14
	vxorps xmm0, xmm0, xmm0
	and r12, 127
	vmovups ymmword ptr [rbp - 352], ymm0
	vmovups ymmword ptr [rbp - 320], ymm0
	vmovups ymmword ptr [rbp - 288], ymm0
	vmovups ymmword ptr [rbp - 256], ymm0
	vmovups ymmword ptr [rbp - 224], ymm0
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovups ymmword ptr [rbp - 160], ymm0
	vmovups ymmword ptr [rbp - 128], ymm0
	je .Lebe57
	add r15, r14
	lea rdi, [rbp - 352]
	mov rdx, r12
	sub r15, r12
	mov rsi, r15
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
.Lebe57:
	xor eax, eax
	cmp r12, 112
	mov rcx, r14
	mov byte ptr [rbp + r12 - 352], -128
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 352]
	setae al
	shr rcx, 61
	shl eax, 7
	mov byte ptr [rbp + rax - 233], cl
	lea ecx, [8*r14]
	lea rdx, [rax + 128]
	mov byte ptr [rbp + rax - 225], cl
	mov ecx, r14d
	shr ecx, 5
	mov byte ptr [rbp + rax - 226], cl
	mov ecx, r14d
	shr ecx, 13
	mov byte ptr [rbp + rax - 227], cl
	mov ecx, r14d
	shr ecx, 21
	mov byte ptr [rbp + rax - 228], cl
	mov rcx, r14
	shr rcx, 29
	mov byte ptr [rbp + rax - 229], cl
	mov rcx, r14
	shr rcx, 37
	mov byte ptr [rbp + rax - 230], cl
	mov rcx, r14
	shr r14, 53
	shr rcx, 45
	mov byte ptr [rbp + rax - 231], cl
	mov byte ptr [rbp + rax - 232], r14b
	vzeroupper
	call sha512_transform
	vmovups ymm0, ymmword ptr [rbp - 96]
	vmovups ymm1, ymmword ptr [rbp - 64]
	xor eax, eax
	vmovups ymmword ptr [rbx], ymm0
	vmovups ymmword ptr [rbx + 32], ymm1
	add rsp, 320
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
	int3
	int3
	int3
	int3
	int3
	.size sha512_hash, . - sha512_hash
.endif

// Inverts the Z coordinate and encodes a curve point in 32 bytes.
.ifndef FROM_C_ed25519_pack_point
	.section .text.ed25519_pack_point,"ax",@progbits
	.globl ed25519_pack_point
	.type ed25519_pack_point,@function
ed25519_pack_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 424
	vmovups ymm0, ymmword ptr [rsi + 256]
	vmovups ymm1, ymmword ptr [rsi + 288]
	vmovups ymm2, ymmword ptr [rsi + 320]
	vmovups ymm3, ymmword ptr [rsi + 352]
	mov r14, rsi
	mov rbx, rdi
	lea r15, [rsi + 256]
	mov r13d, 253
	lea r12, [rbp - 208]
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 176], ymm1
	vmovups ymmword ptr [rbp - 144], ymm2
	vmovups ymmword ptr [rbp - 112], ymm3
	jmp .Lebfa6
	nop dword ptr [rax]
.Lebfa0:
	add r13d, -1
	jae .Lebfd3
.Lebfa6:
	mov rdi, r12
	mov rsi, r12
	mov rdx, r12
	vzeroupper
	call ed25519_field_multiply
	cmp r13d, 2
	je .Lebfa0
	cmp r13d, 4
	je .Lebfa0
	mov rdi, r12
	mov rsi, r12
	mov rdx, r15
	call ed25519_field_multiply
	jmp .Lebfa0
.Lebfd3:
	lea r15, [rbp - 464]
	lea r12, [rbp - 208]
	mov rsi, r14
	mov rdi, r15
	mov rdx, r12
	call ed25519_field_multiply
	sub r14, -128
	lea r13, [rbp - 336]
	mov rdx, r12
	mov rdi, r13
	mov rsi, r14
	call ed25519_field_multiply
	mov rdi, rbx
	mov rsi, r13
	call ed25519_field_pack
	lea rdi, [rbp - 80]
	mov rsi, r15
	call ed25519_field_pack
	movzx eax, byte ptr [rbp - 80]
	shl al, 7
	xor byte ptr [rbx + 31], al
	add rsp, 424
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
	.size ed25519_pack_point, . - ed25519_pack_point
.endif

// Reduces a long number modulo the curve order into 32 bytes.
.ifndef FROM_C_ed25519_reduce_scalar
	.section .text.ed25519_reduce_scalar,"ax",@progbits
	.globl ed25519_reduce_scalar
	.type ed25519_reduce_scalar,@function
ed25519_reduce_scalar:
	push rbx
	lea rcx, [rsi + 248]
	mov r8d, 63
	mov edx, 51
	lea rax, [rip + integrity_data_347fe30]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lec060:
	xor r9d, r9d
	xor r10d, r10d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lec070:
	mov r11, qword ptr [rsi + 8*r8]
	imul r11, qword ptr [r9 + rax]
	shl r11, 4
	sub r10, r11
	mov r11, qword ptr [rcx + r9]
	lea rbx, [r10 + r11]
	lea r11, [r10 + r11 + 128]
	mov r10, r11
	and r11, -256
	sub rbx, r11
	sar r10, 8
	mov qword ptr [rcx + r9], rbx
	add r9, 8
	cmp r9, 160
	jne .Lec070
	add qword ptr [rsi + 8*rdx], r10
	mov qword ptr [rsi + 8*r8], 0
	dec rdx
	add rcx, -8
	cmp r8, 32
	lea r8, [r8 - 1]
	ja .Lec060
	xor edx, edx
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lec0e0:
	mov r8, qword ptr [rsi + 248]
	sar r8, 4
	imul r8, qword ptr [rcx + rax]
	sub rdx, r8
	add rdx, qword ptr [rsi + rcx]
	movzx r8d, dl
	sar rdx, 8
	mov qword ptr [rsi + rcx], r8
	add rcx, 8
	cmp rcx, 256
	jne .Lec0e0
	vpbroadcastq ymm1, qword ptr [rip + integrity_long_aee578]
	vmovdqa ymm3, ymmword ptr [rip + integrity_block_aed160]
	vmovq xmm0, rdx
	lea rcx, [rdi + 32]
	lea rax, [rsi + 264]
	cmp rsi, rcx
	setae cl
	cmp rdi, rax
	vpbroadcastq ymm0, xmm0
	setae al
	or al, cl
	vpmuludq ymm2, ymm0, ymm1
	vpsrlq ymm1, ymm0, 32
	vpmuludq ymm4, ymm1, ymm3
	vpmuludq ymm3, ymm0, ymm3
	vpaddq ymm4, ymm2, ymm4
	vpsllq ymm4, ymm4, 32
	vpaddq ymm3, ymm3, ymm4
	vmovdqa ymm4, ymmword ptr [rip + integrity_block_ae8220]
	vpaddq ymm3, ymm3, ymmword ptr [rsi]
	vpmuludq ymm5, ymm1, ymm4
	vpmuludq ymm4, ymm0, ymm4
	vpaddq ymm5, ymm2, ymm5
	vpsllq ymm5, ymm5, 32
	vpaddq ymm4, ymm4, ymm5
	vmovdqa ymm5, ymmword ptr [rip + integrity_block_aea000]
	vpaddq ymm4, ymm4, ymmword ptr [rsi + 32]
	vpmuludq ymm6, ymm1, ymm5
	vpmuludq ymm5, ymm0, ymm5
	vpaddq ymm6, ymm2, ymm6
	vpsllq ymm6, ymm6, 32
	vpaddq ymm5, ymm5, ymm6
	vmovdqa ymm6, ymmword ptr [rip + integrity_block_ae8ac0]
	vpaddq ymm5, ymm5, ymmword ptr [rsi + 64]
	vpmuludq ymm7, ymm1, ymm6
	vpmuludq ymm6, ymm0, ymm6
	vpaddq ymm2, ymm2, ymm7
	vpsllq ymm2, ymm2, 32
	vpaddq ymm2, ymm6, ymm2
	vpaddq ymm2, ymm2, ymmword ptr [rsi + 96]
	vmovdqu ymmword ptr [rsi], ymm3
	vmovdqu ymmword ptr [rsi + 32], ymm4
	vmovdqa ymm4, ymmword ptr [rip + integrity_block_ae84a0]
	vmovdqu ymmword ptr [rsi + 64], ymm5
	vpmuludq ymm3, ymm0, ymm4
	vpmuludq ymm0, ymm0, ymmword ptr [rip + integrity_block_aea500]
	vpmuludq ymm1, ymm1, ymm4
	vmovdqu ymmword ptr [rsi + 96], ymm2
	vpaddq ymm0, ymm0, ymm1
	vpsllq ymm0, ymm0, 32
	vpaddq ymm0, ymm3, ymm0
	vpaddq ymm0, ymm0, ymmword ptr [rsi + 224]
	vmovdqu ymmword ptr [rsi + 224], ymm0
	jne .Lec23e
	xor eax, eax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lec220:
	mov rcx, qword ptr [rsi + 8*rax]
	mov rdx, rcx
	sar rdx, 8
	add qword ptr [rsi + 8*rax + 8], rdx
	mov byte ptr [rdi + rax], cl
	inc rax
	cmp rax, 32
	jne .Lec220
	jmp .Lec26d
.Lec23e:
	mov rcx, qword ptr [rsi]
	xor edx, edx
	mov rax, rcx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lec250:
	sar rax, 8
	add rax, qword ptr [rsi + 8*rdx + 8]
	mov qword ptr [rsi + 8*rdx + 8], rax
	mov byte ptr [rdi + rdx], cl
	inc rdx
	mov rcx, rax
	cmp rdx, 32
	jne .Lec250
.Lec26d:
	pop rbx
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
	.size ed25519_reduce_scalar, . - ed25519_reduce_scalar
.endif

// Verifies an Ed25519 signed message with a public key and returns the message.
.ifndef FROM_C_ed25519_open_signed_message
	.section .text.ed25519_open_signed_message,"ax",@progbits
	.globl ed25519_open_signed_message
	.type ed25519_open_signed_message,@function
ed25519_open_signed_message:
	mov eax, 4294967295
	mov qword ptr [rsi], -1
	cmp rcx, 64
	jb .Lecc7c
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2376
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 1008], 1
	mov r15, rdx
	lea rdx, [rbp - 1136]
	lea r12, [rbp - 1392]
	mov r14, rdi
	mov qword ptr [rbp - 104], rsi
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 64], r8
	vmovups ymmword ptr [rbp - 936], ymm0
	vmovups ymmword ptr [rbp - 1000], ymm0
	vmovups ymmword ptr [rbp - 968], ymm0
	vmovups ymmword ptr [rbp - 912], ymm0
	mov rdi, r12
	mov rsi, rdx
	vpmovzxwq ymm0, qword ptr [r8]
	vmovdqu ymmword ptr [rbp - 1136], ymm0
	vpmovzxwq ymm0, qword ptr [r8 + 8]
	vmovdqu ymmword ptr [rbp - 1104], ymm0
	vpmovzxwq ymm0, qword ptr [r8 + 16]
	vmovdqu ymmword ptr [rbp - 1072], ymm0
	vmovq xmm0, qword ptr [r8 + 24]
	movzx eax, word ptr [r8 + 30]
	vpand xmm0, xmm0, xmmword ptr [rip + integrity_block_ab5f60]
	mov word ptr [rbp - 48], ax
	vpmovzxwq ymm0, xmm0
	vmovdqu ymmword ptr [rbp - 1040], ymm0
	vzeroupper
	call ed25519_field_multiply
	lea rbx, [rbp - 1520]
	lea rdx, [rip + integrity_data_347ff30]
	mov rsi, r12
	mov rdi, rbx
	call ed25519_field_multiply
	dec qword ptr [rbp - 1392]
	inc qword ptr [rbp - 1520]
	lea r12, [rbp - 2416]
	mov rsi, rbx
	mov rdx, rbx
	mov rdi, r12
	call ed25519_field_multiply
	lea rbx, [rbp - 2288]
	mov rsi, r12
	mov rdx, r12
	mov rdi, rbx
	call ed25519_field_multiply
	lea r13, [rbp - 2160]
	mov rsi, rbx
	mov rdx, r12
	mov rdi, r13
	call ed25519_field_multiply
	lea r12, [rbp - 2032]
	mov rsi, r13
	lea rdx, [rbp - 1392]
	mov rdi, r12
	call ed25519_field_multiply
	mov rdi, r12
	mov rsi, r12
	lea rdx, [rbp - 1520]
	call ed25519_field_multiply
	vmovups ymm0, ymmword ptr [rbp - 2032]
	vmovups ymm1, ymmword ptr [rbp - 2000]
	vmovups ymm2, ymmword ptr [rbp - 1968]
	vmovups ymm3, ymmword ptr [rbp - 1936]
	mov r13d, 251
	lea rbx, [rbp - 752]
	vmovups ymmword ptr [rbp - 656], ymm3
	vmovups ymmword ptr [rbp - 688], ymm2
	vmovups ymmword ptr [rbp - 720], ymm1
	vmovups ymmword ptr [rbp - 752], ymm0
	jmp .Lec445
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lec440:
	dec r13d
	je .Lec46c
.Lec445:
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	vzeroupper
	call ed25519_field_multiply
	cmp r13d, 2
	je .Lec440
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r12
	call ed25519_field_multiply
	jmp .Lec440
.Lec46c:
	vmovups ymm0, ymmword ptr [rbp - 752]
	vmovups ymm1, ymmword ptr [rbp - 720]
	vmovdqu ymm2, ymmword ptr [rbp - 688]
	vmovdqu ymm3, ymmword ptr [rbp - 656]
	lea r12, [rbp - 2032]
	lea rdx, [rbp - 1392]
	mov rdi, r12
	mov rsi, r12
	vmovdqu ymmword ptr [rbp - 1936], ymm3
	vmovdqu ymmword ptr [rbp - 1968], ymm2
	vmovups ymmword ptr [rbp - 2000], ymm1
	vmovups ymmword ptr [rbp - 2032], ymm0
	vzeroupper
	call ed25519_field_multiply
	lea r13, [rbp - 1520]
	mov rdi, r12
	mov rsi, r12
	mov rdx, r13
	call ed25519_field_multiply
	mov rdi, r12
	mov rsi, r12
	mov rdx, r13
	call ed25519_field_multiply
	lea rbx, [rbp - 1264]
	mov rsi, r12
	mov rdx, r13
	mov rdi, rbx
	call ed25519_field_multiply
	lea r12, [rbp - 240]
	mov rsi, rbx
	mov rdx, rbx
	mov rdi, r12
	call ed25519_field_multiply
	mov rdi, r12
	mov rsi, r12
	mov rdx, r13
	call ed25519_field_multiply
	lea rdi, [rbp - 752]
	mov rsi, r12
	call ed25519_field_pack
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 1392]
	call ed25519_field_pack
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 80]
	xor rax, qword ptr [rbp - 728]
	xor rcx, qword ptr [rbp - 736]
	mov rdx, qword ptr [rbp - 88]
	xor rdx, qword ptr [rbp - 744]
	or rcx, rax
	mov rax, qword ptr [rbp - 96]
	xor rax, qword ptr [rbp - 752]
	or rax, rdx
	or rax, rcx
	vmovq xmm0, rax
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vpsrld xmm1, xmm0, 16
	vpor xmm0, xmm0, xmm1
	vpsrlw xmm1, xmm0, 8
	vpor xmm0, xmm0, xmm1
	vpextrb eax, xmm0, 0
	dec eax
	test eax, 256
	jne .Lec5bc
	lea rdi, [rbp - 1264]
	lea rdx, [rip + integrity_data_347ffb0]
	mov rsi, rdi
	call ed25519_field_multiply
.Lec5bc:
	lea rbx, [rbp - 240]
	lea rdx, [rbp - 1264]
	mov rdi, rbx
	mov rsi, rdx
	call ed25519_field_multiply
	lea rdx, [rbp - 1520]
	mov rdi, rbx
	mov rsi, rbx
	call ed25519_field_multiply
	lea rdi, [rbp - 752]
	mov rsi, rbx
	call ed25519_field_pack
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 1392]
	call ed25519_field_pack
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 80]
	xor rax, qword ptr [rbp - 728]
	xor rcx, qword ptr [rbp - 736]
	mov rdx, qword ptr [rbp - 88]
	xor rdx, qword ptr [rbp - 744]
	or rcx, rax
	mov rax, qword ptr [rbp - 96]
	xor rax, qword ptr [rbp - 752]
	or rax, rdx
	or rax, rcx
	vmovq xmm0, rax
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vpsrld xmm1, xmm0, 16
	vpor xmm0, xmm0, xmm1
	vpsrlw xmm1, xmm0, 8
	vpor xmm0, xmm0, xmm1
	vpextrb eax, xmm0, 0
	dec eax
	test eax, 256
	je .Lecb92
	lea rdi, [rbp - 752]
	lea rsi, [rbp - 1264]
	call ed25519_field_pack
	movzx eax, byte ptr [rbp - 752]
	movzx ecx, word ptr [rbp - 48]
	and al, 1
	shr ecx, 15
	cmp al, cl
	jne .Lec6d9
	vpxor xmm0, xmm0, xmm0
	vpsubq ymm1, ymm0, ymmword ptr [rbp - 1264]
	vmovdqu ymmword ptr [rbp - 1264], ymm1
	vpsubq ymm1, ymm0, ymmword ptr [rbp - 1232]
	vmovdqu ymmword ptr [rbp - 1232], ymm1
	vpsubq ymm1, ymm0, ymmword ptr [rbp - 1200]
	vmovdqu ymmword ptr [rbp - 1200], ymm1
	vpsubq ymm0, ymm0, ymmword ptr [rbp - 1168]
	vmovdqu ymmword ptr [rbp - 1168], ymm0
.Lec6d9:
	lea rdi, [rbp - 880]
	lea rsi, [rbp - 1264]
	lea rdx, [rbp - 1136]
	vzeroupper
	call ed25519_field_multiply
	mov rax, r14
	sub rax, r15
	mov qword ptr [rbp - 48], rax
	cmp rax, 128
	jae .Lec717
	mov rdx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 64]
	xor eax, eax
	jmp .Lec7b3
.Lec717:
	mov rdx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 64]
	cmp rdx, 128
	jae .Lec72c
	xor eax, eax
	jmp .Lec789
.Lec72c:
	mov rax, rdx
	xor ecx, ecx
	and rax, -128
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lec740:
	vmovdqu ymm0, ymmword ptr [r15 + rcx]
	vmovdqu ymm1, ymmword ptr [r15 + rcx + 32]
	vmovdqu ymm2, ymmword ptr [r15 + rcx + 64]
	vmovdqu ymm3, ymmword ptr [r15 + rcx + 96]
	vmovdqu ymmword ptr [r14 + rcx], ymm0
	vmovdqu ymmword ptr [r14 + rcx + 32], ymm1
	vmovdqu ymmword ptr [r14 + rcx + 64], ymm2
	vmovdqu ymmword ptr [r14 + rcx + 96], ymm3
	sub rcx, -128
	cmp rax, rcx
	jne .Lec740
	cmp rdx, rax
	je .Lec7c4
	test dl, 120
	je .Lec7b3
.Lec789:
	mov rcx, rax
	mov rax, rdx
	and rax, -8
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lec7a0:
	mov rsi, qword ptr [r15 + rcx]
	mov qword ptr [r14 + rcx], rsi
	add rcx, 8
	cmp rax, rcx
	jne .Lec7a0
	jmp .Lec7bf
.Lec7b3:
	movzx ecx, byte ptr [r15 + rax]
	mov byte ptr [r14 + rax], cl
	inc rax
.Lec7bf:
	cmp rdx, rax
	jne .Lec7b3
.Lec7c4:
	movzx eax, byte ptr [rdi]
	lea rbx, [rbp - 240]
	mov rsi, r14
	mov byte ptr [r14 + 32], al
	movzx eax, byte ptr [rdi + 1]
	mov byte ptr [r14 + 33], al
	movzx eax, byte ptr [rdi + 2]
	mov byte ptr [r14 + 34], al
	movzx eax, byte ptr [rdi + 3]
	mov byte ptr [r14 + 35], al
	movzx eax, byte ptr [rdi + 4]
	mov byte ptr [r14 + 36], al
	movzx eax, byte ptr [rdi + 5]
	mov byte ptr [r14 + 37], al
	movzx eax, byte ptr [rdi + 6]
	mov byte ptr [r14 + 38], al
	movzx eax, byte ptr [rdi + 7]
	mov byte ptr [r14 + 39], al
	movzx eax, byte ptr [rdi + 8]
	mov byte ptr [r14 + 40], al
	movzx eax, byte ptr [rdi + 9]
	mov byte ptr [r14 + 41], al
	movzx eax, byte ptr [rdi + 10]
	mov byte ptr [r14 + 42], al
	movzx eax, byte ptr [rdi + 11]
	mov byte ptr [r14 + 43], al
	movzx eax, byte ptr [rdi + 12]
	mov byte ptr [r14 + 44], al
	movzx eax, byte ptr [rdi + 13]
	mov byte ptr [r14 + 45], al
	movzx eax, byte ptr [rdi + 14]
	mov byte ptr [r14 + 46], al
	movzx eax, byte ptr [rdi + 15]
	mov byte ptr [r14 + 47], al
	movzx eax, byte ptr [rdi + 16]
	mov byte ptr [r14 + 48], al
	movzx eax, byte ptr [rdi + 17]
	mov byte ptr [r14 + 49], al
	movzx eax, byte ptr [rdi + 18]
	mov byte ptr [r14 + 50], al
	movzx eax, byte ptr [rdi + 19]
	mov byte ptr [r14 + 51], al
	movzx eax, byte ptr [rdi + 20]
	mov byte ptr [r14 + 52], al
	movzx eax, byte ptr [rdi + 21]
	mov byte ptr [r14 + 53], al
	movzx eax, byte ptr [rdi + 22]
	mov byte ptr [r14 + 54], al
	movzx eax, byte ptr [rdi + 23]
	mov byte ptr [r14 + 55], al
	movzx eax, byte ptr [rdi + 24]
	mov byte ptr [r14 + 56], al
	movzx eax, byte ptr [rdi + 25]
	mov byte ptr [r14 + 57], al
	movzx eax, byte ptr [rdi + 26]
	mov byte ptr [r14 + 58], al
	movzx eax, byte ptr [rdi + 27]
	mov byte ptr [r14 + 59], al
	movzx eax, byte ptr [rdi + 28]
	mov byte ptr [r14 + 60], al
	movzx eax, byte ptr [rdi + 29]
	mov byte ptr [r14 + 61], al
	movzx eax, byte ptr [rdi + 30]
	mov byte ptr [r14 + 62], al
	movzx eax, byte ptr [rdi + 31]
	mov rdi, rbx
	mov byte ptr [r14 + 63], al
	vzeroupper
	call sha512_hash
	vpmovzxbq ymm0, dword ptr [rbp - 240]
	vpmovzxbq ymm1, dword ptr [rbp - 236]
	vpmovzxbq ymm2, dword ptr [rbp - 232]
	vpmovzxbq ymm3, dword ptr [rbp - 228]
	vpmovzxbq ymm4, dword ptr [rbp - 212]
	lea rsi, [rbp - 752]
	mov rdi, rbx
	vmovdqu ymmword ptr [rbp - 752], ymm0
	vpmovzxbq ymm0, dword ptr [rbp - 224]
	vmovdqu ymmword ptr [rbp - 720], ymm1
	vmovdqu ymmword ptr [rbp - 688], ymm2
	vpmovzxbq ymm1, dword ptr [rbp - 220]
	vpmovzxbq ymm2, dword ptr [rbp - 216]
	vmovdqu ymmword ptr [rbp - 656], ymm3
	vpmovzxbq ymm3, dword ptr [rbp - 196]
	vmovdqu ymmword ptr [rbp - 624], ymm0
	vpmovzxbq ymm0, dword ptr [rbp - 208]
	vmovdqu ymmword ptr [rbp - 592], ymm1
	vmovdqu ymmword ptr [rbp - 560], ymm2
	vpmovzxbq ymm1, dword ptr [rbp - 204]
	vpmovzxbq ymm2, dword ptr [rbp - 200]
	vmovdqu ymmword ptr [rbp - 528], ymm4
	vpmovzxbq ymm4, dword ptr [rbp - 180]
	vmovdqu ymmword ptr [rbp - 496], ymm0
	vpmovzxbq ymm0, dword ptr [rbp - 192]
	vmovdqu ymmword ptr [rbp - 464], ymm1
	vmovdqu ymmword ptr [rbp - 432], ymm2
	vpmovzxbq ymm1, dword ptr [rbp - 188]
	vpmovzxbq ymm2, dword ptr [rbp - 184]
	vmovdqu ymmword ptr [rbp - 400], ymm3
	vmovdqu ymmword ptr [rbp - 368], ymm0
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 336], ymm1
	vmovdqu ymmword ptr [rbp - 304], ymm2
	vmovdqu ymmword ptr [rbp - 272], ymm4
	vmovdqu ymmword ptr [rbp - 240], ymm0
	vmovdqu ymmword ptr [rbp - 208], ymm0
	vzeroupper
	call ed25519_reduce_scalar
	lea r12, [rbp - 2032]
	lea r13, [rbp - 1264]
	mov rdx, rbx
	mov rdi, r12
	mov rsi, r13
	call ed25519_scalar_multiply
	vmovaps ymm0, ymmword ptr [rip + integrity_block_aeb840]
	lea rdi, [rbp - 368]
	lea rsi, [rip + integrity_data_347fd30]
	lea rdx, [rip + integrity_data_347fdb0]
	lea rbx, [r15 + 32]
	vmovups ymmword ptr [rbp - 752], ymm0
	vmovaps ymm0, ymmword ptr [rip + integrity_block_aea520]
	vmovups ymmword ptr [rbp - 720], ymm0
	vmovaps ymm0, ymmword ptr [rip + integrity_block_aeb4a0]
	vmovups ymmword ptr [rbp - 688], ymm0
	vmovaps ymm0, ymmword ptr [rip + integrity_block_aec880]
	vmovups ymmword ptr [rbp - 656], ymm0
	vmovaps ymm0, ymmword ptr [rip + integrity_block_ae9c60]
	vmovups ymmword ptr [rbp - 624], ymm0
	vbroadcastsd ymm0, qword ptr [rip + integrity_long_aee440]
	vmovups ymmword ptr [rbp - 592], ymm0
	vmovups ymmword ptr [rbp - 560], ymm0
	vmovups ymmword ptr [rbp - 528], ymm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 496], 1
	vmovups ymmword ptr [rbp - 424], ymm0
	vmovups ymmword ptr [rbp - 488], ymm0
	vmovups ymmword ptr [rbp - 456], ymm0
	vmovups ymmword ptr [rbp - 400], ymm0
	vzeroupper
	call ed25519_field_multiply
	lea rsi, [rbp - 752]
	mov rdi, r13
	mov rdx, rbx
	call ed25519_scalar_multiply
	mov rdi, r12
	mov rsi, r13
	call ed25519_point_add
	lea rdi, [rbp - 752]
	mov rsi, r12
	call ed25519_pack_point
	mov rax, qword ptr [rbp - 728]
	mov rcx, qword ptr [rbp - 736]
	xor rax, qword ptr [r15 + 24]
	xor rcx, qword ptr [r15 + 16]
	mov rsi, qword ptr [rbp - 752]
	xor rsi, qword ptr [r15]
	mov rdx, qword ptr [rbp - 56]
	add rdx, -64
	or rcx, rax
	mov rax, qword ptr [rbp - 744]
	xor rax, qword ptr [r15 + 8]
	or rsi, rax
	or rsi, rcx
	vmovq xmm0, rsi
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vpsrld xmm1, xmm0, 16
	vpor xmm0, xmm0, xmm1
	vpsrlw xmm1, xmm0, 8
	vpor xmm0, xmm0, xmm1
	vpextrb eax, xmm0, 0
	dec eax
	test eax, 256
	jne .Lecb9c
	test rdx, rdx
	je .Lecb92
	mov rdi, r14
	xor esi, esi
	call qword ptr [rip + memset_ptr]
.Lecb92:
	mov eax, 4294967295
	jmp .Lecc6b
.Lecb9c:
	mov rax, qword ptr [rbp - 104]
	test rdx, rdx
	je .Lecc66
	cmp rdx, 8
	jb .Lecbc0
	mov rcx, qword ptr [rbp - 48]
	add rcx, -64
	cmp rcx, 128
	jae .Lecbc7
.Lecbc0:
	xor ecx, ecx
	jmp .Lecc54
.Lecbc7:
	cmp rdx, 128
	jae .Lecbd4
	xor ecx, ecx
	jmp .Lecc30
.Lecbd4:
	mov rcx, rdx
	xor esi, esi
	and rcx, -128
	nop dword ptr [rax]
.Lecbe0:
	vmovdqu ymm0, ymmword ptr [r15 + rsi + 64]
	vmovdqu ymm1, ymmword ptr [r15 + rsi + 96]
	vmovdqu ymm2, ymmword ptr [r15 + rsi + 128]
	vmovdqu ymm3, ymmword ptr [r15 + rsi + 160]
	vmovdqu ymmword ptr [r14 + rsi], ymm0
	vmovdqu ymmword ptr [r14 + rsi + 32], ymm1
	vmovdqu ymmword ptr [r14 + rsi + 64], ymm2
	vmovdqu ymmword ptr [r14 + rsi + 96], ymm3
	sub rsi, -128
	cmp rcx, rsi
	jne .Lecbe0
	cmp rdx, rcx
	je .Lecc66
	test dl, 120
	je .Lecc54
.Lecc30:
	mov rdi, rcx
	mov rcx, rdx
	and rcx, -8
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lecc40:
	mov rsi, qword ptr [r15 + rdi + 64]
	mov qword ptr [r14 + rdi], rsi
	add rdi, 8
	cmp rcx, rdi
	jne .Lecc40
	jmp .Lecc61
.Lecc54:
	movzx esi, byte ptr [r15 + rcx + 64]
	mov byte ptr [r14 + rcx], sil
	inc rcx
.Lecc61:
	cmp rdx, rcx
	jne .Lecc54
.Lecc66:
	mov qword ptr [rax], rdx
	xor eax, eax
.Lecc6b:
	add rsp, 2376
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.Lecc7c:
	vzeroupper
	ret
	.size ed25519_open_signed_message, . - ed25519_open_signed_message
.endif

// Multiplies a curve point by a 256 bit scalar.
.ifndef FROM_C_ed25519_scalar_multiply
	.section .text.ed25519_scalar_multiply,"ax",@progbits
	.globl ed25519_scalar_multiply
	.type ed25519_scalar_multiply,@function
ed25519_scalar_multiply:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rsi
	mov r15, rdi
	lea rsi, [rdi + 128]
	mov qword ptr [rbp - 56], rdx
	vpxor xmm0, xmm0, xmm0
	lea r9, [r14 + 128]
	lea r13, [r14 + 256]
	vmovdqu ymmword ptr [rdi + 96], ymm0
	vmovdqu ymmword ptr [rdi + 64], ymm0
	vmovdqu ymmword ptr [rdi + 32], ymm0
	vmovdqu ymmword ptr [rdi], ymm0
	mov qword ptr [rdi + 128], 1
	lea rdi, [rdi + 256]
	lea rbx, [r14 + 384]
	lea r8, [r15 + 384]
	lea rcx, [r14 + 512]
	lea rax, [r15 + 512]
	vmovdqu ymmword ptr [r15 + 200], ymm0
	vmovdqu ymmword ptr [r15 + 136], ymm0
	vmovdqu ymmword ptr [r15 + 168], ymm0
	vmovdqu ymmword ptr [r15 + 224], ymm0
	mov qword ptr [r15 + 256], 1
	vmovdqu ymmword ptr [r15 + 456], ymm0
	vmovdqu ymmword ptr [r15 + 264], ymm0
	vmovdqu ymmword ptr [r15 + 296], ymm0
	vmovdqu ymmword ptr [r15 + 328], ymm0
	vmovdqu ymmword ptr [r15 + 360], ymm0
	vmovdqu ymmword ptr [r15 + 392], ymm0
	vmovdqu ymmword ptr [r15 + 424], ymm0
	vmovdqu ymmword ptr [r15 + 480], ymm0
	cmp r15, r9
	setb dl
	cmp r14, rsi
	setb r10b
	and r10b, dl
	cmp rsi, r13
	setb dl
	cmp r9, rdi
	mov byte ptr [rbp - 44], r10b
	setb r11b
	and r11b, dl
	cmp rdi, rbx
	setb dl
	cmp r13, r8
	mov byte ptr [rbp - 41], r11b
	setb r12b
	and r12b, dl
	cmp r8, rcx
	mov edx, 255
	setb cl
	cmp rbx, rax
	mov byte ptr [rbp - 43], r12b
	setb al
	and al, cl
	mov byte ptr [rbp - 42], al
	jmp .Leceb5
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lecdd0:
	vmovdqu ymm1, ymmword ptr [r15 + 384]
	vmovdqu ymm2, ymmword ptr [r15 + 416]
	vpbroadcastq ymm0, xmm5
	vpxor ymm3, ymm1, ymmword ptr [r14 + 384]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 416]
	vpand ymm3, ymm3, ymm0
	vpand ymm4, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm4, ymm2
	vmovdqu ymmword ptr [r15 + 384], ymm1
	vmovdqu ymmword ptr [r15 + 416], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14 + 384]
	vpxor ymm2, ymm4, ymmword ptr [r14 + 416]
	vmovdqu ymmword ptr [r14 + 384], ymm1
	vmovdqu ymmword ptr [r14 + 416], ymm2
	vmovdqu ymm1, ymmword ptr [r15 + 448]
	vmovdqu ymm2, ymmword ptr [r15 + 480]
	vpxor ymm3, ymm1, ymmword ptr [r14 + 448]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 480]
	vpand ymm3, ymm3, ymm0
	vpand ymm0, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm0, ymm2
	vmovdqu ymmword ptr [r15 + 448], ymm1
	vmovdqu ymmword ptr [r15 + 480], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14 + 448]
	vpxor ymm0, ymm0, ymmword ptr [r14 + 480]
	vmovdqu ymmword ptr [r14 + 448], ymm1
	vmovdqu ymmword ptr [r14 + 480], ymm0
.Lecea9:
	mov edx, dword ptr [rbp - 48]
	sub edx, 1
	jb .Led697
.Leceb5:
	mov rcx, qword ptr [rbp - 56]
	mov eax, edx
	mov dword ptr [rbp - 48], edx
	shr eax, 3
	movzx eax, byte ptr [rcx + rax]
	mov ecx, edx
	and ecx, 7
	bt eax, ecx
	sbb r12, r12
	vmovq xmm5, r12
	test r10b, r10b
	je .Lecf70
	xor eax, eax
.Lecee0:
	mov rcx, qword ptr [r15 + 8*rax]
	mov rdx, qword ptr [r14 + 8*rax]
	xor rdx, rcx
	and rdx, r12
	xor rcx, rdx
	mov qword ptr [r15 + 8*rax], rcx
	xor qword ptr [r14 + 8*rax], rdx
	inc rax
	cmp rax, 16
	jne .Lecee0
	test r11b, r11b
	je .Led011
.Lecf0b:
	xor eax, eax
	nop dword ptr [rax]
.Lecf10:
	mov rcx, qword ptr [rsi + 8*rax]
	mov rdx, qword ptr [r9 + 8*rax]
	xor rdx, rcx
	and rdx, r12
	xor rcx, rdx
	mov qword ptr [rsi + 8*rax], rcx
	xor qword ptr [r9 + 8*rax], rdx
	inc rax
	cmp rax, 16
	jne .Lecf10
	cmp byte ptr [rbp - 43], 0
	je .Led0f4
.Lecf3c:
	xor eax, eax
	.byte 0x66,0x90
.Lecf40:
	mov rcx, qword ptr [rdi + 8*rax]
	mov rdx, qword ptr [r13 + 8*rax]
	xor rdx, rcx
	and rdx, r12
	xor rcx, rdx
	mov qword ptr [rdi + 8*rax], rcx
	xor qword ptr [r13 + 8*rax], rdx
	inc rax
	cmp rax, 16
	jne .Lecf40
	jmp .Led1cd
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lecf70:
	vmovdqu ymm1, ymmword ptr [r15]
	vmovdqu ymm2, ymmword ptr [r15 + 32]
	vpbroadcastq ymm0, xmm5
	vpxor ymm3, ymm1, ymmword ptr [r14]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 32]
	vpand ymm3, ymm3, ymm0
	vpand ymm4, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm4, ymm2
	vmovdqu ymmword ptr [r15], ymm1
	vmovdqu ymmword ptr [r15 + 32], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14]
	vpxor ymm2, ymm4, ymmword ptr [r14 + 32]
	vmovdqu ymmword ptr [r14], ymm1
	vmovdqu ymmword ptr [r14 + 32], ymm2
	vmovdqu ymm1, ymmword ptr [r15 + 64]
	vmovdqu ymm2, ymmword ptr [r15 + 96]
	vpxor ymm3, ymm1, ymmword ptr [r14 + 64]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 96]
	vpand ymm3, ymm3, ymm0
	vpand ymm0, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm0, ymm2
	vmovdqu ymmword ptr [r15 + 64], ymm1
	vmovdqu ymmword ptr [r15 + 96], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14 + 64]
	vpxor ymm0, ymm0, ymmword ptr [r14 + 96]
	vmovdqu ymmword ptr [r14 + 64], ymm1
	vmovdqu ymmword ptr [r14 + 96], ymm0
	test r11b, r11b
	jne .Lecf0b
.Led011:
	vmovdqu ymm1, ymmword ptr [r15 + 128]
	vmovdqu ymm2, ymmword ptr [r15 + 160]
	vpbroadcastq ymm0, xmm5
	vpxor ymm3, ymm1, ymmword ptr [r14 + 128]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 160]
	vpand ymm3, ymm3, ymm0
	vpand ymm4, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm4, ymm2
	vmovdqu ymmword ptr [r15 + 128], ymm1
	vmovdqu ymmword ptr [r15 + 160], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14 + 128]
	vpxor ymm2, ymm4, ymmword ptr [r14 + 160]
	vmovdqu ymmword ptr [r14 + 128], ymm1
	vmovdqu ymmword ptr [r14 + 160], ymm2
	vmovdqu ymm1, ymmword ptr [r15 + 192]
	vmovdqu ymm2, ymmword ptr [r15 + 224]
	vpxor ymm3, ymm1, ymmword ptr [r14 + 192]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 224]
	vpand ymm3, ymm3, ymm0
	vpand ymm0, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm0, ymm2
	vmovdqu ymmword ptr [r15 + 192], ymm1
	vmovdqu ymmword ptr [r15 + 224], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14 + 192]
	vpxor ymm0, ymm0, ymmword ptr [r14 + 224]
	vmovdqu ymmword ptr [r14 + 192], ymm1
	vmovdqu ymmword ptr [r14 + 224], ymm0
	cmp byte ptr [rbp - 43], 0
	jne .Lecf3c
.Led0f4:
	vmovdqu ymm1, ymmword ptr [r15 + 256]
	vmovdqu ymm2, ymmword ptr [r15 + 288]
	vpbroadcastq ymm0, xmm5
	vpxor ymm3, ymm1, ymmword ptr [r14 + 256]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 288]
	vpand ymm3, ymm3, ymm0
	vpand ymm4, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm4, ymm2
	vmovdqu ymmword ptr [r15 + 256], ymm1
	vmovdqu ymmword ptr [r15 + 288], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14 + 256]
	vpxor ymm2, ymm4, ymmword ptr [r14 + 288]
	vmovdqu ymmword ptr [r14 + 256], ymm1
	vmovdqu ymmword ptr [r14 + 288], ymm2
	vmovdqu ymm1, ymmword ptr [r15 + 320]
	vmovdqu ymm2, ymmword ptr [r15 + 352]
	vpxor ymm3, ymm1, ymmword ptr [r14 + 320]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 352]
	vpand ymm3, ymm3, ymm0
	vpand ymm0, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm0, ymm2
	vmovdqu ymmword ptr [r15 + 320], ymm1
	vmovdqu ymmword ptr [r15 + 352], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14 + 320]
	vpxor ymm0, ymm0, ymmword ptr [r14 + 352]
	vmovdqu ymmword ptr [r14 + 320], ymm1
	vmovdqu ymmword ptr [r14 + 352], ymm0
.Led1cd:
	cmp byte ptr [rbp - 42], 0
	vmovdqa xmmword ptr [rbp - 80], xmm5
	je .Led210
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Led1e0:
	mov rcx, qword ptr [r8 + 8*rax]
	mov rdx, qword ptr [rbx + 8*rax]
	xor rdx, rcx
	and rdx, r12
	xor rcx, rdx
	mov qword ptr [r8 + 8*rax], rcx
	xor qword ptr [rbx + 8*rax], rdx
	inc rax
	cmp rax, 16
	jne .Led1e0
	jmp .Led2e9
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Led210:
	vmovdqu ymm1, ymmword ptr [r15 + 384]
	vmovdqu ymm2, ymmword ptr [r15 + 416]
	vpbroadcastq ymm0, xmm5
	vpxor ymm3, ymm1, ymmword ptr [r14 + 384]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 416]
	vpand ymm3, ymm3, ymm0
	vpand ymm4, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm4, ymm2
	vmovdqu ymmword ptr [r15 + 384], ymm1
	vmovdqu ymmword ptr [r15 + 416], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14 + 384]
	vpxor ymm2, ymm4, ymmword ptr [r14 + 416]
	vmovdqu ymmword ptr [r14 + 384], ymm1
	vmovdqu ymmword ptr [r14 + 416], ymm2
	vmovdqu ymm1, ymmword ptr [r15 + 448]
	vmovdqu ymm2, ymmword ptr [r15 + 480]
	vpxor ymm3, ymm1, ymmword ptr [r14 + 448]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 480]
	vpand ymm3, ymm3, ymm0
	vpand ymm0, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm0, ymm2
	vmovdqu ymmword ptr [r15 + 448], ymm1
	vmovdqu ymmword ptr [r15 + 480], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14 + 448]
	vpxor ymm0, ymm0, ymmword ptr [r14 + 480]
	vmovdqu ymmword ptr [r14 + 448], ymm1
	vmovdqu ymmword ptr [r14 + 480], ymm0
.Led2e9:
	mov rdi, r14
	mov rsi, r15
	vzeroupper
	call ed25519_point_add
	mov rdi, r15
	mov rsi, r15
	call ed25519_point_add
	movzx r10d, byte ptr [rbp - 44]
	test r10b, r10b
	je .Led360
	vmovdqa xmm5, xmmword ptr [rbp - 80]
	movzx r11d, byte ptr [rbp - 41]
	xor eax, eax
	lea rsi, [r15 + 128]
	lea r9, [r14 + 128]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Led330:
	mov rcx, qword ptr [r15 + 8*rax]
	mov rdx, qword ptr [r14 + 8*rax]
	xor rdx, rcx
	and rdx, r12
	xor rcx, rdx
	mov qword ptr [r15 + 8*rax], rcx
	xor qword ptr [r14 + 8*rax], rdx
	inc rax
	cmp rax, 16
	jne .Led330
	jmp .Led410
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Led360:
	vmovdqa xmm5, xmmword ptr [rbp - 80]
	vmovdqu ymm1, ymmword ptr [r15]
	vmovdqu ymm2, ymmword ptr [r15 + 32]
	movzx r11d, byte ptr [rbp - 41]
	lea rsi, [r15 + 128]
	lea r9, [r14 + 128]
	vpxor ymm3, ymm1, ymmword ptr [r14]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 32]
	vpbroadcastq ymm0, xmm5
	vpand ymm3, ymm3, ymm0
	vpand ymm4, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm4, ymm2
	vmovdqu ymmword ptr [r15], ymm1
	vmovdqu ymmword ptr [r15 + 32], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14]
	vpxor ymm2, ymm4, ymmword ptr [r14 + 32]
	vmovdqu ymmword ptr [r14], ymm1
	vmovdqu ymmword ptr [r14 + 32], ymm2
	vmovdqu ymm1, ymmword ptr [r15 + 64]
	vmovdqu ymm2, ymmword ptr [r15 + 96]
	vpxor ymm3, ymm1, ymmword ptr [r14 + 64]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 96]
	vpand ymm3, ymm3, ymm0
	vpand ymm0, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm0, ymm2
	vmovdqu ymmword ptr [r15 + 64], ymm1
	vmovdqu ymmword ptr [r15 + 96], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14 + 64]
	vpxor ymm0, ymm0, ymmword ptr [r14 + 96]
	vmovdqu ymmword ptr [r14 + 64], ymm1
	vmovdqu ymmword ptr [r14 + 96], ymm0
.Led410:
	lea rdi, [r15 + 256]
	lea r8, [r15 + 384]
	test r11b, r11b
	je .Led4a0
	xor eax, eax
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Led430:
	mov rcx, qword ptr [rsi + 8*rax]
	mov rdx, qword ptr [r9 + 8*rax]
	xor rdx, rcx
	and rdx, r12
	xor rcx, rdx
	mov qword ptr [rsi + 8*rax], rcx
	xor qword ptr [r9 + 8*rax], rdx
	inc rax
	cmp rax, 16
	jne .Led430
	cmp byte ptr [rbp - 43], 0
	je .Led583
.Led45c:
	xor eax, eax
	.byte 0x66,0x90
.Led460:
	mov rcx, qword ptr [rdi + 8*rax]
	mov rdx, qword ptr [r13 + 8*rax]
	xor rdx, rcx
	and rdx, r12
	xor rcx, rdx
	mov qword ptr [rdi + 8*rax], rcx
	xor qword ptr [r13 + 8*rax], rdx
	inc rax
	cmp rax, 16
	jne .Led460
	cmp byte ptr [rbp - 42], 0
	je .Lecdd0
	jmp .Led666
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Led4a0:
	vmovdqu ymm1, ymmword ptr [r15 + 128]
	vmovdqu ymm2, ymmword ptr [r15 + 160]
	vpbroadcastq ymm0, xmm5
	vpxor ymm3, ymm1, ymmword ptr [r14 + 128]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 160]
	vpand ymm3, ymm3, ymm0
	vpand ymm4, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm4, ymm2
	vmovdqu ymmword ptr [r15 + 128], ymm1
	vmovdqu ymmword ptr [r15 + 160], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14 + 128]
	vpxor ymm2, ymm4, ymmword ptr [r14 + 160]
	vmovdqu ymmword ptr [r14 + 128], ymm1
	vmovdqu ymmword ptr [r14 + 160], ymm2
	vmovdqu ymm1, ymmword ptr [r15 + 192]
	vmovdqu ymm2, ymmword ptr [r15 + 224]
	vpxor ymm3, ymm1, ymmword ptr [r14 + 192]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 224]
	vpand ymm3, ymm3, ymm0
	vpand ymm0, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm0, ymm2
	vmovdqu ymmword ptr [r15 + 192], ymm1
	vmovdqu ymmword ptr [r15 + 224], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14 + 192]
	vpxor ymm0, ymm0, ymmword ptr [r14 + 224]
	vmovdqu ymmword ptr [r14 + 192], ymm1
	vmovdqu ymmword ptr [r14 + 224], ymm0
	cmp byte ptr [rbp - 43], 0
	jne .Led45c
.Led583:
	vmovdqu ymm1, ymmword ptr [r15 + 256]
	vmovdqu ymm2, ymmword ptr [r15 + 288]
	vpbroadcastq ymm0, xmm5
	vpxor ymm3, ymm1, ymmword ptr [r14 + 256]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 288]
	vpand ymm3, ymm3, ymm0
	vpand ymm4, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm4, ymm2
	vmovdqu ymmword ptr [r15 + 256], ymm1
	vmovdqu ymmword ptr [r15 + 288], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14 + 256]
	vpxor ymm2, ymm4, ymmword ptr [r14 + 288]
	vmovdqu ymmword ptr [r14 + 256], ymm1
	vmovdqu ymmword ptr [r14 + 288], ymm2
	vmovdqu ymm1, ymmword ptr [r15 + 320]
	vmovdqu ymm2, ymmword ptr [r15 + 352]
	vpxor ymm3, ymm1, ymmword ptr [r14 + 320]
	vpxor ymm4, ymm2, ymmword ptr [r14 + 352]
	vpand ymm3, ymm3, ymm0
	vpand ymm0, ymm4, ymm0
	vpxor ymm1, ymm3, ymm1
	vpxor ymm2, ymm0, ymm2
	vmovdqu ymmword ptr [r15 + 320], ymm1
	vmovdqu ymmword ptr [r15 + 352], ymm2
	vpxor ymm1, ymm3, ymmword ptr [r14 + 320]
	vpxor ymm0, ymm0, ymmword ptr [r14 + 352]
	vmovdqu ymmword ptr [r14 + 320], ymm1
	vmovdqu ymmword ptr [r14 + 352], ymm0
	cmp byte ptr [rbp - 42], 0
	je .Lecdd0
.Led666:
	xor eax, eax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Led670:
	mov rcx, qword ptr [r8 + 8*rax]
	mov rdx, qword ptr [rbx + 8*rax]
	xor rdx, rcx
	and rdx, r12
	xor rcx, rdx
	mov qword ptr [r8 + 8*rax], rcx
	xor qword ptr [rbx + 8*rax], rdx
	inc rax
	cmp rax, 16
	jne .Led670
	jmp .Lecea9
.Led697:
	add rsp, 40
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
	.size ed25519_scalar_multiply, . - ed25519_scalar_multiply
.endif

// Adds two curve points.
.ifndef FROM_C_ed25519_point_add
	.section .text.ed25519_point_add,"ax",@progbits
	.globl ed25519_point_add
	.type ed25519_point_add,@function
ed25519_point_add:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1656
	mov rcx, qword ptr [rdi]
	mov rax, qword ptr [rdi + 128]
	mov rbx, rdi
	mov r15, rsi
	lea rdx, [rbp - 352]
	mov qword ptr [rbp - 216], rax
	sub rax, rcx
	mov qword ptr [rbp - 208], rcx
	mov qword ptr [rbp - 608], rax
	mov rcx, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi + 136]
	mov qword ptr [rbp - 200], rax
	sub rax, rcx
	mov qword ptr [rbp - 192], rcx
	mov qword ptr [rbp - 600], rax
	mov rcx, qword ptr [rdi + 16]
	mov rax, qword ptr [rdi + 144]
	mov qword ptr [rbp - 184], rax
	sub rax, rcx
	mov qword ptr [rbp - 176], rcx
	mov qword ptr [rbp - 592], rax
	mov rcx, qword ptr [rdi + 24]
	mov rax, qword ptr [rdi + 152]
	mov qword ptr [rbp - 168], rax
	sub rax, rcx
	mov qword ptr [rbp - 160], rcx
	mov qword ptr [rbp - 584], rax
	mov rcx, qword ptr [rdi + 32]
	mov rax, qword ptr [rdi + 160]
	mov qword ptr [rbp - 152], rax
	sub rax, rcx
	mov qword ptr [rbp - 144], rcx
	mov qword ptr [rbp - 576], rax
	mov rcx, qword ptr [rdi + 40]
	mov rax, qword ptr [rdi + 168]
	mov qword ptr [rbp - 136], rax
	sub rax, rcx
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 568], rax
	mov rcx, qword ptr [rdi + 48]
	mov rax, qword ptr [rdi + 176]
	mov qword ptr [rbp - 120], rax
	sub rax, rcx
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 560], rax
	mov rcx, qword ptr [rdi + 56]
	mov rax, qword ptr [rdi + 184]
	mov qword ptr [rbp - 104], rax
	sub rax, rcx
	mov qword ptr [rbp - 96], rcx
	mov qword ptr [rbp - 552], rax
	mov rcx, qword ptr [rdi + 64]
	mov rax, qword ptr [rdi + 192]
	mov qword ptr [rbp - 88], rax
	sub rax, rcx
	mov qword ptr [rbp - 80], rcx
	mov qword ptr [rbp - 544], rax
	mov rcx, qword ptr [rdi + 72]
	mov rax, qword ptr [rdi + 200]
	mov qword ptr [rbp - 72], rax
	sub rax, rcx
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 536], rax
	mov rcx, qword ptr [rdi + 80]
	mov rax, qword ptr [rdi + 208]
	mov qword ptr [rbp - 56], rax
	sub rax, rcx
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 528], rax
	mov rcx, qword ptr [rdi + 88]
	mov rax, qword ptr [rdi + 216]
	mov qword ptr [rbp - 920], rax
	sub rax, rcx
	mov qword ptr [rbp - 912], rcx
	mov qword ptr [rbp - 520], rax
	mov rcx, qword ptr [rdi + 96]
	mov rax, qword ptr [rdi + 224]
	mov qword ptr [rbp - 904], rax
	sub rax, rcx
	mov qword ptr [rbp - 896], rcx
	mov qword ptr [rbp - 512], rax
	mov rcx, qword ptr [rdi + 104]
	mov rax, qword ptr [rdi + 232]
	mov qword ptr [rbp - 888], rax
	sub rax, rcx
	mov qword ptr [rbp - 880], rcx
	mov qword ptr [rbp - 504], rax
	mov rcx, qword ptr [rdi + 112]
	mov rax, qword ptr [rdi + 240]
	mov qword ptr [rbp - 872], rax
	sub rax, rcx
	mov qword ptr [rbp - 864], rcx
	mov qword ptr [rbp - 496], rax
	mov rcx, qword ptr [rdi + 120]
	mov rax, qword ptr [rdi + 248]
	mov qword ptr [rbp - 856], rax
	sub rax, rcx
	mov qword ptr [rbp - 848], rcx
	mov qword ptr [rbp - 488], rax
	mov rcx, qword ptr [rsi]
	mov rax, qword ptr [rsi + 128]
	mov qword ptr [rbp - 840], rax
	sub rax, rcx
	mov qword ptr [rbp - 832], rcx
	mov qword ptr [rbp - 352], rax
	mov rcx, qword ptr [rsi + 8]
	mov rax, qword ptr [rsi + 136]
	mov qword ptr [rbp - 824], rax
	sub rax, rcx
	mov qword ptr [rbp - 816], rcx
	mov qword ptr [rbp - 344], rax
	mov rcx, qword ptr [rsi + 16]
	mov rax, qword ptr [rsi + 144]
	mov qword ptr [rbp - 808], rax
	sub rax, rcx
	mov qword ptr [rbp - 800], rcx
	mov qword ptr [rbp - 336], rax
	mov rcx, qword ptr [rsi + 24]
	mov rax, qword ptr [rsi + 152]
	mov qword ptr [rbp - 792], rax
	sub rax, rcx
	mov qword ptr [rbp - 784], rcx
	mov qword ptr [rbp - 328], rax
	mov rcx, qword ptr [rsi + 32]
	mov rax, qword ptr [rsi + 160]
	mov qword ptr [rbp - 776], rax
	sub rax, rcx
	mov qword ptr [rbp - 768], rcx
	mov qword ptr [rbp - 320], rax
	mov rcx, qword ptr [rsi + 40]
	mov rax, qword ptr [rsi + 168]
	mov qword ptr [rbp - 760], rax
	sub rax, rcx
	mov qword ptr [rbp - 752], rcx
	mov qword ptr [rbp - 312], rax
	mov rcx, qword ptr [rsi + 48]
	mov rax, qword ptr [rsi + 176]
	mov qword ptr [rbp - 744], rax
	sub rax, rcx
	mov qword ptr [rbp - 736], rcx
	mov qword ptr [rbp - 304], rax
	mov rcx, qword ptr [rsi + 56]
	mov rax, qword ptr [rsi + 184]
	mov qword ptr [rbp - 728], rax
	sub rax, rcx
	mov qword ptr [rbp - 720], rcx
	mov qword ptr [rbp - 296], rax
	mov rcx, qword ptr [rsi + 64]
	mov rax, qword ptr [rsi + 192]
	mov qword ptr [rbp - 712], rax
	sub rax, rcx
	mov qword ptr [rbp - 704], rcx
	mov qword ptr [rbp - 288], rax
	mov rcx, qword ptr [rsi + 72]
	mov rax, qword ptr [rsi + 200]
	mov qword ptr [rbp - 696], rax
	sub rax, rcx
	mov qword ptr [rbp - 688], rcx
	mov qword ptr [rbp - 280], rax
	mov rcx, qword ptr [rsi + 80]
	mov rax, qword ptr [rsi + 208]
	mov qword ptr [rbp - 680], rax
	sub rax, rcx
	mov qword ptr [rbp - 672], rcx
	mov qword ptr [rbp - 272], rax
	mov rcx, qword ptr [rsi + 88]
	mov rax, qword ptr [rsi + 216]
	mov qword ptr [rbp - 664], rax
	sub rax, rcx
	mov qword ptr [rbp - 656], rcx
	mov qword ptr [rbp - 264], rax
	mov rcx, qword ptr [rsi + 96]
	mov rax, qword ptr [rsi + 224]
	mov qword ptr [rbp - 648], rax
	sub rax, rcx
	mov qword ptr [rbp - 640], rcx
	lea rcx, [rdi + 128]
	lea rdi, [rbp - 608]
	mov qword ptr [rbp - 256], rax
	mov qword ptr [rbp - 928], rcx
	mov rax, qword ptr [rsi + 232]
	mov r14, qword ptr [rsi + 104]
	mov qword ptr [rbp - 632], rax
	sub rax, r14
	mov qword ptr [rbp - 248], rax
	mov rax, qword ptr [rsi + 240]
	mov r12, qword ptr [rsi + 112]
	mov qword ptr [rbp - 624], rax
	sub rax, r12
	mov qword ptr [rbp - 240], rax
	mov rax, qword ptr [rsi + 248]
	mov r13, qword ptr [rsi + 120]
	mov rsi, rdi
	mov qword ptr [rbp - 616], rax
	sub rax, r13
	mov qword ptr [rbp - 232], rax
	call ed25519_field_multiply
	mov rax, qword ptr [rbp - 216]
	mov rdx, qword ptr [rbp - 192]
	add rax, qword ptr [rbp - 208]
	add rdx, qword ptr [rbp - 200]
	mov rcx, qword ptr [rbp - 176]
	add rcx, qword ptr [rbp - 184]
	add r14, qword ptr [rbp - 632]
	add r12, qword ptr [rbp - 624]
	add r13, qword ptr [rbp - 616]
	lea rdi, [rbp - 480]
	mov rsi, rdi
	mov qword ptr [rbp - 480], rax
	mov qword ptr [rbp - 472], rdx
	mov rdx, qword ptr [rbp - 160]
	add rdx, qword ptr [rbp - 168]
	mov qword ptr [rbp - 464], rcx
	mov rcx, qword ptr [rbp - 144]
	add rcx, qword ptr [rbp - 152]
	mov qword ptr [rbp - 456], rdx
	mov rdx, qword ptr [rbp - 128]
	add rdx, qword ptr [rbp - 136]
	mov qword ptr [rbp - 448], rcx
	mov rcx, qword ptr [rbp - 112]
	add rcx, qword ptr [rbp - 120]
	mov qword ptr [rbp - 440], rdx
	mov rdx, qword ptr [rbp - 96]
	add rdx, qword ptr [rbp - 104]
	mov qword ptr [rbp - 432], rcx
	mov rcx, qword ptr [rbp - 80]
	add rcx, qword ptr [rbp - 88]
	mov qword ptr [rbp - 424], rdx
	mov rdx, qword ptr [rbp - 64]
	add rdx, qword ptr [rbp - 72]
	mov qword ptr [rbp - 416], rcx
	mov rcx, qword ptr [rbp - 48]
	add rcx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 408], rdx
	mov rdx, qword ptr [rbp - 912]
	add rdx, qword ptr [rbp - 920]
	mov qword ptr [rbp - 400], rcx
	mov rcx, qword ptr [rbp - 896]
	add rcx, qword ptr [rbp - 904]
	mov qword ptr [rbp - 392], rdx
	mov rdx, qword ptr [rbp - 880]
	add rdx, qword ptr [rbp - 888]
	mov qword ptr [rbp - 384], rcx
	mov rcx, qword ptr [rbp - 864]
	add rcx, qword ptr [rbp - 872]
	mov qword ptr [rbp - 376], rdx
	mov rdx, qword ptr [rbp - 848]
	add rdx, qword ptr [rbp - 856]
	mov qword ptr [rbp - 368], rcx
	mov rcx, qword ptr [rbp - 832]
	add rcx, qword ptr [rbp - 840]
	mov qword ptr [rbp - 360], rdx
	mov rdx, qword ptr [rbp - 816]
	add rdx, qword ptr [rbp - 824]
	mov qword ptr [rbp - 352], rcx
	mov rcx, qword ptr [rbp - 800]
	add rcx, qword ptr [rbp - 808]
	mov qword ptr [rbp - 344], rdx
	mov rdx, qword ptr [rbp - 784]
	add rdx, qword ptr [rbp - 792]
	mov qword ptr [rbp - 336], rcx
	mov rcx, qword ptr [rbp - 768]
	add rcx, qword ptr [rbp - 776]
	mov qword ptr [rbp - 328], rdx
	mov rdx, qword ptr [rbp - 752]
	add rdx, qword ptr [rbp - 760]
	mov qword ptr [rbp - 320], rcx
	mov rcx, qword ptr [rbp - 736]
	add rcx, qword ptr [rbp - 744]
	mov qword ptr [rbp - 312], rdx
	mov rdx, qword ptr [rbp - 720]
	add rdx, qword ptr [rbp - 728]
	mov qword ptr [rbp - 304], rcx
	mov rcx, qword ptr [rbp - 704]
	add rcx, qword ptr [rbp - 712]
	mov qword ptr [rbp - 296], rdx
	mov rdx, qword ptr [rbp - 688]
	add rdx, qword ptr [rbp - 696]
	mov qword ptr [rbp - 288], rcx
	mov rcx, qword ptr [rbp - 672]
	add rcx, qword ptr [rbp - 680]
	mov qword ptr [rbp - 280], rdx
	mov rdx, qword ptr [rbp - 656]
	add rdx, qword ptr [rbp - 664]
	mov qword ptr [rbp - 272], rcx
	mov rcx, qword ptr [rbp - 640]
	add rcx, qword ptr [rbp - 648]
	mov qword ptr [rbp - 264], rdx
	lea rdx, [rbp - 352]
	mov qword ptr [rbp - 256], rcx
	mov qword ptr [rbp - 248], r14
	mov qword ptr [rbp - 240], r12
	mov qword ptr [rbp - 232], r13
	call ed25519_field_multiply
	lea r13, [rbp - 1696]
	lea rsi, [rbx + 384]
	lea rdx, [r15 + 384]
	mov rdi, r13
	mov qword ptr [rbp - 216], rsi
	call ed25519_field_multiply
	lea rdx, [rip + integrity_data_3480030]
	mov rdi, r13
	mov rsi, r13
	call ed25519_field_multiply
	add r15, 256
	lea rsi, [rbx + 256]
	lea rdi, [rbp - 1568]
	mov rdx, r15
	mov qword ptr [rbp - 208], rsi
	call ed25519_field_multiply
	mov rcx, qword ptr [rbp - 472]
	mov rax, qword ptr [rbp - 480]
	mov rsi, qword ptr [rbp - 608]
	mov rdx, qword ptr [rbp - 600]
	mov r12, qword ptr [rbp - 568]
	mov r15, qword ptr [rbp - 560]
	mov r14, qword ptr [rbp - 552]
	mov r11, qword ptr [rbp - 544]
	mov r10, qword ptr [rbp - 536]
	mov r9, qword ptr [rbp - 528]
	mov r8, qword ptr [rbp - 520]
	mov rdi, qword ptr [rbp - 512]
	vmovdqu ymm0, ymmword ptr [rbp - 1568]
	vmovdqu ymm1, ymmword ptr [rbp - 1536]
	vmovdqu ymm2, ymmword ptr [rbp - 1696]
	vmovdqu ymm3, ymmword ptr [rbp - 1664]
	vmovdqu ymm5, ymmword ptr [rbp - 1632]
	vmovdqu ymm7, ymmword ptr [rbp - 1600]
	mov qword ptr [rbp - 200], rcx
	mov rcx, rcx
	mov qword ptr [rbp - 192], rax
	sub rax, rsi
	mov qword ptr [rbp - 176], rsi
	mov rsi, qword ptr [rbp - 464]
	mov qword ptr [rbp - 184], rdx
	sub rcx, rdx
	mov qword ptr [rbp - 1184], rax
	mov rdx, qword ptr [rbp - 456]
	mov rax, qword ptr [rbp - 360]
	mov qword ptr [rbp - 1176], rcx
	mov rcx, qword ptr [rbp - 592]
	mov qword ptr [rbp - 168], rsi
	vpaddq ymm0, ymm0, ymm0
	vpaddq ymm1, ymm1, ymm1
	mov qword ptr [rbp - 152], rdx
	mov r13, rax
	vpsubq ymm4, ymm0, ymm2
	vpaddq ymm0, ymm2, ymm0
	sub rsi, rcx
	mov qword ptr [rbp - 160], rcx
	mov rcx, qword ptr [rbp - 584]
	vmovdqu ymmword ptr [rbp - 1440], ymm4
	vpsubq ymm4, ymm1, ymm3
	vmovdqu ymmword ptr [rbp - 1312], ymm0
	vpaddq ymm0, ymm3, ymm1
	mov qword ptr [rbp - 1168], rsi
	mov rsi, qword ptr [rbp - 448]
	vmovdqu ymmword ptr [rbp - 1408], ymm4
	vmovdqu ymm4, ymmword ptr [rbp - 1504]
	vmovdqu ymmword ptr [rbp - 1280], ymm0
	sub rdx, rcx
	mov qword ptr [rbp - 144], rcx
	mov rcx, qword ptr [rbp - 576]
	mov qword ptr [rbp - 1160], rdx
	mov rdx, qword ptr [rbp - 440]
	mov qword ptr [rbp - 136], rsi
	sub rsi, rcx
	mov qword ptr [rbp - 56], rcx
	mov rcx, qword ptr [rbp - 432]
	mov qword ptr [rbp - 128], rdx
	sub rdx, r12
	mov qword ptr [rbp - 1152], rsi
	mov rsi, qword ptr [rbp - 504]
	vpaddq ymm4, ymm4, ymm4
	mov qword ptr [rbp - 1144], rdx
	mov rdx, qword ptr [rbp - 424]
	vpsubq ymm6, ymm4, ymm5
	add r12, qword ptr [rbp - 128]
	vpaddq ymm0, ymm5, ymm4
	vmovdqu ymmword ptr [rbp - 1376], ymm6
	vmovdqu ymm6, ymmword ptr [rbp - 1472]
	vmovdqu ymmword ptr [rbp - 1248], ymm0
	mov qword ptr [rbp - 120], rcx
	sub rcx, r15
	mov qword ptr [rbp - 1136], rcx
	mov rcx, qword ptr [rbp - 416]
	add r15, qword ptr [rbp - 120]
	mov qword ptr [rbp - 112], rdx
	sub rdx, r14
	mov qword ptr [rbp - 1128], rdx
	mov rdx, qword ptr [rbp - 408]
	add r14, qword ptr [rbp - 112]
	mov qword ptr [rbp - 104], rcx
	sub rcx, r11
	mov qword ptr [rbp - 1120], rcx
	mov rcx, qword ptr [rbp - 400]
	add r11, qword ptr [rbp - 104]
	mov qword ptr [rbp - 96], rdx
	sub rdx, r10
	vpaddq ymm6, ymm6, ymm6
	mov qword ptr [rbp - 1112], rdx
	mov rdx, qword ptr [rbp - 392]
	add r10, qword ptr [rbp - 96]
	vpsubq ymm8, ymm6, ymm7
	vpaddq ymm0, ymm7, ymm6
	vmovdqu ymmword ptr [rbp - 1344], ymm8
	vmovdqu ymmword ptr [rbp - 1216], ymm0
	mov qword ptr [rbp - 88], rcx
	sub rcx, r9
	mov qword ptr [rbp - 1104], rcx
	mov rcx, qword ptr [rbp - 384]
	add r9, qword ptr [rbp - 88]
	mov qword ptr [rbp - 80], rdx
	sub rdx, r8
	mov qword ptr [rbp - 1096], rdx
	mov rdx, qword ptr [rbp - 376]
	add r8, qword ptr [rbp - 80]
	mov qword ptr [rbp - 72], rcx
	sub rcx, rdi
	mov qword ptr [rbp - 1088], rcx
	mov rcx, qword ptr [rbp - 368]
	add rdi, qword ptr [rbp - 72]
	mov qword ptr [rbp - 64], rdx
	sub rdx, rsi
	mov qword ptr [rbp - 1080], rdx
	mov rdx, qword ptr [rbp - 496]
	add rsi, qword ptr [rbp - 64]
	mov qword ptr [rbp - 48], rcx
	sub rcx, rdx
	add rdx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 1072], rcx
	mov rcx, qword ptr [rbp - 488]
	sub r13, rcx
	add rcx, rax
	mov qword ptr [rbp - 1064], r13
	mov r13, qword ptr [rbp - 176]
	add r13, qword ptr [rbp - 192]
	mov qword ptr [rbp - 1056], r13
	mov r13, qword ptr [rbp - 184]
	add r13, qword ptr [rbp - 200]
	mov qword ptr [rbp - 1048], r13
	mov r13, qword ptr [rbp - 160]
	add r13, qword ptr [rbp - 168]
	mov qword ptr [rbp - 1040], r13
	mov r13, qword ptr [rbp - 144]
	add r13, qword ptr [rbp - 152]
	mov qword ptr [rbp - 1032], r13
	mov r13, qword ptr [rbp - 56]
	add r13, qword ptr [rbp - 136]
	mov qword ptr [rbp - 1024], r13
	mov qword ptr [rbp - 1016], r12
	mov qword ptr [rbp - 1008], r15
	mov qword ptr [rbp - 1000], r14
	lea r15, [rbp - 1184]
	lea r14, [rbp - 1440]
	mov qword ptr [rbp - 992], r11
	mov qword ptr [rbp - 984], r10
	mov qword ptr [rbp - 976], r9
	mov qword ptr [rbp - 968], r8
	mov qword ptr [rbp - 960], rdi
	mov qword ptr [rbp - 952], rsi
	mov qword ptr [rbp - 944], rdx
	mov rdi, rbx
	mov qword ptr [rbp - 936], rcx
	mov rsi, r15
	mov rdx, r14
	vzeroupper
	call ed25519_field_multiply
	mov rdi, qword ptr [rbp - 928]
	lea rbx, [rbp - 1056]
	lea r12, [rbp - 1312]
	mov rsi, rbx
	mov rdx, r12
	call ed25519_field_multiply
	mov rdi, qword ptr [rbp - 208]
	mov rsi, r12
	mov rdx, r14
	call ed25519_field_multiply
	mov rdi, qword ptr [rbp - 216]
	mov rsi, r15
	mov rdx, rbx
	call ed25519_field_multiply
	add rsp, 1656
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
	.size ed25519_point_add, . - ed25519_point_add
.endif

// Checks an Ed25519 signature and that the signed message is 32 bytes.
.ifndef FROM_C_verify_signed_digest
	.section .text.verify_signed_digest,"ax",@progbits
	.globl verify_signed_digest
	.type verify_signed_digest,@function
verify_signed_digest:
	push rbp
	mov rbp, rsp
	sub rsp, 656
	vmovups ymm0, ymmword ptr [rdi]
	vmovups ymm1, ymmword ptr [rdi + 32]
	mov r8, rdx
	lea rdi, [rbp - 656]
	lea rdx, [rbp - 336]
	mov ecx, 96
	vmovups ymmword ptr [rbp - 336], ymm0
	vmovups ymmword ptr [rbp - 304], ymm1
	vmovups ymm0, ymmword ptr [rsi]
	lea rsi, [rbp - 8]
	vmovups ymmword ptr [rbp - 272], ymm0
	vzeroupper
	call ed25519_open_signed_message
	test eax, eax
	sete al
	cmp qword ptr [rbp - 8], 32
	sete cl
	and cl, al
	movzx eax, cl
	add rsp, 656
	pop rbp
	ret
	int3
	int3
	int3
	.size verify_signed_digest, . - verify_signed_digest
.endif

// Self tests SHA-1, base64, AES and RSA against known values.
.ifndef FROM_C_test_airplay_crypto
	.section .text.test_airplay_crypto,"ax",@progbits
	.globl test_airplay_crypto
	.type test_airplay_crypto,@function
test_airplay_crypto:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1480
	vmovaps xmm0, xmmword ptr [rip + block_3480480]
	lea rdi, [rbp - 432]
	lea rsi, [rbp - 1088]
	mov dword ptr [rbp - 416], 3285377520
	vmovaps xmmword ptr [rbp - 432], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 992], ymm0
	vmovups ymmword ptr [rbp - 1052], ymm0
	vmovups ymmword ptr [rbp - 1020], ymm0
	vmovups ymmword ptr [rbp - 1084], ymm0
	mov dword ptr [rbp - 1088], 2153996897
	mov byte ptr [rbp - 1025], 24
	mov dword ptr [rbp - 1032], 0
	mov dword ptr [rbp - 1029], 0
	vzeroupper
	call sha1_transform
	vpbroadcastd xmm0, dword ptr [rbp - 432]
	vmovd xmm4, dword ptr [rip + block_ab74d0]
	vpbroadcastd xmm1, dword ptr [rbp - 428]
	vpbroadcastd xmm2, dword ptr [rbp - 424]
	vmovq xmm5, qword ptr [rip + long_ab9180]
	vpbroadcastd xmm3, dword ptr [rbp - 420]
	lea rax, [rbp - 64]
	xor ecx, ecx
	lea rdx, [rip + aA9993e36470681]
	movabs rsi, 1379847656788
	vpshufb xmm0, xmm0, xmm4
	vpshufb xmm1, xmm1, xmm4
	vpshufb xmm2, xmm2, xmm5
	vpunpckldq xmm0, xmm0, xmm1
	vpshufb xmm1, xmm3, xmm5
	vpunpckldq xmm1, xmm2, xmm1
	vpblendd xmm0, xmm0, xmm1, 12
	vmovdqa xmmword ptr [rbp - 64], xmm0
	vpbroadcastd xmm0, dword ptr [rbp - 416]
	vpshufb xmm0, xmm0, xmm4
	vmovd dword ptr [rbp - 48], xmm0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfcd40:
	movsx edi, byte ptr [rcx + rdx]
	lea r8d, [rdi + 268435408]
	or edi, 32
	add edi, 268435369
	bt rsi, rcx
	cmovb edi, r8d
	movsx r8d, byte ptr [rcx + rdx + 1]
	shl edi, 4
	mov r10d, r8d
	lea r9d, [r8 - 48]
	or r10d, 32
	add r10d, -87
	cmp r8d, 58
	movzx r8d, byte ptr [rax]
	cmovl r10d, r9d
	or r10d, edi
	cmp r10d, r8d
	jne .Lfcf28
	add rcx, 2
	inc rax
	cmp rcx, 40
	jne .Lfcd40
	vmovaps xmm0, xmmword ptr [rip + block_3480480]
	vmovups ymm2, ymmword ptr [rip + integrity_block_aa74e7]
	vmovups ymm1, ymmword ptr [rip + integrity_data_aa74ff]
	lea rbx, [rbp - 432]
	movabs rax, -4611404543450677248
	lea rsi, [rbp - 1088]
	mov dword ptr [rbp - 416], 3285377520
	mov rdi, rbx
	vmovaps xmmword ptr [rbp - 432], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 1032], ymm0
	vmovups ymmword ptr [rbp - 1000], ymm0
	vmovups ymmword ptr [rbp - 1088], ymm2
	vmovups ymmword ptr [rbp - 1064], ymm1
	mov byte ptr [rbp - 1032], -128
	mov qword ptr [rbp - 968], rax
	vzeroupper
	call sha1_transform
	lea rsi, [rbp - 1024]
	mov rdi, rbx
	call sha1_transform
	vpbroadcastd xmm0, dword ptr [rbp - 432]
	vmovd xmm4, dword ptr [rip + block_ab74d0]
	vpbroadcastd xmm1, dword ptr [rbp - 428]
	vpbroadcastd xmm2, dword ptr [rbp - 424]
	vmovq xmm5, qword ptr [rip + long_ab9180]
	vpbroadcastd xmm3, dword ptr [rbp - 420]
	lea rax, [rbp - 64]
	xor ecx, ecx
	lea rdx, [rip + a84983e441c3bd2]
	movabs rsi, 1185747584341
	vpshufb xmm0, xmm0, xmm4
	vpshufb xmm1, xmm1, xmm4
	vpshufb xmm2, xmm2, xmm5
	vpunpckldq xmm0, xmm0, xmm1
	vpshufb xmm1, xmm3, xmm5
	vpunpckldq xmm1, xmm2, xmm1
	vpblendd xmm0, xmm0, xmm1, 12
	vmovdqa xmmword ptr [rbp - 64], xmm0
	vpbroadcastd xmm0, dword ptr [rbp - 416]
	vpshufb xmm0, xmm0, xmm4
	vmovd dword ptr [rbp - 48], xmm0
	.byte 0x0f,0x1f,0x40,0x00
.Lfceb0:
	movsx edi, byte ptr [rcx + rdx]
	lea r8d, [rdi + 268435408]
	or edi, 32
	add edi, 268435369
	bt rsi, rcx
	cmovb edi, r8d
	movsx r8d, byte ptr [rcx + rdx + 1]
	shl edi, 4
	mov r10d, r8d
	lea r9d, [r8 - 48]
	or r10d, 32
	add r10d, -87
	cmp r8d, 58
	movzx r8d, byte ptr [rax]
	cmovl r10d, r9d
	or r10d, edi
	cmp r10d, r8d
	jne .Lfcfd9
	add rcx, 2
	inc rax
	cmp rcx, 40
	jne .Lfceb0
	xor r12d, r12d
	mov r13b, 97
	mov r14d, 1
	lea rbx, [rip + aAbcdefghijklmn_2]
	xor r15d, r15d
	mov dword ptr [rbp - 44], 0
	jmp .Lfcf59
.Lfcf28:
	mov eax, 1
	jmp .Lfd385
.Lfcf32:
	add r15d, 6
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfcf40:
	lea rax, [rip + aAgvsbg8]
	movzx r13d, byte ptr [r14 + rax]
	inc r14
	cmp r14, 8
	je .Lfcfe3
.Lfcf59:
	movsx esi, r13b
	mov edx, 65
	mov rdi, rbx
	call qword ptr [rip + memchr_ptr]
	cmp r13b, 61
	ja .Lfcf85
	movzx ecx, r13b
	movabs rdx, 2305843013508670976
	bt rdx, rcx
	jb .Lfcf40
.Lfcf85:
	mov esi, dword ptr [rbp - 44]
	mov rdx, rax
	mov eax, 3
	test rdx, rdx
	je .Lfd385
	mov rcx, rdx
	mov edx, r12d
	sub ecx, ebx
	shl edx, 6
	mov r12d, ecx
	or r12d, edx
	cmp r15d, 2
	jl .Lfcf32
	cmp esi, 299
	jg .Lfd385
	add r15d, -2
	movsxd rcx, esi
	inc esi
	shrx eax, r12d, r15d
	mov dword ptr [rbp - 44], esi
	mov byte ptr [rbp + rcx - 432], al
	jmp .Lfcf40
.Lfcfd9:
	mov eax, 2
	jmp .Lfd385
.Lfcfe3:
	cmp dword ptr [rbp - 44], 5
	mov eax, 3
	jne .Lfd385
	mov ecx, 1819043176
	movzx edx, byte ptr [rbp - 428]
	xor ecx, dword ptr [rbp - 432]
	xor edx, 111
	or edx, ecx
	jne .Lfd385
	movabs rcx, 15841086863198049
	mov qword ptr [rbp - 1088], rcx
	xor ecx, ecx
	test cl, cl
	jne .Lfd385
	vmovdqa xmm2, xmmword ptr [rip + integrity_block_ab9380]
	vmovdqa xmm1, xmmword ptr [rip + integrity_block_ab5930]
	lea r14, [rbp - 1264]
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rbp - 96]
	mov rdi, r14
	vmovdqa xmmword ptr [rbp - 80], xmm0
	vmovdqa xmmword ptr [rbp - 96], xmm2
	vmovdqa xmmword ptr [rbp - 128], xmm1
	call aes_set_decrypt_key
	lea rbx, [rbp - 128]
	lea rsi, [rbp - 80]
	mov ecx, 16
	mov rdi, r14
	mov rdx, rbx
	call aes_cbc_decrypt
	mov rax, -32
	lea rcx, [rip + a00112233445566]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfd090:
	movsx edx, byte ptr [rax + rcx + 32]
	lea esi, [rdx + 268435408]
	or edx, 32
	add edx, 268435369
	cmp rax, -12
	cmovb edx, esi
	movsx esi, byte ptr [rax + rcx + 33]
	shl edx, 4
	mov r8d, esi
	lea edi, [rsi - 48]
	or r8d, 32
	add r8d, -87
	cmp esi, 58
	movzx esi, byte ptr [rbx]
	cmovl r8d, edi
	or r8d, edx
	cmp r8d, esi
	jne .Lfd379
	inc rbx
	add rax, 2
	jne .Lfd090
	vmovaps xmm0, xmmword ptr [rip + integrity_block_ab88d0]
	vmovdqa ymm1, ymmword ptr [rip + integrity_block_34804e0]
	vmovdqa ymm2, ymmword ptr [rip + integrity_block_ae9140]
	lea rbx, [rbp - 1264]
	lea rsi, [rbp - 96]
	mov rdi, rbx
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmmword ptr [rip + integrity_block_ab9380]
	vpshufb ymm3, ymm1, ymm2
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovdqa ymm0, ymmword ptr [rip + integrity_block_34804c0]
	vpshufb ymm2, ymm0, ymm2
	vpblendd ymm2, ymm2, ymm3, 204
	vmovdqa ymm3, ymmword ptr [rip + integrity_block_ae9360]
	vpermq ymm2, ymm2, 216
	vpshufb ymm1, ymm1, ymm3
	vpshufb ymm0, ymm0, ymm3
	vpblendd ymm0, ymm0, ymm1, 204
	vmovdqa ymm1, ymmword ptr [rip + integrity_block_aea560]
	vpermq ymm0, ymm0, 216
	vpaddb ymm4, ymm0, ymmword ptr [rip + integrity_block_aeb4c0]
	vpcmpgtb ymm3, ymm2, ymm1
	vpand ymm3, ymm3, ymmword ptr [rip + integrity_block_aeab20]
	vpcmpgtb ymm1, ymm0, ymm1
	vpor ymm0, ymm0, ymmword ptr [rip + block_aec0e0]
	vpaddb ymm0, ymm0, ymmword ptr [rip + integrity_block_aea020]
	vpaddb ymm2, ymm2, ymm3
	vpsllw ymm2, ymm2, 4
	vpand ymm2, ymm2, ymmword ptr [rip + integrity_block_aebe20]
	vpblendvb ymm0, ymm4, ymm0, ymm1
	vpor ymm0, ymm0, ymm2
	vmovdqu ymmword ptr [rbp - 128], ymm0
	vzeroupper
	call aes_set_decrypt_key
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 128]
	mov ecx, 32
	mov rdi, rbx
	call aes_cbc_decrypt
	xor eax, eax
	lea rcx, [rip + a6bc1bee22e409f]
.Lfd1ca:
	movsx edx, byte ptr [rcx + 2*rax]
	mov edi, edx
	lea esi, [rdx + 268435408]
	or edi, 32
	add edi, 268435369
	cmp edx, 58
	movsx edx, byte ptr [rcx + 2*rax + 1]
	cmovl edi, esi
	shl edi, 4
	mov r8d, edx
	lea esi, [rdx - 48]
	or r8d, 32
	add r8d, -87
	cmp edx, 58
	cmovl r8d, esi
	movzx esi, byte ptr [rbp + rax - 128]
	or r8d, edi
	cmp r8d, esi
	jne .Lfd380
	inc rax
	cmp rax, 32
	jne .Lfd1ca
	call load_airport_rsa_key
	mov ecx, eax
	mov eax, 6
	test ecx, ecx
	jne .Lfd385
	cmp dword ptr [rip + is_airport_key_loaded], 0
	je .Lfd2ab
	vmovdqu ymm1, ymmword ptr [rip + integrity_block_aebbe0]
	vpcmpeqd ymm0, ymm0, ymm0
	lea rdi, [rbp - 688]
	lea rsi, [rbp - 1520]
	mov word ptr [rbp - 688], 256
	vmovdqu ymmword ptr [rbp - 526], ymm0
	vmovdqu ymmword ptr [rbp - 686], ymm0
	vmovdqu ymmword ptr [rbp - 654], ymm0
	vmovdqu ymmword ptr [rbp - 622], ymm0
	vmovdqu ymmword ptr [rbp - 590], ymm0
	vmovdqu ymmword ptr [rbp - 558], ymm0
	vmovdqu ymmword ptr [rbp - 497], ymm0
	mov byte ptr [rbp - 465], 0
	vmovdqu ymmword ptr [rbp - 464], ymm1
	vzeroupper
	call rsa_private_operation
.Lfd2ab:
	lea rbx, [rbp - 1088]
	lea rdi, [rbp - 1520]
	mov esi, 256
	mov rdx, rbx
	call base64_encode
	lea rsi, [rip + a2phetjoilaawoz]
	mov edx, 343
	mov rdi, rbx
	call qword ptr [rip + memcmp_ptr]
	mov ecx, eax
	mov eax, 7
	test ecx, ecx
	jne .Lfd385
	lea rdi, [rip + aSbvgnnbjpu9nmw]
	lea rsi, [rbp - 432]
	mov edx, 300
	call base64_decode
	mov ecx, eax
	mov eax, 8
	cmp ecx, 256
	jne .Lfd385
	lea rdi, [rbp - 432]
	lea rsi, [rbp - 688]
	mov edx, 32
	call rsa_oaep_decrypt
	mov ecx, eax
	mov eax, 9
	cmp ecx, 16
	jne .Lfd385
	vmovdqa xmm0, xmmword ptr [rbp - 688]
	vpxor xmm0, xmm0, xmmword ptr [rip + integrity_block_ab9190]
	vptest xmm0, xmm0
	jne .Lfd385
	xor byte ptr [rbp - 332], 1
	lea rdi, [rbp - 432]
	lea rsi, [rbp - 688]
	mov edx, 32
	call rsa_oaep_decrypt
	xor ecx, ecx
	test eax, eax
	mov eax, 10
	cmovs eax, ecx
	jmp .Lfd385
.Lfd379:
	mov eax, 4
	jmp .Lfd385
.Lfd380:
	mov eax, 5
.Lfd385:
	add rsp, 1480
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
	.size test_airplay_crypto, . - test_airplay_crypto
.endif
