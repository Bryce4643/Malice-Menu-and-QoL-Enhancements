// The exact code of loader/page_draw.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Lays out a plain text document as a page.
.ifndef FROM_C_layout_plain_text
	.section .text.layout_plain_text,"ax",@progbits
	.globl layout_plain_text
	.type layout_plain_text,@function
layout_plain_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	lea r15, [rip + plain_layout_state]
	mov rbx, rsi
	mov r14, rdi
	mov edx, 12384
	xor esi, esi
	mov rdi, r15
	call qword ptr [rip + memset_ptr]
	lea rdi, [rip + web_page_address_text]
	lea rdx, [rip + aS]
	lea rcx, [rip + web_final_url]
	mov esi, 1024
	xor eax, eax
	mov dword ptr [rip + is_web_page_truncated], 0
	mov dword ptr [rip + web_page_text_length], 0
	mov dword ptr [rip + web_page_line_count], 0
	mov dword ptr [rip + web_page_link_count], 0
	mov qword ptr [rip + web_page_item_count], 0
	mov byte ptr [rip + web_page_title], 0
	lea r12, [rip + web_page_output]
	mov byte ptr [rip + web_page_output], 0
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	mov qword ptr [rip + plain_layout_state], r12
	mov qword ptr [rip + page_draw_long_40aa0c4], 65535
	mov qword ptr [rip + page_draw_long_40aa0bc], 65535
	mov dword ptr [rip + page_draw_int_40aa0f0], 1
	call html_add_text
	cmp dword ptr [rip + page_draw_int_40aa0cc], 0
	je .L47672
	lea rdi, [rip + plain_layout_state]
	lea rsi, [rip + data_b05470]
	call html_apply_text_style
	cmp dword ptr [rip + page_draw_int_40aa0d8], 0
	jne .L4765e
	mov rax, qword ptr [rip + plain_layout_state]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .L47648
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + page_draw_int_40aa0d8], 1
	jmp .L4765e
.L47648:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L4765e:
	mov dword ptr [rip + page_draw_int_40aa0cc], 0
	mov dword ptr [rip + page_draw_int_40aa0d4], 0
.L47672:
	mov dword ptr [rip + page_draw_int_40aa0d0], 0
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
	.size layout_plain_text, . - layout_plain_text
.endif

// Packs the laid out page into the block sent to the menu.
.ifndef FROM_C_pack_page_document
	.section .text.pack_page_document,"ax",@progbits
	.globl pack_page_document
	.type pack_page_document,@function
pack_page_document:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 488
	mov r8d, dword ptr [rip + web_page_link_count]
	movsxd rax, dword ptr [rip + web_page_line_count]
	mov qword ptr [rbp - 112], rcx
	mov ecx, 600
	mov dword ptr [rbp - 128], esi
	mov dword ptr [rbp - 124], edi
	mov dword ptr [rbp - 44], edx
	cmp r8d, 600
	mov dword ptr [rbp - 80], r8d
	cmovl ecx, r8d
	mov qword ptr [rbp - 104], rcx
	test rax, rax
	jle .L4941c
	shl rax, 2
	xor r9d, r9d
	lea rcx, [rip + web_page_palette]
	xor edx, edx
	xor esi, esi
	.byte 0x66,0x90
.L493f0:
	xor edi, edi
	cmp dword ptr [rdx + rcx], 1
	mov r8d, 4294967295
	cmove r8d, esi
	sete dil
	mov dword ptr [rbp + rdx - 272], r8d
	add esi, edi
	add r9d, edi
	add rdx, 4
	cmp rax, rdx
	jne .L493f0
	jmp .L4941f
.L4941c:
	xor r9d, r9d
.L4941f:
	mov r13, qword ptr [rip + strlen_ptr]
	lea r15, [rip + web_final_url]
	mov qword ptr [rbp - 136], r9
	mov rdi, r15
	call r13
	mov rbx, qword ptr [rip + memcpy_ptr]
	lea r12, [rip + packed_page_strings]
	lea rdx, [rax + 1]
	mov rsi, r15
	mov r14, rax
	mov rdi, r12
	call rbx
	lea eax, [r14 + 1]
	lea r15, [rax + r12]
	lea r12, [rip + web_page_title]
	mov qword ptr [rbp - 152], rax
	mov rdi, r12
	call r13
	lea rdx, [rax + 1]
	mov rdi, r15
	mov rsi, r12
	mov r13, rax
	call rbx
	cmp dword ptr [rbp - 80], 0
	lea r10d, [r14 + r13 + 2]
	je .L49502
	mov ebx, dword ptr [rbp - 104]
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L494a0:
	lea rcx, [rip + web_page_output]
	mov r15d, r10d
	mov qword ptr [rbp - 80], r10
	mov eax, dword ptr [r13 + rcx + 360456]
	lea r14, [rax + rcx + 196612]
	lea rax, [rip + page_draw_data_411dc70]
	lea rcx, [rip + packed_page_strings]
	mov rdi, r14
	mov dword ptr [r13 + rax], r10d
	add r15, rcx
	call qword ptr [rip + strlen_ptr]
	lea rdx, [rax + 1]
	mov rdi, r15
	mov rsi, r14
	mov r12, rax
	call qword ptr [rip + memcpy_ptr]
	mov r10, qword ptr [rbp - 80]
	add r13, 4
	dec rbx
	lea r10d, [r10 + r12 + 1]
	jne .L494a0
.L49502:
	mov rdx, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 104]
	mov r12, qword ptr [rip + strlen_ptr]
	xor edi, edi
	lea r11, [rip + packed_page_strings]
	lea eax, [8*rdx]
	lea eax, [rax + 4*rcx + 88]
	test edx, edx
	je .L4953e
	mov r14d, dword ptr [rbp - 44]
	mov ecx, edx
	cmp edx, 9
	jae .L49547
	xor edx, edx
	jmp .L49901
.L4953e:
	mov r14d, dword ptr [rbp - 44]
	jmp .L4992d
.L49547:
	cmp edx, 33
	jae .L49555
	xor edx, edx
	xor edi, edi
	jmp .L49801
.L49555:
	vmovdqa xmm1, xmmword ptr [rip + page_draw_block_ab8f90]
	vmovdqa xmm2, xmmword ptr [rip + page_draw_block_ab65b0]
	mov edx, ecx
	mov esi, 32
	lea r8, [rip + web_page_image_sizes]
	vpxor xmm3, xmm3, xmm3
	vpxor xmm4, xmm4, xmm4
	vpxor xmm5, xmm5, xmm5
	vpxor xmm6, xmm6, xmm6
	and edx, 31
	cmovne rsi, rdx
	mov rdx, rcx
	xor edi, edi
	sub rdx, rsi
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L495a0:
	vmovdqu ymm8, ymmword ptr [r8 + 8*rdi + 32]
	vpxor xmm0, xmm0, xmm0
	vpblendw ymm7, ymm8, ymm0, 238
	vpshufb xmm8, xmm8, xmm1
	vextracti128 xmm9, ymm7, 1
	vpackusdw xmm7, xmm7, xmm9
	vmovdqu ymm9, ymmword ptr [r8 + 8*rdi]
	vpblendw ymm10, ymm9, ymm0, 238
	vpshufb xmm9, xmm9, xmm2
	vextracti128 xmm11, ymm10, 1
	vpackusdw xmm10, xmm10, xmm11
	vmovdqa xmm11, xmmword ptr [r8 + 8*rdi + 48]
	vpackusdw xmm7, xmm10, xmm7
	vmovdqa xmm10, xmmword ptr [r8 + 8*rdi + 16]
	vmovdqa xmmword ptr [rbp - 80], xmm7
	vpshufb xmm11, xmm11, xmm1
	vpshufb xmm10, xmm10, xmm2
	vpunpckldq xmm8, xmm8, xmm11
	vpunpckldq xmm9, xmm9, xmm10
	vmovdqu ymm10, ymmword ptr [r8 + 8*rdi + 96]
	vpblendd xmm8, xmm9, xmm8, 12
	vpmovzxwd ymm8, xmm8
	vpblendw ymm9, ymm10, ymm0, 238
	vpshufb xmm10, xmm10, xmm1
	vextracti128 xmm11, ymm9, 1
	vpackusdw xmm9, xmm9, xmm11
	vmovdqu ymm11, ymmword ptr [r8 + 8*rdi + 64]
	vpblendw ymm12, ymm11, ymm0, 238
	vpshufb xmm11, xmm11, xmm2
	vextracti128 xmm13, ymm12, 1
	vpackusdw xmm12, xmm12, xmm13
	vmovdqa xmm13, xmmword ptr [r8 + 8*rdi + 112]
	vpackusdw xmm9, xmm12, xmm9
	vmovdqa xmm12, xmmword ptr [r8 + 8*rdi + 80]
	vpmovzxwd ymm9, xmm9
	vpshufb xmm13, xmm13, xmm1
	vpshufb xmm12, xmm12, xmm2
	vpunpckldq xmm10, xmm10, xmm13
	vpunpckldq xmm11, xmm11, xmm12
	vmovdqu ymm12, ymmword ptr [r8 + 8*rdi + 160]
	vpblendd xmm10, xmm11, xmm10, 12
	vpmovzxwd ymm10, xmm10
	vpmulld ymm9, ymm9, ymm10
	vpblendw ymm11, ymm12, ymm0, 238
	vpshufb xmm12, xmm12, xmm1
	vextracti128 xmm13, ymm11, 1
	vpackusdw xmm11, xmm11, xmm13
	vmovdqu ymm13, ymmword ptr [r8 + 8*rdi + 128]
	vpslld ymm9, ymm9, 2
	vpaddd ymm4, ymm9, ymm4
	vpblendw ymm14, ymm13, ymm0, 238
	vpshufb xmm13, xmm13, xmm2
	vextracti128 xmm15, ymm14, 1
	vpackusdw xmm14, xmm14, xmm15
	vmovdqa xmm15, xmmword ptr [r8 + 8*rdi + 176]
	vpackusdw xmm11, xmm14, xmm11
	vmovdqa xmm14, xmmword ptr [r8 + 8*rdi + 144]
	vpmovzxwd ymm10, xmm11
	vpshufb xmm15, xmm15, xmm1
	vpshufb xmm14, xmm14, xmm2
	vpunpckldq xmm12, xmm12, xmm15
	vpunpckldq xmm13, xmm13, xmm14
	vpblendd xmm12, xmm13, xmm12, 12
	vmovdqu ymm13, ymmword ptr [r8 + 8*rdi + 224]
	vpmovzxwd ymm11, xmm12
	vpmulld ymm10, ymm10, ymm11
	vpblendw ymm14, ymm13, ymm0, 238
	vpshufb xmm13, xmm13, xmm1
	vextracti128 xmm15, ymm14, 1
	vpackusdw xmm14, xmm14, xmm15
	vmovdqu ymm15, ymmword ptr [r8 + 8*rdi + 192]
	vpblendw ymm0, ymm15, ymm0, 238
	vextracti128 xmm7, ymm0, 1
	vpackusdw xmm0, xmm0, xmm7
	vmovdqa xmm7, xmmword ptr [r8 + 8*rdi + 240]
	vpackusdw xmm0, xmm0, xmm14
	vpshufb xmm14, xmm15, xmm2
	vpmovzxwd ymm0, xmm0
	vpshufb xmm7, xmm7, xmm1
	vpunpckldq xmm7, xmm13, xmm7
	vmovdqa xmm13, xmmword ptr [r8 + 8*rdi + 208]
	add rdi, 32
	vpshufb xmm13, xmm13, xmm2
	vpunpckldq xmm13, xmm14, xmm13
	vpmovzxwd ymm14, xmmword ptr [rbp - 80]
	vpblendd xmm7, xmm13, xmm7, 12
	vpmovzxwd ymm7, xmm7
	vpmulld ymm0, ymm0, ymm7
	vpmulld ymm8, ymm14, ymm8
	vpslld ymm0, ymm0, 2
	vpaddd ymm6, ymm0, ymm6
	vpslld ymm7, ymm8, 2
	vpslld ymm8, ymm10, 2
	vpaddd ymm3, ymm7, ymm3
	vpaddd ymm5, ymm8, ymm5
	cmp rdx, rdi
	jne .L495a0
	vpaddd ymm0, ymm4, ymm3
	vpaddd ymm0, ymm5, ymm0
	vpaddd ymm0, ymm6, ymm0
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edi, xmm0
	cmp esi, 9
	jb .L49901
