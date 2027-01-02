// The exact code of modhost/text.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Splits a text into lines that fit a width and returns their count.
.ifndef FROM_C_wrap_text_line
	.section .text.wrap_text_line,"ax",@progbits
	.globl wrap_text_line
	.type wrap_text_line,@function
wrap_text_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	movss dword ptr [rbp - 44], xmm0
	mov r15, rsi
	xor eax, eax
	mov qword ptr [rbp - 96], rsi
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La8e0:
	cmp eax, 63
	jg .Lac9c
	mov r13, rdi
	inc rdi
	xor r14d, r14d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La900:
	movzx ecx, byte ptr [rdi - 1]
	test ecx, ecx
	je .La920
	cmp ecx, 10
	je .La920
	inc r14
	inc rdi
	jmp .La900
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La920:
	movsxd r8, eax
	cmp eax, 64
	mov ecx, 63
	cmovl eax, ecx
	inc eax
.La930:
	movss xmm0, dword ptr [rbp - 44]
	ucomiss xmm0, dword ptr [rip + int_16c598]
	mov r9, r14
	jbe .Lac20
	mov qword ptr [rbp - 56], r8
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 72], rax
	cmp r14, 1024
	mov rbx, r15
	mov r15d, 1024
	cmovb r15, r14
	lea r12, [rbp - 1136]
	mov rdi, r12
	mov rsi, r13
	mov rdx, r15
	call memcpy_import
	mov byte ptr [rbp + r15 - 1136], 0
	movss xmm0, dword ptr [rbx + 8]
	mov esi, dword ptr [rbx + 16]
	mov rdi, r12
	call measure_overlay_text
	test r14, r14
	je .Laa00
	mov rax, qword ptr [rbx]
	movss xmm1, dword ptr [rax + 44]
	ucomiss xmm1, dword ptr [rip + int_16c598]
	jne .La9ab
	jnp .Laa00
.La9ab:
	mulss xmm1, dword ptr [rbx + 8]
	divss xmm1, dword ptr [rbx + 12]
	cmp r14, 1
	jne .Labaf
	xor esi, esi
	mov rax, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 56]
.La9cd:
	test r15b, 1
	mov r15, qword ptr [rbp - 96]
	je .Laa0f
	movzx ecx, byte ptr [r13 + rsi]
	and cl, -64
	xorps xmm2, xmm2
	cmp cl, -128
	je .La9eb
	movaps xmm2, xmm1
.La9eb:
	addss xmm0, xmm2
	jmp .Laa0f
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laa00:
	mov r15, rbx
	mov rax, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 56]
.Laa0f:
	ucomiss xmm0, dword ptr [rbp - 44]
	mov r9, r14
	jbe .Lac20
	test r14, r14
	je .Lac0f
	mov ebx, 1
	xor eax, eax
	mov qword ptr [rbp - 80], rax
	xor eax, eax
	mov qword ptr [rbp - 88], rax
	jmp .Laa50
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laa40:
	mov qword ptr [rbp - 88], rbx
.Laa44:
	inc rbx
	cmp rbx, r14
	ja .Lab8b
.Laa50:
	cmp rbx, 1024
	mov r15d, 1024
	cmovb r15, rbx
	cmp r15, 1
	mov rcx, r15
	adc rcx, 0
	cmp rbx, r14
	jae .Laa90
	movzx eax, byte ptr [r13 + rbx]
	and al, -64
	cmp al, -128
	jne .Laa90
	mov r15, qword ptr [rbp - 96]
	jmp .Laa44
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laa90:
	mov qword ptr [rbp - 104], rcx
	lea r12, [rbp - 1136]
	mov rdi, r12
	mov rsi, r13
	mov rdx, r15
	call memcpy_import
	mov byte ptr [rbp + r15 - 1136], 0
	mov r15, qword ptr [rbp - 96]
	movss xmm0, dword ptr [r15 + 8]
	mov esi, dword ptr [r15 + 16]
	mov rdi, r12
	call measure_overlay_text
	test rbx, rbx
	je .Lab14
	mov rax, qword ptr [r15]
	movss xmm1, dword ptr [rax + 44]
	ucomiss xmm1, dword ptr [rip + int_16c598]
	jne .Laae0
	jnp .Lab14
.Laae0:
	mulss xmm1, dword ptr [r15 + 8]
	divss xmm1, dword ptr [r15 + 12]
	cmp rbx, 2
	jae .Lab3a
	xor eax, eax
	mov rsi, qword ptr [rbp - 104]
.Laaf8:
	test sil, 1
	je .Lab14
	movzx eax, byte ptr [r13 + rax]
	and al, -64
	xorps xmm2, xmm2
	cmp al, -128
	je .Lab10
	movaps xmm2, xmm1
.Lab10:
	addss xmm0, xmm2
.Lab14:
	ucomiss xmm0, dword ptr [rbp - 44]
	ja .Lab8b
	cmp rbx, r14
	jae .Laa40
	cmp byte ptr [r13 + rbx], 32
	mov rax, qword ptr [rbp - 80]
	cmove rax, rbx
	mov qword ptr [rbp - 80], rax
	jmp .Laa40
.Lab3a:
	mov rsi, qword ptr [rbp - 104]
	mov ecx, esi
	and ecx, 2046
	xor eax, eax
	jmp .Lab61
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lab50:
	addss xmm0, xmm3
	addss xmm0, xmm2
	add rax, 2
	cmp rcx, rax
	je .Laaf8
.Lab61:
	movzx edx, byte ptr [r13 + rax]
	and dl, -64
	xorps xmm2, xmm2
	xorps xmm3, xmm3
	cmp dl, -128
	je .Lab78
	movaps xmm3, xmm1
.Lab78:
	movzx edx, byte ptr [r13 + rax + 1]
	and dl, -64
	cmp dl, -128
	je .Lab50
	movaps xmm2, xmm1
	jmp .Lab50
.Lab8b:
	mov r9, qword ptr [rbp - 88]
	test r9, r9
	cmove r9, r14
	mov rax, qword ptr [rbp - 80]
	test rax, rax
	cmovne r9, rax
	mov rax, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 56]
	jmp .Lac20
.Labaf:
	mov ecx, r15d
	and ecx, 2046
	xor esi, esi
	mov rax, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 56]
	jmp .Labe5
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Labd0:
	addss xmm0, xmm3
	addss xmm0, xmm2
	add rsi, 2
	cmp rcx, rsi
	je .La9cd
.Labe5:
	movzx edx, byte ptr [r13 + rsi]
	and dl, -64
	xorps xmm2, xmm2
	xorps xmm3, xmm3
	cmp dl, -128
	je .Labfc
	movaps xmm3, xmm1
.Labfc:
	movzx edx, byte ptr [r13 + rsi + 1]
	and dl, -64
	cmp dl, -128
	je .Labd0
	movaps xmm2, xmm1
	jmp .Labd0
.Lac0f:
	xor r9d, r9d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lac20:
	lea rdx, [r8 + 1]
	mov rcx, r8
	shl rcx, 4
	lea rsi, [rip + data_20c520]
	mov qword ptr [rcx + rsi], r13
	mov qword ptr [rcx + rsi + 8], r9
	sub r14, r9
	je .Lac90
	add r13, r9
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lac50:
	cmp byte ptr [r13], 32
	jne .Lac70
	inc r13
	dec r14
	jne .Lac50
	jmp .Lac90
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lac70:
	cmp r8, 63
	mov r8, rdx
	jl .La930
	nop dword ptr [rax]
	cmp byte ptr [rdi - 1], 10
	je .La8e0
	jmp .Lac9c
	.byte 0x0f,0x1f,0x40,0x00
.Lac90:
	mov eax, edx
	cmp byte ptr [rdi - 1], 10
	je .La8e0
.Lac9c:
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size wrap_text_line, . - wrap_text_line
.endif

// Decodes the next printable code point from UTF-8, skipping control and joiner marks.
.ifndef FROM_C_next_utf8_codepoint
	.section .text.next_utf8_codepoint,"ax",@progbits
	.globl next_utf8_codepoint
	.type next_utf8_codepoint,@function
next_utf8_codepoint:
	push rbp
	mov rbp, rsp
	mov rdx, qword ptr [rdi]
	movzx eax, byte ptr [rdx]
	test al, al
	je .Ldb7d
	mov esi, 3
	jmp .Lda9b
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lda90:
	movzx eax, byte ptr [rdx]
	test al, al
	je .Ldb7d
.Lda9b:
	movzx eax, al
	lea r8, [rdx + 1]
	cmp al, -64
	jb .Ldb00
	cmp al, -32
	mov ecx, 1
	sbb ecx, -1
	cmp al, -16
	cmovae ecx, esi
	mov r9d, 63
	shr r9d, cl
	and r9d, eax
	add rdx, rcx
	inc rdx
	mov eax, r9d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ldad0:
	movzx r9d, byte ptr [r8]
	mov r10d, r9d
	and r10d, -64
	cmp r10d, 128
	jne .Ldb10
	mov r10d, eax
	shl r10d, 6
	and r9d, 63
	mov eax, r9d
	or eax, r10d
	inc r8
	dec ecx
	jne .Ldad0
	jmp .Ldb03
	.byte 0x66,0x90
.Ldb00:
	mov rdx, r8
.Ldb03:
	cmp eax, 9
	jne .Ldb18
	jmp .Ldb72
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ldb10:
	mov rdx, r8
	cmp eax, 9
	je .Ldb72
.Ldb18:
	mov ecx, eax
	and ecx, -16
	cmp ecx, 65024
	je .Lda90
	lea ecx, [rax - 8203]
	cmp ecx, 5
	jb .Lda90
	lea ecx, [rax - 768]
	cmp ecx, 112
	jb .Lda90
	cmp eax, 32
	jb .Lda90
	lea ecx, [rax - 127]
	cmp ecx, 33
	jb .Lda90
	cmp eax, 65279
	je .Lda90
	cmp eax, 8288
	je .Lda90
.Ldb72:
	mov qword ptr [rdi], rdx
	mov edi, eax
	pop rbp
	jmp map_codepoint_to_glyph
.Ldb7d:
	mov qword ptr [rdi], rdx
	mov eax, 4294967295
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size next_utf8_codepoint, . - next_utf8_codepoint
.endif

// Checks that text before a position is one of the known words followed by a space.
.ifndef FROM_C_is_button_word_at_end
	.section .text.is_button_word_at_end,"ax",@progbits
	.globl is_button_word_at_end
	.type is_button_word_at_end,@function
is_button_word_at_end:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp .L2b620
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.globl inside_2b620
inside_2b620:
.L2b620:
	test rsi, rsi
	je .L2b737
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rsi
	cmp byte ptr [rdi + rsi - 1], 32
	jne .L2b726
	mov qword ptr [rbp - 48], rdi
	lea rax, [rdi + rbx]
	dec rax
	mov qword ptr [rbp - 72], rax
	lea rax, [rbx - 2]
	mov qword ptr [rbp - 64], rax
	lea rax, [rbx - 3]
	mov qword ptr [rbp - 56], rax
	xor r14d, r14d
	jmp .L2b681
	.byte 0x0f,0x1f,0x40,0x00
.L2b670:
	add r14, 8
	cmp r14, 136
	je .L2b726
.L2b681:
	lea rax, [rip + text_pointer_1be2e0]
	mov r12, qword ptr [r14 + rax]
	mov rdi, r12
	call strlen
	lea r13, [rax + 2]
	cmp r13, rbx
	ja .L2b670
	mov r15, rax
	mov rdi, qword ptr [rbp - 72]
	sub rdi, rax
	mov rsi, r12
	mov rdx, rax
	call memcmp
	test eax, eax
	jne .L2b670
	mov rax, qword ptr [rbp - 64]
	sub rax, r15
	mov rcx, qword ptr [rbp - 48]
	movzx eax, byte ptr [rcx + rax]
	test al, al
	js .L2b6d1
	and al, -33
	add al, -65
	cmp al, 25
	ja .L2b670
.L2b6d1:
	mov al, 1
	cmp r13, rbx
	je .L2b728
	mov rcx, qword ptr [rbp - 56]
	sub rcx, r15
	mov rdx, qword ptr [rbp - 48]
	movzx ecx, byte ptr [rdx + rcx]
	test cl, cl
	js .L2b670
	mov edx, ecx
	and dl, -33
	add dl, -65
	cmp dl, 26
	jb .L2b670
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L2b670
	add ecx, -39
	cmp ecx, 56
	ja .L2b728
	movabs rdx, 72057594037928001
	bt rdx, rcx
	jb .L2b670
	jmp .L2b728
.L2b726:
	xor eax, eax
.L2b728:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L2b737:
	xor eax, eax
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size is_button_word_at_end, . - is_button_word_at_end
.endif

// Recognizes a PC key name in a text and returns the matching console button.
.ifndef FROM_C_translate_pc_key_word
	.section .text.translate_pc_key_word,"ax",@progbits
	.globl translate_pc_key_word
	.type translate_pc_key_word,@function
translate_pc_key_word:
	test rsi, rsi
	je .L2b78b
	movzx r9d, byte ptr [rdi + rsi - 1]
	xor eax, eax
	test r9b, r9b
	js .L2b78a
	mov ecx, r9d
	and cl, -33
	add cl, -65
	cmp cl, 26
	jb .L2b78a
	lea ecx, [r9 - 48]
	cmp cl, 10
	jb .L2b78a
	xor eax, eax
	lea ecx, [r9 - 39]
	cmp ecx, 56
	ja .L2b784
	movabs r8, 72057594037928001
	bt r8, rcx
	jb .L2b78a
.L2b784:
	cmp r9d, 126
	jne .L2b78b
.L2b78a:
	ret
.L2b78b:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov dword ptr [rbp - 64], edx
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 48], rdi
	lea r13, [rdi + rsi]
	mov qword ptr [rbp - 72], r13
	lea r15, [rip + text_pointer_1be1c0]
	xor r14d, r14d
	jmp .L2b7dd
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L2b7c0:
	movabs rsi, 72057594037928001
	bt rsi, rdx
	jae .L2b83d
.L2b7d0:
	inc r14
	cmp r14, 12
	je .L2bc45
.L2b7dd:
	lea rbx, [r14 + 2*r14]
	mov r12, qword ptr [r15 + 8*rbx]
	mov rdi, r12
	call strlen
	movzx ecx, byte ptr [r12]
	test cl, cl
	je .L2b814
	xor edx, edx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2b800:
	cmp byte ptr [r13 + rdx], cl
	jne .L2b7d0
	movzx ecx, byte ptr [r12 + rdx + 1]
	inc rdx
	test cl, cl
	jne .L2b800
.L2b814:
	mov rcx, qword ptr [rbp - 72]
	movzx ecx, byte ptr [rcx + rax]
	test cl, cl
	js .L2b7d0
	mov edx, ecx
	and dl, -33
	add dl, -65
	cmp dl, 26
	jb .L2b7d0
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L2b7d0
	lea edx, [rcx - 39]
	cmp edx, 56
	jbe .L2b7c0
