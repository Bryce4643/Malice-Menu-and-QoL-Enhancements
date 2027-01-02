// The exact code of modhost/fonts.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Adds a font with its size and spacing to a list of at most 128.
.ifndef FROM_C_register_overlay_font
	.section .text.register_overlay_font,"ax",@progbits
	.globl register_overlay_font
	.type register_overlay_font,@function
register_overlay_font:
	push rbp
	mov rbp, rsp
	movsxd rcx, dword ptr [rip + fonts_int_20ec20]
	xor eax, eax
	cmp rcx, 128
	je .Lc81e
	lea eax, [rcx + 1]
	mov dword ptr [rip + fonts_int_20ec20], eax
	lea rcx, [rcx + 2*rcx]
	lea rdx, [rip + fonts_data_20ec30]
	mov qword ptr [rdx + 8*rcx], rdi
	mov dword ptr [rdx + 8*rcx + 8], esi
	movss dword ptr [rdx + 8*rcx + 12], xmm0
	movss dword ptr [rdx + 8*rcx + 16], xmm1
.Lc81e:
	pop rbp
	ret
	.size register_overlay_font, . - register_overlay_font
.endif

// Tells whether an id names a registered font.
.ifndef FROM_C_is_registered_font_id
	.section .text.is_registered_font_id,"ax",@progbits
	.globl is_registered_font_id
	.type is_registered_font_id,@function
is_registered_font_id:
	push rbp
	mov rbp, rsp
	test edi, edi
	setg cl
	cmp dword ptr [rip + fonts_int_20ec20], edi
	setge al
	and al, cl
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_registered_font_id, . - is_registered_font_id
.endif

// Returns the spacing value of a registered font.
.ifndef FROM_C_get_font_line_spacing
	.section .text.get_font_line_spacing,"ax",@progbits
	.globl get_font_line_spacing
	.type get_font_line_spacing,@function
get_font_line_spacing:
	push rbp
	mov rbp, rsp
	lea eax, [rdi - 1]
	xor ecx, ecx
	cmp dword ptr [rip + fonts_int_20ec20], edi
	lea rax, [rax + 2*rax]
	lea rdx, [rip + fonts_data_20ec30]
	lea rax, [rdx + 8*rax]
	cmovl rax, rcx
	test edi, edi
	cmovle rax, rcx
	movss xmm0, dword ptr [rax + 12]
	pop rbp
	ret
	nop
	.size get_font_line_spacing, . - get_font_line_spacing
.endif

// Returns the sum of size and spacing of a registered font.
.ifndef FROM_C_get_font_line_height
	.section .text.get_font_line_height,"ax",@progbits
	.globl get_font_line_height
	.type get_font_line_height,@function
get_font_line_height:
	push rbp
	mov rbp, rsp
	lea eax, [rdi - 1]
	xor ecx, ecx
	cmp dword ptr [rip + fonts_int_20ec20], edi
	lea rax, [rax + 2*rax]
	lea rdx, [rip + fonts_data_20ec30]
	lea rax, [rdx + 8*rax]
	cmovl rax, rcx
	test edi, edi
	cmovle rax, rcx
	movss xmm0, dword ptr [rax + 12]
	addss xmm0, dword ptr [rax + 16]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_font_line_height, . - get_font_line_height
.endif

// Asks a registered font for the size and advance of one character.
.ifndef FROM_C_get_font_glyph_metrics
	.section .text.get_font_glyph_metrics,"ax",@progbits
	.globl get_font_glyph_metrics
	.type get_font_glyph_metrics,@function
get_font_glyph_metrics:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov rbx, rdx
	mov r14d, esi
	mov eax, dword ptr [rip + fonts_int_20ec20]
	mulss xmm0, dword ptr [rip + int_16c7a8]
	addss xmm0, dword ptr [rip + int_16c700]
	cvttps2dq xmm0, xmm0
	cvtdq2ps xmm0, xmm0
	mulss xmm0, dword ptr [rip + int_16c6b0]
	xorps xmm1, xmm1
	movups xmmword ptr [rdx], xmm1
	mov qword ptr [rdx + 16], 0
	test edi, edi
	movaps xmmword ptr [rbp - 64], xmm0
	jle .Lc92a
	cmp eax, edi
	jl .Lc92a
	dec edi
	lea rax, [rdi + 2*rdi]
	lea rcx, [rip + fonts_data_20ec30]
	mov r8, qword ptr [rcx + 8*rax]
	mov edi, dword ptr [rcx + 8*rax + 8]
	mov esi, r14d
	mov rdx, rbx
	call qword ptr [r8]
	test al, al
	je .Lc92a
	mov eax, dword ptr [rbx + 12]
	jmp .Lca05
.Lc92a:
	mov edi, r14d
	call map_codepoint_to_glyph
	mov r14d, eax
	lea rdi, [rbp - 44]
	mov esi, eax
	call get_builtin_glyph_metrics
	movaps xmm4, xmmword ptr [rbp - 64]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, dword ptr [rbp - 20]
	divss xmm4, xmm0
	movss xmm0, dword ptr [rbp - 44]
	mulss xmm0, xmm4
	movq xmm1, qword ptr [rbp - 32]
	pxor xmm2, xmm2
	psubd xmm2, xmm1
	cvtdq2ps xmm1, xmm2
	movaps xmm2, xmm4
	shufps xmm2, xmm4, 0
	mulps xmm2, xmm1
	movaps xmm1, xmm2
	cmpltps xmm1, xmmword ptr [rip + block_16c010]
	movaps xmm3, xmm1
	andnps xmm3, xmmword ptr [rip + block_16c210]
	andps xmm1, xmmword ptr [rip + block_16bdd0]
	orps xmm1, xmm3
	addps xmm1, xmm2
	cvttps2dq xmm1, xmm1
	test r14d, r14d
	je .Lc9c7
	xorps xmm2, xmm2
	cvtsi2ss xmm2, dword ptr [rbp - 40]
	mulss xmm2, xmm4
	xorps xmm3, xmm3
	xor eax, eax
	ucomiss xmm3, xmm2
	seta al
	lea rcx, [rip + data_16d108]
	addss xmm2, dword ptr [rcx + 4*rax]
	cvttss2si eax, xmm2
	jmp .Lc9c9
.Lc9c7:
	xor eax, eax
.Lc9c9:
	xorps xmm2, xmm2
	cvtsi2ss xmm2, dword ptr [rbp - 36]
	mulss xmm4, xmm2
	xorps xmm2, xmm2
	xor ecx, ecx
	ucomiss xmm2, xmm4
	seta cl
	lea rdx, [rip + data_16d108]
	addss xmm4, dword ptr [rdx + 4*rcx]
	cvttss2si ecx, xmm4
	inc r14d
	movss dword ptr [rbx], xmm0
	movlps qword ptr [rbx + 4], xmm1
	mov dword ptr [rbx + 12], eax
	mov dword ptr [rbx + 16], ecx
	mov dword ptr [rbx + 20], r14d
.Lca05:
	test eax, eax
	setg al
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_font_glyph_metrics, . - get_font_glyph_metrics
.endif

// Draws one character of a registered font through the picture cache.
.ifndef FROM_C_draw_font_glyph
	.section .text.draw_font_glyph,"ax",@progbits
	.globl draw_font_glyph
	.type draw_font_glyph,@function
draw_font_glyph:
	xor eax, eax
	test edi, edi
	jle .Lcb69
	cmp dword ptr [rip + fonts_int_20ec20], edi
	jl .Lcb69
	mov r8d, dword ptr [rdx + 12]
	xor eax, eax
	test r8d, r8d
	jle .Lcb69
	cmp r8d, 1024
	ja .Lcb69
	mov r9d, dword ptr [rdx + 16]
	lea r10d, [r9 - 1025]
	cmp r10d, 4294966272
	jb .Lcb69
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov eax, dword ptr [rdx + 20]
	test eax, eax
	je .Lcadc
	dec eax
	mov edx, 2147483649
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	mov qword ptr [rbp - 40], rdx
	movss dword ptr [rbp - 32], xmm0
	xorps xmm0, xmm0
	add r8d, r8d
	cmp r8d, 1024
	mov eax, 1024
	cmovae r8d, eax
	movups xmmword ptr [rbp - 28], xmm0
	mov word ptr [rbp - 12], r8w
	add r9d, r9d
	cmp r9d, 1024
	cmovae r9d, eax
	mov word ptr [rbp - 10], r9w
	mov qword ptr [rbp - 8], 1
	lea rsi, [rip + rasterize_builtin_glyph]
	lea rdi, [rbp - 40]
	xor edx, edx
	jmp .Lcb5f
.Lcadc:
	lea eax, [rdi - 1]
	lea rax, [rax + 2*rax]
	lea r10, [rip + fonts_data_20ec30]
	lea r11, [r10 + 8*rax]
	neg edi
	mov dword ptr [rbp - 40], edi
	mov dword ptr [rbp - 36], 0
	mov esi, esi
	cvtsi2ss xmm1, rsi
	mulss xmm0, dword ptr [rip + int_16c7a8]
	addss xmm0, dword ptr [rip + int_16c700]
	cvttps2dq xmm0, xmm0
	cvtdq2ps xmm0, xmm0
	mulss xmm0, dword ptr [rip + int_16c6b0]
	movss dword ptr [rbp - 32], xmm1
	movss dword ptr [rbp - 28], xmm0
	movsd xmm0, qword ptr [rdx + 4]
	cvtdq2ps xmm0, xmm0
	movlps qword ptr [rbp - 24], xmm0
	mov dword ptr [rbp - 16], 0
	mov word ptr [rbp - 12], r8w
	mov word ptr [rbp - 10], r9w
	mov qword ptr [rbp - 8], 1
	mov rdx, qword ptr [r11]
	mov rsi, qword ptr [rdx + 8]
	mov edx, dword ptr [r10 + 8*rax + 8]
	lea rdi, [rbp - 40]
.Lcb5f:
	call draw_cached_picture
	add rsp, 48
	pop rbp
.Lcb69:
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size draw_font_glyph, . - draw_font_glyph
.endif

// Draws a character of the built-in font at a wanted size through the cache.
.ifndef FROM_C_draw_builtin_glyph
	.section .text.draw_builtin_glyph,"ax",@progbits
	.globl draw_builtin_glyph
	.type draw_builtin_glyph,@function
draw_builtin_glyph:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	cvtsi2ss xmm0, edi
	mov eax, 2147483649
	mov qword ptr [rbp - 40], rax
	movss dword ptr [rbp - 32], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 28], xmm0
	lea eax, [rsi + rsi]
	cmp eax, 1024
	mov edi, 1024
	cmovae eax, edi
	test esi, esi
	mov esi, 1
	cmovle eax, esi
	mov word ptr [rbp - 12], ax
	lea eax, [rdx + rdx]
	cmp eax, 1024
	cmovb edi, eax
	test edx, edx
	cmovle edi, esi
	mov word ptr [rbp - 10], di
	mov qword ptr [rbp - 8], 1
	lea rsi, [rip + rasterize_builtin_glyph]
	lea rdi, [rbp - 40]
	xor edx, edx
	call draw_cached_picture
	add rsp, 48
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_builtin_glyph, . - draw_builtin_glyph
.endif

// Renders a built-in glyph into pixels and compresses them block by block.
.ifndef FROM_C_rasterize_builtin_glyph
	.section .text.rasterize_builtin_glyph,"ax",@progbits
	.globl rasterize_builtin_glyph
	.type rasterize_builtin_glyph,@function
rasterize_builtin_glyph:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov rbx, rdx
	mov qword ptr [rbp - 56], rsi
	cvttss2si esi, dword ptr [rsi + 8]
	lea rdi, [rbp - 124]
	mov dword ptr [rbp - 84], esi
	call get_builtin_glyph_metrics
	test rbx, rbx
	je .Lcd96
	mov rcx, qword ptr [rbp - 56]
	movzx eax, word ptr [rcx + 30]
	mov ecx, dword ptr [rcx + 32]
	lea esi, [rcx + rax]
	mov rdx, rcx
	neg ecx
	mov qword ptr [rbp - 64], rsi
	mov dword ptr [rbp - 44], ecx
	cmp esi, ecx
	jle .Lcd96
	cvtsi2ss xmm1, dword ptr [rbp - 120]
	mov rcx, qword ptr [rbp - 56]
	movzx ecx, word ptr [rcx + 28]
	cvtsi2ss xmm0, ecx
	cvtsi2ss xmm2, dword ptr [rbp - 116]
	divss xmm1, xmm0
	movss dword ptr [rbp - 80], xmm1
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	divss xmm2, xmm0
	movss dword ptr [rbp - 76], xmm2
	add edx, ecx
	mov r14, rdx
	lea eax, [rdx - 1]
	mov dword ptr [rbp - 72], eax
	mov rax, qword ptr [rbp - 64]
	dec eax
	mov dword ptr [rbp - 68], eax
	mov r15d, dword ptr [rbp - 44]
	jmp .Lcc9e
.Lcc90:
	add r15d, 4
	cmp r15d, dword ptr [rbp - 64]
	jge .Lcd96
.Lcc9e:
	mov eax, dword ptr [rbp - 44]
	mov r12d, eax
	cmp r14d, eax
	jg .Lccd0
	jmp .Lcc90
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lccb0:
	lea rdi, [rbp - 192]
	mov rbx, qword ptr [rbp - 96]
	mov rsi, rbx
	call encode_bc_texture_block
	add r12d, 4
	add rbx, 16
	cmp r12d, r14d
	jge .Lcc90
.Lccd0:
	mov qword ptr [rbp - 96], rbx
	xor r13d, r13d
	jmp .Lccf1
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lcce0:
	mov dword ptr [rbp + 4*r13 - 192], eax
	inc r13
	cmp r13, 16
	je .Lccb0
.Lccf1:
	mov eax, r13d
	and eax, 3
	add eax, r12d
	cmp eax, r14d
	cmovge eax, dword ptr [rbp - 72]
	mov ecx, r13d
	shr ecx, 2
	add ecx, r15d
	cmp ecx, dword ptr [rbp - 64]
	cmovge ecx, dword ptr [rbp - 68]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	mov rax, qword ptr [rbp - 56]
	mov ebx, dword ptr [rax + 36]
	xorps xmm1, xmm1
	cvtsi2ss xmm1, ecx
	movss xmm3, dword ptr [rip + int_16c700]
	addss xmm0, xmm3
	movss xmm2, dword ptr [rbp - 80]
	mulss xmm0, xmm2
	addss xmm1, xmm3
	mulss xmm1, dword ptr [rbp - 76]
	mov edi, dword ptr [rbp - 84]
	call render_symbol_glyph_coverage
	mulss xmm0, dword ptr [rip + int_16c898]
	addss xmm0, dword ptr [rip + int_16c700]
	cvttss2si rax, xmm0
	imul eax, eax, 16843009
	test ebx, ebx
	je .Lcce0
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
	jmp .Lcce0
.Lcd96:
	mov al, 1
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size rasterize_builtin_glyph, . - rasterize_builtin_glyph
.endif

// Adds up the advances of all characters of a text in a registered font.
.ifndef FROM_C_measure_font_text_width
	.section .text.measure_font_text_width,"ax",@progbits
	.globl measure_font_text_width
	.type measure_font_text_width,@function
measure_font_text_width:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	movss dword ptr [rbp - 32], xmm0
	mov ebx, edi
	mov qword ptr [rbp - 40], rsi
	mov dword ptr [rbp - 44], 0
	lea rdi, [rbp - 40]
	call next_builtin_glyph_index
	xorps xmm0, xmm0
	test eax, eax
	je .Lce1e
	movss dword ptr [rbp - 28], xmm0
	lea r14, [rbp - 64]
	lea r15, [rbp - 40]
	.byte 0x0f,0x1f,0x40,0x00
.Lcdf0:
	mov edi, ebx
	mov esi, eax
	movss xmm0, dword ptr [rbp - 32]
	mov rdx, r14
	call get_font_glyph_metrics
	movss xmm0, dword ptr [rbp - 28]
	addss xmm0, dword ptr [rbp - 64]
	movss dword ptr [rbp - 28], xmm0
	mov rdi, r15
	call next_builtin_glyph_index
	test eax, eax
	jne .Lcdf0
	jmp .Lce23
.Lce1e:
	movss dword ptr [rbp - 28], xmm0
.Lce23:
	movss xmm0, dword ptr [rbp - 28]
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size measure_font_text_width, . - measure_font_text_width
.endif

// Clears the list of registered fonts.
.ifndef FROM_C_reset_font_list
	.section .text.reset_font_list,"ax",@progbits
	.globl reset_font_list
	.type reset_font_list,@function
reset_font_list:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + fonts_data_20ec30]
	mov edx, 3072
	xor esi, esi
	call memset
	mov dword ptr [rip + fonts_int_20ec20], 0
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
	.size reset_font_list, . - reset_font_list
.endif

// Returns the coverage of one pixel of a built-in glyph, computed for drawn symbols.
.ifndef FROM_C_get_builtin_font_pixel
	.section .text.get_builtin_font_pixel,"ax",@progbits
	.globl get_builtin_font_pixel
	.type get_builtin_font_pixel,@function
get_builtin_font_pixel:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	cmp edi, 211
	jge .Ld24b
	movsxd rax, edi
	lea rcx, [rip + fonts_data_16d4e0]
	movzx ecx, word ptr [rcx + 2*rax]
	lea ebx, [rcx + rsi]
	lea rdi, [rip + fonts_data_16d690]
	movzx eax, byte ptr [rax + rdi]
	lea eax, [rax + 4*rax]
	lea r14d, [rdx + 8*rax]
	mov qword ptr [rbp - 40], 0
	lea r15d, [rdx + 8*rax]
	add r15d, 3
	test r14d, r14d
	cmovns r15d, r14d
	mov eax, r15d
	sar eax, 2
	shl eax, 7
	lea r12d, [rcx + rsi]
	add r12d, 3
	test ebx, ebx
	cmovns r12d, ebx
	mov ecx, r12d
	sar ecx, 2
	add ecx, eax
	lea rax, [rip + data_16d770]
	lea rsi, [rax + 8*rcx]
	add rsi, 2
	lea rdi, [rbp - 40]
	mov edx, 6
	call memcpy_import
	mov rax, qword ptr [rbp - 40]
	and r15d, -4
	sub r14d, r15d
	and r12d, -4
	sub ebx, r12d
	lea ecx, [rbx + 4*r14]
	lea ecx, [rcx + 2*rcx]
	shr rax, cl
	and eax, 7
	je .Ld286
	cmp eax, 1
	jne .Ld28a
	xor eax, eax
	jmp .Ld2a4
.Ld24b:
	cvtsi2ss xmm0, esi
	movss xmm2, dword ptr [rip + int_16c700]
	addss xmm0, xmm2
	cvtsi2ss xmm1, edx
	addss xmm1, xmm2
	movss xmm2, dword ptr [rip + int_16c594]
	call render_symbol_glyph_coverage
	mulss xmm0, dword ptr [rip + int_16c898]
	addss xmm0, dword ptr [rip + int_16c700]
	cvttss2si eax, xmm0
	jmp .Ld2a4
.Ld286:
	mov al, -1
	jmp .Ld2a4
.Ld28a:
	mov ecx, 8
	sub ecx, eax
	mov eax, ecx
	shl eax, 8
	sub eax, ecx
	movzx eax, ax
	imul eax, eax, 9363
	shr eax, 16
.Ld2a4:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_builtin_font_pixel, . - get_builtin_font_pixel
.endif

// Returns true for glyph indices below 211, which have bitmap data.
.ifndef FROM_C_is_atlas_glyph_index
	.section .text.is_atlas_glyph_index,"ax",@progbits
	.globl is_atlas_glyph_index
	.type is_atlas_glyph_index,@function
is_atlas_glyph_index:
	push rbp
	mov rbp, rsp
	cmp edi, 211
	setl al
	pop rbp
	ret
	nop
	.size is_atlas_glyph_index, . - is_atlas_glyph_index
.endif

// Computes the coverage of a pixel for symbol glyphs from shapes.
.ifndef FROM_C_render_symbol_glyph_coverage
	.section .text.render_symbol_glyph_coverage,"ax",@progbits
	.globl render_symbol_glyph_coverage
	.type render_symbol_glyph_coverage,@function
render_symbol_glyph_coverage:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	movaps xmm4, xmm0
	mov ebx, edi
	cmp edi, 210
	jg .Ld2fe
	movsxd rax, ebx
	lea rcx, [rip + fonts_data_184140]
	movzx eax, byte ptr [rax + rcx]
	jmp .Ld311
.Ld2fe:
	cmp ebx, 226
	mov ecx, 18
	mov eax, 29
	cmove eax, ecx
.Ld311:
	xorps xmm0, xmm0
	ucomiss xmm0, xmm4
	ja .Ld6c3
	xorps xmm3, xmm3
	ucomiss xmm3, xmm1
	ja .Ld6c3
	ucomiss xmm1, dword ptr [rip + fonts_int_16c7bc]
	ja .Ld6c3
	xorps xmm3, xmm3
	cvtsi2ss xmm3, eax
	ucomiss xmm4, xmm3
	ja .Ld6c3
	cmp ebx, 211
	jge .Ld478
	movss xmm0, dword ptr [rip + int_16c744]
	addss xmm4, xmm0
	xorps xmm2, xmm2
	maxss xmm4, xmm2
	addss xmm1, xmm0
	maxss xmm1, xmm2
	cvttss2si r12d, xmm4
	cvttss2si r13d, xmm1
	lea r14d, [r12 + 1]
	cmp r14d, eax
	cmovge r14d, r12d
	xor r15d, r15d
	cmp r13d, 39
	setl r15b
	add r15d, r13d
	cvttps2dq xmm0, xmm4
	cvtdq2ps xmm0, xmm0
	subss xmm4, xmm0
	movaps xmmword ptr [rbp - 64], xmm4
	cvttps2dq xmm0, xmm1
	cvtdq2ps xmm0, xmm0
	subss xmm1, xmm0
	movaps xmmword ptr [rbp - 80], xmm1
	mov edi, ebx
	mov esi, r12d
	mov edx, r13d
	call get_builtin_font_pixel
	movzx eax, al
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movss dword ptr [rbp - 44], xmm0
	movss xmm0, dword ptr [rip + int_16c594]
	subss xmm0, dword ptr [rbp - 64]
	movss dword ptr [rbp - 48], xmm0
	mov edi, ebx
	mov esi, r14d
	mov edx, r13d
	call get_builtin_font_pixel
	movzx eax, al
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	mulss xmm0, dword ptr [rbp - 64]
	movss xmm1, dword ptr [rbp - 44]
	mulss xmm1, dword ptr [rbp - 48]
	addss xmm1, xmm0
	movss xmm0, dword ptr [rip + int_16c594]
	subss xmm0, dword ptr [rbp - 80]
	mulss xmm0, xmm1
	movss dword ptr [rbp - 44], xmm0
	mov edi, ebx
	mov esi, r12d
	mov edx, r15d
	call get_builtin_font_pixel
	movzx eax, al
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movaps xmmword ptr [rbp - 96], xmm0
	mov edi, ebx
	mov esi, r14d
	mov edx, r15d
	call get_builtin_font_pixel
	movaps xmm0, xmmword ptr [rbp - 96]
	movzx eax, al
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	mulss xmm1, dword ptr [rbp - 64]
	mulss xmm0, dword ptr [rbp - 48]
	addss xmm0, xmm1
	mulss xmm0, dword ptr [rbp - 80]
	addss xmm0, dword ptr [rbp - 44]
	divss xmm0, dword ptr [rip + int_16c898]
	jmp .Ld6c3
.Ld478:
	lea eax, [rbx - 211]
	mulss xmm3, dword ptr [rip + int_16c744]
	addss xmm1, dword ptr [rip + fonts_int_16c748]
	addss xmm4, xmm3
	lea rcx, [rip + fonts_data_184220]
	movzx ecx, byte ptr [rcx + 4*rax + 2]
	cmp rcx, 8
	ja .Ld51f
	lea rdx, [rip + jpt_D4B5]
	movsxd rsi, dword ptr [rdx + 4*rcx]
	add rsi, rdx
	movaps xmm0, xmm4
	jmp rsi
	movaps xmm0, xmmword ptr [rip + block_16bde0]
	andps xmm4, xmm0
	andps xmm1, xmm0
	movss xmm0, dword ptr [rip + fonts_int_16c6b4]
	movaps xmm3, xmm1
	mulss xmm3, xmm0
	mulss xmm0, xmm4
	addss xmm0, xmm3
	divss xmm0, dword ptr [rip + fonts_int_16c914]
	movss xmm5, dword ptr [rip + int_16c594]
	minss xmm5, xmm0
	xorps xmm3, xmm3
	cmpltss xmm0, xmm3
	andnps xmm0, xmm5
	mulss xmm0, dword ptr [rip + fonts_int_16c68c]
	addss xmm4, xmm0
	addss xmm0, xmm1
	mulss xmm0, xmm0
	mulss xmm4, xmm4
	addss xmm4, xmm0
	sqrtss xmm4, xmm4
	jmp .Ld694
.Ld51f:
	movaps xmm0, xmm1
	cmp ecx, 3
	je .Ld612
	cmp ecx, 4
	jne .Ld5fa
	xorps xmm1, xmmword ptr [rip + block_16c1e0]
	jmp .Ld612
	shufps xmm4, xmm4, 0
	addps xmm4, xmmword ptr [rip + fonts_block_16b8e0]
	shufps xmm1, xmm1, 0
	addps xmm1, xmmword ptr [rip + fonts_block_16b150]
	movaps xmm0, xmmword ptr [rip + fonts_block_16bbd0]
	mulps xmm0, xmm1
	movaps xmm5, xmmword ptr [rip + fonts_block_16ba80]
	mulps xmm5, xmm4
	addps xmm5, xmm0
	divps xmm5, xmmword ptr [rip + fonts_block_16c020]
	xorps xmm0, xmm0
	movaps xmm3, xmmword ptr [rip + block_16b8d0]
	minps xmm3, xmm5
	cmpnltps xmm5, xmm0
	andps xmm5, xmm3
	movaps xmm0, xmmword ptr [rip + fonts_block_16c320]
	mulps xmm0, xmm5
	addps xmm0, xmm4
	mulps xmm5, xmmword ptr [rip + fonts_block_16b880]
	addps xmm5, xmm1
	mulps xmm5, xmm5
	mulps xmm0, xmm0
	addps xmm0, xmm5
	sqrtps xmm4, xmm0
	movaps xmm0, xmm4
	shufps xmm0, xmm4, 85
	minss xmm4, xmm0
	jmp .Ld694
	addss xmm1, dword ptr [rip + int_16c684]
	unpcklps xmm4, xmm1
	movaps xmm0, xmmword ptr [rip + block_16bde0]
	andps xmm4, xmm0
	addps xmm4, xmmword ptr [rip + fonts_block_16b630]
	movaps xmm1, xmm4
	shufps xmm1, xmm4, 85
	maxss xmm4, xmm1
	addss xmm4, dword ptr [rip + int_16c688]
	andps xmm4, xmm0
	addss xmm4, dword ptr [rip + fonts_int_16c64c]
	jmp .Ld69c
.Ld5fa:
	and ebx, 2147483646
	cmp ebx, 220
	je .Ld60f
	xorps xmm4, xmmword ptr [rip + block_16c1e0]
.Ld60f:
	movaps xmm1, xmm4
.Ld612:
	movss xmm4, dword ptr [rip + fonts_int_16c650]
	addss xmm4, xmm1
	andps xmm0, xmmword ptr [rip + block_16bde0]
	addss xmm1, dword ptr [rip + fonts_int_16c5d0]
	mulss xmm1, dword ptr [rip + fonts_int_16c89c]
	mulss xmm0, dword ptr [rip + fonts_int_16c690]
	addss xmm0, xmm1
	maxss xmm4, xmm0
	jmp .Ld67a
	mulss xmm1, xmm1
	mulss xmm4, xmm4
	addss xmm4, xmm1
	sqrtss xmm4, xmm4
	addss xmm4, dword ptr [rip + fonts_int_16c9a4]
	jmp .Ld67a
	movaps xmm0, xmmword ptr [rip + block_16bde0]
	andps xmm4, xmm0
	andps xmm1, xmm0
	maxss xmm4, xmm1
	addss xmm4, dword ptr [rip + fonts_int_16c874]
.Ld67a:
	mov ecx, 57431
	bt rcx, rax
	jae .Ld69c
	addss xmm4, dword ptr [rip + fonts_int_16ca48]
	andps xmm4, xmmword ptr [rip + block_16bde0]
.Ld694:
	addss xmm4, dword ptr [rip + fonts_int_16c9dc]
.Ld69c:
	divss xmm4, xmm2
	movss xmm0, dword ptr [rip + int_16c700]
	subss xmm0, xmm4
	movss xmm2, dword ptr [rip + int_16c594]
	minss xmm2, xmm0
	xorps xmm1, xmm1
	cmpltss xmm0, xmm1
	andnps xmm0, xmm2
.Ld6c3:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size render_symbol_glyph_coverage, . - render_symbol_glyph_coverage
.endif

// Fills the width, advance and box of a built-in glyph index.
.ifndef FROM_C_get_builtin_glyph_metrics
	.section .text.get_builtin_glyph_metrics,"ax",@progbits
	.globl get_builtin_glyph_metrics
	.type get_builtin_glyph_metrics,@function
get_builtin_glyph_metrics:
	mov rax, rdi
	movups xmm0, xmmword ptr [rip + fonts_data_183f7c]
	movups xmmword ptr [rdi + 12], xmm0
	movups xmm0, xmmword ptr [rip + fonts_block_183f70]
	movups xmmword ptr [rdi], xmm0
	cmp esi, 210
	jg .Ld72f
	push rbp
	mov rbp, rsp
	movsxd rcx, esi
	lea rdx, [rip + fonts_data_183f90]
	movzx edx, word ptr [rdx + 2*rcx]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	mulss xmm0, dword ptr [rip + fonts_int_16c918]
	lea rdx, [rip + fonts_data_184140]
	movzx ecx, byte ptr [rcx + rdx]
	pop rbp
	jmp .Ld74c
.Ld72f:
	cmp esi, 226
	mov edx, 18
	mov ecx, 29
	cmove ecx, edx
	lea edx, [rcx - 4]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
.Ld74c:
	movss dword ptr [rax], xmm0
	mov dword ptr [rax + 4], ecx
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_builtin_glyph_metrics, . - get_builtin_glyph_metrics
.endif

// Returns the glyph whose cell in the font atlas contains a texture coordinate.
.ifndef FROM_C_find_builtin_glyph_at_texel
	.section .text.find_builtin_glyph_at_texel,"ax",@progbits
	.globl find_builtin_glyph_at_texel
	.type find_builtin_glyph_at_texel,@function
find_builtin_glyph_at_texel:
	push rbp
	mov rbp, rsp
	movss xmm2, dword ptr [rip + int_16c654]
	mulss xmm0, xmm2
	movss xmm3, dword ptr [rip + int_16c700]
	addss xmm0, xmm3
	mulss xmm1, xmm2
	addss xmm1, xmm3
	lea rcx, [rip + fonts_data_16d4e0]
	xor eax, eax
	lea rdx, [rip + fonts_data_16d690]
	lea rsi, [rip + fonts_data_184140]
	movss xmm2, dword ptr [rip + fonts_int_16c7bc]
	jmp .Ld7bf
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld7b0:
	inc rax
	add rcx, 2
	cmp rax, 211
	je .Ld806
.Ld7bf:
	movzx edi, word ptr [rcx]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, edi
	ucomiss xmm0, xmm3
	jb .Ld7b0
	movzx edi, byte ptr [rax + rdx]
	shl edi, 3
	lea edi, [rdi + 4*rdi]
	xorps xmm4, xmm4
	cvtsi2ss xmm4, edi
	movzx edi, byte ptr [rax + rsi]
	xorps xmm5, xmm5
	cvtsi2ss xmm5, edi
	addss xmm3, xmm5
	ucomiss xmm3, xmm0
	movaps xmm3, xmm4
	addss xmm3, xmm2
	jbe .Ld7b0
	ucomiss xmm1, xmm4
	jb .Ld7b0
	ucomiss xmm3, xmm1
	jbe .Ld7b0
	pop rbp
	ret
.Ld806:
	mov eax, 4294967295
	pop rbp
	ret
	nop dword ptr [rax]
	.size find_builtin_glyph_at_texel, . - find_builtin_glyph_at_texel
.endif

// Decodes the next UTF-8 character of a string and returns its glyph index.
.ifndef FROM_C_next_builtin_glyph_index
	.section .text.next_builtin_glyph_index,"ax",@progbits
	.globl next_builtin_glyph_index
	.type next_builtin_glyph_index,@function
next_builtin_glyph_index:
	push rbp
	mov rbp, rsp
	mov rdx, qword ptr [rdi]
	movzx ecx, byte ptr [rdx]
	xor eax, eax
	test cl, cl
	je .Ld915
	mov esi, 3
	jmp .Ld84b
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Ld840:
	movzx ecx, byte ptr [rdx]
	test cl, cl
	je .Ld915
.Ld84b:
	movzx r8d, cl
	inc rdx
	cmp r8b, -64
	jb .Ld8a6
	cmp r8b, -32
	mov ecx, 1
	sbb ecx, -1
	cmp r8b, -16
	cmovae ecx, esi
	mov r9d, 63
	shr r9d, cl
	and r9d, r8d
	mov r8d, r9d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ld880:
	movzx r9d, byte ptr [rdx]
	mov r10d, r9d
	and r10d, -64
	cmp r10d, 128
	jne .Ld8a6
	shl r8d, 6
	and r9d, 63
	or r8d, r9d
	inc rdx
	dec ecx
	jne .Ld880
.Ld8a6:
	cmp r8d, 9
	je .Ld910
	mov ecx, r8d
	and ecx, -16
	cmp ecx, 65024
	je .Ld840
	lea ecx, [r8 - 8203]
	cmp ecx, 5
	jb .Ld840
	lea ecx, [r8 - 768]
	cmp ecx, 112
	jb .Ld840
	cmp r8d, 32
	jb .Ld840
	lea ecx, [r8 - 127]
	cmp ecx, 33
	jb .Ld840
	cmp r8d, 65279
	je .Ld840
	cmp r8d, 8288
	je .Ld840
	mov eax, r8d
	jmp .Ld915
.Ld910:
	mov eax, 9
.Ld915:
	mov qword ptr [rdi], rdx
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size next_builtin_glyph_index, . - next_builtin_glyph_index
.endif

// Maps a Unicode code point to the index of the built-in font.
.ifndef FROM_C_map_codepoint_to_glyph
	.section .text.map_codepoint_to_glyph,"ax",@progbits
	.globl map_codepoint_to_glyph
	.type map_codepoint_to_glyph,@function
map_codepoint_to_glyph:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp edi, 9
	je .Ld972
	cmp edi, 160
	je .Ld972
	lea ecx, [rdi - 8192]
	cmp ecx, 11
	jb .Ld972
	cmp edi, 8239
	je .Ld972
	cmp edi, 12288
	je .Ld972
	cmp edi, 8722
	mov eax, 8211
	cmovne eax, edi
	cmp edi, 8209
	mov ecx, 45
	cmovne ecx, eax
	lea eax, [rcx - 32]
	cmp eax, 95
	jae .Ld974
.Ld972:
	pop rbp
	ret
.Ld974:
	mov eax, 98
	lea rdx, [rip + a0123456789Abcd]
.Ld980:
	movzx esi, word ptr [rdx + 2*rax - 6]
	cmp ecx, esi
	je .Ld9d1
	movzx esi, word ptr [rdx + 2*rax - 4]
	cmp ecx, esi
	je .Ld9d7
	movzx esi, word ptr [rdx + 2*rax - 2]
	cmp ecx, esi
	je .Ld9dd
	movzx esi, word ptr [rdx + 2*rax]
	cmp ecx, esi
	je .Ld972
	add rax, 4
	cmp rax, 214
	jne .Ld980
	lea eax, [rcx - 9632]
	cmp eax, 47
	ja .Ld9e2
	lea rcx, [rip + jpt_D9C8]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov eax, 216
	pop rbp
	ret
.Ld9d1:
	add rax, -3
	pop rbp
	ret
.Ld9d7:
	add rax, -2
	pop rbp
	ret
.Ld9dd:
	dec rax
	pop rbp
	ret
.Ld9e2:
	add ecx, 4294957293
	cmp ecx, 3
	ja .Lda04
	lea rax, [rip + jpt_D9FB]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	mov eax, 224
	pop rbp
	ret
.Lda04:
	mov eax, 226
	pop rbp
	ret
	mov eax, 222
	pop rbp
	ret
	mov eax, 213
	pop rbp
	ret
	mov eax, 215
	pop rbp
	ret
	mov eax, 220
	pop rbp
	ret
	mov eax, 223
	pop rbp
	ret
	mov eax, 218
	pop rbp
	ret
	mov eax, 217
	pop rbp
	ret
	mov eax, 214
	pop rbp
	ret
	mov eax, 219
	pop rbp
	ret
	mov eax, 221
	pop rbp
	ret
	mov eax, 211
	pop rbp
	ret
	mov eax, 212
	pop rbp
	ret
	mov eax, 225
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size map_codepoint_to_glyph, . - map_codepoint_to_glyph
.endif

// Converts a wanted pixel size into a scale factor.
.ifndef FROM_C_scale_pixel_size_to_font
	.section .text.scale_pixel_size_to_font,"ax",@progbits
	.globl scale_pixel_size_to_font
	.type scale_pixel_size_to_font,@function
scale_pixel_size_to_font:
	push rbp
	mov rbp, rsp
	mulss xmm0, dword ptr [rip + int_16c878]
	divss xmm0, dword ptr [rip + int_16c658]
	divss xmm0, xmm1
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size scale_pixel_size_to_font, . - scale_pixel_size_to_font
.endif

// Converts a font height into a text size with fixed factors.
.ifndef FROM_C_convert_height_to_text_size
	.section .text.convert_height_to_text_size,"ax",@progbits
	.globl convert_height_to_text_size
	.type convert_height_to_text_size,@function
convert_height_to_text_size:
	push rbp
	mov rbp, rsp
	mulss xmm0, dword ptr [rip + int_16c658]
	divss xmm0, dword ptr [rip + int_16c824]
	divss xmm0, dword ptr [rip + int_16c878]
	pop rbp
	ret
	.byte 0x66,0x90
	.size convert_height_to_text_size, . - convert_height_to_text_size
.endif

// Converts a text size into a font height with fixed factors.
.ifndef FROM_C_convert_text_size_to_height
	.section .text.convert_text_size_to_height,"ax",@progbits
	.globl convert_text_size_to_height
	.type convert_text_size_to_height,@function
convert_text_size_to_height:
	push rbp
	mov rbp, rsp
	mulss xmm0, dword ptr [rip + int_16c878]
	mulss xmm0, dword ptr [rip + int_16c7a8]
	divss xmm0, dword ptr [rip + int_16c658]
	pop rbp
	ret
	.byte 0x66,0x90
	.size convert_text_size_to_height, . - convert_text_size_to_height
.endif

// Fills the screen and texture rectangle of a glyph and returns its advance.
.ifndef FROM_C_compute_glyph_quad
	.section .text.compute_glyph_quad,"ax",@progbits
	.globl compute_glyph_quad
	.type compute_glyph_quad,@function
compute_glyph_quad:
	push rbp
	mov rbp, rsp
	movaps xmm2, xmm0
	movsxd rax, edi
	cmp edi, 210
	jg .Ldc26
	lea rcx, [rip + fonts_data_183f90]
	movzx ecx, word ptr [rcx + 2*rax]
	cvtsi2ss xmm3, ecx
	mulss xmm3, dword ptr [rip + fonts_int_16c918]
	lea rcx, [rip + fonts_data_184140]
	movzx ecx, byte ptr [rax + rcx]
	jmp .Ldc40
.Ldc26:
	cmp edi, 226
	mov edx, 18
	mov ecx, 29
	cmove ecx, edx
	lea edx, [rcx - 4]
	cvtsi2ss xmm3, edx
.Ldc40:
	mulss xmm2, dword ptr [rip + int_16c878]
	movaps xmm0, xmm2
	divss xmm0, dword ptr [rip + int_16c658]
	divss xmm0, xmm1
	xorps xmm1, xmm1
	cvtsi2ss xmm1, ecx
	unpcklps xmm2, xmm2
	mulps xmm2, xmmword ptr [rip + fonts_block_16c3f0]
	movlhps xmm2, xmm2
	movaps xmm4, xmm0
	unpcklps xmm4, xmm0
	movaps xmm5, xmmword ptr [rip + fonts_block_16bc60]
	divps xmm2, xmm5
	unpcklps xmm5, xmm1
	mulps xmm5, xmm4
	movsd xmm2, xmm5
	movupd xmmword ptr [rsi], xmm2
	xorpd xmm2, xmm2
	movupd xmmword ptr [rsi + 16], xmm2
	cmp edi, 210
	jg .Ldce6
	lea rcx, [rip + fonts_data_16d4e0]
	movzx ecx, word ptr [rcx + 2*rax]
	xorps xmm2, xmm2
	cvtsi2ss xmm2, ecx
	lea rdx, [rip + fonts_data_16d690]
	movzx eax, byte ptr [rax + rdx]
	shl eax, 3
	lea eax, [rax + 4*rax]
	xorps xmm4, xmm4
	cvtsi2ss xmm4, eax
	movaps xmm5, xmmword ptr [rip + fonts_block_16c400]
	cvtsi2ss xmm5, ecx
	unpcklps xmm1, xmm4
	addps xmm5, xmm1
	unpcklps xmm2, xmm4
	movlhps xmm2, xmm5
	mulps xmm2, xmmword ptr [rip + block_16c160]
	movups xmmword ptr [rsi + 16], xmm2
.Ldce6:
	mulss xmm0, xmm3
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size compute_glyph_quad, . - compute_glyph_quad
.endif

// Returns the width of a UTF-8 text in the built-in font at a size.
.ifndef FROM_C_measure_builtin_text_width
	.section .text.measure_builtin_text_width,"ax",@progbits
	.globl measure_builtin_text_width
	.type measure_builtin_text_width,@function
measure_builtin_text_width:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	movss dword ptr [rbp - 28], xmm1
	movss dword ptr [rbp - 32], xmm0
	mov qword ptr [rbp - 40], rdi
	lea rdi, [rbp - 40]
	call next_utf8_codepoint
	test eax, eax
	js .Lddb7
	movss xmm0, dword ptr [rbp - 32]
	mulss xmm0, dword ptr [rip + int_16c878]
	divss xmm0, dword ptr [rip + int_16c658]
	divss xmm0, dword ptr [rbp - 28]
	movss dword ptr [rbp - 32], xmm0
	xorps xmm0, xmm0
	movss dword ptr [rbp - 28], xmm0
	lea r14, [rip + fonts_data_183f90]
	lea rbx, [rbp - 40]
	mov r15d, 14
	jmp .Ldd99
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldd60:
	mov eax, eax
	movzx eax, word ptr [r14 + 2*rax]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	mulss xmm0, dword ptr [rip + fonts_int_16c918]
.Ldd76:
	movss xmm1, dword ptr [rbp - 32]
	mulss xmm0, xmm1
	movss xmm1, dword ptr [rbp - 28]
	addss xmm1, xmm0
	movss dword ptr [rbp - 28], xmm1
	mov rdi, rbx
	call next_utf8_codepoint
	test eax, eax
	js .Lddbf
.Ldd99:
	cmp eax, 211
	jb .Ldd60
	cmp eax, 226
	mov eax, 25
	cmove eax, r15d
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	jmp .Ldd76
.Lddb7:
	xorps xmm0, xmm0
	movss dword ptr [rbp - 28], xmm0
.Lddbf:
	movss xmm0, dword ptr [rbp - 28]
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size measure_builtin_text_width, . - measure_builtin_text_width
.endif

// Unsure: takes text items of one kind and computes the box of the whole run.
.ifndef FROM_C_layout_emoji_glyph_run
	.section .text.layout_emoji_glyph_run,"ax",@progbits
	.globl layout_emoji_glyph_run
	.type layout_emoji_glyph_run,@function
layout_emoji_glyph_run:
	cmp rsi, 4
	jae .Lf2e9
	xor eax, eax
	ret
.Lf2e9:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, qword ptr [rdi]
	cmp byte ptr [r14], 0
	jne .Lf374
	movss xmm0, dword ptr [r14 + 24]
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jne .Lf374
	jp .Lf374
	mov rbx, rcx
	mov r15, rdi
	mov r13, rsi
	mov r12, rdx
	xor ecx, ecx
	call count_joined_run_items
	cmp rax, 3
	jbe .Lf32e
	xor r13d, r13d
	jmp .Lf34a
.Lf32e:
	mov rdi, r15
	mov rsi, r13
	mov rdx, r12
	mov ecx, 1
	mov r12, rax
	call count_joined_run_items
	mov r13, rax
	mov rax, r12
.Lf34a:
	cmp rax, r13
	mov rsi, r13
	cmova rsi, rax
	cmp rsi, 4
	jb .Lf374
	mov rcx, rbx
	mov r12, rax
	mov edi, 2
	sub rdi, rsi
	movss xmm0, dword ptr [rip + int_16ca14]
	xor eax, eax
	jmp .Lf38e
.Lf374:
	xor eax, eax
.Lf376:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf385:
	inc rdi
	cmp rsi, 3
	jbe .Lf376
.Lf38e:
	mov rdx, rsi
	dec rsi
	js .Lf3a0
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rsi
	jmp .Lf3bc
.Lf3a0:
	mov r8, rsi
	shr r8
	mov r9d, esi
	and r9d, 1
	or r9, r8
	xorps xmm1, xmm1
	cvtsi2ss xmm1, r9
	addss xmm1, xmm1
.Lf3bc:
	mov r8d, 1
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf3d0:
	lea r9, [rdi + r8]
	cmp r9, 1
	je .Lf57a
	test r8, r8
	js .Lf3f0
	xorps xmm2, xmm2
	cvtsi2ss xmm2, r8
	jmp .Lf40c
	nop dword ptr [rax]
.Lf3f0:
	mov r9, r8
	shr r9
	mov r10d, r8d
	and r10d, 1
	or r10, r9
	xorps xmm2, xmm2
	cvtsi2ss xmm2, r10
	addss xmm2, xmm2
.Lf40c:
	divss xmm2, xmm1
	mov r9, qword ptr [r15 + 8*rsi]
	mov r10, qword ptr [r15 + 8*r8]
	movzx r11d, byte ptr [r14 + 28]
	movzx ebx, byte ptr [r9 + 28]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, r11d
	movzx r11d, byte ptr [r10 + 28]
	xorps xmm4, xmm4
	cvtsi2ss xmm4, ebx
	subss xmm4, xmm3
	xorps xmm5, xmm5
	cvtsi2ss xmm5, r11d
	mulss xmm4, xmm2
	addss xmm4, xmm3
	movaps xmm3, xmm4
	subss xmm3, xmm5
	movaps xmm6, xmm5
	subss xmm6, xmm4
	cmpltss xmm5, xmm4
	andps xmm3, xmm5
	andnps xmm5, xmm6
	orps xmm5, xmm3
	ucomiss xmm0, xmm5
	jb .Lf385
	movzx r11d, byte ptr [r14 + 29]
	movzx ebx, byte ptr [r9 + 29]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, r11d
	movzx r11d, byte ptr [r10 + 29]
	xorps xmm4, xmm4
	cvtsi2ss xmm4, ebx
	subss xmm4, xmm3
	xorps xmm5, xmm5
	cvtsi2ss xmm5, r11d
	mulss xmm4, xmm2
	addss xmm4, xmm3
	movaps xmm3, xmm4
	subss xmm3, xmm5
	movaps xmm6, xmm5
	subss xmm6, xmm4
	cmpltss xmm5, xmm4
	andps xmm3, xmm5
	andnps xmm5, xmm6
	orps xmm5, xmm3
	ucomiss xmm0, xmm5
	jb .Lf385
	movzx r11d, byte ptr [r14 + 30]
	movzx ebx, byte ptr [r9 + 30]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, r11d
	movzx r11d, byte ptr [r10 + 30]
	xorps xmm4, xmm4
	cvtsi2ss xmm4, ebx
	subss xmm4, xmm3
	xorps xmm5, xmm5
	cvtsi2ss xmm5, r11d
	mulss xmm4, xmm2
	addss xmm4, xmm3
	movaps xmm3, xmm4
	subss xmm3, xmm5
	movaps xmm6, xmm5
	subss xmm6, xmm4
	cmpltss xmm5, xmm4
	andps xmm3, xmm5
	andnps xmm5, xmm6
	orps xmm5, xmm3
	ucomiss xmm0, xmm5
	jb .Lf385
	movzx r11d, byte ptr [r14 + 31]
	movzx r9d, byte ptr [r9 + 31]
	movzx r10d, byte ptr [r10 + 31]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, r11d
	xorps xmm4, xmm4
	cvtsi2ss xmm4, r9d
	subss xmm4, xmm3
	mulss xmm4, xmm2
	cvtsi2ss xmm2, r10d
	addss xmm4, xmm3
	movaps xmm3, xmm4
	subss xmm3, xmm2
	movaps xmm5, xmm2
	subss xmm5, xmm4
	cmpltss xmm2, xmm4
	andps xmm3, xmm2
	andnps xmm2, xmm5
	orps xmm2, xmm3
	inc r8
	ucomiss xmm0, xmm2
	jae .Lf3d0
	jmp .Lf385
.Lf57a:
	mov rax, qword ptr [r15 + 8*rsi]
	cmp r13, r12
	seta byte ptr [rcx + 24]
	movsd xmm1, qword ptr [r14 + 8]
	movsd qword ptr [rcx], xmm1
	jbe .Lf5ab
	movss xmm0, dword ptr [r14 + 16]
	movss xmm2, dword ptr [rax + 12]
	addss xmm2, dword ptr [rax + 20]
	shufps xmm1, xmm1, 85
	subss xmm2, xmm1
	jmp .Lf5bf
.Lf5ab:
	movss xmm0, dword ptr [rax + 8]
	addss xmm0, dword ptr [rax + 16]
	subss xmm0, xmm1
	movss xmm2, dword ptr [r14 + 20]
.Lf5bf:
	movss dword ptr [rcx + 8], xmm0
	movss dword ptr [rcx + 12], xmm2
	mov esi, dword ptr [r14 + 28]
	mov dword ptr [rcx + 16], esi
	mov eax, dword ptr [rax + 28]
	mov dword ptr [rcx + 20], eax
	mov rax, rdx
	jmp .Lf376
	.byte 0x66,0x90
	.size layout_emoji_glyph_run, . - layout_emoji_glyph_run
.endif

// Counts following items that lie on the same line as the first.
.ifndef FROM_C_count_joined_run_items
	.section .text.count_joined_run_items,"ax",@progbits
	.globl count_joined_run_items
	.type count_joined_run_items,@function
count_joined_run_items:
	mov r8, rdx
	shr r8, 32
	test ecx, ecx
	mov r9d, edx
	cmovne r9d, r8d
	cmovne r8d, edx
	mov eax, 1
	cmp rsi, 2
	jb .Lf7ed
	push rbp
	mov rbp, rsp
	cvtsi2ss xmm0, r9
	cvtsi2ss xmm1, r8
	mov eax, 1
	xorps xmm2, xmm2
	movss xmm3, dword ptr [rip + int_16c65c]
	movss xmm4, dword ptr [rip + int_16c87c]
	movzx edx, cl
	jmp .Lf63c
	.byte 0x66,0x90
.Lf630:
	inc rax
	cmp rsi, rax
	je .Lf7e9
.Lf63c:
	mov r8, qword ptr [rdi + 8*rax]
	cmp byte ptr [r8], 0
	jne .Lf7ec
	mov r9, qword ptr [rdi + 8*rax - 8]
	movzx r10d, byte ptr [r8 + 1]
	cmp r10b, byte ptr [r9 + 1]
	jne .Lf7ec
	movss xmm5, dword ptr [r8 + 24]
	ucomiss xmm5, xmm2
	jne .Lf7ec
	jp .Lf7ec
	movss xmm9, dword ptr [r9 + 8]
	movss xmm5, dword ptr [r9 + 12]
	movaps xmm7, xmm9
	test cl, cl
	jne .Lf68a
	movaps xmm7, xmm5
.Lf68a:
	movss xmm8, dword ptr [r8 + 8]
	movss xmm6, dword ptr [r8 + 12]
	movaps xmm10, xmm8
	jne .Lf6a0
	movaps xmm10, xmm6
.Lf6a0:
	mulss xmm7, xmm1
	mulss xmm10, xmm1
	movaps xmm11, xmm7
	subss xmm11, xmm10
	movaps xmm12, xmm10
	subss xmm12, xmm7
	cmpltss xmm10, xmm7
	andps xmm11, xmm10
	andnps xmm10, xmm12
	orps xmm10, xmm11
	ucomiss xmm10, xmm3
	ja .Lf7ec
	movss xmm10, dword ptr [r9 + 16]
	movss xmm7, dword ptr [r9 + 20]
	lea r9, [r8 + 16]
	add r8, 20
	movaps xmm11, xmm10
	test cl, cl
	jne .Lf6f7
	movaps xmm11, xmm7
.Lf6f7:
	mulss xmm11, xmm1
	cmovne r8, r9
	movss xmm12, dword ptr [r8]
	mulss xmm12, xmm1
	movaps xmm13, xmm11
	subss xmm13, xmm12
	movaps xmm14, xmm12
	subss xmm14, xmm11
	cmpltss xmm12, xmm11
	andps xmm13, xmm12
	andnps xmm12, xmm14
	orps xmm12, xmm13
	ucomiss xmm12, xmm3
	ja .Lf7ec
	test cl, cl
	je .Lf7d0
	je .Lf7da
.Lf746:
	jne .Lf74c
.Lf748:
	movaps xmm6, xmm8
.Lf74c:
	mulss xmm5, xmm0
	mulss xmm6, xmm0
	ucomiss xmm5, xmm6
	jae .Lf7ec
	mulss xmm7, xmm0
	addss xmm5, xmm7
	movaps xmm8, xmm5
	subss xmm8, xmm6
	movaps xmm9, xmm6
	subss xmm9, xmm5
	cmpltss xmm6, xmm5
	andps xmm8, xmm6
	andnps xmm6, xmm9
	orps xmm6, xmm8
	ucomiss xmm6, xmm4
	ja .Lf7ec
	cmp rax, 2
	jb .Lf630
	mov r8, qword ptr [rdi]
	movss xmm5, dword ptr [r8 + 4*rdx + 16]
	mulss xmm5, xmm0
	movaps xmm6, xmm7
	subss xmm6, xmm5
	movaps xmm8, xmm5
	subss xmm8, xmm7
	cmpltss xmm5, xmm7
	andps xmm6, xmm5
	andnps xmm5, xmm8
	orps xmm5, xmm6
	ucomiss xmm5, xmm4
	jbe .Lf630
	jmp .Lf7ec
	nop
.Lf7d0:
	movaps xmm5, xmm9
	jne .Lf746
.Lf7da:
	movaps xmm7, xmm10
	je .Lf748
	jmp .Lf74c
.Lf7e9:
	mov rax, rsi
.Lf7ec:
	pop rbp
.Lf7ed:
	ret
	.byte 0x66,0x90
	.size count_joined_run_items, . - count_joined_run_items
.endif

// Starts a search in a sorted glyph table if it is not empty.
.ifndef FROM_C_find_font_glyph_entry
	.section .text.find_font_glyph_entry,"ax",@progbits
	.globl find_font_glyph_entry
	.type find_font_glyph_entry,@function
find_font_glyph_entry:
	mov rcx, qword ptr [rdi + 32]
	mov rax, qword ptr [rdi + 40]
	mov rdx, rax
	sub rdx, rcx
	.byte 0x74,0x51
	.size find_font_glyph_entry, . - find_font_glyph_entry
.endif

// Binary searches 28-byte entries for a key.
.ifndef FROM_C_search_glyph_entry
	.section .text.search_glyph_entry,"ax",@progbits
	.globl search_glyph_entry
	.type search_glyph_entry,@function
search_glyph_entry:
	push rbp
	mov rbp, rsp
	sar rdx, 2
	movabs rdi, 7905747460161236407
	imul rdi, rdx
	mov rdx, rdi
.L460ad:
	shr rdx
	lea r8, [rdx + 8*rdx]
	lea r8, [r8 + 2*r8]
	add r8, rdx
	cmp dword ptr [rcx + r8], esi
	jae .L460ce
	not rdx
	add rdx, rdi
	add rcx, r8
	add rcx, 28
.L460ce:
	mov rdi, rdx
	test rdx, rdx
	jne .L460ad
	cmp rcx, rax
	je .L460e8
	xor eax, eax
	cmp dword ptr [rcx], esi
	cmove rax, rcx
	jmp .L460ea
	.globl inside_460e5
inside_460e5:
	xor eax, eax
	ret
.L460e8:
	xor eax, eax
.L460ea:
	pop rbp
	ret
	.size search_glyph_entry, . - search_glyph_entry
.endif

// Reads a movie file of the game and reports why it cannot be used.
.ifndef FROM_C_read_game_movie
	.section .text.read_game_movie,"ax",@progbits
	.globl read_game_movie
	.type read_game_movie,@function
read_game_movie:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov qword ptr [rbp - 72], r9
	mov rbx, rcx
	mov r12, rdx
	mov r13, rsi
	mov qword ptr [rbp - 48], rdi
	lea r15, [rbp - 88]
	mov qword ptr [r15], rcx
	lea r14, [rbp - 240]
	mov rdi, r14
	mov qword ptr [rbp - 80], r8
	mov rsi, r8
	call string_assign_from_cstring
	mov rdi, r14
	xor esi, esi
	call string_push_back
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [rbp - 112], rax
	movups xmm0, xmmword ptr [r14]
	movaps xmmword ptr [rbp - 128], xmm0
	mov edi, 65664
	call operator_new
	mov r14, rax
	mov edx, 65664
	mov rdi, rax
	xor esi, esi
	call memset
	mov qword ptr [rbp - 104], r15
	cmp rbx, 128
	jae .L462d8
.L46175:
	lea rbx, [rbp - 264]
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 80]
	call string_assign_from_cstring
	lea rdx, [rip + aItHasNoMovie]
	xor r12d, r12d
	mov rdi, rbx
	xor esi, esi
	call string_replace_with_cstring
	movups xmm0, xmmword ptr [rax]
	lea rdi, [rbp - 176]
	movaps xmmword ptr [rdi], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rax + 16], r12
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	lea rsi, [rip + aInIts]
	call string_append_cstring
	movups xmm0, xmmword ptr [rax]
	lea rbx, [rbp - 208]
	movaps xmmword ptr [rbx], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbx + 16], rcx
	mov qword ptr [rax + 16], r12
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov rsi, qword ptr [rbp - 88]
	lea r15, [rbp - 152]
	mov rdi, r15
	call string_construct_from_cstring
	movzx eax, byte ptr [r15]
	mov edx, eax
	shr edx
	test al, 1
	lea rax, [rbp - 151]
	mov rsi, qword ptr [rax + 15]
	cmove rsi, rax
	cmovne rdx, qword ptr [rax + 7]
	mov rdi, rbx
	call inside_370bc
	movups xmm0, xmmword ptr [rax]
	lea rbx, [rbp - 240]
	movaps xmmword ptr [rbx], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbx + 16], rcx
	mov qword ptr [rax + 16], r12
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	lea rsi, [rip + aBytes]
	mov rdi, rbx
	call string_append_cstring
	movups xmm0, xmmword ptr [rax]
	mov r15, qword ptr [rbp - 48]
	movups xmmword ptr [r15], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [r15 + 16], rcx
	mov qword ptr [rax + 16], r12
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	test byte ptr [rbx], 1
	je .L4627b
	mov rdi, qword ptr [rbp - 224]
	call operator_delete
.L4627b:
	test byte ptr [rbp - 152], 1
	je .L46290
	mov rdi, qword ptr [rbp - 136]
	call operator_delete
.L46290:
	test byte ptr [rbp - 208], 1
	je .L462a5
	mov rdi, qword ptr [rbp - 192]
	call operator_delete
.L462a5:
	test byte ptr [rbp - 176], 1
	je .L462ba
	mov rdi, qword ptr [rbp - 160]
	call operator_delete
.L462ba:
	test byte ptr [rbp - 264], 1
	je .L46554
	mov rdi, qword ptr [rbp - 248]
	call operator_delete
	jmp .L46554
.L462d8:
	xor r15d, r15d
	mov qword ptr [rbp - 64], r12
	mov qword ptr [rbp - 56], r13
.L462e3:
	sub rbx, r15
	mov eax, 65664
	cmp rbx, rax
	cmovae rbx, rax
	mov rdi, r12
	mov rsi, r15
	mov rdx, r14
	mov ecx, ebx
	call r13
	cmp rax, rbx
	jne .L46541
	mov edi, 65536
	cmp ebx, 128
	jb .L46391
	mov rcx, qword ptr [rbp - 88]
	sub rcx, r15
	mov rax, r14
	xor r12d, r12d
.L46323:
	movzx edx, word ptr [r14 + r12]
	xor edx, 17991
	movzx esi, byte ptr [r14 + r12 + 2]
	xor esi, 88
	or si, dx
	jne .L46367
	mov dl, byte ptr [r14 + r12 + 3]
	cmp dl, 5
	jb .L46367
	cmp dl, 64
	ja .L46367
	mov r13d, dword ptr [r14 + r12 + 4]
	cmp r13d, 128
	jb .L46367
	cmp r13d, 16777216
	ja .L46367
	cmp rcx, r13
	jae .L463d1
.L46367:
	cmp r12, 65519
	ja .L46389
	lea rdx, [r12 + 144]
	add rcx, -16
	add r12, 16
	add rax, 16
	cmp rdx, rbx
	jbe .L46323
.L46389:
	mov r12, qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 56]
.L46391:
	mov r8, qword ptr [rbp + 16]
.L46395:
	test r8, r8
	je .L463b5
	mov rbx, r15
	mov r15, r13
	mov r13, r12
	mov r12, rdi
	call r8
	mov rdi, r12
	mov r12, r13
	mov r13, r15
	mov r15, rbx
.L463b5:
	add r15, rdi
	lea rax, [r15 + 128]
	mov rbx, qword ptr [rbp - 88]
	cmp rax, rbx
	jbe .L462e3
	jmp .L46175
.L463d1:
	movzx edx, byte ptr [rbp - 128]
	mov ecx, edx
	shr ecx
	test dl, 1
	mov rdx, qword ptr [rbp - 112]
	lea rsi, [rbp - 127]
	cmove rdx, rsi
	cmovne rcx, qword ptr [rbp - 120]
	test rcx, rcx
	mov r8, qword ptr [rbp + 16]
	je .L464a4
	cmp rcx, 128
	jg .L4648d
	lea rsi, [r14 + r12]
	mov rdi, r14
	sub rdi, rcx
	add rdi, r12
	add rdi, 129
	cmp rsi, rdi
	je .L4648d
	movsx r11d, byte ptr [rdx]
	xor r9d, r9d
	mov dword ptr [rbp - 92], r11d
.L4642b:
	lea r10, [r14 + r9]
	movzx r10d, byte ptr [r12 + r10]
	cmp r10d, r11d
	jne .L46473
	lea r10, [rax + r9]
	mov r11d, 1
.L46443:
	cmp rcx, r11
	je .L46484
	movzx ebx, byte ptr [r10 + r11]
	movsx r8d, byte ptr [rdx + r11]
	inc r11
	cmp ebx, r8d
	mov r8, qword ptr [rbp + 16]
	je .L46443
	lea r10, [r9 + rsi]
	inc r10
	inc r9
	cmp rdi, r10
	mov r11d, dword ptr [rbp - 92]
	jne .L4642b
	jmp .L4648d
.L46473:
	lea r10, [r9 + rsi]
	inc r10
	inc r9
	cmp rdi, r10
	jne .L4642b
	jmp .L4648d
.L46484:
	cmp r9, 128
	jne .L464a4
.L4648d:
	lea edi, [r12 + r13]
	add edi, 15
	and edi, -16
	mov r12, qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 56]
	jmp .L46395
.L464a4:
	mov rdi, qword ptr [rbp - 72]
	mov rax, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	sub rcx, rax
	mov rsi, r13
	sub rsi, rcx
	jbe .L464c5
	call vector_append_zero_bytes
	mov rdi, qword ptr [rbp - 72]
	jmp .L464ce
.L464c5:
	jae .L464ce
	add rax, r13
	mov qword ptr [rdi + 8], rax
.L464ce:
	add r15, r12
	xor eax, eax
	mov r12d, r13d
.L464d6:
	mov ecx, 65536
	cmp r12d, ecx
	mov ebx, 65536
	cmovb ebx, r12d
	mov rdx, qword ptr [rdi]
	mov qword ptr [rbp - 80], rax
	add rdx, rax
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r15
	mov ecx, ebx
	call qword ptr [rbp - 56]
	cmp rax, rbx
	jne .L46541
	mov rax, qword ptr [rbp + 16]
	test rax, rax
	je .L4650d
	call rax
.L4650d:
	mov rax, qword ptr [rbp - 80]
	mov ecx, 65536
	add rax, rcx
	add r12d, 4294901760
	add r15, rcx
	cmp rax, r13
	mov rdi, qword ptr [rbp - 72]
	jb .L464d6
	lea rsi, [rip + data_15b0c2]
	mov r15, qword ptr [rbp - 48]
	mov rdi, r15
	call string_assign_from_cstring
	jmp .L46554
.L46541:
	lea rsi, [rbp - 104]
	mov rdi, qword ptr [rbp - 48]
	mov rdx, r15
	mov r15, rdi
	call make_read_failure_message
.L46554:
	mov rdi, r14
	call operator_delete
	test byte ptr [rbp - 128], 1
	je .L4656b
	mov rdi, qword ptr [rbp - 112]
	call operator_delete
.L4656b:
	mov rax, r15
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_game_movie, . - read_game_movie
.endif

// Builds the message saying a file cannot be read at a position.
.ifndef FROM_C_make_read_failure_message
	.section .text.make_read_failure_message,"ax",@progbits
	.globl make_read_failure_message
	.type make_read_failure_message,@function
make_read_failure_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 128
	mov r14, rsi
	mov rbx, rdi
	lea r15, [rbp - 136]
	mov rdi, r15
	mov rsi, rdx
	call string_construct_from_cstring
	lea rdx, [rip + aItCannotBeRead]
	xor r12d, r12d
	mov rdi, r15
	xor esi, esi
	call string_replace_with_cstring
	movups xmm0, xmmword ptr [rax]
	lea rdi, [rbp - 80]
	movaps xmmword ptr [rdi], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rax + 16], r12
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	lea rsi, [rip + aOf]
	call string_append_cstring
	movups xmm0, xmmword ptr [rax]
	lea r15, [rbp - 112]
	movaps xmmword ptr [r15], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [r15 + 16], rcx
	mov qword ptr [rax + 16], r12
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov rax, qword ptr [r14]
	mov rsi, qword ptr [rax]
	lea r14, [rbp - 56]
	mov rdi, r14
	call string_construct_from_cstring
	movzx eax, byte ptr [r14]
	mov edx, eax
	shr edx
	test al, 1
	lea rax, [rbp - 55]
	mov rsi, qword ptr [rax + 15]
	cmove rsi, rax
	cmovne rdx, qword ptr [rax + 7]
	mov rdi, r15
	call inside_370bc
	movups xmm0, xmmword ptr [rax]
	lea r14, [rbp - 160]
	movaps xmmword ptr [r14], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [r14 + 16], rcx
	mov qword ptr [rax + 16], r12
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	lea rsi, [rip + aBytes]
	mov rdi, r14
	call string_append_cstring
	movups xmm0, xmmword ptr [rax]
	movups xmmword ptr [rbx], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbx + 16], rcx
	mov qword ptr [rax + 16], r12
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	test byte ptr [r14], 1
	je .L46721
	mov rdi, qword ptr [rbp - 144]
	call operator_delete
.L46721:
	test byte ptr [rbp - 56], 1
	je .L46730
	mov rdi, qword ptr [rbp - 40]
	call operator_delete
.L46730:
	test byte ptr [rbp - 112], 1
	je .L4673f
	mov rdi, qword ptr [rbp - 96]
	call operator_delete
.L4673f:
	test byte ptr [rbp - 80], 1
	je .L4674e
	mov rdi, qword ptr [rbp - 64]
	call operator_delete
.L4674e:
	test byte ptr [rbp - 136], 1
	je .L46760
	mov rdi, qword ptr [rbp - 120]
	call operator_delete
.L46760:
	mov rax, rbx
	add rsp, 128
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size make_read_failure_message, . - make_read_failure_message
.endif

// Parses a GFX or SWF movie and takes its letters and icons.
.ifndef FROM_C_load_fonts_and_icons_from_movie
	.section .text.load_fonts_and_icons_from_movie,"ax",@progbits
	.globl load_fonts_and_icons_from_movie
	.type load_fonts_and_icons_from_movie,@function
load_fonts_and_icons_from_movie:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 392
	mov r14, r8
	mov r12, rdx
	mov r15, rsi
	mov rbx, rdi
	xorps xmm0, xmm0
	lea rax, [rbp - 432]
	movaps xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	mov rdi, qword ptr [rcx]
	mov rsi, qword ptr [rcx + 8]
	sub rsi, rdi
	lea r13, [r15 + 48]
	mov rdx, r13
	mov rcx, rax
	call walk_movie_tags
	test al, al
	je .L46a56
	mov qword ptr [rbp - 104], r12
	mov qword ptr [rbp - 360], r14
	mov qword ptr [rbp - 336], rbx
	mov r14, qword ptr [r15 + 96]
	mov qword ptr [rbp - 120], r15
	lea r12, [r15 + 104]
	cmp r14, r12
	je .L469b8
	lea rbx, [rbp - 200]
	mov rax, qword ptr [rbp - 120]
	add rax, 144
	mov qword ptr [rbp - 112], rax
.L46806:
	lea r15, [r14 + 32]
	mov rdi, r15
	mov esi, 46
	mov rdx, -1
	call string_rfind_char
	lea rdx, [rax + 1]
	lea rdi, [rbp - 224]
	mov rsi, r15
	mov rcx, -1
	lea r15, [rbp - 320]
	mov r8, r15
	call basic_string_init_substring
	xor eax, eax
	mov qword ptr [rbx + 16], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	movaps xmm1, xmmword ptr [rip + fonts_block_16b7c0]
	movups xmmword ptr [rbp - 176], xmm1
	movzx esi, word ptr [r14 + 56]
	movaps xmm1, xmmword ptr [rip + block_16c4f0]
	movaps xmmword ptr [rbp - 80], xmm1
	mov qword ptr [rbp - 64], rax
	movaps xmm1, xmmword ptr [rip + block_16bc10]
	movaps xmmword ptr [rbp - 320], xmm1
	lea rax, [rbp - 304]
	movaps xmmword ptr [rax], xmm0
	mov rdi, r13
	lea rdx, [rbp - 80]
	mov rcx, r15
	mov r8, rbx
	xor r9d, r9d
	call collect_shapes_of_character
	mov rdi, qword ptr [rbp - 200]
	mov rax, qword ptr [rbp - 192]
	movupd xmm1, xmmword ptr [rbp - 176]
	cmp rdi, rax
	je .L46936
	mov rcx, rdi
.L468bb:
	movsd xmm2, qword ptr [rcx + 12]
	movsd xmm3, qword ptr [rcx + 20]
	movsd xmm4, qword ptr [rcx + 28]
	xor edx, edx
.L468cc:
	mov rsi, qword ptr [rcx]
	mov r8d, edx
	and r8d, 1
	xor r9d, r9d
	cmp edx, 2
	setae r9b
	movss xmm0, dword ptr [rsi + 8*r9 + 76]
	movsldup xmm0, xmm0
	mulps xmm0, xmm3
	movss xmm5, dword ptr [rsi + 8*r8 + 72]
	movsldup xmm5, xmm5
	mulps xmm5, xmm2
	addps xmm5, xmm0
	addps xmm5, xmm4
	movddup xmm6, xmm5
	movapd xmm0, xmm1
	movsd xmm0, xmm5
	movapd xmm7, xmm1
	unpcklpd xmm7, xmm5
	cmpltps xmm0, xmm7
	blendvps xmm1, xmm6, xmm0
	movups xmmword ptr [rbp - 176], xmm1
	inc edx
	cmp edx, 4
	jne .L468cc
	add rcx, 72
	cmp rcx, rax
	jne .L468bb
.L46936:
	movaps xmm0, xmm1
	unpckhpd xmm0, xmm1
	cmpltps xmm1, xmm0
	unpcklps xmm1, xmm1
	movmskpd eax, xmm1
	cmp eax, 3
	jne .L46964
	mov rdi, qword ptr [rbp - 112]
	lea rsi, [rbp - 224]
	call vector_push_back_shape
	mov rdi, qword ptr [rbp - 200]
.L46964:
	test rdi, rdi
	je .L46975
	mov qword ptr [rbp - 192], rdi
	call operator_delete
.L46975:
	test byte ptr [rbp - 224], 1
	je .L4698a
	mov rdi, qword ptr [rbp - 208]
	call operator_delete
.L4698a:
	mov rcx, qword ptr [r14 + 8]
	test rcx, rcx
	je .L469a0
.L46993:
	mov rax, rcx
	mov rcx, qword ptr [rcx]
	test rcx, rcx
	jne .L46993
	jmp .L469ac
.L469a0:
	mov rax, qword ptr [r14 + 16]
	cmp qword ptr [rax], r14
	mov r14, rax
	jne .L469a0
.L469ac:
	mov r14, rax
	cmp rax, r12
	jne .L46806
.L469b8:
	mov r12, qword ptr [rbp - 120]
	mov rdi, qword ptr [r12 + 144]
	mov rsi, qword ptr [r12 + 152]
	mov rax, rsi
	sub rax, rdi
	sar rax, 6
	bsr rax, rax
	xor eax, 63
	add eax, eax
	xor rax, 126
	xor edx, edx
	cmp rsi, rdi
	cmovne rdx, rax
	mov ecx, 1
	call sort_named_records
	mov rdi, r12
	mov rsi, qword ptr [rbp - 104]
	call move_assign_vector
	mov r14, qword ptr [r12]
	mov r13, qword ptr [r12 + 8]
	sub r13, r14
	cmp r13, 12
	jb .L46a40
	movzx eax, word ptr [r14]
	xor eax, 17991
	movzx ecx, byte ptr [r14 + 2]
	xor ecx, 88
	or cx, ax
	je .L46a71
	movzx eax, word ptr [r14]
	xor eax, 22342
	movzx ecx, byte ptr [r14 + 2]
	xor ecx, 83
	or cx, ax
	je .L46a71
.L46a40:
	lea rsi, [rip + aFontsNotAnUnco]
	mov rbx, qword ptr [rbp - 336]
	mov rdi, rbx
	jmp .L46b00
.L46a56:
	lea rsi, [rip + aIcons]
	lea rdx, [rbp - 432]
	mov rdi, rbx
	call inside_376f4
	jmp .L46b05
.L46a71:
	xor esi, esi
	xor ecx, ecx
.L46a75:
	mov edx, ecx
	lea rax, [rsi + 64]
	mov rcx, rax
	shr rcx, 3
	cmp rcx, r13
	jae .L46ad0
	movzx eax, byte ptr [r14 + rcx]
	mov ecx, esi
	xor cl, 7
	shr eax, cl
	and eax, 1
	lea ecx, [rax + 2*rdx]
	inc rsi
	cmp esi, 5
	jne .L46a75
	test ecx, ecx
	jle .L46acb
	shl edx, 3
	lea ecx, [rdx + 4*rax]
	neg ecx
	mov eax, 69
.L46ab2:
	mov rdx, rax
	shr rdx, 3
	cmp rdx, r13
	jae .L46ad0
	inc rax
	lea edx, [rcx + rax]
	cmp edx, 69
	jne .L46ab2
	jmp .L46ad0
.L46acb:
	mov eax, 69
.L46ad0:
	add rax, 7
	shr rax, 3
	lea rdx, [rax + 6]
	lea rcx, [rip + aFontsALetterTh]
	mov qword ptr [rbp - 328], rcx
	cmp rdx, r13
	jbe .L46b2f
.L46aef:
	mov rbx, qword ptr [rbp - 336]
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 328]
.L46b00:
	call string_assign_from_cstring
.L46b05:
	test byte ptr [rbp - 432], 1
	je .L46b1a
	mov rdi, qword ptr [rbp - 416]
	call operator_delete
.L46b1a:
	mov rax, rbx
	add rsp, 392
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L46b2f:
	add rax, 4
	lea rcx, [r12 + 24]
	mov qword ptr [rbp - 344], rcx
	lea r15, [rbp - 80]
	mov qword ptr [rbp - 96], r14
	mov qword ptr [rbp - 88], r13
.L46b4b:
	movzx ecx, byte ptr [r14 + rax]
	movzx r8d, byte ptr [r14 + rax + 1]
	mov esi, ecx
	and esi, 63
	cmp rsi, 63
	jne .L46b95
	lea rdi, [rax + 6]
	cmp rdi, r13
	ja .L46aef
	movzx edx, byte ptr [r14 + rdx]
	movzx esi, byte ptr [r14 + rax + 3]
	shl esi, 8
	or rsi, rdx
	movzx edx, byte ptr [r14 + rax + 4]
	shl edx, 16
	or rdx, rsi
	movzx esi, byte ptr [r14 + rax + 5]
	shl esi, 24
	or rsi, rdx
	jmp .L46b98
.L46b95:
	mov rdi, rdx
.L46b98:
	mov rax, r13
	sub rax, rdi
	cmp rsi, rax
	ja .L46aef
	shl r8d, 8
	or r8d, ecx
	mov eax, r8d
	and eax, -64
	cmp eax, 4800
	jne .L46c65
	mov dword ptr [rbp - 132], r8d
	mov qword ptr [rbp - 368], rdi
	lea rcx, [r14 + rdi]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	xor ebx, ebx
	mov qword ptr [rbp - 272], rbx
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 80], rcx
	mov qword ptr [rbp - 104], rsi
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 64], rbx
	mov byte ptr [rbp - 56], 1
	mov rdi, r15
	call read_swf_u16
	mov rdx, qword ptr [rbp - 64]
	add rdx, 7
	and rdx, -8
	mov qword ptr [rbp - 64], rdx
	mov rax, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 72]
	xor r15d, r15d
.L46c2d:
	mov rsi, rdx
	shr rsi, 3
	cmp rsi, rcx
	jae .L46c74
	add r15b, r15b
	mov edi, ebx
	xor dil, 7
	movzx esi, byte ptr [rax + rsi]
	movzx edi, dil
	bt esi, edi
	setb sil
	or r15b, sil
	inc rdx
	mov qword ptr [rbp - 64], rdx
	inc rbx
	cmp ebx, 8
	jne .L46c2d
	jmp .L46c7b
.L46c65:
	cmp r8d, 64
	jae .L4732b
	jmp .L473a4
.L46c74:
	mov byte ptr [rbp - 56], 0
	xor r15d, r15d
.L46c7b:
	add rdx, 7
	and rdx, -8
	lea rdi, [rdx + 8]
	xor r8d, r8d
.L46c8a:
	lea rsi, [rdx + r8]
	mov r9, rsi
	shr r9, 3
	cmp r9, rcx
	jae .L46ca8
	inc r8
	cmp r8d, 8
	jne .L46c8a
	mov rsi, rdi
	jmp .L46cac
.L46ca8:
	mov byte ptr [rbp - 56], 0
.L46cac:
	add rsi, 7
	and rsi, -8
	mov qword ptr [rbp - 64], rsi
	xor edx, edx
	xor ebx, ebx
.L46cbc:
	mov rdi, rsi
	shr rdi, 3
	cmp rdi, rcx
	jae .L46d92
	movzx edi, byte ptr [rax + rdi]
	mov r8d, edx
	xor r8b, 7
	movzx r8d, r8b
	xor r9d, r9d
	bt edi, r8d
	setb r9b
	lea ebx, [r9 + 2*rbx]
	inc edx
	inc rsi
	mov qword ptr [rbp - 64], rsi
	cmp edx, 8
	jne .L46cbc
	and ebx, 255
	je .L46d96
	cmp byte ptr [rbp - 56], 0
	je .L46d96
	xor r14d, r14d
	mov al, 1
.L46d13:
	mov rcx, qword ptr [rbp - 64]
	add rcx, 7
	and rcx, -8
	mov qword ptr [rbp - 64], rcx
	mov rdx, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 72]
	xor edi, edi
	xor r8d, r8d
.L46d30:
	mov r9, rcx
	shr r9, 3
	cmp r9, rsi
	jae .L46d92
	mov r10d, r8d
	add r10b, r8b
	mov r8d, edi
	xor r8b, 7
	movzx r9d, byte ptr [rdx + r9]
	movzx r8d, r8b
	bt r9d, r8d
	setb r8b
	or r8b, r10b
	inc rcx
	mov qword ptr [rbp - 64], rcx
	inc rdi
	cmp edi, 8
	jne .L46d30
	test r8b, r8b
	je .L46d84
	movsx esi, r8b
	lea rdi, [rbp - 320]
	call string_push_back
	mov al, byte ptr [rbp - 56]
.L46d84:
	inc r14d
	cmp r14d, ebx
	jae .L46d96
	test al, al
	jne .L46d13
	jmp .L46d96
.L46d92:
	mov byte ptr [rbp - 56], 0
.L46d96:
	lea rdi, [rbp - 80]
	call read_swf_u16
	movzx r12d, ax
	mov rax, qword ptr [rbp - 64]
	add rax, 7
	mov qword ptr [rbp - 352], rax
	and rax, -8
	mov qword ptr [rbp - 64], rax
	lea rbx, [r12 + 1]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	mov qword ptr [rbp - 240], 0
	lea rdi, [rbp - 256]
	mov rsi, rbx
	call vector_allocate_u32
	mov r14, qword ptr [rbp - 248]
	mov qword ptr [rbp - 112], r12
	lea rdx, [4*r12 + 4]
	mov rdi, r14
	xor esi, esi
	call memset
	lea rbx, [r14 + 4*rbx]
	mov qword ptr [rbp - 248], rbx
	mov r14, qword ptr [rbp - 256]
.L46e12:
	cmp r14, rbx
	je .L46e44
	lea r13, [rbp - 80]
	mov rdi, r13
	call read_swf_u16
	movzx r12d, ax
	test r15b, 8
	je .L46e3b
	mov rdi, r13
	call read_swf_u16
	shl eax, 16
	or r12d, eax
.L46e3b:
	mov dword ptr [r14], r12d
	add r14, 4
	jmp .L46e12
.L46e44:
	cmp byte ptr [rbp - 56], 0
	je .L47200
	mov rcx, qword ptr [rbp - 352]
	shr rcx, 3
	mov rax, qword ptr [rbp - 256]
	mov rbx, qword ptr [rbp - 112]
	mov eax, dword ptr [rax + 4*rbx]
	mov r13, rcx
	add rax, rcx
	shl rax, 3
	mov rcx, qword ptr [rbp - 128]
	mov qword ptr [rbp - 80], rcx
	mov rcx, qword ptr [rbp - 104]
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 64], rax
	mov byte ptr [rbp - 56], 1
	lea rdi, [rbp - 288]
	mov rsi, rbx
	call vector_resize_28b
	test rbx, rbx
	mov r12, qword ptr [rbp - 120]
	je .L46f6b
	mov rax, qword ptr [rbp - 128]
	lea rbx, [rax + r13]
	xor r14d, r14d
.L46eb0:
	test r15b, 4
	jne .L46f0d
	mov rax, qword ptr [rbp - 64]
	add rax, 7
	and rax, -8
	mov qword ptr [rbp - 64], rax
	mov rdx, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 72]
	xor edi, edi
	xor ecx, ecx
.L46ed2:
	mov r8, rax
	shr r8, 3
	cmp r8, rsi
	jae .L46f1b
	movzx r8d, byte ptr [rdx + r8]
	mov r9d, edi
	xor r9b, 7
	movzx r9d, r9b
	xor r10d, r10d
	bt r8d, r9d
	setb r10b
	lea ecx, [r10 + 2*rcx]
	inc edi
	inc rax
	mov qword ptr [rbp - 64], rax
	cmp edi, 8
	jne .L46ed2
	jmp .L46f21
.L46f0d:
	lea rdi, [rbp - 80]
	call read_swf_u16
	movzx eax, ax
	jmp .L46f24
.L46f1b:
	mov byte ptr [rbp - 56], 0
	xor ecx, ecx
.L46f21:
	movzx eax, cl
.L46f24:
	mov ecx, ebx
	sub ecx, dword ptr [r12]
	mov rdx, qword ptr [rbp - 256]
	add ecx, dword ptr [rdx + 4*r14]
	mov rdx, qword ptr [rbp - 288]
	lea rsi, [r14 + 8*r14]
	lea rsi, [rsi + 2*rsi]
	add rsi, r14
	mov dword ptr [rdx + rsi], eax
	mov dword ptr [rdx + rsi + 4], ecx
	inc r14
	xorps xmm0, xmm0
	movups xmmword ptr [rdx + rsi + 8], xmm0
	mov dword ptr [rdx + rsi + 24], 0
	cmp r14, qword ptr [rbp - 112]
	jne .L46eb0
.L46f6b:
	test r15b, r15b
	lea r15, [rbp - 80]
	js .L4720b
.L46f78:
	cmp byte ptr [rbp - 56], 0
	je .L4728d
	cmp word ptr [rbp - 112], 0
	mov r14, qword ptr [rbp - 360]
	mov rcx, qword ptr [rbp - 104]
	je .L47185
	xor ebx, ebx
.L46f9a:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 160], xmm0
	movaps xmmword ptr [rbp - 176], xmm0
	movaps xmmword ptr [rbp - 192], xmm0
	movaps xmmword ptr [rbp - 208], xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	mov qword ptr [rbp - 144], 0
	mov rax, qword ptr [rbp - 256]
	mov eax, dword ptr [rax + 4*rbx]
	add rax, r13
	mov rdx, qword ptr [rbp - 128]
	mov qword ptr [rbp - 400], rdx
	mov qword ptr [rbp - 392], rcx
	shl rax, 3
	mov qword ptr [rbp - 384], rax
	mov byte ptr [rbp - 376], 1
	mov edi, 4
	call operator_new
	lea rcx, [rax + 4]
	mov dword ptr [rax], 4294967295
	mov qword ptr [rbp - 224], rax
	mov qword ptr [rbp - 208], rcx
	mov qword ptr [rbp - 216], rcx
	lea rdi, [rbp - 400]
	mov esi, 1
	xor edx, edx
	lea rcx, [rbp - 224]
	call read_swf_shape
	cmp byte ptr [rbp - 376], 0
	je .L47345
	mov rdi, qword ptr [rbp - 176]
	mov rcx, qword ptr [rbp - 168]
	cmp rdi, rcx
	movss xmm7, dword ptr [rip + int_16c700]
	je .L47124
	mov rax, qword ptr [rbp - 288]
	movddup xmm2, qword ptr [rdi]
	mov rdx, qword ptr [rbp - 200]
	mov rsi, qword ptr [rbp - 192]
	sub rsi, rdx
	shr rsi, 3
	mov r8, rdi
.L4708e:
	movsxd r9, dword ptr [r8 + 24]
	xorps xmm3, xmm3
	test r9, r9
	je .L470aa
	cmp r9d, esi
	jg .L470aa
	movss xmm3, dword ptr [rdx + 8*r9 - 8]
	mulss xmm3, xmm7
.L470aa:
	movsd xmm0, qword ptr [r8]
	movsd xmm1, qword ptr [r8 + 8]
	movddup xmm4, xmm0
	movddup xmm5, xmm1
	shufps xmm3, xmm3, 0
	subps xmm0, xmm3
	addps xmm4, xmm3
	movaps xmm6, xmm4
	movsd xmm6, xmm0
	subps xmm1, xmm3
	addps xmm3, xmm5
	movaps xmm5, xmm3
	movsd xmm5, xmm1
	blendpd xmm0, xmm2, 2
	movsd xmm4, xmm2
	cmpltps xmm0, xmm4
	blendvps xmm2, xmm6, xmm0
	blendps xmm1, xmm2, 12
	movsd xmm3, xmm2
	cmpltps xmm1, xmm3
	movaps xmm0, xmm1
	blendvps xmm2, xmm5, xmm0
	add r8, 28
	cmp r8, rcx
	jne .L4708e
	movups xmmword ptr [rbp - 152], xmm2
	lea rcx, [rbx + 8*rbx]
	lea rcx, [rcx + 2*rcx]
	add rcx, rbx
	movups xmmword ptr [rax + rcx + 12], xmm2
.L47124:
	test r14, r14
	je .L47133
	call r14
	mov rdi, qword ptr [rbp - 176]
.L47133:
	test rdi, rdi
	je .L47144
	mov qword ptr [rbp - 168], rdi
	call operator_delete
.L47144:
	mov rdi, qword ptr [rbp - 200]
	test rdi, rdi
	je .L4715c
	mov qword ptr [rbp - 192], rdi
	call operator_delete
.L4715c:
	mov rdi, qword ptr [rbp - 224]
	test rdi, rdi
	je .L47174
	mov qword ptr [rbp - 216], rdi
	call operator_delete
.L47174:
	inc rbx
	cmp rbx, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 104]
	jne .L46f9a
.L47185:
	mov r14, qword ptr [rbp - 288]
	mov rbx, qword ptr [rbp - 280]
	mov rax, rbx
	sub rax, r14
	mov r15, rax
	sar r15, 2
	movabs rcx, 7905747460161236407
	imul r15, rcx
	cmp rax, 3584
	jle .L47299
	lea rdi, [rbp - 224]
	mov rsi, r15
	call get_temporary_sort_buffer
	mov r13, qword ptr [rbp - 224]
	mov r8, qword ptr [rbp - 216]
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r15
	mov rcx, r13
	call stable_sort_28b_records
	mov bl, 1
	test r13, r13
	je .L472ae
	mov rdi, r13
	call operator_delete
	jmp .L472ae
.L47200:
	xor ebx, ebx
	mov r12, qword ptr [rbp - 120]
	jmp .L472ae
.L4720b:
	mov rdi, r15
	call read_swf_u16
	movzx eax, ax
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movss xmm1, dword ptr [rip + fonts_int_16c5dc]
	divss xmm0, xmm1
	movss dword ptr [rbp - 296], xmm0
	mov rdi, r15
	call read_swf_u16
	movzx eax, ax
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	divss xmm0, dword ptr [rip + fonts_int_16c5dc]
	movss dword ptr [rbp - 292], xmm0
	mov rdi, r15
	call read_swf_u16
	mov rbx, qword ptr [rbp - 288]
	mov r14, qword ptr [rbp - 280]
.L47269:
	cmp rbx, r14
	je .L46f78
	mov rdi, r15
	call read_swf_u16
	cwde
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movss dword ptr [rbx + 8], xmm0
	add rbx, 28
	jmp .L47269
.L4728d:
	xor ebx, ebx
	mov r14, qword ptr [rbp - 96]
	mov r13, qword ptr [rbp - 88]
	jmp .L472ba
.L47299:
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r15
	xor ecx, ecx
	xor r8d, r8d
	call stable_sort_28b_records
	mov bl, 1
.L472ae:
	mov r14, qword ptr [rbp - 96]
	mov r13, qword ptr [rbp - 88]
	lea r15, [rbp - 80]
.L472ba:
	mov rdi, qword ptr [rbp - 256]
	test rdi, rdi
	je .L472d2
	mov qword ptr [rbp - 248], rdi
	call operator_delete
.L472d2:
	mov rdi, qword ptr [rbp - 344]
	lea rsi, [rbp - 320]
	call vector_push_back_named_record
	mov rdi, qword ptr [rbp - 288]
	test rdi, rdi
	je .L472fd
	mov qword ptr [rbp - 280], rdi
	call operator_delete
.L472fd:
	test byte ptr [rbp - 320], 1
	je .L47312
	mov rdi, qword ptr [rbp - 304]
	call operator_delete
.L47312:
	cmp dword ptr [rbp - 132], 64
	setae al
	test bl, al
	mov rdi, qword ptr [rbp - 368]
	mov rsi, qword ptr [rbp - 104]
	je .L4739c
.L4732b:
	lea rax, [rsi + rdi]
	lea rdx, [rsi + rdi]
	add rdx, 2
	cmp rdx, r13
	jbe .L46b4b
	jmp .L46aef
.L47345:
	mov rdi, qword ptr [rbp - 176]
	test rdi, rdi
	je .L4735d
	mov qword ptr [rbp - 168], rdi
	call operator_delete
.L4735d:
	mov rdi, qword ptr [rbp - 200]
	test rdi, rdi
	mov r14, qword ptr [rbp - 96]
	mov r13, qword ptr [rbp - 88]
	je .L4737d
	mov qword ptr [rbp - 192], rdi
	call operator_delete
.L4737d:
	mov rdi, qword ptr [rbp - 224]
	test rdi, rdi
	je .L47395
	mov qword ptr [rbp - 216], rdi
	call operator_delete
.L47395:
	xor ebx, ebx
	jmp .L472ba
.L4739c:
	test bl, bl
	je .L46aef
.L473a4:
	mov rax, qword ptr [r12 + 24]
	cmp rax, qword ptr [r12 + 32]
	lea rax, [rip + aFontsALetterTh]
	lea rcx, [rip + data_15b0c2]
	cmove rcx, rax
	mov qword ptr [rbp - 328], rcx
	jmp .L46aef
	.size load_fonts_and_icons_from_movie, . - load_fonts_and_icons_from_movie
.endif

// Checks a movie header and walks its tags, reporting broken ones.
.ifndef FROM_C_walk_movie_tags
	.section .text.walk_movie_tags,"ax",@progbits
	.globl walk_movie_tags
	.type walk_movie_tags,@function
walk_movie_tags:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rcx
	cmp rsi, 12
	jb .L4740b
	mov r8, rdx
	movzx eax, word ptr [rdi]
	xor eax, 17991
	movzx ecx, byte ptr [rdi + 2]
	xor ecx, 88
	or cx, ax
	je .L4742e
	movzx eax, word ptr [rdi]
	xor eax, 22342
	movzx ecx, byte ptr [rdi + 2]
	xor ecx, 83
	or cx, ax
	je .L4742e
.L4740b:
	test rbx, rbx
	je .L4741f
	lea rsi, [rip + aNotAnUncompres]
	mov rdi, rbx
	call string_assign_cstring
.L4741f:
	xor r14d, r14d
.L47422:
	mov eax, r14d
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L4742e:
	xor r9d, r9d
	xor ecx, ecx
.L47433:
	mov eax, ecx
	lea rdx, [r9 + 64]
	mov rcx, rdx
	shr rcx, 3
	cmp rcx, rsi
	jae .L4748f
	movzx edx, byte ptr [rdi + rcx]
	mov ecx, r9d
	xor cl, 7
	shr edx, cl
	and edx, 1
	lea ecx, [rdx + 2*rax]
	inc r9
	cmp r9d, 5
	jne .L47433
	test ecx, ecx
	jle .L4748a
	shl eax, 3
	lea eax, [rax + 4*rdx]
	neg eax
	mov edx, 69
.L47471:
	mov rcx, rdx
	shr rcx, 3
	cmp rcx, rsi
	jae .L4748f
	inc rdx
	lea ecx, [rax + rdx]
	cmp ecx, 69
	jne .L47471
	jmp .L4748f
.L4748a:
	mov edx, 69
.L4748f:
	add rdx, 7
	shr rdx, 3
	add rdx, 4
	lea r14, [rbp - 17]
	mov byte ptr [r14], 0
	mov rcx, r14
	call walk_font_tags
	mov cl, byte ptr [r14]
	test cl, cl
	sete r14b
	and r14b, al
	test rbx, rbx
	je .L47422
	test r14b, r14b
	jne .L47422
	test cl, cl
	lea rax, [rip + aTheMovieSTagsR]
	lea rsi, [rip + aAShapeOrFontTh]
	cmove rsi, rax
	mov rdi, rbx
	call string_assign_cstring
	jmp .L47422
	.size walk_movie_tags, . - walk_movie_tags
.endif

// Follows a movie character and its children recursively and gathers its shapes.
.ifndef FROM_C_collect_shapes_of_character
	.section .text.collect_shapes_of_character,"ax",@progbits
	.globl collect_shapes_of_character
	.type collect_shapes_of_character,@function
collect_shapes_of_character:
.L474ea:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	cmp r9d, 8
	jg .L47782
	mov r12, r8
	mov r14d, esi
	mov r10, rcx
	mov rax, qword ptr [rdi + 8]
	test rax, rax
	je .L47547
	lea rcx, [rdi + 8]
	mov r15, rcx
.L4751e:
	lea rsi, [rax + 8]
	cmp word ptr [rax + 32], r14w
	cmovae rsi, rax
	cmovae r15, rax
	mov rax, qword ptr [rsi]
	test rax, rax
	jne .L4751e
	cmp r15, rcx
	je .L47547
	cmp word ptr [r15 + 32], r14w
	jbe .L47609
.L47547:
	mov rcx, qword ptr [rdi + 32]
	test rcx, rcx
	je .L47782
	mov rax, rdi
	lea r8, [rdi + 32]
	mov rax, r8
.L4755e:
	lea rsi, [rcx + 8]
	cmp word ptr [rcx + 32], r14w
	cmovae rsi, rcx
	cmovae rax, rcx
	mov rcx, qword ptr [rsi]
	test rcx, rcx
	jne .L4755e
	cmp rax, r8
	mov qword ptr [rbp - 128], r10
	mov dword ptr [rbp - 44], r9d
	mov qword ptr [rbp - 120], rdi
	je .L47782
	cmp word ptr [rax + 32], r14w
	ja .L47782
	mov r13, qword ptr [rax + 40]
	mov rbx, qword ptr [rax + 48]
	cmp r13, rbx
	je .L47782
	inc dword ptr [rbp - 44]
.L475ab:
	mov r14, r12
	movzx r12d, word ptr [r13]
	lea rsi, [r13 + 4]
	lea rdi, [rbp - 152]
	mov r15, rdx
	call multiply_affine_matrices
	lea rsi, [r13 + 28]
	lea rdi, [rbp - 112]
	mov rdx, qword ptr [rbp - 128]
	call apply_color_transform
	mov rdi, qword ptr [rbp - 120]
	mov esi, r12d
	mov r12, r14
	lea rdx, [rbp - 152]
	lea rcx, [rbp - 112]
	mov r8, r14
	mov r9d, dword ptr [rbp - 44]
	call .L474ea
	mov rdx, r15
	add r13, 60
	cmp r13, rbx
	jne .L475ab
	jmp .L47782
.L47609:
	add r15, 40
	mov rax, qword ptr [rdx + 16]
	mov qword ptr [rbp - 52], rax
	movups xmm0, xmmword ptr [rdx]
	movups xmmword ptr [rbp - 68], xmm0
	mov rdi, r10
	movups xmm0, xmmword ptr [r10]
	movups xmm1, xmmword ptr [r10 + 16]
	movaps xmmword ptr [rbp - 96], xmm1
	movaps xmmword ptr [rbp - 112], xmm0
	mov rbx, qword ptr [r12 + 8]
	mov rax, qword ptr [r12 + 16]
	cmp rbx, rax
	jae .L47678
	mov qword ptr [rbx], r15
	mov word ptr [rbx + 8], r14w
	movups xmm0, xmmword ptr [rbp - 70]
	mov rax, qword ptr [rbp - 60]
	mov rcx, qword ptr [rbp - 52]
	movups xmmword ptr [rbx + 10], xmm0
	mov qword ptr [rbx + 20], rax
	mov qword ptr [rbx + 28], rcx
	movaps xmm0, xmmword ptr [rbp - 112]
	movaps xmm1, xmmword ptr [rbp - 96]
	movups xmmword ptr [rbx + 36], xmm0
	movups xmmword ptr [rbx + 52], xmm1
	add rbx, 72
	jmp .L4777d
.L47678:
	movabs rsi, 256204778801521550
	mov rdx, qword ptr [r12]
	sub rbx, rdx
	sar rbx, 3
	movabs rdi, -8198552921648689607
	imul rbx, rdi
	lea rcx, [rbx + 1]
	cmp rcx, rsi
	ja .L47791
	sub rax, rdx
	sar rax, 3
	imul rax, rdi
	lea rdx, [rax + rax]
	cmp rdx, rcx
	cmova rcx, rdx
	movabs rdx, 128102389400760775
	cmp rax, rdx
	cmovb rsi, rcx
	test rsi, rsi
	je .L476e0
	lea rdi, [r12 + 16]
	call allocate_array_72b
	jmp .L476e4
.L476e0:
	xor eax, eax
	xor edx, edx
.L476e4:
	lea rcx, [rbx + 8*rbx]
	lea r8, [rax + 8*rcx]
	lea rdx, [rdx + 8*rdx]
	lea r9, [rax + 8*rdx]
	mov qword ptr [r8], r15
	mov word ptr [r8 + 8], r14w
	movups xmm0, xmmword ptr [rbp - 70]
	movups xmm1, xmmword ptr [rbp - 60]
	movups xmmword ptr [r8 + 20], xmm1
	movups xmmword ptr [r8 + 10], xmm0
	movaps xmm0, xmmword ptr [rbp - 112]
	movaps xmm1, xmmword ptr [rbp - 96]
	movups xmmword ptr [r8 + 52], xmm1
	movups xmmword ptr [r8 + 36], xmm0
	lea rbx, [rax + 8*rcx]
	add rbx, 72
	mov r10, qword ptr [r12]
	mov rdx, qword ptr [r12 + 8]
	cmp rdx, r10
	je .L47762
.L47736:
	mov r11, r8
	lea rax, [rdx - 72]
	add r8, -72
	mov ecx, 8
	mov rdi, r8
	mov rsi, rax
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	mov ecx, dword ptr [rdx - 8]
	mov dword ptr [r11 - 8], ecx
	mov rdx, rax
	cmp rax, r10
	jne .L47736
	mov rdx, qword ptr [r12]
.L47762:
	mov qword ptr [r12], r8
	mov qword ptr [r12 + 8], rbx
	mov qword ptr [r12 + 16], r9
	test rdx, rdx
	je .L4777d
	mov rdi, rdx
	call operator_delete
.L4777d:
	mov qword ptr [r12 + 8], rbx
.L47782:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L47791:
	mov rdi, r12
	call throw_vector_length_error_72b
	int3
	.size collect_shapes_of_character, . - collect_shapes_of_character
.endif

// Appends a shape record to a growing list.
.ifndef FROM_C_vector_push_back_shape
	.section .text.vector_push_back_shape,"ax",@progbits
	.globl vector_push_back_shape
	.type vector_push_back_shape,@function
vector_push_back_shape:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov r14, rsi
	mov rbx, rdi
	mov r12, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi + 16]
	cmp r12, rax
	jae .L47817
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [r12 + 16], rax
	movups xmm0, xmmword ptr [r14]
	movups xmmword ptr [r12], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [r14], xmm0
	xor eax, eax
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r12 + 40], rax
	movups xmmword ptr [r12 + 24], xmm0
	movups xmm1, xmmword ptr [r14 + 24]
	movups xmmword ptr [r12 + 24], xmm1
	mov rcx, qword ptr [r14 + 40]
	mov qword ptr [r12 + 40], rcx
	mov qword ptr [r14 + 40], rax
	movups xmmword ptr [r14 + 24], xmm0
	movups xmm0, xmmword ptr [r14 + 48]
	movups xmmword ptr [r12 + 48], xmm0
	add r12, 64
	jmp .L47907
.L47817:
	mov rcx, qword ptr [rbx]
	sub r12, rcx
	sar r12, 6
	lea rdx, [r12 + 1]
	mov rsi, rdx
	shr rsi, 58
	jne .L47918
	sub rax, rcx
	mov rsi, rax
	sar rsi, 5
	cmp rsi, rdx
	cmovbe rsi, rdx
	lea rdi, [rbx + 16]
	movabs rcx, 288230376151711743
	movabs rdx, 9223372036854775744
	cmp rax, rdx
	cmovae rsi, rcx
	mov qword ptr [rbp - 40], rdi
	test rsi, rsi
	je .L47873
	call allocate_array_64b
	jmp .L47877
.L47873:
	xor eax, eax
	xor edx, edx
.L47877:
	lea r15, [rbp - 72]
	mov qword ptr [r15], rax
	shl r12, 6
	lea rcx, [rax + r12]
	mov qword ptr [r15 + 16], rcx
	mov qword ptr [r15 + 8], rcx
	shl rdx, 6
	add rdx, rax
	mov qword ptr [r15 + 24], rdx
	mov rcx, qword ptr [r14 + 16]
	mov qword ptr [rax + r12 + 16], rcx
	movups xmm0, xmmword ptr [r14]
	movups xmmword ptr [rax + r12], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [r14], xmm0
	xor ecx, ecx
	mov qword ptr [r14 + 16], rcx
	mov qword ptr [rax + r12 + 40], rcx
	movups xmmword ptr [rax + r12 + 24], xmm0
	movups xmm1, xmmword ptr [r14 + 24]
	movups xmmword ptr [rax + r12 + 24], xmm1
	mov rdx, qword ptr [r14 + 40]
	mov qword ptr [rax + r12 + 40], rdx
	mov qword ptr [r14 + 40], rcx
	movups xmmword ptr [r14 + 24], xmm0
	movups xmm0, xmmword ptr [r14 + 48]
	movups xmmword ptr [rax + r12 + 48], xmm0
	add qword ptr [r15 + 16], 64
	mov rdi, rbx
	mov rsi, r15
	call relocate_records_64b_checked
	mov r12, qword ptr [rbx + 8]
	mov rdi, r15
	call destroy_split_buffer_64b
.L47907:
	mov qword ptr [rbx + 8], r12
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L47918:
	mov rdi, rbx
	call throw_vector_length_error_64b
	.globl inside_47920
inside_47920:
	test esi, esi
	jle .L47970
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rdi]
	mov rdx, qword ptr [rdi + 8]
	mov r8, qword ptr [rdi + 16]
	xor eax, eax
.L47935:
	mov r9, r8
	shr r9, 3
	cmp r9, rdx
	jae .L47973
	movzx r9d, byte ptr [rcx + r9]
	mov r10d, r8d
	not r10b
	movzx r10d, r10b
	and r10d, 7
	xor r11d, r11d
	bt r9d, r10d
	setb r11b
	lea eax, [r11 + 2*rax]
	inc r8
	mov qword ptr [rdi + 16], r8
	dec esi
	jne .L47935
	jmp .L47979
.L47970:
	xor eax, eax
	ret
.L47973:
	mov byte ptr [rdi + 24], 0
	xor eax, eax
.L47979:
	pop rbp
	ret
	int3
	.size vector_push_back_shape, . - vector_push_back_shape
.endif

// Returns the index of an entry whose name matches, or -1.
.ifndef FROM_C_find_icon_by_name
	.section .text.find_icon_by_name,"ax",@progbits
	.globl find_icon_by_name
	.type find_icon_by_name,@function
find_icon_by_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, 4294967295
	test rsi, rsi
	je .L479ea
	mov r15, qword ptr [rdi + 24]
	mov rax, qword ptr [rdi + 32]
	sub rax, r15
	je .L479ea
	mov r14, rsi
	sar rax, 3
	movabs r12, 7905747460161236407
	imul r12, rax
	add r15, 16
	xor r13d, r13d
.L479bd:
	test byte ptr [r15 - 16], 1
	je .L479c9
	mov rdi, qword ptr [r15]
	jmp .L479cd
.L479c9:
	lea rdi, [r15 - 15]
.L479cd:
	mov rsi, r14
	call strstr
	test eax, eax
	je .L479e7
	inc r13
	add r15, 56
	cmp r12, r13
	jne .L479bd
	jmp .L479ea
.L479e7:
	mov ebx, r13d
.L479ea:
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
	.size find_icon_by_name, . - find_icon_by_name
.endif

// Turns a shape's records into outlines and computes their bounds.
.ifndef FROM_C_build_shape_outline
	.section .text.build_shape_outline,"ax",@progbits
	.globl build_shape_outline
	.type build_shape_outline,@function
build_shape_outline:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rbx, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 64], xmm0
	movups xmmword ptr [rdi + 48], xmm0
	movups xmmword ptr [rdi + 32], xmm0
	movups xmmword ptr [rdi + 16], xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 80], 0
	add rdi, 16
	mov rax, qword ptr [rsi]
	mov rcx, qword ptr [rsi + 8]
	sub rcx, rax
	mov edx, dword ptr [rdx + 4]
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 40], rcx
	shl rdx, 3
	mov qword ptr [rbp - 32], rdx
	mov byte ptr [rbp - 24], 1
	mov esi, 1
	call allocate_u32_array
	mov rdi, qword ptr [rbx]
	mov rsi, qword ptr [rbx + 8]
	lea rcx, [rax + 4*rdx]
	mov dword ptr [rax], 4294967295
	mov r14, rax
	add r14, 4
.L47a6f:
	cmp rsi, rdi
	je .L47a84
	mov edx, dword ptr [rsi - 4]
	add rsi, -4
	mov dword ptr [rax - 4], edx
	add rax, -4
	jmp .L47a6f
.L47a84:
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], r14
	mov qword ptr [rbx + 16], rcx
	test rdi, rdi
	je .L47a99
	call operator_delete
.L47a99:
	mov qword ptr [rbx + 8], r14
	lea rdi, [rbp - 48]
	mov esi, 1
	xor edx, edx
	mov rcx, rbx
	call read_swf_shape
	mov rax, qword ptr [rbx + 48]
	mov rcx, qword ptr [rbx + 56]
	cmp rax, rcx
	je .L47b5b
	movddup xmm2, qword ptr [rax]
	mov rdx, qword ptr [rbx + 24]
	mov rsi, qword ptr [rbx + 32]
	sub rsi, rdx
	shr rsi, 3
	movss xmm3, dword ptr [rip + int_16c700]
.L47adc:
	movsxd rdi, dword ptr [rax + 24]
	xorps xmm4, xmm4
	test rdi, rdi
	je .L47af6
	cmp edi, esi
	jg .L47af6
	movss xmm4, dword ptr [rdx + 8*rdi - 8]
	mulss xmm4, xmm3
.L47af6:
	movsd xmm0, qword ptr [rax]
	movsd xmm1, qword ptr [rax + 8]
	movddup xmm5, xmm0
	movddup xmm6, xmm1
	shufps xmm4, xmm4, 0
	subps xmm0, xmm4
	addps xmm5, xmm4
	movaps xmm7, xmm5
	movsd xmm7, xmm0
	subps xmm1, xmm4
	addps xmm4, xmm6
	movaps xmm6, xmm4
	movsd xmm6, xmm1
	blendpd xmm0, xmm2, 2
	movsd xmm5, xmm2
	cmpltps xmm0, xmm5
	blendvps xmm2, xmm7, xmm0
	blendps xmm1, xmm2, 12
	movsd xmm4, xmm2
	cmpltps xmm1, xmm4
	movaps xmm0, xmm1
	blendvps xmm2, xmm6, xmm0
	add rax, 28
	cmp rax, rcx
	jne .L47adc
	movups xmmword ptr [rbx + 72], xmm2
.L47b5b:
	mov rax, rbx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size build_shape_outline, . - build_shape_outline
.endif

// Decodes the bit-packed edges of a movie shape into points.
.ifndef FROM_C_read_swf_shape
	.section .text.read_swf_shape,"ax",@progbits
	.globl read_swf_shape
	.type read_swf_shape,@function
read_swf_shape:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov rbx, rcx
	mov dword ptr [rbp - 128], edx
	mov dword ptr [rbp - 124], esi
	mov r13, rdi
	mov esi, 4
	call inside_47920
	mov dword ptr [rbp - 56], eax
	mov rdi, r13
	mov esi, 4
	call inside_47920
	mov dword ptr [rbp - 84], eax
	cmp byte ptr [r13 + 24], 0
	je .L48203
	lea rax, [rbx + 48]
	mov qword ptr [rbp - 64], rax
	lea r12, [rbx + 64]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	xor eax, eax
	mov qword ptr [rbp - 120], rax
	xor eax, eax
	mov qword ptr [rbp - 152], rax
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 52], 0
	mov qword ptr [rbp - 184], r13
.L47bed:
	mov rdi, r13
	mov esi, 1
	call inside_47920
	mov rdi, r13
	test eax, eax
	je .L480cb
	mov esi, 1
	call inside_47920
	mov r15d, eax
	mov rdi, r13
	mov esi, 4
	call inside_47920
	mov r14d, eax
	add r14d, 2
	mov rdi, r13
	test r15d, r15d
	je .L47c70
	mov esi, 1
	call inside_47920
	mov rdi, r13
	test eax, eax
	je .L47f32
	mov esi, r14d
	call read_swf_signed_bits
	mov r15d, eax
	mov rdi, r13
	mov esi, r14d
	call read_swf_signed_bits
	movd xmm0, r15d
	pinsrd xmm0, eax, 1
	cvtdq2ps xmm3, xmm0
	addps xmm3, xmmword ptr [rbp - 80]
	jmp .L47f75
.L47c70:
	mov esi, r14d
	call read_swf_signed_bits
	mov dword ptr [rbp - 144], eax
	mov rdi, r13
	mov esi, r14d
	call read_swf_signed_bits
	mov dword ptr [rbp - 176], eax
	mov rdi, r13
	mov esi, r14d
	call read_swf_signed_bits
	mov r15d, eax
	mov rdi, r13
	mov esi, r14d
	call read_swf_signed_bits
	movd xmm0, dword ptr [rbp - 144]
	pinsrd xmm0, dword ptr [rbp - 176], 1
	cvtdq2ps xmm2, xmm0
	movaps xmm1, xmmword ptr [rbp - 80]
	addps xmm2, xmm1
	movaps xmmword ptr [rbp - 176], xmm2
	movd xmm0, r15d
	pinsrd xmm0, eax, 1
	cvtdq2ps xmm0, xmm0
	addps xmm0, xmm2
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmm0, xmm2
	subps xmm0, xmm1
	movshdup xmm1, xmm0
	call hypotf
	movss dword ptr [rbp - 144], xmm0
	movaps xmm0, xmmword ptr [rbp - 112]
	subps xmm0, xmmword ptr [rbp - 176]
	movshdup xmm1, xmm0
	call hypotf
	movaps xmm3, xmmword ptr [rbp - 112]
	addss xmm0, dword ptr [rbp - 144]
	divss xmm0, dword ptr [rip + fonts_int_16c7bc]
	cvttss2si r14d, xmm0
	cmp r14d, 16
	mov eax, 16
	cmovge r14d, eax
	cmp r14d, 3
	mov eax, 2
	cmovl r14d, eax
	cvtsi2ss xmm4, r14d
	mov r13, qword ptr [rbx + 56]
	mov r15d, 1
	movaps xmm5, xmmword ptr [rbp - 80]
	movabs rdx, 658812288346769700
	movabs rdi, 7905747460161236407
	movss dword ptr [rbp - 88], xmm4
.L47d6a:
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r15d
	movaps xmm6, xmm5
	divss xmm0, xmm4
	movss xmm1, dword ptr [rip + int_16c594]
	subss xmm1, xmm0
	movaps xmm2, xmm1
	mulss xmm2, xmm1
	addss xmm1, xmm1
	mulss xmm1, xmm0
	mulss xmm0, xmm0
	movsldup xmm1, xmm1
	mulps xmm1, xmmword ptr [rbp - 176]
	movsldup xmm2, xmm2
	mulps xmm2, xmmword ptr [rbp - 80]
	addps xmm2, xmm1
	movsldup xmm5, xmm0
	mulps xmm5, xmm3
	addps xmm5, xmm2
	mov rax, qword ptr [r12]
	cmp r13, rax
	jae .L47de7
	movlhps xmm6, xmm5
	movups xmmword ptr [r13], xmm6
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [r13 + 16], eax
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [r13 + 20], eax
	mov eax, dword ptr [rbp - 52]
	mov dword ptr [r13 + 24], eax
	add r13, 28
	jmp .L47f12
.L47de7:
	mov rcx, qword ptr [rbp - 64]
	mov rcx, qword ptr [rcx]
	sub r13, rcx
	sar r13, 2
	imul r13, rdi
	lea rsi, [r13 + 1]
	cmp rsi, rdx
	ja .L48215
	sub rax, rcx
	sar rax, 2
	imul rax, rdi
	lea rcx, [rax + rax]
	cmp rcx, rsi
	cmova rsi, rcx
	movabs rcx, 329406144173384850
	cmp rax, rcx
	cmovae rsi, rdx
	test rsi, rsi
	movaps xmmword ptr [rbp - 144], xmm5
	je .L47e58
	mov rdi, r12
	movaps xmmword ptr [rbp - 208], xmm6
	call allocate_array_28b
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm5, xmmword ptr [rbp - 144]
	jmp .L47e5c
.L47e58:
	xor eax, eax
	xor edx, edx
.L47e5c:
	lea rcx, [8*r13]
	add rcx, r13
	lea rcx, [rcx + 2*rcx]
	add rcx, r13
	lea rsi, [rax + rcx]
	movlhps xmm6, xmm5
	movups xmmword ptr [rax + rcx], xmm6
	mov edi, dword ptr [rbp - 48]
	mov dword ptr [rax + rcx + 16], edi
	mov edi, dword ptr [rbp - 44]
	mov dword ptr [rax + rcx + 20], edi
	mov edi, dword ptr [rbp - 52]
	mov dword ptr [rax + rcx + 24], edi
	mov r8, qword ptr [rbx + 48]
	mov rdi, qword ptr [rbx + 56]
	cmp rdi, r8
	je .L47ec2
.L47e9b:
	movups xmm0, xmmword ptr [rdi - 28]
	movups xmm1, xmmword ptr [rdi - 16]
	lea r9, [rdi - 28]
	movups xmmword ptr [rsi - 16], xmm1
	movups xmmword ptr [rsi - 28], xmm0
	add rsi, -28
	mov rdi, r9
	cmp r9, r8
	jne .L47e9b
	mov rdi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rdi]
.L47ec2:
	lea r8, [rdx + 8*rdx]
	lea r8, [r8 + 2*r8]
	add rdx, rax
	add rdx, r8
	lea r13, [rax + rcx]
	add r13, 28
	mov qword ptr [rbx + 48], rsi
	mov qword ptr [rbx + 56], r13
	mov qword ptr [rbx + 64], rdx
	test rdi, rdi
	je .L47ef5
	call operator_delete
	movaps xmm5, xmmword ptr [rbp - 144]
.L47ef5:
	movabs rdx, 658812288346769700
	movabs rdi, 7905747460161236407
	movaps xmm3, xmmword ptr [rbp - 112]
	movss xmm4, dword ptr [rbp - 88]
.L47f12:
	mov qword ptr [rbx + 56], r13
	lea eax, [r15 + 1]
	cmp r15d, r14d
	mov r15d, eax
	jne .L47d6a
	mov r13, qword ptr [rbp - 184]
	jmp .L480b7
.L47f32:
	mov esi, 1
	call inside_47920
	mov r15d, eax
	mov rdi, r13
	mov esi, r14d
	call read_swf_signed_bits
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	test r15d, r15d
	je .L47f6d
	movaps xmm2, xmmword ptr [rbp - 80]
	movshdup xmm1, xmm2
	addss xmm1, xmm0
	movaps xmm3, xmm2
	insertps xmm3, xmm1, 16
	jmp .L47f75
.L47f6d:
	movaps xmm3, xmmword ptr [rbp - 80]
	addss xmm3, xmm0
.L47f75:
	movabs rdx, 658812288346769700
	movabs rdi, 7905747460161236407
	mov r14, qword ptr [rbx + 56]
	mov rax, qword ptr [rbx + 64]
	cmp r14, rax
	jae .L47fbf
	movaps xmm0, xmmword ptr [rbp - 80]
	movlhps xmm0, xmm3
	movups xmmword ptr [r14], xmm0
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [r14 + 16], eax
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [r14 + 20], eax
	mov eax, dword ptr [rbp - 52]
	mov dword ptr [r14 + 24], eax
	add r14, 28
	jmp .L480b3
.L47fbf:
	mov rcx, qword ptr [rbp - 64]
	mov rcx, qword ptr [rcx]
	sub r14, rcx
	sar r14, 2
	imul r14, rdi
	lea rsi, [r14 + 1]
	cmp rsi, rdx
	ja .L48215
	sub rax, rcx
	sar rax, 2
	imul rax, rdi
	lea rcx, [rax + rax]
	cmp rcx, rsi
	cmova rsi, rcx
	movabs rcx, 329406144173384850
	cmp rax, rcx
	cmovae rsi, rdx
	test rsi, rsi
	movaps xmmword ptr [rbp - 112], xmm3
	je .L4801c
	mov rdi, r12
	call allocate_array_28b
	movaps xmm3, xmmword ptr [rbp - 112]
	jmp .L48020
.L4801c:
	xor eax, eax
	xor edx, edx
.L48020:
	lea rcx, [r14 + 8*r14]
	lea rcx, [rcx + 2*rcx]
	add rcx, r14
	lea rsi, [rax + rcx]
	movaps xmm0, xmmword ptr [rbp - 80]
	movlhps xmm0, xmm3
	movups xmmword ptr [rax + rcx], xmm0
	mov edi, dword ptr [rbp - 48]
	mov dword ptr [rax + rcx + 16], edi
	mov edi, dword ptr [rbp - 44]
	mov dword ptr [rax + rcx + 20], edi
	mov edi, dword ptr [rbp - 52]
	mov dword ptr [rax + rcx + 24], edi
	mov r8, qword ptr [rbx + 48]
	mov rdi, qword ptr [rbx + 56]
	cmp rdi, r8
	je .L48083
.L4805c:
	movups xmm0, xmmword ptr [rdi - 28]
	movups xmm1, xmmword ptr [rdi - 16]
	lea r9, [rdi - 28]
	movups xmmword ptr [rsi - 16], xmm1
	movups xmmword ptr [rsi - 28], xmm0
	add rsi, -28
	mov rdi, r9
	cmp r9, r8
	jne .L4805c
	mov rdi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rdi]
.L48083:
	lea r8, [rdx + 8*rdx]
	lea r8, [r8 + 2*r8]
	add rdx, rax
	add rdx, r8
	lea r14, [rax + rcx]
	add r14, 28
	mov qword ptr [rbx + 48], rsi
	mov qword ptr [rbx + 56], r14
	mov qword ptr [rbx + 64], rdx
	test rdi, rdi
	je .L480b3
	call operator_delete
	movaps xmm3, xmmword ptr [rbp - 112]
.L480b3:
	mov qword ptr [rbx + 56], r14
.L480b7:
	cmp byte ptr [r13 + 24], 0
	movaps xmmword ptr [rbp - 80], xmm3
	jne .L47bed
	jmp .L48203
.L480cb:
	mov esi, 5
	call inside_47920
	test eax, eax
	je .L48203
	mov r14d, eax
	test r14b, 1
	je .L48120
	mov rdi, r13
	mov esi, 5
	call inside_47920
	mov r15d, eax
	mov rdi, r13
	mov esi, eax
	call read_swf_signed_bits
	mov dword ptr [rbp - 80], eax
	mov rdi, r13
	mov esi, r15d
	call read_swf_signed_bits
	movd xmm0, dword ptr [rbp - 80]
	pinsrd xmm0, eax, 1
	cvtdq2ps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
.L48120:
	test r14b, 2
	je .L4813f
	mov rdi, r13
	mov esi, dword ptr [rbp - 56]
	call inside_47920
	mov rcx, qword ptr [rbp - 120]
	add ecx, eax
	test eax, eax
	cmove ecx, eax
	mov dword ptr [rbp - 48], ecx
.L4813f:
	test r14b, 4
	je .L4815e
	mov rdi, r13
	mov esi, dword ptr [rbp - 56]
	call inside_47920
	mov rcx, qword ptr [rbp - 120]
	add ecx, eax
	test eax, eax
	cmove ecx, eax
	mov dword ptr [rbp - 44], ecx
.L4815e:
	test r14b, 8
	je .L48180
	mov rdi, r13
	mov esi, dword ptr [rbp - 84]
	call inside_47920
	mov rcx, qword ptr [rbp - 152]
	add ecx, eax
	test eax, eax
	cmove ecx, eax
	mov dword ptr [rbp - 52], ecx
.L48180:
	test r14b, 16
	je .L481f1
	cmp byte ptr [rbp - 128], 0
	je .L481fe
	mov rax, qword ptr [rbx + 8]
	mov rcx, qword ptr [rbx + 32]
	sub rax, qword ptr [rbx]
	shr rax, 2
	mov qword ptr [rbp - 120], rax
	sub rcx, qword ptr [rbx + 24]
	shr rcx, 3
	mov qword ptr [rbp - 152], rcx
	mov rdi, r13
	mov esi, dword ptr [rbp - 124]
	mov rdx, rbx
	call parse_swf_fill_styles
	mov rdi, r13
	mov esi, 4
	call inside_47920
	mov dword ptr [rbp - 56], eax
	mov rdi, r13
	mov esi, 4
	call inside_47920
	mov dword ptr [rbp - 84], eax
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 48], 0
.L481f1:
	cmp byte ptr [r13 + 24], 0
	jne .L47bed
	jmp .L48203
.L481fe:
	mov byte ptr [r13 + 24], 0
.L48203:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L48215:
	mov rdi, qword ptr [rbp - 64]
	call throw_vector_length_error_28b
	.globl inside_4821e
inside_4821e:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rcx
	movdqa xmmword ptr [rbp - 32], xmm0
	movsxd rax, esi
	imul rax, rax, 56
	add rax, qword ptr [rdi + 24]
	mov rdi, rax
	mov esi, edx
	call find_font_glyph_entry
	test rax, rax
	je .L482b0
	movaps xmm5, xmmword ptr [rbp - 32]
	divss xmm5, dword ptr [rip + fonts_int_16c5dc]
	movsd xmm4, qword ptr [rax + 12]
	movsldup xmm1, xmm5
	movaps xmm0, xmm1
	mulps xmm0, xmm4
	roundps xmm0, xmm0, 9
	cvttps2dq xmm0, xmm0
	mulss xmm5, dword ptr [rax + 8]
	movss xmm3, dword ptr [rax + 20]
	pxor xmm2, xmm2
	ucomiss xmm3, xmm4
	movaps xmm4, xmm5
	jbe .L4829c
	insertps xmm3, dword ptr [rax + 24], 16
	mulps xmm1, xmm3
	roundps xmm1, xmm1, 10
	cvttps2dq xmm2, xmm1
	psubd xmm2, xmm0
.L4829c:
	movss dword ptr [rbx], xmm4
	punpcklqdq xmm0, xmm2
	movdqu xmmword ptr [rbx + 4], xmm0
	mov dword ptr [rbx + 20], 0
.L482b0:
	test rax, rax
	setne al
	add rsp, 24
	pop rbx
	pop rbp
	ret
	int3
	.size read_swf_shape, . - read_swf_shape
.endif

// Rasterizes one shape into a picture of the wanted size.
.ifndef FROM_C_render_icon_picture
	.section .text.render_icon_picture,"ax",@progbits
	.globl render_icon_picture
	.type render_icon_picture,@function
render_icon_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov rbx, rcx
	mov r14, rdx
	mov r15d, esi
	mov r13, rdi
	lea rdi, [rbp - 112]
	mov rsi, rdx
	call init_coverage_bitmap
	movsxd rax, r15d
	imul rdi, rax, 56
	add rdi, qword ptr [r13 + 24]
	cvttss2si rsi, dword ptr [r14 + 8]
	call find_font_glyph_entry
	test rax, rax
	je .L48421
	movss xmm0, dword ptr [r14 + 12]
	movss dword ptr [rbp - 44], xmm0
	lea r12, [rbp - 88]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, dword ptr [r12 - 16]
	movaps xmmword ptr [rbp - 64], xmm0
	lea r15, [rbp - 200]
	mov rdi, r15
	mov rsi, r13
	mov rdx, rax
	call build_shape_outline
	mov edi, 72
	call operator_new
	mov r13, rax
	lea rdi, [rbp - 224]
	mov qword ptr [rdi], rax
	add rax, 72
	mov qword ptr [rdi + 16], rax
	mov qword ptr [r13], r15
	mov word ptr [r13 + 8], 0
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movups xmmword ptr [r13 + 12], xmm0
	xor ecx, ecx
	mov qword ptr [r13 + 28], rcx
	movaps xmm0, xmmword ptr [rip + block_16bc10]
	movups xmmword ptr [r13 + 36], xmm0
	movss xmm1, dword ptr [rbp - 44]
	divss xmm1, dword ptr [rip + fonts_int_16c5dc]
	xorps xmm0, xmm0
	movups xmmword ptr [r13 + 52], xmm0
	mov qword ptr [rdi + 8], rax
	lea rsi, [rbp - 248]
	movss dword ptr [rsi], xmm1
	mov qword ptr [rsi + 4], rcx
	movss dword ptr [rsi + 12], xmm1
	movsd xmm0, qword ptr [r14 + 16]
	movsldup xmm1, xmmword ptr [rbp - 64]
	subps xmm1, xmm0
	movlps qword ptr [rsi + 16], xmm1
	mov edx, dword ptr [r12 - 12]
	mov ecx, dword ptr [r12 - 8]
	mov r8, r12
	call transform_and_collect_edges
	mov rdi, r13
	call operator_delete
	mov rdi, qword ptr [r15 + 48]
	test rdi, rdi
	je .L483f1
	mov qword ptr [rbp - 144], rdi
	call operator_delete
.L483f1:
	mov rdi, qword ptr [rbp - 176]
	test rdi, rdi
	je .L48409
	mov qword ptr [rbp - 168], rdi
	call operator_delete
.L48409:
	mov rdi, qword ptr [rbp - 200]
	test rdi, rdi
	je .L48421
	mov qword ptr [rbp - 192], rdi
	call operator_delete
.L48421:
	lea r14, [rbp - 112]
	mov rdi, r14
	mov rsi, rbx
	call downsample_coverage_to_alpha
	mov rdi, qword ptr [r14 + 24]
	test rdi, rdi
	je .L48442
	mov qword ptr [rbp - 80], rdi
	call operator_delete
.L48442:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size render_icon_picture, . - render_icon_picture
.endif

// Computes a supersampled drawing size and allocates the coverage buffer.
.ifndef FROM_C_init_coverage_bitmap
	.section .text.init_coverage_bitmap,"ax",@progbits
	.globl init_coverage_bitmap
	.type init_coverage_bitmap,@function
init_coverage_bitmap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov qword ptr [rdi], rsi
	movsxd rax, dword ptr [rsi + 32]
	mov dword ptr [rdi + 8], eax
	movzx ecx, word ptr [rsi + 28]
	lea rcx, [rcx + 2*rax]
	add rax, rax
	mov dword ptr [rdi + 12], ecx
	movzx edx, word ptr [rsi + 30]
	movsxd r14, eax
	add r14, rdx
	mov dword ptr [rdi + 16], r14d
	imul r14, rcx
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 24], xmm0
	mov qword ptr [rdi + 40], 0
	test r14, r14
	je .L484c9
	mov rbx, rdi
	add rdi, 24
	mov rsi, r14
	call vector_allocate_u32
	mov r15, qword ptr [rbx + 32]
	lea rdx, [4*r14]
	mov rdi, r15
	xor esi, esi
	call memset
	lea rax, [r15 + 4*r14]
	mov qword ptr [rbx + 32], rax
.L484c9:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size init_coverage_bitmap, . - init_coverage_bitmap
.endif

// Unsure: transforms each shape's edges by its matrix and collects them for drawing.
.ifndef FROM_C_transform_and_collect_edges
	.section .text.transform_and_collect_edges,"ax",@progbits
	.globl transform_and_collect_edges
	.type transform_and_collect_edges,@function
transform_and_collect_edges:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov qword ptr [rbp - 192], r8
	mov qword ptr [rbp - 176], rsi
	pxor xmm0, xmm0
	movdqa xmmword ptr [rbp - 160], xmm0
	mov qword ptr [rbp - 144], 0
	mov rax, qword ptr [rdi]
	mov rsi, qword ptr [rdi + 8]
	mov qword ptr [rbp - 168], rsi
	cmp rax, rsi
	je .L4883c
	movsxd rdx, edx
	mov qword ptr [rbp - 184], rdx
	movd xmm0, edx
	pinsrd xmm0, ecx, 1
	movdqa xmmword ptr [rbp - 240], xmm0
	mov r12d, 255
.L48546:
	mov r15, qword ptr [rax]
	mov qword ptr [rbp - 72], rax
	lea rsi, [rax + 12]
	lea rdi, [rbp - 64]
	mov rdx, qword ptr [rbp - 176]
	call multiply_affine_matrices
	movsd xmm0, qword ptr [rbp - 64]
	movsd xmm1, qword ptr [rbp - 56]
	movsd xmm2, qword ptr [rbp - 48]
	xor eax, eax
	movaps xmm4, xmmword ptr [rip + fonts_block_16bec0]
	movaps xmm3, xmmword ptr [rip + fonts_block_16b9d0]
.L48580:
	movaps xmm5, xmm3
	movaps xmm6, xmm4
	mov ecx, eax
	and ecx, 1
	xor edx, edx
	cmp eax, 2
	setae dl
	movss xmm3, dword ptr [r15 + 8*rdx + 76]
	movsldup xmm4, xmm3
	mulps xmm4, xmm1
	movss xmm3, dword ptr [r15 + 8*rcx + 72]
	movsldup xmm3, xmm3
	mulps xmm3, xmm0
	addps xmm3, xmm4
	addps xmm3, xmm2
	movaps xmm4, xmm3
	minps xmm4, xmm6
	maxps xmm3, xmm5
	inc eax
	cmp eax, 4
	jne .L48580
	roundps xmm0, xmm4, 9
	cvttps2dq xmm4, xmm0
	pmaxsd xmm4, xmmword ptr [rip + block_16b300]
	roundps xmm0, xmm3, 10
	cvttps2dq xmm3, xmm0
	pcmpeqd xmm2, xmm2
	psubd xmm3, xmm2
	pminsd xmm3, xmmword ptr [rbp - 240]
	movdqa xmm0, xmm4
	pcmpgtd xmm0, xmm3
	pcmpeqd xmm1, xmm1
	pxor xmm0, xmm2
	pmovsxdq xmm0, xmm0
	movmskpd eax, xmm0
	cmp eax, 3
	jne .L4880f
	paddd xmm4, xmm1
	movdqa xmmword ptr [rbp - 96], xmm4
	psubd xmm3, xmm4
	movdqa xmmword ptr [rbp - 112], xmm3
	pmovsxdq xmm0, xmm3
	movq rax, xmm0
	pextrq rsi, xmm0, 1
	mov qword ptr [rbp - 216], rax
	imul rsi, rax
	mov dword ptr [rbp - 136], 0
	lea rbx, [rbp - 160]
	mov rdi, rbx
	lea r14, [rbp - 136]
	mov rdx, r14
	call vector_assign_u32_value
	cvtdq2ps xmm0, xmmword ptr [rbp - 96]
	movss xmm1, dword ptr [rbp - 64]
	movss xmm2, dword ptr [rbp - 60]
	movaps xmm3, xmm2
	pxor xmm4, xmm4
	mulss xmm3, xmm4
	addss xmm3, xmm1
	movss dword ptr [rbp - 136], xmm3
	mulss xmm1, xmm4
	addss xmm1, xmm2
	movss dword ptr [rbp - 132], xmm1
	movss xmm1, dword ptr [rbp - 56]
	movss xmm2, dword ptr [rbp - 52]
	movaps xmm3, xmm2
	mulss xmm3, xmm4
	addss xmm3, xmm1
	movss dword ptr [rbp - 128], xmm3
	mulss xmm1, xmm4
	addss xmm1, xmm2
	movss dword ptr [rbp - 124], xmm1
	movss xmm1, dword ptr [rbp - 48]
	movss xmm2, dword ptr [rbp - 44]
	movaps xmm3, xmm2
	mulss xmm3, xmm4
	addss xmm3, xmm1
	mulss xmm1, xmm4
	addss xmm1, xmm2
	insertps xmm3, xmm1, 16
	subps xmm3, xmm0
	movlps qword ptr [rbp - 120], xmm3
	mov rax, qword ptr [rbp - 72]
	lea rdx, [rax + 36]
	movdqa xmm0, xmmword ptr [rbp - 112]
	movd ecx, xmm0
	pextrd r13d, xmm0, 1
	mov rdi, r15
	mov rsi, r14
	mov dword ptr [rbp - 112], ecx
	mov r8d, r13d
	mov r9, rbx
	call rasterize_edges_coverage
	movdqa xmm0, xmmword ptr [rbp - 96]
	test r13d, r13d
	jle .L4880f
	mov rax, qword ptr [rbp - 160]
	mov qword ptr [rbp - 208], rax
	pextrd eax, xmm0, 1
	mov qword ptr [rbp - 200], rax
	movd eax, xmm0
	mov qword ptr [rbp - 96], rax
	mov edi, r13d
	mov r8d, dword ptr [rbp - 112]
	xor r9d, r9d
.L48753:
	cmp dword ptr [rbp - 112], 0
	jle .L48803
	mov rax, r9
	imul rax, qword ptr [rbp - 216]
	mov rcx, qword ptr [rbp - 208]
	lea r10, [rcx + 4*rax]
	mov rax, qword ptr [rbp - 200]
	add rax, r9
	imul rax, qword ptr [rbp - 184]
	shl rax, 2
	mov rcx, qword ptr [rbp - 192]
	add rax, qword ptr [rcx]
	mov rcx, qword ptr [rbp - 96]
	lea r11, [rax + 4*rcx]
	xor r15d, r15d
.L4879e:
	mov esi, dword ptr [r10 + 4*r15]
	mov r13d, esi
	not r13d
	shr r13d, 24
	mov ebx, dword ptr [r11 + 4*r15]
	xor eax, eax
	mov ecx, 4294967288
.L487b7:
	add ecx, 8
	mov r14d, esi
	shr r14d, cl
	mov edx, ebx
	shr edx, cl
	and r14d, r12d
	and edx, r12d
	imul edx, r13d
	add edx, 127
	imul rdx, rdx, 16843010
	shr rdx, 32
	add edx, r14d
	cmp edx, r12d
	jb .L487e9
	mov edx, 255
.L487e9:
	shl edx, cl
	or eax, edx
	cmp ecx, 24
	jb .L487b7
	test esi, esi
	cmove eax, ebx
	mov dword ptr [r11 + 4*r15], eax
	inc r15
	cmp r15, r8
	jne .L4879e
.L48803:
	inc r9
	cmp r9, rdi
	jne .L48753
.L4880f:
	mov rax, qword ptr [rbp - 72]
	add rax, 72
	cmp rax, qword ptr [rbp - 168]
	jne .L48546
	mov rdi, qword ptr [rbp - 160]
	test rdi, rdi
	je .L4883c
	mov qword ptr [rbp - 152], rdi
	call operator_delete
.L4883c:
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size transform_and_collect_edges, . - transform_and_collect_edges
.endif

// Averages the supersampled coverage buffer into the final picture rows.
.ifndef FROM_C_downsample_coverage_to_alpha
	.section .text.downsample_coverage_to_alpha,"ax",@progbits
	.globl downsample_coverage_to_alpha
	.type downsample_coverage_to_alpha,@function
downsample_coverage_to_alpha:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 88], rdi
	mov rax, qword ptr [rdi]
	mov edx, dword ptr [rax + 32]
	mov qword ptr [rbp - 72], rax
	movzx eax, word ptr [rax + 30]
	add eax, edx
	mov rcx, rdx
	neg edx
	mov qword ptr [rbp - 56], rax
	mov dword ptr [rbp - 44], edx
	cmp eax, edx
	jle .L48997
	mov rax, qword ptr [rbp - 72]
	movzx eax, word ptr [rax + 28]
	add ecx, eax
	mov rbx, rcx
	lea eax, [rcx - 1]
	mov dword ptr [rbp - 60], eax
	mov rax, qword ptr [rbp - 56]
	lea r14d, [rax - 1]
	mov r15d, dword ptr [rbp - 44]
.L488aa:
	mov eax, dword ptr [rbp - 44]
	mov r13d, eax
	cmp ebx, eax
	jle .L48989
.L488b8:
	mov rax, qword ptr [rbp - 72]
	mov eax, dword ptr [rax + 36]
	mov rsi, qword ptr [rbp - 88]
	mov ecx, dword ptr [rsi + 8]
	movsxd rdx, dword ptr [rsi + 12]
	mov rsi, qword ptr [rsi + 24]
	xor edi, edi
.L488d0:
	mov r8d, edi
	and r8d, 3
	add r8d, r13d
	cmp r8d, ebx
	cmovge r8d, dword ptr [rbp - 60]
	mov r9d, edi
	shr r9d, 2
	add r9d, r15d
	cmp r9d, dword ptr [rbp - 56]
	cmovge r9d, r14d
	add r9d, ecx
	movsxd r9, r9d
	imul r9, rdx
	add r8d, ecx
	movsxd r8, r8d
	lea r9, [rsi + 4*r9]
	mov r8d, dword ptr [r9 + 4*r8]
	test eax, eax
	je .L4894c
	mov r9d, r8d
	shr r9d, 16
	mov r12d, 255
	and r9d, r12d
	mov r10d, r8d
	shr r10d, 8
	and r10d, r12d
	mov r11d, r8d
	and r11d, r12d
	cmp r9d, r10d
	cmova r10d, r9d
	cmp r10d, r11d
	cmovbe r10d, r11d
	shl r10d, 24
	and r8d, 16777215
	or r8d, r10d
.L4894c:
	mov dword ptr [rbp + 4*rdi - 160], r8d
	inc rdi
	cmp rdi, 16
	jne .L488d0
	lea rdi, [rbp - 160]
	mov r12, qword ptr [rbp - 80]
	mov rsi, r12
	call encode_bc_texture_block
	add r13d, 4
	add r12, 16
	mov qword ptr [rbp - 80], r12
	cmp r13d, ebx
	jl .L488b8
.L48989:
	add r15d, 4
	cmp r15d, dword ptr [rbp - 56]
	jl .L488aa
.L48997:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size downsample_coverage_to_alpha, . - downsample_coverage_to_alpha
.endif

// Unsure: lays out glyphs of a movie font and renders them into a picture of a given size.
.ifndef FROM_C_render_text_line_picture
	.section .text.render_text_line_picture,"ax",@progbits
	.globl render_text_line_picture
	.type render_text_line_picture,@function
render_text_line_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov qword ptr [rbp - 80], rcx
	mov r13, rsi
	mov rbx, rdi
	mov qword ptr [rdi], rsi
	mov dword ptr [rdi + 8], edx
	movd dword ptr [rdi + 20], xmm0
	movd dword ptr [rdi + 24], xmm1
	mov rax, qword ptr [rsi + 32]
	cmp rax, qword ptr [rsi + 24]
	je .L48c6e
	lea rax, [rbx + 56]
	mov qword ptr [rbp - 88], rax
	lea rax, [rbx + 32]
	mov qword ptr [rbp - 64], rax
	lea rax, [rbx + 72]
	mov qword ptr [rbp - 120], rax
	lea rax, [rbx + 48]
	mov qword ptr [rbp - 136], rax
	xor eax, eax
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 128], r13
.L48a0c:
	mov r12, qword ptr [rbx + 40]
	sub r12, qword ptr [rbx + 32]
	mov r14, qword ptr [rbx + 64]
	shr r12, 3
	mov rax, qword ptr [rbx + 72]
	cmp r14, rax
	jae .L48a31
	mov dword ptr [r14], r12d
	add r14, 4
	jmp .L48ad9
.L48a31:
	mov rcx, qword ptr [rbp - 88]
	mov rdi, qword ptr [rcx]
	mov r15, r14
	sub r15, rdi
	sar r15, 2
	lea rcx, [r15 + 1]
	movabs r8, 4611686018427387903
	cmp rcx, r8
	ja .L491a9
	sub rax, rdi
	movabs rdx, 9223372036854775800
	add rdx, 4
	mov rsi, rax
	sar rsi
	cmp rsi, rcx
	cmovbe rsi, rcx
	cmp rax, rdx
	cmovae rsi, r8
	test rsi, rsi
	je .L48a96
	mov rdi, qword ptr [rbp - 120]
	call allocate_u32_array
	mov rdi, qword ptr [rbx + 56]
	mov r14, qword ptr [rbx + 64]
	jmp .L48a9a
.L48a96:
	xor eax, eax
	xor edx, edx
.L48a9a:
	lea rcx, [rax + 4*r15]
	mov dword ptr [rcx], r12d
.L48aa1:
	cmp r14, rdi
	je .L48ab7
	mov esi, dword ptr [r14 - 4]
	add r14, -4
	mov dword ptr [rcx - 4], esi
	add rcx, -4
	jmp .L48aa1
.L48ab7:
	lea rdx, [rax + 4*rdx]
	lea r14, [rax + 4*r15]
	add r14, 4
	mov qword ptr [rbx + 56], rcx
	mov qword ptr [rbx + 64], r14
	mov qword ptr [rbx + 72], rdx
	test rdi, rdi
	je .L48ad9
	call operator_delete
.L48ad9:
	mov qword ptr [rbx + 64], r14
	mov rax, qword ptr [r13 + 24]
	imul rcx, qword ptr [rbp - 48], 56
	mov r15, qword ptr [rax + rcx + 32]
	mov rcx, qword ptr [rax + rcx + 40]
	mov qword ptr [rbp - 56], rcx
	cmp r15, rcx
	je .L48c3e
.L48afd:
	mov eax, dword ptr [rbx + 8]
	test eax, eax
	js .L48b0e
	cmp qword ptr [rbp - 48], rax
	jne .L48c36
.L48b0e:
	movd xmm0, dword ptr [rbx + 20]
	movd xmm1, dword ptr [rbx + 24]
	mov rdi, r15
	call compute_pixel_bounds_if_visible
	mov r12, rdx
	mov r14, rdx
	shr r14, 32
	mov r13, qword ptr [rbx + 40]
	mov rax, qword ptr [rbx + 48]
	cmp r13, rax
	jae .L48b5c
	shl r14, 48
	shl r12, 32
	movabs rax, 281470681743360
	and r12, rax
	or r12, r14
	mov qword ptr [r13], r12
	add r13, 8
	jmp .L48c24
.L48b5c:
	mov rcx, qword ptr [rbp - 64]
	mov rcx, qword ptr [rcx]
	sub r13, rcx
	sar r13, 3
	lea rdx, [r13 + 1]
	movabs rdi, 2305843009213693951
	cmp rdx, rdi
	ja .L491a0
	sub rax, rcx
	mov rsi, rax
	sar rsi, 2
	cmp rsi, rdx
	cmovbe rsi, rdx
	movabs rcx, 9223372036854775800
	cmp rax, rcx
	cmovae rsi, rdi
	test rsi, rsi
	je .L48bb6
	mov rdi, qword ptr [rbp - 136]
	call allocate_glyph_run_array
	jmp .L48bba
.L48bb6:
	xor eax, eax
	xor edx, edx
.L48bba:
	lea rcx, [rax + 8*r13]
	shl r14, 48
	shl r12, 32
	movabs rsi, 281470681743360
	and r12, rsi
	or r12, r14
	mov qword ptr [rcx], r12
	mov rsi, qword ptr [rbx + 32]
	mov rdi, qword ptr [rbx + 40]
	cmp rdi, rsi
	je .L48c02
.L48be6:
	mov r8, qword ptr [rdi - 8]
	add rdi, -8
	mov qword ptr [rcx - 8], r8
	add rcx, -8
	cmp rdi, rsi
	jne .L48be6
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rsi]
.L48c02:
	lea rdx, [rax + 8*rdx]
	lea r13, [rax + 8*r13]
	add r13, 8
	mov qword ptr [rbx + 32], rcx
	mov qword ptr [rbx + 40], r13
	mov qword ptr [rbx + 48], rdx
	test rdi, rdi
	je .L48c24
	call operator_delete
.L48c24:
	mov qword ptr [rbx + 40], r13
	add r15, 28
	cmp r15, qword ptr [rbp - 56]
	jne .L48afd
.L48c36:
	mov r13, qword ptr [rbp - 128]
	mov rax, qword ptr [r13 + 24]
.L48c3e:
	mov rdx, qword ptr [rbp - 48]
	inc rdx
	mov rcx, qword ptr [r13 + 32]
	sub rcx, rax
	sar rcx, 3
	movabs rax, 7905747460161236407
	imul rcx, rax
	mov rax, rdx
	mov qword ptr [rbp - 48], rdx
	cmp rdx, rcx
	jb .L48a0c
.L48c6e:
	mov r14, qword ptr [rbx + 40]
	sub r14, qword ptr [rbx + 32]
	mov rcx, qword ptr [rbx + 64]
	shr r14, 3
	mov rdx, qword ptr [rbx + 72]
	cmp rcx, rdx
	jae .L48c96
	mov dword ptr [rcx], r14d
	add rcx, 4
	mov r14, rcx
	jmp .L48d40
.L48c96:
	lea rax, [rbx + 56]
	mov rdi, qword ptr [rax]
	mov r15, rcx
	sub r15, rdi
	sar r15, 2
	lea rsi, [r15 + 1]
	movabs r9, 4611686018427387903
	cmp rsi, r9
	ja .L491bb
	sub rdx, rdi
	movabs rax, 9223372036854775800
	add rax, 4
	mov r8, rdx
	sar r8
	cmp r8, rsi
	cmovbe r8, rsi
	cmp rdx, rax
	cmovb r9, r8
	test r9, r9
	je .L48cfe
	mov rsi, r9
	lea rdi, [rbx + 72]
	call allocate_u32_array
	mov rdi, qword ptr [rbx + 56]
	mov rcx, qword ptr [rbx + 64]
	jmp .L48d02
.L48cfe:
	xor eax, eax
	xor edx, edx
.L48d02:
	lea rsi, [rax + 4*r15]
	lea rdx, [rax + 4*rdx]
	mov dword ptr [rsi], r14d
	lea r14, [rax + 4*r15]
	add r14, 4
.L48d15:
	cmp rcx, rdi
	je .L48d2a
	mov eax, dword ptr [rcx - 4]
	add rcx, -4
	mov dword ptr [rsi - 4], eax
	add rsi, -4
	jmp .L48d15
.L48d2a:
	mov qword ptr [rbx + 56], rsi
	mov qword ptr [rbx + 64], r14
	mov qword ptr [rbx + 72], rdx
	test rdi, rdi
	je .L48d40
	call operator_delete
.L48d40:
	lea rax, [rbx + 32]
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbx + 64], r14
	mov r14, qword ptr [r13 + 144]
	mov rax, qword ptr [r13 + 152]
	mov qword ptr [rbp - 48], rax
	cmp r14, rax
	je .L48ec4
	lea rax, [rbx + 48]
	mov qword ptr [rbp - 64], rax
.L48d6f:
	cmp dword ptr [rbx + 8], 0
	jns .L48ec4
	movss xmm0, dword ptr [rbx + 24]
	ucomiss xmm0, dword ptr [rip + int_16c598]
	ja .L48ec4
	movd xmm0, dword ptr [rbx + 20]
	mov rdi, r14
	call scale_font_metrics
	mov ecx, 1025
	cmp edx, ecx
	setl al
	mov r15, rdx
	shr r15, 32
	cmp r15d, ecx
	setl cl
	test al, cl
	mov r13d, 0
	cmovne r13d, edx
	mov eax, 0
	cmove r15d, eax
	mov r12, qword ptr [rbx + 40]
	mov rax, qword ptr [rbx + 48]
	cmp r12, rax
	jae .L48df1
	movzx eax, r15w
	shl rax, 48
	movzx ecx, r13w
	shl rcx, 32
	or rcx, rax
	mov qword ptr [r12], rcx
	add r12, 8
	jmp .L48eb2
.L48df1:
	mov rcx, qword ptr [rbp - 56]
	mov rcx, qword ptr [rcx]
	sub r12, rcx
	sar r12, 3
	lea rdx, [r12 + 1]
	movabs rdi, 2305843009213693951
	cmp rdx, rdi
	ja .L491b2
	sub rax, rcx
	mov rsi, rax
	sar rsi, 2
	cmp rsi, rdx
	cmovbe rsi, rdx
	movabs rcx, 9223372036854775800
	cmp rax, rcx
	cmovae rsi, rdi
	test rsi, rsi
	je .L48e49
	mov rdi, qword ptr [rbp - 64]
	call allocate_glyph_run_array
	jmp .L48e4d
.L48e49:
	xor eax, eax
	xor edx, edx
.L48e4d:
	lea rcx, [rax + 8*r12]
	movzx esi, r15w
	shl rsi, 48
	movzx edi, r13w
	shl rdi, 32
	or rdi, rsi
	mov qword ptr [rcx], rdi
	mov rsi, qword ptr [rbx + 32]
	mov rdi, qword ptr [rbx + 40]
	cmp rdi, rsi
	je .L48e90
.L48e74:
	mov r8, qword ptr [rdi - 8]
	add rdi, -8
	mov qword ptr [rcx - 8], r8
	add rcx, -8
	cmp rdi, rsi
	jne .L48e74
	mov rsi, qword ptr [rbp - 56]
	mov rdi, qword ptr [rsi]
.L48e90:
	lea rdx, [rax + 8*rdx]
	lea r12, [rax + 8*r12]
	add r12, 8
	mov qword ptr [rbx + 32], rcx
	mov qword ptr [rbx + 40], r12
	mov qword ptr [rbx + 48], rdx
	test rdi, rdi
	je .L48eb2
	call operator_delete
.L48eb2:
	mov qword ptr [rbx + 40], r12
	add r14, 64
	cmp r14, qword ptr [rbp - 48]
	jne .L48d6f
.L48ec4:
	mov rax, qword ptr [rbp - 80]
	test rax, rax
	je .L48ecf
	call rax
.L48ecf:
	mov r14, qword ptr [rbx + 40]
	pxor xmm0, xmm0
	sub r14, qword ptr [rbx + 32]
	movdqa xmmword ptr [rbp - 112], xmm0
	mov qword ptr [rbp - 96], 0
	je .L49080
	mov rsi, r14
	sar rsi, 3
	lea r15, [rbp - 112]
	mov rdi, r15
	call vector_allocate_u32
	mov r12, qword ptr [r15 + 8]
	sar r14
	mov rdi, r12
	xor esi, esi
	mov rdx, r14
	call memset
	add r14, r12
	mov r12, qword ptr [r15]
	mov r13, r14
	sub r13, r12
	sar r13, 2
	mov qword ptr [r15 + 8], r14
	cmp r14, r12
	je .L49033
	cmp r13, 1
	mov rcx, r13
	adc rcx, 0
	lea rax, [rcx + 3]
	and rax, -4
	dec rcx
	movq xmm0, rcx
	pshufd xmm0, xmm0, 68
	movdqa xmm1, xmmword ptr [rip + block_16bd40]
	movdqa xmm2, xmmword ptr [rip + block_16b670]
	xor ecx, ecx
	movdqa xmm3, xmmword ptr [rip + block_16c1e0]
	pxor xmm0, xmm3
	pcmpeqd xmm4, xmm4
	movdqa xmm5, xmmword ptr [rip + block_16c190]
.L48f7c:
	movdqa xmm6, xmm2
	pxor xmm6, xmm3
	movdqa xmm7, xmm6
	pcmpgtd xmm7, xmm0
	pcmpeqd xmm6, xmm0
	pshufd xmm8, xmm6, 245
	pand xmm8, xmm7
	pshufd xmm6, xmm7, 245
	por xmm6, xmm8
	movd edx, xmm6
	not edx
	test dl, 1
	je .L48fb4
	mov dword ptr [r12 + 4*rcx], ecx
.L48fb4:
	pxor xmm6, xmm4
	pextrb edx, xmm6, 8
	test dl, 1
	je .L48fcb
	lea edx, [rcx + 1]
	mov dword ptr [r12 + 4*rcx + 4], edx
.L48fcb:
	movdqa xmm6, xmm1
	pxor xmm6, xmm3
	movdqa xmm7, xmm6
	pcmpgtd xmm7, xmm0
	pcmpeqd xmm6, xmm0
	pshufd xmm8, xmm6, 245
	pand xmm8, xmm7
	pshufd xmm6, xmm7, 245
	por xmm6, xmm8
	pxor xmm6, xmm4
	pextrb edx, xmm6, 0
	test dl, 1
	je .L4900b
	lea edx, [rcx + 2]
	mov dword ptr [r12 + 4*rcx + 8], edx
.L4900b:
	pextrb edx, xmm6, 8
	test dl, 1
	je .L4901e
	lea edx, [rcx + 3]
	mov dword ptr [r12 + 4*rcx + 12], edx
.L4901e:
	add rcx, 4
	paddq xmm2, xmm5
	paddq xmm1, xmm5
	cmp rax, rcx
	jne .L48f7c
.L49033:
	mov qword ptr [rbp - 72], rbx
	cmp r13, 128
	jle .L4908d
	lea rdi, [rbp - 152]
	mov r15, rdi
	mov rsi, r13
	call get_temporary_index_buffer
	mov rax, r15
	mov r15, qword ptr [r15]
	mov r9, qword ptr [rax + 8]
	lea rdx, [rbp - 72]
	mov rdi, r12
	mov rsi, r14
	mov rcx, r13
	mov r8, r15
	call stable_sort_glyphs_by_code
	test r15, r15
	je .L490a5
	mov rdi, r15
	call operator_delete
	jmp .L490a5
.L49080:
	mov qword ptr [rbp - 72], rbx
	xor r12d, r12d
	xor r14d, r14d
	xor r13d, r13d
.L4908d:
	lea rdx, [rbp - 72]
	mov rdi, r12
	mov rsi, r14
	mov rcx, r13
	xor r8d, r8d
	xor r9d, r9d
	call stable_sort_glyphs_by_code
.L490a5:
	mov dword ptr [rbx + 12], 2048
	mov eax, 2048
.L490b1:
	mov rdi, qword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 104]
	cmp rdi, rdx
	je .L4919c
	mov rcx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rcx]
	xor ecx, ecx
	xor r10d, r10d
	mov r8, rdi
	xor r9d, r9d
.L490d4:
	mov r14d, dword ptr [r8]
	movzx r11d, word ptr [rsi + 8*r14 + 4]
	lea r15d, [r11 + r10]
	add r15d, 2
	cmp r15d, eax
	jg .L490f2
	mov r15d, r9d
	xor r9d, r9d
	jmp .L490f8
.L490f2:
	xor r15d, r15d
	xor r10d, r10d
.L490f8:
	add ecx, r9d
	add r11d, 2
	cmp r11d, eax
	jg .L49146
	movzx r9d, word ptr [rsi + 8*r14 + 6]
	lea r12d, [rcx + r9]
	cmp r12d, 8190
	jg .L49146
	lea r12d, [r10 + 1]
	mov word ptr [rsi + 8*r14], r12w
	lea r12d, [rcx + 1]
	add r11d, r10d
	add r9d, 2
	cmp r15d, r9d
	cmovg r9d, r15d
	mov word ptr [rsi + 8*r14 + 2], r12w
	add r8, 4
	mov r10d, r11d
	cmp r8, rdx
	jne .L490d4
	jmp .L49175
.L49146:
	add ecx, r15d
	mov dword ptr [rbx + 16], ecx
	mov rcx, qword ptr [rbp - 80]
	test rcx, rcx
	je .L4915a
	call rcx
	mov eax, dword ptr [rbx + 12]
.L4915a:
	lea ecx, [rax + rax]
	mov dword ptr [rbx + 12], ecx
	cmp eax, 4097
	mov eax, ecx
	jl .L490b1
	mov rdi, qword ptr [rbp - 112]
	xor ebx, ebx
	jmp .L4917d
.L49175:
	add ecx, r9d
.L49178:
	mov dword ptr [rbx + 16], ecx
	mov bl, 1
.L4917d:
	test rdi, rdi
	je .L4918b
	mov qword ptr [rbp - 104], rdi
	call operator_delete
.L4918b:
	mov eax, ebx
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4919c:
	xor ecx, ecx
	jmp .L49178
.L491a0:
	mov rdi, qword ptr [rbp - 64]
	call throw_vector_length_error_glyphs
.L491a9:
	mov rdi, qword ptr [rbp - 88]
	call throw_vector_length_error_u32
.L491b2:
	mov rdi, qword ptr [rbp - 56]
	call throw_vector_length_error_glyphs
.L491bb:
	mov rdi, rax
	call throw_vector_length_error_u32
	.size render_text_line_picture, . - render_text_line_picture
.endif

// Returns zero for empty bounds, otherwise computes the pixel bounds.
.ifndef FROM_C_compute_pixel_bounds_if_visible
	.section .text.compute_pixel_bounds_if_visible,"ax",@progbits
	.globl compute_pixel_bounds_if_visible
	.type compute_pixel_bounds_if_visible,@function
compute_pixel_bounds_if_visible:
	movss xmm3, dword ptr [rdi + 12]
	movss xmm2, dword ptr [rdi + 20]
	ucomiss xmm3, xmm2
	.byte 0x73,0x7a
	.size compute_pixel_bounds_if_visible, . - compute_pixel_bounds_if_visible
.endif

// Scales two bounds values and rounds them outward into a packed pair.
.ifndef FROM_C_round_scaled_bounds
	.section .text.round_scaled_bounds,"ax",@progbits
	.globl round_scaled_bounds
	.type round_scaled_bounds,@function
round_scaled_bounds:
	push rbp
	mov rbp, rsp
	divss xmm0, dword ptr [rip + fonts_int_16c5dc]
	roundss xmm1, xmm1, 10
	cvttss2si ecx, xmm1
	mulss xmm3, xmm0
	xorps xmm1, xmm1
	roundss xmm1, xmm3, 9
	cvttss2si eax, xmm1
	sub eax, ecx
	movss xmm1, dword ptr [rdi + 16]
	mulss xmm1, xmm0
	roundss xmm1, xmm1, 9
	cvttss2si esi, xmm1
	sub esi, ecx
	mulss xmm2, xmm0
	xorps xmm1, xmm1
	roundss xmm1, xmm2, 10
	cvttss2si edx, xmm1
	add edx, ecx
	inc edx
	sub edx, eax
	mulss xmm0, dword ptr [rdi + 24]
	roundss xmm0, xmm0, 10
	cvttss2si edi, xmm0
	add ecx, edi
	inc ecx
	sub ecx, esi
	shl rsi, 32
	or rax, rsi
	shl rcx, 32
	or rdx, rcx
	pop rbp
	ret
	.globl inside_4924c
inside_4924c:
	xor eax, eax
	xor edx, edx
	ret
	.size round_scaled_bounds, . - round_scaled_bounds
.endif

// Scales two font metrics to the wanted size and rounds them.
.ifndef FROM_C_scale_font_metrics
	.section .text.scale_font_metrics,"ax",@progbits
	.globl scale_font_metrics
	.type scale_font_metrics,@function
scale_font_metrics:
	push rbp
	mov rbp, rsp
	mulss xmm0, dword ptr [rip + int_16c7ac]
	divss xmm0, dword ptr [rip + fonts_int_16c784]
	movss xmm1, dword ptr [rdi + 48]
	mulss xmm1, xmm0
	roundss xmm1, xmm1, 9
	cvttss2si eax, xmm1
	movss xmm1, dword ptr [rdi + 52]
	mulss xmm1, xmm0
	roundss xmm1, xmm1, 9
	cvttss2si ecx, xmm1
	movss xmm1, dword ptr [rdi + 56]
	mulss xmm1, xmm0
	roundss xmm1, xmm1, 10
	cvttss2si edx, xmm1
	sub edx, eax
	mulss xmm0, dword ptr [rdi + 60]
	inc edx
	roundss xmm0, xmm0, 10
	cvttss2si esi, xmm0
	sub esi, ecx
	inc esi
	shl rcx, 32
	or rax, rcx
	shl rsi, 32
	or rdx, rsi
	pop rbp
	ret
	int3
	.size scale_font_metrics, . - scale_font_metrics
.endif

// Returns glyph metrics unless the index is negative.
.ifndef FROM_C_get_glyph_metrics_checked
	.section .text.get_glyph_metrics_checked,"ax",@progbits
	.globl get_glyph_metrics_checked
	.type get_glyph_metrics_checked,@function
get_glyph_metrics_checked:
	test esi, esi
	js inside_493b9
	.size get_glyph_metrics_checked, . - get_glyph_metrics_checked
.endif

// Finds a glyph of a font and writes its box and advance.
.ifndef FROM_C_get_glyph_metrics
	.section .text.get_glyph_metrics,"ax",@progbits
	.globl get_glyph_metrics
	.type get_glyph_metrics,@function
get_glyph_metrics:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rdi
	mov eax, dword ptr [rdi + 8]
	test eax, eax
	js .L492f1
	cmp eax, esi
	jne .L493a8
.L492f1:
	mov qword ptr [rbp - 56], rcx
	mov rax, qword ptr [r14]
	mov r12d, esi
	mov r13, qword ptr [rax + 24]
	imul rbx, r12, 56
	lea rdi, [rbx + r13]
	mov esi, edx
	call find_font_glyph_entry
	test rax, rax
	je .L493a8
	mov r15, rax
	sub rax, qword ptr [r13 + rbx + 32]
	mov rcx, qword ptr [r14 + 56]
	mov r12d, dword ptr [rcx + 4*r12]
	sar rax, 2
	movabs r13, 7905747460161236408
	imul r13, rax
	add r13, qword ptr [r14 + 32]
	movss xmm0, dword ptr [r14 + 20]
	movss dword ptr [rbp - 44], xmm0
	movss xmm1, dword ptr [r14 + 24]
	mov rdi, r15
	call compute_pixel_bounds_if_visible
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movaps xmm1, xmmword ptr [rip + block_16c1e0]
	xorps xmm0, xmm1
	shr rax, 32
	cvtsi2ss xmm2, eax
	movss xmm3, dword ptr [rbp - 44]
	mulss xmm3, dword ptr [r15 + 8]
	divss xmm3, dword ptr [rip + fonts_int_16c5dc]
	xorps xmm2, xmm1
	pmovzxwd xmm1, qword ptr [r13 + 8*r12]
	mov rax, qword ptr [rbp - 56]
	movdqu xmmword ptr [rax], xmm1
	movss dword ptr [rax + 16], xmm0
	movss dword ptr [rax + 20], xmm2
	movss dword ptr [rax + 24], xmm3
	mov al, 1
	jmp .L493aa
.L493a8:
	xor eax, eax
.L493aa:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.globl inside_493b9
inside_493b9:
	xor eax, eax
	ret
	.size get_glyph_metrics, . - get_glyph_metrics
.endif

// Looks up a character in a font's table and writes that glyph's box.
.ifndef FROM_C_find_character_glyph
	.section .text.find_character_glyph,"ax",@progbits
	.globl find_character_glyph
	.type find_character_glyph,@function
find_character_glyph:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test rsi, rsi
	je .L49466
	mov rax, qword ptr [rdi + 64]
	mov r13d, dword ptr [rax - 4]
	mov rbx, qword ptr [rdi + 40]
	mov rax, qword ptr [rdi + 32]
	mov qword ptr [rbp - 48], rax
	sub rbx, rax
	sar rbx, 3
	cmp rbx, r13
	jbe .L49466
	mov r14, rsi
	mov qword ptr [rbp - 56], rdx
	mov rax, qword ptr [rdi]
	mov r15, qword ptr [rax + 144]
	mov rdi, rsi
	call strlen
	mov r12, rax
.L49412:
	movzx eax, byte ptr [r15]
	test al, 1
	je .L49420
	mov rcx, qword ptr [r15 + 8]
	jmp .L49424
.L49420:
	mov ecx, eax
	shr ecx
.L49424:
	cmp r12, rcx
	jne .L4945a
	cmp r12, -1
	je .L494ad
	test al, 1
	je .L49439
	mov rdi, qword ptr [r15 + 16]
	jmp .L4943d
.L49439:
	lea rdi, [r15 + 1]
.L4943d:
	mov rsi, r14
	mov rdx, r12
	call strncasecmp
	test eax, eax
	jne .L4945a
	mov rax, qword ptr [rbp - 48]
	movzx eax, word ptr [rax + 8*r13 + 4]
	test eax, eax
	jne .L49477
.L4945a:
	inc r13
	add r15, 64
	cmp r13, rbx
	jb .L49412
.L49466:
	xor eax, eax
.L49468:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L49477:
	mov rdx, qword ptr [rbp - 48]
	movzx ecx, word ptr [rdx + 8*r13 + 6]
	movd xmm0, dword ptr [rdx + 8*r13]
	pmovzxwd xmm0, xmm0
	mov rdx, qword ptr [rbp - 56]
	movq qword ptr [rdx], xmm0
	mov dword ptr [rdx + 8], eax
	mov dword ptr [rdx + 12], ecx
	mov qword ptr [rdx + 16], 0
	mov dword ptr [rdx + 24], 0
	mov al, 1
	jmp .L49468
.L494ad:
	mov rdi, r15
	call throw_string_out_of_range
	int3
	.size find_character_glyph, . - find_character_glyph
.endif

// Draws a run of glyph shapes into a coverage buffer and downsamples it.
.ifndef FROM_C_render_text_to_bitmap
	.section .text.render_text_to_bitmap,"ax",@progbits
	.globl render_text_to_bitmap
	.type render_text_to_bitmap,@function
render_text_to_bitmap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 328
	mov qword ptr [rbp - 80], rdx
	mov r12, rsi
	mov r14, rdi
	lea rdi, [rbp - 128]
	call init_coverage_bitmap
	mov rax, qword ptr [r14 + 32]
	mov rcx, qword ptr [r14 + 40]
	cmp rcx, rax
	je .L498a8
	movd xmm0, dword ptr [r12 + 28]
	pmovzxwd xmm0, xmm0
	cvtdq2ps xmm2, xmm0
	movsd xmm3, qword ptr [r12 + 16]
	divps xmm2, xmm3
	lea rdx, [rbp - 104]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, dword ptr [rdx - 16]
	movshdup xmm4, xmm2
	movaps xmm1, xmm0
	movaps xmmword ptr [rbp - 272], xmm2
	divss xmm1, xmm2
	movss xmm2, dword ptr [r12 + 8]
	movss xmm5, dword ptr [r12 + 12]
	movaps xmmword ptr [rbp - 240], xmm4
	divss xmm0, xmm4
	movshdup xmm4, xmm3
	addss xmm3, xmm2
	subss xmm2, xmm1
	addss xmm3, xmm1
	addss xmm4, xmm5
	subss xmm5, xmm0
	movss dword ptr [rbp - 48], xmm5
	addss xmm4, xmm0
	xor r13d, r13d
	xor r15d, r15d
	movaps xmmword ptr [rbp - 256], xmm3
	movss dword ptr [rbp - 44], xmm2
	movaps xmmword ptr [rbp - 224], xmm4
.L49578:
	mov rdx, qword ptr [r14 + 56]
	mov rdi, qword ptr [r14 + 64]
	mov rsi, rdi
	sub rsi, rdx
	mov r8, rsi
	sar r8, 2
	lea r9, [r13 + 1]
	cmp r8, r9
	cmovbe r8, r9
	mov r9d, 1
	sub r9, r8
	dec r8
	dec r13
.L495a7:
	lea r10, [r9 + r13]
	cmp r10, -1
	je .L495c0
	mov r10d, dword ptr [rdx + 4*r13 + 8]
	inc r13
	cmp r15, r10
	jae .L495a7
	jmp .L495c3
.L495c0:
	mov r13, r8
.L495c3:
	movzx r8d, word ptr [rax + 8*r15 + 4]
	test r8d, r8d
	je .L49892
	movzx r12d, word ptr [rax + 8*r15]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r12d
	ucomiss xmm0, xmm3
	jae .L49892
	movzx ebx, word ptr [rax + 8*r15 + 2]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ebx
	ucomiss xmm0, xmm4
	jae .L49892
	add r8d, r12d
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r8d
	ucomiss xmm2, xmm0
	jae .L49892
	movzx r8d, word ptr [rax + 8*r15 + 6]
	add r8d, ebx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r8d
	movss xmm1, dword ptr [rbp - 48]
	ucomiss xmm1, xmm0
	jae .L49892
	mov eax, dword ptr [rdi - 4]
	mov qword ptr [rbp - 72], rax
	cmp r15, rax
	jae .L4968f
	mov eax, dword ptr [rdx + 4*r13]
	mov rsi, r15
	sub rsi, rax
	movss xmm0, dword ptr [r14 + 20]
	movaps xmm1, xmm0
	divss xmm1, dword ptr [rip + fonts_int_16c5dc]
	movaps xmmword ptr [rbp - 176], xmm1
	mov rax, qword ptr [r14]
	mov qword ptr [rbp - 56], rax
	mov rax, qword ptr [rax + 24]
	imul rcx, r13, 56
	lea rdx, [rsi + 8*rsi]
	lea rdi, [rdx + 2*rdx]
	mov qword ptr [rbp - 64], rsi
	add rdi, rsi
	add rdi, qword ptr [rax + rcx + 32]
	movss xmm1, dword ptr [r14 + 24]
	call compute_pixel_bounds_if_visible
	jmp .L496d4
.L4968f:
	mov eax, dword ptr [rdx + rsi - 4]
	mov rdi, r15
	sub rdi, rax
	movss xmm0, dword ptr [r14 + 20]
	movaps xmm1, xmm0
	mulss xmm1, dword ptr [rip + int_16c7ac]
	divss xmm1, dword ptr [rip + fonts_int_16c784]
	movaps xmmword ptr [rbp - 176], xmm1
	mov rax, qword ptr [r14]
	mov qword ptr [rbp - 64], rdi
	shl rdi, 6
	mov qword ptr [rbp - 56], rax
	add rdi, qword ptr [rax + 144]
	call scale_font_metrics
.L496d4:
	sub r12d, eax
	shr rax, 32
	movaps xmm1, xmmword ptr [rbp - 272]
	movaps xmm0, xmm1
	movaps xmm2, xmmword ptr [rbp - 176]
	mulss xmm0, xmm2
	movss dword ptr [rbp - 152], xmm0
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r12d
	sub ebx, eax
	subss xmm0, dword ptr [rbp - 44]
	insertps xmm2, xmm0, 28
	movaps xmm0, xmm1
	shufps xmm0, xmm1, 225
	mulps xmm0, xmm2
	xorps xmm1, xmm1
	movlhps xmm1, xmm0
	movups xmmword ptr [rbp - 148], xmm1
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ebx
	subss xmm0, dword ptr [rbp - 48]
	mulss xmm0, dword ptr [rbp - 240]
	movss dword ptr [rbp - 132], xmm0
	cmp r15, qword ptr [rbp - 72]
	jae .L49846
	mov rsi, qword ptr [rbp - 56]
	mov rax, qword ptr [rsi + 24]
	imul rcx, r13, 56
	mov rdi, qword ptr [rbp - 64]
	lea rdx, [rdi + 8*rdi]
	lea rdx, [rdx + 2*rdx]
	add rdx, rdi
	add rdx, qword ptr [rax + rcx + 32]
	lea rbx, [rbp - 360]
	mov rdi, rbx
	call build_shape_outline
	mov edi, 72
	call operator_new
	mov r12, rax
	mov qword ptr [rbp - 200], rax
	add rax, 72
	mov qword ptr [rbp - 184], rax
	mov qword ptr [r12], rbx
	mov word ptr [r12 + 8], 0
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movups xmmword ptr [r12 + 12], xmm0
	mov qword ptr [r12 + 28], 0
	movaps xmm0, xmmword ptr [rip + block_16bc10]
	movups xmmword ptr [r12 + 36], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [r12 + 52], xmm0
	mov qword ptr [rbp - 192], rax
	mov edx, dword ptr [rbp - 116]
	mov ecx, dword ptr [rbp - 112]
	lea rdi, [rbp - 200]
	lea rsi, [rbp - 152]
	lea r8, [rbp - 104]
	call transform_and_collect_edges
	mov rdi, r12
	call operator_delete
	mov rdi, qword ptr [rbp - 312]
	test rdi, rdi
	je .L49814
	mov qword ptr [rbp - 304], rdi
	call operator_delete
.L49814:
	mov rdi, qword ptr [rbp - 336]
	test rdi, rdi
	je .L4982c
	mov qword ptr [rbp - 328], rdi
	call operator_delete
.L4982c:
	mov rdi, qword ptr [rbp - 360]
	test rdi, rdi
	je .L49877
	mov qword ptr [rbp - 352], rdi
	call operator_delete
	jmp .L49877
.L49846:
	mov rax, qword ptr [rbp - 56]
	mov rax, qword ptr [rax + 144]
	mov rcx, qword ptr [rbp - 64]
	shl rcx, 6
	lea rdi, [rax + rcx]
	add rdi, 24
	mov edx, dword ptr [rbp - 116]
	mov ecx, dword ptr [rbp - 112]
	lea rsi, [rbp - 152]
	lea r8, [rbp - 104]
	call transform_and_collect_edges
.L49877:
	mov rax, qword ptr [r14 + 32]
	mov rcx, qword ptr [r14 + 40]
	movaps xmm3, xmmword ptr [rbp - 256]
	movss xmm2, dword ptr [rbp - 44]
	movaps xmm4, xmmword ptr [rbp - 224]
.L49892:
	inc r15
	mov rdx, rcx
	sub rdx, rax
	sar rdx, 3
	cmp r15, rdx
	jb .L49578
.L498a8:
	lea r14, [rbp - 128]
	mov rdi, r14
	mov rsi, qword ptr [rbp - 80]
	call downsample_coverage_to_alpha
	mov rdi, qword ptr [r14 + 24]
	test rdi, rdi
	je .L498ca
	mov qword ptr [rbp - 96], rdi
	call operator_delete
.L498ca:
	add rsp, 328
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size render_text_to_bitmap, . - render_text_to_bitmap
.endif

// Reads movie tag headers one by one and passes each tag to the handler.
.ifndef FROM_C_walk_font_tags
	.section .text.walk_font_tags,"ax",@progbits
	.globl walk_font_tags
	.type walk_font_tags,@function
walk_font_tags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14, rdi
	lea rax, [rbp - 56]
	mov qword ptr [rax], rcx
	mov qword ptr [rax + 8], r8
.L498fe:
	lea r13, [rdx + 2]
	cmp r13, rbx
	ja .L4996b
	movzx eax, byte ptr [r14 + rdx]
	movzx r15d, byte ptr [r14 + rdx + 1]
	mov r12d, eax
	and r12d, 63
	cmp r12, 63
	jne .L4992d
	lea r13, [rdx + 6]
	cmp r13, rbx
	ja .L4996b
	mov r12d, dword ptr [r14 + rdx + 2]
.L4992d:
	mov rcx, rbx
	sub rcx, r13
	cmp r12, rcx
	ja .L4996b
	shl r15d, 8
	or r15d, eax
	mov esi, r15d
	shr esi, 6
	lea rdx, [r14 + r13]
	lea rdi, [rbp - 56]
	mov rcx, r12
	call parse_movie_tag
	mov ecx, eax
	mov al, 1
	test cl, cl
	je .L4996d
	add r12, r13
	mov rdx, r12
	cmp r15d, 63
	ja .L498fe
	jmp .L4996d
.L4996b:
	xor eax, eax
.L4996d:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size walk_font_tags, . - walk_font_tags
.endif

// Parses one movie tag such as a shape, font or sprite into the collected tables.
.ifndef FROM_C_parse_movie_tag
	.section .text.parse_movie_tag,"ax",@progbits
	.globl parse_movie_tag
	.type parse_movie_tag,@function
parse_movie_tag:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov r15, rdx
	mov rbx, rdi
	cmp esi, 2
	je .L499b9
	cmp esi, 32
	je .L499a9
	cmp esi, 22
	jne .L49cb3
.L499a9:
	xor r14d, r14d
	cmp esi, 22
	sete r14b
	xor r14d, 3
	jmp .L499bf
.L499b9:
	mov r14d, 1
.L499bf:
	lea r12, [rbp - 96]
	mov qword ptr [r12], r15
	mov qword ptr [r12 + 8], rcx
	mov qword ptr [r12 + 16], 0
	mov byte ptr [r12 + 24], 1
	mov rdi, r12
	call read_swf_u16
	mov word ptr [rbp - 42], ax
	mov rdi, qword ptr [r12]
	mov rax, qword ptr [r12 + 8]
	xor ecx, ecx
	mov r8d, 5
	mov rdx, qword ptr [r12 + 16]
.L499fd:
	mov esi, ecx
	mov rcx, rdx
	shr rcx, 3
	cmp rcx, rax
	jae .L49a53
	movzx r9d, byte ptr [rdi + rcx]
	mov ecx, edx
	not cl
	and cl, 7
	shr r9d, cl
	and r9d, 1
	lea ecx, [r9 + 2*rsi]
	inc rdx
	mov qword ptr [rbp - 80], rdx
	dec r8d
	jne .L499fd
	test ecx, ecx
	jle .L49a57
	shl r9d, 2
	lea ecx, [r9 + 8*rsi]
.L49a3a:
	mov rsi, rdx
	shr rsi, 3
	cmp rsi, rax
	jae .L49a53
	inc rdx
	mov qword ptr [rbp - 80], rdx
	dec ecx
	jne .L49a3a
	jmp .L49a57
.L49a53:
	mov byte ptr [rbp - 72], 0
.L49a57:
	xorps xmm0, xmm0
	lea r15, [rbp - 208]
	movaps xmmword ptr [r15 + 64], xmm0
	movaps xmmword ptr [r15 + 48], xmm0
	movaps xmmword ptr [r15 + 32], xmm0
	movaps xmmword ptr [r15 + 16], xmm0
	movaps xmmword ptr [r15], xmm0
	mov qword ptr [r15 + 80], 0
	lea r12, [rbp - 96]
	mov rdi, r12
	mov esi, r14d
	mov rdx, r15
	call parse_swf_fill_styles
	mov rdi, r12
	mov esi, r14d
	mov edx, 1
	mov rcx, r15
	call read_swf_shape
	mov r14b, byte ptr [r12 + 24]
	test r14b, r14b
	je .L49c55
	mov rax, qword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 152]
	cmp rax, rcx
	je .L49b6e
	movddup xmm2, qword ptr [rax]
	mov rdx, qword ptr [rbp - 184]
	mov rsi, qword ptr [rbp - 176]
	sub rsi, rdx
	shr rsi, 3
	movss xmm3, dword ptr [rip + int_16c700]
.L49aec:
	movsxd rdi, dword ptr [rax + 24]
	xorps xmm4, xmm4
	test rdi, rdi
	je .L49b06
	cmp edi, esi
	jg .L49b06
	movss xmm4, dword ptr [rdx + 8*rdi - 8]
	mulss xmm4, xmm3
.L49b06:
	movsd xmm0, qword ptr [rax]
	movsd xmm1, qword ptr [rax + 8]
	movddup xmm5, xmm0
	movddup xmm6, xmm1
	shufps xmm4, xmm4, 0
	subps xmm0, xmm4
	addps xmm5, xmm4
	movaps xmm7, xmm5
	movsd xmm7, xmm0
	subps xmm1, xmm4
	addps xmm4, xmm6
	movaps xmm6, xmm4
	movsd xmm6, xmm1
	blendpd xmm0, xmm2, 2
	movsd xmm5, xmm2
	cmpltps xmm0, xmm5
	blendvps xmm2, xmm7, xmm0
	blendps xmm1, xmm2, 12
	movsd xmm4, xmm2
	cmpltps xmm1, xmm4
	movaps xmm0, xmm1
	blendvps xmm2, xmm6, xmm0
	add rax, 28
	cmp rax, rcx
	jne .L49aec
	movups xmmword ptr [rbp - 136], xmm2
.L49b6e:
	mov rsi, qword ptr [rbx + 8]
	lea rdx, [rbp - 42]
	lea r8, [rbp - 56]
	mov qword ptr [r8], rdx
	lea rcx, [rip + data_186d2c]
	lea rbx, [rbp - 224]
	lea r9, [rbp - 43]
	mov rdi, rbx
	call map_insert_shape_by_id
	mov rbx, qword ptr [rbx]
	mov rdi, qword ptr [rbx + 40]
	test rdi, rdi
	je .L49bac
	mov qword ptr [rbx + 48], rdi
	call operator_delete
.L49bac:
	lea r15, [rbp - 184]
	movaps xmm0, xmmword ptr [r15 - 24]
	movups xmmword ptr [rbx + 40], xmm0
	mov rax, qword ptr [r15 - 8]
	mov qword ptr [rbx + 56], rax
	xorps xmm1, xmm1
	movaps xmmword ptr [r15 - 24], xmm1
	mov qword ptr [r15 - 8], 0
	mov rdi, qword ptr [rbx + 64]
	test rdi, rdi
	je .L49be9
	mov qword ptr [rbx + 72], rdi
	call operator_delete
	xorps xmm1, xmm1
.L49be9:
	lea r12, [rbp - 160]
	movups xmm0, xmmword ptr [r12 - 24]
	movups xmmword ptr [rbx + 64], xmm0
	mov rax, qword ptr [r12 - 8]
	mov qword ptr [rbx + 80], rax
	movups xmmword ptr [r15], xmm1
	mov qword ptr [r15 + 16], 0
	mov rdi, qword ptr [rbx + 88]
	test rdi, rdi
	je .L49c21
	mov qword ptr [rbx + 96], rdi
	call operator_delete
.L49c21:
	movaps xmm0, xmmword ptr [rbp - 160]
	movups xmmword ptr [rbx + 88], xmm0
	mov rax, qword ptr [rbp - 144]
	mov qword ptr [rbx + 104], rax
	xorps xmm0, xmm0
	movaps xmmword ptr [r12], xmm0
	mov qword ptr [r12 + 16], 0
	movups xmm0, xmmword ptr [rbp - 136]
	movups xmmword ptr [rbx + 112], xmm0
	jmp .L49c73
.L49c55:
	mov rax, qword ptr [rbx]
	mov byte ptr [rax], 1
	mov rdi, qword ptr [rbp - 160]
	test rdi, rdi
	je .L49c73
	mov qword ptr [rbp - 152], rdi
	call operator_delete
.L49c73:
	mov rdi, qword ptr [rbp - 184]
	test rdi, rdi
	je .L49c8b
	mov qword ptr [rbp - 176], rdi
	call operator_delete
.L49c8b:
	mov rdi, qword ptr [rbp - 208]
	test rdi, rdi
	je .L49ca3
	mov qword ptr [rbp - 200], rdi
.L49c9e:
	call operator_delete
.L49ca3:
	test r14b, r14b
	jne .L49d37
	xor eax, eax
	jmp .L49d39
.L49cb3:
	cmp esi, 39
	jne .L49d4b
	cmp rcx, 4
	jb .L49d4b
	lea rdi, [rbp - 208]
	mov rsi, r15
	mov rdx, rcx
	call parse_swf_sprite
	mov rsi, qword ptr [rbx + 8]
	add rsi, 24
	movzx eax, word ptr [r15]
	lea rdx, [rbp - 56]
	mov word ptr [rdx], ax
	lea r8, [rbp - 224]
	mov qword ptr [r8], rdx
	lea rcx, [rip + data_186d2c]
	lea rbx, [rbp - 96]
	lea r9, [rbp - 42]
	mov rdi, rbx
	call map_insert_font_by_id
	mov rbx, qword ptr [rbx]
	mov rdi, qword ptr [rbx + 40]
	test rdi, rdi
	je .L49d21
	mov qword ptr [rbx + 48], rdi
	call operator_delete
.L49d21:
	movaps xmm0, xmmword ptr [rbp - 208]
	movups xmmword ptr [rbx + 40], xmm0
	mov rax, qword ptr [rbp - 192]
	mov qword ptr [rbx + 56], rax
.L49d37:
	mov al, 1
.L49d39:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L49d4b:
	cmp esi, 56
	jne .L49ea6
	cmp rcx, 2
	jb .L49ea6
	lea rdi, [rbp - 208]
	mov qword ptr [rdi], r15
	mov qword ptr [rdi + 8], rcx
	mov qword ptr [rdi + 16], 0
	mov byte ptr [rdi + 24], 1
	call read_swf_u16
	test ax, ax
	je .L49d37
	cmp byte ptr [rbp - 184], 0
	je .L49d37
	movzx r14d, ax
	xor r12d, r12d
	lea r15, [rbp - 96]
.L49d96:
	lea rdi, [rbp - 208]
	call read_swf_u16
	mov r13d, eax
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 80], 0
.L49db4:
	cmp byte ptr [rbp - 184], 0
	je .L49e43
	mov rax, qword ptr [rbp - 192]
	add rax, 7
	and rax, -8
	mov qword ptr [rbp - 192], rax
	mov rcx, qword ptr [rbp - 208]
	mov rdx, qword ptr [rbp - 200]
	xor esi, esi
	xor edi, edi
.L49de9:
	mov r8, rax
	shr r8, 3
	cmp r8, rdx
	jae .L49e3c
	mov r9d, edi
	add r9b, dil
	mov edi, esi
	xor dil, 7
	movzx r8d, byte ptr [rcx + r8]
	movzx edi, dil
	bt r8d, edi
	setb dil
	or dil, r9b
	inc esi
	inc rax
	mov qword ptr [rbp - 192], rax
	cmp esi, 8
	jne .L49de9
	test dil, dil
	je .L49e43
	movsx esi, dil
	mov rdi, r15
	call string_push_back
	jmp .L49db4
.L49e3c:
	mov byte ptr [rbp - 184], 0
.L49e43:
	mov rsi, qword ptr [rbx + 8]
	add rsi, 48
	mov qword ptr [rbp - 56], r15
	lea rdi, [rbp - 224]
	mov rdx, r15
	lea rcx, [rip + data_186d2c]
	lea r8, [rbp - 56]
	lea r9, [rbp - 42]
	call map_insert_name
	mov rax, qword ptr [rbp - 224]
	mov word ptr [rax + 56], r13w
	test byte ptr [rbp - 96], 1
	je .L49e88
	mov rdi, qword ptr [rbp - 80]
	call operator_delete
.L49e88:
	inc r12d
	cmp r12d, r14d
	jae .L49d37
	cmp byte ptr [rbp - 184], 0
	jne .L49d96
	jmp .L49d37
.L49ea6:
	cmp esi, 75
	jne .L49d37
	xorps xmm0, xmm0
	lea rdx, [rbp - 208]
	movaps xmmword ptr [rdx + 16], xmm0
	movaps xmmword ptr [rdx], xmm0
	mov dword ptr [rdx + 32], 0
	movups xmmword ptr [rdx + 40], xmm0
	movups xmmword ptr [rdx + 56], xmm0
	movups xmmword ptr [rdx + 72], xmm0
	movups xmmword ptr [rdx + 88], xmm0
	mov qword ptr [rdx + 104], 0
	mov rdi, r15
	mov rsi, rcx
	call parse_swf_font
	mov r14d, eax
	test al, al
	je .L49f07
	mov rdi, qword ptr [rbx + 8]
	add rdi, 72
	lea rsi, [rbp - 208]
	call vector_push_back_font
	jmp .L49f0d
.L49f07:
	mov rax, qword ptr [rbx]
	mov byte ptr [rax], 1
.L49f0d:
	mov rdi, qword ptr [rbp - 120]
	test rdi, rdi
	je .L49f1f
	mov qword ptr [rbp - 112], rdi
	call operator_delete
.L49f1f:
	lea rbx, [rbp - 168]
	mov rdi, qword ptr [rbx + 24]
	test rdi, rdi
	je .L49f3b
	mov qword ptr [rbp - 136], rdi
	call operator_delete
.L49f3b:
	lea rdi, [rbp - 96]
	mov qword ptr [rdi], rbx
	call destroy_face_list
	test byte ptr [rbp - 208], 1
	je .L49ca3
	mov rdi, qword ptr [rbp - 192]
	jmp .L49c9e
	.size parse_movie_tag, . - parse_movie_tag
.endif

// Aligns the bit reader and reads a 16-bit value.
.ifndef FROM_C_read_swf_u16
	.section .text.read_swf_u16,"ax",@progbits
	.globl read_swf_u16
	.type read_swf_u16,@function
read_swf_u16:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rax, qword ptr [rdi + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [rdi + 16], rax
	mov esi, 8
	call inside_47920
	movzx r14d, al
	mov rax, qword ptr [rbx + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [rbx + 16], rax
	mov rdi, rbx
	mov esi, 8
	call inside_47920
	shl eax, 8
	or eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_swf_u16, . - read_swf_u16
.endif

// Reads a shape's fill and line style arrays including gradients.
.ifndef FROM_C_parse_swf_fill_styles
	.section .text.parse_swf_fill_styles,"ax",@progbits
	.globl parse_swf_fill_styles
	.type parse_swf_fill_styles,@function
parse_swf_fill_styles:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov r13, rdx
	mov ebx, esi
	mov r15, rdi
	mov rax, qword ptr [rdi + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [rdi + 16], rax
	mov esi, 8
	call inside_47920
	movzx r12d, al
	mov dword ptr [rbp - 60], ebx
	cmp ebx, 2
	jl .L4a004
	cmp r12d, 255
	jne .L4a004
	mov rdi, r15
	call read_swf_u16
	movzx r12d, ax
.L4a004:
	movabs rax, 9223372036854775804
	mov qword ptr [rbp - 120], rax
	test r12d, r12d
	mov qword ptr [rbp - 128], r13
	je .L4a544
	lea rax, [r13 + 16]
	mov qword ptr [rbp - 72], rax
	xor eax, eax
	mov dword ptr [rbp - 56], r12d
.L4a02d:
	cmp byte ptr [r15 + 24], 0
	je .L4a544
	mov qword ptr [rbp - 48], rax
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	mov ebx, eax
	test bl, bl
	je .L4a22d
	cmp bl, 19
	ja .L4a3ba
	movzx eax, bl
	mov ecx, 851968
	bt ecx, eax
	jae .L4a3ba
	lea rdi, [rbp - 160]
	mov rsi, r15
	call read_swf_matrix
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	mov r14d, eax
	pxor xmm0, xmm0
	movdqa xmmword ptr [rbp - 160], xmm0
	and r14d, 15
	je .L4a1d4
	mov dword ptr [rbp - 84], ebx
	movaps xmm0, xmmword ptr [rbp - 160]
	mov dword ptr [rbp - 80], r14d
	mov r13d, r14d
.L4a0d3:
	movaps xmmword ptr [rbp - 112], xmm0
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	mov r14d, eax
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	mov ebx, eax
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	mov r12d, eax
	mov eax, 255
	cmp dword ptr [rbp - 60], 3
	jl .L4a17e
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	movzx eax, al
.L4a17e:
	shl r12d, 8
	movzx ecx, r12w
	movzx edx, bl
	shl edx, 16
	shl r14d, 24
	or r14d, edx
	or r14d, ecx
	or r14d, eax
	movd xmm0, r14d
	pshufb xmm0, xmmword ptr [rip + fonts_block_16b700]
	movdqa xmm1, xmmword ptr [rbp - 112]
	paddd xmm1, xmm0
	movdqa xmm0, xmm1
	dec r13d
	jne .L4a0d3
	movdqa xmmword ptr [rbp - 160], xmm0
	mov r13, qword ptr [rbp - 128]
	mov r12d, dword ptr [rbp - 56]
	mov r14d, dword ptr [rbp - 80]
	mov ebx, dword ptr [rbp - 84]
.L4a1d4:
	cmp bl, 19
	jne .L4a1e1
	mov rdi, r15
	call read_swf_u16
.L4a1e1:
	xor ebx, ebx
	test r14d, r14d
	je .L4a210
	mov ecx, 24
	mov rsi, -1
.L4a1f4:
	mov eax, dword ptr [rbp + 4*rsi - 156]
	xor edx, edx
	div r14d
	shl eax, cl
	or ebx, eax
	add ecx, -8
	inc rsi
	cmp rsi, 3
	jb .L4a1f4
.L4a210:
	mov r14, qword ptr [r13 + 8]
	mov rax, qword ptr [r13 + 16]
	cmp r14, rax
	jae .L4a2ef
	mov dword ptr [r14], ebx
	add r14, 4
	jmp .L4a443
.L4a22d:
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	mov r14d, eax
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	mov ebx, eax
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	mov r12d, eax
	mov eax, 255
	cmp dword ptr [rbp - 60], 3
	jl .L4a2b7
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	movzx eax, al
.L4a2b7:
	shl r14d, 24
	movzx ecx, bl
	shl ecx, 16
	or ecx, r14d
	shl r12d, 8
	movzx r12d, r12w
	or r12d, ecx
	or r12d, eax
	mov rbx, qword ptr [r13 + 8]
	mov rax, qword ptr [r13 + 16]
	cmp rbx, rax
	jae .L4a355
	mov dword ptr [rbx], r12d
	add rbx, 4
	mov r12d, dword ptr [rbp - 56]
	jmp .L4a4a7
.L4a2ef:
	mov rdi, qword ptr [r13]
	mov r12, r14
	sub r12, rdi
	sar r12, 2
	lea rcx, [r12 + 1]
	movabs rdx, 4611686018427387903
	cmp rcx, rdx
	ja .L4a768
	sub rax, rdi
	mov rsi, rax
	sar rsi
	cmp rsi, rcx
	cmovbe rsi, rcx
	movabs rcx, 9223372036854775804
	cmp rax, rcx
	cmovae rsi, rdx
	test rsi, rsi
	je .L4a3fd
	mov rdi, qword ptr [rbp - 72]
	call allocate_u32_array
	mov rdi, qword ptr [r13]
	mov r14, qword ptr [r13 + 8]
	jmp .L4a401
.L4a355:
	mov rdi, qword ptr [r13]
	mov r14, rbx
	sub r14, rdi
	sar r14, 2
	lea rcx, [r14 + 1]
	movabs rdx, 4611686018427387903
	cmp rcx, rdx
	ja .L4a768
	sub rax, rdi
	mov rsi, rax
	sar rsi
	cmp rsi, rcx
	cmovbe rsi, rcx
	movabs rcx, 9223372036854775804
	cmp rax, rcx
	cmovae rsi, rdx
	test rsi, rsi
	je .L4a458
	mov rdi, qword ptr [rbp - 72]
	call allocate_u32_array
	mov rdi, qword ptr [r13]
	mov rbx, qword ptr [r13 + 8]
	jmp .L4a45c
.L4a3ba:
	and bl, -4
	cmp bl, 64
	jne .L4a44d
	mov rdi, r15
	call read_swf_u16
	lea rdi, [rbp - 160]
	mov rsi, r15
	call read_swf_matrix
	mov rbx, qword ptr [r13 + 8]
	mov rax, qword ptr [r13 + 16]
	cmp rbx, rax
	jae .L4a4bf
	mov dword ptr [rbx], 0
	add rbx, 4
	jmp .L4a4a7
.L4a3fd:
	xor eax, eax
	xor edx, edx
.L4a401:
	lea rcx, [rax + 4*r12]
	mov dword ptr [rcx], ebx
.L4a407:
	cmp r14, rdi
	je .L4a41d
	mov esi, dword ptr [r14 - 4]
	add r14, -4
	mov dword ptr [rcx - 4], esi
	add rcx, -4
	jmp .L4a407
.L4a41d:
	lea rdx, [rax + 4*rdx]
	lea r14, [rax + 4*r12]
	add r14, 4
	mov qword ptr [r13], rcx
	mov qword ptr [r13 + 8], r14
	mov qword ptr [r13 + 16], rdx
	test rdi, rdi
	je .L4a43f
	call operator_delete
.L4a43f:
	mov r12d, dword ptr [rbp - 56]
.L4a443:
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r13 + 8], r14
	jmp .L4a4af
.L4a44d:
	mov byte ptr [r15 + 24], 0
	mov rax, qword ptr [rbp - 48]
	jmp .L4a4af
.L4a458:
	xor eax, eax
	xor edx, edx
.L4a45c:
	lea rcx, [rax + 4*r14]
	mov dword ptr [rcx], r12d
	cmp rbx, rdi
	je .L4a481
	mov r12d, dword ptr [rbp - 56]
.L4a46c:
	mov esi, dword ptr [rbx - 4]
	add rbx, -4
	mov dword ptr [rcx - 4], esi
	add rcx, -4
	cmp rbx, rdi
	jne .L4a46c
	jmp .L4a485
.L4a481:
	mov r12d, dword ptr [rbp - 56]
.L4a485:
	lea rdx, [rax + 4*rdx]
	lea rbx, [rax + 4*r14]
	add rbx, 4
	mov qword ptr [r13], rcx
	mov qword ptr [r13 + 8], rbx
	mov qword ptr [r13 + 16], rdx
	test rdi, rdi
	je .L4a4a7
	call operator_delete
.L4a4a7:
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r13 + 8], rbx
.L4a4af:
	inc eax
	cmp eax, r12d
	jne .L4a02d
	jmp .L4a544
.L4a4bf:
	mov rdi, qword ptr [r13]
	mov r14, rbx
	sub r14, rdi
	sar r14, 2
	lea rcx, [r14 + 1]
	movabs rdx, 4611686018427387903
	cmp rcx, rdx
	ja .L4a768
	sub rax, rdi
	mov rsi, rax
	sar rsi
	cmp rsi, rcx
	cmovbe rsi, rcx
	movabs rcx, 9223372036854775804
	cmp rax, rcx
	cmovae rsi, rdx
	test rsi, rsi
	je .L4a51d
	mov rdi, qword ptr [rbp - 72]
	call allocate_u32_array
	mov rdi, qword ptr [r13]
	mov rbx, qword ptr [r13 + 8]
	jmp .L4a521
.L4a51d:
	xor eax, eax
	xor edx, edx
.L4a521:
	lea rcx, [rax + 4*r14]
	mov dword ptr [rcx], 0
.L4a52b:
	cmp rbx, rdi
	je .L4a485
	mov esi, dword ptr [rbx - 4]
	add rbx, -4
	mov dword ptr [rcx - 4], esi
	add rcx, -4
	jmp .L4a52b
.L4a544:
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	mov ecx, 255
	and eax, ecx
	cmp eax, ecx
	jne .L4a577
	mov rdi, r15
	call read_swf_u16
	movzx eax, ax
.L4a577:
	test eax, eax
	je .L4a750
	cmp byte ptr [r15 + 24], 0
	je .L4a750
	lea rcx, [r13 + 24]
	mov qword ptr [rbp - 56], rcx
	lea rcx, [r13 + 40]
	mov qword ptr [rbp - 80], rcx
	xor r14d, r14d
	add qword ptr [rbp - 120], -4
	mov dword ptr [rbp - 48], eax
.L4a5a5:
	mov rdi, r15
	call read_swf_u16
	mov word ptr [rbp - 112], ax
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	mov r13d, eax
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	mov ebx, eax
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	mov r12d, eax
	mov eax, 255
	cmp dword ptr [rbp - 60], 3
	jl .L4a63b
	mov rax, qword ptr [r15 + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov rdi, r15
	mov esi, 8
	call inside_47920
	movzx eax, al
.L4a63b:
	movzx ecx, word ptr [rbp - 112]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ecx
	shl r13d, 24
	movzx ecx, bl
	shl ecx, 16
	or ecx, r13d
	shl r12d, 8
	movzx r12d, r12w
	or r12d, ecx
	or r12d, eax
	mov r13, qword ptr [rbp - 128]
	mov rbx, qword ptr [r13 + 32]
	mov rax, qword ptr [r13 + 40]
	cmp rbx, rax
	movabs rdi, 2305843009213693951
	jae .L4a68d
	movss dword ptr [rbx], xmm0
	mov dword ptr [rbx + 4], r12d
	add rbx, 8
	jmp .L4a736
.L4a68d:
	mov rcx, qword ptr [rbp - 56]
	mov rcx, qword ptr [rcx]
	sub rbx, rcx
	sar rbx, 3
	lea rdx, [rbx + 1]
	cmp rdx, rdi
	ja .L4a75f
	sub rax, rcx
	mov rsi, rax
	sar rsi, 2
	cmp rsi, rdx
	cmovbe rsi, rdx
	cmp rax, qword ptr [rbp - 120]
	cmovae rsi, rdi
	test rsi, rsi
	je .L4a6db
	mov rdi, qword ptr [rbp - 80]
	movss dword ptr [rbp - 112], xmm0
	call allocate_u64_array
	movss xmm0, dword ptr [rbp - 112]
	jmp .L4a6df
.L4a6db:
	xor eax, eax
	xor edx, edx
.L4a6df:
	lea rcx, [rax + 8*rbx]
	movss dword ptr [rcx], xmm0
	mov dword ptr [rcx + 4], r12d
	mov rsi, qword ptr [r13 + 24]
	mov rdi, qword ptr [r13 + 32]
	cmp rdi, rsi
	je .L4a714
.L4a6f8:
	mov r8, qword ptr [rdi - 8]
	add rdi, -8
	mov qword ptr [rcx - 8], r8
	add rcx, -8
	cmp rdi, rsi
	jne .L4a6f8
	mov rsi, qword ptr [rbp - 56]
	mov rdi, qword ptr [rsi]
.L4a714:
	lea rdx, [rax + 8*rdx]
	lea rbx, [rax + 8*rbx]
	add rbx, 8
	mov qword ptr [r13 + 24], rcx
	mov qword ptr [r13 + 32], rbx
	mov qword ptr [r13 + 40], rdx
	test rdi, rdi
	je .L4a736
	call operator_delete
.L4a736:
	mov qword ptr [r13 + 32], rbx
	inc r14d
	mov eax, dword ptr [rbp - 48]
	cmp r14d, eax
	jae .L4a750
	cmp byte ptr [r15 + 24], 0
	jne .L4a5a5
.L4a750:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4a75f:
	mov rdi, qword ptr [rbp - 56]
	call throw_vector_length_error_u64
.L4a768:
	mov rdi, r13
	call throw_vector_length_error_u32
	.size parse_swf_fill_styles, . - parse_swf_fill_styles
.endif

// Walks a sprite's inner tags and stores the placed characters.
.ifndef FROM_C_parse_swf_sprite
	.section .text.parse_swf_sprite,"ax",@progbits
	.globl parse_swf_sprite
	.type parse_swf_sprite,@function
parse_swf_sprite:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdi
	lea rcx, [rbp - 64]
	xorps xmm0, xmm0
	movups xmmword ptr [rcx], xmm0
	mov qword ptr [rcx - 8], rcx
	cmp rdx, 3
	ja .L4a7a8
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], 0
	jmp .L4a98b
.L4a7a8:
	mov rax, rdx
	lea r14, [rbp - 72]
	mov edx, 4
	mov rdi, rsi
	mov rsi, rax
	mov rcx, r14
	call walk_sprite_tags
	lea rdx, [rbp - 64]
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], 0
	mov r12, qword ptr [r14]
	cmp r12, rdx
	je .L4a98b
	movabs r8, 307445734561825860
	lea r9, [rbx + 16]
	xor r13d, r13d
	movabs r10, -1229782938247303441
	mov qword ptr [rbp - 48], r9
.L4a7ff:
	cmp word ptr [r12 + 32], 0
	je .L4a95b
	lea r15, [r12 + 32]
	mov rax, qword ptr [r9]
	cmp r13, rax
	jae .L4a849
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 16]
	movups xmm2, xmmword ptr [r15 + 32]
	movups xmm3, xmmword ptr [r15 + 44]
	movups xmmword ptr [r13 + 44], xmm3
	movups xmmword ptr [r13 + 32], xmm2
	movups xmmword ptr [r13 + 16], xmm1
	movups xmmword ptr [r13], xmm0
	add r13, 60
	jmp .L4a957
.L4a849:
	mov rdi, qword ptr [rbx]
	mov r14, r13
	sub r14, rdi
	sar r14, 2
	imul r14, r10
	lea rsi, [r14 + 1]
	cmp rsi, r8
	ja .L4a9aa
	sub rax, rdi
	sar rax, 2
	imul rax, r10
	lea rcx, [rax + rax]
	cmp rcx, rsi
	cmova rsi, rcx
	movabs rcx, 153722867280912930
	cmp rax, rcx
	cmovae rsi, r8
	test rsi, rsi
	je .L4a8a4
	mov rdi, r9
	call allocate_array_60b
	mov rdi, qword ptr [rbx]
	mov r13, qword ptr [rbx + 8]
	jmp .L4a8a8
.L4a8a4:
	xor eax, eax
	xor edx, edx
.L4a8a8:
	imul rcx, r14, 60
	lea rsi, [rax + rcx]
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 16]
	movups xmm2, xmmword ptr [r15 + 32]
	movups xmm3, xmmword ptr [r15 + 44]
	movups xmmword ptr [rax + rcx + 44], xmm3
	movups xmmword ptr [rax + rcx + 32], xmm2
	movups xmmword ptr [rax + rcx + 16], xmm1
	movups xmmword ptr [rax + rcx], xmm0
	cmp r13, rdi
	je .L4a914
.L4a8db:
	movups xmm0, xmmword ptr [r13 - 60]
	movups xmm1, xmmword ptr [r13 - 44]
	movups xmm2, xmmword ptr [r13 - 28]
	movups xmm3, xmmword ptr [r13 - 16]
	lea r9, [r13 - 60]
	lea r8, [rsi - 60]
	movups xmmword ptr [rsi - 16], xmm3
	movups xmmword ptr [rsi - 28], xmm2
	movups xmmword ptr [rsi - 44], xmm1
	movups xmmword ptr [rsi - 60], xmm0
	mov rsi, r8
	mov r13, r9
	cmp r9, rdi
	jne .L4a8db
	jmp .L4a917
.L4a914:
	mov r8, rsi
.L4a917:
	imul rdx, rdx, 60
	add rdx, rax
	lea r13, [rax + rcx]
	add r13, 60
	mov qword ptr [rbx], r8
	mov qword ptr [rbx + 8], r13
	mov qword ptr [rbx + 16], rdx
	test rdi, rdi
	je .L4a93b
	call operator_delete
.L4a93b:
	lea rdx, [rbp - 64]
	movabs r8, 307445734561825860
	mov r9, qword ptr [rbp - 48]
	movabs r10, -1229782938247303441
.L4a957:
	mov qword ptr [rbx + 8], r13
.L4a95b:
	mov rcx, qword ptr [r12 + 8]
	test rcx, rcx
	je .L4a972
.L4a965:
	mov rax, rcx
	mov rcx, qword ptr [rcx]
	test rcx, rcx
	jne .L4a965
	jmp .L4a97f
.L4a972:
	mov rax, qword ptr [r12 + 16]
	cmp qword ptr [rax], r12
	mov r12, rax
	jne .L4a972
.L4a97f:
	mov r12, rax
	cmp rax, rdx
	jne .L4a7ff
.L4a98b:
	lea rdi, [rbp - 72]
	mov rsi, qword ptr [rdi + 8]
	call destroy_tree_if_set
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4a9aa:
	mov rdi, rbx
	call throw_vector_length_error_60b
	.size parse_swf_sprite, . - parse_swf_sprite
.endif

// Reads a movie font definition with its glyph shapes, codes and layout.
.ifndef FROM_C_parse_swf_font
	.section .text.parse_swf_font,"ax",@progbits
	.globl parse_swf_font
	.type parse_swf_font,@function
parse_swf_font:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	mov r15, rdx
	lea r14, [rbp - 88]
	mov qword ptr [rbp - 104], rdi
	mov qword ptr [r14], rdi
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [r14 + 8], rsi
	mov qword ptr [r14 + 16], 0
	mov byte ptr [r14 + 24], 1
	mov rdi, r14
	call read_swf_u16
	mov rdx, qword ptr [r14 + 16]
	add rdx, 7
	and rdx, -8
	mov qword ptr [r14 + 16], rdx
	mov rax, qword ptr [r14]
	mov rcx, qword ptr [r14 + 8]
	xor esi, esi
	xor ebx, ebx
.L4aa0c:
	mov rdi, rdx
	shr rdi, 3
	cmp rdi, rcx
	jae .L4aa46
	movzx edi, byte ptr [rax + rdi]
	mov r8d, esi
	xor r8b, 7
	movzx r8d, r8b
	xor r9d, r9d
	bt edi, r8d
	setb r9b
	lea ebx, [r9 + 2*rbx]
	inc esi
	inc rdx
	mov qword ptr [rbp - 72], rdx
	cmp esi, 8
	jne .L4aa0c
	jmp .L4aa4c
.L4aa46:
	mov byte ptr [rbp - 64], 0
	xor ebx, ebx
.L4aa4c:
	add rdx, 7
	and rdx, -8
	xor edi, edi
	mov qword ptr [rbp - 48], r15
.L4aa5a:
	lea rsi, [rdx + rdi]
	mov r8, rsi
	shr r8, 3
	cmp r8, rcx
	jae .L4aa7a
	inc rdi
	cmp edi, 8
	jne .L4aa5a
	add rdx, rdi
	mov rsi, rdx
	jmp .L4aa7e
.L4aa7a:
	mov byte ptr [rbp - 64], 0
.L4aa7e:
	add rsi, 7
	and rsi, -8
	mov qword ptr [rbp - 72], rsi
	xor edx, edx
	xor r14d, r14d
.L4aa8f:
	mov rdi, rsi
	shr rdi, 3
	cmp rdi, rcx
	jae .L4ab62
	movzx edi, byte ptr [rax + rdi]
	mov r8d, edx
	xor r8b, 7
	movzx r8d, r8b
	xor r9d, r9d
	bt edi, r8d
	setb r9b
	lea r14d, [r9 + 2*r14]
	inc edx
	inc rsi
	mov qword ptr [rbp - 72], rsi
	cmp edx, 8
	jne .L4aa8f
	and r14d, 255
	je .L4ab66
	cmp byte ptr [rbp - 64], 0
	je .L4ab66
	xor r15d, r15d
	mov al, 1
.L4aae7:
	mov rcx, qword ptr [rbp - 72]
	add rcx, 7
	and rcx, -8
	mov qword ptr [rbp - 72], rcx
	mov rdx, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 80]
	xor edi, edi
	xor r8d, r8d
.L4ab04:
	mov r9, rcx
	shr r9, 3
	cmp r9, rsi
	jae .L4ab62
	mov r10d, r8d
	add r10b, r8b
	mov r8d, edi
	xor r8b, 7
	movzx r9d, byte ptr [rdx + r9]
	movzx r8d, r8b
	bt r9d, r8d
	setb r8b
	or r8b, r10b
	inc edi
	inc rcx
	mov qword ptr [rbp - 72], rcx
	cmp edi, 8
	jne .L4ab04
	test r8b, r8b
	je .L4ab54
	movsx esi, r8b
	mov rdi, qword ptr [rbp - 48]
	call string_push_back
	mov al, byte ptr [rbp - 64]
.L4ab54:
	inc r15d
	cmp r15d, r14d
	jae .L4ab66
	test al, al
	jne .L4aae7
	jmp .L4ab66
.L4ab62:
	mov byte ptr [rbp - 64], 0
.L4ab66:
	lea r15, [rbp - 88]
	mov rdi, r15
	call read_swf_u16
	movzx ecx, ax
	mov r14, qword ptr [r15 + 16]
	add r14, 7
	mov rax, r14
	and rax, -8
	mov qword ptr [r15 + 16], rax
	mov qword ptr [rbp - 96], rcx
	lea r12d, [rcx + 1]
	xorps xmm0, xmm0
	lea r13, [rbp - 240]
	movaps xmmword ptr [r13], xmm0
	mov qword ptr [r13 + 16], 0
	mov rdi, r13
	mov rsi, r12
	call vector_allocate_u32
	mov r15, qword ptr [r13 + 8]
	lea rdx, [4*r12]
	mov rdi, r15
	xor esi, esi
	call memset
	lea rax, [r15 + 4*r12]
	mov qword ptr [r13 + 8], rax
	lea rax, [rbp - 88]
	cmp byte ptr [rax + 24], 0
	je .L4b22a
	shr r14, 3
	mov qword ptr [rbp - 120], r14
	mov r13d, dword ptr [rbp - 96]
	xor r14d, r14d
	lea r15, [rbp - 88]
.L4abf1:
	mov rdi, r15
	call read_swf_u16
	movzx r12d, ax
	test bl, 8
	je .L4ac10
	mov rdi, r15
	call read_swf_u16
	shl eax, 16
	or r12d, eax
.L4ac10:
	mov rax, qword ptr [rbp - 240]
	mov dword ptr [rax + 4*r14], r12d
	mov al, byte ptr [rbp - 64]
	cmp r14, r13
	jae .L4ac2a
	inc r14
	test al, al
	jne .L4abf1
.L4ac2a:
	test al, al
	je .L4b22a
	mov qword ptr [rbp - 112], r13
	mov r14, qword ptr [rbp - 96]
	test r14d, r14d
	je .L4ae6d
	mov rax, qword ptr [rbp - 48]
	add rax, 40
	mov qword ptr [rbp - 248], rax
	xor r13d, r13d
	lea r15, [rbp - 208]
.L4ac5c:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	movaps xmmword ptr [rbp - 160], xmm0
	movaps xmmword ptr [rbp - 176], xmm0
	movaps xmmword ptr [rbp - 192], xmm0
	movaps xmmword ptr [rbp - 208], xmm0
	mov qword ptr [rbp - 128], 0
	mov esi, 1
	lea rdi, [rbp - 192]
	call allocate_u32_array
	mov r12, rax
	mov rdi, qword ptr [rbp - 208]
	mov rcx, qword ptr [rbp - 200]
	mov dword ptr [rax], 4294967295
.L4acb2:
	cmp rcx, rdi
	je .L4acc7
	mov esi, dword ptr [rcx - 4]
	add rcx, -4
	mov dword ptr [rax - 4], esi
	add rax, -4
	jmp .L4acb2
.L4acc7:
	lea rcx, [r12 + 4*rdx]
	add r12, 4
	mov qword ptr [rbp - 208], rax
	mov qword ptr [rbp - 200], r12
	mov qword ptr [rbp - 192], rcx
	test rdi, rdi
	je .L4acee
	call operator_delete
.L4acee:
	mov qword ptr [rbp - 200], r12
	mov rax, qword ptr [rbp - 240]
	mov eax, dword ptr [rax + 4*r13]
	add rax, qword ptr [rbp - 120]
	mov rcx, qword ptr [rbp - 104]
	mov qword ptr [rbp - 280], rcx
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 272], rcx
	shl rax, 3
	mov qword ptr [rbp - 264], rax
	mov byte ptr [rbp - 256], 1
	lea rdi, [rbp - 280]
	mov esi, 1
	xor edx, edx
	mov rcx, r15
	call read_swf_shape
	cmp byte ptr [rbp - 256], 0
	je .L4b1e2
	mov rax, qword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 152]
	cmp rax, rcx
	je .L4ae09
	movddup xmm2, qword ptr [rax]
	mov rdx, qword ptr [rbp - 184]
	mov rsi, qword ptr [rbp - 176]
	sub rsi, rdx
	shr rsi, 3
	movss xmm7, dword ptr [rip + int_16c700]
.L4ad87:
	movsxd rdi, dword ptr [rax + 24]
	xorps xmm3, xmm3
	test rdi, rdi
	je .L4ada1
	cmp edi, esi
	jg .L4ada1
	movss xmm3, dword ptr [rdx + 8*rdi - 8]
	mulss xmm3, xmm7
.L4ada1:
	movsd xmm0, qword ptr [rax]
	movsd xmm1, qword ptr [rax + 8]
	movddup xmm4, xmm0
	movddup xmm5, xmm1
	shufps xmm3, xmm3, 0
	subps xmm0, xmm3
	addps xmm4, xmm3
	movaps xmm6, xmm4
	movsd xmm6, xmm0
	subps xmm1, xmm3
	addps xmm3, xmm5
	movaps xmm5, xmm3
	movsd xmm5, xmm1
	blendpd xmm0, xmm2, 2
	movsd xmm4, xmm2
	cmpltps xmm0, xmm4
	blendvps xmm2, xmm6, xmm0
	blendps xmm1, xmm2, 12
	movsd xmm3, xmm2
	cmpltps xmm1, xmm3
	movaps xmm0, xmm1
	blendvps xmm2, xmm5, xmm0
	add rax, 28
	cmp rax, rcx
	jne .L4ad87
	movups xmmword ptr [rbp - 136], xmm2
.L4ae09:
	mov rdi, qword ptr [rbp - 248]
	mov rsi, r15
	call vector_push_back_glyph_font
	mov rdi, qword ptr [rbp - 160]
	test rdi, rdi
	je .L4ae30
	mov qword ptr [rbp - 152], rdi
	call operator_delete
.L4ae30:
	mov rdi, qword ptr [rbp - 184]
	test rdi, rdi
	je .L4ae48
	mov qword ptr [rbp - 176], rdi
	call operator_delete
.L4ae48:
	mov rdi, qword ptr [rbp - 208]
	test rdi, rdi
	je .L4ae60
	mov qword ptr [rbp - 200], rdi
	call operator_delete
.L4ae60:
	inc r13
	cmp r13, qword ptr [rbp - 112]
	jne .L4ac5c
.L4ae6d:
	mov rax, qword ptr [rbp - 240]
	mov rcx, qword ptr [rbp - 112]
	mov eax, dword ptr [rax + 4*rcx]
	mov rcx, qword ptr [rbp - 120]
	add rcx, rax
	shl rcx, 3
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rbp - 88], rax
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 72], rcx
	mov byte ptr [rbp - 64], 1
	test r14d, r14d
	mov r15, qword ptr [rbp - 48]
	je .L4b034
	movabs r11, 4611686018427387903
	lea rax, [r15 + 64]
	mov qword ptr [rbp - 56], rax
	lea rax, [r15 + 80]
	mov qword ptr [rbp - 104], rax
	xor r12d, r12d
.L4aec8:
	test bl, 4
	jne .L4af24
	mov rax, qword ptr [rbp - 72]
	add rax, 7
	and rax, -8
	mov qword ptr [rbp - 72], rax
	mov rdx, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 80]
	xor edi, edi
	xor ecx, ecx
.L4aee9:
	mov r8, rax
	shr r8, 3
	cmp r8, rsi
	jae .L4af3d
	movzx r8d, byte ptr [rdx + r8]
	mov r9d, edi
	xor r9b, 7
	movzx r9d, r9b
	xor r10d, r10d
	bt r8d, r9d
	setb r10b
	lea ecx, [r10 + 2*rcx]
	inc edi
	inc rax
	mov qword ptr [rbp - 72], rax
	cmp edi, 8
	jne .L4aee9
	jmp .L4af43
.L4af24:
	lea rdi, [rbp - 88]
	call read_swf_u16
	movabs r11, 4611686018427387903
	movzx r14d, ax
	jmp .L4af47
.L4af3d:
	mov byte ptr [rbp - 64], 0
	xor ecx, ecx
.L4af43:
	movzx r14d, cl
.L4af47:
	mov r13, qword ptr [r15 + 72]
	mov rax, qword ptr [r15 + 80]
	cmp r13, rax
	jae .L4af65
	mov dword ptr [r13], r14d
	add r13, 4
	mov r14, qword ptr [rbp - 96]
	jmp .L4b01e
.L4af65:
	mov rcx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rcx]
	mov r15, r13
	sub r15, rdi
	sar r15, 2
	lea rcx, [r15 + 1]
	cmp rcx, r11
	ja .L4b258
	sub rax, rdi
	mov rsi, rax
	sar rsi
	cmp rsi, rcx
	cmovbe rsi, rcx
	movabs rcx, 9223372036854775804
	cmp rax, rcx
	cmovae rsi, r11
	test rsi, rsi
	je .L4afc0
	mov rdi, qword ptr [rbp - 104]
	call allocate_u32_array
	mov rcx, qword ptr [rbp - 48]
	mov rdi, qword ptr [rcx + 64]
	mov r13, qword ptr [rcx + 72]
	jmp .L4afc4
.L4afc0:
	xor eax, eax
	xor edx, edx
.L4afc4:
	lea rcx, [rax + 4*r15]
	mov dword ptr [rcx], r14d
	cmp r13, rdi
	je .L4afea
	mov r14, qword ptr [rbp - 96]
.L4afd4:
	mov esi, dword ptr [r13 - 4]
	add r13, -4
	mov dword ptr [rcx - 4], esi
	add rcx, -4
	cmp r13, rdi
	jne .L4afd4
	jmp .L4afee
.L4afea:
	mov r14, qword ptr [rbp - 96]
.L4afee:
	lea rdx, [rax + 4*rdx]
	lea r13, [rax + 4*r15]
	add r13, 4
	mov r15, qword ptr [rbp - 48]
	mov qword ptr [r15 + 64], rcx
	mov qword ptr [r15 + 72], r13
	mov qword ptr [r15 + 80], rdx
	test rdi, rdi
	je .L4b014
	call operator_delete
.L4b014:
	movabs r11, 4611686018427387903
.L4b01e:
	mov qword ptr [r15 + 72], r13
	inc r12d
	cmp r12d, r14d
	jae .L4b034
	cmp byte ptr [rbp - 64], 0
	jne .L4aec8
.L4b034:
	test bl, bl
	js .L4b061
.L4b038:
	add r15, 88
	lea rdx, [rbp - 208]
	mov dword ptr [rdx], 0
	mov rdi, r15
	mov rsi, qword ptr [rbp - 112]
	call vector_resize_u32
	cmp byte ptr [rbp - 64], 0
	setne bl
	jmp .L4b22c
.L4b061:
	lea r15, [rbp - 88]
	mov rdi, r15
	call read_swf_u16
	movzx eax, ax
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	mov rax, qword ptr [rbp - 48]
	movss dword ptr [rax + 24], xmm0
	mov rdi, r15
	call read_swf_u16
	movzx eax, ax
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	mov rax, qword ptr [rbp - 48]
	movss dword ptr [rax + 28], xmm0
	mov rdi, r15
	mov r15, qword ptr [rbp - 48]
	call read_swf_u16
	cwde
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movss dword ptr [r15 + 32], xmm0
	test r14d, r14d
	je .L4b038
	cmp byte ptr [rbp - 64], 0
	je .L4b038
	movabs r13, 4611686018427387903
	lea rax, [r15 + 88]
	mov qword ptr [rbp - 56], rax
	lea rax, [r15 + 104]
	mov qword ptr [rbp - 104], rax
	xor r12d, r12d
.L4b0e5:
	lea rdi, [rbp - 88]
	call read_swf_u16
	cwde
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	mov rbx, qword ptr [r15 + 96]
	mov rax, qword ptr [r15 + 104]
	cmp rbx, rax
	jae .L4b110
	movss dword ptr [rbx], xmm0
	add rbx, 4
	jmp .L4b1c3
.L4b110:
	mov rcx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rcx]
	mov r15, rbx
	sub r15, rdi
	sar r15, 2
	lea rcx, [r15 + 1]
	cmp rcx, r13
	ja .L4b261
	mov rdx, r13
	sub rax, rdi
	mov rsi, rax
	sar rsi
	cmp rsi, rcx
	cmovbe rsi, rcx
	movabs rcx, 9223372036854775804
	cmp rax, rcx
	cmovae rsi, r13
	test rsi, rsi
	je .L4b178
	mov rdi, qword ptr [rbp - 104]
	movss dword ptr [rbp - 96], xmm0
	call vector_append_zero_u32
	movss xmm0, dword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 48]
	mov rdi, qword ptr [rcx + 88]
	mov rbx, qword ptr [rcx + 96]
	jmp .L4b17c
.L4b178:
	xor eax, eax
	xor edx, edx
.L4b17c:
	lea rcx, [rax + 4*r15]
	movss dword ptr [rcx], xmm0
.L4b184:
	cmp rbx, rdi
	je .L4b19d
	movss xmm0, dword ptr [rbx - 4]
	add rbx, -4
	movss dword ptr [rcx - 4], xmm0
	add rcx, -4
	jmp .L4b184
.L4b19d:
	lea rdx, [rax + 4*rdx]
	lea rbx, [rax + 4*r15]
	add rbx, 4
	mov r15, qword ptr [rbp - 48]
	mov qword ptr [r15 + 88], rcx
	mov qword ptr [r15 + 96], rbx
	mov qword ptr [r15 + 104], rdx
	test rdi, rdi
	je .L4b1c3
	call operator_delete
.L4b1c3:
	mov qword ptr [r15 + 96], rbx
	inc r12d
	cmp r12d, r14d
	jae .L4b038
	cmp byte ptr [rbp - 64], 0
	jne .L4b0e5
	jmp .L4b038
.L4b1e2:
	mov rdi, qword ptr [rbp - 160]
	test rdi, rdi
	je .L4b1fa
	mov qword ptr [rbp - 152], rdi
	call operator_delete
.L4b1fa:
	mov rdi, qword ptr [rbp - 184]
	test rdi, rdi
	je .L4b212
	mov qword ptr [rbp - 176], rdi
	call operator_delete
.L4b212:
	mov rdi, qword ptr [rbp - 208]
	test rdi, rdi
	je .L4b22a
	mov qword ptr [rbp - 200], rdi
	call operator_delete
.L4b22a:
	xor ebx, ebx
.L4b22c:
	mov rdi, qword ptr [rbp - 240]
	test rdi, rdi
	je .L4b244
	mov qword ptr [rbp - 232], rdi
	call operator_delete
.L4b244:
	mov eax, ebx
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4b258:
	mov rdi, qword ptr [rbp - 56]
	call throw_vector_length_error_u32
.L4b261:
	mov rdi, qword ptr [rbp - 56]
	call throw_vector_length_error_int
	.size parse_swf_font, . - parse_swf_font
.endif

// Appends a 112-byte font record to a list, growing it.
.ifndef FROM_C_vector_push_back_font
	.section .text.vector_push_back_font,"ax",@progbits
	.globl vector_push_back_font
	.type vector_push_back_font,@function
vector_push_back_font:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r8, rsi
	mov rbx, rdi
	mov r14, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi + 16]
	lea r12, [rdi + 16]
	cmp r14, rax
	jae .L4b2a9
	mov rdi, r12
	mov rsi, r14
	mov rdx, r8
	call move_construct_font_record
	add r14, 112
	jmp .L4b36c
.L4b2a9:
	movabs rsi, 164703072086692425
	mov rdx, qword ptr [rbx]
	sub r14, rdx
	sar r14, 4
	movabs rdi, 7905747460161236407
	imul r14, rdi
	lea rcx, [r14 + 1]
	cmp rcx, rsi
	ja .L4b37f
	sub rax, rdx
	sar rax, 4
	imul rax, rdi
	lea rdx, [rax + rax]
	cmp rdx, rcx
	cmova rcx, rdx
	movabs rdx, 82351536043346212
	cmp rax, rdx
	cmovb rsi, rcx
	mov qword ptr [rbp - 48], r12
	test rsi, rsi
	je .L4b31b
	mov rdi, r12
	mov r15, r8
	call allocate_array_112b
	mov r8, r15
	mov r13, rax
	jmp .L4b320
.L4b31b:
	xor r13d, r13d
	xor edx, edx
.L4b320:
	lea r15, [rbp - 80]
	mov qword ptr [r15], r13
	imul r14, r14, 112
	lea rsi, [r14 + r13]
	mov qword ptr [r15 + 8], rsi
	imul rax, rdx, 112
	add rax, r13
	mov qword ptr [r15 + 24], rax
	mov rdi, r12
	mov rdx, r8
	call move_construct_font_record
	lea rax, [r14 + r13]
	add rax, 112
	mov qword ptr [r15 + 16], rax
	mov rdi, rbx
	mov rsi, r15
	call relocate_font_records
	mov r14, qword ptr [rbx + 8]
	mov rdi, r15
	call destroy_split_buffer_fonts
.L4b36c:
	mov qword ptr [rbx + 8], r14
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4b37f:
	mov rdi, rbx
	call throw_vector_length_error_112b
	.size vector_push_back_font, . - vector_push_back_font
.endif

// Reads a bit-packed movie transformation matrix.
.ifndef FROM_C_read_swf_matrix
	.section .text.read_swf_matrix,"ax",@progbits
	.globl read_swf_matrix
	.type read_swf_matrix,@function
read_swf_matrix:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rax, qword ptr [rsi + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [rsi + 16], rax
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movups xmmword ptr [rdi], xmm0
	mov rdi, rsi
	mov esi, 1
	call inside_47920
	test eax, eax
	je .L4b411
	mov rdi, rbx
	mov esi, 5
	call inside_47920
	mov r15d, eax
	mov rdi, rbx
	mov esi, eax
	call read_swf_signed_bits
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	mulss xmm0, dword ptr [rip + int_16c570]
	movss dword ptr [r14], xmm0
	mov rdi, rbx
	mov esi, r15d
	call read_swf_signed_bits
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	mulss xmm0, dword ptr [rip + int_16c570]
	movss dword ptr [r14 + 12], xmm0
.L4b411:
	mov rdi, rbx
	mov esi, 1
	call inside_47920
	test eax, eax
	je .L4b464
	mov rdi, rbx
	mov esi, 5
	call inside_47920
	mov r15d, eax
	mov rdi, rbx
	mov esi, eax
	call read_swf_signed_bits
	mov r12d, eax
	mov rdi, rbx
	mov esi, r15d
	call read_swf_signed_bits
	movd xmm0, r12d
	pinsrd xmm0, eax, 1
	cvtdq2ps xmm0, xmm0
	mulps xmm0, xmmword ptr [rip + fonts_block_16b310]
	movlps qword ptr [r14 + 4], xmm0
.L4b464:
	mov rdi, rbx
	mov esi, 5
	call inside_47920
	mov r15d, eax
	mov rdi, rbx
	mov esi, eax
	call read_swf_signed_bits
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movss dword ptr [r14 + 16], xmm0
	mov rdi, rbx
	mov esi, r15d
	call read_swf_signed_bits
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movss dword ptr [r14 + 20], xmm0
	mov rax, qword ptr [rbx + 16]
	add rax, 7
	and rax, -8
	mov qword ptr [rbx + 16], rax
	mov rax, r14
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size read_swf_matrix, . - read_swf_matrix
.endif

// Reads a number of bits and sign extends them.
.ifndef FROM_C_read_swf_signed_bits
	.section .text.read_swf_signed_bits,"ax",@progbits
	.globl read_swf_signed_bits
	.type read_swf_signed_bits,@function
read_swf_signed_bits:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call inside_47920
	test ebx, ebx
	je .L4b4ef
	lea ecx, [rbx - 1]
	movzx ecx, cl
	bt eax, ecx
	jae .L4b4ef
	mov edx, 4294967295
	mov ecx, ebx
	shl edx, cl
	xor ecx, ecx
	cmp ebx, 32
	cmovl ecx, edx
	or eax, ecx
.L4b4ef:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size read_swf_signed_bits, . - read_swf_signed_bits
.endif

// Finds or inserts a tree map entry keyed by a 16-bit character id.
.ifndef FROM_C_map_insert_shape_by_id
	.section .text.map_insert_shape_by_id,"ax",@progbits
	.globl map_insert_shape_by_id
	.type map_insert_shape_by_id,@function
map_insert_shape_by_id:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	lea rbx, [rsi + 8]
	mov rcx, qword ptr [rsi + 8]
	mov r13, rbx
	mov r15, rbx
	test rcx, rcx
	je .L4b5c5
	movzx eax, word ptr [rdx]
.L4b599:
	mov r15, rcx
	movzx ecx, word ptr [rcx + 32]
	cmp ax, cx
	jae .L4b5b2
	mov rcx, qword ptr [r15]
	mov r13, r15
	test rcx, rcx
	jne .L4b599
	jmp .L4b5c5
.L4b5b2:
	jbe .L4b64b
	mov rcx, qword ptr [r15 + 8]
	test rcx, rcx
	jne .L4b599
	lea r13, [r15 + 8]
.L4b5c5:
	mov qword ptr [rbp - 56], rdi
	mov edi, 128
	mov r14, r8
	mov qword ptr [rbp - 48], rsi
	call operator_new
	mov r12, rax
	lea rax, [rbp - 80]
	mov qword ptr [rax + 8], rbx
	mov rbx, rax
	mov rax, qword ptr [r14]
	movzx eax, word ptr [rax]
	mov word ptr [r12 + 32], ax
	xorps xmm0, xmm0
	movups xmmword ptr [r12 + 40], xmm0
	movups xmmword ptr [r12 + 56], xmm0
	movups xmmword ptr [r12 + 72], xmm0
	movups xmmword ptr [r12 + 88], xmm0
	movups xmmword ptr [r12 + 104], xmm0
	xor r14d, r14d
	mov qword ptr [r12 + 120], r14
	mov byte ptr [rbx + 16], 1
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r15
	mov rdx, r13
	mov rcx, r12
	call tree_link_shape_node
	mov qword ptr [rbx], r14
	mov rdi, rbx
	xor esi, esi
	call reset_tree_node_holder
	mov rdi, qword ptr [rbp - 56]
	mov al, 1
	mov r15, r12
	jmp .L4b64d
.L4b64b:
	xor eax, eax
.L4b64d:
	mov qword ptr [rdi], r15
	mov byte ptr [rdi + 8], al
	mov rax, rdi
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size map_insert_shape_by_id, . - map_insert_shape_by_id
.endif

// Replaces a held node and destroys the old one's value.
.ifndef FROM_C_reset_tree_node_holder
	.section .text.reset_tree_node_holder,"ax",@progbits
	.globl reset_tree_node_holder
	.type reset_tree_node_holder,@function
reset_tree_node_holder:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi]
	mov qword ptr [rdi], rsi
	test rbx, rbx
	je .L4b82e
	cmp byte ptr [rdi + 16], 0
	je .L4b820
	lea rdi, [rbx + 32]
	call destroy_shape_record
.L4b820:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
.L4b82e:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size reset_tree_node_holder, . - reset_tree_node_holder
.endif

// Frees the three lists owned by a shape record.
.ifndef FROM_C_destroy_shape_record
	.section .text.destroy_shape_record,"ax",@progbits
	.globl destroy_shape_record
	.type destroy_shape_record,@function
destroy_shape_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 56]
	test rdi, rdi
	je .L4b850
	mov qword ptr [rbx + 64], rdi
	call operator_delete
.L4b850:
	mov rdi, qword ptr [rbx + 32]
	test rdi, rdi
	je .L4b862
	mov qword ptr [rbx + 40], rdi
	call operator_delete
.L4b862:
	mov rdi, qword ptr [rbx + 8]
	test rdi, rdi
	je .L4b87a
	mov qword ptr [rbx + 16], rdi
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
.L4b87a:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size destroy_shape_record, . - destroy_shape_record
.endif

// Reads the tags inside a sprite and passes each to the placement reader.
.ifndef FROM_C_walk_sprite_tags
	.section .text.walk_sprite_tags,"ax",@progbits
	.globl walk_sprite_tags
	.type walk_sprite_tags,@function
walk_sprite_tags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	lea rax, [rbp - 48]
	mov qword ptr [rax], rcx
.L4b89c:
	lea r13, [rdx + 2]
	cmp r13, rbx
	ja .L4b909
	movzx eax, byte ptr [r14 + rdx]
	movzx r15d, byte ptr [r14 + rdx + 1]
	mov r12d, eax
	and r12d, 63
	cmp r12, 63
	jne .L4b8cb
	lea r13, [rdx + 6]
	cmp r13, rbx
	ja .L4b909
	mov r12d, dword ptr [r14 + rdx + 2]
.L4b8cb:
	mov rcx, rbx
	sub rcx, r13
	cmp r12, rcx
	ja .L4b909
	shl r15d, 8
	or r15d, eax
	mov esi, r15d
	shr esi, 6
	lea rdx, [r14 + r13]
	lea rdi, [rbp - 48]
	mov rcx, r12
	call parse_swf_place_object
	mov ecx, eax
	mov al, 1
	test cl, cl
	je .L4b90b
	add r12, r13
	mov rdx, r12
	cmp r15d, 63
	ja .L4b89c
	jmp .L4b90b
.L4b909:
	xor eax, eax
.L4b90b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size walk_sprite_tags, . - walk_sprite_tags
.endif

// Reads a place-object tag with matrix and colors and records the child.
.ifndef FROM_C_parse_swf_place_object
	.section .text.parse_swf_place_object,"ax",@progbits
	.globl parse_swf_place_object
	.type parse_swf_place_object,@function
parse_swf_place_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov ebx, esi
	cmp esi, 1
	je .L4bc25
	mov r14, rdi
	cmp ebx, 70
	je .L4b947
	cmp ebx, 26
	jne .L4bc25
.L4b947:
	mov qword ptr [rbp - 80], rdx
	mov qword ptr [rbp - 72], rcx
	mov byte ptr [rbp - 56], 1
	mov qword ptr [rbp - 64], 0
	xor eax, eax
	xor r15d, r15d
.L4b960:
	mov rsi, rax
	shr rsi, 3
	cmp rsi, rcx
	jae .L4b99c
	movzx esi, byte ptr [rdx + rsi]
	mov edi, eax
	xor dil, 7
	movzx edi, dil
	xor r8d, r8d
	bt esi, edi
	setb r8b
	lea r15d, [r8 + 2*r15]
	inc rax
	mov qword ptr [rbp - 64], rax
	cmp rax, 8
	jne .L4b960
	mov eax, 8
	jmp .L4b9a3
.L4b99c:
	mov byte ptr [rbp - 56], 0
	xor r15d, r15d
.L4b9a3:
	cmp ebx, 70
	jne .L4b9f3
	add rax, 7
	and rax, -8
	mov qword ptr [rbp - 64], rax
	xor esi, esi
	xor r12d, r12d
.L4b9b9:
	mov rdi, rax
	shr rdi, 3
	cmp rdi, rcx
	jae .L4ba05
	movzx edi, byte ptr [rdx + rdi]
	mov r8d, esi
	xor r8b, 7
	movzx r8d, r8b
	xor r9d, r9d
	bt edi, r8d
	setb r9b
	lea r12d, [r9 + 2*r12]
	inc esi
	inc rax
	mov qword ptr [rbp - 64], rax
	cmp esi, 8
	jne .L4b9b9
	jmp .L4ba0c
.L4b9f3:
	lea rdi, [rbp - 80]
	call read_swf_u16
	mov word ptr [rbp - 44], ax
	jmp .L4ba91
.L4ba05:
	mov byte ptr [rbp - 56], 0
	xor r12d, r12d
.L4ba0c:
	lea rdi, [rbp - 80]
	call read_swf_u16
	mov word ptr [rbp - 44], ax
	test r12b, 8
	jne .L4ba2b
	test r15b, 2
	je .L4ba91
	and r12d, 16
	je .L4ba91
.L4ba2b:
	cmp byte ptr [rbp - 56], 0
	je .L4ba91
	mov rax, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 64]
.L4ba3d:
	add rdx, 7
	and rdx, -8
	mov qword ptr [rbp - 64], rdx
	xor esi, esi
	xor edi, edi
.L4ba4d:
	mov r8, rdx
	shr r8, 3
	cmp r8, rcx
	jae .L4ba8d
	movzx r8d, byte ptr [rax + r8]
	mov r9d, esi
	xor r9b, 7
	movzx r9d, r9b
	xor r10d, r10d
	bt r8d, r9d
	setb r10b
	lea edi, [r10 + 2*rdi]
	inc esi
	inc rdx
	mov qword ptr [rbp - 64], rdx
	cmp esi, 8
	jne .L4ba4d
	test dil, dil
	jne .L4ba3d
	jmp .L4ba91
.L4ba8d:
	mov byte ptr [rbp - 56], 0
.L4ba91:
	mov rsi, qword ptr [r14]
	lea rdx, [rbp - 44]
	lea r8, [rbp - 136]
	mov qword ptr [r8], rdx
	lea rcx, [rip + data_186d2c]
	lea r14, [rbp - 128]
	lea r9, [rbp - 81]
	mov rdi, r14
	call map_insert_placement_by_id
	mov r12, qword ptr [r14]
	test r15b, 2
	je .L4bad1
	lea rdi, [rbp - 80]
	call read_swf_u16
	mov word ptr [r12 + 32], ax
.L4bad1:
	test r15b, 4
	je .L4baf6
	lea rsi, [rbp - 80]
	mov rdi, r14
	call read_swf_matrix
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [r12 + 52], rax
	movups xmm0, xmmword ptr [r14]
	movups xmmword ptr [r12 + 36], xmm0
.L4baf6:
	test r15b, 8
	je .L4bc25
	mov rsi, qword ptr [rbp - 64]
	add rsi, 7
	mov rax, rsi
	and rax, -8
	mov qword ptr [rbp - 64], rax
	movaps xmm0, xmmword ptr [rip + block_16bc10]
	movaps xmmword ptr [rbp - 128], xmm0
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	mov rcx, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 72]
	shr rsi, 3
	cmp rsi, rdx
	jae .L4bb48
	or rax, 1
	cmp byte ptr [rcx + rsi], 0
	mov qword ptr [rbp - 64], rax
	setns byte ptr [rbp - 41]
	jmp .L4bb50
.L4bb48:
	mov byte ptr [rbp - 56], 0
	mov byte ptr [rbp - 41], 1
.L4bb50:
	cmp rsi, rdx
	jae .L4bb75
	movzx esi, byte ptr [rcx + rsi]
	lea rdi, [rax + 1]
	mov qword ptr [rbp - 64], rdi
	not al
	movzx eax, al
	and eax, 7
	bt esi, eax
	setae sil
	mov rax, rdi
	jmp .L4bb7c
.L4bb75:
	mov byte ptr [rbp - 56], 0
	mov sil, 1
.L4bb7c:
	xor r14d, r14d
	mov edi, 4
.L4bb84:
	mov r8, rax
	shr r8, 3
	cmp r8, rdx
	jae .L4bbbf
	movzx r8d, byte ptr [rcx + r8]
	mov r9d, eax
	not r9b
	movzx r9d, r9b
	and r9d, 7
	xor r10d, r10d
	bt r8d, r9d
	setb r10b
	lea r14d, [r10 + 2*r14]
	inc rax
	mov qword ptr [rbp - 64], rax
	dec edi
	jne .L4bb84
	jmp .L4bbc6
.L4bbbf:
	mov byte ptr [rbp - 56], 0
	xor r14d, r14d
.L4bbc6:
	test sil, sil
	jne .L4bbeb
	xor r13d, r13d
	lea r15, [rbp - 80]
.L4bbd2:
	mov rdi, r15
	mov esi, r14d
	call read_swf_signed_bits
	mov dword ptr [rbp + 4*r13 - 128], eax
	inc r13
	cmp r13, 4
	jne .L4bbd2
.L4bbeb:
	cmp byte ptr [rbp - 41], 0
	jne .L4bc11
	xor r13d, r13d
	lea r15, [rbp - 80]
.L4bbf8:
	mov rdi, r15
	mov esi, r14d
	call read_swf_signed_bits
	mov dword ptr [rbp + 4*r13 - 112], eax
	inc r13
	cmp r13, 4
	jne .L4bbf8
.L4bc11:
	movaps xmm0, xmmword ptr [rbp - 128]
	movaps xmm1, xmmword ptr [rbp - 112]
	movups xmmword ptr [r12 + 76], xmm1
	movups xmmword ptr [r12 + 60], xmm0
.L4bc25:
	cmp ebx, 1
	setne al
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size parse_swf_place_object, . - parse_swf_place_object
.endif

// Finds or inserts a tree map entry keyed by id for placed characters.
.ifndef FROM_C_map_insert_placement_by_id
	.section .text.map_insert_placement_by_id,"ax",@progbits
	.globl map_insert_placement_by_id
	.type map_insert_placement_by_id,@function
map_insert_placement_by_id:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rcx, qword ptr [rsi + 8]
	test rcx, rcx
	je .L4bc82
	movzx eax, word ptr [rdx]
.L4bc54:
	mov r15, rcx
	movzx ecx, word ptr [rcx + 28]
	cmp ax, cx
	jae .L4bc6d
	mov rcx, qword ptr [r15]
	mov r13, r15
	test rcx, rcx
	jne .L4bc54
	jmp .L4bc89
.L4bc6d:
	jbe .L4bcfd
	mov rcx, qword ptr [r15 + 8]
	test rcx, rcx
	jne .L4bc54
	lea r13, [r15 + 8]
	jmp .L4bc89
.L4bc82:
	lea r13, [rsi + 8]
	mov r15, r13
.L4bc89:
	mov qword ptr [rbp - 48], rdi
	mov edi, 96
	mov r14, r8
	mov rbx, rsi
	call operator_new
	mov r12, rax
	mov rax, qword ptr [r14]
	movzx eax, word ptr [rax]
	mov word ptr [r12 + 28], ax
	mov dword ptr [r12 + 32], 0
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movups xmmword ptr [r12 + 36], xmm0
	mov qword ptr [r12 + 52], 0
	movaps xmm0, xmmword ptr [rip + block_16bc10]
	movups xmmword ptr [r12 + 60], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [r12 + 76], xmm0
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r13
	mov rcx, r12
	call tree_link_placement_node
	mov rdi, qword ptr [rbp - 48]
	mov al, 1
	mov r15, r12
	jmp .L4bcff
.L4bcfd:
	xor eax, eax
.L4bcff:
	mov qword ptr [rdi], r15
	mov byte ptr [rdi + 8], al
	mov rax, rdi
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size map_insert_placement_by_id, . - map_insert_placement_by_id
.endif

// Finds or inserts a tree map entry keyed by a 16-bit font id.
.ifndef FROM_C_map_insert_font_by_id
	.section .text.map_insert_font_by_id,"ax",@progbits
	.globl map_insert_font_by_id
	.type map_insert_font_by_id,@function
map_insert_font_by_id:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rcx, qword ptr [rsi + 8]
	test rcx, rcx
	je .L4be0e
	movzx eax, word ptr [rdx]
.L4bde4:
	mov r15, rcx
	movzx ecx, word ptr [rcx + 32]
	cmp ax, cx
	jae .L4bdfd
	mov rcx, qword ptr [r15]
	mov r13, r15
	test rcx, rcx
	jne .L4bde4
	jmp .L4be15
.L4bdfd:
	jbe .L4be66
	mov rcx, qword ptr [r15 + 8]
	test rcx, rcx
	jne .L4bde4
	lea r13, [r15 + 8]
	jmp .L4be15
.L4be0e:
	lea r13, [rsi + 8]
	mov r15, r13
.L4be15:
	mov qword ptr [rbp - 48], rdi
	mov edi, 64
	mov r14, r8
	mov rbx, rsi
	call operator_new
	mov r12, rax
	mov rax, qword ptr [r14]
	movzx eax, word ptr [rax]
	mov word ptr [r12 + 32], ax
	xorps xmm0, xmm0
	movups xmmword ptr [r12 + 40], xmm0
	mov qword ptr [r12 + 56], 0
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r13
	mov rcx, r12
	call tree_link_font_node
	mov rdi, qword ptr [rbp - 48]
	mov al, 1
	mov r15, r12
	jmp .L4be68
.L4be66:
	xor eax, eax
.L4be68:
	mov qword ptr [rdi], r15
	mov byte ptr [rdi + 8], al
	mov rax, rdi
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size map_insert_font_by_id, . - map_insert_font_by_id
.endif

// Finds or inserts a tree map entry keyed by a string.
.ifndef FROM_C_map_insert_name
	.section .text.map_insert_name,"ax",@progbits
	.globl map_insert_name
	.type map_insert_name,@function
map_insert_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 48], r9
	mov r12, r8
	mov r13, rcx
	mov r14, rsi
	mov rbx, rdi
	lea rsi, [rbp - 56]
	mov rdi, r14
	call map_find_name_slot
	mov r15, rax
	mov rax, qword ptr [rax]
	test rax, rax
	je .L4befa
	xor ecx, ecx
	jmp .L4bf2f
.L4befa:
	lea rdi, [rbp - 80]
	mov rsi, r14
	mov rdx, r13
	mov rcx, r12
	mov r8, qword ptr [rbp - 48]
	call create_name_map_node
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rbp - 80]
	mov rcx, qword ptr [rax]
	mov rdi, r14
	mov rdx, r15
	call tree_link_name_node
	lea rax, [rbp - 80]
	mov rax, qword ptr [rax]
	mov cl, 1
.L4bf2f:
	mov qword ptr [rbx], rax
	mov byte ptr [rbx + 8], cl
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size map_insert_name, . - map_insert_name
.endif

// Walks a string-keyed tree to find where a key belongs.
.ifndef FROM_C_map_find_name_slot
	.section .text.map_find_name_slot,"ax",@progbits
	.globl map_find_name_slot
	.type map_find_name_slot,@function
map_find_name_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov qword ptr [rbp - 48], rsi
	lea rbx, [rdi + 8]
	mov rax, qword ptr [rdi + 8]
	test rax, rax
	je .L4bfb3
	mov r15, rdx
	mov r12, rdi
	add r12, 16
.L4bf71:
	mov r14, rax
	lea r13, [rax + 32]
	mov rdi, r12
	mov rsi, r15
	mov rdx, r13
	call compare_strings_less
	test al, al
	je .L4bf92
	mov rax, qword ptr [r14]
	mov rbx, r14
	jmp .L4bfac
.L4bf92:
	mov rdi, r12
	mov rsi, r13
	mov rdx, r15
	call compare_strings_less
	test al, al
	je .L4bfb6
	lea rbx, [r14 + 8]
	mov rax, qword ptr [r14 + 8]
.L4bfac:
	test rax, rax
	jne .L4bf71
	jmp .L4bfb6
.L4bfb3:
	mov r14, rbx
.L4bfb6:
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax], r14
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
	.size map_find_name_slot, . - map_find_name_slot
.endif

// Allocates a tree node holding a copy of a string key.
.ifndef FROM_C_create_name_map_node
	.section .text.create_name_map_node,"ax",@progbits
	.globl create_name_map_node
	.type create_name_map_node,@function
create_name_map_node:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, rcx
	mov r12, rsi
	mov rbx, rdi
	add r12, 8
	mov edi, 64
	call operator_new
	mov r14, rax
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], r12
	mov rdi, rax
	add rdi, 32
	mov rax, qword ptr [r15]
	test byte ptr [rax], 1
	jne .L4c01b
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rdi + 16], rcx
	movups xmm0, xmmword ptr [rax]
	movups xmmword ptr [rdi], xmm0
	jmp .L4c028
.L4c01b:
	mov rdx, qword ptr [rax + 8]
	mov rsi, qword ptr [rax + 16]
	call basic_string_init
.L4c028:
	mov word ptr [r14 + 56], 0
	mov byte ptr [rbx + 16], 1
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size create_name_map_node, . - create_name_map_node
.endif

// Appends an 88-byte record to a list, growing it when full.
.ifndef FROM_C_vector_push_back_glyph_font
	.section .text.vector_push_back_glyph_font,"ax",@progbits
	.globl vector_push_back_glyph_font
	.type vector_push_back_glyph_font,@function
vector_push_back_glyph_font:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r8, rsi
	mov rbx, rdi
	mov r14, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi + 16]
	lea r12, [rdi + 16]
	cmp r14, rax
	jae .L4c125
	mov rdi, r12
	mov rsi, r14
	mov rdx, r8
	call move_construct_record_88b
	add r14, 88
	jmp .L4c1e8
.L4c125:
	movabs rsi, 209622091746699450
	mov rdx, qword ptr [rbx]
	sub r14, rdx
	sar r14, 3
	movabs rdi, 3353953467947191203
	imul r14, rdi
	lea rcx, [r14 + 1]
	cmp rcx, rsi
	ja .L4c1fb
	sub rax, rdx
	sar rax, 3
	imul rax, rdi
	lea rdx, [rax + rax]
	cmp rdx, rcx
	cmova rcx, rdx
	movabs rdx, 104811045873349725
	cmp rax, rdx
	cmovb rsi, rcx
	mov qword ptr [rbp - 48], r12
	test rsi, rsi
	je .L4c197
	mov rdi, r12
	mov r15, r8
	call allocate_array_88b
	mov r8, r15
	mov r13, rax
	jmp .L4c19c
.L4c197:
	xor r13d, r13d
	xor edx, edx
.L4c19c:
	lea r15, [rbp - 80]
	mov qword ptr [r15], r13
	imul r14, r14, 88
	lea rsi, [r14 + r13]
	mov qword ptr [r15 + 8], rsi
	imul rax, rdx, 88
	add rax, r13
	mov qword ptr [r15 + 24], rax
	mov rdi, r12
	mov rdx, r8
	call move_construct_record_88b
	lea rax, [r14 + r13]
	add rax, 88
	mov qword ptr [r15 + 16], rax
	mov rdi, rbx
	mov rsi, r15
	call relocate_records_88b
	mov r14, qword ptr [rbx + 8]
	mov rdi, r15
	call destroy_split_buffer_88b
.L4c1e8:
	mov qword ptr [rbx + 8], r14
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4c1fb:
	mov rdi, rbx
	call throw_vector_length_error_88b
	int3
	.size vector_push_back_glyph_font, . - vector_push_back_glyph_font
.endif

// Moves an 88-byte font record into new storage.
.ifndef FROM_C_move_construct_record_88b
	.section .text.move_construct_record_88b,"ax",@progbits
	.globl move_construct_record_88b
	.type move_construct_record_88b,@function
move_construct_record_88b:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	movups xmmword ptr [rsi], xmm0
	xor eax, eax
	mov qword ptr [rsi + 16], rax
	movups xmm1, xmmword ptr [rdx]
	movups xmmword ptr [rsi], xmm1
	mov rcx, qword ptr [rdx + 16]
	mov qword ptr [rsi + 16], rcx
	mov qword ptr [rdx + 16], rax
	movups xmmword ptr [rdx], xmm0
	mov qword ptr [rsi + 40], rax
	movups xmmword ptr [rsi + 24], xmm0
	movups xmm1, xmmword ptr [rdx + 24]
	movups xmmword ptr [rsi + 24], xmm1
	mov rcx, qword ptr [rdx + 40]
	mov qword ptr [rsi + 40], rcx
	mov qword ptr [rdx + 40], rax
	movups xmmword ptr [rdx + 24], xmm0
	mov qword ptr [rsi + 64], rax
	movups xmmword ptr [rsi + 48], xmm0
	movups xmm1, xmmword ptr [rdx + 48]
	movups xmmword ptr [rsi + 48], xmm1
	mov rcx, qword ptr [rdx + 64]
	mov qword ptr [rsi + 64], rcx
	mov qword ptr [rdx + 64], rax
	movups xmmword ptr [rdx + 48], xmm0
	movups xmm0, xmmword ptr [rdx + 72]
	movups xmmword ptr [rsi + 72], xmm0
	pop rbp
	ret
	int3
	.size move_construct_record_88b, . - move_construct_record_88b
.endif

// Moves all 88-byte records into a new buffer and swaps pointers.
.ifndef FROM_C_relocate_records_88b
	.section .text.relocate_records_88b,"ax",@progbits
	.globl relocate_records_88b
	.type relocate_records_88b,@function
relocate_records_88b:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	mov rbx, qword ptr [rdi]
	mov r12, qword ptr [rdi + 8]
	mov qword ptr [rbp - 48], rsi
	mov r15, qword ptr [rsi + 8]
	cmp r12, rbx
	je .L4c2e8
	lea r13, [r14 + 16]
.L4c2cd:
	add r15, -88
	add r12, -88
	mov rdi, r13
	mov rsi, r15
	mov rdx, r12
	call move_construct_record_88b
	cmp r12, rbx
	jne .L4c2cd
.L4c2e8:
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rdx + 8], r15
	mov rax, qword ptr [r14]
	mov qword ptr [r14], r15
	mov qword ptr [rdx + 8], rax
	mov rax, qword ptr [r14 + 8]
	mov rcx, qword ptr [rdx + 16]
	mov qword ptr [r14 + 8], rcx
	mov qword ptr [rdx + 16], rax
	mov rax, qword ptr [r14 + 16]
	mov rcx, qword ptr [rdx + 24]
	mov qword ptr [r14 + 16], rcx
	mov qword ptr [rdx + 24], rax
	mov rax, qword ptr [rdx + 8]
	mov qword ptr [rdx], rax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size relocate_records_88b, . - relocate_records_88b
.endif

// Destroys the records of a temporary buffer and frees it.
.ifndef FROM_C_destroy_split_buffer_88b
	.section .text.destroy_split_buffer_88b,"ax",@progbits
	.globl destroy_split_buffer_88b
	.type destroy_split_buffer_88b,@function
destroy_split_buffer_88b:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call destroy_buffer_items_88b
	mov rdi, qword ptr [rbx]
	add rsp, 8
	test rdi, rdi
	je .L4c351
	pop rbx
	pop rbp
	jmp operator_delete
.L4c351:
	pop rbx
	pop rbp
	ret
	.size destroy_split_buffer_88b, . - destroy_split_buffer_88b
.endif

// Destroys 88-byte records from the end of a temporary buffer.
.ifndef FROM_C_destroy_buffer_items_88b
	.section .text.destroy_buffer_items_88b,"ax",@progbits
	.globl destroy_buffer_items_88b
	.type destroy_buffer_items_88b,@function
destroy_buffer_items_88b:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rdi + 8]
	mov rsi, qword ptr [rdi + 16]
	cmp rsi, r14
	je .L4c3c5
	mov rbx, rdi
.L4c3ab:
	mov rdi, qword ptr [rbx + 32]
	add rsi, -88
	mov qword ptr [rbx + 16], rsi
	call destroy_font_face_record
	mov rsi, qword ptr [rbx + 16]
	cmp rsi, r14
	jne .L4c3ab
.L4c3c5:
	pop rbx
	pop r14
	pop rbp
	ret
	.size destroy_buffer_items_88b, . - destroy_buffer_items_88b
.endif

// Frees the three lists of one 88-byte record.
.ifndef FROM_C_destroy_font_face_record
	.section .text.destroy_font_face_record,"ax",@progbits
	.globl destroy_font_face_record
	.type destroy_font_face_record,@function
destroy_font_face_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov rdi, qword ptr [rsi + 48]
	test rdi, rdi
	je .L4c3e5
	mov qword ptr [rbx + 56], rdi
	call operator_delete
.L4c3e5:
	mov rdi, qword ptr [rbx + 24]
	test rdi, rdi
	je .L4c3f7
	mov qword ptr [rbx + 32], rdi
	call operator_delete
.L4c3f7:
	mov rdi, qword ptr [rbx]
	test rdi, rdi
	je .L4c40e
	mov qword ptr [rbx + 8], rdi
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
.L4c40e:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	.size destroy_font_face_record, . - destroy_font_face_record
.endif

// Moves a 112-byte font record into new storage.
.ifndef FROM_C_move_construct_font_record
	.section .text.move_construct_font_record,"ax",@progbits
	.globl move_construct_font_record
	.type move_construct_font_record,@function
move_construct_font_record:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdx + 16]
	mov qword ptr [rsi + 16], rax
	movups xmm0, xmmword ptr [rdx]
	movups xmmword ptr [rsi], xmm0
	xor eax, eax
	mov qword ptr [rdx + 16], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rdx], xmm0
	mov rcx, qword ptr [rdx + 24]
	mov qword ptr [rsi + 24], rcx
	mov ecx, dword ptr [rdx + 32]
	mov dword ptr [rsi + 32], ecx
	movups xmmword ptr [rsi + 40], xmm0
	mov qword ptr [rsi + 56], rax
	movups xmm1, xmmword ptr [rdx + 40]
	movups xmmword ptr [rsi + 40], xmm1
	mov rcx, qword ptr [rdx + 56]
	mov qword ptr [rsi + 56], rcx
	mov qword ptr [rdx + 56], rax
	movups xmmword ptr [rdx + 40], xmm0
	mov qword ptr [rsi + 80], rax
	movups xmmword ptr [rsi + 64], xmm0
	movups xmm1, xmmword ptr [rdx + 64]
	movups xmmword ptr [rsi + 64], xmm1
	mov rcx, qword ptr [rdx + 80]
	mov qword ptr [rsi + 80], rcx
	mov qword ptr [rdx + 80], rax
	movups xmmword ptr [rdx + 64], xmm0
	mov qword ptr [rsi + 104], rax
	movups xmmword ptr [rsi + 88], xmm0
	movups xmm1, xmmword ptr [rdx + 88]
	movups xmmword ptr [rsi + 88], xmm1
	mov rcx, qword ptr [rdx + 104]
	mov qword ptr [rsi + 104], rcx
	mov qword ptr [rdx + 104], rax
	movups xmmword ptr [rdx + 88], xmm0
	pop rbp
	ret
	.size move_construct_font_record, . - move_construct_font_record
.endif

// Moves all 112-byte records into a new buffer and swaps pointers.
.ifndef FROM_C_relocate_font_records
	.section .text.relocate_font_records,"ax",@progbits
	.globl relocate_font_records
	.type relocate_font_records,@function
relocate_font_records:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	mov rbx, qword ptr [rdi]
	mov r12, qword ptr [rdi + 8]
	mov qword ptr [rbp - 48], rsi
	mov r15, qword ptr [rsi + 8]
	cmp r12, rbx
	je .L4c64a
	lea r13, [r14 + 16]
.L4c62f:
	add r15, -112
	add r12, -112
	mov rdi, r13
	mov rsi, r15
	mov rdx, r12
	call move_construct_font_record
	cmp r12, rbx
	jne .L4c62f
.L4c64a:
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rdx + 8], r15
	mov rax, qword ptr [r14]
	mov qword ptr [r14], r15
	mov qword ptr [rdx + 8], rax
	mov rax, qword ptr [r14 + 8]
	mov rcx, qword ptr [rdx + 16]
	mov qword ptr [r14 + 8], rcx
	mov qword ptr [rdx + 16], rax
	mov rax, qword ptr [r14 + 16]
	mov rcx, qword ptr [rdx + 24]
	mov qword ptr [r14 + 16], rcx
	mov qword ptr [rdx + 24], rax
	mov rax, qword ptr [rdx + 8]
	mov qword ptr [rdx], rax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size relocate_font_records, . - relocate_font_records
.endif

// Destroys the records of a temporary font buffer and frees it.
.ifndef FROM_C_destroy_split_buffer_fonts
	.section .text.destroy_split_buffer_fonts,"ax",@progbits
	.globl destroy_split_buffer_fonts
	.type destroy_split_buffer_fonts,@function
destroy_split_buffer_fonts:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call destroy_buffer_font_items
	mov rdi, qword ptr [rbx]
	add rsp, 8
	test rdi, rdi
	je .L4c6b3
	pop rbx
	pop rbp
	jmp operator_delete
.L4c6b3:
	pop rbx
	pop rbp
	ret
	.size destroy_split_buffer_fonts, . - destroy_split_buffer_fonts
.endif

// Destroys 112-byte records from the end of a temporary buffer.
.ifndef FROM_C_destroy_buffer_font_items
	.section .text.destroy_buffer_font_items,"ax",@progbits
	.globl destroy_buffer_font_items
	.type destroy_buffer_font_items,@function
destroy_buffer_font_items:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rdi + 8]
	mov rsi, qword ptr [rdi + 16]
	cmp rsi, r14
	je .L4c727
	mov rbx, rdi
.L4c70d:
	mov rdi, qword ptr [rbx + 32]
	add rsi, -112
	mov qword ptr [rbx + 16], rsi
	call destroy_font_record
	mov rsi, qword ptr [rbx + 16]
	cmp rsi, r14
	jne .L4c70d
.L4c727:
	pop rbx
	pop r14
	pop rbp
	ret
	.size destroy_buffer_font_items, . - destroy_buffer_font_items
.endif

// Frees a font record's lists, faces and name.
.ifndef FROM_C_destroy_font_record
	.section .text.destroy_font_record,"ax",@progbits
	.globl destroy_font_record
	.type destroy_font_record,@function
destroy_font_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov rdi, qword ptr [rsi + 88]
	test rdi, rdi
	je .L4c747
	mov qword ptr [rbx + 96], rdi
	call operator_delete
.L4c747:
	mov rdi, qword ptr [rbx + 64]
	test rdi, rdi
	je .L4c759
	mov qword ptr [rbx + 72], rdi
	call operator_delete
.L4c759:
	lea rax, [rbx + 40]
	lea rdi, [rbp - 16]
	mov qword ptr [rdi], rax
	call destroy_face_list
	test byte ptr [rbx], 1
	je .L4c777
	mov rdi, qword ptr [rbx + 16]
	call operator_delete
.L4c777:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size destroy_font_record, . - destroy_font_record
.endif

// Destroys every face in a list and frees the list.
.ifndef FROM_C_destroy_face_list
	.section .text.destroy_face_list,"ax",@progbits
	.globl destroy_face_list
	.type destroy_face_list,@function
destroy_face_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, qword ptr [rdi]
	mov r13, qword ptr [r12]
	test r13, r13
	je .L4c7df
	mov rbx, rdi
	mov r14, qword ptr [r12 + 8]
	mov rdi, r13
	cmp r14, r13
	je .L4c7c7
	lea r15, [r12 + 16]
.L4c7ad:
	add r14, -88
	mov rdi, r15
	mov rsi, r14
	call destroy_font_face_record
	cmp r14, r13
	jne .L4c7ad
	mov rax, qword ptr [rbx]
	mov rdi, qword ptr [rax]
.L4c7c7:
	mov qword ptr [r12 + 8], r13
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L4c7df:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size destroy_face_list, . - destroy_face_list
.endif

// Combines two 2D transformation matrices.
.ifndef FROM_C_multiply_affine_matrices
	.section .text.multiply_affine_matrices,"ax",@progbits
	.globl multiply_affine_matrices
	.type multiply_affine_matrices,@function
multiply_affine_matrices:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	movups xmm0, xmmword ptr [rsi]
	movups xmm1, xmmword ptr [rsi + 4]
	movsd xmm2, qword ptr [rdx]
	movsd xmm3, qword ptr [rdx + 8]
	movddup xmm4, xmm3
	movddup xmm5, xmm2
	movss xmm6, dword ptr [rsi + 12]
	shufps xmm1, xmm6, 0
	mulps xmm1, xmm4
	movss xmm4, dword ptr [rsi + 8]
	shufps xmm0, xmm4, 0
	mulps xmm0, xmm5
	addps xmm0, xmm1
	movss xmm1, dword ptr [rsi + 20]
	movss xmm4, dword ptr [rsi + 16]
	movups xmmword ptr [rdi], xmm0
	movsldup xmm0, xmm1
	mulps xmm0, xmm3
	movsldup xmm1, xmm4
	mulps xmm1, xmm2
	addps xmm1, xmm0
	movsd xmm0, qword ptr [rdx + 16]
	addps xmm0, xmm1
	movlps qword ptr [rdi + 16], xmm0
	pop rbp
	ret
	.size multiply_affine_matrices, . - multiply_affine_matrices
.endif

// Applies multiply and add terms to a color with 8-bit fixed point.
.ifndef FROM_C_apply_color_transform
	.section .text.apply_color_transform,"ax",@progbits
	.globl apply_color_transform
	.type apply_color_transform,@function
apply_color_transform:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	movaps xmm0, xmmword ptr [rip + block_16bc10]
	movups xmmword ptr [rdi], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 16], xmm0
	movdqu xmm0, xmmword ptr [rsi]
	movdqu xmm1, xmmword ptr [rdx]
	pmulld xmm0, xmm1
	movdqa xmm2, xmm0
	psrad xmm2, 31
	psrld xmm2, 24
	paddd xmm2, xmm0
	psrad xmm2, 8
	movdqu xmmword ptr [rdi], xmm2
	movdqu xmm0, xmmword ptr [rsi + 16]
	pmulld xmm0, xmm1
	movdqa xmm1, xmm0
	psrad xmm1, 31
	psrld xmm1, 24
	paddd xmm1, xmm0
	psrad xmm1, 8
	movdqu xmm0, xmmword ptr [rdx + 16]
	paddd xmm0, xmm1
	movdqu xmmword ptr [rdi + 16], xmm0
	pop rbp
	ret
	int3
	.size apply_color_transform, . - apply_color_transform
.endif

// Moves 64-byte records to a new buffer unless the list is empty.
.ifndef FROM_C_relocate_records_64b_checked
	.section .text.relocate_records_64b_checked,"ax",@progbits
	.globl relocate_records_64b_checked
	.type relocate_records_64b_checked,@function
relocate_records_64b_checked:
	mov rax, qword ptr [rdi]
	mov rdx, qword ptr [rdi + 8]
	mov rcx, qword ptr [rsi + 8]
	cmp rdx, rax
	.byte 0x74,0x60
	.size relocate_records_64b_checked, . - relocate_records_64b_checked
.endif

// Moves all 64-byte records into a new buffer and swaps pointers.
.ifndef FROM_C_relocate_records_64b
	.section .text.relocate_records_64b,"ax",@progbits
	.globl relocate_records_64b
	.type relocate_records_64b,@function
relocate_records_64b:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	xor r8d, r8d
.L4caec:
	lea r9, [rcx - 64]
	mov r10, qword ptr [rdx - 48]
	mov qword ptr [rcx - 48], r10
	movups xmm1, xmmword ptr [rdx - 64]
	movups xmmword ptr [rcx - 64], xmm1
	movups xmmword ptr [rdx - 64], xmm0
	mov qword ptr [rdx - 48], r8
	mov qword ptr [rcx - 24], r8
	movups xmmword ptr [rcx - 40], xmm0
	movups xmm1, xmmword ptr [rdx - 40]
	movups xmmword ptr [rcx - 40], xmm1
	mov r10, qword ptr [rdx - 24]
	mov qword ptr [rcx - 24], r10
	mov qword ptr [rdx - 24], r8
	movups xmmword ptr [rdx - 40], xmm0
	movups xmm1, xmmword ptr [rdx - 16]
	lea r10, [rdx - 64]
	movups xmmword ptr [rcx - 16], xmm1
	mov rcx, r9
	mov rdx, r10
	cmp r10, rax
	jne .L4caec
	pop rbp
	jmp .L4cb45
	.globl inside_4cb42
inside_4cb42:
	mov r9, rcx
.L4cb45:
	mov qword ptr [rsi + 8], r9
	mov rax, qword ptr [rdi]
	mov qword ptr [rdi], r9
	mov qword ptr [rsi + 8], rax
	mov rax, qword ptr [rdi + 8]
	mov rcx, qword ptr [rsi + 16]
	mov qword ptr [rdi + 8], rcx
	mov qword ptr [rsi + 16], rax
	mov rax, qword ptr [rdi + 16]
	mov rcx, qword ptr [rsi + 24]
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rsi + 24], rax
	mov rax, qword ptr [rsi + 8]
	mov qword ptr [rsi], rax
	ret
	int3
	.size relocate_records_64b, . - relocate_records_64b
.endif

// Destroys the records of a temporary buffer and frees it.
.ifndef FROM_C_destroy_split_buffer_64b
	.section .text.destroy_split_buffer_64b,"ax",@progbits
	.globl destroy_split_buffer_64b
	.type destroy_split_buffer_64b,@function
destroy_split_buffer_64b:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call destroy_buffer_items_64b
	mov rdi, qword ptr [rbx]
	add rsp, 8
	test rdi, rdi
	je .L4cb9d
	pop rbx
	pop rbp
	jmp operator_delete
.L4cb9d:
	pop rbx
	pop rbp
	ret
	.size destroy_split_buffer_64b, . - destroy_split_buffer_64b
.endif

// Destroys 64-byte records from the end of a temporary buffer.
.ifndef FROM_C_destroy_buffer_items_64b
	.section .text.destroy_buffer_items_64b,"ax",@progbits
	.globl destroy_buffer_items_64b
	.type destroy_buffer_items_64b,@function
destroy_buffer_items_64b:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rdi + 8]
	mov rsi, qword ptr [rdi + 16]
	cmp rsi, r14
	je .L4cc0f
	mov rbx, rdi
.L4cbf5:
	mov rdi, qword ptr [rbx + 32]
	add rsi, -64
	mov qword ptr [rbx + 16], rsi
	call destroy_named_shape_record
	mov rsi, qword ptr [rbx + 16]
	cmp rsi, r14
	jne .L4cbf5
.L4cc0f:
	pop rbx
	pop r14
	pop rbp
	ret
	.size destroy_buffer_items_64b, . - destroy_buffer_items_64b
.endif

// Frees a record's list and name string.
.ifndef FROM_C_destroy_named_shape_record
	.section .text.destroy_named_shape_record,"ax",@progbits
	.globl destroy_named_shape_record
	.type destroy_named_shape_record,@function
destroy_named_shape_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov rdi, qword ptr [rsi + 24]
	test rdi, rdi
	je .L4cc2f
	mov qword ptr [rbx + 32], rdi
	call operator_delete
.L4cc2f:
	test byte ptr [rbx], 1
	jne .L4cc3b
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L4cc3b:
	mov rdi, qword ptr [rbx + 16]
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
	.size destroy_named_shape_record, . - destroy_named_shape_record
.endif

// Introsort of 64-byte records ordered by their name strings.
.ifndef FROM_C_sort_named_records
	.section .text.sort_named_records,"ax",@progbits
	.globl sort_named_records
	.type sort_named_records,@function
sort_named_records:
.L4cc4a:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov dword ptr [rbp - 64], ecx
	mov r14, rdx
	mov r13, rsi
	mov rbx, rdi
	lea rax, [rbp - 80]
	mov qword ptr [rax], rdi
	mov qword ptr [rbp - 88], rsi
.L4cc75:
	mov rcx, r13
	sub rcx, rbx
	sar rcx, 6
	cmp rcx, 5
	jbe .L4d566
	mov qword ptr [rbp - 72], rcx
	cmp rcx, 23
	jle .L4d61b
	sub r14, 1
	jb .L4d845
	mov qword ptr [rbp - 56], r14
	mov rax, qword ptr [rbp - 72]
	mov r14, rax
	shr r14
	shl r14, 6
	lea rsi, [rbx + r14]
	add r13, -64
	cmp rax, 129
	jb .L4cd47
	mov rdi, rbx
	mov rdx, r13
	call sort_three_named_records
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rdi + r14]
	add rsi, -64
	add rdi, 64
	mov rbx, qword ptr [rbp - 88]
	lea rdx, [rbx - 128]
	call sort_three_named_records
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rdi + r14]
	add rsi, 64
	sub rdi, -128
	add rbx, -192
	mov rdx, rbx
	call sort_three_named_records
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rsi + r14]
	add rdi, -64
	lea rdx, [rsi + r14]
	add rdx, 64
	add rsi, r14
	call sort_three_named_records
	add r14, qword ptr [rbp - 80]
	mov qword ptr [rbp - 160], r14
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 160]
	call swap_named_records_in_partition
	jmp .L4cd55
.L4cd47:
	mov rdi, rsi
	mov rsi, rbx
	mov rdx, r13
	call sort_three_named_records
.L4cd55:
	mov r15, qword ptr [rbp - 80]
	test byte ptr [rbp - 64], 1
	mov qword ptr [rbp - 72], r15
	je .L4cd69
	mov r12, qword ptr [rbp - 88]
	jmp .L4cdca
.L4cd69:
	movzx eax, byte ptr [r15]
	lea rsi, [r15 + 1]
	mov ebx, eax
	shr ebx
	test al, 1
	cmovne rsi, qword ptr [r15 + 16]
	cmovne rbx, qword ptr [r15 + 8]
	movzx r14d, byte ptr [r15 - 64]
	test r14b, 1
	je .L4cd96
	mov r14, qword ptr [r15 - 56]
	mov rdi, qword ptr [r15 - 48]
	jmp .L4cd9d
.L4cd96:
	shr r14d
	lea rdi, [r15 - 63]
.L4cd9d:
	cmp rbx, r14
	mov rdx, r14
	cmovb rdx, rbx
	call memcmp
	xor ecx, ecx
	cmp r14, rbx
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	mov r12, qword ptr [rbp - 88]
	test dl, dl
	je .L4d1b6
.L4cdca:
	mov qword ptr [rbp - 192], r12
	mov qword ptr [rbp - 208], r12
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [rbp - 144], rax
	movups xmm0, xmmword ptr [r15]
	movaps xmmword ptr [rbp - 160], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [r15], xmm0
	xor ecx, ecx
	mov qword ptr [r15 + 16], rcx
	lea rax, [r15 + 24]
	mov qword ptr [rbp - 168], rax
	movups xmm1, xmmword ptr [r15 + 24]
	movaps xmmword ptr [rbp - 288], xmm1
	movups xmmword ptr [rbp - 136], xmm1
	mov rax, qword ptr [r15 + 40]
	mov qword ptr [rbp - 120], rax
	mov qword ptr [r15 + 40], rcx
	movups xmmword ptr [r15 + 24], xmm0
	lea rax, [r15 + 48]
	mov qword ptr [rbp - 224], rax
	movups xmm0, xmmword ptr [r15 + 48]
	lea rax, [rbp - 112]
	movups xmmword ptr [rax], xmm0
	movzx eax, byte ptr [rbp - 160]
	mov r13d, eax
	shr r13d
	test al, 1
	mov r14, qword ptr [rbp - 144]
	cmovne r13, qword ptr [rbp - 152]
	lea rax, [rbp - 159]
	cmove r14, rax
	add r15, 64
	xor ebx, ebx
.L4ce70:
	mov qword ptr [rbp - 256], r15
	movzx r12d, byte ptr [r15]
	test r12b, 1
	je .L4ce8b
	mov r12, qword ptr [r15 + 8]
	mov rdi, qword ptr [r15 + 16]
	jmp .L4ce92
.L4ce8b:
	shr r12d
	lea rdi, [r15 + 1]
.L4ce92:
	cmp r13, r12
	mov rdx, r12
	cmovb rdx, r13
	mov rsi, r14
	call memcmp
	xor ecx, ecx
	cmp r12, r13
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	add rbx, -64
	add r15, 64
	test cl, cl
	jne .L4ce70
	mov r12, qword ptr [rbp - 72]
	sub r12, rbx
	cmp rbx, -64
	je .L4cf28
	mov r15, qword ptr [rbp - 192]
	add r15, -64
.L4ceda:
	mov qword ptr [rbp - 208], r15
	movzx ebx, byte ptr [r15]
	test bl, 1
	je .L4cef4
	mov rbx, qword ptr [r15 + 8]
	mov rdi, qword ptr [r15 + 16]
	jmp .L4cefa
.L4cef4:
	shr ebx
	lea rdi, [r15 + 1]
.L4cefa:
	cmp r13, rbx
	mov rdx, rbx
	cmovb rdx, r13
	mov rsi, r14
	call memcmp
	xor ecx, ecx
	cmp rbx, r13
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	add r15, -64
	test cl, cl
	je .L4ceda
	jmp .L4cf8c
.L4cf28:
	mov r15, qword ptr [rbp - 192]
	add r15, -64
.L4cf33:
	lea rax, [r15 + 64]
	cmp r12, rax
	jae .L4d25b
	mov qword ptr [rbp - 208], r15
	movzx ebx, byte ptr [r15]
	test bl, 1
	je .L4cf5a
	mov rbx, qword ptr [r15 + 8]
	mov rdi, qword ptr [r15 + 16]
	jmp .L4cf60
.L4cf5a:
	shr ebx
	lea rdi, [r15 + 1]
.L4cf60:
	cmp r13, rbx
	mov rdx, rbx
	cmovb rdx, r13
	mov rsi, r14
	call memcmp
	xor ecx, ecx
	cmp rbx, r13
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	add r15, -64
	test cl, cl
	je .L4cf33
.L4cf8c:
	add r15, 64
.L4cf90:
	mov rbx, r12
	mov qword ptr [rbp - 192], r15
	cmp r12, r15
	jae .L4d08c
	mov qword ptr [rbp - 216], r12
.L4cfaa:
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 208]
	call swap_named_records
	mov rbx, qword ptr [rbp - 256]
	add rbx, 64
.L4cfc8:
	mov qword ptr [rbp - 256], rbx
	movzx r12d, byte ptr [rbx]
	test r12b, 1
	je .L4cfe3
	mov r12, qword ptr [rbx + 8]
	mov rdi, qword ptr [rbx + 16]
	jmp .L4cfea
.L4cfe3:
	shr r12d
	lea rdi, [rbx + 1]
.L4cfea:
	cmp r13, r12
	mov rdx, r12
	cmovb rdx, r13
	mov rsi, r14
	call memcmp
	xor ecx, ecx
	cmp r12, r13
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	add rbx, 64
	test cl, cl
	jne .L4cfc8
	mov r12, qword ptr [rbp - 208]
	add rbx, -64
	add r12, -64
.L4d025:
	mov qword ptr [rbp - 208], r12
	movzx r15d, byte ptr [r12]
	test r15b, 1
	je .L4d043
	mov r15, qword ptr [r12 + 8]
	mov rdi, qword ptr [r12 + 16]
	jmp .L4d04b
.L4d043:
	shr r15d
	lea rdi, [r12 + 1]
.L4d04b:
	cmp r13, r15
	mov rdx, r15
	cmovb rdx, r13
	mov rsi, r14
	call memcmp
	xor ecx, ecx
	cmp r15, r13
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	add r12, -64
	cmp cl, 1
	jne .L4d025
	add r12, 64
	cmp rbx, r12
	jb .L4cfaa
	mov r12, qword ptr [rbp - 216]
.L4d08c:
	lea r14, [rbx - 64]
	mov r15, qword ptr [rbp - 72]
	cmp r14, r15
	je .L4d0dc
	test byte ptr [r15], 1
	je .L4d0a8
	mov rdi, qword ptr [r15 + 16]
	call operator_delete
.L4d0a8:
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [r15 + 16], rax
	movups xmm0, xmmword ptr [r14]
	movups xmmword ptr [r15], xmm0
	mov word ptr [rbx - 64], 0
	lea rsi, [rbx - 40]
	mov rdi, qword ptr [rbp - 168]
	call move_assign_vector_in_sort
	movups xmm0, xmmword ptr [rbx - 16]
	mov rax, qword ptr [rbp - 224]
	movups xmmword ptr [rax], xmm0
.L4d0dc:
	test byte ptr [r14], 1
	je .L4d0eb
	mov rdi, qword ptr [rbx - 48]
	call operator_delete
.L4d0eb:
	mov rax, qword ptr [rbp - 144]
	mov qword ptr [r14 + 16], rax
	movaps xmm0, xmmword ptr [rbp - 160]
	movups xmmword ptr [r14], xmm0
	mov word ptr [rbp - 160], 0
	mov rdi, qword ptr [rbx - 40]
	test rdi, rdi
	je .L4d123
	mov qword ptr [rbx - 32], rdi
	call operator_delete
	xorps xmm0, xmm0
	movups xmmword ptr [rbx - 32], xmm0
.L4d123:
	movaps xmm0, xmmword ptr [rbp - 288]
	movlps qword ptr [rbx - 40], xmm0
	mov rax, qword ptr [rbp - 128]
	mov qword ptr [rbx - 32], rax
	mov rax, qword ptr [rbp - 120]
	mov qword ptr [rbx - 24], rax
	lea rax, [rbp - 112]
	movups xmm0, xmmword ptr [rax]
	movups xmmword ptr [rbx - 16], xmm0
	cmp r12, qword ptr [rbp - 192]
	jae .L4d17d
.L4d152:
	mov eax, dword ptr [rbp - 64]
	and al, 1
	mov rdi, qword ptr [rbp - 80]
	movzx ecx, al
	mov rsi, r14
	mov r14, qword ptr [rbp - 56]
	mov rdx, r14
	call .L4cc4a
	mov qword ptr [rbp - 80], rbx
	mov dword ptr [rbp - 64], 0
	jmp .L4d55d
.L4d17d:
	mov rdi, qword ptr [rbp - 80]
	mov rsi, r14
	call insertion_sort_named_records
	mov r15d, eax
	mov rsi, qword ptr [rbp - 88]
	mov rdi, rbx
	call insertion_sort_named_records
	test al, al
	je .L4d24d
	test r15b, r15b
	jne .L4e4bc
	mov qword ptr [rbp - 88], r14
	mov rbx, qword ptr [rbp - 80]
	jmp .L4d559
.L4d1b6:
	mov qword ptr [rbp - 208], r12
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [rbp - 144], rax
	movups xmm0, xmmword ptr [r15]
	movaps xmmword ptr [rbp - 160], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [r15], xmm0
	xor ecx, ecx
	mov qword ptr [r15 + 16], rcx
	movups xmm1, xmmword ptr [r15 + 24]
	movaps xmmword ptr [rbp - 192], xmm1
	movups xmmword ptr [rbp - 136], xmm1
	mov rax, qword ptr [r15 + 40]
	mov qword ptr [rbp - 120], rax
	mov qword ptr [r15 + 40], rcx
	movups xmmword ptr [r15 + 24], xmm0
	movups xmm0, xmmword ptr [r15 + 48]
	lea rax, [rbp - 112]
	movups xmmword ptr [rax], xmm0
	movzx eax, byte ptr [r12 - 64]
	lea rsi, [r12 - 63]
	mov r14d, eax
	shr r14d
	test al, 1
	cmovne rsi, qword ptr [r12 - 48]
	cmovne r14, qword ptr [r12 - 56]
	movzx r13d, byte ptr [rbp - 160]
	test r13b, 1
	je .L4d263
	mov r13, qword ptr [rbp - 152]
	mov rbx, qword ptr [rbp - 144]
	jmp .L4d26d
.L4d24d:
	test r15b, r15b
	je .L4d152
	jmp .L4d555
.L4d25b:
	mov r15, rax
	jmp .L4cf90
.L4d263:
	shr r13d
	lea rbx, [rbp - 159]
.L4d26d:
	cmp r14, r13
	mov rdx, r13
	cmovb rdx, r14
	mov rdi, rbx
	call memcmp
	xor ecx, ecx
	cmp r13, r14
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	test cl, cl
	je .L4d2f1
	mov rax, qword ptr [rbp - 72]
	lea r14, [rax + 64]
.L4d29d:
	mov qword ptr [rbp - 256], r14
	movzx eax, byte ptr [r14]
	lea rsi, [r14 + 1]
	mov r15d, eax
	shr r15d
	test al, 1
	cmovne rsi, qword ptr [r14 + 16]
	cmovne r15, qword ptr [r14 + 8]
	mov rdx, r15
	cmp r15, r13
	jb .L4d2c9
	mov rdx, r13
.L4d2c9:
	mov rdi, rbx
	call memcmp
	xor ecx, ecx
	cmp r13, r15
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	add r14, 64
	test cl, cl
	je .L4d29d
	add r14, -64
	jmp .L4d34f
.L4d2f1:
	mov rax, qword ptr [rbp - 72]
	add rax, 64
.L4d2f9:
	mov r14, rax
	mov qword ptr [rbp - 256], rax
	cmp rax, r12
	jae .L4d34f
	movzx eax, byte ptr [r14]
	lea rsi, [r14 + 1]
	mov r15d, eax
	shr r15d
	test al, 1
	cmovne rsi, qword ptr [r14 + 16]
	cmovne r15, qword ptr [r14 + 8]
	mov rdx, r15
	cmp r15, r13
	jb .L4d32d
	mov rdx, r13
.L4d32d:
	mov rdi, rbx
	call memcmp
	xor ecx, ecx
	cmp r13, r15
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	lea rax, [r14 + 64]
	test cl, cl
	je .L4d2f9
.L4d34f:
	cmp r14, r12
	jae .L4d3ae
	add r12, -64
.L4d358:
	mov qword ptr [rbp - 208], r12
	movzx eax, byte ptr [r12]
	lea rsi, [r12 + 1]
	mov r15d, eax
	shr r15d
	test al, 1
	cmovne rsi, qword ptr [r12 + 16]
	cmovne r15, qword ptr [r12 + 8]
	mov rdx, r15
	cmp r15, r13
	jb .L4d388
	mov rdx, r13
.L4d388:
	mov rdi, rbx
	call memcmp
	xor ecx, ecx
	cmp r13, r15
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	add r12, -64
	test cl, cl
	jne .L4d358
	add r12, 64
.L4d3ae:
	cmp r14, r12
	jae .L4d48e
.L4d3b7:
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 208]
	call swap_named_records
	mov r14, qword ptr [rbp - 256]
	add r14, 64
.L4d3d5:
	mov qword ptr [rbp - 256], r14
	movzx eax, byte ptr [r14]
	lea rsi, [r14 + 1]
	mov r15d, eax
	shr r15d
	test al, 1
	cmovne rsi, qword ptr [r14 + 16]
	cmovne r15, qword ptr [r14 + 8]
	mov rdx, r15
	cmp r15, r13
	jb .L4d401
	mov rdx, r13
.L4d401:
	mov rdi, rbx
	call memcmp
	xor ecx, ecx
	cmp r13, r15
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	add r14, 64
	cmp cl, 1
	jne .L4d3d5
	mov r15, qword ptr [rbp - 208]
	add r14, -64
	add r15, -64
.L4d433:
	mov qword ptr [rbp - 208], r15
	movzx eax, byte ptr [r15]
	lea rsi, [r15 + 1]
	mov r12d, eax
	shr r12d
	test al, 1
	cmovne rsi, qword ptr [r15 + 16]
	cmovne r12, qword ptr [r15 + 8]
	mov rdx, r12
	cmp r12, r13
	jb .L4d45f
	mov rdx, r13
.L4d45f:
	mov rdi, rbx
	call memcmp
	xor ecx, ecx
	cmp r13, r12
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	add r15, -64
	test cl, cl
	jne .L4d433
	add r15, 64
	cmp r14, r15
	jb .L4d3b7
.L4d48e:
	lea rbx, [r14 - 64]
	mov r12, qword ptr [rbp - 72]
	cmp rbx, r12
	je .L4d4e0
	test byte ptr [r12], 1
	je .L4d4ac
	mov rdi, qword ptr [r12 + 16]
	call operator_delete
.L4d4ac:
	lea rdi, [r12 + 24]
	lea r15, [r12 + 48]
	mov rax, qword ptr [rbx + 16]
	mov qword ptr [r12 + 16], rax
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [r12], xmm0
	mov word ptr [r14 - 64], 0
	lea rsi, [r14 - 40]
	call move_assign_vector_in_sort
	movups xmm0, xmmword ptr [r14 - 16]
	movups xmmword ptr [r15], xmm0
.L4d4e0:
	test byte ptr [rbx], 1
	je .L4d4ee
	mov rdi, qword ptr [r14 - 48]
	call operator_delete
.L4d4ee:
	mov rax, qword ptr [rbp - 144]
	mov qword ptr [rbx + 16], rax
	movaps xmm0, xmmword ptr [rbp - 160]
	movups xmmword ptr [rbx], xmm0
	mov word ptr [rbp - 160], 0
	mov rdi, qword ptr [r14 - 40]
	test rdi, rdi
	je .L4d526
	mov qword ptr [r14 - 32], rdi
	call operator_delete
	xorps xmm0, xmm0
	movups xmmword ptr [r14 - 32], xmm0
.L4d526:
	movaps xmm0, xmmword ptr [rbp - 192]
	movlps qword ptr [r14 - 40], xmm0
	mov rax, qword ptr [rbp - 128]
	mov qword ptr [r14 - 32], rax
	mov rax, qword ptr [rbp - 120]
	mov qword ptr [r14 - 24], rax
	lea rax, [rbp - 112]
	movups xmm0, xmmword ptr [rax]
	movups xmmword ptr [r14 - 16], xmm0
	mov rbx, qword ptr [rbp - 256]
.L4d555:
	mov qword ptr [rbp - 80], rbx
.L4d559:
	mov r14, qword ptr [rbp - 56]
.L4d55d:
	mov r13, qword ptr [rbp - 88]
	jmp .L4cc75
.L4d566:
	lea rax, [rip + jpt_4D574]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	lea rax, [r13 - 64]
	mov qword ptr [rbp - 88], rax
	movzx eax, byte ptr [rbx]
	lea rsi, [rbx + 1]
	mov r14d, eax
	shr r14d
	test al, 1
	cmovne rsi, qword ptr [rbx + 16]
	cmovne r14, qword ptr [rbx + 8]
	movzx ebx, byte ptr [r13 - 64]
	test bl, 1
	je .L4e214
	mov rbx, qword ptr [r13 - 56]
	mov r13, qword ptr [r13 - 48]
	jmp .L4e21a
	lea rsi, [rbx + 64]
	add r13, -64
	mov qword ptr [rbp - 88], r13
	mov rdi, rbx
	mov rdx, r13
	call sort_three_named_records
	jmp .L4e4bc
	lea rsi, [rbx + 64]
	lea rdx, [rbx + 128]
	lea rcx, [rbx + 192]
	add r13, -64
	mov qword ptr [rbp - 88], r13
	mov rdi, rbx
	mov r8, r13
	call sort_five_named_records
	jmp .L4e4bc
	lea rsi, [rbx + 64]
	lea rdx, [rbx + 128]
	add r13, -64
	mov qword ptr [rbp - 88], r13
	mov rdi, rbx
	mov rcx, r13
	call sort_four_named_records
	jmp .L4e4bc
.L4d61b:
	test byte ptr [rbp - 64], 1
	jne .L4e259
	cmp rbx, r13
	je .L4e4bc
	lea rax, [rbx + 64]
	cmp rax, r13
	je .L4e4bc
	lea r12, [rbx + 24]
	mov qword ptr [rbp - 232], r13
.L4d646:
	movzx ecx, byte ptr [rbx]
	lea rsi, [rbx + 1]
	mov r15d, ecx
	shr r15d
	test cl, 1
	cmovne rsi, qword ptr [rbx + 16]
	cmovne r15, qword ptr [rbx + 8]
	mov r14, rax
	movzx r13d, byte ptr [rbx + 64]
	test r13b, 1
	je .L4d678
	mov r13, qword ptr [rbx + 72]
	mov rdi, qword ptr [rbx + 80]
	jmp .L4d67f
.L4d678:
	shr r13d
	lea rdi, [rbx + 65]
.L4d67f:
	cmp r15, r13
	mov rdx, r13
	cmovb rdx, r15
	call memcmp
	xor ecx, ecx
	cmp r13, r15
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4d825
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [rbp - 144], rax
	movups xmm0, xmmword ptr [r14]
	movaps xmmword ptr [rbp - 160], xmm0
	xorps xmm1, xmm1
	movups xmmword ptr [r14], xmm1
	xor ecx, ecx
	mov qword ptr [r14 + 16], rcx
	movups xmm0, xmmword ptr [rbx + 88]
	movups xmmword ptr [rbp - 136], xmm0
	mov rax, qword ptr [rbx + 104]
	mov qword ptr [rbp - 120], rax
	mov qword ptr [rbx + 104], rcx
	movups xmmword ptr [rbx + 88], xmm1
	movups xmm0, xmmword ptr [rbx + 112]
	lea rax, [rbp - 112]
	movups xmmword ptr [rax], xmm0
	movzx r13d, byte ptr [rbp - 160]
	test r13b, 1
	mov qword ptr [rbp - 72], r14
	je .L4d714
	mov r13, qword ptr [rbp - 152]
	mov r15, qword ptr [rbp - 144]
	jmp .L4d71e
.L4d714:
	shr r13d
	lea r15, [rbp - 159]
.L4d71e:
	mov rbx, r12
.L4d721:
	test byte ptr [rbx + 40], 1
	je .L4d730
	mov rdi, qword ptr [rbx + 56]
	call operator_delete
.L4d730:
	lea rax, [rbx + 40]
	lea rcx, [rbx - 24]
	mov rdx, qword ptr [rcx + 16]
	mov qword ptr [rax + 16], rdx
	movups xmm0, xmmword ptr [rcx]
	movups xmmword ptr [rax], xmm0
	mov word ptr [rbx - 24], 0
	lea rdi, [rbx + 64]
	mov rsi, rbx
	call move_assign_vector_in_sort
	movups xmm0, xmmword ptr [rbx + 24]
	movups xmmword ptr [rbx + 88], xmm0
	movzx eax, byte ptr [rbx - 88]
	lea rsi, [rbx - 87]
	mov r14d, eax
	shr r14d
	test al, 1
	cmovne rsi, qword ptr [rbx - 72]
	cmovne r14, qword ptr [rbx - 80]
	mov rdx, r14
	cmp r14, r13
	jb .L4d785
	mov rdx, r13
.L4d785:
	mov rdi, r15
	call memcmp
	xor ecx, ecx
	cmp r13, r14
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	add rbx, -64
	test cl, cl
	jne .L4d721
	test byte ptr [rbx + 40], 1
	je .L4d7ba
	mov rdi, qword ptr [rbx + 56]
	call operator_delete
.L4d7ba:
	lea rax, [rbx + 40]
	lea r14, [rbx + 64]
	mov rcx, qword ptr [rbp - 144]
	mov qword ptr [rax + 16], rcx
	movaps xmm0, xmmword ptr [rbp - 160]
	movups xmmword ptr [rax], xmm0
	mov word ptr [rbp - 160], 0
	mov rdi, qword ptr [r14]
	test rdi, rdi
	je .L4d800
	mov qword ptr [rbx + 72], rdi
	call operator_delete
	xorps xmm0, xmm0
	movups xmmword ptr [r14], xmm0
	mov qword ptr [r14 + 16], 0
.L4d800:
	lea rax, [rbx + 88]
	movups xmm0, xmmword ptr [rbp - 136]
	movups xmmword ptr [rbx + 64], xmm0
	mov rcx, qword ptr [rbp - 120]
	mov qword ptr [rbx + 80], rcx
	lea rcx, [rbp - 112]
	movups xmm0, xmmword ptr [rcx]
	movups xmmword ptr [rax], xmm0
	mov r14, qword ptr [rbp - 72]
.L4d825:
	lea rax, [r14 + 64]
	add r12, 64
	mov rbx, r14
	mov r13, qword ptr [rbp - 232]
	cmp rax, r13
	jne .L4d646
	jmp .L4e4bc
.L4d845:
	cmp rbx, r13
	mov rax, qword ptr [rbp - 72]
	je .L4e4bc
	mov qword ptr [rbp - 232], r13
	lea rcx, [rax - 2]
	shr rcx
	mov rax, rcx
	mov qword ptr [rbp - 56], rcx
.L4d867:
	cmp qword ptr [rbp - 56], rax
	jl .L4dc12
	lea rcx, [2*rax + 1]
	mov r13, rcx
	shl r13, 6
	add r13, rbx
	lea rdx, [2*rax + 2]
	cmp rdx, qword ptr [rbp - 72]
	mov qword ptr [rbp - 264], rax
	mov qword ptr [rbp - 64], rcx
	jge .L4d8d9
	movzx eax, byte ptr [r13 + 64]
	lea rsi, [r13 + 65]
	mov r12d, eax
	shr r12d
	mov dword ptr [rbp - 288], eax
	test al, 1
	cmovne rsi, qword ptr [r13 + 80]
	cmovne r12, qword ptr [r13 + 72]
	movzx r14d, byte ptr [r13]
	test r14b, 1
	mov qword ptr [rbp - 192], rdx
	je .L4d8df
	mov r15, qword ptr [r13 + 8]
	mov rdi, qword ptr [r13 + 16]
	jmp .L4d8e9
.L4d8d9:
	mov cl, byte ptr [r13]
	jmp .L4d941
.L4d8df:
	mov r15d, r14d
	shr r15d
	lea rdi, [r13 + 1]
.L4d8e9:
	lea rax, [r13 + 64]
	mov qword ptr [rbp - 168], rax
	cmp r12, r15
	mov rdx, r15
	cmovb rdx, r12
	call memcmp
	xor ecx, ecx
	cmp r15, r12
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	test dl, dl
	cmovne r14d, dword ptr [rbp - 288]
	cmovne r13, qword ptr [rbp - 168]
	mov rax, qword ptr [rbp - 64]
	cmovne rax, qword ptr [rbp - 192]
	mov qword ptr [rbp - 64], rax
	mov rax, qword ptr [rbp - 264]
	mov ecx, r14d
.L4d941:
	mov rdx, rax
	shl rdx, 6
	lea r14, [rbx + rdx]
	movzx eax, byte ptr [r14]
	lea rsi, [r14 + 1]
	mov r15d, eax
	shr r15d
	test al, 1
	cmovne rsi, qword ptr [r14 + 16]
	cmovne r15, qword ptr [r14 + 8]
	test cl, 1
	mov qword ptr [rbp - 192], rdx
	je .L4d97c
	mov r12, qword ptr [r13 + 8]
	mov rdi, qword ptr [r13 + 16]
	jmp .L4d986
.L4d97c:
	shr cl
	lea rdi, [r13 + 1]
	movzx r12d, cl
.L4d986:
	cmp r15, r12
	mov rdx, r12
	cmovb rdx, r15
	call memcmp
	xor ecx, ecx
	cmp r12, r15
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	test dl, dl
	mov rax, qword ptr [rbp - 264]
	jne .L4dc12
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [rbp - 144], rax
	movups xmm0, xmmword ptr [r14]
	movaps xmmword ptr [rbp - 160], xmm0
	xorps xmm1, xmm1
	movups xmmword ptr [r14], xmm1
	xor ecx, ecx
	mov qword ptr [r14 + 16], rcx
	mov rdx, qword ptr [rbp - 192]
	movups xmm0, xmmword ptr [rbx + rdx + 24]
	movups xmmword ptr [rbp - 136], xmm0
	mov rax, qword ptr [rbx + rdx + 40]
	mov qword ptr [rbp - 120], rax
	mov qword ptr [rbx + rdx + 40], rcx
	movups xmmword ptr [rbx + rdx + 24], xmm1
	movups xmm0, xmmword ptr [rbx + rdx + 48]
	lea rax, [rbp - 112]
	movups xmmword ptr [rax], xmm0
	mov r12, qword ptr [rbp - 64]
.L4da0f:
	mov r15, r13
	test byte ptr [r14], 1
	je .L4da21
	mov rdi, qword ptr [r14 + 16]
	call operator_delete
.L4da21:
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [r14 + 16], rax
	movups xmm0, xmmword ptr [r15]
	movups xmmword ptr [r14], xmm0
	mov word ptr [r15], 0
	lea rdi, [r14 + 24]
	lea rsi, [r15 + 24]
	mov qword ptr [rbp - 192], rsi
	call move_assign_vector_in_sort
	movups xmm0, xmmword ptr [r15 + 48]
	movups xmmword ptr [r14 + 48], xmm0
	cmp qword ptr [rbp - 56], r12
	jl .L4db9d
	lea rax, [2*r12 + 1]
	mov r13, rax
	shl r13, 6
	add r13, rbx
	lea rcx, [2*r12 + 2]
	cmp rcx, qword ptr [rbp - 72]
	mov qword ptr [rbp - 64], r15
	jge .L4dac8
	movzx edx, byte ptr [r13 + 64]
	lea rsi, [r13 + 65]
	mov r12d, edx
	shr r12d
	mov dword ptr [rbp - 224], edx
	test dl, 1
	cmovne rsi, qword ptr [r13 + 80]
	cmovne r12, qword ptr [r13 + 72]
	movzx r14d, byte ptr [r13]
	test r14b, 1
	mov qword ptr [rbp - 288], rax
	mov qword ptr [rbp - 168], rcx
	je .L4dad1
	mov r15, qword ptr [r13 + 8]
	mov rdi, qword ptr [r13 + 16]
	jmp .L4dadb
.L4dac8:
	mov r14b, byte ptr [r13]
	mov r12, rax
	jmp .L4db28
.L4dad1:
	mov r15d, r14d
	shr r15d
	lea rdi, [r13 + 1]
.L4dadb:
	lea rax, [r13 + 64]
	mov qword ptr [rbp - 216], rax
	cmp r12, r15
	mov rdx, r15
	cmovb rdx, r12
	call memcmp
	xor ecx, ecx
	cmp r15, r12
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	test dl, dl
	cmovne r14d, dword ptr [rbp - 224]
	cmovne r13, qword ptr [rbp - 216]
	mov r12, qword ptr [rbp - 288]
	cmovne r12, qword ptr [rbp - 168]
.L4db28:
	movzx eax, byte ptr [rbp - 160]
	mov r15d, eax
	shr r15d
	test al, 1
	mov rsi, qword ptr [rbp - 144]
	lea rax, [rbp - 159]
	cmove rsi, rax
	cmovne r15, qword ptr [rbp - 152]
	test r14b, 1
	je .L4db61
	mov r14, qword ptr [r13 + 8]
	mov rdi, qword ptr [r13 + 16]
	jmp .L4db6c
.L4db61:
	shr r14b
	lea rdi, [r13 + 1]
	movzx r14d, r14b
.L4db6c:
	cmp r15, r14
	mov rdx, r14
	cmovb rdx, r15
	call memcmp
	xor ecx, ecx
	cmp r14, r15
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	mov r15, qword ptr [rbp - 64]
	mov r14, r15
	cmp cl, 1
	jne .L4da0f
.L4db9d:
	test byte ptr [r15], 1
	je .L4dbac
	mov rdi, qword ptr [r15 + 16]
	call operator_delete
.L4dbac:
	mov rax, qword ptr [rbp - 144]
	mov qword ptr [r15 + 16], rax
	movaps xmm0, xmmword ptr [rbp - 160]
	movups xmmword ptr [r15], xmm0
	mov rdi, qword ptr [r15 + 24]
	test rdi, rdi
	je .L4dbe9
	mov qword ptr [r15 + 32], rdi
	call operator_delete
	xorps xmm0, xmm0
	mov rax, qword ptr [rbp - 192]
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
.L4dbe9:
	lea rax, [r15 + 48]
	movups xmm0, xmmword ptr [rbp - 136]
	movups xmmword ptr [r15 + 24], xmm0
	mov rcx, qword ptr [rbp - 120]
	mov qword ptr [r15 + 40], rcx
	lea rcx, [rbp - 112]
	movups xmm0, xmmword ptr [rcx]
	movups xmmword ptr [rax], xmm0
	mov rax, qword ptr [rbp - 264]
.L4dc12:
	sub rax, 1
	jae .L4d867
	lea rax, [rbx + 2]
	mov qword ptr [rbp - 320], rax
	lea rax, [rbx + 24]
	mov qword ptr [rbp - 312], rax
	lea rax, [rbx + 48]
	mov qword ptr [rbp - 304], rax
	mov rax, qword ptr [rbp - 232]
	mov rdx, qword ptr [rbp - 72]
.L4dc48:
	mov qword ptr [rbp - 264], rax
	mov al, byte ptr [rbx]
	mov byte ptr [rbp - 41], al
	mov al, byte ptr [rbx + 1]
	mov byte ptr [rbp - 42], al
	mov rcx, qword ptr [rbp - 320]
	mov rax, qword ptr [rcx]
	mov rcx, qword ptr [rcx + 6]
	mov qword ptr [rbp - 202], rcx
	mov qword ptr [rbp - 208], rax
	mov rax, qword ptr [rbx + 16]
	mov qword ptr [rbp - 296], rax
	mov rax, qword ptr [rbx + 24]
	mov qword ptr [rbp - 168], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	mov ecx, 0
	mov qword ptr [rbx + 16], rcx
	mov rax, qword ptr [rbx + 32]
	mov qword ptr [rbp - 216], rax
	mov rax, qword ptr [rbx + 40]
	mov qword ptr [rbp - 224], rax
	mov rax, qword ptr [rbp - 312]
	mov qword ptr [rax + 16], rcx
	movups xmmword ptr [rax], xmm0
	mov rax, qword ptr [rbp - 304]
	movups xmm0, xmmword ptr [rax]
	movaps xmmword ptr [rbp - 256], xmm0
	lea rax, [rdx - 2]
	shr rax
	mov qword ptr [rbp - 64], rax
	mov r12, rbx
	xor r13d, r13d
	mov qword ptr [rbp - 72], rdx
.L4dce5:
	mov r15, r13
	shl r15, 6
	lea r14, [r12 + r15]
	add r14, 64
	lea rdi, [2*r13 + 2]
	lea rcx, [2*r13 + 1]
	cmp rdi, rdx
	jge .L4dda5
	mov qword ptr [rbp - 56], r14
	add r15, r12
	movzx eax, byte ptr [r15 + 128]
	lea rsi, [r15 + 129]
	mov r14d, eax
	shr r14d
	test al, 1
	cmovne rsi, qword ptr [r15 + 144]
	cmovne r14, qword ptr [r15 + 136]
	movzx r13d, byte ptr [r15 + 64]
	test r13b, 1
	mov qword ptr [rbp - 192], rcx
	mov qword ptr [rbp - 288], rdi
	je .L4dd5e
	mov r13, qword ptr [r15 + 72]
	mov rdi, qword ptr [r15 + 80]
	jmp .L4dd65
.L4dd5e:
	shr r13d
	lea rdi, [r15 + 65]
.L4dd65:
	cmp r14, r13
	mov rdx, r13
	cmovb rdx, r14
	call memcmp
	xor ecx, ecx
	cmp r13, r14
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	test dl, dl
	jne .L4dd97
	mov r14, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 192]
	jmp .L4dda5
.L4dd97:
	sub r15, -128
	mov r14, r15
	mov rcx, qword ptr [rbp - 288]
.L4dda5:
	mov r13, rcx
	test byte ptr [r12], 1
	je .L4ddb9
	mov rdi, qword ptr [r12 + 16]
	call operator_delete
.L4ddb9:
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [r12 + 16], rax
	movups xmm0, xmmword ptr [r14]
	movups xmmword ptr [r12], xmm0
	mov word ptr [r14], 0
	lea rdi, [r12 + 24]
	lea r15, [r14 + 24]
	mov rsi, r15
	call move_assign_vector_in_sort
	movups xmm0, xmmword ptr [r14 + 48]
	movups xmmword ptr [r12 + 48], xmm0
	mov r12, r14
	cmp r13, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 72]
	jle .L4dce5
	lea rax, [r14 + 48]
	mov qword ptr [rbp - 192], rax
	mov rcx, r14
	mov r12, qword ptr [rbp - 264]
	lea r14, [r12 - 64]
	mov al, byte ptr [rcx]
	mov qword ptr [rbp - 56], rcx
	cmp rcx, r14
	mov qword ptr [rbp - 232], r14
	je .L4e16f
	test al, 1
	je .L4de3f
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rax + 16]
	call operator_delete
.L4de3f:
	mov rax, qword ptr [r14 + 16]
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rcx + 16], rax
	movups xmm0, xmmword ptr [r14]
	movups xmmword ptr [rcx], xmm0
	mov word ptr [r12 - 64], 0
	lea rsi, [r12 - 40]
	mov rdi, r15
	call move_assign_vector_in_sort
	movups xmm0, xmmword ptr [r12 - 16]
	mov rax, qword ptr [rbp - 192]
	movups xmmword ptr [rax], xmm0
	test byte ptr [r12 - 64], 1
	je .L4de89
	mov rdi, qword ptr [r12 - 48]
	call operator_delete
.L4de89:
	mov al, byte ptr [rbp - 41]
	mov byte ptr [r12 - 64], al
	mov al, byte ptr [rbp - 42]
	mov byte ptr [r12 - 63], al
	mov rax, qword ptr [rbp - 208]
	mov rcx, qword ptr [rbp - 202]
	mov qword ptr [r12 - 62], rax
	mov qword ptr [r12 - 56], rcx
	mov rax, qword ptr [rbp - 296]
	mov qword ptr [r12 - 48], rax
	mov rdi, qword ptr [r12 - 40]
	test rdi, rdi
	je .L4ded1
	mov qword ptr [r12 - 32], rdi
	call operator_delete
.L4ded1:
	lea rax, [r12 - 16]
	mov rcx, qword ptr [rbp - 56]
	lea r13, [rcx + 64]
	mov rdx, qword ptr [rbp - 168]
	mov qword ptr [r12 - 40], rdx
	mov rdx, qword ptr [rbp - 216]
	mov qword ptr [r12 - 32], rdx
	mov rdx, qword ptr [rbp - 224]
	mov qword ptr [r12 - 24], rdx
	movaps xmm0, xmmword ptr [rbp - 256]
	movups xmmword ptr [rax], xmm0
	sub r13, rbx
	sar r13, 6
	cmp r13, 2
	jl .L4e1f6
	lea rsi, [rcx + 1]
	add r13, -2
	shr r13
	mov rdx, r13
	shl rdx, 6
	movzx eax, byte ptr [rcx]
	mov r14d, eax
	shr r14d
	test al, 1
	mov rax, qword ptr [rbp - 56]
	cmovne rsi, qword ptr [rax + 16]
	mov rax, qword ptr [rbp - 56]
	cmovne r14, qword ptr [rax + 8]
	mov qword ptr [rbp - 64], rdx
	lea rdi, [rbx + rdx]
	inc rdi
	movzx eax, byte ptr [rdi - 1]
	mov r12d, eax
	shr r12d
	test al, 1
	cmovne r12, qword ptr [rdi + 7]
	cmovne rdi, qword ptr [rdi + 15]
	cmp r14, r12
	mov rdx, r12
	cmovb rdx, r14
	call memcmp
	xor ecx, ecx
	cmp r12, r14
	mov r14, qword ptr [rbp - 56]
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4e1f6
	mov rdx, qword ptr [rbp - 64]
	add rdx, rbx
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [rbp - 144], rax
	movups xmm0, xmmword ptr [r14]
	movaps xmmword ptr [rbp - 160], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [r14], xmm0
	xor eax, eax
	mov qword ptr [r14 + 16], rax
	mov rcx, qword ptr [r14 + 24]
	mov qword ptr [rbp - 168], rcx
	mov qword ptr [rbp - 136], rcx
	mov rcx, qword ptr [r14 + 32]
	mov qword ptr [rbp - 224], rcx
	mov qword ptr [rbp - 128], rcx
	mov rcx, qword ptr [r14 + 40]
	mov qword ptr [rbp - 216], rcx
	mov qword ptr [rbp - 120], rcx
	mov qword ptr [r15 + 16], rax
	movups xmmword ptr [r15], xmm0
	mov rax, qword ptr [rbp - 192]
	movups xmm0, xmmword ptr [rax]
	lea rax, [rbp - 112]
	movups xmmword ptr [rax], xmm0
	movzx eax, byte ptr [rbp - 160]
	mov ecx, eax
	shr ecx
	test al, 1
	mov rsi, qword ptr [rbp - 144]
	lea rax, [rbp - 159]
	cmove rsi, rax
	mov qword ptr [rbp - 288], rsi
	cmovne rcx, qword ptr [rbp - 152]
	mov qword ptr [rbp - 192], rcx
.L4e043:
	mov r12, rdx
	test byte ptr [r14], 1
	je .L4e055
	mov rdi, qword ptr [r14 + 16]
	call operator_delete
.L4e055:
	mov rax, qword ptr [r12 + 16]
	mov qword ptr [r14 + 16], rax
	movups xmm0, xmmword ptr [r12]
	movups xmmword ptr [r14], xmm0
	mov word ptr [r12], 0
	lea rdi, [r14 + 24]
	lea rsi, [r12 + 24]
	call move_assign_vector_in_sort
	movups xmm0, xmmword ptr [r12 + 48]
	movups xmmword ptr [r14 + 48], xmm0
	test r13, r13
	je .L4e0fd
	dec r13
	shr r13
	mov rax, r13
	shl rax, 6
	lea rdi, [rbx + rax]
	inc rdi
	movzx ecx, byte ptr [rdi - 1]
	mov r14d, ecx
	shr r14d
	test cl, 1
	cmovne r14, qword ptr [rdi + 7]
	lea rax, [rbx + rax]
	mov qword ptr [rbp - 64], rax
	cmovne rdi, qword ptr [rdi + 15]
	mov r15, qword ptr [rbp - 192]
	cmp r15, r14
	mov rdx, r14
	cmovb rdx, r15
	mov rsi, qword ptr [rbp - 288]
	call memcmp
	xor ecx, ecx
	cmp r14, r15
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	mov rdx, qword ptr [rbp - 64]
	mov r14, r12
	test cl, cl
	jne .L4e043
.L4e0fd:
	test byte ptr [r12], 1
	je .L4e10e
	mov rdi, qword ptr [r12 + 16]
	call operator_delete
.L4e10e:
	mov rax, qword ptr [rbp - 144]
	mov qword ptr [r12 + 16], rax
	movaps xmm0, xmmword ptr [rbp - 160]
	movups xmmword ptr [r12], xmm0
	mov rdi, qword ptr [r12 + 24]
	test rdi, rdi
	je .L4e13a
	mov qword ptr [r12 + 32], rdi
	call operator_delete
.L4e13a:
	lea rax, [r12 + 48]
	mov rcx, qword ptr [rbp - 168]
	mov qword ptr [r12 + 24], rcx
	mov rcx, qword ptr [rbp - 224]
	mov qword ptr [r12 + 32], rcx
	mov rcx, qword ptr [rbp - 216]
	mov qword ptr [r12 + 40], rcx
	lea rcx, [rbp - 112]
	movups xmm0, xmmword ptr [rcx]
	jmp .L4e1f3
.L4e16f:
	test al, 1
	je .L4e180
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rax + 16]
	call operator_delete
.L4e180:
	mov r14, qword ptr [rbp - 56]
	mov al, byte ptr [rbp - 41]
	mov byte ptr [r14], al
	mov al, byte ptr [rbp - 42]
	mov byte ptr [r14 + 1], al
	mov rax, qword ptr [rbp - 208]
	mov rcx, qword ptr [rbp - 202]
	mov qword ptr [r14 + 2], rax
	mov qword ptr [r14 + 8], rcx
	mov rax, qword ptr [rbp - 296]
	mov qword ptr [r14 + 16], rax
	mov rdi, qword ptr [r14 + 24]
	test rdi, rdi
	je .L4e1c4
	mov qword ptr [r14 + 32], rdi
	call operator_delete
.L4e1c4:
	mov rax, qword ptr [rbp - 168]
	mov qword ptr [r14 + 24], rax
	mov rax, qword ptr [rbp - 216]
	mov qword ptr [r14 + 32], rax
	mov rax, qword ptr [rbp - 224]
	mov qword ptr [r14 + 40], rax
	movaps xmm0, xmmword ptr [rbp - 256]
	mov rax, qword ptr [rbp - 192]
.L4e1f3:
	movups xmmword ptr [rax], xmm0
.L4e1f6:
	mov rcx, qword ptr [rbp - 72]
	lea rdx, [rcx - 1]
	cmp rcx, 2
	mov rax, qword ptr [rbp - 232]
	jg .L4dc48
	jmp .L4e4bc
.L4e214:
	shr ebx
	add r13, -63
.L4e21a:
	cmp r14, rbx
	mov rdx, rbx
	cmovb rdx, r14
	mov rdi, r13
	call memcmp
	xor ecx, ecx
	cmp rbx, r14
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4e4bc
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 88]
	call swap_named_records
	jmp .L4e4bc
.L4e259:
	cmp rbx, r13
	je .L4e4bc
	lea rax, [rbx + 64]
	cmp rax, r13
	je .L4e4bc
	xor ecx, ecx
	mov qword ptr [rbp - 56], rcx
	mov r14, rbx
	mov qword ptr [rbp - 232], r13
.L4e27f:
	movzx ecx, byte ptr [r14]
	lea rsi, [r14 + 1]
	mov r15d, ecx
	shr r15d
	test cl, 1
	cmovne rsi, qword ptr [r14 + 16]
	cmovne r15, qword ptr [r14 + 8]
	mov qword ptr [rbp - 64], rax
	movzx r12d, byte ptr [r14 + 64]
	test r12b, 1
	je .L4e2b3
	mov r12, qword ptr [r14 + 72]
	mov rdi, qword ptr [r14 + 80]
	jmp .L4e2ba
.L4e2b3:
	shr r12d
	lea rdi, [r14 + 65]
.L4e2ba:
	cmp r15, r12
	mov rdx, r12
	cmovb rdx, r15
	call memcmp
	xor ecx, ecx
	cmp r12, r15
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4e4a6
	mov rdx, qword ptr [rbp - 64]
	mov rax, qword ptr [rdx + 16]
	mov qword ptr [rbp - 144], rax
	movups xmm0, xmmword ptr [rdx]
	movaps xmmword ptr [rbp - 160], xmm0
	xorps xmm1, xmm1
	movups xmmword ptr [rdx], xmm1
	xor ecx, ecx
	mov qword ptr [rdx + 16], rcx
	movups xmm0, xmmword ptr [r14 + 88]
	movups xmmword ptr [rbp - 136], xmm0
	mov rax, qword ptr [r14 + 104]
	mov qword ptr [rbp - 120], rax
	mov qword ptr [r14 + 104], rcx
	movups xmmword ptr [r14 + 88], xmm1
	movups xmm0, xmmword ptr [r14 + 112]
	lea rax, [rbp - 112]
	movups xmmword ptr [rax], xmm0
	movzx r13d, byte ptr [rbp - 160]
	test r13b, 1
	je .L4e350
	mov r13, qword ptr [rbp - 152]
	mov rax, qword ptr [rbp - 144]
	jmp .L4e35a
.L4e350:
	shr r13d
	lea rax, [rbp - 159]
.L4e35a:
	mov qword ptr [rbp - 72], rax
	mov rax, qword ptr [rbp - 56]
.L4e362:
	mov r14, rax
	test byte ptr [rbx + rax + 64], 1
	je .L4e376
	mov rdi, qword ptr [rbx + r14 + 80]
	call operator_delete
.L4e376:
	lea rax, [rbx + r14]
	lea rcx, [rbx + r14]
	add rcx, 64
	mov rdx, qword ptr [rax + 16]
	mov qword ptr [rcx + 16], rdx
	movups xmm0, xmmword ptr [rax]
	movups xmmword ptr [rcx], xmm0
	mov word ptr [rcx - 64], 0
	lea rdi, [rbx + r14]
	add rdi, 88
	lea r15, [rbx + r14]
	add r15, 24
	mov rsi, r15
	call move_assign_vector_in_sort
	movups xmm0, xmmword ptr [r15 + 24]
	movups xmmword ptr [r15 + 88], xmm0
	test r14, r14
	je .L4e41b
	lea rax, [rbx + r14]
	add rax, -63
	movzx ecx, byte ptr [rax - 1]
	mov r12d, ecx
	shr r12d
	test cl, 1
	mov rsi, qword ptr [rax + 15]
	cmovne r12, qword ptr [rax + 7]
	cmove rsi, rax
	mov rdx, r12
	cmp r12, r13
	jb .L4e3ea
	mov rdx, r13
.L4e3ea:
	mov rdi, qword ptr [rbp - 72]
	call memcmp
	xor ecx, ecx
	cmp r13, r12
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	lea rax, [r14 - 64]
	test cl, cl
	jne .L4e362
	lea r12, [rbx + rax]
	add r12, 64
	jmp .L4e41e
.L4e41b:
	mov r12, rbx
.L4e41e:
	test byte ptr [r12], 1
	mov r13, qword ptr [rbp - 232]
	je .L4e436
	mov rdi, qword ptr [r12 + 16]
	call operator_delete
.L4e436:
	mov rax, qword ptr [rbp - 144]
	mov qword ptr [r12 + 16], rax
	movaps xmm0, xmmword ptr [rbp - 160]
	movups xmmword ptr [r12], xmm0
	mov word ptr [rbp - 160], 0
	mov rdi, qword ptr [r15]
	test rdi, rdi
	je .L4e478
	mov qword ptr [r12 + 32], rdi
	call operator_delete
	xorps xmm0, xmm0
	movups xmmword ptr [r15], xmm0
	mov qword ptr [r15 + 16], 0
.L4e478:
	lea rax, [rbx + r14]
	add rax, 48
	mov rcx, qword ptr [rbp - 136]
	mov qword ptr [r15], rcx
	mov rcx, qword ptr [rbp - 128]
	mov qword ptr [r12 + 32], rcx
	mov rcx, qword ptr [rbp - 120]
	mov qword ptr [r12 + 40], rcx
	lea rcx, [rbp - 112]
	movups xmm0, xmmword ptr [rcx]
	movups xmmword ptr [rax], xmm0
.L4e4a6:
	mov r14, qword ptr [rbp - 64]
	lea rax, [r14 + 64]
	add qword ptr [rbp - 56], 64
	cmp rax, r13
	jne .L4e27f
.L4e4bc:
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sort_named_records, . - sort_named_records
.endif

// Swaps two 64-byte records.
.ifndef FROM_C_swap_named_records
	.section .text.swap_named_records,"ax",@progbits
	.globl swap_named_records
	.type swap_named_records,@function
swap_named_records:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r14, qword ptr [rdi]
	mov rbx, qword ptr [rsi]
	mov r15b, byte ptr [r14]
	mov r12b, byte ptr [r14 + 1]
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rbp - 50], rax
	mov rax, qword ptr [r14 + 2]
	mov qword ptr [rbp - 56], rax
	mov r13, qword ptr [r14 + 16]
	xorps xmm0, xmm0
	movups xmmword ptr [r14], xmm0
	xor eax, eax
	mov qword ptr [r14 + 16], rax
	lea rdi, [r14 + 24]
	movups xmm1, xmmword ptr [r14 + 24]
	movaps xmmword ptr [rbp - 80], xmm1
	mov rcx, qword ptr [r14 + 40]
	mov qword ptr [rbp - 64], rcx
	movups xmmword ptr [r14 + 24], xmm0
	mov qword ptr [r14 + 40], rax
	movups xmm0, xmmword ptr [r14 + 48]
	movaps xmmword ptr [rbp - 96], xmm0
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [r14], xmm0
	mov rax, qword ptr [rbx + 16]
	mov qword ptr [r14 + 16], rax
	mov word ptr [rbx], 0
	lea rsi, [rbx + 24]
	call move_assign_vector_in_sort
	movups xmm0, xmmword ptr [rbx + 48]
	movups xmmword ptr [r14 + 48], xmm0
	test byte ptr [rbx], 1
	je .L4e568
	mov rdi, qword ptr [rbx + 16]
	call operator_delete
.L4e568:
	lea r14, [rbx + 48]
	mov byte ptr [rbx], r15b
	mov byte ptr [rbx + 1], r12b
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 50]
	mov qword ptr [rbx + 2], rax
	mov qword ptr [rbx + 8], rcx
	mov qword ptr [rbx + 16], r13
	mov rdi, qword ptr [rbx + 24]
	test rdi, rdi
	je .L4e599
	mov qword ptr [rbx + 32], rdi
	call operator_delete
.L4e599:
	movaps xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [rbx + 24], xmm0
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbx + 40], rax
	movaps xmm0, xmmword ptr [rbp - 96]
	movups xmmword ptr [r14], xmm0
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size swap_named_records, . - swap_named_records
.endif

// Sorts five records by name with compares and swaps.
.ifndef FROM_C_sort_five_named_records
	.section .text.sort_five_named_records,"ax",@progbits
	.globl sort_five_named_records
	.type sort_five_named_records,@function
sort_five_named_records:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r12, r8
	mov r13, rcx
	mov r15, rdx
	mov r14, rsi
	mov qword ptr [rbp - 88], rdi
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 80], r8
	mov qword ptr [rbp - 72], rdi
	call sort_four_named_records
	movzx eax, byte ptr [r13]
	lea rsi, [r13 + 1]
	mov ebx, eax
	shr ebx
	test al, 1
	cmovne rsi, qword ptr [r13 + 16]
	cmovne rbx, qword ptr [r13 + 8]
	movzx r13d, byte ptr [r12]
	test r13b, 1
	je .L4e62a
	mov r13, qword ptr [r12 + 8]
	mov r12, qword ptr [r12 + 16]
	jmp .L4e630
.L4e62a:
	shr r13d
	inc r12
.L4e630:
	cmp rbx, r13
	mov rdx, r13
	cmovb rdx, rbx
	mov rdi, r12
	call memcmp
	xor ecx, ecx
	cmp r13, rbx
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4e7b0
	lea r12, [rbp - 48]
	lea rsi, [rbp - 80]
	mov rdi, r12
	call swap_named_records
	movzx eax, byte ptr [r15]
	lea rsi, [r15 + 1]
	mov r13d, eax
	shr r13d
	test al, 1
	cmovne rsi, qword ptr [r15 + 16]
	cmovne r13, qword ptr [r15 + 8]
	mov rdi, qword ptr [r12]
	movzx ebx, byte ptr [rdi]
	test bl, 1
	je .L4e69d
	mov rbx, qword ptr [rdi + 8]
	mov rdi, qword ptr [rdi + 16]
	jmp .L4e6a2
.L4e69d:
	shr ebx
	inc rdi
.L4e6a2:
	cmp r13, rbx
	mov rdx, rbx
	cmovb rdx, r13
	call memcmp
	xor ecx, ecx
	cmp rbx, r13
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4e7b0
	lea r15, [rbp - 56]
	lea rsi, [rbp - 48]
	mov rdi, r15
	call swap_named_records
	movzx eax, byte ptr [r14]
	lea rsi, [r14 + 1]
	mov r12d, eax
	shr r12d
	test al, 1
	cmovne rsi, qword ptr [r14 + 16]
	cmovne r12, qword ptr [r14 + 8]
	mov rdi, qword ptr [r15]
	movzx ebx, byte ptr [rdi]
	test bl, 1
	je .L4e70b
	mov rbx, qword ptr [rdi + 8]
	mov rdi, qword ptr [rdi + 16]
	jmp .L4e710
.L4e70b:
	shr ebx
	inc rdi
.L4e710:
	cmp r12, rbx
	mov rdx, rbx
	cmovb rdx, r12
	call memcmp
	xor ecx, ecx
	cmp rbx, r12
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4e7b0
	lea r14, [rbp - 64]
	lea rsi, [rbp - 56]
	mov rdi, r14
	call swap_named_records
	mov rcx, qword ptr [rbp - 72]
	movzx eax, byte ptr [rcx]
	lea rsi, [rcx + 1]
	mov r15d, eax
	shr r15d
	test al, 1
	cmovne rsi, qword ptr [rcx + 16]
	cmovne r15, qword ptr [rcx + 8]
	mov rdi, qword ptr [r14]
	movzx ebx, byte ptr [rdi]
	test bl, 1
	je .L4e778
	mov rbx, qword ptr [rdi + 8]
	mov rdi, qword ptr [rdi + 16]
	jmp .L4e77d
.L4e778:
	shr ebx
	inc rdi
.L4e77d:
	cmp r15, rbx
	mov rdx, rbx
	cmovb rdx, r15
	call memcmp
	xor ecx, ecx
	cmp rbx, r15
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4e7b0
	lea rdi, [rbp - 88]
	lea rsi, [rbp - 64]
	call swap_named_records
.L4e7b0:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sort_five_named_records, . - sort_five_named_records
.endif

// Sorts three records by name.
.ifndef FROM_C_sort_three_named_records
	.section .text.sort_three_named_records,"ax",@progbits
	.globl sort_three_named_records
	.type sort_three_named_records,@function
sort_three_named_records:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rdx
	mov rbx, rsi
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 48], rdx
	movzx eax, byte ptr [rdi]
	lea rsi, [rdi + 1]
	mov r12d, eax
	shr r12d
	test al, 1
	cmovne rsi, qword ptr [rdi + 16]
	cmovne r12, qword ptr [rdi + 8]
	movzx r15d, byte ptr [rbx]
	test r15b, 1
	je .L4e80f
	mov r15, qword ptr [rbx + 8]
	mov rbx, qword ptr [rbx + 16]
	jmp .L4e815
.L4e80f:
	shr r15d
	inc rbx
.L4e815:
	cmp r12, r15
	mov rdx, r15
	cmovb rdx, r12
	mov rdi, rbx
	call memcmp
	xor ecx, ecx
	cmp r15, r12
	setb cl
	xor r12d, r12d
	test eax, eax
	sets r12b
	cmove r12d, ecx
	movzx r13d, byte ptr [r14]
	test r13b, 1
	je .L4e850
	mov r13, qword ptr [r14 + 8]
	mov r14, qword ptr [r14 + 16]
	jmp .L4e856
.L4e850:
	shr r13d
	inc r14
.L4e856:
	cmp r15, r13
	mov rdx, r13
	cmovb rdx, r15
	mov rdi, r14
	mov rsi, rbx
	call memcmp
	xor edx, edx
	cmp r13, r15
	setb dl
	xor ecx, ecx
	test eax, eax
	sets cl
	cmove ecx, edx
	test r12b, r12b
	je .L4e8cd
	lea rdi, [rbp - 64]
	test cl, cl
	jne .L4e948
	lea rbx, [rbp - 56]
	mov rsi, rbx
	call swap_named_records
	mov rax, qword ptr [rbx]
	movzx ecx, byte ptr [rax]
	lea rsi, [rax + 1]
	mov ebx, ecx
	shr ebx
	test cl, 1
	cmovne rsi, qword ptr [rax + 16]
	cmovne rbx, qword ptr [rax + 8]
	mov rdi, qword ptr [rbp - 48]
	movzx r14d, byte ptr [rdi]
	test r14b, 1
	je .L4e918
	mov r14, qword ptr [rdi + 8]
	mov rdi, qword ptr [rdi + 16]
	jmp .L4e91e
.L4e8cd:
	test cl, cl
	je .L4e986
	lea rbx, [rbp - 56]
	lea rsi, [rbp - 48]
	mov rdi, rbx
	call swap_named_records
	mov rax, qword ptr [rbp - 64]
	movzx ecx, byte ptr [rax]
	lea rsi, [rax + 1]
	mov r14d, ecx
	shr r14d
	test cl, 1
	cmovne rsi, qword ptr [rax + 16]
	cmovne r14, qword ptr [rax + 8]
	mov rdi, qword ptr [rbx]
	movzx ebx, byte ptr [rdi]
	test bl, 1
	je .L4e94e
	mov rbx, qword ptr [rdi + 8]
	mov rdi, qword ptr [rdi + 16]
	jmp .L4e953
.L4e918:
	shr r14d
	inc rdi
.L4e91e:
	cmp rbx, r14
	mov rdx, r14
	cmovb rdx, rbx
	call memcmp
	xor ecx, ecx
	cmp r14, rbx
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4e986
	lea rdi, [rbp - 56]
.L4e948:
	lea rsi, [rbp - 48]
	jmp .L4e981
.L4e94e:
	shr ebx
	inc rdi
.L4e953:
	cmp r14, rbx
	mov rdx, rbx
	cmovb rdx, r14
	call memcmp
	xor ecx, ecx
	cmp rbx, r14
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4e986
	lea rdi, [rbp - 64]
	lea rsi, [rbp - 56]
.L4e981:
	call swap_named_records
.L4e986:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size sort_three_named_records, . - sort_three_named_records
.endif

// Second copy of the swap of two 64-byte records.
.ifndef FROM_C_swap_named_records_in_partition
	.section .text.swap_named_records_in_partition,"ax",@progbits
	.globl swap_named_records_in_partition
	.type swap_named_records_in_partition,@function
swap_named_records_in_partition:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r14, qword ptr [rdi]
	mov rbx, qword ptr [rsi]
	mov r15b, byte ptr [r14]
	mov r12b, byte ptr [r14 + 1]
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rbp - 50], rax
	mov rax, qword ptr [r14 + 2]
	mov qword ptr [rbp - 56], rax
	mov r13, qword ptr [r14 + 16]
	xorps xmm0, xmm0
	movups xmmword ptr [r14], xmm0
	xor eax, eax
	mov qword ptr [r14 + 16], rax
	lea rdi, [r14 + 24]
	movups xmm1, xmmword ptr [r14 + 24]
	movaps xmmword ptr [rbp - 80], xmm1
	mov rcx, qword ptr [r14 + 40]
	mov qword ptr [rbp - 64], rcx
	movups xmmword ptr [r14 + 24], xmm0
	mov qword ptr [r14 + 40], rax
	movups xmm0, xmmword ptr [r14 + 48]
	movaps xmmword ptr [rbp - 96], xmm0
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [r14], xmm0
	mov rax, qword ptr [rbx + 16]
	mov qword ptr [r14 + 16], rax
	mov word ptr [rbx], 0
	lea rsi, [rbx + 24]
	call move_assign_vector_in_sort
	movups xmm0, xmmword ptr [rbx + 48]
	movups xmmword ptr [r14 + 48], xmm0
	test byte ptr [rbx], 1
	je .L4ea30
	mov rdi, qword ptr [rbx + 16]
	call operator_delete
.L4ea30:
	lea r14, [rbx + 48]
	mov byte ptr [rbx], r15b
	mov byte ptr [rbx + 1], r12b
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 50]
	mov qword ptr [rbx + 2], rax
	mov qword ptr [rbx + 8], rcx
	mov qword ptr [rbx + 16], r13
	mov rdi, qword ptr [rbx + 24]
	test rdi, rdi
	je .L4ea61
	mov qword ptr [rbx + 32], rdi
	call operator_delete
.L4ea61:
	movaps xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [rbx + 24], xmm0
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbx + 40], rax
	movaps xmm0, xmmword ptr [rbp - 96]
	movups xmmword ptr [r14], xmm0
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size swap_named_records_in_partition, . - swap_named_records_in_partition
.endif

// Tries an insertion sort on a short range and tells whether it finished.
.ifndef FROM_C_insertion_sort_named_records
	.section .text.insertion_sort_named_records,"ax",@progbits
	.globl insertion_sort_named_records
	.type insertion_sort_named_records,@function
insertion_sort_named_records:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r15, rsi
	mov rbx, rdi
	mov qword ptr [rbp - 80], rdi
	mov qword ptr [rbp - 72], rsi
	mov rax, rsi
	sub rax, rdi
	sar rax, 6
	mov r12b, 1
	cmp rax, 5
	ja .L4eb4a
	lea rcx, [rip + jpt_4EACC]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rax, [r15 - 64]
	mov qword ptr [rbp - 72], rax
	movzx eax, byte ptr [rbx]
	lea rsi, [rbx + 1]
	mov rcx, rbx
	mov ebx, eax
	shr ebx
	test al, 1
	cmovne rsi, qword ptr [rcx + 16]
	cmovne rbx, qword ptr [rcx + 8]
	movzx r14d, byte ptr [r15 - 64]
	test r14b, 1
	je .L4edea
	mov r14, qword ptr [r15 - 56]
	mov r15, qword ptr [r15 - 48]
	jmp .L4edf1
	lea rsi, [rbx + 64]
	add r15, -64
	mov rdi, rbx
	mov rdx, r15
	call sort_three_named_records
	jmp .L4ee38
	lea rsi, [rbx + 64]
	lea rdx, [rbx + 128]
	lea rcx, [rbx + 192]
	add r15, -64
	mov rdi, rbx
	mov r8, r15
	call sort_five_named_records
	jmp .L4ee38
.L4eb4a:
	lea r12, [rbx + 128]
	lea rsi, [rbx + 64]
	mov rdi, rbx
	mov rdx, r12
	call sort_three_named_records
	lea rcx, [rbx + 192]
	cmp rcx, r15
	je .L4edc9
	mov dword ptr [rbp - 44], 0
.L4eb77:
	mov qword ptr [rbp - 64], rbx
	movzx eax, byte ptr [r12]
	lea rsi, [r12 + 1]
	mov ebx, eax
	shr ebx
	test al, 1
	cmovne rsi, qword ptr [r12 + 16]
	cmovne rbx, qword ptr [r12 + 8]
	movzx r14d, byte ptr [rcx]
	test r14b, 1
	mov qword ptr [rbp - 56], rcx
	je .L4ebaf
	mov r14, qword ptr [rcx + 8]
	mov rdi, qword ptr [rcx + 16]
	jmp .L4ebb6
.L4ebaf:
	shr r14d
	lea rdi, [rcx + 1]
.L4ebb6:
	cmp rbx, r14
	mov rdx, r14
	cmovb rdx, rbx
	call memcmp
	xor ecx, ecx
	cmp r14, rbx
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4edaa
	mov rcx, qword ptr [rbp - 56]
	mov rax, qword ptr [rcx + 16]
	mov qword ptr [rbp - 128], rax
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 144], xmm0
	xorps xmm1, xmm1
	movups xmmword ptr [rcx], xmm1
	xor edx, edx
	mov qword ptr [rcx + 16], rdx
	movups xmm0, xmmword ptr [rcx + 24]
	movups xmmword ptr [rbp - 120], xmm0
	mov rax, qword ptr [rcx + 40]
	mov qword ptr [rbp - 104], rax
	mov qword ptr [rcx + 40], rdx
	movups xmmword ptr [rcx + 24], xmm1
	movups xmm0, xmmword ptr [rcx + 48]
	lea rax, [rbp - 96]
	movups xmmword ptr [rax], xmm0
	mov rax, qword ptr [rbp - 64]
.L4ec29:
	mov r12, rax
	test byte ptr [rax + 192], 1
	je .L4ec42
	mov rdi, qword ptr [r12 + 208]
	call operator_delete
.L4ec42:
	lea rax, [r12 + 192]
	lea rbx, [r12 + 128]
	mov rcx, qword ptr [rbx + 16]
	mov qword ptr [rax + 16], rcx
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [rax], xmm0
	mov word ptr [r12 + 128], 0
	lea rdi, [r12 + 216]
	lea r15, [r12 + 152]
	mov rsi, r15
	call move_assign_vector_in_sort
	movups xmm0, xmmword ptr [r12 + 176]
	movups xmmword ptr [r12 + 240], xmm0
	cmp rbx, qword ptr [rbp - 80]
	je .L4ed0d
	movzx eax, byte ptr [r12 + 64]
	lea rsi, [r12 + 65]
	mov r14d, eax
	shr r14d
	test al, 1
	cmovne rsi, qword ptr [r12 + 80]
	cmovne r14, qword ptr [r12 + 72]
	movzx r13d, byte ptr [rbp - 144]
	test r13b, 1
	je .L4ecd5
	mov r13, qword ptr [rbp - 136]
	mov rdi, qword ptr [rbp - 128]
	jmp .L4ecdf
.L4ecd5:
	shr r13d
	lea rdi, [rbp - 143]
.L4ecdf:
	cmp r14, r13
	mov rdx, r13
	cmovb rdx, r14
	call memcmp
	xor ecx, ecx
	cmp r13, r14
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmovne ecx, edx
	lea rax, [r12 - 64]
	test cl, cl
	jne .L4ec29
.L4ed0d:
	test byte ptr [r12 + 128], 1
	je .L4ed25
	mov rdi, qword ptr [r12 + 144]
	call operator_delete
.L4ed25:
	mov rax, qword ptr [rbp - 128]
	mov qword ptr [rbx + 16], rax
	movaps xmm0, xmmword ptr [rbp - 144]
	movups xmmword ptr [rbx], xmm0
	mov word ptr [rbp - 144], 0
	mov rdi, qword ptr [r15]
	test rdi, rdi
	je .L4ed64
	mov qword ptr [r12 + 160], rdi
	call operator_delete
	xorps xmm0, xmm0
	movups xmmword ptr [r15], xmm0
	mov qword ptr [r15 + 16], 0
.L4ed64:
	lea rax, [r12 + 176]
	movups xmm0, xmmword ptr [rbp - 120]
	movups xmmword ptr [r12 + 152], xmm0
	mov rcx, qword ptr [rbp - 104]
	mov qword ptr [r12 + 168], rcx
	lea rcx, [rbp - 96]
	movups xmm0, xmmword ptr [rcx]
	movups xmmword ptr [rax], xmm0
	mov eax, dword ptr [rbp - 44]
	inc eax
	mov r15, qword ptr [rbp - 72]
	cmp eax, 8
	mov rbx, qword ptr [rbp - 64]
	je .L4ee29
	mov dword ptr [rbp - 44], eax
	jmp .L4edae
.L4edaa:
	mov rbx, qword ptr [rbp - 64]
.L4edae:
	mov rax, qword ptr [rbp - 56]
	mov r12, rax
	add rax, 64
	add rbx, 64
	mov rcx, rax
	cmp rax, r15
	jne .L4eb77
.L4edc9:
	mov r12b, 1
	jmp .L4ee38
	lea rsi, [rbx + 64]
	lea rdx, [rbx + 128]
	add r15, -64
	mov rdi, rbx
	mov rcx, r15
	call sort_four_named_records
	jmp .L4ee38
.L4edea:
	shr r14d
	add r15, -63
.L4edf1:
	cmp rbx, r14
	mov rdx, r14
	cmovb rdx, rbx
	mov rdi, r15
	call memcmp
	xor ecx, ecx
	cmp r14, rbx
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4ee38
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 72]
	call swap_named_records
	jmp .L4ee38
.L4ee29:
	mov rax, qword ptr [rbp - 56]
	add rax, 64
	cmp rax, r15
	sete r12b
.L4ee38:
	mov eax, r12d
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size insertion_sort_named_records, . - insertion_sort_named_records
.endif

// Sorts four records by name.
.ifndef FROM_C_sort_four_named_records
	.section .text.sort_four_named_records,"ax",@progbits
	.globl sort_four_named_records
	.type sort_four_named_records,@function
sort_four_named_records:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15, rcx
	mov r12, rdx
	mov r14, rsi
	mov rbx, rdi
	mov qword ptr [rbp - 72], rdi
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 48], rdx
	mov qword ptr [rbp - 64], rcx
	call sort_three_named_records
	movzx eax, byte ptr [r12]
	lea rsi, [r12 + 1]
	mov r13d, eax
	shr r13d
	test al, 1
	cmovne rsi, qword ptr [r12 + 16]
	cmovne r13, qword ptr [r12 + 8]
	movzx r12d, byte ptr [r15]
	test r12b, 1
	je .L4eefd
	mov r12, qword ptr [r15 + 8]
	mov r15, qword ptr [r15 + 16]
	jmp .L4ef03
.L4eefd:
	shr r12d
	inc r15
.L4ef03:
	cmp r13, r12
	mov rdx, r12
	cmovb rdx, r13
	mov rdi, r15
	call memcmp
	xor ecx, ecx
	cmp r12, r13
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4f013
	lea r15, [rbp - 48]
	lea rsi, [rbp - 64]
	mov rdi, r15
	call swap_named_records
	movzx eax, byte ptr [r14]
	lea rsi, [r14 + 1]
	mov r12d, eax
	shr r12d
	test al, 1
	cmovne rsi, qword ptr [r14 + 16]
	cmovne r12, qword ptr [r14 + 8]
	mov rdi, qword ptr [r15]
	movzx r14d, byte ptr [rdi]
	test r14b, 1
	je .L4ef71
	mov r14, qword ptr [rdi + 8]
	mov rdi, qword ptr [rdi + 16]
	jmp .L4ef77
.L4ef71:
	shr r14d
	inc rdi
.L4ef77:
	cmp r12, r14
	mov rdx, r14
	cmovb rdx, r12
	call memcmp
	xor ecx, ecx
	cmp r14, r12
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4f013
	lea r14, [rbp - 56]
	lea rsi, [rbp - 48]
	mov rdi, r14
	call swap_named_records
	movzx eax, byte ptr [rbx]
	lea rsi, [rbx + 1]
	mov r15d, eax
	shr r15d
	test al, 1
	cmovne rsi, qword ptr [rbx + 16]
	cmovne r15, qword ptr [rbx + 8]
	mov rdi, qword ptr [r14]
	movzx ebx, byte ptr [rdi]
	test bl, 1
	je .L4efdb
	mov rbx, qword ptr [rdi + 8]
	mov rdi, qword ptr [rdi + 16]
	jmp .L4efe0
.L4efdb:
	shr ebx
	inc rdi
.L4efe0:
	cmp r15, rbx
	mov rdx, rbx
	cmovb rdx, r15
	call memcmp
	xor ecx, ecx
	cmp rbx, r15
	setb cl
	xor edx, edx
	test eax, eax
	sets dl
	cmove edx, ecx
	cmp dl, 1
	jne .L4f013
	lea rdi, [rbp - 72]
	lea rsi, [rbp - 56]
	call swap_named_records
.L4f013:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sort_four_named_records, . - sort_four_named_records
.endif

// Appends a 56-byte named record to a list, growing it.
.ifndef FROM_C_vector_push_back_named_record
	.section .text.vector_push_back_named_record,"ax",@progbits
	.globl vector_push_back_named_record
	.type vector_push_back_named_record,@function
vector_push_back_named_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rsi
	mov rbx, rdi
	mov r12, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi + 16]
	cmp r12, rax
	jae .L4f0ef
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [r12 + 16], rax
	movups xmm0, xmmword ptr [r14]
	movups xmmword ptr [r12], xmm0
	xor eax, eax
	mov qword ptr [r14 + 16], rax
	xorps xmm0, xmm0
	movups xmmword ptr [r14], xmm0
	mov rcx, qword ptr [r14 + 24]
	mov qword ptr [r12 + 24], rcx
	movups xmmword ptr [r12 + 32], xmm0
	mov qword ptr [r12 + 48], rax
	movups xmm1, xmmword ptr [r14 + 32]
	movups xmmword ptr [r12 + 32], xmm1
	mov rcx, qword ptr [r14 + 48]
	mov qword ptr [r12 + 48], rcx
	mov qword ptr [r14 + 48], rax
	movups xmmword ptr [r14 + 32], xmm0
	add r12, 56
	jmp .L4f1e1
.L4f0ef:
	movabs rsi, 329406144173384850
	mov rdx, qword ptr [rbx]
	sub r12, rdx
	mov r13, r12
	sar r13, 3
	movabs rdi, 7905747460161236407
	imul r13, rdi
	lea rcx, [r13 + 1]
	cmp rcx, rsi
	ja .L4f1f4
	sub rax, rdx
	sar rax, 3
	imul rax, rdi
	lea rdx, [rax + rax]
	cmp rdx, rcx
	cmova rcx, rdx
	lea rdi, [rbx + 16]
	movabs rdx, 164703072086692425
	cmp rax, rdx
	cmovb rsi, rcx
	lea r15, [rbp - 80]
	mov qword ptr [r15 + 32], rdi
	call allocate_array_56b
	mov qword ptr [r15], rax
	lea rcx, [rax + r12]
	mov qword ptr [r15 + 16], rcx
	mov qword ptr [r15 + 8], rcx
	imul rcx, rdx, 56
	add rcx, rax
	mov qword ptr [r15 + 24], rcx
	mov rcx, qword ptr [r14 + 16]
	mov qword ptr [rax + r12 + 16], rcx
	movups xmm0, xmmword ptr [r14]
	movups xmmword ptr [rax + r12], xmm0
	xor ecx, ecx
	mov qword ptr [r14 + 16], rcx
	xorps xmm0, xmm0
	movups xmmword ptr [r14], xmm0
	imul rdx, r13, 56
	mov rsi, qword ptr [r14 + 24]
	mov qword ptr [rax + rdx + 24], rsi
	movups xmmword ptr [rax + rdx + 32], xmm0
	mov qword ptr [rax + rdx + 48], rcx
	movups xmm1, xmmword ptr [r14 + 32]
	movups xmmword ptr [rax + rdx + 32], xmm1
	mov rsi, qword ptr [r14 + 48]
	mov qword ptr [rax + rdx + 48], rsi
	mov qword ptr [r14 + 48], rcx
	movups xmmword ptr [r14 + 32], xmm0
	add qword ptr [r15 + 16], 56
	mov rdi, rbx
	mov rsi, r15
	call relocate_records_56b_checked
	mov r12, qword ptr [rbx + 8]
	mov rdi, r15
	call destroy_split_buffer_56b
.L4f1e1:
	mov qword ptr [rbx + 8], r12
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4f1f4:
	mov rdi, rbx
	call throw_vector_length_error_56b
	.size vector_push_back_named_record, . - vector_push_back_named_record
.endif

// Merge sorts 28-byte records by their first integer.
.ifndef FROM_C_stable_sort_28b_records
	.section .text.stable_sort_28b_records,"ax",@progbits
	.globl stable_sort_28b_records
	.type stable_sort_28b_records,@function
stable_sort_28b_records:
.L4f4ae:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	cmp rdx, 2
	jae .L4f4d4
.L4f4c5:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4f4d4:
	mov r14, rsi
	mov rbx, rdi
	jne .L4f51a
	mov eax, dword ptr [r14 - 28]
	cmp eax, dword ptr [rbx]
	jae .L4f4c5
	add r14, -28
	movups xmm0, xmmword ptr [rbx]
	movups xmm1, xmmword ptr [rbx + 12]
	movups xmmword ptr [rbp - 84], xmm1
	movaps xmmword ptr [rbp - 96], xmm0
	movups xmm0, xmmword ptr [r14]
	movups xmm1, xmmword ptr [r14 + 12]
	movups xmmword ptr [rbx + 12], xmm1
	movups xmmword ptr [rbx], xmm0
	movups xmm0, xmmword ptr [rbp - 84]
	movups xmmword ptr [r14 + 12], xmm0
	movaps xmm0, xmmword ptr [rbp - 96]
	movups xmmword ptr [r14], xmm0
	jmp .L4f4c5
.L4f51a:
	mov r13, rdx
	cmp rdx, 128
	jg .L4f5b2
	cmp rbx, r14
	je .L4f4c5
	lea rdx, [rbx + 28]
	cmp rdx, r14
	je .L4f4c5
	mov eax, 28
	mov rsi, rbx
.L4f540:
	mov rcx, rdx
	mov edx, dword ptr [rsi + 28]
	cmp edx, dword ptr [rsi]
	jae .L4f59d
	mov rdi, qword ptr [rsi + 48]
	mov qword ptr [rbp - 80], rdi
	movups xmm0, xmmword ptr [rsi + 32]
	movaps xmmword ptr [rbp - 96], xmm0
	mov rdi, rax
.L4f55d:
	movups xmm0, xmmword ptr [rbx + rdi - 28]
	movups xmm1, xmmword ptr [rbx + rdi - 16]
	movups xmmword ptr [rbx + rdi + 12], xmm1
	movups xmmword ptr [rbx + rdi], xmm0
	cmp rdi, 28
	je .L4f588
	lea rsi, [rdi - 28]
	cmp edx, dword ptr [rbx + rdi - 56]
	mov rdi, rsi
	jb .L4f55d
	add rsi, rbx
	jmp .L4f58b
.L4f588:
	mov rsi, rbx
.L4f58b:
	mov dword ptr [rsi], edx
	movaps xmm0, xmmword ptr [rbp - 96]
	movups xmmword ptr [rsi + 4], xmm0
	mov rdx, qword ptr [rbp - 80]
	mov qword ptr [rsi + 20], rdx
.L4f59d:
	lea rdx, [rcx + 28]
	add rax, 28
	mov rsi, rcx
	cmp rdx, r14
	jne .L4f540
	jmp .L4f4c5
.L4f5b2:
	mov r15, rcx
	mov r12, r13
	shr r12
	lea rax, [r12 + 8*r12]
	lea rdx, [rax + 2*rax]
	lea rcx, [rbx + r12]
	add rcx, rdx
	mov rax, r13
	sub rax, r12
	mov qword ptr [rbp - 56], rax
	cmp r13, r8
	mov qword ptr [rbp - 48], rcx
	mov rdi, rbx
	mov rsi, rcx
	jle .L4f629
	mov rdx, r12
	mov rcx, r15
	mov r13, r8
	call .L4f4ae
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r14
	mov rdx, qword ptr [rbp - 56]
	mov rcx, r15
	mov r8, r13
	call .L4f4ae
	mov qword ptr [rsp], r13
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 48]
	mov rdx, r14
	mov rcx, r12
	mov r8, qword ptr [rbp - 56]
	mov r9, r15
	call merge_if_right_run
	jmp .L4f4c5
.L4f629:
	mov qword ptr [rbp - 104], rdx
	mov rdx, r12
	mov rcx, r15
	call merge_sort_into_buffer
	add r12, r15
	add r12, qword ptr [rbp - 104]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r14
	mov rdx, qword ptr [rbp - 56]
	mov rcx, r12
	call merge_sort_into_buffer
	lea rax, [8*r13]
	add rax, r13
	lea rax, [rax + 2*rax]
	add r13, r15
	add r13, rax
	mov rax, r12
.L4f66a:
	cmp rax, r13
	je .L4f6d9
	mov ecx, dword ptr [rax]
	cmp ecx, dword ptr [r15]
	jae .L4f68a
	movups xmm0, xmmword ptr [rax]
	movups xmm1, xmmword ptr [rax + 12]
	movups xmmword ptr [rbx + 12], xmm1
	movups xmmword ptr [rbx], xmm0
	add rax, 28
	jmp .L4f69e
.L4f68a:
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 12]
	movups xmmword ptr [rbx + 12], xmm1
	movups xmmword ptr [rbx], xmm0
	add r15, 28
.L4f69e:
	add rbx, 28
	cmp r15, r12
	jne .L4f66a
	cmp rax, r13
	je .L4f4c5
	xor ecx, ecx
.L4f6b2:
	lea rdx, [rax + rcx]
	add rdx, 28
	movups xmm0, xmmword ptr [rdx - 28]
	movups xmm1, xmmword ptr [rdx - 16]
	movups xmmword ptr [rbx + rcx + 12], xmm1
	movups xmmword ptr [rbx + rcx], xmm0
	add rcx, 28
	cmp rdx, r13
	jne .L4f6b2
	jmp .L4f4c5
.L4f6d9:
	cmp r15, r12
	je .L4f4c5
	xor eax, eax
.L4f6e4:
	lea rcx, [r15 + rax]
	add rcx, 28
	movups xmm0, xmmword ptr [rcx - 28]
	movups xmm1, xmmword ptr [rcx - 16]
	movups xmmword ptr [rbx + rax + 12], xmm1
	movups xmmword ptr [rbx + rax], xmm0
	add rax, 28
	cmp rcx, r12
	jne .L4f6e4
	jmp .L4f4c5
	.size stable_sort_28b_records, . - stable_sort_28b_records
.endif

// Sorts 28-byte records into a temporary buffer.
.ifndef FROM_C_merge_sort_into_buffer
	.section .text.merge_sort_into_buffer,"ax",@progbits
	.globl merge_sort_into_buffer
	.type merge_sort_into_buffer,@function
merge_sort_into_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test rdx, rdx
	je .L4f84f
	mov rbx, rcx
	mov r13, rdx
	mov r15, rsi
	mov r14, rdi
	cmp rdx, 2
	je .L4f752
	cmp r13, 1
	jne .L4f785
	movups xmm0, xmmword ptr [r14]
	movups xmm1, xmmword ptr [r14 + 12]
	movups xmmword ptr [rbx + 12], xmm1
	movups xmmword ptr [rbx], xmm0
	jmp .L4f84f
.L4f752:
	mov ecx, dword ptr [r15 - 28]
	add r15, -28
	lea rax, [rbx + 28]
	cmp ecx, dword ptr [r14]
	jae .L4f82f
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 12]
	movups xmmword ptr [rbx + 12], xmm1
	movups xmmword ptr [rbx], xmm0
	movups xmm0, xmmword ptr [r14]
	movups xmm1, xmmword ptr [r14 + 12]
	jmp .L4f848
.L4f785:
	cmp r13, 8
	jg .L4f85e
	cmp r14, r15
	je .L4f84f
	movups xmm0, xmmword ptr [r14]
	movups xmm1, xmmword ptr [r14 + 12]
	movups xmmword ptr [rbx + 12], xmm1
	movups xmmword ptr [rbx], xmm0
	add r14, 28
	cmp r14, r15
	je .L4f84f
	xor eax, eax
	mov rcx, rbx
.L4f7ba:
	mov rsi, rcx
	add rcx, 28
	mov edi, dword ptr [r14]
	mov rdx, rcx
	cmp edi, dword ptr [rsi]
	jae .L4f810
	movups xmm0, xmmword ptr [rsi]
	movups xmm1, xmmword ptr [rsi + 12]
	movups xmmword ptr [rcx + 12], xmm1
	movups xmmword ptr [rcx], xmm0
	mov rdx, rbx
	cmp rsi, rbx
	je .L4f810
	mov rsi, rax
.L4f7e4:
	lea rdx, [rbx + rsi]
	mov edi, dword ptr [r14]
	cmp edi, dword ptr [rbx + rsi - 28]
	jae .L4f810
	lea rdi, [rbx + rsi]
	add rdi, -28
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 12]
	movups xmmword ptr [rdx + 12], xmm1
	movups xmmword ptr [rdx], xmm0
	add rsi, -28
	jne .L4f7e4
	mov rdx, rbx
.L4f810:
	movups xmm0, xmmword ptr [r14]
	movups xmm1, xmmword ptr [r14 + 12]
	movups xmmword ptr [rdx + 12], xmm1
	movups xmmword ptr [rdx], xmm0
	add r14, 28
	add rax, 28
	cmp r14, r15
	jne .L4f7ba
	jmp .L4f84f
.L4f82f:
	movups xmm0, xmmword ptr [r14]
	movups xmm1, xmmword ptr [r14 + 12]
	movups xmmword ptr [rbx + 12], xmm1
	movups xmmword ptr [rbx], xmm0
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 12]
.L4f848:
	movups xmmword ptr [rax + 12], xmm1
	movups xmmword ptr [rax], xmm0
.L4f84f:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4f85e:
	mov rdx, r13
	shr rdx
	mov qword ptr [rbp - 48], rdx
	lea rax, [rdx + 8*rdx]
	lea rax, [rax + 2*rax]
	add rax, rdx
	mov qword ptr [rbp - 56], rax
	lea r12, [r14 + rax]
	mov rdi, r14
	mov rsi, r12
	mov rcx, rbx
	mov r8, rdx
	call stable_sort_28b_records
	sub r13, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	add rcx, rbx
	mov rdi, r12
	mov rsi, r15
	mov rdx, r13
	mov r8, r13
	call stable_sort_28b_records
	mov rax, r12
.L4f8ab:
	cmp rax, r15
	je .L4f91a
	mov ecx, dword ptr [rax]
	cmp ecx, dword ptr [r14]
	jae .L4f8cb
	movups xmm0, xmmword ptr [rax]
	movups xmm1, xmmword ptr [rax + 12]
	movups xmmword ptr [rbx + 12], xmm1
	movups xmmword ptr [rbx], xmm0
	add rax, 28
	jmp .L4f8df
.L4f8cb:
	movups xmm0, xmmword ptr [r14]
	movups xmm1, xmmword ptr [r14 + 12]
	movups xmmword ptr [rbx + 12], xmm1
	movups xmmword ptr [rbx], xmm0
	add r14, 28
.L4f8df:
	add rbx, 28
	cmp r14, r12
	jne .L4f8ab
	cmp rax, r15
	je .L4f84f
	xor ecx, ecx
.L4f8f3:
	lea rdx, [rax + rcx]
	add rdx, 28
	movups xmm0, xmmword ptr [rdx - 28]
	movups xmm1, xmmword ptr [rdx - 16]
	movups xmmword ptr [rbx + rcx + 12], xmm1
	movups xmmword ptr [rbx + rcx], xmm0
	add rcx, 28
	cmp rdx, r15
	jne .L4f8f3
	jmp .L4f84f
.L4f91a:
	cmp r14, r12
	je .L4f84f
	xor eax, eax
.L4f925:
	lea rcx, [r14 + rax]
	add rcx, 28
	movups xmm0, xmmword ptr [rcx - 28]
	movups xmm1, xmmword ptr [rcx - 16]
	movups xmmword ptr [rbx + rax + 12], xmm1
	movups xmmword ptr [rbx + rax], xmm0
	add rax, 28
	cmp rcx, r12
	jne .L4f925
	jmp .L4f84f
	.size merge_sort_into_buffer, . - merge_sort_into_buffer
.endif

// Starts an in-place merge when the second run is not empty.
.ifndef FROM_C_merge_if_right_run
	.section .text.merge_if_right_run,"ax",@progbits
	.globl merge_if_right_run
	.type merge_if_right_run,@function
merge_if_right_run:
	test r8, r8
	je inside_4fd19
	.size merge_if_right_run, . - merge_if_right_run
.endif

// Merges two sorted runs using a buffer or rotations.
.ifndef FROM_C_merge_runs_in_place
	.section .text.merge_runs_in_place,"ax",@progbits
	.globl merge_runs_in_place
	.type merge_runs_in_place,@function
merge_runs_in_place:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r14, r9
	mov r13, rcx
	mov r11, rdx
	mov rax, rsi
	mov rcx, qword ptr [rbp + 16]
	movabs r9, 7905747460161236407
	lea r10, [rbp - 128]
.L4f984:
	cmp r8, rcx
	jle .L4fbbf
	cmp r13, rcx
	jle .L4fbbf
	test r13, r13
	je .L4fd0b
	mov edx, dword ptr [rax]
	neg r13
	xor ecx, ecx
	mov rbx, r13
.L4f9a9:
	cmp edx, dword ptr [rdi + rcx]
	jb .L4f9bc
	add rcx, 28
	inc rbx
	jne .L4f9a9
	jmp .L4fd0b
.L4f9bc:
	mov rdx, rbx
	neg rdx
	lea rsi, [rdi + rcx]
	cmp rdx, r8
	mov qword ptr [rbp - 88], r14
	mov qword ptr [rbp - 80], r11
	mov qword ptr [rbp - 72], rsi
	jge .L4fa43
	mov r12, r8
	shr r12, 63
	add r12, r8
	sar r12
	lea rdx, [r12 + 8*r12]
	lea r15, [rdx + 2*rdx]
	add r15, rax
	add r15, r12
	cmp rsi, rax
	je .L4fab9
	mov rdx, rax
	sub rdx, rdi
	add rdi, rcx
	sub rdx, rcx
	sar rdx, 2
	imul rdx, r9
	mov ecx, dword ptr [r15]
	mov r14, rsi
	mov rsi, rdx
.L4fa18:
	shr rsi
	lea r11, [rsi + 8*rsi]
	lea r11, [r11 + 2*r11]
	add r11, rsi
	cmp ecx, dword ptr [r14 + r11]
	jb .L4fa39
	not rsi
	add rsi, rdx
	add r14, r11
	add r14, 28
.L4fa39:
	mov rdx, rsi
	test rsi, rsi
	jne .L4fa18
	jmp .L4fabf
.L4fa43:
	cmp rbx, -1
	je .L4fcb4
	mov r13, rdx
	shr r13, 63
	add r13, rdx
	sar r13
	lea rdx, [8*r13]
	add rdx, r13
	lea rdx, [rdx + 2*rdx]
	add rdi, r13
	add rdi, rcx
	mov r14, rdi
	add r14, rdx
	mov rsi, r11
	sub rsi, rax
	je .L4facf
	sar rsi, 2
	imul rsi, r9
	mov ecx, dword ptr [r14]
	mov r15, rax
	mov rdx, rsi
.L4fa8e:
	shr rdx
	lea rdi, [rdx + 8*rdx]
	lea rdi, [rdi + 2*rdi]
	add rdi, rdx
	cmp dword ptr [r15 + rdi], ecx
	jae .L4faaf
	not rdx
	add rdx, rsi
	add r15, rdi
	add r15, 28
.L4faaf:
	mov rsi, rdx
	test rdx, rdx
	jne .L4fa8e
	jmp .L4fad2
.L4fab9:
	add rdi, rcx
	mov r14, rax
.L4fabf:
	mov r13, r14
	sub r13, rdi
	sar r13, 2
	imul r13, r9
	jmp .L4fae0
.L4facf:
	mov r15, r11
.L4fad2:
	mov r12, r15
	sub r12, rax
	sar r12, 2
	imul r12, r9
.L4fae0:
	mov qword ptr [rbp - 48], r12
	mov qword ptr [rbp - 56], r13
	add r13, rbx
	neg r13
	mov rcx, r8
	sub rcx, r12
	mov qword ptr [rbp - 64], rcx
	mov rdi, r10
	mov rsi, r14
	mov rdx, rax
	mov rcx, r15
	mov r12, r8
	call rotate_record_range
	mov rcx, qword ptr [rbp - 128]
	mov rax, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 48]
	add rax, rdx
	sub r12, rax
	sub r12, rbx
	cmp rax, r12
	jge .L4fb5c
	mov rax, qword ptr [rbp + 16]
	mov qword ptr [rsp], rax
	mov rdi, qword ptr [rbp - 72]
	mov rsi, r14
	mov rbx, rcx
	mov rdx, rcx
	mov rcx, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 88]
	mov r9, r14
	call merge_if_right_run
	mov rdi, rbx
	mov r11, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 64]
	jmp .L4fb99
.L4fb5c:
	mov rax, qword ptr [rbp + 16]
	mov qword ptr [rsp], rax
	mov rdi, rcx
	mov rsi, r15
	mov r12, rcx
	mov rdx, qword ptr [rbp - 80]
	mov rcx, r13
	mov r8, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 88]
	mov r9, rbx
	call merge_if_right_run
	mov r15, r14
	mov r14, rbx
	mov rcx, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 56]
	mov r11, r12
	mov rdi, qword ptr [rbp - 72]
.L4fb99:
	mov r8, rcx
	mov rax, r15
	test rcx, rcx
	mov rcx, qword ptr [rbp + 16]
	movabs r9, 7905747460161236407
	lea r10, [rbp - 128]
	jne .L4f984
	jmp .L4fd0b
.L4fbbf:
	cmp r13, r8
	jle .L4fc31
	cmp rax, r11
	je .L4fd0b
	mov rcx, r14
	mov rdx, rax
.L4fbd3:
	movups xmm0, xmmword ptr [rdx]
	movups xmm1, xmmword ptr [rdx + 12]
	movups xmmword ptr [rcx + 12], xmm1
	movups xmmword ptr [rcx], xmm0
	add rdx, 28
	add rcx, 28
	cmp rdx, r11
	jne .L4fbd3
	add r11, -28
.L4fbf2:
	cmp rax, rdi
	je .L4fce6
	mov edx, dword ptr [rcx - 28]
	cmp edx, dword ptr [rax - 28]
	jb .L4fc0c
	add rcx, -28
	mov rdx, rcx
	jmp .L4fc13
.L4fc0c:
	add rax, -28
	mov rdx, rax
.L4fc13:
	movups xmm0, xmmword ptr [rdx]
	movups xmm1, xmmword ptr [rdx + 12]
	movups xmmword ptr [r11 + 12], xmm1
	movups xmmword ptr [r11], xmm0
	add r11, -28
	cmp rcx, r14
	jne .L4fbf2
	jmp .L4fd0b
.L4fc31:
	cmp rdi, rax
	je .L4fd0b
	mov rdx, r14
	neg rdx
	mov rcx, r14
	mov rsi, rdi
.L4fc46:
	movups xmm0, xmmword ptr [rsi]
	movups xmm1, xmmword ptr [rsi + 12]
	movups xmmword ptr [rcx + 12], xmm1
	movups xmmword ptr [rcx], xmm0
	add rsi, 28
	add rcx, 28
	add rdx, -28
	cmp rsi, rax
	jne .L4fc46
	jmp .L4fc9f
.L4fc67:
	mov esi, dword ptr [rax]
	cmp esi, dword ptr [r14]
	jae .L4fc82
	movups xmm0, xmmword ptr [rax]
	movups xmm1, xmmword ptr [rax + 12]
	movups xmmword ptr [rdi + 12], xmm1
	movups xmmword ptr [rdi], xmm0
	add rax, 28
	jmp .L4fc96
.L4fc82:
	movups xmm0, xmmword ptr [r14]
	movups xmm1, xmmword ptr [r14 + 12]
	movups xmmword ptr [rdi + 12], xmm1
	movups xmmword ptr [rdi], xmm0
	add r14, 28
.L4fc96:
	add rdi, 28
	cmp rcx, r14
	je .L4fd0b
.L4fc9f:
	cmp rax, r11
	jne .L4fc67
	add rdx, r14
	neg rdx
	mov rsi, r14
	call memmove
	jmp .L4fd0b
.L4fcb4:
	movups xmm0, xmmword ptr [rdi + rcx]
	movups xmm1, xmmword ptr [rdi + rcx + 12]
	movups xmmword ptr [rbp - 116], xmm1
	movaps xmmword ptr [rbp - 128], xmm0
	movups xmm0, xmmword ptr [rax]
	movups xmm1, xmmword ptr [rax + 12]
	movups xmmword ptr [rdi + rcx + 12], xmm1
	movups xmmword ptr [rdi + rcx], xmm0
	movups xmm0, xmmword ptr [rbp - 116]
	movups xmmword ptr [rax + 12], xmm0
	movaps xmm0, xmmword ptr [rbp - 128]
	movups xmmword ptr [rax], xmm0
	jmp .L4fd0b
.L4fce6:
	xor eax, eax
.L4fce8:
	lea rdx, [rcx + rax]
	add rdx, -28
	movups xmm0, xmmword ptr [rdx]
	movups xmm1, xmmword ptr [rdx + 12]
	movups xmmword ptr [r11 + rax + 12], xmm1
	movups xmmword ptr [r11 + rax], xmm0
	add rax, -28
	cmp rdx, r14
	jne .L4fce8
.L4fd0b:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_4fd19
inside_4fd19:
	ret
	.size merge_runs_in_place, . - merge_runs_in_place
.endif

// Moves 56-byte records to a new buffer unless the list is empty.
.ifndef FROM_C_relocate_records_56b_checked
	.section .text.relocate_records_56b_checked,"ax",@progbits
	.globl relocate_records_56b_checked
	.type relocate_records_56b_checked,@function
relocate_records_56b_checked:
	mov rax, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	mov rdx, qword ptr [rsi + 8]
	cmp rcx, rax
	.byte 0x74,0x60
	.size relocate_records_56b_checked, . - relocate_records_56b_checked
.endif

// Moves all 56-byte records into a new buffer and swaps pointers.
.ifndef FROM_C_relocate_records_56b
	.section .text.relocate_records_56b,"ax",@progbits
	.globl relocate_records_56b
	.type relocate_records_56b,@function
relocate_records_56b:
	push rbp
	mov rbp, rsp
	xor r8d, r8d
	xorps xmm0, xmm0
.L4ff90:
	lea r9, [rdx - 56]
	mov r10, qword ptr [rcx - 40]
	mov qword ptr [rdx - 40], r10
	movups xmm1, xmmword ptr [rcx - 56]
	movups xmmword ptr [rdx - 56], xmm1
	mov qword ptr [rcx - 40], r8
	movups xmmword ptr [rcx - 56], xmm0
	mov r10, qword ptr [rcx - 32]
	mov qword ptr [rdx - 32], r10
	movups xmmword ptr [rdx - 24], xmm0
	mov qword ptr [rdx - 8], r8
	movups xmm1, xmmword ptr [rcx - 24]
	movups xmmword ptr [rdx - 24], xmm1
	mov r10, qword ptr [rcx - 8]
	mov qword ptr [rdx - 8], r10
	mov qword ptr [rcx - 8], r8
	movups xmmword ptr [rcx - 24], xmm0
	lea r10, [rcx - 56]
	mov rdx, r9
	mov rcx, r10
	cmp r10, rax
	jne .L4ff90
	pop rbp
	jmp .L4ffe9
	.globl inside_4ffe6
inside_4ffe6:
	mov r9, rdx
.L4ffe9:
	mov qword ptr [rsi + 8], r9
	mov rax, qword ptr [rdi]
	mov qword ptr [rdi], r9
	mov qword ptr [rsi + 8], rax
	mov rax, qword ptr [rdi + 8]
	mov rcx, qword ptr [rsi + 16]
	mov qword ptr [rdi + 8], rcx
	mov qword ptr [rsi + 16], rax
	mov rax, qword ptr [rdi + 16]
	mov rcx, qword ptr [rsi + 24]
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rsi + 24], rax
	mov rax, qword ptr [rsi + 8]
	mov qword ptr [rsi], rax
	ret
	int3
	.size relocate_records_56b, . - relocate_records_56b
.endif

// Destroys the records of a temporary buffer and frees it.
.ifndef FROM_C_destroy_split_buffer_56b
	.section .text.destroy_split_buffer_56b,"ax",@progbits
	.globl destroy_split_buffer_56b
	.type destroy_split_buffer_56b,@function
destroy_split_buffer_56b:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call destroy_buffer_items_56b
	mov rdi, qword ptr [rbx]
	add rsp, 8
	test rdi, rdi
	je .L50041
	pop rbx
	pop rbp
	jmp operator_delete
.L50041:
	pop rbx
	pop rbp
	ret
	.size destroy_split_buffer_56b, . - destroy_split_buffer_56b
.endif

// Destroys 56-byte records from the end of a temporary buffer.
.ifndef FROM_C_destroy_buffer_items_56b
	.section .text.destroy_buffer_items_56b,"ax",@progbits
	.globl destroy_buffer_items_56b
	.type destroy_buffer_items_56b,@function
destroy_buffer_items_56b:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rdi + 8]
	mov rsi, qword ptr [rdi + 16]
	cmp rsi, r14
	je .L500b5
	mov rbx, rdi
.L5009b:
	mov rdi, qword ptr [rbx + 32]
	add rsi, -56
	mov qword ptr [rbx + 16], rsi
	call destroy_icon_record
	mov rsi, qword ptr [rbx + 16]
	cmp rsi, r14
	jne .L5009b
.L500b5:
	pop rbx
	pop r14
	pop rbp
	ret
	.size destroy_buffer_items_56b, . - destroy_buffer_items_56b
.endif

// Frees a 56-byte record's list and name.
.ifndef FROM_C_destroy_icon_record
	.section .text.destroy_icon_record,"ax",@progbits
	.globl destroy_icon_record
	.type destroy_icon_record,@function
destroy_icon_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov rdi, qword ptr [rsi + 32]
	test rdi, rdi
	je .L500d5
	mov qword ptr [rbx + 40], rdi
	call operator_delete
.L500d5:
	test byte ptr [rbx], 1
	jne .L500e1
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L500e1:
	mov rdi, qword ptr [rbx + 16]
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
	.size destroy_icon_record, . - destroy_icon_record
.endif

// Fills the edges of a shape into the coverage buffer line by line.
.ifndef FROM_C_rasterize_edges_coverage
	.section .text.rasterize_edges_coverage,"ax",@progbits
	.globl rasterize_edges_coverage
	.type rasterize_edges_coverage,@function
rasterize_edges_coverage:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 312
	mov qword ptr [rbp - 272], r9
	mov dword ptr [rbp - 120], r8d
	mov dword ptr [rbp - 116], ecx
	mov qword ptr [rbp - 264], rdx
	mov qword ptr [rbp - 160], rsi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	xor eax, eax
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 288], rax
	movaps xmmword ptr [rbp - 304], xmm0
	mov rax, qword ptr [rdi]
	mov qword ptr [rbp - 72], rdi
	cmp qword ptr [rdi + 8], rax
	je .L50684
	movabs rdi, 922337203685477580
	mov r15d, 1
	movabs r8, -3689348814741910323
.L50281:
	cmp dword ptr [rax + 4*r15 - 4], 0
	je .L50666
	mov r14, qword ptr [rbp - 64]
	mov qword ptr [rbp - 56], r14
	mov rax, qword ptr [rbp - 72]
	mov rbx, qword ptr [rax + 48]
	mov r12, qword ptr [rax + 56]
	cmp rbx, r12
	je .L50666
.L502aa:
	mov ecx, dword ptr [rbx + 16]
	mov eax, dword ptr [rbx + 20]
	cmp ecx, r15d
	setne dl
	cmp eax, r15d
	setne sil
	test dl, sil
	jne .L50411
	cmp ecx, eax
	je .L50411
	xor ecx, ecx
	cmp eax, r15d
	sete cl
	mov rax, qword ptr [rbp - 160]
	movddup xmm0, qword ptr [rax]
	movddup xmm1, qword ptr [rax + 8]
	movddup xmm2, qword ptr [rax + 16]
	movss xmm3, dword ptr [rbx]
	movss xmm5, dword ptr [rbx + 4]
	movss xmm4, dword ptr [rbx + 8]
	shufps xmm3, xmm4, 0
	mulps xmm3, xmm0
	movss xmm0, dword ptr [rbx + 12]
	shufps xmm5, xmm0, 0
	mulps xmm5, xmm1
	addps xmm5, xmm3
	addps xmm5, xmm2
	lea r13d, [2*rcx - 1]
	mov rax, qword ptr [rbp - 48]
	cmp r14, rax
	jae .L50334
	movups xmmword ptr [r14], xmm5
	mov dword ptr [r14 + 16], r13d
	add r14, 20
	jmp .L5040d
.L50334:
	mov rcx, qword ptr [rbp - 64]
	sub r14, rcx
	sar r14, 2
	imul r14, r8
	lea rsi, [r14 + 1]
	cmp rsi, rdi
	ja .L50b4b
	sub rax, rcx
	sar rax, 2
	imul rax, r8
	lea rcx, [rax + rax]
	cmp rcx, rsi
	cmova rsi, rcx
	movabs rcx, 461168601842738790
	cmp rax, rcx
	cmovae rsi, rdi
	test rsi, rsi
	je .L5038f
	lea rdi, [rbp - 48]
	movaps xmmword ptr [rbp - 96], xmm5
	call allocate_array_20b
	movaps xmm5, xmmword ptr [rbp - 96]
	jmp .L50393
.L5038f:
	xor eax, eax
	xor edx, edx
.L50393:
	lea rcx, [r14 + 4*r14]
	lea rsi, [rax + 4*rcx]
	movups xmmword ptr [rsi], xmm5
	mov dword ptr [rsi + 16], r13d
	mov r8, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	cmp rdi, r8
	je .L503d3
.L503af:
	mov r9d, dword ptr [rdi - 4]
	mov dword ptr [rsi - 4], r9d
	movups xmm0, xmmword ptr [rdi - 20]
	lea r9, [rdi - 20]
	movups xmmword ptr [rsi - 20], xmm0
	add rsi, -20
	mov rdi, r9
	cmp r9, r8
	jne .L503af
	mov rdi, qword ptr [rbp - 64]
.L503d3:
	lea rdx, [rdx + 4*rdx]
	lea rdx, [rax + 4*rdx]
	lea r14, [rax + 4*rcx]
	add r14, 20
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 48], rdx
	test rdi, rdi
	je .L503f9
	call operator_delete
.L503f9:
	movabs rdi, 922337203685477580
	movabs r8, -3689348814741910323
.L5040d:
	mov qword ptr [rbp - 56], r14
.L50411:
	add rbx, 28
	cmp rbx, r12
	jne .L502aa
	cmp qword ptr [rbp - 64], r14
	je .L50666
	lea rdi, [rbp - 64]
	mov esi, dword ptr [rbp - 116]
	mov edx, dword ptr [rbp - 120]
	lea rcx, [rbp - 304]
	call fill_coverage_from_edges
	mov rax, qword ptr [rbp - 72]
	mov rax, qword ptr [rax]
	mov esi, dword ptr [rax + 4*r15 - 4]
	mov rdi, qword ptr [rbp - 264]
	call transform_shape_color
	movabs r8, -3689348814741910323
	movabs rdi, 922337203685477580
	mov ecx, eax
	mov edx, 255
	and ecx, edx
	xorps xmm1, xmm1
	cvtsi2ss xmm1, ecx
	divss xmm1, dword ptr [rip + int_16c898]
	mov rcx, qword ptr [rbp - 272]
	mov rdx, qword ptr [rcx]
	mov rsi, qword ptr [rcx + 8]
	mov qword ptr [rbp - 144], rdx
	sub rsi, rdx
	je .L50666
	mov ecx, eax
	shr ecx, 24
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ecx
	movss dword ptr [rbp - 224], xmm0
	mov ecx, eax
	shr ecx, 16
	mov edx, 255
	and ecx, edx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ecx
	movss dword ptr [rbp - 208], xmm0
	shr eax, 8
	and eax, edx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movss dword ptr [rbp - 192], xmm0
	sar rsi, 2
	mov rax, qword ptr [rbp - 304]
	cmp rsi, 1
	adc rsi, 0
	xor r14d, r14d
	movss dword ptr [rbp - 256], xmm1
	mov qword ptr [rbp - 240], rsi
	mov qword ptr [rbp - 152], rax
.L5050f:
	movss xmm2, dword ptr [rip + int_16c594]
	minss xmm2, dword ptr [rax + 4*r14]
	mulss xmm2, xmm1
	xorps xmm0, xmm0
	ucomiss xmm0, xmm2
	jae .L5065a
	mov rcx, qword ptr [rbp - 144]
	mov r13d, dword ptr [rcx + 4*r14]
	movss xmm0, dword ptr [rip + int_16c594]
	subss xmm0, xmm2
	movss dword ptr [rbp - 96], xmm0
	mov eax, r13d
	shr eax, 24
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	mulss xmm1, xmm0
	movaps xmm0, xmm2
	mulss xmm0, dword ptr [rip + int_16c898]
	addss xmm0, xmm1
	movss dword ptr [rbp - 112], xmm2
	call round_float_to_int
	mov r12, rax
	shl r12d, 24
	mov eax, r13d
	shr eax, 16
	mov ecx, 255
	and eax, ecx
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	mulss xmm1, dword ptr [rbp - 96]
	movss xmm0, dword ptr [rbp - 224]
	mulss xmm0, dword ptr [rbp - 112]
	addss xmm0, xmm1
	call round_float_to_int
	mov rbx, rax
	mov ecx, 255
	and ebx, ecx
	shl ebx, 16
	or ebx, r12d
	mov eax, r13d
	shr eax, 8
	and eax, ecx
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	mulss xmm1, dword ptr [rbp - 96]
	movss xmm0, dword ptr [rbp - 208]
	mulss xmm0, dword ptr [rbp - 112]
	addss xmm0, xmm1
	call round_float_to_int
	shl eax, 8
	movzx r12d, ax
	mov eax, 255
	and r13d, eax
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r13d
	or r12d, ebx
	mulss xmm0, dword ptr [rbp - 96]
	movss xmm1, dword ptr [rbp - 112]
	mulss xmm1, dword ptr [rbp - 192]
	addss xmm1, xmm0
	movaps xmm0, xmm1
	call round_float_to_int
	mov rsi, qword ptr [rbp - 240]
	movss xmm1, dword ptr [rbp - 256]
	movabs r8, -3689348814741910323
	movabs rdi, 922337203685477580
	mov ecx, 255
	and eax, ecx
	or eax, r12d
	mov rcx, qword ptr [rbp - 144]
	mov dword ptr [rcx + 4*r14], eax
	mov rax, qword ptr [rbp - 152]
.L5065a:
	inc r14
	cmp rsi, r14
	jne .L5050f
.L50666:
	inc r15
	mov rcx, qword ptr [rbp - 72]
	mov rax, qword ptr [rcx]
	mov rcx, qword ptr [rcx + 8]
	sub rcx, rax
	sar rcx, 2
	cmp r15, rcx
	jbe .L50281
.L50684:
	mov rdx, qword ptr [rbp - 72]
	mov rax, qword ptr [rdx + 24]
	cmp qword ptr [rdx + 32], rax
	je .L50b0f
	mov rcx, qword ptr [rbp - 160]
	movss xmm0, dword ptr [rcx + 8]
	mulss xmm0, dword ptr [rcx + 4]
	movss xmm1, dword ptr [rcx]
	mulss xmm1, dword ptr [rcx + 12]
	subss xmm1, xmm0
	andps xmm1, xmmword ptr [rip + block_16bde0]
	xorps xmm0, xmm0
	sqrtss xmm0, xmm1
	movss dword ptr [rbp - 164], xmm0
	mov r14d, 1
.L506d0:
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [rbp - 56], rcx
	movss xmm0, dword ptr [rax + 8*r14 - 8]
	mulss xmm0, dword ptr [rbp - 164]
	movss xmm1, dword ptr [rip + int_16c594]
	maxss xmm1, xmm0
	mulss xmm1, dword ptr [rip + int_16c700]
	movss dword ptr [rbp - 124], xmm1
	lea rax, [rbp - 64]
	mov qword ptr [rbp - 280], rax
	lea rax, [rbp - 124]
	mov qword ptr [rbp - 352], rax
	lea rax, [rbp - 280]
	mov qword ptr [rbp - 344], rax
	mov rbx, qword ptr [rdx + 48]
	mov r15, qword ptr [rdx + 56]
	cmp rbx, r15
	je .L50af0
	lea r12, [rbp - 336]
	lea r13, [rbp - 352]
.L50743:
	cmp dword ptr [rbx + 24], r14d
	jne .L508ba
	mov rax, qword ptr [rbp - 160]
	movddup xmm0, qword ptr [rax]
	movddup xmm1, qword ptr [rax + 8]
	movddup xmm2, qword ptr [rax + 16]
	movss xmm3, dword ptr [rbx]
	movss xmm5, dword ptr [rbx + 4]
	movss xmm4, dword ptr [rbx + 8]
	shufps xmm3, xmm4, 0
	mulps xmm3, xmm0
	movss xmm0, dword ptr [rbx + 12]
	shufps xmm5, xmm0, 0
	mulps xmm5, xmm1
	addps xmm5, xmm3
	addps xmm5, xmm2
	movaps xmm0, xmm5
	unpckhpd xmm0, xmm5
	movaps xmmword ptr [rbp - 144], xmm0
	subss xmm0, xmm5
	movshdup xmm1, xmm5
	movaps xmmword ptr [rbp - 96], xmm5
	movaps xmm2, xmm5
	shufps xmm2, xmm5, 255
	movaps xmmword ptr [rbp - 256], xmm2
	movaps xmmword ptr [rbp - 240], xmm1
	subss xmm2, xmm1
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmmword ptr [rbp - 112], xmm2
	movaps xmm1, xmm2
	call hypotf
	ucomiss xmm0, dword ptr [rip + int_16c598]
	jbe .L50891
	movaps xmm1, xmmword ptr [rbp - 112]
	xorps xmm1, xmmword ptr [rip + block_16c1e0]
	movaps xmmword ptr [rbp - 112], xmm1
	movss xmm1, dword ptr [rbp - 124]
	movaps xmmword ptr [rbp - 208], xmm1
	mov edi, 32
	movaps xmmword ptr [rbp - 192], xmm0
	call operator_new
	mov qword ptr [rbp - 336], rax
	lea rcx, [rax + 32]
	mov qword ptr [rbp - 320], rcx
	movaps xmm0, xmmword ptr [rbp - 112]
	insertps xmm0, dword ptr [rbp - 224], 28
	movddup xmm0, xmm0
	movaps xmm1, xmmword ptr [rbp - 192]
	shufps xmm1, xmm1, 0
	divps xmm0, xmm1
	movaps xmm2, xmmword ptr [rbp - 208]
	shufps xmm2, xmm2, 0
	mulps xmm2, xmm0
	movaps xmm1, xmmword ptr [rbp - 96]
	movaps xmm0, xmm1
	addps xmm0, xmm2
	movups xmmword ptr [rax], xmm0
	movaps xmm0, xmm1
	shufps xmm0, xmm1, 78
	subps xmm0, xmm2
	movups xmmword ptr [rax + 16], xmm0
	mov qword ptr [rbp - 328], rcx
	lea rdi, [rbp - 280]
	mov rsi, r12
	call join_edge_segments
	mov rdi, qword ptr [rbp - 336]
	test rdi, rdi
	je .L50891
	mov qword ptr [rbp - 328], rdi
	call operator_delete
.L50891:
	mov rdi, r13
	movaps xmm0, xmmword ptr [rbp - 96]
	movaps xmm1, xmmword ptr [rbp - 240]
	call flatten_curves_to_edges
	mov rdi, r13
	movaps xmm0, xmmword ptr [rbp - 144]
	movaps xmm1, xmmword ptr [rbp - 256]
	call flatten_curves_to_edges
.L508ba:
	add rbx, 28
	cmp rbx, r15
	jne .L50743
	mov rax, qword ptr [rbp - 64]
	cmp rax, qword ptr [rbp - 56]
	je .L50af0
	lea rdi, [rbp - 64]
	mov esi, dword ptr [rbp - 116]
	mov edx, dword ptr [rbp - 120]
	lea rcx, [rbp - 304]
	call fill_coverage_from_edges
	mov rax, qword ptr [rbp - 72]
	mov rax, qword ptr [rax + 24]
	mov esi, dword ptr [rax + 8*r14 - 4]
	mov rdi, qword ptr [rbp - 264]
	call transform_shape_color
	mov ecx, eax
	mov edx, 255
	and ecx, edx
	xorps xmm1, xmm1
	cvtsi2ss xmm1, ecx
	divss xmm1, dword ptr [rip + int_16c898]
	mov rcx, qword ptr [rbp - 272]
	mov rdx, qword ptr [rcx]
	mov rsi, qword ptr [rcx + 8]
	mov qword ptr [rbp - 144], rdx
	sub rsi, rdx
	je .L50af0
	mov ecx, eax
	shr ecx, 24
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ecx
	movss dword ptr [rbp - 224], xmm0
	mov ecx, eax
	shr ecx, 16
	mov edx, 255
	and ecx, edx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ecx
	movss dword ptr [rbp - 208], xmm0
	shr eax, 8
	and eax, edx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movss dword ptr [rbp - 192], xmm0
	sar rsi, 2
	mov rax, qword ptr [rbp - 304]
	cmp rsi, 1
	adc rsi, 0
	xor r13d, r13d
	mov qword ptr [rbp - 152], r14
	movss dword ptr [rbp - 256], xmm1
	mov qword ptr [rbp - 240], rsi
	mov qword ptr [rbp - 312], rax
.L509b0:
	movss xmm2, dword ptr [rip + int_16c594]
	minss xmm2, dword ptr [rax + 4*r13]
	mulss xmm2, xmm1
	xorps xmm0, xmm0
	ucomiss xmm0, xmm2
	jae .L50ae4
	mov rcx, qword ptr [rbp - 144]
	mov r15d, dword ptr [rcx + 4*r13]
	movss xmm0, dword ptr [rip + int_16c594]
	subss xmm0, xmm2
	movss dword ptr [rbp - 96], xmm0
	mov eax, r15d
	shr eax, 24
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	mulss xmm1, xmm0
	movaps xmm0, xmm2
	mulss xmm0, dword ptr [rip + int_16c898]
	addss xmm0, xmm1
	movss dword ptr [rbp - 112], xmm2
	call round_float_to_int
	mov r12, rax
	shl r12d, 24
	mov eax, r15d
	shr eax, 16
	mov r14d, 255
	and eax, r14d
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	mulss xmm1, dword ptr [rbp - 96]
	movss xmm0, dword ptr [rbp - 224]
	mulss xmm0, dword ptr [rbp - 112]
	addss xmm0, xmm1
	call round_float_to_int
	mov rbx, rax
	and ebx, r14d
	shl ebx, 16
	or ebx, r12d
	mov eax, r15d
	shr eax, 8
	and eax, r14d
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	mulss xmm1, dword ptr [rbp - 96]
	movss xmm0, dword ptr [rbp - 208]
	mulss xmm0, dword ptr [rbp - 112]
	addss xmm0, xmm1
	call round_float_to_int
	shl eax, 8
	movzx r12d, ax
	and r15d, r14d
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r15d
	or r12d, ebx
	mulss xmm0, dword ptr [rbp - 96]
	movss xmm1, dword ptr [rbp - 112]
	mulss xmm1, dword ptr [rbp - 192]
	addss xmm1, xmm0
	movaps xmm0, xmm1
	call round_float_to_int
	mov rsi, qword ptr [rbp - 240]
	movss xmm1, dword ptr [rbp - 256]
	and eax, r14d
	mov r14, qword ptr [rbp - 152]
	or eax, r12d
	mov rcx, qword ptr [rbp - 144]
	mov dword ptr [rcx + 4*r13], eax
	mov rax, qword ptr [rbp - 312]
.L50ae4:
	inc r13
	cmp rsi, r13
	jne .L509b0
.L50af0:
	inc r14
	mov rdx, qword ptr [rbp - 72]
	mov rax, qword ptr [rdx + 24]
	mov rcx, qword ptr [rdx + 32]
	sub rcx, rax
	sar rcx, 3
	cmp r14, rcx
	jbe .L506d0
.L50b0f:
	mov rdi, qword ptr [rbp - 304]
	test rdi, rdi
	je .L50b27
	mov qword ptr [rbp - 296], rdi
	call operator_delete
.L50b27:
	mov rdi, qword ptr [rbp - 64]
	test rdi, rdi
	je .L50b39
	mov qword ptr [rbp - 56], rdi
	call operator_delete
.L50b39:
	add rsp, 312
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L50b4b:
	lea rdi, [rbp - 64]
	call throw_vector_length_error_20b
	.size rasterize_edges_coverage, . - rasterize_edges_coverage
.endif

// Collects edge crossings per sample line, sorts them and fills the covered spans.
.ifndef FROM_C_fill_coverage_from_edges
	.section .text.fill_coverage_from_edges,"ax",@progbits
	.globl fill_coverage_from_edges
	.type fill_coverage_from_edges,@function
fill_coverage_from_edges:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov r14, rcx
	mov r15d, esi
	mov qword ptr [rbp - 144], rdi
	movsxd r12, esi
	mov dword ptr [rbp - 44], edx
	movsxd rbx, edx
	mov rsi, rbx
	imul rsi, r12
	lea r13, [rbp - 80]
	mov dword ptr [r13], 0
	mov rdi, rcx
	mov rdx, r13
	call vector_assign_int_value
	xorps xmm0, xmm0
	movaps xmmword ptr [r13], xmm0
	mov qword ptr [r13 + 16], 0
	test ebx, ebx
	jle .L50ee3
	movabs rdi, 2305843009213693951
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r12d
	movss dword ptr [rbp - 88], xmm0
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 120], rax
	lea rax, [4*r12]
	mov qword ptr [rbp - 112], rax
	xor r8d, r8d
	movss xmm6, dword ptr [rip + int_16c6b0]
	xor r13d, r13d
	xor eax, eax
	mov qword ptr [rbp - 136], r14
	mov dword ptr [rbp - 92], r15d
.L50bf6:
	mov qword ptr [rbp - 128], rax
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movss dword ptr [rbp - 84], xmm0
	xor eax, eax
	mov qword ptr [rbp - 152], r8
.L50c0f:
	mov dword ptr [rbp - 96], eax
	xorps xmm4, xmm4
	cvtsi2ss xmm4, eax
	addss xmm4, dword ptr [rip + int_16c700]
	mulss xmm4, xmm6
	mov qword ptr [rbp - 72], r13
	mov rax, qword ptr [rbp - 144]
	mov r15, qword ptr [rax]
	mov rbx, qword ptr [rax + 8]
	cmp r15, rbx
	je .L50da0
	addss xmm4, dword ptr [rbp - 84]
	movss dword ptr [rbp - 44], xmm4
.L50c4a:
	movss xmm1, dword ptr [r15 + 4]
	movss xmm0, dword ptr [r15 + 12]
	ucomiss xmm1, xmm0
	jne .L50c61
	jnp .L50d93
.L50c61:
	movaps xmm2, xmm1
	minss xmm2, xmm0
	ucomiss xmm2, xmm4
	ja .L50d93
	movaps xmm2, xmm0
	maxss xmm2, xmm1
	ucomiss xmm4, xmm2
	jae .L50d93
	mov eax, dword ptr [r15 + 16]
	mov r14d, eax
	neg r14d
	ucomiss xmm0, xmm1
	movaps xmm2, xmm4
	subss xmm2, xmm1
	movss xmm3, dword ptr [r15]
	movss xmm5, dword ptr [r15 + 8]
	subss xmm5, xmm3
	mulss xmm5, xmm2
	subss xmm0, xmm1
	cmova r14d, eax
	divss xmm5, xmm0
	addss xmm5, xmm3
	mov rax, qword ptr [rbp - 64]
	cmp r13, rax
	jae .L50cd4
	movss dword ptr [r13], xmm5
	mov dword ptr [r13 + 4], r14d
	add r13, 8
	jmp .L50d8f
.L50cd4:
	mov rcx, qword ptr [rbp - 80]
	sub r13, rcx
	sar r13, 3
	lea rdx, [r13 + 1]
	cmp rdx, rdi
	ja .L50ef2
	sub rax, rcx
	mov rsi, rax
	sar rsi, 2
	cmp rsi, rdx
	cmovbe rsi, rdx
	movabs rcx, 9223372036854775800
	cmp rax, rcx
	cmovae rsi, rdi
	test rsi, rsi
	je .L50d28
	lea rdi, [rbp - 64]
	movss dword ptr [rbp - 100], xmm5
	call allocate_edge_array
	movss xmm5, dword ptr [rbp - 100]
	jmp .L50d2c
.L50d28:
	xor eax, eax
	xor edx, edx
.L50d2c:
	lea rcx, [rax + 8*r13]
	movss dword ptr [rcx], xmm5
	mov dword ptr [rcx + 4], r14d
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 72]
	cmp rdi, rsi
	je .L50d5e
.L50d45:
	mov r8, qword ptr [rdi - 8]
	add rdi, -8
	mov qword ptr [rcx - 8], r8
	add rcx, -8
	cmp rdi, rsi
	jne .L50d45
	mov rdi, qword ptr [rbp - 80]
.L50d5e:
	lea rdx, [rax + 8*rdx]
	lea r13, [rax + 8*r13]
	add r13, 8
	mov qword ptr [rbp - 80], rcx
	mov qword ptr [rbp - 72], r13
	mov qword ptr [rbp - 64], rdx
	test rdi, rdi
	je .L50d80
	call operator_delete
.L50d80:
	movabs rdi, 2305843009213693951
	movss xmm4, dword ptr [rbp - 44]
.L50d8f:
	mov qword ptr [rbp - 72], r13
.L50d93:
	add r15, 20
	cmp r15, rbx
	jne .L50c4a
.L50da0:
	mov rdi, qword ptr [rbp - 80]
	mov rax, r13
	sub rax, rdi
	sar rax, 3
	bsr rax, rax
	xor eax, 63
	add eax, eax
	xor rax, 126
	cmp r13, rdi
	mov ecx, 0
	cmovne rcx, rax
	mov rsi, r13
	lea rdx, [rbp - 45]
	mov r8d, 1
	call sort_edge_crossings
	movss xmm6, dword ptr [rip + int_16c6b0]
	movss xmm5, dword ptr [rbp - 88]
	mov r13, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 72]
	sub rax, r13
	sar rax, 3
	cmp rax, 2
	mov r14, qword ptr [rbp - 136]
	mov r15d, dword ptr [rbp - 92]
	mov r8, qword ptr [rbp - 152]
	jb .L50ea4
	xor ecx, ecx
	mov esi, 1
	xor edx, edx
.L50e1a:
	mov rdi, rcx
	mov rcx, rsi
	add edx, dword ptr [r13 + 8*rdi + 4]
	je .L50e97
	xorps xmm0, xmm0
	maxss xmm0, dword ptr [r13 + 8*rdi]
	cvttss2si esi, xmm0
	cmp esi, r15d
	jge .L50e97
	movaps xmm1, xmm5
	minss xmm1, dword ptr [r13 + 8*rcx]
	cvttps2dq xmm2, xmm0
	cvtdq2ps xmm2, xmm2
	ucomiss xmm1, xmm2
	jbe .L50e97
	movsxd rsi, esi
	mov rdi, qword ptr [r14]
	add rdi, r8
	inc rsi
.L50e5c:
	movaps xmm4, xmm2
	maxss xmm4, xmm0
	xorps xmm2, xmm2
	cvtsi2ss xmm2, esi
	movaps xmm3, xmm2
	minss xmm3, xmm1
	ucomiss xmm3, xmm4
	jbe .L50e8a
	subss xmm3, xmm4
	mulss xmm3, xmm6
	addss xmm3, dword ptr [rdi + 4*rsi - 4]
	movss dword ptr [rdi + 4*rsi - 4], xmm3
.L50e8a:
	cmp rsi, r12
	jge .L50e97
	inc rsi
	ucomiss xmm1, xmm2
	ja .L50e5c
.L50e97:
	lea rsi, [rcx + 1]
	cmp rsi, rax
	jne .L50e1a
.L50ea4:
	mov eax, dword ptr [rbp - 96]
	inc eax
	cmp eax, 4
	movabs rdi, 2305843009213693951
	jne .L50c0f
	mov rax, qword ptr [rbp - 128]
	inc rax
	add r8, qword ptr [rbp - 112]
	cmp rax, qword ptr [rbp - 120]
	jne .L50bf6
	mov rdi, qword ptr [rbp - 80]
	test rdi, rdi
	je .L50ee3
	mov qword ptr [rbp - 72], rdi
	call operator_delete
.L50ee3:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L50ef2:
	lea rdi, [rbp - 80]
	call throw_vector_length_error_edges
	int3
	.size fill_coverage_from_edges, . - fill_coverage_from_edges
.endif

// Applies a color transform to a packed color and clamps it.
.ifndef FROM_C_transform_shape_color
	.section .text.transform_shape_color,"ax",@progbits
	.globl transform_shape_color
	.type transform_shape_color,@function
transform_shape_color:
	push rbp
	mov rbp, rsp
	mov eax, esi
	shr eax, 24
	mov ecx, esi
	shr ecx, 16
	mov edx, 255
	and ecx, edx
	mov r8d, esi
	shr r8d, 8
	and r8d, edx
	and esi, edx
	movd xmm0, eax
	pinsrd xmm0, ecx, 1
	pinsrd xmm0, r8d, 2
	pinsrd xmm0, esi, 3
	movdqu xmm1, xmmword ptr [rdi]
	pmulld xmm1, xmm0
	movdqu xmm0, xmmword ptr [rdi + 16]
	movdqa xmm2, xmm1
	psrad xmm2, 31
	psrld xmm2, 24
	paddd xmm2, xmm1
	psrad xmm2, 8
	paddd xmm2, xmm0
	pminsd xmm2, xmmword ptr [rip + block_16c1d0]
	pxor xmm0, xmm0
	pmaxsd xmm0, xmm2
	movd eax, xmm0
	shl eax, 24
	pextrd ecx, xmm0, 1
	shl ecx, 16
	or ecx, eax
	pextrd edx, xmm0, 2
	pextrd eax, xmm0, 3
	shl edx, 8
	or eax, edx
	or eax, ecx
	pop rbp
	ret
	.size transform_shape_color, . - transform_shape_color
.endif

// Chains line segments with matching ends into contours.
.ifndef FROM_C_join_edge_segments
	.section .text.join_edge_segments,"ax",@progbits
	.globl join_edge_segments
	.type join_edge_segments,@function
join_edge_segments:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rax, qword ptr [rsi]
	mov rdx, qword ptr [rsi + 8]
	mov rcx, rdx
	sub rcx, rax
	je .L511e0
	mov rbx, rsi
	sar rcx, 3
	xor esi, esi
	cmp rcx, 1
	sbb rsi, rcx
	xorps xmm2, xmm2
	mov r9d, 1
.L50fd3:
	cmp rcx, r9
	mov r8d, 0
	cmovne r8, r9
	movss xmm0, dword ptr [rax + 8*r9 - 4]
	mulss xmm0, dword ptr [rax + 8*r8]
	movss xmm1, dword ptr [rax + 8*r9 - 8]
	mulss xmm1, dword ptr [rax + 8*r8 + 4]
	subss xmm1, xmm0
	addss xmm2, xmm1
	lea r8, [rsi + r9]
	inc r8
	inc r9
	cmp r8, 1
	jne .L50fd3
	cmp rdx, rax
	je .L511e0
	movabs r8, 922337203685477580
	xor r12d, r12d
	xorps xmm0, xmm0
	movabs r9, -3689348814741910323
	mov qword ptr [rbp - 72], rdi
.L5103a:
	mov rdx, r12
	inc r12
	cmp r12, rcx
	mov ecx, 0
	cmovne rcx, r12
	ucomiss xmm2, xmm0
	mov rsi, rcx
	cmovb rsi, rdx
	cmovae rcx, rdx
	mov r15, qword ptr [rdi]
	movss xmm5, dword ptr [rax + 8*rcx]
	movss xmm4, dword ptr [rax + 8*rcx + 4]
	movss xmm3, dword ptr [rax + 8*rsi]
	movss xmm1, dword ptr [rax + 8*rsi + 4]
	mov r13, qword ptr [r15 + 8]
	mov rax, qword ptr [r15 + 16]
	cmp r13, rax
	jae .L510a9
	movss dword ptr [r13], xmm5
	movss dword ptr [r13 + 4], xmm4
	movss dword ptr [r13 + 8], xmm3
	movss dword ptr [r13 + 12], xmm1
	mov dword ptr [r13 + 16], 1
	add r13, 20
	jmp .L511c5
.L510a9:
	mov rcx, qword ptr [r15]
	sub r13, rcx
	sar r13, 2
	imul r13, r9
	lea rsi, [r13 + 1]
	cmp rsi, r8
	ja .L511ef
	movss dword ptr [rbp - 44], xmm2
	sub rax, rcx
	sar rax, 2
	imul rax, r9
	lea rcx, [rax + rax]
	cmp rcx, rsi
	cmova rsi, rcx
	movabs rcx, 461168601842738790
	cmp rax, rcx
	mov r14, r8
	cmovae rsi, r8
	test rsi, rsi
	je .L5112b
	lea rdi, [r15 + 16]
	movss dword ptr [rbp - 60], xmm1
	movss dword ptr [rbp - 56], xmm3
	movss dword ptr [rbp - 52], xmm4
	movss dword ptr [rbp - 48], xmm5
	call allocate_array_20b
	movss xmm5, dword ptr [rbp - 48]
	movss xmm4, dword ptr [rbp - 52]
	movss xmm3, dword ptr [rbp - 56]
	movss xmm1, dword ptr [rbp - 60]
	jmp .L5112f
.L5112b:
	xor eax, eax
	xor edx, edx
.L5112f:
	lea rcx, [4*r13]
	add rcx, r13
	lea rsi, [rax + 4*rcx]
	movss dword ptr [rsi], xmm5
	movss dword ptr [rsi + 4], xmm4
	movss dword ptr [rsi + 8], xmm3
	movss dword ptr [rsi + 12], xmm1
	mov dword ptr [rsi + 16], 1
	mov r8, qword ptr [r15]
	mov rdi, qword ptr [r15 + 8]
	cmp rdi, r8
	je .L51187
.L51164:
	mov r9d, dword ptr [rdi - 4]
	mov dword ptr [rsi - 4], r9d
	movups xmm0, xmmword ptr [rdi - 20]
	lea r9, [rdi - 20]
	movups xmmword ptr [rsi - 20], xmm0
	add rsi, -20
	mov rdi, r9
	cmp r9, r8
	jne .L51164
	mov rdi, qword ptr [r15]
.L51187:
	lea rdx, [rdx + 4*rdx]
	lea rdx, [rax + 4*rdx]
	lea r13, [rax + 4*rcx]
	add r13, 20
	mov qword ptr [r15], rsi
	mov qword ptr [r15 + 8], r13
	mov qword ptr [r15 + 16], rdx
	test rdi, rdi
	je .L511ac
	call operator_delete
.L511ac:
	movss xmm2, dword ptr [rbp - 44]
	mov r8, r14
	mov rdi, qword ptr [rbp - 72]
	xorps xmm0, xmm0
	movabs r9, -3689348814741910323
.L511c5:
	mov qword ptr [r15 + 8], r13
	mov rax, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	sub rcx, rax
	sar rcx, 3
	cmp r12, rcx
	jb .L5103a
.L511e0:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L511ef:
	mov rdi, r15
	call throw_vector_length_error_20b
	int3
	.size join_edge_segments, . - join_edge_segments
.endif

// Splits curves into eight line steps and passes them on as edges.
.ifndef FROM_C_flatten_curves_to_edges
	.section .text.flatten_curves_to_edges,"ax",@progbits
	.globl flatten_curves_to_edges
	.type flatten_curves_to_edges,@function
flatten_curves_to_edges:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rbx, rdi
	movabs r15, 2305843009213693951
	xorps xmm2, xmm2
	lea rax, [rbp - 48]
	movaps xmmword ptr [rax - 16], xmm2
	mov qword ptr [rax], 0
	insertps xmm0, xmm1, 16
	movaps xmmword ptr [rbp - 112], xmm0
	xor r12d, r12d
	xor r14d, r14d
.L51238:
	mov r13, qword ptr [rbx]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r14d
	mulss xmm0, dword ptr [rip + fonts_int_16c7c8]
	movss dword ptr [rbp - 68], xmm0
	call import_thunk_math_1e0
	movaps xmmword ptr [rbp - 96], xmm0
	movss xmm0, dword ptr [rbp - 68]
	call import_thunk_math_268
	movss xmm1, dword ptr [r13]
	movsldup xmm1, xmm1
	movaps xmm2, xmmword ptr [rbp - 96]
	insertps xmm2, xmm0, 16
	movaps xmm0, xmm2
	mulps xmm0, xmm1
	addps xmm0, xmmword ptr [rbp - 112]
	mov rax, qword ptr [rbp - 48]
	cmp r12, rax
	jae .L51298
	movlps qword ptr [r12], xmm0
	add r12, 8
	jmp .L5133e
.L51298:
	mov rcx, qword ptr [rbp - 64]
	sub r12, rcx
	sar r12, 3
	lea rdx, [r12 + 1]
	cmp rdx, r15
	ja .L5137f
	sub rax, rcx
	mov rsi, rax
	sar rsi, 2
	cmp rsi, rdx
	cmovbe rsi, rdx
	movabs rcx, 9223372036854775800
	cmp rax, rcx
	cmovae rsi, r15
	test rsi, rsi
	je .L512eb
	lea rdi, [rbp - 48]
	movaps xmmword ptr [rbp - 96], xmm0
	call allocate_point_array
	movaps xmm0, xmmword ptr [rbp - 96]
	jmp .L512ef
.L512eb:
	xor eax, eax
	xor edx, edx
.L512ef:
	lea rcx, [rax + 8*r12]
	movlps qword ptr [rcx], xmm0
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	cmp rdi, rsi
	je .L5131c
.L51303:
	mov r8, qword ptr [rdi - 8]
	add rdi, -8
	mov qword ptr [rcx - 8], r8
	add rcx, -8
	cmp rdi, rsi
	jne .L51303
	mov rdi, qword ptr [rbp - 64]
.L5131c:
	lea rdx, [rax + 8*rdx]
	lea r12, [rax + 8*r12]
	add r12, 8
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 48], rdx
	test rdi, rdi
	je .L5133e
	call operator_delete
.L5133e:
	mov qword ptr [rbp - 56], r12
	inc r14d
	cmp r14d, 8
	jne .L51238
	mov rdi, qword ptr [rbx + 8]
	lea rbx, [rbp - 64]
	mov rsi, rbx
	call join_edge_segments
	mov rdi, qword ptr [rbx]
	test rdi, rdi
	je .L51370
	mov qword ptr [rbp - 56], rdi
	call operator_delete
.L51370:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L5137f:
	lea rdi, [rbp - 64]
	call throw_vector_length_error_points
	.size flatten_curves_to_edges, . - flatten_curves_to_edges
.endif

// Introsort of crossings by position and direction.
.ifndef FROM_C_sort_edge_crossings
	.section .text.sort_edge_crossings,"ax",@progbits
	.globl sort_edge_crossings
	.type sort_edge_crossings,@function
sort_edge_crossings:
.L5156e:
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
.L5158f:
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
.L515b9:
	mov rax, r12
	sub rax, r14
	sar rax, 3
	cmp rax, 5
	jbe .L51768
	cmp rax, 23
	jle .L517fe
	cmp r15, 1
	je .L51814
	mov qword ptr [rbp - 64], r15
	mov r15, rax
	shr r15
	lea r13, [r14 + 8*r15]
	cmp rax, 129
	jb .L51680
	mov rdi, r14
	mov rsi, r13
	mov rdx, qword ptr [rbp - 56]
	mov rcx, rbx
	call sort_three_crossings
	lea rdi, [r14 + 8]
	lea r12, [r14 + 8*r15]
	add r12, -8
	mov rsi, r12
	mov rdx, qword ptr [rbp - 80]
	mov rcx, rbx
	call sort_three_crossings
	lea rdi, [r14 + 16]
	lea r15, [r14 + 8*r15]
	add r15, 8
	mov rsi, r15
	mov rdx, qword ptr [rbp - 72]
	mov rcx, rbx
	call sort_three_crossings
	mov rdi, r12
	mov r12, qword ptr [rbp - 88]
	mov rsi, r13
	mov rdx, r15
	mov rcx, rbx
	call sort_three_crossings
	movss xmm0, dword ptr [r14]
	movss xmm1, dword ptr [r15 - 8]
	movss dword ptr [r14], xmm1
	movss dword ptr [r15 - 8], xmm0
	mov eax, dword ptr [r14 + 4]
	mov ecx, dword ptr [r15 - 4]
	mov dword ptr [r14 + 4], ecx
	mov dword ptr [r15 - 4], eax
	jmp .L51692
.L51680:
	mov rdi, r13
	mov rsi, r14
	mov rdx, qword ptr [rbp - 56]
	mov rcx, rbx
	call sort_three_crossings
.L51692:
	test byte ptr [rbp - 44], 1
	mov r15, qword ptr [rbp - 64]
	jne .L516d4
	movss xmm0, dword ptr [r14 - 8]
	movss xmm1, dword ptr [r14]
	ucomiss xmm1, xmm0
	ja .L516d4
	ucomiss xmm0, xmm1
	ja .L516bb
	mov eax, dword ptr [r14 - 4]
	cmp eax, dword ptr [r14 + 4]
	jl .L516d4
.L516bb:
	mov rdi, r14
	mov rsi, r12
	mov rdx, rbx
	call partition_crossings_equal_left
	mov r14, rax
	inc r15
	jmp .L515b9
.L516d4:
	lea rdi, [rbp - 104]
	mov rsi, r14
	mov rdx, r12
	mov rcx, rbx
	call partition_crossings_equal_right
	mov r13, qword ptr [rbp - 104]
	neg r15
	cmp byte ptr [rbp - 96], 0
	je .L51735
	mov rdi, r14
	mov rsi, r13
	mov rdx, rbx
	call try_insertion_sort_crossings
	mov byte ptr [rbp - 64], al
	lea rdi, [r13 + 8]
	mov qword ptr [rbp - 56], rdi
	mov rsi, r12
	mov rdx, rbx
	call try_insertion_sort_crossings
	test al, al
	je .L51726
	cmp byte ptr [rbp - 64], 0
	je .L51760
	jmp .L51852
.L51726:
	cmp byte ptr [rbp - 64], 0
	je .L51735
	mov r13, r12
	mov r14, qword ptr [rbp - 56]
	jmp .L51760
.L51735:
	mov eax, dword ptr [rbp - 44]
	and al, 1
	movzx r8d, al
	mov rdi, r14
	mov rsi, r13
	mov rdx, rbx
	mov rcx, r15
	call .L5156e
	mov r14, r13
	add r14, 8
	mov dword ptr [rbp - 44], 0
	mov r13, r12
.L51760:
	mov r12, r13
	jmp .L5158f
.L51768:
	lea rcx, [rip + jpt_51776]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	movss xmm0, dword ptr [r12 - 8]
	movss xmm1, dword ptr [r14]
	ucomiss xmm1, xmm0
	jbe .L5182c
	mov eax, dword ptr [r14 + 4]
	mov ecx, dword ptr [r12 - 4]
.L51796:
	movss dword ptr [r14], xmm0
	movss dword ptr [r12 - 8], xmm1
	mov dword ptr [r14 + 4], ecx
	mov dword ptr [r12 - 4], eax
	jmp .L51852
	lea rsi, [r14 + 8]
	mov rdi, r14
	mov rdx, qword ptr [rbp - 56]
	mov rcx, rbx
	call sort_three_crossings
	jmp .L51852
	lea rsi, [r14 + 8]
	lea rdx, [r14 + 16]
	lea rcx, [r14 + 24]
	mov rdi, r14
	mov r8, qword ptr [rbp - 56]
	mov r9, rbx
	call sort_five_crossings
	jmp .L51852
	lea rsi, [r14 + 8]
	lea rdx, [r14 + 16]
	mov rdi, r14
	mov rcx, qword ptr [rbp - 56]
	mov r8, rbx
	call sort_four_crossings
	jmp .L51852
.L517fe:
	test byte ptr [rbp - 44], 1
	jne .L51844
	mov rdi, r14
	mov rsi, r12
	mov rdx, rbx
	call insertion_sort_crossings_unguarded
	jmp .L51852
.L51814:
	cmp r14, r12
	je .L51852
	mov rdi, r14
	mov rsi, r12
	mov rdx, r12
	mov rcx, rbx
	call heap_sort_crossings_if_needed
	jmp .L51852
.L5182c:
	ucomiss xmm0, xmm1
	ja .L51852
	mov ecx, dword ptr [r12 - 4]
	mov eax, dword ptr [r14 + 4]
	cmp ecx, eax
	jl .L51796
	jmp .L51852
.L51844:
	mov rdi, r14
	mov rsi, r12
	mov rdx, rbx
	call insertion_sort_crossings
.L51852:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sort_edge_crossings, . - sort_edge_crossings
.endif

// Starts the guarded insertion sort on a range with two or more items.
.ifndef FROM_C_insertion_sort_crossings
	.section .text.insertion_sort_crossings,"ax",@progbits
	.globl insertion_sort_crossings
	.type insertion_sort_crossings,@function
insertion_sort_crossings:
	cmp rdi, rsi
	je inside_51923
	lea r8, [rdi + 8]
	cmp r8, rsi
	je inside_51923
	.size insertion_sort_crossings, . - insertion_sort_crossings
.endif

// Insertion sorts crossings by position with a lower bound check.
.ifndef FROM_C_insert_crossings_guarded
	.section .text.insert_crossings_guarded,"ax",@progbits
	.globl insert_crossings_guarded
	.type insert_crossings_guarded,@function
insert_crossings_guarded:
	push rbp
	mov rbp, rsp
	xor eax, eax
	mov rcx, rdi
.L51880:
	mov rdx, rcx
	mov rcx, r8
	movss xmm1, dword ptr [rdx]
	movss xmm0, dword ptr [rdx + 8]
	ucomiss xmm1, xmm0
	jbe .L518ec
	mov r9d, dword ptr [rdx + 4]
	mov r8d, dword ptr [rdx + 12]
.L5189c:
	movss dword ptr [rdx + 8], xmm1
	mov dword ptr [rcx + 4], r9d
	mov r9, rdi
	cmp rdx, rdi
	je .L51908
	mov r9, rax
.L518b0:
	movss xmm1, dword ptr [rdi + r9 - 8]
	ucomiss xmm1, xmm0
	jbe .L518c3
	mov r10d, dword ptr [rdi + r9 - 4]
	jmp .L518d2
.L518c3:
	ucomiss xmm0, xmm1
	ja .L51900
	mov r10d, dword ptr [rdi + r9 - 4]
	cmp r8d, r10d
	jge .L51905
.L518d2:
	add rdx, -8
	movss dword ptr [rdi + r9], xmm1
	mov dword ptr [rdi + r9 + 4], r10d
	add r9, -8
	jne .L518b0
	mov r9, rdi
	jmp .L51908
.L518ec:
	ucomiss xmm0, xmm1
	ja .L51911
	mov r9d, dword ptr [rdx + 4]
	mov r8d, dword ptr [rdx + 12]
	cmp r8d, r9d
	jl .L5189c
	jmp .L51911
.L51900:
	mov r9, rdx
	jmp .L51908
.L51905:
	add r9, rdi
.L51908:
	movss dword ptr [r9], xmm0
	mov dword ptr [r9 + 4], r8d
.L51911:
	lea r8, [rcx + 8]
	add rax, 8
	cmp r8, rsi
	jne .L51880
	pop rbp
	.globl inside_51923
inside_51923:
	ret
	.size insert_crossings_guarded, . - insert_crossings_guarded
.endif

// Starts the unguarded insertion sort on a range with two or more items.
.ifndef FROM_C_insertion_sort_crossings_unguarded
	.section .text.insertion_sort_crossings_unguarded,"ax",@progbits
	.globl insertion_sort_crossings_unguarded
	.type insertion_sort_crossings_unguarded,@function
insertion_sort_crossings_unguarded:
	cmp rdi, rsi
	.byte 0x74,0x6a
	lea rcx, [rdi + 8]
	cmp rcx, rsi
	.byte 0x74,0x61
	.size insertion_sort_crossings_unguarded, . - insertion_sort_crossings_unguarded
.endif

// Insertion sorts crossings without a lower bound check.
.ifndef FROM_C_insert_crossings_unguarded
	.section .text.insert_crossings_unguarded,"ax",@progbits
	.globl insert_crossings_unguarded
	.type insert_crossings_unguarded,@function
insert_crossings_unguarded:
	push rbp
	mov rbp, rsp
.L51936:
	mov rax, rdi
	mov rdi, rcx
	movss xmm1, dword ptr [rax]
	movss xmm0, dword ptr [rax + 8]
	ucomiss xmm1, xmm0
	jbe .L5197c
	mov ecx, dword ptr [rax + 12]
.L5194d:
	mov rdx, rax
	movss dword ptr [rax + 8], xmm1
	mov eax, dword ptr [rax + 4]
	mov dword ptr [rdx + 12], eax
	lea rax, [rdx - 8]
	movss xmm1, dword ptr [rdx - 8]
	ucomiss xmm1, xmm0
	ja .L5194d
	ucomiss xmm0, xmm1
	ja .L51973
	cmp ecx, dword ptr [rdx - 4]
	jl .L5194d
.L51973:
	movss dword ptr [rdx], xmm0
	mov dword ptr [rdx + 4], ecx
	jmp .L51989
.L5197c:
	ucomiss xmm0, xmm1
	ja .L51989
	mov ecx, dword ptr [rax + 12]
	cmp ecx, dword ptr [rax + 4]
	jl .L5194d
.L51989:
	lea rcx, [rdi + 8]
	cmp rcx, rsi
	jne .L51936
	pop rbp
	.globl inside_51993
inside_51993:
	ret
	.size insert_crossings_unguarded, . - insert_crossings_unguarded
.endif

// Sorts three crossings in place.
.ifndef FROM_C_sort_three_crossings
	.section .text.sort_three_crossings,"ax",@progbits
	.globl sort_three_crossings
	.type sort_three_crossings,@function
sort_three_crossings:
	push rbp
	mov rbp, rsp
	movss xmm1, dword ptr [rsi]
	movss xmm0, dword ptr [rdi]
	ucomiss xmm0, xmm1
	jbe .L519cc
.L519a5:
	movss xmm2, dword ptr [rdx]
	ucomiss xmm1, xmm2
	jbe .L51a1b
	mov eax, dword ptr [rdx + 4]
.L519b1:
	movss dword ptr [rdi], xmm2
	movss dword ptr [rdx], xmm0
	mov ecx, dword ptr [rdi + 4]
	mov dword ptr [rdi + 4], eax
	mov dword ptr [rdx + 4], ecx
	mov eax, 1
	jmp .L51a7c
.L519cc:
	ucomiss xmm1, xmm0
	ja .L519d9
	mov eax, dword ptr [rsi + 4]
	cmp eax, dword ptr [rdi + 4]
	jl .L519a5
.L519d9:
	movss xmm0, dword ptr [rdx]
	ucomiss xmm1, xmm0
	jbe .L51a26
	mov ecx, dword ptr [rsi + 4]
	mov r8d, dword ptr [rdx + 4]
.L519e9:
	movss dword ptr [rsi], xmm0
	movss dword ptr [rdx], xmm1
	mov dword ptr [rsi + 4], r8d
	mov dword ptr [rdx + 4], ecx
	movss xmm0, dword ptr [rsi]
	movss xmm1, dword ptr [rdi]
	ucomiss xmm1, xmm0
	jbe .L51a7e
	mov ecx, dword ptr [rdi + 4]
	mov edx, dword ptr [rsi + 4]
.L51a0b:
	movss dword ptr [rdi], xmm0
	movss dword ptr [rsi], xmm1
	mov dword ptr [rdi + 4], edx
	mov dword ptr [rsi + 4], ecx
	jmp .L51a77
.L51a1b:
	ucomiss xmm2, xmm1
	jbe .L51a3b
	mov r8d, dword ptr [rsi + 4]
	jmp .L51a4b
.L51a26:
	xor eax, eax
	ucomiss xmm0, xmm1
	ja .L51a7c
	mov r8d, dword ptr [rdx + 4]
	mov ecx, dword ptr [rsi + 4]
	cmp r8d, ecx
	jl .L519e9
	jmp .L51a7c
.L51a3b:
	mov eax, dword ptr [rdx + 4]
	mov r8d, dword ptr [rsi + 4]
	cmp eax, r8d
	jl .L519b1
.L51a4b:
	movss dword ptr [rdi], xmm1
	movss dword ptr [rsi], xmm0
	mov ecx, dword ptr [rdi + 4]
	mov dword ptr [rdi + 4], r8d
	mov dword ptr [rsi + 4], ecx
	movss xmm1, dword ptr [rdx]
	ucomiss xmm0, xmm1
	jbe .L51a98
	mov edi, dword ptr [rdx + 4]
.L51a69:
	movss dword ptr [rsi], xmm1
	movss dword ptr [rdx], xmm0
	mov dword ptr [rsi + 4], edi
	mov dword ptr [rdx + 4], ecx
.L51a77:
	mov eax, 2
.L51a7c:
	pop rbp
	ret
.L51a7e:
	mov eax, 1
	ucomiss xmm0, xmm1
	ja .L51a7c
	mov edx, dword ptr [rsi + 4]
	mov ecx, dword ptr [rdi + 4]
	cmp edx, ecx
	jl .L51a0b
	jmp .L51a7c
.L51a98:
	mov eax, 1
	ucomiss xmm1, xmm0
	ja .L51a7c
	mov edi, dword ptr [rdx + 4]
	cmp edi, ecx
	jl .L51a69
	jmp .L51a7c
	.size sort_three_crossings, . - sort_three_crossings
.endif

// Partitions crossings keeping equal items on the left.
.ifndef FROM_C_partition_crossings_equal_left
	.section .text.partition_crossings_equal_left,"ax",@progbits
	.globl partition_crossings_equal_left
	.type partition_crossings_equal_left,@function
partition_crossings_equal_left:
	push rbp
	mov rbp, rsp
	movss xmm0, dword ptr [rdi]
	mov ecx, dword ptr [rdi + 4]
	movss xmm1, dword ptr [rsi - 8]
	ucomiss xmm1, xmm0
	jbe .L51ae3
.L51ac0:
	lea rax, [rdi + 8]
	movss xmm2, dword ptr [rdi + 8]
.L51ac9:
	ucomiss xmm2, xmm0
	ja .L51b0f
	ucomiss xmm0, xmm2
	ja .L51ad8
	cmp ecx, dword ptr [rax + 4]
	jl .L51b0f
.L51ad8:
	movss xmm2, dword ptr [rax + 8]
	add rax, 8
	jmp .L51ac9
.L51ae3:
	ucomiss xmm0, xmm1
	ja .L51aed
	cmp ecx, dword ptr [rsi - 4]
	jl .L51ac0
.L51aed:
	lea rax, [rdi + 8]
.L51af1:
	cmp rax, rsi
	jae .L51b0f
	movss xmm2, dword ptr [rax]
	ucomiss xmm2, xmm0
	ja .L51b0f
	ucomiss xmm0, xmm2
	ja .L51b09
	cmp ecx, dword ptr [rax + 4]
	jl .L51b0f
.L51b09:
	add rax, 8
	jmp .L51af1
.L51b0f:
	cmp rax, rsi
	jae .L51b2e
.L51b14:
	add rsi, -8
	ucomiss xmm1, xmm0
	ja .L51b27
	ucomiss xmm0, xmm1
	ja .L51b2e
	cmp ecx, dword ptr [rsi + 4]
	jge .L51b2e
.L51b27:
	movss xmm1, dword ptr [rsi - 8]
	jmp .L51b14
.L51b2e:
	cmp rax, rsi
	jae .L51b85
	movss xmm1, dword ptr [rax]
	movss xmm2, dword ptr [rsi]
.L51b3b:
	movss dword ptr [rax], xmm2
	movss dword ptr [rsi], xmm1
	mov edx, dword ptr [rax + 4]
	mov r8d, dword ptr [rsi + 4]
	mov dword ptr [rax + 4], r8d
	mov dword ptr [rsi + 4], edx
.L51b51:
	movss xmm1, dword ptr [rax + 8]
	add rax, 8
	ucomiss xmm1, xmm0
	ja .L51b69
	ucomiss xmm0, xmm1
	ja .L51b51
	cmp ecx, dword ptr [rax + 4]
	jge .L51b51
.L51b69:
	add rsi, -8
	movss xmm2, dword ptr [rsi]
	ucomiss xmm2, xmm0
	ja .L51b69
	ucomiss xmm0, xmm2
	ja .L51b80
	cmp ecx, dword ptr [rsi + 4]
	jl .L51b69
.L51b80:
	cmp rax, rsi
	jb .L51b3b
.L51b85:
	lea rdx, [rax - 8]
	cmp rdx, rdi
	je .L51b9d
	movss xmm1, dword ptr [rax - 8]
	movss dword ptr [rdi], xmm1
	mov edx, dword ptr [rax - 4]
	mov dword ptr [rdi + 4], edx
.L51b9d:
	movss dword ptr [rax - 8], xmm0
	mov dword ptr [rax - 4], ecx
	pop rbp
	ret
	.size partition_crossings_equal_left, . - partition_crossings_equal_left
.endif

// Partitions crossings around a pivot and tells whether it was already partitioned.
.ifndef FROM_C_partition_crossings_equal_right
	.section .text.partition_crossings_equal_right,"ax",@progbits
	.globl partition_crossings_equal_right
	.type partition_crossings_equal_right,@function
partition_crossings_equal_right:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	movss xmm0, dword ptr [rsi]
	mov ecx, dword ptr [rsi + 4]
	mov r8d, 8
.L51bbb:
	movss xmm1, dword ptr [rsi + r8]
	ucomiss xmm0, xmm1
	ja .L51bd2
	ucomiss xmm1, xmm0
	ja .L51bd8
	cmp dword ptr [rsi + r8 + 4], ecx
	jge .L51bd8
.L51bd2:
	add r8, 8
	jmp .L51bbb
.L51bd8:
	lea rdi, [rsi + r8]
	cmp r8, 8
	je .L51c14
.L51be2:
	movss xmm2, dword ptr [rdx - 8]
	add rdx, -8
	ucomiss xmm0, xmm2
	ja .L51c19
	ucomiss xmm2, xmm0
	ja .L51be2
	cmp dword ptr [rdx + 4], ecx
	jge .L51be2
	jmp .L51c19
.L51bfc:
	movss xmm2, dword ptr [rdx - 8]
	add rdx, -8
	ucomiss xmm0, xmm2
	ja .L51c19
	ucomiss xmm2, xmm0
	ja .L51c14
	cmp dword ptr [rdx + 4], ecx
	jl .L51c19
.L51c14:
	cmp rdi, rdx
	jb .L51bfc
.L51c19:
	mov r8, rdi
	cmp rdi, rdx
	jae .L51c7d
	movss xmm2, dword ptr [rdx]
	mov r8, rdi
	mov r9, rdx
.L51c2b:
	movss dword ptr [r8], xmm2
	movss dword ptr [r9], xmm1
	mov r10d, dword ptr [r8 + 4]
	mov r11d, dword ptr [r9 + 4]
	mov dword ptr [r8 + 4], r11d
	mov dword ptr [r9 + 4], r10d
.L51c45:
	add r8, 8
	movss xmm1, dword ptr [r8]
	ucomiss xmm0, xmm1
	ja .L51c45
	ucomiss xmm1, xmm0
	ja .L51c5e
	cmp dword ptr [r8 + 4], ecx
	jl .L51c45
.L51c5e:
	movss xmm2, dword ptr [r9 - 8]
	add r9, -8
	ucomiss xmm0, xmm2
	ja .L51c78
	ucomiss xmm2, xmm0
	ja .L51c5e
	cmp dword ptr [r9 + 4], ecx
	jge .L51c5e
.L51c78:
	cmp r8, r9
	jb .L51c2b
.L51c7d:
	lea r9, [r8 - 8]
	cmp r9, rsi
	je .L51c98
	movss xmm1, dword ptr [r8 - 8]
	movss dword ptr [rsi], xmm1
	mov r10d, dword ptr [r8 - 4]
	mov dword ptr [rsi + 4], r10d
.L51c98:
	cmp rdi, rdx
	movss dword ptr [r8 - 8], xmm0
	mov dword ptr [r8 - 4], ecx
	mov qword ptr [rax], r9
	setae byte ptr [rax + 8]
	pop rbp
	ret
	.size partition_crossings_equal_right, . - partition_crossings_equal_right
.endif

// Insertion sorts a short range and gives up after several moves.
.ifndef FROM_C_try_insertion_sort_crossings
	.section .text.try_insertion_sort_crossings,"ax",@progbits
	.globl try_insertion_sort_crossings
	.type try_insertion_sort_crossings,@function
try_insertion_sort_crossings:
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
	ja .L51d53
	lea rcx, [rip + jpt_51CE2]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	movss xmm0, dword ptr [r14 - 8]
	movss xmm1, dword ptr [r15]
	ucomiss xmm1, xmm0
	jbe .L51e3d
	mov eax, dword ptr [r15 + 4]
	mov ecx, dword ptr [r14 - 4]
.L51d00:
	movss dword ptr [r15], xmm0
	movss dword ptr [r14 - 8], xmm1
	mov dword ptr [r15 + 4], ecx
	mov dword ptr [r14 - 4], eax
	jmp .L51e32
	lea rsi, [r15 + 8]
	add r14, -8
	mov rdi, r15
	mov rdx, r14
	mov rcx, r9
	call sort_three_crossings
	jmp .L51e32
	lea rsi, [r15 + 8]
	lea rdx, [r15 + 16]
	lea rcx, [r15 + 24]
	add r14, -8
	mov rdi, r15
	mov r8, r14
	call sort_five_crossings
	jmp .L51e32
.L51d53:
	lea r12, [r15 + 16]
	lea rsi, [r15 + 8]
	mov rdi, r15
	mov rdx, r12
	mov rcx, r9
	call sort_three_crossings
	lea rax, [r15 + 24]
	cmp rax, r14
	je .L51e32
	xor ecx, ecx
	mov rdx, -16
.L51d7f:
	movss xmm0, dword ptr [rax]
	movss xmm1, dword ptr [r12]
	ucomiss xmm1, xmm0
	jbe .L51dee
	mov esi, dword ptr [rax + 4]
	mov edi, dword ptr [r12 + 4]
.L51d96:
	movss dword ptr [rax], xmm1
	mov dword ptr [rax + 4], edi
	mov rdi, rdx
.L51da0:
	movss xmm1, dword ptr [r12 - 8]
	ucomiss xmm1, xmm0
	jbe .L51db3
	mov r8d, dword ptr [r12 - 4]
	jmp .L51dc2
.L51db3:
	ucomiss xmm0, xmm1
	ja .L51dda
	mov r8d, dword ptr [r12 - 4]
	cmp esi, r8d
	jge .L51dda
.L51dc2:
	movss dword ptr [r12], xmm1
	mov dword ptr [r12 + 4], r8d
	add r12, -8
	add rdi, 8
	jne .L51da0
	mov r12, r15
.L51dda:
	movss dword ptr [r12], xmm0
	mov dword ptr [r12 + 4], esi
	inc ecx
	cmp ecx, 8
	jne .L51dff
	jmp .L51e54
.L51dee:
	ucomiss xmm0, xmm1
	ja .L51dff
	mov esi, dword ptr [rax + 4]
	mov edi, dword ptr [r12 + 4]
	cmp esi, edi
	jl .L51d96
.L51dff:
	mov r12, rax
	lea rsi, [rax + 8]
	add rdx, -8
	mov rax, rsi
	cmp rsi, r14
	jne .L51d7f
	jmp .L51e32
	lea rsi, [r15 + 8]
	lea rdx, [r15 + 16]
	add r14, -8
	mov rdi, r15
	mov rcx, r14
	mov r8, r9
	call sort_four_crossings
.L51e32:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L51e3d:
	ucomiss xmm0, xmm1
	ja .L51e32
	mov ecx, dword ptr [r14 - 4]
	mov eax, dword ptr [r15 + 4]
	cmp ecx, eax
	jl .L51d00
	jmp .L51e32
.L51e54:
	add rax, 8
	cmp rax, r14
	sete bl
	jmp .L51e32
	.size try_insertion_sort_crossings, . - try_insertion_sort_crossings
.endif

// Sorts four crossings in place.
.ifndef FROM_C_sort_four_crossings
	.section .text.sort_four_crossings,"ax",@progbits
	.globl sort_four_crossings
	.type sort_four_crossings,@function
sort_four_crossings:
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
	call sort_three_crossings
	movss xmm0, dword ptr [r12]
	movss xmm1, dword ptr [r15]
	ucomiss xmm1, xmm0
	jbe .L51ef8
	mov eax, dword ptr [r15 + 4]
	mov ecx, dword ptr [r12 + 4]
.L51e98:
	movss dword ptr [r15], xmm0
	movss dword ptr [r12], xmm1
	mov dword ptr [r15 + 4], ecx
	mov dword ptr [r12 + 4], eax
	movss xmm0, dword ptr [r15]
	movss xmm1, dword ptr [rbx]
	ucomiss xmm1, xmm0
	jbe .L51f0c
	mov eax, dword ptr [rbx + 4]
	mov ecx, dword ptr [r15 + 4]
.L51ec1:
	movss dword ptr [rbx], xmm0
	movss dword ptr [r15], xmm1
	mov dword ptr [rbx + 4], ecx
	mov dword ptr [r15 + 4], eax
	movss xmm0, dword ptr [rbx]
	movss xmm1, dword ptr [r14]
	ucomiss xmm1, xmm0
	jbe .L51f1e
	mov eax, dword ptr [r14 + 4]
	mov ecx, dword ptr [rbx + 4]
.L51ee6:
	movss dword ptr [r14], xmm0
	movss dword ptr [rbx], xmm1
	mov dword ptr [r14 + 4], ecx
	mov dword ptr [rbx + 4], eax
	jmp .L51f2e
.L51ef8:
	ucomiss xmm0, xmm1
	ja .L51f2e
	mov ecx, dword ptr [r12 + 4]
	mov eax, dword ptr [r15 + 4]
	cmp ecx, eax
	jl .L51e98
	jmp .L51f2e
.L51f0c:
	ucomiss xmm0, xmm1
	ja .L51f2e
	mov ecx, dword ptr [r15 + 4]
	mov eax, dword ptr [rbx + 4]
	cmp ecx, eax
	jl .L51ec1
	jmp .L51f2e
.L51f1e:
	ucomiss xmm0, xmm1
	ja .L51f2e
	mov ecx, dword ptr [rbx + 4]
	mov eax, dword ptr [r14 + 4]
	cmp ecx, eax
	jl .L51ee6
.L51f2e:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size sort_four_crossings, . - sort_four_crossings
.endif

// Sorts five crossings in place.
.ifndef FROM_C_sort_five_crossings
	.section .text.sort_five_crossings,"ax",@progbits
	.globl sort_five_crossings
	.type sort_five_crossings,@function
sort_five_crossings:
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
	call sort_four_crossings
	movss xmm0, dword ptr [r13]
	movss xmm1, dword ptr [r12]
	ucomiss xmm1, xmm0
	jbe .L5200c
	mov eax, dword ptr [r12 + 4]
	mov ecx, dword ptr [r13 + 4]
.L51f7a:
	movss dword ptr [r12], xmm0
	movss dword ptr [r13], xmm1
	mov dword ptr [r12 + 4], ecx
	mov dword ptr [r13 + 4], eax
	movss xmm0, dword ptr [r12]
	movss xmm1, dword ptr [r15]
	ucomiss xmm1, xmm0
	jbe .L52024
	mov eax, dword ptr [r15 + 4]
	mov ecx, dword ptr [r12 + 4]
.L51fac:
	movss dword ptr [r15], xmm0
	movss dword ptr [r12], xmm1
	mov dword ptr [r15 + 4], ecx
	mov dword ptr [r12 + 4], eax
	movss xmm0, dword ptr [r15]
	movss xmm1, dword ptr [rbx]
	ucomiss xmm1, xmm0
	jbe .L5203c
	mov eax, dword ptr [rbx + 4]
	mov ecx, dword ptr [r15 + 4]
.L51fd5:
	movss dword ptr [rbx], xmm0
	movss dword ptr [r15], xmm1
	mov dword ptr [rbx + 4], ecx
	mov dword ptr [r15 + 4], eax
	movss xmm0, dword ptr [rbx]
	movss xmm1, dword ptr [r14]
	ucomiss xmm1, xmm0
	jbe .L5204e
	mov eax, dword ptr [r14 + 4]
	mov ecx, dword ptr [rbx + 4]
.L51ffa:
	movss dword ptr [r14], xmm0
	movss dword ptr [rbx], xmm1
	mov dword ptr [r14 + 4], ecx
	mov dword ptr [rbx + 4], eax
	jmp .L5205e
.L5200c:
	ucomiss xmm0, xmm1
	ja .L5205e
	mov ecx, dword ptr [r13 + 4]
	mov eax, dword ptr [r12 + 4]
	cmp ecx, eax
	jl .L51f7a
	jmp .L5205e
.L52024:
	ucomiss xmm0, xmm1
	ja .L5205e
	mov ecx, dword ptr [r12 + 4]
	mov eax, dword ptr [r15 + 4]
	cmp ecx, eax
	jl .L51fac
	jmp .L5205e
.L5203c:
	ucomiss xmm0, xmm1
	ja .L5205e
	mov ecx, dword ptr [r15 + 4]
	mov eax, dword ptr [rbx + 4]
	cmp ecx, eax
	jl .L51fd5
	jmp .L5205e
.L5204e:
	ucomiss xmm0, xmm1
	ja .L5205e
	mov ecx, dword ptr [rbx + 4]
	mov eax, dword ptr [r14 + 4]
	cmp ecx, eax
	jl .L51ffa
.L5205e:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sort_five_crossings, . - sort_five_crossings
.endif

// Starts the heap sort when the range is not empty.
.ifndef FROM_C_heap_sort_crossings_if_needed
	.section .text.heap_sort_crossings_if_needed,"ax",@progbits
	.globl heap_sort_crossings_if_needed
	.type heap_sort_crossings_if_needed,@function
heap_sort_crossings_if_needed:
	mov rax, rdx
	cmp rdi, rsi
	je inside_521f4
	.size heap_sort_crossings_if_needed, . - heap_sort_crossings_if_needed
.endif

// Heap sorts crossings by position and direction.
.ifndef FROM_C_heap_sort_crossings
	.section .text.heap_sort_crossings,"ax",@progbits
	.globl heap_sort_crossings
	.type heap_sort_crossings,@function
heap_sort_crossings:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rsi
	mov r15, rdi
	mov qword ptr [rbp - 56], rax
	mov rax, rsi
	sub rax, rdi
	sar rax, 3
	mov qword ptr [rbp - 48], rax
	cmp rax, 2
	mov r12, rcx
	jl .L520d8
	mov rax, qword ptr [rbp - 48]
	lea rbx, [rax - 2]
	shr rbx
	lea r13, [r15 + 8*rbx]
	inc rbx
.L520bd:
	mov rdi, r15
	mov rsi, r12
	mov rdx, qword ptr [rbp - 48]
	mov rcx, r13
	call sift_crossing_down
	add r13, -8
	dec rbx
	jne .L520bd
.L520d8:
	mov rax, r14
	mov rdx, qword ptr [rbp - 56]
	cmp r14, rdx
	mov rbx, r12
	mov r12, qword ptr [rbp - 48]
	je .L5214d
	mov r13, r14
.L520ee:
	movss xmm0, dword ptr [r13]
	movss xmm1, dword ptr [r15]
	ucomiss xmm1, xmm0
	jbe .L52130
	mov eax, dword ptr [r13 + 4]
	mov ecx, dword ptr [r15 + 4]
.L52106:
	movss dword ptr [r13], xmm1
	movss dword ptr [r15], xmm0
	mov dword ptr [r13 + 4], ecx
	mov dword ptr [r15 + 4], eax
	mov rdi, r15
	mov rsi, rbx
	mov rdx, r12
	mov rcx, r15
	call sift_crossing_down
	mov rdx, qword ptr [rbp - 56]
	jmp .L52141
.L52130:
	ucomiss xmm0, xmm1
	ja .L52141
	mov eax, dword ptr [r13 + 4]
	mov ecx, dword ptr [r15 + 4]
	cmp eax, ecx
	jl .L52106
.L52141:
	add r13, 8
	cmp r13, rdx
	jne .L520ee
	mov rax, rdx
.L5214d:
	cmp r12, 2
	jl .L521e6
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], rbx
	add r14, -8
	mov r13, qword ptr [rbp - 56]
.L52167:
	movss xmm0, dword ptr [r15]
	movss dword ptr [rbp - 48], xmm0
	mov ebx, dword ptr [r15 + 4]
	mov rdi, r15
	mov rsi, r13
	mov rdx, r12
	call float_hole_to_leaf
	cmp r14, rax
	je .L521c4
	movss xmm0, dword ptr [r14]
	movss dword ptr [rax], xmm0
	mov ecx, dword ptr [r14 + 4]
	mov dword ptr [rax + 4], ecx
	add rax, 8
	movss xmm0, dword ptr [rbp - 48]
	movss dword ptr [r14], xmm0
	mov dword ptr [r14 + 4], ebx
	mov rcx, rax
	sub rcx, r15
	sar rcx, 3
	mov rdi, r15
	mov rsi, rax
	mov rdx, r13
	call sift_crossing_up
	jmp .L521d0
.L521c4:
	movss xmm0, dword ptr [rbp - 48]
	movss dword ptr [rax], xmm0
	mov dword ptr [rax + 4], ebx
.L521d0:
	lea rax, [r12 - 1]
	add r14, -8
	cmp r12, 2
	mov r12, rax
	jg .L52167
	mov rax, qword ptr [rbp - 64]
.L521e6:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_521f4
inside_521f4:
	ret
	.size heap_sort_crossings, . - heap_sort_crossings
.endif

// Picks the larger child of a heap node and sifts the item down.
.ifndef FROM_C_sift_crossing_down
	.section .text.sift_crossing_down,"ax",@progbits
	.globl sift_crossing_down
	.type sift_crossing_down,@function
sift_crossing_down:
	cmp rdx, 2
	jl inside_522a3
	mov r9, rcx
	sub r9, rdi
	mov rsi, r9
	sar rsi, 3
	lea rax, [rdx - 2]
	shr rax
	cmp rax, rsi
	jl inside_522a3
	sar r9, 2
	lea r10, [r9 + 1]
	lea rsi, [rdi + 8*r9]
	add rsi, 8
	lea r8, [r9 + 2]
	cmp r8, rdx
	jge .L5225a
	movss xmm0, dword ptr [rsi]
	movss xmm1, dword ptr [rsi + 8]
	ucomiss xmm1, xmm0
	jbe .L52249
.L52243:
	add rsi, 8
	.byte 0xeb,0x14
.L52249:
	ucomiss xmm0, xmm1
	ja .L5225a
	mov r11d, dword ptr [rdi + 8*r9 + 12]
	cmp r11d, dword ptr [rdi + 8*r9 + 20]
	jl .L52243
.L5225a:
	mov r8, r10
	.size sift_crossing_down, . - sift_crossing_down
.endif

// Moves a crossing down the heap until it is in order.
.ifndef FROM_C_sift_crossing_down_loop
	.section .text.sift_crossing_down_loop,"ax",@progbits
	.globl sift_crossing_down_loop
	.type sift_crossing_down_loop,@function
sift_crossing_down_loop:
	push rbp
	mov rbp, rsp
	movss xmm1, dword ptr [rsi]
	movss xmm0, dword ptr [rcx]
	ucomiss xmm0, xmm1
	ja .L522a2
	ucomiss xmm1, xmm0
	jbe .L5227d
	mov r9d, dword ptr [rcx + 4]
	mov r10d, dword ptr [rsi + 4]
	jmp .L5228a
.L5227d:
	mov r10d, dword ptr [rsi + 4]
	mov r9d, dword ptr [rcx + 4]
	cmp r10d, r9d
	jl .L522a2
.L5228a:
	movss dword ptr [rcx], xmm1
	mov dword ptr [rcx + 4], r10d
	cmp rax, r8
	jge .L522a4
.L52297:
	mov rcx, rsi
.L5229a:
	movss dword ptr [rcx], xmm0
	mov dword ptr [rcx + 4], r9d
.L522a2:
	pop rbp
	.globl inside_522a3
inside_522a3:
	ret
.L522a4:
	lea rcx, [r8 + r8]
	lea r10, [2*r8 + 1]
	lea rcx, [rdi + 8*rcx]
	add rcx, 8
	lea r8, [2*r8 + 2]
	cmp r8, rdx
	jge .L522ea
	movss xmm1, dword ptr [rcx]
	movss xmm2, dword ptr [rcx + 8]
	ucomiss xmm2, xmm1
	jbe .L522d9
.L522d3:
	add rcx, 8
	jmp .L522ed
.L522d9:
	ucomiss xmm1, xmm2
	ja .L522ea
	mov r11d, dword ptr [rdi + 8*r10 + 4]
	cmp r11d, dword ptr [rdi + 8*r10 + 12]
	jl .L522d3
.L522ea:
	mov r8, r10
.L522ed:
	movss xmm1, dword ptr [rcx]
	ucomiss xmm0, xmm1
	ja .L52297
	ucomiss xmm1, xmm0
	mov r10d, dword ptr [rcx + 4]
	ja .L52304
	cmp r10d, r9d
	jl .L52297
.L52304:
	movss dword ptr [rsi], xmm1
	mov dword ptr [rsi + 4], r10d
	mov rsi, rcx
	cmp rax, r8
	jge .L522a4
	jmp .L5229a
	.size sift_crossing_down_loop, . - sift_crossing_down_loop
.endif

// Moves a heap hole down to a leaf by taking the larger child.
.ifndef FROM_C_float_hole_to_leaf
	.section .text.float_hole_to_leaf,"ax",@progbits
	.globl float_hole_to_leaf
	.type float_hole_to_leaf,@function
float_hole_to_leaf:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	lea rcx, [rdx - 2]
	shr rcx, 63
	add rcx, rdx
	add rcx, -2
	sar rcx
	xor r9d, r9d
.L52332:
	mov rsi, rax
	lea rax, [rax + 8*r9]
	add rax, 8
	lea rdi, [2*r9 + 1]
	lea r8, [2*r9 + 2]
	cmp r8, rdx
	jge .L52382
	lea r9, [rsi + 8*r9]
	movss xmm0, dword ptr [r9 + 8]
	movss xmm1, dword ptr [r9 + 16]
	ucomiss xmm1, xmm0
	jbe .L52373
.L52367:
	add r9, 16
	mov rax, r9
	mov rdi, r8
	jmp .L52382
.L52373:
	ucomiss xmm0, xmm1
	ja .L52382
	mov r10d, dword ptr [r9 + 12]
	cmp r10d, dword ptr [r9 + 20]
	jl .L52367
.L52382:
	movss xmm0, dword ptr [rax]
	movss dword ptr [rsi], xmm0
	mov r8d, dword ptr [rax + 4]
	mov dword ptr [rsi + 4], r8d
	mov r9, rdi
	cmp rdi, rcx
	jle .L52332
	pop rbp
	ret
	.size float_hole_to_leaf, . - float_hole_to_leaf
.endif

// Checks a heap item against its parent and lifts it if larger.
.ifndef FROM_C_sift_crossing_up
	.section .text.sift_crossing_up,"ax",@progbits
	.globl sift_crossing_up
	.type sift_crossing_up,@function
sift_crossing_up:
	cmp rcx, 2
	jl nullsub_3
	add rcx, -2
	mov rax, rcx
	shr rax
	movss xmm1, dword ptr [rdi + 8*rax]
	movss xmm0, dword ptr [rsi - 8]
	ucomiss xmm0, xmm1
	.byte 0x76,0x6f
	mov edx, dword ptr [rsi - 4]
	mov r9d, dword ptr [rdi + 8*rax + 4]
	.size sift_crossing_up, . - sift_crossing_up
.endif

// Moves a crossing up the heap until the parent is not smaller.
.ifndef FROM_C_sift_crossing_up_loop
	.section .text.sift_crossing_up_loop,"ax",@progbits
	.globl sift_crossing_up_loop
	.type sift_crossing_up_loop,@function
sift_crossing_up_loop:
.L523c7:
	push rbp
	mov rbp, rsp
	lea r8, [rdi + 8*rax]
	movss dword ptr [rsi - 8], xmm1
	mov dword ptr [rsi - 4], r9d
	cmp rcx, 2
	jae .L523e3
.L523de:
	mov rsi, r8
	jmp .L52425
.L523e3:
	mov rcx, rax
	dec rcx
	mov rax, rcx
	shr rax
	movss xmm1, dword ptr [rdi + 8*rax]
	ucomiss xmm0, xmm1
	jbe .L52400
	mov r9d, dword ptr [rdi + 8*rax + 4]
	jmp .L5240f
.L52400:
	ucomiss xmm1, xmm0
	ja .L523de
	mov r9d, dword ptr [rdi + 8*rax + 4]
	cmp r9d, edx
	jge .L523de
.L5240f:
	lea rsi, [rdi + 8*rax]
	movss dword ptr [r8], xmm1
	mov dword ptr [r8 + 4], r9d
	mov r8, rsi
	cmp rcx, 1
	ja .L523e3
.L52425:
	movss dword ptr [rsi], xmm0
	mov dword ptr [rsi + 4], edx
	pop rbp
	ret
	.globl inside_5242e
inside_5242e:
	ucomiss xmm1, xmm0
	.byte 0x77,0x0d
	mov r9d, dword ptr [rdi + 8*rax + 4]
	mov edx, dword ptr [rsi - 4]
	cmp r9d, edx
	jl .L523c7
	.size sift_crossing_up_loop, . - sift_crossing_up_loop
.endif

// Merge sorts glyph indexes by their character code.
.ifndef FROM_C_stable_sort_glyphs_by_code
	.section .text.stable_sort_glyphs_by_code,"ax",@progbits
	.globl stable_sort_glyphs_by_code
	.type stable_sort_glyphs_by_code,@function
stable_sort_glyphs_by_code:
.L52530:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	cmp rcx, 2
	jae .L52556
.L52547:
	add rsp, 40
.L5254b:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L52556:
	mov r14, rsi
	mov rbx, rdi
	jne .L5257f
	mov eax, dword ptr [r14 - 4]
	mov ecx, dword ptr [rbx]
	mov rdx, qword ptr [rdx]
	mov rdx, qword ptr [rdx + 32]
	movzx esi, word ptr [rdx + 8*rax + 6]
	cmp si, word ptr [rdx + 8*rcx + 6]
	jbe .L52547
	mov dword ptr [rbx], eax
	mov dword ptr [r14 - 4], ecx
	jmp .L52547
.L5257f:
	mov r12, rcx
	cmp rcx, 128
	jg .L525f9
	cmp rbx, r14
	je .L52547
	lea r8, [rbx + 4]
	cmp r8, r14
	je .L52547
	mov rax, qword ptr [rdx]
	mov rax, qword ptr [rax + 32]
	mov ecx, 4
	mov rdx, rbx
.L525a8:
	mov edi, dword ptr [rdx]
	mov esi, dword ptr [rdx + 4]
	mov rdx, r8
	movzx r9d, word ptr [rax + 8*rsi + 6]
	cmp r9w, word ptr [rax + 8*rdi + 6]
	jbe .L525e7
	mov r8, rcx
.L525c1:
	mov dword ptr [rbx + r8], edi
	cmp r8, 4
	je .L525e1
	mov edi, dword ptr [rbx + r8 - 8]
	add r8, -4
	cmp r9w, word ptr [rax + 8*rdi + 6]
	ja .L525c1
	add r8, rbx
	jmp .L525e4
.L525e1:
	mov r8, rbx
.L525e4:
	mov dword ptr [r8], esi
.L525e7:
	lea r8, [rdx + 4]
	add rcx, 4
	cmp r8, r14
	jne .L525a8
	jmp .L52547
.L525f9:
	mov r13, r9
	mov r15, r8
	mov rcx, r12
	shr rcx
	lea rsi, [rbx + 4*rcx]
	mov rax, r12
	sub rax, rcx
	mov qword ptr [rbp - 56], rax
	cmp r12, r9
	mov qword ptr [rbp - 48], rdx
	mov rdi, rbx
	jle .L52671
	mov r12, rsi
	mov qword ptr [rbp - 72], rcx
	mov r8, r15
	mov r9, r13
	call .L52530
	mov rdi, r12
	mov rsi, r14
	mov rdx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	mov r8, r15
	mov r9, r13
	call .L52530
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r14
	mov rcx, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 56]
	push r13
	push r15
	call merge_glyph_runs_if_present
	add rsp, 56
	jmp .L5254b
.L52671:
	mov qword ptr [rbp - 64], rsi
	mov r13, rcx
	mov r8, r15
	call merge_sort_glyphs_if_buffered
	lea r13, [r15 + 4*r13]
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r14
	mov r14, qword ptr [rbp - 48]
	mov rdx, r14
	mov rcx, qword ptr [rbp - 56]
	mov r8, r13
	call merge_sort_glyphs_if_buffered
	lea rax, [r15 + 4*r12]
	mov rdx, qword ptr [r14]
	mov r8, r13
.L526a8:
	cmp r8, rax
	je .L52728
	mov rcx, r8
	mov r8d, dword ptr [r8]
	mov r9d, dword ptr [r15]
	mov rdi, qword ptr [rdx + 32]
	movzx esi, word ptr [rdi + 8*r8 + 6]
	movzx edi, word ptr [rdi + 8*r9 + 6]
	xor r10d, r10d
	xor r11d, r11d
	cmp si, di
	seta r10b
	setbe r11b
	cmova r9d, r8d
	lea r15, [r15 + 4*r11]
	lea r8, [rcx + 4*r10]
	mov dword ptr [rbx], r9d
	add rbx, 4
	cmp r15, r13
	jne .L526a8
	cmp r8, rax
	je .L52547
	cmp di, si
	mov dl, 1
	sbb dl, -1
	movzx edx, dl
	and edx, 1
	lea rcx, [rcx + 4*rdx]
	xor edx, edx
.L5270c:
	lea rsi, [rcx + rdx]
	add rsi, 4
	mov edi, dword ptr [rsi - 4]
	mov dword ptr [rbx + rdx], edi
	add rdx, 4
	cmp rsi, rax
	jne .L5270c
	jmp .L52547
.L52728:
	cmp r15, r13
	je .L52547
	xor eax, eax
.L52733:
	lea rcx, [r15 + rax]
	add rcx, 4
	mov edx, dword ptr [rcx - 4]
	mov dword ptr [rbx + rax], edx
	add rax, 4
	cmp rcx, r13
	jne .L52733
	jmp .L52547
	.size stable_sort_glyphs_by_code, . - stable_sort_glyphs_by_code
.endif

// Starts the buffered glyph sort when the count is not zero.
.ifndef FROM_C_merge_sort_glyphs_if_buffered
	.section .text.merge_sort_glyphs_if_buffered,"ax",@progbits
	.globl merge_sort_glyphs_if_buffered
	.type merge_sort_glyphs_if_buffered,@function
merge_sort_glyphs_if_buffered:
	test rcx, rcx
	.byte 0x74,0x65
	.size merge_sort_glyphs_if_buffered, . - merge_sort_glyphs_if_buffered
.endif

// Sorts glyph indexes into a temporary buffer.
.ifndef FROM_C_merge_sort_glyphs_into_buffer
	.section .text.merge_sort_glyphs_into_buffer,"ax",@progbits
	.globl merge_sort_glyphs_into_buffer
	.type merge_sort_glyphs_into_buffer,@function
merge_sort_glyphs_into_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, r8
	mov r13, rcx
	mov r14, rdi
	cmp rcx, 1
	je .L527a6
	mov r15, rsi
	cmp r13, 2
	jne .L527ba
	mov eax, dword ptr [r15 - 4]
	add r15, -4
	mov ecx, dword ptr [r14]
	mov rdx, qword ptr [rdx]
	mov rdx, qword ptr [rdx + 32]
	movzx esi, word ptr [rdx + 8*rax + 6]
	cmp si, word ptr [rdx + 8*rcx + 6]
	cmova ecx, eax
	mov dword ptr [rbx], ecx
	lea rbx, [rbx + 4]
	cmovbe r14, r15
.L527a6:
	mov eax, dword ptr [r14]
	mov dword ptr [rbx], eax
.L527ab:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_527b9
inside_527b9:
	ret
.L527ba:
	cmp r13, 8
	jg .L5284e
	cmp r14, r15
	je .L527ab
	mov eax, dword ptr [r14]
	mov dword ptr [rbx], eax
	add r14, 4
	cmp r14, r15
	je .L527ab
	mov rax, qword ptr [rdx]
	mov rax, qword ptr [rax + 32]
	xor ecx, ecx
	mov rdi, rbx
.L527e3:
	lea rdx, [rdi + 4]
	mov esi, dword ptr [r14]
	mov r8d, dword ptr [rdi]
	movzx r9d, word ptr [rax + 8*rsi + 6]
	cmp r9w, word ptr [rax + 8*r8 + 6]
	jbe .L5282d
	mov dword ptr [rdi + 4], r8d
	mov rsi, rbx
	cmp rdi, rbx
	je .L52834
	mov rsi, rcx
.L5280a:
	mov r8d, dword ptr [r14]
	mov edi, dword ptr [rbx + rsi - 4]
	movzx r8d, word ptr [rax + 8*r8 + 6]
	cmp r8w, word ptr [rax + 8*rdi + 6]
	jbe .L52831
	mov dword ptr [rbx + rsi], edi
	add rsi, -4
	jne .L5280a
	mov rsi, rbx
	jmp .L52834
.L5282d:
	mov dword ptr [rdx], esi
	jmp .L52839
.L52831:
	add rsi, rbx
.L52834:
	mov edi, dword ptr [r14]
	mov dword ptr [rsi], edi
.L52839:
	add r14, 4
	add rcx, 4
	mov rdi, rdx
	cmp r14, r15
	jne .L527e3
	jmp .L527ab
.L5284e:
	mov rcx, r13
	shr rcx
	mov qword ptr [rbp - 56], rcx
	lea r12, [r14 + 4*rcx]
	mov rdi, r14
	mov rsi, r12
	mov qword ptr [rbp - 48], rdx
	mov r8, rbx
	mov r9, rcx
	call stable_sort_glyphs_by_code
	mov rax, qword ptr [rbp - 56]
	sub r13, rax
	lea r8, [rbx + 4*rax]
	mov rdi, r12
	mov rsi, r15
	mov rdx, qword ptr [rbp - 48]
	mov rcx, r13
	mov r9, r13
	call stable_sort_glyphs_by_code
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rax]
	mov rdi, r12
.L5289b:
	cmp rdi, r15
	je .L52913
	mov rax, rdi
	mov edi, dword ptr [rdi]
	mov r8d, dword ptr [r14]
	mov rsi, qword ptr [rcx + 32]
	movzx edx, word ptr [rsi + 8*rdi + 6]
	movzx esi, word ptr [rsi + 8*r8 + 6]
	xor r9d, r9d
	xor r10d, r10d
	cmp dx, si
	setbe r9b
	seta r10b
	cmova r8d, edi
	lea rdi, [rax + 4*r10]
	lea r14, [r14 + 4*r9]
	mov dword ptr [rbx], r8d
	add rbx, 4
	cmp r14, r12
	jne .L5289b
	cmp rdi, r15
	je .L527ab
	xor ecx, ecx
	cmp dx, si
	seta cl
	lea rax, [rax + 4*rcx]
	xor ecx, ecx
.L528f7:
	lea rdx, [rax + rcx]
	add rdx, 4
	mov esi, dword ptr [rdx - 4]
	mov dword ptr [rbx + rcx], esi
	add rcx, 4
	cmp rdx, r15
	jne .L528f7
	jmp .L527ab
.L52913:
	cmp r14, r12
	je .L527ab
	xor eax, eax
.L5291e:
	lea rcx, [r14 + rax]
	add rcx, 4
	mov edx, dword ptr [rcx - 4]
	mov dword ptr [rbx + rax], edx
	add rax, 4
	cmp rcx, r12
	jne .L5291e
	jmp .L527ab
	.size merge_sort_glyphs_into_buffer, . - merge_sort_glyphs_into_buffer
.endif

// Starts an in-place merge when the second run is not empty.
.ifndef FROM_C_merge_glyph_runs_if_present
	.section .text.merge_glyph_runs_if_present,"ax",@progbits
	.globl merge_glyph_runs_if_present
	.type merge_glyph_runs_if_present,@function
merge_glyph_runs_if_present:
	test r9, r9
	je inside_52cd1
	.size merge_glyph_runs_if_present, . - merge_glyph_runs_if_present
.endif

// Merges two sorted runs of glyph indexes using a buffer or rotations.
.ifndef FROM_C_merge_glyph_runs_in_place
	.section .text.merge_glyph_runs_in_place,"ax",@progbits
	.globl merge_glyph_runs_in_place
	.type merge_glyph_runs_in_place,@function
merge_glyph_runs_in_place:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov r12, r8
	mov r14, rcx
	mov r11, rdx
	mov rax, rsi
	mov rdx, qword ptr [rbp + 24]
	mov rcx, qword ptr [rbp + 16]
	mov qword ptr [rbp - 48], rcx
.L5296c:
	cmp r9, rdx
	jle .L52ba3
	cmp r12, rdx
	jle .L52ba3
	test r12, r12
	je .L52cc3
	mov esi, dword ptr [rax]
	mov rcx, qword ptr [r14]
	mov rcx, qword ptr [rcx + 32]
	movzx r8d, word ptr [rcx + 8*rsi + 6]
	xor edx, edx
	xor r13d, r13d
.L5299b:
	mov ebx, dword ptr [rdi + 4*r13]
	cmp r8w, word ptr [rcx + 8*rbx + 6]
	ja .L529b8
	inc r13
	add rdx, -4
	cmp r12, r13
	jne .L5299b
	jmp .L52cc3
.L529b8:
	mov r8, r12
	sub r8, r13
	mov r10, rdi
	sub r10, rdx
	cmp r8, r9
	mov qword ptr [rbp - 104], r11
	mov qword ptr [rbp - 96], r14
	mov qword ptr [rbp - 88], r10
	jge .L52a34
	mov rbx, r9
	shr rbx, 63
	add rbx, r9
	sar rbx
	lea r15, [rax + 4*rbx]
	cmp r10, rax
	je .L52aad
	mov rsi, rax
	sub rsi, rdi
	sub rdi, rdx
	add rsi, rdx
	sar rsi, 2
	mov edx, dword ptr [r15]
	movzx edx, word ptr [rcx + 8*rdx + 6]
	mov r14, r10
	mov r8, rsi
.L52a0d:
	shr r8
	mov r10d, dword ptr [r14 + 4*r8]
	cmp dx, word ptr [rcx + 8*r10 + 6]
	ja .L52a2a
	lea r14, [r14 + 4*r8]
	add r14, 4
	not r8
	add r8, rsi
.L52a2a:
	mov rsi, r8
	test r8, r8
	jne .L52a0d
	jmp .L52ab3
.L52a34:
	lea r10, [r12 - 1]
	cmp r10, r13
	je .L52c90
	mov rsi, r8
	shr rsi, 63
	add rsi, r8
	sar rsi
	mov qword ptr [rbp - 56], rsi
	lea r14, [rdi + 4*rsi]
	mov rdi, r11
	mov r15, r11
	sub rdi, rax
	je .L52a9a
	sar rdi, 2
	mov esi, dword ptr [r14 + 4*r13]
	movzx esi, word ptr [rcx + 8*rsi + 6]
	mov r15, rax
	mov r8, rdi
.L52a75:
	shr r8
	mov r10d, dword ptr [r15 + 4*r8]
	cmp word ptr [rcx + 8*r10 + 6], si
	jbe .L52a92
	lea r15, [r15 + 4*r8]
	add r15, 4
	not r8
	add r8, rdi
.L52a92:
	mov rdi, r8
	test r8, r8
	jne .L52a75
.L52a9a:
	sub r14, rdx
	mov rbx, r15
	sub rbx, rax
	sar rbx, 2
	mov rcx, qword ptr [rbp - 56]
	jmp .L52abd
.L52aad:
	sub rdi, rdx
	mov r14, rax
.L52ab3:
	mov rcx, r14
	sub rcx, rdi
	sar rcx, 2
.L52abd:
	mov qword ptr [rbp - 64], rbx
	mov qword ptr [rbp - 56], rcx
	mov rdx, r12
	sub rdx, rcx
	sub rdx, r13
	mov qword ptr [rbp - 80], rdx
	mov rcx, r9
	sub rcx, rbx
	mov qword ptr [rbp - 72], rcx
	lea rdi, [rbp - 120]
	mov rsi, r14
	mov rdx, rax
	mov rcx, r15
	mov rbx, r9
	call rotate_index_range
	mov r10, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 120]
	mov rax, qword ptr [rbp - 64]
	add rax, r10
	add rbx, r12
	sub rbx, rax
	sub rbx, r13
	cmp rax, rbx
	jge .L52b49
	mov rdi, qword ptr [rbp - 88]
	mov rsi, r14
	mov rbx, rcx
	mov rdx, rcx
	mov r14, qword ptr [rbp - 96]
	mov rcx, r14
	mov r8, r10
	mov r9, qword ptr [rbp - 64]
	push qword ptr [rbp + 24]
	push qword ptr [rbp + 16]
	call merge_glyph_runs_if_present
	add rsp, 16
	mov rdi, rbx
	mov r11, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 72]
	mov r12, qword ptr [rbp - 80]
	jmp .L52b8b
.L52b49:
	mov rdi, rcx
	mov rsi, r15
	mov r13, rcx
	mov rdx, qword ptr [rbp - 104]
	mov r12, qword ptr [rbp - 96]
	mov rcx, r12
	mov r8, qword ptr [rbp - 80]
	mov r9, qword ptr [rbp - 72]
	push qword ptr [rbp + 24]
	push qword ptr [rbp + 16]
	mov rbx, r10
	call merge_glyph_runs_if_present
	add rsp, 16
	mov r15, r14
	mov r14, r12
	mov rcx, qword ptr [rbp - 64]
	mov r12, rbx
	mov r11, r13
	mov rdi, qword ptr [rbp - 88]
.L52b8b:
	mov r9, rcx
	mov rax, r15
	test rcx, rcx
	mov rdx, qword ptr [rbp + 24]
	jne .L5296c
	jmp .L52cc3
.L52ba3:
	cmp r12, r9
	jle .L52c11
	cmp rax, r11
	je .L52cc3
	mov rcx, qword ptr [rbp + 16]
	mov rdx, rax
.L52bb8:
	mov esi, dword ptr [rdx]
	mov dword ptr [rcx], esi
	add rdx, 4
	add rcx, 4
	cmp rdx, r11
	jne .L52bb8
	mov rdx, qword ptr [r14]
	add r11, -4
.L52bd0:
	cmp rax, rdi
	je .L52c98
	mov r8d, dword ptr [rcx - 4]
	mov esi, dword ptr [rax - 4]
	mov r9, qword ptr [rdx + 32]
	movzx r10d, word ptr [r9 + 8*r8 + 6]
	cmp r10w, word ptr [r9 + 8*rsi + 6]
	ja .L52bfb
	add rcx, -4
	mov esi, r8d
	jmp .L52bff
.L52bfb:
	add rax, -4
.L52bff:
	mov dword ptr [r11], esi
	add r11, -4
	cmp rcx, qword ptr [rbp + 16]
	jne .L52bd0
	jmp .L52cc3
.L52c11:
	cmp rdi, rax
	je .L52cc3
	mov rcx, qword ptr [rbp + 16]
	mov rdx, rcx
	neg rdx
	mov rsi, rdi
.L52c27:
	mov r8d, dword ptr [rsi]
	mov dword ptr [rcx], r8d
	add rsi, 4
	add rcx, 4
	add rdx, -4
	cmp rsi, rax
	jne .L52c27
	mov rsi, qword ptr [r14]
.L52c41:
	cmp rax, r11
	je .L52cb4
	mov r8d, dword ptr [rax]
	mov r15, qword ptr [rbp - 48]
	mov r9d, dword ptr [r15]
	mov r10, qword ptr [rsi + 32]
	mov r12, r11
	movzx r11d, word ptr [r10 + 8*r8 + 6]
	xor ebx, ebx
	xor r14d, r14d
	cmp r11w, word ptr [r10 + 8*r9 + 6]
	mov r11, r12
	seta bl
	setbe r14b
	cmova r9d, r8d
	lea r15, [r15 + 4*r14]
	lea rax, [rax + 4*rbx]
	mov dword ptr [rdi], r9d
	add rdi, 4
	mov qword ptr [rbp - 48], r15
	cmp rcx, r15
	jne .L52c41
	jmp .L52cc3
.L52c90:
	mov dword ptr [rdi + 4*r13], esi
	mov dword ptr [rax], ebx
	jmp .L52cc3
.L52c98:
	xor eax, eax
.L52c9a:
	lea rdx, [rcx + rax]
	add rdx, -4
	mov esi, dword ptr [rdx]
	mov dword ptr [r11 + rax], esi
	add rax, -4
	cmp rdx, qword ptr [rbp + 16]
	jne .L52c9a
	jmp .L52cc3
.L52cb4:
	mov rsi, qword ptr [rbp - 48]
	add rdx, rsi
	neg rdx
	call memmove
.L52cc3:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_52cd1
inside_52cd1:
	ret
	.size merge_glyph_runs_in_place, . - merge_glyph_runs_in_place
.endif

// Deletes all atlases in a vector and frees it.
.ifndef FROM_C_destroy_atlas_pointer_vector
	.section .text.destroy_atlas_pointer_vector,"ax",@progbits
	.globl destroy_atlas_pointer_vector
	.type destroy_atlas_pointer_vector,@function
destroy_atlas_pointer_vector:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, qword ptr [rdi]
	test r15, r15
	je .L6bc64
	mov rbx, rdi
	mov r14, qword ptr [rdi + 8]
	mov rdi, r15
	cmp r14, r15
	je .L6bc51
.L6bc3d:
	add r14, -8
	mov rdi, r14
	call delete_font_atlas
	cmp r14, r15
	jne .L6bc3d
	mov rdi, qword ptr [rbx]
.L6bc51:
	mov qword ptr [rbx + 8], r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L6bc64:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size destroy_atlas_pointer_vector, . - destroy_atlas_pointer_vector
.endif

// Frees all containers of the game font data.
.ifndef FROM_C_destroy_game_font_library
	.section .text.destroy_game_font_library,"ax",@progbits
	.globl destroy_game_font_library
	.type destroy_game_font_library,@function
destroy_game_font_library:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	lea rax, [rdi + 144]
	lea r14, [rbp - 32]
	mov qword ptr [r14], rax
	mov rdi, r14
	call destroy_font_record_vector
	lea r15, [rbx + 48]
	lea rax, [rbx + 120]
	mov qword ptr [r14], rax
	mov rdi, r14
	call destroy_letter_record_vector
	lea rdi, [rbx + 96]
	mov rsi, qword ptr [rbx + 104]
	call destroy_string_tree_check
	lea rdi, [rbx + 72]
	mov rsi, qword ptr [rbx + 80]
	call destroy_vector_tree_check
	mov rsi, qword ptr [rbx + 56]
	mov rdi, r15
	call destroy_object_tree_check
	lea rax, [rbx + 24]
	mov qword ptr [r14], rax
	lea rdi, [rbp - 32]
	call destroy_icon_record_vector
	mov rdi, qword ptr [rbx]
	test rdi, rdi
	je .L6bced
	mov qword ptr [rbx + 8], rdi
	call operator_delete
.L6bced:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size destroy_game_font_library, . - destroy_game_font_library
.endif

// Looks up a game font by name, starting loading if needed.
.ifndef FROM_C_find_game_font_number
	.section .text.find_game_font_number,"ax",@progbits
	.globl find_game_font_number
	.type find_game_font_number,@function
find_game_font_number:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rip + fonts_int_366568], 0
	je .L6bd4a
	mov ebx, 4294967295
	jle .L6bd6b
	mov rsi, rdi
	lea rdi, [rip + block_366490]
	call find_icon_by_name
	test eax, eax
	js .L6bd6b
	mov eax, eax
	mov rcx, qword ptr [rip + fonts_block_366538]
	mov ebx, dword ptr [rcx + 4*rax]
	jmp .L6bd6b
.L6bd4a:
	xor ebx, ebx
	cmp byte ptr [rip + fonts_byte_366578], 0
	jne .L6bd6b
	lea rdi, [rip + load_game_fonts_and_icons]
	xor ebx, ebx
	xor esi, esi
	call forward_two_argument_call
	mov byte ptr [rip + fonts_byte_366578], al
.L6bd6b:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size find_game_font_number, . - find_game_font_number
.endif

// Checks the time since the last pause.
.ifndef FROM_C_pause_loader_periodically
	.section .text.pause_loader_periodically,"ax",@progbits
	.globl pause_loader_periodically
	.type pause_loader_periodically,@function
pause_loader_periodically:
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, qword ptr [rip + fonts_long_366570]
	cmp rdx, 3000000
	.byte 0x72,0x1c
	.size pause_loader_periodically, . - pause_loader_periodically
.endif

// Stores the current cycle counter.
.ifndef FROM_C_remember_pause_time
	.section .text.remember_pause_time,"ax",@progbits
	.globl remember_pause_time
	.type remember_pause_time,@function
remember_pause_time:
	push rbp
	mov rbp, rsp
	xor edi, edi
	call sleep_or_keep_waiting
	rdtsc
	shl rdx, 32
	or rdx, rax
	mov qword ptr [rip + fonts_long_366570], rdx
	pop rbp
	.globl inside_6bda9
inside_6bda9:
	ret
	.size remember_pause_time, . - remember_pause_time
.endif

// Destroys a vector of 64-byte records.
.ifndef FROM_C_destroy_font_record_vector
	.section .text.destroy_font_record_vector,"ax",@progbits
	.globl destroy_font_record_vector
	.type destroy_font_record_vector,@function
destroy_font_record_vector:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, qword ptr [rdi]
	mov r13, qword ptr [r12]
	test r13, r13
	je .L6be0b
	mov rbx, rdi
	mov r14, qword ptr [r12 + 8]
	mov rdi, r13
	cmp r14, r13
	je .L6bdf3
	lea r15, [r12 + 16]
.L6bdd9:
	add r14, -64
	mov rdi, r15
	mov rsi, r14
	call destroy_named_shape_record
	cmp r14, r13
	jne .L6bdd9
	mov rax, qword ptr [rbx]
	mov rdi, qword ptr [rax]
.L6bdf3:
	mov qword ptr [r12 + 8], r13
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L6be0b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size destroy_font_record_vector, . - destroy_font_record_vector
.endif

// Destroys a vector of 112-byte records.
.ifndef FROM_C_destroy_letter_record_vector
	.section .text.destroy_letter_record_vector,"ax",@progbits
	.globl destroy_letter_record_vector
	.type destroy_letter_record_vector,@function
destroy_letter_record_vector:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, qword ptr [rdi]
	mov r13, qword ptr [r12]
	test r13, r13
	je .L6be7b
	mov rbx, rdi
	mov r14, qword ptr [r12 + 8]
	mov rdi, r13
	cmp r14, r13
	je .L6be63
	lea r15, [r12 + 16]
.L6be49:
	add r14, -112
	mov rdi, r15
	mov rsi, r14
	call destroy_font_record
	cmp r14, r13
	jne .L6be49
	mov rax, qword ptr [rbx]
	mov rdi, qword ptr [rax]
.L6be63:
	mov qword ptr [r12 + 8], r13
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L6be7b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size destroy_letter_record_vector, . - destroy_letter_record_vector
.endif

// Destroys a vector of 56-byte records.
.ifndef FROM_C_destroy_icon_record_vector
	.section .text.destroy_icon_record_vector,"ax",@progbits
	.globl destroy_icon_record_vector
	.type destroy_icon_record_vector,@function
destroy_icon_record_vector:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, qword ptr [rdi]
	mov r13, qword ptr [r12]
	test r13, r13
	je .L6bfaf
	mov rbx, rdi
	mov r14, qword ptr [r12 + 8]
	mov rdi, r13
	cmp r14, r13
	je .L6bf97
	lea r15, [r12 + 16]
.L6bf7d:
	add r14, -56
	mov rdi, r15
	mov rsi, r14
	call destroy_icon_record
	cmp r14, r13
	jne .L6bf7d
	mov rax, qword ptr [rbx]
	mov rdi, qword ptr [rax]
.L6bf97:
	mov qword ptr [r12 + 8], r13
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L6bfaf:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size destroy_icon_record_vector, . - destroy_icon_record_vector
.endif

// Reads the letters and icons from the game's font movies.
.ifndef FROM_C_load_game_fonts_and_icons
	.section .text.load_game_fonts_and_icons,"ax",@progbits
	.globl load_game_fonts_and_icons
	.type load_game_fonts_and_icons,@function
load_game_fonts_and_icons:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	cmp dword ptr [rip + fonts_int_366568], 0
	jne .L6c370
	xor eax, eax
	lea rcx, [rbp - 96]
	mov qword ptr [rcx + 16], rax
	xorps xmm0, xmm0
	movaps xmmword ptr [rcx], xmm0
	mov qword ptr [rbp - 48], rax
	movaps xmmword ptr [rbp - 64], xmm0
	lea rsi, [rip + aScaleformFontl]
	lea rdx, [rip + aGfxfontlibEfig]
	lea rdi, [rbp - 120]
	call open_ui_archive_file
	test byte ptr [rip + fonts_block_366550], 1
	je .L6c020
	mov rdi, qword ptr [rip + fonts_long_366560]
	call operator_delete
.L6c020:
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rip + fonts_long_366560], rax
	movups xmm0, xmmword ptr [rbp - 120]
	movups xmmword ptr [rip + fonts_block_366550], xmm0
	movzx eax, byte ptr [rip + fonts_block_366550]
	mov ecx, eax
	shr ecx
	and al, 1
	mov rdx, qword ptr [rip + fonts_data_366558]
	mov rsi, rdx
	cmove rsi, rcx
	test rsi, rsi
	jne .L6c0b0
	lea rsi, [rip + aScaleformPlatf]
	lea rdx, [rip + aInputIcons]
	lea rdi, [rbp - 120]
	lea rcx, [rbp - 64]
	call open_ui_archive_file
	test byte ptr [rip + fonts_block_366550], 1
	je .L6c086
	mov rdi, qword ptr [rip + fonts_long_366560]
	call operator_delete
.L6c086:
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rip + fonts_long_366560], rax
	movups xmm0, xmmword ptr [rbp - 120]
	movups xmmword ptr [rip + fonts_block_366550], xmm0
	movzx ecx, byte ptr [rip + fonts_block_366550]
	mov rdx, qword ptr [rip + fonts_data_366558]
	mov eax, ecx
	and al, 1
	shr ecx
.L6c0b0:
	test al, al
	mov rsi, rdx
	cmove rsi, rcx
	test rsi, rsi
	jne .L6c15f
	movaps xmm0, xmmword ptr [rbp - 96]
	lea rdx, [rbp - 160]
	movaps xmmword ptr [rdx], xmm0
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rdx + 16], rax
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 80], 0
	lea rsi, [rip + block_366490]
	lea r8, [rip + pause_loader_periodically]
	lea rdi, [rbp - 120]
	lea rcx, [rbp - 64]
	call load_fonts_and_icons_from_movie
	test byte ptr [rip + fonts_block_366550], 1
	je .L6c117
	mov rdi, qword ptr [rip + fonts_long_366560]
	call operator_delete
.L6c117:
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rip + fonts_long_366560], rax
	movups xmm0, xmmword ptr [rbp - 120]
	movups xmmword ptr [rip + fonts_block_366550], xmm0
	mov word ptr [rbp - 120], 0
	mov rdi, qword ptr [rbp - 160]
	test rdi, rdi
	je .L6c14b
	mov qword ptr [rbp - 152], rdi
	call operator_delete
.L6c14b:
	movzx ecx, byte ptr [rip + fonts_block_366550]
	mov rdx, qword ptr [rip + fonts_data_366558]
	mov eax, ecx
	and al, 1
	shr ecx
.L6c15f:
	test al, al
	cmovne rcx, rdx
	test rcx, rcx
	je .L6c17e
	test al, al
	je .L6c2f9
	mov rsi, qword ptr [rip + fonts_long_366560]
	jmp .L6c300
.L6c17e:
	mov rsi, qword ptr [rip + fonts_block_3664b0]
	mov r15, qword ptr [rip + fonts_long_3664a8]
	movabs rax, 7905747460161236407
	sub rsi, r15
	je .L6c315
	xor r14d, r14d
	xor ebx, ebx
.L6c1a4:
	imul r12, r14, 56
	movss xmm0, dword ptr [r15 + r12 + 24]
	movss xmm1, dword ptr [r15 + r12 + 28]
	lea rdi, [rip + fonts_data_1eae88]
	mov esi, r14d
	call register_overlay_font
	mov r8d, eax
	mov r13, qword ptr [rip + fonts_data_366540]
	mov rax, qword ptr [rip + fonts_long_366548]
	cmp r13, rax
	jae .L6c1e8
	mov dword ptr [r13], r8d
	add r13, 4
	jmp .L6c2ac
.L6c1e8:
	mov qword ptr [rbp - 128], rbx
	mov rdi, qword ptr [rip + fonts_block_366538]
	mov rbx, r13
	sub rbx, rdi
	sar rbx, 2
	lea rcx, [rbx + 1]
	movabs rdx, 4611686018427387903
	cmp rcx, rdx
	ja .L6c5bc
	sub rax, rdi
	mov rsi, rax
	sar rsi
	cmp rsi, rcx
	cmovbe rsi, rcx
	movabs rcx, 9223372036854775804
	cmp rax, rcx
	cmovae rsi, rdx
	test rsi, rsi
	je .L6c25c
	lea rdi, [rip + fonts_long_366548]
	mov r13d, r8d
	call allocate_integer_vector
	mov r8d, r13d
	mov r13, qword ptr [rip + fonts_data_366540]
	mov rdi, qword ptr [rip + fonts_block_366538]
	jmp .L6c260
.L6c25c:
	xor eax, eax
	xor edx, edx
.L6c260:
	lea rcx, [rax + 4*rbx]
	mov dword ptr [rcx], r8d
.L6c267:
	cmp r13, rdi
	je .L6c27d
	mov esi, dword ptr [r13 - 4]
	add r13, -4
	mov dword ptr [rcx - 4], esi
	add rcx, -4
	jmp .L6c267
.L6c27d:
	lea rdx, [rax + 4*rdx]
	lea r13, [rax + 4*rbx]
	add r13, 4
	mov qword ptr [rip + fonts_block_366538], rcx
	mov qword ptr [rip + fonts_data_366540], r13
	mov qword ptr [rip + fonts_long_366548], rdx
	test rdi, rdi
	je .L6c2a8
	call operator_delete
.L6c2a8:
	mov rbx, qword ptr [rbp - 128]
.L6c2ac:
	mov qword ptr [rip + fonts_data_366540], r13
	mov rax, qword ptr [r15 + r12 + 40]
	sub rax, qword ptr [r15 + r12 + 32]
	sar rax, 2
	movabs rcx, 7905747460161236407
	imul rax, rcx
	add rbx, rax
	inc r14
	mov rsi, qword ptr [rip + fonts_block_3664b0]
	mov r15, qword ptr [rip + fonts_long_3664a8]
	sub rsi, r15
	sar rsi, 3
	imul rsi, rcx
	cmp r14, rsi
	jb .L6c1a4
	jmp .L6c31f
.L6c2f9:
	lea rsi, [rip + fonts_data_366551]
.L6c300:
	lea rdi, [rip + aPicturesGameLe]
	xor eax, eax
	call write_log_line_cc1cc
	mov eax, 4294967295
	jmp .L6c346
.L6c315:
	sar rsi, 3
	imul rsi, rax
	xor ebx, ebx
.L6c31f:
	mov rcx, qword ptr [rip + fonts_block_366528]
	sub rcx, qword ptr [rip + fonts_long_366520]
	shr rcx, 6
	lea rdi, [rip + aPicturesGameLe_0]
	mov edx, ebx
	xor eax, eax
	call write_log_line_cc1cc
	mov eax, 1
.L6c346:
	mov dword ptr [rip + fonts_int_366568], eax
	mov rdi, qword ptr [rbp - 64]
	test rdi, rdi
	je .L6c35e
	mov qword ptr [rbp - 56], rdi
	call operator_delete
.L6c35e:
	mov rdi, qword ptr [rbp - 96]
	test rdi, rdi
	je .L6c370
	mov qword ptr [rbp - 88], rdi
	call operator_delete
.L6c370:
	mov rax, qword ptr [rip + fonts_block_366478]
	cmp qword ptr [rip + fonts_data_366480], rax
	je .L6c5a6
	lea r14, [rip + block_366490]
	xor r13d, r13d
.L6c38e:
	mov rbx, qword ptr [rax + 8*r13]
	cmp dword ptr [rbx + 32], 0
	jne .L6c585
	movzx eax, byte ptr [rbx]
	test al, 1
	je .L6c3a9
	mov rcx, qword ptr [rbx + 8]
	jmp .L6c3ad
.L6c3a9:
	mov ecx, eax
	shr ecx
.L6c3ad:
	test rcx, rcx
	je .L6c3bc
	test al, 1
	je .L6c3c3
	mov rsi, qword ptr [rbx + 16]
	jmp .L6c3c7
.L6c3bc:
	mov eax, 4294967295
	jmp .L6c3cf
.L6c3c3:
	lea rsi, [rbx + 1]
.L6c3c7:
	mov rdi, r14
	call find_icon_by_name
.L6c3cf:
	cmp dword ptr [rip + fonts_int_366568], 0
	js .L6c3e6
	movzx ecx, byte ptr [rbx]
	test cl, 1
	je .L6c3fb
	mov rcx, qword ptr [rbx + 8]
	jmp .L6c3fd
.L6c3e6:
	lea rdi, [rbx + 120]
	lea rsi, [rip + fonts_block_366550]
	call basic_string_copy_assign
	jmp .L6c504
.L6c3fb:
	shr ecx
.L6c3fd:
	test eax, eax
	jns .L6c4a8
	test rcx, rcx
	je .L6c4a8
	lea r14, [rbp - 96]
	mov rdi, r14
	lea rsi, [rip + aNoFont]
	mov rdx, rbx
	call inside_376f4
	mov rdi, r14
	lea rsi, [rip + aInTheGameSFont]
	call string_append_cstring
	mov r14b, byte ptr [rax]
	mov r12b, byte ptr [rax + 1]
	mov rcx, qword ptr [rax + 8]
	mov qword ptr [rbp - 58], rcx
	mov rcx, qword ptr [rax + 2]
	mov qword ptr [rbp - 64], rcx
	mov r15, qword ptr [rax + 16]
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	test byte ptr [rbx + 120], 1
	je .L6c46e
	mov rdi, qword ptr [rbx + 136]
	call operator_delete
.L6c46e:
	mov byte ptr [rbx + 120], r14b
	mov byte ptr [rbx + 121], r12b
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 58]
	mov qword ptr [rbx + 122], rax
	mov qword ptr [rbx + 128], rcx
	mov qword ptr [rbx + 136], r15
	test byte ptr [rbp - 96], 1
	je .L6c49f
	mov rdi, qword ptr [rbp - 80]
	call operator_delete
.L6c49f:
	lea r14, [rip + block_366490]
	jmp .L6c504
.L6c4a8:
	lea rdi, [rbx + 40]
	movss xmm0, dword ptr [rbx + 24]
	movss xmm1, dword ptr [rbx + 28]
	mov rsi, r14
	mov edx, eax
	lea rcx, [rip + pause_loader_periodically]
	call render_text_line_picture
	test al, al
	je .L6c4f4
	mov edx, dword ptr [rbx + 52]
	mov ecx, dword ptr [rbx + 56]
	lea rdi, [rip + fonts_data_1eae98]
	mov esi, r13d
	call create_overlay_texture_entry
	mov dword ptr [rbx + 36], eax
	test eax, eax
	jns .L6c504
	lea rdi, [rbx + 120]
	lea rsi, [rip + aThePictureCoul]
	jmp .L6c4ff
.L6c4f4:
	lea rdi, [rbx + 120]
	lea rsi, [rip + aThePictureWoul]
.L6c4ff:
	call string_assign_cstring
.L6c504:
	movzx eax, byte ptr [rbx + 120]
	test al, 1
	je .L6c515
	mov rcx, qword ptr [rbx + 128]
	jmp .L6c519
.L6c515:
	mov ecx, eax
	shr ecx
.L6c519:
	xor edx, edx
	test rcx, rcx
	sete dl
	lea ecx, [rdx + rdx - 1]
	mov dword ptr [rbx + 32], ecx
	je .L6c555
	cmp dword ptr [rip + fonts_int_366568], 0
	jle .L6c555
	test al, 1
	je .L6c540
	mov rbx, qword ptr [rbx + 136]
	jmp .L6c544
.L6c540:
	add rbx, 121
.L6c544:
	lea rdi, [rip + aPicturesGameat]
	mov rsi, rbx
	xor eax, eax
	call write_log_line_cc1cc
.L6c555:
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, qword ptr [rip + fonts_long_366570]
	cmp rdx, 3000000
	jb .L6c585
	xor edi, edi
	call sleep_or_keep_waiting
	rdtsc
	shl rdx, 32
	or rdx, rax
	mov qword ptr [rip + fonts_long_366570], rdx
.L6c585:
	inc r13
	mov rcx, qword ptr [rip + fonts_data_366480]
	mov rax, qword ptr [rip + fonts_block_366478]
	sub rcx, rax
	sar rcx, 3
	cmp r13, rcx
	jb .L6c38e
.L6c5a6:
	mov byte ptr [rip + fonts_byte_366578], 0
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6c5bc:
	lea rdi, [rip + fonts_block_366538]
	call throw_font_index_vector_error
	.size load_game_fonts_and_icons, . - load_game_fonts_and_icons
.endif

// Passes one parsed item to the font collection.
.ifndef FROM_C_collect_game_font_item
	.section .text.collect_game_font_item,"ax",@progbits
	.globl collect_game_font_item
	.type collect_game_font_item,@function
collect_game_font_item:
	push rbp
	mov rbp, rsp
	mov rdx, rsi
	mov esi, edi
	lea rdi, [rip + block_366490]
	call render_icon_picture
	pop rbp
	.globl inside_6c90c
inside_6c90c:
	mov al, 1
	ret
	test rdx, rdx
	.byte 0x74,0x1c
	.size collect_game_font_item, . - collect_game_font_item
.endif

// Adds data to one font's entry.
.ifndef FROM_C_add_font_shape_data
	.section .text.add_font_shape_data,"ax",@progbits
	.globl add_font_shape_data
	.type add_font_shape_data,@function
add_font_shape_data:
	push rbp
	mov rbp, rsp
	movsxd rax, edi
	mov rcx, qword ptr [rip + fonts_block_366478]
	mov rdi, qword ptr [rcx + 8*rax]
	add rdi, 40
	call render_text_to_bitmap
	pop rbp
	.globl inside_6c930
inside_6c930:
	mov al, 1
	ret
	int3
	lea rax, [rip + get_default_atlas_measures]
	jmp inside_434d7
	lea rax, [rip + inside_6d250]
	jmp inside_434d7
	lea rax, [rip + get_game_icon_size]
	jmp inside_434d7
	lea rax, [rip + get_default_atlas_glyph]
	jmp inside_434d7
	lea rax, [rip + get_default_atlas_icon]
	jmp inside_434d7
	lea rax, [rip + get_game_icon_name]
	jmp inside_434d7
	.size add_font_shape_data, . - add_font_shape_data
.endif

// Returns the state and measures of a game font atlas.
.ifndef FROM_C_gameAtlasAt
	.section .text.gameAtlasAt,"ax",@progbits
	.globl gameAtlasAt
	.type gameAtlasAt,@function
gameAtlasAt:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	mov rbx, r9
	mov r14, r8
	movaps xmm0, xmm1
	xorps xmm1, xmm1
	mov rdi, rcx
	call get_game_font_atlas
	test rax, rax
	je .L6ca13
	mov ecx, dword ptr [rax + 32]
	cmp ecx, 1
	jne .L6ca18
	test r14, r14
	je .L6c9f4
	mov ecx, dword ptr [rax + 36]
	mov dword ptr [r14], ecx
.L6c9f4:
	mov rdx, qword ptr [rbp + 48]
	test rbx, rbx
	je .L6ca02
	mov ecx, dword ptr [rax + 52]
	mov dword ptr [rbx], ecx
.L6ca02:
	mov ecx, 1
	test rdx, rdx
	je .L6ca18
	mov eax, dword ptr [rax + 56]
	mov dword ptr [rdx], eax
	jmp .L6ca18
.L6ca13:
	mov ecx, 4294967295
.L6ca18:
	mov eax, ecx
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size gameAtlasAt, . - gameAtlasAt
.endif

// Copies the error text of an atlas.
.ifndef FROM_C_gameAtlasAtError
	.section .text.gameAtlasAtError,"ax",@progbits
	.globl gameAtlasAtError
	.type gameAtlasAtError,@function
gameAtlasAtError:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	mov ebx, r9d
	mov r14, r8
	movaps xmm0, xmm1
	xorps xmm1, xmm1
	mov rdi, rcx
	call get_game_font_atlas
	mov rdi, rax
	mov rsi, r14
	mov edx, ebx
	call copy_atlas_error_text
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	int3
	.size gameAtlasAtError, . - gameAtlasAtError
.endif

// Returns the data of one letter in an atlas.
.ifndef FROM_C_gameAtlasAtGlyph
	.section .text.gameAtlasAtGlyph,"ax",@progbits
	.globl gameAtlasAtGlyph
	.type gameAtlasAtGlyph,@function
gameAtlasAtGlyph:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movaps xmmword ptr [rbp - 208], xmm6
	mov ebx, r9d
	mov r14, r8
	movaps xmm0, xmm1
	mov r15, qword ptr [rbp + 48]
	xorps xmm1, xmm1
	mov rdi, rcx
	call get_game_font_atlas
	mov rdi, rax
	mov rsi, r14
	mov edx, ebx
	mov rcx, r15
	call find_atlas_glyph
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm7, xmmword ptr [rbp - 192]
	movaps xmm8, xmmword ptr [rbp - 176]
	movaps xmm9, xmmword ptr [rbp - 160]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm11, xmmword ptr [rbp - 128]
	movaps xmm12, xmmword ptr [rbp - 112]
	movaps xmm13, xmmword ptr [rbp - 96]
	movaps xmm14, xmmword ptr [rbp - 80]
	movaps xmm15, xmmword ptr [rbp - 64]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size gameAtlasAtGlyph, . - gameAtlasAtGlyph
.endif

// Returns the data of one icon in an atlas.
.ifndef FROM_C_gameAtlasAtIcon
	.section .text.gameAtlasAtIcon,"ax",@progbits
	.globl gameAtlasAtIcon
	.type gameAtlasAtIcon,@function
gameAtlasAtIcon:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	mov rbx, r8
	mov r14, rdx
	xorps xmm1, xmm1
	xor edi, edi
	call get_game_font_atlas
	mov rdi, rax
	mov rsi, r14
	mov rdx, rbx
	call find_atlas_icon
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	lea rax, [rip + get_named_atlas_measures]
	jmp inside_434d7
	lea rax, [rip + get_named_atlas_error]
	jmp inside_434d7
	lea rax, [rip + find_named_atlas_glyph]
	jmp inside_434d7
	.size gameAtlasAtIcon, . - gameAtlasAtIcon
.endif

// Returns the measures of the default atlas.
.ifndef FROM_C_get_default_atlas_measures
	.section .text.get_default_atlas_measures,"ax",@progbits
	.globl get_default_atlas_measures
	.type get_default_atlas_measures,@function
get_default_atlas_measures:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rcx
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	movss xmm0, dword ptr [rip + int_16c9ec]
	xorps xmm1, xmm1
	xor edi, edi
	call get_game_font_atlas
	mov rdi, rax
	mov rsi, r12
	mov rdx, r15
	mov rcx, r14
	mov r8, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_6cd01
inside_6cd01:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L6cd46
	mov eax, dword ptr [rdi + 32]
	cmp eax, 1
	jne .L6cd4b
	test rsi, rsi
	je .L6cd1c
	mov eax, dword ptr [rdi + 36]
	mov dword ptr [rsi], eax
.L6cd1c:
	test rdx, rdx
	je .L6cd26
	mov eax, dword ptr [rdi + 52]
	mov dword ptr [rdx], eax
.L6cd26:
	test rcx, rcx
	je .L6cd30
	mov eax, dword ptr [rdi + 56]
	mov dword ptr [rcx], eax
.L6cd30:
	mov eax, 1
	test r8, r8
	je .L6cd4b
	movss xmm0, dword ptr [rdi + 24]
	movss dword ptr [r8], xmm0
	jmp .L6cd4b
.L6cd46:
	mov eax, 4294967295
.L6cd4b:
	pop rbp
	ret
	.size get_default_atlas_measures, . - get_default_atlas_measures
.endif

// Finds or creates the atlas for a font and size.
.ifndef FROM_C_get_game_font_atlas
	.section .text.get_game_font_atlas,"ax",@progbits
	.globl get_game_font_atlas
	.type get_game_font_atlas,@function
get_game_font_atlas:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	movss dword ptr [rbp - 48], xmm1
	xor r14d, r14d
	ucomiss xmm0, dword ptr [rip + int_16c5f8]
	jb .L6d1b3
	movss xmm1, dword ptr [rip + int_16c654]
	ucomiss xmm1, xmm0
	jb .L6d1b3
	mov rbx, rdi
	movss dword ptr [rbp - 44], xmm0
	test rdi, rdi
	je .L6cdb2
	mov esi, 100
	mov rdi, rbx
	call measure_text_length_limited
	cmp rax, 101
	lea rsi, [rip + data_15b0c2]
	cmovb rsi, rbx
	jmp .L6cdb9
.L6cdb2:
	lea rsi, [rip + data_15b0c2]
.L6cdb9:
	lea rbx, [rbp - 72]
	mov rdi, rbx
	call string_assign_from_cstring
	movzx eax, byte ptr [rbx]
	mov ebx, eax
	shr ebx
	test al, 1
	lea r15, [rbp - 71]
	mov r14, qword ptr [r15 + 15]
	cmove r14, r15
	cmovne rbx, qword ptr [r15 + 7]
	test rbx, rbx
	je .L6cdfd
	xor r12d, r12d
.L6cde7:
	movzx edi, byte ptr [r14 + r12]
	call to_lower_ascii
	mov byte ptr [r14 + r12], al
	inc r12
	cmp rbx, r12
	jne .L6cde7
.L6cdfd:
	mov r12, qword ptr [rip + fonts_block_366478]
	mov rbx, qword ptr [rip + fonts_data_366480]
	cmp r12, rbx
	movss xmm1, dword ptr [rbp - 44]
	je .L6cec1
	movzx r13d, byte ptr [rbp - 72]
	test r13b, 1
	je .L6ce2e
	mov r13, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 56]
	jmp .L6ce31
.L6ce2e:
	shr r13d
.L6ce31:
	xor eax, eax
	mov qword ptr [rbp - 80], rax
.L6ce37:
	mov r14, qword ptr [r12]
	movzx ecx, byte ptr [r14]
	mov eax, ecx
	shr eax
	test cl, 1
	mov rdx, qword ptr [r14 + 8]
	mov rsi, rdx
	cmove rsi, rax
	cmp rsi, r13
	jne .L6ceab
	test cl, 1
	jne .L6ce77
	cmp cl, 2
	jb .L6ce8c
	xor ecx, ecx
.L6ce62:
	mov dl, byte ptr [r14 + rcx + 1]
	cmp dl, byte ptr [r15 + rcx]
	jne .L6ceab
	inc rcx
	cmp rax, rcx
	jne .L6ce62
	jmp .L6ce8c
.L6ce77:
	mov rdi, qword ptr [r14 + 16]
	mov rsi, r15
	call strncasecmp
	movss xmm1, dword ptr [rbp - 44]
	test eax, eax
	jne .L6ceab
.L6ce8c:
	movss xmm0, dword ptr [r14 + 24]
	ucomiss xmm0, xmm1
	jne .L6ceab
	jp .L6ceab
	movss xmm0, dword ptr [r14 + 28]
	ucomiss xmm0, dword ptr [rbp - 48]
	jne .L6ceab
	jp .L6ceab
	mov qword ptr [rbp - 80], r14
.L6ceab:
	add r12, 8
	cmp r12, rbx
	jne .L6ce37
	mov r14, qword ptr [rbp - 80]
	test r14, r14
	jne .L6d180
.L6cec1:
	test byte ptr [rbp - 72], 1
	jne .L6cedf
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 224], rax
	movups xmm0, xmmword ptr [rbp - 72]
	movaps xmmword ptr [rbp - 240], xmm0
	jmp .L6ceff
.L6cedf:
	mov rdx, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [rbp - 240]
	call basic_string_init
	movss xmm1, dword ptr [rbp - 44]
	mov rbx, qword ptr [rip + fonts_data_366480]
.L6ceff:
	movss dword ptr [rbp - 216], xmm1
	movss xmm0, dword ptr [rbp - 48]
	movss dword ptr [rbp - 212], xmm0
	movabs rax, -4294967296
	mov qword ptr [rbp - 208], rax
	xor r15d, r15d
	mov qword ptr [rbp - 200], r15
	mov dword ptr [rbp - 192], 4294967295
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 188], xmm0
	movups xmmword ptr [rbp - 120], xmm0
	mov qword ptr [rbp - 104], r15
	mov edi, 144
	call operator_new
	mov r14, rax
	mov rax, qword ptr [rbp - 224]
	mov qword ptr [r14 + 16], rax
	movaps xmm0, xmmword ptr [rbp - 240]
	movups xmmword ptr [r14], xmm0
	mov qword ptr [rbp - 224], r15
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movups xmm0, xmmword ptr [rbp - 216]
	movups xmmword ptr [r14 + 24], xmm0
	movups xmm0, xmmword ptr [rbp - 200]
	movups xmm1, xmmword ptr [rbp - 188]
	movups xmmword ptr [r14 + 52], xmm1
	movups xmmword ptr [r14 + 40], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + 72], xmm0
	mov qword ptr [r14 + 88], r15
	movups xmmword ptr [rbp - 168], xmm0
	mov qword ptr [rbp - 152], r15
	mov qword ptr [r14 + 112], r15
	movups xmmword ptr [r14 + 96], xmm0
	mov qword ptr [rbp - 128], r15
	movaps xmmword ptr [rbp - 144], xmm0
	xorps xmm1, xmm1
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [r14 + 136], rax
	movups xmm0, xmmword ptr [rbp - 120]
	movups xmmword ptr [r14 + 120], xmm0
	movups xmmword ptr [rbp - 120], xmm1
	mov qword ptr [rbp - 104], r15
	mov rax, qword ptr [rip + fonts_long_366488]
	cmp rbx, rax
	jae .L6d013
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbx], r14
	add rbx, 8
	mov r15, rbx
	jmp .L6d118
.L6d013:
	mov r12, qword ptr [rip + fonts_block_366478]
	mov r15, rbx
	sub r15, r12
	sar r15, 3
	lea rdx, [r15 + 1]
	mov rcx, rdx
	shr rcx, 61
	jne .L6d1c8
	movabs rcx, 2305843009213693951
	sub rax, r12
	mov r13, rax
	sar r13, 2
	cmp r13, rdx
	cmovbe r13, rdx
	movabs rdx, 9223372036854775800
	cmp rax, rdx
	cmovae r13, rcx
	test r13, r13
	je .L6d07e
	cmp r13, rcx
	ja .L6d1cd
	lea rdi, [8*r13]
	call operator_new
	jmp .L6d080
.L6d07e:
	xor eax, eax
.L6d080:
	lea rdx, [rax + 8*r15]
	lea rcx, [rax + 8*r13]
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rdx], r14
	lea r15, [rax + 8*r15]
	add r15, 8
	cmp rbx, r12
	je .L6d0f6
.L6d0a0:
	mov rax, qword ptr [rbx - 8]
	mov qword ptr [rbx - 8], 0
	lea rsi, [rbx - 8]
	mov qword ptr [rdx - 8], rax
	add rdx, -8
	mov rbx, rsi
	cmp rsi, r12
	jne .L6d0a0
	mov rbx, qword ptr [rip + fonts_block_366478]
	mov r14, qword ptr [rip + fonts_data_366480]
	mov qword ptr [rip + fonts_block_366478], rdx
	mov qword ptr [rip + fonts_data_366480], r15
	mov qword ptr [rip + fonts_long_366488], rcx
.L6d0e3:
	cmp r14, rbx
	je .L6d10b
	add r14, -8
	mov rdi, r14
	call delete_font_atlas
	jmp .L6d0e3
.L6d0f6:
	mov qword ptr [rip + fonts_block_366478], rdx
	mov qword ptr [rip + fonts_data_366480], r15
	mov qword ptr [rip + fonts_long_366488], rcx
.L6d10b:
	test rbx, rbx
	je .L6d118
	mov rdi, rbx
	call operator_delete
.L6d118:
	mov qword ptr [rip + fonts_data_366480], r15
	mov r14, qword ptr [r15 - 8]
	lea rdi, [rbp - 88]
	call delete_font_atlas
	test byte ptr [rbp - 120], 1
	je .L6d13b
	mov rdi, qword ptr [rbp - 104]
	call operator_delete
.L6d13b:
	mov rdi, qword ptr [rbp - 144]
	test rdi, rdi
	je .L6d153
	mov qword ptr [rbp - 136], rdi
	call operator_delete
.L6d153:
	mov rdi, qword ptr [rbp - 168]
	test rdi, rdi
	je .L6d16b
	mov qword ptr [rbp - 160], rdi
	call operator_delete
.L6d16b:
	test byte ptr [rbp - 240], 1
	je .L6d180
	mov rdi, qword ptr [rbp - 224]
	call operator_delete
.L6d180:
	cmp dword ptr [r14 + 32], 0
	jne .L6d1a4
	cmp byte ptr [rip + fonts_byte_366578], 0
	jne .L6d1a4
	lea rdi, [rip + load_game_fonts_and_icons]
	xor esi, esi
	call forward_two_argument_call
	mov byte ptr [rip + fonts_byte_366578], al
.L6d1a4:
	test byte ptr [rbp - 72], 1
	je .L6d1b3
	mov rdi, qword ptr [rbp - 56]
	call operator_delete
.L6d1b3:
	mov rax, r14
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6d1c8:
	call get_default_atlas_error
.L6d1cd:
	call throw_bad_array_new_length
	.size get_game_font_atlas, . - get_game_font_atlas
.endif

// Frees an atlas and its parts.
.ifndef FROM_C_delete_font_atlas
	.section .text.delete_font_atlas,"ax",@progbits
	.globl delete_font_atlas
	.type delete_font_atlas,@function
delete_font_atlas:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi]
	mov qword ptr [rdi], 0
	test rbx, rbx
	je .L6d239
	test byte ptr [rbx + 120], 1
	je .L6d1f9
	mov rdi, qword ptr [rbx + 136]
	call operator_delete
.L6d1f9:
	mov rdi, qword ptr [rbx + 96]
	test rdi, rdi
	je .L6d20b
	mov qword ptr [rbx + 104], rdi
	call operator_delete
.L6d20b:
	mov rdi, qword ptr [rbx + 72]
	test rdi, rdi
	je .L6d21d
	mov qword ptr [rbx + 80], rdi
	call operator_delete
.L6d21d:
	test byte ptr [rbx], 1
	je .L6d22b
	mov rdi, qword ptr [rbx + 16]
	call operator_delete
.L6d22b:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
.L6d239:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size delete_font_atlas, . - delete_font_atlas
.endif

// Copies the error text of the default atlas.
.ifndef FROM_C_get_default_atlas_error
	.section .text.get_default_atlas_error,"ax",@progbits
	.globl get_default_atlas_error
	.type get_default_atlas_error,@function
get_default_atlas_error:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.globl inside_6d250
inside_6d250:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, esi
	mov r14, rdi
	movss xmm0, dword ptr [rip + int_16c9ec]
	xorps xmm1, xmm1
	xor edi, edi
	call get_game_font_atlas
	mov rdi, rax
	mov rsi, r14
	mov edx, ebx
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size get_default_atlas_error, . - get_default_atlas_error
.endif

// Copies why an atlas failed.
.ifndef FROM_C_copy_atlas_error_text
	.section .text.copy_atlas_error_text,"ax",@progbits
	.globl copy_atlas_error_text
	.type copy_atlas_error_text,@function
copy_atlas_error_text:
	test rdi, rdi
	.byte 0x74,0x09
	xor eax, eax
	cmp dword ptr [rdi + 32], -1
	.byte 0x74,0x18
	ret
	.size copy_atlas_error_text, . - copy_atlas_error_text
.endif

// Returns the size out of range message.
.ifndef FROM_C_report_bad_atlas_size
	.section .text.report_bad_atlas_size,"ax",@progbits
	.globl report_bad_atlas_size
	.type report_bad_atlas_size,@function
report_bad_atlas_size:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aTheSizeIsOutOf]
	call copy_text_to_buffer
	mov eax, 4294967295
	pop rbp
	ret
	.globl inside_6d2a4
inside_6d2a4:
	test byte ptr [rdi + 120], 1
	je .L6d2b6
	mov rdi, qword ptr [rdi + 136]
	jmp copy_text_to_buffer
.L6d2b6:
	add rdi, 121
	jmp copy_text_to_buffer
	.size report_bad_atlas_size, . - report_bad_atlas_size
.endif

// Returns width and height of an icon scaled to the atlas.
.ifndef FROM_C_get_game_icon_size
	.section .text.get_game_icon_size,"ax",@progbits
	.globl get_game_icon_size
	.type get_game_icon_size,@function
get_game_icon_size:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12, r8
	mov qword ptr [rbp - 64], rcx
	mov dword ptr [rbp - 44], edx
	mov r13, rsi
	mov r14d, edi
	xor ebx, ebx
	movss xmm0, dword ptr [rip + int_16c9ec]
	xorps xmm1, xmm1
	xor edi, edi
	call get_game_font_atlas
	test r14d, r14d
	js .L6d38e
	mov r15, rax
	cmp dword ptr [rax + 32], 1
	jne .L6d38e
	mov qword ptr [rbp - 56], r12
	mov rax, qword ptr [rip + fonts_block_3664b0]
	mov r12, qword ptr [rip + fonts_long_3664a8]
	sub rax, r12
	shr rax, 3
	imul eax, eax, 3067833783
	cmp eax, r14d
	jle .L6d38e
	mov eax, r14d
	imul r14, rax, 56
	test byte ptr [r12 + r14], 1
	je .L6d343
	mov rdi, qword ptr [r12 + r14 + 16]
	jmp .L6d34a
.L6d343:
	lea rdi, [r12 + r14]
	inc rdi
.L6d34a:
	mov rsi, r13
	mov edx, dword ptr [rbp - 44]
	call copy_text_to_buffer
	mov rax, qword ptr [rbp - 64]
	test rax, rax
	je .L6d36f
	movss xmm0, dword ptr [r12 + r14 + 24]
	mulss xmm0, dword ptr [r15 + 24]
	movss dword ptr [rax], xmm0
.L6d36f:
	mov ebx, 1
	mov rax, qword ptr [rbp - 56]
	test rax, rax
	je .L6d38e
	movss xmm0, dword ptr [r12 + r14 + 28]
	mulss xmm0, dword ptr [r15 + 24]
	movss dword ptr [rax], xmm0
.L6d38e:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_game_icon_size, . - get_game_icon_size
.endif

// Looks up a letter in the default atlas.
.ifndef FROM_C_get_default_atlas_glyph
	.section .text.get_default_atlas_glyph,"ax",@progbits
	.globl get_default_atlas_glyph
	.type get_default_atlas_glyph,@function
get_default_atlas_glyph:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	mov r14d, esi
	mov r15, rdi
	movss xmm0, dword ptr [rip + int_16c9ec]
	xorps xmm1, xmm1
	xor edi, edi
	call get_game_font_atlas
	mov rdi, rax
	mov rsi, r15
	mov edx, r14d
	mov rcx, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size get_default_atlas_glyph, . - get_default_atlas_glyph
.endif

// Looks up a letter if atlas and name are given.
.ifndef FROM_C_find_atlas_glyph
	.section .text.find_atlas_glyph,"ax",@progbits
	.globl find_atlas_glyph
	.type find_atlas_glyph,@function
find_atlas_glyph:
	xor eax, eax
	test rdi, rdi
	.byte 0x74,0x6e
	test rsi, rsi
	.byte 0x74,0x69
	.size find_atlas_glyph, . - find_atlas_glyph
.endif

// Copies the found letter record to the output.
.ifndef FROM_C_copy_atlas_glyph_record
	.section .text.copy_atlas_glyph_record,"ax",@progbits
	.globl copy_atlas_glyph_record
	.type copy_atlas_glyph_record,@function
copy_atlas_glyph_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov r15, rdi
	cmp dword ptr [rdi + 32], 1
	jne .L6d44a
	mov rbx, rcx
	mov r14d, edx
	add r15, 40
	lea rdi, [rip + block_366490]
	call find_icon_by_name
	lea rcx, [rbp - 52]
	mov rdi, r15
	mov esi, eax
	mov edx, r14d
	call get_glyph_metrics_checked
	test rbx, rbx
	je .L6d447
	test al, al
	je .L6d447
	movups xmm0, xmmword ptr [rbp - 52]
	movups xmm1, xmmword ptr [rbp - 40]
	movups xmmword ptr [rbx + 12], xmm1
	movups xmmword ptr [rbx], xmm0
	mov eax, 1
	jmp .L6d44a
.L6d447:
	movzx eax, al
.L6d44a:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	.globl inside_6d454
inside_6d454:
	ret
	.size copy_atlas_glyph_record, . - copy_atlas_glyph_record
.endif

// Looks up an icon in the default atlas.
.ifndef FROM_C_get_default_atlas_icon
	.section .text.get_default_atlas_icon,"ax",@progbits
	.globl get_default_atlas_icon
	.type get_default_atlas_icon,@function
get_default_atlas_icon:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	movss xmm0, dword ptr [rip + int_16c9ec]
	xorps xmm1, xmm1
	xor edi, edi
	call get_game_font_atlas
	mov rdi, rax
	mov rsi, r14
	mov rdx, rbx
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size get_default_atlas_icon, . - get_default_atlas_icon
.endif

// Looks up an icon in a ready atlas.
.ifndef FROM_C_find_atlas_icon
	.section .text.find_atlas_icon,"ax",@progbits
	.globl find_atlas_icon
	.type find_atlas_icon,@function
find_atlas_icon:
	xor eax, eax
	test rdi, rdi
	.byte 0x74,0x4c
	test rsi, rsi
	.byte 0x74,0x47
	cmp dword ptr [rdi + 32], 1
	.byte 0x75,0x41
	.size find_atlas_icon, . - find_atlas_icon
.endif

// Copies the found icon record to the output.
.ifndef FROM_C_copy_atlas_icon_record
	.section .text.copy_atlas_icon_record,"ax",@progbits
	.globl copy_atlas_icon_record
	.type copy_atlas_icon_record,@function
copy_atlas_icon_record:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdx
	add rdi, 40
	lea rdx, [rbp - 36]
	call find_character_glyph
	test rbx, rbx
	je .L6d4d0
	test al, al
	je .L6d4d0
	movups xmm0, xmmword ptr [rbp - 36]
	movups xmm1, xmmword ptr [rbp - 24]
	movups xmmword ptr [rbx + 12], xmm1
	movups xmmword ptr [rbx], xmm0
	mov eax, 1
	jmp .L6d4d3
.L6d4d0:
	movzx eax, al
.L6d4d3:
	add rsp, 40
	pop rbx
	pop rbp
	.globl inside_6d4d9
inside_6d4d9:
	ret
	.size copy_atlas_icon_record, . - copy_atlas_icon_record
.endif

// Copies the name of the icon with a given number.
.ifndef FROM_C_get_game_icon_name
	.section .text.get_game_icon_name,"ax",@progbits
	.globl get_game_icon_name
	.type get_game_icon_name,@function
get_game_icon_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edx
	mov r14, rsi
	mov r12d, edi
	xor r15d, r15d
	movss xmm0, dword ptr [rip + int_16c9ec]
	xorps xmm1, xmm1
	xor edi, edi
	call get_game_font_atlas
	test r12d, r12d
	js .L6d55b
	cmp dword ptr [rax + 32], 1
	jne .L6d55b
	test ebx, ebx
	jle .L6d55b
	test r14, r14
	je .L6d55b
	mov rcx, qword ptr [rip + fonts_block_366528]
	mov rax, qword ptr [rip + fonts_long_366520]
	sub rcx, rax
	shr rcx, 6
	cmp ecx, r12d
	jle .L6d55b
	mov ecx, r12d
	shl rcx, 6
	test byte ptr [rax + rcx], 1
	je .L6d544
	mov rdi, qword ptr [rax + rcx + 16]
	jmp .L6d54b
.L6d544:
	lea rdi, [rax + rcx]
	inc rdi
.L6d54b:
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_buffer
	mov r15d, 1
.L6d55b:
	mov eax, r15d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_game_icon_name, . - get_game_icon_name
.endif

// Returns the measures of the atlas of a named font.
.ifndef FROM_C_get_named_atlas_measures
	.section .text.get_named_atlas_measures,"ax",@progbits
	.globl get_named_atlas_measures
	.type get_named_atlas_measures,@function
get_named_atlas_measures:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov qword ptr [rbp - 48], r9
	mov r15, r8
	mov r12, rcx
	mov r13, rdx
	mov rbx, rsi
	call pick_atlas_by_font_name
	mov r14, rax
	mov rdi, rax
	mov rsi, rbx
	mov rdx, r13
	mov rcx, r12
	mov r8, r15
	call inside_6cd01
	mov rcx, qword ptr [rbp - 48]
	test rcx, rcx
	je .L6d5b9
	cmp eax, 1
	jne .L6d5b9
	movss xmm0, dword ptr [r14 + 28]
	movss dword ptr [rcx], xmm0
.L6d5b9:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_named_atlas_measures, . - get_named_atlas_measures
.endif

// Gets the atlas for a font name, or the default.
.ifndef FROM_C_pick_atlas_by_font_name
	.section .text.pick_atlas_by_font_name,"ax",@progbits
	.globl pick_atlas_by_font_name
	.type pick_atlas_by_font_name,@function
pick_atlas_by_font_name:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L6d5e8
	cmp byte ptr [rdi], 0
	je .L6d5e8
	movss xmm0, dword ptr [rip + int_16c658]
	movss xmm1, dword ptr [rip + int_16c680]
	jmp .L6d5fa
.L6d5e8:
	movss xmm0, dword ptr [rip + int_16c9ec]
	movss xmm1, dword ptr [rip + int_16c7a8]
	xor edi, edi
.L6d5fa:
	pop rbp
	jmp get_game_font_atlas
	.size pick_atlas_by_font_name, . - pick_atlas_by_font_name
.endif

// Copies the error text of a named atlas.
.ifndef FROM_C_get_named_atlas_error
	.section .text.get_named_atlas_error,"ax",@progbits
	.globl get_named_atlas_error
	.type get_named_atlas_error,@function
get_named_atlas_error:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edx
	mov r14, rsi
	call pick_atlas_by_font_name
	mov rdi, rax
	mov rsi, r14
	mov edx, ebx
	pop rbx
	pop r14
	pop rbp
	jmp copy_atlas_error_text
	.size get_named_atlas_error, . - get_named_atlas_error
.endif

// Looks up a letter in the atlas of a named font.
.ifndef FROM_C_find_named_atlas_glyph
	.section .text.find_named_atlas_glyph,"ax",@progbits
	.globl find_named_atlas_glyph
	.type find_named_atlas_glyph,@function
find_named_atlas_glyph:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rcx
	mov r14d, edx
	mov r15, rsi
	call pick_atlas_by_font_name
	mov rdi, rax
	mov rsi, r15
	mov edx, r14d
	mov rcx, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp find_atlas_glyph
	.size find_named_atlas_glyph, . - find_named_atlas_glyph
.endif

// Clears the font containers and registers cleanup.
.ifndef FROM_C_initialize_font_globals
	.section .text.initialize_font_globals,"ax",@progbits
	.globl initialize_font_globals
	.type initialize_font_globals,@function
initialize_font_globals:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xorps xmm0, xmm0
	movups xmmword ptr [rip + fonts_block_366478], xmm0
	xor r14d, r14d
	mov qword ptr [rip + fonts_long_366488], r14
	lea rsi, [rip + fonts_block_366478]
	lea rdi, [rip + destroy_atlas_pointer_vector]
	lea rbx, [rip + data_29a780]
	mov rdx, rbx
	call return_zero
	xorps xmm0, xmm0
	movups xmmword ptr [rip + fonts_block_3664c8], xmm0
	lea rsi, [rip + block_366490]
	lea rax, [rip + fonts_block_3664c8]
	movups xmmword ptr [rip + block_366490], xmm0
	movups xmmword ptr [rip + fonts_data_3664a0], xmm0
	movups xmmword ptr [rip + fonts_block_3664b0], xmm0
	mov qword ptr [rip + fonts_long_3664c0], rax
	movups xmmword ptr [rip + fonts_block_3664e0], xmm0
	lea rax, [rip + fonts_block_3664e0]
	mov qword ptr [rip + fonts_long_3664d8], rax
	movups xmmword ptr [rip + fonts_block_3664f8], xmm0
	lea rax, [rip + fonts_block_3664f8]
	mov qword ptr [rip + fonts_long_3664f0], rax
	movups xmmword ptr [rip + fonts_block_366508], xmm0
	movups xmmword ptr [rip + fonts_data_366518], xmm0
	movups xmmword ptr [rip + fonts_block_366528], xmm0
	lea rdi, [rip + destroy_game_font_library]
	mov rdx, rbx
	call return_zero
	xorps xmm0, xmm0
	movups xmmword ptr [rip + fonts_block_366538], xmm0
	mov qword ptr [rip + fonts_long_366548], r14
	lea rsi, [rip + fonts_block_366538]
	lea rdi, [rip + free_vector_storage_first]
	mov rdx, rbx
	call return_zero
	xorps xmm0, xmm0
	movups xmmword ptr [rip + fonts_block_366550], xmm0
	mov qword ptr [rip + fonts_long_366560], r14
	lea rsi, [rip + fonts_block_366550]
	lea rdi, [rip + inside_36e46]
	mov rdx, rbx
	pop rbx
	pop r14
	pop rbp
	jmp return_zero
	.size initialize_font_globals, . - initialize_font_globals
.endif

// Makes a font from a name, size and bold flag.
.ifndef FROM_C_createFont
	.section .text.createFont,"ax",@progbits
	.globl createFont
	.type createFont,@function
createFont:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test edx, edx
	setne al
	mov edx, eax
	pop rbp
	jmp create_overlay_font
	.size createFont, . - createFont
.endif

// Deletes all made fonts and frees the vector.
.ifndef FROM_C_destroy_font_pointer_vector
	.section .text.destroy_font_pointer_vector,"ax",@progbits
	.globl destroy_font_pointer_vector
	.type destroy_font_pointer_vector,@function
destroy_font_pointer_vector:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, qword ptr [rdi]
	test r15, r15
	je .L72bb4
	mov rbx, rdi
	mov r14, qword ptr [rdi + 8]
	mov rdi, r15
	cmp r14, r15
	je .L72ba1
.L72b8d:
	add r14, -8
	mov rdi, r14
	call delete_overlay_font
	cmp r14, r15
	jne .L72b8d
	mov rdi, qword ptr [rbx]
.L72ba1:
	mov qword ptr [rbx + 8], r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.L72bb4:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size destroy_font_pointer_vector, . - destroy_font_pointer_vector
.endif

// Loads a font file, checks its tables and registers the font.
.ifndef FROM_C_create_overlay_font
	.section .text.create_overlay_font,"ax",@progbits
	.globl create_overlay_font
	.type create_overlay_font,@function
create_overlay_font:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1016
	mov dword ptr [rbp - 44], edx
	mov ebx, esi
	mov esi, 400
	mov qword ptr [rbp - 56], rdi
	call measure_text_length_limited
	mov r15d, 4294967295
	mov dword ptr [rbp - 48], ebx
	cmp ebx, 999
	ja .L73844
	dec rax
	cmp rax, 399
	ja .L73844
	mov r14, qword ptr [rip + block_367ab8]
	mov r13, qword ptr [rip + fonts_data_367ac0]
	cmp r14, r13
	je .L72c8e
	mov rdi, qword ptr [rbp - 56]
	call strlen
	mov rbx, rax
	mov r12, r14
.L72c2c:
	mov r15, qword ptr [r12]
	movzx eax, byte ptr [r15]
	test al, 1
	je .L72c3e
	mov rcx, qword ptr [r15 + 8]
	jmp .L72c42
.L72c3e:
	mov ecx, eax
	shr ecx
.L72c42:
	cmp rbx, rcx
	jne .L72c85
	cmp rbx, -1
	je .L73859
	test al, 1
	je .L72c5b
	mov rdi, qword ptr [r15 + 16]
	jmp .L72c5f
.L72c5b:
	lea rdi, [r15 + 1]
.L72c5f:
	mov rsi, qword ptr [rbp - 56]
	mov rdx, rbx
	call strncasecmp
	test eax, eax
	jne .L72c85
	mov eax, dword ptr [rbp - 48]
	cmp dword ptr [r15 + 24], eax
	jne .L72c85
	mov eax, dword ptr [rbp - 44]
	cmp byte ptr [r15 + 32], al
	je .L72de7
.L72c85:
	add r12, 8
	cmp r12, r13
	jne .L72c2c
.L72c8e:
	sub r13, r14
	cmp r13, 512
	jne .L72cb7
	lea rdi, [rip + aPicturesCreate_0]
	mov rsi, qword ptr [rbp - 56]
	xor eax, eax
	call write_log_line_cc1cc
	mov r15d, 4294967295
	jmp .L73844
.L72cb7:
	lea rdi, [rbp - 784]
	mov r13, qword ptr [rbp - 56]
	mov rsi, r13
	call string_assign_from_cstring
	lea r14, [rbp - 760]
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [r14], eax
	mov dword ptr [r14 + 4], 0
	mov eax, dword ptr [rbp - 44]
	mov byte ptr [r14 + 8], al
	lea r15, [rbp - 744]
	xor r12d, r12d
	mov edx, 185
	mov rdi, r15
	xor esi, esi
	call memset
	mov edi, 232
	call operator_new
	mov rbx, rax
	movaps xmm0, xmmword ptr [r15 - 40]
	movups xmmword ptr [rax], xmm0
	mov rax, qword ptr [r15 - 24]
	mov qword ptr [rbx + 16], rax
	mov qword ptr [r15 - 24], r12
	xorps xmm0, xmm0
	movaps xmmword ptr [r15 - 40], xmm0
	lea rdi, [rbx + 24]
	mov edx, 201
	mov rsi, r14
	call memcpy_import
	mov qword ptr [rbp - 120], rbx
	mov qword ptr [rbp - 128], r12
	lea r8, [rbp - 784]
	mov edi, 65001
	xor esi, esi
	mov rdx, r13
	mov ecx, 4294967295
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	jle .L72dfc
	lea rdi, [rbp - 784]
	lea rsi, [rbp - 1056]
	mov edx, 260
	call translate_windows_path
	test al, al
	je .L72dfc
	lea rdi, [rbp - 1056]
	lea rsi, [rbp - 264]
	call find_file_info
	test al, al
	je .L72dfc
	cmp qword ptr [rbp - 264], 25165824
	ja .L72dfc
	lea rdi, [rbp - 1056]
	lea rsi, [rbp - 128]
	call load_whole_file
	mov r12, rax
	test rax, rax
	je .L72df4
	cmp qword ptr [rbp - 128], 12
	jb .L72df4
	mov rdi, r12
	call stbtt_GetNumberOfFonts
	test eax, eax
	jle .L72df4
	mov qword ptr [rbx + 40], r12
	xor r14d, r14d
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbp - 76], eax
	jmp .L72e8d
.L72de7:
	mov r15d, dword ptr [r15 + 28]
	add r15d, 63
	jmp .L73844
.L72df4:
	mov rdi, r12
	call free
.L72dfc:
	mov qword ptr [rbx + 40], 0
	mov r14d, 8
	lea r15, [rip + fonts_pointer_1eb6f0]
.L72e11:
	mov rsi, qword ptr [r14 + r15 - 8]
	mov rdi, qword ptr [rbp - 56]
	call strstr
	test eax, eax
	je .L72e4d
	add r14, 16
	cmp r14, 328
	jne .L72e11
	lea rdi, [rip + aPicturesCreate_1]
.L72e37:
	mov rsi, qword ptr [rbp - 56]
	xor eax, eax
	call write_log_line_cc1cc
	mov r15d, 4294967295
	jmp .L7383b
.L72e4d:
	mov ecx, dword ptr [rbp - 48]
	test ecx, ecx
	mov eax, dword ptr [r14 + r15]
	cmove ecx, eax
	cmp ecx, eax
	cmovg eax, ecx
	cmp eax, 601
	jge .L72e6e
	mov r12, qword ptr [rip + fonts_long_1bd4b8]
	jmp .L72e75
.L72e6e:
	mov r12, qword ptr [rip + fonts_long_1bd4c0]
.L72e75:
	cmp eax, 501
	jge .L72e83
	mov r12, qword ptr [rip + fonts_long_1bd4c8]
.L72e83:
	mov dword ptr [rbp - 76], ecx
	mov qword ptr [rbx + 40], r12
	mov r14b, 1
.L72e8d:
	mov rdi, r12
	call stbtt_GetNumberOfFonts
	test eax, eax
	jle .L736ec
	mov dword ptr [rbp - 132], r14d
	mov dword ptr [rbp - 84], 4294967295
	mov r14d, 0
	mov dword ptr [rbp - 136], 0
.L72ebb:
	mov rdi, r12
	call stbtt__isfont
	test eax, eax
	je .L72ed8
	mov rax, r14
	neg rax
	mov r13d, 0
	sbb r13d, r13d
	jmp .L72f53
.L72ed8:
	mov r13d, 4294967295
	cmp byte ptr [r12], 116
	jne .L72f53
	cmp byte ptr [r12 + 1], 116
	jne .L72f53
	cmp byte ptr [r12 + 2], 99
	jne .L72f53
	cmp byte ptr [r12 + 3], 102
	jne .L72f53
	mov eax, dword ptr [r12 + 4]
	bswap eax
	cmp eax, 131072
	je .L72f12
	cmp eax, 65536
	jne .L72f53
.L72f12:
	movzx eax, byte ptr [r12 + 8]
	shl eax, 24
	movzx ecx, byte ptr [r12 + 9]
	shl ecx, 16
	cdqe
	or rax, rcx
	movzx ecx, byte ptr [r12 + 10]
	shl ecx, 8
	or rcx, rax
	movzx eax, byte ptr [r12 + 11]
	or rax, rcx
	cmp r14, rax
	jge .L72f53
	lea eax, [4*r14]
	mov r13d, dword ptr [r12 + rax + 12]
	bswap r13d
.L72f53:
	mov rdi, r12
	mov esi, r13d
	lea rdx, [rip + aCmap]
	call stbtt__find_table
	mov ebx, eax
	mov rdi, r12
	mov esi, r13d
	lea rdx, [rip + aLoca]
	call stbtt__find_table
	mov dword ptr [rbp - 140], eax
	mov rdi, r12
	mov esi, r13d
	lea rdx, [rip + aHead]
	call stbtt__find_table
	mov r15d, eax
	mov rdi, r12
	mov esi, r13d
	lea rdx, [rip + aGlyf]
	call stbtt__find_table
	mov dword ptr [rbp - 144], eax
	mov rdi, r12
	mov esi, r13d
	lea rdx, [rip + aHhea]
	call stbtt__find_table
	mov dword ptr [rbp - 152], eax
	mov rdi, r12
	mov esi, r13d
	lea rdx, [rip + aHmtx]
	call stbtt__find_table
	mov dword ptr [rbp - 148], eax
	mov rdi, r12
	mov esi, r13d
	lea rdx, [rip + aVhea]
	call stbtt__find_table
	mov dword ptr [rbp - 188], eax
	mov rdi, r12
	mov esi, r13d
	lea rdx, [rip + aVmtx]
	call stbtt__find_table
	mov dword ptr [rbp - 184], eax
	mov rdi, r12
	mov esi, r13d
	lea rdx, [rip + aKern]
	call stbtt__find_table
	mov dword ptr [rbp - 180], eax
	mov rdi, r12
	mov esi, r13d
	lea rdx, [rip + aGpos]
	call stbtt__find_table
	test ebx, ebx
	je .L7355a
	test r15d, r15d
	je .L7355a
	cmp dword ptr [rbp - 152], 0
	je .L7355a
	cmp dword ptr [rbp - 148], 0
	je .L7355a
	cmp dword ptr [rbp - 144], 0
	je .L730c4
	mov ecx, 0
	mov edx, 0
	cmp dword ptr [rbp - 140], 0
	je .L7355a
.L73081:
	mov qword ptr [rbp - 168], rdx
	mov qword ptr [rbp - 176], rcx
	mov dword ptr [rbp - 88], eax
	mov dword ptr [rbp - 60], r15d
	mov rdi, r12
	mov esi, r13d
	lea rdx, [rip + aMaxp]
	call stbtt__find_table
	test eax, eax
	je .L732d6
	mov eax, eax
	movzx eax, word ptr [r12 + rax + 4]
	rol ax, 8
	movzx edi, ax
	jmp .L732db
.L730c4:
	mov dword ptr [rbp - 88], eax
	mov dword ptr [rbp - 60], r15d
	mov dword ptr [rbp - 264], 2
	xor eax, eax
	mov dword ptr [rbp - 128], eax
	mov dword ptr [rbp - 160], eax
	mov dword ptr [rbp - 156], eax
	mov rdi, r12
	mov esi, r13d
	lea rdx, [rip + aCff]
	call stbtt__find_table
	test eax, eax
	je .L7355a
	mov eax, eax
	lea rcx, [r12 + rax]
	mov qword ptr [rbp - 168], rcx
	mov qword ptr [rbp - 784], rcx
	movabs rcx, 2305843009213693951
	inc rcx
	mov qword ptr [rbp - 176], rcx
	mov qword ptr [rbp - 776], rcx
	movzx eax, byte ptr [r12 + rax + 2]
	mov dword ptr [rbp - 776], eax
	lea r15, [rbp - 784]
	mov rdi, r15
	call stbtt__cff_get_index
	mov rdi, r15
	call stbtt__cff_get_index
	mov rdi, rax
	mov rsi, rdx
	xor edx, edx
	call stbtt__cff_index_get
	mov qword ptr [rbp - 1056], rax
	mov qword ptr [rbp - 1048], rdx
	mov rdi, r15
	call stbtt__cff_get_index
	mov rdi, r15
	call stbtt__cff_get_index
	mov qword ptr [rbp - 232], rax
	mov qword ptr [rbp - 240], rdx
	lea r15, [rbp - 1056]
	mov rdi, r15
	mov esi, 17
	mov edx, 1
	lea rcx, [rbp - 128]
	call stbtt__dict_get_ints
	mov rdi, r15
	mov esi, 262
	mov edx, 1
	lea rcx, [rbp - 264]
	call stbtt__dict_get_ints
	mov rdi, r15
	mov esi, 292
	mov edx, 1
	lea rcx, [rbp - 160]
	call stbtt__dict_get_ints
	mov rdi, r15
	mov esi, 293
	mov edx, 1
	lea rcx, [rbp - 156]
	call stbtt__dict_get_ints
	mov rdi, qword ptr [rbp - 784]
	mov r15, qword ptr [rbp - 776]
	mov rdx, qword ptr [rbp - 1056]
	mov rcx, qword ptr [rbp - 1048]
	mov rsi, r15
	call stbtt__get_subrs
	mov qword ptr [rbp - 216], rax
	mov qword ptr [rbp - 224], rdx
	cmp dword ptr [rbp - 264], 2
	jne .L733a5
	mov edx, dword ptr [rbp - 128]
	test edx, edx
	je .L733a5
	shr r15, 32
	mov eax, dword ptr [rbp - 160]
	test eax, eax
	je .L7357a
	mov ecx, dword ptr [rbp - 156]
	mov qword ptr [rbp - 72], rcx
	test rcx, rcx
	je .L733a5
	mov dword ptr [rbp - 80], edx
	test eax, eax
	js .L73861
	cmp eax, r15d
	jg .L73861
	mov dword ptr [rbp - 776], eax
	lea rdi, [rbp - 784]
	call stbtt__cff_get_index
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 104], rdx
	mov r15d, dword ptr [rbp - 772]
	mov esi, r15d
	mov rdx, qword ptr [rbp - 72]
	sub esi, edx
	setl al
	mov ecx, esi
	or ecx, edx
	sets cl
	or cl, al
	add rdx, qword ptr [rbp - 784]
	shl rsi, 32
	test cl, cl
	mov eax, 0
	cmovne rdx, rax
	mov qword ptr [rbp - 72], rdx
	cmovne rsi, rax
	mov qword ptr [rbp - 112], rsi
	mov edx, dword ptr [rbp - 80]
	jmp .L73592
.L732d6:
	mov edi, 65535
.L732db:
	mov eax, ebx
	movzx eax, word ptr [r12 + rax + 2]
	rol ax, 8
	test ax, ax
	je .L7355a
	movzx ecx, ax
	lea eax, [rbx + 4]
	mov ecx, ecx
	xor r15d, r15d
	xor edx, edx
.L732fd:
	mov eax, eax
	movzx esi, word ptr [r12 + rax]
	rol si, 8
	test si, si
	je .L73331
	movzx esi, si
	cmp esi, 3
	jne .L7333c
	movzx esi, word ptr [r12 + rax + 2]
	rol si, 8
	test si, si
	je .L73346
	movzx esi, si
	cmp esi, 10
	je .L73331
	cmp esi, 1
	jne .L7333c
.L73331:
	mov r15d, dword ptr [r12 + rax + 4]
	bswap r15d
	add r15d, ebx
.L7333c:
	add eax, 8
	dec rcx
	jne .L732fd
	jmp .L73351
.L73346:
	mov edx, dword ptr [r12 + rax + 4]
	bswap edx
	add edx, ebx
	jmp .L7333c
.L73351:
	test r15d, r15d
	jne .L73361
	mov r15d, edx
	test edx, edx
	je .L7355a
.L73361:
	mov dword ptr [rbp - 80], edi
	movsxd rax, dword ptr [rbp - 60]
	movzx ebx, word ptr [r12 + rax + 50]
	mov rdi, r12
	mov esi, r13d
	lea rdx, [rip + aOs2]
	call stbtt__find_table
	test eax, eax
	je .L733c2
	mov eax, eax
	movzx ecx, word ptr [r12 + rax + 4]
	rol cx, 8
	movzx ecx, cx
	movzx eax, byte ptr [r12 + rax + 63]
	and eax, 1
	shl rax, 32
	or rax, rcx
	jmp .L733c7
.L733a5:
	xor eax, eax
	mov qword ptr [rbp - 112], rax
	xor eax, eax
	mov qword ptr [rbp - 72], rax
	xor eax, eax
	mov qword ptr [rbp - 104], rax
	xor eax, eax
	mov qword ptr [rbp - 96], rax
	jmp .L7355a
.L733c2:
	mov eax, 400
.L733c7:
	mov r8d, dword ptr [rbp - 76]
	mov esi, r14d
	test r8d, r8d
	je .L733df
	mov ecx, eax
	sub ecx, r8d
	mov esi, ecx
	neg esi
	cmovs esi, ecx
.L733df:
	mov rdx, rax
	shr rdx, 32
	setne dil
	xor dil, byte ptr [rbp - 44]
	lea ecx, [rsi + 1000]
	test dil, dil
	cmove ecx, esi
	cmp dword ptr [rbp - 84], 0
	js .L7340c
	cmp ecx, dword ptr [rbp - 136]
	jge .L7355a
.L7340c:
	rol bx, 8
	test rdx, rdx
	mov rdx, qword ptr [rbp - 120]
	mov qword ptr [rdx + 56], r12
	mov dword ptr [rdx + 64], r13d
	mov esi, dword ptr [rbp - 80]
	mov dword ptr [rdx + 68], esi
	mov esi, dword ptr [rbp - 140]
	mov dword ptr [rdx + 72], esi
	mov esi, dword ptr [rbp - 60]
	mov dword ptr [rdx + 76], esi
	mov esi, dword ptr [rbp - 144]
	mov dword ptr [rdx + 80], esi
	mov esi, dword ptr [rbp - 152]
	mov dword ptr [rdx + 84], esi
	mov esi, dword ptr [rbp - 148]
	mov dword ptr [rdx + 88], esi
	mov esi, dword ptr [rbp - 188]
	mov dword ptr [rdx + 92], esi
	mov esi, dword ptr [rbp - 184]
	mov dword ptr [rdx + 96], esi
	mov esi, dword ptr [rbp - 180]
	mov dword ptr [rdx + 100], esi
	mov esi, dword ptr [rbp - 88]
	mov dword ptr [rdx + 104], esi
	mov dword ptr [rdx + 108], 4294967295
	mov dword ptr [rdx + 112], r15d
	movzx esi, bx
	mov dword ptr [rdx + 116], esi
	mov rsi, qword ptr [rbp - 168]
	mov qword ptr [rdx + 120], rsi
	sete sil
	mov rdi, qword ptr [rbp - 176]
	mov qword ptr [rdx + 128], rdi
	mov edi, r8d
	sub edi, eax
	cvtsi2ss xmm0, edi
	mov rdi, qword ptr [rbp - 200]
	mov qword ptr [rdx + 136], rdi
	mov rdi, qword ptr [rbp - 208]
	mov qword ptr [rdx + 144], rdi
	mov rdi, qword ptr [rbp - 232]
	mov qword ptr [rdx + 152], rdi
	mov rdi, qword ptr [rbp - 240]
	mov qword ptr [rdx + 160], rdi
	mov rdi, qword ptr [rbp - 216]
	mov qword ptr [rdx + 168], rdi
	mov rdi, qword ptr [rbp - 224]
	mov qword ptr [rdx + 176], rdi
	mov rdi, qword ptr [rbp - 96]
	mov qword ptr [rdx + 184], rdi
	mov rdi, qword ptr [rbp - 104]
	mov qword ptr [rdx + 192], rdi
	mov rdi, qword ptr [rbp - 72]
	mov qword ptr [rdx + 200], rdi
	mov rdi, qword ptr [rbp - 112]
	mov qword ptr [rdx + 208], rdi
	add eax, 50
	mulss xmm0, dword ptr [rip + int_16c9ac]
	cmp r8d, eax
	jg .L7353a
	xorps xmm0, xmm0
.L7353a:
	movss dword ptr [rdx + 220], xmm0
	and sil, byte ptr [rbp - 44]
	mov byte ptr [rdx + 224], sil
	mov dword ptr [rbp - 136], ecx
	mov eax, r14d
	mov dword ptr [rbp - 84], r14d
.L7355a:
	inc r14
	mov rbx, qword ptr [rbp - 120]
	mov r12, qword ptr [rbx + 40]
	mov rdi, r12
	call stbtt_GetNumberOfFonts
	cdqe
	cmp r14, rax
	jl .L72ebb
	jmp .L735dd
.L7357a:
	xor eax, eax
	mov qword ptr [rbp - 112], rax
	xor eax, eax
	mov qword ptr [rbp - 72], rax
	xor eax, eax
	mov qword ptr [rbp - 104], rax
	xor eax, eax
	mov qword ptr [rbp - 96], rax
.L73592:
	test edx, edx
	js .L73861
	cmp r15d, edx
	jl .L73861
	mov dword ptr [rbp - 776], edx
	lea rdi, [rbp - 784]
	call stbtt__cff_get_index
	mov qword ptr [rbp - 200], rax
	mov qword ptr [rbp - 208], rdx
	mov r15d, dword ptr [rbp - 60]
	mov eax, dword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 176]
	mov rdx, qword ptr [rbp - 168]
	jmp .L73081
.L735dd:
	cmp dword ptr [rbp - 84], 0
	js .L736e5
	mov rax, qword ptr [rbx + 56]
	movsxd rcx, dword ptr [rbx + 76]
	movzx ecx, word ptr [rax + rcx + 18]
	rol cx, 8
	movzx ecx, cx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ecx
	movss xmm2, dword ptr [rip + int_16c594]
	divss xmm2, xmm0
	movss dword ptr [rbx + 216], xmm2
	movsxd rcx, dword ptr [rbx + 84]
	movzx edx, word ptr [rax + rcx + 4]
	rol dx, 8
	movzx esi, byte ptr [rax + rcx + 6]
	shl esi, 8
	movzx eax, byte ptr [rax + rcx + 7]
	movsx ecx, si
	mov rsi, qword ptr [rip + fonts_data_367ac0]
	sub rsi, qword ptr [rip + block_367ab8]
	movsx edx, dx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	or ecx, eax
	shr rsi, 3
	mulss xmm0, xmm2
	neg ecx
	cvtsi2ss xmm1, ecx
	mulss xmm1, xmm2
	lea rdi, [rip + fonts_data_1eb6e0]
	call register_overlay_font
	mov dword ptr [rbx + 28], eax
	test eax, eax
	mov esi, dword ptr [rbp - 132]
	je .L7371b
	lea rcx, [rip + aItalic]
	lea rdx, [rip + data_15b0c2]
	cmp byte ptr [rbp - 44], 0
	cmove rcx, rdx
	add eax, 63
	lea r9, [rip + aSelawikStandsI]
	test sil, sil
	cmove r9, rdx
	lea rdi, [rip + aPicturesCreate_2]
	mov rsi, qword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 48]
	mov r8d, eax
	xor eax, eax
	call write_log_line_cc1cc
	mov r14, qword ptr [rip + fonts_data_367ac0]
	mov rax, qword ptr [rip + fonts_long_367ac8]
	cmp r14, rax
	jae .L73727
	mov qword ptr [rbp - 120], 0
	mov qword ptr [r14], rbx
	add r14, 8
	mov r15, r14
	jmp .L73828
.L736e5:
	mov r14d, dword ptr [rbp - 132]
.L736ec:
	lea rdi, [rip + aPicturesCreate_3]
	mov rsi, qword ptr [rbp - 56]
	xor eax, eax
	call write_log_line_cc1cc
	mov r15d, 4294967295
	test r14b, r14b
	jne .L7383b
	mov rdi, qword ptr [rbx + 40]
	call free
	jmp .L7383b
.L7371b:
	lea rdi, [rip + aPicturesCreate_4]
	jmp .L72e37
.L73727:
	mov r12, qword ptr [rip + block_367ab8]
	mov r15, r14
	sub r15, r12
	sar r15, 3
	lea rcx, [r15 + 1]
	movabs rdx, 2305843009213693951
	cmp rcx, rdx
	ja .L73880
	sub rax, r12
	mov r13, rax
	sar r13, 2
	cmp r13, rcx
	cmovbe r13, rcx
	movabs rcx, 9223372036854775800
	cmp rax, rcx
	cmovae r13, rdx
	test r13, r13
	je .L7378e
	cmp r13, rdx
	ja .L73885
	lea rdi, [8*r13]
	call operator_new
	jmp .L73790
.L7378e:
	xor eax, eax
.L73790:
	lea rdx, [rax + 8*r15]
	lea rcx, [rax + 8*r13]
	mov qword ptr [rbp - 120], 0
	mov qword ptr [rdx], rbx
	lea r15, [rax + 8*r15]
	add r15, 8
	cmp r14, r12
	je .L73806
.L737b0:
	mov rax, qword ptr [r14 - 8]
	mov qword ptr [r14 - 8], 0
	lea rsi, [r14 - 8]
	mov qword ptr [rdx - 8], rax
	add rdx, -8
	mov r14, rsi
	cmp rsi, r12
	jne .L737b0
	mov r14, qword ptr [rip + block_367ab8]
	mov rbx, qword ptr [rip + fonts_data_367ac0]
	mov qword ptr [rip + block_367ab8], rdx
	mov qword ptr [rip + fonts_data_367ac0], r15
	mov qword ptr [rip + fonts_long_367ac8], rcx
.L737f3:
	cmp rbx, r14
	je .L7381b
	add rbx, -8
	mov rdi, rbx
	call delete_overlay_font
	jmp .L737f3
.L73806:
	mov qword ptr [rip + block_367ab8], rdx
	mov qword ptr [rip + fonts_data_367ac0], r15
	mov qword ptr [rip + fonts_long_367ac8], rcx
.L7381b:
	test r14, r14
	je .L73828
	mov rdi, r14
	call operator_delete
.L73828:
	mov qword ptr [rip + fonts_data_367ac0], r15
	mov rax, qword ptr [r15 - 8]
	mov r15d, dword ptr [rax + 28]
	add r15d, 63
.L7383b:
	lea rdi, [rbp - 120]
	call delete_overlay_font
.L73844:
	mov eax, r15d
	add rsp, 1016
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L73859:
	mov rdi, r15
	call throw_string_out_of_range
.L73861:
	lea rdi, [rip + aStbttBufSeek]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + aOBSizeO0]
	mov edx, 1169
	call call_abort
.L73880:
	call initialize_font_list
.L73885:
	call throw_bad_array_new_length
	.size create_overlay_font, . - create_overlay_font
.endif

// Frees one made font.
.ifndef FROM_C_delete_overlay_font
	.section .text.delete_overlay_font,"ax",@progbits
	.globl delete_overlay_font
	.type delete_overlay_font,@function
delete_overlay_font:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi]
	mov qword ptr [rdi], 0
	test rbx, rbx
	je .L7390f
	test byte ptr [rbx], 1
	je .L73901
	mov rdi, qword ptr [rbx + 16]
	call operator_delete
.L73901:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
.L7390f:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size delete_overlay_font, . - delete_overlay_font
.endif

// Looks up a letter's glyph and computes its advance and bitmap box.
.ifndef FROM_C_get_glyph_box_and_metrics
	.section .text.get_glyph_box_and_metrics,"ax",@progbits
	.globl get_glyph_box_and_metrics
	.type get_glyph_box_and_metrics,@function
get_glyph_box_and_metrics:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 80
	mov rbx, rdx
	movaps xmmword ptr [rbp - 48], xmm0
	movsxd rax, edi
	mov rcx, qword ptr [rip + block_367ab8]
	mov r12, qword ptr [rcx + 8*rax]
	lea r15, [r12 + 48]
	mov rdi, r15
	call stbtt_FindGlyphIndex
	mov r14d, eax
	test eax, eax
	je .L742f5
	mov rax, qword ptr [r12 + 56]
	movsxd rcx, dword ptr [r12 + 84]
	movzx ecx, word ptr [rax + rcx + 34]
	rol cx, 8
	movzx ecx, cx
	movsxd rdx, dword ptr [r12 + 88]
	add rdx, rax
	lea eax, [4*r14]
	cdqe
	lea rsi, [rdx + rax]
	cmp ecx, r14d
	lea rax, [rax + rdx + 1]
	lea rdi, [rdx + 4*rcx - 4]
	lea rcx, [rdx + 4*rcx - 3]
	cmovg rcx, rax
	cmovg rdi, rsi
	movzx eax, byte ptr [rdi]
	shl eax, 8
	movzx ecx, byte ptr [rcx]
	or ecx, eax
	movsx eax, cx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	mulss xmm0, dword ptr [r12 + 216]
	mulss xmm0, dword ptr [rbp - 48]
	movss dword ptr [rbx], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 4], xmm0
	mov dword ptr [rbx + 20], 0
	cmp dword ptr [r12 + 132], 0
	je .L741a4
	lea rdx, [rbp - 112]
	movaps xmmword ptr [rdx], xmm0
	movaps xmmword ptr [rdx + 32], xmm0
	movaps xmmword ptr [rdx + 16], xmm0
	mov qword ptr [rdx + 48], 0
	mov dword ptr [rdx], 1
	mov rdi, r15
	mov esi, r14d
	call stbtt__run_charstring
	test eax, eax
	je .L742f5
	mov ecx, dword ptr [rbp - 88]
	mov edx, dword ptr [rbp - 84]
	mov esi, dword ptr [rbp - 80]
	mov edi, dword ptr [rbp - 76]
	mov eax, dword ptr [rbp - 64]
	jmp .L7421f
.L741a4:
	mov rdi, r15
	mov esi, r14d
	call stbtt__GetGlyfOffset
	test eax, eax
	js .L74212
	mov rdi, qword ptr [r12 + 56]
	mov r8d, eax
	movzx ecx, byte ptr [rdi + r8 + 2]
	shl ecx, 8
	movzx edx, byte ptr [rdi + r8 + 3]
	movsx ecx, cx
	or ecx, edx
	movzx edx, byte ptr [rdi + r8 + 4]
	shl edx, 8
	movzx r9d, byte ptr [rdi + r8 + 5]
	movsx esi, dx
	or esi, r9d
	movzx edx, byte ptr [rdi + r8 + 6]
	shl edx, 8
	movzx r9d, byte ptr [rdi + r8 + 7]
	movsx edx, dx
	or edx, r9d
	movzx r9d, byte ptr [rdi + r8 + 8]
	shl r9d, 8
	movzx r8d, byte ptr [rdi + r8 + 9]
	movsx edi, r9w
	or edi, r8d
	jmp .L7421a
.L74212:
	xor ecx, ecx
	xor esi, esi
	xor edx, edx
	xor edi, edi
.L7421a:
	not eax
	shr eax, 31
.L7421f:
	test eax, eax
	je .L742f5
	movss xmm0, dword ptr [r12 + 216]
	movaps xmm7, xmmword ptr [rbp - 48]
	mulss xmm0, xmm7
	mulss xmm7, dword ptr [r12 + 220]
	movss xmm1, dword ptr [rip + int_16c700]
	mulss xmm7, xmm1
	addss xmm7, xmm1
	cmp byte ptr [r12 + 224], 0
	xorps xmm3, xmm3
	je .L7426d
	movss xmm3, dword ptr [rip + int_16c78c]
	mulss xmm3, xmm0
.L7426d:
	xorps xmm1, xmm1
	cvtsi2ss xmm1, esi
	movaps xmm4, xmm3
	cvtsi2ss xmm5, edi
	mulss xmm4, xmm1
	cvtsi2ss xmm2, ecx
	mulss xmm3, xmm5
	movaps xmm6, xmm4
	minss xmm6, xmm3
	mulss xmm2, xmm0
	addss xmm2, xmm6
	xorps xmm6, xmm6
	cvtsi2ss xmm6, edx
	subss xmm2, xmm7
	maxss xmm3, xmm4
	mulss xmm6, xmm0
	addss xmm6, xmm3
	addss xmm6, xmm7
	xorps xmm5, xmmword ptr [rip + block_16c1e0]
	mulss xmm5, xmm0
	subss xmm5, xmm7
	insertps xmm2, xmm5, 16
	mulss xmm1, xmm0
	subss xmm7, xmm1
	insertps xmm6, xmm7, 16
	roundps xmm0, xmm2, 9
	cvttps2dq xmm0, xmm0
	roundps xmm1, xmm6, 10
	cvttps2dq xmm1, xmm1
	psubd xmm1, xmm0
	punpcklqdq xmm0, xmm1
	movdqu xmmword ptr [rbx + 4], xmm0
.L742f5:
	test r14d, r14d
	setne al
	add rsp, 80
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	test rdx, rdx
	je inside_74a2a
	.size get_glyph_box_and_metrics, . - get_glyph_box_and_metrics
.endif

// Clears the font vector and registers cleanup.
.ifndef FROM_C_initialize_font_list
	.section .text.initialize_font_list,"ax",@progbits
	.globl initialize_font_list
	.type initialize_font_list,@function
initialize_font_list:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	movups xmmword ptr [rip + block_367ab8], xmm0
	mov qword ptr [rip + fonts_long_367ac8], 0
	lea rsi, [rip + block_367ab8]
	lea rdi, [rip + destroy_font_pointer_vector]
	lea rdx, [rip + data_29a780]
	pop rbp
	jmp return_zero
	.size initialize_font_list, . - initialize_font_list
.endif

// Script function that returns the height of a text.
.ifndef FROM_C_getTextHeight
	.section .text.getTextHeight,"ax",@progbits
	.globl getTextHeight
	.type getTextHeight,@function
getTextHeight:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 176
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
	xor edi, edi
	cmp r8d, 64
	jl .L8a2f2
	mov r14d, r8d
	add r14d, -63
	mov edi, r14d
	movss dword ptr [rbp - 196], xmm1
	call is_registered_font_id
	movss xmm1, dword ptr [rbp - 196]
	xor edi, edi
	test al, al
	cmovne edi, r14d
.L8a2f2:
	test rbx, rbx
	je .L8a323
	movaps xmm2, xmm1
	subss xmm2, xmm1
	xorps xmm0, xmm0
	ucomiss xmm2, xmm0
	jne .L8a33b
	jp .L8a33b
	xorps xmm2, xmm2
	ucomiss xmm1, xmm2
	jbe .L8a33b
	cmp byte ptr [rbx], 0
	je .L8a33b
	test edi, edi
	je .L8a328
	movaps xmm0, xmm1
	call get_overlay_line_height
	jmp .L8a33b
.L8a323:
	xorps xmm0, xmm0
	jmp .L8a33b
.L8a328:
	mulss xmm1, dword ptr [rip + int_16c7a8]
	divss xmm1, dword ptr [rip + int_16c910]
	movaps xmm0, xmm1
.L8a33b:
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
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	int3
	lea rax, [rip + get_pad_stick_values]
	jmp inside_434d7
	.size getTextHeight, . - getTextHeight
.endif

// Draws multiline text inside a mask.
.ifndef FROM_C_draw_overlay_text_9426c
	.section .text.draw_overlay_text_9426c,"ax",@progbits
	.globl draw_overlay_text_9426c
	.type draw_overlay_text_9426c,@function
draw_overlay_text_9426c:
	push rbp
	mov rbp, rsp
	xor ecx, ecx
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_94278
inside_94278:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 712
	mov ebx, ecx
	mov r14, rdx
	movaps xmmword ptr [rbp - 112], xmm2
	mov r15, rsi
	mov r13, rdi
	movaps xmmword ptr [rbp - 176], xmm1
	movaps xmmword ptr [rbp - 144], xmm0
	cmp byte ptr [rip + fonts_byte_3a64e8], 0
	je .L946a3
.L942b6:
	test r13, r13
	je .L94691
	test r15, r15
	je .L94691
	movaps xmm1, xmmword ptr [rbp - 176]
	insertps xmm1, dword ptr [rbp - 144], 16
	insertps xmm1, dword ptr [rbp - 112], 32
	insertps xmm1, dword ptr [r14], 48
	movaps xmm0, xmmword ptr [rip + block_16bde0]
	andps xmm1, xmm0
	movaps xmm2, xmmword ptr [rip + block_16b970]
	movaps xmm3, xmm1
	cmpeqps xmm3, xmm2
	cmpunordps xmm1, xmm2
	orps xmm1, xmm3
	movmskps eax, xmm1
	test eax, eax
	jne .L94691
	movss xmm1, dword ptr [r14 + 4]
	andps xmm1, xmm0
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	je .L94691
	movss xmm1, dword ptr [r14 + 8]
	andps xmm1, xmm0
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	je .L94691
	xorps xmm0, xmm0
	movaps xmm1, xmmword ptr [rbp - 112]
	ucomiss xmm1, xmm0
	jbe .L94691
	movss xmm0, dword ptr [r14 + 12]
	andps xmm0, xmmword ptr [rip + block_16bde0]
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L94691
	mov qword ptr [rbp - 120], r14
	mov dword ptr [rbp - 84], ebx
	movss xmm0, dword ptr [rip + fonts_int_16c9fc]
	mulss xmm0, dword ptr [rbp - 112]
	movss dword ptr [rbp - 48], xmm0
	xor ebx, ebx
	xor r14d, r14d
	mov qword ptr [rbp - 152], r15
.L9438c:
	mov rdx, r15
	sub rdx, r14
	jbe .L943a4
	lea rdi, [r14 + r13]
	mov esi, 10
	call snprintf
	jmp .L943a6
.L943a4:
	xor eax, eax
.L943a6:
	mov r12, rax
	sub r12, r13
	test rax, rax
	cmove r12, r15
	mov rax, r12
	sub rax, r14
	mov ecx, 511
	cmp rax, rcx
	cmovb rcx, rax
	mov r15, r13
	add r14, r13
	cmp rax, 512
	jb .L943f3
.L943d3:
	mov dl, byte ptr [r14 + rcx]
	and dl, -64
	cmp dl, -128
	jne .L943f3
	lea r13, [rcx - 1]
	cmp rcx, 1
	je .L943f6
	mov rcx, r13
	cmp r13, rax
	jb .L943d3
	jmp .L943f6
.L943f3:
	mov r13, rcx
.L943f6:
	lea rdi, [rbp - 704]
	mov rsi, r14
	mov rdx, r13
	call memcpy_import
	mov byte ptr [rbp + r13 - 704], 0
	cmp byte ptr [rbp - 704], 0
	mov r13, r15
	je .L94648
	lea rdi, [rbp - 704]
	movaps xmm0, xmmword ptr [rbp - 112]
	call get_scaled_text_width
	mov eax, dword ptr [rbp - 84]
	cmp eax, 2
	je .L9445a
	movaps xmm6, xmmword ptr [rbp - 144]
	cmp eax, 1
	jne .L94465
	movaps xmm6, xmm0
	mulss xmm6, dword ptr [rip + int_16c744]
	addss xmm6, dword ptr [rbp - 144]
	jmp .L94465
.L9445a:
	movaps xmm6, xmmword ptr [rbp - 144]
	subss xmm6, xmm0
.L94465:
	cmp byte ptr [rip + fonts_byte_3a6508], 0
	je .L94662
.L94472:
	mov eax, dword ptr [rip + int_3a63cc]
	test eax, eax
	je .L944a2
	cmp eax, 16
	mov ecx, 16
	cmovl ecx, eax
	movsxd rdx, ecx
	shl rdx, 4
	lea rsi, [rip + data_3a63e0]
	mov rcx, qword ptr [rdx + rsi - 16]
	movsd xmm1, qword ptr [rdx + rsi - 8]
	jmp .L944b6
.L944a2:
	movss xmm1, dword ptr [rip + int_1ed278]
.if GAME_VERSION == 1002
	.byte 0x66,0x0f,0x3a,0x21,0x0d,0xc8,0x8d,0x15,0x00,0x10
.else
	.byte 0x66,0x0f,0x3a,0x21,0x0d,0x98,0x8e,0x15,0x00,0x10
.endif
	xor ecx, ecx
.L944b6:
	xorps xmm7, xmm7
	cvtsi2ss xmm7, ebx
	movaps xmm3, xmmword ptr [rbp - 112]
	mulss xmm7, xmm3
	addss xmm7, dword ptr [rbp - 176]
	insertps xmm0, xmm7, 16
	movaps xmm2, xmm6
	insertps xmm2, xmm3, 16
	addps xmm2, xmm0
	mov qword ptr [rbp - 192], rcx
	movq xmm3, rcx
	movss xmm0, xmm6
	movdqa xmm4, xmm3
	maxps xmm4, xmm0
	cmpunordps xmm0, xmm0
	blendvps xmm4, xmm3, xmm0
	movlps qword ptr [rbp - 184], xmm1
	movaps xmm5, xmm1
	minps xmm5, xmm2
	movaps xmm0, xmm2
	cmpunordps xmm0, xmm2
	blendvps xmm5, xmm1, xmm0
	cmpnltps xmm4, xmm5
	unpcklps xmm4, xmm4
	movmskpd ecx, xmm4
	test ecx, ecx
	jne .L94648
	test eax, eax
	je .L945eb
	movshdup xmm0, xmm3
	cmpnleps xmm0, xmm7
	cmpnleps xmm3, xmm6
	orps xmm3, xmm0
	movd eax, xmm3
	cmpnleps xmm2, xmm1
	unpcklps xmm2, xmm2
	movmskpd ecx, xmm2
	or eax, ecx
	shr cl
	or al, cl
	test al, 1
	je .L945eb
	lea rdi, [rbp - 192]
	movaps xmmword ptr [rbp - 80], xmm6
	movaps xmmword ptr [rbp - 64], xmm7
	call begin_rounded_mask
	mov r14d, eax
	mov r13, qword ptr [rip + fonts_long_3a64e0]
	movaps xmm0, xmmword ptr [rbp - 80]
	divss xmm0, dword ptr [rip + int_1ed278]
	movaps xmmword ptr [rbp - 80], xmm0
	movss xmm0, dword ptr [rip + int_1ed27c]
	movaps xmm1, xmmword ptr [rbp - 64]
	divss xmm1, xmm0
	movaps xmmword ptr [rbp - 64], xmm1
	movss xmm1, dword ptr [rbp - 48]
	divss xmm1, xmm0
	movss dword ptr [rbp - 44], xmm1
	mov rdi, qword ptr [rbp - 120]
	call pack_float_color
	mov dword ptr [rsp + 32], eax
	mov dword ptr [rsp + 40], 0
	lea rcx, [rbp - 704]
	movaps xmm1, xmmword ptr [rbp - 80]
	movaps xmm2, xmmword ptr [rbp - 64]
	movss xmm3, dword ptr [rbp - 44]
	call r13
	mov r13, r15
	test r14b, r14b
	je .L94648
	call qword ptr [rip + fonts_long_3a6500]
	jmp .L94648
.L945eb:
	mov r14, qword ptr [rip + fonts_long_3a64e0]
	divss xmm6, dword ptr [rip + int_1ed278]
	movaps xmmword ptr [rbp - 80], xmm6
	movss xmm0, dword ptr [rip + int_1ed27c]
	divss xmm7, xmm0
	movaps xmmword ptr [rbp - 64], xmm7
	movss xmm1, dword ptr [rbp - 48]
	divss xmm1, xmm0
	movss dword ptr [rbp - 44], xmm1
	mov rdi, qword ptr [rbp - 120]
	call pack_float_color
	mov dword ptr [rsp + 32], eax
	mov dword ptr [rsp + 40], 0
	lea rcx, [rbp - 704]
	movaps xmm1, xmmword ptr [rbp - 80]
	movaps xmm2, xmmword ptr [rbp - 64]
	movss xmm3, dword ptr [rbp - 44]
	call r14
.L94648:
	inc ebx
	inc r12
	mov r14, r12
	mov r15, qword ptr [rbp - 152]
	cmp r12, r15
	jbe .L9438c
	jmp .L94691
.L94662:
	lea rdi, [rip + aEndmask]
	movaps xmmword ptr [rbp - 80], xmm6
	movaps xmmword ptr [rbp - 64], xmm0
	call find_script_api_function
	movaps xmm0, xmmword ptr [rbp - 64]
	movaps xmm6, xmmword ptr [rbp - 80]
	mov qword ptr [rip + fonts_long_3a6500], rax
	mov byte ptr [rip + fonts_byte_3a6508], 1
	jmp .L94472
.L94691:
	add rsp, 712
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L946a3:
	lea rdi, [rip + aDrawtext]
	call find_script_api_function
	mov qword ptr [rip + fonts_long_3a64e0], rax
	mov byte ptr [rip + fonts_byte_3a64e8], 1
	jmp .L942b6
	.size draw_overlay_text_9426c, . - draw_overlay_text_9426c
.endif

// Returns the width of a text.
.ifndef FROM_C_get_text_width
	.section .text.get_text_width,"ax",@progbits
	.globl get_text_width
	.type get_text_width,@function
get_text_width:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 12]
	mov dword ptr [rbx], 0
	mov rdx, rbx
	xor ecx, ecx
	call measure_text_size
	movss xmm0, dword ptr [rbx]
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_text_width, . - get_text_width
.endif

// Computes width and height of a multiline text.
.ifndef FROM_C_measure_text_size
	.section .text.measure_text_size,"ax",@progbits
	.globl measure_text_size
	.type measure_text_size,@function
measure_text_size:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 552
	movd dword ptr [rbp - 44], xmm0
	xor r13d, r13d
	xorps xmm1, xmm1
	test rdi, rdi
	je .L94846
	test rsi, rsi
	je .L94846
	mov r14, rdi
	movd xmm0, dword ptr [rbp - 44]
	movd eax, xmm0
	test eax, eax
	sets r8b
	mov edi, eax
	and edi, 2147483647
	add edi, 4286578688
	cmp edi, 2130706432
	setae dil
	or dil, r8b
	dec eax
	cmp eax, 8388607
	setae al
	test al, dil
	jne .L94846
	mov qword ptr [rbp - 64], rdx
	mov qword ptr [rbp - 72], rcx
	xor r13d, r13d
	xor ebx, ebx
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 80], r14
.L9476d:
	mov rdx, rsi
	sub rdx, rbx
	movss dword ptr [rbp - 48], xmm1
	jbe .L9478e
	lea rdi, [r14 + rbx]
	mov esi, 10
	call snprintf
	mov rsi, qword ptr [rbp - 56]
	jmp .L94790
.L9478e:
	xor eax, eax
.L94790:
	mov r12, rax
	sub r12, r14
	test rax, rax
	cmove r12, rsi
	mov rax, r12
	sub rax, rbx
	mov ecx, 511
	cmp rax, rcx
	cmovb rcx, rax
	add rbx, r14
	cmp rax, 512
	jb .L947d9
.L947ba:
	mov dl, byte ptr [rbx + rcx]
	and dl, -64
	cmp dl, -128
	jne .L947d9
	lea r14, [rcx - 1]
	cmp rcx, 1
	je .L947dc
	mov rcx, r14
	cmp r14, rax
	jb .L947ba
	jmp .L947dc
.L947d9:
	mov r14, rcx
.L947dc:
	lea r15, [rbp - 592]
	mov rdi, r15
	mov rsi, rbx
	mov rdx, r14
	call memcpy_import
	mov byte ptr [rbp + r14 - 592], 0
	inc r13d
	mov rdi, r15
	movss xmm0, dword ptr [rbp - 44]
	call get_scaled_text_width
	movss xmm3, dword ptr [rbp - 48]
	movaps xmm1, xmm3
	cmpunordss xmm1, xmm3
	movaps xmm2, xmm1
	andps xmm2, xmm0
	maxss xmm0, xmm3
	andnps xmm1, xmm0
	orps xmm1, xmm2
	inc r12
	mov rbx, r12
	mov rsi, qword ptr [rbp - 56]
	cmp r12, rsi
	mov r14, qword ptr [rbp - 80]
	jbe .L9476d
	mov rcx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 64]
.L94846:
	test rdx, rdx
	je .L9484f
	movss dword ptr [rdx], xmm1
.L9484f:
	test rcx, rcx
	je .L9486e
	pxor xmm0, xmm0
	test r13d, r13d
	je .L9486a
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r13d
	mulss xmm0, dword ptr [rbp - 44]
.L9486a:
	movd dword ptr [rcx], xmm0
.L9486e:
	add rsp, 552
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size measure_text_size, . - measure_text_size
.endif

// Returns a text's width in pixels through getTextWidth.
.ifndef FROM_C_get_scaled_text_width
	.section .text.get_scaled_text_width,"ax",@progbits
	.globl get_scaled_text_width
	.type get_scaled_text_width,@function
get_scaled_text_width:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	cmp byte ptr [rip + fonts_byte_3a64f8], 1
	jne .L94bae
	mov rax, qword ptr [rip + fonts_long_3a64f0]
.L94b87:
	mulss xmm0, dword ptr [rip + fonts_int_16c9fc]
	divss xmm0, dword ptr [rip + int_1ed27c]
	mov rcx, rbx
	movaps xmm1, xmm0
	call rax
	mulss xmm0, dword ptr [rip + int_1ed278]
	add rsp, 40
	pop rbx
	pop rbp
	ret
.L94bae:
	lea rdi, [rip + aGettextwidth]
	movss dword ptr [rbp - 12], xmm0
	call find_script_api_function
	movss xmm0, dword ptr [rbp - 12]
	mov qword ptr [rip + fonts_long_3a64f0], rax
	mov byte ptr [rip + fonts_byte_3a64f8], 1
	jmp .L94b87
	.size get_scaled_text_width, . - get_scaled_text_width
.endif

// Adds up the advance widths of a wide string for a font.
.ifndef FROM_C_measure_text_width
	.section .text.measure_text_width,"ax",@progbits
	.globl measure_text_width
	.type measure_text_width,@function
measure_text_width:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 712
	mov rbx, rdx
	mov r14d, esi
	mov r15, rdi
	lea rdi, [rbp - 744]
	mov rsi, rdx
	call init_text_rasterizer
	test r14d, r14d
	jle .Lc0de6
	xor eax, eax
	xorps xmm0, xmm0
	movss dword ptr [rbp - 44], xmm0
	lea r13, [rip + data_16d2d0]
.Lc0d69:
	lea r12d, [rax + 1]
	movsxd rcx, eax
	movzx edi, word ptr [r15 + 2*rcx]
	lea ecx, [rdi - 55296]
	cmp ecx, 1023
	ja .Lc0db2
	cmp r12d, r14d
	jge .Lc0db2
	movsxd rdx, r12d
	movzx edx, word ptr [r15 + 2*rdx]
	mov esi, edx
	and esi, 64512
	cmp esi, 56320
	jne .Lc0db2
	shl ecx, 10
	add eax, 2
	lea edi, [rcx + rdx]
	add edi, 9216
	mov r12d, eax
.Lc0db2:
	lea rsi, [rbp - 744]
	call measure_glyph_advance
	xor eax, eax
	cmp byte ptr [rbx + 12], 0
	sete al
	mulss xmm0, dword ptr [r13 + 4*rax]
	movss xmm1, dword ptr [rbp - 44]
	addss xmm1, xmm0
	movss dword ptr [rbp - 44], xmm1
	mov eax, r12d
	cmp r12d, r14d
	jl .Lc0d69
	jmp .Lc0dee
.Lc0de6:
	xorps xmm0, xmm0
	movss dword ptr [rbp - 44], xmm0
.Lc0dee:
	lea rdi, [rbp - 744]
	call destroy_text_rasterizer
	movss xmm0, dword ptr [rbp - 44]
	add rsp, 712
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size measure_text_width, . - measure_text_width
.endif

// Renders the glyphs of a wide string into bitmap pixels.
.ifndef FROM_C_draw_text_into_bitmap
	.section .text.draw_text_into_bitmap,"ax",@progbits
	.globl draw_text_into_bitmap
	.type draw_text_into_bitmap,@function
draw_text_into_bitmap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 824
	mov qword ptr [rbp - 56], r9
	mov dword ptr [rbp - 48], r8d
	mov qword ptr [rbp - 88], rcx
	mov dword ptr [rbp - 60], edx
	movss dword ptr [rbp - 44], xmm0
	mov r13, rsi
	mov qword ptr [rbp - 80], rdi
	mov rdi, qword ptr [rsi]
	test rdi, rdi
	je .Lc0e58
	call get_font_object
	test rax, rax
	je .Lc0e58
	mov rsi, qword ptr [r13]
	jmp .Lc0e5f
.Lc0e58:
	lea rsi, [rip + data_1f2c88]
.Lc0e5f:
	lea rdi, [rbp - 856]
	mov qword ptr [rbp - 72], rsi
	call init_text_rasterizer
	cmp byte ptr [r13 + 20], 0
	je .Lc0fbf
	mov rdi, qword ptr [rbp - 88]
	mov esi, dword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 72]
	mov rdx, rbx
	call measure_text_width
	movss xmm1, dword ptr [rbx + 4]
	mulss xmm1, dword ptr [rip + int_16c5f0]
	roundss xmm1, xmm1, 10
	cvttss2si r8d, xmm1
	mov ecx, dword ptr [rbp - 60]
	add r8d, ecx
	mov rax, qword ptr [rbp - 56]
	mov edi, dword ptr [rax + 4]
	cmp edi, ecx
	mov eax, ecx
	cmovg eax, edi
	cmp eax, r8d
	jge .Lc0fbf
	mov rcx, qword ptr [rbp - 56]
	mov r11d, dword ptr [rcx + 12]
	cmp eax, r11d
	jge .Lc0fbf
	movss xmm1, dword ptr [rbp - 44]
	addss xmm0, xmm1
	roundss xmm0, xmm0, 10
	cvttss2si eax, xmm0
	xorps xmm0, xmm0
	roundss xmm0, xmm1, 9
	cvttss2si ecx, xmm0
	mov rdx, qword ptr [rbp - 80]
	mov rdx, qword ptr [rdx]
	movsxd rsi, eax
	mov r9d, dword ptr [rbp - 60]
	cmp edi, r9d
	cmovle edi, r9d
	movsxd rdi, edi
	movsxd r8, r8d
	mov r9, qword ptr [rbp - 56]
	mov r14d, dword ptr [r9 + 8]
	lea r9, [4*rdi]
	mov r10d, 255
	movss xmm1, dword ptr [rbp - 44]
.Lc0f29:
	mov rbx, qword ptr [rbp - 56]
	mov ebx, dword ptr [rbx]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ebx
	ucomiss xmm1, xmm0
	cmova ebx, ecx
	cmp ebx, eax
	jge .Lc0fa7
	cmp ebx, r14d
	jge .Lc0fa7
	movsxd r11, ebx
	inc r11
.Lc0f4b:
	mov ebx, dword ptr [r13 + 12]
	mov r14d, ebx
	and r14d, r10d
	shl r14d, 16
	mov r15d, ebx
	and r15d, 65280
	or r15d, r14d
	shr ebx, 16
	and ebx, r10d
	or ebx, r15d
	mov r14, qword ptr [rbp - 80]
	movsxd r14, dword ptr [r14 + 16]
	imul r14, r9
	add r14, rdx
	mov dword ptr [r14 + 4*r11 - 4], ebx
	mov rbx, qword ptr [rbp - 56]
	mov r14d, dword ptr [rbx + 8]
	cmp r11, rsi
	jge .Lc0f9f
	lea rbx, [r11 + 1]
	movsxd r15, r14d
	cmp r11, r15
	mov r11, rbx
	jl .Lc0f4b
.Lc0f9f:
	mov r11, qword ptr [rbp - 56]
	mov r11d, dword ptr [r11 + 12]
.Lc0fa7:
	inc rdi
	cmp rdi, r8
	jge .Lc0fbf
	add r9, 4
	movsxd rbx, r11d
	cmp rdi, rbx
	jl .Lc0f29
.Lc0fbf:
	call get_glyph_cache
	cmp dword ptr [rbp - 48], 0
	mov rbx, qword ptr [rbp - 56]
	jle .Lc127d
	xor eax, eax
	mov r15d, 255
	mov qword ptr [rbp - 112], r13
.Lc0fde:
	lea r8d, [rax + 1]
	movsxd rcx, eax
	mov rdx, qword ptr [rbp - 88]
	movzx edi, word ptr [rdx + 2*rcx]
	lea ecx, [rdi - 55296]
	cmp ecx, 1023
	ja .Lc102e
	cmp r8d, dword ptr [rbp - 48]
	jge .Lc102e
	movsxd rdx, r8d
	mov rsi, qword ptr [rbp - 88]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, edx
	and esi, 64512
	cmp esi, 56320
	jne .Lc102e
	shl ecx, 10
	add eax, 2
	lea edi, [rcx + rdx]
	add edi, 9216
	mov r8d, eax
.Lc102e:
	mov qword ptr [rbp - 104], r8
	xor eax, eax
	mov rcx, qword ptr [rbp - 72]
	cmp byte ptr [rcx + 12], 0
	sete al
	lea rcx, [rip + data_16d2d0]
	movss xmm0, dword ptr [rcx + 4*rax]
	mov qword ptr [rbp - 96], rdi
	lea rsi, [rbp - 856]
	movss xmm1, dword ptr [rip + int_16c594]
	movss xmm2, dword ptr [rbp - 44]
	call get_font_for_weight
	test rax, rax
	je .Lc1234
	mov rcx, qword ptr [rbp - 72]
	movss xmm0, dword ptr [rcx + 4]
	mulss xmm0, dword ptr [rip + int_16c6f4]
	addss xmm0, dword ptr [rip + int_16c700]
	mov ecx, dword ptr [rax + 12]
	test ecx, ecx
	jle .Lc1234
	xorps xmm1, xmm1
	roundss xmm1, dword ptr [rbp - 44], 9
	cvttss2si edx, xmm1
	mov qword ptr [rbp - 160], rdx
	roundss xmm0, xmm0, 9
	cvttss2si r8d, xmm0
	add r8d, dword ptr [rbp - 60]
	mov edi, dword ptr [r13 + 8]
	mov edx, edi
	and edx, r15d
	shl edx, 16
	mov esi, edi
	and esi, 65280
	or esi, edx
	shr edi, 16
	and edi, r15d
	or edi, esi
	mov rdx, qword ptr [rbp - 72]
	mov sil, byte ptr [rdx + 13]
	mov r9, qword ptr [rax + 16]
	xor r10d, r10d
	mov qword ptr [rbp - 120], r8
	mov qword ptr [rbp - 128], r9
.Lc10ee:
	lea edx, [r8 + r10]
	add edx, dword ptr [rax + 4]
	cmp edx, dword ptr [rbx + 4]
	jl .Lc1225
	cmp edx, dword ptr [rbx + 12]
	jge .Lc1225
	mov r12d, dword ptr [rax + 8]
	test r12d, r12d
	jle .Lc1225
	mov rcx, qword ptr [rbp - 80]
	mov rcx, qword ptr [rcx]
	mov qword ptr [rbp - 144], rcx
	movsxd rcx, edx
	mov qword ptr [rbp - 136], rcx
	xor r13d, r13d
	mov qword ptr [rbp - 152], r10
.Lc1136:
	movsxd rcx, r12d
	mov rdx, r10
	imul rdx, rcx
	add rdx, r9
	movzx edx, byte ptr [r13 + rdx]
	test dl, dl
	mov r14d, 0
	cmovs r14d, r15d
	test sil, sil
	cmove r14d, edx
	test r14d, r14d
	je .Lc120e
	mov rdx, qword ptr [rbp - 160]
	add edx, r13d
	add edx, dword ptr [rax]
	cmp edx, dword ptr [rbx]
	jl .Lc120e
	cmp edx, dword ptr [rbx + 8]
	jge .Lc120e
	mov r10d, esi
	mov rcx, qword ptr [rbp - 80]
	movsxd rcx, dword ptr [rcx + 16]
	imul rcx, qword ptr [rbp - 136]
	movsxd r12, edx
	mov rdx, qword ptr [rbp - 144]
	lea rbx, [rdx + 4*rcx]
	mov r11d, dword ptr [rbx + 4*r12]
	mov esi, r14d
	xor esi, 255
	xor edx, edx
	mov ecx, 4294967288
.Lc11b7:
	add ecx, 8
	mov r8d, r11d
	shr r8d, cl
	and r8d, r15d
	imul r8d, esi
	mov r9d, edi
	shr r9d, cl
	and r9d, r15d
	imul r9d, r14d
	add r8d, r9d
	add r8d, 127
	imul r8, r8, 16843010
	shr r8, 32
	shl r8d, cl
	or edx, r8d
	cmp ecx, 16
	jb .Lc11b7
	mov dword ptr [rbx + 4*r12], edx
	mov r12d, dword ptr [rax + 8]
	movsxd rcx, r12d
	mov rbx, qword ptr [rbp - 56]
	mov esi, r10d
	mov r9, qword ptr [rbp - 128]
	mov r10, qword ptr [rbp - 152]
.Lc120e:
	inc r13
	cmp r13, rcx
	jl .Lc1136
	mov ecx, dword ptr [rax + 12]
	mov r13, qword ptr [rbp - 112]
	mov r8, qword ptr [rbp - 120]
.Lc1225:
	inc r10
	movsxd rdx, ecx
	cmp r10, rdx
	jl .Lc10ee
.Lc1234:
	mov rdi, qword ptr [rbp - 96]
	lea rsi, [rbp - 856]
	call measure_glyph_advance
	xor eax, eax
	mov rcx, qword ptr [rbp - 72]
	cmp byte ptr [rcx + 12], 0
	sete al
	lea rcx, [rip + data_16d2d0]
	mulss xmm0, dword ptr [rcx + 4*rax]
	movss xmm1, dword ptr [rbp - 44]
	addss xmm1, xmm0
	movss dword ptr [rbp - 44], xmm1
	call yield_if_running_too_long
	mov rax, qword ptr [rbp - 104]
	cmp eax, dword ptr [rbp - 48]
	jl .Lc0fde
.Lc127d:
	lea rdi, [rbp - 856]
	call destroy_text_rasterizer
	add rsp, 824
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_text_into_bitmap, . - draw_text_into_bitmap
.endif

// Fills a glyph rendering state from a font's settings.
.ifndef FROM_C_init_text_rasterizer
	.section .text.init_text_rasterizer,"ax",@progbits
	.globl init_text_rasterizer
	.type init_text_rasterizer,@function
init_text_rasterizer:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	xor ecx, ecx
	mov dword ptr [rdi], ecx
	mov qword ptr [rdi + 8], rcx
	mov dword ptr [rdi + 15], ecx
	mov byte ptr [rdi + 19], -1
	movsd xmm0, qword ptr [rip + long_16b980]
	movsd qword ptr [rdi + 24], xmm0
	mov byte ptr [rdi + 32], cl
	mov dword ptr [rdi + 36], ecx
	mov byte ptr [rdi + 40], cl
	mov dword ptr [rdi + 41], 2
	mov dl, 1
	mov byte ptr [rdi + 45], dl
	mov qword ptr [rdi + 56], rcx
	mov byte ptr [rdi + 64], cl
	mov qword ptr [rdi + 68], rcx
	mov byte ptr [rdi + 76], cl
	mov qword ptr [rdi + 80], rcx
	mov byte ptr [rdi + 88], cl
	mov byte ptr [rdi + 100], cl
	mov qword ptr [rdi + 92], rcx
	mov byte ptr [rdi + 112], cl
	mov qword ptr [rdi + 104], rcx
	mov qword ptr [rdi + 116], rcx
	mov byte ptr [rdi + 124], cl
	mov word ptr [rdi + 128], 0
	mov byte ptr [rdi + 130], cl
	mov qword ptr [rdi + 132], rcx
	mov dword ptr [rdi + 46], ecx
	mov dword ptr [rdi + 49], ecx
	mov byte ptr [rdi + 140], dl
	mov qword ptr [rdi + 144], rcx
	mov byte ptr [rdi + 152], dl
	mov qword ptr [rdi + 156], rcx
	mov byte ptr [rdi + 164], dl
	mov qword ptr [rdi + 168], rcx
	mov byte ptr [rdi + 176], dl
	mov qword ptr [rdi + 180], rcx
	mov byte ptr [rdi + 188], dl
	mov qword ptr [rdi + 192], rcx
	mov byte ptr [rdi + 200], dl
	mov qword ptr [rdi + 204], rcx
	mov byte ptr [rdi + 212], dl
	mov qword ptr [rdi + 216], rcx
	mov byte ptr [rdi + 224], dl
	mov byte ptr [rdi + 236], cl
	mov qword ptr [rdi + 228], rcx
	mov byte ptr [rdi + 248], cl
	mov qword ptr [rdi + 240], rcx
	mov byte ptr [rdi + 260], cl
	mov qword ptr [rdi + 252], rcx
	mov byte ptr [rdi + 272], cl
	mov qword ptr [rdi + 264], rcx
	movaps xmm0, xmmword ptr [rip + block_16b830]
	movups xmmword ptr [rdi + 276], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 292], xmm0
	movabs rdi, 72340172821233664
	mov qword ptr [rax + 308], rdi
	mov qword ptr [rax + 316], rcx
	mov byte ptr [rax + 324], dl
	mov qword ptr [rax + 328], rcx
	mov byte ptr [rax + 336], dl
	mov qword ptr [rax + 340], rcx
	mov byte ptr [rax + 348], dl
	mov qword ptr [rax + 352], rcx
	mov byte ptr [rax + 360], dl
	movups xmmword ptr [rax + 364], xmm0
	movups xmmword ptr [rax + 416], xmm0
	movups xmmword ptr [rax + 400], xmm0
	movups xmmword ptr [rax + 384], xmm0
	mov dword ptr [rax + 432], 1065353216
	mov byte ptr [rax + 444], cl
	mov qword ptr [rax + 436], rcx
	mov byte ptr [rax + 480], cl
	movups xmmword ptr [rax + 464], xmm0
	movups xmmword ptr [rax + 448], xmm0
	movsd xmm1, qword ptr [rip + block_16c170]
	movsd qword ptr [rax + 484], xmm1
	mov qword ptr [rax + 492], rcx
	mov byte ptr [rax + 500], cl
	mov byte ptr [rax + 504], cl
	mov qword ptr [rax + 508], rcx
	mov qword ptr [rax + 568], rcx
	movups xmmword ptr [rax + 552], xmm0
	movups xmmword ptr [rax + 536], xmm0
	movups xmmword ptr [rax + 520], xmm0
	movaps xmm1, xmmword ptr [rip + block_16bba0]
	movups xmmword ptr [rax + 576], xmm1
	mov dword ptr [rax + 592], ecx
	mov byte ptr [rax + 596], cl
	mov dword ptr [rax + 600], ecx
	mov byte ptr [rax + 604], cl
	mov byte ptr [rax + 616], cl
	mov qword ptr [rax + 608], rcx
	movups xmmword ptr [rax + 633], xmm0
	movups xmmword ptr [rax + 624], xmm0
	mov qword ptr [rax + 687], rcx
	movups xmmword ptr [rax + 672], xmm0
	movups xmmword ptr [rax + 656], xmm0
	movss xmm0, dword ptr [rsi + 4]
	movss dword ptr [rax + 20], xmm0
	movzx ecx, word ptr [rsi + 8]
	mov word ptr [rax + 34], cx
	mov cl, byte ptr [rsi + 10]
	mov byte ptr [rax + 37], cl
	mov cl, byte ptr [rsi + 11]
	mov byte ptr [rax + 38], cl
	pop rbp
	ret
	.size init_text_rasterizer, . - init_text_rasterizer
.endif

// Frees the buffers and caches of a glyph rendering state.
.ifndef FROM_C_destroy_text_rasterizer
	.section .text.destroy_text_rasterizer,"ax",@progbits
	.globl destroy_text_rasterizer
	.type destroy_text_rasterizer,@function
destroy_text_rasterizer:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 656]
	test rdi, rdi
	je .Lc152f
	mov qword ptr [rbx + 664], rdi
	call operator_delete
.Lc152f:
	test byte ptr [rbx + 624], 1
	je .Lc1544
	mov rdi, qword ptr [rbx + 640]
	call operator_delete
.Lc1544:
	mov rdi, qword ptr [rbx + 544]
	test rdi, rdi
	je .Lc155c
	mov qword ptr [rbx + 552], rdi
	call operator_delete
.Lc155c:
	mov rdi, qword ptr [rbx + 520]
	test rdi, rdi
	je .Lc1574
	mov qword ptr [rbx + 528], rdi
	call operator_delete
.Lc1574:
	mov rdi, qword ptr [rbx + 448]
	test rdi, rdi
	je .Lc158c
	mov qword ptr [rbx + 456], rdi
	call operator_delete
.Lc158c:
	mov rdi, qword ptr [rbx + 408]
	test rdi, rdi
	je .Lc15a4
	mov qword ptr [rbx + 416], rdi
	call operator_delete
.Lc15a4:
	lea rax, [rbx + 384]
	lea rdi, [rbp - 16]
	mov qword ptr [rdi], rax
	call free_glyph_entry_list
	add rbx, 8
	mov rdi, rbx
	call release_shared_font_data
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size destroy_text_rasterizer, . - destroy_text_rasterizer
.endif

// Drops a reference to shared font data and frees it at zero.
.ifndef FROM_C_release_shared_font_data
	.section .text.release_shared_font_data,"ax",@progbits
	.globl release_shared_font_data
	.type release_shared_font_data,@function
release_shared_font_data:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi]
	test rbx, rbx
	je .Lc15dc
	dec dword ptr [rbx]
	je .Lc15e3
.Lc15dc:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lc15e3:
	lea rdi, [rbx + 8]
	call destroy_glyph_cache
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
	.size release_shared_font_data, . - release_shared_font_data
.endif

// Destroys all entries of a glyph list and frees it.
.ifndef FROM_C_free_glyph_entry_list
	.section .text.free_glyph_entry_list,"ax",@progbits
	.globl free_glyph_entry_list
	.type free_glyph_entry_list,@function
free_glyph_entry_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, qword ptr [rdi]
	mov r13, qword ptr [r12]
	test r13, r13
	je .Lc165b
	mov rbx, rdi
	mov r14, qword ptr [r12 + 8]
	mov rdi, r13
	cmp r14, r13
	je .Lc1643
	lea r15, [r12 + 16]
.Lc1629:
	add r14, -112
	mov rdi, r15
	mov rsi, r14
	call destroy_glyph_entry
	cmp r14, r13
	jne .Lc1629
	mov rax, qword ptr [rbx]
	mov rdi, qword ptr [rax]
.Lc1643:
	mov qword ptr [r12 + 8], r13
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp operator_delete
.Lc165b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size free_glyph_entry_list, . - free_glyph_entry_list
.endif

// Frees the buffers of one glyph entry.
.ifndef FROM_C_destroy_glyph_entry
	.section .text.destroy_glyph_entry,"ax",@progbits
	.globl destroy_glyph_entry
	.type destroy_glyph_entry,@function
destroy_glyph_entry:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	test byte ptr [rsi + 32], 1
	je .Lc1682
	mov rdi, qword ptr [rbx + 48]
	call operator_delete
.Lc1682:
	mov rdi, qword ptr [rbx]
	test rdi, rdi
	je .Lc1699
	mov qword ptr [rbx + 8], rdi
	add rsp, 8
	pop rbx
	pop rbp
	jmp operator_delete
.Lc1699:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size destroy_glyph_entry, . - destroy_glyph_entry
.endif

// Frees a glyph cache's nodes and bucket array.
.ifndef FROM_C_destroy_glyph_cache
	.section .text.destroy_glyph_cache,"ax",@progbits
	.globl destroy_glyph_cache
	.type destroy_glyph_cache,@function
destroy_glyph_cache:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rsi, qword ptr [rdi + 16]
	call free_glyph_cache_nodes
	mov rdi, qword ptr [rbx]
	mov qword ptr [rbx], 0
	add rsp, 8
	test rdi, rdi
	je .Lc16cc
	pop rbx
	pop rbp
	jmp operator_delete
.Lc16cc:
	pop rbx
	pop rbp
	ret
	int3
	.size destroy_glyph_cache, . - destroy_glyph_cache
.endif

// Walks the linked cache nodes and frees each.
.ifndef FROM_C_free_glyph_cache_nodes
	.section .text.free_glyph_cache_nodes,"ax",@progbits
	.globl free_glyph_cache_nodes
	.type free_glyph_cache_nodes,@function
free_glyph_cache_nodes:
	test rsi, rsi
	je .Lc1705
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
.Lc16df:
	mov r14, qword ptr [rbx]
	test byte ptr [rbx + 24], 1
	je .Lc16f1
	mov rdi, qword ptr [rbx + 40]
	call operator_delete
.Lc16f1:
	mov rdi, rbx
	call operator_delete
	mov rbx, r14
	test r14, r14
	jne .Lc16df
	pop rbx
	pop r14
	pop rbp
.Lc1705:
	ret
	.size free_glyph_cache_nodes, . - free_glyph_cache_nodes
.endif

// Loads the built-in fonts once.
.ifndef FROM_C_ensure_font_weights_loaded
	.section .text.ensure_font_weights_loaded,"ax",@progbits
	.globl ensure_font_weights_loaded
	.type ensure_font_weights_loaded,@function
ensure_font_weights_loaded:
	cmp byte ptr [rip + fonts_byte_3d82cb], 0
	.byte 0x74,0x01
	ret
	.size ensure_font_weights_loaded, . - ensure_font_weights_loaded
.endif

// Registers the built-in fonts for weights 400, 600 and 700.
.ifndef FROM_C_load_built_in_font_weights
	.section .text.load_built_in_font_weights,"ax",@progbits
	.globl load_built_in_font_weights
	.type load_built_in_font_weights,@function
load_built_in_font_weights:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + fonts_byte_3d82cb], 1
	mov rsi, qword ptr [rip + fonts_long_1bd4c8]
	mov edi, 400
	call stbtt_InitFont
	mov rsi, qword ptr [rip + fonts_long_1bd4b8]
	mov edi, 600
	call stbtt_InitFont
	mov rsi, qword ptr [rip + fonts_long_1bd4c0]
	mov edi, 700
	pop rbp
	jmp stbtt_InitFont
	.size load_built_in_font_weights, . - load_built_in_font_weights
.endif

// Copy constructor of the glyph rendering state.
.ifndef FROM_C_copy_text_rasterizer
	.section .text.copy_text_rasterizer,"ax",@progbits
	.globl copy_text_rasterizer
	.type copy_text_rasterizer,@function
copy_text_rasterizer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	mov rbx, rdi
	mov eax, dword ptr [rsi]
	mov dword ptr [rdi], eax
	mov rax, qword ptr [rsi + 8]
	mov qword ptr [rdi + 8], rax
	test rax, rax
	je .Lc9bfe
	inc dword ptr [rax]
.Lc9bfe:
	lea rdi, [rbx + 16]
	lea rsi, [r14 + 16]
	mov edx, 364
	call memcpy_import
	lea rdi, [rbx + 384]
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 384], xmm0
	mov qword ptr [rbx + 400], 0
	mov rsi, qword ptr [r14 + 384]
	mov rdx, qword ptr [r14 + 392]
	mov rax, rdx
	sub rax, rsi
	sar rax, 4
	movabs rcx, 7905747460161236407
	imul rcx, rax
	call construct_glyph_entry_vector
	mov esi, 408
	lea rdi, [rbx + rsi]
	add rsi, r14
	call copy_vector_24_byte_items
	mov rax, qword ptr [r14 + 432]
	mov rcx, qword ptr [r14 + 437]
	mov qword ptr [rbx + 437], rcx
	mov qword ptr [rbx + 432], rax
	mov esi, 448
	lea rdi, [rbx + rsi]
	add rsi, r14
	call copy_vector_28_byte_items
	movups xmm0, xmmword ptr [r14 + 472]
	movups xmm1, xmmword ptr [r14 + 488]
	movups xmm2, xmmword ptr [r14 + 500]
	movups xmmword ptr [rbx + 500], xmm2
	movups xmmword ptr [rbx + 488], xmm1
	movups xmmword ptr [rbx + 472], xmm0
	mov esi, 520
	lea rdi, [rbx + rsi]
	add rsi, r14
	call copy_vector_20_byte_items
	mov esi, 544
	lea rdi, [rbx + rsi]
	add rsi, r14
	call copy_vector_20_byte_items
	mov al, byte ptr [r14 + 616]
	mov byte ptr [rbx + 616], al
	movups xmm0, xmmword ptr [r14 + 568]
	movups xmm1, xmmword ptr [r14 + 584]
	movups xmm2, xmmword ptr [r14 + 600]
	movups xmmword ptr [rbx + 600], xmm2
	movups xmmword ptr [rbx + 584], xmm1
	movups xmmword ptr [rbx + 568], xmm0
	mov eax, 624
	lea rdi, [rbx + rax]
	test byte ptr [r14 + 624], 1
	jne .Lc9d44
	add rax, r14
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rdi + 16], rcx
	movups xmm0, xmmword ptr [rax]
	movups xmmword ptr [rdi], xmm0
	jmp .Lc9d57
.Lc9d44:
	mov rdx, qword ptr [r14 + 632]
	mov rsi, qword ptr [r14 + 640]
	call basic_string_init
.Lc9d57:
	mov al, byte ptr [r14 + 648]
	mov byte ptr [rbx + 648], al
	mov esi, 656
	lea rdi, [rbx + rsi]
	add rsi, r14
	call copy_vector_12_byte_items
	mov rax, qword ptr [r14 + 680]
	mov rcx, qword ptr [r14 + 687]
	mov qword ptr [rbx + 687], rcx
	mov qword ptr [rbx + 680], rax
	pop rbx
	pop r14
	pop rbp
	ret
	.size copy_text_rasterizer, . - copy_text_rasterizer
.endif

// Builds a vector of 112-byte glyph entries when the count is not zero.
.ifndef FROM_C_construct_glyph_entry_vector
	.section .text.construct_glyph_entry_vector,"ax",@progbits
	.globl construct_glyph_entry_vector
	.type construct_glyph_entry_vector,@function
construct_glyph_entry_vector:
	test rcx, rcx
	.byte 0x74,0x59
	.size construct_glyph_entry_vector, . - construct_glyph_entry_vector
.endif

// Reserves room and copy-constructs a range of glyph entries.
.ifndef FROM_C_copy_glyph_entry_range
	.section .text.copy_glyph_entry_range,"ax",@progbits
	.globl copy_glyph_entry_range
	.type copy_glyph_entry_range,@function
copy_glyph_entry_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdx
	mov r15, rsi
	mov rbx, rdi
	mov rsi, rcx
	call reserve_glyph_entry_vector
	mov r12, qword ptr [rbx + 8]
	cmp r15, r14
	je .Lc9f74
	lea r13, [rbx + 16]
.Lc9f59:
	mov rdi, r13
	mov rsi, r12
	mov rdx, r15
	call copy_glyph_entry
	add r15, 112
	add r12, 112
	cmp r15, r14
	jne .Lc9f59
.Lc9f74:
	mov qword ptr [rbx + 8], r12
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_c9f86
inside_c9f86:
	ret
	int3
	.size copy_glyph_entry_range, . - copy_glyph_entry_range
.endif

// Copy constructs one glyph entry with its point list and name.
.ifndef FROM_C_copy_glyph_entry
	.section .text.copy_glyph_entry,"ax",@progbits
	.globl copy_glyph_entry
	.type copy_glyph_entry,@function
copy_glyph_entry:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdx
	mov rbx, rsi
	mov rdi, rsi
	mov rsi, rdx
	call copy_vector_16_byte_items
	mov eax, dword ptr [r14 + 24]
	mov dword ptr [rbx + 24], eax
	mov al, byte ptr [r14 + 28]
	mov byte ptr [rbx + 28], al
	lea rdi, [rbx + 32]
	test byte ptr [r14 + 32], 1
	jne .Lca04f
	lea rax, [r14 + 32]
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rdi + 16], rcx
	movups xmm0, xmmword ptr [rax]
	movups xmmword ptr [rdi], xmm0
	jmp .Lca05c
.Lca04f:
	mov rdx, qword ptr [r14 + 40]
	mov rsi, qword ptr [r14 + 48]
	call basic_string_init
.Lca05c:
	movzx eax, word ptr [r14 + 104]
	mov word ptr [rbx + 104], ax
	movups xmm0, xmmword ptr [r14 + 56]
	movups xmm1, xmmword ptr [r14 + 72]
	movups xmm2, xmmword ptr [r14 + 88]
	movups xmmword ptr [rbx + 88], xmm2
	movups xmmword ptr [rbx + 72], xmm1
	movups xmmword ptr [rbx + 56], xmm0
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	.size copy_glyph_entry, . - copy_glyph_entry
.endif

// Parses a signed decimal number with exponent from path text.
.ifndef FROM_C_parse_svg_number
	.section .text.parse_svg_number,"ax",@progbits
	.globl parse_svg_number
	.type parse_svg_number,@function
parse_svg_number:
	mov r8, qword ptr [rdi]
	movzx r9d, byte ptr [r8]
	cmp r9d, 45
	je .L122033
	cmp r9d, 43
	jne .L122045
.L122033:
	cmp r9b, 45
	movzx r9d, byte ptr [r8 + 1]
	lea r8, [r8 + 1]
	sete al
	jmp .L122047
.L122045:
	xor eax, eax
.L122047:
	push rbp
	push rbx
	lea ecx, [r9 - 48]
	vxorpd xmm0, xmm0, xmm0
	cmp cl, 9
	ja .L122094
	vmovsd xmm1, qword ptr [rip + long_16d188]
	mov rdx, r8
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L122070:
	add r9b, -48
	movsx ecx, r9b
	movzx r9d, byte ptr [rdx + 1]
	inc rdx
	vcvtsi2sd xmm2, xmm3, ecx
	vfmadd132sd xmm0, xmm2, xmm1
	lea ecx, [r9 - 48]
	cmp cl, 10
	jb .L122070
	jmp .L122097
.L122094:
	mov rdx, r8
.L122097:
	mov rcx, rdx
	sub rcx, r8
	cmp r9b, 46
	jne .L1220fb
	movzx r8d, byte ptr [rdx + 1]
	lea r9d, [r8 - 48]
	cmp r9b, 9
	ja .L1220fb
	vmovsd xmm1, qword ptr [rip + fonts_long_16d1a0]
	vmovsd xmm2, qword ptr [rip + long_16d188]
	inc rdx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1220d0:
	add r8b, -48
	inc rcx
	movsx r8d, r8b
	vcvtsi2sd xmm3, xmm4, r8d
	movzx r8d, byte ptr [rdx + 1]
	inc rdx
	vfmadd231sd xmm0, xmm1, xmm3
	vdivsd xmm1, xmm1, xmm2
	lea r9d, [r8 - 48]
	cmp r9b, 10
	jb .L1220d0
.L1220fb:
	test rcx, rcx
	je .L1221ed
	movzx r8d, byte ptr [rdx]
	or r8d, 32
	cmp r8d, 101
	jne .L1221d6
	movzx r8d, byte ptr [rdx + 1]
	lea r9d, [r8 - 48]
	cmp r9b, 10
	jae .L1221ab
.L122129:
	xor r10d, r10d
	cmp r8b, 45
	sete r10b
	lea r9, [r10 + rdx + 1]
	movzx edx, byte ptr [r10 + rdx + 1]
	lea r10d, [rdx - 48]
	cmp r10b, 9
	.byte 0x0f,0x87,0x79,0x00,0x00,0x00
	xor ebx, ebx
	nop
.L122150:
	add dl, -48
	mov r10d, ebx
	movzx r11d, dl
	movzx edx, byte ptr [r9 + 1]
	lea ebx, [r10 + 4*r10]
	inc r9
	lea ebx, [r11 + 2*rbx]
	lea ebp, [rdx - 48]
	cmp bpl, 10
	jb .L122150
	test ebx, ebx
	jle .L1221c6
	vmovsd xmm1, qword ptr [rip + long_16d188]
	lea edx, [r10 + 4*r10]
	lea edx, [r11 + 2*rdx + 1]
	jmp .L12219b
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L122190:
	dec edx
	vmovapd xmm0, xmm2
	cmp edx, 1
	jbe .L1221cf
.L12219b:
	vmulsd xmm2, xmm0, xmm1
	cmp r8b, 45
	jne .L122190
	vdivsd xmm2, xmm0, xmm1
	jmp .L122190
.L1221ab:
	cmp r8b, 45
	jne .L1221d6
	movzx r9d, byte ptr [rdx + 2]
	add r9b, -48
	cmp r9b, 9
	jbe .L122129
	jmp .L1221d6
.L1221c6:
	mov rdx, r9
	test al, al
	jne .L1221da
	jmp .L1221e2
.L1221cf:
	mov rdx, r9
	vmovapd xmm0, xmm2
.L1221d6:
	test al, al
	je .L1221e2
.L1221da:
	vxorpd xmm0, xmm0, xmmword ptr [rip + block_16c180]
.L1221e2:
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovss dword ptr [rsi], xmm0
	mov qword ptr [rdi], rdx
.L1221ed:
	test rcx, rcx
	setne al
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
	.size parse_svg_number, . - parse_svg_number
.endif

// Returns the advance width of a character in a font style.
.ifndef FROM_C_measure_glyph_advance
	.section .text.measure_glyph_advance,"ax",@progbits
	.globl measure_glyph_advance
	.type measure_glyph_advance,@function
measure_glyph_advance:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp edi, 8209
	mov ebx, 45
	mov eax, 32
	cmovne ebx, edi
	cmp edi, 8239
	cmove ebx, eax
	cmp edi, 160
	cmove ebx, eax
	cmp edi, 8201
	cmove ebx, eax
	cmp ebx, 65038
	jg .L12301e
	cmp ebx, 8203
	je .L1230ef
	cmp ebx, 8205
	je .L1230ef
	jmp .L123036
.L12301e:
	cmp ebx, 65039
	je .L1230ef
	cmp ebx, 65279
	je .L1230ef
.L123036:
	cmp ebx, 32
	jb .L1230ef
	movzx eax, word ptr [rsi + 34]
	mov ecx, 700
	mov edx, 600
	lea r15, [rip + pointer_1bd4d0]
	mov r14d, 400
	movabs r12, GAME_FFF0ADE0
	cmp eax, 601
	cmovae edx, ecx
	cmp eax, 501
	cmovae r14d, edx
	cmp byte ptr [r15 + r12], 1
	jne .L123121
	movabs rax, GAME_FFF0ADD8
	mov rax, qword ptr [r15 + rax]
	mov rcx, qword ptr [rax]
.L123091:
	mov rax, qword ptr [rax + 8]
	cmp rcx, rax
	je .L1230ef
	xor edi, edi
	jmp .L1230af
	.byte 0x66,0x90
.L1230a0:
	mov rdi, rcx
.L1230a3:
	add rcx, 184
	cmp rcx, rax
	je .L1230da
.L1230af:
	test rdi, rdi
	je .L1230a0
	mov edx, dword ptr [rcx]
	mov r10d, dword ptr [rdi]
	sub edx, r14d
	mov r8d, edx
	neg r8d
	cmovs r8d, edx
	sub r10d, r14d
	mov r9d, r10d
	neg r9d
	cmovs r9d, r10d
	cmp r8d, r9d
	jb .L1230a0
	jmp .L1230a3
.L1230da:
	test rdi, rdi
	je .L1230ef
	cmp byte ptr [rsi + 38], 0
	je .L123102
	vmovss xmm1, dword ptr [rip + fonts_int_16c9a0]
	jmp .L123114
.L1230ef:
	vxorps xmm0, xmm0, xmm0
.L1230f3:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L123102:
	mov r14, rsi
	mov esi, ebx
	call get_cached_glyph_metrics
	vmovss xmm1, dword ptr [rax + 4]
	mov rsi, r14
.L123114:
	vmovss xmm0, dword ptr [rsi + 20]
	vfmadd213ss xmm0, xmm1, dword ptr [rsi + 24]
	jmp .L1230f3
.L123121:
	mov edi, 24
	mov r13, rsi
	call operator_new
	movabs rcx, GAME_FFF0ADD8
	vxorps xmm0, xmm0, xmm0
	mov rsi, r13
	mov qword ptr [rax + 16], 0
	mov byte ptr [r15 + r12], 1
	mov qword ptr [r15 + rcx], rax
	xor ecx, ecx
	vmovups xmmword ptr [rax], xmm0
	jmp .L123091
	int3
	int3
	int3
	int3
	int3
	.size measure_glyph_advance, . - measure_glyph_advance
.endif

// Looks up or creates the cache entry of a glyph in a hash map.
.ifndef FROM_C_get_cached_glyph_metrics
	.section .text.get_cached_glyph_metrics,"ax",@progbits
	.globl get_cached_glyph_metrics
	.type get_cached_glyph_metrics,@function
get_cached_glyph_metrics:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	lea rax, [rip + pointer_1bd4d0]
	movabs r14, GAME_FFF0ADF0
	movabs r12, GAME_FFF0ADE8
	cmp byte ptr [rax + r14], 1
	jne .L123a9d
	mov rbx, qword ptr [rax + r12]
.L12319b:
	mov eax, dword ptr [rdi]
	mov r13, qword ptr [rbx + 8]
	mov r14d, esi
	shl rax, 32
	or r14, rax
	test r13, r13
	je .L123242
	popcnt r9, r13
	cmp r9, 1
	ja .L1231c8
	lea rcx, [r13 - 1]
	and rcx, r14
	jmp .L1231db
.L1231c8:
	mov rcx, r14
	cmp r14, r13
	jb .L1231db
	mov rax, r14
	xor edx, edx
	div r13
	mov rcx, rdx
.L1231db:
	mov rax, qword ptr [rbx]
	mov rax, qword ptr [rax + 8*rcx]
	test rax, rax
	je .L123242
	mov r8, qword ptr [rax]
	test r8, r8
	je .L123242
	lea r10, [r13 - 1]
	jmp .L123212
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L123200:
	cmp qword ptr [r8 + 16], r14
	je .L123400
.L12320a:
	mov r8, qword ptr [r8]
	test r8, r8
	je .L123242
.L123212:
	mov rax, qword ptr [r8 + 8]
	cmp rax, r14
	je .L123200
	cmp r9d, 1
	ja .L123230
	and rax, r10
	jmp .L12323d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L123230:
	cmp rax, r13
	jb .L12323d
	xor edx, edx
	div r13
	mov rax, rdx
.L12323d:
	cmp rax, rcx
	je .L12320a
.L123242:
	mov edx, dword ptr [rdi + 72]
	mov rax, qword ptr [rdi + 16]
	movbe r8w, word ptr [rax + rdx]
	lea rcx, [rax + rdx]
	cmp r8w, 6
	ja .L12329b
	movzx r9d, r8w
	lea r10, [rip + jpt_12326D]
	movsxd r9, dword ptr [r10 + 4*r9]
	add r9, r10
	jmp r9
	movbe dx, word ptr [rcx + 2]
	movzx edx, dx
	add edx, -6
	cmp edx, esi
	jle .L1234e7
	movsxd rdx, esi
	movzx r9d, byte ptr [rcx + rdx + 6]
	test r9d, r9d
	jne .L12358a
	jmp .L1234e7
.L12329b:
	mov edx, r8d
	and edx, 65534
	cmp dx, 12
	jne .L123add
	movbe edx, dword ptr [rcx + 12]
	test edx, edx
	jle .L1234e7
	xor r9d, r9d
	jmp .L1232cc
.L1232c0:
	mov edx, r10d
	cmp r9d, edx
	jge .L1234e7
.L1232cc:
	mov r10d, edx
	mov r12d, esi
	sub r10d, r9d
	sar r10d
	add r10d, r9d
	movsxd r11, r10d
	shl r11, 2
	lea r11, [r11 + 2*r11]
	movbe r15d, dword ptr [rcx + r11 + 16]
	sub r12d, r15d
	jb .L1232c0
	movbe r9d, dword ptr [rcx + r11 + 20]
	cmp r9d, esi
	jae .L123409
	inc r10d
	mov r9d, r10d
	cmp r9d, edx
	jl .L1232cc
	jmp .L1234e7
	cmp esi, 65535
	jg .L1234e7
	movbe r8w, word ptr [rcx + 6]
	movzx r10d, byte ptr [rax + rdx + 13]
	lea r9d, [rdx + 14]
	movbe r11w, word ptr [rax + rdx + 10]
	xor r12d, r12d
	add r9, rax
	mov qword ptr [rbp - 56], r9
	and r10d, -2
	movzx r15d, r8w
	movzx r8d, byte ptr [rax + rdx + 12]
	shl r8d, 8
	or r10, r8
	movbe r8w, word ptr [r9 + r10]
	movzx r8d, r8w
	cmp r8d, esi
	cmovg r10d, r12d
	lea r12d, [rdx + r10 + 12]
	test r11w, r11w
	je .L12342d
	movbe r8w, word ptr [rcx + 8]
	jmp .L123390
.L123380:
	add r10d, r12d
	dec r11w
	mov r12d, r10d
	je .L123430
.L123390:
	movzx r8d, r8w
	mov r9d, r12d
	shr r8d
	add r9, rax
	mov r10d, r8d
	and r10d, -2
	movbe r9w, word ptr [r10 + r9]
	movzx r9d, r9w
	cmp r9d, esi
	jl .L123380
	xor r10d, r10d
	jmp .L123380
	movbe dx, word ptr [rcx + 6]
	movzx r8d, dx
	mov edx, esi
	sub edx, r8d
	jb .L1234e7
	movbe r9w, word ptr [rcx + 8]
	movzx r9d, r9w
	add r9d, r8d
	cmp r9d, esi
	jbe .L1234e7
	add edx, edx
	movbe cx, word ptr [rcx + rdx + 10]
	movzx r9d, cx
	test r9d, r9d
	jne .L12358a
	jmp .L1234e7
.L123400:
	add r8, 24
	jmp .L123a74
.L123409:
	movbe ecx, dword ptr [rcx + r11 + 24]
	xor r9d, r9d
	cmp r8w, 12
	cmove r9d, r12d
	add r9d, ecx
	test r9d, r9d
	jne .L12358a
	jmp .L1234e7
.L12342d:
	mov r10d, r12d
.L123430:
	mov r8d, r15d
	sub r10d, edx
	xor r11d, r11d
	and r8d, -2
	add r10d, 131060
	lea r8, [rcx + r8 + 14]
	and r10d, 131070
	movbe r8w, word ptr [r10 + r8 + 2]
	movzx r9d, r8w
	mov r8d, esi
	sub r8d, r9d
	jl .L1234da
	mov r9, qword ptr [rbp - 56]
	movbe r9w, word ptr [r9 + r10]
	movzx r9d, r9w
	cmp r9d, esi
	jl .L1234da
	shr r15d
	add rcx, 14
	lea r9d, [r15 + r15]
	lea r9, [r9 + 2*r9]
	lea r11, [rcx + r9]
	movbe r12w, word ptr [r10 + r11 + 2]
	mov r11d, r15d
	lea rcx, [rcx + 4*r11]
	movbe r11w, word ptr [r10 + rcx + 2]
	test r12w, r12w
	je .L1234d7
	movzx ecx, r12w
	add r8d, r8d
	add rcx, rax
	movsxd r8, r8d
	add rcx, rdx
	xor edx, edx
	add rcx, r9
	add rcx, r8
	movbe cx, word ptr [r10 + rcx + 16]
	add r11d, ecx
	test cx, cx
	cmovne edx, r11d
	mov r11d, edx
	jmp .L1234da
.L1234d7:
	add r11d, esi
.L1234da:
	movzx r9d, r11w
	test r9d, r9d
	jne .L12358a
.L1234e7:
	cmp esi, 10004
	mov ecx, 10003
	cmovne ecx, esi
	xor r9d, r9d
	cmp ecx, 9632
	jle .L123526
	lea edx, [rcx - 9633]
	cmp edx, 42
	ja .L12356b
	lea rcx, [rip + jpt_123519]
	movsxd rdx, dword ptr [rcx + 4*rdx]
	add rdx, rcx
	jmp rdx
	mov r9d, 96
	jmp .L123622
.L123526:
	lea edx, [rcx - 8592]
	cmp edx, 3
	ja .L12354c
	lea rax, [rip + jpt_12353F]
	movsxd rcx, dword ptr [rax + 4*rdx]
	add rcx, rax
	jmp rcx
	mov r9d, 144
	jmp .L123622
.L12354c:
	cmp ecx, 8722
	je .L1235fc
	cmp ecx, 9003
	jne .L12358a
	mov r9d, 32
	jmp .L123622
.L12356b:
	cmp ecx, 10003
	je .L12361c
	cmp ecx, 10005
	jne .L12358a
	mov r9d, 64
	jmp .L123622
.L12358a:
	movsxd rcx, dword ptr [rdi + 44]
	movsxd rdx, dword ptr [rdi + 48]
	movbe cx, word ptr [rax + rcx + 34]
	add rdx, rax
	lea eax, [4*r9]
	cdqe
	lea rsi, [rdx + rax]
	lea rax, [rax + rdx + 1]
	movzx ecx, cx
	cmp ecx, r9d
	lea r8, [rdx + 4*rcx - 4]
	lea rcx, [rdx + 4*rcx - 3]
	cmovg r8, rsi
	cmovg rcx, rax
	movzx eax, byte ptr [r8]
	movzx ecx, byte ptr [rcx]
	shl eax, 8
	or ecx, eax
	movsx eax, cx
	vcvtsi2ss xmm0, xmm1, eax
	vmulss xmm0, xmm0, dword ptr [rdi + 176]
	jmp .L123640
	mov r9d, 80
	jmp .L123622
	mov r9d, 112
	jmp .L123622
	mov r9d, 16
	jmp .L123622
.L1235fc:
	mov r9d, 128
	jmp .L123622
	mov r9d, 160
	jmp .L123622
	mov r9d, 192
	jmp .L123622
	mov r9d, 176
	jmp .L123622
.L12361c:
	mov r9d, 48
.L123622:
	movabs rax, GAME_FFF0ACF0
	lea rcx, [rip + pointer_1bd4d0]
	add rcx, rax
	vmovss xmm0, dword ptr [r9 + rcx + 4]
	xor r9d, r9d
.L123640:
	vmovss dword ptr [rbp - 44], xmm0
	mov qword ptr [rbp - 56], r9
	test r13, r13
	je .L123662
	popcnt rcx, r13
	cmp rcx, 1
	ja .L123664
	lea r12, [r13 - 1]
	and r12, r14
	jmp .L123677
.L123662:
	jmp .L1236e2
.L123664:
	mov r12, r14
	cmp r14, r13
	jb .L123677
	mov rax, r14
	xor edx, edx
	div r13
	mov r12, rdx
.L123677:
	mov rax, qword ptr [rbx]
	mov rax, qword ptr [rax + 8*r12]
	test rax, rax
	je .L1236e2
	mov r15, qword ptr [rax]
	test r15, r15
	je .L1236e2
	lea rsi, [r13 - 1]
	jmp .L1236b2
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1236a0:
	cmp qword ptr [r15 + 16], r14
	je .L123a5d
.L1236aa:
	mov r15, qword ptr [r15]
	test r15, r15
	je .L1236e2
.L1236b2:
	mov rax, qword ptr [r15 + 8]
	cmp rax, r14
	je .L1236a0
	cmp ecx, 1
	ja .L1236d0
	and rax, rsi
	jmp .L1236dd
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1236d0:
	cmp rax, r13
	jb .L1236dd
	xor edx, edx
	div r13
	mov rax, rdx
.L1236dd:
	cmp rax, r12
	je .L1236aa
.L1236e2:
	mov edi, 32
	vzeroupper
	call operator_new
	mov qword ptr [rax], 0
	mov qword ptr [rax + 8], r14
	mov qword ptr [rax + 16], r14
	mov qword ptr [rax + 24], 0
	mov r15, rax
	mov rax, qword ptr [rbx + 24]
	inc rax
	js .L123719
	vcvtsi2ss xmm0, xmm1, rax
	jmp .L12372e
.L123719:
	mov rcx, rax
	and eax, 1
	shr rcx
	or rax, rcx
	vcvtsi2ss xmm0, xmm1, rax
	vaddss xmm0, xmm0, xmm0
.L12372e:
	mov eax, r13d
	mov rcx, r13
	shr rcx
	and eax, 1
	or rax, rcx
	test r13, r13
	js .L123750
	vcvtsi2ss xmm2, xmm1, r13
	vmovss xmm1, dword ptr [rbx + 32]
	jne .L123760
	jmp .L12376e
.L123750:
	vcvtsi2ss xmm1, xmm1, rax
	vaddss xmm2, xmm1, xmm1
	vmovss xmm1, dword ptr [rbx + 32]
	je .L12376e
.L123760:
	vmulss xmm2, xmm1, xmm2
	vucomiss xmm0, xmm2
	jbe .L123a03
.L12376e:
	vdivss xmm0, xmm0, xmm1
	cmp r13, 3
	setb al
	blsr rcx, r13
	setne cl
	or cl, al
	movzx eax, cl
	lea rax, [rax + 2*r13]
	vroundss xmm0, xmm0, xmm0, 10
	vcvttss2si rcx, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_16c770]
	mov rdx, rcx
	sar rdx, 63
	vcvttss2si rdi, xmm0
	and rdi, rdx
	mov edx, 2
	or rdi, rcx
	cmp rax, rdi
	cmova rdi, rax
	cmp rdi, 1
	je .L1237cf
	blsr rax, rdi
	jne .L12384d
	mov rdx, rdi
.L1237cf:
	cmp rdx, r13
	jbe .L123862
.L1237d8:
	mov r12, rdx
.L1237db:
	mov rax, r12
	shr rax, 61
	jne .L123ad6
	lea rdi, [8*r12]
	call operator_new
	mov rdi, qword ptr [rbx]
	mov qword ptr [rbx], rax
	test rdi, rdi
	je .L123805
	call operator_delete
.L123805:
	xor eax, eax
	mov qword ptr [rbx + 8], r12
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L123810:
	mov rcx, qword ptr [rbx]
	mov qword ptr [rcx + 8*rax], 0
	inc rax
	cmp r12, rax
	jne .L123810
	mov rdi, qword ptr [rbx + 16]
	test rdi, rdi
	je .L123912
	mov rcx, qword ptr [rdi + 8]
	lea r8, [rbx + 16]
	popcnt rsi, r12
	cmp rsi, 1
	ja .L12387f
	lea rax, [r12 - 1]
	and rcx, rax
	jmp .L12388f
.L12384d:
	call next_prime_number
	mov r13, qword ptr [rbx + 8]
	mov rdx, rax
	cmp rdx, r13
	ja .L1237d8
.L123862:
	jae .L1239f1
	mov rax, qword ptr [rbx + 24]
	test rax, rax
	js .L12393d
	vcvtsi2ss xmm0, xmm3, rax
	jmp .L123952
.L12387f:
	cmp rcx, r12
	jb .L12388f
	mov rax, rcx
	xor edx, edx
	div r12
	mov rcx, rdx
.L12388f:
	mov rax, qword ptr [rbx]
	mov qword ptr [rax + 8*rcx], r8
	mov r8, qword ptr [rdi]
	test r8, r8
	je .L123912
	lea r9, [r12 - 1]
	jmp .L1238e1
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1238b0:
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
.L1238d0:
	mov rax, rcx
.L1238d3:
	mov rdi, r8
	mov r8, qword ptr [r8]
	mov rcx, rax
	test r8, r8
	je .L123912
.L1238e1:
	mov rax, qword ptr [r8 + 8]
	cmp esi, 1
	ja .L1238f0
	and rax, r9
	jmp .L1238fd
	nop
.L1238f0:
	cmp rax, r12
	jb .L1238fd
	xor edx, edx
	div r12
	mov rax, rdx
.L1238fd:
	cmp rax, rcx
	je .L1238d0
	mov rdx, qword ptr [rbx]
	cmp qword ptr [rdx + 8*rax], 0
	jne .L1238b0
	mov qword ptr [rdx + 8*rax], rdi
	jmp .L1238d3
.L123912:
	mov r13, r12
	blsr rax, r13
	je .L1239fc
.L123920:
	cmp r14, r13
	jae .L12392d
	mov r12, r14
	jmp .L123a03
.L12392d:
	mov rax, r14
	xor edx, edx
	div r13
	mov r12, rdx
	jmp .L123a03
.L12393d:
	mov rcx, rax
	and eax, 1
	shr rcx
	or rax, rcx
	vcvtsi2ss xmm0, xmm3, rax
	vaddss xmm0, xmm0, xmm0
.L123952:
	vdivss xmm0, xmm0, dword ptr [rbx + 32]
	vroundss xmm0, xmm0, xmm0, 10
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_16c770]
	mov rcx, rax
	sar rcx, 63
	vcvttss2si rdi, xmm0
	and rdi, rcx
	or rdi, rax
	cmp r13, 3
	jb .L1239ab
	popcnt rax, r13
	cmp eax, 1
	ja .L1239ab
	lea rax, [rdi - 1]
	mov ecx, 1
	lzcnt rax, rax
	neg al
	cmp rdi, 2
	shlx r12, rcx, rax
	cmovb r12, rdi
	jmp .L1239b9
.L1239ab:
	mov r12, rdx
	call next_prime_number
	mov rdx, r12
	mov r12, rax
.L1239b9:
	cmp rdx, r12
	cmova r12, rdx
	cmp r12, r13
	jae .L123a89
	test r12, r12
	jne .L1237db
	mov rdi, qword ptr [rbx]
	mov qword ptr [rbx], 0
	test rdi, rdi
	je .L1239e6
	call operator_delete
.L1239e6:
	xor r13d, r13d
	mov qword ptr [rbx + 8], 0
.L1239f1:
	blsr rax, r13
	jne .L123920
.L1239fc:
	lea r12, [r13 - 1]
	and r12, r14
.L123a03:
	mov rcx, qword ptr [rbx]
	mov rax, qword ptr [rcx + 8*r12]
	test rax, rax
	je .L123a17
	mov rcx, qword ptr [rax]
	mov qword ptr [r15], rcx
	jmp .L123a56
.L123a17:
	mov rax, qword ptr [rbx + 16]
	lea rdx, [rbx + 16]
	mov qword ptr [r15], rax
	mov qword ptr [rbx + 16], r15
	mov qword ptr [rcx + 8*r12], rdx
	test rax, rax
	je .L123a59
	mov rax, qword ptr [rax + 8]
	blsr rcx, r13
	jne .L123a42
	dec r13
	and rax, r13
	jmp .L123a4f
.L123a42:
	cmp rax, r13
	jb .L123a4f
	xor edx, edx
	div r13
	mov rax, rdx
.L123a4f:
	shl rax, 3
	add rax, qword ptr [rbx]
.L123a56:
	mov qword ptr [rax], r15
.L123a59:
	inc qword ptr [rbx + 24]
.L123a5d:
	vmovss xmm0, dword ptr [rbp - 44]
	mov rax, qword ptr [rbp - 56]
	lea r8, [r15 + 24]
	mov dword ptr [r15 + 24], eax
	vmovss dword ptr [r15 + 28], xmm0
.L123a74:
	mov rax, r8
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L123a89:
	mov r13, qword ptr [rbx + 8]
	blsr rax, r13
	je .L1239fc
	jmp .L123920
.L123a9d:
	mov rbx, rdi
	mov edi, 40
	mov r13d, esi
	mov r15, rax
	call operator_new
	mov rdi, rbx
	vxorps xmm0, xmm0, xmm0
	mov esi, r13d
	mov rbx, rax
	mov qword ptr [r15 + r12], rax
	mov byte ptr [r15 + r14], 1
	vmovups ymmword ptr [rax], ymm0
	mov dword ptr [rax + 32], 1065353216
	jmp .L12319b
.L123ad6:
	call throw_bad_array_new_length
	ud2
.L123add:
	movabs rdi, GAME_FFF0A592
	lea rax, [rip + pointer_1bd4d0]
	movabs rsi, GAME_FFF09EA5
	movabs rcx, GAME_FFF0A4C3
	mov edx, 1631
	jmp .L123b33
	movabs rdi, GAME_FFF0A592
	lea rax, [rip + pointer_1bd4d0]
	movabs rsi, GAME_FFF09EA5
	movabs rcx, GAME_FFF0A4C3
	mov edx, 1544
.L123b33:
	add rdi, rax
	add rsi, rax
	add rcx, rax
	vzeroupper
	call call_abort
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
	.size get_cached_glyph_metrics, . - get_cached_glyph_metrics
.endif

// Scales a glyph to a target size and draws it with a transform.
.ifndef FROM_C_draw_scaled_fallback_glyph
	.section .text.draw_scaled_fallback_glyph,"ax",@progbits
	.globl draw_scaled_fallback_glyph
	.type draw_scaled_fallback_glyph,@function
draw_scaled_fallback_glyph:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 776
	lea r13, [rbp - 816]
	mov r14d, edi
	mov rbx, rcx
	mov r15, rdx
	mov r12, rsi
	mov rdi, r13
	call copy_text_rasterizer
	mov edi, r14d
	mov rsi, r13
	mov byte ptr [rbp - 780], 0
	call measure_glyph_advance
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	jae .L123e46
	vdivss xmm3, xmm0, dword ptr [rip + int_16c910]
	vmovss xmm2, dword ptr [r12 + 20]
	lea r12, [rbp - 120]
	lea rdx, [rbp - 68]
	mov rsi, r15
	vmulss xmm2, xmm2, dword ptr [rip + int_16c6e4]
	mov rdi, r12
	vminss xmm4, xmm3, xmm2
	vcmpunordss xmm2, xmm2, xmm2
	vblendvps xmm3, xmm4, xmm3, xmm2
	vsubss xmm2, xmm0, xmm3
	vmovaps xmmword ptr [rbp - 96], xmm3
	vdivss xmm0, xmm2, xmm0
	vmovss dword ptr [rbp - 68], xmm0
	vmovss dword ptr [rbp - 44], xmm0
	vmulss xmm0, xmm3, xmm1
	vdivss xmm0, xmm0, dword ptr [rip + int_16c680]
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 56], 1066443735
	vmovss dword ptr [rbp - 52], xmm0
	mov dword ptr [rbp - 48], 0
	call multiply_affine_transforms
	mov edi, r14d
	mov rsi, r13
	mov rdx, r12
	mov rcx, rbx
	call draw_glyph
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rbp - 68]
	vmovss dword ptr [rbp - 68], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 56], 1066443735
	vdivss xmm0, xmm0, dword ptr [rip + int_16c680]
	vmovss dword ptr [rbp - 52], xmm0
	mov dword ptr [rbp - 48], 0
	call multiply_affine_transforms
	mov edi, r14d
	mov rsi, r13
	mov rdx, r12
	mov rcx, rbx
	call draw_glyph
	vmovss xmm0, dword ptr [rbp - 44]
	lea rdx, [rbp - 68]
	mov rdi, r12
	mov rsi, r15
	mov r13, rdx
	vmovss dword ptr [rbp - 68], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 56], 1066443735
	vaddss xmm0, xmm0, xmm0
	vdivss xmm0, xmm0, dword ptr [rip + int_16c680]
	vmovss dword ptr [rbp - 52], xmm0
	mov dword ptr [rbp - 48], 0
	call multiply_affine_transforms
	mov edi, r14d
	lea rsi, [rbp - 816]
	mov rdx, r12
	mov rcx, rbx
	call draw_glyph
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, r12
	mov rsi, r15
	mov rdx, r13
	vmovss dword ptr [rbp - 68], xmm0
	vmovss xmm0, dword ptr [rip + int_16c910]
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 56], 1066443735
	vmulss xmm0, xmm0, dword ptr [rbp - 96]
	vdivss xmm0, xmm0, dword ptr [rip + int_16c680]
	vmovss dword ptr [rbp - 52], xmm0
	mov dword ptr [rbp - 48], 0
	call multiply_affine_transforms
	mov edi, r14d
	lea rsi, [rbp - 816]
	mov rdx, r12
	mov rcx, rbx
	call draw_glyph
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, r12
	mov rsi, r15
	mov rdx, r13
	vmovss dword ptr [rbp - 68], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 56], 1066443735
	vmulss xmm0, xmm0, dword ptr [rip + int_16c7a8]
	vdivss xmm0, xmm0, dword ptr [rip + int_16c680]
	vmovss dword ptr [rbp - 52], xmm0
	mov dword ptr [rbp - 48], 0
	call multiply_affine_transforms
	mov edi, r14d
	lea rsi, [rbp - 816]
	mov rdx, r12
	mov rcx, rbx
	call draw_glyph
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, r12
	mov rsi, r15
	mov rdx, r13
	vmovss dword ptr [rbp - 68], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 56], 1066443735
	vmulss xmm0, xmm0, dword ptr [rip + int_16c888]
	vdivss xmm0, xmm0, dword ptr [rip + int_16c680]
	vmovss dword ptr [rbp - 52], xmm0
	mov dword ptr [rbp - 48], 0
	call multiply_affine_transforms
	mov edi, r14d
	lea rsi, [rbp - 816]
	mov rdx, r12
	mov rcx, rbx
	call draw_glyph
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rip + int_16c680]
	mov rdi, r12
	mov rsi, r15
	mov rdx, r13
	vmovss dword ptr [rbp - 68], xmm0
	vmulss xmm0, xmm1, dword ptr [rbp - 96]
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 56], 1066443735
	vdivss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 52], xmm0
	mov dword ptr [rbp - 48], 0
	call multiply_affine_transforms
	mov edi, r14d
	lea rsi, [rbp - 816]
	mov rdx, r12
	mov rcx, rbx
	call draw_glyph
.L123e46:
	lea rdi, [rbp - 816]
	call destroy_text_rasterizer
	add rsp, 776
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
	.size draw_scaled_fallback_glyph, . - draw_scaled_fallback_glyph
.endif

// Draws one character, as font outline or built-in vector shape.
.ifndef FROM_C_draw_glyph
	.section .text.draw_glyph,"ax",@progbits
	.globl draw_glyph
	.type draw_glyph,@function
draw_glyph:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	cmp byte ptr [rsi + 36], 0
	je .L123e9a
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp draw_scaled_fallback_glyph
.L123e9a:
	cmp edi, 8209
	mov r15d, 45
	mov eax, 32
	cmovne r15d, edi
	cmp edi, 8239
	cmove r15d, eax
	cmp edi, 160
	cmove r15d, eax
	cmp edi, 8201
	cmove r15d, eax
	cmp r15d, 65038
	jg .L123ef2
	cmp r15d, 8203
	je .L124435
	cmp r15d, 8205
	je .L124435
	jmp .L123f0c
.L123ef2:
	cmp r15d, 65039
	je .L124435
	cmp r15d, 65279
	je .L124435
.L123f0c:
	cmp r15d, 32
	jb .L124435
	movzx eax, word ptr [rsi + 34]
	mov edi, 700
	mov r8d, 600
	lea r9, [rip + pointer_1bd4d0]
	mov r12d, 400
	movabs r14, GAME_FFF0ADE0
	movabs r13, GAME_FFF0ADD8
	mov rbx, rcx
	cmp eax, 601
	cmovae r8d, edi
	cmp eax, 501
	cmovae r12d, r8d
	cmp byte ptr [r9 + r14], 1
	jne .L124444
	mov rax, qword ptr [r9 + r13]
	mov rcx, qword ptr [rax]
.L123f6d:
	mov rax, qword ptr [rax + 8]
	cmp rcx, rax
	je .L124435
	xor r14d, r14d
	jmp .L123f8f
	nop
.L123f80:
	mov r14, rcx
.L123f83:
	add rcx, 184
	cmp rcx, rax
	je .L123fba
.L123f8f:
	test r14, r14
	je .L123f80
	mov edi, dword ptr [rcx]
	mov r10d, dword ptr [r14]
	sub edi, r12d
	mov r8d, edi
	neg r8d
	cmovs r8d, edi
	sub r10d, r12d
	mov r9d, r10d
	neg r9d
	cmovs r9d, r10d
	cmp r8d, r9d
	jb .L123f80
	jmp .L123f83
.L123fba:
	test r14, r14
	je .L124435
	mov r12, rsi
	mov rdi, r14
	mov esi, r15d
	mov r13, rdx
	call get_cached_glyph_metrics
	mov rcx, r12
	mov r12, rax
	vxorps xmm1, xmm1, xmm1
	vmovss xmm0, dword ptr [rcx + 20]
	vmovss dword ptr [rbp - 64], xmm0
	mov dword ptr [rbp - 60], 0
	cmp byte ptr [rcx + 37], 0
	je .L123ffd
	vmulss xmm1, xmm0, dword ptr [rip + fonts_int_16c93c]
.L123ffd:
	vmovss dword ptr [rbp - 56], xmm1
	vmovss dword ptr [rbp - 52], xmm0
	mov qword ptr [rbp - 48], 0
	cmp byte ptr [rcx + 38], 0
	je .L124035
	vmovss xmm1, dword ptr [rip + fonts_int_16c9a0]
	vsubss xmm1, xmm1, dword ptr [r12 + 4]
	vmulss xmm1, xmm1, dword ptr [rip + int_16c700]
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 48], xmm0
.L124035:
	lea rdi, [rbp - 88]
	lea rdx, [rbp - 64]
	mov rsi, r13
	call multiply_affine_transforms
	vmovups xmm0, xmmword ptr [rbp - 88]
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rbp - 48], rax
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov esi, dword ptr [r12]
	test esi, esi
	je .L1242bf
.L124063:
	lea rdi, [r14 + 8]
	lea rdx, [rbp - 88]
	mov qword ptr [rbp - 88], 0
	call stbtt_GetGlyphShape_124490
	mov r15, qword ptr [rbp - 88]
	test eax, eax
	jle .L1242b2
	mov r12d, eax
	mov rdi, rbx
	xor r13d, r13d
	lea rax, [r12 + r12]
	shl r12, 4
	sub r12, rax
	jmp .L1240fb
.L12409a:
	movsx eax, word ptr [r15 + r13]
	vmovss xmm1, dword ptr [r14 + 176]
	movsx ecx, word ptr [r15 + r13 + 2]
	vmovsd xmm3, qword ptr [rbp - 56]
	vmovsd xmm4, qword ptr [rbp - 64]
	vcvtsi2ss xmm0, xmm10, eax
	neg ecx
	vmulss xmm0, xmm1, xmm0
	vcvtsi2ss xmm2, xmm10, ecx
	vbroadcastss xmm0, xmm0
	vmulss xmm1, xmm1, xmm2
	vbroadcastss xmm1, xmm1
	vmulps xmm1, xmm1, xmm3
	vmovsd xmm3, qword ptr [rbp - 48]
	vfmadd213ps xmm0, xmm4, xmm1
	vaddps xmm0, xmm3, xmm0
	call push_path_point
.L1240eb:
	add r13, 14
	mov rdi, rbx
	cmp r12, r13
	je .L1242b2
.L1240fb:
	movzx eax, byte ptr [r15 + r13 + 12]
	cmp eax, 3
	je .L124167
	cmp eax, 2
	je .L12409a
	cmp eax, 1
	jne .L1241f2
	movsx eax, word ptr [r15 + r13]
	vmovss xmm1, dword ptr [r14 + 176]
	movsx ecx, word ptr [r15 + r13 + 2]
	vmovsd xmm3, qword ptr [rbp - 56]
	vmovsd xmm4, qword ptr [rbp - 64]
	vcvtsi2ss xmm0, xmm10, eax
	neg ecx
	vmulss xmm0, xmm1, xmm0
	vcvtsi2ss xmm2, xmm10, ecx
	vbroadcastss xmm0, xmm0
	vmulss xmm1, xmm1, xmm2
	vbroadcastss xmm1, xmm1
	vmulps xmm1, xmm1, xmm3
	vmovsd xmm3, qword ptr [rbp - 48]
	vfmadd213ps xmm0, xmm4, xmm1
	vaddps xmm0, xmm3, xmm0
	call path_move_to
	jmp .L1240eb
.L124167:
	movsx eax, word ptr [r15 + r13 + 4]
	vmovss xmm1, dword ptr [r14 + 176]
	movsx ecx, word ptr [r15 + r13 + 6]
	movsx edx, word ptr [r15 + r13 + 2]
	vmovsd xmm5, qword ptr [rbp - 56]
	vmovsd xmm7, qword ptr [rbp - 64]
	vmovsd xmm6, qword ptr [rbp - 48]
	vcvtsi2ss xmm0, xmm10, eax
	movsx eax, word ptr [r15 + r13]
	neg ecx
	neg edx
	vmulss xmm0, xmm1, xmm0
	vcvtsi2ss xmm2, xmm10, ecx
	vcvtsi2ss xmm3, xmm10, eax
	vcvtsi2ss xmm4, xmm10, edx
	vbroadcastss xmm0, xmm0
	vmulss xmm2, xmm1, xmm2
	vmulss xmm3, xmm1, xmm3
	vmulss xmm1, xmm1, xmm4
	vbroadcastss xmm2, xmm2
	vbroadcastss xmm1, xmm1
	vbroadcastss xmm3, xmm3
	vmulps xmm2, xmm2, xmm5
	vmulps xmm1, xmm5, xmm1
	vfmadd213ps xmm0, xmm7, xmm2
	vfmadd213ps xmm3, xmm7, xmm1
	vaddps xmm0, xmm6, xmm0
	vaddps xmm1, xmm6, xmm3
	call add_quadratic_curve
	jmp .L1240eb
.L1241f2:
	movsx eax, word ptr [r15 + r13 + 4]
	vmovss xmm1, dword ptr [r14 + 176]
	movsx ecx, word ptr [r15 + r13 + 6]
	movsx esi, word ptr [r15 + r13 + 10]
	movsx edx, word ptr [r15 + r13 + 2]
	vmovsd xmm8, qword ptr [rbp - 56]
	vmovsd xmm7, qword ptr [rbp - 64]
	vmovsd xmm9, qword ptr [rbp - 48]
	vcvtsi2ss xmm0, xmm10, eax
	movsx eax, word ptr [r15 + r13 + 8]
	neg ecx
	neg esi
	neg edx
	vmulss xmm0, xmm1, xmm0
	vcvtsi2ss xmm3, xmm10, eax
	movsx eax, word ptr [r15 + r13]
	vcvtsi2ss xmm2, xmm10, ecx
	vcvtsi2ss xmm4, xmm10, esi
	vcvtsi2ss xmm6, xmm10, edx
	vcvtsi2ss xmm5, xmm10, eax
	vbroadcastss xmm0, xmm0
	vmulss xmm2, xmm1, xmm2
	vmulss xmm3, xmm1, xmm3
	vmulss xmm4, xmm1, xmm4
	vmulss xmm6, xmm1, xmm6
	vmulss xmm5, xmm1, xmm5
	vbroadcastss xmm1, xmm2
	vbroadcastss xmm2, xmm3
	vmulps xmm1, xmm8, xmm1
	vbroadcastss xmm3, xmm5
	vfmadd213ps xmm0, xmm7, xmm1
	vbroadcastss xmm1, xmm4
	vmulps xmm1, xmm8, xmm1
	vfmadd213ps xmm2, xmm7, xmm1
	vaddps xmm0, xmm9, xmm0
	vaddps xmm1, xmm9, xmm2
	vbroadcastss xmm2, xmm6
	vmulps xmm2, xmm8, xmm2
	vfmadd213ps xmm3, xmm7, xmm2
	vaddps xmm2, xmm9, xmm3
	call add_cubic_curve
	jmp .L1240eb
.L1242b2:
	mov rdi, r15
	call free
	jmp .L124435
.L1242bf:
	cmp r15d, 10004
	mov eax, 10003
	cmovne eax, r15d
	cmp eax, 9632
	jle .L1242fb
	lea ecx, [rax - 9633]
	cmp ecx, 42
	ja .L124336
	lea rax, [rip + jpt_1242EF]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	mov eax, 96
	jmp .L124389
.L1242fb:
	lea ecx, [rax - 8592]
	cmp ecx, 3
	ja .L12431d
	lea rax, [rip + jpt_124314]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	mov eax, 144
	jmp .L124389
.L12431d:
	cmp eax, 8722
	je .L124368
	cmp eax, 9003
	jne .L124063
	mov eax, 32
	jmp .L124389
.L124336:
	cmp eax, 10003
	je .L124384
	cmp eax, 10005
	jne .L124063
	mov eax, 64
	jmp .L124389
	mov eax, 80
	jmp .L124389
	xor eax, eax
	jmp .L124389
	mov eax, 112
	jmp .L124389
	mov eax, 16
	jmp .L124389
.L124368:
	mov eax, 128
	jmp .L124389
	mov eax, 160
	jmp .L124389
	mov eax, 192
	jmp .L124389
	mov eax, 176
	jmp .L124389
.L124384:
	mov eax, 48
.L124389:
	lea rdx, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0ACF0
	add rdx, rcx
	mov r15, qword ptr [rax + rdx + 8]
	mov rdi, r15
	call strlen
	cmp rax, -8
	jae .L124485
	mov r14, rax
	cmp rax, 23
	jae .L1243cf
	lea eax, [r14 + r14]
	lea r12, [rbp - 87]
	mov byte ptr [rbp - 88], al
	test r14, r14
	jne .L124403
	jmp .L124411
.L1243cf:
	mov rax, r14
	mov r13d, 26
	or rax, 7
	lea rcx, [rax + 1]
	cmp rax, 23
	cmovne r13, rcx
	mov rdi, r13
	call operator_new
	or r13, 1
	mov qword ptr [rbp - 72], rax
	mov r12, rax
	mov qword ptr [rbp - 88], r13
	mov qword ptr [rbp - 80], r14
.L124403:
	mov rdi, r12
	mov rsi, r15
	mov rdx, r14
	call memmove
.L124411:
	lea rdi, [rbp - 88]
	lea rsi, [rbp - 64]
	mov rdx, rbx
	mov byte ptr [r12 + r14], 0
	call parse_svg_path
	test byte ptr [rbp - 88], 1
	je .L124435
	mov rdi, qword ptr [rbp - 72]
	call operator_delete
.L124435:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L124444:
	mov edi, 24
	mov qword ptr [rbp - 96], rdx
	mov qword ptr [rbp - 104], rsi
	call operator_new
	mov rsi, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 96]
	lea rcx, [rip + pointer_1bd4d0]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	mov qword ptr [rcx + r13], rax
	mov byte ptr [rcx + r14], 1
	xor ecx, ecx
	vmovups xmmword ptr [rax], xmm0
	jmp .L123f6d
.L124485:
	lea rdi, [rbp - 88]
	call basic_string_append
	ud2
	.size draw_glyph, . - draw_glyph
.endif

// Returns the cached font entry for a family and weight.
.ifndef FROM_C_get_font_for_weight
	.section .text.get_font_for_weight,"ax",@progbits
	.globl get_font_for_weight
	.type get_font_for_weight,@function
get_font_for_weight:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	movzx eax, word ptr [rsi + 34]
	mov ecx, 700
	mov edx, 600
	lea rbx, [rip + pointer_1bd4d0]
	mov r14d, 400
	movabs r15, GAME_FFF0ADE0
	movabs r12, GAME_FFF0ADD8
	cmp eax, 601
	cmovae edx, ecx
	cmp eax, 501
	cmovae r14d, edx
	cmp byte ptr [rbx + r15], 1
	jne .L125734
	mov rax, qword ptr [rbx + r12]
	mov rcx, qword ptr [rax]
.L1253d6:
	mov rdx, qword ptr [rax + 8]
	cmp rcx, rdx
	je .L125568
	vroundss xmm3, xmm2, xmm2, 9
	xor eax, eax
	vsubss xmm2, xmm2, xmm3
	vmulss xmm2, xmm2, dword ptr [rip + int_16c7a8]
	vcvttss2si r15d, xmm2
	and r15d, 3
	jmp .L12541f
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L125410:
	mov rax, rcx
.L125413:
	add rcx, 184
	cmp rcx, rdx
	je .L12544b
.L12541f:
	test rax, rax
	je .L125410
	mov r8d, dword ptr [rcx]
	mov r11d, dword ptr [rax]
	sub r8d, r14d
	mov r9d, r8d
	neg r9d
	cmovs r9d, r8d
	sub r11d, r14d
	mov r10d, r11d
	neg r10d
	cmovs r10d, r11d
	cmp r9d, r10d
	jb .L125410
	jmp .L125413
.L12544b:
	test rax, rax
	je .L125568
	vmulss xmm4, xmm1, dword ptr [rsi + 20]
	vmovss xmm3, dword ptr [rip + int_16c700]
	vmovss xmm2, dword ptr [rip + int_16c770]
	movsxd rax, dword ptr [rax]
	movzx r14d, byte ptr [rsi + 36]
	movabs r12, GAME_FFF0AE00
	movabs r13, GAME_FFF0ADF8
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x25,0x5e,0x75,0x04,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x25,0xfe,0x75,0x04,0x00
.endif
	imul rax, rax, 1374389535
	shl r14, 55
	vcvttss2si rdx, xmm4
	vsubss xmm4, xmm4, xmm2
	vcvttss2si r8, xmm4
	vdivss xmm4, xmm0, xmm1
	mov rcx, rdx
	sar rcx, 63
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x25,0x55,0x75,0x04,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x25,0xf5,0x75,0x04,0x00
.endif
	and r8d, ecx
	or edx, r8d
	movzx edx, dx
	shl rdx, 23
	vsubss xmm2, xmm4, xmm2
	vcvttss2si rcx, xmm4
	vcvttss2si r9, xmm2
	mov r8, rcx
	sar r8, 63
	and r9d, r8d
	mov r8d, edi
	or ecx, r9d
	mov r9d, r15d
	and r8d, 2097151
	shl r9d, 21
	and ecx, 1023
	or r9d, r8d
	shl rcx, 39
	or rcx, r9
	or rcx, rdx
	mov rdx, rax
	shr rax, 37
	shr rdx, 63
	add eax, edx
	movzx edx, byte ptr [rsi + 38]
	shl rax, 49
	or rax, rcx
	movzx ecx, byte ptr [rsi + 37]
	shl rdx, 54
	shl rcx, 53
	or rdx, rcx
	or r14, rdx
	or r14, rax
	cmp byte ptr [rbx + r12], 1
	mov qword ptr [rbp - 96], r14
	jne .L125788
	mov r8, qword ptr [rbx + r13]
.L125547:
	mov r9, qword ptr [r8 + 8]
	test r9, r9
	je .L1255e2
	popcnt r10, r9
	cmp r10, 1
	ja .L12556f
	lea rcx, [r9 - 1]
	and rcx, r14
	jmp .L125582
.L125568:
	xor ebx, ebx
	jmp .L12570b
.L12556f:
	mov rcx, r14
	cmp r14, r9
	jb .L125582
	mov rax, r14
	xor edx, edx
	div r9
	mov rcx, rdx
.L125582:
	mov rax, qword ptr [r8]
	mov rax, qword ptr [rax + 8*rcx]
	test rax, rax
	je .L1255e2
	mov r8, qword ptr [rax]
	test r8, r8
	je .L1255e2
	lea r11, [r9 - 1]
	jmp .L1255b2
	.byte 0x0f,0x1f,0x40,0x00
.L1255a0:
	cmp qword ptr [r8 + 16], r14
	je .L125723
.L1255aa:
	mov r8, qword ptr [r8]
	test r8, r8
	je .L1255e2
.L1255b2:
	mov rax, qword ptr [r8 + 8]
	cmp rax, r14
	je .L1255a0
	cmp r10d, 1
	ja .L1255d0
	and rax, r11
	jmp .L1255dd
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1255d0:
	cmp rax, r9
	jb .L1255dd
	xor edx, edx
	div r9
	mov rax, rdx
.L1255dd:
	cmp rax, rcx
	je .L1255aa
.L1255e2:
	vmovss dword ptr [rbp - 88], xmm0
	vcvtsi2ss xmm0, xmm5, r15d
	vmulss xmm0, xmm0, dword ptr [rip + int_16c6b0]
	vxorps xmm2, xmm2, xmm2
	lea rdx, [rbp - 88]
	lea rcx, [rbp - 176]
	mov qword ptr [rbp - 84], 0
	mov qword ptr [rbp - 112], 0
	vmovss dword ptr [rbp - 76], xmm1
	vmovups ymmword ptr [rbp - 144], ymm2
	vmovups ymmword ptr [rbp - 176], ymm2
	vaddss xmm0, xmm0, dword ptr [rip + int_16c8d8]
	vmovss dword ptr [rbp - 72], xmm0
	mov dword ptr [rbp - 68], 0
	vzeroupper
	call draw_glyph
	cmp byte ptr [rbx + r12], 1
	jne .L1257d4
	mov rsi, qword ptr [rbx + r13]
.L125653:
.if GAME_VERSION == 1002
	movabs rax, -223140
.else
	movabs rax, -223188
.endif
	lea rdx, [rbp - 96]
	lea rdi, [rbp - 88]
	lea r8, [rbp - 104]
	lea r9, [rbp - 53]
	add rbx, rax
	mov qword ptr [rbp - 104], rdx
	mov rcx, rbx
	vzeroupper
	call hash_map_find_or_insert
	mov r14, qword ptr [rbp - 88]
	mov rax, qword ptr [rbp - 176]
	lea rbx, [r14 + 24]
	cmp rax, qword ptr [rbp - 168]
	je .L1256c2
	lea rdi, [rbp - 176]
	mov esi, 4294963200
	mov edx, 4294963200
	mov ecx, 4096
	mov r8d, 4096
	mov r9, rbx
	mov dword ptr [rsp], 0
	call rasterize_path
.L1256c2:
	xor eax, eax
	cmp dword ptr [r14 + 32], 0
	mov rdi, qword ptr [rbp - 128]
	cmove rbx, rax
	test rdi, rdi
	je .L1256db
	call operator_delete
.L1256db:
	mov rdi, qword ptr [rbp - 152]
	test rdi, rdi
	je .L1256f3
	mov qword ptr [rbp - 144], rdi
	call operator_delete
.L1256f3:
	mov rdi, qword ptr [rbp - 176]
	test rdi, rdi
	je .L12570b
	mov qword ptr [rbp - 168], rdi
	call operator_delete
.L12570b:
	mov rax, rbx
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L125723:
	xor ebx, ebx
	cmp dword ptr [r8 + 32], 0
	lea rax, [r8 + 24]
	cmovne rbx, rax
	jmp .L12570b
.L125734:
	mov dword ptr [rbp - 52], edi
	mov edi, 24
	mov r13, rsi
	vmovss dword ptr [rbp - 48], xmm1
	vmovss dword ptr [rbp - 44], xmm0
	vmovss dword ptr [rbp - 64], xmm2
	call operator_new
	vmovss xmm2, dword ptr [rbp - 64]
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 48]
	mov edi, dword ptr [rbp - 52]
	vxorps xmm3, xmm3, xmm3
	mov rsi, r13
	xor ecx, ecx
	mov qword ptr [rax + 16], 0
	mov qword ptr [rbx + r12], rax
	mov byte ptr [rbx + r15], 1
	vmovups xmmword ptr [rax], xmm3
	jmp .L1253d6
.L125788:
	mov dword ptr [rbp - 52], edi
	mov edi, 40
	mov qword ptr [rbp - 64], rsi
	vmovss dword ptr [rbp - 48], xmm1
	vmovss dword ptr [rbp - 44], xmm0
	call operator_new
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 48]
	mov edi, dword ptr [rbp - 52]
	mov rsi, qword ptr [rbp - 64]
	mov r8, rax
	vxorps xmm2, xmm2, xmm2
	mov qword ptr [rbx + r13], rax
	mov byte ptr [rbx + r12], 1
	vmovups ymmword ptr [rax], ymm2
	mov dword ptr [rax + 32], 1065353216
	jmp .L125547
.L1257d4:
	mov edi, 40
	call operator_new
	mov rsi, rax
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + r13], rax
	mov byte ptr [rbx + r12], 1
	vmovups ymmword ptr [rax], ymm0
	mov dword ptr [rax + 32], 1065353216
	jmp .L125653
	int3
	int3
	.size get_font_for_weight, . - get_font_for_weight
.endif

// Returns the glyph cache map, creating or emptying it as needed.
.ifndef FROM_C_get_glyph_cache
	.section .text.get_glyph_cache,"ax",@progbits
	.globl get_glyph_cache
	.type get_glyph_cache,@function
get_glyph_cache:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea r14, [rip + pointer_1bd4d0]
	movabs r15, GAME_FFF0AE00
	cmp byte ptr [r14 + r15], 1
	jne .L1258bd
	movabs rax, GAME_FFF0ADF8
	mov rbx, qword ptr [r14 + rax]
	cmp qword ptr [rbx + 24], 1501
	jb .L12587b
.L12583e:
	mov r14, qword ptr [rbx + 16]
	test r14, r14
	jne .L1258a3
.L125847:
	mov qword ptr [rbx + 16], 0
	mov rax, qword ptr [rbx + 8]
	test rax, rax
	je .L125873
	xor ecx, ecx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L125860:
	mov rdx, qword ptr [rbx]
	mov qword ptr [rdx + 8*rcx], 0
	inc rcx
	cmp rax, rcx
	jne .L125860
.L125873:
	mov qword ptr [rbx + 24], 0
.L12587b:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L125890:
	mov rdi, r14
	vzeroupper
	call operator_delete
	mov r14, r15
	test r15, r15
	je .L125847
.L1258a3:
	mov r15, qword ptr [r14]
	mov rdi, qword ptr [r14 + 40]
	test rdi, rdi
	je .L125890
	mov qword ptr [r14 + 48], rdi
	vzeroupper
	call operator_delete
	jmp .L125890
.L1258bd:
	mov edi, 40
	call operator_new
	vxorps xmm0, xmm0, xmm0
	mov rbx, rax
	mov byte ptr [r14 + r15], 1
	vmovups ymmword ptr [rax], ymm0
	mov dword ptr [rax + 32], 1065353216
	movabs rax, GAME_FFF0ADF8
	mov qword ptr [r14 + rax], rbx
	cmp qword ptr [rbx + 24], 1501
	jae .L12583e
	jmp .L12587b
	int3
	.size get_glyph_cache, . - get_glyph_cache
.endif