.L49801:
	vmovdqa xmm2, xmmword ptr [rip + page_draw_block_ab8f90]
	vmovdqa xmm3, xmmword ptr [rip + page_draw_block_ab65b0]
	mov rsi, rdx
	mov edx, ecx
	mov r8d, 8
	vmovd xmm0, edi
	mov rbx, r10
	lea r9, [rip + web_page_image_sizes]
	vpxor xmm1, xmm1, xmm1
	and edx, 7
	cmovne r8, rdx
	mov rdx, rcx
	sub rdx, r8
	xor r8d, r8d
	mov rdi, rdx
	sub rdi, rsi
	shl rsi, 3
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L49850:
	lea r10, [rsi + 8*r8]
	add r8, 8
	vmovdqu ymm4, ymmword ptr [r9 + r10 + 32]
	vpblendw ymm5, ymm4, ymm1, 238
	vpshufb xmm4, xmm4, xmm2
	vextracti128 xmm6, ymm5, 1
	vpackusdw xmm5, xmm5, xmm6
	vmovdqu ymm6, ymmword ptr [r9 + r10]
	vpblendw ymm7, ymm6, ymm1, 238
	vpshufb xmm6, xmm6, xmm3
	vextracti128 xmm8, ymm7, 1
	vpackusdw xmm7, xmm7, xmm8
	vmovdqu xmm8, xmmword ptr [r9 + r10 + 48]
	vpackusdw xmm5, xmm7, xmm5
	vmovdqu xmm7, xmmword ptr [r9 + r10 + 16]
	vpmovzxwd ymm5, xmm5
	vpshufb xmm8, xmm8, xmm2
	vpshufb xmm7, xmm7, xmm3
	vpunpckldq xmm4, xmm4, xmm8
	vpunpckldq xmm6, xmm6, xmm7
	vpblendd xmm4, xmm6, xmm4, 12
	vpmovzxwd ymm4, xmm4
	vpmulld ymm4, ymm5, ymm4
	vpslld ymm4, ymm4, 2
	vpaddd ymm0, ymm4, ymm0
	cmp rdi, r8
	jne .L49850
	vextracti128 xmm1, ymm0, 1
	mov r10, rbx
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edi, xmm0
.L49901:
	lea rsi, [rip + web_page_image_sizes]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L49910:
	movzx r8d, word ptr [rsi + 8*rdx]
	movzx r9d, word ptr [rsi + 8*rdx + 2]
	inc rdx
	imul r9d, r8d
	lea edi, [rdi + 4*r9]
	cmp rcx, rdx
	jne .L49910
	mov edi, edi
.L4992d:
	mov rcx, qword ptr [rbp - 104]
	mov eax, eax
	lea rbx, [rip + web_page_output]
	xor r13d, r13d
	mov dword ptr [rbp - 44], 0
	lea rax, [rax + rdi + 17]
	mov qword ptr [rbp - 168], rax
	mov eax, r14d
	mov qword ptr [rbp - 160], rax
	lea ecx, [4*rcx]
	mov qword ptr [rbp - 144], rcx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L49970:
	cmp dword ptr [rbp - 44], 0
	jne .L49f6c
	movzx r14d, byte ptr [rbx]
	test r14b, r14b
	je .L49f6c
	mov rdi, rbx
	mov esi, 10
	mov qword ptr [rbp - 56], r13
	mov r13, r10
	vzeroupper
	call qword ptr [rip + strchr_ptr]
	mov qword ptr [rbp - 88], rax
	test rax, rax
	je .L499b0
	sub rax, rbx
	jmp .L499b6
	nop dword ptr [rax]
.L499b0:
	mov rdi, rbx
	call r12
.L499b6:
	movzx r14d, r14b
	add rax, rbx
	cmp r14d, 123
	jne .L49a90
	cmp byte ptr [rbx + 1], 112
	jne .L49b10
	cmp byte ptr [rbx + 2], 58
	jne .L49b10
	add rbx, 3
	mov rdi, rbx
	call qword ptr [rip + atoi_ptr]
	mov dword ptr [rbp - 44], 0
	test eax, eax
	js .L49edf
	mov r12, qword ptr [rip + strlen_ptr]
	lea r11, [rip + packed_page_strings]
	mov r10, r13
	lea rsi, [rip + web_page_output]
	cmp eax, dword ptr [rip + web_page_line_count]
	jge .L49f06
	mov ecx, eax
	mov eax, dword ptr [rbp + 4*rcx - 272]
	test eax, eax
	js .L49ef9
	mov r13, qword ptr [rbp - 56]
	mov ecx, dword ptr [rsi + 4*rcx + 368652]
	xor edi, edi
	mov dword ptr [rbp - 44], 0
	mov edx, r13d
	inc r13d
	lea esi, [rcx + 1]
	shl rdx, 4
	cmp ecx, dword ptr [rbp - 104]
	cmovge esi, edi
	test ecx, ecx
	lea rcx, [rip + packed_page_buffer]
	cmovs esi, edi
	movabs rdi, -4294967296
	mov dword ptr [rdx + rcx], eax
	mov qword ptr [rdx + rcx + 4], rdi
	mov word ptr [rdx + rcx + 12], si
	mov word ptr [rdx + rcx + 14], 11
	jmp .L49bfd
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L49a90:
	mov edx, 4
	mov rdi, rbx
	lea rsi, [rip + page_draw_text_a8e2b6]
	mov r15, rax
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .L49b50
	mov al, 1
	lea r11, [rip + packed_page_strings]
	mov r10, r13
	mov dword ptr [rbp - 80], eax
	lea eax, [r14 - 35]
	cmp eax, 27
	ja .L49b77
	lea rcx, [rip + jpt_49AE1]
	mov r13, qword ptr [rbp - 56]
	mov r8, r15
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	cmp byte ptr [rbx + 1], 35
	jne .L49bd4
	cmp byte ptr [rbx + 2], 32
	jne .L49bd4
	add rbx, 3
	mov al, 3
	jmp .L49be4
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L49b10:
	mov edx, 4
	mov rdi, rbx
	lea rsi, [rip + page_draw_text_a8e2b6]
	mov r15, rax
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .L49b50
	mov r10, r13
	mov r13, qword ptr [rbp - 56]
	mov al, 1
	lea r11, [rip + packed_page_strings]
	mov r8, r15
	mov dword ptr [rbp - 80], eax
.L49b42:
	xor eax, eax
.L49b44:
	add rbx, rax
	jmp .L49be7
	.byte 0x0f,0x1f,0x40,0x00
.L49b50:
	mov r10, r13
	mov r13, qword ptr [rbp - 56]
	mov al, 4
	add rbx, 4
	mov r14b, 1
	lea r11, [rip + packed_page_strings]
	mov r8, r15
.L49b6a:
	mov dword ptr [rbp - 80], eax
	cmp rbx, r8
	ja .L49bef
	jmp .L49c20
.L49b77:
	mov r13, qword ptr [rbp - 56]
	mov eax, 0
	mov r8, r15
	cmp r14d, 96
	jne .L49b44
	xor eax, eax
	cmp byte ptr [rbx + 1], 32
	mov edx, 1
	mov ecx, 7
	sete al
	cmove edx, ecx
	add eax, eax
	mov dword ptr [rbp - 80], edx
	jmp .L49b44
	cmp byte ptr [rbx + 1], 32
	jne .L49b42
	add rbx, 2
	mov al, 5
	jmp .L49be4
	cmp byte ptr [rbx + 1], 32
	jne .L49b42
	add rbx, 2
	mov al, 8
	jmp .L49be4
	cmp byte ptr [rbx + 1], 32
	jne .L49b42
	add rbx, 2
	mov al, 6
	jmp .L49be4
.L49bd4:
	cmp byte ptr [rbx + 1], 32
	jne .L49b42
	add rbx, 2
	mov al, 2
.L49be4:
	mov dword ptr [rbp - 80], eax
.L49be7:
	mov r14b, 1
	cmp rbx, r8
	jbe .L49c20
.L49bef:
	mov dword ptr [rbp - 44], 0
.L49bf6:
	mov r12, qword ptr [rip + strlen_ptr]
.L49bfd:
	mov rax, qword ptr [rbp - 88]
	lea rbx, [rax + 1]
	test rax, rax
	jne .L49970
	jmp .L49f6c
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L49c20:
	mov eax, 4294967295
	mov ecx, r10d
	mov dword ptr [rbp - 60], 0
	mov dword ptr [rbp - 92], 0
	mov dword ptr [rbp - 56], r14d
	mov qword ptr [rbp - 120], rax
	jmp .L49c58
.L49c40:
	mov edx, r10d
	inc r10d
	mov byte ptr [rdx + r11], al
	mov rax, rbx
.L49c4d:
	inc rax
	mov rbx, rax
	cmp rax, r8
	ja .L49bef
