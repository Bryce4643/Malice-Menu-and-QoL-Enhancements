// The exact code of modhost/mod_menu.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Writes default values and colors into a style record.
.ifndef FROM_C_fill_default_menu_style
	.section .text.fill_default_menu_style,"ax",@progbits
	.globl fill_default_menu_style
	.type fill_default_menu_style,@function
fill_default_menu_style:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 20], xmm0
	movups xmmword ptr [rdi + 36], xmm0
	mov qword ptr [rdi + 52], 0
	movaps xmm0, xmmword ptr [rip + mod_menu_block_16b570]
	movups xmmword ptr [rdi], xmm0
	mov dword ptr [rdi + 16], 1024416809
	mov byte ptr [rdi + 20], 8
	movsd xmm0, qword ptr [rip + mod_menu_long_16b400]
	movsd qword ptr [rdi + 24], xmm0
	movaps xmm0, xmmword ptr [rip + mod_menu_block_16b350]
	movups xmmword ptr [rdi + 32], xmm0
	movabs rcx, 8658391281498196735
	mov qword ptr [rdi + 48], rcx
	mov byte ptr [rdi + 56], -1
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size fill_default_menu_style, . - fill_default_menu_style
.endif

// Stores a menu style record and clamps its values to their limits.
.ifndef FROM_C_set_menu_style
	.section .text.set_menu_style,"ax",@progbits
	.globl set_menu_style
	.type set_menu_style,@function
set_menu_style:
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmm2, xmmword ptr [rdi + 32]
	movups xmm3, xmmword ptr [rdi + 44]
	movaps xmmword ptr [rip + mod_menu_block_1be0b0], xmm1
	movups xmmword ptr [rip + mod_menu_data_1be0cc], xmm3
	movaps xmmword ptr [rip + mod_menu_block_1be0c0], xmm2
	movaps xmmword ptr [rip + mod_menu_block_1be0a0], xmm0
	movzx ecx, byte ptr [rip + mod_menu_data_1be0b4]
	test cl, cl
	jne .L1b39f
	mov byte ptr [rip + mod_menu_data_1be0b4], 1
	mov cl, 1
.L1b39f:
	mov rax, qword ptr [rip + mod_menu_long_21f630]
	test rax, rax
	je .L1b401
	push rbp
	mov rbp, rsp
	movzx ecx, cl
	lea rdx, [rip + mod_menu_data_21f648]
	xor esi, esi
	jmp .L1b3d3
	nop dword ptr [rax]
.L1b3c0:
	test r8d, r8d
	cmovle r8d, esi
	mov dword ptr [rdx], r8d
.L1b3ca:
	add rdx, 12
	dec rax
	je .L1b400
.L1b3d3:
	mov edi, dword ptr [rdx - 4]
	mov r9d, dword ptr [rdx]
	cmp edi, r9d
	jge .L1b3e3
	mov dword ptr [rdx], edi
	mov r9d, edi
.L1b3e3:
	lea r10d, [r9 + rcx]
	mov r8d, edi
	sub r8d, ecx
	inc r8d
	cmp edi, r10d
	cmovl r8d, r9d
	jge .L1b3c0
	test r8d, r8d
	jns .L1b3ca
	jmp .L1b3c0
.L1b400:
	pop rbp
.L1b401:
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_menu_style, . - set_menu_style
.endif

// Copies the stored menu style into the caller's record.
.ifndef FROM_C_get_menu_style
	.section .text.get_menu_style,"ax",@progbits
	.globl get_menu_style
	.type get_menu_style,@function
get_menu_style:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	movups xmm0, xmmword ptr [rip + mod_menu_data_1be0cc]
	movups xmmword ptr [rdi + 44], xmm0
	movaps xmm0, xmmword ptr [rip + mod_menu_block_1be0c0]
	movups xmmword ptr [rdi + 32], xmm0
	movaps xmm0, xmmword ptr [rip + mod_menu_block_1be0b0]
	movups xmmword ptr [rdi + 16], xmm0
	movaps xmm0, xmmword ptr [rip + mod_menu_block_1be0a0]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_menu_style, . - get_menu_style
.endif

// Stores two callbacks for the mods' menu settings.
.ifndef FROM_C_set_settings_menu_callbacks
	.section .text.set_settings_menu_callbacks,"ax",@progbits
	.globl set_settings_menu_callbacks
	.type set_settings_menu_callbacks,@function
set_settings_menu_callbacks:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + mod_menu_long_21f670], rdi
	mov qword ptr [rip + mod_menu_long_21f678], rsi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	mov rax, qword ptr [rip + mod_menu_long_21f680]
	cmp rax, 16
	.byte 0x72,0x0a
	inc qword ptr [rip + mod_menu_block_21f698]
	xor eax, eax
	ret
	.size set_settings_menu_callbacks, . - set_settings_menu_callbacks
.endif

// Adds a new empty mod entry to the menu and returns its number.
.ifndef FROM_C_add_mod_menu_record
	.section .text.add_mod_menu_record,"ax",@progbits
	.globl add_mod_menu_record
	.type add_mod_menu_record,@function
add_mod_menu_record:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea rcx, [rax + 1]
	mov qword ptr [rip + mod_menu_long_21f680], rcx
	imul rbx, rax, 52
	lea r14, [rip + aIiiffb]
	lea rax, [r14 + rbx]
	test rdi, rdi
	lea rsi, [rip + text_158a67]
	cmovne rsi, rdi
	mov edx, 47
	mov rdi, rax
	call strncpy
	mov byte ptr [rbx + r14 + 47], 0
	mov dword ptr [rbx + r14 + 48], 0
	mov eax, dword ptr [rip + mod_menu_long_21f680]
	pop rbx
	pop r14
	pop rbp
	ret
	nop dword ptr [rax]
	.size add_mod_menu_record, . - add_mod_menu_record
.endif

// Appends an item to a mod's list, up to 128 in all, and counts it.
.ifndef FROM_C_add_mod_menu_item
	.section .text.add_mod_menu_item,"ax",@progbits
	.globl add_mod_menu_item
	.type add_mod_menu_item,@function
add_mod_menu_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	test edi, edi
	jle .L1b5ec
	test rsi, rsi
	je .L1b5ec
	mov ebx, edi
	mov eax, edi
	cmp qword ptr [rip + mod_menu_long_21f680], rax
	jb .L1b5ec
	cmp qword ptr [rip + mod_menu_long_21f9f0], 128
	jae .L1b5ec
	mov dword ptr [rbp - 28], 0
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 40], 0
	lea rax, [rsi + 4]
	lea rdi, [rbp - 28]
	mov edx, 4
	mov r14, rsi
	mov rsi, rax
	call memcpy_import
	lea rsi, [r14 + 8]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	add r14, 48
	lea rdi, [rbp - 40]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov r14, qword ptr [rip + mod_menu_long_21f9f0]
	lea rax, [r14 + 1]
	mov qword ptr [rip + mod_menu_long_21f9f0], rax
	shl r14, 6
	lea r15, [rip + aIiiibiibiii]
	mov dword ptr [r14 + r15], ebx
	mov eax, dword ptr [rbp - 28]
	mov dword ptr [r14 + r15 + 4], eax
	lea rdi, [r14 + r15]
	add rdi, 8
	mov rax, qword ptr [rbp - 48]
	test rax, rax
	lea rsi, [rip + text_158a67]
	cmovne rsi, rax
	mov edx, 47
	call strncpy
	mov byte ptr [r14 + r15 + 55], 0
	mov rax, qword ptr [rbp - 40]
	mov qword ptr [r14 + r15 + 56], rax
	dec ebx
	imul rcx, rbx, 52
	lea rdx, [rip + aIiiffb]
	mov eax, dword ptr [rcx + rdx + 48]
	lea esi, [rax + 1]
	mov dword ptr [rcx + rdx + 48], esi
	jmp .L1b5f8
.L1b5ec:
	inc qword ptr [rip + mod_menu_data_21f6a0]
	mov eax, 4294967295
.L1b5f8:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size add_mod_menu_item, . - add_mod_menu_item
.endif

// Opens the mods' menu when at least one mod has registered.
.ifndef FROM_C_open_mod_menu
	.section .text.open_mod_menu,"ax",@progbits
	.globl open_mod_menu
	.type open_mod_menu,@function
open_mod_menu:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + mod_menu_long_21f680]
	test rax, rax
	je .L1b64c
	xor ecx, ecx
	cmp rax, 1
	sete cl
	mov qword ptr [rip + mod_menu_long_21f630], 1
	mov dword ptr [rip + mod_menu_int_21f640], ecx
	mov qword ptr [rip + mod_menu_long_21f644], 0
	mov byte ptr [rip + mod_menu_byte_221a00], 1
.L1b64c:
	pop rbp
	ret
	.byte 0x66,0x90
	.size open_mod_menu, . - open_mod_menu
.endif

// Clears the open flag and depth of the mods' menu.
.ifndef FROM_C_close_mod_menu
	.section .text.close_mod_menu,"ax",@progbits
	.globl close_mod_menu
	.type close_mod_menu,@function
close_mod_menu:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + mod_menu_byte_221a00], 0
	mov qword ptr [rip + mod_menu_long_21f630], 0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size close_mod_menu, . - close_mod_menu
.endif

// Returns the menu's open flag.
.ifndef FROM_C_is_mod_menu_open
	.section .text.is_mod_menu_open,"ax",@progbits
	.globl is_mod_menu_open
	.type is_mod_menu_open,@function
is_mod_menu_open:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rip + mod_menu_byte_221a00]
	pop rbp
	ret
	nop dword ptr [rax]
	.size is_mod_menu_open, . - is_mod_menu_open
.endif

// Handles the keys of the mods' menu and draws its current page.
.ifndef FROM_C_update_and_draw_mod_menu
	.section .text.update_and_draw_mod_menu,"ax",@progbits
	.globl update_and_draw_mod_menu
	.type update_and_draw_mod_menu,@function
update_and_draw_mod_menu:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	call is_menu_fifth_action_pressed
	movzx ecx, byte ptr [rip + mod_menu_byte_221a00]
	test al, al
	je .L1b6d1
	mov rax, qword ptr [rip + mod_menu_long_21f680]
	test rax, rax
	setne dl
	or dl, cl
	test dl, 1
	je .L1b70b
	test cl, 1
	je .L1b719
	mov byte ptr [rip + mod_menu_byte_221a00], 0
	mov qword ptr [rip + mod_menu_long_21f630], 0
	jmp .L1bcd9
.L1b6d1:
	cmp qword ptr [rip + mod_menu_long_21f630], 0
	setne al
	and al, cl
	cmp al, 1
	jne .L1b70b
	call is_menu_fourth_action_pressed
	test al, al
	je .L1b753
	mov rax, qword ptr [rip + mod_menu_long_21f630]
	cmp rax, 2
	jb .L1b793
	dec rax
	mov qword ptr [rip + mod_menu_long_21f630], rax
	jmp .L1b95f
.L1b70b:
	test cl, 1
	jne .L1b96c
	jmp .L1bcd9
.L1b719:
	test rax, rax
	je .L1b95f
	xor ecx, ecx
	cmp rax, 1
	sete cl
	mov qword ptr [rip + mod_menu_long_21f630], 1
	mov dword ptr [rip + mod_menu_int_21f640], ecx
	mov qword ptr [rip + mod_menu_long_21f644], 0
	mov byte ptr [rip + mod_menu_byte_221a00], 1
	jmp .L1b96c
.L1b753:
	call is_menu_first_action_pressed
	lea rbx, [rip + mod_menu_int_21f640]
	test al, al
	je .L1b7fb
	mov rax, qword ptr [rip + mod_menu_long_21f630]
	dec rax
	lea rcx, [rax + 2*rax]
	movsxd rax, dword ptr [rbx + 4*rcx]
	test rax, rax
	je .L1b7a8
	imul rax, rax, 52
	lea rdx, [rip + aIiiffb]
	mov edi, dword ptr [rax + rdx - 4]
	test edi, edi
	jg .L1b7b2
	jmp .L1b7fb
.L1b793:
	mov byte ptr [rip + mod_menu_byte_221a00], 0
	xor eax, eax
	mov qword ptr [rip + mod_menu_long_21f630], rax
	jmp .L1b95f
.L1b7a8:
	mov edi, dword ptr [rip + mod_menu_long_21f680]
	test edi, edi
	jle .L1b7fb
.L1b7b2:
	mov eax, dword ptr [rbx + 4*rcx + 4]
	mov esi, dword ptr [rbx + 4*rcx + 8]
	add eax, edi
	dec eax
	cdq
	idiv edi
	mov dword ptr [rbx + 4*rcx + 4], edx
	movzx edi, byte ptr [rip + mod_menu_data_1be0b4]
	lea rax, [rbx + 4*rcx]
	add rax, 8
	cmp edx, esi
	jge .L1b7dc
	mov dword ptr [rax], edx
	mov esi, edx
.L1b7dc:
	lea r8d, [rsi + rdi]
	mov ecx, edx
	sub ecx, edi
	inc ecx
	cmp edx, r8d
	cmovl ecx, esi
	jge .L1b7f2
	test ecx, ecx
	jns .L1b7fb
.L1b7f2:
	xor edx, edx
	test ecx, ecx
	cmovg edx, ecx
	mov dword ptr [rax], edx
.L1b7fb:
	call is_menu_second_action_pressed
	test al, al
	je .L1b883
	mov rax, qword ptr [rip + mod_menu_long_21f630]
	dec rax
	lea rcx, [rax + 2*rax]
	movsxd rax, dword ptr [rbx + 4*rcx]
	test rax, rax
	je .L1b830
	imul rax, rax, 52
	lea rdx, [rip + aIiiffb]
	mov edi, dword ptr [rax + rdx - 4]
	test edi, edi
	jg .L1b83a
	jmp .L1b883
.L1b830:
	mov edi, dword ptr [rip + mod_menu_long_21f680]
	test edi, edi
	jle .L1b883
.L1b83a:
	mov eax, dword ptr [rbx + 4*rcx + 4]
	mov esi, dword ptr [rbx + 4*rcx + 8]
	add eax, edi
	inc eax
	cdq
	idiv edi
	mov dword ptr [rbx + 4*rcx + 4], edx
	movzx edi, byte ptr [rip + mod_menu_data_1be0b4]
	lea rax, [rbx + 4*rcx]
	add rax, 8
	cmp edx, esi
	jge .L1b864
	mov dword ptr [rax], edx
	mov esi, edx
.L1b864:
	lea r8d, [rsi + rdi]
	mov ecx, edx
	sub ecx, edi
	inc ecx
	cmp edx, r8d
	cmovl ecx, esi
	jge .L1b87a
	test ecx, ecx
	jns .L1b883
.L1b87a:
	xor edx, edx
	test ecx, ecx
	cmovg edx, ecx
	mov dword ptr [rax], edx
.L1b883:
	call is_menu_third_action_pressed
	test al, al
	je .L1b95f
	mov rax, qword ptr [rip + mod_menu_long_21f630]
	lea rcx, [rax - 1]
	lea rcx, [rcx + 2*rcx]
	movsxd rsi, dword ptr [rbx + 4*rcx]
	test rsi, rsi
	je .L1b8f5
	imul rax, rsi, 52
	lea rdx, [rip + aIiiffb]
	cmp dword ptr [rax + rdx - 4], 0
	jle .L1b95f
	mov rax, qword ptr [rip + mod_menu_long_21f9f0]
	test rax, rax
	je .L1b958
	mov edx, dword ptr [rbx + 4*rcx + 4]
	xor edi, edi
	lea rcx, [rip + aIiiibiibiii]
	jmp .L1b8e9
	nop dword ptr [rax]
.L1b8e0:
	add rcx, 64
	dec rax
	je .L1b958
.L1b8e9:
	cmp dword ptr [rcx], esi
	jne .L1b8e0
	cmp edi, edx
	je .L1b927
	inc edi
	jmp .L1b8e0
.L1b8f5:
	cmp rax, 3
	ja .L1b95f
	cmp dword ptr [rip + mod_menu_long_21f680], 0
	jle .L1b95f
	mov ecx, dword ptr [rbx + 4*rcx + 4]
	inc ecx
	lea rdx, [rax + 1]
	mov qword ptr [rip + mod_menu_long_21f630], rdx
	lea rax, [rax + 2*rax]
	mov dword ptr [rbx + 4*rax], ecx
	mov qword ptr [rbx + 4*rax + 4], 0
	jmp .L1b95f
.L1b927:
	mov rdi, qword ptr [rcx + 56]
	test rdi, rdi
	je .L1b958
	inc qword ptr [rip + mod_menu_block_21f688]
	mov rax, qword ptr [rip + mod_menu_long_21f670]
	test rax, rax
	lea r8, [rip + call_given_callback]
	cmovne r8, rax
	mov rcx, qword ptr [rip + mod_menu_long_21f678]
	call r8
	jmp .L1b95f
.L1b958:
	inc qword ptr [rip + mod_menu_data_21f690]
.L1b95f:
	cmp byte ptr [rip + mod_menu_byte_221a00], 0
	je .L1bcd9
.L1b96c:
	mov edi, 62560
	call block_keys_for_frames
	cmp byte ptr [rip + mod_menu_byte_221a00], 1
	jne .L1bcd9
	mov rax, qword ptr [rip + mod_menu_long_21f630]
	test rax, rax
	je .L1bcd9
	dec rax
	lea r13, [rax + 2*rax]
	lea r14, [rip + mod_menu_int_21f640]
	movsxd rax, dword ptr [r14 + 4*r13]
	test rax, rax
	je .L1b9bb
	imul rax, rax, 52
	lea rcx, [rip + aIiiffb]
	mov ebx, dword ptr [rax + rcx - 4]
	jmp .L1b9c1
.L1b9bb:
	mov ebx, dword ptr [rip + mod_menu_long_21f680]
.L1b9c1:
	mov r15d, ebx
	sub r15d, dword ptr [r14 + 4*r13 + 8]
	movzx eax, byte ptr [rip + mod_menu_data_1be0b4]
	cmp r15d, eax
	cmovge r15d, eax
	cmp r15d, 2
	mov eax, 1
	cmovge eax, r15d
	cvtsi2ss xmm1, eax
	mulss xmm1, dword ptr [rip + mod_menu_block_1be0b0]
	movss dword ptr [rbp - 56], xmm1
	lea r12, [r14 + 4*r13]
	movss xmm3, dword ptr [rip + mod_menu_data_1be0ac]
	movaps xmm0, xmm3
	addss xmm0, xmm1
	movss dword ptr [rbp - 44], xmm0
	movss xmm0, dword ptr [rip + mod_menu_block_1be0a0]
	movss xmm1, dword ptr [rip + mod_menu_data_1be0a4]
	movss xmm2, dword ptr [rip + mod_menu_data_1be0a8]
	mov edi, dword ptr [rip + mod_menu_data_1be0c5]
	xorps xmm4, xmm4
	xor esi, esi
	call queue_rectangle
	movss xmm0, dword ptr [rip + mod_menu_block_1be0a0]
	movss xmm1, dword ptr [rip + mod_menu_data_1be0a4]
	addss xmm1, dword ptr [rip + mod_menu_data_1be0ac]
	movss xmm2, dword ptr [rip + mod_menu_data_1be0a8]
	mov edi, dword ptr [rip + mod_menu_data_1be0c1]
	xorps xmm4, xmm4
	movss xmm3, dword ptr [rbp - 56]
	xor esi, esi
	call queue_rectangle
	movss xmm0, dword ptr [rip + mod_menu_block_1be0a0]
	movss xmm1, dword ptr [rip + mod_menu_data_1be0a4]
	movss xmm2, dword ptr [rip + mod_menu_data_1be0a8]
	movss xmm4, dword ptr [rip + mod_menu_data_1be0bc]
	mov edi, dword ptr [rip + mod_menu_int_1be0d5]
	movss xmm3, dword ptr [rbp - 44]
	mov esi, 3
	call queue_outlined_shape
	cmp byte ptr [rip + mod_menu_block_1be0c0], 0
	je .L1bb7e
	mov ecx, dword ptr [r14 + 4*r13 + 4]
	inc ecx
	test ebx, ebx
	cmove ecx, ebx
	lea rdx, [rip + aDD]
	lea rdi, [rbp - 80]
	mov esi, 16
	mov r8d, ebx
	xor eax, eax
	call measure_text_length_import
	mov eax, dword ptr [r12]
	lea ecx, [rax - 1]
	movsxd rcx, ecx
	imul rcx, rcx, 52
	lea rdx, [rip + aIiiffb]
	add rdx, rcx
	cmp eax, 1
	lea rdi, [rip + aMenu]
	cmovae rdi, rdx
	movss xmm0, dword ptr [rip + mod_menu_block_1be0a0]
	addss xmm0, dword ptr [rip + int_16c7c0]
	movss xmm1, dword ptr [rip + mod_menu_data_1be0a4]
	addss xmm1, dword ptr [rip + mod_menu_int_16ca4c]
	movss xmm2, dword ptr [rip + mod_menu_data_1be0b8]
	mov esi, dword ptr [rip + mod_menu_data_1be0cd]
	mov edx, 2
	xor ecx, ecx
	xor r8d, r8d
	call queue_text
	movss xmm0, dword ptr [rip + mod_menu_block_1be0a0]
	addss xmm0, dword ptr [rip + mod_menu_data_1be0a8]
	addss xmm0, dword ptr [rip + mod_menu_int_16c828]
	movss xmm1, dword ptr [rip + mod_menu_int_16ca4c]
	addss xmm1, dword ptr [rip + mod_menu_data_1be0a4]
	movss xmm2, dword ptr [rip + mod_menu_data_1be0b8]
	mov esi, dword ptr [rip + mod_menu_data_1be0cd]
	lea rdi, [rbp - 80]
	mov edx, 2
	xor ecx, ecx
	xor r8d, r8d
	call queue_text
.L1bb7e:
	mov qword ptr [rbp - 56], r12
	test r15d, r15d
	jle .L1bcd9
	lea rbx, [r14 + 4*r13]
	add rbx, 8
	xor r14d, r14d
	jmp .L1bbfc
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1bba0:
	imul rdi, r13, 52
	lea rax, [rip + aIiiffb]
	add rdi, rax
.L1bbae:
	xor eax, eax
	cmp r13d, r12d
	sete al
	movss xmm0, dword ptr [rip + mod_menu_block_1be0a0]
	addss xmm0, dword ptr [rip + int_16c7c0]
	addss xmm1, dword ptr [rip + mod_menu_int_16c74c]
	movss xmm2, dword ptr [rip + mod_menu_data_1be0b8]
	lea rcx, [rip + mod_menu_block_1be0a0]
	mov esi, dword ptr [rcx + 4*rax + 45]
	mov edx, 2
	xor ecx, ecx
	xor r8d, r8d
	call queue_text
.L1bbf0:
	inc r14d
	cmp r14d, r15d
	je .L1bcd9
.L1bbfc:
	movsxd r13, dword ptr [rbx]
	movsxd rax, r14d
	add r13, rax
	movss xmm0, dword ptr [rip + mod_menu_data_1be0a4]
	addss xmm0, dword ptr [rip + mod_menu_data_1be0ac]
	movss xmm3, dword ptr [rip + mod_menu_block_1be0b0]
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	mulss xmm1, xmm3
	addss xmm1, xmm0
	mov r12d, dword ptr [rbx - 4]
	cmp r13d, r12d
	jne .L1bc67
	movss xmm0, dword ptr [rip + mod_menu_block_1be0a0]
	movss xmm2, dword ptr [rip + mod_menu_data_1be0a8]
	mov edi, dword ptr [rip + mod_menu_data_1be0c9]
	xorps xmm4, xmm4
	movss dword ptr [rbp - 44], xmm1
	movss xmm1, dword ptr [rbp - 44]
	mov esi, 1
	call queue_rectangle
	movss xmm1, dword ptr [rbp - 44]
.L1bc67:
	cmp byte ptr [rip + mod_menu_block_1be0c0], 0
	je .L1bbf0
	mov rax, qword ptr [rbp - 56]
	mov eax, dword ptr [rax]
	test eax, eax
	je .L1bba0
	mov rdx, qword ptr [rip + mod_menu_long_21f9f0]
	test rdx, rdx
	je .L1bcc0
	xor esi, esi
	lea rcx, [rip + aIiiibiibiii]
	jmp .L1bca9
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1bca0:
	add rcx, 64
	dec rdx
	je .L1bcc0
.L1bca9:
	cmp dword ptr [rcx], eax
	jne .L1bca0
	cmp esi, r13d
	je .L1bcc2
	inc esi
	jmp .L1bca0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1bcc0:
	xor ecx, ecx
.L1bcc2:
	lea rdi, [rcx + 8]
	test rcx, rcx
	lea rax, [rip + text_158a67]
	cmove rdi, rax
	jmp .L1bbae
.L1bcd9:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size update_and_draw_mod_menu, . - update_and_draw_mod_menu
.endif

// Fills a record with open flag, depth, selection and item count.
.ifndef FROM_C_get_mod_menu_state
	.section .text.get_mod_menu_state,"ax",@progbits
	.globl get_mod_menu_state
	.type get_mod_menu_state,@function
get_mod_menu_state:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	movzx ecx, byte ptr [rip + mod_menu_byte_221a00]
	mov byte ptr [rdi], cl
	mov rcx, qword ptr [rip + mod_menu_long_21f630]
	mov qword ptr [rdi + 24], rcx
	test rcx, rcx
	je .L1bd5c
	lea rdx, [rcx + 2*rcx]
	lea rsi, [rip + mod_menu_int_21f640]
	mov rcx, qword ptr [rsi + 4*rdx - 12]
	mov qword ptr [rax + 4], rcx
	mov edx, dword ptr [rsi + 4*rdx - 4]
	mov dword ptr [rax + 12], edx
	test ecx, ecx
	je .L1bd53
	dec ecx
	movsxd rcx, ecx
	imul rcx, rcx, 52
	lea rdx, [rip + aIiiffb]
	mov ecx, dword ptr [rcx + rdx + 48]
	jmp .L1bd59
.L1bd53:
	mov ecx, dword ptr [rip + mod_menu_long_21f680]
.L1bd59:
	mov dword ptr [rax + 16], ecx
.L1bd5c:
	pop rbp
	ret
	.byte 0x66,0x90
	mov r8, qword ptr [rip + mod_menu_long_21f9f0]
	xor eax, eax
	test r8, r8
	.byte 0x74,0x48
	.size get_mod_menu_state, . - get_mod_menu_state
.endif

// Finds the n-th item of a mod and returns its fields.
.ifndef FROM_C_get_mod_menu_item
	.section .text.get_mod_menu_item,"ax",@progbits
	.globl get_mod_menu_item
	.type get_mod_menu_item,@function