.L2b83d:
	cmp ecx, 126
	je .L2b7d0
	lea rbx, [r15 + 8*rbx]
	cmp r14d, 10
	jb .L2b899
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	mov r15, rax
	mov rdx, rax
	call is_preceded_by_key_verb
	test al, al
	jne .L2ba13
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	call inside_2b620
	test al, al
	jne .L2ba13
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	mov rdx, r15
	call is_text_before_key_prompt
	test al, al
	jne .L2ba13
	jmp .L2bc45
.L2b899:
	cmp r14d, 6
	mov rsi, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 48]
	jb .L2b8d0
	test rsi, rsi
	je .L2b904
	lea rcx, [rdi - 1]
	xor r14d, r14d
	mov eax, dword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 72]
.L2b8ba:
	cmp byte ptr [rcx + rsi], 32
	jne .L2b90e
	inc r14
	dec rcx
	cmp rsi, r14
	jne .L2b8ba
	mov r14, rsi
	jmp .L2b90e
.L2b8d0:
	test rsi, rsi
	je .L2b9ac
	mov rdx, rsi
	neg rdx
	lea r8, [rsi + rdi]
	dec r8
	xor ecx, ecx
.L2b8e8:
	movzx r9d, byte ptr [r8 + rcx]
	cmp r9b, 32
	jne .L2b9cc
	dec rcx
	cmp rdx, rcx
	jne .L2b8e8
	jmp .L2b9b3
.L2b904:
	xor r14d, r14d
	mov eax, dword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 72]
.L2b90e:
	inc rdx
	xor r15d, r15d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2b920:
	movzx r12d, byte ptr [rdx + r15]
	inc r15
	cmp r12b, 32
	je .L2b920
	cmp r14, rsi
	jne .L2b945
	test r12b, r12b
	jne .L2b945
.L2b938:
	test al, al
	je .L2bc45
	jmp .L2ba13
.L2b945:
	mov qword ptr [rbp - 72], rdx
	call inside_2b620
	test al, al
	jne .L2ba13
	mov edx, 1
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	call is_text_after_key_prompt
	test al, al
	jne .L2ba13
	mov qword ptr [rbp - 88], r14
	mov rsi, qword ptr [rbp - 56]
	test rsi, rsi
	mov rdi, qword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rbx
	je .L2bb51
	lea rdx, [rsi - 1]
	lea rcx, [rdi + rsi]
	dec rcx
	xor eax, eax
.L2b996:
	cmp byte ptr [rcx + rax], 32
	jne .L2ba1b
	dec rax
	mov r8, rsi
	add r8, rax
	jne .L2b996
	jmp .L2bb51
.L2b9ac:
	xor ecx, ecx
.L2b9ae:
	cmp rcx, rsi
	jne .L2b9e6
.L2b9b3:
	mov rdx, qword ptr [rbp - 72]
	add rdx, rax
.L2b9ba:
	movzx ecx, byte ptr [rdx]
	inc rdx
	cmp cl, 32
	je .L2b9ba
	test cl, cl
	sete cl
	jmp .L2b9e8
.L2b9cc:
	neg rcx
	jae .L2b9ae
	cmp rcx, rsi
	jae .L2b9ae
	add r9b, -48
	cmp r9b, 10
	jb .L2bc45
	jmp .L2b9ae
.L2b9e6:
	xor ecx, ecx
.L2b9e8:
	cmp r14d, 4
	jb .L2ba13
	test cl, cl
	jne .L2ba13
	mov rdx, rax
	call is_text_after_key_prompt
	test al, al
	jne .L2ba13
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	call inside_2b620
	test al, al
	je .L2bc45
.L2ba13:
	mov rax, rbx
	jmp .L2bc47
.L2ba1b:
	test rax, rax
	je .L2bb51
	mov rcx, rsi
	add rcx, rax
	je .L2bb51
	add rdx, rdi
	cmp byte ptr [rax + rdx], 58
	jne .L2bb51
	mov edx, 1
	sub rdx, rsi
	cmp rdx, rax
	jne .L2ba4e
	xor ecx, ecx
	jmp .L2ba7e
.L2ba4e:
	lea rdx, [rsi + rax]
	dec rdx
	mov rsi, -1
.L2ba5c:
	cmp byte ptr [rdi + rdx - 1], 32
	jne .L2ba70
	dec rsi
	dec rdx
	jne .L2ba5c
	neg rcx
	jmp .L2ba73
.L2ba70:
	mov rcx, rsi
.L2ba73:
	add rcx, qword ptr [rbp - 56]
	add rcx, rax
	mov rdi, qword ptr [rbp - 48]
.L2ba7e:
	mov qword ptr [rbp - 96], rcx
	lea rax, [rdi + rcx]
	mov qword ptr [rbp - 80], rax
	xor r14d, r14d
	jmp .L2baa9
.L2ba8f:
	add r14, 8
	cmp r14, 80
	mov rsi, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 64]
	je .L2bb51
.L2baa9:
	lea rax, [rip + text_pointer_1be370]
	mov rbx, qword ptr [r14 + rax]
	mov rdi, rbx
	call strlen
	mov r8, qword ptr [rbp - 96]
	cmp r8, rax
	jb .L2ba8f
	movzx ecx, byte ptr [rbx]
	test cl, cl
	je .L2baea
	mov rdx, qword ptr [rbp - 80]
	sub rdx, rax
	xor esi, esi
	mov edi, ecx
.L2bad7:
	cmp byte ptr [rdx + rsi], dil
	jne .L2ba8f
	movzx edi, byte ptr [rbx + rsi + 1]
	inc rsi
	test dil, dil
	jne .L2bad7
.L2baea:
	cmp r8, rax
	je .L2bb48
	not rax
	mov rdx, qword ptr [rbp - 80]
	movzx eax, byte ptr [rdx + rax]
	test al, al
	js .L2bb2b
	mov edx, eax
	and dl, -33
	add dl, -65
	cmp dl, 26
	jb .L2bb2b
	lea edx, [rax - 48]
	cmp dl, 10
	jb .L2bb2b
	add eax, -39
	cmp eax, 56
	ja .L2bb48
	movabs rdx, 72057594037928001
	bt rdx, rax
	jae .L2bb48
.L2bb2b:
	cmp cl, 112
	jne .L2ba8f
	cmp byte ptr [rbx + 1], 97
	jne .L2ba8f
	cmp byte ptr [rbx + 2], 100
	jne .L2ba8f
.L2bb48:
	mov rax, qword ptr [rbp - 64]
	jmp .L2bc47
.L2bb51:
	mov edx, 1
	call is_text_before_key_prompt
	test r12b, r12b
	je .L2b938
	test al, al
	mov rsi, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 88]
	jne .L2b938
	lea rcx, [r15 - 1]
	movzx eax, byte ptr [rdx + r15 - 1]
	cmp rcx, 2
	jb .L2bbbb
	cmp r8, rsi
	je .L2bb9b
	cmp r8, 2
	jb .L2bc45
.L2bb9b:
	mov ecx, eax
	and cl, -33
	add cl, -65
	cmp cl, 26
	setb cl
	test al, al
	sets al
	or al, cl
	je .L2bc45
	jmp .L2ba13
.L2bbbb:
	cmp r15, 2
	jne .L2bbf6
	cmp r8, 3
	jb .L2bbe3
	test al, al
	js .L2ba13
	and al, -33
	add al, -65
	cmp al, 26
	mov rsi, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 48]
	jb .L2ba13
.L2bbe3:
	mov edx, 1
	call is_preceded_by_key_verb
	test al, al
	je .L2bc45
	jmp .L2ba13
.L2bbf6:
	cmp al, 58
	jne .L2bc45
	xor ecx, ecx
.L2bbfc:
	movzx edi, byte ptr [r13 + rcx + 2]
	inc rcx
	cmp dil, 32
	je .L2bbfc
	cmp r8, rsi
	setne dl
	test r8, r8
	sete sil
	xor eax, eax
	test dl, sil
	jne .L2bc47
	cmp rcx, 1
	je .L2bc47
	mov ecx, edi
	and cl, -33
	add cl, -65
	cmp cl, 26
	setb cl
	test dil, dil
	sets al
	or al, cl
	mov rbx, qword ptr [rbp - 64]
	jne .L2ba13
.L2bc45:
	xor eax, eax
.L2bc47:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size translate_pc_key_word, . - translate_pc_key_word
.endif

// Checks whether a press-like word stands before the key name.
.ifndef FROM_C_is_preceded_by_key_verb
	.section .text.is_preceded_by_key_verb,"ax",@progbits
	.globl is_preceded_by_key_verb
	.type is_preceded_by_key_verb,@function
is_preceded_by_key_verb:
	push rbp
	mov rbp, rsp
	lea rax, [rdi + rsi]
	test rsi, rsi
	je .L2bc97
	lea r8, [rdi - 1]
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2bc80:
	cmp byte ptr [r8 + rsi], 32
	jne .L2bc99
	inc rcx
	dec r8
	cmp rsi, rcx
	jne .L2bc80
	mov rcx, rsi
	jmp .L2bc99
.L2bc97:
	xor ecx, ecx
.L2bc99:
	add rax, rdx
	xor r8d, r8d
	nop
.L2bca0:
	movzx edx, byte ptr [rax + r8]
	inc r8
	cmp dl, 32
	je .L2bca0
	cmp rcx, rsi
	setne sil
	cmp rcx, 3
	setb cl
	xor eax, eax
	test sil, cl
	jne .L2bcd9
	cmp r8, 1
	je .L2bcd9
	test dl, dl
	js .L2bcdb
	and dl, -33
	add dl, -65
	cmp dl, 25
	jbe .L2bcdb
.L2bcd7:
	xor eax, eax
.L2bcd9:
	pop rbp
	ret
.L2bcdb:
	lea rcx, [rdi - 1]
	xor edx, edx
	movabs rsi, 72057594037928001
	mov r8d, 393217
	jmp .L2bd03
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2bd00:
	inc rdx
.L2bd03:
	movzx eax, byte ptr [rdi + rdx]
	cmp eax, 32
	je .L2bd00
	test eax, eax
	je .L2bcd7
	test rdx, rdx
	je .L2bd60
	mov r9, rdx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2bd20:
	cmp byte ptr [rcx + r9], 32
	jne .L2bd2e
	dec r9
	jne .L2bd20
	jmp .L2bd60
.L2bd2e:
	mov r10, rcx
	xor r9d, r9d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2bd40:
	cmp byte ptr [r10 + rdx], 32
	jne .L2bd55
	inc r9
	dec r10
	cmp rdx, r9
	jne .L2bd40
	mov r9, rdx
.L2bd55:
	cmp r9, 3
	jb .L2bd00
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L2bd60:
	cmp eax, 68
	je .L2bdcf
	cmp eax, 82
	je .L2bd6f
	cmp eax, 76
	jne .L2bd00
.L2bd6f:
	movzx eax, byte ptr [rdi + rdx + 1]
	add eax, -66
	cmp eax, 18
	ja .L2bd00
	bt r8d, eax
	jae .L2bd00
	movzx r9d, byte ptr [rdi + rdx + 2]
	test r9b, r9b
	js .L2bd00
.L2bd95:
	mov eax, r9d
	and al, -33
	add al, -65
	cmp al, 26
	jb .L2bd00
	lea eax, [r9 - 48]
	cmp al, 10
	jb .L2bd00
	mov al, 1
	add r9d, -39
	cmp r9d, 56
	ja .L2bcd9
	bt rsi, r9
	jb .L2bd00
	jmp .L2bcd9
.L2bdcf:
	cmp byte ptr [rdi + rdx + 1], 45
	jne .L2bd00
	cmp byte ptr [rdi + rdx + 2], 112
	jne .L2bd00
	cmp byte ptr [rdi + rdx + 3], 97
	jne .L2bd00
	cmp byte ptr [rdi + rdx + 4], 100
	jne .L2bd00
	movzx r9d, byte ptr [rdi + rdx + 5]
	test r9b, r9b
	jns .L2bd95
	jmp .L2bd00
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size is_preceded_by_key_verb, . - is_preceded_by_key_verb
.endif

// Examines the characters before a key name to see if it is a key prompt.
.ifndef FROM_C_is_text_before_key_prompt
	.section .text.is_text_before_key_prompt,"ax",@progbits
	.globl is_text_before_key_prompt
	.type is_text_before_key_prompt,@function
is_text_before_key_prompt:
	lea rax, [rdi + rsi]
	test rsi, rsi
	je .L2be4a
	mov r8, rsi
	neg r8
	lea r9, [rsi + rdi]
	dec r9
	xor ecx, ecx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2be30:
	cmp byte ptr [r9 + rcx], 32
	jne .L2be41
	dec rcx
	cmp r8, rcx
	jne .L2be30
	jmp .L2be4a
.L2be41:
	add rsi, rcx
	jne .L2bfaa
.L2be4a:
	cmp byte ptr [rax + rdx], 32
	jne .L2bfb0
	movzx eax, byte ptr [rax + rdx + 1]
	add al, -123
	cmp al, -26
	jb .L2bfb0
	movzx ecx, byte ptr [rdi]
	test cl, cl
	je .L2bfb0
	push rbp
	mov rbp, rsp
	inc rdi
	lea rax, [rip + jpt_2BEA9]
	jmp .L2be97
	.byte 0x66,0x90
	cmp byte ptr [rdi], 66
	je .L2bfa6
.L2be89:
	movzx ecx, byte ptr [rdi]
	inc rdi
	test cl, cl
	je .L2bfb3
.L2be97:
	movzx ecx, cl
	lea edx, [rcx - 68]
	cmp edx, 46
	ja .L2bec7
	movsxd rcx, dword ptr [rax + 4*rdx]
	add rcx, rax
	jmp rcx
	cmp byte ptr [rdi], 45
	jne .L2be89
	cmp byte ptr [rdi + 1], 112
	jne .L2be89
	cmp byte ptr [rdi + 2], 97
	jne .L2be89
	cmp byte ptr [rdi + 3], 100
	jne .L2be89
	jmp .L2bfa6