.L49c58:
	cmp rbx, r8
	mov edx, r14d
	setae al
	xor dl, 1
	or dl, al
	jne .L49c80
	cmp byte ptr [rbx], 123
	jne .L49c80
	cmp byte ptr [rbx + 1], 123
	jne .L49c94
	cmp byte ptr [rbx + 2], 125
	setne dl
	jmp .L49c82
	.byte 0x0f,0x1f,0x40,0x00
.L49c80:
	xor edx, edx
.L49c82:
	cmp rbx, r8
	sete al
	je .L49c96
	test dl, dl
	je .L49da0
	jmp .L49c96
.L49c94:
	xor eax, eax
.L49c96:
	mov edx, r10d
	sub edx, ecx
	jbe .L49d08
	mov dword ptr [rbp - 44], 1
	cmp r13d, 5999
	ja .L49ec4
	mov edi, r10d
	add rdi, qword ptr [rbp - 168]
	mov esi, r13d
	shl rsi, 4
	add rdi, rsi
	cmp rdi, qword ptr [rbp - 160]
	ja .L49ec4
	lea rdi, [rip + packed_page_buffer]
	inc r13d
	mov dword ptr [rsi + rdi], ecx
	mov rcx, qword ptr [rbp - 120]
	mov dword ptr [rsi + rdi + 4], edx
	mov dword ptr [rsi + rdi + 8], ecx
	mov ecx, dword ptr [rbp - 92]
	mov word ptr [rsi + rdi + 12], cx
	mov ecx, dword ptr [rbp - 80]
	mov dword ptr [rbp - 80], 0
	mov byte ptr [rsi + rdi + 14], cl
	mov ecx, dword ptr [rbp - 60]
	mov byte ptr [rsi + rdi + 15], cl
.L49d08:
	test al, al
	jne .L49ecc
	lea r15, [rbx + 1]
	mov esi, 125
	mov r14, r13
	mov r12, r8
	mov r13, r10
	mov rdi, r15
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L49d83
	mov r8, r12
	mov r10, r13
	cmp rax, r12
	ja .L49d70
	movzx ecx, byte ptr [r15]
	lea r11, [rip + packed_page_strings]
	lea edx, [rcx - 98]
	cmp edx, 10
	ja .L49dd3
	lea rsi, [rip + jpt_49D60]
	movsxd rcx, dword ptr [rsi + 4*rdx]
	add rcx, rsi
	jmp rcx
	mov ecx, dword ptr [rbp - 60]
	or cl, 1
	mov dword ptr [rbp - 60], ecx
	jmp .L49e90
.L49d70:
	mov r13, r14
	mov r14d, dword ptr [rbp - 56]
	mov ecx, r10d
	lea r11, [rip + packed_page_strings]
	jmp .L49da0
.L49d83:
	mov r10, r13
	mov r13, r14
	mov r14d, dword ptr [rbp - 56]
	lea r11, [rip + packed_page_strings]
	mov r8, r12
	mov ecx, r10d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L49da0:
	movzx eax, byte ptr [rbx]
	cmp al, 123
	sete dl
	and dl, r14b
	cmp dl, 1
	jne .L49c40
	cmp byte ptr [rbx + 1], 123
	jne .L49c40
	cmp byte ptr [rbx + 2], 125
	jne .L49c40
	add rbx, 2
	mov al, 123
	jmp .L49c40
.L49dd3:
	cmp ecx, 47
	jne .L49e90
	movzx ecx, byte ptr [rbx + 2]
	mov r13, r14
	add ecx, -98
	cmp ecx, 10
	ja .L49e93
	lea rdx, [rip + jpt_49E01]
	mov r14d, dword ptr [rbp - 56]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	mov ecx, dword ptr [rbp - 60]
	and cl, 126
	mov dword ptr [rbp - 60], ecx
	jmp .L49ebc
	mov ecx, dword ptr [rbp - 60]
	or cl, 2
	mov dword ptr [rbp - 60], ecx
	jmp .L49e90
	add rbx, 3
	mov rdi, rbx
	mov rbx, rax
	call qword ptr [rip + atoi_ptr]
	mov ecx, eax
	cmp ecx, dword ptr [rbp - 104]
	mov edx, 0
	mov r8, r12
	mov r10, r13
	lea r11, [rip + packed_page_strings]
	mov rax, rbx
	lea esi, [rcx + 1]
	cmovge esi, edx
	test ecx, ecx
	cmovs esi, edx
	mov dword ptr [rbp - 92], esi
	jmp .L49e90
	add rbx, 3
	xor esi, esi
	mov edx, 16
	mov rdi, rbx
	mov rbx, rax
	call qword ptr [rip + strtoul_ptr]
	mov qword ptr [rbp - 120], rax
	mov r8, r12
	mov r10, r13
	lea r11, [rip + packed_page_strings]
	mov rax, rbx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L49e90:
	mov r13, r14
.L49e93:
	mov r14d, dword ptr [rbp - 56]
	mov ecx, r10d
	jmp .L49c4d
	mov ecx, dword ptr [rbp - 60]
	and cl, 125
	mov dword ptr [rbp - 60], ecx
	jmp .L49ebc
	mov ecx, 4294967295
	mov qword ptr [rbp - 120], rcx
	jmp .L49ebc
	mov dword ptr [rbp - 92], 0
.L49ebc:
	mov ecx, r10d
	jmp .L49c4d
.L49ec4:
	mov r10d, ecx
	jmp .L49bf6
.L49ecc:
	mov dword ptr [rbp - 44], 0
	lea r11, [rip + packed_page_strings]
	jmp .L49bf6
.L49edf:
	mov r10, r13
	mov r12, qword ptr [rip + strlen_ptr]
	mov r13, qword ptr [rbp - 56]
	lea r11, [rip + packed_page_strings]
	jmp .L49bfd
.L49ef9:
	lea rax, [rip + web_page_palette]
	cmp dword ptr [rax + 4*rcx], 0
	je .L49f0f
.L49f06:
	mov r13, qword ptr [rbp - 56]
	jmp .L49bfd
.L49f0f:
	mov eax, dword ptr [rsi + 4*rcx + 368556]
	cmp byte ptr [rax + rsi + 196612], 0
	je .L49f06
	lea rbx, [rbp - 528]
	lea rcx, [rax + rsi + 196612]
	mov esi, 256
	lea rdx, [rip + aS]
	xor eax, eax
	xor r14d, r14d
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	call r12
	mov r10, r13
	mov r13, qword ptr [rbp - 56]
	lea r8, [rbp + rax - 528]
	mov al, 8
	lea r11, [rip + packed_page_strings]
	jmp .L49b6a
.L49f6c:
	mov r12, qword ptr [rip + web_page_buffer]
	mov eax, r10d
	mov ecx, dword ptr [rbp - 128]
	mov r14, qword ptr [rip + memcpy_ptr]
	mov edx, r13d
	lea rsi, [rip + packed_page_buffer]
	mov qword ptr [rbp - 80], r10
	lea r15d, [r10 + 1]
	mov byte ptr [rax + r11], 0
	movabs rax, 5424235607
	mov dword ptr [r12 + 8], 0
	mov qword ptr [r12], rax
	mov eax, dword ptr [rbp - 124]
	and ecx, 1
	lea rdi, [r12 + 72]
	mov dword ptr [r12 + 12], eax
	mov rax, qword ptr [rbp - 152]
	mov dword ptr [r12 + 16], 0
	mov dword ptr [r12 + 20], eax
	xor eax, eax
	or ecx, dword ptr [rbp - 44]
	mov dword ptr [r12 + 64], 4294967295
	mov qword ptr [r12 + 56], -1
	setne al
	shl rdx, 4
	mov dword ptr [r12 + 68], eax
	mov dword ptr [r12 + 28], 72
	mov dword ptr [r12 + 24], r13d
	vzeroupper
	call r14
	mov rbx, qword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 104]
	shl r13d, 4
	lea rsi, [rip + page_draw_data_411dc70]
	lea edi, [r13 + 72]
	mov dword ptr [r12 + 36], edi
	add rdi, r12
	mov edx, ebx
	mov dword ptr [r12 + 32], eax
	call r14
	xor edx, edx
	cmp qword ptr [rbp - 112], 0
	mov rcx, qword ptr [rbp - 136]
	lea eax, [r13 + rbx + 72]
	mov r8, r14
	lea rsi, [rip + packed_page_strings]
	mov r14d, 0
	mov dword ptr [r12 + 44], eax
	cmove ecx, edx
	mov rdx, r15
	setne r13b
	lea ebx, [rax + 8*rcx]
	mov dword ptr [r12 + 40], ecx
	lea rdi, [rbx + r12]
	mov dword ptr [r12 + 48], ebx
	mov dword ptr [r12 + 52], r15d
	call r8
	mov rax, qword ptr [rbp - 80]
	lea ebx, [rax + rbx + 4]
	mov eax, dword ptr [rip + web_page_line_count]
	and ebx, -4
	test eax, eax
	setne cl
	and cl, r13b
	cmp cl, 1
	jne .L4a124
	xor r13d, r13d
	lea r8, [rip + web_page_palette]
	jmp .L4a0be
	nop
.L4a0b0:
	inc r13
	mov ecx, eax
	add r8, 4
	cmp r13, rcx
	jae .L4a124
.L4a0be:
	cmp dword ptr [r8], 1
	jne .L4a0b0
	mov r15, r14
	lea rsi, [rip + web_page_image_sizes]
	mov edi, ebx
	mov qword ptr [rbp - 80], rbx
	mov eax, r15d
	add rdi, r12
	movzx ecx, word ptr [rsi + 8*rax]
	movzx r14d, word ptr [rsi + 8*rax + 2]
	mov dword ptr [rsi + 8*rax + 4], ebx
	mov rax, qword ptr [rbp - 112]
	mov rbx, r12
	mov r12, r8
	imul r14d, ecx
	mov rsi, qword ptr [rax + 8*r13]
	lea edx, [4*r14]
	call qword ptr [rip + memcpy_ptr]
	mov rcx, qword ptr [rbp - 80]
	mov eax, dword ptr [rip + web_page_line_count]
	inc r15d
	mov r8, r12
	mov r12, rbx
	lea ebx, [rcx + 4*r14]
	mov r14, r15
	jmp .L4a0b0
.L4a124:
	cmp qword ptr [rbp - 112], 0
	je .L4a149
	mov edx, dword ptr [r12 + 40]
	mov edi, dword ptr [r12 + 44]
	lea rsi, [rip + web_page_image_sizes]
	add rdi, r12
	shl rdx, 3
	call qword ptr [rip + memcpy_ptr]
.L4a149:
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [r12 + 8], ebx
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
	int3
	int3
	.size pack_page_document, . - pack_page_document
.endif

// Ends the current line and adds a blank line if asked.
.ifndef FROM_C_html_break_line
	.section .text.html_break_line,"ax",@progbits
	.globl html_break_line
	.type html_break_line,@function