get_mod_menu_item:
	push rbp
	mov rbp, rsp
	lea rcx, [rip + aIiiibiibiii]
	jmp .L1bd89
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1bd80:
	add rcx, 64
	dec r8
	je .L1bdb3
.L1bd89:
	cmp dword ptr [rcx], edi
	jne .L1bd80
	cmp eax, esi
	je .L1bd95
	inc eax
	jmp .L1bd80
.L1bd95:
	test rdx, rdx
	je .L1bdb3
	mov eax, dword ptr [rcx + 4]
	mov rsi, qword ptr [rcx + 56]
	add rcx, 8
	mov dword ptr [rdx], eax
	mov qword ptr [rdx + 8], rcx
	mov qword ptr [rdx + 16], rsi
	mov al, 1
	jmp .L1bdb5
.L1bdb3:
	xor eax, eax
.L1bdb5:
	pop rbp
	.globl inside_1bdb6
inside_1bdb6:
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_mod_menu_item, . - get_mod_menu_item
.endif

// Returns the number of registered mod menus.
.ifndef FROM_C_get_mod_menu_count
	.section .text.get_mod_menu_count,"ax",@progbits
	.globl get_mod_menu_count
	.type get_mod_menu_count,@function
get_mod_menu_count:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + mod_menu_long_21f680]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_mod_menu_count, . - get_mod_menu_count
.endif

// Copies the menu counters into the caller's record.
.ifndef FROM_C_get_mod_menu_statistics
	.section .text.get_mod_menu_statistics,"ax",@progbits
	.globl get_mod_menu_statistics
	.type get_mod_menu_statistics,@function
get_mod_menu_statistics:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	movups xmm0, xmmword ptr [rip + mod_menu_block_21f698]
	movups xmmword ptr [rdi + 16], xmm0
	movups xmm0, xmmword ptr [rip + mod_menu_block_21f688]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x66,0x90
	.size get_mod_menu_statistics, . - get_mod_menu_statistics
.endif

// Clears all mod menu data and restores the default style.
.ifndef FROM_C_reset_mod_menu
	.section .text.reset_mod_menu,"ax",@progbits
	.globl reset_mod_menu
	.type reset_mod_menu,@function
reset_mod_menu:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + mod_menu_long_21f680], 0
	mov qword ptr [rip + mod_menu_long_21f9f0], 0
	mov qword ptr [rip + mod_menu_long_21f630], 0
	mov byte ptr [rip + mod_menu_byte_221a00], 0
	movaps xmm0, xmmword ptr [rip + mod_menu_block_16b570]
	movaps xmmword ptr [rip + mod_menu_block_1be0a0], xmm0
	mov dword ptr [rip + mod_menu_block_1be0b0], 1024416809
	mov byte ptr [rip + mod_menu_data_1be0b4], 8
	mov word ptr [rip + mod_menu_data_1be0b5], 0
	mov byte ptr [rip + mod_menu_data_1be0b7], 0
	movsd xmm0, qword ptr [rip + mod_menu_long_16b400]
	movsd qword ptr [rip + mod_menu_data_1be0b8], xmm0
	movaps xmm0, xmmword ptr [rip + mod_menu_block_16b350]
	movaps xmmword ptr [rip + mod_menu_block_1be0c0], xmm0
	movabs rax, 8658391281498196735
	mov qword ptr [rip + mod_menu_data_1be0d0], rax
	mov byte ptr [rip + mod_menu_data_1be0d8], -1
	mov word ptr [rip + mod_menu_short_1be0d9], 0
	mov byte ptr [rip + mod_menu_byte_1be0db], 0
	mov qword ptr [rip + mod_menu_long_21f670], 0
	mov qword ptr [rip + mod_menu_long_21f678], 0
	lea rdi, [rip + mod_menu_block_21f688]
	mov edx, 32
	xor esi, esi
	pop rbp
	jmp memset
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size reset_mod_menu, . - reset_mod_menu
.endif

// Adds a mod menu when fewer than 16 exist, else counts a refusal.
.ifndef FROM_C_register_mod_menu
	.section .text.register_mod_menu,"ax",@progbits
	.globl register_mod_menu
	.type register_mod_menu,@function
register_mod_menu:
	mov rax, qword ptr [rip + mod_menu_long_21f680]
	cmp rax, 16
	.byte 0x72,0x0a
	inc qword ptr [rip + mod_menu_block_21f698]
	xor eax, eax
	ret
	.size register_mod_menu, . - register_mod_menu
.endif

// Appends the new record and returns its number.
.ifndef FROM_C_append_mod_menu_record
	.section .text.append_mod_menu_record,"ax",@progbits
	.globl append_mod_menu_record
	.type append_mod_menu_record,@function
append_mod_menu_record:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea rcx, [rax + 1]
	mov qword ptr [rip + mod_menu_long_21f680], rcx
	imul rbx, rax, 52
	lea r14, [rip + aIiiffb]
	lea rdi, [r14 + rbx]
	test rsi, rsi
	lea rax, [rip + text_158a67]
	cmovne rax, rsi
	mov edx, 47
	mov rsi, rax
	call strncpy
	mov byte ptr [rbx + r14 + 47], 0
	mov dword ptr [rbx + r14 + 48], 0
	mov eax, dword ptr [rip + mod_menu_long_21f680]
	pop rbx
	pop r14
	pop rbp
	ret
	nop dword ptr [rax]
	.size append_mod_menu_record, . - append_mod_menu_record
.endif

// Adds a menu item and returns whether it worked.
.ifndef FROM_C_try_add_mod_menu_item
	.section .text.try_add_mod_menu_item,"ax",@progbits
	.globl try_add_mod_menu_item
	.type try_add_mod_menu_item,@function
try_add_mod_menu_item:
	push rbp
	mov rbp, rsp
	call add_mod_menu_item
	not eax
	shr eax, 31
	pop rbp
	ret
	.size try_add_mod_menu_item, . - try_add_mod_menu_item
.endif

// Exported wrapper that registers a mod menu.
.ifndef FROM_C_export_register_mod_menu
	.section .text.export_register_mod_menu,"ax",@progbits
	.globl export_register_mod_menu
	.type export_register_mod_menu,@function
export_register_mod_menu:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp register_mod_menu
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_register_mod_menu, . - export_register_mod_menu
.endif

// Exported wrapper that adds an item to a mod menu.
.ifndef FROM_C_export_add_mod_menu_item
	.section .text.export_add_mod_menu_item,"ax",@progbits
	.globl export_add_mod_menu_item
	.type export_add_mod_menu_item,@function
export_add_mod_menu_item:
	push rbp
	mov rbp, rsp
	movsxd rdi, edi
	pop rbp
	jmp try_add_mod_menu_item
	nop dword ptr [rax]
	.size export_add_mod_menu_item, . - export_add_mod_menu_item
.endif

// Edits the game's pause menu layout file to add the host's Settings row.
.ifndef FROM_C_add_menu_rows_to_layout
	.section .text.add_menu_rows_to_layout,"ax",@progbits
	.globl add_menu_rows_to_layout
	.type add_menu_rows_to_layout,@function
add_menu_rows_to_layout:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1016
	mov rbx, r9
	mov qword ptr [rbp - 232], rdx
	cmp esi, 5
	jb .L54511
	mov r12, rdi
	cmp dword ptr [rdi], 809910866
	jne .L54511
	mov r13d, ecx
	mov r15d, esi
	mov edi, 8200
	mov qword ptr [rbp - 104], r8
	call malloc
	test rax, rax
	je .L54511
	mov r14, rax
	mov qword ptr [rbp - 120], rbx
	lea rax, [rbp - 216]
	mov qword ptr [rax], r12
	mov dword ptr [rax + 8], r15d
	mov qword ptr [rax + 12], 4
	mov dword ptr [rbp - 128], r13d
	mov eax, r13d
	mov qword ptr [rbp - 248], rax
	lea rax, [8*rax]
	lea rax, [rax + 2*rax]
	mov qword ptr [rbp - 144], rax
	mov ecx, 4294967295
	mov r13d, 1024
	xor eax, eax
	mov qword ptr [rbp - 224], rax
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 180], 0
	mov dword ptr [rbp - 96], 1024
	mov dword ptr [rbp - 176], 0
	mov dword ptr [rbp - 80], 0
	xor ebx, ebx
	xor eax, eax
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 192], r15
	mov qword ptr [rbp - 72], r12
	mov qword ptr [rbp - 112], r14
.L54212:
	mov dword ptr [rbp - 56], ecx
	lea rdi, [rbp - 216]
	lea rsi, [rbp - 168]
	call read_layout_node_if_room
	test al, al
	je .L54543
	mov eax, dword ptr [rbp - 200]
	mov dword ptr [rbp - 64], eax
	cmp eax, 1024
	ja .L54543
	cmp byte ptr [rbp - 152], 0
	je .L542b4
	mov eax, dword ptr [rbp - 168]
	lea ecx, [rax + 2]
	mov rdx, qword ptr [rbp - 216]
	movzx ecx, byte ptr [rdx + rcx]
	lea esi, [rax + 3]
	movzx edx, byte ptr [rdx + rsi]
	shl edx, 8
	or edx, ecx
	add eax, 4
	mov ecx, ebx
	mov dword ptr [r14 + 8*rcx], eax
	mov dword ptr [r14 + 8*rcx + 4], edx
	mov rdi, r12
	mov rsi, r14
	mov edx, ebx
	lea rcx, [rip + aHashparameter]
	call is_layout_name_equal
	test al, al
	cmovne r13d, ebx
	mov rdi, r12
	mov rsi, r14
	mov edx, ebx
	lea rcx, [rip + aEventchannel]
	call is_layout_name_equal
	test al, al
	mov eax, dword ptr [rbp - 96]
	cmovne eax, ebx
	mov dword ptr [rbp - 96], eax
.L542b4:
	mov eax, dword ptr [rbp - 156]
	cmp eax, 65533
	je .L542fe
	cmp eax, 65535
	jne .L543db
	mov rax, qword ptr [rbp - 88]
	test eax, eax
	mov edx, dword ptr [rbp - 56]
	jle .L54a90
	dec eax
	cmp eax, edx
	jne .L5441c
	mov eax, 4294967295
	mov ecx, dword ptr [rbp - 160]
	mov dword ptr [rbp - 44], ecx
	mov ecx, edx
	mov qword ptr [rbp - 88], rcx
	jmp .L5447d
.L542fe:
	mov dword ptr [rbp - 92], r13d
	mov ecx, dword ptr [rbp - 164]
	mov r14d, dword ptr [rbp - 160]
	mov rax, rcx
	mov qword ptr [rbp - 136], rcx
	sub r14d, ecx
	cmp dword ptr [rbp - 128], 0
	jle .L54374
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 136]
	lea rbx, [rax + rcx]
	mov r13d, r14d
	xor r12d, r12d
.L54337:
	mov rax, qword ptr [rbp - 232]
	mov r15, qword ptr [rax + r12]
	mov rdi, r15
	call strlen
	inc eax
	cmp r14d, eax
	jne .L54367
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r13
	call strncasecmp
	test eax, eax
	je .L54533
.L54367:
	add r12, 24
	cmp qword ptr [rbp - 144], r12
	jne .L54337
.L54374:
	mov edx, dword ptr [rbp - 56]
	test edx, edx
	js .L54422
	cmp r14d, 12
	jne .L54422
	mov r12, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 136]
	mov rax, qword ptr [r12 + rsi]
	movabs rcx, 6870316334582811984
	xor rax, rcx
	mov ecx, dword ptr [r12 + rsi + 8]
	xor rcx, 5522771
	or rcx, rax
	mov ecx, dword ptr [rbp - 80]
	movzx ecx, cl
	mov eax, 1
	cmove ecx, eax
	mov dword ptr [rbp - 80], ecx
	mov eax, edx
	mov r14, qword ptr [rbp - 112]
	mov r15, qword ptr [rbp - 192]
	mov r13d, dword ptr [rbp - 92]
	jmp .L5447d
.L543db:
	cmp eax, 4095
	ja .L54417
	mov rsi, qword ptr [rbp - 88]
	cmp esi, 64
	je .L54a99
	mov ecx, dword ptr [rbp - 168]
	movsxd rdx, esi
	inc esi
	mov qword ptr [rbp - 88], rsi
	lea rdx, [rdx + 2*rdx]
	mov dword ptr [rbp + 4*rdx - 1056], ecx
	mov dword ptr [rbp + 4*rdx - 1052], eax
	mov dword ptr [rbp + 4*rdx - 1048], ebx
.L54417:
	mov eax, dword ptr [rbp - 56]
	jmp .L5447d
.L5441c:
	mov qword ptr [rbp - 88], rax
	jmp .L54473
.L54422:
	mov rbx, qword ptr [rbp - 88]
	cmp ebx, 3
	mov r15, qword ptr [rbp - 192]
	mov r12, qword ptr [rbp - 72]
	mov r13d, dword ptr [rbp - 92]
	jl .L54477
	cmp r14d, 26
	jne .L54477
	mov rax, qword ptr [rbp - 136]
	movdqu xmm0, xmmword ptr [r12 + rax]
	pxor xmm0, xmmword ptr [rip + mod_menu_block_16b270]
	movdqu xmm1, xmmword ptr [r12 + rax + 10]
	pxor xmm1, xmmword ptr [rip + mod_menu_block_16bae0]
	por xmm1, xmm0
	ptest xmm1, xmm1
	mov r14, qword ptr [rbp - 112]
	je .L54494
.L54473:
	mov eax, edx
	jmp .L5447d
.L54477:
	mov eax, edx
	mov r14, qword ptr [rbp - 112]
.L5447d:
	mov ebx, dword ptr [rbp - 64]
	mov ecx, eax
	cmp dword ptr [rbp - 204], r15d
	jb .L54212
	jmp .L5454f
.L54494:
	lea eax, [rbx - 1]
	lea rax, [rax + 2*rax]
	mov edx, dword ptr [rbp + 4*rax - 1052]
	mov rdi, r12
	mov rsi, r14
	lea rcx, [rip + aName]
	call is_layout_name_equal
	test al, al
	je .L54417
	lea eax, [rbx - 3]
	lea rax, [rax + 2*rax]
	mov edx, dword ptr [rbp + 4*rax - 1052]
	mov rdi, r12
	mov rsi, r14
	lea rcx, [rip + aChildren]
	call is_layout_name_equal
	test al, al
	je .L54417
	inc dword ptr [rbp - 176]
	lea eax, [rbx - 2]
	lea rcx, [rax + 2*rax]
	mov edx, dword ptr [rbp + 4*rcx - 1056]
	mov qword ptr [rbp - 224], rdx
	mov ecx, dword ptr [rbp + 4*rcx - 1048]
	mov dword ptr [rbp - 180], ecx
	jmp .L5447d
.L54511:
	lea rax, [rip + aItIsNoLayoutFi]
	mov qword ptr [rbx], rax
	xor r15d, r15d
.L5451e:
	mov eax, r15d
	add rsp, 1016
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L54533:
	lea rcx, [rip + aItHasOurRowsAl]
	mov r14, qword ptr [rbp - 112]
	jmp .L54aa9
.L54543:
	lea rcx, [rip + aItDoesNotReadA]
	jmp .L54aa9
.L5454f:
	cmp dword ptr [rbp - 88], 0
	je .L54561
	lea rcx, [rip + aItDoesNotEndWh]
	jmp .L54aa9
.L54561:
	lea rcx, [rip + aTheSettingsRow]
	cmp dword ptr [rbp - 176], 1
	jne .L54aa9
	cmp dword ptr [rbp - 44], 0
	mov rdi, qword ptr [rbp - 104]
	je .L54aa9
	cmp byte ptr [rbp - 80], 0
	je .L54aa2
	lea rcx, [rip + aNoEventWithANa]
	cmp r13d, 1024
	je .L54aa9
	cmp dword ptr [rbp - 96], 1024
	je .L54aa9
	mov rax, qword ptr [rbp - 120]
	mov qword ptr [rax], 0
	mov qword ptr [rbp - 168], rdi
	mov ebx, dword ptr [rbp - 44]
	mov rsi, r12
	mov rdx, rbx
	call memcpy_import
	cmp dword ptr [rbp - 128], 0
	jle .L54ac0
	mov qword ptr [rbp - 240], rbx
	movabs rax, 7882834581264823145
	movabs rcx, 5503190117789291088
	movabs rdx, 32483346235028581
	movabs rsi, 6007640710445621108
	xor edi, edi
	mov qword ptr [rbp - 120], rdi
	lea rbx, [rbp - 1056]
	movq xmm1, rcx
	movq xmm0, rax
	punpcklqdq xmm1, xmm0
	movdqa xmmword ptr [rbp - 288], xmm1
	movq xmm1, rsi
	movq xmm0, rdx
	punpcklqdq xmm1, xmm0
	movdqa xmmword ptr [rbp - 272], xmm1
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 56], rax
	mov dword ptr [rbp - 92], r13d
.L5464b:
	mov qword ptr [rbp - 1056], r12
	mov dword ptr [rbp - 1048], r15d
	mov rax, qword ptr [rbp - 224]
	mov dword ptr [rbp - 1044], eax
	mov ecx, dword ptr [rbp - 180]
	mov dword ptr [rbp - 1040], ecx
	cmp eax, dword ptr [rbp - 44]
	jae .L54a53
	mov rax, qword ptr [rbp - 120]
	lea rax, [rax + 2*rax]
	mov rcx, qword ptr [rbp - 232]
	lea rax, [rcx + 8*rax]
	mov qword ptr [rbp - 80], rax
	mov edx, 4294967295
	xor esi, esi
	xor eax, eax
	mov qword ptr [rbp - 128], rax
	xor eax, eax
	mov qword ptr [rbp - 136], rax
	xor eax, eax
	mov qword ptr [rbp - 176], rax
.L546b1:
	mov dword ptr [rbp - 144], edx
	mov r14, rsi
	mov rdi, rbx
	lea rsi, [rbp - 216]
	call read_layout_node_if_room
	test al, al
	je .L54a53
	mov r13d, dword ptr [rbp - 204]
	xor eax, eax
	cmp r13d, 65535
	sete al
	mov rsi, r14
	sub esi, eax
	mov edx, dword ptr [rbp - 144]
	test edx, edx
	js .L54718
	mov eax, r13d
	xor eax, 65535
	mov ecx, esi
	xor ecx, edx
	or ecx, eax
	mov eax, 4294967295
	cmove edx, eax
	cmp r13d, 4096
	adc esi, 0
	jmp .L54a44
.L54718:
	mov r15d, dword ptr [rbp - 212]
	mov r14d, dword ptr [rbp - 208]
	sub r14d, r15d
	test byte ptr [rbp - 136], 1
	jne .L547f2
	cmp r13d, 4095
	ja .L54853
	mov rbx, rsi
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 112]
	mov edx, r13d
	lea rcx, [rip + aScripteventop]
	call is_layout_name_equal
	test al, al
	je .L549ba
	mov r15, rbx
	inc ebx
	mov rdx, qword ptr [rbp - 56]
	mov eax, edx
	mov rcx, qword ptr [rbp - 104]
	mov word ptr [rcx + rax], r13w
	lea eax, [rdx + 2]
	mov word ptr [rcx + rax + 4], 0
	mov dword ptr [rcx + rax], 0
	add edx, 8
	mov dword ptr [rbp - 160], edx
	lea r12, [rbp - 168]
	mov rdi, r12
	mov esi, dword ptr [rbp - 96]
	lea rdx, [rip + aPauseMenu]
	call write_layout_text_property
	mov rax, qword ptr [rbp - 80]
	mov rdx, qword ptr [rax]
	mov rdi, r12
	mov esi, dword ptr [rbp - 92]
	call write_layout_text_property
	mov rcx, qword ptr [rbp - 168]
	mov eax, dword ptr [rbp - 160]
	mov qword ptr [rbp - 104], rcx
	mov word ptr [rcx + rax], 65535
	add eax, 2
	mov qword ptr [rbp - 56], rax
	mov dword ptr [rbp - 160], eax
	mov al, 1
	mov qword ptr [rbp - 136], rax
	mov edx, r15d
	mov esi, ebx
	jmp .L54843
.L547f2:
	test byte ptr [rbp - 128], 1
	jne .L54853
	mov rax, qword ptr [rbp - 80]
	cmp byte ptr [rax + 16], 0
	jne .L54853
	cmp r13d, 4095
	ja .L54853
.L5480b:
	mov rdi, qword ptr [rbp - 72]
	mov rbx, rsi
	mov rsi, qword ptr [rbp - 112]
	mov edx, r13d
	lea rcx, [rip + aFlowop]
	call is_layout_name_equal
	mov rsi, rbx
	mov r12d, 2
	test al, al
	je .L549d6
	mov edx, esi
	lea eax, [rsi + 1]
	mov cl, 1
	mov qword ptr [rbp - 128], rcx
	mov esi, eax
.L54843:
	mov r12, qword ptr [rbp - 72]
	lea rbx, [rbp - 1056]
	jmp .L54a44
.L54853:
	mov r12d, 2
	cmp r13d, 65533
	jne .L549d6
	cmp r14d, 12
	jne .L54902
	mov rcx, qword ptr [rbp - 72]
	mov rax, qword ptr [rcx + r15]
	movabs rdx, 6870316334582811984
	xor rax, rdx
	mov ecx, dword ptr [rcx + r15 + 8]
	xor rcx, 5522771
	or rcx, rax
	mov r12d, 6
	jne .L549d6
	mov rax, qword ptr [rbp - 80]
	mov r13, qword ptr [rax + 8]
	mov rdi, r13
	mov r12, rsi
	call strlen
	mov r14, rax
	lea edx, [rax + 1]
	mov rbx, qword ptr [rbp - 56]
	mov eax, ebx
	mov rcx, qword ptr [rbp - 104]
	mov word ptr [rcx + rax], 65533
	lea eax, [rbx + 2]
	mov byte ptr [rcx + rax], dl
	mov byte ptr [rcx + rax + 1], dh
	lea eax, [rbx + 4]
	mov word ptr [rcx + rax], 0
	lea edi, [rbx + 6]
	add rdi, rcx
	mov rsi, r13
	call memcpy_import
	mov rsi, r12
	add ebx, r14d
	add ebx, 7
	mov qword ptr [rbp - 56], rbx
	mov dword ptr [rbp - 160], ebx
	jmp .L549b4
.L54902:
	mov r12d, 6
	test byte ptr [rbp - 176], 1
	jne .L549d6
	cmp r14d, 26
	jne .L549d6
	mov rax, qword ptr [rbp - 72]
	movdqu xmm0, xmmword ptr [rax + r15]
	pxor xmm0, xmmword ptr [rbp - 288]
	movdqu xmm1, xmmword ptr [rax + r15 + 10]
	pxor xmm1, xmmword ptr [rbp - 272]
	por xmm1, xmm0
	ptest xmm1, xmm1
	jne .L549d6
	mov rax, qword ptr [rbp - 80]
	mov r13, qword ptr [rax]
	mov rdi, r13
	mov r12, rsi
	call strlen
	mov r14, rax
	lea edx, [rax + 1]
	mov rbx, qword ptr [rbp - 56]
	mov eax, ebx
	mov rcx, qword ptr [rbp - 104]
	mov word ptr [rcx + rax], 65533
	lea eax, [rbx + 2]
	mov byte ptr [rcx + rax], dl
	mov byte ptr [rcx + rax + 1], dh
	lea eax, [rbx + 4]
	mov word ptr [rcx + rax], 0
	lea edi, [rbx + 6]
	add rdi, rcx
	mov rsi, r13
	call memcpy_import
	mov rsi, r12
	add ebx, r14d
	add ebx, 7
	mov qword ptr [rbp - 56], rbx
	mov dword ptr [rbp - 160], ebx
	mov al, 1
	mov qword ptr [rbp - 176], rax
.L549b4:
	mov r12, qword ptr [rbp - 72]
	jmp .L54a37
.L549ba:
	mov rax, qword ptr [rbp - 128]
	and al, 1
	mov r12d, 2
	mov rcx, qword ptr [rbp - 80]
	or al, byte ptr [rcx + 16]
	mov rsi, rbx
	je .L5480b
.L549d6:
	cmp r13d, 4096
	adc esi, 0
	mov qword ptr [rbp - 64], rsi
	mov esi, dword ptr [rbp - 216]
	mov r13, qword ptr [rbp - 72]
	add rsi, r13
	mov rbx, qword ptr [rbp - 56]
	mov edi, ebx
	mov dword ptr [rbp - 88], r14d
	mov r14, qword ptr [rbp - 104]
	add rdi, r14
	mov edx, r12d
	call memcpy_import
	add ebx, r12d
	add r15, r13
	lea rdi, [rbx + r14]
	mov r14d, dword ptr [rbp - 88]
	mov edx, r14d
	mov rsi, r15
	call memcpy_import
	mov rsi, qword ptr [rbp - 64]
	add ebx, r14d
	mov r12, r13
	mov qword ptr [rbp - 56], rbx
	mov dword ptr [rbp - 160], ebx
.L54a37:
	lea rbx, [rbp - 1056]
	mov edx, dword ptr [rbp - 144]
.L54a44:
	mov eax, dword ptr [rbp - 44]
	cmp dword ptr [rbp - 1044], eax
	jb .L546b1
.L54a53:
	mov rcx, qword ptr [rbp - 120]
	inc rcx
	mov rax, rcx
	mov qword ptr [rbp - 120], rcx
	cmp rcx, qword ptr [rbp - 248]
	mov r15, qword ptr [rbp - 192]
	jne .L5464b
	mov r13, qword ptr [rbp - 56]
	mov edi, r13d
	mov ecx, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 112]
	mov rax, qword ptr [rbp - 104]
	mov rbx, qword ptr [rbp - 240]
	jmp .L54acd
.L54a90:
	lea rcx, [rip + aItClosesMoreTh]
	jmp .L54aa9
.L54a99:
	lea rcx, [rip + aItIsDeeperThan]
	jmp .L54aa9
.L54aa2:
	lea rcx, [rip + aTheSettingsRow_0]
.L54aa9:
	mov rax, qword ptr [rbp - 120]
	mov qword ptr [rax], rcx
	xor r15d, r15d
.L54ab3:
	mov rdi, r14
	call free
	jmp .L5451e
.L54ac0:
	mov rdi, rbx
	mov ecx, dword ptr [rbp - 44]
	mov r13d, ecx
	mov rax, qword ptr [rbp - 104]
.L54acd:
	add rdi, rax
	add r12, rbx
	sub r15d, ecx
	mov rsi, r12
	mov rdx, r15
	call memcpy_import
	add r15d, r13d
	jmp .L54ab3
	.size add_menu_rows_to_layout, . - add_menu_rows_to_layout
.endif