.L2bec7:
	cmp ecx, 44
	jne .L2be89
	cmp byte ptr [rdi], 32
	jne .L2be89
	cmp byte ptr [rdi + 1], 86
	jne .L2be89
	cmp byte ptr [rdi + 2], 105
	jne .L2be89
	cmp byte ptr [rdi + 3], 101
	jne .L2be89
	cmp byte ptr [rdi + 4], 119
	jne .L2be89
	cmp byte ptr [rdi + 5], 32
	jne .L2be89
	jmp .L2bfa6
	cmp byte ptr [rdi], 105
	jne .L2be89
	cmp byte ptr [rdi + 1], 103
	jne .L2be89
	cmp byte ptr [rdi + 2], 104
	jne .L2be89
	cmp byte ptr [rdi + 3], 116
	jne .L2be89
	cmp byte ptr [rdi + 4], 32
	jne .L2be89
	cmp byte ptr [rdi + 5], 115
	jne .L2be89
	cmp byte ptr [rdi + 6], 116
	jne .L2be89
	cmp byte ptr [rdi + 7], 105
	jne .L2be89
	cmp byte ptr [rdi + 8], 99
	jne .L2be89
	cmp byte ptr [rdi + 9], 107
	jne .L2be89
	jmp .L2bfa6
	cmp byte ptr [rdi], 101
	jne .L2be89
	cmp byte ptr [rdi + 1], 102
	jne .L2be89
	cmp byte ptr [rdi + 2], 116
	jne .L2be89
	cmp byte ptr [rdi + 3], 32
	jne .L2be89
	cmp byte ptr [rdi + 4], 115
	jne .L2be89
	cmp byte ptr [rdi + 5], 116
	jne .L2be89
	cmp byte ptr [rdi + 6], 105
	jne .L2be89
	cmp byte ptr [rdi + 7], 99
	jne .L2be89
	cmp byte ptr [rdi + 8], 107
	jne .L2be89
.L2bfa6:
	mov al, 1
	pop rbp
	ret
.L2bfaa:
	cmp rcx, -1
	je .L2bfb7
.L2bfb0:
	xor eax, eax
	ret
.L2bfb3:
	xor eax, eax
	pop rbp
	ret
.L2bfb7:
	movzx ecx, byte ptr [rax - 2]
	cmp ecx, 44
	je .L2be4a
	cmp ecx, 46
	jne .L2bfb0
	cmp byte ptr [rax], 65
	jne .L2be4a
	jmp .L2bfb0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_text_before_key_prompt, . - is_text_before_key_prompt
.endif

// Examines the characters after a key name to see if it is a key prompt.
.ifndef FROM_C_is_text_after_key_prompt
	.section .text.is_text_after_key_prompt,"ax",@progbits
	.globl is_text_after_key_prompt
	.type is_text_after_key_prompt,@function
is_text_after_key_prompt:
	push rbp
	mov rbp, rsp
	lea rax, [rdi + rsi]
	test rsi, rsi
	je .L2c017
	lea r8, [rdi - 1]
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2c000:
	cmp byte ptr [r8 + rsi], 32
	jne .L2c019
	inc rcx
	dec r8
	cmp rsi, rcx
	jne .L2c000
	mov rcx, rsi
	jmp .L2c019
.L2c017:
	xor ecx, ecx
.L2c019:
	add rax, rdx
	.byte 0x0f,0x1f,0x40,0x00
.L2c020:
	movzx edx, byte ptr [rax]
	inc rax
	cmp edx, 32
	je .L2c020
	sub rsi, rcx
	jne .L2c034
	xor ecx, ecx
	jmp .L2c042
.L2c034:
	movzx ecx, byte ptr [rdi + rsi - 1]
	and cl, -5
	cmp cl, 43
	sete cl
.L2c042:
	or edx, 4
	cmp edx, 47
	jne .L2c0b7
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L2c050:
	movzx edx, byte ptr [rax]
	inc rax
	cmp edx, 32
	je .L2c050
	cmp edx, 82
	je .L2c065
	cmp edx, 76
	jne .L2c0b7
.L2c065:
	movzx edx, byte ptr [rax]
	add edx, -66
	cmp edx, 18
	ja .L2c0b7
	mov r8d, 393217
	bt r8d, edx
	jae .L2c0b7
	movzx edx, byte ptr [rax + 1]
	test dl, dl
	js .L2c0b7
	mov eax, edx
	and al, -33
	add al, -65
	cmp al, 26
	jb .L2c0b7
	lea eax, [rdx - 48]
	cmp al, 10
	jb .L2c0b7
	mov al, 1
	add edx, -39
	cmp edx, 56
	ja .L2c165
	movabs r8, 72057594037928001
	bt r8, rdx
	jae .L2c165
.L2c0b7:
	test cl, cl
	je .L2c163
	mov rcx, rsi
	dec rcx
	je .L2c0f5
	lea rdx, [rsi + rdi]
	add rdx, -2
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2c0e0:
	cmp byte ptr [rdx], 32
	jne .L2c0f7
	inc rax
	dec rdx
	cmp rcx, rax
	jne .L2c0e0
	mov rax, rcx
	jmp .L2c0f7
.L2c0f5:
	xor eax, eax
.L2c0f7:
	sub rcx, rax
	cmp rcx, 2
	jb .L2c163
	movzx eax, byte ptr [rdi + rcx - 2]
	cmp eax, 82
	je .L2c10f
	cmp eax, 76
	jne .L2c163
.L2c10f:
	movzx edx, byte ptr [rdi + rcx - 1]
	xor eax, eax
	add edx, -66
	cmp edx, 18
	ja .L2c165
	mov esi, 393217
	bt esi, edx
	jae .L2c165
	movzx edx, byte ptr [rdi + rcx]
	xor eax, eax
	test dl, dl
	js .L2c165
	mov esi, edx
	and sil, -33
	add sil, -65
	cmp sil, 26
	jb .L2c165
	lea esi, [rdx - 48]
	cmp sil, 10
	jb .L2c165
	add edx, -39
	cmp edx, 56
	ja .L2c167
	movabs rax, 72057594037928001
	bt rax, rdx
	jae .L2c167
.L2c163:
	xor eax, eax
.L2c165:
	pop rbp
	ret
.L2c167:
	mov al, 1
	cmp rcx, 2
	je .L2c165
	movzx ecx, byte ptr [rdi + rcx - 3]
	xor eax, eax
	test cl, cl
	js .L2c165
	mov edx, ecx
	and dl, -33
	add dl, -65
	cmp dl, 26
	jb .L2c165
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L2c165
	add cl, -39
	mov al, 1
	cmp cl, 56
	ja .L2c165
	movzx eax, cl
	movabs rcx, 72057594037927870
	bt rcx, rax
	setb al
	pop rbp
	ret
	int3
	.size is_text_after_key_prompt, . - is_text_after_key_prompt
.endif

// Copies a text and replaces PC key names with controller button names.
.ifndef FROM_C_rewrite_key_prompts_in_text
	.section .text.rewrite_key_prompts_in_text,"ax",@progbits
	.globl rewrite_key_prompts_in_text
	.type rewrite_key_prompts_in_text,@function
rewrite_key_prompts_in_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov dword ptr [rbp - 76], ecx
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rbp - 56], rsi
	test rdi, rdi
	je .L2db32
	mov r12, rdi
	movzx eax, byte ptr [rdi]
	xor r14d, r14d
	test al, al
	je .L2dbba
	mov r13, r12
	xor r15d, r15d
	xor esi, esi
	mov qword ptr [rbp - 88], r12
	jmp .L2d783
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2d750:
	cmp byte ptr [rbx], 0
	sete cl
.L2d756:
	mov rax, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 64]
	add rsi, rdx
	or al, r13b
	or r15b, r12b
	or r15b, al
	mov r12, qword ptr [rbp - 88]
	lea r13, [r12 + rsi]
	movzx eax, byte ptr [r12 + rsi]
	test al, al
	je .L2db43
.L2d783:
	mov qword ptr [rbp - 96], r15
	mov qword ptr [rbp - 104], r14
	cmp al, 70
	mov qword ptr [rbp - 72], rsi
	jne .L2d825
	test rsi, rsi
	je .L2d7d4
	movzx eax, byte ptr [r13 - 1]
	lea ecx, [rax - 58]
	cmp cl, -10
	setb cl
	mov edx, eax
	and dl, -33
	add dl, -91
	cmp dl, -26
	setb dl
	test al, al
	setns dil
	and dil, cl
	and dil, dl
	cmp dil, 1
	jne .L2d820
	cmp eax, 45
	je .L2d820
	cmp eax, 95
	je .L2d820
.L2d7d4:
	lea rcx, [rsi + r12]
	inc rcx
	xor ebx, ebx
	nop dword ptr [rax]
.L2d7e0:
	movzx eax, byte ptr [rcx + rbx]
	lea edx, [rax - 48]
	inc rbx
	cmp dl, 10
	jb .L2d7e0
	cmp rbx, 1
	je .L2d820
	mov ecx, eax
	and cl, -33
	add cl, -65
	cmp cl, 26
	setb cl
	test al, al
	sets dl
	or dl, cl
	jne .L2d820
	cmp eax, 45
	je .L2d820
	cmp eax, 95
	jne .L2d9e9
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L2d820:
	movzx eax, byte ptr [r13]
.L2d825:
	lea ecx, [rax - 91]
	cmp cl, -26
	jae .L2d880
.L2d82d:
	mov qword ptr [rbp - 48], r13
	movzx ebx, byte ptr [rbp - 76]
	mov rdi, r12
	mov edx, ebx
	mov r14, rsi
	call translate_pc_key_word
	test rax, rax
	je .L2d960
	mov rdi, qword ptr [rax + 8*rbx + 8]
	mov qword ptr [rbp - 48], rdi
	mov rbx, rax
	call strlen
	mov r14, rax
	mov rdi, qword ptr [rbx]
	call strlen
	mov qword ptr [rbp - 64], rax
	mov r15b, 1
	xor ebx, ebx
	xor r13d, r13d
	xor r12d, r12d
	jmp .L2d9b0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L2d880:
	movzx ecx, byte ptr [r13 + 1]
	cmp ecx, 95
	je .L2d82d
	test cl, cl
	js .L2d82d
	lea edx, [rcx - 58]
	cmp dl, -11
	ja .L2d82d
	mov edx, ecx
	and dl, -33
	add dl, -91
	cmp dl, -27
	ja .L2d82d
	cmp ecx, 39
	je .L2d82d
	cmp ecx, 45
	je .L2d82d
	cmp ecx, 126
	je .L2d82d
	test rsi, rsi
	je .L2da87
	movzx ecx, byte ptr [r13 - 1]
	cmp ecx, 95
	je .L2d82d
	test cl, cl
	js .L2d82d
	lea edx, [rcx - 58]
	cmp dl, -11
	ja .L2d82d
	mov edx, ecx
	and dl, -33
	add dl, -91
	cmp dl, -27
	ja .L2d82d
	cmp ecx, 39
	je .L2d82d
	cmp ecx, 45
	je .L2d82d
	cmp ecx, 126
	je .L2d82d
	mov rdx, rsi
	cmp rsi, 1
	je .L2d940
	mov rdx, rsi
	cmp cl, 32
	jne .L2d940
	movzx ecx, byte ptr [r13 - 2]
	add cl, -48
	mov rdx, rsi
	cmp cl, 10
	jb .L2d82d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2d940:
	movzx ecx, byte ptr [r12 + rdx - 1]
	cmp ecx, 32
	jne .L2da7e
	dec rdx
	jne .L2d940
	jmp .L2da87
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L2d960:
	mov rdi, r12
	mov rsi, r14
	mov edx, ebx
	call match_key_name_at_position
	test rax, rax
	je .L2d993
	mov rbx, rax
	mov qword ptr [rbp - 64], rdx
	mov rdi, rax
	call strlen
	mov r14, rax
	mov r12b, 1
	xor r13d, r13d
	xor r15d, r15d
	mov qword ptr [rbp - 48], rbx
	jmp .L2d9b0
.L2d993:
	mov r14d, 1
	xor ebx, ebx
	xor r13d, r13d
	xor r15d, r15d
	xor r12d, r12d
	mov eax, 1
	mov qword ptr [rbp - 64], rax
	nop dword ptr [rax]
.L2d9b0:
	mov rcx, qword ptr [rbp - 104]
	mov rdx, r14
	add r14, rcx
	cmp r14, qword ptr [rbp - 112]
	jae .L2db3a
	mov rax, qword ptr [rbp - 56]
	lea rdi, [rax + rcx]
	mov rsi, qword ptr [rbp - 48]
	mov qword ptr [rbp - 48], rdx
	call memcpy_import
	test r12b, r12b
	jne .L2d750
	xor ecx, ecx
	jmp .L2d756
.L2d9e9:
	xor r15d, r15d
	jmp .L2da05
	.byte 0x66,0x90
.L2d9f0:
	add r15, 24
	cmp r15, 288
	mov rsi, qword ptr [rbp - 72]
	je .L2d820
.L2da05:
	lea rax, [rip + data_1be3c0]
	mov r14, qword ptr [r15 + rax + 8]
	mov rdi, r14
	call strlen
	cmp rax, rbx
	jne .L2d9f0
	mov rdi, r14
	mov rsi, r13
	mov rdx, rbx
	call memcmp
	test eax, eax
	jne .L2d9f0
	test r15, r15
	mov rsi, qword ptr [rbp - 72]
	je .L2da68
.L2da39:
	lea rbx, [rip + data_1be3c0]
	mov edi, dword ptr [r15 + rbx + 4]
	call mark_key_read_by_mods
	mov rdi, qword ptr [r15 + rbx + 16]
	mov qword ptr [rbp - 48], rdi
	call strlen
	mov rdi, r14
	mov r14, rax
	call strlen
	jmp .L2db1e
.L2da68:
	test rsi, rsi
	jne .L2d820
	cmp byte ptr [r12 + rbx], 0
	jne .L2d820
	jmp .L2da39
.L2da7e:
	cmp ecx, 43
	je .L2d82d
.L2da87:
	movzx ebx, al
	lea eax, [rbx - 65]
	cmp eax, 24
	ja .L2dab8
	mov ecx, 25165827
	bt ecx, eax
	jb .L2d82d
	cmp eax, 7
	jne .L2dab8
	mov edi, 72
	call mark_key_read_by_mods
	lea rax, [rip + text_data_1be510]
	jmp .L2db09
.L2dab8:
	mov r14, r13
	mov rdi, r12
	call is_key_name_standalone
	mov rsi, qword ptr [rbp - 72]
	test al, al
	je .L2d82d
	mov rdi, r12
	call is_button_word_at_end
	test al, al
	je .L2dae2
	mov edi, ebx
	call mark_key_read_by_mods
.L2dae2:
	mov edi, ebx
	call find_slot_of_key
	test eax, eax
	mov r13, r14
	mov rsi, qword ptr [rbp - 72]
	js .L2d82d
	mov eax, eax
	lea rax, [rax + 2*rax]
	lea rcx, [rip + data_1be3c0]
	lea rax, [rcx + 8*rax]
.L2db09:
	mov rdi, qword ptr [rax + 16]
	mov qword ptr [rbp - 48], rdi
	call strlen
	mov r14, rax
	mov eax, 1
.L2db1e:
	mov qword ptr [rbp - 64], rax
	mov r13b, 1
	xor ebx, ebx
	xor r15d, r15d
	xor r12d, r12d
	jmp .L2d9b0
.L2db32:
	xor r12d, r12d
	jmp .L2dbc3
.L2db3a:
	mov r12, qword ptr [rbp - 88]
	jmp .L2dbc3