html_break_line:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp dword ptr [rdi + 12324], 0
	mov r14d, esi
	mov rbx, rdi
	je .L4c670
	lea rsi, [rip + data_b05470]
	mov rdi, rbx
	call html_apply_text_style
	cmp dword ptr [rbx + 12336], 0
	jne .L4c65c
	mov rax, qword ptr [rbx]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .L4c646
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rbx + 12336], 1
	jmp .L4c65c
.L4c646:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L4c65c:
	mov dword ptr [rbx + 12324], 0
	mov dword ptr [rbx + 12332], 0
.L4c670:
	test r14d, r14d
	je .L4c6d3
	cmp dword ptr [rbx + 12332], 0
	jne .L4c6d3
	mov rax, qword ptr [rbx]
	mov ecx, dword ptr [rax + 196608]
	test rcx, rcx
	je .L4c6d3
	cmp dword ptr [rbx + 12336], 0
	jne .L4c6c9
	cmp ecx, 196512
	jb .L4c6b3
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rbx + 12336], 1
	jmp .L4c6c9
.L4c6b3:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L4c6c9:
	mov dword ptr [rbx + 12332], 1
.L4c6d3:
	mov dword ptr [rbx + 12328], 0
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
	int3
	.size html_break_line, . - html_break_line
.endif

// Writes style tags into the text when the style changes.
.ifndef FROM_C_html_apply_text_style
	.section .text.html_apply_text_style,"ax",@progbits
	.globl html_apply_text_style
	.type html_apply_text_style,@function
html_apply_text_style:
	movzx eax, word ptr [rdi + 12316]
	movzx ecx, word ptr [rsi]
	mov r8b, 1
	cmp ax, cx
	jne .L4c74f
	mov edx, dword ptr [rdi + 12320]
	cmp edx, dword ptr [rsi + 4]
	jne .L4c74f
	cmp byte ptr [rdi + 12318], 0
	sete dl
	cmp byte ptr [rsi + 2], 0
	setne r9b
	cmp dl, r9b
	je .L4c742
	cmp byte ptr [rdi + 12319], 0
	sete dl
	cmp byte ptr [rsi + 3], 0
	setne r8b
	xor r8b, dl
	jne .L4cabd
	xor r8d, r8d
.L4c742:
	xor edx, edx
	cmp byte ptr [rdi + 12319], 0
	jne .L4c75a
	jmp .L4c7ac
.L4c74f:
	mov dl, 1
	cmp byte ptr [rdi + 12319], 0
	je .L4c7ac
.L4c75a:
	cmp dword ptr [rdi + 12336], 0
	jne .L4c7ac
	mov r9, qword ptr [rdi]
	mov r10d, dword ptr [r9 + 196608]
	cmp r10, 196509
	jb .L4c78d
	mov dword ptr [r9 + 370032], 1
	mov dword ptr [rdi + 12336], 1
	jmp .L4c7ac
.L4c78d:
	mov dword ptr [r9 + r10], 2104045435
	mov r10d, dword ptr [r9 + 196608]
	add r10d, 4
	mov dword ptr [r9 + 196608], r10d
	mov byte ptr [r9 + r10], 0
.L4c7ac:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	test r8b, r8b
	je .L4ca52
	cmp byte ptr [rdi + 12318], 0
	je .L4c7d6
	cmp dword ptr [rdi + 12336], 0
	je .L4c821
.L4c7d6:
	test dl, dl
	je .L4ca19
.L4c7de:
	cmp dword ptr [rdi + 12320], 0
	je .L4c89e
	cmp dword ptr [rdi + 12336], 0
	jne .L4c89e
	mov rdx, qword ptr [rdi]
	mov r8d, dword ptr [rdx + 196608]
	cmp r8, 196509
	jb .L4c87f
	mov dword ptr [rdx + 370032], 1
	mov dword ptr [rdi + 12336], 1
	jmp .L4c89e
.L4c821:
	mov r8, qword ptr [rdi]
	mov r9d, dword ptr [r8 + 196608]
	cmp r9, 196509
	jb .L4c853
	mov dword ptr [r8 + 370032], 1
	mov dword ptr [rdi + 12336], 1
	test dl, dl
	je .L4ca19
	jmp .L4c7de
.L4c853:
	mov dword ptr [r8 + r9], 2103586683
	mov r9d, dword ptr [r8 + 196608]
	add r9d, 4
	mov dword ptr [r8 + 196608], r9d
	mov byte ptr [r8 + r9], 0
	test dl, dl
	jne .L4c7de
	jmp .L4ca19
.L4c87f:
	mov dword ptr [rdx + r8], 2103652219
	mov r8d, dword ptr [rdx + 196608]
	add r8d, 4
	mov dword ptr [rdx + 196608], r8d
	mov byte ptr [rdx + r8], 0
.L4c89e:
	cmp ax, cx
	je .L4c9a0
	cmp word ptr [rdi + 12316], 0
	js .L4c8fc
	cmp dword ptr [rdi + 12336], 0
	jne .L4c8fc
	mov rax, qword ptr [rdi]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196509
	jb .L4c8e2
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rdi + 12336], 1
	jmp .L4c8fc
.L4c8e2:
	mov dword ptr [rax + rcx], 2104242043
	mov ecx, dword ptr [rax + 196608]
	add ecx, 4
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L4c8fc:
	movsx ecx, word ptr [rsi]
	test ecx, ecx
	js .L4c9a0
	lea rbx, [rbp - 64]
	mov r14, rsi
	mov r15, rdi
	lea rdx, [rip + aLD]
	mov esi, 32
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	cmp dword ptr [r15 + 12336], 0
	mov rsi, r14
	mov rdi, r15
	jne .L4c9a0
	mov rbx, qword ptr [rdi]
	mov ecx, dword ptr [rbx + 196608]
	lea rdx, [rax + rcx - 196513]
	cmp rdx, -196610
	ja .L4c971
	mov dword ptr [rbx + 370032], 1
	mov dword ptr [rdi + 12336], 1
	jmp .L4c9a0
.L4c971:
	add rcx, rbx
	lea rsi, [rbp - 64]
	mov rdx, rax
	mov r12, rax
	mov rdi, rcx
	call qword ptr [rip + memcpy_ptr]
	add r12d, dword ptr [rbx + 196608]
	mov rsi, r14
	mov rdi, r15
	mov dword ptr [rbx + 196608], r12d
	mov byte ptr [rbx + r12], 0
.L4c9a0:
	mov ecx, dword ptr [rsi + 4]
	test ecx, ecx
	je .L4ca19
	lea rbx, [rbp - 64]
	mov r14, rsi
	mov r15, rdi
	and ecx, 16777215
	lea rdx, [rip + aC06x]
	mov esi, 32
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	cmp dword ptr [r15 + 12336], 0
	mov rsi, r14
	mov rdi, r15
	jne .L4ca19
	mov rbx, qword ptr [rdi]
	mov ecx, dword ptr [rbx + 196608]
	lea rdx, [rax + rcx - 196513]
	cmp rdx, -196610
	ja .L4cae8
	mov dword ptr [rbx + 370032], 1
	mov dword ptr [rdi + 12336], 1
.L4ca19:
	cmp byte ptr [rsi + 2], 0
	je .L4ca52
.L4ca1f:
	cmp dword ptr [rdi + 12336], 0
	jne .L4ca52
	mov rax, qword ptr [rdi]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196510
	jb .L4cabe
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rdi + 12336], 1
.L4ca52:
	cmp byte ptr [rsi + 3], 0
	je .L4caa7
.L4ca58:
	cmp dword ptr [rdi + 12336], 0
	jne .L4caa7
	mov rax, qword ptr [rdi]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196510
	jb .L4ca89
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rdi + 12336], 1
	jmp .L4caa7
.L4ca89:
	mov byte ptr [rax + rcx + 2], 125
	mov word ptr [rax + rcx], 27003
	mov ecx, dword ptr [rax + 196608]
	add ecx, 3
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L4caa7:
	mov rax, qword ptr [rsi]
	mov qword ptr [rdi + 12316], rax
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L4cabd:
	ret
.L4cabe:
	mov byte ptr [rax + rcx + 2], 125
	mov word ptr [rax + rcx], 25211
	mov ecx, dword ptr [rax + 196608]
	add ecx, 3
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
	cmp byte ptr [rsi + 3], 0
	jne .L4ca58
	jmp .L4caa7
.L4cae8:
	add rcx, rbx
	lea rsi, [rbp - 64]
	mov rdx, rax
	mov r12, rax
	mov rdi, rcx
	call qword ptr [rip + memcpy_ptr]
	add r12d, dword ptr [rbx + 196608]
	mov rsi, r14
	mov rdi, r15
	mov dword ptr [rbx + 196608], r12d
	mov byte ptr [rbx + r12], 0
	cmp byte ptr [rsi + 2], 0
	jne .L4ca1f
	jmp .L4ca52
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size html_apply_text_style, . - html_apply_text_style
.endif

// Appends a string to the page text with an overflow flag.
.ifndef FROM_C_html_append_raw
	.section .text.html_append_raw,"ax",@progbits
	.globl html_append_raw
	.type html_append_raw,@function
html_append_raw:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	mov rdi, rsi
	mov rbx, rsi
	call qword ptr [rip + strlen_ptr]
	cmp dword ptr [r14 + 12336], 0
	jne .L4cbab
	mov r15, qword ptr [r14]
	mov edi, dword ptr [r15 + 196608]
	lea rcx, [rax + rdi - 196513]
	cmp rcx, -196610
	ja .L4cb86
	mov dword ptr [r15 + 370032], 1
	mov dword ptr [r14 + 12336], 1
	jmp .L4cbab
.L4cb86:
	mov rsi, rbx
	add rdi, r15
	mov rdx, rax
	mov rbx, rax
	call qword ptr [rip + memcpy_ptr]
	add ebx, dword ptr [r15 + 196608]
	mov dword ptr [r15 + 196608], ebx
	mov byte ptr [r15 + rbx], 0
.L4cbab:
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
	.size html_append_raw, . - html_append_raw
.endif

// Lays out a plain text document as a page.
.ifndef FROM_C_layout_plain_text_b40f0
	.section .text.layout_plain_text_b40f0,"ax",@progbits
	.globl layout_plain_text_b40f0
	.type layout_plain_text_b40f0,@function