// Reads the next node header if at least two bytes remain.
.ifndef FROM_C_read_layout_node_if_room
	.section .text.read_layout_node_if_room,"ax",@progbits
	.globl read_layout_node_if_room
	.type read_layout_node_if_room,@function
read_layout_node_if_room:
	mov r8d, dword ptr [rdi + 8]
	mov eax, dword ptr [rdi + 12]
	sub r8d, eax
	cmp r8d, 2
	.byte 0x73,0x03
	xor eax, eax
	ret
	.size read_layout_node_if_room, . - read_layout_node_if_room
.endif

// Decodes one node header of the binary layout file.
.ifndef FROM_C_read_layout_node
	.section .text.read_layout_node,"ax",@progbits
	.globl read_layout_node
	.type read_layout_node,@function
read_layout_node:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea ecx, [rax + 2]
	mov rdx, qword ptr [rdi]
	movzx r10d, byte ptr [rdx + rax]
	lea r9d, [rax + 1]
	movzx edx, byte ptr [rdx + r9]
	mov r9d, edx
	shl r9d, 8
	or r9d, r10d
	mov dword ptr [rsi], eax
	mov dword ptr [rsi + 4], ecx
	mov dword ptr [rsi + 8], ecx
	mov dword ptr [rsi + 12], r9d
	mov byte ptr [rsi + 16], 0
	cmp r9d, 65531
	je .L54b97
	cmp r9d, 65533
	je .L54b4e
	cmp r9d, 65535
	jne .L54bb1
	mov dword ptr [rdi + 12], ecx
	jmp .L54bad
.L54b4e:
	cmp r8d, 6
	jb .L54bc7
	add eax, 6
	mov dword ptr [rsi + 4], eax
	mov ecx, dword ptr [rdi + 12]
	lea edx, [rcx + 2]
	mov r8, qword ptr [rdi]
	movzx edx, byte ptr [r8 + rdx]
	lea r9d, [rcx + 3]
	movzx r9d, byte ptr [r8 + r9]
	shl r9d, 8
	or r9d, edx
	lea edx, [rcx + 4]
	movzx edx, byte ptr [r8 + rdx]
	add ecx, 5
	movzx ecx, byte ptr [r8 + rcx]
	shl ecx, 24
	shl edx, 16
	or edx, r9d
	or edx, ecx
	mov ecx, eax
	jmp .L54b9c
.L54b97:
	mov edx, 2
.L54b9c:
	mov eax, dword ptr [rdi + 8]
	sub eax, ecx
	cmp edx, eax
	ja .L54bc7
	add ecx, edx
	mov dword ptr [rdi + 12], ecx
	mov dword ptr [rsi + 8], ecx
.L54bad:
	mov al, 1
	jmp .L54bc9
.L54bb1:
	cmp r9d, 28671
	ja .L54bc7
	and r9d, 4095
	cmp r9d, dword ptr [rdi + 16]
	jbe .L54bce
.L54bc7:
	xor eax, eax
.L54bc9:
	pop rbx
	pop r14
	pop rbp
	ret
.L54bce:
	jne .L54c1f
	cmp r8d, 4
	jb .L54bc7
	add r8d, -4
	mov r10, qword ptr [rdi]
	mov ecx, ecx
	movzx ebx, byte ptr [r10 + rcx]
	lea r11d, [rax + 3]
	movzx r14d, byte ptr [r10 + r11]
	shl r14d, 8
	or r14d, ebx
	cmp r8d, r14d
	jb .L54bc7
	mov byte ptr [rsi + 16], 1
	inc r9d
	mov dword ptr [rdi + 16], r9d
	movzx ecx, byte ptr [r10 + rcx]
	movzx r8d, byte ptr [r10 + r11]
	shl r8d, 8
	or r8d, ecx
	lea ecx, [rax + r8]
	add ecx, 4
	mov dword ptr [rsi + 4], ecx
.L54c1f:
	mov eax, edx
	and eax, -16
	cmp eax, 96
	jne .L54c33
	mov eax, dword ptr [rdi + 8]
	sub eax, ecx
	cmp eax, 2
	jb .L54bc7
.L54c33:
	shr edx, 4
	cmp edx, 6
	jne .L54c5a
	mov rax, qword ptr [rdi]
	mov edx, ecx
	movzx edx, byte ptr [rax + rdx]
	lea r8d, [rcx + 1]
	movzx eax, byte ptr [rax + r8]
	shl eax, 8
	add edx, eax
	add edx, 2
	jmp .L54b9c
.L54c5a:
	lea rax, [rip + mod_menu_data_186d5c]
	movzx edx, byte ptr [rdx + rax]
	jmp .L54b9c
	.size read_layout_node, . - read_layout_node
.endif

// Compares a layout string table entry with a name ignoring case.
.ifndef FROM_C_is_layout_name_equal
	.section .text.is_layout_name_equal,"ax",@progbits
	.globl is_layout_name_equal
	.type is_layout_name_equal,@function
is_layout_name_equal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rcx
	mov r12, rsi
	mov r14, rdi
	mov r13d, edx
	mov r15d, dword ptr [rsi + 8*r13 + 4]
	mov rdi, rcx
	call strlen
	cmp r15d, eax
	jne .L54cb2
	mov eax, dword ptr [r12 + 8*r13]
	add r14, rax
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r15
	call strncasecmp
	test eax, eax
	sete al
	jmp .L54cb4
.L54cb2:
	xor eax, eax
.L54cb4:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size is_layout_name_equal, . - is_layout_name_equal
.endif

// Writes a named property node with its terminator into the new layout.
.ifndef FROM_C_write_layout_text_property
	.section .text.write_layout_text_property,"ax",@progbits
	.globl write_layout_text_property
	.type write_layout_text_property,@function
write_layout_text_property:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rax, qword ptr [rdi]
	mov ecx, dword ptr [rdi + 8]
	mov word ptr [rax + rcx], si
	mov eax, dword ptr [rdi + 8]
	add eax, 2
	mov dword ptr [rdi + 8], eax
	mov rcx, qword ptr [rdi]
	mov word ptr [rcx + rax + 4], 0
	mov dword ptr [rcx + rax], 0
	add dword ptr [rdi + 8], 6
	mov rsi, rdx
	call write_layout_string
	mov rax, qword ptr [rbx]
	mov ecx, dword ptr [rbx + 8]
	mov word ptr [rax + rcx], 65535
	add dword ptr [rbx + 8], 2
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size write_layout_text_property, . - write_layout_text_property
.endif

// Writes a length-prefixed string node into the layout.
.ifndef FROM_C_write_layout_string
	.section .text.write_layout_string,"ax",@progbits
	.globl write_layout_string
	.type write_layout_string,@function
write_layout_string:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rsi
	mov rbx, rdi
	mov rdi, rsi
	call strlen
	mov r15, rax
	inc r15d
	mov rax, qword ptr [rbx]
	mov ecx, dword ptr [rbx + 8]
	mov word ptr [rax + rcx], 65533
	mov eax, dword ptr [rbx + 8]
	add eax, 2
	mov dword ptr [rbx + 8], eax
	mov rcx, qword ptr [rbx]
	mov word ptr [rcx + rax], r15w
	mov eax, dword ptr [rbx + 8]
	add eax, 2
	mov dword ptr [rbx + 8], eax
	mov rcx, qword ptr [rbx]
	mov word ptr [rcx + rax], 0
	mov edi, dword ptr [rbx + 8]
	add edi, 2
	mov dword ptr [rbx + 8], edi
	add rdi, qword ptr [rbx]
	mov rsi, r14
	mov rdx, r15
	call memcpy_import
	add dword ptr [rbx + 8], r15d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size write_layout_string, . - write_layout_string
.endif

// Stores the game base used by the pause menu hooks and clears their flags.
.ifndef FROM_C_set_menu_hook_base
	.section .text.set_menu_hook_base,"ax",@progbits
	.globl set_menu_hook_base
	.type set_menu_hook_base,@function
set_menu_hook_base:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + long_2a89b0], rdi
	xor eax, eax
	mov byte ptr [rip + mod_menu_byte_2a89b8], al
	mov byte ptr [rip + mod_menu_byte_2a89b9], al
	pop rbp
	ret
	.size set_menu_hook_base, . - set_menu_hook_base
.endif

// Returns whether the pause menu hook is in.
.ifndef FROM_C_is_pause_menu_hooked
	.section .text.is_pause_menu_hooked,"ax",@progbits
	.globl is_pause_menu_hooked
	.type is_pause_menu_hooked,@function
is_pause_menu_hooked:
	push rbp
	mov rbp, rsp
	mov al, byte ptr [rip + mod_menu_byte_2a89b8]
	pop rbp
	ret
	.size is_pause_menu_hooked, . - is_pause_menu_hooked
.endif

// Installs hooks on the pause menu when a mod wants its own row.
.ifndef FROM_C_hook_pause_menu
	.section .text.hook_pause_menu,"ax",@progbits
	.globl hook_pause_menu
	.type hook_pause_menu,@function
hook_pause_menu:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + mod_menu_byte_2a89b8], 0
	jne .L579f4
	call are_web_page_hooks_available
	test al, al
	je .L579f4
	call has_pause_menu_rows
	test al, al
	jne .L579a5
	cmp qword ptr [rip + long_2a89b0], 0
	je .L579f4
	mov edi, 10352928
	call is_function_redirected
	test al, al
	jne .L579a5
	mov rax, qword ptr [rip + long_2a89b0]
	cmp byte ptr [rax + 10352928], -23
	je .L579a5
	test rax, rax
	je .L579f4
	mov edi, 28927840
	call is_function_redirected
	test al, al
	jne .L579a5
	mov rax, qword ptr [rip + long_2a89b0]
	cmp byte ptr [rax + 28927840], -23
	jne .L579f4
.L579a5:
	cmp byte ptr [rip + mod_menu_byte_2a89b9], 0
	jne .L579c8
	mov byte ptr [rip + mod_menu_byte_2a89b9], 1
	call return_without_effect
	lea rdi, [rip + aAModWantsItsRo]
	xor eax, eax
	call write_log_line_cc1cc
.L579c8:
	lea rdi, [rip + hook_screen_layout_load]
	lea rsi, [rip + hook_menu_choice]
	call install_web_page_hooks
	mov byte ptr [rip + mod_menu_byte_2a89b8], al
	test al, al
	je .L579f4
	lea rdi, [rip + aPauseMenuHooke]
	xor eax, eax
	pop rbp
	jmp write_log_line_cc1cc
.L579f4:
	pop rbp
	ret
	.size hook_pause_menu, . - hook_pause_menu
.endif

// Watches each screen layout the game loads and offers it to a mod or the host.
.ifndef FROM_C_hook_screen_layout_load
	.section .text.hook_screen_layout_load,"ax",@progbits
	.globl hook_screen_layout_load
	.type hook_screen_layout_load,@function
hook_screen_layout_load:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, r8
	mov r14, rcx
	mov r15d, edx
	mov r12, rsi
	mov r13, rdi
	test rsi, rsi
	je .L57ae7
	cmp r15d, 5
	jb .L57ae7
	mov esi, dword ptr [r12]
	mov eax, 1
	mov ecx, 1
	lock
	xadd dword ptr [rip + mod_menu_int_2a89bc], ecx
	cmp esi, 809910866
	je .L57a4c
	cmp ecx, 11
	jg .L57a6a
.L57a4c:
	lock
	xadd dword ptr [rip + mod_menu_int_2a89c0], eax
	cmp eax, 79
	jg .L57a6a
	lea rdi, [rip + aScreenLayout08]
	mov edx, r15d
	xor eax, eax
	call write_log_line_cc1cc
.L57a6a:
	cmp qword ptr [rip + long_2a89b0], 0
	je .L57ae7
	mov edi, 10352928
	call is_function_redirected
	test al, al
	jne .L57a92
	mov rax, qword ptr [rip + long_2a89b0]
	cmp byte ptr [rax + 10352928], -23
	jne .L57ae7
.L57a92:
	cmp dword ptr [r12], 809910866
	jne .L57ae7
	lea rdx, [rbp - 88]
	mov qword ptr [rdx], r13
	mov qword ptr [rdx + 8], r12
	mov dword ptr [rdx + 16], r15d
	mov qword ptr [rdx + 24], r14
	mov qword ptr [rdx + 32], rbx
	mov qword ptr [rdx + 40], 0
	lea rsi, [rip + call_mod_screen_layout_handler]
	mov edi, 100
	call run_call_on_script_thread
	test al, al
	je .L57ad6
	mov rax, qword ptr [rbp - 48]
	jmp .L57afb
.L57ad6:
	lea rdi, [rip + aAScreenLayoutO]
	mov esi, r15d
	xor eax, eax
	call write_log_line_cc1cc
.L57ae7:
	mov rdi, r13
	mov rdx, r12
	mov ecx, r15d
	mov r8, r14
	mov r9, rbx
	call load_screen_layout_with_changes
.L57afb:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size hook_screen_layout_load, . - hook_screen_layout_load
.endif

// Watches a chosen menu row, handling host rows and offering it to mods.
.ifndef FROM_C_hook_menu_choice
	.section .text.hook_menu_choice,"ax",@progbits
	.globl hook_menu_choice
	.type hook_menu_choice,@function
hook_menu_choice:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov rbx, rdx
	mov r14d, esi
	mov r15, rdi
	test rdx, rdx
	je .L57bde
	mov esi, dword ptr [rbx]
	mov edx, dword ptr [rbx + 8]
	mov edi, r14d
	call filter_pause_menu_event
	test al, al
	jne .L57bfc
	cmp qword ptr [rip + long_2a89b0], 0
	je .L57bde
	mov edi, 28927840
	call is_function_redirected
	test al, al
	jne .L57b6a
	mov rax, qword ptr [rip + long_2a89b0]
	cmp byte ptr [rax + 28927840], -23
	jne .L57bde
.L57b6a:
	lea rdx, [rbp - 56]
	mov qword ptr [rdx], r15
	mov dword ptr [rdx + 8], r14d
	mov qword ptr [rdx + 16], rbx
	mov qword ptr [rdx + 24], 0
	cmp dword ptr [rbx], 3091306636
	mov eax, 100
	mov edi, 2
	cmove edi, eax
	lea rsi, [rip + call_mod_menu_choice_handler]
	call run_call_on_script_thread
	test al, al
	je .L57baa
	mov rax, qword ptr [rbp - 32]
	jmp .L57bfe
.L57baa:
	call mark_web_message_received
	cmp dword ptr [rbx], 3091306636
	jne .L57bde
	mov eax, dword ptr [rip + mod_menu_int_2a89d4]
	cmp eax, 9
	jg .L57bde
	inc eax
	mov dword ptr [rip + mod_menu_int_2a89d4], eax
	mov edx, dword ptr [rbx + 8]
	lea rdi, [rip + aChosenInAMenuC]
	mov esi, r14d
	xor eax, eax
	call write_log_line_cc1cc
.L57bde:
	call get_web_permission_routine
	mov byte ptr [rip + mod_menu_byte_2a89d8], 1
	test rax, rax
	je .L57bfc
	mov rdi, r15
	mov esi, r14d
	mov rdx, rbx
	call rax
	jmp .L57bfe
.L57bfc:
	xor eax, eax
.L57bfe:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size hook_menu_choice, . - hook_menu_choice
.endif

// Calls the mod's screen layout function with the mod marked current.
.ifndef FROM_C_call_mod_screen_layout_handler
	.section .text.call_mod_screen_layout_handler,"ax",@progbits
	.globl call_mod_screen_layout_handler
	.type call_mod_screen_layout_handler,@function
call_mod_screen_layout_handler:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov rbx, rdi
	mov r15d, 10352928
	mov edi, 10352928
	call find_redirect_target
	mov rdi, rax
	call find_current_caller_mod
	lea r14, [rbp - 28]
	mov rdi, r14
	mov esi, eax
	mov edx, 7
	call enter_mod_context
	mov r8, qword ptr [rbx + 8]
	add r15, qword ptr [rip + long_2a89b0]
	mov qword ptr [rip + mod_menu_long_2a89c8], r8
	mov rcx, qword ptr [rbx]
	mov r9d, dword ptr [rbx + 16]
	movups xmm0, xmmword ptr [rbx + 24]
	movups xmmword ptr [rsp + 32], xmm0
	xor edx, edx
	call r15
	mov qword ptr [rbx + 40], rax
	mov rdi, r14
	call leave_mod_context
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size call_mod_screen_layout_handler, . - call_mod_screen_layout_handler
.endif

// Logs mod changes to a layout, adds the host's rows and passes it to the game.
.ifndef FROM_C_load_screen_layout_with_changes
	.section .text.load_screen_layout_with_changes,"ax",@progbits
	.globl load_screen_layout_with_changes
	.type load_screen_layout_with_changes,@function
load_screen_layout_with_changes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 72], r9
	mov qword ptr [rbp - 64], r8
	mov ebx, ecx
	mov r15, rdx
	mov qword ptr [rbp - 56], rdi
	call get_web_check_routine
	mov r12, rax
	cmp qword ptr [rip + mod_menu_long_2a89c8], r15
	je .L57cd8
	mov eax, dword ptr [rip + mod_menu_int_2a89d0]
	cmp eax, 3
	jg .L57cd8
	inc eax
	mov dword ptr [rip + mod_menu_int_2a89d0], eax
	lea rdi, [rip + aAModChangedASc]
	mov esi, ebx
	xor eax, eax
	call write_log_line_cc1cc
.L57cd8:
	mov dword ptr [rbp - 44], 0
	test r15, r15
	je .L57d08
	cmp ebx, 5
	jb .L57d08
	test r12, r12
	je .L57d08
	lea r13, [rbp - 44]
	mov rdi, r15
	mov esi, ebx
	mov rdx, r13
	call add_mod_rows_to_layout
	mov r14, rax
	mov edx, dword ptr [r13]
	jmp .L57d1b
.L57d08:
	xor edx, edx
	mov r14d, 0
	mov r13d, 0
	test r12, r12
	je .L57d3d
.L57d1b:
	test r14, r14
	cmovne r15, r14
	cmove edx, ebx
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r15
	mov rcx, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 72]
	call r12
	mov r13, rax
	mov rdx, r14
.L57d3d:
	mov rdi, rdx
	call free
	mov rax, r13
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size load_screen_layout_with_changes, . - load_screen_layout_with_changes
.endif

// Calls the mod's menu choice function and logs whether it kept the row.
.ifndef FROM_C_call_mod_menu_choice_handler
	.section .text.call_mod_menu_choice_handler,"ax",@progbits
	.globl call_mod_menu_choice_handler
	.type call_mod_menu_choice_handler,@function
call_mod_menu_choice_handler:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov rbx, rdi
	mov r14d, 28927840
	mov edi, 28927840
	call find_redirect_target
	mov rdi, rax
	call find_current_caller_mod
	lea rdi, [rbp - 20]
	mov esi, eax
	mov edx, 7
	call enter_mod_context
	add r14, qword ptr [rip + long_2a89b0]
	mov byte ptr [rip + mod_menu_byte_2a89d8], 0
	mov rcx, qword ptr [rbx]
	mov edx, dword ptr [rbx + 8]
	mov r8, qword ptr [rbx + 16]
	call r14
	mov qword ptr [rbx + 24], rax
	mov rcx, qword ptr [rbx + 16]
	cmp dword ptr [rcx], 3091306636
	jne .L57e18
	mov eax, dword ptr [rip + mod_menu_int_2a89dc]
	cmp eax, 29
	jg .L57e18
	mov esi, dword ptr [rbx + 8]
	mov dil, byte ptr [rip + mod_menu_byte_2a89d8]
	mov edx, dword ptr [rcx + 8]
	cmp dword ptr [rip + mod_menu_int_2a89e0], esi
	jne .L57de0
	cmp edx, dword ptr [rip + mod_menu_int_2a89e4]
	je .L57e18
.L57de0:
	inc eax
	mov dword ptr [rip + mod_menu_int_2a89dc], eax
	mov dword ptr [rip + mod_menu_int_2a89e0], esi
	mov dword ptr [rip + mod_menu_int_2a89e4], edx
	lea rax, [rip + data_15b0c2]
	lea rcx, [rip + aAModKeepsIt]
	test dil, 1
	cmovne rcx, rax
	lea rdi, [rip + aChosenInAMenuC_0]
	xor eax, eax
	call write_log_line_cc1cc
.L57e18:
	lea rdi, [rbp - 20]
	call leave_mod_context
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.size call_mod_menu_choice_handler, . - call_mod_menu_choice_handler
.endif

// Passes a menu choice on to the game's original function.
.ifndef FROM_C_call_original_menu_choice
	.section .text.call_original_menu_choice,"ax",@progbits
	.globl call_original_menu_choice
	.type call_original_menu_choice,@function
call_original_menu_choice:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	mov r14d, esi
	mov r15, rdi
	call get_web_permission_routine
	mov byte ptr [rip + mod_menu_byte_2a89d8], 1
	test rax, rax
	je .L57e63
	mov rdi, r15
	mov esi, r14d
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp rax
.L57e63:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size call_original_menu_choice, . - call_original_menu_choice
.endif

// Adds a settings entry of the first kind by name and returns its id.
.ifndef FROM_C_add_mod_settings_page
	.section .text.add_mod_settings_page,"ax",@progbits
	.globl add_mod_settings_page
	.type add_mod_settings_page,@function
add_mod_settings_page:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rdx, rdi
	xor ebx, ebx
	xor edi, edi
	xor esi, esi
	call add_mod_settings_entry
	test rax, rax
	je .L636bf
	mov ebx, dword ptr [rax]
.L636bf:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size add_mod_settings_page, . - add_mod_settings_page
.endif

// Finds or creates a settings entry of a kind under a parent, up to 512.
.ifndef FROM_C_add_mod_settings_entry
	.section .text.add_mod_settings_entry,"ax",@progbits
	.globl add_mod_settings_entry
	.type add_mod_settings_entry,@function
add_mod_settings_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov eax, dword ptr [rip + mod_menu_int_319c38]
	cmp rax, 512
	jne .L636ef
.L636e1:
	xor ebx, ebx
.L636e3:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L636ef:
	mov r14, rdx
	mov r12d, esi
	mov r15d, edi
	cmp r15b, 3
	je .L63737
	movzx ecx, r15b
	cmp ecx, 2
	jne .L63780
	test eax, eax
	jle .L636e1
	lea rcx, [8*rax]
	xor ebx, ebx
	lea rdx, [rip + mod_menu_long_319c40]
	xor esi, esi
.L6371e:
	test r12d, r12d
	je .L6372c
	mov rdi, qword ptr [rsi + rdx]
	cmp dword ptr [rdi], r12d
	je .L6376a
.L6372c:
	add rsi, 8
	cmp rcx, rsi
	jne .L6371e
	jmp .L636e3
.L63737:
	test eax, eax
	jle .L636e1
	lea rcx, [8*rax]
	xor ebx, ebx
	lea rdx, [rip + mod_menu_long_319c40]
	xor esi, esi
.L6374e:
	test r12d, r12d
	je .L6375c
	mov rdi, qword ptr [rsi + rdx]
	cmp dword ptr [rdi], r12d
	je .L63776
.L6375c:
	add rsi, 8
	cmp rcx, rsi
	jne .L6374e
	jmp .L636e3
.L6376a:
	cmp byte ptr [rdi + 8], 1
	jne .L636e1
	jmp .L63780
.L63776:
	cmp byte ptr [rdi + 8], 2
	jne .L636e1
.L63780:
	cmp r15b, 1
	jne .L637c3
	test r12d, r12d
	je .L637c3
	test eax, eax
	jle .L636e1
	shl rax, 3
	xor ebx, ebx
	lea rcx, [rip + mod_menu_long_319c40]
	xor edx, edx
.L637a2:
	mov rsi, qword ptr [rdx + rcx]
	cmp dword ptr [rsi], r12d
	je .L637b9
	add rdx, 8
	cmp rax, rdx
	jne .L637a2
	jmp .L636e3
.L637b9:
	cmp byte ptr [rsi + 8], 0
	jne .L636e1
.L637c3:
	mov edi, 600
	call malloc
	test rax, rax
	je .L636e1
	mov rbx, rax
	lea rdi, [rax + 9]
	mov edx, 591
	xor esi, esi
	call memset
	mov eax, dword ptr [rip + mod_menu_int_1ea6ac]
	lea ecx, [rax + 1]
	mov dword ptr [rip + mod_menu_int_1ea6ac], ecx
	mov dword ptr [rbx], eax
	mov dword ptr [rbx + 4], r12d
	mov byte ptr [rbx + 8], r15b
	mov rdi, rbx
	add rdi, 10
	test r14, r14
	lea rcx, [rip + data_15b0c2]
	cmovne rcx, r14
	lea rdx, [rip + aS_5]
	mov esi, 256
	xor eax, eax
	call measure_text_length_import
	movsxd rax, dword ptr [rip + mod_menu_int_319c38]
	lea ecx, [rax + 1]
	mov dword ptr [rip + mod_menu_int_319c38], ecx
	lea rcx, [rip + mod_menu_long_319c40]
	mov qword ptr [rcx + 8*rax], rbx
	jmp .L636e3
	.size add_mod_settings_entry, . - add_mod_settings_entry
.endif

// Adds an entry of kind 1 under a parent and returns its id.
.ifndef FROM_C_add_mod_settings_item_kind1
	.section .text.add_mod_settings_item_kind1,"ax",@progbits
	.globl add_mod_settings_item_kind1
	.type add_mod_settings_item_kind1,@function
add_mod_settings_item_kind1:
	push rbp
	mov rbp, rsp
	mov rdx, rsi
	mov esi, edi
	mov edi, 1
	call add_mod_settings_entry
	test rax, rax
	je .L63866
	mov eax, dword ptr [rax]
	jmp .L63868
.L63866:
	xor eax, eax
.L63868:
	pop rbp
	ret
	.size add_mod_settings_item_kind1, . - add_mod_settings_item_kind1
.endif

// Adds an entry of kind 2 under a parent and returns its id.
.ifndef FROM_C_add_mod_settings_item_kind2
	.section .text.add_mod_settings_item_kind2,"ax",@progbits
	.globl add_mod_settings_item_kind2
	.type add_mod_settings_item_kind2,@function
add_mod_settings_item_kind2:
	push rbp
	mov rbp, rsp
	mov rdx, rsi
	mov esi, edi
	mov edi, 2
	call add_mod_settings_entry
	test rax, rax
	je .L63886
	mov eax, dword ptr [rax]
	jmp .L63888
.L63886:
	xor eax, eax
.L63888:
	pop rbp
	ret
	.size add_mod_settings_item_kind2, . - add_mod_settings_item_kind2
.endif

// Adds a value entry with limits and a starting value.
.ifndef FROM_C_add_mod_settings_value_item
	.section .text.add_mod_settings_value_item,"ax",@progbits
	.globl add_mod_settings_value_item
	.type add_mod_settings_value_item,@function