.L2db43:
	test r15b, 1
	cmovne r12, qword ptr [rbp - 56]
	test cl, cl
	je .L2dbba
	test r14, r14
	je .L2db82
	mov rax, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 48]
	lea rbx, [rcx + rax]
	add rbx, -3
	xor r14d, r14d
	mov rax, qword ptr [rbp - 56]
	.byte 0x0f,0x1f,0x40,0x00
.L2db70:
	cmp byte ptr [rax + rbx + 2], 32
	jne .L2db87
	dec rbx
	cmp rbx, -3
	jne .L2db70
	jmp .L2dbba
.L2db82:
	xor r14d, r14d
	jmp .L2dbba
.L2db87:
	lea r15, [rbx + 3]
	mov r14d, 1
	cmp r15, 2
	jb .L2dbba
	mov rax, qword ptr [rbp - 56]
	lea rdi, [rax + rbx]
	inc rdi
	lea rsi, [rip + text_data_161f5b]
	mov edx, 2
	call memcmp
	test eax, eax
	je .L2dbd5
	mov r14, r15
.L2dbba:
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rax + r14], 0
.L2dbc3:
	mov rax, r12
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L2dbd5:
	xor r14d, r14d
	cmp rbx, -1
	je .L2dbba
	mov rax, qword ptr [rbp - 56]
.L2dbe2:
	cmp byte ptr [rax + rbx], 32
	jne .L2dbf0
	add rbx, -1
	jb .L2dbe2
	jmp .L2dbba
.L2dbf0:
	inc rbx
	mov r14, rbx
	jmp .L2dbba
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size rewrite_key_prompts_in_text, . - rewrite_key_prompts_in_text
.endif

// Looks at the characters around a single letter to judge if it names a key.
.ifndef FROM_C_is_key_name_standalone
	.section .text.is_key_name_standalone,"ax",@progbits
	.globl is_key_name_standalone
	.type is_key_name_standalone,@function
is_key_name_standalone:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rsi, rsi
	je .L2dc1b
	movzx r14d, byte ptr [rdi + rsi - 1]
	jmp .L2dc1e
.L2dc1b:
	xor r14d, r14d
.L2dc1e:
	movzx r15d, byte ptr [rdi + rsi + 1]
	mov bl, 1
	mov eax, r14d
	or al, r15b
	je .L2dcad
	cmp r14b, 91
	jne .L2dc3a
	cmp r15b, 93
	je .L2dcad
.L2dc3a:
	cmp r14b, 40
	jne .L2dc46
	cmp r15b, 41
	je .L2dcad
.L2dc46:
	mov r12, rdi
	mov r13, rsi
	call is_button_word_at_end
	test al, al
	jne .L2dcad
	cmp r15b, 58
	jne .L2dcab
	cmp byte ptr [r12 + r13 + 2], 32
	jne .L2dcab
	movzx edi, byte ptr [r12 + r13 + 3]
	lea eax, [rdi - 58]
	cmp al, -10
	setb al
	mov ecx, edi
	and cl, -33
	add cl, -91
	cmp cl, -26
	setb cl
	test dil, dil
	setns dl
	cmp dil, 95
	setne sil
	add dil, -48
	xor ebx, ebx
	cmp dil, 10
	jb .L2dcad
	and dl, al
	and dl, cl
	and sil, dl
	jne .L2dcad
	test r14b, -33
	sete bl
	jmp .L2dcad
.L2dcab:
	xor ebx, ebx
.L2dcad:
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
	.size is_key_name_standalone, . - is_key_name_standalone
.endif

// Recognizes arrows and key names at a position and returns the button text.
.ifndef FROM_C_match_key_name_at_position
	.section .text.match_key_name_at_position,"ax",@progbits
	.globl match_key_name_at_position
	.type match_key_name_at_position,@function
match_key_name_at_position:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r13, rsi
	mov r14, rdi
	add rdi, rsi
	movzx r8d, byte ptr [r14 + rsi]
	cmp r8b, -30
	jne .L2dd5a
	xor eax, eax
	cmp byte ptr [rdi + 1], -122
	mov ecx, 0
	jne .L2e50c
	movzx ecx, byte ptr [r14 + r13 + 2]
	and cl, -4
	xor eax, eax
	cmp cl, -112
	jne .L2e3da
	mov rcx, r13
	nop dword ptr [rax]
.L2dd10:
	mov rbx, rcx
	add rbx, 3
	mov rcx, rbx
	jmp .L2dd23
	.byte 0x0f,0x1f,0x40,0x00
.L2dd20:
	inc rcx
.L2dd23:
	movzx edx, byte ptr [r14 + rcx]
	cmp edx, 47
	je .L2dd20
	cmp edx, 32
	je .L2dd20
	inc eax
	cmp dl, -30
	jne .L2dd4f
	cmp byte ptr [r14 + rcx + 1], -122
	jne .L2dd4f
	movzx edx, byte ptr [r14 + rcx + 2]
	and dl, -4
	cmp dl, -112
	je .L2dd10
.L2dd4f:
	cmp eax, 2
	setb cl
	jmp .L2e3de
.L2dd5a:
	lea esi, [r8 - 91]
	xor eax, eax
	mov ecx, 0
	cmp sil, -26
	jb .L2e50c
	mov dword ptr [rbp - 60], edx
	mov rax, r13
	neg rax
	mov qword ptr [rbp - 128], rax
	lea rax, [r14 + r13]
	dec rax
	mov qword ptr [rbp - 120], rax
	lea rax, [r14 - 1]
	mov qword ptr [rbp - 48], rax
	lea rcx, [rip + text_pointer_1be530]
	lea r12, [rip + jpt_2DEE8]
	mov rax, rcx
	xor ebx, ebx
	mov qword ptr [rbp - 104], rdi
	mov qword ptr [rbp - 136], r8
	jmp .L2ddd0
	nop
.L2ddb0:
	lea rcx, [rip + text_pointer_1be530]
	lea rax, [rbx + rcx]
	add rax, 32
	add rbx, 32
	cmp rbx, 1120
	je .L2e3d1
.L2ddd0:
	mov qword ptr [rbp - 96], rax
	mov r15, qword ptr [rbx + rcx]
	mov rdi, r15
	call strlen
	mov r8, qword ptr [rbp - 136]
	mov rdi, qword ptr [rbp - 104]
	cmp r8b, byte ptr [r15]
	jne .L2ddb0
	test r8b, r8b
	je .L2de12
	xor ecx, ecx
	mov edx, r8d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L2de00:
	cmp byte ptr [rdi + rcx], dl
	jne .L2ddb0
	movzx edx, byte ptr [r15 + rcx + 1]
	inc rcx
	test dl, dl
	jne .L2de00
.L2de12:
	test r13, r13
	je .L2de54
	movzx ecx, byte ptr [rdi - 1]
	test cl, cl
	js .L2ddb0
	mov edx, ecx
	and dl, -33
	add dl, -65
	cmp dl, 26
	jb .L2ddb0
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L2ddb0
	add ecx, -39
	cmp ecx, 56
	ja .L2de54
	movabs rdx, 72057594037928001
	bt rdx, rcx
	jb .L2ddb0
.L2de54:
	movzx ecx, byte ptr [rdi + rax]
	test cl, cl
	js .L2ddb0
	mov edx, ecx
	and dl, -33
	add dl, -65
	cmp dl, 26
	jb .L2ddb0
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L2ddb0
	add ecx, -39
	cmp ecx, 56
	ja .L2de99
	movabs rdx, 72057594037928001
	bt rdx, rcx
	jb .L2ddb0
.L2de99:
	mov qword ptr [rbp - 56], rax
	mov rdi, r15
	call strlen
	mov rdi, qword ptr [rbp - 104]
	add rax, rdi
	mov r15, -1
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2dec0:
	movzx ecx, byte ptr [rax + r15 + 1]
	inc r15
	cmp ecx, 32
	je .L2dec0
	mov rax, qword ptr [rbp - 96]
	movzx r9d, byte ptr [rax + 8]
	cmp r9, 4
	ja .L2ddb0
	movsxd rax, dword ptr [r12 + 4*r9]
	add rax, r12
	jmp rax
	mov rdi, r14
	mov rsi, r13
	mov r12, r9
	call is_button_word_at_end
	mov r9, r12
	lea r12, [rip + jpt_2DEE8]
	test al, al
	jne .L2e3c8
	test r13, r13
	je .L2e044
	mov rcx, qword ptr [rbp - 48]
	xor eax, eax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L2df20:
	cmp byte ptr [rcx + r13], 32
	jne .L2e046
	inc rax
	dec rcx
	cmp r13, rax
	jne .L2df20
	mov rax, r13
	jmp .L2e046
	test r13, r13
	je .L2dffe
	mov rax, qword ptr [rbp - 48]
	xor ecx, ecx
	nop dword ptr [rax]
.L2df50:
	cmp byte ptr [rax + r13], 32
	jne .L2e000
	inc rcx
	dec rax
	cmp r13, rcx
	jne .L2df50
	mov rcx, r13
	jmp .L2e000
	xor eax, eax
	test r13, r13
	je .L2e2b4
	mov rdx, qword ptr [rbp - 128]
	mov rsi, qword ptr [rbp - 120]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2df90:
	cmp byte ptr [rsi + rax], 32
	jne .L2e2b1
	dec rax
	cmp rdx, rax
	jne .L2df90
	mov rax, r13
	jmp .L2e2b4
	cmp ecx, 43
	je .L2dfb9
	cmp ecx, 58
	jne .L2dfcc
	jmp .L2e3c8
.L2dfb9:
	cmp byte ptr [rdi], -62
	jne .L2e3c8
	cmp byte ptr [rdi + 1], -73
	jne .L2e3c8
.L2dfcc:
	test r13, r13
	je .L2e094
	mov rdx, qword ptr [rbp - 48]
	xor eax, eax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L2dfe0:
	cmp byte ptr [rdx + r13], 32
	jne .L2e096
	inc rax
	dec rdx
	cmp r13, rax
	jne .L2dfe0
	mov rax, r13
	jmp .L2e096
.L2dffe:
	xor ecx, ecx
.L2e000:
	movzx eax, byte ptr [r14]
	mov rdx, r14
	test al, al
	je .L2ddb0
	nop
.L2e010:
	mov rsi, -1
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e020:
	cmp byte ptr [rdx + rsi + 1], 32
	lea rsi, [rsi + 1]
	je .L2e020
	cmp rsi, 3
	jae .L2e0e4
	cmp byte ptr [rdx + 1], 0
	lea rdx, [rdx + 1]
	jne .L2e010
	jmp .L2ddb0
.L2e044:
	xor eax, eax
.L2e046:
	cmp byte ptr [r14], 0
	mov rcx, r14
	je .L2ddb0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e060:
	mov rdx, -1
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e070:
	cmp byte ptr [rcx + rdx + 1], 32
	lea rdx, [rdx + 1]
	je .L2e070
	cmp rdx, 3
	jae .L2e327
	cmp byte ptr [rcx + 1], 0
	lea rcx, [rcx + 1]
	jne .L2e060
	jmp .L2ddb0
.L2e094:
	xor eax, eax
.L2e096:
	cmp byte ptr [r14], 0
	mov rdx, r14
	je .L2ddb0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e0b0:
	mov rsi, -1
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e0c0:
	cmp byte ptr [rdx + rsi + 1], 32
	lea rsi, [rsi + 1]
	je .L2e0c0
	cmp rsi, 3
	jae .L2e36b
	cmp byte ptr [rdx + 1], 0
	lea rdx, [rdx + 1]
	jne .L2e0b0
	jmp .L2ddb0
.L2e0e4:
	cmp rcx, r13
	je .L2e0f3
	cmp rcx, 3
	jb .L2ddb0
.L2e0f3:
	mov r9, r14
	xor r10d, r10d
	mov qword ptr [rbp - 72], r13
	mov qword ptr [rbp - 112], rbx
	jmp .L2e122
.L2e103:
	mov r10, qword ptr [rbp - 88]
	movzx eax, byte ptr [r14 + r10 + 1]
	inc r10
	inc r9
	mov r13, qword ptr [rbp - 72]
	lea r12, [rip + jpt_2DEE8]
	mov rbx, qword ptr [rbp - 112]
.L2e122:
	lea r11, [r14 + r10]
	cmp al, -30
	je .L2e136
	movzx eax, al
	test eax, eax
	jne .L2e1a0
	jmp .L2ddb0
.L2e136:
	cmp byte ptr [r11 + 1], -122
	jne .L2e1a0
	movzx eax, byte ptr [r14 + r10 + 2]
	and al, -4
	cmp al, -112
	jne .L2e1a0
	xor eax, eax
	mov rcx, r10
.L2e14e:
	mov rdx, rcx
	add rdx, 3
	mov rcx, rdx
	jmp .L2e163
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L2e160:
	inc rcx
.L2e163:
	movzx esi, byte ptr [r14 + rcx]
	cmp esi, 47
	je .L2e160
	cmp esi, 32
	je .L2e160
	inc eax
	cmp sil, -30
	jne .L2e192
	cmp byte ptr [r14 + rcx + 1], -122
	jne .L2e192
	movzx esi, byte ptr [r14 + rcx + 2]
	and sil, -4
	cmp sil, -112
	je .L2e14e
.L2e192:
	cmp rdx, r10
	je .L2e1a0
	cmp eax, 2
	jae .L2e4e3
.L2e1a0:
	mov qword ptr [rbp - 80], r11
	mov qword ptr [rbp - 88], r10
	xor r13d, r13d
	jmp .L2e1c1
	nop dword ptr [rax]
.L2e1b0:
	add r13, 32
	cmp r13, 1120
	je .L2e103
.L2e1c1:
	lea r12, [rip + text_pointer_1be530]
	mov r15, qword ptr [r13 + r12]
	mov rdi, r15
	mov rbx, r9
	call strlen
	mov r9, rbx
	movzx ecx, byte ptr [r13 + r12 + 8]
	or ecx, 2
	cmp ecx, 3
	je .L2e1b0
	movzx ecx, byte ptr [r15]
	test cl, cl
	je .L2e213
	xor edx, edx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e200:
	cmp byte ptr [r9 + rdx], cl
	jne .L2e1b0
	movzx ecx, byte ptr [r15 + rdx + 1]
	inc rdx
	test cl, cl
	jne .L2e200
.L2e213:
	cmp qword ptr [rbp - 88], 0
	je .L2e25f
	mov rcx, qword ptr [rbp - 80]
	movzx ecx, byte ptr [rcx - 1]
	test cl, cl
	js .L2e1b0
	mov edx, ecx
	and dl, -33
	add dl, -65
	cmp dl, 26
	jb .L2e1b0
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L2e1b0
	add ecx, -39
	cmp ecx, 56
	ja .L2e25f
	movabs rdx, 72057594037928001
	bt rdx, rcx
	jb .L2e1b0