layout_plain_text_b40f0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	lea r15, [rip + plain_layout_state_v1003]
	mov rbx, rsi
	mov r14, rdi
	mov edx, 12384
	xor esi, esi
	mov rdi, r15
	call qword ptr [rip + memset_ptr]
	lea rdi, [rip + web_page_address_text_v1003]
	lea rdx, [rip + aS]
	lea rcx, [rip + web_final_url_v1003]
	mov esi, 1024
	xor eax, eax
	mov dword ptr [rip + is_web_page_truncated_v1003], 0
	mov dword ptr [rip + web_page_text_length_v1003], 0
	mov dword ptr [rip + web_page_line_count_v1003], 0
	mov dword ptr [rip + web_page_link_count_v1003], 0
	mov qword ptr [rip + web_page_item_count_v1003], 0
	mov byte ptr [rip + web_page_title_v1003], 0
	lea r12, [rip + web_page_output_v1003]
	mov byte ptr [rip + web_page_output_v1003], 0
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	mov qword ptr [rip + plain_layout_state_v1003], r12
	mov qword ptr [rip + page_draw_long_4e805e4], 65535
	mov qword ptr [rip + page_draw_long_4e805dc], 65535
	mov dword ptr [rip + page_draw_int_4e80610], 1
	call html_add_text_b8b30
	cmp dword ptr [rip + page_draw_int_4e805ec], 0
	je .Lb4232
	lea rdi, [rip + plain_layout_state_v1003]
	lea rsi, [rip + data_b4b110]
	call html_apply_text_style_b92b0
	cmp dword ptr [rip + page_draw_int_4e805f8], 0
	jne .Lb421e
	mov rax, qword ptr [rip + plain_layout_state_v1003]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .Lb4208
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + page_draw_int_4e805f8], 1
	jmp .Lb421e
.Lb4208:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb421e:
	mov dword ptr [rip + page_draw_int_4e805ec], 0
	mov dword ptr [rip + page_draw_int_4e805f4], 0
.Lb4232:
	mov dword ptr [rip + page_draw_int_4e805f0], 0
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
	.size layout_plain_text_b40f0, . - layout_plain_text_b40f0
.endif

// Packs the laid out page into the block sent to the menu.
.ifndef FROM_C_pack_page_document_b5f50
	.section .text.pack_page_document_b5f50,"ax",@progbits
	.globl pack_page_document_b5f50
	.type pack_page_document_b5f50,@function
pack_page_document_b5f50:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 488
	mov r8d, dword ptr [rip + web_page_link_count_v1003]
	movsxd rax, dword ptr [rip + web_page_line_count_v1003]
	mov qword ptr [rbp - 112], rcx
	mov ecx, 600
	mov dword ptr [rbp - 128], esi
	mov dword ptr [rbp - 124], edi
	mov dword ptr [rbp - 44], edx
	cmp r8d, 600
	mov dword ptr [rbp - 80], r8d
	cmovl ecx, r8d
	mov qword ptr [rbp - 104], rcx
	test rax, rax
	jle .Lb5fdc
	shl rax, 2
	xor r9d, r9d
	lea rcx, [rip + web_page_palette_v1003]
	xor edx, edx
	xor esi, esi
	.byte 0x66,0x90
.Lb5fb0:
	xor edi, edi
	cmp dword ptr [rdx + rcx], 1
	mov r8d, 4294967295
	cmove r8d, esi
	sete dil
	mov dword ptr [rbp + rdx - 272], r8d
	add esi, edi
	add r9d, edi
	add rdx, 4
	cmp rax, rdx
	jne .Lb5fb0
	jmp .Lb5fdf
.Lb5fdc:
	xor r9d, r9d
.Lb5fdf:
	mov r13, qword ptr [rip + strlen_ptr]
	lea r15, [rip + web_final_url_v1003]
	mov qword ptr [rbp - 136], r9
	mov rdi, r15
	call r13
	mov rbx, qword ptr [rip + memcpy_ptr]
	lea r12, [rip + packed_page_strings_v1003]
	lea rdx, [rax + 1]
	mov rsi, r15
	mov r14, rax
	mov rdi, r12
	call rbx
	lea eax, [r14 + 1]
	lea r15, [rax + r12]
	lea r12, [rip + web_page_title_v1003]
	mov qword ptr [rbp - 152], rax
	mov rdi, r12
	call r13
	lea rdx, [rax + 1]
	mov rdi, r15
	mov rsi, r12
	mov r13, rax
	call rbx
	cmp dword ptr [rbp - 80], 0
	lea r10d, [r14 + r13 + 2]
	je .Lb60c2
	mov ebx, dword ptr [rbp - 104]
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb6060:
	lea rcx, [rip + web_page_output_v1003]
	mov r15d, r10d
	mov qword ptr [rbp - 80], r10
	mov eax, dword ptr [r13 + rcx + 360456]
	lea r14, [rax + rcx + 196612]
	lea rax, [rip + page_draw_data_4ef4190]
	lea rcx, [rip + packed_page_strings_v1003]
	mov rdi, r14
	mov dword ptr [r13 + rax], r10d
	add r15, rcx
	call qword ptr [rip + strlen_ptr]
	lea rdx, [rax + 1]
	mov rdi, r15
	mov rsi, r14
	mov r12, rax
	call qword ptr [rip + memcpy_ptr]
	mov r10, qword ptr [rbp - 80]
	add r13, 4
	dec rbx
	lea r10d, [r10 + r12 + 1]
	jne .Lb6060
.Lb60c2:
	mov rdx, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 104]
	mov r12, qword ptr [rip + strlen_ptr]
	xor edi, edi
	lea r11, [rip + packed_page_strings_v1003]
	lea eax, [8*rdx]
	lea eax, [rax + 4*rcx + 88]
	test edx, edx
	je .Lb60fe
	mov r14d, dword ptr [rbp - 44]
	mov ecx, edx
	cmp edx, 9
	jae .Lb6107
	xor edx, edx
	jmp .Lb64c1
.Lb60fe:
	mov r14d, dword ptr [rbp - 44]
	jmp .Lb64ed
.Lb6107:
	cmp edx, 33
	jae .Lb6115
	xor edx, edx
	xor edi, edi
	jmp .Lb63c1
.Lb6115:
	vmovdqa xmm1, xmmword ptr [rip + page_draw_block_ab8f90]
	vmovdqa xmm2, xmmword ptr [rip + page_draw_block_ab65b0]
	mov edx, ecx
	mov esi, 32
	lea r8, [rip + web_page_image_sizes_v1003]
	vpxor xmm3, xmm3, xmm3
	vpxor xmm4, xmm4, xmm4
	vpxor xmm5, xmm5, xmm5
	vpxor xmm6, xmm6, xmm6
	and edx, 31
	cmovne rsi, rdx
	mov rdx, rcx
	xor edi, edi
	sub rdx, rsi
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb6160:
	vmovdqu ymm8, ymmword ptr [r8 + 8*rdi + 32]
	vpxor xmm0, xmm0, xmm0
	vpblendw ymm7, ymm8, ymm0, 238
	vpshufb xmm8, xmm8, xmm1
	vextracti128 xmm9, ymm7, 1
	vpackusdw xmm7, xmm7, xmm9
	vmovdqu ymm9, ymmword ptr [r8 + 8*rdi]
	vpblendw ymm10, ymm9, ymm0, 238
	vpshufb xmm9, xmm9, xmm2
	vextracti128 xmm11, ymm10, 1
	vpackusdw xmm10, xmm10, xmm11
	vmovdqa xmm11, xmmword ptr [r8 + 8*rdi + 48]
	vpackusdw xmm7, xmm10, xmm7
	vmovdqa xmm10, xmmword ptr [r8 + 8*rdi + 16]
	vmovdqa xmmword ptr [rbp - 80], xmm7
	vpshufb xmm11, xmm11, xmm1
	vpshufb xmm10, xmm10, xmm2
	vpunpckldq xmm8, xmm8, xmm11
	vpunpckldq xmm9, xmm9, xmm10
	vmovdqu ymm10, ymmword ptr [r8 + 8*rdi + 96]
	vpblendd xmm8, xmm9, xmm8, 12
	vpmovzxwd ymm8, xmm8
	vpblendw ymm9, ymm10, ymm0, 238
	vpshufb xmm10, xmm10, xmm1
	vextracti128 xmm11, ymm9, 1
	vpackusdw xmm9, xmm9, xmm11
	vmovdqu ymm11, ymmword ptr [r8 + 8*rdi + 64]
	vpblendw ymm12, ymm11, ymm0, 238
	vpshufb xmm11, xmm11, xmm2
	vextracti128 xmm13, ymm12, 1
	vpackusdw xmm12, xmm12, xmm13
	vmovdqa xmm13, xmmword ptr [r8 + 8*rdi + 112]
	vpackusdw xmm9, xmm12, xmm9
	vmovdqa xmm12, xmmword ptr [r8 + 8*rdi + 80]
	vpmovzxwd ymm9, xmm9
	vpshufb xmm13, xmm13, xmm1
	vpshufb xmm12, xmm12, xmm2
	vpunpckldq xmm10, xmm10, xmm13
	vpunpckldq xmm11, xmm11, xmm12
	vmovdqu ymm12, ymmword ptr [r8 + 8*rdi + 160]
	vpblendd xmm10, xmm11, xmm10, 12
	vpmovzxwd ymm10, xmm10
	vpmulld ymm9, ymm9, ymm10
	vpblendw ymm11, ymm12, ymm0, 238
	vpshufb xmm12, xmm12, xmm1
	vextracti128 xmm13, ymm11, 1
	vpackusdw xmm11, xmm11, xmm13
	vmovdqu ymm13, ymmword ptr [r8 + 8*rdi + 128]
	vpslld ymm9, ymm9, 2
	vpaddd ymm4, ymm9, ymm4
	vpblendw ymm14, ymm13, ymm0, 238
	vpshufb xmm13, xmm13, xmm2
	vextracti128 xmm15, ymm14, 1
	vpackusdw xmm14, xmm14, xmm15
	vmovdqa xmm15, xmmword ptr [r8 + 8*rdi + 176]
	vpackusdw xmm11, xmm14, xmm11
	vmovdqa xmm14, xmmword ptr [r8 + 8*rdi + 144]
	vpmovzxwd ymm10, xmm11
	vpshufb xmm15, xmm15, xmm1
	vpshufb xmm14, xmm14, xmm2
	vpunpckldq xmm12, xmm12, xmm15
	vpunpckldq xmm13, xmm13, xmm14
	vpblendd xmm12, xmm13, xmm12, 12
	vmovdqu ymm13, ymmword ptr [r8 + 8*rdi + 224]
	vpmovzxwd ymm11, xmm12
	vpmulld ymm10, ymm10, ymm11
	vpblendw ymm14, ymm13, ymm0, 238
	vpshufb xmm13, xmm13, xmm1
	vextracti128 xmm15, ymm14, 1
	vpackusdw xmm14, xmm14, xmm15
	vmovdqu ymm15, ymmword ptr [r8 + 8*rdi + 192]
	vpblendw ymm0, ymm15, ymm0, 238
	vextracti128 xmm7, ymm0, 1
	vpackusdw xmm0, xmm0, xmm7
	vmovdqa xmm7, xmmword ptr [r8 + 8*rdi + 240]
	vpackusdw xmm0, xmm0, xmm14
	vpshufb xmm14, xmm15, xmm2
	vpmovzxwd ymm0, xmm0
	vpshufb xmm7, xmm7, xmm1
	vpunpckldq xmm7, xmm13, xmm7
	vmovdqa xmm13, xmmword ptr [r8 + 8*rdi + 208]
	add rdi, 32
	vpshufb xmm13, xmm13, xmm2
	vpunpckldq xmm13, xmm14, xmm13
	vpmovzxwd ymm14, xmmword ptr [rbp - 80]
	vpblendd xmm7, xmm13, xmm7, 12
	vpmovzxwd ymm7, xmm7
	vpmulld ymm0, ymm0, ymm7
	vpmulld ymm8, ymm14, ymm8
	vpslld ymm0, ymm0, 2
	vpaddd ymm6, ymm0, ymm6
	vpslld ymm7, ymm8, 2
	vpslld ymm8, ymm10, 2
	vpaddd ymm3, ymm7, ymm3
	vpaddd ymm5, ymm8, ymm5
	cmp rdx, rdi
	jne .Lb6160
	vpaddd ymm0, ymm4, ymm3
	vpaddd ymm0, ymm5, ymm0
	vpaddd ymm0, ymm6, ymm0
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edi, xmm0
	cmp esi, 9
	jb .Lb64c1