add_mod_settings_value_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rcx
	mov r15, rdx
	mov rdx, rsi
	mov esi, edi
	mov edi, 3
	call add_mod_settings_entry
	test rax, rax
	je .L6391a
	mov rbx, rax
	lea rdi, [rax + 528]
	mov ecx, 9
	mov rsi, r14
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	mov rdi, rax
	add rdi, 266
	test r15, r15
	lea rcx, [rip + data_15b0c2]
	cmovne rcx, r15
	lea rdx, [rip + aS_5]
	mov esi, 256
	xor eax, eax
	call measure_text_length_import
	mov eax, dword ptr [r14 + 4]
	movss xmm0, dword ptr [r14 + 24]
	cmp byte ptr [rbx + 528], 0
	je .L6391e
	mov ecx, dword ptr [rbx + 536]
	cmp ecx, eax
	jg .L63925
	mov ecx, dword ptr [rbx + 540]
	cmp ecx, eax
	cmovl eax, ecx
	mov ecx, eax
	jmp .L63925
.L6391a:
	xor eax, eax
	jmp .L6394e
.L6391e:
	xor ecx, ecx
	test eax, eax
	setne cl
.L63925:
	mov dword ptr [rbx + 532], ecx
	movss xmm1, dword ptr [rbx + 556]
	ucomiss xmm1, xmm0
	ja .L63944
	movss xmm1, dword ptr [rbx + 560]
	minss xmm1, xmm0
.L63944:
	movss dword ptr [rbx + 552], xmm1
	mov eax, dword ptr [rbx]
.L6394e:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size add_mod_settings_value_item, . - add_mod_settings_value_item
.endif

// Limits a new value to the entry's range and stores it.
.ifndef FROM_C_set_clamped_setting_value
	.section .text.set_clamped_setting_value,"ax",@progbits
	.globl set_clamped_setting_value
	.type set_clamped_setting_value,@function
set_clamped_setting_value:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rdi], 0
	je .L63975
	mov eax, dword ptr [rdi + 8]
	cmp eax, esi
	jg .L6397c
	mov eax, dword ptr [rdi + 12]
	cmp eax, esi
	cmovl esi, eax
	mov eax, esi
	jmp .L6397c
.L63975:
	xor eax, eax
	test esi, esi
	setne al
.L6397c:
	mov dword ptr [rdi + 4], eax
	movss xmm1, dword ptr [rdi + 28]
	ucomiss xmm1, xmm0
	ja .L63992
	movss xmm1, dword ptr [rdi + 32]
	minss xmm1, xmm0
.L63992:
	movss dword ptr [rdi + 24], xmm1
	pop rbp
	ret
	.size set_clamped_setting_value, . - set_clamped_setting_value
.endif

// Removes an entry by id, along with related entries.
.ifndef FROM_C_remove_mod_settings_entry
	.section .text.remove_mod_settings_entry,"ax",@progbits
	.globl remove_mod_settings_entry
	.type remove_mod_settings_entry,@function
remove_mod_settings_entry:
.L63999:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edi
	mov r12d, dword ptr [rip + mod_menu_int_319c38]
	test r12d, r12d
	jle .L639d6
	lea rcx, [rip + mod_menu_long_319c40]
	xor eax, eax
.L639be:
	mov rdx, qword ptr [rcx]
	cmp dword ptr [rdx], ebx
	je .L639d8
	inc rax
	add rcx, 8
	cmp r12, rax
	jne .L639be
	jmp .L63a9b
.L639d6:
	xor eax, eax
.L639d8:
	test ebx, ebx
	setne cl
	cmp eax, r12d
	setne r14b
	and r14b, cl
	cmp r14b, 1
	jne .L63a9b
	mov ecx, eax
	lea r13, [rip + mod_menu_long_319c40]
	lea rdi, [8*rcx]
	add rdi, r13
	mov rdx, qword ptr [rdi]
	mov qword ptr [rbp - 48], rdx
	lea rsi, [r13 + 8*rcx + 8]
	lea r15d, [r12 - 1]
	mov dword ptr [rip + mod_menu_int_319c38], r15d
	mov ecx, r15d
	sub ecx, eax
	movsxd rdx, ecx
	shl rdx, 3
	call memmove
	cmp r12d, 2
	jl .L63a5c
	xor eax, eax
.L63a36:
	movsxd rcx, eax
	mov rcx, qword ptr [r13 + 8*rcx]
	cmp dword ptr [rcx + 4], ebx
	jne .L63a55
	mov edi, dword ptr [rcx]
	call .L63999
	xor eax, eax
	mov r15d, dword ptr [rip + mod_menu_int_319c38]
	jmp .L63a57
.L63a55:
	inc eax
.L63a57:
	cmp eax, r15d
	jl .L63a36
.L63a5c:
	mov r15, qword ptr [rbp - 48]
	cmp byte ptr [r15 + 8], 3
	jne .L63a7f
	mov rdi, qword ptr [r15 + 576]
	call free
	mov rdi, qword ptr [r15 + 592]
	call free
.L63a7f:
	cmp dword ptr [rip + mod_menu_int_1ea6a8], ebx
	jne .L63a91
	mov dword ptr [rip + mod_menu_int_1ea6a8], 4294967295
.L63a91:
	mov rdi, r15
	call free
	jmp .L63a9e
.L63a9b:
	xor r14d, r14d
.L63a9e:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_mod_settings_entry, . - remove_mod_settings_entry
.endif

// Returns the value record of the entry with the given id.
.ifndef FROM_C_find_setting_value_data
	.section .text.find_setting_value_data,"ax",@progbits
	.globl find_setting_value_data
	.type find_setting_value_data,@function
find_setting_value_data:
	mov eax, dword ptr [rip + mod_menu_int_319c38]
	test eax, eax
	jle .L63ae5
	push rbp
	mov rbp, rsp
	shl rax, 3
	xor ecx, ecx
	lea rdx, [rip + mod_menu_long_319c40]
	xor esi, esi
.L63acd:
	test edi, edi
	je .L63ada
	mov r8, qword ptr [rsi + rdx]
	cmp dword ptr [r8], edi
	je .L63ae9
.L63ada:
	add rsi, 8
	cmp rax, rsi
	jne .L63acd
	jmp .L63af4
.L63ae5:
	xor ecx, ecx
	jmp .L63af5
.L63ae9:
	xor ecx, ecx
	cmp byte ptr [r8 + 8], 3
	cmove rcx, r8
.L63af4:
	pop rbp
.L63af5:
	lea rax, [rcx + 528]
	test rcx, rcx
	cmove rax, rcx
	ret
	.size find_setting_value_data, . - find_setting_value_data
.endif

// Returns early when there are no entries, else checks the entry kind.
.ifndef FROM_C_check_value_item_start
	.section .text.check_value_item_start,"ax",@progbits
	.globl check_value_item_start
	.type check_value_item_start,@function
check_value_item_start:
	mov ecx, dword ptr [rip + mod_menu_int_319c38]
	test ecx, ecx
	.byte 0x7e,0x28
	.size check_value_item_start, . - check_value_item_start
.endif

// Tells whether the entry with this id is a value entry.
.ifndef FROM_C_is_setting_value_item
	.section .text.is_setting_value_item,"ax",@progbits
	.globl is_setting_value_item
	.type is_setting_value_item,@function
is_setting_value_item:
	push rbp
	mov rbp, rsp
	shl rcx, 3
	xor edx, edx
	lea r8, [rip + mod_menu_long_319c40]
.L63b1f:
	test edi, edi
	je .L63b2b
	mov rax, qword ptr [rdx + r8]
	cmp dword ptr [rax], edi
	je .L63b39
.L63b2b:
	add rdx, 8
	cmp rcx, rdx
	jne .L63b1f
	jmp .L63b6d
	.globl inside_63b36
inside_63b36:
	xor eax, eax
	ret
.L63b39:
	cmp byte ptr [rax + 8], 3
	jne .L63b6d
	add rax, 266
	test rsi, rsi
	lea rcx, [rip + data_15b0c2]
	cmovne rcx, rsi
	lea rdx, [rip + aS_5]
	mov esi, 256
	mov rdi, rax
	xor eax, eax
	call measure_text_length_import
	mov al, 1
	jmp .L63b6f
.L63b6d:
	xor eax, eax
.L63b6f:
	pop rbp
	ret
	.size is_setting_value_item, . - is_setting_value_item
.endif

// Returns early when there are no entries, else reads the changed flag.
.ifndef FROM_C_check_changed_flag_start
	.section .text.check_changed_flag_start,"ax",@progbits
	.globl check_changed_flag_start
	.type check_changed_flag_start,@function
check_changed_flag_start:
	mov eax, dword ptr [rip + mod_menu_int_319c38]
	test eax, eax
	.byte 0x7e,0x28
	.size check_changed_flag_start, . - check_changed_flag_start
.endif

// Returns and clears the changed flag of a value entry.
.ifndef FROM_C_take_setting_changed_flag
	.section .text.take_setting_changed_flag,"ax",@progbits
	.globl take_setting_changed_flag
	.type take_setting_changed_flag,@function
take_setting_changed_flag:
	push rbp
	mov rbp, rsp
	shl rax, 3
	xor ecx, ecx
	lea rdx, [rip + mod_menu_long_319c40]
.L63b8c:
	test edi, edi
	je .L63b98
	mov rsi, qword ptr [rcx + rdx]
	cmp dword ptr [rsi], edi
	je .L63ba6
.L63b98:
	add rcx, 8
	cmp rax, rcx
	jne .L63b8c
	jmp .L63bb9
	.globl inside_63ba3
inside_63ba3:
	xor eax, eax
	ret
.L63ba6:
	cmp byte ptr [rsi + 8], 3
	jne .L63bb9
	cmp byte ptr [rsi + 9], 0
	setne al
	mov byte ptr [rsi + 9], 0
	jmp .L63bbb
.L63bb9:
	xor eax, eax
.L63bbb:
	pop rbp
	ret
	.size take_setting_changed_flag, . - take_setting_changed_flag
.endif

// Chooses which settings page is open and resets the cursor.
.ifndef FROM_C_select_mod_settings_page
	.section .text.select_mod_settings_page,"ax",@progbits
	.globl select_mod_settings_page
	.type select_mod_settings_page,@function
select_mod_settings_page:
	push rbp
	mov rbp, rsp
	mov edx, dword ptr [rip + mod_menu_int_319c38]
	test edx, edx
	jle .L63bf7
	lea rax, [8*rdx]
	xor ecx, ecx
	lea rsi, [rip + mod_menu_long_319c40]
	xor r8d, r8d
.L63bdf:
	test edi, edi
	je .L63bec
	mov r9, qword ptr [r8 + rsi]
	cmp dword ptr [r9], edi
	je .L63c04
.L63bec:
	add r8, 8
	cmp rax, r8
	jne .L63bdf
	jmp .L63c0f
.L63bf7:
	xor eax, eax
	test edi, edi
	mov edi, 0
	jne .L63c77
	jmp .L63c4c
.L63c04:
	xor ecx, ecx
	cmp byte ptr [r9 + 8], 1
	cmove rcx, r9
.L63c0f:
	mov rax, rcx
	test edi, edi
	je .L63c3c
	mov rax, rcx
	test rcx, rcx
	jne .L63c3c
.L63c1e:
	mov r8, qword ptr [rsi]
	cmp dword ptr [r8], edi
	je .L63c33
	add rsi, 8
	dec rdx
	jne .L63c1e
	xor eax, eax
	jmp .L63c77
.L63c33:
	xor eax, eax
	cmp byte ptr [r8 + 8], 0
	jne .L63c77
.L63c3c:
	test rcx, rcx
	je .L63c4a
	mov ecx, dword ptr [rax + 4]
	mov eax, edi
	mov edi, ecx
	jmp .L63c4c
.L63c4a:
	xor eax, eax
.L63c4c:
	mov dword ptr [rip + mod_menu_int_1ea6a8], edi
	mov dword ptr [rip + mod_menu_int_31ac40], eax
	xor eax, eax
	mov dword ptr [rip + mod_menu_int_31ac44], eax
	mov dword ptr [rip + mod_menu_int_31ac48], eax
	mov dword ptr [rip + mod_menu_int_31ac4c], 4294967295
	call return_without_effect
	mov al, 1
.L63c77:
	pop rbp
	ret
	.size select_mod_settings_page, . - select_mod_settings_page
.endif

// Marks no settings page as open.
.ifndef FROM_C_close_mod_settings_page
	.section .text.close_mod_settings_page,"ax",@progbits
	.globl close_mod_settings_page
	.type close_mod_settings_page,@function
close_mod_settings_page:
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + mod_menu_int_1ea6a8], 4294967295
	pop rbp
	ret
	.size close_mod_settings_page, . - close_mod_settings_page
.endif

// Returns the id of the open settings page.
.ifndef FROM_C_get_open_settings_page
	.section .text.get_open_settings_page,"ax",@progbits
	.globl get_open_settings_page
	.type get_open_settings_page,@function
get_open_settings_page:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + mod_menu_int_1ea6a8]
	pop rbp
	ret
	.size get_open_settings_page, . - get_open_settings_page
.endif

// Returns a stored value only while a page is open.
.ifndef FROM_C_get_settings_cursor_if_open
	.section .text.get_settings_cursor_if_open,"ax",@progbits
	.globl get_settings_cursor_if_open
	.type get_settings_cursor_if_open,@function
get_settings_cursor_if_open:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp dword ptr [rip + mod_menu_int_1ea6a8], -1
	je .L63caa
	mov eax, dword ptr [rip + mod_menu_int_31ac48]
.L63caa:
	pop rbp
	ret
	.size get_settings_cursor_if_open, . - get_settings_cursor_if_open
.endif

// Returns false when there are no entries, else looks for showable ones.
.ifndef FROM_C_check_any_settings_entries
	.section .text.check_any_settings_entries,"ax",@progbits
	.globl check_any_settings_entries
	.type check_any_settings_entries,@function
check_any_settings_entries:
	mov ecx, dword ptr [rip + mod_menu_int_319c38]
	test ecx, ecx
	.byte 0x7e,0x3d
	.size check_any_settings_entries, . - check_any_settings_entries
.endif

// True if any entry is not of kind 3.
.ifndef FROM_C_has_showable_settings_entry
	.section .text.has_showable_settings_entry,"ax",@progbits
	.globl has_showable_settings_entry
	.type has_showable_settings_entry,@function
has_showable_settings_entry:
	push rbp
	mov rbp, rsp
	mov rdx, qword ptr [rip + mod_menu_long_319c40]
	mov al, 1
	cmp byte ptr [rdx + 8], 3
	je .L63cf1
	mov esi, 1
	lea rax, [rip + mod_menu_long_319c40]
.L63cd5:
	mov rdx, rsi
	cmp rcx, rsi
	je .L63ceb
	mov rdi, qword ptr [rax + 8*rdx]
	lea rsi, [rdx + 1]
	cmp byte ptr [rdi + 8], 3
	jne .L63cd5
.L63ceb:
	cmp rdx, rcx
	setb al
.L63cf1:
	pop rbp
	ret
	.globl inside_63cf3
inside_63cf3:
	xor eax, eax
	ret
	.size has_showable_settings_entry, . - has_showable_settings_entry
.endif

// Calls the settings menu only while a page is open.
.ifndef FROM_C_draw_settings_menu_if_open
	.section .text.draw_settings_menu_if_open,"ax",@progbits
	.globl draw_settings_menu_if_open
	.type draw_settings_menu_if_open,@function
draw_settings_menu_if_open:
	cmp dword ptr [rip + mod_menu_int_1ea6a8], -1
	je inside_648f1
	.size draw_settings_menu_if_open, . - draw_settings_menu_if_open
.endif

// Handles input and draws the Mod settings menu.
.ifndef FROM_C_run_mod_settings_menu
	.section .text.run_mod_settings_menu,"ax",@progbits
	.globl run_mod_settings_menu
	.type run_mod_settings_menu,@function
run_mod_settings_menu:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 616
	call forward_to_query_2a930
	mov ebx, eax
	mov r14d, dword ptr [rip + mod_menu_int_31ac4c]
	not r14d
	and r14d, eax
	lea rdi, [rip + mod_menu_data_31ac50]
	mov esi, eax
	mov edx, r14d
	call repeat_held_direction_keys
	mov r15d, eax
	mov dword ptr [rip + mod_menu_int_31ac4c], ebx
	mov edi, 4294967295
	call ignore_value_hook
	mov ebx, dword ptr [rip + mod_menu_int_31ac40]
	mov eax, r14d
	shl eax, 29
	sar eax, 31
	test r14b, 8
	mov esi, 1
	cmove esi, eax
	mov edi, ebx
	call find_sibling_page_start
	test r14b, 32
	jne .L63e35
	test rax, rax
	je .L63e35
	mov eax, dword ptr [rax]
	cmp eax, ebx
	je .L63da0
	mov dword ptr [rip + mod_menu_int_31ac40], eax
	xor ecx, ecx
	mov dword ptr [rip + mod_menu_int_31ac44], ecx
	mov dword ptr [rip + mod_menu_int_31ac48], ecx
	mov ebx, eax
.L63da0:
	mov edi, ebx
	call collect_page_items_start
	mov ebx, eax
	test eax, eax
	jle .L63ecc
	mov edi, dword ptr [rip + mod_menu_int_31ac48]
	mov eax, 4294967295
	lea r8, [rip + mod_menu_data_31ac68]
	xor r9d, r9d
	mov ecx, 4294967295
	mov r10d, 4294967295
	mov edx, 4294967295
	mov esi, 4294967295
.L63ddb:
	cmp byte ptr [r8], 0
	jne .L63e0a
	test ecx, ecx
	cmovs ecx, r9d
	mov r10, qword ptr [r8 - 8]
	cmp dword ptr [r10], edi
	jne .L63df8
	mov r10d, r9d
	mov eax, r9d
	jmp .L63e0a
.L63df8:
	test eax, eax
	js .L63e04
	test esi, esi
	cmovs esi, r9d
	jmp .L63e07
.L63e04:
	mov edx, r9d
.L63e07:
	mov r10d, r9d
.L63e0a:
	inc r9
	add r8, 16
	cmp rbx, r9
	jne .L63ddb
	mov edi, ecx
	test eax, eax
	js .L63e4b
	bt r15d, 14
	jb .L63e44
	bt r15d, 12
	jae .L63e51
	test edx, edx
	cmovns r10d, edx
	mov edi, r10d
	jmp .L63e4b
.L63e35:
	mov dword ptr [rip + mod_menu_int_1ea6a8], 4294967295
	jmp .L648e0
.L63e44:
	test esi, esi
	cmovs esi, ecx
	mov edi, esi
.L63e4b:
	mov eax, edi
	test edi, edi
	js .L63ecc
.L63e51:
	mov esi, eax
	shl rsi, 4
	xor edi, edi
	cmp eax, ecx
	cmovne edi, eax
	mov r8d, dword ptr [rip + mod_menu_int_31ac44]
	cmp edi, r8d
	mov edx, r8d
	cmovl edx, edi
	lea rcx, [rip + mod_menu_data_31ac60]
	mov rcx, qword ptr [rsi + rcx]
	lea esi, [rdx + 11]
	mov ecx, dword ptr [rcx]
	mov dword ptr [rip + mod_menu_int_31ac48], ecx
	cmp edi, r8d
	jl .L63e8d
	cmp eax, esi
	jl .L63e9b
.L63e8d:
	lea edi, [rax - 10]
	cmp eax, esi
	cmovge edx, edi
	mov dword ptr [rip + mod_menu_int_31ac44], edx
.L63e9b:
	mov edx, dword ptr [rip + mod_menu_int_319c38]
	test edx, edx
	jle .L63edb
	shl rdx, 3
	xor eax, eax
	lea rsi, [rip + mod_menu_long_319c40]
	xor edi, edi
.L63eb4:
	test ecx, ecx
	je .L63ec1
	mov r8, qword ptr [rdi + rsi]
	cmp dword ptr [r8], ecx
	je .L63edf
.L63ec1:
	add rdi, 8
	cmp rdx, rdi
	jne .L63eb4
	jmp .L63eea
.L63ecc:
	mov dword ptr [rip + mod_menu_int_31ac48], 0
	jmp .L6415f
.L63edb:
	xor eax, eax
	jmp .L63eea
.L63edf:
	xor eax, eax
	cmp byte ptr [r8 + 8], 3
	cmove rax, r8
.L63eea:
	movsx ecx, r15w
	sar ecx, 15
	bt r15d, 13
	mov esi, 1
	cmovae esi, ecx
	test esi, esi
	je .L63f4c
	mov dil, byte ptr [rax + 528]
.L63f09:
	cmp esi, 1
	adc esi, 0
	mov ecx, dword ptr [rax + 532]
	movss xmm0, dword ptr [rax + 552]
	movaps xmm1, xmm0
	mov edx, ecx
	cmp dil, 3
	ja .L6405e
	movzx edx, dil
	lea rdi, [rip + jpt_63F3E]
	movsxd rdx, dword ptr [rdi + 4*rdx]
	add rdx, rdi
	jmp rdx
	xor edx, edx
	test ecx, ecx
	sete dl
	jmp .L64028
.L63f4c:
	test r14b, 64
	je .L64082
	movzx edi, byte ptr [rax + 528]
	cmp edi, 3
	je .L63f09
	test edi, edi
	je .L63f09
	jmp .L64082
	xorps xmm1, xmm1
	cvtsi2ss xmm1, esi
	mulss xmm1, dword ptr [rax + 564]
	addss xmm1, xmm0
	mov esi, dword ptr [rax + 536]
	mov edi, dword ptr [rax + 540]
	mov edx, edi
	sar edx, 31
	and edx, edi
	test esi, esi
	cmovg edx, esi
	mov dword ptr [rax + 532], edx
	movss xmm2, dword ptr [rax + 556]
	movss xmm3, dword ptr [rax + 560]
	jmp .L64041
	mov edx, dword ptr [rax + 540]
	test esi, esi
	jle .L63fc1
	xor edi, edi
	cmp ecx, edx
	je .L63fd3
.L63fc1:
	lea r8d, [rcx + rsi]
	test ecx, ecx
	mov edi, r8d
	cmove edi, edx
	test esi, esi
	cmovns edi, r8d
.L63fd3:
	mov esi, dword ptr [rax + 536]
	cmp edx, edi
	cmovge edx, edi
	cmp esi, edi
	cmovg edx, esi
	jmp .L64028
	movsxd rdx, ecx
	movsxd rsi, esi
	movsxd rdi, dword ptr [rax + 544]
	imul rdi, rsi
	add rdi, rdx
	movsxd rsi, dword ptr [rax + 536]
	movsxd r8, dword ptr [rax + 540]
	cmp rdi, r8
	mov r9d, edi
	cmovg r9d, r8d
	cmp rdi, rsi
	cmovl r9d, esi
	cmp r8d, r9d
	mov edx, r9d
	cmovl edx, r8d
	cmp esi, r9d
	cmovg edx, esi
.L64028:
	mov dword ptr [rax + 532], edx
	movss xmm2, dword ptr [rax + 556]
	movss xmm3, dword ptr [rax + 560]
	xorps xmm1, xmm1
.L64041:
	minss xmm3, xmm1
	cmpltss xmm1, xmm2
	movaps xmm4, xmm1
	andnps xmm4, xmm3
	andps xmm1, xmm2
	orps xmm1, xmm4
	movss dword ptr [rax + 552], xmm1
.L6405e:
	cmp byte ptr [rax + 9], 0
	setne sil
	cmp edx, ecx
	setne cl
	or cl, sil
	ucomiss xmm1, xmm0
	setp dl
	setne sil
	or sil, dl
	or sil, cl
	mov byte ptr [rax + 9], sil
.L64082:
	test r14b, r14b
	jns .L6411b
	mov edx, dword ptr [rax + 548]
	movss xmm0, dword ptr [rax + 568]
	cmp byte ptr [rax + 528], 0
	je .L640bb
	mov ecx, dword ptr [rax + 536]
	cmp ecx, edx
	jg .L640c2
	mov ecx, dword ptr [rax + 540]
	cmp ecx, edx
	cmovl edx, ecx
	mov ecx, edx
	jmp .L640c2
.L640bb:
	xor ecx, ecx
	test edx, edx
	setne cl
.L640c2:
	mov edx, dword ptr [rax + 532]
	movss xmm1, dword ptr [rax + 552]
	mov dword ptr [rax + 532], ecx
	movss xmm2, dword ptr [rax + 556]
	ucomiss xmm2, xmm0
	ja .L640ef
	movss xmm2, dword ptr [rax + 560]
	minss xmm2, xmm0
.L640ef:
	movss dword ptr [rax + 552], xmm2
	cmp byte ptr [rax + 9], 0
	setne sil
	cmp ecx, edx
	setne cl
	or cl, sil
	ucomiss xmm2, xmm1
	setp dl
	setne sil
	or sil, dl
	or sil, cl
	mov byte ptr [rax + 9], sil
.L6411b:
	test r14b, 64
	je .L6415f
	cmp byte ptr [rax + 528], 4
	jne .L6415f
	mov byte ptr [rax + 9], 1
	mov rcx, qword ptr [rax + 584]
	test rcx, rcx
	je .L64145
	mov edi, dword ptr [rax]
	mov rsi, qword ptr [rax + 592]
	call rcx
.L64145:
	cmp dword ptr [rip + mod_menu_int_1ea6a8], -1
	je .L648e0
	mov edi, dword ptr [rip + mod_menu_int_31ac40]
	call collect_page_items_start
	mov ebx, eax
.L6415f:
	mov eax, dword ptr [rip + mod_menu_int_319c38]
	test eax, eax
	jle .L648e0
	mov edx, dword ptr [rip + mod_menu_int_31ac40]
	shl rax, 3
	xor esi, esi
	lea rcx, [rip + mod_menu_long_319c40]
.L64180:
	test edx, edx
	je .L6418d
	mov r14, qword ptr [rsi + rcx]
	cmp dword ptr [r14], edx
	je .L6419b
.L6418d:
	add rsi, 8
	cmp rax, rsi
	jne .L64180
	jmp .L648e0
.L6419b:
	cmp byte ptr [r14 + 8], 1
	jne .L648e0
	mov edx, dword ptr [r14 + 4]
	xor r15d, r15d
	xor esi, esi
.L641af:
	test edx, edx
	je .L641bb
	mov rdi, qword ptr [rsi + rcx]
	cmp dword ptr [rdi], edx
	je .L641c6
.L641bb:
	add rsi, 8
	cmp rax, rsi
	jne .L641af
	jmp .L641d1
.L641c6:
	xor r15d, r15d
	cmp byte ptr [rdi + 8], 0
	cmove r15, rdi