.L2e25f:
	mov rcx, qword ptr [rbp - 80]
	movzx eax, byte ptr [rcx + rax]
	test al, al
	js .L2e1b0
	mov ecx, eax
	and cl, -33
	add cl, -65
	cmp cl, 26
	jb .L2e1b0
	lea ecx, [rax - 48]
	cmp cl, 10
	jb .L2e1b0
	add eax, -39
	cmp eax, 56
	ja .L2e41c
	movabs rcx, 72057594037928001
	bt rcx, rax
	jb .L2e1b0
	jmp .L2e41c
.L2e2b1:
	neg rax
.L2e2b4:
	cmp byte ptr [r14], 0
	mov rdx, r14
	je .L2ddb0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e2d0:
	mov rsi, -1
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e2e0:
	cmp byte ptr [rdx + rsi + 1], 32
	lea rsi, [rsi + 1]
	je .L2e2e0
	cmp rsi, 3
	jae .L2e300
	cmp byte ptr [rdx + 1], 0
	lea rdx, [rdx + 1]
	jne .L2e2d0
	jmp .L2ddb0
.L2e300:
	cmp rax, r13
	je .L2e30f
	cmp rax, 3
	jb .L2ddb0
.L2e30f:
	cmp r15, 2
	ja .L2e3c8
	cmp cl, 43
	jne .L2ddb0
	jmp .L2e3c8
.L2e327:
	cmp rax, r13
	je .L2e336
	cmp rax, 3
	jb .L2ddb0
.L2e336:
	cmp r15, 2
	ja .L2e3c8
	test r15, r15
	je .L2ddb0
	test r13, r13
	je .L2e39e
	mov rcx, qword ptr [rbp - 48]
	xor eax, eax
.L2e354:
	cmp byte ptr [rcx + r13], 32
	jne .L2e3a0
	inc rax
	dec rcx
	cmp r13, rax
	jne .L2e354
	mov rax, r13
	jmp .L2e3a0
.L2e36b:
	cmp rax, r13
	sete dl
	cmp rax, 3
	setae al
	test r15, r15
	je .L2ddb0
	or dl, al
	je .L2ddb0
	test cl, cl
	js .L2e3c8
	and cl, -33
	add cl, -65
	cmp cl, 26
	jae .L2ddb0
	jmp .L2e3c8
.L2e39e:
	xor eax, eax
.L2e3a0:
	mov rcx, r13
	sub rcx, rax
	cmp rcx, 2
	jb .L2ddb0
	cmp byte ptr [r14 + rcx - 2], -62
	jne .L2ddb0
	cmp byte ptr [r14 + rcx - 1], -73
	jne .L2ddb0
.L2e3c8:
	cmp r9b, 4
	sete bl
	jmp .L2e422
.L2e3d1:
	xor ecx, ecx
	xor eax, eax
	jmp .L2e50c
.L2e3da:
	mov cl, 1
	xor ebx, ebx
.L2e3de:
	xor eax, eax
	test cl, cl
	jne .L2e50a
	mov ecx, 0
	sub rbx, r13
	je .L2e50c
	mov edi, 38
	call find_slot_of_key
	test eax, eax
	lea rcx, [rip + aDPad]
	lea rax, [rip + aTouchDPad]
	cmovs rax, rcx
	mov rcx, rbx
	jmp .L2e50c
.L2e41c:
	xor ebx, ebx
	mov r13, qword ptr [rbp - 72]
.L2e422:
	mov r12, qword ptr [rbp - 96]
	mov r15d, dword ptr [r12 + 12]
	mov edi, r15d
	call find_slot_of_key
	test eax, eax
	js .L2e451
	cmp r15d, 38
	jne .L2e4c7
	lea rax, [rip + aTouchDPad]
	mov rcx, qword ptr [rbp - 56]
	jmp .L2e50c
.L2e451:
	test bl, bl
	mov rcx, qword ptr [rbp - 56]
	je .L2e4d8
	mov rax, r13
	jmp .L2e46f
.L2e45e:
	cmp rcx, 5
	jae .L2e4ea
.L2e468:
	add rax, -2
.L2e46c:
	inc rax
.L2e46f:
	movzx ecx, byte ptr [r14 + rax]
	cmp ecx, 32
	je .L2e47f
	test ecx, ecx
	jne .L2e46c
	jmp .L2e4ed
.L2e47f:
	mov rcx, -2
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e490:
	inc rcx
	cmp byte ptr [r14 + rax], 32
	lea rax, [rax + 1]
	je .L2e490
	inc rcx
	cmp rcx, 3
	jb .L2e468
	cmp byte ptr [r14 + rax - 1], -62
	jne .L2e45e
	cmp byte ptr [r14 + rax], -73
	jne .L2e45e
.L2e4b6:
	lea rcx, [rax + 1]
	cmp byte ptr [r14 + rax + 1], 32
	mov rax, rcx
	je .L2e4b6
	jmp .L2e4f0
.L2e4c7:
	mov edi, eax
	call get_button_map_entry
	mov rax, qword ptr [rax + 16]
	mov rcx, qword ptr [rbp - 56]
	jmp .L2e50c
.L2e4d8:
	movzx eax, byte ptr [rbp - 60]
	mov rax, qword ptr [r12 + 8*rax + 16]
	jmp .L2e50c
.L2e4e3:
	xor ebx, ebx
	jmp .L2e422
.L2e4ea:
	dec rax
.L2e4ed:
	mov rcx, rax
.L2e4f0:
	sub rcx, r13
	test r13, r13
	jne .L2e4ff
	cmp byte ptr [r14 + rcx], 0
	je .L2e508
.L2e4ff:
	lea rax, [rip + data_15b0c2]
	jmp .L2e50c
.L2e508:
	xor eax, eax
.L2e50a:
	xor ecx, ecx
.L2e50c:
	mov rdx, rcx
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size match_key_name_at_position, . - match_key_name_at_position
.endif

// Tells whether a name ends with the given extension, ignoring case.
.ifndef FROM_C_has_file_extension
	.section .text.has_file_extension,"ax",@progbits
	.globl has_file_extension
	.type has_file_extension,@function
has_file_extension:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	call strlen
	mov r15, rax
	mov rdi, rbx
	call strlen
	cmp r15, rax
	jae .L53566
	xor eax, eax
	jmp .L5357c
.L53566:
	add r14, r15
	sub r14, rax
	mov rdi, r14
	mov rsi, rbx
	call strstr
	test eax, eax
	sete al
.L5357c:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size has_file_extension, . - has_file_extension
.endif

// Compares two module names ignoring folders, case and the .dll ending.
.ifndef FROM_C_is_same_dll_name
	.section .text.is_same_dll_name,"ax",@progbits
	.globl is_same_dll_name
	.type is_same_dll_name,@function
is_same_dll_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rsi
	mov rbx, rdi
	lea rax, [rdi + 1]
.L53ad8:
	movzx ecx, byte ptr [rax - 1]
	cmp ecx, 47
	je .L53aec
	cmp ecx, 92
	je .L53aec
	test ecx, ecx
	jne .L53aef
	jmp .L53af4
.L53aec:
	mov rbx, rax
.L53aef:
	inc rax
	jmp .L53ad8
.L53af4:
	lea rax, [r14 + 1]
.L53af8:
	movzx ecx, byte ptr [rax - 1]
	cmp ecx, 47
	je .L53b0c
	cmp ecx, 92
	je .L53b0c
	test ecx, ecx
	jne .L53b0f
	jmp .L53b14
.L53b0c:
	mov r14, rax
.L53b0f:
	inc rax
	jmp .L53af8
.L53b14:
	mov rdi, r14
	mov esi, 46
	call strchr
	test rax, rax
	je .L53b38
	mov rdi, rbx
	mov rsi, r14
.L53b2c:
	call strstr
	test eax, eax
	sete al
	jmp .L53b57
.L53b38:
	mov rdi, r14
	call strlen
	mov r15, rax
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	call strcasecmp
	test eax, eax
	je .L53b62
	xor eax, eax
.L53b57:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L53b62:
	add rbx, r15
	lea rsi, [rip + aDll]
	mov rdi, rbx
	jmp .L53b2c
	.size is_same_dll_name, . - is_same_dll_name
.endif

// Computes the one-at-a-time hash of a name ignoring case.
.ifndef FROM_C_hash_name_lowercase
	.section .text.hash_name_lowercase,"ax",@progbits
	.globl hash_name_lowercase
	.type hash_name_lowercase,@function
hash_name_lowercase:
	push rbp
	mov rbp, rsp
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	mov cl, byte ptr [rdi]
	test cl, cl
	je .L5411c
	push rbp
	mov rbp, rsp
	inc rdi
	xor eax, eax
.L540e7:
	lea edx, [rcx - 65]
	lea esi, [rcx + 32]
	cmp dl, 26
	movzx ecx, cl
	movzx edx, sil
	cmovae edx, ecx
	movzx ecx, dl
	add ecx, eax
	mov edx, ecx
	shl edx, 10
	add edx, ecx
	mov eax, edx
	shr eax, 6
	xor eax, edx
	mov cl, byte ptr [rdi]
	inc rdi
	test cl, cl
	jne .L540e7
	lea eax, [rax + 8*rax]
	pop rbp
	jmp .L5411e
.L5411c:
	xor eax, eax
.L5411e:
	mov ecx, eax
	shr ecx, 11
	xor ecx, eax
	mov eax, ecx
	shl eax, 15
	add eax, ecx
	ret
	.size hash_name_lowercase, . - hash_name_lowercase
.endif

// Unsure: scans up to 16 characters of a name and counts odd ones.
.ifndef FROM_C_is_likely_hex_or_code_name
	.section .text.is_likely_hex_or_code_name,"ax",@progbits
	.globl is_likely_hex_or_code_name
	.type is_likely_hex_or_code_name,@function
is_likely_hex_or_code_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15b, byte ptr [rdi]
	test r15b, r15b
	je .L55723
	mov rbx, rdi
	mov dword ptr [rbp - 48], 0
	mov r12d, 1
	mov dword ptr [rbp - 44], 0
	xor r14d, r14d
	xor r13d, r13d
.L5567f:
	cmp r12, 16
	je .L5571f
	movsx esi, r15b
	mov edx, 12
	lea rdi, [rip + aIkbwcsfhv0x]
	call snprintf
	test rax, rax
	je .L5571f
	movzx eax, r15b
	cmp eax, 85
	jle .L556c3
	cmp eax, 86
	je .L556de
	cmp eax, 88
	je .L556d9
	cmp eax, 102
	jne .L556e9
	cmp r14d, 7
	jle .L556e4
	jmp .L556f4
.L556c3:
	cmp eax, 48
	je .L556d9
	cmp eax, 72
	jne .L556e9
	cmp r13d, 4
	jg .L556f9
	add r13d, 2
	jmp .L556fd
.L556d9:
	inc dword ptr [rbp - 48]
	jmp .L556fd
.L556de:
	cmp r14d, 7
	jg .L5571f
.L556e4:
	inc r14d
	jmp .L556fd
.L556e9:
	cmp r13d, 5
	jg .L556f4
	inc r13d
	jmp .L556fd
.L556f4:
	inc dword ptr [rbp - 44]
	jmp .L556fd
.L556f9:
	add dword ptr [rbp - 44], 2
.L556fd:
	mov r15b, byte ptr [rbx + r12]
	inc r12
	test r15b, r15b
	jne .L5567f
	cmp dword ptr [rbp - 44], 16
	setl cl
	cmp dword ptr [rbp - 48], 2
	setl al
	and al, cl
	jmp .L55725
.L5571f:
	xor eax, eax
	jmp .L55725
.L55723:
	mov al, 1
.L55725:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_likely_hex_or_code_name, . - is_likely_hex_or_code_name
.endif

// Removes font and bold tags from a text the game returns, using ring buffers.
.ifndef FROM_C_strip_markup_from_game_text
	.section .text.strip_markup_from_game_text,"ax",@progbits
	.globl strip_markup_from_game_text
	.type strip_markup_from_game_text,@function
strip_markup_from_game_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rcx, rdi
	mov rax, qword ptr [rdi]
	mov rax, qword ptr [rax - 8]
	call qword ptr [rax + 24]
	test rax, rax
	je .L5b021
	mov rbx, rax
	lea rsi, [rip + aB]
	mov rdi, rax
	call import_thunk_libc_1b8
	mov r15, rbx
	test rax, rax
	je .L5b13c
	mov r12, rax
	lea rsi, [rip + aB_0]
	mov rdi, rax
	call import_thunk_libc_1b8
	mov r15, rbx
	test rax, rax
	je .L5b13c
	mov r14, rax
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 80], r12
	lea r13, [r12 + 3]
	cmp r13, rax
	jae .L5b139
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 48], 0
.L5aed8:
	cmp byte ptr [r13], 60
	jne .L5af32
.L5aedf:
	mov rdi, r13
	cmp r13, r14
	jae .L5af06
	lea rax, [rdi + r14]
	sub rax, r13
	mov rcx, r14
	sub rcx, r13
.L5aef4:
	cmp byte ptr [r13], 62
	je .L5af06
	inc r13
	dec rcx
	jne .L5aef4
	mov r13, rax
.L5af06:
	inc r13
	cmp r13, r14
	jae .L5b028
	cmp byte ptr [r13], 60
	je .L5aedf
	mov edx, 5
	lea rsi, [rip + aFont]
	call strncmp
	test eax, eax
	sete al
	mov dword ptr [rbp - 52], eax
.L5af32:
	mov r15, r13
	mov rsi, r13
	cmp r13, r14
	jae .L5af5f
	lea rax, [r15 + r14]
	sub rax, rsi
	mov rcx, r14
	sub rcx, rsi
	mov r13, r15
.L5af4d:
	cmp byte ptr [r13], 60
	je .L5af5f
	inc r13
	dec rcx
	jne .L5af4d
	mov r13, rax
.L5af5f:
	cmp r15, r13
	jae .L5afc3
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 64], r15
.L5af6c:
	mov r12d, 6
	mov edx, 6
	mov rdi, r15
	lea rsi, [rip + aNbsp]
	call strncmp
	test eax, eax
	je .L5afbb
	movzx eax, byte ptr [r15]
	mov r12d, 1
	cmp eax, 31
	jle .L5afaa
	cmp eax, 124
	je .L5afb6
	cmp eax, 73
	je .L5afb6
	cmp eax, 32
	je .L5afbb
	jmp .L5afce
.L5afaa:
	cmp eax, 10
	je .L5afbb
	cmp eax, 13
	je .L5afbb
	jmp .L5afce
.L5afb6:
	mov al, 1
	mov dword ptr [rbp - 48], eax
.L5afbb:
	add r15, r12
	cmp r15, r13
	jb .L5af6c
.L5afc3:
	cmp r13, r14
	jb .L5aed8
	jmp .L5b028