.Lb63c1:
	vmovdqa xmm2, xmmword ptr [rip + page_draw_block_ab8f90]
	vmovdqa xmm3, xmmword ptr [rip + page_draw_block_ab65b0]
	mov rsi, rdx
	mov edx, ecx
	mov r8d, 8
	vmovd xmm0, edi
	mov rbx, r10
	lea r9, [rip + web_page_image_sizes_v1003]
	vpxor xmm1, xmm1, xmm1
	and edx, 7
	cmovne r8, rdx
	mov rdx, rcx
	sub rdx, r8
	xor r8d, r8d
	mov rdi, rdx
	sub rdi, rsi
	shl rsi, 3
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb6410:
	lea r10, [rsi + 8*r8]
	add r8, 8
	vmovdqu ymm4, ymmword ptr [r9 + r10 + 32]
	vpblendw ymm5, ymm4, ymm1, 238
	vpshufb xmm4, xmm4, xmm2
	vextracti128 xmm6, ymm5, 1
	vpackusdw xmm5, xmm5, xmm6
	vmovdqu ymm6, ymmword ptr [r9 + r10]
	vpblendw ymm7, ymm6, ymm1, 238
	vpshufb xmm6, xmm6, xmm3
	vextracti128 xmm8, ymm7, 1
	vpackusdw xmm7, xmm7, xmm8
	vmovdqu xmm8, xmmword ptr [r9 + r10 + 48]
	vpackusdw xmm5, xmm7, xmm5
	vmovdqu xmm7, xmmword ptr [r9 + r10 + 16]
	vpmovzxwd ymm5, xmm5
	vpshufb xmm8, xmm8, xmm2
	vpshufb xmm7, xmm7, xmm3
	vpunpckldq xmm4, xmm4, xmm8
	vpunpckldq xmm6, xmm6, xmm7
	vpblendd xmm4, xmm6, xmm4, 12
	vpmovzxwd ymm4, xmm4
	vpmulld ymm4, ymm5, ymm4
	vpslld ymm4, ymm4, 2
	vpaddd ymm0, ymm4, ymm0
	cmp rdi, r8
	jne .Lb6410
	vextracti128 xmm1, ymm0, 1
	mov r10, rbx
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edi, xmm0
.Lb64c1:
	lea rsi, [rip + web_page_image_sizes_v1003]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb64d0:
	movzx r8d, word ptr [rsi + 8*rdx]
	movzx r9d, word ptr [rsi + 8*rdx + 2]
	inc rdx
	imul r9d, r8d
	lea edi, [rdi + 4*r9]
	cmp rcx, rdx
	jne .Lb64d0
	mov edi, edi
.Lb64ed:
	mov rcx, qword ptr [rbp - 104]
	mov eax, eax
	lea rbx, [rip + web_page_output_v1003]
	xor r13d, r13d
	mov dword ptr [rbp - 44], 0
	lea rax, [rax + rdi + 17]
	mov qword ptr [rbp - 168], rax
	mov eax, r14d
	mov qword ptr [rbp - 160], rax
	lea ecx, [4*rcx]
	mov qword ptr [rbp - 144], rcx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb6530:
	cmp dword ptr [rbp - 44], 0
	jne .Lb6b2c
	movzx r14d, byte ptr [rbx]
	test r14b, r14b
	je .Lb6b2c
	mov rdi, rbx
	mov esi, 10
	mov qword ptr [rbp - 56], r13
	mov r13, r10
	vzeroupper
	call qword ptr [rip + strchr_ptr]
	mov qword ptr [rbp - 88], rax
	test rax, rax
	je .Lb6570
	sub rax, rbx
	jmp .Lb6576
	nop dword ptr [rax]
.Lb6570:
	mov rdi, rbx
	call r12
.Lb6576:
	movzx r14d, r14b
	add rax, rbx
	cmp r14d, 123
	jne .Lb6650
	cmp byte ptr [rbx + 1], 112
	jne .Lb66d0
	cmp byte ptr [rbx + 2], 58
	jne .Lb66d0
	add rbx, 3
	mov rdi, rbx
	call qword ptr [rip + atoi_ptr]
	mov dword ptr [rbp - 44], 0
	test eax, eax
	js .Lb6a9f
	mov r12, qword ptr [rip + strlen_ptr]
	lea r11, [rip + packed_page_strings_v1003]
	mov r10, r13
	lea rsi, [rip + web_page_output_v1003]
	cmp eax, dword ptr [rip + web_page_line_count_v1003]
	jge .Lb6ac6
	mov ecx, eax
	mov eax, dword ptr [rbp + 4*rcx - 272]
	test eax, eax
	js .Lb6ab9
	mov r13, qword ptr [rbp - 56]
	mov ecx, dword ptr [rsi + 4*rcx + 368652]
	xor edi, edi
	mov dword ptr [rbp - 44], 0
	mov edx, r13d
	inc r13d
	lea esi, [rcx + 1]
	shl rdx, 4
	cmp ecx, dword ptr [rbp - 104]
	cmovge esi, edi
	test ecx, ecx
	lea rcx, [rip + packed_page_buffer_v1003]
	cmovs esi, edi
	movabs rdi, -4294967296
	mov dword ptr [rdx + rcx], eax
	mov qword ptr [rdx + rcx + 4], rdi
	mov word ptr [rdx + rcx + 12], si
	mov word ptr [rdx + rcx + 14], 11
	jmp .Lb67bd
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb6650:
	mov edx, 4
	mov rdi, rbx
	lea rsi, [rip + page_draw_text_a8e2b6]
	mov r15, rax
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .Lb6710
	mov al, 1
	lea r11, [rip + packed_page_strings_v1003]
	mov r10, r13
	mov dword ptr [rbp - 80], eax
	lea eax, [r14 - 35]
	cmp eax, 27
	ja .Lb6737
	lea rcx, [rip + jpt_B66A1]
	mov r13, qword ptr [rbp - 56]
	mov r8, r15
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	cmp byte ptr [rbx + 1], 35
	jne .Lb6794
	cmp byte ptr [rbx + 2], 32
	jne .Lb6794
	add rbx, 3
	mov al, 3
	jmp .Lb67a4
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb66d0:
	mov edx, 4
	mov rdi, rbx
	lea rsi, [rip + page_draw_text_a8e2b6]
	mov r15, rax
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .Lb6710
	mov r10, r13
	mov r13, qword ptr [rbp - 56]
	mov al, 1
	lea r11, [rip + packed_page_strings_v1003]
	mov r8, r15
	mov dword ptr [rbp - 80], eax
.Lb6702:
	xor eax, eax
.Lb6704:
	add rbx, rax
	jmp .Lb67a7
	.byte 0x0f,0x1f,0x40,0x00
.Lb6710:
	mov r10, r13
	mov r13, qword ptr [rbp - 56]
	mov al, 4
	add rbx, 4
	mov r14b, 1
	lea r11, [rip + packed_page_strings_v1003]
	mov r8, r15
.Lb672a:
	mov dword ptr [rbp - 80], eax
	cmp rbx, r8
	ja .Lb67af
	jmp .Lb67e0
.Lb6737:
	mov r13, qword ptr [rbp - 56]
	mov eax, 0
	mov r8, r15
	cmp r14d, 96
	jne .Lb6704
	xor eax, eax
	cmp byte ptr [rbx + 1], 32
	mov edx, 1
	mov ecx, 7
	sete al
	cmove edx, ecx
	add eax, eax
	mov dword ptr [rbp - 80], edx
	jmp .Lb6704
	cmp byte ptr [rbx + 1], 32
	jne .Lb6702
	add rbx, 2
	mov al, 5
	jmp .Lb67a4
	cmp byte ptr [rbx + 1], 32
	jne .Lb6702
	add rbx, 2
	mov al, 8
	jmp .Lb67a4
	cmp byte ptr [rbx + 1], 32
	jne .Lb6702
	add rbx, 2
	mov al, 6
	jmp .Lb67a4
.Lb6794:
	cmp byte ptr [rbx + 1], 32
	jne .Lb6702
	add rbx, 2
	mov al, 2
.Lb67a4:
	mov dword ptr [rbp - 80], eax
.Lb67a7:
	mov r14b, 1
	cmp rbx, r8
	jbe .Lb67e0
.Lb67af:
	mov dword ptr [rbp - 44], 0
.Lb67b6:
	mov r12, qword ptr [rip + strlen_ptr]
.Lb67bd:
	mov rax, qword ptr [rbp - 88]
	lea rbx, [rax + 1]
	test rax, rax
	jne .Lb6530
	jmp .Lb6b2c
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb67e0:
	mov eax, 4294967295
	mov ecx, r10d
	mov dword ptr [rbp - 60], 0
	mov dword ptr [rbp - 92], 0
	mov dword ptr [rbp - 56], r14d
	mov qword ptr [rbp - 120], rax
	jmp .Lb6818
.Lb6800:
	mov edx, r10d
	inc r10d
	mov byte ptr [rdx + r11], al
	mov rax, rbx
.Lb680d:
	inc rax
	mov rbx, rax
	cmp rax, r8
	ja .Lb67af