.L641d1:
	movss xmm2, dword ptr [rip + int_16c594]
	xorps xmm0, xmm0
	xorps xmm1, xmm1
	movaps xmm3, xmm2
	mov edi, 153
	call draw_filled_rectangle
	movss xmm0, dword ptr [rip + int_16c6b0]
	movss xmm1, dword ptr [rip + int_16c6e4]
	movss xmm2, dword ptr [rip + int_16c700]
	movss xmm3, dword ptr [rip + mod_menu_int_16c574]
	movss xmm4, dword ptr [rip + int_16c7c4]
	xorps xmm5, xmm5
	mov edi, 168563452
	mov esi, 168563452
	xor edx, edx
	call draw_overlay_line
	lea rax, [r15 + 10]
	test r15, r15
	lea rdi, [rip + aModSettings]
	cmovne rdi, rax
	movaps xmm0, xmmword ptr [rip + mod_menu_block_16b5d0]
	lea r15, [rbp - 400]
	movups xmmword ptr [r15], xmm0
	xor eax, eax
	mov qword ptr [r15 + 16], rax
	mov dword ptr [r15 + 24], eax
	movsd xmm0, qword ptr [rip + mod_menu_long_16bc20]
	movsd qword ptr [r15 + 28], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [r15 + 36], xmm0
	mov dword ptr [r15 + 52], eax
	mov qword ptr [r15 + 56], 2
	movss xmm0, dword ptr [rip + mod_menu_int_16c600]
	movss xmm1, dword ptr [rip + mod_menu_int_16c728]
	movss xmm2, dword ptr [rip + mod_menu_int_16c5e0]
	movss xmm3, dword ptr [rip + int_16c7cc]
	mov rsi, r15
	call draw_overlay_text
	mov r12d, dword ptr [r14]
	mov edi, r12d
	mov esi, 1
	call find_sibling_page_start
	mov r13d, dword ptr [rax]
	xor eax, eax
	cmp r13d, r12d
	sete al
	add r14, 10
	lea rcx, [rip + mod_menu_data_16d0c0]
	movss xmm0, dword ptr [rcx + 4*rax]
	lea rcx, [rip + mod_menu_data_16d250]
	movss xmm2, dword ptr [rcx + 4*rax]
	movaps xmm1, xmmword ptr [rip + mod_menu_block_16ba00]
	movups xmmword ptr [r15], xmm1
	xor eax, eax
	mov qword ptr [r15 + 16], rax
	mov dword ptr [r15 + 24], eax
	xor ecx, ecx
	movsd xmm1, qword ptr [rip + mod_menu_long_16bc20]
	movsd qword ptr [r15 + 28], xmm1
	xorps xmm1, xmm1
	movups xmmword ptr [r15 + 36], xmm1
	movabs rax, 8589934593
	mov qword ptr [r15 + 52], rax
	mov dword ptr [r15 + 60], ecx
	movss xmm1, dword ptr [rip + mod_menu_int_16c72c]
	movss xmm3, dword ptr [rip + mod_menu_int_16c5a8]
	lea rsi, [rbp - 400]
	mov rdi, r14
	call draw_overlay_text
	cmp r13d, r12d
	je .L643aa
	lea rdi, [rip + aL1]
	movss xmm0, dword ptr [rip + mod_menu_int_16c600]
	movss xmm1, dword ptr [rip + mod_menu_int_16c988]
	movss xmm2, dword ptr [rip + mod_menu_int_16c98c]
	mov esi, 4291984127
	xor edx, edx
	call draw_text_in_box
	lea r14, [rip + aR1]
	mov rdi, r14
	movss xmm0, dword ptr [rip + mod_menu_int_16c98c]
	call draw_named_picture_scaled
	movss xmm1, dword ptr [rip + mod_menu_int_16c7b0]
	subss xmm1, xmm0
	mov rdi, r14
	movaps xmm0, xmm1
	movss xmm1, dword ptr [rip + mod_menu_int_16c988]
	movss xmm2, dword ptr [rip + mod_menu_int_16c98c]
	mov esi, 4291984127
	xor edx, edx
	call draw_text_in_box
.L643aa:
	mov eax, dword ptr [rip + mod_menu_int_31ac44]
	xor r12d, r12d
	cmp eax, ebx
	jge .L6472e
	movsxd r14, eax
	movsxd r13, ebx
	xor ecx, ecx
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 72], r13
.L643cb:
	mov rcx, r14
	mov edx, r14d
	sub edx, eax
	xorps xmm1, xmm1
	cvtsi2ss xmm1, edx
	shl rcx, 4
	lea rax, [rip + mod_menu_data_31ac60]
	mov r15, qword ptr [rcx + rax]
	mulss xmm1, dword ptr [rip + mod_menu_int_16c7d0]
	addss xmm1, dword ptr [rip + mod_menu_int_16c7ec]
	movaps xmm3, xmm1
	addss xmm3, dword ptr [rip + mod_menu_int_16c61c]
	cmp byte ptr [rcx + rax + 8], 0
	je .L64484
	add r15, 10
	movaps xmm0, xmmword ptr [rip + mod_menu_block_16ba10]
	movups xmmword ptr [rbp - 400], xmm0
	lea rax, [rbp - 384]
	mov dword ptr [rax + 8], r12d
	mov qword ptr [rax], 0
	movsd xmm0, qword ptr [rip + mod_menu_long_16bc20]
	movsd qword ptr [rbp - 372], xmm0
	mov dword ptr [rax + 36], r12d
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 20], xmm0
	mov qword ptr [rbp - 344], 2
	mov rdi, r15
	movss xmm0, dword ptr [rip + mod_menu_int_16c600]
	movaps xmm1, xmm3
	movss xmm2, dword ptr [rip + mod_menu_int_16c5e0]
	movss xmm3, dword ptr [rip + mod_menu_int_16c788]
	lea rsi, [rbp - 400]
	call draw_overlay_text
	jmp .L64709
.L64484:
	mov r13d, dword ptr [r15]
	mov eax, dword ptr [rip + mod_menu_int_31ac48]
	mov r12d, 3368867583
	mov dword ptr [rbp - 64], eax
	cmp r13d, eax
	mov eax, 269620991
	cmove r12d, eax
	movss dword ptr [rbp - 44], xmm3
	jne .L644e9
	xorps xmm5, xmm5
	movss xmm0, dword ptr [rip + mod_menu_int_16c6ec]
	movss xmm2, dword ptr [rip + mod_menu_int_16c7f0]
	movss xmm3, dword ptr [rip + mod_menu_int_16c928]
	mov edi, 4294967270
	mov esi, 4294967270
	xor edx, edx
	movss xmm4, dword ptr [rip + mod_menu_int_16c708]
	call draw_overlay_line
	movss xmm3, dword ptr [rbp - 44]
	mov rax, r15
	mov qword ptr [rbp - 56], r15
.L644e9:
	mov qword ptr [rbp - 136], 64
	mov dword ptr [rbp - 128], 1018444120
	mov dword ptr [rbp - 124], r12d
	xor r12d, r12d
	lea rax, [rbp - 120]
	mov dword ptr [rax + 8], r12d
	mov qword ptr [rax], 0
	movsd xmm0, qword ptr [rip + mod_menu_long_16bc20]
	movsd qword ptr [rbp - 108], xmm0
	mov dword ptr [rax + 36], r12d
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 20], xmm0
	mov qword ptr [rbp - 80], 2
	lea rdi, [r15 + 10]
	xor eax, eax
	cmp byte ptr [r15 + 528], 4
	sete al
	lea rcx, [rip + mod_menu_data_16d118]
	movss xmm2, dword ptr [rcx + 4*rax]
	movss xmm0, dword ptr [rip + mod_menu_int_16c600]
	movaps xmm1, xmm3
	movss xmm3, dword ptr [rip + mod_menu_int_16c788]
	lea rsi, [rbp - 136]
	call draw_overlay_text
	movzx eax, byte ptr [r15 + 528]
	cmp eax, 4
	je .L64705
	mov dword ptr [rbp - 60], r13d
	jae .L64693
	mov eax, eax
	lea rcx, [rip + jpt_64598]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	cmp dword ptr [r15 + 532], 0
	lea rcx, [rip + aOn]
	lea rax, [rip + aOff_0]
	cmove rcx, rax
	mov esi, 256
	lea r13, [rbp - 656]
	mov rdi, r13
	lea rdx, [rip + aS_5]
	xor eax, eax
	call measure_text_length_import
	jmp .L646a1
	xorps xmm0, xmm0
	cvtss2sd xmm0, dword ptr [r15 + 552]
	mov esi, 256
	lea r13, [rbp - 656]
	mov rdi, r13
	lea rdx, [rip + a2f]
	mov al, 1
	call measure_text_length_import
	jmp .L646a1
	mov eax, dword ptr [r15 + 532]
	mov r15, qword ptr [r15 + 576]
	test r15, r15
	lea rcx, [rip + data_15b0c2]
	cmove r15, rcx
	test eax, eax
	jle .L6463a
.L64624:
	mov cl, byte ptr [r15]
	test cl, cl
	je .L6463a
	xor edx, edx
	cmp cl, 10
	sete dl
	inc r15
	sub eax, edx
	jne .L64624
.L6463a:
	mov rdi, r15
	lea rsi, [rip + data_1632a9]
	call count_leading_delimiter_chars
	mov esi, 256
	lea r13, [rbp - 656]
	mov rdi, r13
	lea rdx, [rip + aS_0]
	mov ecx, eax
	mov r8, r15
	xor eax, eax
	call measure_text_length_import
	jmp .L646a1
	mov ecx, dword ptr [r15 + 532]
	mov esi, 256
	lea r13, [rbp - 656]
	mov rdi, r13
	lea rdx, [rip + aD_0]
	xor eax, eax
	call measure_text_length_import
	jmp .L646a1
.L64693:
	mov byte ptr [rbp - 656], 0
	lea r13, [rbp - 656]
.L646a1:
	mov eax, dword ptr [rbp - 64]
	cmp dword ptr [rbp - 60], eax
	lea rdx, [rip + aS_5]
	lea rax, [rip + aS]
	cmove rdx, rax
	mov esi, 264
	lea r15, [rbp - 400]
	mov rdi, r15
	mov rcx, r13
	xor eax, eax
	call measure_text_length_import
	mov dword ptr [rbp - 84], 2
	mov rdi, r15
	movss xmm0, dword ptr [rip + mod_menu_int_16c990]
	movss xmm1, dword ptr [rbp - 44]
	movss xmm2, dword ptr [rip + mod_menu_int_16c70c]
	movss xmm3, dword ptr [rip + mod_menu_int_16c788]
	lea rsi, [rbp - 136]
	call draw_overlay_text
.L64705:
	mov r13, qword ptr [rbp - 72]
.L64709:
	lea rcx, [r14 + 1]
	movsxd rax, dword ptr [rip + mod_menu_int_31ac44]
	cmp rcx, r13
	jge .L64734
	mov rdx, rax
	add rdx, 10
	cmp r14, rdx
	mov r14, rcx
	jl .L643cb
	jmp .L64734
.L6472e:
	xor ecx, ecx
	mov qword ptr [rbp - 56], rcx
.L64734:
	test ebx, ebx
	jne .L647a7
	movaps xmm0, xmmword ptr [rip + mod_menu_block_16b710]
	lea rsi, [rbp - 400]
	movups xmmword ptr [rsi], xmm0
	xor eax, eax
	mov dword ptr [rsi + 24], eax
	mov qword ptr [rsi + 16], 0
	movsd xmm0, qword ptr [rip + mod_menu_long_16bc20]
	movsd qword ptr [rsi + 28], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + 36], xmm0
	mov dword ptr [rsi + 52], eax
	mov qword ptr [rsi + 56], 2
	lea rdi, [rip + aNothingToSetHe]
	movss xmm0, dword ptr [rip + mod_menu_int_16c600]
	movss xmm1, dword ptr [rip + mod_menu_int_16c7ec]
	movss xmm2, dword ptr [rip + mod_menu_int_16c5e0]
	movss xmm3, dword ptr [rip + mod_menu_int_16c7d0]
	call draw_overlay_text
	mov eax, dword ptr [rip + mod_menu_int_31ac44]
.L647a7:
	test eax, eax
	je .L647e4
	lea rdi, [rip + text_15d2b1]
	movss xmm0, dword ptr [rip + int_16c700]
	movss xmm1, dword ptr [rip + mod_menu_int_16c604]
	movss xmm2, dword ptr [rip + int_16c950]
	mov esi, 3368867583
	mov edx, 1
	call draw_text_in_box
	mov eax, dword ptr [rip + mod_menu_int_31ac44]
	add eax, 11
	jmp .L647e9
.L647e4:
	mov eax, 11
.L647e9:
	cmp eax, ebx
	jge .L6481b
	lea rdi, [rip + text_15d2b1]
	movss xmm0, dword ptr [rip + int_16c700]
	movss xmm1, dword ptr [rip + mod_menu_int_16c608]
	movss xmm2, dword ptr [rip + int_16c950]
	mov esi, 3368867583
	mov edx, 1
	call draw_text_in_box
.L6481b:
	mov rbx, qword ptr [rbp - 56]
	test rbx, rbx
	je .L648b5
	cmp byte ptr [rbx + 266], 0
	je .L6489a
	lea rdi, [rbx + 266]
	movaps xmm0, xmmword ptr [rip + mod_menu_block_16b720]
	lea rsi, [rbp - 400]
	movups xmmword ptr [rsi], xmm0
	xor eax, eax
	mov dword ptr [rsi + 24], eax
	mov qword ptr [rsi + 16], 0
	movsd xmm0, qword ptr [rip + mod_menu_long_16bc20]
	movsd qword ptr [rsi + 28], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + 36], xmm0
	mov dword ptr [rsi + 52], eax
	mov qword ptr [rsi + 56], 2
	movss xmm0, dword ptr [rip + mod_menu_int_16c600]
	movss xmm1, dword ptr [rip + mod_menu_int_16c84c]
	movss xmm2, dword ptr [rip + mod_menu_int_16c5e0]
	movss xmm3, dword ptr [rip + int_16c7d4]
	call draw_overlay_text
.L6489a:
	cmp byte ptr [rbx + 528], 4
	lea rax, [rip + aXChooseCircleB]
	lea rdi, [rip + aXChangeSquareS]
	cmove rdi, rax
	jmp .L648bc
.L648b5:
	lea rdi, [rip + aXChooseCircleB]
.L648bc:
	movss xmm0, dword ptr [rip + mod_menu_int_16c600]
	movss xmm1, dword ptr [rip + mod_menu_int_16ca54]
	movss xmm2, dword ptr [rip + mod_menu_int_16c7f4]
	mov esi, 3368867583
	xor edx, edx
	call draw_text_in_box
.L648e0:
	add rsp, 616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_648f1
inside_648f1:
	ret
	.size run_mod_settings_menu, . - run_mod_settings_menu
.endif

// Returns early when there are no entries, else finds a neighbouring page.
.ifndef FROM_C_find_sibling_page_start
	.section .text.find_sibling_page_start,"ax",@progbits
	.globl find_sibling_page_start
	.type find_sibling_page_start,@function
find_sibling_page_start:
	mov edx, dword ptr [rip + mod_menu_int_319c38]
	xor ecx, ecx
	test edx, edx
	jle inside_649e2
	.size find_sibling_page_start, . - find_sibling_page_start
.endif

// Returns the page before or after the given one under the same parent.
.ifndef FROM_C_find_neighbour_settings_page
	.section .text.find_neighbour_settings_page,"ax",@progbits
	.globl find_neighbour_settings_page
	.type find_neighbour_settings_page,@function
find_neighbour_settings_page:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 3976
	mov r8d, dword ptr [rip + mod_menu_int_1ea6a8]
	shl rdx, 3
	mov eax, 4294967295
	lea r9, [rip + mod_menu_long_319c40]
	xor r10d, r10d
.L64983:
	mov r11, qword ptr [r10 + r9]
	cmp byte ptr [r11 + 8], 1
	jne .L649ac
	test r8d, r8d
	je .L64999
	cmp dword ptr [r11 + 4], r8d
	jne .L649ac
.L64999:
	cmp dword ptr [r11], edi
	cmove eax, ecx
	movsxd rbx, ecx
	inc ecx
	mov qword ptr [rbp + 8*rbx - 4112], r11
.L649ac:
	add r10, 8
	cmp rdx, r10
	jne .L64983
	test ecx, ecx
	je .L649cb
	test eax, eax
	js .L649cf
	add esi, ecx
	add esi, eax
	mov eax, esi
	cdq
	idiv ecx
	movsxd rax, edx
	jmp .L649d1
.L649cb:
	xor ecx, ecx
	jmp .L649d9
.L649cf:
	xor eax, eax
.L649d1:
	mov rcx, qword ptr [rbp + 8*rax - 4112]
.L649d9:
	add rsp, 3976
	pop rbx
	pop rbp
	.globl inside_649e2
inside_649e2:
	mov rax, rcx
	ret
	.size find_neighbour_settings_page, . - find_neighbour_settings_page
.endif

// Returns zero when there are no entries, else collects the page items.
.ifndef FROM_C_collect_page_items_start
	.section .text.collect_page_items_start,"ax",@progbits
	.globl collect_page_items_start
	.type collect_page_items_start,@function
collect_page_items_start:
	mov ecx, dword ptr [rip + mod_menu_int_319c38]
	test ecx, ecx
	jle inside_64a7a
	.size collect_page_items_start, . - collect_page_items_start
.endif

// Fills the list of rows belonging to a settings page.
.ifndef FROM_C_collect_settings_page_items
	.section .text.collect_settings_page_items,"ax",@progbits
	.globl collect_settings_page_items
	.type collect_settings_page_items,@function
collect_settings_page_items:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea rdx, [8*rcx]
	xor esi, esi
	lea r8, [rip + mod_menu_long_319c40]
	lea r9, [rip + mod_menu_data_31ac60]
	xor eax, eax
.L64a15:
	mov r10, qword ptr [r8 + 8*rsi]
	cmp byte ptr [r10 + 8], 2
	jne .L64a6d
	cmp dword ptr [r10 + 4], edi
	jne .L64a6d
	cdqe
	mov r11, rax
	shl r11, 4
	mov qword ptr [r11 + r9], r10
	mov byte ptr [r11 + r9 + 8], 1
	inc eax
	xor r11d, r11d
.L64a3e:
	mov rbx, qword ptr [r11 + r8]
	cmp byte ptr [rbx + 8], 3
	jne .L64a64
	mov r14d, dword ptr [rbx + 4]
	cmp r14d, dword ptr [r10]
	jne .L64a64
	movsxd r14, eax
	inc eax
	shl r14, 4
	mov qword ptr [r14 + r9], rbx
	mov byte ptr [r14 + r9 + 8], 0
.L64a64:
	add r11, 8
	cmp rdx, r11
	jne .L64a3e
.L64a6d:
	inc rsi
	cmp rsi, rcx
	jne .L64a15
	pop rbx
	pop r14
	pop rbp
	ret
	.globl inside_64a7a
inside_64a7a:
	xor eax, eax
	ret
	.size collect_settings_page_items, . - collect_settings_page_items
.endif

// Creates a list dialog with title, lines and a back label.
.ifndef FROM_C_open_mod_choice_list
	.section .text.open_mod_choice_list,"ax",@progbits
	.globl open_mod_choice_list
	.type open_mod_choice_list,@function
open_mod_choice_list:
	push rbp
	mov rbp, rsp
	mov rcx, rdx
	mov rdx, rsi
	mov esi, 255
	mov r8d, 5
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_78ee2
inside_78ee2:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 376
	mov r12d, r8d
	mov r13, rcx
	mov qword ptr [rbp - 48], rdx
	mov rbx, rsi
	mov r14, rdi
	lea rdi, [rbp - 408]
	xor r15d, r15d
	mov edx, 360
	xor esi, esi
	call memset
	call is_on_script_thread
	test al, al
	je .L790ab
	xor r15d, r15d
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	call check_display_text
	test al, al
	je .L790ab
	mov esi, 4095
	mov rdi, qword ptr [rbp - 48]
	mov edx, 1
	call check_display_text
	test al, al
	je .L790ab
	test r13, r13
	je .L78f73
	cmp byte ptr [r13], 0
	lea rdi, [rip + aBack]
	cmovne rdi, r13
	jmp .L78f7a
.L78f73:
	lea rdi, [rip + aBack]
.L78f7a:
	lea rsi, [rbp - 408]
	mov edx, r12d
	call split_text_into_lines
	test al, al
	je .L790ab
	xor r15d, r15d
	lea rax, [rip + mod_menu_data_36f440]
	xor ecx, ecx
.L78f9d:
	mov rdx, r15
	lea r15, [rax + rcx]
	test rdx, rdx
	cmovne r15, rdx
	cmp dword ptr [rcx + rax], 0
	cmovne r15, rdx
	add rcx, 360
	cmp rcx, 2880
	jne .L78f9d
	xor ecx, ecx
.L78fc5:
	mov rdx, r15
	lea r15, [rax + rcx]
	test rdx, rdx
	je .L78fec
	mov esi, dword ptr [rdx]
	test esi, esi
	je .L78ffa
	cmp byte ptr [rcx + rax + 16], 0
	jne .L78ffa
	cmp dword ptr [rcx + rax + 12], 0
	jne .L78ffa
	cmp dword ptr [r15], esi
	jl .L78ff3
	jmp .L78ffa
.L78fec:
	cmp byte ptr [rcx + rax + 16], 0
	jne .L78ffa
.L78ff3:
	cmp dword ptr [rcx + rax + 12], 0
	je .L78ffd
.L78ffa:
	mov r15, rdx
.L78ffd:
	add rcx, 360
	cmp rcx, 2880
	jne .L78fc5
	mov rdi, r14
	call duplicate_text
	mov rbx, rax
	mov qword ptr [rbp - 384], rax
	mov rdi, qword ptr [rbp - 48]
	call duplicate_text
	mov r14, rax
	mov qword ptr [rbp - 376], rax
	test r15, r15
	je .L79098
	test rbx, rbx
	je .L79098
	test r14, r14
	je .L79098
	mov rdi, qword ptr [r15 + 24]
	call free
	mov rdi, qword ptr [r15 + 32]
	call free
	mov edx, 360
	mov rdi, r15
	xor esi, esi
	call memset
	mov eax, dword ptr [rip + mod_menu_int_1ebb48]
	lea ecx, [rax + 1]
	mov dword ptr [rip + mod_menu_int_1ebb48], ecx
	lea rbx, [rbp - 408]
	mov dword ptr [rbx], eax
	mov byte ptr [rbx + 16], 1
	call return_without_effect
	mov edx, 360
	mov rdi, r15
	mov rsi, rbx
	call memcpy_import
	mov r15d, dword ptr [rbx]
	jmp .L790ab
.L79098:
	mov rdi, rbx
	call free
	mov rdi, r14
	call free
	xor r15d, r15d
.L790ab:
	mov eax, r15d
	add rsp, 376
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size open_mod_choice_list, . - open_mod_choice_list
.endif

// Updates a list dialog with default settings.
.ifndef FROM_C_update_choice_list_default
	.section .text.update_choice_list_default,"ax",@progbits
	.globl update_choice_list_default
	.type update_choice_list_default,@function
update_choice_list_default:
	push rbp
	mov rbp, rsp
	mov r8, rcx
	mov rcx, rdx
	mov edx, 255
	mov r9d, 5
	call update_choice_list
	test eax, eax
	setne al
	pop rbp
	ret
	.size update_choice_list_default, . - update_choice_list_default
.endif

// Replaces the content of an open list dialog.
.ifndef FROM_C_update_choice_list
	.section .text.update_choice_list,"ax",@progbits
	.globl update_choice_list
	.type update_choice_list,@function
update_choice_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 392
	mov dword ptr [rbp - 44], r9d
	mov qword ptr [rbp - 56], r8
	mov qword ptr [rbp - 64], rcx
	mov rbx, rdx
	mov r14, rsi
	mov r13d, edi
	call is_on_script_thread
	test al, al
	je .L7913c
	mov r15d, 40
	lea r12, [rip + mod_menu_data_36f440]
.L79120:
	test r13d, r13d
	je .L7912c
	cmp dword ptr [r15 + r12 - 40], r13d
	je .L79154
.L7912c:
	add r15, 360
	cmp r15, 2920
	jne .L79120
.L7913c:
	xor r13d, r13d
.L7913f:
	mov eax, r13d
	add rsp, 392
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L79154:
	lea rdi, [rbp - 424]
	xor r13d, r13d
	mov edx, 360
	xor esi, esi
	call memset
	test r14, r14
	je .L79180
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	call check_display_text
	test al, al
	je .L7913f
.L79180:
	mov esi, 4095
	mov rdi, qword ptr [rbp - 64]
	mov edx, 1
	call check_display_text
	test al, al
	je .L7913f
	mov rdi, qword ptr [rbp - 56]
	test rdi, rdi
	je .L791b3
	lea rsi, [rbp - 424]
	mov edx, dword ptr [rbp - 44]
	call split_text_into_lines
	test al, al
	je .L7913f
.L791b3:
	test r14, r14
	je .L791c5
	mov rdi, r14
	call duplicate_text
	mov rbx, rax
	jmp .L791c7
.L791c5:
	xor ebx, ebx
.L791c7:
	mov rdi, qword ptr [rbp - 64]
	call duplicate_text
	mov r13, rax
	test rax, rax
	je .L791e2
	test r14, r14
	je .L791f7
	test rbx, rbx
	jne .L791f7
.L791e2:
	mov rdi, rbx
	call free
	mov rdi, r13
	call free
	jmp .L7913c
.L791f7:
	test rbx, rbx
	je .L7920b
	mov rdi, qword ptr [r15 + r12 - 16]
	call free
	mov qword ptr [r15 + r12 - 16], rbx
.L7920b:
	mov rdi, qword ptr [r15 + r12 - 8]
	call free
	mov qword ptr [r15 + r12 - 8], r13
	cmp qword ptr [rbp - 56], 0
	je .L7924a
	lea rdi, [r12 + r15]
	lea rbx, [rbp - 384]
	mov edx, 320
	mov rsi, rbx
	call memcpy_import
	mov eax, dword ptr [rbx - 36]
	mov dword ptr [r15 + r12 - 36], eax
	mov dword ptr [r15 + r12 - 32], 0
.L7924a:
	mov byte ptr [r15 + r12 - 24], 1
	mov r13d, 1
	jmp .L7913f
	.size update_choice_list, . - update_choice_list
.endif

// Returns and clears the chosen line of a dialog.
.ifndef FROM_C_take_choice_list_result
	.section .text.take_choice_list_result,"ax",@progbits
	.globl take_choice_list_result
	.type take_choice_list_result,@function
take_choice_list_result:
	push rbp
	mov rbp, rsp
	mov ecx, 12
	lea rdx, [rip + mod_menu_data_36f440]