.L5afce:
	cmp byte ptr [rbp - 44], 0
	jne .L5b139
	cmp byte ptr [rbp - 52], 0
	je .L5b139
	mov r15, r13
	sub r15, qword ptr [rbp - 72]
	cmp r15, 3
	ja .L5b139
	mov edx, 7
	mov rdi, r13
	lea rsi, [rip + aFont_0]
	call strncmp
	test eax, eax
	jne .L5b139
	lea rdi, [rbp - 44]
	mov rsi, qword ptr [rbp - 64]
	mov rdx, r15
	call memcpy_import
	jmp .L5afc3
.L5b021:
	xor ebx, ebx
	jmp .L5b1ba
.L5b028:
	test byte ptr [rbp - 48], 1
	je .L5b139
	cmp byte ptr [rbp - 44], 0
	je .L5b139
	lea rsi, [rbp - 112]
	mov edx, 32
	lea r15, [rbp - 44]
	mov rdi, r15
	xor ecx, ecx
	call forward_four_argument_search
	cmp rax, r15
	mov r13, qword ptr [rbp - 80]
	je .L5b139
	mov r12, rax
	mov rdi, rax
	call strlen
	mov r15, rax
	lea rdi, [rbp - 44]
	call strlen
	inc rax
	cmp r15, rax
	jbe .L5b139
	sub r13, rbx
	cmp r13, 767
	ja .L5b139
	lea r15, [rip + text_data_2d4740]
	mov rdi, r15
	mov rsi, rbx
	mov rdx, r13
	call memcpy_import
	cmp r13, 764
	ja .L5b139
	mov rax, r13
	add r13, 3
	mov byte ptr [rax + r15 + 2], 62
	mov word ptr [rax + r15], 25148
.L5b0c9:
	movzx ecx, byte ptr [r12]
	cmp ecx, 43
	je .L5b0ea
	test ecx, ecx
	je .L5b10c
	lea rax, [r13 + 1]
	cmp rax, 767
	ja .L5b139
	mov byte ptr [r13 + r15], cl
	jmp .L5b104
.L5b0ea:
	lea rax, [r13 + 3]
	cmp rax, 767
	ja .L5b139
	mov byte ptr [r13 + r15 + 2], 32
	mov word ptr [r13 + r15], 11040
.L5b104:
	inc r12
	mov r13, rax
	jmp .L5b0c9
.L5b10c:
	mov rdi, r14
	call strlen
	lea r12, [rax + r13]
	cmp r12, 768
	jae .L5b139
	add r13, r15
	mov rdi, r13
	mov rsi, r14
	mov rdx, rax
	call memcpy_import
	mov byte ptr [r15 + r12], 0
	jmp .L5b13c
.L5b139:
	mov r15, rbx
.L5b13c:
	mov eax, dword ptr [rip + text_int_2d4730]
	lea rsi, [rax + 2*rax]
	shl rsi, 8
	lea r14, [rip + text_data_2d2f30]
	add rsi, r14
	mov edx, 768
	mov rdi, r15
	xor ecx, ecx
	call forward_four_argument_search
	lea rcx, [rip + text_data_2d4740]
	cmp rax, rcx
	jne .L5b1a1
	mov eax, dword ptr [rip + text_int_2d4730]
	lea rax, [rax + 2*rax]
	shl rax, 8
	add r14, rax
	lea r15, [rip + text_data_2d4740]
	mov rdi, r15
	call strlen
	lea rdx, [rax + 1]
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	mov rax, r14
.L5b1a1:
	cmp rax, rbx
	je .L5b1ba
	mov ecx, dword ptr [rip + text_int_2d4730]
	inc ecx
	and ecx, 7
	mov dword ptr [rip + text_int_2d4730], ecx
	mov rbx, rax
.L5b1ba:
	mov rax, rbx
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size strip_markup_from_game_text, . - strip_markup_from_game_text
.endif

// Computes a 64-bit hash of a string.
.ifndef FROM_C_hash_text_key
	.section .text.hash_text_key,"ax",@progbits
	.globl hash_text_key
	.type hash_text_key,@function
hash_text_key:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	test byte ptr [rdi], 1
	jne .L6606a
	mov rax, qword ptr [rdi + 16]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [rdi]
	movaps xmmword ptr [rbp - 64], xmm0
	jmp .L6607b
.L6606a:
	mov rdx, qword ptr [rdi + 8]
	mov rsi, qword ptr [rdi + 16]
	lea rdi, [rbp - 64]
	call basic_string_init
.L6607b:
	lea rax, [rbp - 63]
	movzx edi, byte ptr [rax - 1]
	mov ebx, edi
	shr ebx
	and dil, 1
	mov r9, qword ptr [rax + 7]
	mov rcx, qword ptr [rax + 15]
	mov rdx, rcx
	cmove rdx, rax
	mov rsi, r9
	cmove rsi, rbx
	test rsi, rsi
	je .L660da
	xor ecx, ecx
.L660a8:
	mov dil, byte ptr [rdx + rcx]
	lea r8d, [rdi - 65]
	cmp r8b, 25
	ja .L660be
	or dil, 32
	mov byte ptr [rdx + rcx], dil
.L660be:
	inc rcx
	cmp rsi, rcx
	jne .L660a8
	movzx ebx, byte ptr [rbp - 64]
	mov r9, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 48]
	mov edi, ebx
	and dil, 1
	shr ebx
.L660da:
	movabs rsi, -8601547726154366976
	movabs rdx, -8663945395140668459
	test dil, dil
	mov qword ptr [rbp - 72], rcx
	cmovne rax, rcx
	movabs r8, 5545529020109919103
	cmovne rbx, r9
	cmp rbx, 16
	jae .L66118
	xor r15d, r15d
	xor r14d, r14d
	jmp .L661a4
.L66118:
	mov r9, rbx
	shr r9, 4
	movabs r10, 5659660229084708864
	lea r11, [rax + 8]
	xor r14d, r14d
	xor r15d, r15d
.L66133:
	mov rcx, qword ptr [r11 - 8]
	mov r13, qword ptr [r11]
	mov r12, rcx
	imul r12, rdx
	imul rcx, rsi
	shr r12, 33
	or r12, rcx
	imul r12, r8
	xor r12, r14
	rol r12, 27
	add r12, r15
	lea rcx, [r12 + 4*r12]
	lea r14, [r12 + 4*r12]
	add r14, 1390208809
	mov r12, r13
	imul r12, r8
	imul r13, r10
	shr r12, 31
	or r12, r13
	imul r12, rdx
	xor r12, r15
	rol r12, 31
	add rcx, r12
	add rcx, 1390208809
	lea r15, [rcx + 4*rcx]
	add r15, 944331445
	add r11, 16
	dec r9
	jne .L66133
.L661a4:
	mov r11d, ebx
	and r11d, 15
	dec r11
	cmp r11, 14
	ja .L662b7
	mov r9, rbx
	and r9, -16
	xor r10d, r10d
	lea r12, [rip + jpt_661D0]
	movsxd r11, dword ptr [r12 + 4*r11]
	add r11, r12
	jmp r11
	movzx r10d, byte ptr [rax + r9 + 14]
	shl r10, 48
	movzx ecx, byte ptr [rax + r9 + 13]
	shl rcx, 40
	or r10, rcx
	movzx ecx, byte ptr [rax + r9 + 12]
	shl rcx, 32
	xor r10, rcx
	movzx ecx, byte ptr [rax + r9 + 11]
	shl ecx, 24
	xor r10, rcx
	movzx ecx, byte ptr [rax + r9 + 10]
	shl ecx, 16
	xor r10, rcx
	movzx ecx, byte ptr [rax + r9 + 9]
	shl ecx, 8
	xor r10, rcx
	movzx ecx, byte ptr [rax + r9 + 8]
	xor rcx, r10
	movabs r10, 5659660229084708864
	imul r10, rcx
	imul rcx, r8
	shr rcx, 31
	or rcx, r10
	imul rcx, rdx
	xor r15, rcx
	movzx r10d, byte ptr [rax + r9 + 7]
	shl r10, 56
	movzx ecx, byte ptr [rax + r9 + 6]
	shl rcx, 48
	or r10, rcx
	movzx ecx, byte ptr [rax + r9 + 5]
	shl rcx, 40
	xor r10, rcx
	movzx ecx, byte ptr [rax + r9 + 4]
	shl rcx, 32
	xor r10, rcx
	movzx ecx, byte ptr [rax + r9 + 3]
	shl ecx, 24
	xor r10, rcx
	movzx ecx, byte ptr [rax + r9 + 2]
	shl ecx, 16
	xor r10, rcx
	movzx ecx, byte ptr [rax + r9 + 1]
	shl ecx, 8
	xor r10, rcx
	movzx eax, byte ptr [rax + r9]
	xor rax, r10
	imul rdx, rax
	imul rax, rsi
	shr rdx, 33
	or rdx, rax
	imul rdx, r8
	xor r14, rdx
.L662b7:
	test dil, dil
	je .L662c5
	mov rdi, qword ptr [rbp - 72]
	call operator_delete
.L662c5:
	xor r14, rbx
	xor r15, rbx
	add r14, r15
	mov rax, r14
	shr rax, 33
	xor rax, r14
	movabs rcx, -49064778989728563
	imul rax, rcx
	mov rdx, rax
	shr rdx, 33
	xor rdx, rax
	movabs rax, -4265267296055464877
	imul rdx, rax
	mov rsi, rdx
	shr rsi, 33
	xor rsi, rdx
	add r14, r15
	mov rdx, r14
	shr rdx, 33
	xor rdx, r14
	imul rdx, rcx
	mov rcx, rdx
	shr rcx, 33
	xor rcx, rdx
	imul rcx, rax
	mov rax, rcx
	shr rax, 33
	xor rax, rcx
	add rax, rsi
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size hash_text_key, . - hash_text_key
.endif

// Makes a string from a C text and hashes it.
.ifndef FROM_C_hash_picture_name
	.section .text.hash_picture_name,"ax",@progbits
	.globl hash_picture_name
	.type hash_picture_name,@function
hash_picture_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rsi, rdi
	lea r14, [rbp - 40]
	mov rdi, r14
	call string_assign_from_cstring
	mov rdi, r14
	call hash_text_key
	mov rbx, rax
	test byte ptr [r14], 1
	je .L671f9
	mov rdi, qword ptr [rbp - 24]
	call operator_delete
.L671f9:
	mov rax, rbx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	.size hash_picture_name, . - hash_picture_name
.endif

// Returns the length of a text up to a limit.
.ifndef FROM_C_measure_text_length_limited
	.section .text.measure_text_length_limited,"ax",@progbits
	.globl measure_text_length_limited
	.type measure_text_length_limited,@function
measure_text_length_limited:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test rdi, rdi
	je .L6ac3e
.L6ac30:
	cmp byte ptr [rdi + rax], 0
	je .L6ac3e
	inc rax
	cmp rax, rsi
	jbe .L6ac30
.L6ac3e:
	pop rbp
	ret
	.size measure_text_length_limited, . - measure_text_length_limited
.endif

// Copies text into a buffer without cutting a UTF-8 character.
.ifndef FROM_C_copy_text_to_buffer
	.section .text.copy_text_to_buffer,"ax",@progbits
	.globl copy_text_to_buffer
	.type copy_text_to_buffer,@function
copy_text_to_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12d, edx
	mov rbx, rsi
	mov r15, rdi
	call strlen
	mov r14, rax
	test rbx, rbx
	je .L6acb4
	test r12d, r12d
	jle .L6acb4
	mov ecx, r12d
	lea rax, [rcx - 1]
	cmp r14, rcx
	cmovb rax, r14
	cmp rax, r14
	jae .L6ac9e
	test rax, rax
	je .L6ac9e
.L6ac7e:
	mov cl, byte ptr [r15 + rax]
	and cl, -64
	cmp cl, -128
	jne .L6ac9e
	lea r12, [rax - 1]
	cmp r12, r14
	jae .L6aca1
	cmp rax, 1
	mov rax, r12
	jne .L6ac7e
	jmp .L6aca1
.L6ac9e:
	mov r12, rax
.L6aca1:
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r12
	call memcpy_import
	mov byte ptr [rbx + r12], 0
.L6acb4:
	mov eax, r14d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_text_to_buffer, . - copy_text_to_buffer
.endif

// Allocates a copy of a text.
.ifndef FROM_C_duplicate_text
	.section .text.duplicate_text,"ax",@progbits
	.globl duplicate_text
	.type duplicate_text,@function
duplicate_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	call strlen
	mov r14, rax
	inc r14
	mov rdi, r14
	call malloc
	mov r15, rax
	test rax, rax
	je .L6acf6
	mov rdi, r15
	mov rsi, rbx
	mov rdx, r14
	call memcpy_import
.L6acf6:
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size duplicate_text, . - duplicate_text
.endif

// Appends a text to a growing string.
.ifndef FROM_C_append_text_to_builder
	.section .text.append_text_to_builder,"ax",@progbits
	.globl append_text_to_builder
	.type append_text_to_builder,@function
append_text_to_builder:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rsi
	mov rbx, rdi
	mov rdi, rsi
	call strlen
	mov r15, rax
	mov rdi, qword ptr [rbx + 8]
	lea r13, [rax + rdi]
	inc r13
	cmp r13, qword ptr [rbx + 16]
	jbe .L6ad7c
	add r13, r13
	mov rdi, r13
	call malloc
	test rax, rax
	je .L6ad94
	mov r12, rax
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L6ad67
	mov rdx, qword ptr [rbx + 8]
	mov rdi, r12
	mov qword ptr [rbp - 48], rax
	mov rsi, qword ptr [rbp - 48]
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
.L6ad67:
	mov rdi, rax
	call free
	mov qword ptr [rbx], r12
	mov qword ptr [rbx + 16], r13
	mov rdi, qword ptr [rbx + 8]
	jmp .L6ad7f
.L6ad7c:
	mov r12, qword ptr [rbx]
.L6ad7f:
	add rdi, r12
	mov rdx, r15
	inc rdx
	mov rsi, r14
	call memcpy_import
	add qword ptr [rbx + 8], r15
.L6ad94:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size append_text_to_builder, . - append_text_to_builder
.endif

// Formats a number and appends it.
.ifndef FROM_C_append_number_to_builder
	.section .text.append_number_to_builder,"ax",@progbits
	.globl append_number_to_builder
	.type append_number_to_builder,@function
append_number_to_builder:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rcx, rsi
	mov rbx, rdi
	lea rdx, [rip + aLld]
	lea r14, [rbp - 48]
	mov esi, 24
	mov rdi, r14
	xor eax, eax
	call measure_text_length_import
	mov rdi, rbx
	mov rsi, r14
	call append_text_to_builder
	mov rax, rbx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size append_number_to_builder, . - append_number_to_builder
.endif

// Returns zero for an empty name, else hashes it.
.ifndef FROM_C_hash_name_if_present
	.section .text.hash_name_if_present,"ax",@progbits
	.globl hash_name_if_present
	.type hash_name_if_present,@function
hash_name_if_present:
	mov cl, byte ptr [rdi]
	test cl, cl
	.byte 0x74,0x3d
	.size hash_name_if_present, . - hash_name_if_present