.Lb6818:
	cmp rbx, r8
	mov edx, r14d
	setae al
	xor dl, 1
	or dl, al
	jne .Lb6840
	cmp byte ptr [rbx], 123
	jne .Lb6840
	cmp byte ptr [rbx + 1], 123
	jne .Lb6854
	cmp byte ptr [rbx + 2], 125
	setne dl
	jmp .Lb6842
	.byte 0x0f,0x1f,0x40,0x00
.Lb6840:
	xor edx, edx
.Lb6842:
	cmp rbx, r8
	sete al
	je .Lb6856
	test dl, dl
	je .Lb6960
	jmp .Lb6856
.Lb6854:
	xor eax, eax
.Lb6856:
	mov edx, r10d
	sub edx, ecx
	jbe .Lb68c8
	mov dword ptr [rbp - 44], 1
	cmp r13d, 5999
	ja .Lb6a84
	mov edi, r10d
	add rdi, qword ptr [rbp - 168]
	mov esi, r13d
	shl rsi, 4
	add rdi, rsi
	cmp rdi, qword ptr [rbp - 160]
	ja .Lb6a84
	lea rdi, [rip + packed_page_buffer_v1003]
	inc r13d
	mov dword ptr [rsi + rdi], ecx
	mov rcx, qword ptr [rbp - 120]
	mov dword ptr [rsi + rdi + 4], edx
	mov dword ptr [rsi + rdi + 8], ecx
	mov ecx, dword ptr [rbp - 92]
	mov word ptr [rsi + rdi + 12], cx
	mov ecx, dword ptr [rbp - 80]
	mov dword ptr [rbp - 80], 0
	mov byte ptr [rsi + rdi + 14], cl
	mov ecx, dword ptr [rbp - 60]
	mov byte ptr [rsi + rdi + 15], cl
.Lb68c8:
	test al, al
	jne .Lb6a8c
	lea r15, [rbx + 1]
	mov esi, 125
	mov r14, r13
	mov r12, r8
	mov r13, r10
	mov rdi, r15
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .Lb6943
	mov r8, r12
	mov r10, r13
	cmp rax, r12
	ja .Lb6930
	movzx ecx, byte ptr [r15]
	lea r11, [rip + packed_page_strings_v1003]
	lea edx, [rcx - 98]
	cmp edx, 10
	ja .Lb6993
	lea rsi, [rip + jpt_B6920]
	movsxd rcx, dword ptr [rsi + 4*rdx]
	add rcx, rsi
	jmp rcx
	mov ecx, dword ptr [rbp - 60]
	or cl, 1
	mov dword ptr [rbp - 60], ecx
	jmp .Lb6a50
.Lb6930:
	mov r13, r14
	mov r14d, dword ptr [rbp - 56]
	mov ecx, r10d
	lea r11, [rip + packed_page_strings_v1003]
	jmp .Lb6960
.Lb6943:
	mov r10, r13
	mov r13, r14
	mov r14d, dword ptr [rbp - 56]
	lea r11, [rip + packed_page_strings_v1003]
	mov r8, r12
	mov ecx, r10d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lb6960:
	movzx eax, byte ptr [rbx]
	cmp al, 123
	sete dl
	and dl, r14b
	cmp dl, 1
	jne .Lb6800
	cmp byte ptr [rbx + 1], 123
	jne .Lb6800
	cmp byte ptr [rbx + 2], 125
	jne .Lb6800
	add rbx, 2
	mov al, 123
	jmp .Lb6800
.Lb6993:
	cmp ecx, 47
	jne .Lb6a50
	movzx ecx, byte ptr [rbx + 2]
	mov r13, r14
	add ecx, -98
	cmp ecx, 10
	ja .Lb6a53
	lea rdx, [rip + jpt_B69C1]
	mov r14d, dword ptr [rbp - 56]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	mov ecx, dword ptr [rbp - 60]
	and cl, 126
	mov dword ptr [rbp - 60], ecx
	jmp .Lb6a7c
	mov ecx, dword ptr [rbp - 60]
	or cl, 2
	mov dword ptr [rbp - 60], ecx
	jmp .Lb6a50
	add rbx, 3
	mov rdi, rbx
	mov rbx, rax
	call qword ptr [rip + atoi_ptr]
	mov ecx, eax
	cmp ecx, dword ptr [rbp - 104]
	mov edx, 0
	mov r8, r12
	mov r10, r13
	lea r11, [rip + packed_page_strings_v1003]
	mov rax, rbx
	lea esi, [rcx + 1]
	cmovge esi, edx
	test ecx, ecx
	cmovs esi, edx
	mov dword ptr [rbp - 92], esi
	jmp .Lb6a50
	add rbx, 3
	xor esi, esi
	mov edx, 16
	mov rdi, rbx
	mov rbx, rax
	call qword ptr [rip + strtoul_ptr]
	mov qword ptr [rbp - 120], rax
	mov r8, r12
	mov r10, r13
	lea r11, [rip + packed_page_strings_v1003]
	mov rax, rbx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb6a50:
	mov r13, r14
.Lb6a53:
	mov r14d, dword ptr [rbp - 56]
	mov ecx, r10d
	jmp .Lb680d
	mov ecx, dword ptr [rbp - 60]
	and cl, 125
	mov dword ptr [rbp - 60], ecx
	jmp .Lb6a7c
	mov ecx, 4294967295
	mov qword ptr [rbp - 120], rcx
	jmp .Lb6a7c
	mov dword ptr [rbp - 92], 0
.Lb6a7c:
	mov ecx, r10d
	jmp .Lb680d
.Lb6a84:
	mov r10d, ecx
	jmp .Lb67b6
.Lb6a8c:
	mov dword ptr [rbp - 44], 0
	lea r11, [rip + packed_page_strings_v1003]
	jmp .Lb67b6
.Lb6a9f:
	mov r10, r13
	mov r12, qword ptr [rip + strlen_ptr]
	mov r13, qword ptr [rbp - 56]
	lea r11, [rip + packed_page_strings_v1003]
	jmp .Lb67bd
.Lb6ab9:
	lea rax, [rip + web_page_palette_v1003]
	cmp dword ptr [rax + 4*rcx], 0
	je .Lb6acf
.Lb6ac6:
	mov r13, qword ptr [rbp - 56]
	jmp .Lb67bd
.Lb6acf:
	mov eax, dword ptr [rsi + 4*rcx + 368556]
	cmp byte ptr [rax + rsi + 196612], 0
	je .Lb6ac6
	lea rbx, [rbp - 528]
	lea rcx, [rax + rsi + 196612]
	mov esi, 256
	lea rdx, [rip + aS]
	xor eax, eax
	xor r14d, r14d
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	call r12
	mov r10, r13
	mov r13, qword ptr [rbp - 56]
	lea r8, [rbp + rax - 528]
	mov al, 8
	lea r11, [rip + packed_page_strings_v1003]
	jmp .Lb672a
.Lb6b2c:
	mov r12, qword ptr [rip + web_page_buffer_v1003]
	mov eax, r10d
	mov ecx, dword ptr [rbp - 128]
	mov r14, qword ptr [rip + memcpy_ptr]
	mov edx, r13d
	lea rsi, [rip + packed_page_buffer_v1003]
	mov qword ptr [rbp - 80], r10
	lea r15d, [r10 + 1]
	mov byte ptr [rax + r11], 0
	movabs rax, 5424235607
	mov dword ptr [r12 + 8], 0
	mov qword ptr [r12], rax
	mov eax, dword ptr [rbp - 124]
	and ecx, 1
	lea rdi, [r12 + 72]
	mov dword ptr [r12 + 12], eax
	mov rax, qword ptr [rbp - 152]
	mov dword ptr [r12 + 16], 0
	mov dword ptr [r12 + 20], eax
	xor eax, eax
	or ecx, dword ptr [rbp - 44]
	mov dword ptr [r12 + 64], 4294967295
	mov qword ptr [r12 + 56], -1
	setne al
	shl rdx, 4
	mov dword ptr [r12 + 68], eax
	mov dword ptr [r12 + 28], 72
	mov dword ptr [r12 + 24], r13d
	vzeroupper
	call r14
	mov rbx, qword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 104]
	shl r13d, 4
	lea rsi, [rip + page_draw_data_4ef4190]
	lea edi, [r13 + 72]
	mov dword ptr [r12 + 36], edi
	add rdi, r12
	mov edx, ebx
	mov dword ptr [r12 + 32], eax
	call r14
	xor edx, edx
	cmp qword ptr [rbp - 112], 0
	mov rcx, qword ptr [rbp - 136]
	lea eax, [r13 + rbx + 72]
	mov r8, r14
	lea rsi, [rip + packed_page_strings_v1003]
	mov r14d, 0
	mov dword ptr [r12 + 44], eax
	cmove ecx, edx
	mov rdx, r15
	setne r13b
	lea ebx, [rax + 8*rcx]
	mov dword ptr [r12 + 40], ecx
	lea rdi, [rbx + r12]
	mov dword ptr [r12 + 48], ebx
	mov dword ptr [r12 + 52], r15d
	call r8
	mov rax, qword ptr [rbp - 80]
	lea ebx, [rax + rbx + 4]
	mov eax, dword ptr [rip + web_page_line_count_v1003]
	and ebx, -4
	test eax, eax
	setne cl
	and cl, r13b
	cmp cl, 1
	jne .Lb6ce4
	xor r13d, r13d
	lea r8, [rip + web_page_palette_v1003]
	jmp .Lb6c7e
	nop
.Lb6c70:
	inc r13
	mov ecx, eax
	add r8, 4
	cmp r13, rcx
	jae .Lb6ce4
.Lb6c7e:
	cmp dword ptr [r8], 1
	jne .Lb6c70
	mov r15, r14
	lea rsi, [rip + web_page_image_sizes_v1003]
	mov edi, ebx
	mov qword ptr [rbp - 80], rbx
	mov eax, r15d
	add rdi, r12
	movzx ecx, word ptr [rsi + 8*rax]
	movzx r14d, word ptr [rsi + 8*rax + 2]
	mov dword ptr [rsi + 8*rax + 4], ebx
	mov rax, qword ptr [rbp - 112]
	mov rbx, r12
	mov r12, r8
	imul r14d, ecx
	mov rsi, qword ptr [rax + 8*r13]
	lea edx, [4*r14]
	call qword ptr [rip + memcpy_ptr]
	mov rcx, qword ptr [rbp - 80]
	mov eax, dword ptr [rip + web_page_line_count_v1003]
	inc r15d
	mov r8, r12
	mov r12, rbx
	lea ebx, [rcx + 4*r14]
	mov r14, r15
	jmp .Lb6c70
.Lb6ce4:
	cmp qword ptr [rbp - 112], 0
	je .Lb6d09
	mov edx, dword ptr [r12 + 40]
	mov edi, dword ptr [r12 + 44]
	lea rsi, [rip + web_page_image_sizes_v1003]
	add rdi, r12
	shl rdx, 3
	call qword ptr [rip + memcpy_ptr]