.L7926b:
	test edi, edi
	je .L79275
	cmp dword ptr [rcx + rdx - 12], edi
	je .L7928c
.L79275:
	add rcx, 360
	cmp rcx, 2892
	jne .L7926b
	mov eax, 4294967295
	jmp .L79296
.L7928c:
	mov eax, dword ptr [rcx + rdx]
	mov dword ptr [rcx + rdx], 0
.L79296:
	pop rbp
	ret
	.size take_choice_list_result, . - take_choice_list_result
.endif

// Returns and clears the chosen line of a dialog.
.ifndef FROM_C_take_choice_list_result_again
	.section .text.take_choice_list_result_again,"ax",@progbits
	.globl take_choice_list_result_again
	.type take_choice_list_result_again,@function
take_choice_list_result_again:
	push rbp
	mov rbp, rsp
	mov ecx, 12
	lea rdx, [rip + mod_menu_data_36f440]
.L792a8:
	test edi, edi
	je .L792b2
	cmp dword ptr [rcx + rdx - 12], edi
	je .L792c9
.L792b2:
	add rcx, 360
	cmp rcx, 2892
	jne .L792a8
	mov eax, 4294967295
	jmp .L792d3
.L792c9:
	mov eax, dword ptr [rcx + rdx]
	mov dword ptr [rcx + rdx], 0
.L792d3:
	pop rbp
	ret
	.size take_choice_list_result_again, . - take_choice_list_result_again
.endif

// Tells whether a dialog has a positive state.
.ifndef FROM_C_is_choice_list_active
	.section .text.is_choice_list_active,"ax",@progbits
	.globl is_choice_list_active
	.type is_choice_list_active,@function
is_choice_list_active:
	push rbp
	mov rbp, rsp
	mov eax, 16
	lea rcx, [rip + mod_menu_data_36f440]
.L792e5:
	test edi, edi
	je .L792ef
	cmp dword ptr [rax + rcx - 16], edi
	je .L79304
.L792ef:
	add rax, 360
	cmp rax, 2896
	jne .L792e5
	mov eax, 4294967295
	jmp .L79316
.L79304:
	movzx edx, byte ptr [rax + rcx]
	xor esi, esi
	cmp dword ptr [rax + rcx - 4], 0
	setne sil
	lea eax, [rdx + 2*rsi]
.L79316:
	test eax, eax
	setg cl
	and al, cl
	pop rbp
	ret
	.size is_choice_list_active, . - is_choice_list_active
.endif

// Returns the state number of a dialog.
.ifndef FROM_C_get_choice_list_state
	.section .text.get_choice_list_state,"ax",@progbits
	.globl get_choice_list_state
	.type get_choice_list_state,@function
get_choice_list_state:
	push rbp
	mov rbp, rsp
	mov eax, 16
	lea rcx, [rip + mod_menu_data_36f440]
.L7932f:
	test edi, edi
	je .L79339
	cmp dword ptr [rax + rcx - 16], edi
	je .L7934e
.L79339:
	add rax, 360
	cmp rax, 2896
	jne .L7932f
	mov eax, 4294967295
	jmp .L79360
.L7934e:
	movzx edx, byte ptr [rax + rcx]
	xor esi, esi
	cmp dword ptr [rax + rcx - 4], 0
	setne sil
	lea eax, [rdx + 2*rsi]
.L79360:
	pop rbp
	ret
	.size get_choice_list_state, . - get_choice_list_state
.endif

// Tells whether a dialog with this id exists.
.ifndef FROM_C_has_choice_list
	.section .text.has_choice_list,"ax",@progbits
	.globl has_choice_list
	.type has_choice_list,@function
has_choice_list:
	push rbp
	mov rbp, rsp
	call find_choice_list
	test eax, eax
	setne al
	pop rbp
	ret
	.size has_choice_list, . - has_choice_list
.endif

// Looks for a dialog id in the eight slots.
.ifndef FROM_C_find_choice_list
	.section .text.find_choice_list,"ax",@progbits
	.globl find_choice_list
	.type find_choice_list,@function
find_choice_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor r14d, r14d
	lea r15, [rip + mod_menu_data_36f440]
.L79386:
	test edi, edi
	je .L79390
	cmp dword ptr [r14 + r15], edi
	je .L793a4
.L79390:
	add r14, 360
	cmp r14, 2880
	jne .L79386
	xor eax, eax
	jmp .L793d0
.L793a4:
	lea rbx, [r15 + r14]
	mov rdi, qword ptr [r14 + r15 + 24]
	call free
	mov rdi, qword ptr [r14 + r15 + 32]
	call free
	mov edx, 360
	mov rdi, rbx
	xor esi, esi
	call memset
	mov eax, 1
.L793d0:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_choice_list, . - find_choice_list
.endif

// Draws the list dialogs and messages and handles their input.
.ifndef FROM_C_draw_mod_choice_lists
	.section .text.draw_mod_choice_lists,"ax",@progbits
	.globl draw_mod_choice_lists
	.type draw_mod_choice_lists,@function
draw_mod_choice_lists:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	call get_game_tick_time
	mov r14d, eax
	call forward_to_query_2a930
	mov ecx, dword ptr [rip + mod_menu_int_370090]
	mov dword ptr [rbp - 76], ecx
	mov dword ptr [rbp - 80], eax
	mov dword ptr [rip + mod_menu_int_370090], eax
	call return_one
	mov dword ptr [rbp - 60], eax
	lea r12, [rbp - 148]
	movss xmm4, dword ptr [rip + int_16ca5c]
	movss xmm0, dword ptr [rip + mod_menu_int_16c880]
	movss dword ptr [rbp - 48], xmm0
	mov r13d, 32
	lea r15, [rip + data_36f080]
	xorps xmm2, xmm2
	movsd xmm3, qword ptr [rip + mod_menu_long_16bc20]
	mov dword ptr [rbp - 84], r14d
.L7944e:
	mov eax, dword ptr [r13 + r15 - 32]
	test eax, eax
	je .L797c5
	mov ecx, dword ptr [r13 + r15 - 20]
	test ecx, ecx
	je .L79474
	mov edx, r14d
	sub edx, dword ptr [r13 + r15 - 24]
	cmp edx, ecx
	jae .L79547
.L79474:
	cmp dword ptr [rbp - 60], 0
	je .L797c5
	cmp eax, 2
	movss dword ptr [rbp - 44], xmm4
	ja .L7958a
	xor ecx, ecx
	xor edx, edx
	cmp eax, 1
	setne cl
	sete dl
	mov rdi, qword ptr [r13 + r15 - 8]
	movss xmm1, dword ptr [rbp - 48]
	addss xmm1, dword ptr [rip + mod_menu_int_16c764]
	lea rax, [rip + mod_menu_data_16d230]
	movss xmm0, dword ptr [rax + 4*rdx]
	neg ecx
	or ecx, 4291984127
	movups xmmword ptr [r12 + 44], xmm2
	movups xmmword ptr [r12 + 32], xmm2
	movups xmmword ptr [r12 + 16], xmm2
	movups xmmword ptr [r12], xmm2
	mov dword ptr [rbp - 152], 64
	movss dword ptr [rbp - 144], xmm0
	mov dword ptr [rbp - 140], ecx
	mov dword ptr [rbp - 100], 1
	movsd qword ptr [rbp - 124], xmm3
	mov dword ptr [rbp - 112], 192
	xorps xmm3, xmm3
	movss xmm0, dword ptr [rip + int_16c78c]
	movss xmm2, dword ptr [rip + int_16c65c]
	lea rsi, [rbp - 152]
	call draw_overlay_text
	movsd xmm3, qword ptr [rip + mod_menu_long_16bc20]
	xorps xmm2, xmm2
	movss xmm4, dword ptr [rbp - 44]
	movss xmm0, dword ptr [rbp - 48]
	addss xmm0, dword ptr [rip + mod_menu_int_16c610]
	movss dword ptr [rbp - 48], xmm0
	jmp .L797c5
.L79547:
	lea rbx, [r15 + r13]
	add rbx, -32
	mov rdi, qword ptr [rbx + 16]
	movss dword ptr [rbp - 44], xmm4
	call free
	mov rdi, qword ptr [rbx + 24]
	call free
	movsd xmm3, qword ptr [rip + mod_menu_long_16bc20]
	xorps xmm2, xmm2
	movss xmm4, dword ptr [rbp - 44]
	movups xmmword ptr [rbx + 16], xmm2
	movups xmmword ptr [rbx], xmm2
	mov qword ptr [rbx + 32], 0
	jmp .L797c5
.L7958a:
	mov r14, r12
	mov rbx, qword ptr [r13 + r15 - 16]
	mov rax, qword ptr [r13 + r15 - 8]
	mov qword ptr [rbp - 72], rax
	mov r12d, dword ptr [r13 + r15]
	cmp byte ptr [rip + mod_menu_byte_3700a0], 0
	je .L797d8
.L795ad:
	xor eax, eax
	test rbx, rbx
	sete al
	lea rcx, [rip + mod_menu_data_16d2a0]
	movss xmm3, dword ptr [rcx + 4*rax]
	movaps xmm0, xmm3
	addss xmm0, dword ptr [rip + mod_menu_int_16c694]
	movss dword ptr [rbp - 52], xmm0
	xorps xmm5, xmm5
	movss xmm0, dword ptr [rip + mod_menu_int_16c7f4]
	movaps xmm1, xmm4
	movss xmm2, dword ptr [rip + mod_menu_int_16c930]
	movss dword ptr [rbp - 56], xmm3
	mov edi, 168563416
	mov esi, 168563416
	xor edx, edx
	movss xmm4, dword ptr [rip + mod_menu_int_16ca2c]
	call draw_overlay_line
	movss xmm1, dword ptr [rbp - 52]
	movaps xmm3, xmm1
	mulss xmm3, dword ptr [rip + int_16c7d8]
	mulss xmm3, dword ptr [rip + int_16c8a8]
	movss xmm7, dword ptr [rip + mod_menu_int_16c66c]
	test r12d, r12d
	js .L7963d
	movaps xmm7, xmm3
	addss xmm7, dword ptr [rip + mod_menu_int_16ca2c]
	addss xmm7, dword ptr [rip + mod_menu_int_16c66c]
.L7963d:
	movss xmm6, dword ptr [rbp - 44]
	js .L7966e
	movaps xmm2, xmm6
	addss xmm2, dword ptr [rip + int_16c7c0]
	movss dword ptr [rsp + 32], xmm1
	mov dword ptr [rsp + 40], 1065353216
	mov ecx, r12d
	movss xmm1, dword ptr [rip + mod_menu_int_16c66c]
	call qword ptr [rip + mod_menu_long_370098]
.L7966e:
	movss xmm4, dword ptr [rip + mod_menu_int_16c670]
	subss xmm4, xmm7
	movss xmm3, dword ptr [rip + mod_menu_int_16c760]
	movss xmm1, dword ptr [rip + int_16c7c4]
	test rbx, rbx
	mov r12, r14
	xorps xmm5, xmm5
	movsd xmm0, qword ptr [rip + mod_menu_long_16bc20]
	lea r14, [rbp - 152]
	je .L79745
	movaps xmm1, xmm6
	addss xmm1, dword ptr [rip + int_16c7c0]
	movups xmmword ptr [r12 + 44], xmm5
	movups xmmword ptr [r12 + 32], xmm5
	movups xmmword ptr [r12 + 16], xmm5
	movups xmmword ptr [r12], xmm5
	mov dword ptr [rbp - 152], 64
	movabs rax, -12812612274996904
	mov qword ptr [rbp - 144], rax
	mov dword ptr [rbp - 96], 2
	movsd qword ptr [rbp - 124], xmm0
	mov dword ptr [rbp - 112], 192
	mov rdi, rbx
	movaps xmm0, xmm7
	movaps xmm2, xmm4
	movss xmm3, dword ptr [rip + int_16c94c]
	mov rsi, r14
	movss dword ptr [rbp - 52], xmm7
	movss dword ptr [rbp - 88], xmm4
	call draw_overlay_text
	xorps xmm5, xmm5
	movss xmm4, dword ptr [rbp - 88]
	movsd xmm0, qword ptr [rip + mod_menu_long_16bc20]
	movss xmm7, dword ptr [rbp - 52]
	movss xmm6, dword ptr [rbp - 44]
	movss xmm3, dword ptr [rip + mod_menu_int_16c698]
	movss xmm1, dword ptr [rip + mod_menu_int_16ca30]
.L79745:
	addss xmm1, xmm6
	movups xmmword ptr [r12 + 44], xmm5
	movups xmmword ptr [r12 + 32], xmm5
	movups xmmword ptr [r12 + 16], xmm5
	movups xmmword ptr [r12], xmm5
	mov dword ptr [rbp - 152], 64
	movabs rax, -3277596918
	mov qword ptr [rbp - 144], rax
	mov dword ptr [rbp - 96], 2
	movsd qword ptr [rbp - 124], xmm0
	mov dword ptr [rbp - 112], 192
	mov rdi, qword ptr [rbp - 72]
	movaps xmm0, xmm7
	movaps xmm2, xmm4
	mov rsi, r14
	call draw_overlay_text
	movss xmm4, dword ptr [rbp - 44]
	movss xmm0, dword ptr [rbp - 56]
	addss xmm0, dword ptr [rip + int_16c7c0]
	addss xmm4, xmm0
	mov r14d, dword ptr [rbp - 84]
	xorps xmm2, xmm2
	movsd xmm3, qword ptr [rip + mod_menu_long_16bc20]
.L797c5:
	add r13, 40
	cmp r13, 992
	jne .L7944e
	jmp .L797fc
.L797d8:
	lea rdi, [rip + aDrawimage]
	call find_script_api_function
	movss xmm4, dword ptr [rbp - 44]
	mov qword ptr [rip + mod_menu_long_370098], rax
	mov byte ptr [rip + mod_menu_byte_3700a0], 1
	jmp .L795ad
.L797fc:
	movss xmm0, dword ptr [rip + mod_menu_int_16c5b4]
	movss dword ptr [rbp - 44], xmm0
	lea r14, [rip + data_36ff90]
	xor r12d, r12d
	lea r13, [rip + data_1ebb50]
	mov r15, r14
.L7981d:
	cmp dword ptr [r12 + r14], 0
	je .L7993f
	cmp dword ptr [rbp - 60], 0
	je .L7993f
	mov eax, dword ptr [r15 + 4]
	xor ecx, ecx
.L79838:
	cmp dword ptr [rcx + r13], eax
	je .L7984c
	add rcx, 16
	cmp rcx, 64
	jne .L79838
	xor ebx, ebx
	jmp .L79851
.L7984c:
	mov rbx, qword ptr [rcx + r13 + 8]
.L79851:
	mov rdi, qword ptr [r15 + 8]
	movss xmm0, dword ptr [rip + mod_menu_int_16c69c]
	call draw_named_picture_scaled
	movss dword ptr [rbp - 56], xmm0
	mov rdi, rbx
	movss xmm0, dword ptr [rip + mod_menu_int_16c69c]
	call draw_named_picture_scaled
	movss xmm4, dword ptr [rip + mod_menu_int_16c804]
	movss xmm2, dword ptr [rbp - 56]
	subss xmm4, xmm2
	movss dword ptr [rbp - 48], xmm4
	subss xmm4, xmm0
	movss dword ptr [rbp - 72], xmm4
	addss xmm4, dword ptr [rip + mod_menu_int_16c694]
	movss xmm1, dword ptr [rbp - 44]
	movss xmm3, dword ptr [rip + mod_menu_int_16c57c]
	addss xmm1, xmm3
	addss xmm2, xmm0
	addss xmm2, dword ptr [rip + int_16c94c]
	xorps xmm5, xmm5
	movaps xmm0, xmm4
	movss xmm3, dword ptr [rip + mod_menu_int_16c580]
	mov edi, 168563416
	mov esi, 168563416
	xor edx, edx
	movss xmm4, dword ptr [rip + mod_menu_int_16ca2c]
	call draw_overlay_line
	movss xmm0, dword ptr [rbp - 72]
	addss xmm0, dword ptr [rip + mod_menu_int_16c57c]
	mov rdi, rbx
	movss xmm1, dword ptr [rbp - 44]
	movss xmm2, dword ptr [rip + mod_menu_int_16c69c]
	mov esi, 4291984127
	xor edx, edx
	call draw_text_in_box
	mov rdi, qword ptr [r15 + 8]
	movss xmm0, dword ptr [rbp - 48]
	movss xmm1, dword ptr [rbp - 44]
	movss xmm2, dword ptr [rip + mod_menu_int_16c69c]
	mov esi, 4294967295
	xor edx, edx
	call draw_text_in_box
	movss xmm0, dword ptr [rbp - 44]
	addss xmm0, dword ptr [rip + mod_menu_int_16c8ac]
	movss dword ptr [rbp - 44], xmm0
.L7993f:
	lea r15, [r12 + r14]
	add r15, 16
	add r12, 16
	cmp r12, 256
	jne .L7981d
	mov eax, dword ptr [rbp - 76]
	not eax
	mov edi, dword ptr [rbp - 80]
	and edi, eax
	call handle_choice_list_input
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_mod_choice_lists, . - draw_mod_choice_lists
.endif

// Reads new button presses and passes them to the dialogs.
.ifndef FROM_C_poll_choice_list_input
	.section .text.poll_choice_list_input,"ax",@progbits
	.globl poll_choice_list_input
	.type poll_choice_list_input,@function
poll_choice_list_input:
	push rbp
	mov rbp, rsp
	call forward_to_query_2a930
	mov edi, dword ptr [rip + mod_menu_int_370090]
	not edi
	and edi, eax
	mov dword ptr [rip + mod_menu_int_370090], eax
	pop rbp
	jmp handle_choice_list_input
	.size poll_choice_list_input, . - poll_choice_list_input
.endif

// Thin wrapper that opens a list dialog.
.ifndef FROM_C_open_choice_list_wrapper
	.section .text.open_choice_list_wrapper,"ax",@progbits
	.globl open_choice_list_wrapper
	.type open_choice_list_wrapper,@function
open_choice_list_wrapper:
	push rbp
	mov rbp, rsp
	mov rcx, rdx
	mov rdx, rsi
	mov esi, 127
	mov r8d, 4
	pop rbp
	jmp inside_78ee2
	.size open_choice_list_wrapper, . - open_choice_list_wrapper
.endif

// Updates a list dialog with a shorter line limit.
.ifndef FROM_C_update_choice_list_short
	.section .text.update_choice_list_short,"ax",@progbits
	.globl update_choice_list_short
	.type update_choice_list_short,@function
update_choice_list_short:
	push rbp
	mov rbp, rsp
	mov r8, rcx
	mov rcx, rdx
	mov edx, 127
	mov r9d, 4
	pop rbp
	jmp update_choice_list
	.size update_choice_list_short, . - update_choice_list_short
.endif

// Applies button presses to the topmost list dialog.
.ifndef FROM_C_handle_choice_list_input
	.section .text.handle_choice_list_input,"ax",@progbits
	.globl handle_choice_list_input
	.type handle_choice_list_input,@function
handle_choice_list_input:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	lea rcx, [rip + mod_menu_data_36ffa8]
	mov rax, -9
.L7a3a9:
	inc rax
	je .L7a643
	lea r15, [rcx - 360]
	cmp byte ptr [rcx - 384], 0
	mov rcx, r15
	je .L7a3a9
	mov ecx, dword ptr [r15 - 36]
	cvtsi2ss xmm0, ecx
	mulss xmm0, dword ptr [rip + int_16c7cc]
	bt edi, 12
	jae .L7a3ea
	mov eax, dword ptr [r15 - 32]
	add eax, ecx
	dec eax
	cdq
	idiv ecx
	mov dword ptr [r15 - 32], edx
.L7a3ea:
	addss xmm0, dword ptr [rip + mod_menu_int_16c860]
	movss dword ptr [rbp - 44], xmm0
	mov dword ptr [rbp - 48], edi
	bt edi, 14
	jae .L7a40d
	mov eax, dword ptr [r15 - 32]
	inc eax
	cdq
	idiv ecx
	mov dword ptr [r15 - 32], edx
.L7a40d:
	movss xmm2, dword ptr [rip + int_16c594]
	xorps xmm0, xmm0
	xorps xmm1, xmm1
	movaps xmm3, xmm2
	mov edi, 153
	call draw_filled_rectangle
	movss xmm0, dword ptr [rip + int_16c984]
	movss xmm1, dword ptr [rip + mod_menu_int_16c7ec]
	movss xmm2, dword ptr [rip + mod_menu_int_16c860]
	xor r12d, r12d
	movss xmm4, dword ptr [rip + int_16c7c4]
	xorps xmm5, xmm5
	movss xmm3, dword ptr [rbp - 44]
	mov edi, 168563452
	mov esi, 168563452
	xor edx, edx
	call draw_overlay_line
	mov rdi, qword ptr [r15 - 16]
	xorps xmm0, xmm0
	lea r14, [rbp - 112]
	movups xmmword ptr [r14 + 4], xmm0
	movups xmmword ptr [r14 + 48], xmm0
	movups xmmword ptr [r14 + 20], xmm0
	movups xmmword ptr [r14 + 36], xmm0
	mov eax, 64
	mov dword ptr [r14], eax
	movabs rax, -12812612269292650
	mov qword ptr [r14 + 8], rax
	mov ebx, 2
	mov dword ptr [r14 + 56], ebx
	movsd xmm0, qword ptr [rip + mod_menu_long_16bc20]
	movsd qword ptr [r14 + 28], xmm0
	mov r13d, 192
	mov dword ptr [r14 + 40], r13d
	movss xmm0, dword ptr [rip + int_16c920]
	movss xmm1, dword ptr [rip + mod_menu_int_16c5b8]
	movss xmm2, dword ptr [rip + int_16c9c8]
	movss xmm3, dword ptr [rip + int_16c7cc]
	mov rsi, r14
	call draw_overlay_text
	mov rdi, qword ptr [r15 - 8]
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + 4], xmm0
	movups xmmword ptr [r14 + 48], xmm0
	movups xmmword ptr [r14 + 20], xmm0
	movups xmmword ptr [r14 + 36], xmm0
	mov eax, 64
	mov dword ptr [r14], eax
	movabs rax, -3275986305
	mov qword ptr [r14 + 8], rax
	mov dword ptr [r14 + 56], ebx
	movsd xmm0, qword ptr [rip + mod_menu_long_16bc20]
	movsd qword ptr [r14 + 28], xmm0
	mov dword ptr [r14 + 40], r13d
	movss xmm1, dword ptr [rip + mod_menu_int_16c6c8]
	movss xmm3, dword ptr [rip + mod_menu_int_16c8dc]
	lea rsi, [rbp - 112]
	movss xmm0, dword ptr [rip + int_16c920]
	movss xmm2, dword ptr [rip + int_16c9c8]
	call draw_overlay_text
	cmp dword ptr [r15 - 36], 0
	jle .L7a60e
	xor r12d, r12d
	mov r14, r15
.L7a563:
	xorps xmm1, xmm1
	cvtsi2ss xmm1, r12d
	mulss xmm1, dword ptr [rip + int_16c7cc]
	addss xmm1, dword ptr [rip + mod_menu_int_16c9b0]
	mov eax, dword ptr [r15 - 32]
	mov esi, 3368867583
	cmp r12, rax
	jne .L7a5d1
	xorps xmm5, xmm5
	movss xmm0, dword ptr [rip + mod_menu_int_16c884]
	movss dword ptr [rbp - 44], xmm1
	movss xmm1, dword ptr [rbp - 44]
	movss xmm2, dword ptr [rip + mod_menu_int_16c6cc]
	movss xmm3, dword ptr [rip + mod_menu_int_16c580]
	mov edi, 4294967270
	mov esi, 4294967270
	xor edx, edx
	movss xmm4, dword ptr [rip + mod_menu_int_16c708]
	call draw_overlay_line
	movss xmm1, dword ptr [rbp - 44]
	mov esi, 269620991
.L7a5d1:
	addss xmm1, dword ptr [rip + mod_menu_int_16c8e0]
	mov rdi, r14
	movss xmm0, dword ptr [rip + mod_menu_int_16c9cc]
	movss xmm2, dword ptr [rip + mod_menu_int_16c834]
	xor edx, edx
	call draw_text_in_box
	inc r12
	movsxd rax, dword ptr [r15 - 36]
	add r14, 64
	cmp r12, rax
	jl .L7a563
	cmp eax, 1
	sete r12b
.L7a60e:
	mov eax, dword ptr [rbp - 48]
	test al, 64
	jne .L7a62a
	test al, 32
	sete cl
	xor r12b, 1
	mov eax, 1
	or r12b, cl
	je .L7a630
	jmp .L7a639
.L7a62a:
	mov eax, dword ptr [r15 - 32]
	inc eax
.L7a630:
	mov dword ptr [r15 - 28], eax
	mov byte ptr [r15 - 24], 0
.L7a639:
	mov edi, 4294967295
	call ignore_value_hook
.L7a643:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size handle_choice_list_input, . - handle_choice_list_input
.endif

// Returns information on a menu item.
.ifndef FROM_C_menuItemInfo
	.section .text.menuItemInfo,"ax",@progbits
	.globl menuItemInfo
	.type menuItemInfo,@function
menuItemInfo:
	lea rax, [rip + get_menu_item_info]
	jmp call_function_with_windows_args
	lea rax, [rip + change_menu_item_value]
	jmp inside_434d7
	lea rax, [rip + take_requested_menu_page]
	jmp inside_434d7
	.size menuItemInfo, . - menuItemInfo
.endif

// Returns the address of the menu interface table.
.ifndef FROM_C_get_menu_api_table
	.section .text.get_menu_api_table,"ax",@progbits
	.globl get_menu_api_table
	.type get_menu_api_table,@function
get_menu_api_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + mod_menu_data_1ec0e8]
	pop rbp
	ret
	.size get_menu_api_table, . - get_menu_api_table
.endif

// Finds or creates a mod's menu and returns its handle.
.ifndef FROM_C_create_mod_menu
	.section .text.create_mod_menu,"ax",@progbits
	.globl create_mod_menu
	.type create_mod_menu,@function
create_mod_menu:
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
	mov rbx, r9
	mov r14, rdx
	mov r15, rcx
	mov rdi, qword ptr [rbp + 8]
	call find_module_by_address
	mov rdi, rax
	mov rsi, r15
	mov rdx, r14
	call find_or_create_menu_page
	test rbx, rbx
	je .L7d955
	test eax, eax
	je .L7d955
	mov rcx, rax
	shl rcx, 32
	mov qword ptr [rbx], rcx
.L7d955:
	xor ecx, ecx
	test eax, eax
	sete cl
	mov eax, ecx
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
	.size create_mod_menu, . - create_mod_menu
.endif