.endif

// Computes the game's one-at-a-time hash of a lower-cased name.
.ifndef FROM_C_hash_name_lowercase_6ecc3
	.section .text.hash_name_lowercase_6ecc3,"ax",@progbits
	.globl hash_name_lowercase_6ecc3
	.type hash_name_lowercase_6ecc3,@function
hash_name_lowercase_6ecc3:
	push rbp
	mov rbp, rsp
	inc rdi
	xor eax, eax
.L6eccc:
	lea edx, [rcx - 65]
	movzx esi, cl
	or cl, 32
	cmp dl, 26
	movzx ecx, cl
	cmovae ecx, esi
	movzx ecx, cl
	add ecx, eax
	mov edx, ecx
	shl edx, 10
	add edx, ecx
	mov eax, edx
	shr eax, 6
	xor eax, edx
	mov cl, byte ptr [rdi]
	inc rdi
	test cl, cl
	jne .L6eccc
	lea eax, [rax + 8*rax]
	pop rbp
	jmp .L6ed02
	.globl inside_6ed00
inside_6ed00:
	xor eax, eax
.L6ed02:
	mov ecx, eax
	shr ecx, 11
	xor ecx, eax
	mov eax, ecx
	shl eax, 15
	add eax, ecx
	ret
	int3
	.size hash_name_lowercase_6ecc3, . - hash_name_lowercase_6ecc3
.endif

// Handles sign and hex prefix before reading a number.
.ifndef FROM_C_parse_integer_prefix
	.section .text.parse_integer_prefix,"ax",@progbits
	.globl parse_integer_prefix
	.type parse_integer_prefix,@function
parse_integer_prefix:
	mov al, byte ptr [rdi]
	lea ecx, [rax - 43]
	and cl, -3
	cmp cl, 1
	adc rdi, 0
	mov dl, byte ptr [rdi]
	cmp dl, 48
	jne .L6f9de
	mov dl, byte ptr [rdi + 1]
	and dl, -33
	xor ecx, ecx
	cmp dl, 88
	sete cl
	lea rdi, [rdi + 2*rcx]
	mov dl, byte ptr [rdi]
	jmp .L6f9e0
.L6f9de:
	xor ecx, ecx
.L6f9e0:
	test dl, dl
	je inside_6fa79
	.size parse_integer_prefix, . - parse_integer_prefix
.endif

// Converts decimal or hex digits and checks the range.
.ifndef FROM_C_parse_integer_digits
	.section .text.parse_integer_digits,"ax",@progbits
	.globl parse_integer_digits
	.type parse_integer_digits,@function
parse_integer_digits:
	push rbp
	mov rbp, rsp
	push rbx
	test cl, cl
	mov r9d, 16
	mov r8d, 10
	cmovne r8, r9
	inc rdi
	xor r9d, r9d
	movabs r10, 4294967296
	mov r11d, 4294967209
.L6fa15:
	lea ebx, [rdx - 48]
	cmp bl, 9
	ja .L6fa22
	movzx edx, bl
	jmp .L6fa37
.L6fa22:
	test cl, cl
	je .L6fa74
	or dl, 32
	lea ebx, [rdx - 97]
	cmp bl, 5
	ja .L6fa74
	movzx edx, dl
	add rdx, r11
.L6fa37:
	mov rbx, r9
	imul rbx, r8
	mov r9d, edx
	add r9, rbx
	cmp r9, r10
	jge .L6fa74
	mov dl, byte ptr [rdi]
	inc rdi
	test dl, dl
	jne .L6fa15
	mov rdx, r9
	neg rdx
	cmp al, 45
	cmovne rdx, r9
	movsxd rax, edx
	cmp rax, rdx
	sete al
	or cl, al
	cmp cl, 1
	jne .L6fa74
	mov dword ptr [rsi], edx
	mov al, 1
	jmp .L6fa76
.L6fa74:
	xor eax, eax
.L6fa76:
	pop rbx
	pop rbp
	ret
	.globl inside_6fa79
inside_6fa79:
	xor eax, eax
	ret
	.size parse_integer_digits, . - parse_integer_digits
.endif

// Narrows a text range to skip blanks at both ends.
.ifndef FROM_C_trim_white_space
	.section .text.trim_white_space,"ax",@progbits
	.globl trim_white_space
	.type trim_white_space,@function
trim_white_space:
	push rbp
	mov rbp, rsp
	mov rdx, rsi
	mov rax, rdi
	movabs rcx, 4294976000
	cmp rdi, rsi
	jae .L6fcfb
.L6fce1:
	movzx esi, byte ptr [rax]
	cmp rsi, 32
	ja .L6fcfb
	bt rcx, rsi
	jae .L6fcfb
	inc rax
	cmp rax, rdx
	jne .L6fce1
	mov rax, rdx
.L6fcfb:
	cmp rax, rdx
	jae .L6fd1b
.L6fd00:
	movzx esi, byte ptr [rdx - 1]
	cmp rsi, 32
	ja .L6fd1b
	bt rcx, rsi
	jae .L6fd1b
	dec rdx
	cmp rdx, rax
	ja .L6fd00
	mov rdx, rax
.L6fd1b:
	pop rbp
	ret
	.size trim_white_space, . - trim_white_space
.endif

// Compares a text range with a name.
.ifndef FROM_C_equals_text_ignoring_case
	.section .text.equals_text_ignoring_case,"ax",@progbits
	.globl equals_text_ignoring_case
	.type equals_text_ignoring_case,@function
equals_text_ignoring_case:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdx
	mov rbx, rsi
	mov r15, rdi
	sub rbx, rdi
	mov rdi, rdx
	call strlen
	cmp rbx, rax
	jne .L6fd55
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	call strcasecmp
	test eax, eax
	sete al
	jmp .L6fd57
.L6fd55:
	xor eax, eax
.L6fd57:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size equals_text_ignoring_case, . - equals_text_ignoring_case
.endif

// Tells whether bytes form valid UTF-8.
.ifndef FROM_C_check_utf8_text
	.section .text.check_utf8_text,"ax",@progbits
	.globl check_utf8_text
	.type check_utf8_text,@function
check_utf8_text:
	push rbp
	mov rbp, rsp
	test rsi, rsi
	je .L701e5
	lea rcx, [rdi + 1]
	xor edx, edx
	mov r8d, 3
.L70158:
	mov r10b, byte ptr [rdi + rdx]
	test r10b, r10b
	js .L70166
	xor r9d, r9d
	jmp .L70193
.L70166:
	lea eax, [r10 + 62]
	mov r9d, 1
	cmp al, 30
	jb .L70193
	mov eax, r10d
	and al, -16
	mov r9d, 2
	cmp al, -32
	je .L70193
	lea eax, [r10 + 16]
	cmp al, 5
	mov r9d, 9
	cmovb r9, r8
.L70193:
	xor eax, eax
	test r10b, r10b
	je .L701eb
	cmp r9d, 9
	je .L701eb
	lea rax, [r9 + rdx]
	cmp r9, 1
	mov r10, rsi
	adc r10, 0
	cmp rax, r10
	jae .L701e9
	test r9, r9
	je .L701d6
	lea rax, [rcx + rdx]
	xor r10d, r10d
.L701c0:
	mov r11b, byte ptr [rax + r10]
	and r11b, -64
	cmp r11b, -128
	jne .L701e9
	inc r10
	cmp r9, r10
	jne .L701c0
.L701d6:
	add rdx, r9
	inc rdx
	cmp rdx, rsi
	jb .L70158
.L701e5:
	mov al, 1
	jmp .L701eb
.L701e9:
	xor eax, eax
.L701eb:
	pop rbp
	ret
	.size check_utf8_text, . - check_utf8_text
.endif

// Accepts text without control characters and within a length.
.ifndef FROM_C_check_display_text
	.section .text.check_display_text,"ax",@progbits
	.globl check_display_text
	.type check_display_text,@function
check_display_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edx
	mov r15, rsi
	mov r14, rdi
	call measure_text_length_limited
	dec rax
	cmp rax, r15
	jae .L799e6
	mov cl, byte ptr [r14]
	test cl, cl
	je .L799e2
	inc r14
	xor eax, eax
.L799c3:
	cmp cl, 31
	ja .L799d3
	cmp cl, 10
	jne .L799e8
	test bl, bl
	jne .L799d8
	jmp .L799e8
.L799d3:
	cmp cl, 127
	je .L799e6
.L799d8:
	mov cl, byte ptr [r14]
	inc r14
	test cl, cl
	jne .L799c3
.L799e2:
	mov al, 1
	jmp .L799e8
.L799e6:
	xor eax, eax
.L799e8:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size check_display_text, . - check_display_text
.endif

// Cuts a text into numbered fixed-size lines.
.ifndef FROM_C_split_text_into_lines
	.section .text.split_text_into_lines,"ax",@progbits
	.globl split_text_into_lines
	.type split_text_into_lines,@function
split_text_into_lines:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edx
	mov r14, rsi
	mov rsi, rdi
	mov dword ptr [r14 + 4], 0
	lea r12, [r14 + 40]
.L79a15:
	lea r13, [rsi + 1]
	xor r15d, r15d
.L79a1c:
	movzx eax, byte ptr [r13 - 1]
	test eax, eax
	je .L79a32
	cmp eax, 10
	je .L79a32
	inc r15
	inc r13
	jmp .L79a1c
.L79a32:
	lea rax, [r15 - 64]
	cmp rax, -63
	jb .L79a99
	movsxd rcx, dword ptr [r14 + 4]
	cmp ecx, ebx
	je .L79a99
	xor edx, edx
.L79a46:
	mov dil, byte ptr [rsi + rdx]
	xor eax, eax
	cmp dil, 32
	jb .L79a9b
	cmp dil, 127
	je .L79a9b
	inc rdx
	cmp r15, rdx
	jne .L79a46
	shl rcx, 6
	lea rdi, [r14 + rcx]
	add rdi, 40
	mov rdx, r15
	call memcpy_import
	movsxd rax, dword ptr [r14 + 4]
	lea ecx, [rax + 1]
	mov dword ptr [r14 + 4], ecx
	shl rax, 6
	add rax, r12
	mov byte ptr [r15 + rax], 0
	cmp byte ptr [r13 - 1], 0
	mov rsi, r13
	jne .L79a15
	mov al, 1
	jmp .L79a9b
.L79a99:
	xor eax, eax
.L79a9b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	lea rax, [rip + get_game_label_text]
	jmp inside_434d7
	lea rax, [rip + show_timed_subtitle]
	jmp inside_434d7
	lea rax, [rip + clear_subtitle_message]
	jmp inside_434d7
	lea rax, [rip + get_subtitle_text]
	jmp inside_434d7
	.size split_text_into_lines, . - split_text_into_lines
.endif

// Checks a string's length and that it has no control characters.
.ifndef FROM_C_is_valid_row_text
	.section .text.is_valid_row_text,"ax",@progbits
	.globl is_valid_row_text
	.type is_valid_row_text,@function
is_valid_row_text:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	mov rbx, rdi
	test edx, edx
	je .L8587e
	mov al, 1
	test rbx, rbx
	je .L858bb
	cmp byte ptr [rbx], 0
	je .L858bb
.L8587e:
	mov rdi, rbx
	mov rsi, r14
	call measure_text_length_limited
	dec rax
	cmp rax, r14
	jae .L858b5
	mov cl, byte ptr [rbx]
	test cl, cl
	je .L858b9
	inc rbx
.L8589a:
	cmp cl, 32
	setae dl
	cmp cl, 127
	setne al
	and al, dl
	je .L858bb
	mov cl, byte ptr [rbx]
	inc rbx
	test cl, cl
	jne .L8589a
	jmp .L858bb
.L858b5:
	xor eax, eax
	jmp .L858bb
.L858b9:
	mov al, 1
.L858bb:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_valid_row_text, . - is_valid_row_text
.endif

// Sets a game text label and returns success.
.ifndef FROM_C_set_text_label
	.section .text.set_text_label,"ax",@progbits
	.globl set_text_label
	.type set_text_label,@function
set_text_label:
	push rbp
	mov rbp, rsp
	xor edx, edx
	call request_game_texture
	movzx eax, al
	pop rbp
	ret
	.size set_text_label, . - set_text_label
.endif

// Tests whether a file name ends with a given suffix.
.ifndef FROM_C_has_file_suffix
	.section .text.has_file_suffix,"ax",@progbits
	.globl has_file_suffix
	.type has_file_suffix,@function
has_file_suffix:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	call strlen
	mov r15, rax
	mov rdi, rbx
	call strlen
	cmp r15, rax
	jbe .L88783
	add r14, r15
	sub r14, rax
	mov rdi, r14
	mov rsi, rbx
	call strstr
	test eax, eax
	sete al
	jmp .L88785
.L88783:
	xor eax, eax
.L88785:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size has_file_suffix, . - has_file_suffix
.endif

// Unsure: compares a name with seven listed strings.
.ifndef FROM_C_is_name_not_listed_89edb
	.section .text.is_name_not_listed_89edb,"ax",@progbits
	.globl is_name_not_listed_89edb
	.type is_name_not_listed_89edb,@function
is_name_not_listed_89edb:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	xor r14d, r14d
	lea r15, [rip + text_pointer_1eca10]
.L89ef2:
	mov rsi, qword ptr [r14 + r15]
	mov rdi, rbx
	call strcmp
	test eax, eax
	je .L89f0f
	lea rcx, [r14 + 8]
	cmp r14, 56
	mov r14, rcx
	jne .L89ef2
.L89f0f:
	test eax, eax
	setne al
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_name_not_listed_89edb, . - is_name_not_listed_89edb
.endif

// Checks a string's length and that it has no control characters.
.ifndef FROM_C_is_printable_card_text
	.section .text.is_printable_card_text,"ax",@progbits
	.globl is_printable_card_text
	.type is_printable_card_text,@function
is_printable_card_text:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov esi, 255
	call measure_text_length_limited
	dec rax
	cmp rax, 254
	ja .L8a869
	mov cl, byte ptr [rbx]
	test cl, cl
	je .L8a86d
	inc rbx
.L8a84e:
	cmp cl, 32
	setae dl
	cmp cl, 127
	setne al
	and al, dl
	je .L8a86f
	mov cl, byte ptr [rbx]
	inc rbx
	test cl, cl
	jne .L8a84e
	jmp .L8a86f
.L8a869:
	xor eax, eax
	jmp .L8a86f
.L8a86d:
	mov al, 1
.L8a86f:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_printable_card_text, . - is_printable_card_text
.endif

// Returns false for a null string, else checks it.
.ifndef FROM_C_is_valid_optional_text
	.section .text.is_valid_optional_text,"ax",@progbits
	.globl is_valid_optional_text
	.type is_valid_optional_text,@function
is_valid_optional_text:
	mov eax, esi
	test rdi, rdi
	.byte 0x74,0x56
	.size is_valid_optional_text, . - is_valid_optional_text