.Lb6d09:
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [r12 + 8], ebx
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
	int3
	int3
	.size pack_page_document_b5f50, . - pack_page_document_b5f50
.endif

// Ends the current line and adds a blank line if asked.
.ifndef FROM_C_html_break_line_b91b0
	.section .text.html_break_line_b91b0,"ax",@progbits
	.globl html_break_line_b91b0
	.type html_break_line_b91b0,@function
html_break_line_b91b0:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp dword ptr [rdi + 12324], 0
	mov r14d, esi
	mov rbx, rdi
	je .Lb9230
	lea rsi, [rip + data_b4b110]
	mov rdi, rbx
	call html_apply_text_style_b92b0
	cmp dword ptr [rbx + 12336], 0
	jne .Lb921c
	mov rax, qword ptr [rbx]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .Lb9206
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rbx + 12336], 1
	jmp .Lb921c
.Lb9206:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb921c:
	mov dword ptr [rbx + 12324], 0
	mov dword ptr [rbx + 12332], 0
.Lb9230:
	test r14d, r14d
	je .Lb9293
	cmp dword ptr [rbx + 12332], 0
	jne .Lb9293
	mov rax, qword ptr [rbx]
	mov ecx, dword ptr [rax + 196608]
	test rcx, rcx
	je .Lb9293
	cmp dword ptr [rbx + 12336], 0
	jne .Lb9289
	cmp ecx, 196512
	jb .Lb9273
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rbx + 12336], 1
	jmp .Lb9289
.Lb9273:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb9289:
	mov dword ptr [rbx + 12332], 1
.Lb9293:
	mov dword ptr [rbx + 12328], 0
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
	int3
	.size html_break_line_b91b0, . - html_break_line_b91b0
.endif

// Writes style tags into the text when the style changes.
.ifndef FROM_C_html_apply_text_style_b92b0
	.section .text.html_apply_text_style_b92b0,"ax",@progbits
	.globl html_apply_text_style_b92b0
	.type html_apply_text_style_b92b0,@function
html_apply_text_style_b92b0:
	movzx eax, word ptr [rdi + 12316]
	movzx ecx, word ptr [rsi]
	mov r8b, 1
	cmp ax, cx
	jne .Lb930f
	mov edx, dword ptr [rdi + 12320]
	cmp edx, dword ptr [rsi + 4]
	jne .Lb930f
	cmp byte ptr [rdi + 12318], 0
	sete dl
	cmp byte ptr [rsi + 2], 0
	setne r9b
	cmp dl, r9b
	je .Lb9302
	cmp byte ptr [rdi + 12319], 0
	sete dl
	cmp byte ptr [rsi + 3], 0
	setne r8b
	xor r8b, dl
	jne .Lb967d
	xor r8d, r8d
.Lb9302:
	xor edx, edx
	cmp byte ptr [rdi + 12319], 0
	jne .Lb931a
	jmp .Lb936c
.Lb930f:
	mov dl, 1
	cmp byte ptr [rdi + 12319], 0
	je .Lb936c
.Lb931a:
	cmp dword ptr [rdi + 12336], 0
	jne .Lb936c
	mov r9, qword ptr [rdi]
	mov r10d, dword ptr [r9 + 196608]
	cmp r10, 196509
	jb .Lb934d
	mov dword ptr [r9 + 370032], 1
	mov dword ptr [rdi + 12336], 1
	jmp .Lb936c
.Lb934d:
	mov dword ptr [r9 + r10], 2104045435
	mov r10d, dword ptr [r9 + 196608]
	add r10d, 4
	mov dword ptr [r9 + 196608], r10d
	mov byte ptr [r9 + r10], 0
.Lb936c:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	test r8b, r8b
	je .Lb9612
	cmp byte ptr [rdi + 12318], 0
	je .Lb9396
	cmp dword ptr [rdi + 12336], 0
	je .Lb93e1
.Lb9396:
	test dl, dl
	je .Lb95d9
.Lb939e:
	cmp dword ptr [rdi + 12320], 0
	je .Lb945e
	cmp dword ptr [rdi + 12336], 0
	jne .Lb945e
	mov rdx, qword ptr [rdi]
	mov r8d, dword ptr [rdx + 196608]
	cmp r8, 196509
	jb .Lb943f
	mov dword ptr [rdx + 370032], 1
	mov dword ptr [rdi + 12336], 1
	jmp .Lb945e
.Lb93e1:
	mov r8, qword ptr [rdi]
	mov r9d, dword ptr [r8 + 196608]
	cmp r9, 196509
	jb .Lb9413
	mov dword ptr [r8 + 370032], 1
	mov dword ptr [rdi + 12336], 1
	test dl, dl
	je .Lb95d9
	jmp .Lb939e
.Lb9413:
	mov dword ptr [r8 + r9], 2103586683
	mov r9d, dword ptr [r8 + 196608]
	add r9d, 4
	mov dword ptr [r8 + 196608], r9d
	mov byte ptr [r8 + r9], 0
	test dl, dl
	jne .Lb939e
	jmp .Lb95d9
.Lb943f:
	mov dword ptr [rdx + r8], 2103652219
	mov r8d, dword ptr [rdx + 196608]
	add r8d, 4
	mov dword ptr [rdx + 196608], r8d
	mov byte ptr [rdx + r8], 0
.Lb945e:
	cmp ax, cx
	je .Lb9560
	cmp word ptr [rdi + 12316], 0
	js .Lb94bc
	cmp dword ptr [rdi + 12336], 0
	jne .Lb94bc
	mov rax, qword ptr [rdi]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196509
	jb .Lb94a2
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rdi + 12336], 1
	jmp .Lb94bc
.Lb94a2:
	mov dword ptr [rax + rcx], 2104242043
	mov ecx, dword ptr [rax + 196608]
	add ecx, 4
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb94bc:
	movsx ecx, word ptr [rsi]
	test ecx, ecx
	js .Lb9560
	lea rbx, [rbp - 64]
	mov r14, rsi
	mov r15, rdi
	lea rdx, [rip + aLD]
	mov esi, 32
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	cmp dword ptr [r15 + 12336], 0
	mov rsi, r14
	mov rdi, r15
	jne .Lb9560
	mov rbx, qword ptr [rdi]
	mov ecx, dword ptr [rbx + 196608]
	lea rdx, [rax + rcx - 196513]
	cmp rdx, -196610
	ja .Lb9531
	mov dword ptr [rbx + 370032], 1
	mov dword ptr [rdi + 12336], 1
	jmp .Lb9560
.Lb9531:
	add rcx, rbx
	lea rsi, [rbp - 64]
	mov rdx, rax
	mov r12, rax
	mov rdi, rcx
	call qword ptr [rip + memcpy_ptr]
	add r12d, dword ptr [rbx + 196608]
	mov rsi, r14
	mov rdi, r15
	mov dword ptr [rbx + 196608], r12d
	mov byte ptr [rbx + r12], 0
.Lb9560:
	mov ecx, dword ptr [rsi + 4]
	test ecx, ecx
	je .Lb95d9
	lea rbx, [rbp - 64]
	mov r14, rsi
	mov r15, rdi
	and ecx, 16777215
	lea rdx, [rip + aC06x]
	mov esi, 32
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	cmp dword ptr [r15 + 12336], 0
	mov rsi, r14
	mov rdi, r15
	jne .Lb95d9
	mov rbx, qword ptr [rdi]
	mov ecx, dword ptr [rbx + 196608]
	lea rdx, [rax + rcx - 196513]
	cmp rdx, -196610
	ja .Lb96a8
	mov dword ptr [rbx + 370032], 1
	mov dword ptr [rdi + 12336], 1
.Lb95d9:
	cmp byte ptr [rsi + 2], 0
	je .Lb9612
.Lb95df:
	cmp dword ptr [rdi + 12336], 0
	jne .Lb9612
	mov rax, qword ptr [rdi]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196510
	jb .Lb967e
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rdi + 12336], 1
.Lb9612:
	cmp byte ptr [rsi + 3], 0
	je .Lb9667
.Lb9618:
	cmp dword ptr [rdi + 12336], 0
	jne .Lb9667
	mov rax, qword ptr [rdi]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196510
	jb .Lb9649
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rdi + 12336], 1
	jmp .Lb9667
.Lb9649:
	mov byte ptr [rax + rcx + 2], 125
	mov word ptr [rax + rcx], 27003
	mov ecx, dword ptr [rax + 196608]
	add ecx, 3
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb9667:
	mov rax, qword ptr [rsi]
	mov qword ptr [rdi + 12316], rax
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.Lb967d:
	ret
.Lb967e:
	mov byte ptr [rax + rcx + 2], 125
	mov word ptr [rax + rcx], 25211
	mov ecx, dword ptr [rax + 196608]
	add ecx, 3
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
	cmp byte ptr [rsi + 3], 0
	jne .Lb9618
	jmp .Lb9667
.Lb96a8:
	add rcx, rbx
	lea rsi, [rbp - 64]
	mov rdx, rax
	mov r12, rax
	mov rdi, rcx
	call qword ptr [rip + memcpy_ptr]
	add r12d, dword ptr [rbx + 196608]
	mov rsi, r14
	mov rdi, r15
	mov dword ptr [rbx + 196608], r12d
	mov byte ptr [rbx + r12], 0
	cmp byte ptr [rsi + 2], 0
	jne .Lb95df
	jmp .Lb9612
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size html_apply_text_style_b92b0, . - html_apply_text_style_b92b0
.endif

// Appends a string to the page text with an overflow flag.
.ifndef FROM_C_html_append_raw_b96f0
	.section .text.html_append_raw_b96f0,"ax",@progbits
	.globl html_append_raw_b96f0
	.type html_append_raw_b96f0,@function
html_append_raw_b96f0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	mov rdi, rsi
	mov rbx, rsi
	call qword ptr [rip + strlen_ptr]
	cmp dword ptr [r14 + 12336], 0
	jne .Lb976b
	mov r15, qword ptr [r14]
	mov edi, dword ptr [r15 + 196608]
	lea rcx, [rax + rdi - 196513]
	cmp rcx, -196610
	ja .Lb9746
	mov dword ptr [r15 + 370032], 1
	mov dword ptr [r14 + 12336], 1
	jmp .Lb976b
.Lb9746:
	mov rsi, rbx
	add rdi, r15
	mov rdx, rax
	mov rbx, rax
	call qword ptr [rip + memcpy_ptr]
	add ebx, dword ptr [r15 + 196608]
	mov dword ptr [r15 + 196608], ebx
	mov byte ptr [r15 + rbx], 0
.Lb976b:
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
	.size html_append_raw_b96f0, . - html_append_raw_b96f0
.endif