// Returns 3.
.ifndef FROM_C_get_menu_api_version
	.section .text.get_menu_api_version,"ax",@progbits
	.globl get_menu_api_version
	.type get_menu_api_version,@function
get_menu_api_version:
	push rbp
	mov rbp, rsp
	mov eax, 3
	pop rbp
	ret
	.size get_menu_api_version, . - get_menu_api_version
.endif

// Adds an item to a menu and returns its handle.
.ifndef FROM_C_add_menu_item_call
	.section .text.add_menu_item_call,"ax",@progbits
	.globl add_menu_item_call
	.type add_menu_item_call,@function
add_menu_item_call:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 232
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
	mov r12, r9
	mov r15, rdx
	mov r14, rcx
	mov rdi, qword ptr [rbp + 8]
	call find_module_by_address
	mov ebx, 1
	test r12, r12
	je .L7dabe
	mov rdi, rax
	mov rsi, r14
	xor edx, edx
	call find_or_create_menu_page
	test eax, eax
	je .L7dabe
	mov r14d, eax
	mov edi, 16
	call malloc
	test rax, rax
	je .L7dabe
	mov r13, rax
	mov rax, qword ptr [rbp + 48]
	mov qword ptr [r13], r12
	mov qword ptr [r13 + 8], rax
	xorps xmm0, xmm0
	lea rsi, [rbp - 288]
	movups xmmword ptr [rsi + 32], xmm0
	movups xmmword ptr [rsi + 16], xmm0
	mov qword ptr [rsi], 64
	mov qword ptr [rsi + 8], r15
	lea rax, [rip + run_menu_click_callback]
	mov qword ptr [rsi + 48], rax
	mov qword ptr [rsi + 56], r13
	mov edi, r14d
	call add_item_to_menu_page
	test eax, eax
	js .L7dab6
	mov rcx, qword ptr [rbp + 56]
	xor ebx, ebx
	test rcx, rcx
	je .L7dabe
	shl r14, 32
	mov eax, eax
	add rax, r14
	inc rax
	mov qword ptr [rcx], rax
	jmp .L7dabe
.L7dab6:
	mov rdi, r13
	call free
.L7dabe:
	mov eax, ebx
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
	add rsp, 232
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_menu_item_call, . - add_menu_item_call
.endif

// Adds an item with a callback and returns its handle.
.ifndef FROM_C_add_menu_item_with_callback
	.section .text.add_menu_item_with_callback,"ax",@progbits
	.globl add_menu_item_with_callback
	.type add_menu_item_with_callback,@function
add_menu_item_with_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 248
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
	mov r13d, r9d
	mov r12, rdx
	mov r14, rcx
	mov r15, qword ptr [rbp + 48]
	mov rdi, qword ptr [rbp + 8]
	call find_module_by_address
	mov ebx, 1
	test r15, r15
	je .L7dc3a
	mov rdi, rax
	mov rsi, r14
	xor edx, edx
	call find_or_create_menu_page
	test eax, eax
	je .L7dc3a
	mov r14d, eax
	mov dword ptr [rbp - 228], r13d
	mov edi, 16
	call malloc
	test rax, rax
	je .L7dc3a
	mov r13, rax
	mov rax, qword ptr [rbp + 56]
	mov qword ptr [r13], r15
	mov qword ptr [r13 + 8], rax
	xorps xmm0, xmm0
	lea rsi, [rbp - 296]
	movups xmmword ptr [rsi + 16], xmm0
	movups xmmword ptr [rsi + 32], xmm0
	movabs rax, 4294967360
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], r12
	mov eax, dword ptr [rbp - 228]
	mov dword ptr [rsi + 24], eax
	lea rax, [rip + run_menu_change_callback]
	mov qword ptr [rsi + 48], rax
	mov qword ptr [rsi + 56], r13
	mov edi, r14d
	call add_item_to_menu_page
	test eax, eax
	js .L7dc32
	mov rcx, qword ptr [rbp + 64]
	xor ebx, ebx
	test rcx, rcx
	je .L7dc3a
	shl r14, 32
	mov eax, eax
	add rax, r14
	inc rax
	mov qword ptr [rcx], rax
	jmp .L7dc3a
.L7dc32:
	mov rdi, r13
	call free
.L7dc3a:
	mov eax, ebx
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
	add rsp, 248
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	test ecx, ecx
	jle inside_7dd47
	.size add_menu_item_with_callback, . - add_menu_item_with_callback
.endif

// Sets the value of an item given by a packed handle.
.ifndef FROM_C_set_menu_item_value_by_handle
	.section .text.set_menu_item_value_by_handle,"ax",@progbits
	.globl set_menu_item_value_by_handle
	.type set_menu_item_value_by_handle,@function
set_menu_item_value_by_handle:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	lea esi, [rcx - 1]
	shr rcx, 32
	xor eax, eax
	test edx, edx
	setne al
	mov edi, ecx
	mov edx, eax
	call set_menu_item_value
	xor ecx, ecx
	test eax, eax
	mov eax, 6
	cmovne eax, ecx
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.globl inside_7dd47
inside_7dd47:
	mov eax, 1
	ret
	.size set_menu_item_value_by_handle, . - set_menu_item_value_by_handle
.endif

// Finds a page by owner and name or creates it.
.ifndef FROM_C_find_or_create_menu_page
	.section .text.find_or_create_menu_page,"ax",@progbits
	.globl find_or_create_menu_page
	.type find_or_create_menu_page,@function
find_or_create_menu_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, rdx
	mov r12, rsi
	mov r14, rdi
	mov esi, 128
	mov rdi, r12
	call measure_text_length_limited
	dec rax
	xor ebx, ebx
	cmp rax, 127
	ja .L7deeb
	mov eax, dword ptr [rip + mod_menu_int_376010]
	test eax, eax
	jle .L7de83
	mov qword ptr [rbp - 56], r15
	mov qword ptr [rbp - 48], rax
	lea rax, [8*rax]
	lea rbx, [rax + 2*rax]
	xor r15d, r15d
	lea r13, [rip + mod_menu_data_376020]
.L7de51:
	cmp qword ptr [r15 + r13], r14
	jne .L7de68
	mov rdi, qword ptr [r15 + r13 + 8]
	mov rsi, r12
	call strcmp
	test eax, eax
	je .L7dee6
.L7de68:
	add r15, 24
	cmp rbx, r15
	jne .L7de51
	cmp dword ptr [rbp - 48], 255
	mov ebx, 0
	mov r15, qword ptr [rbp - 56]
	jg .L7ded9
.L7de83:
	mov rdi, r12
	call duplicate_text
	test rax, rax
	je .L7ded9
	mov r13, rax
	test r15, r15
	je .L7de9e
	cmp byte ptr [r15], 0
	jne .L7dea1
.L7de9e:
	mov r15, r12
.L7dea1:
	mov rsi, r15
	call create_menu_page
	test eax, eax
	je .L7dedc
	movsxd rcx, dword ptr [rip + mod_menu_int_376010]
	lea edx, [rcx + 1]
	mov dword ptr [rip + mod_menu_int_376010], edx
	lea rcx, [rcx + 2*rcx]
	lea rdx, [rip + mod_menu_data_376020]
	mov qword ptr [rdx + 8*rcx], r14
	mov qword ptr [rdx + 8*rcx + 8], r13
	mov dword ptr [rdx + 8*rcx + 16], eax
	mov ebx, eax
	jmp .L7deeb
.L7ded9:
	xor r13d, r13d
.L7dedc:
	mov rdi, r13
	call free
	jmp .L7deeb
.L7dee6:
	mov ebx, dword ptr [r15 + r13 + 16]
.L7deeb:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_or_create_menu_page, . - find_or_create_menu_page
.endif

// Allocates a new menu page with an id.
.ifndef FROM_C_create_menu_page
	.section .text.create_menu_page,"ax",@progbits
	.globl create_menu_page
	.type create_menu_page,@function
create_menu_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rsi
	mov esi, 128
	mov rdi, r14
	call measure_text_length_limited
	dec rax
	xor ebx, ebx
	cmp rax, 127
	ja .L7df88
	cmp dword ptr [rip + mod_menu_int_377820], 1024
	je .L7df88
	mov edi, 32
	call malloc
	test rax, rax
	je .L7df88
	mov r15, rax
	mov ebx, dword ptr [rip + mod_menu_int_1ec128]
	lea eax, [rbx + 1]
	mov dword ptr [rip + mod_menu_int_1ec128], eax
	mov rdi, r14
	call duplicate_text
	mov dword ptr [r15], ebx
	xor ecx, ecx
	mov qword ptr [r15 + 4], rcx
	mov qword ptr [r15 + 16], rax
	mov qword ptr [r15 + 24], rcx
	movsxd rax, dword ptr [rip + mod_menu_int_377820]
	lea ecx, [rax + 1]
	mov dword ptr [rip + mod_menu_int_377820], ecx
	lea rcx, [rip + mod_menu_data_377830]
	mov qword ptr [rcx + 8*rax], r15
	inc dword ptr [rip + mod_menu_int_1ec12c]
.L7df88:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size create_menu_page, . - create_menu_page
.endif

// Calls a mod's menu callback on its thread block.
.ifndef FROM_C_run_menu_click_callback
	.section .text.run_menu_click_callback,"ax",@progbits
	.globl run_menu_click_callback
	.type run_menu_click_callback,@function
run_menu_click_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 216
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
	mov rbx, qword ptr [r9]
	mov r14, qword ptr [r9 + 8]
	mov rdi, rbx
	call find_current_caller_mod
	lea r15, [rbp - 212]
	mov rdi, r15
	mov esi, eax
	mov edx, 5
	call enter_mod_context
	mov rcx, r14
	call rbx
	mov rdi, r15
	call leave_mod_context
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
	add rsp, 216
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size run_menu_click_callback, . - run_menu_click_callback
.endif

// Validates an item description and appends it to a page.
.ifndef FROM_C_add_item_to_menu_page
	.section .text.add_item_to_menu_page,"ax",@progbits
	.globl add_item_to_menu_page
	.type add_item_to_menu_page,@function
add_item_to_menu_page:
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
	je .L7e0ac
	mov r14, rsi
	cmp dword ptr [rsi], 64
	jb .L7e0ac
	mov r12d, edi
	mov rdi, qword ptr [r14 + 8]
	mov esi, 256
	call measure_text_length_limited
	dec rax
	cmp rax, 255
	ja .L7e0ac
	mov eax, dword ptr [r14 + 4]
	cmp eax, 5
	jbe .L7e0bd
.L7e0ac:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L7e0bd:
	cmp eax, 2
	jne .L7e0df
	mov rdi, qword ptr [r14 + 16]
	mov esi, 4096
	call measure_text_length_limited
	dec rax
	cmp rax, 4095
	ja .L7e0ac
	mov eax, dword ptr [r14 + 4]
.L7e0df:
	cmp eax, 3
	jne .L7e0f5
	mov ecx, dword ptr [r14 + 28]
	cmp ecx, dword ptr [r14 + 32]
	jg .L7e0ac
	cmp dword ptr [r14 + 36], 0
	jle .L7e0ac
.L7e0f5:
	mov ecx, dword ptr [rip + mod_menu_int_377820]
	test ecx, ecx
	jle .L7e0ac
	shl rcx, 3
	xor esi, esi
	lea rdx, [rip + mod_menu_data_377830]
.L7e10c:
	mov r15, qword ptr [rsi + rdx]
	cmp dword ptr [r15], r12d
	je .L7e120
	add rsi, 8
	cmp rcx, rsi
	jne .L7e10c
	jmp .L7e0ac
.L7e120:
	cmp dword ptr [r15 + 4], 1999
	jg .L7e0ac
	cmp eax, 4
	jne .L7e14b
	mov eax, dword ptr [r14 + 40]
	xor esi, esi
.L7e135:
	mov rdi, qword ptr [rsi + rdx]
	cmp dword ptr [rdi], eax
	je .L7e14b
	add rsi, 8
	cmp rcx, rsi
	jne .L7e135
	jmp .L7e0ac
.L7e14b:
	mov rdi, r15
	call grow_menu_item_array
	test al, al
	je .L7e0ac
	mov r12, qword ptr [r15 + 24]
	movsxd r13, dword ptr [r15 + 4]
	shl r13, 6
	lea rbx, [r12 + r13]
	movups xmm0, xmmword ptr [r14]
	movups xmm1, xmmword ptr [r14 + 16]
	movups xmm2, xmmword ptr [r14 + 32]
	movups xmm3, xmmword ptr [r14 + 48]
	movups xmmword ptr [r12 + r13], xmm0
	movups xmmword ptr [r12 + r13 + 48], xmm3
	movups xmmword ptr [r12 + r13 + 32], xmm2
	movups xmmword ptr [r12 + r13 + 16], xmm1
	mov dword ptr [r12 + r13], 64
	mov rdi, qword ptr [r14 + 8]
	call duplicate_text
	mov qword ptr [r12 + r13 + 8], rax
	mov rax, qword ptr [r14 + 16]
	test rax, rax
	lea rdi, [rip + data_15b0c2]
	cmovne rdi, rax
	call duplicate_text
	mov qword ptr [r12 + r13 + 16], rax
	mov esi, dword ptr [r14 + 24]
	mov rdi, rbx
	call clamp_menu_item_value
	mov dword ptr [r12 + r13 + 24], eax
	inc dword ptr [rip + mod_menu_int_1ec12c]
	mov ebx, dword ptr [r15 + 4]
	lea eax, [rbx + 1]
	mov dword ptr [r15 + 4], eax
	jmp .L7e0ac
	.size add_item_to_menu_page, . - add_item_to_menu_page
.endif

// Doubles the room for items.
.ifndef FROM_C_grow_menu_item_array
	.section .text.grow_menu_item_array,"ax",@progbits
	.globl grow_menu_item_array
	.type grow_menu_item_array,@function
grow_menu_item_array:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, dword ptr [rdi + 8]
	mov bl, 1
	cmp dword ptr [rdi + 4], eax
	jl .L7e25c
	mov r14, rdi
	lea ecx, [rax + rax]
	test eax, eax
	mov r13d, 16
	cmovne r13d, ecx
	movsxd rdi, r13d
	shl rdi, 6
	call malloc
	test rax, rax
	je .L7e25a
	mov r15, rax
	movsxd rdx, dword ptr [r14 + 4]
	mov r12, qword ptr [r14 + 24]
	test rdx, rdx
	je .L7e248
	shl rdx, 6
	mov rdi, r15
	mov rsi, r12
	call memcpy_import
.L7e248:
	mov rdi, r12
	call free
	mov qword ptr [r14 + 24], r15
	mov dword ptr [r14 + 8], r13d
	jmp .L7e25c
.L7e25a:
	xor ebx, ebx
.L7e25c:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size grow_menu_item_array, . - grow_menu_item_array
.endif

// Limits a value according to the item's kind.
.ifndef FROM_C_clamp_menu_item_value
	.section .text.clamp_menu_item_value,"ax",@progbits
	.globl clamp_menu_item_value
	.type clamp_menu_item_value,@function
clamp_menu_item_value:
	mov ecx, dword ptr [rdi + 4]
	cmp ecx, 3
	.byte 0x74,0x5f
	cmp ecx, 2
	je .L7e289
	xor eax, eax
	cmp ecx, 1
	.byte 0x75,0x63
	xor eax, eax
	test esi, esi
	setne al
	ret
.L7e289:
	mov rdx, qword ptr [rdi + 16]
	xor ecx, ecx
	mov eax, 0
	test rdx, rdx
	.byte 0x74,0x30
	.size clamp_menu_item_value, . - clamp_menu_item_value
.endif

// Limits a choice number to the number of text lines.
.ifndef FROM_C_clamp_choice_to_lines
	.section .text.clamp_choice_to_lines,"ax",@progbits
	.globl clamp_choice_to_lines
	.type clamp_choice_to_lines,@function
clamp_choice_to_lines:
	push rbp
	mov rbp, rsp
	mov dil, byte ptr [rdx]
	mov eax, 0
	test dil, dil
	je .L7e2c8
	inc rdx
	xor eax, eax
.L7e2af:
	xor r8d, r8d
	cmp dil, 10
	sete r8b
	add eax, r8d
	mov dil, byte ptr [rdx]
	inc rdx
	test dil, dil
	jne .L7e2af
.L7e2c8:
	pop rbp
	.globl inside_7e2c9
inside_7e2c9:
	cmp eax, esi
	cmovge eax, esi
	test esi, esi
	cmovs eax, ecx
	ret
	.globl inside_7e2d4
inside_7e2d4:
	mov eax, dword ptr [rdi + 32]
	cmp eax, esi
	cmovge eax, esi
	mov ecx, dword ptr [rdi + 28]
	cmp ecx, esi
	cmovg eax, ecx
	.globl inside_7e2e4
inside_7e2e4:
	ret
	.size clamp_choice_to_lines, . - clamp_choice_to_lines
.endif

// Calls a mod's menu callback with a value.
.ifndef FROM_C_run_menu_change_callback
	.section .text.run_menu_change_callback,"ax",@progbits
	.globl run_menu_change_callback
	.type run_menu_change_callback,@function
run_menu_change_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 208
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
	mov ebx, r8d
	mov r14, qword ptr [r9]
	mov r15, qword ptr [r9 + 8]
	mov rdi, r14
	call find_current_caller_mod
	lea r12, [rbp - 212]
	mov rdi, r12
	mov esi, eax
	mov edx, 5
	call enter_mod_context
	mov rcx, r15
	mov edx, ebx
	call r14
	mov rdi, r12
	call leave_mod_context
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
	add rsp, 208
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size run_menu_change_callback, . - run_menu_change_callback
.endif

// Stores a new item value and marks the menu changed.
.ifndef FROM_C_set_menu_item_value
	.section .text.set_menu_item_value,"ax",@progbits
	.globl set_menu_item_value
	.type set_menu_item_value,@function
set_menu_item_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, edx
	call find_menu_item_start
	mov rbx, rax
	test rax, rax
	je .L7e3f1
	mov rdi, rbx
	mov esi, r14d
	call clamp_menu_item_value
	cmp dword ptr [rbx + 24], eax
	je .L7e3f1
	mov dword ptr [rbx + 24], eax
	inc dword ptr [rip + mod_menu_int_1ec12c]
.L7e3f1:
	xor eax, eax
	test rbx, rbx
	setne al
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_menu_item_value, . - set_menu_item_value
.endif

// Returns when there are no pages, else finds the item.
.ifndef FROM_C_find_menu_item_start
	.section .text.find_menu_item_start,"ax",@progbits
	.globl find_menu_item_start
	.type find_menu_item_start,@function
find_menu_item_start:
	mov ecx, dword ptr [rip + mod_menu_int_377820]
	test ecx, ecx
	.byte 0x7e,0x27
	.size find_menu_item_start, . - find_menu_item_start
.endif

// Returns the item with a page id and number.
.ifndef FROM_C_find_menu_item
	.section .text.find_menu_item,"ax",@progbits
	.globl find_menu_item
	.type find_menu_item,@function
find_menu_item:
	push rbp
	mov rbp, rsp
	shl rcx, 3
	xor eax, eax
	lea r8, [rip + mod_menu_data_377830]
	xor r9d, r9d
.L7e41c:
	mov rdx, qword ptr [r9 + r8]
	cmp dword ptr [rdx], edi
	je .L7e432
	add r9, 8
	cmp rcx, r9
	jne .L7e41c
	jmp .L7e449
	.globl inside_7e42f
inside_7e42f:
	xor eax, eax
	ret
.L7e432:
	test esi, esi
	js .L7e447
	cmp dword ptr [rdx + 4], esi
	jle .L7e447
	mov eax, esi
	shl rax, 6
	add rax, qword ptr [rdx + 24]
	jmp .L7e449
.L7e447:
	xor eax, eax
.L7e449:
	pop rbp
	ret
	.size find_menu_item, . - find_menu_item
.endif

// Returns when there are no pages, else selects one.
.ifndef FROM_C_select_menu_page_start
	.section .text.select_menu_page_start,"ax",@progbits
	.globl select_menu_page_start
	.type select_menu_page_start,@function
select_menu_page_start:
	mov eax, dword ptr [rip + mod_menu_int_377820]
	test eax, eax
	.byte 0x7e,0x26
	.size select_menu_page_start, . - select_menu_page_start
.endif

// Remembers an existing page as the requested one.
.ifndef FROM_C_request_menu_page
	.section .text.request_menu_page,"ax",@progbits
	.globl request_menu_page
	.type request_menu_page,@function
request_menu_page:
	push rbp
	mov rbp, rsp
	shl rax, 3
	xor ecx, ecx
	lea rdx, [rip + mod_menu_data_377830]
.L7e466:
	mov rsi, qword ptr [rcx + rdx]
	cmp dword ptr [rsi], edi
	je .L7e47e
	add rcx, 8
	cmp rax, rcx
	jne .L7e466
	xor eax, eax
	jmp .L7e489
	.globl inside_7e47b
inside_7e47b:
	xor eax, eax
	ret
.L7e47e:
	mov dword ptr [rip + mod_menu_int_379830], edi
	mov eax, 1
.L7e489:
	pop rbp
	ret
	.size request_menu_page, . - request_menu_page
.endif

// Returns the change counter of the menus.
.ifndef FROM_C_get_menu_change_counter
	.section .text.get_menu_change_counter,"ax",@progbits
	.globl get_menu_change_counter
	.type get_menu_change_counter,@function
get_menu_change_counter:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + mod_menu_int_1ec12c]
	pop rbp
	ret
	.size get_menu_change_counter, . - get_menu_change_counter
.endif

// Checks the arguments before listing page ids.
.ifndef FROM_C_list_menu_pages_start
	.section .text.list_menu_pages_start,"ax",@progbits
	.globl list_menu_pages_start
	.type list_menu_pages_start,@function
list_menu_pages_start:
	mov eax, dword ptr [rip + mod_menu_int_377820]
	test rdi, rdi
	.byte 0x74,0x37
	test esi, esi
	.byte 0x7e,0x33
	test eax, eax
	.byte 0x7e,0x2f
	.size list_menu_pages_start, . - list_menu_pages_start
.endif

// Copies the ids of the menu pages.
.ifndef FROM_C_list_menu_page_ids
	.section .text.list_menu_page_ids,"ax",@progbits
	.globl list_menu_page_ids
	.type list_menu_page_ids,@function
list_menu_page_ids:
	push rbp
	mov rbp, rsp
	mov ecx, eax
	mov edx, esi
	cmp rdx, rcx
	cmovl rcx, rdx
	lea rdx, [rip + mod_menu_data_377830]
	xor esi, esi
.L7e4c2:
	mov r8, qword ptr [rdx]
	mov r8d, dword ptr [r8]
	mov dword ptr [rdi + 4*rsi], r8d
	inc rsi
	add rdx, 8
	cmp rsi, rcx
	jb .L7e4c2
	pop rbp
	.globl inside_7e4d9
inside_7e4d9:
	ret
	.size list_menu_page_ids, . - list_menu_page_ids
.endif

// Returns when there are no pages, else gets the title.
.ifndef FROM_C_get_page_title_start
	.section .text.get_page_title_start,"ax",@progbits
	.globl get_page_title_start
	.type get_page_title_start,@function
get_page_title_start:
	mov ecx, dword ptr [rip + mod_menu_int_377820]
	mov eax, 4294967295
	test ecx, ecx
	.byte 0x7e,0x39
	.size get_page_title_start, . - get_page_title_start
.endif

// Copies a page's title and returns its item count.
.ifndef FROM_C_get_menu_page_title
	.section .text.get_menu_page_title,"ax",@progbits
	.globl get_menu_page_title
	.type get_menu_page_title,@function
get_menu_page_title:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	shl rcx, 3
	xor r8d, r8d
	lea r9, [rip + mod_menu_data_377830]
.L7e4fd:
	mov rbx, qword ptr [r8 + r9]
	cmp dword ptr [rbx], edi
	je .L7e510
	add r8, 8
	cmp rcx, r8
	jne .L7e4fd
	jmp .L7e51c
.L7e510:
	mov rdi, qword ptr [rbx + 16]
	call copy_text_to_buffer
	mov eax, dword ptr [rbx + 4]
.L7e51c:
	add rsp, 8
	pop rbx
	pop rbp
	.globl inside_7e522
inside_7e522:
	ret
	.size get_menu_page_title, . - get_menu_page_title
.endif

// Copies an item's record and texts.
.ifndef FROM_C_get_menu_item_info
	.section .text.get_menu_item_info,"ax",@progbits
	.globl get_menu_item_info
	.type get_menu_item_info,@function
get_menu_item_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, r9
	mov r14d, r8d
	mov r12, rcx
	mov r13, rdx
	call find_menu_item_start
	mov r15, rax
	mov eax, 4294967295
	test r13, r13
	je .L7e5a7
	test r15, r15
	je .L7e5a7
	cmp dword ptr [r13], 64
	jb .L7e5a7
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 16]
	movups xmm2, xmmword ptr [r15 + 32]
	movups xmmword ptr [r13 + 16], xmm1
	movups xmmword ptr [r13], xmm0
	movups xmmword ptr [r13 + 32], xmm2
	xorps xmm0, xmm0
	movups xmmword ptr [r13 + 8], xmm0
	movups xmmword ptr [r13 + 48], xmm0
	mov rdi, qword ptr [r15 + 8]
	mov rsi, r12
	mov edx, r14d
	call copy_text_to_buffer
	mov rdi, qword ptr [r15 + 16]
	mov rsi, rbx
	mov edx, dword ptr [rbp + 16]
	call copy_text_to_buffer
	mov eax, dword ptr [r15 + 4]
.L7e5a7:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_menu_item_info, . - get_menu_item_info
.endif

// Sets a value chosen by the user and calls the callback.
.ifndef FROM_C_change_menu_item_value
	.section .text.change_menu_item_value,"ax",@progbits
	.globl change_menu_item_value
	.type change_menu_item_value,@function
change_menu_item_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14d, edx
	mov ebx, esi
	mov r15d, edi
	call find_menu_item_start
	mov r12, rax
	xor eax, eax
	test r12, r12
	je .L7e64f
	mov ecx, dword ptr [r12 + 4]
	lea edx, [rcx - 4]
	cmp edx, 2
	jb .L7e64f
	test ecx, ecx
	je .L7e60f
	mov rdi, r12
	mov esi, r14d
	call clamp_menu_item_value
	mov r14d, eax
	cmp dword ptr [r12 + 24], eax
	je .L7e60f
	mov dword ptr [r12 + 24], r14d
	inc dword ptr [rip + mod_menu_int_1ec12c]
.L7e60f:
	mov r13, qword ptr [r12 + 48]
	mov rdi, r13
	call find_current_caller_mod
	lea rdi, [rbp - 44]
	mov esi, eax
	mov edx, 5
	call enter_mod_context
	test r13, r13
	je .L7e641
	mov r9, qword ptr [r12 + 56]
	mov ecx, r15d
	mov edx, ebx
	mov r8d, r14d
	call r13
