// The exact code of modhost/textures.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Releases the current icon picture, flushing its memory when it is no longer in use.
.ifndef FROM_C_release_icon_picture
	.section .text.release_icon_picture,"ax",@progbits
	.globl release_icon_picture
	.type release_icon_picture,@function
release_icon_picture:
	cmp qword ptr [rip + long_1fb080], 0
	je .Lcf3
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call get_texture_lookup_function
	test rax, rax
	je .Lc64
	mov rcx, qword ptr [rip + block_1fb018]
	xor edi, edi
	test rcx, rcx
	je .Lc66
	mov esi, dword ptr [rip + data_1fb020]
	test esi, esi
	je .Lc66
	mov rdi, rcx
	call rax
	test rax, rax
	je .Lce4
	mov rdi, rax
	mov esi, 512
	call resolve_game_picture_handle
	mov rdi, rax
	cmp rdi, qword ptr [rip + long_1fb080]
	jne .Lcef
	jmp .Lc73
.Lc64:
	xor edi, edi
.Lc66:
	cmp rdi, qword ptr [rip + long_1fb080]
	.byte 0x0f,0x85,0x7c,0x00,0x00,0x00
.Lc73:
	mov rsi, qword ptr [rip + long_1fb048]
	mov edx, 16
	call memcmp
	test eax, eax
	jne .Lcef
	mov rdi, qword ptr [rip + long_1fb080]
	mov rsi, qword ptr [rip + long_1fb050]
	mov edx, 262144
	call memcpy_import
	mov r14, qword ptr [rip + long_1fb080]
	mov rbx, r14
	and rbx, -64
	add r14, 262144
	jmp .Lcc4
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lcc0:
	add rbx, 64
.Lcc4:
	cmp rbx, r14
	jae .Lcdf
	clflush byte ptr [rbx]
	mov rax, qword ptr [rip + long_1fbc98]
	test rax, rax
	je .Lcc0
	mov rdi, rbx
	call rax
	jmp .Lcc0
.Lcdf:
	mfence
	jmp .Lcef
.Lce4:
	xor edi, edi
	cmp rdi, qword ptr [rip + long_1fb080]
	je .Lc73
.Lcef:
	pop rbx
	pop r14
	pop rbp
.Lcf3:
	mov qword ptr [rip + long_1fb080], 0
	mov byte ptr [rip + byte_1fb061], 0
	mov rdi, qword ptr [rip + block_1fb018]
	mov esi, dword ptr [rip + data_1fb020]
	xor edx, edx
	jmp set_blur_page_lost
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size release_icon_picture, . - release_icon_picture
.endif

// Unsure: looks up data of a picture handle with a type flag and returns 0 when it does not match.
.ifndef FROM_C_resolve_game_picture_handle
	.section .text.resolve_game_picture_handle,"ax",@progbits
	.globl resolve_game_picture_handle
	.type resolve_game_picture_handle,@function
resolve_game_picture_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, esi
	mov rbx, rdi
	lea rsi, [rdi + 56]
	lea rdi, [rbp - 32]
	mov edx, 2
	call memcpy_import
	movzx eax, word ptr [rbp - 32]
	cmp eax, r14d
	jne .Lf1a
	lea rsi, [rbx + 58]
	lea rdi, [rbp - 32]
	mov edx, 2
	call memcpy_import
	movzx eax, word ptr [rbp - 32]
	cmp eax, r14d
	jne .Lf1a
	lea rsi, [rbx + 62]
	lea rdi, [rbp - 32]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 32], 1
	jne .Lf1a
	lea rsi, [rbx + 63]
	lea rdi, [rbp - 32]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 32], 98
	jne .Lf1a
	lea rsi, [rbx + 84]
	lea rdi, [rbp - 32]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 32]
	mov ecx, r14d
	imul ecx, r14d
	mov r15d, 4096
	cmp r14d, 128
	jb .Led6
	mov edx, r14d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lec0:
	shr edx
	mov esi, edx
	imul esi, edx
	add r15d, esi
	cmp r14d, 255
	mov r14d, edx
	ja .Lec0
.Led6:
	cmp eax, ecx
	jne .Lef5
	add rbx, 24
	lea rdi, [rbp - 32]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 32]
	jmp .Lf1c
.Lef5:
	add ecx, r15d
	cmp eax, ecx
	jne .Lf1a
	add rbx, 24
	lea rdi, [rbp - 32]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov eax, r15d
	add rax, qword ptr [rbp - 32]
	jmp .Lf1c
.Lf1a:
	xor eax, eax
.Lf1c:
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
	.size resolve_game_picture_handle, . - resolve_game_picture_handle
.endif

// Unsure: unpacks a 64-byte block of words byte-swapped, part of a picture block decoder.
.ifndef FROM_C_decode_bc7_like_block
	.section .text.decode_bc7_like_block,"ax",@progbits
	.globl decode_bc7_like_block
	.type decode_bc7_like_block,@function
decode_bc7_like_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 360
	mov qword ptr [rbp - 104], rdx
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L15c0:
	mov ecx, dword ptr [rdi + rax]
	mov edx, ecx
	shr edx, 16
	movzx edx, dl
	movzx ebx, ch
	movzx r8d, cl
	shr ecx, 24
	mov dword ptr [rbp + 4*rax - 400], edx
	mov dword ptr [rbp + 4*rax - 396], ebx
	mov dword ptr [rbp + 4*rax - 392], r8d
	mov dword ptr [rbp + 4*rax - 388], ecx
	add rax, 4
	cmp rax, 64
	jne .L15c0
	xor edx, edx
	mov ebx, 4294967295
	lea rdi, [rbp - 388]
	xor ecx, ecx
	xor r9d, r9d
	xor r10d, r10d
	jmp .L1644
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1620:
	mov r11d, r10d
	mov eax, r9d
	mov ebx, dword ptr [rbp - 44]
.L1629:
	inc rdx
	add rdi, 16
	mov r9d, eax
	mov r10d, r11d
	cmp rdx, 16
	mov rcx, qword ptr [rbp - 64]
	je .L16e5
.L1644:
	test cl, 1
	mov al, 1
	jne .L165c
	mov rax, rdx
	shl rax, 4
	cmp dword ptr [rbp + rax - 388], esi
	setl al
.L165c:
	mov qword ptr [rbp - 64], rax
	mov rax, rdx
	shl rax, 4
	lea r14, [rax + rbp]
	add r14, -400
	mov r15d, dword ptr [rbp + rax - 388]
	mov r12, rdi
	mov r13, rdx
	mov dword ptr [rbp - 44], ebx
	mov eax, r9d
	mov r11d, r10d
	jmp .L169d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1690:
	inc r13
	add r12, 16
	cmp r13, 16
	je .L1629
.L169d:
	cmp r15d, esi
	jl .L1620
	cmp dword ptr [r12], esi
	jl .L1690
	mov ecx, dword ptr [r14]
	mov r8d, dword ptr [r14 + 4]
	sub ecx, dword ptr [r12 - 12]
	imul ecx, ecx
	sub r8d, dword ptr [r12 - 8]
	imul r8d, r8d
	add r8d, ecx
	mov ecx, dword ptr [r14 + 8]
	sub ecx, dword ptr [r12 - 4]
	imul ecx, ecx
	add ecx, r8d
	cmp ecx, ebx
	cmovg r11d, edx
	cmovg eax, r13d
	cmovg ebx, ecx
	jmp .L1690
.L16e5:
	movsxd rdx, r11d
	shl rdx, 4
	mov edi, dword ptr [rbp + rdx - 400]
	mov r8d, dword ptr [rbp + rdx - 396]
	mov r9d, edi
	shl r9d, 5
	sub r9d, edi
	mov edi, r9d
	add edi, 127
	movsxd rdi, edi
	imul rdi, rdi, -2139062143
	shr rdi, 32
	add edi, r9d
	add edi, 127
	mov r9d, edi
	shr r9d, 31
	shr edi, 7
	add edi, r9d
	shl edi, 11
	mov r9d, r8d
	shl r9d, 6
	sub r9d, r8d
	mov r8d, r9d
	add r8d, 127
	movsxd r8, r8d
	imul r8, r8, -2139062143
	shr r8, 32
	add r8d, r9d
	add r8d, 127
	mov r9d, r8d
	shr r9d, 31
	sar r8d, 7
	add r8d, r9d
	shl r8d, 5
	or r8d, edi
	mov edx, dword ptr [rbp + rdx - 392]
	mov edi, edx
	shl edi, 5
	sub edi, edx
	mov edx, edi
	add edx, 127
	movsxd rdx, edx
	imul rdx, rdx, -2139062143
	shr rdx, 32
	add edi, edx
	add edi, 127
	mov edx, edi
	shr edx, 31
	sar edi, 7
	add edi, edx
	or edi, r8d
	cdqe
	shl rax, 4
	mov edx, dword ptr [rbp + rax - 400]
	mov r9d, dword ptr [rbp + rax - 396]
	mov r8d, edx
	shl r8d, 5
	sub r8d, edx
	mov edx, r8d
	add edx, 127
	movsxd rdx, edx
	imul rdx, rdx, -2139062143
	shr rdx, 32
	add r8d, edx
	add r8d, 127
	mov edx, r8d
	shr edx, 31
	shr r8d, 7
	add r8d, edx
	shl r8d, 11
	mov edx, r9d
	shl edx, 6
	sub edx, r9d
	mov r9d, edx
	add r9d, 127
	movsxd r9, r9d
	imul r9, r9, -2139062143
	shr r9, 32
	add edx, r9d
	add edx, 127
	mov r9d, edx
	shr r9d, 31
	sar edx, 7
	add edx, r9d
	shl edx, 5
	or edx, r8d
	mov eax, dword ptr [rbp + rax - 392]
	mov r8d, eax
	shl r8d, 5
	sub r8d, eax
	mov eax, r8d
	add eax, 127
	cdqe
	imul rax, rax, -2139062143
	shr rax, 32
	add eax, r8d
	add eax, 127
	mov r8d, eax
	shr r8d, 31
	sar eax, 7
	add eax, r8d
	or eax, edx
	cmp edi, eax
	setge dl
	xor cl, dl
	mov r8d, eax
	cmovne r8d, edi
	cmove eax, edi
	mov ecx, r8d
	sar ecx, 11
	mov edx, ecx
	shl edx, 8
	sub edx, ecx
	movsxd r11, edx
	imul rcx, r11, -2078209981
	shr rcx, 32
	add r11d, ecx
	mov ecx, r11d
	shr ecx, 31
	sar r11d, 4
	add r11d, ecx
	mov ecx, r8d
	shr ecx, 5
	and ecx, 63
	mov edx, ecx
	shl edx, 8
	sub edx, ecx
	movzx ecx, dx
	imul r14d, ecx, 16645
	shr r14d, 20
	mov ecx, r8d
	and ecx, 31
	mov edx, ecx
	shl edx, 8
	sub edx, ecx
	movzx ecx, dx
	imul r12d, ecx, 8457
	shr r12d, 18
	mov ecx, eax
	sar ecx, 11
	mov edx, ecx
	shl edx, 8
	sub edx, ecx
	movsxd rdi, edx
	imul rcx, rdi, -2078209981
	shr rcx, 32
	add edi, ecx
	mov ecx, edi
	shr ecx, 31
	sar edi, 4
	add edi, ecx
	mov ecx, eax
	shr ecx, 5
	and ecx, 63
	mov edx, ecx
	shl edx, 8
	sub edx, ecx
	movzx ecx, dx
	imul r9d, ecx, 16645
	shr r9d, 20
	mov ecx, eax
	and ecx, 31
	mov edx, ecx
	shl edx, 8
	sub edx, ecx
	movzx ecx, dx
	imul edx, ecx, 8457
	shr edx, 18
	mov dword ptr [rbp - 64], eax
	mov dword ptr [rbp - 44], r8d
	cmp r8d, eax
	jle .L1974
	lea ecx, [rdi + 2*r11]
	movsxd rcx, ecx
	imul rax, rcx, 1431655765
	shr rax, 32
	sub eax, ecx
	mov ecx, eax
	shr ecx, 31
	sar eax
	add eax, ecx
	mov qword ptr [rbp - 88], rax
	lea ecx, [r9 + 2*r14]
	imul eax, ecx, 21846
	shr eax, 16
	mov dword ptr [rbp - 52], eax
	lea ecx, [rdx + 2*r12]
	imul eax, ecx, 21846
	shr eax, 16
	jmp .L1996
.L1974:
	lea ecx, [rdi + r11]
	mov eax, ecx
	shr eax, 31
	add eax, ecx
	sar eax
	neg eax
	mov qword ptr [rbp - 88], rax
	lea eax, [r9 + r14]
	shr eax
	mov dword ptr [rbp - 52], eax
	lea eax, [rdx + r12]
	shr eax
.L1996:
	mov dword ptr [rbp - 48], eax
	mov qword ptr [rbp - 128], r9
	lea ecx, [r14 + 2*r9]
	imul eax, ecx, 21846
	shr eax, 16
	mov dword ptr [rbp - 72], eax
	mov qword ptr [rbp - 136], rdi
	lea ecx, [r11 + 2*rdi]
	movsxd rcx, ecx
	imul rax, rcx, 1431655765
	shr rax, 32
	sub eax, ecx
	mov ecx, eax
	shr ecx, 31
	sar eax
	add eax, ecx
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 120], rdx
	lea ecx, [r12 + 2*rdx]
	imul eax, ecx, 21846
	shr eax, 16
	mov dword ptr [rbp - 68], eax
	xor ecx, ecx
	xor r8d, r8d
	mov qword ptr [rbp - 96], r11
	jmp .L1a14
.L19f4:
	mov r11, qword ptr [rbp - 96]
	mov r14, r15
	mov r12, rbx
	.byte 0x66,0x90
.L1a00:
	shl r9d, cl
	or r8d, r9d
	add rcx, 2
	cmp rcx, 32
	je .L1b55
.L1a14:
	mov edx, dword ptr [rbp + 8*rcx - 388]
	mov r9d, 3
	cmp edx, esi
	jl .L1a00
	mov edi, dword ptr [rbp + 8*rcx - 400]
	mov eax, dword ptr [rbp + 8*rcx - 396]
	mov r9d, edi
	sub r9d, r11d
	imul r9d, r9d
	mov r10d, eax
	mov r15, r14
	sub r10d, r14d
	imul r10d, r10d
	add r10d, r9d
	mov r13d, dword ptr [rbp + 8*rcx - 392]
	mov r9d, r13d
	mov rbx, r12
	sub r9d, r12d
	imul r9d, r9d
	add r9d, r10d
	xor r12d, r12d
	cmp r9d, 1073741824
	setae r12b
	mov r10d, 1073741824
	cmovge r9d, r10d
	mov r10, qword ptr [rbp - 88]
	add r10d, edi
	sub edi, dword ptr [rbp - 136]
	imul edi, edi
	mov r11d, eax
	sub r11d, dword ptr [rbp - 128]
	imul r11d, r11d
	add r11d, edi
	mov r14d, r13d
	sub r14d, dword ptr [rbp - 120]
	imul r14d, r14d
	add r14d, r11d
	cmp r14d, r9d
	cmovge r14d, r9d
	lea edi, [r12 + 2*r12]
	mov r9d, 1
	cmovb edi, r9d
	imul r10d, r10d
	sub eax, dword ptr [rbp - 52]
	imul eax, eax
	add eax, r10d
	sub r13d, dword ptr [rbp - 48]
	imul r13d, r13d
	add r13d, eax
	cmp r13d, r14d
	mov eax, 2
	cmovb edi, eax
	cmovge r13d, r14d
	mov r9d, edi
	mov eax, dword ptr [rbp - 44]
	cmp eax, dword ptr [rbp - 64]
	mov eax, 3
	cmovg r9d, eax
	jle .L19f4
	cmp edx, esi
	mov r11, qword ptr [rbp - 96]
	mov r14, r15
	mov r12, rbx
	jl .L1a00
	mov eax, dword ptr [rbp + 8*rcx - 400]
	add eax, dword ptr [rbp - 112]
	imul eax, eax
	mov edx, dword ptr [rbp + 8*rcx - 396]
	sub edx, dword ptr [rbp - 72]
	mov r10d, dword ptr [rbp + 8*rcx - 392]
	sub r10d, dword ptr [rbp - 68]
	imul edx, edx
	add edx, eax
	imul r10d, r10d
	add r10d, edx
	mov r9d, 3
	cmp r10d, r13d
	jb .L1a00
	mov r9d, edi
	jmp .L1a00
.L1b55:
	mov dword ptr [rbp - 76], r8d
	mov eax, dword ptr [rbp - 44]
	mov word ptr [rbp - 56], ax
	mov eax, dword ptr [rbp - 64]
	mov word ptr [rbp - 54], ax
	lea rsi, [rbp - 56]
	mov edx, 4
	mov rbx, qword ptr [rbp - 104]
	mov rdi, rbx
	call memcpy_import
	add rbx, 4
	lea rsi, [rbp - 76]
	mov edx, 4
	mov rdi, rbx
	call memcpy_import
	add rsp, 360
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size decode_bc7_like_block, . - decode_bc7_like_block
.endif

// Expands two 565 colors into a palette and writes the 16 pixels of a color block.
.ifndef FROM_C_decode_bc1_color_block
	.section .text.decode_bc1_color_block,"ax",@progbits
	.globl decode_bc1_color_block
	.type decode_bc1_color_block,@function
decode_bc1_color_block:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rbx, rsi
	mov r14, rdi
	lea rdi, [rbp - 40]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	add r14, 4
	lea rdi, [rbp - 36]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	mov eax, dword ptr [rbp - 40]
	movd xmm4, eax
	movdqa xmm0, xmm4
	psrlw xmm0, 11
	movdqa xmm1, xmm0
	psllw xmm1, 8
	psubw xmm1, xmm0
	movdqa xmm3, xmmword ptr [rip + textures_block_16c090]
	movdqa xmm0, xmm1
	pmulhuw xmm0, xmm3
	psubw xmm1, xmm0
	psrlw xmm1, 1
	paddw xmm1, xmm0
	psrlw xmm1, 4
	movdqa xmm0, xmm4
	psrlw xmm0, 5
	pand xmm0, xmmword ptr [rip + textures_block_16b1b0]
	movdqa xmm2, xmm0
	psllw xmm2, 8
	psubw xmm2, xmm0
	movdqa xmm0, xmmword ptr [rip + textures_block_16b1c0]
	pmulhuw xmm0, xmm2
	psubw xmm2, xmm0
	psrlw xmm2, 1
	paddw xmm2, xmm0
	psrlw xmm2, 5
	pshuflw xmm5, xmm2, 212
	pand xmm4, xmmword ptr [rip + textures_block_16c310]
	movdqa xmm0, xmm4
	psllw xmm0, 8
	psubw xmm0, xmm4
	pmulhuw xmm3, xmm0
	psubw xmm0, xmm3
	psrlw xmm0, 1
	paddw xmm0, xmm3
	psrlw xmm0, 4
	mov ecx, eax
	shr ecx, 16
	pslld xmm5, 8
	movdqa xmm3, xmm0
	punpcklwd xmm3, xmm1
	por xmm3, xmm5
	por xmm3, xmmword ptr [rip + block_16c140]
	movq qword ptr [rbp - 32], xmm3
	cmp ax, cx
	jbe .L1d60
	movd ecx, xmm1
	pextrw edx, xmm1, 1
	lea eax, [rdx + 2*rcx]
	movzx eax, ax
	imul r8d, eax, 21846
	pextrw esi, xmm2, 1
	movd edi, xmm2
	lea eax, [rsi + 2*rdi]
	movzx eax, ax
	imul r9d, eax, 21846
	and r8d, 536805376
	shr r9d, 8
	and r9d, 8388352
	movd r10d, xmm0
	pextrw r11d, xmm0, 1
	lea eax, [r11 + 2*r10]
	movzx eax, ax
	imul eax, eax, 21846
	shr eax, 16
	or eax, r8d
	or eax, r9d
	lea ecx, [rcx + 2*rdx]
	movzx ecx, cx
	imul edx, ecx, 21846
	lea ecx, [rdi + 2*rsi]
	movzx ecx, cx
	imul esi, ecx, 21846
	and edx, 16711680
	shr esi, 8
	and esi, 8388352
	lea ecx, [r10 + 2*r11]
	movzx ecx, cx
	imul ecx, ecx, 21846
	shr ecx, 16
	or ecx, edx
	or ecx, esi
	or ecx, 4278190080
	jmp .L1db0
.L1d60:
	movdqa xmm3, xmm1
	psrld xmm3, 16
	paddw xmm3, xmm1
	movd ecx, xmm3
	movdqa xmm1, xmm2
	psrld xmm1, 16
	paddw xmm1, xmm2
	movd edx, xmm1
	shl ecx, 15
	and ecx, 2147418112
	shl edx, 7
	and edx, 8388352
	movdqa xmm1, xmm0
	psrld xmm1, 16
	paddw xmm1, xmm0
	movd eax, xmm1
	movzx eax, ax
	shr eax
	or eax, ecx
	or eax, edx
	xor ecx, ecx
.L1db0:
	or eax, 4278190080
	mov dword ptr [rbp - 24], eax
	mov dword ptr [rbp - 20], ecx
	mov eax, dword ptr [rbp - 36]
	mov ecx, eax
	and ecx, 3
	mov ecx, dword ptr [rbp + 4*rcx - 32]
	mov dword ptr [rbx], ecx
	mov ecx, eax
	and ecx, 12
	mov ecx, dword ptr [rbp + rcx - 32]
	mov dword ptr [rbx + 4], ecx
	mov ecx, eax
	shr ecx, 2
	and ecx, 12
	mov ecx, dword ptr [rbp + rcx - 32]
	mov dword ptr [rbx + 8], ecx
	mov ecx, eax
	shr ecx, 4
	and ecx, 12
	mov ecx, dword ptr [rbp + rcx - 32]
	mov dword ptr [rbx + 12], ecx
	mov ecx, eax
	shr ecx, 6
	and ecx, 12
	mov ecx, dword ptr [rbp + rcx - 32]
	mov dword ptr [rbx + 16], ecx
	mov ecx, eax
	shr ecx, 8
	and ecx, 12
	mov ecx, dword ptr [rbp + rcx - 32]
	mov dword ptr [rbx + 20], ecx
	mov ecx, eax
	shr ecx, 10
	and ecx, 12
	mov ecx, dword ptr [rbp + rcx - 32]
	mov dword ptr [rbx + 24], ecx
	mov ecx, eax
	shr ecx, 12
	and ecx, 12
	mov ecx, dword ptr [rbp + rcx - 32]
	mov dword ptr [rbx + 28], ecx
	mov ecx, eax
	shr ecx, 14
	and ecx, 12
	mov ecx, dword ptr [rbp + rcx - 32]
	mov dword ptr [rbx + 32], ecx
	mov ecx, eax
	shr ecx, 16
	and ecx, 12
	mov ecx, dword ptr [rbp + rcx - 32]
	mov dword ptr [rbx + 36], ecx
	mov ecx, eax
	shr ecx, 18
	and ecx, 12
	mov ecx, dword ptr [rbp + rcx - 32]
	mov dword ptr [rbx + 40], ecx
	mov ecx, eax
	shr ecx, 20
	and ecx, 12
	mov ecx, dword ptr [rbp + rcx - 32]
	mov dword ptr [rbx + 44], ecx
	mov ecx, eax
	shr ecx, 22
	and ecx, 12
	mov ecx, dword ptr [rbp + rcx - 32]
	mov dword ptr [rbx + 48], ecx
	mov ecx, eax
	shr ecx, 24
	and ecx, 12
	mov ecx, dword ptr [rbp + rcx - 32]
	mov dword ptr [rbx + 52], ecx
	mov ecx, eax
	shr ecx, 26
	and ecx, 12
	mov ecx, dword ptr [rbp + rcx - 32]
	mov dword ptr [rbx + 56], ecx
	shr eax, 30
	mov eax, dword ptr [rbp + 4*rax - 32]
	mov dword ptr [rbx + 60], eax
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size decode_bc1_color_block, . - decode_bc1_color_block
.endif

// Unsure: large SIMD routine that compresses one 4x4 pixel block into a packed format.
.ifndef FROM_C_encode_bc_texture_block
	.section .text.encode_bc_texture_block,"ax",@progbits
	.globl encode_bc_texture_block
	.type encode_bc_texture_block,@function
encode_bc_texture_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -64
	sub rsp, 960
	mov rbx, rsi
	mov r14, rdi
	lea rdi, [rsp + 832]
	mov edx, 64
	mov rsi, r14
	call memcpy_import
	movdqa xmm0, xmmword ptr [rsp + 832]
	movdqa xmm11, xmmword ptr [rsp + 848]
	movdqa xmm13, xmmword ptr [rsp + 864]
	movdqa xmm8, xmmword ptr [rsp + 880]
	movdqa xmmword ptr [rsp + 128], xmm0
	movdqa xmm2, xmm13
	movdqa xmm14, xmm11
	movdqa xmm3, xmm8
	psrld xmm3, 16
	movdqa xmm4, xmm13
	psrld xmm4, 16
	movdqa xmm7, xmm11
	psrld xmm7, 16
	movdqa xmm9, xmm0
	psrld xmm9, 16
	movdqa xmm15, xmmword ptr [rip + block_16c1d0]
	pand xmm9, xmm15
	pand xmm7, xmm15
	pand xmm4, xmm15
	pand xmm3, xmm15
	movdqa xmm10, xmm8
	psrld xmm10, 8
	movdqa xmm5, xmm13
	psrld xmm5, 8
	movdqa xmm1, xmm11
	psrld xmm1, 8
	movdqa xmm12, xmm0
	psrld xmm12, 8
	pand xmm12, xmm15
	pand xmm1, xmm15
	pand xmm5, xmm15
	pand xmm10, xmm15
	pand xmm0, xmm15
	movdqa xmmword ptr [rsp + 144], xmm0
	pand xmm11, xmm15
	pand xmm13, xmm15
	movdqa xmm6, xmm8
	pand xmm8, xmm15
	movdqa xmm0, xmmword ptr [rsp + 128]
	psrld xmm0, 24
	psrld xmm2, 24
	psrld xmm14, 24
	psrld xmm6, 24
	cvtdq2ps xmm15, xmm6
	cvtdq2ps xmm14, xmm14
	cvtdq2ps xmm6, xmm2
	cvtdq2ps xmm2, xmm0
	movaps xmmword ptr [rsp + 128], xmm2
	movaps xmmword ptr [rsp + 192], xmm6
	minps xmm2, xmm6
	movaps xmmword ptr [rsp + 240], xmm14
	movaps xmm6, xmm14
	movaps xmmword ptr [rsp + 176], xmm15
	minps xmm6, xmm15
	movaps xmm14, xmm6
	minps xmm14, xmm2
	cmpunordps xmm2, xmm2
	andps xmm6, xmm2
	andnps xmm2, xmm14
	orps xmm2, xmm6
	pshufd xmm6, xmm2, 238
	movdqa xmm14, xmm6
	minps xmm6, xmm2
	cmpunordps xmm2, xmm2
	pand xmm14, xmm2
	andnps xmm2, xmm6
	orps xmm2, xmm14
	pshufd xmm6, xmm2, 85
	minss xmm2, xmm6
	mov eax, dword ptr [r14 + 32]
	cvtdq2ps xmm6, xmm3
	cvtdq2ps xmm3, xmm4
	movaps xmmword ptr [rsp + 320], xmm3
	cvtdq2ps xmm15, xmm7
	cvtdq2ps xmm9, xmm9
	cvtdq2ps xmm10, xmm10
	cvtdq2ps xmm7, xmm5
	cvtdq2ps xmm5, xmm1
	cvtdq2ps xmm0, xmm12
	cvtdq2ps xmm3, xmm8
	cvtdq2ps xmm13, xmm13
	ucomiss xmm2, dword ptr [rip + int_16c898]
	cvtdq2ps xmm4, xmm11
	cvtdq2ps xmm14, xmmword ptr [rsp + 144]
	movdqu xmm8, xmmword ptr [r14]
	movdqu xmm1, xmmword ptr [r14 + 16]
	movdqa xmmword ptr [rsp + 400], xmm1
	jae .L255d
	movdqa xmmword ptr [rsp + 304], xmm8
	movaps xmm1, xmmword ptr [rip + block_16c3c0]
	movaps xmmword ptr [rsp + 256], xmm10
	movaps xmm10, xmmword ptr [rsp + 128]
	maxps xmm10, xmm1
	movaps xmm8, xmmword ptr [rsp + 176]
	maxps xmm8, xmm1
	movaps xmmword ptr [rsp + 144], xmm4
	movaps xmm4, xmm7
	movaps xmm7, xmmword ptr [rsp + 192]
	maxps xmm7, xmm1
	movaps xmm11, xmm9
	movaps xmm9, xmm6
	movaps xmm6, xmmword ptr [rsp + 240]
	maxps xmm6, xmm1
	movaps xmm1, xmmword ptr [rip + block_16b760]
	movaps xmm12, xmm5
	movaps xmm5, xmm1
	divps xmm5, xmm6
	movaps xmm6, xmm1
	divps xmm6, xmm7
	movaps xmm7, xmm1
	divps xmm7, xmm8
	movaps xmm8, xmm1
	divps xmm8, xmm10
	mulps xmm11, xmm8
	mulps xmm0, xmm8
	mulps xmm14, xmm8
	mulps xmm9, xmm7
	movaps xmm8, xmmword ptr [rsp + 256]
	mulps xmm8, xmm7
	mulps xmm3, xmm7
	movaps xmm7, xmmword ptr [rsp + 320]
	mulps xmm7, xmm6
	mulps xmm15, xmm5
	minps xmm15, xmm1
	movaps xmmword ptr [rsp + 384], xmm15
	minps xmm7, xmm1
	minps xmm9, xmm1
	movaps xmmword ptr [rsp + 272], xmm9
	minps xmm11, xmm1
	mulps xmm4, xmm6
	mulps xmm12, xmm5
	minps xmm12, xmm1
	movaps xmmword ptr [rsp + 336], xmm12
	minps xmm4, xmm1
	movaps xmmword ptr [rsp + 352], xmm4
	minps xmm8, xmm1
	movaps xmm4, xmm8
	minps xmm0, xmm1
	movaps xmmword ptr [rsp + 368], xmm0
	mulps xmm13, xmm6
	movaps xmm10, xmmword ptr [rsp + 144]
	mulps xmm10, xmm5
	minps xmm10, xmm1
	minps xmm13, xmm1
	movaps xmmword ptr [rsp + 288], xmm13
	minps xmm3, xmm1
	movaps xmmword ptr [rsp + 160], xmm3
	minps xmm14, xmm1
	movaps xmmword ptr [rsp + 224], xmm14
	movaps xmm3, xmmword ptr [rsp + 128]
	movaps xmm5, xmm3
	movaps xmm12, xmmword ptr [rsp + 192]
	addps xmm5, xmm12
	movaps xmm1, xmmword ptr [rsp + 240]
	movaps xmm0, xmm1
	movaps xmm8, xmmword ptr [rsp + 176]
	addps xmm1, xmm8
	addps xmm1, xmm5
	movaps xmm5, xmm1
	shufps xmm5, xmm1, 85
	addss xmm5, xmm1
	movaps xmm6, xmm1
	unpckhpd xmm6, xmm1
	addss xmm6, xmm5
	shufps xmm1, xmm1, 255
	addss xmm1, xmm6
	xorps xmm5, xmm5
	ucomiss xmm5, xmm1
	movaps xmmword ptr [rsp + 208], xmm11
	movq rcx, xmm11
	movaps xmm11, xmm3
	movaps xmm3, xmm4
	movaps xmm9, xmm7
	movaps xmm4, xmm10
	jae .L2593
	ucomiss xmm2, xmm5
	ja .L2593
	xorps xmm10, xmm10
	movaps xmm2, xmm11
	cmpeqps xmm2, xmm10
	movaps xmm5, xmm0
	movaps xmm6, xmm0
	cmpeqps xmm6, xmm10
	movaps xmmword ptr [rsp + 144], xmm4
	movaps xmm0, xmm12
	cmpeqps xmm12, xmm10
	cmpeqps xmm10, xmm8
	movaps xmm14, xmm8
	movaps xmm8, xmm3
	movaps xmm3, xmm6
	movaps xmm15, xmmword ptr [rsp + 384]
	andnps xmm3, xmm15
	movaps xmm4, xmm3
	mulps xmm15, xmm5
	movaps xmm7, xmm10
	movaps xmm3, xmmword ptr [rsp + 272]
	andnps xmm7, xmm3
	movaps xmm13, xmm7
	mulps xmm3, xmm14
	addps xmm3, xmm15
	movaps xmm7, xmm2
	movaps xmm14, xmmword ptr [rsp + 208]
	andnps xmm7, xmm14
	mulps xmm14, xmm11
	movaps xmm5, xmm12
	andnps xmm5, xmm9
	movaps xmm15, xmm5
	mulps xmm9, xmm0
	addps xmm9, xmm14
	addps xmm9, xmm3
	movaps xmm3, xmm9
	shufps xmm3, xmm9, 85
	addss xmm3, xmm9
	movaps xmm11, xmm8
	movaps xmm8, xmm9
	unpckhpd xmm8, xmm9
	addss xmm8, xmm3
	shufps xmm9, xmm9, 255
	addss xmm9, xmm8
	divss xmm9, xmm1
	shufps xmm9, xmm9, 0
	movaps xmm3, xmm9
	andps xmm3, xmm10
	orps xmm13, xmm3
	movaps xmmword ptr [rsp + 256], xmm13
	movaps xmm3, xmm9
	andps xmm3, xmm12
	orps xmm15, xmm3
	movaps xmmword ptr [rsp + 320], xmm15
	movaps xmm3, xmm9
	andps xmm3, xmm6
	orps xmm4, xmm3
	movaps xmmword ptr [rsp + 272], xmm4
	andps xmm9, xmm2
	orps xmm7, xmm9
	movaps xmmword ptr [rsp + 208], xmm7
	movaps xmm15, xmm6
	movaps xmm5, xmmword ptr [rsp + 336]
	andnps xmm15, xmm5
	movaps xmm4, xmmword ptr [rsp + 368]
	movaps xmm9, xmm5
	mulps xmm9, xmmword ptr [rsp + 240]
	movaps xmm14, xmm10
	andnps xmm14, xmm11
	movaps xmm5, xmm11
	movaps xmm11, xmmword ptr [rsp + 176]
	mulps xmm5, xmm11
	addps xmm5, xmm9
	movaps xmm3, xmm2
	andnps xmm3, xmm4
	movaps xmm13, xmmword ptr [rsp + 128]
	mulps xmm4, xmm13
	movaps xmm7, xmm12
	movaps xmm8, xmmword ptr [rsp + 352]
	andnps xmm7, xmm8
	mulps xmm8, xmm0
	addps xmm8, xmm4
	addps xmm8, xmm5
	movaps xmm4, xmm8
	shufps xmm4, xmm8, 85
	addss xmm4, xmm8
	movaps xmm5, xmm8
	unpckhpd xmm5, xmm8
	addss xmm5, xmm4
	shufps xmm8, xmm8, 255
	addss xmm8, xmm5
	divss xmm8, xmm1
	shufps xmm8, xmm8, 0
	movaps xmm4, xmm8
	andps xmm4, xmm10
	orps xmm14, xmm4
	movaps xmm4, xmm8
	andps xmm4, xmm12
	orps xmm7, xmm4
	movaps xmm4, xmm8
	andps xmm4, xmm6
	orps xmm15, xmm4
	andps xmm8, xmm2
	orps xmm3, xmm8
	movaps xmm4, xmmword ptr [rsp + 144]
	mulps xmm4, xmmword ptr [rsp + 240]
	movaps xmm9, xmmword ptr [rsp + 160]
	movaps xmm5, xmm9
	mulps xmm5, xmm11
	addps xmm5, xmm4
	movaps xmm11, xmmword ptr [rsp + 224]
	movaps xmm8, xmm11
	mulps xmm8, xmm13
	movaps xmm13, xmmword ptr [rsp + 288]
	movaps xmm4, xmm13
	mulps xmm4, xmm0
	addps xmm4, xmm8
	addps xmm4, xmm5
	movaps xmm5, xmm4
	shufps xmm5, xmm4, 85
	addss xmm5, xmm4
	movaps xmm8, xmm4
	unpckhpd xmm8, xmm4
	addss xmm8, xmm5
	shufps xmm4, xmm4, 255
	addss xmm4, xmm8
	divss xmm4, xmm1
	shufps xmm4, xmm4, 0
	movaps xmm1, xmm4
	andps xmm1, xmm10
	andnps xmm10, xmm9
	orps xmm10, xmm1
	movaps xmm1, xmm4
	andps xmm1, xmm12
	andnps xmm12, xmm13
	orps xmm12, xmm1
	movaps xmm1, xmm4
	andps xmm1, xmm6
	andnps xmm6, xmmword ptr [rsp + 144]
	orps xmm6, xmm1
	andps xmm4, xmm2
	andnps xmm2, xmm11
	orps xmm2, xmm4
	movdqa xmm1, xmmword ptr [rsp + 208]
	movq rcx, xmm1
	movaps xmm11, xmm3
	movaps xmm4, xmm6
	movaps xmm13, xmm12
	movaps xmmword ptr [rsp + 160], xmm10
	movaps xmm5, xmm15
	movaps xmm12, xmm0
	movaps xmm3, xmm14
	movaps xmm14, xmm2
	movdqa xmmword ptr [rsp + 208], xmm1
	movaps xmm10, xmmword ptr [rsp + 272]
	movaps xmm9, xmmword ptr [rsp + 320]
	movaps xmm6, xmmword ptr [rsp + 256]
	jmp .L25cf
.L255d:
	movaps xmmword ptr [rsp + 160], xmm3
	movaps xmmword ptr [rsp + 208], xmm9
	movq rcx, xmm9
	movaps xmm12, xmmword ptr [rsp + 192]
	movaps xmm3, xmm10
	movaps xmm9, xmmword ptr [rsp + 320]
	movaps xmm10, xmm15
	movaps xmm11, xmm0
	jmp .L25d9
.L2593:
	movaps xmm14, xmmword ptr [rsp + 224]
	movaps xmm13, xmmword ptr [rsp + 288]
	movaps xmm7, xmmword ptr [rsp + 352]
	movaps xmm5, xmmword ptr [rsp + 336]
	movaps xmm6, xmmword ptr [rsp + 272]
	movaps xmm10, xmmword ptr [rsp + 384]
	movaps xmm11, xmmword ptr [rsp + 368]
.L25cf:
	movdqa xmm8, xmmword ptr [rsp + 304]
.L25d9:
	movd xmm1, eax
	punpcklqdq xmm1, xmm8
	pshufd xmm2, xmm1, 168
	pshufd xmm1, xmm8, 0
	movdqa xmm0, xmmword ptr [rsp + 400]
	pcmpeqd xmm0, xmm1
	pcmpeqd xmm2, xmm8
	pand xmm2, xmm0
	movmskps eax, xmm2
	xor eax, 15
	jne .L26ee
	movdqu xmm2, xmmword ptr [r14 + 36]
	pcmpeqd xmm1, xmm2
	movmskps eax, xmm1
	xor eax, 15
	test al, al
	jne .L26ee
	movd eax, xmm8
	cmp eax, dword ptr [r14 + 52]
	jne .L26ee
	cmp eax, dword ptr [r14 + 56]
	jne .L26ee
	cmp eax, dword ptr [r14 + 60]
	jne .L26ee
	movq xmm0, rcx
	movlhps xmm11, xmm0
	movaps xmm6, xmmword ptr [rsp + 128]
	movaps xmm0, xmm6
	movlhps xmm0, xmm14
	shufps xmm11, xmm0, 34
	xorps xmm0, xmm0
	movaps xmmword ptr [rsp + 416], xmm0
	ucomiss xmm6, dword ptr [rip + textures_int_16c614]
	jae .L2b71
	movaps xmm0, xmmword ptr [rip + block_16c150]
	movaps xmm1, xmm11
	mulps xmm1, xmm0
	addps xmm1, xmm0
	minps xmm1, xmmword ptr [rip + textures_block_16c1f0]
	xorps xmm0, xmm0
	maxps xmm1, xmm0
	cvttps2dq xmm2, xmm1
	cvtdq2ps xmm1, xmm2
	addps xmm1, xmm1
	addps xmm1, xmm0
	movaps xmm3, xmm11
	subps xmm3, xmm1
	mulps xmm3, xmm3
	movaps xmm1, xmm3
	shufps xmm1, xmm3, 85
	addss xmm1, xmm3
	movaps xmm5, xmm3
	unpckhpd xmm5, xmm3
	addss xmm5, xmm1
	shufps xmm3, xmm3, 255
	addss xmm3, xmm5
	movss xmm1, dword ptr [rip + textures_int_16c844]
	ucomiss xmm1, xmm3
	jbe .L2b79
	movaps xmm1, xmm3
	movaps xmm0, xmm2
	jmp .L2b79
.L26ee:
	movaps xmm8, xmmword ptr [rsp + 208]
	movaps xmm1, xmm8
	addps xmm1, xmm9
	movaps xmmword ptr [rsp + 144], xmm4
	movaps xmmword ptr [rsp + 288], xmm13
	movaps xmm15, xmm3
	movaps xmm3, xmm10
	addps xmm3, xmm6
	addps xmm3, xmm1
	movaps xmm0, xmm11
	addps xmm0, xmm7
	movaps xmm1, xmm5
	addps xmm1, xmm15
	addps xmm1, xmm0
	movaps xmm2, xmm14
	addps xmm2, xmm13
	movaps xmm0, xmm4
	movaps xmm13, xmmword ptr [rsp + 160]
	addps xmm0, xmm13
	addps xmm0, xmm2
	movaps xmm4, xmm10
	movaps xmm2, xmmword ptr [rsp + 128]
	addps xmm2, xmm12
	movaps xmmword ptr [rsp + 224], xmm14
	movaps xmm14, xmm5
	movaps xmm5, xmmword ptr [rsp + 240]
	addps xmm5, xmmword ptr [rsp + 176]
	addps xmm5, xmm2
	movaps xmm2, xmm3
	unpcklps xmm2, xmm1
	movaps xmm12, xmm11
	movaps xmm11, xmm6
	movaps xmm6, xmm5
	movlhps xmm6, xmm0
	shufps xmm2, xmm6, 36
	movaps xmm6, xmm1
	shufps xmm6, xmm3, 17
	movaps xmm10, xmm7
	movaps xmm7, xmm5
	shufps xmm7, xmm0, 85
	shufps xmm6, xmm7, 34
	addps xmm6, xmm2
	movaps xmm2, xmm3
	unpckhps xmm2, xmm1
	movaps xmm7, xmm5
	unpckhpd xmm7, xmm0
	shufps xmm2, xmm7, 36
	addps xmm2, xmm6
	shufps xmm1, xmm3, 51
	shufps xmm5, xmm0, 255
	shufps xmm1, xmm5, 34
	addps xmm1, xmm2
	mulps xmm1, xmmword ptr [rip + block_16bf50]
	movaps xmm0, xmm1
	shufps xmm0, xmm1, 0
	subps xmm8, xmm0
	subps xmm4, xmm0
	subps xmm9, xmm0
	subps xmm11, xmm0
	movaps xmmword ptr [rsp + 272], xmm11
	movaps xmmword ptr [rsp + 624], xmm11
	movaps xmmword ptr [rsp + 320], xmm9
	movaps xmmword ptr [rsp + 608], xmm9
	movaps xmmword ptr [rsp + 384], xmm4
	movaps xmmword ptr [rsp + 592], xmm4
	movaps xmmword ptr [rsp + 208], xmm8
	movaps xmmword ptr [rsp + 576], xmm8
	movaps xmm0, xmm1
	shufps xmm0, xmm1, 85
	subps xmm12, xmm0
	subps xmm14, xmm0
	subps xmm10, xmm0
	movaps xmmword ptr [rsp + 544], xmm0
	subps xmm15, xmm0
	movaps xmmword ptr [rsp + 256], xmm15
	movaps xmmword ptr [rsp + 688], xmm15
	movaps xmmword ptr [rsp + 352], xmm10
	movaps xmmword ptr [rsp + 672], xmm10
	movaps xmmword ptr [rsp + 336], xmm14
	movaps xmmword ptr [rsp + 656], xmm14
	movaps xmmword ptr [rsp + 368], xmm12
	movaps xmmword ptr [rsp + 640], xmm12
	movaps xmm0, xmm1
	shufps xmm0, xmm1, 170
	movaps xmm4, xmmword ptr [rsp + 224]
	subps xmm4, xmm0
	movaps xmm2, xmmword ptr [rsp + 144]
	subps xmm2, xmm0
	movaps xmm3, xmmword ptr [rsp + 288]
	subps xmm3, xmm0
	subps xmm13, xmm0
	movaps xmmword ptr [rsp + 160], xmm13
	movaps xmmword ptr [rsp + 752], xmm13
	movaps xmmword ptr [rsp + 288], xmm3
	movaps xmmword ptr [rsp + 736], xmm3
	movaps xmmword ptr [rsp + 144], xmm2
	movaps xmmword ptr [rsp + 720], xmm2
	movaps xmmword ptr [rsp + 224], xmm4
	movaps xmmword ptr [rsp + 704], xmm4
	movaps xmmword ptr [rsp + 400], xmm1
	shufps xmm1, xmm1, 255
	movaps xmm0, xmmword ptr [rsp + 128]
	subps xmm0, xmm1
	movaps xmm2, xmmword ptr [rsp + 240]
	subps xmm2, xmm1
	movaps xmm4, xmmword ptr [rsp + 192]
	subps xmm4, xmm1
	movaps xmmword ptr [rsp + 304], xmm1
	movaps xmm3, xmmword ptr [rsp + 176]
	subps xmm3, xmm1
	movaps xmmword ptr [rsp + 176], xmm3
	movaps xmmword ptr [rsp + 816], xmm3
	movaps xmmword ptr [rsp + 192], xmm4
	movaps xmmword ptr [rsp + 800], xmm4
	movaps xmmword ptr [rsp + 240], xmm2
	movaps xmmword ptr [rsp + 784], xmm2
	movaps xmmword ptr [rsp + 128], xmm0
	movaps xmmword ptr [rsp + 768], xmm0
	xor eax, eax
	xorps xmm6, xmm6
	lea rdx, [rsp + 576]
	movaps xmm0, xmmword ptr [rip + block_16c1e0]
	xor ecx, ecx
	.byte 0x0f,0x1f,0x40,0x00
.L29a0:
	movaps xmm1, xmm6
	movaps xmm2, xmmword ptr [rdx]
	movaps xmm7, xmmword ptr [rdx + 16]
	movaps xmm8, xmmword ptr [rdx + 32]
	movaps xmm5, xmmword ptr [rdx + 48]
	movaps xmm11, xmm7
	xorps xmm11, xmm0
	movaps xmm12, xmm5
	xorps xmm12, xmm0
	movaps xmm6, xmm2
	xorps xmm6, xmm0
	movaps xmm13, xmm8
	xorps xmm13, xmm0
	movaps xmm9, xmm13
	minps xmm9, xmm6
	cmpunordps xmm6, xmm6
	andps xmm13, xmm6
	andnps xmm6, xmm9
	orps xmm6, xmm13
	movaps xmm9, xmm12
	minps xmm9, xmm11
	cmpunordps xmm11, xmm11
	andps xmm12, xmm11
	andnps xmm11, xmm9
	orps xmm11, xmm12
	movaps xmm9, xmm11
	minps xmm9, xmm6
	cmpunordps xmm6, xmm6
	andps xmm11, xmm6
	andnps xmm6, xmm9
	orps xmm6, xmm11
	pshufd xmm9, xmm6, 238
	movdqa xmm11, xmm9
	minps xmm9, xmm6
	cmpunordps xmm6, xmm6
	pand xmm11, xmm6
	andnps xmm6, xmm9
	orps xmm6, xmm11
	pshufd xmm9, xmm6, 85
	minss xmm6, xmm9
	xorps xmm6, xmm0
	movaps xmm9, xmm8
	minps xmm9, xmm2
	cmpunordps xmm2, xmm2
	andps xmm8, xmm2
	andnps xmm2, xmm9
	orps xmm2, xmm8
	movaps xmm8, xmm5
	minps xmm8, xmm7
	cmpunordps xmm7, xmm7
	andps xmm5, xmm7
	andnps xmm7, xmm8
	orps xmm7, xmm5
	movaps xmm5, xmm7
	minps xmm5, xmm2
	cmpunordps xmm2, xmm2
	andps xmm7, xmm2
	andnps xmm2, xmm5
	orps xmm2, xmm7
	pshufd xmm5, xmm2, 238
	movdqa xmm7, xmm5
	minps xmm5, xmm2
	cmpunordps xmm2, xmm2
	pand xmm7, xmm2
	andnps xmm2, xmm5
	orps xmm2, xmm7
	pshufd xmm5, xmm2, 85
	minss xmm2, xmm5
	subss xmm6, xmm2
	ucomiss xmm6, xmm1
	cmova ecx, eax
	maxss xmm6, xmm1
	inc rax
	add rdx, 64
	cmp rax, 4
	jne .L29a0
	movss xmm1, dword ptr [rip + int_16c594]
	ucomiss xmm1, xmm6
	jbe .L2c43
.L2adc:
	xorps xmm0, xmm0
	movaps xmmword ptr [rsp + 560], xmm0
	movaps xmm6, xmmword ptr [rsp + 304]
	ucomiss xmm6, dword ptr [rip + textures_int_16c614]
	movaps xmm5, xmmword ptr [rsp + 400]
	jae .L3176
	movaps xmm0, xmmword ptr [rip + block_16c150]
	movaps xmm1, xmm5
	mulps xmm1, xmm0
	addps xmm1, xmm0
	minps xmm1, xmmword ptr [rip + textures_block_16c1f0]
	xorps xmm0, xmm0
	maxps xmm1, xmm0
	cvttps2dq xmm2, xmm1
	cvtdq2ps xmm1, xmm2
	addps xmm1, xmm1
	addps xmm1, xmm0
	movaps xmm3, xmm5
	subps xmm3, xmm1
	mulps xmm3, xmm3
	movaps xmm1, xmm3
	shufps xmm1, xmm3, 85
	addss xmm1, xmm3
	movaps xmm4, xmm3
	unpckhpd xmm4, xmm3
	addss xmm4, xmm1
	shufps xmm3, xmm3, 255
	addss xmm3, xmm4
	movss xmm1, dword ptr [rip + textures_int_16c844]
	ucomiss xmm1, xmm3
	jbe .L317e
	movaps xmm1, xmm3
	movaps xmm0, xmm2
	jmp .L317e
.L2b71:
	movss xmm1, dword ptr [rip + textures_int_16c844]
.L2b79:
	xor eax, eax
	movss xmm2, dword ptr [rip + int_16c700]
	ucomiss xmm2, xmm6
	jae .L2bf9
	movaps xmm2, xmmword ptr [rip + textures_block_16b2c0]
	addps xmm2, xmm11
	movaps xmm3, xmmword ptr [rip + block_16c150]
	mulps xmm2, xmm3
	addps xmm2, xmm3
	minps xmm2, xmmword ptr [rip + textures_block_16c1f0]
	xorps xmm3, xmm3
	maxps xmm2, xmm3
	cvttps2dq xmm2, xmm2
	cvtdq2ps xmm3, xmm2
	addps xmm3, xmm3
	addps xmm3, xmmword ptr [rip + block_16c3c0]
	subps xmm11, xmm3
	mulps xmm11, xmm11
	movaps xmm3, xmm11
	shufps xmm3, xmm11, 85
	addss xmm3, xmm11
	movaps xmm5, xmm11
	unpckhpd xmm5, xmm11
	addss xmm5, xmm3
	shufps xmm11, xmm11, 255
	addss xmm11, xmm5
	ucomiss xmm1, xmm11
	jbe .L2bf9
	mov eax, 1
	movaps xmm0, xmm2
.L2bf9:
	movaps xmmword ptr [rsp + 576], xmm0
	mov dword ptr [rsp + 592], eax
	movaps xmmword ptr [rsp + 96], xmm0
	mov dword ptr [rsp + 112], eax
	mov dword ptr [rsp + 40], eax
	movaps xmm0, xmmword ptr [rsp + 96]
	movups xmmword ptr [rsp + 24], xmm0
	mov eax, dword ptr [rsp + 592]
	mov dword ptr [rsp + 16], eax
	movaps xmm0, xmmword ptr [rsp + 576]
	movups xmmword ptr [rsp], xmm0
	lea rdi, [rsp + 416]
	jmp .L394e
.L2c43:
	movd xmm1, ecx
	pshufd xmm1, xmm1, 0
	pcmpeqd xmm1, xmmword ptr [rip + block_16b4c0]
	pand xmm1, xmmword ptr [rip + block_16c3c0]
	mov al, 1
	movaps xmm6, xmmword ptr [rsp + 176]
	movaps xmm4, xmmword ptr [rsp + 240]
	.byte 0x66,0x90
.L2c70:
	movdqa xmm5, xmm1
	shufps xmm5, xmm1, 0
	movaps xmm7, xmm1
	shufps xmm7, xmm1, 85
	movaps xmm8, xmm7
	mulps xmm8, xmmword ptr [rsp + 336]
	movaps xmm9, xmm7
	mulps xmm9, xmmword ptr [rsp + 256]
	movaps xmm11, xmm7
	mulps xmm11, xmmword ptr [rsp + 368]
	mulps xmm7, xmmword ptr [rsp + 352]
	movaps xmm15, xmmword ptr [rsp + 320]
	movaps xmm2, xmm15
	mulps xmm2, xmm5
	addps xmm2, xmm7
	movaps xmm10, xmmword ptr [rsp + 208]
	movaps xmm7, xmm10
	mulps xmm7, xmm5
	addps xmm7, xmm11
	movaps xmm3, xmmword ptr [rsp + 272]
	movaps xmm11, xmm3
	mulps xmm11, xmm5
	addps xmm11, xmm9
	movaps xmm0, xmmword ptr [rsp + 384]
	mulps xmm5, xmm0
	addps xmm5, xmm8
	movaps xmm8, xmm1
	shufps xmm8, xmm1, 170
	movaps xmm12, xmmword ptr [rsp + 144]
	mulps xmm12, xmm8
	addps xmm12, xmm5
	movaps xmm5, xmmword ptr [rsp + 160]
	mulps xmm5, xmm8
	addps xmm5, xmm11
	movaps xmm13, xmmword ptr [rsp + 224]
	movaps xmm9, xmm13
	mulps xmm9, xmm8
	addps xmm9, xmm7
	movaps xmm14, xmmword ptr [rsp + 288]
	mulps xmm8, xmm14
	addps xmm8, xmm2
	shufps xmm1, xmm1, 255
	movaps xmm7, xmmword ptr [rsp + 192]
	mulps xmm7, xmm1
	addps xmm7, xmm8
	movaps xmm8, xmmword ptr [rsp + 128]
	mulps xmm8, xmm1
	addps xmm8, xmm9
	movaps xmm11, xmm6
	mulps xmm11, xmm1
	addps xmm11, xmm5
	mulps xmm1, xmm4
	addps xmm1, xmm12
	movaps xmm2, xmm0
	movaps xmm0, xmmword ptr [rip + block_16c1e0]
	mulps xmm2, xmm1
	mulps xmm3, xmm11
	addps xmm3, xmm2
	mulps xmm10, xmm8
	mulps xmm15, xmm7
	addps xmm15, xmm10
	addps xmm15, xmm3
	movaps xmm2, xmmword ptr [rsp + 336]
	mulps xmm2, xmm1
	movaps xmm9, xmmword ptr [rsp + 256]
	mulps xmm9, xmm11
	addps xmm9, xmm2
	movaps xmm2, xmmword ptr [rsp + 368]
	mulps xmm2, xmm8
	movaps xmm12, xmmword ptr [rsp + 352]
	mulps xmm12, xmm7
	addps xmm12, xmm2
	addps xmm12, xmm9
	movaps xmm2, xmmword ptr [rsp + 144]
	mulps xmm2, xmm1
	movaps xmm9, xmmword ptr [rsp + 160]
	mulps xmm9, xmm11
	addps xmm9, xmm2
	mulps xmm13, xmm8
	mulps xmm14, xmm7
	addps xmm14, xmm13
	addps xmm14, xmm9
	mulps xmm1, xmm4
	mulps xmm11, xmm6
	addps xmm11, xmm1
	mulps xmm8, xmmword ptr [rsp + 128]
	mulps xmm7, xmmword ptr [rsp + 192]
	addps xmm7, xmm8
	addps xmm7, xmm11
	movaps xmm1, xmm15
	unpcklps xmm1, xmm12
	movaps xmm8, xmm7
	movlhps xmm8, xmm14
	shufps xmm1, xmm8, 36
	movaps xmm8, xmm12
	shufps xmm8, xmm15, 17
	movaps xmm9, xmm7
	shufps xmm9, xmm14, 85
	shufps xmm8, xmm9, 34
	addps xmm8, xmm1
	movaps xmm9, xmm15
	unpckhps xmm9, xmm12
	movaps xmm1, xmm7
	unpckhpd xmm1, xmm14
	shufps xmm9, xmm1, 36
	addps xmm9, xmm8
	shufps xmm12, xmm15, 51
	shufps xmm7, xmm14, 255
	shufps xmm12, xmm7, 34
	movaps xmm1, xmm12
	addps xmm1, xmm9
	movaps xmm2, xmm1
	xorps xmm2, xmm0
	maxss xmm2, xmm1
	addss xmm2, dword ptr [rip + int_16c598]
	movaps xmm5, xmm1
	shufps xmm5, xmm1, 85
	movaps xmm7, xmm5
	xorps xmm7, xmm0
	maxss xmm7, xmm5
	addss xmm7, xmm2
	movaps xmm2, xmm1
	unpckhpd xmm2, xmm1
	movaps xmm5, xmm2
	xorps xmm5, xmm0
	maxss xmm5, xmm2
	addss xmm5, xmm7
	movaps xmm7, xmm1
	shufps xmm7, xmm1, 255
	movaps xmm2, xmm7
	xorps xmm2, xmm0
	maxss xmm2, xmm7
	addss xmm2, xmm5
	movss xmm3, dword ptr [rip + textures_int_16c97c]
	ucomiss xmm3, xmm2
	ja .L2adc
	shufps xmm2, xmm2, 0
	divps xmm1, xmm2
	test al, 1
	mov eax, 0
	jne .L2c70
	movaps xmm5, xmm1
	shufps xmm5, xmm1, 0
	movaps xmm6, xmm1
	shufps xmm6, xmm1, 85
	movaps xmm7, xmm6
	mulps xmm7, xmmword ptr [rsp + 256]
	movaps xmm8, xmm6
	mulps xmm8, xmmword ptr [rsp + 336]
	movaps xmm9, xmm6
	mulps xmm9, xmmword ptr [rsp + 352]
	mulps xmm6, xmmword ptr [rsp + 368]
	movaps xmm2, xmmword ptr [rsp + 208]
	mulps xmm2, xmm5
	addps xmm2, xmm6
	movaps xmm6, xmmword ptr [rsp + 320]
	mulps xmm6, xmm5
	addps xmm6, xmm9
	movaps xmm4, xmmword ptr [rsp + 384]
	movaps xmm9, xmm4
	mulps xmm9, xmm5
	addps xmm9, xmm8
	mulps xmm5, xmmword ptr [rsp + 272]
	addps xmm5, xmm7
	movaps xmm11, xmm1
	shufps xmm11, xmm1, 170
	movaps xmm8, xmmword ptr [rsp + 160]
	mulps xmm8, xmm11
	addps xmm8, xmm5
	movaps xmm5, xmmword ptr [rsp + 144]
	mulps xmm5, xmm11
	addps xmm5, xmm9
	movaps xmm9, xmmword ptr [rsp + 288]
	mulps xmm9, xmm11
	addps xmm9, xmm6
	movaps xmm14, xmmword ptr [rsp + 224]
	mulps xmm11, xmm14
	addps xmm11, xmm2
	movaps xmm7, xmm1
	shufps xmm7, xmm1, 255
	movaps xmm3, xmmword ptr [rsp + 128]
	mulps xmm3, xmm7
	addps xmm3, xmm11
	movaps xmm6, xmmword ptr [rsp + 192]
	mulps xmm6, xmm7
	addps xmm6, xmm9
	movaps xmm15, xmmword ptr [rsp + 240]
	mulps xmm15, xmm7
	addps xmm15, xmm5
	mulps xmm7, xmmword ptr [rsp + 176]
	addps xmm7, xmm8
	movaps xmm2, xmm1
	mulps xmm2, xmm1
	movaps xmm5, xmm2
	shufps xmm5, xmm2, 85
	addss xmm5, xmm2
	movaps xmm8, xmm2
	unpckhpd xmm8, xmm2
	addss xmm8, xmm5
	shufps xmm2, xmm2, 255
	addss xmm2, xmm8
	shufps xmm2, xmm2, 0
	divps xmm7, xmm2
	divps xmm15, xmm2
	divps xmm6, xmm2
	divps xmm3, xmm2
	movaps xmm5, xmm6
	minps xmm5, xmm3
	movaps xmm2, xmm3
	cmpunordps xmm2, xmm3
	movaps xmm8, xmm6
	andps xmm8, xmm2
	andnps xmm2, xmm5
	orps xmm2, xmm8
	movaps xmm5, xmm7
	minps xmm5, xmm15
	movaps xmm8, xmm15
	cmpunordps xmm8, xmm15
	movaps xmm9, xmm7
	andps xmm9, xmm8
	andnps xmm8, xmm5
	orps xmm8, xmm9
	movaps xmm5, xmm8
	minps xmm5, xmm2
	cmpunordps xmm2, xmm2
	andps xmm8, xmm2
	andnps xmm2, xmm5
	orps xmm2, xmm8
	pshufd xmm5, xmm2, 238
	movdqa xmm8, xmm5
	minps xmm5, xmm2
	cmpunordps xmm2, xmm2
	pand xmm8, xmm2
	andnps xmm2, xmm5
	orps xmm2, xmm8
	pshufd xmm5, xmm2, 85
	minss xmm2, xmm5
	shufps xmm2, xmm2, 0
	mulps xmm2, xmm1
	movaps xmm13, xmmword ptr [rsp + 400]
	addps xmm2, xmm13
	minps xmm2, xmmword ptr [rip + block_16b760]
	xorps xmm10, xmm10
	maxps xmm2, xmm10
	movaps xmm5, xmm2
	shufps xmm5, xmm2, 255
	ucomiss xmm5, dword ptr [rip + textures_int_16c614]
	jae .L323a
	movaps xmm8, xmmword ptr [rip + block_16c150]
	movaps xmm9, xmm2
	mulps xmm9, xmm8
	addps xmm9, xmm8
	minps xmm9, xmmword ptr [rip + textures_block_16c1f0]
	maxps xmm9, xmm10
	cvttps2dq xmm11, xmm9
	cvtdq2ps xmm8, xmm11
	addps xmm8, xmm8
	addps xmm8, xmm10
	movaps xmm12, xmm2
	subps xmm12, xmm8
	mulps xmm12, xmm12
	movaps xmm8, xmm12
	shufps xmm8, xmm12, 85
	addss xmm8, xmm12
	movaps xmm9, xmm12
	unpckhpd xmm9, xmm12
	addss xmm9, xmm8
	shufps xmm12, xmm12, 255
	addss xmm12, xmm9
	movss xmm8, dword ptr [rip + textures_int_16c844]
	ucomiss xmm8, xmm12
	jbe .L3243
	movaps xmm8, xmm12
	movaps xmm10, xmm11
	jmp .L3243
.L3176:
	movss xmm1, dword ptr [rip + textures_int_16c844]
.L317e:
	xor eax, eax
	movss xmm2, dword ptr [rip + int_16c700]
	ucomiss xmm2, xmm6
	jae .L31f3
	movaps xmm2, xmmword ptr [rip + textures_block_16b2c0]
	addps xmm2, xmm5
	movaps xmm3, xmmword ptr [rip + block_16c150]
	mulps xmm2, xmm3
	addps xmm2, xmm3
	minps xmm2, xmmword ptr [rip + textures_block_16c1f0]
	xorps xmm3, xmm3
	maxps xmm2, xmm3
	cvttps2dq xmm2, xmm2
	cvtdq2ps xmm3, xmm2
	addps xmm3, xmm3
	addps xmm3, xmmword ptr [rip + block_16c3c0]
	subps xmm5, xmm3
	mulps xmm5, xmm5
	movaps xmm3, xmm5
	shufps xmm3, xmm5, 85
	addss xmm3, xmm5
	movaps xmm4, xmm5
	unpckhpd xmm4, xmm5
	addss xmm4, xmm3
	shufps xmm5, xmm5, 255
	addss xmm5, xmm4
	ucomiss xmm1, xmm5
	jbe .L31f3
	mov eax, 1
	movaps xmm0, xmm2
.L31f3:
	movaps xmmword ptr [rsp + 96], xmm0
	mov dword ptr [rsp + 112], eax
	movaps xmmword ptr [rsp + 416], xmm0
	mov dword ptr [rsp + 432], eax
	mov dword ptr [rsp + 40], eax
	movaps xmm0, xmmword ptr [rsp + 416]
	movups xmmword ptr [rsp + 24], xmm0
	mov eax, dword ptr [rsp + 112]
	mov dword ptr [rsp + 16], eax
	movaps xmm0, xmmword ptr [rsp + 96]
	movups xmmword ptr [rsp], xmm0
	lea rdi, [rsp + 560]
	jmp .L394e
.L323a:
	movss xmm8, dword ptr [rip + textures_int_16c844]
.L3243:
	xor eax, eax
	movss xmm12, dword ptr [rip + int_16c700]
	ucomiss xmm12, xmm5
	jae .L32cc
	movaps xmm5, xmmword ptr [rip + textures_block_16b2c0]
	addps xmm5, xmm2
	movaps xmm9, xmmword ptr [rip + block_16c150]
	mulps xmm5, xmm9
	addps xmm5, xmm9
	minps xmm5, xmmword ptr [rip + textures_block_16c1f0]
	xorps xmm9, xmm9
	maxps xmm5, xmm9
	cvttps2dq xmm5, xmm5
	cvtdq2ps xmm9, xmm5
	addps xmm9, xmm9
	addps xmm9, xmmword ptr [rip + block_16c3c0]
	subps xmm2, xmm9
	mulps xmm2, xmm2
	movaps xmm9, xmm2
	shufps xmm9, xmm2, 85
	addss xmm9, xmm2
	movaps xmm11, xmm2
	unpckhpd xmm11, xmm2
	addss xmm11, xmm9
	shufps xmm2, xmm2, 255
	addss xmm2, xmm11
	ucomiss xmm8, xmm2
	jbe .L32cc
	mov eax, 1
	movaps xmm10, xmm5
.L32cc:
	xorps xmm6, xmm0
	xorps xmm3, xmm0
	xorps xmm7, xmm0
	xorps xmm15, xmm0
	movaps xmm0, xmm15
	cmpunordps xmm0, xmm15
	movaps xmm2, xmm7
	andps xmm2, xmm0
	minps xmm7, xmm15
	andnps xmm0, xmm7
	orps xmm0, xmm2
	movaps xmm2, xmm3
	cmpunordps xmm2, xmm3
	movaps xmm5, xmm6
	andps xmm5, xmm2
	minps xmm6, xmm3
	andnps xmm2, xmm6
	orps xmm2, xmm5
	movaps xmm5, xmm0
	minps xmm0, xmm2
	cmpunordps xmm2, xmm2
	andps xmm5, xmm2
	andnps xmm2, xmm0
	orps xmm2, xmm5
	pshufd xmm0, xmm2, 238
	movdqa xmm5, xmm0
	minps xmm0, xmm2
	cmpunordps xmm2, xmm2
	pand xmm5, xmm2
	andnps xmm2, xmm0
	orps xmm2, xmm5
	pshufd xmm0, xmm2, 85
	minss xmm2, xmm0
	shufps xmm2, xmm2, 0
	mulps xmm2, xmm1
	movaps xmm0, xmm13
	subps xmm0, xmm2
	minps xmm0, xmmword ptr [rip + block_16b760]
	xorps xmm15, xmm15
	maxps xmm0, xmm15
	movaps xmm1, xmm0
	shufps xmm1, xmm0, 255
	ucomiss xmm1, dword ptr [rip + textures_int_16c614]
	jae .L33d1
	movaps xmm2, xmmword ptr [rip + block_16c150]
	movaps xmm5, xmm0
	mulps xmm5, xmm2
	addps xmm5, xmm2
	minps xmm5, xmmword ptr [rip + textures_block_16c1f0]
	maxps xmm5, xmm15
	cvttps2dq xmm5, xmm5
	cvtdq2ps xmm2, xmm5
	addps xmm2, xmm2
	addps xmm2, xmm15
	movaps xmm6, xmm0
	subps xmm6, xmm2
	mulps xmm6, xmm6
	movaps xmm2, xmm6
	shufps xmm2, xmm6, 85
	addss xmm2, xmm6
	movaps xmm7, xmm6
	unpckhpd xmm7, xmm6
	addss xmm7, xmm2
	shufps xmm6, xmm6, 255
	addss xmm6, xmm7
	movss xmm2, dword ptr [rip + textures_int_16c844]
	ucomiss xmm2, xmm6
	jbe .L33d9
	movaps xmm2, xmm6
	movaps xmm15, xmm5
	jmp .L33d9
.L33d1:
	movss xmm2, dword ptr [rip + textures_int_16c844]
.L33d9:
	xor r9d, r9d
	ucomiss xmm12, xmm1
	jae .L344a
	movaps xmm1, xmmword ptr [rip + textures_block_16b2c0]
	addps xmm1, xmm0
	movaps xmm5, xmmword ptr [rip + block_16c150]
	mulps xmm1, xmm5
	addps xmm1, xmm5
	minps xmm1, xmmword ptr [rip + textures_block_16c1f0]
	xorps xmm5, xmm5
	maxps xmm1, xmm5
	cvttps2dq xmm1, xmm1
	cvtdq2ps xmm5, xmm1
	addps xmm5, xmm5
	addps xmm5, xmmword ptr [rip + block_16c3c0]
	subps xmm0, xmm5
	mulps xmm0, xmm0
	movaps xmm5, xmm0
	shufps xmm5, xmm0, 85
	addss xmm5, xmm0
	movaps xmm6, xmm0
	unpckhpd xmm6, xmm0
	addss xmm6, xmm5
	shufps xmm0, xmm0, 255
	addss xmm0, xmm6
	ucomiss xmm2, xmm0
	jbe .L344a
	mov r9d, 1
	movaps xmm15, xmm1
.L344a:
	movaps xmm0, xmm15
	unpcklps xmm0, xmm10
	pshufd xmm2, xmm0, 238
	paddd xmm0, xmm0
	movd xmm5, eax
	movd xmm1, r9d
	punpckldq xmm1, xmm5
	por xmm0, xmm1
	cvtdq2ps xmm0, xmm0
	movaps xmm3, xmm0
	shufps xmm3, xmm0, 85
	movaps xmmword ptr [rsp + 528], xmm3
	subss xmm0, xmm3
	movaps xmm5, xmm0
	mulss xmm5, xmm0
	xorps xmm8, xmm8
	addss xmm5, xmm8
	paddd xmm2, xmm2
	por xmm2, xmm1
	cvtdq2ps xmm7, xmm2
	movaps xmm2, xmm7
	shufps xmm2, xmm7, 85
	subss xmm7, xmm2
	movaps xmm9, xmm7
	mulss xmm9, xmm7
	addss xmm9, xmm5
	movaps xmm5, xmm15
	unpckhps xmm5, xmm10
	pshufd xmm11, xmm5, 238
	paddd xmm5, xmm5
	por xmm5, xmm1
	cvtdq2ps xmm6, xmm5
	movaps xmm5, xmm6
	shufps xmm5, xmm6, 85
	subss xmm6, xmm5
	movaps xmm12, xmm6
	mulss xmm12, xmm6
	addss xmm12, xmm9
	paddd xmm11, xmm11
	por xmm11, xmm1
	cvtdq2ps xmm3, xmm11
	movaps xmm11, xmm3
	shufps xmm11, xmm3, 85
	subss xmm3, xmm11
	movaps xmm9, xmm3
	mulss xmm9, xmm3
	addss xmm9, xmm12
	pxor xmm1, xmm1
	movdqa xmmword ptr [rsp + 96], xmm1
	ucomiss xmm9, xmm8
	jbe .L38ff
	movaps xmm1, xmmword ptr [rsp + 304]
	subss xmm1, xmm11
	shufps xmm1, xmm1, 0
	movaps xmm8, xmmword ptr [rsp + 176]
	addps xmm8, xmm1
	movaps xmmword ptr [rsp + 176], xmm8
	movaps xmmword ptr [rsp + 304], xmm10
	movaps xmm10, xmmword ptr [rsp + 192]
	addps xmm10, xmm1
	movaps xmmword ptr [rsp + 512], xmm9
	movaps xmm9, xmm4
	movaps xmmword ptr [rsp + 192], xmm15
	movaps xmm15, xmmword ptr [rsp + 240]
	addps xmm15, xmm1
	movaps xmm4, xmmword ptr [rsp + 128]
	addps xmm4, xmm1
	movaps xmmword ptr [rsp + 128], xmm4
	movaps xmm8, xmm13
	unpckhpd xmm8, xmm13
	subss xmm8, xmm5
	shufps xmm8, xmm8, 0
	addps xmm14, xmm8
	movaps xmmword ptr [rsp + 224], xmm14
	movaps xmm11, xmmword ptr [rsp + 144]
	addps xmm11, xmm8
	movaps xmm14, xmmword ptr [rsp + 288]
	addps xmm14, xmm8
	movaps xmm1, xmmword ptr [rsp + 160]
	addps xmm1, xmm8
	movaps xmmword ptr [rsp + 160], xmm1
	movaps xmm1, xmmword ptr [rsp + 544]
	subss xmm1, xmm2
	shufps xmm1, xmm1, 0
	movaps xmm2, xmmword ptr [rsp + 256]
	addps xmm2, xmm1
	movaps xmmword ptr [rsp + 256], xmm2
	movaps xmm8, xmmword ptr [rsp + 352]
	addps xmm8, xmm1
	movaps xmm12, xmmword ptr [rsp + 336]
	addps xmm12, xmm1
	movaps xmm4, xmmword ptr [rsp + 368]
	addps xmm4, xmm1
	subss xmm13, dword ptr [rsp + 528]
	shufps xmm13, xmm13, 0
	movaps xmm5, xmmword ptr [rsp + 208]
	addps xmm5, xmm13
	addps xmm9, xmm13
	movaps xmm2, xmm13
	movaps xmm13, xmmword ptr [rsp + 320]
	addps xmm13, xmm2
	movaps xmm1, xmmword ptr [rsp + 272]
	addps xmm1, xmm2
	shufps xmm0, xmm0, 0
	mulps xmm1, xmm0
	mulps xmm13, xmm0
	mulps xmm9, xmm0
	mulps xmm0, xmm5
	shufps xmm7, xmm7, 0
	xorps xmm2, xmm2
	addps xmm0, xmm2
	mulps xmm4, xmm7
	addps xmm4, xmm0
	addps xmm9, xmm2
	mulps xmm12, xmm7
	addps xmm12, xmm9
	addps xmm13, xmm2
	mulps xmm8, xmm7
	addps xmm8, xmm13
	mulps xmm7, xmmword ptr [rsp + 256]
	addps xmm1, xmm2
	xorps xmm5, xmm5
	addps xmm7, xmm1
	shufps xmm6, xmm6, 0
	movaps xmm0, xmmword ptr [rsp + 160]
	mulps xmm0, xmm6
	addps xmm0, xmm7
	movaps xmm2, xmm0
	mulps xmm14, xmm6
	addps xmm14, xmm8
	mulps xmm11, xmm6
	addps xmm11, xmm12
	mulps xmm6, xmmword ptr [rsp + 224]
	addps xmm6, xmm4
	shufps xmm3, xmm3, 0
	movaps xmm0, xmmword ptr [rsp + 128]
	mulps xmm0, xmm3
	addps xmm0, xmm6
	movaps xmm1, xmm0
	mulps xmm15, xmm3
	addps xmm15, xmm11
	mulps xmm10, xmm3
	addps xmm10, xmm14
	mulps xmm3, xmmword ptr [rsp + 176]
	addps xmm3, xmm2
	movss xmm0, dword ptr [rip + int_16c540]
	divss xmm0, dword ptr [rsp + 512]
	shufps xmm0, xmm0, 0
	mulps xmm3, xmm0
	mulps xmm10, xmm0
	mulps xmm15, xmm0
	mulps xmm0, xmm1
	movaps xmm2, xmmword ptr [rip + block_16c150]
	addps xmm3, xmm2
	addps xmm10, xmm2
	addps xmm15, xmm2
	addps xmm0, xmm2
	movaps xmm2, xmmword ptr [rip + textures_block_16c3d0]
	minps xmm0, xmm2
	minps xmm15, xmm2
	minps xmm10, xmm2
	minps xmm3, xmm2
	maxps xmm0, xmm5
	movaps xmm2, xmm0
	shufps xmm2, xmm0, 85
	cvttss2si r12d, xmm2
	movaps xmm2, xmm0
	unpckhpd xmm2, xmm0
	cvttss2si edx, xmm2
	maxps xmm15, xmm5
	cvttss2si edi, xmm0
	shufps xmm0, xmm0, 255
	cvttss2si r8d, xmm0
	movaps xmm0, xmm15
	shufps xmm0, xmm15, 85
	cvttss2si esi, xmm0
	mov dword ptr [rsp + 144], esi
	movaps xmm0, xmm15
	unpckhpd xmm0, xmm15
	cvttss2si esi, xmm0
	mov dword ptr [rsp + 160], esi
	cvttss2si r11d, xmm15
	maxps xmm10, xmm5
	shufps xmm15, xmm15, 255
	cvttss2si r10d, xmm15
	movaps xmm15, xmmword ptr [rsp + 192]
	movaps xmm0, xmm10
	shufps xmm0, xmm10, 85
	cvttss2si r14d, xmm0
	movaps xmm0, xmm10
	unpckhpd xmm0, xmm10
	cvttss2si r15d, xmm0
	maxps xmm3, xmm5
	mov dword ptr [rsp + 128], eax
	movsxd rax, edi
	lea rdi, [rip + textures_data_16ca80]
	movzx eax, byte ptr [rax + rdi]
	mov byte ptr [rsp + 96], al
	movsxd rax, r12d
	cvttss2si r13d, xmm10
	movzx ecx, byte ptr [rax + rdi]
	shufps xmm10, xmm10, 255
	cvttss2si r12d, xmm10
	movaps xmm10, xmmword ptr [rsp + 304]
	movaps xmm0, xmm3
	shufps xmm0, xmm3, 85
	cvttss2si eax, xmm0
	movaps xmm0, xmm3
	unpckhpd xmm0, xmm3
	mov rsi, rbx
	cvttss2si ebx, xmm0
	mov byte ptr [rsp + 97], cl
	movsxd rcx, edx
	movzx ecx, byte ptr [rcx + rdi]
	mov byte ptr [rsp + 98], cl
	movsxd rcx, r8d
	movzx ecx, byte ptr [rcx + rdi]
	cvttss2si r8d, xmm3
	mov byte ptr [rsp + 99], cl
	shufps xmm3, xmm3, 255
	cvttss2si edx, xmm3
	movsxd rcx, r11d
	movzx ecx, byte ptr [rcx + rdi]
	mov byte ptr [rsp + 100], cl
	movsxd rcx, dword ptr [rsp + 144]
	movzx ecx, byte ptr [rcx + rdi]
	mov byte ptr [rsp + 101], cl
	movsxd rcx, dword ptr [rsp + 160]
	movzx ecx, byte ptr [rcx + rdi]
	mov byte ptr [rsp + 102], cl
	movsxd rcx, r10d
	movzx ecx, byte ptr [rcx + rdi]
	mov byte ptr [rsp + 103], cl
	movsxd rcx, r13d
	movzx ecx, byte ptr [rcx + rdi]
	mov byte ptr [rsp + 104], cl
	movsxd rcx, r14d
	movzx ecx, byte ptr [rcx + rdi]
	mov byte ptr [rsp + 105], cl
	movsxd rcx, r15d
	movzx ecx, byte ptr [rcx + rdi]
	mov byte ptr [rsp + 106], cl
	movsxd rcx, r12d
	movzx ecx, byte ptr [rcx + rdi]
	mov byte ptr [rsp + 107], cl
	movsxd rcx, r8d
	movzx ecx, byte ptr [rcx + rdi]
	mov byte ptr [rsp + 108], cl
	cdqe
	movzx eax, byte ptr [rax + rdi]
	mov byte ptr [rsp + 109], al
	movsxd rax, ebx
	mov rbx, rsi
	movzx eax, byte ptr [rax + rdi]
	mov byte ptr [rsp + 110], al
	movsxd rax, edx
	movzx eax, byte ptr [rax + rdi]
	mov byte ptr [rsp + 111], al
	mov eax, dword ptr [rsp + 128]
.L38ff:
	movaps xmmword ptr [rsp + 448], xmm10
	mov dword ptr [rsp + 464], eax
	movaps xmmword ptr [rsp + 480], xmm15
	mov dword ptr [rsp + 496], r9d
	mov dword ptr [rsp + 40], r9d
	movaps xmm0, xmmword ptr [rsp + 480]
	movups xmmword ptr [rsp + 24], xmm0
	mov eax, dword ptr [rsp + 464]
	mov dword ptr [rsp + 16], eax
	movaps xmm0, xmmword ptr [rsp + 448]
	movups xmmword ptr [rsp], xmm0
	lea rdi, [rsp + 96]
.L394e:
	mov rsi, rbx
	call finish_bc_block_indices
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size encode_bc_texture_block, . - encode_bc_texture_block
.endif

// Flips the index order of a compressed block when its first index is above 7.
.ifndef FROM_C_finish_bc_block_indices
	.section .text.finish_bc_block_indices,"ax",@progbits
	.globl finish_bc_block_indices
	.type finish_bc_block_indices,@function
finish_bc_block_indices:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov qword ptr [rbp - 104], rsi
	lea r8, [rbp + 40]
	lea rdx, [rbp + 16]
	movzx r9d, byte ptr [rdi]
	cmp r9b, 7
	jbe .L3a5b
	mov eax, dword ptr [rdx + 16]
	mov dword ptr [rbp - 80], eax
	movups xmm0, xmmword ptr [rdx]
	movaps xmmword ptr [rbp - 96], xmm0
	mov eax, dword ptr [r8 + 16]
	mov dword ptr [rdx + 16], eax
	movups xmm0, xmmword ptr [r8]
	movups xmmword ptr [rdx], xmm0
	mov eax, dword ptr [rbp - 80]
	mov dword ptr [r8 + 16], eax
	movaps xmm0, xmmword ptr [rbp - 96]
	movups xmmword ptr [r8], xmm0
	mov al, 15
	mov r10b, 15
	sub r10b, r9b
	mov byte ptr [rdi], r10b
	movq xmm0, qword ptr [rdi + 1]
	movdqa xmm1, xmmword ptr [rip + textures_block_16c200]
	psubb xmm1, xmm0
	movq qword ptr [rdi + 1], xmm1
	movd xmm0, dword ptr [rdi + 9]
	movdqa xmm2, xmmword ptr [rip + textures_block_16b1d0]
	psubb xmm2, xmm0
	movd dword ptr [rdi + 9], xmm2
	movd ecx, xmm2
	mov sil, 15
	sub sil, byte ptr [rdi + 13]
	mov byte ptr [rdi + 13], sil
	mov sil, 15
	sub sil, byte ptr [rdi + 14]
	mov byte ptr [rdi + 14], sil
	sub al, byte ptr [rdi + 15]
	mov byte ptr [rdi + 15], al
	movdqa xmmword ptr [rbp - 64], xmm1
	movzx eax, byte ptr [rbp - 64]
	movzx r13d, byte ptr [rbp - 63]
	movzx r12d, byte ptr [rbp - 62]
	movzx r15d, byte ptr [rbp - 61]
	movzx r14d, byte ptr [rbp - 60]
	movzx esi, byte ptr [rbp - 59]
	mov byte ptr [rbp - 41], sil
	movzx esi, byte ptr [rbp - 58]
	mov byte ptr [rbp - 42], sil
	movzx esi, byte ptr [rbp - 57]
	mov byte ptr [rbp - 43], sil
	mov esi, ecx
	shr esi, 8
	mov r9d, r10d
	jmp .L3a90
.L3a5b:
	movzx eax, byte ptr [rdi + 1]
	movzx r13d, byte ptr [rdi + 2]
	movzx r12d, byte ptr [rdi + 3]
	movzx r15d, byte ptr [rdi + 4]
	movzx r14d, byte ptr [rdi + 5]
	movzx ecx, byte ptr [rdi + 6]
	mov byte ptr [rbp - 41], cl
	movzx ecx, byte ptr [rdi + 7]
	mov byte ptr [rbp - 42], cl
	movzx ecx, byte ptr [rdi + 8]
	mov byte ptr [rbp - 43], cl
	movzx ecx, byte ptr [rdi + 9]
	movzx esi, byte ptr [rdi + 10]
.L3a90:
	movsxd r10, dword ptr [r8 + 16]
	movzx r9d, r9b
	add r9d, r9d
	or r9, r10
	mov r10d, dword ptr [r8]
	shl r10d, 7
	or r10d, dword ptr [rdx]
	mov r11d, dword ptr [r8 + 4]
	movsxd rbx, r10d
	shl rbx, 7
	shl r11d, 7
	or r11d, dword ptr [rdx + 4]
	movsxd r10, r11d
	shl r10, 21
	mov r11d, dword ptr [r8 + 8]
	shl r11d, 7
	or r11d, dword ptr [rdx + 8]
	or r10, rbx
	shl r11, 35
	mov r8d, dword ptr [r8 + 12]
	shl r8d, 7
	or r8d, dword ptr [rdx + 12]
	shl r8, 49
	or r8, r11
	mov edx, dword ptr [rdx + 16]
	shl rdx, 63
	or rdx, r8
	or rdx, r10
	or rdx, 64
	mov qword ptr [rbp - 96], rdx
	movzx eax, al
	shl eax, 4
	movzx edx, r13b
	shl edx, 8
	or edx, eax
	movzx eax, r12b
	shl eax, 12
	movzx r8d, r15b
	shl r8d, 16
	or r8d, eax
	or r8d, edx
	movzx eax, r14b
	shl eax, 20
	movzx edx, byte ptr [rbp - 41]
	shl edx, 24
	or edx, eax
	or edx, r8d
	movzx eax, byte ptr [rbp - 42]
	shl rax, 28
	movzx r8d, byte ptr [rbp - 43]
	shl r8, 32
	or r8, rax
	movzx ecx, cl
	shl rcx, 36
	or rcx, r8
	movzx eax, sil
	shl rax, 40
	or rax, rcx
	or rax, rdx
	movzx ecx, byte ptr [rdi + 11]
	shl rcx, 44
	movzx edx, byte ptr [rdi + 12]
	shl rdx, 48
	or rdx, rcx
	movzx ecx, byte ptr [rdi + 13]
	shl rcx, 52
	or rcx, rdx
	movzx edx, byte ptr [rdi + 14]
	shl rdx, 56
	or rdx, rcx
	movzx ecx, byte ptr [rdi + 15]
	shl rcx, 60
	or rcx, rdx
	or rcx, r9
	or rcx, rax
	mov qword ptr [rbp - 88], rcx
	lea rsi, [rbp - 96]
	mov edx, 16
	mov rdi, qword ptr [rbp - 104]
	call memcpy_import
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size finish_bc_block_indices, . - finish_bc_block_indices
.endif

// Finds the minimum and maximum of 16 values and writes the interpolation indices.
.ifndef FROM_C_encode_bc_alpha_block
	.section .text.encode_bc_alpha_block,"ax",@progbits
	.globl encode_bc_alpha_block
	.type encode_bc_alpha_block,@function
encode_bc_alpha_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 80
	mov rcx, rdi
	movzx eax, byte ptr [rdi]
	movzx r9d, byte ptr [rdi + 1]
	cmp eax, r9d
	mov r8d, r9d
	cmovb r8d, eax
	mov rdi, rsi
	cmova r9d, eax
	movzx eax, byte ptr [rcx + 2]
	cmp r8d, eax
	cmovae r8d, eax
	cmp r9d, eax
	cmovbe r9d, eax
	movzx eax, byte ptr [rcx + 3]
	cmp r8d, eax
	cmovae r8d, eax
	cmp r9d, eax
	cmovbe r9d, eax
	movzx eax, byte ptr [rcx + 4]
	cmp r8d, eax
	cmovae r8d, eax
	cmp r9d, eax
	cmovbe r9d, eax
	movzx eax, byte ptr [rcx + 5]
	cmp r8d, eax
	cmovae r8d, eax
	cmp r9d, eax
	cmovbe r9d, eax
	movzx eax, byte ptr [rcx + 6]
	cmp r8d, eax
	cmovae r8d, eax
	cmp r9d, eax
	cmovbe r9d, eax
	movzx eax, byte ptr [rcx + 7]
	cmp r8d, eax
	cmovae r8d, eax
	cmp r9d, eax
	cmovbe r9d, eax
	movzx eax, byte ptr [rcx + 8]
	cmp r8d, eax
	cmovae r8d, eax
	cmp r9d, eax
	cmovbe r9d, eax
	movzx eax, byte ptr [rcx + 9]
	cmp r8d, eax
	cmovae r8d, eax
	cmp r9d, eax
	cmovbe r9d, eax
	movzx eax, byte ptr [rcx + 10]
	cmp r8d, eax
	cmovae r8d, eax
	cmp r9d, eax
	cmovbe r9d, eax
	movzx eax, byte ptr [rcx + 11]
	cmp r8d, eax
	cmovae r8d, eax
	cmp r9d, eax
	cmovbe r9d, eax
	movzx eax, byte ptr [rcx + 12]
	cmp r8d, eax
	cmovae r8d, eax
	cmp r9d, eax
	cmovbe r9d, eax
	movzx eax, byte ptr [rcx + 13]
	cmp r8d, eax
	cmovae r8d, eax
	cmp r9d, eax
	cmovbe r9d, eax
	movzx eax, byte ptr [rcx + 14]
	cmp r8d, eax
	cmovae r8d, eax
	cmp r9d, eax
	cmovbe r9d, eax
	movzx eax, byte ptr [rcx + 15]
	cmp r8d, eax
	cmovae r8d, eax
	cmp r9d, eax
	cmovbe r9d, eax
	xor edx, edx
	mov esi, r9d
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	sub esi, r8d
	je .L3dcf
	mov r10d, esi
	shr r10d
	mov r11, -1
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3d20:
	movzx eax, byte ptr [rcx + r11 + 1]
	sub eax, r8d
	lea eax, [rax + 4*rax]
	lea eax, [rax + 2*rax]
	add eax, r10d
	xor edx, edx
	div esi
	mov dword ptr [rbp + 4*r11 - 92], eax
	movzx eax, byte ptr [rcx + r11 + 2]
	sub eax, r8d
	lea eax, [rax + 4*rax]
	lea eax, [rax + 2*rax]
	add eax, r10d
	xor edx, edx
	div esi
	mov dword ptr [rbp + 4*r11 - 88], eax
	add r11, 2
	cmp r11, 15
	jb .L3d20
	mov edx, dword ptr [rbp - 96]
	cmp edx, 7
	jbe .L3dcf
	mov r15d, 15
	sub r15d, dword ptr [rbp - 92]
	mov r14d, 15
	sub r14d, dword ptr [rbp - 88]
	mov ebx, 15
	sub ebx, dword ptr [rbp - 84]
	mov r11d, 15
	sub r11d, dword ptr [rbp - 80]
	mov ecx, 15
	mov r10d, 15
	sub r10d, dword ptr [rbp - 76]
	mov eax, 15
	mov esi, 15
	sub esi, dword ptr [rbp - 72]
	sub ecx, dword ptr [rbp - 68]
	movdqa xmm1, xmmword ptr [rip + textures_block_16b620]
	movdqa xmm0, xmm1
	psubd xmm0, xmmword ptr [rbp - 48]
	psubd xmm1, xmmword ptr [rbp - 64]
	sub eax, edx
	mov edx, eax
	mov r12d, r8d
	mov r8d, r9d
	jmp .L3df5
.L3dcf:
	mov r15d, dword ptr [rbp - 92]
	mov r14d, dword ptr [rbp - 88]
	mov ebx, dword ptr [rbp - 84]
	mov r11d, dword ptr [rbp - 80]
	mov r10d, dword ptr [rbp - 76]
	mov esi, dword ptr [rbp - 72]
	mov ecx, dword ptr [rbp - 68]
	movdqa xmm0, xmmword ptr [rbp - 48]
	movdqa xmm1, xmmword ptr [rbp - 64]
	mov r12d, r9d
.L3df5:
	mov eax, r12d
	and eax, 1
	mov r9d, r8d
	shr r9d
	shl r9, 49
	shr r12d
	shl r12, 56
	or r12, r9
	shl r8, 63
	or r8, r12
	movabs r9, 562949953421248
	or r9, r8
	mov qword ptr [rbp - 112], r9
	mov edx, edx
	add rdx, rdx
	mov r8d, r15d
	shl r8, 4
	or r8, rdx
	mov edx, r14d
	shl rdx, 8
	mov r9d, ebx
	shl r9, 12
	or r9, rdx
	or r9, r8
	mov edx, r11d
	shl rdx, 16
	mov r8d, r10d
	shl r8, 20
	or r8, rdx
	mov edx, esi
	shl rdx, 24
	or rdx, r8
	or rdx, r9
	mov ecx, ecx
	shl rcx, 28
	movd esi, xmm1
	shl rsi, 32
	or rsi, rcx
	or rsi, rdx
	pshufd xmm2, xmm1, 85
	movd ecx, xmm2
	shl rcx, 36
	pshufd xmm2, xmm1, 238
	movd edx, xmm2
	shl rdx, 40
	or rdx, rcx
	or rdx, rsi
	pshufd xmm1, xmm1, 255
	movd ecx, xmm1
	shl rcx, 44
	movd esi, xmm0
	shl rsi, 48
	or rsi, rcx
	pshufd xmm1, xmm0, 85
	movd ecx, xmm1
	shl rcx, 52
	or rcx, rsi
	or rcx, rdx
	pshufd xmm1, xmm0, 238
	movd edx, xmm1
	shl rdx, 56
	pshufd xmm0, xmm0, 255
	movd esi, xmm0
	shl rsi, 60
	or rsi, rdx
	or rsi, rax
	or rsi, rcx
	mov qword ptr [rbp - 104], rsi
	lea rsi, [rbp - 112]
	mov edx, 16
	call memcpy_import
	add rsp, 80
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size encode_bc_alpha_block, . - encode_bc_alpha_block
.endif

// Unpacks 2-bit style indices of a block and blends end colors into 16 output pixels.
.ifndef FROM_C_decode_bc_alpha_weighted_block
	.section .text.decode_bc_alpha_weighted_block,"ax",@progbits
	.globl decode_bc_alpha_weighted_block
	.type decode_bc_alpha_weighted_block,@function
decode_bc_alpha_weighted_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 88], rsi
	mov rsi, rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 48], 0
	lea rdi, [rbp - 64]
	mov edx, 16
	call memcpy_import
	lea rsi, [rbp - 128]
	xor eax, eax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L3f50:
	lea rcx, [rax + 7]
	mov edx, ecx
	lea rdi, [rax + 14]
	sar edx, 6
	movsxd rdx, edx
	mov rdx, qword ptr [rbp + 8*rdx - 64]
	xor r8d, r8d
	bt rdx, rcx
	lea rcx, [rax + 8]
	mov edx, ecx
	setb r8b
	sar edx, 6
	movsxd r9, edx
	lea rdx, [rax + 9]
	mov r9, qword ptr [rbp + 8*r9 - 64]
	shr r9, cl
	mov ecx, edx
	sar ecx, 6
	movsxd rcx, ecx
	mov r10, qword ptr [rbp + 8*rcx - 64]
	mov ecx, edx
	shr r10, cl
	and r9d, 1
	lea edx, [r8 + 2*r9]
	lea rcx, [rax + 10]
	and r10d, 1
	mov r8d, ecx
	sar r8d, 6
	movsxd r8, r8d
	mov r8, qword ptr [rbp + 8*r8 - 64]
	shr r8, cl
	lea r9d, [rdx + 4*r10]
	lea rcx, [rax + 11]
	mov edx, ecx
	and r8d, 1
	sar edx, 6
	movsxd rdx, edx
	mov rdx, qword ptr [rbp + 8*rdx - 64]
	lea r9d, [r9 + 8*r8]
	shr rdx, cl
	shl edx, 4
	lea rcx, [rax + 12]
	mov r8d, ecx
	and edx, 16
	sar r8d, 6
	movsxd r8, r8d
	mov r8, qword ptr [rbp + 8*r8 - 64]
	or edx, r9d
	shr r8, cl
	shl r8d, 5
	lea rcx, [rax + 13]
	mov r9d, ecx
	and r8d, 32
	sar r9d, 6
	movsxd r9, r9d
	mov r9, qword ptr [rbp + 8*r9 - 64]
	or r8d, edx
	shr r9, cl
	shl r9d, 6
	and r9d, 64
	mov ecx, edi
	or r9d, r8d
	sar ecx, 6
	movsxd rcx, ecx
	mov r8, qword ptr [rbp + 8*rcx - 64]
	mov dword ptr [rsi], r9d
	xor r9d, r9d
	bt r8, rdi
	lea ecx, [rax + 15]
	setb r9b
	shr r8, cl
	lea rcx, [rax + 16]
	mov edx, ecx
	sar edx, 6
	and r8d, 1
	movsxd rdx, edx
	mov r10, qword ptr [rbp + 8*rdx - 64]
	lea rdx, [rax + 17]
	lea r8d, [r9 + 2*r8]
	shr r10, cl
	mov ecx, edx
	sar ecx, 6
	movsxd rcx, ecx
	mov r9, qword ptr [rbp + 8*rcx - 64]
	mov ecx, edx
	shr r9, cl
	and r10d, 1
	lea r8d, [r8 + 4*r10]
	lea rcx, [rax + 18]
	and r9d, 1
	mov edx, ecx
	sar edx, 6
	movsxd rdx, edx
	mov rdx, qword ptr [rbp + 8*rdx - 64]
	shr rdx, cl
	lea r9d, [r8 + 8*r9]
	lea rcx, [rax + 19]
	mov r8d, ecx
	shl edx, 4
	sar r8d, 6
	movsxd r8, r8d
	mov r8, qword ptr [rbp + 8*r8 - 64]
	and edx, 16
	shr r8, cl
	or edx, r9d
	add rax, 20
	mov ecx, eax
	shl r8d, 5
	sar ecx, 6
	movsxd rcx, ecx
	mov r9, qword ptr [rbp + 8*rcx - 64]
	mov ecx, eax
	shr r9, cl
	and r8d, 32
	or r8d, edx
	shl r9d, 6
	and r9d, 64
	or r9d, r8d
	mov dword ptr [rsi + 20], r9d
	add rsi, 4
	mov rax, rdi
	cmp rdi, 56
	jne .L3f50
	mov rax, qword ptr [rbp - 64]
	shr rax, 63
	mov ecx, dword ptr [rbp - 56]
	and ecx, 1
	mov edx, dword ptr [rbp - 128]
	mov esi, dword ptr [rbp - 124]
	lea edx, [rax + 2*rdx]
	mov dword ptr [rbp - 80], edx
	mov edx, dword ptr [rbp - 108]
	lea edx, [rcx + 2*rdx]
	mov dword ptr [rbp - 76], edx
	lea edx, [rax + 2*rsi]
	mov dword ptr [rbp - 72], edx
	mov edx, dword ptr [rbp - 104]
	lea edx, [rcx + 2*rdx]
	mov dword ptr [rbp - 68], edx
	mov edx, dword ptr [rbp - 120]
	lea r9d, [rax + 2*rdx]
	mov edx, dword ptr [rbp - 100]
	lea r10d, [rcx + 2*rdx]
	mov edx, dword ptr [rbp - 116]
	lea r11d, [rax + 2*rdx]
	mov eax, dword ptr [rbp - 96]
	lea r14d, [rcx + 2*rax]
	mov r15d, 65
	xor r12d, r12d
	jmp .L41fb
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L4160:
	mov eax, r13d
	lea rcx, [rip + textures_data_16cad0]
	mov eax, dword ptr [rcx + 4*rax]
	mov ecx, 64
	sub ecx, eax
	mov edi, dword ptr [rbp - 80]
	imul edi, ecx
	mov edx, dword ptr [rbp - 76]
	imul edx, eax
	add edx, edi
	mov edi, dword ptr [rbp - 72]
	imul edi, ecx
	mov r8d, dword ptr [rbp - 68]
	imul r8d, eax
	add r8d, edi
	mov edi, r9d
	imul edi, ecx
	mov ebx, r10d
	imul ebx, eax
	add edi, ebx
	add edi, 32
	lea r8d, [4*r8 + 128]
	and r8d, 4294967040
	sar edi, 6
	or edi, r8d
	shl edx, 10
	add edx, 32768
	and edx, 4294901760
	or edi, edx
	imul ecx, r11d
	imul eax, r14d
	add eax, ecx
	shl eax, 18
	add eax, 8388608
	and eax, 4278190080
	or eax, edi
	add r15d, esi
	mov rcx, qword ptr [rbp - 88]
	mov dword ptr [rcx + 4*r12], eax
	inc r12
	cmp r12, 16
	je .L429b
.L41fb:
	cmp r12, 1
	mov esi, 4
	sbb esi, 0
	mov ebx, esi
	and ebx, 6
	mov edx, r15d
	xor eax, eax
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4220:
	mov ecx, edx
	sar ecx, 6
	movsxd rcx, ecx
	mov rcx, qword ptr [rbp + 8*rcx - 64]
	xor edi, edi
	bt rcx, rdx
	setb dil
	mov ecx, eax
	shl edi, cl
	or edi, r13d
	lea ecx, [rdx + 1]
	mov r13d, ecx
	sar r13d, 6
	movsxd r13, r13d
	mov r8, qword ptr [rbp + 8*r13 - 64]
	xor r13d, r13d
	bt r8, rcx
	setb r13b
	lea ecx, [rax + 1]
	shl r13d, cl
	or r13d, edi
	add eax, 2
	add edx, 2
	cmp eax, ebx
	jne .L4220
	test sil, 1
	je .L4160
	mov ecx, edx
	sar ecx, 6
	movsxd rcx, ecx
	mov rcx, qword ptr [rbp + 8*rcx - 64]
	xor edi, edi
	bt rcx, rdx
	setb dil
	mov ecx, eax
	shl edi, cl
	or r13d, edi
	jmp .L4160
.L429b:
	add rsp, 88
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
	cmp dword ptr [rip + textures_int_1bd844], edi
	je .L42cc
	mov eax, dword ptr [rip + textures_int_1bd848]
	lea ecx, [rax + 1]
	mov dword ptr [rip + textures_int_1bd848], ecx
	cmp eax, 30
	.byte 0x7c,0x58
.L42cc:
	mov dword ptr [rip + textures_int_1bd844], edi
	mov dword ptr [rip + textures_int_1bd848], 0
	mov rax, qword ptr [rip + inside_30]
	cmp rax, 5
	jne .L42f5
	mov al, 1
	xchg byte ptr [rip + byte_480080], al
	test al, al
	.byte 0x74,0x2f
.L42f5:
	mov al, 1
	xchg byte ptr [rip + byte_1bd840], al
	test al, al
	.byte 0x75,0x23
	.size decode_bc_alpha_weighted_block, . - decode_bc_alpha_weighted_block
.endif

// Finds room in the picture atlas pages for a new cache entry.
.ifndef FROM_C_allocate_cache_picture_space
	.section .text.allocate_cache_picture_space,"ax",@progbits
	.globl allocate_cache_picture_space
	.type allocate_cache_picture_space,@function
allocate_cache_picture_space:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, rsi
	movzx eax, word ptr [rdi + 28]
	mov ecx, dword ptr [rdi + 32]
	lea ebx, [rax + 2*rcx]
	add ebx, 3
	and ebx, -4
	movzx eax, word ptr [rdi + 30]
	lea r13d, [rax + 2*rcx]
	add r13d, 15
	and r13d, -16
	cmp dword ptr [rip + int_206470], 2047
	mov edx, dword ptr [rip + int_208488]
	jg .L817f
	lea edi, [rbx + 7]
	mov r8d, edi
	shr r8d, 3
	cmp edi, 2055
	ja .L80a5
	mov esi, r8d
	imul rax, rdx, 544
	lea rcx, [rip + block_205ff0]
	lea r9, [rax + rcx]
	add r9, 24
	mov eax, 2048
	xor r10d, r10d
	xor ecx, ecx
	jmp .L8058
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8030:
	xor r11d, r11d
.L8033:
	cmp r11d, eax
	cmovb eax, r11d
	test r14b, r14b
	cmovne ecx, r10d
	lea r11, [r10 + rsi]
	inc r11
	inc r10
	add r9, 2
	cmp r11, 257
	jae .L80ac
.L8058:
	test eax, eax
	setne r14b
	cmp edi, 8
	jb .L8030
	mov r11d, 0
	test eax, eax
	je .L8033
	xor r12d, r12d
	xor r11d, r11d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8080:
	mov r14d, r11d
	movzx r11d, word ptr [r9 + 2*r12]
	cmp r14d, r11d
	cmova r11d, r14d
	inc r12
	cmp r11d, eax
	setb r14b
	cmp r12, rsi
	jae .L8033
	cmp r11d, eax
	jb .L8080
	jmp .L8033
.L80a5:
	xor ecx, ecx
	mov eax, 2048
.L80ac:
	lea esi, [rax + r13]
	cmp esi, 2048
	ja .L817f
	mov ecx, ecx
	cmp edi, 7
	jbe .L84c4
	mov r8d, r8d
	cmp edi, 128
	jae .L8458
	xor edi, edi
.L80d8:
	mov r10, r8
	mov r9, rdi
	and r10, 3
	je .L8112
	imul r9, rdx, 544
	lea r11, [rip + block_205ff0]
	add r11, r9
	mov r9, rdi
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8100:
	lea ebx, [rcx + r9]
	mov word ptr [r11 + 2*rbx + 24], si
	inc r9
	dec r10
	jne .L8100
.L8112:
	sub rdi, r8
	cmp rdi, -3
	jae .L84c4
	mov rdi, r9
	sub rdi, r8
	imul r10, rdx, 544
	lea r8, [rip + block_205ff0]
	add r8, r10
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8140:
	lea r10d, [rcx + r9]
	mov word ptr [r8 + 2*r10 + 24], si
	lea r10d, [rcx + r9]
	inc r10d
	mov word ptr [r8 + 2*r10 + 24], si
	lea r10d, [rcx + r9 + 2]
	mov word ptr [r8 + 2*r10 + 24], si
	lea r10d, [rcx + r9]
	add r10d, 3
	mov word ptr [r8 + 2*r10 + 24], si
	add r9d, 4
	add rdi, 4
	jne .L8140
	jmp .L84c4
.L817f:
	mov r12d, 1
	sub r12, rdx
	imul rsi, r12, 544
	lea rdx, [rip + block_205ff0]
	mov rax, qword ptr [rsi + rdx + 536]
	test rax, rax
	je .L81bf
	mov rcx, qword ptr [rip + long_206430]
	sub rcx, rax
	cmp rcx, 3
	ja .L81bf
	inc qword ptr [rip + textures_data_206460]
	jmp .L85b2
.L81bf:
	mov qword ptr [rbp - 56], r13
	mov qword ptr [rbp - 48], rsi
	lea r14, [rsi + rdx]
	add r14, 24
	xor r13d, r13d
	mov edx, 512
	mov rdi, r14
	xor esi, esi
	call memset
	mov ecx, dword ptr [rip + int_206470]
	test ecx, ecx
	jle .L8265
	mov rax, qword ptr [rip + long_205fe0]
	shl rcx, 4
	lea rcx, [rcx + 4*rcx]
	xor edx, edx
	xor r13d, r13d
	jmp .L8219
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8210:
	add rdx, 80
	cmp rcx, rdx
	je .L8265
.L8219:
	movsx esi, byte ptr [rax + rdx + 44]
	cmp r12d, esi
	je .L8210
	movsxd rsi, r13d
	inc r13d
	lea rsi, [rsi + 4*rsi]
	shl rsi, 4
	movups xmm0, xmmword ptr [rax + rdx + 64]
	movups xmmword ptr [rax + rsi + 64], xmm0
	movdqu xmm0, xmmword ptr [rax + rdx]
	movups xmm1, xmmword ptr [rax + rdx + 16]
	movups xmm2, xmmword ptr [rax + rdx + 32]
	movups xmm3, xmmword ptr [rax + rdx + 48]
	movups xmmword ptr [rax + rsi + 48], xmm3
	movups xmmword ptr [rax + rsi + 32], xmm2
	movups xmmword ptr [rax + rsi + 16], xmm1
	movdqu xmmword ptr [rax + rsi], xmm0
	jmp .L8210
.L8265:
	mov dword ptr [rip + int_206470], r13d
	lea rdi, [rip + data_206480]
	mov edx, 8192
	xor esi, esi
	call memset
	cmp dword ptr [rip + int_206470], 0
	jle .L82e4
	mov qword ptr [rbp - 64], r15
	xor r13d, r13d
	xor r15d, r15d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L82a0:
	inc r15
	mov rdi, qword ptr [rip + long_205fe0]
	add rdi, r13
	call find_picture_cache_slot
	mov word ptr [rax], r15w
	movsxd rax, dword ptr [rip + int_206470]
	add r13, 80
	cmp r15, rax
	jl .L82a0
	mov dword ptr [rip + int_208488], r12d
	inc qword ptr [rip + block_206458]
	cmp eax, 2047
	mov r15, qword ptr [rbp - 64]
	jle .L82f2
	jmp .L85b2
.L82e4:
	mov dword ptr [rip + int_208488], r12d
	inc qword ptr [rip + block_206458]
.L82f2:
	add ebx, 7
	mov edx, ebx
	shr edx, 3
	cmp ebx, 2055
	ja .L8395
	mov esi, edx
	mov eax, 2048
	xor edi, edi
	xor ecx, ecx
	mov r11, qword ptr [rbp - 56]
	jmp .L8347
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8320:
	xor r8d, r8d
.L8323:
	cmp r8d, eax
	cmovb eax, r8d
	test r9b, r9b
	cmovne ecx, edi
	lea r8, [rdi + rsi]
	inc r8
	inc rdi
	add r14, 2
	cmp r8, 257
	jae .L83a0
.L8347:
	test eax, eax
	setne r9b
	cmp ebx, 8
	jb .L8320
	mov r8d, 0
	test eax, eax
	je .L8323
	xor r10d, r10d
	xor r8d, r8d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8370:
	mov r9d, r8d
	movzx r8d, word ptr [r14 + 2*r10]
	cmp r9d, r8d
	cmova r8d, r9d
	inc r10
	cmp r8d, eax
	setb r9b
	cmp r10, rsi
	jae .L8323
	cmp r8d, eax
	jb .L8370
	jmp .L8323
.L8395:
	xor ecx, ecx
	mov eax, 2048
	mov r11, qword ptr [rbp - 56]
.L83a0:
	add r11d, eax
	cmp r11d, 2048
	ja .L85b2
	mov ecx, ecx
	cmp ebx, 7
	jbe .L8534
	mov edx, edx
	cmp ebx, 128
	jae .L84c9
	xor esi, esi
	lea rbx, [rip + block_205ff0]
	mov r14, qword ptr [rbp - 48]
.L83d6:
	mov r8, rdx
	mov rdi, rsi
	and r8, 3
	je .L8402
	lea r9, [rbx + r14]
	mov rdi, rsi
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L83f0:
	lea r10d, [rcx + rdi]
	mov word ptr [r9 + 2*r10 + 24], r11w
	inc rdi
	dec r8
	jne .L83f0
.L8402:
	sub rsi, rdx
	cmp rsi, -3
	jae .L8534
	mov rsi, rdi
	sub rsi, rdx
	add rbx, r14
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8420:
	lea edx, [rcx + rdi]
	mov word ptr [rbx + 2*rdx + 24], r11w
	lea edx, [rcx + rdi]
	inc edx
	mov word ptr [rbx + 2*rdx + 24], r11w
	lea edx, [rcx + rdi + 2]
	mov word ptr [rbx + 2*rdx + 24], r11w
	lea edx, [rcx + rdi]
	add edx, 3
	mov word ptr [rbx + 2*rdx + 24], r11w
	add edi, 4
	add rsi, 4
	jne .L8420
	jmp .L8534
.L8458:
	lea r9, [r8 - 1]
	xor edi, edi
	mov r10d, r9d
	add r10d, ecx
	jb .L80d8
	shr r9, 32
	jne .L80d8
	mov edi, r8d
	and edi, -16
	movd xmm0, esi
	pshuflw xmm0, xmm0, 0
	pshufd xmm0, xmm0, 0
	xor r9d, r9d
	imul r11, rdx, 544
	lea r10, [rip + block_205ff0]
	add r10, r11
	.byte 0x0f,0x1f,0x40,0x00
.L84a0:
	lea r11d, [rcx + r9]
	movdqu xmmword ptr [r10 + 2*r11 + 24], xmm0
	movdqu xmmword ptr [r10 + 2*r11 + 40], xmm0
	add r9, 16
	cmp rdi, r9
	jne .L84a0
	cmp rdi, r8
	jne .L80d8
.L84c4:
	mov r12, rdx
	jmp .L8537
.L84c9:
	lea rdi, [rdx - 1]
	xor esi, esi
	mov r8d, edi
	add r8d, ecx
	lea rbx, [rip + block_205ff0]
	mov r14, qword ptr [rbp - 48]
	jb .L83d6
	shr rdi, 32
	jne .L83d6
	mov esi, edx
	and esi, -16
	movd xmm0, r11d
	pshuflw xmm0, xmm0, 0
	pshufd xmm0, xmm0, 0
	xor edi, edi
	lea r8, [rbx + r14]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L8510:
	lea r9d, [rcx + rdi]
	movdqu xmmword ptr [r8 + 2*r9 + 24], xmm0
	movdqu xmmword ptr [r8 + 2*r9 + 40], xmm0
	add rdi, 16
	cmp rsi, rdi
	jne .L8510
	cmp rsi, rdx
	jne .L83d6
.L8534:
	mov edx, r12d
.L8537:
	shl ecx, 3
	mov word ptr [r15], cx
	mov word ptr [r15 + 2], ax
	imul rsi, r12, 544
	lea rcx, [rip + block_205ff0]
	cmp qword ptr [rsi + rcx + 16], 0
	je .L8561
.L8559:
	mov byte ptr [r15 + 4], dl
	mov al, 1
	jmp .L85b4
.L8561:
	lea rbx, [rsi + rcx]
	add rbx, 16
	mov rax, qword ptr [rip + long_206438]
	test rax, rax
	je .L85ab
	add rcx, rsi
	mov rdi, qword ptr [rcx]
	test rdi, rdi
	je .L85ab
	mov esi, dword ptr [rcx + 8]
	test esi, esi
	je .L85ab
	call rax
	test rax, rax
	je .L85ab
	mov rdi, rax
	mov esi, 2048
	call resolve_game_picture_handle
	mov qword ptr [rbx], rax
	test rax, rax
	je .L85b2
	mov edx, dword ptr [rip + int_208488]
	jmp .L8559
.L85ab:
	mov qword ptr [rbx], 0
.L85b2:
	xor eax, eax
.L85b4:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size allocate_cache_picture_space, . - allocate_cache_picture_space
.endif

// Rewrites the pixels of an existing cached picture.
.ifndef FROM_C_update_cached_picture_pixels
	.section .text.update_cached_picture_pixels,"ax",@progbits
	.globl update_cached_picture_pixels
	.type update_cached_picture_pixels,@function
update_cached_picture_pixels:
	cmp qword ptr [rip + long_205fe0], 0
	je .L8642
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, esi
	mov rbx, rdx
	call find_picture_cache_slot
	movsx rdx, word ptr [rax]
	xor eax, eax
	test rdx, rdx
	je .L8647
	mov rcx, qword ptr [rip + long_205fe0]
	lea rdx, [rdx + 4*rdx]
	shl rdx, 4
	lea rdi, [rcx + rdx]
	add rdi, -80
	test rdi, rdi
	je .L8647
	add rcx, rdx
	movsx eax, byte ptr [rcx - 36]
	cmp dword ptr [rip + int_208488], eax
	je .L8633
	mov rax, qword ptr [rcx - 24]
	add rax, 4
	cmp rax, qword ptr [rip + long_206430]
	jbe .L8645
.L8633:
	mov esi, r14d
	mov rdx, rbx
	call upload_picture_rows
	mov al, 1
	jmp .L8647
.L8642:
	xor eax, eax
	ret
.L8645:
	xor eax, eax
.L8647:
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size update_cached_picture_pixels, . - update_cached_picture_pixels
.endif

// Copies pixel rows into video memory and flushes the processor cache.
.ifndef FROM_C_upload_picture_rows
	.section .text.upload_picture_rows,"ax",@progbits
	.globl upload_picture_rows
	.type upload_picture_rows,@function
upload_picture_rows:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov ebx, esi
	mov r14, rdi
	movzx eax, word ptr [rdi + 28]
	mov ecx, dword ptr [rdi + 32]
	lea esi, [rax + 2*rcx]
	add esi, 3
	mov r13d, esi
	shr r13d, 2
	cmp esi, 4
	jae .L8690
	mov eax, ebx
	not eax
	test al, 3
	jne .L8781
	jmp .L8869
.L8690:
	mov r8, rdx
	mov dword ptr [rbp - 44], esi
	cmp r13d, 1
	mov dword ptr [rbp - 48], r13d
	mov eax, r13d
	adc eax, 0
	shl rax, 4
	mov qword ptr [rbp - 56], rax
	xor r12d, r12d
	xor r15d, r15d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L86c0:
	movzx eax, word ptr [r14 + 40]
	shr eax, 2
	add eax, r12d
	movzx ecx, word ptr [r14 + 42]
	shr ecx, 2
	add ecx, ebx
	mov edx, eax
	shl edx, 6
	mov esi, eax
	and esi, 4
	shl esi, 7
	movzx edx, dl
	or edx, esi
	mov esi, eax
	and esi, 8
	shl esi, 8
	or edx, esi
	mov esi, ecx
	shl esi, 4
	and esi, 48
	or esi, edx
	mov edx, ecx
	and edx, 4
	shl edx, 6
	or esi, edx
	mov edx, ecx
	and edx, 8
	shl edx, 7
	or esi, edx
	and ecx, 524272
	shr eax, 4
	lea edi, [rax + 2*rcx]
	shl edi, 12
	or edi, esi
	movsx rax, byte ptr [r14 + 44]
	imul rax, rax, 544
	lea rcx, [rip + block_205ff0]
	add rdi, qword ptr [rax + rcx + 16]
	mov esi, r15d
	and esi, -16
	add rsi, r8
	mov edx, 16
	mov r13, rbx
	mov rbx, r8
	call memcpy_import
	mov r8, rbx
	mov rbx, r13
	add r15, 16
	inc r12d
	cmp qword ptr [rbp - 56], r15
	jne .L86c0
	mov eax, ebx
	not eax
	test al, 3
	mov r13d, dword ptr [rbp - 48]
	mov esi, dword ptr [rbp - 44]
	jne .L8781
	cmp esi, 4
	jae .L87a7
	jmp .L8869
.L8781:
	lea eax, [rbx + 1]
	movzx ecx, word ptr [r14 + 30]
	mov edx, dword ptr [r14 + 32]
	lea ecx, [rcx + 2*rdx]
	add ecx, 3
	shr ecx, 2
	cmp eax, ecx
	jne .L8869
	cmp esi, 3
	jbe .L8869
.L87a7:
	and ebx, -4
	cmp r13d, 1
	adc r13d, 0
	xor r15d, r15d
	lea r12, [rip + block_205ff0]
	jmp .L87cc
	.byte 0x66,0x90
.L87c0:
	inc r15d
	cmp r13d, r15d
	je .L8869
.L87cc:
	movsx rax, byte ptr [r14 + 44]
	imul rax, rax, 544
	mov rdi, qword ptr [rax + r12 + 16]
	movzx eax, word ptr [r14 + 40]
	shr eax, 2
	add eax, r15d
	movzx ecx, word ptr [r14 + 42]
	mov esi, ecx
	shr esi, 2
	add esi, ebx
	mov r9d, eax
	shl r9d, 6
	mov edx, esi
	and edx, 4
	shl edx, 6
	mov r10d, eax
	and r10d, 4
	shl r10d, 7
	mov r8d, esi
	and r8d, 8
	shl r8d, 7
	mov r11d, eax
	and r11d, 8
	shl r11d, 8
	movzx r9d, r9b
	or r9d, r10d
	or r9d, r11d
	and ecx, 12
	and esi, 524272
	shr eax, 4
	lea esi, [rax + 2*rsi]
	shl esi, 12
	lea eax, [r9 + 4*rcx]
	or eax, edx
	or eax, r8d
	or eax, esi
	clflush byte ptr [rdi + rax]
	mov rcx, qword ptr [rip + long_1fbc98]
	test rcx, rcx
	je .L87c0
	add rdi, rax
	call rcx
	jmp .L87c0
.L8869:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size upload_picture_rows, . - upload_picture_rows
.endif

// Finds a packed file by path and returns its index only if its picture format is supported.
.ifndef FROM_C_find_loadable_texture_file
	.section .text.find_loadable_texture_file,"ax",@progbits
	.globl find_loadable_texture_file
	.type find_loadable_texture_file,@function
find_loadable_texture_file:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call find_packed_file_index
	mov ebx, eax
	mov edi, eax
	call get_packed_file_entry
	mov rcx, rax
	mov eax, 4294967295
	test rcx, rcx
	je .L10060
	mov edx, dword ptr [rcx + 20]
	cmp edx, 1
	jne .L1002d
	cmp dword ptr [rcx + 12], 7360
	jne .L10060
	movzx edx, word ptr [rcx + 16]
	test dx, dx
	je .L10060
	movzx ecx, word ptr [rcx + 18]
	movzx edx, dx
	cmp edx, 161
	setb dl
	dec ecx
	cmp cx, 92
	setb cl
	and cl, dl
	cmp cl, 1
	je .L1005e
	jmp .L10060
.L1002d:
	mov esi, edx
	and esi, 65534
	cmp esi, 2
	jne .L10060
	lea esi, [rdx - 16777216]
	cmp esi, 268435455
	ja .L10060
	shr edx, 16
	movzx edx, dl
	dec edx
	cmp edx, 15
	ja .L10060
	cmp dword ptr [rcx + 12], 65553
	jae .L10060
.L1005e:
	mov eax, ebx
.L10060:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size find_loadable_texture_file, . - find_loadable_texture_file
.endif

// Sets bit 24 of an id unless it is negative.
.ifndef FROM_C_add_packed_texture_flag
	.section .text.add_packed_texture_flag,"ax",@progbits
	.globl add_packed_texture_flag
	.type add_packed_texture_flag,@function
add_packed_texture_flag:
	push rbp
	mov rbp, rsp
	mov eax, edi
	or eax, 16777216
	test edi, edi
	cmovs eax, edi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size add_packed_texture_flag, . - add_packed_texture_flag
.endif

// Clears bit 24 of an id unless it is negative.
.ifndef FROM_C_strip_packed_texture_flag
	.section .text.strip_packed_texture_flag,"ax",@progbits
	.globl strip_packed_texture_flag
	.type strip_packed_texture_flag,@function
strip_packed_texture_flag:
	push rbp
	mov rbp, rsp
	mov eax, edi
	and eax, 4278190079
	test edi, edi
	cmovs eax, edi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size strip_packed_texture_flag, . - strip_packed_texture_flag
.endif

// Returns width and height of a packed texture id after checking its format.
.ifndef FROM_C_get_packed_texture_size
	.section .text.get_packed_texture_size,"ax",@progbits
	.globl get_packed_texture_size
	.type get_packed_texture_size,@function
get_packed_texture_size:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov rbx, rdx
	mov r14, rsi
	mov r12d, edi
	test edi, edi
	js .L100ef
	and r12d, 2130706431
	cmp r12d, 2097151
	jne .L100ef
	mov word ptr [rbx], 1
	mov word ptr [r14], 1
.L100e7:
	mov r15b, 1
	jmp .L101c1
.L100ef:
	mov edi, r12d
	mov rsi, r14
	mov rdx, rbx
	call get_texture_entry_size
	mov r15b, 1
	test al, al
	jne .L101c1
	lea rsi, [rbp - 80]
	mov edi, r12d
	call get_runtime_texture_info
	test al, al
	je .L1012c
	movzx eax, word ptr [rbp - 56]
	mov word ptr [r14], ax
	movzx eax, word ptr [rbp - 54]
	mov word ptr [rbx], ax
	jmp .L101c1
.L1012c:
	mov edi, r12d
	call get_packed_file_entry
	test rax, rax
	je .L101be
	mov ecx, dword ptr [rax + 20]
	cmp ecx, 1
	jne .L10176
	xor r15d, r15d
	cmp dword ptr [rax + 12], 7360
	jne .L101c1
	movzx ecx, word ptr [rax + 16]
	test cx, cx
	je .L101c1
	movzx edx, cx
	xor r15d, r15d
	cmp edx, 160
	ja .L101c1
	movzx edx, word ptr [rax + 18]
	dec edx
	cmp dx, 91
	jbe .L101ae
	jmp .L101c1
.L10176:
	mov edx, ecx
	and edx, 65534
	cmp edx, 2
	jne .L101be
	lea edx, [rcx - 16777216]
	xor r15d, r15d
	cmp edx, 268435455
	ja .L101c1
	shr ecx, 16
	movzx ecx, cl
	dec ecx
	cmp ecx, 15
	ja .L101c1
	cmp dword ptr [rax + 12], 65552
	ja .L101be
	movzx ecx, word ptr [rax + 16]
.L101ae:
	mov word ptr [r14], cx
	movzx eax, word ptr [rax + 18]
	mov word ptr [rbx], ax
	jmp .L100e7
.L101be:
	xor r15d, r15d
.L101c1:
	mov eax, r15d
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_packed_texture_size, . - get_packed_texture_size
.endif

// Hooked call that copies wanted texture slots into the game's memory and counts them.
.ifndef FROM_C_handle_texture_upload_call
	.section .text.handle_texture_upload_call,"ax",@progbits
	.globl handle_texture_upload_call
	.type handle_texture_upload_call,@function
handle_texture_upload_call:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	inc qword ptr [rip + textures_long_20fbd8]
	xor eax, eax
	test rdi, rdi
	je .L102dc
	test rsi, rsi
	je .L102dc
	test edx, edx
	je .L102dc
	mov r14, rsi
	mov rax, rdi
	mov rdi, rsi
	mov r15d, edx
	mov esi, edx
	call rax
	test rax, rax
	je .L102d4
	mov rbx, rax
	lea rsi, [rax + 24]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	lea rsi, [rbx + 84]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r13d, dword ptr [rbp - 48]
	lea rsi, [rbx + 56]
	lea rdi, [rbp - 48]
	mov edx, 2
	call memcpy_import
	movzx eax, word ptr [rbp - 48]
	cmp eax, 512
	jne .L102cd
	lea rsi, [rbx + 58]
	lea rdi, [rbp - 48]
	mov edx, 2
	call memcpy_import
	movzx eax, word ptr [rbp - 48]
	cmp eax, 512
	jne .L102cd
	add rbx, 63
	lea rdi, [rbp - 48]
	mov edx, 1
	mov rsi, rbx
	call memcpy_import
	lea eax, [r13 - 262145]
	cmp eax, 4294836223
	jb .L102cd
	test r12, r12
	je .L102cd
	cmp byte ptr [rbp - 48], 71
	jne .L102cd
	lea rax, [r12 + r13]
	add rax, -131072
	jmp .L102d6
.L102cd:
	inc qword ptr [rip + textures_data_20fc20]
.L102d4:
	xor eax, eax
.L102d6:
	mov edx, r15d
	mov rsi, r14
.L102dc:
	cmp rax, qword ptr [rip + textures_long_20fbe0]
	.byte 0x0f,0x84,0x7c,0x00,0x00,0x00
	xor ecx, ecx
	lea rdi, [rip + textures_data_20fc30]
	xorps xmm0, xmm0
	jmp .L1030d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10300:
	sub rcx, -128
	cmp rcx, 40960
	je .L10365
.L1030d:
	cmp byte ptr [rcx + rdi], 2
	jne .L1031a
	cmp byte ptr [rcx + rdi + 52], 0
	je .L10345
.L1031a:
	cmp byte ptr [rcx + rdi + 64], 2
	jne .L10300
.L10321:
	cmp byte ptr [rcx + rdi + 116], 0
	jne .L10300
	lea r8, [rcx + rdi]
	add r8, 64
	movaps xmmword ptr [r8 + 48], xmm0
	movaps xmmword ptr [r8 + 32], xmm0
	movaps xmmword ptr [r8 + 16], xmm0
	movaps xmmword ptr [r8], xmm0
	jmp .L10300
.L10345:
	lea r8, [rdi + rcx]
	movaps xmmword ptr [r8 + 48], xmm0
	movaps xmmword ptr [r8 + 32], xmm0
	movaps xmmword ptr [r8 + 16], xmm0
	movaps xmmword ptr [r8], xmm0
	cmp byte ptr [rcx + rdi + 64], 2
	je .L10321
	jmp .L10300
.L10365:
	mov qword ptr [rip + textures_long_20fbe0], rax
	mov qword ptr [rip + textures_long_20fbe8], rsi
	mov dword ptr [rip + textures_int_20fbf0], edx
	cmp qword ptr [rip + textures_long_20fbf8], 0
	jne .L10390
	cmp byte ptr [rip + textures_byte_20fc00], 1
	jne .L104c1
.L10390:
	mov byte ptr [rbp - 48], 0
	mov rax, qword ptr [rip + textures_long_20fbd8]
	sub rax, qword ptr [rip + textures_long_219c30]
	cmp rax, 91
	jb .L10417
	xor eax, eax
	lea rcx, [rip + textures_data_20fc30]
	xorps xmm0, xmm0
	jmp .L103d0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103c0:
	sub rax, -128
	cmp rax, 40960
	je .L104a3
.L103d0:
	cmp byte ptr [rax + rcx], 2
	jne .L103f0
	cmp byte ptr [rax + rcx + 52], 0
	je .L103f0
	lea rdx, [rcx + rax]
	movaps xmmword ptr [rdx + 48], xmm0
	movaps xmmword ptr [rdx + 32], xmm0
	movaps xmmword ptr [rdx + 16], xmm0
	movaps xmmword ptr [rdx], xmm0
.L103f0:
	cmp byte ptr [rax + rcx + 64], 2
	jne .L103c0
	cmp byte ptr [rax + rcx + 116], 0
	je .L103c0
	lea rdx, [rax + rcx]
	add rdx, 64
	movaps xmmword ptr [rdx + 48], xmm0
	movaps xmmword ptr [rdx + 32], xmm0
	movaps xmmword ptr [rdx + 16], xmm0
	movaps xmmword ptr [rdx], xmm0
	jmp .L103c0
.L10417:
	lea rdi, [rbp - 48]
	call find_soft_picture_texture
	test rax, rax
	sete byte ptr [rip + textures_byte_219c40]
	mov qword ptr [rip + textures_long_20fbf8], rax
	cmp byte ptr [rbp - 48], 0
	.byte 0x0f,0x84,0x7f,0x00,0x00,0x00
	inc qword ptr [rip + textures_block_20fc18]
	xor eax, eax
	lea rcx, [rip + textures_data_20fc30]
	xorps xmm0, xmm0
	jmp .L1045c
.L10450:
	sub rax, -128
	cmp rax, 40960
	je .L104ba
.L1045c:
	cmp byte ptr [rax + rcx], 2
	jne .L1047c
	cmp byte ptr [rax + rcx + 52], 0
	je .L1047c
	lea rdx, [rcx + rax]
	movaps xmmword ptr [rdx + 48], xmm0
	movaps xmmword ptr [rdx + 32], xmm0
	movaps xmmword ptr [rdx + 16], xmm0
	movaps xmmword ptr [rdx], xmm0
.L1047c:
	cmp byte ptr [rax + rcx + 64], 2
	jne .L10450
	cmp byte ptr [rax + rcx + 116], 0
	je .L10450
	lea rdx, [rax + rcx]
	add rdx, 64
	movaps xmmword ptr [rdx + 48], xmm0
	movaps xmmword ptr [rdx + 32], xmm0
	movaps xmmword ptr [rdx + 16], xmm0
	movaps xmmword ptr [rdx], xmm0
	jmp .L10450
.L104a3:
	call fill_soft_picture_texture
	mov qword ptr [rip + textures_long_20fbf8], 0
	mov byte ptr [rip + textures_byte_20fc00], 0
.L104ba:
	mov rax, qword ptr [rip + textures_long_20fbe0]
.L104c1:
	test rax, rax
	je .L10687
	lea rbx, [rip + textures_data_20fc65]
	mov r14d, 40960
	jmp .L104ee
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L104e0:
	add rbx, 64
	add r14, -64
	je .L105bc
.L104ee:
	cmp byte ptr [rbx - 53], 2
	jne .L104e0
	cmp byte ptr [rbx - 1], 0
	jne .L104e0
	movzx eax, byte ptr [rbx - 37]
	movzx ecx, byte ptr [rbx - 36]
	mov edx, eax
	and edx, 1
	shl edx, 9
	mov esi, ecx
	and esi, 1
	shl esi, 10
	mov r8d, eax
	and r8d, 2
	shl r8d, 10
	or r8d, edx
	or r8d, esi
	and ecx, -2
	shr eax, 2
	lea edi, [rax + 2*rcx]
	shl edi, 12
	or edi, r8d
	add rdi, qword ptr [rip + textures_long_20fbe0]
	mov edx, 8
	mov rsi, rbx
	call memcmp
	test eax, eax
	je .L104e0
	inc qword ptr [rip + textures_block_20fc18]
	xor eax, eax
	lea rcx, [rip + textures_data_20fc30]
	xorps xmm0, xmm0
	jmp .L1056c
	nop
.L10560:
	sub rax, -128
	cmp rax, 40960
	je .L105bc
.L1056c:
	cmp byte ptr [rax + rcx], 2
	jne .L10579
	cmp byte ptr [rax + rcx + 52], 0
	je .L105a0
.L10579:
	cmp byte ptr [rax + rcx + 64], 2
	jne .L10560
.L10580:
	cmp byte ptr [rax + rcx + 116], 0
	jne .L10560
	lea rdx, [rax + rcx]
	add rdx, 64
	movaps xmmword ptr [rdx + 48], xmm0
	movaps xmmword ptr [rdx + 32], xmm0
	movaps xmmword ptr [rdx + 16], xmm0
	movaps xmmword ptr [rdx], xmm0
	jmp .L10560
.L105a0:
	lea rdx, [rcx + rax]
	movaps xmmword ptr [rdx + 48], xmm0
	movaps xmmword ptr [rdx + 32], xmm0
	movaps xmmword ptr [rdx + 16], xmm0
	movaps xmmword ptr [rdx], xmm0
	cmp byte ptr [rax + rcx + 64], 2
	je .L10580
	jmp .L10560
.L105bc:
	xor r15d, r15d
	lea r12, [rip + textures_data_20fc30]
	lea r13, [rip + textures_long_219c38]
	jmp .L105f9
.L105cf:
	inc qword ptr [rip + textures_data_20fc10]
.L105d6:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbx + 48], xmm0
	movaps xmmword ptr [rbx + 32], xmm0
	movaps xmmword ptr [rbx + 16], xmm0
	movaps xmmword ptr [rbx], xmm0
.L105e8:
	add r15, 64
	cmp r15, 40960
	je .L10687
.L105f9:
	cmp byte ptr [r15 + r12], 1
	jne .L105e8
	mov edi, dword ptr [r15 + r12 + 8]
	call release_unpack_slot
	cmp eax, 1
	je .L105e8
	lea rbx, [r12 + r15]
	movsxd rcx, dword ptr [r15 + r12 + 12]
	mov byte ptr [rcx + r13], 0
	cmp byte ptr [r15 + r12 + 52], 0
	je .L1062f
	cmp qword ptr [rip + textures_long_20fbf8], 0
	je .L105d6
.L1062f:
	cmp eax, 2
	jne .L105cf
	mov rax, qword ptr [rip + textures_long_20fbd0]
	lea rdx, [rax + 245888]
	imul rsi, rcx, 16400
	cmp ecx, 7
	lea r14, [rax + rsi + 131088]
	cmove r14, rdx
	mov edi, dword ptr [r15 + r12 + 4]
	mov eax, 4278190079
	and edi, eax
	call get_packed_file_entry
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	call decode_picture_into_slot
	test al, al
	je .L105cf
	mov byte ptr [rbx], 2
	jmp .L105e8
.L10687:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size handle_texture_upload_call, . - handle_texture_upload_call
.endif

// Tells whether a texture id has a loaded slot or belongs to the mods' texture list.
.ifndef FROM_C_is_packed_texture_ready
	.section .text.is_packed_texture_ready,"ax",@progbits
	.globl is_packed_texture_ready
	.type is_packed_texture_ready,@function
is_packed_texture_ready:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	test edi, edi
	js .L106c8
	mov edi, ebx
	and edi, 2130706431
	call is_overlay_texture_id
	test al, al
	je .L106c8
	add rsp, 8
	pop rbx
	pop rbp
	jmp has_overlay_picture_cache
.L106c8:
	cmp qword ptr [rip + textures_long_20fbe0], 0
	je .L10711
	xor eax, eax
	lea rcx, [rip + textures_data_20fc30]
	jmp .L106ec
	nop dword ptr [rax]
.L106e0:
	sub rax, -128
	cmp rax, 40960
	je .L10711
.L106ec:
	movzx edx, byte ptr [rax + rcx]
	test dl, dl
	je .L106fa
	cmp dword ptr [rax + rcx + 4], ebx
	je .L10709
.L106fa:
	movzx edx, byte ptr [rax + rcx + 64]
	test dl, dl
	je .L106e0
	cmp dword ptr [rax + rcx + 68], ebx
	jne .L106e0
.L10709:
	cmp dl, 2
	sete al
	jmp .L10713
.L10711:
	xor eax, eax
.L10713:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size is_packed_texture_ready, . - is_packed_texture_ready
.endif

// Ensures a slot exists for a packed texture id, loading it if missing.
.ifndef FROM_C_request_packed_texture
	.section .text.request_packed_texture,"ax",@progbits
	.globl request_packed_texture
	.type request_packed_texture,@function
request_packed_texture:
	test edi, edi
	.byte 0x0f,0x88,0x7e,0x00,0x00,0x00
	cmp qword ptr [rip + textures_long_20fbe0], 0
	je .L107a6
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	and edi, 4278190079
	call is_overlay_texture_id
	test al, al
	jne .L107a0
	lea rsi, [rbp - 12]
	lea rdx, [rbp - 10]
	mov edi, ebx
	call get_packed_texture_size
	test al, al
	je .L107a0
	xor eax, eax
	lea rcx, [rip + textures_data_20fc30]
	jmp .L1077c
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10770:
	sub rax, -128
	cmp rax, 40960
	je .L10797
.L1077c:
	cmp byte ptr [rax + rcx], 0
	je .L10788
	cmp dword ptr [rax + rcx + 4], ebx
	je .L107a0
.L10788:
	cmp byte ptr [rax + rcx + 64], 0
	je .L10770
	cmp dword ptr [rax + rcx + 68], ebx
	jne .L10770
	jmp .L107a0
.L10797:
	mov edi, ebx
	xor esi, esi
	call load_packed_texture_slot
.L107a0:
	add rsp, 8
	pop rbx
	pop rbp
.L107a6:
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size request_packed_texture, . - request_packed_texture
.endif

// Allocates one of 640 texture slots and fills it from the packed file.
.ifndef FROM_C_load_packed_texture_slot
	.section .text.load_packed_texture_slot,"ax",@progbits
	.globl load_packed_texture_slot
	.type load_packed_texture_slot,@function
load_packed_texture_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r15d, esi
	mov ebx, edi
	mov r14d, edi
	and r14d, 4278190079
	lea rsi, [rbp - 104]
	mov edi, r14d
	call get_runtime_texture_info
	test al, al
	je .L107f4
	movzx edx, r15b
	lea rsi, [rbp - 104]
	mov edi, ebx
	call upload_packed_texture_data
	jmp .L10bed
.L107f4:
	mov edi, r14d
	call get_packed_file_entry
	mov ecx, dword ptr [rax + 12]
	xor esi, esi
	cmp ecx, 16401
	mov edx, 7
	cmovb rdx, rsi
	lea r12, [rip + textures_long_219c38]
	cmp byte ptr [rdx + r12], 0
	je .L108c8
	lea r13, [rdx + 1]
	cmp r13, 8
	je .L10bed
	cmp byte ptr [r13 + r12], 0
	je .L108cb
	lea r13, [rdx + 2]
	cmp r13, 8
	je .L10bed
	cmp byte ptr [r13 + r12], 0
	je .L108cb
	lea r13, [rdx + 3]
	cmp r13, 8
	je .L10bed
	cmp byte ptr [r13 + r12], 0
	je .L108cb
	lea r13, [rdx + 4]
	cmp r13, 8
	je .L10bed
	cmp byte ptr [r13 + r12], 0
	je .L108cb
	lea r13, [rdx + 5]
	cmp r13, 8
	je .L10bed
	cmp byte ptr [r13 + r12], 0
	je .L108cb
	lea r13, [rdx + 6]
	cmp r13, 8
	je .L10bed
	cmp byte ptr [r13 + r12], 0
	je .L108cb
	add rdx, 7
	cmp rdx, 8
	je .L10bed
	cmp byte ptr [rdx + r12], 0
	mov r13, rdx
	jne .L10bed
	jmp .L108cb
.L108c8:
	mov r13, rdx
.L108cb:
	test r13d, r13d
	js .L10bed
	mov edx, dword ptr [rax + 20]
	cmp edx, 1
	jne .L10930
	mov esi, dword ptr [rax + 16]
	lea edi, [rsi + 31]
	shr edi, 5
	movzx eax, word ptr [rax + 18]
	lea r8d, [rax + 31]
	shr r8d, 5
	mov word ptr [rbp - 44], 0
	mov byte ptr [rbp - 42], dil
	mov byte ptr [rbp - 41], r8b
	cmp ecx, 7360
	jne .L10bed
	test si, si
	je .L10bed
	movzx ecx, si
	cmp ecx, 160
	ja .L10bed
	dec eax
	cmp ax, 91
	jbe .L10983
	jmp .L10bed
.L10930:
	mov eax, edx
	and eax, 65534
	cmp eax, 2
	jne .L10bed
	mov eax, edx
	shr eax, 16
	mov esi, edx
	shr esi, 24
	mov word ptr [rbp - 44], 0
	mov byte ptr [rbp - 42], al
	mov byte ptr [rbp - 41], sil
	lea esi, [rdx - 16777216]
	cmp esi, 268435455
	ja .L10bed
	movzx eax, al
	dec eax
	cmp eax, 15
	ja .L10bed
	cmp ecx, 65553
	jae .L10bed
.L10983:
	cmp dx, 3
	sete cl
	mov eax, ebx
	and eax, 2164260864
	cmp eax, 16777216
	sete al
	or al, cl
	mov rcx, qword ptr [rip + textures_long_20fbf8]
	cmp al, 1
	jne .L109cd
	mov rdx, qword ptr [rip + textures_long_20fbd8]
	mov qword ptr [rip + textures_long_219c30], rdx
	mov byte ptr [rip + textures_byte_20fc00], 1
	test rcx, rcx
	jne .L109cd
	cmp byte ptr [rip + textures_byte_219c40], 0
	je .L10bed
.L109cd:
	test rcx, rcx
	setne cl
	and al, cl
	mov byte ptr [rbp - 45], al
	movzx edx, r15b
	lea rdi, [rbp - 44]
	lea rsi, [rbp - 45]
	call allocate_texture_slot_space
	test al, al
	je .L10bed
	lea rax, [rip + textures_data_20fc70]
	mov ecx, 40960
	mov rdx, qword ptr [rip + textures_long_20fbd8]
	xor r15d, r15d
	jmp .L10a1b
.L10a09:
	test esi, esi
	je .L10a9d
.L10a11:
	sub rax, -128
	add rcx, -128
	je .L10a78
.L10a1b:
	movzx esi, byte ptr [rax - 64]
	cmp esi, 2
	je .L10a2a
	test esi, esi
	jne .L10a50
	jmp .L10a99
.L10a2a:
	mov rsi, qword ptr [rax - 24]
	mov rdi, rdx
	sub rdi, rsi
	cmp rdi, 3
	jb .L10a50
	test r15, r15
	je .L10a45
	cmp rsi, qword ptr [r15 + 40]
	jae .L10a50
.L10a45:
	lea r15, [rax - 64]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L10a50:
	movzx esi, byte ptr [rax]
	cmp esi, 2
	jne .L10a09
	mov rsi, qword ptr [rax + 40]
	mov rdi, rdx
	sub rdi, rsi
	cmp rdi, 3
	jb .L10a11
	test r15, r15
	je .L10a73
	cmp rsi, qword ptr [r15 + 40]
	jae .L10a11
.L10a73:
	mov r15, rax
	jmp .L10a11
.L10a78:
	test r15, r15
	je .L10bed
	xorps xmm0, xmm0
	movups xmmword ptr [r15 + 48], xmm0
	movups xmmword ptr [r15 + 32], xmm0
	movups xmmword ptr [r15 + 16], xmm0
	movups xmmword ptr [r15], xmm0
	jmp .L10aa0
.L10a99:
	add rax, -64
.L10a9d:
	mov r15, rax
.L10aa0:
	mov rax, qword ptr [rip + textures_long_20fbd0]
	lea rcx, [rax + 245888]
	imul rdx, r13, 16400
	cmp r13d, 7
	lea rsi, [rax + rdx + 131088]
	cmove rsi, rcx
	mov edi, r14d
	call unpack_packed_file
	test eax, eax
	js .L10bed
	movzx ecx, byte ptr [rbp - 45]
	movzx edx, byte ptr [rbp - 44]
	movzx esi, byte ptr [rbp - 42]
	add esi, edx
	movzx edi, byte ptr [rbp - 43]
	movzx r8d, byte ptr [rbp - 41]
	add r8d, edi
	xor r9d, r9d
	lea r10, [rip + textures_data_20fc30]
	xorps xmm0, xmm0
	jmp .L10b0d
	.byte 0x66,0x90
.L10b00:
	add r9, 64
	cmp r9, 40960
	je .L10b66
.L10b0d:
	cmp byte ptr [r9 + r10], 0
	je .L10b00
	cmp byte ptr [r9 + r10 + 52], cl
	jne .L10b00
	movzx r11d, byte ptr [r9 + r10 + 16]
	movzx r14d, byte ptr [r9 + r10 + 18]
	add r14d, r11d
	cmp r14d, edx
	jbe .L10b00
	cmp esi, r11d
	jbe .L10b00
	movzx r11d, byte ptr [r9 + r10 + 17]
	movzx r14d, byte ptr [r9 + r10 + 19]
	add r14d, r11d
	cmp r14d, edi
	jbe .L10b00
	cmp r8d, r11d
	jbe .L10b00
	lea r11, [r10 + r9]
	movaps xmmword ptr [r11 + 48], xmm0
	movaps xmmword ptr [r11 + 32], xmm0
	movaps xmmword ptr [r11 + 16], xmm0
	movaps xmmword ptr [r11], xmm0
	jmp .L10b00
.L10b66:
	mov byte ptr [r13 + r12], 1
	mov edx, dword ptr [rbp - 44]
	mov dword ptr [rbp - 104], 0
	mov dword ptr [rbp - 101], 0
	mov rsi, qword ptr [rip + textures_long_20fbd8]
	mov byte ptr [r15], 1
	movzx edi, byte ptr [rbp - 49]
	mov byte ptr [r15 + 3], dil
	movzx edi, word ptr [rbp - 51]
	mov word ptr [r15 + 1], di
	mov dword ptr [r15 + 4], ebx
	mov dword ptr [r15 + 8], eax
	mov dword ptr [r15 + 12], r13d
	mov dword ptr [r15 + 16], edx
	mov qword ptr [r15 + 20], 0
	mov byte ptr [r15 + 28], 0
	mov eax, dword ptr [rbp - 104]
	mov edx, dword ptr [rbp - 101]
	mov dword ptr [r15 + 29], eax
	mov dword ptr [r15 + 32], edx
	mov qword ptr [r15 + 40], rsi
	mov dword ptr [r15 + 48], 0
	mov byte ptr [r15 + 52], cl
	mov qword ptr [r15 + 53], 0
	movzx eax, word ptr [rbp - 48]
	mov word ptr [r15 + 61], ax
	movzx eax, byte ptr [rbp - 46]
	mov byte ptr [r15 + 63], al
.L10bed:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size load_packed_texture_slot, . - load_packed_texture_slot
.endif

// Looks up a loaded texture slot and writes its coordinates into the draw record.
.ifndef FROM_C_fill_packed_texture_quad
	.section .text.fill_packed_texture_quad,"ax",@progbits
	.globl fill_packed_texture_quad
	.type fill_packed_texture_quad,@function
fill_packed_texture_quad:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 112
	mov word ptr [rbp - 36], 0
	mov word ptr [rbp - 34], 0
	cmp qword ptr [rip + textures_long_20fbe0], 0
	je .L10dda
	mov rbx, rsi
	mov r14d, edi
	lea rsi, [rbp - 36]
	lea rdx, [rbp - 34]
	call get_packed_texture_size
	test al, al
	je .L10dda
	lea r15, [rip + textures_data_20fc70]
	mov eax, 40960
	jmp .L10c6a
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10c60:
	sub r15, -128
	add rax, -128
	je .L10c85
.L10c6a:
	cmp byte ptr [r15 - 64], 0
	je .L10c77
	cmp dword ptr [r15 - 60], r14d
	je .L10cbf
.L10c77:
	cmp byte ptr [r15], 0
	je .L10c60
	cmp dword ptr [r15 + 4], r14d
	jne .L10c60
	jmp .L10cc3
.L10c85:
	mov edi, r14d
	and edi, 4278190079
	lea rsi, [rbp - 144]
	call get_runtime_texture_info
	test al, al
	je .L10d3e
	lea rsi, [rbp - 144]
	mov edi, r14d
	mov edx, 1
	call upload_packed_texture_data
	test al, al
	jne .L10d00
	jmp .L10dda
.L10cbf:
	add r15, -64
.L10cc3:
	mov edi, r14d
	and edi, 4278190079
	lea rsi, [rbp - 144]
	call get_runtime_texture_info
	test al, al
	je .L10d39
	mov eax, dword ptr [r15 + 48]
	mov r12b, 1
	cmp eax, dword ptr [rbp - 104]
	je .L10d59
	lea rsi, [rbp - 144]
	mov edi, r14d
	mov edx, 1
	call upload_packed_texture_data
	test al, al
	je .L10d59
.L10d00:
	lea r15, [rip + textures_data_20fc70]
	mov eax, 40960
	jmp .L10d1e
	.byte 0x66,0x90
.L10d10:
	sub r15, -128
	add rax, -128
	je .L10dda
.L10d1e:
	cmp byte ptr [r15 - 64], 0
	je .L10d2b
	cmp dword ptr [r15 - 60], r14d
	je .L10d52
.L10d2b:
	cmp byte ptr [r15], 0
	je .L10d10
	cmp dword ptr [r15 + 4], r14d
	jne .L10d10
	jmp .L10d56
.L10d39:
	xor r12d, r12d
	jmp .L10d59
.L10d3e:
	mov edi, r14d
	mov esi, 1
	call load_packed_texture_slot
	xor eax, eax
	jmp .L10ddc
.L10d52:
	add r15, -64
.L10d56:
	mov r12b, 1
.L10d59:
	mov rcx, qword ptr [rip + textures_long_20fbd8]
	mov qword ptr [r15 + 40], rcx
	movzx eax, byte ptr [r15 + 52]
	test al, al
	je .L10d74
	mov qword ptr [rip + textures_long_219c30], rcx
.L10d74:
	cmp byte ptr [r15], 2
	jne .L10dda
	movq xmm0, qword ptr [r15 + 16]
	pxor xmm1, xmm1
	punpcklbw xmm0, xmm1
	punpcklwd xmm0, xmm1
	pslld xmm0, 5
	cvtdq2ps xmm2, xmm0
	movd xmm0, dword ptr [r15 + 24]
	punpcklwd xmm0, xmm1
	cvtdq2ps xmm3, xmm0
	test al, al
	je .L10de9
	movaps xmmword ptr [rbp - 64], xmm2
	movaps xmmword ptr [rbp - 80], xmm3
	call get_soft_picture_size
	mov eax, eax
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	cmp byte ptr [r15 + 52], 0
	je .L10df3
	movaps xmmword ptr [rbp - 96], xmm1
	call get_soft_picture_dictionary
	movaps xmm1, xmmword ptr [rbp - 96]
	movaps xmm3, xmmword ptr [rbp - 80]
	movaps xmm2, xmmword ptr [rbp - 64]
	jmp .L10e08
.L10dda:
	xor eax, eax
.L10ddc:
	add rsp, 112
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L10de9:
	movss xmm1, dword ptr [rip + int_16c654]
	jmp .L10dfb
.L10df3:
	movaps xmm3, xmmword ptr [rbp - 80]
	movaps xmm2, xmmword ptr [rbp - 64]
.L10dfb:
	mov rax, qword ptr [rip + textures_long_20fbe8]
	mov edx, dword ptr [rip + textures_int_20fbf0]
.L10e08:
	mov qword ptr [rbx], rax
	mov dword ptr [rbx + 8], edx
	mov dword ptr [rbx + 12], 0
	movaps xmm0, xmm2
	addps xmm0, xmm3
	movlhps xmm2, xmm0
	addps xmm2, xmmword ptr [rip + textures_block_16b3e0]
	shufps xmm1, xmm1, 0
	divps xmm2, xmm1
	movups xmmword ptr [rbx + 16], xmm2
	movd xmm0, dword ptr [r15 + 20]
	xorps xmm1, xmm1
	punpcklwd xmm0, xmm1
	movzx eax, word ptr [rbp - 36]
	movd xmm2, eax
	pinsrw xmm2, word ptr [rbp - 34], 1
	cvtdq2ps xmm0, xmm0
	punpcklwd xmm2, xmm1
	cvtdq2ps xmm1, xmm2
	movlhps xmm1, xmm1
	movlhps xmm0, xmm3
	divps xmm0, xmm1
	movups xmmword ptr [rbx + 32], xmm0
	test r12b, r12b
	je .L10e74
	movsd xmm0, qword ptr [rip + block_16b8d0]
	movsd qword ptr [rbx + 40], xmm0
.L10e74:
	movzx eax, byte ptr [r15 + 28]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	divss xmm0, dword ptr [rip + int_16c898]
	movss dword ptr [rbx + 48], xmm0
	mov al, 1
	jmp .L10ddc
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size fill_packed_texture_quad, . - fill_packed_texture_quad
.endif

// Decides the format of an entry and copies its blocks into an existing slot.
.ifndef FROM_C_upload_packed_texture_data
	.section .text.upload_packed_texture_data,"ax",@progbits
	.globl upload_packed_texture_data
	.type upload_packed_texture_data,@function
upload_packed_texture_data:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov ecx, dword ptr [rsi + 20]
	cmp ecx, 1
	jne .L10f10
	mov r8d, dword ptr [rsi + 16]
	lea eax, [r8 + 31]
	shr eax, 5
	movzx ecx, word ptr [rsi + 18]
	lea r9d, [rcx + 31]
	shr r9d, 5
	mov word ptr [rbp - 20], 0
	mov byte ptr [rbp - 18], al
	mov byte ptr [rbp - 17], r9b
	xor eax, eax
	cmp dword ptr [rsi + 12], 7360
	jne .L11203
	test r8w, r8w
	je .L11203
	movzx r8d, r8w
	xor eax, eax
	cmp r8d, 160
	ja .L11203
	dec ecx
	cmp cx, 91
	jbe .L10f69
	jmp .L11203
.L10f10:
	mov eax, ecx
	and eax, 65534
	cmp eax, 2
	jne .L11201
	mov r8d, ecx
	shr r8d, 16
	mov eax, ecx
	shr eax, 24
	mov word ptr [rbp - 20], 0
	mov byte ptr [rbp - 18], r8b
	mov byte ptr [rbp - 17], al
	add ecx, 4278190080
	xor eax, eax
	cmp ecx, 268435455
	ja .L11203
	movzx ecx, r8b
	dec ecx
	cmp ecx, 15
	ja .L11203
	cmp dword ptr [rsi + 12], 131089
	jae .L11203
.L10f69:
	mov rax, qword ptr [rip + textures_long_20fbd8]
	mov qword ptr [rip + textures_long_219c30], rax
	mov byte ptr [rip + textures_byte_20fc00], 1
	mov rax, qword ptr [rip + textures_long_20fbf8]
	test rax, rax
	jne .L10f97
	cmp byte ptr [rip + textures_byte_219c40], 0
	je .L11201
.L10f97:
	mov ebx, edi
	mov r14, rsi
	test rax, rax
	setne byte ptr [rbp - 21]
	movzx edx, dl
	lea rdi, [rbp - 20]
	lea rsi, [rbp - 21]
	call allocate_texture_slot_space
	test al, al
	je .L11201
	movzx eax, byte ptr [rbp - 21]
	movzx esi, byte ptr [rbp - 20]
	movzx edi, byte ptr [rbp - 18]
	add edi, esi
	movzx r8d, byte ptr [rbp - 19]
	movzx r9d, byte ptr [rbp - 17]
	add r9d, r8d
	xor r10d, r10d
	lea r11, [rip + textures_data_20fc30]
	xorps xmm0, xmm0
	mov rdx, r14
	mov ecx, ebx
	jmp .L10ffd
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L10ff0:
	add r10, 64
	cmp r10, 40960
	je .L11051
.L10ffd:
	cmp byte ptr [r10 + r11], 0
	je .L10ff0
	cmp byte ptr [r10 + r11 + 52], al
	jne .L10ff0
	movzx ebx, byte ptr [r10 + r11 + 16]
	movzx r14d, byte ptr [r10 + r11 + 18]
	add r14d, ebx
	cmp r14d, esi
	jbe .L10ff0
	cmp edi, ebx
	jbe .L10ff0
	movzx ebx, byte ptr [r10 + r11 + 17]
	movzx r14d, byte ptr [r10 + r11 + 19]
	add r14d, ebx
	cmp r14d, r8d
	jbe .L10ff0
	cmp r9d, ebx
	jbe .L10ff0
	lea rbx, [r11 + r10]
	movaps xmmword ptr [rbx + 48], xmm0
	movaps xmmword ptr [rbx + 32], xmm0
	movaps xmmword ptr [rbx + 16], xmm0
	movaps xmmword ptr [rbx], xmm0
	jmp .L10ff0
.L11051:
	lea rdi, [rip + textures_data_20fc70]
	mov r8d, 40960
	mov rsi, qword ptr [rip + textures_long_20fbd8]
	xor ebx, ebx
	jmp .L11083
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L11070:
	test r9d, r9d
	je .L1110b
.L11079:
	sub rdi, -128
	add r8, -128
	je .L110ea
.L11083:
	movzx r9d, byte ptr [rdi - 64]
	cmp r9d, 2
	je .L110a0
	test r9d, r9d
	jne .L110c0
	jmp .L11107
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110a0:
	mov r9, qword ptr [rdi - 24]
	mov r10, rsi
	sub r10, r9
	cmp r10, 3
	jb .L110c0
	test rbx, rbx
	je .L110bb
	cmp r9, qword ptr [rbx + 40]
	jae .L110c0
.L110bb:
	lea rbx, [rdi - 64]
	nop
.L110c0:
	movzx r9d, byte ptr [rdi]
	cmp r9d, 2
	jne .L11070
	mov r9, qword ptr [rdi + 40]
	mov r10, rsi
	sub r10, r9
	cmp r10, 3
	jb .L11079
	test rbx, rbx
	je .L110e5
	cmp r9, qword ptr [rbx + 40]
	jae .L11079
.L110e5:
	mov rbx, rdi
	jmp .L11079
.L110ea:
	test rbx, rbx
	je .L11201
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 48], xmm0
	movups xmmword ptr [rbx + 32], xmm0
	movups xmmword ptr [rbx + 16], xmm0
	movups xmmword ptr [rbx], xmm0
	jmp .L1110e
.L11107:
	add rdi, -64
.L1110b:
	mov rbx, rdi
.L1110e:
	lea r8, [rip + textures_data_20fc70]
	mov r9d, 40960
	xor edi, edi
	jmp .L1112a
	nop
.L11120:
	sub r8, -128
	add r9, -128
	je .L1114d
.L1112a:
	cmp byte ptr [r8 - 64], 0
	je .L1113d
	lea r10, [r8 - 64]
	cmp dword ptr [r8 - 60], ecx
	cmove rdi, r10
.L1113d:
	cmp byte ptr [r8], 0
	je .L11120
	cmp dword ptr [r8 + 4], ecx
	cmove rdi, r8
	jmp .L11120
.L1114d:
	mov r8d, dword ptr [rbp - 20]
	mov dword ptr [rbp - 36], 0
	mov dword ptr [rbp - 33], 0
	mov r9d, dword ptr [rdx + 40]
	mov byte ptr [rbx], 2
	movzx r10d, byte ptr [rbp - 25]
	mov byte ptr [rbx + 3], r10b
	movzx r10d, word ptr [rbp - 27]
	mov word ptr [rbx + 1], r10w
	mov dword ptr [rbx + 4], ecx
	mov qword ptr [rbx + 8], 0
	mov dword ptr [rbx + 16], r8d
	mov qword ptr [rbx + 20], 0
	mov byte ptr [rbx + 28], 0
	mov ecx, dword ptr [rbp - 36]
	mov r8d, dword ptr [rbp - 33]
	mov dword ptr [rbx + 29], ecx
	mov dword ptr [rbx + 32], r8d
	mov qword ptr [rbx + 40], rsi
	mov dword ptr [rbx + 48], r9d
	mov byte ptr [rbx + 52], al
	mov qword ptr [rbx + 53], 0
	movzx eax, word ptr [rbp - 24]
	mov word ptr [rbx + 61], ax
	movzx eax, byte ptr [rbp - 22]
	mov byte ptr [rbx + 63], al
	test rdi, rdi
	je .L111db
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 48], xmm0
	movups xmmword ptr [rdi + 32], xmm0
	movups xmmword ptr [rdi + 16], xmm0
	movups xmmword ptr [rdi], xmm0
.L111db:
	mov rsi, qword ptr [rdx + 32]
	mov rdi, rbx
	call decode_picture_into_slot
	mov ecx, eax
	mov al, 1
	test cl, cl
	jne .L11203
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 48], xmm0
	movups xmmword ptr [rbx + 32], xmm0
	movups xmmword ptr [rbx + 16], xmm0
	movups xmmword ptr [rbx], xmm0
.L11201:
	xor eax, eax
.L11203:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size upload_packed_texture_data, . - upload_packed_texture_data
.endif

// Copies the texture upload counters into the caller's record.
.ifndef FROM_C_get_texture_upload_stats
	.section .text.get_texture_upload_stats,"ax",@progbits
	.globl get_texture_upload_stats
	.type get_texture_upload_stats,@function
get_texture_upload_stats:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	movups xmm0, xmmword ptr [rip + textures_block_20fc18]
	movups xmmword ptr [rdi + 16], xmm0
	movups xmm0, xmmword ptr [rip + textures_block_20fc08]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x66,0x90
	.size get_texture_upload_stats, . - get_texture_upload_stats
.endif

// Clears all texture slots, pages and counters.
.ifndef FROM_C_reset_packed_texture_slots
	.section .text.reset_packed_texture_slots,"ax",@progbits
	.globl reset_packed_texture_slots
	.type reset_packed_texture_slots,@function
reset_packed_texture_slots:
	push rbp
	mov rbp, rsp
	mov eax, 576
	lea rcx, [rip + textures_data_20fc30]
	xorps xmm0, xmm0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11250:
	movaps xmmword ptr [rax + rcx - 528], xmm0
	movaps xmmword ptr [rax + rcx - 544], xmm0
	movaps xmmword ptr [rax + rcx - 560], xmm0
	movaps xmmword ptr [rax + rcx - 576], xmm0
	movaps xmmword ptr [rax + rcx - 512], xmm0
	movaps xmmword ptr [rax + rcx - 496], xmm0
	movaps xmmword ptr [rax + rcx - 480], xmm0
	movaps xmmword ptr [rax + rcx - 464], xmm0
	movaps xmmword ptr [rax + rcx - 448], xmm0
	movaps xmmword ptr [rax + rcx - 432], xmm0
	movaps xmmword ptr [rax + rcx - 416], xmm0
	movaps xmmword ptr [rax + rcx - 400], xmm0
	movaps xmmword ptr [rax + rcx - 384], xmm0
	movaps xmmword ptr [rax + rcx - 368], xmm0
	movaps xmmword ptr [rax + rcx - 352], xmm0
	movaps xmmword ptr [rax + rcx - 336], xmm0
	movaps xmmword ptr [rax + rcx - 272], xmm0
	movaps xmmword ptr [rax + rcx - 288], xmm0
	movaps xmmword ptr [rax + rcx - 304], xmm0
	movaps xmmword ptr [rax + rcx - 320], xmm0
	movaps xmmword ptr [rax + rcx - 208], xmm0
	movaps xmmword ptr [rax + rcx - 224], xmm0
	movaps xmmword ptr [rax + rcx - 240], xmm0
	movaps xmmword ptr [rax + rcx - 256], xmm0
	movaps xmmword ptr [rax + rcx - 192], xmm0
	movaps xmmword ptr [rax + rcx - 176], xmm0
	movaps xmmword ptr [rax + rcx - 160], xmm0
	movaps xmmword ptr [rax + rcx - 144], xmm0
	movaps xmmword ptr [rax + rcx - 128], xmm0
	movaps xmmword ptr [rax + rcx - 112], xmm0
	movaps xmmword ptr [rax + rcx - 96], xmm0
	movaps xmmword ptr [rax + rcx - 80], xmm0
	movaps xmmword ptr [rax + rcx - 64], xmm0
	movaps xmmword ptr [rax + rcx - 48], xmm0
	movaps xmmword ptr [rax + rcx - 32], xmm0
	movaps xmmword ptr [rax + rcx - 16], xmm0
	movaps xmmword ptr [rax + rcx + 48], xmm0
	movaps xmmword ptr [rax + rcx + 32], xmm0
	movaps xmmword ptr [rax + rcx + 16], xmm0
	movaps xmmword ptr [rax + rcx], xmm0
	add rax, 640
	cmp rax, 41536
	jne .L11250
	mov qword ptr [rip + textures_long_219c38], 0
	mov qword ptr [rip + textures_long_20fbf8], 0
	mov qword ptr [rip + textures_long_20fbe0], 0
	mov qword ptr [rip + textures_long_219c30], 0
	mov byte ptr [rip + textures_byte_219c40], 0
	mov byte ptr [rip + textures_byte_20fc00], 0
	mov qword ptr [rip + textures_long_20fbd8], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rip + textures_block_20fc08], xmm0
	movups xmmword ptr [rip + textures_block_20fc18], xmm0
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_packed_texture_slots, . - reset_packed_texture_slots
.endif

// Computes the memory address of a tile inside a tiled texture atlas.
.ifndef FROM_C_compute_tiled_texel_address
	.section .text.compute_tiled_texel_address,"ax",@progbits
	.globl compute_tiled_texel_address
	.type compute_tiled_texel_address,@function
compute_tiled_texel_address:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edx
	mov r14d, esi
	movzx eax, byte ptr [rdi + 16]
	lea r15d, [r14 + 8*rax]
	movzx eax, byte ptr [rdi + 17]
	lea r13d, [rbx + 8*rax]
	cmp byte ptr [rdi + 52], 0
	je .L1146c
	mov r12, qword ptr [rip + textures_long_20fbf8]
	call get_soft_picture_size
	mov ecx, ebx
	shl ecx, 4
	mov edx, r14d
	shl edx, 6
	and ebx, 4
	shl ebx, 6
	and r14d, 4
	shl r14d, 7
	mov esi, r13d
	and esi, 8
	shl esi, 7
	mov edi, r15d
	and edi, 8
	shl edi, 8
	movzx edx, dl
	or edx, r14d
	and ecx, 48
	or ecx, edx
	or ecx, ebx
	or ecx, edi
	or ecx, esi
	shr r13d, 4
	shr eax, 6
	imul eax, r13d
	shr r15d, 4
	add r15d, eax
	shl r15d, 12
	or r15d, ecx
	jmp .L114d2
.L1146c:
	mov r12, qword ptr [rip + textures_long_20fbe0]
	mov edx, r14d
	and edx, 1
	shl ebx, 4
	mov eax, r13d
	shr eax, 2
	mov ecx, r13d
	and ecx, 4
	shl ecx, 6
	mov esi, r15d
	and esi, 8
	shl esi, 6
	and r13d, 8
	shl r13d, 7
	mov edi, r15d
	and edi, 16
	shl edi, 7
	and r14d, 6
	shl r14d, 5
	lea edx, [r14 + 8*rdx]
	and ebx, 48
	or ebx, edx
	or ebx, esi
	or ebx, edi
	or ebx, r13d
	or ebx, ecx
	and eax, 1048572
	shr r15d, 5
	add r15d, eax
	shl r15d, 12
	add r15d, ebx
.L114d2:
	mov eax, r15d
	add rax, r12
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size compute_tiled_texel_address, . - compute_tiled_texel_address
.endif

// Chooses how to copy or decode a picture of a given format into an atlas slot.
.ifndef FROM_C_decode_picture_into_slot
	.section .text.decode_picture_into_slot,"ax",@progbits
	.globl decode_picture_into_slot
	.type decode_picture_into_slot,@function
decode_picture_into_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp word ptr [rdx + 20], 1
	jne .L11565
	mov eax, dword ptr [rdx + 16]
	mov dword ptr [rdi + 20], 0
	mov dword ptr [rdi + 24], eax
	mov qword ptr [rdi + 28], 255
	movzx eax, byte ptr [rdi + 18]
	shl eax, 3
	movzx edx, byte ptr [rdi + 19]
	shl edx, 3
	mov r9d, 2164260864
	and r9d, dword ptr [rdi + 4]
	cmp eax, 40
	mov ecx, 40
	cmovb ecx, eax
	cmp edx, 23
	mov r8d, 23
	cmovb r8d, edx
	cmp r9d, 16777216
	jne .L11612
	xor edx, edx
	mov r9d, 40
	call compress_picture_into_slot
	jmp .L11622
.L11565:
	mov r14, rdx
	lea rax, [rdi + 20]
	mov edx, 16
	mov r15, rdi
	mov rdi, rax
	mov rbx, rsi
	call memcpy_import
	movzx r9d, word ptr [r15 + 24]
	xor eax, eax
	test r9d, r9d
	je .L11628
	mov rdi, r15
	movzx r8d, word ptr [r15 + 26]
	test r8w, r8w
	je .L11628
	add r9d, 3
	shr r9d, 2
	movzx eax, byte ptr [rdi + 18]
	shl eax, 3
	cmp r9d, eax
	ja .L11626
	add r8d, 3
	shr r8d, 2
	movzx eax, byte ptr [rdi + 19]
	shl eax, 3
	cmp r8d, eax
	ja .L11626
	mov edx, r8d
	imul edx, r9d
	movzx eax, word ptr [r14 + 20]
	cmp eax, 3
	sete cl
	add cl, 3
	shl edx, cl
	add edx, 16
	cmp edx, dword ptr [r14 + 12]
	jne .L11626
	mov ecx, 2164260864
	and ecx, dword ptr [rdi + 4]
	cmp ecx, 16777216
	jne .L11633
	xor edx, edx
	cmp eax, 3
	sete dl
	mov rsi, rbx
	add rsi, 16
	mov ecx, r9d
	call compress_picture_into_slot
	jmp .L11622
.L11612:
	mov edx, ecx
	mov ecx, r8d
	mov r8d, 40
.L1161d:
	call copy_blocks_into_tiles
.L11622:
	mov al, 1
	jmp .L11628
.L11626:
	xor eax, eax
.L11628:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L11633:
	mov rsi, rbx
	add rsi, 16
	cmp eax, 3
	jne .L11652
	cmp byte ptr [rdi + 52], 0
	jne .L11652
	mov edx, r9d
	mov ecx, r8d
	call convert_blocks_into_tiles
	jmp .L11622
.L11652:
	mov edx, r9d
	mov ecx, r8d
	mov r8d, r9d
	jmp .L1161d
	nop dword ptr [rax]
	.size decode_picture_into_slot, . - decode_picture_into_slot
.endif

// Decodes source picture blocks and builds mip levels in the atlas slot.
.ifndef FROM_C_compress_picture_into_slot
	.section .text.compress_picture_into_slot,"ax",@progbits
	.globl compress_picture_into_slot
	.type compress_picture_into_slot,@function
compress_picture_into_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov dword ptr [rbp - 44], ecx
	mov dword ptr [rbp - 52], edx
	mov qword ptr [rbp - 112], rsi
	mov qword ptr [rbp - 88], rdi
	mov rax, qword ptr [rip + textures_long_20fbd0]
	mov qword ptr [rbp - 72], rax
	mov dword ptr [rbp - 48], r8d
	test r8d, r8d
	je .L11841
	movzx eax, byte ptr [rbp - 52]
	add eax, 3
	mov dword ptr [rbp - 76], eax
	mov eax, r9d
	mov qword ptr [rbp - 96], rax
	mov r15d, dword ptr [rbp - 44]
	mov eax, dword ptr [rbp - 48]
	mov qword ptr [rbp - 104], rax
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	lea r14, [rbp - 176]
	jmp .L116e8
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L116d0:
	mov rcx, qword ptr [rbp - 64]
	inc rcx
	mov rax, rcx
	mov qword ptr [rbp - 64], rcx
	cmp rcx, qword ptr [rbp - 104]
	je .L11841
.L116e8:
	cmp dword ptr [rbp - 44], 0
	je .L116d0
	mov rbx, qword ptr [rbp - 64]
	mov r13, rbx
	imul r13, qword ptr [rbp - 96]
	imul rbx, r15
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11710:
	lea edi, [r12 + r13]
	mov ecx, dword ptr [rbp - 76]
	shl edi, cl
	add rdi, qword ptr [rbp - 112]
	cmp byte ptr [rbp - 52], 0
	je .L11730
	mov rsi, r14
	call decode_bc_alpha_weighted_block
	jmp .L11738
	nop dword ptr [rax]
.L11730:
	mov rsi, r14
	call decode_bc1_color_block
.L11738:
	xor eax, eax
	movdqa xmm4, xmmword ptr [rip + block_16c1d0]
	movdqa xmm5, xmmword ptr [rip + textures_block_16b3f0]
	pxor xmm6, xmm6
	.byte 0x66,0x90
.L11750:
	movdqa xmm2, xmmword ptr [rbp + 4*rax - 176]
	movdqa xmm3, xmm2
	psrld xmm3, 24
	movdqa xmm0, xmm2
	psrld xmm0, 16
	pand xmm0, xmm4
	pmaddwd xmm0, xmm3
	pshuflw xmm0, xmm0, 232
	pshufhw xmm0, xmm0, 232
	pshufd xmm0, xmm0, 232
	pmulhuw xmm0, xmm5
	psrlw xmm0, 7
	movdqa xmm1, xmm2
	psrld xmm1, 8
	pand xmm1, xmm4
	pmaddwd xmm1, xmm3
	pshuflw xmm1, xmm1, 232
	pshufhw xmm1, xmm1, 232
	pshufd xmm1, xmm1, 232
	pmulhuw xmm1, xmm5
	psrlw xmm1, 7
	pand xmm2, xmm4
	pmaddwd xmm2, xmm3
	pshuflw xmm2, xmm2, 232
	pshufhw xmm2, xmm2, 232
	pshufd xmm2, xmm2, 232
	pmulhuw xmm2, xmm5
	psrlw xmm2, 7
	pxor xmm3, xmm3
	punpcklwd xmm3, xmm0
	pmaxsw xmm0, xmm1
	punpcklwd xmm1, xmm6
	pmaxsw xmm0, xmm2
	punpcklwd xmm2, xmm6
	punpcklwd xmm0, xmm0
	pslld xmm0, 24
	por xmm2, xmm3
	pslld xmm1, 8
	por xmm1, xmm2
	por xmm1, xmm0
	movdqa xmmword ptr [rbp + 4*rax - 176], xmm1
	add rax, 4
	cmp rax, 16
	jne .L11750
	lea esi, [r12 + rbx]
	shl esi, 4
	add rsi, qword ptr [rbp - 72]
	mov rdi, r14
	call encode_bc_texture_block
	inc r12
	cmp r12, r15
	jne .L11710
	jmp .L116d0
.L11841:
	mov rdi, qword ptr [rbp - 88]
	cmp byte ptr [rdi + 52], 0
	je .L11863
	mov byte ptr [rdi + 28], -1
	mov rsi, qword ptr [rbp - 72]
	mov edx, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 48]
	mov r8d, edx
	call copy_blocks_into_tiles
	jmp .L11876
.L11863:
	mov byte ptr [rdi + 29], -1
	mov rsi, qword ptr [rbp - 72]
	mov edx, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 48]
	call convert_blocks_into_tiles
.L11876:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size compress_picture_into_slot, . - compress_picture_into_slot
.endif

// Copies compressed blocks row by row into the tiled memory and flushes them.
.ifndef FROM_C_copy_blocks_into_tiles
	.section .text.copy_blocks_into_tiles,"ax",@progbits
	.globl copy_blocks_into_tiles
	.type copy_blocks_into_tiles,@function
copy_blocks_into_tiles:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov dword ptr [rbp - 52], r8d
	mov r12d, ecx
	mov dword ptr [rbp - 44], edx
	mov r13, rsi
	mov r14, rdi
	movzx ebx, byte ptr [rdi + 52]
	add rdi, 53
	mov edx, 8
	call memcpy_import
	mov dword ptr [rbp - 48], r12d
	test r12d, r12d
	je .L119bb
	mov qword ptr [rbp - 64], r14
	mov qword ptr [rbp - 80], r13
	cmp bl, 1
	mov eax, 4
	sbb eax, 0
	mov dword ptr [rbp - 56], eax
	movzx eax, bl
	lea rax, [8*rax + 8]
	mov qword ptr [rbp - 72], rax
	xor r15d, r15d
	xor r13d, r13d
	mov ebx, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 64]
	jmp .L1191d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11910:
	inc r13d
	add r15d, dword ptr [rbp - 52]
	cmp r13d, dword ptr [rbp - 48]
	je .L11961
.L1191d:
	test ebx, ebx
	je .L11910
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11930:
	mov rdi, r14
	mov esi, r12d
	mov edx, r13d
	call compute_tiled_texel_address
	lea esi, [r15 + r12]
	mov ecx, dword ptr [rbp - 56]
	shl esi, cl
	add rsi, qword ptr [rbp - 80]
	mov rdi, rax
	mov rdx, qword ptr [rbp - 72]
	call memcpy_import
	inc r12d
	cmp ebx, r12d
	jne .L11930
	jmp .L11910
.L11961:
	xor ebx, ebx
	mov r15, qword ptr [rbp - 64]
	mov r14d, dword ptr [rbp - 44]
	jmp .L11978
	nop dword ptr [rax]
.L11970:
	add ebx, 4
	cmp ebx, dword ptr [rbp - 48]
	jae .L119bb
.L11978:
	test r14d, r14d
	je .L11970
	xor r12d, r12d
	jmp .L11998
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11990:
	inc r12d
	cmp r14d, r12d
	je .L11970
.L11998:
	mov rdi, r15
	mov esi, r12d
	mov edx, ebx
	call compute_tiled_texel_address
	clflush byte ptr [rax]
	mov rcx, qword ptr [rip + long_1fbc98]
	test rcx, rcx
	je .L11990
	mov rdi, rax
	call rcx
	jmp .L11990
.L119bb:
	mfence
	inc qword ptr [rip + textures_block_20fc08]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size copy_blocks_into_tiles, . - copy_blocks_into_tiles
.endif

// Converts blocks to another format and writes them into the tiled memory.
.ifndef FROM_C_convert_blocks_into_tiles
	.section .text.convert_blocks_into_tiles,"ax",@progbits
	.globl convert_blocks_into_tiles
	.type convert_blocks_into_tiles,@function
convert_blocks_into_tiles:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov qword ptr [rbp - 120], rsi
	movzx eax, byte ptr [rdi + 29]
	mov qword ptr [rbp - 56], rdi
	mov byte ptr [rdi + 28], al
	test ecx, ecx
	je .L11b6c
	mov r13d, edx
	mov edx, eax
	shr dl
	cmp al, 2
	movzx eax, dl
	mov edx, 1
	cmovae edx, eax
	movzx eax, dl
	mov dword ptr [rbp - 68], eax
	mov rax, qword ptr [rbp - 56]
	add rax, 53
	mov qword ptr [rbp - 104], rax
	mov eax, r13d
	mov dword ptr [rbp - 60], ecx
	mov ecx, ecx
	mov qword ptr [rbp - 96], rcx
	mov qword ptr [rbp - 112], rax
	shl rax, 4
	mov qword ptr [rbp - 88], rax
	xor eax, eax
	lea r14, [rbp - 128]
	xor ecx, ecx
	mov qword ptr [rbp - 48], rcx
	xor r12d, r12d
	mov dword ptr [rbp - 64], r13d
	jmp .L11a83
	.byte 0x66,0x90
.L11a60:
	inc r12
	mov rax, qword ptr [rbp - 48]
	add rax, qword ptr [rbp - 88]
	mov qword ptr [rbp - 48], rax
	mov rax, qword ptr [rbp - 80]
	dec eax
	cmp r12, qword ptr [rbp - 96]
	mov r13d, dword ptr [rbp - 64]
	je .L11b0c
.L11a83:
	mov eax, eax
	mov qword ptr [rbp - 80], rax
	test r13d, r13d
	je .L11a60
	mov r15, qword ptr [rbp - 48]
	xor r13d, r13d
	jmp .L11acc
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11aa0:
	mov rdi, qword ptr [rbp - 56]
	mov esi, r13d
	mov edx, r12d
	call compute_tiled_texel_address
	mov edx, 8
	mov rdi, rax
	mov rsi, r14
	call memcpy_import
	inc r13
	add r15, 16
	cmp qword ptr [rbp - 112], r13
	je .L11a60
.L11acc:
	mov edi, r15d
	and edi, -16
	add rdi, qword ptr [rbp - 120]
	lea rbx, [rbp - 192]
	mov rsi, rbx
	call decode_bc_alpha_weighted_block
	mov rdi, rbx
	mov esi, dword ptr [rbp - 68]
	mov rdx, r14
	call decode_bc7_like_block
	cmp qword ptr [rbp - 80], r13
	jne .L11aa0
	mov edx, 8
	mov rdi, qword ptr [rbp - 104]
	mov rsi, r14
	call memcpy_import
	jmp .L11aa0
.L11b0c:
	mov r15d, dword ptr [rbp - 60]
	test r15d, r15d
	je .L11b6c
	xor ebx, ebx
	jmp .L11b28
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L11b20:
	add ebx, 4
	cmp ebx, r15d
	jae .L11b6c
.L11b28:
	test r13d, r13d
	je .L11b20
	xor r14d, r14d
	jmp .L11b48
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11b40:
	inc r14d
	cmp r13d, r14d
	je .L11b20
.L11b48:
	mov rdi, qword ptr [rbp - 56]
	mov esi, r14d
	mov edx, ebx
	call compute_tiled_texel_address
	clflush byte ptr [rax]
	mov rcx, qword ptr [rip + long_1fbc98]
	test rcx, rcx
	je .L11b40
	mov rdi, rax
	call rcx
	jmp .L11b40
.L11b6c:
	mfence
	inc qword ptr [rip + textures_block_20fc08]
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size convert_blocks_into_tiles, . - convert_blocks_into_tiles
.endif

// Tries several tile sizes to find space for a new texture slot.
.ifndef FROM_C_allocate_texture_slot_space
	.section .text.allocate_texture_slot_space,"ax",@progbits
	.globl allocate_texture_slot_space
	.type allocate_texture_slot_space,@function
allocate_texture_slot_space:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12d, edx
	mov r14, rsi
	mov rbx, rdi
	movzx ecx, byte ptr [rdi + 2]
	movzx r8d, byte ptr [rdi + 3]
	movzx r13d, byte ptr [rsi]
	mov esi, r13d
	call evict_and_place_texture_slot
	mov r15b, 1
	test al, al
	jne .L11be1
	movzx edx, r12b
	mov rdi, rbx
	mov esi, r13d
	mov ecx, 1
	mov r8d, 1
	call evict_and_place_texture_slot
	test al, al
	je .L11bf3
.L11be1:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11bf3:
	xor r15d, r15d
	cmp byte ptr [r14], 0
	je .L11be1
	test r12b, r12b
	je .L11be1
	mov byte ptr [r14], 0
	movzx ecx, byte ptr [rbx + 2]
	movzx r8d, byte ptr [rbx + 3]
	mov rdi, rbx
	xor esi, esi
	mov edx, 1
	call evict_and_place_texture_slot
	mov r15b, 1
	test al, al
	jne .L11be1
	mov rdi, rbx
	xor esi, esi
	mov edx, 1
	mov ecx, 1
	mov r8d, 1
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.byte 0xeb,0x07
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size allocate_texture_slot_space, . - allocate_texture_slot_space
.endif

// Searches the 640 slots for a free place in a page, evicting old ones.
.ifndef FROM_C_evict_and_place_texture_slot
	.section .text.evict_and_place_texture_slot,"ax",@progbits
	.globl evict_and_place_texture_slot
	.type evict_and_place_texture_slot,@function
evict_and_place_texture_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov dword ptr [rbp - 60], r8d
	mov dword ptr [rbp - 68], ecx
	mov dword ptr [rbp - 64], edx
	mov ebx, esi
	movzx eax, byte ptr [rdi + 2]
	mov byte ptr [rbp - 42], al
	mov qword ptr [rbp - 96], rdi
	movzx eax, byte ptr [rdi + 3]
	mov byte ptr [rbp - 41], al
	lea rdi, [rip + textures_data_219c42]
	mov edx, 2048
	xor esi, esi
	call memset
	mov dword ptr [rbp - 56], ebx
	test ebx, ebx
	je .L11cc7
	call get_soft_picture_size
	mov r12d, eax
	shr r12d, 5
	dec r12d
	call get_soft_picture_size
	shr eax, 5
	dec eax
	shl r12, 6
	lea rcx, [rip + textures_data_219c42]
	add r12, rcx
	mov word ptr [r12 + 2*rax], 65535
.L11cc7:
	movzx r12d, byte ptr [rbp - 42]
	movzx eax, byte ptr [rbp - 41]
	mov qword ptr [rbp - 80], rax
	xor eax, eax
	lea rcx, [rip + textures_data_20fc30]
	jmp .L11cf6
	nop
.L11ce0:
	inc rax
	cmp rax, 640
	lea rcx, [rip + textures_data_20fc30]
	je .L11dff
.L11cf6:
	mov rdx, rax
	shl rdx, 6
	cmp byte ptr [rdx + rcx], 0
	je .L11ce0
	lea rcx, [rip + textures_data_20fc30]
	mov esi, dword ptr [rbp - 56]
	cmp byte ptr [rdx + rcx + 52], sil
	jne .L11ce0
	lea rcx, [rip + textures_data_20fc30]
	movzx ecx, byte ptr [rdx + rcx + 19]
	test rcx, rcx
	je .L11ce0
	lea rsi, [rip + textures_data_20fc30]
	movzx r14d, byte ptr [rdx + rsi + 17]
	add rcx, r14
	movzx r15d, byte ptr [rdx + rsi + 16]
	movzx edi, byte ptr [rdx + rsi + 18]
	mov r8, rdi
	add r8, r15
	lea r9d, [rax + 1]
	lea r10, [r15 + 1]
	cmp r8, r10
	cmova r10, r8
	sub r10, r15
	mov r11, r10
	and r11, -16
	lea rbx, [r11 + r15]
	movd xmm0, r9d
	pshuflw xmm0, xmm0, 0
	pshufd xmm0, xmm0, 0
	mov edx, r14d
	shl edx, 6
	lea rsi, [rdx + 2*r15]
	lea r13, [rip + textures_data_219c42]
	add r13, rsi
	add r13, 16
	lea rsi, [rip + textures_data_219c42]
	add rdx, rsi
	jmp .L11db4
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11da0:
	inc r14
	add r13, 64
	add rdx, 64
	cmp r14, rcx
	jae .L11ce0
.L11db4:
	test dil, dil
	je .L11da0
	mov rsi, r15
	cmp r10, 16
	jb .L11df0
	xor esi, esi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11dd0:
	movdqu xmmword ptr [r13 + 2*rsi - 16], xmm0
	movdqu xmmword ptr [r13 + 2*rsi], xmm0
	add rsi, 16
	cmp r11, rsi
	jne .L11dd0
	mov rsi, rbx
	cmp r10, r11
	je .L11da0
	nop
.L11df0:
	mov word ptr [rdx + 2*rsi], r9w
	inc rsi
	cmp rsi, r8
	jb .L11df0
	jmp .L11da0
.L11dff:
	mov esi, 16
	cmp byte ptr [rbp - 56], 0
	je .L11e14
	call get_soft_picture_size
	mov esi, eax
	shr esi, 5
.L11e14:
	xor ecx, ecx
	mov edx, 0
	mov rax, qword ptr [rbp - 80]
	cmp esi, eax
	mov r15, qword ptr [rbp - 96]
	jb .L11f8f
	mov r9d, eax
	imul r9d, r12d
	mov r10, qword ptr [rip + textures_long_20fbd8]
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	xor eax, eax
	mov qword ptr [rbp - 88], rax
	jmp .L11e61
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11e50:
	add ecx, dword ptr [rbp - 60]
	mov rax, qword ptr [rbp - 80]
	add eax, ecx
	cmp eax, esi
	ja .L11fa5
.L11e61:
	cmp esi, r12d
	jb .L11e50
	xor r14d, r14d
	jmp .L11e9c
.L11e6b:
	mov byte ptr [r15], r14b
	mov byte ptr [r15 + 1], cl
	movzx eax, byte ptr [rbp - 42]
	mov byte ptr [r15 + 2], al
	movzx eax, byte ptr [rbp - 41]
	mov byte ptr [r15 + 3], al
	mov al, 1
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 88], r11
	.byte 0x0f,0x1f,0x40,0x00
.L11e90:
	add r14d, dword ptr [rbp - 68]
	lea eax, [r14 + r12]
	cmp eax, esi
	ja .L11e50
.L11e9c:
	test r9d, r9d
	je .L11f72
	mov bl, 1
	xor edi, edi
	xor r11d, r11d
	mov r13b, 1
	jmp .L11edc
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11ec0:
	xor ebx, ebx
.L11ec2:
	shl rax, 6
	mov rax, qword ptr [rax + r8 + 40]
	cmp rax, r11
	cmova r11, rax
	xor r13d, r13d
.L11ed5:
	inc edi
	cmp r9d, edi
	je .L11f40
.L11edc:
	mov eax, edi
	xor edx, edx
	div r12d
	add eax, ecx
	add edx, r14d
	shl rax, 6
	lea r8, [rip + textures_data_219c42]
	add rax, r8
	movzx eax, word ptr [rax + 2*rdx]
	test eax, eax
	je .L11ed5
	cmp eax, 65535
	je .L11e90
	dec eax
	test bl, 1
	lea r8, [rip + textures_data_20fc30]
	je .L11ec0
	mov rdx, rax
	shl rdx, 6
	cmp byte ptr [rdx + r8], 2
	jne .L11ec0
	mov rbx, r10
	sub rbx, qword ptr [rdx + r8 + 40]
	cmp rbx, 3
	setae bl
	jmp .L11ec2
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11f40:
	test r13b, 1
	jne .L11f72
	cmp byte ptr [rbp - 64], 0
	je .L11e90
	and bl, 1
	je .L11e90
	test byte ptr [rbp - 56], 1
	je .L11e6b
	cmp r11, qword ptr [rbp - 88]
	jae .L11e90
	jmp .L11e6b
.L11f72:
	mov byte ptr [r15], r14b
	mov byte ptr [r15 + 1], cl
	movzx eax, byte ptr [rbp - 42]
	mov byte ptr [r15 + 2], al
	movzx eax, byte ptr [rbp - 41]
	mov byte ptr [r15 + 3], al
	mov cl, 1
.L11f8b:
	mov rdx, qword ptr [rbp - 56]
.L11f8f:
	or cl, dl
	and cl, 1
	mov eax, ecx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11fa5:
	xor ecx, ecx
	jmp .L11f8b
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size evict_and_place_texture_slot, . - evict_and_place_texture_slot
.endif

// Allocates the texture staging buffer and flags a failure.
.ifndef FROM_C_allocate_texture_staging_memory
	.section .text.allocate_texture_staging_memory,"ax",@progbits
	.globl allocate_texture_staging_memory
	.type allocate_texture_staging_memory,@function
allocate_texture_staging_memory:
	push rbp
	mov rbp, rsp
	mov edi, 311440
	call malloc
	mov qword ptr [rip + textures_long_20fbd0], rax
	test rax, rax
	je .L11fda
	mov edx, 311440
	mov rdi, rax
	xor esi, esi
	pop rbp
	jmp memset
.L11fda:
	mov byte ptr [rip + byte_2056c1], 1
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
	.size allocate_texture_staging_memory, . - allocate_texture_staging_memory
.endif

// Stores the game functions and a callback for drawing game textures.
.ifndef FROM_C_set_texture_dictionary_functions
	.section .text.set_texture_dictionary_functions,"ax",@progbits
	.globl set_texture_dictionary_functions
	.type set_texture_dictionary_functions,@function
set_texture_dictionary_functions:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 16]
	mov qword ptr [rip + textures_long_21acb0], rax
	movups xmm0, xmmword ptr [rdi]
	movups xmmword ptr [rip + textures_block_21aca0], xmm0
	mov qword ptr [rip + textures_long_21acb8], rsi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_texture_dictionary_functions, . - set_texture_dictionary_functions
.endif

// Finds or adds a game texture by hash and loads it under a lock.
.ifndef FROM_C_request_game_texture
	.section .text.request_game_texture,"ax",@progbits
	.globl request_game_texture
	.type request_game_texture,@function
request_game_texture:
	test rsi, rsi
	je .L147e7
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, edx
	mov r14, rsi
	mov ebx, edi
	mov rdi, rsi
	call strlen
	xor ecx, ecx
	test ebx, ebx
	je .L149e7
	cmp qword ptr [rip + textures_block_21aca0], 0
	je .L149e7
	cmp rax, 511
	ja .L149e7
	mov edx, dword ptr [rip + textures_int_21acc8]
	test edx, edx
	jle .L147ec
	lea rcx, [8*rdx]
	lea rsi, [rip + textures_data_21ace0]
	xor edi, edi
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L147c0:
	mov r12, qword ptr [rdi + rsi]
	cmp dword ptr [r12 + 16], ebx
	je .L147d7
	add rdi, 8
	cmp rcx, rdi
	jne .L147c0
	xor r12d, r12d
.L147d7:
	test r15b, r15b
	je .L147f4
.L147dc:
	test r12, r12
	jne .L148d3
	jmp .L1482a
.L147e7:
	xor ecx, ecx
	mov eax, ecx
	ret
.L147ec:
	xor r12d, r12d
	test r15b, r15b
	jne .L147dc
.L147f4:
	test r12, r12
	je .L1481a
	cmp byte ptr [r12 + 24], 0
	je .L148d3
	cmp dword ptr [rip + textures_int_21acc0], 895
	jg .L149e5
	jmp .L148d3
.L1481a:
	cmp dword ptr [rip + textures_int_21acc0], 895
	jg .L149e5
.L1482a:
	cmp edx, 1023
	jg .L14892
	mov r13, rax
	mov edi, 1704
	call malloc
	test rax, rax
	je .L14881
	mov r12, rax
	mov edx, 1704
	mov rdi, rax
	xor esi, esi
	call memset
	lea rax, [rip + textures_data_1be010]
	mov qword ptr [r12], rax
	movsxd rax, dword ptr [rip + textures_int_21acc8]
	lea ecx, [rax + 1]
	mov dword ptr [rip + textures_int_21acc8], ecx
	lea rcx, [rip + textures_data_21ace0]
	mov qword ptr [rcx + 8*rax], r12
	mov rax, r13
	jmp .L148d3
.L14881:
	mov edx, dword ptr [rip + textures_int_21acc8]
	test edx, edx
	mov rax, r13
	jle .L149e5
.L14892:
	mov ecx, edx
	cmp edx, 1
	jne .L149f8
	xor edx, edx
	xor r12d, r12d
.L148a2:
	test cl, 1
	je .L148ca
	lea rcx, [rip + textures_data_21ace0]
	mov rcx, qword ptr [rcx + 8*rdx]
	cmp dword ptr [rcx + 16], 0
	jne .L148ca
	test r12, r12
	je .L148c7
	mov edx, dword ptr [rcx + 20]
	cmp edx, dword ptr [r12 + 20]
	jae .L148ca
.L148c7:
	mov r12, rcx
.L148ca:
	test r12, r12
	je .L149e5
.L148d3:
	mov r13, rax
	cmp dword ptr [r12 + 16], 0
	mov eax, dword ptr [rip + textures_int_21acc0]
	je .L14927
	movzx ecx, byte ptr [r12 + 24]
	xor ecx, 1
	sub eax, ecx
	mov ecx, r15d
	xor cl, 1
	movzx ecx, cl
	add ecx, eax
	mov dword ptr [rip + textures_int_21acc0], ecx
	mov byte ptr [r12 + 24], r15b
	movsxd rax, dword ptr [r12 + 28]
	shl rax, 9
	lea rdi, [r12 + rax]
	add rdi, 168
	mov rsi, r14
	call strcmp
	test eax, eax
	jne .L1493d
	jmp .L149a1
.L14927:
	mov ecx, r15d
	xor cl, 1
	movzx ecx, cl
	add eax, ecx
	mov dword ptr [rip + textures_int_21acc0], eax
	mov byte ptr [r12 + 24], r15b
.L1493d:
	mov eax, dword ptr [r12 + 28]
	mov ecx, eax
	inc ecx
	movsxd rcx, ecx
	imul rcx, rcx, 1431655766
	mov rdx, rcx
	shr rdx, 63
	shr rcx, 32
	add ecx, edx
	lea ecx, [rcx + 2*rcx]
	neg ecx
	add eax, ecx
	inc eax
	mov dword ptr [r12 + 28], eax
	cdqe
	shl rax, 9
	lea rdi, [r12 + rax]
	add rdi, 168
	mov rdx, r13
	inc rdx
	mov rsi, r14
	call memcpy_import
	movsxd rax, dword ptr [r12 + 28]
	shl rax, 9
	add rax, r12
	add rax, 168
	mov qword ptr [r12 + 8], rax
.L149a1:
	mov dword ptr [r12 + 16], ebx
	mov r14d, 304
	mov rdi, qword ptr [rip + textures_block_21aca0]
	add rdi, r14
	call qword ptr [rip + textures_data_21aca8]
	mov rdi, r12
	call load_game_texture_dictionary
	mov r15d, eax
	add r14, qword ptr [rip + textures_block_21aca0]
	mov rdi, r14
	call qword ptr [rip + textures_long_21acb0]
	mov cl, 1
	test r15b, r15b
	jne .L149e7
	mov edi, ebx
	call release_game_texture
.L149e5:
	xor ecx, ecx
.L149e7:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	mov eax, ecx
	ret
.L149f8:
	mov esi, ecx
	and esi, 2147483646
	xor edx, edx
	lea rdi, [rip + textures_data_21ace0]
	xor r12d, r12d
	jmp .L14a20
	.byte 0x66,0x90
.L14a10:
	mov r12, r8
.L14a13:
	add rdx, 2
	cmp rsi, rdx
	je .L148a2
.L14a20:
	mov r8, qword ptr [rdi + 8*rdx]
	cmp dword ptr [r8 + 16], 0
	jne .L14a3e
	test r12, r12
	je .L14a3b
	mov r9d, dword ptr [r8 + 20]
	cmp r9d, dword ptr [r12 + 20]
	jae .L14a3e
.L14a3b:
	mov r12, r8
.L14a3e:
	mov r8, qword ptr [rdi + 8*rdx + 8]
	cmp dword ptr [r8 + 16], 0
	jne .L14a13
	test r12, r12
	je .L14a10
	mov r9d, dword ptr [r8 + 20]
	cmp r9d, dword ptr [r12 + 20]
	jb .L14a10
	jmp .L14a13
	.byte 0x0f,0x1f,0x40,0x00
	.size request_game_texture, . - request_game_texture
.endif

// Walks a texture dictionary in the game's memory and creates its pictures.
.ifndef FROM_C_load_game_texture_dictionary
	.section .text.load_game_texture_dictionary,"ax",@progbits
	.globl load_game_texture_dictionary
	.type load_game_texture_dictionary,@function
load_game_texture_dictionary:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	mov rbx, rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 192], xmm0
	mov r14, qword ptr [rip + textures_block_21aca0]
	lea rsi, [r14 + 280]
	lea rdi, [rbp - 336]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 336]
	lea rsi, [r14 + 248]
	lea rdi, [rbp - 336]
	mov edx, 8
	call memcpy_import
	mov r13, qword ptr [rbp - 336]
	lea rsi, [r14 + 56]
	lea rdi, [rbp - 336]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 336]
	lea rsi, [r14 + 88]
	lea rdi, [rbp - 336]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 336]
	mov qword ptr [rbp - 120], rax
	lea rsi, [r14 + 276]
	lea rdi, [rbp - 336]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 336]
	mov qword ptr [rbp - 104], rax
	lea rsi, [r14 + 8]
	lea rdi, [rbp - 336]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 336]
	mov dword ptr [rbp - 84], eax
	lea rsi, [r14 + 64]
	lea rdi, [rbp - 336]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 336]
	mov qword ptr [rbp - 152], rax
	add r14, 68
	lea rdi, [rbp - 336]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	lea rax, [r12 - 65536]
	shr rax, 16
	xor r14d, r14d
	cmp rax, 2147483646
	ja .L15476
	mov eax, r12d
	and eax, 7
	jne .L15476
	movabs rcx, 140737488289792
	lea rax, [r13 - 65536]
	cmp rax, rcx
	jae .L15476
	mov eax, r13d
	and eax, 7
	jne .L15476
	lea rax, [r15 - 65536]
	cmp rax, rcx
	jae .L15476
	mov eax, r15d
	and eax, 7
	jne .L15476
	mov rdx, qword ptr [rbp - 120]
	lea rax, [rdx - 65536]
	cmp rax, rcx
	jae .L15476
	mov eax, edx
	and eax, 7
	jne .L15476
	mov qword ptr [rbp - 144], r15
	mov rax, qword ptr [rbp - 104]
	dec eax
	mov r15d, 0
	cmp eax, 65535
	ja .L15479
	mov eax, dword ptr [rbp - 336]
	mov dword ptr [rbp - 128], eax
	mov qword ptr [rbp - 80], rbx
	lea rax, [rbx + 48]
	mov qword ptr [rbp - 200], rax
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	lea rbx, [rbp - 56]
	xor r14d, r14d
	mov qword ptr [rbp - 136], r12
	mov qword ptr [rbp - 96], r13
	jmp .L14c7c
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14c60:
	mov r14, qword ptr [rbp - 112]
	inc r14
	cmp r14, qword ptr [rbp - 104]
	mov r12, qword ptr [rbp - 136]
	mov r13, qword ptr [rbp - 96]
	je .L14fc1
.L14c7c:
	lea rsi, [r12 + 8*r14]
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	shr rsi, 29
	movabs rax, 34359738360
	and rsi, rax
	add rsi, r13
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	mov qword ptr [rbp - 112], r14
	jae .L14c60
	mov eax, esi
	and eax, 7
	jne .L14c60
	mov edx, 16
	mov rdi, rbx
	call memcpy_import
	mov r15, qword ptr [rbp - 56]
	shr r15, 32
	lea eax, [r15 - 1]
	cmp eax, 65535
	ja .L14c60
	mov r14, qword ptr [rbp - 48]
	lea rax, [r14 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L14c60
	mov eax, r14d
	and eax, 7
	jne .L14c60
	add r14, 4
	xor r12d, r12d
	mov qword ptr [rbp - 72], r15
	jmp .L14d63
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14d40:
	mov rbx, r15
	mov r14, r13
	mov r15, qword ptr [rbp - 72]
	cmp r15d, 65536
	ja .L14c60
.L14d57:
	inc r12
	cmp r12, r15
	jae .L14c60
.L14d63:
	mov r13, r14
	lea rsi, [r14 + 8*r12]
	mov edx, 4
	mov r15, rbx
	mov rdi, rbx
	call memcpy_import
	mov ebx, dword ptr [rbp - 56]
	sub ebx, dword ptr [rbp - 84]
	mov r14d, ebx
	and r14d, 4194303
	cmp r14d, 4194303
	je .L14d40
	cmp r14d, dword ptr [rbp - 128]
	jae .L14d40
	mov esi, r14d
	shr esi, 3
	add rsi, qword ptr [rbp - 120]
	mov edx, 1
	mov rdi, r15
	call memcpy_import
	movzx eax, byte ptr [rbp - 56]
	and ebx, 7
	bt eax, ebx
	jae .L14d40
	mov esi, r14d
	imul rsi, qword ptr [rbp - 152]
	add rsi, qword ptr [rbp - 144]
	mov edx, 8
	mov rdi, r15
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	mov rbx, r15
	jae .L14f53
	mov eax, esi
	and eax, 7
	jne .L14f53
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	mov r14, r13
	mov r15, qword ptr [rbp - 72]
	jae .L14fa3
	mov eax, esi
	and eax, 7
	jne .L14fa3
	mov edx, 16
	mov rdi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 168], rax
	mov qword ptr [rbp - 160], rcx
	lea edx, [rax - 1]
	cmp edx, 1048575
	ja .L14fa3
	mov edx, eax
	shr edx
	and edx, 1431655765
	mov esi, eax
	sub esi, edx
	mov edx, esi
	and edx, 858993459
	shr esi, 2
	and esi, 858993459
	add esi, edx
	mov edx, esi
	shr edx, 4
	add edx, esi
	and edx, 252645135
	imul edx, edx, 16843009
	shr edx, 24
	cmp edx, 1
	ja .L14fa3
	lea rdx, [rcx - 65536]
	movabs rsi, 140737488289792
	cmp rdx, rsi
	jae .L14fa3
	and ecx, 7
	jne .L14fa3
	cmp dword ptr [rbp - 192], eax
	jae .L14eef
	movups xmm0, xmmword ptr [rbp - 168]
	movaps xmmword ptr [rbp - 192], xmm0
.L14eef:
	mov rax, qword ptr [rbp - 80]
	mov esi, dword ptr [rax + 16]
	lea rdi, [rbp - 168]
	xor edx, edx
	call lookup_paged_hash_entry
	test rax, rax
	je .L14fa3
	mov ecx, 8
	cmp dword ptr [rbp - 64], 8
	je .L14fa9
	mov r13, rax
	add r13, 8
	mov rcx, qword ptr [rbp - 80]
	cmp qword ptr [rax + 8], rcx
	jne .L14f62
	mov eax, dword ptr [rcx + 32]
	mov rcx, qword ptr [rbp - 200]
	test eax, eax
	jle .L14f4f
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L14f40:
	cmp qword ptr [rcx - 8], r13
	je .L14f77
	add rcx, 16
	dec rax
	jne .L14f40
.L14f4f:
	xor eax, eax
	jmp .L14f7a
.L14f53:
	mov rax, qword ptr [rbp - 64]
	mov ecx, eax
	mov r14, r13
	mov r15, qword ptr [rbp - 72]
	jmp .L14fa9
.L14f62:
	mov esi, 16
	mov rdi, rax
	call qword ptr [rip + textures_long_21acb8]
	mov rcx, r13
	test al, al
	je .L14fa3
.L14f77:
	mov rax, qword ptr [rcx]
.L14f7a:
	mov rdx, qword ptr [rbp - 64]
	movsxd rcx, edx
	inc edx
	shl rcx, 4
	mov qword ptr [rbp + rcx - 336], r13
	mov qword ptr [rbp + rcx - 328], rax
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [r13], rax
	mov ecx, edx
	jmp .L14fa9
.L14fa3:
	mov rax, qword ptr [rbp - 64]
	mov ecx, eax
.L14fa9:
	mov eax, ecx
	mov qword ptr [rbp - 64], rax
	cmp r15d, 65536
	jbe .L14d57
	jmp .L14c60
.L14fc1:
	mov r14d, dword ptr [rbp - 192]
	mov r15, qword ptr [rbp - 64]
	test r15d, r15d
	jne .L15018
	test r14d, r14d
	mov rbx, qword ptr [rbp - 80]
	je .L15479
	mov esi, dword ptr [rbx + 16]
	lea rdi, [rbp - 192]
	mov rdx, rbx
	call find_texture_dictionary_entry
	test rax, rax
	je .L15021
.L14ff5:
	mov qword ptr [rbp - 336], rax
	mov qword ptr [rbp - 328], 0
	mov r14d, 1
	mov r15d, 1
	jmp .L15479
.L15018:
	mov rbx, qword ptr [rbp - 80]
	jmp .L15479
.L15021:
	mov r14, qword ptr [rip + textures_block_21aca0]
	lea rsi, [r14 + 280]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 56]
	lea rsi, [r14 + 248]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov r13, qword ptr [rbp - 56]
	lea rsi, [r14 + 56]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 112], rax
	lea rsi, [r14 + 88]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 128], rax
	lea rsi, [r14 + 276]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	mov qword ptr [rbp - 104], rax
	lea rsi, [r14 + 8]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	mov dword ptr [rbp - 84], eax
	lea rsi, [r14 + 64]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	mov qword ptr [rbp - 152], rax
	add r14, 68
	lea rdi, [rbp - 56]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	lea rax, [r12 - 65536]
	xor r15d, r15d
	mov r14d, 1
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L15479
	mov eax, r12d
	and eax, 7
	jne .L15479
	lea rax, [r13 - 65536]
	cmp rax, rcx
	jae .L15479
	mov eax, r13d
	and eax, 7
	jne .L15479
	mov rdx, qword ptr [rbp - 112]
	lea rax, [rdx - 65536]
	cmp rax, rcx
	jae .L15479
	mov eax, edx
	and eax, 7
	jne .L15479
	mov rdx, qword ptr [rbp - 128]
	lea rax, [rdx - 65536]
	cmp rax, rcx
	jae .L15479
	mov eax, edx
	and eax, 7
	jne .L15479
	mov rax, qword ptr [rbp - 104]
	dec eax
	cmp eax, 65535
	ja .L15479
	mov eax, dword ptr [rbp - 56]
	mov dword ptr [rbp - 64], eax
	xor eax, eax
	mov qword ptr [rbp - 96], rax
	xor eax, eax
	mov qword ptr [rbp - 144], r12
	mov qword ptr [rbp - 136], r13
	jmp .L151cf
.L151ac:
	mov rax, qword ptr [rbp - 120]
	inc rax
	cmp rax, qword ptr [rbp - 104]
	mov rbx, qword ptr [rbp - 80]
	mov r12, qword ptr [rbp - 144]
	mov r13, qword ptr [rbp - 136]
	je .L15469
.L151cf:
	mov qword ptr [rbp - 120], rax
	lea rsi, [r12 + 8*rax]
	mov edx, 8
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	shr rsi, 29
	movabs rax, 34359738360
	and rsi, rax
	add rsi, r13
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L151ac
	mov eax, esi
	and eax, 7
	jne .L151ac
	mov edx, 16
	mov rdi, rbx
	call memcpy_import
	mov r12, qword ptr [rbp - 56]
	shr r12, 32
	lea eax, [r12 - 1]
	cmp eax, 65535
	ja .L151ac
	mov r13, qword ptr [rbp - 48]
	lea rax, [r13 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L151ac
	mov eax, r13d
	and eax, 7
	jne .L151ac
	add r13, 4
	mov r15d, 1
	mov qword ptr [rbp - 72], r12
.L1528f:
	mov edx, 4
	mov rdi, rbx
	mov rsi, r13
	call memcpy_import
	mov ebx, dword ptr [rbp - 56]
	sub ebx, dword ptr [rbp - 84]
	mov r12d, ebx
	and r12d, 4194303
	cmp r12d, 4194303
	je .L15429
	cmp r12d, dword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 128]
	jae .L15429
	mov esi, r12d
	shr esi, 3
	add rsi, rax
	mov edx, 1
	lea rdi, [rbp - 56]
	call memcpy_import
	movzx eax, byte ptr [rbp - 56]
	and ebx, 7
	bt eax, ebx
	jae .L15429
	mov esi, r12d
	imul rsi, qword ptr [rbp - 152]
	add rsi, qword ptr [rbp - 112]
	mov edx, 8
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L15457
	mov eax, esi
	and eax, 7
	jne .L15457
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	mov r12, qword ptr [rbp - 72]
	jae .L15431
	mov eax, esi
	and eax, 7
	jne .L15431
	mov edx, 16
	mov rdi, rbx
	call memcpy_import
	mov rcx, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 168], rcx
	mov qword ptr [rbp - 160], rax
	lea edx, [rcx - 1]
	cmp edx, 1048575
	ja .L15431
	mov edx, ecx
	shr edx
	and edx, 1431655765
	sub ecx, edx
	mov edx, ecx
	and edx, 858993459
	shr ecx, 2
	and ecx, 858993459
	add ecx, edx
	mov edx, ecx
	shr edx, 4
	add edx, ecx
	and edx, 252645135
	imul ecx, edx, 16843009
	shr ecx, 24
	cmp ecx, 1
	mov rcx, qword ptr [rbp - 96]
	ja .L15431
	lea rdx, [rax - 65536]
	movabs rsi, 140737488289792
	cmp rdx, rsi
	jae .L15431
	and eax, 7
	jne .L15431
	test rcx, rcx
	jne .L15431
	mov rdx, qword ptr [rbp - 80]
	mov esi, dword ptr [rdx + 16]
	lea rdi, [rbp - 168]
	call find_texture_dictionary_entry
	mov qword ptr [rbp - 96], rax
	cmp r12d, 65536
	jbe .L1543e
	jmp .L151ac
.L15429:
	lea rbx, [rbp - 56]
	mov r12, qword ptr [rbp - 72]
.L15431:
	cmp r12d, 65536
	ja .L151ac
.L1543e:
	add r13, 8
	lea rax, [r15 + 1]
	cmp r15, r12
	mov r15, rax
	jb .L1528f
	jmp .L151ac
.L15457:
	mov r12, qword ptr [rbp - 72]
	cmp r12d, 65536
	jbe .L1543e
	jmp .L151ac
.L15469:
	mov rax, qword ptr [rbp - 96]
	test rax, rax
	jne .L14ff5
.L15476:
	xor r15d, r15d
.L15479:
	lea rdi, [rbx + 40]
	lea rsi, [rbp - 336]
	mov edx, 128
	call memcpy_import
	mov dword ptr [rbx + 32], r15d
	test r15d, r15d
	setne cl
	test r14d, r14d
	sete al
	or al, cl
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size load_game_texture_dictionary, . - load_game_texture_dictionary
.endif

// Removes a loaded game texture entry and frees its pictures.
.ifndef FROM_C_release_game_texture
	.section .text.release_game_texture,"ax",@progbits
	.globl release_game_texture
	.type release_game_texture,@function
release_game_texture:
	test edi, edi
	je .L15ad1
	mov eax, dword ptr [rip + textures_int_21acc8]
	test eax, eax
	jle .L15ad1
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	shl rax, 3
	xor ecx, ecx
	lea rdx, [rip + textures_data_21ace0]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15500:
	mov r12, qword ptr [rcx + rdx]
	cmp dword ptr [r12 + 16], edi
	je .L15519
	add rcx, 8
	cmp rax, rcx
	jne .L15500
	jmp .L15ac3
.L15519:
	mov eax, 304
	mov rdi, qword ptr [rip + textures_block_21aca0]
	add rdi, rax
	call qword ptr [rip + textures_data_21aca8]
	mov r14, qword ptr [rip + textures_block_21aca0]
	lea rsi, [r14 + 280]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 56]
	lea rsi, [r14 + 248]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 64], rax
	lea rsi, [r14 + 56]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 72], rax
	lea rsi, [r14 + 88]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 80], rax
	lea rsi, [r14 + 276]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	mov qword ptr [rbp - 104], rax
	lea rsi, [r14 + 8]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	mov dword ptr [rbp - 96], eax
	lea rsi, [r14 + 64]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	mov qword ptr [rbp - 120], rax
	add r14, 68
	lea rdi, [rbp - 56]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	mov qword ptr [rbp - 112], rbx
	lea rax, [rbx - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L15a7d
	mov rax, qword ptr [rbp - 112]
	and eax, 7
	jne .L15a7d
	movabs rcx, 140737488289792
	mov rax, qword ptr [rbp - 64]
	add rax, -65536
	cmp rax, rcx
	jae .L15a7d
	mov rax, qword ptr [rbp - 64]
	and eax, 7
	jne .L15a7d
	mov rax, qword ptr [rbp - 72]
	add rax, -65536
	cmp rax, rcx
	jae .L15a7d
	mov rax, qword ptr [rbp - 72]
	and eax, 7
	jne .L15a7d
	mov rax, qword ptr [rbp - 80]
	add rax, -65536
	cmp rax, rcx
	jae .L15a7d
	mov rax, qword ptr [rbp - 80]
	and eax, 7
	jne .L15a7d
	mov rax, qword ptr [rbp - 104]
	dec eax
	cmp eax, 65535
	ja .L15a7d
	mov eax, dword ptr [rbp - 56]
	mov dword ptr [rbp - 92], eax
	xor ecx, ecx
	jmp .L156c1
	.byte 0x66,0x90
.L156b0:
	mov rcx, qword ptr [rbp - 128]
	inc rcx
	cmp rcx, qword ptr [rbp - 104]
	je .L15a7d
.L156c1:
	mov rax, qword ptr [rbp - 112]
	mov qword ptr [rbp - 128], rcx
	lea rsi, [rax + 8*rcx]
	mov edx, 8
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	shr rax, 32
	mov rcx, qword ptr [rbp - 64]
	lea rsi, [rcx + 8*rax]
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L156b0
	mov eax, esi
	and eax, 7
	jne .L156b0
	mov edx, 16
	lea rdi, [rbp - 56]
	call memcpy_import
	mov rbx, qword ptr [rbp - 56]
	shr rbx, 32
	lea eax, [rbx - 1]
	cmp eax, 65535
	ja .L156b0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 88], rax
	add rax, -65536
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L156b0
	mov rax, qword ptr [rbp - 88]
	and eax, 7
	jne .L156b0
	add qword ptr [rbp - 88], 4
	xor r14d, r14d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15780:
	mov rax, qword ptr [rbp - 88]
	lea rsi, [rax + 8*r14]
	mov edx, 4
	lea rdi, [rbp - 56]
	call memcpy_import
	mov r13d, dword ptr [rbp - 56]
	sub r13d, dword ptr [rbp - 96]
	mov r15d, r13d
	and r15d, 4194303
	cmp r15d, 4194303
	je .L15a60
	cmp r15d, dword ptr [rbp - 92]
	jae .L15a60
	mov esi, r15d
	shr esi, 3
	add rsi, qword ptr [rbp - 80]
	mov edx, 1
	lea rdi, [rbp - 56]
	call memcpy_import
	movzx eax, byte ptr [rbp - 56]
	and r13d, 7
	bt eax, r13d
	jae .L15a60
	mov esi, r15d
	imul rsi, qword ptr [rbp - 120]
	add rsi, qword ptr [rbp - 72]
	mov edx, 8
	lea rdi, [rbp - 56]
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L15a60
	mov eax, esi
	and eax, 7
	jne .L15a60
	mov edx, 8
	lea rdi, [rbp - 56]
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L15a60
	mov eax, esi
	and eax, 7
	jne .L15a60
	mov edx, 16
	lea rdi, [rbp - 56]
	call memcpy_import
	mov rcx, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 144], rcx
	mov qword ptr [rbp - 136], rax
	lea edx, [rcx - 1]
	cmp edx, 1048575
	ja .L15a60
	mov edx, ecx
	shr edx
	and edx, 1431655765
	sub ecx, edx
	mov edx, ecx
	and edx, 858993459
	shr ecx, 2
	and ecx, 858993459
	add ecx, edx
	mov edx, ecx
	shr edx, 4
	add edx, ecx
	and edx, 252645135
	imul ecx, edx, 16843009
	shr ecx, 24
	cmp ecx, 1
	ja .L15a60
	lea rcx, [rax - 65536]
	movabs rdx, 140737488289792
	cmp rcx, rdx
	jae .L15a60
	and eax, 7
	jne .L15a60
	mov qword ptr [rbp - 56], 0
	mov esi, dword ptr [r12 + 16]
	lea rdi, [rbp - 144]
	lea rdx, [rbp - 56]
	call lookup_paged_hash_entry
	test rax, rax
	je .L15a60
	cmp qword ptr [rax + 8], r12
	jne .L15a60
	mov ecx, dword ptr [r12 + 32]
	test ecx, ecx
	jle .L1595e
	lea rdx, [rax + 8]
	shl rcx, 4
	xor esi, esi
.L1593a:
	cmp qword ptr [r12 + rsi + 40], rdx
	je .L1594c
	add rsi, 16
	cmp rcx, rsi
	jne .L1593a
	jmp .L1595e
.L1594c:
	mov rcx, qword ptr [r12 + rsi + 48]
	test rcx, rcx
	je .L1595e
	mov qword ptr [rdx], rcx
	jmp .L15a60
.L1595e:
	mov rcx, qword ptr [rbp - 56]
	sub rax, rcx
	add rax, -16
	sar rax, 4
	movq xmm0, qword ptr [rcx]
	pcmpeqb xmm0, xmmword ptr [rip + textures_block_16c220]
	movd xmm1, dword ptr [rcx + 8]
	pmovmskb edx, xmm0
	mov esi, edx
	shr sil
	and sil, 85
	sub dl, sil
	mov esi, edx
	and sil, 51
	shr dl, 2
	and dl, 51
	add dl, sil
	mov esi, edx
	shr sil, 4
	add sil, dl
	and sil, 15
	movzx edx, sil
	punpcklbw xmm1, xmm1
	punpcklwd xmm1, xmm1
	movdqa xmm2, xmmword ptr [rip + textures_block_16bf60]
	pcmpeqb xmm1, xmm2
	movmskps esi, xmm1
	mov edi, esi
	shr dil
	and dil, 5
	sub sil, dil
	mov edi, esi
	and dil, 51
	shr sil, 2
	and sil, 51
	add sil, dil
	mov edi, esi
	shr dil, 4
	add dil, sil
	and dil, 15
	movzx esi, dil
	movd xmm0, dword ptr [rcx + 12]
	punpcklbw xmm0, xmm0
	punpcklwd xmm0, xmm0
	pcmpeqb xmm0, xmm2
	movmskps edi, xmm0
	mov r8d, edi
	shr r8b, 3
	mov r9d, edi
	and r9b, 4
	shr r9b, 2
	mov r10d, edi
	and r10b, 2
	shr r10b
	and edi, 1
	add edi, edx
	movzx edx, r10b
	movzx r9d, r9b
	add r9d, edx
	add r9d, edi
	add r9d, esi
	movzx edx, r8b
	neg edx
	cmp r9d, edx
	mov edx, 128
	mov esi, 254
	cmove edx, esi
	mov byte ptr [rcx + rax], dl
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15a60:
	cmp ebx, 65536
	ja .L156b0
	inc r14
	cmp r14, rbx
	jb .L15780
	jmp .L156b0
.L15a7d:
	mov dword ptr [r12 + 32], 0
	mov edi, 304
	add rdi, qword ptr [rip + textures_block_21aca0]
	call qword ptr [rip + textures_long_21acb0]
	movzx eax, byte ptr [r12 + 24]
	xor eax, 1
	sub dword ptr [rip + textures_int_21acc0], eax
	mov dword ptr [r12 + 16], 0
	mov eax, dword ptr [rip + textures_int_21acc4]
	inc eax
	mov dword ptr [rip + textures_int_21acc4], eax
	mov dword ptr [r12 + 20], eax
.L15ac3:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L15ad1:
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size release_game_texture, . - release_game_texture
.endif

// Each frame checks the loaded game texture entries and reloads or drops them.
.ifndef FROM_C_update_game_textures
	.section .text.update_game_textures,"ax",@progbits
	.globl update_game_textures
	.type update_game_textures,@function
update_game_textures:
	cmp dword ptr [rip + textures_int_21acc8], 0
	je .L15f21
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov edi, 304
	add rdi, qword ptr [rip + textures_block_21aca0]
	call qword ptr [rip + textures_data_21aca8]
	mov rbx, qword ptr [rip + textures_block_21aca0]
	lea rsi, [rbx + 280]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 56]
	lea rsi, [rbx + 248]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 56]
	lea rsi, [rbx + 56]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 96], rax
	lea rsi, [rbx + 88]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 104], rax
	lea rsi, [rbx + 276]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	mov qword ptr [rbp - 88], rax
	lea rsi, [rbx + 8]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	mov dword ptr [rbp - 80], eax
	lea rsi, [rbx + 64]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	mov qword ptr [rbp - 128], rax
	add rbx, 68
	lea rdi, [rbp - 56]
	mov edx, 4
	mov rsi, rbx
	call memcpy_import
	lea rax, [r14 - 65536]
	shr rax, 16
	xor ecx, ecx
	mov qword ptr [rbp - 64], rcx
	cmp rax, 2147483646
	ja .L15e46
	mov eax, r14d
	and eax, 7
	jne .L15e46
	movabs rdx, 140737488289792
	lea rax, [r15 - 65536]
	xor ecx, ecx
	mov qword ptr [rbp - 64], rcx
	cmp rax, rdx
	jae .L15e46
	mov eax, r15d
	and eax, 7
	jne .L15e46
	mov rcx, qword ptr [rbp - 96]
	lea rax, [rcx - 65536]
	xor edx, edx
	mov qword ptr [rbp - 64], rdx
	movabs rdx, 140737488289792
	cmp rax, rdx
	jae .L15e46
	mov eax, ecx
	and eax, 7
	jne .L15e46
	mov rcx, qword ptr [rbp - 104]
	lea rax, [rcx - 65536]
	xor edx, edx
	mov qword ptr [rbp - 64], rdx
	movabs rdx, 140737488289792
	cmp rax, rdx
	jae .L15e46
	mov eax, ecx
	and eax, 7
	jne .L15e46
	mov rax, qword ptr [rbp - 88]
	dec eax
	cmp eax, 65535
	ja .L15e46
	mov eax, dword ptr [rbp - 56]
	mov dword ptr [rbp - 76], eax
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	lea rbx, [rbp - 56]
	xor eax, eax
	mov qword ptr [rbp - 120], r14
	mov qword ptr [rbp - 112], r15
	jmp .L15cdc
	nop
.L15cc0:
	mov rax, qword ptr [rbp - 136]
	inc rax
	cmp rax, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 120]
	mov r15, qword ptr [rbp - 112]
	je .L15e46
.L15cdc:
	mov qword ptr [rbp - 136], rax
	lea rsi, [r14 + 8*rax]
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	shr rax, 32
	lea rsi, [r15 + 8*rax]
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L15cc0
	mov eax, esi
	and eax, 7
	jne .L15cc0
	mov edx, 16
	mov rdi, rbx
	call memcpy_import
	mov rdx, qword ptr [rbp - 56]
	shr rdx, 32
	lea eax, [rdx - 1]
	cmp eax, 65535
	ja .L15cc0
	mov r14, qword ptr [rbp - 48]
	lea rax, [r14 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L15cc0
	mov eax, r14d
	and eax, 7
	jne .L15cc0
	add r14, 4
	mov r15d, 1
	mov qword ptr [rbp - 72], rdx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L15d90:
	mov edx, 4
	mov r13, rbx
	mov rdi, rbx
	mov rsi, r14
	call memcpy_import
	mov r12d, dword ptr [rbp - 56]
	sub r12d, dword ptr [rbp - 80]
	mov ebx, r12d
	and ebx, 4194303
	cmp ebx, 4194303
	je .L15e1a
	cmp ebx, dword ptr [rbp - 76]
	jae .L15e1a
	mov esi, ebx
	shr esi, 3
	add rsi, qword ptr [rbp - 104]
	mov edx, 1
	mov rdi, r13
	call memcpy_import
	movzx eax, byte ptr [rbp - 56]
	and r12d, 7
	bt eax, r12d
	jae .L15e1a
	mov ebx, ebx
	mov rsi, rbx
	imul rsi, qword ptr [rbp - 128]
	add rsi, qword ptr [rbp - 96]
	mov edx, 8
	mov rdi, r13
	call memcpy_import
	xor rbx, qword ptr [rbp - 56]
	xor rbx, qword ptr [rbp - 64]
	movabs rax, 1099511628211
	imul rbx, rax
	mov qword ptr [rbp - 64], rbx
.L15e1a:
	mov rbx, r13
	mov rdx, qword ptr [rbp - 72]
	cmp edx, 65536
	ja .L15cc0
	add r14, 8
	lea rax, [r15 + 1]
	cmp r15, rdx
	mov r15, rax
	jb .L15d90
	jmp .L15cc0
.L15e46:
	mov rax, qword ptr [rbp - 64]
	cmp rax, qword ptr [rip + textures_long_21acd0]
	jne .L15e8f
	mov ecx, dword ptr [rip + textures_int_21acd8]
	test ecx, ecx
	jne .L15ea6
	mov eax, dword ptr [rip + textures_int_21acdc]
	inc eax
	mov dword ptr [rip + textures_int_21acdc], eax
	imul eax, eax, 4008636143
	ror eax
	cmp eax, 143165576
	ja .L15f01
	mov dword ptr [rip + textures_int_21acd8], 1
	mov ecx, 1
	jmp .L15ea6
.L15e8f:
	mov qword ptr [rip + textures_long_21acd0], rax
	mov ecx, dword ptr [rip + textures_int_21acc8]
	mov dword ptr [rip + textures_int_21acd8], ecx
	test ecx, ecx
	je .L15f01
.L15ea6:
	mov eax, dword ptr [rip + textures_int_21cce0]
	mov ebx, 16
	mov esi, dword ptr [rip + textures_int_21acc8]
	lea r14, [rip + textures_data_21ace0]
	.byte 0x66,0x90
.L15ec0:
	inc eax
	cdq
	idiv esi
	mov eax, edx
	mov dword ptr [rip + textures_int_21cce0], edx
	movsxd rdx, edx
	mov rdi, qword ptr [r14 + 8*rdx]
	cmp dword ptr [rdi + 16], 0
	je .L15ef3
	call load_game_texture_dictionary
	dec ebx
	mov eax, dword ptr [rip + textures_int_21cce0]
	mov esi, dword ptr [rip + textures_int_21acc8]
	mov ecx, dword ptr [rip + textures_int_21acd8]
.L15ef3:
	dec ecx
	mov dword ptr [rip + textures_int_21acd8], ecx
	je .L15f01
	test ebx, ebx
	jne .L15ec0
.L15f01:
	mov edi, 304
	add rdi, qword ptr [rip + textures_block_21aca0]
	call qword ptr [rip + textures_long_21acb0]
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L15f21:
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size update_game_textures, . - update_game_textures
.endif

// Searches a counted list for an entry matching a key with a vector scan.
.ifndef FROM_C_find_texture_dictionary_entry
	.section .text.find_texture_dictionary_entry,"ax",@progbits
	.globl find_texture_dictionary_entry
	.type find_texture_dictionary_entry,@function
find_texture_dictionary_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rdi]
	xor r8d, r8d
	test rax, rax
	je .L163cc
	mov r14, rdi
	mov rcx, qword ptr [rdi + 8]
	mov r10d, 1
	movdqa xmm1, xmmword ptr [rip + textures_block_16bf60]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15fb0:
	mov edi, r8d
	movdqu xmm0, xmmword ptr [rcx]
	pcmpeqb xmm0, xmm1
	pmovmskb r8d, xmm0
	mov r9d, r8d
	shr r9d
	and r9d, 21845
	sub r8d, r9d
	mov r9d, r8d
	and r9d, 13107
	shr r8d, 2
	and r8d, 13107
	add r8d, r9d
	mov r9d, r8d
	shr r9d, 4
	add r9d, r8d
	and r9d, 3855
	mov r8d, r9d
	shr r8d, 8
	add r8d, r9d
	movzx r8d, r8b
	add r8d, edi
	cmp r10, rax
	jae .L1601f
	inc r10
	add rcx, 272
	cmp r8d, 2
	jl .L15fb0
.L1601f:
	xor r15d, r15d
	cmp r8d, 2
	jl .L1646e
	mov qword ptr [rbp - 56], rdx
	mov dword ptr [rbp - 44], esi
	mov r13d, esi
	shr r13d, 7
	xor ebx, ebx
.L1603c:
	mov rcx, qword ptr [r14 + 8]
	lea edx, [rbx + r13]
	dec eax
	and eax, edx
	imul rax, rax, 272
	lea r12, [rcx + rax]
	movzx eax, byte ptr [rcx + rax]
	cmp eax, 254
	je .L16065
	cmp eax, 128
	jne .L1607b
.L16065:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L163d4
.L1607b:
	movzx eax, byte ptr [r12 + 1]
	cmp eax, 254
	je .L1608f
	cmp eax, 128
	jne .L160a5
.L1608f:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L163d8
.L160a5:
	movzx eax, byte ptr [r12 + 2]
	cmp eax, 254
	je .L160b9
	cmp eax, 128
	jne .L160cf
.L160b9:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L163df
.L160cf:
	movzx eax, byte ptr [r12 + 3]
	cmp eax, 254
	je .L160e3
	cmp eax, 128
	jne .L160f9
.L160e3:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L163e6
.L160f9:
	movzx eax, byte ptr [r12 + 4]
	cmp eax, 254
	je .L1610d
	cmp eax, 128
	jne .L16123
.L1610d:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L163ed
.L16123:
	movzx eax, byte ptr [r12 + 5]
	cmp eax, 254
	je .L16137
	cmp eax, 128
	jne .L1614d
.L16137:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L163f4
.L1614d:
	movzx eax, byte ptr [r12 + 6]
	cmp eax, 254
	je .L16161
	cmp eax, 128
	jne .L16177
.L16161:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L163fb
.L16177:
	movzx eax, byte ptr [r12 + 7]
	cmp eax, 254
	je .L1618b
	cmp eax, 128
	jne .L161a1
.L1618b:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L16402
.L161a1:
	movzx eax, byte ptr [r12 + 8]
	cmp eax, 254
	je .L161b5
	cmp eax, 128
	jne .L161cb
.L161b5:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L16409
.L161cb:
	movzx eax, byte ptr [r12 + 9]
	cmp eax, 254
	je .L161df
	cmp eax, 128
	jne .L161f5
.L161df:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L16410
.L161f5:
	movzx eax, byte ptr [r12 + 10]
	cmp eax, 254
	je .L16209
	cmp eax, 128
	jne .L1621f
.L16209:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L16417
.L1621f:
	movzx eax, byte ptr [r12 + 11]
	cmp eax, 254
	je .L16233
	cmp eax, 128
	jne .L16249
.L16233:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L1641e
.L16249:
	movzx eax, byte ptr [r12 + 12]
	cmp eax, 254
	je .L1625d
	cmp eax, 128
	jne .L16273
.L1625d:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L16425
.L16273:
	movzx eax, byte ptr [r12 + 13]
	cmp eax, 254
	je .L16287
	cmp eax, 128
	jne .L1629d
.L16287:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L1642c
.L1629d:
	movzx eax, byte ptr [r12 + 14]
	cmp eax, 254
	je .L162b1
	cmp eax, 128
	jne .L162c7
.L162b1:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L16433
.L162c7:
	movzx eax, byte ptr [r12 + 15]
	cmp eax, 254
	je .L162db
	cmp eax, 128
	jne .L162f7
.L162db:
	mov esi, 272
	mov rdi, r12
	call qword ptr [rip + textures_long_21acb8]
	test al, al
	jne .L1643a
	movzx eax, byte ptr [r12 + 15]
.L162f7:
	movq xmm1, qword ptr [r12]
	pcmpeqb xmm1, xmmword ptr [rip + textures_block_16c220]
	xor ecx, ecx
	cmp byte ptr [r12 + 12], -128
	sete cl
	xor edx, edx
	cmp byte ptr [r12 + 13], -128
	sete dl
	xor esi, esi
	cmp byte ptr [r12 + 14], -128
	movd xmm0, dword ptr [r12 + 8]
	sete sil
	add esi, edx
	pmovmskb edx, xmm1
	mov edi, edx
	shr dil
	and dil, 85
	sub dl, dil
	mov edi, edx
	and dil, 51
	shr dl, 2
	and dl, 51
	add dl, dil
	mov edi, edx
	shr dil, 4
	add dil, dl
	and dil, 15
	movzx edx, dil
	add edx, ecx
	add edx, esi
	punpcklbw xmm0, xmm0
	punpcklwd xmm0, xmm0
	movdqa xmm1, xmmword ptr [rip + textures_block_16bf60]
	pcmpeqb xmm0, xmm1
	movmskps ecx, xmm0
	mov esi, ecx
	shr sil
	and sil, 5
	sub cl, sil
	mov esi, ecx
	and sil, 51
	shr cl, 2
	and cl, 51
	add cl, sil
	mov esi, ecx
	shr sil, 4
	add sil, cl
	and sil, 15
	movzx ecx, sil
	add ecx, edx
	xor edx, edx
	cmp al, -128
	sete dl
	neg edx
	cmp ecx, edx
	jne .L1646e
	inc ebx
	mov eax, dword ptr [r14]
	cmp ebx, eax
	jb .L1603c
	jmp .L1646e
.L163cc:
	xor r15d, r15d
	jmp .L1646e
.L163d4:
	xor eax, eax
	jmp .L1643f
.L163d8:
	mov eax, 1
	jmp .L1643f
.L163df:
	mov eax, 2
	jmp .L1643f
.L163e6:
	mov eax, 3
	jmp .L1643f
.L163ed:
	mov eax, 4
	jmp .L1643f
.L163f4:
	mov eax, 5
	jmp .L1643f
.L163fb:
	mov eax, 6
	jmp .L1643f
.L16402:
	mov eax, 7
	jmp .L1643f
.L16409:
	mov eax, 8
	jmp .L1643f
.L16410:
	mov eax, 9
	jmp .L1643f
.L16417:
	mov eax, 10
	jmp .L1643f
.L1641e:
	mov eax, 11
	jmp .L1643f
.L16425:
	mov eax, 12
	jmp .L1643f
.L1642c:
	mov eax, 13
	jmp .L1643f
.L16433:
	mov eax, 14
	jmp .L1643f
.L1643a:
	mov eax, 15
.L1643f:
	mov edx, eax
	shl edx, 4
	mov esi, dword ptr [rbp - 44]
	mov dword ptr [rdx + r12 + 16], esi
	mov dword ptr [rdx + r12 + 20], 0
	lea r15, [rdx + r12]
	add r15, 24
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rdx + r12 + 24], rcx
	and sil, 127
	mov byte ptr [r12 + rax], sil
.L1646e:
	mov rax, r15
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_texture_dictionary_entry, . - find_texture_dictionary_entry
.endif

// Searches a paged table of the game for an item by number and returns its address.
.ifndef FROM_C_lookup_paged_hash_entry
	.section .text.lookup_paged_hash_entry,"ax",@progbits
	.globl lookup_paged_hash_entry
	.type lookup_paged_hash_entry,@function
lookup_paged_hash_entry:
	mov r10d, dword ptr [rdi]
	test r10d, r10d
	je .L16789
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov qword ptr [rbp - 96], rdx
	mov rcx, qword ptr [rdi + 8]
	mov edi, esi
	shr edi, 7
	dec r10d
	mov r9d, esi
	and r9d, 127
	movdqa xmm0, xmmword ptr [rip + textures_block_16c220]
	mov r12d, r10d
	mov dword ptr [rbp - 44], r10d
.L164bf:
	mov eax, edi
	and eax, r10d
	imul r14, rax, 272
	lea r11, [rcx + r14]
	movzx r13d, byte ptr [rcx + r14]
	cmp r9d, r13d
	jne .L164e4
	cmp dword ptr [rcx + r14 + 16], esi
	je .L1678c
.L164e4:
	movzx eax, byte ptr [r11 + 1]
	cmp r9d, eax
	jne .L164f9
	cmp dword ptr [rcx + r14 + 32], esi
	je .L16799
.L164f9:
	movzx r8d, byte ptr [r11 + 2]
	cmp r9d, r8d
	jne .L1650e
	cmp dword ptr [rcx + r14 + 48], esi
	je .L167a6
.L1650e:
	movzx edx, byte ptr [r11 + 3]
	cmp r9d, edx
	jne .L16523
	cmp dword ptr [rcx + r14 + 64], esi
	je .L167b3
.L16523:
	movzx ebx, byte ptr [r11 + 4]
	cmp r9d, ebx
	jne .L16538
	cmp dword ptr [rcx + r14 + 80], esi
	je .L167c0
.L16538:
	movzx r15d, byte ptr [r11 + 5]
	cmp r9d, r15d
	jne .L1654d
	cmp dword ptr [rcx + r14 + 96], esi
	je .L167ca
.L1654d:
	mov dword ptr [rbp - 88], edx
	movzx edx, byte ptr [r11 + 6]
	cmp r9d, edx
	jne .L16565
	cmp dword ptr [rcx + r14 + 112], esi
	je .L167d4
.L16565:
	mov dword ptr [rbp - 84], r8d
	movzx r8d, byte ptr [r11 + 7]
	cmp r9d, r8d
	jne .L16581
	cmp dword ptr [rcx + r14 + 128], esi
	je .L167de
.L16581:
	mov dword ptr [rbp - 80], eax
	movzx eax, byte ptr [r11 + 8]
	cmp r9d, eax
	jne .L1659c
	cmp dword ptr [rcx + r14 + 144], esi
	je .L167ea
.L1659c:
	mov dword ptr [rbp - 72], edx
	movzx edx, byte ptr [r11 + 9]
	mov dword ptr [rbp - 76], edx
	cmp r9d, edx
	jne .L165ba
	cmp dword ptr [rcx + r14 + 160], esi
	je .L167f6
.L165ba:
	movzx edx, byte ptr [r11 + 10]
	cmp r9d, edx
	jne .L165d2
	cmp dword ptr [rcx + r14 + 176], esi
	je .L16802
.L165d2:
	mov dword ptr [rbp - 64], ebx
	mov ebx, r8d
	movzx r8d, byte ptr [r11 + 11]
	mov dword ptr [rbp - 68], r8d
	cmp r9d, r8d
	jne .L165f4
	cmp dword ptr [rcx + r14 + 192], esi
	je .L1680e
.L165f4:
	movzx r8d, byte ptr [r11 + 12]
	mov dword ptr [rbp - 60], r8d
	cmp r9d, r8d
	mov r8d, ebx
	jne .L16613
	cmp dword ptr [rcx + r14 + 208], esi
	je .L1681a
.L16613:
	mov dword ptr [rbp - 56], r12d
	movzx r12d, byte ptr [r11 + 13]
	cmp r9d, r12d
	jne .L1662f
	cmp dword ptr [rcx + r14 + 224], esi
	je .L16826
.L1662f:
	movzx r10d, byte ptr [r11 + 14]
	cmp r9d, r10d
	jne .L16647
	cmp dword ptr [rcx + r14 + 240], esi
	je .L16832
.L16647:
	mov dword ptr [rbp - 48], eax
	movzx eax, byte ptr [r11 + 15]
	mov dword ptr [rbp - 52], eax
	cmp r9d, eax
	jne .L16665
	cmp dword ptr [rcx + r14 + 256], esi
	je .L1683e
.L16665:
	movzx r11d, byte ptr [rbp - 64]
	movzx ebx, r15b
	shl ebx, 8
	or ebx, r11d
	movzx r11d, r13b
	movzx r14d, byte ptr [rbp - 80]
	shl r14d, 8
	or r14d, r11d
	movzx r11d, byte ptr [rbp - 84]
	shl r11d, 16
	or r11d, r14d
	movzx r14d, byte ptr [rbp - 88]
	shl r14d, 24
	or r14d, r11d
	movd xmm1, r14d
	pinsrw xmm1, ebx, 2
	mov eax, edx
	movzx edx, byte ptr [rbp - 72]
	movzx r8d, r8b
	shl r8d, 8
	or r8d, edx
	pinsrw xmm1, r8d, 3
	xor edx, edx
	cmp byte ptr [rbp - 48], -128
	sete dl
	xor r11d, r11d
	cmp byte ptr [rbp - 76], -128
	sete r11b
	xor r8d, r8d
	cmp al, -128
	sete r8b
	xor ebx, ebx
	cmp byte ptr [rbp - 68], -128
	sete bl
	xor eax, eax
	cmp byte ptr [rbp - 60], -128
	sete al
	xor r15d, r15d
	cmp r12b, -128
	sete r15b
	xor r14d, r14d
	cmp r10b, -128
	pcmpeqb xmm1, xmm0
	sete r14b
	add r14d, r15d
	pmovmskb r10d, xmm1
	mov r15d, r10d
	shr r15b
	and r15b, 85
	sub r10b, r15b
	mov r15d, r10d
	and r15b, 51
	shr r10b, 2
	and r10b, 51
	add r10b, r15b
	mov r15d, r10d
	shr r15b, 4
	add r15b, r10b
	add r8d, r11d
	add r8d, edx
	add eax, ebx
	add eax, r14d
	add eax, r8d
	and r15b, 15
	movzx edx, r15b
	add eax, edx
	xor r8d, r8d
	cmp byte ptr [rbp - 52], -128
	sete r8b
	neg r8d
	mov r12d, dword ptr [rbp - 56]
	sub r12d, 1
	setb dl
	cmp eax, r8d
	jne .L1685f
	inc edi
	test dl, dl
	mov eax, 0
	mov r10d, dword ptr [rbp - 44]
	je .L164bf
	jmp .L16854
.L16789:
	xor eax, eax
	ret
.L1678c:
	lea rax, [rcx + r14]
	add rax, 16
	jmp .L16848
.L16799:
	lea rax, [rcx + r14]
	add rax, 32
	jmp .L16848
.L167a6:
	lea rax, [rcx + r14]
	add rax, 48
	jmp .L16848
.L167b3:
	lea rax, [rcx + r14]
	add rax, 64
	jmp .L16848
.L167c0:
	lea rax, [rcx + r14]
	add rax, 80
	jmp .L16848
.L167ca:
	lea rax, [rcx + r14]
	add rax, 96
	jmp .L16848
.L167d4:
	lea rax, [rcx + r14]
	add rax, 112
	jmp .L16848
.L167de:
	lea rax, [rcx + r14]
	add rax, 128
	jmp .L16848
.L167ea:
	lea rax, [rcx + r14]
	add rax, 144
	jmp .L16848
.L167f6:
	lea rax, [rcx + r14]
	add rax, 160
	jmp .L16848
.L16802:
	lea rax, [rcx + r14]
	add rax, 176
	jmp .L16848
.L1680e:
	lea rax, [rcx + r14]
	add rax, 192
	jmp .L16848
.L1681a:
	lea rax, [rcx + r14]
	add rax, 208
	jmp .L16848
.L16826:
	lea rax, [rcx + r14]
	add rax, 224
	jmp .L16848
.L16832:
	lea rax, [rcx + r14]
	add rax, 240
	jmp .L16848
.L1683e:
	lea rax, [rcx + r14]
	add rax, 256
.L16848:
	mov rcx, qword ptr [rbp - 96]
	test rcx, rcx
	je .L16854
	mov qword ptr [rcx], r11
.L16854:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1685f:
	xor eax, eax
	jmp .L16854
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lookup_paged_hash_entry, . - lookup_paged_hash_entry
.endif

// Stores one function pointer.
.ifndef FROM_C_set_texture_create_callback
	.section .text.set_texture_create_callback,"ax",@progbits
	.globl set_texture_create_callback
	.type set_texture_create_callback,@function
set_texture_create_callback:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + textures_long_21d7c0], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_texture_create_callback, . - set_texture_create_callback
.endif

// Builds or replaces one of 64 textures from pixel data, compressing with mip levels.
.ifndef FROM_C_create_runtime_texture
	.section .text.create_runtime_texture,"ax",@progbits
	.globl create_runtime_texture
	.type create_runtime_texture,@function
create_runtime_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 328
	mov r10d, edx
	mov qword ptr [rbp - 80], rsi
	lea r9d, [rdi - 1048576]
	test edi, edi
	mov edx, dword ptr [rip + textures_int_21d7c8]
	cmovs r9d, edx
	mov eax, 4294967295
	cmp ecx, 8192
	jg .L193be
	cmp r10d, 8192
	jg .L193be
	cmp qword ptr [rbp - 80], 0
	je .L193be
	test r10d, r10d
	jle .L193be
	test ecx, ecx
	jle .L193be
	test r9d, r9d
	js .L193be
	cmp r9d, 63
	jg .L193be
	cmp r9d, edx
	jg .L193be
	test edi, edi
	js .L190e1
	cmp r9d, edx
	je .L193be
.L190e1:
	mov r8d, r9d
	mov r13d, r10d
	movsxd r11, ecx
	mov rsi, r13
	mov rdi, r11
	cmp r10d, 513
	jb .L19124
	mov rax, r11
	shl rax, 9
	mov rdx, rax
	shr rdx, 32
	je .L19113
	cqo
	idiv r13
	mov rdi, rax
	jmp .L1911a
.L19113:
	xor edx, edx
	div r13d
	mov edi, eax
.L1911a:
	mov esi, 512
	mov eax, 4294967295
.L19124:
	imul rbx, r8, 120
	lea r14, [rip + textures_data_21d7d0]
	cmp rdi, 257
	mov qword ptr [rbp - 112], r11
	jl .L19156
	shl rsi, 8
	mov rax, rsi
	or rax, rdi
	shr rax, 32
	je .L19176
	mov rax, rsi
	xor edx, edx
	div rdi
	jmp .L1917c
.L19156:
	test rsi, rsi
	sete dl
	mov r8, rdi
	shl r8, 32
	test rdi, rdi
	movabs rdi, 4294967296
	cmovne rdi, r8
	jmp .L19194
.L19176:
	mov eax, esi
	xor edx, edx
	div edi
.L1917c:
	cmp rdi, rsi
	seta dl
	movabs rdi, 1099511627776
	mov rsi, rax
	mov eax, 4294967295
.L19194:
	test dl, dl
	mov edx, 1
	cmove rdx, rsi
	or rdx, rdi
	mov rsi, rdx
	shr rsi, 32
	lea edi, [rdx + 3]
	mov qword ptr [rbp - 104], rdx
	add edx, 6
	test edi, edi
	mov dword ptr [rbp - 60], edi
	cmovns edx, edi
	sar edx, 2
	lea r15d, [rsi + 3]
	mov qword ptr [rbp - 96], rsi
	add esi, 6
	test r15d, r15d
	cmovns esi, r15d
	movsxd rdx, edx
	sar esi, 2
	movsxd rsi, esi
	imul rsi, rdx
	shl rsi, 4
	add rsi, 16
	cmp rsi, 65553
	mov r12d, 65552
	cmovae r12, rsi
	mov rdi, qword ptr [rbx + r14 + 104]
	cmp r12, rdi
	jbe .L1924a
	mov rdx, qword ptr [rip + textures_long_21d7c0]
	test rdx, rdx
	je .L193be
	mov dword ptr [rbp - 48], r10d
	mov qword ptr [rbp - 152], r9
	mov dword ptr [rbp - 52], ecx
	lea rdi, [r12 + r12]
	call rdx
	mov rcx, rax
	mov eax, 4294967295
	test rcx, rcx
	je .L193be
	lea rax, [rbx + r14]
	add rax, 104
	mov qword ptr [rbx + r14 + 96], rcx
	mov qword ptr [rax], r12
	mov rdi, r12
	jmp .L1925d
.L1924a:
	mov dword ptr [rbp - 48], r10d
	mov qword ptr [rbp - 152], r9
	mov dword ptr [rbp - 52], ecx
	mov rcx, qword ptr [rbx + r14 + 96]
.L1925d:
	lea rdx, [r14 + rbx]
	lea rax, [rbx + r14]
	add rax, 112
	mov qword ptr [rbp - 240], rax
	mov eax, dword ptr [rbx + r14 + 112]
	inc eax
	mov dword ptr [rbp - 124], eax
	and eax, 1
	lea rsi, [rax + 2*rax]
	mov qword ptr [rbp - 232], rsi
	shl esi, 4
	mov qword ptr [rbp - 248], rdx
	add rsi, rdx
	mov qword ptr [rbp - 224], rsi
	imul rdi, rax
	add rdi, rcx
	mov dword ptr [rbp - 216], 0
	mov r14, qword ptr [rbp - 104]
	mov word ptr [rbp - 212], r14w
	mov r12, qword ptr [rbp - 96]
	mov word ptr [rbp - 210], r12w
	mov qword ptr [rbp - 208], 65535
	mov eax, dword ptr [rbp - 60]
	shr eax, 2
	mov dword ptr [rbp - 44], eax
	mov eax, r15d
	shr eax, 2
	mov dword ptr [rbp - 56], eax
	lea rsi, [rbp - 216]
	mov edx, 16
	mov qword ptr [rbp - 160], rdi
	call memcpy_import
	cmp r15d, 4
	mov rbx, qword ptr [rbp - 112]
	jae .L193d0
.L19308:
	mov edx, dword ptr [rbp - 44]
	imul edx, dword ptr [rbp - 56]
	mov eax, r14d
	shl eax, 11
	add eax, 63488
	and eax, 4294901760
	mov ecx, r12d
	shl ecx, 19
	add ecx, 16252928
	and ecx, 4278190080
	or ecx, eax
	shl edx, 4
	add edx, 16
	mov rax, qword ptr [rbp - 224]
	mov qword ptr [rax], 0
	mov dword ptr [rax + 8], 0
	mov dword ptr [rax + 12], edx
	mov word ptr [rax + 16], r14w
	mov word ptr [rax + 18], r12w
	or ecx, 3
	mov dword ptr [rax + 20], ecx
	mov rsi, qword ptr [rbp - 232]
	shl esi, 4
	mov eax, dword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 248]
	mov word ptr [rcx + rsi + 24], ax
	mov eax, dword ptr [rbp - 52]
	mov word ptr [rcx + rsi + 26], ax
	mov rax, qword ptr [rbp - 160]
	mov qword ptr [rcx + rsi + 32], rax
	mov edx, dword ptr [rbp - 124]
	mov dword ptr [rcx + rsi + 40], edx
	mov rax, qword ptr [rbp - 240]
	mov dword ptr [rax], edx
	mov rcx, qword ptr [rbp - 152]
	cmp ecx, dword ptr [rip + textures_int_21d7c8]
	jne .L193b6
	lea eax, [rcx + 1]
	mov dword ptr [rip + textures_int_21d7c8], eax
.L193b6:
	add ecx, 1048576
	mov eax, ecx
.L193be:
	add rsp, 328
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L193d0:
	lea r15d, [r14 - 1]
	lea eax, [r12 - 1]
	mov dword ptr [rbp - 140], eax
	movsxd r9, r14d
	mov rax, r14
	sar rax, 32
	mov qword ptr [rbp - 120], rax
	mov rax, qword ptr [rbp - 160]
	add rax, 16
	mov qword ptr [rbp - 264], rax
	mov eax, dword ptr [rbp - 44]
	cmp eax, 1
	adc eax, 0
	mov qword ptr [rbp - 256], rax
	mov eax, dword ptr [rbp - 56]
	cmp eax, 1
	adc eax, 0
	mov dword ptr [rbp - 128], eax
	mov rax, qword ptr [rbp - 80]
	add rax, 8
	mov qword ptr [rbp - 280], rax
	lea rax, [4*r13]
	mov qword ptr [rbp - 200], rax
	xor eax, eax
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 184], r9
	mov qword ptr [rbp - 176], r13
	mov dword ptr [rbp - 64], r15d
	jmp .L19473
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L19460:
	mov rax, qword ptr [rbp - 88]
	inc eax
	mov qword ptr [rbp - 88], rax
	cmp eax, dword ptr [rbp - 128]
	je .L19308
.L19473:
	cmp dword ptr [rbp - 60], 4
	jb .L19460
	mov rax, qword ptr [rbp - 88]
	lea ecx, [4*rax]
	mov dword ptr [rbp - 144], ecx
	imul eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 272], rax
	xor eax, eax
	jmp .L194e5
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L194a0:
	mov rax, qword ptr [rbp - 272]
	mov rcx, qword ptr [rbp - 168]
	lea esi, [rax + rcx]
	shl esi, 4
	add rsi, qword ptr [rbp - 264]
	lea rdi, [rbp - 368]
	call encode_bc_texture_block
	mov rax, qword ptr [rbp - 168]
	mov r9, qword ptr [rbp - 184]
	inc rax
	cmp rax, qword ptr [rbp - 256]
	je .L19460
.L194e5:
	mov qword ptr [rbp - 168], rax
	lea r11d, [4*rax]
	xor ecx, ecx
	mov r10, qword ptr [rbp - 120]
	movdqa xmm12, xmmword ptr [rip + textures_block_16b9a0]
	pxor xmm13, xmm13
	mov dword ptr [rbp - 68], r11d
	jmp .L19540
	.byte 0x66,0x90
.L19510:
	movsxd rax, esi
	imul rax, r13
	movsxd rcx, ecx
	mov rdx, qword ptr [rbp - 80]
	lea rax, [rdx + 4*rax]
	mov eax, dword ptr [rax + 4*rcx]
.L19525:
	mov rcx, qword ptr [rbp - 192]
	mov dword ptr [rbp + 4*rcx - 368], eax
	inc rcx
	cmp rcx, 16
	je .L194a0
.L19540:
	mov eax, ecx
	and eax, 3
	or eax, r11d
	mov qword ptr [rbp - 192], rcx
	mov esi, ecx
	shr esi, 2
	add esi, dword ptr [rbp - 144]
	cmp eax, r14d
	cmovge eax, r15d
	cmp esi, r12d
	cmovge esi, dword ptr [rbp - 140]
	movsxd r8, eax
	mov rax, r8
	imul rax, r13
	mov rcx, rax
	or rcx, r9
	shr rcx, 32
	je .L19590
	cqo
	idiv r9
	mov rcx, rax
	jmp .L19597
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L19590:
	xor edx, edx
	div r14d
	mov ecx, eax
.L19597:
	movsxd rdi, esi
	mov rax, rdi
	imul rax, rbx
	mov rdx, rax
	or rdx, r10
	shr rdx, 32
	je .L195c0
	cqo
	idiv r10
	mov rsi, rax
	jmp .L195c7
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L195c0:
	xor edx, edx
	div r10d
	mov esi, eax
.L195c7:
	inc r8
	imul r8, r13
	mov rax, r8
	or rax, r9
	shr rax, 32
	je .L195f0
	mov rax, r8
	cqo
	idiv r9
	mov r8, rax
	jmp .L195fb
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L195f0:
	mov eax, r8d
	xor edx, edx
	div r14d
	mov r8d, eax
.L195fb:
	inc rdi
	imul rdi, rbx
	mov rax, rdi
	or rax, r10
	shr rax, 32
	je .L19620
	mov rax, rdi
	cqo
	idiv r10
	jmp .L19627
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L19620:
	mov eax, edi
	xor edx, edx
	div r10d
.L19627:
	lea edx, [rcx + 1]
	cmp r8d, ecx
	cmovg edx, r8d
	lea edi, [rsi + 1]
	cmp eax, esi
	cmovg edi, eax
	mov eax, edx
	sub eax, ecx
	mov r8d, edi
	sub r8d, esi
	cmp eax, 1
	jne .L19652
	cmp r8d, 1
	je .L19510
.L19652:
	mov dword ptr [rbp - 132], r8d
	mov dword ptr [rbp - 136], eax
	movsxd rax, ecx
	movsxd r9, edx
	movsxd r8, esi
	movsxd rcx, edi
	mov qword ptr [rbp - 304], rcx
	lea r13, [rax + 1]
	cmp r13, r9
	cmovle r13, r9
	sub r13, rax
	mov r14, r13
	and r14, -4
	lea rcx, [rax + r14]
	mov qword ptr [rbp - 288], rcx
	mov r12, qword ptr [rbp - 200]
	imul r12, r8
	mov qword ptr [rbp - 296], rax
	lea r15, [r12 + 4*rax]
	add r15, qword ptr [rbp - 280]
	add r12, qword ptr [rbp - 80]
	xor eax, eax
	xor edi, edi
	xor esi, esi
	xor ecx, ecx
	jmp .L196dd
	nop dword ptr [rax]
.L196c0:
	inc r8
	mov rdx, qword ptr [rbp - 200]
	add r15, rdx
	add r12, rdx
	cmp r8, qword ptr [rbp - 304]
	jge .L19880
.L196dd:
	cmp r13, 4
	jae .L196f0
	mov r11, qword ptr [rbp - 296]
	jmp .L19850
	nop
.L196f0:
	movq xmm5, rax
	movq xmm3, rdi
	movq xmm1, rsi
	movq xmm0, rcx
	pxor xmm6, xmm6
	xor eax, eax
	pxor xmm7, xmm7
	pxor xmm4, xmm4
	pxor xmm2, xmm2
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L19720:
	movq xmm9, qword ptr [r15 + 4*rax - 8]
	movq xmm8, qword ptr [r15 + 4*rax]
	movdqa xmm10, xmm9
	pand xmm10, xmm12
	movdqa xmm11, xmm8
	pand xmm11, xmm12
	punpckldq xmm10, xmm13
	paddq xmm5, xmm10
	punpckldq xmm11, xmm13
	paddq xmm6, xmm11
	movdqa xmm10, xmm9
	psrld xmm10, 8
	movdqa xmm11, xmm8
	psrld xmm11, 8
	pand xmm10, xmm12
	pand xmm11, xmm12
	punpckldq xmm10, xmm13
	paddq xmm3, xmm10
	punpckldq xmm11, xmm13
	paddq xmm7, xmm11
	movdqa xmm10, xmm9
	psrld xmm10, 16
	movdqa xmm11, xmm8
	psrld xmm11, 16
	pand xmm10, xmm12
	pand xmm11, xmm12
	punpckldq xmm10, xmm13
	paddq xmm1, xmm10
	punpckldq xmm11, xmm13
	paddq xmm4, xmm11
	psrld xmm9, 24
	psrld xmm8, 24
	punpckldq xmm9, xmm13
	paddq xmm0, xmm9
	punpckldq xmm8, xmm13
	paddq xmm2, xmm8
	add rax, 4
	cmp r14, rax
	jne .L19720
	paddq xmm6, xmm5
	pshufd xmm5, xmm6, 238
	paddq xmm5, xmm6
	movq rax, xmm5
	paddq xmm7, xmm3
	pshufd xmm3, xmm7, 238
	paddq xmm3, xmm7
	movq rdi, xmm3
	paddq xmm4, xmm1
	pshufd xmm1, xmm4, 238
	paddq xmm1, xmm4
	movq rsi, xmm1
	paddq xmm2, xmm0
	pshufd xmm0, xmm2, 238
	paddq xmm0, xmm2
	movq rcx, xmm0
	mov r11, qword ptr [rbp - 288]
	cmp r13, r14
	je .L196c0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L19850:
	mov ebx, dword ptr [r12 + 4*r11]
	movzx r10d, bl
	add rax, r10
	movzx edx, bh
	add rdi, rdx
	mov edx, ebx
	shr edx, 16
	movzx edx, dl
	add rsi, rdx
	shr ebx, 24
	add rcx, rbx
	inc r11
	cmp r11, r9
	jl .L19850
	jmp .L196c0
	nop
.L19880:
	movsxd rdx, dword ptr [rbp - 136]
	movsxd r9, dword ptr [rbp - 132]
	imul r9, rdx
	mov r11, r9
	shr r11
	add rax, r11
	mov rdx, rax
	or rdx, r9
	shr rdx, 32
	je .L198b1
	xor edx, edx
	div r9
	mov r8, rax
	jmp .L198b9
.L198b1:
	xor edx, edx
	div r9d
	mov r8d, eax
.L198b9:
	mov r13, qword ptr [rbp - 176]
	mov rbx, qword ptr [rbp - 112]
	mov r14, qword ptr [rbp - 104]
	mov r12, qword ptr [rbp - 96]
	mov r15d, dword ptr [rbp - 64]
	add rdi, r11
	mov rax, rdi
	or rax, r9
	shr rax, 32
	je .L198ec
	mov rax, rdi
	xor edx, edx
	div r9
	mov rdi, rax
	jmp .L198f5
.L198ec:
	mov eax, edi
	xor edx, edx
	div r9d
	mov edi, eax
.L198f5:
	add rsi, r11
	mov rax, rsi
	or rax, r9
	shr rax, 32
	je .L19911
	mov rax, rsi
	xor edx, edx
	div r9
	mov rsi, rax
	jmp .L1991a
.L19911:
	mov eax, esi
	xor edx, edx
	div r9d
	mov esi, eax
.L1991a:
	add rcx, r11
	mov rax, rcx
	or rax, r9
	shr rax, 32
	je .L19933
	mov rax, rcx
	xor edx, edx
	div r9
	jmp .L1993a
.L19933:
	mov eax, ecx
	xor edx, edx
	div r9d
.L1993a:
	mov r10, qword ptr [rbp - 120]
	mov r11d, dword ptr [rbp - 68]
	shl edi, 8
	or edi, r8d
	shl esi, 16
	or esi, edi
	shl eax, 24
	or eax, esi
	mov r9, qword ptr [rbp - 184]
	jmp .L19525
	.byte 0x66,0x90
	.size create_runtime_texture, . - create_runtime_texture
.endif

// Copies the 48-byte description of a runtime texture id.
.ifndef FROM_C_get_runtime_texture_info
	.section .text.get_runtime_texture_info,"ax",@progbits
	.globl get_runtime_texture_info
	.type get_runtime_texture_info,@function
get_runtime_texture_info:
	push rbp
	mov rbp, rsp
	cmp edi, 1048576
	jl .L199b8
	add edi, 4293918720
	mov eax, dword ptr [rip + textures_int_21d7c8]
	cmp edi, eax
	jge .L199b8
	mov eax, edi
	imul rax, rax, 120
	lea rcx, [rip + textures_data_21d7d0]
	lea rdx, [rcx + rax]
	mov eax, dword ptr [rax + rcx + 112]
	and eax, 1
	lea rax, [rax + 2*rax]
	shl eax, 4
	movups xmm0, xmmword ptr [rax + rdx]
	movups xmm1, xmmword ptr [rax + rdx + 16]
	movups xmm2, xmmword ptr [rax + rdx + 32]
	movups xmmword ptr [rsi + 32], xmm2
	movups xmmword ptr [rsi + 16], xmm1
	movups xmmword ptr [rsi], xmm0
	mov al, 1
	pop rbp
	ret
.L199b8:
	xor eax, eax
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size get_runtime_texture_info, . - get_runtime_texture_info
.endif

// Sets the runtime texture count to zero.
.ifndef FROM_C_reset_runtime_textures
	.section .text.reset_runtime_textures,"ax",@progbits
	.globl reset_runtime_textures
	.type reset_runtime_textures,@function
reset_runtime_textures:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + textures_data_21d7d0]
	mov edx, 7680
	xor esi, esi
	call memset
	mov dword ptr [rip + textures_int_21d7c8], 0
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
	.size reset_runtime_textures, . - reset_runtime_textures
.endif

// Requests each texture id of a list.
.ifndef FROM_C_request_texture_id_list
	.section .text.request_texture_id_list,"ax",@progbits
	.globl request_texture_id_list
	.type request_texture_id_list,@function
request_texture_id_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov r14d, esi
	xor r15d, r15d
	.byte 0x0f,0x1f,0x40,0x00
.L1eab0:
	mov edi, dword ptr [rbx + 4*r15]
	call request_packed_texture
	inc r15
	cmp r15, r14
	jb .L1eab0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	.globl inside_1eacb
inside_1eacb:
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size request_texture_id_list, . - request_texture_id_list
.endif

// Walks a hashed table of the game and returns the object with its slot.
.ifndef FROM_C_find_texture_dictionary_by_hash
	.section .text.find_texture_dictionary_by_hash,"ax",@progbits
	.globl find_texture_dictionary_by_hash
	.type find_texture_dictionary_by_hash,@function
find_texture_dictionary_by_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 64], rdx
	mov r15, rsi
	mov r14, rdi
	mov rsi, qword ptr [rdi]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r13d, dword ptr [rbp - 48]
	mov rsi, qword ptr [r14 + 8]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	mov rsi, qword ptr [r14 + 16]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 48]
	mov rsi, qword ptr [r14 + 32]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	xor eax, eax
	test r13, r13
	je .L29cd1
	movabs rdx, 140737488289792
	lea rcx, [r12 - 65536]
	cmp rcx, rdx
	jae .L29cd1
	lea rcx, [rbx - 65536]
	cmp rcx, rdx
	jae .L29cd1
	mov rsi, qword ptr [rbp - 48]
	lea rcx, [rsi - 65536]
	cmp rcx, rdx
	jae .L29cd1
	mov rax, r15
	shr rax, 32
	mov qword ptr [rbp - 56], rsi
	je .L29c2f
	mov rax, r15
	xor edx, edx
	div r13
	jmp .L29c37
.L29c2f:
	mov eax, r15d
	xor edx, edx
	div r13d
.L29c37:
	lea rsi, [r12 + 4*rdx]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	cmp eax, -1
	je .L29ccf
	lea r12, [rbp - 48]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L29c60:
	mov r13d, eax
	shl r13, 4
	add r13, rbx
	mov edx, 8
	mov rdi, r12
	mov rsi, r13
	call memcpy_import
	cmp qword ptr [rbp - 48], r15
	je .L29c9e
	add r13, 12
	mov edx, 4
	mov rdi, r12
	mov rsi, r13
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	cmp eax, -1
	jne .L29c60
	jmp .L29ccf
.L29c9e:
	add r13, 8
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, r13
	call memcpy_import
	mov ebx, dword ptr [rbp - 48]
	mov eax, 4294967295
	cmp rbx, rax
	je .L29ccf
	and ebx, 4194303
	cmp rbx, 4194303
	jne .L29ce0
.L29ccf:
	xor eax, eax
.L29cd1:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L29ce0:
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax], ebx
	mov rsi, qword ptr [r14 + 24]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov esi, dword ptr [rbp - 48]
	imul rsi, rbx
	add rsi, qword ptr [rbp - 56]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 48]
	lea rdx, [rcx - 65536]
	xor eax, eax
	movabs rsi, 140737488289792
	cmp rdx, rsi
	cmovb rax, rcx
	jmp .L29cd1
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size find_texture_dictionary_by_hash, . - find_texture_dictionary_by_hash
.endif

// Stores the 80-byte table used to make own textures and resets state.
.ifndef FROM_C_set_own_texture_game_functions
	.section .text.set_own_texture_game_functions,"ax",@progbits
	.globl set_own_texture_game_functions
	.type set_own_texture_game_functions,@function
set_own_texture_game_functions:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi + 64]
	movups xmmword ptr [rip + textures_block_2280b0], xmm0
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmm2, xmmword ptr [rdi + 32]
	movups xmm3, xmmword ptr [rdi + 48]
	movups xmmword ptr [rip + textures_block_2280a0], xmm3
	movups xmmword ptr [rip + textures_block_228090], xmm2
	movups xmmword ptr [rip + textures_block_228080], xmm1
	movups xmmword ptr [rip + textures_block_228070], xmm0
	mov byte ptr [rip + textures_byte_2280c0], 0
	mov byte ptr [rip + textures_byte_2280c1], 0
	mov qword ptr [rip + textures_long_2280c8], 0
	lea rdi, [rip + textures_data_2280d0]
	mov edx, 128
	xor esi, esi
	pop rbp
	jmp memset
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_own_texture_game_functions, . - set_own_texture_game_functions
.endif

// Returns one of the stored texture values.
.ifndef FROM_C_get_own_texture_handle
	.section .text.get_own_texture_handle,"ax",@progbits
	.globl get_own_texture_handle
	.type get_own_texture_handle,@function
get_own_texture_handle:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + textures_data_228098]
	lea edx, [rdi + 1986002945]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_own_texture_handle, . - get_own_texture_handle
.endif

// Copies a game texture dictionary to hold the host's own textures and logs problems.
.ifndef FROM_C_create_own_game_textures
	.section .text.create_own_game_textures,"ax",@progbits
	.globl create_own_game_textures
	.type create_own_game_textures,@function
create_own_game_textures:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	xor ebx, ebx
	cmp byte ptr [rip + textures_byte_2280c0], 1
	je .L2a034
	cmp qword ptr [rip + textures_block_228070], 0
	je .L2a034
	cmp qword ptr [rip + textures_data_2280a8], 0
	je .L2a034
	mov dword ptr [rbp - 60], 0
	mov rsi, qword ptr [rip + textures_data_228098]
	lea rdi, [rip + textures_block_228070]
	lea rdx, [rbp - 60]
	call find_texture_dictionary_by_hash
	test rax, rax
	je .L2a032
	mov r13, rax
	lea r14, [rax + 16]
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + textures_data_2280d0]
	mov bl, 1
	cmp rcx, rax
	jne .L29e6a
	test byte ptr [rip + textures_byte_2280c1], 1
	jne .L2a034
.L29e6a:
	movabs rdx, 140737488289792
	test rcx, rcx
	je .L29ea8
	lea rax, [rcx - 65536]
	cmp rax, rdx
	jb .L29ea8
	mov byte ptr [rip + textures_byte_2280c0], 1
	mov rax, qword ptr [rip + textures_data_2280b8]
	test rax, rax
	je .L2a032
	lea rdi, [rip + aOwnTexturesSom]
	jmp .L2a030
.L29ea8:
	mov qword ptr [rbp - 80], rcx
	lea rsi, [r13 + 32]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	lea rsi, [r13 + 48]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	add r13, 40
	lea rdi, [rbp - 48]
	mov edx, 2
	mov rsi, r13
	call memcpy_import
	movabs rcx, 140737488289792
	lea rax, [r15 - 65536]
	cmp rax, rcx
	jae .L2a016
	mov qword ptr [rbp - 72], r14
	lea rdx, [r12 - 65536]
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 88], rdx
	cmp rdx, rcx
	jae .L29f99
	movzx r14d, word ptr [rbp - 48]
	test r14w, r14w
	je .L29f99
	mov r13d, 1
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L29f40:
	mov edx, 4
	lea rdi, [rbp - 48]
	mov rsi, r15
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	cmp eax, dword ptr [rip + textures_block_2280a0]
	jne .L29f75
	mov edx, 8
	lea rdi, [rbp - 48]
	mov rsi, r12
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 56], rax
.L29f75:
	movabs rcx, 140737488289792
	cmp qword ptr [rbp - 88], rcx
	jae .L29f99
	lea rax, [r13 + 1]
	add r12, 8
	add r15, 4
	cmp r13, r14
	mov r13, rax
	jb .L29f40
.L29f99:
	mov r15, qword ptr [rbp - 56]
	lea rax, [r15 - 65536]
	cmp rax, rcx
	mov r14, qword ptr [rbp - 72]
	jae .L2a016
	mov esi, 8
	mov rdi, r14
	call qword ptr [rip + textures_block_2280b0]
	test al, al
	je .L2a045
	cmp byte ptr [rip + textures_byte_2280c1], 0
	jne .L29fd8
	mov rdi, r15
	call copy_game_texture_descriptor
	test al, al
	je .L2a032
.L29fd8:
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rbp - 48], rax
	lea rdi, [rip + textures_data_2280e0]
	lea rsi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	lea rax, [rip + textures_data_2280d0]
	mov qword ptr [r14], rax
	mov rax, qword ptr [rip + textures_data_2280b8]
	test rax, rax
	je .L2a034
	lea rdi, [rip + aOwnTexturesInP]
	call rax
	jmp .L2a034
.L2a016:
	mov byte ptr [rip + textures_byte_2280c0], 1
	mov rax, qword ptr [rip + textures_data_2280b8]
	test rax, rax
	je .L2a032
	lea rdi, [rip + aOwnTexturesThe]
.L2a030:
	call rax
.L2a032:
	xor ebx, ebx
.L2a034:
	mov eax, ebx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L2a045:
	mov byte ptr [rip + textures_byte_2280c0], 1
	mov rax, qword ptr [rip + textures_data_2280b8]
	test rax, rax
	je .L2a032
	lea rdi, [rip + aOwnTexturesTha]
	jmp .L2a030
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size create_own_game_textures, . - create_own_game_textures
.endif

// Checks the game's texture and descriptor and makes a copy with new memory.
.ifndef FROM_C_copy_game_texture_descriptor
	.section .text.copy_game_texture_descriptor,"ax",@progbits
	.globl copy_game_texture_descriptor
	.type copy_game_texture_descriptor,@function
copy_game_texture_descriptor:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rbx, rdi
	mov esi, 256
	call qword ptr [rip + textures_block_2280b0]
	test al, al
	je .L2a1a9
	mov rdi, rbx
	mov esi, 512
	call resolve_game_picture_handle
	test rax, rax
	je .L2a1a9
	lea rsi, [rbx + 40]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	lea rax, [rbx + 96]
	cmp qword ptr [rbp - 48], rax
	jne .L2a1a9
	lea rsi, [rbx + 120]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
	lea rax, [r14 - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L2a3a1
	mov eax, r14d
	and eax, 15
	jne .L2a3a1
	mov esi, 32
	mov rdi, r14
	call qword ptr [rip + textures_block_2280b0]
	test al, al
	je .L2a3a1
	mov eax, dword ptr [r14 + 8]
	mov ecx, eax
	and ecx, 268419072
	cmp ecx, 8372224
	jne .L2a3c4
	mov ecx, dword ptr [r14 + 4]
	shld eax, ecx, 2
	and eax, 16383
	inc eax
	cmp eax, 512
	jne .L2a3c4
	mov edi, 4576
	call qword ptr [rip + textures_data_2280a8]
	lea rcx, [rax + 4095]
	and rcx, -4096
	test rax, rax
	cmove rcx, rax
	mov qword ptr [rip + textures_long_2280c8], rcx
	test rcx, rcx
	je .L2a49e
	mov qword ptr [rbp - 64], r14
	mov qword ptr [rbp - 72], rbx
	lea rax, [rip + textures_data_228150]
	lea rcx, [rip + textures_data_2290d0]
	xor r13d, r13d
	lea rbx, [rip + textures_data_2281d0]
	xor r14d, r14d
	xor r8d, r8d
	jmp .L2a247
.L2a1a9:
	mov byte ptr [rip + textures_byte_2280c0], 1
	mov rax, qword ptr [rip + textures_data_2280b8]
	test rax, rax
	je .L2a1c5
	lea rdi, [rip + aOwnTexturesThe_0]
.L2a1c3:
	call rax
.L2a1c5:
	xor eax, eax
.L2a1c7:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2a1e0:
	mov qword ptr [rbp - 48], 0
	lea rdi, [rbx + r13]
	add rdi, 24
	mov edx, 8
	lea rsi, [rbp - 48]
	call memcpy_import
	mov r8, qword ptr [rbp - 80]
	lea eax, [r8 + 1986002945]
	mov rsi, qword ptr [rbp - 88]
	mov dword ptr [rsi], eax
	mov rax, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 96]
	mov qword ptr [rcx], rax
	inc r8
	add rcx, 8
	add rsi, 4
	mov r14, qword ptr [rbp - 112]
	add r14, 32
	add r13, 256
	cmp r13, 3840
	mov rax, rcx
	mov rcx, rsi
	je .L2a3e7
.L2a247:
	mov qword ptr [rbp - 88], rcx
	mov qword ptr [rbp - 96], rax
	lea rdi, [rbx + r13]
	cmp r8, 7
	setb cl
	cmp r13, 3072
	sete al
	mov byte ptr [rbp - 51], al
	or cl, al
	mov byte ptr [rbp - 50], cl
	xor r12d, r12d
	mov qword ptr [rbp - 80], r8
	cmp r8, 13
	setb byte ptr [rbp - 49]
	setae r12b
	shl r12d, 10
	add r12d, 1024
	mov edx, 256
	mov qword ptr [rbp - 104], rdi
	mov rsi, qword ptr [rbp - 72]
	call memcpy_import
	mov rdi, qword ptr [rip + textures_long_2280c8]
	add rdi, r14
	mov edx, 32
	mov rsi, qword ptr [rbp - 64]
	call memcpy_import
	lea rax, [rbx + r13]
	add rax, 96
	mov qword ptr [rbp - 48], rax
	lea rdi, [r13 + rbx + 40]
	mov edx, 8
	lea r15, [rbp - 48]
	mov rsi, r15
	call memcpy_import
	mov rax, qword ptr [rip + textures_long_2280c8]
	mov qword ptr [rbp - 112], r14
	add rax, r14
	mov qword ptr [rbp - 48], rax
	lea rdi, [rbx + r13]
	add rdi, 120
	mov edx, 8
	mov rsi, r15
	call memcpy_import
	movzx ecx, byte ptr [rbp - 49]
	xor cl, 11
	cmp byte ptr [rbp - 50], 0
	mov eax, 512
	cmovne r12d, eax
	mov word ptr [rbp - 48], r12w
	lea rdi, [r13 + rbx + 56]
	movzx r14d, cl
	mov eax, 9
	cmovne r14d, eax
	mov edx, 2
	mov rsi, r15
	call memcpy_import
	mov word ptr [rbp - 48], r12w
	lea rdi, [rbx + r13]
	add rdi, 58
	mov edx, 2
	mov rsi, r15
	call memcpy_import
	mov ecx, r14d
	shl r12d, cl
	movzx ecx, byte ptr [rbp - 51]
	shr r12d, cl
	mov dword ptr [rbp - 48], r12d
	lea rdi, [rbx + r13]
	add rdi, 84
	mov edx, 4
	mov rsi, r15
	call memcpy_import
	cmp r13, 3072
	jne .L2a1e0
	mov byte ptr [rbp - 48], 71
	lea rdi, [rbx + r13]
	add rdi, 63
	mov edx, 1
	lea rsi, [rbp - 48]
	call memcpy_import
	jmp .L2a1e0
.L2a3a1:
	mov byte ptr [rip + textures_byte_2280c0], 1
	mov rax, qword ptr [rip + textures_data_2280b8]
	test rax, rax
	je .L2a1c5
	lea rdi, [rip + aOwnTexturesThe_1]
	jmp .L2a1c3
.L2a3c4:
	mov byte ptr [rip + textures_byte_2280c0], 1
	mov rax, qword ptr [rip + textures_data_2280b8]
	test rax, rax
	je .L2a1c5
	lea rdi, [rip + aOwnTexturesThe_2]
	jmp .L2a1c3
.L2a3e7:
	mov dword ptr [rip + textures_int_22910c], 1986002960
	mov qword ptr [rip + textures_long_2281c8], 0
	mov r14, qword ptr [rip + textures_long_2280c8]
	mov rbx, r14
	and rbx, -64
	add r14, 480
	jmp .L2a417
.L2a413:
	add rbx, 64
.L2a417:
	cmp rbx, r14
	jae .L2a432
	clflush byte ptr [rbx]
	mov rax, qword ptr [rip + long_1fbc98]
	test rax, rax
	je .L2a413
	mov rdi, rbx
	call rax
	jmp .L2a413
.L2a432:
	mfence
	lea rax, [rip + textures_data_2290d0]
	mov qword ptr [rbp - 48], rax
	lea rdi, [rip + textures_data_2280f0]
	lea rsi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov word ptr [rbp - 48], 16
	lea rdi, [rip + textures_data_2280f8]
	lea rsi, [rbp - 48]
	mov edx, 2
	call memcpy_import
	lea rax, [rip + textures_data_228150]
	mov qword ptr [rbp - 48], rax
	lea rdi, [rip + textures_data_228100]
	lea rsi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov byte ptr [rip + textures_byte_2280c1], 1
	mov al, 1
	jmp .L2a1c7
.L2a49e:
	mov byte ptr [rip + textures_byte_2280c0], 1
	mov rax, qword ptr [rip + textures_data_2280b8]
	test rax, rax
	je .L2a1c5
	lea rdi, [rip + aOwnTexturesOut]
	jmp .L2a1c3
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size copy_game_texture_descriptor, . - copy_game_texture_descriptor
.endif

// Returns the host's own texture for special identifiers, building it on first use.
.ifndef FROM_C_get_own_texture_resource
	.section .text.get_own_texture_resource,"ax",@progbits
	.globl get_own_texture_resource
	.type get_own_texture_resource,@function
get_own_texture_resource:
	cmp byte ptr [rip + textures_byte_2280c1], 1
	jne .L2a601
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r14d, esi
	add r14d, 2308964351
	xor eax, eax
	cmp r14d, 15
	ja .L2a714
	cmp qword ptr [rip + textures_data_228098], rdi
	jne .L2a714
	mov ebx, 15
	cmp r14d, 15
	je .L2a709
	mov ebx, r14d
	mov rax, rbx
	shl rax, 8
	lea rcx, [rip + textures_data_2281d0]
	lea r15, [rax + rcx]
	add r15, 24
	lea rdi, [rbp - 80]
	mov edx, 8
	mov rsi, r15
	call memcpy_import
	cmp qword ptr [rbp - 80], 0
	jne .L2a709
	cmp r14d, 7
	setb cl
	cmp r14d, 12
	sete al
	or cl, al
	xor edx, edx
	cmp r14d, 13
	setb sil
	setae dl
	shl edx, 10
	add edx, 1024
	xor sil, 11
	test cl, cl
	mov r12d, 512
	cmove r12d, edx
	movzx edx, sil
	mov ecx, 9
	cmove ecx, edx
	mov r13d, r12d
	shl r13d, cl
	mov ecx, eax
	shr r13d, cl
	mov rdi, r13
	or rdi, 4096
	call qword ptr [rip + textures_data_2280a8]
	mov rdx, rax
	xor eax, eax
	test rdx, rdx
	je .L2a714
	mov rcx, r15
	add rdx, 4095
	mov r15, rdx
	and r15, -4096
	je .L2a714
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 96], rcx
	mov rdi, r15
	xor esi, esi
	mov rdx, r13
	call memset
	add r13, r15
	mov qword ptr [rbp - 48], r15
	cmp r15, r13
	jae .L2a630
	mov r15, qword ptr [rbp - 48]
	jmp .L2a619
.L2a601:
	xor eax, eax
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2a610:
	add r15, 64
	cmp r15, r13
	jae .L2a630
.L2a619:
	clflush byte ptr [r15]
	mov rax, qword ptr [rip + long_1fbc98]
	test rax, rax
	je .L2a610
	mov rdi, r15
	call rax
	jmp .L2a610
.L2a630:
	mfence
	mov rax, qword ptr [rip + textures_long_2280c8]
	mov r15, rbx
	shl r15, 5
	lea rdi, [rax + r15]
	dec r12d
	mov r13, qword ptr [rbp - 48]
	mov rcx, r13
	shr rcx, 8
	mov rsi, qword ptr [rbp - 88]
	shr rsi, 40
	cmp r14d, 12
	mov dword ptr [rbp - 80], ecx
	mov ecx, 3398434816
	mov edx, 3411017728
	cmove edx, ecx
	or edx, esi
	mov dword ptr [rbp - 76], edx
	mov ecx, 4026544128
	and ecx, dword ptr [rax + r15 + 8]
	mov eax, r12d
	shr eax, 2
	shl r12d, 14
	or r12d, eax
	or r12d, ecx
	mov dword ptr [rbp - 72], r12d
	movaps xmm0, xmmword ptr [rip + textures_block_16bad0]
	movups xmmword ptr [rbp - 68], xmm0
	mov dword ptr [rbp - 52], 0
	lea rsi, [rbp - 80]
	mov edx, 32
	call memcpy_import
	mov rax, qword ptr [rip + textures_long_2280c8]
	lea r14, [rax + r15]
	and r14, -64
	add r15, rax
	add r15, 32
	jmp .L2a6d4
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L2a6d0:
	add r14, 64
.L2a6d4:
	cmp r14, r15
	jae .L2a6f0
	clflush byte ptr [r14]
	mov rax, qword ptr [rip + long_1fbc98]
	test rax, rax
	je .L2a6d0
	mov rdi, r14
	call rax
	jmp .L2a6d0
.L2a6f0:
	mfence
	mov qword ptr [rbp - 80], r13
	lea rsi, [rbp - 80]
	mov edx, 8
	mov rdi, qword ptr [rbp - 96]
	call memcpy_import
.L2a709:
	lea rax, [rip + textures_data_228150]
	mov rax, qword ptr [rax + 8*rbx]
.L2a714:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_own_texture_resource, . - get_own_texture_resource
.endif

// Stores a value in the own texture table.
.ifndef FROM_C_set_own_texture_pointer
	.section .text.set_own_texture_pointer,"ax",@progbits
	.globl set_own_texture_pointer
	.type set_own_texture_pointer,@function
set_own_texture_pointer:
	push rbp
	mov rbp, rsp
	movsxd rax, edi
	lea rcx, [rip + textures_data_228150]
	mov qword ptr [rcx + 8*rax], rsi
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
	.size set_own_texture_pointer, . - set_own_texture_pointer
.endif

// Unsure: checks four game textures and prepares a coverage bitmap for drawing into them.
.ifndef FROM_C_begin_game_map_overlay
	.section .text.begin_game_map_overlay,"ax",@progbits
	.globl begin_game_map_overlay
	.type begin_game_map_overlay,@function
begin_game_map_overlay:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rbx, rsi
	mov r14, rdi
	call restore_game_overlay_textures
	call release_all_blur_tiles
	mov rdi, qword ptr [rip + long_229200]
	mov esi, dword ptr [rip + textures_int_229208]
	call get_checked_texture_memory
	mov qword ptr [rbp - 48], rax
	test rax, rax
	je .L2c3d2
	mov rdi, qword ptr [rip + textures_long_229210]
	mov esi, dword ptr [rip + textures_int_229218]
	call get_checked_texture_memory
	mov qword ptr [rbp - 40], rax
	test rax, rax
	je .L2c3d2
	mov rdi, qword ptr [rip + textures_long_229220]
	mov esi, dword ptr [rip + textures_int_229228]
	call get_checked_texture_memory
	mov qword ptr [rbp - 32], rax
	test rax, rax
	je .L2c3d2
	mov rdi, qword ptr [rip + textures_long_229230]
	mov esi, dword ptr [rip + textures_int_229238]
	call get_checked_texture_memory
	mov qword ptr [rbp - 24], rax
	test rax, rax
	je .L2c3d2
	lea rdi, [rip + textures_long_229240]
	lea rsi, [rbp - 48]
	mov edx, 32
	call memcpy_import
	mov qword ptr [rip + textures_long_229260], r14
	mov qword ptr [rip + textures_long_229268], rbx
	mov rsi, qword ptr [rip + textures_long_229240]
	mov r14d, 262144
	mov edx, 262144
	mov rdi, rbx
	call memcpy_import
	add r14, qword ptr [rip + textures_long_229268]
	mov rsi, qword ptr [rip + textures_long_229248]
	mov edx, 262144
	mov rdi, r14
	call memcpy_import
	mov edi, 524288
	add rdi, qword ptr [rip + textures_long_229268]
	mov rsi, qword ptr [rip + textures_long_229250]
	mov edx, 262144
	call memcpy_import
	mov edi, 786432
	add rdi, qword ptr [rip + textures_long_229268]
	mov rsi, qword ptr [rip + textures_long_229258]
	mov edx, 262144
	call memcpy_import
	lea rbx, [rip + textures_data_229270]
	xor r14d, r14d
	mov edx, 8288
	mov rdi, rbx
	xor esi, esi
	call memset
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2c320:
	mov rax, r14
	shl rax, 4
	add rax, rbx
	xor ecx, ecx
	.byte 0x0f,0x1f,0x40,0x00
.L2c330:
	mov edx, ecx
	and dl, 62
	mov esi, ecx
	shr esi, 6
	mov rdi, qword ptr [rax + 8*rsi]
	bts rdi, rdx
	or dl, 1
	bts rdi, rdx
	mov qword ptr [rax + 8*rsi], rdi
	add ecx, 2
	cmp ecx, 128
	jne .L2c330
	inc r14
	cmp r14, 256
	jne .L2c320
	xor eax, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2c370:
	mov rcx, rax
	shl rcx, 4
	add rcx, rbx
	xor edx, edx
	.byte 0x0f,0x1f,0x40,0x00
.L2c380:
	mov esi, edx
	and sil, 62
	mov edi, edx
	shr edi, 6
	mov r8, qword ptr [rcx + 8*rdi + 4144]
	bts r8, rsi
	or sil, 1
	bts r8, rsi
	mov qword ptr [rcx + 8*rdi + 4144], r8
	add edx, 2
	cmp edx, 128
	jne .L2c380
	inc rax
	cmp rax, 256
	jne .L2c370
	mov dword ptr [rip + textures_int_22b2d0], 4294967295
	mov byte ptr [rip + textures_byte_22b2d4], 0
	mov al, 1
	jmp .L2c3d4
.L2c3d2:
	xor eax, eax
.L2c3d4:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	nop dword ptr [rax]
	.size begin_game_map_overlay, . - begin_game_map_overlay
.endif

// Restores the four game textures and ends the overlay session.
.ifndef FROM_C_restore_game_overlay_textures
	.section .text.restore_game_overlay_textures,"ax",@progbits
	.globl restore_game_overlay_textures
	.type restore_game_overlay_textures,@function
restore_game_overlay_textures:
	cmp qword ptr [rip + textures_long_229260], 0
	je .L2c5e8
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, 16
	xor r13d, r13d
	lea r15, [rip + long_229200]
	xor r12d, r12d
	jmp .L2c428
.L2c410:
	inc r12
	add r13, 8
	add rbx, 262144
	cmp r12, 4
	je .L2c4fa
.L2c428:
	mov eax, r12d
	shr eax
	imul r14, rax, 4144
	lea rax, [rip + textures_data_229270]
	cmp byte ptr [r14 + rax + 4136], 0
	je .L2c410
	mov rdi, qword ptr [r15 + 2*r13]
	mov esi, dword ptr [r15 + 2*r13 + 8]
	call get_checked_texture_memory
	lea rcx, [rip + textures_long_229240]
	cmp rax, qword ptr [r13 + rcx]
	jne .L2c410
	mov eax, r12d
	and eax, 2
	lea rcx, [rip + textures_long_229240]
	mov rdi, qword ptr [rcx + 8*rax]
	lea rax, [rip + textures_data_229270]
	lea rsi, [r14 + rax]
	add rsi, 4104
	mov edx, 16
	call memcmp
	test eax, eax
	jne .L2c410
	mov eax, r12d
	shl rax, 3
	or rax, 8
	lea rcx, [rip + textures_long_229240]
	mov rdi, qword ptr [rax + rcx]
	lea rax, [rip + textures_data_229270]
	lea rsi, [r14 + rax]
	add rsi, 4120
	mov edx, 16
	call memcmp
	test eax, eax
	jne .L2c410
	lea rax, [rip + textures_long_229240]
	mov rdi, qword ptr [r13 + rax]
	add rdi, 16
	mov rsi, qword ptr [rip + textures_long_229268]
	add rsi, rbx
	mov edx, 262128
	call memcpy_import
	jmp .L2c410
.L2c4fa:
	xor r12d, r12d
	jmp .L2c510
	nop
.L2c500:
	mfence
.L2c503:
	inc r12
	cmp r12, 4
	je .L2c5b3
.L2c510:
	mov eax, r12d
	shr eax
	imul rax, rax, 4144
	lea rcx, [rip + textures_data_229270]
	cmp byte ptr [rax + rcx + 4136], 0
	je .L2c503
	mov rax, r12
	shl rax, 4
	mov rdi, qword ptr [rax + r15]
	mov esi, dword ptr [rax + r15 + 8]
	call get_checked_texture_memory
	lea rcx, [rip + textures_long_229240]
	cmp rax, qword ptr [rcx + 8*r12]
	jne .L2c503
	mov rsi, r12
	shl rsi, 18
	add rsi, qword ptr [rip + textures_long_229268]
	mov edx, 16
	mov rdi, rax
	call memcpy_import
	lea rax, [rip + textures_long_229240]
	mov r14, qword ptr [rax + 8*r12]
	mov rbx, r14
	and rbx, -64
	add r14, 262144
	jmp .L2c594
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2c590:
	add rbx, 64
.L2c594:
	cmp rbx, r14
	jae .L2c500
	clflush byte ptr [rbx]
	mov rax, qword ptr [rip + long_1fbc98]
	test rax, rax
	je .L2c590
	mov rdi, rbx
	call rax
	jmp .L2c590
.L2c5b3:
	mov qword ptr [rip + textures_long_229260], 0
	mov qword ptr [rip + textures_long_229268], 0
	mov dword ptr [rip + textures_int_22b2d0], 4294967295
	mov byte ptr [rip + textures_byte_22b2d4], 0
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L2c5e8:
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size restore_game_overlay_textures, . - restore_game_overlay_textures
.endif

// Returns a texture's memory only when size and format match.
.ifndef FROM_C_get_checked_texture_memory
	.section .text.get_checked_texture_memory,"ax",@progbits
	.globl get_checked_texture_memory
	.type get_checked_texture_memory,@function
get_checked_texture_memory:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, esi
	mov r14, rdi
	call get_texture_lookup_function
	test rax, rax
	je .L2c6bc
	mov rcx, rax
	xor eax, eax
	test r14, r14
	je .L2c6be
	test ebx, ebx
	je .L2c6be
	mov rdi, r14
	mov esi, ebx
	call rcx
	test rax, rax
	je .L2c6bc
	mov rbx, rax
	lea rsi, [rax + 56]
	lea rdi, [rbp - 20]
	mov edx, 2
	call memcpy_import
	movzx eax, word ptr [rbp - 20]
	cmp eax, 512
	jne .L2c6bc
	lea rsi, [rbx + 58]
	lea rdi, [rbp - 22]
	mov edx, 2
	call memcpy_import
	movzx eax, word ptr [rbp - 22]
	cmp eax, 512
	jne .L2c6bc
	lea rsi, [rbx + 62]
	lea rdi, [rbp - 17]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 17], 1
	jne .L2c6bc
	lea rsi, [rbx + 63]
	lea rdi, [rbp - 18]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 18], 98
	jne .L2c6bc
	add rbx, 24
	lea rdi, [rbp - 32]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 32]
	jmp .L2c6be
.L2c6bc:
	xor eax, eax
.L2c6be:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_checked_texture_memory, . - get_checked_texture_memory
.endif

// Tells whether an overlay session is open.
.ifndef FROM_C_is_game_texture_overlay_active
	.section .text.is_game_texture_overlay_active,"ax",@progbits
	.globl is_game_texture_overlay_active
	.type is_game_texture_overlay_active,@function
is_game_texture_overlay_active:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + textures_long_229260], 0
	setne al
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_game_texture_overlay_active, . - is_game_texture_overlay_active
.endif

// Clips a rectangle to 128 by 256 and prepares marking it dirty.
.ifndef FROM_C_mark_overlay_dirty_rectangle
	.section .text.mark_overlay_dirty_rectangle,"ax",@progbits
	.globl mark_overlay_dirty_rectangle
	.type mark_overlay_dirty_rectangle,@function
mark_overlay_dirty_rectangle:
	mov r9d, edi
	sar r9d, 31
	and r9d, edi
	add r9d, edx
	xor r8d, r8d
	test edi, edi
	cmovle edi, r8d
	mov r10d, esi
	sar r10d, 31
	and r10d, esi
	add r10d, ecx
	test esi, esi
	cmovg r8d, esi
	lea ecx, [r9 + rdi]
	mov eax, 128
	sub eax, edi
	cmp ecx, 129
	cmovl eax, r9d
	lea ecx, [r10 + r8]
	mov edx, 256
	sub edx, r8d
	cmp ecx, 257
	cmovl edx, r10d
	cmp qword ptr [rip + textures_long_229260], 0
	je inside_2c7fc
	test eax, eax
	jle inside_2c7fc
	test edx, edx
	jle inside_2c7fc
	.size mark_overlay_dirty_rectangle, . - mark_overlay_dirty_rectangle
.endif

// Sets the bits of the covered cells in the dirty map.
.ifndef FROM_C_set_dirty_rectangle_bits
	.section .text.set_dirty_rectangle_bits,"ax",@progbits
	.globl set_dirty_rectangle_bits
	.type set_dirty_rectangle_bits,@function
set_dirty_rectangle_bits:
	push rbp
	mov rbp, rsp
	push rbx
	add edx, r8d
	add eax, edi
	mov esi, r8d
	lea r8, [rip + textures_data_229270]
	mov r9, rsi
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L2c780:
	mov r10, r9
	shl r10, 4
	add r10, r8
	mov ecx, edi
	.byte 0x0f,0x1f,0x40,0x00
.L2c790:
	mov r11d, 1
	shl r11, cl
	mov ebx, ecx
	shr ebx, 6
	or qword ptr [r10 + 8*rbx], r11
	inc ecx
	cmp ecx, eax
	jl .L2c790
	inc r9
	cmp edx, r9d
	jg .L2c780
	pop rbx
	pop rbp
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2c7c0:
	mov r9, rsi
	shl r9, 4
	add r9, r8
	mov ecx, edi
	.byte 0x0f,0x1f,0x40,0x00
.L2c7d0:
	mov r10d, 1
	shl r10, cl
	mov r11d, ecx
	shr r11d, 6
	or qword ptr [r9 + 8*r11 + 4144], r10
	inc ecx
	cmp ecx, eax
	jl .L2c7d0
	inc rsi
	cmp edx, esi
	jg .L2c7c0
	mov byte ptr [rip + textures_byte_22b2d4], 1
	.globl inside_2c7fc
inside_2c7fc:
	ret
	nop dword ptr [rax]
	.size set_dirty_rectangle_bits, . - set_dirty_rectangle_bits
.endif

// Returns true when nothing was marked dirty.
.ifndef FROM_C_is_overlay_texture_clean
	.section .text.is_overlay_texture_clean,"ax",@progbits
	.globl is_overlay_texture_clean
	.type is_overlay_texture_clean,@function
is_overlay_texture_clean:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rip + textures_byte_22b2d4]
	xor al, 1
	pop rbp
	ret
	nop
	.size is_overlay_texture_clean, . - is_overlay_texture_clean
.endif

// Writes the marked parts into one of the two game textures and switches buffers.
.ifndef FROM_C_compose_overlay_into_texture
	.section .text.compose_overlay_into_texture,"ax",@progbits
	.globl compose_overlay_into_texture
	.type compose_overlay_into_texture,@function
compose_overlay_into_texture:
	inc qword ptr [rip + textures_long_22b2d8]
	cmp qword ptr [rip + textures_long_229260], 0
	je .L2caea
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rdi, qword ptr [rip + long_229200]
	mov esi, dword ptr [rip + textures_int_229208]
	call get_checked_texture_memory
	test rax, rax
	je .L2cae3
	xor ecx, ecx
	mov qword ptr [rbp - 56], rcx
	lea r9, [rip + textures_long_229240]
	xor ebx, ebx
.L2c860:
	mov r14d, ebx
	shr r14d
	mov r13d, r14d
	cmp rax, qword ptr [r9 + 8*rbx]
	je .L2ca00
	mov r15d, ebx
	and r15d, 2
.L2c87a:
	mov dword ptr [rbp - 48], r14d
	inc qword ptr [rip + textures_long_22b2f0]
	mov eax, r15d
	shl eax, 4
	lea r14, [rip + long_229200]
	mov rdi, qword ptr [rax + r14]
	mov esi, dword ptr [rax + r14 + 8]
	call get_checked_texture_memory
	lea rcx, [rip + textures_long_229240]
	mov qword ptr [rcx + 8*r15], rax
	mov r12d, ebx
	or r12d, 1
	mov rax, r12
	shl rax, 4
	mov rdi, qword ptr [rax + r14]
	mov esi, dword ptr [rax + r14 + 8]
	call get_checked_texture_memory
	lea r9, [rip + textures_long_229240]
	mov qword ptr [r9 + 8*r12], rax
	test rax, rax
	je .L2ca90
	mov rsi, qword ptr [r9 + 8*r15]
	test rsi, rsi
	je .L2ca90
	mov edi, ebx
	and edi, 2
	shl edi, 18
	add rdi, qword ptr [rip + textures_long_229268]
	mov edx, 262144
	mov r14, r9
	call memcpy_import
	mov edi, r12d
	shl edi, 18
	add rdi, qword ptr [rip + textures_long_229268]
	mov rsi, qword ptr [r14 + 8*r12]
	mov edx, 262144
	call memcpy_import
	imul rcx, r13, 4144
	lea rdx, [rip + textures_data_229270]
	lea rax, [rdx + rcx]
	mov byte ptr [rcx + rdx + 4136], 0
	xor ecx, ecx
	mov r10d, dword ptr [rbp - 48]
	nop
.L2c940:
	xor edx, edx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2c950:
	mov esi, edx
	and sil, 62
	mov rdi, rcx
	shl rdi, 4
	add rdi, rax
	mov r8d, edx
	shr r8d, 6
	mov r9, qword ptr [rdi + 8*r8]
	bts r9, rsi
	or sil, 1
	bts r9, rsi
	mov qword ptr [rdi + 8*r8], r9
	add edx, 2
	cmp edx, 128
	jne .L2c950
	inc rcx
	cmp rcx, 256
	jne .L2c940
	cmp dword ptr [rip + textures_int_22b2d0], r10d
	jne .L2c9a5
	mov dword ptr [rip + textures_int_22b2d0], 4294967295
.L2c9a5:
	mov byte ptr [rip + textures_byte_22b2d4], 1
	lea r9, [rip + textures_long_229240]
.L2c9b3:
	lea r15, [rbx + 1]
	cmp rbx, 3
	setae al
	mov qword ptr [rbp - 56], rax
	cmp r15, 4
	je .L2ca90
	mov rax, r15
	shl rax, 4
	lea rcx, [rip + long_229200]
	mov rdi, qword ptr [rax + rcx]
	mov esi, dword ptr [rax + rcx + 8]
	call get_checked_texture_memory
	lea r9, [rip + textures_long_229240]
	mov rbx, r15
	test rax, rax
	jne .L2c860
	jmp .L2ca90
	nop
.L2ca00:
	imul r12, r13, 4144
	lea rax, [rip + textures_data_229270]
	cmp byte ptr [r12 + rax + 4136], 0
	je .L2c9b3
	mov r15d, ebx
	and r15d, 2
	mov eax, r15d
	mov rdi, qword ptr [r9 + 8*rax]
	lea rax, [rip + textures_data_229270]
	lea rsi, [r12 + rax]
	add rsi, 4104
	mov edx, 16
	call memcmp
	test eax, eax
	jne .L2c87a
	mov eax, ebx
	shl rax, 3
	or rax, 8
	lea rcx, [rip + textures_long_229240]
	mov rdi, qword ptr [rax + rcx]
	lea rax, [rip + textures_data_229270]
	lea rsi, [r12 + rax]
	add rsi, 4120
	mov edx, 16
	call memcmp
	test eax, eax
	lea r9, [rip + textures_long_229240]
	jne .L2c87a
	jmp .L2c9b3
.L2ca90:
	test byte ptr [rbp - 56], 1
	je .L2cae3
	mov eax, dword ptr [rip + textures_int_22b2d0]
	xor r10d, r10d
	test eax, eax
	sete cl
	cmp byte ptr [rip + textures_byte_22b2d4], 1
	jne .L2cea9
	test eax, eax
	js .L2caed
	sete dl
	mov rsi, qword ptr [rip + textures_long_22b2d8]
	movzx edx, dl
	imul rdi, rdx, 4144
	lea r8, [rip + textures_data_229270]
	sub rsi, qword ptr [rdi + r8 + 4096]
	cmp rsi, 2
	jae .L2cafa
	jmp .L2cea9
.L2cae3:
	xor eax, eax
	jmp .L2ceae
.L2caea:
	xor eax, eax
	ret
.L2caed:
	sete dl
	movzx edx, dl
	lea r8, [rip + textures_data_229270]
.L2cafa:
	mov r10b, cl
	mov dword ptr [rbp - 76], r10d
	xor ecx, ecx
	test eax, eax
	sete cl
	imul rax, rdx, 4144
	mov qword ptr [rbp - 88], rax
	add rax, r8
	mov qword ptr [rbp - 48], rax
	add ecx, ecx
	mov qword ptr [rbp - 56], rcx
	xor edx, edx
	jmp .L2cb4b
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2cb30:
	mov rdx, qword ptr [rbp - 72]
	inc rdx
	cmp rdx, 256
	lea r9, [rip + textures_long_229240]
	je .L2cc72
.L2cb4b:
	mov eax, edx
	shr eax, 7
	add eax, dword ptr [rbp - 56]
	mov r14, qword ptr [r9 + 8*rax]
	mov eax, edx
	and eax, 4
	shl eax, 6
	mov ecx, edx
	and ecx, 8
	shl ecx, 7
	mov r13d, edx
	shl r13d, 4
	and r13d, 48
	or r13d, eax
	or r13d, ecx
	mov ebx, edx
	shr ebx
	and ebx, 56
	mov r12, rdx
	shl r12, 11
	mov qword ptr [rbp - 72], rdx
	shl rdx, 4
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rdx
	mov r15, qword ptr [rax + rdx]
	test r15, r15
	je .L2cbfa
	nop
.L2cba0:
	tzcnt rsi, r15
	mov eax, esi
	shl eax, 6
	mov ecx, esi
	and ecx, 4
	shl ecx, 7
	mov edx, esi
	and edx, 8
	shl edx, 8
	movzx eax, al
	or eax, ecx
	or eax, edx
	mov edi, esi
	shr edi, 4
	or edi, ebx
	shl edi, 12
	or edi, eax
	or edi, r13d
	add rdi, r14
	shl esi, 4
	or rsi, r12
	add rsi, qword ptr [rip + textures_long_229260]
	mov edx, 16
	call memcpy_import
	inc qword ptr [rip + textures_data_22b2e8]
	lea rax, [r15 - 1]
	and r15, rax
	jne .L2cba0
.L2cbfa:
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 64]
	mov r15, qword ptr [rax + rcx + 8]
	test r15, r15
	je .L2cb30
.L2cc10:
	tzcnt rax, r15
	mov esi, eax
	or esi, 64
	mov ecx, eax
	shl ecx, 6
	mov edx, eax
	and edx, 4
	shl edx, 7
	and eax, 8
	shl eax, 8
	movzx ecx, cl
	or ecx, edx
	or ecx, eax
	mov edi, esi
	shr edi, 4
	or edi, ebx
	shl edi, 12
	or edi, ecx
	or edi, r13d
	add rdi, r14
	shl esi, 4
	or esi, r12d
	add rsi, qword ptr [rip + textures_long_229260]
	mov edx, 16
	call memcpy_import
	inc qword ptr [rip + textures_data_22b2e8]
	lea rax, [r15 - 1]
	and r15, rax
	jne .L2cc10
	jmp .L2cb30
.L2cc72:
	xor r14d, r14d
	jmp .L2cc94
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2cc80:
	lea rax, [r14 + 4]
	cmp r14, 252
	mov r14, rax
	jae .L2ce02
.L2cc94:
	mov rsi, r14
	or rsi, 1
	mov rcx, r14
	or rcx, 2
	mov rdx, r14
	or rdx, 3
	mov r12d, r14d
	shr r12d, 7
	add r12d, dword ptr [rbp - 56]
	mov eax, r14d
	and eax, 4
	shl eax, 6
	mov r13d, r14d
	and r13d, 8
	shl r13d, 7
	or r13d, eax
	mov ebx, r14d
	mov rdi, r14
	shl rdi, 4
	shl rsi, 4
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 104], rsi
	mov r15, qword ptr [rax + rsi]
	mov qword ptr [rbp - 96], rdi
	or r15, qword ptr [rax + rdi]
	shr ebx
	shl rcx, 4
	mov qword ptr [rbp - 72], rcx
	or r15, qword ptr [rax + rcx]
	and ebx, 56
	shl rdx, 4
	mov qword ptr [rbp - 64], rdx
	or r15, qword ptr [rax + rdx]
	jne .L2cd49
.L2cd0c:
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 104]
	mov r15, qword ptr [rax + rcx + 8]
	mov rcx, qword ptr [rbp - 96]
	or r15, qword ptr [rax + rcx + 8]
	mov rcx, qword ptr [rbp - 72]
	or r15, qword ptr [rax + rcx + 8]
	mov rcx, qword ptr [rbp - 64]
	or r15, qword ptr [rax + rcx + 8]
	jne .L2cdad
	jmp .L2cc80
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L2cd40:
	lea rax, [r15 - 1]
	and r15, rax
	je .L2cd0c
.L2cd49:
	mov rdi, qword ptr [r9 + 8*r12]
	tzcnt rax, r15
	mov ecx, eax
	shl ecx, 6
	mov edx, eax
	and edx, 4
	shl edx, 7
	mov esi, eax
	and esi, 8
	shl esi, 8
	movzx ecx, cl
	or ecx, edx
	or ecx, esi
	shr eax, 4
	or eax, ebx
	shl eax, 12
	or eax, ecx
	or eax, r13d
	clflush byte ptr [rdi + rax]
	mov rcx, qword ptr [rip + long_1fbc98]
	test rcx, rcx
	je .L2cd40
	add rdi, rax
	call rcx
	lea r9, [rip + textures_long_229240]
	jmp .L2cd40
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L2cda0:
	lea rax, [r15 - 1]
	and r15, rax
	je .L2cc80
.L2cdad:
	mov rdi, qword ptr [r9 + 8*r12]
	tzcnt rax, r15
	mov ecx, eax
	shl ecx, 6
	mov edx, eax
	and edx, 4
	shl edx, 7
	mov esi, eax
	and esi, 8
	shl esi, 8
	movzx ecx, cl
	or ecx, edx
	or ecx, esi
	shr eax, 4
	or eax, ebx
	shl eax, 12
	or eax, ecx
	or eax, r13d
	or eax, 16384
	clflush byte ptr [rdi + rax]
	mov rcx, qword ptr [rip + long_1fbc98]
	test rcx, rcx
	je .L2cda0
	add rdi, rax
	call rcx
	lea r9, [rip + textures_long_229240]
	jmp .L2cda0
.L2ce02:
	mfence
	mov edx, 4096
	mov rdi, qword ptr [rbp - 48]
	xor esi, esi
	mov r14, r9
	call memset
	lea rbx, [rip + textures_data_229270]
	mov r15, qword ptr [rbp - 88]
	lea rdi, [r15 + rbx]
	add rdi, 4104
	mov r12, qword ptr [rbp - 56]
	lea eax, [8*r12]
	mov rsi, qword ptr [rax + r14]
	mov edx, 16
	call memcpy_import
	lea rdi, [r15 + rbx]
	add rdi, 4120
	lea eax, [8*r12 + 8]
	mov rsi, qword ptr [rax + r14]
	mov edx, 16
	call memcpy_import
	mov byte ptr [r15 + rbx + 4136], 1
	mov eax, dword ptr [rip + textures_int_22b2d0]
	test eax, eax
	js .L2ce92
	mov rcx, qword ptr [rip + textures_long_22b2d8]
	imul rax, rax, 4144
	mov qword ptr [rax + rbx + 4096], rcx
.L2ce92:
	mov eax, dword ptr [rbp - 76]
	mov dword ptr [rip + textures_int_22b2d0], eax
	mov byte ptr [rip + textures_byte_22b2d4], 0
	inc qword ptr [rip + textures_block_22b2e0]
.L2cea9:
	test eax, eax
	setns al
.L2ceae:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size compose_overlay_into_texture, . - compose_overlay_into_texture
.endif

// Returns the texture pointer of the currently shown buffer.
.ifndef FROM_C_get_overlay_texture_address
	.section .text.get_overlay_texture_address,"ax",@progbits
	.globl get_overlay_texture_address
	.type get_overlay_texture_address,@function
get_overlay_texture_address:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp dword ptr [rip + textures_int_22b2d0], 0
	setg al
	lea eax, [rdi + 2*rax]
	movsxd rcx, eax
	shl rcx, 4
	lea rdx, [rip + long_229200]
	mov rax, qword ptr [rcx + rdx]
	mov edx, dword ptr [rcx + rdx + 8]
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size get_overlay_texture_address, . - get_overlay_texture_address
.endif

// Copies the counters of the composer into the caller's record.
.ifndef FROM_C_get_overlay_texture_statistics
	.section .text.get_overlay_texture_statistics,"ax",@progbits
	.globl get_overlay_texture_statistics
	.type get_overlay_texture_statistics,@function
get_overlay_texture_statistics:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rcx, qword ptr [rip + textures_long_22b2f0]
	mov qword ptr [rdi + 16], rcx
	movups xmm0, xmmword ptr [rip + textures_block_22b2e0]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x66,0x90
	.size get_overlay_texture_statistics, . - get_overlay_texture_statistics
.endif

// Clears the overlay session state.
.ifndef FROM_C_reset_overlay_texture_session
	.section .text.reset_overlay_texture_session,"ax",@progbits
	.globl reset_overlay_texture_session
	.type reset_overlay_texture_session,@function
reset_overlay_texture_session:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + textures_long_229240]
	mov edx, 32
	xor esi, esi
	call memset
	lea rdi, [rip + textures_data_229270]
	mov edx, 8288
	xor esi, esi
	call memset
	mov qword ptr [rip + textures_long_229260], 0
	mov qword ptr [rip + textures_long_229268], 0
	mov dword ptr [rip + textures_int_22b2d0], 4294967295
	mov byte ptr [rip + textures_byte_22b2d4], 0
	mov qword ptr [rip + textures_long_22b2d8], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rip + textures_block_22b2e0], xmm0
	mov qword ptr [rip + textures_long_22b2f0], 0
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
	.size reset_overlay_texture_session, . - reset_overlay_texture_session
.endif

// Locks the game's texture store and passes each texture to a callback.
.ifndef FROM_C_enumerate_game_textures
	.section .text.enumerate_game_textures,"ax",@progbits
	.globl enumerate_game_textures
	.type enumerate_game_textures,@function
enumerate_game_textures:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 64], rdi
	cmp qword ptr [rip + block_22bb08], 0
	je .L311f2
	mov rax, qword ptr [rip + textures_data_22baf0]
	test rax, rax
	je .L311f2
	cmp qword ptr [rip + block_22baf8], 0
	je .L311f2
	mov rdi, qword ptr [rip + block_22bae8]
	call rax
	mov rsi, qword ptr [rip + textures_data_22bb00]
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 56], rax
	cmp rax, 64
	ja .L311e5
	cmp qword ptr [rbp - 56], 0
	je .L310ba
	mov rax, qword ptr [rbp - 56]
	shl rax, 4
	lea rbx, [rax + 8*rax]
	mov r12d, 3
	xor r14d, r14d
	lea r13, [rbp - 44]
	jmp .L3107f
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L31070:
	add r14, 144
	inc r12d
	cmp rbx, r14
	je .L310ba
.L3107f:
	mov r15, qword ptr [rip + block_22bb08]
	lea rsi, [r14 + r15]
	mov edx, 4
	mov rdi, r13
	call memcpy_import
	mov esi, dword ptr [rbp - 44]
	test esi, esi
	je .L31070
	lea rdi, [r14 + r15]
	add rdi, 8
	xor edx, edx
	mov ecx, r12d
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 72]
	call visit_texture_entry
	jmp .L31070
.L310ba:
	mov r15, qword ptr [rbp - 56]
	add r15d, 3
	mov rdi, qword ptr [rip + textures_data_22bb10]
	mov edx, 528
	mov esi, 4
	mov ecx, r15d
	mov r14, qword ptr [rbp - 64]
	mov r8, r14
	mov rbx, qword ptr [rbp - 72]
	mov r9, rbx
	call visit_texture_dictionary
	mov rdi, qword ptr [rip + block_22bb18]
	mov edx, 528
	mov esi, 4
	mov ecx, r15d
	mov r8, r14
	mov r9, rbx
	call visit_texture_dictionary
	mov rdi, qword ptr [rip + textures_data_22bb20]
	mov edx, 136
	mov esi, 1
	mov qword ptr [rbp - 56], r15
	mov ecx, r15d
	mov r8, r14
	mov r9, rbx
	call visit_texture_dictionary
	mov rsi, qword ptr [rip + block_22bb28]
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	mov ecx, dword ptr [rbp - 44]
	lea eax, [rcx - 1]
	cmp eax, 255
	ja .L311e5
	mov r12d, 1
	xor r14d, r14d
	lea rbx, [rbp - 44]
	mov qword ptr [rbp - 80], rcx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L31170:
	mov r13, qword ptr [rip + textures_data_22bb30]
	lea r15, [r14 + r13]
	add r15, 106
	mov edx, 2
	mov rdi, rbx
	mov rsi, r15
	call memcpy_import
	cmp word ptr [rbp - 44], -1
	je .L311c8
	add r13, r14
	mov edx, 2
	mov rdi, rbx
	mov rsi, r15
	call memcpy_import
	movzx eax, word ptr [rbp - 44]
	add ax, word ptr [rbp - 56]
	movsx ecx, ax
	mov rdi, r13
	xor esi, esi
	xor edx, edx
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 72]
	call visit_texture_entry
.L311c8:
	mov rcx, qword ptr [rbp - 80]
	cmp ecx, 256
	ja .L311e5
	lea rax, [r12 + 1]
	sub r14, -128
	cmp r12, rcx
	mov r12, rax
	jb .L31170
.L311e5:
	mov rdi, qword ptr [rip + block_22bae8]
	call qword ptr [rip + block_22baf8]
.L311f2:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size enumerate_game_textures, . - enumerate_game_textures
.endif

// Compares a texture's name hashes with the known phone ones and keeps the largest.
.ifndef FROM_C_match_phone_screen_texture
	.section .text.match_phone_screen_texture,"ax",@progbits
	.globl match_phone_screen_texture
	.type match_phone_screen_texture,@function
match_phone_screen_texture:
	push rbp
	mov rbp, rsp
	mov ecx, dword ptr [rdi + 16]
	mov al, 1
	cmp ecx, 337716531
	je .L3126e
	cmp ecx, 1032504886
	je .L3126e
	cmp ecx, 2899214777
	sete al
	mov rcx, qword ptr [rdi + 24]
	movabs rdx, 2140651381650746179
	cmp rcx, rdx
	sete dl
	or dl, al
	movabs rax, -3353818948908754274
	cmp rcx, rax
	sete r8b
	movabs rax, 1750225694625508598
	cmp rcx, rax
	sete al
	or al, r8b
	or al, dl
.L3126e:
	mov ecx, dword ptr [rdi + 8]
	cmp ecx, 3
	jl .L3127c
	cmp byte ptr [rsi + 8], 0
	je .L3127e
.L3127c:
	pop rbp
	ret
.L3127e:
	test al, al
	je .L31289
	movss xmm0, dword ptr [rdi + 12]
	jmp .L312ad
.L31289:
	cmp dword ptr [rsi], 0
	jne .L3127c
	movzx edx, word ptr [rdi + 12]
	cmp edx, 512
	jne .L3127c
	movzx edx, word ptr [rdi + 14]
	cmp edx, 1024
	jne .L3127c
	movaps xmm0, xmmword ptr [rip + textures_block_16beb0]
.L312ad:
	mov dword ptr [rsi], ecx
	movss dword ptr [rsi + 4], xmm0
	mov byte ptr [rsi + 8], al
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size match_phone_screen_texture, . - match_phone_screen_texture
.endif

// Searches the game's textures for a given id and returns its address.
.ifndef FROM_C_find_texture_by_name_id
	.section .text.find_texture_by_name_id,"ax",@progbits
	.globl find_texture_by_name_id
	.type find_texture_by_name_id,@function
find_texture_by_name_id:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov dword ptr [rbp - 16], edi
	mov qword ptr [rbp - 8], 0
	lea rdi, [rip + store_matching_texture]
	lea rsi, [rbp - 16]
	call enumerate_game_textures
	mov rax, qword ptr [rbp - 8]
	add rsp, 16
	pop rbp
	ret
	nop dword ptr [rax]
	.size find_texture_by_name_id, . - find_texture_by_name_id
.endif

// Callback that keeps the texture whose id matches.
.ifndef FROM_C_store_matching_texture
	.section .text.store_matching_texture,"ax",@progbits
	.globl store_matching_texture
	.type store_matching_texture,@function
store_matching_texture:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rdi + 8]
	cmp eax, dword ptr [rsi]
	jne .L31302
	mov rax, qword ptr [rdi]
	mov qword ptr [rsi + 8], rax
.L31302:
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size store_matching_texture, . - store_matching_texture
.endif

// Returns the stored texture value.
.ifndef FROM_C_get_found_phone_texture
	.section .text.get_found_phone_texture,"ax",@progbits
	.globl get_found_phone_texture
	.type get_found_phone_texture,@function
get_found_phone_texture:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + long_22bb48]
	movzx edx, byte ptr [rip + int_22bb50]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_found_phone_texture, . - get_found_phone_texture
.endif

// Validates one texture entry and calls the callback with it.
.ifndef FROM_C_visit_texture_entry
	.section .text.visit_texture_entry,"ax",@progbits
	.globl visit_texture_entry
	.type visit_texture_entry,@function
visit_texture_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov r14, r9
	mov qword ptr [rbp - 88], r8
	mov r13d, ecx
	mov r15, rdx
	mov r12d, esi
	mov rsi, rdi
	lea rdi, [rbp - 216]
	mov edx, 128
	call memcpy_import
	test byte ptr [rbp - 107], 12
	je .L31990
.L3197e:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L31990:
	mov rsi, qword ptr [rbp - 136]
	lea rax, [rsi - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L3197e
	mov eax, esi
	and eax, 7
	jne .L3197e
	add rsi, 8
	lea rdi, [rbp - 80]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 80]
	lea rax, [rbx - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L3197e
	mov eax, ebx
	and eax, 7
	jne .L3197e
	mov rax, qword ptr [rbp - 136]
	mov qword ptr [rbp - 80], rax
	mov dword ptr [rbp - 72], r13d
	lea rdi, [rbp - 68]
	lea rsi, [rbx + 56]
	mov edx, 2
	call memcpy_import
	add rbx, 58
	lea rdi, [rbp - 42]
	mov edx, 2
	mov rsi, rbx
	call memcpy_import
	movzx eax, word ptr [rbp - 42]
	mov word ptr [rbp - 66], ax
	test r12d, r12d
	jne .L31a2e
	mov r12d, dword ptr [rbp - 208]
.L31a2e:
	mov dword ptr [rbp - 64], r12d
	mov qword ptr [rbp - 56], r15
	lea rdi, [rbp - 80]
	mov rsi, r14
	call qword ptr [rbp - 88]
	jmp .L3197e
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size visit_texture_entry, . - visit_texture_entry
.endif

// Walks the entries of a texture dictionary and visits each one.
.ifndef FROM_C_visit_texture_dictionary
	.section .text.visit_texture_dictionary,"ax",@progbits
	.globl visit_texture_dictionary
	.type visit_texture_dictionary,@function
visit_texture_dictionary:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov qword ptr [rbp - 168], r9
	mov qword ptr [rbp - 160], r8
	mov dword ptr [rbp - 92], ecx
	mov qword ptr [rbp - 64], rdx
	mov dword ptr [rbp - 44], esi
	mov rsi, rdi
	lea rdi, [rbp - 88]
	mov edx, 16
	call memcpy_import
	mov rax, qword ptr [rbp - 88]
	lea ecx, [rax - 4097]
	cmp ecx, 4294963200
	jae .L31ab1
.L31a9f:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L31ab1:
	mov rcx, qword ptr [rbp - 80]
	mov qword ptr [rbp - 56], rcx
	add rcx, -65536
	shr rcx, 16
	cmp rcx, 2147483646
	ja .L31a9f
	mov rcx, qword ptr [rbp - 56]
	and ecx, 7
	jne .L31a9f
	mov eax, eax
	mov qword ptr [rbp - 120], rax
	mov rcx, qword ptr [rbp - 64]
	shl rcx, 4
	add rcx, 16
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 184], rax
	mov rax, qword ptr [rbp - 56]
	lea rdx, [rax + 130]
	xor eax, eax
	lea r12, [rbp - 88]
	mov qword ptr [rbp - 112], rcx
	jmp .L31b2f
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L31b10:
	mov rax, qword ptr [rbp - 128]
	inc rax
	mov rcx, qword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 136]
	add rdx, rcx
	cmp rax, qword ptr [rbp - 120]
	je .L31a9f
.L31b2f:
	mov qword ptr [rbp - 128], rax
	imul rcx, rax
	mov rax, qword ptr [rbp - 56]
	lea rsi, [rcx + rax]
	add rsi, 16
	mov qword ptr [rbp - 144], rsi
	add rcx, rax
	mov qword ptr [rbp - 152], rcx
	mov qword ptr [rbp - 136], rdx
	mov qword ptr [rbp - 72], rdx
	xor ecx, ecx
	jmp .L31b89
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L31b70:
	mov rcx, qword ptr [rbp - 104]
	inc rcx
	mov rax, qword ptr [rbp - 72]
	add rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 72], rax
	cmp rcx, 16
	je .L31b10
.L31b89:
	mov rax, qword ptr [rbp - 152]
	mov qword ptr [rbp - 104], rcx
	lea rsi, [rax + rcx]
	mov edx, 1
	mov rdi, r12
	call memcpy_import
	cmp byte ptr [rbp - 88], -128
	je .L31b70
	cmp dword ptr [rbp - 44], 0
	jle .L31b70
	mov rax, qword ptr [rbp - 104]
	imul rax, qword ptr [rbp - 64]
	add rax, qword ptr [rbp - 144]
	mov qword ptr [rbp - 176], rax
	mov rbx, qword ptr [rbp - 72]
	xor r15d, r15d
	jmp .L31bf0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L31be0:
	inc r15
	sub rbx, -128
	cmp qword ptr [rbp - 184], r15
	je .L31b70
.L31bf0:
	mov edx, 2
	mov rdi, r12
	mov rsi, rbx
	call memcpy_import
	cmp word ptr [rbp - 88], -1
	je .L31be0
	lea r14, [rbx - 106]
	mov edx, 2
	mov rdi, r12
	mov rsi, rbx
	call memcpy_import
	movzx r13d, word ptr [rbp - 88]
	add r13w, word ptr [rbp - 92]
	mov edx, 8
	mov rdi, r12
	mov rsi, qword ptr [rbp - 176]
	call memcpy_import
	mov rdx, qword ptr [rbp - 88]
	movsx ecx, r13w
	add ecx, r15d
	mov rdi, r14
	xor esi, esi
	mov r8, qword ptr [rbp - 160]
	mov r9, qword ptr [rbp - 168]
	call visit_texture_entry
	jmp .L31be0
	.byte 0x66,0x90
	.size visit_texture_dictionary, . - visit_texture_dictionary
.endif

// Writes a line about a texture's size, name and model.
.ifndef FROM_C_log_found_texture
	.section .text.log_found_texture,"ax",@progbits
	.globl log_found_texture
	.type log_found_texture,@function
log_found_texture:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 128
	movzx r8d, word ptr [rdi + 12]
	movzx r9d, word ptr [rdi + 14]
	mov ecx, dword ptr [rdi + 8]
	mov r10d, dword ptr [rdi + 16]
	mov r11, qword ptr [rdi + 24]
	mov r14, r11
	shr r14, 32
	sub rsp, 8
	lea rdx, [rip + aPhoneTextureDU]
	lea rbx, [rbp - 144]
	mov esi, 128
	mov rdi, rbx
	xor eax, eax
	push r11
	push r14
	push r10
	call measure_text_length_import
	add rsp, 32
	mov rdi, rbx
	call qword ptr [rip + long_22bb38]
	add rsp, 128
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
	.size log_found_texture, . - log_found_texture
.endif

// Returns the overlay texture id of a runtime texture, creating it on first use.
.ifndef FROM_C_get_runtime_texture_overlay_id
	.section .text.get_runtime_texture_overlay_id,"ax",@progbits
	.globl get_runtime_texture_overlay_id
	.type get_runtime_texture_overlay_id,@function
get_runtime_texture_overlay_id:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov r14d, edi
	lea eax, [r14 - 1048640]
	mov ebx, 4294967295
	cmp eax, -64
	jb .L35560
	lea rsi, [rbp - 80]
	mov edi, r14d
	call get_runtime_texture_info
	test al, al
	je .L35560
	lea eax, [r14 - 1048576]
	mov r15d, eax
	lea r12, [rip + data_22ec20]
	mov ebx, dword ptr [r12 + 4*r15]
	test ebx, ebx
	jne .L35549
	movzx edx, word ptr [rbp - 56]
	movzx ecx, word ptr [rbp - 54]
	lea rdi, [rip + textures_data_1beab0]
	mov esi, r14d
	call create_overlay_texture_entry
	mov ebx, eax
	mov dword ptr [r12 + 4*r15], eax
.L35549:
	test ebx, ebx
	jle .L35560
	movzx esi, word ptr [rbp - 56]
	movzx edx, word ptr [rbp - 54]
	mov edi, ebx
	call set_texture_entry_size
	mov ebx, dword ptr [r12 + 4*r15]
.L35560:
	mov eax, ebx
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size get_runtime_texture_overlay_id, . - get_runtime_texture_overlay_id
.endif

// Scales the source picture of a shared texture and encodes it block by block.
.ifndef FROM_C_rasterize_external_texture
	.section .text.rasterize_external_texture,"ax",@progbits
	.globl rasterize_external_texture
	.type rasterize_external_texture,@function
rasterize_external_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 328
	mov qword ptr [rbp - 88], rdx
	test rdx, rdx
	je .L35fd9
	movsxd rax, edi
	shl rax, 5
	lea rcx, [rip + data_22e410]
	cvtsi2ss xmm1, dword ptr [rax + rcx + 24]
	lea rdx, [rcx + rax]
	mov qword ptr [rbp - 160], rdx
	lea rdx, [rax + rcx + 16]
	mov qword ptr [rbp - 152], rdx
	movq xmm0, qword ptr [rax + rcx + 16]
	movaps xmm2, xmm1
	shufps xmm2, xmm1, 0
	movsd xmm7, qword ptr [rsi + 8]
	movsd xmm8, qword ptr [rsi + 16]
	divps xmm7, xmm2
	divps xmm8, xmm2
	movd xmm4, dword ptr [rsi + 28]
	xorps xmm2, xmm2
	movdqa xmm5, xmm4
	punpcklwd xmm5, xmm2
	cvtdq2ps xmm3, xmm5
	movaps xmm9, xmm8
	divps xmm9, xmm3
	movss xmm3, dword ptr [rsi + 24]
	xorps xmm6, xmm6
	ucomiss xmm3, xmm6
	mov qword ptr [rbp - 136], rsi
	movaps xmmword ptr [rbp - 208], xmm7
	movaps xmmword ptr [rbp - 192], xmm9
	jbe .L35b04
	mov eax, dword ptr [rsi + 32]
	movd xmm4, eax
	pshufd xmm4, xmm4, 80
	paddd xmm4, xmm5
	movdqa xmmword ptr [rbp - 224], xmm4
	pshufd xmm4, xmm4, 85
	movd ecx, xmm4
	neg eax
	mov dword ptr [rbp - 44], eax
	mov dword ptr [rbp - 48], ecx
	cmp ecx, eax
	jle .L35fd9
	movaps xmm5, xmmword ptr [rbp - 192]
	movaps xmm4, xmm5
	shufps xmm4, xmm5, 85
	maxss xmm5, xmm4
	addss xmm3, xmm3
	divss xmm3, xmm1
	divss xmm5, xmm3
	movaps xmmword ptr [rbp - 256], xmm5
	movaps xmm3, xmmword ptr [rbp - 208]
	cvttps2dq xmm1, xmm3
	addps xmm8, xmm3
	pcmpeqd xmm10, xmm10
	paddd xmm0, xmm10
	movdqa xmm3, xmm1
	pcmpgtd xmm3, xmm2
	pand xmm3, xmm1
	addps xmm8, xmmword ptr [rip + block_16b2f0]
	cvtdq2ps xmm3, xmm3
	cvtdq2ps xmm1, xmm0
	minps xmm1, xmm8
	cmpltps xmm8, xmm3
	movaps xmm2, xmm3
	andps xmm2, xmm8
	andnps xmm8, xmm1
	orps xmm8, xmm2
	movdqa xmm1, xmmword ptr [rbp - 224]
	movd dword ptr [rbp - 52], xmm1
	paddd xmm10, xmm1
	movaps xmm12, xmm8
	shufps xmm12, xmm8, 85
	movaps xmmword ptr [rbp - 176], xmm3
	shufps xmm3, xmm3, 85
	movaps xmmword ptr [rbp - 112], xmm3
	movd ebx, xmm0
	pshufd xmm0, xmm0, 85
	movd r15d, xmm0
	mov r14d, 3
	movaps xmm15, xmmword ptr [rip + block_16c210]
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbp - 64], eax
	movaps xmmword ptr [rbp - 272], xmm8
	movdqa xmmword ptr [rbp - 240], xmm10
	movaps xmmword ptr [rbp - 128], xmm12
	jmp .L35822
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L35810:
	mov eax, dword ptr [rbp - 64]
	add eax, 4
	mov dword ptr [rbp - 64], eax
	cmp eax, dword ptr [rbp - 48]
	jge .L35fd9
.L35822:
	mov eax, dword ptr [rbp - 44]
	mov r12d, eax
	cmp dword ptr [rbp - 52], eax
	jg .L3587a
	jmp .L35810
	nop
.L35830:
	lea rdi, [rbp - 368]
	mov r13, qword ptr [rbp - 88]
	mov rsi, r13
	call encode_bc_texture_block
	movaps xmm15, xmmword ptr [rip + block_16c210]
	movaps xmm12, xmmword ptr [rbp - 128]
	movdqa xmm10, xmmword ptr [rbp - 240]
	movaps xmm8, xmmword ptr [rbp - 272]
	add r12d, 4
	add r13, 16
	mov qword ptr [rbp - 88], r13
	cmp r12d, dword ptr [rbp - 52]
	mov rsi, qword ptr [rbp - 136]
	jge .L35810
.L3587a:
	mov r9d, dword ptr [rsi + 36]
	mov rax, qword ptr [rbp - 160]
	mov rcx, qword ptr [rax]
	mov rax, qword ptr [rbp - 152]
	movsxd rdx, dword ptr [rax]
	movd xmm1, dword ptr [rbp - 64]
	movd xmm0, r12d
	punpckldq xmm0, xmm1
	xor esi, esi
	movaps xmm9, xmmword ptr [rbp - 256]
	movaps xmm11, xmmword ptr [rbp - 176]
	movaps xmm14, xmmword ptr [rbp - 112]
	jmp .L358ed
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L358c0:
	mov eax, r8d
	shl eax, 24
	mov edi, r8d
	shl edi, 16
	or edi, eax
	mov eax, r8d
	shl eax, 8
	or eax, r8d
.L358d7:
	or eax, edi
	mov dword ptr [rbp + 4*rsi - 368], eax
	inc rsi
	cmp rsi, 16
	je .L35830
.L358ed:
	movq xmm1, rsi
	movd xmm2, r14d
	pand xmm2, xmm1
	pshufd xmm1, xmm1, 0
	psrld xmm1, 2
	punpckldq xmm2, xmm1
	paddd xmm2, xmm0
	movdqa xmm1, xmmword ptr [rbp - 224]
	pcmpgtd xmm1, xmm2
	pand xmm2, xmm1
	pandn xmm1, xmm10
	por xmm1, xmm2
	cvtdq2ps xmm1, xmm1
	addps xmm1, xmm15
	mulps xmm1, xmmword ptr [rbp - 192]
	addps xmm1, xmmword ptr [rbp - 208]
	addps xmm1, xmmword ptr [rip + block_16bdd0]
	movaps xmm2, xmm8
	cmpltps xmm2, xmm1
	unpcklps xmm2, xmm2
	movmskpd eax, xmm2
	movaps xmm3, xmm8
	test al, 1
	jne .L3595c
	movaps xmm3, xmm1
.L3595c:
	movaps xmm2, xmm1
	shufps xmm2, xmm1, 85
	movaps xmm4, xmm12
	test al, 2
	jne .L3596e
	movaps xmm4, xmm2
.L3596e:
	cmpltss xmm1, xmm11
	movaps xmm5, xmm1
	andnps xmm5, xmm3
	andps xmm1, xmm11
	orps xmm1, xmm5
	cmpltss xmm2, xmm14
	movaps xmm3, xmm2
	andnps xmm3, xmm4
	andps xmm2, xmm14
	cvttss2si edi, xmm1
	orps xmm2, xmm3
	cvttss2si eax, xmm2
	lea r8d, [rdi + 1]
	cmp r8d, ebx
	cmovge r8d, ebx
	lea r10d, [rax + 1]
	cmp r10d, r15d
	cmovge r10d, r15d
	movsxd r11, eax
	imul r11, rdx
	movsxd rax, r10d
	imul rax, rdx
	cvttps2dq xmm3, xmm1
	cvtdq2ps xmm3, xmm3
	subss xmm1, xmm3
	cvttps2dq xmm3, xmm2
	cvtdq2ps xmm3, xmm3
	subss xmm2, xmm3
	movsxd rdi, edi
	lea r10, [rcx + 4*r11]
	movzx r11d, byte ptr [r10 + 4*rdi + 3]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, r11d
	movss xmm13, dword ptr [rip + int_16c898]
	divss xmm3, xmm13
	movss xmm7, dword ptr [rip + int_16c594]
	movaps xmm4, xmm7
	subss xmm4, xmm1
	movsxd r8, r8d
	movzx r10d, byte ptr [r10 + 4*r8 + 3]
	xorps xmm5, xmm5
	cvtsi2ss xmm5, r10d
	divss xmm5, xmm13
	mulss xmm5, xmm1
	mulss xmm3, xmm4
	addss xmm3, xmm5
	movaps xmm5, xmm7
	subss xmm5, xmm2
	mulss xmm5, xmm3
	lea rax, [rcx + 4*rax]
	movzx edi, byte ptr [rax + 4*rdi + 3]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, edi
	divss xmm3, xmm13
	movzx eax, byte ptr [rax + 4*r8 + 3]
	cvtsi2ss xmm6, eax
	divss xmm6, xmm13
	mulss xmm6, xmm1
	mulss xmm3, xmm4
	addss xmm3, xmm6
	mulss xmm3, xmm2
	addss xmm3, xmm5
	addss xmm3, dword ptr [rip + int_16c744]
	divss xmm3, xmm9
	movss xmm4, dword ptr [rip + int_16c700]
	addss xmm3, xmm4
	minss xmm7, xmm3
	cmpltss xmm3, dword ptr [rip + int_16c598]
	andnps xmm3, xmm7
	movaps xmm1, xmm3
	mulss xmm1, xmm3
	addss xmm3, xmm3
	movss xmm2, dword ptr [rip + int_16c910]
	subss xmm2, xmm3
	mulss xmm2, xmm1
	mulss xmm2, xmm13
	addss xmm2, xmm4
	cvttss2si r8, xmm2
	test r9d, r9d
	je .L358c0
	mov edi, r8d
	shl edi, 16
	mov eax, r8d
	shl eax, 8
	or eax, edi
	or eax, r8d
	mov edi, eax
	shr edi, 16
	movzx r10d, dil
	movzx edi, ah
	movzx r8d, r8b
	cmp r10d, edi
	cmova edi, r10d
	cmp edi, r8d
	cmovbe edi, r8d
	shl edi, 24
	and eax, 16777215
	jmp .L358d7
.L35b04:
	mov eax, dword ptr [rsi + 32]
	pextrw r14d, xmm4, 1
	add r14d, eax
	mov rcx, rax
	neg eax
	mov dword ptr [rbp - 68], eax
	cmp r14d, eax
	jle .L35fd9
	pextrw eax, xmm4, 0
	add ecx, eax
	mov qword ptr [rbp - 112], rcx
	lea eax, [rcx - 1]
	mov dword ptr [rbp - 96], eax
	lea r15d, [r14 - 1]
	movaps xmm14, xmmword ptr [rbp - 192]
	shufps xmm14, xmm14, 85
	movaps xmm15, xmmword ptr [rbp - 208]
	shufps xmm15, xmm15, 85
	movd dword ptr [rbp - 92], xmm0
	pshufd xmm0, xmm0, 85
	movd r12d, xmm0
	mov r13d, dword ptr [rbp - 68]
	mov qword ptr [rbp - 144], r14
	mov dword ptr [rbp - 76], r15d
	movaps xmmword ptr [rbp - 304], xmm14
	movaps xmmword ptr [rbp - 288], xmm15
	mov dword ptr [rbp - 72], r12d
	jmp .L35b9d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L35b90:
	add r13d, 4
	cmp r13d, r14d
	jge .L35fd9
.L35b9d:
	mov eax, dword ptr [rbp - 68]
	mov dword ptr [rbp - 128], eax
	cmp dword ptr [rbp - 112], eax
	mov dword ptr [rbp - 48], r13d
	jg .L35bf0
	jmp .L35b90
	.byte 0x66,0x90
.L35bb0:
	lea rdi, [rbp - 368]
	mov rbx, qword ptr [rbp - 88]
	mov rsi, rbx
	call encode_bc_texture_block
	movaps xmm15, xmmword ptr [rbp - 288]
	movaps xmm14, xmmword ptr [rbp - 304]
	mov eax, dword ptr [rbp - 128]
	add eax, 4
	add rbx, 16
	mov qword ptr [rbp - 88], rbx
	mov dword ptr [rbp - 128], eax
	cmp eax, dword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 136]
	jge .L35b90
.L35bf0:
	mov edi, dword ptr [rsi + 36]
	xor r8d, r8d
	mov dword ptr [rbp - 44], edi
	jmp .L35c11
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L35c00:
	mov dword ptr [rbp + 4*r8 - 368], eax
	inc r8
	cmp r8, 16
	je .L35bb0
.L35c11:
	mov edx, r8d
	shr edx, 2
	add edx, r13d
	cmp edx, r14d
	cmovge edx, r15d
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	mulss xmm0, xmm14
	addss xmm0, xmm15
	cvttss2si ecx, xmm0
	xor eax, eax
	test ecx, ecx
	cmovle ecx, eax
	inc edx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	mulss xmm0, xmm14
	addss xmm0, xmm15
	cvttss2si edx, xmm0
	lea esi, [rcx + 1]
	cmp esi, edx
	cmovg edx, esi
	cmp r12d, edx
	cmovl edx, r12d
	cmp ecx, edx
	jge .L35faa
	mov qword ptr [rbp - 176], r8
	mov esi, r8d
	and esi, 3
	add esi, dword ptr [rbp - 128]
	cmp esi, dword ptr [rbp - 112]
	cmovge esi, dword ptr [rbp - 96]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, esi
	movaps xmm2, xmmword ptr [rbp - 192]
	mulss xmm0, xmm2
	movaps xmm1, xmmword ptr [rbp - 208]
	addss xmm0, xmm1
	cvttss2si r12d, xmm0
	xor eax, eax
	test r12d, r12d
	cmovle r12d, eax
	inc esi
	xorps xmm0, xmm0
	cvtsi2ss xmm0, esi
	mulss xmm0, xmm2
	addss xmm0, xmm1
	cvttss2si r8d, xmm0
	lea esi, [r12 + 1]
	cmp esi, r8d
	cmovg r8d, esi
	mov esi, dword ptr [rbp - 92]
	cmp esi, r8d
	cmovl r8d, esi
	mov esi, r8d
	sub esi, r12d
	mov dword ptr [rbp - 52], esi
	mov r9d, ecx
	mov ecx, edx
	mov r14, r8
	sub r14, r12
	mov qword ptr [rbp - 64], r14
	and r14, -8
	lea rdx, [r14 + r12]
	mov qword ptr [rbp - 256], rdx
	lea rdx, [4*r12]
	mov qword ptr [rbp - 240], rdx
	lea r13, [4*r9]
	xor edi, edi
	xor r11d, r11d
	xor esi, esi
	xor r10d, r10d
	mov qword ptr [rbp - 272], rcx
	jmp .L35d52
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L35d30:
	mov r10d, dword ptr [rbp - 224]
	add r10d, dword ptr [rbp - 52]
	mov rcx, qword ptr [rbp - 272]
.L35d42:
	inc r9
	add r13, 4
	cmp r9, rcx
	je .L35f40
.L35d52:
	cmp r12d, r8d
	jge .L35d42
	mov dword ptr [rbp - 224], r10d
	mov rcx, qword ptr [rbp - 160]
	mov r10, qword ptr [rcx]
	mov rcx, qword ptr [rbp - 152]
	movsxd r15, dword ptr [rcx]
	cmp qword ptr [rbp - 64], 8
	jae .L35d90
	mov rdx, r12
	jmp .L35efc
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L35d90:
	movd xmm5, eax
	movd xmm3, edi
	movd xmm1, r11d
	movd xmm0, esi
	mov rax, qword ptr [rbp - 240]
	add rax, r10
	mov rcx, r13
	imul rcx, r15
	add rax, rcx
	add rax, 16
	xorps xmm7, xmm7
	xor ecx, ecx
	xorps xmm6, xmm6
	pxor xmm4, xmm4
	xorps xmm2, xmm2
	movdqa xmm12, xmmword ptr [rip + block_16c1d0]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L35de0:
	movdqu xmm9, xmmword ptr [rax + 4*rcx - 16]
	movdqu xmm8, xmmword ptr [rax + 4*rcx]
	movdqa xmm10, xmm9
	pand xmm10, xmm12
	paddd xmm5, xmm10
	movdqa xmm10, xmm8
	pand xmm10, xmm12
	paddd xmm7, xmm10
	movdqa xmm10, xmm9
	psrld xmm10, 8
	movdqa xmm11, xmm8
	psrld xmm11, 8
	pand xmm10, xmm12
	paddd xmm3, xmm10
	pand xmm11, xmm12
	paddd xmm6, xmm11
	movdqa xmm10, xmm9
	psrld xmm10, 16
	movdqa xmm11, xmm8
	psrld xmm11, 16
	pand xmm10, xmm12
	paddd xmm1, xmm10
	pand xmm11, xmm12
	paddd xmm4, xmm11
	psrld xmm9, 24
	paddd xmm0, xmm9
	psrld xmm8, 24
	paddd xmm2, xmm8
	add rcx, 8
	cmp r14, rcx
	jne .L35de0
	paddd xmm7, xmm5
	pshufd xmm5, xmm7, 238
	paddd xmm5, xmm7
	pshufd xmm7, xmm5, 85
	paddd xmm7, xmm5
	movd eax, xmm7
	paddd xmm6, xmm3
	pshufd xmm3, xmm6, 238
	paddd xmm3, xmm6
	pshufd xmm5, xmm3, 85
	paddd xmm5, xmm3
	movd edi, xmm5
	paddd xmm4, xmm1
	pshufd xmm1, xmm4, 238
	paddd xmm1, xmm4
	pshufd xmm3, xmm1, 85
	paddd xmm3, xmm1
	movd r11d, xmm3
	paddd xmm2, xmm0
	pshufd xmm0, xmm2, 238
	paddd xmm0, xmm2
	pshufd xmm1, xmm0, 85
	paddd xmm1, xmm0
	movd esi, xmm1
	mov rdx, qword ptr [rbp - 256]
	cmp qword ptr [rbp - 64], r14
	je .L35d30
.L35efc:
	imul r15, r13
	add r10, r15
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L35f10:
	mov ebx, dword ptr [r10 + 4*rdx]
	movzx r15d, bl
	add eax, r15d
	movzx ecx, bh
	add edi, ecx
	mov ecx, ebx
	shr ecx, 16
	movzx ecx, cl
	add r11d, ecx
	shr ebx, 24
	add esi, ebx
	inc rdx
	cmp r8, rdx
	jne .L35f10
	jmp .L35d30
	nop dword ptr [rax]
.L35f40:
	test r10d, r10d
	je .L35f8b
	mov r9d, r10d
	shr r9d
	add eax, r9d
	xor edx, edx
	div r10d
	mov r8d, eax
	add edi, r9d
	mov eax, edi
	xor edx, edx
	div r10d
	mov edi, eax
	shl edi, 8
	or edi, r8d
	add r11d, r9d
	mov eax, r11d
	xor edx, edx
	div r10d
	mov ecx, eax
	shl ecx, 16
	add esi, r9d
	mov eax, esi
	xor edx, edx
	div r10d
	shl eax, 24
	or eax, ecx
	or eax, edi
	jmp .L35f8d
.L35f8b:
	xor eax, eax
.L35f8d:
	mov r14, qword ptr [rbp - 144]
	mov r15d, dword ptr [rbp - 76]
	mov r12d, dword ptr [rbp - 72]
	mov r13d, dword ptr [rbp - 48]
	mov edi, dword ptr [rbp - 44]
	mov r8, qword ptr [rbp - 176]
.L35faa:
	test edi, edi
	je .L35c00
	mov ecx, eax
	shr ecx, 16
	movzx edx, cl
	movzx ecx, ah
	movzx esi, al
	cmp edx, ecx
	cmova ecx, edx
	cmp ecx, esi
	cmovbe ecx, esi
	shl ecx, 24
	and eax, 16777215
	or eax, ecx
	jmp .L35c00
.L35fd9:
	mov al, 1
	add rsp, 328
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size rasterize_external_texture, . - rasterize_external_texture
.endif

// Reads a runtime texture's description and stores one of its values.
.ifndef FROM_C_copy_runtime_texture_value
	.section .text.copy_runtime_texture_value,"ax",@progbits
	.globl copy_runtime_texture_value
	.type copy_runtime_texture_value,@function
copy_runtime_texture_value:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov rbx, rdx
	lea rsi, [rbp - 56]
	call get_runtime_texture_info
	test al, al
	je .L3600f
	mov ecx, dword ptr [rbp - 16]
	mov dword ptr [rbx + 4], ecx
.L3600f:
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size copy_runtime_texture_value, . - copy_runtime_texture_value
.endif

// Decodes and rescales a runtime texture into compressed blocks.
.ifndef FROM_C_rasterize_runtime_texture
	.section .text.rasterize_runtime_texture,"ax",@progbits
	.globl rasterize_runtime_texture
	.type rasterize_runtime_texture,@function
rasterize_runtime_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 488
	mov r14, rdx
	mov qword ptr [rbp - 80], rsi
	mov ebx, edi
	lea rsi, [rbp - 400]
	call get_runtime_texture_info
	mov qword ptr [rbp - 104], r14
	test r14, r14
	je .L3667a
	test al, al
	je .L3667a
	movzx eax, word ptr [rbp - 376]
	cvtsi2ss xmm2, eax
	mov rax, qword ptr [rbp - 384]
	movq xmm0, rax
	pxor xmm1, xmm1
	punpcklwd xmm0, xmm1
	movzx r15d, ax
	lea eax, [r15 + 3]
	shr eax, 2
	mov dword ptr [rbp - 60], eax
	cvtsi2ss xmm3, r15d
	divss xmm2, xmm3
	movaps xmm3, xmm2
	shufps xmm3, xmm2, 0
	mov r14, qword ptr [rbp - 80]
	movsd xmm4, qword ptr [r14 + 8]
	movsd xmm6, qword ptr [r14 + 16]
	divps xmm4, xmm3
	movaps xmmword ptr [rbp - 240], xmm4
	divps xmm6, xmm3
	movd xmm4, dword ptr [r14 + 28]
	movdqa xmm5, xmm4
	punpcklwd xmm5, xmm1
	cvtdq2ps xmm3, xmm5
	movaps xmm7, xmm6
	divps xmm6, xmm3
	movaps xmmword ptr [rbp - 224], xmm6
	movss xmm3, dword ptr [r14 + 24]
	xorps xmm6, xmm6
	ucomiss xmm3, xmm6
	jbe .L3668d
	mov eax, dword ptr [r14 + 32]
	movd xmm4, eax
	pshufd xmm4, xmm4, 80
	paddd xmm4, xmm5
	movdqa xmmword ptr [rbp - 176], xmm4
	pshufd xmm4, xmm4, 85
	movd ecx, xmm4
	neg eax
	mov dword ptr [rbp - 92], eax
	mov dword ptr [rbp - 156], ecx
	cmp ecx, eax
	jle .L36a41
	movaps xmm5, xmmword ptr [rbp - 224]
	movaps xmm4, xmm5
	shufps xmm4, xmm5, 85
	maxss xmm5, xmm4
	addss xmm3, xmm3
	divss xmm3, xmm2
	divss xmm5, xmm3
	movaps xmmword ptr [rbp - 304], xmm5
	movaps xmm3, xmmword ptr [rbp - 240]
	cvttps2dq xmm2, xmm3
	addps xmm7, xmm3
	pcmpeqd xmm4, xmm4
	paddd xmm0, xmm4
	movdqa xmm3, xmm2
	pcmpgtd xmm3, xmm1
	pand xmm3, xmm2
	cvtdq2ps xmm3, xmm3
	addps xmm7, xmmword ptr [rip + block_16b2f0]
	cvtdq2ps xmm1, xmm0
	minps xmm1, xmm7
	cmpltps xmm7, xmm3
	movaps xmm2, xmm3
	andps xmm2, xmm7
	andnps xmm7, xmm1
	orps xmm7, xmm2
	movdqa xmm1, xmmword ptr [rbp - 176]
	movd dword ptr [rbp - 96], xmm1
	paddd xmm4, xmm1
	movdqa xmmword ptr [rbp - 288], xmm4
	movaps xmmword ptr [rbp - 320], xmm7
	shufps xmm7, xmm7, 85
	movaps xmmword ptr [rbp - 256], xmm7
	movaps xmmword ptr [rbp - 272], xmm3
	shufps xmm3, xmm3, 85
	movaps xmmword ptr [rbp - 208], xmm3
	movd dword ptr [rbp - 48], xmm0
	pshufd xmm0, xmm0, 85
	movd dword ptr [rbp - 120], xmm0
	mov r15d, 4294967295
	mov eax, dword ptr [rbp - 92]
	mov dword ptr [rbp - 52], eax
	jmp .L361f5
	.byte 0x66,0x90
.L361e0:
	mov eax, dword ptr [rbp - 52]
	add eax, 4
	mov dword ptr [rbp - 52], eax
	cmp eax, dword ptr [rbp - 156]
	jge .L36a41
.L361f5:
	mov eax, dword ptr [rbp - 92]
	mov ecx, eax
	cmp dword ptr [rbp - 96], eax
	jg .L36239
	jmp .L361e0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L36210:
	mov r15d, edi
	lea rdi, [rbp - 528]
	mov rbx, qword ptr [rbp - 104]
	mov rsi, rbx
	call encode_bc_texture_block
	mov ecx, dword ptr [rbp - 44]
	add ecx, 4
	add rbx, 16
	mov qword ptr [rbp - 104], rbx
	cmp ecx, dword ptr [rbp - 96]
	jge .L361e0
.L36239:
	movd xmm0, dword ptr [rbp - 52]
	mov dword ptr [rbp - 44], ecx
	movd xmm1, ecx
	punpckldq xmm1, xmm0
	movdqa xmmword ptr [rbp - 192], xmm1
	xor eax, eax
	mov edi, r15d
	jmp .L3627e
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L36260:
	mov r14, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 152]
	mov dword ptr [rbp + 4*rcx - 528], eax
	mov rax, rcx
	inc rax
	cmp rax, 16
	je .L36210
.L3627e:
	mov qword ptr [rbp - 152], rax
	movq xmm0, rax
	mov eax, 3
	movd xmm1, eax
	pand xmm1, xmm0
	pshufd xmm0, xmm0, 0
	psrld xmm0, 2
	punpckldq xmm1, xmm0
	paddd xmm1, xmmword ptr [rbp - 192]
	movdqa xmm0, xmmword ptr [rbp - 176]
	pcmpgtd xmm0, xmm1
	pand xmm1, xmm0
	pandn xmm0, xmmword ptr [rbp - 288]
	por xmm0, xmm1
	cvtdq2ps xmm4, xmm0
	addps xmm4, xmmword ptr [rip + block_16c210]
	mulps xmm4, xmmword ptr [rbp - 224]
	addps xmm4, xmmword ptr [rbp - 240]
	addps xmm4, xmmword ptr [rip + block_16bdd0]
	movaps xmm1, xmmword ptr [rbp - 320]
	movaps xmm0, xmm1
	cmpltps xmm0, xmm4
	unpcklps xmm0, xmm0
	movmskpd eax, xmm0
	movaps xmm0, xmm1
	test al, 1
	jne .L36307
	movaps xmm0, xmm4
.L36307:
	movaps xmm5, xmm4
	shufps xmm5, xmm4, 85
	movaps xmm1, xmmword ptr [rbp - 256]
	test al, 2
	jne .L3631c
	movaps xmm1, xmm5
.L3631c:
	movaps xmm3, xmmword ptr [rbp - 272]
	cmpltss xmm4, xmm3
	movaps xmm2, xmm4
	andnps xmm2, xmm0
	andps xmm4, xmm3
	orps xmm4, xmm2
	movaps xmm2, xmmword ptr [rbp - 208]
	cmpltss xmm5, xmm2
	movaps xmm0, xmm5
	andnps xmm0, xmm1
	andps xmm5, xmm2
	orps xmm5, xmm0
	movaps xmmword ptr [rbp - 352], xmm4
	cvttss2si esi, xmm4
	movaps xmmword ptr [rbp - 336], xmm5
	cvttss2si r8d, xmm5
	lea ecx, [rsi + 1]
	mov eax, dword ptr [rbp - 48]
	cmp ecx, eax
	cmovge ecx, eax
	lea edx, [r8 + 1]
	mov eax, dword ptr [rbp - 120]
	cmp edx, eax
	cmovge edx, eax
	mov qword ptr [rbp - 144], rdx
	lea r12d, [r8 + 3]
	test r8d, r8d
	mov qword ptr [rbp - 128], r8
	cmovns r12d, r8d
	mov eax, dword ptr [r14 + 36]
	mov dword ptr [rbp - 64], eax
	mov r14d, r12d
	sar r14d, 2
	imul r14d, dword ptr [rbp - 60]
	lea ebx, [rsi + 3]
	test esi, esi
	mov qword ptr [rbp - 136], rsi
	cmovns ebx, esi
	mov r15d, ebx
	sar r15d, 2
	lea edx, [r14 + r15]
	cmp edx, edi
	mov qword ptr [rbp - 72], rcx
	je .L363f4
	mov rax, qword ptr [rbp - 368]
	movsxd rcx, edx
	shl rcx, 4
	lea rdi, [rax + rcx]
	add rdi, 16
	lea rsi, [rbp - 464]
	mov r13d, edx
	call decode_bc_alpha_weighted_block
	mov edx, r13d
	mov rcx, qword ptr [rbp - 72]
	mov edi, r13d
.L363f4:
	and r12d, -4
	mov r13, qword ptr [rbp - 128]
	sub r13d, r12d
	and ebx, -4
	mov rax, qword ptr [rbp - 136]
	sub eax, ebx
	mov qword ptr [rbp - 88], rax
	lea eax, [rax + 4*r13]
	cdqe
	lea r12d, [rcx + 3]
	test ecx, ecx
	cmovns r12d, ecx
	mov eax, dword ptr [rbp + 4*rax - 464]
	mov dword ptr [rbp - 56], eax
	mov esi, r12d
	sar esi, 2
	cmp esi, r15d
	je .L36467
	add r14d, esi
	mov rax, qword ptr [rbp - 368]
	movsxd rcx, r14d
	shl rcx, 4
	lea rdi, [rax + rcx]
	add rdi, 16
	mov ebx, esi
	lea rsi, [rbp - 464]
	call decode_bc_alpha_weighted_block
	mov esi, ebx
	mov rcx, qword ptr [rbp - 72]
	mov edi, r14d
	mov edx, r14d
.L36467:
	shl r13d, 2
	and r12d, -4
	sub ecx, r12d
	add r13d, ecx
	movsxd rax, r13d
	mov r12d, dword ptr [rbp + 4*rax - 464]
	mov r13, qword ptr [rbp - 144]
	lea ebx, [r13 + 3]
	test r13d, r13d
	cmovns ebx, r13d
	mov r14d, ebx
	sar r14d, 2
	imul r14d, dword ptr [rbp - 60]
	add r15d, r14d
	cmp r15d, edx
	je .L364e4
	mov rax, qword ptr [rbp - 368]
	mov dword ptr [rbp - 112], r12d
	mov qword ptr [rbp - 72], rcx
	movsxd rcx, r15d
	shl rcx, 4
	lea rdi, [rax + rcx]
	add rdi, 16
	mov r12d, esi
	lea rsi, [rbp - 464]
	call decode_bc_alpha_weighted_block
	mov esi, r12d
	mov rcx, qword ptr [rbp - 72]
	mov r12d, dword ptr [rbp - 112]
	mov edi, r15d
	mov edx, r15d
.L364e4:
	and ebx, -4
	sub r13d, ebx
	mov rax, qword ptr [rbp - 88]
	lea eax, [rax + 4*r13]
	cdqe
	mov ebx, dword ptr [rbp + 4*rax - 464]
	add r14d, esi
	cmp r14d, edx
	je .L3652e
	mov rax, qword ptr [rbp - 368]
	mov r15, rcx
	movsxd rcx, r14d
	shl rcx, 4
	lea rdi, [rax + rcx]
	add rdi, 16
	lea rsi, [rbp - 464]
	call decode_bc_alpha_weighted_block
	mov rcx, r15
	mov edi, r14d
.L3652e:
	shr ebx, 24
	cvtsi2ss xmm1, ebx
	cvtsi2ss xmm0, dword ptr [rbp - 128]
	shl r13d, 2
	movss xmm5, dword ptr [rip + int_16c898]
	divss xmm1, xmm5
	movaps xmm8, xmmword ptr [rbp - 336]
	subss xmm8, xmm0
	movss xmm6, dword ptr [rip + int_16c594]
	movaps xmm3, xmm6
	mov eax, dword ptr [rbp - 56]
	shr eax, 24
	cvtsi2ss xmm2, eax
	subss xmm3, xmm8
	xorps xmm0, xmm0
	cvtsi2ss xmm0, dword ptr [rbp - 136]
	divss xmm2, xmm5
	movaps xmm7, xmmword ptr [rbp - 352]
	subss xmm7, xmm0
	movaps xmm0, xmm6
	subss xmm0, xmm7
	shr r12d, 24
	cvtsi2ss xmm4, r12d
	divss xmm4, xmm5
	mulss xmm4, xmm7
	mulss xmm2, xmm0
	addss xmm2, xmm4
	mulss xmm2, xmm3
	add r13d, ecx
	movsxd rax, r13d
	movzx eax, byte ptr [rbp + 4*rax - 461]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, eax
	divss xmm3, xmm5
	mulss xmm3, xmm7
	mulss xmm0, xmm1
	addss xmm0, xmm3
	mulss xmm0, xmm8
	addss xmm0, xmm2
	addss xmm0, dword ptr [rip + int_16c744]
	divss xmm0, dword ptr [rbp - 304]
	movss xmm3, dword ptr [rip + int_16c700]
	addss xmm0, xmm3
	movaps xmm1, xmm6
	minss xmm1, xmm0
	cmpltss xmm0, dword ptr [rip + int_16c598]
	andnps xmm0, xmm1
	movaps xmm1, xmm0
	mulss xmm1, xmm0
	addss xmm0, xmm0
	movss xmm2, dword ptr [rip + int_16c910]
	subss xmm2, xmm0
	mulss xmm2, xmm1
	mulss xmm2, xmm5
	addss xmm2, xmm3
	cvttss2si rcx, xmm2
	mov eax, ecx
	shl eax, 24
	mov edx, ecx
	shl edx, 16
	or edx, eax
	mov eax, ecx
	shl eax, 8
	or eax, ecx
	or eax, edx
	cmp dword ptr [rbp - 64], 0
	je .L36260
	mov edx, eax
	shr edx, 16
	movzx esi, dl
	movzx edx, ah
	movzx ecx, cl
	cmp esi, edx
	cmova edx, esi
	cmp edx, ecx
	cmovbe edx, ecx
	shl edx, 24
	and eax, 16777215
	or eax, edx
	jmp .L36260
.L3667a:
	lea rsi, [rbp - 400]
	mov edi, ebx
	call get_runtime_texture_info
	jmp .L36a43
.L3668d:
	mov r12d, dword ptr [r14 + 32]
	pextrw eax, xmm4, 1
	add eax, r12d
	mov ecx, r12d
	neg ecx
	mov qword ptr [rbp - 176], rax
	mov dword ptr [rbp - 44], ecx
	cmp eax, ecx
	jle .L36a41
	pextrw eax, xmm4, 0
	add r12d, eax
	lea eax, [r12 - 1]
	mov dword ptr [rbp - 320], eax
	mov rax, qword ptr [rbp - 176]
	dec eax
	mov dword ptr [rbp - 304], eax
	movaps xmm1, xmmword ptr [rbp - 224]
	shufps xmm1, xmm1, 85
	movaps xmmword ptr [rbp - 288], xmm1
	movaps xmm1, xmmword ptr [rbp - 240]
	shufps xmm1, xmm1, 85
	movaps xmmword ptr [rbp - 272], xmm1
	pshufd xmm0, xmm0, 85
	movd dword ptr [rbp - 256], xmm0
	mov r13d, 4294967295
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbp - 192], eax
	mov qword ptr [rbp - 120], r15
	mov qword ptr [rbp - 112], r12
	jmp .L3673b
	.byte 0x0f,0x1f,0x40,0x00
.L36720:
	mov eax, dword ptr [rbp - 192]
	add eax, 4
	mov dword ptr [rbp - 192], eax
	cmp eax, dword ptr [rbp - 176]
	jge .L36a41
.L3673b:
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbp - 88], eax
	cmp r12d, eax
	jg .L36779
	jmp .L36720
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L36750:
	lea rdi, [rbp - 528]
	mov rbx, qword ptr [rbp - 104]
	mov rsi, rbx
	call encode_bc_texture_block
	mov eax, dword ptr [rbp - 88]
	add eax, 4
	add rbx, 16
	mov qword ptr [rbp - 104], rbx
	mov dword ptr [rbp - 88], eax
	cmp eax, r12d
	jge .L36720
.L36779:
	xor edi, edi
	jmp .L36790
	nop dword ptr [rax]
.L36780:
	mov dword ptr [rbp + 4*rdi - 528], eax
	inc rdi
	cmp rdi, 16
	je .L36750
.L36790:
	mov edx, edi
	and edx, 3
	add edx, dword ptr [rbp - 88]
	cmp edx, r12d
	cmovge edx, dword ptr [rbp - 320]
	mov ecx, edi
	shr ecx, 2
	add ecx, dword ptr [rbp - 192]
	cmp ecx, dword ptr [rbp - 176]
	cmovge ecx, dword ptr [rbp - 304]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	movaps xmm2, xmmword ptr [rbp - 224]
	mulss xmm0, xmm2
	movaps xmm1, xmmword ptr [rbp - 240]
	addss xmm0, xmm1
	cvttss2si esi, xmm0
	xor eax, eax
	test esi, esi
	cmovle esi, eax
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ecx
	movaps xmm3, xmmword ptr [rbp - 288]
	mulss xmm0, xmm3
	movaps xmm4, xmmword ptr [rbp - 272]
	addss xmm0, xmm4
	cvttss2si r8d, xmm0
	test r8d, r8d
	cmovle r8d, eax
	inc edx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	mulss xmm0, xmm2
	addss xmm0, xmm1
	cvttss2si r10d, xmm0
	lea edx, [rsi + 1]
	cmp edx, r10d
	cmovg r10d, edx
	cmp r15d, r10d
	cmovl r10d, r15d
	lea edx, [r8 + 1]
	inc ecx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ecx
	mulss xmm0, xmm3
	addss xmm0, xmm4
	cvttss2si r9d, xmm0
	cmp edx, r9d
	cmovg r9d, edx
	mov edx, dword ptr [r14 + 36]
	mov ecx, dword ptr [rbp - 256]
	cmp ecx, r9d
	cmovl r9d, ecx
	mov rcx, r8
	mov dword ptr [rbp - 352], r9d
	cmp ecx, r9d
	jae .L36a12
	mov dword ptr [rbp - 48], edx
	mov qword ptr [rbp - 208], rdi
	mov eax, r10d
	sub eax, esi
	mov dword ptr [rbp - 56], eax
	xor eax, eax
	xor ebx, ebx
	xor r11d, r11d
	xor r12d, r12d
	xor r8d, r8d
	mov edi, r13d
	mov qword ptr [rbp - 144], rsi
	jmp .L368d4
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L368b0:
	mov r8d, dword ptr [rbp - 64]
	add r8d, dword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 336]
.L368c6:
	inc ecx
	cmp ecx, dword ptr [rbp - 352]
	je .L369b0
.L368d4:
	cmp r10d, esi
	jbe .L368c6
	mov dword ptr [rbp - 64], r8d
	mov r8d, ecx
	shr r8d, 2
	mov qword ptr [rbp - 336], rcx
	lea r14d, [4*rcx]
	and r14d, 12
	imul r8d, dword ptr [rbp - 60]
	mov r13d, edi
	mov r15d, esi
	mov dword ptr [rbp - 152], r14d
	jmp .L36947
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L36910:
	mov ecx, r15d
	and ecx, 3
	or ecx, r14d
	mov edx, dword ptr [rbp + 4*rcx - 464]
	movzx ecx, dl
	add eax, ecx
	movzx ecx, dh
	add ebx, ecx
	mov ecx, edx
	shr ecx, 16
	movzx ecx, cl
	add r11d, ecx
	shr edx, 24
	add r12d, edx
	inc r15d
	cmp r10d, r15d
	je .L368b0
.L36947:
	mov ecx, r13d
	mov r13d, r15d
	shr r13d, 2
	add r13d, r8d
	cmp r13d, ecx
	je .L36910
	mov rdx, qword ptr [rbp - 368]
	mov ecx, r13d
	shl rcx, 4
	lea rdi, [rdx + rcx]
	add rdi, 16
	lea rsi, [rbp - 464]
	mov dword ptr [rbp - 136], ebx
	mov ebx, r10d
	mov dword ptr [rbp - 128], eax
	mov dword ptr [rbp - 72], r11d
	mov r14d, r8d
	call decode_bc_alpha_weighted_block
	mov r8d, r14d
	mov r14d, dword ptr [rbp - 152]
	mov r11d, dword ptr [rbp - 72]
	mov eax, dword ptr [rbp - 128]
	mov r10d, ebx
	mov ebx, dword ptr [rbp - 136]
	mov edi, r13d
	jmp .L36910
.L369b0:
	mov r13d, edi
	test r8d, r8d
	je .L369fa
	mov edi, r8d
	shr edi
	add eax, edi
	xor edx, edx
	div r8d
	mov ecx, eax
	add ebx, edi
	mov eax, ebx
	xor edx, edx
	div r8d
	mov esi, eax
	shl esi, 8
	or esi, ecx
	add r11d, edi
	mov eax, r11d
	xor edx, edx
	div r8d
	mov ecx, eax
	shl ecx, 16
	add r12d, edi
	mov eax, r12d
	xor edx, edx
	div r8d
	shl eax, 24
	or eax, ecx
	or eax, esi
	jmp .L369fc
.L369fa:
	xor eax, eax
.L369fc:
	mov r14, qword ptr [rbp - 80]
	mov r15, qword ptr [rbp - 120]
	mov r12, qword ptr [rbp - 112]
	mov rdi, qword ptr [rbp - 208]
	mov edx, dword ptr [rbp - 48]
.L36a12:
	test edx, edx
	je .L36780
	mov ecx, eax
	shr ecx, 16
	movzx edx, cl
	movzx ecx, ah
	movzx esi, al
	cmp edx, ecx
	cmova ecx, edx
	cmp ecx, esi
	cmovbe ecx, esi
	shl ecx, 24
	and eax, 16777215
	or eax, ecx
	jmp .L36780
.L36a41:
	mov al, 1
.L36a43:
	add rsp, 488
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
	.size rasterize_runtime_texture, . - rasterize_runtime_texture
.endif

// Tells whether a handle is the one of the currently opened packed picture store.
.ifndef FROM_C_is_packed_store_handle
	.section .text.is_packed_store_handle,"ax",@progbits
	.globl is_packed_store_handle
	.type is_packed_store_handle,@function
is_packed_store_handle:
	push rbp
	mov rbp, rsp
	test edi, edi
	setns cl
	cmp dword ptr [rip + int_1e9840], edi
	sete al
	and al, cl
	pop rbp
	ret
	.size is_packed_store_handle, . - is_packed_store_handle
.endif

// Reads a packed store's header and tables and offers the pictures in their PC form.
.ifndef FROM_C_open_pc_picture_store
	.section .text.open_pc_picture_store,"ax",@progbits
	.globl open_pc_picture_store
	.type open_pc_picture_store,@function
open_pc_picture_store:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 328
	mov rbx, rdx
	mov r15, rsi
	mov r14d, edi
	test edi, edi
	js .L38603
	cmp dword ptr [rip + int_1e9840], r14d
	je .L3861a
	jmp .L38603
.L385f8:
	xor edi, edi
	call sleep_or_keep_waiting
	test al, al
	je .L3860c
.L38603:
	cmp byte ptr [rip + textures_byte_230550], 1
	je .L385f8
.L3860c:
	test r14d, r14d
	js .L38636
	cmp dword ptr [rip + int_1e9840], r14d
	jne .L38636
.L3861a:
	mov r15, qword ptr [rip + textures_long_1e9860]
.L38621:
	mov rax, r15
	add rsp, 328
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L38636:
	cmp dword ptr [rip + textures_int_1e9898], r14d
	je .L38621
	mov dword ptr [rip + textures_int_1e9898], r14d
	mov byte ptr [rip + textures_byte_230550], 1
	lea rdx, [rbp - 208]
	mov ecx, 24
	mov edi, r14d
	xor esi, esi
	call rbx
	cmp rax, 24
	jne .L38682
	lea rsi, [rip + aRds5]
	lea rdi, [rbp - 208]
	mov edx, 4
	call memcmp
	test eax, eax
	je .L3868b
.L38682:
	mov byte ptr [rip + textures_byte_230550], 0
	jmp .L38621
.L3868b:
	lea rsi, [rbp - 204]
	lea r12, [rbp - 368]
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	mov r13d, dword ptr [r12]
	lea rsi, [rbp - 192]
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	mov eax, dword ptr [r12]
	mov qword ptr [rbp - 64], rax
	lea rsi, [rbp - 200]
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	mov r12d, dword ptr [r12]
	lea rsi, [rbp - 196]
	lea rdi, [rbp - 368]
	mov edx, 4
	call memcpy_import
	mov rax, r13
	mov qword ptr [rbp - 56], r13
	lea eax, [r13 - 1048577]
	mov r13, qword ptr [rbp - 64]
	cmp eax, 4293918721
	jb .L38682
	movzx ecx, byte ptr [rbp - 368]
	shl rcx, 32
	or rcx, r12
	mov rax, rcx
	mov qword ptr [rbp - 96], rcx
	cmp rcx, r15
	ja .L38682
	shl r13d, 8
	mov esi, r13d
	lea rdx, [rbp - 224]
	mov ecx, 16
	mov edi, r14d
	mov qword ptr [rbp - 64], rsi
	call rbx
	cmp rax, 16
	jne .L38682
	lea rsi, [rip + aEtpf]
	lea rdi, [rbp - 224]
	mov edx, 4
	call memcmp
	test eax, eax
	jne .L38682
	lea rsi, [rbp - 216]
	lea r12, [rbp - 368]
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	mov r12d, dword ptr [r12]
	lea eax, [r12 - 1048577]
	cmp eax, 4293918720
	jb .L38682
	mov qword ptr [rbp - 168], 0
	mov rax, qword ptr [rbp - 56]
	lea rdi, [8*rax]
	mov qword ptr [rbp - 80], r12
	shl r12, 4
	mov qword ptr [rbp - 88], rdi
	call malloc
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 184], rax
	mov qword ptr [rbp - 144], r12
	mov rdi, r12
	call malloc
	mov qword ptr [rbp - 176], rax
	cmp qword ptr [rbp - 48], 0
	je .L38a84
	test rax, rax
	je .L38a84
	mov esi, 24
	mov edi, r14d
	mov rdx, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 88]
	mov rcx, r12
	mov qword ptr [rbp - 72], rax
	call rbx
	cmp rax, r12
	mov rdx, qword ptr [rbp - 72]
	jne .L38a84
	or r13d, 16
	mov edi, r14d
	mov rsi, r13
	mov r12, qword ptr [rbp - 144]
	mov rcx, r12
	call rbx
	cmp rax, r12
	jne .L38a84
	lea r12, [rbp - 368]
	mov edx, 4
	mov rdi, r12
	mov rsi, qword ptr [rbp - 48]
	call memcpy_import
	mov eax, dword ptr [r12]
	and eax, 67108863
	shl rax, 8
	mov qword ptr [rbp - 88], rax
	mov rax, qword ptr [rbp - 56]
	dec eax
	inc rax
	mov qword ptr [rbp - 56], rax
.L38881:
	dec qword ptr [rbp - 56]
	je .L388fb
	mov edx, 4
	lea rdi, [rbp - 368]
	mov r12, qword ptr [rbp - 48]
	mov rsi, r12
	call memcpy_import
	mov r13d, dword ptr [rbp - 368]
	lea rsi, [r12 + 4]
	mov edx, 4
	lea rdi, [rbp - 368]
	call memcpy_import
	test r13d, 1006632960
	jne .L38a84
	add qword ptr [rbp - 48], 8
	mov eax, dword ptr [rbp - 368]
	shld eax, r13d, 2
	and eax, 4194303
	and r13d, 67108863
	shl r13, 8
	shl rax, 12
	add rax, qword ptr [rbp - 88]
	cmp r13, rax
	je .L38881
	jmp .L38a84
.L388fb:
	mov rax, qword ptr [rbp - 88]
	sub rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 120], rax
	jb .L38a84
	mov rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	add rax, rcx
	cmp rax, r15
	ja .L38a84
	mov rdx, qword ptr [rbp - 96]
	shr rdx, 12
	lea rdi, [rbp - 184]
	mov rsi, qword ptr [rbp - 80]
	mov qword ptr [rbp - 72], rdx
	call build_picture_piece_table
	mov rcx, rax
	mov qword ptr [rbp - 112], rax
	test eax, eax
	je .L38a84
	mov rax, qword ptr [rbp - 72]
	shr eax, 4
	mov rcx, qword ptr [rbp - 112]
	lea eax, [rax + 2*rcx]
	add eax, 2
	lea rax, [8*rax + 4119]
	and rax, -4096
	mov qword ptr [rbp - 136], rax
	mov rcx, qword ptr [rbp - 144]
	lea rsi, [rcx + rax]
	add rsi, 16
	mov edi, 1
	mov qword ptr [rbp - 240], rsi
	call calloc
	mov qword ptr [rbp - 128], rax
	test rax, rax
	je .L38a84
	mov rax, qword ptr [rbp - 136]
	add qword ptr [rbp - 120], rax
	sub r15, qword ptr [rbp - 64]
	mov ecx, dword ptr [rbp - 112]
	shl rcx, 8
	add rcx, r15
	add rcx, rax
	mov qword ptr [rbp - 232], rcx
	mov rax, qword ptr [rbp - 128]
	add rax, 24
	mov qword ptr [rbp - 160], rax
	mov rax, qword ptr [rbp - 168]
	mov qword ptr [rbp - 152], rax
	cmp dword ptr [rbp - 72], 0
	je .L38a95
	xor edi, edi
	xor eax, eax
	xor r12d, r12d
	xor r15d, r15d
.L389f3:
	mov esi, eax
	cmp eax, dword ptr [rbp - 112]
	mov dword ptr [rbp - 56], eax
	jae .L38a12
	mov rax, qword ptr [rbp - 152]
	mov eax, dword ptr [rax + 4*rsi]
	mov dword ptr [rbp - 100], eax
	cmp eax, r15d
	sete al
	jmp .L38a1b
.L38a12:
	xor eax, eax
	mov rcx, qword ptr [rbp - 72]
	mov dword ptr [rbp - 100], ecx
.L38a1b:
	mov dword ptr [rbp - 48], edi
	mov edi, edi
	add rdi, qword ptr [rbp - 160]
	mov edx, r15d
	mov rcx, rdx
	shl rcx, 12
	shl rsi, 8
	add rsi, qword ptr [rbp - 120]
	add rsi, rcx
	movzx r13d, al
	mov ecx, r13d
	call copy_store_header_block
	test r13b, r13b
	je .L38a58
	add r15d, 32
	mov eax, dword ptr [rbp - 56]
	inc eax
	jmp .L38a69
.L38a58:
	add r15d, 16
	mov eax, dword ptr [rbp - 100]
	cmp r15d, eax
	cmovae r15d, eax
	mov eax, dword ptr [rbp - 56]
.L38a69:
	mov edi, dword ptr [rbp - 48]
	add edi, 8
	inc r12d
	cmp r15d, dword ptr [rbp - 72]
	jb .L389f3
	mov eax, eax
	shl rax, 8
	jmp .L38a9a
.L38a84:
	lea rdi, [rbp - 184]
	call free_pointer_holder
	jmp .L38682
.L38a95:
	xor r12d, r12d
	xor eax, eax
.L38a9a:
	mov rcx, r12
	inc r12d
	shl ecx, 3
	mov rdi, qword ptr [rbp - 160]
	add rdi, rcx
	mov rsi, qword ptr [rbp - 96]
	and rsi, -4096
	add rsi, qword ptr [rbp - 120]
	add rsi, rax
	mov rdx, qword ptr [rbp - 72]
	xor ecx, ecx
	call copy_store_header_block
	lea rsi, [rbp - 208]
	mov edx, 24
	mov r13, qword ptr [rbp - 128]
	mov rdi, r13
	call memcpy_import
	lea rdi, [r13 + 4]
	lea r15, [rbp - 368]
	mov dword ptr [r15], r12d
	mov edx, 4
	mov rsi, r15
	call memcpy_import
	lea rdi, [r13 + 16]
	mov r12, qword ptr [rbp - 136]
	mov rax, r12
	shr rax, 8
	mov dword ptr [r15], eax
	lea rsi, [rbp - 368]
	mov edx, 4
	call memcpy_import
	mov qword ptr [rbp - 168], 0
	mov dword ptr [rip + int_1e9840], r14d
	mov qword ptr [rip + textures_long_1e9848], rbx
	mov qword ptr [rip + textures_long_1e9850], r13
	mov rax, qword ptr [rbp - 240]
	mov qword ptr [rip + textures_long_1e9858], rax
	mov rax, qword ptr [rbp - 232]
	mov qword ptr [rip + textures_long_1e9860], rax
	mov rax, qword ptr [rbp - 120]
	mov qword ptr [rip + textures_long_1e9868], rax
	mov rax, qword ptr [rbp - 88]
	mov qword ptr [rip + textures_long_1e9870], rax
	mov qword ptr [rip + textures_long_1e9878], r12
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rip + textures_long_1e9880], rax
	mov rax, qword ptr [rbp - 152]
	mov qword ptr [rip + textures_long_1e9888], rax
	mov rax, qword ptr [rbp - 112]
	mov dword ptr [rip + textures_int_1e9890], eax
	mov rax, qword ptr [rbp - 176]
	mov qword ptr [rbp - 48], rax
	cmp qword ptr [rbp - 80], 0
	je .L38ccb
	lea r14, [rbp - 368]
	mov ebx, 2097151
	mov r12, qword ptr [rbp - 48]
	mov dword ptr [rbp - 64], 0
.L38bcc:
	lea rsi, [r12 + 8]
	mov edx, 4
	mov rdi, r14
	call memcpy_import
	mov edi, dword ptr [rbp - 368]
	and edi, ebx
	call check_first_piece_marked
	test al, al
	je .L38cb6
	mov edx, 4
	mov rdi, r14
	mov rsi, r12
	call memcpy_import
	mov eax, dword ptr [rbp - 368]
	mov dword ptr [rbp - 56], eax
	lea r15, [r12 + 4]
	mov edx, 4
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	mov ebx, dword ptr [rbp - 368]
	mov rdi, r12
	call convert_picture_descriptor
	cmp dword ptr [rbp - 64], 3
	ja .L38cab
	lea r13, [rip + data_15b0c2]
	test al, al
	jne .L38c47
	lea r13, [rip + aUnchanged]
.L38c47:
	mov edx, 4
	mov rdi, r14
	mov rsi, r12
	call memcpy_import
	mov eax, dword ptr [rbp - 368]
	mov qword ptr [rbp - 96], rax
	mov edx, 4
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	mov r10d, dword ptr [rbp - 368]
	mov esi, 120
	mov rdi, r14
	lea rdx, [rip + aPicturesSheet0]
	mov ecx, dword ptr [rbp - 56]
	mov r8d, ebx
	mov r9, r13
	xor eax, eax
	push r10
	push qword ptr [rbp - 96]
	call measure_text_length_import
	add rsp, 16
	mov rdi, r14
	call write_log_line_39870
	inc dword ptr [rbp - 64]
.L38cab:
	mov rax, qword ptr [rbp - 80]
	mov ebx, 2097151
	jmp .L38cba
.L38cb6:
	mov rax, qword ptr [rbp - 80]
.L38cba:
	add r12, 16
	dec rax
	mov qword ptr [rbp - 80], rax
	jne .L38bcc
.L38ccb:
	mov rbx, qword ptr [rbp - 136]
	mov r14, qword ptr [rbp - 128]
	lea rdi, [r14 + rbx]
	lea rsi, [rbp - 224]
	mov edx, 16
	call memcpy_import
	lea rdi, [r14 + rbx]
	add rdi, 16
	mov rsi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 144]
	call memcpy_import
	lea rdi, [rbp - 184]
	call free_pointer_holder
	mov byte ptr [rip + textures_byte_230550], 0
	mov ecx, dword ptr [rip + textures_int_1e9890]
	lea rdx, [rip + aPicturesTheGam]
	lea rbx, [rbp - 368]
	mov esi, 100
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rdi, rbx
	call write_log_line_39870
	jmp .L3861a
	.size open_pc_picture_store, . - open_pc_picture_store
.endif

// Forwards a read of the packed store when the handle matches the open one.
.ifndef FROM_C_read_store_if_current
	.section .text.read_store_if_current,"ax",@progbits
	.globl read_store_if_current
	.type read_store_if_current,@function
read_store_if_current:
	mov rax, -1
	test edi, edi
	js inside_390b1
	cmp dword ptr [rip + int_1e9840], edi
	jne inside_390b1
	.size read_store_if_current, . - read_store_if_current
.endif

// Serves a read from the PC-form picture store, building pieces in zlib form on demand.
.ifndef FROM_C_read_pc_store_bytes
	.section .text.read_pc_store_bytes,"ax",@progbits
	.globl read_pc_store_bytes
	.type read_pc_store_bytes,@function
read_pc_store_bytes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r14, rsi
	mov rax, qword ptr [rip + textures_long_1e9860]
	sub rax, rsi
	jbe .L3907d
	mov r13, rcx
	mov rbx, rdx
	cmp rax, rcx
	cmovb r13, rax
	xor eax, eax
	mov qword ptr [rbp - 104], r13
	mov qword ptr [rbp - 80], rdx
	mov qword ptr [rbp - 72], r14
.L38da0:
	mov r12, r13
	sub r12, rax
	jbe .L39081
	lea rsi, [rax + r14]
	mov qword ptr [rbp - 136], rax
	lea rdi, [rbx + rax]
	mov r15, qword ptr [rip + textures_long_1e9858]
	sub r15, rsi
	jbe .L38de2
	cmp r12, r15
	cmovb r15, r12
	add rsi, qword ptr [rip + textures_long_1e9850]
	mov rdx, r15
	call memcpy_import
	jmp .L39068
.L38de2:
	mov qword ptr [rbp - 88], rdi
	mov rdi, rsi
	mov qword ptr [rbp - 96], rsi
	call find_piece_count_for_offset
	mov rsi, qword ptr [rbp - 96]
	test eax, eax
	je .L38ff7
	lea r14d, [rax - 1]
	mov rcx, qword ptr [rip + textures_long_1e9888]
	mov ebx, dword ptr [rcx + 4*r14]
	shl rbx, 12
	mov rcx, r14
	shl rcx, 8
	add rcx, qword ptr [rip + textures_long_1e9868]
	lea r15, [rbx + rcx]
	add r15, 131328
	sub r15, rsi
	jbe .L38ff7
	mov qword ptr [rbp - 64], rcx
	mov edi, 1
	mov esi, 131328
	call calloc
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L39086
	mov edi, 131072
	call malloc
	test rax, rax
	je .L39086
	mov edi, dword ptr [rip + int_1e9840]
	mov rcx, qword ptr [rip + textures_long_1e9888]
	mov esi, dword ptr [rcx + 4*r14]
	shl rsi, 12
	add rsi, qword ptr [rip + textures_long_1e9870]
	mov ecx, 131072
	mov qword ptr [rbp - 48], rax
	mov rdx, rax
	call qword ptr [rip + textures_long_1e9848]
	cmp rax, 131072
	jne .L3908a
	mov qword ptr [rbp - 112], r15
	mov qword ptr [rbp - 128], r12
	add qword ptr [rbp - 64], rbx
	mov rax, qword ptr [rbp - 56]
	mov word ptr [rax], 376
	lea rcx, [rax + 2]
	mov r13d, 131072
	xor r14d, r14d
	mov r12, qword ptr [rbp - 48]
.L38ec6:
	mov eax, 65535
	cmp r13d, eax
	mov ebx, 65535
	cmovb ebx, r13d
	mov eax, 131072
	sub eax, ebx
	cmp eax, r14d
	sete byte ptr [rcx]
	mov byte ptr [rcx + 1], bl
	mov byte ptr [rcx + 2], bh
	mov eax, ebx
	not eax
	mov byte ptr [rcx + 3], al
	lea rdi, [rcx + 5]
	mov byte ptr [rcx + 4], ah
	lea rsi, [r12 + r14]
	mov rdx, rbx
	mov r15, rcx
	call memcpy_import
	mov rcx, r15
	lea rcx, [r15 + rbx]
	add rcx, 5
	lea rax, [r14 + 65535]
	add r13d, 4294901761
	cmp r14, 65537
	mov r14, rax
	jb .L38ec6
	mov qword ptr [rbp - 120], rcx
	mov edx, 131072
	mov eax, 1
	xor ecx, ecx
	mov rsi, r12
	mov r13, qword ptr [rbp - 104]
	mov rbx, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 72]
	mov r10d, 5552
	mov r11d, 2147975281
	mov r12, qword ptr [rbp - 128]
	mov r15, qword ptr [rbp - 112]
.L38f5f:
	cmp edx, r10d
	mov edi, 5552
	cmovb edi, edx
	xor r8d, r8d
.L38f6d:
	movzx r9d, byte ptr [rsi + r8]
	add eax, r9d
	add ecx, eax
	inc r8
	cmp rdi, r8
	jne .L38f6d
	mov r8d, eax
	imul r8, r11
	shr r8, 47
	imul r8d, r8d, 65521
	sub eax, r8d
	mov r8d, ecx
	imul r8, r11
	shr r8, 47
	imul r8d, r8d, 65521
	sub ecx, r8d
	add rsi, rdi
	sub edx, edi
	jne .L38f5f
	mov rdx, qword ptr [rbp - 120]
	mov byte ptr [rdx], ch
	mov byte ptr [rdx + 1], cl
	mov byte ptr [rdx + 2], ah
	mov byte ptr [rdx + 3], al
	mov rdi, qword ptr [rbp - 48]
	call free
	cmp r12, r15
	cmovb r15, r12
	mov rax, qword ptr [rbp - 96]
	sub rax, qword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 56]
	mov rsi, r12
	add rsi, rax
	mov rdi, qword ptr [rbp - 88]
	mov rdx, r15
	call memcpy_import
	mov rdi, r12
	call free
	jmp .L39068
.L38ff7:
	mov ecx, eax
	cmp eax, dword ptr [rip + textures_int_1e9890]
	jae .L39022
	mov rax, qword ptr [rip + textures_long_1e9888]
	mov eax, dword ptr [rax + 4*rcx]
	shl rax, 12
	shl rcx, 8
	mov r15, qword ptr [rip + textures_long_1e9868]
	add r15, rcx
	add r15, rax
	jmp .L3902d
.L39022:
	mov r15, qword ptr [rip + textures_long_1e9860]
	shl rcx, 8
.L3902d:
	sub r15, rsi
	cmp r12, r15
	cmovb r15, r12
	add rcx, qword ptr [rip + textures_long_1e9878]
	sub rsi, rcx
	add rsi, qword ptr [rip + textures_long_1e9880]
	mov edi, dword ptr [rip + int_1e9840]
	mov rdx, qword ptr [rbp - 88]
	mov rcx, r15
	call qword ptr [rip + textures_long_1e9848]
	cmp rax, r15
	mov rbx, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 72]
	jne .L3909c
.L39068:
	mov rax, qword ptr [rbp - 136]
	add rax, r15
	test r15, r15
	jne .L38da0
	jmp .L3909c
.L3907d:
	xor eax, eax
	jmp .L390a3
.L39081:
	mov rax, r13
	jmp .L390a3
.L39086:
	xor edi, edi
	jmp .L3908e
.L3908a:
	mov rdi, qword ptr [rbp - 48]
.L3908e:
	call free
	mov rdi, qword ptr [rbp - 56]
	call free
.L3909c:
	mov rax, -1
.L390a3:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_390b1
inside_390b1:
	ret
	.size read_pc_store_bytes, . - read_pc_store_bytes
.endif

// Unsure: returns a value of the packed store only when one is open.
.ifndef FROM_C_get_open_store_end
	.section .text.get_open_store_end,"ax",@progbits
	.globl get_open_store_end
	.type get_open_store_end,@function
get_open_store_end:
	cmp dword ptr [rip + int_1e9840], 0
	mov rax, -1
	.byte 0x78,0x70
	.size get_open_store_end, . - get_open_store_end
.endif

// Unsure: handles an offset past the store's header area, finding which piece it is in.
.ifndef FROM_C_locate_offset_in_store
	.section .text.locate_offset_in_store,"ax",@progbits
	.globl locate_offset_in_store
	.type locate_offset_in_store,@function
locate_offset_in_store:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov r14, qword ptr [rip + textures_long_1e9868]
	cmp r14, rdi
	ja .L3912e
	mov rdi, rbx
	call find_piece_count_for_offset
	test eax, eax
	je .L3911f
	lea edx, [rax - 1]
	mov rcx, qword ptr [rip + textures_long_1e9888]
	mov ecx, dword ptr [rcx + 4*rdx]
	shl rcx, 12
	shl rdx, 8
	add rdx, r14
	lea rsi, [rcx + rdx]
	add rsi, 131328
	cmp rsi, rbx
	jbe .L3911f
	add rdx, rcx
	cmp rdx, rbx
	mov rax, -1
	cmove rax, rcx
	jmp .L3912e
.L3911f:
	mov eax, eax
	shl rax, 8
	add r14, rax
	sub rbx, r14
	mov rax, rbx
.L3912e:
	pop rbx
	pop r14
	pop rbp
	.globl inside_39132
inside_39132:
	ret
	.size locate_offset_in_store, . - locate_offset_in_store
.endif

// Starts the piece search when the store has pieces, else returns zero.
.ifndef FROM_C_find_piece_count_for_offset
	.section .text.find_piece_count_for_offset,"ax",@progbits
	.globl find_piece_count_for_offset
	.type find_piece_count_for_offset,@function
find_piece_count_for_offset:
	mov ecx, dword ptr [rip + textures_int_1e9890]
	test ecx, ecx
	.byte 0x74,0x46
	.size find_piece_count_for_offset, . - find_piece_count_for_offset
.endif

// Binary searches the piece table for the piece that covers a file offset.
.ifndef FROM_C_search_piece_by_offset
	.section .text.search_piece_by_offset,"ax",@progbits
	.globl search_piece_by_offset
	.type search_piece_by_offset,@function
search_piece_by_offset:
	push rbp
	mov rbp, rsp
	mov rdx, qword ptr [rip + textures_long_1e9868]
	xor eax, eax
	mov rsi, qword ptr [rip + textures_long_1e9888]
.L39151:
	lea r8d, [rax + rcx]
	shr r8d
	mov r9d, dword ptr [rsi + 4*r8]
	shl r9, 12
	mov r10, r8
	shl r10, 8
	add r10, rdx
	add r10, r9
	cmp r10, rdi
	ja .L3917a
	inc r8d
	mov eax, r8d
	jmp .L3917d
.L3917a:
	mov ecx, r8d
.L3917d:
	cmp eax, ecx
	jb .L39151
	pop rbp
	ret
	.globl inside_39183
inside_39183:
	xor eax, eax
	ret
	.size search_piece_by_offset, . - search_piece_by_offset
.endif

// Allocates and fills the cumulative piece offsets for the pictures of a store.
.ifndef FROM_C_build_picture_piece_table
	.section .text.build_picture_piece_table,"ax",@progbits
	.globl build_picture_piece_table
	.type build_picture_piece_table,@function
build_picture_piece_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12d, edx
	mov r14d, esi
	mov rbx, rdi
	mov eax, esi
	mov qword ptr [rbp - 48], rax
	lea rdi, [4*rax + 4]
	call malloc
	mov qword ptr [rbx + 16], rax
	xor r15d, r15d
	test rax, rax
	je .L39364
	test r14d, r14d
	je .L39340
	mov dword ptr [rbp - 52], r12d
	mov dword ptr [rbp - 56], r14d
	mov r13d, 8
	xor r12d, r12d
	mov qword ptr [rbp - 80], rbx
.L391e1:
	mov rsi, qword ptr [rbx + 8]
	add rsi, r13
	mov edx, 4
	lea rdi, [rbp - 60]
	call memcpy_import
	mov r15d, dword ptr [rbp - 60]
	mov r14, qword ptr [rbx + 8]
	lea rsi, [r14 + r13]
	add rsi, -8
	mov edx, 4
	lea rdi, [rbp - 64]
	call memcpy_import
	mov ebx, dword ptr [rbp - 64]
	lea rsi, [r14 + r13]
	add rsi, -4
	mov edx, 4
	lea rdi, [rbp - 68]
	call memcpy_import
	mov ecx, dword ptr [rbp - 68]
	mov edx, ecx
	shr edx, 3
	and edx, 127
	lea eax, [rdx - 71]
	cmp eax, 2
	setb sil
	add edx, -77
	cmp edx, 23
	setb dil
	mov r8d, 6291459
	bt r8d, edx
	setb r8b
	mov edx, 0
	test ecx, 2096128
	jne .L392aa
	mov edx, ebx
	shr edx, 28
	and ecx, 7
	add ecx, edx
	mov edx, 0
	cmp ecx, 1
	ja .L392aa
	and dil, r8b
	or sil, dil
	je .L392aa
	mov edx, ebx
	shr edx, 14
	mov ecx, 16380
	and edx, ecx
	and ebx, ecx
	add ebx, 4
	shr ebx, 2
	add edx, 4
	shr edx, 2
	imul edx, ebx
	cmp eax, 2
	mov cl, 4
	sbb cl, 0
	shl edx, cl
.L392aa:
	add r15d, r15d
	and r15d, 4194302
	xor eax, eax
	cmp edx, 131072
	sete al
	or eax, r15d
	mov rbx, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbx + 16]
	mov dword ptr [rdi + 4*r12], eax
	inc r12
	add r13, 16
	cmp qword ptr [rbp - 48], r12
	jne .L391e1
	mov eax, dword ptr [rbp - 52]
	add eax, eax
	mov rsi, qword ptr [rbp - 48]
	mov dword ptr [rdi + 4*rsi], eax
	lea rcx, [rip + compare_first_int]
	mov edx, 4
	call import_thunk_libc_0a0
	cmp dword ptr [rbp - 56], 0
	je .L39361
	mov rax, qword ptr [rbx + 16]
	xor ecx, ecx
	xor r15d, r15d
.L3930b:
	mov edi, dword ptr [rax + 4*rcx]
	mov esi, dword ptr [rax + 4*rcx + 4]
	mov edx, edi
	shr edx
	shr esi
	lea r8d, [rdx + 32]
	cmp esi, r8d
	je .L3932c
	test dil, 1
	je .L39335
	cmp esi, r8d
	jbe .L39335
.L3932c:
	mov esi, r15d
	inc r15d
	mov dword ptr [rax + 4*rsi], edx
.L39335:
	inc rcx
	cmp qword ptr [rbp - 48], rcx
	jne .L3930b
	jmp .L39364
.L39340:
	add r12d, r12d
	mov rsi, qword ptr [rbp - 48]
	mov dword ptr [rax + 4*rsi], r12d
	lea rcx, [rip + compare_first_int]
	mov edx, 4
	mov rdi, rax
	call import_thunk_libc_0a0
	jmp .L39364
.L39361:
	xor r15d, r15d
.L39364:
	mov eax, r15d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_picture_piece_table, . - build_picture_piece_table
.endif

// Copies a block of memory while preparing the picture store.
.ifndef FROM_C_copy_store_header_block
	.section .text.copy_store_header_block,"ax",@progbits
	.globl copy_store_header_block
	.type copy_store_header_block,@function
copy_store_header_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, ecx
	mov r14, rdx
	mov rbx, rdi
	shr rsi, 8
	mov eax, ecx
	shl eax, 29
	or eax, esi
	mov ecx, r14d
	shl ecx, 30
	or ecx, eax
	lea rsi, [rbp - 28]
	mov dword ptr [rsi], ecx
	mov edx, 4
	call memcpy_import
	add rbx, 4
	shr r14, 2
	test r15d, r15d
	mov eax, 246415360
	cmove eax, r15d
	or eax, r14d
	lea rsi, [rbp - 32]
	mov dword ptr [rsi], eax
	mov edx, 4
	mov rdi, rbx
	call memcpy_import
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_store_header_block, . - copy_store_header_block
.endif

// Unsure: looks up entry zero in the sorted piece table when it is not empty.
.ifndef FROM_C_check_first_piece_marked
	.section .text.check_first_piece_marked,"ax",@progbits
	.globl check_first_piece_marked
	.type check_first_piece_marked,@function
check_first_piece_marked:
	mov edx, dword ptr [rip + textures_int_1e9890]
	xor eax, eax
	test edx, edx
	.byte 0x74,0x3c
	.size check_first_piece_marked, . - check_first_piece_marked
.endif

// Binary searches a sorted 32-bit table and tells whether a value is in it.
.ifndef FROM_C_is_value_in_sorted_table
	.section .text.is_value_in_sorted_table,"ax",@progbits
	.globl is_value_in_sorted_table
	.type is_value_in_sorted_table,@function
is_value_in_sorted_table:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rip + textures_long_1e9888]
.L393f8:
	mov esi, eax
	lea r8d, [rdx + rsi]
	shr r8d
	cmp dword ptr [rcx + 4*r8], edi
	lea eax, [r8 + 1]
	cmovbe r8d, edx
	cmova eax, esi
	mov edx, r8d
	cmp eax, r8d
	jb .L393f8
	test eax, eax
	je .L39426
	dec eax
	cmp dword ptr [rcx + 4*rax], edi
	sete al
	jmp .L39428
.L39426:
	xor eax, eax
.L39428:
	pop rbp
	.globl inside_39429
inside_39429:
	ret
	.size is_value_in_sorted_table, . - is_value_in_sorted_table
.endif

// Unsure: checks bit fields of a resource word and rewrites its type bits.
.ifndef FROM_C_convert_picture_descriptor
	.section .text.convert_picture_descriptor,"ax",@progbits
	.globl convert_picture_descriptor
	.type convert_picture_descriptor,@function
convert_picture_descriptor:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	lea r14, [rbp - 44]
	mov edx, 4
	mov rdi, r14
	mov rsi, rbx
	call memcpy_import
	mov r12d, dword ptr [r14]
	lea r15, [rbx + 4]
	mov edx, 4
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	mov r13d, dword ptr [r14]
	mov eax, r12d
	shr eax, 28
	mov ecx, r13d
	and ecx, 7
	add ecx, eax
	cmp ecx, 2
	setb al
	mov ecx, r13d
	and ecx, 260045824
	cmp ecx, 2097152
	sete r14b
	and r14b, al
	cmp r14b, 1
	jne .L3950e
	and r13d, 1016
	and r12d, 268435455
	lea rsi, [rbp - 44]
	mov dword ptr [rsi], r12d
	mov edx, 4
	mov rdi, rbx
	mov r12, rsi
	call memcpy_import
	or r13d, 2097153
	mov dword ptr [r12], r13d
	lea rsi, [rbp - 44]
	mov edx, 4
	mov rdi, r15
	call memcpy_import
	add rbx, 8
	lea r15, [rbp - 44]
	mov edx, 4
	mov rdi, r15
	mov rsi, rbx
	call memcpy_import
	mov eax, 2097151
	and eax, dword ptr [r15]
	mov dword ptr [r15], eax
	lea rsi, [rbp - 44]
	mov edx, 4
	mov rdi, rbx
	call memcpy_import
.L3950e:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size convert_picture_descriptor, . - convert_picture_descriptor
.endif

// Frees the memory a pointer refers to.
.ifndef FROM_C_free_pointer_holder
	.section .text.free_pointer_holder,"ax",@progbits
	.globl free_pointer_holder
	.type free_pointer_holder,@function
free_pointer_holder:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	call free
	mov rdi, qword ptr [rbx + 8]
	call free
	mov rdi, qword ptr [rbx + 16]
	add rsp, 8
	pop rbx
	pop rbp
	jmp free
	.size free_pointer_holder, . - free_pointer_holder
.endif

// Compresses picture data with deflate, building the Huffman codes.
.ifndef FROM_C_compress_png_image_data
	.section .text.compress_png_image_data,"ax",@progbits
	.globl compress_png_image_data
	.type compress_png_image_data,@function
compress_png_image_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 424
	mov r14, rdx
	mov qword ptr [rbp - 152], rsi
	mov qword ptr [rbp - 216], rdi
	mov edi, 2
	call operator_new
	lea rbx, [rbp - 464]
	mov qword ptr [rbx], rax
	lea rcx, [rax + 2]
	mov qword ptr [rbx + 16], rcx
	mov word ptr [rax], 24184
	mov qword ptr [rbx + 8], rcx
	mov rsi, r14
	shr rsi
	add rsi, 64
	mov rdi, rbx
	call reserve_byte_vector
	mov qword ptr [rbp - 440], rbx
	mov qword ptr [rbp - 432], 0
	mov dword ptr [rbp - 424], 0
	mov edi, 131072
	call operator_new
	xor ecx, ecx
	movaps xmm0, xmmword ptr [rip + textures_block_16bd50]
.L5d0f5:
	movups xmmword ptr [rax + 4*rcx], xmm0
	add rcx, 4
	cmp rcx, 32768
	jne .L5d0f5
	mov qword ptr [rbp - 224], rax
	xor ebx, ebx
	mov qword ptr [rbp - 176], r14
.L5d116:
	mov edi, 2240
	call operator_new
	mov r15, rax
	mov edx, 2240
	mov rdi, rax
	xor esi, esi
	call memset
	mov esi, 60000
	mov rdi, r15
	call encode_png_file
	mov qword ptr [rbp - 160], rbx
	cmp rbx, r14
	mov qword ptr [rbp - 72], r15
	jae .L5d40e
	lea rbx, [r15 + 16]
	mov r14, qword ptr [r15 + 8]
	mov rdx, qword ptr [rbp - 152]
	movabs r10, 1152921504606846975
	xorps xmm1, xmm1
	mov r9, r15
.L5d172:
	mov rax, qword ptr [r9]
	mov r15, r14
	sub r15, rax
	mov rsi, r15
	sar rsi, 2
	cmp rsi, 60000
	setae cl
	jae .L5d42e
	mov dword ptr [rbp - 164], ecx
	mov rdi, qword ptr [rbp - 160]
	lea rcx, [rdi + 4]
	add rdi, rdx
	cmp rcx, qword ptr [rbp - 176]
	jbe .L5d1b3
	mov cl, byte ptr [rdi]
	jmp .L5d21e
.L5d1b3:
	mov ecx, dword ptr [rdi]
	imul edx, ecx, 2654435761
	shr edx, 17
	mov r8, qword ptr [rbp - 224]
	movsxd r8, dword ptr [r8 + 4*rdx]
	test r8, r8
	mov r11, qword ptr [rbp - 160]
	js .L5d20c
	mov r13, r11
	sub r13, r8
	cmp r13, 32769
	jge .L5d20c
	mov r9, qword ptr [rbp - 176]
	sub r9, r11
	jne .L5d30c
	mov rdi, qword ptr [rbp - 224]
	mov dword ptr [rdi + 4*rdx], r11d
	mov rdx, qword ptr [rbp - 152]
	mov r9, qword ptr [rbp - 72]
	jmp .L5d21e
.L5d20c:
	mov rdi, qword ptr [rbp - 224]
	mov dword ptr [rdi + 4*rdx], r11d
	mov rdx, qword ptr [rbp - 152]
.L5d21e:
	movzx r12d, cl
	mov rcx, qword ptr [rbx]
	cmp r14, rcx
	jae .L5d23c
	mov dword ptr [r14], r12d
	add r14, 4
	mov r12d, 1
	jmp .L5d2df
.L5d23c:
	sub rcx, rax
	mov rax, rcx
	sar rax
	inc rsi
	cmp rax, rsi
	cmova rsi, rax
	movabs rax, 9223372036854775792
	add rax, 12
	cmp rcx, rax
	movabs rax, 4611686018427387903
	cmovae rsi, rax
	mov rdi, rbx
	call allocate_u32_array
	mov r9, qword ptr [rbp - 72]
	mov rdi, qword ptr [r9]
	mov rsi, qword ptr [r9 + 8]
	lea rcx, [rax + r15]
	mov dword ptr [rax + r15], r12d
.L5d289:
	cmp rsi, rdi
	je .L5d2a0
	mov r8d, dword ptr [rsi - 4]
	add rsi, -4
	mov dword ptr [rcx - 4], r8d
	add rcx, -4
	jmp .L5d289
.L5d2a0:
	lea rdx, [rax + 4*rdx]
	lea r14, [rax + r15]
	add r14, 4
	mov qword ptr [r9], rcx
	mov qword ptr [r9 + 8], r14
	mov qword ptr [r9 + 16], rdx
	mov r12d, 1
.L5d2bd:
	test rdi, rdi
	je .L5d2cb
	call operator_delete
	mov r9, qword ptr [rbp - 72]
.L5d2cb:
	mov rdx, qword ptr [rbp - 152]
	movabs r10, 1152921504606846975
	xorps xmm1, xmm1
.L5d2df:
	mov qword ptr [r9 + 8], r14
	mov eax, r12d
	mov rcx, qword ptr [rbp - 160]
	add rcx, rax
	mov rax, rcx
	mov qword ptr [rbp - 160], rcx
	cmp rcx, qword ptr [rbp - 176]
	jb .L5d172
	jmp .L5d436
.L5d30c:
	mov r10d, 258
	cmp r9, r10
	cmovae r9, r10
	cmp r9, 1
	adc r9, 0
	add r8, qword ptr [rbp - 152]
	xor r12d, r12d
.L5d32b:
	mov r10b, byte ptr [rdi + r12]
	cmp r10b, byte ptr [r8 + r12]
	jne .L5d340
	inc r12
	cmp r9, r12
	jne .L5d32b
	mov r12, r9
.L5d340:
	mov rdi, qword ptr [rbp - 224]
	mov r8, qword ptr [rbp - 160]
	mov dword ptr [rdi + 4*rdx], r8d
	cmp r12d, 4
	mov rdx, qword ptr [rbp - 152]
	movabs r10, 1152921504606846975
	mov r9, qword ptr [rbp - 72]
	jb .L5d21e
	mov ecx, r12d
	shl ecx, 16
	or r13d, ecx
	mov rcx, qword ptr [rbx]
	cmp r14, rcx
	jae .L5d38e
	mov dword ptr [r14], r13d
	add r14, 4
	jmp .L5d2df
.L5d38e:
	sub rcx, rax
	mov rax, rcx
	sar rax
	inc rsi
	cmp rax, rsi
	cmova rsi, rax
	movabs rax, 9223372036854775792
	add rax, 12
	cmp rcx, rax
	movabs rax, 4611686018427387903
	cmovae rsi, rax
	mov rdi, rbx
	call allocate_u32_array
	mov r9, qword ptr [rbp - 72]
	mov rdi, qword ptr [r9]
	mov rsi, qword ptr [r9 + 8]
	lea rcx, [rax + r15]
	mov dword ptr [rax + r15], r13d
.L5d3db:
	cmp rsi, rdi
	je .L5d3f2
	mov r8d, dword ptr [rsi - 4]
	add rsi, -4
	mov dword ptr [rcx - 4], r8d
	add rcx, -4
	jmp .L5d3db
.L5d3f2:
	lea rdx, [rax + 4*rdx]
	lea r14, [rax + r15]
	add r14, 4
	mov qword ptr [r9], rcx
	mov qword ptr [r9 + 8], r14
	mov qword ptr [r9 + 16], rdx
	jmp .L5d2bd
.L5d40e:
	mov r14, qword ptr [r15 + 8]
	mov dword ptr [rbp - 164], 0
	movabs r10, 1152921504606846975
	xorps xmm1, xmm1
	mov r9, r15
	jmp .L5d436
.L5d42e:
	mov al, 1
	mov dword ptr [rbp - 164], eax
.L5d436:
	mov rax, qword ptr [r9]
	cmp rax, r14
	je .L5d550
	lea rcx, [r9 + 24]
	lea rdx, [r9 + 2028]
.L5d44d:
	mov esi, dword ptr [rax]
	cmp rsi, 255
	ja .L5d461
	lea rsi, [rcx + 4*rsi]
	jmp .L5d541
.L5d461:
	mov edi, esi
	shr edi, 16
	mov r9d, 29
	lea r8, [rip + textures_data_19e2a0]
.L5d473:
	mov r10, r8
	mov r11, r9
	shr r11
	mov rbx, r11
	not rbx
	add rbx, r9
	and r9, -2
	add r8, r9
	add r8, 2
	movzx r9d, word ptr [r8 - 2]
	cmp edi, r9d
	cmovb r8, r10
	cmovb rbx, r11
	mov r9, rbx
	test rbx, rbx
	jne .L5d473
	lea rdi, [rip + textures_data_19e2a0]
	sub r8, rdi
	shl r8, 31
	movabs rdi, 1099511627776
	add r8, rdi
	sar r8, 32
	inc dword ptr [rcx + 4*r8]
	movzx esi, si
	mov r8d, 30
	lea rdi, [rip + textures_data_19e2e0]
.L5d4db:
	mov r9, rdi
	mov r10, r8
	shr r10
	mov r11, r10
	not r11
	add r11, r8
	and r8, -2
	add rdi, r8
	add rdi, 2
	movzx r8d, word ptr [rdi - 2]
	cmp esi, r8d
	cmovb rdi, r9
	cmovb r11, r10
	mov r8, r11
	test r11, r11
	jne .L5d4db
	lea rsi, [rip + textures_data_19e2e0]
	sub rdi, rsi
	shl rdi, 31
	movabs rsi, -4294967296
	add rdi, rsi
	sar rdi, 32
	lea rsi, [rdx + 4*rdi]
	movabs r10, 1152921504606846975
	mov r9, qword ptr [rbp - 72]
.L5d541:
	inc dword ptr [rsi]
	add rax, 4
	cmp rax, r14
	jne .L5d44d
.L5d550:
	lea rax, [r9 + 24]
	mov qword ptr [rbp - 64], rax
	mov dword ptr [r9 + 1048], 1
	movaps xmmword ptr [rbp - 368], xmm1
	mov qword ptr [rbp - 352], 0
	xor esi, esi
	xor r13d, r13d
	xor r8d, r8d
	xor r15d, r15d
.L5d580:
	mov byte ptr [r9 + r15 + 1168], 0
	mov r14d, dword ptr [r9 + 4*r15 + 24]
	test r14, r14
	je .L5d7c7
	mov rbx, r13
	sub rbx, rsi
	shr rbx, 4
	mov r12, qword ptr [rbp - 360]
	mov rax, qword ptr [rbp - 352]
	cmp r12, rax
	jae .L5d5c6
	mov qword ptr [r12], r14
	mov dword ptr [r12 + 8], ebx
	add r12, 16
	jmp .L5d6b4
.L5d5c6:
	mov rcx, qword ptr [rbp - 368]
	sub r12, rcx
	sar r12, 4
	lea rdx, [r12 + 1]
	cmp rdx, r10
	ja .L604b1
	mov qword ptr [rbp - 80], r8
	mov qword ptr [rbp - 48], rsi
	sub rax, rcx
	mov rsi, rax
	sar rsi, 3
	cmp rsi, rdx
	cmovbe rsi, rdx
	movabs rcx, 9223372036854775792
	cmp rax, rcx
	cmovae rsi, r10
	test rsi, rsi
	je .L5d61f
	lea rdi, [rbp - 352]
	call allocate_vector_of_16
	jmp .L5d623
.L5d61f:
	xor eax, eax
	xor edx, edx
.L5d623:
	shl r12, 4
	lea rcx, [rax + r12]
	mov qword ptr [rax + r12], r14
	mov dword ptr [rax + r12 + 8], ebx
	mov rsi, qword ptr [rbp - 368]
	mov rdi, qword ptr [rbp - 360]
	cmp rdi, rsi
	je .L5d66e
.L5d647:
	mov r8d, dword ptr [rdi - 8]
	mov dword ptr [rcx - 8], r8d
	mov r8, qword ptr [rdi - 16]
	mov qword ptr [rcx - 16], r8
	add rcx, -16
	lea r8, [rdi - 16]
	mov rdi, r8
	cmp r8, rsi
	jne .L5d647
	mov rdi, qword ptr [rbp - 368]
.L5d66e:
	shl rdx, 4
	add rdx, rax
	add r12, rax
	add r12, 16
	mov qword ptr [rbp - 368], rcx
	mov qword ptr [rbp - 360], r12
	mov qword ptr [rbp - 352], rdx
	test rdi, rdi
	je .L5d69b
	call operator_delete
.L5d69b:
	movabs r10, 1152921504606846975
	xorps xmm1, xmm1
	mov r9, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 80]
.L5d6b4:
	mov qword ptr [rbp - 360], r12
	mov rax, qword ptr [rbp - 64]
	mov ebx, dword ptr [rax + 4*r15]
	cmp r13, r8
	jae .L5d6e1
	mov qword ptr [r13], rbx
	mov dword ptr [r13 + 8], 4294967295
	mov dword ptr [r13 + 12], r15d
	add r13, 16
	jmp .L5d7c7
.L5d6e1:
	mov r12, r13
	sub r12, rsi
	sar r12, 4
	lea rax, [r12 + 1]
	cmp rax, r10
	ja .L604bd
	sub r8, rsi
	mov rcx, r8
	sar rcx, 3
	cmp rcx, rax
	cmovbe rcx, rax
	movabs rax, 9223372036854775792
	cmp r8, rax
	mov r8, rcx
	cmovae r8, r10
	test r8, r8
	je .L5d74f
	cmp r8, r10
	ja .L604ac
	mov rdi, r8
	shl rdi, 4
	mov qword ptr [rbp - 48], rsi
	mov r14, r8
	call operator_new
	mov r8, r14
	mov rsi, qword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 72]
	xorps xmm1, xmm1
	jmp .L5d751
.L5d74f:
	xor eax, eax
.L5d751:
	shl r12, 4
	lea rcx, [rax + r12]
	mov qword ptr [rax + r12], rbx
	mov dword ptr [rax + r12 + 8], 4294967295
	mov dword ptr [rax + r12 + 12], r15d
	cmp r13, rsi
	je .L5d78b
.L5d770:
	movups xmm0, xmmword ptr [r13 - 16]
	add r13, -16
	movups xmmword ptr [rcx - 16], xmm0
	add rcx, -16
	cmp r13, rsi
	jne .L5d770
	mov rdi, rsi
	jmp .L5d78e
.L5d78b:
	mov rdi, r13
.L5d78e:
	mov rsi, rcx
	shl r8, 4
	add r8, rax
	lea r13, [rax + r12]
	add r13, 16
	test rdi, rdi
	je .L5d7bd
	mov rbx, rsi
	mov r14, r8
	call operator_delete
	mov r8, r14
	mov rsi, rbx
	mov r9, qword ptr [rbp - 72]
	xorps xmm1, xmm1
.L5d7bd:
	movabs r10, 1152921504606846975
.L5d7c7:
	inc r15
	cmp r15, 286
	jne .L5d580
	mov r12, qword ptr [rbp - 368]
	mov rax, qword ptr [rbp - 360]
	cmp r12, rax
	je .L5d815
	mov rcx, rax
	sub rcx, r12
	cmp rcx, 16
	mov qword ptr [rbp - 48], rsi
	jne .L5d81e
	movsxd rax, dword ptr [rsi + 12]
	mov byte ptr [r9 + rax + 1168], 1
	mov rdi, qword ptr [rbp - 64]
	call build_literal_huffman_codes
	jmp .L5e096
.L5d815:
	mov qword ptr [rbp - 48], rsi
	jmp .L5e09a
.L5d81e:
	mov qword ptr [rbp - 80], r8
	sar rcx, 4
	cmp rcx, 2
	jl .L5d964
	lea rdx, [rcx - 2]
	shr rdx
	mov rsi, rdx
.L5d83a:
	cmp rdx, rsi
	jb .L5d8e2
	lea r8, [rsi + rsi]
	movabs rdi, 2305843009213693951
	dec rdi
	and r8, rdi
	lea r9, [r8 + 1]
	mov r10, r9
	shl r10, 4
	lea rdi, [r12 + r10]
	add r8, 2
	cmp r8, rcx
	jge .L5d88e
	mov r11, qword ptr [rdi]
	mov rbx, qword ptr [rdi + 16]
	cmp rbx, r11
	jae .L5d881
.L5d87b:
	add rdi, 16
	jmp .L5d891
.L5d881:
	ja .L5d88e
	mov r11d, dword ptr [rdi + 24]
	cmp r11d, dword ptr [r12 + r10 + 8]
	jl .L5d87b
.L5d88e:
	mov r8, r9
.L5d891:
	mov r10, rsi
	shl r10, 4
	lea r11, [r12 + r10]
	mov r9, qword ptr [r11]
	mov rbx, qword ptr [rdi]
	cmp r9, rbx
	jb .L5d8e2
	jbe .L5d8b7
	mov r10d, dword ptr [r11 + 8]
	mov dword ptr [rbp - 56], r10d
	mov r14d, dword ptr [rdi + 8]
	jmp .L5d8c9
.L5d8b7:
	mov r10d, dword ptr [r12 + r10 + 8]
	mov r14d, dword ptr [rdi + 8]
	mov dword ptr [rbp - 56], r10d
	cmp r10d, r14d
	jl .L5d8e2
.L5d8c9:
	mov qword ptr [r11], rbx
	mov dword ptr [r11 + 8], r14d
	cmp rdx, r8
	jge .L5d8f4
.L5d8d5:
	mov r11, rdi
.L5d8d8:
	mov qword ptr [r11], r9
	mov edi, dword ptr [rbp - 56]
	mov dword ptr [r11 + 8], edi
.L5d8e2:
	lea rdi, [rsi - 1]
	test rsi, rsi
	mov rsi, rdi
	jg .L5d83a
	jmp .L5d964
.L5d8f4:
	lea rbx, [2*r8 + 1]
	mov r14, rbx
	shl r14, 4
	lea r11, [r12 + r14]
	lea r8, [2*r8 + 2]
	cmp r8, rcx
	jge .L5d933
	mov r15, qword ptr [r11]
	mov r10, qword ptr [r11 + 16]
	cmp r10, r15
	jae .L5d926
.L5d920:
	add r11, 16
	jmp .L5d936
.L5d926:
	ja .L5d933
	mov r10d, dword ptr [r11 + 24]
	cmp r10d, dword ptr [r12 + r14 + 8]
	jl .L5d920
.L5d933:
	mov r8, rbx
.L5d936:
	mov rbx, qword ptr [r11]
	cmp r9, rbx
	jb .L5d8d5
	jbe .L5d946
	mov r14d, dword ptr [r11 + 8]
	jmp .L5d950
.L5d946:
	mov r14d, dword ptr [r11 + 8]
	cmp dword ptr [rbp - 56], r14d
	jl .L5d8d5
.L5d950:
	mov qword ptr [rdi], rbx
	mov dword ptr [rdi + 8], r14d
	mov rdi, r11
	cmp rdx, r8
	jge .L5d8f4
	jmp .L5d8d8
.L5d964:
	cmp rcx, 2
	jb .L5dd8c
.L5d96e:
	cmp rcx, 2
	jl .L5da2f
	mov rdi, qword ptr [r12]
	mov edx, dword ptr [r12 + 8]
	lea r8, [rcx - 2]
	shr r8
	mov rsi, r12
	xor r9d, r9d
.L5d98e:
	mov r10, rsi
	lea rbx, [r9 + 1]
	shl rbx, 4
	add rsi, rbx
	lea r11, [2*r9 + 1]
	lea r9, [2*r9 + 2]
	cmp r9, rcx
	jge .L5d9d0
	mov r14, qword ptr [rsi]
	mov r15, qword ptr [rsi + 16]
	cmp r15, r14
	jae .L5d9c3
.L5d9bd:
	add rsi, 16
	jmp .L5d9d3
.L5d9c3:
	ja .L5d9d0
	mov r14d, dword ptr [rsi + 24]
	cmp r14d, dword ptr [r10 + rbx + 8]
	jl .L5d9bd
.L5d9d0:
	mov r9, r11
.L5d9d3:
	mov r11, qword ptr [rsi]
	mov qword ptr [r10], r11
	mov r11d, dword ptr [rsi + 8]
	mov dword ptr [r10 + 8], r11d
	cmp r9, r8
	jle .L5d98e
	lea rcx, [rax - 16]
	cmp rsi, rcx
	je .L5da29
	mov rcx, qword ptr [rax - 16]
	mov qword ptr [rsi], rcx
	mov ecx, dword ptr [rax - 8]
	mov dword ptr [rsi + 8], ecx
	add rsi, 16
	mov qword ptr [rax - 16], rdi
	mov dword ptr [rax - 8], edx
	mov rdx, rsi
	sub rdx, r12
	sar rdx, 4
	mov rdi, r12
	call push_heap_of_nodes
	mov r12, qword ptr [rbp - 368]
	mov rax, qword ptr [rbp - 360]
	jmp .L5da2f
.L5da29:
	mov qword ptr [rsi], rdi
	mov dword ptr [rsi + 8], edx
.L5da2f:
	lea rcx, [rax - 16]
	mov edx, dword ptr [rax - 8]
	mov qword ptr [rbp - 360], rcx
	mov r8, rcx
	sub r8, r12
	sar r8, 4
	cmp r8, 2
	jl .L5db02
	mov dword ptr [rbp - 56], edx
	mov rdi, qword ptr [r12]
	mov edx, dword ptr [r12 + 8]
	mov dword ptr [rbp - 84], edx
	lea r9, [r8 - 2]
	shr r9
	mov rsi, r12
	xor r10d, r10d
.L5da6d:
	mov r11, rsi
	lea r14, [r10 + 1]
	shl r14, 4
	add rsi, r14
	lea rbx, [2*r10 + 1]
	lea r10, [2*r10 + 2]
	cmp r10, r8
	jge .L5daae
	mov r15, qword ptr [rsi]
	mov rdx, qword ptr [rsi + 16]
	cmp rdx, r15
	jae .L5daa2
.L5da9c:
	add rsi, 16
	jmp .L5dab1
.L5daa2:
	ja .L5daae
	mov edx, dword ptr [rsi + 24]
	cmp edx, dword ptr [r11 + r14 + 8]
	jl .L5da9c
.L5daae:
	mov r10, rbx
.L5dab1:
	mov rdx, qword ptr [rsi]
	mov qword ptr [r11], rdx
	mov edx, dword ptr [rsi + 8]
	mov dword ptr [r11 + 8], edx
	cmp r10, r9
	jle .L5da6d
	lea rdx, [rax - 32]
	cmp rsi, rdx
	je .L5db12
	mov rcx, qword ptr [rax - 32]
	mov qword ptr [rsi], rcx
	mov ecx, dword ptr [rax - 24]
	mov dword ptr [rsi + 8], ecx
	add rsi, 16
	mov qword ptr [rax - 32], rdi
	mov ecx, dword ptr [rbp - 84]
	mov dword ptr [rax - 24], ecx
	mov rdx, rsi
	sub rdx, r12
	sar rdx, 4
	mov rdi, r12
	call push_heap_of_nodes
	mov rcx, qword ptr [rbp - 360]
	jmp .L5db1b
.L5db02:
	movabs rdi, 1152921504606846975
	mov r8, qword ptr [rbp - 80]
	jmp .L5db2c
.L5db12:
	mov qword ptr [rsi], rdi
	mov eax, dword ptr [rbp - 84]
	mov dword ptr [rsi + 8], eax
.L5db1b:
	movabs rdi, 1152921504606846975
	mov r8, qword ptr [rbp - 80]
	mov edx, dword ptr [rbp - 56]
.L5db2c:
	movsxd rax, edx
	movsxd r12, dword ptr [rcx - 8]
	add rcx, -16
	mov qword ptr [rbp - 360], rcx
	shl rax, 4
	mov rcx, r12
	shl rcx, 4
	mov rsi, qword ptr [rbp - 48]
	mov rbx, qword ptr [rsi + rcx]
	add rbx, qword ptr [rsi + rax]
	cmp r13, r8
	jae .L5db6f
	mov qword ptr [r13], rbx
	mov dword ptr [r13 + 8], edx
	mov dword ptr [r13 + 12], r12d
	add r13, 16
	jmp .L5dc3c
.L5db6f:
	mov r14, r13
	sub r14, rsi
	sar r14, 4
	lea rax, [r14 + 1]
	cmp rax, rdi
	ja .L604bd
	sub r8, rsi
	mov rcx, r8
	sar rcx, 3
	cmp rcx, rax
	cmovbe rcx, rax
	movabs rax, 9223372036854775792
	cmp r8, rax
	mov r8, rcx
	cmovae r8, rdi
	test r8, r8
	je .L5dbd9
	cmp r8, rdi
	ja .L604ac
	mov r15d, edx
	mov rdi, r8
	shl rdi, 4
	mov qword ptr [rbp - 80], r8
	call operator_new
	mov r8, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 48]
	mov edx, r15d
	jmp .L5dbdb
.L5dbd9:
	xor eax, eax
.L5dbdb:
	shl r14, 4
	lea r15, [rax + r14]
	shl r8, 4
	add r8, rax
	add r14, rax
	add r14, 16
	mov qword ptr [r14 - 16], rbx
	mov dword ptr [r14 - 8], edx
	mov dword ptr [r14 - 4], r12d
	cmp r13, rsi
	je .L5dc1e
.L5dc02:
	movups xmm0, xmmword ptr [r13 - 16]
	add r13, -16
	movups xmmword ptr [r15 - 16], xmm0
	add r15, -16
	cmp r13, rsi
	jne .L5dc02
	test rsi, rsi
	je .L5dc2c
.L5dc1e:
	mov rdi, rsi
	mov rbx, r8
	call operator_delete
	mov r8, rbx
.L5dc2c:
	mov rsi, r15
	mov r13, r14
	movabs rdi, 1152921504606846975
.L5dc3c:
	mov r14, r13
	sub r14, rsi
	shr r14, 4
	dec r14d
	mov rbx, qword ptr [r13 - 16]
	mov r12, qword ptr [rbp - 360]
	mov rax, qword ptr [rbp - 352]
	cmp r12, rax
	mov qword ptr [rbp - 48], rsi
	mov qword ptr [rbp - 80], r8
	jae .L5dc7a
	mov qword ptr [r12], rbx
	mov dword ptr [r12 + 8], r14d
	add r12, 16
	jmp .L5dd47
.L5dc7a:
	mov rcx, qword ptr [rbp - 368]
	sub r12, rcx
	sar r12, 4
	lea rdx, [r12 + 1]
	cmp rdx, rdi
	ja .L604b1
	sub rax, rcx
	mov rsi, rax
	sar rsi, 3
	cmp rsi, rdx
	cmovbe rsi, rdx
	movabs rcx, 9223372036854775792
	cmp rax, rcx
	cmovae rsi, rdi
	test rsi, rsi
	je .L5dccb
	lea rdi, [rbp - 352]
	call allocate_vector_of_16
	jmp .L5dccf
.L5dccb:
	xor eax, eax
	xor edx, edx
.L5dccf:
	shl r12, 4
	lea rcx, [rax + r12]
	mov qword ptr [rax + r12], rbx
	mov dword ptr [rax + r12 + 8], r14d
	mov rsi, qword ptr [rbp - 368]
	mov rdi, qword ptr [rbp - 360]
	cmp rdi, rsi
	je .L5dd1a
.L5dcf3:
	mov r8d, dword ptr [rdi - 8]
	mov dword ptr [rcx - 8], r8d
	mov r8, qword ptr [rdi - 16]
	mov qword ptr [rcx - 16], r8
	add rcx, -16
	lea r8, [rdi - 16]
	mov rdi, r8
	cmp r8, rsi
	jne .L5dcf3
	mov rdi, qword ptr [rbp - 368]
.L5dd1a:
	shl rdx, 4
	add rdx, rax
	add r12, rax
	add r12, 16
	mov qword ptr [rbp - 368], rcx
	mov qword ptr [rbp - 360], r12
	mov qword ptr [rbp - 352], rdx
	test rdi, rdi
	je .L5dd47
	call operator_delete
.L5dd47:
	mov qword ptr [rbp - 360], r12
	mov rdi, qword ptr [rbp - 368]
	mov rdx, r12
	sub rdx, rdi
	sar rdx, 4
	mov rsi, r12
	call push_heap_of_nodes
	mov r12, qword ptr [rbp - 368]
	mov rax, qword ptr [rbp - 360]
	mov rcx, rax
	sub rcx, r12
	sar rcx, 4
	cmp rcx, 1
	xorps xmm1, xmm1
	ja .L5d96e
.L5dd8c:
	mov r15, r13
	movaps xmmword ptr [rbp - 112], xmm1
	mov qword ptr [rbp - 96], 0
	sub r15, qword ptr [rbp - 48]
	je .L5de40
	sar r15, 4
	lea rdi, [rbp - 112]
	mov rsi, r15
	call initialize_byte_vector
	mov rdi, qword ptr [rbp - 104]
	lea rbx, [rdi + r15]
	xor esi, esi
	mov rdx, r15
	call memset
	mov qword ptr [rbp - 104], rbx
	mov edi, 64
	call operator_new
	mov r12, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	movups xmmword ptr [rax + 16], xmm0
	movups xmmword ptr [rax + 32], xmm0
	movups xmmword ptr [rax + 48], xmm0
	add r13, -8
	movabs rdi, 2305843009213693951
	mov esi, 15
.L5ddfd:
	cmp dword ptr [r13], 0
	mov rcx, qword ptr [rbp - 112]
	mov al, byte ptr [rcx + r15 - 1]
	js .L5de23
	inc al
	movsxd rdx, dword ptr [r13 + 4]
	mov byte ptr [rcx + rdx], al
	movsxd rcx, dword ptr [r13]
	mov rdx, qword ptr [rbp - 112]
	mov byte ptr [rdx + rcx], al
	jmp .L5de32
.L5de23:
	movzx eax, al
	cmp al, 15
	cmovae eax, esi
	movzx eax, al
	inc dword ptr [r12 + 4*rax]
.L5de32:
	dec r15
	add r13, -16
	test r15, r15
	jne .L5ddfd
	jmp .L5de69
.L5de40:
	mov edi, 64
	call operator_new
	mov r12, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	movups xmmword ptr [rax + 16], xmm0
	movups xmmword ptr [rax + 32], xmm0
	movups xmmword ptr [rax + 48], xmm0
	movabs rdi, 2305843009213693951
.L5de69:
	mov edx, 1
	xor eax, eax
.L5de70:
	movsxd rsi, dword ptr [r12 + 4*rdx]
	mov ecx, edx
	xor cl, 15
	shl rsi, cl
	add rax, rsi
	inc rdx
	cmp rdx, 16
	jne .L5de70
	cmp rax, 32769
	jb .L5debb
	lea rcx, [r12 + 64]
.L5de95:
	dec dword ptr [r12 + 60]
	mov rdx, rcx
.L5de9d:
	mov esi, dword ptr [rdx - 8]
	add rdx, -4
	test esi, esi
	je .L5de9d
	dec esi
	mov dword ptr [rdx - 4], esi
	add dword ptr [rdx], 2
	dec rax
	cmp rax, 32768
	ja .L5de95
.L5debb:
	movaps xmmword ptr [rbp - 144], xmm0
	mov qword ptr [rbp - 128], 0
	xor r13d, r13d
	xor r14d, r14d
.L5ded0:
	mov rax, qword ptr [rbp - 64]
	mov r15d, dword ptr [rax + 4*r14]
	test r15, r15
	je .L5dfcf
	mov rax, qword ptr [rbp - 128]
	cmp r13, rax
	jae .L5df01
	mov rax, r14
	shl rax, 32
	or rax, r15
	mov qword ptr [r13], rax
	add r13, 8
	jmp .L5dfc8
.L5df01:
	mov rdx, qword ptr [rbp - 144]
	sub r13, rdx
	sar r13, 3
	lea rcx, [r13 + 1]
	cmp rcx, rdi
	ja .L604d5
	sub rax, rdx
	movabs rdx, 9223372036854775792
	add rdx, 8
	mov rsi, rax
	sar rsi, 2
	cmp rsi, rcx
	cmovbe rsi, rcx
	cmp rax, rdx
	cmovae rsi, rdi
	test rsi, rsi
	je .L5df52
	lea rdi, [rbp - 128]
	call allocate_vector_of_8
	jmp .L5df56
.L5df52:
	xor eax, eax
	xor edx, edx
.L5df56:
	lea rcx, [rax + 8*r13]
	mov rsi, r14
	shl rsi, 32
	or rsi, r15
	mov qword ptr [rcx], rsi
	mov rsi, qword ptr [rbp - 144]
	mov rdi, qword ptr [rbp - 136]
	cmp rdi, rsi
	je .L5df96
.L5df7a:
	mov r8, qword ptr [rdi - 8]
	add rdi, -8
	mov qword ptr [rcx - 8], r8
	add rcx, -8
	cmp rdi, rsi
	jne .L5df7a
	mov rdi, qword ptr [rbp - 144]
.L5df96:
	lea rdx, [rax + 8*rdx]
	lea r13, [rax + 8*r13]
	add r13, 8
	mov qword ptr [rbp - 144], rcx
	mov qword ptr [rbp - 136], r13
	mov qword ptr [rbp - 128], rdx
	test rdi, rdi
	je .L5dfbe
	call operator_delete
.L5dfbe:
	movabs rdi, 2305843009213693951
.L5dfc8:
	mov qword ptr [rbp - 136], r13
.L5dfcf:
	inc r14
	cmp r14, 286
	jne .L5ded0
	mov rdi, qword ptr [rbp - 144]
	mov rax, r13
	sub rax, rdi
	sar rax, 3
	bsr rcx, rax
	xor ecx, 63
	add ecx, ecx
	xor rcx, 126
	cmp r13, rdi
	mov eax, 0
	cmove rcx, rax
	mov rsi, r13
	lea rdx, [rbp - 208]
	mov r8d, 1
	call sort_pairs_introsort
	mov eax, 15
	mov r13, qword ptr [rbp - 144]
	xor ecx, ecx
	mov rdi, qword ptr [rbp - 72]
.L5e030:
	mov edx, dword ptr [r12 + 4*rax]
	test edx, edx
	jle .L5e04b
.L5e038:
	movsxd rsi, dword ptr [r13 + 8*rcx + 4]
	inc rcx
	mov byte ptr [rdi + rsi + 1168], al
	dec edx
	jne .L5e038
.L5e04b:
	lea rdx, [rax - 1]
	cmp rax, 1
	mov rax, rdx
	ja .L5e030
	mov rdi, qword ptr [rbp - 64]
	call build_literal_huffman_codes
	test r13, r13
	je .L5e075
	mov qword ptr [rbp - 136], r13
	mov rdi, r13
	call operator_delete
.L5e075:
	mov rdi, r12
	call operator_delete
	mov rdi, qword ptr [rbp - 112]
	test rdi, rdi
	je .L5e08f
	mov qword ptr [rbp - 104], rdi
	call operator_delete
.L5e08f:
	mov r12, qword ptr [rbp - 368]
.L5e096:
	mov r9, qword ptr [rbp - 72]
.L5e09a:
	test r12, r12
	je .L5e0b2
	mov qword ptr [rbp - 360], r12
	mov rdi, r12
	call operator_delete
	mov r9, qword ptr [rbp - 72]
.L5e0b2:
	mov rdi, qword ptr [rbp - 48]
	test rdi, rdi
	je .L5e0c4
	call operator_delete
	mov r9, qword ptr [rbp - 72]
.L5e0c4:
	lea rax, [r9 + 2028]
	mov qword ptr [rbp - 64], rax
	xorps xmm1, xmm1
	movaps xmmword ptr [rbp - 368], xmm1
	mov qword ptr [rbp - 352], 0
	xor esi, esi
	xor r13d, r13d
	xor r8d, r8d
	xor r15d, r15d
	movabs rdi, 1152921504606846975
.L5e0f9:
	mov byte ptr [r9 + r15 + 2148], 0
	mov r14d, dword ptr [r9 + 4*r15 + 2028]
	test r14, r14
	je .L5e343
	mov rbx, r13
	sub rbx, rsi
	shr rbx, 4
	mov r12, qword ptr [rbp - 360]
	mov rax, qword ptr [rbp - 352]
	cmp r12, rax
	jae .L5e142
	mov qword ptr [r12], r14
	mov dword ptr [r12 + 8], ebx
	add r12, 16
	jmp .L5e230
.L5e142:
	mov rcx, qword ptr [rbp - 368]
	sub r12, rcx
	sar r12, 4
	lea rdx, [r12 + 1]
	cmp rdx, rdi
	ja .L604b1
	mov qword ptr [rbp - 80], r8
	mov qword ptr [rbp - 48], rsi
	sub rax, rcx
	mov rsi, rax
	sar rsi, 3
	cmp rsi, rdx
	cmovbe rsi, rdx
	movabs rcx, 9223372036854775792
	cmp rax, rcx
	cmovae rsi, rdi
	test rsi, rsi
	je .L5e19b
	lea rdi, [rbp - 352]
	call allocate_vector_of_16
	jmp .L5e19f
.L5e19b:
	xor eax, eax
	xor edx, edx
.L5e19f:
	shl r12, 4
	lea rcx, [rax + r12]
	mov qword ptr [rax + r12], r14
	mov dword ptr [rax + r12 + 8], ebx
	mov rsi, qword ptr [rbp - 368]
	mov rdi, qword ptr [rbp - 360]
	cmp rdi, rsi
	je .L5e1ea
.L5e1c3:
	mov r8d, dword ptr [rdi - 8]
	mov dword ptr [rcx - 8], r8d
	mov r8, qword ptr [rdi - 16]
	mov qword ptr [rcx - 16], r8
	add rcx, -16
	lea r8, [rdi - 16]
	mov rdi, r8
	cmp r8, rsi
	jne .L5e1c3
	mov rdi, qword ptr [rbp - 368]
.L5e1ea:
	shl rdx, 4
	add rdx, rax
	add r12, rax
	add r12, 16
	mov qword ptr [rbp - 368], rcx
	mov qword ptr [rbp - 360], r12
	mov qword ptr [rbp - 352], rdx
	test rdi, rdi
	je .L5e217
	call operator_delete
.L5e217:
	movabs rdi, 1152921504606846975
	xorps xmm1, xmm1
	mov r9, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 80]
.L5e230:
	mov qword ptr [rbp - 360], r12
	mov rax, qword ptr [rbp - 64]
	mov ebx, dword ptr [rax + 4*r15]
	cmp r13, r8
	jae .L5e25d
	mov qword ptr [r13], rbx
	mov dword ptr [r13 + 8], 4294967295
	mov dword ptr [r13 + 12], r15d
	add r13, 16
	jmp .L5e343
.L5e25d:
	mov r12, r13
	sub r12, rsi
	sar r12, 4
	lea rax, [r12 + 1]
	cmp rax, rdi
	ja .L604c2
	sub r8, rsi
	mov rcx, r8
	sar rcx, 3
	cmp rcx, rax
	cmovbe rcx, rax
	movabs rax, 9223372036854775792
	cmp r8, rax
	mov r8, rcx
	cmovae r8, rdi
	test r8, r8
	je .L5e2cb
	cmp r8, rdi
	ja .L604ac
	mov rdi, r8
	shl rdi, 4
	mov qword ptr [rbp - 48], rsi
	mov r14, r8
	call operator_new
	mov r8, r14
	mov rsi, qword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 72]
	xorps xmm1, xmm1
	jmp .L5e2cd
.L5e2cb:
	xor eax, eax
.L5e2cd:
	shl r12, 4
	lea rcx, [rax + r12]
	mov qword ptr [rax + r12], rbx
	mov dword ptr [rax + r12 + 8], 4294967295
	mov dword ptr [rax + r12 + 12], r15d
	cmp r13, rsi
	je .L5e307
.L5e2ec:
	movups xmm0, xmmword ptr [r13 - 16]
	add r13, -16
	movups xmmword ptr [rcx - 16], xmm0
	add rcx, -16
	cmp r13, rsi
	jne .L5e2ec
	mov rdi, rsi
	jmp .L5e30a
.L5e307:
	mov rdi, r13
.L5e30a:
	mov rsi, rcx
	shl r8, 4
	add r8, rax
	lea r13, [rax + r12]
	add r13, 16
	test rdi, rdi
	je .L5e339
	mov rbx, rsi
	mov r14, r8
	call operator_delete
	mov r8, r14
	mov rsi, rbx
	mov r9, qword ptr [rbp - 72]
	xorps xmm1, xmm1
.L5e339:
	movabs rdi, 1152921504606846975
.L5e343:
	inc r15
	cmp r15, 30
	jne .L5e0f9
	mov r12, qword ptr [rbp - 368]
	mov rax, qword ptr [rbp - 360]
	cmp r12, rax
	je .L5e38e
	mov rcx, rax
	sub rcx, r12
	cmp rcx, 16
	mov qword ptr [rbp - 48], rsi
	jne .L5e397
	movsxd rax, dword ptr [rsi + 12]
	mov byte ptr [r9 + rax + 2148], 1
	mov rdi, qword ptr [rbp - 64]
	call build_distance_huffman_codes
	jmp .L5ec0c
.L5e38e:
	mov qword ptr [rbp - 48], rsi
	jmp .L5ec0c
.L5e397:
	mov qword ptr [rbp - 80], r8
	sar rcx, 4
	cmp rcx, 2
	jl .L5e4dd
	lea rdx, [rcx - 2]
	shr rdx
	mov rsi, rdx
.L5e3b3:
	cmp rdx, rsi
	jb .L5e45b
	lea r8, [rsi + rsi]
	movabs rdi, 2305843009213693951
	dec rdi
	and r8, rdi
	lea r9, [r8 + 1]
	mov r10, r9
	shl r10, 4
	lea rdi, [r12 + r10]
	add r8, 2
	cmp r8, rcx
	jge .L5e407
	mov r11, qword ptr [rdi]
	mov rbx, qword ptr [rdi + 16]
	cmp rbx, r11
	jae .L5e3fa
.L5e3f4:
	add rdi, 16
	jmp .L5e40a
.L5e3fa:
	ja .L5e407
	mov r11d, dword ptr [rdi + 24]
	cmp r11d, dword ptr [r12 + r10 + 8]
	jl .L5e3f4
.L5e407:
	mov r8, r9
.L5e40a:
	mov r10, rsi
	shl r10, 4
	lea r11, [r12 + r10]
	mov r9, qword ptr [r11]
	mov rbx, qword ptr [rdi]
	cmp r9, rbx
	jb .L5e45b
	jbe .L5e430
	mov r10d, dword ptr [r11 + 8]
	mov dword ptr [rbp - 56], r10d
	mov r14d, dword ptr [rdi + 8]
	jmp .L5e442
.L5e430:
	mov r10d, dword ptr [r12 + r10 + 8]
	mov r14d, dword ptr [rdi + 8]
	mov dword ptr [rbp - 56], r10d
	cmp r10d, r14d
	jl .L5e45b
.L5e442:
	mov qword ptr [r11], rbx
	mov dword ptr [r11 + 8], r14d
	cmp rdx, r8
	jge .L5e46d
.L5e44e:
	mov r11, rdi
.L5e451:
	mov qword ptr [r11], r9
	mov edi, dword ptr [rbp - 56]
	mov dword ptr [r11 + 8], edi
.L5e45b:
	lea rdi, [rsi - 1]
	test rsi, rsi
	mov rsi, rdi
	jg .L5e3b3
	jmp .L5e4dd
.L5e46d:
	lea rbx, [2*r8 + 1]
	mov r14, rbx
	shl r14, 4
	lea r11, [r12 + r14]
	lea r8, [2*r8 + 2]
	cmp r8, rcx
	jge .L5e4ac
	mov r15, qword ptr [r11]
	mov r10, qword ptr [r11 + 16]
	cmp r10, r15
	jae .L5e49f
.L5e499:
	add r11, 16
	jmp .L5e4af
.L5e49f:
	ja .L5e4ac
	mov r10d, dword ptr [r11 + 24]
	cmp r10d, dword ptr [r12 + r14 + 8]
	jl .L5e499
.L5e4ac:
	mov r8, rbx
.L5e4af:
	mov rbx, qword ptr [r11]
	cmp r9, rbx
	jb .L5e44e
	jbe .L5e4bf
	mov r14d, dword ptr [r11 + 8]
	jmp .L5e4c9
.L5e4bf:
	mov r14d, dword ptr [r11 + 8]
	cmp dword ptr [rbp - 56], r14d
	jl .L5e44e
.L5e4c9:
	mov qword ptr [rdi], rbx
	mov dword ptr [rdi + 8], r14d
	mov rdi, r11
	cmp rdx, r8
	jge .L5e46d
	jmp .L5e451
.L5e4dd:
	cmp rcx, 2
	jb .L5e905
.L5e4e7:
	cmp rcx, 2
	jl .L5e5a8
	mov rdi, qword ptr [r12]
	mov edx, dword ptr [r12 + 8]
	lea r8, [rcx - 2]
	shr r8
	mov rsi, r12
	xor r9d, r9d
.L5e507:
	mov r10, rsi
	lea rbx, [r9 + 1]
	shl rbx, 4
	add rsi, rbx
	lea r11, [2*r9 + 1]
	lea r9, [2*r9 + 2]
	cmp r9, rcx
	jge .L5e549
	mov r14, qword ptr [rsi]
	mov r15, qword ptr [rsi + 16]
	cmp r15, r14
	jae .L5e53c
.L5e536:
	add rsi, 16
	jmp .L5e54c
.L5e53c:
	ja .L5e549
	mov r14d, dword ptr [rsi + 24]
	cmp r14d, dword ptr [r10 + rbx + 8]
	jl .L5e536
.L5e549:
	mov r9, r11
.L5e54c:
	mov r11, qword ptr [rsi]
	mov qword ptr [r10], r11
	mov r11d, dword ptr [rsi + 8]
	mov dword ptr [r10 + 8], r11d
	cmp r9, r8
	jle .L5e507
	lea rcx, [rax - 16]
	cmp rsi, rcx
	je .L5e5a2
	mov rcx, qword ptr [rax - 16]
	mov qword ptr [rsi], rcx
	mov ecx, dword ptr [rax - 8]
	mov dword ptr [rsi + 8], ecx
	add rsi, 16
	mov qword ptr [rax - 16], rdi
	mov dword ptr [rax - 8], edx
	mov rdx, rsi
	sub rdx, r12
	sar rdx, 4
	mov rdi, r12
	call push_heap_distance_nodes
	mov r12, qword ptr [rbp - 368]
	mov rax, qword ptr [rbp - 360]
	jmp .L5e5a8
.L5e5a2:
	mov qword ptr [rsi], rdi
	mov dword ptr [rsi + 8], edx
.L5e5a8:
	lea rcx, [rax - 16]
	mov edx, dword ptr [rax - 8]
	mov qword ptr [rbp - 360], rcx
	mov r8, rcx
	sub r8, r12
	sar r8, 4
	cmp r8, 2
	jl .L5e67b
	mov dword ptr [rbp - 56], edx
	mov rdi, qword ptr [r12]
	mov edx, dword ptr [r12 + 8]
	mov dword ptr [rbp - 84], edx
	lea r9, [r8 - 2]
	shr r9
	mov rsi, r12
	xor r10d, r10d
.L5e5e6:
	mov r11, rsi
	lea r14, [r10 + 1]
	shl r14, 4
	add rsi, r14
	lea rbx, [2*r10 + 1]
	lea r10, [2*r10 + 2]
	cmp r10, r8
	jge .L5e627
	mov r15, qword ptr [rsi]
	mov rdx, qword ptr [rsi + 16]
	cmp rdx, r15
	jae .L5e61b
.L5e615:
	add rsi, 16
	jmp .L5e62a
.L5e61b:
	ja .L5e627
	mov edx, dword ptr [rsi + 24]
	cmp edx, dword ptr [r11 + r14 + 8]
	jl .L5e615
.L5e627:
	mov r10, rbx
.L5e62a:
	mov rdx, qword ptr [rsi]
	mov qword ptr [r11], rdx
	mov edx, dword ptr [rsi + 8]
	mov dword ptr [r11 + 8], edx
	cmp r10, r9
	jle .L5e5e6
	lea rdx, [rax - 32]
	cmp rsi, rdx
	je .L5e68b
	mov rcx, qword ptr [rax - 32]
	mov qword ptr [rsi], rcx
	mov ecx, dword ptr [rax - 24]
	mov dword ptr [rsi + 8], ecx
	add rsi, 16
	mov qword ptr [rax - 32], rdi
	mov ecx, dword ptr [rbp - 84]
	mov dword ptr [rax - 24], ecx
	mov rdx, rsi
	sub rdx, r12
	sar rdx, 4
	mov rdi, r12
	call push_heap_distance_nodes
	mov rcx, qword ptr [rbp - 360]
	jmp .L5e694
.L5e67b:
	movabs rdi, 1152921504606846975
	mov r8, qword ptr [rbp - 80]
	jmp .L5e6a5
.L5e68b:
	mov qword ptr [rsi], rdi
	mov eax, dword ptr [rbp - 84]
	mov dword ptr [rsi + 8], eax
.L5e694:
	movabs rdi, 1152921504606846975
	mov r8, qword ptr [rbp - 80]
	mov edx, dword ptr [rbp - 56]
.L5e6a5:
	movsxd rax, edx
	movsxd r12, dword ptr [rcx - 8]
	add rcx, -16
	mov qword ptr [rbp - 360], rcx
	shl rax, 4
	mov rcx, r12
	shl rcx, 4
	mov rsi, qword ptr [rbp - 48]
	mov rbx, qword ptr [rsi + rcx]
	add rbx, qword ptr [rsi + rax]
	cmp r13, r8
	jae .L5e6e8
	mov qword ptr [r13], rbx
	mov dword ptr [r13 + 8], edx
	mov dword ptr [r13 + 12], r12d
	add r13, 16
	jmp .L5e7b5
.L5e6e8:
	mov r14, r13
	sub r14, rsi
	sar r14, 4
	lea rax, [r14 + 1]
	cmp rax, rdi
	ja .L604c2
	sub r8, rsi
	mov rcx, r8
	sar rcx, 3
	cmp rcx, rax
	cmovbe rcx, rax
	movabs rax, 9223372036854775792
	cmp r8, rax
	mov r8, rcx
	cmovae r8, rdi
	test r8, r8
	je .L5e752
	cmp r8, rdi
	ja .L604ac
	mov r15d, edx
	mov rdi, r8
	shl rdi, 4
	mov qword ptr [rbp - 80], r8
	call operator_new
	mov r8, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 48]
	mov edx, r15d
	jmp .L5e754
.L5e752:
	xor eax, eax
.L5e754:
	shl r14, 4
	lea r15, [rax + r14]
	shl r8, 4
	add r8, rax
	add r14, rax
	add r14, 16
	mov qword ptr [r14 - 16], rbx
	mov dword ptr [r14 - 8], edx
	mov dword ptr [r14 - 4], r12d
	cmp r13, rsi
	je .L5e797
.L5e77b:
	movups xmm0, xmmword ptr [r13 - 16]
	add r13, -16
	movups xmmword ptr [r15 - 16], xmm0
	add r15, -16
	cmp r13, rsi
	jne .L5e77b
	test rsi, rsi
	je .L5e7a5
.L5e797:
	mov rdi, rsi
	mov rbx, r8
	call operator_delete
	mov r8, rbx
.L5e7a5:
	mov rsi, r15
	mov r13, r14
	movabs rdi, 1152921504606846975
.L5e7b5:
	mov r14, r13
	sub r14, rsi
	shr r14, 4
	dec r14d
	mov rbx, qword ptr [r13 - 16]
	mov r12, qword ptr [rbp - 360]
	mov rax, qword ptr [rbp - 352]
	cmp r12, rax
	mov qword ptr [rbp - 48], rsi
	mov qword ptr [rbp - 80], r8
	jae .L5e7f3
	mov qword ptr [r12], rbx
	mov dword ptr [r12 + 8], r14d
	add r12, 16
	jmp .L5e8c0
.L5e7f3:
	mov rcx, qword ptr [rbp - 368]
	sub r12, rcx
	sar r12, 4
	lea rdx, [r12 + 1]
	cmp rdx, rdi
	ja .L604b1
	sub rax, rcx
	mov rsi, rax
	sar rsi, 3
	cmp rsi, rdx
	cmovbe rsi, rdx
	movabs rcx, 9223372036854775792
	cmp rax, rcx
	cmovae rsi, rdi
	test rsi, rsi
	je .L5e844
	lea rdi, [rbp - 352]
	call allocate_vector_of_16
	jmp .L5e848
.L5e844:
	xor eax, eax
	xor edx, edx
.L5e848:
	shl r12, 4
	lea rcx, [rax + r12]
	mov qword ptr [rax + r12], rbx
	mov dword ptr [rax + r12 + 8], r14d
	mov rsi, qword ptr [rbp - 368]
	mov rdi, qword ptr [rbp - 360]
	cmp rdi, rsi
	je .L5e893
.L5e86c:
	mov r8d, dword ptr [rdi - 8]
	mov dword ptr [rcx - 8], r8d
	mov r8, qword ptr [rdi - 16]
	mov qword ptr [rcx - 16], r8
	add rcx, -16
	lea r8, [rdi - 16]
	mov rdi, r8
	cmp r8, rsi
	jne .L5e86c
	mov rdi, qword ptr [rbp - 368]
.L5e893:
	shl rdx, 4
	add rdx, rax
	add r12, rax
	add r12, 16
	mov qword ptr [rbp - 368], rcx
	mov qword ptr [rbp - 360], r12
	mov qword ptr [rbp - 352], rdx
	test rdi, rdi
	je .L5e8c0
	call operator_delete
.L5e8c0:
	mov qword ptr [rbp - 360], r12
	mov rdi, qword ptr [rbp - 368]
	mov rdx, r12
	sub rdx, rdi
	sar rdx, 4
	mov rsi, r12
	call push_heap_distance_nodes
	mov r12, qword ptr [rbp - 368]
	mov rax, qword ptr [rbp - 360]
	mov rcx, rax
	sub rcx, r12
	sar rcx, 4
	cmp rcx, 1
	xorps xmm1, xmm1
	ja .L5e4e7
.L5e905:
	mov r15, r13
	movaps xmmword ptr [rbp - 112], xmm1
	mov qword ptr [rbp - 96], 0
	sub r15, qword ptr [rbp - 48]
	je .L5e9b9
	sar r15, 4
	lea rdi, [rbp - 112]
	mov rsi, r15
	call initialize_byte_vector
	mov rdi, qword ptr [rbp - 104]
	lea rbx, [rdi + r15]
	xor esi, esi
	mov rdx, r15
	call memset
	mov qword ptr [rbp - 104], rbx
	mov edi, 64
	call operator_new
	mov r12, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	movups xmmword ptr [rax + 16], xmm0
	movups xmmword ptr [rax + 32], xmm0
	movups xmmword ptr [rax + 48], xmm0
	add r13, -8
	movabs rdi, 2305843009213693951
	mov esi, 15
.L5e976:
	cmp dword ptr [r13], 0
	mov rcx, qword ptr [rbp - 112]
	mov al, byte ptr [rcx + r15 - 1]
	js .L5e99c
	inc al
	movsxd rdx, dword ptr [r13 + 4]
	mov byte ptr [rcx + rdx], al
	movsxd rcx, dword ptr [r13]
	mov rdx, qword ptr [rbp - 112]
	mov byte ptr [rdx + rcx], al
	jmp .L5e9ab
.L5e99c:
	movzx eax, al
	cmp al, 15
	cmovae eax, esi
	movzx eax, al
	inc dword ptr [r12 + 4*rax]
.L5e9ab:
	dec r15
	add r13, -16
	test r15, r15
	jne .L5e976
	jmp .L5e9e2
.L5e9b9:
	mov edi, 64
	call operator_new
	mov r12, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	movups xmmword ptr [rax + 16], xmm0
	movups xmmword ptr [rax + 32], xmm0
	movups xmmword ptr [rax + 48], xmm0
	movabs rdi, 2305843009213693951
.L5e9e2:
	mov edx, 1
	xor eax, eax
.L5e9e9:
	movsxd rsi, dword ptr [r12 + 4*rdx]
	mov ecx, edx
	xor cl, 15
	shl rsi, cl
	add rax, rsi
	inc rdx
	cmp rdx, 16
	jne .L5e9e9
	cmp rax, 32769
	jb .L5ea34
	lea rcx, [r12 + 64]
.L5ea0e:
	dec dword ptr [r12 + 60]
	mov rdx, rcx
.L5ea16:
	mov esi, dword ptr [rdx - 8]
	add rdx, -4
	test esi, esi
	je .L5ea16
	dec esi
	mov dword ptr [rdx - 4], esi
	add dword ptr [rdx], 2
	dec rax
	cmp rax, 32768
	ja .L5ea0e
.L5ea34:
	movaps xmmword ptr [rbp - 144], xmm0
	mov qword ptr [rbp - 128], 0
	xor r13d, r13d
	xor r14d, r14d
.L5ea49:
	mov rax, qword ptr [rbp - 64]
	mov r15d, dword ptr [rax + 4*r14]
	test r15, r15
	je .L5eb48
	mov rax, qword ptr [rbp - 128]
	cmp r13, rax
	jae .L5ea7a
	mov rax, r14
	shl rax, 32
	or rax, r15
	mov qword ptr [r13], rax
	add r13, 8
	jmp .L5eb41
.L5ea7a:
	mov rdx, qword ptr [rbp - 144]
	sub r13, rdx
	sar r13, 3
	lea rcx, [r13 + 1]
	cmp rcx, rdi
	ja .L604d5
	sub rax, rdx
	movabs rdx, 9223372036854775792
	add rdx, 8
	mov rsi, rax
	sar rsi, 2
	cmp rsi, rcx
	cmovbe rsi, rcx
	cmp rax, rdx
	cmovae rsi, rdi
	test rsi, rsi
	je .L5eacb
	lea rdi, [rbp - 128]
	call allocate_vector_of_8
	jmp .L5eacf
.L5eacb:
	xor eax, eax
	xor edx, edx
.L5eacf:
	lea rcx, [rax + 8*r13]
	mov rsi, r14
	shl rsi, 32
	or rsi, r15
	mov qword ptr [rcx], rsi
	mov rsi, qword ptr [rbp - 144]
	mov rdi, qword ptr [rbp - 136]
	cmp rdi, rsi
	je .L5eb0f
.L5eaf3:
	mov r8, qword ptr [rdi - 8]
	add rdi, -8
	mov qword ptr [rcx - 8], r8
	add rcx, -8
	cmp rdi, rsi
	jne .L5eaf3
	mov rdi, qword ptr [rbp - 144]
.L5eb0f:
	lea rdx, [rax + 8*rdx]
	lea r13, [rax + 8*r13]
	add r13, 8
	mov qword ptr [rbp - 144], rcx
	mov qword ptr [rbp - 136], r13
	mov qword ptr [rbp - 128], rdx
	test rdi, rdi
	je .L5eb37
	call operator_delete
.L5eb37:
	movabs rdi, 2305843009213693951
.L5eb41:
	mov qword ptr [rbp - 136], r13
.L5eb48:
	inc r14
	cmp r14, 30
	jne .L5ea49
	mov rdi, qword ptr [rbp - 144]
	mov rax, r13
	sub rax, rdi
	sar rax, 3
	bsr rcx, rax
	xor ecx, 63
	add ecx, ecx
	xor rcx, 126
	cmp r13, rdi
	mov eax, 0
	cmove rcx, rax
	mov rsi, r13
	lea rdx, [rbp - 208]
	mov r8d, 1
	call sort_pairs_introsort
	mov eax, 15
	mov r13, qword ptr [rbp - 144]
	xor ecx, ecx
	mov rdi, qword ptr [rbp - 72]
.L5eba6:
	mov edx, dword ptr [r12 + 4*rax]
	test edx, edx
	jle .L5ebc1
.L5ebae:
	movsxd rsi, dword ptr [r13 + 8*rcx + 4]
	inc rcx
	mov byte ptr [rdi + rsi + 2148], al
	dec edx
	jne .L5ebae
.L5ebc1:
	lea rdx, [rax - 1]
	cmp rax, 1
	mov rax, rdx
	ja .L5eba6
	mov rdi, qword ptr [rbp - 64]
	call build_distance_huffman_codes
	test r13, r13
	je .L5ebeb
	mov qword ptr [rbp - 136], r13
	mov rdi, r13
	call operator_delete
.L5ebeb:
	mov rdi, r12
	call operator_delete
	mov rdi, qword ptr [rbp - 112]
	test rdi, rdi
	je .L5ec05
	mov qword ptr [rbp - 104], rdi
	call operator_delete
.L5ec05:
	mov r12, qword ptr [rbp - 368]
.L5ec0c:
	test r12, r12
	je .L5ec20
	mov qword ptr [rbp - 360], r12
	mov rdi, r12
	call operator_delete
.L5ec20:
	mov rdi, qword ptr [rbp - 48]
	test rdi, rdi
	je .L5ec2e
	call operator_delete
.L5ec2e:
	mov edx, 287
	mov eax, 1453
	xorps xmm0, xmm0
	mov rsi, qword ptr [rbp - 72]
.L5ec3f:
	lea rcx, [rax - 1167]
	cmp rcx, 258
	jb .L5ec5d
	dec edx
	cmp byte ptr [rsi + rax], 0
	lea rax, [rax - 1]
	je .L5ec3f
	jmp .L5ec62
.L5ec5d:
	mov edx, 257
.L5ec62:
	mov r8d, 31
	mov eax, 2177
.L5ec6d:
	lea rcx, [rax - 2147]
	cmp rcx, 2
	jb .L5ec89
	dec r8d
	cmp byte ptr [rsi + rax], 0
	lea rax, [rax - 1]
	je .L5ec6d
	jmp .L5ec8f
.L5ec89:
	mov r8d, 1
.L5ec8f:
	movaps xmmword ptr [rbp - 400], xmm0
	mov qword ptr [rbp - 384], 0
	test edx, edx
	mov dword ptr [rbp - 408], edx
	je .L5ecf5
	movsxd r15, edx
	lea r12, [rsi + 1168]
	lea r14, [rbp - 400]
	mov rdi, r14
	mov rsi, r15
	mov r13d, r8d
	call initialize_byte_vector
	mov rbx, qword ptr [rbp - 392]
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r15
	call memmove
	mov r8d, r13d
	mov rsi, qword ptr [rbp - 72]
	mov rdi, r14
	add rbx, r15
	mov qword ptr [rbp - 392], rbx
	jmp .L5ecfe
.L5ecf5:
	xor ebx, ebx
	lea rdi, [rbp - 400]
.L5ecfe:
	lea rdx, [rsi + 2148]
	mov dword ptr [rbp - 404], r8d
	movsxd r8, r8d
	lea rcx, [rsi + r8]
	add rcx, 2148
	mov rsi, rbx
	call insert_range_into_vector_first
	lea rax, [rbp - 352]
	xorps xmm1, xmm1
	movups xmmword ptr [rax + 96], xmm1
	movups xmmword ptr [rax + 80], xmm1
	mov qword ptr [rax + 110], 0
	movups xmmword ptr [rbp - 289], xmm1
	movaps xmmword ptr [rbp - 304], xmm1
	movaps xmmword ptr [rbp - 320], xmm1
	movaps xmmword ptr [rbp - 336], xmm1
	movaps xmmword ptr [rbp - 352], xmm1
	movaps xmmword ptr [rbp - 368], xmm1
	mov rcx, qword ptr [rbp - 400]
	mov rax, qword ptr [rbp - 392]
	xor r9d, r9d
	xor ebx, ebx
	sub rax, rcx
	je .L5f3e9
	xor r11d, r11d
	xor r13d, r13d
	xor edx, edx
.L5ed8a:
	lea rsi, [rdx + 1]
	mov r10b, byte ptr [rcx + rdx]
	mov r15d, 1
	mov qword ptr [rbp - 56], rsi
	cmp rsi, rax
	jae .L5edd1
	add rcx, rdx
	mov rsi, rax
	sub rsi, rdx
	mov rdi, rdx
	sub rdi, rax
.L5edb0:
	cmp byte ptr [rcx + r15], r10b
	jne .L5edca
	inc r15
	mov r8, rdi
	add r8, r15
	jne .L5edb0
	mov r15, rsi
	mov qword ptr [rbp - 56], rax
	jmp .L5edd1
.L5edca:
	add rdx, r15
	mov qword ptr [rbp - 56], rdx
.L5edd1:
	test r10b, r10b
	mov byte ptr [rbp - 48], r10b
	je .L5ee0a
	cmp r13, r11
	movabs rcx, 6148914691236517205
	movabs rdx, -6148914691236517205
	jae .L5ee23
	mov byte ptr [r13], r10b
	mov word ptr [r13 + 1], 0
	add r13, 3
	mov rbx, r13
	jmp .L5ef07
.L5ee0a:
	movabs rcx, 6148914691236517205
	movabs rdx, -6148914691236517205
	jmp .L5ef0d
.L5ee23:
	mov rbx, r13
	sub rbx, r9
	imul rbx, rdx
	lea r12, [rbx + 1]
	cmp r12, rcx
	ja .L604a7
	sub r11, r9
	imul r11, rdx
	lea rax, [r11 + r11]
	cmp rax, r12
	cmova r12, rax
	movabs rax, 3074457345618258602
	cmp r11, rax
	cmovae r12, rcx
	test r12, r12
	je .L5ee83
	cmp r12, rcx
	ja .L604ac
	mov r14, r9
	lea rdi, [r12 + 2*r12]
	call operator_new
	xorps xmm1, xmm1
	mov r9, r14
	mov r10b, byte ptr [rbp - 48]
	jmp .L5ee85
.L5ee83:
	xor eax, eax
.L5ee85:
	lea rcx, [rbx + 2*rbx]
	lea rdx, [rax + rcx]
	mov byte ptr [rax + rcx], r10b
	mov word ptr [rax + rcx + 1], 0
	cmp r13, r9
	je .L5eec1
.L5ee9d:
	mov sil, byte ptr [r13 - 1]
	mov byte ptr [rdx - 1], sil
	movzx esi, word ptr [r13 - 3]
	lea rdi, [r13 - 3]
	mov word ptr [rdx - 3], si
	add rdx, -3
	mov r13, rdi
	cmp rdi, r9
	jne .L5ee9d
	mov r13, r9
.L5eec1:
	mov r9, rdx
	lea r11, [r12 + 2*r12]
	add r11, rax
	lea rbx, [rax + rcx]
	add rbx, 3
	test r13, r13
	je .L5eef3
	mov rdi, r13
	mov r14, r9
	mov r12, r11
	call operator_delete
	mov r11, r12
	mov r10b, byte ptr [rbp - 48]
	mov r9, r14
	xorps xmm1, xmm1
.L5eef3:
	movabs rcx, 6148914691236517205
	movabs rdx, -6148914691236517205
.L5ef07:
	dec r15
	mov r13, rbx
.L5ef0d:
	test r15, r15
	je .L5f3a1
	mov rbx, r13
.L5ef19:
	test r10b, r10b
	je .L5ef56
	cmp r15, 6
	mov r14d, 6
	cmovb r14, r15
	cmp r15, 2
	jbe .L5ef72
	lea esi, [r14 - 3]
	cmp rbx, r11
	jae .L5f01b
	mov byte ptr [rbx], 16
	mov byte ptr [rbx + 1], sil
	mov byte ptr [rbx + 2], 2
	add rbx, 3
	mov r12, rbx
	jmp .L5f1d6
.L5ef56:
	mov eax, 138
	cmp r15, rax
	mov r12d, 138
	cmovb r12, r15
	cmp r15, 3
	jae .L5eff3
.L5ef72:
	cmp rbx, r11
	jae .L5ef8c
	mov byte ptr [rbx], r10b
	mov word ptr [rbx + 1], 0
	add rbx, 3
	mov r14, rbx
	jmp .L5f141
.L5ef8c:
	mov r13, rbx
	sub r13, r9
	imul r13, rdx
	lea r14, [r13 + 1]
	cmp r14, rcx
	ja .L604a7
	sub r11, r9
	imul r11, rdx
	lea rax, [r11 + r11]
	cmp rax, r14
	cmova r14, rax
	movabs rax, 3074457345618258602
	cmp r11, rax
	cmovae r14, rcx
	test r14, r14
	je .L5f0b7
	cmp r14, rcx
	ja .L604ac
	lea rdi, [r14 + 2*r14]
	mov r12, r9
	call operator_new
	mov r10b, byte ptr [rbp - 48]
	mov r9, r12
	xorps xmm1, xmm1
	jmp .L5f0b9
.L5eff3:
	cmp r15, 10
	ja .L5f092
	lea esi, [r12 - 3]
	cmp rbx, r11
	jae .L5f1e1
	mov byte ptr [rbx], 17
	mov byte ptr [rbx + 1], sil
	mov byte ptr [rbx + 2], 3
	jmp .L5f0ab
.L5f01b:
	mov r12, rbx
	sub r12, r9
	imul r12, rdx
	lea r13, [r12 + 1]
	cmp r13, rcx
	ja .L604a7
	sub r11, r9
	imul r11, rdx
	lea rax, [r11 + r11]
	cmp rax, r13
	cmova r13, rax
	movabs rax, 3074457345618258602
	cmp r11, rax
	cmovae r13, rcx
	test r13, r13
	je .L5f149
	cmp r13, rcx
	ja .L604ac
	lea rdi, [2*r13]
	add rdi, r13
	mov qword ptr [rbp - 80], r9
	mov dword ptr [rbp - 64], esi
	call operator_new
	mov esi, dword ptr [rbp - 64]
	mov r10b, byte ptr [rbp - 48]
	mov r9, qword ptr [rbp - 80]
	xorps xmm1, xmm1
	jmp .L5f14b
.L5f092:
	lea esi, [r12 - 11]
	cmp rbx, r11
	jae .L5f254
	mov byte ptr [rbx], 18
	mov byte ptr [rbx + 1], sil
	mov byte ptr [rbx + 2], 7
.L5f0ab:
	add rbx, 3
	mov r14, rbx
	jmp .L5f38f
.L5f0b7:
	xor eax, eax
.L5f0b9:
	lea rcx, [2*r13]
	add rcx, r13
	lea rdx, [rax + rcx]
	mov byte ptr [rax + rcx], r10b
	mov word ptr [rax + rcx + 1], 0
	cmp rbx, r9
	je .L5f0fb
.L5f0d8:
	mov sil, byte ptr [rbx - 1]
	mov byte ptr [rdx - 1], sil
	movzx esi, word ptr [rbx - 3]
	lea rdi, [rbx - 3]
	mov word ptr [rdx - 3], si
	add rdx, -3
	mov rbx, rdi
	cmp rdi, r9
	jne .L5f0d8
	mov rbx, r9
.L5f0fb:
	mov r9, rdx
	lea r11, [r14 + 2*r14]
	add r11, rax
	lea r14, [rax + rcx]
	add r14, 3
	test rbx, rbx
	je .L5f12d
	mov rdi, rbx
	mov rbx, r9
	mov r12, r11
	call operator_delete
	mov r11, r12
	mov r10b, byte ptr [rbp - 48]
	mov r9, rbx
	xorps xmm1, xmm1
.L5f12d:
	movabs rcx, 6148914691236517205
	movabs rdx, -6148914691236517205
.L5f141:
	dec r15
	jmp .L5f392
.L5f149:
	xor eax, eax
.L5f14b:
	lea rcx, [r12 + 2*r12]
	lea rdx, [rax + rcx]
	mov byte ptr [rax + rcx], 16
	mov byte ptr [rax + rcx + 1], sil
	mov byte ptr [rax + rcx + 2], 2
	cmp rbx, r9
	je .L5f189
.L5f166:
	mov sil, byte ptr [rbx - 1]
	mov byte ptr [rdx - 1], sil
	movzx esi, word ptr [rbx - 3]
	lea rdi, [rbx - 3]
	mov word ptr [rdx - 3], si
	add rdx, -3
	mov rbx, rdi
	cmp rdi, r9
	jne .L5f166
	mov rbx, r9
.L5f189:
	mov r9, rdx
	lea r11, [2*r13]
	add r11, r13
	add r11, rax
	lea r12, [rax + rcx]
	add r12, 3
	test rbx, rbx
	je .L5f1c2
	mov rdi, rbx
	mov rbx, r9
	mov r13, r11
	call operator_delete
	mov r11, r13
	mov r10b, byte ptr [rbp - 48]
	mov r9, rbx
	xorps xmm1, xmm1
.L5f1c2:
	movabs rcx, 6148914691236517205
	movabs rdx, -6148914691236517205
.L5f1d6:
	sub r15, r14
	mov rbx, r12
	jmp .L5f395
.L5f1e1:
	mov r14, rbx
	sub r14, r9
	imul r14, rdx
	lea r13, [r14 + 1]
	cmp r13, rcx
	ja .L604a7
	sub r11, r9
	imul r11, rdx
	lea rax, [r11 + r11]
	cmp rax, r13
	cmova r13, rax
	movabs rax, 3074457345618258602
	cmp r11, rax
	cmovae r13, rcx
	test r13, r13
	je .L5f2c3
	cmp r13, rcx
	ja .L604ac
	lea rdi, [2*r13]
	add rdi, r13
	mov qword ptr [rbp - 80], r9
	mov dword ptr [rbp - 64], esi
	call operator_new
	mov esi, dword ptr [rbp - 64]
	mov r10b, byte ptr [rbp - 48]
	mov r9, qword ptr [rbp - 80]
	xorps xmm1, xmm1
	jmp .L5f2c5
.L5f254:
	mov r14, rbx
	sub r14, r9
	imul r14, rdx
	lea r13, [r14 + 1]
	cmp r13, rcx
	ja .L604a7
	sub r11, r9
	imul r11, rdx
	lea rax, [r11 + r11]
	cmp rax, r13
	cmova r13, rax
	movabs rax, 3074457345618258602
	cmp r11, rax
	cmovae r13, rcx
	test r13, r13
	je .L5f302
	cmp r13, rcx
	ja .L604ac
	lea rdi, [2*r13]
	add rdi, r13
	mov qword ptr [rbp - 80], r9
	mov dword ptr [rbp - 64], esi
	call operator_new
	mov esi, dword ptr [rbp - 64]
	mov r10b, byte ptr [rbp - 48]
	mov r9, qword ptr [rbp - 80]
	xorps xmm1, xmm1
	jmp .L5f304
.L5f2c3:
	xor eax, eax
.L5f2c5:
	lea rcx, [r14 + 2*r14]
	lea rdx, [rax + rcx]
	mov byte ptr [rax + rcx], 17
	mov byte ptr [rax + rcx + 1], sil
	mov byte ptr [rax + rcx + 2], 3
	cmp rbx, r9
	je .L5f342
.L5f2e0:
	mov sil, byte ptr [rbx - 1]
	mov byte ptr [rdx - 1], sil
	movzx esi, word ptr [rbx - 3]
	lea rdi, [rbx - 3]
	mov word ptr [rdx - 3], si
	add rdx, -3
	mov rbx, rdi
	cmp rdi, r9
	jne .L5f2e0
	jmp .L5f33f
.L5f302:
	xor eax, eax
.L5f304:
	lea rcx, [r14 + 2*r14]
	lea rdx, [rax + rcx]
	mov byte ptr [rax + rcx], 18
	mov byte ptr [rax + rcx + 1], sil
	mov byte ptr [rax + rcx + 2], 7
	cmp rbx, r9
	je .L5f342
.L5f31f:
	mov sil, byte ptr [rbx - 1]
	mov byte ptr [rdx - 1], sil
	movzx esi, word ptr [rbx - 3]
	lea rdi, [rbx - 3]
	mov word ptr [rdx - 3], si
	add rdx, -3
	mov rbx, rdi
	cmp rdi, r9
	jne .L5f31f
.L5f33f:
	mov rbx, r9
.L5f342:
	mov r9, rdx
	lea r11, [2*r13]
	add r11, r13
	add r11, rax
	lea r14, [rax + rcx]
	add r14, 3
	test rbx, rbx
	je .L5f37b
	mov rdi, rbx
	mov rbx, r9
	mov r13, r11
	call operator_delete
	mov r11, r13
	mov r10b, byte ptr [rbp - 48]
	mov r9, rbx
	xorps xmm1, xmm1
.L5f37b:
	movabs rcx, 6148914691236517205
	movabs rdx, -6148914691236517205
.L5f38f:
	sub r15, r12
.L5f392:
	mov rbx, r14
.L5f395:
	mov r13, rbx
	test r15, r15
	jne .L5ef19
.L5f3a1:
	mov rcx, qword ptr [rbp - 400]
	mov rax, qword ptr [rbp - 392]
	sub rax, rcx
	mov rsi, qword ptr [rbp - 56]
	mov rdx, rsi
	cmp rsi, rax
	jb .L5ed8a
	mov rax, r9
	cmp r9, r13
	movabs rdi, 1152921504606846975
	je .L5f3f3
.L5f3d4:
	movzx ecx, byte ptr [rax]
	inc dword ptr [rbp + 4*rcx - 368]
	add rax, 3
	cmp rax, r13
	jne .L5f3d4
	jmp .L5f3f3
.L5f3e9:
	movabs rdi, 1152921504606846975
.L5f3f3:
	mov qword ptr [rbp - 80], r9
	movaps xmmword ptr [rbp - 112], xmm1
	mov qword ptr [rbp - 96], 0
	xor esi, esi
	xor r12d, r12d
	xor r8d, r8d
	xor r14d, r14d
.L5f40e:
	mov byte ptr [rbp + r14 - 292], 0
	mov r9d, dword ptr [rbp + 4*r14 - 368]
	test r9, r9
	je .L5f634
	mov r13, r12
	sub r13, rsi
	shr r13, 4
	mov r15, qword ptr [rbp - 104]
	mov rax, qword ptr [rbp - 96]
	cmp r15, rax
	jae .L5f44f
	mov qword ptr [r15], r9
	mov dword ptr [r15 + 8], r13d
	add r15, 16
	jmp .L5f528
.L5f44f:
	mov rcx, qword ptr [rbp - 112]
	sub r15, rcx
	sar r15, 4
	lea rdx, [r15 + 1]
	cmp rdx, rdi
	ja .L604c7
	mov qword ptr [rbp - 64], r8
	mov qword ptr [rbp - 48], rsi
	sub rax, rcx
	mov rsi, rax
	sar rsi, 3
	cmp rsi, rdx
	cmovbe rsi, rdx
	movabs rcx, 9223372036854775792
	cmp rax, rcx
	cmovae rsi, rdi
	test rsi, rsi
	je .L5f4a9
	lea rdi, [rbp - 96]
	mov qword ptr [rbp - 56], r9
	call allocate_vector_of_16
	mov r9, qword ptr [rbp - 56]
	jmp .L5f4ad
.L5f4a9:
	xor eax, eax
	xor edx, edx
.L5f4ad:
	shl r15, 4
	lea rcx, [rax + r15]
	mov qword ptr [rax + r15], r9
	mov dword ptr [rax + r15 + 8], r13d
	mov rsi, qword ptr [rbp - 112]
	mov rdi, qword ptr [rbp - 104]
	cmp rdi, rsi
	je .L5f4ef
.L5f4cb:
	mov r8d, dword ptr [rdi - 8]
	mov dword ptr [rcx - 8], r8d
	mov r8, qword ptr [rdi - 16]
	mov qword ptr [rcx - 16], r8
	add rcx, -16
	lea r8, [rdi - 16]
	mov rdi, r8
	cmp r8, rsi
	jne .L5f4cb
	mov rdi, qword ptr [rbp - 112]
.L5f4ef:
	shl rdx, 4
	add rdx, rax
	add r15, rax
	add r15, 16
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], r15
	mov qword ptr [rbp - 96], rdx
	test rdi, rdi
	je .L5f513
	call operator_delete
.L5f513:
	movabs rdi, 1152921504606846975
	xorps xmm1, xmm1
	mov rsi, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 64]
.L5f528:
	mov qword ptr [rbp - 104], r15
	mov r13d, dword ptr [rbp + 4*r14 - 368]
	cmp r12, r8
	jae .L5f554
	mov qword ptr [r12], r13
	mov dword ptr [r12 + 8], 4294967295
	mov dword ptr [r12 + 12], r14d
	add r12, 16
	jmp .L5f634
.L5f554:
	mov r15, r12
	sub r15, rsi
	sar r15, 4
	lea rax, [r15 + 1]
	cmp rax, rdi
	ja .L604d0
	sub r8, rsi
	mov rcx, r8
	sar rcx, 3
	cmp rcx, rax
	cmovbe rcx, rax
	movabs rax, 9223372036854775792
	cmp r8, rax
	mov r8, rcx
	cmovae r8, rdi
	test r8, r8
	je .L5f5bf
	cmp r8, rdi
	ja .L604ac
	mov rdi, r8
	shl rdi, 4
	mov qword ptr [rbp - 48], rsi
	mov qword ptr [rbp - 64], r8
	call operator_new
	mov r8, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 48]
	xorps xmm1, xmm1
	jmp .L5f5c1
.L5f5bf:
	xor eax, eax
.L5f5c1:
	shl r15, 4
	lea rcx, [rax + r15]
	mov qword ptr [rax + r15], r13
	mov dword ptr [rax + r15 + 8], 4294967295
	mov dword ptr [rax + r15 + 12], r14d
	cmp r12, rsi
	je .L5f5fc
.L5f5e0:
	movups xmm0, xmmword ptr [r12 - 16]
	add r12, -16
	movups xmmword ptr [rcx - 16], xmm0
	add rcx, -16
	cmp r12, rsi
	jne .L5f5e0
	mov rdi, rsi
	jmp .L5f5ff
.L5f5fc:
	mov rdi, r12
.L5f5ff:
	mov rsi, rcx
	shl r8, 4
	add r8, rax
	lea r12, [rax + r15]
	add r12, 16
	test rdi, rdi
	je .L5f62a
	mov r15, rsi
	mov r13, r8
	call operator_delete
	mov r8, r13
	mov rsi, r15
	xorps xmm1, xmm1
.L5f62a:
	movabs rdi, 1152921504606846975
.L5f634:
	inc r14
	cmp r14, 19
	jne .L5f40e
	mov r14, qword ptr [rbp - 112]
	mov rax, qword ptr [rbp - 104]
	cmp r14, rax
	je .L5f67b
	mov rcx, rax
	sub rcx, r14
	cmp rcx, 16
	mov qword ptr [rbp - 48], rsi
	jne .L5f684
	movsxd rax, dword ptr [rsi + 12]
	mov byte ptr [rbp + rax - 292], 1
	lea rdi, [rbp - 368]
	call build_length_code_huffman_codes
	jmp .L5fef7
.L5f67b:
	mov qword ptr [rbp - 48], rsi
	jmp .L5fef7
.L5f684:
	mov qword ptr [rbp - 64], r8
	sar rcx, 4
	cmp rcx, 2
	jl .L5f7cd
	lea rsi, [rcx - 2]
	shr rsi
	mov qword ptr [rbp - 56], rsi
.L5f6a1:
	cmp qword ptr [rbp - 56], rsi
	jb .L5f74a
	lea r8, [rsi + rsi]
	movabs rdx, 2305843009213693951
	lea rdi, [rdx - 1]
	and r8, rdi
	lea r9, [r8 + 1]
	mov r10, r9
	shl r10, 4
	lea rdi, [r14 + r10]
	add r8, 2
	cmp r8, rcx
	jge .L5f6f7
	mov r11, qword ptr [rdi]
	mov r15, qword ptr [rdi + 16]
	cmp r15, r11
	jae .L5f6ea
.L5f6e4:
	add rdi, 16
	jmp .L5f6fa
.L5f6ea:
	ja .L5f6f7
	mov r11d, dword ptr [rdi + 24]
	cmp r11d, dword ptr [r14 + r10 + 8]
	jl .L5f6e4
.L5f6f7:
	mov r8, r9
.L5f6fa:
	mov r10, rsi
	shl r10, 4
	lea r11, [r14 + r10]
	mov r9, qword ptr [r11]
	mov r15, qword ptr [rdi]
	cmp r9, r15
	jb .L5f74a
	jbe .L5f71f
	mov edx, dword ptr [r11 + 8]
	mov dword ptr [rbp - 84], edx
	mov r13d, dword ptr [rdi + 8]
	jmp .L5f730
.L5f71f:
	mov edx, dword ptr [r14 + r10 + 8]
	mov r13d, dword ptr [rdi + 8]
	mov dword ptr [rbp - 84], edx
	cmp edx, r13d
	jl .L5f74a
.L5f730:
	mov qword ptr [r11], r15
	mov dword ptr [r11 + 8], r13d
	cmp qword ptr [rbp - 56], r8
	jge .L5f75c
.L5f73d:
	mov r11, rdi
.L5f740:
	mov qword ptr [r11], r9
	mov edx, dword ptr [rbp - 84]
	mov dword ptr [r11 + 8], edx
.L5f74a:
	lea rdx, [rsi - 1]
	test rsi, rsi
	mov rsi, rdx
	jg .L5f6a1
	jmp .L5f7cd
.L5f75c:
	lea r15, [2*r8 + 1]
	mov r13, r15
	shl r13, 4
	lea r11, [r14 + r13]
	lea r8, [2*r8 + 2]
	cmp r8, rcx
	jge .L5f79b
	mov r10, qword ptr [r11]
	mov rdx, qword ptr [r11 + 16]
	cmp rdx, r10
	jae .L5f78e
.L5f788:
	add r11, 16
	jmp .L5f79e
.L5f78e:
	ja .L5f79b
	mov edx, dword ptr [r11 + 24]
	cmp edx, dword ptr [r14 + r13 + 8]
	jl .L5f788
.L5f79b:
	mov r8, r15
.L5f79e:
	mov r15, qword ptr [r11]
	cmp r9, r15
	jb .L5f73d
	jbe .L5f7ae
	mov r13d, dword ptr [r11 + 8]
	jmp .L5f7b8
.L5f7ae:
	mov r13d, dword ptr [r11 + 8]
	cmp dword ptr [rbp - 84], r13d
	jl .L5f73d
.L5f7b8:
	mov qword ptr [rdi], r15
	mov dword ptr [rdi + 8], r13d
	mov rdi, r11
	cmp qword ptr [rbp - 56], r8
	jge .L5f75c
	jmp .L5f740
.L5f7cd:
	cmp rcx, 2
	jb .L5fbdd
.L5f7d7:
	cmp rcx, 2
	jl .L5f897
	mov rdi, qword ptr [r14]
	mov edx, dword ptr [r14 + 8]
	mov dword ptr [rbp - 56], edx
	lea r8, [rcx - 2]
	shr r8
	mov rsi, r14
	xor r9d, r9d
.L5f7f8:
	mov r10, rsi
	lea r15, [r9 + 1]
	shl r15, 4
	add rsi, r15
	lea r11, [2*r9 + 1]
	lea r9, [2*r9 + 2]
	cmp r9, rcx
	jge .L5f839
	mov r13, qword ptr [rsi]
	mov rdx, qword ptr [rsi + 16]
	cmp rdx, r13
	jae .L5f82d
.L5f827:
	add rsi, 16
	jmp .L5f83c
.L5f82d:
	ja .L5f839
	mov edx, dword ptr [rsi + 24]
	cmp edx, dword ptr [r10 + r15 + 8]
	jl .L5f827
.L5f839:
	mov r9, r11
.L5f83c:
	mov rdx, qword ptr [rsi]
	mov qword ptr [r10], rdx
	mov edx, dword ptr [rsi + 8]
	mov dword ptr [r10 + 8], edx
	cmp r9, r8
	jle .L5f7f8
	lea rcx, [rax - 16]
	cmp rsi, rcx
	je .L5f88e
	mov rcx, qword ptr [rax - 16]
	mov qword ptr [rsi], rcx
	mov ecx, dword ptr [rax - 8]
	mov dword ptr [rsi + 8], ecx
	add rsi, 16
	mov qword ptr [rax - 16], rdi
	mov ecx, dword ptr [rbp - 56]
	mov dword ptr [rax - 8], ecx
	mov rdx, rsi
	sub rdx, r14
	sar rdx, 4
	mov rdi, r14
	call push_heap_length_nodes
	mov r14, qword ptr [rbp - 112]
	mov rax, qword ptr [rbp - 104]
	jmp .L5f897
.L5f88e:
	mov qword ptr [rsi], rdi
	mov ecx, dword ptr [rbp - 56]
	mov dword ptr [rsi + 8], ecx
.L5f897:
	movabs rdi, 1152921504606846975
	lea rcx, [rax - 16]
	mov edx, dword ptr [rax - 8]
	mov qword ptr [rbp - 104], rcx
	mov r8, rcx
	sub r8, r14
	sar r8, 4
	cmp r8, 2
	jl .L5f97a
	mov dword ptr [rbp - 56], edx
	mov rdx, qword ptr [r14]
	mov qword ptr [rbp - 416], rdx
	mov edx, dword ptr [r14 + 8]
	mov dword ptr [rbp - 84], edx
	lea r9, [r8 - 2]
	shr r9
	mov rsi, r14
	xor r10d, r10d
.L5f8e1:
	mov r11, rsi
	lea r13, [r10 + 1]
	shl r13, 4
	add rsi, r13
	lea r15, [2*r10 + 1]
	lea r10, [2*r10 + 2]
	cmp r10, r8
	jge .L5f922
	mov rdx, qword ptr [rsi]
	mov rdi, qword ptr [rsi + 16]
	cmp rdi, rdx
	jae .L5f916
.L5f910:
	add rsi, 16
	jmp .L5f925
.L5f916:
	ja .L5f922
	mov edx, dword ptr [rsi + 24]
	cmp edx, dword ptr [r11 + r13 + 8]
	jl .L5f910
.L5f922:
	mov r10, r15
.L5f925:
	mov rdx, qword ptr [rsi]
	mov qword ptr [r11], rdx
	mov edx, dword ptr [rsi + 8]
	mov dword ptr [r11 + 8], edx
	cmp r10, r9
	jle .L5f8e1
	lea rdx, [rax - 32]
	cmp rsi, rdx
	je .L5f980
	mov rcx, qword ptr [rax - 32]
	mov qword ptr [rsi], rcx
	mov ecx, dword ptr [rax - 24]
	mov dword ptr [rsi + 8], ecx
	add rsi, 16
	mov rcx, qword ptr [rbp - 416]
	mov qword ptr [rax - 32], rcx
	mov ecx, dword ptr [rbp - 84]
	mov dword ptr [rax - 24], ecx
	mov rdx, rsi
	sub rdx, r14
	sar rdx, 4
	mov rdi, r14
	call push_heap_length_nodes
	mov rcx, qword ptr [rbp - 104]
	jmp .L5f990
.L5f97a:
	mov r8, qword ptr [rbp - 64]
	jmp .L5f9a1
.L5f980:
	mov rax, qword ptr [rbp - 416]
	mov qword ptr [rsi], rax
	mov eax, dword ptr [rbp - 84]
	mov dword ptr [rsi + 8], eax
.L5f990:
	movabs rdi, 1152921504606846975
	mov r8, qword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 56]
.L5f9a1:
	movsxd rax, edx
	movsxd r9, dword ptr [rcx - 8]
	add rcx, -16
	mov qword ptr [rbp - 104], rcx
	shl rax, 4
	mov rcx, r9
	shl rcx, 4
	mov rsi, qword ptr [rbp - 48]
	mov r15, qword ptr [rsi + rcx]
	add r15, qword ptr [rsi + rax]
	cmp r12, r8
	jae .L5f9e3
	mov qword ptr [r12], r15
	mov dword ptr [r12 + 8], edx
	mov dword ptr [r12 + 12], r9d
	add r12, 16
	jmp .L5fab9
.L5f9e3:
	mov r13, r12
	sub r13, rsi
	sar r13, 4
	lea rax, [r13 + 1]
	cmp rax, rdi
	ja .L604d0
	sub r8, rsi
	mov rcx, r8
	sar rcx, 3
	cmp rcx, rax
	cmovbe rcx, rax
	movabs rax, 9223372036854775792
	cmp r8, rax
	mov r8, rcx
	cmovae r8, rdi
	test r8, r8
	je .L5fa55
	mov qword ptr [rbp - 56], r9
	cmp r8, rdi
	ja .L604ac
	mov r14d, edx
	mov rdi, r8
	shl rdi, 4
	mov qword ptr [rbp - 64], r8
	call operator_new
	mov r8, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 48]
	mov edx, r14d
	mov r9, qword ptr [rbp - 56]
	jmp .L5fa57
.L5fa55:
	xor eax, eax
.L5fa57:
	shl r13, 4
	lea r14, [rax + r13]
	shl r8, 4
	add r8, rax
	add r13, rax
	add r13, 16
	mov qword ptr [r13 - 16], r15
	mov dword ptr [r13 - 8], edx
	mov dword ptr [r13 - 4], r9d
	cmp r12, rsi
	je .L5fa9b
.L5fa7e:
	movups xmm0, xmmword ptr [r12 - 16]
	add r12, -16
	movups xmmword ptr [r14 - 16], xmm0
	add r14, -16
	cmp r12, rsi
	jne .L5fa7e
	test rsi, rsi
	je .L5faa9
.L5fa9b:
	mov rdi, rsi
	mov r15, r8
	call operator_delete
	mov r8, r15
.L5faa9:
	mov rsi, r14
	mov r12, r13
	movabs rdi, 1152921504606846975
.L5fab9:
	mov r15, r12
	sub r15, rsi
	shr r15, 4
	dec r15d
	mov r13, qword ptr [r12 - 16]
	mov r14, qword ptr [rbp - 104]
	mov rax, qword ptr [rbp - 96]
	cmp r14, rax
	mov qword ptr [rbp - 48], rsi
	mov qword ptr [rbp - 64], r8
	jae .L5faf0
	mov qword ptr [r14], r13
	mov dword ptr [r14 + 8], r15d
	add r14, 16
	jmp .L5fba4
.L5faf0:
	mov rcx, qword ptr [rbp - 112]
	sub r14, rcx
	sar r14, 4
	lea rdx, [r14 + 1]
	cmp rdx, rdi
	ja .L604c7
	sub rax, rcx
	mov rsi, rax
	sar rsi, 3
	cmp rsi, rdx
	cmovbe rsi, rdx
	movabs rcx, 9223372036854775792
	cmp rax, rcx
	cmovae rsi, rdi
	test rsi, rsi
	je .L5fb3a
	lea rdi, [rbp - 96]
	call allocate_vector_of_16
	jmp .L5fb3e
.L5fb3a:
	xor eax, eax
	xor edx, edx
.L5fb3e:
	shl r14, 4
	lea rcx, [rax + r14]
	mov qword ptr [rax + r14], r13
	mov dword ptr [rax + r14 + 8], r15d
	mov rsi, qword ptr [rbp - 112]
	mov rdi, qword ptr [rbp - 104]
	cmp rdi, rsi
	je .L5fb80
.L5fb5c:
	mov r8d, dword ptr [rdi - 8]
	mov dword ptr [rcx - 8], r8d
	mov r8, qword ptr [rdi - 16]
	mov qword ptr [rcx - 16], r8
	add rcx, -16
	lea r8, [rdi - 16]
	mov rdi, r8
	cmp r8, rsi
	jne .L5fb5c
	mov rdi, qword ptr [rbp - 112]
.L5fb80:
	shl rdx, 4
	add rdx, rax
	add r14, rax
	add r14, 16
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], r14
	mov qword ptr [rbp - 96], rdx
	test rdi, rdi
	je .L5fba4
	call operator_delete
.L5fba4:
	mov qword ptr [rbp - 104], r14
	mov rdi, qword ptr [rbp - 112]
	mov rdx, r14
	sub rdx, rdi
	sar rdx, 4
	mov rsi, r14
	call push_heap_length_nodes
	mov r14, qword ptr [rbp - 112]
	mov rax, qword ptr [rbp - 104]
	mov rcx, rax
	sub rcx, r14
	sar rcx, 4
	cmp rcx, 1
	xorps xmm1, xmm1
	ja .L5f7d7
.L5fbdd:
	mov r14, r12
	movaps xmmword ptr [rbp - 144], xmm1
	mov qword ptr [rbp - 128], 0
	sub r14, qword ptr [rbp - 48]
	je .L5fc9d
	sar r14, 4
	lea rdi, [rbp - 144]
	mov rsi, r14
	call initialize_byte_vector
	mov rdi, qword ptr [rbp - 136]
	lea r15, [rdi + r14]
	xor esi, esi
	mov rdx, r14
	call memset
	mov qword ptr [rbp - 136], r15
	mov edi, 32
	call operator_new
	mov r13, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	movups xmmword ptr [rax + 16], xmm0
	add r12, -8
	movabs rdi, 2305843009213693951
	mov esi, 7
.L5fc52:
	cmp dword ptr [r12], 0
	mov rcx, qword ptr [rbp - 144]
	mov al, byte ptr [rcx + r14 - 1]
	js .L5fc7f
	inc al
	movsxd rdx, dword ptr [r12 + 4]
	mov byte ptr [rcx + rdx], al
	movsxd rcx, dword ptr [r12]
	mov rdx, qword ptr [rbp - 144]
	mov byte ptr [rdx + rcx], al
	jmp .L5fc8f
.L5fc7f:
	movzx eax, al
	cmp al, 7
	cmovae eax, esi
	movzx eax, al
	inc dword ptr [r13 + 4*rax]
.L5fc8f:
	dec r14
	add r12, -16
	test r14, r14
	jne .L5fc52
	jmp .L5fcbe
.L5fc9d:
	mov edi, 32
	call operator_new
	mov r13, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	movups xmmword ptr [rax + 16], xmm0
	movabs rdi, 2305843009213693951
.L5fcbe:
	mov edx, 1
	xor eax, eax
.L5fcc5:
	movsxd rsi, dword ptr [r13 + 4*rdx]
	mov ecx, edx
	xor cl, 7
	shl rsi, cl
	add rax, rsi
	inc rdx
	cmp rdx, 8
	jne .L5fcc5
	cmp rax, 129
	jb .L5fd0f
	lea rcx, [r13 + 32]
.L5fcea:
	dec dword ptr [r13 + 28]
	mov rdx, rcx
.L5fcf1:
	mov esi, dword ptr [rdx - 8]
	add rdx, -4
	test esi, esi
	je .L5fcf1
	dec esi
	mov dword ptr [rdx - 4], esi
	add dword ptr [rdx], 2
	dec rax
	cmp rax, 128
	ja .L5fcea
.L5fd0f:
	movaps xmmword ptr [rbp - 208], xmm0
	mov qword ptr [rbp - 192], 0
	xor r12d, r12d
	xor r14d, r14d
.L5fd27:
	mov r15d, dword ptr [rbp + 4*r14 - 368]
	test r15, r15
	je .L5fe30
	mov rax, qword ptr [rbp - 192]
	cmp r12, rax
	jae .L5fd5b
	mov rax, r14
	shl rax, 32
	or rax, r15
	mov qword ptr [r12], rax
	add r12, 8
	jmp .L5fe29
.L5fd5b:
	mov rdx, qword ptr [rbp - 208]
	sub r12, rdx
	sar r12, 3
	lea rcx, [r12 + 1]
	cmp rcx, rdi
	ja .L604e1
	sub rax, rdx
	movabs rdx, 9223372036854775792
	add rdx, 8
	mov rsi, rax
	sar rsi, 2
	cmp rsi, rcx
	cmovbe rsi, rcx
	cmp rax, rdx
	cmovae rsi, rdi
	test rsi, rsi
	je .L5fdb0
	lea rdi, [rbp - 192]
	call allocate_vector_of_8
	jmp .L5fdb4
.L5fdb0:
	xor eax, eax
	xor edx, edx
.L5fdb4:
	lea rcx, [rax + 8*r12]
	mov rsi, r14
	shl rsi, 32
	or rsi, r15
	mov qword ptr [rcx], rsi
	mov rsi, qword ptr [rbp - 208]
	mov rdi, qword ptr [rbp - 200]
	cmp rdi, rsi
	je .L5fdf4
.L5fdd8:
	mov r8, qword ptr [rdi - 8]
	add rdi, -8
	mov qword ptr [rcx - 8], r8
	add rcx, -8
	cmp rdi, rsi
	jne .L5fdd8
	mov rdi, qword ptr [rbp - 208]
.L5fdf4:
	lea rdx, [rax + 8*rdx]
	lea r12, [rax + 8*r12]
	add r12, 8
	mov qword ptr [rbp - 208], rcx
	mov qword ptr [rbp - 200], r12
	mov qword ptr [rbp - 192], rdx
	test rdi, rdi
	je .L5fe1f
	call operator_delete
.L5fe1f:
	movabs rdi, 2305843009213693951
.L5fe29:
	mov qword ptr [rbp - 200], r12
.L5fe30:
	inc r14
	cmp r14, 19
	jne .L5fd27
	mov rdi, qword ptr [rbp - 208]
	mov rax, r12
	sub rax, rdi
	sar rax, 3
	bsr rcx, rax
	xor ecx, 63
	add ecx, ecx
	xor rcx, 126
	cmp r12, rdi
	mov eax, 0
	cmove rcx, rax
	mov rsi, r12
	lea rdx, [rbp - 165]
	mov r8d, 1
	call sort_pairs_introsort
	mov eax, 7
	mov r14, qword ptr [rbp - 208]
	xor ecx, ecx
.L5fe8a:
	mov edx, dword ptr [r13 + 4*rax]
	test edx, edx
	jle .L5fea6
.L5fe93:
	movsxd rsi, dword ptr [r14 + 8*rcx + 4]
	inc rcx
	mov byte ptr [rbp + rsi - 292], al
	dec edx
	jne .L5fe93
.L5fea6:
	lea rdx, [rax - 1]
	cmp rax, 1
	mov rax, rdx
	ja .L5fe8a
	lea rdi, [rbp - 368]
	call build_length_code_huffman_codes
	test r14, r14
	je .L5fed3
	mov qword ptr [rbp - 200], r14
	mov rdi, r14
	call operator_delete
.L5fed3:
	mov rdi, r13
	call operator_delete
	mov rdi, qword ptr [rbp - 144]
	test rdi, rdi
	je .L5fef3
	mov qword ptr [rbp - 136], rdi
	call operator_delete
.L5fef3:
	mov r14, qword ptr [rbp - 112]
.L5fef7:
	lea r12, [rip + textures_data_19e320]
	test r14, r14
	je .L5ff16
	mov qword ptr [rbp - 104], r14
	mov rdi, r14
	call operator_delete
	lea r12, [rip + textures_data_19e320]
.L5ff16:
	mov rdi, qword ptr [rbp - 48]
	test rdi, rdi
	je .L5ff2b
	call operator_delete
	lea r12, [rip + textures_data_19e320]
.L5ff2b:
	mov eax, 19
	mov r14d, 20
.L5ff36:
	cmp rax, 5
	jb .L5ff54
	movzx ecx, byte ptr [rax + r12 - 1]
	dec rax
	dec r14d
	cmp byte ptr [rbp + rcx - 292], 0
	je .L5ff36
	jmp .L5ff5a
.L5ff54:
	mov r14d, 4
.L5ff5a:
	xor esi, esi
	mov rax, qword ptr [rbp - 160]
	cmp rax, qword ptr [rbp - 176]
	setae sil
	lea r13, [rbp - 440]
	mov rdi, r13
	mov edx, 1
	call write_deflate_bits
	mov rdi, r13
	mov esi, 2
	mov edx, 2
	call write_deflate_bits
	mov esi, dword ptr [rbp - 408]
	add esi, 4294967039
	mov rdi, r13
	mov edx, 5
	call write_deflate_bits
	mov esi, dword ptr [rbp - 404]
	dec esi
	mov rdi, r13
	mov edx, 5
	call write_deflate_bits
	lea esi, [r14 - 4]
	mov rdi, r13
	mov edx, 4
	call write_deflate_bits
	test r14d, r14d
	jle .L60000
	mov r14d, r14d
	xor r15d, r15d
.L5ffde:
	movzx eax, byte ptr [r15 + r12]
	movzx esi, byte ptr [rbp + rax - 292]
	mov rdi, r13
	mov edx, 3
	call write_deflate_bits
	inc r15
	cmp r14, r15
	jne .L5ffde
.L60000:
	mov rax, qword ptr [rbp - 80]
	mov r14, rax
	cmp rax, rbx
	je .L60043
.L6000c:
	movzx eax, byte ptr [r14]
	movzx esi, word ptr [rbp + 2*rax - 272]
	movzx edx, byte ptr [rbp + rax - 292]
	mov rdi, r13
	call write_deflate_bits
	movzx esi, byte ptr [r14 + 1]
	movzx edx, byte ptr [r14 + 2]
	mov rdi, r13
	call write_deflate_bits
	add r14, 3
	cmp r14, rbx
	jne .L6000c
.L60043:
	mov r8, qword ptr [rbp - 72]
	mov r12, qword ptr [r8]
	mov rax, qword ptr [r8 + 8]
	mov qword ptr [rbp - 48], rax
	cmp r12, rax
	mov rbx, qword ptr [rbp - 160]
	je .L6020d
.L60062:
	mov eax, dword ptr [r12]
	cmp rax, 255
	ja .L60087
	movzx r15d, word ptr [r8 + 2*rax + 1454]
	lea r14, [r8 + rax]
	add r14, 1168
	jmp .L601ec
.L60087:
	mov qword ptr [rbp - 64], r12
	mov ebx, eax
	shr ebx, 16
	mov ecx, 29
	lea r12, [rip + textures_data_19e2a0]
.L6009c:
	mov rdx, r12
	mov rsi, rcx
	shr rsi
	mov rdi, rsi
	not rdi
	add rdi, rcx
	and rcx, -2
	add r12, rcx
	add r12, 2
	movzx ecx, word ptr [r12 - 2]
	cmp ebx, ecx
	cmovb r12, rdx
	cmovb rdi, rsi
	mov rcx, rdi
	test rdi, rdi
	jne .L6009c
	movzx r15d, ax
	mov eax, 30
	lea r14, [rip + textures_data_19e2e0]
.L600e1:
	mov rcx, r14
	mov rdx, rax
	shr rdx
	mov rsi, rdx
	not rsi
	add rsi, rax
	and rax, -2
	add r14, rax
	add r14, 2
	movzx eax, word ptr [r14 - 2]
	cmp r15d, eax
	cmovb r14, rcx
	cmovb rsi, rdx
	mov rax, rsi
	test rsi, rsi
	jne .L600e1
	lea rax, [rip + textures_data_19e2a0]
	sub r12, rax
	lea rax, [rip + textures_data_19e2e0]
	sub r14, rax
	shl r12, 31
	movabs rax, 1099511627776
	add rax, r12
	sar rax, 32
	movzx esi, word ptr [r8 + 2*rax + 1454]
	movzx edx, byte ptr [r8 + rax + 1168]
	lea r13, [rbp - 440]
	mov rdi, r13
	call write_deflate_bits
	movabs rax, -4294967296
	add r12, rax
	sar r12, 32
	lea rax, [rip + textures_data_19e2a0]
	movzx eax, word ptr [rax + 2*r12]
	sub ebx, eax
	lea rax, [rip + textures_data_19e340]
	movzx edx, byte ptr [r12 + rax]
	mov rdi, r13
	mov esi, ebx
	call write_deflate_bits
	shl r14, 31
	movabs rax, -4294967296
	add r14, rax
	sar r14, 32
	mov rax, qword ptr [rbp - 72]
	movzx esi, word ptr [rax + 2*r14 + 2178]
	movzx edx, byte ptr [rax + r14 + 2148]
	mov rdi, r13
	call write_deflate_bits
	lea rax, [rip + textures_data_19e2e0]
	movzx eax, word ptr [rax + 2*r14]
	sub r15d, eax
	lea rax, [rip + textures_data_19e360]
	add r14, rax
	mov rbx, qword ptr [rbp - 160]
	mov r12, qword ptr [rbp - 64]
.L601ec:
	movzx edx, byte ptr [r14]
	mov rdi, r13
	mov esi, r15d
	call write_deflate_bits
	add r12, 4
	cmp r12, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 72]
	jne .L60062
.L6020d:
	movzx esi, word ptr [r8 + 1966]
	movzx edx, byte ptr [r8 + 1424]
	mov rdi, r13
	call write_deflate_bits
	mov rdi, qword ptr [rbp - 80]
	test rdi, rdi
	mov r14, qword ptr [rbp - 176]
	je .L6023a
	call operator_delete
.L6023a:
	mov rdi, qword ptr [rbp - 400]
	test rdi, rdi
	je .L60252
	mov qword ptr [rbp - 392], rdi
	call operator_delete
.L60252:
	mov rax, qword ptr [rbp - 72]
	mov rdi, qword ptr [rax]
	test rdi, rdi
	je .L6026b
	mov qword ptr [rax + 8], rdi
	call operator_delete
	mov rax, qword ptr [rbp - 72]
.L6026b:
	mov rdi, rax
	call operator_delete
	cmp byte ptr [rbp - 164], 0
	jne .L5d116
	cmp dword ptr [rbp - 424], 0
	je .L60370
	mov rbx, qword ptr [rbp - 440]
	mov sil, byte ptr [rbp - 432]
	mov r14, qword ptr [rbx + 8]
	mov rax, qword ptr [rbx + 16]
	cmp r14, rax
	jae .L602b6
	mov byte ptr [r14], sil
	inc r14
	mov r12, r14
	jmp .L60365
.L602b6:
	mov r15, qword ptr [rbx]
	mov r13, r14
	sub r13, r15
	mov rcx, r13
	inc rcx
	js .L604ed
	sub rax, r15
	lea rdx, [rax + rax]
	cmp rdx, rcx
	cmova rcx, rdx
	movabs rdi, 9223372036854775792
	add rdi, 15
	movabs rdx, 4611686018427387903
	cmp rax, rdx
	cmovb rdi, rcx
	test rdi, rdi
	je .L60312
	mov qword ptr [rbp - 48], rdi
	mov r12d, esi
	call operator_new
	mov esi, r12d
	mov rdi, qword ptr [rbp - 48]
	jmp .L60314
.L60312:
	xor eax, eax
.L60314:
	add rdi, rax
	lea r12, [rax + r13]
	inc r12
	mov byte ptr [r12 - 1], sil
	cmp r14, r15
	je .L6034a
	mov rcx, r15
	not rcx
	add rcx, rax
	add rcx, r14
.L60334:
	mov dl, byte ptr [r14 - 1]
	dec r14
	mov byte ptr [rcx], dl
	dec rcx
	cmp r14, r15
	jne .L60334
	mov r14, qword ptr [rbx]
	jmp .L6034d
.L6034a:
	add rax, r13
.L6034d:
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], r12
	mov qword ptr [rbx + 16], rdi
	test r14, r14
	je .L60365
	mov rdi, r14
	call operator_delete
.L60365:
	mov qword ptr [rbx + 8], r12
	mov r14, qword ptr [rbp - 176]
.L60370:
	test r14, r14
	je .L603e2
	mov ecx, 1
	xor esi, esi
	mov edx, 2147975281
	xor eax, eax
	mov r9, qword ptr [rbp - 152]
.L6038a:
	lea rdi, [rsi + 5552]
	cmp rdi, r14
	cmovae rdi, r14
	cmp rsi, rdi
	jae .L603b2
.L6039d:
	movzx r8d, byte ptr [r9 + rsi]
	add ecx, r8d
	add eax, ecx
	inc rsi
	cmp rdi, rsi
	jne .L6039d
	mov rsi, rdi
.L603b2:
	mov edi, ecx
	imul rdi, rdx
	shr rdi, 47
	imul edi, edi, 65521
	sub ecx, edi
	mov edi, eax
	imul rdi, rdx
	shr rdi, 47
	imul edi, edi, 65521
	sub eax, edi
	cmp rsi, r14
	jb .L6038a
	shl eax, 16
	or eax, ecx
	jmp .L603e7
.L603e2:
	mov eax, 1
.L603e7:
	bswap eax
	lea rcx, [rbp - 364]
	mov dword ptr [rcx - 4], eax
	lea rbx, [rbp - 464]
	mov rsi, qword ptr [rbx + 8]
	lea rdx, [rbp - 368]
	mov r8d, 4
	mov rdi, rbx
	call insert_range_into_vector
	xorps xmm0, xmm0
	mov rax, qword ptr [rbp - 216]
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	mov r14, qword ptr [rbx]
	mov rbx, qword ptr [rbx + 8]
	sub rbx, r14
	je .L6046a
	mov rdi, qword ptr [rbp - 216]
	mov rsi, rbx
	call initialize_byte_vector
	mov rax, qword ptr [rbp - 216]
	mov r15, qword ptr [rax + 8]
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	call memmove
	add r15, rbx
	mov rax, qword ptr [rbp - 216]
	mov qword ptr [rax + 8], r15
.L6046a:
	mov rdi, qword ptr [rbp - 224]
	call operator_delete
	mov rdi, qword ptr [rbp - 464]
	test rdi, rdi
	je .L6048e
	mov qword ptr [rbp - 456], rdi
	call operator_delete
.L6048e:
	mov rax, qword ptr [rbp - 216]
	add rsp, 424
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L604a7:
	call throw_code_length_vector_error
.L604ac:
	call throw_bad_array_new_length
.L604b1:
	lea rdi, [rbp - 368]
	call throw_vector_length_error
.L604bd:
	call push_heap_with_vector_name
.L604c2:
	call push_distance_tree_heap
.L604c7:
	lea rdi, [rbp - 112]
	call throw_vector_length_error
.L604d0:
	call push_code_length_heap
.L604d5:
	lea rdi, [rbp - 144]
	call throw_vector_length_error_8
.L604e1:
	lea rdi, [rbp - 208]
	call throw_vector_length_error_8
.L604ed:
	mov rdi, rbx
	call throw_vector_length_error_byte
	int3
	.size compress_png_image_data, . - compress_png_image_data
.endif

// Writes a PNG file with header, data and end chunks.
.ifndef FROM_C_encode_png_file
	.section .text.encode_png_file,"ax",@progbits
	.globl encode_png_file
	.type encode_png_file,@function
encode_png_file:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 16]
	sub rcx, rax
	sar rcx, 2
	cmp rcx, rsi
	jae .L6060b
	mov rbx, rdi
	mov rcx, rsi
	shr rcx, 62
	jne .L60610
	lea rdi, [rbx + 16]
	mov r14, qword ptr [rbx + 8]
	sub r14, rax
	call allocate_u32_array
	add r14, rax
	lea rax, [rax + 4*rdx]
	mov rdi, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	mov rdx, r14
	cmp rcx, rdi
	je .L605f2
	mov rdx, r14
.L605df:
	mov esi, dword ptr [rcx - 4]
	add rcx, -4
	mov dword ptr [rdx - 4], esi
	add rdx, -4
	cmp rcx, rdi
	jne .L605df
.L605f2:
	mov qword ptr [rbx], rdx
	mov qword ptr [rbx + 8], r14
	mov qword ptr [rbx + 16], rax
	test rdi, rdi
	je .L6060b
	pop rbx
	pop r14
	pop rbp
	jmp operator_delete
.L6060b:
	pop rbx
	pop r14
	pop rbp
	ret
.L60610:
	mov rdi, rbx
	call throw_vector_length_error_u32
	.globl inside_60618
inside_60618:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov qword ptr [rbp - 216], rsi
	mov qword ptr [rbp - 184], rdi
	mov dword ptr [rbp - 48], edx
	movsxd rbx, edx
	lea rax, [rbx + 2*rbx + 1]
	mov dword ptr [rbp - 44], ecx
	movsxd r13, ecx
	mov qword ptr [rbp - 208], rax
	imul r13, rax
	pxor xmm0, xmm0
	movdqa xmmword ptr [rbp - 112], xmm0
	mov qword ptr [rbp - 96], 0
	test r13, r13
	je .L60695
	lea r14, [rbp - 112]
	mov rdi, r14
	mov rsi, r13
	call initialize_byte_vector
	mov rdi, qword ptr [r14 + 8]
	lea r15, [rdi + r13]
	xor esi, esi
	mov rdx, r13
	call memset
	pxor xmm0, xmm0
	mov qword ptr [r14 + 8], r15
.L60695:
	lea r13, [rbx + 2*rbx]
	movdqa xmmword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 64], 0
	test ebx, ebx
	je .L60712
	shl rbx, 2
	lea r14, [rbx + 2*rbx]
	lea r15, [rbp - 80]
	mov rdi, r15
	mov rsi, r14
	call initialize_byte_vector
	mov rdi, qword ptr [r15 + 8]
	lea rbx, [rdi + r14]
	xor esi, esi
	mov rdx, r14
	call memset
	mov qword ptr [r15 + 8], rbx
	pxor xmm0, xmm0
	lea r14, [rbp - 176]
	movdqa xmmword ptr [r14], xmm0
	mov qword ptr [r14 + 16], 0
	mov rdi, r14
	mov rsi, r13
	call initialize_byte_vector
	mov rdi, qword ptr [r14 + 8]
	lea rbx, [rdi + r13]
	xor esi, esi
	mov rdx, r13
	call memset
	mov qword ptr [r14 + 8], rbx
	jmp .L60725
.L60712:
	movdqa xmmword ptr [rbp - 176], xmm0
	mov qword ptr [rbp - 160], 0
.L60725:
	cmp dword ptr [rbp - 44], 0
	jle .L60900
	mov rax, r13
	neg rax
	mov qword ptr [rbp - 192], rax
	cmp r13, 1
	mov r14, r13
	adc r14, 0
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 200], rax
	xor r15d, r15d
.L60754:
	mov rax, r13
	imul rax, r15
	add rax, qword ptr [rbp - 216]
	test r15, r15
	jne .L60770
	mov rcx, qword ptr [rbp - 176]
	jmp .L6077a
.L60770:
	mov rcx, qword ptr [rbp - 192]
	add rcx, rax
.L6077a:
	pxor xmm0, xmm0
	movdqa xmmword ptr [rbp - 128], xmm0
	movdqa xmmword ptr [rbp - 144], xmm0
	cmp dword ptr [rbp - 48], 0
	je .L60885
	xor edx, edx
.L60797:
	xor esi, esi
	mov edi, 0
	cmp rdx, 3
	jb .L607ae
	movzx esi, byte ptr [rax + rdx - 3]
	movzx edi, byte ptr [rcx + rdx - 3]
.L607ae:
	movzx r8d, byte ptr [rcx + rdx]
	lea r10d, [rsi + r8]
	mov r9d, r10d
	shr r9d
	sub r10d, edi
	mov r11d, r10d
	sub r11d, esi
	mov r12d, r11d
	neg r12d
	cmovs r12d, r11d
	mov r11d, r10d
	sub r11d, r8d
	mov ebx, r11d
	neg ebx
	cmovs ebx, r11d
	sub r10d, edi
	mov r11d, r10d
	neg r11d
	cmovs r11d, r10d
	cmp ebx, r11d
	cmovbe edi, r8d
	movzx r10d, byte ptr [rax + rdx]
	cmp r12d, r11d
	movd xmm0, esi
	cmova esi, edi
	cmp r12d, ebx
	cmova esi, edi
	movd xmm1, r10d
	punpcklbw xmm1, xmm1
	pshuflw xmm1, xmm1, 0
	pinsrb xmm0, r8d, 1
	pinsrb xmm0, r9d, 2
	pinsrb xmm0, esi, 3
	psubb xmm1, xmm0
	movd dword ptr [rbp - 232], xmm1
	mov rsi, rdx
	xor edi, edi
.L6083b:
	mov r8b, byte ptr [rbp + rdi - 232]
	mov r9, qword ptr [rbp - 80]
	mov byte ptr [r9 + rsi], r8b
	mov r9d, r8d
	sar r9b, 7
	xor r8b, r9b
	sub r8b, r9b
	movzx r8d, r8b
	add qword ptr [rbp + 8*rdi - 144], r8
	inc rdi
	add rsi, r13
	cmp rdi, 4
	jne .L6083b
	inc rdx
	cmp rdx, r14
	jne .L60797
	mov rax, qword ptr [rbp - 144]
	jmp .L60887
.L60885:
	xor eax, eax
.L60887:
	mov ecx, 8
	lea rsi, [rbp - 144]
.L60893:
	lea rdx, [rcx + rbp]
	add rdx, -144
	mov rdi, qword ptr [rdx]
	cmp rdi, rax
	cmovb rax, rdi
	cmovb rsi, rdx
	add rcx, 8
	cmp rcx, 32
	jne .L60893
	lea rax, [rbp - 144]
	sub rsi, rax
	sar rsi, 3
	mov rax, qword ptr [rbp - 208]
	imul rax, r15
	mov rcx, qword ptr [rbp - 112]
	lea edx, [rsi + 1]
	lea rdi, [rcx + rax]
	inc rdi
	mov byte ptr [rdi - 1], dl
	imul rsi, r13
	add rsi, qword ptr [rbp - 80]
	mov rdx, r13
	call memcpy_import
	inc r15
	cmp r15, qword ptr [rbp - 200]
	jne .L60754
.L60900:
	lea rbx, [rbp - 112]
	mov rsi, qword ptr [rbx]
	mov rdx, qword ptr [rbx + 8]
	sub rdx, rsi
	lea r12, [rbp - 144]
	mov rdi, r12
	call compress_png_image_data
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	call assign_bytes_to_vector
	mov edi, 8
	call operator_new
	mov rbx, qword ptr [rbp - 184]
	mov qword ptr [rbx], rax
	lea rcx, [rax + 8]
	mov qword ptr [rbx + 16], rcx
	movabs rdx, 727905341920923785
	mov qword ptr [rax], rdx
	mov qword ptr [rbx + 8], rcx
	mov rsi, qword ptr [r12 + 8]
	sub rsi, qword ptr [r12]
	add rsi, 64
	mov rdi, rbx
	call reserve_byte_vector
	lea rdx, [rbp - 232]
	mov byte ptr [rdx + 12], 0
	mov ecx, dword ptr [rbp - 48]
	bswap ecx
	mov eax, dword ptr [rbp - 44]
	bswap eax
	mov dword ptr [rdx], ecx
	mov dword ptr [rdx + 4], eax
	mov dword ptr [rdx + 8], 520
	lea rsi, [rip + aIhdr]
	mov ecx, 13
	mov rdi, rbx
	call append_png_chunk_checksum
	mov rdx, qword ptr [r12]
	mov rcx, qword ptr [r12 + 8]
	sub rcx, rdx
	lea rsi, [rip + aIdat]
	mov rdi, rbx
	call append_png_chunk_checksum
	lea rsi, [rip + aIend]
	mov rdi, rbx
	xor edx, edx
	xor ecx, ecx
	call append_png_chunk_checksum
	mov rdi, qword ptr [r12]
	test rdi, rdi
	je .L609e5
	mov qword ptr [rbp - 136], rdi
	call operator_delete
.L609e5:
	mov rdi, qword ptr [rbp - 176]
	test rdi, rdi
	je .L609fd
	mov qword ptr [rbp - 168], rdi
	call operator_delete
.L609fd:
	mov rdi, qword ptr [rbp - 80]
	test rdi, rdi
	je .L60a0f
	mov qword ptr [rbp - 72], rdi
	call operator_delete
.L60a0f:
	mov rdi, qword ptr [rbp - 112]
	test rdi, rdi
	je .L60a21
	mov qword ptr [rbp - 104], rdi
	call operator_delete
.L60a21:
	mov rax, rbx
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size encode_png_file, . - encode_png_file
.endif

// Computes the CRC-32 of a PNG chunk and appends it.
.ifndef FROM_C_append_png_chunk_checksum
	.section .text.append_png_chunk_checksum,"ax",@progbits
	.globl append_png_chunk_checksum
	.type append_png_chunk_checksum,@function
append_png_chunk_checksum:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1032
	mov r14, rcx
	mov r15, rdx
	mov r12, rsi
	mov rbx, rdi
	xor eax, eax
.L60a58:
	mov ecx, 8
	mov edx, eax
.L60a5f:
	mov esi, edx
	shr esi
	mov edi, esi
	xor edi, 3988292384
	test dl, 1
	mov edx, edi
	cmove edx, esi
	dec ecx
	jne .L60a5f
	mov dword ptr [rbp + 4*rax - 1072], edx
	inc rax
	cmp rax, 256
	jne .L60a58
	mov eax, r14d
	bswap eax
	lea rcx, [rbp - 44]
	mov dword ptr [rcx - 4], eax
	mov rsi, qword ptr [rbx + 8]
	lea rdx, [rbp - 48]
	mov r8d, 4
	mov rdi, rbx
	call insert_range_into_vector
	mov rsi, qword ptr [rbx + 8]
	mov r13, rsi
	sub r13, qword ptr [rbx]
	lea rcx, [r12 + 4]
	mov r8d, 4
	mov rdi, rbx
	mov rdx, r12
	call insert_range_into_vector
	mov rsi, qword ptr [rbx + 8]
	lea rcx, [r15 + r14]
	mov rdi, rbx
	mov rdx, r15
	mov r8, r14
	call insert_range_into_vector
	mov rcx, qword ptr [rbx]
	mov rsi, qword ptr [rbx + 8]
	mov rdx, rsi
	sub rdx, rcx
	xor eax, eax
	cmp r13, rdx
	jae .L60b19
	mov eax, 4294967295
.L60afa:
	mov dil, byte ptr [rcx + r13]
	xor dil, al
	movzx edi, dil
	shr eax, 8
	xor eax, dword ptr [rbp + 4*rdi - 1072]
	inc r13
	cmp r13, rdx
	jb .L60afa
	not eax
.L60b19:
	bswap eax
	lea rcx, [rbp - 40]
	mov dword ptr [rcx - 4], eax
	lea rdx, [rbp - 44]
	mov r8d, 4
	mov rdi, rbx
	call insert_range_into_vector
	add rsp, 1032
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size append_png_chunk_checksum, . - append_png_chunk_checksum
.endif

// Adds bits to the deflate bit buffer and writes out full bytes.
.ifndef FROM_C_write_deflate_bits
	.section .text.write_deflate_bits,"ax",@progbits
	.globl write_deflate_bits
	.type write_deflate_bits,@function
write_deflate_bits:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13d, esi
	mov ecx, dword ptr [rdi + 16]
	shl r13, cl
	or r13, qword ptr [rdi + 8]
	mov qword ptr [rdi + 8], r13
	add edx, ecx
	mov dword ptr [rdi + 16], edx
	cmp edx, 8
	jl .L60c67
	mov qword ptr [rbp - 56], rdi
.L60b7a:
	mov r14, qword ptr [rdi]
	mov r15, qword ptr [r14 + 8]
	mov rax, qword ptr [r14 + 16]
	cmp r15, rax
	jae .L60b98
	mov byte ptr [r15], r13b
	inc r15
	mov rbx, r15
	jmp .L60c45
.L60b98:
	mov qword ptr [rbp - 48], r14
	mov r14, qword ptr [r14]
	mov rbx, r15
	sub rbx, r14
	mov r12, rbx
	inc r12
	js .L60c76
	sub rax, r14
	lea rcx, [rax + rax]
	cmp rcx, r12
	cmova r12, rcx
	movabs rcx, 4611686018427387903
	cmp rax, rcx
	movabs rax, 9223372036854775807
	cmovae r12, rax
	test r12, r12
	je .L60be9
	mov rdi, r12
	call operator_new
	jmp .L60beb
.L60be9:
	xor eax, eax
.L60beb:
	mov byte ptr [rax + rbx], r13b
	cmp r15, r14
	je .L60c18
	lea rcx, [rax + rbx]
	dec rcx
.L60bfb:
	mov dl, byte ptr [r15 - 1]
	dec r15
	mov byte ptr [rcx], dl
	dec rcx
	cmp r15, r14
	jne .L60bfb
	mov r14, qword ptr [rbp - 48]
	mov r15, qword ptr [r14]
	mov rcx, rax
	jmp .L60c20
.L60c18:
	lea rcx, [rax + rbx]
	mov r14, qword ptr [rbp - 48]
.L60c20:
	add r12, rax
	add rbx, rax
	inc rbx
	mov qword ptr [r14], rcx
	mov qword ptr [r14 + 8], rbx
	mov qword ptr [r14 + 16], r12
	test r15, r15
	je .L60c41
	mov rdi, r15
	call operator_delete
.L60c41:
	mov rdi, qword ptr [rbp - 56]
.L60c45:
	mov qword ptr [r14 + 8], rbx
	mov r13, qword ptr [rdi + 8]
	shr r13, 8
	mov qword ptr [rdi + 8], r13
	mov eax, dword ptr [rdi + 16]
	lea ecx, [rax - 8]
	mov dword ptr [rdi + 16], ecx
	cmp eax, 15
	jg .L60b7a
.L60c67:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L60c76:
	mov rdi, qword ptr [rbp - 48]
	call throw_vector_length_error_byte
	int3
	.size write_deflate_bits, . - write_deflate_bits
.endif

// Assigns Huffman codes to the 286 literal symbols from their lengths.
.ifndef FROM_C_build_literal_huffman_codes
	.section .text.build_literal_huffman_codes,"ax",@progbits
	.globl build_literal_huffman_codes
	.type build_literal_huffman_codes,@function
build_literal_huffman_codes:
	push rbp
	mov rbp, rsp
	mov eax, 1
	xor edx, edx
	xor esi, esi
.L60c8d:
	xor r8d, r8d
.L60c90:
	movzx ecx, byte ptr [rdi + r8 + 1144]
	cmp eax, ecx
	jne .L60cc9
	xor r9d, r9d
	mov ecx, edx
	xor r10d, r10d
.L60ca5:
	xor r11d, r11d
	bt esi, r9d
	setb r11b
	shl r11d, cl
	or r10d, r11d
	inc r9d
	add ecx, -1
	jb .L60ca5
	mov word ptr [rdi + 2*r8 + 1430], r10w
	inc esi
.L60cc9:
	inc r8
	cmp r8, 286
	jne .L60c90
	inc eax
	add esi, esi
	inc edx
	cmp eax, 16
	jne .L60c8d
	pop rbp
	ret
	.size build_literal_huffman_codes, . - build_literal_huffman_codes
.endif

// Assigns Huffman codes to the 30 distance symbols from their lengths.
.ifndef FROM_C_build_distance_huffman_codes
	.section .text.build_distance_huffman_codes,"ax",@progbits
	.globl build_distance_huffman_codes
	.type build_distance_huffman_codes,@function
build_distance_huffman_codes:
	push rbp
	mov rbp, rsp
	mov eax, 1
	xor edx, edx
	xor esi, esi
.L61b8f:
	xor r8d, r8d
.L61b92:
	movzx ecx, byte ptr [rdi + r8 + 120]
	cmp eax, ecx
	jne .L61bc8
	xor r9d, r9d
	mov ecx, edx
	xor r10d, r10d
.L61ba4:
	xor r11d, r11d
	bt esi, r9d
	setb r11b
	shl r11d, cl
	or r10d, r11d
	inc r9d
	add ecx, -1
	jb .L61ba4
	mov word ptr [rdi + 2*r8 + 150], r10w
	inc esi
.L61bc8:
	inc r8
	cmp r8, 30
	jne .L61b92
	inc eax
	add esi, esi
	inc edx
	cmp eax, 16
	jne .L61b8f
	pop rbp
	ret
	.size build_distance_huffman_codes, . - build_distance_huffman_codes
.endif

// Assigns Huffman codes to the 19 code length symbols.
.ifndef FROM_C_build_length_code_huffman_codes
	.section .text.build_length_code_huffman_codes,"ax",@progbits
	.globl build_length_code_huffman_codes
	.type build_length_code_huffman_codes,@function
build_length_code_huffman_codes:
	push rbp
	mov rbp, rsp
	mov eax, 1
	xor edx, edx
	xor esi, esi
.L61f09:
	xor r8d, r8d
.L61f0c:
	movzx ecx, byte ptr [rdi + r8 + 76]
	cmp eax, ecx
	jne .L61f3f
	xor r9d, r9d
	mov ecx, edx
	xor r10d, r10d
.L61f1e:
	xor r11d, r11d
	bt esi, r9d
	setb r11b
	shl r11d, cl
	or r10d, r11d
	inc r9d
	add ecx, -1
	jb .L61f1e
	mov word ptr [rdi + 2*r8 + 96], r10w
	inc esi
.L61f3f:
	inc r8
	cmp r8, 19
	jne .L61f0c
	inc eax
	add esi, esi
	inc edx
	cmp eax, 16
	jne .L61f09
	pop rbp
	ret
	int3
	.size build_length_code_huffman_codes, . - build_length_code_huffman_codes
.endif

// Unsure: samples pixels across the captured screen and returns whether a count stays below 385.
.ifndef FROM_C_check_screen_capture_samples
	.section .text.check_screen_capture_samples,"ax",@progbits
	.globl check_screen_capture_samples
	.type check_screen_capture_samples,@function
check_screen_capture_samples:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	mov ecx, 45
	xor eax, eax
.L62415:
	mov edx, ecx
	shr edx, 7
	lea esi, [rdx + rdx]
	shl edx, 5
	sub edx, esi
	mov esi, ecx
	shl esi, 4
	and esi, 112
	mov r8d, ecx
	shr r8d, 3
	and r8d, 1
	mov r9d, r8d
	shl r9d, 8
	or r9d, esi
	mov r10d, ecx
	and r10d, 48
	shl r10d, 5
	or r10d, r9d
	mov esi, ecx
	shr esi, 6
	and esi, 1
	mov r9d, esi
	shl r9d, 11
	or r9d, r10d
	shl r8d, 12
	or r8d, r9d
	shl esi, 14
	or esi, r8d
	mov r8d, 60
	mov r9d, 1920
	mov r10d, 3840
.L6247e:
	mov ebx, r9d
	and ebx, 384
	mov r11d, r8d
	shr r11d, 4
	and r11d, 1
	mov r14d, r11d
	shl r14d, 9
	mov r15d, r10d
	and r15d, 2048
	or r15d, ebx
	mov ebx, r8d
	shr ebx, 6
	and ebx, 1
	or r15d, r14d
	mov r14d, ebx
	shl r14d, 10
	or r15d, r14d
	shl r11d, 13
	or r11d, r15d
	shl ebx, 15
	or ebx, r11d
	mov r11d, r8d
	shr r11d, 7
	add r11d, edx
	shl r11, 16
	add r11, rdi
	xor ebx, esi
	clflush byte ptr [rbx + r11]
	mfence
	movzx r11d, byte ptr [rbx + r11 + 3]
	lea r11d, [r11 + 2*r11]
	neg r11d
	cmp r11b, 4
	adc eax, 0
	add r8d, 120
	add r9d, 3840
	add r10d, 7680
	cmp r8d, 3900
	jne .L6247e
	lea edx, [rcx + 90]
	cmp ecx, 2070
	mov ecx, edx
	jb .L62415
	cmp eax, 385
	setl al
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size check_screen_capture_samples, . - check_screen_capture_samples
.endif

// Unsure: copies the tiled screen pixels into rows with vector instructions.
.ifndef FROM_C_detile_screen_capture
	.section .text.detile_screen_capture,"ax",@progbits
	.globl detile_screen_capture
	.type detile_screen_capture,@function
detile_screen_capture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	add rdx, 7680
	xor ecx, ecx
	movdqa xmm0, xmmword ptr [rip + textures_block_16b950]
	movdqa xmm1, xmmword ptr [rip + textures_block_16b8c0]
	movdqa xmm2, xmmword ptr [rip + textures_block_16baf0]
	movdqa xmm3, xmmword ptr [rip + textures_block_16be10]
	movdqa xmm4, xmmword ptr [rip + textures_block_16b390]
	mov qword ptr [rbp - 72], rdi
.L62579:
	mov r8, rcx
	shl r8, 5
	sub r8, rcx
	sub r8, rcx
	mov qword ptr [rbp - 80], r8
	mov qword ptr [rbp - 56], rcx
	mov eax, ecx
	shl eax, 7
	mov ecx, 2160
	sub ecx, eax
	mov eax, 128
	cmp ecx, eax
	cmovge ecx, eax
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 64], rdx
	mov r12, rdx
	mov qword ptr [rbp - 48], rdi
	xor ecx, ecx
.L625b5:
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rbp - 88], rcx
	lea r15, [rcx + rax]
	shl r15, 16
	add r15, qword ptr [rbp - 72]
	mov rax, -64
.L625d0:
	clflush byte ptr [rax + rdi + 64]
	add rax, 64
	cmp rax, 65472
	jb .L625d0
	mov qword ptr [rbp - 96], rdi
	mfence
	mov qword ptr [rbp - 104], r12
	xor r13d, r13d
.L625ef:
	mov ecx, r13d
	shl ecx, 4
	and ecx, 64
	mov eax, r13d
	shr eax, 3
	and eax, 1
	mov edx, eax
	shl edx, 8
	or edx, ecx
	mov r8d, r13d
	and r8d, 48
	shl r8d, 5
	or r8d, edx
	mov ecx, r13d
	shr ecx, 6
	and ecx, 1
	mov edx, ecx
	shl edx, 11
	or edx, r8d
	shl eax, 12
	or eax, edx
	shl ecx, 14
	or ecx, eax
	xor r8d, r8d
	xor ebx, ebx
	xor r14d, r14d
.L62639:
	mov r9d, r8d
	and r9d, 384
	mov edi, r14d
	shr edi, 4
	and edi, 1
	mov r11d, edi
	shl r11d, 9
	mov eax, r14d
	shr eax, 6
	mov r10d, eax
	shl r10d, 10
	mov edx, ebx
	and edx, 2048
	or edx, r9d
	or edx, r11d
	shl edi, 13
	add edi, r10d
	add edi, edx
	shl eax, 15
	add eax, edi
	xor eax, ecx
	movdqa xmm6, xmmword ptr [r15 + rax]
	movdqa xmm7, xmmword ptr [r15 + rax + 16]
	movdqa xmm8, xmmword ptr [r15 + rax + 32]
	movdqa xmm9, xmmword ptr [r15 + rax + 48]
	test sil, sil
	je .L62738
	movdqa xmm5, xmm6
	pand xmm5, xmm0
	movdqa xmm10, xmm7
	pand xmm10, xmm0
	paddd xmm10, xmm5
	movdqa xmm5, xmm8
	pand xmm5, xmm0
	movdqa xmm11, xmm9
	pand xmm11, xmm0
	paddd xmm11, xmm5
	phaddd xmm10, xmm11
	pshufd xmm5, xmm10, 216
	psrld xmm6, 10
	psrld xmm7, 10
	psrld xmm8, 10
	psrld xmm9, 10
	pand xmm6, xmm2
	pand xmm7, xmm2
	paddd xmm7, xmm6
	pand xmm8, xmm2
	pand xmm9, xmm2
	paddd xmm9, xmm8
	phaddd xmm7, xmm9
	paddd xmm5, xmm1
	psrld xmm5, 2
	pshufd xmm6, xmm7, 216
	pslld xmm6, 8
	paddd xmm6, xmm3
	pand xmm6, xmm4
	pand xmm5, xmm0
	por xmm5, xmm6
	jmp .L6275f
.L62738:
	pavgb xmm6, xmm7
	pavgb xmm8, xmm9
	movdqa xmm5, xmm6
	punpcklqdq xmm5, xmm8
	punpckhqdq xmm6, xmm8
	movdqa xmm7, xmm5
	shufps xmm7, xmm6, 136
	shufps xmm5, xmm6, 221
	pavgb xmm5, xmm7
.L6275f:
	pshufd xmm5, xmm5, 216
	movq qword ptr [r12 + 2*r14 - 7680], xmm5
	pextrq qword ptr [r12 + 2*r14], xmm5, 1
	lea rax, [r14 + 4]
	add ebx, 256
	sub r8d, -128
	cmp r14, 124
	mov r14, rax
	jb .L62639
	add r13, 4
	add r12, 15360
	cmp r13, qword ptr [rbp - 112]
	jb .L625ef
	mov rcx, qword ptr [rbp - 88]
	inc rcx
	mov rdi, qword ptr [rbp - 96]
	add rdi, 65536
	mov r12, qword ptr [rbp - 104]
	add r12, 256
	cmp rcx, 30
	jne .L625b5
	mov rcx, qword ptr [rbp - 56]
	inc rcx
	mov rdi, qword ptr [rbp - 48]
	add rdi, 1966080
	mov rdx, qword ptr [rbp - 64]
	add rdx, 491520
	cmp rcx, 17
	jne .L62579
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size detile_screen_capture, . - detile_screen_capture
.endif

// Converts a 1920x1080 capture into three bytes per pixel through lookup tables.
.ifndef FROM_C_tonemap_capture_to_rgb
	.section .text.tonemap_capture_to_rgb,"ax",@progbits
	.globl tonemap_capture_to_rgb
	.type tonemap_capture_to_rgb,@function
tonemap_capture_to_rgb:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov ebx, esi
	mov r14, rdi
	mov r12b, 1
	test esi, esi
	je .L62b26
	mov edi, 40964
	call malloc
	test rax, rax
	je .L62b26
	mov r15, rax
	mov dword ptr [rbp - 44], ebx
	xor r12d, r12d
	lea r13, [rip + textures_data_19e380]
	mov rbx, rax
.L62849:
	xorps xmm0, xmm0
	cvtsi2sd xmm0, r12d
	divsd xmm0, qword ptr [rip + textures_long_16d1f0]
	movsd xmm1, qword ptr [rip + textures_long_16d158]
	call import_thunk_math_250
	movapd xmm2, xmm0
	addsd xmm2, qword ptr [rip + textures_long_16d160]
	movsd xmm1, qword ptr [rip + textures_long_16d300]
	cmpltsd xmm1, xmm0
	andpd xmm1, xmm2
	mulsd xmm0, qword ptr [rip + textures_long_16d298]
	addsd xmm0, qword ptr [rip + textures_long_16d318]
	divsd xmm1, xmm0
	movapd xmm0, xmm1
	movsd xmm1, qword ptr [rip + textures_long_16d2f0]
	call import_thunk_math_250
	mulsd xmm0, qword ptr [rip + textures_long_16d168]
	divsd xmm0, qword ptr [rip + textures_long_16d220]
	cvtsd2ss xmm0, xmm0
	mov rax, r13
	mov rcx, rbx
	xor edx, edx
.L628c4:
	xor esi, esi
.L628c6:
	movss xmm1, dword ptr [rax + 4*rsi]
	mulss xmm1, xmm0
	movss dword ptr [rcx + 4*rsi], xmm1
	inc rsi
	cmp rsi, 3
	jne .L628c6
	inc rdx
	add rcx, 12288
	add rax, 12
	cmp rdx, 3
	jne .L628c4
	inc r12
	add rbx, 12
	cmp r12, 1024
	jne .L62849
	movdqa xmm1, xmmword ptr [rip + block_16b7d0]
	movdqa xmm0, xmmword ptr [rip + block_16b670]
	mov r12d, 36865
	movdqa xmm2, xmmword ptr [rip + textures_block_16b420]
	pshufd xmm3, xmm2, 160
	movdqa xmmword ptr [rbp - 80], xmm3
	pshufd xmm2, xmm2, 245
	movdqa xmmword ptr [rbp - 64], xmm2
	mov ebx, dword ptr [rbp - 44]
.L6293a:
	movdqa xmmword ptr [rbp - 208], xmm0
	movdqa xmm2, xmm0
	pxor xmm2, xmmword ptr [rip + block_16c1e0]
	pshufd xmm0, xmm2, 160
	movdqa xmm3, xmmword ptr [rbp - 80]
	pcmpgtd xmm3, xmm0
	movdqa xmmword ptr [rbp - 192], xmm2
	pshufd xmm0, xmm2, 245
	pcmpeqd xmm0, xmmword ptr [rbp - 64]
	movdqa xmmword ptr [rbp - 176], xmm0
	pand xmm3, xmm0
	movdqa xmmword ptr [rbp - 160], xmm3
	movdqa xmmword ptr [rbp - 224], xmm1
	cvtdq2pd xmm0, xmm1
	mulpd xmm0, xmmword ptr [rip + textures_block_16c050]
	mulpd xmm0, xmm0
	movapd xmm2, xmm0
	mulpd xmm2, xmmword ptr [rip + textures_block_16b9f0]
	movapd xmm1, xmmword ptr [rip + block_16bed0]
	addpd xmm2, xmm1
	mulpd xmm2, xmm0
	addpd xmm0, xmm1
	divpd xmm2, xmm0
	movapd xmm0, xmm2
	cmpnlepd xmm0, xmmword ptr [rip + textures_block_16bf90]
	movapd xmm1, xmm2
	movapd xmmword ptr [rbp - 96], xmm2
	mulpd xmm1, xmmword ptr [rip + textures_block_16bb90]
	movapd xmmword ptr [rbp - 128], xmm1
	andpd xmm0, xmm3
	movapd xmmword ptr [rbp - 144], xmm0
	movapd xmm0, xmm2
	movsd xmm1, qword ptr [rip + textures_long_16d0e0]
	call import_thunk_math_250
	movapd xmmword ptr [rbp - 112], xmm0
	movapd xmm0, xmmword ptr [rbp - 96]
	unpckhpd xmm0, xmm0
	movsd xmm1, qword ptr [rip + textures_long_16d0e0]
	call import_thunk_math_250
	movapd xmm4, xmmword ptr [rbp - 128]
	movapd xmm1, xmmword ptr [rbp - 112]
	unpcklpd xmm1, xmm0
	mulpd xmm1, xmmword ptr [rip + textures_block_16b200]
	addpd xmm1, xmmword ptr [rip + textures_block_16b960]
	movaps xmm0, xmmword ptr [rbp - 144]
	blendvpd xmm4, xmm1, xmm0
	mulpd xmm4, xmmword ptr [rip + textures_block_16c1a0]
	movdqa xmm0, xmmword ptr [rbp - 160]
	movd eax, xmm0
	test al, 1
	je .L62a91
	movapd xmm0, xmm4
	addsd xmm0, qword ptr [rip + long_16d1c8]
	movsd xmm3, qword ptr [rip + textures_long_16d360]
	movapd xmm1, xmm3
	cmpltsd xmm1, xmm4
	movapd xmm2, xmm1
	andpd xmm2, xmm3
	andnpd xmm1, xmm0
	orpd xmm1, xmm2
	cvttsd2si eax, xmm1
	mov byte ptr [r15 + r12 - 1], al
.L62a91:
	movdqa xmm0, xmmword ptr [rip + textures_block_16b420]
	pcmpgtd xmm0, xmmword ptr [rbp - 192]
	movdqa xmm1, xmmword ptr [rbp - 176]
	pand xmm1, xmm0
	pextrb eax, xmm1, 8
	test al, 1
	je .L62af0
	unpckhpd xmm4, xmm4
	movapd xmm0, xmm4
	addsd xmm0, qword ptr [rip + long_16d1c8]
	movsd xmm3, qword ptr [rip + textures_long_16d360]
	movapd xmm1, xmm3
	cmpltsd xmm1, xmm4
	movapd xmm2, xmm1
	andpd xmm2, xmm3
	andnpd xmm1, xmm0
	orpd xmm1, xmm2
	cvttsd2si eax, xmm1
	mov byte ptr [r15 + r12], al
.L62af0:
	movdqa xmm0, xmmword ptr [rbp - 208]
	paddq xmm0, xmmword ptr [rip + block_16b5c0]
	movdqa xmm1, xmmword ptr [rbp - 224]
	paddd xmm1, xmmword ptr [rip + block_16b210]
	add r12, 2
	cmp r12, 40963
	jne .L6293a
	xor r12d, r12d
	jmp .L62b29
.L62b26:
	xor r15d, r15d
.L62b29:
	xor eax, eax
	mov ecx, 1023
	movss xmm0, dword ptr [rip + int_16c540]
	pxor xmm1, xmm1
	movss xmm2, dword ptr [rip + int_16c654]
	movss xmm3, dword ptr [rip + int_16c700]
	mov rdx, r14
.L62b4f:
	mov esi, dword ptr [r14 + 4*rax]
	test r12b, r12b
	je .L62b79
	test bl, bl
	je .L62c05
	mov edi, esi
	shr edi, 2
	mov byte ptr [rdx], dil
	mov edi, esi
	shr edi, 12
	mov byte ptr [rdx + 1], dil
	shr esi, 22
	jmp .L62c0b
.L62b79:
	mov edi, esi
	and edi, 1023
	lea rdi, [rdi + 2*rdi]
	lea rdi, [r15 + 4*rdi]
	mov r8d, esi
	shr r8d, 10
	and r8d, ecx
	lea r8, [r8 + 2*r8]
	lea r8, [r15 + 4*r8]
	add r8, 12288
	shr esi, 20
	and esi, ecx
	lea rsi, [rsi + 2*rsi]
	lea rsi, [r15 + 4*rsi]
	add rsi, 24576
	xor r9d, r9d
.L62bb9:
	movss xmm4, dword ptr [rdi + 4*r9]
	addss xmm4, dword ptr [r8 + 4*r9]
	addss xmm4, dword ptr [rsi + 4*r9]
	movaps xmm5, xmm0
	minss xmm5, xmm4
	cmpltss xmm4, xmm1
	andnps xmm4, xmm5
	sqrtss xmm4, xmm4
	mulss xmm4, xmm2
	addss xmm4, xmm3
	cvttss2si r10d, xmm4
	movsxd r10, r10d
	mov r10b, byte ptr [r15 + r10 + 36864]
	mov byte ptr [rdx + r9], r10b
	inc r9
	cmp r9, 3
	jne .L62bb9
	jmp .L62c0f
.L62c05:
	mov word ptr [rdx], si
	shr esi, 16
.L62c0b:
	mov byte ptr [rdx + 2], sil
.L62c0f:
	inc rax
	add rdx, 3
	cmp rax, 2073600
	jne .L62b4f
	mov rdi, r15
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp free
	.size tonemap_capture_to_rgb, . - tonemap_capture_to_rgb
.endif

// Computes where a block lies in a tiled texture from swizzle patterns.
.ifndef FROM_C_compute_tiled_texture_offset
	.section .text.compute_tiled_texture_offset,"ax",@progbits
	.globl compute_tiled_texture_offset
	.type compute_tiled_texture_offset,@function
compute_tiled_texture_offset:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r15d, r8d
	lea eax, [r15 - 33]
	xor r8d, r8d
	cmp eax, -32
	jb .L66575
	mov ebx, ecx
	cmp ecx, 16384
	ja .L66575
	mov r14d, edx
	cmp edx, 16384
	ja .L66575
	test ebx, ebx
	je .L66575
	test r14d, r14d
	je .L66575
	mov r12d, r9d
	cmp r15d, r9d
	jb .L66575
	mov dword ptr [rbp - 44], esi
	test esi, esi
	lea rax, [rip + aXyxxyyxyxyxyx]
	lea rcx, [rip + aXyyxxyxyx]
	cmove rcx, rax
	lea rax, [rip + aXyxyyxyxyxyx]
	lea r13, [rip + aYyxxyxyx]
	cmove r13, rax
	mov dword ptr [rbp - 48], edi
	cmp edi, 8
	cmove r13, rcx
	mov rdi, r13
	call strlen
	test rax, rax
	je .L663fc
	xor ecx, ecx
	xor esi, esi
.L663e5:
	xor edx, edx
	cmp byte ptr [r13 + rcx], 120
	sete dl
	add esi, edx
	inc rcx
	cmp rax, rcx
	jne .L663e5
	jmp .L663fe
.L663fc:
	xor esi, esi
.L663fe:
	xor edx, edx
	cmp dword ptr [rbp - 44], 0
	sete r8b
	mov r9d, 1
	mov ecx, esi
	shl r9d, cl
	mov r10d, 1
	mov edi, eax
	sub edi, esi
	mov ecx, edi
	shl r10d, cl
	mov r11d, 4
	mov r13d, 4
	mov ecx, esi
	shl r13d, cl
	mov dword ptr [rbp - 52], r13d
	mov ecx, edi
	shl r11d, cl
	mov dword ptr [rbp - 56], r11d
	mov r13d, dword ptr [rbp - 48]
	mov ecx, eax
	shl r13, cl
	mov eax, r15d
	sub eax, r12d
	jbe .L664b3
	mov dl, r8b
	lea ecx, [4*rdx + 8]
	mov dword ptr [rbp - 44], ecx
	mov edx, r9d
	shr edx
	mov r8d, r15d
	neg r8d
.L66469:
	mov r11d, r14d
	mov ecx, r12d
	shr r11d, cl
	cmp r11d, 1
	adc r11d, 3
	shr r11d, 2
	cmp r11d, edx
	ja .L664a6
	mov r11d, ebx
	mov ecx, r12d
	shr r11d, cl
	cmp r11d, 1
	adc r11d, 3
	cmp eax, dword ptr [rbp - 44]
	ja .L664a6
	shr r11d, 2
	cmp r11d, r10d
	jbe .L66587
.L664a6:
	inc r12d
	dec eax
	mov ecx, r8d
	add ecx, r12d
	jne .L66469
.L664b3:
	xor r8d, r8d
	xor r11d, r11d
.L664b9:
	mov rax, qword ptr [rbp + 24]
	test r15d, r15d
	je .L6656e
	dec r9d
	dec r10d
	cmp r14d, 1
	mov eax, r14d
	adc eax, 0
	mov dword ptr [rbp - 44], eax
	cmp ebx, 1
	mov r12d, ebx
	adc r12d, 0
	dec r15d
	mov r8, r13
.L664e9:
	mov r13d, r14d
	mov ecx, r15d
	shr r13d, cl
	cmp r13d, 1
	adc r13d, 3
	shr r13d, 2
	add r13d, r9d
	mov ecx, esi
	shr r13d, cl
	mov eax, ebx
	mov ecx, r15d
	shr eax, cl
	cmp eax, 1
	adc eax, 3
	mov rdx, r11
	shr eax, 2
	add eax, r10d
	mov ecx, edi
	shr eax, cl
	mov rcx, r8
	imul rcx, rax
	imul rcx, r13
	add r11, rcx
	add r15d, -1
	jb .L664e9
	imul r13d, dword ptr [rbp - 52]
	imul eax, dword ptr [rbp - 56]
	mov rsi, qword ptr [rbp + 16]
	mov edi, dword ptr [rbp - 44]
	mov dword ptr [rsi], edi
	mov dword ptr [rsi + 4], r12d
	mov qword ptr [rsi + 8], rdx
	mov qword ptr [rsi + 16], rcx
	mov dword ptr [rsi + 24], r13d
	mov dword ptr [rsi + 28], eax
	mov qword ptr [rsi + 32], 0
	add rcx, rdx
	mov r8b, 1
	mov r11, rcx
	mov rax, qword ptr [rbp + 24]
.L6656e:
	mov qword ptr [rax], r11
	and r8b, 1
.L66575:
	mov eax, r8d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L66587:
	xor r8d, r8d
	mov eax, 64
	xor edx, edx
	div dword ptr [rbp - 48]
	mov dword ptr [rbp - 72], eax
	cmp r12d, r15d
	jae .L666c8
	mov qword ptr [rbp - 88], r13
	mov dword ptr [rbp - 60], edi
	dec dword ptr [rbp - 44]
	cmp r14d, 1
	mov eax, r14d
	adc eax, 0
	mov dword ptr [rbp - 68], eax
	cmp ebx, 1
	mov eax, ebx
	adc eax, 0
	mov dword ptr [rbp - 64], eax
	xor eax, eax
	mov qword ptr [rbp - 80], rax
	mov edx, r12d
.L665cb:
	mov ecx, r12d
	mov dword ptr [rbp - 48], edx
	sub ecx, edx
	add ecx, dword ptr [rbp - 44]
	mov eax, 16
	shl eax, cl
	mov edx, ecx
	shl edx, 8
	cmp ecx, 7
	cmovae edx, eax
	shr edx, 8
	xor eax, eax
	xor r13d, r13d
	xor r8d, r8d
	xor ecx, ecx
.L665f5:
	xor r11d, r11d
	bt edx, eax
	setb r11b
	shl r11d, cl
	or r8d, r11d
	lea r11d, [rax + 1]
	movzx r11d, r11b
	xor edi, edi
	bt edx, r11d
	setb dil
	shl edi, cl
	or r13d, edi
	inc ecx
	add eax, 2
	cmp ecx, 8
	jne .L665f5
	mov eax, r14d
	mov edx, dword ptr [rbp - 48]
	mov ecx, edx
	shr eax, cl
	imul r13d, dword ptr [rbp - 72]
	cmp eax, 1
	adc eax, 3
	shr eax, 2
	add eax, r13d
	cmp eax, r9d
	ja .L666d3
	mov eax, ebx
	mov ecx, edx
	shr eax, cl
	cmp eax, 1
	adc eax, 3
	shr eax, 2
	lea eax, [rax + 4*r8]
	cmp eax, r10d
	ja .L666d3
	test edx, edx
	jne .L666a7
	shl r13d, 2
	shl r8d, 4
	mov rcx, qword ptr [rbp + 16]
	mov eax, dword ptr [rbp - 68]
	mov dword ptr [rcx], eax
	mov eax, dword ptr [rbp - 64]
	mov dword ptr [rcx + 4], eax
	mov qword ptr [rcx + 8], 0
	mov rax, qword ptr [rbp - 88]
	mov qword ptr [rcx + 16], rax
	mov eax, dword ptr [rbp - 52]
	mov dword ptr [rcx + 24], eax
	mov eax, dword ptr [rbp - 56]
	mov dword ptr [rcx + 28], eax
	mov dword ptr [rcx + 32], r13d
	mov dword ptr [rcx + 36], r8d
	mov al, 1
	mov qword ptr [rbp - 80], rax
.L666a7:
	inc edx
	cmp edx, r15d
	jb .L665cb
	mov r15d, r12d
	mov r13, qword ptr [rbp - 88]
	mov r11, r13
	mov edi, dword ptr [rbp - 60]
	mov r8, qword ptr [rbp - 80]
	jmp .L664b9
.L666c8:
	mov r15d, r12d
	mov r11, r13
	jmp .L664b9
.L666d3:
	xor r8d, r8d
	jmp .L66575
	.size compute_tiled_texture_offset, . - compute_tiled_texture_offset
.endif

// Unpacks one 16-byte BC7 block into 16 pixels.
.ifndef FROM_C_decode_bc7_block
	.section .text.decode_bc7_block,"ax",@progbits
	.globl decode_bc7_block
	.type decode_bc7_block,@function
decode_bc7_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 376
	mov rax, qword ptr [rdi]
	movups xmm0, xmmword ptr [rdi]
	movaps xmmword ptr [rbp - 80], xmm0
	test al, al
	je .L6676c
	mov qword ptr [rbp - 256], rsi
	movzx eax, al
	xor r15d, r15d
	mov ebx, 4294967295
.L6670f:
	mov ecx, r15d
	inc ebx
	bt eax, r15d
	lea r15d, [rcx + 1]
	jae .L6670f
	lea rdi, [rbp - 80]
	mov dword ptr [rdi + 16], r15d
	mov dword ptr [rbp - 44], 0
	mov byte ptr [rbp - 44], bl
	mov edx, ebx
	lea rax, [rip + textures_data_16cff8]
	mov qword ptr [rbp - 88], rdx
	movzx esi, byte ptr [rdx + rax]
	call read_bc7_block_bits
	mov byte ptr [rbp - 43], al
	mov eax, ebx
	and eax, -2
	cmp eax, 4
	jne .L66783
	mov eax, dword ptr [rbp - 64]
	cmp rax, 127
	ja .L66788
	cmp eax, 64
	jb .L6678d
	mov r14, qword ptr [rbp - 72]
	mov ecx, eax
	shr r14, cl
	jmp .L667a7
.L6676c:
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + 48], xmm0
	movups xmmword ptr [rsi + 32], xmm0
	movups xmmword ptr [rsi + 16], xmm0
	movups xmmword ptr [rsi], xmm0
	jmp .L67001
.L66783:
	xor r14d, r14d
	jmp .L667b5
.L66788:
	xor r14d, r14d
	jmp .L667ab
.L6678d:
	mov r14, qword ptr [rbp - 80]
	test rax, rax
	je .L667a7
	mov ecx, eax
	shr r14, cl
	mov rdx, qword ptr [rbp - 72]
	neg cl
	shl rdx, cl
	or r14, rdx
.L667a7:
	and r14b, 3
.L667ab:
	add eax, 2
	mov dword ptr [rbp - 64], eax
	mov byte ptr [rbp - 42], r14b
.L667b5:
	cmp r15d, 5
	jne .L667fd
	mov eax, dword ptr [rbp - 64]
	cmp rax, 127
	ja .L667d4
	cmp eax, 64
	jb .L667d8
	mov rdx, qword ptr [rbp - 72]
	mov ecx, eax
	shr rdx, cl
	jmp .L667f2
.L667d4:
	xor edx, edx
	jmp .L667f5
.L667d8:
	mov rdx, qword ptr [rbp - 80]
	test rax, rax
	je .L667f2
	mov ecx, eax
	shr rdx, cl
	mov rsi, qword ptr [rbp - 72]
	neg cl
	shl rsi, cl
	or rdx, rsi
.L667f2:
	and dl, 1
.L667f5:
	inc eax
	mov dword ptr [rbp - 64], eax
	mov byte ptr [rbp - 41], dl
.L667fd:
	mov dword ptr [rbp - 160], r15d
	movzx eax, bl
	lea rcx, [rip + textures_data_16d010]
	movzx r15d, byte ptr [rax + rcx]
	lea rdi, [rbp - 44]
	lea rsi, [rbp - 116]
	call get_bc7_mode_precision
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 188], xmm0
	movups xmmword ptr [rbp - 204], xmm0
	movups xmmword ptr [rbp - 220], xmm0
	mov qword ptr [rbp - 172], 0
	mov byte ptr [rbp - 221], r15b
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	movaps xmmword ptr [rbp - 336], xmm0
	movaps xmmword ptr [rbp - 352], xmm0
	movdqa xmm0, xmmword ptr [rip + block_16b4c0]
	movdqa xmmword ptr [rbp - 240], xmm0
	test r14b, r14b
	je .L668a9
	movzx eax, r14b
	dec eax
	mov ecx, dword ptr [rbp - 228]
	mov edx, dword ptr [rbp + 4*rax - 240]
	mov dword ptr [rbp - 228], edx
	mov dword ptr [rbp + 4*rax - 240], ecx
.L668a9:
	mov qword ptr [rbp - 104], r15
	lea eax, [r15 + r15]
	cmp eax, 1
	adc eax, 0
	mov dword ptr [rbp - 136], eax
	mov qword ptr [rbp - 112], rbx
	movsx rax, bl
	mov qword ptr [rbp - 128], rax
	xor eax, eax
	lea rbx, [rbp - 80]
	mov r14d, dword ptr [rbp - 136]
.L668d6:
	mov qword ptr [rbp - 144], rax
	mov r15d, dword ptr [rbp + 4*rax - 240]
	movzx r12d, byte ptr [rbp + r15 - 116]
	test r12d, r12d
	je .L6695b
	xor r13d, r13d
	mov dword ptr [rbp - 96], 0
	test r15d, r15d
	jne .L6691d
	mov dword ptr [rbp - 96], 0
	cmp byte ptr [rbp - 112], 7
	ja .L6691d
	mov rax, qword ptr [rbp - 128]
	lea rcx, [rip + textures_data_186740]
	mov eax, dword ptr [rcx + 4*rax]
	mov dword ptr [rbp - 96], eax
.L6691d:
	sub r12d, dword ptr [rbp - 96]
	add r15d, r15d
.L66924:
	mov rdi, rbx
	mov esi, r12d
	call read_bc7_block_bits
	mov ecx, dword ptr [rbp - 96]
	shl eax, cl
	mov ecx, r13d
	shr ecx
	mov edx, r13d
	and edx, 1
	or edx, r15d
	shl rcx, 5
	add rcx, rbp
	add rcx, -352
	mov dword ptr [rcx + 4*rdx], eax
	inc r13d
	cmp r14d, r13d
	jne .L66924
.L6695b:
	mov rax, qword ptr [rbp - 144]
	inc rax
	cmp rax, 4
	jne .L668d6
	cmp dword ptr [rbp - 160], 2
	jne .L66a13
	mov eax, dword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 72]
	mov rbx, qword ptr [rbp - 104]
	cmp ebx, 1
	mov r8d, ebx
	adc r8d, 0
	shl r8d, 5
	mov edx, 64
	sub edx, eax
	xor r9d, r9d
	mov r14, qword ptr [rbp - 112]
.L669a7:
	mov r10d, 0
	cmp eax, 127
	ja .L669df
	cmp eax, 64
	jb .L669c1
	mov r10, rdi
	mov ecx, eax
	shr r10, cl
	jmp .L669db
.L669c1:
	mov r10, rsi
	test eax, eax
	je .L669db
	mov r11, rsi
	mov ecx, eax
	shr r11, cl
	mov r10, rdi
	mov ecx, edx
	shl r10, cl
	or r10, r11
.L669db:
	and r10d, 1
.L669df:
	inc eax
	movq xmm0, qword ptr [rbp + r9 - 352]
	movd xmm1, r10d
	pshufd xmm1, xmm1, 80
	por xmm1, xmm0
	movq qword ptr [rbp + r9 - 352], xmm1
	add r9, 32
	dec edx
	cmp r8, r9
	jne .L669a7
	jmp .L66abf
.L66a13:
	mov r14, qword ptr [rbp - 112]
	cmp r14b, 7
	mov rbx, qword ptr [rbp - 104]
	ja .L66ac2
	movzx eax, r14b
	mov ecx, 203
	bt ecx, eax
	jae .L66ac2
	mov eax, dword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 72]
	lea r8d, [rax - 64]
	mov edx, 64
	sub edx, eax
	xor r9d, r9d
	mov r15d, dword ptr [rbp - 136]
.L66a57:
	lea ecx, [rax + r9]
	mov r10d, 0
	cmp ecx, 127
	ja .L66a94
	cmp ecx, 64
	jb .L66a77
	lea ecx, [r8 + r9]
	mov r10, rdi
	shr r10, cl
	jmp .L66a90
.L66a77:
	mov r10, rsi
	cmp edx, 64
	je .L66a90
	mov r11, rsi
	shr r11, cl
	mov r10, rdi
	mov ecx, edx
	shl r10, cl
	or r10, r11
.L66a90:
	and r10d, 1
.L66a94:
	mov ecx, r9d
	shr ecx
	mov r11d, r9d
	and r11d, 1
	shl rcx, 5
	add rcx, rbp
	add rcx, -352
	or dword ptr [rcx + 4*r11], r10d
	inc r9d
	dec edx
	cmp r15d, r9d
	jne .L66a57
	add eax, r9d
.L66abf:
	mov dword ptr [rbp - 64], eax
.L66ac2:
	cmp ebx, 1
	adc ebx, 0
	lea rax, [rbp - 352]
	lea rdx, [rbp - 220]
	xor esi, esi
.L66ad8:
	xor edi, edi
.L66ada:
	mov ecx, edi
	shr ecx
	movzx r8d, byte ptr [rbp + rcx - 116]
	test r8d, r8d
	je .L66af9
	mov r9d, dword ptr [rax + 4*rdi]
	mov cl, 8
	sub cl, r8b
	shl r9d, cl
	mov byte ptr [rdx + rdi], r9b
.L66af9:
	inc rdi
	cmp rdi, 8
	jne .L66ada
	inc rsi
	add rdx, 8
	add rax, 32
	cmp rsi, rbx
	jne .L66ad8
	lea rdi, [rbp - 44]
	call get_bc7_anchor_mask
	movzx ebx, ax
	cmp r14d, 4
	je .L66bc8
	cmp r14d, 5
	jne .L66c5b
	lea rcx, [rip + textures_data_16bb10]
	mov rax, qword ptr [rbp - 88]
	movzx r13d, byte ptr [rcx + 2*rax]
	mov r14d, 4
	sub r14d, r13d
	xor r12d, r12d
	lea r15, [rbp - 80]
.L66b52:
	bt ebx, r12d
	mov esi, r13d
	sbb esi, 0
	mov rdi, r15
	call read_bc7_block_bits
	mov ecx, r14d
	shl eax, cl
	mov byte ptr [rbp + r12 - 196], al
	inc r12
	cmp r12, 16
	jne .L66b52
	mov rax, qword ptr [rbp - 88]
	lea rcx, [rip + textures_data_16bb10]
	movzx r12d, byte ptr [rcx + 2*rax + 1]
	mov r14d, 4
	sub r14d, r12d
	xor r13d, r13d
	lea r15, [rbp - 80]
.L66b9b:
	bt ebx, r13d
	mov esi, r12d
	sbb esi, 0
	mov rdi, r15
	call read_bc7_block_bits
	mov ecx, r14d
	shl eax, cl
	mov byte ptr [rbp + r13 - 180], al
	inc r13
	cmp r13, 16
	jne .L66b9b
	jmp .L66ca3
.L66bc8:
	lea rcx, [rip + textures_data_16bb10]
	mov rax, qword ptr [rbp - 88]
	movzx r13d, byte ptr [rcx + 2*rax + 1]
	mov r14d, 4
	sub r14d, r13d
	xor r12d, r12d
	lea r15, [rbp - 80]
.L66be9:
	bt ebx, r12d
	mov esi, r13d
	sbb esi, 0
	mov rdi, r15
	call read_bc7_block_bits
	mov ecx, r14d
	shl eax, cl
	mov byte ptr [rbp + r12 - 180], al
	inc r12
	cmp r12, 16
	jne .L66be9
	mov rax, qword ptr [rbp - 88]
	lea rcx, [rip + textures_data_16bb10]
	movzx r12d, byte ptr [rcx + 2*rax]
	mov r14d, 4
	sub r14d, r12d
	xor r13d, r13d
	lea r15, [rbp - 80]
.L66c31:
	bt ebx, r13d
	mov esi, r12d
	sbb esi, 0
	mov rdi, r15
	call read_bc7_block_bits
	mov ecx, r14d
	shl eax, cl
	mov byte ptr [rbp + r13 - 196], al
	inc r13
	cmp r13, 16
	jne .L66c31
	jmp .L66ca3
.L66c5b:
	lea rax, [rip + textures_data_16bb10]
	mov rcx, qword ptr [rbp - 88]
	movzx r12d, byte ptr [rax + 2*rcx]
	mov r14d, 4
	sub r14d, r12d
	xor r13d, r13d
	lea r15, [rbp - 80]
.L66c7b:
	bt ebx, r13d
	mov esi, r12d
	sbb esi, 0
	mov rdi, r15
	call read_bc7_block_bits
	mov ecx, r14d
	shl eax, cl
	mov byte ptr [rbp + r13 - 196], al
	inc r13
	cmp r13, 16
	jne .L66c7b
.L66ca3:
	mov esi, dword ptr [rbp - 44]
	lea rax, [rbp - 164]
	mov dword ptr [rax], esi
	lea rax, [rbp - 221]
	movups xmm0, xmmword ptr [rax]
	movups xmm1, xmmword ptr [rax + 16]
	movups xmm2, xmmword ptr [rax + 32]
	movups xmm3, xmmword ptr [rax + 41]
	movaps xmmword ptr [rbp - 416], xmm0
	movaps xmmword ptr [rbp - 400], xmm1
	movaps xmmword ptr [rbp - 384], xmm2
	movups xmmword ptr [rbp - 375], xmm3
	movzx ecx, sil
	lea rax, [rip + textures_data_16d010]
	movzx edx, byte ptr [rcx + rax]
	mov qword ptr [rbp - 136], rcx
	mov eax, ecx
	lea rcx, [rip + textures_data_16bb10]
	lea rax, [rcx + 2*rax]
	mov qword ptr [rbp - 128], rax
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 352], xmm0
	mov qword ptr [rbp - 336], 0
	mov eax, esi
	shr eax, 8
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 144], rsi
	shr esi, 16
	mov qword ptr [rbp - 248], rsi
	cmp dl, 1
	mov dword ptr [rbp - 104], edx
	mov eax, edx
	adc eax, 0
	movzx eax, al
	mov qword ptr [rbp - 160], rax
	xor eax, eax
.L66d51:
	lea r14, [8*rax - 416]
	add r14, rbp
	mov qword ptr [rbp - 88], rax
	lea rax, [8*rax - 352]
	add rax, rbp
	mov qword ptr [rbp - 112], rax
	xor r15d, r15d
.L66d72:
	lea rax, [r15 + r15]
	mov qword ptr [rbp - 96], rax
	mov r13b, 1
	mov rax, qword ptr [rbp - 112]
	lea rbx, [rax + 2*r15]
	xor r12d, r12d
.L66d88:
	lea rdi, [rbp - 164]
	lea rsi, [rbp - 221]
	call get_bc7_mode_precision
	mov rax, r12
	or rax, qword ptr [rbp - 96]
	movzx eax, byte ptr [rax + r14 + 1]
	cmp byte ptr [rbp - 144], 7
	ja .L66e28
	mov rcx, qword ptr [rbp - 136]
	mov edx, 203
	bt edx, ecx
	jae .L66e28
	test r15, r15
	je .L66e19
	movzx esi, byte ptr [rbp + r15 - 221]
	test esi, esi
	je .L66e48
	movzx ecx, byte ptr [r12 + r14 + 1]
	mov dl, 8
	sub dl, byte ptr [rbp - 221]
	movzx edx, dl
	xor edi, edi
	bt ecx, edx
	setb dil
	mov cl, 8
	sub cl, sil
	shr eax, cl
	lea eax, [rdi + 2*rax]
	mov ecx, esi
	sub cl, 7
	neg cl
	shl eax, cl
	movzx edx, al
	lea ecx, [rsi + 1]
	shr edx, cl
	cmp sil, 7
	mov ecx, 0
	cmovae edx, ecx
	or edx, eax
	jmp .L66e4a
.L66e19:
	mov cl, byte ptr [rbp - 221]
	mov edx, eax
	shr edx, cl
	cmp cl, 8
	jmp .L66e3c
.L66e28:
	movzx ecx, byte ptr [rbp + r15 - 221]
	test ecx, ecx
	je .L66e48
	mov edx, eax
	shr edx, cl
	cmp cl, 8
.L66e3c:
	mov ecx, 0
	cmovae edx, ecx
	or edx, eax
	jmp .L66e4a
.L66e48:
	mov dl, -1
.L66e4a:
	mov byte ptr [r12 + rbx], dl
	mov r12d, 1
	test r13b, 1
	mov r13d, 0
	jne .L66d88
	inc r15
	cmp r15, 4
	jne .L66d72
	mov rax, qword ptr [rbp - 88]
	inc rax
	cmp rax, qword ptr [rbp - 160]
	jne .L66d51
	mov rax, qword ptr [rbp - 152]
	and eax, 63
	mov qword ptr [rbp - 152], rax
	mov rcx, qword ptr [rbp - 144]
	cmp cl, 4
	setne al
	and ecx, 4278190080
	cmp ecx, 16777216
	sete dl
	or dl, al
	mov rcx, qword ptr [rbp - 248]
	and ecx, 3
	lea rax, [rip + textures_data_16c370]
	mov esi, dword ptr [rax + 4*rcx]
	mov rbx, qword ptr [rbp - 128]
	mov dil, byte ptr [rbx + 1]
	xor r9d, r9d
	lea r11, [rip + textures_data_16d258]
	lea r15, [rip + textures_data_16b120]
	lea r14, [rip + textures_data_16c664]
.L66ee8:
	lea rax, [rip + textures_data_19e5c0]
	cmp dword ptr [rbp - 104], 3
	je .L66f07
	mov eax, 0
	cmp dword ptr [rbp - 104], 2
	jne .L66f1a
	lea rax, [rip + aPpppTtttPpt]
.L66f07:
	mov rcx, qword ptr [rbp - 152]
	mov eax, dword ptr [rax + 4*rcx]
	lea ecx, [r9 + r9]
	shr eax, cl
	and eax, 3
.L66f1a:
	mov eax, eax
	lea rcx, [rbp - 351]
	lea r12, [rcx + 8*rax]
	xor r13d, r13d
.L66f2a:
	test dil, dil
	setne al
	cmp rsi, r13
	setne cl
	xor cl, dl
	and cl, al
	movzx ecx, cl
	mov al, byte ptr [rbx + rcx]
	cmp al, 3
	mov rbx, r15
	cmove rbx, r11
	cmp al, 2
	cmove rbx, r14
	shl ecx, 4
	add rcx, rbp
	add rcx, -416
	movzx r8d, byte ptr [r9 + rcx + 25]
	mov cl, 4
	sub cl, al
	shr r8d, cl
	mov r10d, 4294967295
	mov ecx, eax
	shl r10d, cl
	not r10d
	and r10d, r8d
	movzx eax, byte ptr [rbx + r10]
	mov rbx, qword ptr [rbp - 128]
	movzx ecx, byte ptr [r12 + 2*r13 - 1]
	movzx r8d, byte ptr [r12 + 2*r13]
	mov r10d, 64
	sub r10d, eax
	imul r10d, ecx
	imul r8d, eax
	lea eax, [r10 + r8]
	add eax, 32
	shr eax, 6
	mov byte ptr [rbp + r13 - 221], al
	inc r13
	cmp r13, 4
	jne .L66f2a
	movzx eax, byte ptr [rbp - 218]
	shl eax, 24
	movzx ecx, byte ptr [rbp - 221]
	shl ecx, 16
	or ecx, eax
	movzx eax, byte ptr [rbp - 220]
	shl eax, 8
	or eax, ecx
	movzx ecx, byte ptr [rbp - 219]
	or ecx, eax
	mov rax, qword ptr [rbp - 256]
	mov dword ptr [rax + 4*r9], ecx
	inc r9
	cmp r9, 16
	jne .L66ee8
.L67001:
	add rsp, 376
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size decode_bc7_block, . - decode_bc7_block
.endif

// Unpacks a two-colour compressed block into 16 pixels.
.ifndef FROM_C_decode_bc1_color_block_67013
	.section .text.decode_bc1_color_block_67013,"ax",@progbits
	.globl decode_bc1_color_block_67013
	.type decode_bc1_color_block_67013,@function
decode_bc1_color_block_67013:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	movzx ebx, byte ptr [rdi]
	movzx ecx, byte ptr [rdi + 1]
	mov r8d, ecx
	shl r8d, 8
	or r8d, ebx
	movzx r11d, byte ptr [rdi + 2]
	movzx edx, byte ptr [rdi + 3]
	mov r9d, edx
	shl r9d, 8
	or r9d, r11d
	mov eax, dword ptr [rdi + 4]
	mov edi, ecx
	shr edi, 5
	mov r10d, r8d
	shr r10d, 5
	and r10d, 63
	and ebx, 31
	and ecx, -8
	or ecx, edi
	mov dword ptr [rbp - 92], ecx
	mov edi, r10d
	shr edi, 4
	lea r10d, [rdi + 4*r10]
	mov dword ptr [rbp - 88], r10d
	mov edi, ebx
	shr edi, 2
	lea edi, [rdi + 8*rbx]
	mov dword ptr [rbp - 44], edi
	mov dword ptr [rbp - 84], edi
	mov edi, edx
	shr edi, 5
	mov ebx, r9d
	shr ebx, 5
	and ebx, 63
	and r11d, 31
	and edx, -8
	or edx, edi
	mov dword ptr [rbp - 56], edx
	mov edi, ebx
	shr edi, 4
	lea ebx, [rdi + 4*rbx]
	mov dword ptr [rbp - 52], ebx
	mov edi, r11d
	shr edi, 2
	lea r11d, [rdi + 8*r11]
	mov dword ptr [rbp - 48], r11d
	xor r14d, r14d
	mov r15d, 2863311531
.L670ba:
	mov r13d, dword ptr [rbp + 4*r14 - 92]
	cmp r8d, r9d
	jbe .L670e7
	mov edi, dword ptr [rbp + 4*r14 - 56]
	lea r12d, [rdi + 2*r13]
	inc r12d
	imul r12, r15
	shr r12, 33
	lea edi, [r13 + 2*rdi + 1]
	imul rdi, r15
	shr rdi, 33
	jmp .L670f4
.L670e7:
	add r13d, dword ptr [rbp + 4*r14 - 56]
	shr r13d
	xor edi, edi
	mov r12d, r13d
.L670f4:
	mov dword ptr [rbp + 4*r14 - 80], r12d
	mov dword ptr [rbp + 4*r14 - 68], edi
	inc r14
	cmp r14, 3
	jne .L670ba
	xor r14d, r14d
	cmp r8d, r9d
	setbe r14b
	shl ecx, 16
	shl ebx, 8
	mov edi, dword ptr [rbp - 80]
	shl edi, 16
	shl r14d, 24
	add r14d, 4278190080
	movd xmm0, r10d
	pinsrd xmm0, edx, 1
	pinsrd xmm0, dword ptr [rbp - 76], 2
	pinsrd xmm0, dword ptr [rbp - 68], 3
	pshufb xmm0, xmmword ptr [rip + textures_block_16c060]
	mov edx, dword ptr [rbp - 64]
	movd xmm1, ecx
	pinsrd xmm1, ebx, 1
	pinsrd xmm1, edi, 2
	pinsrd xmm1, r14d, 3
	shl edx, 8
	movd xmm2, dword ptr [rbp - 44]
	pinsrd xmm2, r11d, 1
	pinsrd xmm2, dword ptr [rbp - 72], 2
	pinsrd xmm2, edx, 3
	por xmm2, xmm1
	movdqa xmm1, xmmword ptr [rip + textures_block_16bee0]
	pinsrd xmm1, dword ptr [rbp - 60], 3
	por xmm2, xmm0
	por xmm1, xmm2
	movdqa xmmword ptr [rbp - 112], xmm1
	xor ecx, ecx
.L671a2:
	mov edx, eax
	shr edx, cl
	and edx, 3
	mov edx, dword ptr [rbp + 4*rdx - 112]
	mov dword ptr [rsi + 2*rcx], edx
	add rcx, 2
	cmp rcx, 32
	jne .L671a2
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size decode_bc1_color_block_67013, . - decode_bc1_color_block_67013
.endif

// Decodes the BC7 block at a given column and row.
.ifndef FROM_C_decode_surface_bc7_block
	.section .text.decode_surface_bc7_block,"ax",@progbits
	.globl decode_surface_bc7_block
	.type decode_surface_bc7_block,@function
decode_surface_bc7_block:
	push rbp
	mov rbp, rsp
	movsxd rax, edx
	mov edx, dword ptr [rdi]
	lea r8d, [rdx + 3]
	add edx, 6
	test r8d, r8d
	cmovns edx, r8d
	sar edx, 2
	movsxd rdx, edx
	imul rdx, rax
	movsxd rax, esi
	add rax, rdx
	shl rax, 4
	add rax, qword ptr [rdi + 8]
	mov rdi, rax
	mov rsi, rcx
	pop rbp
	jmp decode_bc7_block
	.size decode_surface_bc7_block, . - decode_surface_bc7_block
.endif

// Forwards to the tiled offset calculation with a size flag.
.ifndef FROM_C_compute_block_swizzle_offset
	.section .text.compute_block_swizzle_offset,"ax",@progbits
	.globl compute_block_swizzle_offset
	.type compute_block_swizzle_offset,@function
compute_block_swizzle_offset:
	xor r11d, r11d
	cmp ecx, 8
	sete cl
	jne .L6726f
	mov eax, edi
	and eax, 1
	mov r9d, edi
	and r9d, 6
	lea eax, [rax + 4*r9]
	mov r9d, esi
	and r9d, 3
	lea eax, [rax + 2*r9]
	mov r10d, 5
	.byte 0xeb,0x16
.L6726f:
	mov eax, esi
	and eax, 3
	mov r9d, edi
	and r9d, 3
	lea eax, [rax + 4*r9]
	mov r10d, 4
	.size compute_block_swizzle_offset, . - compute_block_swizzle_offset
.endif

// Builds a tiled address by interleaving coordinate bits.
.ifndef FROM_C_interleave_swizzle_bits
	.section .text.interleave_swizzle_bits,"ax",@progbits
	.globl interleave_swizzle_bits
	.type interleave_swizzle_bits,@function
interleave_swizzle_bits:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea r9d, [2*r8 + 4]
	mov r11b, cl
	mov r8d, 2
.L6729d:
	xor ebx, ebx
	bt esi, r8d
	setb bl
	mov ecx, r10d
	shl ebx, cl
	lea ecx, [r11 + r8]
	xor r14d, r14d
	bt edi, ecx
	setb r14b
	lea ecx, [r10 + 1]
	shl r14d, cl
	or eax, ebx
	or eax, r14d
	inc r8d
	add r10d, 2
	cmp r9d, r8d
	jne .L6729d
	or r11d, r9d
	mov ecx, r9d
	shr esi, cl
	mov ecx, r11d
	shr edx, cl
	imul edx, esi
	shr edi, cl
	add edi, edx
	shl edi, cl
	mov ecx, r9d
	shl edi, cl
	add eax, edi
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	.size interleave_swizzle_bits, . - interleave_swizzle_bits
.endif

// Reads and checks the table of a PS5 texture store.
.ifndef FROM_C_open_texture_store
	.section .text.open_texture_store,"ax",@progbits
	.globl open_texture_store
	.type open_texture_store,@function
open_texture_store:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov r14, r8
	mov rax, rdx
	mov r15, rsi
	mov rbx, rdi
	lea rdx, [rbp - 144]
	mov qword ptr [rbp - 120], rcx
	mov rdi, rcx
	xor esi, esi
	mov ecx, 16
	mov qword ptr [rbp - 112], rax
	call rax
	cmp rax, 16
	jne .L6752b
	cmp dword ptr [rbp - 144], 1179669573
	jne .L67534
	cmp dword ptr [rbp - 140], 624
	jne .L67534
	mov r13d, dword ptr [rbp - 136]
	test r13d, r13d
	je .L67534
	cmp r13d, 1048577
	jae .L67534
	mov qword ptr [rbp - 152], r15
	mov qword ptr [rbp - 104], rbx
	lea rax, [8*r13]
	lea r15, [rax + 2*rax]
	xorps xmm0, xmm0
	lea r12, [rbp - 96]
	movaps xmmword ptr [r12], xmm0
	mov qword ptr [r12 + 16], 0
	mov rdi, r12
	mov rsi, r15
	call initialize_byte_vector
	mov rdi, qword ptr [r12 + 8]
	lea rbx, [rdi + r15]
	xor esi, esi
	mov rdx, r15
	call memset
	mov qword ptr [r12 + 8], rbx
	mov rdx, qword ptr [r12]
	sub rbx, rdx
	je .L67420
	xor r15d, r15d
	xor r12d, r12d
.L673d1:
	add rbx, r15
	mov eax, 65536
	cmp rbx, rax
	cmovae rbx, rax
	lea rsi, [r12 + 16]
	add rdx, r12
	mov rdi, qword ptr [rbp - 120]
	mov ecx, ebx
	call qword ptr [rbp - 112]
	cmp rax, rbx
	jne .L67555
	test r14, r14
	je .L67402
	call r14
.L67402:
	add r12, 65536
	mov rdx, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 88]
	sub rbx, rdx
	add r15, -65536
	cmp r12, rbx
	jb .L673d1
.L67420:
	lea rbx, [rbp - 64]
	mov rdi, rbx
	mov rsi, r13
	call resize_store_entry_vector
	mov rax, r13
	shl rax, 4
	mov r14d, 4294967295
	xor ecx, ecx
	mov rdi, qword ptr [rbx]
	mov edx, 2097151
	xor esi, esi
.L67448:
	mov r8, qword ptr [rbp - 96]
	mov r9d, dword ptr [r8 + 2*rsi + 8]
	and r9d, edx
	mov r8, qword ptr [r8 + 2*rsi]
	mov qword ptr [rdi + rcx], 0
	mov qword ptr [rdi + rcx + 8], r8
	mov dword ptr [rdi + rcx + 16], r9d
	mov rdi, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 96]
	add r8, rax
	mov r8, qword ptr [rsi + r8]
	mov qword ptr [rdi + rcx], r8
	mov rdi, qword ptr [rbp - 64]
	mov r8d, dword ptr [rdi + rcx + 16]
	cmp r8d, r14d
	cmovb r14d, r8d
	add rsi, 8
	add rcx, 24
	dec r13
	jne .L67448
	mov rsi, qword ptr [rbp - 56]
	mov rax, rsi
	sub rax, rdi
	sar rax, 3
	movabs rcx, -6148914691236517205
	imul rcx, rax
	bsr rax, rcx
	xor eax, 63
	add eax, eax
	xor rax, 126
	xor edx, edx
	cmp rsi, rdi
	cmovne rdx, rax
	mov ecx, 1
	call sort_store_entries
	mov r15, qword ptr [rbp - 152]
	mov rax, qword ptr [rbp - 112]
	mov qword ptr [r15], rax
	mov rax, qword ptr [rbp - 120]
	mov qword ptr [r15 + 8], rax
	mov rdi, qword ptr [r15 + 24]
	test rdi, rdi
	mov rbx, qword ptr [rbp - 104]
	je .L67502
	mov qword ptr [r15 + 32], rdi
	call operator_delete
.L67502:
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [r15 + 24], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r15 + 40], rax
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 48], 0
	test r14d, r14d
	je .L6756a
	xor eax, eax
	jmp .L67587
.L6752b:
	lea rsi, [rip + aTheStoreCannot]
	jmp .L6753b
.L67534:
	lea rsi, [rip + aNotATextureSto]
.L6753b:
	mov rdi, rbx
	call string_assign_from_cstring
.L67543:
	mov rax, rbx
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L67555:
	lea rsi, [rip + aItsTableCannot]
	mov rbx, qword ptr [rbp - 104]
	mov rdi, rbx
	call string_assign_from_cstring
	jmp .L675ac
.L6756a:
	mov rax, qword ptr [rbp - 88]
	mov ecx, dword ptr [rbp - 132]
	sub rax, qword ptr [rbp - 96]
	add rax, rcx
	add rax, 4111
	and rax, -4096
.L67587:
	mov qword ptr [r15 + 16], rax
	lea rsi, [rip + data_15b0c2]
	mov rdi, rbx
	call string_assign_from_cstring
	mov rdi, qword ptr [rbp - 64]
	test rdi, rdi
	je .L675ac
	mov qword ptr [rbp - 56], rdi
	call operator_delete
.L675ac:
	mov rdi, qword ptr [rbp - 96]
	test rdi, rdi
	je .L67543
	mov qword ptr [rbp - 88], rdi
	call operator_delete
	jmp .L67543
	.size open_texture_store, . - open_texture_store
.endif

// Returns when the table is empty, else searches it.
.ifndef FROM_C_find_store_entry_start
	.section .text.find_store_entry_start,"ax",@progbits
	.globl find_store_entry_start
	.type find_store_entry_start,@function
find_store_entry_start:
	mov rcx, qword ptr [rdi + 24]
	mov rax, qword ptr [rdi + 32]
	mov rdx, rax
	sub rdx, rcx
	.byte 0x74,0x4c
	.size find_store_entry_start, . - find_store_entry_start
.endif

// Binary search of the sorted 24-byte entries for a hash.
.ifndef FROM_C_search_store_entry_by_hash
	.section .text.search_store_entry_by_hash,"ax",@progbits
	.globl search_store_entry_by_hash
	.type search_store_entry_by_hash,@function
search_store_entry_by_hash:
	push rbp
	mov rbp, rsp
	sar rdx, 3
	movabs rdi, -6148914691236517205
	imul rdi, rdx
	mov rdx, rdi
.L6765f:
	shr rdx
	lea r8, [rdx + 2*rdx]
	cmp qword ptr [rcx + 8*r8], rsi
	jae .L6767a
	not rdx
	add rdx, rdi
	lea rcx, [rcx + 8*r8]
	add rcx, 24
.L6767a:
	mov rdi, rdx
	test rdx, rdx
	jne .L6765f
	cmp rcx, rax
	je .L67695
	xor eax, eax
	cmp qword ptr [rcx], rsi
	cmove rax, rcx
	jmp .L67697
	.globl inside_67692
inside_67692:
	xor eax, eax
	ret
.L67695:
	xor eax, eax
.L67697:
	pop rbp
	ret
	int3
	.size search_store_entry_by_hash, . - search_store_entry_by_hash
.endif

// Turns an entry's packed fields into size and format information.
.ifndef FROM_C_parse_texture_entry_header
	.section .text.parse_texture_entry_header,"ax",@progbits
	.globl parse_texture_entry_header
	.type parse_texture_entry_header,@function
parse_texture_entry_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov r14d, dword ptr [rsi + 8]
	mov r15d, dword ptr [rsi + 12]
	mov r9d, r15d
	and r9d, 7
	mov r8d, r14d
	shr r8d, 28
	lea eax, [r9 + r8]
	cmp eax, 1
	adc r8d, r9d
	mov r13d, r15d
	shr r13d, 3
	and r13d, 127
	pxor xmm0, xmm0
	movdqa xmmword ptr [rbp - 96], xmm0
	movdqa xmmword ptr [rbp - 112], xmm0
	mov qword ptr [rbp - 80], 0
	xor eax, eax
	lea ecx, [r13 - 71]
	cmp ecx, 28
	ja .L677f5
	mov r10d, 402653891
	bt r10d, ecx
	jae .L677f5
	mov r10d, r15d
	and r10d, 8387584
	xor eax, eax
	cmp r10d, 2097152
	jne .L677f5
	shr r15d, 24
	and r15d, 15
	cmp r15d, 3
	ja .L677f5
	mov qword ptr [rbp - 48], rsi
	mov qword ptr [rbp - 56], rdi
	mov qword ptr [rbp - 64], rdx
	mov eax, 16383
	mov r12d, r14d
	and r12d, eax
	inc r12d
	shr r14d, 14
	and r14d, eax
	inc r14d
	xor eax, eax
	cmp ecx, 2
	setae al
	cmp r13d, 80
	lea eax, [8*rax + 8]
	mov ebx, 8
	cmovne ebx, eax
	lea rax, [rbp - 120]
	lea r10, [rbp - 112]
	mov edi, ebx
	mov esi, r15d
	mov edx, r12d
	mov ecx, r14d
	push rax
	push r10
	call compute_tiled_texture_offset
	add rsp, 16
	mov ecx, eax
	xor eax, eax
	test cl, cl
	je .L677f5
	mov rcx, qword ptr [rbp - 96]
	cmp rcx, 33554432
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 48]
	ja .L677f5
	mov eax, dword ptr [rdx + 16]
	shl rax, 12
	mov rdx, qword ptr [rbp - 104]
	add rdx, qword ptr [rdi + 16]
	add rdx, rax
	test r15d, r15d
	mov dword ptr [rsi], r12d
	mov dword ptr [rsi + 4], r14d
	mov dword ptr [rsi + 8], r13d
	mov dword ptr [rsi + 12], ebx
	sete byte ptr [rsi + 16]
	movdqu xmm0, xmmword ptr [rbp - 88]
	psrld xmm0, 2
	movdqu xmmword ptr [rsi + 20], xmm0
	mov qword ptr [rsi + 40], rdx
	mov qword ptr [rsi + 48], rcx
	mov al, 1
.L677f5:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size parse_texture_entry_header, . - parse_texture_entry_header
.endif

// Gathers the store entries that fall inside a given range.
.ifndef FROM_C_collect_store_entries_in_range
	.section .text.collect_store_entries_in_range,"ax",@progbits
	.globl collect_store_entries_in_range
	.type collect_store_entries_in_range,@function
collect_store_entries_in_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov r13, qword ptr [rdi + 24]
	mov qword ptr [rbp - 56], rdi
	mov r15, qword ptr [rdi + 32]
	cmp r13, r15
	je .L6797b
	mov r12, rcx
	mov r14, rdx
	mov rbx, rsi
	add r14, rsi
	lea rax, [rcx + 16]
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 72], rsi
.L67842:
	mov eax, dword ptr [r13 + 16]
	shl rax, 12
	cmp rax, r14
	jae .L6796e
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r13
	lea rdx, [rbp - 128]
	call parse_texture_entry_header
	test al, al
	je .L6796e
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 56]
	sub rax, qword ptr [rcx + 16]
	cmp rax, r14
	jae .L6796e
	add rax, qword ptr [rbp - 80]
	cmp rax, rbx
	jbe .L6796e
	mov rbx, qword ptr [r12 + 8]
	mov rax, qword ptr [r12 + 16]
	cmp rbx, rax
	jae .L678ac
	mov rax, qword ptr [r13]
	mov qword ptr [rbx], rax
	add rbx, 8
	jmp .L67965
.L678ac:
	mov qword ptr [rbp - 48], r12
	mov rdi, qword ptr [r12]
	mov r12, rbx
	sub r12, rdi
	sar r12, 3
	lea rcx, [r12 + 1]
	mov rdx, rcx
	shr rdx, 61
	jne .L6798a
	sub rax, rdi
	mov rsi, rax
	sar rsi, 2
	cmp rsi, rcx
	cmovbe rsi, rcx
	movabs rcx, 9223372036854775800
	cmp rax, rcx
	movabs rax, 2305843009213693951
	cmovae rsi, rax
	test rsi, rsi
	je .L67917
	mov rdi, qword ptr [rbp - 64]
	call allocate_pointer_vector
	mov rcx, qword ptr [rbp - 48]
	mov rdi, qword ptr [rcx]
	mov rbx, qword ptr [rcx + 8]
	jmp .L6791b
.L67917:
	xor eax, eax
	xor edx, edx
.L6791b:
	lea rcx, [rax + 8*r12]
	mov rsi, qword ptr [r13]
	mov qword ptr [rcx], rsi
.L67926:
	cmp rbx, rdi
	je .L6793d
	mov rsi, qword ptr [rbx - 8]
	add rbx, -8
	mov qword ptr [rcx - 8], rsi
	add rcx, -8
	jmp .L67926
.L6793d:
	lea rdx, [rax + 8*rdx]
	lea rbx, [rax + 8*r12]
	add rbx, 8
	mov r12, qword ptr [rbp - 48]
	mov qword ptr [r12], rcx
	mov qword ptr [r12 + 8], rbx
	mov qword ptr [r12 + 16], rdx
	test rdi, rdi
	je .L67965
	call operator_delete
.L67965:
	mov qword ptr [r12 + 8], rbx
	mov rbx, qword ptr [rbp - 72]
.L6796e:
	add r13, 24
	cmp r13, r15
	jne .L67842
.L6797b:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6798a:
	mov rdi, qword ptr [rbp - 48]
	call throw_entry_vector_length_error
	int3
	.size collect_store_entries_in_range, . - collect_store_entries_in_range
.endif

// Loads and decodes one picture from the texture store.
.ifndef FROM_C_read_store_picture
	.section .text.read_store_picture,"ax",@progbits
	.globl read_store_picture
	.type read_store_picture,@function
read_store_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov r14, r9
	mov r12, r8
	mov r13, rcx
	mov r15, rsi
	mov rbx, rdi
	mov rdi, rsi
	mov rsi, rdx
	call find_store_entry_start
	test rax, rax
	je .L67a34
	lea rdx, [rbp - 240]
	mov rdi, r15
	mov rsi, rax
	call parse_texture_entry_header
	test al, al
	je .L67a3d
	mov qword ptr [rbp - 72], r13
	mov qword ptr [rbp - 104], r12
	mov r12, qword ptr [rbp - 192]
	pxor xmm0, xmm0
	movdqa xmmword ptr [rbp - 128], xmm0
	mov qword ptr [rbp - 112], 0
	test r12, r12
	mov qword ptr [rbp - 136], rbx
	je .L67a51
	lea r13, [rbp - 128]
	mov rdi, r13
	mov rsi, r12
	call initialize_byte_vector
	mov rdi, qword ptr [r13 + 8]
	lea r15, [rdi + r12]
	xor esi, esi
	mov rdx, r12
	call memset
	mov qword ptr [r13 + 8], r15
	mov rdx, qword ptr [r13]
	jmp .L67a56
.L67a34:
	lea rsi, [rip + aNoSuchPicture]
	jmp .L67a44
.L67a3d:
	lea rsi, [rip + aAPictureOfAKin]
.L67a44:
	mov rdi, rbx
	call string_assign_from_cstring
	jmp .L67f56
.L67a51:
	xor edx, edx
	xor r15d, r15d
.L67a56:
	sub r15, rdx
	je .L67ab9
	xor r13d, r13d
	mov ebx, 65536
	xor r12d, r12d
.L67a66:
	add r15, r13
	cmp r15, rbx
	cmovae r15, rbx
	mov rsi, qword ptr [rbp - 200]
	add rsi, r12
	add rdx, r12
	mov rdi, qword ptr [rbp + 16]
	mov ecx, r15d
	call r14
	cmp rax, r15
	jne .L67f2e
	mov rax, qword ptr [rbp - 104]
	test rax, rax
	je .L67a9b
	call rax
.L67a9b:
	add r12, 65536
	mov rdx, qword ptr [rbp - 128]
	mov r15, qword ptr [rbp - 120]
	sub r15, rdx
	add r13, -65536
	cmp r12, r15
	jb .L67a66
.L67ab9:
	mov eax, dword ptr [rbp - 240]
	mov rdi, qword ptr [rbp - 72]
	mov dword ptr [rdi], eax
	mov ebx, dword ptr [rbp - 236]
	mov dword ptr [rdi + 4], ebx
	lea ecx, [rax + 3]
	add eax, 6
	test ecx, ecx
	mov qword ptr [rbp - 160], rax
	cmovs ecx, eax
	sar ecx, 2
	add ebx, 3
	mov edx, ebx
	shr edx, 2
	lea r14, [rdi + 8]
	mov qword ptr [rbp - 96], rcx
	mov rax, rcx
	mov qword ptr [rbp - 152], rdx
	imul rax, rdx
	shl rax, 4
	mov rcx, qword ptr [rdi + 8]
	mov rdx, qword ptr [rdi + 16]
	sub rdx, rcx
	mov rsi, rax
	sub rsi, rdx
	jbe .L67b22
	mov rdi, r14
	call vector_append_zero_bytes
	jmp .L67b2b
.L67b22:
	jae .L67b2b
	add rcx, rax
	mov qword ptr [rdi + 16], rcx
.L67b2b:
	lea rsi, [rip + data_15b0c2]
	cmp ebx, 4
	jb .L67f35
	mov qword ptr [rbp - 72], r14
	mov eax, dword ptr [rbp - 212]
	mov qword ptr [rbp - 184], rax
	mov eax, dword ptr [rbp - 208]
	mov qword ptr [rbp - 144], rax
	mov eax, dword ptr [rbp - 220]
	mov dword ptr [rbp - 84], eax
	movsxd r15, dword ptr [rbp - 228]
	mov al, byte ptr [rbp - 224]
	mov byte ptr [rbp - 41], al
	mov eax, dword ptr [rbp - 232]
	mov ecx, eax
	and ecx, -2
	mov dword ptr [rbp - 80], ecx
	mov qword ptr [rbp - 168], rax
	add eax, -71
	mov dword ptr [rbp - 76], eax
	mov rax, qword ptr [rbp - 96]
	cmp eax, 2
	mov ecx, 1
	cmovae ecx, eax
	mov qword ptr [rbp - 176], rcx
	xor eax, eax
	mov qword ptr [rbp - 64], rax
.L67ba9:
	cmp dword ptr [rbp - 160], 7
	jb .L67eff
	mov rax, qword ptr [rbp - 144]
	mov r12, qword ptr [rbp - 64]
	lea r14d, [rax + r12]
	imul r12, qword ptr [rbp - 96]
	xor r13d, r13d
.L67bcd:
	xor r8d, r8d
	cmp byte ptr [rbp - 41], 0
	setne r8b
	mov rax, qword ptr [rbp - 184]
	lea edi, [rax + r13]
	mov esi, r14d
	mov edx, dword ptr [rbp - 84]
	mov ecx, r15d
	call compute_block_swizzle_offset
	mov edi, eax
	imul rdi, r15
	add rdi, qword ptr [rbp - 128]
	lea rbx, [r12 + r13]
	shl rbx, 4
	mov rax, qword ptr [rbp - 72]
	add rbx, qword ptr [rax]
	cmp dword ptr [rbp - 80], 98
	jne .L67c1d
	movdqu xmm0, xmmword ptr [rdi]
	movdqu xmmword ptr [rbx], xmm0
	jmp .L67eef
.L67c1d:
	cmp dword ptr [rbp - 76], 1
	ja .L67c34
	lea rsi, [rbp - 320]
	call decode_bc1_color_block_67013
	jmp .L67df8
.L67c34:
	mov ecx, dword ptr [rdi + 2]
	movzx eax, word ptr [rdi + 6]
	shl rax, 32
	or rax, rcx
	movzx ecx, byte ptr [rdi]
	movzx edx, byte ptr [rdi + 1]
	xor esi, esi
	movdqa xmm5, xmmword ptr [rip + block_16ba20]
	movdqa xmm6, xmmword ptr [rip + textures_block_16bb00]
	movdqa xmm7, xmmword ptr [rip + textures_block_16b110]
	movdqa xmm8, xmmword ptr [rip + textures_block_16b7e0]
	movdqa xmm9, xmmword ptr [rip + textures_block_16b3f0]
	movdqa xmm10, xmmword ptr [rip + block_16c1d0]
	movdqa xmm1, xmmword ptr [rip + textures_block_16b3a0]
.L67c86:
	mov r8d, eax
	mov r9d, ecx
	and r8d, 7
	je .L67d11
	mov r9d, edx
	cmp r8d, 1
	je .L67d11
	cmp cl, dl
	jbe .L67cd0
	mov r9d, 8
	sub r9d, r8d
	imul r9d, ecx
	dec r8d
	imul r8d, edx
	add r8d, r9d
	imul r9, r8, 613566757
	shr r9, 32
	sub r8d, r9d
	shr r8d
	add r8d, r9d
	shr r8d, 2
	jmp .L67d0e
.L67cd0:
	cmp r8d, 6
	je .L67ce4
	cmp r8d, 7
	jne .L67ce9
	mov r9d, 255
	jmp .L67d11
.L67ce4:
	xor r9d, r9d
	jmp .L67d11
.L67ce9:
	mov r9d, 6
	sub r9d, r8d
	imul r9d, ecx
	dec r8d
	imul r8d, edx
	add r8d, r9d
	mov r9d, 3435973837
	imul r8, r9
	shr r8, 34
.L67d0e:
	mov r9d, r8d
.L67d11:
	mov byte ptr [rbp + rsi - 256], r9b
	inc rsi
	shr rax, 3
	cmp rsi, 16
	jne .L67c86
	cmp dword ptr [rbp - 168], 80
	jne .L67d60
	xor eax, eax
.L67d35:
	pmovzxbd xmm0, dword ptr [rbp + rax - 256]
	pslld xmm0, 24
	por xmm0, xmm1
	movdqa xmmword ptr [rbp + 4*rax - 320], xmm0
	add rax, 4
	cmp rax, 16
	jne .L67d35
	jmp .L67e2b
.L67d60:
	mov rax, qword ptr [rdi + 8]
	mov qword ptr [rbp - 56], rax
	mov ecx, eax
	shr ecx, 16
	cmp ax, cx
	ja .L67dab
	mov word ptr [rbp - 56], cx
	mov word ptr [rbp - 54], ax
	mov eax, 85
	mov ecx, 0
	cmove eax, ecx
	movd xmm0, eax
	punpcklbw xmm0, xmm0
	pshuflw xmm0, xmm0, 0
	movd xmm1, dword ptr [rbp - 52]
	pxor xmm1, xmm0
	movd dword ptr [rbp - 52], xmm1
	jne .L67dab
	mov dword ptr [rbp - 52], 0
.L67dab:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 320]
	call decode_bc1_color_block_67013
	xor eax, eax
	movdqa xmm2, xmmword ptr [rip + textures_block_16b3a0]
.L67dc5:
	movdqa xmm0, xmmword ptr [rbp + 4*rax - 320]
	pand xmm0, xmm2
	pmovzxbd xmm1, dword ptr [rbp + rax - 256]
	pslld xmm1, 24
	por xmm1, xmm0
	movdqa xmmword ptr [rbp + 4*rax - 320], xmm1
	add rax, 4
	cmp rax, 16
	jne .L67dc5
.L67df8:
	movdqa xmm5, xmmword ptr [rip + block_16ba20]
	movdqa xmm6, xmmword ptr [rip + textures_block_16bb00]
	movdqa xmm7, xmmword ptr [rip + textures_block_16b110]
	movdqa xmm8, xmmword ptr [rip + textures_block_16b7e0]
	movdqa xmm9, xmmword ptr [rip + textures_block_16b3f0]
	movdqa xmm10, xmmword ptr [rip + block_16c1d0]
.L67e2b:
	xor eax, eax
.L67e2d:
	movdqa xmm0, xmmword ptr [rbp + 4*rax - 320]
	movdqa xmm2, xmm0
	psrld xmm2, 24
	movdqa xmm1, xmm0
	pand xmm1, xmm5
	movdqa xmm4, xmm0
	pshufb xmm4, xmm6
	pmaddwd xmm4, xmm2
	pshufb xmm4, xmm7
	paddw xmm4, xmm8
	pmulhuw xmm4, xmm9
	psrlw xmm4, 7
	pxor xmm3, xmm3
	punpcklwd xmm3, xmm4
	movdqa xmm4, xmm0
	psrlw xmm4, 8
	pmaddwd xmm4, xmm2
	pshufb xmm4, xmm7
	paddw xmm4, xmm8
	pmulhuw xmm4, xmm9
	psrlw xmm4, 7
	pmovzxwd xmm4, xmm4
	pslld xmm4, 8
	pand xmm0, xmm10
	pmaddwd xmm0, xmm2
	pshufb xmm0, xmm7
	paddw xmm0, xmm8
	pmulhuw xmm0, xmm9
	psrlw xmm0, 7
	pmovzxwd xmm0, xmm0
	por xmm0, xmm1
	por xmm0, xmm3
	por xmm0, xmm4
	movdqa xmmword ptr [rbp + 4*rax - 320], xmm0
	add rax, 4
	cmp rax, 16
	jne .L67e2d
	lea rdi, [rbp - 320]
	mov rsi, rbx
	call encode_bc_texture_block
.L67eef:
	inc r13
	cmp r13, qword ptr [rbp - 176]
	jne .L67bcd
.L67eff:
	mov rax, qword ptr [rbp - 104]
	test rax, rax
	je .L67f0a
	call rax
.L67f0a:
	mov rcx, qword ptr [rbp - 64]
	inc rcx
	mov rax, rcx
	mov qword ptr [rbp - 64], rcx
	cmp rcx, qword ptr [rbp - 152]
	jne .L67ba9
	lea rsi, [rip + data_15b0c2]
	jmp .L67f35
.L67f2e:
	lea rsi, [rip + aTheStoreCannot]
.L67f35:
	mov rbx, qword ptr [rbp - 136]
	mov rdi, rbx
	call string_assign_from_cstring
	mov rdi, qword ptr [rbp - 128]
	test rdi, rdi
	je .L67f56
	mov qword ptr [rbp - 120], rdi
	call operator_delete
.L67f56:
	mov rax, rbx
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size read_store_picture, . - read_store_picture
.endif

// Returns the channel bit counts of a BC7 block mode.
.ifndef FROM_C_get_bc7_mode_precision
	.section .text.get_bc7_mode_precision,"ax",@progbits
	.globl get_bc7_mode_precision
	.type get_bc7_mode_precision,@function
get_bc7_mode_precision:
	push rbp
	mov rbp, rsp
	xor eax, eax
	lea rcx, [rip + textures_data_186800]
.L67f89:
	movzx edx, byte ptr [rdi]
	lea rdx, [rax + 4*rdx]
	mov dl, byte ptr [rcx + rdx]
	mov byte ptr [rsi + rax], dl
	inc rax
	cmp rax, 4
	jne .L67f89
	movzx eax, byte ptr [rdi + 2]
	test rax, rax
	je .L67fb8
	dec eax
	mov cl, byte ptr [rsi + 3]
	mov dl, byte ptr [rsi + rax]
	mov byte ptr [rsi + 3], dl
	mov byte ptr [rsi + rax], cl
	jmp .L67fcc
.L67fb8:
	movzx eax, byte ptr [rdi]
	cmp eax, 7
	ja .L67fcc
	mov ecx, 203
	bt ecx, eax
	jae .L67fcc
	inc byte ptr [rsi]
.L67fcc:
	pop rbp
	ret
	.size get_bc7_mode_precision, . - get_bc7_mode_precision
.endif

// Returns the bit mask of anchor pixels for a partition.
.ifndef FROM_C_get_bc7_anchor_mask
	.section .text.get_bc7_anchor_mask,"ax",@progbits
	.globl get_bc7_anchor_mask
	.type get_bc7_anchor_mask,@function
get_bc7_anchor_mask:
	push rbp
	mov rbp, rsp
	movzx edx, byte ptr [rdi + 1]
	and edx, 63
	movzx eax, byte ptr [rdi]
	lea rcx, [rip + textures_data_16d010]
	movzx ecx, byte ptr [rax + rcx]
	cmp ecx, 3
	je .L68009
	mov ax, 1
	cmp ecx, 2
	jne .L6802a
	lea rax, [rip + textures_data_19e500]
	mov cl, byte ptr [rdx + rax]
	mov eax, 1
	bts eax, ecx
	jmp .L6802a
.L68009:
	lea rax, [rip + textures_data_19e580]
	mov cl, byte ptr [rdx + rax]
	mov eax, 1
	shl eax, cl
	lea rcx, [rip + textures_data_19e540]
	mov cl, byte ptr [rdx + rcx]
	bts eax, ecx
	or eax, 1
.L6802a:
	pop rbp
	ret
	.size get_bc7_anchor_mask, . - get_bc7_anchor_mask
.endif

// Reads the next bits from a 128-bit block.
.ifndef FROM_C_read_bc7_block_bits
	.section .text.read_bc7_block_bits,"ax",@progbits
	.globl read_bc7_block_bits
	.type read_bc7_block_bits,@function
read_bc7_block_bits:
	push rbp
	mov rbp, rsp
	xor eax, eax
	mov edx, dword ptr [rdi + 16]
	test esi, esi
	je .L68079
	cmp edx, 127
	ja .L68079
	cmp edx, 64
	jb .L6804e
	mov rax, qword ptr [rdi + 8]
	mov ecx, edx
	shr rax, cl
	jmp .L68067
.L6804e:
	mov rax, qword ptr [rdi]
	test rdx, rdx
	je .L68067
	mov ecx, edx
	shr rax, cl
	mov r8, qword ptr [rdi + 8]
	neg cl
	shl r8, cl
	or rax, r8
.L68067:
	mov r8, -1
	mov ecx, esi
	shl r8, cl
	not r8d
	and eax, r8d
.L68079:
	add esi, edx
	mov dword ptr [rdi + 16], esi
	pop rbp
	ret
	.size read_bc7_block_bits, . - read_bc7_block_bits
.endif

// Makes a texture from a file or game picture request.
.ifndef FROM_C_createTexture
	.section .text.createTexture,"ax",@progbits
	.globl createTexture
	.type createTexture,@function
createTexture:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 928
	test rdi, rdi
	je .L71ad5
	mov rbx, rdi
	lea rsi, [rbp - 20]
	call request_game_picture_by_text
	test al, al
	je .L71ae0
.L71acc:
	mov r14d, dword ptr [rbp - 20]
	jmp .L71bdf
.L71ad5:
	mov r14d, 4294967295
	jmp .L71bdf
.L71ae0:
	mov r14d, 4294967295
	lea r8, [rbp - 944]
	mov edi, 65001
	xor esi, esi
	mov rdx, rbx
	mov ecx, 4294967295
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	jle .L71bdf
	lea rdi, [rbp - 944]
	lea rsi, [rbp - 416]
	mov edx, 260
	call translate_windows_path
	test al, al
	je .L71bdf
	lea rdi, [rbp - 416]
	call find_written_file
	test rax, rax
	je .L71b4e
	mov rcx, rax
	mov eax, 4294967295
	cmp dword ptr [rcx + 112], 0
	jne .L71b5a
.L71b4e:
	lea rdi, [rbp - 416]
	call export_find_texture
.L71b5a:
	mov dword ptr [rbp - 20], eax
	lea rdi, [rbp - 944]
	lea rsi, [rbp - 144]
	call resolve_windows_path
	mov r14d, dword ptr [rbp - 20]
	test al, al
	je .L71b8d
	lea rdi, [rbp - 144]
	mov esi, r14d
	call register_game_picture
	mov r14d, eax
	mov dword ptr [rbp - 20], eax
.L71b8d:
	test r14d, r14d
	jns .L71bdf
	mov eax, dword ptr [rip + textures_int_367aac]
	cmp eax, 39
	jg .L71bdf
	inc eax
	mov dword ptr [rip + textures_int_367aac], eax
	lea rdi, [rbp - 416]
	lea rsi, [rbp - 48]
	call find_file_info
	lea rcx, [rip + aNotAPictureTha]
	lea rdx, [rip + aNoSuchFile]
	test al, al
	cmovne rdx, rcx
	lea rdi, [rip + aPicturesCreate]
	mov rsi, rbx
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L71acc
.L71bdf:
	mov eax, r14d
	add rsp, 928
	pop rbx
	pop r14
	pop rbp
	ret
	.size createTexture, . - createTexture
.endif

// Unsure: calls another function with -1 as first argument.
.ifndef FROM_C_forward_texture_search_call
	.section .text.forward_texture_search_call,"ax",@progbits
	.globl forward_texture_search_call
	.type forward_texture_search_call,@function
forward_texture_search_call:
	push rbp
	mov rbp, rsp
	mov ecx, edx
	mov edx, esi
	mov rsi, rdi
	mov edi, 4294967295
	pop rbp
	jmp upload_picture_pixels
	.size forward_texture_search_call, . - forward_texture_search_call
.endif

// Returns false for a negative id, else checks it.
.ifndef FROM_C_check_texture_id_start
	.section .text.check_texture_id_start,"ax",@progbits
	.globl check_texture_id_start
	.type check_texture_id_start,@function
check_texture_id_start:
	test edi, edi
	.byte 0x78,0x10
	.size check_texture_id_start, . - check_texture_id_start
.endif

// True if the forwarded call returns zero or more.
.ifndef FROM_C_is_texture_call_successful
	.section .text.is_texture_call_successful,"ax",@progbits
	.globl is_texture_call_successful
	.type is_texture_call_successful,@function
is_texture_call_successful:
	push rbp
	mov rbp, rsp
	call upload_picture_pixels
	not eax
	shr eax, 31
	pop rbp
	ret
	.globl inside_71c72
inside_71c72:
	xor eax, eax
	ret
	.size is_texture_call_successful, . - is_texture_call_successful
.endif

// Unsure: thin wrapper around the texture reload function.
.ifndef FROM_C_forward_texture_refresh
	.section .text.forward_texture_refresh,"ax",@progbits
	.globl forward_texture_refresh
	.type forward_texture_refresh,@function
forward_texture_refresh:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp reload_picture_texture
	.size forward_texture_refresh, . - forward_texture_refresh
.endif

// Creates a texture from pixels up to 512 by 512.
.ifndef FROM_C_create_texture_from_pixels
	.section .text.create_texture_from_pixels,"ax",@progbits
	.globl create_texture_from_pixels
	.type create_texture_from_pixels,@function
create_texture_from_pixels:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test edx, edx
	mov ecx, 0
	cmovg rcx, rdi
	test esi, esi
	cmovle rcx, rax
	test rdi, rdi
	cmovne rdi, rcx
	mov ecx, 513
	cmp esi, ecx
	cmovge rdi, rax
	cmp edx, ecx
	cmovae rdi, rax
	pop rbp
	jmp push_draw_list_transform
	.size create_texture_from_pixels, . - create_texture_from_pixels
.endif

// Returns width and height of a texture.
.ifndef FROM_C_get_texture_size
	.section .text.get_texture_size,"ax",@progbits
	.globl get_texture_size
	.type get_texture_size,@function
get_texture_size:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor r12d, r12d
	test edi, edi
	js .L71d39
	mov rbx, r8
	mov r14, rcx
	mov r15, rdx
	mov r13, rsi
	lea rsi, [rbp - 44]
	lea rdx, [rbp - 42]
	call get_packed_texture_size
	test al, al
	je .L71d39
	test r13, r13
	je .L71d10
	movzx eax, word ptr [rbp - 44]
	mov dword ptr [r13], eax
.L71d10:
	test r15, r15
	je .L71d1c
	movzx eax, word ptr [rbp - 42]
	mov dword ptr [r15], eax
.L71d1c:
	test r14, r14
	je .L71d28
	mov dword ptr [r14], 1
.L71d28:
	mov r12d, 1
	test rbx, rbx
	je .L71d39
	mov dword ptr [rbx], 0
.L71d39:
	mov eax, r12d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_texture_size, . - get_texture_size
.endif

// Compares a text with capture.
.ifndef FROM_C_is_capture_name
	.section .text.is_capture_name,"ax",@progbits
	.globl is_capture_name
	.type is_capture_name,@function
is_capture_name:
	push rbp
	mov rbp, rsp
	lea rsi, [rip + aCapture]
	mov edx, 7
	call strncmp
	test eax, eax
	sete al
	pop rbp
	ret
	.size is_capture_name, . - is_capture_name
.endif

// Advances a pending screen capture and saves or hands over the picture.
.ifndef FROM_C_process_screen_capture
	.section .text.process_screen_capture,"ax",@progbits
	.globl process_screen_capture
	.type process_screen_capture,@function
process_screen_capture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp dword ptr [rip + textures_int_369810], 0
	je .L76e7c
	call get_game_tick_time
	mov r14d, dword ptr [rip + textures_int_369840]
	cmp r14d, 1
	je .L76e7c
	mov ebx, eax
	test r14d, r14d
	jne .L76afc
	pxor xmm1, xmm1
	mov eax, 364
	lea r15, [rip + textures_data_367b10]
	pcmpeqd xmm2, xmm2
	pxor xmm0, xmm0
.L769ec:
	movd xmm3, dword ptr [rax + r15 - 348]
	pinsrd xmm3, dword ptr [rax + r15 - 232], 1
	pinsrd xmm3, dword ptr [rax + r15 - 116], 2
	pinsrd xmm3, dword ptr [rax + r15], 3
	pcmpeqd xmm3, xmm1
	paddd xmm0, xmm3
	psubd xmm0, xmm2
	add rax, 464
	cmp rax, 7788
	jne .L769ec
	phaddd xmm0, xmm0
	phaddd xmm0, xmm0
	movd eax, xmm0
	cmp eax, 3
	jb .L76a8a
	xor r14d, r14d
	xor eax, eax
.L76a45:
	cmp dword ptr [rax + r15 + 16], 0
	je .L76a60
	lea rcx, [r15 + rax]
	test r14, r14
	je .L76a5d
	mov edx, dword ptr [rcx]
	cmp edx, dword ptr [r14]
	jge .L76a60
.L76a5d:
	mov r14, rcx
.L76a60:
	add rax, 116
	cmp rax, 7424
	jne .L76a45
	mov eax, ebx
	sub eax, dword ptr [r14 + 16]
	cmp eax, 20000
	jle .L76a8a
	lea rdi, [r14 + 20]
	call forget_written_file
	mov dword ptr [r14 + 16], 0
.L76a8a:
	xor r14d, r14d
	xor eax, eax
.L76a8f:
	mov ecx, dword ptr [rax + r15]
	test ecx, ecx
	je .L76aad
	cmp dword ptr [rax + r15 + 8], 0
	jne .L76aad
	test r14, r14
	je .L76aa9
	cmp ecx, dword ptr [r14]
	jge .L76aad
.L76aa9:
	lea r14, [r15 + rax]
.L76aad:
	add rax, 116
	cmp rax, 7424
	jne .L76a8f
	test r14, r14
	je .L76e7c
	cmp dword ptr [r14 + 8], 0
	jne .L76c48
	mov eax, ebx
	sub eax, dword ptr [r14 + 12]
	cmp eax, 10000
	jbe .L76c48
	xor edi, edi
	call set_overlay_paused
	mov dword ptr [rip + textures_int_369844], 0
	mov dword ptr [r14 + 8], 4294967295
	jmp .L76e7c
.L76afc:
	xor edi, edi
	call set_overlay_paused
	cmp r14d, 3
	jne .L76e7c
	mov r14, qword ptr [rip + block_367ae8]
	mov r15, qword ptr [rip + textures_data_367af0]
	pxor xmm0, xmm0
	movdqu xmmword ptr [rip + block_367ae8], xmm0
	mov qword ptr [rip + long_367af8], 0
	mov rdi, qword ptr [rip + textures_long_367ae0]
	call free
	mov rdi, qword ptr [rip + textures_long_369850]
	add rdi, 20
	sub r15, r14
	mov rsi, r14
	mov rdx, r15
	call write_virtual_file
	mov r12d, eax
	mov rsi, qword ptr [rip + textures_long_369850]
	add rsi, 20
	lea rax, [rip + aSaved]
	lea rdx, [rip + aNoRoomForTheFi]
	test r12b, r12b
	cmovne rdx, rax
	shr r15, 10
	mov eax, dword ptr [rip + textures_int_367b00]
	imul r10, rax, 274877907
	shr r10, 38
	cmp byte ptr [rip + textures_byte_367b04], 0
	lea rax, [rip + aAnSdrPicture]
	lea r11, [rip + aAnHdrPicture]
	cmove r11, rax
	cmp byte ptr [rip + textures_byte_367b05], 0
	lea rax, [rip + aThatChangedMea]
	lea r13, [rip + data_15b0c2]
	cmove r13, rax
	sub rsp, 8
	lea rdi, [rip + aPicturesCaptur]
	mov ecx, 1920
	mov r8d, 1080
	mov r9d, r15d
	xor eax, eax
	push r13
	push r11
	push r10
	call write_log_line_cc1cc
	add rsp, 32
	mov ecx, 4294967295
	mov rax, qword ptr [rip + textures_long_369850]
	test r12b, r12b
	je .L76c07
	or ebx, 1
	mov dword ptr [rax + 16], ebx
	mov ecx, 1
.L76c07:
	mov dword ptr [rip + textures_int_369840], 0
	mov dword ptr [rax + 8], ecx
	mov qword ptr [rip + textures_long_369850], 0
	mov dword ptr [rip + textures_int_369844], 0
	test r14, r14
	je .L76e7c
	mov rdi, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L76c48:
	pxor xmm1, xmm1
	mov eax, 364
	pcmpeqd xmm2, xmm2
	pxor xmm0, xmm0
.L76c59:
	movd xmm3, dword ptr [rax + r15 - 348]
	pinsrd xmm3, dword ptr [rax + r15 - 232], 1
	pinsrd xmm3, dword ptr [rax + r15 - 116], 2
	pinsrd xmm3, dword ptr [rax + r15], 3
	pcmpeqd xmm3, xmm1
	paddd xmm0, xmm3
	psubd xmm0, xmm2
	add rax, 464
	cmp rax, 7788
	jne .L76c59
	phaddd xmm0, xmm0
	phaddd xmm0, xmm0
	movd eax, xmm0
	cmp eax, 2
	jbe .L76cb6
	mov dword ptr [r14 + 12], ebx
	jmp .L76e7c
.L76cb6:
	cmp dword ptr [rip + textures_int_369844], 0
	jne .L76ce4
	mov eax, ebx
	or eax, 1
	mov dword ptr [rip + textures_int_369844], eax
	mov dword ptr [rip + textures_int_369848], 0
	xor edi, edi
	cmp byte ptr [r14 + 4], 0
	sete dil
	call set_overlay_paused
.L76ce4:
	cmp byte ptr [r14 + 4], 0
	je .L76df8
.L76cef:
	mov qword ptr [rip + textures_long_369850], r14
	mov dword ptr [r14 + 8], 2
	call get_game_global_pointers
	mov r12, qword ptr [rax + 64]
	lea rdx, [rip + aThePictureOnTh]
	test r12, r12
	je .L76e3d
	mov r13b, 1
	xor ebx, ebx
.L76d1c:
	mov rax, rbx
	shl rax, 5
	mov r15, qword ptr [r12 + rax]
	test r15, r15
	je .L76e22
	movzx eax, r15w
	test rax, rax
	jne .L76e22
	mov esi, 33423360
	mov rdi, r15
	call is_memory_readable
	test al, al
	je .L76e22
	lea rax, [rip + long_367ad0]
	mov qword ptr [rax + 8*rbx], r15
	mov ebx, 1
	test r13b, 1
	mov r13d, 0
	jne .L76d1c
	mov edi, 20971520
	call malloc
	test rax, rax
	je .L76e2b
	mov rbx, rax
	mov edi, 8294400
	call malloc
	mov r15, rax
	mov qword ptr [rip + textures_long_367ae0], rax
	mov rdi, rbx
	call free
	test r15, r15
	je .L76e36
	mov qword ptr [rbp - 48], 0
	cmp byte ptr [rip + textures_byte_369858], 0
	jne .L76e8b
	lea rdx, [rip + run_screen_capture_worker]
	lea r8, [rip + aAirboatPicture]
	lea rdi, [rbp - 48]
	xor esi, esi
	xor ecx, ecx
	call qword ptr [GAME_A7EA958]
	test eax, eax
	je .L76e8b
	mov rdi, qword ptr [rip + textures_long_367ae0]
	call free
	lea rdx, [rip + aTheConsoleGive]
	jmp .L76e3d
.L76df8:
	mov eax, dword ptr [rip + textures_int_369848]
	lea ecx, [rax + 1]
	mov dword ptr [rip + textures_int_369848], ecx
	cmp eax, 5
	jl .L76e7c
	mov eax, dword ptr [rip + textures_int_369844]
	sub ebx, eax
	cmp ebx, 200
	jae .L76cef
	jmp .L76e7c
.L76e22:
	lea rdx, [rip + aThePictureOnTh]
	jmp .L76e3d
.L76e2b:
	mov qword ptr [rip + textures_long_367ae0], 0
.L76e36:
	lea rdx, [rip + aTheGameHasNoMe]
.L76e3d:
	add r14, 20
	lea rdi, [rip + aPicturesCaptur_0]
	mov rsi, r14
	xor eax, eax
	call write_log_line_cc1cc
	xor edi, edi
	call set_overlay_paused
	mov rax, qword ptr [rip + textures_long_369850]
	mov dword ptr [rax + 8], 4294967295
	mov qword ptr [rip + textures_long_369850], 0
	mov dword ptr [rip + textures_int_369844], 0
.L76e7c:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L76e8b:
	mov byte ptr [rip + textures_byte_369858], 1
	mov dword ptr [rip + textures_int_369840], 1
	jmp .L76e7c
	lea rax, [rip + captureScreen]
	jmp inside_434d7
	lea rax, [rip + get_screen_capture_status]
	jmp inside_434d7
	lea rax, [rip + presentRegister]
	jmp inside_434d7
	lea rax, [rip + return_zero_fourth]
	jmp inside_434d7
	lea rax, [rip + return_zero_fifth]
	jmp inside_434d7
	lea rax, [rip + gameImageSet]
	jmp inside_434d7
	.size process_screen_capture, . - process_screen_capture
.endif

// Queues saving the screen as a PNG file.
.ifndef FROM_C_captureScreen
	.section .text.captureScreen,"ax",@progbits
	.globl captureScreen
	.type captureScreen,@function
captureScreen:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 728
	mov ebx, esi
	mov r14, rdi
	mov esi, 252
	call measure_text_length_limited
	dec rax
	cmp rax, 251
	ja .L76f3a
	mov rdi, r14
	call strlen
	cmp rax, 5
	jb .L76f3a
	lea rdi, [r14 + rax]
	add rdi, -4
	lea rsi, [rip + aPng]
	call strstr
	test eax, eax
	je .L76f75
.L76f3a:
	test r14, r14
	lea rsi, [rip + aNoName]
	cmovne rsi, r14
	lea rdi, [rip + aPicturesCaptur_0]
	lea rdx, [rip + aTheNameMustEnd]
.L76f56:
	xor r15d, r15d
.L76f59:
	xor eax, eax
	call write_log_line_cc1cc
.L76f60:
	mov eax, r15d
	add rsp, 728
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L76f75:
	xor r15d, r15d
	lea r8, [rbp - 768]
	mov edi, 65001
	xor esi, esi
	mov rdx, r14
	mov ecx, 4294967295
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	jle .L77064
	lea rdi, [rbp - 768]
	lea rsi, [rbp - 240]
	call resolve_windows_path
	test al, al
	je .L77064
	lea r15, [rbp - 240]
	mov rdi, r15
	mov esi, 47
	call strrchr
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	test rax, rax
	je .L77008
	sub rax, r15
	lea rdi, [rbp - 144]
	mov rsi, r15
	mov rdx, rax
	call memcpy_import
.L77008:
	lea rdi, [rbp - 144]
	call get_host_path_attributes
	cmp eax, 16
	jne .L77085
	xor r15d, r15d
	xor r12d, r12d
.L7701f:
	call get_file_slot_table
	cmp byte ptr [rax + r15], 1
	adc r12, 0
	add r15, 136
	cmp r15, 34816
	jne .L7701f
	cmp r12, 64
	jae .L770a6
	test r14, r14
	lea rsi, [rip + aNoName]
	cmovne rsi, r14
	lea rdi, [rip + aPicturesCaptur_0]
	lea rdx, [rip + aTooManyFilesSi]
	jmp .L76f56
.L77064:
	test r14, r14
	lea rsi, [rip + aNoName]
	cmovne rsi, r14
	lea rdi, [rip + aPicturesCaptur_0]
	lea rdx, [rip + aNoSuchFolder]
	jmp .L76f59
.L77085:
	test r14, r14
	lea rsi, [rip + aNoName]
	cmovne rsi, r14
	lea rdi, [rip + aPicturesCaptur_0]
	lea rdx, [rip + aNoSuchFolder]
	jmp .L76f56
.L770a6:
	xor r15d, r15d
	mov r13d, 12
	lea r12, [rip + textures_data_367b10]
.L770b6:
	cmp dword ptr [r13 + r12 - 12], 0
	je .L770d8
	call get_game_tick_time
	mov ecx, dword ptr [r13 + r12 - 4]
	test ecx, ecx
	jne .L770dc
	sub eax, dword ptr [r13 + r12]
	cmp eax, 10000
	jbe .L770dc
.L770d8:
	xor eax, eax
	jmp .L770e5
.L770dc:
	test ecx, 4294967293
	sete al
.L770e5:
	movzx eax, al
	add r15d, eax
	add r13, 116
	cmp r13, 7436
	jne .L770b6
	cmp r15d, 7
	jbe .L7711f
	test r14, r14
	lea rsi, [rip + aNoName]
	cmovne rsi, r14
	lea rdi, [rip + aPicturesCaptur_0]
	lea rdx, [rip + a8AreWaitingAlr]
	jmp .L76f56
.L7711f:
	mov eax, dword ptr [rip + textures_int_369810]
	lea r15d, [rax + 1]
	mov dword ptr [rip + textures_int_369810], r15d
	lea ecx, [rax + 64]
	test r15d, r15d
	cmovns ecx, r15d
	and ecx, -64
	neg ecx
	add eax, ecx
	inc eax
	cdqe
	imul rax, rax, 116
	lea r14, [r12 + rax]
	mov qword ptr [rbp - 48], rax
	lea r13, [rax + r12]
	add r13, 16
	cmp dword ptr [r13], 0
	je .L77171
	mov rax, qword ptr [rbp - 48]
	lea rdi, [rax + r12]
	add rdi, 20
	call forget_written_file
.L77171:
	call get_game_tick_time
	test ebx, ebx
	mov dword ptr [r14], r15d
	setne byte ptr [r14 + 4]
	xor ecx, ecx
	mov dword ptr [r14 + 5], ecx
	mov dword ptr [r14 + 8], ecx
	mov dword ptr [r14 + 12], eax
	mov dword ptr [r13 + 96], ecx
	xorps xmm0, xmm0
	movups xmmword ptr [r13 + 80], xmm0
	movups xmmword ptr [r13 + 64], xmm0
	movups xmmword ptr [r13 + 48], xmm0
	movups xmmword ptr [r13 + 32], xmm0
	movups xmmword ptr [r13 + 16], xmm0
	movups xmmword ptr [r13], xmm0
	mov rax, qword ptr [rbp - 48]
	lea rdi, [rax + r12]
	add rdi, 20
	lea rsi, [rbp - 240]
	call copy_string_bounded_import
	jmp .L76f60
	.size captureScreen, . - captureScreen
.endif

// Returns whether a queued capture is done, waiting or failed.
.ifndef FROM_C_get_screen_capture_status
	.section .text.get_screen_capture_status,"ax",@progbits
	.globl get_screen_capture_status
	.type get_screen_capture_status,@function
get_screen_capture_status:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, 4294967295
	test edi, edi
	jle .L7721b
	mov eax, edi
	and eax, 63
	imul r14, rax, 116
	lea r15, [rip + textures_data_367b10]
	cmp dword ptr [r14 + r15], edi
	jne .L7721b
	call get_game_tick_time
	mov ecx, dword ptr [r14 + r15 + 8]
	test ecx, ecx
	jne .L77213
	sub eax, dword ptr [r14 + r15 + 12]
	cmp eax, 10000
	ja .L7721b
.L77213:
	xor ebx, ebx
	cmp ecx, 2
	cmovne ebx, ecx
.L7721b:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_screen_capture_status, . - get_screen_capture_status
.endif

// Thread that converts and encodes captured screens.
.ifndef FROM_C_run_screen_capture_worker
	.section .text.run_screen_capture_worker,"ax",@progbits
	.globl run_screen_capture_worker
	.type run_screen_capture_worker,@function
run_screen_capture_worker:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1544
	lea r15, [rbp - 816]
	lea r14, [rbp - 1584]
	lea r13, [rip + long_367ad0]
.L772d7:
	mov eax, dword ptr [rip + textures_int_369840]
	cmp eax, 1
	jne .L774ae
	mov byte ptr [rip + textures_byte_367b05], 0
	xor r12d, r12d
.L772f0:
	mov edx, 1536
	mov rdi, r14
	xor esi, esi
	call memset
	mov rdi, qword ptr [rip + long_367ad0]
	mov rsi, r14
	call inside_6231d
	mov rdi, qword ptr [rip + textures_long_367ad8]
	mov rsi, r15
	call inside_6231d
	xor ebx, ebx
	mov dword ptr [rbp - 44], r12d
.L77323:
	mov edi, 500
	call qword ptr [GAME_A7EA628]
	mov rdi, qword ptr [rip + long_367ad0]
	mov rsi, r14
	call inside_6231d
	test al, al
	jne .L77369
	mov rdi, qword ptr [rip + textures_long_367ad8]
	mov rsi, r15
	call inside_6231d
	cmp ebx, 298
	ja .L7735f
	inc ebx
	test al, al
	je .L77323
.L7735f:
	movzx ebx, al
	dec ebx
	or ebx, 1
	jmp .L7736b
.L77369:
	xor ebx, ebx
.L7736b:
	test ebx, ebx
	mov eax, 0
	cmovle ebx, eax
	lea rax, [rbx + 2*rbx]
	shl rax, 8
	lea r15, [rax + rbp]
	add r15, -1584
	mov r12d, 39
.L7738e:
	mov edi, 400
	call qword ptr [GAME_A7EA628]
	mov rdi, qword ptr [r13 + 8*rbx]
	mov rsi, r15
	call inside_6231d
	add r12d, -1
	setb cl
	test al, al
	je .L773b6
	test cl, cl
	jne .L7738e
.L773b6:
	call get_default_file_time
	mov r12, rax
	mov rdi, qword ptr [r13 + 8*rbx]
	call check_screen_capture_samples
	mov byte ptr [rip + textures_byte_367b04], al
	mov rdi, qword ptr [r13 + 8*rbx]
	mov rdx, qword ptr [rip + textures_long_367ae0]
	movzx esi, al
	call detile_screen_capture
	call get_default_file_time
	sub rax, r12
	movabs rcx, -3689348814741910323
	mul rcx
	shr rdx, 3
	mov dword ptr [rip + textures_int_367b00], edx
	mov rdi, qword ptr [r13 + 8*rbx]
	mov rsi, r15
	call inside_6231d
	mov ecx, eax
	xor cl, 1
	mov byte ptr [rip + textures_byte_367b05], cl
	mov r12d, dword ptr [rbp - 44]
	cmp r12d, 1
	lea r15, [rbp - 816]
	ja .L77435
	inc r12d
	test al, al
	jne .L772f0
.L77435:
	mov dword ptr [rip + textures_int_369840], 2
	mov rdi, qword ptr [rip + textures_long_367ae0]
	movzx esi, byte ptr [rip + textures_byte_367b04]
	call tonemap_capture_to_rgb
	mov rsi, qword ptr [rip + textures_long_367ae0]
	mov rdi, r14
	mov edx, 1920
	mov ecx, 1080
	call inside_60618
	mov rdi, qword ptr [rip + block_367ae8]
	test rdi, rdi
	je .L77483
	mov qword ptr [rip + textures_data_367af0], rdi
	call operator_delete
.L77483:
	movaps xmm0, xmmword ptr [rbp - 1584]
	movups xmmword ptr [rip + block_367ae8], xmm0
	mov rax, qword ptr [rbp - 1568]
	mov qword ptr [rip + long_367af8], rax
	mov dword ptr [rip + textures_int_369840], 3
	jmp .L772d7
.L774ae:
	mov edi, 10000
	call qword ptr [GAME_A7EA628]
	jmp .L772d7
	.size run_screen_capture_worker, . - run_screen_capture_worker
.endif

// Deletes all picture entries and frees the vector.
.ifndef FROM_C_destroy_picture_pointer_vector
	.section .text.destroy_picture_pointer_vector,"ax",@progbits
	.globl destroy_picture_pointer_vector
	.type destroy_picture_pointer_vector,@function
destroy_picture_pointer_vector:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, qword ptr [rdi]
	test r15, r15
	je .L7fd0e
	mov rbx, rdi
	mov r14, qword ptr [rdi + 8]
	mov rdi, r15
	cmp r14, r15
	je .L7fcfb
.L7fce7:
	add r14, -8
	mov rdi, r14
	call delete_picture_entry
	cmp r14, r15
	jne .L7fce7
	mov rdi, qword ptr [rbx]
.L7fcfb:
	mov qword ptr [rbx + 8], r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L7fd0e:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size destroy_picture_pointer_vector, . - destroy_picture_pointer_vector
.endif

// Returns the texture number of a picture request, creating it once.
.ifndef FROM_C_register_game_picture
	.section .text.register_game_picture,"ax",@progbits
	.globl register_game_picture
	.type register_game_picture,@function
register_game_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov qword ptr [rbp - 72], rdi
	mov dword ptr [rbp - 56], esi
	cmp byte ptr [rip + textures_byte_383c30], 0
	je .L800a7
.L7fd5e:
	lea rdi, [rip + textures_block_383c08]
	lea r13, [rbp - 56]
	mov rsi, r13
	call find_picture_map_node
	test rax, rax
	je .L7fd7f
	mov r14d, dword ptr [rax + 20]
	jmp .L80086
.L7fd7f:
	xor eax, eax
	mov dword ptr [rbp - 48], eax
	mov dword ptr [rbp - 44], eax
	mov word ptr [rbp - 52], ax
	mov word ptr [rbp - 50], ax
	mov rbx, qword ptr [rip + block_383b90]
	mov r14, qword ptr [rip + textures_data_383b98]
	cmp rbx, r14
	je .L7fe15
	mov rdi, qword ptr [rbp - 72]
	call strlen
	mov r12, rax
	mov r15d, 4294967295
.L7fdb4:
	mov r13, qword ptr [rbx]
	movzx eax, byte ptr [r13 + 64]
	test al, 1
	je .L7fdc6
	mov rcx, qword ptr [r13 + 72]
	jmp .L7fdca
.L7fdc6:
	mov ecx, eax
	shr ecx
.L7fdca:
	cmp r12, rcx
	jne .L7fdfb
	cmp r12, -1
	je .L8009b
	test al, 1
	je .L7fde3
	mov rdi, qword ptr [r13 + 80]
	jmp .L7fde7
.L7fde3:
	lea rdi, [r13 + 65]
.L7fde7:
	mov rsi, qword ptr [rbp - 72]
	mov rdx, r12
	call strncasecmp
	test eax, eax
	jne .L7fdfb
	mov r15d, dword ptr [r13 + 20]
.L7fdfb:
	add rbx, 8
	cmp rbx, r14
	jne .L7fdb4
	mov r14d, r15d
	cmp r15d, -1
	lea r13, [rbp - 56]
	jne .L80046
.L7fe15:
	lea r14, [rbp - 96]
	mov rdi, r14
	mov rsi, qword ptr [rbp - 72]
	call string_assign_from_cstring
	lea r12, [rbp - 192]
	mov rdi, r12
	mov rsi, r14
	call read_picture_file_text
	lea rsi, [rbp - 48]
	lea rdx, [rbp - 44]
	mov rdi, r12
	call stbi_info_from_memory
	mov r14d, 4294967295
	xor ebx, ebx
	test al, al
	je .L7fecc
	mov edx, dword ptr [rbp - 48]
	test edx, edx
	jle .L7fecc
	mov ecx, dword ptr [rbp - 44]
	test ecx, ecx
	jle .L7fecc
	cmp edx, 8192
	jg .L7fecc
	cmp ecx, 8192
	jg .L7fecc
	mov edi, dword ptr [rbp - 56]
	test edi, edi
	js .L7fea6
	lea rsi, [rbp - 52]
	lea rdx, [rbp - 50]
	call get_packed_texture_size
	mov edx, dword ptr [rbp - 48]
	test al, al
	je .L7fea3
	movzx eax, word ptr [rbp - 52]
	mov ecx, dword ptr [rbp - 44]
	cmp edx, eax
	jne .L7fea6
	movzx eax, word ptr [rbp - 50]
	cmp ecx, eax
	jne .L7fea6
	xor ebx, ebx
	jmp .L7fecc
.L7fea3:
	mov ecx, dword ptr [rbp - 44]
.L7fea6:
	mov rsi, qword ptr [rip + textures_data_383b98]
	sub rsi, qword ptr [rip + block_383b90]
	shr rsi, 3
	lea rdi, [rip + textures_data_1ec2d8]
	call create_overlay_texture_entry
	mov r14d, eax
	test eax, eax
	setns bl
.L7fecc:
	test byte ptr [rbp - 192], 1
	je .L7fee1
	mov rdi, qword ptr [rbp - 176]
	call operator_delete
.L7fee1:
	test byte ptr [rbp - 96], 1
	je .L7fef0
	mov rdi, qword ptr [rbp - 80]
	call operator_delete
.L7fef0:
	test bl, bl
	je .L80046
	movsxd rax, dword ptr [rbp - 48]
	movsxd rcx, dword ptr [rbp - 44]
	imul rcx, rax
	shl rcx, 2
	add rcx, qword ptr [rip + textures_long_383c38]
	cmp rcx, 12582913
	setae dl
	mov qword ptr [rip + textures_long_383c38], rcx
	xor ebx, ebx
	lea r12, [rbp - 128]
	mov qword ptr [r12 - 64], rbx
	mov byte ptr [r12 - 56], 0
	add dl, dl
	mov byte ptr [r12 - 55], dl
	mov dword ptr [r12 - 52], ebx
	mov dword ptr [r12 - 48], eax
	mov dword ptr [r12 - 44], r14d
	mov dword ptr [r12 - 40], ebx
	xorps xmm0, xmm0
	movups xmmword ptr [r12 - 32], xmm0
	movups xmmword ptr [r12 - 16], xmm0
	mov rdi, r12
	mov rsi, qword ptr [rbp - 72]
	call string_assign_from_cstring
	mov qword ptr [r12 + 24], rbx
	mov edi, 96
	call operator_new
	movups xmm0, xmmword ptr [r12 - 64]
	movups xmm1, xmmword ptr [r12 - 52]
	movups xmmword ptr [rax], xmm0
	movups xmmword ptr [rax + 12], xmm1
	mov rcx, qword ptr [r12 - 32]
	mov qword ptr [rax + 32], rcx
	movups xmm0, xmmword ptr [r12 - 24]
	movups xmmword ptr [rax + 40], xmm0
	mov rcx, qword ptr [r12 - 8]
	mov qword ptr [rax + 56], rcx
	mov qword ptr [r12 - 8], rbx
	xorps xmm1, xmm1
	movups xmmword ptr [r12 - 24], xmm1
	mov rcx, qword ptr [r12 + 16]
	mov qword ptr [rax + 80], rcx
	movups xmm0, xmmword ptr [r12]
	movups xmmword ptr [rax + 64], xmm0
	movups xmmword ptr [r12], xmm1
	mov qword ptr [r12 + 16], rbx
	mov qword ptr [rax + 88], rbx
	lea r15, [rbp - 96]
	mov qword ptr [r15], rax
	mov rdi, r15
	call append_picture_entry
	mov rdi, r15
	call delete_picture_entry
	test byte ptr [r12], 1
	je .L7fffa
	mov rdi, qword ptr [rbp - 112]
	call operator_delete
.L7fffa:
	mov rdi, qword ptr [rbp - 152]
	test rdi, rdi
	je .L80012
	mov qword ptr [rbp - 144], rdi
	call operator_delete
.L80012:
	mov eax, dword ptr [rbp - 48]
	mov rcx, qword ptr [rip + textures_data_383b98]
	mov rcx, qword ptr [rcx - 8]
	mov dword ptr [rcx + 32], eax
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rcx + 36], eax
	cmp byte ptr [rip + textures_byte_383c54], 0
	jne .L80046
	lea rdi, [rip + run_picture_loader_thread]
	xor esi, esi
	call forward_two_argument_call
	mov byte ptr [rip + textures_byte_383c54], al
.L80046:
	test r14d, r14d
	mov eax, dword ptr [rbp - 56]
	cmovs r14d, eax
	test eax, eax
	js .L80086
	lea r8, [rbp - 96]
	mov qword ptr [r8], r13
	lea rsi, [rip + textures_block_383c08]
	lea rcx, [rip + data_186d2c]
	lea r15, [rbp - 192]
	lea r9, [rbp - 57]
	mov rdi, r15
	mov rdx, r13
	call insert_unique_hash_entry
	mov rax, qword ptr [r15]
	mov dword ptr [rax + 20], r14d
.L80086:
	mov eax, r14d
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L8009b:
	add r13, 64
	mov rdi, r13
	call throw_string_out_of_range
.L800a7:
	xorps xmm0, xmm0
	movups xmmword ptr [rip + textures_block_383c18], xmm0
	movups xmmword ptr [rip + textures_block_383c08], xmm0
	lea rsi, [rip + textures_block_383c08]
	mov dword ptr [rip + textures_int_383c28], 1065353216
	lea rdi, [rip + destroy_picture_tables_at_exit]
	lea rdx, [rip + data_29a780]
	call return_zero
	mov byte ptr [rip + textures_byte_383c30], 1
	jmp .L7fd5e
	.size register_game_picture, . - register_game_picture
.endif

// Exit routine that frees the picture tables.
.ifndef FROM_C_destroy_picture_tables_at_exit
	.section .text.destroy_picture_tables_at_exit,"ax",@progbits
	.globl destroy_picture_tables_at_exit
	.type destroy_picture_tables_at_exit,@function
destroy_picture_tables_at_exit:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp inside_82e74
	.size destroy_picture_tables_at_exit, . - destroy_picture_tables_at_exit
.endif

// Reads a file of limited size into a string.
.ifndef FROM_C_read_picture_file_text
	.section .text.read_picture_file_text,"ax",@progbits
	.globl read_picture_file_text
	.type read_picture_file_text,@function
read_picture_file_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov r15, rsi
	mov rbx, rdi
	mov qword ptr [rbp - 56], 0
	lea r14, [rsi + 1]
	test byte ptr [rsi], 1
	mov rdi, r14
	je .L8011d
	mov rdi, qword ptr [r15 + 16]
.L8011d:
	lea rsi, [rbp - 80]
	call find_file_info
	test al, al
	je .L80197
	cmp qword ptr [rbp - 80], 33554433
	jae .L80197
	test byte ptr [r15], 1
	je .L8013e
	mov r14, qword ptr [r15 + 16]
.L8013e:
	lea rsi, [rbp - 56]
	mov rdi, r14
	call load_whole_file
	test rax, rax
	je .L80197
	mov r14, rax
	mov rdx, qword ptr [rbp - 56]
	lea r15, [rbp - 48]
	mov rdi, r15
	mov rsi, rax
	call string_init_with_length
	mov r15b, byte ptr [r15]
	mov rdi, r14
	call free
	test r15b, 1
	je .L801a6
	mov rdx, qword ptr [rbp - 40]
	mov rsi, qword ptr [rbp - 32]
	mov rdi, rbx
	call basic_string_init
	test byte ptr [rbp - 48], 1
	je .L801b5
	mov rdi, qword ptr [rbp - 32]
	call operator_delete
	jmp .L801b5
.L80197:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	mov qword ptr [rbp - 32], 0
.L801a6:
	mov rax, qword ptr [rbp - 32]
	mov qword ptr [rbx + 16], rax
	movaps xmm0, xmmword ptr [rbp - 48]
	movups xmmword ptr [rbx], xmm0
.L801b5:
	mov rax, rbx
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size read_picture_file_text, . - read_picture_file_text
.endif

// Adds an entry to the picture list.
.ifndef FROM_C_append_picture_entry
	.section .text.append_picture_entry,"ax",@progbits
	.globl append_picture_entry
	.type append_picture_entry,@function
append_picture_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov r15, qword ptr [rip + textures_data_383b98]
	mov rax, qword ptr [rip + long_383ba0]
	cmp r15, rax
	jae .L801fa
	mov rax, qword ptr [rbx]
	mov qword ptr [rbx], 0
	mov qword ptr [r15], rax
	add r15, 8
	jmp .L8030c
.L801fa:
	mov rdx, qword ptr [rip + block_383b90]
	sub r15, rdx
	sar r15, 3
	lea rsi, [r15 + 1]
	mov rcx, rsi
	shr rcx, 61
	jne .L8031e
	movabs rcx, 2305843009213693951
	sub rax, rdx
	mov r14, rax
	sar r14, 2
	cmp r14, rsi
	cmovbe r14, rsi
	movabs rdx, 9223372036854775800
	cmp rax, rdx
	cmovae r14, rcx
	test r14, r14
	je .L80262
	cmp r14, rcx
	ja .L80323
	lea rdi, [8*r14]
	call operator_new
	jmp .L80264
.L80262:
	xor eax, eax
.L80264:
	lea rdx, [rax + 8*r15]
	lea rcx, [rax + 8*r14]
	mov rsi, qword ptr [rbx]
	mov qword ptr [rbx], 0
	mov qword ptr [rdx], rsi
	lea r15, [rax + 8*r15]
	add r15, 8
	mov rbx, qword ptr [rip + textures_data_383b98]
	mov rax, qword ptr [rip + block_383b90]
	cmp rbx, rax
	je .L802ea
.L80294:
	mov rsi, qword ptr [rbx - 8]
	mov qword ptr [rbx - 8], 0
	lea rdi, [rbx - 8]
	mov qword ptr [rdx - 8], rsi
	add rdx, -8
	mov rbx, rdi
	cmp rdi, rax
	jne .L80294
	mov rbx, qword ptr [rip + block_383b90]
	mov r14, qword ptr [rip + textures_data_383b98]
	mov qword ptr [rip + block_383b90], rdx
	mov qword ptr [rip + textures_data_383b98], r15
	mov qword ptr [rip + long_383ba0], rcx
.L802d7:
	cmp r14, rbx
	je .L802ff
	add r14, -8
	mov rdi, r14
	call delete_picture_entry
	jmp .L802d7
.L802ea:
	mov qword ptr [rip + block_383b90], rdx
	mov qword ptr [rip + textures_data_383b98], r15
	mov qword ptr [rip + long_383ba0], rcx
.L802ff:
	test rbx, rbx
	je .L8030c
	mov rdi, rbx
	call operator_delete
.L8030c:
	mov qword ptr [rip + textures_data_383b98], r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L8031e:
	call destroy_picture_hash_map
.L80323:
	call throw_bad_array_new_length
	.size append_picture_entry, . - append_picture_entry
.endif

// Frees one picture entry.
.ifndef FROM_C_delete_picture_entry
	.section .text.delete_picture_entry,"ax",@progbits
	.globl delete_picture_entry
	.type delete_picture_entry,@function
delete_picture_entry:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi]
	mov qword ptr [rdi], 0
	test rbx, rbx
	je .L8036c
	test byte ptr [rbx + 64], 1
	je .L8034c
	mov rdi, qword ptr [rbx + 80]
	call operator_delete
.L8034c:
	mov rdi, qword ptr [rbx + 40]
	test rdi, rdi
	je .L8035e
	mov qword ptr [rbx + 48], rdi
	call operator_delete
.L8035e:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
.L8036c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	.size delete_picture_entry, . - delete_picture_entry
.endif

// Frees the string and buffer of a picture entry.
.ifndef FROM_C_destroy_picture_entry_parts
	.section .text.destroy_picture_entry_parts,"ax",@progbits
	.globl destroy_picture_entry_parts
	.type destroy_picture_entry_parts,@function
destroy_picture_entry_parts:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	test byte ptr [rdi + 64], 1
	je .L8038c
	mov rdi, qword ptr [rbx + 80]
	call operator_delete
.L8038c:
	mov rdi, qword ptr [rbx + 40]
	test rdi, rdi
	je .L803a4
	mov qword ptr [rbx + 48], rdi
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
.L803a4:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size destroy_picture_entry_parts, . - destroy_picture_entry_parts
.endif

// Unsure: finds a picture by number and uploads it again.
.ifndef FROM_C_reload_picture_texture
	.section .text.reload_picture_texture,"ax",@progbits
	.globl reload_picture_texture
	.type reload_picture_texture,@function
reload_picture_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15, qword ptr [rip + block_383b90]
	mov r12, qword ptr [rip + textures_data_383b98]
	cmp r15, r12
	je .L804cf
	mov ebx, edi
	lea r14, [rbp - 72]
.L803d9:
	mov r13, qword ptr [r15]
	cmp dword ptr [r13 + 20], ebx
	jne .L804c2
	movzx eax, byte ptr [r13 + 64]
	test al, 1
	je .L803f5
	mov rax, qword ptr [r13 + 72]
	jmp .L803f7
.L803f5:
	shr eax
.L803f7:
	test rax, rax
	je .L804c2
	movzx eax, byte ptr [r13 + 9]
	test eax, eax
	je .L804c2
	cmp eax, 1
	jne .L8042d
	mov rdi, qword ptr [r13 + 88]
	test rdi, rdi
	je .L80433
	movsxd rcx, dword ptr [r13 + 32]
	movsxd rax, dword ptr [r13 + 36]
	imul rax, rcx
	shl rax, 2
	jmp .L8043b
.L8042d:
	mov rdi, qword ptr [r13 + 88]
	jmp .L80442
.L80433:
	mov rax, qword ptr [r13 + 48]
	sub rax, qword ptr [r13 + 40]
.L8043b:
	sub qword ptr [rip + textures_long_383c40], rax
.L80442:
	call free
	mov qword ptr [r13 + 88], 0
	lea rdi, [r13 + 40]
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	call assign_bytes_to_vector
	mov byte ptr [r13 + 9], 2
	xor eax, eax
	mov dword ptr [rbp - 48], eax
	mov dword ptr [rbp - 44], eax
	mov rsi, qword ptr [r15]
	add rsi, 64
	mov rdi, r14
	call read_picture_file_text
	mov rdi, r14
	lea rsi, [rbp - 48]
	lea rdx, [rbp - 44]
	call stbi_info_from_memory
	mov r13d, eax
	test byte ptr [rbp - 72], 1
	je .L8049c
	mov rdi, qword ptr [rbp - 56]
	call operator_delete
.L8049c:
	mov rax, qword ptr [r15]
	test r13b, r13b
	je .L804b5
	mov esi, dword ptr [rbp - 48]
	mov dword ptr [rax + 32], esi
	mov dword ptr [rax + 16], esi
	mov edx, dword ptr [rbp - 44]
	mov dword ptr [rax + 36], edx
	jmp .L804bb
.L804b5:
	mov esi, dword ptr [rax + 16]
	mov edx, dword ptr [rax + 36]
.L804bb:
	mov edi, ebx
	call update_texture_entry
.L804c2:
	add r15, 8
	cmp r15, r12
	jne .L803d9
.L804cf:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size reload_picture_texture, . - reload_picture_texture
.endif

// Returns the store when ready, starting the loader if not.
.ifndef FROM_C_get_loaded_texture_store
	.section .text.get_loaded_texture_store,"ax",@progbits
	.globl get_loaded_texture_store
	.type get_loaded_texture_store,@function
get_loaded_texture_store:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp byte ptr [rip + textures_byte_383c48], 0
	je .L8050a
.L804ed:
	lea rax, [rip + block_383ba8]
	mov rcx, qword ptr [rip + textures_long_383bc0]
	xor ebx, ebx
	cmp rcx, qword ptr [rip + block_383bc8]
	cmovne rbx, rax
	jmp .L8053d
.L8050a:
	mov byte ptr [rip + textures_byte_383c49], 1
	cmp byte ptr [rip + textures_byte_383c54], 0
	je .L8051e
	xor ebx, ebx
	jmp .L8053d
.L8051e:
	lea rdi, [rip + run_picture_loader_thread]
	xor ebx, ebx
	xor esi, esi
	call forward_two_argument_call
	mov byte ptr [rip + textures_byte_383c54], al
	cmp byte ptr [rip + textures_byte_383c48], 1
	je .L804ed
.L8053d:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_loaded_texture_store, . - get_loaded_texture_store
.endif

// Reads bytes from the store file and checks the count.
.ifndef FROM_C_read_store_exactly
	.section .text.read_store_exactly,"ax",@progbits
	.globl read_store_exactly
	.type read_store_exactly,@function
read_store_exactly:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edx
	mov rdx, rsi
	mov rsi, rdi
	lea rdi, [rip + textures_data_383c58]
	mov ecx, ebx
	call call_object_method_entry
	mov ecx, ebx
	cmp rax, rcx
	sete al
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size read_store_exactly, . - read_store_exactly
.endif

// Reads from the store file at an offset.
.ifndef FROM_C_read_texture_store_bytes
	.section .text.read_texture_store_bytes,"ax",@progbits
	.globl read_texture_store_bytes
	.type read_texture_store_bytes,@function
read_texture_store_bytes:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + textures_data_383c58]
	pop rbp
	jmp call_object_method_entry
	.size read_texture_store_bytes, . - read_texture_store_bytes
.endif

// Handles a game-picture or game-preview request string.
.ifndef FROM_C_request_game_picture_by_text
	.section .text.request_game_picture_by_text,"ax",@progbits
	.globl request_game_picture_by_text
	.type request_game_picture_by_text,@function
request_game_picture_by_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov r14, rsi
	mov rbx, rdi
	lea rsi, [rip + aGamePicture]
	mov edx, 13
	call strncmp
	mov r15d, eax
	test eax, eax
	je .L805cd
	lea rsi, [rip + aGamePreview]
	mov edx, 13
	mov rdi, rbx
	call strncmp
	test eax, eax
	je .L80640
	xor eax, eax
	jmp .L80760
.L805cd:
	lea rsi, [rip + aARequestThatIs]
	lea rdi, [rbp - 48]
	call string_assign_from_cstring
	mov dword ptr [r14], 4294967295
	cmp byte ptr [rbx + 13], 35
	jne .L806d4
	xor eax, eax
	xor ecx, ecx
.L805f2:
	movzx edx, byte ptr [rbx + rcx + 14]
	lea esi, [rdx - 48]
	cmp sil, 10
	jb .L8060d
	lea esi, [rdx - 97]
	cmp sil, 5
	ja .L80715
.L8060d:
	mov rsi, rax
	shl rsi, 4
	lea rdi, [rdx - 87]
	mov rax, rdx
	add rax, -48
	cmp dl, 58
	cmovae rax, rdi
	or rax, rsi
	inc rcx
	cmp rcx, 16
	jne .L805f2
	cmp byte ptr [rbx + 30], 0
	jne .L80715
	mov cl, 35
	jmp .L806be
.L80640:
	lea rsi, [rip + aARequestThatIs]
	lea rdi, [rbp - 48]
	call string_assign_from_cstring
	mov dword ptr [r14], 4294967295
	movzx ecx, byte ptr [rbx + 13]
	cmp ecx, 118
	je .L80669
	cmp ecx, 105
	jne .L80715
.L80669:
	cmp byte ptr [rbx + 14], 47
	jne .L80715
	xor eax, eax
	xor edx, edx
.L80677:
	movzx esi, byte ptr [rbx + rdx + 15]
	lea edi, [rsi - 48]
	cmp dil, 10
	jb .L80692
	lea edi, [rsi - 97]
	cmp dil, 5
	ja .L80715
.L80692:
	mov rdi, rax
	shl rdi, 4
	lea r8, [rsi - 87]
	mov rax, rsi
	add rax, -48
	cmp sil, 58
	cmovae rax, r8
	or rax, rdi
	inc rdx
	cmp rdx, 16
	jne .L80677
	cmp byte ptr [rbx + 31], 0
	jne .L80715
.L806be:
	test rax, rax
	je .L80715
	test r15d, r15d
	je .L806fd
	cmp cl, 118
	sete dl
	mov cl, 2
	sub cl, dl
	jmp .L806ff
.L806d4:
	lea r15, [rbx + 13]
	mov esi, 200
	mov rdi, r15
	call measure_text_length_limited
	dec rax
	cmp rax, 200
	jae .L80715
	mov rdi, r15
	call hash_picture_name
	test rax, rax
	je .L80715
.L806fd:
	xor ecx, ecx
.L806ff:
	movzx esi, cl
	lea r8, [rbp - 48]
	mov rdi, rax
	xor edx, edx
	xor ecx, ecx
	call load_picture_from_store
	mov dword ptr [r14], eax
.L80715:
	cmp dword ptr [r14], -1
	jne .L8074f
	mov eax, dword ptr [rip + textures_int_383c4c]
	cmp eax, 39
	jg .L8074f
	inc eax
	mov dword ptr [rip + textures_int_383c4c], eax
	test byte ptr [rbp - 48], 1
	je .L8073a
	mov rdx, qword ptr [rbp - 32]
	jmp .L8073e
.L8073a:
	lea rdx, [rbp - 47]
.L8073e:
	lea rdi, [rip + aPicturesSS]
	mov rsi, rbx
	xor eax, eax
	call write_log_line_cc1cc
.L8074f:
	test byte ptr [rbp - 48], 1
	je .L8075e
	mov rdi, qword ptr [rbp - 32]
	call operator_delete
.L8075e:
	mov al, 1
.L80760:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size request_game_picture_by_text, . - request_game_picture_by_text
.endif

// Takes a picture from the game's store and makes it usable.
.ifndef FROM_C_load_picture_from_store
	.section .text.load_picture_from_store,"ax",@progbits
	.globl load_picture_from_store
	.type load_picture_from_store,@function
load_picture_from_store:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	cmp byte ptr [rip + textures_byte_383c48], 0
	je .L809df
	mov r15, r8
	mov rax, qword ptr [rip + textures_long_383bc0]
	cmp rax, qword ptr [rip + block_383bc8]
	je .L80a0a
	mov ebx, ecx
	mov r12d, edx
	mov r14d, esi
	mov r13, rdi
	lea rdi, [rip + block_383ba8]
	mov rsi, r13
	call find_store_entry_start
	mov rcx, qword ptr [rip + textures_long_383bc0]
	cmp rcx, qword ptr [rip + block_383bc8]
	je .L80a0a
	test rax, rax
	je .L80a1b
	lea rdi, [rip + block_383ba8]
	lea rdx, [rbp - 112]
	mov rsi, rax
	call parse_texture_entry_header
	test al, al
	je .L80a24
	cmp r14b, 2
	jne .L80815
	cmp dword ptr [rbp - 112], 512
	jg .L80a4c
	cmp dword ptr [rbp - 108], 257
	jge .L80a4c
.L80815:
	mov rax, qword ptr [rip + block_383b90]
	mov rsi, qword ptr [rip + textures_data_383b98]
	cmp rax, rsi
	je .L8084c
	mov rdx, rax
.L8082b:
	mov rcx, qword ptr [rdx]
	cmp qword ptr [rcx], r13
	jne .L80843
	cmp byte ptr [rcx + 8], r14b
	jne .L80843
	cmp dword ptr [rcx + 12], r12d
	je .L80a5e
.L80843:
	add rdx, 8
	cmp rdx, rsi
	jne .L8082b
.L8084c:
	mov ecx, r12d
	mov dword ptr [rbp - 44], r12d
	mov edx, r12d
	cmp r14b, 3
	je .L80862
	mov ecx, dword ptr [rbp - 112]
	mov edx, dword ptr [rbp - 108]
.L80862:
	cmp r14b, 2
	mov r12d, 512
	cmovne r12d, ecx
	mov ecx, 256
	cmovne ecx, edx
	test r14b, r14b
	mov dword ptr [rbp - 48], ebx
	jne .L808b7
	cmp r12d, 2048
	jg .L80891
	cmp ecx, 2049
	jl .L808b7
.L80891:
	mov edx, ecx
	mov edi, r12d
	shr r12d, 31
	add r12d, edi
	sar r12d
	shr ecx, 31
	add ecx, edx
	sar ecx
	cmp edi, 4097
	jg .L80891
	cmp edx, 4097
	jg .L80891
.L808b7:
	sub rsi, rax
	shr rsi, 3
	lea rdi, [rip + textures_data_1ec2d8]
	mov edx, r12d
	call create_overlay_texture_entry
	test eax, eax
	js .L80a55
	mov ebx, eax
	lea r15, [rbp - 208]
	mov qword ptr [r15], r13
	mov byte ptr [r15 + 8], r14b
	mov byte ptr [r15 + 9], 0
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [r15 + 12], eax
	mov dword ptr [r15 + 16], r12d
	mov dword ptr [r15 + 20], ebx
	mov dword ptr [r15 + 24], 0
	xorps xmm0, xmm0
	movups xmmword ptr [r15 + 32], xmm0
	movups xmmword ptr [r15 + 48], xmm0
	movups xmmword ptr [r15 + 64], xmm0
	movups xmmword ptr [r15 + 80], xmm0
	mov edi, 96
	call operator_new
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 12]
	movups xmmword ptr [rax], xmm0
	movups xmmword ptr [rax + 12], xmm1
	xor ecx, ecx
	mov qword ptr [rax + 32], rcx
	mov qword ptr [rax + 56], rcx
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 40], xmm0
	movups xmmword ptr [r15 + 40], xmm0
	xorps xmm1, xmm1
	mov qword ptr [r15 + 56], rcx
	mov rdx, qword ptr [r15 + 80]
	mov qword ptr [rax + 80], rdx
	movups xmm0, xmmword ptr [r15 + 64]
	movups xmmword ptr [rax + 64], xmm0
	movups xmmword ptr [r15 + 64], xmm1
	mov qword ptr [r15 + 80], rcx
	mov qword ptr [rax + 88], rcx
	lea r12, [rbp - 56]
	mov qword ptr [r12], rax
	mov rdi, r12
	call append_picture_entry
	mov rdi, r12
	call delete_picture_entry
	mov rdi, r15
	call destroy_picture_entry_parts
	cmp r14b, 2
	mov rax, qword ptr [rip + textures_data_383b98]
	mov rax, qword ptr [rax - 8]
	mov ecx, 512
	cmovne ecx, dword ptr [rbp - 112]
	mov dword ptr [rax + 32], ecx
	mov ecx, 256
	cmovne ecx, dword ptr [rbp - 108]
	mov dword ptr [rax + 36], ecx
	cmp byte ptr [rip + textures_byte_383c54], 0
	jne .L809d1
	lea rdi, [rip + run_picture_loader_thread]
	xor esi, esi
	call forward_two_argument_call
	mov byte ptr [rip + textures_byte_383c54], al
.L809d1:
	cmp byte ptr [rbp - 48], 0
	mov eax, 4294967294
	cmovne ebx, eax
	jmp .L80a38
.L809df:
	mov byte ptr [rip + textures_byte_383c49], 1
.L809e6:
	mov ebx, 4294967294
	cmp byte ptr [rip + textures_byte_383c54], 0
	jne .L80a38
	lea rdi, [rip + run_picture_loader_thread]
	xor esi, esi
	call forward_two_argument_call
	mov byte ptr [rip + textures_byte_383c54], al
	jmp .L80a38
.L80a0a:
	lea rsi, [rip + block_383bd8]
	mov rdi, r15
	call basic_string_copy_assign
	jmp .L80a33
.L80a1b:
	lea rsi, [rip + aTheGameHasNoPi]
	jmp .L80a2b
.L80a24:
	lea rsi, [rip + aTheGameSPictur]
.L80a2b:
	mov rdi, r15
	call string_assign_cstring
.L80a33:
	mov ebx, 4294967295
.L80a38:
	mov eax, ebx
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L80a4c:
	lea rsi, [rip + aThePictureIsLa]
	jmp .L80a2b
.L80a55:
	lea rsi, [rip + aTooManyPicture]
	jmp .L80a2b
.L80a5e:
	mov al, byte ptr [rcx + 9]
	cmp al, 3
	jne .L80a6e
	lea rsi, [rip + aThePictureCoul_0]
	jmp .L80a2b
.L80a6e:
	test al, al
	jne .L80a7a
	test bl, bl
	jne .L809e6
.L80a7a:
	mov ebx, dword ptr [rcx + 20]
	jmp .L80a38
	.size load_picture_from_store, . - load_picture_from_store
.endif

// Checks a picture's state and computes its placement.
.ifndef FROM_C_prepare_picture_for_drawing
	.section .text.prepare_picture_for_drawing,"ax",@progbits
	.globl prepare_picture_for_drawing
	.type prepare_picture_for_drawing,@function
prepare_picture_for_drawing:
	push rbp
	mov rbp, rsp
	movsxd rax, edi
	mov rcx, qword ptr [rip + block_383b90]
	mov rax, qword ptr [rcx + 8*rax]
	cmp byte ptr [rax + 9], 3
	jne .L80a9e
.L80a97:
	xor eax, eax
	jmp .L80c91
.L80a9e:
	movss xmm0, dword ptr [rdx + 24]
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jbe .L80ac5
	movzx ecx, byte ptr [rax + 64]
	test cl, 1
	je .L80aba
	mov rcx, qword ptr [rax + 72]
	jmp .L80abc
.L80aba:
	shr ecx
.L80abc:
	test rcx, rcx
	jne .L80c7e
.L80ac5:
	mov cl, byte ptr [rax + 8]
	cmp cl, 3
	jne .L80ad7
	movss xmm2, dword ptr [rip + int_16c594]
	jmp .L80ae8
.L80ad7:
	cvtsi2ss xmm2, dword ptr [rax + 32]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, dword ptr [rax + 16]
	divss xmm2, xmm0
.L80ae8:
	movups xmm0, xmmword ptr [rsi]
	shufps xmm2, xmm2, 0
	mulps xmm2, xmm0
	movsd xmm1, qword ptr [rsi + 16]
	cmp cl, 3
	jne .L80be1
	cvtsi2ss xmm3, dword ptr [rax + 12]
	movaps xmm0, xmm2
	unpckhpd xmm0, xmm2
	mov rcx, qword ptr [rax + 32]
	mov rsi, rcx
	shr rsi, 32
	cmp ecx, esi
	cmovg esi, ecx
	movq xmm4, rcx
	cvtsi2ss xmm6, esi
	divss xmm6, xmm3
	cvtdq2ps xmm5, xmm4
	movsldup xmm4, xmm6
	mulss xmm6, xmm3
	movsldup xmm3, xmm6
	subps xmm3, xmm5
	mulps xmm3, xmmword ptr [rip + block_16bdd0]
	mulps xmm2, xmm4
	addps xmm2, xmm3
	mulps xmm0, xmm4
	addps xmm0, xmm2
	xorps xmm4, xmm4
	movaps xmm6, xmm5
	minps xmm6, xmm2
	movaps xmm3, xmm2
	cmpnltps xmm3, xmm4
	andps xmm3, xmm6
	movaps xmm6, xmm5
	minss xmm6, xmm0
	xorps xmm7, xmm7
	movaps xmm4, xmm0
	cmpltss xmm4, xmm7
	andnps xmm4, xmm6
	subss xmm4, xmm3
	movss xmm8, dword ptr [rip + int_16c594]
	ucomiss xmm8, xmm4
	ja .L80a97
	movshdup xmm6, xmm0
	movshdup xmm5, xmm5
	minss xmm5, xmm6
	cmpltss xmm6, xmm7
	andnps xmm6, xmm5
	movshdup xmm5, xmm3
	subss xmm6, xmm5
	ucomiss xmm8, xmm6
	ja .L80a97
	subps xmm0, xmm2
	movaps xmm5, xmm3
	subps xmm5, xmm2
	divps xmm5, xmm0
	insertps xmm3, xmm4, 32
	insertps xmm4, xmm6, 16
	divps xmm4, xmm0
	movlhps xmm5, xmm4
	movups xmmword ptr [rdx + 40], xmm5
	mulps xmm1, xmm4
	insertps xmm3, xmm6, 48
	movaps xmm2, xmm3
.L80be1:
	movups xmmword ptr [rdx + 8], xmm2
	movaps xmm0, xmm2
	unpckhpd xmm0, xmm2
	shufps xmm2, xmm2, 255
	movss xmm3, dword ptr [rip + int_16c700]
	movaps xmm4, xmm0
	mulss xmm4, xmm3
	mulss xmm2, xmm3
	movshdup xmm3, xmm1
	cmpleps xmm2, xmm3
	cmpleps xmm4, xmm1
	andps xmm4, xmm2
	movd ecx, xmm4
	movaps xmm2, xmmword ptr [rip + block_16b8d0]
	movaps xmm3, xmmword ptr [rip + block_16bce0]
	minps xmm3, xmm0
	cmpltps xmm0, xmm2
	blendvps xmm3, xmm2, xmm0
	movaps xmm0, xmm3
	cmpltps xmm0, xmm1
	unpcklps xmm0, xmm0
	movmskpd esi, xmm0
	mov edi, ecx
	or dil, sil
	shr sil
	or sil, cl
	movzx ecx, dil
	movd xmm0, ecx
	xor ecx, ecx
	mov dword ptr [rdx + 24], ecx
	maxps xmm2, xmm1
	movzx esi, sil
	pinsrb xmm0, esi, 4
	pslld xmm0, 31
	blendvps xmm2, xmm3, xmm0
	mov dword ptr [rdx + 32], ecx
	cvttps2dq xmm0, xmm2
	pshuflw xmm0, xmm0, 232
	movd dword ptr [rdx + 28], xmm0
.L80c7e:
	mov ecx, dword ptr [rip + textures_int_383c50]
	inc ecx
	mov dword ptr [rip + textures_int_383c50], ecx
	mov dword ptr [rax + 24], ecx
	mov al, 1
.L80c91:
	pop rbp
	ret
	.size prepare_picture_for_drawing, . - prepare_picture_for_drawing
.endif

// Decodes a waiting picture's blocks into a texture.
.ifndef FROM_C_decode_picture_to_texture
	.section .text.decode_picture_to_texture,"ax",@progbits
	.globl decode_picture_to_texture
	.type decode_picture_to_texture,@function
decode_picture_to_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 408
	mov rbx, rdx
	movsxd rax, edi
	mov rcx, qword ptr [rip + block_383b90]
	mov r15, qword ptr [rcx + 8*rax]
	movzx ecx, byte ptr [r15 + 9]
	test ecx, ecx
	mov qword ptr [rbp - 104], rsi
	je .L80ccf
	cmp ecx, 2
	jne .L80cfb
	mov byte ptr [r15 + 9], 0
.L80ccf:
	cmp byte ptr [rip + textures_byte_383c54], 0
	je .L80cdf
	xor eax, eax
	jmp .L81f29
.L80cdf:
	lea rdi, [rip + run_picture_loader_thread]
	xor esi, esi
	call forward_two_argument_call
	mov rsi, qword ptr [rbp - 104]
	mov byte ptr [rip + textures_byte_383c54], al
	mov cl, byte ptr [r15 + 9]
.L80cfb:
	cmp cl, 1
	sete al
	test rbx, rbx
	je .L81f29
	cmp cl, 1
	jne .L81f29
	lea r8, [r15 + 32]
	cmp qword ptr [r15 + 88], 0
	je .L81144
	movq xmm1, qword ptr [r8]
	movsd xmm0, qword ptr [rsi + 8]
	movaps xmmword ptr [rbp - 128], xmm0
	movsd xmm0, qword ptr [rsi + 16]
	movd xmm4, dword ptr [rsi + 28]
	pmovzxwd xmm3, xmm4
	cvtdq2ps xmm2, xmm3
	movaps xmm8, xmm0
	divps xmm8, xmm2
	movss xmm2, dword ptr [rsi + 24]
	xorps xmm5, xmm5
	ucomiss xmm2, xmm5
	movaps xmmword ptr [rbp - 336], xmm8
	jbe .L81943
	movaps xmm5, xmmword ptr [rbp - 128]
	cvttps2dq xmm4, xmm5
	addps xmm0, xmm5
	pcmpeqd xmm6, xmm6
	pcmpeqd xmm5, xmm5
	movdqa xmmword ptr [rbp - 96], xmm5
	paddd xmm1, xmm6
	mov ecx, dword ptr [rsi + 32]
	pxor xmm5, xmm5
	pmaxsd xmm5, xmm4
	addps xmm0, xmmword ptr [rip + block_16b2f0]
	cvtdq2ps xmm4, xmm5
	cvtdq2ps xmm11, xmm1
	minps xmm11, xmm0
	cmpltps xmm0, xmm4
	blendvps xmm11, xmm4, xmm0
	movd xmm0, ecx
	pshufd xmm12, xmm0, 80
	paddd xmm12, xmm3
	pextrd edx, xmm12, 1
	neg ecx
	mov al, 1
	mov dword ptr [rbp - 304], edx
	cmp edx, ecx
	jle .L81f29
	mov r12, rbx
	movshdup xmm0, xmm8
	movaps xmm3, xmm8
	maxss xmm3, xmm0
	addss xmm2, xmm2
	divss xmm3, xmm2
	movaps xmmword ptr [rbp - 272], xmm3
	movd dword ptr [rbp - 48], xmm12
	movdqa xmm0, xmmword ptr [rbp - 96]
	paddd xmm0, xmm12
	movdqa xmmword ptr [rbp - 96], xmm0
	movshdup xmm14, xmm11
	movaps xmmword ptr [rbp - 144], xmm4
	movshdup xmm0, xmm4
	movaps xmmword ptr [rbp - 320], xmm0
	movd ebx, xmm1
	pextrd r14d, xmm1, 1
	mov r13d, 255
	mov dword ptr [rbp - 56], ecx
	mov dword ptr [rbp - 176], ecx
	movaps xmmword ptr [rbp - 240], xmm11
	movdqa xmmword ptr [rbp - 256], xmm12
	movaps xmmword ptr [rbp - 192], xmm14
.L80e4d:
	mov edi, ecx
	cmp dword ptr [rbp - 48], ecx
	jle .L81124
.L80e58:
	mov eax, dword ptr [rsi + 36]
	mov rcx, qword ptr [r15 + 88]
	movsxd rdx, dword ptr [r15 + 32]
	mov dword ptr [rbp - 80], edi
	movd xmm1, edi
	pinsrd xmm1, dword ptr [rbp - 56], 1
	xor esi, esi
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm13, xmmword ptr [rbp - 272]
	movaps xmm15, xmmword ptr [rbp - 320]
.L80e8b:
	movq xmm0, rsi
	pshufd xmm2, xmm0, 80
	psrld xmm2, 2
	mov edi, 3
	movd xmm3, edi
	pand xmm3, xmm0
	pblendw xmm3, xmm2, 12
	paddd xmm3, xmm1
	movdqa xmm0, xmm12
	pcmpgtd xmm0, xmm3
	movaps xmm2, xmmword ptr [rbp - 96]
	blendvps xmm2, xmm3, xmm0
	cvtdq2ps xmm0, xmm2
	addps xmm0, xmmword ptr [rip + block_16c210]
	mulps xmm0, xmm8
	addps xmm0, xmmword ptr [rbp - 128]
	addps xmm0, xmmword ptr [rip + block_16bdd0]
	movaps xmm2, xmm11
	cmpltps xmm2, xmm0
	unpcklps xmm2, xmm2
	movmskpd edi, xmm2
	movaps xmm3, xmm11
	test dil, 1
	jne .L80ef8
	movaps xmm3, xmm0
.L80ef8:
	movshdup xmm2, xmm0
	movaps xmm4, xmm14
	test dil, 2
	jne .L80f09
	movaps xmm4, xmm2
.L80f09:
	cmpltss xmm0, xmm10
	movaps xmm5, xmm0
	andnps xmm5, xmm3
	andps xmm0, xmm10
	orps xmm0, xmm5
	cmpltss xmm2, xmm15
	movaps xmm3, xmm2
	andnps xmm3, xmm4
	andps xmm2, xmm15
	cvttss2si r9d, xmm0
	orps xmm2, xmm3
	cvttss2si edi, xmm2
	lea r8d, [r9 + 1]
	cmp r8d, ebx
	cmovge r8d, ebx
	lea r10d, [rdi + 1]
	cmp r10d, r14d
	cmovge r10d, r14d
	movsxd r11, edi
	imul r11, rdx
	movsxd rdi, r10d
	imul rdi, rdx
	cvttps2dq xmm3, xmm0
	cvtdq2ps xmm3, xmm3
	subss xmm0, xmm3
	cvttps2dq xmm3, xmm2
	cvtdq2ps xmm3, xmm3
	subss xmm2, xmm3
	movsxd r9, r9d
	lea r10, [rcx + 4*r11]
	movzx r11d, byte ptr [r10 + 4*r9 + 3]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, r11d
	movss xmm9, dword ptr [rip + int_16c898]
	divss xmm3, xmm9
	movss xmm7, dword ptr [rip + int_16c594]
	movaps xmm4, xmm7
	subss xmm4, xmm0
	movsxd r8, r8d
	movzx r10d, byte ptr [r10 + 4*r8 + 3]
	xorps xmm5, xmm5
	cvtsi2ss xmm5, r10d
	divss xmm5, xmm9
	mulss xmm5, xmm0
	mulss xmm3, xmm4
	addss xmm3, xmm5
	movaps xmm5, xmm7
	subss xmm5, xmm2
	mulss xmm5, xmm3
	lea rdi, [rcx + 4*rdi]
	movzx r9d, byte ptr [rdi + 4*r9 + 3]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, r9d
	divss xmm3, xmm9
	movzx edi, byte ptr [rdi + 4*r8 + 3]
	cvtsi2ss xmm6, edi
	divss xmm6, xmm9
	mulss xmm6, xmm0
	mulss xmm3, xmm4
	addss xmm3, xmm6
	mulss xmm3, xmm2
	addss xmm3, xmm5
	addss xmm3, dword ptr [rip + int_16c744]
	divss xmm3, xmm13
	movss xmm4, dword ptr [rip + int_16c700]
	addss xmm3, xmm4
	minss xmm7, xmm3
	cmpltss xmm3, dword ptr [rip + int_16c598]
	andnps xmm3, xmm7
	movaps xmm0, xmm3
	mulss xmm0, xmm3
	addss xmm3, xmm3
	movss xmm2, dword ptr [rip + int_16c910]
	subss xmm2, xmm3
	mulss xmm2, xmm0
	mulss xmm2, xmm9
	addss xmm2, xmm4
	cvttss2si rdi, xmm2
	test eax, eax
	je .L810aa
	mov r9d, edi
	shl r9d, 16
	mov r8d, edi
	shl r8d, 8
	or r8d, r9d
	or r8d, edi
	mov r9d, r8d
	shr r9d, 16
	and r9d, r13d
	mov r10d, r8d
	shr r10d, 8
	and r10d, r13d
	and edi, r13d
	cmp r9d, r10d
	cmova r10d, r9d
	cmp r10d, edi
	cmovbe r10d, edi
	shl r10d, 24
	and r8d, 16777215
	or r8d, r10d
	jmp .L810c8
.L810aa:
	mov r8d, edi
	shl r8d, 24
	mov r9d, edi
	shl r9d, 16
	or r9d, r8d
	mov r8d, edi
	shl r8d, 8
	or r8d, edi
	or r8d, r9d
.L810c8:
	mov dword ptr [rbp + 4*rsi - 448], r8d
	inc rsi
	cmp rsi, 16
	jne .L80e8b
	lea rdi, [rbp - 448]
	mov rsi, r12
	call encode_bc_texture_block
	movaps xmm14, xmmword ptr [rbp - 192]
	movdqa xmm12, xmmword ptr [rbp - 256]
	movaps xmm11, xmmword ptr [rbp - 240]
	movaps xmm8, xmmword ptr [rbp - 336]
	mov edi, dword ptr [rbp - 80]
	add edi, 4
	add r12, 16
	cmp edi, dword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 104]
	jl .L80e58
.L81124:
	mov eax, dword ptr [rbp - 56]
	add eax, 4
	mov dword ptr [rbp - 56], eax
	cmp eax, dword ptr [rbp - 304]
	mov ecx, dword ptr [rbp - 176]
	jl .L80e4d
	jmp .L81f27
.L81144:
	mov qword ptr [rbp - 192], rbx
	movss xmm1, dword ptr [rsi + 8]
	movss xmm0, dword ptr [rsi + 12]
	cvttss2si edi, xmm1
	cvttss2si r9d, xmm0
	cmp dword ptr [rsi + 36], 0
	jne .L81282
	xorps xmm2, xmm2
	ucomiss xmm2, dword ptr [rsi + 24]
	jb .L81282
	cvttps2dq xmm2, xmm1
	cvtdq2ps xmm2, xmm2
	ucomiss xmm1, xmm2
	jne .L81282
	jp .L81282
	xorps xmm2, xmm2
	cvtsi2ss xmm2, r9d
	ucomiss xmm0, xmm2
	jne .L81282
	jp .L81282
	mov eax, edi
	and eax, 3
	jne .L81282
	mov eax, r9d
	and eax, 3
	jne .L81282
	movzx edx, word ptr [rsi + 28]
	xorps xmm2, xmm2
	cvtsi2ss xmm2, edx
	movss xmm3, dword ptr [rsi + 16]
	ucomiss xmm3, xmm2
	jne .L81282
	jp .L81282
	movzx ecx, word ptr [rsi + 30]
	xorps xmm2, xmm2
	cvtsi2ss xmm2, ecx
	movss xmm3, dword ptr [rsi + 20]
	ucomiss xmm3, xmm2
	jne .L81282
	jp .L81282
	mov al, 1
	test cx, cx
	je .L81f29
	lea eax, [4*rdx + 12]
	and eax, -16
	mov qword ptr [rbp - 96], rax
	sar r9d, 2
	sar edi, 2
	xor r13d, r13d
	mov r12, qword ptr [rbp - 192]
	mov qword ptr [rbp - 128], rdi
	mov rbx, qword ptr [rbp - 96]
.L81229:
	mov eax, dword ptr [r15 + 32]
	lea ecx, [rax + 3]
	add eax, 6
	test ecx, ecx
	cmovns eax, ecx
	sar eax, 2
	lea ecx, [r9 + r13]
	imul ecx, eax
	add ecx, edi
	movsxd rsi, ecx
	shl rsi, 4
	add rsi, qword ptr [r15 + 40]
	mov rdi, r12
	mov rdx, rbx
	mov r14, r9
	call memcpy_import
	mov r9, r14
	mov rdi, qword ptr [rbp - 128]
	inc r13
	mov rax, qword ptr [rbp - 104]
	movzx eax, word ptr [rax + 30]
	add eax, 3
	shr eax, 2
	add r12, rbx
	cmp r13, rax
	jb .L81229
	jmp .L81f27
.L81282:
	lea r14d, [rdi + 3]
	test edi, edi
	cmovns r14d, edi
	sar r14d, 2
	lea edi, [r9 + 3]
	test r9d, r9d
	cmovns edi, r9d
	sar edi, 2
	mov ecx, dword ptr [r15 + 32]
	lea eax, [rcx + 3]
	add ecx, 6
	test eax, eax
	cmovns ecx, eax
	mov eax, dword ptr [r15 + 36]
	sar ecx, 2
	addss xmm1, dword ptr [rsi + 16]
	cvttss2si edx, xmm1
	lea r9d, [rdx + 3]
	test edx, edx
	cmovns r9d, edx
	sar r9d, 2
	inc r9d
	cmp ecx, r9d
	cmovl r9d, ecx
	lea ecx, [rax + 3]
	add eax, 6
	test ecx, ecx
	cmovns eax, ecx
	sar eax, 2
	addss xmm0, dword ptr [rsi + 20]
	cvttss2si ecx, xmm0
	lea edx, [rcx + 3]
	test ecx, ecx
	cmovns edx, ecx
	sar edx, 2
	inc edx
	cmp eax, edx
	cmovl edx, eax
	mov rax, r9
	mov qword ptr [rbp - 56], r9
	sub eax, r14d
	movsxd r12, eax
	shl r12, 2
	mov rax, rdx
	mov qword ptr [rbp - 176], rdx
	mov dword ptr [rbp - 128], edi
	sub eax, edi
	movsxd r15, eax
	imul r15, r12
	lea rsi, [4*r15]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	mov qword ptr [rbp - 208], 0
	test rsi, rsi
	je .L8137f
	lea r13, [rbp - 224]
	mov rdi, r13
	mov rbx, r8
	call vector_allocate_u32
	mov r13, qword ptr [r13 + 8]
	shl r15, 4
	mov rdi, r13
	xor esi, esi
	mov rdx, r15
	call memset
	mov r8, rbx
	add r15, r13
	lea rax, [rbp - 224]
	mov qword ptr [rax + 8], r15
.L8137f:
	mov rax, qword ptr [rbp - 176]
	cmp eax, dword ptr [rbp - 128]
	jle .L814c0
	mov ebx, 255
	mov r15d, 65535
	mov eax, dword ptr [rbp - 128]
	mov dword ptr [rbp - 80], eax
	mov qword ptr [rbp - 48], r8
.L813a4:
	cmp dword ptr [rbp - 56], r14d
	jle .L814ac
	mov r13d, dword ptr [rbp - 80]
	sub r13d, dword ptr [rbp - 128]
	shl r13d, 2
	mov esi, r14d
.L813bd:
	mov dword ptr [rbp - 96], esi
	mov rdi, r8
	mov edx, dword ptr [rbp - 80]
	lea rcx, [rbp - 448]
	call decode_surface_bc7_block
	mov esi, dword ptr [rbp - 96]
	mov eax, esi
	sub eax, r14d
	shl eax, 2
	mov rcx, qword ptr [rbp - 224]
	xor edx, edx
.L813e6:
	mov edi, dword ptr [rbp + 4*rdx - 448]
	mov r8d, edi
	shr r8d, 24
	mov r11d, edi
	and r11d, 4278190080
	mov r9d, edi
	shr r9d, 16
	and r9d, ebx
	imul r9d, r8d
	add r9d, 127
	and r9d, r15d
	imul r9d, r9d, 32897
	shr r9d, 7
	and r9d, 33488896
	mov r10d, edi
	shr r10d, 8
	and r10d, ebx
	imul r10d, r8d
	add r10d, 127
	and r10d, r15d
	imul r10d, r10d, 32897
	shr r10d, 15
	and r10d, 130816
	and edi, ebx
	imul edi, r8d
	add edi, 127
	and edi, r15d
	imul edi, edi, 32897
	shr edi, 23
	or edi, r11d
	or edi, r9d
	or edi, r10d
	mov r8d, edx
	shr r8d, 2
	add r8d, r13d
	movsxd r9, r8d
	imul r9, r12
	mov r8d, edx
	and r8d, 3
	or r8d, eax
	movsxd r8, r8d
	lea r9, [rcx + 4*r9]
	mov dword ptr [r9 + 4*r8], edi
	inc rdx
	cmp rdx, 16
	jne .L813e6
	inc esi
	cmp esi, dword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
	jne .L813bd
.L814ac:
	mov eax, dword ptr [rbp - 80]
	inc eax
	mov dword ptr [rbp - 80], eax
	cmp eax, dword ptr [rbp - 176]
	jne .L813a4
.L814c0:
	movq xmm1, qword ptr [r8]
	mov rcx, qword ptr [rbp - 104]
	movsd xmm7, qword ptr [rcx + 8]
	movsd xmm0, qword ptr [rcx + 16]
	movd xmm4, dword ptr [rcx + 28]
	pmovzxwd xmm3, xmm4
	cvtdq2ps xmm2, xmm3
	movaps xmm8, xmm0
	divps xmm8, xmm2
	movss xmm2, dword ptr [rcx + 24]
	xorps xmm5, xmm5
	ucomiss xmm2, xmm5
	movaps xmmword ptr [rbp - 320], xmm7
	movaps xmmword ptr [rbp - 304], xmm8
	jbe .L81c23
	cvttps2dq xmm4, xmm7
	addps xmm0, xmm7
	pcmpeqd xmm6, xmm6
	pcmpeqd xmm5, xmm5
	movdqa xmmword ptr [rbp - 96], xmm5
	paddd xmm1, xmm6
	pxor xmm5, xmm5
	pmaxsd xmm5, xmm4
	cvtdq2ps xmm4, xmm5
	addps xmm0, xmmword ptr [rip + block_16b2f0]
	cvtdq2ps xmm11, xmm1
	minps xmm11, xmm0
	cmpltps xmm0, xmm4
	movaps xmmword ptr [rbp - 256], xmm4
	blendvps xmm11, xmm4, xmm0
	mov eax, dword ptr [rcx + 32]
	movd xmm0, eax
	pshufd xmm0, xmm0, 80
	paddd xmm0, xmm3
	movdqa xmmword ptr [rbp - 80], xmm0
	pextrd edx, xmm0, 1
	neg eax
	mov dword ptr [rbp - 148], eax
	mov dword ptr [rbp - 276], edx
	cmp edx, eax
	jle .L81f0f
	movshdup xmm0, xmm8
	movaps xmm3, xmm8
	maxss xmm3, xmm0
	addss xmm2, xmm2
	divss xmm3, xmm2
	movaps xmmword ptr [rbp - 272], xmm3
	movdqa xmm2, xmmword ptr [rbp - 80]
	movd dword ptr [rbp - 240], xmm2
	movdqa xmm0, xmmword ptr [rbp - 96]
	paddd xmm0, xmm2
	movdqa xmmword ptr [rbp - 96], xmm0
	mov rax, qword ptr [rbp - 176]
	lea r15d, [4*rax - 1]
	shl dword ptr [rbp - 128], 2
	mov rax, qword ptr [rbp - 56]
	lea ebx, [4*rax - 1]
	shl r14d, 2
	movshdup xmm14, xmm11
	movshdup xmm0, xmmword ptr [rbp - 256]
	movaps xmmword ptr [rbp - 384], xmm0
	movd dword ptr [rbp - 60], xmm1
	pextrd dword ptr [rbp - 56], xmm1, 1
	mov eax, dword ptr [rbp - 148]
	mov dword ptr [rbp - 144], eax
	movaps xmmword ptr [rbp - 336], xmm11
	movaps xmmword ptr [rbp - 176], xmm14
.L81612:
	mov eax, dword ptr [rbp - 148]
	mov edx, eax
	cmp dword ptr [rbp - 240], eax
	jle .L81923
.L81626:
	mov eax, dword ptr [rcx + 36]
	mov rcx, qword ptr [rbp - 224]
	mov dword ptr [rbp - 48], edx
	movd xmm1, edx
	pinsrd xmm1, dword ptr [rbp - 144], 1
	xor edx, edx
	movaps xmm10, xmmword ptr [rbp - 256]
	movaps xmm13, xmmword ptr [rbp - 272]
	movaps xmm15, xmmword ptr [rbp - 384]
	mov r13d, dword ptr [rbp - 60]
.L8165f:
	movq xmm0, rdx
	pshufd xmm2, xmm0, 80
	psrld xmm2, 2
	mov esi, 3
	movd xmm3, esi
	pand xmm3, xmm0
	pblendw xmm3, xmm2, 12
	paddd xmm3, xmm1
	movdqa xmm0, xmmword ptr [rbp - 80]
	pcmpgtd xmm0, xmm3
	movaps xmm2, xmmword ptr [rbp - 96]
	blendvps xmm2, xmm3, xmm0
	cvtdq2ps xmm0, xmm2
	addps xmm0, xmmword ptr [rip + block_16c210]
	mulps xmm0, xmm8
	addps xmm0, xmm7
	addps xmm0, xmmword ptr [rip + block_16bdd0]
	movaps xmm2, xmm11
	cmpltps xmm2, xmm0
	unpcklps xmm2, xmm2
	movmskpd esi, xmm2
	movaps xmm3, xmm11
	test sil, 1
	jne .L816cb
	movaps xmm3, xmm0
.L816cb:
	movshdup xmm2, xmm0
	movaps xmm4, xmm14
	test sil, 2
	jne .L816dc
	movaps xmm4, xmm2
.L816dc:
	cmpltss xmm0, xmm10
	movaps xmm5, xmm0
	andnps xmm5, xmm3
	andps xmm0, xmm10
	orps xmm0, xmm5
	cmpltss xmm2, xmm15
	movaps xmm3, xmm2
	andnps xmm3, xmm4
	andps xmm2, xmm15
	cvttss2si edi, xmm0
	orps xmm2, xmm3
	cvttss2si r9d, xmm2
	lea r8d, [rdi + 1]
	cmp r8d, r13d
	cmovge r8d, r13d
	lea esi, [r9 + 1]
	mov r10d, dword ptr [rbp - 56]
	cmp esi, r10d
	cmovge esi, r10d
	cmp r9d, r15d
	cmovge r9d, r15d
	mov r11d, dword ptr [rbp - 128]
	sub r9d, r11d
	movsxd r9, r9d
	imul r9, r12
	cmp edi, ebx
	cmovge edi, ebx
	sub edi, r14d
	movsxd rdi, edi
	lea r9, [rcx + 4*r9]
	movzx r10d, byte ptr [r9 + 4*rdi + 3]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, r10d
	cmp r8d, ebx
	cmovge r8d, ebx
	sub r8d, r14d
	movsxd r8, r8d
	movzx r9d, byte ptr [r9 + 4*r8 + 3]
	xorps xmm5, xmm5
	cvtsi2ss xmm5, r9d
	cvttps2dq xmm4, xmm0
	cvtdq2ps xmm4, xmm4
	subss xmm0, xmm4
	cvttps2dq xmm4, xmm2
	cvtdq2ps xmm4, xmm4
	subss xmm2, xmm4
	movss xmm9, dword ptr [rip + int_16c898]
	divss xmm3, xmm9
	movss xmm12, dword ptr [rip + int_16c594]
	movaps xmm4, xmm12
	subss xmm4, xmm0
	divss xmm5, xmm9
	mulss xmm5, xmm0
	mulss xmm3, xmm4
	addss xmm3, xmm5
	movaps xmm6, xmm12
	cmp esi, r15d
	cmovge esi, r15d
	sub esi, r11d
	movsxd rsi, esi
	imul rsi, r12
	lea rsi, [rcx + 4*rsi]
	movzx edi, byte ptr [rsi + 4*rdi + 3]
	xorps xmm5, xmm5
	cvtsi2ss xmm5, edi
	subss xmm6, xmm2
	mulss xmm6, xmm3
	divss xmm5, xmm9
	movzx esi, byte ptr [rsi + 4*r8 + 3]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, esi
	divss xmm3, xmm9
	mulss xmm3, xmm0
	mulss xmm5, xmm4
	addss xmm5, xmm3
	mulss xmm5, xmm2
	addss xmm5, xmm6
	addss xmm5, dword ptr [rip + int_16c744]
	divss xmm5, xmm13
	movss xmm3, dword ptr [rip + int_16c700]
	addss xmm5, xmm3
	minss xmm12, xmm5
	cmpltss xmm5, dword ptr [rip + int_16c598]
	andnps xmm5, xmm12
	movaps xmm0, xmm5
	mulss xmm0, xmm5
	addss xmm5, xmm5
	movss xmm2, dword ptr [rip + int_16c910]
	subss xmm2, xmm5
	mulss xmm2, xmm0
	mulss xmm2, xmm9
	addss xmm2, xmm3
	cvttss2si rdi, xmm2
	mov esi, edi
	shl esi, 24
	mov r8d, edi
	shl r8d, 16
	or r8d, esi
	mov esi, edi
	shl esi, 8
	or esi, edi
	or esi, r8d
	test eax, eax
	je .L818b9
	mov r8d, esi
	shr r8d, 16
	mov r10d, 255
	and r8d, r10d
	mov r9d, esi
	shr r9d, 8
	and r9d, r10d
	and edi, r10d
	cmp r8d, r9d
	cmova r9d, r8d
	cmp r9d, edi
	cmovbe r9d, edi
	shl r9d, 24
	and esi, 16777215
	or esi, r9d
.L818b9:
	mov dword ptr [rbp + 4*rdx - 448], esi
	inc rdx
	cmp rdx, 16
	jne .L8165f
	lea rdi, [rbp - 448]
	mov r13, qword ptr [rbp - 192]
	mov rsi, r13
	call encode_bc_texture_block
	movaps xmm14, xmmword ptr [rbp - 176]
	movaps xmm11, xmmword ptr [rbp - 336]
	movaps xmm8, xmmword ptr [rbp - 304]
	movaps xmm7, xmmword ptr [rbp - 320]
	mov edx, dword ptr [rbp - 48]
	add edx, 4
	add r13, 16
	mov qword ptr [rbp - 192], r13
	cmp edx, dword ptr [rbp - 240]
	mov rcx, qword ptr [rbp - 104]
	jl .L81626
.L81923:
	mov eax, dword ptr [rbp - 144]
	add eax, 4
	mov dword ptr [rbp - 144], eax
	cmp eax, dword ptr [rbp - 276]
	jl .L81612
	jmp .L81f0f
.L81943:
	mov r12d, dword ptr [rsi + 32]
	pextrw r13d, xmm4, 1
	add r13d, r12d
	mov ecx, r12d
	neg ecx
	mov al, 1
	cmp r13d, ecx
	jle .L81f29
	mov qword ptr [rbp - 192], rbx
	pextrw eax, xmm4, 0
	add r12d, eax
	lea eax, [r12 - 1]
	mov dword ptr [rbp - 144], eax
	lea ebx, [r13 - 1]
	movshdup xmm2, xmm8
	movshdup xmm3, xmmword ptr [rbp - 128]
	movd dword ptr [rbp - 256], xmm1
	pextrd dword ptr [rbp - 56], xmm1, 1
	pxor xmm4, xmm4
	mov dword ptr [rbp - 80], ecx
	mov dword ptr [rbp - 304], ecx
	mov dword ptr [rbp - 240], ebx
	movaps xmmword ptr [rbp - 272], xmm2
	movaps xmmword ptr [rbp - 320], xmm3
.L819b8:
	mov dword ptr [rbp - 48], ecx
	cmp r12d, ecx
	jle .L81c06
.L819c4:
	mov eax, dword ptr [rsi + 36]
	mov dword ptr [rbp - 96], eax
	xor edi, edi
.L819cc:
	mov eax, edi
	shr eax, 2
	add eax, dword ptr [rbp - 80]
	cmp eax, r13d
	cmovge eax, ebx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	mulss xmm0, xmm2
	addss xmm0, xmm3
	cvttss2si edx, xmm0
	xor r9d, r9d
	test edx, edx
	cmovle edx, r9d
	inc eax
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	mulss xmm0, xmm2
	addss xmm0, xmm3
	cvttss2si r10d, xmm0
	lea eax, [rdx + 1]
	cmp eax, r10d
	cmovg r10d, eax
	mov eax, dword ptr [rbp - 56]
	cmp eax, r10d
	cmovl r10d, eax
	mov dword ptr [rbp - 208], r9d
	movdqa xmmword ptr [rbp - 224], xmm4
	cmp edx, r10d
	jge .L81b69
	mov rbx, r13
	mov ecx, edi
	and ecx, 3
	add ecx, dword ptr [rbp - 48]
	mov rsi, r12
	cmp ecx, r12d
	cmovge ecx, dword ptr [rbp - 144]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ecx
	mulss xmm0, xmm8
	movaps xmm1, xmmword ptr [rbp - 128]
	addss xmm0, xmm1
	cvttss2si eax, xmm0
	xor r8d, r8d
	test eax, eax
	cmovle eax, r8d
	inc ecx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ecx
	mulss xmm0, xmm8
	addss xmm0, xmm1
	cvttss2si ecx, xmm0
	lea r9d, [rax + 1]
	cmp r9d, ecx
	cmovg ecx, r9d
	mov r9d, dword ptr [rbp - 256]
	cmp r9d, ecx
	cmovl ecx, r9d
	mov edx, edx
	mov r9d, r10d
	movdqa xmm0, xmmword ptr [rbp - 224]
	mov r10d, dword ptr [rbp - 208]
	mov r11, rcx
	sub r11, rax
	lea r12, [4*rax]
	lea r13, [4*rdx]
.L81aca:
	cmp eax, ecx
	jge .L81afc
	movsxd r8, dword ptr [r15 + 32]
	mov r14, qword ptr [r15 + 88]
	add r14, r12
	imul r8, r13
	add r8, r14
	xor r14d, r14d
.L81ae3:
	pmovzxbd xmm1, dword ptr [r8 + 4*r14]
	paddd xmm0, xmm1
	inc r14
	cmp r11, r14
	jne .L81ae3
	add r10d, r14d
	mov r8d, r10d
.L81afc:
	inc rdx
	add r13, 4
	cmp rdx, r9
	jne .L81aca
	movdqa xmmword ptr [rbp - 224], xmm0
	mov dword ptr [rbp - 208], r10d
	test r8d, r8d
	je .L81b5a
	mov r10d, r8d
	shr r10d
	xor ecx, ecx
	lea r11, [rbp - 224]
	xor r9d, r9d
	mov r12, rsi
	mov r13, rbx
	mov ebx, dword ptr [rbp - 240]
.L81b3a:
	mov eax, dword ptr [r11]
	add eax, r10d
	xor edx, edx
	div r8d
	shl eax, cl
	or r9d, eax
	add rcx, 8
	add r11, 4
	cmp rcx, 32
	jne .L81b3a
	jmp .L81b69
.L81b5a:
	xor r9d, r9d
	mov r12, rsi
	mov r13, rbx
	mov ebx, dword ptr [rbp - 240]
.L81b69:
	cmp dword ptr [rbp - 96], 0
	je .L81ba0
	mov eax, r9d
	shr eax, 16
	mov esi, 255
	and eax, esi
	mov ecx, r9d
	shr ecx, 8
	and ecx, esi
	mov edx, r9d
	and edx, esi
	cmp eax, ecx
	cmova ecx, eax
	cmp ecx, edx
	cmovbe ecx, edx
	shl ecx, 24
	and r9d, 16777215
	or r9d, ecx
.L81ba0:
	mov dword ptr [rbp + 4*rdi - 448], r9d
	inc rdi
	cmp rdi, 16
	jne .L819cc
	lea rdi, [rbp - 448]
	mov r14, qword ptr [rbp - 192]
	mov rsi, r14
	call encode_bc_texture_block
	pxor xmm4, xmm4
	movaps xmm3, xmmword ptr [rbp - 320]
	movaps xmm2, xmmword ptr [rbp - 272]
	movaps xmm8, xmmword ptr [rbp - 336]
	mov eax, dword ptr [rbp - 48]
	add eax, 4
	add r14, 16
	mov qword ptr [rbp - 192], r14
	mov dword ptr [rbp - 48], eax
	cmp eax, r12d
	mov rsi, qword ptr [rbp - 104]
	jl .L819c4
.L81c06:
	mov eax, dword ptr [rbp - 80]
	add eax, 4
	mov dword ptr [rbp - 80], eax
	cmp eax, r13d
	mov ecx, dword ptr [rbp - 304]
	jl .L819b8
	jmp .L81f27
.L81c23:
	mov eax, dword ptr [rcx + 32]
	pextrw esi, xmm4, 1
	add esi, eax
	mov rdx, rax
	neg eax
	mov qword ptr [rbp - 144], rsi
	mov dword ptr [rbp - 60], eax
	cmp esi, eax
	jle .L81f0f
	pextrw eax, xmm4, 0
	add edx, eax
	mov qword ptr [rbp - 80], rdx
	lea eax, [rdx - 1]
	mov dword ptr [rbp - 240], eax
	mov rax, qword ptr [rbp - 144]
	dec eax
	mov dword ptr [rbp - 256], eax
	mov rax, qword ptr [rbp - 176]
	lea r15d, [4*rax - 1]
	shl dword ptr [rbp - 128], 2
	mov rax, qword ptr [rbp - 56]
	lea ebx, [4*rax - 1]
	shl r14d, 2
	movshdup xmm2, xmm8
	movshdup xmm3, xmm7
	movd dword ptr [rbp - 336], xmm1
	pextrd dword ptr [rbp - 272], xmm1, 1
	pxor xmm4, xmm4
	mov eax, dword ptr [rbp - 60]
	mov dword ptr [rbp - 48], eax
	movaps xmmword ptr [rbp - 176], xmm2
	movaps xmmword ptr [rbp - 384], xmm3
.L81cbc:
	mov eax, dword ptr [rbp - 60]
	mov dword ptr [rbp - 96], eax
	cmp dword ptr [rbp - 80], eax
	jle .L81efa
.L81ccb:
	mov eax, dword ptr [rcx + 36]
	mov dword ptr [rbp - 56], eax
	mov rdi, qword ptr [rbp - 224]
	xor r8d, r8d
.L81cdb:
	mov edx, r8d
	and edx, 3
	add edx, dword ptr [rbp - 96]
	cmp edx, dword ptr [rbp - 80]
	cmovge edx, dword ptr [rbp - 240]
	mov r10d, r8d
	shr r10d, 2
	add r10d, dword ptr [rbp - 48]
	cmp r10d, dword ptr [rbp - 144]
	cmovge r10d, dword ptr [rbp - 256]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	mulss xmm0, xmm8
	addss xmm0, xmm7
	cvttss2si eax, xmm0
	xor r9d, r9d
	test eax, eax
	cmovle eax, r9d
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r10d
	mulss xmm0, xmm2
	addss xmm0, xmm3
	cvttss2si ecx, xmm0
	test ecx, ecx
	cmovle ecx, r9d
	inc edx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	mulss xmm0, xmm8
	addss xmm0, xmm7
	cvttss2si edx, xmm0
	lea esi, [rax + 1]
	cmp esi, edx
	cmovg edx, esi
	mov esi, dword ptr [rbp - 336]
	cmp esi, edx
	cmovl edx, esi
	inc r10d
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r10d
	mulss xmm0, xmm2
	addss xmm0, xmm3
	cvttss2si r10d, xmm0
	lea esi, [rcx + 1]
	cmp esi, r10d
	cmovg r10d, esi
	mov esi, dword ptr [rbp - 272]
	cmp esi, r10d
	cmovl r10d, esi
	mov dword ptr [rbp - 352], r9d
	movdqa xmmword ptr [rbp - 368], xmm4
	cmp ecx, r10d
	jge .L81e56
	movdqa xmm0, xmmword ptr [rbp - 368]
	xor r11d, r11d
	mov r9d, dword ptr [rbp - 352]
.L81dc1:
	cmp eax, edx
	jge .L81e05
	cmp ecx, r15d
	mov esi, r15d
	cmovl esi, ecx
	sub esi, dword ptr [rbp - 128]
	movsxd rsi, esi
	imul rsi, r12
	lea r13, [rdi + 4*rsi]
	mov esi, eax
.L81dde:
	cmp esi, ebx
	mov r11d, ebx
	cmovl r11d, esi
	sub r11d, r14d
	movsxd r11, r11d
	pmovzxbd xmm1, dword ptr [r13 + 4*r11]
	paddd xmm0, xmm1
	inc r9d
	inc esi
	mov r11d, r9d
	cmp edx, esi
	jne .L81dde
.L81e05:
	inc ecx
	cmp ecx, r10d
	jne .L81dc1
	movdqa xmmword ptr [rbp - 368], xmm0
	mov dword ptr [rbp - 352], r9d
	test r11d, r11d
	je .L81e53
	mov r10d, r11d
	shr r10d
	xor ecx, ecx
	lea r13, [rbp - 368]
	xor r9d, r9d
.L81e32:
	mov eax, dword ptr [r13]
	add eax, r10d
	xor edx, edx
	div r11d
	shl eax, cl
	or r9d, eax
	add rcx, 8
	add r13, 4
	cmp rcx, 32
	jne .L81e32
	jmp .L81e56
.L81e53:
	xor r9d, r9d
.L81e56:
	cmp dword ptr [rbp - 56], 0
	je .L81e8d
	mov eax, r9d
	shr eax, 16
	mov esi, 255
	and eax, esi
	mov ecx, r9d
	shr ecx, 8
	and ecx, esi
	mov edx, r9d
	and edx, esi
	cmp eax, ecx
	cmova ecx, eax
	cmp ecx, edx
	cmovbe ecx, edx
	shl ecx, 24
	and r9d, 16777215
	or r9d, ecx
.L81e8d:
	mov dword ptr [rbp + 4*r8 - 448], r9d
	inc r8
	cmp r8, 16
	jne .L81cdb
	lea rdi, [rbp - 448]
	mov r13, qword ptr [rbp - 192]
	mov rsi, r13
	call encode_bc_texture_block
	pxor xmm4, xmm4
	movaps xmm3, xmmword ptr [rbp - 384]
	movaps xmm2, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 304]
	movaps xmm7, xmmword ptr [rbp - 320]
	mov eax, dword ptr [rbp - 96]
	add eax, 4
	add r13, 16
	mov qword ptr [rbp - 192], r13
	mov dword ptr [rbp - 96], eax
	cmp eax, dword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 104]
	jl .L81ccb
.L81efa:
	mov eax, dword ptr [rbp - 48]
	add eax, 4
	mov dword ptr [rbp - 48], eax
	cmp eax, dword ptr [rbp - 144]
	jl .L81cbc
.L81f0f:
	mov rdi, qword ptr [rbp - 224]
	test rdi, rdi
	je .L81f27
	mov qword ptr [rbp - 216], rdi
	call operator_delete
.L81f27:
	mov al, 1
.L81f29:
	add rsp, 408
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size decode_picture_to_texture, . - decode_picture_to_texture
.endif

// Thread that opens the store and loads requested pictures.
.ifndef FROM_C_run_picture_loader_thread
	.section .text.run_picture_loader_thread,"ax",@progbits
	.globl run_picture_loader_thread
	.type run_picture_loader_thread,@function
run_picture_loader_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	cmp byte ptr [rip + textures_byte_383c49], 1
	jne .L8202d
	cmp byte ptr [rip + textures_byte_383c48], 0
	jne .L8202d
	lea rdi, [rip + aPlatformTtdbUi]
	lea rsi, [rip + textures_data_383c58]
	call find_game_class_method
	test al, al
	je .L81fa5
	lea rsi, [rip + block_383ba8]
	lea rdx, [rip + read_texture_store_bytes]
	lea r8, [rip + pause_loader_periodically]
	lea rdi, [rbp - 176]
	xor ecx, ecx
	call open_texture_store
	jmp .L81fb8
.L81fa5:
	lea rsi, [rip + aTheGameSPictur_0]
	lea rdi, [rbp - 176]
	call string_assign_from_cstring
.L81fb8:
	test byte ptr [rip + block_383bd8], 1
	je .L81fcd
	mov rdi, qword ptr [rip + long_383be8]
	call operator_delete
.L81fcd:
	mov rax, qword ptr [rbp - 160]
	mov qword ptr [rip + long_383be8], rax
	movups xmm0, xmmword ptr [rbp - 176]
	movups xmmword ptr [rip + block_383bd8], xmm0
	movzx ecx, byte ptr [rip + block_383bd8]
	mov edx, ecx
	shr edx
	test cl, 1
	cmovne rdx, qword ptr [rip + textures_data_383be0]
	mov byte ptr [rip + textures_byte_383c48], 1
	lea rcx, [rip + textures_data_383bd9]
	cmovne rcx, rax
	test rdx, rdx
	lea rsi, [rip + aTheStoreIsOpen]
	cmovne rsi, rcx
	lea rdi, [rip + aPicturesGamePh]
	xor eax, eax
	call write_log_line_cc1cc
.L8202d:
	mov rax, qword ptr [rip + textures_data_383b98]
	mov rcx, qword ptr [rip + block_383b90]
	mov rdx, rax
	sub rdx, rcx
	je .L8287a
	lea r15, [rbp - 95]
	xor esi, esi
.L8204d:
	mov rdi, rsi
	not rdi
	add rdx, rcx
	mov rdi, qword ptr [rdx + 8*rdi]
	cmp byte ptr [rdi + 9], 0
	jne .L82861
	movzx eax, byte ptr [rdi + 64]
	test al, 1
	je .L82072
	mov rax, qword ptr [rdi + 72]
	jmp .L82074
.L82072:
	shr eax
.L82074:
	test rax, rax
	mov qword ptr [rbp - 48], rdi
	je .L821db
	lea rsi, [rdi + 64]
	lea r14, [rbp - 176]
	mov rdi, r14
	call read_picture_file_text
	mov rax, qword ptr [rbp - 48]
	lea rbx, [rax + 32]
	mov rax, qword ptr [rbp - 48]
	lea r12, [rax + 36]
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	lea rcx, [rip + pause_loader_periodically]
	call stbi_load_from_memory
	mov r10, qword ptr [rbp - 48]
	mov qword ptr [r10 + 88], rax
	test byte ptr [rbp - 176], 1
	je .L820de
	mov rdi, qword ptr [rbp - 160]
	call operator_delete
	mov r10, qword ptr [rbp - 48]
	mov rax, qword ptr [r10 + 88]
.L820de:
	lea rsi, [rip + aThePictureCann]
	test rax, rax
	je .L8236a
	lea rcx, [r10 + 40]
	mov qword ptr [rbp - 56], rcx
	xor r14d, r14d
	mov r8d, 255
.L820ff:
	test rax, rax
	je .L82129
	movsxd rdx, dword ptr [rbx]
	movsxd rcx, dword ptr [r12]
	imul rcx, rdx
	mov rdx, rcx
	movabs rsi, 4611686018427387903
	and rdx, rsi
	cmp r14, rdx
	jb .L82141
	jmp .L82210
.L82129:
	mov rcx, qword ptr [r10 + 48]
	sub rcx, qword ptr [r10 + 40]
	mov rdx, rcx
	shr rdx, 2
	cmp r14, rdx
	jae .L82214
.L82141:
	mov ecx, dword ptr [rax + 4*r14]
	mov edx, ecx
	shr edx, 24
	mov edi, ecx
	and edi, 4278190080
	mov esi, ecx
	and esi, r8d
	imul esi, edx
	add esi, 127
	mov r9d, 65535
	and esi, r9d
	imul esi, esi, 32897
	shr esi, 7
	and esi, 33488896
	or esi, edi
	mov edi, ecx
	shr edi, 8
	and edi, r8d
	imul edi, edx
	add edi, 127
	and edi, r9d
	imul edi, edi, 32897
	shr edi, 15
	and edi, 130816
	shr ecx, 16
	and ecx, r8d
	imul ecx, edx
	add ecx, 127
	and ecx, r9d
	imul ecx, ecx, 32897
	shr ecx, 23
	or ecx, esi
	or ecx, edi
	mov dword ptr [rax + 4*r14], ecx
	test r14d, 4095
	jne .L821d3
	call pause_loader_periodically
	mov r10, qword ptr [rbp - 48]
	mov r8d, 255
	mov rax, qword ptr [r10 + 88]
.L821d3:
	inc r14
	jmp .L820ff
.L821db:
	mov rdx, qword ptr [rdi]
	lea rcx, [rdi + 32]
	mov r9, qword ptr [rip + block_383ba8]
	mov rax, qword ptr [rip + textures_data_383bb0]
	mov qword ptr [rsp], rax
	lea rdi, [rbp - 96]
	lea rsi, [rip + block_383ba8]
	lea r8, [rip + pause_loader_periodically]
	call read_store_picture
	jmp .L82373
.L82210:
	shl rcx, 2
.L82214:
	lea rsi, [rip + data_15b0c2]
	cmp rcx, 1048577
	jb .L8236a
	mov ecx, dword ptr [r10 + 32]
	mov eax, dword ptr [r10 + 36]
	lea edx, [rcx + 3]
	add ecx, 6
	test edx, edx
	cmovns ecx, edx
	sar ecx, 2
	movsxd rdx, ecx
	lea ecx, [rax + 3]
	lea esi, [rax + 6]
	test ecx, ecx
	cmovns esi, ecx
	sar esi, 2
	movsxd rcx, esi
	imul rcx, rdx
	shl rcx, 4
	mov rdi, qword ptr [r10 + 48]
	mov rdx, qword ptr [r10 + 40]
	sub rdi, rdx
	mov rsi, rcx
	sub rsi, rdi
	jbe .L82280
	mov rdi, qword ptr [rbp - 56]
	call vector_append_zero_bytes
	mov r10, qword ptr [rbp - 48]
	mov eax, dword ptr [r12]
	jmp .L82289
.L82280:
	jae .L82289
	add rdx, rcx
	mov qword ptr [r10 + 48], rdx
.L82289:
	test eax, eax
	jle .L8234a
	xor r14d, r14d
	xor r13d, r13d
.L82297:
	mov edx, dword ptr [rbx]
	test edx, edx
	jle .L82333
	mov r15, r12
	movsxd r14, r14d
	xor r12d, r12d
.L822aa:
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rcx + 88]
	mov ecx, dword ptr [rcx + 36]
	dec ecx
	movsxd rdx, edx
	lea esi, [rdx - 1]
	xor edi, edi
.L822bf:
	mov r8d, edi
	shr r8d, 2
	or r8d, r13d
	cmp r8d, ecx
	cmovge r8d, ecx
	movsxd r8, r8d
	imul r8, rdx
	mov r9d, edi
	and r9d, 3
	or r9d, r12d
	cmp r9d, esi
	cmovge r9d, esi
	movsxd r9, r9d
	lea r8, [rax + 4*r8]
	mov r8d, dword ptr [r8 + 4*r9]
	mov dword ptr [rbp + 4*rdi - 176], r8d
	inc rdi
	cmp rdi, 16
	jne .L822bf
	mov rsi, r14
	shl rsi, 4
	mov rax, qword ptr [rbp - 56]
	add rsi, qword ptr [rax]
	lea rdi, [rbp - 176]
	call encode_bc_texture_block
	add r12d, 4
	inc r14
	mov edx, dword ptr [rbx]
	cmp r12d, edx
	jl .L822aa
	mov r12, r15
.L82333:
	add r13d, 4
	call pause_loader_periodically
	cmp r13d, dword ptr [r12]
	mov r10, qword ptr [rbp - 48]
	jl .L82297
.L8234a:
	mov rdi, qword ptr [r10 + 88]
	call free
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax + 88], 0
	lea rsi, [rip + data_15b0c2]
	lea r15, [rbp - 95]
.L8236a:
	lea rdi, [rbp - 96]
	call string_assign_from_cstring
.L82373:
	movzx eax, byte ptr [rbp - 96]
	test al, 1
	je .L82381
	mov rcx, qword ptr [rbp - 88]
	jmp .L82385
.L82381:
	mov ecx, eax
	shr ecx
.L82385:
	mov r8, qword ptr [rbp - 48]
	test rcx, rcx
	je .L823ea
	movzx ecx, byte ptr [r8 + 64]
	test cl, 1
	je .L8239e
	mov rdx, qword ptr [r8 + 72]
	jmp .L823a2
.L8239e:
	mov edx, ecx
	shr edx
.L823a2:
	test rdx, rdx
	je .L823b2
	test cl, 1
	je .L823c9
	mov rsi, qword ptr [r8 + 80]
	jmp .L823cd
.L823b2:
	mov rdx, r15
	test al, 1
	je .L823bd
	mov rdx, qword ptr [rbp - 80]
.L823bd:
	mov rsi, qword ptr [r8]
	lea rdi, [rip + aPicturesGamePh_0]
	jmp .L823df
.L823c9:
	lea rsi, [r8 + 65]
.L823cd:
	mov rdx, r15
	test al, 1
	je .L823d8
	mov rdx, qword ptr [rbp - 80]
.L823d8:
	lea rdi, [rip + aPicturesSS]
.L823df:
	xor eax, eax
	call write_log_line_cc1cc
	mov r8, qword ptr [rbp - 48]
.L823ea:
	movzx ecx, byte ptr [rbp - 96]
	mov eax, ecx
	and al, 1
	je .L823fa
	mov rcx, qword ptr [rbp - 88]
	jmp .L823fc
.L823fa:
	shr ecx
.L823fc:
	test rcx, rcx
	je .L8240b
	mov byte ptr [r8 + 9], 3
	jmp .L8283f
.L8240b:
	mov al, byte ptr [r8 + 8]
	cmp al, 1
	jne .L824ca
	mov rax, qword ptr [r8 + 40]
	mov rcx, qword ptr [r8 + 48]
	cmp rcx, rax
	je .L8270f
	lea rbx, [r8 + 32]
	xor r14d, r14d
.L8242f:
	test byte ptr [rax + r14], 15
	jne .L824b3
	mov rax, r14
	shr rax, 4
	mov ecx, dword ptr [rbx]
	lea edx, [rcx + 3]
	add ecx, 6
	test edx, edx
	cmovns ecx, edx
	sar ecx, 2
	cdq
	idiv ecx
	mov rdi, rbx
	mov esi, edx
	mov edx, eax
	lea rcx, [rbp - 176]
	call decode_surface_bc7_block
	movaps xmm1, xmmword ptr [rip + block_16ba20]
	xor eax, eax
.L8246c:
	movaps xmm0, xmmword ptr [rbp + 4*rax - 176]
	orps xmm0, xmm1
	movaps xmmword ptr [rbp + 4*rax - 176], xmm0
	add rax, 4
	cmp rax, 16
	jne .L8246c
	mov r12, qword ptr [rbp - 48]
	mov rsi, qword ptr [r12 + 40]
	add rsi, r14
	lea rdi, [rbp - 176]
	call encode_bc_texture_block
	call pause_loader_periodically
	mov r8, r12
	mov rax, qword ptr [r12 + 40]
	mov rcx, qword ptr [r12 + 48]
.L824b3:
	add r14, 16
	mov rdx, rcx
	sub rdx, rax
	cmp r14, rdx
	jb .L8242f
	mov al, byte ptr [r8 + 8]
.L824ca:
	cmp al, 2
	jne .L8270f
	lea rax, [r8 + 32]
	mov qword ptr [rbp - 56], rax
	lea rdi, [rbp - 200]
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	movabs rax, 1099511628288
	mov qword ptr [rbp - 208], rax
	mov esi, 131072
	mov rbx, r8
	call vector_append_zero_bytes
	mov eax, 512
	sub eax, dword ptr [rbx + 32]
	mov ecx, eax
	shr ecx, 31
	add ecx, eax
	sar ecx
	mov eax, 256
	sub eax, dword ptr [rbx + 36]
	neg ecx
	mov dword ptr [rbp - 64], ecx
	mov ecx, eax
	shr ecx, 31
	add ecx, eax
	sar ecx
	neg ecx
	mov dword ptr [rbp - 60], ecx
	mov dword ptr [rbp - 68], 4294967295
	xor esi, esi
.L82542:
	mov rax, rsi
	shl rax, 9
	mov qword ptr [rbp - 112], rax
	xor ebx, ebx
	mov qword ptr [rbp - 104], rsi
.L82553:
	xor r15d, r15d
	mov r10d, 255
	mov r11, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 60]
.L8256a:
	mov r13d, r15d
	and r13d, 3
	or r13d, ebx
	add r13d, ecx
	mov dword ptr [rbp + 4*r15 - 272], 4279966757
	js .L8266f
	mov r14d, r15d
	shr r14d, 2
	or r14d, esi
	add r14d, edx
	js .L8266f
	mov r12d, dword ptr [rax]
	cmp r13d, r12d
	jge .L8266f
	cmp r14d, dword ptr [r11 + 36]
	jge .L8266f
	mov edx, r14d
	shr edx, 2
	add r12d, 3
	shr r12d, 2
	imul r12d, edx
	mov esi, r13d
	shr esi, 2
	add r12d, esi
	cmp r12d, dword ptr [rbp - 68]
	je .L825f1
	mov rdi, qword ptr [rbp - 56]
	lea rcx, [rbp - 176]
	call decode_surface_bc7_block
	mov r11, qword ptr [rbp - 48]
	mov r10d, 255
	mov dword ptr [rbp - 68], r12d
.L825f1:
	and r14d, 3
	and r13d, 3
	lea eax, [r13 + 4*r14]
	mov eax, dword ptr [rbp + 4*rax - 176]
	mov edx, eax
	shr edx, 24
	mov esi, edx
	xor esi, 255
	mov edi, 4278190080
	mov ecx, 4294967288
.L8261c:
	add ecx, 8
	mov r8d, eax
	shr r8d, cl
	and r8d, r10d
	imul r8d, edx
	mov r9d, 4279966757
	shr r9d, cl
	and r9d, r10d
	imul r9d, esi
	add r8d, r9d
	add r8d, 127
	imul r8, r8, 16843010
	shr r8, 32
	shl r8d, cl
	or edi, r8d
	cmp ecx, 16
	jb .L8261c
	mov dword ptr [rbp + 4*r15 - 272], edi
	mov rax, qword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 60]
	mov rsi, qword ptr [rbp - 104]
.L8266f:
	inc r15
	cmp r15, 16
	jne .L8256a
	lea rsi, [4*rbx]
	add rsi, qword ptr [rbp - 200]
	add rsi, qword ptr [rbp - 112]
	lea rdi, [rbp - 272]
	call encode_bc_texture_block
	mov rsi, qword ptr [rbp - 104]
	lea rax, [rbx + 4]
	cmp rbx, 508
	mov rbx, rax
	jb .L82553
	lea rbx, [rsi + 4]
	mov r14, rsi
	call pause_loader_periodically
	cmp r14, 252
	mov rsi, rbx
	jb .L82542
	mov rax, qword ptr [rbp - 208]
	mov r8, qword ptr [rbp - 48]
	mov qword ptr [r8 + 32], rax
	mov rdi, qword ptr [r8 + 40]
	test rdi, rdi
	je .L826f4
	mov qword ptr [r8 + 48], rdi
	call operator_delete
	mov r8, qword ptr [rbp - 48]
.L826f4:
	movups xmm0, xmmword ptr [rbp - 200]
	movups xmmword ptr [r8 + 40], xmm0
	mov rax, qword ptr [rbp - 184]
	mov qword ptr [r8 + 56], rax
	lea r15, [rbp - 95]
.L8270f:
	mov rcx, qword ptr [r8 + 88]
	test rcx, rcx
	je .L8272a
	movsxd rax, dword ptr [r8 + 32]
	movsxd rbx, dword ptr [r8 + 36]
	imul rbx, rax
	shl rbx, 2
	jmp .L82732
.L8272a:
	mov rbx, qword ptr [r8 + 48]
	sub rbx, qword ptr [r8 + 40]
.L82732:
	mov rax, qword ptr [rip + textures_long_383c40]
	lea rdx, [rax + rbx]
	cmp rdx, 12582913
	jb .L827fa
.L8274a:
	mov rcx, qword ptr [rip + block_383b90]
	mov rdx, qword ptr [rip + textures_data_383b98]
	cmp rcx, rdx
	je .L827f6
	xor r14d, r14d
.L82764:
	mov rsi, qword ptr [rcx]
	cmp byte ptr [rsi + 9], 1
	jne .L8277e
	test r14, r14
	je .L8277b
	mov edi, dword ptr [rsi + 24]
	cmp edi, dword ptr [r14 + 24]
	jae .L8277e
.L8277b:
	mov r14, rsi
.L8277e:
	add rcx, 8
	cmp rcx, rdx
	jne .L82764
	test r14, r14
	je .L827f6
	mov rdi, qword ptr [r14 + 88]
	test rdi, rdi
	je .L827a7
	movsxd rdx, dword ptr [r14 + 32]
	movsxd rcx, dword ptr [r14 + 36]
	imul rcx, rdx
	shl rcx, 2
	jmp .L827af
.L827a7:
	mov rcx, qword ptr [r14 + 48]
	sub rcx, qword ptr [r14 + 40]
.L827af:
	sub rax, rcx
	mov qword ptr [rip + textures_long_383c40], rax
	call free
	mov qword ptr [r14 + 88], 0
	lea rdi, [r14 + 40]
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	call assign_bytes_to_vector
	mov byte ptr [r14 + 9], 2
	mov rax, qword ptr [rip + textures_long_383c40]
	lea rcx, [rax + rbx]
	cmp rcx, 12582912
	mov r8, qword ptr [rbp - 48]
	ja .L8274a
.L827f6:
	mov rcx, qword ptr [r8 + 88]
.L827fa:
	test rcx, rcx
	je .L82811
	movsxd rdx, dword ptr [r8 + 32]
	movsxd rcx, dword ptr [r8 + 36]
	imul rcx, rdx
	shl rcx, 2
	jmp .L82819
.L82811:
	mov rcx, qword ptr [r8 + 48]
	sub rcx, qword ptr [r8 + 40]
.L82819:
	add rcx, rax
	mov qword ptr [rip + textures_long_383c40], rcx
	mov eax, dword ptr [rip + textures_int_383c50]
	inc eax
	mov dword ptr [rip + textures_int_383c50], eax
	mov dword ptr [r8 + 24], eax
	mov byte ptr [r8 + 9], 1
	mov al, byte ptr [rbp - 96]
	and al, 1
.L8283f:
	test al, al
	je .L8284c
	mov rdi, qword ptr [rbp - 80]
	call operator_delete
.L8284c:
	mov rax, qword ptr [rip + textures_data_383b98]
	mov rsi, -1
	mov rcx, qword ptr [rip + block_383b90]
.L82861:
	inc rsi
	mov rdx, rax
	sub rdx, rcx
	mov rdi, rdx
	sar rdi, 3
	cmp rsi, rdi
	jb .L8204d
.L8287a:
	mov byte ptr [rip + textures_byte_383c54], 0
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	lea rax, [rip + gamePicture]
	jmp inside_434d7
	lea rax, [rip + get_picture_store_message]
	jmp inside_434d7
	.size run_picture_loader_thread, . - run_picture_loader_thread
.endif

// Returns the game's picture of a vehicle, weapon or person.
.ifndef FROM_C_gamePicture
	.section .text.gamePicture,"ax",@progbits
	.globl gamePicture
	.type gamePicture,@function
gamePicture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov qword ptr [rbp - 168], rdx
	mov rbx, rsi
	mov r15, rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 80], 0
	test rsi, rsi
	je .L828f3
	mov esi, 16
	mov rdi, rbx
	call measure_text_length_limited
	mov r14, rax
	jmp .L828f6
.L828f3:
	xor r14d, r14d
.L828f6:
	mov qword ptr [rbp - 104], r15
	test r15, r15
	je .L8294b
	lea rsi, [rip + aVehicle]
	mov r15, qword ptr [rbp - 104]
	mov rdi, r15
	call strcmp
	mov r12d, eax
	lea rsi, [rip + aPed]
	mov rdi, r15
	call strcmp
	mov r15d, eax
	test eax, eax
	sete r13b
	test r12d, r12d
	je .L82963
	test r15d, r15d
	je .L82963
	lea rsi, [rip + aWeapon]
	mov rdi, qword ptr [rbp - 104]
	call strcmp
	test eax, eax
	je .L82963
.L8294b:
	lea rsi, [rip + aNoPicturesOfTh]
	lea rdi, [rbp - 96]
	call string_assign_cstring
.L8295b:
	xor r13d, r13d
	xor r12d, r12d
	jmp .L829d2
.L82963:
	mov qword ptr [rbp - 72], r13
	cmp r14, 16
	je .L82973
	cmp r14, 8
	jne .L829bb
.L82973:
	xor r13d, r13d
	xor eax, eax
.L82978:
	movzx ecx, byte ptr [rbx + rax]
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L8298c
	lea edx, [rcx - 97]
	cmp dl, 5
	ja .L829bb
.L8298c:
	mov rdx, r13
	shl rdx, 4
	lea rsi, [rcx - 87]
	mov r13, rcx
	add r13, -48
	cmp cl, 58
	cmovae r13, rsi
	or r13, rdx
	inc rax
	cmp r14, rax
	jne .L82978
	cmp byte ptr [rbx + r14], 0
	je .L82c99
.L829bb:
	lea rsi, [rip + aAKeyIs8Or16Low]
.L829c2:
	lea rdi, [rbp - 96]
	call string_assign_cstring
.L829cb:
	xor r12d, r12d
.L829ce:
	mov r13, qword ptr [rbp - 72]
.L829d2:
	movzx eax, byte ptr [rbp - 96]
	test al, 1
	je .L829e0
	mov rax, qword ptr [rbp - 88]
	jmp .L829e2
.L829e0:
	shr eax
.L829e2:
	test r12, r12
	je .L82a15
	test rax, rax
	jne .L82a15
	lea r8, [rbp - 96]
	mov rdi, r12
	mov esi, 3
	mov rdx, qword ptr [rbp - 168]
	mov ecx, 1
	call load_picture_from_store
	mov r15d, eax
	cmp eax, -1
	jne .L82c75
.L82a15:
	mov rax, qword ptr [rbp - 104]
	test rax, rax
	lea rsi, [rip + aNone]
	cmovne rsi, rax
	lea r15, [rbp - 272]
	mov rdi, r15
	call string_assign_from_cstring
	lea rsi, [rip + text_1583d9]
	mov rdi, r15
	call string_append_cstring
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 112], rcx
	movups xmm0, xmmword ptr [rax]
	movaps xmmword ptr [rbp - 128], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	test rbx, rbx
	je .L82a7b
	lea rdi, [rbp - 248]
	mov rsi, rbx
	mov rdx, r14
	call string_init_with_length
	jmp .L82a8e
.L82a7b:
	lea rsi, [rip + aNone]
	lea rdi, [rbp - 248]
	call string_assign_from_cstring
.L82a8e:
	lea rax, [rbp - 247]
	movzx ecx, byte ptr [rax - 1]
	mov edx, ecx
	shr edx
	test cl, 1
	mov rsi, qword ptr [rax + 15]
	cmove rsi, rax
	cmovne rdx, qword ptr [rax + 7]
	lea rdi, [rbp - 128]
	call inside_370bc
	movups xmm0, xmmword ptr [rax]
	lea rdi, [rbp - 160]
	movaps xmmword ptr [rdi], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rdi + 16], rcx
	xor ebx, ebx
	mov qword ptr [rax + 16], rbx
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	lea rsi, [rip + text_168893]
	call string_append_cstring
	movups xmm0, xmmword ptr [rax]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rax + 16], rbx
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	movzx eax, byte ptr [rbp - 96]
	mov ecx, eax
	shr ecx
	test al, 1
	mov rdx, qword ptr [rbp - 88]
	cmovne rcx, rdx
	test rcx, rcx
	je .L82b2f
	test al, 1
	jne .L82b52
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rbp - 176], rax
	movaps xmm0, xmmword ptr [rbp - 96]
	movaps xmmword ptr [rbp - 192], xmm0
	jmp .L82b62
.L82b2f:
	lea rax, [rip + aTheGameHasPict]
	lea rsi, [rip + aTheGameHasNoPi]
	test r13b, r13b
	cmovne rsi, rax
	lea rdi, [rbp - 192]
	call string_assign_from_cstring
	jmp .L82b62
.L82b52:
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rbp - 192]
	call basic_string_init
.L82b62:
	lea rax, [rbp - 191]
	movzx ecx, byte ptr [rax - 1]
	mov edx, ecx
	shr edx
	test cl, 1
	mov rsi, qword ptr [rax + 15]
	cmove rsi, rax
	cmovne rdx, qword ptr [rax + 7]
	lea rdi, [rbp - 64]
	call inside_370bc
	mov bl, byte ptr [rax]
	mov r14b, byte ptr [rax + 1]
	mov rcx, qword ptr [rax + 8]
	mov qword ptr [rbp - 202], rcx
	mov rcx, qword ptr [rax + 2]
	mov qword ptr [rbp - 208], rcx
	mov r15, qword ptr [rax + 16]
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	test byte ptr [rip + block_383bf0], 1
	je .L82bcd
	mov rdi, qword ptr [rip + long_383c00]
	call operator_delete
.L82bcd:
	mov byte ptr [rip + block_383bf0], bl
	mov byte ptr [rip + textures_data_383bf1], r14b
	mov rax, qword ptr [rbp - 208]
	mov rcx, qword ptr [rbp - 202]
	mov qword ptr [rip + textures_data_383bf2], rax
	mov qword ptr [rip + textures_data_383bf8], rcx
	mov qword ptr [rip + long_383c00], r15
	test byte ptr [rbp - 192], 1
	je .L82c12
	mov rdi, qword ptr [rbp - 176]
	call operator_delete
.L82c12:
	test byte ptr [rbp - 64], 1
	je .L82c21
	mov rdi, qword ptr [rbp - 48]
	call operator_delete
.L82c21:
	test byte ptr [rbp - 160], 1
	je .L82c36
	mov rdi, qword ptr [rbp - 144]
	call operator_delete
.L82c36:
	test byte ptr [rbp - 248], 1
	je .L82c4b
	mov rdi, qword ptr [rbp - 232]
	call operator_delete
.L82c4b:
	test byte ptr [rbp - 128], 1
	je .L82c5a
	mov rdi, qword ptr [rbp - 112]
	call operator_delete
.L82c5a:
	test byte ptr [rbp - 272], 1
	je .L82c6f
	mov rdi, qword ptr [rbp - 256]
	call operator_delete
.L82c6f:
	mov r15d, 4294967295
.L82c75:
	test byte ptr [rbp - 96], 1
	je .L82c84
	mov rdi, qword ptr [rbp - 80]
	call operator_delete
.L82c84:
	mov eax, r15d
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L82c99:
	mov rax, qword ptr [rbp - 168]
	add eax, 4294966271
	cmp eax, 4294966286
	ja .L82cb8
	lea rsi, [rip + aASizeIs16To102]
	jmp .L829c2
.L82cb8:
	test r12d, r12d
	je .L82ce3
	test r15d, r15d
	je .L82e28
	cmp r14, 8
	jne .L8295b
	mov edi, r13d
	call find_picture_by_hash
	mov r12, rax
	xor r13d, r13d
	jmp .L829d2
.L82ce3:
	call get_first_picture_name_table
	cmp byte ptr [rax], 0
	je .L829cb
	mov r15, rax
.L82cf4:
	mov rdi, r15
	mov esi, 10
	call strchr
	mov rcx, rax
	sub rcx, r15
	lea rdi, [rbp - 64]
	mov rsi, r15
	mov qword ptr [rbp - 224], rax
	mov rdx, rax
	call construct_string_from_range
	test byte ptr [rbp - 64], 1
	lea rdi, [rbp - 63]
	je .L82d2b
	mov rdi, qword ptr [rbp - 48]
.L82d2b:
	call hash_picture_name
	mov r15, rax
	cmp rax, r13
	jne .L82df4
	mov qword ptr [rbp - 216], r15
	test byte ptr [rbp - 64], 1
	lea rdi, [rbp - 63]
	je .L82d51
	mov rdi, qword ptr [rbp - 48]
.L82d51:
	call find_picture_entry_by_name
	test rax, rax
	lea r15, [rbp - 128]
	je .L82d6c
	mov rdi, r15
	mov rsi, rax
	call string_assign_from_cstring
	jmp .L82d94
.L82d6c:
	test byte ptr [rbp - 64], 1
	jne .L82d84
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 112], rax
	movups xmm0, xmmword ptr [rbp - 64]
	movaps xmmword ptr [rbp - 128], xmm0
	jmp .L82d94
.L82d84:
	mov rdx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 48]
	mov rdi, r15
	call basic_string_init
.L82d94:
	lea rdi, [rbp - 160]
	lea rsi, [rip + aGridSmlLVeh]
	mov rdx, r15
	call inside_376f4
	test byte ptr [rbp - 160], 1
	lea rdi, [rbp - 159]
	je .L82dc1
	mov rdi, qword ptr [rbp - 144]
.L82dc1:
	call hash_picture_name
	mov r12, rax
	test byte ptr [rbp - 160], 1
	mov r15, qword ptr [rbp - 216]
	je .L82de5
	mov rdi, qword ptr [rbp - 144]
	call operator_delete
.L82de5:
	test byte ptr [rbp - 128], 1
	je .L82df4
	mov rdi, qword ptr [rbp - 112]
	call operator_delete
.L82df4:
	test byte ptr [rbp - 64], 1
	je .L82e03
	mov rdi, qword ptr [rbp - 48]
	call operator_delete
.L82e03:
	cmp r15, r13
	je .L829ce
	mov rax, qword ptr [rbp - 224]
	mov r15, rax
	inc r15
	cmp byte ptr [rax + 1], 0
	jne .L82cf4
	jmp .L829cb
.L82e28:
	mov rdi, r13
	call find_picture_by_long_key
	mov r12, rax
	mov r13b, 1
	jmp .L829d2
	.size gamePicture, . - gamePicture
.endif

// Copies the store's status text.
.ifndef FROM_C_get_picture_store_message
	.section .text.get_picture_store_message,"ax",@progbits
	.globl get_picture_store_message
	.type get_picture_store_message,@function
get_picture_store_message:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, rdi
	test byte ptr [rip + block_383bf0], 1
	je .L82e56
	mov rdi, qword ptr [rip + long_383c00]
	jmp .L82e5d
.L82e56:
	lea rdi, [rip + textures_data_383bf1]
.L82e5d:
	pop rbp
	jmp copy_text_to_buffer
	int3
	.size get_picture_store_message, . - get_picture_store_message
.endif

// Destroys all texture replacement entries and frees the vector.
.ifndef FROM_C_destroy_replacement_vector
	.section .text.destroy_replacement_vector,"ax",@progbits
	.globl destroy_replacement_vector
	.type destroy_replacement_vector,@function
destroy_replacement_vector:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, qword ptr [rdi]
	test r15, r15
	je .L8aaba
	mov rbx, rdi
	mov r14, qword ptr [rdi + 8]
	mov rdi, r15
	cmp r14, r15
	je .L8aaa7
.L8aa91:
	add r14, -8
	mov rdi, r14
	xor esi, esi
	call reset_replacement_pointer
	cmp r14, r15
	jne .L8aa91
	mov rdi, qword ptr [rbx]
.L8aaa7:
	mov qword ptr [rbx + 8], r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L8aaba:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size destroy_replacement_vector, . - destroy_replacement_vector
.endif

// Destroys all texture swap entries and frees the vector.
.ifndef FROM_C_destroy_texture_swap_vector
	.section .text.destroy_texture_swap_vector,"ax",@progbits
	.globl destroy_texture_swap_vector
	.type destroy_texture_swap_vector,@function
destroy_texture_swap_vector:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, qword ptr [rdi]
	test r15, r15
	je .L8ab0e
	mov rbx, rdi
	mov r14, qword ptr [rdi + 8]
	mov rdi, r15
	cmp r14, r15
	je .L8aafb
.L8aae7:
	add r14, -8
	mov rdi, r14
	call destroy_texture_swap
	cmp r14, r15
	jne .L8aae7
	mov rdi, qword ptr [rbx]
.L8aafb:
	mov qword ptr [rbx + 8], r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L8ab0e:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	lea rax, [rip + fill_enumerated_entry_list]
	jmp inside_434d7
	lea rax, [rip + get_texture_dictionary_state]
	jmp inside_434d7
	lea rax, [rip + uiPictureSwap]
	jmp inside_434d7
	lea rax, [rip + remove_ui_picture_swap]
	jmp inside_434d7
	lea rax, [rip + add_map_sprite]
	jmp inside_434d7
	lea rax, [rip + swap_map_sprite]
	jmp inside_434d7
	lea rax, [rip + inside_8b44c]
	jmp inside_434d7
	lea rax, [rip + add_texture_store_swap]
	jmp inside_434d7
	lea rax, [rip + remove_texture_replacement]
	jmp inside_434d7
	lea rax, [rip + replace_texture_from_file]
	jmp inside_434d7
	lea rax, [rip + count_texture_replacement_hits]
	jmp inside_434d7
	.size destroy_texture_swap_vector, . - destroy_texture_swap_vector
.endif

// Uses natives to tell whether a texture dictionary exists and is loaded.
.ifndef FROM_C_get_texture_dictionary_state
	.section .text.get_texture_dictionary_state,"ax",@progbits
	.globl get_texture_dictionary_state
	.type get_texture_dictionary_state,@function
get_texture_dictionary_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14, rdi
	mov ebx, 4294967295
	call is_on_script_thread
	test al, al
	je .L8adbc
	mov esi, 200
	mov rdi, r14
	call measure_text_length_limited
	dec rax
	cmp rax, 199
	ja .L8adbc
	mov rdi, r14
	call hash_picture_name
	mov r14, rax
	lea rsi, [rbp - 48]
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], 0
	movabs rdi, -8629691629910975411
	mov edx, 1
	call call_game_native
	cmp byte ptr [rax], 0
	je .L8adbc
	lea rbx, [rbp - 48]
	mov qword ptr [rbx], r14
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 8], xmm0
	movabs rdi, 5448132557799698304
	mov rsi, rbx
	mov edx, 2
	call call_game_native
	mov qword ptr [rbx], r14
	mov qword ptr [rbx + 8], 0
	movabs rdi, -1516024107499673886
	lea rsi, [rbp - 48]
	mov edx, 1
	call call_game_native
	xor ebx, ebx
	cmp byte ptr [rax], 0
	setne bl
.L8adbc:
	mov eax, ebx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_texture_dictionary_state, . - get_texture_dictionary_state
.endif

// Script function that swaps a picture of the game's UI.
.ifndef FROM_C_uiPictureSwap
	.section .text.uiPictureSwap,"ax",@progbits
	.globl uiPictureSwap
	.type uiPictureSwap,@function
uiPictureSwap:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor r14d, r14d
	test rdi, rdi
	je .L8af21
	mov rbx, rdi
	lea rdi, [rip + aUipictureswap]
	call find_game_texture
	test rax, rax
	je .L8af21
	lea rsi, [rip + return_new_picture]
	mov rdi, rbx
	mov rdx, rax
	call add_ui_picture_swap
	test al, al
	je .L8af21
	mov rdi, qword ptr [rip + textures_block_38ee40]
	mov rcx, qword ptr [rip + textures_data_38ee48]
	mov rax, rdi
	cmp rdi, rcx
	je .L8ae35
	mov rax, rdi
.L8ae25:
	cmp qword ptr [rax], rbx
	je .L8ae35
	add rax, 8
	cmp rax, rcx
	jne .L8ae25
	jmp .L8ae44
.L8ae35:
	mov r14d, 1
	cmp rax, rcx
	jne .L8af21
.L8ae44:
	mov rax, qword ptr [rip + textures_long_38ee50]
	cmp rcx, rax
	jae .L8ae5f
	mov qword ptr [rcx], rbx
	add rcx, 8
	mov rbx, rcx
	jmp .L8af14
.L8ae5f:
	mov r14, rcx
	sub r14, rdi
	sar r14, 3
	lea rdx, [r14 + 1]
	mov rsi, rdx
	shr rsi, 61
	jne .L8af29
	movabs r8, 2305843009213693951
	sub rax, rdi
	mov rsi, rax
	sar rsi, 2
	cmp rsi, rdx
	cmovbe rsi, rdx
	movabs rdx, 9223372036854775800
	cmp rax, rdx
	cmovae rsi, r8
	test rsi, rsi
	je .L8aec7
	lea rdi, [rip + textures_long_38ee50]
	call allocate_pointer_vector
	mov rcx, qword ptr [rip + textures_data_38ee48]
	mov rdi, qword ptr [rip + textures_block_38ee40]
	jmp .L8aecb
.L8aec7:
	xor eax, eax
	xor edx, edx
.L8aecb:
	lea rsi, [rax + 8*r14]
	lea rdx, [rax + 8*rdx]
	mov qword ptr [rsi], rbx
	lea rbx, [rax + 8*r14]
	add rbx, 8
.L8aede:
	cmp rcx, rdi
	je .L8aef5
	mov rax, qword ptr [rcx - 8]
	add rcx, -8
	mov qword ptr [rsi - 8], rax
	add rsi, -8
	jmp .L8aede
.L8aef5:
	mov qword ptr [rip + textures_block_38ee40], rsi
	mov qword ptr [rip + textures_data_38ee48], rbx
	mov qword ptr [rip + textures_long_38ee50], rdx
	test rdi, rdi
	je .L8af14
	call operator_delete
.L8af14:
	mov qword ptr [rip + textures_data_38ee48], rbx
	mov r14d, 1
.L8af21:
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
.L8af29:
	lea rdi, [rip + textures_block_38ee40]
	call throw_entry_vector_length_error
	.size uiPictureSwap, . - uiPictureSwap
.endif

// Looks up a named texture in a loaded dictionary and logs failures.
.ifndef FROM_C_find_game_texture
	.section .text.find_game_texture,"ax",@progbits
	.globl find_game_texture
	.type find_game_texture,@function
find_game_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdx
	mov r14, rsi
	mov rbx, rdi
	mov rdi, rsi
	call get_texture_dictionary_state
	mov r12d, eax
	mov esi, 200
	mov rdi, r15
	call measure_text_length_limited
	dec rax
	cmp rax, 199
	ja .L8afb9
	test r12d, r12d
	jle .L8afbe
	call get_texture_lookup_function
	test rax, rax
	je .L8afa4
	mov r12, rax
	mov rdi, r14
	call hash_picture_name
	mov r13, rax
	mov rdi, r15
	call hash_name_if_present
	mov rdi, r13
	mov esi, eax
	call r12
	mov r12, rax
	test rax, rax
	jne .L8aff5
.L8afa4:
	lea rdi, [rip + aPicturesSSHasN]
	xor r12d, r12d
	mov rsi, rbx
	mov rdx, r14
	mov rcx, r15
	jmp .L8afee
.L8afb9:
	xor r12d, r12d
	jmp .L8aff5
.L8afbe:
	test r14, r14
	lea rdx, [rip + aNone]
	cmovne rdx, r14
	test r12d, r12d
	lea rax, [rip + aIsStillLoading]
	lea rcx, [rip + aIsNoTextureDic]
	cmove rcx, rax
	lea rdi, [rip + aPicturesSSS]
	xor r12d, r12d
	mov rsi, rbx
.L8afee:
	xor eax, eax
	call write_log_line_cc1cc
.L8aff5:
	mov rax, r12
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_game_texture, . - find_game_texture
.endif

// Callback that returns its second argument.
.ifndef FROM_C_return_new_picture
	.section .text.return_new_picture,"ax",@progbits
	.globl return_new_picture
	.type return_new_picture,@function
return_new_picture:
	push rbp
	mov rbp, rsp
	mov rax, rsi
	pop rbp
	ret
	.size return_new_picture, . - return_new_picture
.endif

// Removes one or all entries from the list of swapped UI pictures.
.ifndef FROM_C_remove_ui_picture_swap
	.section .text.remove_ui_picture_swap,"ax",@progbits
	.globl remove_ui_picture_swap
	.type remove_ui_picture_swap,@function
remove_ui_picture_swap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, qword ptr [rip + textures_data_38ee48]
	mov rax, qword ptr [rip + textures_block_38ee40]
	cmp r14, rax
	je .L8b09b
	mov rbx, rdi
	xor r12d, r12d
.L8b034:
	mov rdi, qword ptr [rax + 8*r12]
	test rbx, rbx
	je .L8b045
	cmp rdi, rbx
	mov rdi, rbx
	jne .L8b096
.L8b045:
	call end_ui_picture_swap
	mov rax, qword ptr [rip + textures_block_38ee40]
	lea r14, [rax + 8*r12]
	lea rsi, [rax + 8*r12]
	add rsi, 8
	mov r15, qword ptr [rip + textures_data_38ee48]
	sub r15, rsi
	je .L8b07b
	mov rdi, r14
	mov rdx, r15
	call memmove
	mov rax, qword ptr [rip + textures_block_38ee40]
.L8b07b:
	add r14, r15
	mov qword ptr [rip + textures_data_38ee48], r14
.L8b085:
	mov rcx, r14
	sub rcx, rax
	sar rcx, 3
	cmp r12, rcx
	jb .L8b034
	jmp .L8b09b
.L8b096:
	inc r12
	jmp .L8b085
.L8b09b:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_ui_picture_swap, . - remove_ui_picture_swap
.endif

// Adds a map sprite that uses a picture from a texture dictionary.
.ifndef FROM_C_add_map_sprite
	.section .text.add_map_sprite,"ax",@progbits
	.globl add_map_sprite
	.type add_map_sprite,@function
add_map_sprite:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 120
	mov rbx, rsi
	mov r14, rdi
	lea rdi, [rip + aMapspriteadd]
	mov rsi, r14
	mov rdx, rbx
	call find_game_texture
	test rax, rax
	je .L8b167
	lea rsi, [rip + aVh]
	lea r15, [rbp - 136]
	mov rdi, r15
	call string_assign_from_cstring
	mov rdi, r15
	mov rsi, r14
	call string_append_cstring
	movups xmm0, xmmword ptr [rax]
	lea rdi, [rbp - 80]
	movaps xmmword ptr [rdi], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rdi + 16], rcx
	xor r15d, r15d
	mov qword ptr [rax + 16], r15
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	lea rsi, [rip + text_15a785]
	call string_append_cstring
	movups xmm0, xmmword ptr [rax]
	lea rdi, [rbp - 112]
	movaps xmmword ptr [rdi], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rax + 16], r15
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov rsi, rbx
	call string_append_cstring
	movups xmm0, xmmword ptr [rax]
	movaps xmmword ptr [rbp - 48], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 32], rcx
	mov qword ptr [rax + 16], r15
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	test byte ptr [rbp - 48], 1
	je .L8b16f
	mov rdi, qword ptr [rbp - 32]
	jmp .L8b173
.L8b167:
	xor r15d, r15d
	jmp .L8b1f4
.L8b16f:
	lea rdi, [rbp - 47]
.L8b173:
	call hash_name_if_present
	mov r15d, eax
	test byte ptr [rbp - 48], 1
	je .L8b18a
	mov rdi, qword ptr [rbp - 32]
	call operator_delete
.L8b18a:
	test byte ptr [rbp - 112], 1
	je .L8b199
	mov rdi, qword ptr [rbp - 96]
	call operator_delete
.L8b199:
	test byte ptr [rbp - 80], 1
	je .L8b1a8
	mov rdi, qword ptr [rbp - 64]
	call operator_delete
.L8b1a8:
	test byte ptr [rbp - 136], 1
	je .L8b1ba
	mov rdi, qword ptr [rbp - 120]
	call operator_delete
.L8b1ba:
	mov rdi, r14
	call hash_picture_name
	mov r14, rax
	mov rdi, rbx
	call hash_name_if_present
	mov edi, r15d
	mov esi, 2322687676
	mov rdx, r14
	mov ecx, eax
	call is_map_sprite_known
	test al, al
	jne .L8b1f4
	lea rdi, [rip + aPicturesMapspr]
	xor r15d, r15d
	xor eax, eax
	call write_log_line_cc1cc
.L8b1f4:
	mov eax, r15d
	add rsp, 120
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size add_map_sprite, . - add_map_sprite
.endif

// Replaces a map sprite's picture and remembers the swap.
.ifndef FROM_C_swap_map_sprite
	.section .text.swap_map_sprite,"ax",@progbits
	.globl swap_map_sprite
	.type swap_map_sprite,@function
swap_map_sprite:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	test edi, edi
	je .L8b28d
	mov r14d, edi
	lea rdi, [rip + aMapspriteswap]
	call find_game_texture
	mov dword ptr [rbp - 64], r14d
	mov qword ptr [rbp - 56], 0
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 40], rax
	test rax, rax
	je .L8b28d
	mov rbx, rax
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 48]
	mov edi, r14d
	call get_map_sprite_list
	test al, al
	je .L8b294
	mov rdi, qword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 48]
	mov rdx, rbx
	call swap_map_sprite_texture
	test al, al
	je .L8b29d
	mov r15, qword ptr [rip + textures_block_38ee58]
	mov rbx, qword ptr [rip + textures_data_38ee60]
	cmp r15, rbx
	je .L8b2b5
.L8b27d:
	cmp dword ptr [r15], r14d
	je .L8b2b5
	add r15, 32
	cmp r15, rbx
	jne .L8b27d
	jmp .L8b30a
.L8b28d:
	xor ebx, ebx
	jmp .L8b423
.L8b294:
	lea rdi, [rip + aPicturesMapspr_0]
	jmp .L8b2a4
.L8b29d:
	lea rdi, [rip + aPicturesMapspr_1]
.L8b2a4:
	xor ebx, ebx
	mov esi, r14d
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L8b423
.L8b2b5:
	cmp r15, rbx
	je .L8b2e2
	lea rax, [r15 + 32]
.L8b2be:
	cmp rax, rbx
	je .L8b2e2
	cmp dword ptr [rax], r14d
	je .L8b2dc
	movups xmm0, xmmword ptr [rax]
	movups xmm1, xmmword ptr [rax + 16]
	movups xmmword ptr [r15 + 16], xmm1
	movups xmmword ptr [r15], xmm0
	add r15, 32
.L8b2dc:
	add rax, 32
	jmp .L8b2be
.L8b2e2:
	cmp r15, rbx
	je .L8b30a
	mov rsi, rbx
	sub rsi, r15
	add rsi, r15
	sub rbx, rsi
	je .L8b300
	mov rdi, r15
	mov rdx, rbx
	call memmove
.L8b300:
	add rbx, r15
	mov qword ptr [rip + textures_data_38ee60], rbx
.L8b30a:
	mov rax, qword ptr [rip + textures_long_38ee68]
	cmp rbx, rax
	jae .L8b331
	movups xmm0, xmmword ptr [rbp - 64]
	movups xmm1, xmmword ptr [rbp - 48]
	movups xmmword ptr [rbx + 16], xmm1
	movups xmmword ptr [rbx], xmm0
	add rbx, 32
	mov r12, rbx
	jmp .L8b417
.L8b331:
	mov r14, qword ptr [rip + textures_block_38ee58]
	mov r12, rbx
	sub r12, r14
	sar r12, 5
	lea rdx, [r12 + 1]
	mov rcx, rdx
	shr rcx, 59
	jne .L8b432
	movabs rcx, 576460752303423487
	sub rax, r14
	mov r15, rax
	sar r15, 4
	cmp r15, rdx
	cmovbe r15, rdx
	movabs rdx, 9223372036854775776
	cmp rax, rdx
	cmovae r15, rcx
	test r15, r15
	je .L8b39c
	cmp r15, rcx
	ja .L8b437
	mov rdi, r15
	shl rdi, 5
	call operator_new
	jmp .L8b39e
.L8b39c:
	xor eax, eax
.L8b39e:
	shl r12, 5
	lea rcx, [rax + r12]
	shl r15, 5
	add r15, rax
	movups xmm0, xmmword ptr [rbp - 64]
	movups xmm1, xmmword ptr [rbp - 48]
	add r12, rax
	add r12, 32
	movups xmmword ptr [r12 - 16], xmm1
	movups xmmword ptr [r12 - 32], xmm0
	cmp rbx, r14
	je .L8b3f2
.L8b3cd:
	movups xmm0, xmmword ptr [rbx - 32]
	movups xmm1, xmmword ptr [rbx - 16]
	lea rdx, [rbx - 32]
	lea rax, [rcx - 32]
	movups xmmword ptr [rcx - 16], xmm1
	movups xmmword ptr [rcx - 32], xmm0
	mov rcx, rax
	mov rbx, rdx
	cmp rdx, r14
	jne .L8b3cd
	jmp .L8b3f5
.L8b3f2:
	mov rax, rcx
.L8b3f5:
	mov qword ptr [rip + textures_block_38ee58], rax
	mov qword ptr [rip + textures_data_38ee60], r12
	mov qword ptr [rip + textures_long_38ee68], r15
	test r14, r14
	je .L8b417
	mov rdi, r14
	call operator_delete
.L8b417:
	mov qword ptr [rip + textures_data_38ee60], r12
	mov ebx, 1
.L8b423:
	mov eax, ebx
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L8b432:
	call restore_map_sprite_swaps
.L8b437:
	call throw_bad_array_new_length
	.size swap_map_sprite, . - swap_map_sprite
.endif

// Unsure: walks the list of swapped map sprites and removes matching ones.
.ifndef FROM_C_restore_map_sprite_swaps
	.section .text.restore_map_sprite_swaps,"ax",@progbits
	.globl restore_map_sprite_swaps
	.type restore_map_sprite_swaps,@function
restore_map_sprite_swaps:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.globl inside_8b44c
inside_8b44c:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, qword ptr [rip + textures_data_38ee60]
	mov rax, qword ptr [rip + textures_block_38ee58]
	cmp r13, rax
	je .L8b567
	xor ecx, ecx
	mov qword ptr [rbp - 48], rcx
	mov dword ptr [rbp - 52], edi
.L8b47d:
	mov rcx, qword ptr [rbp - 48]
	shl rcx, 5
	mov qword ptr [rbp - 64], rcx
.L8b489:
	test edi, edi
	je .L8b496
	cmp dword ptr [rax + rcx], edi
	jne .L8b546
.L8b496:
	lea r12, [rax + rcx]
	lea rsi, [rax + rcx]
	add rsi, 32
	mov r15, qword ptr [rsi - 24]
	mov r14d, dword ptr [rsi - 16]
	mov rbx, r13
	sub rbx, rsi
	cmp r13, rsi
	je .L8b4c7
	mov rdi, r12
	mov rdx, rbx
	call memmove
	mov rax, qword ptr [rip + textures_block_38ee58]
.L8b4c7:
	add r12, rbx
	mov qword ptr [rip + textures_data_38ee60], r12
	cmp r12, rax
	je .L8b4f6
	add r13, -56
.L8b4da:
	cmp qword ptr [r13], r15
	jne .L8b4e6
	cmp dword ptr [r13 + 8], r14d
	je .L8b52c
.L8b4e6:
	lea rcx, [r13 - 32]
	add r13, -8
	cmp r13, rax
	mov r13, rcx
	jne .L8b4da
.L8b4f6:
	mov rdi, r15
	mov esi, r14d
	call restore_map_sprite_texture
.L8b501:
	mov r13, qword ptr [rip + textures_data_38ee60]
	mov rax, qword ptr [rip + textures_block_38ee58]
	mov rcx, r13
	sub rcx, rax
	sar rcx, 5
	cmp qword ptr [rbp - 48], rcx
	mov edi, dword ptr [rbp - 52]
	mov rcx, qword ptr [rbp - 64]
	jb .L8b489
	jmp .L8b567
.L8b52c:
	lea rcx, [r13 + 24]
	cmp rcx, rax
	je .L8b4f6
	mov rdx, qword ptr [r13 + 16]
	mov rdi, r15
	mov esi, r14d
	call swap_map_sprite_texture
	jmp .L8b501
.L8b546:
	mov rsi, qword ptr [rbp - 48]
	inc rsi
	mov rcx, r13
	sub rcx, rax
	sar rcx, 5
	mov rdx, rsi
	mov qword ptr [rbp - 48], rsi
	cmp rsi, rcx
	jb .L8b47d
.L8b567:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_map_sprite_swaps, . - restore_map_sprite_swaps
.endif

// Stores replacement bytes for a piece of the UI texture store.
.ifndef FROM_C_add_texture_store_swap
	.section .text.add_texture_store_swap,"ax",@progbits
	.globl add_texture_store_swap
	.type add_texture_store_swap,@function
add_texture_store_swap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov ebx, edx
	mov r14, rsi
	mov r13, rdi
	test r8, r8
	je .L8b674
	mov r12d, ecx
	lea eax, [r12 - 1]
	cmp eax, 16777215
	ja .L8b674
	mov r15, r8
	mov rdi, r13
	call check_ui_texture_store
	test al, al
	je .L8b674
	mov rdi, r14
	call get_open_store_end
	test rax, rax
	js .L8b674
	lea rbx, [rbp - 96]
	mov dword ptr [rbx - 24], 0
	mov qword ptr [rbx - 16], rax
	xor r14d, r14d
	mov qword ptr [rbx - 8], r14
	mov edx, r12d
	mov rdi, rbx
	mov rsi, r15
	call string_init_with_length
	mov edi, 72
	call operator_new
	movups xmm0, xmmword ptr [rbx - 24]
	movups xmmword ptr [rax], xmm0
	mov rcx, qword ptr [rbx - 8]
	mov qword ptr [rax + 16], rcx
	mov rcx, qword ptr [rbx + 16]
	mov qword ptr [rax + 40], rcx
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [rax + 24], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], r14
	movups xmmword ptr [rax + 48], xmm0
	mov qword ptr [rax + 64], r14
	mov qword ptr [rbx + 40], r14
	movups xmmword ptr [rbx + 24], xmm0
	lea r14, [rbp - 48]
	mov qword ptr [r14], rax
	mov rdi, r14
	call register_texture_replacement
	mov r15d, eax
	mov rdi, r14
	xor esi, esi
	call reset_replacement_pointer
	mov rdi, qword ptr [rbx + 24]
	test rdi, rdi
	je .L8b663
	mov qword ptr [rbp - 64], rdi
	call operator_delete
.L8b663:
	test byte ptr [rbp - 96], 1
	je .L8b6b7
	mov rdi, qword ptr [rbp - 80]
	call operator_delete
	jmp .L8b6b7
.L8b674:
	test r13, r13
	lea r12, [rip + aAnyStore]
	cmovne r12, r13
	mov rdi, r13
	call check_ui_texture_store
	lea rcx, [rip + aNoPieceBeginsT]
	lea r8, [rip + aOnThePs5ModsCa]
	test al, al
	cmovne r8, rcx
	lea rdi, [rip + aPicturesTextur]
	xor r15d, r15d
	mov rsi, r12
	mov rdx, r14
	mov ecx, ebx
	xor eax, eax
	call write_log_line_cc1cc
.L8b6b7:
	mov eax, r15d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_texture_store_swap, . - add_texture_store_swap
.endif

// Returns false for no name, else tests it is the UI store.
.ifndef FROM_C_check_ui_texture_store
	.section .text.check_ui_texture_store,"ax",@progbits
	.globl check_ui_texture_store
	.type check_ui_texture_store,@function
check_ui_texture_store:
	test rdi, rdi
	.byte 0x74,0x2f
	.size check_ui_texture_store, . - check_ui_texture_store
.endif

// Tests whether a path ends with ttdb_ui.ttpf.
.ifndef FROM_C_is_ui_texture_store_name
	.section .text.is_ui_texture_store_name,"ax",@progbits
	.globl is_ui_texture_store_name
	.type is_ui_texture_store_name,@function
is_ui_texture_store_name:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call strlen
	cmp rax, 12
	jb .L8b700
	lea rdi, [rbx + rax]
	add rdi, -12
	lea rsi, [rip + aTtdbUiTtpf]
	call strstr
	test eax, eax
	sete al
	jmp .L8b702
	.globl inside_8b6fd
inside_8b6fd:
	mov al, 1
	ret
.L8b700:
	xor eax, eax
.L8b702:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_ui_texture_store_name, . - is_ui_texture_store_name
.endif

// Gives a replacement an id, lists it and starts the loader thread.
.ifndef FROM_C_register_texture_replacement
	.section .text.register_texture_replacement,"ax",@progbits
	.globl register_texture_replacement
	.type register_texture_replacement,@function
register_texture_replacement:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [rdi]
	test r15, r15
	je .L8b75a
	mov r14, rdi
	mov ebx, dword ptr [rip + textures_int_38eea0]
	inc ebx
	mov dword ptr [rip + textures_int_38eea0], ebx
	mov dword ptr [r15], ebx
	mov r12, qword ptr [rip + textures_data_38ee78]
	mov rax, qword ptr [rip + textures_long_38ee80]
	cmp r12, rax
	jae .L8b761
	mov qword ptr [r14], 0
	mov qword ptr [r12], r15
	add r12, 8
	jmp .L8b873
.L8b75a:
	xor ebx, ebx
	jmp .L8b87a
.L8b761:
	mov rdx, qword ptr [rip + textures_block_38ee70]
	sub r12, rdx
	sar r12, 3
	lea rsi, [r12 + 1]
	mov rcx, rsi
	shr rcx, 61
	jne .L8b8af
	movabs rcx, 2305843009213693951
	sub rax, rdx
	mov r13, rax
	sar r13, 2
	cmp r13, rsi
	cmovbe r13, rsi
	movabs rdx, 9223372036854775800
	cmp rax, rdx
	cmovae r13, rcx
	test r13, r13
	je .L8b7ca
	cmp r13, rcx
	ja .L8b8b4
	lea rdi, [8*r13]
	call operator_new
	jmp .L8b7cc
.L8b7ca:
	xor eax, eax
.L8b7cc:
	lea rdx, [rax + 8*r12]
	lea rcx, [rax + 8*r13]
	mov qword ptr [r14], 0
	mov qword ptr [rdx], r15
	lea r12, [rax + 8*r12]
	add r12, 8
	mov r14, qword ptr [rip + textures_data_38ee78]
	mov rax, qword ptr [rip + textures_block_38ee70]
	cmp r14, rax
	je .L8b851
.L8b7f9:
	mov rsi, qword ptr [r14 - 8]
	mov qword ptr [r14 - 8], 0
	lea rdi, [r14 - 8]
	mov qword ptr [rdx - 8], rsi
	add rdx, -8
	mov r14, rdi
	cmp rdi, rax
	jne .L8b7f9
	mov r14, qword ptr [rip + textures_block_38ee70]
	mov r15, qword ptr [rip + textures_data_38ee78]
	mov qword ptr [rip + textures_block_38ee70], rdx
	mov qword ptr [rip + textures_data_38ee78], r12
	mov qword ptr [rip + textures_long_38ee80], rcx
.L8b83c:
	cmp r15, r14
	je .L8b866
	add r15, -8
	mov rdi, r15
	xor esi, esi
	call reset_replacement_pointer
	jmp .L8b83c
.L8b851:
	mov qword ptr [rip + textures_block_38ee70], rdx
	mov qword ptr [rip + textures_data_38ee78], r12
	mov qword ptr [rip + textures_long_38ee80], rcx
.L8b866:
	test r14, r14
	je .L8b873
	mov rdi, r14
	call operator_delete
.L8b873:
	mov qword ptr [rip + textures_data_38ee78], r12
.L8b87a:
	mov byte ptr [rip + textures_byte_38eea4], 1
	cmp byte ptr [rip + textures_byte_38eea5], 0
	jne .L8b89e
	lea rdi, [rip + run_texture_replace_thread]
	xor esi, esi
	call forward_two_argument_call
	mov byte ptr [rip + textures_byte_38eea5], al
.L8b89e:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L8b8af:
	call throw_vector_length_error_8c2fc
.L8b8b4:
	call throw_bad_array_new_length
	int3
	.size register_texture_replacement, . - register_texture_replacement
.endif

// Frees a texture replacement entry and its data.
.ifndef FROM_C_destroy_texture_replacement
	.section .text.destroy_texture_replacement,"ax",@progbits
	.globl destroy_texture_replacement
	.type destroy_texture_replacement,@function
destroy_texture_replacement:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 48]
	test rdi, rdi
	je .L8b8d5
	mov qword ptr [rbx + 56], rdi
	call operator_delete
.L8b8d5:
	test byte ptr [rbx + 24], 1
	jne .L8b8e2
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L8b8e2:
	mov rdi, qword ptr [rbx + 40]
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
	.size destroy_texture_replacement, . - destroy_texture_replacement
.endif

// Thread that reads replacement pictures and applies them to textures.
.ifndef FROM_C_run_texture_replace_thread
	.section .text.run_texture_replace_thread,"ax",@progbits
	.globl run_texture_replace_thread
	.type run_texture_replace_thread,@function
run_texture_replace_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 312
	cmp byte ptr [rip + textures_byte_38eea4], 1
	jne .L8c2d9
	mov r13d, 255
	mov r12d, 65535
.L8b91e:
	mov byte ptr [rip + textures_byte_38eea4], 0
	mov rax, qword ptr [rip + textures_block_38ee70]
	cmp qword ptr [rip + textures_data_38ee78], rax
	je .L8c20f
	xor ebx, ebx
	xor r14d, r14d
.L8b93e:
	mov r15, qword ptr [rax + 8*r14]
	cmp qword ptr [r15 + 16], 0
	je .L8bc0f
	movzx ecx, byte ptr [r15 + 24]
	test cl, 1
	je .L8b95d
	mov rcx, qword ptr [r15 + 32]
	jmp .L8b95f
.L8b95d:
	shr ecx
.L8b95f:
	test rcx, rcx
	je .L8bc0f
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 64], rbx
	lea rbx, [r15 + 24]
	xor eax, eax
	mov dword ptr [rbp - 192], eax
	mov dword ptr [rbp - 224], eax
	mov rdi, rbx
	lea rsi, [rbp - 192]
	lea rdx, [rbp - 224]
	lea rcx, [rip + pause_loader_periodically]
	call stbi_load_from_memory
	mov r14, rax
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	call string_assign_buffer
	test r14, r14
	je .L8bbee
	mov qword ptr [rbp - 232], r15
	xorps xmm0, xmm0
	lea rdi, [rbp - 120]
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	mov ecx, dword ptr [rbp - 192]
	mov dword ptr [rbp - 128], ecx
	mov eax, dword ptr [rbp - 224]
	lea edx, [rcx + 3]
	add ecx, 6
	test edx, edx
	cmovns ecx, edx
	mov dword ptr [rbp - 124], eax
	sar ecx, 2
	movsxd rcx, ecx
	lea edx, [rax + 3]
	lea esi, [rax + 6]
	test edx, edx
	cmovns esi, edx
	sar esi, 2
	movsxd rsi, esi
	imul rsi, rcx
	shl rsi, 4
	je .L8ba19
	call vector_append_zero_bytes
	mov eax, dword ptr [rbp - 224]
.L8ba19:
	test eax, eax
	jle .L8bb67
	xor ebx, ebx
.L8ba23:
	mov ecx, dword ptr [rbp - 192]
	test ecx, ecx
	jle .L8bb53
	mov eax, ebx
	shr eax, 2
	mov dword ptr [rbp - 48], eax
	xor r15d, r15d
.L8ba3c:
	mov eax, dword ptr [rbp - 224]
	dec eax
	movsxd rcx, ecx
	lea edx, [rcx - 1]
	xor esi, esi
.L8ba4c:
	mov edi, esi
	shr edi, 2
	or edi, ebx
	cmp eax, edi
	cmovl edi, eax
	movsxd rdi, edi
	imul rdi, rcx
	mov r8d, esi
	and r8d, 3
	or r8d, r15d
	cmp edx, r8d
	cmovl r8d, edx
	movsxd r8, r8d
	lea rdi, [r14 + 4*rdi]
	mov edi, dword ptr [rdi + 4*r8]
	mov r8d, edi
	shr r8d, 24
	mov r10d, edi
	and r10d, 4278190080
	mov r9d, edi
	and r9d, r13d
	imul r9d, r8d
	add r9d, 127
	and r9d, r12d
	imul r9d, r9d, 32897
	shr r9d, 7
	and r9d, 33488896
	or r9d, r10d
	mov r10d, edi
	shr r10d, 8
	and r10d, r13d
	imul r10d, r8d
	add r10d, 127
	and r10d, r12d
	imul r10d, r10d, 32897
	shr r10d, 15
	and r10d, 130816
	shr edi, 16
	and edi, r13d
	imul edi, r8d
	add edi, 127
	and edi, r12d
	imul edi, edi, 32897
	shr edi, 23
	or edi, r9d
	or edi, r10d
	mov dword ptr [rbp + 4*rsi - 320], edi
	inc rsi
	cmp rsi, 16
	jne .L8ba4c
	mov eax, dword ptr [rbp - 128]
	lea ecx, [rax + 3]
	add eax, 6
	test ecx, ecx
	cmovns eax, ecx
	sar eax, 2
	imul eax, dword ptr [rbp - 48]
	mov ecx, r15d
	shr ecx, 2
	add ecx, eax
	movsxd rsi, ecx
	shl rsi, 4
	add rsi, qword ptr [rbp - 120]
	lea rdi, [rbp - 320]
	call encode_bc_texture_block
	add r15d, 4
	mov ecx, dword ptr [rbp - 192]
	cmp r15d, ecx
	jl .L8ba3c
.L8bb53:
	add ebx, 4
	call pause_loader_periodically
	cmp ebx, dword ptr [rbp - 224]
	jl .L8ba23
.L8bb67:
	mov rdi, r14
	call free
	mov rax, qword ptr [rbp - 232]
	mov rdi, qword ptr [rax + 16]
	mov rax, qword ptr [rbp - 128]
	mov qword ptr [rbp - 320], rax
	movups xmm0, xmmword ptr [rbp - 120]
	movups xmmword ptr [rbp - 312], xmm0
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rbp - 296], rax
	lea r15, [rbp - 120]
	xorps xmm0, xmm0
	movups xmmword ptr [r15], xmm0
	mov qword ptr [r15 + 16], 0
	lea rsi, [rbp - 320]
	call swap_game_texture
	mov rdi, qword ptr [rbp - 312]
	test rdi, rdi
	je .L8bbd2
	mov qword ptr [rbp - 304], rdi
	call operator_delete
.L8bbd2:
	mov rdi, qword ptr [rbp - 120]
	test rdi, rdi
	mov rbx, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 56]
	je .L8bc08
	mov qword ptr [rbp - 112], rdi
	call operator_delete
	jmp .L8bc08
.L8bbee:
	mov rsi, qword ptr [r15 + 16]
	lea rdi, [rip + aPicturesTextur_0]
	xor eax, eax
	call write_log_line_cc1cc
	mov rbx, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 56]
.L8bc08:
	mov rax, qword ptr [rip + textures_block_38ee70]
.L8bc0f:
	test bl, 1
	mov bl, 1
	jne .L8bc22
	mov rcx, qword ptr [rax + 8*r14]
	cmp qword ptr [rcx + 16], 0
	sete bl
.L8bc22:
	inc r14
	mov rcx, qword ptr [rip + textures_data_38ee78]
	sub rcx, rax
	sar rcx, 3
	cmp r14, rcx
	jb .L8b93e
	test bl, bl
	je .L8c20f
	xor ebx, ebx
.L8bc46:
	call get_loaded_texture_store
	test rax, rax
	jne .L8bc68
	mov edi, 100
	call sleep_or_keep_waiting
	test al, al
	je .L8bc68
	lea eax, [rbx + 1]
	cmp ebx, 99
	mov ebx, eax
	jb .L8bc46
.L8bc68:
	call get_loaded_texture_store
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 160], xmm0
	mov qword ptr [rbp - 144], 0
	mov qword ptr [rbp - 48], rax
	test rax, rax
	je .L8c20f
	mov rbx, qword ptr [rip + textures_block_38ee70]
	mov r14, qword ptr [rip + textures_data_38ee78]
	cmp rbx, r14
	je .L8bd1a
.L8bca2:
	mov rax, qword ptr [rbx]
	cmp qword ptr [rax + 16], 0
	jne .L8bd01
	mov rcx, qword ptr [rax + 48]
	mov qword ptr [rax + 56], rcx
	mov rcx, qword ptr [rbx]
	movzx edx, byte ptr [rcx + 24]
	test dl, 1
	je .L8bcc6
	mov rdx, qword ptr [rcx + 32]
	jmp .L8bcc8
.L8bcc6:
	shr edx
.L8bcc8:
	mov rsi, qword ptr [rcx + 8]
	add rcx, 48
	mov rdi, qword ptr [rbp - 48]
	call collect_store_entries_in_range
	mov rsi, qword ptr [rbp - 152]
	mov rax, qword ptr [rbx]
	mov rdx, qword ptr [rax + 48]
	mov rcx, qword ptr [rax + 56]
	mov r8, rcx
	sub r8, rdx
	sar r8, 3
	lea rdi, [rbp - 160]
	call insert_pointer_range
.L8bd01:
	add rbx, 8
	cmp rbx, r14
	jne .L8bca2
	mov rdi, qword ptr [rbp - 160]
	mov rsi, qword ptr [rbp - 152]
	jmp .L8bd1e
.L8bd1a:
	xor esi, esi
	xor edi, edi
.L8bd1e:
	lea rdx, [rbp - 320]
	call sort_heap_u64
	mov rbx, qword ptr [rbp - 160]
	mov rdx, qword ptr [rbp - 152]
	mov r14, rbx
	cmp rbx, rdx
	je .L8bd7f
	lea rsi, [rbx + 8]
.L8bd44:
	cmp rsi, rdx
	je .L8bdb1
	mov rax, qword ptr [rsi - 8]
	lea rcx, [rsi + 8]
	cmp rax, qword ptr [rsi]
	mov rsi, rcx
	jne .L8bd44
	lea r14, [rcx - 16]
.L8bd5d:
	cmp rcx, rdx
	je .L8bd7b
	mov rsi, rax
	mov rax, qword ptr [rcx]
	cmp rsi, rax
	je .L8bd75
	mov qword ptr [r14 + 8], rax
	add r14, 8
.L8bd75:
	add rcx, 8
	jmp .L8bd5d
.L8bd7b:
	add r14, 8
.L8bd7f:
	cmp r14, rdx
	je .L8bdb1
	mov rsi, rdx
	sub rsi, r14
	add rsi, r14
	sub rdx, rsi
	je .L8bda7
	mov rdi, r14
	mov rbx, rdx
	call memmove
	mov rdx, rbx
	mov rbx, qword ptr [rbp - 160]
.L8bda7:
	add rdx, r14
	mov qword ptr [rbp - 152], rdx
.L8bdb1:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 80], 0
	cmp rbx, rdx
	mov qword ptr [rbp - 64], rdx
	je .L8c0a5
.L8bdcd:
	mov r15, qword ptr [rbx]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 176], xmm0
	movaps xmmword ptr [rbp - 192], xmm0
	mov r14, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, r15
	call find_store_entry_start
	mov rdi, r14
	mov rsi, rax
	lea rdx, [rbp - 320]
	call parse_texture_entry_header
	test al, al
	je .L8c06a
	xor eax, eax
	cmp dword ptr [rbp - 308], 8
	sete al
	inc eax
	cmp byte ptr [rbp - 304], 0
	mov ecx, 0
	cmove eax, ecx
	mov dword ptr [rip + textures_int_38eea8], eax
	mov rsi, qword ptr [rbp - 48]
	mov r9, qword ptr [rsi]
	mov rax, qword ptr [rsi + 8]
	mov qword ptr [rsp], rax
	lea rdi, [rbp - 256]
	mov rdx, r15
	lea rcx, [rbp - 128]
	lea r8, [rip + pause_loader_periodically]
	call read_store_picture
	movzx ecx, byte ptr [rbp - 256]
	mov eax, ecx
	and al, 1
	je .L8be74
	mov rcx, qword ptr [rbp - 248]
	jmp .L8be76
.L8be74:
	shr ecx
.L8be76:
	mov r14b, 1
	test rcx, rcx
	jne .L8bee5
	mov qword ptr [rsp], 0
	lea rdi, [rbp - 344]
	mov rsi, qword ptr [rbp - 48]
	mov rdx, r15
	lea rcx, [rbp - 192]
	lea r8, [rip + pause_loader_periodically]
	lea r9, [rip + apply_store_replacements]
	call read_store_picture
	movzx eax, byte ptr [rbp - 344]
	test al, 1
	je .L8bec2
	mov rcx, qword ptr [rbp - 336]
	jmp .L8bec6
.L8bec2:
	mov ecx, eax
	shr ecx
.L8bec6:
	test rcx, rcx
	setne r14b
	test al, 1
	je .L8bedd
	mov rdi, qword ptr [rbp - 328]
	call operator_delete
.L8bedd:
	mov al, byte ptr [rbp - 256]
	and al, 1
.L8bee5:
	test al, al
	je .L8bef5
	mov rdi, qword ptr [rbp - 240]
	call operator_delete
.L8bef5:
	test r14b, r14b
	jne .L8c06a
	mov qword ptr [rbp - 56], r15
	mov rdi, qword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 112]
	sub rdx, rdi
	mov r14, qword ptr [rbp - 184]
	mov r15, qword ptr [rbp - 176]
	mov rax, r15
	sub rax, r14
	cmp rdx, rax
	jne .L8bf32
	mov rsi, r14
	call strncasecmp
	test eax, eax
	je .L8bfa2
.L8bf32:
	mov rax, qword ptr [rbp - 192]
	mov rcx, qword ptr [rbp - 168]
	mov qword ptr [rbp - 224], rax
	mov qword ptr [rbp - 216], r14
	mov qword ptr [rbp - 208], r15
	mov qword ptr [rbp - 200], rcx
	lea rax, [rbp - 184]
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rbp - 224]
	call swap_game_texture
	mov rdi, qword ptr [rbp - 216]
	test rdi, rdi
	je .L8c06a
	mov qword ptr [rbp - 208], rdi
	call operator_delete
	jmp .L8c06a
.L8bfa2:
	mov r14, qword ptr [rbp - 88]
	mov rax, qword ptr [rbp - 80]
	cmp r14, rax
	jae .L8bfbf
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [r14], rax
	add r14, 8
	jmp .L8c066
.L8bfbf:
	mov rdi, qword ptr [rbp - 96]
	mov r15, r14
	sub r15, rdi
	sar r15, 3
	lea rcx, [r15 + 1]
	movabs rdx, 2305843009213693951
	cmp rcx, rdx
	ja .L8c2f2
	sub rax, rdi
	mov rsi, rax
	sar rsi, 2
	cmp rsi, rcx
	cmovbe rsi, rcx
	movabs rcx, 9223372036854775800
	cmp rax, rcx
	cmovae rsi, rdx
	test rsi, rsi
	je .L8c01e
	lea rdi, [rbp - 80]
	call allocate_pointer_vector
	mov rdi, qword ptr [rbp - 96]
	mov r14, qword ptr [rbp - 88]
	jmp .L8c022
.L8c01e:
	xor eax, eax
	xor edx, edx
.L8c022:
	lea rcx, [rax + 8*r15]
	mov rsi, qword ptr [rbp - 56]
	mov qword ptr [rcx], rsi
.L8c02d:
	cmp r14, rdi
	je .L8c044
	mov rsi, qword ptr [r14 - 8]
	add r14, -8
	mov qword ptr [rcx - 8], rsi
	add rcx, -8
	jmp .L8c02d
.L8c044:
	lea rdx, [rax + 8*rdx]
	lea r14, [rax + 8*r15]
	add r14, 8
	mov qword ptr [rbp - 96], rcx
	mov qword ptr [rbp - 88], r14
	mov qword ptr [rbp - 80], rdx
	test rdi, rdi
	je .L8c066
	call operator_delete
.L8c066:
	mov qword ptr [rbp - 88], r14
.L8c06a:
	mov rdi, qword ptr [rbp - 184]
	test rdi, rdi
	je .L8c082
	mov qword ptr [rbp - 176], rdi
	call operator_delete
.L8c082:
	mov rdi, qword ptr [rbp - 120]
	test rdi, rdi
	je .L8c094
	mov qword ptr [rbp - 112], rdi
	call operator_delete
.L8c094:
	add rbx, 8
	mov rdx, qword ptr [rbp - 64]
	cmp rbx, rdx
	jne .L8bdcd
.L8c0a5:
	mov r15, qword ptr [rip + textures_block_38ee70]
	mov rax, qword ptr [rip + textures_data_38ee78]
	mov qword ptr [rbp - 64], rax
	cmp r15, rax
	je .L8c1e5
.L8c0c0:
	mov rax, qword ptr [r15]
	mov r14, qword ptr [rax + 48]
	mov rbx, qword ptr [rax + 56]
	cmp r14, rbx
	mov qword ptr [rbp - 48], rax
	je .L8c137
	mov rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	mov rdx, rcx
	sub rdx, rax
	sar rdx, 3
.L8c0e6:
	cmp rcx, rax
	je .L8c129
	mov rsi, qword ptr [r14]
	mov rdi, rax
	mov r8, rdx
.L8c0f4:
	mov r9, r8
	shr r9
	mov r10, r9
	not r10
	add r10, r8
	lea r8, [rdi + 8*r9]
	add r8, 8
	cmp qword ptr [r8 - 8], rsi
	cmovae r10, r9
	cmovb rdi, r8
	mov r8, r10
	test r10, r10
	jne .L8c0f4
	cmp rdi, rcx
	je .L8c129
	cmp qword ptr [rdi], rsi
	jbe .L8c137
.L8c129:
	add r14, 8
	cmp r14, rbx
	jne .L8c0e6
	jmp .L8c1d7
.L8c137:
	cmp r14, rbx
	je .L8c1d7
	lea rax, [r14 + 8]
	cmp rax, rbx
	je .L8c1ae
	mov rcx, qword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 88]
	mov rsi, rdx
	sub rsi, rcx
	sar rsi, 3
.L8c15b:
	mov rdi, qword ptr [rax]
	cmp rdx, rcx
	je .L8c19e
	mov r8, rcx
	mov r9, rsi
.L8c169:
	mov r10, r9
	shr r10
	mov r11, r10
	not r11
	add r11, r9
	lea r9, [r8 + 8*r10]
	add r9, 8
	cmp qword ptr [r9 - 8], rdi
	cmovae r11, r10
	cmovb r8, r9
	mov r9, r11
	test r11, r11
	jne .L8c169
	cmp r8, rdx
	je .L8c19e
	cmp qword ptr [r8], rdi
	jbe .L8c1a5
.L8c19e:
	mov qword ptr [r14], rdi
	add r14, 8
.L8c1a5:
	add rax, 8
	cmp rax, rbx
	jne .L8c15b
.L8c1ae:
	cmp r14, rbx
	je .L8c1d7
	mov rsi, rbx
	sub rsi, r14
	add rsi, r14
	sub rbx, rsi
	je .L8c1cc
	mov rdi, r14
	mov rdx, rbx
	call memmove
.L8c1cc:
	add r14, rbx
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax + 56], r14
.L8c1d7:
	add r15, 8
	cmp r15, qword ptr [rbp - 64]
	jne .L8c0c0
.L8c1e5:
	mov rdi, qword ptr [rbp - 96]
	test rdi, rdi
	je .L8c1f7
	mov qword ptr [rbp - 88], rdi
	call operator_delete
.L8c1f7:
	mov rdi, qword ptr [rbp - 160]
	test rdi, rdi
	je .L8c20f
	mov qword ptr [rbp - 152], rdi
	call operator_delete
.L8c20f:
	mov rbx, qword ptr [rip + textures_block_38ee88]
	mov r14, qword ptr [rip + textures_data_38ee90]
	cmp rbx, r14
	je .L8c2cc
	mov rax, qword ptr [rip + textures_block_38ee70]
	mov rcx, qword ptr [rip + textures_data_38ee78]
.L8c234:
	cmp rax, rcx
	je .L8c28f
	xor r8d, r8d
	mov rdx, rax
.L8c23f:
	test r8b, 1
	je .L8c253
	add rdx, 8
	mov r8b, 1
	cmp rdx, rcx
	jne .L8c23f
	jmp .L8c2bf
.L8c253:
	mov rsi, qword ptr [rdx]
	mov rdi, qword ptr [rsi + 48]
	mov rsi, qword ptr [rsi + 56]
	cmp rdi, rsi
	je .L8c27a
	mov r8, qword ptr [rbx]
	mov r8, qword ptr [r8]
.L8c269:
	cmp qword ptr [rdi], r8
	je .L8c27a
	add rdi, 8
	cmp rdi, rsi
	jne .L8c269
	mov rdi, rsi
.L8c27a:
	cmp rdi, rsi
	setne r8b
	add rdx, 8
	cmp rdx, rcx
	jne .L8c23f
	cmp rdi, rsi
	jne .L8c2bf
.L8c28f:
	mov rax, qword ptr [rbx]
	mov rdi, qword ptr [rax]
	call end_ui_picture_swap
	mov rax, qword ptr [rbx]
	mov rdi, qword ptr [rax + 8]
	call retire_replaced_texture
	mov rax, qword ptr [rbx]
	mov qword ptr [rax + 8], 0
	mov rax, qword ptr [rip + textures_block_38ee70]
	mov rcx, qword ptr [rip + textures_data_38ee78]
.L8c2bf:
	add rbx, 8
	cmp rbx, r14
	jne .L8c234
.L8c2cc:
	cmp byte ptr [rip + textures_byte_38eea4], 1
	je .L8b91e
.L8c2d9:
	mov byte ptr [rip + textures_byte_38eea5], 0
	add rsp, 312
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L8c2f2:
	lea rdi, [rbp - 96]
	call throw_entry_vector_length_error
	int3
	.size run_texture_replace_thread, . - run_texture_replace_thread
.endif

// Records a texture swap by hash and asks the game to apply it.
.ifndef FROM_C_swap_game_texture
	.section .text.swap_game_texture,"ax",@progbits
	.globl swap_game_texture
	.type swap_game_texture,@function
swap_game_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rsi
	mov rbx, rdi
	mov r15, qword ptr [rip + textures_block_38ee88]
	mov r13, qword ptr [rip + textures_data_38ee90]
	cmp r15, r13
	je .L8c34f
	mov rax, r15
.L8c339:
	mov r12, qword ptr [rax]
	cmp qword ptr [r12], rbx
	je .L8c4b4
	add rax, 8
	cmp rax, r13
	jne .L8c339
.L8c34f:
	mov edi, 56
	call operator_new
	mov r12, rax
	mov qword ptr [rax], rbx
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 8], xmm0
	movups xmmword ptr [rax + 24], xmm0
	movups xmmword ptr [rax + 33], xmm0
	mov rax, qword ptr [rip + textures_long_38ee98]
	cmp r13, rax
	mov qword ptr [rbp - 64], r14
	jae .L8c396
	mov qword ptr [rbp - 48], 0
	mov qword ptr [r13], r12
	add r13, 8
	mov r14, r13
	jmp .L8c49c
.L8c396:
	mov rsi, r13
	sub rsi, r15
	sar rsi, 3
	lea rdx, [rsi + 1]
	mov rcx, rdx
	shr rcx, 61
	jne .L8c524
	movabs rcx, 2305843009213693951
	sub rax, r15
	mov r14, rax
	sar r14, 2
	cmp r14, rdx
	cmovbe r14, rdx
	movabs rdx, 9223372036854775800
	cmp rax, rdx
	cmovae r14, rcx
	test r14, r14
	je .L8c402
	mov qword ptr [rbp - 56], rsi
	cmp r14, rcx
	ja .L8c529
	lea rdi, [8*r14]
	call operator_new
	mov rsi, qword ptr [rbp - 56]
	jmp .L8c404
.L8c402:
	xor eax, eax
.L8c404:
	lea rdx, [rax + 8*rsi]
	lea rcx, [rax + 8*r14]
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rdx], r12
	lea r14, [rax + 8*rsi]
	add r14, 8
	cmp r15, r13
	je .L8c47a
.L8c424:
	mov rax, qword ptr [r13 - 8]
	mov qword ptr [r13 - 8], 0
	lea rsi, [r13 - 8]
	mov qword ptr [rdx - 8], rax
	add rdx, -8
	mov r13, rsi
	cmp rsi, r15
	jne .L8c424
	mov r15, qword ptr [rip + textures_block_38ee88]
	mov r12, qword ptr [rip + textures_data_38ee90]
	mov qword ptr [rip + textures_block_38ee88], rdx
	mov qword ptr [rip + textures_data_38ee90], r14
	mov qword ptr [rip + textures_long_38ee98], rcx
.L8c467:
	cmp r12, r15
	je .L8c48f
	add r12, -8
	mov rdi, r12
	call destroy_texture_swap
	jmp .L8c467
.L8c47a:
	mov qword ptr [rip + textures_block_38ee88], rdx
	mov qword ptr [rip + textures_data_38ee90], r14
	mov qword ptr [rip + textures_long_38ee98], rcx
.L8c48f:
	test r15, r15
	je .L8c49c
	mov rdi, r15
	call operator_delete
.L8c49c:
	mov qword ptr [rip + textures_data_38ee90], r14
	mov r12, qword ptr [r14 - 8]
	lea rdi, [rbp - 48]
	call destroy_texture_swap
	mov r14, qword ptr [rbp - 64]
.L8c4b4:
	mov rdi, qword ptr [r12 + 8]
	call retire_replaced_texture
	mov rax, qword ptr [r14]
	mov qword ptr [r12 + 16], rax
	lea rdi, [r12 + 24]
	add r14, 8
	mov rsi, r14
	call move_assign_vector
	mov qword ptr [r12 + 8], 0
	lea rsi, [rip + apply_texture_swap]
	mov rdi, rbx
	mov rdx, r12
	call add_ui_picture_swap
	test al, al
	je .L8c505
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L8c505:
	lea rdi, [rip + aPicturesTextur_1]
	mov rsi, rbx
	xor eax, eax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line_cc1cc
.L8c524:
	call throw_swap_list_length_error
.L8c529:
	call throw_bad_array_new_length
	.size swap_game_texture, . - swap_game_texture
.endif

// Frees one texture swap entry and its pixels.
.ifndef FROM_C_destroy_texture_swap
	.section .text.destroy_texture_swap,"ax",@progbits
	.globl destroy_texture_swap
	.type destroy_texture_swap,@function
destroy_texture_swap:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi]
	mov qword ptr [rdi], 0
	test rbx, rbx
	je .L8c563
	mov rdi, qword ptr [rbx + 24]
	test rdi, rdi
	je .L8c555
	mov qword ptr [rbx + 32], rdi
	call operator_delete
.L8c555:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
.L8c563:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size destroy_texture_swap, . - destroy_texture_swap
.endif

// Checks sizes match and returns the new pixels for a game texture.
.ifndef FROM_C_apply_texture_swap
	.section .text.apply_texture_swap,"ax",@progbits
	.globl apply_texture_swap
	.type apply_texture_swap,@function
apply_texture_swap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, qword ptr [rsi + 8]
	test r15, r15
	je .L8c58b
.L8c57d:
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L8c58b:
	mov rbx, rsi
	mov rsi, qword ptr [rsi + 24]
	cmp rsi, qword ptr [rbx + 32]
	je .L8c61d
	lea r14, [rbx + 24]
	movzx r8d, word ptr [rdi + 56]
	movzx r9d, word ptr [rdi + 58]
	mov edx, dword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 20]
	mov eax, edx
	imul eax, r9d
	mov r10d, ecx
	imul r10d, r8d
	cmp eax, r10d
	jne .L8c625
	call write_swapped_texture_pixels
	mov qword ptr [rbx + 8], rax
	mov rdi, r14
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	call assign_bytes_to_vector
	cmp byte ptr [rbx + 48], 0
	mov r15, qword ptr [rbx + 8]
	jne .L8c57d
	mov byte ptr [rbx + 48], 1
	mov rsi, qword ptr [rbx]
	test r15, r15
	lea rax, [rip + aCannotBeSwappe]
	lea rdx, [rip + aSwapped]
	cmove rdx, rax
	mov ecx, dword ptr [rbx + 16]
	mov r8d, dword ptr [rbx + 20]
	lea rdi, [rip + aPicturesTextur_2]
	xor eax, eax
	call write_log_line_cc1cc
	mov r15, qword ptr [rbx + 8]
	jmp .L8c57d
.L8c61d:
	xor r15d, r15d
	jmp .L8c57d
.L8c625:
	mov rsi, qword ptr [rbx]
	lea rdi, [rip + aPicturesTextur_3]
	xor r15d, r15d
	xor eax, eax
	call write_log_line_cc1cc
	mov rdi, r14
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	call assign_bytes_to_vector
	jmp .L8c57d
	.size apply_texture_swap, . - apply_texture_swap
.endif

// Copies replacement pieces over data read from the texture store.
.ifndef FROM_C_apply_store_replacements
	.section .text.apply_store_replacements,"ax",@progbits
	.globl apply_store_replacements
	.type apply_store_replacements,@function
apply_store_replacements:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 600
	mov r12d, ecx
	mov r14, rdx
	mov r13, rsi
	call get_loaded_texture_store
	mov r15, -1
	test rax, rax
	je .L8c8ee
	mov rbx, rax
	mov qword ptr [rbp - 48], r13
	mov rdi, r13
	mov rsi, r14
	mov edx, r12d
	call read_store_exactly
	test al, al
	je .L8c8ee
	mov rdx, qword ptr [rip + textures_block_38ee70]
	mov rax, qword ptr [rip + textures_data_38ee78]
	mov r15d, r12d
	mov qword ptr [rbp - 120], rax
	cmp rdx, rax
	je .L8c8ee
	mov qword ptr [rbp - 104], r14
	mov rax, qword ptr [rbp - 48]
	sub rax, qword ptr [rbx + 16]
	mov qword ptr [rbp - 96], r15
	mov qword ptr [rbp - 48], rax
	add rax, r15
	mov qword ptr [rbp - 56], rax
	mov r15d, dword ptr [rip + textures_int_38eea8]
	xor eax, eax
	xor ecx, ecx
	cmp r15d, 2
	sete al
	setne cl
	lea r12, [8*rcx + 8]
	mov r13d, 4
	sub r13d, eax
	mov r14d, eax
	shl r14d, 4
	add r14, 16
.L8c715:
	mov rcx, qword ptr [rdx]
	cmp qword ptr [rcx + 16], 0
	jne .L8c8dc
	mov rsi, qword ptr [rcx + 8]
	cmp rsi, qword ptr [rbp - 56]
	jae .L8c8dc
	movzx eax, byte ptr [rcx + 24]
	test al, 1
	je .L8c73f
	mov rax, qword ptr [rcx + 32]
	jmp .L8c741
.L8c73f:
	shr eax
.L8c741:
	mov rcx, qword ptr [rbp - 48]
	add rax, rsi
	cmp rax, rcx
	jbe .L8c8dc
	mov rax, qword ptr [rbp - 48]
	cmp rax, rsi
	cmova rsi, rax
	and rsi, -256
	cmp rsi, qword ptr [rbp - 56]
	jae .L8c8dc
	mov qword ptr [rbp - 112], rdx
.L8c771:
	mov rdi, qword ptr [rdx]
	movzx r8d, byte ptr [rdi + 24]
	test r8b, 1
	je .L8c785
	mov rcx, qword ptr [rdi + 32]
	jmp .L8c78a
.L8c785:
	mov ecx, r8d
	shr ecx
.L8c78a:
	mov rbx, qword ptr [rdi + 8]
	lea rax, [rcx + rbx]
	cmp rsi, rax
	jae .L8c8dc
	mov qword ptr [rbp - 88], rdi
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 64], rsi
	mov edx, 256
	lea rdi, [rbp - 384]
	xor esi, esi
	mov dword ptr [rbp - 76], r8d
	call memset
	test byte ptr [rbp - 76], 1
	je .L8c7ce
	mov rax, qword ptr [rbp - 88]
	mov rax, qword ptr [rax + 40]
	jmp .L8c7d6
.L8c7ce:
	mov rax, qword ptr [rbp - 88]
	add rax, 25
.L8c7d6:
	mov rsi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 72]
	sub rsi, rbx
	sub rdx, rsi
	add rsi, rax
	mov eax, 256
	cmp rdx, rax
	cmovae rdx, rax
	lea rdi, [rbp - 384]
	mov qword ptr [rbp - 72], rdx
	call memcpy_import
	xor ebx, ebx
.L8c805:
	test r15d, r15d
	je .L8c836
	mov ecx, ebx
	and ecx, 1
	mov esi, ebx
	shr esi
	and esi, 1
	mov edx, ebx
	shr edx, 3
	and edx, 1
	lea eax, [rbx + rbx]
	and eax, 8
	cmp r15d, 1
	jne .L8c83a
	shl ecx, 2
	lea ecx, [rcx + 2*rdx]
	or eax, esi
	or eax, ecx
	jmp .L8c84e
.L8c836:
	mov eax, ebx
	jmp .L8c84e
.L8c83a:
	mov edi, ebx
	shr edi, 2
	and edi, 4
	lea esi, [rdi + 2*rsi]
	shl edx, 4
	or edx, esi
	or eax, ecx
	or eax, edx
.L8c84e:
	mov ecx, r13d
	shl eax, cl
	lea rdi, [rax + rbp]
	add rdi, -640
	mov eax, ebx
	shl eax, cl
	lea rsi, [rax + rbp]
	add rsi, -384
	mov rdx, r12
	call memcpy_import
	inc rbx
	cmp r14, rbx
	jne .L8c805
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 64]
	cmp rsi, rcx
	mov rax, rcx
	cmova rax, rsi
	mov rdx, qword ptr [rbp - 72]
	add rdx, rsi
	mov rdi, qword ptr [rbp - 56]
	cmp rdi, rdx
	cmovb rdx, rdi
	sub rdx, rax
	jbe .L8c8c7
	mov rdi, rax
	sub rdi, rcx
	add rdi, qword ptr [rbp - 104]
	sub rax, rsi
	lea rsi, [rax + rbp]
	add rsi, -640
	call memcpy_import
	mov rsi, qword ptr [rbp - 64]
.L8c8c7:
	add rsi, 256
	cmp rsi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 112]
	jb .L8c771
.L8c8dc:
	add rdx, 8
	cmp rdx, qword ptr [rbp - 120]
	jne .L8c715
	mov r15, qword ptr [rbp - 96]
.L8c8ee:
	mov rax, r15
	add rsp, 600
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size apply_store_replacements, . - apply_store_replacements
.endif

// Sets an owning pointer and destroys the old replacement.
.ifndef FROM_C_reset_replacement_pointer
	.section .text.reset_replacement_pointer,"ax",@progbits
	.globl reset_replacement_pointer
	.type reset_replacement_pointer,@function
reset_replacement_pointer:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi]
	mov qword ptr [rdi], rsi
	test rbx, rbx
	je .L8cb70
	mov rdi, qword ptr [rbx + 48]
	test rdi, rdi
	je .L8cb53
	mov qword ptr [rbx + 56], rdi
	call operator_delete
.L8cb53:
	test byte ptr [rbx + 24], 1
	je .L8cb62
	mov rdi, qword ptr [rbx + 40]
	call operator_delete
.L8cb62:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
.L8cb70:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size reset_replacement_pointer, . - reset_replacement_pointer
.endif

// Removes the texture replacement with a given id.
.ifndef FROM_C_remove_texture_replacement
	.section .text.remove_texture_replacement,"ax",@progbits
	.globl remove_texture_replacement
	.type remove_texture_replacement,@function
remove_texture_replacement:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, qword ptr [rip + textures_data_38ee78]
	mov rax, qword ptr [rip + textures_block_38ee70]
	mov rdx, rbx
	sub rdx, rax
	je .L8cbb9
	sar rdx, 3
	cmp rdx, 1
	mov rsi, rdx
	adc rsi, 0
	mov rcx, qword ptr [rax]
	cmp dword ptr [rcx], edi
	jne .L8cbc1
	mov r14b, 1
	xor ecx, ecx
	jmp .L8cbe5
.L8cbb9:
	xor r14d, r14d
	jmp .L8cc6b
.L8cbc1:
	mov ecx, 1
.L8cbc6:
	cmp rsi, rcx
	je .L8cc64
	mov r8, qword ptr [rax + 8*rcx]
	inc rcx
	cmp dword ptr [r8], edi
	jne .L8cbc6
	dec rcx
	cmp rcx, rdx
	setb r14b
.L8cbe5:
	lea r12, [rax + 8*rcx]
	add r12, 8
	lea r15, [rax + 8*rcx]
	cmp r12, rbx
	je .L8cc26
.L8cbf6:
	lea rdi, [r12 - 8]
	mov rsi, qword ptr [r12]
	mov qword ptr [r12], 0
	call reset_replacement_pointer
	add r12, 8
	add r15, 8
	cmp r12, rbx
	jne .L8cbf6
	mov rbx, qword ptr [rip + textures_data_38ee78]
	add r12, -8
	jmp .L8cc39
.L8cc26:
	mov r12, r15
	jmp .L8cc39
.L8cc2b:
	add rbx, -8
	mov rdi, rbx
	xor esi, esi
	call reset_replacement_pointer
.L8cc39:
	cmp rbx, r12
	jne .L8cc2b
	mov qword ptr [rip + textures_data_38ee78], r15
	lea rbx, [rbp - 40]
	mov qword ptr [rbx], 0
	mov rdi, rbx
	call register_texture_replacement
	mov rdi, rbx
	xor esi, esi
	call reset_replacement_pointer
	jmp .L8cc6b
.L8cc64:
	cmp rcx, rdx
	setb r14b
.L8cc6b:
	movzx eax, r14b
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_texture_replacement, . - remove_texture_replacement
.endif

// Loads a picture file and registers it in place of a game texture.
.ifndef FROM_C_replace_texture_from_file
	.section .text.replace_texture_from_file,"ax",@progbits
	.globl replace_texture_from_file
	.type replace_texture_from_file,@function
replace_texture_from_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1000
	mov r14, rdx
	mov rbx, rsi
	mov r12, rdi
	mov qword ptr [rbp - 88], 0
	xor r15d, r15d
	mov dword ptr [rbp - 48], r15d
	mov dword ptr [rbp - 44], r15d
	mov esi, 300
	call measure_text_length_limited
	dec rax
	cmp rax, 299
	ja .L8cd81
	mov esi, 260
	mov rdi, r14
	call measure_text_length_limited
	dec rax
	cmp rax, 259
	ja .L8cd81
	mov rdi, rbx
	call is_game_object_known
	test al, al
	je .L8cd81
	xor r15d, r15d
	lea r8, [rbp - 1040]
	mov edi, 65001
	xor esi, esi
	mov rdx, r14
	mov ecx, 4294967295
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	jle .L8cda7
	lea rdi, [rbp - 1040]
	lea rsi, [rbp - 512]
	mov edx, 260
	call translate_windows_path
	test al, al
	je .L8cda7
	lea rdi, [rbp - 512]
	lea rsi, [rbp - 120]
	call find_file_info
	test al, al
	je .L8cda7
	cmp qword ptr [rbp - 120], 33554433
	jae .L8cda7
	lea rdi, [rbp - 512]
	lea rsi, [rbp - 88]
	call load_whole_file
	mov r15, rax
	test rax, rax
	je .L8cdb3
	mov rdx, qword ptr [rbp - 88]
	lea rdi, [rbp - 80]
	mov rsi, r15
	call string_init_with_length
	jmp .L8cdc2
.L8cd81:
	lea rdi, [rip + aPicturesTextur_4]
	mov rsi, rbx
.L8cd8b:
	xor eax, eax
	call write_log_line_cc1cc
.L8cd92:
	mov eax, r15d
	add rsp, 1000
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L8cda7:
	lea rdi, [rip + aPicturesTextur_5]
	mov rsi, r14
	jmp .L8cd8b
.L8cdb3:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 64], 0
.L8cdc2:
	mov rdi, r15
	call free
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 48]
	lea rdx, [rbp - 44]
	call stbi_info_from_memory
	test al, al
	je .L8cf02
	mov rdi, r12
	call check_ui_texture_store
	test al, al
	je .L8ce48
	call get_loaded_texture_store
	test rax, rax
	je .L8ce48
	mov r15, rax
	mov rdi, rax
	mov rsi, rbx
	call find_store_entry_start
	test rax, rax
	je .L8ce48
	lea rdx, [rbp - 176]
	mov rdi, r15
	mov rsi, rax
	call parse_texture_entry_header
	test al, al
	je .L8ce48
	mov r8d, dword ptr [rbp - 176]
	mov r9d, dword ptr [rbp - 172]
	mov edx, dword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 44]
	cmp r8d, edx
	jne .L8cf2e
	cmp r9d, ecx
	jne .L8cf2e
.L8ce48:
	lea r14, [rbp - 248]
	mov dword ptr [r14], 0
	xor r12d, r12d
	mov qword ptr [r14 + 8], r12
	mov qword ptr [r14 + 16], rbx
	movaps xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [r14 + 24], xmm0
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [r14 + 40], rax
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 64], r12
	mov edi, 8
	call operator_new
	mov r15, rax
	lea r13, [rax + 8]
	mov qword ptr [rax], rbx
	mov edi, 72
	call operator_new
	movups xmm0, xmmword ptr [r14]
	movups xmmword ptr [rax], xmm0
	mov rcx, qword ptr [r14 + 16]
	mov qword ptr [rax + 16], rcx
	mov rcx, qword ptr [r14 + 40]
	mov qword ptr [rax + 40], rcx
	movups xmm0, xmmword ptr [r14 + 24]
	movups xmmword ptr [rax + 24], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + 24], xmm0
	mov qword ptr [r14 + 40], r12
	mov qword ptr [rax + 48], r15
	mov qword ptr [rax + 56], r13
	mov qword ptr [rax + 64], r13
	mov qword ptr [r14 + 64], r12
	movups xmmword ptr [r14 + 48], xmm0
	lea rbx, [rbp - 96]
	mov qword ptr [rbx], rax
	mov rdi, rbx
	call register_texture_replacement
	mov r15d, eax
	mov rdi, rbx
	xor esi, esi
	call reset_replacement_pointer
	mov rdi, r14
	call destroy_texture_replacement
	jmp .L8cf16
.L8cf02:
	lea rdi, [rip + aPicturesTextur_6]
	xor r15d, r15d
	mov rsi, r14
	xor eax, eax
	call write_log_line_cc1cc
.L8cf16:
	test byte ptr [rbp - 80], 1
	je .L8cd92
	mov rdi, qword ptr [rbp - 64]
	call operator_delete
	jmp .L8cd92
.L8cf2e:
	lea rdi, [rip + aPicturesTextur_7]
	xor r15d, r15d
	mov rsi, r14
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L8cf16
	.size replace_texture_from_file, . - replace_texture_from_file
.endif

// Unsure: sums a counter over the parts of one replacement.
.ifndef FROM_C_count_texture_replacement_hits
	.section .text.count_texture_replacement_hits,"ax",@progbits
	.globl count_texture_replacement_hits
	.type count_texture_replacement_hits,@function
count_texture_replacement_hits:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rax, qword ptr [rip + textures_block_38ee70]
	mov rcx, qword ptr [rip + textures_data_38ee78]
	mov ebx, 4294967295
.L8cf62:
	cmp rax, rcx
	je .L8cfa3
	mov rdx, qword ptr [rax]
	cmp dword ptr [rdx], edi
	je .L8cf74
	add rax, 8
	jmp .L8cf62
.L8cf74:
	mov r14, qword ptr [rdx + 48]
	mov r15, qword ptr [rdx + 56]
	cmp r14, r15
	je .L8cfa1
	xor r12d, r12d
	xor ebx, ebx
.L8cf86:
	mov rdi, qword ptr [r14]
	call get_ui_swap_count
	test eax, eax
	cmovle eax, r12d
	add ebx, eax
	add r14, 8
	cmp r14, r15
	jne .L8cf86
	jmp .L8cfa3
.L8cfa1:
	xor ebx, ebx
.L8cfa3:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size count_texture_replacement_hits, . - count_texture_replacement_hits
.endif

// Clears the picture swap vectors and registers their destructors.
.ifndef FROM_C_init_picture_swap_lists
	.section .text.init_picture_swap_lists,"ax",@progbits
	.globl init_picture_swap_lists
	.type init_picture_swap_lists,@function
init_picture_swap_lists:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xorps xmm0, xmm0
	movups xmmword ptr [rip + textures_block_38ee40], xmm0
	xor r14d, r14d
	mov qword ptr [rip + textures_long_38ee50], r14
	lea rsi, [rip + textures_block_38ee40]
	lea rdi, [rip + destroy_picture_vector]
	lea rbx, [rip + data_29a780]
	mov rdx, rbx
	call return_zero
	xorps xmm0, xmm0
	movups xmmword ptr [rip + textures_block_38ee58], xmm0
	mov qword ptr [rip + textures_long_38ee68], r14
	lea rsi, [rip + textures_block_38ee58]
	lea rdi, [rip + destroy_sprite_swap_vector]
	mov rdx, rbx
	call return_zero
	xorps xmm0, xmm0
	movups xmmword ptr [rip + textures_block_38ee70], xmm0
	mov qword ptr [rip + textures_long_38ee80], r14
	lea rsi, [rip + textures_block_38ee70]
	lea rdi, [rip + destroy_replacement_vector]
	mov rdx, rbx
	call return_zero
	xorps xmm0, xmm0
	movups xmmword ptr [rip + textures_block_38ee88], xmm0
	mov qword ptr [rip + textures_long_38ee98], r14
	lea rsi, [rip + textures_block_38ee88]
	lea rdi, [rip + destroy_texture_swap_vector]
	mov rdx, rbx
	pop rbx
	pop r14
	pop rbp
	jmp return_zero
	cmp dword ptr [rip + int_38eeb8], 0
	je apply_timecycle_overrides
	.size init_picture_swap_lists, . - init_picture_swap_lists
.endif

// Multiplies a pixel's color by its alpha and swaps the order.
.ifndef FROM_C_premultiply_pixel_color
	.section .text.premultiply_pixel_color,"ax",@progbits
	.globl premultiply_pixel_color
	.type premultiply_pixel_color,@function
premultiply_pixel_color:
	push rbp
	mov rbp, rsp
	movzx ecx, byte ptr [rdi + 3]
	movzx eax, byte ptr [rdi]
	imul eax, ecx
	movzx edx, byte ptr [rdi + 1]
	imul edx, ecx
	movzx esi, byte ptr [rdi + 2]
	imul esi, ecx
	shl ecx, 24
	add eax, 127
	mov edi, 65535
	and eax, edi
	imul r8d, eax, 32897
	shr r8d, 7
	and r8d, 33488896
	or r8d, ecx
	add edx, 127
	and edx, edi
	imul ecx, edx, 32897
	shr ecx, 15
	and ecx, 130816
	add esi, 127
	and esi, edi
	imul eax, esi, 32897
	shr eax, 23
	or eax, ecx
	or eax, r8d
	pop rbp
	ret
	int3
	.globl inside_9c5ae
inside_9c5ae:
	lea rax, [rip + parse_app_state_json]
	jmp inside_434d7
	.size premultiply_pixel_color, . - premultiply_pixel_color
.endif

// Stores a dictionary pointer and count used for the soft picture.
.ifndef FROM_C_set_soft_picture_source
	.section .text.set_soft_picture_source,"ax",@progbits
	.globl set_soft_picture_source
	.type set_soft_picture_source,@function
set_soft_picture_source:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + textures_long_3f4cc8], rdi
	mov dword ptr [rip + textures_int_3f4cd0], esi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_soft_picture_source, . - set_soft_picture_source
.endif

// Returns the stored dictionary pointer.
.ifndef FROM_C_get_soft_picture_dictionary
	.section .text.get_soft_picture_dictionary,"ax",@progbits
	.globl get_soft_picture_dictionary
	.type get_soft_picture_dictionary,@function
get_soft_picture_dictionary:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + textures_long_3f4cc8]
	mov edx, dword ptr [rip + textures_int_3f4cd0]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_soft_picture_dictionary, . - get_soft_picture_dictionary
.endif

// Returns the soft picture's pixel size.
.ifndef FROM_C_get_soft_picture_size
	.section .text.get_soft_picture_size,"ax",@progbits
	.globl get_soft_picture_size
	.type get_soft_picture_size,@function
get_soft_picture_size:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + textures_int_1fa1fc]
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size get_soft_picture_size, . - get_soft_picture_size
.endif

// Finds the vpsoft texture in its dictionary and returns its pixel memory.
.ifndef FROM_C_find_soft_picture_texture
	.section .text.find_soft_picture_texture,"ax",@progbits
	.globl find_soft_picture_texture
	.type find_soft_picture_texture,@function
find_soft_picture_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r14, rdi
	mov byte ptr [rdi], 0
	call get_texture_lookup_function
	test rax, rax
	je .L10ac54
	mov rdi, qword ptr [rip + textures_long_3f4cc8]
	test rdi, rdi
	je .L10ac54
	mov esi, dword ptr [rip + textures_int_3f4cd0]
	test esi, esi
	je .L10ac54
	call rax
	test rax, rax
	je .L10ac54
	mov rsi, rax
	add rsi, 56
	lea rdi, [rbp - 34]
	mov edx, 2
	mov rbx, rax
	call memcpy_import
	movzx r12d, word ptr [rbp - 34]
	xor r15d, r15d
	cmp r12d, 1024
	sete r15b
	shl r15d, 9
	add r15d, 512
	mov rdi, rbx
	mov esi, r15d
	call resolve_game_picture_handle
	mov rbx, rax
	mov rax, qword ptr [rip + textures_long_3f4cd8]
	test rbx, rbx
	je .L10ac79
	cmp rax, rbx
	jne .L10ac79
	mov al, 1
	cmp r15d, dword ptr [rip + textures_int_1fa1fc]
	jne .L10ac44
	mov eax, r15d
	shr eax, 2
	dec eax
	shr eax, 4
	mov edi, r15d
	or edi, 64
	shl edi, 6
	imul edi, eax
	or edi, 4080
	add rdi, rbx
	lea rsi, [rip + aVpsoft]
	mov edx, 16
	call memcmp
	test eax, eax
	je .L10ac69
	cmp qword ptr [rip + textures_long_3f4cd8], 0
	setne al
.L10ac44:
	mov byte ptr [r14], al
	mov qword ptr [rip + textures_long_3f4cd8], 0
	jmp .L10ac94
.L10ac54:
	cmp qword ptr [rip + textures_long_3f4cd8], 0
	setne byte ptr [r14]
	xor ebx, ebx
.L10ac62:
	mov qword ptr [rip + textures_long_3f4cd8], rbx
.L10ac69:
	mov rax, rbx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L10ac79:
	test rax, rax
	setne byte ptr [r14]
	mov qword ptr [rip + textures_long_3f4cd8], 0
	test rbx, rbx
	je .L10adf8
.L10ac94:
	movzx eax, r12w
	mov dword ptr [rip + textures_int_1fa1fc], r15d
	mov edi, 1024
	cmp eax, 1024
	je .L10acdc
	mov rdi, qword ptr [rip + textures_long_3f4cc8]
	mov esi, dword ptr [rip + textures_int_3f4cd0]
	mov edx, 1
	call set_blur_page_lost
	mov rdi, qword ptr [rip + textures_long_3f4cc0]
	mov edx, 262144
	mov rsi, rbx
	call memcpy_import
	mov edi, dword ptr [rip + textures_int_1fa1fc]
.L10acdc:
	mov eax, edi
	shr eax, 2
	dec eax
	mov ecx, eax
	shl ecx, 4
	mov edx, eax
	shl edx, 6
	movzx esi, dl
	and edx, 256
	mov r8d, eax
	shl r8d, 7
	mov r9d, r8d
	and r9d, 512
	and r8d, 1024
	mov r10d, eax
	and r10d, 8
	shl r10d, 8
	or esi, r9d
	or esi, r10d
	and ecx, 48
	or ecx, esi
	or ecx, edx
	or ecx, r8d
	shr eax, 4
	and edi, -64
	shl edi, 6
	add edi, 4096
	imul edi, eax
	or edi, ecx
	add rdi, rbx
	lea rsi, [rip + aVpsoft]
	mov edx, 16
	call memcpy_import
	mov eax, dword ptr [rip + textures_int_1fa1fc]
	mov ecx, eax
	shr ecx, 2
	dec ecx
	mov edx, ecx
	shl edx, 4
	mov esi, ecx
	shl esi, 6
	movzx edi, sil
	and esi, 256
	mov r8d, ecx
	shl r8d, 7
	mov r9d, r8d
	and r9d, 512
	and r8d, 1024
	mov r10d, ecx
	and r10d, 8
	shl r10d, 8
	or edi, r9d
	or edi, r10d
	and edx, 48
	or edx, edi
	or edx, esi
	or edx, r8d
	shr ecx, 4
	and eax, -64
	shl eax, 6
	add eax, 4096
	imul eax, ecx
	or eax, edx
	lea r14, [rbx + rax]
	and r14, -64
	lea r15, [rbx + rax]
	add r15, 16
	jmp .L10add4
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L10add0:
	add r14, 64
.L10add4:
	cmp r14, r15
	jae .L10adf0
	clflush byte ptr [r14]
	mov rax, qword ptr [rip + long_1fbc98]
	test rax, rax
	je .L10add0
	mov rdi, r14
	call rax
	jmp .L10add0
.L10adf0:
	mfence
	jmp .L10ac62
.L10adf8:
	xor ebx, ebx
	jmp .L10ac69
	nop
	.size find_soft_picture_texture, . - find_soft_picture_texture
.endif

// Writes the soft gradient picture into the vpsoft texture.
.ifndef FROM_C_fill_soft_picture_texture
	.section .text.fill_soft_picture_texture,"ax",@progbits
	.globl fill_soft_picture_texture
	.type fill_soft_picture_texture,@function
fill_soft_picture_texture:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	cmp qword ptr [rip + textures_long_3f4cd8], 0
	je .L10af92
	cmp dword ptr [rip + textures_int_1fa1fc], 512
	jne .L10af92
	call get_texture_lookup_function
	mov r14b, 1
	test rax, rax
	je .L10aea5
	mov rcx, qword ptr [rip + textures_long_3f4cc8]
	xor edi, edi
	test rcx, rcx
	je .L10aea7
	mov esi, dword ptr [rip + textures_int_3f4cd0]
	test esi, esi
	je .L10aea7
	mov rdi, rcx
	call rax
	test rax, rax
	je .L10afba
	mov rsi, rax
	add rsi, 56
	lea rdi, [rbp - 18]
	mov edx, 2
	mov rbx, rax
	call memcpy_import
	movzx eax, word ptr [rbp - 18]
	xor esi, esi
	cmp eax, 1024
	setne r14b
	sete sil
	shl esi, 9
	add esi, 512
	mov rdi, rbx
	call resolve_game_picture_handle
	mov rdi, rax
	test r14b, r14b
	jne .L10aeb0
	jmp .L10af92
.L10aea5:
	xor edi, edi
.L10aea7:
	test r14b, r14b
	je .L10af92
.L10aeb0:
	cmp rdi, qword ptr [rip + textures_long_3f4cd8]
	jne .L10af92
	mov eax, dword ptr [rip + textures_int_1fa1fc]
	mov ecx, eax
	shr ecx, 2
	dec ecx
	mov edx, ecx
	shl edx, 4
	mov esi, ecx
	shl esi, 6
	movzx r8d, sil
	and esi, 256
	mov r9d, ecx
	shl r9d, 7
	mov r10d, r9d
	and r10d, 512
	and r9d, 1024
	mov r11d, ecx
	and r11d, 8
	shl r11d, 8
	or r8d, r10d
	or r8d, r11d
	and edx, 48
	or edx, r8d
	or edx, esi
	or edx, r9d
	shr ecx, 4
	and eax, -64
	shl eax, 6
	add eax, 4096
	imul eax, ecx
	or eax, edx
	add rdi, rax
	lea rsi, [rip + aVpsoft]
	mov edx, 16
	call memcmp
	test eax, eax
	jne .L10af92
	mov rdi, qword ptr [rip + textures_long_3f4cd8]
	mov rsi, qword ptr [rip + textures_long_3f4cc0]
	mov edx, 262144
	call memcpy_import
	mov r14, qword ptr [rip + textures_long_3f4cd8]
	mov rbx, r14
	and rbx, -64
	add r14, 262144
	jmp .L10af74
	.byte 0x0f,0x1f,0x40,0x00
.L10af70:
	add rbx, 64
.L10af74:
	cmp rbx, r14
	jae .L10af8f
	clflush byte ptr [rbx]
	mov rax, qword ptr [rip + long_1fbc98]
	test rax, rax
	je .L10af70
	mov rdi, rbx
	call rax
	jmp .L10af70
.L10af8f:
	mfence
.L10af92:
	mov qword ptr [rip + textures_long_3f4cd8], 0
	mov rdi, qword ptr [rip + textures_long_3f4cc8]
	mov esi, dword ptr [rip + textures_int_3f4cd0]
	xor edx, edx
	call set_blur_page_lost
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L10afba:
	xor edi, edi
	test r14b, r14b
	jne .L10aeb0
	jmp .L10af92
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size fill_soft_picture_texture, . - fill_soft_picture_texture
.endif

// Clears the soft picture globals.
.ifndef FROM_C_reset_soft_picture
	.section .text.reset_soft_picture,"ax",@progbits
	.globl reset_soft_picture
	.type reset_soft_picture,@function
reset_soft_picture:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + textures_long_3f4cd8], 0
	mov qword ptr [rip + textures_long_3f4cc8], 0
	mov dword ptr [rip + textures_int_3f4cd0], 0
	mov dword ptr [rip + textures_int_1fa1fc], 512
	pop rbp
	ret
	.size reset_soft_picture, . - reset_soft_picture
.endif

// Allocates and clears a 256 KB picture buffer.
.ifndef FROM_C_allocate_soft_picture_buffer
	.section .text.allocate_soft_picture_buffer,"ax",@progbits
	.globl allocate_soft_picture_buffer
	.type allocate_soft_picture_buffer,@function
allocate_soft_picture_buffer:
	push rbp
	mov rbp, rsp
	mov edi, 262144
	call malloc
	mov qword ptr [rip + textures_long_3f4cc0], rax
	test rax, rax
	je .L10b02a
	mov edx, 262144
	mov rdi, rax
	xor esi, esi
	pop rbp
	jmp memset
.L10b02a:
	mov byte ptr [rip + byte_2056c1], 1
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
	.size allocate_soft_picture_buffer, . - allocate_soft_picture_buffer
.endif

// Encodes pixel values into a compressed texture block.
.ifndef FROM_C_compress_alpha_block
	.section .text.compress_alpha_block,"ax",@progbits
	.globl compress_alpha_block
	.type compress_alpha_block,@function
compress_alpha_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 48], rdi
	xor ecx, ecx
	lea rax, [rip + textures_data_16d370]
	mov edi, 3
	mov r8d, 4
	mov r9d, 5
	mov r10d, 6
	mov r11d, 7
	xor r15d, r15d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L112110:
	movzx ebx, byte ptr [rdx]
	mov r13d, ebx
	xor r13d, 255
	xor r12d, r12d
	cmp r13d, ebx
	seta r12b
	mov r13d, 219
	sub r13d, ebx
	mov r14d, r13d
	neg r14d
	cmovs r14d, r13d
	movzx esi, byte ptr [r12 + rax]
	sub esi, ebx
	mov r13d, esi
	neg r13d
	cmovs r13d, esi
	movzx esi, r13b
	cmp r14d, esi
	mov esi, 2
	cmovb r12d, esi
	mov esi, 182
	sub esi, ebx
	mov r14d, esi
	neg r14d
	cmovs r14d, esi
	movzx esi, byte ptr [r12 + rax]
	sub esi, ebx
	mov r13d, esi
	neg r13d
	cmovs r13d, esi
	movzx esi, r13b
	cmp r14d, esi
	cmovb r12d, edi
	mov esi, 146
	sub esi, ebx
	mov r14d, esi
	neg r14d
	cmovs r14d, esi
	movzx esi, byte ptr [r12 + rax]
	sub esi, ebx
	mov r13d, esi
	neg r13d
	cmovs r13d, esi
	movzx esi, r13b
	cmp r14d, esi
	cmovb r12d, r8d
	mov esi, 109
	sub esi, ebx
	mov r14d, esi
	neg r14d
	cmovs r14d, esi
	movzx esi, byte ptr [r12 + rax]
	sub esi, ebx
	mov r13d, esi
	neg r13d
	cmovs r13d, esi
	movzx esi, r13b
	cmp r14d, esi
	cmovb r12d, r9d
	mov esi, 73
	sub esi, ebx
	mov r14d, esi
	neg r14d
	cmovs r14d, esi
	movzx esi, byte ptr [r12 + rax]
	sub esi, ebx
	mov r13d, esi
	neg r13d
	cmovs r13d, esi
	movzx esi, r13b
	cmp r14d, esi
	cmovb r12d, r10d
	mov esi, 36
	sub esi, ebx
	mov r14d, esi
	neg r14d
	cmovs r14d, esi
	movzx esi, byte ptr [r12 + rax]
	sub esi, ebx
	mov ebx, esi
	neg ebx
	cmovs ebx, esi
	movzx esi, bl
	cmp r14d, esi
	cmovb r12d, r11d
	shl r12, cl
	or r15, r12
	add rcx, 3
	inc rdx
	cmp rcx, 48
	jne .L112110
	mov qword ptr [rbp - 64], r15
	call get_guard_context
	mov r15, rax
	mov rax, qword ptr [rbp - 48]
	lea r12d, [rax + 3]
	test eax, eax
	cmovns r12d, eax
	sar r12d, 2
	mov rcx, qword ptr [rbp - 56]
	lea eax, [rcx + 3]
	test ecx, ecx
	cmovns eax, ecx
	sar eax, 2
	mov ecx, eax
	shl ecx, 4
	mov edx, r12d
	shl edx, 6
	mov esi, eax
	and esi, 4
	shl esi, 6
	mov edi, r12d
	and edi, 4
	shl edi, 7
	mov r8d, eax
	and r8d, 8
	shl r8d, 7
	mov r9d, r12d
	and r9d, 8
	shl r9d, 8
	movzx edx, dl
	or edx, edi
	or edx, r9d
	and ecx, 48
	or ecx, edx
	or ecx, esi
	or ecx, r8d
	shr eax
	and eax, 1048568
	shr r12d, 4
	add r12d, eax
	shl r12d, 12
	or r12d, ecx
	mov word ptr [r15 + r12], 255
	lea rdi, [r15 + r12]
	add rdi, 2
	lea rsi, [rbp - 64]
	mov edx, 6
	call memcpy_import
	lea rdi, [r15 + r12]
	add rdi, 8
	lea rsi, [rip + textures_data_1bcb70]
	mov edx, 8
	call memcpy_import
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
	.size compress_alpha_block, . - compress_alpha_block
.endif

// Stores the game functions used for swapping interface pictures.
.ifndef FROM_C_set_ui_picture_functions
	.section .text.set_ui_picture_functions,"ax",@progbits
	.globl set_ui_picture_functions
	.type set_ui_picture_functions,@function
set_ui_picture_functions:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmm2, xmmword ptr [rdi + 32]
	movups xmm3, xmmword ptr [rdi + 48]
	movups xmmword ptr [rip + textures_block_482220], xmm3
	movups xmmword ptr [rip + textures_block_482210], xmm2
	movups xmmword ptr [rip + textures_block_482200], xmm1
	movups xmmword ptr [rip + textures_block_4821f0], xmm0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_ui_picture_functions, . - set_ui_picture_functions
.endif

// Records a picture swap for a game object in a free entry.
.ifndef FROM_C_add_ui_picture_swap
	.section .text.add_ui_picture_swap,"ax",@progbits
	.globl add_ui_picture_swap
	.type add_ui_picture_swap,@function
add_ui_picture_swap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	call find_ui_swap_entry
	xor r12d, r12d
	test r15, r15
	je .L1171b5
	test r14, r14
	je .L1171b5
	cmp qword ptr [rip + textures_block_482220], 0
	je .L1171b5
	mov r12, rax
	mov rdi, r15
	call is_game_object_known
	test al, al
	je .L11718b
	mov rax, r12
	test r12, r12
	jne .L117176
	xor r12d, r12d
	xor edi, edi
	call find_ui_swap_entry
	test rax, rax
	je .L1171b5
.L117176:
	cmp qword ptr [rax], 0
	je .L117190
	cmp dword ptr [rax + 48], 0
	je .L1171a6
	mov dword ptr [rax + 48], 0
	jmp .L1171a6
.L11718b:
	xor r12d, r12d
	jmp .L1171b5
.L117190:
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 40], xmm0
	movups xmmword ptr [rax + 24], xmm0
	mov qword ptr [rax + 56], 0
	mov qword ptr [rax], r15
.L1171a6:
	mov qword ptr [rax + 8], r14
	mov qword ptr [rax + 16], rbx
	mov byte ptr [rax + 56], 1
	mov r12b, 1
.L1171b5:
	mov eax, r12d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size add_ui_picture_swap, . - add_ui_picture_swap
.endif

// Finds the swap entry that belongs to an object.
.ifndef FROM_C_find_ui_swap_entry
	.section .text.find_ui_swap_entry,"ax",@progbits
	.globl find_ui_swap_entry
	.type find_ui_swap_entry,@function
find_ui_swap_entry:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + textures_long_482240], rdi
	jne .L1171e4
	xor ecx, ecx
	jmp .L1173ea
.L1171e4:
	mov ecx, 64
	cmp qword ptr [rip + textures_long_482280], rdi
	je .L1173ea
	mov ecx, 128
	cmp qword ptr [rip + textures_long_4822c0], rdi
	je .L1173ea
	mov ecx, 192
	cmp qword ptr [rip + textures_long_482300], rdi
	je .L1173ea
	mov ecx, 256
	cmp qword ptr [rip + textures_long_482340], rdi
	je .L1173ea
	mov ecx, 320
	cmp qword ptr [rip + textures_long_482380], rdi
	je .L1173ea
	mov ecx, 384
	cmp qword ptr [rip + textures_long_4823c0], rdi
	je .L1173ea
	mov ecx, 448
	cmp qword ptr [rip + textures_long_482400], rdi
	je .L1173ea
	mov ecx, 512
	cmp qword ptr [rip + textures_long_482440], rdi
	je .L1173ea
	mov ecx, 576
	cmp qword ptr [rip + textures_long_482480], rdi
	je .L1173ea
	mov ecx, 640
	cmp qword ptr [rip + textures_long_4824c0], rdi
	je .L1173ea
	mov ecx, 704
	cmp qword ptr [rip + textures_long_482500], rdi
	je .L1173ea
	mov ecx, 768
	cmp qword ptr [rip + textures_long_482540], rdi
	je .L1173ea
	mov ecx, 832
	cmp qword ptr [rip + textures_long_482580], rdi
	je .L1173ea
	mov ecx, 896
	cmp qword ptr [rip + textures_long_4825c0], rdi
	je .L1173ea
	mov ecx, 960
	cmp qword ptr [rip + textures_long_482600], rdi
	je .L1173ea
	mov ecx, 1024
	cmp qword ptr [rip + textures_long_482640], rdi
	je .L1173ea
	mov ecx, 1088
	cmp qword ptr [rip + textures_long_482680], rdi
	je .L1173ea
	mov ecx, 1152
	cmp qword ptr [rip + textures_long_4826c0], rdi
	je .L1173ea
	mov ecx, 1216
	cmp qword ptr [rip + textures_long_482700], rdi
	je .L1173ea
	mov ecx, 1280
	cmp qword ptr [rip + textures_long_482740], rdi
	je .L1173ea
	mov ecx, 1344
	cmp qword ptr [rip + textures_long_482780], rdi
	je .L1173ea
	mov ecx, 1408
	cmp qword ptr [rip + textures_long_4827c0], rdi
	je .L1173ea
	mov ecx, 1472
	cmp qword ptr [rip + textures_long_482800], rdi
	je .L1173ea
	mov ecx, 1536
	cmp qword ptr [rip + textures_long_482840], rdi
	je .L1173ea
	mov ecx, 1600
	cmp qword ptr [rip + textures_long_482880], rdi
	je .L1173ea
	mov ecx, 1664
	cmp qword ptr [rip + textures_long_4828c0], rdi
	je .L1173ea
	mov ecx, 1728
	cmp qword ptr [rip + textures_long_482900], rdi
	je .L1173ea
	mov ecx, 1792
	cmp qword ptr [rip + textures_long_482940], rdi
	je .L1173ea
	mov ecx, 1856
	cmp qword ptr [rip + textures_long_482980], rdi
	je .L1173ea
	mov ecx, 1920
	cmp qword ptr [rip + textures_long_4829c0], rdi
	je .L1173ea
	mov ecx, 1984
	cmp qword ptr [rip + textures_long_482a00], rdi
	jne .L1173f6
.L1173ea:
	lea rax, [rip + textures_long_482240]
	add rax, rcx
	pop rbp
	ret
.L1173f6:
	xor eax, eax
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size find_ui_swap_entry, . - find_ui_swap_entry
.endif

// Restores the original picture and schedules the entry to be freed.
.ifndef FROM_C_end_ui_picture_swap
	.section .text.end_ui_picture_swap,"ax",@progbits
	.globl end_ui_picture_swap
	.type end_ui_picture_swap,@function
end_ui_picture_swap:
	test rdi, rdi
	je .L117462
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call find_ui_swap_entry
	test rax, rax
	je .L11745c
	cmp dword ptr [rax + 48], 0
	jne .L11745c
	cmp qword ptr [rax + 32], 0
	je .L117448
	mov rdi, qword ptr [rax]
	mov rbx, rax
	call get_created_item_object
	mov rcx, rax
	mov rax, rbx
	test rcx, rcx
	je .L117448
	mov rdx, qword ptr [rcx]
	cmp rdx, qword ptr [rax + 32]
	jne .L117448
	mov rdx, qword ptr [rax + 24]
	mov qword ptr [rcx], rdx
.L117448:
	mov qword ptr [rax + 32], 0
	mov ecx, dword ptr [rip + textures_int_482230]
	add ecx, 10
	mov dword ptr [rax + 48], ecx
.L11745c:
	add rsp, 8
	pop rbx
	pop rbp
.L117462:
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size end_ui_picture_swap, . - end_ui_picture_swap
.endif

// Returns the counter of an active swap entry or minus one.
.ifndef FROM_C_get_ui_swap_count
	.section .text.get_ui_swap_count,"ax",@progbits
	.globl get_ui_swap_count
	.type get_ui_swap_count,@function
get_ui_swap_count:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, 4294967295
	test rdi, rdi
	je .L117493
	call find_ui_swap_entry
	test rax, rax
	je .L117493
	cmp dword ptr [rax + 48], 0
	jne .L117493
	mov ebx, dword ptr [rax + 52]
.L117493:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	test rdi, rdi
	.byte 0x74,0x13
	.size get_ui_swap_count, . - get_ui_swap_count
.endif

// Sets the changed flag of a swap entry.
.ifndef FROM_C_mark_ui_swap_dirty
	.section .text.mark_ui_swap_dirty,"ax",@progbits
	.globl mark_ui_swap_dirty
	.type mark_ui_swap_dirty,@function
mark_ui_swap_dirty:
	push rbp
	mov rbp, rsp
	call find_ui_swap_entry
	test rax, rax
	je .L1174b7
	mov byte ptr [rax + 56], 1
.L1174b7:
	pop rbp
	.globl inside_1174b8
inside_1174b8:
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size mark_ui_swap_dirty, . - mark_ui_swap_dirty
.endif

// Each tick applies interface and sprite swaps and frees ended ones.
.ifndef FROM_C_update_picture_swaps_tick
	.section .text.update_picture_swaps_tick,"ax",@progbits
	.globl update_picture_swaps_tick
	.type update_picture_swaps_tick,@function
update_picture_swaps_tick:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	inc dword ptr [rip + textures_int_482230]
	xor r15d, r15d
	lea r12, [rip + textures_long_482240]
	jmp .L1174f1
	nop dword ptr [rax]
.L1174e0:
	add r15, 64
	cmp r15, 2048
	je .L1175ef
.L1174f1:
	mov rdi, qword ptr [r15 + r12]
	test rdi, rdi
	je .L1174e0
	lea rbx, [r12 + r15]
	mov eax, dword ptr [r15 + r12 + 48]
	test eax, eax
	je .L117530
	cmp dword ptr [rip + textures_int_482230], eax
	js .L1174e0
	mov edi, dword ptr [r15 + r12 + 40]
	call remove_created_game_item
	xorps xmm0, xmm0
	movaps xmmword ptr [rbx + 48], xmm0
	movaps xmmword ptr [rbx + 32], xmm0
	movaps xmmword ptr [rbx + 16], xmm0
	movaps xmmword ptr [rbx], xmm0
	jmp .L1174e0
	nop dword ptr [rax]
.L117530:
	cmp dword ptr [r15 + r12 + 40], 0
	je .L117576
.L117538:
	call get_created_item_object
	test rax, rax
	je .L1174e0
	mov rbx, rax
	mov r14, qword ptr [rax]
	mov rax, qword ptr [r15 + r12 + 32]
	test rax, rax
	setne cl
	cmp r14, rax
	sete al
	and al, cl
	cmp al, 1
	jne .L11756b
	cmp byte ptr [r15 + r12 + 56], 0
	je .L1174e0
.L11756b:
	test al, al
	je .L1175ac
	mov r14, qword ptr [r15 + r12 + 24]
	jmp .L1175c1
.L117576:
	mov eax, dword ptr [rip + textures_int_482230]
	cmp eax, dword ptr [r15 + r12 + 44]
	js .L1174e0
	call create_blip_for_object
	mov dword ptr [r15 + r12 + 40], eax
	mov ecx, dword ptr [rip + textures_int_482230]
	add ecx, 60
	mov dword ptr [r15 + r12 + 44], ecx
	test eax, eax
	je .L1174e0
	mov rdi, qword ptr [rbx]
	jmp .L117538
.L1175ac:
	mov rdi, r14
	call get_texture_pixel_memory
	test al, al
	je .L1174e0
	mov qword ptr [r15 + r12 + 24], r14
.L1175c1:
	mov rsi, qword ptr [r15 + r12 + 16]
	mov rdi, r14
	call qword ptr [r15 + r12 + 8]
	test rax, rax
	je .L1174e0
	mov qword ptr [r15 + r12 + 32], rax
	mov byte ptr [r15 + r12 + 56], 0
	inc dword ptr [r15 + r12 + 52]
	mov qword ptr [rbx], rax
	jmp .L1174e0
.L1175ef:
	xor ebx, ebx
	lea r14, [rip + textures_data_482a40]
	jmp .L11760d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L117600:
	add rbx, 32
	cmp rbx, 1024
	je .L11765a
.L11760d:
	cmp qword ptr [rbx + r14 + 24], 0
	je .L117600
	mov rdi, qword ptr [rbx + r14]
	mov esi, dword ptr [rbx + r14 + 8]
	call find_dictionary_texture_slot
	test rax, rax
	je .L117600
	mov rcx, qword ptr [rax]
	mov rdx, qword ptr [rbx + r14 + 24]
	cmp rcx, rdx
	je .L117600
	lea rsi, [rcx - 65536]
	shr rsi, 16
	cmp rsi, 2147483646
	ja .L117600
	mov esi, ecx
	and esi, 7
	jne .L117600
	mov qword ptr [rbx + r14 + 16], rcx
	mov qword ptr [rax], rdx
	jmp .L117600
.L11765a:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size update_picture_swaps_tick, . - update_picture_swaps_tick
.endif

// Finds the pointer slot of a named texture in a texture dictionary.
.ifndef FROM_C_find_dictionary_texture_slot
	.section .text.find_dictionary_texture_slot,"ax",@progbits
	.globl find_dictionary_texture_slot
	.type find_dictionary_texture_slot,@function
find_dictionary_texture_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov dword ptr [rbp - 52], esi
	mov dword ptr [rbp - 56], 0
	cmp qword ptr [rip + textures_block_4821f0], 0
	je .L117790
	mov rsi, rdi
	lea rdi, [rip + textures_block_4821f0]
	lea rdx, [rbp - 56]
	call find_texture_dictionary_by_hash
	test rax, rax
	je .L117790
	mov r14, rax
	lea rsi, [rax + 32]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	lea rsi, [r14 + 48]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	lea rax, [r15 - 65536]
	shr rax, 16
	xor ebx, ebx
	cmp rax, 2147483646
	ja .L117792
	mov eax, r15d
	and eax, 7
	jne .L117792
	movabs rax, 140737488289792
	mov r12, qword ptr [rbp - 48]
	lea rcx, [r12 - 65536]
	xor ebx, ebx
	cmp rcx, rax
	jae .L117792
	mov eax, r12d
	and eax, 7
	jne .L117792
	add r14, 40
	lea rdi, [rbp - 48]
	mov edx, 2
	mov rsi, r14
	call memcpy_import
	cmp word ptr [rbp - 48], 0
	je .L117790
	xor ebx, ebx
	xor r13d, r13d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L117750:
	mov edx, 4
	lea rdi, [rbp - 48]
	mov rsi, r15
	call memcpy_import
	mov eax, dword ptr [rbp - 52]
	cmp dword ptr [rbp - 48], eax
	je .L1177a4
	inc r13
	mov edx, 2
	lea rdi, [rbp - 48]
	mov rsi, r14
	call memcpy_import
	movzx eax, word ptr [rbp - 48]
	add r12, 8
	add r15, 4
	cmp r13, rax
	jb .L117750
	jmp .L117792
.L117790:
	xor ebx, ebx
.L117792:
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1177a4:
	mov rbx, r12
	jmp .L117792
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size find_dictionary_texture_slot, . - find_dictionary_texture_slot
.endif

// Converts a picture's pixels into a game texture's memory and flushes them.
.ifndef FROM_C_write_swapped_texture_pixels
	.section .text.write_swapped_texture_pixels,"ax",@progbits
	.globl write_swapped_texture_pixels
	.type write_swapped_texture_pixels,@function
write_swapped_texture_pixels:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov ebx, ecx
	mov r14d, edx
	mov qword ptr [rbp - 88], rsi
	mov r12, rdi
	call get_texture_pixel_memory
	xor r15d, r15d
	cmp ebx, 8192
	jg .L117ce8
	cmp r14d, 8192
	jg .L117ce8
	cmp ebx, 4
	jl .L117ce8
	cmp r14d, 4
	jl .L117ce8
	cmp qword ptr [rbp - 88], 0
	je .L117ce8
	test al, al
	je .L117ce8
	mov qword ptr [rbp - 152], r12
	lea rsi, [r12 + 120]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 144], rax
	mov qword ptr [rbp - 120], r14
	lea r12d, [r14 + 63]
	mov dword ptr [rbp - 68], r12d
	and r12d, -64
	mov qword ptr [rbp - 80], rbx
	lea edx, [rbx + 63]
	and edx, -64
	mov eax, edx
	imul eax, r12d
	mov dword ptr [rbp - 52], eax
	xor r14d, r14d
	lea r15, [rip + textures_data_482e40]
	xor ebx, ebx
	mov dword ptr [rbp - 64], edx
	jmp .L117888
.L117870:
	mov rax, qword ptr [rbx + r15]
	or rax, r13
	cmovne r14, r13
	add rbx, 24
	cmp rbx, 3072
	je .L1178d8
.L117888:
	mov r13, r14
	lea r14, [r15 + rbx]
	mov eax, dword ptr [rbx + r15 + 16]
	test eax, eax
	je .L117870
	cmp dword ptr [rbx + r15 + 8], r12d
	jne .L117870
	cmp dword ptr [rbx + r15 + 12], edx
	jne .L117870
	mov ecx, dword ptr [rip + textures_int_482230]
	sub ecx, eax
	cmp ecx, 11
	jb .L117870
	mov rsi, qword ptr [r14]
	add rsi, 70
	mov edx, 2
	lea rdi, [rbp - 48]
	call memcpy_import
	mov edx, dword ptr [rbp - 64]
	movzx eax, word ptr [rbp - 48]
	cmp eax, 16384
	jne .L117870
	jmp .L1178e1
.L1178d8:
	test r14, r14
	je .L117ce5
.L1178e1:
	mov rdi, qword ptr [r14]
	test rdi, rdi
	je .L1178ee
	mov ebx, dword ptr [rbp - 52]
	jmp .L117926
.L1178ee:
	mov r15d, edx
	mov ebx, dword ptr [rbp - 52]
	lea rdi, [rbx + 8192]
	call qword ptr [rip + textures_block_482220]
	test rax, rax
	je .L117ce5
	mov rdi, rax
	add rdi, 4095
	and rdi, -4096
	mov qword ptr [r14], rdi
	mov dword ptr [r14 + 8], r12d
	mov dword ptr [r14 + 12], r15d
.L117926:
	mov dword ptr [r14 + 16], 0
	lea r14, [rdi + 4096]
	lea rax, [rdi + 256]
	mov qword ptr [rbp - 112], rax
	mov edx, 4096
	mov qword ptr [rbp - 136], rdi
	xor esi, esi
	call memset
	mov qword ptr [rbp - 64], r14
	mov rdi, r14
	xor esi, esi
	mov qword ptr [rbp - 128], rbx
	mov rdx, rbx
	call memset
	cmp dword ptr [rbp - 80], 0
	mov r13, qword ptr [rbp - 120]
	je .L117aa8
	mov rax, qword ptr [rbp - 80]
	add eax, 3
	shr eax, 2
	lea ecx, [r13 + 3]
	shr ecx, 2
	shr dword ptr [rbp - 68], 6
	cmp ecx, 1
	mov edx, ecx
	adc edx, 0
	cmp eax, 1
	adc eax, 0
	mov qword ptr [rbp - 168], rax
	shl rcx, 4
	mov qword ptr [rbp - 160], rcx
	xor eax, eax
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 176], rdx
	jmp .L1179ea
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1179c0:
	mov rcx, qword ptr [rbp - 96]
	inc rcx
	mov rax, qword ptr [rbp - 160]
	add qword ptr [rbp - 88], rax
	mov rax, rcx
	mov qword ptr [rbp - 96], rcx
	cmp rcx, qword ptr [rbp - 168]
	mov r13, qword ptr [rbp - 120]
	je .L117aa8
.L1179ea:
	test r13d, r13d
	mov r8, qword ptr [rbp - 64]
	je .L1179c0
	mov rsi, qword ptr [rbp - 96]
	mov edi, esi
	shl edi, 4
	mov eax, esi
	and eax, 4
	shl eax, 6
	mov ecx, esi
	and ecx, 8
	shl ecx, 7
	and edi, 48
	or edi, eax
	or edi, ecx
	mov dword ptr [rbp - 104], edi
	mov eax, esi
	shr eax, 4
	imul eax, dword ptr [rbp - 68]
	mov dword ptr [rbp - 100], eax
	xor ebx, ebx
	xor r12d, r12d
	xor r15d, r15d
	mov r14, qword ptr [rbp - 88]
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L117a40:
	mov eax, r12d
	and eax, 512
	or eax, dword ptr [rbp - 104]
	mov ecx, r15d
	and ecx, 2048
	mov edx, ebx
	and edx, 192
	or edx, eax
	or edx, ecx
	mov edi, r13d
	shr edi, 4
	add edi, dword ptr [rbp - 100]
	shl edi, 12
	or edi, edx
	add rdi, r8
	mov edx, 16
	mov rsi, r14
	call memcpy_import
	mov r8, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 176]
	inc r13
	add r14, 16
	add r15d, 256
	sub r12d, -128
	add ebx, 64
	cmp rdx, r13
	jne .L117a40
	jmp .L1179c0
.L117aa8:
	mov r12, qword ptr [rbp - 144]
	mov eax, dword ptr [r12 + 4]
	mov ecx, eax
	shr ecx, 20
	and ecx, 511
	cmp ecx, 172
	sete dl
	and eax, 531628032
	cmp eax, 178257920
	sete al
	or al, dl
	cmp ecx, 182
	sete bl
	or bl, al
	lea r14d, [r13 - 1]
	mov edx, 256
	mov r15, qword ptr [rbp - 136]
	mov rdi, r15
	mov rsi, qword ptr [rbp - 152]
	call memcpy_import
	mov edx, 32
	mov rdi, qword ptr [rbp - 112]
	mov rsi, r12
	call memcpy_import
	mov r12, qword ptr [rbp - 64]
	mov rax, r12
	shr rax, 8
	mov dword ptr [r15 + 256], eax
	mov rax, r12
	shr rax, 40
	movzx ebx, bl
	mov ecx, ebx
	shl ecx, 20
	add ecx, 189792256
	or ecx, eax
	mov eax, r14d
	shl eax, 30
	or eax, ecx
	mov dword ptr [r15 + 260], eax
	shr r14d, 2
	mov rax, qword ptr [rbp - 80]
	shl eax, 14
	add eax, 4294950912
	or eax, r14d
	movsd xmm0, qword ptr [r15 + 264]
	andps xmm0, xmmword ptr [rip + textures_block_16bcd0]
	movd xmm1, eax
	movaps xmm2, xmmword ptr [rip + textures_block_16b6c0]
	movss xmm2, xmm1
	orps xmm2, xmm0
	movlps qword ptr [r15 + 264], xmm2
	and dword ptr [r15 + 276], 4293918735
	lea rax, [r15 + 96]
	mov qword ptr [rbp - 48], rax
	lea rdi, [r15 + 40]
	lea rsi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 112]
	mov qword ptr [rbp - 48], rax
	lea rdi, [r15 + 120]
	lea rsi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov qword ptr [rbp - 48], r12
	lea rdi, [r15 + 24]
	lea rsi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov word ptr [rbp - 48], r13w
	lea rdi, [r15 + 56]
	lea rsi, [rbp - 48]
	mov edx, 2
	call memcpy_import
	mov rax, qword ptr [rbp - 80]
	mov word ptr [rbp - 48], ax
	lea rdi, [r15 + 58]
	lea rsi, [rbp - 48]
	mov edx, 2
	call memcpy_import
	mov eax, dword ptr [rbp - 52]
	mov dword ptr [rbp - 48], eax
	lea rdi, [r15 + 84]
	lea rsi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov byte ptr [rbp - 48], 1
	lea rdi, [r15 + 62]
	lea rsi, [rbp - 48]
	mov edx, 1
	call memcpy_import
	or bl, 98
	mov byte ptr [rbp - 48], bl
	lea rdi, [r15 + 63]
	lea rsi, [rbp - 48]
	mov edx, 1
	call memcpy_import
	mov word ptr [rbp - 48], 16384
	lea rdi, [r15 + 70]
	lea rsi, [rbp - 48]
	mov edx, 2
	call memcpy_import
	mov r14, r15
	and r14, -64
	cmp r14, r12
	mov rbx, qword ptr [rbp - 128]
	jb .L117cc9
.L117c7b:
	mfence
	add rbx, r12
	and r12, -64
	jmp .L117c94
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L117c90:
	add r12, 64
.L117c94:
	cmp r12, rbx
	jae .L117ce0
	clflush byte ptr [r12]
	mov rax, qword ptr [rip + long_1fbc98]
	test rax, rax
	je .L117c90
	mov rdi, r12
	call rax
	jmp .L117c90
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L117cc0:
	add r14, 64
	cmp r14, r12
	jae .L117c7b
.L117cc9:
	clflush byte ptr [r14]
	mov rax, qword ptr [rip + long_1fbc98]
	test rax, rax
	je .L117cc0
	mov rdi, r14
	call rax
	jmp .L117cc0
.L117ce0:
	mfence
	jmp .L117ce8
.L117ce5:
	xor r15d, r15d
.L117ce8:
	mov rax, r15
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size write_swapped_texture_pixels, . - write_swapped_texture_pixels
.endif

// Validates a texture object and returns its pixel address.
.ifndef FROM_C_get_texture_pixel_memory
	.section .text.get_texture_pixel_memory,"ax",@progbits
	.globl get_texture_pixel_memory
	.type get_texture_pixel_memory,@function
get_texture_pixel_memory:
	lea rcx, [rdi - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .L117e0e
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, rdi
	mov ecx, ebx
	and ecx, 7
	jne .L117e02
	mov esi, 256
	mov rdi, rbx
	call qword ptr [rip + textures_data_482228]
	test al, al
	je .L117e00
	lea rsi, [rbx + 56]
	lea rdi, [rbp - 40]
	mov edx, 2
	call memcpy_import
	movzx r15d, word ptr [rbp - 40]
	lea rsi, [rbx + 58]
	lea rdi, [rbp - 40]
	mov edx, 2
	call memcpy_import
	movzx r12d, word ptr [rbp - 40]
	lea rsi, [rbx + 120]
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 40]
	lea rsi, [rbx + 40]
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	xor eax, eax
	cmp r12d, 8192
	ja .L117e02
	movzx ecx, r15w
	cmp ecx, 8192
	ja .L117e02
	test r12w, r12w
	je .L117e02
	test r15w, r15w
	je .L117e02
	add rbx, 96
	cmp qword ptr [rbp - 40], rbx
	jne .L117e02
	movabs rcx, 140737488289792
	lea rdx, [r14 - 65536]
	xor eax, eax
	cmp rdx, rcx
	jae .L117e02
	mov ecx, r14d
	and ecx, 7
	jne .L117e02
	mov esi, 32
	mov rdi, r14
	call qword ptr [rip + textures_data_482228]
	jmp .L117e02
.L117e00:
	xor eax, eax
.L117e02:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L117e0e:
	ret
	nop
	.size get_texture_pixel_memory, . - get_texture_pixel_memory
.endif

// Marks records using a pointer with the current tick for later freeing.
.ifndef FROM_C_retire_replaced_texture
	.section .text.retire_replaced_texture,"ax",@progbits
	.globl retire_replaced_texture
	.type retire_replaced_texture,@function
retire_replaced_texture:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + textures_int_482230]
	cmp eax, 1
	adc eax, 0
	mov ecx, 40
	lea rdx, [rip + textures_data_482e40]
	jmp .L117e3d
	.byte 0x66,0x90
.L117e30:
	add rcx, 48
	cmp rcx, 3112
	je .L117e5e
.L117e3d:
	test rdi, rdi
	je .L117e4d
	cmp qword ptr [rcx + rdx - 40], rdi
	jne .L117e4d
	mov dword ptr [rcx + rdx - 24], eax
.L117e4d:
	test rdi, rdi
	je .L117e30
	cmp qword ptr [rcx + rdx - 16], rdi
	jne .L117e30
	mov dword ptr [rcx + rdx], eax
	jmp .L117e30
.L117e5e:
	pop rbp
	ret
	.size retire_replaced_texture, . - retire_replaced_texture
.endif

// Replaces a texture pointer in a dictionary and remembers the original.
.ifndef FROM_C_swap_map_sprite_texture
	.section .text.swap_map_sprite_texture,"ax",@progbits
	.globl swap_map_sprite_texture
	.type swap_map_sprite_texture,@function
swap_map_sprite_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdx
	mov r14d, esi
	mov r15, rdi
	call find_dictionary_texture_slot
	mov r12, rax
	lea r13, [rip + textures_data_482a60]
	mov eax, 1024
	jmp .L117e9a
	nop dword ptr [rax]
.L117e90:
	add r13, 64
	add rax, -64
	je .L117ebc
.L117e9a:
	cmp qword ptr [r13 - 32], r15
	jne .L117ea6
	cmp dword ptr [r13 - 24], r14d
	je .L117ec9
.L117ea6:
	cmp qword ptr [r13], r15
	jne .L117e90
	cmp dword ptr [r13 + 8], r14d
	jne .L117e90
	test r12, r12
	jne .L117ed6
	jmp .L117f68
.L117ebc:
	xor r13d, r13d
	test r12, r12
	jne .L117ed6
	jmp .L117f68
.L117ec9:
	add r13, -32
	test r12, r12
	je .L117f68
.L117ed6:
	mov rdi, rbx
	call get_texture_pixel_memory
	test al, al
	je .L117f68
	mov esi, 8
	mov rdi, r12
	call qword ptr [rip + textures_data_482228]
	test al, al
	je .L117f68
	test r13, r13
	je .L117f27
.L117efd:
	mov rax, qword ptr [r12]
	mov rcx, qword ptr [r13 + 24]
	cmp rax, rcx
	jne .L117f0f
	test rcx, rcx
	jne .L117f13
.L117f0f:
	mov qword ptr [r13 + 16], rax
.L117f13:
	mov qword ptr [r13], r15
	mov dword ptr [r13 + 8], r14d
	mov qword ptr [r13 + 24], rbx
	mov qword ptr [r12], rbx
	mov al, 1
	jmp .L117f6a
.L117f27:
	lea r13, [rip + textures_data_482a60]
	mov eax, 1024
	jmp .L117f4a
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L117f40:
	add r13, 64
	add rax, -64
	je .L117f68
.L117f4a:
	cmp qword ptr [r13 - 32], 0
	jne .L117f58
	cmp dword ptr [r13 - 24], 0
	je .L117f79
.L117f58:
	cmp qword ptr [r13], 0
	jne .L117f40
	cmp dword ptr [r13 + 8], 0
	jne .L117f40
	jmp .L117efd
.L117f68:
	xor eax, eax
.L117f6a:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L117f79:
	add r13, -32
	jmp .L117efd
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size swap_map_sprite_texture, . - swap_map_sprite_texture
.endif

// Puts the original texture pointer back and clears the record.
.ifndef FROM_C_restore_map_sprite_texture
	.section .text.restore_map_sprite_texture,"ax",@progbits
	.globl restore_map_sprite_texture
	.type restore_map_sprite_texture,@function
restore_map_sprite_texture:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rip + textures_data_482a60]
	mov eax, 1024
	jmp .L117fba
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L117fb0:
	add rbx, 64
	add rax, -64
	je .L118007
.L117fba:
	cmp qword ptr [rbx - 32], rdi
	jne .L117fc5
	cmp dword ptr [rbx - 24], esi
	je .L117fd8
.L117fc5:
	cmp qword ptr [rbx], rdi
	jne .L117fb0
	cmp dword ptr [rbx + 8], esi
	jne .L117fb0
	cmp qword ptr [rbx + 24], 0
	jne .L117fe3
	jmp .L118007
.L117fd8:
	add rbx, -32
	cmp qword ptr [rbx + 24], 0
	je .L118007
.L117fe3:
	call find_dictionary_texture_slot
	test rax, rax
	je .L117ffd
	mov rcx, qword ptr [rax]
	cmp rcx, qword ptr [rbx + 24]
	jne .L117ffd
	mov rcx, qword ptr [rbx + 16]
	mov qword ptr [rax], rcx
.L117ffd:
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 16], xmm0
	movups xmmword ptr [rbx], xmm0
.L118007:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x90
	.size restore_map_sprite_texture, . - restore_map_sprite_texture
.endif

// Reads the address and count of a game list after validating it.
.ifndef FROM_C_get_map_sprite_list
	.section .text.get_map_sprite_list,"ax",@progbits
	.globl get_map_sprite_list
	.type get_map_sprite_list,@function
get_map_sprite_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, qword ptr [rip + textures_data_482218]
	test r15, r15
	je .L118157
	mov ebx, edi
	mov qword ptr [rbp - 64], rdx
	mov qword ptr [rbp - 56], rsi
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r15
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
	lea rcx, [r14 - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .L118159
	mov ecx, r14d
	and ecx, 7
	jne .L118159
	add r15, 8
	lea rdi, [rbp - 48]
	mov edx, 2
	mov rsi, r15
	call memcpy_import
	xor eax, eax
	test ebx, ebx
	je .L118159
	movzx ecx, word ptr [rbp - 48]
	test cx, cx
	je .L118159
	movzx r13d, cx
	xor r15d, r15d
	jmp .L1180c0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1180b0:
	inc r15
	add r14, 16
	cmp r15, r13
	jae .L118157
.L1180c0:
	mov edx, 4
	lea rdi, [rbp - 48]
	mov rsi, r14
	call memcpy_import
	cmp dword ptr [rbp - 48], ebx
	jne .L1180b0
	lea rsi, [r14 + 8]
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	lea rax, [r12 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L1180b0
	mov eax, r12d
	and eax, 7
	jne .L1180b0
	lea rsi, [r12 + 8]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 56]
	mov qword ptr [rbx], rax
	add r12, 64
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, r12
	call memcpy_import
	mov ecx, dword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax], ecx
	cmp qword ptr [rbx], 0
	setne dl
	test ecx, ecx
	setne al
	and al, dl
	jmp .L118159
.L118157:
	xor eax, eax
.L118159:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_map_sprite_list, . - get_map_sprite_list
.endif

// Searches the game's sprite list for one of two hashes.
.ifndef FROM_C_is_map_sprite_known
	.section .text.is_map_sprite_known,"ax",@progbits
	.globl is_map_sprite_known
	.type is_map_sprite_known,@function
is_map_sprite_known:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r15d, ecx
	mov r12, rdx
	mov dword ptr [rbp - 56], esi
	mov rbx, qword ptr [rip + textures_data_482218]
	test rbx, rbx
	mov dword ptr [rbp - 52], edi
	je .L1181d0
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
	lea rsi, [rbx + 8]
	lea rdi, [rbp - 48]
	mov edx, 2
	call memcpy_import
	mov edi, dword ptr [rbp - 52]
	movzx edx, word ptr [rbp - 48]
	test edi, edi
	jne .L1181dd
	jmp .L1184a1
.L1181d0:
	xor r14d, r14d
	xor edx, edx
	test edi, edi
	je .L1184a1
.L1181dd:
	lea ecx, [rdx - 2]
	xor eax, eax
	cmp ecx, 8190
	ja .L1184a3
	movabs rsi, 140737488289792
	lea rcx, [r14 - 65536]
	cmp rcx, rsi
	jae .L1184a3
	mov qword ptr [rbp - 112], r12
	mov dword ptr [rbp - 92], r15d
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 104], rbx
	mov qword ptr [rbp - 80], r14
	mov ecx, r14d
	and ecx, 7
	jne .L1184a3
	mov esi, 16
	mov rdi, qword ptr [rbp - 104]
	call qword ptr [rip + textures_data_482228]
	test al, al
	je .L1184a1
	lea rdi, [rbp - 48]
	mov edx, 4
	mov r14, qword ptr [rbp - 80]
	mov rsi, r14
	call memcpy_import
	mov ebx, dword ptr [rbp - 48]
	mov al, 1
	mov ecx, dword ptr [rbp - 52]
	cmp ebx, ecx
	je .L1184a3
	mov r15d, dword ptr [rbp - 72]
	cmp ebx, dword ptr [rbp - 56]
	jne .L118288
	lea rsi, [r14 + 8]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov ecx, dword ptr [rbp - 52]
	mov rax, qword ptr [rbp - 48]
	jmp .L11828a
.L118288:
	xor eax, eax
.L11828a:
	mov qword ptr [rbp - 64], rax
	xor r13d, r13d
	cmp ebx, ecx
	setb r13b
	dec r15
	jmp .L1182b3
	.byte 0x0f,0x1f,0x40,0x00
.L1182a0:
	cmp r15d, edx
	adc r13d, 0
	mov r14, rbx
	mov r15, qword ptr [rbp - 88]
	dec r15
	je .L118332
.L1182b3:
	mov qword ptr [rbp - 88], r15
	mov r12, r13
	lea rbx, [r14 + 16]
	mov edx, 4
	lea r13, [rbp - 48]
	mov rdi, r13
	mov rsi, rbx
	call memcpy_import
	mov r15d, dword ptr [rbp - 48]
	mov edx, 4
	mov rdi, r13
	mov rsi, r14
	call memcpy_import
	mov edx, dword ptr [rbp - 52]
	mov ecx, dword ptr [rbp - 48]
	cmp r15d, ecx
	seta al
	cmp r15d, edx
	je .L1184a3
	cmp r15d, ecx
	jbe .L1184a3
	mov r13, r12
	cmp r15d, dword ptr [rbp - 56]
	jne .L1182a0
	add r14, 24
	mov edx, 8
	lea rdi, [rbp - 48]
	mov rsi, r14
	call memcpy_import
	mov edx, dword ptr [rbp - 52]
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rax
	jmp .L1182a0
.L118332:
	mov rsi, qword ptr [rbp - 64]
	lea rcx, [rsi - 65536]
	xor eax, eax
	movabs rdx, 140737488289792
	cmp rcx, rdx
	jae .L1184a3
	mov ecx, esi
	and ecx, 7
	jne .L1184a3
	mov rbx, qword ptr [rbp - 64]
	lea rsi, [rbx + 64]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	cmp dword ptr [rbp - 48], eax
	jne .L1184a1
	mov edi, 112
	call qword ptr [rip + textures_block_482220]
	test rax, rax
	je .L1184a1
	mov r14, rax
	mov edx, 112
	mov rdi, rax
	mov rsi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 112]
	mov qword ptr [rbp - 48], rax
	lea rdi, [r14 + 8]
	lea rsi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov ebx, dword ptr [rbp - 92]
	mov dword ptr [rbp - 48], ebx
	lea rdi, [r14 + 64]
	lea rsi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov dword ptr [rbp - 48], ebx
	mov rdi, r14
	add rdi, 92
	lea rsi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r12, qword ptr [rbp - 72]
	lea ebx, [r12 + 1]
	mov edi, ebx
	shl edi, 4
	call qword ptr [rip + textures_block_482220]
	test rax, rax
	je .L1184a1
	mov r15d, r13d
	shl r15, 4
	mov rdi, rax
	mov rsi, qword ptr [rbp - 80]
	mov rdx, r15
	mov r12, rax
	call memcpy_import
	mov dword ptr [rbp - 88], ebx
	lea rbx, [r12 + r15]
	mov edx, 16
	mov rdi, rbx
	xor esi, esi
	call memset
	mov eax, dword ptr [rbp - 52]
	mov dword ptr [rbp - 48], eax
	lea rsi, [rbp - 48]
	mov edx, 4
	mov rdi, rbx
	call memcpy_import
	mov qword ptr [rbp - 48], r14
	lea rdi, [r12 + r15]
	add rdi, 8
	lea rsi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	lea edi, [r13 + 1]
	shl rdi, 4
	add rdi, r12
	add r15, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 72]
	sub edx, r13d
	shl rdx, 4
	mov rsi, r15
	call memcpy_import
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rax], r12
	mov ecx, dword ptr [rbp - 88]
	mov word ptr [rax + 8], cx
	mov al, 1
	jmp .L1184a3
.L1184a1:
	xor eax, eax
.L1184a3:
	add rsp, 72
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
	.size is_map_sprite_known, . - is_map_sprite_known
.endif

// Returns the stored game texture lookup function.
.ifndef FROM_C_get_texture_lookup_function
	.section .text.get_texture_lookup_function,"ax",@progbits
	.globl get_texture_lookup_function
	.type get_texture_lookup_function,@function
get_texture_lookup_function:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + long_484710]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_texture_lookup_function, . - get_texture_lookup_function
.endif

// Unsure: returns the address of a constant table used for pictures.
.ifndef FROM_C_get_first_picture_name_table
	.section .text.get_first_picture_name_table,"ax",@progbits
	.globl get_first_picture_name_table
	.type get_first_picture_name_table,@function
get_first_picture_name_table:
	lea rcx, [rip + pointer_1bd4d0]
	movabs rax, GAME_FFEF7810
	add rax, rcx
	ret
	.size get_first_picture_name_table, . - get_first_picture_name_table
.endif

// Unsure: returns the address of another constant table used for pictures.
.ifndef FROM_C_get_second_picture_name_table
	.section .text.get_second_picture_name_table,"ax",@progbits
	.globl get_second_picture_name_table
	.type get_second_picture_name_table,@function
get_second_picture_name_table:
	lea rcx, [rip + pointer_1bd4d0]
	movabs rax, GAME_FFEF8380
	add rax, rcx
	ret
	.size get_second_picture_name_table, . - get_second_picture_name_table
.endif

// Searches a small table by name and returns its entry.
.ifndef FROM_C_find_picture_entry_by_name
	.section .text.find_picture_entry_by_name,"ax",@progbits
	.globl find_picture_entry_by_name
	.type find_picture_entry_by_name,@function
find_picture_entry_by_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	lea rax, [rip + pointer_1bd4d0]
	movabs r12, GAME_FFF0AC30
	mov r14, rdi
	mov r15d, 8
	xor ebx, ebx
	add r12, rax
.L121f1a:
	mov rdi, qword ptr [r15 + r12 - 8]
	mov rsi, r14
	call strcmp
	test eax, eax
	je .L121f3a
	add r15, 16
	cmp r15, 200
	jne .L121f1a
	jmp .L121f3e
.L121f3a:
	mov rbx, qword ptr [r15 + r12]
.L121f3e:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_picture_entry_by_name, . - find_picture_entry_by_name
.endif

// Returns a constant table and its count of 1396.
.ifndef FROM_C_get_picture_list_with_count
	.section .text.get_picture_list_with_count,"ax",@progbits
	.globl get_picture_list_with_count
	.type get_picture_list_with_count,@function
get_picture_list_with_count:
	lea rcx, [rip + pointer_1bd4d0]
	movabs rax, GAME_FFF06DD0
	mov dword ptr [rdi], 1396
	add rax, rcx
	ret
	.size get_picture_list_with_count, . - get_picture_list_with_count
.endif

// Binary searches 153 numeric keys and returns the matching entry.
.ifndef FROM_C_find_picture_by_hash
	.section .text.find_picture_by_hash,"ax",@progbits
	.globl find_picture_by_hash
	.type find_picture_by_hash,@function
find_picture_by_hash:
	lea rax, [rip + pointer_1bd4d0]
	movabs rdx, GAME_FFF083A0
	mov esi, 153
	xor ecx, ecx
	add rdx, rax
.L121f80:
	lea r9, [rsi + rcx]
	mov r8, rcx
	shr r9
	cmp dword ptr [rdx + 4*r9], edi
	lea rcx, [r9 + 1]
	cmovae rsi, r9
	cmovae rcx, r8
	cmp rcx, rsi
	jb .L121f80
	cmp rcx, 152
	ja .L121fbf
	cmp dword ptr [rdx + 4*rcx], edi
	jne .L121fbf
	movabs rdx, GAME_FFF08610
	add rax, rdx
	mov rax, qword ptr [rax + 8*rcx]
	ret
.L121fbf:
	xor eax, eax
	ret
	.size find_picture_by_hash, . - find_picture_by_hash
.endif

// Binary searches 281 keys and returns the matching entry.
.ifndef FROM_C_find_picture_by_long_key
	.section .text.find_picture_by_long_key,"ax",@progbits
	.globl find_picture_by_long_key
	.type find_picture_by_long_key,@function
find_picture_by_long_key:
	lea rax, [rip + pointer_1bd4d0]
	movabs rdx, GAME_FFF08AE0
	mov esi, 281
	xor ecx, ecx
	add rdx, rax
.L121fdd:
	lea r9, [rsi + rcx]
	mov r8, rcx
	shr r9
	cmp qword ptr [rdx + 8*r9], rdi
	lea rcx, [r9 + 1]
	cmovae rsi, r9
	cmovae rcx, r8
	cmp rcx, rsi
	jb .L121fdd
	cmp rcx, 280
	ja .L12201d
	cmp qword ptr [rdx + 8*rcx], rdi
	jne .L12201d
	movabs rdx, GAME_FFF093B0
	add rax, rdx
	mov rax, qword ptr [rax + 8*rcx]
	ret
.L12201d:
	xor eax, eax
	ret
	.size find_picture_by_long_key, . - find_picture_by_long_key
.endif