.endif

// Checks length and absence of control characters.
.ifndef FROM_C_is_printable_text
	.section .text.is_printable_text,"ax",@progbits
	.globl is_printable_text
	.type is_printable_text,@function
is_printable_text:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	cmp byte ptr [rdi], 0
	je .L9bb1e
	mov esi, 255
	mov rdi, rbx
	call measure_text_length_limited
	dec rax
	cmp rax, 254
	ja .L9bb18
	mov cl, byte ptr [rbx]
	test cl, cl
	je .L9bb1c
	inc rbx
.L9bafd:
	cmp cl, 32
	setae dl
	cmp cl, 127
	setne al
	and al, dl
	je .L9bb1e
	mov cl, byte ptr [rbx]
	inc rbx
	test cl, cl
	jne .L9bafd
	jmp .L9bb1e
.L9bb18:
	xor eax, eax
	jmp .L9bb1e
.L9bb1c:
	mov al, 1
.L9bb1e:
	add rsp, 8
	pop rbx
	pop rbp
	.globl inside_9bb24
inside_9bb24:
	ret
	.size is_printable_text, . - is_printable_text
.endif

// Checks pointer and count before checking labels.
.ifndef FROM_C_check_label_array_arguments
	.section .text.check_label_array_arguments,"ax",@progbits
	.globl check_label_array_arguments
	.type check_label_array_arguments,@function
check_label_array_arguments:
	xor eax, eax
	test rdi, rdi
	.byte 0x74,0x43
	lea ecx, [rsi - 1]
	cmp ecx, 3
	.byte 0x77,0x3b
	.size check_label_array_arguments, . - check_label_array_arguments
.endif

// Checks every string of an array.
.ifndef FROM_C_are_labels_valid
	.section .text.are_labels_valid,"ax",@progbits
	.globl are_labels_valid
	.type are_labels_valid,@function
are_labels_valid:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov r14d, esi
	dec r14
	xor r15d, r15d
.L9bb4a:
	mov rdi, qword ptr [rbx + 8*r15]
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L9bb65
	lea rcx, [r15 + 1]
	cmp r14, r15
	mov r15, rcx
	jne .L9bb4a
.L9bb65:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	.globl inside_9bb6f
inside_9bb6f:
	ret
	.size are_labels_valid, . - are_labels_valid
.endif

// Checks up to five strings and joins them.
.ifndef FROM_C_join_page_lines
	.section .text.join_page_lines,"ax",@progbits
	.globl join_page_lines
	.type join_page_lines,@function
join_page_lines:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov byte ptr [rdx], 0
	cmp esi, 5
	jbe .L9beaf
	xor r15d, r15d
.L9be9d:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9beaf:
	mov r14, rdi
	test esi, esi
	sete al
	test rdi, rdi
	setne r15b
	or r15b, al
	test esi, esi
	je .L9be9d
	test r14, r14
	je .L9be9d
	mov rbx, rdx
	mov eax, esi
	mov qword ptr [rbp - 48], rax
	xor r12d, r12d
	xor r13d, r13d
.L9bed9:
	mov rdi, qword ptr [r14 + 8*r12]
	xor esi, esi
	call is_valid_optional_text
	mov r15d, eax
	test al, al
	je .L9be9d
	lea rdi, [rbx + r13]
	mov esi, 321
	sub rsi, r13
	test r12, r12
	lea rcx, [rip + data_1632a9]
	lea rax, [rip + data_15b0c2]
	cmove rcx, rax
	mov r8, qword ptr [r14 + 8*r12]
	lea rdx, [rip + aS63s]
	xor eax, eax
	call measure_text_length_import
	cdqe
	add r13, rax
	inc r12
	cmp qword ptr [rbp - 48], r12
	jne .L9bed9
	jmp .L9be9d
	.size join_page_lines, . - join_page_lines
.endif

// Appends bytes to a growing terminated buffer.
.ifndef FROM_C_append_to_text_buffer
	.section .text.append_to_text_buffer,"ax",@progbits
	.globl append_to_text_buffer
	.type append_to_text_buffer,@function
append_to_text_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdx
	mov r15, rsi
	mov r14, rdi
	mov rdi, qword ptr [rdi + 8]
	lea r13, [rdx + rdi]
	inc r13
	cmp r13, qword ptr [r14 + 16]
	jbe .Lcb424
	add r13, r13
	mov rdi, r13
	call malloc
	test rax, rax
	je .Lcb453
	mov r12, rax
	mov rax, qword ptr [r14]
	mov rdx, qword ptr [r14 + 8]
	test rdx, rdx
	je .Lcb40f
	mov rdi, r12
	mov qword ptr [rbp - 48], rax
	mov rsi, qword ptr [rbp - 48]
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
.Lcb40f:
	mov rdi, rax
	call free
	mov qword ptr [r14], r12
	mov qword ptr [r14 + 16], r13
	mov rdi, qword ptr [r14 + 8]
	jmp .Lcb427
.Lcb424:
	mov r12, qword ptr [r14]
.Lcb427:
	add rdi, r12
	mov rsi, r15
	mov rdx, rbx
	call memcpy_import
	mov rax, qword ptr [r14]
	add rbx, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], rbx
	mov byte ptr [rax + rbx], 0
.Lcb444:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lcb453:
	mov byte ptr [r14 + 24], 0
	jmp .Lcb444
	.size append_to_text_buffer, . - append_to_text_buffer
.endif

// Moves start and end pointers past surrounding white space.
.ifndef FROM_C_trim_white_space_cb45a
	.section .text.trim_white_space_cb45a,"ax",@progbits
	.globl trim_white_space_cb45a
	.type trim_white_space_cb45a,@function
trim_white_space_cb45a:
	push rbp
	mov rbp, rsp
	mov rdx, rsi
	mov rax, rdi
	movabs rcx, 4294976000
	cmp rdi, rsi
	jae .Lcb48d
.Lcb473:
	movzx esi, byte ptr [rax]
	cmp rsi, 32
	ja .Lcb48d
	bt rcx, rsi
	jae .Lcb48d
	inc rax
	cmp rax, rdx
	jne .Lcb473
	mov rax, rdx
.Lcb48d:
	cmp rax, rdx
	jae .Lcb4ad
.Lcb492:
	movzx esi, byte ptr [rdx - 1]
	cmp rsi, 32
	ja .Lcb4ad
	bt rcx, rsi
	jae .Lcb4ad
	dec rdx
	cmp rdx, rax
	ja .Lcb492
	mov rdx, rax
.Lcb4ad:
	pop rbp
	ret
	.size trim_white_space_cb45a, . - trim_white_space_cb45a
.endif

// Decodes one UTF-8 character and advances the position.
.ifndef FROM_C_decode_utf8_character
	.section .text.decode_utf8_character,"ax",@progbits
	.globl decode_utf8_character
	.type decode_utf8_character,@function
decode_utf8_character:
	push rbp
	mov rbp, rsp
	mov r9, qword ptr [rdx]
	lea r8, [r9 + 1]
	mov qword ptr [rdx], r8
	movzx eax, byte ptr [rdi + r9]
	lea r10d, [rax + 62]
	mov ecx, 1
	cmp r10b, 30
	jb .Le55ae
	mov r10d, eax
	and r10b, -16
	mov ecx, 2
	cmp r10b, -32
	je .Le55ae
	lea r10d, [rax + 16]
	mov ecx, 3
	cmp r10b, 4
	ja .Le5631
.Le55ae:
	sub rsi, r9
	mov ecx, ecx
	cmp rsi, rcx
	jbe .Le5631
	mov esi, 63
	shr esi, cl
	and esi, eax
	add r9, rdi
	inc r9
	xor r10d, r10d
.Le55ca:
	mov edi, esi
	movzx esi, byte ptr [r9 + r10]
	mov r11d, esi
	and r11d, -64
	cmp r11d, 128
	jne .Le5631
	mov r11d, edi
	shl r11d, 6
	and esi, 63
	or esi, r11d
	inc r10
	cmp rcx, r10
	jne .Le55ca
	cmp rcx, 3
	je .Le5619
	cmp ecx, 2
	jne .Le5629
	cmp esi, 2048
	jb .Le5631
	and edi, 67108832
	cmp edi, 864
	jne .Le5629
	jmp .Le5631
.Le5619:
	add r11d, 4293853184
	cmp r11d, 4293918720
	jb .Le5631
.Le5629:
	add r8, rcx
	mov qword ptr [rdx], r8
	mov eax, esi
.Le5631:
	pop rbp
	ret
	.size decode_utf8_character, . - decode_utf8_character
.endif

// Decodes one UTF-16 character, joining surrogate pairs.
.ifndef FROM_C_decode_utf16_character
	.section .text.decode_utf16_character,"ax",@progbits
	.globl decode_utf16_character
	.type decode_utf16_character,@function
decode_utf16_character:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rdx]
	lea r8, [rcx + 1]
	mov qword ptr [rdx], r8
	movzx eax, word ptr [rdi + 2*rcx]
	cmp r8, rsi
	je .Le67b1
	lea esi, [rax - 56320]
	cmp esi, 4294966272
	jb .Le67b1
	movzx esi, word ptr [rdi + 2*rcx + 2]
	mov edi, esi
	and edi, 64512
	cmp edi, 56320
	jne .Le67b1
	shl eax, 10
	add rcx, 2
	mov qword ptr [rdx], rcx
	add eax, esi
	add eax, 4238353408
.Le67b1:
	pop rbp
	ret
	.size decode_utf16_character, . - decode_utf16_character
.endif

// Appends UTF-8 text to a wide output buffer.
.ifndef FROM_C_append_utf8_as_wide
	.section .text.append_utf8_as_wide,"ax",@progbits
	.globl append_utf8_as_wide
	.type append_utf8_as_wide,@function
append_utf8_as_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 56], 0
	test rdx, rdx
	je .Le8178
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	mov rax, qword ptr [rdi]
	mov qword ptr [rbp - 48], rax
	mov r12, qword ptr [rdi + 8]
	mov r13, qword ptr [rdi + 16]
.Le811d:
	mov rdi, r14
	mov rsi, rbx
	lea rdx, [rbp - 56]
	call decode_utf8_character
	cmp eax, 65536
	jb .Le815d
	cmp r13, r12
	jae .Le8150
	lea ecx, [rax + 67043328]
	shr ecx, 10
	add ecx, 4294957056
	mov rdx, qword ptr [rbp - 48]
	mov word ptr [rdx + 2*r13], cx
.Le8150:
	inc r13
	and eax, 1023
	or eax, 56320
.Le815d:
	cmp r13, r12
	jae .Le816b
	mov rcx, qword ptr [rbp - 48]
	mov word ptr [rcx + 2*r13], ax
.Le816b:
	inc r13
	mov qword ptr [r15 + 16], r13
	cmp qword ptr [rbp - 56], rbx
	jb .Le811d
.Le8178:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size append_utf8_as_wide, . - append_utf8_as_wide
.endif

// Compares a wide name with a narrow one ignoring case.
.ifndef FROM_C_equals_name_ignoring_case
	.section .text.equals_name_ignoring_case,"ax",@progbits
	.globl equals_name_ignoring_case
	.type equals_name_ignoring_case,@function
equals_name_ignoring_case:
	push rbp
	mov rbp, rsp
	mov al, byte ptr [rsi]
	xor ecx, ecx
.Lea134:
	test al, al
	je .Lea15e
	movzx edx, word ptr [rdi + 2*rcx]
	movsx r8d, al
	cmp edx, r8d
	je .Lea155
	xor eax, eax
	cmp dx, 97
	jb .Lea166
	add edx, -32
	cmp edx, r8d
	jne .Lea166
.Lea155:
	mov al, byte ptr [rsi + rcx + 1]
	inc rcx
	jmp .Lea134
.Lea15e:
	cmp word ptr [rdi + 2*rcx], 0
	sete al
.Lea166:
	pop rbp
	ret
	.size equals_name_ignoring_case, . - equals_name_ignoring_case
.endif

// Compares two wide strings ignoring ASCII case.
.ifndef FROM_C_equals_wide_ignoring_case
	.section .text.equals_wide_ignoring_case,"ax",@progbits
	.globl equals_wide_ignoring_case
	.type equals_wide_ignoring_case,@function
equals_wide_ignoring_case:
	push rbp
	mov rbp, rsp
	movzx eax, word ptr [rdi]
	test ax, ax
	je .Lf611c
	add rdi, 2
.Lf60e5:
	lea ecx, [rax - 65]
	lea edx, [rax + 32]
	cmp cx, 26
	cmovae edx, eax
	movzx ecx, word ptr [rsi]
	lea r8d, [rcx - 65]
	lea r9d, [rcx + 32]
	cmp r8w, 26
	cmovae r9d, ecx
	cmp dx, r9w
	jne .Lf611e
	add rsi, 2
	movzx eax, word ptr [rdi]
	add rdi, 2
	test ax, ax
	jne .Lf60e5
.Lf611c:
	xor eax, eax
.Lf611e:
	lea ecx, [rax - 65]
	lea edx, [rax + 32]
	cmp cx, 26
	cmovae edx, eax
	movzx eax, word ptr [rsi]
	lea ecx, [rax - 65]
	lea esi, [rax + 32]
	cmp cx, 26
	cmovae esi, eax
	cmp dx, si
	sete al
	pop rbp
	ret
	.size equals_wide_ignoring_case, . - equals_wide_ignoring_case
.endif

// Tells whether a string holds exactly one UTF-8 character.
.ifndef FROM_C_is_single_utf8_character
	.section .text.is_single_utf8_character,"ax",@progbits
	.globl is_single_utf8_character
	.type is_single_utf8_character,@function
is_single_utf8_character:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L10d987
	movzx ecx, byte ptr [rdi]
	test cl, cl
	je .L10d987
	mov eax, 1
	jns .L10d97e
	cmp cl, -16
	mov edx, 4
	sbb rdx, 0
	cmp cl, -32
	mov eax, 2
	cmovae rax, rdx
	mov ecx, 1
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10d970:
	cmp byte ptr [rdi + rcx], 0
	je .L10d987
	inc rcx
	cmp rax, rcx
	jne .L10d970
.L10d97e:
	cmp byte ptr [rdi + rax], 0
	sete al
	pop rbp
	ret
.L10d987:
	xor eax, eax
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size is_single_utf8_character, . - is_single_utf8_character
.endif

// Returns the game's text for a hash.
.ifndef FROM_C_get_label_for_hash
	.section .text.get_label_for_hash,"ax",@progbits
	.globl get_label_for_hash
	.type get_label_for_hash,@function
get_label_for_hash:
	push rbp
	mov rbp, rsp
	test edi, edi
	je .L1215f9
	mov rax, qword ptr [rip + text_data_4892b8]
	test rax, rax
	je .L1215f9
	xor esi, esi
	pop rbp
	jmp rax
.L1215f9:
	xor eax, eax
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_label_for_hash, . - get_label_for_hash
.endif