.L7e641:
	lea rdi, [rbp - 44]
	call leave_mod_context
	mov eax, 1
.L7e64f:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size change_menu_item_value, . - change_menu_item_value
.endif

// Clears the request and returns the page if it still exists.
.ifndef FROM_C_take_requested_menu_page
	.section .text.take_requested_menu_page,"ax",@progbits
	.globl take_requested_menu_page
	.type take_requested_menu_page,@function
take_requested_menu_page:
	mov eax, dword ptr [rip + mod_menu_int_379830]
	mov dword ptr [rip + mod_menu_int_379830], 0
	mov ecx, dword ptr [rip + mod_menu_int_377820]
	test ecx, ecx
	.byte 0x7e,0x26
	.size take_requested_menu_page, . - take_requested_menu_page
.endif

// Returns the page id if a page has it.
.ifndef FROM_C_check_requested_page_exists
	.section .text.check_requested_page_exists,"ax",@progbits
	.globl check_requested_page_exists
	.type check_requested_page_exists,@function
check_requested_page_exists:
	push rbp
	mov rbp, rsp
	shl rcx, 3
	xor edx, edx
	lea rsi, [rip + mod_menu_data_377830]
.L7e689:
	mov rdi, qword ptr [rdx + rsi]
	cmp dword ptr [rdi], eax
	je .L7e69c
	add rdx, 8
	cmp rcx, rdx
	jne .L7e689
	xor eax, eax
.L7e69c:
	pop rbp
	ret
	.globl inside_7e69e
inside_7e69e:
	xor eax, eax
	ret
	cmp byte ptr [rip + byte_379ad0], 1
	jne inside_7e93c
	.size check_requested_page_exists, . - check_requested_page_exists
.endif

// Takes a free slot among four and adds a mod row to the pause menu.
.ifndef FROM_C_add_pause_menu_row
	.section .text.add_pause_menu_row,"ax",@progbits
	.globl add_pause_menu_row
	.type add_pause_menu_row,@function
add_pause_menu_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rcx
	mov r15, rdx
	mov r12, rsi
	mov rbx, rdi
	xor r13d, r13d
	call are_web_page_hooks_available
	test al, al
	je .L8519a
	mov r8, r14
	lea r14, [rip + mod_menu_data_384fd0]
	xor edi, edi
.L85151:
	cmp dword ptr [r14], 0
	je .L85182
	inc rdi
	add r14, 816
	cmp rdi, 4
	jne .L85151
	lea rdi, [rip + aPauseMenuNoRoo]
	xor r13d, r13d
	mov rsi, rbx
	mov edx, 4
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L8519a
.L85182:
	mov rsi, rbx
	mov rdx, r12
	mov rcx, r15
	call fill_pause_menu_row
	xor r13d, r13d
	test al, al
	je .L8519a
	mov r13d, dword ptr [r14]
.L8519a:
	mov eax, r13d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_pause_menu_row, . - add_pause_menu_row
.endif

// Writes a new pause menu row's text and callback and starts the update script.
.ifndef FROM_C_fill_pause_menu_row
	.section .text.fill_pause_menu_row,"ax",@progbits
	.globl fill_pause_menu_row
	.type fill_pause_menu_row,@function
fill_pause_menu_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, r8
	mov qword ptr [rbp - 48], rcx
	mov r15, rdx
	mov rbx, rsi
	movsxd r12, edi
	lea rax, [rip + mod_menu_pointer_1ec4c0]
	mov rdi, qword ptr [rax + 8*r12]
	call hash_name_lowercase
	mov edi, eax
	mov rsi, rbx
	mov edx, 1
	call request_game_texture
	mov r14d, eax
	test al, al
	je .L852c2
	mov rdx, r13
	mov r13, r15
	imul r15, r12, 816
	lea rsi, [rip + mod_menu_data_384fd0]
	mov eax, dword ptr [rip + mod_menu_int_1ec5e8]
	lea ecx, [rax + 1]
	mov dword ptr [rip + mod_menu_int_1ec5e8], ecx
	lea r12, [r15 + rsi + 32]
	mov dword ptr [r12 - 32], eax
	mov qword ptr [r12 - 28], 0
	mov dword ptr [r12 - 20], 0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r12 - 16], rax
	mov qword ptr [r12 - 8], rdx
	mov edx, 784
	mov rdi, r12
	xor esi, esi
	call memset
	mov edx, 255
	mov rdi, r12
	mov rsi, rbx
	call strncpy
	lea rax, [rip + mod_menu_data_384fd0]
	lea r12, [r15 + rax]
	add r12, 288
	test r13, r13
	lea rsi, [rip + data_15b0c2]
	cmovne rsi, r13
	mov edx, 511
	mov rdi, r12
	call strncpy
	mov dword ptr [r12 + 512], 1
	lea r15, [rip + aPauseMenuANewR]
	cmp byte ptr [rip + mod_menu_byte_385fc4], 0
	jne .L852c9
	lea rdi, [rip + run_pause_menu_script]
	mov esi, 1
	call forward_two_argument_call
	mov byte ptr [rip + mod_menu_byte_385fc4], al
	jmp .L852c9
.L852c2:
	lea r15, [rip + aPauseMenuNoRoo_0]
.L852c9:
	mov rdi, r15
	mov rsi, rbx
	xor eax, eax
	call write_log_line_cc1cc
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_pause_menu_row, . - fill_pause_menu_row
.endif

// Removes a pause menu row by id and frees its text.
.ifndef FROM_C_remove_pause_menu_row
	.section .text.remove_pause_menu_row,"ax",@progbits
	.globl remove_pause_menu_row
	.type remove_pause_menu_row,@function
remove_pause_menu_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea r15, [rip + mod_menu_pointer_1ec4c0]
	xor ebx, ebx
	lea r14, [rip + mod_menu_data_384fd0]
.L85302:
	test edi, edi
	je .L8530c
	cmp dword ptr [rbx + r14], edi
	je .L85324
.L8530c:
	add rbx, 816
	add r15, 8
	cmp rbx, 4080
	jne .L85302
	xor eax, eax
	jmp .L85353
.L85324:
	mov dword ptr [rbx + r14 + 800], 0
	mov edi, dword ptr [rbx + r14 + 8]
	call has_choice_list
	mov rdi, qword ptr [r15]
	call hash_name_lowercase
	mov edi, eax
	call release_game_texture
	mov dword ptr [rbx + r14], 0
	mov al, 1
.L85353:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_pause_menu_row, . - remove_pause_menu_row
.endif

// Returns whether any pause menu row slot is used.
.ifndef FROM_C_has_pause_menu_rows
	.section .text.has_pause_menu_rows,"ax",@progbits
	.globl has_pause_menu_rows
	.type has_pause_menu_rows,@function
has_pause_menu_rows:
	push rbp
	mov rbp, rsp
	mov ecx, 800
	lea rax, [rip + mod_menu_data_384fd0]
.L8536e:
	mov edx, dword ptr [rcx + rax]
	test edx, edx
	jne .L85388
	lea rsi, [rcx + 816]
	cmp rcx, 4064
	mov rcx, rsi
	jne .L8536e
.L85388:
	test edx, edx
	setne al
	pop rbp
	ret
	.size has_pause_menu_rows, . - has_pause_menu_rows
.endif

// Patches the pause menu layout data so that mod rows appear.
.ifndef FROM_C_add_mod_rows_to_layout
	.section .text.add_mod_rows_to_layout,"ax",@progbits
	.globl add_mod_rows_to_layout
	.type add_mod_rows_to_layout,@function
add_mod_rows_to_layout:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r14d, esi
	mov r12, rdi
	mov r13d, esi
	mov ecx, 800
	lea rbx, [rip + mod_menu_data_384fd0]
.L853b8:
	mov eax, dword ptr [rcx + rbx]
	test eax, eax
	jne .L853d2
	lea rsi, [rcx + 816]
	cmp rcx, 4064
	mov rcx, rsi
	jne .L853b8
.L853d2:
	xor r15d, r15d
	cmp r14d, 26
	jb .L853ec
	test eax, eax
	je .L853ec
	cmp dword ptr [r12], 809910866
	je .L85401
.L853e9:
	xor r15d, r15d
.L853ec:
	mov rax, r15
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L85401:
	mov qword ptr [rbp - 56], rdx
	mov rdi, r12
	mov esi, 80
	mov rdx, r13
	call snprintf
	test rax, rax
	je .L853e9
	add r13, r12
	xor r15d, r15d
.L85420:
	mov rcx, r13
	sub rcx, rax
	cmp rcx, 26
	jb .L85450
	movdqu xmm0, xmmword ptr [rax]
	pxor xmm0, xmmword ptr [rip + mod_menu_block_16b270]
	movdqu xmm1, xmmword ptr [rax + 10]
	pxor xmm1, xmmword ptr [rip + mod_menu_block_16bae0]
	por xmm1, xmm0
	ptest xmm1, xmm1
	je .L85470
.L85450:
	inc rax
	mov rdx, r13
	sub rdx, rax
	mov rdi, rax
	mov esi, 80
	call snprintf
	test rax, rax
	jne .L85420
	jmp .L853ec
.L85470:
	xor eax, eax
	lea rcx, [rip + mod_menu_data_3852f4]
	lea rdx, [rip + mod_menu_pointer_1ec4f0]
	lea rsi, [rip + mod_menu_pointer_1ec4c0]
	xor r13d, r13d
.L8548a:
	mov edi, dword ptr [rcx - 4]
	test edi, edi
	je .L854dd
	mov rdi, qword ptr [rax + rdx]
	mov r8, qword ptr [rax + rsi]
	mov r9d, dword ptr [rcx]
	movsxd r10, r13d
	lea r11d, [r13 + 1]
	test r9d, r9d
	lea r9, [r10 + 2*r10]
	mov qword ptr [rbp + 8*r9 - 176], rdi
	mov qword ptr [rbp + 8*r9 - 168], r8
	setne byte ptr [rbp + 8*r9 - 160]
	mov edi, dword ptr [rbp - 48]
	mov r8d, dword ptr [rbp - 45]
	mov dword ptr [rbp + 8*r9 - 159], edi
	mov dword ptr [rbp + 8*r9 - 156], r8d
	mov r13d, r11d
.L854dd:
	add rax, 8
	add rcx, 816
	cmp rax, 40
	jne .L8548a
	mov edi, r13d
	shl edi, 14
	add edi, r14d
	call malloc
	mov r15, rax
	lea rax, [rip + aNoMemory]
	mov qword ptr [rbp - 48], rax
	test r15, r15
	je .L8552d
	lea rdx, [rbp - 176]
	lea r9, [rbp - 48]
	mov rdi, r12
	mov esi, r14d
	mov ecx, r13d
	mov r8, r15
	call add_menu_rows_to_layout
	jmp .L8552f
.L8552d:
	xor eax, eax
.L8552f:
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rcx], eax
	mov eax, 1
	lock
	xadd dword ptr [rip + mod_menu_int_385fc0], eax
	cmp eax, 5
	ja .L85579
	mov ecx, dword ptr [rcx]
	test ecx, ecx
	je .L85563
	lea rdi, [rip + aPauseMenuDRows]
	mov esi, r13d
	mov edx, r14d
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L85575
.L85563:
	mov rsi, qword ptr [rbp - 48]
	lea rdi, [rip + aPauseMenuItsLa]
	xor eax, eax
	call write_log_line_cc1cc
.L85575:
	mov rcx, qword ptr [rbp - 56]
.L85579:
	cmp dword ptr [rcx], 0
	je .L855a1
	xor eax, eax
.L85580:
	mov ecx, dword ptr [rax + rbx + 800]
	mov dword ptr [rax + rbx + 808], ecx
	add rax, 816
	cmp rax, 4080
	jne .L85580
	jmp .L853ec
.L855a1:
	mov rdi, r15
	call free
	jmp .L853e9
	.size add_mod_rows_to_layout, . - add_mod_rows_to_layout
.endif

// Passes on a menu event unless it is one particular pair of values.
.ifndef FROM_C_filter_pause_menu_event
	.section .text.filter_pause_menu_event,"ax",@progbits
	.globl filter_pause_menu_event
	.type filter_pause_menu_event,@function
filter_pause_menu_event:
	xor eax, eax
	cmp edi, 29649618
	.byte 0x75,0x61
	cmp esi, 3091306636
	.byte 0x75,0x59
	.size filter_pause_menu_event, . - filter_pause_menu_event
.endif

// Flags the mod row whose game item matches the pressed one.
.ifndef FROM_C_mark_pause_row_pressed
	.section .text.mark_pause_row_pressed,"ax",@progbits
	.globl mark_pause_row_pressed
	.type mark_pause_row_pressed,@function
mark_pause_row_pressed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edx
	lea r14, [rip + mod_menu_data_3852f0]
	xor r15d, r15d
	lea r12, [rip + mod_menu_pointer_1ec4f0]
.L855de:
	mov eax, dword ptr [r14]
	test eax, eax
	je .L855f2
	mov rdi, qword ptr [r15 + r12]
	call hash_name_lowercase
	cmp eax, ebx
	je .L85607
.L855f2:
	add r14, 816
	add r15, 8
	cmp r15, 40
	jne .L855de
	xor eax, eax
	jmp .L85611
.L85607:
	mov dword ptr [r14 + 12], 1
	mov al, 1
.L85611:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	.globl inside_85619
inside_85619:
	ret
	.size mark_pause_row_pressed, . - mark_pause_row_pressed
.endif

// Returns whether the pauseRow feature can be used.
.ifndef FROM_C_is_pause_row_available
	.section .text.is_pause_row_available,"ax",@progbits
	.globl is_pause_row_available
	.type is_pause_row_available,@function
is_pause_row_available:
	push rbp
	mov rbp, rsp
	lea rsi, [rip + aPauserow]
	mov edx, 8
	call strncmp
	test eax, eax
	je .L85637
	mov al, 1
	pop rbp
	ret
.L85637:
	pop rbp
	jmp are_web_page_hooks_available
	.size is_pause_row_available, . - is_pause_row_available
.endif

// Adds the Mod settings row, refreshes row texts and handles presses.
.ifndef FROM_C_update_pause_menu_rows
	.section .text.update_pause_menu_rows,"ax",@progbits
	.globl update_pause_menu_rows
	.type update_pause_menu_rows,@function
update_pause_menu_rows:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	call update_game_textures
	call check_any_settings_entries
	cmp dword ptr [rip + mod_menu_int_385c90], 0
	sete cl
	cmp al, cl
	jne .L85693
	call check_any_settings_entries
	test al, al
	je .L85688
	lea rsi, [rip + aModSettings]
	lea rcx, [rip + open_mod_menu_85b91]
	mov edi, 4
	xor edx, edx
	xor r8d, r8d
	call fill_pause_menu_row
	jmp .L85693
.L85688:
	mov edi, dword ptr [rip + mod_menu_int_385c90]
	call remove_pause_menu_row
.L85693:
	xor r14d, r14d
	lea r15, [rip + mod_menu_data_384fd0]
	lea r12, [rip + text_1583d9]
.L856a4:
	xor eax, eax
	xchg dword ptr [r14 + r15 + 812], eax
	test eax, eax
	je .L85717
	mov ebx, dword ptr [r14 + r15]
	test ebx, ebx
	je .L85717
	inc dword ptr [r14 + r15 + 4]
	mov rax, qword ptr [r14 + r15 + 16]
	test rax, rax
	je .L856dc
	mov rsi, qword ptr [r14 + r15 + 24]
	mov edi, ebx
	call rax
	test al, al
	jne .L85717
	cmp dword ptr [r14 + r15], ebx
	jne .L85717
.L856dc:
	mov eax, dword ptr [r14 + r15 + 804]
	test eax, eax
	jne .L85717
	lea rbx, [r14 + r15]
	add rbx, 32
	mov edi, dword ptr [rbx - 24]
	call has_choice_list
	lea rsi, [r14 + r15]
	add rsi, 288
	cmp byte ptr [rsi], 0
	cmove rsi, r12
	mov rdi, rbx
	xor edx, edx
	call open_mod_choice_list
	mov dword ptr [rbx - 24], eax
.L85717:
	add r14, 816
	cmp r14, 4080
	jne .L856a4
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp draw_settings_menu_if_open
	.size update_pause_menu_rows, . - update_pause_menu_rows
.endif

// Checks title and text, stores a callback and adds the pause row.
.ifndef FROM_C_add_pause_row_with_callback
	.section .text.add_pause_row_with_callback,"ax",@progbits
	.globl add_pause_row_with_callback
	.type add_pause_row_with_callback,@function
add_pause_row_with_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, rcx
	mov r13, rdx
	mov r14, rsi
	mov r15, rdi
	xor ebx, ebx
	mov esi, 127
	xor edx, edx
	call is_valid_row_text
	test al, al
	je .L85848
	mov esi, 511
	mov rdi, r14
	mov edx, 1
	call is_valid_row_text
	test al, al
	je .L85846
	mov edi, 16
	call malloc
	test rax, rax
	je .L85846
	mov rbx, rax
	mov qword ptr [rax], r13
	mov qword ptr [rax + 8], r12
	lea rdx, [rip + handle_pause_row_callback]
	mov rdi, r15
	mov rsi, r14
	mov rcx, rax
	call add_pause_menu_row
	test eax, eax
	jne .L85852
	jmp .L85848
.L85846:
	xor ebx, ebx
.L85848:
	mov rdi, rbx
	call free
	xor eax, eax
.L85852:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_pause_row_with_callback, . - add_pause_row_with_callback
.endif

// Calls the stored row callback and returns zero.
.ifndef FROM_C_handle_pause_row_callback
	.section .text.handle_pause_row_callback,"ax",@progbits
	.globl handle_pause_row_callback
	.type handle_pause_row_callback,@function
handle_pause_row_callback:
	push rbp
	mov rbp, rsp
	call call_pause_row_callback
	xor eax, eax
	pop rbp
	ret
	.size handle_pause_row_callback, . - handle_pause_row_callback
.endif

// Runs a plugin's row callback on the current script thread.
.ifndef FROM_C_call_pause_row_callback
	.section .text.call_pause_row_callback,"ax",@progbits
	.globl call_pause_row_callback
	.type call_pause_row_callback,@function
call_pause_row_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov r14d, edi
	mov rbx, qword ptr [rsi]
	mov r15, qword ptr [rsi + 8]
	mov rdi, rbx
	call find_current_caller_mod
	lea rdi, [rbp - 28]
	mov esi, eax
	mov edx, 4
	call enter_mod_context
	test rbx, rbx
	je .L8591a
	call get_main_thread_block
	mov rdi, rax
	call switch_thread_block_start
	test al, al
	je .L8591a
	mov ecx, r14d
	mov rdx, r15
	call rbx
.L8591a:
	lea rdi, [rbp - 28]
	call leave_mod_context
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size call_pause_row_callback, . - call_pause_row_callback
.endif

// Removes an existing pause row by id and returns success.
.ifndef FROM_C_remove_pause_row_export
	.section .text.remove_pause_row_export,"ax",@progbits
	.globl remove_pause_row_export
	.type remove_pause_row_export,@function
remove_pause_row_export:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor ebx, ebx
	lea rax, [rip + mod_menu_data_384fd0]
	xor ecx, ecx
.L8593f:
	test edi, edi
	je .L85948
	cmp dword ptr [rcx + rax], edi
	je .L8595a
.L85948:
	add rcx, 816
	cmp rcx, 4080
	jne .L8593f
	jmp .L8595f
.L8595a:
	mov rbx, qword ptr [rcx + rax + 24]
.L8595f:
	call remove_pause_menu_row
	mov ecx, eax
	xor eax, eax
	test cl, cl
	je .L85979
	mov rdi, rbx
	call free
	mov eax, 1
.L85979:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size remove_pause_row_export, . - remove_pause_row_export
.endif

// Returns a pause row's position and state values.
.ifndef FROM_C_get_pause_row_info
	.section .text.get_pause_row_info,"ax",@progbits
	.globl get_pause_row_info
	.type get_pause_row_info,@function
get_pause_row_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	xor r14d, r14d
	lea r15, [rip + mod_menu_data_384fd0]
.L85998:
	test edi, edi
	je .L859a2
	cmp dword ptr [r14 + r15], edi
	je .L859b6
.L859a2:
	add r14, 816
	cmp r14, 4080
	jne .L85998
.L859b2:
	xor eax, eax
	jmp .L859fa
.L859b6:
	test rbx, rbx
	je .L859b2
	mov edi, dword ptr [r14 + r15 + 8]
	call is_choice_list_active
	movzx r12d, al
	call is_pause_menu_hooked
	movzx eax, al
	mov ecx, dword ptr [r14 + r15 + 808]
	xor edx, edx
	test ecx, ecx
	setne dl
	mov ecx, dword ptr [r14 + r15 + 4]
	mov dword ptr [rbx], eax
	mov dword ptr [rbx + 4], edx
	mov dword ptr [rbx + 8], r12d
	mov dword ptr [rbx + 12], ecx
	mov dword ptr [rbx + 16], r12d
	mov eax, 1
.L859fa:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_pause_row_info, . - get_pause_row_info
.endif

// Sets an on or off flag on a pause menu row.
.ifndef FROM_C_set_pause_row_flag
	.section .text.set_pause_row_flag,"ax",@progbits
	.globl set_pause_row_flag
	.type set_pause_row_flag,@function
set_pause_row_flag:
	push rbp
	mov rbp, rsp
	xor eax, eax
	lea rcx, [rip + mod_menu_data_384fd0]
.L85a10:
	test edi, edi
	je .L85a19
	cmp dword ptr [rax + rcx], edi
	je .L85a2b
.L85a19:
	add rax, 816
	cmp rax, 4080
	jne .L85a10
	xor eax, eax
	jmp .L85a3e
.L85a2b:
	xor edx, edx
	test esi, esi
	setne dl
	mov dword ptr [rax + rcx + 804], edx
	mov eax, 1
.L85a3e:
	pop rbp
	ret
	.size set_pause_row_flag, . - set_pause_row_flag
.endif

// Creates a menu with a checked title and returns its id.
.ifndef FROM_C_create_titled_menu
	.section .text.create_titled_menu,"ax",@progbits
	.globl create_titled_menu
	.type create_titled_menu,@function
create_titled_menu:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	xor ebx, ebx
	mov esi, 63
	xor edx, edx
	call is_valid_row_text
	test al, al
	je .L85a8d
	xor ebx, ebx
	xor edi, edi
	mov rsi, r14
	call add_mod_settings_item_kind1
	test eax, eax
	je .L85a8d
	mov r15d, eax
	mov edi, eax
	mov rsi, r14
	call add_mod_settings_item_kind2
	test eax, eax
	je .L85a85
	mov ebx, r15d
	jmp .L85a8d
.L85a85:
	mov edi, r15d
	call remove_mod_settings_entry
.L85a8d:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size create_titled_menu, . - create_titled_menu
.endif

// Unsure: removes a menu entry when the id is above zero.
.ifndef FROM_C_remove_menu_if_valid
	.section .text.remove_menu_if_valid,"ax",@progbits
	.globl remove_menu_if_valid
	.type remove_menu_if_valid,@function
remove_menu_if_valid:
	test edi, edi
	.byte 0x7e,0x0e
	.size remove_menu_if_valid, . - remove_menu_if_valid
.endif

// Unsure: removes a menu entry and returns success as a byte.
.ifndef FROM_C_remove_menu_by_id
	.section .text.remove_menu_by_id,"ax",@progbits
	.globl remove_menu_by_id
	.type remove_menu_by_id,@function
remove_menu_by_id:
	push rbp
	mov rbp, rsp
	call remove_mod_settings_entry
	movzx eax, al
	pop rbp
	ret
	.globl inside_85aac
inside_85aac:
	xor eax, eax
	ret
	.size remove_menu_by_id, . - remove_menu_by_id
.endif

// Adds a menu row that calls a plugin callback.
.ifndef FROM_C_add_menu_row_with_callback
	.section .text.add_menu_row_with_callback,"ax",@progbits
	.globl add_menu_row_with_callback
	.type add_menu_row_with_callback,@function
add_menu_row_with_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	test edi, edi
	jle .L85b3e
	mov r12, rcx
	mov r13, rdx
	mov rbx, rsi
	mov r14d, edi
	mov esi, 63
	mov rdi, rbx
	xor edx, edx
	call is_valid_row_text
	test al, al
	je .L85b3e
	mov edi, 16
	call malloc
	test rax, rax
	je .L85b3e
	mov r15, rax
	mov qword ptr [rax], r13
	mov qword ptr [rax + 8], r12
	xorps xmm0, xmm0
	lea rcx, [rbp - 112]
	movaps xmmword ptr [rcx], xmm0
	movaps xmmword ptr [rcx + 32], xmm0
	movaps xmmword ptr [rcx + 16], xmm0
	mov qword ptr [rcx + 48], 0
	mov byte ptr [rcx], 4
	lea rax, [rip + call_pause_row_callback]
	mov qword ptr [rcx + 56], rax
	mov qword ptr [rcx + 64], r15
	inc r14d
	mov edi, r14d
	mov rsi, rbx
	xor edx, edx
	call add_mod_settings_value_item
	test eax, eax
	jne .L85b4b
	jmp .L85b41
.L85b3e:
	xor r15d, r15d
.L85b41:
	mov rdi, r15
	call free
	xor eax, eax
.L85b4b:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_menu_row_with_callback, . - add_menu_row_with_callback
.endif

// Removes a menu entry only if it exists.
.ifndef FROM_C_remove_existing_menu_entry
	.section .text.remove_existing_menu_entry,"ax",@progbits
	.globl remove_existing_menu_entry
	.type remove_existing_menu_entry,@function
remove_existing_menu_entry:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call find_setting_value_data
	test rax, rax
	je .L85b78
	mov edi, ebx
	call remove_mod_settings_entry
	movzx eax, al
	jmp .L85b7a
.L85b78:
	xor eax, eax
.L85b7a:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size remove_existing_menu_entry, . - remove_existing_menu_entry
.endif

// Opens the mod menu from its pause menu row.
.ifndef FROM_C_open_mod_menu_85b91
	.section .text.open_mod_menu_85b91,"ax",@progbits
	.globl open_mod_menu_85b91
	.type open_mod_menu_85b91,@function
open_mod_menu_85b91:
	push rbp
	mov rbp, rsp
	xor edi, edi
	pop rbp
	jmp select_mod_settings_page
	int3
	lea rax, [rip + make_anim_scene]
	jmp inside_434d7
	lea rax, [rip + release_anim_scene]
	jmp inside_434d7
	.size open_mod_menu_85b91, . - open_mod_menu_85b91
.endif
