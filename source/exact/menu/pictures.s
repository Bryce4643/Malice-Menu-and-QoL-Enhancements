// The exact code of menu/pictures.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Replaces the game's drawing of img:// pictures with the menu's own images.
.ifndef FROM_C_hook_menu_image_draw
	.section .text.hook_menu_image_draw,"ax",@progbits
	.globl hook_menu_image_draw
	.type hook_menu_image_draw,@function
hook_menu_image_draw:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1752
	cmp qword ptr [rip + menu_image_hook_target], 0
	mov r14, rsi
	je .Lae394
	mov rcx, qword ptr [rdx]
	xor esi, esi
	lea r8, [rip + aImg0]
	and rcx, -4
	lea rax, [rcx + 12]
	add rcx, 20
.Lae287:
	cmp rsi, 8
	je .Lae2a0
	mov r9b, byte ptr [rax + rsi]
	cmp r9b, byte ptr [rsi + r8]
	jne .Lae370
	inc rsi
	jmp .Lae287
.Lae2a0:
	xor ebx, ebx
.Lae2a2:
	mov sil, byte ptr [rcx]
	cmp sil, 48
	jl .Lae2d6
	cmp sil, 57
	ja .Lae370
	mov r8, rbx
	shr r8, 32
	jne .Lae370
	imul r8, rbx, 10
	add sil, -48
	inc rcx
	movzx ebx, sil
	add rbx, r8
	jmp .Lae2a2
.Lae2d6:
	test sil, sil
	sete cl
	cmp rbx, 1936745600
	sete r8b
	and r8b, cl
	cmp r8b, 1
	jne .Lae314
	mov r8, qword ptr [rip + pictures_long_2d1758]
	lea rsi, [rip + pictures_long_2eba28]
	lea rdi, [rbp - 48]
	mov edx, 512
	mov ecx, 256
	mov r9d, 13092
	jmp .Lae349
.Lae314:
	test sil, sil
	sete cl
	cmp rbx, 1936745604
	sete r8b
	and r8b, cl
	cmp r8b, 1
	jne .Lae367
	lea rsi, [rip + long_2f3aa0]
	lea rdi, [rbp - 48]
	mov edx, 768
	mov ecx, 1536
.Lae343:
	xor r8d, r8d
	xor r9d, r9d
.Lae349:
	call create_atlas_texture
.Lae34e:
	mov r15, qword ptr [rbp - 48]
.Lae352:
	mov rax, r15
	add rsp, 1752
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lae367:
	test sil, sil
	je .Lae457
.Lae370:
	xor ecx, ecx
	lea rsi, [rip + aImg0583927178]
.Lae379:
	cmp rcx, 18
	je .Lae38e
	mov r8b, byte ptr [rax + rcx]
	cmp r8b, byte ptr [rcx + rsi]
	jne .Lae394
	inc rcx
	jmp .Lae379
.Lae38e:
	cmp byte ptr [rax + 18], 0
	je .Lae3b1
.Lae394:
	mov rax, qword ptr [rip + original_image_draw]
	mov rsi, r14
	add rsp, 1752
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
.Lae3b1:
	mov rbx, qword ptr [rdi + 16]
	mov r12d, dword ptr [GAME_DAFABB0]
	mov r13d, dword ptr [GAME_DAFABB4]
	lea rdi, [rip + aBlurImageDxDMg]
	xor eax, eax
	xor r15d, r15d
	mov esi, r12d
	mov edx, r13d
	mov rcx, rbx
	call write_log_line
	cmp r13d, 8192
	jg .Lae352
	cmp r12d, 8192
	jg .Lae352
	test rbx, rbx
	je .Lae352
	test r12d, r12d
	jle .Lae352
	test r13d, r13d
	jle .Lae352
	vcvtsi2ss xmm0, xmm15, r12d
	mov ecx, dword ptr [r14 + 16]
	mov eax, GAME_CODE_90F0E10
	mov rdi, rbx
	xor esi, esi
	mov edx, 3711040118
	mov r8d, 4194303
	xor r9d, r9d
	vcvtsi2ss xmm1, xmm15, r13d
	vinsertps xmm1, xmm0, xmm1, 16
	vxorps xmm0, xmm0, xmm0
	add rsp, 1752
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
.Lae457:
	lea r15, [rbx - 1936745603]
	cmp r15, 22
	setae cl
	test bl, 1
	sete sil
	or sil, cl
	je .Lae4a1
	cmp rbx, 1936745602
	je .Lae4eb
	cmp rbx, 1936745606
	jne .Lae61d
	lea rsi, [rip + long_2fe588]
	lea rdi, [rbp - 48]
	mov edx, 128
	mov ecx, 128
	jmp .Lae343
.Lae4a1:
	shr r15d
	mov edi, r15d
	call get_picture_slot_buffer
	test rax, rax
	je .Laf1d0
	movabs rcx, 3622666802092853068
	cmp qword ptr [rax], rcx
	jne .Laf1d0
	mov ecx, r15d
	lea rsi, [rip + data_2bf2e0]
	add rax, 112
	lea rdi, [rbp - 48]
	movzx edx, word ptr [rsi + 4*rcx]
	movzx ecx, word ptr [rsi + 4*rcx + 2]
	mov rsi, rax
	jmp .Lae343
.Lae4eb:
	movabs rax, 549755814016
	lea rdx, [rbp - 1776]
	xor r14d, r14d
	mov qword ptr [rdx], rax
	push 1
	pop rdi
	mov eax, GAME_CODE_92E1900
	mov esi, edi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	test rax, rax
	je .Lae6f5
	mov rbx, rax
	mov rax, qword ptr [rax + 56]
	test rax, rax
	je .Lae6e9
	mov r14, qword ptr [rax + 24]
	test r14, r14
	je .Lae6e9
	cmp dword ptr [rax], 128
	jne .Lae6e9
	cmp dword ptr [rax + 4], 128
	mov r15, qword ptr [rax + 8]
	setne cl
	cmp r15, 512
	setb dl
	or dl, cl
	jne .Lae6e9
	mov rcx, r15
	shl rcx, 7
	cmp qword ptr [rax + 16], rcx
	jb .Lae6e9
	mov rdx, qword ptr [rip + pictures_long_2d1770]
	mov rdi, r14
	mov esi, 12288
	mov ecx, 11351
	call decode_compressed_bytes
	test eax, eax
	je .Lae6e9
	mov eax, 65532
	mov ecx, 16383
	lea rdx, [rip + pictures_data_2c0250]
.Lae5ab:
	cmp ecx, -1
	je .Laed33
	mov esi, ecx
	mov r8d, eax
	add eax, -4
	shr esi, 2
	and r8d, 508
	lea rsi, [rsi + 2*rsi]
	movzx edi, word ptr [r14 + rsi]
	movzx esi, byte ptr [r14 + rsi + 2]
	shl esi, 16
	or esi, edi
	mov edi, ecx
	and dil, 3
	movzx edi, dil
	imul edi, edi, 6
	shrx esi, esi, edi
	mov edi, ecx
	dec ecx
	and esi, 63
	shr edi, 7
	lea rsi, [rsi + 2*rsi]
	imul rdi, r15
	movzx r9d, word ptr [rdx + rsi]
	add rdi, r14
	mov word ptr [r8 + rdi], r9w
	mov sil, byte ptr [rdx + rsi + 2]
	mov byte ptr [r8 + rdi + 2], sil
	mov byte ptr [r8 + rdi + 3], -1
	jmp .Lae5ab
.Lae61d:
	lea r13, [rbx - 1938000000]
	cmp r13, 65536
	ja .Lae6fe
	lea rdi, [rbp - 112]
	call get_page_buffer
	and qword ptr [rbp - 48], 0
	mov r14, rax
	cmp r13, 65536
	jne .Lae85f
	lea r15, [rip + pictures_data_243b28]
.Lae656:
	cmp dword ptr [r15 + 4], -1
	je .Lae929
	movzx eax, word ptr [r15 + 2]
	movzx ecx, word ptr [r15]
.Lae66a:
	lea rdx, [rbp - 1776]
	movzx eax, ax
	mov dword ptr [rdx], ecx
	mov dword ptr [rdx + 4], eax
	push 1
	pop rdi
	mov eax, GAME_CODE_92E1900
	mov esi, edi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	test rax, rax
	je .Lae34e
	mov rcx, qword ptr [rax + 56]
	mov rbx, rax
	test rcx, rcx
	je .Lae6de
	mov rax, qword ptr [rcx + 24]
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .Lae6de
	mov edx, dword ptr [rcx]
	movzx eax, word ptr [r15]
	cmp edx, eax
	jne .Lae6de
	movzx eax, word ptr [r15 + 2]
	mov rsi, qword ptr [rcx + 8]
	cmp dword ptr [rcx + 4], eax
	mov qword ptr [rbp - 64], rsi
	setne cl
	shl rdx, 2
	cmp rsi, rdx
	setb dl
	or dl, cl
	je .Laede9
.Lae6de:
	mov rax, qword ptr [rbx]
	mov rdi, rbx
	jmp .Laeba8
.Lae6e9:
	mov rax, qword ptr [rbx]
	mov rdi, rbx
	call qword ptr [rax + 24]
.Lae6f2:
	xor r14d, r14d
.Lae6f5:
	mov qword ptr [rbp - 48], r14
	jmp .Lae34e
.Lae6fe:
	lea r12, [rbx - 1939000000]
	cmp r12, 999999
	ja .Lae8af
	and qword ptr [rbp - 48], 0
	test r12, r12
	je .Lae34e
	mov r13, qword ptr [rip + phone_browser_shared_data]
	test r13, r13
	je .Lae34e
	cmp dword ptr [rip + browser_drawn_page_key], r12d
	jne .Lae34e
	vmovups ymm0, ymmword ptr [r13 + 4096]
	vmovups ymm1, ymmword ptr [r13 + 4128]
	vmovups ymm2, ymmword ptr [r13 + 4140]
	lea rdi, [rbp - 1776]
	vmovups ymmword ptr [rdi + 44], ymm2
	vmovups ymmword ptr [rdi + 32], ymm1
	vmovups ymmword ptr [rdi], ymm0
	mov esi, dword ptr [r13 + 16]
	vzeroupper
	call is_valid_picture_header
	test eax, eax
	je .Lae34e
	movzx ecx, word ptr [rbp - 1748]
	movzx ebx, word ptr [rbp - 1746]
	lea rdx, [rbp - 112]
	mov dword ptr [rdx], ecx
	mov qword ptr [rbp - 56], rcx
	mov dword ptr [rdx + 4], ebx
	push 1
	pop rdi
	mov eax, GAME_CODE_92E1900
	mov esi, edi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	test rax, rax
	je .Lae34e
	mov rdi, rax
	mov rax, qword ptr [rax + 56]
	test rax, rax
	je .Laeba5
	mov r15, qword ptr [rax + 24]
	test r15, r15
	je .Laeba5
	mov rcx, qword ptr [rbp - 56]
	cmp dword ptr [rax], ecx
	jne .Laeba5
	cmp dword ptr [rax + 4], ebx
	jne .Laeba5
	mov rcx, qword ptr [rax + 8]
	mov rax, qword ptr [rbp - 56]
	lea eax, [4*rax]
	mov qword ptr [rbp - 64], rcx
	cmp rcx, rax
	jb .Laeba5
	mov rax, qword ptr [rip + phone_browser_shared_data]
	mov qword ptr [rbp - 104], rdi
	mov r14d, ebx
	xor ebx, ebx
	mov qword ptr [rbp - 96], rax
	add rax, 8192
	mov qword ptr [rbp - 72], rax
	mov eax, dword ptr [rbp - 1744]
	mov dword ptr [rbp - 80], eax
	mov rax, qword ptr [rbp - 56]
	shl eax, 2
	mov qword ptr [rbp - 56], rax
.Lae839:
	sub r14, 1
	jb .Laf0c3
	mov esi, ebx
	add rsi, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 56]
	mov rdi, r15
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xe1,0x17,0xf5,0xff
.else
	.byte 0x67,0xe8,0xbc,0x15,0xf5,0xff
.endif
	add r15, qword ptr [rbp - 64]
	add ebx, dword ptr [rbp - 80]
	jmp .Lae839
.Lae85f:
	test r14, r14
	je .Lae34e
	mov ecx, 4095
	and ecx, dword ptr [rip + browser_page_request_number]
	mov eax, r13d
	shr eax, 4
	cmp eax, ecx
	jne .Lae34e
	cmp dword ptr [rip + is_browser_page_loading], 0
	jne .Lae34e
	and r13d, 15
	cmp r13d, dword ptr [r14 + 40]
	jae .Lae34e
	mov eax, dword ptr [r14 + 44]
	and ebx, 15
	add rax, r14
	lea r15, [rax + 8*rbx]
	jmp .Lae656
.Lae8af:
	lea rcx, [rbx - 1940000000]
	cmp rcx, 999999
	ja .Lae8e1
	movabs rax, 627065227264
	cmp qword ptr [rax], 0
	je .Lae9cf
	mov r13d, 14848
	add r13, qword ptr [rax]
	jmp .Lae9d2
.Lae8e1:
	lea r15, [rbx - 1943000000]
	cmp r15, 127
	ja .Lae95c
	mov rbx, qword ptr [rip + outfit_pack_data]
	mov rax, rbx
	xchg qword ptr [rip + pictures_long_2fe9e0], rax
	cmp rbx, rax
	je .Lae9ae
	xor eax, eax
	lea rcx, [rip + picture_texture_slots]
.Lae911:
	cmp rax, 1024
	je .Lae9ae
	xor edx, edx
	xchg qword ptr [rax + rcx], rdx
	add rax, 8
	jmp .Lae911
.Lae929:
	cmp qword ptr [rip + long_2fe5a0], 0
	je .Lae34e
	cmp word ptr [r15], 128
	jne .Lae34e
	movzx eax, word ptr [r15 + 2]
	mov ecx, 128
	cmp ax, 128
	ja .Lae34e
	jmp .Lae66a
.Lae95c:
	lea rcx, [rbx - 1941000000]
	cmp rcx, 999999
	ja .Laebb0
	mov r15, qword ptr [rip + shared_helper_state]
	test r15, r15
	je .Lae6f2
	mov r12d, ebx
	and r12d, 31
	mov eax, r12d
	mov r14, qword ptr [r15 + 8*rax + 601168]
	test r14, r14
	je .Laf02c
.Lae99b:
	test r14, r14
	je .Lae6f2
.Lae9a4:
	lock
	inc dword ptr [r14 + 8]
	jmp .Lae6f5
.Lae9ae:
	lea r14, [rip + picture_texture_slots]
	mov rax, qword ptr [r14 + 8*r15]
	test rax, rax
	je .Laec37
	lock
	inc dword ptr [rax + 8]
.Lae9c6:
	mov qword ptr [rbp - 48], rax
	jmp .Lae34e
.Lae9cf:
	xor r13d, r13d
.Lae9d2:
	mov rax, qword ptr [rip + picture_loader_shared]
	cmp rbx, 1940500000
	setae r14b
	test rax, rax
	je .Laea0a
	xor eax, eax
	cmp rbx, 1940500000
	mov rdx, qword ptr [rip + picture_loader_shared]
	setae al
	imul rax, rax, 28
	lea r15, [rdx + rax + 4120]
	jmp .Laea0d
.Laea0a:
	xor r15d, r15d
.Laea0d:
	and qword ptr [rbp - 48], 0
	test r13, r13
	je .Lae34e
	movabs rax, 3550895102853793608
	cmp qword ptr [r13], rax
	jne .Lae34e
	test r15, r15
	je .Lae34e
	xor r12d, r12d
	cmp rbx, 1940500000
	lea eax, [rcx - 500000]
	setae r12b
	cmovb eax, ecx
	cmp eax, dword ptr [r13 + 4*r12 + 456]
	jne .Lae34e
	mov edx, dword ptr [r15 + 12]
	xor eax, eax
	cmp rbx, 1940500000
	setb cl
	test edx, edx
	sete sil
	or dl, sil
	test dl, 1
	jne .Laf5b1
	movzx edx, word ptr [r15 + 16]
	test edx, edx
	je .Laf5b1
	movzx esi, word ptr [r15 + 18]
	cmp dx, 2049
	setae dil
	lea r8d, [rsi - 1]
	cmp r8w, 2048
	setae r8b
	or r8b, dil
	jne .Laf5b1
	imul edx, esi
	mov al, cl
	shl eax, 19
	or eax, 327680
	shl edx, 2
	cmp edx, eax
	ja .Laf5b1
	mov eax, dword ptr [r15 + 8]
	mov cl, byte ptr [r13 + r12 + 454]
	cmp cl, byte ptr [r13 + r12 + 450]
	lea rdx, [r13 + 440]
	lea rcx, [r13 + 296]
	cmove rdx, rcx
	cmp eax, dword ptr [rdx + 4*r12]
	jne .Laf5b1
	mov eax, dword ptr [r15 + 12]
	lea rdx, [rbp - 1776]
	mov dword ptr [rbp - 80], eax
	movzx esi, word ptr [r15 + 16]
	movzx eax, word ptr [r15 + 18]
	mov ecx, dword ptr [r15 + 8]
	mov dword ptr [rbp - 72], ecx
	mov qword ptr [rbp - 56], rsi
	mov dword ptr [rdx], esi
	mov dword ptr [rbp - 64], eax
	mov dword ptr [rdx + 4], eax
	push 1
	pop rdi
	mov eax, GAME_CODE_92E1900
	mov esi, edi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	test rax, rax
	je .Lae34e
	mov rbx, rax
	mov rax, qword ptr [rax + 56]
	test rax, rax
	je .Laeb98
	mov rcx, qword ptr [rax + 24]
	mov qword ptr [rbp - 104], rcx
	test rcx, rcx
	je .Laeb98
	mov rcx, qword ptr [rbp - 56]
	cmp dword ptr [rax], ecx
	jne .Laeb98
	mov ecx, dword ptr [rbp - 64]
	cmp dword ptr [rax + 4], ecx
	jne .Laeb98
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rax + 8]
	lea ecx, [4*rcx]
	mov qword ptr [rbp - 96], rdx
	cmp rdx, rcx
	jb .Laeb98
	mov ecx, dword ptr [rbp - 64]
	imul rcx, qword ptr [rbp - 96]
	mov qword ptr [rbp - 120], rcx
	cmp qword ptr [rax + 16], rcx
	jae .Laf482
.Laeb98:
	mov rdi, rbx
	call call_object_method_24
	jmp .Lae34e
.Laeba5:
	mov rax, qword ptr [rdi]
.Laeba8:
	call qword ptr [rax + 24]
	jmp .Lae34e
.Laebb0:
	lea rcx, [rbx - 1942000000]
	cmp rcx, 999999
	ja .Laed4c
	and qword ptr [rbp - 48], 0
	mov rax, qword ptr [rip + long_2fe9e8]
	test rax, rax
	je .Lae34e
	and ebx, 3
	imul rdx, rbx, 16424
	push 1
	pop rsi
	xchg dword ptr [rax + rdx + 936], esi
	test esi, esi
	jne .Lae34e
	lea rbx, [rax + rdx + 936]
	mov edx, dword ptr [rbx + 8]
	test edx, edx
	je .Laec2c
	mov eax, dword ptr [rbx + 4]
	test eax, eax
	je .Laec2c
	cmp eax, ecx
	jne .Laec2c
	mov ecx, dword ptr [rbx + 12]
	mov r9d, edx
	lea r8, [rbx + 16]
	lea rdi, [rbp - 48]
	xor esi, esi
	imul r9d, ecx
	shl r9d, 2
	call create_atlas_texture
.Laec2c:
	mov dword ptr [rbx], 0
	jmp .Lae34e
.Laec37:
	test rbx, rbx
	je .Laf1d0
	cmp dword ptr [rbx + 4], r15d
	jbe .Laf1d0
	lea rax, [rip + outfit_pack_block_states]
	cmp byte ptr [r15 + rax], 2
	jne .Laf1d0
	mov rax, r15
	shl rax, 4
	cmp dword ptr [rbx + rax + 28], 4294901761
	jne .Laf1d0
	lea rax, [rbx + rax + 16]
	mov r12d, dword ptr [rax + 4]
	mov edx, dword ptr [rax + 8]
	movzx ecx, word ptr [rbx + r12 + 26]
	movzx eax, word ptr [rbx + r12 + 24]
	mov rsi, rcx
	imul rsi, rax
	add rsi, 1052
	cmp rsi, rdx
	jne .Laf1d0
	lea rdx, [rbp - 1776]
	xor r13d, r13d
	mov dword ptr [rdx], eax
	mov dword ptr [rdx + 4], ecx
	push 1
	pop rdi
	mov eax, GAME_CODE_92E1900
	mov esi, edi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	test rax, rax
	je .Laed2a
	mov r8, qword ptr [rax + 56]
	mov rdi, rax
	test r8, r8
	je .Laed21
	mov rax, qword ptr [r8 + 24]
	test rax, rax
	je .Laed21
	add rbx, r12
	mov ecx, dword ptr [r8]
	movzx edx, word ptr [rbx + 24]
	cmp ecx, edx
	jne .Laed21
	mov esi, dword ptr [r8 + 4]
	movzx r9d, word ptr [rbx + 26]
	mov rdx, qword ptr [r8 + 8]
	lea r11, [4*rcx]
	cmp esi, r9d
	setne r10b
	cmp rdx, r11
	setb r11b
	or r11b, r10b
	jne .Laed21
	imul r9, rdx
	cmp qword ptr [r8 + 16], r9
	jae .Laf437
.Laed21:
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 24]
	xor r13d, r13d
.Laed2a:
	mov qword ptr [rbp - 48], r13
	jmp .Lae34e
.Laed33:
	xor eax, eax
	lock
	cmpxchg qword ptr [rip + long_2f9298], rbx
	jne .Laed44
	lock
	inc dword ptr [rbx + 8]
.Laed44:
	mov r14, rbx
	jmp .Lae6f5
.Laed4c:
	lea rcx, [rbx - 1944000000]
	cmp rcx, 999999
	ja .Laef8d
	mov edi, ecx
	and edi, 31
	cmp edi, 21
	ja .Laf0b7
	shr ecx, 5
	cmp ecx, dword ptr [rip + emote_wheel_picture_set]
	jne .Laf0b7
	lea rsi, [rbp - 1776]
	lea rdx, [rbp - 112]
	call get_panel_preset_size
	and ebx, 31
	lea rax, [rip + emote_wheel_textures]
	mov r15, qword ptr [rax + 8*rbx]
	test r15, r15
	jne .Laeddf
	mov edx, dword ptr [rbp - 1776]
	mov ecx, dword ptr [rbp - 112]
	lea rbx, [rax + 8*rbx]
	lea r14, [rbp - 48]
	xor r8d, r8d
	xor r9d, r9d
	mov rdi, r14
	mov rsi, rbx
	call create_atlas_texture
	mov r15, qword ptr [rbx]
	mov rdi, qword ptr [r14]
	test rdi, rdi
	je .Lae34e
	cmp rdi, r15
	je .Lae34e
	call call_object_method_24
.Laeddf:
	lock
	inc dword ptr [r15 + 8]
	jmp .Laf0ba
.Laede9:
	vmovq xmm4, qword ptr [rip + pictures_block_241070]
	vmovapd xmm5, xmmword ptr [rip + block_240b70]
	vmovsd xmm6, qword ptr [rip + long_2437a0]
	vmovsd xmm7, qword ptr [rip + long_243220]
	vmovsd xmm8, qword ptr [rip + long_242698]
	vmovsd xmm9, qword ptr [rip + pictures_long_2439e8]
	mov rcx, qword ptr [rip + long_2fe5a0]
	mov r13, qword ptr [rip + pictures_long_2d1740]
	xor r12d, r12d
	mov qword ptr [rbp - 72], rcx
.Laee2e:
	movzx eax, ax
	cmp r12, rax
	jae .Laf1ba
	mov rdi, r12
	imul rdi, qword ptr [rbp - 64]
	mov eax, dword ptr [r15 + 4]
	mov ecx, 4294967295
	add rdi, qword ptr [rbp - 56]
	cmp rax, rcx
	je .Laeeaa
	movzx edx, word ptr [r15]
	mov esi, r12d
	add rax, r14
	imul esi, edx
	shl edx, 2
	shl esi, 2
	add rsi, rax
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xc7,0x11,0xf5,0xff
.else
	.byte 0x67,0xe8,0xa2,0x0f,0xf5,0xff
.endif
	vmovsd xmm9, qword ptr [rip + pictures_long_2439e8]
	vmovsd xmm8, qword ptr [rip + long_242698]
	vmovsd xmm7, qword ptr [rip + long_243220]
	vmovsd xmm6, qword ptr [rip + long_2437a0]
	vmovapd xmm5, xmmword ptr [rip + block_240b70]
	vmovq xmm4, qword ptr [rip + pictures_block_241070]
.Laeea0:
	movzx eax, word ptr [r15 + 2]
	inc r12
	jmp .Laee2e
.Laeeaa:
	vmovq xmm0, r12
	mov rax, r12
	xor ecx, ecx
	shl rax, 7
	add rax, qword ptr [rbp - 72]
	vpunpckldq xmm0, xmm0, xmm4
	vsubpd xmm0, xmm0, xmm5
	vhaddpd xmm0, xmm0, xmm0
.Laeec8:
	cmp rcx, 128
	je .Laeea0
	vmovq xmm1, rcx
	movzx esi, byte ptr [rax + rcx]
	xor r8d, r8d
	xor edx, edx
	vpunpckldq xmm1, xmm1, xmm4
	vsubpd xmm1, xmm1, xmm5
	vhaddpd xmm1, xmm1, xmm1
.Laeeeb:
	cmp r8d, 16
	je .Laef3e
	mov r10d, r8d
	mov r9d, r8d
	shr r10d, 2
	and r9d, 3
	vcvtsi2sd xmm3, xmm15, r10d
	vcvtsi2sd xmm2, xmm15, r9d
	vmulsd xmm3, xmm3, xmm6
	vmulsd xmm2, xmm2, xmm6
	vaddsd xmm3, xmm3, xmm0
	vaddsd xmm2, xmm2, xmm1
	vaddsd xmm3, xmm3, xmm7
	vaddsd xmm2, xmm2, xmm7
	vaddsd xmm3, xmm8, xmm3
	vaddsd xmm2, xmm8, xmm2
	vmulsd xmm3, xmm3, xmm3
	vfmadd231sd xmm3, xmm2, xmm2
	vucomisd xmm9, xmm3
	sbb edx, -1
	inc r8d
	jmp .Laeeeb
.Laef3e:
	lea rsi, [rsi + 2*rsi]
	inc rcx
	movzx r8d, byte ptr [r13 + rsi]
	imul r8d, edx
	shr r8d, 4
	mov byte ptr [rdi], r8b
	movzx r8d, byte ptr [r13 + rsi + 1]
	imul r8d, edx
	shr r8d, 4
	mov byte ptr [rdi + 1], r8b
	movzx esi, byte ptr [r13 + rsi + 2]
	imul esi, edx
	imul edx, edx, 255
	shr esi, 4
	shr edx, 4
	mov byte ptr [rdi + 2], sil
	mov byte ptr [rdi + 3], dl
	add rdi, 4
	jmp .Laeec8
.Laef8d:
	lea rcx, [rbx - 1936800000]
	cmp rcx, 99999
	ja .Laf0f6
	mov r13d, ecx
	and r13d, 7
	cmp r13d, 4
	ja .Lae6f2
	shr ecx, 3
	cmp ecx, dword ptr [rip + overlay_picture_set]
	jne .Lae6f2
	and ebx, 7
	lea r15, [rip + overlay_atlas_textures]
	mov eax, ebx
	mov r14, qword ptr [r15 + 8*rax]
	test r14, r14
	jne .Lae9a4
	lea rcx, [rip + data_2c0c50]
	lea r12, [rbp - 48]
	lea rsi, [r15 + 8*rax]
	xor r8d, r8d
	xor r9d, r9d
	movzx edx, word ptr [rcx + 4*rbx]
	movzx ecx, word ptr [rcx + 4*rbx + 2]
	mov rdi, r12
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 80], rcx
	call create_atlas_texture
	mov r14, qword ptr [r15 + 8*rbx]
	mov rdi, qword ptr [r12]
	test rdi, rdi
	je .Lae34e
	cmp rdi, r14
	je .Laf38c
	call call_object_method_24
	jmp .Lae9a4
.Laf02c:
	movabs rax, 274877907008
	lea rdx, [rbp - 112]
	mov qword ptr [rdx], rax
	mov r13d, dword ptr [r15 + 4*r12 + 601424]
	push 1
	pop rdi
	mov eax, GAME_CODE_92E1900
	mov esi, edi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	lea rsi, [rbp - 1776]
	mov rdi, rax
	mov r14, rax
	call get_icon_pixels
	test rax, rax
	je .Laf1c3
	mov rsi, qword ptr [rbp - 1776]
	and ebx, 31
	mov rdi, rax
	mov edx, ebx
	call copy_icon_to_texture
	mov dword ptr [r15 + 4*r12 + 601552], r13d
	xor eax, eax
	lock
	cmpxchg qword ptr [r15 + 8*r12 + 601168], r14
	jne .Laf1da
	lea rdi, [rip + aV2gListImageD]
	mov esi, ebx
	xor eax, eax
	call write_log_line
	jmp .Lae99b
.Laf0b7:
	xor r15d, r15d
.Laf0ba:
	mov qword ptr [rbp - 48], r15
	jmp .Lae34e
.Laf0c3:
	mov rax, qword ptr [rbp - 96]
	mov eax, dword ptr [rax + 4120]
	cmp eax, dword ptr [rbp - 1752]
	jne .Laf0d9
	mov dword ptr [r13 + 24], eax
.Laf0d9:
	cmp dword ptr [rip + browser_drawn_page_key], r12d
	jne .Laf0ed
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rip + long_2fe5c8], rax
.Laf0ed:
	mov rax, qword ptr [rbp - 104]
	jmp .Lae9c6
.Laf0f6:
	lea r15, [rbx - 1936745590]
	cmp r15, 2
	ja .Laf1ed
	movabs rax, 1546188227200
	lea rdx, [rbp - 1776]
	mov qword ptr [rdx], rax
	push 1
	pop rdi
	mov eax, GAME_CODE_92E1900
	mov esi, edi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	test rax, rax
	je .Laf1d0
	mov rbx, rax
	mov rax, qword ptr [rax + 56]
	test rax, rax
	je .Laf334
	mov r14, qword ptr [rax + 8]
	mov rdi, qword ptr [rax + 24]
	and qword ptr [rbp - 48], 0
	test rdi, rdi
	je .Lae6de
	cmp dword ptr [rax], 640
	jne .Lae6de
	cmp dword ptr [rax + 4], 360
	setne al
	cmp r14, 2560
	setb cl
	or cl, al
	jne .Lae6de
	mov rsi, r14
	call fill_black_screen_buffer
	lea rcx, [rip + screen_texture_buffers]
	xor eax, eax
	lock
	cmpxchg qword ptr [rcx + 8*r15], rbx
	jne .Laf1a3
	lock
	inc dword ptr [rbx + 8]
.Laf1a3:
	lea rdi, [rip + aTvtFrameImageU]
	mov esi, r15d
	mov rdx, rbx
	mov ecx, r14d
	xor eax, eax
	call write_log_line
.Laf1ba:
	mov qword ptr [rbp - 48], rbx
	jmp .Lae34e
.Laf1c3:
	test r14, r14
	je .Laf1d0
	mov rdi, r14
	call call_object_method_24
.Laf1d0:
	and qword ptr [rbp - 48], 0
	jmp .Lae34e
.Laf1da:
	mov rdi, r14
	mov r15, rax
	call call_object_method_24
	mov r14, r15
	jmp .Lae99b
.Laf1ed:
	cmp r15, -2
	setb cl
	cmp r13, -1000000
	setb sil
	test cl, sil
	jne .Lae370
	lea rsi, [rbx - 1937000000]
	mov ecx, 100000
	xor edx, edx
	xor edi, edi
	mov rax, rsi
	div rcx
	cmp rsi, 1000000
	mov ecx, 0
	mov qword ptr [rbp - 72], rcx
	cmovae eax, edi
	and qword ptr [rbp - 1776], 0
	mov qword ptr [rbp - 80], rax
	cmp r15, -3
	ja .Laf25e
	lea r12, [rbp - 1776]
	mov rdi, qword ptr [rbp - 80]
	mov rsi, r12
	call get_media_frame_info
	mov rax, qword ptr [r12]
	mov qword ptr [rbp - 72], rax
.Laf25e:
	movabs rax, 549755814016
	lea rdx, [rbp - 112]
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rdx], rax
	push 1
	pop rdi
	mov eax, GAME_CODE_92E1900
	mov esi, edi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	test rax, rax
	je .Laf33e
	mov r12, rax
	mov rax, qword ptr [rax + 56]
	test rax, rax
	je .Laf34b
	mov rcx, qword ptr [rax + 8]
	mov rdx, qword ptr [rax + 24]
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 64], rdx
	test rdx, rdx
	je .Laf353
	cmp dword ptr [rax], 128
	jne .Laf35b
	cmp dword ptr [rax + 4], 128
	sete cl
	cmp qword ptr [rbp - 56], 512
	setae dl
	and dl, cl
	cmp dl, 1
	jne .Laf35b
	mov rcx, qword ptr [rbp - 56]
	shl rcx, 7
	cmp qword ptr [rax + 16], rcx
	jb .Laf35b
	cmp qword ptr [rbp - 72], 0
	je .Laf4a1
	mov r13, qword ptr [rbp - 64]
	xor r14d, r14d
.Laf305:
	cmp r14, 65536
	je .Laf4c4
	mov rax, qword ptr [rbp - 72]
	mov edx, 512
	mov rdi, r13
	lea rsi, [rax + r14]
	call memcpy
	add r13, qword ptr [rbp - 56]
	add r14, 512
	jmp .Laf305
.Laf334:
	and qword ptr [rbp - 48], 0
	jmp .Lae6de
.Laf33e:
	xor r12d, r12d
	mov qword ptr [rbp - 64], 0
	jmp .Laf368
.Laf34b:
	mov qword ptr [rbp - 56], 0
.Laf353:
	mov qword ptr [rbp - 64], 0
.Laf35b:
	mov rax, qword ptr [r12]
	mov rdi, r12
	call qword ptr [rax + 24]
	xor r12d, r12d
.Laf368:
	mov rcx, qword ptr [rbp - 64]
	lea rdi, [rip + aCimgUImageXDat]
	mov esi, ebx
	mov rdx, r12
	xor eax, eax
	mov r8, qword ptr [rbp - 56]
	call write_log_line
	mov qword ptr [rbp - 48], r12
	jmp .Lae34e
.Laf38c:
	cmp r13d, 2
	ja .Lae34e
	mov rax, qword ptr [r14 + 56]
	xor r15d, r15d
	mov r12, rax
	mov rax, qword ptr [rax + 24]
	mov qword ptr [rbp - 64], rax
	vcvtsi2ss xmm0, xmm15, dword ptr [rbp - 56]
	vmovss dword ptr [rbp - 72], xmm0
.Laf3b2:
	cmp r15, qword ptr [rbp - 80]
	je .Lae34e
	cmp r13d, 1
	mov r14d, 255
	cmove r14d, r15d
	xor ebx, ebx
.Laf3cc:
	cmp qword ptr [rbp - 56], rbx
	je .Laf42f
	mov eax, 16777215
	cmp r13d, 2
	jne .Laf40c
	vcvtsi2ss xmm0, xmm15, ebx
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm0, dword ptr [rip + int_240558]
	vdivss xmm0, xmm0, dword ptr [rbp - 72]
	vmovaps xmm2, xmm1
	call convert_hsv_to_rgb
	bswap eax
	shr eax, 8
.Laf40c:
	mov rdx, qword ptr [r12 + 8]
	test r13d, r13d
	mov ecx, r14d
	cmove ecx, ebx
	shl ecx, 24
	or ecx, eax
	imul rdx, r15
	add rdx, qword ptr [rbp - 64]
	mov dword ptr [rdx + 4*rbx], ecx
	inc rbx
	jmp .Laf3cc
.Laf42f:
	inc r15
	jmp .Laf3b2
.Laf437:
	lea r8, [rbx + 1052]
	xor r9d, r9d
.Laf441:
	cmp r9, rsi
	je .Laf46c
	xor r10d, r10d
.Laf449:
	cmp rcx, r10
	je .Laf461
	movzx r11d, byte ptr [r8 + r10]
	mov r11d, dword ptr [rbx + 4*r11 + 28]
	mov dword ptr [rax + 4*r10], r11d
	inc r10
	jmp .Laf449
.Laf461:
	inc r9
	add r8, rcx
	add rax, rdx
	jmp .Laf441
.Laf46c:
	xor eax, eax
	lock
	cmpxchg qword ptr [r14 + 8*r15], rdi
	jne .Laf47a
	lock
	inc dword ptr [rdi + 8]
.Laf47a:
	mov r13, rdi
	jmp .Laed2a
.Laf482:
	xor edi, edi
	mov dil, r14b
	mov r14d, edi
	call is_shared_video_frame_valid
	test eax, eax
	je .Laf52e
	call select_video_frame
	jmp .Laf531
.Laf4a1:
	cmp rbx, 1936745589
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 56]
	sete al
	cmp dword ptr [rbp - 80], 0
	setne cl
	or cl, al
	movzx edx, cl
	call decode_indexed_picture
.Laf4c4:
	cmp r15, -3
	ja .Laf4fd
	mov rax, qword ptr [rbp - 80]
	lea rsi, [rbx - 1937000000]
	imul ecx, eax, 100000
	mov eax, eax
	imul rax, rax, 80
	sub rsi, rcx
	lea rcx, [rip + art_load_slots]
	mov edx, dword ptr [rax + rcx + 32]
	cmp rsi, rdx
	jne .Laf368
	add rcx, rax
	jmp .Laf516
.Laf4fd:
	cmp rbx, 1936745589
	lea rax, [rip + art_load_pending_one]
	lea rcx, [rip + art_load_pending_two]
	cmove rcx, rax
.Laf516:
	xor eax, eax
	lock
	cmpxchg qword ptr [rcx], r12
	jne .Laf368
	lock
	inc dword ptr [r12 + 8]
	jmp .Laf368
.Laf52e:
	push -2
	pop rax
.Laf531:
	mov dword ptr [rbp - 84], eax
	mov edi, dword ptr [rbp - 72]
	call get_header_hue_shift
	cmp dword ptr [rbp - 84], 0
	js .Laf55a
	mov esi, dword ptr [rbp - 84]
	mov rdx, qword ptr [rbp - 104]
	mov edi, r14d
	mov r8d, eax
	mov rcx, qword ptr [rbp - 96]
	call convert_video_frame_to_rgba
	jmp .Laf591
.Laf55a:
	cmp dword ptr [rbp - 84], -1
	je .Laf581
	mov dword ptr [rsp], eax
	mov edi, r14d
	mov rsi, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 96]
	mov r8d, dword ptr [rbp - 64]
	mov r9d, dword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 56]
	call render_header_picture
	jmp .Laf591
.Laf581:
	mov rdi, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 120]
	xor esi, esi
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x6f,0x0a,0xf5,0xff
.else
	.byte 0x67,0xe8,0x4a,0x08,0xf5,0xff
.endif
.Laf591:
	mov eax, dword ptr [r15 + 12]
	cmp eax, dword ptr [rbp - 80]
	je .Laf5bf
	mov esi, dword ptr [rbp - 72]
	mov edi, r14d
	call find_theme_of_picture
	test eax, eax
	je .Laf5bf
	mov rdi, rbx
	call call_object_method_24
.Laf5b1:
	mov byte ptr [r13 + r12 + 452], 1
	jmp .Lae34e
.Laf5bf:
	mov eax, dword ptr [r15 + 12]
	mov edx, dword ptr [rbp - 80]
	xor ecx, ecx
	mov rdi, rbx
	cmp eax, edx
	mov rax, qword ptr [rip + picture_loader_shared]
	cmove ecx, edx
	imul rdx, r12, 20
	mov dword ptr [rax + rdx + 40], ecx
	lock
	inc dword ptr [rbx + 8]
	xchg qword ptr [r13 + 8*r12 + 176], rdi
	test rdi, rdi
	je .Laf5f5
	call call_object_method_24
.Laf5f5:
	mov r8d, dword ptr [rbp - 64]
	lea rdi, [rip + aHpSlotDImageXU]
	mov esi, r14d
	mov rdx, rbx
	xor eax, eax
	mov rcx, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 96]
	call write_log_line
	jmp .Laf1ba
	.size hook_menu_image_draw, . - hook_menu_image_draw
.endif

// Unsure: searches a game table for an entry of one type and returns its object.
.ifndef FROM_C_find_named_asset_entry
	.section .text.find_named_asset_entry,"ax",@progbits
	.globl find_named_asset_entry
	.type find_named_asset_entry,@function
find_named_asset_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rdi
	mov edi, GAME_C753328
	mov r15, rdx
	mov qword ptr [rbp - 56], rsi
	call read_game_global_pointer
	mov r12, qword ptr [r14 - 408]
	mov edi, GAME_E946320
	mov r13, rax
	call read_game_global_pointer
	mov r14, rax
	mov eax, dword ptr [GAME_C753324]
	mov ecx, 4096
	mov rdx, r13
	cmp eax, ecx
	cmovb ecx, eax
	xor eax, eax
	xor esi, esi
	xor ebx, ebx
.Ldf7e0:
	test r13, r13
	je .Ldf904
	cmp rsi, rcx
	jae .Ldf80c
	test rbx, rbx
	jne .Ldf80c
	cmp dword ptr [rdx + 4], 1194158315
	mov ebx, 0
	cmove rbx, rdx
	inc rsi
	add rdx, 24
	jmp .Ldf7e0
.Ldf80c:
	test rbx, rbx
	je .Ldf902
	mov r13d, dword ptr [rbx + 16]
	test r13d, r13d
	jns .Ldf902
	mov rdi, r12
	call is_valid_pointer
	test r14, r14
	setne cl
	and cl, al
	cmp cl, 1
	jne .Ldf902
	mov eax, r13d
	mov ecx, 4100
	and eax, 15
	bextr ecx, r13d, ecx
	shl eax, 6
	mov edx, dword ptr [r12 + rax + 5556]
	mov rax, qword ptr [r12 + rax + 5544]
	imul rdx, rcx
	mov cl, 56
	bzhi r13, qword ptr [rax + rdx], rcx
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .Ldf87c
	mov r12, qword ptr [r13]
	jmp .Ldf87f
.Ldf87c:
	xor r12d, r12d
.Ldf87f:
	mov rdi, r12
	mov qword ptr [rbp - 48], r13
	call is_valid_pointer
	test eax, eax
	je .Ldf896
	mov r13, qword ptr [r12 + 80]
	jmp .Ldf899
.Ldf896:
	xor r13d, r13d
.Ldf899:
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .Ldf902
	movabs rax, 3210177841510017781
	cmp qword ptr [r12 + 16], rax
	jne .Ldf902
	mov rcx, qword ptr [r12 + 88]
	push 8
	pop rdx
	lea rsi, [rip + a3_0]
	xor eax, eax
.Ldf8c7:
	cmp rdx, 88
	je .Ldf913
	mov edi, dword ptr [rdx + rsi - 8]
	mov r8d, dword ptr [rdx + rsi - 4]
	shl edi, 3
	mov rdi, qword ptr [rcx + rdi]
	cmp rdi, r8
	jne .Ldf904
	mov r8, qword ptr [r13 + 232]
	mov r8, qword ptr [r8 + rdi]
	cmp r8, qword ptr [rdx + rsi]
	jne .Ldf904
	mov qword ptr [r15 + rdx - 8], rdi
	mov qword ptr [r15 + rdx], r13
	add rdx, 16
	jmp .Ldf8c7
.Ldf902:
	xor eax, eax
.Ldf904:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldf913:
	mov r8, qword ptr [rbp - 56]
	xor ecx, ecx
	xor edx, edx
	and qword ptr [r8], 0
	movzx eax, word ptr [GAME_E946328]
	mov r9, qword ptr [rbp - 48]
.Ldf92b:
	cmp rax, rdx
	je .Ldf94f
	mov rsi, qword ptr [r14 + 8*rdx]
	test rsi, rsi
	je .Ldf94a
	mov edi, dword ptr [rsi + 848]
	cmp edi, dword ptr [rbx + 12]
	jne .Ldf94a
	mov rcx, rsi
	mov qword ptr [r8], rsi
.Ldf94a:
	inc rdx
	jmp .Ldf92b
.Ldf94f:
	test rcx, rcx
	cmove r9, rcx
	mov rax, r9
	jmp .Ldf904
	.size find_named_asset_entry, . - find_named_asset_entry
.endif

// Unsure: builds a game graphics resource for that entry and swaps out the old one.
.ifndef FROM_C_create_asset_texture
	.section .text.create_asset_texture,"ax",@progbits
	.globl create_asset_texture
	.type create_asset_texture,@function
create_asset_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov r14d, esi
	lea rsi, [rbp - 64]
	mov r12, rdx
	lea rdx, [rbp - 144]
	mov r15, r8
	mov r13d, ecx
	mov rbx, rdi
	and qword ptr [rsi], 0
	call find_named_asset_entry
	mov qword ptr [r12], rax
	test rax, rax
	je .Ldfaaf
	mov qword ptr [rbp - 56], r15
	lea r15, [rbp - 256]
	mov eax, r14d
	mov rdi, qword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	and qword ptr [r15 + 96], 0
	shl rax, 4
	vmovups ymmword ptr [r15 + 64], ymm0
	vmovups ymmword ptr [r15 + 32], ymm0
	vmovups ymmword ptr [r15], ymm0
	lea rax, [rbp + rax - 144]
	mov qword ptr [rbp - 48], rax
	mov al, 1
	mov byte ptr [r15 + 96], al
	push 1
	pop rcx
	mov eax, GAME_CODE_164F750
	xor esi, esi
	mov rdx, r15
	xor r8d, r8d
	vzeroupper
	call rax
	mov r14, qword ptr [r15 + 16]
	mov r15, qword ptr [r15 + 24]
	mov edx, r13d
	mov rsi, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 56]
	mov al, 1
	mov rcx, r12
	mov r13b, byte ptr [r15 + 16]
	mov byte ptr [r15 + 16], al
	mov eax, GAME_CODE_164F2D0
	mov rdi, r15
	push 1
	pop r9
	call rax
	mov r12b, byte ptr [r15 + 16]
	mov byte ptr [r15 + 16], r13b
	mov rax, qword ptr [rbx - 384]
	cmp byte ptr [rax + 17], 0
	je .Ldfa62
	xor esi, esi
	dec byte ptr [r15 + 17]
	mov rdi, r15
	mov rax, qword ptr [r15]
	sete sil
	setne r13b
	call qword ptr [rax + 160]
	mov byte ptr [r15 + 16], 0
	test r13b, r13b
	jne .Ldfa62
	and dword ptr [r15 + 20], 0
.Ldfa62:
	test r14, r14
	je .Ldfa81
	lea rsi, [rbp - 256]
	mov rdi, r14
	mov al, byte ptr [rsi + 32]
	mov byte ptr [r14 + 16], al
	mov rax, qword ptr [r14]
	call qword ptr [rax + 184]
.Ldfa81:
	mov rdi, qword ptr [rbx - 384]
	cmp rdi, r14
	je .Ldfa9d
	cmp qword ptr [rdi], GAME_A7B0EA0
	jne .Ldfa9d
	mov eax, GAME_CODE_138EC30
	call rax
.Ldfa9d:
	xor eax, eax
	cmp r12b, 2
	mov qword ptr [rbx - 384], r14
	sete al
	jmp .Ldfab1
.Ldfaaf:
	xor eax, eax
.Ldfab1:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_asset_texture, . - create_asset_texture
.endif

// Unsure: returns a shared 1360-byte block, set up on first use.
.ifndef FROM_C_get_picture_shared_block
	.section .text.get_picture_shared_block,"ax",@progbits
	.globl get_picture_shared_block
	.type get_picture_shared_block,@function
get_picture_shared_block:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movabs rax, 627065227264
	movabs r14, 3627174821542381312
	mov rbx, qword ptr [rax]
	test rbx, rbx
	jne .Lf87d7
	mov rbx, qword ptr [rip + long_2e23d0]
	jmp .Lf87de
.Lf87d7:
	add rbx, 20480
.Lf87de:
	cmp qword ptr [rbx], r14
	je .Lf87f5
	mov edx, 1360
	mov rdi, rbx
	xor esi, esi
	call memset
	mov qword ptr [rbx], r14
.Lf87f5:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_picture_shared_block, . - get_picture_shared_block
.endif

// Unsure: fetches a 512 by 256 texture from a stored asset.
.ifndef FROM_C_get_menu_texture
	.section .text.get_menu_texture,"ax",@progbits
	.globl get_menu_texture
	.type get_menu_texture,@function
get_menu_texture:
	mov rdi, qword ptr [rip + pictures_long_2eba28]
	mov esi, 512
	mov edx, 256
	jmp find_texture_by_size
	.size get_menu_texture, . - get_menu_texture
.endif

// Walks an asset to its texture and checks width and height.
.ifndef FROM_C_find_texture_by_size
	.section .text.find_texture_by_size,"ax",@progbits
	.globl find_texture_by_size
	.type find_texture_by_size,@function
find_texture_by_size:
	test rdi, rdi
	je .L14d06c
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	add rdi, 16
	mov ebx, edx
	mov r14d, esi
	call read_pointer_checked
	test rax, rax
	je .L14d065
	cmp qword ptr [rax], GAME_A7E5C50
	jne .L14d065
	add rax, 96
	mov rdi, rax
	call read_pointer_checked
	test rax, rax
	je .L14d065
	mov rdi, rax
	call read_pointer_checked
	test rax, rax
	je .L14d065
	mov rcx, rax
	movzx eax, word ptr [rax + 56]
	cmp r14d, eax
	jne .L14d065
	movzx edx, word ptr [rcx + 58]
	xor eax, eax
	cmp ebx, edx
	cmove rax, rcx
	jmp .L14d067
.L14d065:
	xor eax, eax
.L14d067:
	pop rbx
	pop r14
	pop rbp
	ret
.L14d06c:
	xor eax, eax
	ret
	.size find_texture_by_size, . - find_texture_by_size
.endif

// Returns a named picture from the data file when it is ready.
.ifndef FROM_C_get_loaded_texture
	.section .text.get_loaded_texture,"ax",@progbits
	.globl get_loaded_texture
	.type get_loaded_texture,@function
get_loaded_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	lea rdx, [rbp - 36]
	xor esi, esi
	mov r15, rdi
	xor ebx, ebx
	call get_data_file_entry
	test rax, rax
	je .L14e2a0
	mov r12, qword ptr [rip + outfit_pack_data]
	mov rdi, r15
	mov r14, rax
	call find_data_entry_index
	cdqe
	xor ebx, ebx
	shl rax, 4
	cmp dword ptr [r12 + rax + 28], 4294901761
	cmove rbx, r14
.L14e2a0:
	mov rax, rbx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_loaded_texture, . - get_loaded_texture
.endif

// Validates a texture object and returns its data pointer and size.
.ifndef FROM_C_get_texture_data_buffer
	.section .text.get_texture_data_buffer,"ax",@progbits
	.globl get_texture_data_buffer
	.type get_texture_data_buffer,@function
get_texture_data_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rcx
	mov r14d, edx
	mov r15d, esi
	test rdi, rdi
	je .L175ae8
	mov r12, qword ptr [rdi + 16]
	jmp .L175aeb
.L175ae8:
	xor r12d, r12d
.L175aeb:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L175bab
	mov rax, qword ptr [r12]
	cmp rax, GAME_A7E5C50
	jne .L175bab
	mov r12, qword ptr [r12 + 96]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L175bab
	mov r13, qword ptr [r12]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L175bab
	mov rax, qword ptr [r13]
	xor r12d, r12d
	cmp rax, GAME_A798C50
	jne .L175bab
	mov ecx, dword ptr [r13 + 84]
	test r14d, r14d
	je .L175b52
	mov eax, ecx
	xor edx, edx
	div r14d
	mov r12d, eax
.L175b52:
	mov rdx, qword ptr [r13 + 24]
	movzx eax, word ptr [r13 + 56]
	cmp r15d, eax
	jne .L175bab
	movzx eax, word ptr [r13 + 58]
	cmp r14d, eax
	jne .L175bab
	cmp byte ptr [r13 + 63], 28
	jne .L175bab
	xor eax, eax
	cmp byte ptr [r13 + 66], 1
	jne .L175bad
	shl r15d, 2
	cmp r12d, r15d
	jb .L175bad
	imul r14d, r12d
	cmp r14d, ecx
	jne .L175bad
	mov ecx, r12d
	and ecx, 3
	jne .L175bad
	mov rdi, rdx
	mov r14, rdx
	call is_valid_pointer
	test eax, eax
	je .L175bab
	mov rax, r14
	mov dword ptr [rbx], r12d
	jmp .L175bad
.L175bab:
	xor eax, eax
.L175bad:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_texture_data_buffer, . - get_texture_data_buffer
.endif

// Unsure: tests a bit of an override mask, else checks whether the picture is available.
.ifndef FROM_C_is_picture_feature_enabled
	.section .text.is_picture_feature_enabled,"ax",@progbits
	.globl is_picture_feature_enabled
	.type is_picture_feature_enabled,@function
is_picture_feature_enabled:
	cmp dword ptr [rip + header_picture_index], 0
	.byte 0x0f,0x84,0x0d,0x00,0x00,0x00
	shrx eax, dword ptr [rip + pictures_int_2f52fc], edi
	and eax, 1
	ret
	.size is_picture_feature_enabled, . - is_picture_feature_enabled
.endif

// Returns whether either source has a picture for the slot.
.ifndef FROM_C_is_picture_slot_available
	.section .text.is_picture_slot_available,"ax",@progbits
	.globl is_picture_slot_available
	.type is_picture_slot_available,@function
is_picture_slot_available:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call is_helper_picture_ready
	test eax, eax
	je .L196345
	push 1
	pop rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L196345:
	mov edi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	jmp is_header_picture_usable
	.size is_picture_slot_available, . - is_picture_slot_available
.endif

// Checks the loader's shared memory block for a ready picture in this slot.
.ifndef FROM_C_is_helper_picture_ready
	.section .text.is_helper_picture_ready,"ax",@progbits
	.globl is_helper_picture_ready
	.type is_helper_picture_ready,@function
is_helper_picture_ready:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movabs rax, 627065227264
	xor ebx, ebx
	mov r14d, edi
	cmp qword ptr [rax], 0
	je .L19637c
	mov r15d, 14848
	add r15, qword ptr [rax]
	jmp .L19637f
.L19637c:
	xor r15d, r15d
.L19637f:
	mov esi, dword ptr [rip + is_menu_in_alternate_style]
	mov edi, r14d
	call get_theme_picture_id
	test eax, eax
	je .L1963f3
	test r15, r15
	je .L1963f3
	movabs rcx, 3550895102853793608
	cmp qword ptr [r15], rcx
	jne .L1963f3
	mov ecx, r14d
	cmp dword ptr [r15 + 4*rcx + 296], eax
	jne .L1963d6
	cmp qword ptr [r15 + 8*rcx + 160], 0
	je .L1963d6
	push 1
	pop rbx
	cmp byte ptr [r15 + rcx + 448], 0
	jne .L1963f3
	cmp dword ptr [r15 + 4*rcx + 196], 0
	je .L1963f3
.L1963d6:
	mov ebx, 0
	cmp dword ptr [r15 + 4*rcx + 440], eax
	jne .L1963f3
	xor ebx, ebx
	cmp qword ptr [r15 + 8*rcx + 424], 0
	setne bl
.L1963f3:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_helper_picture_ready, . - is_helper_picture_ready
.endif

// Creates a texture of a given size through the game and checks its layout.
.ifndef FROM_C_create_paint_texture
	.section .text.create_paint_texture,"ax",@progbits
	.globl create_paint_texture
	.type create_paint_texture,@function
create_paint_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov ecx, esi
	lea rsi, [rbp - 112]
	mov ebx, edx
	and qword ptr [rsp + 8], 0
	lea rax, [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	mov r14, rdi
	xor r13d, r13d
	mov word ptr [rsi], cx
	mov qword ptr [rbp - 56], rcx
	movabs rcx, 4294974465
	mov word ptr [rsi + 2], bx
	mov word ptr [rsi + 4], 1
	vmovaps xmmword ptr [rax], xmm0
	mov qword ptr [rsp], rax
	mov qword ptr [rsi + 6], rcx
	and word ptr [rsi + 30], 0
	vmovups xmmword ptr [rsi + 14], xmm0
	push 1
	pop r15
	mov eax, GAME_CODE_1FCBCD0
	xor edi, edi
	mov edx, r15d
	xor ecx, ecx
	mov r8d, 264
	mov r9d, r15d
	call rax
	mov rdi, rax
	mov r12, rax
	call is_valid_pointer
	test eax, eax
	je .L1a001a
	cmp qword ptr [r12], GAME_A798C50
	jne .L1a001a
	mov r13d, dword ptr [r12 + 84]
	mov qword ptr [r14], r12
	test r13d, r13d
	je .L1a00b7
	mov rdi, qword ptr [r12 + 24]
	jmp .L1a001f
.L1a001a:
	mov qword ptr [r14], r12
.L1a001d:
	xor edi, edi
.L1a001f:
	mov eax, r13d
	xor edx, edx
	mov qword ptr [r14 + 8], rdi
	mov qword ptr [rbp - 48], r13
	div ebx
	mov r13d, eax
	mov dword ptr [r14 + 16], eax
	call is_valid_pointer
	mov r14, qword ptr [rbp - 56]
	test eax, eax
	je .L1a008c
	mov eax, ebx
	shl eax, 16
	or eax, r14d
	cmp dword ptr [r12 + 56], eax
	jne .L1a008c
	cmp byte ptr [r12 + 63], 28
	jne .L1a008c
	cmp byte ptr [r12 + 66], 1
	jne .L1a008c
	test r13b, 3
	jne .L1a008c
	lea eax, [4*r14]
	cmp r13d, eax
	jb .L1a008c
	imul r13d, ebx
	cmp r13d, dword ptr [rbp - 48]
	jne .L1a008c
	mov rdi, qword ptr [r12 + 40]
	call is_valid_pointer
	test eax, eax
	jne .L1a00a5
.L1a008c:
	lea rdi, [rip + aPaintedNoTextu]
	mov esi, r14d
	mov edx, ebx
	mov rcx, r12
	xor eax, eax
	call write_log_line
	xor r15d, r15d
.L1a00a5:
	mov eax, r15d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1a00b7:
	xor r13d, r13d
	jmp .L1a001d
	.size create_paint_texture, . - create_paint_texture
.endif

// Reads the published kind and value of the highlighted row.
.ifndef FROM_C_get_highlighted_preview_item
	.section .text.get_highlighted_preview_item,"ax",@progbits
	.globl get_highlighted_preview_item
	.type get_highlighted_preview_item,@function
get_highlighted_preview_item:
	mov ecx, dword ptr [rip + int_2f9270]
	lea rdx, [rip + data_2f9250]
	and ecx, 1
	shl ecx, 4
	mov rax, qword ptr [rcx + rdx]
	test rdi, rdi
	je .L1b9e7d
	add rdx, rcx
	mov ecx, dword ptr [rdx + 8]
	mov dword ptr [rdi], ecx
.L1b9e7d:
	ret
	.size get_highlighted_preview_item, . - get_highlighted_preview_item
.endif

// Maps a catalog id to the index of its loaded model.
.ifndef FROM_C_get_loaded_model_index
	.section .text.get_loaded_model_index,"ax",@progbits
	.globl get_loaded_model_index
	.type get_loaded_model_index,@function
get_loaded_model_index:
	push -1
	pop rax
	cmp edi, 110
	ja .L1b9ec7
	mov ecx, edi
	lea rdx, [rip + data_26f930]
	imul rcx, rcx, 28
	mov edx, dword ptr [rcx + rdx + 8]
	test edx, edx
	je .L1b9ec7
	lea rsi, [rip + pictures_data_2842b0]
	xor ecx, ecx
.L1b9ea4:
	cmp rcx, 112
	je .L1b9ec7
	cmp dword ptr [rsi], edx
	je .L1b9eb7
	inc rcx
	add rsi, 4
	jmp .L1b9ea4
.L1b9eb7:
	mov rax, qword ptr [rip + long_2d1738]
	cmp qword ptr [rax + 8*rcx], 1
	sbb eax, eax
	or eax, ecx
.L1b9ec7:
	ret
	.size get_loaded_model_index, . - get_loaded_model_index
.endif

// Returns the preview data and kind for a wardrobe row.
.ifndef FROM_C_get_preview_for_wardrobe_item
	.section .text.get_preview_for_wardrobe_item,"ax",@progbits
	.globl get_preview_for_wardrobe_item
	.type get_preview_for_wardrobe_item,@function
get_preview_for_wardrobe_item:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	test edi, edi
	js .L1b9f18
	call get_wardrobe_item_by_index
	mov ecx, eax
	and ecx, 4294967040
	cmp ecx, 256
	jne .L1b9f1d
	mov ecx, eax
	lea rax, [rip + data_281ff0]
	lea rdx, [rip + data_270560]
	movzx eax, byte ptr [rcx + rax - 256]
	and dword ptr [rbx], 0
	shl rcx, 4
	mov rcx, qword ptr [rcx + rdx - 4088]
	test rcx, rcx
	je .L1b9f27
	jmp .L1b9f7f
.L1b9f18:
	and dword ptr [rbx], 0
	jmp .L1b9f7d
.L1b9f1d:
	and dword ptr [rbx], 0
	cmp eax, 511
	ja .L1b9f7d
.L1b9f27:
	mov rcx, qword ptr [rip + wardrobe_preview_table]
	xor esi, esi
.L1b9f30:
	lea rdx, [rsi + 16]
	cmp rdx, 544
	je .L1b9f56
	movzx edi, byte ptr [rcx + rsi]
	mov rsi, rdx
	cmp eax, edi
	jne .L1b9f30
	movzx eax, byte ptr [rcx + rdx - 15]
	mov dword ptr [rbx], eax
	mov rcx, qword ptr [rcx + rdx - 8]
	jmp .L1b9f7f
.L1b9f56:
	mov edi, eax
	call get_loaded_model_index
	test eax, eax
	js .L1b9f7d
	mov eax, eax
	lea rcx, [rip + data_284240]
	movzx ecx, byte ptr [rax + rcx]
	mov dword ptr [rbx], ecx
	mov rcx, qword ptr [rip + long_2d1738]
	mov rcx, qword ptr [rcx + 8*rax]
	jmp .L1b9f7f
.L1b9f7d:
	xor ecx, ecx
.L1b9f7f:
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_preview_for_wardrobe_item, . - get_preview_for_wardrobe_item
.endif

// Returns the key of the highlighted mission for its picture.
.ifndef FROM_C_get_mission_preview_key
	.section .text.get_mission_preview_key,"ax",@progbits
	.globl get_mission_preview_key
	.type get_mission_preview_key,@function
get_mission_preview_key:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 217
	jne .L1b9faf
	movsxd rcx, dword ptr [rip + selected_mission_index]
.L1b9f9d:
	imul rax, rcx, 24
	lea rcx, [rip + data_278410]
	mov rax, qword ptr [rax + rcx + 8]
	jmp .L1b9ff1
.L1b9faf:
	mov ecx, dword ptr [rip + menu_page_number]
	xor eax, eax
	cmp ecx, 216
	jne .L1b9ff1
	mov esi, dword ptr [rip + selected_mission_category]
	lea rdx, [rip + pictures_data_278422]
	xor ecx, ecx
	xor r8d, r8d
.L1b9fd1:
	cmp rcx, 111
	je .L1b9ff1
	movzx r9d, byte ptr [rdx]
	cmp esi, r9d
	jne .L1b9fe8
	cmp r8d, edi
	je .L1b9f9d
	inc r8d
.L1b9fe8:
	inc rcx
	add rdx, 24
	jmp .L1b9fd1
.L1b9ff1:
	ret
	.size get_mission_preview_key, . - get_mission_preview_key
.endif

// Returns preview data for a row of two item list pages.
.ifndef FROM_C_get_list_row_preview
	.section .text.get_list_row_preview,"ax",@progbits
	.globl get_list_row_preview
	.type get_list_row_preview,@function
get_list_row_preview:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, esi
	mov ebx, edi
	cmp edi, 18
	jne .L1ba027
	movsxd rax, dword ptr [rip + option_list_page_id]
	lea rcx, [rip + text_26ea10]
	imul rax, rax, 12
	movzx eax, word ptr [rax + rcx + 4]
	lea r15d, [r14 + rax - 391]
	jmp .L1ba042
.L1ba027:
	movsxd rax, dword ptr [rip + selected_second_table_list]
	lea rcx, [rip + data_270fc0]
	imul rax, rax, 12
	movzx r15d, word ptr [rax + rcx + 4]
	add r15d, r14d
.L1ba042:
	xor eax, eax
	cmp ebx, 15
	sete al
	mov dword ptr [rdx], eax
	test r14d, r14d
	js .L1ba07d
	mov edi, ebx
	call get_page_row_count
	mov ecx, eax
	xor eax, eax
	cmp r14d, ecx
	jge .L1ba0a2
	test r15d, r15d
	js .L1ba0a2
	cmp ebx, 18
	jne .L1ba081
	cmp r15d, 261
	jae .L1ba07d
	lea rax, [rip + long_2d1720]
	jmp .L1ba098
.L1ba07d:
	xor eax, eax
	jmp .L1ba0a2
.L1ba081:
	xor eax, eax
	cmp ebx, 15
	jne .L1ba0a2
	cmp r15d, 344
	ja .L1ba0a2
	lea rax, [rip + long_2d1718]
.L1ba098:
	mov rax, qword ptr [rax]
	mov ecx, r15d
	mov rax, qword ptr [rax + 8*rcx]
.L1ba0a2:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_list_row_preview, . - get_list_row_preview
.endif

// Returns preview data for the highlighted vehicle.
.ifndef FROM_C_get_vehicle_preview
	.section .text.get_vehicle_preview,"ax",@progbits
	.globl get_vehicle_preview
	.type get_vehicle_preview,@function
get_vehicle_preview:
	push rbp
	mov rbp, rsp
	call get_nth_class_vehicle
	test eax, eax
	js .L1ba0c9
	mov rcx, qword ptr [rip + vehicle_preview_table]
	mov eax, eax
	mov rax, qword ptr [rcx + 8*rax]
	jmp .L1ba0cb
.L1ba0c9:
	xor eax, eax
.L1ba0cb:
	pop rbp
	ret
	.size get_vehicle_preview, . - get_vehicle_preview
.endif

// Looks up preview data and kind for a wheel or clothing row.
.ifndef FROM_C_get_wheel_preview
	.section .text.get_wheel_preview,"ax",@progbits
	.globl get_wheel_preview
	.type get_wheel_preview,@function
get_wheel_preview:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rsi
	mov ebx, edi
	call is_special_wheel_category
	test eax, eax
	je .L1ba0ea
	push 3
	pop rax
	jmp .L1ba0fd
.L1ba0ea:
	call get_current_category_hash
	xor ecx, ecx
	cmp eax, 2721688626
	sete cl
	lea eax, [rcx + 2*rcx + 1]
.L1ba0fd:
	mov dword ptr [r14], eax
	mov r14, qword ptr [rip + pictures_long_2d1730]
	mov r15, qword ptr [rip + pictures_long_2d1728]
	call get_current_category_hash
	test eax, eax
	sete al
	test ebx, ebx
	sets dl
	xor ecx, ecx
	or dl, al
	jne .L1ba137
	cmp ebx, dword ptr [rip + livery_sticker_split_count]
	jge .L1ba137
	mov rax, qword ptr [rip + model_entry_table]
	mov ecx, ebx
	mov ecx, dword ptr [rax + 8*rcx]
.L1ba137:
	mov rdi, r14
	mov rsi, r15
	mov edx, 1282
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp binary_search_value
	.size get_wheel_preview, . - get_wheel_preview
.endif

// Returns preview data for the item on the highlighted row.
.ifndef FROM_C_get_row_item_preview
	.section .text.get_row_item_preview,"ax",@progbits
	.globl get_row_item_preview
	.type get_row_item_preview,@function
get_row_item_preview:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rsi
	mov r14d, edi
	call map_row_to_model_index
	test eax, eax
	js .L1ba193
	mov rcx, qword ptr [rip + model_entry_table]
	mov eax, eax
	mov rsi, rbx
	mov edi, dword ptr [rcx + 8*rax]
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp find_item_preview_key
.L1ba193:
	mov edx, dword ptr [rip + selected_item_category]
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 23
	jne .L1ba1f4
	mov ecx, dword ptr [rip + item_index_build_state]
	xor eax, eax
	test r14d, r14d
	jle .L1ba1f6
	mov qword ptr [rbp - 64], rdx
	test ecx, ecx
	jne .L1ba1f6
	mov rdx, qword ptr [rbp - 64]
	lea rax, [rip + category_first_values]
	mov esi, dword ptr [rax + 4*rdx]
	test esi, esi
	je .L1ba1f4
	lea rax, [rip + category_name_offsets]
	mov eax, dword ptr [rax + 4*rdx]
	lea eax, [r14 + rax - 1]
	cmp r14d, esi
	jle .L1ba205
	lea rcx, [rip + category_sorted_counts]
	cdqe
	mov ecx, dword ptr [rcx + 4*rdx]
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 56], rax
	jmp .L1ba219
.L1ba1f4:
	xor eax, eax
.L1ba1f6:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1ba205:
	mov rcx, qword ptr [rip + brand_group_sizes]
	cdqe
	mov qword ptr [rbp - 56], rax
	movzx eax, word ptr [rcx + 2*rax]
	mov dword ptr [rbp - 44], eax
.L1ba219:
	mov rax, qword ptr [rip + sorted_item_indices]
	mov r15, qword ptr [rip + model_entry_table]
	xor r12d, r12d
	mov r13d, esi
	mov qword ptr [rbp - 88], rax
	mov rax, qword ptr [rip + brand_group_start_offsets]
	mov qword ptr [rbp - 80], rax
	mov rax, qword ptr [rip + category_item_order]
	mov qword ptr [rbp - 72], rax
	xor eax, eax
.L1ba249:
	test rax, rax
	jne .L1ba1f6
	cmp r12d, dword ptr [rbp - 44]
	jge .L1ba1f6
	cmp r14d, esi
	jle .L1ba275
	mov rax, qword ptr [rbp - 64]
	lea rcx, [rip + category_sorted_starts]
	movsxd rax, dword ptr [rcx + 4*rax]
	mov rcx, qword ptr [rbp - 72]
	add rax, r12
	movzx eax, word ptr [rcx + 2*rax]
	jmp .L1ba291
.L1ba275:
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 80]
	movzx eax, word ptr [rcx + 2*rax]
	mov rcx, qword ptr [rbp - 88]
	add rax, r12
	movzx edi, word ptr [rcx + 2*rax]
	call find_available_model_in_group
.L1ba291:
	cdqe
	mov rsi, rbx
	mov edi, dword ptr [r15 + 8*rax]
	call find_item_preview_key
	inc r12
	mov esi, r13d
	jmp .L1ba249
	.size get_row_item_preview, . - get_row_item_preview
.endif

// Checks whether the current category is one of two hashes.
.ifndef FROM_C_is_special_wheel_category
	.section .text.is_special_wheel_category,"ax",@progbits
	.globl is_special_wheel_category
	.type is_special_wheel_category,@function
is_special_wheel_category:
	push rbp
	mov rbp, rsp
	call get_current_category_hash
	cmp eax, 2153615120
	jne .L1ba2bc
	push 1
	pop rax
	jmp .L1ba2ce
.L1ba2bc:
	call get_current_category_hash
	mov ecx, eax
	xor eax, eax
	cmp ecx, 2428829447
	sete al
.L1ba2ce:
	pop rbp
	ret
	.size is_special_wheel_category, . - is_special_wheel_category
.endif

// Returns the hash of the selected category.
.ifndef FROM_C_get_current_category_hash
	.section .text.get_current_category_hash,"ax",@progbits
	.globl get_current_category_hash
	.type get_current_category_hash,@function
get_current_category_hash:
	mov ecx, dword ptr [rip + open_menu_page_id]
	xor eax, eax
	cmp ecx, 122
	ja .L1ba2ee
	movsxd rax, dword ptr [rip + open_menu_page_id]
	lea rcx, [rip + data_271590]
	mov eax, dword ptr [rcx + 8*rax]
.L1ba2ee:
	ret
	.size get_current_category_hash, . - get_current_category_hash
.endif

// Finds a picture key for a hash in one of two tables.
.ifndef FROM_C_find_item_preview_key
	.section .text.find_item_preview_key,"ax",@progbits
	.globl find_item_preview_key
	.type find_item_preview_key,@function
find_item_preview_key:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	mov r14, rsi
	lea rdi, [rip + pictures_data_284470]
	lea rsi, [rip + pictures_data_2849a0]
	mov edx, 332
	mov ecx, ebx
	call binary_search_value
	mov dword ptr [r14], 3
	test rax, rax
	jne .L1ba37d
	mov edi, ebx
	call find_item_part_record
	mov rcx, rax
	mov edx, ebx
	movabs rax, -6739030315668340736
	or rax, rdx
	test rcx, rcx
	cmove rax, rcx
.L1ba37d:
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_item_preview_key, . - find_item_preview_key
.endif

// Binary searches the built-in table for an item's part record.
.ifndef FROM_C_find_item_part_record
	.section .text.find_item_part_record,"ax",@progbits
	.globl find_item_part_record
	.type find_item_part_record,@function
find_item_part_record:
	mov edx, 10925
	xor eax, eax
	lea rcx, [rip + pictures_data_285400]
	xor esi, esi
.L1ba392:
	cmp esi, edx
	jg .L1ba3d4
	lea r8d, [rdx + rsi]
	shr r8d
	mov r9d, dword ptr [rcx + 4*r8]
	cmp r9d, edi
	je .L1ba3bd
	lea r10d, [r8 + 1]
	dec r8d
	cmp r9d, edi
	cmovb r8d, edx
	cmovb esi, r10d
	mov edx, r8d
	jmp .L1ba392
.L1ba3bd:
	lea rax, [rip + pictures_data_2b43d0]
	lea rcx, [rip + pictures_data_28fec0]
	movzx eax, word ptr [rax + 2*r8]
	lea rax, [rcx + 4*rax]
.L1ba3d4:
	ret
	.size find_item_part_record, . - find_item_part_record
.endif

// Collects the sorted unique part keys of an item.
.ifndef FROM_C_collect_item_part_keys
	.section .text.collect_item_part_keys,"ax",@progbits
	.globl collect_item_part_keys
	.type collect_item_part_keys,@function
collect_item_part_keys:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rsi
	call find_item_part_record
	xor edx, edx
	test rax, rax
	je .L1ba45b
	movzx r12d, byte ptr [rax]
	push 4
	pop rcx
	jmp .L1ba460
.L1ba45b:
	xor ecx, ecx
	xor r12d, r12d
.L1ba460:
	add rax, rcx
	lea r13, [rip + data_2b9930]
.L1ba46a:
	mov ecx, edx
	mov r15d, edx
	sar ecx, 31
	andn r14d, ecx, edx
.L1ba477:
	sub r12d, 1
	jb .L1ba4e3
	mov rdi, rax
	lea rsi, [rbp - 72]
	call parse_packed_part
	mov ecx, dword ptr [rbp - 72]
	xor edx, edx
.L1ba48e:
	cmp r14, rdx
	je .L1ba4b0
	mov rsi, qword ptr [r13 + 8*rcx]
	cmp qword ptr [rbx + 8*rdx], rsi
	jae .L1ba4a3
	inc rdx
	jmp .L1ba48e
.L1ba4a3:
	je .L1ba477
	cmp r15d, 22
	je .L1ba477
	mov r14d, edx
	jmp .L1ba4b9
.L1ba4b0:
	push 22
	pop rdx
	cmp r15d, 22
	je .L1ba46a
.L1ba4b9:
	movsxd rsi, r15d
	movsxd rdx, r14d
.L1ba4bf:
	cmp rsi, rdx
	jle .L1ba4d2
	mov rdi, qword ptr [rbx + 8*rsi - 8]
	mov qword ptr [rbx + 8*rsi], rdi
	dec rsi
	jmp .L1ba4bf
.L1ba4d2:
	mov rcx, qword ptr [r13 + 8*rcx]
	inc r15d
	mov qword ptr [rbx + 8*rdx], rcx
	mov edx, r15d
	jmp .L1ba46a
.L1ba4e3:
	mov eax, r15d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size collect_item_part_keys, . - collect_item_part_keys
.endif

// Decodes one packed part entry and returns the next position.
.ifndef FROM_C_parse_packed_part
	.section .text.parse_packed_part,"ax",@progbits
	.globl parse_packed_part
	.type parse_packed_part,@function
parse_packed_part:
	movzx ecx, byte ptr [rdi + 1]
	movzx eax, byte ptr [rdi]
	mov edx, ecx
	and edx, 15
	shl edx, 8
	or edx, eax
	mov eax, 772
	bextr eax, ecx, eax
	mov dword ptr [rsi], edx
	lea rdx, [rdi + 2]
	mov dword ptr [rsi + 4], eax
	lea rax, [rdi + 6]
	mov qword ptr [rsi + 8], rdx
	test cl, cl
	js .L1ba526
	ret
.L1ba526:
	movzx ecx, word ptr [rax + 8]
	mov word ptr [rsi + 24], cx
	mov rax, qword ptr [rax]
	mov qword ptr [rsi + 16], rax
	mov eax, dword ptr [rdi + 16]
	add rdi, 20
	mov dword ptr [rsi + 26], eax
	mov rax, rdi
	ret
	.size parse_packed_part, . - parse_packed_part
.endif

// Creates a small texture and converts its pixel data into it.
.ifndef FROM_C_create_atlas_texture
	.section .text.create_atlas_texture,"ax",@progbits
	.globl create_atlas_texture
	.type create_atlas_texture,@function
create_atlas_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14d, ecx
	mov r15d, edx
	mov r13, rsi
	test rsi, rsi
	je .L1bc1e0
.L1bc14a:
	lea rdx, [rbp - 72]
	xor ebx, ebx
	mov dword ptr [rbp - 48], r9d
	mov qword ptr [rbp - 56], r8
	mov qword ptr [rbp - 64], rdi
	mov dword ptr [rdx], r15d
	mov dword ptr [rdx + 4], r14d
	push 1
	pop rdi
	mov eax, GAME_CODE_92E1900
	mov esi, edi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	test rax, rax
	je .L1bc1d7
	mov r12, rax
	mov rax, qword ptr [rax + 56]
	test rax, rax
	je .L1bc1cb
	mov rbx, qword ptr [rax + 24]
	test rbx, rbx
	je .L1bc1cb
	cmp dword ptr [rax], r15d
	jne .L1bc1cb
	cmp dword ptr [rax + 4], r14d
	jne .L1bc1cb
	mov r8, qword ptr [rax + 8]
	lea r10d, [4*r15]
	cmp r8, r10
	jb .L1bc1cb
	test r13, r13
	jne .L1bc1bb
	mov rcx, r8
	shr rcx, 32
	jne .L1bc1cb
.L1bc1bb:
	mov esi, r14d
	mov rdx, r8
	imul rdx, rsi
	cmp qword ptr [rax + 16], rdx
	jae .L1bc22f
.L1bc1cb:
	mov rax, qword ptr [r12]
	mov rdi, r12
	call qword ptr [rax + 24]
	xor ebx, ebx
.L1bc1d7:
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rax], rbx
	jmp .L1bc220
.L1bc1e0:
	test r8, r8
	je .L1bc21c
	mov eax, 128
	mov ecx, 128
	sub ecx, r14d
	sub eax, r15d
	or eax, ecx
	cmp eax, 127
	ja .L1bc21c
	mov eax, r14d
	imul eax, r15d
	cmp eax, 4097
	setb cl
	shl eax, 2
	cmp r9d, eax
	sete al
	test cl, al
	jne .L1bc14a
.L1bc21c:
	and qword ptr [rdi], 0
.L1bc220:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1bc22f:
	mov r9, qword ptr [rbp - 56]
	test r13, r13
	sete al
	test r9, r9
	sete cl
	or cl, al
	jne .L1bc26a
	mov esi, r14d
	mov ecx, dword ptr [rbp - 48]
	mov rdi, rbx
	mov rdx, r9
	mov qword ptr [rbp - 48], r8
	imul esi, r15d
	call decode_compressed_bytes
	mov r8, qword ptr [rbp - 48]
	test eax, eax
	je .L1bc1cb
	jmp .L1bc278
.L1bc26a:
	test r13, r13
	je .L1bc2e8
	test r9, r9
	je .L1bc320
.L1bc278:
	mov ecx, r14d
	mov eax, r15d
	mov edx, r14d
	imul ecx, r15d
	lea rax, [4*rax - 4]
	dec ecx
.L1bc28f:
	sub edx, 1
	jb .L1bc331
	mov esi, edx
	mov edi, ecx
	mov r11, rax
	imul rsi, r8
	add rsi, rbx
.L1bc2a6:
	cmp r11, -4
	je .L1bc2e3
	mov r9d, edi
	dec edi
	movzx r9d, byte ptr [rbx + r9]
	mov r10d, r9d
	and r9d, 15
	shr r10d, 4
	imul r9d, r9d, 285212672
	imul r10d, r10d, 1118481
	or r9d, r10d
	mov r10d, r11d
	add r11, -4
	and r10d, -4
	mov dword ptr [rsi + r10], r9d
	jmp .L1bc2a6
.L1bc2e3:
	sub ecx, r15d
	jmp .L1bc28f
.L1bc2e8:
	xor r14d, r14d
	mov qword ptr [rbp - 48], r8
.L1bc2ef:
	sub rsi, 1
	jb .L1bc358
	mov r13, rsi
	mov esi, r14d
	mov rdi, rbx
	mov rdx, r10
	mov r15, r10
	add rsi, r9
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x2a,0x3d,0xe4,0xff
.else
	.byte 0x67,0xe8,0xdd,0x38,0xe4,0xff
.endif
	add rbx, qword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 56]
	mov rsi, r13
	mov r10, r15
	add r14d, r15d
	jmp .L1bc2ef
.L1bc320:
	mov rdi, rbx
	xor esi, esi
	mov rbx, r8
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xd2,0x3c,0xe4,0xff
.else
	.byte 0x67,0xe8,0x85,0x38,0xe4,0xff
.endif
	mov r8, rbx
.L1bc331:
	xor eax, eax
	lock
	cmpxchg qword ptr [r13], r12
	jne .L1bc341
	lock
	inc dword ptr [r12 + 8]
.L1bc341:
	lea rdi, [rip + aAtlasImageUxUX]
	mov esi, r15d
	mov edx, r14d
	mov rcx, r12
	xor eax, eax
	call write_log_line
.L1bc358:
	mov rbx, r12
	jmp .L1bc1d7
	.size create_atlas_texture, . - create_atlas_texture
.endif

// Returns the buffer of one of the picture slots.
.ifndef FROM_C_get_picture_slot_buffer
	.section .text.get_picture_slot_buffer,"ax",@progbits
	.globl get_picture_slot_buffer
	.type get_picture_slot_buffer,@function
get_picture_slot_buffer:
	cmp edi, 2
	je .L1bc36e
	test edi, edi
	jne .L1bc376
	jmp get_helper_picture_buffer
.L1bc36e:
	mov rax, qword ptr [rip + long_2fe590]
	ret
.L1bc376:
	mov rax, qword ptr [rip + picture_slot_memory]
	test rax, rax
	je .L1bc39a
	cmp edi, 1
	je .L1bc399
	movsxd rcx, edi
	imul rcx, rcx, 152
	lea rax, [rax + rcx + 143056]
.L1bc399:
	ret
.L1bc39a:
	xor eax, eax
	ret
	.size get_picture_slot_buffer, . - get_picture_slot_buffer
.endif

// Expands 6 bit palette indices into RGBA pixels.
.ifndef FROM_C_decode_indexed_picture
	.section .text.decode_indexed_picture,"ax",@progbits
	.globl decode_indexed_picture
	.type decode_indexed_picture,@function
decode_indexed_picture:
	push rbx
	xor eax, eax
	test edx, edx
	lea rdx, [rip + pictures_data_2c0d30]
	lea rcx, [rip + pictures_data_2c0c70]
	cmove rcx, rdx
	mov edx, 12288
	cmove rdx, rax
	add rdx, qword ptr [rip + long_2ff720]
	xor r8d, r8d
.L1bc45e:
	cmp r8d, 16384
	je .L1bc4da
	mov r9d, r8d
	mov r11d, eax
	add eax, 4
	shr r9d, 2
	and r11d, 508
	lea r9, [r9 + 2*r9]
	movzx r10d, word ptr [rdx + r9]
	movzx r9d, byte ptr [rdx + r9 + 2]
	shl r9d, 16
	or r9d, r10d
	mov r10d, r8d
	and r10b, 3
	movzx r10d, r10b
	imul r10d, r10d, 6
	shrx r9d, r9d, r10d
	mov r10d, r8d
	inc r8d
	and r9d, 63
	shr r10d, 7
	lea r9, [r9 + 2*r9]
	imul r10, rsi
	movzx ebx, word ptr [rcx + r9]
	add r10, rdi
	mov word ptr [r11 + r10], bx
	mov r9b, byte ptr [rcx + r9 + 2]
	mov byte ptr [r11 + r10 + 2], r9b
	mov byte ptr [r11 + r10 + 3], -1
	jmp .L1bc45e
.L1bc4da:
	pop rbx
	ret
	.size decode_indexed_picture, . - decode_indexed_picture
.endif

// Decodes Huffman coded run and back reference data.
.ifndef FROM_C_decode_compressed_bytes
	.section .text.decode_compressed_bytes,"ax",@progbits
	.globl decode_compressed_bytes
	.type decode_compressed_bytes,@function
decode_compressed_bytes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	lea rax, [rbp - 44]
	mov r14, rdx
	mov r12, rdi
	xor r13d, r13d
	mov dword ptr [rbp - 48], ecx
	mov dword ptr [rbp - 60], esi
	and dword ptr [rax], 0
.L1bc503:
	mov ebx, dword ptr [rbp - 60]
	sub ebx, r13d
	jbe .L1bc5e8
	mov esi, dword ptr [rbp - 48]
	mov rdi, r14
	lea rdx, [rbp - 44]
	xor ecx, ecx
	mov dword ptr [rbp - 52], 0
	call decode_huffman_symbol
	lea ecx, [rax - 124]
	lea r15d, [rax + 1]
	cmp eax, 128
	cmovae r15d, ecx
	cmp eax, 255
	ja .L1bc5fc
	cmp r15d, ebx
	ja .L1bc5fc
	cmp eax, 127
	ja .L1bc581
	mov ebx, dword ptr [rbp - 48]
.L1bc553:
	sub r15d, 1
	jb .L1bc503
	mov rdi, r14
	mov esi, ebx
	lea rdx, [rbp - 44]
	push 1
	pop rcx
	call decode_huffman_symbol
	cmp eax, 255
	ja .L1bc5fc
	mov ecx, r13d
	inc r13d
	mov byte ptr [r12 + rcx], al
	jmp .L1bc553
.L1bc581:
	mov ebx, dword ptr [rbp - 48]
	mov rdi, r14
	lea rdx, [rbp - 44]
	mov esi, ebx
	push 2
	pop rcx
	call decode_huffman_symbol
	mov dword ptr [rbp - 56], eax
	mov rdi, r14
	mov esi, ebx
	lea rdx, [rbp - 44]
	push 3
	pop rcx
	call decode_huffman_symbol
	mov ecx, dword ptr [rbp - 56]
	cmp ecx, 255
	ja .L1bc5fc
	cmp eax, 255
	ja .L1bc5fc
	shl eax, 8
	or eax, ecx
	lea ecx, [rax - 1]
	cmp ecx, r13d
	jae .L1bc5fc
	neg eax
.L1bc5ca:
	sub r15d, 1
	jb .L1bc503
	lea ecx, [rax + r13]
	mov edx, r13d
	inc r13d
	mov cl, byte ptr [r12 + rcx]
	mov byte ptr [r12 + rdx], cl
	jmp .L1bc5ca
.L1bc5e8:
	mov eax, dword ptr [rbp - 44]
	xor ecx, ecx
	add eax, 7
	shr eax, 3
	cmp eax, dword ptr [rbp - 48]
	sete cl
	mov dword ptr [rbp - 52], ecx
.L1bc5fc:
	mov eax, dword ptr [rbp - 52]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size decode_compressed_bytes, . - decode_compressed_bytes
.endif

// Reads bits until one Huffman symbol is complete.
.ifndef FROM_C_decode_huffman_symbol
	.section .text.decode_huffman_symbol,"ax",@progbits
	.globl decode_huffman_symbol
	.type decode_huffman_symbol,@function
decode_huffman_symbol:
	mov eax, ecx
	mov ecx, dword ptr [rdx]
	lea r8, [rip + pictures_data_2bf310]
	or eax, 256
.L1bc61e:
	mov r9d, ecx
	shr r9d, 3
	cmp r9d, esi
	jae .L1bc65d
	movzx r9d, byte ptr [rdi + r9]
	mov r10d, ecx
	mov eax, eax
	inc ecx
	not r10b
	lea rax, [r8 + 4*rax]
	and r10b, 7
	shrx r9d, r9d, r10d
	and r9d, 1
	movzx eax, word ptr [rax + 2*r9 - 1024]
	mov dword ptr [rdx], ecx
	cmp eax, 255
	ja .L1bc61e
	ret
.L1bc65d:
	mov eax, 256
	ret
	.size decode_huffman_symbol, . - decode_huffman_symbol
.endif

// Returns the picture area in the helper's shared memory.
.ifndef FROM_C_get_helper_picture_buffer
	.section .text.get_helper_picture_buffer,"ax",@progbits
	.globl get_helper_picture_buffer
	.type get_helper_picture_buffer,@function
get_helper_picture_buffer:
	movabs rax, 627065227264
	mov rcx, qword ptr [rax]
	lea rax, [rcx + 16128]
	test rcx, rcx
	cmove rax, rcx
	ret
	.size get_helper_picture_buffer, . - get_helper_picture_buffer
.endif

// Checks a picture block's magic, size and pitch.
.ifndef FROM_C_is_valid_picture_header
	.section .text.is_valid_picture_header,"ax",@progbits
	.globl is_valid_picture_header
	.type is_valid_picture_header,@function
is_valid_picture_header:
	xor eax, eax
	cmp dword ptr [rdi], 1396852311
	jne .L1bc6e4
	cmp dword ptr [rdi + 4], 1
	jne .L1bc6e4
	mov ecx, dword ptr [rdi + 24]
	test ecx, ecx
	sete dl
	or cl, dl
	test cl, 1
	jne .L1bc6e4
	movzx edx, word ptr [rdi + 28]
	test edx, edx
	je .L1bc6e4
	movzx ecx, word ptr [rdi + 30]
	cmp dx, 2049
	setae r8b
	lea r9d, [rcx - 1]
	cmp r9w, 2048
	setae r9b
	or r9b, r8b
	jne .L1bc6e4
	mov edi, dword ptr [rdi + 32]
	test dil, 3
	jne .L1bc6e4
	shl edx, 2
	cmp edi, edx
	jb .L1bc6e4
	imul rdi, rcx
	mov ecx, esi
	xor eax, eax
	cmp rdi, rcx
	setbe al
.L1bc6e4:
	ret
	.size is_valid_picture_header, . - is_valid_picture_header
.endif

// Returns the pixel data of a 64 by 64 image and its pitch.
.ifndef FROM_C_get_icon_pixels
	.section .text.get_icon_pixels,"ax",@progbits
	.globl get_icon_pixels
	.type get_icon_pixels,@function
get_icon_pixels:
	test rdi, rdi
	je .L1bdf6d
	mov rcx, qword ptr [rdi + 56]
	test rcx, rcx
	je .L1bdf6d
	mov rdx, qword ptr [rcx + 8]
	mov rax, qword ptr [rcx + 24]
	mov qword ptr [rsi], rdx
	test rax, rax
	je .L1bdf71
	cmp dword ptr [rcx], 64
	jne .L1bdf71
	cmp dword ptr [rcx + 4], 64
	sete sil
	cmp rdx, 256
	setae dil
	and dil, sil
	cmp dil, 1
	jne .L1bdf71
	shl rdx, 6
	xor esi, esi
	cmp qword ptr [rcx + 16], rdx
	cmovb rax, rsi
	ret
.L1bdf6d:
	and qword ptr [rsi], 0
.L1bdf71:
	xor eax, eax
	ret
	.size get_icon_pixels, . - get_icon_pixels
.endif

// Copies a stored 64 by 64 icon into a pitched buffer.
.ifndef FROM_C_copy_icon_to_texture
	.section .text.copy_icon_to_texture,"ax",@progbits
	.globl copy_icon_to_texture
	.type copy_icon_to_texture,@function
copy_icon_to_texture:
	mov rcx, qword ptr [rip + shared_helper_state]
	mov edx, edx
	mov rax, rsi
	mov r8, rdi
	xor r9d, r9d
	shl rdx, 14
	lea rdx, [rcx + rdx + 49948]
.L1bdf92:
	cmp r9, 16384
	je .L1bdfb5
	lea rsi, [rdx + r9]
	mov rdi, r8
	mov ecx, 256
	add r8, rax
	add r9, 256
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	jmp .L1bdf92
.L1bdfb5:
	ret
	.size copy_icon_to_texture, . - copy_icon_to_texture
.endif

// Unsure: stores a new target value and resets the pending one.
.ifndef FROM_C_set_preview_target
	.section .text.set_preview_target,"ax",@progbits
	.globl set_preview_target
	.type set_preview_target,@function
set_preview_target:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rip + long_2ff780], 0
	mov ebx, edi
	je .L1be0ac
	cmp dword ptr [rip + teleport_state], 0
	jne .L1be0a5
	call stop_held_native_effect
	call get_game_timer_value
.L1be0a5:
	and dword ptr [rip + long_2ff780], 0
.L1be0ac:
	and dword ptr [rip + int_2ecea0], 0
	mov dword ptr [rip + long_2ff778], ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size set_preview_target, . - set_preview_target
.endif

// Unsure: checks the entity still matches the stored one.
.ifndef FROM_C_is_same_preview_target
	.section .text.is_same_preview_target,"ax",@progbits
	.globl is_same_preview_target
	.type is_same_preview_target,@function
is_same_preview_target:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rsi, [rbp - 16]
	call get_ped_vehicle
	mov ecx, dword ptr [rip + data_2eaa80]
	test rax, rax
	je .L1be104
	xor eax, eax
	test ecx, ecx
	je .L1be10d
	cmp ecx, dword ptr [rip + int_2ff764]
	jne .L1be10d
	mov rax, qword ptr [rbp - 16]
	cmp rax, qword ptr [rip + long_2ff740]
	jne .L1be10b
	mov rax, qword ptr [rbp - 8]
	cmp rax, qword ptr [rip + long_2ff748]
	jmp .L1be106
.L1be104:
	test ecx, ecx
.L1be106:
	sete al
	jmp .L1be10d
.L1be10b:
	xor eax, eax
.L1be10d:
	movzx eax, al
	add rsp, 16
	pop rbp
	ret
	.size is_same_preview_target, . - is_same_preview_target
.endif

// Frees the resource held by a record and zeroes it.
.ifndef FROM_C_release_preview_record
	.section .text.release_preview_record,"ax",@progbits
	.globl release_preview_record
	.type release_preview_record,@function
release_preview_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rdi + 32], 0
	mov rbx, rdi
	je .L1be235
	call is_blip_pool_ready
	test eax, eax
	je .L1be235
	mov edi, dword ptr [rbx + 32]
	call has_waypoint
	test eax, eax
	je .L1be235
	mov edi, dword ptr [rbx + 32]
	call remove_or_refresh_blip
.L1be235:
	and qword ptr [rbx + 64], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
	add rsp, 8
	pop rbx
	pop rbp
	vzeroupper
	ret
	.size release_preview_record, . - release_preview_record
.endif

// Creates a tinted sprite that holds a game image in several loaders.
.ifndef FROM_C_create_emblem_sprite
	.section .text.create_emblem_sprite,"ax",@progbits
	.globl create_emblem_sprite
	.type create_emblem_sprite,@function
create_emblem_sprite:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 408
	movabs r15, 627065227264
	mov rbx, rdi
	cmp qword ptr [r15], 0
	je .L1d08ad
	mov r14d, 32768
	add r14, qword ptr [r15]
	jmp .L1d08b0
.L1d08ad:
	xor r14d, r14d
.L1d08b0:
	cmp dword ptr [rip + is_flash_menu_ready], 0
	je .L1d0adb
	test r14, r14
	je .L1d0adb
	movabs rax, 3624362321986277447
	cmp qword ptr [r14], rax
	jne .L1d08e6
	mov rax, qword ptr [r14 + 8]
	cmp rax, qword ptr [r15 + 2056]
	je .L1d0adb
.L1d08e6:
	mov edx, 2808
	mov rdi, r14
	xor esi, esi
	call memset
	push 36
	pop rdi
	call get_shifted_accent_color
	vmovd xmm0, eax
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0xef,0x3c,0x07,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0xd8,0x3c,0x07,0x00
.endif
	mov ecx, eax
	mov edx, 255
	lea r12, [r14 + 112]
	shr ecx, 8
	and eax, edx
	mov rdi, r12
	and ecx, edx
	vpsrld xmm0, xmm0, 16
	vpinsrd xmm0, xmm0, ecx, 1
	vcvtdq2pd xmm0, xmm0
	vdivpd xmm0, xmm0, xmm1
	vmovapd xmmword ptr [rbp - 64], xmm0
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + long_2445f8]
	vmovsd qword ptr [rbp - 48], xmm0
	call clear_flash_value
	lea rdx, [rip + aFlashDisplaySp]
	mov eax, GAME_CODE_214F9B0
	mov rdi, rbx
	mov rsi, r12
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	test al, al
	je .L1d0adb
	lea rsi, [r15 + 2072]
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, rbx
	mov rcx, r12
	call invoke_flash_method
	lea r12, [rbp - 448]
	xor r15d, r15d
.L1d0997:
	cmp r15, 8
	je .L1d09cf
	cmp r15, 2
	ja .L1d09ac
	vmovsd xmm0, qword ptr [rbp + 8*r15 - 64]
	jmp .L1d09be
.L1d09ac:
	vmovsd xmm0, qword ptr [rip + long_243370]
	cmp r15, 3
	je .L1d09be
	vxorpd xmm0, xmm0, xmm0
.L1d09be:
	mov rdi, r12
	call set_flash_number
	inc r15
	add r12, 48
	jmp .L1d0997
.L1d09cf:
	lea r12, [r14 + 304]
	mov rdi, r12
	call clear_flash_value
	lea r15, [r14 + 208]
	mov rdi, r15
	call clear_flash_value
	lea rdx, [rip + aFlashGeomColor]
	lea rcx, [rbp - 448]
	push 8
	pop r8
	mov eax, GAME_CODE_214F9B0
	mov rdi, rbx
	mov rsi, r12
	xor r9d, r9d
	call rax
	test al, al
	je .L1d0a42
	lea rdx, [rip + aTransform]
	mov rdi, rbx
	lea rsi, [r14 + 112]
	mov rcx, r15
	call get_flash_member
	test eax, eax
	je .L1d0a42
	lea rdx, [rip + aColortransform]
	mov rdi, rbx
	mov rsi, r15
	mov rcx, r12
	call set_flash_member
.L1d0a42:
	lea rsi, [r14 + 16]
	lea rdx, [rip + aImg84862247165]
	mov rdi, rbx
	call create_url_request
	mov r15d, 400
	lea r12, [rip + aFlashDisplayLo]
.L1d0a62:
	cmp r15, 2224
	je .L1d0ab9
	lea r13, [r14 + r15]
	mov rdi, rbx
	mov rdx, r12
	mov rsi, r13
	call create_flash_object
	test eax, eax
	je .L1d0ab3
	mov rdi, rbx
	mov rsi, r13
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	xor r8d, r8d
	call set_flash_property
	mov rdi, rbx
	lea rsi, [r14 + 112]
	lea rdx, [rip + aAddchild]
	mov rcx, r13
	push 1
	pop r8
	call invoke_flash_method
.L1d0ab3:
	add r15, 48
	jmp .L1d0a62
.L1d0ab9:
	movabs rax, 627065227264
	movabs rcx, 3624362321986277447
	mov rax, qword ptr [rax + 2056]
	mov qword ptr [r14 + 8], rax
	mov qword ptr [r14], rcx
.L1d0adb:
	add rsp, 408
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_emblem_sprite, . - create_emblem_sprite
.endif

// Loads, shows and unloads pictures in a pool of Flash loader slots.
.ifndef FROM_C_update_picture_loaders
	.section .text.update_picture_loaders,"ax",@progbits
	.globl update_picture_loaders
	.type update_picture_loaders,@function
update_picture_loaders:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov dword ptr [rbp - 84], esi
	movabs r15, 627065227264
	mov rbx, rdi
	mov r14, qword ptr [r15]
	cmp qword ptr [r15], 0
	je .L1d2ac7
	mov r12d, 14848
	add r12, qword ptr [r15]
	jmp .L1d2aca
.L1d2ac7:
	xor r12d, r12d
.L1d2aca:
	call advance_loader_texture_budget
	test r12, r12
	setne al
	test r14, r14
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1d3df4
	movabs rax, 3552864306453825095
	cmp qword ptr [r14], rax
	jne .L1d3df4
	mov rcx, qword ptr [r14 + 8]
	cmp rcx, qword ptr [r15 + 2056]
	jne .L1d3df4
	mov rax, qword ptr [r12]
	movabs r13, 3550895102853793608
	mov qword ptr [rbp - 96], rbx
	mov qword ptr [rbp - 152], r14
	mov qword ptr [rbp - 56], r12
	cmp rax, r13
	jne .L1d2b37
	cmp qword ptr [r12 + 8], rcx
	je .L1d2cae
.L1d2b37:
	mov r14, qword ptr [rbp - 96]
	xor ebx, ebx
.L1d2b3d:
	cmp rax, r13
	jne .L1d2b8d
	cmp rbx, 2
	jae .L1d2b8d
	mov rdi, qword ptr [r12 + 8*rbx + 160]
	test rdi, rdi
	je .L1d2b5a
	call call_object_method_24
.L1d2b5a:
	cmp qword ptr [r12 + 8*rbx + 176], 0
	je .L1d2b72
	mov rdi, qword ptr [r12 + 8*rbx + 176]
	call call_object_method_24
.L1d2b72:
	mov rdi, qword ptr [r12 + 8*rbx + 424]
	test rdi, rdi
	je .L1d2b84
	call call_object_method_24
.L1d2b84:
	mov rax, qword ptr [r12]
	inc rbx
	jmp .L1d2b3d
.L1d2b8d:
	mov ecx, 464
	xor eax, eax
	mov rdi, r12
	lea rbx, [r12 + 272]
	lea rsi, [rip + aImg00]
	rep stosb byte ptr es:[rdi], al
	mov rdi, rbx
	call append_string
	lea rsi, [r12 + 16]
	mov rdi, r14
	mov rdx, rbx
	call create_url_request
	test eax, eax
	je .L1d2c61
	mov rcx, qword ptr [rbp - 152]
	mov rax, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 96]
	xor r12d, r12d
	lea r13, [rcx + 352]
	lea rbx, [rax + 64]
	lea rax, [r13 + 240]
	add r13, 192
	mov qword ptr [rbp - 136], rax
.L1d2bfa:
	cmp r12, 2
	je .L1d2c61
	mov rdi, r14
	mov rsi, rbx
	lea rdx, [rip + aFlashDisplayLo]
	call create_flash_object
	test eax, eax
	je .L1d2c54
	mov rdi, r14
	mov rsi, rbx
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	xor r8d, r8d
	call set_flash_property
	mov rsi, qword ptr [rbp - 136]
	test r12, r12
	mov rdi, r14
	lea rdx, [rip + aAddchild]
	mov rcx, rbx
	cmove rsi, r13
	push 1
	pop r8
	call invoke_flash_method
	jmp .L1d2c58
.L1d2c54:
	and dword ptr [rbx + 24], 0
.L1d2c58:
	inc r12
	add rbx, 48
	jmp .L1d2bfa
.L1d2c61:
	mov rax, qword ptr [r15 + 2056]
	mov r12, qword ptr [rbp - 56]
	xor esi, esi
	lea rdi, [rip + aHpLoadersDD]
	mov qword ptr [r12 + 8], rax
	movabs rax, 3550895102853793608
	mov qword ptr [r12], rax
	cmp dword ptr [r12 + 88], 0
	setne sil
	xor edx, edx
	cmp dword ptr [r12 + 136], 0
	setne dl
	xor eax, eax
	call write_log_line
	mov r14, qword ptr [rbp - 152]
.L1d2cae:
	mov rbx, qword ptr [rbp - 96]
	lea rax, [r12 + 328]
	lea r12, [r14 + 352]
	xor r13d, r13d
	lea rcx, [r12 + 240]
	add r12, 192
	mov r14, rax
	mov qword ptr [rbp - 160], rax
	mov qword ptr [rbp - 136], rcx
.L1d2ce4:
	cmp r13, 2
	je .L1d2d4d
	cmp dword ptr [r14 + 24], 0
	jne .L1d2d44
	mov rdi, qword ptr [rbp - 96]
	mov rsi, r14
	lea rdx, [rip + aFlashDisplayLo]
	call create_flash_object
	test eax, eax
	je .L1d2d44
	mov rdi, rbx
	mov rsi, r14
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	xor r8d, r8d
	call set_flash_property
	mov rsi, qword ptr [rbp - 136]
	test r13, r13
	mov rdi, rbx
	lea rdx, [rip + aAddchild]
	mov rcx, r14
	cmove rsi, r12
	push 1
	pop r8
	call invoke_flash_method
.L1d2d44:
	inc r13
	add r14, 48
	jmp .L1d2ce4
.L1d2d4d:
	mov eax, dword ptr [rip + header_picture_override]
	mov ecx, dword ptr [rip + is_menu_in_alternate_style]
	cmp dword ptr [rbp - 84], 0
	mov r14, qword ptr [rbp - 152]
	mov r12, qword ptr [rbp - 56]
	je .L1d2d72
	cmp eax, ecx
	jne .L1d3df4
.L1d2d72:
	mov eax, dword ptr [rip + header_picture_index]
	mov dword ptr [rbp - 172], eax
	test eax, eax
	jne .L1d2d9c
	xor edi, edi
	call is_picture_slot_available
	mov ebx, eax
	push 1
	pop rdi
	call is_picture_slot_available
	lea eax, [rbx + 2*rax]
	mov dword ptr [rip + pictures_int_2f52fc], eax
.L1d2d9c:
	mov rax, qword ptr [rip + picture_loader_shared]
	push -1
	pop rcx
	mov dword ptr [rbp - 108], ecx
	test rax, rax
	je .L1d2dee
	xor edi, edi
	call is_shared_video_frame_valid
	test eax, eax
	jne .L1d2dcb
	push 1
	pop rdi
	call is_shared_video_frame_valid
	push -1
	pop rcx
	mov dword ptr [rbp - 108], ecx
	test eax, eax
	je .L1d2dee
.L1d2dcb:
	mov rax, qword ptr [rip + picture_loader_shared]
	mov eax, dword ptr [rax + 72]
	cmp dword ptr [rbp - 84], 0
	je .L1d2de6
	and eax, 1
	push -1
	pop rax
	mov dword ptr [rbp - 108], eax
	je .L1d2dee
.L1d2de6:
	call select_video_frame
	mov dword ptr [rbp - 108], eax
.L1d2dee:
	lea rcx, [r12 + 64]
	lea rax, [r14 + 928]
	lea rdx, [r14 + 640]
	add r14, 592
	mov qword ptr [rbp - 208], rcx
	lea rcx, [r12 + 424]
	mov qword ptr [rbp - 200], rax
	lea rax, [r12 + 208]
	mov qword ptr [rbp - 192], rdx
	mov qword ptr [rbp - 152], r14
	mov qword ptr [rbp - 256], rcx
	lea rcx, [r12 + 160]
	xor r12d, r12d
	mov qword ptr [rbp - 264], rax
	mov qword ptr [rbp - 248], rcx
.L1d2e54:
	cmp r12, 2
	je .L1d3de1
	mov qword ptr [rbp - 136], rax
	mov rax, qword ptr [rip + picture_loader_shared]
	mov qword ptr [rbp - 144], rax
	test rax, rax
	je .L1d2ea5
	mov rax, qword ptr [rip + picture_loader_shared]
	imul rcx, r12, 28
	mov edi, r12d
	lea rbx, [rax + rcx + 4120]
	call is_header_picture_usable
	mov cl, 1
	mov edi, r12d
	mov qword ptr [rbp - 80], rcx
	test eax, eax
	je .L1d2eb7
	mov r14b, 1
	jmp .L1d2eca
.L1d2ea5:
	mov qword ptr [rbp - 80], 0
	mov edi, r12d
	xor ebx, ebx
	xor r14d, r14d
	jmp .L1d2eca
.L1d2eb7:
	call is_helper_picture_ready
	mov r14d, eax
	mov edi, r12d
	mov qword ptr [rbp - 80], 0
.L1d2eca:
	mov dword ptr [rbp - 44], edi
	call is_theme_effect_enabled
	mov r13d, eax
	xor eax, eax
	mov qword ptr [rbp - 120], r14
	test r14b, r14b
	je .L1d2ee8
	mov edi, dword ptr [rbx + 8]
	call get_header_hue_shift
.L1d2ee8:
	mov dword ptr [rbp - 72], eax
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 64], rbx
	mov rbx, qword ptr [rax + 8*r12 + 176]
	movzx eax, byte ptr [rax + r12 + 204]
	cmp r13d, eax
	je .L1d2fbd
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rax + r12 + 204], r13b
	or dword ptr [r15 + 3372], -1
	cmp r12, 1
	push 5
	pop rax
	sbb rax, 0
	mov rcx, qword ptr [rbp - 200]
	imul r14, rax, 48
	cmp dword ptr [rcx + r14 + 24], 0
	je .L1d2fbd
	mov rax, qword ptr [rbp - 192]
	cmp dword ptr [rax + r14 + 24], 0
	je .L1d2fbd
	movabs r8, 4607182418800017408
	test r13d, r13d
	jne .L1d2f73
	xor eax, eax
	test r12, r12
	setne al
	lea edi, [rax + rax + 14]
	call get_theme_opacity
	vmovq r8, xmm0
.L1d2f73:
	mov rax, qword ptr [rbp - 200]
	mov r15, qword ptr [rbp - 96]
	lea rdx, [rip + aAlphamultiplie]
	lea r13, [rax + r14]
	add r14, qword ptr [rbp - 192]
	mov rdi, r15
	mov rsi, r13
	push 5
	pop rcx
	call set_flash_property
	mov rdi, r15
	mov rsi, r14
	lea rdx, [rip + aColortransform]
	mov rcx, r13
	call set_flash_member
	movabs r15, 627065227264
.L1d2fbd:
	imul rcx, r12, 48
	mov rax, qword ptr [rbp - 208]
	cmp dword ptr [rax + rcx + 24], 0
	mov qword ptr [rbp - 128], rcx
	je .L1d3c38
	mov r14, qword ptr [rbp - 56]
	cmp byte ptr [r14 + r12 + 452], 0
	je .L1d3079
	mov eax, 296
	mov cl, byte ptr [r14 + r12 + 454]
	cmp cl, byte ptr [r14 + r12 + 450]
	je .L1d3021
	mov rdi, qword ptr [r14 + 8*r12 + 424]
	test rdi, rdi
	je .L1d3013
	call call_object_method_24
.L1d3013:
	and qword ptr [r14 + 8*r12 + 424], 0
	mov eax, 440
.L1d3021:
	add rax, r14
	mov esi, dword ptr [rbp - 44]
	mov rdi, r14
	and dword ptr [rax + 4*r12], 0
	call free_loader_slot
.L1d3034:
	mov eax, dword ptr [r14 + 4*r12 + 196]
	test eax, eax
	je .L1d314f
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 121
	jb .L1d314f
	cmp byte ptr [r14 + r12 + 448], 0
	jne .L1d3069
	and dword ptr [r14 + 4*r12 + 296], 0
.L1d3069:
	mov esi, dword ptr [rbp - 44]
	mov rdi, r14
	call free_loader_slot
	jmp .L1d314f
.L1d3079:
	test rbx, rbx
	je .L1d3034
	cmp qword ptr [rbx + 16], 0
	je .L1d3034
	mov rax, rbx
	xor ecx, ecx
	lock
	cmpxchg qword ptr [r14 + 8*r12 + 176], rcx
	jne .L1d3034
	mov cl, byte ptr [r14 + r12 + 450]
	mov r13b, byte ptr [r14 + r12 + 454]
	mov r14, qword ptr [rbp - 256]
	cmp r13b, cl
	cmove r14, qword ptr [rbp - 248]
	mov rdi, qword ptr [r14 + 8*r12]
	test rdi, rdi
	je .L1d30d6
	mov r15d, ecx
	call call_object_method_24
	mov ecx, r15d
	movabs r15, 627065227264
.L1d30d6:
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [r14 + 8*r12], rbx
	mov byte ptr [rax + r12 + 448], 0
	and dword ptr [rax + 4*r12 + 196], 0
	cmp r13b, cl
	jne .L1d3126
	mov esi, dword ptr [rax + 4*r12 + 296]
	mov edi, dword ptr [rbp - 44]
	call find_theme_of_picture
	mov ecx, eax
	push -1
	pop rax
	test ecx, ecx
	je .L1d3119
	call is_theme_picture_override_on
	shl eax, 9
	or eax, dword ptr [rbp - 72]
.L1d3119:
	lea rcx, [rip + picture_slot_textures]
	mov dword ptr [rcx + 4*r12], eax
	jmp .L1d313e
.L1d3126:
	cmp dword ptr [rax + 4*r12 + 440], 0
	jne .L1d313e
	mov rdi, rbx
	call call_object_method_24
	and qword ptr [r14 + 8*r12], 0
.L1d313e:
	mov esi, dword ptr [rbp - 44]
	lea rdi, [rip + aHpSlotDTexture]
	xor eax, eax
	call write_log_line
.L1d314f:
	cmp qword ptr [rbp - 144], 0
	je .L1d31a5
	mov rbx, qword ptr [rbp - 64]
	mov eax, dword ptr [rbx + 12]
	test al, 1
	jne .L1d3188
	cmp byte ptr [rbp - 80], 0
	je .L1d3176
	mov edi, dword ptr [rbp - 44]
	call is_helper_picture_ready
	test eax, eax
	je .L1d3188
.L1d3176:
	mov eax, dword ptr [rbx + 12]
	mov rcx, qword ptr [rip + picture_loader_shared]
	imul rdx, r12, 20
	mov dword ptr [rcx + rdx + 40], eax
.L1d3188:
	mov eax, dword ptr [rip + header_picture_index]
	cmp dword ptr [rbp - 84], 0
	jne .L1d319c
	test eax, eax
	jne .L1d3c38
.L1d319c:
	mov rax, qword ptr [rbp - 64]
	mov esi, dword ptr [rax + 8]
	jmp .L1d31bb
.L1d31a5:
	xor esi, esi
	mov eax, dword ptr [rip + header_picture_index]
	cmp dword ptr [rbp - 84], 0
	jne .L1d31bb
	test eax, eax
	jne .L1d3c38
.L1d31bb:
	mov r14d, dword ptr [rbp - 44]
	mov edi, r14d
	call find_theme_of_picture
	test eax, eax
	je .L1d3242
	lea rcx, [rip + picture_loader_shared]
	mov dx, 2048
	mov esi, 2048
	mov edi, 65535
	mov r13, qword ptr [rbp - 56]
	movzx eax, word ptr [rcx + 2*r12 + 8]
	movzx ecx, word ptr [rcx + 2*r12 + 12]
	cmp ax, dx
	cmovae eax, esi
	and eax, edi
	cmp cx, dx
	cmovae ecx, esi
	xor edx, edx
	and ecx, edi
	test r12, r12
	sete dl
	shl edx, 19
	or edx, 327680
.L1d3211:
	mov esi, eax
	imul esi, ecx
	shl esi, 2
	cmp esi, edx
	jbe .L1d322b
	imul eax, eax, 7
	imul ecx, ecx, 7
	shr eax, 3
	shr ecx, 3
	jmp .L1d3211
.L1d322b:
	mov rsi, qword ptr [rbp - 64]
	movzx edx, word ptr [rsi + 16]
	cmp eax, edx
	jne .L1d324a
	movzx eax, word ptr [rsi + 18]
	cmp ecx, eax
	sete cl
	jmp .L1d324c
.L1d3242:
	mov r13, qword ptr [rbp - 56]
	mov cl, 1
	jmp .L1d324c
.L1d324a:
	xor ecx, ecx
.L1d324c:
	cmp dword ptr [rip + header_picture_index], 0
	je .L1d32e3
	cmp byte ptr [r13 + r12 + 206], 0
	je .L1d32e3
	mov rax, qword ptr [rbp - 80]
	and al, cl
	cmp al, 1
	jne .L1d3c38
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 128]
	cmp dword ptr [rax + rcx + 352], 0
	je .L1d3c38
	mov rax, qword ptr [rbp - 56]
	cmp dword ptr [rax + 4*r12 + 196], 0
	jne .L1d3c38
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 64]
	mov eax, dword ptr [rax + 4*r12 + 440]
	cmp eax, dword ptr [rcx + 8]
	jne .L1d32c3
	mov rax, qword ptr [rbp - 56]
	cmp qword ptr [rax + 8*r12 + 424], 0
	jne .L1d3c38
.L1d32c3:
	mov rax, qword ptr [rbp - 64]
	mov r8d, dword ptr [rax + 8]
	mov rdi, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 44]
	push 1
	pop rcx
	call load_picture_into_slot
	jmp .L1d3c38
.L1d32e3:
	mov dword ptr [rbp - 104], ecx
	cmp qword ptr [r13 + 8*r12 + 424], 0
	mov rax, qword ptr [rbp - 208]
	mov rcx, qword ptr [rbp - 128]
	lea rax, [rax + rcx]
	mov qword ptr [rbp - 168], rax
	je .L1d34b5
	mov edi, r14d
	call is_current_theme_video_ready
	test eax, eax
	je .L1d332b
	test r12, r12
	mov r14d, 3737825729
	mov eax, 3685898903
	cmove r14d, eax
	jmp .L1d333c
.L1d332b:
	mov esi, dword ptr [rip + is_menu_in_alternate_style]
	mov edi, r14d
	call get_theme_picture_id
	mov r14d, eax
.L1d333c:
	test r14d, r14d
	mov esi, dword ptr [r13 + 4*r12 + 440]
	setne al
	and al, byte ptr [rbp - 120]
	cmp al, 1
	jne .L1d3436
	cmp esi, r14d
	jne .L1d3436
	cmp dword ptr [r13 + 4*r12 + 196], 0
	mov rbx, qword ptr [r13 + 8*r12 + 160]
	mov r15d, dword ptr [rbp - 44]
	je .L1d3380
	mov rdi, r13
	mov esi, r15d
	call free_loader_slot
.L1d3380:
	cmp byte ptr [r13 + r12 + 450], 0
	mov rax, qword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 96]
	lea rdx, [rip + data_25812e]
	lea rsi, [rax + rcx]
	cmove rsi, qword ptr [rbp - 168]
	push 2
	pop rcx
	xor r8d, r8d
	call set_flash_property
	mov rax, qword ptr [r13 + 8*r12 + 424]
	vmovdqa ymm0, ymmword ptr [rip + pictures_block_244aa0]
	mov rcx, qword ptr [rbp - 264]
	mov edi, r15d
	mov esi, r14d
	mov qword ptr [r13 + 8*r12 + 160], rax
	mov eax, dword ptr [r13 + 4*r12 + 440]
	mov dword ptr [r13 + 4*r12 + 296], eax
	xor byte ptr [r13 + r12 + 450], 1
	mov rax, r12
	mov byte ptr [r13 + r12 + 206], 0
	shl rax, 5
	vmovdqu ymmword ptr [rcx + rax], ymm0
	vzeroupper
	call find_theme_of_picture
	mov ecx, eax
	push -1
	pop rax
	test ecx, ecx
	je .L1d3425
	call is_theme_picture_override_on
	shl eax, 9
	or eax, dword ptr [rbp - 72]
.L1d3425:
	mov r14d, dword ptr [rbp - 44]
	lea rcx, [rip + picture_slot_textures]
	mov dword ptr [rcx + 4*r12], eax
	jmp .L1d3461
.L1d3436:
	mov r14d, dword ptr [rbp - 44]
	mov edi, r14d
	call find_theme_of_picture
	cmp dword ptr [rbp - 84], 0
	je .L1d3459
	test eax, eax
	je .L1d3459
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 193
	je .L1d34b5
.L1d3459:
	mov rbx, qword ptr [r13 + 8*r12 + 424]
.L1d3461:
	cmp byte ptr [r13 + r12 + 450], 0
	mov rax, qword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 96]
	lea rdx, [rip + aUnload]
	lea rsi, [rax + rcx]
	cmovne rsi, qword ptr [rbp - 168]
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	test rbx, rbx
	je .L1d34a3
	mov rdi, rbx
	call call_object_method_24
.L1d34a3:
	and qword ptr [r13 + 8*r12 + 424], 0
	and dword ptr [r13 + 4*r12 + 440], 0
.L1d34b5:
	mov esi, dword ptr [r13 + 4*r12 + 296]
	mov edi, r14d
	call find_theme_of_picture
	mov ebx, dword ptr [rbp - 72]
	mov r15d, eax
	mov r14d, ebx
	test eax, eax
	je .L1d34e1
	call is_theme_picture_override_on
	mov r14d, eax
	shl r14d, 9
	or r14d, ebx
.L1d34e1:
	mov r13, qword ptr [r13 + 8*r12 + 160]
	xor esi, esi
	mov ecx, 0
	mov edx, 0
	test r13, r13
	je .L1d3508
	mov rax, qword ptr [r13 + 56]
	test rax, rax
	je .L1d3508
	mov ecx, dword ptr [rax]
	mov edx, dword ptr [rax + 4]
.L1d3508:
	cmp qword ptr [rbp - 144], 0
	je .L1d3519
	mov rax, qword ptr [rbp - 64]
	mov esi, dword ptr [rax + 12]
.L1d3519:
	mov eax, dword ptr [rbp - 104]
	and al, byte ptr [rbp - 80]
	mov dword ptr [rbp - 104], ecx
	cmp al, 1
	jne .L1d3539
	mov rax, qword ptr [rbp - 56]
	cmp dword ptr [rax + 4*r12 + 196], 0
	je .L1d367a
.L1d3539:
	mov rcx, qword ptr [rbp - 80]
	test r13, r13
	setne al
	and cl, al
	mov rbx, rcx
	cmp cl, 1
	jne .L1d3599
	mov edi, dword ptr [rbp - 44]
	mov dword ptr [rbp - 176], r15d
	mov r15d, r14d
	mov r14, r13
	mov dword ptr [rbp - 80], edx
	mov r13d, esi
	call is_shared_video_frame_valid
	mov esi, r13d
	mov r13, r14
	mov r14d, r15d
	mov r15d, dword ptr [rbp - 176]
	mov edx, dword ptr [rbp - 80]
	test eax, eax
	je .L1d3599
	mov rdi, qword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 108]
	mov ecx, dword ptr [rbp - 72]
	call bind_picture_to_loader_slot
	mov edx, dword ptr [rbp - 80]
	jmp .L1d370a
.L1d3599:
	test esi, esi
	setne al
	test sil, 1
	sete cl
	and cl, al
	and bl, cl
	cmp bl, 1
	jne .L1d370a
	test r15d, r15d
	jne .L1d35c8
	mov rax, qword ptr [rip + picture_loader_shared]
	imul rcx, r12, 20
	cmp esi, dword ptr [rax + rcx + 40]
	jne .L1d35d9
.L1d35c8:
	lea rax, [rip + picture_slot_textures]
	cmp dword ptr [rax + 4*r12], r14d
	je .L1d370a
.L1d35d9:
	mov rax, qword ptr [rbp - 64]
	movzx eax, word ptr [rax + 16]
	cmp dword ptr [rbp - 104], eax
	jne .L1d370a
	mov rax, qword ptr [rbp - 64]
	movzx eax, word ptr [rax + 18]
	cmp edx, eax
	jne .L1d370a
	mov r15d, dword ptr [rbp - 104]
	mov dword ptr [rbp - 80], esi
	mov rdi, r13
	lea rcx, [rbp - 180]
	mov ebx, edx
	mov esi, r15d
	call get_texture_data_buffer
	test rax, rax
	je .L1d3cbd
	mov rcx, qword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 180]
	mov edi, dword ptr [rbp - 44]
	mov rsi, rax
	mov r8d, ebx
	mov r9d, dword ptr [rcx + 4*r12 + 296]
	mov ecx, dword ptr [rbp - 72]
	mov dword ptr [rsp], ecx
	mov ecx, r15d
	call render_header_picture
	mov rax, qword ptr [rbp - 64]
	mov edx, ebx
	mov eax, dword ptr [rax + 12]
	mov esi, dword ptr [rbp - 80]
	cmp eax, esi
	jne .L1d370a
	mov rax, qword ptr [rip + picture_loader_shared]
	imul rcx, r12, 20
	mov dword ptr [rax + rcx + 40], esi
	lea rcx, [rip + picture_slot_textures]
	mov dword ptr [rcx + 4*r12], r14d
	jmp .L1d370a
.L1d367a:
	mov rax, qword ptr [rbp - 64]
	movzx eax, word ptr [rax + 16]
	cmp ecx, eax
	jne .L1d36ab
	mov rax, qword ptr [rbp - 64]
	movzx eax, word ptr [rax + 18]
	cmp edx, eax
	jne .L1d36ab
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 64]
	mov eax, dword ptr [rax + 4*r12 + 296]
	cmp eax, dword ptr [rcx + 8]
	je .L1d3539
.L1d36ab:
	mov rbx, qword ptr [rbp - 56]
	xor ecx, ecx
	cmp byte ptr [rbx + r12 + 206], 1
	jne .L1d36e9
	mov rax, qword ptr [rbp - 128]
	mov r14d, dword ptr [rbp - 44]
	mov r15d, edx
	cmp dword ptr [rbx + rax + 352], 0
	je .L1d36f0
	mov rax, qword ptr [rbp - 64]
	mov edi, r14d
	mov esi, dword ptr [rax + 8]
	call find_theme_of_picture
	xor ecx, ecx
	test eax, eax
	setne cl
	jmp .L1d36f0
.L1d36e9:
	mov r14d, dword ptr [rbp - 44]
	mov r15d, edx
.L1d36f0:
	mov rax, qword ptr [rbp - 64]
	mov rsi, rbx
	mov edx, r14d
	mov r8d, dword ptr [rax + 8]
	mov rdi, qword ptr [rbp - 96]
	call load_picture_into_slot
	mov edx, r15d
.L1d370a:
	cmp dword ptr [rip + header_picture_index], 0
	movabs r15, 627065227264
	jne .L1d3c38
	mov rsi, qword ptr [rbp - 56]
	mov eax, dword ptr [rsi + 4*r12 + 196]
	test eax, eax
	je .L1d375b
	cmp qword ptr [rbp - 144], 0
	je .L1d375b
	cmp byte ptr [rsi + r12 + 448], 0
	mov r13d, dword ptr [rbp - 44]
	jne .L1d375f
	mov rcx, qword ptr [rbp - 64]
	movzx edx, word ptr [rcx + 16]
	mov dword ptr [rbp - 104], edx
	movzx edx, word ptr [rcx + 18]
	jmp .L1d375f
.L1d375b:
	mov r13d, dword ptr [rbp - 44]
.L1d375f:
	test r12, r12
	je .L1d3773
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	setne cl
	mov dword ptr [rbp - 64], ecx
	jmp .L1d377a
.L1d3773:
	mov dword ptr [rbp - 64], 0
.L1d377a:
	cmp dword ptr [rbp - 84], 0
	setne cl
	and cl, byte ptr [rbp - 120]
	xor ebx, ebx
	cmp cl, 1
	jne .L1d37f2
	cmp dword ptr [rbp - 104], 0
	je .L1d37f2
	test edx, edx
	je .L1d37f2
	cmp qword ptr [rsi + 8*r12 + 160], 0
	je .L1d37a9
	test r12, r12
	jne .L1d37b7
	mov bl, 1
	jmp .L1d37f2
.L1d37a9:
	test eax, eax
	setne bl
	test r12, r12
	je .L1d37f2
	test eax, eax
	je .L1d37f2
.L1d37b7:
	cmp byte ptr [rbp - 64], 0
	je .L1d37d2
	vmovsd xmm0, qword ptr [rip + description_scroll_time]
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	seta bl
	jmp .L1d37f2
.L1d37d2:
	cmp dword ptr [r15 + 144], 0
	vmovsd xmm0, qword ptr [rip + menu_stage_scale]
	vxorpd xmm1, xmm1, xmm1
	setne al
	vucomisd xmm0, xmm1
	seta bl
	and bl, al
.L1d37f2:
	mov edi, r13d
	mov r14d, edx
	call is_current_theme_video_ready
	test eax, eax
	je .L1d3813
	test r12, r12
	mov eax, 3737825729
	mov ecx, 3685898903
	cmove eax, ecx
	jmp .L1d3829
.L1d3813:
	mov esi, dword ptr [rip + is_menu_in_alternate_style]
	mov edi, r13d
	call get_theme_picture_id
	push 1
	pop r13
	test eax, eax
	je .L1d383c
.L1d3829:
	mov rcx, qword ptr [rbp - 56]
	xor r13d, r13d
	cmp dword ptr [rcx + 4*r12 + 296], eax
	sete r13b
.L1d383c:
	test bl, bl
	mov eax, 0
	cmove r13d, eax
	test r13d, r13d
	je .L1d3b77
	cmp byte ptr [rbp - 64], 0
	lea rax, [rip + screen_stage_width]
	lea rcx, [rip + menu_left_edge]
	cmovne rax, rcx
	vmovsd xmm0, qword ptr [rax]
	vmovsd qword ptr [rbp - 240], xmm0
	je .L1d3886
	vmovsd xmm0, qword ptr [rip + menu_footer_height]
	vaddsd xmm0, xmm0, qword ptr [rip + data_2cb650]
	jmp .L1d38a7
.L1d3886:
	test r12, r12
	je .L1d389f
	mov edi, dword ptr [rip + menu_page_number]
	call get_visible_row_height_count
	mov edi, eax
	call get_row_top_position
	jmp .L1d38a7
.L1d389f:
	vmovsd xmm0, qword ptr [rip + data_2cb630]
.L1d38a7:
	vmovsd xmm2, qword ptr [rip + menu_panel_width]
	vmovsd xmm1, qword ptr [rip + screen_stage_height]
	cmp byte ptr [rbp - 64], 0
	vmovsd qword ptr [rbp - 232], xmm0
	vmovapd xmm0, xmm2
	jne .L1d38cd
	vmovapd xmm0, xmm1
.L1d38cd:
	mov eax, dword ptr [rbp - 104]
	vmovsd qword ptr [rbp - 80], xmm1
	vcvtsi2sd xmm1, xmm15, rax
	vdivsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rbp - 144], xmm1
	vmovsd qword ptr [rbp - 224], xmm0
	je .L1d3913
	vmovsd qword ptr [rbp - 72], xmm2
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rbp - 72]
	cmp eax, 52
	jne .L1d392b
	vmovsd xmm0, qword ptr [rip + long_2436b0]
	call scale_to_screen_pixels
	jmp .L1d392b
.L1d3913:
	xor eax, eax
	test r12, r12
	lea rcx, [rip + menu_pixel_scale]
	setne al
	shl eax, 4
	vmovsd xmm0, qword ptr [rax + rcx + 48]
.L1d392b:
	mov eax, r14d
	vcvtsi2sd xmm1, xmm15, rax
	vdivsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rbp - 216], xmm0
	call is_new_menu_style_active
	test eax, eax
	je .L1d3ae4
	call get_selected_theme_id
	cmp eax, 55
	jne .L1d3963
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1d3ae4
.L1d3963:
	mov r14d, dword ptr [rbp - 44]
	mov edi, r14d
	call is_video_header_enabled
	mov ebx, eax
	test eax, eax
	jne .L1d39a6
	mov edi, r14d
	xor esi, esi
	call get_theme_picture_id
	test eax, eax
	jne .L1d39a6
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_242090]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 80], xmm0
.L1d39a6:
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 72], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea r14, [rip + data_242090]
	sete cl
	vmovsd xmm0, qword ptr [r14 + 8*rcx]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 120], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovapd xmm2, xmm0
	test ebx, ebx
	je .L1d3a36
	vmovsd qword ptr [rbp - 104], xmm2
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	sete cl
	vmovsd xmm0, qword ptr [r14 + 8*rcx]
	call scale_to_screen_pixels
	vsubsd xmm0, xmm0, qword ptr [rbp - 80]
	vmovsd xmm2, qword ptr [rbp - 104]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	jmp .L1d3a3a
.L1d3a36:
	vxorpd xmm0, xmm0, xmm0
.L1d3a3a:
	vmovsd xmm1, qword ptr [rbp - 72]
	vsubsd xmm1, xmm1, qword ptr [rbp - 120]
	vsubsd xmm1, xmm1, xmm2
	vaddsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 240], xmm0
	test r12, r12
	je .L1d3abf
	call get_selected_theme_id
	cmp eax, 55
	jne .L1d3a70
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1d3cf9
.L1d3a70:
	vmovsd xmm0, qword ptr [rip + menu_first_row_position]
.L1d3a78:
	vmovsd qword ptr [rbp - 72], xmm0
	call get_drawn_row_count
	vmovsd xmm1, qword ptr [rbp - 72]
	vcvtsi2sd xmm0, xmm15, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0xbc,0x7b,0x0f,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x55,0x77,0x0f,0x00
.endif
	vmovsd qword ptr [rbp - 72], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1d3ab0
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1d3d47
.L1d3ab0:
	vmovsd xmm0, qword ptr [rip + menu_row_top_offset]
.L1d3ab8:
	vaddsd xmm0, xmm0, qword ptr [rbp - 72]
	jmp .L1d3ac7
.L1d3abf:
	vmovsd xmm0, qword ptr [rip + data_2cb630]
.L1d3ac7:
	vmovsd xmm1, qword ptr [rbp - 80]
	vdivsd xmm1, xmm1, qword ptr [rbp - 144]
	vmovsd qword ptr [rbp - 232], xmm0
	vmovsd qword ptr [rbp - 224], xmm1
.L1d3ae4:
	call get_selected_theme_id
	cmp eax, 55
	jne .L1d3afd
	mov eax, dword ptr [rbp - 44]
	or eax, dword ptr [rip + is_menu_in_alternate_style]
	je .L1d3c4b
.L1d3afd:
	mov rax, qword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 128]
	xor r14d, r14d
	lea rbx, [rax + rcx]
	mov rax, qword ptr [rbp - 136]
.L1d3b16:
	cmp r14, 32
	je .L1d3b77
	vmovsd xmm0, qword ptr [rbp + r14 - 240]
	vucomisd xmm0, qword ptr [rax + r14]
	jne .L1d3b30
	jnp .L1d3b71
.L1d3b30:
	mov rcx, qword ptr [rbp - 56]
	vmovsd qword ptr [rax + r14], xmm0
	lea rax, [rip + pointer_23fb00]
	mov rsi, rbx
	mov rdi, qword ptr [rbp - 96]
	vmovq r8, xmm0
	mov rdx, qword ptr [r14 + rax]
	cmp byte ptr [rcx + r12 + 450], 0
	cmove rsi, qword ptr [rbp - 168]
	push 5
	pop rcx
	call set_flash_property
	mov rax, qword ptr [rbp - 136]
.L1d3b71:
	add r14, 8
	jmp .L1d3b16
.L1d3b77:
	mov rax, qword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 64]
	movzx eax, byte ptr [rax + r12 + 206]
	movzx ebx, cl
	inc ebx
	test r13d, r13d
	cmove ebx, r13d
	cmp ebx, eax
	je .L1d3c38
	and cl, r13b
	jne .L1d3ba4
	cmp al, 2
	jne .L1d3bfa
.L1d3ba4:
	mov r14, qword ptr [rbp - 56]
	test cl, cl
	lea rsi, [r15 + 2072]
	mov rax, qword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 96]
	lea rdx, [rip + aAddchild]
	cmove rsi, qword ptr [rbp - 152]
	cmp byte ptr [r14 + r12 + 450], 0
	lea rcx, [rax + rcx]
	cmove rcx, qword ptr [rbp - 168]
	push 1
	pop r8
	call invoke_flash_method
	movzx eax, byte ptr [r14 + r12 + 206]
	cmp ebx, eax
	je .L1d3c38
.L1d3bfa:
	mov rax, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 128]
	add rsi, qword ptr [rbp - 160]
	mov rdi, qword ptr [rbp - 96]
	mov r8d, r13d
	lea rdx, [rip + data_25812e]
	mov byte ptr [rax + r12 + 206], bl
	cmp byte ptr [rax + r12 + 450], 0
	cmove rsi, qword ptr [rbp - 168]
	push 2
	pop rcx
	call set_flash_property
.L1d3c38:
	mov rax, qword ptr [rbp - 136]
	inc r12
	add rax, 32
	jmp .L1d2e54
.L1d3c4b:
	xor edi, edi
	call is_video_header_enabled
	test eax, eax
	je .L1d3afd
	vmovsd xmm0, qword ptr [rip + pictures_long_243cd8]
	vmovsd xmm1, qword ptr [rip + screen_stage_height]
	vmulsd xmm0, xmm0, qword ptr [rip + menu_row_height]
	vdivsd xmm0, xmm0, qword ptr [rip + long_243f30]
	vucomisd xmm0, xmm1
	jbe .L1d3afd
	vsubsd xmm1, xmm1, xmm0
	vmulsd xmm1, xmm1, qword ptr [rip + long_2436a0]
	vdivsd xmm0, xmm0, qword ptr [rbp - 144]
	vcvttpd2dq xmm1, xmm1
	vcvtdq2pd xmm1, xmm1
	vaddsd xmm1, xmm1, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 240], xmm1
	vmovsd qword ptr [rbp - 224], xmm0
	jmp .L1d3afd
.L1d3cbd:
	cmp qword ptr [r13 + 16], 0
	mov edx, ebx
	je .L1d370a
	mov rdi, r13
	mov ebx, edx
	call call_object_method_24
	mov rax, qword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 44]
	lea rdi, [rip + aHpSlotDTexture_0]
	and qword ptr [rax + 8*r12 + 160], 0
	xor eax, eax
	call write_log_line
	mov edx, ebx
	jmp .L1d370a
.L1d3cf9:
	call get_selected_theme_id
	cmp eax, 55
	jne .L1d3d0c
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1d3d89
.L1d3d0c:
	vmovsd xmm0, qword ptr [rip + menu_top_position]
.L1d3d14:
	vmovsd qword ptr [rbp - 72], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1d3d30
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1d3dbb
.L1d3d30:
	call get_active_theme_id
	cmp eax, 48
	jne .L1d3d50
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	jmp .L1d3dc8
.L1d3d47:
	vxorpd xmm0, xmm0, xmm0
	jmp .L1d3ab8
.L1d3d50:
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rip + menu_header_height]
	cmp eax, 51
	jne .L1d3dc8
	vmovsd qword ptr [rbp - 120], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 120]
	vsubsd xmm1, xmm1, xmm0
	vmovsd qword ptr [rbp - 120], xmm1
	vmovsd xmm0, qword ptr [rbp - 120]
	jmp .L1d3dc8
.L1d3d89:
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rbp - 72], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1d3da9
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1d3dd2
.L1d3da9:
	vmovsd xmm0, qword ptr [rip + menu_row_height]
.L1d3db1:
	vaddsd xmm0, xmm0, qword ptr [rbp - 72]
	jmp .L1d3d14
.L1d3dbb:
	vmovsd xmm0, qword ptr [rip + long_2436b8]
	call scale_to_screen_pixels
.L1d3dc8:
	vaddsd xmm0, xmm0, qword ptr [rbp - 72]
	jmp .L1d3a78
.L1d3dd2:
	vmovsd xmm0, qword ptr [rip + long_242ac0]
	call scale_to_screen_pixels
	jmp .L1d3db1
.L1d3de1:
	cmp dword ptr [rbp - 172], 0
	jne .L1d3df4
	mov dword ptr [rip + is_theme_picture_change_pending], 0
.L1d3df4:
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_picture_loaders, . - update_picture_loaders
.endif

// Maps a picture slot number to its type from 0 to 6.
.ifndef FROM_C_get_picture_slot_type
	.section .text.get_picture_slot_type,"ax",@progbits
	.globl get_picture_slot_type
	.type get_picture_slot_type,@function
get_picture_slot_type:
	cmp edi, 19
	jge .L1f61a8
	xor eax, eax
.L1f61a7:
	ret
.L1f61a8:
	mov al, 1
	cmp edi, 38
	jb .L1f61a7
	mov al, 3
	cmp edi, 57
	jb .L1f61a7
	mov al, 2
	je .L1f61a7
	mov al, 4
	cmp edi, 70
	jb .L1f61a7
	lea eax, [rdi - 65]
	cmp edi, 72
	movzx ecx, al
	push 6
	pop rax
	cmovb eax, ecx
	ret
	.size get_picture_slot_type, . - get_picture_slot_type
.endif

// Says whether another picture may be loaded now.
.ifndef FROM_C_is_art_slot_available
	.section .text.is_art_slot_available,"ax",@progbits
	.globl is_art_slot_available
	.type is_art_slot_available,@function
is_art_slot_available:
	push rbp
	mov rbp, rsp
	call has_free_loading_slot
	test eax, eax
	je .L1f61e3
	push 1
	pop rax
	pop rbp
	ret
.L1f61e3:
	pop rbp
	.byte 0xe9,0x7b,0x00,0x00,0x00
	.size is_art_slot_available, . - is_art_slot_available
.endif

// Marks a picture slot free with the frame number, logging if still in use.
.ifndef FROM_C_release_art_slot
	.section .text.release_art_slot,"ax",@progbits
	.globl release_art_slot
	.type release_art_slot,@function
release_art_slot:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movsxd rax, edi
	lea rcx, [rip + art_load_slots]
	mov rbx, rsi
	imul rax, rax, 80
	mov rsi, qword ptr [rax + rcx + 16]
	lea r14, [rcx + rax]
	test rsi, rsi
	je .L1f621d
	lea rdi, [rip + aArtXKeptStillI]
	xor eax, eax
	call write_log_line
.L1f621d:
	mov qword ptr [r14 + 16], rbx
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r14 + 48], eax
	movzx eax, word ptr [r14 + 52]
	mov word ptr [r14 + 54], ax
	pop rbx
	pop r14
	pop rbp
	ret
	.size release_art_slot, . - release_art_slot
.endif

// Says whether streaming is on and one of three loading slots is free.
.ifndef FROM_C_has_free_loading_slot
	.section .text.has_free_loading_slot,"ax",@progbits
	.globl has_free_loading_slot
	.type has_free_loading_slot,@function
has_free_loading_slot:
	cmp byte ptr [rip + is_screen_video_wanted], 0
	jne .L1f624c
	cmp dword ptr [rip + int_30ddc0], 0
	je .L1f6261
.L1f624c:
	push rbp
	mov rbp, rsp
	call find_free_load_slot
	mov ecx, eax
	xor eax, eax
	cmp ecx, 3
	setl al
	pop rbp
	ret
.L1f6261:
	xor eax, eax
	ret
	.size has_free_loading_slot, . - has_free_loading_slot
.endif

// Checks that all requested pictures have finished loading.
.ifndef FROM_C_are_art_loads_finished
	.section .text.are_art_loads_finished,"ax",@progbits
	.globl are_art_loads_finished
	.type are_art_loads_finished,@function
are_art_loads_finished:
	mov rdx, qword ptr [rip + art_load_pending_two]
	push 32
	pop rsi
	mov rcx, qword ptr [rip + art_load_pending_one]
	lea rdi, [rip + art_load_slots]
	push 1
	pop rax
.L1f627f:
	cmp rsi, 832
	je .L1f62a5
	mov r8, qword ptr [rsi + rdi - 32]
	cmp dword ptr [rsi + rdi], 0
	je .L1f629f
	test r8, r8
	je .L1f62c9
	cmp qword ptr [r8 + 16], 0
	je .L1f62c9
.L1f629f:
	add rsi, 80
	jmp .L1f627f
.L1f62a5:
	test rdx, rdx
	je .L1f62c9
	cmp qword ptr [rdx + 16], 0
	je .L1f62c9
	cmp dword ptr [rip + int_30ddb8], 0
	je .L1f62ca
	test rcx, rcx
	je .L1f62c9
	xor eax, eax
	cmp qword ptr [rcx + 16], 0
	sete al
.L1f62c9:
	ret
.L1f62ca:
	xor eax, eax
	ret
	.size are_art_loads_finished, . - are_art_loads_finished
.endif

// Returns the first free of three load slots.
.ifndef FROM_C_find_free_load_slot
	.section .text.find_free_load_slot,"ax",@progbits
	.globl find_free_load_slot
	.type find_free_load_slot,@function
find_free_load_slot:
	lea rdx, [rip + screen_texture_buffers]
	xor ecx, ecx
	push 3
	pop rax
.L1f62d9:
	cmp rcx, 3
	je .L1f62f9
	mov rsi, qword ptr [rdx]
	test rsi, rsi
	je .L1f62f7
	cmp qword ptr [rsi + 16], 0
	je .L1f62f7
	inc rcx
	add rdx, 8
	jmp .L1f62d9
.L1f62f7:
	mov eax, ecx
.L1f62f9:
	ret
	.size find_free_load_slot, . - find_free_load_slot
.endif

// Unsure: once a frame moves a shared counter forward in steps of the elapsed time.
.ifndef FROM_C_advance_loader_texture_budget
	.section .text.advance_loader_texture_budget,"ax",@progbits
	.globl advance_loader_texture_budget
	.type advance_loader_texture_budget,@function
advance_loader_texture_budget:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, qword ptr [rip + picture_loader_shared]
	test r15, r15
	je .L1f6442
	mov eax, dword ptr [rip + pictures_int_30ddc8]
	cmp eax, dword ptr [rip + menu_frame_counter]
	je .L1f6442
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + pictures_int_30ddc8], eax
	call read_cpu_timestamp
	mov r12d, dword ptr [r15 + 72]
	mov rbx, qword ptr [r15 + 64]
	mov qword ptr [rip + long_2fe5d8], rax
	test r12b, 1
	je .L1f6442
	xor edi, edi
	mov r14, rax
	call is_shared_video_frame_valid
	test eax, eax
	je .L1f6369
	cmp r14, rbx
	ja .L1f637f
	jmp .L1f6442
.L1f6369:
	push 1
	pop rdi
	call is_shared_video_frame_valid
	cmp r14, rbx
	seta cl
	test al, cl
	je .L1f6442
.L1f637f:
	mov rax, qword ptr [rip + picture_loader_shared]
	mov rcx, qword ptr [rax + 6152]
	test rcx, rcx
	setne al
	sub r14, rbx
	seta dl
	test dl, al
	je .L1f6400
	imul rax, r14, 30
	mov edi, dword ptr [rip + loader_texture_budget_value]
	xor edx, edx
	div rcx
	mov rsi, rdx
	cmp edi, r12d
	jne .L1f6409
	push 5
	pop rdi
	mov rax, rcx
	cqo
	idiv rdi
	mov rdi, rsi
	sub rdi, rax
	jl .L1f63d6
	mov rdx, rcx
	xor edi, edi
	sub rdx, rax
	sub rsi, rdx
	cmovg rdi, rsi
.L1f63d6:
	push -100
	pop rsi
	mov rax, rcx
	cqo
	idiv rsi
	mov rsi, rax
	cmp rdi, rax
	jl .L1f6417
	push 100
	pop rsi
	mov rax, rcx
	cqo
	idiv rsi
	mov rsi, rax
	cmp rdi, rax
	cmovl rsi, rdi
	jmp .L1f6417
.L1f6400:
	mov dword ptr [rip + loader_texture_budget_value], r12d
	jmp .L1f6442
.L1f6409:
	push -4
	pop rdi
	mov rax, rcx
	cqo
	idiv rdi
	add rsi, rax
.L1f6417:
	lea rax, [rsi + 29]
	mov dword ptr [rip + loader_texture_budget_value], r12d
	cmp rax, 59
	jb .L1f6442
	push 30
	pop rcx
	mov rax, rsi
	cqo
	idiv rcx
	mov rcx, rax
	mov rax, rbx
	add rcx, rbx
	lock
	cmpxchg qword ptr [r15 + 64], rcx
.L1f6442:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size advance_loader_texture_budget, . - advance_loader_texture_budget
.endif

// Attaches a delivered texture to a loader slot or drops it if gone.
.ifndef FROM_C_bind_picture_to_loader_slot
	.section .text.bind_picture_to_loader_slot,"ax",@progbits
	.globl bind_picture_to_loader_slot
	.type bind_picture_to_loader_slot,@function
bind_picture_to_loader_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14d, esi
	mov r15, qword ptr [rdi + 8*r14 + 160]
	test r15, r15
	je .L1f648c
	mov rbx, rdi
	mov rax, qword ptr [r15 + 56]
	mov rdi, qword ptr [rip + picture_loader_shared]
	mov r13d, edx
	mov r12d, esi
	test rax, rax
	je .L1f6498
	mov esi, dword ptr [rax]
	mov edx, dword ptr [rax + 4]
	jmp .L1f649c
.L1f648c:
	mov rax, qword ptr [rip + picture_loader_shared]
	jmp .L1f6576
.L1f6498:
	xor esi, esi
	xor edx, edx
.L1f649c:
	test r13d, r13d
	js .L1f6576
	movzx eax, word ptr [rdi + 2*r14 + 6160]
	cmp esi, eax
	jne .L1f6576
	movzx eax, word ptr [rdi + 2*r14 + 6164]
	cmp edx, eax
	jne .L1f6576
	mov r10d, r13d
	shl r10, 4
	mov r8d, dword ptr [rdi + r10 + 6184]
	lea r9d, [r13 + 8*r8 + 1]
	cmp dword ptr [rbx + 4*r14 + 304], r9d
	jne .L1f64fc
	cmp qword ptr [rbx + 8*r14 + 312], r15
	jne .L1f64fc
	lea rax, [rip + picture_slot_textures]
	cmp dword ptr [rax + 4*r14], ecx
	je .L1f6576
.L1f64fc:
	mov qword ptr [rbp - 72], r10
	mov dword ptr [rbp - 52], r9d
	mov qword ptr [rbp - 80], r8
	mov qword ptr [rbp - 48], rdi
	mov dword ptr [rbp - 56], ecx
	lea rcx, [rbp - 60]
	mov rdi, r15
	call get_texture_data_buffer
	test rax, rax
	je .L1f6585
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 72]
	mov edi, r12d
	mov esi, r13d
	lea rcx, [rcx + rdx + 6184]
	mov rdx, rax
	mov qword ptr [rbp - 48], rcx
	mov ecx, dword ptr [rbp - 60]
	mov r12d, dword ptr [rbp - 56]
	mov r8d, r12d
	call convert_video_frame_to_rgba
	mov rax, qword ptr [rbp - 48]
	xor ecx, ecx
	mov eax, dword ptr [rax]
	cmp eax, dword ptr [rbp - 80]
	lea rax, [rip + picture_slot_textures]
	cmove ecx, dword ptr [rbp - 52]
	mov dword ptr [rbx + 4*r14 + 304], ecx
	mov qword ptr [rbx + 8*r14 + 312], r15
	mov dword ptr [rax + 4*r14], r12d
.L1f6576:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1f6585:
	cmp qword ptr [r15 + 16], 0
	je .L1f6576
	mov rdi, r15
	call call_object_method_24
	and qword ptr [rbx + 8*r14 + 160], 0
	lea rdi, [rip + aHpSlotDTexture_0]
	mov esi, r12d
	xor eax, eax
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size bind_picture_to_loader_slot, . - bind_picture_to_loader_slot
.endif

// Shows a picture layer with an alpha, or hides it, and records which are on.
.ifndef FROM_C_set_layer_alpha
	.section .text.set_layer_alpha,"ax",@progbits
	.globl set_layer_alpha
	.type set_layer_alpha,@function
set_layer_alpha:
	movsxd rax, edx
	imul rax, rax, 104
	cmp dword ptr [rsi + rax + 5104], 0
	je .L1f837c
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r15, rsi
	mov rbx, rdi
	lea r14, [rsi + rax + 5032]
	push 1
	pop rax
	vxorpd xmm1, xmm1, xmm1
	shlx r12d, eax, edx
	vucomisd xmm0, xmm1
	jbe .L1f837d
	vmovq r8, xmm0
	lea rdx, [rip + aAlpha]
	push 5
	pop rcx
	mov rdi, rbx
	mov rsi, r14
	vmovsd qword ptr [rbp - 40], xmm0
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 40]
	or dword ptr [r15 + 7008], r12d
	jmp .L1f8387
.L1f837c:
	ret
.L1f837d:
	not r12d
	and dword ptr [r15 + 7008], r12d
.L1f8387:
	vxorpd xmm1, xmm1, xmm1
	xor r8d, r8d
	lea rdx, [rip + data_25812e]
	vucomisd xmm0, xmm1
	seta r8b
	push 2
	pop rcx
	mov rdi, rbx
	mov rsi, r14
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_flash_property
	.size set_layer_alpha, . - set_layer_alpha
.endif

// Releases a picture slot's texture and clears its state.
.ifndef FROM_C_free_loader_slot
	.section .text.free_loader_slot,"ax",@progbits
	.globl free_loader_slot
	.type free_loader_slot,@function
free_loader_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov r14d, esi
	xor edi, edi
	xor r15d, r15d
	xchg qword ptr [rbx + 8*r14 + 176], rdi
	test rdi, rdi
	je .L1f9f8c
	call call_object_method_24
.L1f9f8c:
	and dword ptr [rbx + 4*r14 + 196], 0
	mov dword ptr [rbx + 4*r14 + 456], r15d
	mov byte ptr [rbx + r14 + 452], r15b
	mov byte ptr [rbx + r14 + 448], r15b
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size free_loader_slot, . - free_loader_slot
.endif

// Gives a slot a new image address and tells its Loader to load it.
.ifndef FROM_C_load_picture_into_slot
	.section .text.load_picture_into_slot,"ax",@progbits
	.globl load_picture_into_slot
	.type load_picture_into_slot,@function
load_picture_into_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov ebx, edx
	mov qword ptr [rbp - 56], rdi
	mov r14, rsi
	mov rdi, rsi
	mov r12d, r8d
	mov r15d, ecx
	mov r13d, edx
	mov al, byte ptr [rsi + rbx + 450]
	mov esi, edx
	mov byte ptr [rbp - 48], al
	call free_loader_slot
	test r15d, r15d
	je .L1fa022
	mov rdi, qword ptr [r14 + 8*rbx + 424]
	test rdi, rdi
	je .L1fa006
	call call_object_method_24
.L1fa006:
	and qword ptr [r14 + 8*rbx + 424], 0
	mov dword ptr [r14 + 4*rbx + 440], r12d
	mov byte ptr [r14 + rbx + 448], 1
	jmp .L1fa02a
.L1fa022:
	mov dword ptr [r14 + 4*rbx + 296], r12d
.L1fa02a:
	test r15d, r15d
	lea rdx, [r14 + 328]
	lea rdi, [r14 + 272]
	lea rsi, [rip + aImg0]
	sete al
	cmp byte ptr [rbp - 48], 0
	sete cl
	xor cl, al
	lea rax, [r14 + 64]
	test cl, cl
	mov ecx, 499999
	cmovne rax, rdx
	imul r12, rbx, 48
	xor edx, edx
	add r12, rax
	mov eax, dword ptr [r14 + 192]
	div ecx
	inc edx
	mov dword ptr [r14 + 192], edx
	call append_string
	mov edx, dword ptr [r14 + 192]
	imul ecx, r13d, 500000
	mov rdi, rax
	lea esi, [rcx + rdx + 1940000000]
	call append_number
	lea rsi, [r14 + 16]
	lea rdx, [rip + aUrl]
	mov qword ptr [rbp - 48], rsi
	push 6
	pop rcx
	mov r13, qword ptr [rbp - 56]
	lea r8, [r14 + 272]
	mov rdi, r13
	call set_flash_property
	xor r15b, byte ptr [r14 + rbx + 450]
	lea rdx, [rip + aUnload]
	mov rdi, r13
	mov rsi, r12
	xor ecx, ecx
	xor r8d, r8d
	mov byte ptr [r14 + rbx + 454], r15b
	mov eax, dword ptr [r14 + 192]
	mov dword ptr [r14 + 4*rbx + 456], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
	mov dword ptr [r14 + 4*rbx + 196], eax
	call invoke_flash_method
	lea rdx, [rip + data_25a855]
	push 1
	pop r8
	mov rcx, qword ptr [rbp - 48]
	mov rdi, r13
	mov rsi, r12
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp invoke_flash_method
	.size load_picture_into_slot, . - load_picture_into_slot
.endif

// Frees the pending textures and resets an overlay's state.
.ifndef FROM_C_reset_overlay_textures
	.section .text.reset_overlay_textures,"ax",@progbits
	.globl reset_overlay_textures
	.type reset_overlay_textures,@function
reset_overlay_textures:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp dword ptr [rip + int_2cba88], 0
	je .L1ff01a
	lea rsi, [rip + pointer_2cba60]
	call destroy_overlay_objects
.L1ff01a:
	mov eax, dword ptr [rip + overlay_picture_set]
	test eax, eax
	jne .L1ff02d
	call read_cpu_timestamp
	shr rax, 21
.L1ff02d:
	mov ecx, 12000
	xor edx, edx
	inc eax
	xor ebx, ebx
	lea r14, [rip + overlay_atlas_textures]
	div ecx
	mov dword ptr [rip + overlay_picture_set], edx
.L1ff047:
	cmp rbx, 40
	je .L1ff063
	xor edi, edi
	xchg qword ptr [rbx + r14], rdi
	test rdi, rdi
	je .L1ff05d
	call call_object_method_24
.L1ff05d:
	add rbx, 8
	jmp .L1ff047
.L1ff063:
	and qword ptr [rip + long_2ff468], 0
	and dword ptr [rip + int_2ff45c], 0
	pop rbx
	pop r14
	pop rbp
	ret
	.size reset_overlay_textures, . - reset_overlay_textures
.endif

// Shows a picture or vector frame stream in masked Flash layers.
.ifndef FROM_C_draw_live_overlay_picture
	.section .text.draw_live_overlay_picture,"ax",@progbits
	.globl draw_live_overlay_picture
	.type draw_live_overlay_picture,@function
draw_live_overlay_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	vmovsd qword ptr [rbp - 112], xmm3
	mov qword ptr [rbp - 152], rcx
	vmovapd xmmword ptr [rbp - 144], xmm1
	vmovapd xmmword ptr [rbp - 80], xmm0
	mov rbx, rsi
	mov r15, rdi
	movabs rsi, 627065227264
	cmp dword ptr [rip + integrity_block_frame], 0
	mov qword ptr [rbp - 104], rbx
	vmovapd xmmword ptr [rbp - 128], xmm2
	je .L1ff0e4
	cmp dword ptr [rbx + 40], 0
	lea rax, [rbx + 16]
	lea rcx, [rbx + 40]
	mov dil, 1
	mov qword ptr [rbp - 56], rax
	jne .L1ff15f
	jmp .L1ff19f
.L1ff0e4:
	mov eax, dword ptr [rip + is_menu_shutting_down]
	lea rcx, [rbx + 16]
	mov qword ptr [rbp - 56], rcx
	lea rcx, [rbx + 40]
	test eax, eax
	setne dil
	cmp dword ptr [rbx + 40], 0
	je .L1ff19f
	mov dil, 1
	test eax, eax
	jne .L1ff15f
	mov rax, qword ptr [rbx + 352]
	cmp rax, qword ptr [rsi + 248]
	jne .L1ff15d
	lea rdi, [rbx + 16]
	mov r12, r15
	mov r14, r8
	mov r15d, r9d
	mov ebx, edx
	mov r13, rcx
	call is_flash_object_valid
	vmovapd xmm2, xmmword ptr [rbp - 128]
	mov edx, ebx
	mov rbx, qword ptr [rbp - 104]
	mov r9d, r15d
	mov rcx, r13
	mov r15, r12
	mov r8, r14
	movabs rsi, 627065227264
	xor edi, edi
	test eax, eax
	je .L1ff15f
	jmp .L1ff19f
.L1ff15d:
	xor edi, edi
.L1ff15f:
	mov dword ptr [rbp - 44], edi
	mov rsi, rbx
	mov rdi, r15
	mov r13, r15
	mov r14, r8
	mov r15d, r9d
	mov ebx, edx
	mov r12, rcx
	call destroy_overlay_objects
	vmovapd xmm2, xmmword ptr [rbp - 128]
	mov edx, ebx
	mov edi, dword ptr [rbp - 44]
	mov rbx, qword ptr [rbp - 104]
	mov r9d, r15d
	mov rcx, r12
	mov r15, r13
	mov r8, r14
	movabs rsi, 627065227264
.L1ff19f:
	vxorpd xmm0, xmm0, xmm0
	vucomisd xmm0, xmm2
	jae .L1ff22d
	test edx, edx
	je .L1ff22d
	test dil, dil
	jne .L1ff22d
	cmp dword ptr [rcx], 0
	mov qword ptr [rbp - 96], r8
	mov dword ptr [rbp - 60], r9d
	je .L1ff533
	push 1
	pop rax
	mov qword ptr [rbp - 88], rax
.L1ff1ce:
	mov eax, dword ptr [GAME_DAFABB0]
	mov ecx, dword ptr [GAME_DAFABB4]
	test r8d, r8d
	je .L1ff26c
	cmp dword ptr [rip + is_emote_wheel_open], 0
	setne dl
	test eax, eax
	setg sil
	test ecx, ecx
	setg dil
	and dil, sil
	and dil, dl
	cmp dil, 1
	jne .L1ff26c
	mov rdx, qword ptr [GAME_A7DF5A0]
	mov rdi, rbx
	lea rsi, [rip + hook_menu_image_draw]
	cmp rdx, rsi
	jne .L1ff26f
	cmp dword ptr [rdi + 232], 0
	mov rbx, r15
	setne dl
	jmp .L1ff274
.L1ff22d:
	cmp byte ptr [rbx + 388], 0
	je .L1ff629
	xor r14d, r14d
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r15
	xor r8d, r8d
	call set_flash_property
	mov rdi, rbx
	xor esi, esi
	call track_overlay_shown_count
	mov byte ptr [rbx + 388], 0
	jmp .L1ff62c
.L1ff26c:
	mov rdi, rbx
.L1ff26f:
	mov rbx, r15
	xor edx, edx
.L1ff274:
	vmovapd xmm0, xmmword ptr [rbp - 80]
	movzx r9d, dl
	mov rsi, rdi
	vucomisd xmm0, qword ptr [rdi + 360]
	mov dword ptr [rbp - 44], r9d
	jne .L1ff2c0
	jp .L1ff2c0
	vmovapd xmm0, xmmword ptr [rbp - 144]
	vucomisd xmm0, qword ptr [rsi + 368]
	jne .L1ff2c0
	jp .L1ff2c0
	vucomisd xmm2, qword ptr [rsi + 376]
	jne .L1ff2c0
	jp .L1ff2c0
	movsx edx, byte ptr [rsi + 389]
	cmp r9d, edx
	je .L1ff3cc
.L1ff2c0:
	vmovapd xmm1, xmmword ptr [rbp - 80]
	vmovapd xmm0, xmmword ptr [rbp - 144]
	lea r12, [rsi + 112]
	xor r15d, r15d
	lea r14, [rip + pointer_23fb00]
	vmovsd qword ptr [rbp - 272], xmm1
	vmovsd qword ptr [rbp - 264], xmm0
	vunpcklpd xmm0, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0xc9,0x43,0x04,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0xb2,0x43,0x04,0x00
.endif
	vmovsd qword ptr [rbp - 256], xmm2
	vmovsd qword ptr [rbp - 248], xmm2
	vxorpd xmm0, xmm0, xmm1
	vmovddup xmm1, xmm2
	vmovapd xmm2, xmmword ptr [rip + pictures_block_241640]
	vdivpd xmm0, xmm0, xmm1
	vmovapd xmmword ptr [rbp - 240], xmm0
	vmovd xmm0, eax
	vpinsrd xmm0, xmm0, ecx, 1
	vcvtdq2pd xmm0, xmm0
	vdivpd xmm0, xmm2, xmm0
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0x33,0x40,0x04,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0x1c,0x40,0x04,0x00
.endif
	vdivpd xmm0, xmm0, xmm1
	vmovd xmm1, r9d
	vpbroadcastd xmm1, xmm1
	vpsllq xmm1, xmm1, 63
	vblendvpd xmm0, xmm2, xmm0, xmm1
	vmovapd xmmword ptr [rbp - 224], xmm0
	push 5
	pop r13
.L1ff362:
	cmp r15, 8
	je .L1ff396
	cmp r15, 4
	mov eax, r15d
	mov rsi, r12
	mov r8, qword ptr [rbp + 8*r15 - 272]
	mov rdi, rbx
	mov ecx, r13d
	cmovb rsi, qword ptr [rbp - 56]
	and eax, 3
	mov rdx, qword ptr [r14 + 8*rax]
	call set_flash_property
	inc r15
	jmp .L1ff362
.L1ff396:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 104]
	mov r8, qword ptr [rbp - 96]
	mov r9d, dword ptr [rbp - 44]
	vmovsd qword ptr [rsi + 360], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vmovsd qword ptr [rsi + 368], xmm0
	vmovapd xmm0, xmmword ptr [rbp - 128]
	vmovsd qword ptr [rsi + 376], xmm0
.L1ff3cc:
	mov qword ptr [rbp - 80], rbx
	xor r12d, r12d
	mov rbx, rsi
	test r9d, r9d
	je .L1ff413
	cmp byte ptr [rbx + 390], 0
	mov r12d, 2147483648
	jne .L1ff413
	lea rsi, [rbx + 112]
	lea rcx, [rbx + 64]
	lea rdx, [rip + data_25a855]
	mov r14, r8
	push 1
	pop r8
	mov rdi, qword ptr [rbp - 80]
	call invoke_flash_method
	mov r8, r14
	mov byte ptr [rbx + 390], 1
.L1ff413:
	mov r14, qword ptr [rbp - 152]
	lea esi, [4*r8]
	mov r15, r8
	mov rdi, r14
	call compute_fnv1a_checksum
	vmovsd xmm0, qword ptr [rbp - 112]
	imul r13d, dword ptr [rbp - 60], 31
	vmulsd xmm0, xmm0, qword ptr [rip + long_2443d0]
	xor r13d, r12d
	xor r13d, eax
	vcvttsd2si rcx, xmm0
	shl ecx, 12
	xor r13d, ecx
	or r13d, 1
	cmp r13d, dword ptr [rbx + 384]
	je .L1ff4f4
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rbx + 208]
	xor edx, edx
	mov rcx, r14
	mov r8d, r15d
	xor r12d, r12d
	call draw_vector_frame
	vmovsd xmm2, qword ptr [rbp - 112]
	mov r15d, dword ptr [rbp - 44]
	lea rsi, [rbx + 304]
	mov rcx, r14
	vmovapd xmm0, xmm2
	test r15d, r15d
	jne .L1ff4b5
	vmovsd xmm0, qword ptr [rip + long_243370]
	vsubsd xmm0, xmm0, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0x99,0x05,0x2b,0x3c,0x04,0x00
.else
	.byte 0xc4,0xe2,0xe9,0x99,0x05,0x14,0x3c,0x04,0x00
.endif
.L1ff4b5:
	mov r14, qword ptr [rbp - 80]
	vxorpd xmm1, xmm1, xmm1
	mov r8, qword ptr [rbp - 96]
	mov edx, dword ptr [rbp - 60]
	vucomisd xmm1, xmm2
	mov rdi, r14
	cmova r8d, r12d
	call draw_vector_frame
	lea rsi, [rbx + 112]
	mov r8d, r15d
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, r14
	call set_flash_property
	mov dword ptr [rbx + 384], r13d
.L1ff4f4:
	mov esi, dword ptr [rbp - 44]
	mov rdi, rbx
	call track_overlay_shown_count
	cmp byte ptr [rbx + 388], 0
	jne .L1ff52a
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	push 1
	pop r8
	mov rdi, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 56]
	call set_flash_property
	mov byte ptr [rbx + 388], 1
.L1ff52a:
	mov r14, qword ptr [rbp - 88]
	jmp .L1ff62c
.L1ff533:
	cmp qword ptr [rsi], 0
	je .L1ff547
	mov r13d, 31744
	add r13, qword ptr [rsi]
	mov r12, rsi
	jmp .L1ff54d
.L1ff547:
	mov r12, rsi
	xor r13d, r13d
.L1ff54d:
	push 16
	pop r14
.L1ff551:
	cmp r14, 305
	jae .L1ff569
	lea rdi, [rbx + r14]
	call clear_flash_value
	add r14, 48
	jmp .L1ff551
.L1ff569:
	mov rax, qword ptr [r12 + 248]
	mov qword ptr [rbx + 352], rax
	and dword ptr [rbx + 384], 0
	and qword ptr [rbx + 376], 0
	mov byte ptr [rbx + 390], 0
	and word ptr [rbx + 388], 0
	test r13, r13
	je .L1ff629
	movabs rax, 5932731931963049800
	cmp qword ptr [r13], rax
	jne .L1ff629
	mov rsi, qword ptr [rbp - 56]
	lea rdx, [rip + aFlashDisplaySp]
	mov rdi, r15
	mov r14, r12
	call create_flash_object
	test eax, eax
	je .L1ff629
	mov rax, qword ptr [rbp - 56]
	lea r12, [rbp - 224]
	lea rcx, [rip + aGetchildindex]
	vmovupd ymm0, ymmword ptr [rax]
	vmovupd ymm1, ymmword ptr [rax + 16]
	vmovupd ymmword ptr [r12 - 32], ymm1
	vmovupd ymmword ptr [r12 - 48], ymm0
	mov rsi, qword ptr [r14 + 2104]
	lea r14, [r13 + 352]
	add r13, 16
	push 1
	pop r9
	mov eax, GAME_CODE_21516D0
	mov rdi, r15
	mov rdx, r14
	mov r8, r13
	vzeroupper
	call rax
	test al, al
	je .L1ff641
	mov rdi, r14
	call get_flash_number
	jmp .L1ff645
.L1ff629:
	xor r14d, r14d
.L1ff62c:
	mov eax, r14d
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1ff641:
	vxorpd xmm0, xmm0, xmm0
.L1ff645:
	mov rdi, r12
	call set_flash_number
	movabs rsi, 627065227264
	lea rdx, [rip + aAddchildat]
	lea rcx, [rbp - 272]
	add rsi, 2072
	push 2
	pop r8
	mov rdi, r15
	mov qword ptr [rbp - 88], r8
	call invoke_flash_method
	lea r14, [rbx + 112]
	lea rsi, [rbx + 64]
	lea rcx, [rip + aImg0583927178]
	mov rdi, r15
	mov rdx, r14
	call create_picture_loader
	test eax, eax
	je .L1ff6b4
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r15
	mov rcx, r14
	call invoke_flash_method
.L1ff6b4:
	lea rax, [rbx + 160]
	xor r12d, r12d
	lea rcx, [rbx + 256]
	mov qword ptr [rbp - 176], rax
	mov qword ptr [rbp - 168], rcx
.L1ff6d3:
	cmp r12, 2
	je .L1ff72c
	mov r13, qword ptr [rbp + 8*r12 - 176]
	mov rdi, r15
	lea rdx, [rip + aFlashDisplaySh]
	mov rsi, r13
	call create_flash_object
	test eax, eax
	je .L1ff727
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r15
	lea rdx, [rip + aAddchild]
	mov rcx, r13
	push 1
	pop r8
	call invoke_flash_method
	lea rcx, [r13 + 48]
	mov rdi, r15
	mov rsi, r13
	lea rdx, [rip + data_24ec6d]
	call get_flash_member
.L1ff727:
	inc r12
	jmp .L1ff6d3
.L1ff72c:
	lea rdx, [rip + aMask]
	mov rdi, r15
	mov rsi, r14
	lea rcx, [rbx + 160]
	call set_flash_member
	vmovapd xmm2, xmmword ptr [rbp - 128]
	mov r8, qword ptr [rbp - 96]
	jmp .L1ff1ce
	.size draw_live_overlay_picture, . - draw_live_overlay_picture
.endif

// Removes an overlay sprite from the stage and releases its Flash values.
.ifndef FROM_C_destroy_overlay_objects
	.section .text.destroy_overlay_objects,"ax",@progbits
	.globl destroy_overlay_objects
	.type destroy_overlay_objects,@function
destroy_overlay_objects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rdi
	mov rbx, rsi
	mov rdi, rsi
	xor esi, esi
	movabs r15, 627065227512
	call track_overlay_shown_count
	mov rax, qword ptr [rbx + 352]
	cmp rax, qword ptr [r15]
	jne .L1ffa4a
	lea r12, [rbx + 16]
	mov rdi, r12
	call is_flash_object_valid
	test eax, eax
	je .L1ffa4a
	add r15, 1824
	lea rdx, [rip + aRemovechild]
	push 1
	pop r8
	mov rdi, r14
	mov rsi, r15
	mov rcx, r12
	call invoke_flash_method
.L1ffa4a:
	xor r14d, r14d
	xor r15d, r15d
.L1ffa50:
	movsxd rax, dword ptr [rbx + 8]
	cmp r15, rax
	jge .L1ffa6d
	mov rdi, qword ptr [rbx]
	add rdi, r14
	call release_flash_value
	inc r15
	add r14, 48
	jmp .L1ffa50
.L1ffa6d:
	mov r14d, 304
.L1ffa73:
	cmp r14, 15
	jle .L1ffa88
	lea rdi, [rbx + r14]
	call release_flash_value
	add r14, -48
	jmp .L1ffa73
.L1ffa88:
	and qword ptr [rbx + 352], 0
	and dword ptr [rbx + 384], 0
	xor eax, eax
	mov byte ptr [rbx + 390], al
	mov byte ptr [rbx + 388], al
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size destroy_overlay_objects, . - destroy_overlay_objects
.endif

// Keeps a shared counter of shown overlays up to date.
.ifndef FROM_C_track_overlay_shown_count
	.section .text.track_overlay_shown_count,"ax",@progbits
	.globl track_overlay_shown_count
	.type track_overlay_shown_count,@function
track_overlay_shown_count:
	movabs rcx, 627065227264
	cmp qword ptr [rcx], 0
	je .L1ffac8
	mov eax, 31744
	add rax, qword ptr [rcx]
	jmp .L1ffaca
.L1ffac8:
	xor eax, eax
.L1ffaca:
	mov ecx, dword ptr [rip + blur_release_generation]
	cmp dword ptr [rdi + 392], ecx
	je .L1ffae5
	mov dword ptr [rdi + 392], ecx
	mov byte ptr [rdi + 389], 0
.L1ffae5:
	test rax, rax
	je .L1ffb26
	movabs rcx, 5932731931963049800
	cmp qword ptr [rax], rcx
	jne .L1ffb26
	movsx edx, byte ptr [rdi + 389]
	mov ecx, esi
	sub ecx, edx
	je .L1ffb26
	lock
	add dword ptr [GAME_C30D454], ecx
	mov edx, esi
	movsx ecx, byte ptr [rdi + 389]
	sub edx, ecx
	add dword ptr [rax + 992], edx
	mov byte ptr [rdi + 389], sil
.L1ffb26:
	ret
	.size track_overlay_shown_count, . - track_overlay_shown_count
.endif

// Draws one frame of packed line, circle and polygon commands.
.ifndef FROM_C_draw_vector_frame
	.section .text.draw_vector_frame,"ax",@progbits
	.globl draw_vector_frame
	.type draw_vector_frame,@function
draw_vector_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r12, rcx
	vmovsd qword ptr [rbp - 80], xmm0
	mov r13d, edx
	lea rdx, [rip + data_250b2d]
	vxorpd xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	xor ecx, ecx
	mov r15d, r8d
	mov rbx, rsi
	mov r14, rdi
	call call_shape_method
	vcvtsi2sd xmm0, xmm15, r13d
	movsxd rax, r15d
	mov qword ptr [rbp - 56], rbx
	mov qword ptr [rbp - 48], r14
	lea rcx, [r12 + 4*rax]
	mov qword ptr [rbp - 72], rcx
	vmovsd qword ptr [rbp - 64], xmm0
.L1ffb83:
	cmp r12, rcx
	jae .L1ffcf3
	vcvttss2si r13d, dword ptr [r12]
	lea eax, [r13 + r13]
	cmp r13d, 2
	push 5
	pop rdx
	cmove eax, edx
	cmp r13d, 1
	push 3
	pop rdx
	cmove eax, edx
	jl .L1ffcf3
	lea r15, [r12 + 4]
	mov rcx, rcx
	movsxd rdx, eax
	sub rcx, r15
	sar rcx, 2
	cmp rcx, rdx
	jl .L1ffcf3
	mov qword ptr [rbp - 88], rdx
	vxorps xmm2, xmm2, xmm2
	mov rdi, r14
	mov rsi, rbx
	lea rdx, [rip + aBeginfill]
	push 2
	pop rcx
	vmovsd xmm0, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 80]
	call call_shape_method
	cmp r13d, 1
	jne .L1ffc25
	vcvtss2sd xmm0, xmm15, dword ptr [r12 + 4]
	mov rdi, r14
	mov rsi, rbx
	lea rdx, [rip + aDrawcircle]
	vcvtss2sd xmm1, xmm15, dword ptr [r12 + 8]
	vcvtss2sd xmm2, xmm15, dword ptr [r12 + 12]
	push 3
	pop rcx
	call call_shape_method
	jmp .L1ffc61
.L1ffc25:
	cmp r13d, 2
	jne .L1ffc9a
	vmovss xmm4, dword ptr [r12 + 20]
	vcvtss2sd xmm0, xmm15, dword ptr [r12 + 4]
	mov rdi, r14
	mov rsi, rbx
	vcvtss2sd xmm1, xmm15, dword ptr [r12 + 8]
	vcvtss2sd xmm2, xmm15, dword ptr [r12 + 12]
	vcvtss2sd xmm3, xmm15, dword ptr [r12 + 16]
	vaddss xmm4, xmm4, xmm4
	vcvtss2sd xmm4, xmm4, xmm4
	call add_round_rect_to_shape
.L1ffc61:
	mov r14, qword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 56]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	lea rdx, [rip + aEndfill]
	xor ecx, ecx
	mov rdi, r14
	mov rsi, rbx
	call call_shape_method
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 72]
	lea r12, [r15 + 4*rax]
	jmp .L1ffb83
.L1ffc9a:
	lea r12d, [r13 + 1]
	xor ebx, ebx
	xor r14d, r14d
.L1ffca3:
	cmp r12d, r14d
	je .L1ffc61
	test r14d, r14d
	lea rdx, [rip + aLineto]
	lea rax, [rip + aMoveto]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	vxorps xmm2, xmm2, xmm2
	cmove rdx, rax
	lea eax, [rbx + rbx]
	vcvtss2sd xmm0, xmm15, dword ptr [r15 + 4*rax]
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 4*rax + 4]
	push 2
	pop rcx
	call call_shape_method
	inc ebx
	mov eax, 0
	cmp ebx, r13d
	cmove ebx, eax
	inc r14d
	jmp .L1ffca3
.L1ffcf3:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_vector_frame, . - draw_vector_frame
.endif

// Applies a colour transform to one of the menu's pictures.
.ifndef FROM_C_tint_picture_child
	.section .text.tint_picture_child,"ax",@progbits
	.globl tint_picture_child
	.type tint_picture_child,@function
tint_picture_child:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movsxd rax, esi
	lea rcx, [rip + picture_flash_values]
	mov r14d, edx
	mov rbx, rdi
	imul rax, rax, 48
	lea r15, [rax + rcx + 1104]
	cmp dword ptr [r15 + 24], 0
	jne .L20009d
	lea rsi, [rax + rcx + 672]
	lea rdx, [rip + aTransform]
	mov rdi, rbx
	mov rcx, r15
	call get_flash_member
	test eax, eax
	je .L200111
.L20009d:
	mov qword ptr [rbp - 48], r15
	push 16
	pop r13
	xor r15d, r15d
	lea r12, [rip + data_30f240]
.L2000af:
	cmp r15, 24
	je .L2000e9
	lea rax, [rip + pointer_23faa0]
	mov rdi, rbx
	mov rsi, r12
	mov rdx, qword ptr [r15 + rax]
	shrx eax, r14d, r13d
	movzx eax, al
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + long_2445f8]
	call set_flash_number_property
	add r13d, -8
	add r15, 8
	jmp .L2000af
.L2000e9:
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rip + aColortransform]
	lea rcx, [rip + data_30f240]
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_flash_member
.L200111:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size tint_picture_child, . - tint_picture_child
.endif

// Loads a picture into a Loader and applies a colour transform when the id or tint changes.
.ifndef FROM_C_update_tinted_picture
	.section .text.update_tinted_picture,"ax",@progbits
	.globl update_tinted_picture
	.type update_tinted_picture,@function
update_tinted_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov ebx, dword ptr [rbp + 24]
	mov r15, rdx
	mov r14, rdi
	mov qword ptr [rbp - 72], r8
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 64], rdi
	cmp dword ptr [r9], ebx
	je .L2021ba
	movabs rdi, 7862371198674901435
	mov r13, r9
	mov r12, rsi
	call is_game_object_alive
	test eax, eax
	je .L2020fe
	lea rdi, [rip + pictures_data_311f40]
	lea rsi, [rip + aImg78623711986]
	mov qword ptr [rbp - 56], r12
	call append_string
	mov rdi, rax
	test ebx, ebx
	js .L202122
	mov r12d, ebx
	jmp .L20212e
.L2020fe:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor r15d, r15d
	or eax, 1
	mov dword ptr [rip + int_30d560], eax
.L202110:
	mov eax, r15d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L202122:
	mov r12d, ebx
	mov byte ptr [rdi], 45
	inc rdi
	neg r12d
.L20212e:
	push 10
	pop r14
	cmp r12d, 10
	jb .L20214a
	mov eax, r12d
	xor edx, edx
	div r14d
	mov esi, eax
	call append_number
	mov rdi, rax
.L20214a:
	mov eax, r12d
	xor edx, edx
	lea r8, [rip + pictures_data_311f40]
	div r14d
	or dl, 48
	mov byte ptr [rdi], dl
	mov byte ptr [rdi + 1], 0
	lea rdx, [rip + aUrl]
	push 6
	pop rcx
	mov r14, qword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 56]
	mov rdi, r14
	mov rsi, r12
	call set_flash_property
	cmp dword ptr [r13], 0
	je .L20219d
	lea rdx, [rip + aUnload]
	mov rdi, r14
	mov rsi, r15
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
.L20219d:
	lea rdx, [rip + data_25a855]
	push 1
	pop r8
	mov rdi, r14
	mov rsi, r15
	mov rcx, r12
	call invoke_flash_method
	mov dword ptr [r13], ebx
.L2021ba:
	mov eax, dword ptr [rbp + 32]
	mov rcx, qword ptr [rbp + 16]
	mov qword ptr [rbp - 56], r15
	cmp dword ptr [rcx], eax
	je .L2022fd
	mov rax, qword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 56]
	cmp dword ptr [rax + 24], 0
	jne .L2021f8
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rip + aFlashGeomColor]
	mov eax, GAME_CODE_214F9B0
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
.L2021f8:
	mov rax, qword ptr [rbp - 72]
	cmp dword ptr [rax + 24], 0
	jne .L202218
	mov rcx, qword ptr [rbp - 72]
	lea rdx, [rip + aTransform]
	mov rdi, r14
	mov rsi, rbx
	call get_flash_member
.L202218:
	push 16
	pop rcx
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x9d,0x14,0x04,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0x86,0x14,0x04,0x00
.endif
	mov r15, qword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 48]
	lea r14, [rip + pointer_23faa0]
	xor esi, esi
	vmovapd xmmword ptr [rbp - 112], xmm0
.L202239:
	cmp rsi, 12
	je .L2022dc
	mov eax, dword ptr [rbp + 32]
	mov dword ptr [rbp - 76], ecx
	bt eax, 25
	shrx eax, eax, ecx
	movzx eax, al
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + long_2445f8]
	vmovapd xmm1, xmm0
	jae .L20226c
	vxorpd xmm1, xmm0, xmmword ptr [rbp - 112]
.L20226c:
	vmulsd xmm0, xmm0, qword ptr [rip + long_2445f8]
	lea rax, [rip + pictures_data_2c48f4]
	mov rdx, qword ptr [r14]
	mov ebx, 0
	mov qword ptr [rbp - 88], rsi
	vmovq r8, xmm1
	mov rdi, r15
	movsxd r13, dword ptr [rsi + rax]
	mov rsi, r12
	vmovq rax, xmm0
	cmovb rbx, rax
	push 5
	pop rcx
	call set_flash_property
	lea rax, [rip + pictures_data_2c48f4]
	mov rsi, r12
	mov rdi, r15
	add r13, rax
	mov rdx, r13
	push 5
	pop rcx
	mov r8, rbx
	call set_flash_property
	mov rsi, qword ptr [rbp - 88]
	mov ecx, dword ptr [rbp - 76]
	add r14, 8
	add rsi, 4
	add ecx, -8
	jmp .L202239
.L2022dc:
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 48]
	lea rdx, [rip + aColortransform]
	call set_flash_member
	mov eax, dword ptr [rbp + 32]
	mov rcx, qword ptr [rbp + 16]
	mov dword ptr [rcx], eax
.L2022fd:
	mov rbx, qword ptr [rbp + 40]
	push 1
	pop r15
	xor r14d, r14d
	lea r13, [rip + pointer_23fac0]
	push 5
	pop r12
.L202313:
	cmp r14, 40
	je .L202110
	mov rdx, qword ptr [r14 + r13]
	mov r8, qword ptr [rbx + r14]
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 56]
	mov ecx, r12d
	call set_flash_property
	add r14, 8
	jmp .L202313
	.size update_tinted_picture, . - update_tinted_picture
.endif

// Selects a bitmap and clip rows as the target for software drawing.
.ifndef FROM_C_begin_bitmap_drawing
	.section .text.begin_bitmap_drawing,"ax",@progbits
	.globl begin_bitmap_drawing
	.type begin_bitmap_drawing,@function
begin_bitmap_drawing:
	vmovups ymm3, ymmword ptr [rdi]
	vmovups ymm2, ymmword ptr [rdi + 32]
	vmovups ymmword ptr [rip + drawing_target_bounds], ymm2
	vmovups ymmword ptr [rip + drawing_target_state], ymm3
	mov qword ptr [rip + drawing_target_bitmap], rdi
	cmp qword ptr [rdi], 0
	je .L206488
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	vmovsd qword ptr [rbp - 32], xmm1
	vmovsd qword ptr [rbp - 24], xmm0
	vzeroupper
	call scale_and_clip_row
	vmovsd xmm0, qword ptr [rbp - 24]
	mov rdi, rbx
	mov r14d, eax
	vaddsd xmm0, xmm0, qword ptr [rbp - 32]
	call scale_and_clip_row
	sub eax, r14d
	mov ecx, 512
	movsxd rdx, r14d
	cmp eax, ecx
	cmovge eax, ecx
	mov ecx, dword ptr [rbx + 12]
	add eax, r14d
	shl ecx, 2
	mov dword ptr [rbx + 8], ecx
	imul rcx, rdx
	mov dword ptr [rbx + 16], r14d
	mov dword ptr [rbx + 20], eax
	mov rax, qword ptr [rip + long_3104a8]
	neg rcx
	lea rax, [rax + rcx + 2394116]
	mov qword ptr [rbx], rax
	and qword ptr [rbx + 40], 0
	mov dword ptr [rbx + 56], 1
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
.L206488:
	vzeroupper
	ret
	.size begin_bitmap_drawing, . - begin_bitmap_drawing
.endif

// Draws one line of text into a bitmap with optional shadow or outline.
.ifndef FROM_C_draw_software_text_line
	.section .text.draw_software_text_line,"ax",@progbits
	.globl draw_software_text_line
	.type draw_software_text_line,@function
draw_software_text_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1144
	cmp qword ptr [rdi], 0
	mov r12, rdx
	mov r13d, esi
	vmovsd qword ptr [rbp - 96], xmm5
	mov dword ptr [rbp - 48], r8d
	vmovapd xmmword ptr [rbp - 112], xmm4
	vmovsd qword ptr [rbp - 88], xmm3
	vmovsd qword ptr [rbp - 80], xmm2
	vmovsd qword ptr [rbp - 72], xmm1
	vmovsd qword ptr [rbp - 64], xmm0
	mov dword ptr [rbp - 52], ecx
	mov qword ptr [rbp - 120], rdi
	je .L2064e2
	mov edi, r13d
	call get_theme_font_index
	mov r15d, eax
	jmp .L2064e6
.L2064e2:
	push -1
	pop r15
.L2064e6:
	call get_active_theme_id
	mov ebx, eax
	xor eax, 33
	or eax, r13d
	sete al
	xor r14d, r14d
	test r15d, r15d
	js .L2066b2
	mov edi, dword ptr [rbp - 52]
	mov byte ptr [rbp - 41], al
	call get_shifted_accent_color
	lea rdi, [rbp - 1172]
	mov esi, r15d
	mov rdx, r12
	mov ecx, eax
	call shape_text_with_font
	test eax, eax
	je .L2066b2
	vcvtsi2sd xmm0, xmm15, dword ptr [rbp - 212]
	vmovapd xmm3, xmmword ptr [rbp - 112]
	vmovsd xmm1, qword ptr [rbp - 72]
	vsubsd xmm1, xmm1, qword ptr [rbp - 64]
	vmulsd xmm0, xmm3, xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + long_243050]
	vdivsd xmm2, xmm1, xmm0
	vcmpltsd xmm0, xmm1, xmm0
	vmulsd xmm2, xmm3, xmm2
	vblendvpd xmm4, xmm3, xmm2, xmm0
	test r13d, r13d
	jne .L206598
	push 13
	pop rdi
	vmovapd xmmword ptr [rbp - 112], xmm4
	call get_shifted_accent_color
	mov r14d, eax
	call get_theme_settings_block
	mov ecx, 268
	lea rdi, [rbp - 1172]
	mov esi, r14d
	bextr edx, dword ptr [rax + 40], ecx
	call set_shaped_text_fade
	vmovapd xmm4, xmmword ptr [rbp - 112]
.L206598:
	cmp ebx, 53
	jne .L2065e0
	test r13d, r13d
	vmovsd xmm0, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 72]
	vmovsd xmm2, qword ptr [rbp - 80]
	vmovsd xmm3, qword ptr [rbp - 88]
	vmovsd xmm5, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 120]
	lea rsi, [rbp - 1172]
	sete al
	cmp dword ptr [rbp - 52], 25
	sete cl
	or cl, al
	movzx edx, cl
	mov ecx, dword ptr [rbp - 48]
	call draw_styled_bitmap_text
	jmp .L2066ae
.L2065e0:
	cmp byte ptr [rbp - 41], 0
	mov r14, qword ptr [rbp - 120]
	vmovapd xmmword ptr [rbp - 112], xmm4
	je .L20661f
	vmovsd xmm0, qword ptr [rip + menu_pixel_scale]
	lea rdi, [rbp - 196]
	mov esi, 1056809
	mov edx, 255
	xor ecx, ecx
	vmulsd xmm0, xmm0, qword ptr [rip + pictures_long_242d48]
	vmulsd xmm0, xmm0, qword ptr [r14 + 24]
	call init_text_outline_style
	jmp .L206635
.L20661f:
	lea rdi, [rbp - 196]
	mov rsi, r14
	xor edx, edx
	call init_text_shadow_style
	cmp ebx, 51
	jne .L206677
.L206635:
	vmovsd xmm0, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 72]
	vmovsd xmm2, qword ptr [rbp - 80]
	vmovsd xmm3, qword ptr [rbp - 88]
	vmovapd xmm4, xmmword ptr [rbp - 112]
	vmovsd xmm5, qword ptr [rbp - 96]
	mov ecx, dword ptr [rbp - 48]
	lea rsi, [rbp - 1172]
	lea r9, [rbp - 196]
	mov rdi, r14
	mov edx, r15d
	mov r8d, 255
	call render_shaped_text
	jmp .L2066ae
.L206677:
	lea rsi, [rbp - 1172]
	push 1
	pop r8
	vmovsd xmm0, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 72]
	vmovsd xmm2, qword ptr [rbp - 80]
	vmovsd xmm3, qword ptr [rbp - 88]
	vmovapd xmm4, xmmword ptr [rbp - 112]
	vmovsd xmm5, qword ptr [rbp - 96]
	mov ecx, dword ptr [rbp - 48]
	mov rdi, r14
	mov edx, r15d
	call render_text_plain
.L2066ae:
	push 1
	pop r14
.L2066b2:
	mov eax, r14d
	add rsp, 1144
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_software_text_line, . - draw_software_text_line
.endif

// Clears a rectangle of a bitmap to transparent.
.ifndef FROM_C_clear_bitmap_rect
	.section .text.clear_bitmap_rect,"ax",@progbits
	.globl clear_bitmap_rect
	.type clear_bitmap_rect,@function
clear_bitmap_rect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	vmovsd qword ptr [rbp - 80], xmm3
	vmovsd qword ptr [rbp - 64], xmm2
	vmovsd xmm2, qword ptr [rdi + 24]
	mov r13d, dword ptr [rdi + 12]
	mov rbx, rdi
	vmovsd qword ptr [rbp - 72], xmm1
	mov edi, r13d
	vmulsd xmm0, xmm0, xmm2
	vmovsd qword ptr [rbp - 56], xmm2
	call round_and_clamp
	mov dword ptr [rbp - 44], eax
	mov edi, r13d
	vmovsd xmm0, qword ptr [rbp - 56]
	vmulsd xmm0, xmm0, qword ptr [rbp - 64]
	call round_and_clamp
	vmovsd xmm0, qword ptr [rbp - 72]
	mov rdi, rbx
	mov r14d, eax
	call scale_and_clip_row
	vmovsd xmm0, qword ptr [rbp - 80]
	mov rdi, rbx
	mov r15d, eax
	call scale_and_clip_row
	mov r12d, eax
	mov eax, dword ptr [rbp - 44]
	xor r13d, r14d
	or r13d, eax
	jne .L206763
	mov rdi, rbx
	mov esi, r15d
	mov edx, r12d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp clear_dirty_tiles
.L206763:
	sub r14d, eax
	jle .L206794
	shl eax, 2
	shl r14d, 2
	movsxd r13, eax
.L206772:
	cmp r15d, r12d
	jge .L206794
	mov edi, dword ptr [rbx + 8]
	xor esi, esi
	mov rdx, r14
	imul edi, r15d
	add rdi, qword ptr [rbx]
	add rdi, r13
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x71,0x98,0xdf,0xff
.else
	.byte 0x67,0xe8,0xfa,0x93,0xdf,0xff
.endif
	inc r15d
	jmp .L206772
.L206794:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size clear_bitmap_rect, . - clear_bitmap_rect
.endif

// Unsure: composes the rows of the current drawing target with vector operations.
.ifndef FROM_C_blend_drawing_target
	.section .text.blend_drawing_target,"ax",@progbits
	.globl blend_drawing_target
	.type blend_drawing_target,@function
blend_drawing_target:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov eax, dword ptr [rip + pictures_data_3183d8]
	mov ecx, dword ptr [rip + pictures_data_3183dc]
	mov rsi, qword ptr [rip + drawing_target_bitmap]
	mov r9, qword ptr [rip + drawing_target_state]
	mov rdi, qword ptr [rip + pictures_data_3183f8]
	mov dword ptr [rsp - 4], eax
	mov dword ptr [rsp - 8], ecx
	test r9, r9
	je .L206e7c
	mov eax, dword ptr [rsp - 8]
	mov ecx, 64
	vbroadcastss ymm2, dword ptr [rip + int_240138]
	vmovdqa ymm3, ymmword ptr [rip + block_244f40]
	vmovdqa ymm4, ymmword ptr [rip + block_244de0]
	mov ebx, 1
	xor r14d, r14d
	mov r15d, 256
	vpxor xmm0, xmm0, xmm0
	cdq
	idiv ecx
	lea rcx, [rsi + 16]
	movsxd rdx, dword ptr [rcx]
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
.L206827:
	movsxd rcx, dword ptr [rsi + 20]
	cmp rdx, rcx
	jge .L206e7c
	mov ebp, 4294967295
	test rdi, rdi
	je .L206841
	mov ebp, dword ptr [rdi + 4*rdx]
.L206841:
	mov r13d, dword ptr [rsi + 8]
	mov ecx, dword ptr [rsp - 4]
	xor r8d, r8d
	mov r12d, ecx
	imul r13d, edx
	add r13, qword ptr [rsi]
	xor ecx, ecx
	imul r12d, edx
	add r12, r9
.L20685f:
	cmp ecx, eax
	je .L206e6b
	vmovdqu ymm7, ymmword ptr [r13 + 64]
	vmovdqu ymm8, ymmword ptr [r13 + 96]
	vmovdqu ymm6, ymmword ptr [r13]
	vmovdqu ymm5, ymmword ptr [r13 + 32]
	shlx r11d, ebx, ecx
	vpor ymm8, ymm8, ymmword ptr [r13 + 160]
	vpor ymm7, ymm7, ymmword ptr [r13 + 128]
	vpor ymm7, ymm7, ymmword ptr [r13 + 192]
	vpor ymm8, ymm8, ymmword ptr [r13 + 224]
	vpor ymm8, ymm8, ymm5
	vpor ymm7, ymm7, ymm6
	vpor ymm7, ymm8, ymm7
	vextracti128 xmm8, ymm7, 1
	vpor xmm7, xmm8, xmm7
	vpshufd xmm8, xmm7, 238
	vpor xmm7, xmm8, xmm7
	vpshufd xmm8, xmm7, 85
	vpor xmm7, xmm8, xmm7
	vpsrld xmm8, xmm7, 16
	vpor xmm7, xmm8, xmm7
	vpsrlw xmm8, xmm7, 8
	vpor xmm7, xmm8, xmm7
	vmovd r10d, xmm7
	test r10b, r10b
	cmove r11d, r14d
	bt ebp, ecx
	jb .L2068fc
	test r10b, r10b
	je .L206e5b
.L2068fc:
	vpor ymm7, ymm6, ymm5
	vptest ymm7, ymm7
	je .L206a30
	vpbroadcastd ymm9, dword ptr [rip + int_2404fc]
	vbroadcastss ymm1, dword ptr [rip + int_240660]
	vpsrld ymm7, ymm5, 24
	vpsrld ymm8, ymm6, 24
	vpshufb ymm15, ymm5, ymm3
	vpshufb ymm14, ymm6, ymm3
	vcvtdq2ps ymm15, ymm15
	vcvtdq2ps ymm14, ymm14
	vpmaxud ymm10, ymm7, ymm9
	vpmaxud ymm9, ymm8, ymm9
	vcvtdq2ps ymm10, ymm10
	vcvtdq2ps ymm9, ymm9
	vdivps ymm11, ymm1, ymm10
	vdivps ymm10, ymm1, ymm9
	vpbroadcastd ymm9, dword ptr [rip + int_23fcfc]
	vpshufb ymm1, ymm5, ymm4
	vcvtdq2ps ymm1, ymm1
	vpand ymm13, ymm9, ymm5
	vpand ymm12, ymm9, ymm6
	vcvtdq2ps ymm13, ymm13
	vcvtdq2ps ymm12, ymm12
	vfmadd213ps ymm1, ymm11, ymm2
	vfmadd213ps ymm15, ymm11, ymm2
	vfmadd213ps ymm14, ymm10, ymm2
	vfmadd213ps ymm13, ymm11, ymm2
	vpshufb ymm11, ymm6, ymm4
	vfmadd213ps ymm12, ymm10, ymm2
	vcvtdq2ps ymm11, ymm11
	vcvttps2dq ymm14, ymm14
	vcvttps2dq ymm1, ymm1
	vfmadd213ps ymm11, ymm10, ymm2
	vcvttps2dq ymm10, ymm13
	vcvttps2dq ymm13, ymm15
	vpbroadcastd ymm15, dword ptr [rip + int_240220]
	vcvttps2dq ymm12, ymm12
	vpminsd ymm14, ymm14, ymm9
	vpminsd ymm1, ymm1, ymm9
	vcvttps2dq ymm11, ymm11
	vpslld ymm14, ymm14, 8
	vpslld ymm1, ymm1, 16
	vpminsd ymm12, ymm12, ymm9
	vpminsd ymm10, ymm10, ymm9
	vpminsd ymm13, ymm13, ymm9
	vpand ymm6, ymm15, ymm6
	vpand ymm5, ymm15, ymm5
	vpminsd ymm9, ymm11, ymm9
	vpor ymm6, ymm12, ymm6
	vpor ymm5, ymm10, ymm5
	vpslld ymm10, ymm13, 8
	vpor ymm5, ymm10, ymm5
	vpor ymm6, ymm14, ymm6
	vpslld ymm9, ymm9, 16
	vpor ymm1, ymm5, ymm1
	vpor ymm6, ymm9, ymm6
	vpcmpgtd ymm5, ymm8, ymm0
	vpand ymm6, ymm5, ymm6
	vpcmpgtd ymm5, ymm7, ymm0
	vpand ymm5, ymm5, ymm1
.L206a30:
	vmovdqu ymmword ptr [r12], ymm6
	vmovdqu ymmword ptr [r12 + 32], ymm5
	vmovdqu ymm6, ymmword ptr [r13 + 64]
	vmovdqu ymm5, ymmword ptr [r13 + 96]
	vpor ymm1, ymm6, ymm5
	vptest ymm1, ymm1
	je .L206b7a
	vpbroadcastd ymm1, dword ptr [rip + int_2404fc]
	vbroadcastss ymm10, dword ptr [rip + int_240660]
	vpsrld ymm7, ymm5, 24
	vpsrld ymm8, ymm6, 24
	vpshufb ymm14, ymm5, ymm3
	vpshufb ymm15, ymm5, ymm4
	vcvtdq2ps ymm14, ymm14
	vcvtdq2ps ymm15, ymm15
	vpmaxud ymm9, ymm7, ymm1
	vpmaxud ymm1, ymm8, ymm1
	vpcmpgtd ymm7, ymm7, ymm0
	vcvtdq2ps ymm9, ymm9
	vcvtdq2ps ymm1, ymm1
	vdivps ymm11, ymm10, ymm9
	vpbroadcastd ymm9, dword ptr [rip + int_23fcfc]
	vdivps ymm10, ymm10, ymm1
	vpand ymm12, ymm9, ymm5
	vpand ymm1, ymm9, ymm6
	vcvtdq2ps ymm13, ymm12
	vcvtdq2ps ymm12, ymm1
	vpshufb ymm1, ymm6, ymm3
	vcvtdq2ps ymm1, ymm1
	vfmadd213ps ymm14, ymm11, ymm2
	vfmadd213ps ymm15, ymm11, ymm2
	vfmadd213ps ymm13, ymm11, ymm2
	vpshufb ymm11, ymm6, ymm4
	vfmadd213ps ymm12, ymm10, ymm2
	vcvtdq2ps ymm11, ymm11
	vfmadd213ps ymm1, ymm10, ymm2
	vfmadd213ps ymm11, ymm10, ymm2
	vcvttps2dq ymm10, ymm13
	vcvttps2dq ymm13, ymm14
	vcvttps2dq ymm14, ymm15
	vpbroadcastd ymm15, dword ptr [rip + int_240220]
	vcvttps2dq ymm12, ymm12
	vcvttps2dq ymm1, ymm1
	vcvttps2dq ymm11, ymm11
	vpminsd ymm12, ymm12, ymm9
	vpminsd ymm10, ymm10, ymm9
	vpminsd ymm13, ymm13, ymm9
	vpminsd ymm14, ymm14, ymm9
	vpminsd ymm1, ymm1, ymm9
	vpslld ymm1, ymm1, 8
	vpand ymm6, ymm15, ymm6
	vpand ymm5, ymm15, ymm5
	vpor ymm6, ymm12, ymm6
	vpminsd ymm9, ymm11, ymm9
	vpor ymm5, ymm10, ymm5
	vpor ymm1, ymm6, ymm1
	vpslld ymm6, ymm9, 16
	vpor ymm1, ymm1, ymm6
	vpslld ymm6, ymm13, 8
	vpor ymm5, ymm5, ymm6
	vpslld ymm6, ymm14, 16
	vpor ymm5, ymm5, ymm6
	vpcmpgtd ymm6, ymm8, ymm0
	vpand ymm6, ymm6, ymm1
	vpand ymm5, ymm7, ymm5
.L206b7a:
	vmovdqu ymmword ptr [r12 + 64], ymm6
	vmovdqu ymmword ptr [r12 + 96], ymm5
	vmovdqu ymm6, ymmword ptr [r13 + 128]
	vmovdqu ymm5, ymmword ptr [r13 + 160]
	vpor ymm1, ymm6, ymm5
	vptest ymm1, ymm1
	je .L206ccb
	vpbroadcastd ymm1, dword ptr [rip + int_2404fc]
	vbroadcastss ymm10, dword ptr [rip + int_240660]
	vpsrld ymm7, ymm5, 24
	vpsrld ymm8, ymm6, 24
	vpshufb ymm14, ymm5, ymm3
	vpshufb ymm15, ymm5, ymm4
	vcvtdq2ps ymm14, ymm14
	vcvtdq2ps ymm15, ymm15
	vpmaxud ymm9, ymm7, ymm1
	vpmaxud ymm1, ymm8, ymm1
	vpcmpgtd ymm7, ymm7, ymm0
	vcvtdq2ps ymm9, ymm9
	vcvtdq2ps ymm1, ymm1
	vdivps ymm11, ymm10, ymm9
	vpbroadcastd ymm9, dword ptr [rip + int_23fcfc]
	vdivps ymm10, ymm10, ymm1
	vpand ymm12, ymm9, ymm5
	vpand ymm1, ymm9, ymm6
	vcvtdq2ps ymm13, ymm12
	vcvtdq2ps ymm12, ymm1
	vpshufb ymm1, ymm6, ymm3
	vcvtdq2ps ymm1, ymm1
	vfmadd213ps ymm14, ymm11, ymm2
	vfmadd213ps ymm15, ymm11, ymm2
	vfmadd213ps ymm13, ymm11, ymm2
	vpshufb ymm11, ymm6, ymm4
	vfmadd213ps ymm12, ymm10, ymm2
	vcvtdq2ps ymm11, ymm11
	vfmadd213ps ymm1, ymm10, ymm2
	vfmadd213ps ymm11, ymm10, ymm2
	vcvttps2dq ymm10, ymm13
	vcvttps2dq ymm13, ymm14
	vcvttps2dq ymm14, ymm15
	vpbroadcastd ymm15, dword ptr [rip + int_240220]
	vcvttps2dq ymm12, ymm12
	vcvttps2dq ymm1, ymm1
	vcvttps2dq ymm11, ymm11
	vpminsd ymm12, ymm12, ymm9
	vpminsd ymm10, ymm10, ymm9
	vpminsd ymm13, ymm13, ymm9
	vpminsd ymm14, ymm14, ymm9
	vpminsd ymm1, ymm1, ymm9
	vpslld ymm1, ymm1, 8
	vpand ymm6, ymm15, ymm6
	vpand ymm5, ymm15, ymm5
	vpor ymm6, ymm12, ymm6
	vpminsd ymm9, ymm11, ymm9
	vpor ymm5, ymm10, ymm5
	vpor ymm1, ymm6, ymm1
	vpslld ymm6, ymm9, 16
	vpor ymm1, ymm1, ymm6
	vpslld ymm6, ymm13, 8
	vpor ymm5, ymm5, ymm6
	vpslld ymm6, ymm14, 16
	vpor ymm5, ymm5, ymm6
	vpcmpgtd ymm6, ymm8, ymm0
	vpand ymm6, ymm6, ymm1
	vpand ymm5, ymm7, ymm5
.L206ccb:
	vmovdqu ymmword ptr [r12 + 128], ymm6
	vmovdqu ymmword ptr [r12 + 160], ymm5
	vmovdqu ymm6, ymmword ptr [r13 + 192]
	vmovdqu ymm5, ymmword ptr [r13 + 224]
	vpor ymm1, ymm6, ymm5
	vptest ymm1, ymm1
	je .L206e22
	vpbroadcastd ymm1, dword ptr [rip + int_2404fc]
	vbroadcastss ymm10, dword ptr [rip + int_240660]
	vpsrld ymm7, ymm5, 24
	vpsrld ymm8, ymm6, 24
	vpshufb ymm14, ymm5, ymm3
	vpshufb ymm15, ymm5, ymm4
	vcvtdq2ps ymm14, ymm14
	vcvtdq2ps ymm15, ymm15
	vpmaxud ymm9, ymm7, ymm1
	vpmaxud ymm1, ymm8, ymm1
	vpcmpgtd ymm7, ymm7, ymm0
	vcvtdq2ps ymm9, ymm9
	vcvtdq2ps ymm1, ymm1
	vdivps ymm11, ymm10, ymm9
	vpbroadcastd ymm9, dword ptr [rip + int_23fcfc]
	vdivps ymm10, ymm10, ymm1
	vpand ymm12, ymm9, ymm5
	vpand ymm1, ymm9, ymm6
	vcvtdq2ps ymm13, ymm12
	vcvtdq2ps ymm12, ymm1
	vpshufb ymm1, ymm6, ymm3
	vcvtdq2ps ymm1, ymm1
	vfmadd213ps ymm14, ymm11, ymm2
	vfmadd213ps ymm15, ymm11, ymm2
	vfmadd213ps ymm13, ymm11, ymm2
	vpshufb ymm11, ymm6, ymm4
	vfmadd213ps ymm12, ymm10, ymm2
	vcvtdq2ps ymm11, ymm11
	vfmadd213ps ymm1, ymm10, ymm2
	vfmadd213ps ymm11, ymm10, ymm2
	vcvttps2dq ymm10, ymm13
	vcvttps2dq ymm13, ymm14
	vcvttps2dq ymm14, ymm15
	vpbroadcastd ymm15, dword ptr [rip + int_240220]
	vcvttps2dq ymm12, ymm12
	vcvttps2dq ymm1, ymm1
	vcvttps2dq ymm11, ymm11
	vpminsd ymm12, ymm12, ymm9
	vpminsd ymm10, ymm10, ymm9
	vpminsd ymm13, ymm13, ymm9
	vpminsd ymm14, ymm14, ymm9
	vpminsd ymm1, ymm1, ymm9
	vpslld ymm1, ymm1, 8
	vpand ymm6, ymm15, ymm6
	vpand ymm5, ymm15, ymm5
	vpor ymm6, ymm12, ymm6
	vpminsd ymm9, ymm11, ymm9
	vpor ymm5, ymm10, ymm5
	vpor ymm1, ymm6, ymm1
	vpslld ymm6, ymm9, 16
	vpor ymm1, ymm1, ymm6
	vpslld ymm6, ymm13, 8
	vpor ymm5, ymm5, ymm6
	vpslld ymm6, ymm14, 16
	vpor ymm5, ymm5, ymm6
	vpcmpgtd ymm6, ymm8, ymm0
	vpand ymm6, ymm6, ymm1
	vpand ymm5, ymm7, ymm5
.L206e22:
	vmovdqu ymmword ptr [r12 + 192], ymm6
	vmovdqu ymmword ptr [r12 + 224], ymm5
	test r10b, r10b
	je .L206e5b
	xor r10d, r10d
.L206e3e:
	cmp r10, 256
	je .L206e5b
	vmovdqu ymmword ptr [r13 + r10 + 32], ymm0
	vmovdqu ymmword ptr [r13 + r10], ymm0
	add r10, 64
	jmp .L206e3e
.L206e5b:
	or r8d, r11d
	inc ecx
	add r13, r15
	add r12, r15
	jmp .L20685f
.L206e6b:
	test rdi, rdi
	je .L206e74
	mov dword ptr [rdi + 4*rdx], r8d
.L206e74:
	inc rdx
	jmp .L206827
.L206e7c:
	mov eax, dword ptr [rsp - 4]
	mov ecx, dword ptr [rsp - 8]
	mov qword ptr [rsi], r9
	mov dword ptr [rsi + 8], eax
	mov dword ptr [rsi + 12], ecx
	lea rcx, [rsi + 16]
	mov rax, qword ptr [rip + drawing_target_bounds]
	mov qword ptr [rcx + 16], rax
	vmovups xmm0, xmmword ptr [rip + pictures_data_3183e0]
	vmovups xmmword ptr [rcx], xmm0
	mov qword ptr [rsi + 40], rdi
	vmovups xmm0, xmmword ptr [rip + pictures_data_318400]
	vmovups xmmword ptr [rsi + 48], xmm0
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size blend_drawing_target, . - blend_drawing_target
.endif

// Converts a coordinate to a pixel row inside the clip range.
.ifndef FROM_C_scale_and_clip_row
	.section .text.scale_and_clip_row,"ax",@progbits
	.globl scale_and_clip_row
	.type scale_and_clip_row,@function
scale_and_clip_row:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	vmulsd xmm0, xmm0, qword ptr [rdi + 24]
	mov rbx, rdi
	mov edi, dword ptr [rdi + 20]
	call round_and_clamp
	mov ecx, dword ptr [rbx + 16]
	cmp eax, ecx
	cmovle eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size scale_and_clip_row, . - scale_and_clip_row
.endif

// Unsure: stores a new fade position in a shaped text.
.ifndef FROM_C_set_shaped_text_fade
	.section .text.set_shaped_text_fade,"ax",@progbits
	.globl set_shaped_text_fade
	.type set_shaped_text_fade,@function
set_shaped_text_fade:
	cmp dword ptr [rdi + 964], 0
	je .L206f12
	cmp dword ptr [rdi + 320], esi
	je .L206f12
	cmp edx, 1
	push 2
	pop rax
	sbb eax, 0
	mov dword ptr [rdi + 968], eax
	mov dword ptr [rdi + 972], esi
.L206f12:
	ret
	.size set_shaped_text_fade, . - set_shaped_text_fade
.endif

// Draws text with one of the outline or shadow styles.
.ifndef FROM_C_draw_styled_bitmap_text
	.section .text.draw_styled_bitmap_text,"ax",@progbits
	.globl draw_styled_bitmap_text
	.type draw_styled_bitmap_text,@function
draw_styled_bitmap_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r12d, edx
	mov r14, rsi
	mov r15, rdi
	vmovsd qword ptr [rbp - 96], xmm5
	mov dword ptr [rbp - 44], ecx
	vmovsd qword ptr [rbp - 88], xmm4
	vmovsd qword ptr [rbp - 80], xmm3
	vmovsd qword ptr [rbp - 72], xmm2
	vmovsd qword ptr [rbp - 64], xmm1
	vmovsd qword ptr [rbp - 56], xmm0
	cmp edx, 1
	jne .L206f6f
	push 8
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rip + long_243808]
	mov esi, eax
	mov edx, 220
	jmp .L206f7e
.L206f6f:
	vmovsd xmm0, qword ptr [rip + long_2433e0]
	xor esi, esi
	mov edx, 178
.L206f7e:
	vmulsd xmm0, xmm0, qword ptr [rip + menu_pixel_scale]
	lea r13, [rbp - 172]
	xor ecx, ecx
	xor ebx, ebx
	mov rdi, r13
	vmulsd xmm0, xmm0, qword ptr [r15 + 24]
	call init_text_outline_style
	test r12d, r12d
	cmovne rbx, r13
	push 3
	pop rdx
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rbp - 72]
	vmovsd xmm3, qword ptr [rbp - 80]
	vmovsd xmm4, qword ptr [rbp - 88]
	vmovsd xmm5, qword ptr [rbp - 96]
	mov ecx, dword ptr [rbp - 44]
	mov rdi, r15
	mov rsi, r14
	mov r8d, 240
	mov r9, rbx
	call render_shaped_text
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_styled_bitmap_text, . - draw_styled_bitmap_text
.endif

// Fills an outline style with colour, alpha and pixel offsets.
.ifndef FROM_C_init_text_outline_style
	.section .text.init_text_outline_style,"ax",@progbits
	.globl init_text_outline_style
	.type init_text_outline_style,@function
init_text_outline_style:
	vmovsd xmm1, qword ptr [rip + long_2436a0]
	vucomisd xmm0, qword ptr [rip + long_244730]
	mov rax, rdi
	vaddsd xmm2, xmm0, xmm1
	vcvttsd2si edi, xmm2
	push 12
	pop r8
	vmovsd xmm2, qword ptr [rip + long_243370]
	cmovbe r8d, edi
	vucomisd xmm2, xmm0
	push 1
	pop rdi
	cmovbe edi, r8d
	xor r8d, r8d
	test ecx, ecx
	mov dword ptr [rax], esi
	mov dword ptr [rax + 4], edx
	vcvtsi2sd xmm0, xmm15, edi
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x33,0xbf,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x1c,0xbf,0x03,0x00
.endif
	vpmovsxbd ymm1, qword ptr [rip + pictures_long_242828]
	sete r8b
	lea r8d, [4*r8 + 4]
	mov dword ptr [rax + 8], r8d
	vcvttsd2si ecx, xmm0
	cmovne ecx, edi
	vmovd xmm0, ecx
	neg ecx
	vpinsrd xmm0, xmm0, ecx, 1
	mov ecx, edi
	vpermd ymm0, ymm1, ymm0
	neg ecx
	vmovdqu ymmword ptr [rax + 12], ymm0
	mov dword ptr [rax + 44], edi
	and dword ptr [rax + 48], 0
	mov dword ptr [rax + 52], ecx
	and qword ptr [rax + 56], 0
	mov dword ptr [rax + 64], edi
	and dword ptr [rax + 68], 0
	mov dword ptr [rax + 72], ecx
	vzeroupper
	ret
	.size init_text_outline_style, . - init_text_outline_style
.endif

// Sets up a shadow style sized to the scale.
.ifndef FROM_C_init_text_shadow_style
	.section .text.init_text_shadow_style,"ax",@progbits
	.globl init_text_shadow_style
	.type init_text_shadow_style,@function
init_text_shadow_style:
	xor eax, eax
	test edx, edx
	lea rcx, [rip + pictures_data_241480]
	sete al
	vmovsd xmm0, qword ptr [rcx + 8*rax]
	vmulsd xmm0, xmm0, qword ptr [rip + menu_pixel_scale]
	vmulsd xmm0, xmm0, qword ptr [rsi + 24]
	push 1
	pop rcx
	xor esi, esi
	mov edx, 159
	jmp init_text_outline_style
	.size init_text_shadow_style, . - init_text_shadow_style
.endif

// Renders shaped glyphs into a bitmap with colour, gradient and effects.
.ifndef FROM_C_render_shaped_text
	.section .text.render_shaped_text,"ax",@progbits
	.globl render_shaped_text
	.type render_shaped_text,@function
render_shaped_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 392
	mov eax, dword ptr [rsi + 960]
	mov qword ptr [rbp - 176], r9
	mov qword ptr [rbp - 264], r8
	mov qword ptr [rbp - 168], rdi
	test eax, eax
	je .L207ea0
	vucomisd xmm0, xmm1
	jae .L207ea0
	vxorpd xmm6, xmm6, xmm6
	vucomisd xmm6, xmm3
	jae .L207ea0
	mov rdi, qword ptr [rbp - 168]
	mov r8d, edx
	cmp qword ptr [rdi], 0
	je .L207ea0
	mov rdx, qword ptr [rbp - 168]
	vmovsd qword ptr [rbp - 288], xmm1
	vsubsd xmm1, xmm1, xmm0
	vcvtsi2sd xmm6, xmm15, eax
	vminsd xmm4, xmm4, xmm3
	vcvtsi2ss xmm7, xmm15, eax
	vcvtsi2sd xmm8, xmm15, ecx
	mov r12, rsi
	lea rsi, [rip + data_2c45a0]
	vfmadd213sd xmm5, xmm3, xmm2
	xor r9d, r9d
	xor ecx, ecx
	mov dword ptr [rbp - 100], r8d
	vmovsd qword ptr [rbp - 120], xmm3
	vmovsd qword ptr [rbp - 64], xmm2
	vmovsd xmm9, qword ptr [rdx + 24]
	movsxd rdx, r8d
	mov qword ptr [rbp - 416], rdx
	imul rdx, rdx, 6
	movzx eax, word ptr [rdx + rsi + 2]
	mov rsi, qword ptr [rbp - 176]
	xor edx, edx
	vmulsd xmm1, xmm9, xmm1
	vmulsd xmm4, xmm9, xmm4
	vmulsd xmm4, xmm4, qword ptr [rip + long_243050]
	vdivsd xmm6, xmm1, xmm6
	vcvtsd2ss xmm4, xmm4, xmm4
	vmovss dword ptr [rbp - 68], xmm4
	vcvtsd2ss xmm6, xmm6, xmm6
	vminss xmm6, xmm4, xmm6
	vmovss dword ptr [rbp - 52], xmm6
	vmulss xmm6, xmm6, xmm7
	vmovsd xmm7, qword ptr [rip + long_2436a0]
	vcvtss2sd xmm6, xmm6, xmm6
	vsubsd xmm1, xmm1, xmm6
	vmulsd xmm1, xmm8, xmm1
	vmulsd xmm1, xmm1, xmm7
	vfmadd231sd xmm1, xmm0, xmm9
	vmovsd qword ptr [rbp - 248], xmm1
	vcvtsi2ss xmm1, xmm15, eax
	vmulss xmm1, xmm1, xmm4
	vcvtss2sd xmm1, xmm1, xmm1
	vfmadd231sd xmm1, xmm9, xmm5
	vaddsd xmm1, xmm1, xmm7
	vroundsd xmm1, xmm1, xmm1, 9
	vcvttsd2si eax, xmm1
	mov qword ptr [rbp - 336], rax
	lea rax, [rsi + 12]
.L207209:
	test rsi, rsi
	je .L207250
	movsxd rsi, dword ptr [rsi + 8]
	cmp rcx, rsi
	jge .L20724d
	xor esi, esi
.L207219:
	cmp rsi, 2
	je .L20723d
	mov edi, dword ptr [rax + 4*rsi]
	mov r8d, edi
	neg r8d
	cmp edx, r8d
	cmovg r8d, edx
	cmp edi, edx
	cmovg r8d, edi
	inc rsi
	mov edx, r8d
	jmp .L207219
.L20723d:
	mov rsi, qword ptr [rbp - 176]
	inc rcx
	add rax, 8
	jmp .L207209
.L20724d:
	mov r9d, edx
.L207250:
	mov r15, qword ptr [rbp - 168]
	vcvtsi2sd xmm1, xmm15, r9d
	mov qword ptr [rbp - 392], r9
	vmovsd qword ptr [rbp - 384], xmm9
	vfmsub213sd xmm0, xmm9, xmm1
	vmovsd qword ptr [rbp - 280], xmm1
	mov ebx, dword ptr [r15 + 12]
	mov edi, ebx
	call round_and_clamp
	vmovsd xmm0, qword ptr [rbp - 288]
	vmovsd xmm1, qword ptr [rbp - 384]
	mov edi, ebx
	mov r13d, eax
	vfmadd213sd xmm0, xmm1, qword ptr [rbp - 280]
	call round_and_clamp
	vmovsd xmm0, qword ptr [rbp - 64]
	mov rdi, r15
	mov r14d, eax
	call scale_and_clip_row
	vmovsd xmm0, qword ptr [rbp - 64]
	mov rdi, r15
	mov ebx, eax
	vaddsd xmm0, xmm0, qword ptr [rbp - 120]
	call scale_and_clip_row
	mov rdx, qword ptr [rbp - 336]
	vmovsd xmm2, qword ptr [rbp - 248]
	mov qword ptr [rbp - 128], r13
	mov qword ptr [rbp - 256], r14
	mov ecx, edx
	add edx, 4294966912
	sub ecx, ebx
	cmp ecx, 385
	mov ecx, eax
	cmovl edx, ebx
	sub ecx, edx
	mov qword ptr [rbp - 112], rdx
	add edx, 512
	cmp ecx, 513
	mov ecx, dword ptr [rbp - 100]
	cmovl edx, eax
	mov qword ptr [rbp - 232], rdx
	cmp r14d, r13d
	jle .L207ea0
	mov rax, qword ptr [rbp - 232]
	cmp eax, dword ptr [rbp - 112]
	jle .L207ea0
	vmovd xmm0, dword ptr [rbp - 52]
	shl ecx, 11
	mov qword ptr [rbp - 240], r12
	mov dword ptr [rbp - 100], ecx
	vmovd eax, xmm0
	vmovd xmm0, dword ptr [rbp - 68]
	imul eax, eax, 31
	vmovd ecx, xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	xor eax, ecx
	mov rcx, qword ptr [rbp - 128]
	mov dword ptr [rbp - 324], eax
	mov rax, qword ptr [rbp - 256]
	lea esi, [rcx - 32]
	movsxd rcx, ecx
	add eax, 32
	mov dword ptr [rbp - 308], esi
	movsxd rsi, esi
	mov dword ptr [rbp - 304], eax
	mov rax, qword ptr [rbp - 112]
	mov qword ptr [rbp - 408], rsi
	vmovaps xmmword ptr [rbp - 432], xmm0
	lea edx, [rax - 32]
	cdqe
	imul rax, rax, 1248
	mov dword ptr [rbp - 204], edx
	mov rdx, qword ptr [rbp - 232]
	add rax, rcx
	mov ecx, 642080
	add edx, 32
	sub rcx, rax
	mov dword ptr [rbp - 300], edx
	mov qword ptr [rbp - 400], rcx
	xor ecx, ecx
.L2073d0:
	mov r13d, dword ptr [rbp - 100]
	cmp ecx, dword ptr [r12 + 964]
	jge .L207ea0
	movsxd rax, ecx
	xor edx, edx
	vmovapd xmm3, xmm2
	vmovsd qword ptr [rbp - 248], xmm2
	mov qword ptr [rbp - 192], rax
	mov rax, qword ptr [rbp - 112]
	mov qword ptr [rbp - 80], rax
	mov rax, qword ptr [rbp - 232]
	mov esi, eax
	mov rax, qword ptr [rbp - 128]
	mov dword ptr [rbp - 44], eax
	mov rax, qword ptr [rbp - 256]
	mov dword ptr [rbp - 48], eax
.L20741c:
	cmp edx, 2
	je .L207c95
	mov dword ptr [rbp - 140], edx
	mov rdx, qword ptr [rbp - 192]
	vmovapd xmm3, xmm2
	mov qword ptr [rbp - 184], rsi
.L20743d:
	movsxd rax, dword ptr [r12 + 964]
	cmp rdx, rax
	jge .L207bba
	mov rcx, qword ptr [rbp - 192]
	mov eax, dword ptr [r12 + 4*rdx + 320]
	cmp eax, dword ptr [r12 + 4*rcx + 320]
	jne .L207bba
	imul r9, qword ptr [rbp - 416], 3724
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	movzx r15d, word ptr [r12 + 2*rdx]
	mov r14, qword ptr [rip + font_glyph_tables]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xa9,0x05,0x0d,0xc2,0x03,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xa9,0x05,0xf6,0xc1,0x03,0x00
.endif
	imul rcx, r15, 14
	add r14, r9
	cmp word ptr [rcx + r14 + 2], 0
	je .L207b8b
	vroundsd xmm0, xmm0, xmm0, 9
	add r14, rcx
	mov esi, dword ptr [rbp - 324]
	or r15d, r13d
	mov qword ptr [rbp - 88], rdx
	mov rdx, qword ptr [rip + long_3104a8]
	xor r8d, r8d
	vcvttsd2si r10d, xmm0
	lea rdi, [rdx + 1320960]
	mov qword ptr [rbp - 352], rdx
	mov eax, r10d
	and eax, 3
	mov ecx, eax
	shl ecx, 9
	or r15d, ecx
	inc r15d
	xor esi, r15d
	imul esi, esi, 2654435761
	shr esi, 22
	imul rcx, rsi, 24
	inc esi
	lea rdx, [rdx + rcx + 1320960]
	mov rbx, rdx
.L207507:
	mov ecx, dword ptr [rbx + 8]
	test ecx, ecx
	je .L20754e
	cmp r8d, 23
	ja .L20754e
	cmp ecx, r15d
	jne .L207538
	vmovss xmm0, dword ptr [rbx]
	vucomiss xmm0, dword ptr [rbp - 52]
	jne .L207538
	jp .L207538
	vmovss xmm0, dword ptr [rbx + 4]
	vucomiss xmm0, dword ptr [rbp - 68]
	jne .L207538
	jnp .L2079fe
.L207538:
	lea ecx, [rsi + r8]
	inc r8d
	and ecx, 1023
	imul rbx, rcx, 24
	add rbx, rdi
	jmp .L207507
.L20754e:
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm4, xmm0, dword ptr [rip + int_240038]
	movsx eax, word ptr [r14 + 6]
	vmovss xmm1, dword ptr [rbp - 52]
	vcvtsi2ss xmm0, xmm15, eax
	movsx eax, word ptr [r14 + 10]
	vfmadd213ss xmm0, xmm1, xmm4
	vmovss dword ptr [rbp - 288], xmm4
	vroundss xmm0, xmm0, xmm0, 9
	vcvttss2si r8d, xmm0
	vcvtsi2ss xmm0, xmm15, eax
	mov dword ptr [rbp - 212], r8d
	vfmadd213ss xmm0, xmm1, xmm4
	vroundss xmm0, xmm0, xmm0, 10
	vcvttss2si r11d, xmm0
	sub r11d, r8d
	cmp r11d, 383
	jg .L207937
	movsx eax, word ptr [r14 + 12]
	vmovss xmm1, dword ptr [rbp - 68]
	neg eax
	vcvtsi2ss xmm0, xmm15, eax
	movsx eax, word ptr [r14 + 8]
	neg eax
	vmulss xmm0, xmm1, xmm0
	vroundss xmm0, xmm0, xmm0, 9
	vcvttss2si r8d, xmm0
	vcvtsi2ss xmm0, xmm15, eax
	mov dword ptr [rbp - 208], r8d
	vmulss xmm0, xmm1, xmm0
	vroundss xmm0, xmm0, xmm0, 10
	vcvttss2si esi, xmm0
	sub esi, r8d
	lea eax, [rsi - 385]
	cmp eax, 4294966912
	jb .L207937
	mov r8d, r11d
	mov dword ptr [rbp - 320], r10d
	mov qword ptr [rbp - 272], r9
	vmovsd qword ptr [rbp - 136], xmm3
	and r8d, -32
	add r8d, 32
	test ecx, ecx
	jne .L20763f
	mov rcx, qword ptr [rbp - 352]
	mov eax, r8d
	imul eax, esi
	add eax, dword ptr [rcx + 1345536]
	cmp eax, 1048577
	jb .L20764b
.L20763f:
	mov rbx, rdx
	mov ecx, 24580
	xor eax, eax
	rep stosb byte ptr es:[rdi], al
.L20764b:
	inc r11d
	mov qword ptr [rbp - 344], rsi
	mov dword ptr [rbp - 312], r8d
	mov edi, r11d
	mov dword ptr [rbp - 316], r11d
	vzeroupper
	call clear_coverage_buffer
	vcvtsi2ss xmm0, xmm15, dword ptr [rbp - 212]
	movzx eax, word ptr [r14]
	mov rcx, qword ptr [rip + pictures_long_2d1700]
	and qword ptr [rbp - 296], 0
	and qword ptr [rbp - 96], 0
	and qword ptr [rbp - 200], 0
	xor r13d, r13d
	vxorpd xmm2, xmm2, xmm2
	vxorpd xmm3, xmm3, xmm3
	lea r12, [rcx + 4*rax + 2]
	xor eax, eax
	xor ecx, ecx
	vmovss dword ptr [rbp - 280], xmm0
	vcvtsi2ss xmm0, xmm15, dword ptr [rbp - 208]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 432]
	vmovaps xmmword ptr [rbp - 384], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 220], xmm0
	vmovss dword ptr [rbp - 148], xmm0
	vmovss dword ptr [rbp - 216], xmm0
	vmovss dword ptr [rbp - 144], xmm0
.L2076ee:
	movzx edx, word ptr [r14 + 2]
	cmp r13, rdx
	jae .L207940
	movsx esi, word ptr [r12 + 4*r13 - 2]
	vmovss xmm1, dword ptr [rbp - 288]
	mov edx, esi
	sar edx
	vcvtsi2ss xmm0, xmm15, edx
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 52]
	vsubss xmm4, xmm0, dword ptr [rbp - 280]
	vmovss dword ptr [rbp - 368], xmm4
	vmovss dword ptr [rbp - 64], xmm4
	movsx edx, word ptr [r12 + 4*r13]
	mov edi, edx
	sar edi
	vcvtsi2ss xmm5, xmm15, edi
	vmovaps xmm0, xmmword ptr [rbp - 384]
	vfnmadd132ss xmm5, xmm0, dword ptr [rbp - 68]
	vmovss dword ptr [rbp - 364], xmm5
	vmovss dword ptr [rbp - 120], xmm5
	test ecx, ecx
	je .L20781e
	test sil, 1
	jne .L20784d
	test eax, eax
	je .L2077ef
	vaddss xmm0, xmm4, dword ptr [rbp - 144]
	vmovss xmm1, dword ptr [rip + int_240138]
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 200]
	lea rdx, [rbp - 360]
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 152], xmm0
	vmovss dword ptr [rbp - 360], xmm0
	vaddss xmm0, xmm5, dword ptr [rbp - 148]
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 156], xmm0
	vmovss dword ptr [rbp - 356], xmm0
	call rasterize_quadratic_curve
	vmovss xmm3, dword ptr [rbp - 152]
	vmovss xmm2, dword ptr [rbp - 156]
	vmovss xmm5, dword ptr [rbp - 120]
	vmovss xmm4, dword ptr [rbp - 64]
	vmovss dword ptr [rbp - 96], xmm3
	vmovss dword ptr [rbp - 92], xmm2
	movzx edx, word ptr [r12 + 4*r13]
.L2077ef:
	vmovss dword ptr [rbp - 200], xmm4
	vmovss dword ptr [rbp - 196], xmm5
	test dl, 1
	jne .L20786a
	vmovss dword ptr [rbp - 148], xmm5
	vmovss dword ptr [rbp - 144], xmm4
	push 1
	pop rcx
	mov eax, ecx
	jmp .L20792f
.L20781e:
	vmovss dword ptr [rbp - 96], xmm4
	vmovss dword ptr [rbp - 296], xmm4
	vmovss dword ptr [rbp - 92], xmm5
	vmovss dword ptr [rbp - 292], xmm5
	vmovss dword ptr [rbp - 220], xmm5
	vmovss dword ptr [rbp - 216], xmm4
	jmp .L2078f0
.L20784d:
	test eax, eax
	je .L2078c2
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 200]
	lea rdx, [rbp - 368]
	call rasterize_quadratic_curve
	jmp .L2078d7
.L20786a:
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 200]
	lea rdx, [rbp - 296]
	vmovss dword ptr [rbp - 156], xmm2
	vmovss dword ptr [rbp - 152], xmm3
	call rasterize_quadratic_curve
	vmovss xmm0, dword ptr [rbp - 120]
	vmovss xmm1, dword ptr [rbp - 64]
	vmovss xmm3, dword ptr [rbp - 152]
	vmovss xmm2, dword ptr [rbp - 156]
	xor ecx, ecx
	vmovss dword ptr [rbp - 148], xmm0
	vmovss dword ptr [rbp - 144], xmm1
	push 1
	pop rax
	jmp .L20792f
.L2078c2:
	vmovapd xmm0, xmm3
	vmovapd xmm1, xmm2
	vmovaps xmm2, xmm4
	vmovaps xmm3, xmm5
	call rasterize_line_coverage
.L2078d7:
	vmovss xmm4, dword ptr [rbp - 64]
	vmovss xmm5, dword ptr [rbp - 120]
	vmovss dword ptr [rbp - 96], xmm4
	vmovss dword ptr [rbp - 92], xmm5
	movzx edx, word ptr [r12 + 4*r13]
.L2078f0:
	xor eax, eax
	test dl, 1
	jne .L207904
	vmovaps xmm2, xmm5
	vmovaps xmm3, xmm4
	push 1
	pop rcx
	jmp .L20792f
.L207904:
	vmovss xmm2, dword ptr [rbp - 216]
	vmovss xmm3, dword ptr [rbp - 220]
	vmovaps xmm0, xmm4
	vmovaps xmm1, xmm5
	call rasterize_line_coverage
	vmovss xmm2, dword ptr [rbp - 120]
	vmovss xmm3, dword ptr [rbp - 64]
	xor eax, eax
	xor ecx, ecx
.L20792f:
	inc r13
	jmp .L2076ee
.L207937:
	mov rdx, qword ptr [rbp - 88]
	jmp .L207b8b
.L207940:
	mov r12d, dword ptr [rbp - 312]
	mov r13, qword ptr [rbp - 352]
	xor esi, esi
	mov ecx, r12d
	imul ecx, dword ptr [rbp - 344]
	mov eax, dword ptr [r13 + 1345536]
	lea r14, [r13 + rax + 1345540]
	mov rdi, r14
	movsxd rdx, ecx
	mov qword ptr [rbp - 64], rdx
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x87,0x86,0xdf,0xff
.else
	.byte 0x67,0xe8,0x10,0x82,0xdf,0xff
.endif
	mov rdi, r14
	mov esi, r12d
	call accumulate_coverage_to_bytes
	vmovss xmm0, dword ptr [rbp - 52]
	vmovss xmm1, dword ptr [rbp - 68]
	mov eax, dword ptr [r13 + 1345536]
	mov r9, qword ptr [rbp - 344]
	mov ecx, dword ptr [rbp - 212]
	mov edx, dword ptr [rbp - 208]
	mov rsi, qword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rbp - 248]
	vmovsd xmm3, qword ptr [rbp - 136]
	mov r12, qword ptr [rbp - 240]
	mov r10d, dword ptr [rbp - 320]
	vmovss dword ptr [rbx], xmm0
	vmovss dword ptr [rbx + 4], xmm1
	mov dword ptr [rbx + 8], r15d
	mov dword ptr [rbx + 12], eax
	mov eax, dword ptr [rbp - 316]
	mov word ptr [rbx + 16], ax
	mov word ptr [rbx + 18], r9w
	mov word ptr [rbx + 20], cx
	mov word ptr [rbx + 22], dx
	add dword ptr [r13 + 1345536], esi
	mov r13d, dword ptr [rbp - 100]
	jmp .L207a16
.L2079fe:
	mov qword ptr [rbp - 272], r9
	movzx ecx, word ptr [rbx + 20]
	movzx edx, word ptr [rbx + 22]
	movzx eax, word ptr [rbx + 16]
	movzx r9d, word ptr [rbx + 18]
.L207a16:
	movsx esi, dx
	mov edx, dword ptr [rbp - 308]
	mov edi, dword ptr [rbp - 304]
	movsx r8d, cx
	sar r10d, 2
	add esi, dword ptr [rbp - 336]
	movzx ecx, ax
	add r8d, r10d
	mov r10d, dword ptr [rbp - 300]
	lea eax, [r8 + rcx]
	cmp r8d, edx
	cmovg edx, r8d
	cmp eax, edi
	cmovge eax, edi
	movzx edi, r9w
	add edi, esi
	cmp edi, r10d
	cmovge edi, r10d
	cmp dword ptr [rbp - 140], 0
	je .L207b3b
	mov r11d, dword ptr [rbp - 204]
	add ecx, 31
	movsxd r9, esi
	mov r15, qword ptr [rbp - 408]
	sub eax, edx
	movsxd r8, r8d
	mov r10, qword ptr [rip + long_3104a8]
	movsxd rdi, edi
	and ecx, -32
	movsxd rdx, eax
	cmp r11d, r9d
	cmovg esi, r11d
	cmp r8, r15
	movsxd rsi, esi
	cmovg r15, r8
	mov r14, rsi
	sub r14, r9
	imul r9, rsi, 1248
	imul r14, rcx
	add r9, r15
	add r14, r15
	sub r14, r8
	lea r8, [r10 + r14 + 1345540]
	add r10, qword ptr [rbp - 400]
	add r9, r10
.L207ad0:
	cmp rsi, rdi
	jge .L207b80
	mov r10d, dword ptr [rbx + 12]
	movzx r11d, word ptr [rbx + 16]
	add r10, r8
	cmp eax, r11d
	jne .L207b0a
	xor r11d, r11d
.L207aed:
	cmp r11, rcx
	jae .L207b2c
	vmovdqu ymm0, ymmword ptr [r9 + r11]
	vpmaxub ymm0, ymm0, ymmword ptr [r10 + r11]
	vmovdqu ymmword ptr [r9 + r11], ymm0
	add r11, 32
	jmp .L207aed
.L207b0a:
	xor r11d, r11d
.L207b0d:
	cmp r11, rdx
	jge .L207b2c
	movzx r14d, byte ptr [r10 + r11]
	movzx r15d, byte ptr [r9 + r11]
	cmp r14b, r15b
	cmova r15d, r14d
	mov byte ptr [r9 + r11], r15b
	inc r11
	jmp .L207b0d
.L207b2c:
	inc rsi
	add r8, rcx
	add r9, 1248
	jmp .L207ad0
.L207b3b:
	mov ecx, dword ptr [rbp - 204]
	mov r8d, dword ptr [rbp - 48]
	cmp esi, ecx
	cmovle esi, ecx
	cmp edx, r8d
	cmovl r8d, edx
	mov edx, dword ptr [rbp - 44]
	mov dword ptr [rbp - 48], r8d
	cmp eax, edx
	cmovg edx, eax
	mov rax, qword ptr [rbp - 184]
	mov dword ptr [rbp - 44], edx
	cmp esi, eax
	cmovl eax, esi
	mov qword ptr [rbp - 184], rax
	mov rax, qword ptr [rbp - 80]
	cmp edi, eax
	cmovg eax, edi
	mov qword ptr [rbp - 80], rax
.L207b80:
	mov rdx, qword ptr [rbp - 88]
	mov r9, qword ptr [rbp - 272]
.L207b8b:
	movzx eax, word ptr [r12 + 2*rdx]
	add r9, qword ptr [rip + font_glyph_tables]
	inc rdx
	imul rax, rax, 14
	movzx eax, word ptr [rax + r9 + 4]
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rbp - 52]
	vcvtss2sd xmm0, xmm0, xmm0
	vaddsd xmm3, xmm3, xmm0
	jmp .L20743d
.L207bba:
	cmp dword ptr [rbp - 140], 0
	mov qword ptr [rbp - 88], rdx
	jne .L207c76
	mov eax, dword ptr [rbp - 48]
	cmp dword ptr [rbp - 44], eax
	jle .L207c76
	mov rax, qword ptr [rbp - 184]
	cmp dword ptr [rbp - 80], eax
	jle .L207c76
	mov eax, dword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 112]
	mov edx, 0
	mov rcx, qword ptr [rbp - 184]
	vmovsd qword ptr [rbp - 136], xmm3
	sub eax, esi
	cmovle eax, edx
	sub ecx, edi
	cmovle ecx, edx
	mov rdx, qword ptr [rbp - 80]
	sub edx, edi
	mov edi, dword ptr [rbp - 44]
	cdqe
	movsxd r14, ecx
	add esi, eax
	add edx, 64
	imul rcx, r14, 1248
	add rcx, qword ptr [rip + long_3104a8]
	movsxd r12, edx
	sub edi, esi
	add edi, 64
	movsxd rbx, edi
	lea r15, [rax + rcx + 602112]
.L207c44:
	cmp r14, r12
	jge .L207c76
	mov rdi, r15
	xor esi, esi
	mov rdx, rbx
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xa6,0x83,0xdf,0xff
.else
	.byte 0x67,0xe8,0x2f,0x7f,0xdf,0xff
.endif
	vmovsd xmm3, qword ptr [rbp - 136]
	vmovsd xmm2, qword ptr [rbp - 248]
	inc r14
	add r15, 1248
	jmp .L207c44
.L207c76:
	mov edx, dword ptr [rbp - 140]
	mov r12, qword ptr [rbp - 240]
	mov rcx, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 184]
	inc edx
	jmp .L20741c
.L207c95:
	mov eax, dword ptr [rbp - 44]
	sub eax, dword ptr [rbp - 48]
	vmovapd xmm2, xmm3
	mov dword ptr [rbp - 64], eax
	jle .L2073d0
	mov rax, qword ptr [rbp - 80]
	sub eax, esi
	vmovapd xmm2, xmm3
	mov dword ptr [rbp - 120], eax
	jle .L2073d0
	mov eax, dword ptr [rbp - 48]
	mov qword ptr [rbp - 88], rcx
	mov rcx, qword ptr [rbp - 128]
	mov edx, dword ptr [rbp - 44]
	mov r15d, esi
	vmovsd qword ptr [rbp - 136], xmm3
	mov ebx, eax
	mov rax, qword ptr [rbp - 392]
	sub ebx, eax
	cmp ebx, ecx
	cmovle ebx, ecx
	mov rcx, qword ptr [rbp - 256]
	add edx, eax
	cmp edx, ecx
	cmovge edx, ecx
	mov rcx, qword ptr [rbp - 112]
	sub r15d, eax
	mov dword ptr [rbp - 44], edx
	cmp r15d, ecx
	cmovle r15d, ecx
	mov rcx, qword ptr [rbp - 80]
	add ecx, eax
	mov rax, qword ptr [rbp - 232]
	cmp ecx, eax
	cmovge ecx, eax
	mov eax, dword ptr [r12 + 968]
	mov qword ptr [rbp - 80], rcx
	cmp eax, 2
	je .L207dcc
	cmp eax, 1
	jne .L207e4c
	push 2
	pop rax
	mov r12d, eax
	sub r12d, dword ptr [rbp - 48]
	mov r14d, dword ptr [rbp - 44]
.L207d41:
	cmp ebx, r14d
	jge .L207db4
	mov rax, qword ptr [rbp - 240]
	mov rcx, qword ptr [rbp - 192]
	lea r13d, [rbx + 4]
	lea edx, [r12 + rbx]
	cmp r13d, r14d
	cmovl r14d, r13d
	mov edi, dword ptr [rax + 4*rcx + 320]
	mov esi, dword ptr [rax + 972]
	mov ecx, dword ptr [rbp - 64]
	vzeroupper
	call interpolate_rgb_by_row
	mov rdi, qword ptr [rbp - 168]
	mov rsi, qword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 112]
	mov ecx, ebx
	mov r8d, r14d
	mov r9d, r15d
	push qword ptr [rbp - 176]
	push qword ptr [rbp - 264]
	push rax
	push qword ptr [rbp - 80]
	call blit_glyph_coverage
	mov r14d, dword ptr [rbp - 44]
	add rsp, 32
	mov ebx, r13d
	jmp .L207d41
.L207db4:
	vmovsd xmm2, qword ptr [rbp - 136]
	mov r12, qword ptr [rbp - 240]
	mov rcx, qword ptr [rbp - 88]
	jmp .L2073d0
.L207dcc:
	neg esi
	mov r13, rsi
.L207dd1:
	cmp r15d, dword ptr [rbp - 80]
	jge .L207e3f
	mov rax, qword ptr [rbp - 192]
	mov esi, dword ptr [r12 + 972]
	mov ecx, dword ptr [rbp - 120]
	lea edx, [r13 + r15]
	lea r14d, [r15 + 1]
	mov edi, dword ptr [r12 + 4*rax + 320]
	vzeroupper
	call interpolate_rgb_by_row
	mov rdi, qword ptr [rbp - 168]
	mov r8d, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 112]
	mov ecx, ebx
	mov r9d, r15d
	push qword ptr [rbp - 176]
	push qword ptr [rbp - 264]
	push rax
	push r14
	call blit_glyph_coverage
	vmovsd xmm3, qword ptr [rbp - 136]
	add rsp, 32
	mov r15d, r14d
	jmp .L207dd1
.L207e3f:
	mov rcx, qword ptr [rbp - 88]
	vmovapd xmm2, xmm3
	jmp .L2073d0
.L207e4c:
	mov rax, qword ptr [rbp - 192]
	mov rdi, qword ptr [rbp - 168]
	mov r8d, dword ptr [rbp - 44]
	mov ecx, ebx
	mov rsi, qword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 112]
	mov r9d, r15d
	mov eax, dword ptr [r12 + 4*rax + 320]
	push qword ptr [rbp - 176]
	push qword ptr [rbp - 264]
	push rax
	push qword ptr [rbp - 80]
	vzeroupper
	call blit_glyph_coverage
	add rsp, 32
	vmovsd xmm2, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 88]
	jmp .L2073d0
.L207ea0:
	add rsp, 392
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size render_shaped_text, . - render_shaped_text
.endif

// Sets up default parameters and renders shaped text.
.ifndef FROM_C_render_text_plain
	.section .text.render_text_plain,"ax",@progbits
	.globl render_text_plain
	.type render_text_plain,@function
render_text_plain:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	movsxd rdx, edx
	lea r9, [rip + data_2c45a0]
	movabs r10, 4294967446
	imul rax, rdx, 6
	mov r11d, edx
	and r11d, -2
	movzx eax, word ptr [rax + r9 + 4]
	lea r9, [rbp - 80]
	vcvtsi2sd xmm6, xmm15, eax
	vmulsd xmm6, xmm6, qword ptr [rdi + 24]
	vmulsd xmm6, xmm4, xmm6
	vmulsd xmm6, xmm6, qword ptr [rip + long_243050]
	vaddsd xmm6, xmm6, qword ptr [rip + long_2436a0]
	vcvttsd2si eax, xmm6
	vxorpd xmm6, xmm6, xmm6
	vmovupd ymmword ptr [r9 + 44], ymm6
	vmovupd ymmword ptr [r9], ymm6
	vmovupd ymmword ptr [r9 + 32], ymm6
	mov qword ptr [r9 + 4], r10
	xor r10d, r10d
	test r8d, r8d
	mov r8d, 255
	mov dword ptr [r9 + 12], eax
	mov dword ptr [r9 + 16], eax
	cmove r9, r10
	cmp r11d, 2
	cmove r9, r10
	vzeroupper
	call render_shaped_text
	add rsp, 80
	pop rbp
	ret
	.size render_text_plain, . - render_text_plain
.endif

// Blends a glyph's coverage rows into the bitmap with vector code.
.ifndef FROM_C_blit_glyph_coverage
	.section .text.blit_glyph_coverage,"ax",@progbits
	.globl blit_glyph_coverage
	.type blit_glyph_coverage,@function
blit_glyph_coverage:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 416
	mov dword ptr [rsp + 8], r8d
	mov r13, qword ptr [rbp + 40]
	mov r8d, dword ptr [rbp + 16]
	mov ebx, esi
	mov dword ptr [rsp + 4], ecx
	mov qword ptr [rsp + 24], rdi
	mov dword ptr [rsp + 16], edx
	test r13, r13
	je .L207f8d
	mov r15d, dword ptr [r13 + 8]
	jmp .L207f90
.L207f8d:
	xor r15d, r15d
.L207f90:
	mov rdi, qword ptr [rsp + 24]
	mov esi, dword ptr [rsp + 4]
	mov edx, dword ptr [rsp + 8]
	mov r12d, dword ptr [rbp + 32]
	mov r14d, dword ptr [rbp + 24]
	mov ecx, r9d
	mov dword ptr [rsp + 12], r9d
	call mark_dirty_tiles
	mov eax, r15d
	xor ecx, ecx
	sar eax, 31
	andn eax, eax, r15d
.L207fbf:
	cmp rax, rcx
	je .L207fdb
	imul edx, dword ptr [r13 + 8*rcx + 16], 1248
	add edx, dword ptr [r13 + 8*rcx + 12]
	mov dword ptr [rsp + 4*rcx + 96], edx
	inc rcx
	jmp .L207fbf
.L207fdb:
	movsxd rsi, dword ptr [rsp + 96]
	mov edx, dword ptr [rsp + 4]
	vpbroadcastw ymm1, word ptr [rip + pictures_short_244930]
	vpbroadcastw ymm2, word ptr [rip + pictures_short_244932]
	movsxd r9, ebx
	vmovd xmm0, r12d
	mov rcx, qword ptr [rip + long_3104a8]
	movsxd rdi, r15d
	neg r9
	mov qword ptr [rsp + 56], r9
	vpbroadcastw ymm0, xmm0
	neg rsi
	mov r8d, edx
	movsxd r9, edx
	movsxd rdx, dword ptr [rsp + 12]
	mov qword ptr [rsp + 64], rcx
	mov dword ptr [rsp + 12], r15d
	mov qword ptr [rsp + 80], rsi
	movsxd rsi, dword ptr [rsp + 8]
	and r8d, -16
	vmovdqa ymmword ptr [rsp + 256], ymm0
	mov qword ptr [rsp + 88], r9
	movsxd rcx, r8d
	mov r8d, 255
	mov qword ptr [rsp + 48], rcx
	mov qword ptr [rsp + 32], rsi
	movsxd rsi, dword ptr [rbp + 16]
	mov qword ptr [rsp + 72], rsi
	movsxd rsi, dword ptr [rsp + 16]
	mov qword ptr [rsp + 40], rsi
.L20806f:
	cmp rdx, qword ptr [rsp + 72]
	jge .L20886a
	mov rcx, rdx
	sub rcx, qword ptr [rsp + 40]
	mov qword ptr [rsp + 16], rdx
	mov rdx, qword ptr [rsp + 56]
	imul rcx, rcx, 1248
	add rcx, qword ptr [rsp + 64]
	lea rsi, [rdx + rcx + 642080]
	mov rcx, qword ptr [rsp + 48]
.L2080a5:
	cmp rcx, qword ptr [rsp + 32]
	jge .L20885d
	vmovdqu xmm0, xmmword ptr [rsi + rcx]
	lea rdx, [rsi + rcx]
	xor r9d, r9d
	vmovdqa xmm3, xmm0
.L2080c0:
	cmp rax, r9
	je .L2080da
	movsxd r10, dword ptr [rsp + 4*r9 + 96]
	mov r11, rdx
	inc r9
	sub r11, r10
	vpor xmm3, xmm3, xmmword ptr [r11]
	jmp .L2080c0
.L2080da:
	vptest xmm3, xmm3
	je .L208129
	vmovdqa ymm3, ymm1
	test r15d, r15d
	je .L20813a
	mov r9d, dword ptr [r13 + 4]
	test r9d, r9d
	je .L208132
	mov r10, qword ptr [rsp + 80]
	vpmovzxbw ymm3, xmmword ptr [rdx + r10]
	cmp r9d, 255
	je .L208136
	vmovd xmm4, r9d
	vpbroadcastw ymm4, xmm4
	vpmullw ymm3, ymm4, ymm3
	vpaddw ymm3, ymm3, ymm2
	vpsrlw ymm4, ymm3, 8
	vpaddw ymm3, ymm4, ymm3
	vpsrlw ymm3, ymm3, 8
	jmp .L208136
.L208129:
	add rcx, 16
	jmp .L2080a5
.L208132:
	vpxor xmm3, xmm3, xmm3
.L208136:
	vpxor ymm3, ymm3, ymm1
.L20813a:
	vpmovzxbw ymm5, xmm0
	push 1
	pop r9
.L208143:
	cmp r9, rdi
	jge .L2081af
	mov r10d, dword ptr [r13 + 4]
	test r10d, r10d
	je .L20818c
	movsxd r11, dword ptr [rsp + 4*r9 + 96]
	mov rbx, rdx
	sub rbx, r11
	vpmovzxbw ymm0, xmmword ptr [rbx]
	cmp r10d, 255
	je .L208190
	vmovd xmm4, r10d
	vpbroadcastw ymm4, xmm4
	vpmullw ymm0, ymm4, ymm0
	vpaddw ymm0, ymm0, ymm2
	vpsrlw ymm4, ymm0, 8
	vpaddw ymm0, ymm4, ymm0
	vpsrlw ymm0, ymm0, 8
	jmp .L208190
.L20818c:
	vpxor xmm0, xmm0, xmm0
.L208190:
	vpxor ymm0, ymm0, ymm1
	inc r9
	vpmullw ymm0, ymm0, ymm3
	vpaddw ymm0, ymm0, ymm2
	vpsrlw ymm3, ymm0, 8
	vpaddw ymm0, ymm3, ymm0
	vpsrlw ymm3, ymm0, 8
	jmp .L208143
.L2081af:
	mov r11, qword ptr [rsp + 88]
	lea rdx, [rcx + 16]
	vpsubw ymm6, ymm1, ymm3
	cmp rcx, r11
	setl r9b
	cmp rdx, qword ptr [rsp + 32]
	setg r10b
	or r10b, r9b
	je .L208234
	mov r9d, dword ptr [rsp + 4]
	mov r10d, 0
	sub r9d, ecx
	cmp rcx, r11
	cmovge r9d, r10d
	vmovd xmm0, r9d
	mov r9d, dword ptr [rsp + 8]
	vpbroadcastw ymm0, xmm0
	vpminuw ymm3, ymm0, ymmword ptr [rip + pictures_block_245020]
	sub r9d, ecx
	cmp r9d, 16
	vpcmpeqw ymm0, ymm0, ymm3
	push 16
	pop r10
	cmovge r9d, r10d
	vmovd xmm3, r9d
	vpbroadcastw ymm3, xmm3
	vpmaxuw ymm4, ymm3, ymmword ptr [rip + pictures_block_2454e0]
	vpcmpeqw ymm3, ymm3, ymm4
	vpand ymm0, ymm0, ymm3
	vpand ymm5, ymm0, ymm5
	vpand ymm6, ymm0, ymm6
.L208234:
	test r12d, r12d
	je .L208263
	vmovdqa ymm0, ymm5
	cmp r12d, 255
	je .L208267
	vpmullw ymm0, ymm5, ymmword ptr [rsp + 256]
	vpaddw ymm0, ymm0, ymm2
	vpsrlw ymm3, ymm0, 8
	vpaddw ymm0, ymm3, ymm0
	vpsrlw ymm0, ymm0, 8
	jmp .L208267
.L208263:
	vpxor xmm0, xmm0, xmm0
.L208267:
	mov r9, qword ptr [rsp + 24]
	mov ebx, dword ptr [r9 + 8]
	imul ebx, dword ptr [rsp + 16]
	mov r11d, dword ptr [r9 + 56]
	add rbx, qword ptr [r9]
	vmovdqu ymm4, ymmword ptr [rbx + 4*rcx]
	vmovdqu ymm3, ymmword ptr [rbx + 4*rcx + 32]
	test r11d, r11d
	jne .L208402
	vpbroadcastd ymm7, dword ptr [rip + int_2404fc]
	vmovdqa ymmword ptr [rsp + 352], ymm6
	vbroadcastss ymm6, dword ptr [rip + int_240644]
	vpsrld ymm9, ymm4, 24
	vpsrld ymm8, ymm3, 24
	vmovdqa ymm13, ymmword ptr [rip + block_244de0]
	vpbroadcastd ymm14, dword ptr [rip + int_23fcfc]
	vbroadcastss ymm10, dword ptr [rip + int_240138]
	vmovdqa ymmword ptr [rsp + 320], ymm8
	vmovdqa ymmword ptr [rsp + 288], ymm9
	vpmaxud ymm8, ymm8, ymm7
	vpmaxud ymm7, ymm9, ymm7
	vpshufb ymm11, ymm3, ymm13
	vcvtdq2ps ymm9, ymm7
	vcvtdq2ps ymm7, ymm8
	vcvtdq2ps ymm11, ymm11
	vpand ymm8, ymm14, ymm4
	vcvtdq2ps ymm8, ymm8
	vmulps ymm15, ymm9, ymm6
	vmulps ymm7, ymm7, ymm6
	vmovdqa ymm6, ymmword ptr [rip + block_244f40]
	vpand ymm9, ymm14, ymm3
	vcvtdq2ps ymm9, ymm9
	vfmadd213ps ymm11, ymm7, ymm10
	vfmadd213ps ymm8, ymm15, ymm10
	vfmadd213ps ymm9, ymm7, ymm10
	vpshufb ymm12, ymm4, ymm6
	vpshufb ymm6, ymm3, ymm6
	vcvttps2dq ymm11, ymm11
	vcvttps2dq ymm8, ymm8
	vcvtdq2ps ymm6, ymm6
	vcvtdq2ps ymm12, ymm12
	vcvttps2dq ymm9, ymm9
	vfmadd213ps ymm6, ymm7, ymm10
	vpshufb ymm7, ymm4, ymm13
	vfmadd213ps ymm12, ymm15, ymm10
	vcvtdq2ps ymm7, ymm7
	vpminsd ymm11, ymm11, ymm14
	vpminsd ymm8, ymm8, ymm14
	vpminsd ymm9, ymm9, ymm14
	vfmadd213ps ymm7, ymm15, ymm10
	vpbroadcastd ymm10, dword ptr [rip + int_240220]
	vcvttps2dq ymm6, ymm6
	vcvttps2dq ymm12, ymm12
	vcvttps2dq ymm7, ymm7
	vpminsd ymm6, ymm6, ymm14
	vpminsd ymm12, ymm12, ymm14
	vpslld ymm6, ymm6, 8
	vpand ymm3, ymm10, ymm3
	vpand ymm4, ymm10, ymm4
	vpor ymm3, ymm9, ymm3
	vpor ymm4, ymm8, ymm4
	vpslld ymm8, ymm12, 8
	vpor ymm3, ymm3, ymm6
	vpslld ymm6, ymm11, 16
	vpminsd ymm7, ymm7, ymm14
	vpor ymm4, ymm8, ymm4
	vpor ymm3, ymm3, ymm6
	vmovdqa ymm6, ymmword ptr [rsp + 288]
	vpslld ymm7, ymm7, 16
	vpor ymm4, ymm4, ymm7
	vpxor xmm7, xmm7, xmm7
	vpcmpgtd ymm6, ymm6, ymm7
	vpand ymm4, ymm6, ymm4
	vmovdqa ymm6, ymmword ptr [rsp + 320]
	vpcmpgtd ymm6, ymm6, ymm7
	vpand ymm3, ymm6, ymm3
	vmovdqa ymm6, ymmword ptr [rsp + 352]
.L208402:
	test r15d, r15d
	je .L20840d
	mov r10d, dword ptr [r13]
	jmp .L208410
.L20840d:
	xor r10d, r10d
.L208410:
	vpsubw ymm5, ymm1, ymm5
	xor r12d, r12d
	vpmullw ymm5, ymm6, ymm5
	vpaddw ymm5, ymm5, ymm2
	vpsrlw ymm6, ymm5, 8
	vpaddw ymm5, ymm6, ymm5
	vpsrlw ymm5, ymm5, 8
	push 16
	pop r9
.L208431:
	cmp r12, 16
	je .L2084e7
	shrx r15d, r14d, r9d
	and r15d, r8d
	cmp r12, 12
	cmove r15d, r8d
	test r15d, r15d
	je .L20847f
	vmovdqa ymm10, ymm0
	cmp r15d, 255
	je .L208484
	vmovd xmm6, r15d
	vpbroadcastw ymm6, xmm6
	vpmullw ymm6, ymm6, ymm0
	vpaddw ymm6, ymm6, ymm2
	vpsrlw ymm7, ymm6, 8
	vpaddw ymm6, ymm7, ymm6
	vpsrlw ymm10, ymm6, 8
	jmp .L208484
.L20847f:
	vpxor xmm10, xmm10, xmm10
.L208484:
	shrx r15d, r10d, r9d
	and r15d, r8d
	cmp r12, 12
	cmove r15d, r8d
	test r15d, r15d
	je .L2084c8
	vmovdqa ymm7, ymm5
	cmp r15d, 255
	je .L2084cc
	vmovd xmm6, r15d
	vpbroadcastw ymm6, xmm6
	vpmullw ymm6, ymm6, ymm5
	vpaddw ymm6, ymm6, ymm2
	vpsrlw ymm7, ymm6, 8
	vpaddw ymm6, ymm7, ymm6
	vpsrlw ymm7, ymm6, 8
	jmp .L2084cc
.L2084c8:
	vpxor xmm7, xmm7, xmm7
.L2084cc:
	vpaddw ymm6, ymm10, ymm7
	add r9d, -8
	vmovdqa ymmword ptr [rsp + 8*r12 + 128], ymm6
	add r12, 4
	jmp .L208431
.L2084e7:
	vpor ymm6, ymm4, ymm3
	vptest ymm6, ymm6
	je .L20865c
	vpbroadcastd ymm7, dword ptr [rip + pictures_int_24054c]
	vpxor ymm5, ymm5, ymm1
	vpbroadcastd ymm8, dword ptr [rip + pictures_int_23fd64]
	vpsubw ymm0, ymm5, ymm0
	vpshufb ymm5, ymm4, ymm7
	vextracti128 xmm6, ymm5, 1
	vpunpckldq xmm5, xmm5, xmm6
	vpshufb ymm6, ymm3, ymm7
	vpmovsxbd xmm7, dword ptr [rip + pictures_int_23fe74]
	vpermd ymm6, ymm7, ymm6
	vpblendd xmm5, xmm5, xmm6, 12
	vpmovzxbw ymm5, xmm5
	vpmullw ymm5, ymm0, ymm5
	vpaddw ymm5, ymm5, ymm2
	vpsrlw ymm6, ymm5, 8
	vpaddw ymm5, ymm6, ymm5
	vpsrlw ymm5, ymm5, 8
	vpaddw ymm5, ymm5, ymmword ptr [rsp + 128]
	vmovdqa ymmword ptr [rsp + 128], ymm5
	vpshufb ymm5, ymm4, ymm8
	vextracti128 xmm6, ymm5, 1
	vpunpckldq xmm5, xmm5, xmm6
	vpshufb ymm6, ymm3, ymm8
	vpbroadcastd ymm8, dword ptr [rip + pictures_int_240adc]
	vpermd ymm6, ymm7, ymm6
	vpblendd xmm5, xmm5, xmm6, 12
	vpmovzxbw ymm5, xmm5
	vpmullw ymm5, ymm0, ymm5
	vpaddw ymm5, ymm5, ymm2
	vpsrlw ymm6, ymm5, 8
	vpaddw ymm5, ymm6, ymm5
	vpsrlw ymm5, ymm5, 8
	vpaddw ymm5, ymm5, ymmword ptr [rsp + 160]
	vmovdqa ymmword ptr [rsp + 160], ymm5
	vpshufb ymm5, ymm4, ymm8
	vextracti128 xmm6, ymm5, 1
	vpunpckldq xmm5, xmm5, xmm6
	vpshufb ymm6, ymm3, ymm8
	vpbroadcastd ymm8, dword ptr [rip + pictures_int_23fd0c]
	vpermd ymm6, ymm7, ymm6
	vpblendd xmm5, xmm5, xmm6, 12
	vpmovzxbw ymm5, xmm5
	vpmullw ymm5, ymm0, ymm5
	vpshufb ymm3, ymm3, ymm8
	vpshufb ymm4, ymm4, ymm8
	vextracti128 xmm9, ymm4, 1
	vpermd ymm3, ymm7, ymm3
	vpunpckldq xmm4, xmm4, xmm9
	vpblendd xmm3, xmm4, xmm3, 12
	vpaddw ymm5, ymm5, ymm2
	vpmovzxbw ymm3, xmm3
	vpsrlw ymm6, ymm5, 8
	vpaddw ymm5, ymm6, ymm5
	vpsrlw ymm5, ymm5, 8
	vpaddw ymm5, ymm5, ymmword ptr [rsp + 192]
	vpmullw ymm0, ymm0, ymm3
	vpaddw ymm0, ymm0, ymm2
	vpsrlw ymm3, ymm0, 8
	vpaddw ymm0, ymm3, ymm0
	vmovdqa ymmword ptr [rsp + 192], ymm5
	vpsrlw ymm0, ymm0, 8
	vpaddw ymm0, ymm0, ymmword ptr [rsp + 224]
	vmovdqa ymmword ptr [rsp + 224], ymm0
.L20865c:
	mov r15d, dword ptr [rsp + 12]
	mov r12d, dword ptr [rbp + 32]
	xor r9d, r9d
.L208668:
	cmp r9, 128
	je .L20868b
	vpminuw ymm0, ymm1, ymmword ptr [rsp + r9 + 128]
	vmovdqa ymmword ptr [rsp + r9 + 128], ymm0
	add r9, 32
	jmp .L208668
.L20868b:
	vpand ymm0, ymm1, ymmword ptr [rsp + 128]
	vextracti128 xmm3, ymm0, 1
	vpackuswb xmm0, xmm0, xmm3
	vpand ymm3, ymm1, ymmword ptr [rsp + 160]
	vextracti128 xmm4, ymm3, 1
	vpackuswb xmm3, xmm3, xmm4
	vpunpckhbw xmm4, xmm0, xmm3
	vpunpcklbw xmm0, xmm0, xmm3
	vpand ymm3, ymm1, ymmword ptr [rsp + 192]
	vinserti128 ymm0, ymm0, xmm4, 1
	vextracti128 xmm4, ymm3, 1
	vpackuswb xmm3, xmm3, xmm4
	vpand ymm4, ymm1, ymmword ptr [rsp + 224]
	vextracti128 xmm5, ymm4, 1
	vpackuswb xmm4, xmm4, xmm5
	vpunpckhbw xmm5, xmm3, xmm4
	vpunpcklbw xmm3, xmm3, xmm4
	vinserti128 ymm3, ymm3, xmm5, 1
	vpunpckhwd ymm4, ymm0, ymm3
	vpunpcklwd ymm3, ymm0, ymm3
	vperm2i128 ymm0, ymm3, ymm4, 49
	vperm2i128 ymm3, ymm3, ymm4, 32
	test r11d, r11d
	jne .L20884a
	vpbroadcastd ymm6, dword ptr [rip + int_2404fc]
	vbroadcastss ymm8, dword ptr [rip + int_240660]
	vpsrld ymm4, ymm0, 24
	vpbroadcastd ymm10, dword ptr [rip + int_23fcfc]
	vmovdqa ymm15, ymmword ptr [rip + block_244de0]
	vpsrld ymm5, ymm3, 24
	vmovdqa ymm12, ymmword ptr [rip + block_244f40]
	vbroadcastss ymm14, dword ptr [rip + int_240138]
	vpmaxud ymm7, ymm4, ymm6
	vpmaxud ymm6, ymm5, ymm6
	vpshufb ymm13, ymm0, ymm15
	vcvtdq2ps ymm7, ymm7
	vcvtdq2ps ymm6, ymm6
	vcvtdq2ps ymm13, ymm13
	vdivps ymm7, ymm8, ymm7
	vdivps ymm11, ymm8, ymm6
	vpand ymm8, ymm10, ymm0
	vpand ymm6, ymm10, ymm3
	vcvtdq2ps ymm9, ymm8
	vcvtdq2ps ymm8, ymm6
	vpshufb ymm6, ymm3, ymm12
	vpshufb ymm12, ymm0, ymm12
	vcvtdq2ps ymm12, ymm12
	vcvtdq2ps ymm6, ymm6
	vfmadd213ps ymm9, ymm7, ymm14
	vfmadd213ps ymm12, ymm7, ymm14
	vfmadd213ps ymm13, ymm7, ymm14
	vpshufb ymm7, ymm3, ymm15
	vfmadd213ps ymm8, ymm11, ymm14
	vfmadd213ps ymm6, ymm11, ymm14
	vcvtdq2ps ymm7, ymm7
	vfmadd213ps ymm7, ymm11, ymm14
	vcvttps2dq ymm11, ymm12
	vcvttps2dq ymm12, ymm13
	vpbroadcastd ymm13, dword ptr [rip + int_240220]
	vcvttps2dq ymm8, ymm8
	vcvttps2dq ymm6, ymm6
	vcvttps2dq ymm9, ymm9
	vcvttps2dq ymm7, ymm7
	vpminsd ymm6, ymm6, ymm10
	vpminsd ymm8, ymm8, ymm10
	vpminsd ymm9, ymm9, ymm10
	vpminsd ymm11, ymm11, ymm10
	vpminsd ymm12, ymm12, ymm10
	vpslld ymm6, ymm6, 8
	vpand ymm3, ymm13, ymm3
	vpand ymm0, ymm13, ymm0
	vpor ymm3, ymm8, ymm3
	vpminsd ymm7, ymm7, ymm10
	vpor ymm0, ymm9, ymm0
	vpor ymm3, ymm3, ymm6
	vpslld ymm6, ymm7, 16
	vpor ymm3, ymm3, ymm6
	vpslld ymm6, ymm11, 8
	vpor ymm0, ymm0, ymm6
	vpslld ymm6, ymm12, 16
	vpor ymm0, ymm0, ymm6
	vpxor xmm6, xmm6, xmm6
	vpcmpgtd ymm5, ymm5, ymm6
	vpcmpgtd ymm4, ymm4, ymm6
	vpand ymm3, ymm5, ymm3
	vpand ymm0, ymm4, ymm0
.L20884a:
	vmovdqu ymmword ptr [rbx + 4*rcx], ymm3
	vmovdqu ymmword ptr [rbx + 4*rcx + 32], ymm0
	mov rcx, rdx
	jmp .L2080a5
.L20885d:
	mov rdx, qword ptr [rsp + 16]
	inc rdx
	jmp .L20806f
.L20886a:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size blit_glyph_coverage, . - blit_glyph_coverage
.endif

// Sets the coverage buffer's size and zeroes it.
.ifndef FROM_C_clear_coverage_buffer
	.section .text.clear_coverage_buffer,"ax",@progbits
	.globl clear_coverage_buffer
	.type clear_coverage_buffer,@function
clear_coverage_buffer:
	and edi, -8
	mov rax, qword ptr [rip + long_3104a8]
	mov dword ptr [rip + coverage_buffer_height], esi
	add edi, 8
	mov dword ptr [rip + coverage_buffer_stride], edi
	imul edi, esi
	xor esi, esi
	movsxd rdx, edi
	mov rdi, rax
	shl rdx, 2
	jmp memset
	nop
	.size clear_coverage_buffer, . - clear_coverage_buffer
.endif

// Splits a quadratic curve into lines for rasterising.
.ifndef FROM_C_rasterize_quadratic_curve
	.section .text.rasterize_quadratic_curve,"ax",@progbits
	.globl rasterize_quadratic_curve
	.type rasterize_quadratic_curve,@function
rasterize_quadratic_curve:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	vmovsd xmm0, qword ptr [rdi]
	vmovss xmm2, dword ptr [rip + int_23fd6c]
	vmovss xmm3, dword ptr [rsi]
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	vmovshdup xmm1, xmm0
	vfmadd231ss xmm1, xmm2, dword ptr [rsi + 4]
	vfmadd132ss xmm3, xmm0, xmm2
	vaddss xmm3, xmm3, dword ptr [rdx]
	vaddss xmm1, xmm1, dword ptr [rdx + 4]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm3, xmm3
	vmulss xmm1, xmm1, dword ptr [rip + int_23fe10]
	vsqrtss xmm1, xmm1, xmm1
	vsqrtss xmm1, xmm1, xmm1
	vcvttss2si eax, xmm1
	inc eax
	vcvtsi2ss xmm1, xmm15, eax
	mov ecx, eax
	sar ecx, 31
	andn r12d, ecx, eax
	neg r12d
	vmovss dword ptr [rbp - 44], xmm1
	push 1
	pop r13
.L20899d:
	lea eax, [r12 + r13]
	cmp eax, 1
	je .L208a13
	vcvtsi2ss xmm1, xmm15, r13d
	vdivss xmm1, xmm1, dword ptr [rbp - 44]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmovsd xmm5, qword ptr [r14]
	vmovsd xmm4, qword ptr [r15]
	vsubss xmm2, xmm2, xmm1
	vmulss xmm3, xmm2, xmm2
	vaddss xmm2, xmm2, xmm2
	vmulss xmm2, xmm1, xmm2
	vbroadcastss xmm3, xmm3
	vmulss xmm1, xmm1, xmm1
	vbroadcastss xmm2, xmm2
	vmulps xmm2, xmm2, xmm5
	vmovsd xmm5, qword ptr [rbx]
	vfmadd213ps xmm3, xmm4, xmm2
	vbroadcastss xmm2, xmm1
	vmovshdup xmm1, xmm0
	vfmadd213ps xmm2, xmm5, xmm3
	vmovshdup xmm3, xmm2
	vmovaps xmmword ptr [rbp - 64], xmm2
	call rasterize_line_coverage
	vmovaps xmm0, xmmword ptr [rbp - 64]
	inc r13d
	jmp .L20899d
.L208a13:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size rasterize_quadratic_curve, . - rasterize_quadratic_curve
.endif

// Adds one edge's coverage to the rasteriser buffer.
.ifndef FROM_C_rasterize_line_coverage
	.section .text.rasterize_line_coverage,"ax",@progbits
	.globl rasterize_line_coverage
	.type rasterize_line_coverage,@function
rasterize_line_coverage:
	vucomiss xmm1, xmm3
	jbe .L208a42
	vmovss xmm4, dword ptr [rip + int_23ffc8]
	vmovaps xmm5, xmm1
	vmovaps xmm6, xmm0
	vmovaps xmm1, xmm3
	vmovaps xmm0, xmm2
	jmp .L208a52
.L208a42:
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vmovaps xmm5, xmm3
	vmovaps xmm6, xmm2
.L208a52:
	vmovss xmm3, dword ptr [rip + int_2408b8]
	vsubss xmm2, xmm5, xmm1
	vucomiss xmm3, xmm2
	ja .L208bd1
	push rbx
	vsubss xmm3, xmm6, xmm0
	vcvttss2si edx, xmm1
	movsxd rcx, dword ptr [rip + coverage_buffer_stride]
	mov rsi, qword ptr [rip + long_3104a8]
	movsxd rax, dword ptr [rip + coverage_buffer_height]
	vdivss xmm2, xmm3, xmm2
	vmovss xmm3, dword ptr [rip + int_240138]
	movsxd rdx, edx
	mov rdi, rdx
	lea r8, [4*rcx]
	imul rdi, rcx
	lea rdi, [rsi + 4*rdi]
.L208aa8:
	vcvtsi2ss xmm6, xmm15, rdx
	vucomiss xmm5, xmm6
	jbe .L208bd0
	cmp rdx, rax
	jge .L208bd0
	mov r9, rdx
	inc rdx
	vmaxss xmm6, xmm1, xmm6
	vcvtsi2ss xmm7, xmm15, rdx
	imul r9, rcx
	lea r9, [rsi + 4*r9]
	vminss xmm7, xmm5, xmm7
	vsubss xmm6, xmm7, xmm6
	vmulss xmm7, xmm4, xmm6
	vfmadd213ss xmm6, xmm2, xmm0
	vminss xmm9, xmm0, xmm6
	vmaxss xmm8, xmm6, xmm0
	vcvttss2si ebx, xmm9
	vcvttss2si r11d, xmm8
	movsxd r10, ebx
	cmp ebx, r11d
	jne .L208b29
	vaddss xmm0, xmm0, xmm6
	vcvtsi2ss xmm8, xmm15, r10d
	vfmsub231ss xmm8, xmm0, xmm3
	vmulss xmm0, xmm8, xmm7
	vsubss xmm7, xmm7, xmm0
	vaddss xmm7, xmm7, dword ptr [r9 + 4*r10]
	vmovss dword ptr [r9 + 4*r10], xmm7
	jmp .L208bb6
.L208b29:
	vsubss xmm0, xmm8, xmm9
	lea ebx, [r10 + 1]
	vdivss xmm0, xmm7, xmm0
	vcvtsi2ss xmm10, xmm15, ebx
	movsxd rbx, ebx
	vsubss xmm11, xmm10, xmm9
	vmulss xmm10, xmm0, xmm3
	vmulss xmm12, xmm10, xmm11
	vmulss xmm11, xmm11, xmm12
	vaddss xmm12, xmm11, dword ptr [r9 + 4*r10]
	vmovss dword ptr [r9 + 4*r10], xmm12
	movsxd r10, r11d
.L208b5f:
	cmp rbx, r10
	jge .L208b8e
	vcvtsi2ss xmm12, xmm15, ebx
	vaddss xmm12, xmm12, xmm3
	vsubss xmm12, xmm12, xmm9
	vmulss xmm12, xmm12, xmm0
	vsubss xmm11, xmm12, xmm11
	vaddss xmm11, xmm11, dword ptr [rdi + 4*rbx]
	vmovss dword ptr [rdi + 4*rbx], xmm11
	inc rbx
	vmovaps xmm11, xmm12
	jmp .L208b5f
.L208b8e:
	vcvtsi2ss xmm0, xmm15, r11d
	vsubss xmm0, xmm8, xmm0
	vmulss xmm8, xmm10, xmm0
	vfnmadd213ss xmm8, xmm0, xmm7
	vsubss xmm0, xmm8, xmm11
	vaddss xmm0, xmm0, dword ptr [r9 + 4*r10]
	vmovss dword ptr [r9 + 4*r10], xmm0
	vsubss xmm0, xmm7, xmm8
.L208bb6:
	vaddss xmm0, xmm0, dword ptr [r9 + 4*r10 + 4]
	add rdi, r8
	vmovss dword ptr [r9 + 4*r10 + 4], xmm0
	vmovaps xmm0, xmm6
	jmp .L208aa8
.L208bd0:
	pop rbx
.L208bd1:
	ret
	.size rasterize_line_coverage, . - rasterize_line_coverage
.endif

// Sums the coverage buffer and converts it to 8 bit alpha.
.ifndef FROM_C_accumulate_coverage_to_bytes
	.section .text.accumulate_coverage_to_bytes,"ax",@progbits
	.globl accumulate_coverage_to_bytes
	.type accumulate_coverage_to_bytes,@function
accumulate_coverage_to_bytes:
	vmovaps ymm0, ymmword ptr [rip + pictures_block_244f00]
	vbroadcastss ymm2, dword ptr [rip + int_240984]
	vbroadcastss ymm3, dword ptr [rip + int_23fd10]
	vbroadcastss ymm4, dword ptr [rip + int_240138]
	vbroadcastss ymm5, dword ptr [rip + int_240660]
	vmovd xmm6, dword ptr [rip + pictures_int_241760]
	mov r8d, dword ptr [rip + coverage_buffer_height]
	movsxd rax, dword ptr [rip + coverage_buffer_stride]
	mov rcx, qword ptr [rip + long_3104a8]
	movsxd rdx, esi
	xor r9d, r9d
	vxorps xmm1, xmm1, xmm1
	mov esi, r8d
	sar esi, 31
	andn esi, esi, r8d
	lea r8, [4*rax]
.L208c38:
	cmp r9, rsi
	je .L208cd4
	vxorps xmm7, xmm7, xmm7
	xor r10d, r10d
.L208c48:
	cmp r10, rax
	jge .L208cc6
	vmovups ymm8, ymmword ptr [rcx + 4*r10]
	vpermps ymm9, ymm0, ymm8
	vblendps ymm9, ymm9, ymm1, 1
	vaddps ymm8, ymm8, ymm9
	vpermpd ymm9, ymm8, 144
	vblendps ymm9, ymm9, ymm1, 3
	vaddps ymm8, ymm8, ymm9
	vperm2f128 ymm9, ymm8, ymm8, 10
	vaddps ymm8, ymm8, ymm9
	vaddps ymm7, ymm8, ymm7
	cmp r10, rdx
	jge .L208cb5
	vandps ymm8, ymm7, ymm2
	vminps ymm8, ymm8, ymm3
	vfmadd213ps ymm8, ymm5, ymm4
	vcvttps2dq ymm8, ymm8
	vextracti128 xmm9, ymm8, 1
	vpshufb xmm8, xmm8, xmm6
	vpshufb xmm9, xmm9, xmm6
	vpunpckldq xmm8, xmm8, xmm9
	vmovq qword ptr [rdi + r10], xmm8
.L208cb5:
	vshufps ymm7, ymm7, ymm7, 255
	add r10, 8
	vpermpd ymm7, ymm7, 170
	jmp .L208c48
.L208cc6:
	inc r9
	add rdi, rdx
	add rcx, r8
	jmp .L208c38
.L208cd4:
	vzeroupper
	ret
	.size accumulate_coverage_to_bytes, . - accumulate_coverage_to_bytes
.endif

// Sets bits for the tiles touched by a drawn rectangle.
.ifndef FROM_C_mark_dirty_tiles
	.section .text.mark_dirty_tiles,"ax",@progbits
	.globl mark_dirty_tiles
	.type mark_dirty_tiles,@function
mark_dirty_tiles:
	mov rax, qword ptr [rdi + 40]
	test rax, rax
	sete dil
	cmp edx, esi
	setle r9b
	or r9b, dil
	jne .L208d1b
	dec edx
	shr edx, 6
	push 2
	pop rdi
	shr esi, 6
	shlx edi, edi, edx
	push -1
	pop rdx
	shlx edx, edx, esi
	movsxd rcx, ecx
	movsxd rsi, r8d
	add edx, edi
.L208d0e:
	cmp rcx, rsi
	jge .L208d1b
	or dword ptr [rax + 4*rcx], edx
	inc rcx
	jmp .L208d0e
.L208d1b:
	ret
	.size mark_dirty_tiles, . - mark_dirty_tiles
.endif

// Zeroes only the marked tiles of a bitmap, or whole rows.
.ifndef FROM_C_clear_dirty_tiles
	.section .text.clear_dirty_tiles,"ax",@progbits
	.globl clear_dirty_tiles
	.type clear_dirty_tiles,@function
clear_dirty_tiles:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea r12, [rip + memset]
	mov rbx, rdi
	movsxd r14, esi
	movsxd r15, edx
	push 64
	pop r13
	vxorps xmm0, xmm0, xmm0
.L208d42:
	cmp r14, r15
	jge .L208ddd
	mov edi, dword ptr [rbx + 8]
	mov rcx, qword ptr [rbx + 40]
	imul edi, r14d
	add rdi, qword ptr [rbx]
	test rcx, rcx
	je .L208dc1
	mov eax, dword ptr [rbx + 12]
	cdq
	idiv r13d
	bzhi eax, dword ptr [rcx + 4*r14], eax
.L208d6b:
	and dword ptr [rcx + 4*r14], 0
	test eax, eax
	je .L208dd5
	tzcnt ecx, eax
	blsr eax, eax
	shl ecx, 8
	vmovups ymmword ptr [rdi + rcx + 224], ymm0
	vmovups ymmword ptr [rdi + rcx + 192], ymm0
	vmovups ymmword ptr [rdi + rcx + 160], ymm0
	vmovups ymmword ptr [rdi + rcx + 128], ymm0
	vmovups ymmword ptr [rdi + rcx + 96], ymm0
	vmovups ymmword ptr [rdi + rcx + 64], ymm0
	vmovups ymmword ptr [rdi + rcx + 32], ymm0
	vmovups ymmword ptr [rdi + rcx], ymm0
	mov rcx, qword ptr [rbx + 40]
	jmp .L208d6b
.L208dc1:
	movsxd rdx, dword ptr [rbx + 12]
	xor esi, esi
	shl rdx, 2
	vzeroupper
	call r12
	vxorps xmm0, xmm0, xmm0
.L208dd5:
	inc r14
	jmp .L208d42
.L208ddd:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size clear_dirty_tiles, . - clear_dirty_tiles
.endif

// Shows or hides one tinted icon slot.
.ifndef FROM_C_show_tinted_icon
	.section .text.show_tinted_icon,"ax",@progbits
	.globl show_tinted_icon
	.type show_tinted_icon,@function
show_tinted_icon:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov eax, edx
	mov edx, esi
	mov rbx, rdi
	lea rdi, [rip + tinted_icon_slots]
	imul rsi, rdx, 48
	cmp dword ptr [rsi + rdi + 608], 0
	je .L20a37e
	vcvtsi2sd xmm0, xmm15, r8d
	mov r10d, ecx
	mov ecx, dword ptr [rbp + 16]
	lea r14, [rsi + rdi + 584]
	vmovsd qword ptr [rbp - 64], xmm0
	vcvtsi2sd xmm0, xmm15, r9d
	vmovsd qword ptr [rbp - 56], xmm0
	vcvtsi2sd xmm0, xmm15, ecx
	vmulsd xmm0, xmm0, qword ptr [rip + long_2437b0]
	movabs rcx, 4607182418800017408
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd qword ptr [rbp - 40], xmm0
	mov qword ptr [rbp - 32], rcx
	test eax, eax
	je .L20a366
	lea r15, [rbp - 64]
	lea rcx, [rsi + rdi + 728]
	lea r8, [rsi + rdi + 872]
	lea r9, [rdi + 4*rdx + 1016]
	lea r11, [rdi + 4*rdx + 1028]
	or r10d, 16777216
	lea rsi, [rip + data_3199a8]
	mov rdi, rbx
	mov rdx, r14
	push r15
	push r10
	push rax
	push r11
	call update_tinted_picture
	add rsp, 32
	test eax, eax
	je .L20a35c
	push 1
	pop r8
	jmp .L20a369
.L20a35c:
	mov dword ptr [rip + int_319ba8], 1
.L20a366:
	xor r8d, r8d
.L20a369:
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, rbx
	mov rsi, r14
	call set_flash_property
.L20a37e:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size show_tinted_icon, . - show_tinted_icon
.endif

// Draws a centred fitted text into a numbered slot.
.ifndef FROM_C_draw_centered_slot_text
	.section .text.draw_centered_slot_text,"ax",@progbits
	.globl draw_centered_slot_text
	.type draw_centered_slot_text,@function
draw_centered_slot_text:
	push rbp
	mov rbp, rsp
	mov r10d, r9d
	mov r9d, ecx
	movsxd rcx, esi
	mov eax, r8d
	mov r8, rdx
	mov r11d, dword ptr [rbp + 16]
	lea rsi, [rip + tinted_icon_slots]
	imul rdx, rcx, 48
	lea rsi, [rdx + rsi + 104]
	xor edx, edx
	test ecx, ecx
	setne dl
	lea ecx, [rdx + 2*rdx + 11]
	lea rdx, [rip + aCenter]
	push qword ptr [rbp + 24]
	push r11
	push r10
	push rax
	call draw_fitted_session_text
	add rsp, 32
	pop rbp
	ret
	.size draw_centered_slot_text, . - draw_centered_slot_text
.endif

// Unsure: keeps a loader layer for one cached picture current and frees old textures.
.ifndef FROM_C_update_live_picture_layer
	.section .text.update_live_picture_layer,"ax",@progbits
	.globl update_live_picture_layer
	.type update_live_picture_layer,@function
update_live_picture_layer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov r12, rdi
	mov edi, esi
	mov rbx, rcx
	mov dword ptr [rbp - 64], edx
	mov r14d, esi
	call get_picture_slot_buffer
	mov r15, rax
	mov rax, qword ptr [rbx]
	and qword ptr [rbx], 0
	test r15, r15
	je .L20c9fa
	mov qword ptr [rbp - 48], rax
	mov rax, qword ptr [r15]
	mov qword ptr [rbp - 56], r12
	movabs rsi, 627065227264
	movabs r12, 3550609208054925132
	movabs r13, 3622666802092853068
	cmp rax, r12
	je .L20ca05
	cmp rax, r13
	jne .L20ca55
	mov rax, qword ptr [r15 + 8]
	cmp rax, qword ptr [rsi + 2056]
	jne .L20ca5f
	jmp .L20caaa
.L20c9fa:
	xor r14d, r14d
	test rax, rax
	jmp .L20cea3
.L20ca05:
	mov rax, qword ptr [r15 + 8]
	cmp rax, qword ptr [rsi + 2056]
	jne .L20ca5f
	cmp dword ptr [r15 + 144], 0
	jle .L20ca5f
	lea rsi, [r15 + 64]
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, qword ptr [rbp - 56]
	xor r8d, r8d
	call set_flash_property
	lea rdi, [r15 + 64]
	call release_flash_value
	lea rdi, [r15 + 16]
	call release_flash_value
	mov rax, qword ptr [r15]
	movabs rsi, 627065227264
.L20ca55:
	cmp rax, r13
	je .L20ca5f
	cmp rax, r12
	jne .L20ca75
.L20ca5f:
	cmp qword ptr [r15 + 112], 0
	je .L20ca75
	mov rdi, qword ptr [r15 + 112]
	mov r12, rsi
	call call_object_method_24
	mov rsi, r12
.L20ca75:
	vxorpd xmm0, xmm0, xmm0
	vmovupd ymmword ptr [r15 + 120], ymm0
	vmovupd ymmword ptr [r15 + 104], ymm0
	vmovupd ymmword ptr [r15 + 72], ymm0
	vmovupd ymmword ptr [r15 + 40], ymm0
	vmovupd ymmword ptr [r15 + 8], ymm0
	mov qword ptr [r15], r13
	mov rax, qword ptr [rsi + 2056]
	mov qword ptr [r15 + 8], rax
	and qword ptr [rbx + 48], 0
.L20caaa:
	cmp r14d, 2
	jne .L20cac7
	mov rax, qword ptr [rip + menu_effect_objects]
	lea r12, [rax + 3856]
	test rax, rax
	cmove r12, rax
	jmp .L20cb3b
.L20cac7:
	lea eax, [r14 - 4]
	cmp eax, 5
	ja .L20cae5
	cmp r14d, 4
	je .L20caee
	cmp r14d, 6
	jne .L20caf7
	lea r12, [rsi + 6240]
	jmp .L20cb3b
.L20cae5:
	lea r12, [rsi + 2072]
	jmp .L20cb3b
.L20caee:
	lea r12, [rsi + 6144]
	jmp .L20cb3b
.L20caf7:
	cmp r14d, 8
	jb .L20cb22
	mov rcx, qword ptr [rip + menu_effect_objects]
	cmp eax, 4
	lea r12, [rcx + 4000]
	lea rdx, [rcx + 4320]
	cmove r12, rdx
	test rcx, rcx
	cmove r12, rcx
	jmp .L20cb3b
.L20cb22:
	cmp qword ptr [rsi], 0
	je .L20cb38
	mov rcx, qword ptr [rsi]
	cmp rcx, -31744
	jne .L20ceec
.L20cb38:
	xor r12d, r12d
.L20cb3b:
	mov eax, dword ptr [r15 + 144]
	test eax, eax
	setne cl
	cmp dword ptr [rbp - 64], 0
	sete dl
	or dl, cl
	jne .L20cc0d
	lea r13, [rsi + 9840]
	mov rdi, r13
	vzeroupper
	call is_flash_object_valid
	test eax, eax
	je .L20ce9b
	test r12, r12
	je .L20ce9b
	mov rdi, r12
	call is_flash_object_valid
	test eax, eax
	je .L20ce9b
	or dword ptr [r15 + 144], -1
	lea rdi, [r15 + 120]
	lea rsi, [rip + aImg0]
	call append_string
	lea esi, [r14 + r14 + 1936745603]
	mov rdi, rax
	call append_number
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [r15 + 16]
	lea rdx, [r15 + 64]
	lea rcx, [r15 + 120]
	call create_picture_loader
	test eax, eax
	je .L20ce9b
	vmovaps ymm0, ymmword ptr [rip + block_245140]
	vmovups ymmword ptr [rbp - 120], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbp - 88], xmm0
	test r14d, r14d
	je .L20cd80
	cmp r14d, 10
	jne .L20cd71
	movabs rax, 627065227264
	lea r13, [rax + 6240]
	jmp .L20cd80
.L20cc0d:
	test eax, eax
	jle .L20ce9b
	mov r12d, dword ptr [r15 + 148]
	mov r13, qword ptr [rbp - 56]
.L20cc20:
	mov eax, dword ptr [rbp - 64]
	cmp r12d, eax
	mov r12d, eax
	je .L20cc4e
	lea rsi, [r15 + 64]
	mov r8d, r12d
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, r13
	vzeroupper
	call set_flash_property
	mov dword ptr [r15 + 148], r12d
.L20cc4e:
	test r12d, r12d
	je .L20ce9b
	movsxd rax, r14d
	lea rcx, [rip + data_2bf2e0]
	movzx r12d, word ptr [rcx + 4*rax]
	movzx edx, word ptr [rcx + 4*rax + 2]
	mov rdi, qword ptr [r15 + 112]
	lea rcx, [rbp - 224]
	mov esi, r12d
	mov qword ptr [rbp - 64], rdx
	vzeroupper
	call get_texture_data_buffer
	test rax, rax
	je .L20ce9b
	mov r13d, dword ptr [rbp - 224]
	lea ecx, [8*r12]
	cmp r13d, ecx
	ja .L20ce9b
	cmp dword ptr [r15 + 144], 1
	jne .L20cce7
	mov rsi, r15
	mov qword ptr [rbp - 72], rax
	lea rdx, [rip + aAlpha]
	add rsi, 64
	push 5
	pop rcx
	mov rdi, qword ptr [rbp - 56]
	movabs r8, 4607182418800017408
	call set_flash_property
	mov rax, qword ptr [rbp - 72]
	mov dword ptr [r15 + 144], 2
.L20cce7:
	mov qword ptr [rbx], rax
	mov dword ptr [rbx + 8], r13d
	mov dword ptr [rbx + 12], r12d
	and dword ptr [rbx + 16], 0
	mov r15, qword ptr [rbp - 64]
	mov dword ptr [rbx + 20], r15d
	cmp r14d, 3
	ja .L20cebf
	cmp r14d, 1
	je .L20cebf
	xor edx, edx
	cmp r14d, 3
	sete dl
	add edx, edx
	cmp r14d, 2
	push 1
	pop rcx
	cmovne rcx, rdx
	mov rsi, qword ptr [rip + long_3104a8]
	imul rdx, rcx, 8640
	lea rdi, [rsi + rdx + 4753412]
	mov qword ptr [rbx + 40], rdi
	cmp qword ptr [rbp - 48], rax
	je .L20cee7
	mov r12, rax
	cmp qword ptr [rbx + 48], rax
	je .L20cecd
	lea edx, [4*r15]
	mov esi, 255
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x94,0x32,0xdf,0xff
.else
	.byte 0x67,0xe8,0x1d,0x2e,0xdf,0xff
.endif
	jmp .L20cecd
.L20cd71:
	vzeroupper
	call get_helper_picture_buffer
	mov r13, rax
	add r13, 64
.L20cd80:
	lea rax, [r15 + 64]
	lea rdi, [rbp - 176]
	vmovupd ymm0, ymmword ptr [rax]
	vmovups ymm1, ymmword ptr [rax + 16]
	vmovups ymmword ptr [rdi - 32], ymm1
	vmovupd ymmword ptr [rdi - 48], ymm0
	vxorpd xmm0, xmm0, xmm0
	vzeroupper
	call set_flash_number
	movabs rcx, 627065227264
	lea rax, [rcx + 2072]
	cmp r12, rax
	jne .L20ce09
	mov rsi, qword ptr [rcx + 2104]
	lea rcx, [rip + aGetchildindex]
	lea rdx, [rbp - 120]
	push 1
	pop r9
	mov rdi, qword ptr [rbp - 56]
	mov eax, GAME_CODE_21516D0
	mov r8, r13
	call rax
	test al, al
	je .L20ce9b
	lea rdi, [rbp - 120]
	call get_flash_number
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	lea rdi, [rbp - 176]
	call set_flash_number
.L20ce09:
	mov r13, qword ptr [rbp - 56]
	xor r8d, r8d
	cmp r14d, 2
	lea rax, [rip + aAddchild]
	lea rdx, [rip + aAddchildat]
	lea rcx, [rbp - 224]
	mov rsi, r12
	setne r8b
	cmove rdx, rax
	inc r8d
	mov rdi, r13
	call invoke_flash_method
	test eax, eax
	je .L20ce9b
	lea rdx, [rip + aAlpha]
	push 5
	pop rcx
	movabs r8, 4576918229304087675
	mov rdi, r13
	lea rsi, [r15 + 64]
	call set_flash_property
	lea rdx, [rip + data_25a855]
	push 1
	pop r12
	mov rdi, r13
	lea rsi, [r15 + 64]
	lea rcx, [r15 + 16]
	mov r8d, r12d
	call invoke_flash_method
	test eax, eax
	je .L20ce9b
	movabs rax, 4294967297
	mov qword ptr [r15 + 144], rax
	jmp .L20cc20
.L20ce9b:
	xor r14d, r14d
	cmp qword ptr [rbp - 48], 0
.L20cea3:
	setne r14b
.L20cea7:
	mov eax, r14d
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L20cebf:
	and qword ptr [rbx + 40], 0
	mov r12, rax
	cmp qword ptr [rbp - 48], rax
	je .L20cee7
.L20cecd:
	push 1
	pop r14
	mov rdi, rbx
	xor esi, esi
	mov edx, r15d
	call clear_dirty_tiles
	mov qword ptr [rbx + 48], r12
	inc dword ptr [rbx + 32]
	jmp .L20cea7
.L20cee7:
	xor r14d, r14d
	jmp .L20cea7
.L20ceec:
	mov rcx, qword ptr [rsi]
	cmp eax, 3
	jne .L20cf04
	test rcx, rcx
	je .L20cf14
	mov r12d, 31744
	add r12, qword ptr [rsi]
	jmp .L20cf17
.L20cf04:
	test rcx, rcx
	je .L20cf23
	mov r12d, 31744
	add r12, qword ptr [rsi]
	jmp .L20cf26
.L20cf14:
	xor r12d, r12d
.L20cf17:
	add r12, 512
	jmp .L20cb3b
.L20cf23:
	xor r12d, r12d
.L20cf26:
	add r12, 408
	jmp .L20cb3b
	.size update_live_picture_layer, . - update_live_picture_layer
.endif

// Returns the scale that fits a stored picture size into a box, at most 1.
.ifndef FROM_C_get_picture_fit_scale
	.section .text.get_picture_fit_scale,"ax",@progbits
	.globl get_picture_fit_scale
	.type get_picture_fit_scale,@function
get_picture_fit_scale:
	mov eax, edi
	lea rcx, [rip + data_2bf2e0]
	vunpcklpd xmm0, xmm0, xmm1
	vmovd xmm2, dword ptr [rcx + 4*rax]
	vpmovzxwd xmm2, xmm2
	vcvtdq2pd xmm2, xmm2
	vdivpd xmm0, xmm2, xmm0
	vshufpd xmm1, xmm0, xmm0, 1
	vminsd xmm0, xmm0, xmm1
	vminsd xmm0, xmm0, qword ptr [rip + long_243370]
	ret
	.size get_picture_fit_scale, . - get_picture_fit_scale
.endif

// Draws one text line with the theme's built in font into the bitmap.
.ifndef FROM_C_draw_bitmap_font_text
	.section .text.draw_bitmap_font_text,"ax",@progbits
	.globl draw_bitmap_font_text
	.type draw_bitmap_font_text,@function
draw_bitmap_font_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1128
	mov dword ptr [rbp - 52], ecx
	vmovsd qword ptr [rbp - 104], xmm2
	vmovsd qword ptr [rbp - 80], xmm1
	vmovsd qword ptr [rbp - 72], xmm0
	mov r15d, edx
	mov r13, rsi
	mov r14d, edi
	vmovsd qword ptr [rbp - 96], xmm3
	vmovsd qword ptr [rbp - 112], xmm3
	vmovsd qword ptr [rbp - 88], xmm4
	call get_theme_font_index
	mov dword ptr [rbp - 116], r14d
	test eax, eax
	js .L20d933
	mov ebx, eax
	call get_active_theme_id
	xor eax, 33
	xor r14d, 4
	or r14d, eax
	push 3
	pop r14
	cmovne r14d, ebx
	cmp r15d, 20
	cmove r14d, ebx
	jmp .L20d937
.L20d933:
	push -1
	pop r14
.L20d937:
	call get_active_theme_id
	mov ecx, r15d
	xor eax, 18
	xor ebx, ebx
	mov r12d, r14d
	xor ecx, 21
	or ecx, eax
	sete al
	cmove r12d, ebx
	test r14d, r14d
	cmovs r12d, r14d
	test r12d, r12d
	js .L20dc52
	mov edi, r15d
	mov byte ptr [rbp - 41], al
	call get_shifted_accent_color
	lea rdi, [rbp - 1168]
	mov esi, r12d
	mov rdx, r13
	mov ecx, eax
	call shape_text_with_font
	test eax, eax
	je .L20dc52
	mov r14d, dword ptr [rbp - 116]
	mov dword ptr [rbp - 48], r15d
	xor r15d, 12
	or r15d, r14d
	jne .L20d9c3
	push 13
	pop rdi
	call get_shifted_accent_color
	mov ebx, eax
	call get_theme_settings_block
	mov ecx, 268
	lea rdi, [rbp - 1168]
	mov esi, ebx
	bextr edx, dword ptr [rax + 40], ecx
	call set_shaped_text_fade
.L20d9c3:
	call get_active_theme_id
	mov r13d, eax
	test r14d, r14d
	je .L20d9e0
	cmp byte ptr [rbp - 41], 0
	jne .L20da08
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	jmp .L20da1d
.L20d9e0:
	xor ebx, ebx
	cmp r13d, 33
	mov r15d, r14d
	sete r14b
	call get_active_theme_id
	cmp eax, 6
	je .L20da12
	mov bl, r14b
	lea rax, [rip + pictures_data_241d70]
	vmovsd xmm0, qword ptr [rax + 8*rbx]
	jmp .L20da1a
.L20da08:
	vmovsd xmm0, qword ptr [rip + long_243280]
	jmp .L20da1d
.L20da12:
	vmovsd xmm0, qword ptr [rip + long_244848]
.L20da1a:
	mov r14d, r15d
.L20da1d:
	vmovsd qword ptr [rbp - 64], xmm0
	call get_active_theme_id
	cmp eax, 51
	jne .L20da77
	test r14d, r14d
	je .L20da41
	cmp r14d, 3
	jne .L20da4b
	vmovsd xmm0, qword ptr [rip + pictures_long_242f78]
	jmp .L20da72
.L20da41:
	vmovsd xmm0, qword ptr [rip + long_2432d8]
	jmp .L20da72
.L20da4b:
	xor eax, eax
	cmp dword ptr [rbp - 48], 21
	sete cl
	cmp r14d, 1
	je .L20da6a
	mov al, cl
	lea rdx, [rip + pictures_data_2418a0]
	vmovsd xmm0, qword ptr [rdx + 8*rax]
	jmp .L20da72
.L20da6a:
	vmovsd xmm0, qword ptr [rip + long_2430f8]
.L20da72:
	vmovsd qword ptr [rbp - 64], xmm0
.L20da77:
	test r14d, r14d
	jne .L20daaf
	vmovsd xmm1, qword ptr [rbp - 104]
	vxorpd xmm0, xmm0, xmm0
	vucomisd xmm1, xmm0
	jne .L20daaf
	jp .L20daaf
	vmovsd xmm0, qword ptr [rbp - 96]
	vucomisd xmm0, qword ptr [rip + menu_row_height]
	jne .L20daaf
	jp .L20daaf
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 88]
	lea rdx, [rbp - 64]
	call center_header_span
.L20daaf:
	call get_active_theme_id
	cmp eax, 51
	jne .L20daf7
	lea rbx, [rip + menu_bitmap_target]
	lea r14, [rbp - 192]
	xor edx, edx
	mov rdi, r14
	mov rsi, rbx
	call init_text_shadow_style
	vmovsd xmm3, qword ptr [rbp - 112]
	vmovsd xmm4, qword ptr [rbp - 88]
	vmovsd xmm5, qword ptr [rbp - 64]
	vmovsd xmm0, qword ptr [rbp - 72]
	vmovsd xmm1, qword ptr [rbp - 80]
	vmovsd xmm2, qword ptr [rbp - 104]
	jmp .L20dc31
.L20daf7:
	cmp r13d, 33
	jne .L20db17
	cmp dword ptr [rbp - 204], 0
	je .L20db17
	test r14d, r14d
	je .L20db57
	cmp dword ptr [rbp - 48], 20
	je .L20db69
	vxorpd xmm0, xmm0, xmm0
	jmp .L20db79
.L20db17:
	vmovsd xmm3, qword ptr [rbp - 112]
	vmovsd xmm4, qword ptr [rbp - 88]
	vmovsd xmm5, qword ptr [rbp - 64]
	lea rdi, [rip + menu_bitmap_target]
	lea rsi, [rbp - 1168]
	push 1
	pop r8
	vmovsd xmm0, qword ptr [rbp - 72]
	vmovsd xmm1, qword ptr [rbp - 80]
	vmovsd xmm2, qword ptr [rbp - 104]
	mov ecx, dword ptr [rbp - 52]
	mov edx, r12d
	call render_text_plain
	jmp .L20dc4f
.L20db57:
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmulsd xmm0, xmm0, qword ptr [rip + long_243c18]
	jmp .L20db79
.L20db69:
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmulsd xmm0, xmm0, qword ptr [rip + pictures_long_243308]
.L20db79:
	cmp dword ptr [rbp - 48], 20
	jne .L20db8d
	movabs rax, 4602318531202457272
	mov qword ptr [rbp - 64], rax
.L20db8d:
	vaddsd xmm1, xmm0, qword ptr [rbp - 72]
	vaddsd xmm0, xmm0, qword ptr [rbp - 80]
	vmovsd qword ptr [rbp - 72], xmm1
	vmovsd qword ptr [rbp - 80], xmm0
	test r14d, r14d
	je .L20dbc0
	vmovsd xmm0, qword ptr [rbp - 88]
	vmovsd qword ptr [rbp - 96], xmm0
	cmp r14d, 3
	jne .L20dbd4
	vmulsd xmm0, xmm0, qword ptr [rip + long_2431d0]
	jmp .L20dbe9
.L20dbc0:
	vmovsd xmm0, qword ptr [rbp - 88]
	vmovsd qword ptr [rbp - 96], xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + pictures_long_242838]
	jmp .L20dbe9
.L20dbd4:
	xor eax, eax
	cmp dword ptr [rbp - 48], 20
	lea rcx, [rip + pictures_data_241140]
	sete al
	vmulsd xmm0, xmm0, qword ptr [rcx + 8*rax]
.L20dbe9:
	vmulsd xmm0, xmm0, qword ptr [rip + menu_bitmap_scale]
	lea r14, [rbp - 192]
	mov esi, 1056809
	mov edx, 255
	xor ecx, ecx
	lea rbx, [rip + menu_bitmap_target]
	mov rdi, r14
	call init_text_outline_style
	vmovsd xmm3, qword ptr [rbp - 112]
	vmovsd xmm5, qword ptr [rbp - 64]
	vmovsd xmm0, qword ptr [rbp - 72]
	vmovsd xmm1, qword ptr [rbp - 80]
	vmovsd xmm2, qword ptr [rbp - 104]
	vmovsd xmm4, qword ptr [rbp - 96]
.L20dc31:
	lea rsi, [rbp - 1168]
	mov rdi, rbx
	mov edx, r12d
	mov ecx, dword ptr [rbp - 52]
	mov r8d, 255
	mov r9, r14
	call render_shaped_text
.L20dc4f:
	push 1
	pop rbx
.L20dc52:
	mov eax, ebx
	add rsp, 1128
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_bitmap_font_text, . - draw_bitmap_font_text
.endif

// Shapes a text in a theme colour and renders it into the bitmap.
.ifndef FROM_C_draw_simple_bitmap_text
	.section .text.draw_simple_bitmap_text,"ax",@progbits
	.globl draw_simple_bitmap_text
	.type draw_simple_bitmap_text,@function
draw_simple_bitmap_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1032
	vmovsd qword ptr [rbp - 88], xmm5
	mov ebx, ecx
	vmovsd qword ptr [rbp - 80], xmm4
	vmovsd qword ptr [rbp - 72], xmm3
	vmovsd qword ptr [rbp - 64], xmm2
	vmovsd qword ptr [rbp - 56], xmm1
	vmovsd qword ptr [rbp - 48], xmm0
	mov r13d, edx
	mov r12, rsi
	call get_theme_font_index
	xor r14d, r14d
	test eax, eax
	js .L20dd49
	mov edi, r13d
	mov r15d, eax
	call get_shifted_accent_color
	lea rdi, [rbp - 1064]
	mov esi, r15d
	mov rdx, r12
	mov ecx, eax
	call shape_text_with_font
	test eax, eax
	je .L20dd49
	lea rdi, [rip + menu_bitmap_target]
	lea rsi, [rbp - 1064]
	push 1
	pop r14
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 56]
	vmovsd xmm2, qword ptr [rbp - 64]
	vmovsd xmm3, qword ptr [rbp - 72]
	vmovsd xmm4, qword ptr [rbp - 80]
	vmovsd xmm5, qword ptr [rbp - 88]
	mov edx, r15d
	mov ecx, ebx
	mov r8d, r14d
	call render_text_plain
.L20dd49:
	mov eax, r14d
	add rsp, 1032
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_simple_bitmap_text, . - draw_simple_bitmap_text
.endif

// Shapes a text and draws it centred within margins.
.ifndef FROM_C_draw_aligned_bitmap_text
	.section .text.draw_aligned_bitmap_text,"ax",@progbits
	.globl draw_aligned_bitmap_text
	.type draw_aligned_bitmap_text,@function
draw_aligned_bitmap_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 1008
	vmovsd qword ptr [rbp - 64], xmm3
	vmovsd qword ptr [rbp - 40], xmm2
	vmovsd qword ptr [rbp - 56], xmm1
	vmovsd qword ptr [rbp - 48], xmm0
	mov r12d, edx
	mov r15, rsi
	call get_theme_font_index
	xor ebx, ebx
	test eax, eax
	js .L20e08f
	mov edi, r12d
	mov r14d, eax
	call get_shifted_accent_color
	lea rdi, [rbp - 1040]
	mov esi, r14d
	mov rdx, r15
	mov ecx, eax
	call shape_text_with_font
	test eax, eax
	je .L20e08f
	vmovsd xmm0, qword ptr [rip + long_244730]
	call scale_to_screen_pixels
	vmovsd xmm2, qword ptr [rbp - 40]
	vmovsd xmm1, qword ptr [rip + screen_stage_height]
	lea rdi, [rbp - 1040]
	vmulsd xmm4, xmm2, qword ptr [rip + menu_pixel_scale]
	vsubsd xmm1, xmm1, xmm0
	push 1
	pop rbx
	vmovsd xmm6, qword ptr [rip + long_243b00]
	vmovsd xmm2, qword ptr [rbp - 48]
	vmovsd xmm3, qword ptr [rbp - 56]
	vmovsd xmm5, qword ptr [rbp - 64]
	mov esi, r14d
	mov edx, ebx
	call draw_bitmap_text_aligned
.L20e08f:
	mov eax, ebx
	add rsp, 1008
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_aligned_bitmap_text, . - draw_aligned_bitmap_text
.endif

// Draws shaped text left, centred or right within bounds.
.ifndef FROM_C_draw_bitmap_text_aligned
	.section .text.draw_bitmap_text_aligned,"ax",@progbits
	.globl draw_bitmap_text_aligned
	.type draw_bitmap_text_aligned,@function
draw_bitmap_text_aligned:
	vcvtsi2sd xmm7, xmm15, dword ptr [rdi + 960]
	vmulsd xmm7, xmm4, xmm7
	vmulsd xmm7, xmm7, qword ptr [rip + long_243050]
	vmulsd xmm5, xmm5, xmm7
	vsubsd xmm7, xmm1, xmm0
	vminsd xmm7, xmm7, xmm5
	vxorpd xmm5, xmm5, xmm5
	vucomisd xmm5, xmm7
	jae .L20e36c
	mov eax, esi
	mov rsi, rdi
	cmp edx, 1
	jne .L20e332
	vaddsd xmm0, xmm0, xmm1
	vsubsd xmm0, xmm0, xmm7
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	jmp .L20e33a
.L20e332:
	test edx, edx
	je .L20e33a
	vsubsd xmm0, xmm1, xmm7
.L20e33a:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vaddsd xmm1, xmm7, xmm0
	lea rdi, [rip + menu_bitmap_target]
	mov edx, eax
	xor ecx, ecx
	vmovaps xmm5, xmm6
	xor r8d, r8d
	vmovsd qword ptr [rbp - 8], xmm7
	call render_text_plain
	vmovsd xmm5, qword ptr [rbp - 8]
	add rsp, 16
	pop rbp
.L20e36c:
	vmovapd xmm0, xmm5
	ret
	.size draw_bitmap_text_aligned, . - draw_bitmap_text_aligned
.endif

// Fills a single polygon in the drawing bitmap.
.ifndef FROM_C_fill_bitmap_polygon
	.section .text.fill_bitmap_polygon,"ax",@progbits
	.globl fill_bitmap_polygon
	.type fill_bitmap_polygon,@function
fill_bitmap_polygon:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rax, [rbp - 4]
	mov r8d, ecx
	mov dword ptr [rax], edx
	push 1
	pop rcx
	mov rdx, rax
	call fill_bitmap_contours
	add rsp, 16
	pop rbp
	ret
	.size fill_bitmap_polygon, . - fill_bitmap_polygon
.endif

// Rasterises one or more polygons with antialiasing into the bitmap.
.ifndef FROM_C_fill_bitmap_contours
	.section .text.fill_bitmap_contours,"ax",@progbits
	.globl fill_bitmap_contours
	.type fill_bitmap_contours,@function
fill_bitmap_contours:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	vmovsd xmm3, qword ptr [rdi + 24]
	vmovapd xmm4, xmmword ptr [rip + pictures_block_241680]
	vmovapd xmm1, xmmword ptr [rip + pictures_block_240e00]
	mov r13d, ecx
	vmovapd xmm2, xmm0
	mov r15, rdx
	mov r12, rsi
	xor eax, eax
	xor ecx, ecx
	vmovapd xmmword ptr [rbp - 96], xmm4
	vmovapd xmmword ptr [rbp - 80], xmm1
.L21de0f:
	cmp r13, rcx
	je .L21de1d
	add eax, dword ptr [r15 + 4*rcx]
	inc rcx
	jmp .L21de0f
.L21de1d:
	add eax, eax
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	xor ecx, ecx
.L21de2b:
	cmp rax, rcx
	je .L21de5b
	mov edx, ecx
	vmovsd xmm0, qword ptr [r12 + 8*rcx]
	inc rcx
	and edx, 1
	shl edx, 3
	vminsd xmm1, xmm0, qword ptr [rbp + rdx - 96]
	vmaxsd xmm0, xmm0, qword ptr [rbp + rdx - 80]
	vmovsd qword ptr [rbp + rdx - 96], xmm1
	vmovsd qword ptr [rbp + rdx - 80], xmm0
	jmp .L21de2b
.L21de5b:
	cmp qword ptr [rdi], 0
	je .L21dfdc
	vmulsd xmm0, xmm3, qword ptr [rbp - 96]
	vroundsd xmm0, xmm0, xmm0, 9
	vcvttsd2si ebx, xmm0
	vmulsd xmm0, xmm3, qword ptr [rbp - 80]
	vroundsd xmm0, xmm0, xmm0, 10
	vcvttsd2si ecx, xmm0
	mov r9d, ecx
	sub r9d, ebx
	cmp r9d, 383
	jg .L21dfdc
	vmulsd xmm0, xmm3, qword ptr [rbp - 88]
	vroundsd xmm0, xmm0, xmm0, 9
	vcvttsd2si r14d, xmm0
	vmulsd xmm0, xmm3, qword ptr [rbp - 72]
	vroundsd xmm0, xmm0, xmm0, 10
	vcvttsd2si edx, xmm0
	mov esi, edx
	sub esi, r14d
	lea eax, [rsi - 385]
	cmp eax, 4294966912
	jb .L21dfdc
	mov qword ptr [rbp - 136], rdi
	lea edi, [r9 + 1]
	mov qword ptr [rbp - 104], rsi
	mov qword ptr [rbp - 128], rdx
	mov dword ptr [rbp - 52], ecx
	vmovsd qword ptr [rbp - 144], xmm2
	mov qword ptr [rbp - 152], r8
	mov qword ptr [rbp - 112], r9
	vmovsd qword ptr [rbp - 48], xmm3
	call clear_coverage_buffer
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0xbb,0x57,0x02,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0xa4,0x57,0x02,0x00
.endif
	vcvtsi2sd xmm0, xmm15, ebx
	vmovsd xmm4, qword ptr [rbp - 48]
	mov qword ptr [rbp - 120], r14
	mov dword ptr [rbp - 56], ebx
	mov qword ptr [rbp - 160], r13
	vxorpd xmm0, xmm0, xmm1
	vmovapd xmmword ptr [rbp - 192], xmm0
	vcvtsi2sd xmm0, xmm15, r14d
	xor r14d, r14d
	vxorpd xmm0, xmm0, xmm1
	vmovapd xmmword ptr [rbp - 176], xmm0
.L21df3c:
	cmp r14, r13
	je .L21dfe8
	mov eax, dword ptr [r15 + 4*r14]
	lea rbx, [r12 + 8]
	xor r13d, r13d
	lea ecx, [rax - 1]
.L21df54:
	movsxd rdx, eax
	cmp r13, rdx
	jge .L21dfc5
	add ecx, ecx
	vmovapd xmm3, xmmword ptr [rbp - 192]
	vmovsd xmm2, qword ptr [rbx - 8]
	vmovapd xmm5, xmmword ptr [rbp - 176]
	movsxd rax, ecx
	vmovsd xmm0, qword ptr [r12 + 8*rax]
	vmovsd xmm1, qword ptr [r12 + 8*rax + 8]
	vfmadd132sd xmm2, xmm3, xmm4
	vfmadd132sd xmm0, xmm3, xmm4
	vmovsd xmm3, qword ptr [rbx]
	vfmadd132sd xmm1, xmm5, xmm4
	vcvtsd2ss xmm0, xmm0, xmm0
	vfmadd132sd xmm3, xmm5, xmm4
	vcvtsd2ss xmm1, xmm1, xmm1
	vcvtsd2ss xmm2, xmm2, xmm2
	vcvtsd2ss xmm3, xmm3, xmm3
	call rasterize_line_coverage
	vmovsd xmm4, qword ptr [rbp - 48]
	mov eax, dword ptr [r15 + 4*r14]
	mov ecx, r13d
	inc r13
	add rbx, 16
	jmp .L21df54
.L21dfc5:
	mov r13, qword ptr [rbp - 160]
	add eax, eax
	inc r14
	cdqe
	lea r12, [r12 + 8*rax]
	jmp .L21df3c
.L21dfdc:
	add rsp, 152
	jmp .L21e0c1
.L21dfe8:
	mov rax, qword ptr [rip + long_3104a8]
	lea r15, [rip + memset]
	xor r13d, r13d
	mov qword ptr [rbp - 48], rax
	lea rbx, [rax + 602112]
	mov rax, qword ptr [rbp - 112]
	add eax, 97
	movsxd r12, eax
	mov eax, dword ptr [rbp - 104]
	imul r14, rax, 1248
.L21e018:
	cmp r14, r13
	je .L21e032
	lea rdi, [rbx + r13]
	xor esi, esi
	mov rdx, r12
	call r15
	add r13, 1248
	jmp .L21e018
.L21e032:
	mov rdi, qword ptr [rbp - 48]
	mov esi, 1248
	add rdi, 602144
	call accumulate_coverage_to_bytes
	mov esi, dword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 136]
	vmovsd xmm0, qword ptr [rip + long_2445f8]
	vmovsd xmm1, qword ptr [rbp - 144]
	mov r8d, dword ptr [rbp - 52]
	mov r9, qword ptr [rbp - 120]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x2e,0x56,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x17,0x56,0x02,0x00
.endif
	mov eax, esi
	mov r10d, dword ptr [rdi + 16]
	inc r8d
	lea edx, [r9 + 32]
	sar eax, 31
	andn ecx, eax, esi
	mov eax, dword ptr [rdi + 12]
	cmp r8d, eax
	cmovge r8d, eax
	cmp r10d, r9d
	mov eax, dword ptr [rdi + 20]
	cmovg r9d, r10d
	mov r10, qword ptr [rbp - 128]
	cmp eax, r10d
	cmovl r10d, eax
	vcvttsd2si eax, xmm0
	push 0
	push rax
	push qword ptr [rbp - 152]
	push r10
	call blit_glyph_coverage
	add rsp, 184
.L21e0c1:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_bitmap_contours, . - fill_bitmap_contours
.endif

// Draws a hollow rectangle from two contours.
.ifndef FROM_C_draw_bitmap_frame
	.section .text.draw_bitmap_frame,"ax",@progbits
	.globl draw_bitmap_frame
	.type draw_bitmap_frame,@function
draw_bitmap_frame:
	push rbp
	mov rbp, rsp
	sub rsp, 144
	vaddsd xmm2, xmm0, xmm2
	vaddsd xmm3, xmm1, xmm3
	lea rsi, [rbp - 144]
	movabs rax, 17179869188
	lea rdx, [rbp - 8]
	mov r8d, edi
	lea rdi, [rip + menu_bitmap_target]
	vmovsd qword ptr [rsi], xmm0
	vmovsd qword ptr [rsi + 8], xmm1
	mov qword ptr [rdx], rax
	vmovsd qword ptr [rsi + 16], xmm2
	vmovsd qword ptr [rsi + 24], xmm1
	vmovsd qword ptr [rsi + 32], xmm2
	vmovsd qword ptr [rsi + 40], xmm3
	vmovsd qword ptr [rsi + 48], xmm0
	vaddsd xmm0, xmm0, xmm4
	vaddsd xmm1, xmm1, xmm4
	vmovsd qword ptr [rsi + 56], xmm3
	vsubsd xmm2, xmm2, xmm4
	vmovsd qword ptr [rsi + 64], xmm0
	vmovsd qword ptr [rsi + 72], xmm1
	vmovsd qword ptr [rsi + 80], xmm0
	vsubsd xmm0, xmm3, xmm4
	vmovsd qword ptr [rsi + 88], xmm0
	vmovsd qword ptr [rsi + 96], xmm2
	vmovsd qword ptr [rsi + 104], xmm0
	vmovsd qword ptr [rsi + 112], xmm2
	vmovsd qword ptr [rsi + 120], xmm1
	push 2
	pop rcx
	vmovaps xmm0, xmm5
	call fill_bitmap_contours
	add rsp, 144
	pop rbp
	ret
	.size draw_bitmap_frame, . - draw_bitmap_frame
.endif

// Draws two thick line segments as quads.
.ifndef FROM_C_draw_bitmap_cross
	.section .text.draw_bitmap_cross,"ax",@progbits
	.globl draw_bitmap_cross
	.type draw_bitmap_cross,@function
draw_bitmap_cross:
	push rbp
	mov rbp, rsp
	sub rsp, 480
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0x56,0x2e,0x02,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0x3f,0x2e,0x02,0x00
.endif
	mov r8d, esi
	xor ecx, ecx
	xor eax, eax
.L220871:
	cmp rcx, 2
	je .L220911
	mov edx, ecx
	vcvtsi2sd xmm3, xmm15, ecx
	xor edx, 1
	vcvtsi2sd xmm4, xmm15, edx
	vxorpd xmm3, xmm3, xmm2
	vunpcklpd xmm3, xmm4, xmm3
	vmovupd xmm4, xmmword ptr [rdi + rax + 16]
	vsubpd xmm4, xmm4, xmmword ptr [rdi + rax]
	vpermpd ymm3, ymm3, 5
	vmulpd xmm5, xmm4, xmm4
	vshufpd xmm5, xmm5, xmm5, 1
	vfmadd231sd xmm5, xmm4, xmm4
	vsqrtsd xmm5, xmm5, xmm5
	vdivsd xmm5, xmm0, xmm5
	vmovddup xmm5, xmm5
	vmulpd xmm4, xmm4, xmm5
	vinsertf128 ymm5, ymm4, xmm4, 1
	vfmadd213pd ymm5, ymm3, ymmword ptr [rdi + rax]
	vpermpd ymm3, ymm4, 17
	mov dword ptr [rbp + 4*rcx - 32], 4
	inc rcx
	vsubpd ymm4, ymm5, ymm3
	vaddpd ymm3, ymm3, ymm5
	vblendpd ymm5, ymm4, ymm3, 10
	vblendpd ymm3, ymm3, ymm4, 10
	vpermpd ymm5, ymm5, 78
	vmovupd ymmword ptr [rbp + 4*rax - 480], ymm3
	vmovupd ymmword ptr [rbp + 4*rax - 448], ymm5
	add rax, 16
	jmp .L220871
.L220911:
	lea rdi, [rip + menu_bitmap_target]
	lea rsi, [rbp - 480]
	lea rdx, [rbp - 32]
	push 2
	pop rcx
	vmovaps xmm0, xmm1
	vzeroupper
	call fill_bitmap_contours
	add rsp, 480
	pop rbp
	ret
	.size draw_bitmap_cross, . - draw_bitmap_cross
.endif

// Fills a circle as a 32 point polygon.
.ifndef FROM_C_draw_bitmap_circle
	.section .text.draw_bitmap_circle,"ax",@progbits
	.globl draw_bitmap_circle
	.type draw_bitmap_circle,@function
draw_bitmap_circle:
	push rbp
	mov rbp, rsp
	sub rsp, 512
	vmovsd xmm7, qword ptr [rip + long_243370]
	vmovsd xmm4, qword ptr [rip + pictures_long_2430b8]
	vmovsd xmm5, qword ptr [rip + pictures_long_243550]
	vmovsd xmm6, qword ptr [rip + pictures_long_243680]
	mov ecx, edi
	vxorpd xmm3, xmm3, xmm3
	xor eax, eax
.L22096e:
	cmp rax, 512
	je .L2209b2
	vmovapd xmm8, xmm3
	vmulsd xmm9, xmm3, xmm4
	vmulsd xmm3, xmm3, xmm5
	vfmadd213sd xmm8, xmm2, xmm1
	vfmadd231sd xmm9, xmm7, xmm5
	vfmadd231sd xmm3, xmm7, xmm6
	vfmadd213sd xmm7, xmm2, xmm0
	vmovsd qword ptr [rbp + rax - 512], xmm7
	vmovsd qword ptr [rbp + rax - 504], xmm8
	add rax, 16
	vmovapd xmm7, xmm9
	jmp .L22096e
.L2209b2:
	lea rdi, [rip + menu_bitmap_target]
	lea rsi, [rbp - 512]
	push 32
	pop rdx
	vmovsd xmm0, qword ptr [rip + long_243370]
	call fill_bitmap_polygon
	add rsp, 512
	pop rbp
	ret
	.size draw_bitmap_circle, . - draw_bitmap_circle
.endif

// Fills a rectangle as a four point polygon.
.ifndef FROM_C_draw_bitmap_rect
	.section .text.draw_bitmap_rect,"ax",@progbits
	.globl draw_bitmap_rect
	.type draw_bitmap_rect,@function
draw_bitmap_rect:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vaddsd xmm2, xmm0, xmm2
	lea rsi, [rbp - 64]
	mov ecx, edi
	lea rdi, [rip + menu_bitmap_target]
	vmovsd qword ptr [rsi], xmm0
	vmovsd qword ptr [rsi + 8], xmm1
	vmovsd qword ptr [rsi + 16], xmm2
	vmovsd qword ptr [rsi + 24], xmm1
	vaddsd xmm1, xmm1, xmm3
	vmovsd qword ptr [rsi + 32], xmm2
	vmovsd qword ptr [rsi + 40], xmm1
	vmovsd qword ptr [rsi + 48], xmm0
	vmovsd qword ptr [rsi + 56], xmm1
	push 4
	pop rdx
	vmovaps xmm0, xmm4
	call fill_bitmap_polygon
	add rsp, 64
	pop rbp
	ret
	.size draw_bitmap_rect, . - draw_bitmap_rect
.endif

// Unsure: fills a six point shape from a table of offsets.
.ifndef FROM_C_draw_bitmap_star
	.section .text.draw_bitmap_star,"ax",@progbits
	.globl draw_bitmap_star
	.type draw_bitmap_star,@function
draw_bitmap_star:
	push rbp
	mov rbp, rsp
	sub rsp, 256
	vmovsd xmm3, qword ptr [rip + long_243568]
	mov ecx, esi
	xor eax, eax
.L220a46:
	cmp rax, 12
	je .L220a77
	vmovapd xmm4, xmm0
	test al, 1
	je .L220a58
	vmovapd xmm4, xmm1
.L220a58:
	movsx edx, word ptr [rdi + 2*rax]
	vcvtsi2sd xmm5, xmm15, edx
	vmulsd xmm5, xmm5, xmm3
	vfmadd213sd xmm5, xmm2, xmm4
	vmovsd qword ptr [rbp + 8*rax - 256], xmm5
	inc rax
	jmp .L220a46
.L220a77:
	lea rdi, [rip + menu_bitmap_target]
	lea rsi, [rbp - 256]
	push 6
	pop rdx
	vmovsd xmm0, qword ptr [rip + long_243370]
	call fill_bitmap_polygon
	add rsp, 256
	pop rbp
	ret
	.size draw_bitmap_star, . - draw_bitmap_star
.endif
