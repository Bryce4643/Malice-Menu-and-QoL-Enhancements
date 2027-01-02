// The exact code of modhost/overlay.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Stores the pointers and sizes used to fetch and draw icons.
.ifndef FROM_C_set_menu_icon_interfaces
	.section .text.set_menu_icon_interfaces,"ax",@progbits
	.globl set_menu_icon_interfaces
	.type set_menu_icon_interfaces,@function
set_menu_icon_interfaces:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi]
	movups xmmword ptr [rip + overlay_block_1fb008], xmm0
	mov qword ptr [rip + block_1fb018], rsi
	mov dword ptr [rip + data_1fb020], edx
	mov qword ptr [rip + overlay_long_1fb028], rcx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_menu_icon_interfaces, . - set_menu_icon_interfaces
.endif

// Stores two callbacks used later by the icon picture setup.
.ifndef FROM_C_set_memory_provider_callbacks
	.section .text.set_memory_provider_callbacks,"ax",@progbits
	.globl set_memory_provider_callbacks
	.type set_memory_provider_callbacks,@function
set_memory_provider_callbacks:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + overlay_long_1fb030], rdi
	mov qword ptr [rip + overlay_long_1fb038], rsi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_memory_provider_callbacks, . - set_memory_provider_callbacks
.endif

// Unsure: allocates and hooks up one of at most 16 slots for icon drawing on first use.
.ifndef FROM_C_prepare_icon_draw_slot
	.section .text.prepare_icon_draw_slot,"ax",@progbits
	.globl prepare_icon_draw_slot
	.type prepare_icon_draw_slot,@function
prepare_icon_draw_slot:
	xor eax, eax
	cmp qword ptr [rip + overlay_block_1fb008], 0
	je .L62c
	cmp qword ptr [rip + overlay_data_1fb010], 0
	je .L62c
	mov rcx, qword ptr [rip + overlay_long_1fb030]
	test rcx, rcx
	je .L62c
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r15, rdi
	mov edi, dword ptr [rip + overlay_int_1fb040]
	cmp edi, 16
	je .L61e
	cmp qword ptr [rip + long_1fb048], 0
	jne .L49a
	mov edi, 524288
	call rcx
	test rax, rax
	je .L61c
	mov edx, 262144
	mov rdi, rax
	xor esi, esi
	mov rbx, rax
	call memset
	mov rax, rbx
	add rax, 262144
	mov qword ptr [rip + long_1fb050], rax
	mov qword ptr [rip + long_1fb048], rbx
	mov edi, dword ptr [rip + overlay_int_1fb040]
.L49a:
	call encode_icon_slot_bits
	mov rcx, rax
	shr rcx, 16
	mov qword ptr [rbp - 80], rcx
	mov rcx, rax
	shr rcx, 32
	mov qword ptr [rbp - 72], rcx
	mov rsi, rax
	shr rsi, 2
	and esi, 16383
	mov rcx, rax
	mov qword ptr [rbp - 88], rax
	shr eax, 18
	mov qword ptr [rbp - 96], rax
	mov eax, esi
	shl eax, 6
	mov dword ptr [rbp - 52], eax
	mov eax, esi
	shl eax, 8
	mov dword ptr [rbp - 48], eax
	mov eax, esi
	shl eax, 7
	mov dword ptr [rbp - 44], eax
	xor ecx, ecx
	mov qword ptr [rbp - 120], rsi
	.byte 0x66,0x90
.L4f0:
	mov rax, qword ptr [rbp - 96]
	mov qword ptr [rbp - 104], rcx
	lea edx, [rcx + rax]
	mov eax, edx
	and eax, 4
	shl eax, 6
	mov ecx, edx
	and ecx, 8
	shl ecx, 7
	mov edi, edx
	shl edi, 4
	and edi, 48
	or edi, eax
	or edi, ecx
	mov dword ptr [rbp - 56], edi
	shr edx
	and edx, 16376
	mov dword ptr [rbp - 60], edx
	mov qword ptr [rbp - 112], r15
	mov r12d, dword ptr [rbp - 44]
	mov r14d, dword ptr [rbp - 48]
	mov ebx, dword ptr [rbp - 52]
	xor r13d, r13d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L540:
	mov eax, r12d
	and eax, 512
	or eax, dword ptr [rbp - 56]
	mov ecx, r14d
	and ecx, 2048
	mov edx, ebx
	and edx, 192
	or edx, eax
	or edx, ecx
	lea edi, [rsi + r13]
	shr edi, 4
	add edi, dword ptr [rbp - 60]
	shl edi, 12
	or edi, edx
	add rdi, qword ptr [rip + long_1fb048]
	mov edx, 16
	mov rsi, r15
	call memcpy_import
	mov rsi, qword ptr [rbp - 120]
	inc r13
	add ebx, 64
	add r14d, 256
	sub r12d, -128
	add r15, 16
	cmp r13, 32
	jne .L540
	mov rcx, qword ptr [rbp - 104]
	inc rcx
	mov r15, qword ptr [rbp - 112]
	add r15, 512
	cmp rcx, 32
	jne .L4f0
	movsxd rax, dword ptr [rip + overlay_int_1fb040]
	movabs rdi, 8534437169659248640
	add rdi, rax
	movups xmm0, xmmword ptr [rip + block_1fb018]
	movaps xmmword ptr [rbp - 144], xmm0
	mov rax, qword ptr [rbp - 88]
	mov word ptr [rbp - 128], ax
	mov rax, qword ptr [rbp - 80]
	mov word ptr [rbp - 126], ax
	mov rax, qword ptr [rbp - 72]
	mov dword ptr [rbp - 124], eax
	lea rsi, [rbp - 144]
	mov rbx, rdi
	call store_icon_slot
	test al, al
	je .L61c
	inc dword ptr [rip + overlay_int_1fb040]
	mov byte ptr [rip + overlay_byte_1fb058], 1
	mov rax, rbx
	jmp .L61e
.L61c:
	xor eax, eax
.L61e:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L62c:
	ret
	nop dword ptr [rax]
	.size prepare_icon_draw_slot, . - prepare_icon_draw_slot
.endif

// Returns true when at least one icon slot was set up.
.ifndef FROM_C_has_icon_slots
	.section .text.has_icon_slots,"ax",@progbits
	.globl has_icon_slots
	.type has_icon_slots,@function
has_icon_slots:
	push rbp
	mov rbp, rsp
	cmp dword ptr [rip + overlay_int_1fb040], 0
	setne al
	pop rbp
	ret
	.size has_icon_slots, . - has_icon_slots
.endif

// Returns 0 with no icon slots, else runs the check of the icon interface.
.ifndef FROM_C_check_icon_slots_ready
	.section .text.check_icon_slots_ready,"ax",@progbits
	.globl check_icon_slots_ready
	.type check_icon_slots_ready,@function
check_icon_slots_ready:
	cmp dword ptr [rip + overlay_int_1fb040], 0
	.byte 0x74,0x1f
	.size check_icon_slots_ready, . - check_icon_slots_ready
.endif

// Asks a helper about the stored interface with a callback and tests whether the answer is 2.
.ifndef FROM_C_test_icon_interface_status
	.section .text.test_icon_interface_status,"ax",@progbits
	.globl test_icon_interface_status
	.type test_icon_interface_status,@function
test_icon_interface_status:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rip + overlay_block_1fb008]
	lea rsi, [rip + hook_icon_picture_call]
	call install_hook
	cmp eax, 2
	sete al
	pop rbp
	ret
	.globl inside_668
inside_668:
	xor eax, eax
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size test_icon_interface_status, . - test_icon_interface_status
.endif

// Hooked call that records icon requests by a name hash and forwards to the original.
.ifndef FROM_C_hook_icon_picture_call
	.section .text.hook_icon_picture_call,"ax",@progbits
	.globl hook_icon_picture_call
	.type hook_icon_picture_call,@function
hook_icon_picture_call:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	movdqa xmmword ptr [rbp - 64], xmm1
	movaps xmmword ptr [rbp - 80], xmm0
	mov r14d, ecx
	mov r12, rdx
	mov rbx, rsi
	mov r13, rdi
	mov rdi, qword ptr [rip + overlay_block_1fb008]
	call get_hook_original
	mov r15, rax
	mov rax, rbx
	shr rax, 4
	movabs rcx, 533402323103703040
	cmp rax, rcx
	jne .L749
	lock
	inc dword ptr [rip + overlay_block_1fb068]
	mov eax, dword ptr [rip + int_1fb000]
	cmp eax, 1
	jne .L7e8
	movzx eax, byte ptr [rip + overlay_byte_1fb060]
	test al, 1
	je .L7e8
	lea rsi, [rbp - 104]
	mov rdi, rbx
	call is_icon_slot_key
	test al, al
	je .L7e8
	movq xmm0, qword ptr [rbp - 88]
	pxor xmm1, xmm1
	punpcklwd xmm0, xmm1
	cvtdq2ps xmm1, xmm0
	mov rsi, qword ptr [rbp - 104]
	mov edx, dword ptr [rbp - 96]
	mov rdi, r13
	mov rcx, r12
	mov r8d, r14d
	movaps xmm0, xmmword ptr [rbp - 80]
	call qword ptr [rip + overlay_data_1fb010]
	movdqa xmm1, xmmword ptr [rbp - 64]
	xor ecx, ecx
	test rax, rax
	sete cl
	lea rdx, [rip + overlay_block_1fb068]
	lock
	inc dword ptr [rdx + 4*rcx + 4]
	test rax, rax
	jne .L812
	jmp .L7ef
.L749:
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r12
	mov ecx, r14d
	movaps xmm0, xmmword ptr [rbp - 80]
	movdqa xmm1, xmmword ptr [rbp - 64]
	call r15
	mov ecx, dword ptr [rip + overlay_int_1fbc94]
	test ecx, ecx
	je .L7af
	lea edx, [rcx - 1]
	cmp rdx, 63
	mov esi, 63
	cmovb rsi, rdx
	lea rdx, [rsi + 2*rsi]
	shl rdx, 4
	add rdx, 48
	xor esi, esi
	lea rdi, [rip + overlay_data_1fb090]
.L790:
	mov r8, qword ptr [rsi + rdi]
	cmp r8, rbx
	je .L8ab
	add rsi, 48
	cmp rdx, rsi
	jne .L790
	cmp ecx, 63
	ja .L8ab
.L7af:
	mov ecx, 1
	lock
	xadd dword ptr [rip + overlay_int_1fbc94], ecx
	cmp ecx, 63
	ja .L8ab
	mov ecx, ecx
	lea rcx, [rcx + 2*rcx]
	shl rcx, 4
	lea rdx, [rip + overlay_data_1fb090]
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rcx + rdx + 28], xmm0
	movaps xmm0, xmmword ptr [rbp - 80]
	jmp .L890
.L7e8:
	lock
	inc dword ptr [rip + overlay_data_1fb070]
.L7ef:
	movabs rsi, 9184734074981741156
	mov rdi, r13
	mov rdx, r12
	mov ecx, r14d
	movaps xmm0, xmmword ptr [rbp - 80]
	movaps xmm1, xmmword ptr [rbp - 64]
	call r15
	movdqa xmm1, xmmword ptr [rbp - 64]
.L812:
	mov ecx, dword ptr [rip + overlay_int_1fbc94]
	test ecx, ecx
	movaps xmm0, xmmword ptr [rbp - 80]
	je .L867
	lea edx, [rcx - 1]
	cmp rdx, 63
	mov esi, 63
	cmovb rsi, rdx
	lea rdx, [rsi + 2*rsi]
	shl rdx, 4
	add rdx, 48
	xor esi, esi
	lea rdi, [rip + overlay_data_1fb090]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L850:
	mov r8, qword ptr [rsi + rdi]
	cmp r8, rbx
	je .L8ab
	add rsi, 48
	cmp rdx, rsi
	jne .L850
	cmp ecx, 63
	ja .L8ab
.L867:
	mov ecx, 1
	lock
	xadd dword ptr [rip + overlay_int_1fbc94], ecx
	cmp ecx, 63
	ja .L8ab
	mov ecx, ecx
	lea rcx, [rcx + 2*rcx]
	shl rcx, 4
	lea rdx, [rip + overlay_data_1fb090]
	movdqu xmmword ptr [rcx + rdx + 28], xmm1
.L890:
	movlps qword ptr [rcx + rdx + 20], xmm0
	mov dword ptr [rcx + rdx + 16], r14d
	mov qword ptr [rcx + rdx + 8], rax
	mov qword ptr [rcx + rdx], rbx
	mov dword ptr [rcx + rdx + 44], 1
.L8ab:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size hook_icon_picture_call, . - hook_icon_picture_call
.endif

// Loads the pictures of wanted menu icons, logs their size and crop, and handles missing ones.
.ifndef FROM_C_process_wanted_icons
	.section .text.process_wanted_icons,"ax",@progbits
	.globl process_wanted_icons
	.type process_wanted_icons,@function
process_wanted_icons:
	cmp dword ptr [rip + overlay_int_1fb040], 0
	je .Lbc0
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov dword ptr [rbp - 44], edi
	mov eax, dword ptr [rip + overlay_int_1fbc94]
	cmp eax, 64
	mov ecx, 64
	cmovb ecx, eax
	mov dword ptr [rbp - 48], ecx
	cmp qword ptr [rip + overlay_long_1fb028], 0
	je .La3a
	mov eax, dword ptr [rip + overlay_int_1fbc90]
	lea r13, [rip + overlay_data_1fb090]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L920:
	cmp eax, dword ptr [rbp - 48]
	jae .La3a
	mov eax, eax
	lea rax, [rax + 2*rax]
	shl rax, 4
	mov eax, dword ptr [rax + r13 + 44]
	test eax, eax
	je .La3a
	mov eax, dword ptr [rip + overlay_int_1fbc90]
	lea rax, [rax + 2*rax]
	shl rax, 4
	mov r8, qword ptr [rax + r13]
	mov rcx, r8
	shr rcx, 32
	mov rdx, r8
	shr rdx, 4
	movabs rsi, 9184734074981741156
	cmp r8, rsi
	lea r11, [rip + data_15b0c2]
	mov r9, r11
	lea rsi, [rip + aTheGreyOne]
	cmove r9, rsi
	cvttss2si esi, dword ptr [rax + r13 + 20]
	mov qword ptr [rbp - 64], rsi
	cvttss2si esi, dword ptr [rax + r13 + 24]
	mov qword ptr [rbp - 56], rsi
	cvttss2si r14d, dword ptr [rax + r13 + 28]
	cvttss2si ebx, dword ptr [rax + r13 + 32]
	cvttss2si r15d, dword ptr [rax + r13 + 36]
	movabs rsi, 533402323103703040
	cmp rdx, rsi
	cvttss2si r12d, dword ptr [rax + r13 + 40]
	lea rdx, [rip + aOurs]
	cmove r9, rdx
	cmp qword ptr [rax + r13 + 8], 0
	mov r10d, dword ptr [rax + r13 + 16]
	lea rax, [rip + aNoPicture]
	cmove r11, rax
	mov esi, 200
	lea rdi, [rbp - 272]
	lea rdx, [rip + aIconsWantsUUSO]
	xor eax, eax
	push r11
	push r12
	push r15
	push rbx
	push r14
	push qword ptr [rbp - 56]
	push qword ptr [rbp - 64]
	push r10
	call measure_text_length_import
	add rsp, 64
	lea rdi, [rbp - 272]
	call qword ptr [rip + overlay_long_1fb028]
	mov eax, dword ptr [rip + overlay_int_1fbc90]
	inc eax
	mov dword ptr [rip + overlay_int_1fbc90], eax
	cmp qword ptr [rip + overlay_long_1fb028], 0
	jne .L920
.La3a:
	mov ebx, dword ptr [rbp - 44]
	test bl, bl
	jne .La58
	mov eax, dword ptr [rip + overlay_int_1fb05c]
	lea ecx, [rax + 1]
	mov dword ptr [rip + overlay_int_1fb05c], ecx
	test al, 31
	jne .Lb11
.La58:
	call get_texture_lookup_function
	test rax, rax
	je .La96
	mov rdi, qword ptr [rip + block_1fb018]
	xor ecx, ecx
	test rdi, rdi
	je .La98
	mov esi, dword ptr [rip + data_1fb020]
	test esi, esi
	je .La98
	call rax
	test rax, rax
	je .La96
	mov rdi, rax
	mov esi, 512
	call resolve_game_picture_handle
	test rax, rax
	setne cl
	jmp .La98
.La96:
	xor ecx, ecx
.La98:
	mov byte ptr [rip + overlay_byte_1fb060], cl
	test bl, bl
	je .Lb11
	cmp dword ptr [rip + int_1fb000], 1
	jne .Lb11
	test cl, cl
	je .Lb11
	mov rdi, qword ptr [rip + block_1fb018]
	mov esi, dword ptr [rip + data_1fb020]
	mov edx, 1
	call set_blur_page_lost
	call get_texture_lookup_function
	test rax, rax
	je .Lb28
	mov rdi, qword ptr [rip + block_1fb018]
	xor ebx, ebx
	test rdi, rdi
	je .Lb2a
	mov esi, dword ptr [rip + data_1fb020]
	test esi, esi
	je .Lb2a
	call rax
	test rax, rax
	je .Lbc1
	mov rdi, rax
	mov esi, 512
	call resolve_game_picture_handle
	mov rbx, rax
	cmp rbx, qword ptr [rip + long_1fb080]
	jne .Lb37
	jmp .Lbd0
.Lb11:
	cmp byte ptr [rip + byte_1fb061], 1
	jne .Lbaf
	call release_icon_picture
	jmp .Lbaf
.Lb28:
	xor ebx, ebx
.Lb2a:
	cmp rbx, qword ptr [rip + long_1fb080]
	je .Lbd0
.Lb37:
	mov rdi, qword ptr [rip + long_1fb050]
	mov edx, 262144
	mov rsi, rbx
	call memcpy_import
.Lb4b:
	mov rsi, qword ptr [rip + long_1fb048]
	mov edx, 262144
	mov rdi, rbx
	call memcpy_import
	mov r14, rbx
	and r14, -64
	lea r15, [rbx + 262144]
	jmp .Lb74
	nop
.Lb70:
	add r14, 64
.Lb74:
	cmp r14, r15
	jae .Lb90
	clflush byte ptr [r14]
	mov rax, qword ptr [rip + long_1fbc98]
	test rax, rax
	je .Lb70
	mov rdi, r14
	call rax
	jmp .Lb70
.Lb90:
	mfence
	mov qword ptr [rip + long_1fb080], rbx
	mov byte ptr [rip + overlay_byte_1fb058], 0
	mov byte ptr [rip + byte_1fb061], 1
	inc qword ptr [rip + overlay_long_1fb078]
.Lbaf:
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.Lbc0:
	ret
.Lbc1:
	xor ebx, ebx
	cmp rbx, qword ptr [rip + long_1fb080]
	jne .Lb37
.Lbd0:
	mov rsi, qword ptr [rip + long_1fb048]
	mov edx, 16
	mov rdi, rbx
	call memcmp
	test eax, eax
	jne .Lbf1
	cmp byte ptr [rip + overlay_byte_1fb058], 0
	je .Lbaf
.Lbf1:
	test eax, eax
	jne .Lb37
	jmp .Lb4b
	.byte 0x66,0x90
	.size process_wanted_icons, . - process_wanted_icons
.endif

// Copies the counters of icon requests into the caller's record.
.ifndef FROM_C_get_icon_request_stats
	.section .text.get_icon_request_stats,"ax",@progbits
	.globl get_icon_request_stats
	.type get_icon_request_stats,@function
get_icon_request_stats:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rcx, qword ptr [rip + overlay_long_1fb078]
	mov qword ptr [rdi + 16], rcx
	movups xmm0, xmmword ptr [rip + overlay_block_1fb068]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x66,0x90
	.size get_icon_request_stats, . - get_icon_request_stats
.endif

// Releases the icon resources and resets all of their globals.
.ifndef FROM_C_shutdown_icon_drawing
	.section .text.shutdown_icon_drawing,"ax",@progbits
	.globl shutdown_icon_drawing
	.type shutdown_icon_drawing,@function
shutdown_icon_drawing:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rip + long_1fb048]
	test rdi, rdi
	je .Ld5e
	mov rax, qword ptr [rip + overlay_long_1fb038]
	test rax, rax
	je .Ld5e
	call rax
.Ld5e:
	mov qword ptr [rip + long_1fb080], 0
	mov qword ptr [rip + long_1fb050], 0
	mov qword ptr [rip + long_1fb048], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rip + overlay_block_1fb008], xmm0
	mov dword ptr [rip + overlay_int_1fb040], 0
	mov byte ptr [rip + overlay_byte_1fb060], 0
	mov byte ptr [rip + byte_1fb061], 0
	mov byte ptr [rip + overlay_byte_1fb058], 0
	mov dword ptr [rip + overlay_int_1fb05c], 0
	lea rdi, [rip + overlay_data_1fb090]
	mov edx, 3072
	xor esi, esi
	call memset
	mov dword ptr [rip + overlay_int_1fbc90], 0
	mov dword ptr [rip + overlay_int_1fbc94], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rip + overlay_block_1fb068], xmm0
	mov qword ptr [rip + overlay_long_1fb078], 0
	mov dword ptr [rip + int_1fb000], 0
	pop rbp
	jmp clear_all_icon_slots
	int3
	int3
	.size shutdown_icon_drawing, . - shutdown_icon_drawing
.endif

// Draws the queued 2D items of the mods and logs how many were used.
.ifndef FROM_C_draw_overlay_2d_list
	.section .text.draw_overlay_2d_list,"ax",@progbits
	.globl draw_overlay_2d_list
	.type draw_overlay_2d_list,@function
draw_overlay_2d_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	call create_own_game_textures
	test al, al
	je .L5c7c
	cmp byte ptr [rip + overlay_byte_2056c0], 0
	jne .L5c7c
	call is_game_texture_overlay_active
	test al, al
	jne .L5c7c
	xor edi, edi
	call get_own_texture_handle
	mov qword ptr [rbp - 336], rax
	mov dword ptr [rbp - 328], edx
	mov edi, 1
	call get_own_texture_handle
	mov qword ptr [rbp - 320], rax
	mov dword ptr [rbp - 312], edx
	mov edi, 2
	call get_own_texture_handle
	mov qword ptr [rbp - 304], rax
	mov dword ptr [rbp - 296], edx
	mov edi, 3
	call get_own_texture_handle
	mov qword ptr [rbp - 288], rax
	mov dword ptr [rbp - 280], edx
	mov edi, 4
	call get_own_texture_handle
	mov qword ptr [rbp - 272], rax
	mov dword ptr [rbp - 264], edx
	mov edi, 5
	call get_own_texture_handle
	mov qword ptr [rbp - 256], rax
	mov dword ptr [rbp - 248], edx
	mov edi, 6
	call get_own_texture_handle
	mov qword ptr [rbp - 240], rax
	mov dword ptr [rbp - 232], edx
	mov edi, 8
	call get_own_texture_handle
	mov qword ptr [rbp - 224], rax
	mov dword ptr [rbp - 216], edx
	mov edi, 9
	call get_own_texture_handle
	mov qword ptr [rbp - 208], rax
	mov dword ptr [rbp - 200], edx
	mov edi, 10
	call get_own_texture_handle
	mov qword ptr [rbp - 192], rax
	mov dword ptr [rbp - 184], edx
	mov edi, 11
	call get_own_texture_handle
	mov qword ptr [rbp - 176], rax
	mov dword ptr [rbp - 168], edx
	mov edi, 7
	call get_own_texture_handle
	mov rbx, rax
	mov r14d, edx
	call release_all_blur_tiles
	call fill_soft_picture_texture
	lea r15, [rbp - 336]
	mov rdi, r15
	call set_blip_cover_callback
	mov rdi, r15
	call forward_blur_setup_copy
	mov rdi, rbx
	mov esi, r14d
	call set_soft_picture_source
	mov qword ptr [rbp - 80], GAME_2802ED0
	mov qword ptr [rbp - 72], GAME_280A280
	mov rsi, qword ptr [rbp - 272]
	mov edx, dword ptr [rbp - 264]
	lea rcx, [rip + write_log_line]
	lea rdi, [rbp - 80]
	call set_menu_icon_interfaces
	mov edi, 12
	call get_own_texture_handle
	mov rdi, rax
	mov esi, edx
	call set_icon_dictionary
	mov edi, 13
	call get_own_texture_handle
	mov qword ptr [rbp - 80], rax
	mov dword ptr [rbp - 72], edx
	mov edi, 14
	call get_own_texture_handle
	mov qword ptr [rbp - 64], rax
	mov dword ptr [rbp - 56], edx
	mov rsi, qword ptr [GAME_A7EA9C8]
	lea rdi, [rbp - 80]
	call create_overlay_picture_cache
	mov byte ptr [rip + overlay_byte_2056c0], 1
.L5c7c:
	call draw_overlay_frame
	lea rdi, [rbp - 80]
	call get_atlas_upload_state
	mov eax, dword ptr [rbp - 56]
	cmp eax, dword ptr [rip + overlay_int_2056b4]
	je .L5d5a
	mov dword ptr [rip + overlay_int_2056b4], eax
	mov ebx, dword ptr [rbp - 80]
	mov r14d, dword ptr [rip + overlay_int_2056b8]
	cmp ebx, r14d
	cmova r14d, ebx
	mov ecx, dword ptr [rbp - 64]
	mov dword ptr [rip + overlay_int_2056b8], r14d
	mov edx, dword ptr [rip + overlay_int_2056bc]
	cmp ecx, edx
	cmova edx, ecx
	mov dword ptr [rip + overlay_int_2056bc], edx
	imul eax, eax, 2519714147
	ror eax, 3
	cmp eax, 7158278
	ja .L5d5a
	call get_current_frame_value
	mov qword ptr [rbp - 88], rax
	mov r11d, dword ptr [rbp - 76]
	mov r12d, dword ptr [rbp - 72]
	mov r13d, dword ptr [rbp - 68]
	mov r15d, dword ptr [rip + overlay_int_2056bc]
	mov r10d, dword ptr [rbp - 60]
	sub rsp, 8
	lea rdx, [rip + a2dListUItemsOf]
	lea rdi, [rbp - 336]
	mov esi, 240
	mov ecx, ebx
	mov r8d, r14d
	mov r9d, 600
	xor eax, eax
	push r10
	push r15
	push r13
	push r12
	push r11
	push 400
	push qword ptr [rbp - 88]
	call measure_text_length_import
	add rsp, 64
	lea rdi, [rbp - 336]
	call write_log_line
	mov dword ptr [rip + overlay_int_2056bc], 0
	mov dword ptr [rip + overlay_int_2056b8], 0
.L5d5a:
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size draw_overlay_2d_list, . - draw_overlay_2d_list
.endif

// Allocates the picture cache once and stores the two source descriptions.
.ifndef FROM_C_create_overlay_picture_cache
	.section .text.create_overlay_picture_cache,"ax",@progbits
	.globl create_overlay_picture_cache
	.type create_overlay_picture_cache,@function
create_overlay_picture_cache:
	cmp qword ptr [rip + long_205fe0], 0
	je .L785b
	ret
.L785b:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov qword ptr [rip + overlay_long_205fe8], rsi
	mov edi, 163840
	call rsi
	mov qword ptr [rip + long_205fe0], rax
	movups xmm0, xmmword ptr [rbx]
	movaps xmmword ptr [rip + block_205ff0], xmm0
	movups xmm0, xmmword ptr [rbx + 16]
	movaps xmmword ptr [rip + overlay_block_206210], xmm0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size create_overlay_picture_cache, . - create_overlay_picture_cache
.endif

// Returns true when the picture cache memory exists.
.ifndef FROM_C_has_overlay_picture_cache
	.section .text.has_overlay_picture_cache,"ax",@progbits
	.globl has_overlay_picture_cache
	.type has_overlay_picture_cache,@function
has_overlay_picture_cache:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + long_205fe0], 0
	setne al
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size has_overlay_picture_cache, . - has_overlay_picture_cache
.endif

// Advances the cache frame counter and resets the per-frame upload budget.
.ifndef FROM_C_begin_overlay_picture_frame
	.section .text.begin_overlay_picture_frame,"ax",@progbits
	.globl begin_overlay_picture_frame
	.type begin_overlay_picture_frame,@function
begin_overlay_picture_frame:
	push rbp
	mov rbp, rsp
	inc qword ptr [rip + long_206430]
	mov qword ptr [rip + long_206438], rdi
	mov dword ptr [rip + overlay_int_206440], 48
	pop rbp
	ret
	.byte 0x66,0x90
	.size begin_overlay_picture_frame, . - begin_overlay_picture_frame
.endif

// Finds or creates a cached picture for a key, uploads it and fills the draw record.
.ifndef FROM_C_draw_cached_picture
	.section .text.draw_cached_picture,"ax",@progbits
	.globl draw_cached_picture
	.type draw_cached_picture,@function
draw_cached_picture:
	cmp qword ptr [rip + long_205fe0], 0
	je .L7b6b
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rbx, rcx
	mov r12d, edx
	mov r15, rsi
	mov r14, rdi
	call find_picture_cache_slot
	movsx rcx, word ptr [rax]
	test rcx, rcx
	je .L795d
	mov rax, qword ptr [rip + long_205fe0]
	lea rcx, [rcx + 4*rcx]
	shl rcx, 4
	lea rdx, [rax + rcx]
	add rdx, -80
	test rdx, rdx
	je .L795d
	add rax, rcx
	movsx ecx, byte ptr [rax - 36]
	cmp dword ptr [rip + int_208488], ecx
	je .L7b10
	mov rax, qword ptr [rax - 24]
	add rax, 4
	cmp rax, qword ptr [rip + long_206430]
	ja .L7b10
.L795d:
	movzx eax, word ptr [r14 + 28]
	test ax, ax
	je .L7b10
	movzx eax, ax
	cmp eax, 1024
	ja .L7b10
	movzx eax, word ptr [r14 + 30]
	add eax, 4294966271
	movzx eax, ax
	cmp eax, 64512
	jb .L7b10
	mov edi, r12d
	mov rsi, r14
	xor edx, edx
	call r15
	test al, al
	je .L7b10
	cmp qword ptr [rip + overlay_long_208480], 0
	jne .L79d3
	mov edi, 1056800
	call qword ptr [rip + overlay_long_205fe8]
	test rax, rax
	je .L7b10
	mov ecx, eax
	neg ecx
	and ecx, 15
	add rcx, rax
	mov qword ptr [rip + overlay_long_208480], rcx
.L79d3:
	lea rsi, [rbp - 46]
	mov rdi, r14
	call allocate_cache_picture_space
	test al, al
	je .L7b10
	mov rdx, qword ptr [rip + overlay_long_208480]
	mov edi, r12d
	mov rsi, r14
	call r15
	test al, al
	je .L7b10
	mov rdi, r14
	call find_picture_cache_slot
	movzx ecx, word ptr [rax]
	test cx, cx
	jne .L7a20
	mov ecx, dword ptr [rip + int_206470]
	inc ecx
	mov dword ptr [rip + int_206470], ecx
	mov word ptr [rax], cx
.L7a20:
	mov rax, qword ptr [r14 + 32]
	mov qword ptr [rbp - 80], rax
	movups xmm0, xmmword ptr [r14]
	movups xmm1, xmmword ptr [r14 + 16]
	movaps xmmword ptr [rbp - 96], xmm1
	movaps xmmword ptr [rbp - 112], xmm0
	movzx eax, word ptr [rbp - 42]
	mov word ptr [rbp - 68], ax
	mov edx, dword ptr [rbp - 46]
	mov dword ptr [rbp - 72], edx
	mov dword ptr [rbp - 66], edx
	mov word ptr [rbp - 62], ax
	mov rax, qword ptr [rip + long_206430]
	mov rdx, qword ptr [rip + long_205fe0]
	movsx rcx, cx
	lea rcx, [rcx + 4*rcx]
	shl rcx, 4
	movaps xmm2, xmmword ptr [rbp - 80]
	movups xmmword ptr [rdx + rcx - 48], xmm2
	movups xmmword ptr [rdx + rcx - 64], xmm1
	movups xmmword ptr [rdx + rcx - 80], xmm0
	mov rsi, qword ptr [rbp - 64]
	mov qword ptr [rdx + rcx - 32], rsi
	mov qword ptr [rdx + rcx - 24], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rdx + rcx - 16], xmm0
	movzx esi, word ptr [r14 + 30]
	mov eax, dword ptr [r14 + 32]
	lea esi, [rsi + 2*rax]
	add esi, 3
	cmp esi, 4
	jb .L7b06
	lea r15, [rdx + rcx]
	add r15, -80
	add eax, eax
	xor r13d, r13d
	xor r12d, r12d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7ac0:
	movzx ecx, word ptr [r14 + 28]
	lea edx, [rax + rcx]
	add edx, 3
	shr edx, 2
	imul edx, r13d
	add rdx, qword ptr [rip + overlay_long_208480]
	mov rdi, r15
	mov esi, r12d
	call upload_picture_rows
	inc r12d
	movzx eax, word ptr [r14 + 30]
	mov ecx, dword ptr [r14 + 32]
	lea edx, [rax + 2*rcx]
	add edx, 3
	mov eax, ecx
	add eax, eax
	shr edx, 2
	add r13d, 16
	cmp r12d, edx
	jb .L7ac0
.L7b06:
	mfence
	inc qword ptr [rip + overlay_block_206448]
.L7b10:
	mov rdi, r14
	call find_picture_cache_slot
	movsx rdx, word ptr [rax]
	xor eax, eax
	test rdx, rdx
	je .L7b70
	mov rcx, qword ptr [rip + long_205fe0]
	lea rdx, [rdx + 4*rdx]
	shl rdx, 4
	lea rdi, [rcx + rdx]
	add rdi, -80
	test rdi, rdi
	je .L7b70
	add rcx, rdx
	movsx eax, byte ptr [rcx - 36]
	cmp dword ptr [rip + int_208488], eax
	je .L7b5f
	mov rax, qword ptr [rcx - 24]
	add rax, 4
	cmp rax, qword ptr [rip + long_206430]
	jbe .L7b6e
.L7b5f:
	mov rsi, rbx
	call fill_cached_picture_quad
	mov al, 1
	jmp .L7b70
.L7b6b:
	xor eax, eax
	ret
.L7b6e:
	xor eax, eax
.L7b70:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size draw_cached_picture, . - draw_cached_picture
.endif

// Marks a cache entry used and computes its texture coordinates for drawing.
.ifndef FROM_C_fill_cached_picture_quad
	.section .text.fill_cached_picture_quad,"ax",@progbits
	.globl fill_cached_picture_quad
	.type fill_cached_picture_quad,@function
fill_cached_picture_quad:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 4136
	mov rbx, rsi
	mov r14, rdi
	mov rcx, qword ptr [rip + long_206430]
	mov qword ptr [rdi + 56], rcx
	movsx eax, byte ptr [rdi + 44]
	cdqe
	imul rdx, rax, 544
	lea r13, [rip + block_205ff0]
	mov qword ptr [rdx + r13 + 536], rcx
	cmp dword ptr [rip + int_208488], eax
	je .L7c51
	mov eax, dword ptr [rip + overlay_int_206440]
	test eax, eax
	jle .L7c51
	dec eax
	mov dword ptr [rip + overlay_int_206440], eax
	lea rsi, [rbp - 46]
	mov rdi, r14
	call allocate_cache_picture_space
	test al, al
	je .L7c4a
	mov qword ptr [rbp - 56], rbx
	movzx eax, word ptr [r14 + 44]
	mov word ptr [r14 + 50], ax
	mov eax, dword ptr [r14 + 40]
	mov dword ptr [r14 + 46], eax
	mov eax, dword ptr [rbp - 46]
	mov dword ptr [r14 + 40], eax
	movzx eax, word ptr [rbp - 42]
	mov word ptr [r14 + 44], ax
	mov rax, qword ptr [rip + long_206430]
	add rax, 2
	mov qword ptr [r14 + 72], rax
	movzx ecx, word ptr [r14 + 30]
	mov eax, dword ptr [r14 + 32]
	lea ecx, [rcx + 2*rax]
	add ecx, 3
	cmp ecx, 4
	jae .L7d13
.L7c3c:
	mfence
	inc qword ptr [rip + overlay_data_206450]
	mov rbx, qword ptr [rbp - 56]
.L7c4a:
	mov rcx, qword ptr [rip + long_206430]
.L7c51:
	lea rdx, [r14 + 40]
	lea rax, [r14 + 46]
	cmp qword ptr [r14 + 72], rcx
	cmova rdx, rax
	movsx rax, byte ptr [rdx + 4]
	imul rax, rax, 544
	mov qword ptr [rax + r13 + 536], rcx
	mov ecx, dword ptr [r14 + 32]
	test ecx, ecx
	je .L7c82
	xorps xmm0, xmm0
	jmp .L7c8a
.L7c82:
	movss xmm0, dword ptr [rip + int_16c700]
.L7c8a:
	movd xmm1, dword ptr [rdx]
	pxor xmm2, xmm2
	punpcklwd xmm1, xmm2
	movd xmm3, ecx
	pshufd xmm3, xmm3, 80
	paddd xmm3, xmm1
	punpckldq xmm3, xmm2
	movdqa xmm1, xmmword ptr [rip + overlay_block_16be70]
	por xmm3, xmm1
	subpd xmm3, xmm1
	cvtpd2ps xmm1, xmm3
	movd xmm3, dword ptr [r14 + 28]
	punpcklwd xmm3, xmm2
	cvtdq2ps xmm2, xmm3
	addps xmm2, xmm1
	movups xmm3, xmmword ptr [rax + r13]
	movups xmmword ptr [rbx], xmm3
	movlhps xmm2, xmm2
	shufps xmm0, xmm0, 0
	addps xmm1, xmm0
	subps xmm2, xmm0
	movsd xmm2, xmm1
	mulps xmm2, xmmword ptr [rip + overlay_block_16be80]
	movups xmmword ptr [rbx + 16], xmm2
	movaps xmm0, xmmword ptr [rip + block_16b1a0]
	movups xmmword ptr [rbx + 32], xmm0
	mov dword ptr [rbx + 48], 1065353216
	add rsp, 4136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L7d13:
	xor r15d, r15d
	jmp .L7d50
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7d20:
	mov rdi, r14
	mov esi, r15d
	lea rdx, [rbp - 4176]
	call upload_picture_rows
	inc r15d
	movzx ecx, word ptr [r14 + 30]
	mov eax, dword ptr [r14 + 32]
	lea ecx, [rcx + 2*rax]
	add ecx, 3
	shr ecx, 2
	cmp r15d, ecx
	jae .L7c3c
.L7d50:
	movzx ecx, word ptr [r14 + 28]
	lea eax, [rcx + 2*rax]
	add eax, 3
	cmp eax, 4
	jb .L7d20
	xor r12d, r12d
	xor ebx, ebx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7d70:
	movzx eax, word ptr [r14 + 46]
	shr eax, 2
	add eax, ebx
	movzx ecx, word ptr [r14 + 48]
	shr ecx, 2
	add ecx, r15d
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
	mov edi, ecx
	shl edi, 4
	and edi, 48
	or edi, edx
	mov edx, ecx
	and edx, 4
	shl edx, 6
	or edi, edx
	mov edx, ecx
	and edx, 8
	shl edx, 7
	or edi, edx
	and ecx, 524272
	shr eax, 4
	lea esi, [rax + 2*rcx]
	shl esi, 12
	or esi, edi
	movsx rax, byte ptr [r14 + 50]
	imul rax, rax, 544
	add rsi, qword ptr [rax + r13 + 16]
	mov eax, r12d
	and eax, -16
	lea rdi, [rax + rbp]
	add rdi, -4176
	mov edx, 16
	call memcpy_import
	inc rbx
	movzx eax, word ptr [r14 + 28]
	mov ecx, dword ptr [r14 + 32]
	lea eax, [rax + 2*rcx]
	add eax, 3
	shr eax, 2
	add r12, 16
	cmp rbx, rax
	jb .L7d70
	jmp .L7d20
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size fill_cached_picture_quad, . - fill_cached_picture_quad
.endif

// Creates a cache entry for a picture of valid size if it has none.
.ifndef FROM_C_reserve_cached_picture
	.section .text.reserve_cached_picture,"ax",@progbits
	.globl reserve_cached_picture
	.type reserve_cached_picture,@function
reserve_cached_picture:
	cmp qword ptr [rip + long_205fe0], 0
	je .L7f85
	movzx eax, word ptr [rdi + 28]
	test ax, ax
	je .L7f85
	movzx ecx, ax
	xor eax, eax
	cmp ecx, 1024
	ja .L7f87
	movzx ecx, word ptr [rdi + 30]
	add ecx, 4294966271
	movzx ecx, cx
	cmp ecx, 64512
	jb .L7f87
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	mov rbx, rdi
	call find_picture_cache_slot
	movsx rcx, word ptr [rax]
	test rcx, rcx
	je .L7ed3
	mov rax, qword ptr [rip + long_205fe0]
	lea rcx, [rcx + 4*rcx]
	shl rcx, 4
	lea rdx, [rax + rcx]
	add rdx, -80
	test rdx, rdx
	je .L7ed3
	add rax, rcx
	movsx ecx, byte ptr [rax - 36]
	cmp dword ptr [rip + int_208488], ecx
	je .L7f88
	mov rax, qword ptr [rax - 24]
	add rax, 4
	cmp rax, qword ptr [rip + long_206430]
	ja .L7f88
.L7ed3:
	lea rsi, [rbp - 14]
	mov rdi, rbx
	call allocate_cache_picture_space
	test al, al
	je .L7f88
	mov rdi, rbx
	call find_picture_cache_slot
	movzx ecx, word ptr [rax]
	test cx, cx
	jne .L7f08
	mov ecx, dword ptr [rip + int_206470]
	inc ecx
	mov dword ptr [rip + int_206470], ecx
	mov word ptr [rax], cx
.L7f08:
	mov rax, qword ptr [rbx + 32]
	mov qword ptr [rbp - 48], rax
	movups xmm0, xmmword ptr [rbx]
	movups xmm1, xmmword ptr [rbx + 16]
	movaps xmmword ptr [rbp - 64], xmm1
	movaps xmmword ptr [rbp - 80], xmm0
	movzx eax, word ptr [rbp - 10]
	mov word ptr [rbp - 36], ax
	mov edx, dword ptr [rbp - 14]
	mov dword ptr [rbp - 40], edx
	mov dword ptr [rbp - 34], edx
	mov word ptr [rbp - 30], ax
	mov rax, qword ptr [rip + long_206430]
	mov rdx, qword ptr [rip + long_205fe0]
	movsx rcx, cx
	lea rcx, [rcx + 4*rcx]
	shl rcx, 4
	movaps xmm2, xmmword ptr [rbp - 48]
	movups xmmword ptr [rdx + rcx - 48], xmm2
	movups xmmword ptr [rdx + rcx - 64], xmm1
	movups xmmword ptr [rdx + rcx - 80], xmm0
	mov rsi, qword ptr [rbp - 32]
	mov qword ptr [rdx + rcx - 32], rsi
	mov qword ptr [rdx + rcx - 24], rax
	mov qword ptr [rdx + rcx - 16], -1
	mov qword ptr [rdx + rcx - 8], 0
	mov al, 1
	jmp .L7f8a
.L7f85:
	xor eax, eax
.L7f87:
	ret
.L7f88:
	xor eax, eax
.L7f8a:
	add rsp, 72
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reserve_cached_picture, . - reserve_cached_picture
.endif

// Extends the lifetime of a cached picture so that it is not evicted.
.ifndef FROM_C_touch_cached_picture
	.section .text.touch_cached_picture,"ax",@progbits
	.globl touch_cached_picture
	.type touch_cached_picture,@function
touch_cached_picture:
	push rbp
	mov rbp, rsp
	mfence
	call find_picture_cache_slot
	movsx rcx, word ptr [rax]
	test rcx, rcx
	je .L88e3
	mov rax, qword ptr [rip + long_205fe0]
	lea rcx, [rcx + 4*rcx]
	shl rcx, 4
	lea rdx, [rax + rcx]
	add rdx, -80
	test rdx, rdx
	je .L88e3
	add rax, rcx
	movsx edx, byte ptr [rax - 36]
	mov rcx, qword ptr [rip + long_206430]
	cmp dword ptr [rip + int_208488], edx
	je .L88d4
	mov rdx, qword ptr [rax - 24]
	add rdx, 4
	cmp rdx, rcx
	jbe .L88e3
.L88d4:
	add rcx, 2
	mov qword ptr [rax - 16], rcx
	inc qword ptr [rip + overlay_block_206448]
.L88e3:
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size touch_cached_picture, . - touch_cached_picture
.endif

// Draws a picture only if it is already in the cache.
.ifndef FROM_C_draw_existing_cached_picture
	.section .text.draw_existing_cached_picture,"ax",@progbits
	.globl draw_existing_cached_picture
	.type draw_existing_cached_picture,@function
draw_existing_cached_picture:
	cmp qword ptr [rip + long_205fe0], 0
	je .L8979
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_picture_cache_slot
	movsx rdx, word ptr [rax]
	xor eax, eax
	test rdx, rdx
	je .L898a
	mov rcx, qword ptr [rip + long_205fe0]
	lea rdx, [rdx + 4*rdx]
	shl rdx, 4
	lea rdi, [rcx + rdx]
	add rdi, -80
	test rdi, rdi
	je .L898a
	add rcx, rdx
	movsx edx, byte ptr [rcx - 36]
	mov rax, qword ptr [rip + long_206430]
	cmp dword ptr [rip + int_208488], edx
	je .L8952
	mov rsi, qword ptr [rcx - 24]
	add rsi, 4
	cmp rsi, rax
	jbe .L8988
.L8952:
	cmp qword ptr [rcx - 16], rax
	jbe .L897c
	movsxd rdx, edx
	mov qword ptr [rcx - 24], rax
	imul rcx, rdx, 544
	lea rdx, [rip + block_205ff0]
	mov qword ptr [rcx + rdx + 536], rax
	mov al, 1
	jmp .L898a
.L8979:
	xor eax, eax
	ret
.L897c:
	mov rsi, rbx
	call fill_cached_picture_quad
	mov al, 2
	jmp .L898a
.L8988:
	xor eax, eax
.L898a:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_existing_cached_picture, . - draw_existing_cached_picture
.endif

// Averages the color of a region of a source picture and returns it.
.ifndef FROM_C_sample_cached_picture_color
	.section .text.sample_cached_picture_color,"ax",@progbits
	.globl sample_cached_picture_color
	.type sample_cached_picture_color,@function
sample_cached_picture_color:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov r15, rsi
	mov rsi, qword ptr [rdi]
	mov r10d, dword ptr [rdi + 8]
	cmp qword ptr [rip + overlay_long_206000], 0
	je .L89e3
	cmp qword ptr [rip + block_205ff0], rsi
	jne .L89e3
	cmp dword ptr [rip + overlay_data_205ff8], r10d
	jne .L89e3
	lea rax, [rip + block_205ff0]
	jmp .L8a14
.L89e3:
	xor eax, eax
	cmp qword ptr [rip + overlay_long_206220], 0
	je .L8d9d
	cmp qword ptr [rip + overlay_block_206210], rsi
	jne .L8d9d
	cmp dword ptr [rip + overlay_data_206218], r10d
	jne .L8d9d
	lea rax, [rip + overlay_block_206210]
.L8a14:
	mov qword ptr [rbp - 104], rax
	movups xmm0, xmmword ptr [rdi + 24]
	movss xmm1, dword ptr [rdi + 16]
	movss xmm2, dword ptr [rdi + 20]
	movlhps xmm1, xmm0
	shufps xmm1, xmm0, 226
	movaps xmm0, xmmword ptr [rip + overlay_block_16bd20]
	mulps xmm1, xmm0
	movaps xmm3, xmmword ptr [rip + overlay_block_16b560]
	addps xmm1, xmm3
	cvttps2dq xmm1, xmm1
	movd eax, xmm1
	pshufd xmm1, xmm1, 85
	movd esi, xmm1
	mov qword ptr [rbp - 112], rsi
	sub eax, esi
	mov dword ptr [rcx], eax
	movups xmm1, xmmword ptr [rdi + 28]
	movlhps xmm2, xmm1
	shufps xmm2, xmm1, 226
	mulps xmm2, xmm0
	addps xmm2, xmm3
	cvttps2dq xmm0, xmm2
	movd edi, xmm0
	pshufd xmm0, xmm0, 85
	movd ebx, xmm0
	mov esi, edi
	sub esi, ebx
	mov dword ptr [r8], esi
	mov r11d, dword ptr [rcx]
	xor eax, eax
	test r11d, r11d
	jle .L8d9d
	test esi, esi
	jle .L8d9d
	mov r10d, esi
	imul r10d, r11d
	cmp r10d, edx
	jg .L8d9d
	lea r10d, [rbx + 3]
	test ebx, ebx
	cmovns r10d, ebx
	sar r10d, 2
	lea eax, [rdi - 1]
	add edi, 2
	test eax, eax
	cmovns edi, eax
	sar edi, 2
	mov eax, 16777215
	cmp r10d, edi
	jle .L8ad9
.L8acf:
	mov dword ptr [r9], eax
	mov al, 1
	jmp .L8d9d
.L8ad9:
	lea edi, [rbx - 1]
	mov rax, qword ptr [rbp - 112]
	lea r14d, [rax + 3]
	test eax, eax
	cmovns r14d, eax
	sar r14d, 2
	dec eax
	xor edx, edx
	mov qword ptr [rbp - 120], rdx
	mov dword ptr [rbp - 60], 255
	mov dword ptr [rbp - 68], 255
	mov dword ptr [rbp - 72], 255
	mov dword ptr [rbp - 64], 0
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
	xor r12d, r12d
	xor r13d, r13d
	mov qword ptr [rbp - 144], r9
	mov qword ptr [rbp - 136], rbx
	mov qword ptr [rbp - 128], rdi
	mov dword ptr [rbp - 76], r14d
	mov qword ptr [rbp - 96], rax
	jmp .L8b92
.L8b49:
	mov esi, dword ptr [r8]
	mov r9, qword ptr [rbp - 144]
	mov rbx, qword ptr [rbp - 136]
	mov r10, qword ptr [rbp - 152]
	mov rdi, qword ptr [rbp - 128]
	mov r14d, dword ptr [rbp - 76]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L8b70:
	mov eax, edi
	add eax, esi
	lea edx, [rdi + rsi + 3]
	cmovns edx, eax
	lea eax, [r10 + 1]
	sar edx, 2
	cmp r10d, edx
	mov r10d, eax
	mov rax, qword ptr [rbp - 96]
	jge .L8daf
.L8b92:
	mov rdx, rax
	add eax, r11d
	lea edx, [rdx + r11 + 3]
	cmovns edx, eax
	sar edx, 2
	cmp r14d, edx
	jg .L8b70
	mov esi, r10d
	shl esi, 4
	mov eax, r10d
	and eax, 4
	shl eax, 6
	mov edx, r10d
	and edx, 8
	shl edx, 7
	and esi, 48
	or esi, eax
	or esi, edx
	mov dword ptr [rbp - 84], esi
	lea eax, [r10 + r10]
	and eax, 1048544
	mov dword ptr [rbp - 80], eax
	mov qword ptr [rbp - 152], r10
	lea eax, [4*r10]
	sub eax, ebx
	mov ebx, eax
	mov dword ptr [rbp - 52], eax
	jmp .L8c20
	.byte 0x66,0x90
.L8bf0:
	mov dword ptr [rbp - 44], r14d
	mov r11d, dword ptr [rcx]
	mov rdx, qword ptr [rbp - 96]
	mov eax, edx
	add eax, r11d
	lea edx, [rdx + r11 + 3]
	cmovns edx, eax
	mov rsi, qword ptr [rbp - 160]
	lea eax, [rsi + 1]
	sar edx, 2
	cmp esi, edx
	mov r14d, eax
	jge .L8b49
.L8c20:
	mov dword ptr [rbp - 88], r12d
	mov eax, r14d
	shl eax, 6
	mov esi, r14d
	and esi, 4
	shl esi, 7
	or esi, dword ptr [rbp - 84]
	mov edx, r14d
	and edx, 8
	shl edx, 8
	movzx eax, al
	or eax, esi
	or eax, edx
	mov edi, r14d
	shr edi, 4
	add edi, dword ptr [rbp - 80]
	shl edi, 12
	or edi, eax
	mov rax, qword ptr [rbp - 104]
	add rdi, qword ptr [rax + 16]
	lea rsi, [rbp - 224]
	mov rbx, r8
	mov r12d, r13d
	mov r13, r15
	mov r15, rcx
	call decode_bc_alpha_weighted_block
	mov rcx, r15
	mov r15, r13
	mov r13d, r12d
	mov r12d, dword ptr [rbp - 88]
	mov r8, rbx
	mov ebx, dword ptr [rbp - 52]
	mov qword ptr [rbp - 160], r14
	lea eax, [4*r14]
	sub eax, dword ptr [rbp - 112]
	xor r11d, r11d
	mov r14d, dword ptr [rbp - 44]
	jmp .L8ccd
.L8ca2:
	add r13d, edi
	imul esi, edi
	add dword ptr [rbp - 48], esi
	imul ebx, edi
	add r14d, ebx
	imul edx, edi
	add r12d, edx
	mov ebx, dword ptr [rbp - 52]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L8cc0:
	inc r11
	cmp r11, 16
	je .L8bf0
.L8ccd:
	mov esi, r11d
	and esi, 3
	add esi, eax
	js .L8cc0
	mov r10d, r11d
	shr r10d, 2
	add r10d, ebx
	js .L8cc0
	mov r9d, dword ptr [rcx]
	cmp esi, r9d
	jge .L8cc0
	cmp r10d, dword ptr [r8]
	jge .L8cc0
	mov edx, dword ptr [rbp + 4*r11 - 224]
	mov edi, edx
	shr edi, 24
	imul r9d, r10d
	add r9d, esi
	movsxd rsi, r9d
	mov byte ptr [r15 + rsi], dil
	cmp edx, 1073741824
	jb .L8cc0
	mov esi, edx
	shr esi, 16
	movzx esi, sil
	mov r10d, dword ptr [rbp - 72]
	cmp esi, r10d
	cmovb r10d, esi
	mov r9, qword ptr [rbp - 120]
	cmp esi, r9d
	cmova r9d, esi
	mov qword ptr [rbp - 120], r9
	mov dword ptr [rbp - 72], r10d
	sub r9d, r10d
	cmp r9d, 32
	ja .L8d9b
	movzx ebx, dh
	mov r10d, dword ptr [rbp - 68]
	cmp ebx, r10d
	cmovb r10d, ebx
	mov r9d, dword ptr [rbp - 64]
	cmp ebx, r9d
	cmova r9d, ebx
	mov dword ptr [rbp - 64], r9d
	mov dword ptr [rbp - 68], r10d
	sub r9d, r10d
	cmp r9d, 32
	ja .L8d9b
	movzx edx, dl
	mov r10d, dword ptr [rbp - 60]
	cmp edx, r10d
	cmovb r10d, edx
	mov r9d, dword ptr [rbp - 56]
	cmp edx, r9d
	cmova r9d, edx
	mov dword ptr [rbp - 56], r9d
	mov dword ptr [rbp - 60], r10d
	sub r9d, r10d
	cmp r9d, 32
	jbe .L8ca2
.L8d9b:
	xor eax, eax
.L8d9d:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L8daf:
	test r13d, r13d
	mov eax, 16777215
	je .L8acf
	mov edi, r13d
	shr edi
	mov eax, dword ptr [rbp - 48]
	add eax, edi
	xor edx, edx
	div r13d
	mov ecx, eax
	shl ecx, 16
	mov eax, dword ptr [rbp - 44]
	add eax, edi
	xor edx, edx
	div r13d
	mov esi, eax
	shl esi, 8
	or esi, ecx
	add r12d, edi
	mov eax, r12d
	xor edx, edx
	div r13d
	or eax, esi
	jmp .L8acf
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size sample_cached_picture_color, . - sample_cached_picture_color
.endif

// Copies the picture cache counters into the caller's record.
.ifndef FROM_C_get_picture_cache_stats
	.section .text.get_picture_cache_stats,"ax",@progbits
	.globl get_picture_cache_stats
	.type get_picture_cache_stats,@function
get_picture_cache_stats:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov ecx, dword ptr [rip + int_206470]
	mov dword ptr [rip + overlay_long_206468], ecx
	movups xmm0, xmmword ptr [rip + block_206458]
	movups xmmword ptr [rdi + 16], xmm0
	movups xmm0, xmmword ptr [rip + overlay_block_206448]
	movups xmmword ptr [rdi], xmm0
	mov rcx, qword ptr [rip + overlay_long_206468]
	mov qword ptr [rdi + 32], rcx
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_picture_cache_stats, . - get_picture_cache_stats
.endif

// Clears all globals of the picture cache.
.ifndef FROM_C_reset_overlay_picture_cache
	.section .text.reset_overlay_picture_cache,"ax",@progbits
	.globl reset_overlay_picture_cache
	.type reset_overlay_picture_cache,@function
reset_overlay_picture_cache:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + block_205ff0]
	mov edx, 1088
	xor esi, esi
	call memset
	lea rdi, [rip + data_206480]
	mov edx, 8192
	xor esi, esi
	call memset
	mov qword ptr [rip + long_205fe0], 0
	mov qword ptr [rip + overlay_long_208480], 0
	mov qword ptr [rip + overlay_long_205fe8], 0
	mov qword ptr [rip + long_206438], 0
	mov dword ptr [rip + overlay_int_206440], 0
	mov dword ptr [rip + int_208488], 0
	mov dword ptr [rip + int_206470], 0
	mov qword ptr [rip + long_206430], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rip + overlay_block_206448], xmm0
	movups xmmword ptr [rip + block_206458], xmm0
	mov qword ptr [rip + overlay_long_206468], 0
	pop rbp
	ret
	nop dword ptr [rax]
	.size reset_overlay_picture_cache, . - reset_overlay_picture_cache
.endif

// Hashes a picture key and returns its slot in a 4096-entry table.
.ifndef FROM_C_find_picture_cache_slot
	.section .text.find_picture_cache_slot,"ax",@progbits
	.globl find_picture_cache_slot
	.type find_picture_cache_slot,@function
find_picture_cache_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov rbx, rdi
	lea rdi, [rbp - 80]
	mov edx, 40
	mov rsi, rbx
	call memcpy_import
	mov eax, 2166136261
	xor eax, dword ptr [rbp - 80]
	imul eax, eax, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 76]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 72]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 68]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 64]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 60]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 56]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 52]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 48]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 44]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov r15d, eax
	shr r15d, 15
	xor r15d, eax
	and r15d, 4095
	lea r12, [rip + data_206480]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L8fc0:
	lea r14, [r12 + 2*r15]
	movsx rax, word ptr [r12 + 2*r15]
	test rax, rax
	je .L9002
	mov rcx, qword ptr [rip + long_205fe0]
	lea rax, [rax + 4*rax]
	shl rax, 4
	lea rdi, [rcx + rax]
	add rdi, -80
	mov edx, 40
	mov rsi, rbx
	call memcmp
	test eax, eax
	je .L9002
	inc r15d
	and r15d, 4095
	jmp .L8fc0
.L9002:
	mov rax, r14
	add rsp, 48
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
	int3
	int3
	.size find_picture_cache_slot, . - find_picture_cache_slot
.endif

// Clips a line given by screen coordinates and turns it into a drawable quad.
.ifndef FROM_C_draw_overlay_line
	.section .text.draw_overlay_line,"ax",@progbits
	.globl draw_overlay_line
	.type draw_overlay_line,@function
draw_overlay_line:
	ucomiss xmm0, dword ptr [rip + int_16c81c]
	jbe .L9920
	movss xmm6, dword ptr [rip + int_16c820]
	ucomiss xmm6, xmm0
	jbe .L9920
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .L9920
	ucomiss xmm6, xmm1
	jbe .L9920
	ucomiss xmm2, dword ptr [rip + int_16c81c]
	jbe .L9920
	ucomiss xmm6, xmm2
	jbe .L9920
	ucomiss xmm3, dword ptr [rip + int_16c81c]
	jbe .L9920
	ucomiss xmm6, xmm3
	jbe .L9920
	ucomiss xmm4, dword ptr [rip + int_16c81c]
	jbe .L9920
	ucomiss xmm6, xmm4
	jbe .L9920
	ucomiss xmm5, dword ptr [rip + int_16c81c]
	jbe .L9920
	ucomiss xmm6, xmm5
	jbe .L9920
	xorps xmm6, xmm6
	ucomiss xmm6, xmm2
	jae .L9920
	ucomiss xmm6, xmm3
	jae .L9920
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov ebx, esi
	mov r15d, edi
	movss dword ptr [rbp - 36], xmm5
	movss dword ptr [rbp - 28], xmm4
	mov r14d, edx
	movss dword ptr [rbp - 32], xmm2
	movss dword ptr [rbp - 48], xmm3
	movss dword ptr [rbp - 44], xmm1
	movss dword ptr [rbp - 40], xmm0
	call get_screen_size
	movss xmm6, dword ptr [rbp - 48]
	movss xmm5, dword ptr [rbp - 32]
	mov ecx, r14d
	mov rdx, rax
	mov esi, eax
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rsi
	shr rdx, 32
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rdx
	mulss xmm5, xmm1
	mulss xmm6, xmm0
	movss xmm2, dword ptr [rbp - 40]
	mulss xmm2, xmm1
	movss dword ptr [rbp - 92], xmm2
	movss xmm1, dword ptr [rbp - 44]
	mulss xmm1, xmm0
	movss dword ptr [rbp - 88], xmm1
	movaps xmm4, xmm5
	test cl, cl
	jne .L975d
	movaps xmm4, xmm6
.L975d:
	movss dword ptr [rbp - 84], xmm4
	movaps xmm1, xmm6
	movss xmm2, dword ptr [rbp - 28]
	movss xmm3, dword ptr [rbp - 36]
	jne .L9774
	movaps xmm1, xmm5
.L9774:
	movss dword ptr [rbp - 80], xmm1
	mulss xmm3, xmm0
	movss dword ptr [rbp - 72], xmm3
	mov esi, r15d
	mov dword ptr [rbp - 68], r15d
	mov dword ptr [rbp - 64], ebx
	mov byte ptr [rbp - 60], cl
	mov dword ptr [rbp - 56], eax
	mov dword ptr [rbp - 52], edx
	xorps xmm1, xmm1
	maxss xmm2, xmm1
	mulss xmm2, xmm0
	minss xmm5, xmm6
	mulss xmm5, dword ptr [rip + int_16c700]
	minss xmm2, xmm5
	movss dword ptr [rbp - 76], xmm2
	ucomiss xmm3, xmm1
	jbe .L97d1
	movss xmm0, dword ptr [rip + int_16c594]
	ucomiss xmm0, xmm3
	jbe .L97d1
	mov dword ptr [rbp - 72], 1065353216
	movaps xmm3, xmm0
.L97d1:
	movzx eax, r15b
	movzx ecx, bl
	sub eax, ecx
	mov ecx, eax
	neg ecx
	xor edx, edx
	test ecx, ecx
	cmovg edx, ecx
	test eax, eax
	cmovg edx, eax
	mov eax, r15d
	movzx eax, ah
	movzx ecx, bh
	sub eax, ecx
	mov ecx, eax
	neg ecx
	cmp edx, ecx
	cmovg ecx, edx
	cmp eax, edx
	cmovg ecx, eax
	mov eax, r15d
	shr eax, 16
	movzx eax, al
	mov edx, ebx
	shr edx, 16
	movzx edx, dl
	sub eax, edx
	mov edx, eax
	neg edx
	cmp ecx, edx
	cmovg edx, ecx
	cmp eax, ecx
	cmovg edx, eax
	mov ecx, r15d
	shr ecx, 24
	shr ebx, 24
	sub ecx, ebx
	mov eax, ecx
	neg eax
	cmp edx, eax
	cmovg eax, edx
	cmp ecx, edx
	cmovg eax, ecx
	lea ecx, [rax + 3]
	test ax, ax
	cmovns ecx, eax
	mov ebx, 1
	cmp eax, 4
	jl .L986f
	mov ebx, 24
	cmp eax, 99
	ja .L986f
	movsx eax, cx
	shr eax, 2
	cmp ax, 7
	mov ecx, 6
	cmovge ecx, eax
	movzx ebx, cx
.L986f:
	xorps xmm0, xmm0
	maxss xmm3, xmm0
	movaps xmm1, xmm2
	maxss xmm1, xmm3
	ucomiss xmm0, xmm1
	jae .L9901
	mov r14d, 1
	ucomiss xmm0, xmm2
	jae .L98b6
	mov r14d, 8
	movss xmm0, dword ptr [rip + int_16c5f8]
	ucomiss xmm0, xmm1
	jbe .L98b6
	movss xmm0, dword ptr [rip + int_16c594]
	addss xmm0, xmm1
	cvttss2si r14d, xmm0
	test r14d, r14d
	je .L9901
.L98b6:
	lea r15, [rbp - 92]
	xorps xmm0, xmm0
	mov rdi, r15
	movss dword ptr [rbp - 32], xmm1
	mov esi, r14d
	movss dword ptr [rbp - 28], xmm4
	call emit_clipped_line_quad
	movss xmm1, dword ptr [rbp - 28]
	movss xmm0, dword ptr [rbp - 32]
	subss xmm1, xmm0
	movss dword ptr [rbp - 36], xmm1
	mov rdi, r15
	mov esi, ebx
	call emit_clipped_line_quad
	mov rdi, r15
	movss xmm0, dword ptr [rbp - 36]
	movss xmm1, dword ptr [rbp - 28]
	mov esi, r14d
	jmp .L9911
.L9901:
	subss xmm4, xmm1
	lea rdi, [rbp - 92]
	movaps xmm0, xmm1
	movaps xmm1, xmm4
	mov esi, ebx
.L9911:
	call emit_clipped_line_quad
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
.L9920:
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_overlay_line, . - draw_overlay_line
.endif

// Computes the corners and texture coordinates of a clipped quad.
.ifndef FROM_C_emit_clipped_line_quad
	.section .text.emit_clipped_line_quad,"ax",@progbits
	.globl emit_clipped_line_quad
	.type emit_clipped_line_quad,@function
emit_clipped_line_quad:
	ucomiss xmm0, xmm1
	jae .L9d14
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov ebx, esi
	mov r14, rdi
	movss xmm3, dword ptr [rdi + 20]
	mov r15b, 1
	xorps xmm2, xmm2
	ucomiss xmm2, xmm3
	mov r12b, 1
	jae .L9976
	addss xmm3, xmm3
	ucomiss xmm3, dword ptr [r14 + 12]
	jae .L9976
	ucomiss xmm3, dword ptr [r14 + 8]
	setae r12b
.L9976:
	subss xmm1, xmm0
	cvtsi2ss xmm11, ebx
	shufps xmm1, xmm1, 0
	shufps xmm11, xmm11, 0
	shufps xmm0, xmm0, 0
	xor eax, eax
	movss xmm12, dword ptr [rip + int_16c700]
	movaps xmmword ptr [rbp - 96], xmm1
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 64], xmm11
	jmp .L99c3
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L99b0:
	mov eax, dword ptr [rbp - 44]
	or al, r12b
	xor r15d, r15d
	test al, 1
	mov al, 1
	jne .L9d06
.L99c3:
	mov dword ptr [rbp - 44], eax
	test ebx, ebx
	jle .L99b0
	xor r13d, r13d
	jmp .L9a12
.L99cf:
	addss xmm0, xmm4
	divss xmm0, xmm7
	addss xmm1, xmm6
	divss xmm1, xmm5
	subss xmm2, xmm4
	divss xmm2, xmm7
	subss xmm3, xmm6
	divss xmm3, xmm5
	xorps xmm4, xmm4
.L99f2:
	call queue_rectangle_draw
	movaps xmm1, xmmword ptr [rbp - 96]
	movaps xmm0, xmmword ptr [rbp - 80]
	movaps xmm11, xmmword ptr [rbp - 64]
	movss xmm12, dword ptr [rip + int_16c700]
.L9a0d:
	cmp ebx, r13d
	je .L99b0
.L9a12:
	movd xmm3, r13d
	inc r13d
	movd xmm2, r13d
	punpckldq xmm3, xmm2
	cvtdq2ps xmm4, xmm3
	mulps xmm4, xmm1
	divps xmm4, xmm11
	addps xmm4, xmm0
	movaps xmm2, xmm4
	shufps xmm2, xmm4, 85
	movaps xmm3, xmm4
	addss xmm3, xmm2
	mulss xmm3, xmm12
	movss xmm5, dword ptr [r14 + 8]
	movss xmm9, dword ptr [r14 + 16]
	movaps xmm6, xmm5
	subss xmm6, xmm3
	movaps xmm10, xmm3
	minss xmm10, xmm6
	xorps xmm6, xmm6
	ucomiss xmm10, xmm9
	jae .L9a98
	movaps xmm6, xmm9
	subss xmm6, xmm10
	mulss xmm6, xmm6
	movaps xmm7, xmm9
	mulss xmm7, xmm9
	subss xmm7, xmm6
	xorps xmm6, xmm6
	maxss xmm6, xmm7
	xorps xmm7, xmm7
	sqrtss xmm7, xmm6
	movaps xmm6, xmm9
	subss xmm6, xmm7
.L9a98:
	mov ecx, dword ptr [r14 + 24]
	mov eax, dword ptr [r14 + 28]
	divss xmm3, xmm5
	movzx edx, cl
	xorps xmm5, xmm5
	cvtsi2ss xmm5, edx
	movzx edx, al
	xorps xmm7, xmm7
	cvtsi2ss xmm7, edx
	subss xmm7, xmm5
	mulss xmm7, xmm3
	addss xmm7, xmm5
	addss xmm7, xmm12
	movzx edx, ch
	xorps xmm5, xmm5
	cvtsi2ss xmm5, edx
	movzx edx, ah
	xorps xmm8, xmm8
	cvtsi2ss xmm8, edx
	cvttss2si rdx, xmm7
	subss xmm8, xmm5
	mulss xmm8, xmm3
	addss xmm8, xmm5
	addss xmm8, xmm12
	mov esi, ecx
	shr esi, 16
	movzx esi, sil
	xorps xmm5, xmm5
	cvtsi2ss xmm5, esi
	cvttss2si rdi, xmm8
	mov esi, eax
	shr esi, 16
	movzx esi, sil
	xorps xmm7, xmm7
	cvtsi2ss xmm7, esi
	shl edi, 8
	subss xmm7, xmm5
	mulss xmm7, xmm3
	addss xmm7, xmm5
	addss xmm7, xmm12
	cvttss2si rsi, xmm7
	shr ecx, 24
	xorps xmm5, xmm5
	cvtsi2ss xmm5, ecx
	shr eax, 24
	xorps xmm7, xmm7
	cvtsi2ss xmm7, eax
	shl esi, 16
	or esi, edi
	subss xmm7, xmm5
	mulss xmm7, xmm3
	addss xmm7, xmm5
	addss xmm7, xmm12
	cvttss2si rdi, xmm7
	shl edi, 24
	or edi, edx
	or edi, esi
	test r12b, r12b
	jne .L9b7d
	movss xmm3, dword ptr [r14 + 20]
	ucomiss xmm3, xmm10
	jbe .L9ba0
.L9b7d:
	test r15b, 1
	je .L9a0d
	ucomiss xmm4, xmm2
	jae .L9a0d
	movss xmm3, dword ptr [r14 + 12]
	subss xmm3, xmm6
	jmp .L9bfb
	.byte 0x0f,0x1f,0x40,0x00
.L9ba0:
	subss xmm9, xmm3
	xorps xmm7, xmm7
	xorps xmm5, xmm5
	maxss xmm5, xmm9
	subss xmm10, xmm3
	ucomiss xmm10, xmm5
	jae .L9be8
	movaps xmm7, xmm5
	subss xmm7, xmm10
	mulss xmm7, xmm7
	movaps xmm8, xmm5
	mulss xmm8, xmm5
	subss xmm8, xmm7
	xorps xmm7, xmm7
	maxss xmm7, xmm8
	sqrtss xmm7, xmm7
	subss xmm5, xmm7
	movaps xmm7, xmm5
.L9be8:
	addss xmm3, xmm7
	test r15b, 1
	je .L9c63
	ucomiss xmm4, xmm2
	jae .L9a0d
.L9bfb:
	ucomiss xmm6, xmm3
	jae .L9a0d
	mov eax, dword ptr [r14 + 36]
	xorps xmm7, xmm7
	cvtsi2ss xmm7, rax
	mov eax, dword ptr [r14 + 40]
	xorps xmm5, xmm5
	cvtsi2ss xmm5, rax
	cmp byte ptr [r14 + 32], 0
	movss xmm0, dword ptr [r14]
	movss xmm1, dword ptr [r14 + 4]
	jne .L99cf
	addss xmm0, xmm6
	divss xmm0, xmm7
	addss xmm1, xmm4
	divss xmm1, xmm5
	subss xmm3, xmm6
	divss xmm3, xmm7
	subss xmm2, xmm4
	divss xmm2, xmm5
	xorps xmm4, xmm4
	movaps xmm5, xmm2
	movaps xmm2, xmm3
	movaps xmm3, xmm5
	jmp .L99f2
.L9c63:
	ucomiss xmm4, xmm2
	jae .L9a0d
	movss xmm5, dword ptr [r14 + 12]
	movaps xmm7, xmm5
	subss xmm7, xmm3
	subss xmm5, xmm6
	ucomiss xmm7, xmm5
	jae .L9a0d
	mov eax, dword ptr [r14 + 36]
	cvtsi2ss xmm6, rax
	mov eax, dword ptr [r14 + 40]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, rax
	cmp byte ptr [r14 + 32], 0
	movss xmm0, dword ptr [r14]
	movss xmm1, dword ptr [r14 + 4]
	je .L9cd8
	addss xmm0, xmm4
	divss xmm0, xmm6
	addss xmm1, xmm7
	divss xmm1, xmm3
	subss xmm2, xmm4
	divss xmm2, xmm6
	subss xmm5, xmm7
	divss xmm5, xmm3
	xorps xmm4, xmm4
	movaps xmm3, xmm5
	jmp .L99f2
.L9cd8:
	addss xmm0, xmm7
	divss xmm0, xmm6
	addss xmm1, xmm4
	divss xmm1, xmm3
	subss xmm5, xmm7
	divss xmm5, xmm6
	subss xmm2, xmm4
	divss xmm2, xmm3
	xorps xmm4, xmm4
	movaps xmm3, xmm2
	movaps xmm2, xmm5
	jmp .L99f2
.L9d06:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L9d14:
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size emit_clipped_line_quad, . - emit_clipped_line_quad
.endif

// Stores a new text style record after range checks and returns its index.
.ifndef FROM_C_add_overlay_text_style
	.section .text.add_overlay_text_style,"ax",@progbits
	.globl add_overlay_text_style
	.type add_overlay_text_style,@function
add_overlay_text_style:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov ebx, 4294967295
	test rdi, rdi
	je .L9d57
	mov r14, rdi
	lea rdi, [rbp - 44]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	cmp eax, 8
	jae .L9d68
.L9d57:
	mov eax, ebx
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9d68:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	cmp eax, 64
	mov edx, 64
	cmovb edx, eax
	lea rdi, [rbp - 112]
	mov rsi, r14
	call memcpy_import
	mov dword ptr [rbp - 112], 64
	movss xmm1, dword ptr [rbp - 104]
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	mov ebx, 4294967295
	jbe .L9d57
	movss xmm0, dword ptr [rip + int_16c820]
	ucomiss xmm0, xmm1
	jbe .L9d57
	movss xmm1, dword ptr [rbp - 92]
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .L9d57
	ucomiss xmm0, xmm1
	jbe .L9d57
	movss xmm1, dword ptr [rbp - 84]
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .L9d57
	ucomiss xmm0, xmm1
	jbe .L9d57
	movss xmm1, dword ptr [rbp - 80]
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .L9d57
	ucomiss xmm0, xmm1
	jbe .L9d57
	movss xmm1, dword ptr [rbp - 76]
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .L9d57
	ucomiss xmm0, xmm1
	jbe .L9d57
	movss xmm1, dword ptr [rbp - 68]
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .L9d57
	ucomiss xmm0, xmm1
	jbe .L9d57
	movss xmm1, dword ptr [rbp - 52]
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .L9d57
	ucomiss xmm0, xmm1
	jbe .L9d57
	mov eax, dword ptr [rip + overlay_int_208510]
	lea r14, [rip + overlay_data_208520]
	test eax, eax
	jle .L9ea0
	xor r13d, r13d
	lea r15, [rbp - 112]
	mov r12, r14
.L9e6e:
	mov edx, 64
	mov rdi, r12
	mov rsi, r15
	call memcmp
	test eax, eax
	je .L9ece
	inc r13
	movsxd rax, dword ptr [rip + overlay_int_208510]
	add r12, 64
	cmp r13, rax
	jl .L9e6e
	cmp eax, 256
	je .L9d57
.L9ea0:
	cdqe
	shl rax, 6
	add r14, rax
	lea rsi, [rbp - 112]
	mov edx, 64
	mov rdi, r14
	call memcpy_import
	mov ebx, dword ptr [rip + overlay_int_208510]
	lea eax, [rbx + 1]
	mov dword ptr [rip + overlay_int_208510], eax
	jmp .L9d57
.L9ece:
	mov ebx, r13d
	jmp .L9d57
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size add_overlay_text_style, . - add_overlay_text_style
.endif

// Draws a text with a stored style, optionally replacing its color.
.ifndef FROM_C_draw_text_with_style
	.section .text.draw_text_with_style,"ax",@progbits
	.globl draw_text_with_style
	.type draw_text_with_style,@function
draw_text_with_style:
	test esi, esi
	js .L9f3c
	cmp dword ptr [rip + overlay_int_208510], esi
	jle .L9f3c
	push rbp
	mov rbp, rsp
	sub rsp, 64
	mov eax, esi
	shl rax, 6
	lea rcx, [rip + overlay_data_208520]
	movups xmm4, xmmword ptr [rax + rcx]
	movups xmm5, xmmword ptr [rax + rcx + 16]
	movups xmm6, xmmword ptr [rax + rcx + 32]
	movups xmm7, xmmword ptr [rax + rcx + 48]
	movaps xmmword ptr [rbp - 16], xmm7
	movaps xmmword ptr [rbp - 32], xmm6
	movaps xmmword ptr [rbp - 48], xmm5
	movaps xmmword ptr [rbp - 64], xmm4
	test edx, edx
	je .L9f2e
	add edx, 63
	mov dword ptr [rbp - 60], edx
.L9f2e:
	lea rsi, [rbp - 64]
	call draw_overlay_text
	add rsp, 64
	pop rbp
.L9f3c:
	ret
	nop dword ptr [rax]
	.size draw_text_with_style, . - draw_text_with_style
.endif

// Lays out and draws a text line by line with shadow and outline.
.ifndef FROM_C_draw_overlay_text
	.section .text.draw_overlay_text,"ax",@progbits
	.globl draw_overlay_text
	.type draw_overlay_text,@function
draw_overlay_text:
	test rdi, rdi
	je .La8a0
	cmp byte ptr [rdi], 0
	je .La8a0
	ucomiss xmm0, dword ptr [rip + int_16c81c]
	jbe .La8a0
	movss xmm4, dword ptr [rip + int_16c820]
	ucomiss xmm4, xmm0
	jbe .La8a0
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .La8a0
	ucomiss xmm4, xmm1
	jbe .La8a0
	ucomiss xmm2, dword ptr [rip + int_16c81c]
	jbe .La8a0
	ucomiss xmm4, xmm2
	jbe .La8a0
	ucomiss xmm3, dword ptr [rip + int_16c81c]
	jbe .La8a0
	ucomiss xmm4, xmm3
	jbe .La8a0
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1192
	mov rbx, rsi
	movss dword ptr [rbp - 96], xmm3
	movss dword ptr [rbp - 68], xmm0
	movss dword ptr [rbp - 104], xmm1
	movss dword ptr [rbp - 64], xmm2
	mov r15, rdi
	call get_screen_size
	mov rcx, rax
	shr rcx, 32
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rcx
	mov eax, eax
	movss xmm2, dword ptr [rip + int_16c680]
	divss xmm2, xmm0
	mov qword ptr [rbp - 136], rbx
	movss xmm1, dword ptr [rbx + 8]
	movss dword ptr [rbp - 60], xmm1
	movss dword ptr [rbp - 48], xmm2
	maxss xmm1, xmm2
	movss dword ptr [rbp - 44], xmm1
	movss dword ptr [rbp - 128], xmm1
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	divss xmm1, xmm0
	movss dword ptr [rbp - 100], xmm1
	movss dword ptr [rbp - 124], xmm1
	mov r12d, dword ptr [rbx + 4]
	xor r14d, r14d
	cmp r12d, 64
	jl .La05e
	add r12d, -63
	mov edi, r12d
	call is_registered_font_id
	xor r14d, r14d
	test al, al
	cmovne r14d, r12d
.La05e:
	mov dword ptr [rbp - 120], r14d
	cmp dword ptr [rbx + 56], 0
	movss xmm1, dword ptr [rbp - 64]
	movaps xmm2, xmm1
	mov rdi, r15
	jne .La076
	xorps xmm2, xmm2
.La076:
	xorps xmm0, xmm0
	cmpltss xmm0, xmm1
	andps xmm0, xmm2
	lea rsi, [rbp - 136]
	movaps xmmword ptr [rbp - 176], xmm0
	call wrap_text_line
	mov r12d, eax
	movss xmm0, dword ptr [rbp - 64]
	ucomiss xmm0, dword ptr [rip + int_16c598]
	jbe .La175
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rbp - 96]
	ucomiss xmm1, xmm0
	jbe .La175
	cmp dword ptr [rbx + 56], 2
	movss xmm0, dword ptr [rbp - 44]
	jne .La17c
	movss xmm1, dword ptr [rbp - 60]
	ucomiss xmm1, dword ptr [rbp - 48]
	jbe .La17c
	lea r13, [rbp - 136]
.La0df:
	movss dword ptr [rbp - 44], xmm0
	mov edi, r14d
	call get_overlay_line_height
	movss xmm1, dword ptr [rbx + 60]
	xorps xmm2, xmm2
	cmpltss xmm2, xmm1
	andps xmm1, xmm2
	movss xmm3, dword ptr [rip + int_16c594]
	andnps xmm2, xmm3
	orps xmm2, xmm1
	xorps xmm1, xmm1
	cvtsi2ss xmm1, r12d
	mulss xmm2, xmm0
	mulss xmm1, xmm2
	ucomiss xmm1, dword ptr [rbp - 96]
	jbe .La175
	movss xmm0, dword ptr [rbp - 44]
	mulss xmm0, dword ptr [rip + overlay_int_16c944]
	movss dword ptr [rbp - 44], xmm0
	maxss xmm0, dword ptr [rbp - 48]
	movss dword ptr [rbp - 52], xmm0
	movss dword ptr [rbp - 128], xmm0
	mov rdi, r15
	mov rsi, r13
	movaps xmm0, xmmword ptr [rbp - 176]
	call wrap_text_line
	mov r12d, eax
	cmp dword ptr [rbx + 56], 2
	jne .La181
	movss xmm0, dword ptr [rbp - 44]
	ucomiss xmm0, dword ptr [rbp - 48]
	movss xmm1, dword ptr [rbp - 52]
	movaps xmm0, xmm1
	ja .La0df
	jmp .La186
.La175:
	movss xmm1, dword ptr [rbp - 44]
	jmp .La186
.La17c:
	movaps xmm1, xmm0
	jmp .La186
.La181:
	movss xmm1, dword ptr [rbp - 52]
.La186:
	movss dword ptr [rbp - 52], xmm1
	movaps xmm0, xmm1
	mov edi, r14d
	call get_overlay_line_height
	test r12d, r12d
	jle .La88f
	movss xmm1, dword ptr [rbx + 60]
	xorps xmm3, xmm3
	xorps xmm2, xmm2
	cmpltss xmm2, xmm1
	andps xmm1, xmm2
	movss xmm4, dword ptr [rip + int_16c594]
	andnps xmm2, xmm4
	orps xmm2, xmm1
	xorps xmm1, xmm1
	cvtsi2ss xmm1, r12d
	mulss xmm0, xmm2
	mulss xmm1, xmm0
	movss dword ptr [rbp - 152], xmm1
	movss xmm0, dword ptr [rbp - 64]
	maxss xmm0, xmm3
	movss dword ptr [rbp - 64], xmm0
	movss xmm0, dword ptr [rip + int_16c594]
	divss xmm0, dword ptr [rbp - 100]
	movss dword ptr [rbp - 60], xmm0
	mov esi, r12d
	xor r15d, r15d
	lea r12, [rbp - 136]
	mov dword ptr [rbp - 56], r14d
	mov qword ptr [rbp - 200], rsi
	jmp .La24c
.La212:
	mov edx, eax
	mov r14d, dword ptr [rbp - 56]
	lea r12, [rbp - 136]
	movss xmm1, dword ptr [rbp - 48]
.La224:
	mov rdi, r12
	mov rsi, r13
	movaps xmm0, xmm1
	movaps xmm1, xmm3
	call draw_text_run
.La235:
	mov r15, qword ptr [rbp - 112]
	inc r15
	mov rsi, qword ptr [rbp - 200]
	cmp r15, rsi
	je .La88f
.La24c:
	mov eax, dword ptr [rbx + 52]
	dec eax
	movss xmm1, dword ptr [rbp - 68]
	cmp eax, 1
	mov qword ptr [rbp - 112], r15
	ja .La35c
	mov rax, r15
	shl rax, 4
	lea rcx, [rip + data_20c520]
	mov r13, qword ptr [rax + rcx]
	mov r12d, r14d
	mov r14, qword ptr [rax + rcx + 8]
	cmp r14, 1024
	mov r15d, 1024
	cmovb r15, r14
	lea rdi, [rbp - 1232]
	mov rsi, r13
	mov rdx, r15
	call memcpy_import
	mov byte ptr [rbp + r15 - 1232], 0
	lea rdi, [rbp - 1232]
	movss xmm0, dword ptr [rbp - 52]
	mov esi, r12d
	call measure_overlay_text
	test r14, r14
	je .La319
	movss xmm1, dword ptr [rbx + 44]
	xorps xmm2, xmm2
	ucomiss xmm1, xmm2
	jne .La2d1
	jnp .La319
.La2d1:
	mulss xmm1, dword ptr [rbp - 52]
	divss xmm1, dword ptr [rbp - 100]
	cmp r14, 1
	lea r12, [rbp - 136]
	jne .La83f
	xor eax, eax
	mov r14d, dword ptr [rbp - 56]
.La2f2:
	test r15b, 1
	movss xmm3, dword ptr [rbp - 68]
	mov r15, qword ptr [rbp - 112]
	je .La32d
	movzx eax, byte ptr [r13 + rax]
	and al, -64
	xorps xmm2, xmm2
	cmp al, -128
	je .La313
	movaps xmm2, xmm1
.La313:
	addss xmm0, xmm2
	jmp .La32d
.La319:
	movss xmm3, dword ptr [rbp - 68]
	mov r14d, dword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 112]
	lea r12, [rbp - 136]
.La32d:
	mov eax, dword ptr [rbx + 52]
	lea ecx, [rax - 1]
	movaps xmm1, xmm3
	cmp ecx, 1
	ja .La35c
	xor ecx, ecx
	cmp eax, 1
	sete cl
	movss xmm1, dword ptr [rbp - 64]
	subss xmm1, xmm0
	lea rax, [rip + overlay_data_16d078]
	mulss xmm1, dword ptr [rax + 4*rcx]
	addss xmm1, xmm3
.La35c:
	movss dword ptr [rbp - 48], xmm1
	mov r13, r15
	shl r13, 4
	lea rax, [rip + data_20c520]
	add r13, rax
	movss xmm0, dword ptr [rbp - 52]
	mov edi, r14d
	call get_overlay_line_height
	movss xmm1, dword ptr [rbx + 60]
	xorps xmm2, xmm2
	cmpltss xmm2, xmm1
	andps xmm1, xmm2
	movss xmm3, dword ptr [rip + int_16c594]
	andnps xmm2, xmm3
	orps xmm2, xmm1
	mulss xmm2, xmm0
	xorps xmm3, xmm3
	cvtsi2ss xmm3, r15d
	mulss xmm3, xmm2
	addss xmm3, dword ptr [rbp - 104]
	mov eax, dword ptr [rbx + 40]
	test al, al
	xorps xmm1, xmm1
	movss dword ptr [rbp - 44], xmm3
	je .La5a7
	movss xmm4, dword ptr [rbx + 28]
	movss xmm2, dword ptr [rbp - 60]
	mulss xmm4, xmm2
	addss xmm4, dword ptr [rbp - 48]
	movss xmm5, dword ptr [rbx + 32]
	addss xmm5, xmm3
	movss xmm0, dword ptr [rbx + 36]
	movaps xmm3, xmm0
	mulss xmm3, dword ptr [rip + int_16c700]
	addss xmm3, dword ptr [rbx + 20]
	ucomiss xmm3, xmm1
	jbe .La579
	movaps xmm7, xmm3
	mulss xmm7, dword ptr [rip + overlay_int_16c9bc]
	movaps xmm6, xmm7
	mulss xmm6, xmm2
	addss xmm6, xmm4
	movss dword ptr [rbp - 148], xmm6
	addss xmm7, xmm5
	movss dword ptr [rbp - 140], xmm7
	ucomiss xmm0, xmm1
	seta cl
	mov esi, eax
	and esi, 4294967040
	add cl, cl
	or cl, 1
	movzx eax, al
	div cl
	movzx edx, al
	or edx, esi
	mov rdi, r12
	mov rsi, r13
	movaps xmm0, xmm6
	movaps xmm1, xmm7
	movss dword ptr [rbp - 176], xmm4
	movss dword ptr [rbp - 192], xmm5
	movss dword ptr [rbp - 96], xmm3
	call draw_text_run
	movss xmm0, dword ptr [rbp - 96]
	mulss xmm0, dword ptr [rip + overlay_int_16c7e8]
	movss dword ptr [rbp - 96], xmm0
	movaps xmm1, xmm0
	mulss xmm1, dword ptr [rbp - 60]
	addss xmm1, dword ptr [rbp - 176]
	movss dword ptr [rbp - 144], xmm1
	mov ecx, dword ptr [rbx + 40]
	movss xmm0, dword ptr [rbx + 36]
	ucomiss xmm0, dword ptr [rip + int_16c598]
	seta dl
	movzx eax, cl
	and ecx, 4294967040
	add dl, dl
	or dl, 1
	div dl
	movzx edx, al
	or edx, ecx
	mov rdi, r12
	mov rsi, r13
	movaps xmm0, xmm1
	movss xmm1, dword ptr [rbp - 140]
	call draw_text_run
	movss xmm1, dword ptr [rbp - 96]
	addss xmm1, dword ptr [rbp - 192]
	movss dword ptr [rbp - 96], xmm1
	mov ecx, dword ptr [rbx + 40]
	movss xmm0, dword ptr [rbx + 36]
	ucomiss xmm0, dword ptr [rip + int_16c598]
	seta dl
	movzx eax, cl
	and ecx, 4294967040
	add dl, dl
	or dl, 1
	div dl
	movzx edx, al
	or edx, ecx
	mov rdi, r12
	mov rsi, r13
	movss xmm0, dword ptr [rbp - 148]
	call draw_text_run
	mov ecx, dword ptr [rbx + 40]
	movss xmm0, dword ptr [rbx + 36]
	ucomiss xmm0, dword ptr [rip + int_16c598]
	seta dl
	movzx eax, cl
	and ecx, 4294967040
	add dl, dl
	or dl, 1
	div dl
	movzx edx, al
	or edx, ecx
	mov rdi, r12
	mov rsi, r13
	movss xmm0, dword ptr [rbp - 144]
	movss xmm1, dword ptr [rbp - 96]
	call draw_text_run
	movss xmm5, dword ptr [rbp - 192]
	movss xmm4, dword ptr [rbp - 176]
	xorps xmm1, xmm1
	mov eax, dword ptr [rbx + 40]
	movss xmm0, dword ptr [rbx + 36]
.La579:
	ucomiss xmm0, xmm1
	seta cl
	mov esi, eax
	shr al, cl
	and esi, 4294967040
	movzx edx, al
	or edx, esi
	mov rdi, r12
	mov rsi, r13
	movaps xmm0, xmm4
	movaps xmm1, xmm5
	call draw_text_run
	xorps xmm1, xmm1
	movss xmm3, dword ptr [rbp - 44]
.La5a7:
	movss xmm2, dword ptr [rbx + 20]
	ucomiss xmm2, xmm1
	jbe .La65e
	cmp byte ptr [rbx + 24], 0
	je .La65e
	movss dword ptr [rbp - 96], xmm2
	call get_screen_size
	lea rcx, [rip + overlay_data_16d3a0]
	movss xmm4, dword ptr [rbp - 48]
	movss xmm2, dword ptr [rbp - 60]
	movss xmm3, dword ptr [rbp - 44]
	shr rax, 32
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rax
	movss xmm1, dword ptr [rbp - 96]
	mulss xmm1, xmm0
	xor eax, eax
	ucomiss xmm1, dword ptr [rip + int_16c648]
	seta al
	lea r15, [4*rax + 4]
	xor r14d, r14d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.La610:
	movss xmm1, dword ptr [rbx + 20]
	movss xmm0, dword ptr [rcx + 8*r14]
	mulss xmm0, xmm1
	mulss xmm0, xmm2
	addss xmm0, xmm4
	mulss xmm1, dword ptr [rcx + 8*r14 + 4]
	addss xmm1, xmm3
	mov edx, dword ptr [rbx + 24]
	mov rdi, r12
	mov rsi, r13
	call draw_text_run
	lea rcx, [rip + overlay_data_16d3a0]
	movss xmm4, dword ptr [rbp - 48]
	movss xmm2, dword ptr [rbp - 60]
	movss xmm3, dword ptr [rbp - 44]
	inc r14
	cmp r15, r14
	jne .La610
.La65e:
	mov eax, dword ptr [rbx + 12]
	mov edx, dword ptr [rbx + 16]
	test edx, edx
	je .La212
	cmp edx, eax
	mov r14d, dword ptr [rbp - 56]
	lea r12, [rbp - 136]
	movss xmm1, dword ptr [rbp - 48]
	je .La224
	movss xmm0, dword ptr [rbp - 52]
	mov edi, r14d
	call get_overlay_line_height
	movss xmm1, dword ptr [rbx + 60]
	xorps xmm3, xmm3
	cmpltss xmm3, xmm1
	andps xmm1, xmm3
	movss xmm2, dword ptr [rip + int_16c594]
	andnps xmm3, xmm2
	orps xmm3, xmm1
	mulss xmm3, xmm0
	movaps xmmword ptr [rbp - 192], xmm3
	movss xmm1, dword ptr [rip + int_16c6b0]
	mulss xmm3, xmm1
	movaps xmmword ptr [rbp - 96], xmm3
	xor r15d, r15d
	nop dword ptr [rax]
.La6d0:
	xorps xmm2, xmm2
	cvtsi2ss xmm2, r15d
	mulss xmm2, dword ptr [rbp - 192]
	mulss xmm2, xmm1
	addss xmm2, dword ptr [rbp - 44]
	movss dword ptr [rbp - 176], xmm2
	movss xmm0, dword ptr [rip + int_16c684]
	movaps xmm1, xmm2
	movss xmm2, dword ptr [rip + int_16c910]
	movaps xmm3, xmmword ptr [rbp - 96]
	call push_rotated_clip_shape
	mov ecx, dword ptr [rbx + 12]
	mov eax, dword ptr [rbx + 16]
	movaps xmm0, xmmword ptr [rbp - 96]
	movss xmm4, dword ptr [rip + int_16c700]
	mulss xmm0, xmm4
	addss xmm0, dword ptr [rbp - 176]
	subss xmm0, dword ptr [rbp - 104]
	divss xmm0, dword ptr [rbp - 152]
	xorps xmm1, xmm1
	maxss xmm1, xmm0
	movzx edx, cl
	xorps xmm2, xmm2
	cvtsi2ss xmm2, edx
	movzx edx, al
	xorps xmm3, xmm3
	cvtsi2ss xmm3, edx
	movss xmm0, dword ptr [rip + int_16c594]
	minss xmm0, xmm1
	subss xmm3, xmm2
	mulss xmm3, xmm0
	addss xmm3, xmm2
	addss xmm3, xmm4
	cvttss2si rsi, xmm3
	movzx edx, ch
	xorps xmm1, xmm1
	cvtsi2ss xmm1, edx
	movzx edx, ah
	xorps xmm2, xmm2
	cvtsi2ss xmm2, edx
	subss xmm2, xmm1
	mulss xmm2, xmm0
	mov edx, ecx
	shr edx, 16
	movzx edx, dl
	xorps xmm3, xmm3
	cvtsi2ss xmm3, edx
	addss xmm2, xmm1
	addss xmm2, xmm4
	mov edx, eax
	shr edx, 16
	movzx edx, dl
	xorps xmm1, xmm1
	cvtsi2ss xmm1, edx
	cvttss2si rdi, xmm2
	subss xmm1, xmm3
	mulss xmm1, xmm0
	addss xmm1, xmm3
	addss xmm1, xmm4
	cvttss2si r8, xmm1
	shr ecx, 24
	xorps xmm1, xmm1
	cvtsi2ss xmm1, ecx
	shr eax, 24
	xorps xmm2, xmm2
	cvtsi2ss xmm2, eax
	shl edi, 8
	shl r8d, 16
	subss xmm2, xmm1
	mulss xmm2, xmm0
	addss xmm2, xmm1
	addss xmm2, xmm4
	cvttss2si rdx, xmm2
	or r8d, edi
	shl edx, 24
	or edx, esi
	or edx, r8d
	mov rdi, r12
	mov rsi, r13
	movss xmm0, dword ptr [rbp - 48]
	movss xmm1, dword ptr [rbp - 44]
	call draw_text_run
	call pop_rotated_clip_shape
	movss xmm1, dword ptr [rip + int_16c6b0]
	inc r15d
	cmp r15d, 4
	jne .La6d0
	jmp .La235
.La83f:
	mov ecx, r15d
	and ecx, 2046
	xor eax, eax
	mov r14d, dword ptr [rbp - 56]
	jmp .La865
.La850:
	addss xmm0, xmm3
	addss xmm0, xmm2
	add rax, 2
	cmp rcx, rax
	je .La2f2
.La865:
	movzx edx, byte ptr [r13 + rax]
	and dl, -64
	xorps xmm2, xmm2
	xorps xmm3, xmm3
	cmp dl, -128
	je .La87c
	movaps xmm3, xmm1
.La87c:
	movzx edx, byte ptr [r13 + rax + 1]
	and dl, -64
	cmp dl, -128
	je .La850
	movaps xmm2, xmm1
	jmp .La850
.La88f:
	add rsp, 1192
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.La8a0:
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_overlay_text, . - draw_overlay_text
.endif

// Sets the number of stored text styles to zero.
.ifndef FROM_C_reset_overlay_text_styles
	.section .text.reset_overlay_text_styles,"ax",@progbits
	.globl reset_overlay_text_styles
	.type reset_overlay_text_styles,@function
reset_overlay_text_styles:
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + overlay_int_208510], 0
	pop rbp
	ret
	.size reset_overlay_text_styles, . - reset_overlay_text_styles
.endif

// Draws one run of at most 1023 characters and returns the new position.
.ifndef FROM_C_draw_text_run
	.section .text.draw_text_run,"ax",@progbits
	.globl draw_text_run
	.type draw_text_run,@function
draw_text_run:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1064
	mov ebx, edx
	movss dword ptr [rbp - 48], xmm1
	movss dword ptr [rbp - 44], xmm0
	mov r14, rdi
	mov rax, qword ptr [rsi]
	mov r12, qword ptr [rsi + 8]
	cmp r12, 1024
	mov r15d, 1024
	cmovb r15, r12
	lea rdi, [rbp - 1104]
	mov rsi, rax
	mov rdx, r15
	call memcpy_import
	mov byte ptr [rbp + r15 - 1104], 0
	mov rax, qword ptr [r14]
	movss xmm0, dword ptr [rax + 44]
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jne .Lad5e
	jp .Lad5e
	movss xmm2, dword ptr [r14 + 8]
	mov ecx, dword ptr [r14 + 16]
	lea rdi, [rbp - 1104]
	movss xmm0, dword ptr [rbp - 44]
	movss xmm1, dword ptr [rbp - 48]
	mov esi, ebx
	xor edx, edx
	call queue_text_draw
.Lad4c:
	add rsp, 1064
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lad5e:
	test r12, r12
	movss xmm0, dword ptr [rbp - 44]
	je .Lad4c
	movss xmm1, dword ptr [rip + int_16c594]
	ucomiss xmm1, xmm0
	jbe .Lad4c
	xor eax, eax
	lea r12, [rbp - 64]
	xor r13d, r13d
	.byte 0x66,0x90
.Lad80:
	movss dword ptr [rbp - 44], xmm0
	lea rcx, [rax + 1]
	cmp r15, rcx
	cmova rcx, r15
	lea rdx, [rcx - 1]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lada0:
	cmp rdx, r13
	je .Ladc0
	movzx esi, byte ptr [rbp + r13 - 1103]
	inc r13
	and sil, -64
	cmp sil, -128
	je .Lada0
	jmp .Ladc3
	nop dword ptr [rax]
.Ladc0:
	mov r13, rcx
.Ladc3:
	mov qword ptr [rbp - 64], 0
	lea rsi, [rax + rbp]
	add rsi, -1104
	mov rdx, r13
	sub rdx, rax
	cmp rdx, 7
	mov eax, 7
	cmovae rdx, rax
	mov rdi, r12
	call memcpy_import
	movss xmm0, dword ptr [r14 + 8]
	mov esi, dword ptr [r14 + 16]
	mov rdi, r12
	call measure_overlay_text
	movaps xmm2, xmm0
	movss xmm0, dword ptr [rbp - 44]
	movaps xmm1, xmm0
	addss xmm1, xmm2
	ucomiss xmm1, dword ptr [rip + int_16c598]
	jbe .Lae4b
	cmp byte ptr [rbp - 64], 32
	je .Lae4b
	movss dword ptr [rbp - 52], xmm2
	movss xmm2, dword ptr [r14 + 8]
	mov ecx, dword ptr [r14 + 16]
	mov rdi, r12
	movss xmm1, dword ptr [rbp - 48]
	mov esi, ebx
	xor edx, edx
	call queue_text_draw
	movss xmm2, dword ptr [rbp - 52]
	movss xmm0, dword ptr [rbp - 44]
.Lae4b:
	cmp r13, r15
	jae .Lad4c
	mov rax, qword ptr [r14]
	movss xmm1, dword ptr [rax + 44]
	mulss xmm1, dword ptr [r14 + 8]
	divss xmm1, dword ptr [r14 + 12]
	addss xmm2, xmm1
	addss xmm0, xmm2
	movss xmm1, dword ptr [rip + int_16c594]
	ucomiss xmm1, xmm0
	mov rax, r13
	ja .Lad80
	jmp .Lad4c
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size draw_text_run, . - draw_text_run
.endif

// Adds a picture with its size to the list of the mods' textures and returns its id.
.ifndef FROM_C_create_overlay_texture_entry
	.section .text.create_overlay_texture_entry,"ax",@progbits
	.globl create_overlay_texture_entry
	.type create_overlay_texture_entry,@function
create_overlay_texture_entry:
	mov eax, 4294967295
	cmp ecx, 65535
	jg .Lb9d7
	cmp edx, 65535
	jg .Lb9d7
	test ecx, ecx
	jle .Lb9d7
	test edx, edx
	jle .Lb9d7
	test rdi, rdi
	je .Lb9d7
	mov r8d, dword ptr [rip + overlay_int_20d240]
	cmp r8d, 4096
	je .Lb9d7
	push rbp
	mov rbp, rsp
	movsxd rax, r8d
	mov r9, qword ptr [rip + overlay_long_20d238]
	lea rax, [rax + 2*rax]
	mov qword ptr [r9 + 8*rax], rdi
	mov dword ptr [r9 + 8*rax + 8], esi
	mov word ptr [r9 + 8*rax + 12], dx
	mov word ptr [r9 + 8*rax + 14], cx
	mov dword ptr [r9 + 8*rax + 16], 0
	lea eax, [r8 + 1]
	mov dword ptr [rip + overlay_int_20d240], eax
	add r8d, 2097152
	mov eax, r8d
	pop rbp
.Lb9d7:
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size create_overlay_texture_entry, . - create_overlay_texture_entry
.endif

// Changes the width and height of a texture entry.
.ifndef FROM_C_set_texture_entry_size
	.section .text.set_texture_entry_size,"ax",@progbits
	.globl set_texture_entry_size
	.type set_texture_entry_size,@function
set_texture_entry_size:
	cmp edi, 2097152
	jl .Lba19
	add edi, 4292870144
	mov eax, dword ptr [rip + overlay_int_20d240]
	cmp edi, eax
	jge .Lba19
	mov rax, qword ptr [rip + overlay_long_20d238]
	test rax, rax
	je .Lba19
	push rbp
	mov rbp, rsp
	mov ecx, edi
	lea rcx, [rcx + 2*rcx]
	mov word ptr [rax + 8*rcx + 12], si
	mov word ptr [rax + 8*rcx + 14], dx
	pop rbp
.Lba19:
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size set_texture_entry_size, . - set_texture_entry_size
.endif

// Sets the size of a texture entry and bumps its change counter.
.ifndef FROM_C_update_texture_entry
	.section .text.update_texture_entry,"ax",@progbits
	.globl update_texture_entry
	.type update_texture_entry,@function
update_texture_entry:
	cmp edi, 2097152
	jl .Lba7a
	push rbp
	mov rbp, rsp
	add edi, 4292870144
	mov eax, dword ptr [rip + overlay_int_20d240]
	cmp edi, eax
	jge .Lba58
	mov rax, qword ptr [rip + overlay_long_20d238]
	test rax, rax
	je .Lba58
	mov ecx, edi
	lea rcx, [rcx + 2*rcx]
	mov word ptr [rax + 8*rcx + 12], si
	mov word ptr [rax + 8*rcx + 14], dx
.Lba58:
	mov eax, dword ptr [rip + overlay_int_20d240]
	cmp edi, eax
	jge .Lba79
	mov rax, qword ptr [rip + overlay_long_20d238]
	test rax, rax
	je .Lba79
	mov ecx, edi
	lea rcx, [rcx + 2*rcx]
	lock
	inc dword ptr [rax + 8*rcx + 16]
.Lba79:
	pop rbp
.Lba7a:
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size update_texture_entry, . - update_texture_entry
.endif

// Tells whether an id belongs to the mods' texture list.
.ifndef FROM_C_is_overlay_texture_id
	.section .text.is_overlay_texture_id,"ax",@progbits
	.globl is_overlay_texture_id
	.type is_overlay_texture_id,@function
is_overlay_texture_id:
	push rbp
	mov rbp, rsp
	cmp edi, 2097152
	jl .Lbaa9
	add edi, 4292870144
	mov eax, dword ptr [rip + overlay_int_20d240]
	cmp edi, eax
	jge .Lbaa9
	cmp qword ptr [rip + overlay_long_20d238], 0
	setne al
	pop rbp
	ret
.Lbaa9:
	xor eax, eax
	pop rbp
	ret
	nop dword ptr [rax]
	.size is_overlay_texture_id, . - is_overlay_texture_id
.endif

// Returns the change counter of a texture entry.
.ifndef FROM_C_get_texture_change_count
	.section .text.get_texture_change_count,"ax",@progbits
	.globl get_texture_change_count
	.type get_texture_change_count,@function
get_texture_change_count:
	xor eax, eax
	cmp edi, 2097152
	jl .Lbaf0
	add edi, 4292870144
	mov ecx, dword ptr [rip + overlay_int_20d240]
	cmp edi, ecx
	jge .Lbaf0
	cmp qword ptr [rip + overlay_long_20d238], 0
	je .Lbaf0
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + overlay_int_20d240]
	mov rax, qword ptr [rip + overlay_long_20d238]
	mov ecx, edi
	lea rcx, [rcx + 2*rcx]
	mov eax, dword ptr [rax + 8*rcx + 16]
	pop rbp
.Lbaf0:
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_texture_change_count, . - get_texture_change_count
.endif

// Returns the width and height of a texture entry.
.ifndef FROM_C_get_texture_entry_size
	.section .text.get_texture_entry_size,"ax",@progbits
	.globl get_texture_entry_size
	.type get_texture_entry_size,@function
get_texture_entry_size:
	cmp edi, 2097152
	jl .Lbb42
	add edi, 4292870144
	mov eax, dword ptr [rip + overlay_int_20d240]
	cmp edi, eax
	jge .Lbb42
	mov rax, qword ptr [rip + overlay_long_20d238]
	test rax, rax
	je .Lbb42
	push rbp
	mov rbp, rsp
	mov ecx, edi
	lea rcx, [rcx + 2*rcx]
	movzx edi, word ptr [rax + 8*rcx + 12]
	mov word ptr [rsi], di
	movzx eax, word ptr [rax + 8*rcx + 14]
	mov word ptr [rdx], ax
	mov al, 1
	pop rbp
	ret
.Lbb42:
	xor eax, eax
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_texture_entry_size, . - get_texture_entry_size
.endif

// Fetches the pixels of a texture entry into the picture cache and fills the quad.
.ifndef FROM_C_prepare_overlay_texture_draw
	.section .text.prepare_overlay_texture_draw,"ax",@progbits
	.globl prepare_overlay_texture_draw
	.type prepare_overlay_texture_draw,@function
prepare_overlay_texture_draw:
	cmp edi, 2097152
	jl .Lbcdb
	lea r8d, [rdi - 2097152]
	mov eax, dword ptr [rip + overlay_int_20d240]
	cmp r8d, eax
	jge .Lbcdb
	xor eax, eax
	xorps xmm3, xmm3
	ucomiss xmm2, xmm3
	jbe .Lbcdd
	ucomiss xmm1, xmm3
	jbe .Lbcdd
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 96
	mov rbx, qword ptr [rip + overlay_long_20d238]
	test rbx, rbx
	je .Lbce0
	mov eax, r8d
	lea r14, [rax + 2*rax]
	lea r15, [rbx + 8*r14]
	movups xmm3, xmmword ptr [rsi]
	movaps xmmword ptr [rbp - 64], xmm3
	movss dword ptr [rbp - 48], xmm1
	movss dword ptr [rbp - 44], xmm2
	movaps xmm5, xmm3
	unpckhpd xmm5, xmm3
	xorps xmm4, xmm4
	ucomiss xmm5, xmm4
	jbe .Lbbdc
	shufps xmm3, xmm3, 255
	ucomiss xmm3, xmm4
	ja .Lbbf9
.Lbbdc:
	mov qword ptr [rbp - 64], 0
	movd xmm3, dword ptr [rbx + 8*r14 + 12]
	xorps xmm4, xmm4
	punpcklwd xmm3, xmm4
	cvtdq2ps xmm3, xmm3
	movlps qword ptr [rbp - 56], xmm3
.Lbbf9:
	mov dword ptr [rbp - 120], edi
	mov eax, dword ptr [rbx + 8*r14 + 16]
	mov dword ptr [rbp - 116], eax
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 112], rax
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 104], rax
	unpcklps xmm1, xmm2
	movaps xmm2, xmm1
	cmpltps xmm2, xmmword ptr [rip + block_16b8d0]
	movd dword ptr [rbp - 96], xmm0
	packssdw xmm2, xmm2
	movaps xmm0, xmmword ptr [rip + block_16bce0]
	cmpltps xmm0, xmm1
	packssdw xmm0, xmm0
	addps xmm1, xmmword ptr [rip + block_16c210]
	cvttps2dq xmm1, xmm1
	pshuflw xmm1, xmm1, 232
	movdqa xmm3, xmm0
	pand xmm0, xmmword ptr [rip + overlay_block_16c3e0]
	pandn xmm3, xmm1
	por xmm0, xmm3
	movdqa xmm1, xmm2
	pandn xmm1, xmm0
	pand xmm2, xmmword ptr [rip + overlay_block_16b770]
	por xmm2, xmm1
	movd dword ptr [rbp - 92], xmm2
	mov dword ptr [rbp - 88], 1
	movzx eax, dl
	mov dword ptr [rbp - 84], eax
	movaps xmm0, xmmword ptr [rip + block_16b1a0]
	movups xmmword ptr [rbp - 80], xmm0
	mov rdx, qword ptr [r15]
	mov rax, qword ptr [rdx]
	test rax, rax
	je .Lbcb6
	mov r12, rcx
	mov edi, dword ptr [rbx + 8*r14 + 8]
	lea rsi, [rbp - 64]
	lea rdx, [rbp - 120]
	call rax
	test al, al
	je .Lbcde
	mov rdx, qword ptr [r15]
	mov rcx, r12
.Lbcb6:
	mov rsi, qword ptr [rdx + 8]
	mov edx, dword ptr [rbx + 8*r14 + 8]
	lea rdi, [rbp - 120]
	mov rbx, rcx
	call draw_cached_picture
	test al, al
	je .Lbcde
	movups xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [rbx + 32], xmm0
	mov al, 1
	jmp .Lbce0
.Lbcdb:
	xor eax, eax
.Lbcdd:
	ret
.Lbcde:
	xor eax, eax
.Lbce0:
	add rsp, 96
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size prepare_overlay_texture_draw, . - prepare_overlay_texture_draw
.endif

// Sets the texture count to zero.
.ifndef FROM_C_clear_overlay_texture_list
	.section .text.clear_overlay_texture_list,"ax",@progbits
	.globl clear_overlay_texture_list
	.type clear_overlay_texture_list,@function
clear_overlay_texture_list:
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + overlay_int_20d240], 0
	pop rbp
	ret
	.size clear_overlay_texture_list, . - clear_overlay_texture_list
.endif

// Allocates the texture list and flags a failure.
.ifndef FROM_C_allocate_overlay_texture_list
	.section .text.allocate_overlay_texture_list,"ax",@progbits
	.globl allocate_overlay_texture_list
	.type allocate_overlay_texture_list,@function
allocate_overlay_texture_list:
	push rbp
	mov rbp, rsp
	mov edi, 98304
	call malloc
	mov qword ptr [rip + overlay_long_20d238], rax
	test rax, rax
	je .Lbd2a
	mov edx, 98304
	mov rdi, rax
	xor esi, esi
	pop rbp
	jmp memset
.Lbd2a:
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
	.size allocate_overlay_texture_list, . - allocate_overlay_texture_list
.endif

// Builds 28-byte vertices for items while blending two colors.
.ifndef FROM_C_build_gradient_quad_vertices
	.section .text.build_gradient_quad_vertices,"ax",@progbits
	.globl build_gradient_quad_vertices
	.type build_gradient_quad_vertices,@function
build_gradient_quad_vertices:
	movzx eax, byte ptr [rdi + 19]
	movd xmm0, dword ptr [rdi + 16]
	pxor xmm1, xmm1
	punpcklbw xmm0, xmm1
	punpcklwd xmm0, xmm1
	cvtdq2ps xmm0, xmm0
	movd xmm2, dword ptr [rdi + 20]
	punpcklbw xmm2, xmm1
	punpcklwd xmm2, xmm1
	cvtdq2ps xmm2, xmm2
	movaps xmm1, xmm2
	cmpltps xmm1, xmm0
	unpcklps xmm1, xmm1
	movmskpd edx, xmm1
	test dl, 1
	jne .Lf834
	movaps xmm1, xmm2
	subss xmm1, xmm0
	jmp .Lf83b
.Lf834:
	movaps xmm1, xmm0
	subss xmm1, xmm2
.Lf83b:
	movzx ecx, byte ptr [rdi + 23]
	shufps xmm0, xmm0, 85
	shufps xmm2, xmm2, 85
	test dl, 2
	jne .Lf855
	subss xmm2, xmm0
	movaps xmm0, xmm2
	jmp .Lf859
.Lf855:
	subss xmm0, xmm2
.Lf859:
	movzx edx, byte ptr [rdi + 18]
	cvtsi2ss xmm3, edx
	movzx edx, byte ptr [rdi + 22]
	xorps xmm2, xmm2
	cvtsi2ss xmm2, edx
	movaps xmm4, xmm3
	subss xmm4, xmm2
	movaps xmm5, xmm2
	subss xmm5, xmm3
	cmpltss xmm2, xmm3
	andps xmm4, xmm2
	andnps xmm2, xmm5
	orps xmm2, xmm4
	xorps xmm3, xmm3
	maxss xmm1, xmm3
	maxss xmm0, xmm1
	maxss xmm2, xmm0
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ecx
	cmp al, -6
	jb .Lf8c0
	cmp cl, -6
	jb .Lf8c0
	ucomiss xmm2, dword ptr [rip + int_16c8a0]
	jbe .Lf8c0
	movss xmm1, dword ptr [rip + int_16c898]
	movaps xmm2, xmm1
	jmp .Lfad7
.Lf8c0:
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	divss xmm2, dword ptr [rip + int_16c8a0]
	cvttss2si ecx, xmm2
	cmp ecx, 3
	jg .Lfa95
	lea eax, [rcx + 1]
	test ecx, ecx
	js .Lfb0b
	push rbp
	mov rbp, rsp
	xorps xmm2, xmm2
	cvtsi2ss xmm2, eax
	subss xmm0, xmm1
	movss xmm3, dword ptr [rip + int_16c594]
	divss xmm3, xmm2
	mov ecx, eax
	movaps xmm4, xmmword ptr [rip + overlay_block_16b6d0]
	unpcklps xmm4, xmm2
	movaps xmm5, xmmword ptr [rip + block_16c170]
	cvtsi2ss xmm5, eax
	shufps xmm0, xmm0, 0
	shufps xmm1, xmm1, 0
	add rsi, 20
	xor edx, edx
	movss xmm6, dword ptr [rip + int_16c700]
	jmp .Lfa52
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf940:
	movss xmm11, dword ptr [rdi + 4]
	movsd xmm9, qword ptr [rdi + 8]
	movaps xmm12, xmm9
	mulss xmm12, xmm7
	addss xmm8, xmm12
	movaps xmm12, xmm5
.Lf95e:
	divps xmm9, xmm12
	movzx r8d, byte ptr [rdi + 16]
	xorps xmm12, xmm12
	cvtsi2ss xmm12, r8d
	movzx r8d, byte ptr [rdi + 20]
	xorps xmm13, xmm13
	cvtsi2ss xmm13, r8d
	addss xmm10, xmm6
	divss xmm10, xmm2
	subss xmm13, xmm12
	mulss xmm13, xmm10
	addss xmm13, xmm12
	addss xmm13, xmm6
	cvttss2si r8d, xmm13
	movzx r9d, byte ptr [rdi + 17]
	xorps xmm12, xmm12
	cvtsi2ss xmm12, r9d
	movzx r9d, byte ptr [rdi + 21]
	xorps xmm13, xmm13
	cvtsi2ss xmm13, r9d
	subss xmm13, xmm12
	mulss xmm13, xmm10
	addss xmm13, xmm12
	addss xmm13, xmm6
	movzx r9d, byte ptr [rdi + 18]
	xorps xmm12, xmm12
	cvtsi2ss xmm12, r9d
	movzx r9d, byte ptr [rdi + 22]
	xorps xmm14, xmm14
	cvtsi2ss xmm14, r9d
	cvttss2si r9d, xmm13
	subss xmm14, xmm12
	mulss xmm14, xmm10
	addss xmm14, xmm12
	addss xmm14, xmm6
	cvttss2si r10d, xmm14
	movaps xmm10, xmm3
	addss xmm10, xmm7
	movss dword ptr [rsi - 20], xmm8
	movss dword ptr [rsi - 16], xmm11
	movlps qword ptr [rsi - 12], xmm9
	mov byte ptr [rsi - 4], r8b
	mov byte ptr [rsi - 3], r9b
	mov byte ptr [rsi - 2], r10b
	mov byte ptr [rsi - 1], -1
	unpcklps xmm7, xmm10
	mulps xmm7, xmm0
	addps xmm7, xmm1
	movlps qword ptr [rsi], xmm7
	inc rdx
	add rsi, 28
	cmp rcx, rdx
	je .Lfb0c
.Lfa52:
	xorps xmm10, xmm10
	cvtsi2ss xmm10, edx
	movaps xmm7, xmm10
	divss xmm7, xmm2
	cmp byte ptr [rdi + 24], 0
	movss xmm8, dword ptr [rdi]
	je .Lf940
	movsd xmm9, qword ptr [rdi + 8]
	movaps xmm11, xmm9
	shufps xmm11, xmm9, 85
	mulss xmm11, xmm7
	addss xmm11, dword ptr [rdi + 4]
	movaps xmm12, xmm4
	jmp .Lf95e
.Lfa95:
	movaps xmm3, xmm1
	addss xmm3, xmm0
	divss xmm3, dword ptr [rip + overlay_int_16c9a8]
	movss xmm2, dword ptr [rip + int_16c898]
	mulss xmm2, xmm3
	movss xmm4, dword ptr [rip + int_16c594]
	subss xmm4, xmm3
	divss xmm2, xmm4
	addss xmm2, xmm2
	subss xmm2, xmm1
	mulss xmm2, dword ptr [rip + overlay_int_16c8f0]
	xorps xmm3, xmm3
	maxss xmm2, xmm3
.Lfad7:
	mov eax, dword ptr [rdi + 16]
	movups xmm3, xmmword ptr [rdi]
	movups xmmword ptr [rsi], xmm3
	mov dword ptr [rsi + 16], eax
	movss dword ptr [rsi + 20], xmm1
	movss dword ptr [rsi + 24], xmm2
	mov eax, dword ptr [rdi + 20]
	movups xmm1, xmmword ptr [rdi]
	movups xmmword ptr [rsi + 28], xmm1
	mov dword ptr [rsi + 44], eax
	mov dword ptr [rsi + 48], 0
	movss dword ptr [rsi + 52], xmm0
	mov eax, 2
.Lfb0b:
	ret
.Lfb0c:
	pop rbp
	ret
	int3
	int3
	.size build_gradient_quad_vertices, . - build_gradient_quad_vertices
.endif

// Unsure: adds an entry to a stack of at most 32 before building it.
.ifndef FROM_C_push_draw_list_transform
	.section .text.push_draw_list_transform,"ax",@progbits
	.globl push_draw_list_transform
	.type push_draw_list_transform,@function
push_draw_list_transform:
	mov r8d, dword ptr [rip + overlay_int_21f5d8]
	test r8d, r8d
	je .L19a20
	mov ecx, 32
	cmp r8d, 32
	cmovl ecx, r8d
	jge inside_1a715
	movsxd rax, ecx
	lea rcx, [rip + aIvfb]
	movzx eax, byte ptr [rax + rcx - 1]
	.byte 0xeb,0x02
.L19a20:
	xor eax, eax
	.size push_draw_list_transform, . - push_draw_list_transform
.endif

// Unsure: processes a picture of at most 512 by 512 into a cached shape and pushes it.
.ifndef FROM_C_build_shape_mesh_entry
	.section .text.build_shape_mesh_entry,"ax",@progbits
	.globl build_shape_mesh_entry
	.type build_shape_mesh_entry,@function
build_shape_mesh_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 328
	cmp edx, 512
	jg .L1a6e6
	cmp esi, 512
	jg .L1a6e6
	test rdi, rdi
	je .L1a6e6
	test esi, esi
	jle .L1a6e6
	test edx, edx
	jle .L1a6e6
	mov r11d, esi
	movabs r13, 1099511628211
	mov r8d, edx
	mov rbx, r8
	imul rbx, r11
	mov rcx, r11
	shl rcx, 10
	movabs r14, -3750763034362895579
	mov qword ptr [rbp - 136], r8
	add r14, r8
	add r14, rcx
	cmp rbx, 8
	mov qword ptr [rbp - 104], rdx
	mov qword ptr [rbp - 112], r11
	mov dword ptr [rbp - 60], esi
	mov qword ptr [rbp - 96], rdi
	jb .L19b0b
	mov r12d, eax
	mov r15, rdi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L19ac0:
	mov edx, 8
	lea rdi, [rbp - 288]
	mov rsi, r15
	call memcpy_import
	xor r14, qword ptr [rbp - 288]
	mov rax, r14
	imul rax, r13
	mov r14, rax
	shr r14, 29
	xor r14, rax
	add r15, 8
	add rbx, -8
	cmp rbx, 7
	ja .L19ac0
	test rbx, rbx
	mov eax, r12d
	mov r11, qword ptr [rbp - 112]
	jne .L19b0e
	jmp .L19b8c
.L19b0b:
	mov r15, rdi
.L19b0e:
	lea r8, [rbx - 1]
	mov rdx, rbx
	and rdx, 3
	je .L19b3a
	xor ecx, ecx
	nop dword ptr [rax]
.L19b20:
	movzx esi, byte ptr [r15 + rcx]
	xor r14, rsi
	imul r14, r13
	inc rcx
	cmp rdx, rcx
	jne .L19b20
	sub rbx, rcx
	add r15, rcx
.L19b3a:
	cmp r8, 3
	jb .L19b8c
	xor esi, esi
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L19b50:
	movzx ecx, byte ptr [r15 + rsi]
	xor rcx, r14
	imul rcx, r13
	movzx edx, byte ptr [r15 + rsi + 1]
	xor rdx, rcx
	imul rdx, r13
	movzx ecx, byte ptr [r15 + rsi + 2]
	xor rcx, rdx
	imul rcx, r13
	movzx r14d, byte ptr [r15 + rsi + 3]
	xor r14, rcx
	imul r14, r13
	add rsi, 4
	cmp rbx, rsi
	jne .L19b50
.L19b8c:
	or r14, 1
	mov rcx, qword ptr [rip + overlay_long_21f5d0]
	mov qword ptr [rbp - 88], rcx
	add rcx, 1592
	mov esi, 1
	mov r9d, 1
	mov edx, 2
	mov r15d, dword ptr [rbp - 60]
	mov rbx, qword ptr [rbp - 136]
	jmp .L19bcf
	nop
.L19bc0:
	add r9, 2
	add rdx, 2
	add rcx, 1584
.L19bcf:
	cmp qword ptr [rcx - 800], r14
	je .L1a6b7
	mov edi, dword ptr [rcx - 792]
	movsxd r8, esi
	imul r8, r8, 792
	mov r10d, r9d
	mov dword ptr [rbp - 44], r9d
	mov r10, qword ptr [rbp - 88]
	cmp edi, dword ptr [r10 + r8 + 8]
	jb .L19c01
	mov dword ptr [rbp - 44], esi
.L19c01:
	cmp rdx, 128
	je .L19c36
	cmp qword ptr [rcx - 8], r14
	je .L1a6b4
	mov edi, dword ptr [rcx]
	mov r12d, dword ptr [rbp - 44]
	movsxd rsi, r12d
	imul r8, rsi, 792
	mov esi, edx
	mov r10, qword ptr [rbp - 88]
	cmp edi, dword ptr [r10 + r8 + 8]
	jb .L19bc0
	mov esi, r12d
	jmp .L19bc0
.L19c36:
	mov dword ptr [rbp - 116], eax
	mov esi, dword ptr [rbp - 44]
	movsxd rax, esi
	imul rax, rax, 792
	mov rdx, qword ptr [rbp - 88]
	mov qword ptr [rdx + rax], r14
	mov ecx, dword ptr [rip + overlay_int_21f620]
	inc ecx
	mov dword ptr [rip + overlay_int_21f620], ecx
	mov dword ptr [rdx + rax + 8], ecx
	movzx eax, sil
	imul rcx, rax, 792
	lea rdi, [rdx + rcx]
	add rdi, 12
	movsxd rax, r15d
	mov qword ptr [rbp - 128], rax
	cvtsi2ss xmm0, r15d
	mov rax, qword ptr [rbp - 104]
	cvtsi2ss xmm1, eax
	inc eax
	mov qword ptr [rbp - 104], rax
	shufps xmm1, xmm1, 0
	movaps xmmword ptr [rbp - 368], xmm1
	mov eax, r11d
	and eax, 2147483640
	mov qword ptr [rbp - 328], rax
	shufps xmm0, xmm0, 0
	mov r9, qword ptr [rbp - 96]
	lea rax, [r9 + 4]
	mov qword ptr [rbp - 320], rax
	lea rax, [r9 - 1]
	mov qword ptr [rbp - 312], rax
	lea rax, [r9 + 3]
	mov qword ptr [rbp - 304], rax
	mov qword ptr [rbp - 296], rcx
	lea rax, [rdx + rcx + 16]
	mov qword ptr [rbp - 152], rax
	movss xmm2, dword ptr [rip + int_16c6e4]
	pxor xmm3, xmm3
	movaps xmm6, xmmword ptr [rip + block_16c1e0]
	xorps xmm7, xmm7
	movss xmm8, dword ptr [rip + overlay_int_16c9e0]
	mov qword ptr [rbp - 80], rdi
.L19d06:
	mov dword ptr [rdi], 0
	movdqa xmmword ptr [rbp - 256], xmm3
	movdqa xmmword ptr [rbp - 272], xmm3
	movdqa xmmword ptr [rbp - 288], xmm3
	mov qword ptr [rbp - 240], 0
	movaps xmm10, xmm2
	shufps xmm10, xmm2, 0
	xor ecx, ecx
	mov rax, qword ptr [rbp - 304]
	mov qword ptr [rbp - 144], rax
	mov rax, qword ptr [rbp - 312]
	mov qword ptr [rbp - 160], rax
	mov rsi, qword ptr [rbp - 320]
	xor edi, edi
	xorps xmm12, xmm12
	xorps xmm11, xmm11
	jmp .L19e0d
	.byte 0x0f,0x1f,0x40,0x00
.L19d70:
	mov rax, qword ptr [rbp - 176]
	mov qword ptr [rbp - 240], rax
	movaps xmm1, xmmword ptr [rbp - 224]
	movaps xmm4, xmmword ptr [rbp - 208]
	movaps xmm5, xmmword ptr [rbp - 192]
	movaps xmmword ptr [rbp - 256], xmm5
	movaps xmmword ptr [rbp - 272], xmm4
	movaps xmmword ptr [rbp - 288], xmm1
	movss xmm14, dword ptr [rbp - 224]
	movss xmm1, dword ptr [rip + int_16c594]
	subss xmm1, xmm14
	cmpltss xmm12, xmm14
	andps xmm12, xmm1
	addss xmm12, xmm13
	movaps xmm11, xmm12
.L19dd1:
	mov rsi, qword ptr [rbp - 72]
	mov rax, qword ptr [rbp - 56]
.L19dd9:
	cmp rax, rbx
	lea rax, [rax + 1]
	setae dil
	mov rcx, qword ptr [rbp - 128]
	add rsi, rcx
	add r9, rcx
	add qword ptr [rbp - 160], rcx
	add qword ptr [rbp - 144], rcx
	mov rcx, rax
	movaps xmm12, xmm14
	cmp rax, qword ptr [rbp - 104]
	je .L1a696
.L19e0d:
	cmp rcx, rbx
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 336], rdi
	jae .L19e60
	movdqa xmmword ptr [rbp - 192], xmm3
	movdqa xmmword ptr [rbp - 208], xmm3
	movdqa xmmword ptr [rbp - 224], xmm3
	mov qword ptr [rbp - 176], 0
	cmp r15d, 8
	jae .L19e90
	xor ecx, ecx
	xor eax, eax
	jmp .L19f6d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L19e60:
	mov qword ptr [rbp - 224], 0
	lea rax, [rbp - 216]
	movdqu xmmword ptr [rax + 32], xmm3
	movdqu xmmword ptr [rax + 16], xmm3
	movdqu xmmword ptr [rax], xmm3
	xor edx, edx
	jmp .L1a2c0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L19e90:
	pxor xmm4, xmm4
	xor eax, eax
	pxor xmm5, xmm5
	mov rdx, qword ptr [rbp - 328]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L19eb0:
	movd xmm9, dword ptr [rsi + rax - 4]
	movd xmm13, dword ptr [rsi + rax]
	punpcklbw xmm9, xmm3
	punpcklwd xmm9, xmm3
	punpcklbw xmm13, xmm3
	punpcklwd xmm13, xmm3
	movdqa xmm14, xmm4
	pcmpgtd xmm4, xmm9
	pand xmm14, xmm4
	pandn xmm4, xmm9
	por xmm4, xmm14
	movdqa xmm9, xmm5
	pcmpgtd xmm5, xmm13
	pand xmm9, xmm5
	pandn xmm5, xmm13
	por xmm5, xmm9
	add rax, 8
	cmp rdx, rax
	jne .L19eb0
	movdqa xmm9, xmm4
	pcmpgtd xmm9, xmm5
	pand xmm4, xmm9
	pandn xmm9, xmm5
	por xmm9, xmm4
	pshufd xmm4, xmm9, 238
	movdqa xmm5, xmm9
	pcmpgtd xmm5, xmm4
	pand xmm9, xmm5
	pandn xmm5, xmm4
	por xmm5, xmm9
	pshufd xmm4, xmm5, 85
	movdqa xmm9, xmm5
	pcmpgtd xmm9, xmm4
	pand xmm5, xmm9
	pandn xmm9, xmm4
	por xmm9, xmm5
	movd eax, xmm9
	mov rcx, rdx
	cmp rdx, r11
	je .L19f84
.L19f6d:
	mov edx, eax
	nop
.L19f70:
	movzx eax, byte ptr [r9 + rcx]
	cmp edx, eax
	cmovg eax, edx
	inc rcx
	mov edx, eax
	cmp r11, rcx
	jne .L19f70
.L19f84:
	xor edx, edx
	cmp eax, 16
	jb .L1a2c0
	mov rcx, qword ptr [rbp - 56]
	xorps xmm13, xmm13
	cvtsi2ss xmm13, eax
	imul rcx, qword ptr [rbp - 128]
	add rcx, qword ptr [rbp - 96]
	mov qword ptr [rbp - 344], rcx
	movaps xmm4, xmm13
	divss xmm4, dword ptr [rip + int_16c898]
	movss dword ptr [rbp - 224], xmm4
	imul eax, eax, 98
	xor edx, edx
	xor ebx, ebx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L19fd0:
	movsxd r8, ebx
	mov rcx, qword ptr [rbp - 344]
	cmp byte ptr [rcx + r8], 0
	je .L1a010
	mov rcx, r8
	mov r13d, ebx
	cmp ebx, r15d
	jge .L1a023
	.byte 0x0f,0x1f,0x40,0x00
.L19ff0:
	cmp byte ptr [r9 + rcx], 0
	je .L1a020
	inc rcx
	cmp r11, rcx
	jne .L19ff0
	mov r13d, r11d
	jmp .L1a023
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a010:
	inc ebx
	cmp ebx, r15d
	jl .L1a2aa
	jmp .L1a2c0
.L1a020:
	mov r13d, ecx
.L1a023:
	mov qword ptr [rbp - 168], rdx
	mov rsi, r8
	mov r15d, ebx
	cmp ebx, r13d
	jge .L1a05b
	lea rcx, [r9 + r8]
	mov r15d, ebx
	.byte 0x0f,0x1f,0x40,0x00
.L1a040:
	movzx edx, byte ptr [rcx]
	imul edx, edx, 100
	cmp edx, eax
	jae .L1a058
	inc r15d
	inc rcx
	cmp r13d, r15d
	jne .L1a040
	mov r15d, r13d
.L1a058:
	movsxd rsi, r15d
.L1a05b:
	mov edi, r13d
	movsxd rcx, r13d
	xor r14d, r14d
	mov r12, qword ptr [rbp - 160]
	xor r10d, r10d
	.byte 0x66,0x90
.L1a070:
	mov r11, r10
	lea r10, [rcx + r14]
	cmp r10, rsi
	jle .L1a1a0
	movzx r10d, byte ptr [r12 + rcx]
	imul edx, r10d, 100
	lea r10, [r11 + 1]
	dec r12
	dec r14
	cmp edx, eax
	jb .L1a070
	xorps xmm15, xmm15
	pxor xmm14, xmm14
	cmp ebx, r15d
	jge .L1a157
	mov r14d, esi
	sub r14d, ebx
	mov rbx, r8
	and r14d, 3
	je .L1a0de
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a0c0:
	movzx edx, byte ptr [r9 + rbx]
	xorps xmm4, xmm4
	cvtsi2ss xmm4, edx
	divss xmm4, xmm13
	addss xmm14, xmm4
	inc rbx
	dec r14
	jne .L1a0c0
.L1a0de:
	sub r8, rsi
	cmp r8, -4
	ja .L1a157
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a0f0:
	movzx edx, byte ptr [r9 + rbx]
	xorps xmm4, xmm4
	cvtsi2ss xmm4, edx
	divss xmm4, xmm13
	addss xmm4, xmm14
	movzx edx, byte ptr [r9 + rbx + 1]
	xorps xmm5, xmm5
	cvtsi2ss xmm5, edx
	movzx edx, byte ptr [r9 + rbx + 2]
	xorps xmm9, xmm9
	cvtsi2ss xmm9, edx
	divss xmm5, xmm13
	addss xmm5, xmm4
	divss xmm9, xmm13
	addss xmm9, xmm5
	movzx edx, byte ptr [r9 + rbx + 3]
	xorps xmm14, xmm14
	cvtsi2ss xmm14, edx
	divss xmm14, xmm13
	addss xmm14, xmm9
	add rbx, 4
	cmp rsi, rbx
	jne .L1a0f0
.L1a157:
	mov rsi, rdi
	sub rsi, r10
	inc rsi
	cmp r13d, esi
	jle .L1a257
	lea rdx, [r10 - 1]
	sub rcx, r10
	inc rcx
	test dl, 3
	je .L1a1bf
	and r11d, 3
	xorps xmm15, xmm15
.L1a180:
	movzx edx, byte ptr [r9 + rcx]
	xorps xmm4, xmm4
	cvtsi2ss xmm4, edx
	divss xmm4, xmm13
	addss xmm15, xmm4
	inc rcx
	dec r11d
	jne .L1a180
	jmp .L1a1c3
.L1a1a0:
	mov ebx, edi
	mov r11, qword ptr [rbp - 112]
	mov r15d, dword ptr [rbp - 60]
	mov rdx, qword ptr [rbp - 168]
	cmp ebx, r15d
	jl .L1a2aa
	jmp .L1a2c0
.L1a1bf:
	xorps xmm15, xmm15
.L1a1c3:
	add r10, -2
	cmp r10d, 3
	jb .L1a257
	mov rdx, qword ptr [rbp - 144]
	lea r10, [rdx + rcx]
	sub r13d, ecx
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a1f0:
	movzx edx, byte ptr [r10 + rcx - 3]
	xorps xmm4, xmm4
	cvtsi2ss xmm4, edx
	divss xmm4, xmm13
	addss xmm4, xmm15
	movzx edx, byte ptr [r10 + rcx - 2]
	xorps xmm5, xmm5
	cvtsi2ss xmm5, edx
	movzx edx, byte ptr [r10 + rcx - 1]
	xorps xmm9, xmm9
	cvtsi2ss xmm9, edx
	divss xmm5, xmm13
	addss xmm5, xmm4
	divss xmm9, xmm13
	addss xmm9, xmm5
	movzx edx, byte ptr [r10 + rcx]
	xorps xmm15, xmm15
	cvtsi2ss xmm15, edx
	divss xmm15, xmm13
	addss xmm15, xmm9
	add rcx, 4
	cmp r13d, ecx
	jne .L1a1f0
.L1a257:
	xorps xmm4, xmm4
	cvtsi2ss xmm4, r15d
	subss xmm4, xmm14
	xorps xmm5, xmm5
	cvtsi2ss xmm5, esi
	addss xmm5, xmm15
	mov rdx, qword ptr [rbp - 168]
	lea ecx, [rdx + 1]
	mov dword ptr [rbp - 220], ecx
	movsxd rcx, edx
	movss dword ptr [rbp + 8*rcx - 216], xmm4
	movss dword ptr [rbp + 8*rcx - 212], xmm5
	mov edx, dword ptr [rbp - 220]
	mov ebx, edi
	mov r11, qword ptr [rbp - 112]
	mov r15d, dword ptr [rbp - 60]
	cmp ebx, r15d
	jge .L1a2c0
.L1a2aa:
	cmp edx, 6
	jl .L19fd0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a2c0:
	xorps xmm13, xmm13
	cvtsi2ss xmm13, dword ptr [rbp - 56]
	mov eax, dword ptr [rbp - 284]
	cmp edx, eax
	mov rbx, qword ptr [rbp - 136]
	jne .L1a3a0
	test edx, edx
	jle .L1a611
	mov ecx, edx
	xor edx, edx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1a2f0:
	movsd xmm4, qword ptr [rbp + 8*rdx - 216]
	movsd xmm5, qword ptr [rbp + 8*rdx - 280]
	subps xmm4, xmm5
	ucomiss xmm4, xmm2
	ja .L1a3a0
	movaps xmm5, xmm4
	xorps xmm5, xmm6
	movaps xmm9, xmm10
	cmpltps xmm9, xmm5
	unpcklps xmm9, xmm9
	movmskpd esi, xmm9
	test sil, 1
	jne .L1a3a0
	shufps xmm4, xmm4, 85
	ucomiss xmm4, xmm2
	ja .L1a3a0
	shr sil
	jne .L1a3a0
	inc rdx
	cmp rcx, rdx
	jne .L1a2f0
	movss xmm14, dword ptr [rbp - 224]
	movss xmm1, dword ptr [rip + int_16c6e8]
	ucomiss xmm1, xmm14
	mov rdi, qword ptr [rbp - 80]
	jbe .L19dd1
	ucomiss xmm12, xmm1
	jb .L19dd1
	addss xmm13, xmm14
	unpcklps xmm13, xmm11
	divps xmm13, xmmword ptr [rbp - 368]
	movaps xmm12, xmm13
	shufps xmm12, xmm13, 85
	movaps xmm15, xmm13
	subss xmm15, xmm12
	xor eax, eax
	jmp .L1a542
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a3a0:
	test eax, eax
	mov rdi, qword ptr [rbp - 80]
	jle .L19d70
	movaps xmm14, xmm13
	unpcklps xmm14, xmm11
	divps xmm14, xmmword ptr [rbp - 368]
	movaps xmm11, xmm14
	shufps xmm11, xmm14, 85
	movaps xmm15, xmm14
	subss xmm15, xmm11
	xor ecx, ecx
	jmp .L1a422
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a3e0:
	cmp edi, 47
	mov rdi, qword ptr [rbp - 80]
	jg .L1a680
.L1a3ed:
	lea esi, [rdx + 1]
	mov dword ptr [rdi], esi
	shl rdx, 4
	movss dword ptr [rdi + rdx + 8], xmm4
	movss dword ptr [rdi + rdx + 12], xmm11
	movss dword ptr [rdi + rdx + 16], xmm5
	lea rsi, [rdi + rdx]
	add rsi, 20
.L1a411:
	movss dword ptr [rsi], xmm14
.L1a416:
	inc rcx
	cmp rcx, rax
	je .L19d70
.L1a422:
	movsd xmm4, qword ptr [rbp + 8*rcx - 280]
	divps xmm4, xmm0
	movaps xmm5, xmm4
	shufps xmm5, xmm4, 85
	movaps xmm9, xmm5
	subss xmm9, xmm4
	ucomiss xmm7, xmm9
	jae .L1a416
	ucomiss xmm7, xmm15
	jae .L1a416
	movsxd rdx, dword ptr [rdi]
	test rdx, rdx
	jle .L1a3ed
	mov edi, edx
	lea r10, [rdi + 1]
	mov rsi, rdi
	shl rsi, 4
	add rsi, qword ptr [rbp - 152]
	jmp .L1a481
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a470:
	dec r10
	add rsi, -16
	cmp r10, 1
	jbe .L1a3e0
.L1a481:
	movss xmm1, dword ptr [rsi - 12]
	movaps xmm9, xmm1
	subss xmm9, xmm4
	ucomiss xmm8, xmm9
	jbe .L1a470
	movaps xmm9, xmm4
	subss xmm9, xmm1
	ucomiss xmm8, xmm9
	jbe .L1a470
	movss xmm9, dword ptr [rsi - 4]
	movaps xmm1, xmm9
	subss xmm1, xmm5
	ucomiss xmm8, xmm1
	jbe .L1a470
	movaps xmm1, xmm5
	subss xmm1, xmm9
	ucomiss xmm8, xmm1
	jbe .L1a470
	movss xmm9, dword ptr [rsi]
	movaps xmm1, xmm9
	subss xmm1, xmm11
	ucomiss xmm8, xmm1
	jbe .L1a470
	movaps xmm1, xmm11
	subss xmm1, xmm9
	ucomiss xmm8, xmm1
	jbe .L1a470
	mov rdi, qword ptr [rbp - 80]
	jmp .L1a411
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a500:
	cmp edi, 47
	mov rdi, qword ptr [rbp - 80]
	jg .L1a680
.L1a50d:
	lea esi, [rdx + 1]
	mov dword ptr [rdi], esi
	shl rdx, 4
	movss dword ptr [rdi + rdx + 8], xmm4
	movss dword ptr [rdi + rdx + 12], xmm12
	movss dword ptr [rdi + rdx + 16], xmm5
	lea rsi, [rdi + rdx]
	add rsi, 20
.L1a531:
	movss dword ptr [rsi], xmm13
.L1a536:
	inc rax
	cmp rax, rcx
	je .L1a645
.L1a542:
	movsd xmm4, qword ptr [rbp + 8*rax - 280]
	divps xmm4, xmm0
	movaps xmm5, xmm4
	shufps xmm5, xmm4, 85
	movaps xmm1, xmm5
	subss xmm1, xmm4
	ucomiss xmm7, xmm1
	jae .L1a536
	ucomiss xmm7, xmm15
	jae .L1a536
	movsxd rdx, dword ptr [rdi]
	test rdx, rdx
	jle .L1a50d
	mov edi, edx
	lea r10, [rdi + 1]
	mov rsi, rdi
	shl rsi, 4
	add rsi, qword ptr [rbp - 152]
	jmp .L1a5a1
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a590:
	dec r10
	add rsi, -16
	cmp r10, 1
	jbe .L1a500
.L1a5a1:
	movss xmm9, dword ptr [rsi - 12]
	movaps xmm1, xmm9
	subss xmm1, xmm4
	ucomiss xmm8, xmm1
	jbe .L1a590
	movaps xmm1, xmm4
	subss xmm1, xmm9
	ucomiss xmm8, xmm1
	jbe .L1a590
	movss xmm9, dword ptr [rsi - 4]
	movaps xmm1, xmm9
	subss xmm1, xmm5
	ucomiss xmm8, xmm1
	jbe .L1a590
	movaps xmm1, xmm5
	subss xmm1, xmm9
	ucomiss xmm8, xmm1
	jbe .L1a590
	movss xmm9, dword ptr [rsi]
	movaps xmm1, xmm9
	subss xmm1, xmm12
	ucomiss xmm8, xmm1
	jbe .L1a590
	movaps xmm1, xmm12
	subss xmm1, xmm9
	ucomiss xmm8, xmm1
	jbe .L1a590
	mov rdi, qword ptr [rbp - 80]
	jmp .L1a531
.L1a611:
	movss xmm14, dword ptr [rbp - 224]
	je .L19dd1
	movss xmm1, dword ptr [rip + int_16c6e8]
	ucomiss xmm1, xmm14
	mov rsi, qword ptr [rbp - 72]
	mov rax, qword ptr [rbp - 56]
	jbe .L19dd9
	ucomiss xmm12, xmm1
	jae .L1a64d
	jmp .L19dd9
.L1a645:
	mov rsi, qword ptr [rbp - 72]
	mov rax, qword ptr [rbp - 56]
.L1a64d:
	movdqa xmmword ptr [rbp - 256], xmm3
	movdqa xmmword ptr [rbp - 272], xmm3
	movdqa xmmword ptr [rbp - 288], xmm3
	mov qword ptr [rbp - 240], 0
	jmp .L19dd9
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a680:
	test byte ptr [rbp - 336], 1
	jne .L1a696
	addss xmm2, xmm2
	mov r9, qword ptr [rbp - 96]
	jmp .L19d06
.L1a696:
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 296]
	mov byte ptr [rax + rcx + 16], 0
	mov eax, dword ptr [rbp - 116]
	mov ecx, dword ptr [rbp - 44]
	test al, al
	jne .L1a6db
.L1a6b0:
	mov eax, ecx
	jmp .L1a6e6
.L1a6b4:
	mov r9, rdx
.L1a6b7:
	mov ecx, dword ptr [rip + overlay_int_21f620]
	inc ecx
	mov dword ptr [rip + overlay_int_21f620], ecx
	imul rdx, r9, 792
	mov rsi, qword ptr [rbp - 88]
	mov dword ptr [rsi + rdx + 8], ecx
	mov ecx, r9d
	test al, al
	je .L1a6b0
.L1a6db:
	movzx edi, al
	movzx esi, cl
	call intersect_clip_shapes
.L1a6e6:
	movsxd r8, dword ptr [rip + overlay_int_21f5d8]
	lea rcx, [rip + aIvfb]
	mov byte ptr [r8 + rcx], al
	lea rcx, [rip + aIiibf]
	mov byte ptr [r8 + rcx], 0
	add rsp, 328
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_1a715
inside_1a715:
	inc r8d
	mov dword ptr [rip + overlay_int_21f5d8], r8d
	ret
	.size build_shape_mesh_entry, . - build_shape_mesh_entry
.endif

// Returns the shape number on top of the 32-entry stack.
.ifndef FROM_C_get_current_clip_shape
	.section .text.get_current_clip_shape,"ax",@progbits
	.globl get_current_clip_shape
	.type get_current_clip_shape,@function
get_current_clip_shape:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + overlay_int_21f5d8]
	test eax, eax
	je .L1a74a
	cmp eax, 32
	mov ecx, 32
	cmovl ecx, eax
	movsxd rax, ecx
	lea rcx, [rip + aIvfb]
	movzx eax, byte ptr [rax + rcx - 1]
	pop rbp
	ret
.L1a74a:
	xor eax, eax
	pop rbp
	ret
	.byte 0x66,0x90
	.size get_current_clip_shape, . - get_current_clip_shape
.endif

// Looks up or creates the cached combination of two clip shapes.
.ifndef FROM_C_intersect_clip_shapes
	.section .text.intersect_clip_shapes,"ax",@progbits
	.globl intersect_clip_shapes
	.type intersect_clip_shapes,@function
intersect_clip_shapes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1576
	mov ebx, edi
	mov r15, qword ptr [rip + overlay_long_21f5d0]
	mov eax, esi
	imul rsi, rax, 792
	add rsi, r15
	lea rdi, [rbp - 1608]
	mov edx, 792
	call memcpy_import
	mov rcx, qword ptr [rbp - 1608]
	mov eax, ebx
	imul rax, rax, 792
	lea rdx, [r15 + rax]
	mov qword ptr [rbp - 48], rdx
	mov rdx, qword ptr [r15 + rax]
	shl rdx, 7
	and rcx, -2
	xor rcx, rdx
	lea rsi, [r15 + 1592]
	mov r8d, 1
	mov edx, 1
	mov edi, 2
	jmp .L1a7df
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1a7d0:
	add rdx, 2
	add rdi, 2
	add rsi, 1584
.L1a7df:
	cmp qword ptr [rsi - 800], rcx
	je .L1a87e
	mov r9d, dword ptr [rsi - 792]
	movsxd r10, r8d
	imul r10, r10, 792
	mov r14d, edx
	cmp r9d, dword ptr [r15 + r10 + 8]
	jb .L1a80a
	mov r14d, r8d
.L1a80a:
	cmp rdi, 128
	je .L1a835
	cmp qword ptr [rsi - 8], rcx
	je .L1a87b
	mov r9d, dword ptr [rsi]
	movsxd r8, r14d
	imul r10, r8, 792
	mov r8d, edi
	cmp r9d, dword ptr [r15 + r10 + 8]
	jb .L1a7d0
	mov r8d, r14d
	jmp .L1a7d0
.L1a835:
	movsxd rdx, r14d
	imul rdx, rdx, 792
	mov qword ptr [r15 + rdx], rcx
	mov ecx, dword ptr [rip + overlay_int_21f620]
	inc ecx
	mov dword ptr [rip + overlay_int_21f620], ecx
	mov dword ptr [r15 + rdx + 8], ecx
	movzx ecx, r14b
	imul rcx, rcx, 792
	mov dword ptr [r15 + rcx + 12], 0
	cmp byte ptr [rbp - 1592], 0
	je .L1a8b0
	movzx eax, byte ptr [r15 + rax + 16]
	jmp .L1a8b2
.L1a87b:
	mov rdx, rdi
.L1a87e:
	mov eax, dword ptr [rip + overlay_int_21f620]
	inc eax
	mov dword ptr [rip + overlay_int_21f620], eax
	imul rcx, rdx, 792
	mov dword ptr [r15 + rcx + 8], eax
	mov r14d, edx
.L1a89b:
	mov eax, r14d
	add rsp, 1576
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1a8b0:
	xor eax, eax
.L1a8b2:
	mov byte ptr [r15 + rcx + 16], al
	mov r12d, dword ptr [rbp - 1596]
	test r12d, r12d
	jle .L1a89b
	lea r13, [r15 + rcx]
	add r13, 12
	add r15, rcx
	add r15, 16
	xor ebx, ebx
	jmp .L1a8e8
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a8e0:
	inc rbx
	cmp rbx, r12
	je .L1a89b
.L1a8e8:
	mov rax, rbx
	shl rax, 4
	lea rsi, [rax + rbp]
	add rsi, -1588
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rbp - 816]
	call clip_polygon_to_edges
	xorps xmm6, xmm6
	test eax, eax
	jle .L1a8e0
	mov eax, eax
	xor ecx, ecx
	jmp .L1a948
.L1a917:
	add rdx, rbp
	add rdx, -816
	lea edi, [rsi + 1]
	mov dword ptr [r13], edi
	shl rsi, 4
	movups xmm0, xmmword ptr [rdx]
	movups xmmword ptr [r13 + rsi + 8], xmm0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a940:
	inc rcx
	cmp rcx, rax
	je .L1a8e0
.L1a948:
	mov rdx, rcx
	shl rdx, 4
	movss xmm0, dword ptr [rbp + rdx - 816]
	movss xmm1, dword ptr [rbp + rdx - 808]
	movaps xmm2, xmm1
	subss xmm2, xmm0
	ucomiss xmm6, xmm2
	jae .L1a940
	movss xmm3, dword ptr [rbp + rdx - 812]
	movss xmm2, dword ptr [rbp + rdx - 804]
	movaps xmm4, xmm2
	subss xmm4, xmm3
	ucomiss xmm6, xmm4
	jae .L1a940
	movsxd rsi, dword ptr [r13]
	test rsi, rsi
	jle .L1a917
	mov edi, esi
	lea r9, [rdi + 1]
	mov r8, rdi
	shl r8, 4
	add r8, r15
	movss xmm7, dword ptr [rip + overlay_int_16c9e0]
	jmp .L1a9bd
	.byte 0x66,0x90
.L1a9b0:
	dec r9
	add r8, -16
	cmp r9, 1
	jbe .L1aa20
.L1a9bd:
	movss xmm4, dword ptr [r8 - 12]
	movaps xmm5, xmm4
	subss xmm5, xmm0
	ucomiss xmm7, xmm5
	jbe .L1a9b0
	movaps xmm5, xmm0
	subss xmm5, xmm4
	ucomiss xmm7, xmm5
	jbe .L1a9b0
	movss xmm4, dword ptr [r8 - 4]
	movaps xmm5, xmm4
	subss xmm5, xmm1
	ucomiss xmm7, xmm5
	jbe .L1a9b0
	movaps xmm5, xmm1
	subss xmm5, xmm4
	ucomiss xmm7, xmm5
	jbe .L1a9b0
	movss xmm4, dword ptr [r8]
	movaps xmm5, xmm4
	subss xmm5, xmm3
	ucomiss xmm7, xmm5
	jbe .L1a9b0
	movaps xmm5, xmm3
	subss xmm5, xmm4
	ucomiss xmm7, xmm5
	jbe .L1a9b0
	movss dword ptr [r8], xmm2
	jmp .L1a940
.L1aa20:
	cmp edi, 47
	jle .L1a917
	jmp .L1a940
	.byte 0x66,0x90
	.size intersect_clip_shapes, . - intersect_clip_shapes
.endif

// Removes the top stack entry when it was pushed as a plain clip.
.ifndef FROM_C_pop_clip_shape
	.section .text.pop_clip_shape,"ax",@progbits
	.globl pop_clip_shape
	.type pop_clip_shape,@function
pop_clip_shape:
	push rbp
	mov rbp, rsp
	movsxd rax, dword ptr [rip + overlay_int_21f5d8]
	cmp rax, 33
	jl .L1aa4b
	dec eax
.L1aa43:
	mov dword ptr [rip + overlay_int_21f5d8], eax
	pop rbp
	ret
.L1aa4b:
	test eax, eax
	je .L1aa5d
	lea rcx, [rip + aIiibf]
	cmp byte ptr [rax + rcx - 1], 0
	je .L1aa5f
.L1aa5d:
	pop rbp
	ret
.L1aa5f:
	dec rax
	jmp .L1aa43
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size pop_clip_shape, . - pop_clip_shape
.endif

// Pushes a clip built from four corner points, combined with the current one.
.ifndef FROM_C_push_rotated_clip_shape
	.section .text.push_rotated_clip_shape,"ax",@progbits
	.globl push_rotated_clip_shape
	.type push_rotated_clip_shape,@function
push_rotated_clip_shape:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov ecx, dword ptr [rip + overlay_int_21f5d8]
	test ecx, ecx
	je .L1aaa5
	mov eax, 32
	cmp ecx, 32
	cmovl eax, ecx
	jl .L1aaaa
	inc ecx
	mov dword ptr [rip + overlay_int_21f5d8], ecx
	jmp .L1ad16
.L1aaa5:
	xor r15d, r15d
	jmp .L1aab9
.L1aaaa:
	cdqe
	lea rdx, [rip + aIvfb]
	movzx r15d, byte ptr [rax + rdx - 1]
.L1aab9:
	movss dword ptr [rbp - 64], xmm0
	movss dword ptr [rbp - 60], xmm1
	unpcklps xmm2, xmm3
	xorps xmm3, xmm3
	maxps xmm2, xmm3
	movlps qword ptr [rbp - 56], xmm2
	ucomiss xmm0, dword ptr [rip + int_16c81c]
	jbe .L1acf5
	movss xmm3, dword ptr [rip + int_16c820]
	ucomiss xmm3, xmm0
	jbe .L1acf5
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .L1acf5
	ucomiss xmm3, xmm1
	jbe .L1acf5
	ucomiss xmm2, dword ptr [rip + int_16c81c]
	jbe .L1acf5
	ucomiss xmm3, xmm2
	jbe .L1acf5
	shufps xmm2, xmm2, 85
	ucomiss xmm2, dword ptr [rip + int_16c81c]
	jbe .L1acf5
	ucomiss xmm3, xmm2
	jbe .L1acf5
	lea r14, [rbp - 72]
	lea rsi, [rbp - 64]
	mov edx, 8
	mov rdi, r14
	movaps xmmword ptr [rbp - 112], xmm1
	movaps xmmword ptr [rbp - 96], xmm0
	call memcpy_import
	mov ebx, 1469598103
	xor rbx, qword ptr [rbp - 72]
	movabs r13, 1099511628211
	imul rbx, r13
	mov r12, rbx
	shr r12, 29
	mov edx, 8
	mov rdi, r14
	lea rsi, [rbp - 56]
	call memcpy_import
	movaps xmm4, xmmword ptr [rbp - 96]
	movaps xmm3, xmmword ptr [rbp - 112]
	xor r12, qword ptr [rbp - 72]
	xor r12, rbx
	imul r12, r13
	mov rsi, r12
	shr rsi, 29
	xor rsi, r12
	or rsi, 1
	mov rcx, qword ptr [rip + overlay_long_21f5d0]
	lea rdi, [rcx + 1592]
	mov r9d, 1
	mov edx, 1
	mov r8d, 2
	jmp .L1abdf
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1abd0:
	add rdx, 2
	add r8, 2
	add rdi, 1584
.L1abdf:
	cmp qword ptr [rdi - 800], rsi
	je .L1acc0
	mov r10d, dword ptr [rdi - 792]
	movsxd rax, r9d
	imul r11, rax, 792
	mov eax, edx
	cmp r10d, dword ptr [rcx + r11 + 8]
	jb .L1ac09
	mov eax, r9d
.L1ac09:
	cmp r8, 128
	je .L1ac38
	cmp qword ptr [rdi - 8], rsi
	je .L1acbd
	mov r10d, dword ptr [rdi]
	movsxd r9, eax
	imul r11, r9, 792
	mov r9d, r8d
	cmp r10d, dword ptr [rcx + r11 + 8]
	jb .L1abd0
	mov r9d, eax
	jmp .L1abd0
.L1ac38:
	movsxd rdx, eax
	imul rdx, rdx, 792
	mov qword ptr [rcx + rdx], rsi
	mov esi, dword ptr [rip + overlay_int_21f620]
	inc esi
	mov dword ptr [rip + overlay_int_21f620], esi
	mov dword ptr [rcx + rdx + 8], esi
	movzx edx, al
	imul rdx, rdx, 792
	mov dword ptr [rcx + rdx + 12], 0
	mov byte ptr [rcx + rdx + 16], 1
	movsd xmm1, qword ptr [rbp - 56]
	movaps xmm0, xmm4
	unpcklps xmm0, xmm3
	addps xmm0, xmm1
	movaps xmm2, xmm0
	subss xmm2, xmm4
	xorps xmm1, xmm1
	ucomiss xmm1, xmm2
	jae .L1acdb
	movaps xmm2, xmm0
	shufps xmm2, xmm0, 85
	subss xmm2, xmm3
	ucomiss xmm1, xmm2
	jae .L1acdb
	lea rsi, [rcx + rdx]
	add rsi, 12
	mov dword ptr [rsi], 1
	movss dword ptr [rcx + rdx + 20], xmm4
	movss dword ptr [rcx + rdx + 24], xmm3
	movlps qword ptr [rcx + rdx + 28], xmm0
	jmp .L1acdb
.L1acbd:
	mov rdx, r8
.L1acc0:
	mov eax, dword ptr [rip + overlay_int_21f620]
	inc eax
	mov dword ptr [rip + overlay_int_21f620], eax
	imul rsi, rdx, 792
	mov dword ptr [rcx + rsi + 8], eax
	mov eax, edx
.L1acdb:
	test r15b, r15b
	je .L1acec
	movzx edi, r15b
	movzx esi, al
	call intersect_clip_shapes
.L1acec:
	mov ecx, dword ptr [rip + overlay_int_21f5d8]
	mov r15d, eax
.L1acf5:
	movsxd rax, ecx
	lea rcx, [rip + aIvfb]
	mov byte ptr [rax + rcx], r15b
	lea rcx, [rip + aIiibf]
	mov byte ptr [rax + rcx], 1
	inc eax
	mov dword ptr [rip + overlay_int_21f5d8], eax
.L1ad16:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size push_rotated_clip_shape, . - push_rotated_clip_shape
.endif

// Pops the stack back to the last entry marked as a corner clip.
.ifndef FROM_C_pop_rotated_clip_shape
	.section .text.pop_rotated_clip_shape,"ax",@progbits
	.globl pop_rotated_clip_shape
	.type pop_rotated_clip_shape,@function
pop_rotated_clip_shape:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + overlay_int_21f5d8]
	cmp eax, 32
	jle .L1ad43
	dec eax
	jmp .L1ad5f
.L1ad43:
	lea rcx, [rip + aIiibf]
	add rcx, rax
	dec rcx
.L1ad50:
	test eax, eax
	jle .L1ad65
	dec eax
	cmp byte ptr [rcx], 0
	lea rcx, [rcx - 1]
	je .L1ad50
.L1ad5f:
	mov dword ptr [rip + overlay_int_21f5d8], eax
.L1ad65:
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size pop_rotated_clip_shape, . - pop_rotated_clip_shape
.endif

// Creates or finds a moved copy of a clip shape by two offsets.
.ifndef FROM_C_offset_clip_shape
	.section .text.offset_clip_shape,"ax",@progbits
	.globl offset_clip_shape
	.type offset_clip_shape,@function
offset_clip_shape:
	mov eax, edi
	test al, al
	jle .L1af14
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 856
	mov rsi, qword ptr [rip + overlay_long_21f5d0]
	movzx ecx, al
	imul rcx, rcx, 792
	cmp byte ptr [rsi + rcx + 16], 0
	je .L1af0b
	xorps xmm2, xmm2
	ucomiss xmm0, xmm2
	jne .L1adb7
	jp .L1adb7
	ucomiss xmm1, xmm2
	jne .L1adb7
	jnp .L1af0b
.L1adb7:
	add rsi, rcx
	lea rdi, [rbp - 856]
	mov edx, 792
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 32], xmm1
	call memcpy_import
	movaps xmm0, xmmword ptr [rbp - 64]
	movss dword ptr [rbp - 16], xmm0
	movaps xmm0, xmmword ptr [rbp - 32]
	movss dword ptr [rbp - 12], xmm0
	mov rbx, qword ptr [rbp - 856]
	lea rdi, [rbp - 40]
	lea rsi, [rbp - 16]
	mov edx, 8
	call memcpy_import
	xor rbx, qword ptr [rbp - 40]
	movabs rax, 1099511628211
	imul rax, rbx
	mov rsi, rax
	shr rsi, 29
	xor rsi, rax
	mov rcx, qword ptr [rip + overlay_long_21f5d0]
	lea rdi, [rcx + 1592]
	mov r9d, 1
	mov edx, 1
	mov r8d, 2
	movaps xmm10, xmmword ptr [rbp - 64]
	jmp .L1ae4f
.L1ae40:
	add rdx, 2
	add r8, 2
	add rdi, 1584
.L1ae4f:
	cmp qword ptr [rdi - 800], rsi
	je .L1aef0
	mov r10d, dword ptr [rdi - 792]
	movsxd rax, r9d
	imul r11, rax, 792
	mov eax, edx
	cmp r10d, dword ptr [rcx + r11 + 8]
	jb .L1ae79
	mov eax, r9d
.L1ae79:
	cmp r8, 128
	je .L1aea4
	cmp qword ptr [rdi - 8], rsi
	je .L1aeed
	mov r10d, dword ptr [rdi]
	movsxd r9, eax
	imul r11, r9, 792
	mov r9d, r8d
	cmp r10d, dword ptr [rcx + r11 + 8]
	jb .L1ae40
	mov r9d, eax
	jmp .L1ae40
.L1aea4:
	movsxd rdx, eax
	imul rdx, rdx, 792
	mov qword ptr [rcx + rdx], rsi
	mov esi, dword ptr [rip + overlay_int_21f620]
	inc esi
	mov dword ptr [rip + overlay_int_21f620], esi
	mov dword ptr [rcx + rdx + 8], esi
	movzx esi, al
	mov edx, dword ptr [rbp - 844]
	imul rdi, rsi, 792
	mov dword ptr [rcx + rdi + 12], edx
	mov byte ptr [rcx + rdi + 16], 1
	test edx, edx
	jle .L1af0b
	cmp edx, 4
	jae .L1af15
	xor esi, esi
	jmp .L1b090
.L1aeed:
	mov rdx, r8
.L1aef0:
	mov eax, dword ptr [rip + overlay_int_21f620]
	inc eax
	mov dword ptr [rip + overlay_int_21f620], eax
	imul rsi, rdx, 792
	mov dword ptr [rcx + rsi + 8], eax
	mov eax, edx
.L1af0b:
	add rsp, 856
	pop rbx
	pop rbp
.L1af14:
	ret
.L1af15:
	mov esi, edx
	and esi, 2147483644
	movaps xmm0, xmm10
	shufps xmm0, xmm10, 0
	movaps xmm1, xmmword ptr [rbp - 32]
	shufps xmm1, xmm1, 0
	lea r8, [rcx + rdi]
	add r8, 20
	mov r9d, edx
	shr r9d, 2
	and r9d, 536870911
	shl r9, 6
	xor r10d, r10d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1af50:
	movss xmm2, dword ptr [rbp + r10 - 788]
	movss xmm3, dword ptr [rbp + r10 - 804]
	unpcklps xmm3, xmm2
	movss xmm4, dword ptr [rbp + r10 - 820]
	movss xmm2, dword ptr [rbp + r10 - 836]
	unpcklps xmm2, xmm4
	movlhps xmm2, xmm3
	movss xmm3, dword ptr [rbp + r10 - 832]
	movss xmm4, dword ptr [rbp + r10 - 828]
	movss xmm5, dword ptr [rbp + r10 - 824]
	addps xmm2, xmm0
	movss xmm6, dword ptr [rbp + r10 - 784]
	movss xmm7, dword ptr [rbp + r10 - 800]
	unpcklps xmm7, xmm6
	movss xmm6, dword ptr [rbp + r10 - 816]
	unpcklps xmm3, xmm6
	movlhps xmm3, xmm7
	addps xmm3, xmm1
	movss xmm6, dword ptr [rbp + r10 - 780]
	movss xmm7, dword ptr [rbp + r10 - 796]
	unpcklps xmm7, xmm6
	movss xmm6, dword ptr [rbp + r10 - 812]
	unpcklps xmm4, xmm6
	movlhps xmm4, xmm7
	addps xmm4, xmm0
	movss xmm6, dword ptr [rbp + r10 - 776]
	movss xmm7, dword ptr [rbp + r10 - 792]
	unpcklps xmm7, xmm6
	movss xmm6, dword ptr [rbp + r10 - 808]
	unpcklps xmm5, xmm6
	movlhps xmm5, xmm7
	addps xmm5, xmm1
	movaps xmm6, xmm5
	movlhps xmm6, xmm4
	movaps xmm7, xmm2
	unpcklps xmm7, xmm3
	shufps xmm7, xmm6, 36
	movaps xmm6, xmm4
	unpcklps xmm6, xmm5
	movaps xmm8, xmm3
	shufps xmm8, xmm2, 17
	shufps xmm8, xmm6, 226
	movaps xmm6, xmm5
	unpckhpd xmm6, xmm4
	movaps xmm9, xmm2
	unpckhps xmm9, xmm3
	shufps xmm9, xmm6, 36
	unpckhps xmm4, xmm5
	shufps xmm3, xmm2, 51
	shufps xmm3, xmm4, 226
	movups xmmword ptr [r8 + r10 + 48], xmm3
	movups xmmword ptr [r8 + r10 + 32], xmm9
	movups xmmword ptr [r8 + r10 + 16], xmm8
	movups xmmword ptr [r8 + r10], xmm7
	add r10, 64
	cmp r9, r10
	jne .L1af50
	cmp rsi, rdx
	je .L1af0b
.L1b090:
	unpcklps xmm10, xmmword ptr [rbp - 32]
	movlhps xmm10, xmm10
	sub rdx, rsi
	shl rsi, 4
	add rsi, 20
	add rcx, rdi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1b0b0:
	movups xmm0, xmmword ptr [rbp + rsi - 856]
	addps xmm0, xmm10
	movups xmmword ptr [rcx + rsi], xmm0
	add rsi, 16
	dec rdx
	jne .L1b0b0
	jmp .L1af0b
	.byte 0x66,0x90
	.size offset_clip_shape, . - offset_clip_shape
.endif

// Empties the clip stack.
.ifndef FROM_C_reset_clip_stack
	.section .text.reset_clip_stack,"ax",@progbits
	.globl reset_clip_stack
	.type reset_clip_stack,@function
reset_clip_stack:
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + overlay_int_21f5d8], 0
	pop rbp
	ret
	.size reset_clip_stack, . - reset_clip_stack
.endif

// Copies a quad unclipped for no shape, otherwise clips it to the stored shape.
.ifndef FROM_C_clip_quad_to_shape
	.section .text.clip_quad_to_shape,"ax",@progbits
	.globl clip_quad_to_shape
	.type clip_quad_to_shape,@function
clip_quad_to_shape:
	push rbp
	mov rbp, rsp
	test dil, dil
	jle .L1b115
	mov eax, dword ptr [rip + overlay_int_21f620]
	inc eax
	mov dword ptr [rip + overlay_int_21f620], eax
	mov rcx, qword ptr [rip + overlay_long_21f5d0]
	movzx edi, dil
	imul r8, rdi, 792
	lea rdi, [rcx + r8]
	mov dword ptr [rcx + r8 + 8], eax
	pop rbp
	.byte 0xeb,0x1b
.L1b115:
	movups xmm0, xmmword ptr [rsi]
	movups xmmword ptr [rdx], xmm0
	mov eax, 1
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size clip_quad_to_shape, . - clip_quad_to_shape
.endif

// Clips a polygon against the edges of a shape one after another.
.ifndef FROM_C_clip_polygon_to_edges
	.section .text.clip_polygon_to_edges,"ax",@progbits
	.globl clip_polygon_to_edges
	.type clip_polygon_to_edges,@function
clip_polygon_to_edges:
	mov r9d, dword ptr [rdi + 12]
	test r9d, r9d
	jle .L1b280
	push rbp
	mov rbp, rsp
	lea rcx, [rdx - 4]
	xor r8d, r8d
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rip + overlay_int_16c9e0]
	xor eax, eax
	jmp .L1b181
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1b160:
	movsxd r9, eax
	inc eax
	shl r9, 4
	movups xmmword ptr [rdx + r9], xmm2
	mov r9d, dword ptr [rdi + 12]
.L1b172:
	inc r8
	movsxd r10, r9d
	cmp r8, r10
	jge .L1b27e
.L1b181:
	mov r10, r8
	shl r10, 4
	movupd xmm3, xmmword ptr [rsi]
	movupd xmm4, xmmword ptr [rdi + r10 + 20]
	movapd xmm5, xmm4
	movsd xmm5, xmm3
	movapd xmm2, xmm3
	movsd xmm2, xmm4
	cmpltps xmm2, xmm5
	andpd xmm3, xmm2
	andnpd xmm2, xmm4
	orpd xmm2, xmm3
	pshufd xmm3, xmm2, 238
	subps xmm3, xmm2
	cmpnleps xmm3, xmm0
	unpcklps xmm3, xmm3
	movmskpd r10d, xmm3
	cmp r10d, 3
	jne .L1b172
	test eax, eax
	jle .L1b160
	mov r10d, eax
	movaps xmm3, xmm2
	shufps xmm3, xmm2, 85
	movaps xmm4, xmm2
	unpckhpd xmm4, xmm2
	lea r11, [r10 + 1]
	shl r10, 4
	add r10, rcx
	jmp .L1b1fd
	nop
.L1b1f0:
	dec r11
	add r10, -16
	cmp r11, 1
	jbe .L1b270
.L1b1fd:
	movss xmm5, dword ptr [r10 - 12]
	movaps xmm6, xmm5
	subss xmm6, xmm2
	ucomiss xmm1, xmm6
	jbe .L1b1f0
	movaps xmm6, xmm2
	subss xmm6, xmm5
	ucomiss xmm1, xmm6
	jbe .L1b1f0
	movss xmm5, dword ptr [r10 - 4]
	movaps xmm6, xmm5
	subss xmm6, xmm4
	ucomiss xmm1, xmm6
	jbe .L1b1f0
	movaps xmm6, xmm4
	subss xmm6, xmm5
	ucomiss xmm1, xmm6
	jbe .L1b1f0
	movss xmm5, dword ptr [r10]
	movaps xmm6, xmm5
	subss xmm6, xmm3
	ucomiss xmm1, xmm6
	jbe .L1b1f0
	movaps xmm6, xmm3
	subss xmm6, xmm5
	ucomiss xmm1, xmm6
	jbe .L1b1f0
	shufps xmm2, xmm2, 255
	movss dword ptr [r10], xmm2
	jmp .L1b172
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1b270:
	cmp eax, 47
	jle .L1b160
	jmp .L1b172
.L1b27e:
	pop rbp
	ret
.L1b280:
	xor eax, eax
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size clip_polygon_to_edges, . - clip_polygon_to_edges
.endif

// Resets the stack depth and use counter of clip shapes.
.ifndef FROM_C_reset_clip_shapes
	.section .text.reset_clip_shapes,"ax",@progbits
	.globl reset_clip_shapes
	.type reset_clip_shapes,@function
reset_clip_shapes:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rip + overlay_long_21f5d0]
	mov edx, 101376
	xor esi, esi
	call memset
	mov dword ptr [rip + overlay_int_21f5d8], 0
	mov dword ptr [rip + overlay_int_21f620], 0
	pop rbp
	ret
	nop dword ptr [rax]
	.size reset_clip_shapes, . - reset_clip_shapes
.endif

// Allocates the clip shape table and flags a failure.
.ifndef FROM_C_allocate_clip_shape_cache
	.section .text.allocate_clip_shape_cache,"ax",@progbits
	.globl allocate_clip_shape_cache
	.type allocate_clip_shape_cache,@function
allocate_clip_shape_cache:
	push rbp
	mov rbp, rsp
	mov edi, 101376
	call malloc
	mov qword ptr [rip + overlay_long_21f5d0], rax
	test rax, rax
	je .L1b2ea
	mov edx, 101376
	mov rdi, rax
	xor esi, esi
	pop rbp
	jmp memset
.L1b2ea:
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
	.size allocate_clip_shape_cache, . - allocate_clip_shape_cache
.endif

// Unsure: puts a text into a ring of four messages unless it repeats the current one.
.ifndef FROM_C_queue_screen_message
	.section .text.queue_screen_message,"ax",@progbits
	.globl queue_screen_message
	.type queue_screen_message,@function
queue_screen_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 200
	test rdi, rdi
	je .L2696d
	mov rbx, rdi
	mov rax, qword ptr [rip + overlay_long_2268b0]
	test rax, rax
	je .L2697b
	mov ecx, dword ptr [rip + overlay_long_226bf0]
	add eax, ecx
	dec eax
	and eax, 3
	imul rax, rax, 200
	lea r14, [rip + overlay_data_2268d0]
	add r14, rax
	lea r15, [rbp - 224]
	mov edx, 199
	mov rdi, r15
	mov rsi, rbx
	call strncpy
	mov byte ptr [rbp - 25], 0
	mov rdi, r14
	mov rsi, r15
	call strcmp
	test eax, eax
	je .L26a0b
.L26960:
	mov rax, qword ptr [rip + overlay_long_2268b0]
	cmp rax, 4
	jb .L269d3
.L2696d:
	inc qword ptr [rip + overlay_long_2268c0]
	xor eax, eax
	jmp .L26a0d
.L2697b:
	cmp byte ptr [rip + overlay_byte_226bf8], 1
	jne .L269d1
	call get_elapsed_milliseconds
	sub eax, dword ptr [rip + overlay_int_226cc8]
	cmp eax, 2999
	ja .L26960
	lea r14, [rbp - 224]
	mov edx, 199
	mov rdi, r14
	mov rsi, rbx
	call strncpy
	mov byte ptr [rbp - 25], 0
	lea rdi, [rip + overlay_byte_226c00]
	mov rsi, r14
	call strcmp
	test eax, eax
	jne .L26960
	call get_elapsed_milliseconds
	mov dword ptr [rip + overlay_int_226cc8], eax
	jmp .L26a0b
.L269d1:
	xor eax, eax
.L269d3:
	add eax, dword ptr [rip + overlay_long_226bf0]
	and eax, 3
	imul r14, rax, 200
	lea r15, [rip + overlay_data_2268d0]
	lea rdi, [r15 + r14]
	mov edx, 199
	mov rsi, rbx
	call strncpy
	mov byte ptr [r14 + r15 + 199], 0
	inc qword ptr [rip + overlay_long_2268b0]
.L26a0b:
	mov al, 1
.L26a0d:
	add rsp, 200
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size queue_screen_message, . - queue_screen_message
.endif

// Shows the queued message for three seconds with its background lines.
.ifndef FROM_C_draw_screen_message
	.section .text.draw_screen_message,"ax",@progbits
	.globl draw_screen_message
	.type draw_screen_message,@function
draw_screen_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 472
	cmp byte ptr [rip + overlay_byte_226bf8], 1
	jne .L26a53
	call get_elapsed_milliseconds
	sub eax, dword ptr [rip + overlay_int_226cc8]
	cmp eax, 3000
	jb .L26ad3
.L26a53:
	mov byte ptr [rip + overlay_byte_226bf8], 0
	cmp qword ptr [rip + overlay_long_2268b0], 0
	je .L26ad3
	imul rax, qword ptr [rip + overlay_long_226bf0], 200
	lea rsi, [rip + overlay_data_2268d0]
	add rsi, rax
	lea rbx, [rbp - 512]
	mov edx, 200
	mov rdi, rbx
	call memcpy_import
	mov eax, dword ptr [rip + overlay_long_226bf0]
	inc eax
	and eax, 3
	mov qword ptr [rip + overlay_long_226bf0], rax
	dec qword ptr [rip + overlay_long_2268b0]
	lea rdi, [rip + overlay_byte_226c00]
	mov edx, 200
	mov rsi, rbx
	call memcpy_import
	mov byte ptr [rip + overlay_byte_226bf8], 1
	call get_elapsed_milliseconds
	mov dword ptr [rip + overlay_int_226cc8], eax
	inc qword ptr [rip + overlay_long_2268b8]
.L26ad3:
	cmp byte ptr [rip + overlay_byte_226bf8], 1
	jne .L26d24
	call get_screen_size
	cmp byte ptr [rip + overlay_byte_226c00], 0
	je .L26c17
	mov rcx, rax
	mov eax, eax
	cvtsi2ss xmm1, rax
	shr rcx, 32
	cvtsi2ss xmm0, rcx
	divss xmm1, xmm0
	movss dword ptr [rbp - 44], xmm1
	lea rbx, [rip + overlay_byte_226c00]
	lea r13, [rbp - 512]
	xor r14d, r14d
	nop
.L26b20:
	mov qword ptr [rbp - 56], r14
	imul rax, r14, 112
	lea r14, [rax + rbp]
	add r14, -512
	mov r12d, 1
	xor r15d, r15d
	jmp .L26b57
	.byte 0x66,0x90
.L26b40:
	cmp byte ptr [rbx + r12], 0
	mov r15, r12
	je .L26bd0
.L26b4e:
	inc r12
	cmp r12, 112
	je .L26ba0
.L26b57:
	movzx eax, byte ptr [rbx + r12]
	test al, -33
	jne .L26b4e
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	call memcpy_import
	mov byte ptr [r13 + r12], 0
	test r15, r15
	je .L26b40
	mov rdi, r14
	movss xmm0, dword ptr [rip + overlay_int_16c758]
	movss xmm1, dword ptr [rbp - 44]
	call measure_builtin_text_width
	ucomiss xmm0, dword ptr [rip + int_16c984]
	jbe .L26b40
	jmp .L26bd3
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L26ba0:
	test r15, r15
	jne .L26bd3
	mov rdi, rbx
	call strlen
	mov r15d, 111
	cmp rax, 110
	ja .L26bd3
	mov rdi, rbx
	call strlen
	mov r15, rax
	jmp .L26bd3
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L26bd0:
	mov r15, r12
.L26bd3:
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r15
	call memcpy_import
	mov byte ptr [r15 + r14], 0
	add rbx, r15
	dec rbx
	.byte 0x0f,0x1f,0x40,0x00
.L26bf0:
	movzx eax, byte ptr [rbx + 1]
	inc rbx
	cmp al, 32
	je .L26bf0
	mov rcx, qword ptr [rbp - 56]
	lea r14, [rcx + 1]
	test al, al
	je .L26c1a
	add r13, 112
	cmp rcx, 2
	jbe .L26b20
	jmp .L26c1a
.L26c17:
	xor r14d, r14d
.L26c1a:
	cvtsi2ss xmm3, r14d
	mulss xmm3, dword ptr [rip + int_16c94c]
	movss xmm1, dword ptr [rip + int_16c950]
	addss xmm3, xmm1
	movaps xmm0, xmm1
	movss xmm2, dword ptr [rip + overlay_int_16c6c0]
	subss xmm2, xmm3
	movaps xmm1, xmm2
	movss dword ptr [rbp - 44], xmm2
	movss dword ptr [rbp - 56], xmm3
	movss xmm2, dword ptr [rip + int_16c920]
	xorps xmm4, xmm4
	mov edi, 3692300810
	mov esi, 10
	call queue_rectangle
	movss xmm2, dword ptr [rip + overlay_int_16c924]
	xorps xmm4, xmm4
	movss xmm0, dword ptr [rip + int_16c950]
	movss xmm1, dword ptr [rbp - 44]
	movss xmm3, dword ptr [rbp - 56]
	mov edi, 4286064840
	mov esi, 11
	call queue_rectangle
	cmp byte ptr [rip + overlay_byte_1be1b8], 0
	je .L26d24
	test r14d, r14d
	.byte 0x0f,0x8e,0x79,0x00,0x00,0x00
	movss xmm0, dword ptr [rbp - 44]
	addss xmm0, dword ptr [rip + int_16c7c0]
	movss dword ptr [rbp - 44], xmm0
	mov r14d, r14d
	mov r15d, 1
	lea rbx, [rbp - 512]
	nop dword ptr [rax]
.L26cd0:
	lea eax, [r15 - 1]
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	movss xmm0, dword ptr [rip + int_16c94c]
	mulss xmm1, xmm0
	addss xmm1, dword ptr [rbp - 44]
	mov rdi, rbx
	movss xmm2, dword ptr [rip + overlay_int_16c758]
	mov esi, 4293980400
	mov edx, 12
	xor ecx, ecx
	xor r8d, r8d
	call queue_text
	cmp byte ptr [rip + overlay_byte_1be1b8], 0
	je .L26d24
	lea rax, [r15 + 1]
	add rbx, 112
	cmp r15, r14
	mov r15, rax
	jb .L26cd0
.L26d24:
	add rsp, 472
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_screen_message, . - draw_screen_message
.endif

// Stores the flag that allows drawing messages.
.ifndef FROM_C_set_screen_messages_enabled
	.section .text.set_screen_messages_enabled,"ax",@progbits
	.globl set_screen_messages_enabled
	.type set_screen_messages_enabled,@function
set_screen_messages_enabled:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + overlay_byte_1be1b8], dil
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_screen_messages_enabled, . - set_screen_messages_enabled
.endif

// Fills a record with the current message, time left and queue length.
.ifndef FROM_C_get_screen_message_state
	.section .text.get_screen_message_state,"ax",@progbits
	.globl get_screen_message_state
	.type get_screen_message_state,@function
get_screen_message_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov qword ptr [rdi], 0
	mov r14d, 3000
	cmp byte ptr [rip + overlay_byte_226bf8], 1
	mov eax, 3000
	jne .L26d80
	call get_elapsed_milliseconds
	sub eax, dword ptr [rip + overlay_int_226cc8]
.L26d80:
	xor ecx, ecx
	sub r14d, eax
	cmovb r14d, ecx
	mov dword ptr [rbx + 4], r14d
	cmp eax, 3000
	setb byte ptr [rbx]
	lea rax, [rip + overlay_byte_226c00]
	cmovb rcx, rax
	mov qword ptr [rbx + 8], rcx
	mov rax, qword ptr [rip + overlay_long_2268b0]
	mov qword ptr [rbx + 16], rax
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_screen_message_state, . - get_screen_message_state
.endif

// Returns how many messages were shown.
.ifndef FROM_C_get_screen_message_count
	.section .text.get_screen_message_count,"ax",@progbits
	.globl get_screen_message_count
	.type get_screen_message_count,@function
get_screen_message_count:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + overlay_long_2268b8]
	mov rdx, qword ptr [rip + overlay_long_2268c0]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_screen_message_count, . - get_screen_message_count
.endif

// Clears the message queue and enables drawing.
.ifndef FROM_C_reset_screen_messages
	.section .text.reset_screen_messages,"ax",@progbits
	.globl reset_screen_messages
	.type reset_screen_messages,@function
reset_screen_messages:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + overlay_long_226bf0], 0
	mov qword ptr [rip + overlay_long_2268b0], 0
	mov byte ptr [rip + overlay_byte_226bf8], 0
	mov byte ptr [rip + overlay_byte_226c00], 0
	mov byte ptr [rip + overlay_byte_1be1b8], 1
	lea rdi, [rip + overlay_long_2268b8]
	mov edx, 16
	xor esi, esi
	pop rbp
	jmp memset
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_screen_messages, . - reset_screen_messages
.endif

// Passes a text to the message queue.
.ifndef FROM_C_export_show_screen_message
	.section .text.export_show_screen_message,"ax",@progbits
	.globl export_show_screen_message
	.type export_show_screen_message,@function
export_show_screen_message:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp queue_screen_message
	int3
	int3
	int3
	int3
	int3
	int3
	.size export_show_screen_message, . - export_show_screen_message
.endif

// Returns the width of a text in the built-in or a registered font.
.ifndef FROM_C_measure_overlay_text
	.section .text.measure_overlay_text,"ax",@progbits
	.globl measure_overlay_text
	.type measure_overlay_text,@function
measure_overlay_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .L27638
	mov r14d, esi
	mov rbx, rdi
	test esi, esi
	jne .L275ee
	call convert_height_to_text_size
.L275ee:
	movss dword ptr [rbp - 28], xmm0
	call get_screen_size
	mov r15, rax
	call get_screen_size
	test r14d, r14d
	je .L27646
	mov rcx, rax
	shr rcx, 32
	cvtsi2ss xmm1, rcx
	movss xmm0, dword ptr [rbp - 28]
	mulss xmm0, xmm1
	mov edi, r14d
	mov rsi, rbx
	mov rbx, rax
	call measure_font_text_width
	mov eax, ebx
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	divss xmm0, xmm1
	jmp .L2763b
.L27638:
	xorps xmm0, xmm0
.L2763b:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L27646:
	mov eax, r15d
	cvtsi2ss xmm1, rax
	shr r15, 32
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r15
	divss xmm1, xmm0
	mov rdi, rbx
	movss xmm0, dword ptr [rbp - 28]
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp measure_builtin_text_width
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size measure_overlay_text, . - measure_overlay_text
.endif

// Returns the height of a text line for a font and size.
.ifndef FROM_C_get_overlay_line_height
	.section .text.get_overlay_line_height,"ax",@progbits
	.globl get_overlay_line_height
	.type get_overlay_line_height,@function
get_overlay_line_height:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	test edi, edi
	je .L2769d
	movss dword ptr [rbp - 4], xmm0
	call get_font_line_height
	movss xmm1, dword ptr [rbp - 4]
	jmp .L276ad
.L2769d:
	call convert_height_to_text_size
	movaps xmm1, xmm0
	movss xmm0, dword ptr [rip + int_16c878]
.L276ad:
	mulss xmm1, xmm0
	movaps xmm0, xmm1
	add rsp, 16
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size get_overlay_line_height, . - get_overlay_line_height
.endif

// Tells whether drawing is allowed for the current thread and clip.
.ifndef FROM_C_can_queue_overlay_drawing
	.section .text.can_queue_overlay_drawing,"ax",@progbits
	.globl can_queue_overlay_drawing
	.type can_queue_overlay_drawing,@function
can_queue_overlay_drawing:
	push rbp
	mov rbp, rsp
	call get_current_clip_shape
	test al, al
	je .L276d1
	xor eax, eax
	pop rbp
	ret
.L276d1:
	cmp dword ptr [rip + overlay_int_226d10], 0
	je .L276ea
	call get_current_routine_index
	cmp eax, dword ptr [rip + overlay_int_226d14]
	setne al
	pop rbp
	ret
.L276ea:
	mov al, 1
	pop rbp
	ret
	.byte 0x66,0x90
	.size can_queue_overlay_drawing, . - can_queue_overlay_drawing
.endif

// Adds a rectangle with a color to the draw list.
.ifndef FROM_C_queue_rectangle_draw
	.section .text.queue_rectangle_draw,"ax",@progbits
	.globl queue_rectangle_draw
	.type queue_rectangle_draw,@function
queue_rectangle_draw:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	movss dword ptr [rbp - 20], xmm4
	movss dword ptr [rbp - 16], xmm3
	movss dword ptr [rbp - 12], xmm2
	movss dword ptr [rbp - 8], xmm1
	movss dword ptr [rbp - 4], xmm0
	call allocate_draw_command
	test rax, rax
	je .L27750
	mov byte ptr [rax], 0
	movss xmm0, dword ptr [rbp - 4]
	movss dword ptr [rax + 12], xmm0
	movss xmm0, dword ptr [rbp - 8]
	movss dword ptr [rax + 16], xmm0
	movss xmm0, dword ptr [rbp - 12]
	movss dword ptr [rax + 20], xmm0
	movss xmm0, dword ptr [rbp - 16]
	movss dword ptr [rax + 24], xmm0
	movss xmm0, dword ptr [rbp - 20]
	movss dword ptr [rax + 28], xmm0
.L27750:
	add rsp, 32
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size queue_rectangle_draw, . - queue_rectangle_draw
.endif

// Takes the next of 2200 draw records for this thread and links it into its list.
.ifndef FROM_C_allocate_draw_command
	.section .text.allocate_draw_command,"ax",@progbits
	.globl allocate_draw_command
	.type allocate_draw_command,@function
allocate_draw_command:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	test bl, bl
	je .L27832
	call get_current_routine_index
	mov ecx, dword ptr [rip + overlay_int_226d10]
	test ecx, ecx
	je .L27804
	cmp eax, dword ptr [rip + overlay_int_226d14]
	jne .L27804
	cmp ecx, 32
	ja .L27832
	dec ecx
	lea rcx, [rcx + 2*rcx]
	lea rdx, [rip + overlay_data_226d20]
	xor r14d, r14d
	cmp byte ptr [rdx + 2*rcx], 0
	je .L2785c
	movzx esi, word ptr [rip + overlay_short_226de2]
	cmp si, -1
	je .L2785c
	movzx edi, si
	mov r14, qword ptr [rip + overlay_long_226d08]
	imul rdi, rdi, 148
	movzx r8d, word ptr [r14 + rdi + 4]
	mov word ptr [rip + overlay_short_226de2], r8w
	mov word ptr [r14 + rdi + 4], 65535
	cmp word ptr [rdx + 2*rcx + 2], -1
	je .L27837
	movzx r8d, word ptr [rdx + 2*rcx + 4]
	imul r8, r8, 148
	mov word ptr [r14 + r8 + 4], si
	jmp .L27843
.L27804:
	mov rcx, qword ptr [rip + overlay_long_226cf0]
	mov rdx, qword ptr [rcx + 325600]
	cmp rdx, 2199
	ja .L27832
	lea rsi, [rdx + 1]
	mov qword ptr [rcx + 325600], rsi
	imul r14, rdx, 148
	add r14, rcx
	jmp .L2784b
.L27832:
	xor r14d, r14d
	jmp .L2785c
.L27837:
	lea r8, [rdx + 2*rcx]
	add r8, 2
	mov word ptr [r8], si
.L27843:
	mov word ptr [rdx + 2*rcx + 4], si
	add r14, rdi
.L2784b:
	mov byte ptr [r14 + 1], al
	mov dword ptr [r14 + 32], ebx
	call get_current_clip_shape
	mov byte ptr [r14 + 3], al
.L2785c:
	mov rax, r14
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size allocate_draw_command, . - allocate_draw_command
.endif

// Adds a text with position, size and color to the draw list.
.ifndef FROM_C_queue_text_draw
	.section .text.queue_text_draw,"ax",@progbits
	.globl queue_text_draw
	.type queue_text_draw,@function
queue_text_draw:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov dword ptr [rbp - 60], esi
	movss dword ptr [rbp - 48], xmm2
	movss dword ptr [rbp - 56], xmm1
	test rdi, rdi
	je .L27ba7
	mov ebx, ecx
	mov r12d, edx
	mov r14, rdi
	movss dword ptr [rbp - 52], xmm0
	call strlen
	mov r15, rax
	cmp rax, 111
	ja .L2793b
	mov edi, dword ptr [rbp - 60]
	call allocate_draw_command
	test rax, rax
	je .L27ba7
	mov byte ptr [rax], 1
	lea rdi, [rax + 36]
	mov rsi, r14
	mov rdx, r15
	mov r14, rax
	call memcpy_import
	lea rdi, [r14 + r15]
	add rdi, 36
	mov edx, 112
	sub rdx, r15
	xor r15d, r15d
	xor esi, esi
	call memset
	lea eax, [r12 - 1]
	cmp eax, 2
	cmovb r15d, r12d
	mov byte ptr [r14 + 2], r15b
	mov dword ptr [r14 + 8], ebx
	movss xmm0, dword ptr [rbp - 52]
	movss dword ptr [r14 + 12], xmm0
	movss xmm0, dword ptr [rbp - 56]
	movss dword ptr [r14 + 16], xmm0
	mov dword ptr [r14 + 20], 0
	movss xmm0, dword ptr [rbp - 48]
	movss dword ptr [r14 + 24], xmm0
	jmp .L27ba7
.L2793b:
	lea eax, [r12 - 1]
	cmp eax, 1
	ja .L279a4
	movss xmm0, dword ptr [rbp - 48]
	test ebx, ebx
	jne .L27958
	movss xmm0, dword ptr [rbp - 48]
	call convert_height_to_text_size
.L27958:
	movss dword ptr [rbp - 44], xmm0
	call get_screen_size
	mov r13, rax
	call get_screen_size
	test ebx, ebx
	je .L279ab
	mov rcx, rax
	shr rcx, 32
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rcx
	movss xmm0, dword ptr [rbp - 44]
	mulss xmm0, xmm1
	mov edi, ebx
	mov rsi, r14
	mov r13, rax
	call measure_font_text_width
	mov eax, r13d
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	divss xmm0, xmm1
	jmp .L279d3
.L279a4:
	movss xmm0, dword ptr [rbp - 52]
	jmp .L279f4
.L279ab:
	mov eax, r13d
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	shr r13, 32
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r13
	divss xmm1, xmm0
	mov rdi, r14
	movss xmm0, dword ptr [rbp - 44]
	call measure_builtin_text_width
.L279d3:
	xor eax, eax
	cmp r12d, 1
	sete al
	lea rcx, [rip + overlay_data_16d078]
	mulss xmm0, dword ptr [rcx + 4*rax]
	movss xmm1, dword ptr [rbp - 52]
	subss xmm1, xmm0
	movaps xmm0, xmm1
.L279f4:
	movss xmm1, dword ptr [rip + int_16c594]
	ucomiss xmm1, xmm0
	jbe .L27ba7
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L27a10:
	mov r12d, 111
	cmp r15, 111
	cmovb r12, r15
	jbe .L27a40
.L27a20:
	movzx eax, byte ptr [r14 + r12]
	and al, -64
	cmp al, -128
	jne .L27a40
	dec r12
	cmp r12, 2
	jb .L27a40
	cmp r12, r15
	jb .L27a20
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L27a40:
	movss dword ptr [rbp - 52], xmm0
	lea rdi, [rbp - 176]
	mov rsi, r14
	mov rdx, r12
	call memcpy_import
	mov byte ptr [rbp + r12 - 176], 0
	movss xmm0, dword ptr [rbp - 48]
	test ebx, ebx
	jne .L27a73
	movss xmm0, dword ptr [rbp - 48]
	call convert_height_to_text_size
.L27a73:
	movss dword ptr [rbp - 44], xmm0
	call get_screen_size
	mov r13, rax
	call get_screen_size
	test ebx, ebx
	je .L27ad0
	mov rcx, rax
	shr rcx, 32
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rcx
	movss xmm0, dword ptr [rbp - 44]
	mulss xmm0, xmm1
	mov edi, ebx
	lea rsi, [rbp - 176]
	mov r13, rax
	call measure_font_text_width
	movaps xmm1, xmm0
	mov eax, r13d
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rax
	divss xmm1, xmm0
	jmp .L27aff
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L27ad0:
	mov eax, r13d
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	shr r13, 32
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r13
	divss xmm1, xmm0
	lea rdi, [rbp - 176]
	movss xmm0, dword ptr [rbp - 44]
	call measure_builtin_text_width
	movaps xmm1, xmm0
.L27aff:
	addss xmm1, dword ptr [rbp - 52]
	ucomiss xmm1, dword ptr [rip + int_16c598]
	jbe .L27b8b
	mov edi, dword ptr [rbp - 60]
	movss dword ptr [rbp - 44], xmm1
	call allocate_draw_command
	movss xmm1, dword ptr [rbp - 44]
	test rax, rax
	je .L27b8b
	mov r13, rax
	mov byte ptr [rax], 1
	lea rdi, [rax + 36]
	lea rsi, [rbp - 176]
	mov rdx, r12
	call memcpy_import
	lea rdi, [r12 + r13]
	add rdi, 36
	mov edx, 112
	sub rdx, r12
	xor esi, esi
	call memset
	movss xmm1, dword ptr [rbp - 44]
	mov byte ptr [r13 + 2], 0
	mov dword ptr [r13 + 8], ebx
	movss xmm0, dword ptr [rbp - 52]
	movss dword ptr [r13 + 12], xmm0
	movss xmm0, dword ptr [rbp - 56]
	movss dword ptr [r13 + 16], xmm0
	mov dword ptr [r13 + 20], 0
	movss xmm0, dword ptr [rbp - 48]
	movss dword ptr [r13 + 24], xmm0
.L27b8b:
	movss xmm0, dword ptr [rip + int_16c594]
	ucomiss xmm0, xmm1
	jbe .L27ba7
	add r14, r12
	movaps xmm0, xmm1
	sub r15, r12
	jne .L27a10
.L27ba7:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size queue_text_draw, . - queue_text_draw
.endif

// Adds a picture with alpha to the draw list.
.ifndef FROM_C_queue_full_texture_draw
	.section .text.queue_full_texture_draw,"ax",@progbits
	.globl queue_full_texture_draw
	.type queue_full_texture_draw,@function
queue_full_texture_draw:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	movaps xmmword ptr [rbp - 48], xmm4
	movss dword ptr [rbp - 28], xmm3
	movss dword ptr [rbp - 16], xmm2
	movss dword ptr [rbp - 24], xmm1
	movss dword ptr [rbp - 20], xmm0
	mov ebx, edi
	mov word ptr [rbp - 12], 0
	mov word ptr [rbp - 10], 0
	lea rsi, [rbp - 12]
	lea rdx, [rbp - 10]
	call get_packed_texture_size
	xorps xmm0, xmm0
	ucomiss xmm0, dword ptr [rbp - 16]
	jae .L27c7b
	test al, al
	je .L27c7b
	movss xmm0, dword ptr [rip + int_16c594]
	movaps xmm2, xmmword ptr [rbp - 48]
	minss xmm0, xmm2
	xorps xmm1, xmm1
	cmpltss xmm2, xmm1
	andnps xmm2, xmm0
	mulss xmm2, dword ptr [rip + int_16c898]
	addss xmm2, dword ptr [rip + int_16c700]
	cvttss2si rdi, xmm2
	or edi, 4294967040
	call allocate_draw_command
	test rax, rax
	je .L27c7b
	mov byte ptr [rax], 2
	mov dword ptr [rax + 8], ebx
	mov byte ptr [rax + 2], 0
	movss xmm0, dword ptr [rbp - 20]
	movss dword ptr [rax + 12], xmm0
	movss xmm0, dword ptr [rbp - 24]
	movss dword ptr [rax + 16], xmm0
	movss xmm0, dword ptr [rbp - 16]
	movss dword ptr [rax + 20], xmm0
	movss xmm0, dword ptr [rbp - 28]
	movss dword ptr [rax + 24], xmm0
.L27c7b:
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size queue_full_texture_draw, . - queue_full_texture_draw
.endif

// Adds a picture with a given color to the draw list.
.ifndef FROM_C_queue_texture_region_draw
	.section .text.queue_texture_region_draw,"ax",@progbits
	.globl queue_texture_region_draw
	.type queue_texture_region_draw,@function
queue_texture_region_draw:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14d, esi
	movss dword ptr [rbp - 36], xmm3
	movss dword ptr [rbp - 24], xmm2
	movss dword ptr [rbp - 32], xmm1
	movss dword ptr [rbp - 28], xmm0
	mov ebx, edi
	mov word ptr [rbp - 20], 0
	mov word ptr [rbp - 18], 0
	lea rsi, [rbp - 20]
	lea rdx, [rbp - 18]
	call get_packed_texture_size
	xorps xmm0, xmm0
	ucomiss xmm0, dword ptr [rbp - 24]
	jae .L27d19
	test al, al
	je .L27d19
	mov edi, r14d
	call allocate_draw_command
	test rax, rax
	je .L27d19
	mov byte ptr [rax], 2
	mov dword ptr [rax + 8], ebx
	mov byte ptr [rax + 2], 0
	movss xmm0, dword ptr [rbp - 28]
	movss dword ptr [rax + 12], xmm0
	movss xmm0, dword ptr [rbp - 32]
	movss dword ptr [rax + 16], xmm0
	movss xmm0, dword ptr [rbp - 24]
	movss dword ptr [rax + 20], xmm0
	movss xmm0, dword ptr [rbp - 36]
	movss dword ptr [rax + 24], xmm0
.L27d19:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size queue_texture_region_draw, . - queue_texture_region_draw
.endif

// Adds a picture with texture coordinates and alpha to the draw list.
.ifndef FROM_C_queue_texture_uv_draw
	.section .text.queue_texture_uv_draw,"ax",@progbits
	.globl queue_texture_uv_draw
	.type queue_texture_uv_draw,@function
queue_texture_uv_draw:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	movss dword ptr [rbp - 44], xmm7
	movss dword ptr [rbp - 16], xmm6
	movss dword ptr [rbp - 40], xmm5
	movss dword ptr [rbp - 36], xmm4
	movss dword ptr [rbp - 24], xmm3
	movss dword ptr [rbp - 20], xmm2
	movss dword ptr [rbp - 32], xmm1
	movss dword ptr [rbp - 28], xmm0
	mov ebx, edi
	mov word ptr [rbp - 12], 0
	mov word ptr [rbp - 10], 0
	lea rsi, [rbp - 12]
	lea rdx, [rbp - 10]
	call get_packed_texture_size
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rbp - 24]
	ucomiss xmm1, xmm0
	jbe .L27e6b
	movss xmm1, dword ptr [rbp - 20]
	ucomiss xmm1, xmm0
	jbe .L27e6b
	movss xmm1, dword ptr [rbp - 16]
	ucomiss xmm1, xmm0
	jbe .L27e6b
	test al, al
	je .L27e6b
	movss xmm0, dword ptr [rbp + 16]
	movss xmm1, dword ptr [rip + int_16c594]
	minss xmm1, xmm0
	xorps xmm2, xmm2
	cmpltss xmm0, xmm2
	andnps xmm0, xmm1
	mulss xmm0, dword ptr [rip + int_16c898]
	addss xmm0, dword ptr [rip + int_16c700]
	cvttss2si rdi, xmm0
	or edi, 4294967040
	call allocate_draw_command
	test rax, rax
	je .L27e6b
	movss xmm0, dword ptr [rbp - 28]
	movss dword ptr [rbp - 64], xmm0
	movss xmm0, dword ptr [rbp - 32]
	movss dword ptr [rbp - 60], xmm0
	movss xmm0, dword ptr [rbp - 20]
	movss dword ptr [rbp - 56], xmm0
	movss xmm0, dword ptr [rbp - 24]
	movss dword ptr [rbp - 52], xmm0
	mov dword ptr [rbp - 48], 0
	mov byte ptr [rax], 2
	mov dword ptr [rax + 8], ebx
	mov byte ptr [rax + 2], 1
	mov rdi, rax
	add rdi, 36
	lea rsi, [rbp - 64]
	mov edx, 20
	mov rbx, rax
	call memcpy_import
	movss xmm0, dword ptr [rbp - 36]
	movss dword ptr [rbx + 12], xmm0
	movss xmm0, dword ptr [rbp - 40]
	movss dword ptr [rbx + 16], xmm0
	movss xmm0, dword ptr [rbp - 16]
	movss dword ptr [rbx + 20], xmm0
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rbx + 24], xmm0
.L27e6b:
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size queue_texture_uv_draw, . - queue_texture_uv_draw
.endif

// Adds a picture with color and texture coordinates to the draw list.
.ifndef FROM_C_queue_colored_texture_uv_draw
	.section .text.queue_colored_texture_uv_draw,"ax",@progbits
	.globl queue_colored_texture_uv_draw
	.type queue_colored_texture_uv_draw,@function
queue_colored_texture_uv_draw:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	mov r14d, esi
	movss dword ptr [rbp - 52], xmm7
	movss dword ptr [rbp - 24], xmm6
	movss dword ptr [rbp - 48], xmm5
	movss dword ptr [rbp - 44], xmm4
	movss dword ptr [rbp - 32], xmm3
	movss dword ptr [rbp - 28], xmm2
	movss dword ptr [rbp - 40], xmm1
	movss dword ptr [rbp - 36], xmm0
	mov ebx, edi
	mov word ptr [rbp - 20], 0
	mov word ptr [rbp - 18], 0
	lea rsi, [rbp - 20]
	lea rdx, [rbp - 18]
	call get_packed_texture_size
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rbp - 32]
	ucomiss xmm1, xmm0
	jbe .L27f8f
	movss xmm1, dword ptr [rbp - 28]
	ucomiss xmm1, xmm0
	jbe .L27f8f
	movss xmm1, dword ptr [rbp - 24]
	ucomiss xmm1, xmm0
	jbe .L27f8f
	test al, al
	je .L27f8f
	mov edi, r14d
	call allocate_draw_command
	test rax, rax
	je .L27f8f
	movss xmm0, dword ptr [rbp + 16]
	movss xmm1, dword ptr [rbp - 36]
	movss dword ptr [rbp - 72], xmm1
	movss xmm1, dword ptr [rbp - 40]
	movss dword ptr [rbp - 68], xmm1
	movss xmm1, dword ptr [rbp - 28]
	movss dword ptr [rbp - 64], xmm1
	movss xmm1, dword ptr [rbp - 32]
	movss dword ptr [rbp - 60], xmm1
	movss dword ptr [rbp - 56], xmm0
	mov byte ptr [rax], 2
	mov dword ptr [rax + 8], ebx
	mov byte ptr [rax + 2], 1
	mov rdi, rax
	add rdi, 36
	lea rsi, [rbp - 72]
	mov edx, 20
	mov rbx, rax
	call memcpy_import
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rbx + 12], xmm0
	movss xmm0, dword ptr [rbp - 48]
	movss dword ptr [rbx + 16], xmm0
	movss xmm0, dword ptr [rbp - 24]
	movss dword ptr [rbx + 20], xmm0
	movss xmm0, dword ptr [rbp - 52]
	movss dword ptr [rbx + 24], xmm0
.L27f8f:
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size queue_colored_texture_uv_draw, . - queue_colored_texture_uv_draw
.endif

// Adds a picture with a packed flag and limited alpha to the draw list.
.ifndef FROM_C_queue_texture_alpha_draw
	.section .text.queue_texture_alpha_draw,"ax",@progbits
	.globl queue_texture_alpha_draw
	.type queue_texture_alpha_draw,@function
queue_texture_alpha_draw:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov ebx, esi
	movss dword ptr [rbp - 48], xmm3
	movss dword ptr [rbp - 44], xmm2
	movss dword ptr [rbp - 64], xmm1
	movss dword ptr [rbp - 60], xmm0
	mov r14d, edi
	call get_current_clip_shape
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rbp - 48]
	ucomiss xmm1, xmm0
	jbe .L28133
	movss xmm1, dword ptr [rbp - 44]
	ucomiss xmm1, xmm0
	jbe .L28133
	test al, al
	jne .L28133
	movzx r12d, bl
	cmp r12d, 128
	mov r13d, 128
	cmovb r13d, r12d
	test r12d, r12d
	je .L28133
	mov edi, r14d
	call add_packed_texture_flag
	mov r15d, eax
	mov word ptr [rbp - 52], 0
	mov word ptr [rbp - 50], 0
	lea rsi, [rbp - 52]
	lea rdx, [rbp - 50]
	mov edi, eax
	call get_packed_texture_size
	xorps xmm0, xmm0
	ucomiss xmm0, dword ptr [rbp - 44]
	jae .L2809c
	test al, al
	je .L2809c
	mov eax, ebx
	and eax, 4294967040
	mov edi, r13d
	shl edi, 8
	sub edi, r13d
	add edi, 64
	shr edi, 7
	or edi, eax
	call allocate_draw_command
	test rax, rax
	je .L2809c
	mov byte ptr [rax], 2
	mov dword ptr [rax + 8], r15d
	mov byte ptr [rax + 2], 0
	movss xmm0, dword ptr [rbp - 60]
	movss dword ptr [rax + 12], xmm0
	movss xmm0, dword ptr [rbp - 64]
	movss dword ptr [rax + 16], xmm0
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rax + 20], xmm0
	movss xmm0, dword ptr [rbp - 48]
	movss dword ptr [rax + 24], xmm0
.L2809c:
	cmp r12d, 129
	jb .L28133
	mov edi, r14d
	call add_packed_texture_flag
	mov r14d, eax
	mov word ptr [rbp - 56], 0
	mov word ptr [rbp - 54], 0
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 54]
	mov edi, eax
	call get_packed_texture_size
	xorps xmm0, xmm0
	ucomiss xmm0, dword ptr [rbp - 44]
	jae .L28133
	test al, al
	je .L28133
	sub r12d, r13d
	and ebx, 4294967040
	mov edi, r12d
	shl edi, 8
	sub edi, r12d
	add edi, 64
	shr edi, 7
	or edi, ebx
	call allocate_draw_command
	test rax, rax
	je .L28133
	mov byte ptr [rax], 2
	mov dword ptr [rax + 8], r14d
	mov byte ptr [rax + 2], 0
	movss xmm0, dword ptr [rbp - 60]
	movss dword ptr [rax + 12], xmm0
	movss xmm0, dword ptr [rbp - 64]
	movss dword ptr [rax + 16], xmm0
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rax + 20], xmm0
	movss xmm0, dword ptr [rbp - 48]
	movss dword ptr [rax + 24], xmm0
.L28133:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size queue_texture_alpha_draw, . - queue_texture_alpha_draw
.endif

// Sorts and draws all queued commands of the frame.
.ifndef FROM_C_submit_overlay_draw_lists
	.section .text.submit_overlay_draw_lists,"ax",@progbits
	.globl submit_overlay_draw_lists
	.type submit_overlay_draw_lists,@function
submit_overlay_draw_lists:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1016
	call reset_clip_stack
	mov rbx, qword ptr [rip + overlay_long_226cf8]
	cmp qword ptr [rbx + 325600], 0
	je .L281d2
	lea r14, [rbx + 1]
	xor r12d, r12d
	xor r15d, r15d
	jmp .L281a6
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L28190:
	inc r15
.L28193:
	inc r12
	add r14, 148
	cmp r12, qword ptr [rbx + 325600]
	jae .L281d5
.L281a6:
	movsx edi, byte ptr [r14]
	call is_routine_in_marked_yield
	test al, al
	je .L28193
	cmp r12, r15
	je .L28190
	lea rsi, [r14 - 1]
	imul rdi, r15, 148
	add rdi, rbx
	mov edx, 148
	call memcpy_import
	jmp .L28190
.L281d2:
	xor r15d, r15d
.L281d5:
	mov qword ptr [rbx + 325600], r15
	mov rbx, qword ptr [rip + overlay_long_226cf0]
	cmp qword ptr [rbx + 325600], 0
	je .L28273
	xor r14d, r14d
	xor r15d, r15d
	jmp .L28216
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L28200:
	inc r15
	mov rax, qword ptr [rbx + 325600]
	add r14, 148
	cmp r15, rax
	jae .L2828b
.L28216:
	mov rax, qword ptr [rip + overlay_long_226cf8]
	cmp qword ptr [rax + 325600], 2200
	jae .L28282
	movsx edi, byte ptr [rbx + r14 + 1]
	call is_routine_in_marked_yield
	mov rbx, qword ptr [rip + overlay_long_226cf0]
	test al, al
	jne .L28200
	lea rsi, [rbx + r14]
	mov rax, qword ptr [rip + overlay_long_226cf8]
	mov rcx, qword ptr [rax + 325600]
	lea rdx, [rcx + 1]
	mov qword ptr [rax + 325600], rdx
	imul rdi, rcx, 148
	add rdi, rax
	mov edx, 148
	call memcpy_import
	jmp .L28200
.L28273:
	add rbx, 325600
	xor r15d, r15d
	mov r14, rbx
	jmp .L282f3
.L28282:
	lea r14, [rbx + 325600]
	jmp .L28297
.L2828b:
	lea r14, [rbx + 325600]
	test rax, rax
	je .L282f0
.L28297:
	lea r12, [rbx + 1]
	xor r13d, r13d
	xor r15d, r15d
	jmp .L282c2
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L282b0:
	inc r15
.L282b3:
	inc r13
	add r12, 148
	cmp r13, qword ptr [r14]
	jae .L282f3
.L282c2:
	movsx edi, byte ptr [r12]
	call is_routine_in_marked_yield
	test al, al
	je .L282b3
	cmp r13, r15
	je .L282b0
	lea rsi, [r12 - 1]
	imul rdi, r15, 148
	add rdi, rbx
	mov edx, 148
	call memcpy_import
	jmp .L282b0
.L282f0:
	xor r15d, r15d
.L282f3:
	mov qword ptr [r14], r15
	mov rdi, qword ptr [rip + overlay_long_226d00]
	mov rsi, qword ptr [rip + overlay_long_226cf8]
	imul rdx, qword ptr [rsi + 325600], 148
	call memcpy_import
	mov rax, qword ptr [rip + overlay_long_226cf8]
	mov rax, qword ptr [rax + 325600]
	mov rbx, qword ptr [rip + overlay_long_226d00]
	mov qword ptr [rbx + 325600], rax
	call get_elapsed_milliseconds
	mov rdi, rbx
	mov esi, eax
	call build_overlay_draw_batches
	mov rax, qword ptr [rip + overlay_long_226d00]
	mov r13, qword ptr [rax + 325600]
	test r13, r13
	je .L28700
	mov edx, 4294967295
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L28360:
	cmp qword ptr [rax + 325600], 0
	je .L286f0
	movsx ecx, dl
	mov dword ptr [rbp - 68], ecx
	xor r14d, r14d
	mov dword ptr [rbp - 72], edx
	jmp .L283ac
.L2837c:
	lea rdi, [rbp - 280]
	call replay_draw_command
.L28388:
	xor edi, edi
	call set_draw_clip_rectangle
.L2838f:
	dec r13
	mov rax, qword ptr [rip + overlay_long_226d00]
	mov edx, dword ptr [rbp - 72]
.L2839c:
	inc r14
	cmp r14, qword ptr [rax + 325600]
	jae .L286f0
.L283ac:
	imul r15, r14, 148
	movsx ecx, byte ptr [rax + r15 + 1]
	cmp edx, ecx
	jne .L2839c
	mov edi, dword ptr [rbp - 68]
	call set_draw_option_flag
	mov r12, qword ptr [rip + overlay_long_226d00]
	lea rbx, [r12 + r15]
	call get_screen_size
	mov ecx, eax
	shr rax, 32
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rcx
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	divss xmm0, xmm1
	mov rdi, rbx
	lea rsi, [rbp - 280]
	call convert_draw_command
	test al, al
	je .L2838f
	movzx eax, byte ptr [r12 + r15 + 3]
	test al, al
	je .L28431
	cmp byte ptr [rbp - 236], 0
	je .L2844f
	lea rcx, [rbp - 232]
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 96], xmm0
	cmp byte ptr [rbp - 280], 1
	je .L28476
	jmp .L28575
.L28431:
	cmp byte ptr [rbp - 236], 0
	je .L2837c
	lea rdi, [rbp - 232]
	call set_draw_clip_rectangle
	jmp .L2837c
.L2844f:
	movsd xmm0, qword ptr [rbp - 272]
	movsd xmm1, qword ptr [rbp - 264]
	addps xmm1, xmm0
	movlhps xmm0, xmm1
	movaps xmmword ptr [rbp - 96], xmm0
	cmp byte ptr [rbp - 280], 1
	jne .L28575
.L28476:
	mov qword ptr [rbp - 104], r13
	movss xmm0, dword ptr [rbp - 272]
	movss dword ptr [rbp - 48], xmm0
	movss xmm0, dword ptr [rbp - 248]
	movss dword ptr [rbp - 44], xmm0
	movzx ebx, byte ptr [rbp - 244]
	call get_screen_size
	mov r13, rax
	call get_screen_size
	test ebx, ebx
	je .L284e3
	mov r13, rax
	shr rax, 32
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	movss xmm0, dword ptr [rbp - 44]
	mulss xmm0, xmm1
	mov edi, ebx
	lea rsi, [rbp - 216]
	call measure_font_text_width
	mov eax, r13d
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	divss xmm0, xmm1
	jmp .L2850f
.L284e3:
	mov eax, r13d
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	shr r13, 32
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r13
	divss xmm1, xmm0
	lea rdi, [rbp - 216]
	movss xmm0, dword ptr [rbp - 44]
	call measure_builtin_text_width
.L2850f:
	movss xmm1, dword ptr [rbp - 48]
	addss xmm1, xmm0
	movss dword ptr [rbp - 88], xmm1
	movss xmm1, dword ptr [rbp - 268]
	movss xmm2, dword ptr [rbp - 248]
	movzx edi, byte ptr [rbp - 244]
	movss xmm0, dword ptr [rip + int_16c878]
	test edi, edi
	mov r13, qword ptr [rbp - 104]
	je .L2855d
	movss dword ptr [rbp - 48], xmm1
	movss dword ptr [rbp - 44], xmm2
	call get_font_line_height
	movss xmm2, dword ptr [rbp - 44]
	movss xmm1, dword ptr [rbp - 48]
.L2855d:
	mulss xmm2, xmm0
	addss xmm1, xmm2
	lea rax, [r12 + r15]
	add rax, 3
	movss dword ptr [rbp - 84], xmm1
	movzx eax, byte ptr [rax]
.L28575:
	movzx edi, al
	lea rsi, [rbp - 96]
	lea rdx, [rbp - 1056]
	call clip_quad_to_shape
	mov ebx, eax
	movzx eax, byte ptr [rbp - 280]
	cmp al, 1
	jne .L2865a
	movaps xmm0, xmmword ptr [rbp - 1056]
	movaps xmmword ptr [rbp - 64], xmm0
	movss xmm0, dword ptr [rbp - 64]
	cmp ebx, 2
	.byte 0x0f,0x8c,0x7f,0x00,0x00,0x00
	movsd xmm1, qword ptr [rbp - 60]
	movss xmm2, dword ptr [rbp - 52]
	mov eax, ebx
	shl rax, 4
	mov ecx, 16
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L285d0:
	movaps xmm3, xmm0
	movaps xmm4, xmm2
	movss xmm0, dword ptr [rbp + rcx - 1056]
	minss xmm0, xmm3
	movsd xmm2, qword ptr [rbp + rcx - 1052]
	movaps xmm3, xmm1
	shufps xmm3, xmm2, 1
	shufps xmm3, xmm2, 226
	movaps xmm5, xmm2
	shufps xmm5, xmm1, 1
	shufps xmm5, xmm1, 226
	cmpltps xmm3, xmm5
	andps xmm2, xmm3
	andnps xmm3, xmm1
	movaps xmm1, xmm3
	orps xmm1, xmm2
	movss xmm2, dword ptr [rbp + rcx - 1044]
	maxss xmm2, xmm4
	add rcx, 16
	cmp rax, rcx
	jne .L285d0
	movlps qword ptr [rbp - 60], xmm1
	movss dword ptr [rbp - 52], xmm2
	movss dword ptr [rbp - 64], xmm0
	test ebx, ebx
	je .L286d7
	lea rdi, [rbp - 64]
	call set_draw_clip_rectangle
	lea rdi, [rbp - 280]
	call replay_draw_command
	movzx eax, byte ptr [rbp - 280]
.L2865a:
	test ebx, ebx
	jle .L28388
.L28662:
	cmp al, 1
	je .L28388
	mov r15d, ebx
	mov r12d, 1
	lea rbx, [rbp - 1056]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L28680:
	test al, al
	je .L28690
	mov rdi, rbx
	call set_draw_clip_rectangle
	jmp .L286ab
	.byte 0x66,0x90
.L28690:
	movsd xmm0, qword ptr [rbx]
	movsd qword ptr [rbp - 272], xmm0
	movsd xmm1, qword ptr [rbx + 8]
	subps xmm1, xmm0
	movlps qword ptr [rbp - 264], xmm1
.L286ab:
	lea rdi, [rbp - 280]
	call replay_draw_command
	cmp r12, r15
	jae .L28388
	add rbx, 16
	inc r12
	movzx eax, byte ptr [rbp - 280]
	cmp al, 1
	jne .L28680
	jmp .L28388
.L286d7:
	mov al, 1
	test ebx, ebx
	jg .L28662
	jmp .L28388
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L286f0:
	cmp edx, 30
	jg .L28700
	inc edx
	test r13, r13
	jne .L28360
.L28700:
	mov edi, 127
	call set_draw_option_flag
	add rsp, 1016
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size submit_overlay_draw_lists, . - submit_overlay_draw_lists
.endif

// Starts a new recorded draw list when none is open.
.ifndef FROM_C_open_draw_recording_list
	.section .text.open_draw_recording_list,"ax",@progbits
	.globl open_draw_recording_list
	.type open_draw_recording_list,@function
open_draw_recording_list:
	mov eax, 4294967295
	cmp dword ptr [rip + overlay_int_226d10], 0
	.byte 0x74,0x01
	ret
	.size open_draw_recording_list, . - open_draw_recording_list
.endif

// Takes a free list of 32 and sets up its records.
.ifndef FROM_C_allocate_draw_recording_list
	.section .text.allocate_draw_recording_list,"ax",@progbits
	.globl allocate_draw_recording_list
	.type allocate_draw_recording_list,@function
allocate_draw_recording_list:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	cmp byte ptr [rip + overlay_byte_226de0], 0
	jne .L287b4
	mov rcx, qword ptr [rip + overlay_long_226d08]
	add rcx, 4
	xor esi, esi
	mov edx, 65535
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L28760:
	lea edi, [rsi + 1]
	mov word ptr [rcx], di
	lea edi, [rsi + 2]
	mov word ptr [rcx + 148], di
	lea edi, [rsi + 3]
	mov word ptr [rcx + 296], di
	cmp rsi, 380
	lea rdi, [rsi + 4]
	mov esi, edi
	cmove esi, edx
	mov word ptr [rcx + 444], si
	add rcx, 592
	mov rsi, rdi
	cmp rdi, 384
	jne .L28760
	mov word ptr [rip + overlay_short_226de2], 0
	mov byte ptr [rip + overlay_byte_226de0], 1
.L287b4:
	test ebx, ebx
	je .L287c2
	cmp ebx, 32
	jbe .L287f6
	jmp .L28864
.L287c2:
	lea rcx, [rip + overlay_data_226d20]
	xor ebx, ebx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L287d0:
	mov rsi, rbx
	movzx edx, byte ptr [rcx]
	inc rbx
	add rcx, 6
	cmp rsi, 30
	ja .L287e7
	test dl, dl
	jne .L287d0
.L287e7:
	test dl, dl
	jne .L28864
	mov byte ptr [rcx - 6], 1
	mov dword ptr [rcx - 4], 4294967295
.L287f6:
	lea ecx, [rbx - 1]
	lea rcx, [rcx + 2*rcx]
	lea rdx, [rip + overlay_data_226d20]
	cmp byte ptr [rdx + 2*rcx], 0
	je .L28864
	lea rax, [rdx + 2*rcx]
	add rax, 2
	movzx esi, word ptr [rdx + 2*rcx + 2]
	cmp si, -1
	je .L28845
	movzx edi, word ptr [rip + overlay_short_226de2]
	mov r8, qword ptr [rip + overlay_long_226d08]
	movzx r9d, word ptr [rdx + 2*rcx + 4]
	imul r9, r9, 148
	mov word ptr [r8 + r9 + 4], di
	mov word ptr [rip + overlay_short_226de2], si
.L28845:
	mov word ptr [rdx + 2*rcx + 4], 65535
	mov word ptr [rax], 65535
	mov dword ptr [rip + overlay_int_226d10], ebx
	call get_current_routine_index
	mov dword ptr [rip + overlay_int_226d14], eax
	mov eax, ebx
.L28864:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size allocate_draw_recording_list, . - allocate_draw_recording_list
.endif

// Ends the recording of a draw list.
.ifndef FROM_C_close_draw_recording_list
	.section .text.close_draw_recording_list,"ax",@progbits
	.globl close_draw_recording_list
	.type close_draw_recording_list,@function
close_draw_recording_list:
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + overlay_int_226d10], 0
	pop rbp
	ret
	.size close_draw_recording_list, . - close_draw_recording_list
.endif

// Moves every command of a recorded list and its clips by two offsets.
.ifndef FROM_C_offset_recorded_draw_list
	.section .text.offset_recorded_draw_list,"ax",@progbits
	.globl offset_recorded_draw_list
	.type offset_recorded_draw_list,@function
offset_recorded_draw_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 208
	movaps xmmword ptr [rbp - 80], xmm1
	movaps xmmword ptr [rbp - 64], xmm0
	lea eax, [rdi - 1]
	cmp eax, 31
	ja .L28a5a
	mov eax, eax
	lea rax, [rax + 2*rax]
	lea rcx, [rip + overlay_data_226d20]
	cmp byte ptr [rcx + 2*rax], 0
	je .L28a5a
	cmp dword ptr [rip + overlay_int_226d10], edi
	je .L28a5a
	movzx ecx, word ptr [rcx + 2*rax + 2]
	cmp cx, -1
	je .L28a5a
	mov rax, qword ptr [rip + overlay_long_226d08]
	movaps xmm0, xmmword ptr [rbp - 64]
	unpcklps xmm0, xmmword ptr [rbp - 80]
	movaps xmmword ptr [rbp - 128], xmm0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L288f0:
	movzx ecx, cx
	imul r15, rcx, 148
	movzx ecx, word ptr [rax + r15]
	mov word ptr [rbp - 36], cx
	movzx ecx, byte ptr [rax + r15 + 2]
	mov byte ptr [rbp - 34], cl
	movzx r12d, byte ptr [rax + r15 + 3]
	movups xmm0, xmmword ptr [rax + r15 + 4]
	movaps xmmword ptr [rbp - 112], xmm0
	movups xmm0, xmmword ptr [rax + r15 + 16]
	movups xmmword ptr [rbp - 100], xmm0
	mov r14d, dword ptr [rax + r15 + 32]
	movups xmm0, xmmword ptr [rax + r15 + 52]
	movaps xmmword ptr [rbp - 224], xmm0
	movups xmm0, xmmword ptr [rax + r15 + 68]
	movaps xmmword ptr [rbp - 208], xmm0
	movups xmm0, xmmword ptr [rax + r15 + 84]
	movaps xmmword ptr [rbp - 192], xmm0
	movups xmm0, xmmword ptr [rax + r15 + 100]
	movaps xmmword ptr [rbp - 176], xmm0
	movups xmm0, xmmword ptr [rax + r15 + 116]
	movaps xmmword ptr [rbp - 160], xmm0
	movups xmm0, xmmword ptr [rax + r15 + 132]
	movaps xmmword ptr [rbp - 144], xmm0
	movups xmm0, xmmword ptr [rax + r15 + 36]
	movaps xmmword ptr [rbp - 240], xmm0
	mov edi, r14d
	call allocate_draw_command
	test rax, rax
	je .L28a5a
	mov rbx, rax
	movzx eax, word ptr [rax + 4]
	movzx ecx, byte ptr [rbx + 1]
	movzx edx, byte ptr [rbp - 34]
	mov byte ptr [rbx + 2], dl
	movzx edx, word ptr [rbp - 36]
	mov word ptr [rbx], dx
	mov byte ptr [rbx + 3], r12b
	movaps xmm0, xmmword ptr [rbp - 112]
	movups xmmword ptr [rbx + 4], xmm0
	movups xmm0, xmmword ptr [rbp - 100]
	movups xmmword ptr [rbx + 16], xmm0
	mov dword ptr [rbx + 32], r14d
	movaps xmm0, xmmword ptr [rbp - 240]
	movaps xmm1, xmmword ptr [rbp - 224]
	movaps xmm2, xmmword ptr [rbp - 208]
	movaps xmm3, xmmword ptr [rbp - 192]
	movups xmmword ptr [rbx + 36], xmm0
	movups xmmword ptr [rbx + 52], xmm1
	movups xmmword ptr [rbx + 68], xmm2
	movups xmmword ptr [rbx + 84], xmm3
	movaps xmm0, xmmword ptr [rbp - 176]
	movups xmmword ptr [rbx + 100], xmm0
	movaps xmm0, xmmword ptr [rbp - 160]
	movups xmmword ptr [rbx + 116], xmm0
	movaps xmm0, xmmword ptr [rbp - 144]
	movups xmmword ptr [rbx + 132], xmm0
	mov word ptr [rbx + 4], ax
	mov byte ptr [rbx + 1], cl
	movzx edi, r12b
	movaps xmm0, xmmword ptr [rbp - 64]
	movaps xmm1, xmmword ptr [rbp - 80]
	call offset_clip_shape
	mov byte ptr [rbx + 3], al
	movsd xmm0, qword ptr [rbx + 12]
	addps xmm0, xmmword ptr [rbp - 128]
	movlps qword ptr [rbx + 12], xmm0
	mov rax, qword ptr [rip + overlay_long_226d08]
	movzx ecx, word ptr [rax + r15 + 4]
	cmp cx, -1
	jne .L288f0
.L28a5a:
	add rsp, 208
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size offset_recorded_draw_list, . - offset_recorded_draw_list
.endif

// Checks a list number and frees it.
.ifndef FROM_C_free_draw_recording_list
	.section .text.free_draw_recording_list,"ax",@progbits
	.globl free_draw_recording_list
	.type free_draw_recording_list,@function
free_draw_recording_list:
	lea eax, [rdi - 1]
	cmp eax, 31
	.byte 0x77,0x72
	mov eax, eax
	lea rax, [rax + 2*rax]
	lea rcx, [rip + overlay_data_226d20]
	cmp byte ptr [rcx + 2*rax], 0
	.byte 0x74,0x5f
	.size free_draw_recording_list, . - free_draw_recording_list
.endif

// Returns the list's records to the free chain and marks it unused.
.ifndef FROM_C_return_draw_list_records
	.section .text.return_draw_list_records,"ax",@progbits
	.globl return_draw_list_records
	.type return_draw_list_records,@function
return_draw_list_records:
	push rbp
	mov rbp, rsp
	lea rdx, [rcx + 2*rax]
	movzx esi, word ptr [rcx + 2*rax + 2]
	cmp si, -1
	je .L28ac7
	movzx r8d, word ptr [rip + overlay_short_226de2]
	mov r9, qword ptr [rip + overlay_long_226d08]
	movzx r10d, word ptr [rcx + 2*rax + 4]
	imul r10, r10, 148
	mov word ptr [r9 + r10 + 4], r8w
	mov word ptr [rip + overlay_short_226de2], si
.L28ac7:
	mov word ptr [rcx + 2*rax + 4], 65535
	mov word ptr [rdx + 2], 65535
	mov byte ptr [rdx], 0
	cmp dword ptr [rip + overlay_int_226d10], edi
	jne .L28ae9
	mov dword ptr [rip + overlay_int_226d10], 0
.L28ae9:
	pop rbp
	.globl inside_28aea
inside_28aea:
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size return_draw_list_records, . - return_draw_list_records
.endif

// Tells whether a recorded list number is in use.
.ifndef FROM_C_is_draw_list_in_use
	.section .text.is_draw_list_in_use,"ax",@progbits
	.globl is_draw_list_in_use
	.type is_draw_list_in_use,@function
is_draw_list_in_use:
	push rbp
	mov rbp, rsp
	dec edi
	cmp edi, 31
	ja .L28b11
	mov eax, edi
	lea rax, [rax + 2*rax]
	lea rcx, [rip + overlay_data_226d20]
	cmp byte ptr [rcx + 2*rax], 0
	setne al
	pop rbp
	ret
.L28b11:
	xor eax, eax
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_draw_list_in_use, . - is_draw_list_in_use
.endif

// Converts each command of a recorded list and passes it to a callback.
.ifndef FROM_C_for_each_draw_list_command
	.section .text.for_each_draw_list_command,"ax",@progbits
	.globl for_each_draw_list_command
	.type for_each_draw_list_command,@function
for_each_draw_list_command:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 192
	movss dword ptr [rbp - 36], xmm0
	lea eax, [rdi - 1]
	cmp eax, 31
	ja .L28bbc
	mov eax, eax
	lea rax, [rax + 2*rax]
	lea rcx, [rip + overlay_data_226d20]
	cmp byte ptr [rcx + 2*rax], 0
	je .L28bbc
	cmp dword ptr [rip + overlay_int_226d10], edi
	je .L28bbc
	movzx eax, word ptr [rcx + 2*rax + 2]
	cmp ax, -1
	je .L28bbc
	mov rbx, rdx
	mov r14, rsi
	mov rdi, qword ptr [rip + overlay_long_226d08]
	lea r15, [rbp - 212]
	jmp .L28b93
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L28b80:
	mov rdi, qword ptr [rip + overlay_long_226d08]
	movzx eax, word ptr [rdi + r12 + 4]
	cmp ax, -1
	je .L28bbc
.L28b93:
	movzx eax, ax
	imul r12, rax, 148
	add rdi, r12
	movss xmm0, dword ptr [rbp - 36]
	mov rsi, r15
	call convert_draw_command
	test al, al
	je .L28b80
	mov rdi, r15
	mov rsi, rbx
	call r14
	jmp .L28b80
.L28bbc:
	add rsp, 192
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size for_each_draw_list_command, . - for_each_draw_list_command
.endif

// Turns a queued command into screen quad data by its type.
.ifndef FROM_C_convert_draw_command
	.section .text.convert_draw_command,"ax",@progbits
	.globl convert_draw_command
	.type convert_draw_command,@function
convert_draw_command:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rsi
	movss dword ptr [rbp - 48], xmm0
	mov r15, rdi
	mov edx, 176
	mov rdi, rsi
	xor esi, esi
	call memset
	movzx eax, byte ptr [r15]
	mov byte ptr [rbx], al
	mov eax, dword ptr [r15 + 32]
	bswap eax
	mov dword ptr [rbx + 28], eax
	movups xmm0, xmmword ptr [r15 + 12]
	movups xmmword ptr [rbx + 8], xmm0
	movzx eax, byte ptr [r15]
	mov r13b, 1
	cmp eax, 2
	je .L28c7c
	cmp eax, 1
	je .L28c3c
	test eax, eax
	jne .L28e12
	movss xmm0, dword ptr [r15 + 28]
	movss dword ptr [rbx + 24], xmm0
	jmp .L28e12
.L28c3c:
	mov edi, dword ptr [r15 + 8]
	call is_registered_font_id
	xor r12d, r12d
	test al, al
	je .L28c50
	mov r12d, dword ptr [r15 + 8]
.L28c50:
	mov byte ptr [rbx + 36], r12b
	movss xmm0, dword ptr [r15 + 24]
	test r12d, r12d
	je .L28cf9
	lea r14, [rbx + 32]
	movss dword ptr [rbx + 32], xmm0
	cmp byte ptr [r15 + 2], 0
	jne .L28d25
	jmp .L28df2
.L28c7c:
	mov word ptr [rbp - 44], 0
	mov word ptr [rbp - 42], 0
	mov edi, dword ptr [r15 + 8]
	lea rsi, [rbp - 44]
	lea rdx, [rbp - 42]
	call get_packed_texture_size
	test al, al
	je .L28cf1
	mov edi, dword ptr [r15 + 8]
	mov dword ptr [rbx + 40], edi
	call strip_packed_texture_flag
	mov edi, eax
	call is_overlay_texture_id
	movzx ecx, byte ptr [r15 + 2]
	test al, al
	je .L28d71
	cmp cl, 1
	jne .L28e24
	lea rsi, [r15 + 36]
	lea r14, [rbp - 72]
	mov edx, 20
	mov rdi, r14
	call memcpy_import
	lea rdi, [rbx + 64]
	mov edx, 20
	mov rsi, r14
	call memcpy_import
	jmp .L28e39
.L28cf1:
	xor r13d, r13d
	jmp .L28e12
.L28cf9:
	call convert_height_to_text_size
	lea r14, [rbx + 32]
	movss dword ptr [rbx + 32], xmm0
	call convert_text_size_to_height
	movss xmm1, dword ptr [rbx + 12]
	subss xmm1, xmm0
	movss dword ptr [rbx + 12], xmm1
	cmp byte ptr [r15 + 2], 0
	je .L28df2
.L28d25:
	lea r13, [r15 + 36]
	movss xmm0, dword ptr [r14]
	movss dword ptr [rbp - 52], xmm0
	call get_screen_size
	test r12d, r12d
	je .L28dae
	mov r14, rax
	shr rax, 32
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	movss xmm0, dword ptr [rbp - 52]
	mulss xmm0, xmm1
	mov edi, r12d
	mov rsi, r13
	call measure_font_text_width
	mov eax, r14d
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	divss xmm0, xmm1
	jmp .L28dc0
.L28d71:
	cmp cl, 1
	jne .L28e55
	lea rsi, [r15 + 36]
	lea rdi, [rbp - 72]
	mov edx, 20
	call memcpy_import
	movss xmm1, dword ptr [r15 + 20]
	movss xmm0, dword ptr [r15 + 24]
	xorps xmm2, xmm2
	ucomiss xmm0, xmm2
	jbe .L28e88
	movsd xmm2, qword ptr [rbp - 64]
	jmp .L28ea1
.L28dae:
	mov rdi, r13
	movss xmm0, dword ptr [rbp - 52]
	movss xmm1, dword ptr [rbp - 48]
	call measure_builtin_text_width
.L28dc0:
	movzx eax, byte ptr [r15 + 2]
	cmp eax, 2
	mov r13b, 1
	je .L28de1
	cmp eax, 1
	jne .L28df2
	mulss xmm0, dword ptr [rip + int_16c744]
	addss xmm0, dword ptr [rbx + 8]
	jmp .L28ded
.L28de1:
	movss xmm1, dword ptr [rbx + 8]
	subss xmm1, xmm0
	movaps xmm0, xmm1
.L28ded:
	movss dword ptr [rbx + 8], xmm0
.L28df2:
	mov qword ptr [rbx + 16], 0
	add rbx, 64
	add r15, 36
	mov edx, 112
	mov rdi, rbx
	mov rsi, r15
	call memcpy_import
.L28e12:
	mov eax, r13d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L28e24:
	movzx eax, word ptr [rbp - 44]
	movd xmm0, eax
	pinsrw xmm0, word ptr [rbp - 42], 2
	cvtdq2ps xmm0, xmm0
	movlps qword ptr [rbp - 64], xmm0
.L28e39:
	xorps xmm0, xmm0
	ucomiss xmm0, dword ptr [r15 + 24]
	jb .L28e12
	movss xmm0, dword ptr [r15 + 20]
	mulss xmm0, dword ptr [rbp - 60]
	divss xmm0, dword ptr [rbp - 64]
	jmp .L28e7c
.L28e55:
	xorps xmm0, xmm0
	ucomiss xmm0, dword ptr [r15 + 24]
	jb .L28e12
	movzx eax, word ptr [rbp - 42]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movzx eax, word ptr [rbp - 44]
	cvtsi2ss xmm1, eax
	mulss xmm0, dword ptr [r15 + 20]
	divss xmm0, xmm1
.L28e7c:
	mulss xmm0, dword ptr [rbp - 48]
	movss dword ptr [rbx + 20], xmm0
	jmp .L28e12
.L28e88:
	movsd xmm2, qword ptr [rbp - 64]
	movaps xmm0, xmm2
	shufps xmm0, xmm2, 85
	mulss xmm0, xmm1
	divss xmm0, xmm2
	mulss xmm0, dword ptr [rbp - 48]
.L28ea1:
	mov byte ptr [rbx + 44], 1
	movsd xmm3, qword ptr [r15 + 12]
	unpcklps xmm1, xmm0
	addps xmm1, xmm3
	movlhps xmm3, xmm1
	movups xmmword ptr [rbx + 48], xmm3
	movups xmm1, xmmword ptr [r15 + 20]
	movlhps xmm0, xmm1
	shufps xmm0, xmm1, 226
	divps xmm0, xmm2
	movsd xmm1, qword ptr [r15 + 12]
	movsd xmm2, qword ptr [rbp - 72]
	mulps xmm2, xmm0
	subps xmm1, xmm2
	movlps qword ptr [rbx + 8], xmm1
	movzx eax, word ptr [rbp - 44]
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	mulss xmm1, xmm0
	movss dword ptr [rbx + 16], xmm1
	movzx eax, word ptr [rbp - 42]
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	shufps xmm0, xmm0, 85
	mulss xmm0, xmm1
	movss dword ptr [rbx + 20], xmm0
	jmp .L28e12
	nop dword ptr [rax]
	.size convert_draw_command, . - convert_draw_command
.endif

// Clears the draw list counters.
.ifndef FROM_C_reset_overlay_draw_lists
	.section .text.reset_overlay_draw_lists,"ax",@progbits
	.globl reset_overlay_draw_lists
	.type reset_overlay_draw_lists,@function
reset_overlay_draw_lists:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + overlay_long_226cf8]
	mov qword ptr [rax + 325600], 0
	mov rax, qword ptr [rip + overlay_long_226cf0]
	mov qword ptr [rax + 325600], 0
	call reset_clip_shapes
	call reset_draw_batch_counter
	mov dword ptr [rip + overlay_int_226d10], 0
	mov byte ptr [rip + overlay_byte_226de0], 0
	lea rdi, [rip + overlay_data_226d20]
	mov edx, 192
	xor esi, esi
	pop rbp
	jmp memset
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_overlay_draw_lists, . - reset_overlay_draw_lists
.endif

// Sends one queued command to the matching game drawing routine.
.ifndef FROM_C_replay_draw_command
	.section .text.replay_draw_command,"ax",@progbits
	.globl replay_draw_command
	.type replay_draw_command,@function
replay_draw_command:
	push rbp
	mov rbp, rsp
	mov rcx, rdi
	movzx eax, byte ptr [rdi]
	cmp eax, 1
	je .L28faa
	cmp eax, 2
	jne .L28fcf
	mov edi, dword ptr [rcx + 40]
	movss xmm0, dword ptr [rcx + 8]
	movss xmm1, dword ptr [rcx + 12]
	movss xmm2, dword ptr [rcx + 16]
	movss xmm3, dword ptr [rcx + 20]
	mov esi, dword ptr [rcx + 28]
	add rcx, 64
	xor edx, edx
	pop rbp
	jmp queue_picture
.L28faa:
	lea rdi, [rcx + 64]
	movss xmm0, dword ptr [rcx + 8]
	movss xmm1, dword ptr [rcx + 12]
	movss xmm2, dword ptr [rcx + 32]
	mov esi, dword ptr [rcx + 28]
	movzx ecx, byte ptr [rcx + 36]
	xor edx, edx
	xor r8d, r8d
	pop rbp
	jmp queue_text
.L28fcf:
	movss xmm0, dword ptr [rcx + 8]
	movss xmm1, dword ptr [rcx + 12]
	movss xmm2, dword ptr [rcx + 16]
	movss xmm3, dword ptr [rcx + 20]
	mov edi, dword ptr [rcx + 28]
	movss xmm4, dword ptr [rcx + 24]
	xor esi, esi
	pop rbp
	jmp queue_rectangle
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size replay_draw_command, . - replay_draw_command
.endif

// Allocates the draw command buffers and flags a failure.
.ifndef FROM_C_allocate_overlay_draw_lists
	.section .text.allocate_overlay_draw_lists,"ax",@progbits
	.globl allocate_overlay_draw_lists
	.type allocate_overlay_draw_lists,@function
allocate_overlay_draw_lists:
	push rbp
	mov rbp, rsp
	mov edi, 325608
	call malloc
	mov qword ptr [rip + overlay_long_226cf0], rax
	test rax, rax
	je .L2902b
	mov edx, 325608
	mov rdi, rax
	xor esi, esi
	call memset
	jmp .L29032
.L2902b:
	mov byte ptr [rip + byte_2056c1], 1
.L29032:
	mov edi, 325608
	call malloc
	mov qword ptr [rip + overlay_long_226cf8], rax
	test rax, rax
	je .L29059
	mov edx, 325608
	mov rdi, rax
	xor esi, esi
	call memset
	jmp .L29060
.L29059:
	mov byte ptr [rip + byte_2056c1], 1
.L29060:
	mov edi, 325608
	call malloc
	mov qword ptr [rip + overlay_long_226d00], rax
	test rax, rax
	je .L29087
	mov edx, 325608
	mov rdi, rax
	xor esi, esi
	call memset
	jmp .L2908e
.L29087:
	mov byte ptr [rip + byte_2056c1], 1
.L2908e:
	mov edi, 56832
	call malloc
	mov qword ptr [rip + overlay_long_226d08], rax
	test rax, rax
	je .L290b4
	mov edx, 56832
	mov rdi, rax
	xor esi, esi
	pop rbp
	jmp memset
.L290b4:
	mov byte ptr [rip + byte_2056c1], 1
	pop rbp
	ret
	int3
	int3
	int3
	.size allocate_overlay_draw_lists, . - allocate_overlay_draw_lists
.endif

// Builds vertex batches from the queued commands, grouped by texture.
.ifndef FROM_C_build_overlay_draw_batches
	.section .text.build_overlay_draw_batches,"ax",@progbits
	.globl build_overlay_draw_batches
	.type build_overlay_draw_batches,@function
build_overlay_draw_batches:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r15, rdi
	mov eax, dword ptr [rip + overlay_int_226df8]
	inc eax
	mov dword ptr [rip + overlay_int_226df8], eax
	mov r10, qword ptr [rdi + 325600]
	mov rcx, qword ptr [rip + overlay_long_226df0]
	xor edx, edx
	pcmpeqd xmm0, xmm0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L29100:
	movdqu xmmword ptr [rcx + 2*rdx + 422464], xmm0
	movdqu xmmword ptr [rcx + 2*rdx + 422480], xmm0
	movdqu xmmword ptr [rcx + 2*rdx + 422496], xmm0
	movdqu xmmword ptr [rcx + 2*rdx + 422512], xmm0
	movdqu xmmword ptr [rcx + 2*rdx + 422528], xmm0
	movdqu xmmword ptr [rcx + 2*rdx + 422544], xmm0
	movdqu xmmword ptr [rcx + 2*rdx + 422560], xmm0
	movdqu xmmword ptr [rcx + 2*rdx + 422576], xmm0
	add rdx, 64
	cmp rdx, 2048
	jne .L29100
	mov edx, 152
	xor r9d, r9d
	jmp .L291a3
	nop
.L29160:
	mov rdi, qword ptr [rcx + rdx]
	mov r8, rdi
	shr r8, 32
	xor r8d, edi
	and r8d, 2047
	movzx edi, word ptr [rcx + 2*r8 + 422464]
	mov word ptr [rcx + 2*r9 + 426560], di
	mov word ptr [rcx + 2*r8 + 422464], r9w
.L29190:
	inc r9
	add rdx, 184
	cmp r9, 2296
	je .L291bf
.L291a3:
	cmp byte ptr [rcx + rdx + 19], 0
	je .L29190
	mov edi, esi
	sub edi, dword ptr [rcx + rdx + 8]
	cmp edi, 351
	jb .L29160
	mov byte ptr [rcx + rdx + 19], 0
	jmp .L29190
.L291bf:
	mov dword ptr [rbp - 44], esi
	test r10, r10
	mov qword ptr [rbp - 104], r15
	mov qword ptr [rbp - 80], r10
	je .L29777
	lea rcx, [r15 + 1]
	lea rdx, [rip + overlay_data_226e00]
	mov rsi, r10
	jmp .L291fc
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L291f0:
	add rcx, 148
	dec rsi
	je .L29220
.L291fc:
	movzx edi, byte ptr [rcx]
	test dil, dil
	js .L291f0
	and edi, 15
	mov r8d, edi
	cmp dword ptr [rdx + 4*r8], eax
	je .L291f0
	mov dword ptr [rdx + 4*rdi], eax
	lea r8, [rip + overlay_data_226e40]
	inc dword ptr [r8 + 4*rdi]
	jmp .L291f0
.L29220:
	movabs r9, 1099511628211
	lea rcx, [r15 + 37]
	xor r8d, r8d
	xor r14d, r14d
	jmp .L292cb
.L29239:
	mov esi, dword ptr [rbp - 44]
	sub esi, dword ptr [rax + rcx + 160]
	cmp esi, 351
	setb byte ptr [rax + rcx + 172]
	mov byte ptr [rax + rcx + 170], 0
	movzx esi, byte ptr [r11]
	and esi, 15
	lea rdi, [rip + overlay_data_226e40]
	mov esi, dword ptr [rdi + 4*rsi]
	sub esi, dword ptr [rax + rcx + 176]
	cmp esi, 2
	setae byte ptr [rax + rcx + 173]
.L2927c:
	lea rsi, [rax + rcx]
	add rsi, 164
	mov edi, dword ptr [rbp - 44]
	mov dword ptr [rax + rcx + 160], edi
	mov dword ptr [rsi], edx
	mov word ptr [rax + rcx + 168], r8w
	movzx edx, byte ptr [r11]
	and edx, 15
	lea rsi, [rip + overlay_data_226e40]
	mov edx, dword ptr [rsi + 4*rdx]
	mov dword ptr [rax + rcx + 176], edx
.L292b4:
	mov rcx, qword ptr [rbp - 72]
.L292b8:
	inc r8
	add rcx, 148
	cmp r8, r10
	je .L29777
.L292cb:
	imul r13, r8, 148
	movzx eax, byte ptr [r15 + r13 + 1]
	test al, al
	js .L292b8
	mov qword ptr [rbp - 96], r8
	mov qword ptr [rbp - 72], rcx
	mov r12, r15
	movzx r15d, byte ptr [r15 + r13]
	shl r15d, 8
	or r15, rax
	movabs rax, -3750763034362895579
	xor r15, rax
	imul r15, r9
	movss xmm0, dword ptr [r12 + r13 + 12]
	movss xmm1, dword ptr [r12 + r13 + 16]
	movss dword ptr [rbp - 60], xmm0
	movss dword ptr [rbp - 56], xmm1
	mov edx, 4
	lea rdi, [rbp - 52]
	lea rsi, [rbp - 60]
	mov qword ptr [rbp - 88], r13
	mov r13, r9
	call memcpy_import
	mov edx, 4
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 56]
	call memcpy_import
	mov eax, dword ptr [rbp - 52]
	mov ebx, dword ptr [rbp - 48]
	shl rax, 32
	or rbx, rax
	xor rbx, r15
	mov r15, r12
	imul rbx, r13
	mov rax, qword ptr [rbp - 88]
	movd xmm0, dword ptr [r12 + rax + 20]
	mov rax, qword ptr [rbp - 88]
	movss xmm1, dword ptr [r12 + rax + 24]
	movd dword ptr [rbp - 60], xmm0
	movss dword ptr [rbp - 56], xmm1
	mov edx, 4
	lea rdi, [rbp - 52]
	lea rsi, [rbp - 60]
	call memcpy_import
	mov edx, 4
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 56]
	call memcpy_import
	mov rsi, qword ptr [rbp - 88]
	mov eax, dword ptr [rbp - 52]
	mov ecx, dword ptr [rbp - 48]
	shl rax, 32
	or rcx, rax
	xor rcx, rbx
	imul rcx, r13
	mov eax, dword ptr [r12 + rsi + 32]
	xor rax, rcx
	imul rax, r13
	mov rbx, rax
	shr rbx, 29
	xor rbx, rax
	movzx eax, byte ptr [r12 + rsi]
	cmp eax, 1
	je .L294e0
	cmp eax, 2
	jne .L29530
	mov eax, dword ptr [r15 + rsi + 8]
	xor rbx, rax
	imul rbx, r13
	cmp byte ptr [r15 + rsi + 2], 0
	je .L29582
	movzx eax, byte ptr [r15 + rsi + 36]
	xor rbx, rax
	imul rbx, r13
	movzx eax, byte ptr [r15 + rsi + 37]
	xor rax, rbx
	imul rax, r13
	movzx ecx, byte ptr [r15 + rsi + 38]
	xor rcx, rax
	imul rcx, r13
	movzx eax, byte ptr [r15 + rsi + 39]
	xor rax, rcx
	imul rax, r13
	movzx ecx, byte ptr [r15 + rsi + 40]
	xor rcx, rax
	imul rcx, r13
	movzx eax, byte ptr [r15 + rsi + 41]
	xor rax, rcx
	imul rax, r13
	movzx ecx, byte ptr [r15 + rsi + 42]
	xor rcx, rax
	imul rcx, r13
	movzx eax, byte ptr [r15 + rsi + 43]
	xor rax, rcx
	imul rax, r13
	movzx ecx, byte ptr [r15 + rsi + 44]
	xor rcx, rax
	imul rcx, r13
	movzx eax, byte ptr [r15 + rsi + 45]
	xor rax, rcx
	imul rax, r13
	movzx ecx, byte ptr [r15 + rsi + 46]
	xor rcx, rax
	imul rcx, r13
	movzx eax, byte ptr [r15 + rsi + 47]
	xor rax, rcx
	imul rax, r13
	movzx ecx, byte ptr [r15 + rsi + 48]
	xor rcx, rax
	imul rcx, r13
	movzx eax, byte ptr [r15 + rsi + 49]
	xor rax, rcx
	imul rax, r13
	movzx ecx, byte ptr [r15 + rsi + 50]
	xor rcx, rax
	imul rcx, r13
	movzx ebx, byte ptr [r15 + rsi + 51]
	xor rbx, rcx
	imul rbx, r13
	jmp .L29582
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L294e0:
	movzx eax, byte ptr [r15 + rsi + 2]
	xor rbx, rax
	mov rcx, rbx
	imul rcx, r13
	movzx edx, byte ptr [r15 + rsi + 36]
	test dl, dl
	je .L2957f
	mov rax, qword ptr [rbp - 72]
	mov r10, qword ptr [rbp - 80]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L29510:
	movzx ebx, dl
	xor rbx, rcx
	imul rbx, r13
	movzx edx, byte ptr [rax]
	inc rax
	mov rcx, rbx
	test dl, dl
	jne .L29510
	jmp .L29586
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L29530:
	movd xmm0, dword ptr [r15 + rsi + 28]
	movd dword ptr [rbp - 60], xmm0
	mov dword ptr [rbp - 56], 0
	mov edx, 4
	lea rdi, [rbp - 52]
	lea rsi, [rbp - 60]
	call memcpy_import
	mov edx, 4
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 56]
	call memcpy_import
	mov rsi, qword ptr [rbp - 88]
	mov eax, dword ptr [rbp - 52]
	mov ecx, dword ptr [rbp - 48]
	shl rax, 32
	or rcx, rax
	xor rcx, rbx
	imul rcx, r13
.L2957f:
	mov rbx, rcx
.L29582:
	mov r10, qword ptr [rbp - 80]
.L29586:
	lea r11, [r15 + rsi]
	inc r11
	mov rax, qword ptr [rip + overlay_long_226df0]
	mov r12, rbx
	shr r12, 32
	xor r12d, ebx
	and r12d, 2047
	movzx ecx, word ptr [rax + 2*r12 + 422464]
	cmp cx, -1
	je .L295e6
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L295c0:
	movzx edx, cx
	imul rcx, rdx, 184
	cmp qword ptr [rax + rcx + 152], rbx
	je .L296fd
	movzx ecx, word ptr [rax + 2*rdx + 426560]
	cmp cx, -1
	jne .L295c0
.L295e6:
	add rsi, r15
	cmp r14, 2297
	mov ecx, 2296
	cmovae rcx, r14
	imul rdx, r14, 184
	add rax, rdx
	add rax, -184
	mov r13, rax
	.byte 0x0f,0x1f,0x40,0x00
.L29610:
	cmp r14, 2295
	ja .L296f0
	inc r14
	add r13, 184
	lea r15, [rax + 184]
	cmp byte ptr [rax + 355], 0
	mov rax, r15
	jne .L29610
	mov edx, 148
	mov rdi, r15
	mov qword ptr [rbp - 88], r11
	call memcpy_import
	mov qword ptr [r15 + 152], rbx
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [r15 + 160], eax
	mov eax, dword ptr [rip + overlay_int_226df8]
	mov dword ptr [r15 + 164], eax
	mov r8, qword ptr [rbp - 96]
	mov word ptr [r15 + 168], r8w
	mov rax, qword ptr [rbp - 88]
	movzx eax, byte ptr [rax]
	and eax, 15
	lea rcx, [rip + overlay_data_226e40]
	mov eax, dword ptr [rcx + 4*rax]
	mov dword ptr [r15 + 176], eax
	mov dword ptr [r15 + 170], 256
	mov rax, qword ptr [rip + overlay_long_226df0]
	sub r13, rax
	sar r13, 3
	movabs rcx, -3208129404123400281
	imul r13, rcx
	movzx ecx, word ptr [rax + 2*r12 + 422464]
	movzx edx, r13w
	mov word ptr [rax + 2*rdx + 426560], cx
	mov word ptr [rax + 2*r12 + 422464], r13w
	mov r15, qword ptr [rbp - 104]
	mov r10, qword ptr [rbp - 80]
	movabs r9, 1099511628211
	jmp .L292b4
	.byte 0x0f,0x1f,0x40,0x00
.L296f0:
	mov r14, rcx
	mov r15, qword ptr [rbp - 104]
	mov r10, qword ptr [rbp - 80]
	jmp .L2970e
.L296fd:
	mov esi, dword ptr [rax + rcx + 164]
	mov edx, dword ptr [rip + overlay_int_226df8]
	cmp esi, edx
	jne .L29725
.L2970e:
	movabs r9, 1099511628211
	mov rcx, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 96]
	jmp .L292b8
.L29725:
	inc esi
	cmp esi, edx
	movabs r9, 1099511628211
	mov r8, qword ptr [rbp - 96]
	jne .L29239
	movzx esi, byte ptr [rax + rcx + 170]
	cmp sil, 3
	ja .L2927c
	lea rdi, [rax + rcx]
	add rdi, 170
	inc sil
	mov byte ptr [rdi], sil
	cmp sil, 4
	jne .L2927c
	mov byte ptr [rax + rcx + 172], 0
	jmp .L2927c
.L29777:
	mov r9, r15
	lea r11, [r15 + 36]
	mov rdi, r10
	neg rdi
	xor r15d, r15d
	lea r14, [rip + overlay_data_226e00]
	lea r12, [rip + overlay_data_226e80]
	movss xmm4, dword ptr [rip + int_16c7c4]
	movss xmm5, dword ptr [rip + overlay_int_16c5a4]
	xor r13d, r13d
	mov r8d, dword ptr [rbp - 44]
	mov qword ptr [rbp - 72], rdi
	jmp .L297d0
.L297b2:
	mov r13d, 1
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L297c0:
	inc r15
	cmp r15, 2296
	je .L29a48
.L297d0:
	mov rax, qword ptr [rip + overlay_long_226df0]
	imul rcx, r15, 184
	cmp byte ptr [rax + rcx + 171], 0
	je .L297c0
	cmp byte ptr [rax + rcx + 172], 0
	je .L297c0
	lea rbx, [rax + rcx]
	cmp byte ptr [rax + rcx + 173], 0
	mov edx, dword ptr [rip + overlay_int_226df8]
	jne .L29813
	movzx esi, byte ptr [rbx + 1]
	and esi, 15
	cmp dword ptr [r14 + 4*rsi], edx
	je .L297c0
.L29813:
	cmp dword ptr [rax + rcx + 164], edx
	je .L297c0
	mov edx, r8d
	sub edx, dword ptr [rax + rcx + 160]
	cmp edx, 350
	ja .L297c0
	test r10, r10
	je .L299df
	mov qword ptr [rbp - 88], r13
	lea rdx, [rbx + 36]
	mov r14b, 1
	mov r13d, 1
	mov r12, r11
	jmp .L29882
.L2984d:
	mov eax, dword ptr [r12 - 28]
	cmp eax, dword ptr [rbx + 8]
	je .L299bb
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L29860:
	cmp r13, r10
	setb r14b
	add r12, 148
	lea rax, [rdi + r13]
	inc rax
	inc r13
	cmp rax, 1
	je .L299bb
.L29882:
	movzx eax, byte ptr [r12 - 36]
	cmp al, byte ptr [rbx]
	jne .L29860
	movzx ecx, byte ptr [r12 - 35]
	cmp cl, byte ptr [rbx + 1]
	jne .L29860
	movss xmm1, dword ptr [r12 - 24]
	movss xmm0, dword ptr [rbx + 12]
	ucomiss xmm1, xmm0
	jne .L298bd
	jp .L298bd
	movss xmm2, dword ptr [r12 - 20]
	ucomiss xmm2, dword ptr [rbx + 16]
	jne .L298bd
	jnp .L299bb
.L298bd:
	movaps xmm2, xmm1
	subss xmm2, xmm0
	movaps xmm3, xmm0
	subss xmm3, xmm1
	cmpltss xmm0, xmm1
	andps xmm2, xmm0
	andnps xmm0, xmm3
	orps xmm0, xmm2
	ucomiss xmm0, xmm4
	ja .L29860
	movss xmm0, dword ptr [r12 - 20]
	movss xmm1, dword ptr [rbx + 16]
	movaps xmm2, xmm0
	subss xmm2, xmm1
	movaps xmm3, xmm1
	subss xmm3, xmm0
	cmpltss xmm1, xmm0
	andps xmm2, xmm1
	andnps xmm1, xmm3
	orps xmm1, xmm2
	ucomiss xmm1, xmm4
	ja .L29860
	movss xmm0, dword ptr [r12 - 16]
	movss xmm1, dword ptr [rbx + 20]
	movaps xmm2, xmm0
	subss xmm2, xmm1
	movaps xmm3, xmm1
	subss xmm3, xmm0
	cmpltss xmm1, xmm0
	andps xmm2, xmm1
	andnps xmm1, xmm3
	orps xmm1, xmm2
	ucomiss xmm1, xmm5
	ja .L29860
	movss xmm0, dword ptr [r12 - 12]
	movss xmm1, dword ptr [rbx + 24]
	movaps xmm2, xmm0
	subss xmm2, xmm1
	movaps xmm3, xmm1
	subss xmm3, xmm0
	cmpltss xmm1, xmm0
	andps xmm2, xmm1
	andnps xmm1, xmm3
	orps xmm1, xmm2
	ucomiss xmm1, xmm5
	ja .L29860
	cmp eax, 2
	je .L2984d
	cmp eax, 1
	jne .L299bb
	mov rdi, r12
	mov qword ptr [rbp - 96], rdx
	mov rsi, qword ptr [rbp - 96]
	mov qword ptr [rbp - 112], r11
	call strcmp
	mov rdx, qword ptr [rbp - 96]
	movss xmm5, dword ptr [rip + overlay_int_16c5a4]
	movss xmm4, dword ptr [rip + int_16c7c4]
	mov rdi, qword ptr [rbp - 72]
	mov r11, qword ptr [rbp - 112]
	mov r10, qword ptr [rbp - 80]
	test eax, eax
	jne .L29860
.L299bb:
	test r14b, 1
	mov r9, qword ptr [rbp - 104]
	mov r8d, dword ptr [rbp - 44]
	lea r12, [rip + overlay_data_226e80]
	mov r13, qword ptr [rbp - 88]
	lea r14, [rip + overlay_data_226e00]
	jne .L297c0
.L299df:
	mov word ptr [r12 + 2*r13], r15w
	test r13, r13
	je .L297b2
	lea rax, [r13 + 1]
	mov rcx, qword ptr [rip + overlay_long_226df0]
	movzx edx, r15w
	imul rdx, rdx, 184
	movzx edx, word ptr [rcx + rdx + 168]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L29a10:
	movzx esi, word ptr [r12 + 2*r13 - 2]
	imul rdi, rsi, 184
	cmp word ptr [rcx + rdi + 168], dx
	jbe .L29a3c
	mov rdi, r13
	dec rdi
	mov word ptr [r12 + 2*rdi], r15w
	mov word ptr [r12 + 2*r13], si
	mov r13, rdi
	jne .L29a10
.L29a3c:
	mov r13, rax
	mov rdi, qword ptr [rbp - 72]
	jmp .L297c0
.L29a48:
	test r13, r13
	je .L29ab9
	mov r15, r9
	mov rax, qword ptr [r9 + 325600]
	cmp rax, 2199
	ja .L29ab9
	mov ebx, 1
	mov r14, qword ptr [rip + overlay_long_226df0]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L29a70:
	movzx ecx, word ptr [r12]
	imul rsi, rcx, 184
	add rsi, r14
	lea rcx, [rax + 1]
	mov qword ptr [r15 + 325600], rcx
	imul rdi, rax, 148
	add rdi, r15
	mov edx, 148
	call memcpy_import
	cmp rbx, r13
	jae .L29ab9
	inc rbx
	add r12, 2
	mov rax, qword ptr [r15 + 325600]
	cmp rax, 2200
	jb .L29a70
.L29ab9:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size build_overlay_draw_batches, . - build_overlay_draw_batches
.endif

// Sets the batch counter to zero.
.ifndef FROM_C_reset_draw_batch_counter
	.section .text.reset_draw_batch_counter,"ax",@progbits
	.globl reset_draw_batch_counter
	.type reset_draw_batch_counter,@function
reset_draw_batch_counter:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rip + overlay_long_226df0]
	mov edx, 431152
	xor esi, esi
	call memset
	mov dword ptr [rip + overlay_int_226df8], 0
	lea rdi, [rip + overlay_data_226e40]
	mov edx, 64
	xor esi, esi
	call memset
	lea rdi, [rip + overlay_data_226e00]
	mov edx, 64
	xor esi, esi
	pop rbp
	jmp memset
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_draw_batch_counter, . - reset_draw_batch_counter
.endif

// Allocates the batch vertex buffer and flags a failure.
.ifndef FROM_C_allocate_draw_vertex_buffer
	.section .text.allocate_draw_vertex_buffer,"ax",@progbits
	.globl allocate_draw_vertex_buffer
	.type allocate_draw_vertex_buffer,@function
allocate_draw_vertex_buffer:
	push rbp
	mov rbp, rsp
	mov edi, 431152
	call malloc
	mov qword ptr [rip + overlay_long_226df0], rax
	test rax, rax
	je .L29b4a
	mov edx, 431152
	mov rdi, rax
	xor esi, esi
	pop rbp
	jmp memset
.L29b4a:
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
	.size allocate_draw_vertex_buffer, . - allocate_draw_vertex_buffer
.endif

// Unsure: stores a value after a stack check.
.ifndef FROM_C_set_blip_cover_callback
	.section .text.set_blip_cover_callback,"ax",@progbits
	.globl set_blip_cover_callback
	.type set_blip_cover_callback,@function
set_blip_cover_callback:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	lea rdi, [rip + long_229200]
	mov edx, 64
	pop rbp
	jmp memcpy_import
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size set_blip_cover_callback, . - set_blip_cover_callback
.endif

// Exported wrapper that opens a recorded draw list.
.ifndef FROM_C_export_begin_draw_list
	.section .text.export_begin_draw_list,"ax",@progbits
	.globl export_begin_draw_list
	.type export_begin_draw_list,@function
export_begin_draw_list:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp open_draw_recording_list
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_begin_draw_list, . - export_begin_draw_list
.endif

// Exported wrapper for ending a recorded draw list.
.ifndef FROM_C_export_end_draw_list
	.section .text.export_end_draw_list,"ax",@progbits
	.globl export_end_draw_list
	.type export_end_draw_list,@function
export_end_draw_list:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp close_draw_recording_list
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_end_draw_list, . - export_end_draw_list
.endif

// Exported wrapper that moves a recorded draw list.
.ifndef FROM_C_export_offset_draw_list
	.section .text.export_offset_draw_list,"ax",@progbits
	.globl export_offset_draw_list
	.type export_offset_draw_list,@function
export_offset_draw_list:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp offset_recorded_draw_list
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_offset_draw_list, . - export_offset_draw_list
.endif

// Exported wrapper that frees a recorded draw list.
.ifndef FROM_C_export_free_draw_list
	.section .text.export_free_draw_list,"ax",@progbits
	.globl export_free_draw_list
	.type export_free_draw_list,@function
export_free_draw_list:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp free_draw_recording_list
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_free_draw_list, . - export_free_draw_list
.endif

// Selects the recorded draw list shown on the phone after checking it.
.ifndef FROM_C_set_phone_draw_list
	.section .text.set_phone_draw_list,"ax",@progbits
	.globl set_phone_draw_list
	.type set_phone_draw_list,@function
set_phone_draw_list:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	test edi, edi
	je .L30f77
	mov edi, ebx
	call is_draw_list_in_use
	test al, al
	je .L30f86
.L30f77:
	call is_phone_open
	mov dword ptr [rip + overlay_int_22bb40], ebx
	mov al, 1
	jmp .L30f88
.L30f86:
	xor eax, eax
.L30f88:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	nop
	.size set_phone_draw_list, . - set_phone_draw_list
.endif

// Composes the phone's recorded list and overlay into the phone's texture and logs it.
.ifndef FROM_C_draw_onto_phone_screen
	.section .text.draw_onto_phone_screen,"ax",@progbits
	.globl draw_onto_phone_screen
	.type draw_onto_phone_screen,@function
draw_onto_phone_screen:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	call compose_overlay_into_texture
	mov r12d, eax
	mov edi, dword ptr [rip + overlay_int_22bb40]
	test edi, edi
	je .L3135f
	call is_draw_list_in_use
	mov ebx, eax
	jmp .L31361
.L3135f:
	xor ebx, ebx
.L31361:
	mov eax, r12d
	or al, bl
	cmp al, 1
	jne .L31445
	call is_phone_open
	test al, al
	je .L31445
	call install_sprite_hooks
	cmp dword ptr [rip + overlay_int_1be994], 0
	sete r14b
	and r14b, al
	mov dword ptr [rbp - 200], 0
	mov qword ptr [rbp - 208], 0
	lea rdi, [rip + match_phone_screen_texture]
	lea rsi, [rbp - 208]
	call enumerate_game_textures
	mov r13, qword ptr [rbp - 208]
	movzx eax, byte ptr [rbp - 200]
	mov qword ptr [rbp - 80], r13
	mov byte ptr [rbp - 72], al
	mov r15, r13
	shr r15, 32
	mov rcx, r13
	shr rcx, 48
	mov qword ptr [rbp - 48], rcx
	cmp qword ptr [rip + long_22bb38], 0
	je .L314a2
	cmp dword ptr [rip + long_22bb48], r13d
	jne .L31401
	cmp byte ptr [rip + overlay_byte_22bb58], 0
	jne .L314a2
.L31401:
	test r13d, r13d
	je .L3145d
	movzx r8d, r15w
	test al, al
	lea rax, [rip + aBySize]
	lea rcx, [rip + aByName]
	cmove rcx, rax
	mov qword ptr [rsp], rcx
	lea rdx, [rip + aPhoneItsTextur]
	lea rdi, [rbp - 208]
	mov esi, 96
	mov ecx, r13d
	mov r9, qword ptr [rbp - 48]
	xor eax, eax
	call measure_text_length_import
	jmp .L31477
.L31445:
	xor edi, edi
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_sprite_adjust_target
.L3145d:
	lea rdx, [rip + aPhoneItsTextur_0]
	lea rdi, [rbp - 208]
	mov esi, 96
	xor eax, eax
	call measure_text_length_import
.L31477:
	lea rdi, [rbp - 208]
	call qword ptr [rip + long_22bb38]
	cmp byte ptr [rip + overlay_byte_22bb58], 0
	jne .L3149b
	lea rdi, [rip + log_found_texture]
	xor esi, esi
	call enumerate_game_textures
.L3149b:
	mov byte ptr [rip + overlay_byte_22bb58], 1
.L314a2:
	mov qword ptr [rbp - 56], r15
	mov eax, dword ptr [rbp - 72]
	mov dword ptr [rip + int_22bb50], eax
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rip + long_22bb48], rax
	mov eax, dword ptr [rip + overlay_int_22bb54]
	inc eax
	xor ecx, ecx
	test r14b, r14b
	mov edi, 0
	cmovne edi, r13d
	test r13d, r13d
	cmovne eax, ecx
	mov dword ptr [rip + overlay_int_22bb54], eax
	setne r15b
	call set_sprite_adjust_target
	call ensure_overlay_frame_prepared
	and r15b, r14b
	cmp r15b, 1
	jne .L31520
	movsxd rax, r13d
	mov qword ptr [rbp - 208], rax
	lea r13, [rbp - 208]
	mov edx, 1
	mov edi, 5
	mov rsi, r13
	xor ecx, ecx
	call call_drawing_native
	test al, al
	je .L31692
.L31520:
	cmp dword ptr [rip + overlay_int_22bb54], 46
	setb al
	test r14b, al
	jne .L317a2
	movss xmm0, dword ptr [rip + overlay_int_1be998]
	movss dword ptr [rbp - 56], xmm0
	movss xmm0, dword ptr [rip + overlay_int_1be99c]
	movss dword ptr [rbp - 64], xmm0
	movss xmm0, dword ptr [rip + overlay_int_1be9a0]
	movss dword ptr [rbp - 48], xmm0
	call get_screen_size
	test r12b, r12b
	je .L31669
	movss xmm0, dword ptr [rbp - 48]
	mulss xmm0, dword ptr [rip + int_16c700]
	movaps xmm2, xmm0
	movss dword ptr [rbp - 48], xmm0
	mov rcx, rax
	shr rcx, 32
	cvtsi2ss xmm1, rcx
	mov eax, eax
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rax
	mulss xmm1, xmm2
	divss xmm1, xmm0
	movss dword ptr [rbp - 60], xmm1
	movss xmm0, dword ptr [rbp - 56]
	subss xmm0, xmm1
	movss dword ptr [rbp - 56], xmm0
	xor edi, edi
	call get_overlay_texture_address
	xorps xmm1, xmm1
	movss xmm3, dword ptr [rbp - 48]
	mulss xmm1, xmm3
	addss xmm1, dword ptr [rbp - 64]
	lea r14, [rbp - 208]
	mov qword ptr [rsp], r14
	mov rdi, rax
	mov esi, edx
	movss xmm0, dword ptr [rbp - 56]
	movss xmm2, dword ptr [rbp - 60]
	mov edx, 255
	mov ecx, 255
	mov r8d, 255
	mov r9d, 255
	call draw_sprite_default_color
	mov edx, 15
	mov edi, 4
	mov rsi, r14
	xor ecx, ecx
	call call_drawing_native
	mov edi, 1
	call get_overlay_texture_address
	movss xmm1, dword ptr [rbp - 64]
	movss xmm3, dword ptr [rbp - 48]
	addss xmm1, xmm3
	mov qword ptr [rsp], r14
	mov rdi, rax
	mov esi, edx
	movss xmm0, dword ptr [rbp - 56]
	movss xmm2, dword ptr [rbp - 60]
	mov edx, 255
	mov ecx, 255
	mov r8d, 255
	mov r9d, 255
	call draw_sprite_default_color
	mov edx, 15
	mov edi, 4
	mov rsi, r14
	xor ecx, ecx
	call call_drawing_native
.L31669:
	test bl, bl
	je .L317a2
	mov edi, dword ptr [rip + overlay_int_22bb40]
	lea rsi, [rip + draw_phone_command_scaled]
	movss xmm0, dword ptr [rip + int_16c700]
	xor edx, edx
	call for_each_draw_list_command
	jmp .L317a2
.L31692:
	test r12b, r12b
	je .L31748
	xor edi, edi
	call get_overlay_texture_address
	mov qword ptr [rsp], r13
	movss xmm2, dword ptr [rip + int_16c594]
	movss xmm3, dword ptr [rip + int_16c700]
	xorps xmm0, xmm0
	xorps xmm1, xmm1
	mov rdi, rax
	mov esi, edx
	mov edx, 255
	mov ecx, 255
	mov r8d, 255
	mov r9d, 255
	call draw_sprite_default_color
	mov edx, 15
	mov edi, 4
	mov rsi, r13
	xor ecx, ecx
	call call_drawing_native
	mov edi, 1
	call get_overlay_texture_address
	mov qword ptr [rsp], r13
	xorps xmm0, xmm0
	mov rdi, rax
	mov esi, edx
	movss xmm1, dword ptr [rip + int_16c700]
	movss xmm2, dword ptr [rip + int_16c594]
	movaps xmm3, xmm1
	mov edx, 255
	mov ecx, 255
	mov r8d, 255
	mov r9d, 255
	call draw_sprite_default_color
	mov edx, 15
	mov edi, 4
	mov rsi, r13
	xor ecx, ecx
	call call_drawing_native
.L31748:
	test bl, bl
	mov rax, qword ptr [rbp - 56]
	je .L3177f
	mov edi, dword ptr [rip + overlay_int_22bb40]
	movzx eax, ax
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movzx eax, word ptr [rbp - 48]
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	divss xmm0, xmm1
	lea rsi, [rip + draw_phone_quad_callback]
	lea rdx, [rbp - 80]
	call for_each_draw_list_command
.L3177f:
	mov qword ptr [rbp - 208], 0
	lea rsi, [rbp - 208]
	mov edx, 1
	mov edi, 5
	xor ecx, ecx
	call call_drawing_native
.L317a2:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_onto_phone_screen, . - draw_onto_phone_screen
.endif

// Forwards a quad with its texture coordinates to the draw routine.
.ifndef FROM_C_draw_phone_quad_callback
	.section .text.draw_phone_quad_callback,"ax",@progbits
	.globl draw_phone_quad_callback
	.type draw_phone_quad_callback,@function
draw_phone_quad_callback:
	push rbp
	mov rbp, rsp
	movzx eax, word ptr [rsi + 4]
	movzx esi, word ptr [rsi + 6]
	shl rsi, 32
	or rsi, rax
	pop rbp
	jmp draw_overlay_item
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size draw_phone_quad_callback, . - draw_phone_quad_callback
.endif

// Scales one queued command to the phone screen area and draws it.
.ifndef FROM_C_draw_phone_command_scaled
	.section .text.draw_phone_command_scaled,"ax",@progbits
	.globl draw_phone_command_scaled
	.type draw_phone_command_scaled,@function
draw_phone_command_scaled:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 248
	mov rbx, rdi
	call get_screen_size
	mov r14, rax
	movss xmm1, dword ptr [rip + overlay_int_1be9a0]
	movaps xmmword ptr [rbp - 96], xmm1
	shr rax, 32
	movss xmm0, dword ptr [rip + int_16c700]
	mulss xmm0, xmm1
	cvtsi2ss xmm2, rax
	mov eax, r14d
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	mulss xmm2, xmm0
	movss xmm0, dword ptr [rip + overlay_int_1be998]
	movaps xmmword ptr [rbp - 80], xmm0
	divss xmm2, xmm1
	movaps xmmword ptr [rbp - 48], xmm2
	movss xmm0, dword ptr [rip + overlay_int_1be99c]
	movaps xmmword ptr [rbp - 64], xmm0
	lea r15, [rbp - 272]
	mov edx, 176
	mov rdi, r15
	mov rsi, rbx
	call memcpy_import
	movaps xmm2, xmmword ptr [rbp - 48]
	movaps xmm0, xmmword ptr [rbp - 80]
	subss xmm0, xmm2
	unpcklps xmm0, xmmword ptr [rbp - 64]
	movaps xmm3, xmm0
	movsd xmm0, qword ptr [rbx + 8]
	movaps xmm1, xmmword ptr [rbp - 96]
	unpcklps xmm2, xmm1
	mulps xmm0, xmm2
	addps xmm0, xmm3
	movlps qword ptr [rbp - 264], xmm0
	movsd xmm0, qword ptr [rbx + 16]
	mulps xmm0, xmm2
	movlps qword ptr [rbp - 256], xmm0
	movaps xmm0, xmm1
	mulss xmm0, dword ptr [rbx + 32]
	movss dword ptr [rbp - 240], xmm0
	mov rdi, r15
	mov rsi, r14
	call draw_overlay_item
	add rsp, 248
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_phone_command_scaled, . - draw_phone_command_scaled
.endif

// Clears the phone screen functions and state.
.ifndef FROM_C_reset_phone_screen_state
	.section .text.reset_phone_screen_state,"ax",@progbits
	.globl reset_phone_screen_state
	.type reset_phone_screen_state,@function
reset_phone_screen_state:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	movups xmmword ptr [rip + block_22bb28], xmm0
	movups xmmword ptr [rip + block_22bb18], xmm0
	movups xmmword ptr [rip + block_22bb08], xmm0
	movups xmmword ptr [rip + block_22baf8], xmm0
	movups xmmword ptr [rip + block_22bae8], xmm0
	mov dword ptr [rip + overlay_int_22bb54], 0
	mov qword ptr [rip + long_22bb38], 0
	mov dword ptr [rip + overlay_int_22bb40], 0
	mov qword ptr [rip + long_22bb48], 0
	mov byte ptr [rip + int_22bb50], 0
	mov byte ptr [rip + overlay_byte_22bb58], 0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_phone_screen_state, . - reset_phone_screen_state
.endif

// Finds or creates a texture for a key with the given callbacks, updating its size.
.ifndef FROM_C_create_shared_overlay_texture
	.section .text.create_shared_overlay_texture,"ax",@progbits
	.globl create_shared_overlay_texture
	.type create_shared_overlay_texture,@function
create_shared_overlay_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov r14d, ecx
	mov ecx, dword ptr [rip + overlay_int_22e400]
	test ecx, ecx
	jle .L34f95
	lea rax, [rip + overlay_data_22e42c]
	xor r13d, r13d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L34f80:
	cmp dword ptr [rax], edi
	je .L34f98
	inc r13
	add rax, 32
	cmp rcx, r13
	jne .L34f80
	mov r13d, ecx
	jmp .L34f98
.L34f95:
	xor r13d, r13d
.L34f98:
	mov eax, 4294967295
	cmp r14d, 8192
	jg .L354c0
	cmp edx, 8192
	jg .L354c0
	test rsi, rsi
	je .L354c0
	test edx, edx
	jle .L354c0
	test r14d, r14d
	jle .L354c0
	cmp r13d, 64
	je .L354c0
	test edi, edi
	js .L34fe7
	cmp r13d, ecx
	je .L354c0
.L34fe7:
	mov qword ptr [rbp - 80], r8
	mov ecx, r13d
	shl rcx, 5
	lea r8, [rip + data_22e410]
	lea r10, [r8 + rcx]
	cmp edx, r14d
	mov ebx, r14d
	cmovg ebx, edx
	lea r11d, [rbx + 2047]
	shr r11d, 11
	mov dword ptr [rbp - 44], edx
	mov eax, edx
	xor edx, edx
	div r11w
	movzx eax, ax
	cmp eax, 2
	mov r15d, 1
	mov r12d, 1
	mov qword ptr [rbp - 192], rax
	cmovge r12d, eax
	mov eax, r14d
	xor edx, edx
	mov qword ptr [rbp - 112], r11
	div r11w
	movzx eax, ax
	cmp eax, 2
	mov qword ptr [rbp - 168], rax
	cmovge r15d, eax
	mov dword ptr [rbp - 84], r15d
	mov qword ptr [rbp - 120], r12
	imul r15d, r12d
	shl r15d, 2
	mov rax, r15
	mov qword ptr [rbp - 104], rcx
	sub rax, qword ptr [rcx + r8 + 8]
	mov qword ptr [rbp - 144], rbx
	mov dword ptr [rbp - 88], edi
	jbe .L350fd
	add rax, qword ptr [rip + overlay_long_22ec10]
	cmp rax, 33554432
	ja .L35494
	mov rbx, r10
	mov qword ptr [rbp - 72], r9
	mov qword ptr [rbp - 64], rsi
	mov rdi, r15
	call qword ptr [rbp - 80]
	mov r12, rax
	test rax, rax
	mov eax, 4294967295
	je .L354c0
	mov qword ptr [rbp - 56], r13
	mov rax, qword ptr [rbp - 104]
	lea rcx, [rip + data_22e410]
	lea r13, [rax + rcx]
	add r13, 8
	mov rdi, qword ptr [rbx]
	test rdi, rdi
	je .L350d6
	call qword ptr [rbp - 72]
.L350d6:
	mov rax, r15
	sub rax, qword ptr [r13]
	add qword ptr [rip + overlay_long_22ec10], rax
	mov qword ptr [rbx], r12
	mov qword ptr [r13], r15
	mov rsi, qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 56]
	mov r10, rbx
	mov rbx, qword ptr [rbp - 144]
.L350fd:
	mov dword ptr [rbp - 48], r14d
	mov qword ptr [rbp - 56], r13
	lea eax, [rbx - 1]
	mov rcx, qword ptr [r10]
	cmp eax, 2047
	ja .L35165
	mov rdi, rcx
	mov rdx, r15
	call memcpy_import
.L3511d:
	mov rbx, qword ptr [rbp - 104]
	lea r15, [rip + data_22e410]
	mov rax, qword ptr [rbp - 120]
	mov dword ptr [rbx + r15 + 16], eax
	mov eax, dword ptr [rbp - 84]
	mov dword ptr [rbx + r15 + 20], eax
	mov rax, qword ptr [rbp - 112]
	mov dword ptr [rbx + r15 + 24], eax
	mov r14d, dword ptr [rbp - 88]
	test r14d, r14d
	js .L3549b
	mov edi, r14d
	mov esi, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 48]
	call update_texture_entry
	mov eax, r14d
	jmp .L354c0
.L35165:
	mov qword ptr [rbp - 160], rcx
	mov r8d, dword ptr [rbp - 44]
	mov rax, qword ptr [rbp - 112]
	mov ecx, eax
	imul ecx, eax
	mov r13d, eax
	mov dword ptr [rbp - 96], ecx
	shr ecx
	mov dword ptr [rbp - 92], ecx
	mov rcx, rsi
	mov esi, r13d
	and esi, -8
	lea rdi, [rcx + 16]
	mov rdx, r13
	imul rdx, r8
	shl rdx, 2
	mov qword ptr [rbp - 152], rdx
	lea eax, [4*rax]
	mov qword ptr [rbp - 184], rax
	shl r8, 2
	xor edx, edx
	movdqa xmm0, xmmword ptr [rip + block_16c1d0]
	jmp .L351f8
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L351d0:
	mov rdx, qword ptr [rbp - 176]
	inc rdx
	mov rax, qword ptr [rbp - 152]
	add rdi, rax
	mov rcx, qword ptr [rbp - 64]
	add rcx, rax
	cmp rdx, qword ptr [rbp - 168]
	jae .L3511d
.L351f8:
	mov qword ptr [rbp - 176], rdx
	mov rax, rdx
	imul rax, qword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 160]
	lea rax, [rdx + 4*rax]
	mov qword ptr [rbp - 200], rax
	mov qword ptr [rbp - 64], rcx
	mov r15, rcx
	mov rcx, rdi
	xor edx, edx
	mov qword ptr [rbp - 128], rdi
	jmp .L3526c
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L35230:
	xor eax, eax
.L35232:
	mov rdi, qword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 200]
	mov dword ptr [rcx + 4*rdx], eax
	inc rdx
	mov rax, qword ptr [rbp - 184]
	mov rcx, qword ptr [rbp - 72]
	add rcx, rax
	mov r15, qword ptr [rbp - 80]
	add r15, rax
	cmp rdx, qword ptr [rbp - 192]
	jae .L351d0
.L3526c:
	mov qword ptr [rbp - 136], rdx
	xor r12d, r12d
	mov qword ptr [rbp - 80], r15
	mov qword ptr [rbp - 72], rcx
	mov rdi, rcx
	xor eax, eax
	xor r11d, r11d
	xor r10d, r10d
	xor r9d, r9d
	jmp .L352a9
	.byte 0x66,0x90
.L35290:
	inc r12
	add rdi, r8
	add r15, r8
	cmp r12, r13
	mov rbx, qword ptr [rbp - 144]
	je .L35440
.L352a9:
	cmp ebx, 14337
	jae .L352c0
	xor ebx, ebx
	jmp .L35410
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L352c0:
	movd xmm7, eax
	movd xmm5, r11d
	movd xmm2, r10d
	movd xmm1, r9d
	pxor xmm8, xmm8
	xor eax, eax
	pxor xmm6, xmm6
	pxor xmm4, xmm4
	pxor xmm3, xmm3
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L352f0:
	movdqu xmm10, xmmword ptr [rdi + 4*rax - 16]
	movdqu xmm9, xmmword ptr [rdi + 4*rax]
	movdqa xmm11, xmm10
	pand xmm11, xmm0
	paddd xmm7, xmm11
	movdqa xmm11, xmm9
	pand xmm11, xmm0
	paddd xmm8, xmm11
	movdqa xmm11, xmm10
	psrld xmm11, 8
	movdqa xmm12, xmm9
	psrld xmm12, 8
	pand xmm11, xmm0
	paddd xmm5, xmm11
	pand xmm12, xmm0
	paddd xmm6, xmm12
	movdqa xmm11, xmm10
	psrld xmm11, 16
	movdqa xmm12, xmm9
	psrld xmm12, 16
	pand xmm11, xmm0
	paddd xmm2, xmm11
	pand xmm12, xmm0
	paddd xmm4, xmm12
	psrld xmm10, 24
	paddd xmm1, xmm10
	psrld xmm9, 24
	paddd xmm3, xmm9
	add rax, 8
	cmp rsi, rax
	jne .L352f0
	paddd xmm8, xmm7
	pshufd xmm7, xmm8, 238
	paddd xmm7, xmm8
	pshufd xmm8, xmm7, 85
	paddd xmm8, xmm7
	movd eax, xmm8
	paddd xmm6, xmm5
	pshufd xmm5, xmm6, 238
	paddd xmm5, xmm6
	pshufd xmm6, xmm5, 85
	paddd xmm6, xmm5
	movd r11d, xmm6
	paddd xmm4, xmm2
	pshufd xmm2, xmm4, 238
	paddd xmm2, xmm4
	pshufd xmm4, xmm2, 85
	paddd xmm4, xmm2
	movd r10d, xmm4
	paddd xmm3, xmm1
	pshufd xmm1, xmm3, 238
	paddd xmm1, xmm3
	pshufd xmm2, xmm1, 85
	paddd xmm2, xmm1
	movd r9d, xmm2
	mov rbx, rsi
	cmp rsi, r13
	je .L35290
	nop
.L35410:
	mov ecx, dword ptr [r15 + 4*rbx]
	movzx r14d, cl
	add eax, r14d
	movzx edx, ch
	add r11d, edx
	mov edx, ecx
	shr edx, 16
	movzx edx, dl
	add r10d, edx
	shr ecx, 24
	add r9d, ecx
	inc rbx
	cmp r13, rbx
	jne .L35410
	jmp .L35290
	nop
.L35440:
	test ebx, ebx
	je .L35230
	mov edi, dword ptr [rbp - 92]
	add eax, edi
	xor edx, edx
	mov ecx, dword ptr [rbp - 96]
	div ecx
	mov r15d, eax
	add r11d, edi
	mov eax, r11d
	xor edx, edx
	div ecx
	mov r11d, eax
	shl r11d, 8
	or r11d, r15d
	add r10d, edi
	mov eax, r10d
	xor edx, edx
	div ecx
	mov r10d, eax
	shl r10d, 16
	or r10d, r11d
	add r9d, edi
	mov eax, r9d
	xor edx, edx
	div ecx
	shl eax, 24
	or eax, r10d
	jmp .L35232
.L35494:
	mov eax, 4294967295
	jmp .L354c0
.L3549b:
	lea rdi, [rip + overlay_data_1beaa0]
	mov rsi, qword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 48]
	call create_overlay_texture_entry
	mov dword ptr [rbx + r15 + 28], eax
	test eax, eax
	js .L354c0
	inc dword ptr [rip + overlay_int_22e400]
.L354c0:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size create_shared_overlay_texture, . - create_shared_overlay_texture
.endif

// Clears the shared texture list.
.ifndef FROM_C_reset_shared_textures
	.section .text.reset_shared_textures,"ax",@progbits
	.globl reset_shared_textures
	.type reset_shared_textures,@function
reset_shared_textures:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + data_22e410]
	mov edx, 2048
	xor esi, esi
	call memset
	lea rdi, [rip + data_22ec20]
	mov edx, 256
	xor esi, esi
	call memset
	mov dword ptr [rip + overlay_int_22e400], 0
	mov qword ptr [rip + overlay_long_22ec10], 0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_shared_textures, . - reset_shared_textures
.endif

// Works out how many pixels a drawn external texture needs.
.ifndef FROM_C_size_external_texture_draw
	.section .text.size_external_texture_draw,"ax",@progbits
	.globl size_external_texture_draw
	.type size_external_texture_draw,@function
size_external_texture_draw:
	push rbp
	mov rbp, rsp
	movss xmm0, dword ptr [rdx + 24]
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	ja .L35641
	movsxd rax, edi
	shl rax, 5
	lea rcx, [rip + data_22e410]
	cvtsi2ss xmm2, dword ptr [rax + rcx + 24]
	movss xmm1, dword ptr [rsi + 8]
	movss xmm0, dword ptr [rsi + 12]
	movzx eax, word ptr [rdx + 28]
	cvtsi2ss xmm3, eax
	divss xmm1, xmm2
	divss xmm0, xmm2
	ucomiss xmm3, xmm1
	jbe .L35617
	cvttss2si eax, xmm1
	cmp eax, 2
	mov ecx, 1
	cmovge ecx, eax
	mov word ptr [rdx + 28], cx
.L35617:
	movzx eax, word ptr [rdx + 30]
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	ucomiss xmm1, xmm0
	jbe .L3563a
	cvttss2si eax, xmm0
	cmp eax, 2
	mov ecx, 1
	cmovge ecx, eax
	mov word ptr [rdx + 30], cx
.L3563a:
	mov dword ptr [rdx + 32], 0
.L35641:
	mov al, 1
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size size_external_texture_draw, . - size_external_texture_draw
.endif

// Looks up a named picture and returns its width and height if both are non-zero.
.ifndef FROM_C_get_texture_size_by_name
	.section .text.get_texture_size_by_name,"ax",@progbits
	.globl get_texture_size_by_name
	.type get_texture_size_by_name,@function
get_texture_size_by_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdx
	mov rbx, rsi
	call find_packed_file_index
	test eax, eax
	js .L396c7
	mov r15d, eax
	mov edi, eax
	call get_packed_file_entry
	movzx eax, word ptr [rax + 16]
	mov dword ptr [rbx], eax
	mov edi, r15d
	call get_packed_file_entry
	movzx eax, word ptr [rax + 18]
	test eax, eax
	setne cl
	mov dword ptr [r14], eax
	cmp dword ptr [rbx], 0
	setne al
	and al, cl
	jmp .L396c9
.L396c7:
	xor eax, eax
.L396c9:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_texture_size_by_name, . - get_texture_size_by_name
.endif

// Tells whether a name is found by the picture lookup.
.ifndef FROM_C_has_named_picture
	.section .text.has_named_picture,"ax",@progbits
	.globl has_named_picture
	.type has_named_picture,@function
has_named_picture:
	push rbp
	mov rbp, rsp
	call find_packed_file_index
	test eax, eax
	setns al
	pop rbp
	ret
	.size has_named_picture, . - has_named_picture
.endif

// Draws a shape given by four floats in a color, with zero rounding.
.ifndef FROM_C_draw_filled_rectangle
	.section .text.draw_filled_rectangle,"ax",@progbits
	.globl draw_filled_rectangle
	.type draw_filled_rectangle,@function
draw_filled_rectangle:
	push rbp
	mov rbp, rsp
	xorps xmm4, xmm4
	pop rbp
	jmp queue_rectangle_draw
	nop dword ptr [rax]
	.size draw_filled_rectangle, . - draw_filled_rectangle
.endif

// Unsure: draws something non-empty with an integer and three floats on the overlay.
.ifndef FROM_C_draw_text_in_box
	.section .text.draw_text_in_box,"ax",@progbits
	.globl draw_text_in_box
	.type draw_text_in_box,@function
draw_text_in_box:
	test rdi, rdi
	je .L398e1
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rdi
	mov r14d, edx
	mov r15d, esi
	movss dword ptr [rbp - 36], xmm2
	movss dword ptr [rbp - 32], xmm1
	movss dword ptr [rbp - 28], xmm0
	call strlen
	movss xmm0, dword ptr [rbp - 28]
	movss xmm1, dword ptr [rbp - 32]
	movss xmm2, dword ptr [rbp - 36]
	mov rdi, rbx
	mov esi, r15d
	mov edx, r14d
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
.L398e1:
	xor ecx, ecx
	jmp queue_text_draw
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_text_in_box, . - draw_text_in_box
.endif

// Unsure: resolves a name, translating it if needed, and passes it with a float to a drawing routine.
.ifndef FROM_C_draw_named_picture_scaled
	.section .text.draw_named_picture_scaled,"ax",@progbits
	.globl draw_named_picture_scaled
	.type draw_named_picture_scaled,@function
draw_named_picture_scaled:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 264
	movss dword ptr [rbp - 12], xmm0
	mov rbx, rdi
	call is_single_utf8_character
	test al, al
	je .L39919
	mov rdi, rbx
	call is_key_hint_row_selected
	test al, al
	jne .L39932
.L39919:
	lea rsi, [rbp - 272]
	mov edx, 256
	mov rdi, rbx
	xor ecx, ecx
	call rewrite_key_prompts_in_text
	mov rbx, rax
.L39932:
	mov rdi, rbx
	movss xmm0, dword ptr [rbp - 12]
	xor esi, esi
	call measure_overlay_text
	add rsp, 264
	pop rbx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size draw_named_picture_scaled, . - draw_named_picture_scaled
.endif

// Splits a packed width and height into two float outputs.
.ifndef FROM_C_get_screen_size_floats
	.section .text.get_screen_size_floats,"ax",@progbits
	.globl get_screen_size_floats
	.type get_screen_size_floats,@function
get_screen_size_floats:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call get_screen_size
	mov ecx, eax
	shr rax, 32
	cvtsi2ss xmm0, rcx
	movss dword ptr [r14], xmm0
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rax
	movss dword ptr [rbx], xmm0
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_screen_size_floats, . - get_screen_size_floats
.endif

// Finds a picture by name, optionally sets a tinted area and draws it.
.ifndef FROM_C_draw_picture_by_name
	.section .text.draw_picture_by_name,"ax",@progbits
	.globl draw_picture_by_name
	.type draw_picture_by_name,@function
draw_picture_by_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, esi
	movss dword ptr [rbp - 32], xmm3
	movss dword ptr [rbp - 28], xmm2
	movss dword ptr [rbp - 24], xmm1
	movss dword ptr [rbp - 20], xmm0
	mov r14, rdi
	call find_loadable_texture_file
	mov rdi, r14
	mov r14d, eax
	test rdi, rdi
	je .L399c9
	call strlen
.L399c9:
	test r14d, r14d
	js .L39a00
	test bl, bl
	je .L39a04
	mov edi, r14d
	movss xmm0, dword ptr [rbp - 20]
	movss xmm1, dword ptr [rbp - 24]
	movss xmm2, dword ptr [rbp - 28]
	movss xmm3, dword ptr [rbp - 32]
	mov esi, ebx
	call queue_texture_region_draw
	mov edi, r14d
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp is_packed_texture_ready
.L39a00:
	xor eax, eax
	jmp .L39a0e
.L39a04:
	mov edi, r14d
	call request_packed_texture
	mov al, 1
.L39a0e:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_picture_by_name, . - draw_picture_by_name
.endif

// Looks up a named picture and copies its data if the buffer size suffices.
.ifndef FROM_C_read_picture_data_by_name
	.section .text.read_picture_data_by_name,"ax",@progbits
	.globl read_picture_data_by_name
	.type read_picture_data_by_name,@function
read_picture_data_by_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, edx
	mov rbx, rsi
	call find_packed_file_index
	mov r15d, eax
	mov edi, eax
	call get_packed_file_entry
	test rax, rax
	je .L39b2a
	cmp dword ptr [rax + 12], r14d
	jbe .L39b3a
.L39b2a:
	mov eax, 4294967294
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L39b3a:
	mov edi, r15d
	mov rsi, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp unpack_packed_file
	nop
	.size read_picture_data_by_name, . - read_picture_data_by_name
.endif

// Maps an internal state code to 1 when ready, -1 when failed, else 0.
.ifndef FROM_C_get_picture_load_state
	.section .text.get_picture_load_state,"ax",@progbits
	.globl get_picture_load_state
	.type get_picture_load_state,@function
get_picture_load_state:
	push rbp
	mov rbp, rsp
	call release_unpack_slot
	xor ecx, ecx
	cmp eax, 3
	sete cl
	neg ecx
	cmp eax, 2
	mov eax, 1
	cmovne eax, ecx
	pop rbp
	ret
	.size get_picture_load_state, . - get_picture_load_state
.endif

// Uploads picture pixels through one of two paths depending on size and id.
.ifndef FROM_C_upload_picture_pixels
	.section .text.upload_picture_pixels,"ax",@progbits
	.globl upload_picture_pixels
	.type upload_picture_pixels,@function
upload_picture_pixels:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, ecx
	mov r14d, edx
	mov r15, rsi
	mov r12d, edi
	call is_overlay_texture_id
	test al, al
	je .L39bf9
.L39bd2:
	lea r8, [rip + malloc]
	lea r9, [rip + free]
	mov edi, r12d
	mov rsi, r15
	mov edx, r14d
	mov ecx, ebx
	call create_shared_overlay_texture
	mov r13d, eax
	test eax, eax
	jns .L39c21
	jmp .L39c15
.L39bf9:
	mov r13d, 4294967295
	test r12d, r12d
	jns .L39c15
	cmp r14d, 512
	jg .L39bd2
	cmp ebx, 257
	jge .L39bd2
.L39c15:
	mov edi, r12d
	call is_overlay_texture_id
	test al, al
	je .L39c33
.L39c21:
	mov eax, r13d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L39c33:
	lea rdi, [rip + malloc]
	call set_texture_create_callback
	mov edi, r12d
	mov rsi, r15
	mov edx, r14d
	mov ecx, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp create_runtime_texture
	nop dword ptr [rax]
	.size upload_picture_pixels, . - upload_picture_pixels
.endif

// Unsure: builds a 124-entry table from packed data and hands it over with alloc and free functions.
.ifndef FROM_C_load_packed_picture_table
	.section .text.load_packed_picture_table,"ax",@progbits
	.globl load_packed_picture_table
	.type load_packed_picture_table,@function
load_packed_picture_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 120], rsi
	mov r14, rdi
	add r14, 1548
	lea r13, [rip + overlay_data_230570]
	xor ebx, ebx
	lea r15, [rbp - 112]
	.byte 0x0f,0x1f,0x40,0x00
.L39c90:
	mov qword ptr [rbp - 128], rbx
	mov rbx, -4
	mov r12, r13
	.byte 0x66,0x90
.L39ca0:
	mov eax, dword ptr [r14 + 4*rbx - 1532]
	mov dword ptr [rbp - 112], eax
	mov eax, dword ptr [r14 + 4*rbx - 1528]
	mov dword ptr [rbp - 108], eax
	mov eax, dword ptr [r14 + 4*rbx - 1524]
	mov dword ptr [rbp - 104], eax
	mov eax, dword ptr [r14 + 4*rbx - 1520]
	mov dword ptr [rbp - 100], eax
	mov eax, dword ptr [r14 + 4*rbx - 1020]
	mov dword ptr [rbp - 96], eax
	mov eax, dword ptr [r14 + 4*rbx - 1016]
	mov dword ptr [rbp - 92], eax
	mov eax, dword ptr [r14 + 4*rbx - 1012]
	mov dword ptr [rbp - 88], eax
	mov eax, dword ptr [r14 + 4*rbx - 1008]
	mov dword ptr [rbp - 84], eax
	mov eax, dword ptr [r14 + 4*rbx - 508]
	mov dword ptr [rbp - 80], eax
	mov eax, dword ptr [r14 + 4*rbx - 504]
	mov dword ptr [rbp - 76], eax
	mov eax, dword ptr [r14 + 4*rbx - 500]
	mov dword ptr [rbp - 72], eax
	mov eax, dword ptr [r14 + 4*rbx - 496]
	mov dword ptr [rbp - 68], eax
	mov eax, dword ptr [r14 + 4*rbx + 4]
	mov dword ptr [rbp - 64], eax
	mov eax, dword ptr [r14 + 4*rbx + 8]
	mov dword ptr [rbp - 60], eax
	mov eax, dword ptr [r14 + 4*rbx + 12]
	mov dword ptr [rbp - 56], eax
	mov eax, dword ptr [r14 + 4*rbx + 16]
	mov dword ptr [rbp - 52], eax
	mov rdi, r15
	mov rsi, r12
	call encode_bc_texture_block
	add rbx, 4
	add r12, 16
	cmp rbx, 124
	jb .L39ca0
	mov r12, qword ptr [rbp - 128]
	lea rbx, [r12 + 4]
	call qword ptr [rbp - 120]
	add r14, 2048
	add r13, 512
	cmp r12, 124
	jb .L39c90
	lea rdi, [rip + malloc]
	lea rsi, [rip + free]
	call set_memory_provider_callbacks
	lea rdi, [rip + overlay_data_230570]
	call prepare_icon_draw_slot
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size load_packed_picture_table, . - load_packed_picture_table
.endif

// Unsure: forwards to a low routine.
.ifndef FROM_C_forward_to_query_640
	.section .text.forward_to_query_640,"ax",@progbits
	.globl forward_to_query_640
	.type forward_to_query_640,@function
forward_to_query_640:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp check_icon_slots_ready
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_query_640, . - forward_to_query_640
.endif

// Gives the blur part the allocate and free functions and initializes it.
.ifndef FROM_C_init_blur_with_allocator
	.section .text.init_blur_with_allocator,"ax",@progbits
	.globl init_blur_with_allocator
	.type init_blur_with_allocator,@function
init_blur_with_allocator:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + malloc]
	lea rsi, [rip + free]
	call set_blur_allocator
	pop rbp
	jmp create_blur_slot
	nop dword ptr [rax]
	.size init_blur_with_allocator, . - init_blur_with_allocator
.endif

// Unsure: forwards one argument to the blurred window code.
.ifndef FROM_C_forward_to_blur_1126c0
	.section .text.forward_to_blur_1126c0,"ax",@progbits
	.globl forward_to_blur_1126c0
	.type forward_to_blur_1126c0,@function
forward_to_blur_1126c0:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp retire_blur_slot
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_blur_1126c0, . - forward_to_blur_1126c0
.endif

// Unsure: stub with one argument that does nothing visible.
.ifndef FROM_C_ignore_blur_argument
	.section .text.ignore_blur_argument,"ax",@progbits
	.globl ignore_blur_argument
	.type ignore_blur_argument,@function
ignore_blur_argument:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp touch_blur_slot
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size ignore_blur_argument, . - ignore_blur_argument
.endif

// Forwards a window and its rectangle values to the blur routine.
.ifndef FROM_C_forward_to_blur_draw
	.section .text.forward_to_blur_draw,"ax",@progbits
	.globl forward_to_blur_draw
	.type forward_to_blur_draw,@function
forward_to_blur_draw:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp set_blur_rectangle
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_blur_draw, . - forward_to_blur_draw
.endif

// Blurs a window area and logs its size and piece count, at most 20 times.
.ifndef FROM_C_draw_blurred_window
	.section .text.draw_blurred_window,"ax",@progbits
	.globl draw_blurred_window
	.type draw_blurred_window,@function
draw_blurred_window:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 200
	mov ebx, ecx
	mov r14d, edx
	call update_blurred_window
	mov r15d, eax
	lea rdi, [rbp - 112]
	call get_blur_statistics
	mov eax, r15d
	test r15b, r15b
	je .L39ed8
	mov r9, qword ptr [rbp - 48]
	test r9, r9
	je .L39e71
	cmp dword ptr [rip + overlay_int_234570], 19
	jg .L39ed8
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rip + overlay_long_234578]
	jmp .L39e8a
.L39e71:
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rip + overlay_long_234578]
	cmp rcx, rdx
	je .L39ed8
	cmp dword ptr [rip + overlay_int_234570], 20
	jge .L39ed8
.L39e8a:
	cmp rcx, rdx
	lea rcx, [rip + data_15b0c2]
	lea rdx, [rip + aAndAllOfItRedu]
	cmove rdx, rcx
	mov qword ptr [rsp], rdx
	lea rdx, [rip + aBlurredWindowD]
	lea r15, [rbp - 208]
	mov esi, 96
	mov rdi, r15
	mov ecx, r14d
	mov r8d, ebx
	mov ebx, eax
	xor eax, eax
	call measure_text_length_import
	inc dword ptr [rip + overlay_int_234570]
	mov rdi, r15
	call write_log_line
	mov eax, ebx
.L39ed8:
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rip + overlay_long_234578], rcx
	add rsp, 200
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_blurred_window, . - draw_blurred_window
.endif

// Unsure: forwards one argument to a routine next to the blur code and returns a flag.
.ifndef FROM_C_forward_blur_flag_query
	.section .text.forward_blur_flag_query,"ax",@progbits
	.globl forward_blur_flag_query
	.type forward_blur_flag_query,@function
forward_blur_flag_query:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp is_blur_slot_ready
	int3
	int3
	.size forward_blur_flag_query, . - forward_blur_flag_query
.endif

// Unsure: passes four numbers to an overlay draw function.
.ifndef FROM_C_draw_rectangle_call
	.section .text.draw_rectangle_call,"ax",@progbits
	.globl draw_rectangle_call
	.type draw_rectangle_call,@function
draw_rectangle_call:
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
	mov edi, dword ptr [rbp + 48]
	call export_draw_rectangle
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
	.globl inside_70bb3
inside_70bb3:
	ret
	.size draw_rectangle_call, . - draw_rectangle_call
.endif

// Draws text on the overlay.
.ifndef FROM_C_drawText
	.section .text.drawText,"ax",@progbits
	.globl drawText
	.type drawText,@function
drawText:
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
	movaps xmm0, xmm1
	mov esi, dword ptr [rbp + 48]
	mov edx, dword ptr [rbp + 56]
	mov rdi, rcx
	movaps xmm1, xmm2
	movaps xmm2, xmm3
	call draw_text_if_finite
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
	int3
	.size drawText, . - drawText
.endif

// Returns the width of a text.
.ifndef FROM_C_getTextWidth
	.section .text.getTextWidth,"ax",@progbits
	.globl getTextWidth
	.type getTextWidth,@function
getTextWidth:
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
	movaps xmm0, xmm1
	mov rdi, rcx
	call draw_named_picture_scaled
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
	int3
	lea rax, [rip + createTexture]
	jmp inside_434d7
	.size getTextWidth, . - getTextWidth
.endif

// Draws a picture on the overlay.
.ifndef FROM_C_drawImage
	.section .text.drawImage,"ax",@progbits
	.globl drawImage
	.type drawImage,@function
drawImage:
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
	movaps xmm5, xmm3
	movaps xmm0, xmm1
	movss xmm3, dword ptr [rbp + 48]
	movss xmm4, dword ptr [rbp + 56]
	mov edi, ecx
	movaps xmm1, xmm2
	movaps xmm2, xmm5
	call draw_image_if_finite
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
	int3
	lea rax, [rip + forward_texture_search_call]
	jmp inside_434d7
	lea rax, [rip + check_texture_id_start]
	jmp inside_434d7
	lea rax, [rip + export_world_query_wrapper]
	jmp inside_434d7
	.size drawImage, . - drawImage
.endif

// Draws a line.
.ifndef FROM_C_drawLine
	.section .text.drawLine,"ax",@progbits
	.globl drawLine
	.type drawLine,@function
drawLine:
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
	movss xmm4, dword ptr [rbp + 48]
	mov edi, dword ptr [rbp + 56]
	call export_screen_query_wrapper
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
	int3
	lea rax, [rip + export_request_textures]
	jmp inside_434d7
	lea rax, [rip + forward_texture_refresh]
	jmp inside_434d7
	lea rax, [rip + export_begin_draw_list]
	jmp inside_434d7
	lea rax, [rip + export_end_draw_list]
	jmp inside_434d7
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe inside_70f56
	movss xmm0, dword ptr [rip + int_16c820]
	ucomiss xmm0, xmm1
	jbe inside_70f56
	ucomiss xmm2, dword ptr [rip + int_16c81c]
	jbe inside_70f56
	ucomiss xmm0, xmm2
	jbe inside_70f56
	.size drawLine, . - drawLine
.endif

// Unsure: passes a value and two numbers to another function.
.ifndef FROM_C_forward_three_value_draw_call
	.section .text.forward_three_value_draw_call,"ax",@progbits
	.globl forward_three_value_draw_call
	.type forward_three_value_draw_call,@function
forward_three_value_draw_call:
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
	mov edi, ecx
	movaps xmm0, xmm1
	movaps xmm1, xmm2
	call export_offset_draw_list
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
	.globl inside_70f56
inside_70f56:
	ret
	int3
	lea rax, [rip + export_free_draw_list]
	jmp inside_434d7
	.size forward_three_value_draw_call, . - forward_three_value_draw_call
.endif

// Draws text in a chosen font.
.ifndef FROM_C_drawTextFont
	.section .text.drawTextFont,"ax",@progbits
	.globl drawTextFont
	.type drawTextFont,@function
drawTextFont:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 432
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
	mov r12, rcx
	mov r15d, dword ptr [rbp + 64]
	mov ebx, dword ptr [rbp + 56]
	mov r14d, dword ptr [rbp + 48]
	cmp r15d, 64
	jl .L7108a
	add r15d, -63
	mov edi, r15d
	movss dword ptr [rbp - 220], xmm3
	movss dword ptr [rbp - 216], xmm2
	movss dword ptr [rbp - 212], xmm1
	call is_registered_font_id
	movss xmm1, dword ptr [rbp - 212]
	movss xmm2, dword ptr [rbp - 216]
	movss xmm3, dword ptr [rbp - 220]
	test al, al
	je .L7108a
	test r12, r12
	je .L710a0
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .L710a0
	movss xmm0, dword ptr [rip + int_16c820]
	ucomiss xmm0, xmm1
	jbe .L710a0
	ucomiss xmm2, dword ptr [rip + int_16c81c]
	jbe .L710a0
	ucomiss xmm0, xmm2
	jbe .L710a0
	ucomiss xmm3, dword ptr [rip + int_16c81c]
	jbe .L710a0
	ucomiss xmm0, xmm3
	jbe .L710a0
	lea rsi, [rbp - 480]
	mov edx, 256
	mov rdi, r12
	xor ecx, ecx
	call forward_four_argument_search
	mov rdi, rax
	movss xmm0, dword ptr [rbp - 212]
	movss xmm1, dword ptr [rbp - 216]
	movss xmm2, dword ptr [rbp - 220]
	mov esi, r14d
	mov edx, ebx
	mov ecx, r15d
	call queue_text_draw
	jmp .L710a0
.L7108a:
	mov rdi, r12
	movaps xmm0, xmm1
	movaps xmm1, xmm2
	movaps xmm2, xmm3
	mov esi, r14d
	mov edx, ebx
	call draw_text_if_finite
.L710a0:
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
	add rsp, 432
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size drawTextFont, . - drawTextFont
.endif

// Returns the text width in a chosen font.
.ifndef FROM_C_getTextWidthFont
	.section .text.getTextWidthFont,"ax",@progbits
	.globl getTextWidthFont
	.type getTextWidthFont,@function
getTextWidthFont:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 432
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
	mov r14, rcx
	cmp r8d, 64
	jl .L711b0
	mov ebx, r8d
	add ebx, -63
	mov edi, ebx
	movss dword ptr [rbp - 196], xmm1
	call is_registered_font_id
	movss xmm1, dword ptr [rbp - 196]
	test al, al
	je .L711b0
	xorps xmm0, xmm0
	test r14, r14
	je .L711bb
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .L711bb
	movss xmm2, dword ptr [rip + int_16c820]
	ucomiss xmm2, xmm1
	jbe .L711bb
	lea rsi, [rbp - 464]
	mov edx, 256
	mov rdi, r14
	xor ecx, ecx
	call forward_four_argument_search
	mov rdi, rax
	movss xmm0, dword ptr [rbp - 196]
	mov esi, ebx
	call measure_overlay_text
	jmp .L711bb
.L711b0:
	mov rdi, r14
	movaps xmm0, xmm1
	call draw_named_picture_scaled
.L711bb:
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
	add rsp, 432
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	int3
	lea rax, [rip + create_texture_from_pixels]
	jmp inside_434d7
	lea rax, [rip + forward_overlay_query]
	jmp inside_434d7
	lea rax, [rip + createFont]
	jmp inside_434d7
	lea rax, [rip + get_texture_size]
	jmp inside_434d7
	test edx, edx
	js inside_712e9
	.size getTextWidthFont, . - getTextWidthFont
.endif

// Unsure: another picture drawing entry with reordered arguments.
.ifndef FROM_C_draw_image_variant
	.section .text.draw_image_variant,"ax",@progbits
	.globl draw_image_variant
	.type draw_image_variant,@function
draw_image_variant:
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
	movss xmm4, dword ptr [rbp + 64]
	movss xmm5, dword ptr [rbp + 56]
	movss xmm6, dword ptr [rbp + 48]
	mov edi, ecx
	movaps xmm0, xmm2
	movaps xmm1, xmm3
	movaps xmm2, xmm6
	movaps xmm3, xmm5
	call draw_image_if_finite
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
	.globl inside_712e9
inside_712e9:
	ret
	.size draw_image_variant, . - draw_image_variant
.endif

// Draws part of a picture.
.ifndef FROM_C_drawImagePart
	.section .text.drawImagePart,"ax",@progbits
	.globl drawImagePart
	.type drawImagePart,@function
drawImagePart:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	movaps xmm8, xmm3
	movaps xmm0, xmm1
	mov ebx, ecx
	movss xmm1, dword ptr [rbp + 88]
	movss xmm7, dword ptr [rbp + 80]
	movss xmm6, dword ptr [rbp + 72]
	movss xmm5, dword ptr [rbp + 64]
	movss xmm4, dword ptr [rbp + 56]
	movss xmm3, dword ptr [rbp + 48]
	movss dword ptr [rsp], xmm1
	movss dword ptr [rbp - 196], xmm0
	movss dword ptr [rbp - 200], xmm2
	movaps xmm1, xmm2
	movss dword ptr [rbp - 204], xmm8
	movaps xmm2, xmm8
	call check_part_draw_numbers
	test al, al
	je .L713cb
	movss xmm0, dword ptr [rbp + 88]
	movss dword ptr [rsp], xmm0
	mov edi, ebx
	movss xmm0, dword ptr [rbp - 196]
	movss xmm1, dword ptr [rbp - 200]
	movss xmm2, dword ptr [rbp - 204]
	movss xmm3, dword ptr [rbp + 48]
	movss xmm4, dword ptr [rbp + 56]
	movss xmm5, dword ptr [rbp + 64]
	movss xmm6, dword ptr [rbp + 72]
	movss xmm7, dword ptr [rbp + 80]
	call queue_texture_uv_draw
.L713cb:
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	int3
	.size drawImagePart, . - drawImagePart
.endif

// Draws part of a distance field picture.
.ifndef FROM_C_drawImagePartSdf
	.section .text.drawImagePartSdf,"ax",@progbits
	.globl drawImagePartSdf
	.type drawImagePartSdf,@function
drawImagePartSdf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	test ecx, ecx
	js .L71551
	movaps xmm8, xmm2
	movaps xmm0, xmm1
	mov ebx, ecx
	movss xmm1, dword ptr [rbp + 96]
	movss xmm7, dword ptr [rbp + 80]
	movss xmm6, dword ptr [rbp + 72]
	movss xmm5, dword ptr [rbp + 64]
	movss xmm4, dword ptr [rbp + 56]
	movss xmm9, dword ptr [rbp + 48]
	movss dword ptr [rsp], xmm1
	movaps xmm1, xmm2
	movaps xmm2, xmm3
	movss dword ptr [rbp - 204], xmm3
	movaps xmm3, xmm9
	movss dword ptr [rbp - 200], xmm8
	movss dword ptr [rbp - 196], xmm0
	call check_part_draw_numbers
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rbp + 96]
	ucomiss xmm1, xmm0
	jbe .L71551
	movss xmm1, dword ptr [rbp + 80]
	ucomiss xmm1, xmm0
	jbe .L71551
	test al, al
	je .L71551
	mov edi, ebx
	call is_overlay_texture_id
	test al, al
	je .L714ff
	movss xmm2, dword ptr [rbp - 204]
	movss xmm1, dword ptr [rbp - 200]
	movss xmm0, dword ptr [rbp - 196]
	jmp .L71524
.L714ff:
	mov edi, ebx
	call get_runtime_texture_overlay_id
	mov ebx, eax
	test eax, eax
	movss xmm2, dword ptr [rbp - 204]
	movss xmm1, dword ptr [rbp - 200]
	movss xmm0, dword ptr [rbp - 196]
	js .L71551
.L71524:
	mov esi, dword ptr [rbp + 88]
	movss xmm3, dword ptr [rbp + 96]
	movss dword ptr [rsp], xmm3
	mov edi, ebx
	movss xmm3, dword ptr [rbp + 48]
	movss xmm4, dword ptr [rbp + 56]
	movss xmm5, dword ptr [rbp + 64]
	movss xmm6, dword ptr [rbp + 72]
	movss xmm7, dword ptr [rbp + 80]
	call queue_colored_texture_uv_draw
.L71551:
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	int3
	.size drawImagePartSdf, . - drawImagePartSdf
.endif

// Draws a picture with additive blending.
.ifndef FROM_C_drawImageAdd
	.section .text.drawImageAdd,"ax",@progbits
	.globl drawImageAdd
	.type drawImageAdd,@function
drawImageAdd:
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
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .L7163b
	movss xmm0, dword ptr [rip + int_16c820]
	ucomiss xmm0, xmm1
	jbe .L7163b
	ucomiss xmm2, dword ptr [rip + int_16c81c]
	jbe .L7163b
	ucomiss xmm0, xmm2
	jbe .L7163b
	ucomiss xmm3, dword ptr [rip + int_16c81c]
	jbe .L7163b
	ucomiss xmm0, xmm3
	jbe .L7163b
	movss xmm4, dword ptr [rbp + 48]
	ucomiss xmm4, dword ptr [rip + int_16c81c]
	jbe .L7163b
	ucomiss xmm0, xmm4
	jbe .L7163b
	mov esi, dword ptr [rbp + 56]
	mov edi, ecx
	movaps xmm0, xmm1
	movaps xmm1, xmm2
	movaps xmm2, xmm3
	movaps xmm3, xmm4
	call queue_texture_alpha_draw
.L7163b:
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
	int3
	lea rax, [rip + push_rotated_clip_shape]
	jmp inside_434d7
	lea rax, [rip + pop_rotated_clip_shape]
	jmp inside_434d7
	.size drawImageAdd, . - drawImageAdd
.endif

// Draws a colour gradient.
.ifndef FROM_C_drawGradient
	.section .text.drawGradient,"ax",@progbits
	.globl drawGradient
	.type drawGradient,@function
drawGradient:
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
	mov edi, dword ptr [rbp + 48]
	mov esi, dword ptr [rbp + 56]
	movss xmm4, dword ptr [rbp + 72]
	movss xmm5, dword ptr [rbp + 80]
	xor edx, edx
	cmp dword ptr [rbp + 64], 0
	setne dl
	call draw_overlay_line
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
	.size drawGradient, . - drawGradient
.endif

// Blurs an area of the screen.
.ifndef FROM_C_drawBlur
	.section .text.drawBlur,"ax",@progbits
	.globl drawBlur
	.type drawBlur,@function
drawBlur:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 216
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
	ucomiss xmm0, dword ptr [rip + int_16c81c]
	jbe .L7187a
	movss xmm4, dword ptr [rip + int_16c820]
	ucomiss xmm4, xmm0
	jbe .L7187a
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .L7187a
	ucomiss xmm4, xmm1
	jbe .L7187a
	ucomiss xmm2, dword ptr [rip + int_16c81c]
	jbe .L7187a
	ucomiss xmm4, xmm2
	jbe .L7187a
	movaps xmm5, xmm3
	insertps xmm5, xmm2, 16
.if GAME_VERSION == 1002
	.byte 0x66,0x0f,0x3a,0x21,0x2d,0x39,0xb0,0x0f,0x00,0x30
.else
	.byte 0x66,0x0f,0x3a,0x21,0x2d,0xf9,0xb0,0x0f,0x00,0x30
.endif
	shufps xmm5, xmm5, 196
	movaps xmm4, xmmword ptr [rip + overlay_block_16b7f0]
	insertps xmm4, xmm3, 48
	cmpnltps xmm4, xmm5
	movmskps eax, xmm4
	test eax, eax
	jne .L7187a
	mov ebx, dword ptr [rbp + 56]
	movss xmm4, dword ptr [rbp + 48]
	xorps xmm5, xmm5
	ucomiss xmm4, xmm5
	jbe .L7186f
	divss xmm4, dword ptr [rip + int_16c7c0]
	mov edi, 2097151
	movaps xmmword ptr [rbp - 224], xmm2
	movaps xmm2, xmmword ptr [rbp - 224]
	movaps xmmword ptr [rbp - 240], xmm3
	movaps xmm3, xmmword ptr [rbp - 240]
	movss dword ptr [rbp - 200], xmm1
	movss dword ptr [rbp - 196], xmm0
	call queue_full_texture_draw
	movss xmm0, dword ptr [rbp - 196]
	movss xmm1, dword ptr [rbp - 200]
	movaps xmm2, xmmword ptr [rbp - 224]
	movaps xmm3, xmmword ptr [rbp - 240]
.L7186f:
	test bl, bl
	je .L7187a
	mov edi, ebx
	call export_draw_rectangle
.L7187a:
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
	add rsp, 216
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	lea rax, [rip + add_overlay_text_style]
	jmp inside_434d7
	.size drawBlur, . - drawBlur
.endif

// Draws text with a style.
.ifndef FROM_C_drawTextStyled
	.section .text.drawTextStyled,"ax",@progbits
	.globl drawTextStyled
	.type drawTextStyled,@function
drawTextStyled:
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
	movaps xmm4, xmm3
	movaps xmm0, xmm1
	movss xmm3, dword ptr [rbp + 48]
	mov esi, dword ptr [rbp + 56]
	mov rdi, rcx
	movaps xmm1, xmm2
	movaps xmm2, xmm4
	xor edx, edx
	call draw_text_with_style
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
	.size drawTextStyled, . - drawTextStyled
.endif

// Draws text in one of the game's fonts.
.ifndef FROM_C_drawGameText
	.section .text.drawGameText,"ax",@progbits
	.globl drawGameText
	.type drawGameText,@function
drawGameText:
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
	movss dword ptr [rbp - 200], xmm3
	movss dword ptr [rbp - 196], xmm2
	mov rbx, rdx
	mov r14, rcx
	mov esi, 100
	mov rdi, rcx
	call measure_text_length_limited
	dec rax
	cmp rax, 99
	ja .L71a21
	mov rdi, r14
	call find_game_font_number
	test eax, eax
	jle .L71a21
	mov esi, dword ptr [rbp + 64]
	movss xmm3, dword ptr [rbp + 56]
	movss xmm2, dword ptr [rbp + 48]
	mov rdi, rbx
	movss xmm0, dword ptr [rbp - 196]
	movss xmm1, dword ptr [rbp - 200]
	mov edx, eax
	call draw_text_with_style
.L71a21:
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
	.size drawGameText, . - drawGameText
.endif

// Draws text only if the numbers are finite.
.ifndef FROM_C_draw_text_if_finite
	.section .text.draw_text_if_finite,"ax",@progbits
	.globl draw_text_if_finite
	.type draw_text_if_finite,@function
draw_text_if_finite:
	push rbp
	mov rbp, rsp
	ucomiss xmm0, dword ptr [rip + int_16c81c]
	jbe .L71aa7
	movss xmm3, dword ptr [rip + int_16c820]
	ucomiss xmm3, xmm0
	jbe .L71aa7
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .L71aa7
	ucomiss xmm3, xmm1
	jbe .L71aa7
	ucomiss xmm2, dword ptr [rip + int_16c81c]
	jbe .L71aa7
	ucomiss xmm3, xmm2
	jbe .L71aa7
	pop rbp
	jmp export_draw_texture_by_name
.L71aa7:
	pop rbp
	ret
	.size draw_text_if_finite, . - draw_text_if_finite
.endif

// Draws a picture only if all numbers are finite.
.ifndef FROM_C_draw_image_if_finite
	.section .text.draw_image_if_finite,"ax",@progbits
	.globl draw_image_if_finite
	.type draw_image_if_finite,@function
draw_image_if_finite:
	push rbp
	mov rbp, rsp
	ucomiss xmm0, dword ptr [rip + int_16c81c]
	jbe .L71c46
	movss xmm5, dword ptr [rip + int_16c820]
	ucomiss xmm5, xmm0
	jbe .L71c46
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe .L71c46
	ucomiss xmm5, xmm1
	jbe .L71c46
	ucomiss xmm2, dword ptr [rip + int_16c81c]
	jbe .L71c46
	ucomiss xmm5, xmm2
	jbe .L71c46
	ucomiss xmm3, dword ptr [rip + int_16c81c]
	jbe .L71c46
	ucomiss xmm5, xmm3
	jbe .L71c46
	ucomiss xmm4, dword ptr [rip + int_16c81c]
	jbe .L71c46
	ucomiss xmm5, xmm4
	jbe .L71c46
	pop rbp
	jmp export_texture_size_wrapper
.L71c46:
	pop rbp
	ret
	.size draw_image_if_finite, . - draw_image_if_finite
.endif

// Unsure: forwards to another function.
.ifndef FROM_C_forward_overlay_query
	.section .text.forward_overlay_query,"ax",@progbits
	.globl forward_overlay_query
	.type forward_overlay_query,@function
forward_overlay_query:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp pop_clip_shape
	.size forward_overlay_query, . - forward_overlay_query
.endif

// Checks that eight numbers are finite.
.ifndef FROM_C_check_part_draw_numbers
	.section .text.check_part_draw_numbers,"ax",@progbits
	.globl check_part_draw_numbers
	.type check_part_draw_numbers,@function
check_part_draw_numbers:
	xor eax, eax
	ucomiss xmm0, dword ptr [rip + int_16c81c]
	jbe inside_71e19
	movss xmm8, dword ptr [rip + int_16c820]
	ucomiss xmm8, xmm0
	jbe inside_71e19
	xor eax, eax
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jbe inside_71e19
	ucomiss xmm8, xmm1
	jbe inside_71e19
	xor eax, eax
	ucomiss xmm2, dword ptr [rip + int_16c81c]
	jbe inside_71e19
	ucomiss xmm8, xmm2
	.byte 0x76,0x7e
	xor eax, eax
	ucomiss xmm3, dword ptr [rip + int_16c81c]
	.byte 0x76,0x73
	ucomiss xmm8, xmm3
	.byte 0x76,0x6d
	xor eax, eax
	ucomiss xmm4, dword ptr [rip + int_16c81c]
	.byte 0x76,0x62
	ucomiss xmm8, xmm4
	.byte 0x76,0x5c
	xor eax, eax
	ucomiss xmm5, dword ptr [rip + int_16c81c]
	.byte 0x76,0x51
	ucomiss xmm8, xmm5
	.byte 0x76,0x4b
	xor eax, eax
	ucomiss xmm6, dword ptr [rip + int_16c81c]
	.byte 0x76,0x40
	ucomiss xmm8, xmm6
	.byte 0x76,0x3a
	xor eax, eax
	ucomiss xmm7, dword ptr [rip + int_16c81c]
	.byte 0x76,0x2f
	ucomiss xmm8, xmm7
	.byte 0x76,0x29
	.size check_part_draw_numbers, . - check_part_draw_numbers
.endif

// Tells whether a screen message with this id exists.
.ifndef FROM_C_is_hud_message_present
	.section .text.is_hud_message_present,"ax",@progbits
	.globl is_hud_message_present
	.type is_hud_message_present,@function
is_hud_message_present:
	push rbp
	mov rbp, rsp
	mov eax, 4
	lea rcx, [rip + data_36f080]
.L78e09:
	test edi, edi
	je .L78e19
	cmp dword ptr [rax + rcx - 4], 0
	je .L78e19
	cmp dword ptr [rax + rcx], edi
	je .L78e29
.L78e19:
	add rax, 40
	cmp rax, 964
	jne .L78e09
	xor eax, eax
	jmp .L78e2b
.L78e29:
	mov al, 1
.L78e2b:
	pop rbp
	ret
	.size is_hud_message_present, . - is_hud_message_present
.endif

// Clears the screen message with this id.
.ifndef FROM_C_remove_hud_message_by_id
	.section .text.remove_hud_message_by_id,"ax",@progbits
	.globl remove_hud_message_by_id
	.type remove_hud_message_by_id,@function
remove_hud_message_by_id:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	lea r14, [rip + data_36f080]
.L78e3d:
	test edi, edi
	je .L78e4f
	cmp dword ptr [rbx + r14], 0
	je .L78e4f
	cmp dword ptr [rbx + r14 + 4], edi
	je .L78e60
.L78e4f:
	add rbx, 40
	cmp rbx, 960
	jne .L78e3d
	xor eax, eax
	jmp .L78e8d
.L78e60:
	mov rdi, qword ptr [rbx + r14 + 16]
	call free
	mov rdi, qword ptr [rbx + r14 + 24]
	call free
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + r14 + 16], xmm0
	movups xmmword ptr [rbx + r14], xmm0
	mov qword ptr [rbx + r14 + 32], 0
	mov al, 1
.L78e8d:
	pop rbx
	pop r14
	pop rbp
	ret
	.size remove_hud_message_by_id, . - remove_hud_message_by_id
.endif

// Stores a value in the screen message with this id.
.ifndef FROM_C_set_hud_message_result
	.section .text.set_hud_message_result,"ax",@progbits
	.globl set_hud_message_result
	.type set_hud_message_result,@function
set_hud_message_result:
	push rbp
	mov rbp, rsp
	xor eax, eax
	lea rcx, [rip + data_36f080]
.L78e9f:
	test edi, edi
	je .L78eaf
	cmp dword ptr [rax + rcx], 0
	je .L78eaf
	cmp dword ptr [rax + rcx + 4], edi
	je .L78ebf
.L78eaf:
	add rax, 40
	cmp rax, 960
	jne .L78e9f
	xor eax, eax
	jmp .L78ec5
.L78ebf:
	mov dword ptr [rax + rcx + 32], esi
	mov al, 1
.L78ec5:
	pop rbp
	ret
	.size set_hud_message_result, . - set_hud_message_result
.endif

// Shows a hint on screen for some seconds.
.ifndef FROM_C_hudHint
	.section .text.hudHint,"ax",@progbits
	.globl hudHint
	.type hudHint,@function
hudHint:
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
	movss dword ptr [rbp - 196], xmm2
	mov rbx, rdx
	mov r14, rcx
	call is_on_script_thread
	test al, al
	je .L79bb8
	mov esi, 255
	mov rdi, rbx
	xor edx, edx
	call check_display_text
	test al, al
	je .L79bb8
	test r14, r14
	je .L79b6e
	cmp byte ptr [r14], 0
	je .L79b6e
	mov esi, 255
	mov rdi, r14
	xor edx, edx
	call check_display_text
	test al, al
	je .L79bb8
.L79b6e:
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rbp - 196]
	ucomiss xmm1, xmm0
	jbe .L79bb8
	movss xmm0, dword ptr [rip + int_16c768]
	ucomiss xmm0, dword ptr [rbp - 196]
	jb .L79bb8
	movss xmm0, dword ptr [rbp - 196]
	mulss xmm0, dword ptr [rip + int_16c578]
	cvttss2si rcx, xmm0
	inc ecx
	mov edi, 3
	mov rsi, r14
	mov rdx, rbx
	call add_hud_message
	jmp .L79bba
.L79bb8:
	xor eax, eax
.L79bba:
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
	lea rax, [rip + remove_persistent_hud_message]
	jmp inside_434d7
	lea rax, [rip + is_persistent_hud_message]
	jmp inside_434d7
	lea rax, [rip + post_hud_message]
	jmp inside_434d7
	lea rax, [rip + remove_posted_hud_message]
	jmp inside_434d7
	lea rax, [rip + get_hud_post_count]
	jmp inside_434d7
	.size hudHint, . - hudHint
.endif

// Shows a notice on screen for some seconds.
.ifndef FROM_C_hudNotice
	.section .text.hudNotice,"ax",@progbits
	.globl hudNotice
	.type hudNotice,@function
hudNotice:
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
	movss dword ptr [rbp - 196], xmm2
	mov rbx, rdx
	mov r14d, ecx
	call is_on_script_thread
	test al, al
	je .L79d13
	cmp r14d, 11
	je .L79caf
	cmp r14d, 4
	jne .L79d13
.L79caf:
	mov esi, 255
	mov rdi, rbx
	xor edx, edx
	call check_display_text
	test al, al
	je .L79d13
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rbp - 196]
	ucomiss xmm1, xmm0
	jbe .L79d13
	movss xmm0, dword ptr [rip + int_16c768]
	ucomiss xmm0, dword ptr [rbp - 196]
	jb .L79d13
	xor edi, edi
	cmp r14d, 4
	sete dil
	movss xmm0, dword ptr [rbp - 196]
	mulss xmm0, dword ptr [rip + int_16c578]
	xor edi, 5
	cvttss2si rcx, xmm0
	inc ecx
	xor esi, esi
	mov rdx, rbx
	call add_hud_message
	jmp .L79d15
.L79d13:
	xor eax, eax
.L79d15:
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
	lea rax, [rip + ignore_hud_call]
	jmp inside_434d7
	lea rax, [rip + show_game_notification]
	jmp inside_434d7
	lea rax, [rip + inside_7a1aa]
	jmp inside_434d7
	lea rax, [rip + is_game_notification_showing]
	jmp inside_434d7
	lea rax, [rip + is_game_notification_recorded]
	jmp inside_434d7
	lea rax, [rip + remove_game_notification]
	jmp inside_434d7
	lea rax, [rip + open_choice_list_wrapper]
	jmp inside_434d7
	lea rax, [rip + update_choice_list_short]
	jmp inside_434d7
	lea rax, [rip + take_choice_list_result_again]
	jmp inside_434d7
	lea rax, [rip + get_choice_list_state]
	jmp inside_434d7
	lea rax, [rip + find_choice_list]
	jmp inside_434d7
	.size hudNotice, . - hudNotice
.endif

// Shows a text for a number of milliseconds.
.ifndef FROM_C_show_timed_subtitle
	.section .text.show_timed_subtitle,"ax",@progbits
	.globl show_timed_subtitle
	.type show_timed_subtitle,@function
show_timed_subtitle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	mov r15, rdi
	xor r14d, r14d
	call is_on_script_thread
	test al, al
	je .L79e80
	xor r14d, r14d
	mov esi, 255
	mov rdi, r15
	xor edx, edx
	call check_display_text
	cmp ebx, 60000
	ja .L79e80
	test al, al
	je .L79e80
	mov edi, 1
	xor esi, esi
	mov rdx, r15
	mov ecx, ebx
	call add_hud_message
	xor r14d, r14d
	test eax, eax
	setne r14b
.L79e80:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size show_timed_subtitle, . - show_timed_subtitle
.endif

// Puts a message into a free screen message slot.
.ifndef FROM_C_add_hud_message
	.section .text.add_hud_message,"ax",@progbits
	.globl add_hud_message
	.type add_hud_message,@function
add_hud_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov dword ptr [rbp - 44], ecx
	mov r12, rdx
	mov r15, rsi
	mov r14d, edi
	mov eax, edi
	and eax, -3
	lea r13, [rip + data_36f080]
	cmp eax, 1
	jne .L79efb
	xor ebx, ebx
.L79ebb:
	cmp dword ptr [rbx + r13], r14d
	je .L79ed0
	add rbx, 40
	cmp rbx, 960
	jne .L79ebb
	jmp .L79efb
.L79ed0:
	mov rdi, qword ptr [rbx + r13 + 16]
	call free
	mov rdi, qword ptr [rbx + r13 + 24]
	call free
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + r13 + 16], xmm0
	movups xmmword ptr [rbx + r13], xmm0
	mov qword ptr [rbx + r13 + 32], 0
.L79efb:
	xor ebx, ebx
	xor eax, eax
.L79eff:
	mov rcx, rbx
	lea rbx, [rax + r13]
	test rcx, rcx
	cmovne rbx, rcx
	cmp dword ptr [rax + r13], 0
	cmovne rbx, rcx
	add rax, 40
	cmp rax, 960
	jne .L79eff
	xor r13d, r13d
	test rbx, rbx
	je .L79f8e
	mov rdi, r12
	call duplicate_text
	test rax, rax
	je .L79f8e
	mov r12, rax
	mov r13d, dword ptr [rip + int_1ebb4c]
	lea eax, [r13 + 1]
	mov dword ptr [rip + int_1ebb4c], eax
	call get_game_tick_time
	mov ecx, eax
	test r15, r15
	je .L79f6d
	cmp byte ptr [r15], 0
	je .L79f6d
	mov rdi, r15
	mov r15d, ecx
	call duplicate_text
	mov ecx, r15d
	jmp .L79f6f
.L79f6d:
	xor eax, eax
.L79f6f:
	mov dword ptr [rbx], r14d
	mov dword ptr [rbx + 4], r13d
	mov dword ptr [rbx + 8], ecx
	mov ecx, dword ptr [rbp - 44]
	mov dword ptr [rbx + 12], ecx
	mov qword ptr [rbx + 16], rax
	mov qword ptr [rbx + 24], r12
	mov dword ptr [rbx + 32], 4294967295
.L79f8e:
	mov eax, r13d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_hud_message, . - add_hud_message
.endif

// Removes the subtitle message.
.ifndef FROM_C_clear_subtitle_message
	.section .text.clear_subtitle_message,"ax",@progbits
	.globl clear_subtitle_message
	.type clear_subtitle_message,@function
clear_subtitle_message:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	call is_on_script_thread
	test al, al
	je .L7a003
	xor ebx, ebx
	lea r14, [rip + data_36f080]
.L79fbb:
	cmp dword ptr [rbx + r14], 1
	je .L79fd3
	add rbx, 40
	cmp rbx, 960
	jne .L79fbb
	xor ebx, ebx
	jmp .L7a003
.L79fd3:
	mov rdi, qword ptr [rbx + r14 + 16]
	call free
	mov rdi, qword ptr [rbx + r14 + 24]
	call free
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + r14 + 16], xmm0
	movups xmmword ptr [rbx + r14], xmm0
	mov qword ptr [rbx + r14 + 32], 0
	mov ebx, 1
.L7a003:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size clear_subtitle_message, . - clear_subtitle_message
.endif

// Copies the current subtitle text.
.ifndef FROM_C_get_subtitle_text
	.section .text.get_subtitle_text,"ax",@progbits
	.globl get_subtitle_text
	.type get_subtitle_text,@function
get_subtitle_text:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, rdi
	xor eax, eax
	lea rcx, [rip + data_36f080]
	lea rdi, [rip + data_15b0c2]
.L7a023:
	cmp dword ptr [rax + rcx], 1
	je .L7a037
	add rax, 40
	cmp rax, 960
	jne .L7a023
	jmp .L7a03c
.L7a037:
	mov rdi, qword ptr [rax + rcx + 24]
.L7a03c:
	pop rbp
	jmp copy_text_to_buffer
	.size get_subtitle_text, . - get_subtitle_text
.endif

// Removes a message of the third kind by id.
.ifndef FROM_C_remove_persistent_hud_message
	.section .text.remove_persistent_hud_message,"ax",@progbits
	.globl remove_persistent_hud_message
	.type remove_persistent_hud_message,@function
remove_persistent_hud_message:
	push rbp
	mov rbp, rsp
	mov esi, edi
	mov edi, 3
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_7a053
inside_7a053:
	test esi, esi
	je .L7a089
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	lea r14, [rip + data_36f080]
.L7a067:
	test edi, edi
	je .L7a078
	cmp dword ptr [rbx + r14], edi
	jne .L7a078
	cmp dword ptr [rbx + r14 + 4], esi
	je .L7a08c
.L7a078:
	add rbx, 40
	cmp rbx, 960
	jne .L7a067
	xor eax, eax
	jmp .L7a0b9
.L7a089:
	xor eax, eax
	ret
.L7a08c:
	mov rdi, qword ptr [rbx + r14 + 16]
	call free
	mov rdi, qword ptr [rbx + r14 + 24]
	call free
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + r14 + 16], xmm0
	movups xmmword ptr [rbx + r14], xmm0
	mov qword ptr [rbx + r14 + 32], 0
	mov al, 1
.L7a0b9:
	pop rbx
	pop r14
	pop rbp
	ret
	.size remove_persistent_hud_message, . - remove_persistent_hud_message
.endif

// Tells whether a message of the third kind exists.
.ifndef FROM_C_is_persistent_hud_message
	.section .text.is_persistent_hud_message,"ax",@progbits
	.globl is_persistent_hud_message
	.type is_persistent_hud_message,@function
is_persistent_hud_message:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test edi, edi
	je .L7a0f4
	mov ecx, 4
	lea rdx, [rip + data_36f080]
.L7a0d4:
	cmp dword ptr [rcx + rdx - 4], 3
	jne .L7a0e0
	cmp dword ptr [rcx + rdx], edi
	je .L7a0ef
.L7a0e0:
	add rcx, 40
	cmp rcx, 964
	jne .L7a0d4
	jmp .L7a0f4
.L7a0ef:
	mov eax, 1
.L7a0f4:
	pop rbp
	ret
	.size is_persistent_hud_message, . - is_persistent_hud_message
.endif

// Adds a timed message of the second kind and counts it.
.ifndef FROM_C_post_hud_message
	.section .text.post_hud_message,"ax",@progbits
	.globl post_hud_message
	.type post_hud_message,@function
post_hud_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	mov r14, rdi
	xor r15d, r15d
	call is_on_script_thread
	test al, al
	je .L7a146
	xor r15d, r15d
	mov esi, 511
	mov rdi, r14
	xor edx, edx
	call check_display_text
	lea ecx, [rbx - 1]
	cmp ecx, 29999
	ja .L7a146
	test al, al
	je .L7a146
	mov edi, 2
	xor esi, esi
	mov rdx, r14
	mov ecx, ebx
	call add_hud_message
	mov r15d, eax
.L7a146:
	cmp r15d, 1
	sbb dword ptr [rip + overlay_int_36ff80], -1
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size post_hud_message, . - post_hud_message
.endif

// Removes a message of the second kind by id.
.ifndef FROM_C_remove_posted_hud_message
	.section .text.remove_posted_hud_message,"ax",@progbits
	.globl remove_posted_hud_message
	.type remove_posted_hud_message,@function
remove_posted_hud_message:
	push rbp
	mov rbp, rsp
	mov esi, edi
	mov edi, 2
	call inside_7a053
	movzx eax, al
	pop rbp
	ret
	.size remove_posted_hud_message, . - remove_posted_hud_message
.endif

// Returns the counter of posted messages.
.ifndef FROM_C_get_hud_post_count
	.section .text.get_hud_post_count,"ax",@progbits
	.globl get_hud_post_count
	.type get_hud_post_count,@function
get_hud_post_count:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + overlay_int_36ff80]
	pop rbp
	ret
	.size get_hud_post_count, . - get_hud_post_count
.endif

// Does nothing.
.ifndef FROM_C_ignore_hud_call
	.section .text.ignore_hud_call,"ax",@progbits
	.globl ignore_hud_call
	.type ignore_hud_call,@function
ignore_hud_call:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp edi, 11
	sete al
	cmp edi, 4
	lea eax, [rax + 4*rax]
	cmovne edi, eax
	pop rbp
	jmp inside_7a053
	.size ignore_hud_call, . - ignore_hud_call
.endif

// Per frame update of script cards, their timeouts and pad blocking.
.ifndef FROM_C_update_script_hud_cards
	.section .text.update_script_hud_cards,"ax",@progbits
	.globl update_script_hud_cards
	.type update_script_hud_cards,@function
update_script_hud_cards:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	call get_game_tick_time
	mov dword ptr [rip + int_38eba4], eax
	cmp byte ptr [rip + byte_38eba9], 1
	jne .L89f47
	call read_pad_sticks
.L89f47:
	cmp dword ptr [rip + overlay_int_38ee30], 0
	je .L8a15b
	xor r14d, r14d
	lea rbx, [rip + overlay_data_38ebb0]
	xor r15d, r15d
.L89f61:
	cmp byte ptr [r15 + rbx + 16], 0
	je .L89fb2
	call get_game_tick_time
	sub eax, dword ptr [r15 + rbx + 8]
	cmp eax, dword ptr [r15 + rbx + 12]
	jae .L89f8f
	lea rax, [rbx + r15]
	test r14, r14
	je .L89f8a
	mov ecx, dword ptr [rax]
	cmp ecx, dword ptr [r14]
	jle .L89fb2
.L89f8a:
	mov r14, rax
	jmp .L89fb2
.L89f8f:
	mov byte ptr [r15 + rbx + 16], 0
	mov rdi, qword ptr [r15 + rbx + 24]
	call free
	mov rdi, qword ptr [r15 + rbx + 32]
	call free
	xorps xmm0, xmm0
	movups xmmword ptr [r15 + rbx + 24], xmm0
.L89fb2:
	add r15, 40
	cmp r15, 640
	jne .L89f61
	call export_is_phone_open_again
	test eax, eax
	setne r15b
	je .L89ffb
	cmp byte ptr [rip + overlay_byte_38ee38], 0
	jne .L8a015
	test r14, r14
	je .L8a015
	mov byte ptr [r14 + 17], 1
	mov edi, dword ptr [r14 + 4]
	test edi, edi
	je .L8a026
	call export_is_phone_open
	mov ecx, dword ptr [r14]
	test eax, eax
	je .L8a029
	mov dword ptr [rip + overlay_int_38ee34], ecx
	jmp .L8a029
.L89ffb:
	cmp dword ptr [rip + overlay_int_38ee34], 0
	je .L8a015
	mov dword ptr [rip + overlay_int_38ee34], 0
	xor edi, edi
	call export_is_phone_open
.L8a015:
	mov byte ptr [rip + overlay_byte_38ee38], r15b
	test r14, r14
	jne .L8a059
	jmp .L8a15b
.L8a026:
	mov ecx, dword ptr [r14]
.L8a029:
	lea rdx, [rip + aIdD]
	lea rbx, [rbp - 96]
	mov esi, 32
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	lea rdi, [rip + aPhoneCard]
	mov rsi, rbx
	call export_queue_event
	mov byte ptr [rip + overlay_byte_38ee38], r15b
.L8a059:
	call return_one
	test eax, eax
	je .L8a15b
	movss xmm0, dword ptr [rip + overlay_int_16c734]
	movss xmm1, dword ptr [rip + int_16ca5c]
	movss xmm2, dword ptr [rip + overlay_int_16ca60]
	movss xmm3, dword ptr [rip + overlay_int_16c8b0]
	movss xmm4, dword ptr [rip + int_16c7c0]
	xorps xmm5, xmm5
	mov edi, 168563430
	mov esi, 168563430
	xor edx, edx
	call draw_overlay_line
	mov rdi, qword ptr [r14 + 24]
	xorps xmm0, xmm0
	lea rbx, [rbp - 96]
	movups xmmword ptr [rbx + 4], xmm0
	movups xmmword ptr [rbx + 48], xmm0
	movups xmmword ptr [rbx + 36], xmm0
	movups xmmword ptr [rbx + 20], xmm0
	mov r15d, 64
	mov dword ptr [rbx], r15d
	movabs rax, -12812612275533775
	mov qword ptr [rbx + 8], rax
	mov r12d, 2
	mov dword ptr [rbx + 56], r12d
	movss xmm0, dword ptr [rip + overlay_int_16c904]
	movss xmm1, dword ptr [rip + overlay_int_16ca64]
	movss xmm2, dword ptr [rip + int_16c78c]
	movss xmm3, dword ptr [rip + overlay_int_16c864]
	mov rsi, rbx
	call draw_overlay_text
	mov rdi, qword ptr [r14 + 32]
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 4], xmm0
	movups xmmword ptr [rbx + 48], xmm0
	movups xmmword ptr [rbx + 36], xmm0
	movups xmmword ptr [rbx + 20], xmm0
	mov dword ptr [rbx], r15d
	movabs rax, -3278133789
	mov qword ptr [rbx + 8], rax
	mov dword ptr [rbx + 56], r12d
	movss xmm1, dword ptr [rip + overlay_int_16c88c]
	movss xmm3, dword ptr [rip + overlay_int_16c998]
	lea rsi, [rbp - 96]
	movss xmm0, dword ptr [rip + overlay_int_16c904]
	movss xmm2, dword ptr [rip + int_16c78c]
	call draw_overlay_text
.L8a15b:
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size update_script_hud_cards, . - update_script_hud_cards
.endif

// Script function that shows a card with a title and a text.
.ifndef FROM_C_hudTextCard
	.section .text.hudTextCard,"ax",@progbits
	.globl hudTextCard
	.type hudTextCard,@function
hudTextCard:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 184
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
	movss dword ptr [rbp - 228], xmm3
	mov r15, rdx
	mov r14, rcx
	xor ebx, ebx
	call is_on_script_thread
	test al, al
	je .L8a51f
	mov rdi, r14
	call is_printable_card_text
	test al, al
	je .L8a51f
	mov r13d, dword ptr [rbp + 48]
	mov rdi, r15
	call is_printable_card_text
	test r13d, r13d
	js .L8a51f
	movss xmm0, dword ptr [rip + int_16c768]
	movss xmm1, dword ptr [rbp - 228]
	ucomiss xmm0, xmm1
	jb .L8a51f
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jbe .L8a51f
	test al, al
	je .L8a51f
	mov rdi, r14
	call duplicate_text
	mov r14, rax
	mov rdi, r15
	call duplicate_text
	mov r15, rax
	test r14, r14
	je .L8a50f
	test r15, r15
	je .L8a50f
	mov eax, dword ptr [rip + overlay_int_38ee30]
	lea ecx, [rax + 15]
	test eax, eax
	cmovns ecx, eax
	and ecx, -16
	sub eax, ecx
	cdqe
	lea rax, [rax + 4*rax]
	lea rcx, [rip + overlay_data_38ebb0]
	lea r12, [rcx + 8*rax]
	cmp byte ptr [r12 + 16], 0
	je .L8a4b5
	mov rdi, r12
	call hide_hud_card
.L8a4b5:
	call export_is_phone_open_again
	mov ebx, dword ptr [rip + overlay_int_38ee30]
	inc ebx
	mov dword ptr [rip + overlay_int_38ee30], ebx
	call get_game_tick_time
	movss xmm0, dword ptr [rbp - 228]
	mulss xmm0, dword ptr [rip + int_16c578]
	cvttss2si rcx, xmm0
	inc ecx
	mov dword ptr [r12], ebx
	mov dword ptr [r12 + 4], r13d
	mov dword ptr [r12 + 8], eax
	mov dword ptr [r12 + 12], ecx
	mov byte ptr [r12 + 16], 1
	mov byte ptr [r12 + 17], 0
	mov qword ptr [r12 + 24], r14
	mov qword ptr [r12 + 32], r15
	jmp .L8a51f
.L8a50f:
	mov rdi, r14
	call free
	mov rdi, r15
	call free
.L8a51f:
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	lea rax, [rip + get_hud_card_status]
	jmp inside_434d7
	lea rax, [rip + get_hud_card_result]
	jmp inside_434d7
	lea rax, [rip + remove_hud_card]
	jmp inside_434d7
	lea rax, [rip + is_null_id_in_script]
	jmp inside_434d7
	lea rax, [rip + return_zero_stub_8a9cc]
	jmp inside_434d7
	lea rax, [rip + return_minus_one_stub_8a9d4]
	jmp inside_434d7
	lea rax, [rip + report_saves_not_supported]
	jmp inside_434d7
	lea rax, [rip + get_empty_save_text]
	jmp inside_434d7
	lea rax, [rip + return_no_save_stub]
	jmp inside_434d7
	lea rax, [rip + return_no_save_copy_stub]
	jmp inside_434d7
	lea rax, [rip + return_no_save_restore_stub]
	jmp inside_434d7
	lea rax, [rip + clear_save_text_and_fail]
	jmp inside_434d7
	.size hudTextCard, . - hudTextCard
.endif

// Hides a card and releases the pad block it holds.
.ifndef FROM_C_hide_hud_card
	.section .text.hide_hud_card,"ax",@progbits
	.globl hide_hud_card
	.type hide_hud_card,@function
hide_hud_card:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov byte ptr [rdi + 16], 0
	mov rdi, qword ptr [rdi + 24]
	call free
	mov rdi, qword ptr [rbx + 32]
	call free
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 24], xmm0
	mov eax, dword ptr [rip + overlay_int_38ee34]
	cmp eax, dword ptr [rbx]
	jne .L8a8bd
	mov dword ptr [rip + overlay_int_38ee34], 0
	xor edi, edi
	add rsp, 8
	pop rbx
	pop rbp
	jmp export_is_phone_open
.L8a8bd:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size hide_hud_card, . - hide_hud_card
.endif

// Returns a status code for a card id.
.ifndef FROM_C_get_hud_card_status
	.section .text.get_hud_card_status,"ax",@progbits
	.globl get_hud_card_status
	.type get_hud_card_status,@function
get_hud_card_status:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, edi
	mov ebx, 4294967295
	call is_on_script_thread
	test al, al
	je .L8a910
	mov eax, 16
	lea rcx, [rip + overlay_data_38ebb0]
.L8a8e8:
	test r14d, r14d
	jle .L8a8f4
	cmp dword ptr [rax + rcx - 16], r14d
	je .L8a902
.L8a8f4:
	add rax, 40
	cmp rax, 656
	jne .L8a8e8
	jmp .L8a910
.L8a902:
	xor edx, edx
	cmp byte ptr [rax + rcx], 0
	sete dl
	lea ebx, [rdx + 4*rdx]
	inc ebx
.L8a910:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_hud_card_status, . - get_hud_card_status
.endif

// Returns a stored byte of a card by id.
.ifndef FROM_C_get_hud_card_result
	.section .text.get_hud_card_result,"ax",@progbits
	.globl get_hud_card_result
	.type get_hud_card_result,@function
get_hud_card_result:
	push rbp
	mov rbp, rsp
	xor eax, eax
	lea rcx, [rip + overlay_data_38ebb0]
.L8a924:
	test edi, edi
	jle .L8a92d
	cmp dword ptr [rax + rcx], edi
	je .L8a93d
.L8a92d:
	add rax, 40
	cmp rax, 640
	jne .L8a924
	xor eax, eax
	jmp .L8a942
.L8a93d:
	movzx eax, byte ptr [rax + rcx + 17]
.L8a942:
	pop rbp
	ret
	.size get_hud_card_result, . - get_hud_card_result
.endif

// Removes a card by id and releases its pad block.
.ifndef FROM_C_remove_hud_card
	.section .text.remove_hud_card,"ax",@progbits
	.globl remove_hud_card
	.type remove_hud_card,@function
remove_hud_card:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call is_on_script_thread
	test al, al
	je .L8a973
	xor eax, eax
	lea rdi, [rip + overlay_data_38ebb0]
.L8a95e:
	test ebx, ebx
	jle .L8a967
	cmp dword ptr [rax + rdi], ebx
	je .L8a97a
.L8a967:
	add rax, 40
	cmp rax, 640
	jne .L8a95e
.L8a973:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L8a97a:
	cmp byte ptr [rax + rdi + 16], 0
	je .L8a98f
	add rdi, rax
	add rsp, 8
	pop rbx
	pop rbp
	jmp hide_hud_card
.L8a98f:
	cmp dword ptr [rip + overlay_int_38ee34], ebx
	jne .L8a973
	mov dword ptr [rip + overlay_int_38ee34], 0
	xor edi, edi
	add rsp, 8
	pop rbx
	pop rbp
	jmp export_is_phone_open
	.size remove_hud_card, . - remove_hud_card
.endif

// Draws a box with colors and rounded or beveled parts from rectangles.
.ifndef FROM_C_draw_bordered_box
	.section .text.draw_bordered_box,"ax",@progbits
	.globl draw_bordered_box
	.type draw_bordered_box,@function
draw_bordered_box:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movss dword ptr [rbp - 12], xmm0
	mov rbx, rdi
	mov rdi, rsi
	call pack_float_color
	mov rdi, rbx
	movss xmm0, dword ptr [rbp - 12]
	mov esi, eax
	add rsp, 8
	pop rbx
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_93f8c
inside_93f8c:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov ebx, esi
	mov r14, rdi
	movss xmm1, dword ptr [rdi + 8]
	movss xmm4, dword ptr [rdi]
	movss xmm2, dword ptr [rdi + 4]
	movaps xmm5, xmm1
	subss xmm5, xmm4
	movss xmm3, dword ptr [rdi + 12]
	movaps xmm6, xmm3
	subss xmm6, xmm2
	movaps xmm7, xmm5
	cmpunordss xmm7, xmm5
	movaps xmm8, xmm7
	andps xmm8, xmm6
	minss xmm6, xmm5
	andnps xmm7, xmm6
	orps xmm7, xmm8
	mulss xmm7, dword ptr [rip + int_16c700]
	movaps xmm6, xmm0
	cmpunordss xmm6, xmm0
	movaps xmm5, xmm6
	andps xmm5, xmm7
	minss xmm7, xmm0
	andnps xmm6, xmm7
	orps xmm6, xmm5
	ucomiss xmm6, dword ptr [rip + int_16c738]
	jae .L9401f
	mov rdi, r14
	mov esi, ebx
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp draw_clipped_rect
.L9401f:
	movss xmm0, dword ptr [rip + int_16c5f8]
	ucomiss xmm0, xmm6
	movss xmm0, dword ptr [rip + int_16c700]
	mulss xmm0, xmm6
	cvttss2si eax, xmm0
	mov r12d, 4
	cmova r12d, eax
	test r12d, r12d
	jle .L94170
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r12d
	movaps xmm1, xmm6
	divss xmm1, xmm0
	movss xmm0, dword ptr [rip + int_16c700]
	movaps xmmword ptr [rbp - 80], xmm1
	mulss xmm0, xmm1
	movss dword ptr [rbp - 64], xmm0
	xor r13d, r13d
	movaps xmm0, xmm6
	mulss xmm0, xmm6
	movss dword ptr [rbp - 60], xmm0
	lea r15, [rbp - 56]
	movaps xmmword ptr [rbp - 96], xmm6
.L94088:
	xorps xmm1, xmm1
	cvtsi2ss xmm1, r13d
	movaps xmm0, xmmword ptr [rbp - 80]
	mulss xmm1, xmm0
	movaps xmm3, xmm0
	movaps xmm0, xmm6
	subss xmm0, xmm1
	movaps xmm2, xmm1
	movaps xmmword ptr [rbp - 128], xmm1
	subss xmm0, dword ptr [rbp - 64]
	mulss xmm0, xmm0
	movss xmm1, dword ptr [rbp - 60]
	subss xmm1, xmm0
	xorps xmm0, xmm0
	sqrtss xmm0, xmm1
	subss xmm6, xmm0
	movaps xmmword ptr [rbp - 112], xmm6
	movsd xmm0, qword ptr [r14]
	movaps xmm1, xmm6
	insertps xmm1, xmm2, 16
	addps xmm1, xmm0
	movlps qword ptr [rbp - 56], xmm1
	movss xmm0, dword ptr [r14 + 8]
	subss xmm0, xmm6
	movss dword ptr [rbp - 48], xmm0
	movshdup xmm0, xmm1
	addss xmm0, xmm3
	movss dword ptr [rbp - 44], xmm0
	mov rdi, r15
	mov esi, ebx
	call draw_clipped_rect
	movaps xmm0, xmmword ptr [rbp - 80]
	movaps xmm1, xmmword ptr [rbp - 112]
	insertps xmm0, xmm1, 16
	addss xmm1, dword ptr [r14]
	movss dword ptr [rbp - 56], xmm1
	movss xmm1, dword ptr [r14 + 12]
	subss xmm1, dword ptr [rbp - 128]
	movaps xmm2, xmm1
	insertps xmm2, dword ptr [r14 + 8], 16
	subps xmm2, xmm0
	movlps qword ptr [rbp - 52], xmm2
	movss dword ptr [rbp - 44], xmm1
	mov rdi, r15
	mov esi, ebx
	call draw_clipped_rect
	movaps xmm6, xmmword ptr [rbp - 96]
	inc r13d
	cmp r12d, r13d
	jne .L94088
	movss xmm4, dword ptr [r14]
	movss xmm2, dword ptr [r14 + 4]
	movss xmm1, dword ptr [r14 + 8]
	movss xmm3, dword ptr [r14 + 12]
.L94170:
	lea rdi, [rbp - 56]
	movss dword ptr [rdi], xmm4
	addss xmm2, xmm6
	movss dword ptr [rdi + 4], xmm2
	movss dword ptr [rdi + 8], xmm1
	subss xmm3, xmm6
	movss dword ptr [rdi + 12], xmm3
	mov esi, ebx
	call draw_clipped_rect
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_bordered_box, . - draw_bordered_box
.endif

// Packs four float color parts into one 32 bit color.
.ifndef FROM_C_pack_float_color
	.section .text.pack_float_color,"ax",@progbits
	.globl pack_float_color
	.type pack_float_color,@function
pack_float_color:
	push rbp
	mov rbp, rsp
	movss xmm4, dword ptr [rdi]
	movss xmm0, dword ptr [rip + int_16c594]
	movaps xmm2, xmm0
	minss xmm2, xmm4
	xorps xmm1, xmm1
	cmpltss xmm4, xmm1
	andnps xmm4, xmm2
	movss xmm2, dword ptr [rip + int_16c898]
	mulss xmm4, xmm2
	movss xmm3, dword ptr [rip + int_16c700]
	addss xmm4, xmm3
	cvttss2si rax, xmm4
	shl eax, 24
	movsd xmm4, qword ptr [rdi + 4]
	xorps xmm5, xmm5
	movaps xmm6, xmmword ptr [rip + block_16b8d0]
	minps xmm6, xmm4
	cmpnltps xmm4, xmm5
	andps xmm4, xmm6
	mulps xmm4, xmmword ptr [rip + overlay_block_16c480]
	addps xmm4, xmmword ptr [rip + block_16c210]
	cvttps2dq xmm5, xmm4
	movdqa xmm6, xmm5
	psrad xmm6, 31
	subps xmm4, xmmword ptr [rip + block_16ba40]
	cvttps2dq xmm4, xmm4
	pand xmm4, xmm6
	por xmm4, xmm5
	movdqa xmm5, xmm4
	pslld xmm5, 8
	pslld xmm4, 16
	movd ecx, xmm4
	pextrd edx, xmm5, 1
	or ecx, eax
	or edx, ecx
	movss xmm4, dword ptr [rdi + 12]
	minss xmm0, xmm4
	cmpltss xmm4, xmm1
	andnps xmm4, xmm0
	mulss xmm4, xmm2
	addss xmm4, xmm3
	cvttss2si rax, xmm4
	or eax, edx
	pop rbp
	ret
	.size pack_float_color, . - pack_float_color
.endif

// Pushes a clip rectangle, or pops one when none is given.
.ifndef FROM_C_push_clip_rect
	.section .text.push_clip_rect,"ax",@progbits
	.globl push_clip_rect
	.type push_clip_rect,@function
push_clip_rect:
	test rdi, rdi
	je .L948b9
	push rbp
	mov rbp, rsp
	sub rsp, 48
	movss xmm1, dword ptr [rdi]
	movss xmm2, dword ptr [rdi + 4]
	movss xmm3, dword ptr [rdi + 8]
	subss xmm3, xmm1
	movss xmm0, dword ptr [rdi + 12]
	subss xmm0, xmm2
	movss dword ptr [rsp + 32], xmm0
	call push_clip_rect_bounds
	add rsp, 48
	pop rbp
	ret
.L948b9:
	mov eax, dword ptr [rip + int_3a63cc]
	test eax, eax
	je .L948cb
	dec eax
	mov dword ptr [rip + int_3a63cc], eax
.L948cb:
	ret
	.size push_clip_rect, . - push_clip_rect
.endif

// Pushes clip bounds if the stack has room.
.ifndef FROM_C_push_clip_rect_bounds
	.section .text.push_clip_rect_bounds,"ax",@progbits
	.globl push_clip_rect_bounds
	.type push_clip_rect_bounds,@function
push_clip_rect_bounds:
	movsxd rax, dword ptr [rip + int_3a63cc]
	test rax, rax
	je .L94905
	mov ecx, 16
	cmp eax, 16
	cmovl ecx, eax
	jge inside_949d3
	movsxd rcx, ecx
	shl rcx, 4
	lea rdx, [rip + data_3a63e0]
	movsd xmm0, qword ptr [rcx + rdx - 16]
	movsd xmm4, qword ptr [rcx + rdx - 8]
	.byte 0xeb,0x15
.L94905:
	movss xmm4, dword ptr [rip + int_1ed278]
.if GAME_VERSION == 1002
	.byte 0x66,0x0f,0x3a,0x21,0x25,0x65,0x89,0x15,0x00,0x10
.else
	.byte 0x66,0x0f,0x3a,0x21,0x25,0x35,0x8a,0x15,0x00,0x10
.endif
	xorps xmm0, xmm0
	.size push_clip_rect_bounds, . - push_clip_rect_bounds
.endif

// Intersects a rectangle with the current clip and stores it.
.ifndef FROM_C_intersect_clip_rect
	.section .text.intersect_clip_rect,"ax",@progbits
	.globl intersect_clip_rect
	.type intersect_clip_rect,@function
intersect_clip_rect:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	movaps xmmword ptr [rbp - 16], xmm8
	movaps xmmword ptr [rbp - 32], xmm7
	movaps xmmword ptr [rbp - 48], xmm6
	movss xmm5, dword ptr [rbp + 48]
	movaps xmm6, xmm2
	insertps xmm6, xmm1, 16
	insertps xmm6, xmm3, 32
	insertps xmm6, xmm5, 48
	andps xmm6, xmmword ptr [rip + block_16bde0]
	movaps xmm7, xmmword ptr [rip + block_16b970]
	movaps xmm8, xmm6
	cmpeqps xmm8, xmm7
	cmpunordps xmm6, xmm7
	orps xmm6, xmm8
	movmskps ecx, xmm6
	test ecx, ecx
	movaps xmm6, xmmword ptr [rbp - 48]
	movaps xmm7, xmmword ptr [rbp - 32]
	movaps xmm8, xmmword ptr [rbp - 16]
	lea rsp, [rsp + 48]
	pop rbp
	jne .L949be
	insertps xmm3, xmm5, 16
	xorps xmm5, xmm5
	maxps xmm3, xmm5
	insertps xmm1, xmm2, 16
	movaps xmm2, xmm1
	maxps xmm2, xmm0
	cmpunordps xmm0, xmm0
	blendvps xmm2, xmm1, xmm0
	addps xmm1, xmm3
	movaps xmm3, xmm1
	minps xmm3, xmm4
	cmpunordps xmm4, xmm4
	movaps xmm0, xmm4
	blendvps xmm3, xmm1, xmm0
	movaps xmm4, xmm3
	movaps xmm0, xmm2
.L949be:
	movlhps xmm0, xmm4
	mov rcx, rax
	shl rcx, 4
	lea rdx, [rip + data_3a63e0]
	movaps xmmword ptr [rcx + rdx], xmm0
	.globl inside_949d3
inside_949d3:
	inc eax
	mov dword ptr [rip + int_3a63cc], eax
	ret
	.size intersect_clip_rect, . - intersect_clip_rect
.endif

// Removes the last clip rectangle.
.ifndef FROM_C_pop_clip_rect
	.section .text.pop_clip_rect,"ax",@progbits
	.globl pop_clip_rect
	.type pop_clip_rect,@function
pop_clip_rect:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + int_3a63cc]
	test eax, eax
	je .L949f2
	dec eax
	mov dword ptr [rip + int_3a63cc], eax
.L949f2:
	pop rbp
	ret
	.size pop_clip_rect, . - pop_clip_rect
.endif

// Reads the screen size and resets font and clip stacks.
.ifndef FROM_C_reset_vise_draw_context
	.section .text.reset_vise_draw_context,"ax",@progbits
	.globl reset_vise_draw_context
	.type reset_vise_draw_context,@function
reset_vise_draw_context:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdi, [rip + int_1ed278]
	lea rsi, [rip + int_1ed27c]
	call get_screen_size_floats
	xor eax, eax
	mov dword ptr [rip + int_3a63c8], eax
	mov dword ptr [rip + int_3a63cc], eax
	lea rbx, [rip + overlay_data_3a6338]
	lea rsi, [rip + overlay_data_1ed280]
	mov edx, 144
	mov rdi, rbx
	call memcpy_import
	movss xmm0, dword ptr [rip + int_1ed278]
	movss dword ptr [rip + overlay_int_3a6348], xmm0
	movss xmm0, dword ptr [rip + int_1ed27c]
	movss dword ptr [rip + overlay_int_3a634c], xmm0
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size reset_vise_draw_context, . - reset_vise_draw_context
.endif

// Clips a rectangle and draws it with drawRect.
.ifndef FROM_C_draw_clipped_rect
	.section .text.draw_clipped_rect,"ax",@progbits
	.globl draw_clipped_rect
	.type draw_clipped_rect,@function
draw_clipped_rect:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov ebx, esi
	mov r14, rdi
	cmp byte ptr [rip + overlay_byte_3a63d8], 0
	je .L94b4c
.L94a8a:
	mov eax, dword ptr [rip + int_3a63cc]
	test eax, eax
	je .L94abb
	cmp eax, 16
	mov ecx, 16
	cmovl ecx, eax
	movsxd rax, ecx
	shl rax, 4
	lea rcx, [rip + data_3a63e0]
	movsd xmm2, qword ptr [rax + rcx - 16]
	movsd xmm1, qword ptr [rax + rcx - 8]
	jmp .L94ad0
.L94abb:
	movss xmm1, dword ptr [rip + int_1ed278]
.if GAME_VERSION == 1002
	.byte 0x66,0x0f,0x3a,0x21,0x0d,0xaf,0x87,0x15,0x00,0x10
.else
	.byte 0x66,0x0f,0x3a,0x21,0x0d,0x7f,0x88,0x15,0x00,0x10
.endif
	xorps xmm2, xmm2
.L94ad0:
	movsd xmm0, qword ptr [r14]
	movaps xmm3, xmm2
	maxps xmm3, xmm0
	cmpunordps xmm0, xmm0
	blendvps xmm3, xmm2, xmm0
	movsd xmm0, qword ptr [r14 + 8]
	movaps xmm2, xmm1
	minps xmm2, xmm0
	cmpunordps xmm0, xmm0
	blendvps xmm2, xmm1, xmm0
	movaps xmm0, xmm3
	cmpnltps xmm0, xmm2
	unpcklps xmm0, xmm0
	movmskpd eax, xmm0
	test eax, eax
	jne .L94b43
	movss xmm4, dword ptr [rip + int_1ed278]
	movaps xmm0, xmm3
	divss xmm0, xmm4
	movss xmm5, dword ptr [rip + int_1ed27c]
	movshdup xmm1, xmm3
	divss xmm1, xmm5
	subps xmm2, xmm3
	movshdup xmm3, xmm2
	divss xmm2, xmm4
	divss xmm3, xmm5
	mov dword ptr [rsp + 32], ebx
	call qword ptr [rip + overlay_long_3a63d0]
.L94b43:
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
.L94b4c:
	lea rdi, [rip + aDrawrect]
	call find_script_api_function
	mov qword ptr [rip + overlay_long_3a63d0], rax
	mov byte ptr [rip + overlay_byte_3a63d8], 1
	jmp .L94a8a
	.size draw_clipped_rect, . - draw_clipped_rect
.endif

// Builds a mask picture and starts masking with beginMask.
.ifndef FROM_C_begin_rounded_mask
	.section .text.begin_rounded_mask,"ax",@progbits
	.globl begin_rounded_mask
	.type begin_rounded_mask,@function
begin_rounded_mask:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 1064
	mov rbx, rdi
	cmp byte ptr [rip + overlay_byte_3af518], 0
	je .L94d81
	mov rsi, qword ptr [rip + overlay_long_3af510]
.L94bf7:
	test rsi, rsi
	je .L94d71
	movss xmm0, dword ptr [rbx]
	movss xmm1, dword ptr [rbx + 8]
	movss xmm2, dword ptr [rip + int_1ed278]
	divss xmm1, xmm2
	movss xmm3, dword ptr [rip + int_16c54c]
	mulss xmm1, xmm3
	divss xmm0, xmm2
	mulss xmm0, xmm3
	shufps xmm1, xmm1, 0
	shufps xmm0, xmm0, 0
	movaps xmm2, xmmword ptr [rip + block_16bd40]
	movaps xmm3, xmmword ptr [rip + block_16b670]
	movaps xmm4, xmmword ptr [rip + block_16b4c0]
	xor eax, eax
	pcmpeqd xmm5, xmm5
	movdqa xmm6, xmmword ptr [rip + block_16c190]
	movdqa xmm7, xmmword ptr [rip + block_16b5b0]
.L94c5c:
	movaps xmm8, xmm3
	shufps xmm8, xmm2, 136
	psubd xmm8, xmm5
	cvtdq2ps xmm8, xmm8
	movaps xmm9, xmm1
	minps xmm9, xmm8
	cvtdq2ps xmm8, xmm4
	movaps xmm10, xmm0
	maxps xmm10, xmm8
	subps xmm9, xmm10
	xorps xmm8, xmm8
	maxps xmm8, xmm9
	movaps xmmword ptr [rbp + 4*rax - 1040], xmm8
	add rax, 4
	paddq xmm3, xmm6
	paddq xmm2, xmm6
	paddd xmm4, xmm7
	cmp rax, 256
	jne .L94c5c
	lea rax, [rip + overlay_data_3a6510]
	movss xmm0, dword ptr [rip + int_1ed27c]
	xor ecx, ecx
	movss xmm1, dword ptr [rip + overlay_int_16c808]
	movaps xmm2, xmmword ptr [rip + block_16b760]
	movaps xmm3, xmmword ptr [rip + block_16c150]
.L94cd6:
	xorps xmm4, xmm4
	cvtsi2ss xmm4, ecx
	inc rcx
	movss xmm5, dword ptr [rbx + 12]
	xorps xmm6, xmm6
	cvtsi2ss xmm6, ecx
	divss xmm5, xmm0
	mulss xmm5, xmm1
	minss xmm5, xmm6
	movss xmm6, dword ptr [rbx + 4]
	divss xmm6, xmm0
	mulss xmm6, xmm1
	maxss xmm6, xmm4
	subss xmm5, xmm6
	xorps xmm4, xmm4
	maxss xmm4, xmm5
	shufps xmm4, xmm4, 0
	xor edx, edx
.L94d1a:
	movaps xmm5, xmmword ptr [rbp + 4*rdx - 1040]
	mulps xmm5, xmm4
	mulps xmm5, xmm2
	addps xmm5, xmm3
	cvttps2dq xmm5, xmm5
	packusdw xmm5, xmm5
	packuswb xmm5, xmm5
	movd dword ptr [rax + rdx], xmm5
	add rdx, 4
	cmp rdx, 256
	jne .L94d1a
	add rax, 256
	cmp rcx, 144
	jne .L94cd6
	lea rcx, [rip + overlay_data_3a6510]
	mov edx, 256
	mov r8d, 144
	call rsi
.L94d71:
	test rsi, rsi
	setne al
	add rsp, 1064
	pop rbx
	pop rbp
	ret
.L94d81:
	lea rdi, [rip + aBeginmask]
	call find_script_api_function
	mov rsi, rax
	mov qword ptr [rip + overlay_long_3af510], rax
	mov byte ptr [rip + overlay_byte_3af518], 1
	jmp .L94bf7
	.size begin_rounded_mask, . - begin_rounded_mask
.endif

// Draws an image with drawImage inside the clip area.
.ifndef FROM_C_draw_image_clipped
	.section .text.draw_image_clipped,"ax",@progbits
	.globl draw_image_clipped
	.type draw_image_clipped,@function
draw_image_clipped:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 184
	movaps xmm5, xmm2
	movaps xmm6, xmm1
	movaps xmm7, xmm0
	mov ebx, edi
	cmp byte ptr [rip + overlay_byte_3af768], 0
	je .L96538
.L962e3:
	xor eax, eax
	test ebx, ebx
	js .L9652e
	movaps xmm0, xmm6
	insertps xmm0, xmm7, 16
	insertps xmm0, xmm5, 32
	insertps xmm0, xmm3, 48
	andps xmm0, xmmword ptr [rip + block_16bde0]
	movaps xmm1, xmmword ptr [rip + block_16b970]
	movaps xmm2, xmm0
	cmpeqps xmm2, xmm1
	cmpunordps xmm0, xmm1
	orps xmm0, xmm2
	movmskps ecx, xmm0
	test ecx, ecx
	jne .L9652e
	xorps xmm0, xmm0
	ucomiss xmm3, xmm0
	jbe .L9652e
	ucomiss xmm5, xmm0
	jbe .L9652e
	movaps xmm0, xmmword ptr [rip + block_16bde0]
	andps xmm0, xmm4
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9652e
	movaps xmm0, xmm7
	insertps xmm0, xmm6, 16
	movaps xmm10, xmm5
	insertps xmm10, xmm3, 16
	cmp byte ptr [rip + overlay_byte_3af778], 0
	je .L9657f
.L96376:
	addps xmm10, xmm0
	mov eax, dword ptr [rip + int_3a63cc]
	test eax, eax
	je .L963aa
	cmp eax, 16
	mov ecx, 16
	cmovl ecx, eax
	movsxd rdx, ecx
	shl rdx, 4
	lea rsi, [rip + data_3a63e0]
	mov rcx, qword ptr [rdx + rsi - 16]
	movsd xmm1, qword ptr [rdx + rsi - 8]
	jmp .L963be
.L963aa:
	movss xmm1, dword ptr [rip + int_1ed278]
.if GAME_VERSION == 1002
	.byte 0x66,0x0f,0x3a,0x21,0x0d,0xc0,0x6e,0x15,0x00,0x10
.else
	.byte 0x66,0x0f,0x3a,0x21,0x0d,0x90,0x6f,0x15,0x00,0x10
.endif
	xor ecx, ecx
.L963be:
	mov qword ptr [rbp - 112], rcx
	movq xmm2, rcx
	movdqa xmm8, xmm2
	maxps xmm8, xmm0
	cmpunordps xmm0, xmm0
	blendvps xmm8, xmm2, xmm0
	movlps qword ptr [rbp - 104], xmm1
	movaps xmm9, xmm1
	minps xmm9, xmm10
	movaps xmm0, xmm10
	cmpunordps xmm0, xmm10
	blendvps xmm9, xmm1, xmm0
	cmpnltps xmm8, xmm9
	unpcklps xmm8, xmm8
	movmskpd ecx, xmm8
	test ecx, ecx
	jne .L96529
	test eax, eax
	je .L964d1
	movshdup xmm0, xmm2
	cmpnleps xmm0, xmm6
	cmpnleps xmm2, xmm7
	orps xmm2, xmm0
	movd eax, xmm2
	cmpnleps xmm10, xmm1
	unpcklps xmm10, xmm10
	movmskpd ecx, xmm10
	or eax, ecx
	shr cl
	or al, cl
	test al, 1
	je .L964d1
	movaps xmmword ptr [rbp - 48], xmm3
	movaps xmmword ptr [rbp - 64], xmm7
	movaps xmmword ptr [rbp - 80], xmm6
	movaps xmmword ptr [rbp - 96], xmm5
	lea rdi, [rbp - 112]
	movaps xmmword ptr [rbp - 32], xmm4
	call begin_rounded_mask
	movaps xmm1, xmmword ptr [rbp - 32]
	mov esi, eax
	mov rax, qword ptr [rip + overlay_long_3af760]
	movss xmm0, dword ptr [rip + int_1ed278]
	movss xmm4, dword ptr [rip + int_1ed27c]
	xorps xmm5, xmm5
	ucomiss xmm5, xmm1
	ja .L96494
	movss xmm5, dword ptr [rip + int_16c594]
	ucomiss xmm1, xmm5
	ja .L96494
	movaps xmm5, xmm1
.L96494:
	movaps xmm6, xmmword ptr [rbp - 48]
	divss xmm6, xmm4
	movaps xmm3, xmmword ptr [rbp - 96]
	divss xmm3, xmm0
	movaps xmm2, xmmword ptr [rbp - 80]
	divss xmm2, xmm4
	movaps xmm1, xmmword ptr [rbp - 64]
	divss xmm1, xmm0
	movss dword ptr [rsp + 40], xmm5
	movss dword ptr [rsp + 32], xmm6
	mov ecx, ebx
	call rax
	test sil, sil
	je .L96529
	call qword ptr [rip + overlay_long_3af770]
	jmp .L96529
.L964d1:
	mov rax, qword ptr [rip + overlay_long_3af760]
	movss xmm0, dword ptr [rip + int_1ed278]
	movss xmm2, dword ptr [rip + int_1ed27c]
	xorps xmm1, xmm1
	ucomiss xmm1, xmm4
	ja .L96500
	movss xmm1, dword ptr [rip + int_16c594]
	ucomiss xmm4, xmm1
	ja .L96500
	movaps xmm1, xmm4
.L96500:
	divss xmm3, xmm2
	divss xmm5, xmm0
	divss xmm6, xmm2
	divss xmm7, xmm0
	movss dword ptr [rsp + 40], xmm1
	movss dword ptr [rsp + 32], xmm3
	mov ecx, ebx
	movaps xmm1, xmm7
	movaps xmm2, xmm6
	movaps xmm3, xmm5
	call rax
.L96529:
	mov eax, 1
.L9652e:
	add rsp, 184
	pop rbx
	pop rbp
	ret
.L96538:
	lea rdi, [rip + aDrawimage]
	movaps xmmword ptr [rbp - 96], xmm5
	movaps xmmword ptr [rbp - 80], xmm6
	movaps xmmword ptr [rbp - 64], xmm7
	movaps xmmword ptr [rbp - 48], xmm3
	movaps xmmword ptr [rbp - 32], xmm4
	call find_script_api_function
	movaps xmm4, xmmword ptr [rbp - 32]
	movaps xmm3, xmmword ptr [rbp - 48]
	movaps xmm7, xmmword ptr [rbp - 64]
	movaps xmm6, xmmword ptr [rbp - 80]
	movaps xmm5, xmmword ptr [rbp - 96]
	mov qword ptr [rip + overlay_long_3af760], rax
	mov byte ptr [rip + overlay_byte_3af768], 1
	jmp .L962e3
.L9657f:
	lea rdi, [rip + aEndmask]
	movaps xmmword ptr [rbp - 96], xmm5
	movaps xmmword ptr [rbp - 80], xmm6
	movaps xmmword ptr [rbp - 64], xmm7
	movaps xmmword ptr [rbp - 48], xmm3
	movaps xmmword ptr [rbp - 32], xmm4
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 128], xmm0
	call find_script_api_function
	movaps xmm0, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm4, xmmword ptr [rbp - 32]
	movaps xmm3, xmmword ptr [rbp - 48]
	movaps xmm7, xmmword ptr [rbp - 64]
	movaps xmm6, xmmword ptr [rbp - 80]
	movaps xmm5, xmmword ptr [rbp - 96]
	mov qword ptr [rip + overlay_long_3af770], rax
	mov byte ptr [rip + overlay_byte_3af778], 1
	jmp .L96376
	.size draw_image_clipped, . - draw_image_clipped
.endif

// Checks for visible mod windows when a mod window is active.
.ifndef FROM_C_is_any_window_visible
	.section .text.is_any_window_visible,"ax",@progbits
	.globl is_any_window_visible
	.type is_any_window_visible,@function
is_any_window_visible:
	mov rax, qword ptr [rip + pointer_1f9a40]
	lea rcx, [rip + short_3e4380]
	cmp rax, rcx
	.byte 0x74,0x4c
	.size is_any_window_visible, . - is_any_window_visible
.endif

// Looks for a shown window with a texture and some opacity.
.ifndef FROM_C_has_drawable_window
	.section .text.has_drawable_window,"ax",@progbits
	.globl has_drawable_window
	.type has_drawable_window,@function
has_drawable_window:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rax], 0
	je .Lf68f5
	cmp byte ptr [rax + 1], 0
	je .Lf68f5
	xor eax, eax
	lea rcx, [rip + data_3e51d0]
	xorps xmm0, xmm0
.Lf68c8:
	cmp byte ptr [rax + rcx], 0
	je .Lf68e7
	cmp byte ptr [rax + rcx + 1], 0
	je .Lf68e7
	cmp dword ptr [rax + rcx + 36], 0
	js .Lf68e7
	movss xmm1, dword ptr [rax + rcx + 40]
	ucomiss xmm1, xmm0
	ja .Lf68fc
.Lf68e7:
	add rax, 200
	cmp rax, 4800
	jne .Lf68c8
.Lf68f5:
	xor eax, eax
.Lf68f7:
	pop rbp
	ret
	.globl inside_f68f9
inside_f68f9:
	xor eax, eax
	ret
.Lf68fc:
	mov al, 1
	jmp .Lf68f7
	.size has_drawable_window, . - has_drawable_window
.endif

// Draws the mod windows and cursor and feeds them controller input.
.ifndef FROM_C_draw_mod_windows
	.section .text.draw_mod_windows,"ax",@progbits
	.globl draw_mod_windows
	.type draw_mod_windows,@function
draw_mod_windows:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov r14, rdi
	movzx eax, byte ptr [rdi + 12]
	movzx ecx, byte ptr [rdi + 13]
	lea edx, [rax + 2*rcx]
	movzx r13d, byte ptr [rdi + 17]
	test r13d, r13d
	setne al
	cmp byte ptr [rdi + 16], 0
	sete cl
	and cl, al
	mov byte ptr [rip + byte_3e4378], cl
	cmp byte ptr [rdi + 14], 0
	jne .Lf6959
	test edx, edx
	jne .Lf6959
	cmp dword ptr [rip + int_3e4370], 0
	jne .Lf6959
	cmp byte ptr [rip + overlay_byte_3e64a5], 1
	jne .Lf6de3
.Lf6959:
	lea r15, [rbp - 160]
	lea r12, [rbp - 112]
	mov rdi, r15
	mov rsi, r12
	mov qword ptr [rbp - 64], rdx
	call get_screen_size_floats
	mov r9, qword ptr [rbp - 64]
	movss xmm0, dword ptr [r15]
	insertps xmm0, dword ptr [r12], 16
	cvttps2dq xmm0, xmm0
	movdqa xmm1, xmmword ptr [rip + block_16b300]
	pcmpgtd xmm1, xmm0
	pmovsxdq xmm1, xmm1
	movmskpd eax, xmm1
	test eax, eax
	jne .Lf6de3
	mov cl, 1
	cmp byte ptr [r14 + 14], 0
	mov al, 1
	je .Lf69db
	mov al, byte ptr [rip + byte_3e64a6]
	test al, al
	jne .Lf69d4
	movdqa xmm1, xmm0
	psrld xmm1, 1
	cvtdq2ps xmm1, xmm1
	movlps qword ptr [rip + long_3e64a8], xmm1
	mov byte ptr [rip + byte_3e64a6], 1
.Lf69d4:
	mov byte ptr [rip + overlay_byte_3e64a5], 1
.Lf69db:
	cvtdq2ps xmm1, xmm0
	movaps xmmword ptr [rbp - 96], xmm1
	divss xmm1, dword ptr [rip + int_16c8f8]
	lea edx, [r9 + 4*r13]
	mov dword ptr [rbp - 44], edx
	movsd xmm2, qword ptr [r14]
	movsldup xmm1, xmm1
	mulps xmm1, xmm2
	mov qword ptr [rbp - 112], 0
	movd dword ptr [rbp - 104], xmm0
	pextrd ebx, xmm0, 1
	pextrd dword ptr [rbp - 100], xmm0, 1
	movlps qword ptr [rbp - 136], xmm1
	cmp byte ptr [rip + byte_3e64b0], 0
	lea rdx, [rip + block_3e64c0]
	cmove rdx, r12
	xor esi, esi
	lea rdi, [rip + long_3e64a8]
.Lf6a39:
	xorps xmm0, xmm0
	cvtsi2ss xmm0, dword ptr [rdx + 4*rsi]
	mov r8d, dword ptr [rdx + 4*rsi + 8]
	dec r8d
	xorps xmm1, xmm1
	cvtsi2ss xmm1, r8d
	movss xmm2, dword ptr [rdi + 4*rsi]
	addss xmm2, dword ptr [rbp + 4*rsi - 136]
	minss xmm1, xmm2
	maxss xmm0, xmm1
	movss dword ptr [rdi + 4*rsi], xmm0
	mov esi, 1
	test cl, 1
	mov ecx, 0
	jne .Lf6a39
	cvttss2si esi, dword ptr [rip + long_3e64a8]
	cvttss2si r12d, dword ptr [rip + data_3e64ac]
	cmp dword ptr [rip + int_3e64d0], esi
	sete cl
	mov r13b, 1
	test al, cl
	je .Lf6aa7
	cmp dword ptr [rip + int_3e64d4], r12d
	setne r13b
.Lf6aa7:
	mov dword ptr [rip + int_3e64d0], esi
	mov dword ptr [rip + int_3e64d4], r12d
	mov rdi, qword ptr [rip + long_3e64d8]
	test rdi, rdi
	je .Lf6b3a
	mov r15d, esi
	call find_window_by_handle
	mov esi, r15d
	mov r9, qword ptr [rbp - 64]
	mov r15, rax
.Lf6ad2:
	test r15, r15
	je .Lf6c7b
	lea rax, [rip + short_3e4380]
	cmp r15, rax
	je .Lf6c7b
	mov dword ptr [rbp - 68], esi
	mov eax, esi
	sub eax, dword ptr [r15 + 20]
	mov qword ptr [rbp - 120], r12
	sub r12d, dword ptr [r15 + 24]
	movzx eax, ax
	shl r12d, 16
	or r12d, eax
	test r13b, r13b
	mov dword ptr [rbp - 72], ebx
	mov qword ptr [rbp - 128], r14
	je .Lf6be6
	mov edi, dword ptr [r15 + 16]
	mov r13d, dword ptr [rbp - 44]
	mov rsi, r15
	mov edx, 512
	mov rcx, r13
	mov r8, r12
	call queue_window_message
	mov r9, qword ptr [rbp - 64]
	jmp .Lf6bea
.Lf6b3a:
	mov r15, qword ptr [rip + pointer_1f9a40]
	lea rax, [rip + short_3e4380]
	cmp r15, rax
	je .Lf6b7a
	cmp byte ptr [r15 + 1], 0
	je .Lf6b7a
	mov ecx, dword ptr [r15 + 20]
	cmp ecx, esi
	jg .Lf6b7a
	mov eax, dword ptr [r15 + 24]
	cmp eax, r12d
	jg .Lf6b7a
	add ecx, dword ptr [r15 + 28]
	cmp ecx, esi
	jle .Lf6b7a
	add eax, dword ptr [r15 + 32]
	cmp eax, r12d
	jg .Lf6ad2
.Lf6b7a:
	xor eax, eax
	lea r15, [rip + data_3e51d0]
	xorps xmm0, xmm0
.Lf6b86:
	cmp byte ptr [rax + r15], 0
	je .Lf6bd3
	cmp byte ptr [rax + r15 + 1], 0
	je .Lf6bd3
	cmp dword ptr [rax + r15 + 36], 0
	js .Lf6bd3
	movss xmm1, dword ptr [rax + r15 + 40]
	ucomiss xmm1, xmm0
	jbe .Lf6bd3
	mov edx, dword ptr [rax + r15 + 20]
	cmp edx, esi
	jg .Lf6bd3
	mov ecx, dword ptr [rax + r15 + 24]
	cmp ecx, r12d
	jg .Lf6bd3
	add edx, dword ptr [rax + r15 + 28]
	cmp edx, esi
	jle .Lf6bd3
	add ecx, dword ptr [rax + r15 + 32]
	cmp ecx, r12d
	jg .Lf6e89
.Lf6bd3:
	add rax, 200
	cmp rax, 4800
	jne .Lf6b86
	jmp .Lf6c7b
.Lf6be6:
	mov r13d, dword ptr [rbp - 44]
.Lf6bea:
	mov r14d, r9d
	not r14d
	xor eax, eax
	mov bl, 1
	mov edx, 513
	mov ecx, dword ptr [rip + int_3e4370]
.Lf6bff:
	mov esi, ecx
	xor esi, r9d
	bt esi, eax
	jae .Lf6c2c
	mov edi, dword ptr [r15 + 16]
	bt r14d, eax
	adc edx, 0
	mov rsi, r15
	mov rcx, r13
	mov r8, r12
	call queue_window_message
	mov r9, qword ptr [rbp - 64]
	mov ecx, dword ptr [rip + int_3e4370]
.Lf6c2c:
	mov eax, 1
	mov edx, 516
	test bl, 1
	mov ebx, 0
	jne .Lf6bff
	mov r14, qword ptr [rbp - 128]
	mov ecx, dword ptr [r14 + 8]
	test ecx, ecx
	mov ebx, dword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 120]
	mov eax, dword ptr [rbp - 68]
	je .Lf6c7b
	mov edi, dword ptr [r15 + 16]
	shl ecx, 16
	add ecx, dword ptr [rbp - 44]
	movzx eax, ax
	shl r8d, 16
	or r8d, eax
	mov rsi, r15
	mov edx, 522
	call queue_window_message
	mov r9, qword ptr [rbp - 64]
.Lf6c7b:
	mov ecx, dword ptr [rip + int_3e4370]
	not ecx
	and ecx, r9d
	xor eax, eax
	or ecx, dword ptr [r14 + 8]
	je .Lf6ca2
	call note_input_event_time
	mov r9, qword ptr [rbp - 64]
	mov eax, dword ptr [rip + int_3e4370]
	not eax
	and eax, r9d
.Lf6ca2:
	or dword ptr [rip + int_3e4374], eax
	mov dword ptr [rip + int_3e4370], r9d
	cmp byte ptr [r14 + 16], 0
	jne .Lf6ccc
	cmp byte ptr [r14 + 15], 0
	je .Lf6df2
	cmp byte ptr [r14 + 14], 0
	jne .Lf6df2
.Lf6ccc:
	mov byte ptr [rip + overlay_byte_3e64a5], 0
	xor r14d, r14d
.Lf6cd6:
	xorps xmm1, xmm1
	cvtsi2ss xmm1, ebx
	movaps xmm2, xmmword ptr [rip + overlay_block_16c070]
	movaps xmm0, xmmword ptr [rbp - 96]
	movss xmm2, xmm0
	movaps xmmword ptr [rbp - 96], xmm2
.if GAME_VERSION == 1002
	.byte 0x66,0x0f,0x3a,0x0c,0x0d,0x36,0x48,0x07,0x00,0x0e
.else
	.byte 0x66,0x0f,0x3a,0x0c,0x0d,0xd6,0x48,0x07,0x00,0x0e
.endif
	movaps xmmword ptr [rbp - 64], xmm1
	mov r12b, 1
	xor ebx, ebx
	lea r15, [rip + overlay_data_1f9ea8]
	lea r13, [rip + overlay_data_1f9ea0]
.Lf6d11:
	cmp dword ptr [r15 + 4*rbx], 0
	js .Lf6dbb
	mov esi, dword ptr [r13 + 4*rbx]
	test esi, esi
	js .Lf6dbb
	lea rdi, [rbp - 160]
	mov edx, 4
	call get_cursor_image
	xorps xmm2, xmm2
	cvtsi2ss xmm2, dword ptr [rbp - 160]
	divss xmm2, dword ptr [rip + int_16c8f8]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, dword ptr [rbp - 156]
	divss xmm3, dword ptr [rip + int_16c76c]
	mov eax, dword ptr [rip + overlay_int_3e80e4]
	movss xmm4, dword ptr [rip + int_16c594]
	cmp rbx, rax
	je .Lf6d76
	xorps xmm4, xmm4
.Lf6d76:
	mov edi, dword ptr [r15 + 4*rbx]
	movss xmm0, dword ptr [rip + long_3e64a8]
	insertps xmm0, dword ptr [rbp - 152], 16
	movss xmm1, dword ptr [rip + data_3e64ac]
	insertps xmm1, dword ptr [rbp - 148], 16
	test r14b, r14b
	jne .Lf6da6
	xorps xmm4, xmm4
.Lf6da6:
	divps xmm0, xmmword ptr [rbp - 96]
	hsubps xmm0, xmm0
	divps xmm1, xmmword ptr [rbp - 64]
	hsubps xmm1, xmm1
	call forward_to_blur_draw
.Lf6dbb:
	mov ebx, 1
	test r12b, 1
	mov r12d, 0
	jne .Lf6d11
	mov eax, dword ptr [rip + overlay_int_3e80e4]
	mov edi, dword ptr [r15 + 4*rax]
	test edi, edi
	js .Lf6de3
	call ignore_blur_argument
.Lf6de3:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf6df2:
	xor r14d, r14d
	cmp byte ptr [rip + overlay_byte_3e64a5], 1
	jne .Lf6cd6
	cmp dword ptr [rip + int_3e80e0], 0
	js .Lf6cd6
	cmp byte ptr [rip + byte_3e6490], 0
	jne .Lf6cd6
	mov r12d, ebx
	mov eax, dword ptr [rip + overlay_int_3e80e4]
	lea r15, [rip + overlay_data_1f9ea0]
	mov ebx, dword ptr [r15 + 4*rax]
	mov r14b, 1
	cmp ebx, dword ptr [rip + int_3e649c]
	je .Lf6e81
	not ebx
	shr ebx, 31
	xor ebx, eax
	mov edi, ebx
	call draw_cursor_image
	test al, al
	je .Lf6e76
	mov eax, ebx
	mov ecx, dword ptr [r15 + 4*rax]
	cmp ecx, dword ptr [rip + int_3e649c]
	jne .Lf6e81
	lea rcx, [rip + overlay_data_1f9ea8]
	mov edi, dword ptr [rcx + 4*rax]
	call forward_blur_flag_query
	test al, al
	jne .Lf6e81
	mov dword ptr [rip + overlay_int_3e80e4], ebx
	jmp .Lf6e81
.Lf6e76:
	mov edi, dword ptr [rip + overlay_int_3e80e4]
	call draw_cursor_image
.Lf6e81:
	mov ebx, r12d
	jmp .Lf6cd6
.Lf6e89:
	add r15, rax
	jmp .Lf6ad2
	.size draw_mod_windows, . - draw_mod_windows
.endif

// Creates or updates the cursor texture for the current size.
.ifndef FROM_C_draw_cursor_image
	.section .text.draw_cursor_image,"ax",@progbits
	.globl draw_cursor_image
	.type draw_cursor_image,@function
draw_cursor_image:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r15d, edi
	lea r12, [rip + overlay_data_1f9ea8]
	mov edi, dword ptr [r12 + 4*r15]
	test edi, edi
	js .Lf6fb7
	lea rax, [rip + overlay_data_1f9ea0]
	mov eax, dword ptr [rax + 4*r15]
	jmp .Lf6fda
.Lf6fb7:
	call init_blur_with_allocator
	mov edi, eax
	mov dword ptr [r12 + 4*r15], eax
	lea rax, [rip + overlay_data_1f9ea0]
	mov dword ptr [rax + 4*r15], 4294967295
	test edi, edi
	js .Lf7039
	mov eax, 4294967295
.Lf6fda:
	mov bl, 1
	cmp eax, dword ptr [rip + int_3e649c]
	je .Lf703b
	call forward_blur_flag_query
	test al, al
	jne .Lf703b
	mov esi, dword ptr [rip + int_3e649c]
	lea r14, [rbp - 56]
	mov rdi, r14
	mov edx, 4
	call get_cursor_image
	mov edi, dword ptr [r12 + 4*r15]
	mov rsi, qword ptr [r14 + 16]
	mov edx, dword ptr [r14]
	mov ecx, dword ptr [r14 + 4]
	lea r9, [rip + ignore_texture_release]
	mov r8d, edx
	call draw_blurred_window
	test al, al
	je .Lf703b
	mov eax, dword ptr [rip + int_3e649c]
	lea rcx, [rip + overlay_data_1f9ea0]
	mov dword ptr [rcx + 4*r15], eax
	jmp .Lf703b
.Lf7039:
	xor ebx, ebx
.Lf703b:
	mov eax, ebx
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_cursor_image, . - draw_cursor_image
.endif

// Empty callback for a texture upload.
.ifndef FROM_C_ignore_texture_release
	.section .text.ignore_texture_release,"ax",@progbits
	.globl ignore_texture_release
	.type ignore_texture_release,@function
ignore_texture_release:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size ignore_texture_release, . - ignore_texture_release
.endif

// Sends a window position, size and opacity to its texture layer.
.ifndef FROM_C_update_window_on_screen
	.section .text.update_window_on_screen,"ax",@progbits
	.globl update_window_on_screen
	.type update_window_on_screen,@function
update_window_on_screen:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rbp - 16]
	lea rsi, [rbp - 12]
	call get_screen_size_floats
	mov edi, dword ptr [rbx + 36]
	test edi, edi
	js .Lf71ba
	cvttss2si eax, dword ptr [rbp - 16]
	test eax, eax
	jle .Lf71ba
	cvttss2si ecx, dword ptr [rbp - 12]
	test ecx, ecx
	jle .Lf71ba
	cvtsi2ss xmm0, eax
	movss xmm4, dword ptr [rip + int_16c594]
	movaps xmm3, xmm4
	divss xmm3, xmm0
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ecx
	divss xmm4, xmm0
	xorps xmm0, xmm0
	cvtsi2ss xmm0, dword ptr [rbx + 20]
	mulss xmm0, xmm3
	cvtsi2ss xmm1, dword ptr [rbx + 24]
	mulss xmm1, xmm4
	cvtsi2ss xmm2, dword ptr [rbx + 28]
	mulss xmm2, xmm3
	xorps xmm3, xmm3
	cvtsi2ss xmm3, dword ptr [rbx + 32]
	mulss xmm3, xmm4
	cmp byte ptr [rbx + 1], 0
	xorps xmm4, xmm4
	je .Lf71b5
	movss xmm4, dword ptr [rbx + 40]
.Lf71b5:
	call forward_to_blur_draw
.Lf71ba:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size update_window_on_screen, . - update_window_on_screen
.endif

// Uploads a new window image and position and logs timing.
.ifndef FROM_C_paint_layered_window
	.section .text.paint_layered_window,"ax",@progbits
	.globl paint_layered_window
	.type paint_layered_window,@function
paint_layered_window:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15, r9
	mov r14, r8
	mov r12, rcx
	mov r13, rdx
	call find_window_by_handle
	test rax, rax
	je .Lf809f
	mov rbx, rax
	lea rax, [rip + short_3e4380]
	cmp rbx, rax
	je .Lf80ae
	test r13, r13
	je .Lf7ec4
	mov eax, dword ptr [r13]
	mov dword ptr [rbx + 20], eax
	mov eax, dword ptr [r13 + 4]
	mov dword ptr [rbx + 24], eax
.Lf7ec4:
	mov rax, qword ptr [rbp + 24]
	test r12, r12
	je .Lf7edc
	mov ecx, dword ptr [r12]
	mov dword ptr [rbx + 28], ecx
	mov ecx, dword ptr [r12 + 4]
	mov dword ptr [rbx + 32], ecx
.Lf7edc:
	test rax, rax
	je .Lf7ef6
	movzx eax, byte ptr [rax + 2]
	cvtsi2ss xmm0, eax
	divss xmm0, dword ptr [rip + int_16c898]
	movss dword ptr [rbx + 40], xmm0
.Lf7ef6:
	test r14, r14
	je .Lf7f09
	test r15, r15
	je .Lf7f1b
	mov r12d, dword ptr [r15]
	mov r15d, dword ptr [r15 + 4]
	jmp .Lf7f21
.Lf7f09:
	mov rdi, rbx
	call update_window_on_screen
	mov eax, 1
	jmp .Lf80b0
.Lf7f1b:
	xor r12d, r12d
	xor r15d, r15d
.Lf7f21:
	lea rsi, [rbp - 72]
	mov rdi, r14
	call get_selected_bitmap_info
	test al, al
	je .Lf7f59
	test r12d, r12d
	js .Lf7f59
	test r15d, r15d
	js .Lf7f59
	mov ecx, dword ptr [rbx + 28]
	test ecx, ecx
	jle .Lf7f59
	mov eax, dword ptr [rbx + 32]
	test eax, eax
	jle .Lf7f59
	add ecx, r12d
	cmp ecx, dword ptr [rbp - 64]
	jg .Lf7f59
	add eax, r15d
	cmp eax, dword ptr [rbp - 60]
	jle .Lf7f6d
.Lf7f59:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lf80ae
.Lf7f6d:
	mov r14d, dword ptr [rbx + 36]
	test r14d, r14d
	jns .Lf7fbc
	call init_blur_with_allocator
	mov r14d, eax
	mov dword ptr [rbx + 36], eax
	mov eax, dword ptr [rip + overlay_int_3e92f4]
	cmp eax, 11
	jg .Lf7fb3
	inc eax
	mov dword ptr [rip + overlay_int_3e92f4], eax
	mov esi, dword ptr [rbx + 28]
	mov edx, dword ptr [rbx + 32]
	mov ecx, dword ptr [rbx + 20]
	mov r8d, dword ptr [rbx + 24]
	lea rdi, [rip + aWindowPaintedD]
	xor eax, eax
	call write_log_line_cc1cc
	mov r14d, dword ptr [rbx + 36]
.Lf7fb3:
	test r14d, r14d
	js .Lf80bf
.Lf7fbc:
	cmp byte ptr [rbx + 1], 0
	je .Lf7fef
	xor r13d, r13d
.Lf7fc5:
	mov edi, r14d
	call forward_blur_flag_query
	test al, al
	je .Lf7fef
	xor edi, edi
	call give_mods_frame_turn
	test al, al
	je .Lf7fef
	cmp byte ptr [rbx + 1], 0
	je .Lf7fef
	lea eax, [r13 + 1]
	cmp r13d, 4
	mov r13d, eax
	jbe .Lf7fc5
.Lf7fef:
	cmp byte ptr [rbx], 0
	je .Lf809f
	cmp dword ptr [rbx + 36], r14d
	jne .Lf809f
	mov eax, r15d
	movsxd r8, dword ptr [rbp - 56]
	imul rax, r8
	shl rax, 2
	add rax, qword ptr [rbp - 72]
	mov ecx, r12d
	lea rsi, [rax + 4*rcx]
	mov edx, dword ptr [rbx + 28]
	mov ecx, dword ptr [rbx + 32]
	lea r9, [rip + yield_if_running_too_long]
	mov edi, r14d
	call draw_blurred_window
	mov r15d, eax
	test al, al
	je .Lf8070
	cmp dword ptr [rip + overlay_int_1f9eb0], 0
	jle .Lf8070
	lea rdi, [rbp - 44]
	call take_input_event_age
	test al, al
	je .Lf8070
	dec dword ptr [rip + overlay_int_1f9eb0]
	mov r12d, dword ptr [rbp - 44]
	call inside_69cdd
	lea rdi, [rip + aFromButtonToPa]
	mov esi, r12d
	mov edx, eax
	xor eax, eax
	call write_log_line_cc1cc
.Lf8070:
	cmp byte ptr [rbx], 0
	je .Lf8083
	cmp dword ptr [rbx + 36], r14d
	jne .Lf8083
	mov rdi, rbx
	call update_window_on_screen
.Lf8083:
	mov eax, r15d
	xor al, 1
	movzx ebx, al
	shl ebx, 3
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	movzx eax, r15b
	jmp .Lf80b0
.Lf809f:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf80ae:
	xor eax, eax
.Lf80b0:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf80bf:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
	jmp .Lf80ae
	.size paint_layered_window, . - paint_layered_window
.endif

// Turns the queued rectangles, texts and pictures into draw calls through given functions.
.ifndef FROM_C_render_overlay_draw_list
	.section .text.render_overlay_draw_list,"ax",@progbits
	.globl render_overlay_draw_list
	.type render_overlay_draw_list,@function
render_overlay_draw_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 488
	mov dword ptr [rbp - 64], ecx
	mov rbx, rsi
	mov eax, dword ptr [rip + overlay_int_3efb58]
	inc eax
	mov dword ptr [rip + overlay_int_3efb58], eax
	mov qword ptr [rbp - 456], rdx
	mov qword ptr [rip + overlay_long_3efb60], rdx
	mov qword ptr [rbp - 464], r8
	mov qword ptr [rip + overlay_long_3efb68], r8
	mov qword ptr [rbp - 480], rdi
	mov qword ptr [rip + overlay_long_3efb70], rdi
	xor ecx, ecx
	cmp eax, dword ptr [rip + overlay_int_3efb78]
	setb cl
	lea ecx, [rcx + rcx + 1]
	mov dword ptr [rip + overlay_int_3efb7c], 0
	mov dword ptr [rip + overlay_int_3efb80], 0
	mov dword ptr [rip + overlay_int_3efb84], 0
	imul edx, ecx, 6000
	mov dword ptr [rip + overlay_int_3efb88], edx
	shl ecx, 6
	mov dword ptr [rip + overlay_int_3efb8c], ecx
	mov dword ptr [rip + overlay_int_3efb90], 64
	mov ecx, dword ptr [rip + overlay_int_3efb94]
	mov dword ptr [rip + overlay_int_3efb98], ecx
	mov dword ptr [rip + overlay_int_3efb94], 0
	xorps xmm0, xmm0
	movaps xmmword ptr [rip + overlay_block_3efba0], xmm0
	mov dword ptr [rip + overlay_int_3efbb0], 0
	mov dword ptr [rip + overlay_int_3efbb8], eax
	call upload_atlas_rows_in_chunks
	test rbx, rbx
	mov qword ptr [rbp - 232], rbx
	je .L1014ff
	mov r8, rbx
	movabs r12, -281474976645119
	xor ebx, ebx
	jmp .L100d5e
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100d00:
	mov r14, rax
	mov r13, r12
	mov r12, qword ptr [rbp - 48]
	mov byte ptr [r12 + 8], 1
	lea rdi, [rbp - 144]
	lea rsi, [rbp - 448]
	call build_gradient_quad_vertices
	mov r8, r15
	mov word ptr [r12 + 18], ax
	movsd xmm0, qword ptr [rbp - 144]
	movsd xmm1, qword ptr [rbp - 136]
	addps xmm1, xmm0
	movlhps xmm0, xmm1
	mulps xmm0, xmmword ptr [rbp - 160]
	movups xmmword ptr [r12 + 24], xmm0
	mov r12, r13
.L100d52:
	add rbx, r14
	cmp rbx, r8
	jae .L1014ff
.L100d5e:
	mov rax, qword ptr [rip + overlay_long_3efb70]
	mov r13, qword ptr [rax + 8*rbx]
	movsd xmm0, qword ptr [rip + overlay_long_3efb60]
.if GAME_VERSION == 1002
	.byte 0x0f,0x14,0x05,0x98,0xb2,0x06,0x00
.else
	.byte 0x0f,0x14,0x05,0x38,0xb3,0x06,0x00
.endif
	movapd xmm1, xmmword ptr [rip + overlay_block_16be70]
	orpd xmm0, xmm1
	subpd xmm0, xmm1
	cvtpd2ps xmm0, xmm0
	movapd xmmword ptr [rbp - 80], xmm0
	movapd xmm2, xmm0
	unpcklpd xmm2, xmm0
	mov rcx, qword ptr [rip + overlay_long_3efb50]
	movsxd rdx, dword ptr [rip + overlay_int_3efb84]
	lea esi, [rdx + 1]
	mov dword ptr [rip + overlay_int_3efb84], esi
	imul rdx, rdx, 56
	lea rsi, [rcx + rdx]
	mov qword ptr [rbp - 48], rsi
	movsd xmm0, qword ptr [r13 + 8]
	movsd xmm1, qword ptr [r13 + 16]
	addps xmm1, xmm0
	movzx esi, byte ptr [r13 + 28]
	shl esi, 16
	movzx edi, byte ptr [r13 + 29]
	shl edi, 8
	or edi, esi
	movzx esi, byte ptr [r13 + 30]
	or esi, edi
	mov qword ptr [rcx + rdx], r13
	mov dword ptr [rcx + rdx + 8], 0
	mov word ptr [rcx + rdx + 12], 0
	mov word ptr [rcx + rdx + 14], bx
	mov qword ptr [rcx + rdx + 16], r12
	movlhps xmm0, xmm1
	movapd xmmword ptr [rbp - 160], xmm2
	mulps xmm0, xmm2
	movups xmmword ptr [rcx + rdx + 24], xmm0
	mov dword ptr [rcx + rdx + 40], 0
	mov dword ptr [rcx + rdx + 44], esi
	mov qword ptr [rcx + rdx + 48], 0
	mov rcx, qword ptr [rip + overlay_long_3efb68]
	cmp byte ptr [rcx + 32], 0
	je .L100e62
	lea rdi, [rax + 8*rbx]
	mov rsi, r8
	sub rsi, rbx
	mov rdx, qword ptr [rip + overlay_long_3efb60]
	lea rcx, [rbp - 144]
	mov r15, r8
	call layout_emoji_glyph_run
	mov r8, r15
	test rax, rax
	jne .L100d00
.L100e62:
	movzx eax, byte ptr [r13]
	cmp eax, 2
	je .L100fb0
	movaps xmm2, xmmword ptr [rbp - 80]
	shufps xmm2, xmm2, 85
	cmp eax, 1
	jne .L101010
	movaps xmmword ptr [rbp - 160], xmm2
	lea rdi, [rbp - 448]
	mov rsi, r13
	call compute_item_transform
	mov rcx, qword ptr [rbp - 48]
	mov byte ptr [rcx + 8], 2
	mov eax, dword ptr [rbp - 428]
	mov dword ptr [rbp - 208], eax
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	movss xmm0, dword ptr [rbp - 448]
	movss dword ptr [rbp - 96], xmm1
	mulss xmm0, xmm1
	movss dword ptr [rcx + 40], xmm0
	movzx r12d, byte ptr [r13 + 36]
	xor r12, 32392
	movabs r15, -7046029254386353131
	imul r12, r15
	mov r14, r12
	shr r14, 29
	movss xmm0, dword ptr [r13 + 32]
	movss dword ptr [rbp - 512], xmm0
	mov edx, 4
	lea rdi, [rbp - 272]
	lea rsi, [rbp - 512]
	call memcpy_import
	mov ecx, dword ptr [rbp - 272]
	xor rcx, r12
	xor rcx, r14
	mov r14, qword ptr [rbp - 48]
	imul rcx, r15
	mov rax, rcx
	shr rax, 29
	xor rax, rcx
	mov qword ptr [r14 + 48], rax
	movzx edx, byte ptr [r13 + 64]
	test dl, dl
	je .L100f62
	lea rcx, [r13 + 65]
	.byte 0x66,0x90
.L100f40:
	movzx edx, dl
	xor rdx, rax
	imul rdx, r15
	mov rax, rdx
	shr rax, 29
	xor rax, rdx
	mov qword ptr [r14 + 48], rax
	movzx edx, byte ptr [rcx]
	inc rcx
	test dl, dl
	jne .L100f40
.L100f62:
	lea rsi, [r13 + 64]
	movss xmm0, dword ptr [rbp - 424]
	movaps xmmword ptr [rbp - 192], xmm0
	movss dword ptr [r14 + 24], xmm0
	movzx edi, byte ptr [r13 + 36]
	test edi, edi
	movaps xmm2, xmmword ptr [rbp - 160]
	je .L10110c
	movss xmm0, dword ptr [r13 + 32]
	mulss xmm0, xmm2
	call measure_font_text_width
	jmp .L101127
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100fb0:
	mov r15, r12
	mov r12, r8
	mov edi, dword ptr [r13 + 40]
	call is_overlay_texture_id
	mov r14d, 1
	test al, al
	je .L100ff9
	mov rdi, r13
	call hash_text_layout_key
	mov r15, qword ptr [rbp - 48]
	mov qword ptr [r15 + 48], rax
	mov rdi, r13
	mov rsi, rax
	call tint_color_for_picture
	cmp eax, 16777215
	jbe .L101207
	movabs r15, -281474976645119
.L100ff9:
	mov r8, r12
	mov r12, r15
	jmp .L100d52
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L101010:
	mov rsi, r12
	movss xmm0, dword ptr [r13 + 24]
	ucomiss xmm0, dword ptr [rip + int_16c598]
	mov r15, qword ptr [rbp - 48]
	jne .L1011a5
	jp .L1011a5
	mov byte ptr [r15 + 8], 3
	movss xmm0, dword ptr [r13 + 16]
	mulss xmm0, dword ptr [rbp - 80]
	ucomiss xmm0, dword ptr [rip + overlay_int_16c814]
	movabs rax, -6309703994368579199
	jbe .L101098
	movss xmm1, dword ptr [rip + overlay_int_16c974]
	ucomiss xmm1, xmm0
	jbe .L101098
	xor eax, eax
	xorps xmm1, xmm1
	ucomiss xmm1, xmm0
	seta al
	mulss xmm0, dword ptr [rip + int_16c5f8]
	lea rcx, [rip + data_16d108]
	addss xmm0, dword ptr [rcx + 4*rax]
	cvttss2si rax, xmm0
	xor rax, 20509
	movabs rcx, -7046029254386353131
	imul rax, rcx
.L101098:
	movss xmm0, dword ptr [r13 + 20]
	mulss xmm0, xmm2
	ucomiss xmm0, dword ptr [rip + overlay_int_16c814]
	mov ecx, 100000
	jbe .L1010e1
	movss xmm1, dword ptr [rip + overlay_int_16c974]
	ucomiss xmm1, xmm0
	jbe .L1010e1
	xor ecx, ecx
	xorps xmm1, xmm1
	ucomiss xmm1, xmm0
	seta cl
	mulss xmm0, dword ptr [rip + int_16c5f8]
	lea rdx, [rip + data_16d108]
	addss xmm0, dword ptr [rdx + 4*rcx]
	cvttss2si rcx, xmm0
.L1010e1:
	xor rcx, rax
	shr rax, 29
	xor rax, rcx
	movabs rcx, -7046029254386353131
	imul rax, rcx
	mov rcx, rax
	shr rcx, 29
	xor rcx, rax
	mov qword ptr [r15 + 48], rcx
	jmp .L1011f9
.L10110c:
	movss xmm0, dword ptr [r13 + 32]
	movaps xmm1, xmmword ptr [rbp - 80]
	divss xmm1, xmm2
	mov rdi, rsi
	call measure_builtin_text_width
	mulss xmm0, dword ptr [rbp - 80]
.L101127:
	mov r8, qword ptr [rbp - 232]
	movabs r12, -281474976645119
	mov edx, dword ptr [rbp - 208]
	add edx, edx
	cmp byte ptr [r13 + 36], 0
	xorps xmm1, xmm1
	je .L101157
	movss xmm1, dword ptr [rbp - 96]
	addss xmm1, dword ptr [rbp - 436]
.L101157:
	unpcklps xmm1, xmm0
	movss xmm0, dword ptr [rbp - 420]
	unpcklps xmm0, xmmword ptr [rbp - 192]
	addps xmm0, xmm1
	movlps qword ptr [r14 + 28], xmm0
	mov eax, dword ptr [rbp - 432]
	mov ecx, 0
	cmove edx, ecx
	sub eax, edx
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	mulss xmm1, dword ptr [rbp - 444]
	addss xmm1, xmm0
	movss dword ptr [r14 + 36], xmm1
	mov r14d, 1
	jmp .L100d52
.L1011a5:
	movsd xmm0, qword ptr [r15 + 24]
	movsd xmm1, qword ptr [r15 + 32]
	movaps xmm2, xmm0
	addps xmm2, xmm1
	mulps xmm2, xmmword ptr [rip + block_16c210]
	movlhps xmm3, xmm2
	subps xmm1, xmm0
	movaps xmm0, xmm1
	mulps xmm0, xmm1
	shufps xmm0, xmm0, 85
	mulss xmm1, xmm1
	addss xmm1, xmm0
	xorps xmm0, xmm0
	sqrtss xmm0, xmm1
	mulss xmm0, dword ptr [rip + int_16c700]
	shufps xmm0, xmm0, 0
	subps xmm2, xmm0
	addps xmm0, xmm3
	movsd xmm0, xmm2
	movupd xmmword ptr [r15 + 24], xmm0
.L1011f9:
	mov r14d, 1
	mov r12, rsi
	jmp .L100d52
.L101207:
	mov byte ptr [r15 + 8], 4
	mov dword ptr [r15 + 44], eax
	lea rax, [rbx + 1]
	mov r8, r12
	cmp rax, r12
	jae .L1014ba
	movsd xmm0, qword ptr [rip + overlay_long_3efb60]
.if GAME_VERSION == 1002
	.byte 0x0f,0x14,0x05,0xe1,0xad,0x06,0x00
.else
	.byte 0x0f,0x14,0x05,0x81,0xae,0x06,0x00
.endif
	movapd xmm1, xmmword ptr [rip + overlay_block_16be70]
	orpd xmm0, xmm1
	subpd xmm0, xmm1
	cvtpd2ps xmm5, xmm0
	movss xmm1, dword ptr [r15 + 28]
	mov rax, qword ptr [rip + overlay_long_3efb70]
	mov r12, qword ptr [rax + 8*rbx]
	movss xmm0, dword ptr [r15 + 24]
	movss xmm6, dword ptr [r15 + 32]
	sub r8, rbx
	mov qword ptr [rbp - 96], r8
	lea rax, [8*rbx]
	mov qword ptr [rbp - 192], rax
	mov r15d, 1
	movss dword ptr [rbp - 52], xmm1
	movaps xmm2, xmm0
	movapd xmmword ptr [rbp - 256], xmm5
	jmp .L1012f6
	.byte 0x66,0x90
.L101290:
	xor r13, qword ptr [rsi + 48]
	movabs rdx, -7046029254386353131
	imul r13, rdx
	xor rcx, r13
	shr r13, 29
	xor r13, rcx
	imul r13, rdx
	xor rax, r13
	shr r13, 29
	xor r13, rax
	imul r13, rdx
	mov rax, r13
	shr rax, 29
	xor rax, r13
	mov qword ptr [rsi + 48], rax
	movss xmm1, dword ptr [rsi + 28]
	minss xmm1, xmm4
	movss dword ptr [rsi + 28], xmm1
	movsd xmm2, qword ptr [rsi + 32]
	maxps xmm2, xmm6
	movlps qword ptr [rsi + 32], xmm2
	inc r15
	movaps xmm2, xmm3
	cmp qword ptr [rbp - 96], r15
	je .L1014f9
.L1012f6:
	mov rax, qword ptr [rip + overlay_long_3efb70]
	add rax, qword ptr [rbp - 192]
	mov r14, qword ptr [rax + 8*r15]
	cmp byte ptr [r14], 2
	jne .L1014d1
	mov eax, dword ptr [r14 + 40]
	cmp eax, dword ptr [r12 + 40]
	jne .L1014d1
	movzx eax, byte ptr [r14 + 31]
	cmp al, byte ptr [r12 + 31]
	jne .L1014d1
	cmp byte ptr [r12 + 44], 0
	jne .L1014d1
	cmp byte ptr [r14 + 44], 0
	jne .L1014d1
	movsd xmm3, qword ptr [r14 + 8]
	movaps xmm7, xmm3
	mulps xmm7, xmm5
	movaps xmm4, xmm6
	subss xmm4, xmm2
	mulss xmm4, dword ptr [rip + int_16c920]
	addss xmm4, xmm2
	ucomiss xmm7, xmm4
	jbe .L1014d1
	mov rax, qword ptr [rbp - 48]
	movss xmm2, dword ptr [rax + 36]
	movaps xmm4, xmm2
	subss xmm4, xmm1
	addss xmm6, xmm4
	ucomiss xmm7, xmm6
	ja .L1014d1
	movaps xmm4, xmm7
	shufps xmm4, xmm7, 85
	ucomiss xmm4, xmm2
	jae .L1014d1
	movsd xmm2, qword ptr [r14 + 16]
	addps xmm3, xmm2
	mulps xmm3, xmm5
	movaps xmm2, xmm3
	shufps xmm2, xmm3, 85
	ucomiss xmm1, xmm2
	jae .L1014d1
	movaps xmm1, xmm3
	subss xmm1, xmm0
	ucomiss xmm1, dword ptr [rip + overlay_int_16c890]
	ja .L1014d1
	movaps xmmword ptr [rbp - 208], xmm4
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 80], xmm3
	mov rdi, r14
	call hash_text_layout_key
	mov r13, rax
	mov rdi, r14
	mov rsi, rax
	call tint_color_for_picture
	mov rsi, qword ptr [rbp - 48]
	cmp eax, dword ptr [rsi + 44]
	jne .L1014d5
	movss xmm0, dword ptr [rsi + 24]
	movaps xmm3, xmmword ptr [rbp - 160]
	movaps xmm1, xmm3
	subss xmm1, xmm0
	ucomiss xmm1, dword ptr [rip + overlay_int_16c814]
	mov eax, 100000
	mov ecx, 100000
	jbe .L101459
	movss xmm2, dword ptr [rip + overlay_int_16c974]
	ucomiss xmm2, xmm1
	jbe .L101459
	xor ecx, ecx
	xorps xmm2, xmm2
	ucomiss xmm2, xmm1
	seta cl
	mulss xmm1, dword ptr [rip + int_16c5f8]
	lea rdx, [rip + data_16d108]
	addss xmm1, dword ptr [rdx + 4*rcx]
	cvttss2si rcx, xmm1
.L101459:
	movaps xmm4, xmmword ptr [rbp - 208]
	movaps xmm1, xmm4
	subss xmm1, dword ptr [rbp - 52]
	ucomiss xmm1, dword ptr [rip + overlay_int_16c814]
	movaps xmm5, xmmword ptr [rbp - 256]
	movaps xmm6, xmmword ptr [rbp - 80]
	jbe .L101290
	movss xmm2, dword ptr [rip + overlay_int_16c974]
	ucomiss xmm2, xmm1
	jbe .L101290
	xor eax, eax
	xorps xmm2, xmm2
	ucomiss xmm2, xmm1
	seta al
	mulss xmm1, dword ptr [rip + int_16c5f8]
	lea rdx, [rip + data_16d108]
	addss xmm1, dword ptr [rdx + 4*rax]
	cvttss2si rax, xmm1
	jmp .L101290
.L1014ba:
	mov dword ptr [r15 + 16], 65537
	movabs r12, -281474976645119
	jmp .L100d52
.L1014d1:
	mov rsi, qword ptr [rbp - 48]
.L1014d5:
	mov word ptr [rsi + 18], r15w
	mov word ptr [rsi + 16], r15w
	movzx r14d, r15w
	mov r8, qword ptr [rbp - 232]
	movabs r12, -281474976645119
	jmp .L100d52
.L1014f9:
	mov r15, qword ptr [rbp - 96]
	jmp .L1014d5
.L1014ff:
	mov eax, dword ptr [rip + overlay_int_3efb84]
	test eax, eax
	mov r12d, dword ptr [rbp - 64]
	.byte 0x0f,0x8e,0x7f,0x00,0x00,0x00
	mov rcx, qword ptr [rip + overlay_long_3efb50]
	cmp eax, 16
	jae .L101521
	xor edx, edx
	jmp .L101580
.L101521:
	mov edx, eax
	and edx, 2147483632
	lea esi, [rax + rax]
	and esi, -32
	movdqa xmm0, xmmword ptr [rip + overlay_block_16b860]
	xor edi, edi
	movdqa xmm1, xmmword ptr [rip + overlay_block_16b190]
	movdqa xmm2, xmmword ptr [rip + overlay_block_16bf20]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L101550:
	movdqa xmm3, xmm0
	paddw xmm3, xmm1
	movdqu xmmword ptr [rcx + rdi + 124096], xmm0
	movdqu xmmword ptr [rcx + rdi + 124112], xmm3
	paddw xmm0, xmm2
	add rdi, 32
	cmp rsi, rdi
	jne .L101550
	cmp rdx, rax
	je .L101590
	.byte 0x0f,0x1f,0x40,0x00
.L101580:
	mov word ptr [rcx + 2*rdx + 124096], dx
	inc rdx
	cmp rax, rdx
	jne .L101580
.L101590:
	call has_overlay_picture_cache
	mov ecx, dword ptr [rip + overlay_int_3efb84]
	test al, al
	je .L10212f
	cmp ecx, 641
	jge .L10212f
	mov rbx, qword ptr [rip + overlay_long_3efb50]
	test ecx, ecx
	jle .L1016c8
	lea rdx, [rbx + 44]
	xor esi, esi
	movss xmm0, dword ptr [rip + int_16c744]
	xor eax, eax
	jmp .L1015ed
.L1015d0:
	imul rdi, rsi, 56
	mov word ptr [rbx + rdi + 12], r9w
	cmp r9d, eax
	cmovg eax, r9d
	inc rsi
	cmp rsi, rcx
	je .L1016c4
.L1015ed:
	mov r9d, 0
	test rsi, rsi
	je .L1015d0
	imul rdi, rsi, 56
	add rdi, rbx
	add rdi, 24
	xor r9d, r9d
	mov r8, rsi
.L101609:
	mov r10d, r8d
	mov r8d, r8d
	dec r8
	lea r11d, [r10 - 1]
	imul r11, r11, 56
	add r11, rdx
	jmp .L101634
	nop
.L101620:
	lea r14d, [r10 - 1]
	dec r8
	add r11, -56
	cmp r10d, 1
	mov r10d, r14d
	jle .L1015d0
.L101634:
	movzx r14d, word ptr [r11 - 32]
	cmp r9d, r14d
	ja .L101620
	movss xmm1, dword ptr [r11 - 12]
	addss xmm1, xmm0
	movss xmm2, dword ptr [rdi]
	ucomiss xmm2, xmm1
	jae .L101620
	movss xmm1, dword ptr [rdi + 8]
	addss xmm1, xmm0
	movss xmm2, dword ptr [r11 - 20]
	ucomiss xmm2, xmm1
	jae .L101620
	movss xmm1, dword ptr [r11 - 8]
	addss xmm1, xmm0
	movss xmm2, dword ptr [rdi + 4]
	ucomiss xmm2, xmm1
	jae .L101620
	movss xmm1, dword ptr [rdi + 12]
	addss xmm1, xmm0
	movss xmm2, dword ptr [r11 - 16]
	ucomiss xmm2, xmm1
	jae .L101620
	cmp byte ptr [r11 - 36], 2
	jb .L1016a7
	cmp byte ptr [rdi - 16], 2
	jb .L1016a7
	mov r9d, dword ptr [r11]
	cmp r9d, dword ptr [rdi + 20]
	sete r9b
	jmp .L1016aa
.L1016a7:
	xor r9d, r9d
.L1016aa:
	xor r9b, 1
	movzx r9d, r9b
	add r9d, r14d
	cmp r10d, 2
	jge .L101609
	jmp .L1015d0
.L1016c4:
	inc eax
	jmp .L1016cd
.L1016c8:
	mov eax, 1
.L1016cd:
	mov edx, ecx
	and edx, 2147483646
	lea rsi, [rbx + 68]
	xor edi, edi
	mov r8d, eax
	xor r9d, r9d
	mov r10d, eax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1016f0:
	test ecx, ecx
	jg .L1016fe
	dec r10d
	jne .L1016f0
	jmp .L101ca4
.L1016fe:
	cmp ecx, 1
	jne .L101737
	xor r10d, r10d
.L101706:
	test cl, 1
	je .L101729
	imul r11, r10, 56
	movzx r11d, word ptr [rbx + r11 + 12]
	cmp edi, r11d
	jne .L101729
	movsxd r11, r9d
	inc r9d
	mov word ptr [rbx + 2*r11 + 124096], r10w
.L101729:
	inc edi
	dec r8d
	cmp edi, eax
	je .L101784
	mov r10d, r8d
	jmp .L1016f0
.L101737:
	mov r11, rsi
	xor r10d, r10d
	jmp .L10174d
	nop
.L101740:
	add r10, 2
	add r11, 112
	cmp rdx, r10
	je .L101706
.L10174d:
	movzx r14d, word ptr [r11 - 56]
	cmp edi, r14d
	jne .L101766
	movsxd r14, r9d
	inc r9d
	mov word ptr [rbx + 2*r14 + 124096], r10w
.L101766:
	movzx r14d, word ptr [r11]
	cmp edi, r14d
	jne .L101740
	movsxd r14, r9d
	inc r9d
	lea r15d, [r10 + 1]
	mov word ptr [rbx + 2*r14 + 124096], r15w
	jmp .L101740
.L101784:
	mov eax, dword ptr [rip + overlay_long_3efb60]
	mov ecx, dword ptr [rip + overlay_data_3efb64]
	xor r14d, r14d
	movss xmm7, dword ptr [rip + overlay_int_16c814]
	movss xmm8, dword ptr [rip + overlay_int_16c974]
	xorps xmm9, xmm9
	movss xmm10, dword ptr [rip + int_16c5f8]
	lea r15, [rip + data_16d108]
	jmp .L1017f3
.L1017ba:
	mov rbx, rdx
	movss xmm7, dword ptr [rip + overlay_int_16c814]
	movss xmm8, dword ptr [rip + overlay_int_16c974]
	xorps xmm9, xmm9
	movss xmm10, dword ptr [rip + int_16c5f8]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1017e0:
	inc r14
	movsxd rdx, dword ptr [rip + overlay_int_3efb84]
	cmp r14, rdx
	jge .L101ca4
.L1017f3:
	movzx edx, word ptr [rbx + 2*r14 + 124096]
	imul r13, rdx, 56
	cmp byte ptr [rbx + r13 + 8], 2
	jb .L1017e0
	movss xmm1, dword ptr [rbx + r13 + 24]
	ucomiss xmm1, xmm7
	jbe .L1017e0
	movss xmm0, dword ptr [rbx + r13 + 28]
	ucomiss xmm0, xmm7
	jbe .L1017e0
	movss xmm3, dword ptr [rbx + r13 + 32]
	ucomiss xmm8, xmm3
	jbe .L1017e0
	movss xmm2, dword ptr [rbx + r13 + 36]
	ucomiss xmm2, xmm0
	jbe .L1017e0
	ucomiss xmm3, xmm1
	jbe .L1017e0
	ucomiss xmm8, xmm2
	jbe .L1017e0
	mov rdx, qword ptr [rbx + r13]
	cmp byte ptr [rdx + 44], 0
	je .L1018a2
	mov esi, eax
	xorps xmm4, xmm4
	cvtsi2ss xmm4, rsi
	movss xmm5, dword ptr [rdx + 48]
	mulss xmm5, xmm4
	ucomiss xmm5, xmm1
	ja .L1017e0
	mov esi, ecx
	xorps xmm5, xmm5
	cvtsi2ss xmm5, rsi
	movss xmm6, dword ptr [rdx + 52]
	mulss xmm6, xmm5
	ucomiss xmm6, xmm0
	ja .L1017e0
	mulss xmm4, dword ptr [rdx + 56]
	ucomiss xmm3, xmm4
	ja .L1017e0
	mulss xmm5, dword ptr [rdx + 60]
	ucomiss xmm2, xmm5
	ja .L1017e0
.L1018a2:
	mov ecx, 100000
	ucomiss xmm8, xmm1
	mov eax, 100000
	jbe .L1018cb
	xor eax, eax
	ucomiss xmm9, xmm1
	seta al
	mulss xmm1, xmm10
	addss xmm1, dword ptr [r15 + 4*rax]
	cvttss2si rax, xmm1
.L1018cb:
	ucomiss xmm8, xmm0
	jbe .L1018ea
	xor ecx, ecx
	ucomiss xmm9, xmm0
	seta cl
	mulss xmm0, xmm10
	addss xmm0, dword ptr [r15 + 4*rcx]
	cvttss2si rcx, xmm0
.L1018ea:
	xor rax, qword ptr [rbx + r13 + 48]
	movabs rsi, -7046029254386353131
	imul rax, rsi
	xor rcx, rax
	shr rax, 29
	xor rax, rcx
	imul rax, rsi
	mov ecx, dword ptr [rbx + r13 + 44]
	xor rcx, rax
	shr rax, 29
	xor rax, rcx
	imul rax, rsi
	movzx ecx, byte ptr [rdx + 31]
	xor rcx, rax
	shr rax, 29
	xor rax, rcx
	imul rax, rsi
	mov rdi, rax
	shr rdi, 29
	xor rdi, rax
	call find_color_cache_slot
	mov esi, dword ptr [rip + overlay_int_3efb58]
	cmp esi, dword ptr [rip + overlay_int_3efb78]
	mov edi, 8
	mov ecx, 1
	cmovb edi, ecx
	add edi, dword ptr [rax + 8]
	mov rdx, qword ptr [rip + overlay_long_3efb50]
	mov eax, dword ptr [rip + overlay_long_3efb60]
	mov ecx, dword ptr [rip + overlay_data_3efb64]
	cmp edi, esi
	ja .L1017ba
	lea rsi, [rbx + r13]
	add rsi, 8
	cmp byte ptr [rsi], 3
	sete dil
	movss xmm0, dword ptr [rsi + 16]
	movsd xmm1, qword ptr [rsi + 20]
	movaps xmm2, xmm1
	shufps xmm2, xmm1, 85
	subss xmm2, xmm0
	movss xmm3, dword ptr [rip + int_16c9f0]
	ucomiss xmm2, xmm3
	movsd xmm2, qword ptr [rsi + 28]
	movaps xmm4, xmm2
	movss xmm2, xmm0
	movlhps xmm2, xmm1
	seta r8b
	and r8b, dil
	shufps xmm4, xmm4, 81
	movaps xmm3, xmm2
	subps xmm3, xmm4
	addps xmm2, xmm4
	movaps xmm0, xmm3
	shufps xmm0, xmm2, 120
	movsxd r10, dword ptr [rip + overlay_int_3efb7c]
	movzx r9d, word ptr [rbx + r13 + 12]
	movaps xmm4, xmm2
	shufps xmm4, xmm2, 255
	movaps xmm6, xmm4
	subss xmm6, xmm3
	shufps xmm2, xmm2, 85
	movaps xmm5, xmm3
	unpckhpd xmm5, xmm3
	movaps xmm1, xmm2
	subss xmm1, xmm5
	mulss xmm1, xmm6
	addss xmm1, xmm1
	test r10, r10
	xorps xmm9, xmm9
	movss xmm10, dword ptr [rip + int_16c5f8]
	movss xmm11, dword ptr [rip + overlay_int_16c890]
	movss xmm12, dword ptr [rip + int_16c7cc]
	movss xmm13, dword ptr [rip + overlay_int_16c62c]
	movss xmm14, dword ptr [rip + overlay_int_16c58c]
	movss xmm15, dword ptr [rip + int_16c7a8]
	jle .L101b6e
	mov r15d, r10d
	lea rdi, [rdx + 202256]
	mov r11, r15
	jmp .L101a66
.L101a56:
	add rdi, 152
	dec r11
	je .L101b5a
.L101a66:
	cmp word ptr [rdi + 4], r9w
	jne .L101a56
	mov r12d, dword ptr [rdi]
	cmp r12d, dword ptr [rsi + 36]
	mov r12d, dword ptr [rbp - 64]
	jne .L101a56
	cmp byte ptr [rdi + 7], r8b
	jne .L101a56
	movss xmm6, dword ptr [rdi + 24]
	movss xmm7, dword ptr [rdi + 32]
	maxss xmm7, xmm2
	minss xmm6, xmm5
	subss xmm7, xmm6
	ucomiss xmm7, xmm11
	ja .L101a56
	movss xmm6, dword ptr [rdi + 28]
	movss xmm8, dword ptr [rdi + 20]
	test r8b, r8b
	je .L101ae8
	movaps xmm7, xmm8
	subss xmm7, xmm3
	ucomiss xmm7, xmm12
	ja .L101a56
	movaps xmm7, xmm3
	subss xmm7, xmm8
	ucomiss xmm7, xmm12
	ja .L101a56
	movaps xmm7, xmm6
	subss xmm7, xmm4
	ucomiss xmm7, xmm12
	ja .L101a56
	movaps xmm7, xmm4
	subss xmm7, xmm6
	ucomiss xmm7, xmm12
	ja .L101a56
	jmp .L101b4e
.L101ae8:
	maxss xmm6, xmm4
	minss xmm8, xmm3
	subss xmm6, xmm8
	ucomiss xmm6, xmm11
	ja .L101a56
	mulss xmm6, xmm7
	addss xmm6, xmm6
	addss xmm6, xmm6
	ucomiss xmm6, xmm13
	ja .L101a56
	movaps xmm7, xmm1
	addss xmm7, xmm1
	addss xmm7, dword ptr [rdi + 16]
	mov r12d, dword ptr [rdi + 12]
	inc r12d
	xorps xmm8, xmm8
	cvtsi2ss xmm8, r12d
	mov r12d, dword ptr [rbp - 64]
	mulss xmm8, xmm14
	mulss xmm7, xmm15
	addss xmm7, xmm8
	ucomiss xmm6, xmm7
	ja .L101a56
.L101b4e:
	lea r15, [rip + data_16d108]
	jmp .L101c3d
.L101b5a:
	cmp r15d, 256
	lea r15, [rip + data_16d108]
	je .L101ca1
.L101b6e:
	lea edi, [r10 + 1]
	mov dword ptr [rip + overlay_int_3efb7c], edi
	imul r10, r10, 152
	lea rdi, [rdx + r10]
	add rdi, 202256
	mov esi, dword ptr [rsi + 36]
	mov dword ptr [rdx + r10 + 202256], esi
	mov word ptr [rdx + r10 + 202260], r9w
	mov byte ptr [rdx + r10 + 202262], 0
	mov byte ptr [rdx + r10 + 202263], r8b
	mov byte ptr [rdx + r10 + 202264], 0
	mov qword ptr [rdx + r10 + 202265], 0
	mov dword ptr [rdx + r10 + 202272], 0
	movups xmmword ptr [rdx + r10 + 202276], xmm0
	mov qword ptr [rdx + r10 + 202292], 0
	mov dword ptr [rdx + r10 + 202300], 0
	mov qword ptr [rdx + r10 + 202304], 25095
	xorps xmm2, xmm2
	movups xmmword ptr [rdx + r10 + 202312], xmm2
	movups xmmword ptr [rdx + r10 + 202328], xmm2
	movups xmmword ptr [rdx + r10 + 202344], xmm2
	movups xmmword ptr [rdx + r10 + 202360], xmm2
	movups xmmword ptr [rdx + r10 + 202376], xmm2
	movups xmmword ptr [rdx + r10 + 202392], xmm2
	mov rdx, qword ptr [rip + overlay_long_3efb50]
.L101c3d:
	movups xmm2, xmmword ptr [rdi + 20]
	movaps xmm3, xmm2
	cmpltps xmm3, xmm0
	movaps xmm4, xmm0
	cmpltps xmm4, xmm2
	movsd xmm4, xmm3
	andps xmm2, xmm4
	andnps xmm4, xmm0
	orps xmm4, xmm2
	movups xmmword ptr [rdi + 20], xmm4
	inc dword ptr [rdi + 12]
	addss xmm1, xmm1
	addss xmm1, dword ptr [rdi + 16]
	movss dword ptr [rdi + 16], xmm1
	sub edi, edx
	add edi, 4294765040
	shr edi, 3
	imul esi, edi, 4294953499
	mov word ptr [rbx + r13 + 22], si
	mov rbx, rdx
	movss xmm7, dword ptr [rip + overlay_int_16c814]
	movss xmm8, dword ptr [rip + overlay_int_16c974]
	jmp .L1017e0
.L101ca1:
	mov rbx, rdx
.L101ca4:
	mov eax, dword ptr [rip + overlay_int_3efb7c]
	test eax, eax
	jle .L101e28
	cmp eax, 4
	jae .L101cbe
	xor ecx, ecx
	jmp .L101dca
.L101cbe:
	mov ecx, eax
	and ecx, 2147483644
	mov edx, eax
	shr edx, 2
	and edx, 536870911
	imul rdx, rdx, 608
	xor esi, esi
	movaps xmm0, xmmword ptr [rip + overlay_block_16bb30]
	movdqa xmm1, xmmword ptr [rip + overlay_block_16c520]
	movaps xmm2, xmmword ptr [rip + block_16c150]
.L101cf0:
	movss xmm3, dword ptr [rbx + rsi + 202732]
	movss xmm4, dword ptr [rbx + rsi + 202580]
	unpcklps xmm4, xmm3
	movss xmm3, dword ptr [rbx + rsi + 202276]
	movss xmm5, dword ptr [rbx + rsi + 202280]
	movss xmm6, dword ptr [rbx + rsi + 202428]
	unpcklps xmm3, xmm6
	movlhps xmm3, xmm4
	movss xmm4, dword ptr [rbx + rsi + 202432]
	unpcklps xmm5, xmm4
	addps xmm3, xmm3
	addps xmm3, xmm0
	cvttps2dq xmm3, xmm3
	paddd xmm3, xmm1
	cvtdq2ps xmm3, xmm3
	mulps xmm3, xmm2
	movss dword ptr [rbx + rsi + 202292], xmm3
	movss xmm4, dword ptr [rbx + rsi + 202736]
	movss xmm6, dword ptr [rbx + rsi + 202584]
	unpcklps xmm6, xmm4
	movlhps xmm5, xmm6
	addps xmm5, xmm5
	addps xmm5, xmm0
	cvttps2dq xmm4, xmm5
	paddd xmm4, xmm1
	cvtdq2ps xmm4, xmm4
	mulps xmm4, xmm2
	movss dword ptr [rbx + rsi + 202296], xmm4
	movaps xmm5, xmm4
	shufps xmm5, xmm3, 17
	shufps xmm5, xmm3, 226
	movlps qword ptr [rbx + rsi + 202444], xmm5
	movaps xmm5, xmm3
	unpckhps xmm5, xmm4
	movlps qword ptr [rbx + rsi + 202596], xmm5
	shufps xmm4, xmm3, 255
	shufps xmm4, xmm3, 226
	movlps qword ptr [rbx + rsi + 202748], xmm4
	add rsi, 608
	cmp rdx, rsi
	jne .L101cf0
	cmp rcx, rax
	je .L101e28
.L101dca:
	mov rdx, rax
	sub rdx, rcx
	imul rcx, rcx, 152
	add rcx, rbx
	add rcx, 202292
	movaps xmm0, xmmword ptr [rip + overlay_block_16b870]
	movdqa xmm1, xmmword ptr [rip + overlay_block_16b330]
	movaps xmm2, xmmword ptr [rip + block_16c210]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L101e00:
	movsd xmm3, qword ptr [rcx - 16]
	addps xmm3, xmm3
	addps xmm3, xmm0
	cvttps2dq xmm3, xmm3
	paddd xmm3, xmm1
	cvtdq2ps xmm3, xmm3
	mulps xmm3, xmm2
	movlps qword ptr [rcx], xmm3
	add rcx, 152
	dec rdx
	jne .L101e00
.L101e28:
	mov ecx, dword ptr [rip + overlay_int_3efb84]
	test ecx, ecx
	jle .L101f80
	xor edx, edx
	movss xmm0, dword ptr [rip + overlay_int_16c814]
	movss xmm1, dword ptr [rip + overlay_int_16c974]
	xorps xmm2, xmm2
	movss xmm3, dword ptr [rip + int_16c5f8]
	lea rsi, [rip + data_16d108]
	movabs r14, -7046029254386353131
	jmp .L101eda
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L101e70:
	lea r11, [rbx + rdi]
	mov rdi, qword ptr [rbx + rdi + 48]
	xor rdi, qword ptr [rbx + r8 + 202304]
	add r8, rbx
	add r8, 202304
	imul rdi, r14
	xor r10, rdi
	shr rdi, 29
	xor rdi, r10
	imul rdi, r14
	xor r9, rdi
	shr rdi, 29
	xor rdi, r9
	imul rdi, r14
	mov r9, qword ptr [r11]
	movzx r9d, byte ptr [r9 + 31]
	xor r9, rdi
	shr rdi, 29
	xor rdi, r9
	imul rdi, r14
	mov r9, rdi
	shr r9, 29
	xor r9, rdi
	mov qword ptr [r8], r9
.L101ece:
	inc rdx
	cmp rcx, rdx
	je .L101f80
.L101eda:
	movzx edi, word ptr [rbx + 2*rdx + 124096]
	imul rdi, rdi, 56
	movzx r8d, word ptr [rbx + rdi + 22]
	test r8w, r8w
	js .L101ece
	imul r8, r8, 152
	movss xmm4, dword ptr [rbx + rdi + 24]
	subss xmm4, dword ptr [rbx + r8 + 202292]
	addss xmm4, xmm4
	ucomiss xmm4, xmm0
	mov r9d, 100000
	mov r10d, 100000
	jbe .L101f3c
	ucomiss xmm1, xmm4
	jbe .L101f3c
	xor r10d, r10d
	ucomiss xmm2, xmm4
	seta r10b
	mulss xmm4, xmm3
	addss xmm4, dword ptr [rsi + 4*r10]
	cvttss2si r10, xmm4
.L101f3c:
	movss xmm4, dword ptr [rbx + rdi + 28]
	subss xmm4, dword ptr [rbx + r8 + 202296]
	addss xmm4, xmm4
	ucomiss xmm4, xmm0
	jbe .L101e70
	ucomiss xmm1, xmm4
	jbe .L101e70
	xor r9d, r9d
	ucomiss xmm2, xmm4
	seta r9b
	mulss xmm4, xmm3
	addss xmm4, dword ptr [rsi + 4*r9]
	cvttss2si r9, xmm4
	jmp .L101e70
.L101f80:
	test eax, eax
	jle .L10212f
	lea r15, [rbp - 444]
	mov r12d, 202352
	xor r13d, r13d
	lea r14, [rbp - 144]
	jmp .L101fcf
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L101fb0:
	mov byte ptr [rbx + r12 - 90], al
.L101fb5:
	inc r13
	movsxd rax, dword ptr [rip + overlay_int_3efb7c]
	add r12, 152
	cmp r13, rax
	jge .L102125
.L101fcf:
	mov rbx, qword ptr [rip + overlay_long_3efb50]
	mov eax, 4
	cmp byte ptr [rbx + r12 - 89], 0
	jne .L10200c
	movss xmm0, dword ptr [rbx + r12 - 68]
	subss xmm0, dword ptr [rbx + r12 - 60]
	addss xmm0, xmm0
	cvttss2si eax, xmm0
	cvttps2dq xmm1, xmm0
	cvtdq2ps xmm1, xmm1
	xor ecx, ecx
	ucomiss xmm0, xmm1
	seta cl
	add eax, ecx
	inc eax
.L10200c:
	movss xmm0, dword ptr [rbx + r12 - 64]
	subss xmm0, dword ptr [rbx + r12 - 56]
	addss xmm0, xmm0
	cvttss2si edx, xmm0
	cvttps2dq xmm1, xmm0
	cvtdq2ps xmm1, xmm1
	xor esi, esi
	ucomiss xmm0, xmm1
	mov rcx, qword ptr [rbx + r12 - 48]
	seta sil
	add esi, edx
	xorps xmm0, xmm0
	movups xmmword ptr [r15 + 16], xmm0
	movups xmmword ptr [r15], xmm0
	mov dword ptr [r15 + 32], 0
	mov dword ptr [rbp - 448], 2147483648
	cmp eax, 65535
	mov edx, 65535
	cmovge eax, edx
	mov word ptr [rbp - 420], ax
	cmp esi, 65534
	mov eax, 65534
	cmovge esi, eax
	inc esi
	mov word ptr [rbp - 418], si
	mov qword ptr [rbp - 144], rcx
	xor rcx, 1
	movabs rax, -7046029254386353131
	imul rcx, rax
	mov rax, rcx
	shr rax, 29
	xor rax, rcx
	mov qword ptr [rbp - 136], rax
	mov edx, 16
	lea rdi, [rbp - 440]
	mov rsi, r14
	call memcpy_import
	mov rax, qword ptr [rbp - 416]
	mov qword ptr [rbx + r12 - 8], rax
	movups xmm0, xmmword ptr [rbp - 448]
	movups xmm1, xmmword ptr [rbp - 432]
	movups xmmword ptr [rbx + r12 - 24], xmm1
	movups xmmword ptr [rbx + r12 - 40], xmm0
	cmp dword ptr [rbx + r12 - 84], 2
	jl .L101fb5
	lea rdi, [rbx + r12]
	add rdi, -40
	lea rsi, [rbx + r12]
	call draw_existing_cached_picture
	test al, al
	je .L101fb0
	movzx ecx, word ptr [rbx + r12 - 12]
	movzx edx, word ptr [rbx + r12 - 10]
	imul edx, ecx
	add dword ptr [rip + overlay_int_3efb94], edx
	jmp .L101fb0
.L102125:
	mov ecx, dword ptr [rip + overlay_int_3efb84]
	mov r12d, dword ptr [rbp - 64]
.L10212f:
	test ecx, ecx
	jle .L102ed3
	lea r13, [rbp - 420]
	xor ecx, ecx
	mov edx, 286
	jmp .L102193
.L102147:
	mov r12, qword ptr [rbp - 88]
	lea r14, [r12 + 64]
	mov rdi, r14
	call strlen
	mov rdi, r12
	mov r12d, dword ptr [rbp - 64]
	mov rsi, r14
	mov edx, eax
	call count_visible_glyphs
	mov word ptr [rbx + r15 + 18], ax
.L10216f:
	mov rcx, qword ptr [rbp - 224]
	mov edx, 286
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L102180:
	inc rcx
	movsxd rax, dword ptr [rip + overlay_int_3efb84]
	cmp rcx, rax
	jge .L102ed3
.L102193:
	mov rbx, qword ptr [rip + overlay_long_3efb50]
	imul r15, rcx, 56
	cmp byte ptr [rbx + r15 + 10], 0
	jne .L102180
	movzx eax, word ptr [rbx + r15 + 22]
	test ax, ax
	js .L1021c2
	imul rax, rax, 152
	cmp byte ptr [rbx + rax + 202262], 2
	je .L102180
.L1021c2:
	lea r14, [rbx + r15]
	movzx eax, byte ptr [rbx + r15 + 8]
	cmp eax, 4
	je .L10232b
	cmp eax, 2
	jne .L102180
	mov qword ptr [rbp - 224], rcx
	mov rax, qword ptr [r14]
	mov qword ptr [rbp - 88], rax
	movss xmm0, dword ptr [rbx + r15 + 24]
	ucomiss xmm0, dword ptr [rip + overlay_int_16c814]
	jbe .L102147
	movss xmm1, dword ptr [rbx + r15 + 28]
	ucomiss xmm1, dword ptr [rip + overlay_int_16c814]
	jbe .L102147
	movss xmm2, dword ptr [rbx + r15 + 32]
	movss xmm3, dword ptr [rip + overlay_int_16c974]
	ucomiss xmm3, xmm2
	jbe .L102147
	movss xmm3, dword ptr [rbx + r15 + 36]
	ucomiss xmm3, xmm1
	jbe .L102147
	ucomiss xmm2, xmm0
	jbe .L102147
	movss xmm0, dword ptr [rip + overlay_int_16c974]
	ucomiss xmm0, xmm3
	jbe .L102147
	lea rdi, [rbp - 512]
	mov r14, qword ptr [rbp - 88]
	mov rsi, r14
	call compute_item_transform
	mov rsi, r14
	movzx eax, byte ptr [r14 + 36]
	mov rcx, rax
	xor rcx, 32391
	movabs r14, -7046029254386353131
	imul rcx, r14
	mov r14, rcx
	shr r14, 29
	xor r14, rcx
	test rax, rax
	je .L1022ec
	mov eax, dword ptr [rip + overlay_data_3efb64]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rax
	mulss xmm0, dword ptr [rsi + 32]
	movss dword ptr [rbp - 448], xmm0
	mov edx, 4
	lea rdi, [rbp - 144]
	lea rsi, [rbp - 448]
	call memcpy_import
	mov rsi, qword ptr [rbp - 88]
	mov eax, dword ptr [rbp - 144]
	xor r14, rax
	movabs rax, -7046029254386353131
	imul r14, rax
	mov rax, r14
	shr rax, 29
	xor r14, rax
.L1022ec:
	mov qword ptr [rbp - 472], r14
	movzx ecx, byte ptr [rsi + 64]
	test cl, cl
	mov edx, 286
	je .L102503
	lea rax, [rsi + 65]
	xor esi, esi
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L102310:
	add cl, -48
	cmp cl, 10
	setb cl
	or sil, cl
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	jne .L102310
	jmp .L102505
.L10232b:
	cmp word ptr [rbx + r15 + 16], 2
	jb .L102180
	mov eax, dword ptr [rip + overlay_int_3efb80]
	cmp eax, 1024
	je .L102180
	movss xmm1, dword ptr [rbx + r15 + 24]
	ucomiss xmm1, dword ptr [rip + overlay_int_16c814]
	jbe .L102180
	movss xmm2, dword ptr [rbx + r15 + 28]
	ucomiss xmm2, dword ptr [rip + overlay_int_16c814]
	jbe .L102180
	movss xmm0, dword ptr [rbx + r15 + 32]
	movss xmm3, dword ptr [rip + overlay_int_16c974]
	ucomiss xmm3, xmm0
	jbe .L102180
	movss xmm3, dword ptr [rbx + r15 + 36]
	ucomiss xmm3, xmm2
	jbe .L102180
	ucomiss xmm0, xmm1
	jbe .L102180
	movss xmm4, dword ptr [rip + overlay_int_16c974]
	ucomiss xmm4, xmm3
	jbe .L102180
	mov qword ptr [rbp - 224], rcx
	movsxd r12, eax
	mov rcx, qword ptr [rbx + r15 + 48]
	xor rcx, rdx
	movabs r13, -7046029254386353131
	imul rcx, r13
	mov rax, rcx
	shr rax, 29
	xor rax, rcx
	unpcklps xmm0, xmm3
	unpcklps xmm1, xmm2
	subps xmm0, xmm1
	lea rcx, [rbp - 444]
	xorps xmm1, xmm1
	movups xmmword ptr [rcx + 16], xmm1
	movups xmmword ptr [rcx], xmm1
	mov dword ptr [rcx + 32], 0
	mov dword ptr [rbp - 448], 2147483648
	addps xmm0, xmmword ptr [rip + block_16b8d0]
	addps xmm0, xmm0
	cvttps2dq xmm1, xmm0
	cvtdq2ps xmm2, xmm1
	cmpltps xmm2, xmm0
	psubd xmm1, xmm2
	movdqa xmm0, xmm1
	pcmpgtd xmm0, xmmword ptr [rip + overlay_block_16bc40]
	pandn xmm0, xmm1
	movdqa xmm2, xmmword ptr [rip + overlay_block_16b2a0]
	pcmpgtd xmm2, xmm1
	pxor xmm2, xmmword ptr [rip + block_16b0f0]
	por xmm2, xmm0
	pshuflw xmm0, xmm2, 232
	movd dword ptr [rbp - 420], xmm0
	mov qword ptr [rbp - 144], rax
	xor rax, 1
	imul rax, r13
	mov rcx, rax
	shr rcx, 29
	xor rcx, rax
	mov qword ptr [rbp - 136], rcx
	mov edx, 16
	lea rdi, [rbp - 440]
	lea rsi, [rbp - 144]
	call memcpy_import
	lea rax, [r12 + 8*r12]
	lea rsi, [rbx + 8*rax]
	add rsi, 128544
	lea rdi, [rbp - 448]
	call draw_existing_cached_picture
	test al, al
	je .L102d76
	movzx ecx, word ptr [rbp - 420]
	movzx edx, word ptr [rbp - 418]
	imul edx, ecx
	add dword ptr [rip + overlay_int_3efb94], edx
	cmp al, 2
	mov r12d, dword ptr [rbp - 64]
	lea r13, [rbp - 420]
	jne .L10216f
	mov eax, dword ptr [rip + overlay_int_3efb80]
	lea ecx, [rax + 1]
	mov dword ptr [rip + overlay_int_3efb80], ecx
	mov word ptr [rbx + r15 + 20], ax
	mov byte ptr [rbx + r15 + 11], 1
	mov word ptr [rbx + r15 + 18], 1
	jmp .L10216f
.L102503:
	xor esi, esi
.L102505:
	mov rax, qword ptr [rbp - 88]
	lea rdi, [rax + 64]
	lea rcx, [rbx + r15]
	add rcx, 20
	mov qword ptr [rbp - 176], rcx
	mov r15, rax
	mov al, 1
	mov dword ptr [rbp - 160], eax
	mov dword ptr [rbp - 164], 0
	movabs rbx, -7046029254386353131
	mov dword ptr [rbp - 268], esi
	mov qword ptr [rbp - 216], rdi
	jmp .L1025bd
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L102550:
	cmp byte ptr [r12], 0
	je .L102584
.L102557:
	mov r14, qword ptr [rbp - 176]
	mov byte ptr [r14 - 9], 0
	mov r12, qword ptr [rbp - 216]
	mov rdi, r12
	call strlen
	mov rdi, r15
	mov rsi, r12
	mov edx, eax
	call count_visible_glyphs
	mov word ptr [r14 - 2], ax
.L102584:
	mov edx, 286
.L102589:
	test byte ptr [rbp - 240], 1
	sete al
	mov esi, dword ptr [rbp - 268]
	and al, sil
	test byte ptr [rbp - 160], al
	mov dword ptr [rbp - 160], 0
	mov r12d, dword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 216]
	je .L102d4e
.L1025bd:
	mov eax, dword ptr [rip + overlay_int_3efb80]
	mov rcx, qword ptr [rbp - 176]
	mov word ptr [rcx], ax
	mov byte ptr [rcx - 9], 0
	mov word ptr [rcx - 2], 0
	cmp byte ptr [rdi], 0
	je .L102d4a
	xorps xmm0, xmm0
	mov byte ptr [rbp - 240], 1
	xor eax, eax
	mov r12, rdi
	jmp .L102636
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102600:
	mov edx, 286
.L102605:
	mov rsi, qword ptr [rbp - 176]
	add word ptr [rsi - 2], cx
	mov rax, qword ptr [rbp - 192]
	addss xmm0, dword ptr [rax]
	movsxd rcx, r14d
	movzx eax, byte ptr [rsi - 9]
	inc al
	mov byte ptr [rsi - 9], al
	cmp byte ptr [r12 + rcx], 0
	lea r12, [r12 + rcx]
	je .L102589
.L102636:
	cmp al, 7
	ja .L102557
	mov rcx, qword ptr [rbp - 176]
	movsx ecx, word ptr [rcx]
	movzx eax, al
	lea edx, [rcx + rax]
	cmp edx, 1023
	jg .L102557
	movss dword ptr [rbp - 52], xmm0
	movsxd rcx, ecx
	mov rdi, qword ptr [rip + overlay_long_3efb50]
	mov edx, dword ptr [rbp - 492]
	mov qword ptr [rbp - 264], rdx
	add edx, edx
	mov esi, 511
	sub esi, edx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, esi
	movss dword ptr [rbp - 208], xmm0
	add rax, rcx
	lea rax, [rax + 8*rax]
	mov qword ptr [rbp - 96], rdi
	mov qword ptr [rbp - 256], rax
	lea rax, [rdi + 8*rax]
	add rax, 128536
	mov qword ptr [rbp - 192], rax
	mov qword ptr [rbp - 448], r12
	mov eax, dword ptr [rip + overlay_data_3efb64]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rax
	movzx eax, byte ptr [r15 + 36]
	mov dword ptr [rbp - 440], eax
	mulss xmm0, dword ptr [r15 + 32]
	movss dword ptr [rbp - 436], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 432], xmm0
	movups xmmword ptr [rbp - 416], xmm0
	mov dword ptr [rbp - 400], 0
	xorps xmm2, xmm2
	mov r14, r12
	xor r15d, r15d
	xorps xmm1, xmm1
	jmp .L102713
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102710:
	movaps xmm2, xmm0
.L102713:
	test byte ptr [rbp - 160], 1
	jne .L10273d
	movzx eax, byte ptr [r14]
	add al, -48
	cmp al, 10
	setb al
	movzx ecx, byte ptr [r12]
	add cl, -48
	cmp cl, 10
	setb cl
	xor cl, al
	jne .L10282d
.L10273d:
	movss dword ptr [rbp - 80], xmm1
	movss dword ptr [rbp - 48], xmm2
	cmp dword ptr [rbp - 440], 0
	je .L102790
	lea rdi, [rbp - 448]
	call next_builtin_glyph_index
	mov dword ptr [rbp - 428], eax
	test eax, eax
	je .L102800
	mov edi, dword ptr [rbp - 440]
	movss xmm0, dword ptr [rbp - 436]
	mov esi, eax
	mov rdx, r13
	call get_font_glyph_metrics
	movss xmm0, dword ptr [rbp - 420]
	jmp .L1027bc
	.byte 0x0f,0x1f,0x40,0x00
.L102790:
	lea rdi, [rbp - 448]
	call next_utf8_codepoint
	mov dword ptr [rbp - 432], eax
	test eax, eax
	js .L102800
	lea rdi, [rbp - 144]
	mov esi, eax
	call get_builtin_glyph_metrics
	movss xmm0, dword ptr [rbp - 144]
.L1027bc:
	movss dword ptr [rbp - 424], xmm0
	movss xmm2, dword ptr [rbp - 48]
	addss xmm0, xmm2
	ucomiss xmm0, dword ptr [rbp - 208]
	ja .L102820
	mov r14, qword ptr [rbp - 448]
	cmp byte ptr [r14 - 1], 32
	cmove r15, r14
	movaps xmm1, xmm0
	je .L102710
	movss xmm1, dword ptr [rbp - 80]
	jmp .L102710
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L102800:
	mov rax, qword ptr [rbp - 448]
	cmp byte ptr [rax], 0
	cmove r14, rax
	movss xmm2, dword ptr [rbp - 48]
	jmp .L10282d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102820:
	test r15, r15
	je .L10282d
	mov r14, r15
	movss xmm2, dword ptr [rbp - 80]
.L10282d:
	mov rax, qword ptr [rbp - 192]
	movss dword ptr [rax], xmm2
	sub r14, r12
	mov r15, qword ptr [rbp - 88]
	mov rdi, r15
	mov rsi, r12
	mov edx, r14d
	call count_visible_glyphs
	test r14d, r14d
	je .L102550
	mov ecx, eax
	mov eax, r12d
	sub eax, dword ptr [rbp - 216]
	mov rdx, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 256]
	mov byte ptr [rdx + 8*rsi + 128528], al
	mov byte ptr [rdx + 8*rsi + 128529], r14b
	movss xmm0, dword ptr [rbp - 52]
	movss dword ptr [rdx + 8*rsi + 128532], xmm0
	mov byte ptr [rdx + 8*rsi + 128530], 0
	cmp ecx, 2
	jl .L102600
	test byte ptr [rbp - 160], 1
	jne .L1028b2
	movzx eax, byte ptr [r12]
	add al, -48
	cmp al, 10
	jb .L102600
.L1028b2:
	mov dword ptr [rbp - 48], ecx
	mov rsi, qword ptr [rbp - 472]
	mov r15, rsi
	test r14d, r14d
	jle .L10297d
	mov edx, r14d
	lea rcx, [rdx - 1]
	mov eax, r14d
	and eax, 3
	cmp rcx, 3
	jae .L1028e2
	xor ecx, ecx
	mov r15, rsi
	jmp .L10294b
.L1028e2:
	sub rdx, rax
	xor ecx, ecx
	mov r15, rsi
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1028f0:
	movzx esi, byte ptr [r12 + rcx]
	xor rsi, r15
	imul rsi, rbx
	movzx edi, byte ptr [r12 + rcx + 1]
	xor rdi, rsi
	shr rsi, 29
	xor rsi, rdi
	imul rsi, rbx
	movzx edi, byte ptr [r12 + rcx + 2]
	xor rdi, rsi
	shr rsi, 29
	xor rsi, rdi
	imul rsi, rbx
	movzx edi, byte ptr [r12 + rcx + 3]
	xor rdi, rsi
	shr rsi, 29
	xor rsi, rdi
	imul rsi, rbx
	mov r15, rsi
	shr r15, 29
	xor r15, rsi
	add rcx, 4
	cmp rdx, rcx
	jne .L1028f0
.L10294b:
	test rax, rax
	je .L10297d
	add rcx, r12
	xor edx, edx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102960:
	movzx esi, byte ptr [rcx + rdx]
	xor rsi, r15
	imul rsi, rbx
	mov r15, rsi
	shr r15, 29
	xor r15, rsi
	inc rdx
	cmp rax, rdx
	jne .L102960
.L10297d:
	mov rax, qword ptr [rbp - 192]
	movss xmm0, dword ptr [rax]
	cvttss2si eax, xmm0
	cvttps2dq xmm1, xmm0
	cvtdq2ps xmm1, xmm1
	xor ecx, ecx
	ucomiss xmm0, xmm1
	seta cl
	add ecx, eax
	mov rax, qword ptr [rbp - 264]
	shl eax, 2
	lea eax, [rax + 2*rcx]
	mov ecx, dword ptr [rbp - 496]
	lea rdx, [rbp - 140]
	xorps xmm0, xmm0
	movups xmmword ptr [rdx + 16], xmm0
	movups xmmword ptr [rdx], xmm0
	mov dword ptr [rdx + 32], 0
	mov dword ptr [rbp - 144], 2147483648
	cmp eax, 65535
	mov edx, 65535
	cmovge eax, edx
	mov word ptr [rbp - 116], ax
	cmp ecx, 65535
	cmovge ecx, edx
	mov word ptr [rbp - 114], cx
	mov qword ptr [rbp - 448], r15
	mov rax, r15
	xor rax, 1
	imul rax, rbx
	mov rcx, rax
	shr rcx, 29
	xor rcx, rax
	mov qword ptr [rbp - 440], rcx
	mov edx, 16
	lea rdi, [rbp - 136]
	lea rsi, [rbp - 448]
	call memcpy_import
	mov rdi, r15
	call find_color_cache_slot
	mov eax, dword ptr [rax + 8]
	mov qword ptr [rbp - 80], rax
	mov r13d, dword ptr [rip + overlay_int_3efb58]
	xor ebx, ebx
	cmp r13d, dword ptr [rip + overlay_int_3efb78]
	setae byte ptr [rbp - 208]
	mov rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 256]
	lea rsi, [rax + 8*rcx]
	add rsi, 128544
	lea rdi, [rbp - 144]
	call draw_existing_cached_picture
	test al, al
	je .L102a88
	movzx ecx, word ptr [rbp - 116]
	movzx edx, word ptr [rbp - 114]
	imul edx, ecx
	add dword ptr [rip + overlay_int_3efb94], edx
.L102a88:
	mov rcx, qword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 256]
	lea rdi, [rcx + 8*rdx]
	add rdi, 128530
	movzx ecx, byte ptr [rbp - 208]
	mov bl, cl
	lea ecx, [rbx + 2*rbx]
	mov rdx, qword ptr [rbp - 80]
	add ecx, edx
	inc ecx
	cmp ecx, r13d
	setbe dl
	cmp al, 2
	sete r8b
	sete byte ptr [rdi]
	and dl, byte ptr [rbp - 160]
	mov esi, dword ptr [rbp - 164]
	and sil, 1
	or sil, dl
	mov dword ptr [rbp - 164], esi
	sete dl
	test al, al
	movabs rbx, -7046029254386353131
	movss xmm0, dword ptr [rbp - 52]
	jne .L102d20
	cmp ecx, r13d
	ja .L102d20
	or dl, byte ptr [rbp - 160]
	test dl, 1
	je .L102d20
	cmp byte ptr [rip + overlay_block_3efbbc], 0
	jne .L102d20
	cmp dword ptr [rip + overlay_int_3efb88], 0
	jle .L102d20
	cmp dword ptr [rip + overlay_int_3efb8c], 0
	jle .L102d20
	mov ecx, dword ptr [rip + overlay_int_3efb58]
	movzx eax, word ptr [rbp - 116]
	cmp ecx, dword ptr [rip + overlay_int_3efbf0]
	jae .L102b66
	cmp eax, 1024
	ja .L102d20
	movzx ecx, word ptr [rbp - 114]
	mov edx, ecx
	imul edx, eax
	cmp edx, dword ptr [rip + overlay_int_3efbf8]
	jl .L102b75
	jmp .L102d20
.L102b66:
	cmp eax, 1024
	ja .L102d20
	movzx ecx, word ptr [rbp - 114]
.L102b75:
	movzx edx, cx
	cmp edx, 1024
	ja .L102d20
	mov ecx, edx
	imul ecx, eax
	cmp ecx, 460000
	ja .L102d20
	add ecx, dword ptr [rip + overlay_int_3efb98]
	cmp ecx, 2200000
	jg .L102d20
	mov byte ptr [rbp - 80], r8b
	mov r13, rdi
	mov rdi, qword ptr [rip + overlay_long_3efb50]
	mov ecx, 347920
	add rdi, rcx
	mov eax, eax
	imul rdx, rax
	xor esi, esi
	call memset
	movss xmm0, dword ptr [rbp - 504]
	mulss xmm0, dword ptr [rip + int_16c5e8]
	mov rax, qword ptr [rbp - 88]
	cmp byte ptr [rax + 36], 0
	xorps xmm1, xmm1
	je .L102bf6
	movss xmm1, dword ptr [rbp - 500]
	xorps xmm1, xmmword ptr [rip + block_16c1e0]
.L102bf6:
	lea rbx, [rbp - 144]
	mov qword ptr [rsp], rbx
	mov rdi, qword ptr [rbp - 88]
	lea rsi, [rbp - 512]
	mov rdx, r12
	mov ecx, r14d
	movss xmm2, dword ptr [rip + int_16c738]
	movss xmm3, dword ptr [rip + int_16c594]
	mov r8d, 1
	mov r9d, 255
	call draw_text_glyphs
	test al, al
	je .L102ccf
	mov rax, qword ptr [rbp - 112]
	lea rcx, [rbp - 444]
	mov qword ptr [rcx + 31], rax
	movups xmm0, xmmword ptr [rbp - 144]
	movups xmm1, xmmword ptr [rbp - 128]
	movups xmmword ptr [rcx + 15], xmm1
	movups xmmword ptr [rcx - 1], xmm0
	mov eax, dword ptr [rip + overlay_int_3efb58]
	mov byte ptr [rip + overlay_block_3efbbc], 0
	movups xmm0, xmmword ptr [rbp - 448]
	movups xmm1, xmmword ptr [rbp - 432]
	movups xmm2, xmmword ptr [rbp - 421]
	movups xmmword ptr [rip + overlay_data_3efbbd], xmm0
	movups xmmword ptr [rip + overlay_data_3efbcd], xmm1
	movups xmmword ptr [rip + overlay_data_3efbd8], xmm2
	mov dword ptr [rip + overlay_data_3efbe8], 0
	mov dword ptr [rip + overlay_int_3efbec], eax
	mov rdi, rbx
	call reserve_cached_picture
	test al, al
	je .L102ce5
	movzx eax, word ptr [rbp - 116]
	movzx ecx, word ptr [rbp - 114]
	imul ecx, eax
	add dword ptr [rip + overlay_int_3efb98], ecx
	mov byte ptr [rip + overlay_block_3efbbc], 2
	call upload_atlas_rows_in_chunks
	jmp .L102d05
.L102ccf:
	mov ebx, dword ptr [rip + overlay_int_3efb58]
	add ebx, 60
	mov rdi, r15
	call find_color_cache_slot
	mov dword ptr [rax + 8], ebx
	jmp .L102d05
.L102ce5:
	mov eax, dword ptr [rip + overlay_int_3efb58]
	add eax, 6
	mov dword ptr [rip + overlay_int_3efbf0], eax
	movzx eax, word ptr [rbp - 116]
	movzx ecx, word ptr [rbp - 114]
	imul ecx, eax
	mov dword ptr [rip + overlay_int_3efbf8], ecx
.L102d05:
	movabs rbx, -7046029254386353131
	movss xmm0, dword ptr [rbp - 52]
	mov rdi, r13
	movzx r8d, byte ptr [rbp - 80]
	.byte 0x0f,0x1f,0x40,0x00
.L102d20:
	and byte ptr [rbp - 240], r8b
	cmp byte ptr [rdi], 0
	mov eax, 1
	mov ecx, dword ptr [rbp - 48]
	cmovne ecx, eax
	lea r13, [rbp - 420]
	mov edx, 286
	mov r15, qword ptr [rbp - 88]
	jmp .L102605
.L102d4a:
	xor ecx, ecx
	jmp .L102d5f
.L102d4e:
	mov rax, qword ptr [rbp - 176]
	movzx ecx, byte ptr [rax - 9]
	mov eax, dword ptr [rip + overlay_int_3efb80]
.L102d5f:
	movzx ecx, cl
	add ecx, eax
	mov dword ptr [rip + overlay_int_3efb80], ecx
	mov rcx, qword ptr [rbp - 224]
	jmp .L102180
.L102d76:
	lea rax, [rbx + r15]
	add rax, 48
	mov rax, qword ptr [rax]
	mov ecx, 286
	xor rax, rcx
	imul rax, r13
	mov rdi, rax
	shr rdi, 29
	xor rdi, rax
	call find_color_cache_slot
	mov eax, dword ptr [rax + 8]
	mov ecx, dword ptr [rip + overlay_int_3efb58]
	xor edx, edx
	cmp ecx, dword ptr [rip + overlay_int_3efb78]
	setae dl
	lea edx, [rdx + 2*rdx]
	add eax, edx
	inc eax
	cmp eax, ecx
	mov r12d, dword ptr [rbp - 64]
	lea r13, [rbp - 420]
	ja .L10216f
	cmp byte ptr [rip + overlay_block_3efbbc], 0
	jne .L10216f
	cmp dword ptr [rip + overlay_int_3efb88], 0
	jle .L10216f
	cmp dword ptr [rip + overlay_int_3efb8c], 0
	jle .L10216f
	movzx eax, word ptr [rbp - 420]
	cmp ecx, dword ptr [rip + overlay_int_3efbf0]
	jae .L102e24
	cmp eax, 1024
	ja .L10216f
	movzx ecx, word ptr [rbp - 418]
	mov edx, ecx
	imul edx, eax
	cmp edx, dword ptr [rip + overlay_int_3efbf8]
	jl .L102e36
	jmp .L10216f
.L102e24:
	cmp eax, 1024
	ja .L10216f
	movzx ecx, word ptr [rbp - 418]
.L102e36:
	movzx edx, cx
	cmp edx, 1024
	ja .L10216f
	mov ecx, edx
	imul ecx, eax
	cmp ecx, 460000
	ja .L10216f
	add ecx, dword ptr [rip + overlay_int_3efb98]
	cmp ecx, 2200000
	jg .L10216f
	add rbx, r15
	add rbx, 24
	mov rdi, qword ptr [rip + overlay_long_3efb50]
	mov ecx, 347920
	add rdi, rcx
	mov eax, eax
	imul rdx, rax
	xor esi, esi
	call memset
	movss xmm0, dword ptr [rbx]
	movss xmm2, dword ptr [rip + int_16c744]
	addss xmm0, xmm2
	movss xmm1, dword ptr [rbx + 4]
	addss xmm1, xmm2
	mov rdi, r14
	xor esi, esi
	mov edx, 255
	lea rcx, [rbp - 448]
	call draw_text_item
	test al, al
	je .L10216f
	lea rdi, [rbp - 448]
	call queue_atlas_upload
	jmp .L10216f
.L102ed3:
	mov edx, dword ptr [rip + overlay_int_3efb7c]
	test edx, edx
	jle .L103416
	xor r14d, r14d
	jmp .L102f2f
.L102ee6:
	movzx eax, word ptr [r13 + rbx + 202340]
	movzx ecx, word ptr [r13 + rbx + 202342]
	imul ecx, eax
	add dword ptr [rip + overlay_int_3efb98], ecx
	mov byte ptr [rip + overlay_block_3efbbc], 2
	call upload_atlas_rows_in_chunks
.L102f0d:
	mov edx, dword ptr [rip + overlay_int_3efb7c]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102f20:
	inc r14
	movsxd rax, edx
	cmp r14, rax
	jge .L103416
.L102f2f:
	mov r13, qword ptr [rip + overlay_long_3efb50]
	imul rbx, r14, 152
	cmp dword ptr [r13 + rbx + 202268], 2
	jl .L102f20
	cmp byte ptr [r13 + rbx + 202262], 0
	jne .L102f20
	mov rdi, qword ptr [r13 + rbx + 202304]
	call find_color_cache_slot
	mov r15d, dword ptr [rip + overlay_int_3efb58]
	xor r12d, r12d
	cmp r15d, dword ptr [rip + overlay_int_3efb78]
	mov ecx, dword ptr [rax + 8]
	setae al
	cmp byte ptr [rip + overlay_block_3efbbc], 1
	jne .L102fb3
	lea rsi, [rbx + r13]
	add rsi, 202312
	mov edx, 40
	lea rdi, [rip + overlay_data_3efbc0]
	mov qword ptr [rbp - 48], rcx
	mov byte ptr [rbp - 80], al
	call memcmp
	mov rcx, qword ptr [rbp - 48]
	test eax, eax
	movzx eax, byte ptr [rbp - 80]
	je .L103125
.L102fb3:
	mov r12b, al
	lea eax, [r12 + 2*r12]
	add eax, ecx
	inc eax
	cmp eax, r15d
	mov r12d, dword ptr [rbp - 64]
	ja .L102f0d
	cmp byte ptr [rip + overlay_block_3efbbc], 0
	jne .L102f0d
	cmp dword ptr [rip + overlay_int_3efb88], 0
	jle .L102f0d
	cmp dword ptr [rip + overlay_int_3efb8c], 0
	jle .L102f0d
	mov ecx, dword ptr [rip + overlay_int_3efb58]
	movzx eax, word ptr [r13 + rbx + 202340]
	cmp ecx, dword ptr [rip + overlay_int_3efbf0]
	jae .L10302f
	cmp eax, 1024
	ja .L102f0d
	movzx ecx, word ptr [r13 + rbx + 202342]
	mov edx, ecx
	imul edx, eax
	cmp edx, dword ptr [rip + overlay_int_3efbf8]
	jl .L103043
	jmp .L102f0d
.L10302f:
	cmp eax, 1024
	ja .L102f0d
	movzx ecx, word ptr [r13 + rbx + 202342]
.L103043:
	movzx ecx, cx
	cmp ecx, 1024
	ja .L102f0d
	imul ecx, eax
	cmp ecx, 460000
	ja .L102f0d
	add ecx, dword ptr [rip + overlay_int_3efb98]
	cmp ecx, 2200000
	jg .L102f0d
	lea r15, [rbx + r13]
	add r15, 202312
	mov rdi, r15
	lea rsi, [rbp - 448]
	call draw_existing_cached_picture
	test al, al
	jne .L102f0d
	lea rax, [rbx + r13]
	add rax, 202340
	mov rcx, qword ptr [r15 + 32]
	lea rdx, [rbp - 141]
	mov qword ptr [rdx + 32], rcx
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 16]
	movups xmmword ptr [rdx + 16], xmm1
	movups xmmword ptr [rdx], xmm0
	mov ecx, dword ptr [rip + overlay_int_3efb58]
	mov byte ptr [rip + overlay_block_3efbbc], 1
	movups xmm0, xmmword ptr [rbp - 144]
	movups xmm1, xmmword ptr [rbp - 128]
	movups xmm2, xmmword ptr [rbp - 117]
	movups xmmword ptr [rip + overlay_data_3efbbd], xmm0
	movups xmmword ptr [rip + overlay_data_3efbcd], xmm1
	movups xmmword ptr [rip + overlay_data_3efbd8], xmm2
	mov dword ptr [rip + overlay_data_3efbe8], 0
	mov dword ptr [rip + overlay_int_3efbec], ecx
	mov rdi, qword ptr [rip + overlay_long_3efb50]
	mov ecx, 347920
	add rdi, rcx
	movzx eax, word ptr [rax]
	movzx edx, word ptr [r13 + rbx + 202342]
	imul rdx, rax
	xor esi, esi
	call memset
.L103125:
	mov eax, dword ptr [rip + overlay_int_3efb58]
	mov dword ptr [rip + overlay_int_3efbec], eax
	mov eax, dword ptr [rip + overlay_int_3efb84]
	test eax, eax
	jle .L10323e
	mov ecx, dword ptr [rip + overlay_int_3efb8c]
	test ecx, ecx
	jle .L10323e
	lea rdx, [rbx + r13]
	add rdx, 202292
	mov qword ptr [rbp - 80], rdx
	lea rdx, [rbx + r13]
	add rdx, 202312
	mov qword ptr [rbp - 160], rdx
	xor edx, edx
	mov r12d, 62048
	mov r15, qword ptr [rip + overlay_long_3efb50]
	mov qword ptr [rbp - 208], r13
	mov qword ptr [rbp - 192], rbx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L103190:
	movzx esi, word ptr [r15 + 2*r12]
	imul r9, rsi, 56
	movsx rsi, word ptr [r15 + r9 + 22]
	mov esi, esi
	cmp r14, rsi
	jne .L103223
	lea esi, [rdx + 1]
	cmp edx, dword ptr [rip + overlay_data_3efbe8]
	jae .L1031c0
	mov edx, esi
	jmp .L103223
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1031c0:
	mov dword ptr [rbp - 48], esi
	lea rbx, [r15 + r9]
	mov rax, qword ptr [rbp - 80]
	movss xmm0, dword ptr [rax]
	movss xmm1, dword ptr [rax + 4]
	movzx esi, byte ptr [rax - 29]
	mov rax, qword ptr [rbx]
	movzx edx, byte ptr [rax + 31]
	mov rdi, rbx
	mov rcx, qword ptr [rbp - 160]
	mov r13, r9
	call draw_text_item
	test al, al
	je .L10331b
	inc dword ptr [rip + overlay_data_3efbe8]
	mov r15, qword ptr [rip + overlay_long_3efb50]
	mov eax, dword ptr [rip + overlay_int_3efb84]
	mov ecx, dword ptr [rip + overlay_int_3efb8c]
	mov edx, dword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 208]
	mov rbx, qword ptr [rbp - 192]
.L103223:
	lea rsi, [r12 - 62047]
	movsxd rdi, eax
	cmp rsi, rdi
	jge .L10323e
	inc r12
	test ecx, ecx
	jg .L103190
.L10323e:
	cmp byte ptr [rip + overlay_block_3efbbc], 1
	mov r12d, dword ptr [rbp - 64]
	jne .L102f0d
	lea rax, [rbx + r13]
	add rax, 202268
	mov ecx, dword ptr [rip + overlay_data_3efbe8]
	cmp ecx, dword ptr [rax]
	jne .L102f0d
	lea rdi, [rbx + r13]
	add rdi, 202312
	mov rax, qword ptr [r13 + rbx + 202344]
	lea rcx, [rbp - 141]
	mov qword ptr [rcx + 32], rax
	movups xmm0, xmmword ptr [r13 + rbx + 202312]
	movups xmm1, xmmword ptr [r13 + rbx + 202328]
	movups xmmword ptr [rcx + 16], xmm1
	movups xmmword ptr [rcx], xmm0
	mov eax, dword ptr [rip + overlay_int_3efb58]
	mov byte ptr [rip + overlay_block_3efbbc], 0
	movups xmm0, xmmword ptr [rbp - 144]
	movups xmm1, xmmword ptr [rbp - 128]
	movups xmm2, xmmword ptr [rbp - 117]
	movups xmmword ptr [rip + overlay_data_3efbbd], xmm0
	movups xmmword ptr [rip + overlay_data_3efbcd], xmm1
	movups xmmword ptr [rip + overlay_data_3efbd8], xmm2
	mov dword ptr [rip + overlay_data_3efbe8], 0
	mov dword ptr [rip + overlay_int_3efbec], eax
	call reserve_cached_picture
	test al, al
	jne .L102ee6
	mov eax, dword ptr [rip + overlay_int_3efb58]
	add eax, 6
	mov dword ptr [rip + overlay_int_3efbf0], eax
	movzx eax, word ptr [r13 + rbx + 202340]
	movzx ecx, word ptr [r13 + rbx + 202342]
	imul ecx, eax
	mov dword ptr [rip + overlay_int_3efbf8], ecx
	jmp .L102f0d
.L10331b:
	movss xmm0, dword ptr [r15 + r13 + 24]
	ucomiss xmm0, dword ptr [rip + overlay_int_16c814]
	mov ecx, 100000
	mov eax, 100000
	jbe .L103366
	movss xmm1, dword ptr [rip + overlay_int_16c974]
	ucomiss xmm1, xmm0
	jbe .L103366
	xor eax, eax
	xorps xmm1, xmm1
	ucomiss xmm1, xmm0
	seta al
	mulss xmm0, dword ptr [rip + int_16c5f8]
	lea rdx, [rip + data_16d108]
	addss xmm0, dword ptr [rdx + 4*rax]
	cvttss2si rax, xmm0
.L103366:
	movss xmm0, dword ptr [r15 + r13 + 28]
	ucomiss xmm0, dword ptr [rip + overlay_int_16c814]
	mov r12d, dword ptr [rbp - 64]
	movabs rdx, -7046029254386353131
	jbe .L1033b5
	movss xmm1, dword ptr [rip + overlay_int_16c974]
	ucomiss xmm1, xmm0
	jbe .L1033b5
	xor ecx, ecx
	xorps xmm1, xmm1
	ucomiss xmm1, xmm0
	seta cl
	mulss xmm0, dword ptr [rip + int_16c5f8]
	lea rsi, [rip + data_16d108]
	addss xmm0, dword ptr [rsi + 4*rcx]
	cvttss2si rcx, xmm0
.L1033b5:
	xor rax, qword ptr [r15 + r13 + 48]
	imul rax, rdx
	xor rcx, rax
	shr rax, 29
	xor rax, rcx
	imul rax, rdx
	mov ecx, dword ptr [r15 + r13 + 44]
	xor rcx, rax
	shr rax, 29
	xor rax, rcx
	imul rax, rdx
	mov rcx, qword ptr [rbx]
	movzx ecx, byte ptr [rcx + 31]
	xor rcx, rax
	shr rax, 29
	xor rax, rcx
	imul rax, rdx
	mov rdi, rax
	shr rdi, 29
	xor rdi, rax
	call find_color_cache_slot
	mov dword ptr [rax + 8], 2147483647
	mov byte ptr [rip + overlay_block_3efbbc], 0
	jmp .L102f0d
.L103416:
	cmp byte ptr [rip + overlay_block_3efbbc], 1
	jne .L103434
	mov eax, dword ptr [rip + overlay_int_3efbec]
	cmp eax, dword ptr [rip + overlay_int_3efb58]
	je .L103434
	mov byte ptr [rip + overlay_block_3efbbc], 0
.L103434:
	mov r15, qword ptr [rip + overlay_long_3efb50]
	neg r12d
	mov eax, dword ptr [rip + overlay_int_3efb84]
	test eax, eax
	jle .L1034c4
	imul rcx, rax, 56
	mov edi, 4294967295
	xor esi, esi
	jmp .L103490
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103460:
	movzx r8d, word ptr [r15 + rsi + 18]
.L103466:
	add r12d, r8d
	mov r8, qword ptr [r15 + rsi]
	movsx r8d, byte ptr [r8 + 2]
	cmp edi, r8d
	mov r13d, r8d
	cmovg r13d, edi
	cmp r8d, 127
	cmove r13d, edi
	add rsi, 56
	mov edi, r13d
	cmp rcx, rsi
	je .L1034ca
.L103490:
	cmp byte ptr [r15 + rsi + 10], 0
	mov r8d, 0
	jne .L103466
	movzx r8d, word ptr [r15 + rsi + 22]
	test r8w, r8w
	js .L103460
	imul r8, r8, 152
	cmp byte ptr [r15 + r8 + 202262], 2
	mov r8d, 0
	jne .L103460
	jmp .L103466
.L1034c4:
	mov r13d, 4294967295
.L1034ca:
	test edx, edx
	jle .L103628
	mov ecx, edx
	cmp edx, 8
	jae .L1034e0
	xor edx, edx
	jmp .L1035f4
.L1034e0:
	mov edx, ecx
	and edx, 2147483640
	movd xmm0, r12d
	mov esi, ecx
	shr esi, 3
	and esi, 268435455
	imul rsi, rsi, 1216
	xorps xmm1, xmm1
	xor edi, edi
	movdqa xmm2, xmmword ptr [rip + overlay_block_16b3c0]
	movdqa xmm3, xmmword ptr [rip + block_16b810]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103520:
	movzx r8d, byte ptr [r15 + rdi + 202262]
	movzx r9d, byte ptr [r15 + rdi + 202414]
	movzx r10d, byte ptr [r15 + rdi + 202566]
	shl r9d, 8
	or r9d, r8d
	shl r10d, 16
	or r10d, r9d
	movzx r8d, byte ptr [r15 + rdi + 202718]
	shl r8d, 24
	or r8d, r10d
	movd xmm4, r8d
	movzx r8d, byte ptr [r15 + rdi + 202870]
	movzx r9d, byte ptr [r15 + rdi + 203022]
	movzx r10d, byte ptr [r15 + rdi + 203174]
	shl r9d, 8
	or r9d, r8d
	shl r10d, 16
	or r10d, r9d
	movzx r8d, byte ptr [r15 + rdi + 203326]
	shl r8d, 24
	or r8d, r10d
	movd xmm5, r8d
	pcmpeqb xmm4, xmm2
	punpcklbw xmm4, xmm4
	punpcklwd xmm4, xmm4
	pand xmm4, xmm3
	paddd xmm0, xmm4
	pcmpeqb xmm5, xmm2
	punpcklbw xmm5, xmm5
	punpcklwd xmm5, xmm5
	pand xmm5, xmm3
	paddd xmm1, xmm5
	add rdi, 1216
	cmp rsi, rdi
	jne .L103520
	paddd xmm1, xmm0
	pshufd xmm0, xmm1, 238
	paddd xmm0, xmm1
	pshufd xmm1, xmm0, 85
	paddd xmm1, xmm0
	movd r12d, xmm1
	cmp rdx, rcx
	je .L103628
.L1035f4:
	sub rcx, rdx
	imul rdx, rdx, 152
	add rdx, r15
	add rdx, 202262
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103610:
	xor esi, esi
	cmp byte ptr [rdx], 2
	sete sil
	add r12d, esi
	add rdx, 152
	dec rcx
	jne .L103610
.L103628:
	test r12d, r12d
	jle .L1037a6
	mov eax, dword ptr [rip + overlay_int_3efb58]
	add eax, 8
	mov dword ptr [rip + overlay_int_3efb78], eax
	lea rbx, [rbp - 144]
	lea r14, [rbp - 448]
	mov qword ptr [rbp - 160], r15
	jmp .L103683
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103660:
	add eax, dword ptr [rbp - 64]
	sub eax, edx
	add eax, r15d
	mov word ptr [rsi + 18], cx
	mov byte ptr [rsi + 11], 0
	mov r12d, eax
.L103673:
	mov r15, qword ptr [rbp - 160]
	test r12d, r12d
	jle .L1037a0
.L103683:
	mov eax, dword ptr [rip + overlay_int_3efb84]
	test eax, eax
	jle .L1037a6
	mov rcx, qword ptr [rip + overlay_long_3efb50]
	mov rdx, rax
	mov rsi, r15
	xor r9d, r9d
	jmp .L1036b9
.L1036a3:
	mov r9, rsi
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1036b0:
	add rsi, 56
	dec rdx
	je .L103710
.L1036b9:
	cmp byte ptr [rsi + 8], 2
	jne .L1036b0
	mov rdi, qword ptr [rsi]
	cmp byte ptr [rdi + 36], 0
	jne .L1036b0
	cmp byte ptr [rsi + 9], 0
	jne .L1036b0
	cmp word ptr [rsi + 18], 4
	jb .L1036b0
	cmp byte ptr [rsi + 10], 0
	jne .L1036b0
	movzx r8d, word ptr [rsi + 22]
	test r8w, r8w
	js .L1036f8
	imul r8, r8, 152
	cmp byte ptr [rcx + r8 + 202262], 2
	je .L1036b0
.L1036f8:
	test r9, r9
	je .L1036a3
	mov r8, qword ptr [r9]
	movss xmm0, dword ptr [r8 + 32]
	ucomiss xmm0, dword ptr [rdi + 32]
	ja .L1036a3
	jmp .L1036b0
	.byte 0x66,0x90
.L103710:
	test r9, r9
	je .L103790
	mov dword ptr [rbp - 64], r12d
	mov qword ptr [rbp - 48], r9
	mov rax, qword ptr [r9]
	mov qword ptr [rbp - 80], rax
	add rax, 64
	mov qword ptr [rbp - 144], rax
	mov r15d, 4294967295
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103740:
	mov rdi, rbx
	mov rsi, r14
	call find_text_tag_picture
	inc r15d
	test al, al
	jne .L103740
	mov r12, qword ptr [rbp - 144]
	mov rdi, r12
	call strlen
	mov rdi, qword ptr [rbp - 80]
	mov rsi, r12
	mov edx, eax
	call count_visible_glyphs
	lea ecx, [rax + r15]
	mov rsi, qword ptr [rbp - 48]
	mov byte ptr [rsi + 9], 1
	movzx edx, word ptr [rsi + 18]
	cmp ecx, edx
	jl .L103660
	mov r12d, dword ptr [rbp - 64]
	jmp .L103673
.L103790:
	cmp eax, 1
	jne .L10402a
	mov eax, 1
	jmp .L1037a6
.L1037a0:
	mov eax, dword ptr [rip + overlay_int_3efb84]
.L1037a6:
	movsxd rcx, eax
.L1037a9:
	mov edx, dword ptr [rip + overlay_int_3efbb0]
	test eax, eax
	jle .L10382f
	test r12d, r12d
	jle .L10382f
	mov rsi, qword ptr [rip + overlay_long_3efb50]
	lea rdi, [r15 + 22]
	mov r8d, 1
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1037d0:
	mov r9, qword ptr [rdi - 22]
	movsx r9d, byte ptr [r9 + 2]
	cmp r13d, r9d
	jle .L1037e4
	cmp byte ptr [rdi - 12], 0
	je .L1037f7
.L1037e4:
	cmp r8, rcx
	jge .L10382f
	add rdi, 56
	inc r8
	test r12d, r12d
	jg .L1037d0
	jmp .L10382f
.L1037f7:
	movzx r9d, word ptr [rdi]
	test r9w, r9w
	js .L103813
	imul r9, r9, 152
	cmp byte ptr [rsi + r9 + 202262], 2
	je .L1037e4
.L103813:
	cmp byte ptr [rdi - 14], 2
	jne .L1037e4
	movzx r9d, word ptr [rdi - 4]
	sub r12d, r9d
	mov byte ptr [rdi - 12], 1
	inc edx
	mov dword ptr [rip + overlay_int_3efbb0], edx
	jmp .L1037e4
.L10382f:
	test eax, eax
	jle .L1038b1
	test r12d, r12d
	jle .L1038b1
	mov rsi, qword ptr [rip + overlay_long_3efb50]
	add r15, 22
	mov edi, 1
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103850:
	mov r8, qword ptr [r15 - 22]
	movsx r8d, byte ptr [r8 + 2]
	cmp r13d, r8d
	jle .L1038a0
	cmp byte ptr [r15 - 12], 0
	jne .L1038a0
	movzx r8d, word ptr [r15]
	test r8w, r8w
	js .L103881
	imul r8, r8, 152
	cmp byte ptr [rsi + r8 + 202262], 2
	je .L1038a0
.L103881:
	movzx r8d, word ptr [r15 - 4]
	sub r12d, r8d
	mov byte ptr [r15 - 12], 1
	inc edx
	mov dword ptr [rip + overlay_int_3efbb0], edx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1038a0:
	cmp rdi, rcx
	jge .L1038b1
	add r15, 56
	inc rdi
	test r12d, r12d
	jg .L103850
.L1038b1:
	test eax, eax
	jle .L104018
	movss xmm5, dword ptr [rip + int_16c684]
	movss xmm6, dword ptr [rip + int_16c6b0]
	movss xmm7, dword ptr [rip + int_16c700]
	xor r14d, r14d
	jmp .L103913
.L1038d6:
	mov rdi, qword ptr [rax]
	mov rsi, qword ptr [rbp - 456]
	xor edx, edx
	call qword ptr [r8]
.L1038e5:
	movss xmm5, dword ptr [rip + int_16c684]
	movss xmm6, dword ptr [rip + int_16c6b0]
	movss xmm7, dword ptr [rip + int_16c700]
	nop dword ptr [rax]
.L103900:
	inc r14
	movsxd rax, dword ptr [rip + overlay_int_3efb84]
	cmp r14, rax
	jge .L104018
.L103913:
	mov r13, qword ptr [rip + overlay_long_3efb50]
	movzx eax, word ptr [r13 + 2*r14 + 124096]
	imul rbx, rax, 56
	cmp byte ptr [r13 + rbx + 10], 0
	jne .L103900
	movzx eax, word ptr [r13 + rbx + 22]
	test ax, ax
	js .L103990
	imul rcx, rax, 152
	cmp byte ptr [r13 + rcx + 202262], 2
	jne .L103990
	cmp byte ptr [r13 + rcx + 202264], 0
	jne .L103900
	imul rax, rax, 152
	cmp byte ptr [r13 + rax + 202263], 0
	je .L103f2a
	movss xmm0, dword ptr [r13 + rax + 202276]
	movss xmm2, dword ptr [r13 + rax + 202284]
	subss xmm2, xmm0
	jmp .L103f50
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L103990:
	movzx eax, word ptr [r13 + rbx + 18]
	add dword ptr [rip + overlay_block_3efba0], eax
	movzx ecx, byte ptr [r13 + rbx + 8]
	cmp ecx, 1
	je .L103de3
	lea rax, [rbx + r13]
	cmp ecx, 4
	mov r8, qword ptr [rbp - 464]
	je .L103c9d
	cmp ecx, 2
	jne .L1038d6
	mov qword ptr [rbp - 240], r14
	mov r12, qword ptr [rax]
	lea rdi, [rbp - 144]
	mov rsi, r12
	call compute_item_transform
	cmp byte ptr [r13 + rbx + 11], 0
	je .L103edc
	mov eax, dword ptr [rip + overlay_long_3efb60]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rax
	movss dword ptr [rbp - 80], xmm0
	mov eax, dword ptr [rip + overlay_data_3efb64]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rax
	lea r14, [r13 + rbx + 11]
	movss xmm1, dword ptr [rbp - 120]
	movss dword ptr [rbp - 160], xmm1
	movss xmm1, dword ptr [rbp - 144]
	movss xmm2, dword ptr [rbp - 140]
	mov eax, dword ptr [rbp - 124]
	add eax, eax
	mov dword ptr [rbp - 256], eax
	xorps xmm3, xmm3
	cvtsi2ss xmm3, dword ptr [rbp - 128]
	addss xmm3, dword ptr [rip + int_16c684]
	movss xmm4, dword ptr [rbp - 136]
	addss xmm4, dword ptr [rip + int_16c6b0]
	movss xmm5, dword ptr [rbp - 116]
	movss dword ptr [rbp - 88], xmm5
	movss xmm5, dword ptr [rbp - 132]
	movss xmm7, dword ptr [rip + int_16c700]
	addss xmm5, xmm7
	movss dword ptr [rbp - 164], xmm5
	movss dword ptr [rbp - 96], xmm2
	mulss xmm3, xmm2
	movss dword ptr [rbp - 192], xmm0
	divss xmm3, xmm0
	movss dword ptr [rbp - 52], xmm3
	lea rax, [r12 + 48]
	mov qword ptr [rbp - 264], rax
	lea rax, [r12 + 64]
	mov qword ptr [rbp - 216], rax
	movss dword ptr [rbp - 48], xmm1
	mulss xmm4, xmm1
	movss dword ptr [rbp - 176], xmm4
	xor ebx, ebx
	mov qword ptr [rbp - 64], r14
	jmp .L103b5e
	nop
.L103ad0:
	mov rax, qword ptr [rip + overlay_long_3efb68]
	lea rdi, [r15 + 8*r13]
	add rdi, 128544
	addss xmm0, dword ptr [rbp - 176]
	movss xmm3, dword ptr [rbp - 80]
	divss xmm0, xmm3
	mulss xmm1, dword ptr [rbp - 96]
	addss xmm1, dword ptr [rbp - 88]
	divss xmm1, dword ptr [rbp - 192]
	mulss xmm2, dword ptr [rbp - 48]
	divss xmm2, xmm3
	cmp byte ptr [r12 + 44], 0
	mov esi, dword ptr [r12 + 28]
	mov rdx, qword ptr [rbp - 264]
	mov ecx, 0
	cmove rdx, rcx
	movss xmm3, dword ptr [rbp - 52]
	call qword ptr [rax + 16]
	inc dword ptr [rip + overlay_data_3efba8]
.L103b37:
	movzx eax, byte ptr [r14]
	inc rbx
	cmp ebx, eax
	movss xmm5, dword ptr [rip + int_16c684]
	movss xmm6, dword ptr [rip + int_16c6b0]
	movss xmm7, dword ptr [rip + int_16c700]
	jae .L103e59
.L103b5e:
	mov r15, qword ptr [rip + overlay_long_3efb50]
	movsx rax, word ptr [r14 + 9]
	add rax, rbx
	lea r13, [rax + 8*rax]
	movss xmm0, dword ptr [r15 + 8*r13 + 128532]
	mulss xmm0, dword ptr [rbp - 48]
	addss xmm0, dword ptr [rbp - 160]
	cmp byte ptr [r15 + 8*r13 + 128530], 0
	je .L103bf0
	movss xmm2, dword ptr [r15 + 8*r13 + 128536]
	cvttss2si eax, xmm2
	cvttps2dq xmm1, xmm2
	cvtdq2ps xmm1, xmm1
	xor ecx, ecx
	ucomiss xmm2, xmm1
	seta cl
	add eax, dword ptr [rbp - 256]
	add eax, ecx
	xorps xmm2, xmm2
	cvtsi2ss xmm2, eax
	addss xmm2, dword ptr [rip + int_16c744]
	cmp byte ptr [r12 + 36], 0
	movaps xmm1, xmm7
	je .L103ad0
	movss xmm1, dword ptr [rbp - 164]
	jmp .L103ad0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103bf0:
	mov edx, 176
	lea rdi, [rbp - 448]
	mov rsi, r12
	movss dword ptr [rbp - 208], xmm0
	call memcpy_import
	movzx esi, byte ptr [r15 + 8*r13 + 128528]
	add rsi, qword ptr [rbp - 216]
	movzx edx, byte ptr [r15 + 8*r13 + 128529]
	lea r14, [rbp - 384]
	mov rdi, r14
	call memcpy_import
	movzx eax, byte ptr [r15 + 8*r13 + 128529]
	mov byte ptr [rbp + rax - 384], 0
	movss xmm0, dword ptr [rbp - 208]
	divss xmm0, dword ptr [rbp - 80]
	movss dword ptr [rbp - 440], xmm0
	mov byte ptr [rbp - 411], 0
	movzx edx, byte ptr [r15 + 8*r13 + 128529]
	mov rdi, r12
	mov rsi, r14
	mov r14, qword ptr [rbp - 64]
	call count_visible_glyphs
	add dword ptr [rip + overlay_data_3efbac], eax
	mov rax, qword ptr [rip + overlay_long_3efb68]
	mov rsi, qword ptr [rip + overlay_long_3efb60]
	lea rdi, [rbp - 448]
	xor edx, edx
	call qword ptr [rax]
	jmp .L103b37
.L103c9d:
	cmp byte ptr [r13 + rbx + 11], 0
	je .L103e65
	mov ecx, dword ptr [rip + overlay_long_3efb60]
	xorps xmm5, xmm5
	cvtsi2ss xmm5, rcx
	mov ecx, dword ptr [rip + overlay_data_3efb64]
	xorps xmm4, xmm4
	cvtsi2ss xmm4, rcx
	movsx rdx, word ptr [r13 + rbx + 20]
	movsd xmm1, qword ptr [r13 + rbx + 24]
	movsd xmm0, qword ptr [r13 + rbx + 32]
	subps xmm0, xmm1
	addps xmm0, xmmword ptr [rip + block_16b8d0]
	addps xmm0, xmm0
	cvttps2dq xmm3, xmm0
	cvtdq2ps xmm2, xmm3
	cmpltps xmm2, xmm0
	unpcklps xmm2, xmm2
	movmskpd ecx, xmm2
	mov esi, ecx
	shr sil
	and ecx, 1
	movd edi, xmm3
	add edi, ecx
	xorps xmm2, xmm2
	cvtsi2ss xmm2, edi
	addss xmm2, dword ptr [rip + int_16c684]
	movzx ecx, sil
	pshufd xmm0, xmm3, 85
	movd esi, xmm0
	add esi, ecx
	xorps xmm3, xmm3
	cvtsi2ss xmm3, esi
	addss xmm3, dword ptr [rip + int_16c684]
	mov rcx, qword ptr [rip + overlay_long_3efb68]
	lea rdx, [rdx + 8*rdx]
	lea rdi, [r13 + 8*rdx + 128544]
	movaps xmm0, xmm1
	movss xmm6, dword ptr [rip + int_16c744]
	addss xmm0, xmm6
	addss xmm0, dword ptr [rip + int_16c6b0]
	divss xmm0, xmm5
	shufps xmm1, xmm1, 85
	addss xmm1, xmm6
	addss xmm1, dword ptr [rip + int_16c6b0]
	divss xmm1, xmm4
	movss xmm6, dword ptr [rip + int_16c700]
	mulss xmm2, xmm6
	divss xmm2, xmm5
	mulss xmm3, xmm6
	divss xmm3, xmm4
	mov edx, dword ptr [r13 + rbx + 44]
	mov esi, edx
	shr esi, 16
	mov rax, qword ptr [rax]
	movzx eax, byte ptr [rax + 31]
	shl eax, 24
	movzx r8d, dl
	shl r8d, 16
	or r8d, eax
	and edx, 65280
	or edx, r8d
	movzx esi, sil
	or esi, edx
	xor edx, edx
	call qword ptr [rcx + 16]
	movss xmm7, dword ptr [rip + int_16c700]
	movss xmm6, dword ptr [rip + int_16c6b0]
	movss xmm5, dword ptr [rip + int_16c684]
	inc dword ptr [rip + overlay_data_3efba8]
	jmp .L103900
.L103de3:
	movzx eax, word ptr [r13 + rbx + 14]
	mov rcx, qword ptr [rbp - 480]
	lea rdi, [rcx + 8*rax]
	mov rsi, qword ptr [rbp - 232]
	sub rsi, rax
	mov rdx, qword ptr [rbp - 456]
	lea rbx, [rbp - 144]
	mov rcx, rbx
	call layout_emoji_glyph_run
	mov rdi, rbx
	lea rsi, [rbp - 448]
	call build_gradient_quad_vertices
	test eax, eax
	mov r15, qword ptr [rbp - 464]
	jle .L1038e5
	mov ebx, eax
	lea r12, [rbp - 448]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L103e40:
	movzx esi, byte ptr [rbp - 120]
	mov rdi, r12
	call qword ptr [r15 + 8]
	add r12, 28
	dec rbx
	jne .L103e40
	jmp .L1038e5
.L103e59:
	mov r14, qword ptr [rbp - 240]
	jmp .L103900
.L103e65:
	cmp word ptr [r13 + rbx + 16], 0
	movss xmm7, dword ptr [rip + int_16c700]
	je .L103900
	add rbx, r13
	add rbx, 16
	xor r15d, r15d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103e90:
	mov rax, qword ptr [rip + overlay_long_3efb68]
	mov rcx, qword ptr [rip + overlay_long_3efb70]
	movzx edx, word ptr [rbx - 2]
	add rdx, r15
	mov rdi, qword ptr [rcx + 8*rdx]
	mov rsi, qword ptr [rip + overlay_long_3efb60]
	xor edx, edx
	call qword ptr [rax]
	movss xmm7, dword ptr [rip + int_16c700]
	movss xmm6, dword ptr [rip + int_16c6b0]
	movss xmm5, dword ptr [rip + int_16c684]
	movzx eax, word ptr [rbx]
	inc r15
	cmp r15d, eax
	jb .L103e90
	jmp .L103900
.L103edc:
	lea rax, [rbx + r13]
	add rax, 18
	movzx eax, word ptr [rax]
	add dword ptr [rip + overlay_data_3efbac], eax
	mov rax, qword ptr [rip + overlay_long_3efb68]
	mov rsi, qword ptr [rip + overlay_long_3efb60]
	movzx edx, byte ptr [r13 + rbx + 9]
	mov rdi, r12
	call qword ptr [rax]
	movss xmm5, dword ptr [rip + int_16c684]
	movss xmm6, dword ptr [rip + int_16c6b0]
	movss xmm7, dword ptr [rip + int_16c700]
	mov r14, qword ptr [rbp - 240]
	jmp .L103900
.L103f2a:
	movzx edx, word ptr [r13 + rax + 202340]
	xorps xmm2, xmm2
	cvtsi2ss xmm2, edx
	movss xmm0, dword ptr [r13 + rax + 202292]
	addss xmm0, xmm6
	addss xmm2, xmm5
	mulss xmm2, xmm7
.L103f50:
	lea rbx, [rcx + r13]
	add rbx, 202256
	mov ecx, dword ptr [rip + overlay_long_3efb60]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, rcx
	mov ecx, dword ptr [rip + overlay_data_3efb64]
	xorps xmm4, xmm4
	cvtsi2ss xmm4, rcx
	mov rcx, qword ptr [rip + overlay_long_3efb68]
	lea rdi, [r13 + rax + 202352]
	divss xmm0, xmm3
	movss xmm1, dword ptr [r13 + rax + 202296]
	addss xmm1, xmm6
	divss xmm1, xmm4
	divss xmm2, xmm3
	movzx eax, word ptr [r13 + rax + 202342]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, eax
	addss xmm3, xmm5
	mulss xmm3, xmm7
	divss xmm3, xmm4
	mov eax, dword ptr [rbx]
	mov edx, eax
	shr edx, 16
	mov esi, eax
	shl esi, 16
	and eax, 65280
	or eax, esi
	movzx esi, dl
	or esi, eax
	or esi, 4278190080
	xor edx, edx
	call qword ptr [rcx + 16]
	movss xmm7, dword ptr [rip + int_16c700]
	movss xmm6, dword ptr [rip + int_16c6b0]
	movss xmm5, dword ptr [rip + int_16c684]
	mov byte ptr [rbx + 8], 1
	movq xmm0, qword ptr [rip + overlay_block_3efba0]
	psubd xmm0, xmmword ptr [rip + block_16b0f0]
	movq qword ptr [rip + overlay_block_3efba0], xmm0
	jmp .L103900
.L104018:
	add rsp, 488
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L10402a:
	mov ebx, 2
	movss xmm3, dword ptr [rip + int_16c6d0]
	mov r14, r15
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L104040:
	cmp byte ptr [r14 + 10], 0
	je .L104070
.L104047:
	mov eax, dword ptr [rip + overlay_int_3efb84]
	movsxd rcx, eax
	cmp rbx, rcx
	jge .L1037a9
	add r14, 56
	inc rbx
	test r12d, r12d
	jg .L104040
	jmp .L1037a9
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L104070:
	movzx eax, word ptr [r14 + 22]
	test ax, ax
	js .L104092
	mov rcx, qword ptr [rip + overlay_long_3efb50]
	imul rax, rax, 152
	cmp byte ptr [rcx + rax + 202262], 2
	je .L104047
.L104092:
	mov rdi, qword ptr [r14]
	cmp byte ptr [rdi], 1
	jne .L104047
	mov rsi, qword ptr [r14 + 56]
	cmp byte ptr [rsi], 1
	jne .L104047
	movss xmm0, dword ptr [rdi + 32]
	ucomiss xmm0, dword ptr [rsi + 32]
	jne .L104047
	jp .L104047
	movss xmm0, dword ptr [rdi + 8]
	mov eax, dword ptr [rip + overlay_long_3efb60]
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	subss xmm0, dword ptr [rsi + 8]
	mulss xmm1, xmm0
	movss xmm0, dword ptr [rdi + 12]
	mov eax, dword ptr [rip + overlay_data_3efb64]
	xorps xmm2, xmm2
	cvtsi2ss xmm2, rax
	subss xmm0, dword ptr [rsi + 12]
	mulss xmm2, xmm0
	mulss xmm2, xmm2
	mulss xmm1, xmm1
	addss xmm1, xmm2
	ucomiss xmm3, xmm1
	jbe .L104047
	add rdi, 64
	add rsi, 64
	call strcmp
	test eax, eax
	jne .L104121
	movzx eax, word ptr [r14 + 18]
	sub r12d, eax
	mov byte ptr [r14 + 10], 1
	inc dword ptr [rip + overlay_int_3efbb0]
.L104121:
	movss xmm3, dword ptr [rip + int_16c6d0]
	jmp .L104047
	.byte 0x66,0x90
	.size render_overlay_draw_list, . - render_overlay_draw_list
.endif

// Copies a queued atlas picture into its texture a limited number of rows per frame.
.ifndef FROM_C_upload_atlas_rows_in_chunks
	.section .text.upload_atlas_rows_in_chunks,"ax",@progbits
	.globl upload_atlas_rows_in_chunks
	.type upload_atlas_rows_in_chunks,@function
upload_atlas_rows_in_chunks:
	cmp byte ptr [rip + overlay_block_3efbbc], 2
	jne .L104374
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	movzx r14d, word ptr [rip + overlay_data_3efbde]
	lea eax, [r14 + 3]
	shr eax, 2
	mov esi, dword ptr [rip + overlay_data_3efbe8]
	mov dword ptr [rbp - 52], eax
	cmp esi, eax
	jae .L10433f
	cmp dword ptr [rip + overlay_int_3efb88], 0
	jle .L10433f
	movzx eax, word ptr [rip + overlay_block_3efbdc]
	mov qword ptr [rbp - 48], rax
	add eax, 3
	shr eax, 2
	mov qword ptr [rbp - 88], rax
	lea eax, [4*rax]
	mov qword ptr [rbp - 96], rax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1041a0:
	cmp word ptr [rbp - 48], 0
	je .L1042f6
	mov r13d, 938992
	mov rax, qword ptr [rbp - 48]
	mov r15d, eax
	xor ebx, ebx
	jmp .L1041e9
	.byte 0x0f,0x1f,0x40,0x00
.L1041c0:
	mov rsi, qword ptr [rip + overlay_long_3efb50]
	add rsi, r13
	lea rdi, [rbp - 80]
	call encode_bc_alpha_block
	add r13, 16
	add rbx, 4
	add r15d, -4
	cmp qword ptr [rbp - 96], rbx
	je .L1042f0
.L1041e9:
	cmp r15d, 4
	mov r12d, 4
	cmovb r12d, r15d
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov eax, dword ptr [rip + overlay_data_3efbe8]
	shl eax, 2
	cmp eax, r14d
	jae .L1041c0
	mov rcx, qword ptr [rip + overlay_long_3efb50]
	imul eax, dword ptr [rbp - 48]
	add eax, ebx
	lea rsi, [rcx + rax]
	add rsi, 347920
	lea rdi, [rbp - 80]
	mov rdx, r12
	call memcpy_import
	mov eax, dword ptr [rip + overlay_data_3efbe8]
	lea eax, [4*rax + 1]
	cmp eax, r14d
	jae .L1041c0
	mov rcx, qword ptr [rip + overlay_long_3efb50]
	imul eax, dword ptr [rbp - 48]
	add eax, ebx
	lea rsi, [rcx + rax]
	add rsi, 347920
	lea rdi, [rbp - 76]
	mov rdx, r12
	call memcpy_import
	mov eax, dword ptr [rip + overlay_data_3efbe8]
	lea eax, [4*rax + 2]
	cmp eax, r14d
	jae .L1041c0
	mov rcx, qword ptr [rip + overlay_long_3efb50]
	imul eax, dword ptr [rbp - 48]
	add eax, ebx
	lea rsi, [rcx + rax]
	add rsi, 347920
	lea rdi, [rbp - 72]
	mov rdx, r12
	call memcpy_import
	mov eax, dword ptr [rip + overlay_data_3efbe8]
	lea eax, [4*rax + 3]
	cmp eax, r14d
	jae .L1041c0
	mov rcx, qword ptr [rip + overlay_long_3efb50]
	imul eax, dword ptr [rbp - 48]
	add eax, ebx
	lea rsi, [rcx + rax]
	add rsi, 347920
	lea rdi, [rbp - 68]
	mov rdx, r12
	call memcpy_import
	jmp .L1041c0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1042f0:
	mov esi, dword ptr [rip + overlay_data_3efbe8]
.L1042f6:
	mov rdx, qword ptr [rip + overlay_long_3efb50]
	mov eax, 938992
	add rdx, rax
	lea rdi, [rip + overlay_data_3efbc0]
	call update_cached_picture_pixels
	test al, al
	je .L10435f
	mov esi, dword ptr [rip + overlay_data_3efbe8]
	inc esi
	mov dword ptr [rip + overlay_data_3efbe8], esi
	mov eax, dword ptr [rip + overlay_int_3efb88]
	sub eax, dword ptr [rbp - 88]
	mov dword ptr [rip + overlay_int_3efb88], eax
	cmp esi, dword ptr [rbp - 52]
	jae .L10433f
	test eax, eax
	jg .L1041a0
.L10433f:
	cmp esi, dword ptr [rbp - 52]
	jne .L104366
	lea rdi, [rip + overlay_data_3efbc0]
	call touch_cached_picture
	mov byte ptr [rip + overlay_block_3efbbc], 0
	inc dword ptr [rip + overlay_int_3efbb4]
	jmp .L104366
.L10435f:
	mov byte ptr [rip + overlay_block_3efbbc], 0
.L104366:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L104374:
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size upload_atlas_rows_in_chunks, . - upload_atlas_rows_in_chunks
.endif

// Copies the current atlas state block to the caller.
.ifndef FROM_C_get_atlas_upload_state
	.section .text.get_atlas_upload_state,"ax",@progbits
	.globl get_atlas_upload_state
	.type get_atlas_upload_state,@function
get_atlas_upload_state:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	movups xmm0, xmmword ptr [rip + overlay_data_3efbac]
	movups xmmword ptr [rdi + 12], xmm0
	movaps xmm0, xmmword ptr [rip + overlay_block_3efba0]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x66,0x90
	.size get_atlas_upload_state, . - get_atlas_upload_state
.endif

// Clears the renderer's atlas, cache and frame globals.
.ifndef FROM_C_reset_overlay_renderer
	.section .text.reset_overlay_renderer,"ax",@progbits
	.globl reset_overlay_renderer
	.type reset_overlay_renderer,@function
reset_overlay_renderer:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rip + overlay_long_3efb50]
	mov edx, 943088
	xor esi, esi
	call memset
	xorps xmm0, xmm0
	movups xmmword ptr [rip + overlay_block_3efbbc], xmm0
	movups xmmword ptr [rip + overlay_block_3efbcc], xmm0
	movups xmmword ptr [rip + overlay_block_3efbdc], xmm0
	mov dword ptr [rip + overlay_int_3efbec], 0
	mov dword ptr [rip + overlay_int_3efb78], 0
	mov dword ptr [rip + overlay_int_3efbf0], 0
	mov dword ptr [rip + overlay_int_3efb58], 0
	mov dword ptr [rip + overlay_int_3efbf4], 0
	mov dword ptr [rip + overlay_int_3efbf8], 0
	mov dword ptr [rip + overlay_int_3efb94], 0
	movaps xmmword ptr [rip + overlay_block_3efba0], xmm0
	movups xmmword ptr [rip + overlay_data_3efbac], xmm0
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_overlay_renderer, . - reset_overlay_renderer
.endif

// Computes screen position and scale of a draw item from the screen size.
.ifndef FROM_C_compute_item_transform
	.section .text.compute_item_transform,"ax",@progbits
	.globl compute_item_transform
	.type compute_item_transform,@function
compute_item_transform:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 96
	mov r14, rsi
	mov rbx, rdi
	movsd xmm0, qword ptr [rip + overlay_long_3efb60]
	xorpd xmm1, xmm1
	unpcklps xmm0, xmm1
	movapd xmm1, xmmword ptr [rip + overlay_block_16be70]
	orpd xmm0, xmm1
	subpd xmm0, xmm1
	cvtpd2ps xmm0, xmm0
	movapd xmm1, xmm0
	shufps xmm1, xmm0, 85
	movzx edi, byte ptr [rsi + 36]
	test edi, edi
	movaps xmmword ptr [rbp - 80], xmm0
	je .L104573
	movss xmm2, dword ptr [r14 + 32]
	mulss xmm2, xmm1
	movaps xmmword ptr [rbp - 64], xmm2
	movaps xmmword ptr [rbp - 48], xmm1
	call get_font_line_spacing
	movaps xmm1, xmmword ptr [rip + block_16b8d0]
	movaps xmm2, xmmword ptr [rip + overlay_block_16b470]
	movss xmm2, xmm0
	movaps xmm3, xmmword ptr [rbp - 64]
	shufps xmm3, xmm3, 0
	mulps xmm3, xmm2
	movaps xmmword ptr [rbp - 128], xmm3
	cvttps2dq xmm0, xmm3
	cvtdq2ps xmm2, xmm0
	cmpltps xmm2, xmm3
	unpcklps xmm2, xmm2
	movmskpd eax, xmm2
	mov ecx, eax
	shr cl
	movzx ecx, cl
	pshufd xmm2, xmm0, 85
	movd edx, xmm2
	lea r15d, [rdx + rcx]
	and eax, 1
	movd esi, xmm0
	add esi, eax
	mov eax, r15d
	not eax
	movd xmm0, eax
	sub eax, esi
	movd xmm2, eax
	punpckldq xmm0, xmm2
	cvtdq2ps xmm0, xmm0
	movlhps xmm1, xmm0
	movups xmmword ptr [rbx], xmm1
	lea r12d, [rdx + rcx]
	inc r12d
	movzx edi, byte ptr [r14 + 36]
	call get_font_line_height
	mulss xmm0, dword ptr [rbp - 64]
	cvttss2si eax, xmm0
	cvttps2dq xmm1, xmm0
	cvtdq2ps xmm1, xmm1
	xor ecx, ecx
	ucomiss xmm0, xmm1
	seta cl
	lea eax, [rax + 2*r15]
	add eax, 2
	add eax, ecx
	mov dword ptr [rbx + 16], eax
	mov dword ptr [rbx + 20], r12d
	movaps xmm0, xmmword ptr [rbp - 80]
	mulss xmm0, dword ptr [r14 + 8]
	movss dword ptr [rbx + 24], xmm0
	movaps xmm0, xmmword ptr [rbp - 48]
	mulss xmm0, dword ptr [r14 + 12]
	addss xmm0, dword ptr [rbp - 128]
	addss xmm0, dword ptr [rip + int_16c700]
	cvttps2dq xmm0, xmm0
	cvtdq2ps xmm0, xmm0
	movss dword ptr [rbx + 28], xmm0
	jmp .L10463f
.L104573:
	divss xmm0, xmm1
	movaps xmmword ptr [rbp - 48], xmm0
	lea rdi, [rbp - 108]
	xor esi, esi
	call get_builtin_glyph_metrics
	cmp byte ptr [r14 + 37], 0
	movss xmm0, dword ptr [r14 + 8]
	movaps xmmword ptr [rbp - 64], xmm0
	je .L1045be
	lea rdi, [r14 + 64]
	movss xmm0, dword ptr [r14 + 32]
	movaps xmm1, xmmword ptr [rbp - 48]
	call measure_builtin_text_width
	mulss xmm0, dword ptr [rip + int_16c744]
	movaps xmm1, xmmword ptr [rbp - 64]
	addss xmm1, xmm0
	movaps xmmword ptr [rbp - 64], xmm1
.L1045be:
	movss xmm0, dword ptr [r14 + 32]
	movaps xmm1, xmmword ptr [rbp - 48]
	call scale_pixel_size_to_font
	movss xmm1, dword ptr [r14 + 32]
	movss xmm2, dword ptr [rip + int_16c878]
	mulss xmm2, xmm1
	cvtsi2ss xmm3, dword ptr [rbp - 88]
	divss xmm2, xmm3
	unpcklps xmm0, xmm2
	mulps xmm0, xmmword ptr [rbp - 80]
	movlps qword ptr [rbx], xmm0
	mov eax, dword ptr [rbp - 96]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	xorps xmm0, xmmword ptr [rip + block_16c1e0]
	movss dword ptr [rbx + 8], xmm0
	mov dword ptr [rbx + 12], 0
	mov ecx, dword ptr [rbp - 100]
	mov dword ptr [rbx + 16], ecx
	mov dword ptr [rbx + 20], eax
	movss xmm0, dword ptr [r14 + 12]
	movss dword ptr [rbp - 48], xmm0
	movaps xmm0, xmm1
	call convert_text_size_to_height
	addss xmm0, dword ptr [rbp - 48]
	movaps xmm1, xmmword ptr [rbp - 64]
	unpcklps xmm1, xmm0
	mulps xmm1, xmmword ptr [rbp - 80]
	movlps qword ptr [rbx + 24], xmm1
.L10463f:
	mov rax, rbx
	add rsp, 96
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size compute_item_transform, . - compute_item_transform
.endif

// Makes a 64-bit hash of a text item's scaled position and font for caching.
.ifndef FROM_C_hash_text_layout_key
	.section .text.hash_text_layout_key,"ax",@progbits
	.globl hash_text_layout_key
	.type hash_text_layout_key,@function
hash_text_layout_key:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdi
	lea rsi, [rdi + 64]
	lea rdi, [rbp - 68]
	mov edx, 20
	call memcpy_import
	mov r14d, dword ptr [rbx + 40]
	mov edi, r14d
	call get_texture_change_count
	mov ecx, dword ptr [rip + overlay_long_3efb60]
	cvtsi2ss xmm0, rcx
	mulss xmm0, dword ptr [rbx + 16]
	ucomiss xmm0, dword ptr [rip + overlay_int_16c814]
	mov ecx, 100000
	mov edx, 100000
	jbe .L1046d6
	movss xmm1, dword ptr [rip + overlay_int_16c974]
	ucomiss xmm1, xmm0
	jbe .L1046d6
	xorps xmm1, xmm1
	xor edx, edx
	ucomiss xmm1, xmm0
	seta dl
	mulss xmm0, dword ptr [rip + int_16c5f8]
	lea rsi, [rip + data_16d108]
	addss xmm0, dword ptr [rsi + 4*rdx]
	cvttss2si rdx, xmm0
.L1046d6:
	mov esi, dword ptr [rip + overlay_data_3efb64]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rsi
	mulss xmm0, dword ptr [rbx + 20]
	movsxd rbx, r14d
	ucomiss xmm0, dword ptr [rip + overlay_int_16c814]
	jbe .L104726
	movss xmm1, dword ptr [rip + overlay_int_16c974]
	ucomiss xmm1, xmm0
	jbe .L104726
	xorps xmm1, xmm1
	xor ecx, ecx
	ucomiss xmm1, xmm0
	seta cl
	mulss xmm0, dword ptr [rip + int_16c5f8]
	lea rsi, [rip + data_16d108]
	addss xmm0, dword ptr [rsi + 4*rcx]
	cvttss2si rcx, xmm0
.L104726:
	xor rbx, 7799
	movabs rsi, -7046029254386353131
	imul rbx, rsi
	mov eax, eax
	xor rax, rbx
	shr rbx, 29
	xor rbx, rax
	imul rbx, rsi
	xor rdx, rbx
	shr rbx, 29
	xor rbx, rdx
	imul rbx, rsi
	xor rcx, rbx
	shr rbx, 29
	xor rbx, rcx
	imul rbx, rsi
	mov r15, rsi
	mov r14, rbx
	shr r14, 29
	movss xmm0, dword ptr [rbp - 52]
	movss dword ptr [rbp - 44], xmm0
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	mov r12d, dword ptr [rbp - 48]
	xor r12, rbx
	xor r12, r14
	imul r12, r15
	mov r13, r12
	shr r13, 29
	movss xmm0, dword ptr [rbp - 68]
	movss dword ptr [rbp - 44], xmm0
	lea r14, [rbp - 48]
	lea r15, [rbp - 44]
	mov edx, 4
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	mov ebx, dword ptr [rbp - 48]
	xor rbx, r12
	xor rbx, r13
	movabs rax, -7046029254386353131
	imul rbx, rax
	mov r12, rbx
	shr r12, 29
	movss xmm0, dword ptr [rbp - 64]
	movss dword ptr [rbp - 44], xmm0
	mov edx, 4
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	mov r13d, dword ptr [rbp - 48]
	xor r13, rbx
	xor r13, r12
	movabs rax, -7046029254386353131
	imul r13, rax
	mov rbx, r13
	shr rbx, 29
	movss xmm0, dword ptr [rbp - 60]
	movss dword ptr [rbp - 44], xmm0
	mov edx, 4
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	mov r12d, dword ptr [rbp - 48]
	xor r12, r13
	xor r12, rbx
	movabs r15, -7046029254386353131
	imul r12, r15
	mov rbx, r12
	shr rbx, 29
	movss xmm0, dword ptr [rbp - 56]
	movss dword ptr [rbp - 44], xmm0
	mov edx, 4
	mov rdi, r14
	lea rsi, [rbp - 44]
	call memcpy_import
	mov ecx, dword ptr [rbp - 48]
	xor rcx, r12
	xor rcx, rbx
	imul rcx, r15
	mov rax, rcx
	shr rax, 29
	xor rax, rcx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size hash_text_layout_key, . - hash_text_layout_key
.endif

// Multiplies an item's color by the cached color of a picture.
.ifndef FROM_C_tint_color_for_picture
	.section .text.tint_color_for_picture,"ax",@progbits
	.globl tint_color_for_picture
	.type tint_color_for_picture,@function
tint_color_for_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov rbx, rdi
	mov rdi, rsi
	call find_color_cache_slot
	mov r14, rax
	mov eax, dword ptr [rax + 16]
	cmp eax, 16777216
	jne .L10494e
	cmp dword ptr [rip + overlay_int_3efb90], 0
	jle .L10494e
	mov rax, qword ptr [rip + overlay_long_3efb68]
	mov rsi, qword ptr [rip + overlay_long_3efb60]
	lea rdx, [rbp - 96]
	mov rdi, rbx
	call qword ptr [rax + 24]
	test al, al
	je .L10494a
	dec dword ptr [rip + overlay_int_3efb90]
	mov esi, 807920
	add rsi, qword ptr [rip + overlay_long_3efb50]
	lea rdi, [rbp - 96]
	lea rcx, [rbp - 36]
	lea r8, [rbp - 32]
	lea r9, [rbp - 28]
	mov edx, 131072
	call sample_cached_picture_color
	mov ecx, eax
	mov eax, 33554432
	test cl, cl
	je .L104a60
	mov eax, dword ptr [rbp - 28]
	mov rcx, qword ptr [rip + overlay_long_3efb50]
	mov r8d, dword ptr [rip + overlay_int_3efbf4]
	test r8d, r8d
	je .L1049ba
	jg .L1049d5
	jmp .L104a4c
.L10494a:
	mov eax, dword ptr [r14 + 16]
.L10494e:
	cmp eax, 16777215
	ja .L1049af
.L104955:
	movzx ecx, byte ptr [rbx + 28]
	movzx edx, byte ptr [rbx + 29]
	movzx esi, byte ptr [rbx + 30]
	movzx edi, al
	imul edi, esi
	add edi, 127
	movzx esi, di
	imul esi, esi, 32897
	shr esi, 23
	movzx edi, ah
	imul edi, edx
	add edi, 127
	movzx edx, di
	imul edx, edx, 32897
	shr edx, 15
	and edx, 130816
	or edx, esi
	shr eax, 16
	imul eax, ecx
	add eax, 127
	movzx eax, ax
	imul eax, eax, 32897
	shr eax, 7
	and eax, 33488896
	or eax, edx
.L1049af:
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L1049ba:
	mov qword ptr [rcx + 339472], 16777215
	mov dword ptr [rip + overlay_int_3efbf4], 2
	mov r8d, 2
.L1049d5:
	mov esi, r8d
	movzx edi, al
	movzx edx, ah
	mov r15d, edx
	mov edx, eax
	shr edx, 16
	movzx r10d, dl
	xor r9d, r9d
	jmp .L1049f8
	nop
.L1049f0:
	inc r9
	cmp rsi, r9
	je .L104a46
.L1049f8:
	mov edx, dword ptr [rcx + 4*r9 + 339472]
	mov r11d, edx
	shr r11d, 16
	movzx r11d, r11b
	sub r11d, r10d
	add r11d, 4
	cmp r11d, 8
	ja .L1049f0
	movzx r11d, dl
	sub r11d, edi
	add r11d, 4
	cmp r11d, 8
	ja .L1049f0
	movzx edx, dh
	mov r11d, r15d
	sub edx, r15d
	add edx, 4
	cmp edx, 9
	jae .L1049f0
	mov eax, r9d
	mov eax, dword ptr [rcx + 4*rax + 339472]
	jmp .L104a60
.L104a46:
	cmp r8d, 63
	ja .L104a60
.L104a4c:
	lea edx, [r8 + 1]
	mov dword ptr [rip + overlay_int_3efbf4], edx
	movsxd rdx, r8d
	mov dword ptr [rcx + 4*rdx + 339472], eax
.L104a60:
	mov dword ptr [r14 + 16], eax
	cmp eax, 16777215
	ja .L1049af
	jmp .L104955
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size tint_color_for_picture, . - tint_color_for_picture
.endif

// Finds or claims the cache slot for a picture key, reusing old ones.
.ifndef FROM_C_find_color_cache_slot
	.section .text.find_color_cache_slot,"ax",@progbits
	.globl find_color_cache_slot
	.type find_color_cache_slot,@function
find_color_cache_slot:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rip + overlay_long_3efb50]
	mov esi, edi
	and esi, 4095
	lea r9, [rsi + 2*rsi]
	lea rax, [rcx + 8*r9]
	add rax, 241168
	mov edx, dword ptr [rip + overlay_int_3efb58]
	mov r8, qword ptr [rcx + 8*r9 + 241168]
	cmp r8, rdi
	je .L104cc5
	mov r9d, dword ptr [rcx + 8*r9 + 241180]
	test r9d, r9d
	je .L104cc0
	inc r9d
	cmp r9d, edx
	jb .L104cc0
	lea rsi, [rdi + 1]
	and esi, 4095
	lea r9, [rsi + 2*rsi]
	lea rax, [rcx + 8*r9]
	add rax, 241168
	mov r8, qword ptr [rcx + 8*r9 + 241168]
	cmp r8, rdi
	je .L104cc5
	mov r9d, dword ptr [rcx + 8*r9 + 241180]
	test r9d, r9d
	je .L104cc0
	inc r9d
	cmp r9d, edx
	jb .L104cc0
	lea esi, [rdi + 2]
	and esi, 4095
	lea r9, [rsi + 2*rsi]
	lea rax, [rcx + 8*r9]
	add rax, 241168
	mov r8, qword ptr [rcx + 8*r9 + 241168]
	cmp r8, rdi
	je .L104cc5
	mov r9d, dword ptr [rcx + 8*r9 + 241180]
	test r9d, r9d
	je .L104cc0
	inc r9d
	cmp r9d, edx
	jb .L104cc0
	lea esi, [rdi + 3]
	and esi, 4095
	lea r9, [rsi + 2*rsi]
	lea rax, [rcx + 8*r9]
	add rax, 241168
	mov r8, qword ptr [rcx + 8*r9 + 241168]
	cmp r8, rdi
	je .L104cc5
	mov r9d, dword ptr [rcx + 8*r9 + 241180]
	test r9d, r9d
	je .L104cc0
	inc r9d
	cmp r9d, edx
	jb .L104cc0
	lea esi, [rdi + 4]
	and esi, 4095
	lea r9, [rsi + 2*rsi]
	lea rax, [rcx + 8*r9]
	add rax, 241168
	mov r8, qword ptr [rcx + 8*r9 + 241168]
	cmp r8, rdi
	je .L104cc5
	mov r9d, dword ptr [rcx + 8*r9 + 241180]
	test r9d, r9d
	je .L104cc0
	inc r9d
	cmp r9d, edx
	jb .L104cc0
	lea esi, [rdi + 5]
	and esi, 4095
	lea r9, [rsi + 2*rsi]
	lea rax, [rcx + 8*r9]
	add rax, 241168
	mov r8, qword ptr [rcx + 8*r9 + 241168]
	cmp r8, rdi
	je .L104cc5
	mov r9d, dword ptr [rcx + 8*r9 + 241180]
	test r9d, r9d
	je .L104cc0
	inc r9d
	cmp r9d, edx
	jb .L104cc0
	lea esi, [rdi + 6]
	and esi, 4095
	lea r9, [rsi + 2*rsi]
	lea rax, [rcx + 8*r9]
	add rax, 241168
	mov r8, qword ptr [rcx + 8*r9 + 241168]
	cmp r8, rdi
	je .L104cc5
	mov r9d, dword ptr [rcx + 8*r9 + 241180]
	test r9d, r9d
	je .L104cc0
	inc r9d
	cmp r9d, edx
	jb .L104cc0
	lea esi, [rdi + 7]
	and esi, 4095
	lea r9, [rsi + 2*rsi]
	lea rax, [rcx + 8*r9]
	add rax, 241168
	mov r8, qword ptr [rcx + 8*r9 + 241168]
	cmp r8, rdi
	je .L104cc5
	mov r9d, dword ptr [rcx + 8*r9 + 241180]
	test r9d, r9d
	je .L104cc0
	inc r9d
	cmp r9d, edx
	jb .L104cc0
	lea esi, [rdi + 8]
	and esi, 4095
	lea r8, [rsi + 2*rsi]
	lea rax, [rcx + 8*r8]
	add rax, 241168
	mov r8, qword ptr [rcx + 8*r8 + 241168]
.L104cc0:
	cmp r8, rdi
	jne .L104cd9
.L104cc5:
	lea r8, [rsi + 2*rsi]
	mov r8d, dword ptr [rcx + 8*r8 + 241180]
	inc r8d
	cmp r8d, edx
	jae .L104ce9
.L104cd9:
	mov qword ptr [rax], rdi
	mov dword ptr [rax + 8], edx
	mov dword ptr [rax + 12], edx
	mov dword ptr [rax + 16], 16777216
.L104ce9:
	lea rsi, [rsi + 2*rsi]
	mov dword ptr [rcx + 8*rsi + 241180], edx
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size find_color_cache_slot, . - find_color_cache_slot
.endif

// Counts the glyphs of a text that would produce visible quads.
.ifndef FROM_C_count_visible_glyphs
	.section .text.count_visible_glyphs,"ax",@progbits
	.globl count_visible_glyphs
	.type count_visible_glyphs,@function
count_visible_glyphs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 96], rsi
	movzx eax, byte ptr [rdi + 36]
	mov dword ptr [rbp - 88], eax
	mov ecx, dword ptr [rip + overlay_data_3efb64]
	cvtsi2ss xmm0, rcx
	mulss xmm0, dword ptr [rdi + 32]
	movss dword ptr [rbp - 84], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 80], xmm0
	movups xmmword ptr [rbp - 64], xmm0
	mov dword ptr [rbp - 48], 0
	test edx, edx
	jle .L104ded
	mov rbx, rsi
	lea r15, [rbp - 68]
	movsxd rcx, edx
	add rbx, rcx
	xor r14d, r14d
	lea r12, [rbp - 96]
	lea r13, [rbp - 124]
	jmp .L104d9b
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L104d70:
	movss dword ptr [rbp - 72], xmm0
	mov eax, dword ptr [rbp - 88]
	xor ecx, ecx
	cmp dword ptr [rbp - 56], 0
	setg cl
	xor edx, edx
	cmp dword ptr [rbp - 80], 0
	setne dl
	test eax, eax
	cmove ecx, edx
	movzx ecx, cl
	add r14d, ecx
	cmp qword ptr [rbp - 96], rbx
	jae .L104df0
.L104d9b:
	mov rdi, r12
	test eax, eax
	je .L104dd0
	call next_builtin_glyph_index
	mov dword ptr [rbp - 76], eax
	test eax, eax
	je .L104df0
	mov edi, dword ptr [rbp - 88]
	movss xmm0, dword ptr [rbp - 84]
	mov esi, eax
	mov rdx, r15
	call get_font_glyph_metrics
	movss xmm0, dword ptr [rbp - 68]
	jmp .L104d70
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L104dd0:
	call next_utf8_codepoint
	mov dword ptr [rbp - 80], eax
	test eax, eax
	js .L104df0
	mov rdi, r13
	mov esi, eax
	call get_builtin_glyph_metrics
	movss xmm0, dword ptr [rbp - 124]
	jmp .L104d70
.L104ded:
	xor r14d, r14d
.L104df0:
	mov eax, r14d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size count_visible_glyphs, . - count_visible_glyphs
.endif

// Walks a string and draws each glyph from the font atlas with wrapping offsets.
.ifndef FROM_C_draw_text_glyphs
	.section .text.draw_text_glyphs,"ax",@progbits
	.globl draw_text_glyphs
	.type draw_text_glyphs,@function
draw_text_glyphs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov dword ptr [rbp - 132], r8d
	movss dword ptr [rbp - 128], xmm3
	movss dword ptr [rbp - 56], xmm2
	movss dword ptr [rbp - 124], xmm1
	movss dword ptr [rbp - 120], xmm0
	mov qword ptr [rbp - 112], rdx
	mov eax, dword ptr [rip + overlay_data_3efb64]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rax
	movzx eax, byte ptr [rdi + 36]
	mov dword ptr [rbp - 104], eax
	mov qword ptr [rbp - 144], rdi
	mulss xmm0, dword ptr [rdi + 32]
	mov qword ptr [rbp - 152], rsi
	movss dword ptr [rbp - 100], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 96], xmm0
	movups xmmword ptr [rbp - 80], xmm0
	mov dword ptr [rbp - 64], 0
	mov al, 1
	test ecx, ecx
	jle .L105119
	mov r13d, r9d
	mov rbx, rdx
	movsxd rax, ecx
	add rbx, rax
	xorps xmm0, xmm0
	movss dword ptr [rbp - 44], xmm0
	lea r15, [rbp - 112]
	lea r12, [rbp - 248]
	mov dword ptr [rbp - 116], r9d
	mov qword ptr [rbp - 160], rbx
	jmp .L104f23
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L104ec0:
	movss xmm4, dword ptr [rbp - 128]
	mulss xmm1, xmm4
	xorps xmm2, xmm2
	cvtsi2ss xmm2, r14d
	addss xmm1, dword ptr [rbp - 124]
	cvtsi2ss xmm3, r13d
	mulss xmm2, dword ptr [rbp - 56]
	mulss xmm3, xmm4
	mov rax, qword ptr [rbp + 16]
	movzx ecx, word ptr [rax + 28]
	movzx r8d, word ptr [rax + 30]
	mov r13d, r15d
	mov edx, r15d
	call draw_clipped_glyph_quad
	dec dword ptr [rip + overlay_int_3efb8c]
	movss xmm0, dword ptr [rbp - 88]
	lea r15, [rbp - 112]
.L104f0b:
	movss xmm1, dword ptr [rbp - 44]
	addss xmm1, xmm0
	movss dword ptr [rbp - 44], xmm1
	cmp qword ptr [rbp - 112], rbx
	jae .L105113
.L104f23:
	cmp dword ptr [rbp - 104], 0
	je .L104f60
	mov rdi, r15
	call next_builtin_glyph_index
	mov dword ptr [rbp - 92], eax
	test eax, eax
	je .L105113
	mov edi, dword ptr [rbp - 104]
	movss xmm0, dword ptr [rbp - 100]
	mov esi, eax
	lea rdx, [rbp - 84]
	call get_font_glyph_metrics
	movss xmm0, dword ptr [rbp - 84]
	jmp .L104f85
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L104f60:
	mov rdi, r15
	call next_utf8_codepoint
	mov dword ptr [rbp - 96], eax
	test eax, eax
	js .L105113
	mov rdi, r12
	mov esi, eax
	call get_builtin_glyph_metrics
	movss xmm0, dword ptr [rbp - 248]
.L104f85:
	movss dword ptr [rbp - 88], xmm0
	mov esi, dword ptr [rbp - 96]
	mov r14d, dword ptr [rbp - 72]
	xor eax, eax
	test r14d, r14d
	setg al
	xor ecx, ecx
	test esi, esi
	setne cl
	cmp dword ptr [rbp - 104], 0
	cmove eax, ecx
	cmp al, 1
	jne .L104f0b
	mov rax, qword ptr [rbp - 144]
	movzx edi, byte ptr [rax + 36]
	test edi, edi
	je .L10501f
	mov r15d, r13d
	mov r13d, dword ptr [rbp - 68]
	mov esi, dword ptr [rbp - 92]
	movss xmm0, dword ptr [rbp - 100]
	lea rdx, [rbp - 84]
	mov rbx, r12
	mov rcx, r12
	call draw_font_glyph
	test al, al
	je .L105117
	mov rsi, qword ptr [rip + overlay_long_3efb50]
	mov eax, 807920
	add rsi, rax
	mov rdi, rbx
	mov edx, 131072
	lea rcx, [rbp - 52]
	lea r8, [rbp - 48]
	lea r9, [rbp - 188]
	call sample_cached_picture_color
	test al, al
	je .L105117
	mov edi, dword ptr [rbp - 52]
	mov esi, dword ptr [rbp - 48]
	jmp .L10509a
.L10501f:
	lea rdi, [rbp - 188]
	call get_builtin_glyph_metrics
	mov r14d, dword ptr [rbp - 184]
	mov r13d, dword ptr [rbp - 180]
	mov dword ptr [rbp - 52], r14d
	mov dword ptr [rbp - 48], r13d
	mov eax, r13d
	imul eax, r14d
	mov esi, r13d
	mov edi, r14d
	test eax, eax
	jle .L105096
	xor ebx, ebx
	mov edi, r14d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L105060:
	mov ecx, dword ptr [rbp - 96]
	mov eax, ebx
	cdq
	idiv edi
	mov edi, ecx
	mov esi, edx
	mov edx, eax
	call get_builtin_font_pixel
	mov rcx, qword ptr [rip + overlay_long_3efb50]
	mov byte ptr [rcx + rbx + 807920], al
	inc rbx
	mov edi, dword ptr [rbp - 52]
	mov esi, dword ptr [rbp - 48]
	mov eax, esi
	imul eax, edi
	cdqe
	cmp rbx, rax
	jl .L105060
.L105096:
	mov r15d, dword ptr [rbp - 116]
.L10509a:
	mov rax, qword ptr [rbp - 144]
	cmp byte ptr [rax + 36], 0
	je .L1050c0
	xorps xmm0, xmm0
	cvtsi2ss xmm0, dword ptr [rbp - 80]
	jmp .L1050cc
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1050c0:
	mov rax, qword ptr [rbp - 152]
	movss xmm0, dword ptr [rax + 8]
.L1050cc:
	addss xmm0, dword ptr [rbp - 44]
	mulss xmm0, dword ptr [rbp - 56]
	addss xmm0, dword ptr [rbp - 120]
	movaps xmm2, xmm0
	addss xmm2, dword ptr [rip + int_16c700]
	xorps xmm1, xmm1
	mov rbx, qword ptr [rbp - 160]
	je .L1050fa
	xorps xmm1, xmm1
	cvtsi2ss xmm1, dword ptr [rbp - 76]
.L1050fa:
	cmp byte ptr [rbp - 132], 0
	je .L104ec0
	cvttps2dq xmm0, xmm2
	cvtdq2ps xmm0, xmm0
	jmp .L104ec0
.L105113:
	mov al, 1
	jmp .L105119
.L105117:
	xor eax, eax
.L105119:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size draw_text_glyphs, . - draw_text_glyphs
.endif

// Records a new atlas picture and uploads it at once or later.
.ifndef FROM_C_queue_atlas_upload
	.section .text.queue_atlas_upload,"ax",@progbits
	.globl queue_atlas_upload
	.type queue_atlas_upload,@function
queue_atlas_upload:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov rbx, rdi
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmmword ptr [rbp - 48], xmm0
	movups xmmword ptr [rbp - 32], xmm1
	mov rax, qword ptr [rdi + 32]
	mov qword ptr [rbp - 16], rax
	mov eax, dword ptr [rip + overlay_int_3efb58]
	mov byte ptr [rip + overlay_block_3efbbc], 0
	movups xmm0, xmmword ptr [rbp - 51]
	movups xmmword ptr [rip + overlay_data_3efbbd], xmm0
	movups xmm0, xmmword ptr [rbp - 35]
	movups xmmword ptr [rip + overlay_data_3efbcd], xmm0
	movups xmm0, xmmword ptr [rbp - 24]
	movups xmmword ptr [rip + overlay_data_3efbd8], xmm0
	mov dword ptr [rip + overlay_data_3efbe8], 0
	mov dword ptr [rip + overlay_int_3efbec], eax
	call reserve_cached_picture
	test al, al
	je .L1051bd
	movzx eax, word ptr [rbx + 28]
	movzx ecx, word ptr [rbx + 30]
	imul ecx, eax
	add dword ptr [rip + overlay_int_3efb98], ecx
	mov byte ptr [rip + overlay_block_3efbbc], 2
	add rsp, 56
	pop rbx
	pop rbp
	jmp upload_atlas_rows_in_chunks
.L1051bd:
	mov eax, dword ptr [rip + overlay_int_3efb58]
	add eax, 6
	mov dword ptr [rip + overlay_int_3efbf0], eax
	movzx eax, word ptr [rbx + 28]
	movzx ecx, word ptr [rbx + 30]
	imul ecx, eax
	mov dword ptr [rip + overlay_int_3efbf8], ecx
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size queue_atlas_upload, . - queue_atlas_upload
.endif

// Clips one glyph rectangle against the clip area and emits its pieces.
.ifndef FROM_C_draw_clipped_glyph_quad
	.section .text.draw_clipped_glyph_quad,"ax",@progbits
	.globl draw_clipped_glyph_quad
	.type draw_clipped_glyph_quad,@function
draw_clipped_glyph_quad:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov qword ptr [rbp - 80], rsi
	movaps xmm4, xmm0
	addss xmm4, xmm2
	cvtsi2ss xmm5, ecx
	movaps xmm6, xmm0
	unpcklps xmm6, xmm4
	addps xmm6, xmmword ptr [rip + block_16bdd0]
	mov qword ptr [rbp - 56], rdi
	movlhps xmm5, xmm6
	shufps xmm5, xmm6, 226
	xorps xmm7, xmm7
	movaps xmm4, xmm6
	movss xmm4, xmm7
	cmpltps xmm4, xmm5
	movss xmm5, xmm7
	andps xmm6, xmm4
	andnps xmm4, xmm5
	orps xmm4, xmm6
	cvttps2dq xmm5, xmm4
	cvtdq2ps xmm6, xmm5
	cmpltps xmm6, xmm4
	movss xmm4, dword ptr [rip + int_16c744]
	movaps xmm8, xmm1
	addss xmm8, xmm4
	maxss xmm8, xmm7
	cvttps2dq xmm7, xmm8
	cvtdq2ps xmm7, xmm7
	xor ebx, ebx
	ucomiss xmm8, xmm7
	mov rax, qword ptr [rip + overlay_long_3efb50]
	cvttss2si esi, xmm8
	seta bl
	psubd xmm5, xmm6
	add ebx, esi
	movaps xmm6, xmm1
	addss xmm6, xmm3
	addss xmm6, xmm4
	xorps xmm7, xmm7
	cvtsi2ss xmm7, r8d
	minss xmm6, xmm7
	cvttss2si esi, xmm6
	cvttps2dq xmm7, xmm6
	cvtdq2ps xmm7, xmm7
	xor r14d, r14d
	ucomiss xmm6, xmm7
	seta r14b
	add r14d, esi
	movd esi, xmm5
	pshufd xmm5, xmm5, 85
	movd edi, xmm5
	movsxd r8, edi
	mov qword ptr [rbp - 88], r8
	mov dword ptr [rbp - 44], esi
	mov dword ptr [rbp - 68], edi
	cmp esi, edi
	jge .L1053a2
	mov rdi, qword ptr [rbp - 56]
	lea esi, [rdi - 1]
	xorps xmm5, xmm5
	cvtsi2ss xmm5, esi
	xorps xmm6, xmm6
	cvtsi2ss xmm6, edi
	lea r8d, [rdi - 2]
	movsxd r9, dword ptr [rbp - 44]
	movss xmm7, dword ptr [rip + int_16c700]
	movss xmm8, dword ptr [rip + int_16c54c]
	jmp .L10531d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L105310:
	inc r9
	cmp r9, qword ptr [rbp - 88]
	jge .L1053a2
.L10531d:
	xorps xmm9, xmm9
	cvtsi2ss xmm9, r9d
	addss xmm9, xmm7
	subss xmm9, xmm0
	divss xmm9, xmm2
	mulss xmm9, xmm6
	addss xmm9, xmm4
	movaps xmm10, xmm5
	minss xmm10, xmm9
	xorps xmm9, xmm9
	maxss xmm9, xmm10
	cvttss2si r11d, xmm9
	mov dword ptr [rax + 8*r9 + 339728], r11d
	cvttps2dq xmm10, xmm9
	cvtdq2ps xmm10, xmm10
	subss xmm9, xmm10
	mulss xmm9, xmm8
	cvttss2si r15d, xmm9
	mov dword ptr [rax + 8*r9 + 339732], r15d
	cmp dword ptr [rbp - 56], 2
	jl .L105310
	cmp esi, r11d
	jne .L105310
	mov dword ptr [rax + 8*r9 + 339728], r8d
	mov dword ptr [rax + 8*r9 + 339732], 256
	jmp .L105310
.L1053a2:
	cmp ebx, r14d
	jge .L1055a2
	mov r11d, edx
	shr r11d, 7
	lea rsi, [rax + 807920]
	mov qword ptr [rbp - 112], rsi
	add r11d, edx
	mov rsi, qword ptr [rbp - 80]
	lea edx, [rsi - 1]
	mov dword ptr [rbp - 64], edx
	cvtsi2ss xmm0, edx
	movsxd rdx, dword ptr [rbp - 44]
	mov qword ptr [rbp - 104], rdx
	cvtsi2ss xmm2, esi
	xor edx, edx
	cmp esi, 2
	cmovge edx, dword ptr [rbp - 56]
	lea esi, [rsi - 2]
	mov dword ptr [rbp - 60], esi
	movsxd rdx, edx
	mov qword ptr [rbp - 96], rdx
	movsxd rdi, ebx
	movsxd rsi, ecx
	movsxd rcx, r14d
	mov qword ptr [rbp - 120], rcx
	mov rdx, qword ptr [rip + overlay_long_3efb50]
	mov qword ptr [rbp - 128], rsi
	imul rsi, rdi
	lea r14, [rsi + rdx]
	add r14, 347920
	movss xmm5, dword ptr [rip + int_16c700]
	movss xmm6, dword ptr [rip + int_16c54c]
	jmp .L105448
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L105430:
	mov rdi, qword ptr [rbp - 136]
	inc rdi
	add r14, qword ptr [rbp - 128]
	cmp rdi, qword ptr [rbp - 120]
	jge .L1055a2
.L105448:
	mov qword ptr [rbp - 136], rdi
	xorps xmm7, xmm7
	cvtsi2ss xmm7, edi
	cmp dword ptr [rbp - 80], 2
	addss xmm7, xmm5
	subss xmm7, xmm1
	divss xmm7, xmm3
	mulss xmm7, xmm2
	addss xmm7, xmm4
	movaps xmm8, xmm0
	minss xmm8, xmm7
	xorps xmm7, xmm7
	maxss xmm7, xmm8
	cvttss2si edx, xmm7
	setge sil
	cvttps2dq xmm8, xmm7
	cvtdq2ps xmm8, xmm8
	subss xmm7, xmm8
	mulss xmm7, xmm6
	cvttss2si r12d, xmm7
	cmp dword ptr [rbp - 64], edx
	sete r8b
	test sil, r8b
	cmovne edx, dword ptr [rbp - 60]
	mov ecx, 256
	cmovne r12d, ecx
	mov ecx, dword ptr [rbp - 68]
	cmp dword ptr [rbp - 44], ecx
	jge .L105430
	imul edx, dword ptr [rbp - 56]
	movsxd r8, edx
	add r8, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 96]
	lea rsi, [r8 + rcx]
	mov r9d, 256
	sub r9d, r12d
	mov rdx, qword ptr [rbp - 104]
	jmp .L1054fd
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1054f0:
	inc rdx
	cmp rdx, qword ptr [rbp - 88]
	jge .L105430
.L1054fd:
	xor r15d, r15d
	cmp dword ptr [rbp - 56], 2
	setge r15b
	movsxd rbx, dword ptr [rax + 8*rdx + 339728]
	mov ecx, dword ptr [rax + 8*rdx + 339732]
	add r15, rbx
	movzx r13d, byte ptr [r8 + rbx]
	mov r10d, 256
	sub r10d, ecx
	imul r13d, r10d
	movzx edi, byte ptr [r8 + r15]
	imul edi, ecx
	add edi, r13d
	movzx ebx, byte ptr [rsi + rbx]
	imul ebx, r10d
	movzx r15d, byte ptr [rsi + r15]
	imul r15d, ecx
	add r15d, ebx
	imul edi, r9d
	imul r15d, r12d
	add r15d, edi
	sar r15d, 16
	imul r15d, r11d
	cmp r15d, 256
	jb .L1054f0
	sar r15d, 8
	movzx ecx, byte ptr [r14 + rdx]
	lea edi, [r15 + rcx]
	imul r15d, ecx
	movsxd rcx, r15d
	imul r10, rcx, 2139062143
	shr r10, 32
	sub r10d, ecx
	mov ecx, r10d
	shr ecx, 31
	shr r10d, 7
	add r10d, ecx
	add r10d, edi
	mov byte ptr [r14 + rdx], r10b
	jmp .L1054f0
.L1055a2:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size draw_clipped_glyph_quad, . - draw_clipped_glyph_quad
.endif

// Lays out and draws one queued text item according to its type.
.ifndef FROM_C_draw_text_item
	.section .text.draw_text_item,"ax",@progbits
	.globl draw_text_item
	.type draw_text_item,@function
draw_text_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r15, rcx
	mov ebx, edx
	movss dword ptr [rbp - 56], xmm1
	movss dword ptr [rbp - 44], xmm0
	mov r12, rdi
	movzx eax, byte ptr [rdi + 8]
	cmp eax, 2
	je .L105605
	cmp eax, 3
	jne .L105682
	test sil, sil
	je .L1057cc
	movzx eax, word ptr [r15 + 28]
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	xorps xmm0, xmm0
	jmp .L1057eb
.L105605:
	mov rsi, qword ptr [r12]
	lea r14, [rbp - 160]
	mov rdi, r14
	call compute_item_transform
	mov r12, qword ptr [r12]
	lea r13, [r12 + 64]
	mov rdi, r13
	call strlen
	movss xmm0, dword ptr [rbp - 136]
	subss xmm0, dword ptr [rbp - 44]
	addss xmm0, xmm0
	movss xmm1, dword ptr [rbp - 132]
	subss xmm1, dword ptr [rbp - 56]
	addss xmm1, xmm1
	movss xmm2, dword ptr [rbp - 160]
	movss xmm3, dword ptr [rbp - 156]
	addss xmm2, xmm2
	addss xmm3, xmm3
	mov qword ptr [rsp], r15
	mov rdi, r12
	mov rsi, r14
	mov rdx, r13
	mov ecx, eax
	xor r8d, r8d
	mov r9d, ebx
	call draw_text_glyphs
	jmp .L1059fa
.L105682:
	mov al, 1
	cmp word ptr [r12 + 16], 0
	je .L1059fa
	xor r14d, r14d
	lea r13, [rbp - 160]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1056a0:
	mov rax, qword ptr [rip + overlay_long_3efb70]
	movzx ecx, word ptr [r12 + 14]
	mov edx, dword ptr [rip + overlay_long_3efb60]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rdx
	add rcx, r14
	mov rdi, qword ptr [rax + 8*rcx]
	movss xmm1, dword ptr [rdi + 8]
	mulss xmm1, xmm0
	movss dword ptr [rbp - 64], xmm1
	mov eax, dword ptr [rip + overlay_data_3efb64]
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	movss xmm2, dword ptr [rdi + 12]
	mulss xmm2, xmm1
	movss dword ptr [rbp - 72], xmm2
	mulss xmm0, dword ptr [rdi + 16]
	movss dword ptr [rbp - 88], xmm0
	mulss xmm1, dword ptr [rdi + 20]
	movss dword ptr [rbp - 80], xmm1
	mov rax, qword ptr [rip + overlay_long_3efb68]
	mov rsi, qword ptr [rip + overlay_long_3efb60]
	mov rdx, r13
	call qword ptr [rax + 24]
	test al, al
	je .L1059f8
	mov rsi, qword ptr [rip + overlay_long_3efb50]
	mov eax, 807920
	add rsi, rax
	mov rdi, r13
	mov edx, 131072
	lea rcx, [rbp - 96]
	lea r8, [rbp - 92]
	lea r9, [rbp - 100]
	call sample_cached_picture_color
	test al, al
	je .L1059f8
	mov edi, dword ptr [rbp - 96]
	mov esi, dword ptr [rbp - 92]
	movss xmm0, dword ptr [rbp - 128]
	movss xmm2, dword ptr [rbp - 88]
	mulss xmm0, xmm2
	addss xmm0, dword ptr [rbp - 64]
	subss xmm0, dword ptr [rbp - 44]
	addss xmm0, xmm0
	movss xmm1, dword ptr [rbp - 124]
	movss xmm3, dword ptr [rbp - 80]
	mulss xmm1, xmm3
	addss xmm1, dword ptr [rbp - 72]
	subss xmm1, dword ptr [rbp - 56]
	addss xmm1, xmm1
	mulss xmm2, dword ptr [rbp - 120]
	mulss xmm3, dword ptr [rbp - 116]
	addss xmm2, xmm2
	addss xmm3, xmm3
	movzx ecx, word ptr [r15 + 28]
	movzx r8d, word ptr [r15 + 30]
	mov edx, ebx
	call draw_clipped_glyph_quad
	dec dword ptr [rip + overlay_int_3efb8c]
	movzx eax, word ptr [r12 + 16]
	inc r14
	cmp r14d, eax
	jb .L1056a0
.L1057c5:
	mov al, 1
	jmp .L1059fa
.L1057cc:
	movss xmm0, dword ptr [r12 + 24]
	movss xmm1, dword ptr [r12 + 32]
	subss xmm1, xmm0
	subss xmm0, dword ptr [rbp - 44]
	addss xmm0, xmm0
	addss xmm1, xmm1
.L1057eb:
	movss xmm2, dword ptr [r12 + 28]
	movss xmm3, dword ptr [r12 + 36]
	subss xmm3, xmm2
	movaps xmm4, xmm2
	subss xmm4, dword ptr [rbp - 56]
	addss xmm4, xmm4
	addss xmm3, xmm3
	movzx eax, word ptr [r15 + 30]
	addss xmm3, xmm4
	cvtsi2ss xmm5, eax
	unpcklps xmm4, xmm3
	addps xmm4, xmmword ptr [rip + block_16bdd0]
	movlhps xmm5, xmm4
	shufps xmm5, xmm4, 226
	xorps xmm3, xmm3
	movaps xmm2, xmm4
	movss xmm2, xmm3
	cmpltps xmm2, xmm5
	movss xmm5, xmm3
	andps xmm4, xmm2
	andnps xmm2, xmm5
	orps xmm2, xmm4
	cvttps2dq xmm4, xmm2
	cvtdq2ps xmm3, xmm4
	movaps xmm5, xmm3
	cmpltps xmm5, xmm2
	movaps xmm6, xmm4
	psubd xmm6, xmm5
	movd ecx, xmm6
	pshufd xmm5, xmm6, 85
	movd r9d, xmm5
	mov al, 1
	cmp ecx, r9d
	jge .L1059fa
	movzx eax, word ptr [r15 + 28]
	addss xmm1, xmm0
	xorps xmm5, xmm5
	cvtsi2ss xmm5, eax
	unpcklps xmm0, xmm1
	addps xmm0, xmmword ptr [rip + block_16bdd0]
	movlhps xmm5, xmm0
	shufps xmm5, xmm0, 226
	xorps xmm1, xmm1
	movaps xmm6, xmm0
	movss xmm6, xmm1
	cmpltps xmm6, xmm5
	movss xmm5, xmm1
	andps xmm0, xmm6
	andnps xmm6, xmm5
	orps xmm6, xmm0
	cvttps2dq xmm0, xmm6
	cvtdq2ps xmm1, xmm0
	cmpltps xmm1, xmm6
	psubd xmm0, xmm1
	movd ecx, xmm0
	pshufd xmm0, xmm0, 85
	movd edx, xmm0
	movsxd r15, ecx
	movsxd rdi, edx
	movd esi, xmm4
	movsxd rsi, esi
	xor r8d, r8d
	ucomiss xmm2, xmm3
	seta r8b
	add r8, rsi
	movsxd r9, r9d
	mov rsi, rdi
	sub rsi, r15
	mov qword ptr [rbp - 88], rsi
	mov r10, qword ptr [rip + overlay_long_3efb50]
	lea rsi, [r15 + 1]
	mov qword ptr [rbp - 56], rsi
	lea rsi, [rdi - 1]
	mov qword ptr [rbp - 80], rsi
	mov rsi, r8
	imul rsi, rax
	lea r12, [rsi + r10]
	add r12, 347921
	mov qword ptr [rbp - 72], r10
	lea r13, [rsi + r10]
	add r13, 347920
	mov r14d, 2155905153
	mov qword ptr [rbp - 64], r15
	jmp .L105952
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L105940:
	inc r8
	add r12, rax
	add r13, rax
	cmp r8, r9
	jge .L1057c5
.L105952:
	cmp ecx, edx
	jge .L105940
	mov rsi, r15
	test byte ptr [rbp - 88], 1
	je .L1059a9
	mov rsi, r8
	imul rsi, rax
	add rsi, r15
	mov r15, r9
	mov r9d, edx
	mov edx, ecx
	mov rcx, qword ptr [rbp - 72]
	movzx r10d, byte ptr [rcx + rsi + 347920]
	lea r11d, [r10 + rbx]
	imul r10d, ebx
	imul r10, r14
	shr r10, 39
	sub r11d, r10d
	mov byte ptr [rcx + rsi + 347920], r11b
	mov ecx, edx
	mov edx, r9d
	mov r9, r15
	mov r15, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 56]
.L1059a9:
	cmp qword ptr [rbp - 80], r15
	je .L105940
	nop
.L1059b0:
	movzx r10d, byte ptr [r13 + rsi]
	lea r11d, [r10 + rbx]
	imul r10d, ebx
	imul r10, r14
	shr r10, 39
	sub r11d, r10d
	mov byte ptr [r13 + rsi], r11b
	movzx r10d, byte ptr [r12 + rsi]
	lea r11d, [r10 + rbx]
	imul r10d, ebx
	imul r10, r14
	shr r10, 39
	sub r11d, r10d
	mov byte ptr [r12 + rsi], r11b
	add rsi, 2
	cmp rsi, rdi
	jl .L1059b0
	jmp .L105940
.L1059f8:
	xor eax, eax
.L1059fa:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size draw_text_item, . - draw_text_item
.endif

// Allocates the large renderer cache and clears it.
.ifndef FROM_C_allocate_overlay_cache
	.section .text.allocate_overlay_cache,"ax",@progbits
	.globl allocate_overlay_cache
	.type allocate_overlay_cache,@function
allocate_overlay_cache:
	push rbp
	mov rbp, rsp
	mov edi, 943088
	call malloc
	mov qword ptr [rip + overlay_long_3efb50], rax
	test rax, rax
	je .L105a3a
	mov edx, 943088
	mov rdi, rax
	xor esi, esi
	pop rbp
	jmp memset
.L105a3a:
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
	.size allocate_overlay_cache, . - allocate_overlay_cache
.endif

// Multiplies a vector by a width and height pair.
.ifndef FROM_C_scale_to_screen_pixels
	.section .text.scale_to_screen_pixels,"ax",@progbits
	.globl scale_to_screen_pixels
	.type scale_to_screen_pixels,@function
scale_to_screen_pixels:
	push rbp
	mov rbp, rsp
	movq xmm0, rsi
	pxor xmm1, xmm1
	punpckldq xmm0, xmm1
	movdqa xmm1, xmmword ptr [rip + overlay_block_16be70]
	por xmm0, xmm1
	subpd xmm0, xmm1
	cvtpd2ps xmm1, xmm0
	unpcklpd xmm1, xmm1
	movups xmm0, xmmword ptr [rdi + 8]
	mulps xmm0, xmm1
	movaps xmm1, xmm0
	unpckhpd xmm1, xmm0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size scale_to_screen_pixels, . - scale_to_screen_pixels
.endif

// Stores the drawing callbacks and notes whether drawing is possible.
.ifndef FROM_C_set_draw_backend
	.section .text.set_draw_backend,"ax",@progbits
	.globl set_draw_backend
	.type set_draw_backend,@function
set_draw_backend:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L105ee9
	cmp qword ptr [rdi + 8], 0
	je .L105ef2
	mov byte ptr [rip + overlay_byte_3efc70], 1
	jmp .L105f00
.L105ee9:
	mov byte ptr [rip + overlay_byte_3efc70], 0
.L105ef0:
	pop rbp
	ret
.L105ef2:
	cmp qword ptr [rdi + 16], 0
	setne byte ptr [rip + overlay_byte_3efc70]
	je .L105ef0
.L105f00:
	mov rax, qword ptr [rdi + 32]
	mov qword ptr [rip + overlay_long_3efc98], rax
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmmword ptr [rip + overlay_block_3efc88], xmm1
	movups xmmword ptr [rip + overlay_block_3efc78], xmm0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_draw_backend, . - set_draw_backend
.endif

// Stores width and height when both are nonzero.
.ifndef FROM_C_set_screen_size
	.section .text.set_screen_size,"ax",@progbits
	.globl set_screen_size
	.type set_screen_size,@function
set_screen_size:
	push rbp
	mov rbp, rsp
	test edi, edi
	je .L105f4f
	mov rax, rdi
	shr rax, 32
	test eax, eax
	je .L105f4f
	mov dword ptr [rip + overlay_long_1fa1f0], edi
	mov dword ptr [rip + overlay_data_1fa1f4], eax
.L105f4f:
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_screen_size, . - set_screen_size
.endif

// Returns the stored width and height.
.ifndef FROM_C_get_screen_size
	.section .text.get_screen_size,"ax",@progbits
	.globl get_screen_size
	.type get_screen_size,@function
get_screen_size:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + overlay_long_1fa1f0]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_screen_size, . - get_screen_size
.endif

// Empties the pending draw list.
.ifndef FROM_C_clear_draw_list
	.section .text.clear_draw_list,"ax",@progbits
	.globl clear_draw_list
	.type clear_draw_list,@function
clear_draw_list:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + overlay_long_3efc60]
	mov qword ptr [rax + 390016], 0
	mov word ptr [rip + overlay_short_3efca0], 0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size clear_draw_list, . - clear_draw_list
.endif

// Adds a rectangle item to the draw list if there is room.
.ifndef FROM_C_queue_rectangle
	.section .text.queue_rectangle,"ax",@progbits
	.globl queue_rectangle
	.type queue_rectangle,@function
queue_rectangle:
	xor eax, eax
	xorps xmm5, xmm5
	ucomiss xmm5, xmm2
	jae .L1060dc
	ucomiss xmm5, xmm3
	jae .L1060dc
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov rbx, qword ptr [rip + overlay_long_3efc60]
	mov rax, qword ptr [rbx + 390016]
	cmp rax, 2216
	jb .L105fea
	inc qword ptr [rip + overlay_data_3efcd8]
	xor eax, eax
	jmp .L1060d0
.L105fea:
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 390016], rcx
	imul r14, rax, 176
	lea rax, [rbx + r14]
	mov edx, 176
	mov r15d, edi
	mov rdi, rax
	mov r12d, esi
	xor esi, esi
	movss dword ptr [rbp - 52], xmm4
	movss dword ptr [rbp - 48], xmm3
	movss dword ptr [rbp - 44], xmm2
	movss dword ptr [rbp - 40], xmm1
	movss dword ptr [rbp - 36], xmm0
	call memset
	movzx eax, word ptr [rip + overlay_short_3efca0]
	mov ecx, eax
	inc ecx
	mov word ptr [rip + overlay_short_3efca0], cx
	mov word ptr [rbx + r14 + 4], ax
	movzx eax, byte ptr [rip + overlay_byte_3efca2]
	mov byte ptr [rbx + r14 + 44], al
	movaps xmm0, xmmword ptr [rip + overlay_block_3efcb0]
	movups xmmword ptr [rbx + r14 + 48], xmm0
	movzx eax, byte ptr [rip + overlay_byte_1fa1f8]
	mov byte ptr [rbx + r14 + 2], al
	mov byte ptr [rbx + r14], 0
	cmp r12d, 127
	mov eax, 127
	cmovl eax, r12d
	cmp eax, -127
	mov ecx, 4294967168
	cmovge ecx, eax
	mov byte ptr [rbx + r14 + 1], cl
	movss xmm0, dword ptr [rbp - 36]
	movss dword ptr [rbx + r14 + 8], xmm0
	movss xmm0, dword ptr [rbp - 40]
	movss dword ptr [rbx + r14 + 12], xmm0
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rbx + r14 + 16], xmm0
	movss xmm0, dword ptr [rbp - 48]
	movss dword ptr [rbx + r14 + 20], xmm0
	movss xmm0, dword ptr [rbp - 52]
	movss dword ptr [rbx + r14 + 24], xmm0
	mov dword ptr [rbx + r14 + 28], r15d
	mov al, 1
.L1060d0:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L1060dc:
	ret
	nop dword ptr [rax]
	.size queue_rectangle, . - queue_rectangle
.endif

// Adds a text item with position and scale to the draw list.
.ifndef FROM_C_queue_text
	.section .text.queue_text,"ax",@progbits
	.globl queue_text
	.type queue_text,@function
queue_text:
	test rdi, rdi
	je .L10611a
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, qword ptr [rip + overlay_long_3efc60]
	mov rax, qword ptr [r14 + 390016]
	cmp rax, 2216
	jb .L10611d
	inc qword ptr [rip + overlay_data_3efcd8]
	xor eax, eax
	jmp .L106217
.L10611a:
	xor eax, eax
	ret
.L10611d:
	lea r9, [rax + 1]
	mov qword ptr [r14 + 390016], r9
	imul r15, rax, 176
	lea rax, [r14 + r15]
	mov r12d, edx
	mov edx, 176
	mov qword ptr [rbp - 64], rdi
	mov rdi, rax
	mov ebx, esi
	xor esi, esi
	mov dword ptr [rbp - 56], r8d
	mov r13d, ecx
	movss dword ptr [rbp - 52], xmm2
	movss dword ptr [rbp - 48], xmm1
	movss dword ptr [rbp - 44], xmm0
	call memset
	movzx eax, word ptr [rip + overlay_short_3efca0]
	mov ecx, eax
	inc ecx
	mov word ptr [rip + overlay_short_3efca0], cx
	mov word ptr [r14 + r15 + 4], ax
	movzx eax, byte ptr [rip + overlay_byte_3efca2]
	mov byte ptr [r14 + r15 + 44], al
	movaps xmm0, xmmword ptr [rip + overlay_block_3efcb0]
	movups xmmword ptr [r14 + r15 + 48], xmm0
	movzx eax, byte ptr [rip + overlay_byte_1fa1f8]
	mov byte ptr [r14 + r15 + 2], al
	mov byte ptr [r14 + r15], 1
	cmp r12d, 127
	mov eax, 127
	cmovl eax, r12d
	cmp eax, -127
	mov ecx, 4294967168
	cmovge ecx, eax
	mov byte ptr [r14 + r15 + 1], cl
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [r14 + r15 + 8], xmm0
	movss xmm0, dword ptr [rbp - 48]
	movss dword ptr [r14 + r15 + 12], xmm0
	mov dword ptr [r14 + r15 + 28], ebx
	movss xmm0, dword ptr [rbp - 52]
	movss dword ptr [r14 + r15 + 32], xmm0
	mov byte ptr [r14 + r15 + 36], r13b
	mov eax, dword ptr [rbp - 56]
	mov byte ptr [r14 + r15 + 37], al
	lea rdi, [r14 + r15]
	add rdi, 64
	mov edx, 111
	mov rsi, qword ptr [rbp - 64]
	call strncpy
	mov byte ptr [r14 + r15 + 175], 0
	mov al, 1
.L106217:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size queue_text, . - queue_text
.endif

// Adds a picture item with position and size to the draw list.
.ifndef FROM_C_queue_picture
	.section .text.queue_picture,"ax",@progbits
	.globl queue_picture
	.type queue_picture,@function
queue_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	xor ebx, ebx
	test edi, edi
	js .L1063a5
	xorps xmm4, xmm4
	ucomiss xmm4, xmm2
	jae .L1063a5
	ucomiss xmm4, xmm3
	jae .L1063a5
	mov rbx, qword ptr [rip + overlay_long_3efc60]
	mov rax, qword ptr [rbx + 390016]
	cmp rax, 2216
	jb .L106284
	inc qword ptr [rip + overlay_data_3efcd8]
	xor ebx, ebx
	jmp .L1063a5
.L106284:
	lea r8, [rax + 1]
	mov qword ptr [rbx + 390016], r8
	imul r15, rax, 176
	lea rax, [rbx + r15]
	mov r14d, edx
	mov edx, 176
	mov dword ptr [rbp - 60], edi
	mov rdi, rax
	mov r12d, esi
	xor esi, esi
	mov r13, rcx
	movss dword ptr [rbp - 56], xmm3
	movss dword ptr [rbp - 52], xmm2
	movss dword ptr [rbp - 48], xmm1
	movss dword ptr [rbp - 44], xmm0
	call memset
	movzx eax, word ptr [rip + overlay_short_3efca0]
	mov ecx, eax
	inc ecx
	mov word ptr [rip + overlay_short_3efca0], cx
	mov word ptr [rbx + r15 + 4], ax
	movzx eax, byte ptr [rip + overlay_byte_3efca2]
	mov byte ptr [rbx + r15 + 44], al
	movaps xmm0, xmmword ptr [rip + overlay_block_3efcb0]
	movups xmmword ptr [rbx + r15 + 48], xmm0
	movzx eax, byte ptr [rip + overlay_byte_1fa1f8]
	mov byte ptr [rbx + r15 + 2], al
	cmp r14d, 127
	mov eax, 127
	cmovl eax, r14d
	cmp eax, -127
	mov ecx, 4294967168
	cmovge ecx, eax
	mov byte ptr [rbx + r15], 0
	mov byte ptr [rbx + r15 + 1], cl
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rbx + r15 + 8], xmm0
	movss xmm0, dword ptr [rbp - 48]
	movss dword ptr [rbx + r15 + 12], xmm0
	movss xmm0, dword ptr [rbp - 52]
	movss dword ptr [rbx + r15 + 16], xmm0
	movss xmm0, dword ptr [rbp - 56]
	movss dword ptr [rbx + r15 + 20], xmm0
	mov dword ptr [rbx + r15 + 24], 0
	mov dword ptr [rbx + r15 + 28], r12d
	mov rax, qword ptr [rip + overlay_long_3efc60]
	mov rcx, qword ptr [rax + 390016]
	dec rcx
	imul rcx, rcx, 176
	mov byte ptr [rax + rcx], 2
	mov edx, dword ptr [rbp - 60]
	mov dword ptr [rax + rcx + 40], edx
	mov bl, 1
	test r13, r13
	je .L1063a5
	mov rsi, r13
	lea rdi, [rax + rcx]
	add rdi, 64
	mov edx, 20
	call memcpy_import
.L1063a5:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size queue_picture, . - queue_picture
.endif

// Stores one byte option used when queueing.
.ifndef FROM_C_set_draw_option_flag
	.section .text.set_draw_option_flag,"ax",@progbits
	.globl set_draw_option_flag
	.type set_draw_option_flag,@function
set_draw_option_flag:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + overlay_byte_1fa1f8], dil
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_draw_option_flag, . - set_draw_option_flag
.endif

// Sets or clears the clip rectangle for queued items.
.ifndef FROM_C_set_draw_clip_rectangle
	.section .text.set_draw_clip_rectangle,"ax",@progbits
	.globl set_draw_clip_rectangle
	.type set_draw_clip_rectangle,@function
set_draw_clip_rectangle:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	setne byte ptr [rip + overlay_byte_3efca2]
	je .L1063e5
	movups xmm0, xmmword ptr [rdi]
	jmp .L1063e8
.L1063e5:
	xorps xmm0, xmm0
.L1063e8:
	movaps xmmword ptr [rip + overlay_block_3efcb0], xmm0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_draw_clip_rectangle, . - set_draw_clip_rectangle
.endif

// Unsure: splits a shape with a thickness into clipped rectangles and queues them.
.ifndef FROM_C_queue_outlined_shape
	.section .text.queue_outlined_shape,"ax",@progbits
	.globl queue_outlined_shape
	.type queue_outlined_shape,@function
queue_outlined_shape:
	movsd xmm6, qword ptr [rip + overlay_long_1fa1f0]
	xorpd xmm5, xmm5
	unpcklps xmm6, xmm5
	movapd xmm5, xmmword ptr [rip + overlay_block_16be70]
	orpd xmm6, xmm5
	subpd xmm6, xmm5
	cvtpd2ps xmm5, xmm6
	shufps xmm4, xmm4, 0
	divps xmm4, xmm5
	movaps xmm5, xmm4
	addps xmm5, xmm4
	movaps xmm6, xmm2
	unpcklps xmm6, xmm3
	cmpnleps xmm6, xmm5
	unpcklps xmm6, xmm6
	movmskpd ecx, xmm6
	xor eax, eax
	test cl, 1
	je .L1068ff
	xorps xmm6, xmm6
	ucomiss xmm6, xmm4
	jae .L1068ff
	movaps xmm5, xmm4
	shufps xmm5, xmm4, 85
	ucomiss xmm6, xmm5
	jae .L1068ff
	shr cl
	je .L1068ff
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	movaps xmmword ptr [rbp - 112], xmm3
	xor ebx, ebx
	xorps xmm3, xmm3
	ucomiss xmm3, xmm2
	jae .L1066af
	ucomiss xmm3, xmm5
	mov ecx, 0
	jae .L1066b1
	mov r15, qword ptr [rip + overlay_long_3efc60]
	mov rax, qword ptr [r15 + 390016]
	cmp rax, 2216
	setb bl
	jae .L1066a1
	lea rcx, [rax + 1]
	mov qword ptr [r15 + 390016], rcx
	imul r13, rax, 176
	lea rax, [r15 + r13]
	mov edx, 176
	mov dword ptr [rbp - 44], edi
	mov rdi, rax
	mov dword ptr [rbp - 52], esi
	xor esi, esi
	movaps xmmword ptr [rbp - 96], xmm4
	movss dword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 128], xmm2
	movaps xmmword ptr [rbp - 80], xmm5
	movss dword ptr [rbp - 56], xmm1
	call memset
	movss xmm1, dword ptr [rbp - 56]
	movaps xmm5, xmmword ptr [rbp - 80]
	movaps xmm2, xmmword ptr [rbp - 128]
	movss xmm0, dword ptr [rbp - 48]
	movaps xmm4, xmmword ptr [rbp - 96]
	mov esi, dword ptr [rbp - 52]
	mov edi, dword ptr [rbp - 44]
	movzx eax, word ptr [rip + overlay_short_3efca0]
	mov ecx, eax
	inc ecx
	mov word ptr [rip + overlay_short_3efca0], cx
	mov word ptr [r15 + r13 + 4], ax
	movzx eax, byte ptr [rip + overlay_byte_3efca2]
	mov byte ptr [r15 + r13 + 44], al
	movaps xmm3, xmmword ptr [rip + overlay_block_3efcb0]
	movups xmmword ptr [r15 + r13 + 48], xmm3
	xorps xmm3, xmm3
	movzx eax, byte ptr [rip + overlay_byte_1fa1f8]
	mov byte ptr [r15 + r13 + 2], al
	mov byte ptr [r15 + r13], 0
	cmp esi, 127
	mov r14d, 127
	mov eax, 127
	cmovl eax, esi
	cmp eax, -127
	mov r12d, 4294967168
	cmovl eax, r12d
	mov byte ptr [r15 + r13 + 1], al
	movss dword ptr [r15 + r13 + 8], xmm0
	movss dword ptr [r15 + r13 + 12], xmm1
	movss dword ptr [r15 + r13 + 16], xmm2
	movss dword ptr [r15 + r13 + 20], xmm5
	mov dword ptr [r15 + r13 + 24], 0
	mov dword ptr [r15 + r13 + 28], edi
	mov r15, qword ptr [rip + overlay_long_3efc60]
	mov rax, qword ptr [r15 + 390016]
	cmp rax, 2216
	jae .L1066a8
	addss xmm1, dword ptr [rbp - 112]
	subss xmm1, xmm5
	movss dword ptr [rbp - 60], xmm1
	lea rcx, [rax + 1]
	mov qword ptr [r15 + 390016], rcx
	imul rbx, rax, 176
	lea rdi, [r15 + rbx]
	mov edx, 176
	xor esi, esi
	call memset
	movss xmm1, dword ptr [rbp - 56]
	movaps xmm5, xmmword ptr [rbp - 80]
	movaps xmm2, xmmword ptr [rbp - 128]
	movss xmm0, dword ptr [rbp - 48]
	movaps xmm4, xmmword ptr [rbp - 96]
	mov esi, dword ptr [rbp - 52]
	mov edi, dword ptr [rbp - 44]
	movzx eax, word ptr [rip + overlay_short_3efca0]
	mov ecx, eax
	inc ecx
	mov word ptr [rip + overlay_short_3efca0], cx
	mov word ptr [r15 + rbx + 4], ax
	movzx eax, byte ptr [rip + overlay_byte_3efca2]
	mov byte ptr [r15 + rbx + 44], al
	movaps xmm3, xmmword ptr [rip + overlay_block_3efcb0]
	movups xmmword ptr [r15 + rbx + 48], xmm3
	xorps xmm3, xmm3
	movzx eax, byte ptr [rip + overlay_byte_1fa1f8]
	mov byte ptr [r15 + rbx + 2], al
	mov byte ptr [r15 + rbx], 0
	cmp esi, 127
	cmovl r14d, esi
	cmp r14d, -127
	cmovge r12d, r14d
	mov byte ptr [r15 + rbx + 1], r12b
	movss dword ptr [r15 + rbx + 8], xmm0
	movss xmm6, dword ptr [rbp - 60]
	movss dword ptr [r15 + rbx + 12], xmm6
	movss dword ptr [r15 + rbx + 16], xmm2
	movss dword ptr [r15 + rbx + 20], xmm5
	mov dword ptr [r15 + rbx + 24], 0
	mov dword ptr [r15 + rbx + 28], edi
	mov bl, 1
	mov cl, 1
	jmp .L1066b1
.L1066a1:
	inc qword ptr [rip + overlay_data_3efcd8]
.L1066a8:
	inc qword ptr [rip + overlay_data_3efcd8]
.L1066af:
	xor ecx, ecx
.L1066b1:
	xor eax, eax
	ucomiss xmm3, xmm4
	jae .L1068d7
	movaps xmm3, xmm5
	addss xmm3, xmm5
	movaps xmm6, xmmword ptr [rbp - 112]
	subss xmm6, xmm3
	xorps xmm3, xmm3
	ucomiss xmm3, xmm6
	mov edx, 0
	jae .L1068ef
	and bl, cl
	mov r15, qword ptr [rip + overlay_long_3efc60]
	mov rax, qword ptr [r15 + 390016]
	cmp rax, 2216
	jae .L1068db
	movaps xmmword ptr [rbp - 128], xmm2
	addss xmm5, xmm1
	movaps xmmword ptr [rbp - 80], xmm5
	setb byte ptr [rbp - 44]
	lea rcx, [rax + 1]
	mov qword ptr [r15 + 390016], rcx
	imul r13, rax, 176
	lea rax, [r15 + r13]
	mov edx, 176
	mov r14d, edi
	mov rdi, rax
	mov r12d, esi
	xor esi, esi
	movaps xmmword ptr [rbp - 112], xmm6
	movaps xmmword ptr [rbp - 96], xmm4
	movss dword ptr [rbp - 48], xmm0
	call memset
	movaps xmm4, xmmword ptr [rbp - 80]
	movss xmm3, dword ptr [rbp - 48]
	movaps xmm2, xmmword ptr [rbp - 96]
	movaps xmm1, xmmword ptr [rbp - 112]
	mov eax, r12d
	mov ecx, r14d
	movzx edx, word ptr [rip + overlay_short_3efca0]
	mov esi, edx
	inc esi
	mov word ptr [rip + overlay_short_3efca0], si
	mov word ptr [r15 + r13 + 4], dx
	movzx edx, byte ptr [rip + overlay_byte_3efca2]
	mov byte ptr [r15 + r13 + 44], dl
	movaps xmm0, xmmword ptr [rip + overlay_block_3efcb0]
	movups xmmword ptr [r15 + r13 + 48], xmm0
	movzx edx, byte ptr [rip + overlay_byte_1fa1f8]
	mov byte ptr [r15 + r13 + 2], dl
	mov byte ptr [r15 + r13], 0
	cmp r12d, 127
	mov edx, 127
	cmovl edx, r12d
	cmp edx, -127
	mov r14d, 4294967168
	cmovl edx, r14d
	mov r12d, 127
	mov byte ptr [r15 + r13 + 1], dl
	movss dword ptr [r15 + r13 + 8], xmm3
	movss dword ptr [r15 + r13 + 12], xmm4
	movss dword ptr [r15 + r13 + 16], xmm2
	movss dword ptr [r15 + r13 + 20], xmm1
	mov dword ptr [r15 + r13 + 24], 0
	mov dword ptr [r15 + r13 + 28], ecx
	mov r15, qword ptr [rip + overlay_long_3efc60]
	mov rdx, qword ptr [r15 + 390016]
	and bl, byte ptr [rbp - 44]
	cmp rdx, 2216
	jae .L1068e4
	addss xmm3, dword ptr [rbp - 128]
	subss xmm3, xmm2
	movss dword ptr [rbp - 48], xmm3
	lea rsi, [rdx + 1]
	mov qword ptr [r15 + 390016], rsi
	imul r13, rdx, 176
	lea rdi, [r15 + r13]
	mov edx, 176
	mov dword ptr [rbp - 44], ecx
	mov dword ptr [rbp - 52], eax
	xor esi, esi
	call memset
	movzx eax, word ptr [rip + overlay_short_3efca0]
	mov ecx, eax
	inc ecx
	mov word ptr [rip + overlay_short_3efca0], cx
	mov word ptr [r15 + r13 + 4], ax
	movzx eax, byte ptr [rip + overlay_byte_3efca2]
	mov byte ptr [r15 + r13 + 44], al
	movaps xmm0, xmmword ptr [rip + overlay_block_3efcb0]
	movups xmmword ptr [r15 + r13 + 48], xmm0
	movzx eax, byte ptr [rip + overlay_byte_1fa1f8]
	mov byte ptr [r15 + r13 + 2], al
	mov byte ptr [r15 + r13], 0
	mov eax, dword ptr [rbp - 52]
	cmp eax, 127
	cmovl r12d, eax
	cmp r12d, -127
	cmovge r14d, r12d
	mov byte ptr [r15 + r13 + 1], r14b
	movss xmm0, dword ptr [rbp - 48]
	movss dword ptr [r15 + r13 + 8], xmm0
	movaps xmm0, xmmword ptr [rbp - 80]
	movss dword ptr [r15 + r13 + 12], xmm0
	movaps xmm0, xmmword ptr [rbp - 96]
	movss dword ptr [r15 + r13 + 16], xmm0
	movaps xmm0, xmmword ptr [rbp - 112]
	movss dword ptr [r15 + r13 + 20], xmm0
	mov dword ptr [r15 + r13 + 24], 0
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [r15 + r13 + 28], eax
	mov dl, 1
	jmp .L1068ed
.L1068d7:
	xor edx, edx
	jmp .L1068ef
.L1068db:
	inc qword ptr [rip + overlay_data_3efcd8]
	xor ebx, ebx
.L1068e4:
	inc qword ptr [rip + overlay_data_3efcd8]
	xor edx, edx
.L1068ed:
	mov eax, ebx
.L1068ef:
	and al, dl
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L1068ff:
	ret
	.size queue_outlined_shape, . - queue_outlined_shape
.endif

// Swaps the draw lists and schedules drawing of the finished one.
.ifndef FROM_C_submit_draw_frame
	.section .text.submit_draw_frame,"ax",@progbits
	.globl submit_draw_frame
	.type submit_draw_frame,@function
submit_draw_frame:
	inc qword ptr [rip + overlay_block_3efcc0]
	cmp byte ptr [rip + overlay_byte_3efd00], 1
	jne .L106917
	inc qword ptr [rip + overlay_block_3efcd0]
.L106917:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rdi, qword ptr [rip + overlay_long_3efc68]
	mov rsi, qword ptr [rip + overlay_long_3efc60]
	imul rdx, qword ptr [rsi + 390016], 176
	call memcpy_import
	mov rax, qword ptr [rip + overlay_long_3efc60]
	mov rcx, qword ptr [rax + 390016]
	mov rdx, qword ptr [rip + overlay_long_3efc68]
	mov qword ptr [rdx + 390016], rcx
	mov qword ptr [rax + 390016], 0
	mov word ptr [rip + overlay_short_3efca0], 0
	mov byte ptr [rip + overlay_byte_3efd00], 1
	mov bl, 1
	cmp byte ptr [rip + overlay_byte_3efd01], 0
	jne .L1069aa
	cmp byte ptr [rip + overlay_byte_3efd02], 0
	jne .L1069aa
	lea rdi, [rip + draw_submitted_frame]
	xor esi, esi
	call schedule_tick_callback
	test al, al
	je .L1069a1
	mov byte ptr [rip + overlay_byte_3efd02], 1
	jmp .L1069aa
.L1069a1:
	inc qword ptr [rip + overlay_block_3efcf0]
	xor ebx, ebx
.L1069aa:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size submit_draw_frame, . - submit_draw_frame
.endif

// On the game's thread draws the submitted list and reschedules itself.
.ifndef FROM_C_draw_submitted_frame
	.section .text.draw_submitted_frame,"ax",@progbits
	.globl draw_submitted_frame
	.type draw_submitted_frame,@function
draw_submitted_frame:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + overlay_byte_3efd02], 0
	pop rbp
	.byte 0xe9,0x0f,0x00,0x00,0x00
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.globl inside_1069e0
inside_1069e0:
	cmp byte ptr [rip + overlay_byte_3efd00], 1
	jne .L106a1b
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 4432
	call is_tick_claimed
	test al, al
	je .L106a09
	call is_native_call_running
	test al, al
	je .L106a1c
.L106a09:
	inc qword ptr [rip + overlay_block_3efce0]
.L106a10:
	add rsp, 4432
	pop rbx
	pop r14
	pop rbp
.L106a1b:
	ret
.L106a1c:
	mov byte ptr [rip + overlay_byte_3efd00], 0
	mov rax, qword ptr [rip + overlay_long_3efc68]
	mov rcx, qword ptr [rax + 390016]
	mov qword ptr [rip + overlay_data_3efcf8], rcx
	cmp byte ptr [rip + overlay_byte_3efc70], 0
	je .L106a50
	test rcx, rcx
	je .L106ac3
	cmp rcx, 16
	jae .L106a59
	xor edx, edx
	jmp .L106aa9
.L106a50:
	inc qword ptr [rip + overlay_data_3efce8]
	jmp .L106a10
.L106a59:
	mov rdx, rcx
	and rdx, -16
	movdqa xmm0, xmmword ptr [rip + overlay_block_16b860]
	xor esi, esi
	movdqa xmm1, xmmword ptr [rip + overlay_block_16b190]
	movdqa xmm2, xmmword ptr [rip + overlay_block_16bf20]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L106a80:
	movdqa xmm3, xmm0
	paddw xmm3, xmm1
	movdqa xmmword ptr [rbp + 2*rsi - 4448], xmm0
	movdqa xmmword ptr [rbp + 2*rsi - 4432], xmm3
	add rsi, 16
	paddw xmm0, xmm2
	cmp rdx, rsi
	jne .L106a80
	jmp .L106ab4
.L106aa9:
	mov word ptr [rbp + 2*rdx - 4448], dx
	inc rdx
.L106ab4:
	cmp rcx, rdx
	jne .L106aa9
	cmp rcx, 1
	jne .L106b6e
.L106ac3:
	mov r14, qword ptr [rip + overlay_block_3efc78]
	test r14, r14
	je .L106aeb
	mov rbx, qword ptr [rip + overlay_long_1fa1f0]
	call get_frame_count
	mov rdx, qword ptr [rip + overlay_long_3efc98]
	mov rdi, rbx
	mov rsi, rax
	call r14
.L106aeb:
	mov r8, qword ptr [rip + overlay_block_3efc88]
	mov rax, qword ptr [rip + overlay_long_3efc68]
	mov rsi, qword ptr [rax + 390016]
	test r8, r8
	je .L106b1f
	test rsi, rsi
	je .L106caf
	cmp rsi, 4
	jae .L106bf9
	xor ecx, ecx
	jmp .L106c6d
.L106b1f:
	test rsi, rsi
	je .L106cc7
	xor ebx, ebx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L106b30:
	movzx ecx, word ptr [rbp + 2*rbx - 4448]
	imul rdi, rcx, 176
	add rdi, rax
	mov rsi, qword ptr [rip + overlay_long_1fa1f0]
	mov rdx, qword ptr [rip + overlay_long_3efc98]
	call qword ptr [rip + overlay_data_3efc80]
	inc rbx
	mov rax, qword ptr [rip + overlay_long_3efc68]
	cmp rbx, qword ptr [rax + 390016]
	jb .L106b30
	jmp .L106cc7
.L106b6e:
	mov edx, 1
	jmp .L106b96
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L106b80:
	xor edi, edi
.L106b82:
	mov word ptr [rbp + 2*rdi - 4448], si
	inc rdx
	cmp rdx, rcx
	je .L106ac3
.L106b96:
	movzx esi, word ptr [rbp + 2*rdx - 4448]
	imul rdi, rsi, 176
	movzx r8d, byte ptr [rax + rdi + 1]
	lea r9, [rax + rdi]
	add r9, 4
	mov rdi, rdx
	jmp .L106bce
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L106bc0:
	mov word ptr [rbp + 2*rdi - 4448], r10w
	dec rdi
	je .L106b80
.L106bce:
	movzx r10d, word ptr [rbp + 2*rdi - 4450]
	movzx r11d, r10w
	imul r11, r11, 176
	cmp byte ptr [rax + r11 + 1], r8b
	jl .L106b82
	jne .L106bc0
	movzx r11d, word ptr [rax + r11 + 4]
	cmp r11w, word ptr [r9]
	ja .L106bc0
	jmp .L106b82
.L106bf9:
	mov rcx, rsi
	and rcx, -4
	xor edx, edx
	pxor xmm0, xmm0
	movdqa xmm1, xmmword ptr [rip + overlay_block_16c4a0]
	movq xmm2, rax
	pshufd xmm2, xmm2, 68
	lea rdi, [rip + overlay_data_3efd10]
	nop
.L106c20:
	movq xmm3, qword ptr [rbp + 2*rdx - 4448]
	movd xmm4, dword ptr [rbp + 2*rdx - 4444]
	punpcklwd xmm3, xmm0
	pshufd xmm3, xmm3, 212
	punpcklwd xmm4, xmm0
	pshufd xmm4, xmm4, 212
	pmuludq xmm3, xmm1
	paddq xmm3, xmm2
	pmuludq xmm4, xmm1
	paddq xmm4, xmm2
	movdqa xmmword ptr [rdi + 8*rdx], xmm3
	movdqa xmmword ptr [rdi + 8*rdx + 16], xmm4
	add rdx, 4
	cmp rcx, rdx
	jne .L106c20
	cmp rsi, rcx
	je .L106caf
.L106c6d:
	mov rdx, rsi
	sub rdx, rcx
	lea rdi, [2*rcx - 4448]
	add rdi, rbp
	shl rcx, 3
	xor r9d, r9d
	lea r10, [rip + overlay_data_3efd10]
	.byte 0x0f,0x1f,0x40,0x00
.L106c90:
	movzx r11d, word ptr [rdi + 2*r9]
	imul r11, r11, 176
	add r11, rax
	lea rbx, [rcx + 8*r9]
	mov qword ptr [r10 + rbx], r11
	inc r9
	cmp rdx, r9
	jne .L106c90
.L106caf:
	mov rdx, qword ptr [rip + overlay_long_1fa1f0]
	mov rcx, qword ptr [rip + overlay_long_3efc98]
	lea rdi, [rip + overlay_data_3efd10]
	call r8
.L106cc7:
	mov rax, qword ptr [rip + overlay_data_3efc90]
	test rax, rax
	je .L106cdc
	mov rdi, qword ptr [rip + overlay_long_3efc98]
	call rax
.L106cdc:
	inc qword ptr [rip + overlay_data_3efcc8]
	jmp .L106a10
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_submitted_frame, . - draw_submitted_frame
.endif

// Stores one byte that controls frame drawing.
.ifndef FROM_C_set_frame_redraw_flag
	.section .text.set_frame_redraw_flag,"ax",@progbits
	.globl set_frame_redraw_flag
	.type set_frame_redraw_flag,@function
set_frame_redraw_flag:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + overlay_byte_3efd01], dil
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_frame_redraw_flag, . - set_frame_redraw_flag
.endif

// Marks the draw frame valid when the other list has items.
.ifndef FROM_C_mark_frame_ready
	.section .text.mark_frame_ready,"ax",@progbits
	.globl mark_frame_ready
	.type mark_frame_ready,@function
mark_frame_ready:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + overlay_long_3efc68]
	cmp qword ptr [rax + 390016], 0
	je .L106d22
	mov byte ptr [rip + overlay_byte_3efd00], 1
	pop rbp
	jmp inside_1069e0
.L106d22:
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size mark_frame_ready, . - mark_frame_ready
.endif

// Copies the drawing counters to the caller.
.ifndef FROM_C_get_draw_statistics
	.section .text.get_draw_statistics,"ax",@progbits
	.globl get_draw_statistics
	.type get_draw_statistics,@function
get_draw_statistics:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	movups xmm0, xmmword ptr [rip + overlay_block_3efcf0]
	movups xmmword ptr [rdi + 48], xmm0
	movups xmm0, xmmword ptr [rip + overlay_block_3efce0]
	movups xmmword ptr [rdi + 32], xmm0
	movups xmm0, xmmword ptr [rip + overlay_block_3efcd0]
	movups xmmword ptr [rdi + 16], xmm0
	movups xmm0, xmmword ptr [rip + overlay_block_3efcc0]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_draw_statistics, . - get_draw_statistics
.endif

// Returns the number of items in the pending list.
.ifndef FROM_C_get_queued_item_count
	.section .text.get_queued_item_count,"ax",@progbits
	.globl get_queued_item_count
	.type get_queued_item_count,@function
get_queued_item_count:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + overlay_long_3efc60]
	mov rax, qword ptr [rax + 390016]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_queued_item_count, . - get_queued_item_count
.endif

// Clears both draw lists, flags and the screen size default.
.ifndef FROM_C_reset_draw_queue
	.section .text.reset_draw_queue,"ax",@progbits
	.globl reset_draw_queue
	.type reset_draw_queue,@function
reset_draw_queue:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + overlay_long_3efc60]
	mov qword ptr [rax + 390016], 0
	mov rax, qword ptr [rip + overlay_long_3efc68]
	mov qword ptr [rax + 390016], 0
	mov byte ptr [rip + overlay_byte_3efd00], 0
	mov byte ptr [rip + overlay_byte_3efd02], 0
	mov byte ptr [rip + overlay_byte_3efd01], 0
	mov word ptr [rip + overlay_short_3efca0], 0
	movabs rax, 4638564681600
	mov qword ptr [rip + overlay_long_1fa1f0], rax
	mov byte ptr [rip + overlay_byte_3efc70], 0
	lea rdi, [rip + overlay_block_3efcc0]
	mov edx, 64
	xor esi, esi
	pop rbp
	jmp memset
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_draw_queue, . - reset_draw_queue
.endif

// Allocates the two draw list buffers.
.ifndef FROM_C_allocate_draw_lists
	.section .text.allocate_draw_lists,"ax",@progbits
	.globl allocate_draw_lists
	.type allocate_draw_lists,@function
allocate_draw_lists:
	push rbp
	mov rbp, rsp
	mov edi, 390024
	call malloc
	mov qword ptr [rip + overlay_long_3efc60], rax
	test rax, rax
	je .L106e3b
	mov edx, 390024
	mov rdi, rax
	xor esi, esi
	call memset
	jmp .L106e42
.L106e3b:
	mov byte ptr [rip + byte_2056c1], 1
.L106e42:
	mov edi, 390024
	call malloc
	mov qword ptr [rip + overlay_long_3efc68], rax
	test rax, rax
	je .L106e68
	mov edx, 390024
	mov rdi, rax
	xor esi, esi
	pop rbp
	jmp memset
.L106e68:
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
	int3
	int3
	.size allocate_draw_lists, . - allocate_draw_lists
.endif

// Draws a polygon from its points with outline and fill pieces.
.ifndef FROM_C_draw_filled_polygon
	.section .text.draw_filled_polygon,"ax",@progbits
	.globl draw_filled_polygon
	.type draw_filled_polygon,@function
draw_filled_polygon:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L107e60
	lea eax, [rsi - 65]
	cmp eax, -62
	jb .L107e60
	movss xmm1, dword ptr [rdi]
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jb .L107e60
	movss xmm0, dword ptr [rip + int_16c820]
	ucomiss xmm0, xmm1
	jb .L107e60
	lea eax, [rsi + rsi]
	mov r8d, 1
	movss xmm1, dword ptr [rip + int_16c81c]
	.byte 0x0f,0x1f,0x40,0x00
.L107e40:
	mov rcx, r8
	cmp rax, r8
	je .L107e5b
	movss xmm2, dword ptr [rdi + 4*rcx]
	ucomiss xmm2, xmm1
	jb .L107e5b
	lea r8, [rcx + 1]
	ucomiss xmm0, xmm2
	jae .L107e40
.L107e5b:
	cmp rcx, rax
	jae .L107e62
.L107e60:
	pop rbp
	ret
.L107e62:
	pop rbp
	jmp .L107e70
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.globl inside_107e70
inside_107e70:
.L107e70:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1192
	mov ebx, edx
	mov r14d, esi
	mov r15, rdi
	call get_screen_size
	mov ecx, eax
	shr rax, 32
	cvtsi2ss xmm6, rax
	cvtsi2ss xmm7, rcx
	movss xmm0, dword ptr [rip + int_16c594]
	movlps qword ptr [rbp - 144], xmm0
	movaps xmm0, xmm7
	mulss xmm0, xmm7
	xorps xmm1, xmm1
	addss xmm0, xmm1
	sqrtss xmm0, xmm0
	movss dword ptr [rbp - 136], xmm0
	movaps xmm8, xmm7
	mulss xmm8, xmm6
	movaps xmm2, xmm8
	divss xmm2, xmm0
	movss dword ptr [rbp - 132], xmm2
	movaps xmm3, xmm0
	maxss xmm3, xmm1
	unpcklps xmm0, xmm2
	xorps xmm1, xmm1
	movaps xmm2, xmm0
	movlhps xmm2, xmm0
	movaps xmm4, xmm2
	mulps xmm4, xmm1
	movq xmm3, xmm3
	shufps xmm1, xmm3, 132
	movaps xmm3, xmm4
	cmpltps xmm3, xmm1
	movaps xmm5, xmm1
	cmpltps xmm5, xmm4
	movsd xmm5, xmm3
	andps xmm4, xmm5
	andnps xmm5, xmm1
	orps xmm5, xmm4
	movaps xmm1, xmm2
	cmpltps xmm1, xmm5
	movaps xmm3, xmm5
	cmpltps xmm3, xmm2
	movsd xmm3, xmm1
	andps xmm2, xmm3
	andnps xmm3, xmm5
	orps xmm3, xmm2
	movups xmmword ptr [rbp - 128], xmm3
	test r14d, r14d
	jle .L108028
	mov edx, r14d
	mov rax, rdx
	dec rax
	je .L108038
	mov esi, edx
	and esi, 2147483646
	xor ecx, ecx
	xorps xmm1, xmm1
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L107f70:
	movsd xmm2, qword ptr [r15 + 8*rcx]
	movaps xmm3, xmm2
	shufps xmm3, xmm2, 225
	mulps xmm3, xmm1
	movaps xmm4, xmm2
	addps xmm4, xmm3
	subps xmm2, xmm3
	shufps xmm2, xmm4, 1
	shufps xmm2, xmm4, 226
	mulps xmm2, xmm0
	movlps qword ptr [rbp + 8*rcx - 720], xmm2
	movsd xmm2, qword ptr [r15 + 8*rcx + 8]
	movaps xmm3, xmm2
	shufps xmm3, xmm2, 225
	mulps xmm3, xmm1
	movaps xmm4, xmm2
	addps xmm4, xmm3
	subps xmm2, xmm3
	shufps xmm2, xmm4, 1
	shufps xmm2, xmm4, 226
	mulps xmm2, xmm0
	movlps qword ptr [rbp + 8*rcx - 712], xmm2
	add rcx, 2
	cmp rsi, rcx
	jne .L107f70
	test dl, 1
	je .L108006
.L107fd7:
	movsd xmm1, qword ptr [r15 + 8*rcx]
	movaps xmm2, xmm1
	shufps xmm2, xmm1, 225
	xorps xmm3, xmm3
	mulps xmm3, xmm2
	movaps xmm2, xmm1
	addps xmm2, xmm3
	subps xmm1, xmm3
	shufps xmm1, xmm2, 1
	shufps xmm1, xmm2, 226
	mulps xmm0, xmm1
	movlps qword ptr [rbp + 8*rcx - 720], xmm0
.L108006:
	movups xmm3, xmmword ptr [rbp - 716]
	shufps xmm3, xmm3, 0
	cmp r14d, 1
	setne r13b
	je .L108030
	cmp r14d, 2
	jne .L108041
	mov ecx, 1
	jmp .L108091
.L108028:
	xor r13d, r13d
	jmp .L1080b3
.L108030:
	xor r13d, r13d
	.byte 0xe9,0x7b,0x00,0x00,0x00
.L108038:
	xor ecx, ecx
	test dl, 1
	jne .L107fd7
	jmp .L108006
.L108041:
	mov rdx, rax
	and rdx, -2
	neg rdx
	mov ecx, 1
.L108050:
	movss xmm0, dword ptr [rbp + 8*rcx - 716]
	movss xmm1, dword ptr [rbp + 8*rcx - 708]
	movaps xmm2, xmm0
	minss xmm2, xmm3
	shufps xmm3, xmm3, 85
	maxss xmm0, xmm3
	movaps xmm3, xmm1
	minss xmm3, xmm2
	maxss xmm1, xmm0
	unpcklps xmm3, xmm1
	lea rsi, [rdx + rcx]
	add rsi, 2
	add rcx, 2
	cmp rsi, 1
	jne .L108050
.L108091:
	test al, 1
	je .L1080b3
	movss xmm0, dword ptr [rbp + 8*rcx - 716]
	movaps xmm1, xmm0
	minss xmm1, xmm3
	shufps xmm3, xmm3, 85
	maxss xmm0, xmm3
	unpcklps xmm1, xmm0
	movaps xmm3, xmm1
.L1080b3:
	movaps xmm2, xmm3
	shufps xmm2, xmm3, 85
	xorps xmm0, xmm0
	ucomiss xmm0, xmm2
	jae .L1085c2
	ucomiss xmm3, xmm6
	jae .L1085c2
	ucomiss xmm0, xmm3
	ja .L1080fc
	movss xmm0, dword ptr [rip + int_16c700]
	addss xmm0, xmm3
	cvttss2si eax, xmm0
	cvttps2dq xmm1, xmm0
	cvtdq2ps xmm1, xmm1
	xor ecx, ecx
	ucomiss xmm1, xmm0
	seta cl
	sub eax, ecx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
.L1080fc:
	ucomiss xmm2, xmm6
	movaps xmm1, xmm6
	ja .L10812c
	movss xmm4, dword ptr [rip + int_16c700]
	addss xmm4, xmm2
	cvttss2si eax, xmm4
	cvttps2dq xmm1, xmm4
	cvtdq2ps xmm1, xmm1
	xor ecx, ecx
	ucomiss xmm1, xmm4
	seta cl
	sub eax, ecx
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
.L10812c:
	ucomiss xmm1, xmm0
	jbe .L1085c2
	movaps xmmword ptr [rbp - 160], xmm2
	movaps xmmword ptr [rbp - 176], xmm3
	movss dword ptr [rbp - 44], xmm8
	movss dword ptr [rbp - 64], xmm7
	movss dword ptr [rbp - 80], xmm6
	lea rdi, [rbp - 720]
	mov esi, r14d
	movaps xmmword ptr [rbp - 208], xmm0
	movaps xmmword ptr [rbp - 192], xmm1
	call build_polygon_edge_points
	mov r12d, eax
	cmp eax, 3
	jl .L108591
	call can_queue_overlay_drawing
	test al, al
	je .L108591
	xorps xmm1, xmm1
	movups xmmword ptr [rbp - 96], xmm1
	movups xmmword ptr [rbp - 108], xmm1
	xorps xmm2, xmm2
	mov eax, r14d
	xorps xmm7, xmm7
	xorps xmm4, xmm4
	xorps xmm5, xmm5
	xorps xmm0, xmm0
	xorps xmm3, xmm3
	test r14d, r14d
	jle .L10853d
	lea rcx, [rax - 1]
	mov edx, eax
	and edx, 2147483646
	mov rsi, rcx
	and rsi, -2
	neg rsi
	xor edi, edi
	movaps xmm6, xmmword ptr [rip + block_16c1e0]
	xorps xmm7, xmm7
	xorps xmm3, xmm3
	jmp .L1082be
	.byte 0x0f,0x1f,0x40,0x00
.L1081e0:
	movaps xmm2, xmm9
	mulss xmm2, xmm5
	movaps xmm0, xmm8
	addss xmm0, xmm2
	movaps xmm1, xmm8
	mulss xmm1, xmm5
	movaps xmm3, xmm1
	subss xmm3, xmm9
	addss xmm1, xmm9
	movaps xmm4, xmm8
	subss xmm4, xmm2
	unpcklps xmm1, xmm4
	unpcklps xmm0, xmm13
	movaps xmm2, xmm12
	unpcklps xmm2, xmm3
	movlhps xmm2, xmm2
	movaps xmm3, xmm0
	movlhps xmm3, xmm0
	mulps xmm3, xmm2
	movaps xmm2, xmm3
	cmpltps xmm2, xmmword ptr [rip + block_16c010]
	xorps xmm4, xmm4
	cmpltps xmm4, xmm3
	movsd xmm4, xmm2
	andpd xmm4, xmm3
	movss xmm0, xmm12
	movlhps xmm1, xmm1
	movlhps xmm0, xmm0
	mulps xmm1, xmm0
	movaps xmm2, xmm1
	cmpltps xmm2, xmm4
	movaps xmm3, xmm4
	cmpltps xmm3, xmm1
	movsd xmm3, xmm2
	andps xmm1, xmm3
	andnps xmm3, xmm4
	orps xmm3, xmm1
	addps xmm9, xmm8
	subps xmm11, xmm8
	shufps xmm9, xmm11, 80
	shufps xmm9, xmm9, 216
	mulps xmm9, xmm0
	movaps xmm1, xmm9
	cmpltps xmm1, xmm3
	movaps xmm7, xmm3
	cmpltps xmm7, xmm9
	movsd xmm7, xmm1
	pslld xmm7, 31
	psrad xmm7, 31
	andps xmm9, xmm7
	andnps xmm7, xmm3
	orps xmm7, xmm9
	movaps xmm0, xmm14
	movaps xmm1, xmm10
	movaps xmm3, xmm8
.L1082b5:
	cmp rdi, rax
	je .L10851b
.L1082be:
	movsd xmm8, qword ptr [r15 + 8*rdi]
	inc rdi
	lea r8d, [rdi + rdi]
	cmp rdi, rax
	mov r9d, 0
	cmovne r9, r8
	movsd xmm9, qword ptr [r15 + 4*r9]
	subps xmm9, xmm8
	ucomiss xmm9, xmm5
	jne .L1082fb
	jp .L1082fb
	movaps xmm8, xmm9
	shufps xmm8, xmm9, 85
	ucomiss xmm8, xmm5
	jne .L1082fb
	jnp .L1082b5
.L1082fb:
	xor r8d, r8d
	ucomiss xmm5, xmm9
	seta r8b
	movaps xmm10, xmm9
	xorps xmm10, xmm6
	movd xmm8, r8d
	pshufd xmm8, xmm8, 80
	pslld xmm8, 31
	psrad xmm8, 31
	andps xmm10, xmm8
	andnps xmm8, xmm9
	orps xmm8, xmm10
	movaps xmm9, xmm8
	mulps xmm9, xmm8
	shufps xmm9, xmm9, 85
	movaps xmm10, xmm8
	mulss xmm10, xmm8
	addss xmm10, xmm9
	xorps xmm9, xmm9
	sqrtss xmm9, xmm10
	shufps xmm9, xmm9, 0
	divps xmm8, xmm9
	movaps xmm9, xmm8
	shufps xmm9, xmm8, 85
	movaps xmm10, xmm8
	mulss xmm10, xmm8
	movss xmm4, dword ptr [rbp - 64]
	mulss xmm10, xmm4
	movaps xmm11, xmm9
	mulss xmm11, xmm9
	movss xmm2, dword ptr [rbp - 80]
	mulss xmm11, xmm2
	mulss xmm11, xmm2
	mulss xmm10, xmm4
	addss xmm10, xmm11
	sqrtss xmm12, xmm10
	movss xmm13, dword ptr [rbp - 44]
	divss xmm13, xmm12
	movaps xmm15, xmm9
	xorps xmm15, xmm6
	movaps xmm11, xmm8
	shufps xmm11, xmm8, 0
	movaps xmm10, xmm12
	unpcklps xmm10, xmm13
	movaps xmm14, xmm8
	movss xmm14, xmm15
	xor r8d, r8d
	test rcx, rcx
	je .L108434
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1083e0:
	movsd xmm2, qword ptr [r15 + 8*r8]
	movaps xmm4, xmm14
	mulps xmm4, xmm2
	shufps xmm4, xmm4, 225
	mulps xmm2, xmm11
	addps xmm2, xmm4
	mulps xmm2, xmm10
	movlps qword ptr [rbp + 8*r8 - 1232], xmm2
	movsd xmm2, qword ptr [r15 + 8*r8 + 8]
	movaps xmm4, xmm14
	mulps xmm4, xmm2
	shufps xmm4, xmm4, 225
	mulps xmm2, xmm11
	addps xmm2, xmm4
	mulps xmm2, xmm10
	movlps qword ptr [rbp + 8*r8 - 1224], xmm2
	add r8, 2
	cmp rdx, r8
	jne .L1083e0
.L108434:
	test al, 1
	je .L10845c
	movsd xmm15, qword ptr [r15 + 8*r8]
	mulps xmm14, xmm15
	shufps xmm14, xmm14, 225
	mulps xmm15, xmm11
	addps xmm15, xmm14
	mulps xmm15, xmm10
	movlps qword ptr [rbp + 8*r8 - 1232], xmm15
.L10845c:
	movups xmm15, xmmword ptr [rbp - 1228]
	shufps xmm15, xmm15, 0
	cmp r14d, 1
	je .L1084f3
	mov r8d, 1
	cmp r14d, 2
	je .L1084cb
	nop
.L108480:
	movss xmm14, dword ptr [rbp + 8*r8 - 1228]
	movss xmm2, dword ptr [rbp + 8*r8 - 1220]
	movaps xmm4, xmm14
	minss xmm4, xmm15
	shufps xmm15, xmm15, 85
	maxss xmm14, xmm15
	movaps xmm15, xmm2
	minss xmm15, xmm4
	maxss xmm2, xmm14
	unpcklps xmm15, xmm2
	lea r9, [rsi + r8]
	add r9, 2
	add r8, 2
	cmp r9, 1
	jne .L108480
.L1084cb:
	test cl, 1
	je .L1084f3
	movss xmm2, dword ptr [rbp + 8*r8 - 1228]
	movaps xmm4, xmm2
	minss xmm4, xmm15
	shufps xmm15, xmm15, 85
	maxss xmm2, xmm15
	unpcklps xmm4, xmm2
	movaps xmm15, xmm4
.L1084f3:
	ucomiss xmm1, xmm5
	movaps xmm14, xmm15
	shufps xmm14, xmm15, 85
	subss xmm14, xmm15
	jne .L10850c
	jnp .L1081e0
.L10850c:
	ucomiss xmm0, xmm14
	jbe .L1082b5
	jmp .L1081e0
.L10851b:
	movaps xmm5, xmm3
	shufps xmm5, xmm3, 85
	movss dword ptr [rbp - 108], xmm5
	movlps qword ptr [rbp - 104], xmm1
	movups xmmword ptr [rbp - 96], xmm7
	movaps xmm4, xmm7
	shufps xmm4, xmm7, 85
	shufps xmm7, xmm7, 255
	xorps xmm2, xmm2
.L10853d:
	movss dword ptr [rbp - 112], xmm3
	ucomiss xmm1, xmm2
	jbe .L108591
	ucomiss xmm5, xmm2
	jne .L10854e
	jnp .L108591
.L10854e:
	movaps xmm2, xmmword ptr [rbp - 160]
	subss xmm2, dword ptr [rbp - 176]
	mulss xmm2, dword ptr [rip + overlay_int_16c8f0]
	ucomiss xmm2, xmm0
	jbe .L108591
	test r14d, r14d
	jle .L10864e
	movaps xmm2, xmmword ptr [rip + block_16c1e0]
	xorps xmm2, xmm5
	shufps xmm3, xmm3, 0
	unpcklps xmm2, xmm5
	cmp r14d, 1
	jne .L1085d4
	xor ecx, ecx
	jmp .L10862c
.L108591:
	movaps xmm1, xmmword ptr [rbp - 208]
	movaps xmm0, xmmword ptr [rbp - 192]
	movlhps xmm0, xmm1
	shufps xmm0, xmm1, 226
	lea rdi, [rbp - 720]
	lea rcx, [rbp - 144]
	mov esi, r14d
	mov edx, r12d
.L1085ba:
	mov r8d, ebx
	call fill_polygon_in_bands
.L1085c2:
	add rsp, 1192
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1085d4:
	mov edx, eax
	and edx, 2147483646
	xor ecx, ecx
	.byte 0x66,0x90
.L1085e0:
	movsd xmm5, qword ptr [r15 + 8*rcx]
	movaps xmm6, xmm2
	mulps xmm6, xmm5
	shufps xmm6, xmm6, 225
	mulps xmm5, xmm3
	addps xmm5, xmm6
	mulps xmm5, xmm1
	movlps qword ptr [rbp + 8*rcx - 720], xmm5
	movsd xmm5, qword ptr [r15 + 8*rcx + 8]
	movaps xmm6, xmm2
	mulps xmm6, xmm5
	shufps xmm6, xmm6, 225
	mulps xmm5, xmm3
	addps xmm5, xmm6
	mulps xmm5, xmm1
	movlps qword ptr [rbp + 8*rcx - 712], xmm5
	add rcx, 2
	cmp rdx, rcx
	jne .L1085e0
.L10862c:
	test al, 1
	je .L10864e
	movsd xmm5, qword ptr [r15 + 8*rcx]
	mulps xmm2, xmm5
	shufps xmm2, xmm2, 225
	mulps xmm3, xmm5
	addps xmm3, xmm2
	mulps xmm1, xmm3
	movlps qword ptr [rbp + 8*rcx - 720], xmm1
.L10864e:
	movups xmm1, xmmword ptr [rbp - 716]
	shufps xmm1, xmm1, 0
	test r13b, r13b
	je .L1086f3
	dec rax
	cmp r14d, 2
	jne .L108672
	mov ecx, 1
	jmp .L1086d1
.L108672:
	mov rdx, rax
	and rdx, -2
	neg rdx
	mov ecx, 1
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L108690:
	movss xmm5, dword ptr [rbp + 8*rcx - 716]
	movss xmm2, dword ptr [rbp + 8*rcx - 708]
	movaps xmm3, xmm5
	minss xmm3, xmm1
	shufps xmm1, xmm1, 85
	maxss xmm5, xmm1
	movaps xmm1, xmm2
	minss xmm1, xmm3
	maxss xmm2, xmm5
	unpcklps xmm1, xmm2
	lea rsi, [rdx + rcx]
	add rsi, 2
	add rcx, 2
	cmp rsi, 1
	jne .L108690
.L1086d1:
	test al, 1
	je .L1086f3
	movss xmm3, dword ptr [rbp + 8*rcx - 716]
	movaps xmm2, xmm3
	minss xmm2, xmm1
	shufps xmm1, xmm1, 85
	maxss xmm3, xmm1
	unpcklps xmm2, xmm3
	movaps xmm1, xmm2
.L1086f3:
	movaps xmm0, xmm1
	maxss xmm0, xmm4
	shufps xmm1, xmm1, 85
	minss xmm1, xmm7
	ucomiss xmm0, xmm1
	jae .L1085c2
	lea r15, [rbp - 720]
	mov rdi, r15
	mov esi, r14d
	movaps xmmword ptr [rbp - 80], xmm1
	movaps xmmword ptr [rbp - 64], xmm0
	call build_polygon_edge_points
	movaps xmm0, xmmword ptr [rbp - 64]
	unpcklps xmm0, xmmword ptr [rbp - 80]
	lea rcx, [rbp - 112]
	mov rdi, r15
	mov esi, r14d
	mov edx, eax
	jmp .L1085ba
	.byte 0x66,0x90
	.size draw_filled_polygon, . - draw_filled_polygon
.endif

// Checks four corner points and draws the shape as polygon or rectangle.
.ifndef FROM_C_draw_filled_quad
	.section .text.draw_filled_quad,"ax",@progbits
	.globl draw_filled_quad
	.type draw_filled_quad,@function
draw_filled_quad:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 104
	ucomiss xmm0, dword ptr [rip + int_16c81c]
	jb .L108930
	movss xmm5, dword ptr [rip + int_16c820]
	ucomiss xmm5, xmm0
	jb .L108930
	ucomiss xmm1, dword ptr [rip + int_16c81c]
	jb .L108930
	ucomiss xmm5, xmm1
	jb .L108930
	ucomiss xmm2, dword ptr [rip + int_16c81c]
	jb .L108930
	ucomiss xmm5, xmm2
	jb .L108930
	ucomiss xmm3, dword ptr [rip + int_16c81c]
	jb .L108930
	ucomiss xmm5, xmm3
	jb .L108930
	ucomiss xmm4, dword ptr [rip + int_16c81c]
	jb .L108930
	ucomiss xmm5, xmm4
	jb .L108930
	mov ebx, edi
	movaps xmmword ptr [rbp - 80], xmm0
	movss dword ptr [rbp - 12], xmm4
	movaps xmmword ptr [rbp - 48], xmm2
	movaps xmmword ptr [rbp - 64], xmm1
	movaps xmmword ptr [rbp - 32], xmm3
	call get_screen_size
	movss xmm9, dword ptr [rbp - 12]
	movaps xmm0, xmmword ptr [rbp - 80]
	movq xmm2, rax
	xorps xmm1, xmm1
	punpckldq xmm2, xmm1
	movdqa xmm1, xmmword ptr [rip + overlay_block_16be70]
	por xmm2, xmm1
	subpd xmm2, xmm1
	cvtpd2ps xmm4, xmm2
	movapd xmm12, xmm4
	unpcklpd xmm12, xmm4
	movaps xmm1, xmmword ptr [rbp - 48]
	unpcklps xmm1, xmmword ptr [rbp - 32]
	unpcklps xmm0, xmmword ptr [rbp - 64]
	movlhps xmm0, xmm1
	mulps xmm0, xmm12
	movaps xmm2, xmm0
	unpckhpd xmm2, xmm0
	movaps xmm5, xmm2
	subss xmm5, xmm0
	movaps xmm1, xmm0
	shufps xmm1, xmm0, 85
	movaps xmm8, xmm0
	shufps xmm8, xmm0, 255
	subss xmm8, xmm1
	movaps xmm3, xmm8
	mulss xmm3, xmm8
	movaps xmm6, xmm5
	mulss xmm6, xmm5
	addss xmm6, xmm3
	sqrtss xmm7, xmm6
	xorps xmm3, xmm3
	ucomiss xmm3, xmm7
	jae .L108930
	mov edi, ebx
	movapd xmm6, xmm4
	shufps xmm6, xmm4, 85
	mulss xmm9, xmm6
	movss xmm3, dword ptr [rip + int_16c594]
	maxss xmm3, xmm9
	movss xmm10, dword ptr [rip + int_16c700]
	mulss xmm3, xmm10
	movaps xmm9, xmmword ptr [rip + block_16c1e0]
	xorps xmm9, xmm8
	movaps xmm11, xmm9
	maxss xmm11, xmm8
	ucomiss xmm10, xmm11
	jbe .L1088e6
	minss xmm0, xmm2
	divss xmm0, xmm4
	subss xmm1, xmm3
	divss xmm1, xmm6
	movaps xmm2, xmmword ptr [rip + block_16c1e0]
	xorps xmm2, xmm5
	maxss xmm2, xmm5
	divss xmm2, xmm4
	addss xmm3, xmm3
	divss xmm3, xmm6
	xorps xmm4, xmm4
	add rsp, 104
	pop rbx
	pop rbp
	jmp queue_rectangle_draw
.L1088e6:
	unpcklps xmm9, xmm5
	shufps xmm7, xmm7, 0
	shufps xmm3, xmm3, 0
	movlhps xmm9, xmm9
	divps xmm9, xmm7
	mulps xmm9, xmm3
	movaps xmm1, xmm0
	addps xmm1, xmm9
	divps xmm1, xmm12
	movaps xmmword ptr [rbp - 112], xmm1
	subps xmm0, xmm9
	divps xmm0, xmm12
	shufps xmm0, xmm0, 78
	movaps xmmword ptr [rbp - 96], xmm0
	lea rax, [rbp - 112]
	mov edx, edi
	mov rdi, rax
	mov esi, 4
	call inside_107e70
.L108930:
	add rsp, 104
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_filled_quad, . - draw_filled_quad
.endif

// Builds the offset point list of a polygon outline.
.ifndef FROM_C_build_polygon_edge_points
	.section .text.build_polygon_edge_points,"ax",@progbits
	.globl build_polygon_edge_points
	.type build_polygon_edge_points,@function
build_polygon_edge_points:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 536
	movss dword ptr [rbp - 44], xmm1
	mov ebx, esi
	mov r14, rdi
	xor r15d, r15d
	mov r12d, esi
	mov eax, 0
	test esi, esi
	jle .L108a3d
	movss xmm6, dword ptr [rip + int_16c700]
	addss xmm6, xmm0
	xor edx, edx
	xor eax, eax
	jmp .L10899f
.L108983:
	xor edx, edx
.L108985:
	inc eax
	movsxd rdx, edx
	movss dword ptr [rbp + 4*rdx - 308], xmm1
.L108993:
	mov rdx, rcx
	cmp rcx, r12
	je .L108a3d
.L10899f:
	movss xmm2, dword ptr [r14 + 8*rdx + 4]
	lea rcx, [rdx + 1]
	cmp rcx, r12
	mov esi, 0
	cmovne rsi, rcx
	movss xmm3, dword ptr [r14 + 8*rsi + 4]
	movaps xmm1, xmm2
	cmpleps xmm1, xmm6
	movaps xmm4, xmm3
	cmpnleps xmm4, xmm6
	xorps xmm4, xmm1
	movd edi, xmm4
	test dil, 1
	jne .L108993
	movss xmm1, dword ptr [r14 + 8*rsi]
	movss xmm4, dword ptr [r14 + 8*rdx]
	movaps xmm5, xmm6
	subss xmm5, xmm2
	subss xmm1, xmm4
	mulss xmm1, xmm5
	subss xmm3, xmm2
	divss xmm1, xmm3
	addss xmm1, xmm4
	mov edx, eax
	test eax, eax
	jle .L108985
	mov edx, eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L108a10:
	movss xmm2, dword ptr [rbp + 4*rdx - 312]
	ucomiss xmm2, xmm1
	jbe .L108985
	movss dword ptr [rbp + 4*rdx - 308], xmm2
	dec rdx
	lea rsi, [rdx + 1]
	cmp rsi, 1
	ja .L108a10
	jmp .L108983
.L108a3d:
	mov dword ptr [rbp - 52], eax
	addss xmm0, dword ptr [rip + int_16c594]
	movss xmm6, dword ptr [rip + int_16c700]
	addss xmm6, xmm0
	movss xmm1, dword ptr [rbp - 44]
	ucomiss xmm1, xmm6
	jbe .L108bf3
	xor r15d, r15d
	movaps xmm7, xmmword ptr [rip + block_16c1e0]
	movss xmm8, dword ptr [rip + int_16c700]
	lea r13, [rbp - 568]
	jmp .L108adf
	.byte 0x66,0x90
.L108a80:
	mov dword ptr [rbp - 312], 0
	cmp dword ptr [rbp - 52], 0
	je .L108ac1
.L108a90:
	inc r15d
	mov edx, 260
	lea rdi, [rbp - 308]
	mov rsi, r13
	movss dword ptr [rbp - 48], xmm0
	call memcpy_import
	movss xmm8, dword ptr [rip + int_16c700]
	movaps xmm7, xmmword ptr [rip + block_16c1e0]
	movss xmm0, dword ptr [rbp - 48]
.L108ac1:
	addss xmm0, dword ptr [rip + int_16c594]
	movaps xmm6, xmm0
	addss xmm6, xmm8
	movss xmm1, dword ptr [rbp - 44]
	ucomiss xmm1, xmm6
	jbe .L108bf3
.L108adf:
	test ebx, ebx
	jle .L108a80
	xor edx, edx
	xor eax, eax
	jmp .L108b05
.L108ae9:
	xor edx, edx
.L108aeb:
	inc eax
	movsxd rdx, edx
	movss dword ptr [rbp + 4*rdx - 568], xmm1
.L108af9:
	mov rdx, rcx
	cmp rcx, r12
	je .L108ba0
.L108b05:
	movss xmm2, dword ptr [r14 + 8*rdx + 4]
	lea rcx, [rdx + 1]
	cmp rcx, r12
	mov esi, 0
	cmovne rsi, rcx
	movss xmm3, dword ptr [r14 + 8*rsi + 4]
	movaps xmm1, xmm2
	cmpleps xmm1, xmm6
	movaps xmm4, xmm3
	cmpnleps xmm4, xmm6
	xorps xmm4, xmm1
	movd edi, xmm4
	test dil, 1
	jne .L108af9
	movss xmm1, dword ptr [r14 + 8*rsi]
	movss xmm4, dword ptr [r14 + 8*rdx]
	movaps xmm5, xmm6
	subss xmm5, xmm2
	subss xmm1, xmm4
	mulss xmm1, xmm5
	subss xmm3, xmm2
	divss xmm1, xmm3
	addss xmm1, xmm4
	mov edx, eax
	test eax, eax
	jle .L108aeb
	mov edx, eax
	nop dword ptr [rax]
.L108b70:
	movss xmm2, dword ptr [rbp + 4*rdx - 572]
	ucomiss xmm2, xmm1
	jbe .L108aeb
	movss dword ptr [rbp + 4*rdx - 568], xmm2
	dec rdx
	lea rsi, [rdx + 1]
	cmp rsi, 1
	ja .L108b70
	jmp .L108ae9
	nop dword ptr [rax]
.L108ba0:
	mov dword ptr [rbp - 312], eax
	cmp eax, dword ptr [rbp - 52]
	jne .L108a90
	test eax, eax
	jle .L108ac1
	mov eax, eax
	xor ecx, ecx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L108bc0:
	movss xmm2, dword ptr [rbp + 4*rcx - 568]
	subss xmm2, dword ptr [rbp + 4*rcx - 308]
	movaps xmm1, xmm2
	xorps xmm1, xmm7
	maxss xmm1, xmm2
	ucomiss xmm1, xmm8
	jae .L108a90
	inc rcx
	cmp rax, rcx
	jne .L108bc0
	jmp .L108ac1
.L108bf3:
	mov eax, r15d
	add rsp, 536
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size build_polygon_edge_points, . - build_polygon_edge_points
.endif

// Cuts a polygon into horizontal bands and fills each.
.ifndef FROM_C_fill_polygon_in_bands
	.section .text.fill_polygon_in_bands,"ax",@progbits
	.globl fill_polygon_in_bands
	.type fill_polygon_in_bands,@function
fill_polygon_in_bands:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 600
	mov dword ptr [rbp - 44], r8d
	mov qword ptr [rbp - 56], rcx
	movsxd rax, edx
	imul rax, rax, 715827883
	mov rcx, rax
	sar rcx, 34
	shr rax, 63
	add eax, ecx
	inc eax
	cvtsi2ss xmm8, eax
	mov r15d, esi
	mov r12, rdi
	movaps xmm9, xmm0
	addss xmm9, xmm8
	movaps xmm7, xmm0
	shufps xmm7, xmm0, 85
	mov ebx, esi
	test esi, esi
	jle .L108d4d
	movaps xmm1, xmm9
	cmpltss xmm1, xmm7
	movaps xmm2, xmm7
	subss xmm2, xmm0
	movaps xmm3, xmm1
	andps xmm3, xmm8
	andnps xmm1, xmm2
	orps xmm1, xmm3
	mulss xmm1, dword ptr [rip + int_16c700]
	addss xmm1, xmm0
	xor edx, edx
	xor eax, eax
	jmp .L108cb5
.L108c99:
	xor edx, edx
.L108c9b:
	inc eax
	movsxd rdx, edx
	movss dword ptr [rbp + 4*rdx - 372], xmm2
.L108ca9:
	mov rdx, rcx
	cmp rcx, rbx
	je .L108d4f
.L108cb5:
	movss xmm3, dword ptr [r12 + 8*rdx + 4]
	lea rcx, [rdx + 1]
	cmp rcx, rbx
	mov esi, 0
	cmovne rsi, rcx
	movss xmm4, dword ptr [r12 + 8*rsi + 4]
	movaps xmm2, xmm3
	cmpleps xmm2, xmm1
	movaps xmm5, xmm4
	cmpnleps xmm5, xmm1
	xorps xmm5, xmm2
	movd edi, xmm5
	test dil, 1
	jne .L108ca9
	movss xmm2, dword ptr [r12 + 8*rsi]
	movss xmm5, dword ptr [r12 + 8*rdx]
	movaps xmm6, xmm1
	subss xmm6, xmm3
	subss xmm2, xmm5
	mulss xmm2, xmm6
	subss xmm4, xmm3
	divss xmm2, xmm4
	addss xmm2, xmm5
	mov edx, eax
	test eax, eax
	jle .L108c9b
	mov edx, eax
	nop dword ptr [rax]
.L108d20:
	movss xmm3, dword ptr [rbp + 4*rdx - 376]
	ucomiss xmm3, xmm2
	jbe .L108c9b
	movss dword ptr [rbp + 4*rdx - 372], xmm3
	dec rdx
	lea rsi, [rdx + 1]
	cmp rsi, 1
	ja .L108d20
	jmp .L108c99
.L108d4d:
	xor eax, eax
.L108d4f:
	ucomiss xmm7, xmm9
	mov dword ptr [rbp - 116], eax
	jbe .L108f47
	movss xmm10, dword ptr [rip + int_16c700]
	xor r14d, r14d
	movaps xmm11, xmmword ptr [rip + block_16c1e0]
	lea r13, [rbp - 372]
	movaps xmmword ptr [rbp - 96], xmm7
	movaps xmmword ptr [rbp - 80], xmm8
	.byte 0xe9,0x7d,0x00,0x00,0x00
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L108d90:
	mov dword ptr [rbp - 376], 0
	cmp dword ptr [rbp - 116], 0
	je .L108f3f
.L108da4:
	mov rdi, r13
	mov rsi, qword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 44]
	movaps xmmword ptr [rbp - 112], xmm9
	movss dword ptr [rbp - 48], xmm1
	call emit_polygon_band
	mov edx, 260
	mov rdi, r13
	lea rsi, [rbp - 632]
	call memcpy_import
	movss xmm1, dword ptr [rbp - 48]
	movaps xmm11, xmmword ptr [rip + block_16c1e0]
	movss xmm10, dword ptr [rip + int_16c700]
	movaps xmm9, xmmword ptr [rbp - 112]
	movaps xmm8, xmmword ptr [rbp - 80]
	movaps xmm7, xmmword ptr [rbp - 96]
.L108df5:
	ucomiss xmm7, xmm9
	movaps xmm0, xmm1
	jbe .L108f4a
	movaps xmm1, xmm9
	addss xmm9, xmm8
	movaps xmm12, xmm9
	minss xmm12, xmm7
	addss xmm12, xmm1
	mulss xmm12, xmm10
	test r15d, r15d
	jle .L108d90
	xor edx, edx
	xor eax, eax
	jmp .L108e49
.L108e2d:
	xor edx, edx
.L108e2f:
	inc eax
	movsxd rdx, edx
	movss dword ptr [rbp + 4*rdx - 632], xmm2
.L108e3d:
	mov rdx, rcx
	cmp rcx, rbx
	je .L108ef0
.L108e49:
	movss xmm3, dword ptr [r12 + 8*rdx + 4]
	lea rcx, [rdx + 1]
	cmp rcx, rbx
	mov rsi, rcx
	cmove rsi, r14
	movss xmm4, dword ptr [r12 + 8*rsi + 4]
	movaps xmm2, xmm3
	cmpleps xmm2, xmm12
	movaps xmm5, xmm4
	cmpnleps xmm5, xmm12
	xorps xmm5, xmm2
	movd edi, xmm5
	test dil, 1
	jne .L108e3d
	movss xmm2, dword ptr [r12 + 8*rsi]
	movss xmm5, dword ptr [r12 + 8*rdx]
	movaps xmm6, xmm12
	subss xmm6, xmm3
	subss xmm2, xmm5
	mulss xmm2, xmm6
	subss xmm4, xmm3
	divss xmm2, xmm4
	addss xmm2, xmm5
	mov edx, eax
	test eax, eax
	jle .L108e2f
	mov edx, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L108ec0:
	movss xmm3, dword ptr [rbp + 4*rdx - 636]
	ucomiss xmm3, xmm2
	jbe .L108e2f
	movss dword ptr [rbp + 4*rdx - 632], xmm3
	dec rdx
	lea rsi, [rdx + 1]
	cmp rsi, 1
	ja .L108ec0
	jmp .L108e2d
	nop dword ptr [rax]
.L108ef0:
	mov dword ptr [rbp - 376], eax
	cmp eax, dword ptr [rbp - 116]
	jne .L108da4
	test eax, eax
	jle .L108f3f
	mov eax, eax
	xor ecx, ecx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L108f10:
	movss xmm3, dword ptr [rbp + 4*rcx - 632]
	subss xmm3, dword ptr [rbp + 4*rcx - 372]
	movaps xmm2, xmm3
	xorps xmm2, xmm11
	maxss xmm2, xmm3
	ucomiss xmm2, xmm10
	jae .L108da4
	inc rcx
	cmp rax, rcx
	jne .L108f10
.L108f3f:
	movaps xmm1, xmm0
	jmp .L108df5
.L108f47:
	movaps xmm1, xmm0
.L108f4a:
	lea rdi, [rbp - 372]
	movaps xmm0, xmm1
	movaps xmm1, xmm7
	mov rsi, qword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 44]
	call emit_polygon_band
	add rsp, 600
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size fill_polygon_in_bands, . - fill_polygon_in_bands
.endif

// Draws the rectangles covering one horizontal band of a polygon.
.ifndef FROM_C_emit_polygon_band
	.section .text.emit_polygon_band,"ax",@progbits
	.globl emit_polygon_band
	.type emit_polygon_band,@function
emit_polygon_band:
	mov eax, dword ptr [rdi + 256]
	cmp eax, 2
	jl .L109141
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	movaps xmm3, xmm1
	movaps xmm2, xmm0
	subss xmm3, xmm0
	movss xmm0, dword ptr [rsi + 12]
	addss xmm2, xmm1
	mulss xmm2, dword ptr [rip + int_16c700]
	divss xmm3, xmm0
	divss xmm2, xmm0
	movaps xmm0, xmmword ptr [rip + block_16c1e0]
	movaps xmmword ptr [rbp - 80], xmm2
	xorps xmm0, xmm2
	movaps xmmword ptr [rbp - 64], xmm0
	mov r12d, 1
	movss xmm4, dword ptr [rip + int_16c700]
	movss dword ptr [rbp - 40], xmm3
	mulss xmm3, dword ptr [rip + int_16c744]
	movss dword ptr [rbp - 36], xmm3
	jmp .L10900d
	nop dword ptr [rax]
.L109000:
	add r12, 2
	cmp r12d, eax
	jge .L109135
.L10900d:
	movss xmm1, dword ptr [r15 + 4*r12 - 4]
	movss xmm0, dword ptr [r15 + 4*r12]
	maxss xmm1, dword ptr [r14 + 16]
	minss xmm0, dword ptr [r14 + 24]
	movaps xmm2, xmm0
	subss xmm2, xmm1
	ucomiss xmm4, xmm2
	ja .L109000
	movss xmm3, dword ptr [r14 + 8]
	divss xmm2, xmm3
	addss xmm1, xmm0
	mulss xmm1, xmm4
	divss xmm1, xmm3
	movss xmm4, dword ptr [r14]
	movss xmm3, dword ptr [r14 + 4]
	movaps xmm0, xmm3
	mulss xmm0, dword ptr [rbp - 64]
	movaps xmm5, xmm1
	mulss xmm5, xmm4
	addss xmm5, xmm0
	movaps xmm0, xmm2
	mulss xmm0, dword ptr [rip + int_16c744]
	addss xmm0, xmm5
	movaps xmm5, xmmword ptr [rbp - 80]
	mulss xmm5, xmm4
	mulss xmm1, xmm3
	addss xmm1, xmm5
	xorps xmm3, xmmword ptr [rip + block_16c1e0]
	movss xmm6, dword ptr [rip + int_16c594]
	addss xmm4, xmm6
	divss xmm3, xmm4
	movaps xmm4, xmm3
	mulss xmm4, xmm3
	addss xmm4, xmm6
	sqrtss xmm4, xmm4
	addss xmm4, xmm6
	divss xmm3, xmm4
	movaps xmm4, xmm3
	mulss xmm4, xmm3
	addss xmm4, xmm6
	sqrtss xmm4, xmm4
	addss xmm4, xmm6
	divss xmm3, xmm4
	movaps xmm5, xmm3
	mulss xmm5, xmm3
	movaps xmm4, xmm5
	divss xmm4, dword ptr [rip + int_16c7d8]
	addss xmm4, dword ptr [rip + overlay_int_16ca08]
	mulss xmm4, xmm5
	addss xmm4, dword ptr [rip + int_16c78c]
	mulss xmm4, xmm5
	addss xmm4, dword ptr [rip + overlay_int_16c818]
	mulss xmm4, xmm5
	mulss xmm3, dword ptr [rip + int_16c5f8]
	addss xmm4, xmm6
	mulss xmm4, xmm3
	addss xmm1, dword ptr [rbp - 36]
	movss xmm3, dword ptr [rbp - 40]
	mov edi, ebx
	call queue_rectangle_draw
	movss xmm4, dword ptr [rip + int_16c700]
	mov eax, dword ptr [r15 + 256]
	jmp .L109000
.L109135:
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L109141:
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
	.size emit_polygon_band, . - emit_polygon_band
.endif

// Unsure: when guard statistics change, redraws a small report picture.
.ifndef FROM_C_update_guard_report_picture
	.section .text.update_guard_report_picture,"ax",@progbits
	.globl update_guard_report_picture
	.type update_guard_report_picture,@function
update_guard_report_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 192
	inc qword ptr [rip + overlay_long_47a780]
	call is_inside_guarded_call
	test al, al
	je .L11166c
	mov rbx, qword ptr [rip + overlay_long_47a788]
	lea rdi, [rbp - 64]
	call get_guard_statistics
	cmp rbx, qword ptr [rbp - 64]
	je .L11166c
	lea rbx, [rbp - 64]
	mov rdi, rbx
	call get_guard_statistics
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rip + overlay_long_47a788], rax
	lea rdi, [rip + overlay_data_47a790]
	xor r14d, r14d
	mov edx, 4320
	xor esi, esi
	call memset
	movdqa xmm0, xmmword ptr [rip + block_16b4c0]
	movdqa xmm6, xmmword ptr [rip + overlay_block_16bdb0]
	movdqa xmm7, xmmword ptr [rip + overlay_block_16b340]
	xor r12d, r12d
	jmp .L111342
	nop dword ptr [rax]
.L111130:
	packuswb xmm8, xmm0
	movdqa xmmword ptr [rbp - 96], xmm8
	packuswb xmm7, xmm1
	movdqa xmmword ptr [rbp - 112], xmm7
	mov edi, r14d
	mov esi, 492
	mov rdx, rbx
	call compress_alpha_block
	movdqa xmm2, xmmword ptr [rbp - 144]
	packuswb xmm2, xmmword ptr [rbp - 80]
	movdqa xmm1, xmmword ptr [rbp - 160]
	packuswb xmm1, xmmword ptr [rbp - 128]
	movdqa xmm0, xmm1
	psllw xmm0, 8
	psubw xmm0, xmm1
	movdqa xmm1, xmm2
	psllw xmm1, 8
	psubw xmm1, xmm2
	movdqa xmm2, xmm1
	movdqa xmm3, xmmword ptr [rip + overlay_block_16b2b0]
	pmulhuw xmm2, xmm3
	psubw xmm1, xmm2
	psrlw xmm1, 1
	paddw xmm1, xmm2
	psrlw xmm1, 2
	movdqa xmm2, xmm0
	pmulhuw xmm2, xmm3
	psubw xmm0, xmm2
	psrlw xmm0, 1
	paddw xmm0, xmm2
	psrlw xmm0, 2
	movdqa xmm2, xmmword ptr [rip + block_16b740]
	pand xmm0, xmm2
	pand xmm1, xmm2
	packuswb xmm1, xmm0
	movdqa xmmword ptr [rbp - 64], xmm1
	lea r15d, [r14 + 4]
	mov edi, r15d
	mov esi, 492
	mov rdx, rbx
	call compress_alpha_block
	movdqa xmm2, xmmword ptr [rbp - 208]
	packuswb xmm2, xmmword ptr [rbp - 176]
	movdqa xmm1, xmmword ptr [rbp - 224]
	packuswb xmm1, xmmword ptr [rbp - 192]
	movdqa xmm0, xmm1
	psllw xmm0, 8
	psubw xmm0, xmm1
	movdqa xmm1, xmm2
	psllw xmm1, 8
	psubw xmm1, xmm2
	movdqa xmm2, xmm1
	movdqa xmm3, xmmword ptr [rip + overlay_block_16b2b0]
	pmulhuw xmm2, xmm3
	psubw xmm1, xmm2
	psrlw xmm1, 1
	paddw xmm1, xmm2
	psrlw xmm1, 2
	movdqa xmm2, xmm0
	pmulhuw xmm2, xmm3
	psubw xmm0, xmm2
	psrlw xmm0, 1
	paddw xmm0, xmm2
	psrlw xmm0, 2
	movdqa xmm2, xmmword ptr [rip + block_16b740]
	pand xmm0, xmm2
	pand xmm1, xmm2
	packuswb xmm1, xmm0
	movdqa xmmword ptr [rbp - 64], xmm1
	mov edi, r14d
	mov esi, 496
	mov rdx, rbx
	call compress_alpha_block
	movdqa xmm1, xmmword ptr [rbp - 96]
	movdqa xmm0, xmm1
	psllw xmm0, 8
	psubw xmm0, xmm1
	movdqa xmm2, xmmword ptr [rbp - 112]
	movdqa xmm1, xmm2
	psllw xmm1, 8
	psubw xmm1, xmm2
	movdqa xmm2, xmm1
	movdqa xmm3, xmmword ptr [rip + overlay_block_16b2b0]
	pmulhuw xmm2, xmm3
	psubw xmm1, xmm2
	psrlw xmm1, 1
	paddw xmm1, xmm2
	psrlw xmm1, 2
	movdqa xmm2, xmm0
	pmulhuw xmm2, xmm3
	psubw xmm0, xmm2
	psrlw xmm0, 1
	paddw xmm0, xmm2
	psrlw xmm0, 2
	movdqa xmm2, xmmword ptr [rip + block_16b740]
	pand xmm0, xmm2
	pand xmm1, xmm2
	packuswb xmm1, xmm0
	movdqa xmmword ptr [rbp - 64], xmm1
	mov edi, r15d
	mov esi, 496
	mov rdx, rbx
	call compress_alpha_block
	inc r12d
	add r14d, 16
	cmp r12d, 4
	movdqa xmm0, xmmword ptr [rip + block_16b4c0]
	movdqa xmm6, xmmword ptr [rip + overlay_block_16bdb0]
	movdqa xmm7, xmmword ptr [rip + overlay_block_16b340]
	je .L11156b
.L111342:
	movdqa xmm2, xmm0
	cmp r12d, 2
	jae .L111530
	movdqa xmm3, xmm0
	jae .L111542
.L11135a:
	movdqa xmm5, xmm0
	jae .L111554
.L111364:
	movdqa xmm4, xmm0
	jb .L11136e
.L11136a:
	pxor xmm4, xmm4
.L11136e:
	movdqa xmm13, xmm7
	movdqa xmm15, xmm7
	movdqa xmm14, xmm7
	movdqa xmm1, xmm7
	jb .L1113a2
	movdqa xmm13, xmmword ptr [rip + overlay_block_16b6a0]
	movdqa xmm15, xmmword ptr [rip + overlay_block_16bbb0]
	pxor xmm14, xmm14
	movdqa xmm1, xmmword ptr [rip + block_16b810]
.L1113a2:
	movdqa xmmword ptr [rbp - 80], xmm1
	movdqa xmm9, xmm0
	movdqa xmm11, xmm0
	jb .L1113c1
	movdqa xmm9, xmmword ptr [rip + overlay_block_16c1c0]
	movdqa xmm11, xmm6
.L1113c1:
	movdqa xmm10, xmm0
	jb .L1113d1
	movdqa xmm10, xmmword ptr [rip + block_16b5b0]
.L1113d1:
	movdqa xmm12, xmm0
	movdqa xmm0, xmm7
	movdqa xmm8, xmm7
	movdqa xmm1, xmm7
	jb .L11140b
	movdqa xmm7, xmmword ptr [rip + overlay_block_16c290]
	movdqa xmm12, xmm7
	movdqa xmm0, xmm6
	movdqa xmm8, xmmword ptr [rip + overlay_block_16c1c0]
	movdqa xmm1, xmm7
	movdqa xmm7, xmmword ptr [rip + block_16b5b0]
.L11140b:
	test r12b, 1
	je .L111421
	pxor xmm4, xmm6
	pxor xmm5, xmm6
	pxor xmm3, xmm6
	pxor xmm2, xmm6
.L111421:
	packuswb xmm3, xmm2
	packuswb xmm4, xmm5
	movdqa xmm2, xmm3
	psllw xmm2, 8
	psubw xmm2, xmm3
	movdqa xmm3, xmm4
	psllw xmm3, 8
	psubw xmm3, xmm4
	movdqa xmm4, xmm3
	movdqa xmm5, xmmword ptr [rip + overlay_block_16b2b0]
	pmulhuw xmm4, xmm5
	psubw xmm3, xmm4
	psrlw xmm3, 1
	paddw xmm3, xmm4
	psrlw xmm3, 2
	movdqa xmm4, xmm2
	pmulhuw xmm4, xmm5
	psubw xmm2, xmm4
	psrlw xmm2, 1
	paddw xmm2, xmm4
	psrlw xmm2, 2
	movdqa xmm4, xmmword ptr [rip + block_16b740]
	pand xmm2, xmm4
	pand xmm3, xmm4
	packuswb xmm3, xmm2
	movdqa xmmword ptr [rbp - 64], xmm3
	je .L1114b7
	movdqa xmm2, xmmword ptr [rbp - 80]
	pxor xmm2, xmm6
	movdqa xmmword ptr [rbp - 80], xmm2
	pxor xmm14, xmm6
	pxor xmm15, xmm6
	pxor xmm13, xmm6
.L1114b7:
	je .L1114cd
	pxor xmm12, xmm6
	pxor xmm10, xmm6
	pxor xmm11, xmm6
	pxor xmm9, xmm6
.L1114cd:
	movdqa xmmword ptr [rbp - 224], xmm9
	movdqa xmmword ptr [rbp - 208], xmm10
	movdqa xmmword ptr [rbp - 192], xmm11
	movdqa xmmword ptr [rbp - 176], xmm12
	movdqa xmmword ptr [rbp - 160], xmm13
	movdqa xmmword ptr [rbp - 144], xmm14
	movdqa xmmword ptr [rbp - 128], xmm15
	je .L111130
	pxor xmm7, xmm6
	pxor xmm1, xmm6
	pxor xmm8, xmm6
	pxor xmm0, xmm6
	jmp .L111130
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L111530:
	movdqa xmm2, xmmword ptr [rip + overlay_block_16bbb0]
	movdqa xmm3, xmm0
	jb .L11135a
.L111542:
	movdqa xmm3, xmmword ptr [rip + overlay_block_16b6a0]
	movdqa xmm5, xmm0
	jb .L111364
.L111554:
	movdqa xmm5, xmmword ptr [rip + block_16b810]
	movdqa xmm4, xmm0
	jae .L11136a
	jmp .L11136e
.L11156b:
	mov ebx, 4294967292
	xor r14d, r14d
	xor r15d, r15d
	xor r12d, r12d
	jmp .L111597
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L111580:
	add ebx, 4
	add r12d, 256
	sub r15d, -128
	add r14d, 64
	cmp ebx, 60
	jae .L1115e9
.L111597:
	call get_guard_context
	mov edx, r15d
	and edx, 512
	mov esi, r12d
	and esi, 2048
	mov edi, r14d
	and edi, 192
	mov ecx, r12d
	and ecx, 2147479552
	or ecx, edi
	or ecx, edx
	or ecx, esi
	clflush byte ptr [rcx + rax + 230448]
	mov rdx, qword ptr [rip + long_1fbc98]
	test rdx, rdx
	je .L111580
	lea rdi, [rcx + rax]
	add rdi, 230448
	call rdx
	jmp .L111580
.L1115e9:
	mov ebx, 4294967292
	xor r14d, r14d
	xor r15d, r15d
	xor r12d, r12d
	jmp .L111617
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L111600:
	add ebx, 4
	add r12d, 256
	sub r15d, -128
	add r14d, 64
	cmp ebx, 60
	jae .L111669
.L111617:
	call get_guard_context
	mov edx, r15d
	and edx, 512
	mov esi, r12d
	and esi, 2048
	mov edi, r14d
	and edi, 192
	mov ecx, r12d
	and ecx, 2147479552
	or ecx, edi
	or ecx, edx
	or ecx, esi
	clflush byte ptr [rcx + rax + 230656]
	mov rdx, qword ptr [rip + long_1fbc98]
	test rdx, rdx
	je .L111600
	lea rdi, [rcx + rax]
	add rdi, 230656
	call rdx
	jmp .L111600
.L111669:
	mfence
.L11166c:
	add rsp, 192
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size update_guard_report_picture, . - update_guard_report_picture
.endif

// Unsure: decodes a tag in the text and returns a cached picture for it.
.ifndef FROM_C_find_text_tag_picture
	.section .text.find_text_tag_picture,"ax",@progbits
	.globl find_text_tag_picture
	.type find_text_tag_picture,@function
find_text_tag_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov qword ptr [rbp - 144], rsi
	mov r12, rdi
	mov rax, qword ptr [rdi]
	xorps xmm0, xmm0
	xor r13d, r13d
	lea rbx, [rbp - 96]
	lea r14, [rbp - 128]
	nop
.L1116b0:
	movss dword ptr [rbp - 48], xmm0
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 96], rax
	mov rdi, rbx
	call next_utf8_codepoint
	test eax, eax
	js .L111729
	mov r15d, eax
	mov rdi, r14
	mov esi, eax
	call get_builtin_glyph_metrics
	movss xmm1, dword ptr [rbp - 128]
	movss xmm2, dword ptr [rbp - 48]
	addss xmm1, xmm2
	movaps xmm0, xmm1
	addss xmm0, dword ptr [rip + int_16c7a8]
	addss xmm0, dword ptr [rip + int_16c738]
	ucomiss xmm0, dword ptr [rip + overlay_int_16c630]
	ja .L11172e
	mov byte ptr [rbp + r13 - 208], r15b
	inc r13
	mov rax, qword ptr [rbp - 96]
	movaps xmm0, xmm1
	cmp r13, 48
	jne .L1116b0
	movss dword ptr [rbp - 52], xmm1
	mov qword ptr [rbp - 88], rax
	mov r13d, 48
	jmp .L11173c
.L111729:
	movss xmm2, dword ptr [rbp - 48]
.L11172e:
	test r13d, r13d
	je .L1117c7
	movss dword ptr [rbp - 52], xmm2
.L11173c:
	call is_inside_guarded_call
	test al, al
	.byte 0x0f,0x84,0x7e,0x00,0x00,0x00
	mov qword ptr [rbp - 136], r12
	movsxd r12, r13d
	xor r15d, r15d
	lea r14, [rip + overlay_data_47a790]
	lea rbx, [rbp - 208]
	movss xmm2, dword ptr [rbp - 52]
	jmp .L11177d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L111770:
	add r15, 72
	cmp r15, 4320
	je .L1117ce
.L11177d:
	cmp dword ptr [r15 + r14 + 48], r13d
	jne .L111770
	lea rdi, [r14 + r15]
	mov rsi, rbx
	mov rdx, r12
	call memcmp
	movss xmm2, dword ptr [rbp - 52]
	test eax, eax
	jne .L111770
	movss xmm3, dword ptr [rip + int_16c7a8]
	addss xmm3, xmm2
	mulss xmm3, dword ptr [rip + int_16c9ec]
	divss xmm3, dword ptr [rip + int_16c658]
	lea rcx, [rip + overlay_data_47a790]
	add rcx, r15
	jmp .L111e41
.L1117c7:
	xor eax, eax
	jmp .L111ec7
.L1117ce:
	movss xmm0, dword ptr [rip + int_16c7a8]
	addss xmm0, xmm2
	mulss xmm0, dword ptr [rip + int_16c9ec]
	divss xmm0, dword ptr [rip + int_16c658]
	cvttss2si edx, xmm0
	lea ecx, [rdx + 7]
	lea eax, [rdx + 10]
	test ecx, ecx
	cmovns eax, ecx
	and eax, -4
	xor ecx, ecx
.L1117fe:
	cmp edx, 508
	jle .L1118a8
.L11180a:
	mov r8, r14
	xor edi, edi
	jmp .L111839
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L111820:
	lea r8, [rdi + r14]
	add r8, 72
	add rdi, 72
	cmp rdi, 4320
	je .L1118e4
.L111839:
	cmp dword ptr [r8 + 48], 0
	je .L111820
	cmp dword ptr [r8 + 56], ecx
	jne .L111820
	mov esi, dword ptr [r8 + 60]
	add esi, dword ptr [r8 + 52]
	lea r8d, [rsi + rax]
	cmp r8d, 512
	jg .L111820
	mov r9d, 60
	jmp .L111881
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L111870:
	add r9, 72
	cmp r9, 4380
	je .L1119f5
.L111881:
	cmp dword ptr [r9 + r14 - 12], 0
	je .L111870
	cmp dword ptr [r9 + r14 - 4], ecx
	jne .L111870
	mov r10d, dword ptr [r9 + r14 - 8]
	cmp r10d, r8d
	jge .L111870
	add r10d, dword ptr [r9 + r14]
	cmp r10d, esi
	jle .L111870
	jmp .L111820
.L1118a8:
	mov esi, 60
	jmp .L1118c1
	nop
.L1118b0:
	add rsi, 72
	cmp rsi, 4380
	je .L1119f3
.L1118c1:
	cmp dword ptr [rsi + r14 - 12], 0
	je .L1118b0
	cmp dword ptr [rsi + r14 - 4], ecx
	jne .L1118b0
	mov edi, dword ptr [rsi + r14 - 8]
	cmp edi, eax
	jge .L1118b0
	add edi, dword ptr [rsi + r14]
	jle .L1118b0
	jmp .L11180a
.L1118e4:
	inc ecx
	cmp ecx, 4
	jne .L1117fe
	xor ecx, ecx
	mov rdi, qword ptr [rip + overlay_long_47a780]
	lea r8, [rip + overlay_data_47a790]
.L1118ff:
	cmp edx, 508
	jle .L11199b
.L11190b:
	mov r10, r8
	xor r9d, r9d
	jmp .L11192c
.L111913:
	lea r10, [r9 + r8]
	add r10, 72
	add r9, 72
	cmp r9, 4320
	je .L1119e3
.L11192c:
	cmp dword ptr [r10 + 48], 0
	je .L111913
	cmp dword ptr [r10 + 56], ecx
	jne .L111913
	mov esi, dword ptr [r10 + 60]
	add esi, dword ptr [r10 + 52]
	lea r10d, [rsi + rax]
	cmp r10d, 512
	jg .L111913
	mov r11d, 64
	jmp .L111967
.L111956:
	add r11, 72
	cmp r11, 4384
	je .L1119f5
.L111967:
	cmp dword ptr [r11 + r8 - 16], 0
	je .L111956
	cmp dword ptr [r11 + r8 - 8], ecx
	jne .L111956
	mov ebx, dword ptr [r11 + r8 - 12]
	cmp ebx, r10d
	jge .L111956
	add ebx, dword ptr [r11 + r8 - 4]
	cmp ebx, esi
	jle .L111956
	mov rbx, qword ptr [r11 + r8]
	add rbx, 3
	cmp rbx, rdi
	jb .L111956
	jmp .L111913
.L11199b:
	mov r9d, 64
	jmp .L1119b2
.L1119a3:
	add r9, 72
	xor esi, esi
	cmp r9, 4384
	je .L1119f5
.L1119b2:
	cmp dword ptr [r9 + r8 - 16], 0
	je .L1119a3
	cmp dword ptr [r9 + r8 - 8], ecx
	jne .L1119a3
	mov esi, dword ptr [r9 + r8 - 12]
	cmp esi, eax
	jge .L1119a3
	add esi, dword ptr [r9 + r8 - 4]
	jle .L1119a3
	mov rsi, qword ptr [r9 + r8]
	add rsi, 3
	cmp rsi, rdi
	jb .L1119a3
	jmp .L11190b
.L1119e3:
	inc ecx
	cmp ecx, 4
	jne .L1118ff
	jmp .L111aa0
.L1119f3:
	xor esi, esi
.L1119f5:
	lea edi, [rsi + rax]
	xor r8d, r8d
	lea rdx, [rip + overlay_data_47a790]
	jmp .L111a1d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L111a10:
	add r8, 72
	cmp r8, 4320
	je .L111a4b
.L111a1d:
	cmp dword ptr [r8 + rdx + 48], 0
	je .L111a10
	cmp dword ptr [r8 + rdx + 56], ecx
	jne .L111a10
	mov r9d, dword ptr [r8 + rdx + 52]
	cmp r9d, edi
	jge .L111a10
	add r9d, dword ptr [r8 + rdx + 60]
	cmp esi, r9d
	jge .L111a10
	mov dword ptr [r8 + rdx + 48], 0
	jmp .L111a10
.L111a4b:
	mov r8, qword ptr [rip + overlay_long_47a780]
	xor edi, edi
	xor r15d, r15d
	jmp .L111a71
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L111a60:
	lea r15, [rdx + rdi]
.L111a64:
	add rdi, 72
	cmp rdi, 4320
	je .L111a9b
.L111a71:
	mov r10d, dword ptr [rdi + rdx + 48]
	mov r9, qword ptr [rdi + rdx + 64]
	test r10d, r10d
	je .L111a89
	lea r11, [r9 + 3]
	cmp r11, r8
	jae .L111a64
.L111a89:
	test r10d, r10d
	je .L111aae
	test r15, r15
	je .L111a60
	cmp r9, qword ptr [r15 + 64]
	jb .L111a60
	jmp .L111a64
.L111a9b:
	test r15, r15
	jne .L111ab4
.L111aa0:
	inc qword ptr [rip + overlay_long_47b878]
	xor eax, eax
	jmp .L111ec7
.L111aae:
	add rdx, rdi
	mov r15, rdx
.L111ab4:
	movaps xmmword ptr [rbp - 160], xmm0
	mov dword ptr [r15 + 52], esi
	mov dword ptr [r15 + 56], ecx
	mov dword ptr [r15 + 60], eax
	lea rsi, [rbp - 208]
	mov rdi, r15
	mov rdx, r12
	call memcpy_import
	mov dword ptr [r15 + 48], r13d
	lea rdi, [rip + overlay_data_47b880]
	xor eax, eax
	mov qword ptr [rbp - 48], rax
	mov edx, 18432
	xor esi, esi
	call memset
	cmp dword ptr [r15 + 48], 0
	mov qword ptr [rbp - 80], r15
	jle .L111bfa
	xor ecx, ecx
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	jmp .L111b43
	nop
.L111b10:
	movss xmm0, dword ptr [rbp - 128]
	mulss xmm0, dword ptr [rip + int_16c540]
	cvttss2si eax, xmm0
	mov rcx, qword ptr [rbp - 64]
	add ecx, eax
	mov qword ptr [rbp - 64], rcx
	mov rcx, qword ptr [rbp - 72]
	inc rcx
	mov r15, qword ptr [rbp - 80]
	movsxd rax, dword ptr [r15 + 48]
	cmp rcx, rax
	jge .L111bfa
.L111b43:
	mov qword ptr [rbp - 72], rcx
	movzx r14d, byte ptr [r15 + rcx]
	lea rdi, [rbp - 128]
	mov esi, r14d
	call get_builtin_glyph_metrics
	test r14d, r14d
	je .L111b10
	mov rcx, qword ptr [rbp - 64]
	lea eax, [rcx + 32]
	add ecx, 95
	test eax, eax
	cmovns ecx, eax
	sar ecx, 6
	movsxd rcx, ecx
	mov eax, dword ptr [rbp - 124]
	mov r15d, 384
	sub r15, rcx
	lea rdx, [rip + overlay_data_47b880]
	lea r12, [rcx + rdx]
	add r12, 1536
	xor ebx, ebx
	jmp .L111bb4
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L111ba0:
	inc rbx
	add r12, 384
	cmp rbx, 40
	je .L111b10
.L111bb4:
	test eax, eax
	jle .L111ba0
	cmp dword ptr [rbp - 64], 24543
	jg .L111ba0
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L111bd0:
	mov edi, r14d
	mov esi, r13d
	mov edx, ebx
	call get_builtin_font_pixel
	cmp al, byte ptr [r12 + r13]
	jbe .L111be7
	mov byte ptr [r12 + r13], al
.L111be7:
	inc r13
	movsxd rax, dword ptr [rbp - 124]
	cmp r13, rax
	jge .L111ba0
	cmp r13, r15
	jl .L111bd0
	jmp .L111ba0
.L111bfa:
	mov ebx, dword ptr [r15 + 60]
	lea r12, [rip + overlay_data_47b880]
	jmp .L111c24
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L111c10:
	mov rcx, qword ptr [rbp - 48]
	lea eax, [rcx + 4]
	cmp ecx, 28
	mov qword ptr [rbp - 48], rax
	jae .L111d48
.L111c24:
	test ebx, ebx
	jle .L111c10
	mov rax, qword ptr [rbp - 48]
	lea r14d, [rax + 364]
	xor r13d, r13d
	jmp .L111c67
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L111c40:
	mov edi, dword ptr [r15 + 52]
	add edi, r13d
	mov esi, dword ptr [r15 + 56]
	shl esi, 5
	add esi, r14d
	lea rdx, [rbp - 128]
	call compress_alpha_block
	add r13d, 4
	mov ebx, dword ptr [r15 + 60]
	cmp r13d, ebx
	jge .L111c10
.L111c67:
	xor eax, eax
	mov rbx, qword ptr [rbp - 48]
	jmp .L111d30
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L111c80:
	mov ecx, eax
	shr ecx, 2
	or ecx, ebx
	lea esi, [rcx + 2*rcx]
	shr esi
	lea edx, [rdi + 2*rdi]
	shr edx
	lea r8, [rsi + 2*rsi]
	shl r8, 7
	add r8, r12
	movzx r9d, byte ptr [rdx + r8]
	lea esi, [rdi + 2*rdi]
	inc esi
	shr esi
	movzx r10d, byte ptr [rsi + r8]
	add r10d, r9d
	lea edi, [rdi + 2*rdi]
	add edi, 2
	shr edi
	movzx r8d, byte ptr [rdi + r8]
	lea r9d, [rcx + 2*rcx]
	inc r9d
	shr r9d
	lea r9, [r9 + 2*r9]
	shl r9, 7
	add r9, r12
	movzx r11d, byte ptr [rdx + r9]
	add r11d, r8d
	add r11d, r10d
	movzx r8d, byte ptr [rsi + r9]
	movzx r9d, byte ptr [rdi + r9]
	add r9d, r8d
	lea ecx, [rcx + 2*rcx]
	add ecx, 2
	shr ecx
	lea rcx, [rcx + 2*rcx]
	shl rcx, 7
	add rcx, r12
	movzx edx, byte ptr [rdx + rcx]
	add edx, r9d
	add edx, r11d
	movzx esi, byte ptr [rsi + rcx]
	movzx ecx, byte ptr [rdi + rcx]
	add ecx, esi
	add ecx, edx
	movzx ecx, cx
	imul ecx, ecx, 58255
	shr ecx, 19
.L111d1f:
	mov byte ptr [rbp + rax - 128], cl
	inc rax
	cmp rax, 16
	je .L111c40
.L111d30:
	mov edi, eax
	and edi, 3
	or edi, r13d
	cmp edi, 255
	jbe .L111c80
	xor ecx, ecx
	jmp .L111d1f
.L111d48:
	mov r14d, dword ptr [r15 + 52]
	mov eax, dword ptr [r15 + 56]
	shl eax, 5
	add eax, 364
	mov qword ptr [rbp - 72], rax
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	jmp .L111d84
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L111d70:
	mov rcx, qword ptr [rbp - 64]
	lea eax, [rcx + 4]
	cmp ecx, 28
	mov qword ptr [rbp - 64], rax
	jae .L111e27
.L111d84:
	test ebx, ebx
	jle .L111d70
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 64]
	add eax, ecx
	mov esi, eax
	shr esi, 3
	mov ecx, eax
	and ecx, 16
	shl ecx, 4
	mov edx, eax
	and edx, 32
	shl edx, 5
	and eax, 12
	and esi, 1048568
	mov dword ptr [rbp - 48], esi
	lea r15d, [rcx + 4*rax]
	or r15d, edx
	xor r12d, r12d
	jmp .L111dc9
	nop
.L111dc0:
	add r12d, 4
	cmp r12d, ebx
	jge .L111d70
.L111dc9:
	lea r13d, [r14 + r12]
	call get_guard_context
	lea ecx, [r14 + r12]
	add ecx, 3
	test r13d, r13d
	cmovns ecx, r13d
	sar ecx, 2
	mov edx, ecx
	shl edx, 6
	mov esi, ecx
	and esi, 4
	shl esi, 7
	or esi, r15d
	mov edi, ecx
	and edi, 8
	shl edi, 8
	movzx edx, dl
	or edx, esi
	or edx, edi
	shr ecx, 4
	add ecx, dword ptr [rbp - 48]
	shl ecx, 12
	or ecx, edx
	clflush byte ptr [rax + rcx]
	mov rdx, qword ptr [rip + long_1fbc98]
	test rdx, rdx
	je .L111dc0
	add rax, rcx
	mov rdi, rax
	call rdx
	jmp .L111dc0
.L111e27:
	mfence
	inc qword ptr [rip + overlay_long_47b870]
	movss xmm2, dword ptr [rbp - 52]
	movaps xmm3, xmmword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 80]
.L111e41:
	mov rax, qword ptr [rip + overlay_long_47a780]
	mov qword ptr [rcx + 64], rax
	mov eax, dword ptr [rcx + 52]
	mov ecx, dword ptr [rcx + 56]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	shl ecx, 5
	add ecx, 364
	xorps xmm1, xmm1
	cvtsi2ss xmm1, ecx
	mov rcx, qword ptr [rbp - 144]
	movss dword ptr [rcx], xmm2
	movss xmm2, dword ptr [rip + int_16c700]
	addss xmm2, xmm1
	unpcklps xmm0, xmm2
	movsd xmm2, qword ptr [rip + overlay_long_16b4a0]
	addss xmm1, dword ptr [rip + int_16c9ec]
	unpcklps xmm3, xmm1
	movaps xmm1, xmmword ptr [rip + overlay_block_16bb40]
	cvtsi2ss xmm1, eax
	addps xmm1, xmm3
	movlhps xmm0, xmm1
	mulps xmm0, xmmword ptr [rip + block_16c160]
	movsd qword ptr [rcx + 4], xmm2
	movups xmmword ptr [rcx + 12], xmm0
	mov rax, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [rax], rcx
	mov al, 1
.L111ec7:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size find_text_tag_picture, . - find_text_tag_picture
.endif

// Unsure: counts UTF-8 characters of a tag in limited chunks.
.ifndef FROM_C_count_tag_characters
	.section .text.count_tag_characters,"ax",@progbits
	.globl count_tag_characters
	.type count_tag_characters,@function
count_tag_characters:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r12, rdi
	xor ebx, ebx
	lea r14, [rbp - 56]
	lea r15, [rbp - 84]
	jmp .L111f07
.L111f00:
	test r13d, r13d
	jle .L111f64
.L111f05:
	inc ebx
.L111f07:
	xorps xmm1, xmm1
	xor r13d, r13d
	nop dword ptr [rax]
.L111f10:
	movss dword ptr [rbp - 44], xmm1
	mov qword ptr [rbp - 56], r12
	mov rdi, r14
	call next_utf8_codepoint
	test eax, eax
	js .L111f00
	mov rdi, r15
	mov esi, eax
	call get_builtin_glyph_metrics
	movss xmm1, dword ptr [rbp - 44]
	addss xmm1, dword ptr [rbp - 84]
	movaps xmm0, xmm1
	addss xmm0, dword ptr [rip + int_16c7a8]
	addss xmm0, dword ptr [rip + int_16c738]
	ucomiss xmm0, dword ptr [rip + overlay_int_16c630]
	ja .L111f00
	inc r13
	mov r12, qword ptr [rbp - 56]
	cmp r13, 48
	jne .L111f10
	jmp .L111f05
.L111f64:
	mov eax, ebx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size count_tag_characters, . - count_tag_characters
.endif

// Unsure: computes color or position values for a bar from two limits.
.ifndef FROM_C_compute_gradient_band
	.section .text.compute_gradient_band,"ax",@progbits
	.globl compute_gradient_band
	.type compute_gradient_band,@function
compute_gradient_band:
	push rbp
	mov rbp, rsp
	xor eax, eax
	ucomiss xmm0, xmm1
	seta cl
	movss xmm2, dword ptr [rip + int_16c594]
	jbe .L111fa0
	movaps xmm3, xmm2
	subss xmm3, xmm0
	movaps xmm0, xmm3
.L111fa0:
	movss xmm3, dword ptr [rip + int_16c8a0]
	mulss xmm0, xmm3
	movss xmm4, dword ptr [rip + int_16c700]
	jbe .L111fbd
	subss xmm2, xmm1
	movaps xmm1, xmm2
.L111fbd:
	addss xmm0, xmm4
	mulss xmm1, xmm3
	addss xmm1, xmm4
	mov al, cl
	shl eax, 4
	mov ecx, edi
	shl ecx, 5
	or ecx, eax
	xorps xmm2, xmm2
	cvtsi2ss xmm2, ecx
	test edi, edi
	je .L11200e
	addss xmm2, dword ptr [rip + int_16c7a8]
	movaps xmm3, xmm2
	unpcklps xmm3, xmm0
	addps xmm3, xmmword ptr [rip + overlay_block_16b600]
	movaps xmm0, xmmword ptr [rip + overlay_block_16be50]
	mulps xmm3, xmm0
	unpcklps xmm2, xmm1
	addps xmm2, xmmword ptr [rip + overlay_block_16b6b0]
	mulps xmm2, xmm0
	jmp .L11203c
.L11200e:
	addss xmm0, xmm2
	movss xmm4, dword ptr [rip + overlay_int_16c894]
	mulss xmm0, xmm4
	movaps xmm3, xmmword ptr [rip + overlay_block_16c3b0]
	movss xmm3, xmm0
	addss xmm1, xmm2
	mulss xmm1, xmm4
	movaps xmm2, xmmword ptr [rip + overlay_block_16c110]
	movss xmm2, xmm1
.L11203c:
	movaps xmm0, xmm3
	movaps xmm1, xmm2
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size compute_gradient_band, . - compute_gradient_band
.endif

// Unsure: returns a stored counter of the picture cache.
.ifndef FROM_C_get_tag_picture_counter
	.section .text.get_tag_picture_counter,"ax",@progbits
	.globl get_tag_picture_counter
	.type get_tag_picture_counter,@function
get_tag_picture_counter:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + overlay_long_47b870]
	mov rdx, qword ptr [rip + overlay_long_47b878]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_tag_picture_counter, . - get_tag_picture_counter
.endif

// Clears the report picture globals.
.ifndef FROM_C_reset_guard_report_state
	.section .text.reset_guard_report_state,"ax",@progbits
	.globl reset_guard_report_state
	.type reset_guard_report_state,@function
reset_guard_report_state:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + overlay_data_47a790]
	mov edx, 4320
	xor esi, esi
	call memset
	lea rdi, [rip + overlay_long_47b870]
	mov edx, 16
	xor esi, esi
	call memset
	mov qword ptr [rip + overlay_long_47a780], 0
	mov qword ptr [rip + overlay_long_47a788], 0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_guard_report_state, . - reset_guard_report_state
.endif

// Unsure: forwards to a small memory copy routine.
.ifndef FROM_C_forward_blur_setup_copy
	.section .text.forward_blur_setup_copy,"ax",@progbits
	.globl forward_blur_setup_copy
	.type forward_blur_setup_copy,@function
forward_blur_setup_copy:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp copy_block_for_blur
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_blur_setup_copy, . - forward_blur_setup_copy
.endif

// Stores the allocate and free functions of the blur part.
.ifndef FROM_C_set_blur_allocator
	.section .text.set_blur_allocator,"ax",@progbits
	.globl set_blur_allocator
	.type set_blur_allocator,@function
set_blur_allocator:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + overlay_long_480090], rdi
	mov qword ptr [rip + overlay_long_480098], rsi
	pop rbp
	jmp store_blur_memory_functions
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_blur_allocator, . - set_blur_allocator
.endif

// Takes one of sixteen blurred window slots unless all are used.
.ifndef FROM_C_create_blur_slot
	.section .text.create_blur_slot,"ax",@progbits
	.globl create_blur_slot
	.type create_blur_slot,@function
create_blur_slot:
	mov eax, 4294967295
	cmp qword ptr [rip + overlay_long_480090], 0
	je inside_1126b7
	lea rcx, [rip + overlay_byte_4800a0]
	cmp byte ptr [rip + overlay_byte_4800a0], 0
	je .L11259b
	cmp byte ptr [rip + overlay_byte_480118], 0
	je .L1125a5
	cmp byte ptr [rip + overlay_byte_480190], 0
	je .L1125b6
	cmp byte ptr [rip + overlay_byte_480208], 0
	je .L1125c7
	cmp byte ptr [rip + overlay_byte_480280], 0
	je .L1125d8
	cmp byte ptr [rip + overlay_byte_4802f8], 0
	je .L1125e9
	cmp byte ptr [rip + overlay_byte_480370], 0
	je .L1125f7
	cmp byte ptr [rip + overlay_byte_4803e8], 0
	je .L112605
	cmp byte ptr [rip + overlay_byte_480460], 0
	je .L112613
	cmp byte ptr [rip + overlay_byte_4804d8], 0
	je .L112621
	cmp byte ptr [rip + overlay_byte_480550], 0
	je .L11262f
	cmp byte ptr [rip + overlay_byte_4805c8], 0
	je .L11263d
	cmp byte ptr [rip + overlay_byte_480640], 0
	je .L11264b
	cmp byte ptr [rip + overlay_byte_4806b8], 0
	je .L112659
	cmp byte ptr [rip + overlay_byte_480730], 0
	je .L112667
	cmp byte ptr [rip + overlay_byte_4807a8], 0
	jne inside_1126b7
	lea rdx, [rip + overlay_byte_4807a8]
	mov eax, 15
	jmp init_blur_slot
.L11259b:
	xor eax, eax
	mov rdx, rcx
	jmp init_blur_slot
.L1125a5:
	lea rdx, [rip + overlay_byte_480118]
	mov eax, 1
	jmp init_blur_slot
.L1125b6:
	lea rdx, [rip + overlay_byte_480190]
	mov eax, 2
	jmp init_blur_slot
.L1125c7:
	lea rdx, [rip + overlay_byte_480208]
	mov eax, 3
	jmp init_blur_slot
.L1125d8:
	lea rdx, [rip + overlay_byte_480280]
	mov eax, 4
	jmp init_blur_slot
.L1125e9:
	lea rdx, [rip + overlay_byte_4802f8]
	mov eax, 5
	.byte 0xeb,0x7c
.L1125f7:
	lea rdx, [rip + overlay_byte_480370]
	mov eax, 6
	.byte 0xeb,0x6e
.L112605:
	lea rdx, [rip + overlay_byte_4803e8]
	mov eax, 7
	.byte 0xeb,0x60
.L112613:
	lea rdx, [rip + overlay_byte_480460]
	mov eax, 8
	.byte 0xeb,0x52
.L112621:
	lea rdx, [rip + overlay_byte_4804d8]
	mov eax, 9
	.byte 0xeb,0x44
.L11262f:
	lea rdx, [rip + overlay_byte_480550]
	mov eax, 10
	.byte 0xeb,0x36
.L11263d:
	lea rdx, [rip + overlay_byte_4805c8]
	mov eax, 11
	.byte 0xeb,0x28
.L11264b:
	lea rdx, [rip + overlay_byte_480640]
	mov eax, 12
	.byte 0xeb,0x1a
.L112659:
	lea rdx, [rip + overlay_byte_4806b8]
	mov eax, 13
	.byte 0xeb,0x0c
.L112667:
	lea rdx, [rip + overlay_byte_480730]
	mov eax, 14
	.size create_blur_slot, . - create_blur_slot
.endif

// Clears a new slot, marks it used and gives it a serial number.
.ifndef FROM_C_init_blur_slot
	.section .text.init_blur_slot,"ax",@progbits
	.globl init_blur_slot
	.type init_blur_slot,@function
init_blur_slot:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	movups xmmword ptr [rdx], xmm0
	movups xmmword ptr [rdx + 96], xmm0
	movups xmmword ptr [rdx + 80], xmm0
	movups xmmword ptr [rdx + 64], xmm0
	movups xmmword ptr [rdx + 48], xmm0
	movups xmmword ptr [rdx + 32], xmm0
	movups xmmword ptr [rdx + 16], xmm0
	mov qword ptr [rdx + 112], 0
	mov byte ptr [rdx], 1
	mov edx, dword ptr [rip + overlay_int_480820]
	inc edx
	mov dword ptr [rip + overlay_int_480820], edx
	imul rsi, rax, 120
	mov dword ptr [rsi + rcx + 4], edx
	pop rbp
	.globl inside_1126b7
inside_1126b7:
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size init_blur_slot, . - init_blur_slot
.endif

// Marks a slot for removal or frees it at once.
.ifndef FROM_C_retire_blur_slot
	.section .text.retire_blur_slot,"ax",@progbits
	.globl retire_blur_slot
	.type retire_blur_slot,@function
retire_blur_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp edi, 15
	ja .L11287d
	mov eax, edi
	imul r15, rax, 120
	lea rax, [rip + overlay_byte_4800a0]
	cmp byte ptr [r15 + rax], 0
	je .L11287d
	cmp byte ptr [r15 + rax + 1], 0
	je .L112714
	mov byte ptr [r15 + rax + 2], 1
	mov dword ptr [r15 + rax + 88], 0
	mov dword ptr [r15 + rax + 108], 0
	jmp .L11287d
.L112714:
	lea r14, [r15 + rax]
	add r14, 40
	mov rdi, qword ptr [r15 + rax + 40]
	test rdi, rdi
	je .L1127c6
	lea rax, [rip + overlay_byte_4800a0]
	lea r13, [r15 + rax]
	add r13, 56
	xor r12d, r12d
	jmp .L11275f
	.byte 0x66,0x90
.L112740:
	mov edi, dword ptr [rbx + 20488]
	call release_blur_tile
	mov rdi, rbx
	call qword ptr [rip + overlay_long_480098]
	mov rdi, qword ptr [r14]
.L112757:
	inc r12
	test rdi, rdi
	je .L1127c6
.L11275f:
	movsxd rax, dword ptr [r13]
	movsxd rcx, dword ptr [r13 + 4]
	imul rcx, rax
	movsxd rax, dword ptr [r13 + 12]
	add rax, rcx
	cmp r12, rax
	jge .L1127c0
	mov rbx, qword ptr [rdi + 8*r12]
	test rbx, rbx
	je .L112757
	mov rax, qword ptr [r14 - 32]
	test rax, rax
	je .L112740
	mov ecx, dword ptr [r13 - 28]
	imul ecx, dword ptr [r13 - 32]
	add ecx, dword ptr [r13 - 20]
	test ecx, ecx
	mov edx, 0
	cmovle ecx, edx
	jle .L112740
	xor edx, edx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1127b0:
	cmp qword ptr [rax + 8*rdx], rbx
	je .L112757
	inc rdx
	cmp rcx, rdx
	jne .L1127b0
	jmp .L112740
.L1127c0:
	call qword ptr [rip + overlay_long_480098]
.L1127c6:
	lea rax, [rip + overlay_byte_4800a0]
	lea r12, [rax + r15]
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + 16], xmm0
	movups xmmword ptr [r14], xmm0
	mov rdi, qword ptr [r14 - 32]
	test rdi, rdi
	je .L112848
	add r15, rax
	add r15, 24
	xor r13d, r13d
	jmp .L112808
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L112800:
	inc r13
	test rdi, rdi
	je .L112848
.L112808:
	movsxd rax, dword ptr [r15]
	movsxd rcx, dword ptr [r15 + 4]
	imul rcx, rax
	movsxd rax, dword ptr [r15 + 12]
	add rax, rcx
	cmp r13, rax
	jge .L112842
	mov rbx, qword ptr [rdi + 8*r13]
	test rbx, rbx
	je .L112800
	mov edi, dword ptr [rbx + 20488]
	call release_blur_tile
	mov rdi, rbx
	call qword ptr [rip + overlay_long_480098]
	mov rdi, qword ptr [r14 - 32]
	jmp .L112800
.L112842:
	call qword ptr [rip + overlay_long_480098]
.L112848:
	xorps xmm0, xmm0
	movups xmmword ptr [r12 + 96], xmm0
	movups xmmword ptr [r12 + 80], xmm0
	movups xmmword ptr [r12 + 64], xmm0
	movups xmmword ptr [r12 + 48], xmm0
	movups xmmword ptr [r12 + 32], xmm0
	movups xmmword ptr [r12 + 16], xmm0
	movups xmmword ptr [r12], xmm0
	mov qword ptr [r12 + 112], 0
.L11287d:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size retire_blur_slot, . - retire_blur_slot
.endif

// Releases the tiles and memory of one picture grid of a slot.
.ifndef FROM_C_free_blur_pictures
	.section .text.free_blur_pictures,"ax",@progbits
	.globl free_blur_pictures
	.type free_blur_pictures,@function
free_blur_pictures:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	test rdi, rdi
	je .L1129ad
	mov r14, rdx
	mov r15, rsi
	xor r13d, r13d
	jmp .L1128e5
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1128c0:
	mov edi, dword ptr [r12 + 20488]
	call release_blur_tile
	mov rdi, r12
	call qword ptr [rip + overlay_long_480098]
	mov rdi, qword ptr [rbx]
.L1128d9:
	inc r13
	test rdi, rdi
	je .L1129ad
.L1128e5:
	movsxd rax, dword ptr [rbx + 16]
	movsxd rcx, dword ptr [rbx + 20]
	imul rcx, rax
	movsxd rax, dword ptr [rbx + 28]
	add rax, rcx
	cmp r13, rax
	jge .L1129a7
	mov r12, qword ptr [rdi + 8*r13]
	test r12, r12
	je .L1128d9
	test r15, r15
	je .L112950
	mov rax, qword ptr [r15]
	test rax, rax
	je .L112950
	mov ecx, dword ptr [r15 + 20]
	imul ecx, dword ptr [r15 + 16]
	add ecx, dword ptr [r15 + 28]
	test ecx, ecx
	mov edx, 0
	cmovle ecx, edx
	jle .L112950
	xor edx, edx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L112940:
	cmp qword ptr [rax + 8*rdx], r12
	je .L1128d9
	inc rdx
	cmp rcx, rdx
	jne .L112940
	.byte 0x66,0x90
.L112950:
	test r14, r14
	je .L1128c0
	mov rax, qword ptr [r14]
	test rax, rax
	je .L1128c0
	mov ecx, dword ptr [r14 + 20]
	imul ecx, dword ptr [r14 + 16]
	add ecx, dword ptr [r14 + 28]
	test ecx, ecx
	mov edx, 0
	cmovle ecx, edx
	jle .L1128c0
	xor edx, edx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L112990:
	cmp qword ptr [rax + 8*rdx], r12
	je .L1128d9
	inc rdx
	cmp rcx, rdx
	jne .L112990
	jmp .L1128c0
.L1129a7:
	call qword ptr [rip + overlay_long_480098]
.L1129ad:
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 16], xmm0
	movups xmmword ptr [rbx], xmm0
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size free_blur_pictures, . - free_blur_pictures
.endif

// Gives a used slot a new serial number.
.ifndef FROM_C_touch_blur_slot
	.section .text.touch_blur_slot,"ax",@progbits
	.globl touch_blur_slot
	.type touch_blur_slot,@function
touch_blur_slot:
	push rbp
	mov rbp, rsp
	cmp edi, 15
	ja .L1129fe
	mov eax, edi
	imul rax, rax, 120
	lea rcx, [rip + overlay_byte_4800a0]
	cmp byte ptr [rax + rcx], 0
	je .L1129fe
	mov edx, dword ptr [rip + overlay_int_480820]
	inc edx
	mov dword ptr [rip + overlay_int_480820], edx
	mov dword ptr [rax + rcx + 4], edx
.L1129fe:
	pop rbp
	ret
	.size touch_blur_slot, . - touch_blur_slot
.endif

// Stores a slot's screen rectangle and opacity.
.ifndef FROM_C_set_blur_rectangle
	.section .text.set_blur_rectangle,"ax",@progbits
	.globl set_blur_rectangle
	.type set_blur_rectangle,@function
set_blur_rectangle:
	push rbp
	mov rbp, rsp
	cmp edi, 15
	ja .L112a23
	mov eax, edi
	imul rax, rax, 120
	lea rcx, [rip + overlay_byte_4800a0]
	cmp byte ptr [rax + rcx], 0
	je .L112a23
	cmp byte ptr [rax + rcx + 2], 0
	je .L112a25
.L112a23:
	pop rbp
	ret
.L112a25:
	movss xmm5, dword ptr [rip + int_16c594]
	minss xmm5, xmm4
	xorps xmm6, xmm6
	cmpltss xmm4, xmm6
	andnps xmm4, xmm5
	movss dword ptr [rax + rcx + 92], xmm0
	movss dword ptr [rax + rcx + 96], xmm1
	movss dword ptr [rax + rcx + 100], xmm2
	movss dword ptr [rax + rcx + 104], xmm3
	movss dword ptr [rax + rcx + 108], xmm4
	cmp qword ptr [rax + rcx + 40], 0
	je .L112a6a
	movss dword ptr [rax + rcx + 88], xmm4
	pop rbp
	ret
.L112a6a:
	lea rdx, [rax + rcx]
	add rdx, 92
	mov esi, dword ptr [rdx + 16]
	mov dword ptr [rax + rcx + 88], esi
	movups xmm0, xmmword ptr [rdx]
	movups xmmword ptr [rax + rcx + 72], xmm0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_blur_rectangle, . - set_blur_rectangle
.endif

// Downscales and blurs the area behind a window into tiles for a slot.
.ifndef FROM_C_update_blurred_window
	.section .text.update_blurred_window,"ax",@progbits
	.globl update_blurred_window
	.type update_blurred_window,@function
update_blurred_window:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 3736
	mov dword ptr [rbp - 48], ecx
	mov dword ptr [rbp - 44], edx
	mov qword ptr [rbp - 160], rsi
	cmp edi, 15
	ja .L1137c9
	mov qword ptr [rbp - 152], r9
	mov dword ptr [rbp - 116], edi
	mov eax, edi
	imul rax, rax, 120
	lea rdi, [rip + overlay_byte_4800a0]
	cmp byte ptr [rax + rdi], 0
	je .L1137c9
	mov qword ptr [rbp - 144], rax
	xor eax, eax
	cmp r8d, dword ptr [rbp - 44]
	jl .L1137cb
	cmp dword ptr [rbp - 48], 0
	jle .L1137cb
	cmp dword ptr [rbp - 44], 0
	jle .L1137cb
	cmp qword ptr [rbp - 160], 0
	je .L1137cb
	mov rdx, qword ptr [rbp - 144]
	cmp byte ptr [rdx + rdi + 1], 0
	jne .L1137cb
	lea rax, [rdi + rdx]
	lea rcx, [rdx + rdi]
	inc rcx
	mov rsi, qword ptr [rbp - 160]
	mov qword ptr [rbp - 352], rsi
	mov esi, dword ptr [rbp - 44]
	mov dword ptr [rbp - 344], esi
	mov esi, dword ptr [rbp - 48]
	mov dword ptr [rbp - 340], esi
	mov dword ptr [rbp - 336], r8d
	mov qword ptr [rbp - 104], rcx
	mov byte ptr [rcx], 1
	lea rcx, [rdx + rdi + 40]
	mov qword ptr [rbp - 136], rcx
	mov rcx, qword ptr [rdx + rdi + 40]
	add rdx, rdi
	add rdx, 8
	mov qword ptr [rbp - 112], rdx
	xor r10d, r10d
	xor edx, edx
	jmp .L112b97
	.byte 0x66,0x90
.L112b80:
	lea rdi, [rip + overlay_byte_4800a0]
.L112b87:
	add rdx, 240
	cmp rdx, 1920
	je .L112bf2
.L112b97:
	lea rsi, [rdi + rdx]
	cmp rsi, rax
	je .L112bbd
	cmp byte ptr [rdx + rdi], 0
	je .L112bbd
	mov r9, rdi
	xor edi, edi
	cmp qword ptr [rdx + r9 + 40], 0
	setne dil
	shl edi, 5
	add r10d, dword ptr [rdi + rsi + 32]
.L112bbd:
	lea rdi, [rsi + 120]
	cmp rdi, rax
	je .L112b80
	cmp byte ptr [rsi + 120], 0
	lea rdi, [rip + overlay_byte_4800a0]
	je .L112b87
	xor esi, esi
	cmp qword ptr [rdx + rdi + 160], 0
	setne sil
	shl esi, 5
	add rsi, rdx
	add r10d, dword ptr [rsi + rdi + 152]
	jmp .L112b87
.L112bf2:
	mov qword ptr [rbp - 288], r10
	test rcx, rcx
	mov rax, qword ptr [rbp - 136]
	cmove rax, qword ptr [rbp - 112]
	mov qword ptr [rbp - 296], rax
	mov qword ptr [rip + overlay_block_480868], 0
	movsxd rax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 80], rax
	movsxd rax, dword ptr [rbp - 48]
	mov qword ptr [rbp - 224], rax
	movsxd rcx, r8d
	mov rax, qword ptr [rbp - 160]
	lea rdx, [rax + 16]
	mov qword ptr [rbp - 392], rdx
	lea rdx, [4*rcx]
	mov qword ptr [rbp - 216], rdx
	add rax, 4
	mov qword ptr [rbp - 368], rax
	mov qword ptr [rbp - 376], rcx
	lea rax, [8*rcx]
	mov qword ptr [rbp - 400], rax
	xor eax, eax
	jmp .L112ca5
.L112c76:
	mov dword ptr [rbp - 232], r15d
	lea rsi, [rip + overlay_byte_4800a0]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L112c90:
	mov rax, qword ptr [rbp - 384]
	add rax, 4
	cmp rax, 28
	je .L1137a0
.L112ca5:
	mov qword ptr [rbp - 384], rax
	lea rcx, [rip + overlay_data_1bcb80]
	mov edx, dword ptr [rax + rcx]
	mov ecx, edx
	imul ecx, dword ptr [rbp - 44]
	lea eax, [rcx + 7]
	add ecx, 14
	test eax, eax
	cmovns ecx, eax
	sar ecx, 3
	mov dword ptr [rbp - 332], ecx
	mov dword ptr [rbp - 264], edx
	imul edx, dword ptr [rbp - 48]
	lea eax, [rdx + 7]
	add edx, 14
	test eax, eax
	cmovns edx, eax
	sar edx, 3
	mov dword ptr [rbp - 328], edx
	lea eax, [rcx + 125]
	cdqe
	imul rax, rax, -2113396605
	shr rax, 32
	lea r14d, [rax + rcx]
	add r14d, 125
	mov eax, r14d
	shr eax, 31
	sar r14d, 6
	add r14d, eax
	lea eax, [rdx + 125]
	cdqe
	imul rax, rax, -2113396605
	shr rax, 32
	lea esi, [rax + rdx]
	add esi, 125
	mov eax, esi
	shr eax, 31
	sar esi, 6
	add esi, eax
	mov qword ptr [rbp - 256], 0
	mov qword ptr [rbp - 72], rcx
	mov dword ptr [rbp - 248], ecx
	mov qword ptr [rbp - 64], rdx
	mov dword ptr [rbp - 244], edx
	mov dword ptr [rbp - 240], r14d
	mov dword ptr [rbp - 236], esi
	mov qword ptr [rbp - 232], 0
	mov qword ptr [rbp - 56], rsi
	mov eax, esi
	imul eax, r14d
	mov r15d, 0
	test eax, eax
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 168], r14
	jle .L113017
	movsxd r10, dword ptr [rbp - 64]
	mov eax, eax
	mov qword ptr [rbp - 192], rax
	movsxd rax, dword ptr [rbp - 72]
	mov qword ptr [rbp - 184], rax
	xor r15d, r15d
	xor ecx, ecx
	jmp .L112ddd
.L112dac:
	mov r11b, 1
	nop
.L112db0:
	mov byte ptr [rbp + rcx - 1072], r11b
	movzx eax, r11b
	mov r15, qword ptr [rbp - 176]
	add r15d, eax
	inc rcx
	cmp rcx, qword ptr [rbp - 192]
	mov r14, qword ptr [rbp - 168]
	je .L113010
.L112ddd:
	mov eax, ecx
	cdq
	idiv r14d
	mov r8d, edx
	movsxd rdi, eax
	lea rax, [rdi + rdi]
	shl rdi, 7
	sub rdi, rax
	mov rax, rdi
	imul rax, qword ptr [rbp - 224]
	mov rdx, rax
	or rdx, r10
	shr rdx, 32
	je .L112e20
	cqo
	idiv r10
	mov rsi, rax
	jmp .L112e27
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L112e20:
	xor edx, edx
	div dword ptr [rbp - 64]
	mov esi, eax
.L112e27:
	add rdi, 126
	imul rdi, qword ptr [rbp - 224]
	mov rax, rdi
	or rax, r10
	shr rax, 32
	mov qword ptr [rbp - 176], r15
	je .L112e60
	mov rax, rdi
	cqo
	idiv r10
	mov rdi, rax
	jmp .L112e69
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L112e60:
	mov eax, edi
	xor edx, edx
	div dword ptr [rbp - 64]
	mov edi, eax
.L112e69:
	xor r11d, r11d
	cmp esi, dword ptr [rbp - 48]
	jge .L112db0
	cmp esi, edi
	jg .L112db0
	mov r8d, r8d
	lea rax, [r8 + r8]
	shl r8, 7
	sub r8, rax
	lea rax, [r8 + 126]
	imul rax, qword ptr [rbp - 80]
	mov rdx, rax
	mov r11, qword ptr [rbp - 184]
	or rdx, r11
	shr rdx, 32
	je .L112eb1
	cqo
	idiv r11
	mov r9, rax
	jmp .L112eb9
.L112eb1:
	xor edx, edx
	div dword ptr [rbp - 72]
	mov r9d, eax
.L112eb9:
	imul r8, qword ptr [rbp - 80]
	mov rax, r8
	or rax, r11
	shr rax, 32
	je .L112ed4
	mov rax, r8
	cqo
	idiv r11
	jmp .L112edc
.L112ed4:
	mov eax, r8d
	xor edx, edx
	div dword ptr [rbp - 72]
.L112edc:
	cmp eax, r9d
	setle r8b
	cmp eax, dword ptr [rbp - 44]
	setl dl
	and dl, r8b
	movsxd rbx, eax
	movsxd r8, r9d
	movsxd rsi, esi
	movsxd rdi, edi
	mov rax, rbx
	not rax
	add rax, qword ptr [rbp - 80]
	cmp rbx, r8
	mov r9, r8
	cmovg r9, rbx
	sub r9, rbx
	cmp rax, r9
	cmovb r9, rax
	inc r9
	mov r14, r9
	and r14, -8
	lea r15, [rbx + r14]
	mov r12, qword ptr [rbp - 216]
	imul r12, rsi
	lea r13, [r12 + 4*rbx]
	add r13, qword ptr [rbp - 392]
	add r12, qword ptr [rbp - 160]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L112f50:
	test dl, dl
	je .L112fdf
	xor r11d, r11d
	mov rax, rbx
	cmp r9, 8
	jb .L112fc0
	pxor xmm0, xmm0
	xor eax, eax
	pxor xmm1, xmm1
	.byte 0x66,0x90
.L112f70:
	movdqu xmm2, xmmword ptr [r13 + 4*rax - 16]
	por xmm0, xmm2
	movdqu xmm2, xmmword ptr [r13 + 4*rax]
	por xmm1, xmm2
	add rax, 8
	cmp r14, rax
	jne .L112f70
	por xmm1, xmm0
	pshufd xmm0, xmm1, 238
	por xmm0, xmm1
	pshufd xmm1, xmm0, 85
	por xmm1, xmm0
	movd r11d, xmm1
	mov rax, r15
	cmp r9, r14
	je .L112fd2
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L112fc0:
	or r11d, dword ptr [r12 + 4*rax]
	cmp rax, r8
	jge .L112fd2
	inc rax
	cmp rax, qword ptr [rbp - 80]
	jl .L112fc0
.L112fd2:
	cmp r11d, 16777215
	ja .L112dac
.L112fdf:
	xor r11d, r11d
	cmp rsi, rdi
	jge .L112db0
	inc rsi
	mov rax, qword ptr [rbp - 216]
	add r13, rax
	add r12, rax
	cmp rsi, qword ptr [rbp - 224]
	jl .L112f50
	jmp .L112db0
	nop dword ptr [rax]
.L113010:
	mov dword ptr [rbp - 232], r15d
.L113017:
	mov rax, qword ptr [rbp - 288]
	add eax, r15d
	cmp eax, 56
	jle .L11302b
	call start_blur_pool
.L11302b:
	call load_missing_blur_pages
	mov rdi, qword ptr [rbp - 96]
	cmp edi, 600
	lea rsi, [rip + overlay_byte_4800a0]
	jg .L112c90
	sub eax, dword ptr [rbp - 288]
	movsxd r11, eax
	imul rax, r11, 715827883
	mov rcx, rax
	shr rcx, 63
	shr rax, 32
	add eax, ecx
	mov rdx, qword ptr [rbp - 56]
	lea ecx, [rdx + 3]
	add edx, 6
	test ecx, ecx
	cmovns edx, ecx
	sar edx, 2
	lea ecx, [r14 + 3]
	lea r8d, [r14 + 6]
	test ecx, ecx
	cmovns r8d, ecx
	sar r8d, 2
	imul edx, r8d
	cmp eax, edx
	mov qword ptr [rbp - 280], rdx
	cmovle eax, edx
	mov ecx, r11d
	shr ecx, 31
	add ecx, r11d
	sar ecx
	cmp eax, ecx
	cmovge eax, ecx
	sub r11d, eax
	lea eax, [rcx + 4*rcx]
	lea edx, [r15 + 2*r15]
	cmp eax, edx
	cmovge r11d, ecx
	mov rcx, qword ptr [rbp - 296]
	cmp qword ptr [rcx], 0
	je .L1130e0
	mov rax, qword ptr [rbp - 72]
	cmp dword ptr [rcx + 8], eax
	jne .L1130e0
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [rcx + 12], eax
	sete al
	mov dword ptr [rbp - 84], eax
	jmp .L1130e7
	nop dword ptr [rax]
.L1130e0:
	mov dword ptr [rbp - 84], 0
.L1130e7:
	cmp r15d, r11d
	mov dword ptr [rbp - 260], r8d
	jle .L1136ef
	lea eax, [r14 + 1]
	shr eax, 31
	lea edx, [r14 + rax]
	inc edx
	sar edx
	mov rcx, qword ptr [rbp - 56]
	lea eax, [rcx + 1]
	shr eax, 31
	add eax, ecx
	inc eax
	sar eax
	mov dword ptr [rbp - 88], edx
	imul eax, edx
	lea ecx, [rax - 1]
	cmp ecx, 299
	ja .L112c90
	mov r10d, eax
	lea eax, [r14 - 1]
	mov dword ptr [rbp - 120], eax
	mov rax, qword ptr [rbp - 56]
	dec eax
	mov qword ptr [rbp - 56], rax
	xor ecx, ecx
	xor edi, edi
	jmp .L11316c
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L113150:
	xor eax, eax
.L113152:
	xor edx, edx
	add r8b, al
	mov byte ptr [rbp + rcx - 1376], r8b
	setne dl
	add edi, edx
	inc rcx
	cmp r10, rcx
	je .L1131e0
.L11316c:
	mov eax, ecx
	cdq
	idiv dword ptr [rbp - 88]
	mov esi, eax
	imul esi, r14d
	add esi, edx
	add esi, esi
	mov eax, esi
	cdq
	idiv r14d
	movsxd r9, esi
	movzx r8d, byte ptr [rbp + r9 - 1072]
	cmp edx, dword ptr [rbp - 120]
	jge .L1131c0
	add r8b, byte ptr [rbp + r9 - 1071]
	cmp eax, dword ptr [rbp - 56]
	jge .L113150
	add esi, r14d
	movsxd rax, esi
	add r8b, byte ptr [rbp + rax - 1072]
	movzx eax, byte ptr [rbp + rax - 1071]
	jmp .L113152
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1131c0:
	cmp eax, dword ptr [rbp - 56]
	jge .L113150
	add esi, r14d
	movsxd rax, esi
	add r8b, byte ptr [rbp + rax - 1072]
	jmp .L113150
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1131e0:
	cmp edi, r11d
	lea rsi, [rip + overlay_byte_4800a0]
	jg .L112c90
	mov qword ptr [rbp - 360], r11
	movsxd rax, dword ptr [rbp - 72]
	mov qword ptr [rbp - 464], rax
	xor edx, edx
	mov qword ptr [rbp - 176], r15
	mov qword ptr [rbp - 200], r10
	jmp .L11322c
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L113220:
	inc rdx
	cmp rdx, r10
	je .L11358f
.L11322c:
	mov qword ptr [rbp - 208], rdx
	mov eax, edx
	cdq
	idiv dword ptr [rbp - 88]
	mov r12d, edx
	mov ebx, eax
	cmp qword ptr [rbp - 152], 0
	je .L11324e
	call qword ptr [rbp - 152]
.L11324e:
	imul ebx, r14d
	add r12d, ebx
	add r12d, r12d
	mov rdx, qword ptr [rbp - 208]
	cmp byte ptr [rbp + rdx - 1376], 2
	mov dword ptr [rbp - 268], r12d
	jb .L1134f0
	mov eax, r12d
	cdq
	idiv r14d
	lea ecx, [rax + rax]
	shl eax, 7
	sub eax, ecx
	mov ecx, eax
	or ecx, 1
	mov dword ptr [rbp - 124], ecx
	cmp ecx, dword ptr [rbp - 64]
	jge .L113500
	lea ecx, [rdx + rdx]
	shl edx, 7
	sub edx, ecx
	mov qword ptr [rbp - 432], rdx
	movsxd r8, edx
	movsxd rdx, eax
	lea ecx, [r8 + 249]
	movsxd r10, ecx
	add eax, 249
	cdqe
	mov qword ptr [rbp - 408], rax
	lea rax, [4*rdx + 4]
	imul rax, qword ptr [rbp - 376]
	lea rax, [rax + 4*r8]
	mov rcx, qword ptr [rbp - 368]
	add rax, rcx
	mov qword ptr [rbp - 312], rax
	mov rax, qword ptr [rbp - 216]
	imul rax, rdx
	lea rax, [rax + 4*r8]
	add rax, rcx
	mov qword ptr [rbp - 304], rax
	mov r9d, 1
	xor r12d, r12d
	xor r11d, r11d
	mov qword ptr [rbp - 424], r8
	mov qword ptr [rbp - 416], r10
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L113320:
	mov qword ptr [rbp - 320], rdx
	xor r14d, r14d
	jmp .L113440
	nop
.L113330:
	mov rbx, qword ptr [rbp - 432]
	lea r13d, [rbx + r14]
	lea rdi, [rbp - 352]
	mov qword ptr [rbp - 456], r12
	mov esi, r13d
	mov r12, qword ptr [rbp - 320]
	mov edx, r12d
	mov qword ptr [rbp - 448], r9
	mov qword ptr [rbp - 440], r11
	call average_pixel_region
	mov dword ptr [rbp - 192], eax
	lea r15d, [rbx + r14]
	inc r15d
	lea rbx, [rbp - 352]
	mov rdi, rbx
	mov esi, r15d
	mov edx, r12d
	call average_pixel_region
	mov qword ptr [rbp - 184], rax
	mov rdi, rbx
	mov esi, r13d
	mov r12d, dword ptr [rbp - 124]
	mov edx, r12d
	call average_pixel_region
	mov r13d, eax
	mov rdi, rbx
	mov esi, r15d
	mov edx, r12d
	call average_pixel_region
	mov r11, qword ptr [rbp - 440]
	mov r10, qword ptr [rbp - 416]
	mov r9, qword ptr [rbp - 448]
	mov r8, qword ptr [rbp - 424]
	mov r12, qword ptr [rbp - 456]
.L1133d8:
	mov ebx, dword ptr [rbp - 192]
	movzx edx, bh
	movzx ecx, ah
	mov r15d, ecx
	shr ebx, 24
	shr eax, 24
	sub ebx, eax
	mov rax, qword ptr [rbp - 184]
	movzx edi, ah
	shr eax, 24
	mov ecx, r13d
	movzx esi, ch
	shr ecx, 24
	sub eax, ecx
	sub edx, r15d
	sub edi, esi
	imul edx, edx
	imul ebx, ebx
	add ebx, edx
	imul edi, edi
	imul eax, eax
	add eax, edi
	add eax, ebx
	add r12, rax
	cmp eax, 40
	adc r11, 0
	inc r9
	lea rax, [r8 + r14]
	add rax, 2
	add r14, 2
	add rax, -2
	cmp rax, r10
	jge .L113490
.L113440:
	lea rax, [r8 + r14]
	inc rax
	cmp rax, qword ptr [rbp - 464]
	jge .L113490
	mov rax, qword ptr [rbp - 72]
	cmp eax, dword ptr [rbp - 44]
	jne .L113330
	mov rax, qword ptr [rbp - 304]
	mov ecx, dword ptr [rax + 4*r14 - 4]
	mov dword ptr [rbp - 192], ecx
	mov eax, dword ptr [rax + 4*r14]
	mov qword ptr [rbp - 184], rax
	mov rax, qword ptr [rbp - 312]
	mov r13d, dword ptr [rax + 4*r14 - 4]
	mov eax, dword ptr [rax + 4*r14]
	jmp .L1133d8
	nop
.L113490:
	mov rdx, qword ptr [rbp - 320]
	cmp rdx, qword ptr [rbp - 408]
	jge .L1134ca
	add rdx, 2
	mov ecx, edx
	or ecx, 1
	mov rax, qword ptr [rbp - 400]
	add qword ptr [rbp - 312], rax
	add qword ptr [rbp - 304], rax
	mov dword ptr [rbp - 124], ecx
	cmp ecx, dword ptr [rbp - 64]
	jl .L113320
.L1134ca:
	shl r11, 5
	mov rax, r11
	or rax, r9
	shr rax, 32
	mov r10, qword ptr [rbp - 200]
	je .L11350e
	mov rax, r11
	xor edx, edx
	div r9
	jmp .L113516
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1134f0:
	xor eax, eax
	mov r10, qword ptr [rbp - 200]
	jmp .L11353b
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L113500:
	xor r12d, r12d
	xor eax, eax
	mov r10, qword ptr [rbp - 200]
	jmp .L113524
.L11350e:
	mov eax, r11d
	xor edx, edx
	div r9d
.L113516:
	mov r14, qword ptr [rbp - 168]
	mov r15, qword ptr [rbp - 176]
.L113524:
	imul r12, rax
	imul rax, rax
	imul rax, r12
	shr rax, 10
	mov rdx, qword ptr [rbp - 208]
.L11353b:
	mov qword ptr [rbp + 8*rdx - 3776], rax
	cmp byte ptr [rbp - 84], 0
	je .L113220
	mov rcx, qword ptr [rbp - 296]
	mov rcx, qword ptr [rcx]
	movsxd rdx, dword ptr [rbp - 268]
	mov rcx, qword ptr [rcx + 8*rdx]
	mov rdx, qword ptr [rbp - 208]
	test rcx, rcx
	je .L113220
	cmp dword ptr [rcx + 20492], 2
	jne .L113220
	shr rax
	mov qword ptr [rbp + 8*rdx - 3776], rax
	jmp .L113220
.L11358f:
	mov r8, qword ptr [rip + overlay_block_480868]
	mov r11, qword ptr [rbp - 360]
	jmp .L1135d6
	nop
.L1135a0:
	mov byte ptr [rax], 0
.L1135a3:
	mov byte ptr [rbp + rdi - 1072], 2
	mov eax, ecx
	movzx ecx, byte ptr [rbp + rax - 1376]
	sub r15d, ecx
	inc r15d
	mov byte ptr [rbp + rax - 1376], 0
	inc r8
	mov qword ptr [rip + overlay_block_480868], r8
	cmp r15d, r11d
	jle .L1136dd
.L1135d6:
	mov ecx, 4294967295
	xor edi, edi
	jmp .L1135ea
	nop
.L1135e0:
	mov ecx, edi
.L1135e2:
	inc rdi
	cmp r10, rdi
	je .L113660
.L1135ea:
	movzx esi, byte ptr [rbp + rdi - 1376]
	cmp rsi, 2
	jb .L1135e2
	test ecx, ecx
	js .L1135e0
	mov rax, qword ptr [rbp + 8*rdi - 3776]
	mov edx, 4294967295
	add esi, edx
	mov rdx, rax
	shr rdx, 32
	je .L11361e
	xor edx, edx
	div rsi
	mov rsi, rax
	jmp .L113624
.L11361e:
	xor edx, edx
	div esi
	mov esi, eax
.L113624:
	mov edx, ecx
	mov rax, qword ptr [rbp + 8*rdx - 3776]
	movzx edx, byte ptr [rbp + rdx - 1376]
	mov r9d, 4294967295
	add r9d, edx
	mov rdx, rax
	shr rdx, 32
	je .L113654
	xor edx, edx
	div r9
	cmp rsi, rax
	jb .L1135e0
	jmp .L1135e2
.L113654:
	xor edx, edx
	div r9d
	cmp rsi, rax
	jae .L1135e2
	jmp .L1135e0
.L113660:
	test ecx, ecx
	js .L112c76
	mov eax, ecx
	cdq
	idiv dword ptr [rbp - 88]
	mov esi, eax
	imul esi, r14d
	add esi, edx
	add esi, esi
	mov eax, esi
	cdq
	idiv r14d
	movsxd rdi, esi
	cmp edx, dword ptr [rbp - 120]
	jge .L1136c0
	mov byte ptr [rbp + rdi - 1071], 0
	mov eax, edi
	cdq
	idiv r14d
	cmp eax, dword ptr [rbp - 56]
	jge .L1135a3
	add esi, r14d
	movsxd rax, esi
	mov byte ptr [rbp + rax - 1072], 0
	lea rdx, [rbp - 1071]
	add rax, rdx
	jmp .L1135a0
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1136c0:
	cmp eax, dword ptr [rbp - 56]
	jge .L1135a3
	add esi, r14d
	movsxd rax, esi
	add rax, rbp
	add rax, -1072
	jmp .L1135a0
.L1136dd:
	mov dword ptr [rbp - 232], r15d
	lea rsi, [rip + overlay_byte_4800a0]
	mov rdi, qword ptr [rbp - 96]
.L1136ef:
	xor eax, eax
	cmp dword ptr [rbp - 264], 8
	setne al
	add qword ptr [rip + overlay_data_480860], rax
	mov rax, qword ptr [rbp - 104]
	mov byte ptr [rax], 0
	mov rax, qword ptr [rbp - 144]
	lea r15, [rax + rsi]
	add r15, 2
	cmp byte ptr [rax + rsi + 2], 0
	jne .L1137bd
	mov rax, qword ptr [rbp - 280]
	add eax, edi
	movsxd r14, eax
	shl r14, 3
	mov rdi, r14
	call qword ptr [rip + overlay_long_480090]
	mov qword ptr [rbp - 256], rax
	test rax, rax
	je .L1137dd
	mov rbx, rax
	xor r13d, r13d
	mov rdi, rax
	xor esi, esi
	mov rdx, r14
	call memset
	mov rax, qword ptr [rbp - 104]
	mov byte ptr [rax], 1
	mov r12, qword ptr [rbp - 136]
	cmp qword ptr [r12], 0
	cmove r12, qword ptr [rbp - 112]
	cmp qword ptr [r12], 0
	mov qword ptr [rbp - 80], r15
	je .L1137e6
	mov rax, qword ptr [rbp - 72]
	cmp dword ptr [r12 + 8], eax
	mov rcx, qword ptr [rbp - 96]
	jne .L1137ec
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [r12 + 12], eax
	sete r13b
	jmp .L1137ef
.L1137a0:
	mov rax, qword ptr [rbp - 104]
	mov byte ptr [rax], 0
	mov rax, qword ptr [rbp - 144]
	cmp byte ptr [rax + rsi + 2], 0
	je .L1137c9
	lea r15, [rax + rsi]
	add r15, 2
.L1137bd:
	mov byte ptr [r15], 0
.L1137c1:
	mov edi, dword ptr [rbp - 116]
	call retire_blur_slot
.L1137c9:
	xor eax, eax
.L1137cb:
	add rsp, 3736
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1137dd:
	inc qword ptr [rip + overlay_data_480870]
	jmp .L1137c9
.L1137e6:
	mov rcx, qword ptr [rbp - 96]
	jmp .L1137ef
.L1137ec:
	xor r13d, r13d
.L1137ef:
	movsxd r15, ecx
	mov al, 1
	xor r14d, r14d
	jmp .L11383b
.L1137f9:
	mov rdi, qword ptr [r12]
	mov r8, qword ptr [rdi + 8*r14]
.L113801:
	mov cl, sil
	inc ecx
	lea rdi, [rbp - 352]
	mov esi, edx
	mov edx, eax
	mov r9, qword ptr [rbp - 152]
	call render_blur_tile
	mov qword ptr [rbx + 8*r14], rax
	mov rbx, qword ptr [rbp - 256]
	cmp qword ptr [rbx + 8*r14], 0
	setne al
	mov rcx, qword ptr [rbp - 96]
.L113834:
	inc r14
	test al, 1
	je .L1138a6
.L11383b:
	cmp r14, r15
	jge .L11386c
	movzx esi, byte ptr [rbp + r14 - 1072]
	test sil, sil
	je .L113834
	mov eax, r14d
	cdq
	idiv dword ptr [rbp - 168]
	xor ecx, ecx
	cmp sil, 2
	sete sil
	test r13b, r13b
	jne .L1137f9
	xor r8d, r8d
	jmp .L113801
.L11386c:
	mov rax, qword ptr [rbp - 112]
	cmp qword ptr [rax], 0
	je .L11398c
	test ecx, ecx
	jle .L1138bd
	mov eax, ecx
	cmp ecx, 1
	jne .L1138c2
	xor ecx, ecx
	xor r14d, r14d
.L11388a:
	test al, 1
	je .L11391a
	mov rax, qword ptr [rbx + 8*rcx]
	test rax, rax
	je .L113915
	mov eax, dword ptr [rax + 20488]
	shr eax, 31
	jmp .L113917
.L1138a6:
	mov rax, qword ptr [rbp - 104]
	mov byte ptr [rax], 0
	inc qword ptr [rip + overlay_data_480870]
	mov rbx, qword ptr [rbp - 80]
	jmp .L11399c
.L1138bd:
	xor r14d, r14d
	jmp .L11391a
.L1138c2:
	mov edx, eax
	and edx, 2147483646
	xor ecx, ecx
	xor r14d, r14d
	jmp .L1138f1
.L1138d1:
	mov edi, dword ptr [rdi + 20488]
	shr edi, 31
.L1138da:
	movzx esi, sil
	add r14d, esi
	movzx esi, dil
	add r14d, esi
	add rcx, 2
	cmp rdx, rcx
	je .L11388a
.L1138f1:
	mov rsi, qword ptr [rbx + 8*rcx]
	test rsi, rsi
	je .L113905
	mov esi, dword ptr [rsi + 20488]
	shr esi, 31
	jmp .L113907
.L113905:
	xor esi, esi
.L113907:
	mov rdi, qword ptr [rbx + 8*rcx + 8]
	test rdi, rdi
	jne .L1138d1
	xor edi, edi
	jmp .L1138da
.L113915:
	xor eax, eax
.L113917:
	add r14d, eax
.L11391a:
	xor edi, edi
	call count_free_blur_tiles
	cmp r14d, eax
	mov r12, qword ptr [rbp - 152]
	mov r13, qword ptr [rbp - 280]
	mov r15d, dword ptr [rbp - 260]
	jle .L11398c
	mov dword ptr [rbp - 228], r13d
	test r13d, r13d
	jle .L11398c
	xor r14d, r14d
.L11394a:
	mov eax, r14d
	cdq
	idiv r15d
	lea esi, [4*rdx]
	lea edx, [4*rax]
	lea rdi, [rbp - 352]
	mov ecx, 4
	xor r8d, r8d
	mov r9, r12
	call render_blur_tile
	mov rcx, qword ptr [rbp - 96]
	add ecx, r14d
	movsxd rcx, ecx
	mov qword ptr [rbx + 8*rcx], rax
	inc r14d
	cmp r13d, r14d
	jne .L11394a
.L11398c:
	mov rax, qword ptr [rbp - 104]
	mov byte ptr [rax], 0
	mov rbx, qword ptr [rbp - 80]
	cmp byte ptr [rbx], 0
	je .L1139c4
.L11399c:
	lea rdi, [rbp - 256]
	mov rsi, qword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 136]
	call free_blur_pictures
	cmp byte ptr [rbx], 0
	je .L1137c9
	mov byte ptr [rbx], 0
	jmp .L1137c1
.L1139c4:
	lea rdx, [rbp - 256]
	mov rbx, qword ptr [rbp - 136]
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 112]
	call free_blur_pictures
	movups xmm0, xmmword ptr [rbp - 256]
	movups xmm1, xmmword ptr [rbp - 240]
	movups xmmword ptr [rbx + 16], xmm1
	movups xmmword ptr [rbx], xmm0
	mov rax, qword ptr [rbp - 144]
	lea rcx, [rip + overlay_byte_4800a0]
	mov dword ptr [rax + rcx + 112], 0
	mov al, 1
	jmp .L1137cb
	.size update_blurred_window, . - update_blurred_window
.endif

// Fills one tile with blurred pixels, reusing the previous one where possible.
.ifndef FROM_C_render_blur_tile
	.section .text.render_blur_tile,"ax",@progbits
	.globl render_blur_tile
	.type render_blur_tile,@function
render_blur_tile:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	mov r15, r9
	mov r13d, ecx
	mov r12d, edx
	mov ebx, esi
	mov qword ptr [rbp - 48], rdi
	xor r14d, r14d
	test r8, r8
	je .L113a46
	cmp dword ptr [r8 + 20492], r13d
	cmove r14, r8
.L113a46:
	test r15, r15
	je .L113a4e
	call r15
.L113a4e:
	lea eax, [rbx + rbx]
	shl ebx, 7
	sub ebx, eax
	mov qword ptr [rbp - 208], rbx
	lea eax, [r12 + r12]
	shl r12d, 7
	sub r12d, eax
	mov rdx, qword ptr [rbp - 48]
	mov eax, dword ptr [rdx + 20]
	cmp eax, dword ptr [rdx + 8]
	mov qword ptr [rbp - 200], r14
	mov qword ptr [rbp - 144], r15
	mov qword ptr [rbp - 232], r13
	mov qword ptr [rbp - 136], r12
	jne .L113e02
	mov r11d, r13d
	shl r11d, 7
	mov ecx, r12d
	sub ecx, r13d
	lea esi, [r11 + rcx]
	mov edx, dword ptr [rdx + 12]
	cmp esi, edx
	cmovl edx, esi
	xor r10d, r10d
	test ecx, ecx
	cmovle ecx, r10d
	movaps xmm0, xmmword ptr [rip + overlay_block_186790]
	movaps xmmword ptr [rbp - 112], xmm0
	movdqa xmm0, xmmword ptr [rip + overlay_block_186780]
	movdqa xmmword ptr [rbp - 128], xmm0
	cmp ecx, edx
	jge .L113e12
	mov rsi, qword ptr [rbp - 208]
	sub esi, r13d
	test esi, esi
	cmovg r10d, esi
	add r11d, esi
	cmp r11d, eax
	cmovge r11d, eax
	sub r11d, r10d
	mov r15d, ecx
	mov ebx, edx
	lea r13, [rbp - 336]
	movdqa xmm4, xmmword ptr [rip + overlay_block_16be60]
	movdqa xmm5, xmmword ptr [rip + overlay_block_16c120]
	pxor xmm6, xmm6
	mov r8, qword ptr [rbp - 48]
	movabs r9, -49064778989728563
	mov qword ptr [rbp - 176], r10
	mov qword ptr [rbp - 168], rbx
	jmp .L113b4c
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L113b40:
	inc r15
	cmp r15, rbx
	je .L113e32
.L113b4c:
	movsxd rax, dword ptr [r8 + 16]
	imul rax, r15
	shl rax, 2
	add rax, qword ptr [r8]
	lea r12, [rax + 4*r10]
	cmp r11d, 8
	jl .L113c90
	movaps xmm2, xmmword ptr [rbp - 128]
	movaps xmm1, xmmword ptr [rbp - 112]
	mov rbx, r11
	mov ecx, r11d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L113b80:
	movaps xmmword ptr [rbp - 272], xmm2
	movaps xmmword ptr [rbp - 256], xmm1
	mov r14d, ecx
	mov edx, 32
	mov rdi, r13
	mov rsi, r12
	call memcpy_import
	movdqa xmm5, xmmword ptr [rip + overlay_block_16c120]
	movdqa xmm4, xmmword ptr [rip + overlay_block_16be60]
	movdqa xmm2, xmmword ptr [rbp - 272]
	pxor xmm2, xmmword ptr [rbp - 336]
	movdqa xmm0, xmm2
	pmuludq xmm0, xmm4
	movdqa xmm1, xmm2
	psrlq xmm1, 32
	pmuludq xmm1, xmm5
	paddq xmm1, xmm0
	psllq xmm1, 32
	pmuludq xmm2, xmm5
	movdqa xmm0, xmm2
	paddq xmm0, xmm1
	movdqa xmm2, xmm0
	psrlq xmm2, 32
	pxor xmm2, xmm0
	movdqa xmm3, xmmword ptr [rbp - 256]
	pxor xmm3, xmmword ptr [rbp - 320]
	movdqa xmm0, xmm3
	pmuludq xmm0, xmm4
	movdqa xmm1, xmm3
	psrlq xmm1, 32
	pmuludq xmm1, xmm5
	paddq xmm1, xmm0
	psllq xmm1, 32
	pmuludq xmm3, xmm5
	movdqa xmm0, xmm3
	paddq xmm0, xmm1
	movdqa xmm1, xmm0
	psrlq xmm1, 32
	pxor xmm1, xmm0
	lea ecx, [r14 - 8]
	add r12, 32
	cmp r14d, 15
	ja .L113b80
	movdqa xmmword ptr [rbp - 128], xmm2
	movdqa xmmword ptr [rbp - 112], xmm1
	mov r8, qword ptr [rbp - 48]
	movabs r9, -49064778989728563
	mov r10, qword ptr [rbp - 176]
	mov r11, rbx
	mov rbx, qword ptr [rbp - 168]
	pxor xmm6, xmm6
	test ecx, ecx
	jg .L113c9b
	jmp .L113b40
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L113c90:
	mov ecx, r11d
	test ecx, ecx
	jle .L113b40
.L113c9b:
	mov eax, ecx
	cmp ecx, 4
	jb .L113d75
	lea rdx, [rax - 5]
	mov ecx, 0
	cmp rdx, -4
	jb .L113d77
	mov ecx, eax
	and ecx, 4
	movdqa xmm3, xmmword ptr [rbp - 128]
	movdqa xmm2, xmmword ptr [rbp - 112]
	xor edx, edx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L113cd0:
	movq xmm1, qword ptr [r12 + 4*rdx]
	movq xmm0, qword ptr [r12 + 4*rdx + 8]
	punpckldq xmm1, xmm6
	pxor xmm1, xmm3
	punpckldq xmm0, xmm6
	pxor xmm0, xmm2
	movdqa xmm2, xmm1
	pmuludq xmm2, xmm4
	movdqa xmm3, xmm1
	psrlq xmm3, 32
	pmuludq xmm3, xmm5
	paddq xmm3, xmm2
	psllq xmm3, 32
	pmuludq xmm1, xmm5
	paddq xmm1, xmm3
	movdqa xmm2, xmm0
	pmuludq xmm2, xmm4
	movdqa xmm3, xmm0
	psrlq xmm3, 32
	pmuludq xmm3, xmm5
	paddq xmm3, xmm2
	psllq xmm3, 32
	pmuludq xmm0, xmm5
	paddq xmm0, xmm3
	movdqa xmm3, xmm1
	psrlq xmm3, 32
	movdqa xmm2, xmm0
	psrlq xmm2, 32
	pxor xmm3, xmm1
	pxor xmm2, xmm0
	add rdx, 4
	cmp rcx, rdx
	jne .L113cd0
	movdqa xmmword ptr [rbp - 128], xmm3
	movdqa xmmword ptr [rbp - 112], xmm2
	cmp rcx, rax
	je .L113b40
	jmp .L113d77
.L113d75:
	xor ecx, ecx
.L113d77:
	mov rdx, rcx
	test al, 1
	je .L113d9f
	mov edx, dword ptr [r12 + 4*rcx]
	xor rdx, qword ptr [rbp - 128]
	imul rdx, r9
	mov rsi, rdx
	shr rsi, 32
	xor rsi, rdx
	mov qword ptr [rbp - 128], rsi
	mov rdx, rcx
	or rdx, 1
.L113d9f:
	lea rsi, [rax - 1]
	cmp rcx, rsi
	je .L113b40
	.byte 0x0f,0x1f,0x40,0x00
.L113db0:
	mov ecx, edx
	and ecx, 3
	mov esi, dword ptr [r12 + 4*rdx]
	xor rsi, qword ptr [rbp + 8*rcx - 128]
	imul rsi, r9
	mov rdi, rsi
	shr rdi, 32
	xor rdi, rsi
	mov qword ptr [rbp + 8*rcx - 128], rdi
	lea ecx, [rdx + 1]
	and ecx, 3
	mov esi, dword ptr [r12 + 4*rdx + 4]
	xor rsi, qword ptr [rbp + 8*rcx - 128]
	imul rsi, r9
	mov rdi, rsi
	shr rdi, 32
	xor rdi, rsi
	mov qword ptr [rbp + 8*rcx - 128], rdi
	add rdx, 2
	cmp rax, rdx
	jne .L113db0
	jmp .L113b40
.L113e02:
	test r14, r14
	setne al
	mov dword ptr [rbp - 52], eax
	xor ecx, ecx
	jmp .L113eb2
.L113e12:
	movabs rax, -147194336969185689
	mov edx, 3
	mov ecx, 4
	movabs r9, -49064778989728563
	jmp .L113e62
.L113e32:
	mov rax, qword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 104]
	xor rax, qword ptr [rbp - 128]
	imul rax, r9
	mov r14, qword ptr [rbp - 200]
	mov r15, qword ptr [rbp - 144]
	mov r13, qword ptr [rbp - 232]
	mov r12, qword ptr [rbp - 136]
.L113e62:
	xor rdx, rax
	shr rax, 32
	xor rax, rdx
	imul rax, r9
	xor rcx, rax
	shr rax, 32
	xor rax, rcx
	imul rax, r9
	mov rcx, rax
	shr rcx, 32
	xor rcx, rax
	or rcx, 1
	test r14, r14
	je .L113eab
	mov al, 1
	mov dword ptr [rbp - 52], eax
	cmp qword ptr [r14 + 16384], rcx
	jne .L113eb2
	inc qword ptr [rip + overlay_block_480828]
	jmp .L114418
.L113eab:
	mov dword ptr [rbp - 52], 0
.L113eb2:
	mov qword ptr [rbp - 280], rcx
	lea eax, [4*r13]
	mov qword ptr [rbp - 216], rax
	mov eax, r13d
	shr eax
	mov qword ptr [rbp - 224], rax
	mov eax, r13d
	shr eax, 2
	mov dword ptr [rbp - 176], eax
	xor ebx, ebx
	mov rcx, r14
	mov r14, qword ptr [rbp - 48]
	jmp .L113f53
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L113ef0:
	mov r14, qword ptr [rbp - 200]
	cmp rcx, r14
	mov r15, qword ptr [rbp - 144]
	mov r12, qword ptr [rbp - 136]
	je .L1141a0
.L113f0e:
	mov rax, qword ptr [rbp - 152]
	mov dword ptr [rcx + 4*rax + 16392], ebx
	mov rbx, rax
	mov rsi, rax
	shl rsi, 4
	add rsi, rcx
	lea rdi, [rbp - 128]
	mov r14, rcx
	call encode_bc_texture_block
	mov rcx, r14
	inc qword ptr [rip + overlay_data_480830]
	mov r14, qword ptr [rbp - 48]
.L113f43:
	inc rbx
	cmp rbx, 1024
	je .L114402
.L113f53:
	mov qword ptr [rbp - 288], rcx
	test r15, r15
	je .L113f69
	mov eax, ebx
	and eax, 127
	jne .L113f69
	call r15
.L113f69:
	mov eax, ebx
	and eax, 31
	lea r15d, [4*rax - 1]
	imul r15d, r13d
	add r15d, dword ptr [rbp - 208]
	mov edi, ebx
	shr edi, 3
	and edi, 124
	dec edi
	imul edi, r13d
	add edi, r12d
	mov eax, edi
	or eax, r15d
	mov qword ptr [rbp - 256], rdi
	mov qword ptr [rbp - 152], rbx
	js .L114070
	mov eax, dword ptr [r14 + 20]
	cmp eax, dword ptr [r14 + 8]
	jne .L114070
	mov rcx, qword ptr [rbp - 216]
	add ecx, r15d
	cmp ecx, eax
	jg .L114070
	mov rax, qword ptr [rbp - 216]
	add eax, edi
	mov ecx, dword ptr [r14 + 12]
	cmp eax, ecx
	setle r9b
	movsxd rdx, edi
	movsxd r8, dword ptr [r14 + 16]
	imul rdx, r8
	shl rdx, 2
	add rdx, qword ptr [r14]
	movsxd rsi, r15d
	lea rdx, [rdx + 4*rsi]
	mov qword ptr [rbp - 160], rdx
	cmp r13d, 1
	jne .L114203
	cmp eax, ecx
	jg .L11407a
	mov edx, 16
	lea rdi, [rbp - 128]
	mov rbx, qword ptr [rbp - 160]
	mov rsi, rbx
	call memcpy_import
	movsxd rax, dword ptr [r14 + 16]
	lea rsi, [rbx + 4*rax]
	mov edx, 16
	lea rdi, [rbp - 112]
	call memcpy_import
	movsxd rax, dword ptr [r14 + 16]
	lea rsi, [rbx + 8*rax]
	mov edx, 16
	lea rdi, [rbp - 96]
	call memcpy_import
	movsxd rax, dword ptr [r14 + 16]
	lea rax, [rax + 2*rax]
	lea rsi, [rbx + 4*rax]
	mov edx, 16
	lea rdi, [rbp - 80]
	call memcpy_import
	jmp .L1140af
	.byte 0x0f,0x1f,0x40,0x00
.L114070:
	cmp r13d, 1
	jne .L1141e0
.L11407a:
	xor ebx, ebx
	.byte 0x0f,0x1f,0x40,0x00
.L114080:
	mov esi, ebx
	and esi, 3
	add esi, r15d
	mov edx, ebx
	shr edx, 2
	add edx, edi
	mov rdi, r14
	call average_pixel_region
	mov rdi, qword ptr [rbp - 256]
	mov dword ptr [rbp + 4*rbx - 128], eax
	lea rax, [rbx + 1]
	cmp rbx, 14
	mov rbx, rax
	jbe .L114080
.L1140af:
	mov rax, qword ptr [rbp - 128]
	movabs rcx, -7046029254386353131
	xor rax, rcx
	movabs rdx, -49064778989728563
	imul rax, rdx
	mov rcx, rax
	shr rcx, 32
	xor rcx, qword ptr [rbp - 120]
	xor rcx, rax
	imul rcx, rdx
	mov rax, rcx
	shr rax, 32
	xor rax, qword ptr [rbp - 112]
	xor rax, rcx
	imul rax, rdx
	mov rcx, rax
	shr rcx, 32
	xor rcx, qword ptr [rbp - 104]
	xor rcx, rax
	imul rcx, rdx
	mov rax, rcx
	shr rax, 32
	xor rax, qword ptr [rbp - 96]
	xor rax, rcx
	imul rax, rdx
	mov rcx, rax
	shr rcx, 32
	xor rcx, qword ptr [rbp - 88]
	xor rcx, rax
	imul rcx, rdx
	mov rax, rcx
	shr rax, 32
	xor rax, qword ptr [rbp - 80]
	xor rax, rcx
	imul rax, rdx
	mov rcx, rax
	shr rcx, 32
	xor rcx, qword ptr [rbp - 72]
	xor rcx, rax
	imul rcx, rdx
	mov rbx, rcx
	shr rbx, 32
	xor ebx, ecx
	or ebx, 1
	mov rcx, qword ptr [rbp - 288]
	test rcx, rcx
	je .L113ef0
	mov rax, qword ptr [rbp - 152]
	cmp dword ptr [rcx + 4*rax + 16392], ebx
	jne .L113ef0
	mov r15, qword ptr [rbp - 144]
	mov r12, qword ptr [rbp - 136]
	mov rbx, qword ptr [rbp - 152]
	jmp .L113f43
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1141a0:
	mov edi, 20496
	call qword ptr [rip + overlay_long_480090]
	test rax, rax
	je .L114415
	cmp byte ptr [rbp - 52], 0
	je .L1143d6
	mov edx, 20496
	mov rdi, rax
	mov rsi, r14
	mov r14, rax
	call memcpy_import
	jmp .L1143e8
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1141e0:
	movsxd rax, edi
	movsxd r8, dword ptr [r14 + 16]
	imul rax, r8
	shl rax, 2
	add rax, qword ptr [r14]
	xor r9d, r9d
	movsxd rcx, r15d
	lea rax, [rax + 4*rcx]
	mov qword ptr [rbp - 160], rax
.L114203:
	mov rcx, r8
	mov rax, qword ptr [rbp - 224]
	imul rcx, rax
	mov qword ptr [rbp - 296], rcx
	lea ecx, [r15 + rax]
	mov dword ptr [rbp - 184], ecx
	add eax, edi
	mov dword ptr [rbp - 180], eax
	xor r10d, r10d
	mov qword ptr [rbp - 272], r15
	mov qword ptr [rbp - 304], r8
	mov dword ptr [rbp - 188], r9d
	jmp .L11436e
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L114250:
	lea esi, [r12 + r15]
	mov dword ptr [rbp - 192], esi
	lea r13d, [rbx + rdi]
	mov rdi, r14
	mov edx, r13d
	mov qword ptr [rbp - 168], r10
	call average_pixel_region
	mov r15, r14
	mov r14d, eax
	add r12d, dword ptr [rbp - 184]
	mov rdi, r15
	mov esi, r12d
	mov edx, r13d
	call average_pixel_region
	mov r13d, eax
	add ebx, dword ptr [rbp - 180]
	mov rdi, r15
	mov esi, dword ptr [rbp - 192]
	mov edx, ebx
	call average_pixel_region
	mov r15d, eax
	mov rdi, qword ptr [rbp - 48]
	mov esi, r12d
	mov edx, ebx
	call average_pixel_region
	mov r10, qword ptr [rbp - 168]
	mov r9d, dword ptr [rbp - 188]
	mov r8, qword ptr [rbp - 304]
	mov rdi, qword ptr [rbp - 256]
.L1142d1:
	mov ecx, r14d
	and ecx, 16711935
	mov edx, r13d
	and edx, 16711935
	mov esi, r15d
	and esi, 16711935
	add esi, ecx
	add esi, edx
	mov ecx, eax
	and ecx, 16711935
	add ecx, esi
	add ecx, 131074
	shr r14d, 8
	and r14d, 16711935
	shr r13d, 8
	and r13d, 16711935
	shr r15d, 8
	and r15d, 16711935
	add r15d, r14d
	shr eax, 8
	and eax, 16711935
	add eax, r13d
	add eax, r15d
	shr ecx, 2
	and ecx, 16711935
	shl eax, 6
	add eax, 8388736
	and eax, 4278255360
	or eax, ecx
	mov dword ptr [rbp + 4*r10 - 128], eax
	inc r10
	cmp r10, 16
	mov r13, qword ptr [rbp - 232]
	mov r14, qword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 272]
	je .L1140af
.L11436e:
	mov r12d, r10d
	and r12d, 3
	imul r12d, r13d
	mov eax, dword ptr [rbp - 176]
	add r12d, eax
	mov ebx, r10d
	shr ebx, 2
	imul ebx, r13d
	add ebx, eax
	test r9b, r9b
	je .L114250
	movsxd rax, ebx
	imul rax, r8
	mov rcx, qword ptr [rbp - 160]
	lea rax, [rcx + 4*rax]
	movsxd rcx, r12d
	lea rdx, [rax + 4*rcx]
	mov r14d, dword ptr [rax + 4*rcx]
	mov rcx, qword ptr [rbp - 224]
	mov r13d, dword ptr [rdx + 4*rcx]
	mov rsi, qword ptr [rbp - 296]
	lea rax, [rdx + 4*rsi]
	mov r15d, dword ptr [rdx + 4*rsi]
	mov eax, dword ptr [rax + 4*rcx]
	jmp .L1142d1
.L1143d6:
	mov edx, 20496
	mov rdi, rax
	xor esi, esi
	mov r14, rax
	call memset
.L1143e8:
	mov dword ptr [r14 + 20488], 4294967295
	mov dword ptr [r14 + 20492], r13d
	mov rcx, r14
	jmp .L113f0e
.L114402:
	mov rax, qword ptr [rbp - 280]
	mov qword ptr [rcx + 16384], rax
	mov r14, rcx
	jmp .L114418
.L114415:
	xor r14d, r14d
.L114418:
	mov rax, r14
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size render_blur_tile, . - render_blur_tile
.endif

// Tells whether a slot has a finished picture to show.
.ifndef FROM_C_is_blur_slot_ready
	.section .text.is_blur_slot_ready,"ax",@progbits
	.globl is_blur_slot_ready
	.type is_blur_slot_ready,@function
is_blur_slot_ready:
	push rbp
	mov rbp, rsp
	cmp edi, 15
	ja .L114457
	mov eax, edi
	imul rax, rax, 120
	lea rcx, [rip + overlay_byte_4800a0]
	cmp byte ptr [rax + rcx], 0
	je .L114457
	cmp qword ptr [rax + rcx + 40], 0
	setne al
	pop rbp
	ret
.L114457:
	xor eax, eax
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size is_blur_slot_ready, . - is_blur_slot_ready
.endif

// Each frame draws all blurred window slots and retires old pictures.
.ifndef FROM_C_draw_blurred_windows
	.section .text.draw_blurred_windows,"ax",@progbits
	.globl draw_blurred_windows
	.type draw_blurred_windows,@function
draw_blurred_windows:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov qword ptr [rbp - 136], rdi
	call is_game_texture_overlay_active
	test al, al
	jne .L11506f
	xor eax, eax
	lea r13, [rip + overlay_byte_4800a0]
	jmp .L1144ae
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1144a0:
	add rax, 240
	cmp rax, 1920
	je .L11452b
.L1144ae:
	cmp byte ptr [rax + r13], 0
	je .L1144c5
	cmp dword ptr [rax + r13 + 32], 0
	jne .L1144e3
	cmp dword ptr [rax + r13 + 64], 0
	jne .L1144e3
.L1144c5:
	cmp byte ptr [rax + r13 + 120], 0
	je .L1144a0
	cmp dword ptr [rax + r13 + 152], 0
	jne .L1144e3
	cmp dword ptr [rax + r13 + 184], 0
	je .L1144a0
.L1144e3:
	mov eax, 108
	xorps xmm0, xmm0
	jmp .L1144fc
	nop dword ptr [rax]
.L1144f0:
	add rax, 120
	cmp rax, 2028
	je .L11453a
.L1144fc:
	cmp byte ptr [rax + r13 - 108], 0
	je .L1144f0
	cmp dword ptr [rax + r13 - 76], 0
	jne .L114514
	cmp dword ptr [rax + r13 - 44], 0
	je .L1144f0
.L114514:
	movss xmm1, dword ptr [rax + r13 - 20]
	ucomiss xmm1, xmm0
	ja .L11452b
	movss xmm1, dword ptr [rax + r13]
	ucomiss xmm1, xmm0
	jbe .L1144f0
.L11452b:
	mov dword ptr [rip + overlay_int_480880], 0
	jmp .L114773
.L11453a:
	mov eax, dword ptr [rip + overlay_int_480880]
	inc eax
	mov dword ptr [rip + overlay_int_480880], eax
	cmp eax, 60
	jne .L11472d
	xor eax, eax
	xor ecx, ecx
	jmp .L114571
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L114560:
	add rcx, 120
	cmp rcx, 1920
	je .L114722
.L114571:
	mov rsi, qword ptr [rcx + r13 + 8]
	test rsi, rsi
	je .L1145d0
	mov edx, dword ptr [rcx + r13 + 28]
	imul edx, dword ptr [rcx + r13 + 24]
	add edx, dword ptr [rcx + r13 + 36]
	test edx, edx
	cmovle edx, eax
	jle .L1145d0
	lea rdi, [rdx - 1]
	cmp rdi, 3
	jae .L114642
	xor edi, edi
.L1145a2:
	and edx, 3
	je .L1145d0
	lea rsi, [rsi + 8*rdi]
	xor edi, edi
	jmp .L1145b8
	nop
.L1145b0:
	inc rdi
	cmp rdx, rdi
	je .L1145d0
.L1145b8:
	mov r8, qword ptr [rsi + 8*rdi]
	test r8, r8
	je .L1145b0
	mov dword ptr [r8 + 20488], 4294967295
	jmp .L1145b0
	.byte 0x66,0x90
.L1145d0:
	mov rsi, qword ptr [rcx + r13 + 40]
	test rsi, rsi
	je .L114560
	mov edx, dword ptr [rcx + r13 + 60]
	imul edx, dword ptr [rcx + r13 + 56]
	add edx, dword ptr [rcx + r13 + 68]
	test edx, edx
	cmovle edx, eax
	jle .L114560
	lea rdi, [rdx - 1]
	cmp rdi, 3
	jae .L1146b2
	xor edi, edi
.L114605:
	and edx, 3
	je .L114560
	lea rsi, [rsi + 8*rdi]
	xor edi, edi
	jmp .L11462c
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L114620:
	inc rdi
	cmp rdx, rdi
	je .L114560
.L11462c:
	mov r8, qword ptr [rsi + 8*rdi]
	test r8, r8
	je .L114620
	mov dword ptr [r8 + 20488], 4294967295
	jmp .L114620
.L114642:
	mov r8d, edx
	and r8d, 2147483644
	xor edi, edi
	jmp .L11465d
.L114650:
	add rdi, 4
	cmp r8, rdi
	je .L1145a2
.L11465d:
	mov r9, qword ptr [rsi + 8*rdi]
	test r9, r9
	je .L114671
	mov dword ptr [r9 + 20488], 4294967295
.L114671:
	mov r9, qword ptr [rsi + 8*rdi + 8]
	test r9, r9
	je .L114686
	mov dword ptr [r9 + 20488], 4294967295
.L114686:
	mov r9, qword ptr [rsi + 8*rdi + 16]
	test r9, r9
	je .L11469b
	mov dword ptr [r9 + 20488], 4294967295
.L11469b:
	mov r9, qword ptr [rsi + 8*rdi + 24]
	test r9, r9
	je .L114650
	mov dword ptr [r9 + 20488], 4294967295
	jmp .L114650
.L1146b2:
	mov r8d, edx
	and r8d, 2147483644
	xor edi, edi
	jmp .L1146cd
.L1146c0:
	add rdi, 4
	cmp r8, rdi
	je .L114605
.L1146cd:
	mov r9, qword ptr [rsi + 8*rdi]
	test r9, r9
	je .L1146e1
	mov dword ptr [r9 + 20488], 4294967295
.L1146e1:
	mov r9, qword ptr [rsi + 8*rdi + 8]
	test r9, r9
	je .L1146f6
	mov dword ptr [r9 + 20488], 4294967295
.L1146f6:
	mov r9, qword ptr [rsi + 8*rdi + 16]
	test r9, r9
	je .L11470b
	mov dword ptr [r9 + 20488], 4294967295
.L11470b:
	mov r9, qword ptr [rsi + 8*rdi + 24]
	test r9, r9
	je .L1146c0
	mov dword ptr [r9 + 20488], 4294967295
	jmp .L1146c0
.L114722:
	call unload_blur_pages
	mov eax, dword ptr [rip + overlay_int_480880]
.L11472d:
	cmp eax, 60
	jl .L114773
	xor ebx, ebx
	jmp .L114751
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L114740:
	add rbx, 120
	cmp rbx, 1920
	je .L11506f
.L114751:
	cmp byte ptr [rbx + r13], 0
	je .L114740
	cmp qword ptr [rbx + r13 + 40], 0
	je .L114740
	cmp byte ptr [rbx + r13 + 1], 0
	jne .L114740
	lea rdi, [rbx + r13]
	call advance_blur_slot_picture
	jmp .L114740
.L114773:
	xor eax, eax
	jmp .L114792
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L114780:
	add rax, 240
	cmp rax, 1920
	je .L11501d
.L114792:
	cmp byte ptr [rax + r13], 0
	je .L1147a9
	cmp dword ptr [rax + r13 + 32], 0
	jne .L1147c7
	cmp dword ptr [rax + r13 + 64], 0
	jne .L1147c7
.L1147a9:
	cmp byte ptr [rax + r13 + 120], 0
	je .L114780
	cmp dword ptr [rax + r13 + 152], 0
	jne .L1147c7
	cmp dword ptr [rax + r13 + 184], 0
	je .L114780
.L1147c7:
	mov dword ptr [rip + overlay_int_480884], 0
	lea rdi, [rbp - 72]
	call prepare_blur_tile_pool
	test al, al
	je .L11506f
	mov r14d, dword ptr [rbp - 72]
	test r14d, r14d
	je .L1148fe
	inc qword ptr [rip + overlay_block_480858]
	xor r15d, r15d
	jmp .L114811
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L114800:
	add r15, 120
	cmp r15, 1920
	je .L1148fe
.L114811:
	mov rax, qword ptr [r15 + r13 + 8]
	test rax, rax
	je .L114880
	xor r12d, r12d
	jmp .L11482d
.L114820:
	inc r12
	mov rax, qword ptr [r15 + r13 + 8]
	test rax, rax
	je .L114880
.L11482d:
	movsxd rcx, dword ptr [r15 + r13 + 24]
	movsxd rdx, dword ptr [r15 + r13 + 28]
	imul rdx, rcx
	movsxd rcx, dword ptr [r15 + r13 + 36]
	add rcx, rdx
	cmp r12, rcx
	jge .L114880
	mov rbx, qword ptr [rax + 8*r12]
	test rbx, rbx
	je .L114820
	mov edi, dword ptr [rbx + 20488]
	test edi, edi
	js .L114820
	call get_blur_tile_page
	bt r14d, eax
	jae .L114820
	mov edi, dword ptr [rbx + 20488]
	mov rsi, rbx
	call write_blur_tile_pixels
	jmp .L114820
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L114880:
	mov rax, qword ptr [r15 + r13 + 40]
	test rax, rax
	je .L114800
	xor r12d, r12d
	jmp .L1148b1
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1148a0:
	inc r12
	mov rax, qword ptr [r15 + r13 + 40]
	test rax, rax
	je .L114800
.L1148b1:
	movsxd rcx, dword ptr [r15 + r13 + 56]
	movsxd rdx, dword ptr [r15 + r13 + 60]
	imul rdx, rcx
	movsxd rcx, dword ptr [r15 + r13 + 68]
	add rcx, rdx
	cmp r12, rcx
	jge .L114800
	mov rbx, qword ptr [rax + 8*r12]
	test rbx, rbx
	je .L1148a0
	mov edi, dword ptr [rbx + 20488]
	test edi, edi
	js .L1148a0
	call get_blur_tile_page
	bt r14d, eax
	jae .L1148a0
	mov edi, dword ptr [rbx + 20488]
	mov rsi, rbx
	call write_blur_tile_pixels
	jmp .L1148a0
.L1148fe:
	cmp byte ptr [rip + overlay_byte_4800a1], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_4800c8], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_480119], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_480140], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_480191], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_4801b8], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_480209], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_480230], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_480281], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_4802a8], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_4802f9], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_480320], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_480371], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_480398], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_4803e9], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_480410], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_480461], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_480488], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_4804d9], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_480500], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_480551], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_480578], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_4805c9], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_4805f0], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_480641], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_480668], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_4806b9], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_4806e0], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_480731], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_480758], 0
	jne .L114b0b
	cmp byte ptr [rip + overlay_byte_4807a9], 0
	jne .L114b0b
	cmp qword ptr [rip + overlay_long_4807d0], 0
	jne .L114b0b
	mov eax, dword ptr [rip + overlay_int_4806d8]
	add eax, dword ptr [rip + overlay_int_480750]
	add eax, dword ptr [rip + overlay_int_480660]
	add eax, dword ptr [rip + overlay_int_4805e8]
	add eax, dword ptr [rip + overlay_int_480570]
	add eax, dword ptr [rip + overlay_int_4804f8]
	add eax, dword ptr [rip + overlay_int_480480]
	add eax, dword ptr [rip + overlay_int_480408]
	add eax, dword ptr [rip + overlay_int_480390]
	add eax, dword ptr [rip + overlay_int_480318]
	add eax, dword ptr [rip + overlay_int_4802a0]
	add eax, dword ptr [rip + overlay_int_480228]
	add eax, dword ptr [rip + overlay_int_4801b0]
	add eax, dword ptr [rip + overlay_int_480138]
	add eax, dword ptr [rip + overlay_int_4800c0]
	add eax, dword ptr [rip + overlay_int_4807c8]
	cmp eax, 56
	jle .L115081
.L114b0b:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 160], xmm0
	mov edx, 4294967295
	xor eax, eax
	jmp .L114b30
.L114b1e:
	xor eax, eax
	mov edx, 4294967295
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L114b30:
	imul rcx, rax, 120
	lea rdi, [rip + overlay_byte_4800a0]
	cmp byte ptr [rcx + rdi], 0
	je .L114b70
	cmp byte ptr [rbp + rax - 160], 0
	jne .L114b70
	test edx, edx
	js .L114b5f
	mov ecx, dword ptr [rcx + rdi + 4]
	mov esi, edx
	imul rsi, rsi, 120
	cmp ecx, dword ptr [rsi + rdi + 4]
	jae .L114b70
.L114b5f:
	mov edx, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L114b70:
	inc rax
	cmp rax, 16
	jne .L114b30
	test edx, edx
	js .L11506f
	mov eax, edx
	mov byte ptr [rbp + rax - 160], 1
	imul r13, rax, 120
	lea r12, [rip + overlay_byte_4800a0]
	cmp qword ptr [r13 + r12 + 40], 0
	je .L114c30
	cmp byte ptr [r13 + r12 + 1], 0
	jne .L114c30
	lea rbx, [r12 + r13]
	add rbx, 40
	mov r14d, dword ptr [r13 + r12 + 60]
	imul r14d, dword ptr [r13 + r12 + 56]
	mov rdi, rbx
	xor esi, esi
	mov edx, r14d
	call allocate_blur_tiles
	test al, al
	jne .L114c1d
	mov eax, dword ptr [r13 + r12 + 68]
	test eax, eax
	je .L114c01
	lea rcx, [r12 + r13]
	add rcx, 56
	mov edx, dword ptr [rcx + 4]
	imul edx, dword ptr [rcx]
	add edx, eax
	mov rdi, rbx
	mov esi, r14d
	call allocate_blur_tiles
	lea rcx, [rip + overlay_block_480848]
	test al, al
	jne .L114c1a
.L114c01:
	mov eax, dword ptr [r13 + r12 + 112]
	lea ecx, [rax + 1]
	mov dword ptr [r13 + r12 + 112], ecx
	lea rcx, [rip + overlay_data_480850]
	cmp eax, 11
	jl .L114c30
.L114c1a:
	inc qword ptr [rcx]
.L114c1d:
	lea rdi, [r12 + r13]
	call advance_blur_slot_picture
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L114c30:
	lea r10, [r12 + r13]
	add r10, 8
	cmp qword ptr [r13 + r12 + 8], 0
	mov qword ptr [rbp - 48], r10
	je .L114c98
	movsxd rax, dword ptr [r13 + r12 + 24]
	movsxd rbx, dword ptr [r13 + r12 + 28]
	imul rbx, rax
	mov rdi, r10
	xor esi, esi
	mov edx, ebx
	call allocate_blur_tiles
	mov r10, qword ptr [rbp - 48]
	test al, al
	je .L114c98
	lea r15, [r12 + r13]
	add r15, 24
	mov eax, dword ptr [r15]
	mov ecx, dword ptr [r15 + 4]
	mov esi, ecx
	imul esi, eax
	mov edx, dword ptr [r13 + r12 + 36]
	add esi, edx
	cmp ebx, esi
	jl .L114d66
.L114c89:
	mov dword ptr [r15 + 12], 0
	lea r12, [rip + overlay_byte_4800a0]
.L114c98:
	movss xmm0, dword ptr [r13 + r12 + 88]
	mulss xmm0, dword ptr [rip + int_16c898]
	addss xmm0, dword ptr [rip + int_16c700]
	cvttss2si ecx, xmm0
	mov eax, 0
	mov edx, 4294967295
	mov dword ptr [rbp - 68], ecx
	test cl, cl
	je .L114b30
	cmp qword ptr [r10], 0
	mov eax, 0
	je .L114b30
	lea rax, [rip + overlay_byte_4800a0]
	mov ecx, dword ptr [r13 + rax + 24]
	mov esi, dword ptr [r13 + rax + 28]
	mov r8d, esi
	imul r8d, ecx
	mov eax, 0
	test r8d, r8d
	jle .L114b30
	lea rax, [rip + overlay_byte_4800a0]
	lea rdx, [rax + r13]
	add rdx, 72
	mov qword ptr [rbp - 56], rdx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, dword ptr [r13 + rax + 16]
	movss xmm2, dword ptr [r13 + rax + 80]
	cvtsi2ss xmm1, dword ptr [r13 + rax + 20]
	divss xmm2, xmm0
	movss dword ptr [rbp - 64], xmm2
	movss xmm0, dword ptr [r13 + rax + 84]
	divss xmm0, xmm1
	movss dword ptr [rbp - 60], xmm0
	xor r13d, r13d
	jmp .L114f2d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L114d50:
	inc rbx
	mov esi, eax
	imul esi, ecx
	add esi, edx
	movsxd rsi, esi
	cmp rbx, rsi
	jge .L114c89
.L114d66:
	mov rsi, qword ptr [r10]
	mov r14, qword ptr [rsi + 8*rbx]
	test r14, r14
	je .L114d50
	mov edi, dword ptr [r14 + 20488]
	call release_blur_tile
	mov rdi, r14
	call qword ptr [rip + overlay_long_480098]
	mov r10, qword ptr [rbp - 48]
	mov rax, qword ptr [r10]
	mov qword ptr [rax + 8*rbx], 0
	mov eax, dword ptr [r15]
	mov ecx, dword ptr [r15 + 4]
	mov edx, dword ptr [r15 + 12]
	jmp .L114d50
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L114db0:
	mov esi, dword ptr [rbp - 96]
	mov ecx, esi
	and ecx, 3
	lea edx, [rcx + rcx]
	shl ecx, 7
	sub ecx, edx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ecx
	xorps xmm1, xmm1
	cvtsi2ss xmm1, dword ptr [r15 + 20492]
	divss xmm0, xmm1
	addss xmm4, xmm0
	lea ecx, [r14 + 3]
	test r14d, r14d
	cmovns ecx, r14d
	and ecx, -4
	mov edx, r14d
	sub edx, ecx
	lea ecx, [rdx + rdx]
	shl edx, 7
	sub edx, ecx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	divss xmm0, xmm1
.L114e01:
	movd xmm1, r14d
	movd xmm2, esi
	movdqa xmm3, xmmword ptr [rip + overlay_block_16c530]
	pmuludq xmm2, xmm3
	pshufd xmm2, xmm2, 232
	pshufd xmm1, xmm1, 0
	pmuludq xmm1, xmm3
	pshufd xmm1, xmm1, 232
	punpckldq xmm2, xmm1
	movdqa xmmword ptr [rbp - 96], xmm2
	lea ecx, [rbx + rbx]
	shl ebx, 7
	sub ebx, ecx
	movdqa xmm3, xmmword ptr [rbp - 112]
	psubd xmm3, xmm2
	movd xmm1, ebx
	pshufd xmm1, xmm1, 80
	movdqa xmm2, xmm1
	pcmpgtd xmm2, xmm3
	pand xmm3, xmm2
	pandn xmm2, xmm1
	por xmm2, xmm3
	cvtdq2ps xmm5, xmm2
	movaps xmmword ptr [rbp - 112], xmm5
	movaps xmm3, xmmword ptr [rbp - 128]
	shufps xmm3, xmm3, 0
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	mov eax, dword ptr [rbp - 76]
	inc eax
	xorps xmm2, xmm2
	cvtsi2ss xmm2, eax
	divps xmm5, xmm3
	addss xmm2, xmm0
	unpcklps xmm4, xmm2
	shufps xmm1, xmm1, 0
	addps xmm5, xmm4
	divps xmm4, xmm1
	movaps xmmword ptr [rbp - 176], xmm4
	divps xmm5, xmm1
	movaps xmmword ptr [rbp - 128], xmm5
	mov edi, dword ptr [r15 + 20488]
	call get_blur_tile_picture
	movaps xmm1, xmmword ptr [rbp - 96]
	cvtdq2ps xmm0, xmm1
	movss xmm2, dword ptr [rbp - 64]
	mulss xmm0, xmm2
	mov rbx, qword ptr [rbp - 56]
	addss xmm0, dword ptr [rbx]
	pshufd xmm1, xmm1, 85
	cvtdq2ps xmm1, xmm1
	movss xmm3, dword ptr [rbp - 60]
	mulss xmm1, xmm3
	addss xmm1, dword ptr [rbx + 4]
	movaps xmm4, xmmword ptr [rbp - 112]
	mulss xmm2, xmm4
	shufps xmm4, xmm4, 85
	mulss xmm4, xmm3
	movaps xmm3, xmm4
	movzx ecx, byte ptr [rbp - 68]
	mov rdi, rax
	mov esi, edx
	movaps xmm4, xmmword ptr [rbp - 176]
	movaps xmm5, xmmword ptr [rbp - 128]
	mov edx, ecx
	call qword ptr [rbp - 136]
	mov ecx, dword ptr [rbx - 48]
	mov esi, dword ptr [rbx - 44]
	mov r10, qword ptr [rbp - 48]
.L114f17:
	inc r13
	mov r8d, ecx
	imul r8d, esi
	movsxd rax, r8d
	cmp r13, rax
	jge .L114b1e
.L114f2d:
	mov r9, qword ptr [r10]
	mov r12, qword ptr [r9 + 8*r13]
	test r12, r12
	je .L114f17
	mov eax, r13d
	cdq
	idiv ecx
	mov r14d, eax
	mov edi, dword ptr [r12 + 20488]
	mov r15, r12
	test edi, edi
	js .L114fc0
.L114f51:
	mov dword ptr [rbp - 96], edx
	mov ebx, dword ptr [r12 + 20492]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, dword ptr [r15 + 20492]
	movaps xmmword ptr [rbp - 128], xmm0
	mov rax, qword ptr [rbp - 56]
	movsd xmm0, qword ptr [rax - 56]
	movaps xmmword ptr [rbp - 112], xmm0
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 76]
	call get_blur_tile_position
	mov edi, dword ptr [r15 + 20488]
	call get_blur_page_size
	mov ecx, dword ptr [rbp - 80]
	inc ecx
	xorps xmm4, xmm4
	cvtsi2ss xmm4, ecx
	cmp r15, r12
	jne .L114db0
	xorps xmm0, xmm0
	mov esi, dword ptr [rbp - 96]
	jmp .L114e01
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L114fc0:
	mov rax, qword ptr [rbp - 56]
	cmp dword ptr [rax - 36], 0
	je .L114f17
	lea eax, [r14 + 3]
	test r14d, r14d
	cmovns eax, r14d
	sar eax, 2
	lea r11d, [rcx + 3]
	lea edi, [rcx + 6]
	test r11d, r11d
	cmovns edi, r11d
	sar edi, 2
	imul edi, eax
	mov eax, edx
	shr eax, 2
	add eax, r8d
	add eax, edi
	cdqe
	mov r15, qword ptr [r9 + 8*rax]
	test r15, r15
	je .L114f17
	mov edi, dword ptr [r15 + 20488]
	test edi, edi
	jns .L114f51
	jmp .L114f17
.L11501d:
	mov eax, dword ptr [rip + overlay_int_480884]
	cmp eax, 59
	jg .L11503a
	inc eax
	mov dword ptr [rip + overlay_int_480884], eax
	cmp eax, 60
	jne .L11503a
	call unload_blur_pages
.L11503a:
	xor ebx, ebx
	jmp .L11504d
	.byte 0x66,0x90
.L115040:
	add rbx, 120
	cmp rbx, 1920
	je .L11506f
.L11504d:
	cmp byte ptr [rbx + r13], 0
	je .L115040
	cmp qword ptr [rbx + r13 + 40], 0
	je .L115040
	cmp byte ptr [rbx + r13 + 1], 0
	jne .L115040
	lea rdi, [rbx + r13]
	call advance_blur_slot_picture
	jmp .L115040
.L11506f:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L115081:
	xor r14d, r14d
	jmp .L115097
.L115086:
	add r14, 120
	cmp r14, 1920
	je .L114b0b
.L115097:
	lea r13, [rip + overlay_byte_4800a0]
	mov rax, qword ptr [r14 + r13 + 8]
	test rax, rax
	je .L115122
	xor r15d, r15d
	jmp .L1150c1
.L1150ad:
	mov edi, eax
	call release_blur_tile
.L1150b4:
	inc r15
	mov rax, qword ptr [r14 + r13 + 8]
	test rax, rax
	je .L115122
.L1150c1:
	movsxd rcx, dword ptr [r14 + r13 + 24]
	movsxd rdx, dword ptr [r14 + r13 + 28]
	imul rdx, rcx
	movsxd rcx, dword ptr [r14 + r13 + 36]
	add rcx, rdx
	cmp r15, rcx
	jge .L115122
	mov rbx, qword ptr [rax + 8*r15]
	test rbx, rbx
	je .L1150b4
	cmp dword ptr [rbx + 20488], 112
	jl .L1150b4
	mov edi, 1
	call claim_blur_tile
	test eax, eax
	js .L1150b4
	cmp eax, 111
	ja .L1150ad
	mov edi, eax
	mov rsi, rbx
	mov r12d, eax
	call write_blur_tile_pixels
	mov edi, dword ptr [rbx + 20488]
	call release_blur_tile
	mov dword ptr [rbx + 20488], r12d
	jmp .L1150b4
.L115122:
	mov rax, qword ptr [r14 + r13 + 40]
	test rax, rax
	je .L115086
	xor r15d, r15d
	jmp .L115165
.L115135:
	mov edi, eax
	mov rsi, rbx
	mov r12d, eax
	call write_blur_tile_pixels
	mov edi, dword ptr [rbx + 20488]
	call release_blur_tile
	mov dword ptr [rbx + 20488], r12d
.L115154:
	inc r15
	mov rax, qword ptr [r14 + r13 + 40]
	test rax, rax
	je .L115086
.L115165:
	movsxd rcx, dword ptr [r14 + r13 + 56]
	movsxd rdx, dword ptr [r14 + r13 + 60]
	imul rdx, rcx
	movsxd rcx, dword ptr [r14 + r13 + 68]
	add rcx, rdx
	cmp r15, rcx
	jge .L115086
	mov rbx, qword ptr [rax + 8*r15]
	test rbx, rbx
	je .L115154
	cmp dword ptr [rbx + 20488], 112
	jl .L115154
	mov edi, 1
	call claim_blur_tile
	test eax, eax
	js .L115154
	cmp eax, 112
	jb .L115135
	mov edi, eax
	call release_blur_tile
	jmp .L115154
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_blurred_windows, . - draw_blurred_windows
.endif

// Drops the tiles of every slot and unloads the tile pages.
.ifndef FROM_C_release_all_blur_tiles
	.section .text.release_all_blur_tiles,"ax",@progbits
	.globl release_all_blur_tiles
	.type release_all_blur_tiles,@function
release_all_blur_tiles:
	push rbp
	mov rbp, rsp
	xor eax, eax
	lea rcx, [rip + overlay_byte_4800a0]
	xor edx, edx
	jmp .L1151f1
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1151e0:
	add rdx, 120
	cmp rdx, 1920
	je .L1153c2
.L1151f1:
	mov rdi, qword ptr [rdx + rcx + 8]
	test rdi, rdi
	je .L115250
	mov esi, dword ptr [rdx + rcx + 28]
	imul esi, dword ptr [rdx + rcx + 24]
	add esi, dword ptr [rdx + rcx + 36]
	test esi, esi
	cmovle esi, eax
	jle .L115250
	lea r8, [rsi - 1]
	cmp r8, 3
	jae .L1152c2
	xor r8d, r8d
.L115220:
	and esi, 3
	je .L115250
	lea rdi, [rdi + 8*r8]
	xor r8d, r8d
	jmp .L115238
	.byte 0x66,0x90
.L115230:
	inc r8
	cmp rsi, r8
	je .L115250
.L115238:
	mov r9, qword ptr [rdi + 8*r8]
	test r9, r9
	je .L115230
	mov dword ptr [r9 + 20488], 4294967295
	jmp .L115230
	.byte 0x66,0x90
.L115250:
	mov rdi, qword ptr [rdx + rcx + 40]
	test rdi, rdi
	je .L1151e0
	mov esi, dword ptr [rdx + rcx + 60]
	imul esi, dword ptr [rdx + rcx + 56]
	add esi, dword ptr [rdx + rcx + 68]
	test esi, esi
	cmovle esi, eax
	jle .L1151e0
	lea r8, [rsi - 1]
	cmp r8, 3
	jae .L115342
	xor r8d, r8d
.L115283:
	and esi, 3
	je .L1151e0
	lea rdi, [rdi + 8*r8]
	xor r8d, r8d
	jmp .L1152ac
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1152a0:
	inc r8
	cmp rsi, r8
	je .L1151e0
.L1152ac:
	mov r9, qword ptr [rdi + 8*r8]
	test r9, r9
	je .L1152a0
	mov dword ptr [r9 + 20488], 4294967295
	jmp .L1152a0
.L1152c2:
	mov r9d, esi
	and r9d, 2147483644
	xor r8d, r8d
	jmp .L1152ed
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1152e0:
	add r8, 4
	cmp r9, r8
	je .L115220
.L1152ed:
	mov r10, qword ptr [rdi + 8*r8]
	test r10, r10
	je .L115301
	mov dword ptr [r10 + 20488], 4294967295
.L115301:
	mov r10, qword ptr [rdi + 8*r8 + 8]
	test r10, r10
	je .L115316
	mov dword ptr [r10 + 20488], 4294967295
.L115316:
	mov r10, qword ptr [rdi + 8*r8 + 16]
	test r10, r10
	je .L11532b
	mov dword ptr [r10 + 20488], 4294967295
.L11532b:
	mov r10, qword ptr [rdi + 8*r8 + 24]
	test r10, r10
	je .L1152e0
	mov dword ptr [r10 + 20488], 4294967295
	jmp .L1152e0
.L115342:
	mov r9d, esi
	and r9d, 2147483644
	xor r8d, r8d
	jmp .L11536d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L115360:
	add r8, 4
	cmp r9, r8
	je .L115283
.L11536d:
	mov r10, qword ptr [rdi + 8*r8]
	test r10, r10
	je .L115381
	mov dword ptr [r10 + 20488], 4294967295
.L115381:
	mov r10, qword ptr [rdi + 8*r8 + 8]
	test r10, r10
	je .L115396
	mov dword ptr [r10 + 20488], 4294967295
.L115396:
	mov r10, qword ptr [rdi + 8*r8 + 16]
	test r10, r10
	je .L1153ab
	mov dword ptr [r10 + 20488], 4294967295
.L1153ab:
	mov r10, qword ptr [rdi + 8*r8 + 24]
	test r10, r10
	je .L115360
	mov dword ptr [r10 + 20488], 4294967295
	jmp .L115360
.L1153c2:
	pop rbp
	jmp unload_blur_pages
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size release_all_blur_tiles, . - release_all_blur_tiles
.endif

// Makes the new picture of a slot current and frees the old one.
.ifndef FROM_C_advance_blur_slot_picture
	.section .text.advance_blur_slot_picture,"ax",@progbits
	.globl advance_blur_slot_picture
	.type advance_blur_slot_picture,@function
advance_blur_slot_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	lea r12, [rdi + 8]
	lea r15, [rdi + 40]
	mov rdi, qword ptr [rdi + 8]
	test rdi, rdi
	je .L115486
	xor r13d, r13d
	jmp .L115421
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L115400:
	mov edi, dword ptr [r14 + 20488]
	call release_blur_tile
	mov rdi, r14
	call qword ptr [rip + overlay_long_480098]
	mov rdi, qword ptr [r12]
.L115419:
	inc r13
	test rdi, rdi
	je .L115486
.L115421:
	movsxd rax, dword ptr [rbx + 24]
	movsxd rcx, dword ptr [rbx + 28]
	imul rcx, rax
	movsxd rax, dword ptr [rbx + 36]
	add rax, rcx
	cmp r13, rax
	jge .L115480
	mov r14, qword ptr [rdi + 8*r13]
	test r14, r14
	je .L115419
	mov rax, qword ptr [r15]
	test rax, rax
	je .L115400
	mov ecx, dword ptr [rbx + 60]
	imul ecx, dword ptr [rbx + 56]
	add ecx, dword ptr [rbx + 68]
	test ecx, ecx
	mov edx, 0
	cmovle ecx, edx
	jle .L115400
	xor edx, edx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L115470:
	cmp qword ptr [rax + 8*rdx], r14
	je .L115419
	inc rdx
	cmp rcx, rdx
	jne .L115470
	jmp .L115400
.L115480:
	call qword ptr [rip + overlay_long_480098]
.L115486:
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 16]
	movups xmmword ptr [r12 + 16], xmm1
	movups xmmword ptr [r12], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [r15], xmm0
	movups xmmword ptr [r15 + 16], xmm0
	mov eax, dword ptr [rbx + 108]
	mov dword ptr [rbx + 88], eax
	movups xmm0, xmmword ptr [rbx + 92]
	movups xmmword ptr [rbx + 72], xmm0
	mov dword ptr [rbx + 112], 0
	inc qword ptr [rip + overlay_data_480840]
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size advance_blur_slot_picture, . - advance_blur_slot_picture
.endif

// Marks a tile page as unavailable or back and drops its tiles.
.ifndef FROM_C_set_blur_page_lost
	.section .text.set_blur_page_lost,"ax",@progbits
	.globl set_blur_page_lost
	.type set_blur_page_lost,@function
set_blur_page_lost:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, edx
	mov ebx, esi
	mov r15, rdi
	call get_blur_page_lost_flag
	cmp al, r14b
	je .L115702
	test r14b, r14b
	je .L115712
	xor eax, eax
	lea rcx, [rip + overlay_byte_4800a0]
	xor edx, edx
	jmp .L115531
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L115520:
	add rdx, 120
	cmp rdx, 1920
	je .L11570d
.L115531:
	mov rdi, qword ptr [rdx + rcx + 8]
	test rdi, rdi
	je .L115590
	mov esi, dword ptr [rdx + rcx + 28]
	imul esi, dword ptr [rdx + rcx + 24]
	add esi, dword ptr [rdx + rcx + 36]
	test esi, esi
	cmovle esi, eax
	jle .L115590
	lea r8, [rsi - 1]
	cmp r8, 3
	jae .L115602
	xor r8d, r8d
.L115560:
	and esi, 3
	je .L115590
	lea rdi, [rdi + 8*r8]
	xor r8d, r8d
	jmp .L115578
	.byte 0x66,0x90
.L115570:
	inc r8
	cmp rsi, r8
	je .L115590
.L115578:
	mov r9, qword ptr [rdi + 8*r8]
	test r9, r9
	je .L115570
	mov dword ptr [r9 + 20488], 4294967295
	jmp .L115570
	.byte 0x66,0x90
.L115590:
	mov rdi, qword ptr [rdx + rcx + 40]
	test rdi, rdi
	je .L115520
	mov esi, dword ptr [rdx + rcx + 60]
	imul esi, dword ptr [rdx + rcx + 56]
	add esi, dword ptr [rdx + rcx + 68]
	test esi, esi
	cmovle esi, eax
	jle .L115520
	lea r8, [rsi - 1]
	cmp r8, 3
	jae .L115682
	xor r8d, r8d
.L1155c3:
	and esi, 3
	je .L115520
	lea rdi, [rdi + 8*r8]
	xor r8d, r8d
	jmp .L1155ec
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1155e0:
	inc r8
	cmp rsi, r8
	je .L115520
.L1155ec:
	mov r9, qword ptr [rdi + 8*r8]
	test r9, r9
	je .L1155e0
	mov dword ptr [r9 + 20488], 4294967295
	jmp .L1155e0
.L115602:
	mov r9d, esi
	and r9d, 2147483644
	xor r8d, r8d
	jmp .L11562d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L115620:
	add r8, 4
	cmp r9, r8
	je .L115560
.L11562d:
	mov r10, qword ptr [rdi + 8*r8]
	test r10, r10
	je .L115641
	mov dword ptr [r10 + 20488], 4294967295
.L115641:
	mov r10, qword ptr [rdi + 8*r8 + 8]
	test r10, r10
	je .L115656
	mov dword ptr [r10 + 20488], 4294967295
.L115656:
	mov r10, qword ptr [rdi + 8*r8 + 16]
	test r10, r10
	je .L11566b
	mov dword ptr [r10 + 20488], 4294967295
.L11566b:
	mov r10, qword ptr [rdi + 8*r8 + 24]
	test r10, r10
	je .L115620
	mov dword ptr [r10 + 20488], 4294967295
	jmp .L115620
.L115682:
	mov r9d, esi
	and r9d, 2147483644
	xor r8d, r8d
	jmp .L1156ad
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1156a0:
	add r8, 4
	cmp r9, r8
	je .L1155c3
.L1156ad:
	mov r10, qword ptr [rdi + 8*r8]
	test r10, r10
	je .L1156c1
	mov dword ptr [r10 + 20488], 4294967295
.L1156c1:
	mov r10, qword ptr [rdi + 8*r8 + 8]
	test r10, r10
	je .L1156d6
	mov dword ptr [r10 + 20488], 4294967295
.L1156d6:
	mov r10, qword ptr [rdi + 8*r8 + 16]
	test r10, r10
	je .L1156eb
	mov dword ptr [r10 + 20488], 4294967295
.L1156eb:
	mov r10, qword ptr [rdi + 8*r8 + 24]
	test r10, r10
	je .L1156a0
	mov dword ptr [r10 + 20488], 4294967295
	jmp .L1156a0
.L115702:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L11570d:
	call unload_blur_pages
.L115712:
	movzx edx, r14b
	mov rdi, r15
	mov esi, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp store_blur_page_lost_flag
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size set_blur_page_lost, . - set_blur_page_lost
.endif

// Copies the blur counters to the caller.
.ifndef FROM_C_get_blur_statistics
	.section .text.get_blur_statistics,"ax",@progbits
	.globl get_blur_statistics
	.type get_blur_statistics,@function
get_blur_statistics:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call count_used_blur_tiles
	mov dword ptr [rip + overlay_long_480878], eax
	movups xmm0, xmmword ptr [rip + overlay_block_480828]
	movups xmmword ptr [rbx], xmm0
	movups xmm0, xmmword ptr [rip + overlay_block_480838]
	movups xmmword ptr [rbx + 16], xmm0
	movups xmm0, xmmword ptr [rip + overlay_block_480848]
	movups xmmword ptr [rbx + 32], xmm0
	movups xmm0, xmmword ptr [rip + overlay_block_480858]
	movups xmmword ptr [rbx + 48], xmm0
	movups xmm0, xmmword ptr [rip + overlay_block_480868]
	movups xmmword ptr [rbx + 64], xmm0
	mov rax, qword ptr [rip + overlay_long_480878]
	mov qword ptr [rbx + 80], rax
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	nop
	.size get_blur_statistics, . - get_blur_statistics
.endif

// Clears all slots and counters of the blur part.
.ifndef FROM_C_reset_blur_state
	.section .text.reset_blur_state,"ax",@progbits
	.globl reset_blur_state
	.type reset_blur_state,@function
reset_blur_state:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + overlay_byte_4800a1], 0
	xor edi, edi
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_480119], 0
	mov edi, 1
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_480191], 0
	mov edi, 2
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_480209], 0
	mov edi, 3
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_480281], 0
	mov edi, 4
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_4802f9], 0
	mov edi, 5
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_480371], 0
	mov edi, 6
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_4803e9], 0
	mov edi, 7
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_480461], 0
	mov edi, 8
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_4804d9], 0
	mov edi, 9
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_480551], 0
	mov edi, 10
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_4805c9], 0
	mov edi, 11
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_480641], 0
	mov edi, 12
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_4806b9], 0
	mov edi, 13
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_480731], 0
	mov edi, 14
	call retire_blur_slot
	mov byte ptr [rip + overlay_byte_4807a9], 0
	mov edi, 15
	call retire_blur_slot
	call release_blur_pages
	xorps xmm0, xmm0
	movups xmmword ptr [rip + overlay_block_480868], xmm0
	movups xmmword ptr [rip + overlay_block_480858], xmm0
	movups xmmword ptr [rip + overlay_block_480848], xmm0
	movups xmmword ptr [rip + overlay_block_480838], xmm0
	movups xmmword ptr [rip + overlay_block_480828], xmm0
	mov qword ptr [rip + overlay_long_480878], 0
	mov dword ptr [rip + overlay_int_480820], 0
	mov dword ptr [rip + overlay_int_480880], 0
	mov dword ptr [rip + overlay_int_480884], 0
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_blur_state, . - reset_blur_state
.endif

// Averages the four color channels over a clamped block of pixels.
.ifndef FROM_C_average_pixel_region
	.section .text.average_pixel_region,"ax",@progbits
	.globl average_pixel_region
	.type average_pixel_region,@function
average_pixel_region:
	movsxd r9, dword ptr [rdi + 20]
	lea eax, [r9 - 1]
	cmp r9d, esi
	cmovg eax, esi
	xor ecx, ecx
	test esi, esi
	cmovs eax, ecx
	movsxd r10, dword ptr [rdi + 24]
	lea r8d, [r10 - 1]
	cmp r10d, edx
	cmovg r8d, edx
	test edx, edx
	cmovs r8d, ecx
	movsxd r11, dword ptr [rdi + 8]
	cmp r9d, r11d
	jne .L11594b
	movsxd rcx, r8d
	movsxd rdx, dword ptr [rdi + 16]
	imul rdx, rcx
	cdqe
	shl rdx, 2
	add rdx, qword ptr [rdi]
	mov eax, dword ptr [rdx + 4*rax]
	ret
.L11594b:
	movsxd rsi, eax
	mov rax, rsi
	imul rax, r11
	mov rcx, rax
	or rcx, r9
	shr rcx, 32
	je .L11596b
	cqo
	idiv r9
	mov rcx, rax
	jmp .L115972
.L11596b:
	xor edx, edx
	div r9d
	mov ecx, eax
.L115972:
	inc rsi
	imul rsi, r11
	mov rax, rsi
	or rax, r9
	shr rax, 32
	je .L115992
	mov rax, rsi
	cqo
	idiv r9
	mov rsi, rax
	jmp .L11599b
.L115992:
	mov eax, esi
	xor edx, edx
	div r9d
	mov esi, eax
.L11599b:
	movsxd r9, r8d
	movsxd r11, dword ptr [rdi + 12]
	mov rax, r11
	imul rax, r9
	mov rdx, rax
	or rdx, r10
	shr rdx, 32
	je .L1159bf
	cqo
	idiv r10
	mov r8, rax
	jmp .L1159c7
.L1159bf:
	xor edx, edx
	div r10d
	mov r8d, eax
.L1159c7:
	inc r9
	imul r9, r11
	mov rax, r9
	or rax, r10
	shr rax, 32
	je .L1159e4
	mov rax, r9
	cqo
	idiv r10
	jmp .L1159ec
.L1159e4:
	mov eax, r9d
	xor edx, edx
	div r10d
.L1159ec:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	lea r9d, [r8 + 1]
	cmp eax, r8d
	cmovg r9, rax
	lea eax, [rcx + 1]
	cmp esi, ecx
	cmovg rax, rsi
	mov rsi, qword ptr [rdi]
	movsxd rdx, dword ptr [rdi + 16]
	movsxd rcx, ecx
	movsxd r10, eax
	movsxd r8, r8d
	movsxd rax, r9d
	mov qword ptr [rbp - 72], rax
	lea r14, [rcx + 1]
	cmp r14, r10
	cmovle r14, r10
	sub r14, rcx
	mov qword ptr [rbp - 48], r14
	and r14, -4
	lea rax, [rcx + r14]
	mov qword ptr [rbp - 56], rax
	mov rax, rdx
	imul rax, r8
	mov qword ptr [rbp - 64], rcx
	lea rcx, [4*rcx]
	lea r12, [rcx + 4*rax]
	add r12, rsi
	shl rdx, 2
	mov qword ptr [rbp - 80], rdx
	lea r13, [rsi + 4*rax]
	xor eax, eax
	movdqa xmm0, xmmword ptr [rip + block_16c1d0]
	pcmpeqd xmm1, xmm1
	xor edi, edi
	xor esi, esi
	xor ecx, ecx
	xor r15d, r15d
	jmp .L115aa7
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L115a90:
	inc r8
	mov rdx, qword ptr [rbp - 80]
	add r12, rdx
	add r13, rdx
	cmp r8, qword ptr [rbp - 72]
	jge .L115bf0
.L115aa7:
	cmp qword ptr [rbp - 48], 4
	jae .L115ac0
	mov r9, qword ptr [rbp - 64]
	jmp .L115bc0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L115ac0:
	movd xmm6, eax
	movd xmm5, edi
	movd xmm4, esi
	movd xmm3, ecx
	movd xmm2, r15d
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L115ae0:
	psubd xmm2, xmm1
	movdqu xmm7, xmmword ptr [r12 + 4*rax]
	movdqa xmm8, xmm7
	pand xmm8, xmm0
	paddd xmm6, xmm8
	movdqa xmm8, xmm7
	psrld xmm8, 8
	pand xmm8, xmm0
	paddd xmm5, xmm8
	movdqa xmm8, xmm7
	psrld xmm8, 16
	pand xmm8, xmm0
	paddd xmm4, xmm8
	psrld xmm7, 24
	paddd xmm3, xmm7
	add rax, 4
	cmp r14, rax
	jne .L115ae0
	pshufd xmm7, xmm6, 238
	paddd xmm7, xmm6
	pshufd xmm6, xmm7, 85
	paddd xmm6, xmm7
	movd eax, xmm6
	pshufd xmm6, xmm5, 238
	paddd xmm6, xmm5
	pshufd xmm5, xmm6, 85
	paddd xmm5, xmm6
	movd edi, xmm5
	pshufd xmm5, xmm4, 238
	paddd xmm5, xmm4
	pshufd xmm4, xmm5, 85
	paddd xmm4, xmm5
	movd esi, xmm4
	pshufd xmm4, xmm3, 238
	paddd xmm4, xmm3
	pshufd xmm3, xmm4, 85
	paddd xmm3, xmm4
	movd ecx, xmm3
	pshufd xmm3, xmm2, 238
	paddd xmm3, xmm2
	pshufd xmm2, xmm3, 85
	paddd xmm2, xmm3
	movd r15d, xmm2
	mov r9, qword ptr [rbp - 56]
	cmp qword ptr [rbp - 48], r14
	je .L115a90
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L115bc0:
	mov ebx, dword ptr [r13 + 4*r9]
	movzx r11d, bl
	add eax, r11d
	movzx edx, bh
	add edi, edx
	mov edx, ebx
	shr edx, 16
	movzx edx, dl
	add esi, edx
	shr ebx, 24
	add ecx, ebx
	inc r9
	inc r15d
	cmp r9, r10
	jl .L115bc0
	jmp .L115a90
.L115bf0:
	mov r9d, r15d
	shr r9d
	add eax, r9d
	xor edx, edx
	div r15d
	mov r8d, eax
	add edi, r9d
	mov eax, edi
	xor edx, edx
	div r15d
	mov edi, eax
	shl edi, 8
	or edi, r8d
	add esi, r9d
	mov eax, esi
	xor edx, edx
	div r15d
	mov esi, eax
	shl esi, 16
	or esi, edi
	add ecx, r9d
	mov eax, ecx
	xor edx, edx
	div r15d
	shl eax, 24
	or eax, esi
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size average_pixel_region, . - average_pixel_region
.endif

// Allocates and fills tiles for a range of a picture.
.ifndef FROM_C_allocate_blur_tiles
	.section .text.allocate_blur_tiles,"ax",@progbits
	.globl allocate_blur_tiles
	.type allocate_blur_tiles,@function
allocate_blur_tiles:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp edx, esi
	jle .L115c98
	mov ebx, edx
	mov r15d, esi
	mov r14, rdi
	mov rax, qword ptr [rdi]
	movsxd rcx, esi
	movsxd rsi, edx
	mov rdx, rsi
	sub rdx, rcx
	dec rsi
	cmp rsi, rcx
	jne .L115cba
	xor r12d, r12d
.L115c74:
	test dl, 1
	je .L115d26
	mov rax, qword ptr [rax + 8*rcx]
	test rax, rax
	je .L115d21
	mov eax, dword ptr [rax + 20488]
	shr eax, 31
	jmp .L115d23
.L115c98:
	mov edi, 1
	call count_free_blur_tiles
	test eax, eax
	setns r12b
.L115ca8:
	mov eax, r12d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L115cba:
	mov rsi, rdx
	and rsi, -2
	xor r12d, r12d
	jmp .L115cf3
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L115cd0:
	mov r8d, dword ptr [r8 + 20488]
	shr r8d, 31
.L115cdb:
	movzx edi, dil
	add r12d, edi
	movzx edi, r8b
	add r12d, edi
	add rcx, 2
	add rsi, -2
	je .L115c74
.L115cf3:
	mov rdi, qword ptr [rax + 8*rcx]
	test rdi, rdi
	je .L115d10
	mov edi, dword ptr [rdi + 20488]
	shr edi, 31
	jmp .L115d12
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L115d10:
	xor edi, edi
.L115d12:
	mov r8, qword ptr [rax + 8*rcx + 8]
	test r8, r8
	jne .L115cd0
	xor r8d, r8d
	jmp .L115cdb
.L115d21:
	xor eax, eax
.L115d23:
	add r12d, eax
.L115d26:
	mov edi, 1
	call count_free_blur_tiles
	cmp r12d, eax
	setle r12b
	jg .L115ca8
	sub ebx, r15d
	jle .L115ca8
	movsxd r13, r15d
	jmp .L115d5b
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L115d50:
	inc r13
	dec ebx
	je .L115ca8
.L115d5b:
	mov rax, qword ptr [r14]
	mov r15, qword ptr [rax + 8*r13]
	test r15, r15
	je .L115d50
	cmp dword ptr [r15 + 20488], 0
	jns .L115d50
	mov edi, 1
	call claim_blur_tile
	mov dword ptr [r15 + 20488], eax
	mov edi, eax
	mov rsi, r15
	call write_blur_tile_pixels
	inc qword ptr [rip + overlay_block_480838]
	jmp .L115d50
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
	.size allocate_blur_tiles, . - allocate_blur_tiles
.endif

// Unsure: thin wrapper around a memory copy.
.ifndef FROM_C_copy_block_for_blur
	.section .text.copy_block_for_blur,"ax",@progbits
	.globl copy_block_for_blur
	.type copy_block_for_blur,@function
copy_block_for_blur:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	lea rdi, [rip + overlay_long_480890]
	mov edx, 176
	pop rbp
	jmp memcpy_import
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size copy_block_for_blur, . - copy_block_for_blur
.endif

// Saves the two memory function pointers.
.ifndef FROM_C_store_blur_memory_functions
	.section .text.store_blur_memory_functions,"ax",@progbits
	.globl store_blur_memory_functions
	.type store_blur_memory_functions,@function
store_blur_memory_functions:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + overlay_long_480940], rdi
	mov qword ptr [rip + overlay_long_480948], rsi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size store_blur_memory_functions, . - store_blur_memory_functions
.endif

// Counts used tiles and loads or unloads tile pages as needed.
.ifndef FROM_C_prepare_blur_tile_pool
	.section .text.prepare_blur_tile_pool,"ax",@progbits
	.globl prepare_blur_tile_pool
	.type prepare_blur_tile_pool,@function
prepare_blur_tile_pool:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 56], rdi
	mov dword ptr [rdi], 0
	inc qword ptr [rip + overlay_long_480950]
	cmp byte ptr [rip + overlay_byte_480958], 0
	je .L115ef2
	cmp byte ptr [rip + overlay_byte_480a70], 1
	jne .L116254
.L115e1c:
	xor edx, edx
	mov ecx, 112
	lea rax, [rip + overlay_data_480a80]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L115e30:
	movzx esi, byte ptr [rcx + rax - 112]
	add esi, edx
	movzx edx, byte ptr [rcx + rax - 96]
	movzx edi, byte ptr [rcx + rax - 80]
	add edi, edx
	add edi, esi
	movzx edx, byte ptr [rcx + rax - 64]
	movzx esi, byte ptr [rcx + rax - 48]
	add esi, edx
	movzx r8d, byte ptr [rcx + rax - 32]
	add r8d, esi
	add r8d, edi
	movzx esi, byte ptr [rcx + rax - 16]
	movzx edx, byte ptr [rcx + rax]
	add edx, esi
	add edx, r8d
	sub rcx, -128
	cmp rcx, 6000
	jne .L115e30
	cmp qword ptr [rip + overlay_long_480998], 0
	mov cl, 1
	jne .L115ea3
	cmp qword ptr [rip + overlay_long_4809a0], 0
	jne .L115ea3
	cmp qword ptr [rip + overlay_long_4809a8], 0
	jne .L115ea3
	cmp qword ptr [rip + overlay_long_4809b0], 0
	setne cl
.L115ea3:
	cmp edx, 57
	setae dl
	xor esi, esi
	jmp .L115ebd
	nop dword ptr [rax]
.L115eb0:
	add rsi, 64
	cmp rsi, 4096
	je .L115f10
.L115ebd:
	mov edi, edx
	mov dl, 1
	test dil, 1
	jne .L115eb0
	cmp byte ptr [rsi + rax + 1792], 0
	jne .L115eb0
	cmp byte ptr [rsi + rax + 1808], 0
	jne .L115eb0
	cmp byte ptr [rsi + rax + 1824], 0
	jne .L115eb0
	cmp byte ptr [rsi + rax + 1840], 0
	setne dl
	jmp .L115eb0
.L115ef2:
	cmp byte ptr [rip + overlay_byte_482180], 0
	je .L115f3d
.L115efb:
	xor r14d, r14d
.L115efe:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L115f10:
	cmp byte ptr [rip + overlay_byte_480a71], 0
	setne al
	or cl, al
	je .L11612a
	mov rax, qword ptr [rip + overlay_long_480950]
	test dl, dl
	jne .L116173
	mov rcx, qword ptr [rip + overlay_long_480a78]
	jmp .L11617d
.L115f3d:
	call get_texture_lookup_function
	test rax, rax
	je .L115efb
	mov rdi, qword ptr [rip + overlay_long_480890]
	xor r14d, r14d
	test rdi, rdi
	je .L115efe
	mov esi, dword ptr [rip + overlay_int_480898]
	test esi, esi
	je .L115efe
	call rax
	test rax, rax
	je .L115efb
	mov rdi, rax
	mov esi, 512
	call resolve_game_picture_handle
	xor r14d, r14d
	test rax, rax
	je .L115efe
	cmp byte ptr [rip + overlay_byte_482181], 0
	jne .L115efe
	call get_texture_lookup_function
	test rax, rax
	je .L115efb
	mov rdi, qword ptr [rip + overlay_long_4808a0]
	xor r14d, r14d
	test rdi, rdi
	je .L115efe
	mov esi, dword ptr [rip + overlay_int_4808a8]
	test esi, esi
	je .L115efe
	call rax
	test rax, rax
	je .L115efb
	mov rdi, rax
	mov esi, 512
	call resolve_game_picture_handle
	xor r14d, r14d
	test rax, rax
	je .L115efe
	cmp byte ptr [rip + overlay_byte_482182], 0
	jne .L115efe
	call get_texture_lookup_function
	test rax, rax
	je .L115efb
	mov rdi, qword ptr [rip + overlay_long_4808b0]
	xor r14d, r14d
	test rdi, rdi
	je .L115efe
	mov esi, dword ptr [rip + overlay_int_4808b8]
	test esi, esi
	je .L115efe
	call rax
	test rax, rax
	je .L115efb
	mov rdi, rax
	mov esi, 512
	call resolve_game_picture_handle
	xor r14d, r14d
	test rax, rax
	je .L115efe
	cmp byte ptr [rip + overlay_byte_482183], 0
	jne .L115efe
	call get_texture_lookup_function
	test rax, rax
	je .L115efb
	mov rdi, qword ptr [rip + overlay_long_4808c0]
	xor r14d, r14d
	test rdi, rdi
	je .L115efe
	mov esi, dword ptr [rip + overlay_int_4808c8]
	test esi, esi
	je .L115efe
	call rax
	test rax, rax
	je .L115efb
	mov rdi, rax
	mov esi, 512
	call resolve_game_picture_handle
	xor r14d, r14d
	test rax, rax
	je .L115efe
	xor edi, edi
	call load_blur_page
	test al, al
	je .L115efe
	mov r15d, 1
	mov edi, 1
	call load_blur_page
	test al, al
	je .L1163a7
	mov r15d, 2
	mov edi, 2
	call load_blur_page
	test al, al
	je .L1163a7
	mov r15d, 3
	mov edi, 3
	call load_blur_page
	test al, al
	je .L1163a7
	mov edi, 4
	call load_blur_page
	mov edi, 5
	call load_blur_page
	mov edi, 6
	call load_blur_page
	mov byte ptr [rip + overlay_byte_480958], 1
	cmp byte ptr [rip + overlay_byte_480a70], 1
	je .L115e1c
	jmp .L116254
.L11612a:
	mov edi, 7
	call load_blur_page
	mov r14d, eax
	mov edi, 8
	call load_blur_page
	mov r15d, eax
	or r15b, r14b
	mov edi, 9
	call load_blur_page
	mov r14d, eax
	mov edi, 10
	call load_blur_page
	or al, r14b
	or al, r15b
	xor al, 1
	mov byte ptr [rip + overlay_byte_480a71], al
	mov rax, qword ptr [rip + overlay_long_480950]
.L116173:
	mov qword ptr [rip + overlay_long_480a78], rax
	mov rcx, rax
.L11617d:
	sub rax, rcx
	cmp rax, 60
	jb .L116254
	mov edi, 7
	call flush_or_drop_blur_page
	mov rdi, qword ptr [rip + overlay_long_4821c8]
	test rdi, rdi
	je .L1161ae
	mov rax, qword ptr [rip + overlay_long_480948]
	test rax, rax
	je .L1161ae
	call rax
.L1161ae:
	mov qword ptr [rip + overlay_long_4821c8], 0
	mov edi, 8
	call flush_or_drop_blur_page
	mov rdi, qword ptr [rip + overlay_long_4821d0]
	test rdi, rdi
	je .L1161dd
	mov rax, qword ptr [rip + overlay_long_480948]
	test rax, rax
	je .L1161dd
	call rax
.L1161dd:
	mov qword ptr [rip + overlay_long_4821d0], 0
	mov edi, 9
	call flush_or_drop_blur_page
	mov rdi, qword ptr [rip + overlay_long_4821d8]
	test rdi, rdi
	je .L11620c
	mov rax, qword ptr [rip + overlay_long_480948]
	test rax, rax
	je .L11620c
	call rax
.L11620c:
	mov qword ptr [rip + overlay_long_4821d8], 0
	mov edi, 10
	call flush_or_drop_blur_page
	mov rdi, qword ptr [rip + overlay_long_4821e0]
	test rdi, rdi
	je .L11623b
	mov rax, qword ptr [rip + overlay_long_480948]
	test rax, rax
	je .L11623b
	call rax
.L11623b:
	mov qword ptr [rip + overlay_long_4821e0], 0
	mov byte ptr [rip + overlay_byte_480a71], 0
	mov byte ptr [rip + overlay_byte_480a70], 0
.L116254:
	mov rcx, -1
	lea r15, [rip + overlay_data_4809c0]
	xor r13d, r13d
	lea r14, [rip + overlay_data_480960]
	jmp .L1162d6
	.byte 0x66,0x90
.L116270:
	cmp rcx, 7
	mov qword ptr [r13 + r14], rax
	lea rcx, [rip + overlay_data_482190]
	mov rdi, qword ptr [r13 + rcx]
	mov edx, 1048576
	mov ecx, 262144
	cmovb rdx, rcx
	mov rsi, rax
	call memcpy_import
	mov rsi, qword ptr [r13 + r14]
	mov edx, 16
	mov rdi, r15
	call memcpy_import
	inc r12b
	mov eax, 1
	mov ecx, r12d
	shl eax, cl
	mov rcx, qword ptr [rbp - 56]
	or dword ptr [rcx], eax
	mov rcx, qword ptr [rbp - 48]
.L1162c4:
	add r15, 16
	add r13, 8
	cmp rcx, 10
	je .L11639e
.L1162d6:
	mov r12, rcx
	inc rcx
	cmp qword ptr [r13 + r14], 0
	je .L1162c4
	lea rax, [rip + overlay_byte_482180]
	cmp byte ptr [r12 + rax + 1], 0
	jne .L115efb
	mov qword ptr [rbp - 48], rcx
	call get_texture_lookup_function
	test rax, rax
	je .L115efb
	mov rbx, r14
	lea rcx, [rip + overlay_long_480890]
	mov rdi, qword ptr [rcx + 2*r13]
	xor r14d, r14d
	test rdi, rdi
	je .L115efe
	mov esi, dword ptr [rcx + 2*r13 + 8]
	test esi, esi
	je .L115efe
	call rax
	test rax, rax
	je .L115efb
	xor esi, esi
	cmp qword ptr [rbp - 48], 7
	setae sil
	shl esi, 9
	add esi, 512
	mov rdi, rax
	call resolve_game_picture_handle
	test rax, rax
	je .L115efb
	mov r14, rbx
	cmp qword ptr [r13 + rbx], rax
	mov rcx, qword ptr [rbp - 48]
	jne .L116270
	mov edx, 16
	mov rdi, rax
	mov rsi, r15
	mov r14, rax
	call memcmp
	mov ecx, eax
	mov rax, r14
	mov r14, rbx
	test ecx, ecx
	mov rcx, qword ptr [rbp - 48]
	jne .L116270
	jmp .L1162c4
.L11639e:
	setae r14b
	jmp .L115efe
.L1163a7:
	dec r15d
	xor r14d, r14d
.L1163ad:
	mov edi, r15d
	call flush_or_drop_blur_page
	add r15d, -1
	jb .L1163ad
	jmp .L115efe
	.size prepare_blur_tile_pool, . - prepare_blur_tile_pool
.endif

// Finds the pictures for each tile page and clears them for use.
.ifndef FROM_C_load_missing_blur_pages
	.section .text.load_missing_blur_pages,"ax",@progbits
	.globl load_missing_blur_pages
	.type load_missing_blur_pages,@function
load_missing_blur_pages:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor r14d, r14d
	lea r15, [rip + overlay_int_480898]
	lea r12, [rip + overlay_byte_482180]
	xor ebx, ebx
	jmp .L116419
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1163f0:
	add ebx, ecx
	inc r14
	cmp byte ptr [rip + overlay_byte_480a71], 0
	sete al
	and al, byte ptr [rip + overlay_byte_480a70]
	movzx eax, al
	lea rax, [4*rax + 7]
	add r15, 16
	cmp r14, rax
	jae .L11648d
.L116419:
	cmp byte ptr [r14 + r12], 0
	mov ecx, 0
	jne .L1163f0
	call get_texture_lookup_function
	mov ecx, 0
	test rax, rax
	je .L1163f0
	mov rdi, qword ptr [r15 - 8]
	test rdi, rdi
	je .L1163f0
	mov esi, dword ptr [r15]
	test esi, esi
	je .L1163f0
	call rax
	mov ecx, 0
	test rax, rax
	je .L1163f0
	xor esi, esi
	cmp r14, 7
	setae sil
	mov r13d, 64
	mov ecx, 16
	cmovb r13d, ecx
	shl esi, 9
	add esi, 512
	mov rdi, rax
	call resolve_game_picture_handle
	xor ecx, ecx
	test rax, rax
	je .L1163f0
	mov ecx, r13d
	jmp .L1163f0
.L11648d:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size load_missing_blur_pages, . - load_missing_blur_pages
.endif

// Marks the tile pool as wanted and notes the frame.
.ifndef FROM_C_start_blur_pool
	.section .text.start_blur_pool,"ax",@progbits
	.globl start_blur_pool
	.type start_blur_pool,@function
start_blur_pool:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + overlay_byte_480a70], 0
	jne .L1164c2
	mov byte ptr [rip + overlay_byte_480a70], 1
	mov rax, qword ptr [rip + overlay_long_480950]
	mov qword ptr [rip + overlay_long_480a78], rax
.L1164c2:
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size start_blur_pool, . - start_blur_pool
.endif

// Counts tiles that are free and old enough to reuse.
.ifndef FROM_C_count_free_blur_tiles
	.section .text.count_free_blur_tiles,"ax",@progbits
	.globl count_free_blur_tiles
	.type count_free_blur_tiles,@function
count_free_blur_tiles:
	push rbp
	mov rbp, rsp
	mov ecx, 8
	xor edx, edx
	mov rsi, qword ptr [rip + overlay_long_480950]
	lea r8, [rip + overlay_data_480a80]
	lea r9, [rip + overlay_data_480960]
	xor eax, eax
	jmp .L116519
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L116500:
	xor r10d, r10d
.L116503:
	movzx r10d, r10b
	add eax, r10d
	add rcx, 16
	inc edx
	cmp rcx, 5896
	je .L116573
.L116519:
	cmp byte ptr [rcx + r8 - 8], 0
	jne .L116500
	cmp edx, 111
	jg .L116536
	lea r10d, [rdx + 15]
	test edx, edx
	cmovns r10d, edx
	sar r10d, 4
	jmp .L116542
.L116536:
	lea r10d, [rdx - 112]
	shr r10d, 6
	add r10d, 7
.L116542:
	movsxd r10, r10d
	cmp qword ptr [r9 + 8*r10], 0
	setne r10b
	je .L116503
	test dil, dil
	je .L116503
	mov r10, qword ptr [rcx + r8]
	test r10, r10
	je .L11656e
	mov r11, rsi
	sub r11, r10
	cmp r11, 4
	setae r10b
	jmp .L116503
.L11656e:
	mov r10b, 1
	jmp .L116503
.L116573:
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size count_free_blur_tiles, . - count_free_blur_tiles
.endif

// Takes the first usable free tile and returns its number.
.ifndef FROM_C_claim_blur_tile
	.section .text.claim_blur_tile,"ax",@progbits
	.globl claim_blur_tile
	.type claim_blur_tile,@function
claim_blur_tile:
	push rbp
	mov rbp, rsp
	lea rcx, [rip + overlay_data_480a80]
	mov rdx, qword ptr [rip + overlay_long_480950]
	xor eax, eax
	lea rsi, [rip + overlay_data_480960]
	jmp .L1165bf
.L11659d:
	test r8, r8
	jne .L116602
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1165b0:
	inc rax
	add rcx, 16
	cmp rax, 368
	je .L116607
.L1165bf:
	cmp byte ptr [rcx], 0
	jne .L1165b0
	lea r8, [rax - 112]
	mov r9d, eax
	shr r9d, 4
	shr r8d, 6
	add r8d, 7
	cmp rax, 112
	cmovb r8d, r9d
	mov r8, qword ptr [rsi + 8*r8]
	test r8, r8
	je .L11659d
	test dil, dil
	je .L11659d
	mov r8, qword ptr [rcx + 8]
	test r8, r8
	je .L116602
	mov r9, rdx
	sub r9, r8
	cmp r9, 3
	jbe .L1165b0
.L116602:
	mov byte ptr [rcx], 1
	pop rbp
	ret
.L116607:
	mov eax, 4294967295
	pop rbp
	ret
	.byte 0x66,0x90
	.size claim_blur_tile, . - claim_blur_tile
.endif

// Marks a tile free and notes the frame.
.ifndef FROM_C_release_blur_tile
	.section .text.release_blur_tile,"ax",@progbits
	.globl release_blur_tile
	.type release_blur_tile,@function
release_blur_tile:
	push rbp
	mov rbp, rsp
	test edi, edi
	js .L116635
	mov rax, qword ptr [rip + overlay_long_480950]
	mov ecx, edi
	shl rcx, 4
	lea rdx, [rip + overlay_data_480a80]
	mov byte ptr [rcx + rdx], 0
	mov qword ptr [rcx + rdx + 8], rax
.L116635:
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size release_blur_tile, . - release_blur_tile
.endif

// Sums the used flags of all tiles.
.ifndef FROM_C_count_used_blur_tiles
	.section .text.count_used_blur_tiles,"ax",@progbits
	.globl count_used_blur_tiles
	.type count_used_blur_tiles,@function
count_used_blur_tiles:
	push rbp
	mov rbp, rsp
	xor eax, eax
	mov ecx, 112
	lea rdx, [rip + overlay_data_480a80]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L116660:
	movzx esi, byte ptr [rcx + rdx - 112]
	add esi, eax
	movzx eax, byte ptr [rcx + rdx - 96]
	movzx edi, byte ptr [rcx + rdx - 80]
	add edi, eax
	add edi, esi
	movzx eax, byte ptr [rcx + rdx - 64]
	movzx esi, byte ptr [rcx + rdx - 48]
	add esi, eax
	movzx r8d, byte ptr [rcx + rdx - 32]
	add r8d, esi
	add r8d, edi
	movzx esi, byte ptr [rcx + rdx - 16]
	movzx eax, byte ptr [rcx + rdx]
	add eax, esi
	add eax, r8d
	sub rcx, -128
	cmp rcx, 6000
	jne .L116660
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size count_used_blur_tiles, . - count_used_blur_tiles
.endif

// Computes the pixel position of a tile within its page.
.ifndef FROM_C_get_blur_tile_position
	.section .text.get_blur_tile_position,"ax",@progbits
	.globl get_blur_tile_position
	.type get_blur_tile_position,@function
get_blur_tile_position:
	push rbp
	mov rbp, rsp
	mov rcx, rdx
	mov eax, edi
	cmp edi, 111
	jg .L1166cb
	lea edx, [rax + 15]
	test eax, eax
	cmovns edx, eax
	sar edx, 4
	jmp .L1166d4
.L1166cb:
	lea edx, [rax - 112]
	shr edx, 6
	add edx, 7
.L1166d4:
	mov edi, edx
	shl edi, 4
	mov r8d, edx
	shl r8d, 6
	add r8d, 4294966960
	cmp edx, 8
	cmovl r8d, edi
	sub eax, r8d
	xor edi, edi
	cmp edx, 7
	setge dil
	lea edi, [4*rdi + 4]
	cdq
	idiv edi
	shl edx, 7
	mov dword ptr [rsi], edx
	shl eax, 7
	mov dword ptr [rcx], eax
	pop rbp
	ret
	.size get_blur_tile_position, . - get_blur_tile_position
.endif

// Returns 512 or 1024 depending on the tile number.
.ifndef FROM_C_get_blur_page_size
	.section .text.get_blur_page_size,"ax",@progbits
	.globl get_blur_page_size
	.type get_blur_page_size,@function
get_blur_page_size:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp edi, 112
	setge al
	shl eax, 9
	add eax, 512
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_blur_page_size, . - get_blur_page_size
.endif

// Returns the page number of a tile.
.ifndef FROM_C_get_blur_tile_page
	.section .text.get_blur_tile_page,"ax",@progbits
	.globl get_blur_tile_page
	.type get_blur_tile_page,@function
get_blur_tile_page:
	push rbp
	mov rbp, rsp
	cmp edi, 111
	jg .L116746
	lea eax, [rdi + 15]
	test edi, edi
	cmovns eax, edi
	sar eax, 4
	pop rbp
	ret
.L116746:
	add edi, -112
	shr edi, 6
	add edi, 7
	mov eax, edi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_blur_tile_page, . - get_blur_tile_page
.endif

// Returns the picture handle of the page holding a tile.
.ifndef FROM_C_get_blur_tile_picture
	.section .text.get_blur_tile_picture,"ax",@progbits
	.globl get_blur_tile_picture
	.type get_blur_tile_picture,@function
get_blur_tile_picture:
	push rbp
	mov rbp, rsp
	cmp edi, 111
	jg .L116776
	lea eax, [rdi + 15]
	test edi, edi
	cmovns eax, edi
	sar eax, 4
	jmp .L116781
.L116776:
	add edi, -112
	shr edi, 6
	add edi, 7
	mov eax, edi
.L116781:
	movsxd rcx, eax
	shl rcx, 4
	lea rdx, [rip + overlay_long_480890]
	mov rax, qword ptr [rcx + rdx]
	mov edx, dword ptr [rcx + rdx + 8]
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size get_blur_tile_picture, . - get_blur_tile_picture
.endif

// Copies a tile's pixels with borders into its page and flushes them.
.ifndef FROM_C_write_blur_tile_pixels
	.section .text.write_blur_tile_pixels,"ax",@progbits
	.globl write_blur_tile_pixels
	.type write_blur_tile_pixels,@function
write_blur_tile_pixels:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r13, rsi
	cmp edi, 111
	jg .L1167c6
	lea ecx, [rdi + 15]
	test edi, edi
	cmovns ecx, edi
	sar ecx, 4
	jmp .L1167cf
.L1167c6:
	lea ecx, [rdi - 112]
	shr ecx, 6
	add ecx, 7
.L1167cf:
	mov eax, ecx
	shl eax, 4
	mov edx, ecx
	shl edx, 6
	add edx, 4294966960
	cmp ecx, 8
	cmovl edx, eax
	mov eax, edi
	sub eax, edx
	xor edx, edx
	cmp ecx, 7
	setge dl
	lea ecx, [4*rdx + 4]
	cdq
	idiv ecx
	mov dword ptr [rbp - 44], edx
	mov qword ptr [rbp - 64], rax
	cmp edi, 111
	mov qword ptr [rbp - 96], rdi
	jg .L116818
	lea eax, [rdi + 15]
	test edi, edi
	cmovns eax, edi
	sar eax, 4
	jmp .L116821
.L116818:
	lea eax, [rdi - 112]
	shr eax, 6
	add eax, 7
.L116821:
	mov dword ptr [rbp - 76], eax
	movsxd r9, eax
	shl dword ptr [rbp - 44], 5
	mov rax, qword ptr [rbp - 64]
	shl eax, 5
	mov qword ptr [rbp - 64], rax
	xor eax, eax
	cmp r9d, 7
	setge al
	add eax, 3
	mov dword ptr [rbp - 52], eax
	xor edi, edi
	lea r8, [rip + overlay_data_480960]
	mov qword ptr [rbp - 88], r9
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L116860:
	mov eax, edi
	and eax, 4
	shl eax, 6
	mov ecx, edi
	and ecx, 8
	shl ecx, 7
	mov rdx, qword ptr [rbp - 64]
	add edx, edi
	mov qword ptr [rbp - 104], rdi
	shl edi, 4
	and edi, 48
	or edi, eax
	or edi, ecx
	mov dword ptr [rbp - 72], edi
	shr edx, 4
	mov ecx, dword ptr [rbp - 52]
	shl edx, cl
	mov dword ptr [rbp - 48], edx
	mov qword ptr [rbp - 112], r13
	xor r15d, r15d
	xor r14d, r14d
	xor ebx, ebx
	mov r12d, dword ptr [rbp - 44]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1168b0:
	mov eax, r15d
	and eax, 512
	or eax, dword ptr [rbp - 72]
	mov ecx, r14d
	and ecx, 2048
	mov edx, ebx
	and edx, 192
	or edx, eax
	or edx, ecx
	mov edi, r12d
	shr edi, 4
	add edi, dword ptr [rbp - 48]
	shl edi, 12
	or edi, edx
	add rdi, qword ptr [r8 + 8*r9]
	mov edx, 16
	mov rsi, r13
	call memcpy_import
	lea r8, [rip + overlay_data_480960]
	mov r9, qword ptr [rbp - 88]
	inc r12d
	add rbx, 64
	add r14d, 256
	sub r15d, -128
	add r13, 16
	cmp rbx, 2048
	jne .L1168b0
	mov rdi, qword ptr [rbp - 104]
	inc rdi
	mov r13, qword ptr [rbp - 112]
	add r13, 512
	cmp rdi, 32
	jne .L116860
	xor ecx, ecx
	jmp .L116952
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L116940:
	mov rcx, qword ptr [rbp - 72]
	lea eax, [rcx + 4]
	cmp ecx, 28
	mov ecx, eax
	jae .L1169fe
.L116952:
	mov rax, qword ptr [rbp - 64]
	lea edx, [rcx + rax]
	mov eax, ecx
	and eax, 4
	shl eax, 6
	mov qword ptr [rbp - 72], rcx
	mov r13d, ecx
	and r13d, 8
	shl r13d, 7
	or r13d, eax
	shr edx, 4
	mov ecx, dword ptr [rbp - 52]
	shl edx, cl
	mov dword ptr [rbp - 48], edx
	mov r14d, dword ptr [rbp - 44]
	xor r15d, r15d
	xor ebx, ebx
	xor r12d, r12d
	jmp .L1169aa
	.byte 0x0f,0x1f,0x40,0x00
.L116990:
	add r12d, 64
	sub ebx, -128
	add r15d, 256
	inc r14d
	cmp r12d, 2048
	je .L116940
.L1169aa:
	mov rdi, qword ptr [r8 + 8*r9]
	mov eax, ebx
	and eax, 512
	or eax, r13d
	mov ecx, r15d
	and ecx, 2048
	mov edx, r12d
	and edx, 192
	or edx, eax
	or edx, ecx
	mov eax, r14d
	shr eax, 4
	add eax, dword ptr [rbp - 48]
	shl eax, 12
	or eax, edx
	clflush byte ptr [rdi + rax]
	mov rcx, qword ptr [rip + long_1fbc98]
	test rcx, rcx
	je .L116990
	add rdi, rax
	call rcx
	lea r8, [rip + overlay_data_480960]
	mov r9, qword ptr [rbp - 88]
	jmp .L116990
.L1169fe:
	mfence
	mov edx, dword ptr [rbp - 76]
	mov eax, edx
	shl eax, 4
	mov ecx, edx
	shl ecx, 6
	add ecx, 4294966960
	cmp edx, 8
	cmovl ecx, eax
	cmp ecx, dword ptr [rbp - 96]
	jne .L116a4c
	mov rax, r9
	shl rax, 4
	lea rdi, [rip + overlay_data_4809c0]
	add rdi, rax
	mov rsi, qword ptr [r8 + 8*r9]
	mov edx, 16
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp memcpy_import
.L116a4c:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size write_blur_tile_pixels, . - write_blur_tile_pixels
.endif

// Frees all loaded page memory and resets the pool.
.ifndef FROM_C_unload_blur_pages
	.section .text.unload_blur_pages,"ax",@progbits
	.globl unload_blur_pages
	.type unload_blur_pages,@function
unload_blur_pages:
	push rbp
	mov rbp, rsp
	xor edi, edi
	call flush_or_drop_blur_page
	mov edi, 1
	call flush_or_drop_blur_page
	mov edi, 2
	call flush_or_drop_blur_page
	mov edi, 3
	call flush_or_drop_blur_page
	mov edi, 4
	call flush_or_drop_blur_page
	mov edi, 5
	call flush_or_drop_blur_page
	mov edi, 6
	call flush_or_drop_blur_page
	mov edi, 7
	call flush_or_drop_blur_page
	mov edi, 8
	call flush_or_drop_blur_page
	mov edi, 9
	call flush_or_drop_blur_page
	mov edi, 10
	call flush_or_drop_blur_page
	mov rdi, qword ptr [rip + overlay_long_4821c8]
	mov rax, qword ptr [rip + overlay_long_480948]
	test rdi, rdi
	je .L116af0
	test rax, rax
	je .L116af0
	call rax
	mov rax, qword ptr [rip + overlay_long_480948]
.L116af0:
	mov qword ptr [rip + overlay_long_4821c8], 0
	mov rdi, qword ptr [rip + overlay_long_4821d0]
	test rdi, rdi
	je .L116b15
	test rax, rax
	je .L116b15
	call rax
	mov rax, qword ptr [rip + overlay_long_480948]
.L116b15:
	mov qword ptr [rip + overlay_long_4821d0], 0
	mov rdi, qword ptr [rip + overlay_long_4821d8]
	test rdi, rdi
	je .L116b3a
	test rax, rax
	je .L116b3a
	call rax
	mov rax, qword ptr [rip + overlay_long_480948]
.L116b3a:
	mov qword ptr [rip + overlay_long_4821d8], 0
	mov rdi, qword ptr [rip + overlay_long_4821e0]
	test rdi, rdi
	je .L116b58
	test rax, rax
	je .L116b58
	call rax
.L116b58:
	mov qword ptr [rip + overlay_long_4821e0], 0
	mov byte ptr [rip + overlay_byte_480a71], 0
	mov byte ptr [rip + overlay_byte_480958], 0
	lea rdi, [rip + overlay_data_480a80]
	mov edx, 5888
	xor esi, esi
	pop rbp
	jmp memset
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size unload_blur_pages, . - unload_blur_pages
.endif

// Flushes a page's pixels to the graphics memory or forgets the page.
.ifndef FROM_C_flush_or_drop_blur_page
	.section .text.flush_or_drop_blur_page,"ax",@progbits
	.globl flush_or_drop_blur_page
	.type flush_or_drop_blur_page,@function
flush_or_drop_blur_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	movsxd r15, edi
	lea r12, [rip + overlay_data_480960]
	cmp qword ptr [r12 + 8*r15], 0
	je .L116cba
	mov ebx, edi
	lea rax, [rip + overlay_byte_482180]
	cmp byte ptr [r15 + rax], 0
	je .L116c50
.L116bc4:
	xor edi, edi
.L116bc6:
	cmp rdi, qword ptr [r12 + 8*r15]
	jne .L116cba
	mov rax, r15
	shl rax, 4
	lea rsi, [rip + overlay_data_4809c0]
	add rsi, rax
	mov edx, 16
	call memcmp
	test eax, eax
	jne .L116cba
	mov rdi, qword ptr [r12 + 8*r15]
	lea rax, [rip + overlay_data_482190]
	mov rsi, qword ptr [rax + 8*r15]
	cmp ebx, 7
	mov eax, 262144
	mov ebx, 1048576
	cmovl rbx, rax
	mov rdx, rbx
	call memcpy_import
	mov r14, qword ptr [r12 + 8*r15]
	add rbx, r14
	and r14, -64
	jmp .L116c34
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L116c30:
	add r14, 64
.L116c34:
	cmp r14, rbx
	jae .L116cb7
	clflush byte ptr [r14]
	mov rax, qword ptr [rip + long_1fbc98]
	test rax, rax
	je .L116c30
	mov rdi, r14
	call rax
	jmp .L116c30
.L116c50:
	call get_texture_lookup_function
	test rax, rax
	je .L116bc4
	mov rdx, r15
	shl rdx, 4
	lea rsi, [rip + overlay_long_480890]
	mov rcx, qword ptr [rdx + rsi]
	xor edi, edi
	test rcx, rcx
	je .L116bc6
	mov esi, dword ptr [rdx + rsi + 8]
	test esi, esi
	je .L116bc6
	mov rdi, rcx
	call rax
	test rax, rax
	je .L116bc4
	xor esi, esi
	cmp ebx, 7
	setge sil
	shl esi, 9
	add esi, 512
	mov rdi, rax
	call resolve_game_picture_handle
	mov rdi, rax
	jmp .L116bc6
.L116cb7:
	mfence
.L116cba:
	mov qword ptr [r12 + 8*r15], 0
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size flush_or_drop_blur_page, . - flush_or_drop_blur_page
.endif

// Sets the lost flag of the page matching a picture handle.
.ifndef FROM_C_store_blur_page_lost_flag
	.section .text.store_blur_page_lost_flag,"ax",@progbits
	.globl store_blur_page_lost_flag
	.type store_blur_page_lost_flag,@function
store_blur_page_lost_flag:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + overlay_long_480890], rdi
	jne .L116ceb
	cmp dword ptr [rip + overlay_int_480898], esi
	jne .L116ceb
	mov byte ptr [rip + overlay_byte_482180], dl
.L116ceb:
	cmp qword ptr [rip + overlay_long_4808a0], rdi
	jne .L116d02
	cmp dword ptr [rip + overlay_int_4808a8], esi
	jne .L116d02
	mov byte ptr [rip + overlay_byte_482181], dl
.L116d02:
	cmp qword ptr [rip + overlay_long_4808b0], rdi
	jne .L116d19
	cmp dword ptr [rip + overlay_int_4808b8], esi
	jne .L116d19
	mov byte ptr [rip + overlay_byte_482182], dl
.L116d19:
	cmp qword ptr [rip + overlay_long_4808c0], rdi
	jne .L116d30
	cmp dword ptr [rip + overlay_int_4808c8], esi
	jne .L116d30
	mov byte ptr [rip + overlay_byte_482183], dl
.L116d30:
	cmp qword ptr [rip + overlay_long_4808d0], rdi
	jne .L116d47
	cmp dword ptr [rip + overlay_int_4808d8], esi
	jne .L116d47
	mov byte ptr [rip + overlay_byte_482184], dl
.L116d47:
	cmp qword ptr [rip + overlay_long_4808e0], rdi
	jne .L116d5e
	cmp dword ptr [rip + overlay_int_4808e8], esi
	jne .L116d5e
	mov byte ptr [rip + overlay_byte_482185], dl
.L116d5e:
	cmp qword ptr [rip + overlay_long_4808f0], rdi
	jne .L116d75
	cmp dword ptr [rip + overlay_int_4808f8], esi
	jne .L116d75
	mov byte ptr [rip + overlay_byte_482186], dl
.L116d75:
	cmp qword ptr [rip + overlay_long_480900], rdi
	jne .L116d8c
	cmp dword ptr [rip + overlay_int_480908], esi
	jne .L116d8c
	mov byte ptr [rip + overlay_byte_482187], dl
.L116d8c:
	cmp qword ptr [rip + overlay_long_480910], rdi
	jne .L116da3
	cmp dword ptr [rip + overlay_int_480918], esi
	jne .L116da3
	mov byte ptr [rip + overlay_byte_482188], dl
.L116da3:
	cmp qword ptr [rip + overlay_long_480920], rdi
	jne .L116dba
	cmp dword ptr [rip + overlay_int_480928], esi
	jne .L116dba
	mov byte ptr [rip + overlay_byte_482189], dl
.L116dba:
	cmp qword ptr [rip + overlay_long_480930], rdi
	jne .L116dd1
	cmp dword ptr [rip + overlay_int_480938], esi
	jne .L116dd1
	mov byte ptr [rip + overlay_byte_48218a], dl
.L116dd1:
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size store_blur_page_lost_flag, . - store_blur_page_lost_flag
.endif

// Returns the lost flag of the page matching a picture handle.
.ifndef FROM_C_get_blur_page_lost_flag
	.section .text.get_blur_page_lost_flag,"ax",@progbits
	.globl get_blur_page_lost_flag
	.type get_blur_page_lost_flag,@function
get_blur_page_lost_flag:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + overlay_long_480890], rdi
	jne .L116dfc
	cmp dword ptr [rip + overlay_int_480898], esi
	jne .L116dfc
	xor ecx, ecx
	jmp .L116eea
.L116dfc:
	cmp qword ptr [rip + overlay_long_4808a0], rdi
	jne .L116e16
	mov ecx, 1
	cmp dword ptr [rip + overlay_int_4808a8], esi
	je .L116eea
.L116e16:
	cmp qword ptr [rip + overlay_long_4808b0], rdi
	jne .L116e30
	mov ecx, 2
	cmp dword ptr [rip + overlay_int_4808b8], esi
	je .L116eea
.L116e30:
	cmp qword ptr [rip + overlay_long_4808c0], rdi
	jne .L116e4a
	mov ecx, 3
	cmp dword ptr [rip + overlay_int_4808c8], esi
	je .L116eea
.L116e4a:
	cmp qword ptr [rip + overlay_long_4808d0], rdi
	jne .L116e64
	mov ecx, 4
	cmp dword ptr [rip + overlay_int_4808d8], esi
	je .L116eea
.L116e64:
	cmp qword ptr [rip + overlay_long_4808e0], rdi
	jne .L116e7a
	mov ecx, 5
	cmp dword ptr [rip + overlay_int_4808e8], esi
	je .L116eea
.L116e7a:
	cmp qword ptr [rip + overlay_long_4808f0], rdi
	jne .L116e90
	mov ecx, 6
	cmp dword ptr [rip + overlay_int_4808f8], esi
	je .L116eea
.L116e90:
	cmp qword ptr [rip + overlay_long_480900], rdi
	jne .L116ea6
	mov ecx, 7
	cmp dword ptr [rip + overlay_int_480908], esi
	je .L116eea
.L116ea6:
	cmp qword ptr [rip + overlay_long_480910], rdi
	jne .L116ebc
	mov ecx, 8
	cmp dword ptr [rip + overlay_int_480918], esi
	je .L116eea
.L116ebc:
	cmp qword ptr [rip + overlay_long_480920], rdi
	jne .L116ed2
	mov ecx, 9
	cmp dword ptr [rip + overlay_int_480928], esi
	je .L116eea
.L116ed2:
	xor eax, eax
	cmp qword ptr [rip + overlay_long_480930], rdi
	jne .L116efe
	mov ecx, 10
	cmp dword ptr [rip + overlay_int_480938], esi
	jne .L116efa
.L116eea:
	lea rax, [rip + overlay_byte_482180]
	cmp byte ptr [rcx + rax], 0
	setne dl
	mov al, 1
.L116efa:
	and al, dl
	pop rbp
	ret
.L116efe:
	jmp .L116efa
	.size get_blur_page_lost_flag, . - get_blur_page_lost_flag
.endif

// Frees page memory blocks and clears the pool state.
.ifndef FROM_C_release_blur_pages
	.section .text.release_blur_pages,"ax",@progbits
	.globl release_blur_pages
	.type release_blur_pages,@function
release_blur_pages:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rdi, [rip + overlay_byte_482180]
	xor ebx, ebx
	mov edx, 11
	xor esi, esi
	call memset
	mov rax, qword ptr [rip + overlay_long_480948]
	lea r14, [rip + overlay_data_482190]
	lea r15, [rip + overlay_data_480960]
	jmp .L116f5a
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L116f40:
	mov qword ptr [rbx + r14], 0
	mov qword ptr [rbx + r15], 0
	add rbx, 8
	cmp rbx, 88
	je .L116f73
.L116f5a:
	mov rdi, qword ptr [rbx + r14]
	test rdi, rdi
	je .L116f40
	test rax, rax
	je .L116f40
	call rax
	mov rax, qword ptr [rip + overlay_long_480948]
	jmp .L116f40
.L116f73:
	mov byte ptr [rip + overlay_byte_480a71], 0
	mov byte ptr [rip + overlay_byte_480a70], 0
	mov byte ptr [rip + overlay_byte_480958], 0
	mov qword ptr [rip + overlay_long_480a78], 0
	mov qword ptr [rip + overlay_long_480950], 0
	lea rdi, [rip + overlay_data_480a80]
	mov edx, 5888
	xor esi, esi
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp memset
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size release_blur_pages, . - release_blur_pages
.endif

// Looks up a page picture in the game and stores its pixel address.
.ifndef FROM_C_load_blur_page
	.section .text.load_blur_page,"ax",@progbits
	.globl load_blur_page
	.type load_blur_page,@function
load_blur_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movsxd r14, edi
	lea rax, [rip + overlay_byte_482180]
	cmp byte ptr [r14 + rax], 0
	je .L116ff0
.L116fdf:
	xor eax, eax
.L116fe1:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L116ff0:
	mov ebx, edi
	call get_texture_lookup_function
	test rax, rax
	je .L116fdf
	mov rcx, rax
	mov r15, r14
	shl r15, 4
	lea rdx, [rip + overlay_long_480890]
	mov rdi, qword ptr [r15 + rdx]
	xor eax, eax
	test rdi, rdi
	je .L116fe1
	mov esi, dword ptr [r15 + rdx + 8]
	test esi, esi
	je .L116fe1
	call rcx
	test rax, rax
	je .L116fdf
	xor esi, esi
	cmp ebx, 7
	setge sil
	shl esi, 9
	add esi, 512
	mov rdi, rax
	call resolve_game_picture_handle
	test rax, rax
	je .L116fdf
	lea r12, [rip + overlay_data_482190]
	mov rdi, qword ptr [r12 + 8*r14]
	test rdi, rdi
	je .L11709a
	cmp ebx, 7
	mov ecx, 262144
	mov edx, 1048576
	cmovl rdx, rcx
.L117068:
	lea rbx, [rip + overlay_data_480960]
	mov qword ptr [rbx + 8*r14], rax
	mov rsi, rax
	call memcpy_import
	lea rdi, [rip + overlay_data_4809c0]
	add rdi, r15
	mov rsi, qword ptr [rbx + 8*r14]
	mov edx, 16
	call memcpy_import
	mov al, 1
	jmp .L116fe1
.L11709a:
	mov rcx, qword ptr [rip + overlay_long_480940]
	test rcx, rcx
	je .L116fdf
	cmp ebx, 7
	mov edx, 262144
	mov ebx, 1048576
	cmovl rbx, rdx
	mov rdi, rbx
	mov r13, rax
	call rcx
	mov rdx, rbx
	mov rdi, rax
	mov rax, r13
	mov qword ptr [r12 + 8*r14], rdi
	test rdi, rdi
	jne .L117068
	jmp .L116fdf
	int3
	int3
	int3
	int3
	int3
	int3
	.size load_blur_page, . - load_blur_page
.endif

// Packs which drawing functions of the game are usable into one value.
.ifndef FROM_C_read_overlay_capabilities
	.section .text.read_overlay_capabilities,"ax",@progbits
	.globl read_overlay_capabilities
	.type read_overlay_capabilities,@function
read_overlay_capabilities:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xor ebx, ebx
	cmp qword ptr [rip + overlay_long_4846f0], 0
	je .L11b56c
	cmp dword ptr [rip + overlay_int_4846f8], 0
	je .L11b56c
	mov edi, 4
	call is_drawing_native_usable
	mov ebx, eax
.L11b56c:
	cmp qword ptr [rip + long_484710], 0
	je .L11b58a
	mov edi, 4
	call is_drawing_native_usable
	movzx r12d, al
	shl r12d, 8
	jmp .L11b58d
.L11b58a:
	xor r12d, r12d
.L11b58d:
	xor edi, edi
	call is_drawing_native_usable
	mov r14d, eax
	mov edi, 1
	call is_drawing_native_usable
	mov r15d, eax
	mov edi, 2
	call is_drawing_native_usable
	movzx ecx, al
	shl rcx, 40
	movzx edx, r15b
	shl rdx, 32
	movzx esi, r14b
	shl esi, 24
	movzx eax, bl
	or rax, r12
	or rax, rsi
	or rax, rdx
	or rax, rcx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size read_overlay_capabilities, . - read_overlay_capabilities
.endif

// Writes the two overlay entry points into a structure.
.ifndef FROM_C_fill_overlay_backend_table
	.section .text.fill_overlay_backend_table,"ax",@progbits
	.globl fill_overlay_backend_table
	.type fill_overlay_backend_table,@function
fill_overlay_backend_table:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 8], xmm0
	movups xmmword ptr [rdi + 24], xmm0
	lea rcx, [rip + prepare_overlay_frame]
	mov qword ptr [rdi], rcx
	lea rcx, [rip + render_overlay_with_backend]
	mov qword ptr [rdi + 16], rcx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size fill_overlay_backend_table, . - fill_overlay_backend_table
.endif

// Computes the frame's draw budget, updates report and picture uploads.
.ifndef FROM_C_prepare_overlay_frame
	.section .text.prepare_overlay_frame,"ax",@progbits
	.globl prepare_overlay_frame
	.type prepare_overlay_frame,@function
prepare_overlay_frame:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + overlay_byte_4846e0], 1
	mov eax, 2600
	cmp byte ptr [rip + overlay_byte_484724], 0
	jne .L11b64a
	call get_current_frame_value
	mov ecx, 400
	sub ecx, eax
	cmp ecx, 360
	mov edx, 360
	cmovl edx, ecx
	xor eax, eax
	test edx, edx
	cmovg eax, edx
.L11b64a:
	mov dword ptr [rip + overlay_int_4846e4], eax
	cmp byte ptr [rip + overlay_byte_4846e1], 1
	jne .L11b666
	cmp byte ptr [rip + overlay_byte_4846e8], 0
	jne .L11b6e6
.L11b666:
	mov byte ptr [rip + overlay_byte_4846e1], 1
	call advance_camera_read_frame
	cmp qword ptr [rip + long_484710], 0
	je .L11b6e6
	mov edi, 4
	call is_drawing_native_usable
	test al, al
	je .L11b6a8
	mov rdi, qword ptr [rip + long_484710]
	mov rsi, qword ptr [rip + overlay_long_484718]
	mov edx, dword ptr [rip + overlay_int_484720]
	call guard_call_with_fault_catch
	call update_guard_report_picture
.L11b6a8:
	cmp qword ptr [rip + long_484710], 0
	je .L11b6e6
	mov edi, 4
	call is_drawing_native_usable
	test al, al
	je .L11b6e6
	mov rdi, qword ptr [rip + long_484710]
	mov rsi, qword ptr [rip + overlay_long_484700]
	mov edx, dword ptr [rip + overlay_int_484708]
	call handle_texture_upload_call
	mov rdi, qword ptr [rip + long_484710]
	pop rbp
	jmp begin_overlay_picture_frame
.L11b6e6:
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size prepare_overlay_frame, . - prepare_overlay_frame
.endif

// Draws the list through the backend's four drawing functions.
.ifndef FROM_C_render_overlay_with_backend
	.section .text.render_overlay_with_backend,"ax",@progbits
	.globl render_overlay_with_backend
	.type render_overlay_with_backend,@function
render_overlay_with_backend:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov ebx, dword ptr [rip + overlay_int_4846e4]
	lea rax, [rip + draw_overlay_item_clipped]
	mov qword ptr [rbp - 72], rax
	lea rax, [rip + draw_rectangle_item]
	mov qword ptr [rbp - 64], rax
	lea rax, [rip + draw_sprite_item_clipped]
	mov qword ptr [rbp - 56], rax
	lea rax, [rip + draw_picture_item]
	mov qword ptr [rbp - 48], rax
	xor eax, eax
	cmp qword ptr [rip + overlay_long_4846f0], 0
	je .L11b794
	cmp dword ptr [rip + overlay_int_4846f8], 0
	je .L11b794
	mov r14, rdi
	mov r15, rsi
	mov r12, rdx
	mov edi, 4
	call is_drawing_native_usable
	mov ecx, eax
	xor eax, eax
	test cl, cl
	je .L11b78b
	cmp qword ptr [rip + long_484710], 0
	mov rdx, r12
	mov rsi, r15
	mov rdi, r14
	je .L11b794
	mov edi, 4
	call is_drawing_native_usable
	test al, al
	je .L11b789
	call is_inside_guarded_call
	jmp .L11b78b
.L11b789:
	xor eax, eax
.L11b78b:
	mov rdx, r12
	mov rsi, r15
	mov rdi, r14
.L11b794:
	mov byte ptr [rbp - 40], al
	lea r8, [rbp - 72]
	mov ecx, ebx
	call render_overlay_draw_list
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size render_overlay_with_backend, . - render_overlay_with_backend
.endif

// Copies the overlay counters to the caller.
.ifndef FROM_C_get_overlay_statistics
	.section .text.get_overlay_statistics,"ax",@progbits
	.globl get_overlay_statistics
	.type get_overlay_statistics,@function
get_overlay_statistics:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rcx, qword ptr [rip + overlay_long_4846d8]
	mov qword ptr [rdi + 32], rcx
	movups xmm0, xmmword ptr [rip + overlay_block_4846c8]
	movups xmmword ptr [rdi + 16], xmm0
	movups xmm0, xmmword ptr [rip + overlay_block_4846b8]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size get_overlay_statistics, . - get_overlay_statistics
.endif

// Asks the game for resolution and aspect ratio and updates the screen size.
.ifndef FROM_C_read_game_screen_shape
	.section .text.read_game_screen_shape,"ax",@progbits
	.globl read_game_screen_shape
	.type read_game_screen_shape,@function
read_game_screen_shape:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 144
	call read_overlay_capabilities
	mov r14, rax
	call get_screen_size
	mov rbx, rax
	bt r14, 32
	jb .L11b8a4
.L11b809:
	test r14d, 16777216
	je .L11b921
	lea rcx, [rbp - 160]
	xor edi, edi
	xor esi, esi
	xor edx, edx
	call call_drawing_native
	test al, al
	jne .L11b921
	mov eax, dword ptr [rbp - 160]
	mov dword ptr [rbp - 24], eax
	lea rdi, [rbp - 20]
	lea rsi, [rbp - 24]
	mov edx, 4
	call memcpy_import
	movss xmm0, dword ptr [rbp - 20]
	ucomiss xmm0, dword ptr [rip + int_16c700]
	jbe .L11b921
	movss xmm1, dword ptr [rip + int_16c888]
	ucomiss xmm1, xmm0
	jbe .L11b921
	mov rax, rbx
	shr rax, 32
	mov eax, eax
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	mulss xmm1, xmm0
	addss xmm1, dword ptr [rip + int_16c700]
	cvttss2si rax, xmm1
	movabs rcx, -4294967296
	and rcx, rbx
	mov edi, eax
	or rdi, rcx
	jmp .L11b91c
.L11b8a4:
	mov dword ptr [rbp - 24], 0
	mov dword ptr [rbp - 20], 0
	lea rax, [rbp - 24]
	mov qword ptr [rbp - 160], rax
	lea rax, [rbp - 20]
	mov qword ptr [rbp - 152], rax
	lea rsi, [rbp - 160]
	mov edx, 2
	mov edi, 1
	xor ecx, ecx
	call call_drawing_native
	test al, al
	jne .L11b809
	mov eax, dword ptr [rbp - 24]
	test eax, eax
	jle .L11b809
	mov edi, dword ptr [rbp - 20]
	test edi, edi
	jle .L11b809
	cmp eax, 16384
	ja .L11b809
	cmp edi, 16384
	ja .L11b809
	shl rdi, 32
	or rdi, rax
.L11b91c:
	call set_screen_size
.L11b921:
	add rsp, 144
	pop rbx
	pop r14
	pop rbp
	ret
	nop dword ptr [rax]
	.size read_game_screen_shape, . - read_game_screen_shape
.endif

// Prepares the frame if not done yet.
.ifndef FROM_C_ensure_overlay_frame_prepared
	.section .text.ensure_overlay_frame_prepared,"ax",@progbits
	.globl ensure_overlay_frame_prepared
	.type ensure_overlay_frame_prepared,@function
ensure_overlay_frame_prepared:
	cmp byte ptr [rip + overlay_byte_4846e0], 0
	je .L11b93a
	ret
.L11b93a:
	push rbp
	mov rbp, rsp
	call get_screen_size
	call get_frame_count
	pop rbp
	jmp prepare_overlay_frame
	.byte 0x66,0x90
	.size ensure_overlay_frame_prepared, . - ensure_overlay_frame_prepared
.endif

// Draws one item without extra clipping.
.ifndef FROM_C_draw_overlay_item
	.section .text.draw_overlay_item,"ax",@progbits
	.globl draw_overlay_item
	.type draw_overlay_item,@function
draw_overlay_item:
	push rbp
	mov rbp, rsp
	xor edx, edx
	pop rbp
	.byte 0xeb,0x07
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size draw_overlay_item, . - draw_overlay_item
.endif

// Draws one queued item by type with its clip rectangle.
.ifndef FROM_C_draw_overlay_item_clipped
	.section .text.draw_overlay_item_clipped,"ax",@progbits
	.globl draw_overlay_item_clipped
	.type draw_overlay_item_clipped,@function
draw_overlay_item_clipped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov rbx, rdi
	lea rax, [rdi + 48]
	xor ecx, ecx
	cmp byte ptr [rdi + 44], 0
	cmovne rcx, rax
	mov r14, rsi
	mov qword ptr [rip + overlay_long_484728], rcx
	movzx eax, byte ptr [rdi]
	cmp eax, 2
	je .L11ba1f
	test eax, eax
	jne .L11bafb
	cmp qword ptr [rip + overlay_long_4846f0], 0
	je .L11bcef
	cmp dword ptr [rip + overlay_int_4846f8], 0
	je .L11bcef
	mov edi, 4
	call is_drawing_native_usable
	test al, al
	je .L11bcef
	mov rdi, qword ptr [rip + overlay_long_4846f0]
	mov esi, dword ptr [rip + overlay_int_4846f8]
	movss xmm0, dword ptr [rbx + 8]
	movss xmm1, dword ptr [rbx + 12]
	movss xmm2, dword ptr [rbx + 16]
	movss xmm3, dword ptr [rbx + 20]
	mov edx, dword ptr [rbx + 28]
	movss xmm6, dword ptr [rbx + 24]
	movaps xmm5, xmmword ptr [rip + block_16b8d0]
	xorps xmm4, xmm4
	call draw_clipped_sprite
	test al, al
	je .L11bcef
	lea rax, [rip + overlay_block_4846b8]
	inc qword ptr [rax]
	jmp .L11c02e
.L11ba1f:
	mov edi, 4
	call is_drawing_native_usable
	test al, al
	je .L11c02e
	lea rdx, [rbp - 224]
	mov rdi, rbx
	mov rsi, r14
	call draw_picture_item
	test al, al
	je .L11c02e
	movzx eax, byte ptr [rbx + 31]
	cvtsi2ss xmm0, eax
	mulss xmm0, dword ptr [rbp - 176]
	addss xmm0, dword ptr [rip + int_16c700]
	cvttss2si eax, xmm0
	mov rdi, qword ptr [rbp - 224]
	movss xmm2, dword ptr [rbx + 16]
	movss xmm3, dword ptr [rbx + 20]
	movss xmm0, dword ptr [rbp - 192]
	mulss xmm0, xmm2
	addss xmm0, dword ptr [rbx + 8]
	movss xmm1, dword ptr [rbp - 188]
	mulss xmm1, xmm3
	addss xmm1, dword ptr [rbx + 12]
	mulss xmm2, dword ptr [rbp - 184]
	mulss xmm3, dword ptr [rbp - 180]
	mov esi, dword ptr [rbp - 216]
	movsd xmm4, qword ptr [rbp - 208]
	movsd xmm5, qword ptr [rbp - 200]
	movzx ecx, byte ptr [rbx + 28]
	movzx edx, byte ptr [rbx + 29]
	movzx r8d, byte ptr [rbx + 30]
	shl eax, 24
	shl r8d, 16
	or r8d, eax
	shl edx, 8
	or edx, r8d
	or edx, ecx
	xorps xmm6, xmm6
	call draw_clipped_sprite
	test al, al
	je .L11c02e
	inc qword ptr [rip + overlay_block_4846c8]
	jmp .L11c02e
.L11bafb:
	movzx edi, byte ptr [rbx + 36]
	mov r12, r14
	shr r12, 32
	test edi, edi
	je .L11bcfe
	mov eax, r12d
	cvtsi2ss xmm0, rax
	movss xmm1, dword ptr [rbx + 32]
	mulss xmm1, xmm0
	movss dword ptr [rbp - 48], xmm1
	movss xmm1, dword ptr [rbx + 12]
	movss dword ptr [rbp - 132], xmm0
	mulss xmm1, xmm0
	movaps xmmword ptr [rbp - 128], xmm1
	call get_font_line_spacing
	movss dword ptr [rbp - 52], xmm0
	movss xmm0, dword ptr [rbx + 8]
	movss dword ptr [rbp - 44], xmm0
	lea rax, [rbx + 64]
	mov qword ptr [rbp - 168], rax
	lea rdi, [rbp - 168]
	call next_builtin_glyph_index
	test eax, eax
	je .L11c027
	mov r13d, eax
	mov eax, r14d
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	movss xmm2, dword ptr [rbp - 52]
	mulss xmm2, dword ptr [rbp - 48]
	movaps xmm0, xmmword ptr [rbp - 128]
	addss xmm0, xmm2
	addss xmm0, dword ptr [rip + int_16c700]
	cvttps2dq xmm0, xmm0
	cvtdq2ps xmm0, xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rbp - 128], xmm1
	mulss xmm0, xmm1
	movss dword ptr [rbp - 44], xmm0
	lea r14, [rbp - 92]
	lea r15, [rbp - 224]
	lea r12, [rbp - 168]
	jmp .L11bbf2
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L11bbd0:
	movss xmm0, dword ptr [rbp - 44]
	addss xmm0, dword ptr [rbp - 92]
	movss dword ptr [rbp - 44], xmm0
	mov rdi, r12
	call next_builtin_glyph_index
	mov r13d, eax
	test eax, eax
	je .L11c027
.L11bbf2:
	mov dword ptr [rbp - 72], 0
	movzx edi, byte ptr [rbx + 36]
	mov esi, r13d
	movss xmm0, dword ptr [rbp - 48]
	mov rdx, r14
	call get_font_glyph_metrics
	test al, al
	je .L11bbd0
	xorps xmm1, xmm1
	cvtsi2ss xmm1, dword ptr [rbp - 88]
	addss xmm1, dword ptr [rbp - 44]
	movss xmm0, dword ptr [rbp - 128]
	ucomiss xmm0, xmm1
	jbe .L11bbd0
	xorps xmm2, xmm2
	cvtsi2ss xmm2, dword ptr [rbp - 80]
	movaps xmm0, xmm1
	movss dword ptr [rbp - 60], xmm2
	addss xmm0, xmm2
	ucomiss xmm0, dword ptr [rip + int_16c598]
	jbe .L11bbd0
	xorps xmm0, xmm0
	cvtsi2ss xmm0, dword ptr [rbp - 84]
	movss dword ptr [rbp - 136], xmm0
	xorps xmm0, xmm0
	cvtsi2ss xmm0, dword ptr [rbp - 76]
	movss dword ptr [rbp - 56], xmm0
	movzx edi, byte ptr [rbx + 36]
	mov esi, r13d
	movss xmm0, dword ptr [rbp - 48]
	mov rdx, r14
	mov rcx, r15
	movss dword ptr [rbp - 52], xmm1
	call draw_font_glyph
	movss xmm0, dword ptr [rbp - 52]
	test al, al
	je .L11bbd0
	movss xmm1, dword ptr [rbp - 136]
	addss xmm1, dword ptr [rbp - 240]
	mov rdi, qword ptr [rbp - 224]
	mov esi, dword ptr [rbp - 216]
	movss xmm3, dword ptr [rbp - 128]
	divss xmm0, xmm3
	movss xmm4, dword ptr [rbp - 132]
	divss xmm1, xmm4
	movss xmm2, dword ptr [rbp - 60]
	divss xmm2, xmm3
	movss xmm3, dword ptr [rbp - 56]
	divss xmm3, xmm4
	movsd xmm4, qword ptr [rbp - 208]
	movsd xmm5, qword ptr [rbp - 200]
	mov edx, dword ptr [rbx + 28]
	xorps xmm6, xmm6
	call draw_clipped_sprite
	jmp .L11bbd0
.L11bcef:
	lea rax, [rip + overlay_data_4846d0]
	inc qword ptr [rax]
	jmp .L11c02e
.L11bcfe:
	cmp qword ptr [rip + long_484710], 0
	je .L11bebf
	mov r15d, edx
	mov edi, 4
	call is_drawing_native_usable
	test al, al
	je .L11bebf
	call is_inside_guarded_call
	test al, al
	je .L11bebf
	mov eax, r14d
	cvtsi2ss xmm0, rax
	mov eax, r12d
	cvtsi2ss xmm2, rax
	movss dword ptr [rbp - 60], xmm0
	movaps xmm1, xmm0
	movss dword ptr [rbp - 56], xmm2
	divss xmm1, xmm2
	movss xmm0, dword ptr [rbx + 32]
	movss dword ptr [rbp - 52], xmm0
	movss dword ptr [rbp - 128], xmm1
	call scale_pixel_size_to_font
	movss dword ptr [rbp - 48], xmm0
	cmp byte ptr [rbx + 37], 0
	movss xmm2, dword ptr [rbx + 8]
	je .L11bd9c
	lea rdi, [rbx + 64]
	movss xmm0, dword ptr [rbx + 32]
	movss xmm1, dword ptr [rbp - 128]
	movss dword ptr [rbp - 44], xmm2
	call measure_builtin_text_width
	movss xmm2, dword ptr [rbp - 44]
	mulss xmm0, dword ptr [rip + int_16c744]
	addss xmm2, xmm0
.L11bd9c:
	movss dword ptr [rbp - 44], xmm2
	lea rax, [rbx + 64]
	mov qword ptr [rbp - 104], rax
	test r15b, r15b
	je .L11be9a
	lea rdi, [rbp - 104]
	lea rsi, [rbp - 168]
	call find_text_tag_picture
	test al, al
	je .L11be9a
	movss xmm5, dword ptr [rbp - 52]
	mulss xmm5, dword ptr [rip + int_16c878]
	lea r14, [rbp - 104]
	lea r15, [rbp - 168]
	movss dword ptr [rbp - 52], xmm5
.L11bde7:
	mov rdi, qword ptr [rip + overlay_long_484718]
	mov esi, dword ptr [rip + overlay_int_484720]
	movss xmm2, dword ptr [rbp - 164]
	movss xmm4, dword ptr [rbp - 160]
	movaps xmm3, xmm2
	movss xmm0, dword ptr [rbp - 48]
	mulss xmm3, xmm0
	movaps xmm6, xmm0
	movss xmm0, dword ptr [rbp - 44]
	movaps xmm1, xmm4
	mulss xmm1, xmm5
	addss xmm1, dword ptr [rbx + 12]
	subss xmm0, xmm3
	addss xmm2, xmm2
	addss xmm2, dword ptr [rbp - 168]
	mulss xmm2, xmm6
	addss xmm4, xmm4
	movss xmm3, dword ptr [rip + int_16c594]
	subss xmm3, xmm4
	mulss xmm3, xmm5
	movsd xmm4, qword ptr [rbp - 156]
	movsd xmm5, qword ptr [rbp - 148]
	mov edx, dword ptr [rbx + 28]
	xorps xmm6, xmm6
	call draw_clipped_sprite
	movss xmm0, dword ptr [rbp - 168]
	mulss xmm0, dword ptr [rbp - 48]
	movss xmm1, dword ptr [rbp - 44]
	addss xmm1, xmm0
	movss dword ptr [rbp - 44], xmm1
	mov rdi, r14
	mov rsi, r15
	call find_text_tag_picture
	movss xmm5, dword ptr [rbp - 52]
	test al, al
	jne .L11bde7
.L11be9a:
	lea rdi, [rbp - 104]
	call next_utf8_codepoint
	test eax, eax
	js .L11c027
	mov r13d, eax
	lea r14, [rbp - 92]
	lea r15, [rbp - 104]
	lea r12, [rbp - 224]
	jmp .L11bf32
.L11bebf:
	inc qword ptr [rip + overlay_long_4846d8]
	jmp .L11c02e
.L11becb:
	mov rdi, qword ptr [rip + overlay_long_484718]
	mov esi, dword ptr [rip + overlay_int_484720]
	movss xmm0, dword ptr [rbp - 92]
	addss xmm0, dword ptr [rbp - 44]
	movss xmm1, dword ptr [rbx + 12]
	addss xmm1, dword ptr [rbp - 84]
	movss xmm2, dword ptr [rbp - 88]
	movss xmm3, dword ptr [rbp - 80]
	movups xmm4, xmmword ptr [rbp - 76]
	mov edx, dword ptr [rbx + 28]
	movaps xmm5, xmm4
	unpckhpd xmm5, xmm4
	xorps xmm6, xmm6
	call draw_clipped_sprite
	movss xmm1, dword ptr [rbp - 44]
	movss xmm0, dword ptr [rbp - 48]
.L11bf16:
	addss xmm1, xmm0
	movss dword ptr [rbp - 44], xmm1
	mov rdi, r15
	call next_utf8_codepoint
	mov r13d, eax
	test eax, eax
	js .L11c027
.L11bf32:
	movss xmm0, dword ptr [rbx + 32]
	mov edi, r13d
	movss xmm1, dword ptr [rbp - 128]
	mov rsi, r14
	call compute_glyph_quad
	test r13d, r13d
	movss xmm1, dword ptr [rbp - 44]
	je .L11bf16
	movss xmm3, dword ptr [rbp - 92]
	addss xmm3, xmm1
	movss xmm2, dword ptr [rip + int_16c594]
	ucomiss xmm2, xmm3
	jbe .L11bf16
	addss xmm3, dword ptr [rbp - 88]
	ucomiss xmm3, dword ptr [rip + int_16c598]
	jbe .L11bf16
	movss dword ptr [rbp - 48], xmm0
	mov edi, r13d
	call is_atlas_glyph_index
	test al, al
	jne .L11becb
	movss xmm0, dword ptr [rbp - 88]
	mulss xmm0, dword ptr [rbp - 60]
	movss xmm1, dword ptr [rip + int_16c700]
	addss xmm0, xmm1
	cvttss2si esi, xmm0
	movss xmm0, dword ptr [rbp - 80]
	mulss xmm0, dword ptr [rbp - 56]
	addss xmm0, xmm1
	cvttss2si edx, xmm0
	mov edi, r13d
	mov rcx, r12
	call draw_builtin_glyph
	test al, al
	movss xmm1, dword ptr [rbp - 44]
	movss xmm0, dword ptr [rbp - 48]
	je .L11bf16
	mov rdi, qword ptr [rbp - 224]
	mov esi, dword ptr [rbp - 216]
	movss xmm0, dword ptr [rbp - 92]
	addss xmm0, xmm1
	movss xmm1, dword ptr [rbx + 12]
	addss xmm1, dword ptr [rbp - 84]
	movss xmm2, dword ptr [rbp - 88]
	movss xmm3, dword ptr [rbp - 80]
	movsd xmm4, qword ptr [rbp - 208]
	movsd xmm5, qword ptr [rbp - 200]
	mov edx, dword ptr [rbx + 28]
	xorps xmm6, xmm6
	call draw_clipped_sprite
	movss xmm0, dword ptr [rbp - 48]
	movss xmm1, dword ptr [rbp - 44]
	jmp .L11bf16
.L11c027:
	inc qword ptr [rip + overlay_data_4846c0]
.L11c02e:
	mov qword ptr [rip + overlay_long_484728], 0
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size draw_overlay_item_clipped, . - draw_overlay_item_clipped
.endif

// Starts a draw batch, sets the budget and draws the overlay.
.ifndef FROM_C_draw_overlay_frame
	.section .text.draw_overlay_frame,"ax",@progbits
	.globl draw_overlay_frame
	.type draw_overlay_frame,@function
draw_overlay_frame:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + overlay_byte_4846e1], 0
	call has_icon_slots
	test al, al
	je .L11c071
	call is_phone_open
	movzx edi, al
	call process_wanted_icons
.L11c071:
	call flush_overlay_batch
	test al, al
	je .L11c0a1
	call get_current_frame_value
	mov ecx, 400
	sub ecx, eax
	cmp ecx, 360
	mov eax, 360
	cmovl eax, ecx
	xor ecx, ecx
	test eax, eax
	cmovg ecx, eax
	mov dword ptr [rip + overlay_int_4846e4], ecx
.L11c0a1:
	pop rbp
	jmp draw_onto_phone_screen
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_overlay_frame, . - draw_overlay_frame
.endif

// Submits the queued draw calls through the hooked draw function.
.ifndef FROM_C_flush_overlay_batch
	.section .text.flush_overlay_batch,"ax",@progbits
	.globl flush_overlay_batch
	.type flush_overlay_batch,@function
flush_overlay_batch:
	mov byte ptr [rip + overlay_byte_4846e0], 0
	cmp byte ptr [rip + overlay_byte_4846e9], 0
	je .L11c0c3
	xor eax, eax
	ret
.L11c0c3:
	push rbp
	mov rbp, rsp
	call is_game_draw_call_hooked
	mov byte ptr [rip + overlay_byte_484724], al
	test al, al
	je .L11c0e9
	call begin_draw_queue
	mov eax, 2600
	cmp byte ptr [rip + overlay_byte_484724], 0
	jne .L11c10a
.L11c0e9:
	call get_current_frame_value
	mov ecx, 400
	sub ecx, eax
	cmp ecx, 360
	mov edx, 360
	cmovl edx, ecx
	xor eax, eax
	test edx, edx
	cmovg eax, edx
.L11c10a:
	mov dword ptr [rip + overlay_int_4846e4], eax
	call mark_frame_ready
	lea rdi, [rip + draw_queued_glyph_sprite]
	call draw_blurred_windows
	cmp byte ptr [rip + overlay_byte_484724], 0
	je .L11c13a
	call finish_draw_queue
	mov byte ptr [rip + overlay_byte_484724], 0
	mov al, 1
	pop rbp
	ret
.L11c13a:
	xor eax, eax
	pop rbp
	ret
	.byte 0x66,0x90
	.size flush_overlay_batch, . - flush_overlay_batch
.endif

// Stores the queue function and clears a flag.
.ifndef FROM_C_set_draw_queue_function
	.section .text.set_draw_queue_function,"ax",@progbits
	.globl set_draw_queue_function
	.type set_draw_queue_function,@function
set_draw_queue_function:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + overlay_byte_4846e1], 0
	pop rbp
	jmp close_draw_queue_if_idle
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_draw_queue_function, . - set_draw_queue_function
.endif

// Stores whether drawing happens from the tick.
.ifndef FROM_C_set_tick_drawing_mode
	.section .text.set_tick_drawing_mode,"ax",@progbits
	.globl set_tick_drawing_mode
	.type set_tick_drawing_mode,@function
set_tick_drawing_mode:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + overlay_byte_4846e8], dil
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_tick_drawing_mode, . - set_tick_drawing_mode
.endif

// Stores whether overlay drawing is paused.
.ifndef FROM_C_set_overlay_paused
	.section .text.set_overlay_paused,"ax",@progbits
	.globl set_overlay_paused
	.type set_overlay_paused,@function
set_overlay_paused:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + overlay_byte_4846e9], dil
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_overlay_paused, . - set_overlay_paused
.endif

// Submits the draw frame from the tick when enabled.
.ifndef FROM_C_submit_overlay_tick
	.section .text.submit_overlay_tick,"ax",@progbits
	.globl submit_overlay_tick
	.type submit_overlay_tick,@function
submit_overlay_tick:
	cmp byte ptr [rip + overlay_byte_4846ea], 1
	jne .L11c1b3
	cmp byte ptr [rip + overlay_byte_4846e8], 0
	je .L11c1b3
	push rbp
	mov rbp, rsp
	call submit_overlay_draw_lists
	call draw_screen_message
	call submit_draw_frame
	call is_game_draw_call_hooked
	test al, al
	pop rbp
	jne flush_overlay_batch
.L11c1b3:
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size submit_overlay_tick, . - submit_overlay_tick
.endif

// Stores a picture dictionary pointer and count.
.ifndef FROM_C_set_font_dictionary
	.section .text.set_font_dictionary,"ax",@progbits
	.globl set_font_dictionary
	.type set_font_dictionary,@function
set_font_dictionary:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + overlay_long_4846f0], rdi
	mov dword ptr [rip + overlay_int_4846f8], esi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_font_dictionary, . - set_font_dictionary
.endif

// Stores a second picture dictionary pointer and count.
.ifndef FROM_C_set_icon_dictionary
	.section .text.set_icon_dictionary,"ax",@progbits
	.globl set_icon_dictionary
	.type set_icon_dictionary,@function
set_icon_dictionary:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + overlay_long_484700], rdi
	mov dword ptr [rip + overlay_int_484708], esi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_icon_dictionary, . - set_icon_dictionary
.endif

// Returns the first picture dictionary pointer.
.ifndef FROM_C_get_font_dictionary
	.section .text.get_font_dictionary,"ax",@progbits
	.globl get_font_dictionary
	.type get_font_dictionary,@function
get_font_dictionary:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + overlay_long_4846f0]
	mov edx, dword ptr [rip + overlay_int_4846f8]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_font_dictionary, . - get_font_dictionary
.endif

// Stores the texture functions and notes whether drawing is possible.
.ifndef FROM_C_set_overlay_texture_functions
	.section .text.set_overlay_texture_functions,"ax",@progbits
	.globl set_overlay_texture_functions
	.type set_overlay_texture_functions,@function
set_overlay_texture_functions:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	mov qword ptr [rip + overlay_long_484718], rdi
	mov dword ptr [rip + overlay_int_484720], esi
	mov qword ptr [rip + long_484710], rdx
	lea rdi, [rbp - 60]
	call get_menu_style
	cmp qword ptr [rip + long_484710], 0
	je .L11c26b
	mov edi, 4
	call is_drawing_native_usable
	jmp .L11c26d
.L11c26b:
	xor eax, eax
.L11c26d:
	mov byte ptr [rbp - 28], al
	lea rdi, [rbp - 60]
	call set_menu_style
	movzx edi, byte ptr [rbp - 28]
	call set_screen_messages_enabled
	add rsp, 64
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_overlay_texture_functions, . - set_overlay_texture_functions
.endif

// Sets the backend, records capabilities and starts the drawing tick.
.ifndef FROM_C_init_overlay_drawing
	.section .text.init_overlay_drawing,"ax",@progbits
	.globl init_overlay_drawing
	.type init_overlay_drawing,@function
init_overlay_drawing:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 104
	mov rbx, rdi
	call ignore_overlay_setup_step
	call resolve_drawing_natives
	call read_overlay_capabilities
	mov r14, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 56], xmm0
	movups xmmword ptr [rbp - 40], xmm0
	lea rax, [rip + prepare_overlay_frame]
	mov qword ptr [rbp - 64], rax
	lea rax, [rip + render_overlay_with_backend]
	mov qword ptr [rbp - 48], rax
	test rbx, rbx
	lea rdi, [rbp - 64]
	cmovne rdi, rbx
	call set_draw_backend
	lea r15, [rbp - 124]
	mov rdi, r15
	call get_menu_style
	xor eax, eax
	cmp byte ptr [rbp - 92], 0
	setne al
	shr r14d, 8
	and r14d, 1
	test rbx, rbx
	cmove eax, r14d
	mov byte ptr [rbp - 92], al
	mov rdi, r15
	call set_menu_style
	movzx edi, byte ptr [rbp - 92]
	call set_screen_messages_enabled
	mov bl, 1
	cmp byte ptr [rip + overlay_byte_4846ea], 0
	jne .L11c343
	lea rdi, [rip + run_overlay_tick]
	xor ebx, ebx
	xor esi, esi
	call schedule_tick_callback
	test al, al
	je .L11c343
	mov byte ptr [rip + overlay_byte_4846ea], 1
	mov bl, 1
.L11c343:
	mov eax, ebx
	add rsp, 104
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size init_overlay_drawing, . - init_overlay_drawing
.endif

// Runs the overlay tick only while started.
.ifndef FROM_C_run_overlay_tick
	.section .text.run_overlay_tick,"ax",@progbits
	.globl run_overlay_tick
	.type run_overlay_tick,@function
run_overlay_tick:
	cmp byte ptr [rip + overlay_byte_4846ea], 1
	.byte 0x75,0x23
	.size run_overlay_tick, . - run_overlay_tick
.endif

// Schedules the overlay tick again or marks it stopped.
.ifndef FROM_C_reschedule_overlay_tick
	.section .text.reschedule_overlay_tick,"ax",@progbits
	.globl reschedule_overlay_tick
	.type reschedule_overlay_tick,@function
reschedule_overlay_tick:
	push rbp
	mov rbp, rsp
	call update_overlay_on_tick
	lea rdi, [rip + run_overlay_tick]
	xor esi, esi
	call schedule_tick_callback
	test al, al
	pop rbp
	jne .L11c37c
	mov byte ptr [rip + overlay_byte_4846ea], 0
	.globl inside_11c37c
inside_11c37c:
.L11c37c:
	ret
	nop dword ptr [rax]
	.size reschedule_overlay_tick, . - reschedule_overlay_tick
.endif

// Clears the overlay tick running flag.
.ifndef FROM_C_stop_overlay_tick
	.section .text.stop_overlay_tick,"ax",@progbits
	.globl stop_overlay_tick
	.type stop_overlay_tick,@function
stop_overlay_tick:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + overlay_byte_4846ea], 0
	pop rbp
	ret
	nop dword ptr [rax]
	.size stop_overlay_tick, . - stop_overlay_tick
.endif

// Returns the overlay tick running flag.
.ifndef FROM_C_is_overlay_tick_running
	.section .text.is_overlay_tick_running,"ax",@progbits
	.globl is_overlay_tick_running
	.type is_overlay_tick_running,@function
is_overlay_tick_running:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rip + overlay_byte_4846ea]
	pop rbp
	ret
	nop dword ptr [rax]
	.size is_overlay_tick_running, . - is_overlay_tick_running
.endif

// On each tick builds the overlay and submits the draw frame.
.ifndef FROM_C_update_overlay_on_tick
	.section .text.update_overlay_on_tick,"ax",@progbits
	.globl update_overlay_on_tick
	.type update_overlay_on_tick,@function
update_overlay_on_tick:
	push rbp
	mov rbp, rsp
	call clear_draw_list
	call get_new_frame_flag
	test al, al
	je .L11c3b7
	call ignore_currently_held_buttons
.L11c3b7:
	call update_controller_actions
	call update_and_draw_mod_menu
	cmp byte ptr [rip + overlay_byte_4846e8], 0
	je .L11c3cc
	pop rbp
	ret
.L11c3cc:
	call submit_overlay_draw_lists
	call draw_screen_message
	pop rbp
	jmp submit_draw_frame
	.byte 0x0f,0x1f,0x40,0x00
	.size update_overlay_on_tick, . - update_overlay_on_tick
.endif

// Clears the overlay's stored functions and flags.
.ifndef FROM_C_reset_overlay_globals
	.section .text.reset_overlay_globals,"ax",@progbits
	.globl reset_overlay_globals
	.type reset_overlay_globals,@function
reset_overlay_globals:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + overlay_byte_4846e9], 0
	mov byte ptr [rip + overlay_byte_4846e1], 0
	mov byte ptr [rip + overlay_byte_484724], 0
	mov byte ptr [rip + overlay_byte_4846e8], 0
	mov byte ptr [rip + overlay_byte_4846ea], 0
	call clear_game_draw_hook_data
	lea rdi, [rip + overlay_block_4846b8]
	mov edx, 40
	xor esi, esi
	call memset
	mov qword ptr [rip + overlay_long_4846f0], 0
	mov dword ptr [rip + overlay_int_4846f8], 0
	mov qword ptr [rip + overlay_long_484718], 0
	mov dword ptr [rip + overlay_int_484720], 0
	mov qword ptr [rip + overlay_long_484700], 0
	mov dword ptr [rip + overlay_int_484708], 0
	mov qword ptr [rip + long_484710], 0
	call reset_guard_state
	call reset_guard_report_state
	call reset_overlay_renderer
	call reset_packed_texture_slots
	call reset_pad_read_hook
	call reset_overlay_picture_cache
	call clear_overlay_texture_list
	call reset_font_list
	call reset_shared_textures
	call reset_draw_queue
	call reset_controller_state
	call reset_mod_menu
	call reset_screen_messages
	call reset_overlay_draw_lists
	call reset_phone_screen_state
	call reset_overlay_texture_session
	call reset_blur_state
	pop rbp
	jmp reset_native_interface
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_overlay_globals, . - reset_overlay_globals
.endif

// Draws a rectangle with optional border and gradient through sprites.
.ifndef FROM_C_draw_rectangle_item
	.section .text.draw_rectangle_item,"ax",@progbits
	.globl draw_rectangle_item
	.type draw_rectangle_item,@function
draw_rectangle_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	movss xmm0, dword ptr [rdi + 20]
	movss xmm1, dword ptr [rdi + 24]
	movaps xmm4, xmm0
	maxss xmm4, xmm1
	xorps xmm3, xmm3
	ucomiss xmm3, xmm4
	jae .L11c56e
	movzx eax, word ptr [rdi + 16]
	movzx ebx, byte ptr [rdi + 18]
	shl ebx, 16
	movss xmm3, dword ptr [rip + int_16c700]
	addss xmm3, xmm4
	cvttss2si r12d, xmm3
	or ebx, eax
	ucomiss xmm0, dword ptr [rip + int_16c898]
	movss xmm8, dword ptr [rdi]
	movss xmm7, dword ptr [rdi + 4]
	movss xmm2, dword ptr [rdi + 8]
	movss xmm3, dword ptr [rdi + 12]
	jb .L11c57b
	ucomiss xmm1, dword ptr [rip + int_16c898]
	jb .L11c57b
	mov rdi, qword ptr [rip + overlay_long_4846f0]
	mov esi, dword ptr [rip + overlay_int_4846f8]
	movzx eax, r12b
	shl eax, 24
	and ebx, 16777215
	or ebx, eax
	movaps xmm5, xmmword ptr [rip + block_16b8d0]
	xorps xmm4, xmm4
	xorps xmm6, xmm6
	movaps xmm0, xmm8
	movaps xmm1, xmm7
	jmp .L11c5e1
.L11c56e:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L11c57b:
	mov r14, qword ptr [rip + overlay_long_484718]
	mov r15d, dword ptr [rip + overlay_int_484720]
	divss xmm0, xmm4
	divss xmm1, xmm4
	movzx edi, sil
	movss dword ptr [rbp - 48], xmm3
	movss dword ptr [rbp - 44], xmm2
	movss dword ptr [rbp - 40], xmm7
	movss dword ptr [rbp - 36], xmm8
	call compute_gradient_band
	movaps xmm4, xmm0
	movaps xmm5, xmm1
	movzx eax, r12b
	shl eax, 24
	and ebx, 16777215
	or ebx, eax
	xorps xmm6, xmm6
	mov rdi, r14
	mov esi, r15d
	movss xmm0, dword ptr [rbp - 36]
	movss xmm1, dword ptr [rbp - 40]
	movss xmm2, dword ptr [rbp - 44]
	movss xmm3, dword ptr [rbp - 48]
.L11c5e1:
	mov edx, ebx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp draw_clipped_sprite
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_rectangle_item, . - draw_rectangle_item
.endif

// Draws a sprite with a temporary clip rectangle.
.ifndef FROM_C_draw_sprite_item_clipped
	.section .text.draw_sprite_item_clipped,"ax",@progbits
	.globl draw_sprite_item_clipped
	.type draw_sprite_item_clipped,@function
draw_sprite_item_clipped:
	push rbp
	mov rbp, rsp
	mov rax, rdx
	mov edx, esi
	mov qword ptr [rip + overlay_long_484728], rax
	mov rax, qword ptr [rdi]
	mov esi, dword ptr [rdi + 8]
	movsd xmm4, qword ptr [rdi + 16]
	movsd xmm5, qword ptr [rdi + 24]
	xorps xmm6, xmm6
	mov rdi, rax
	call draw_clipped_sprite
	mov qword ptr [rip + overlay_long_484728], 0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_sprite_item_clipped, . - draw_sprite_item_clipped
.endif

// Draws a picture item through the matching picture source.
.ifndef FROM_C_draw_picture_item
	.section .text.draw_picture_item,"ax",@progbits
	.globl draw_picture_item
	.type draw_picture_item,@function
draw_picture_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdx
	mov r14, rdi
	mov edi, dword ptr [rdi + 40]
	cmp edi, 2097151
	jne .L11c690
	movss xmm0, dword ptr [r14 + 8]
	movss xmm1, dword ptr [r14 + 12]
	movss xmm2, dword ptr [r14 + 16]
	movss xmm3, dword ptr [r14 + 20]
	mov rdi, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp read_camera_view_vectors
.L11c690:
	mov r12, rsi
	call strip_packed_texture_flag
	mov r15d, eax
	mov edi, eax
	call is_overlay_texture_id
	test al, al
	je .L11c707
	mov r13, r12
	shr r13, 32
	lea rsi, [r14 + 64]
	lea rdi, [rbp - 60]
	mov edx, 20
	call memcpy_import
	movss xmm0, dword ptr [rbp - 44]
	mov eax, r12d
	cvtsi2ss xmm1, rax
	mov eax, r13d
	cvtsi2ss xmm2, rax
	mulss xmm1, dword ptr [r14 + 16]
	mulss xmm2, dword ptr [r14 + 20]
	xor edx, edx
	cmp r15d, dword ptr [r14 + 40]
	setne dl
	mov edi, r15d
	lea rsi, [rbp - 60]
	mov rcx, rbx
	call prepare_overlay_texture_draw
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11c707:
	mov edi, dword ptr [r14 + 40]
	mov rsi, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp fill_packed_texture_quad
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_picture_item, . - draw_picture_item
.endif

// Clips a sprite to the rectangle and calls the game's sprite function.
.ifndef FROM_C_draw_clipped_sprite
	.section .text.draw_clipped_sprite,"ax",@progbits
	.globl draw_clipped_sprite
	.type draw_clipped_sprite,@function
draw_clipped_sprite:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 136
	movaps xmm7, xmm0
	movaps xmm0, xmm4
	movlhps xmm0, xmm5
	movups xmmword ptr [rbp - 24], xmm0
	cmp dword ptr [rip + overlay_int_4846e4], 0
	jle .L11c82d
	mov rax, qword ptr [rip + overlay_long_484728]
	test rax, rax
	je .L11c831
	movaps xmm0, xmm7
	maxss xmm0, dword ptr [rax]
	movaps xmm8, xmm7
	addss xmm8, xmm2
	minss xmm8, dword ptr [rax + 8]
	mov bl, 1
	ucomiss xmm0, xmm8
	jae .L11c89d
	movaps xmm9, xmm5
	subss xmm9, xmm4
	divss xmm9, xmm2
	movaps xmm2, xmm0
	subss xmm2, xmm7
	mulss xmm2, xmm9
	addss xmm2, xmm4
	movss dword ptr [rbp - 24], xmm2
	movaps xmm2, xmm8
	subss xmm2, xmm7
	mulss xmm2, xmm9
	addss xmm2, xmm4
	movss dword ptr [rbp - 16], xmm2
	movaps xmm2, xmm1
	maxss xmm2, dword ptr [rax + 4]
	movaps xmm7, xmm1
	addss xmm7, xmm3
	minss xmm7, dword ptr [rax + 12]
	ucomiss xmm2, xmm7
	jae .L11c89d
	movaps xmm9, xmm2
	subss xmm8, xmm0
	subps xmm5, xmm4
	shufps xmm4, xmm4, 85
	shufps xmm5, xmm5, 85
	divss xmm5, xmm3
	subss xmm2, xmm1
	mulss xmm2, xmm5
	addss xmm2, xmm4
	movss dword ptr [rbp - 20], xmm2
	movaps xmm2, xmm7
	subss xmm2, xmm1
	movaps xmm1, xmm9
	mulss xmm2, xmm5
	addss xmm2, xmm4
	movss dword ptr [rbp - 12], xmm2
	subss xmm7, xmm9
	movaps xmm2, xmm8
	movaps xmm3, xmm7
	jmp .L11c834
.L11c82d:
	xor ebx, ebx
	jmp .L11c89d
.L11c831:
	movaps xmm0, xmm7
.L11c834:
	mov eax, edx
	shr eax, 8
	mov r9d, edx
	shr r9d, 16
	mov ecx, edx
	shr ecx, 24
	lea rbx, [rbp - 144]
	movzx r10d, cl
	movzx ecx, dl
	movzx r8d, al
	movzx r9d, r9b
	lea rdx, [rbp - 24]
	movaps xmm4, xmm6
	push rbx
	push r10
	call fill_sprite_arguments
	add rsp, 16
	mov edx, 15
	mov edi, 4
	mov rsi, rbx
	xor ecx, ecx
	call call_drawing_native
	test al, al
	sete bl
	jne .L11c89d
	dec dword ptr [rip + overlay_int_4846e4]
	cmp byte ptr [rip + overlay_byte_484724], 0
	je .L11c89d
	call record_draw_queue_start
.L11c89d:
	mov eax, ebx
	add rsp, 136
	pop rbx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size draw_clipped_sprite, . - draw_clipped_sprite
.endif

// Draws a white sprite with given alpha when sprite drawing is usable.
.ifndef FROM_C_draw_queued_glyph_sprite
	.section .text.draw_queued_glyph_sprite,"ax",@progbits
	.globl draw_queued_glyph_sprite
	.type draw_queued_glyph_sprite,@function
draw_queued_glyph_sprite:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov r15d, edx
	movaps xmmword ptr [rbp - 80], xmm5
	movaps xmmword ptr [rbp - 64], xmm4
	movss dword ptr [rbp - 40], xmm3
	movss dword ptr [rbp - 36], xmm2
	movss dword ptr [rbp - 32], xmm1
	movss dword ptr [rbp - 28], xmm0
	mov ebx, esi
	mov r14, rdi
	mov edi, 4
	call is_drawing_native_usable
	test al, al
	je .L11c92f
	movzx edx, r15b
	shl edx, 24
	or edx, 16777215
	xorps xmm6, xmm6
	mov rdi, r14
	mov esi, ebx
	movss xmm0, dword ptr [rbp - 28]
	movss xmm1, dword ptr [rbp - 32]
	movss xmm2, dword ptr [rbp - 36]
	movss xmm3, dword ptr [rbp - 40]
	movaps xmm4, xmmword ptr [rbp - 64]
	movaps xmm5, xmmword ptr [rbp - 80]
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp draw_clipped_sprite
.L11c92f:
	xor eax, eax
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size draw_queued_glyph_sprite, . - draw_queued_glyph_sprite
.endif

// Packs an icon slot number into bit fields of a draw value.
.ifndef FROM_C_encode_icon_slot_bits
	.section .text.encode_icon_slot_bits,"ax",@progbits
	.globl encode_icon_slot_bits
	.type encode_icon_slot_bits,@function
encode_icon_slot_bits:
	push rbp
	mov rbp, rsp
	mov ecx, edi
	and ecx, 3
	shl ecx, 7
	mov edx, edi
	and edx, 12
	shl edx, 21
	xor esi, esi
	cmp edi, 16
	cmovae edx, esi
	cmovae ecx, esi
	movabs rax, 36029346774777856
	cmovae rax, rsi
	or rax, rdx
	or rax, rcx
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size encode_icon_slot_bits, . - encode_icon_slot_bits
.endif

// Writes an icon's data into its slot with a version counter.
.ifndef FROM_C_store_icon_slot
	.section .text.store_icon_slot,"ax",@progbits
	.globl store_icon_slot
	.type store_icon_slot,@function
store_icon_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor ebx, ebx
	test rdi, rdi
	je .L11d783
	cmp qword ptr [rsi], 0
	je .L11d783
	cmp dword ptr [rsi + 8], 0
	je .L11d783
	mov r14, rsi
	mov r15, rdi
	call find_icon_slot
	test rax, rax
	jne .L11d75b
	xor ebx, ebx
	xor edi, edi
	call find_icon_slot
	test rax, rax
	je .L11d783
.L11d75b:
	mov ecx, dword ptr [rax]
	lea edx, [rcx + 1]
	mov dword ptr [rax], edx
	mov qword ptr [rax + 8], r15
	mov rdx, qword ptr [r14]
	mov qword ptr [rax + 16], rdx
	mov edx, dword ptr [r14 + 8]
	mov dword ptr [rax + 4], edx
	mov rdx, qword ptr [r14 + 16]
	mov qword ptr [rax + 24], rdx
	add ecx, 2
	mov dword ptr [rax], ecx
	mov bl, 1
.L11d783:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size store_icon_slot, . - store_icon_slot
.endif

// Finds the slot belonging to a key among thirty-two.
.ifndef FROM_C_find_icon_slot
	.section .text.find_icon_slot,"ax",@progbits
	.globl find_icon_slot
	.type find_icon_slot,@function
find_icon_slot:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + overlay_long_488348]
	cmp rax, rdi
	jne .L11d7a9
	lea rax, [rip + overlay_data_488340]
	pop rbp
	ret
.L11d7a9:
	mov rax, qword ptr [rip + overlay_long_488368]
	cmp rax, rdi
	jne .L11d7be
	lea rax, [rip + overlay_data_488360]
	pop rbp
	ret
.L11d7be:
	mov rax, qword ptr [rip + overlay_long_488388]
	cmp rax, rdi
	jne .L11d7d3
	lea rax, [rip + overlay_data_488380]
	pop rbp
	ret
.L11d7d3:
	mov rax, qword ptr [rip + overlay_long_4883a8]
	cmp rax, rdi
	jne .L11d7e8
	lea rax, [rip + overlay_data_4883a0]
	pop rbp
	ret
.L11d7e8:
	mov rax, qword ptr [rip + overlay_long_4883c8]
	cmp rax, rdi
	jne .L11d7fd
	lea rax, [rip + overlay_data_4883c0]
	pop rbp
	ret
.L11d7fd:
	mov rax, qword ptr [rip + overlay_long_4883e8]
	cmp rax, rdi
	jne .L11d812
	lea rax, [rip + overlay_data_4883e0]
	pop rbp
	ret
.L11d812:
	mov rax, qword ptr [rip + overlay_long_488408]
	cmp rax, rdi
	jne .L11d827
	lea rax, [rip + overlay_data_488400]
	pop rbp
	ret
.L11d827:
	mov rax, qword ptr [rip + overlay_long_488428]
	cmp rax, rdi
	jne .L11d83c
	lea rax, [rip + overlay_data_488420]
	pop rbp
	ret
.L11d83c:
	mov rax, qword ptr [rip + overlay_long_488448]
	cmp rax, rdi
	jne .L11d851
	lea rax, [rip + overlay_data_488440]
	pop rbp
	ret
.L11d851:
	mov rax, qword ptr [rip + overlay_long_488468]
	cmp rax, rdi
	jne .L11d866
	lea rax, [rip + overlay_data_488460]
	pop rbp
	ret
.L11d866:
	mov rax, qword ptr [rip + overlay_long_488488]
	cmp rax, rdi
	jne .L11d87b
	lea rax, [rip + overlay_data_488480]
	pop rbp
	ret
.L11d87b:
	mov rax, qword ptr [rip + overlay_long_4884a8]
	cmp rax, rdi
	jne .L11d890
	lea rax, [rip + overlay_data_4884a0]
	pop rbp
	ret
.L11d890:
	mov rax, qword ptr [rip + overlay_long_4884c8]
	cmp rax, rdi
	jne .L11d8a5
	lea rax, [rip + overlay_data_4884c0]
	pop rbp
	ret
.L11d8a5:
	mov rax, qword ptr [rip + overlay_long_4884e8]
	cmp rax, rdi
	jne .L11d8ba
	lea rax, [rip + overlay_data_4884e0]
	pop rbp
	ret
.L11d8ba:
	mov rax, qword ptr [rip + overlay_long_488508]
	cmp rax, rdi
	jne .L11d8cf
	lea rax, [rip + overlay_data_488500]
	pop rbp
	ret
.L11d8cf:
	mov rax, qword ptr [rip + overlay_long_488528]
	cmp rax, rdi
	jne .L11d8e4
	lea rax, [rip + overlay_data_488520]
	pop rbp
	ret
.L11d8e4:
	mov rax, qword ptr [rip + overlay_long_488548]
	cmp rax, rdi
	jne .L11d8f9
	lea rax, [rip + overlay_data_488540]
	pop rbp
	ret
.L11d8f9:
	mov rax, qword ptr [rip + overlay_long_488568]
	cmp rax, rdi
	jne .L11d90e
	lea rax, [rip + overlay_data_488560]
	pop rbp
	ret
.L11d90e:
	mov rax, qword ptr [rip + overlay_long_488588]
	cmp rax, rdi
	jne .L11d923
	lea rax, [rip + overlay_data_488580]
	pop rbp
	ret
.L11d923:
	mov rax, qword ptr [rip + overlay_long_4885a8]
	cmp rax, rdi
	jne .L11d938
	lea rax, [rip + overlay_data_4885a0]
	pop rbp
	ret
.L11d938:
	mov rax, qword ptr [rip + overlay_long_4885c8]
	cmp rax, rdi
	jne .L11d94d
	lea rax, [rip + overlay_data_4885c0]
	pop rbp
	ret
.L11d94d:
	mov rax, qword ptr [rip + overlay_long_4885e8]
	cmp rax, rdi
	jne .L11d962
	lea rax, [rip + overlay_data_4885e0]
	pop rbp
	ret
.L11d962:
	mov rax, qword ptr [rip + overlay_long_488608]
	cmp rax, rdi
	jne .L11d977
	lea rax, [rip + overlay_data_488600]
	pop rbp
	ret
.L11d977:
	mov rax, qword ptr [rip + overlay_long_488628]
	cmp rax, rdi
	jne .L11d98c
	lea rax, [rip + overlay_data_488620]
	pop rbp
	ret
.L11d98c:
	mov rax, qword ptr [rip + overlay_long_488648]
	cmp rax, rdi
	jne .L11d9a1
	lea rax, [rip + overlay_data_488640]
	pop rbp
	ret
.L11d9a1:
	mov rax, qword ptr [rip + overlay_long_488668]
	cmp rax, rdi
	jne .L11d9b6
	lea rax, [rip + overlay_data_488660]
	pop rbp
	ret
.L11d9b6:
	mov rax, qword ptr [rip + overlay_long_488688]
	cmp rax, rdi
	jne .L11d9cb
	lea rax, [rip + overlay_data_488680]
	pop rbp
	ret
.L11d9cb:
	mov rax, qword ptr [rip + overlay_long_4886a8]
	cmp rax, rdi
	jne .L11d9e0
	lea rax, [rip + overlay_data_4886a0]
	pop rbp
	ret
.L11d9e0:
	mov rax, qword ptr [rip + overlay_long_4886c8]
	cmp rax, rdi
	jne .L11d9f5
	lea rax, [rip + overlay_data_4886c0]
	pop rbp
	ret
.L11d9f5:
	mov rax, qword ptr [rip + overlay_long_4886e8]
	cmp rax, rdi
	jne .L11da0a
	lea rax, [rip + overlay_data_4886e0]
	pop rbp
	ret
.L11da0a:
	mov rax, qword ptr [rip + overlay_long_488708]
	cmp rax, rdi
	jne .L11da1f
	lea rax, [rip + overlay_data_488700]
	pop rbp
	ret
.L11da1f:
	lea rcx, [rip + overlay_data_488720]
	mov rdx, qword ptr [rip + overlay_long_488728]
	xor eax, eax
	cmp rdx, rdi
	cmove rax, rcx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size find_icon_slot, . - find_icon_slot
.endif

// Tells whether a key is present in the slot table.
.ifndef FROM_C_is_icon_slot_key
	.section .text.is_icon_slot_key,"ax",@progbits
	.globl is_icon_slot_key
	.type is_icon_slot_key,@function
is_icon_slot_key:
	test rdi, rdi
	je .L11da8d
	push rbp
	mov rbp, rsp
	lea rax, [rip + overlay_data_488360]
	mov edx, 1024
	jmp .L11da6a
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11da60:
	add rax, 64
	add rdx, -64
	je .L11da90
.L11da6a:
	mov ecx, dword ptr [rax - 32]
	test cl, 1
	jne .L11da7b
	mov r8, qword ptr [rax - 24]
	cmp r8, rdi
	je .L11da94
.L11da7b:
	mov ecx, dword ptr [rax]
	test cl, 1
	jne .L11da60
	mov r8, qword ptr [rax + 8]
	cmp r8, rdi
	jne .L11da60
	jmp .L11da98
.L11da8d:
	xor eax, eax
	ret
.L11da90:
	xor eax, eax
	jmp .L11dabd
.L11da94:
	add rax, -32
.L11da98:
	mov rdx, qword ptr [rax + 16]
	mov edi, dword ptr [rax + 4]
	mov r8, qword ptr [rax + 24]
	mov eax, dword ptr [rax]
	cmp eax, ecx
	jne .L11dab9
	mov qword ptr [rsi], rdx
	mov dword ptr [rsi + 8], edi
	mov qword ptr [rsi + 16], r8
	mov al, 1
	mov cl, 1
	jmp .L11dabd
.L11dab9:
	mov al, 1
	xor ecx, ecx
.L11dabd:
	and al, cl
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	test rdi, rdi
	.byte 0x74,0x3d
	.size is_icon_slot_key, . - is_icon_slot_key
.endif

// Empties the slot of a key.
.ifndef FROM_C_clear_icon_slot
	.section .text.clear_icon_slot,"ax",@progbits
	.globl clear_icon_slot
	.type clear_icon_slot,@function
clear_icon_slot:
	push rbp
	mov rbp, rsp
	call find_icon_slot
	test rax, rax
	je .L11db15
	mov ecx, dword ptr [rax]
	lea edx, [rcx + 1]
	mov dword ptr [rax], edx
	mov qword ptr [rax + 8], 0
	mov qword ptr [rax + 16], 0
	mov dword ptr [rax + 4], 0
	mov qword ptr [rax + 24], 0
	add ecx, 2
	mov dword ptr [rax], ecx
	mov al, 1
	pop rbp
	ret
	.globl inside_11db12
inside_11db12:
	xor eax, eax
	ret
.L11db15:
	xor eax, eax
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size clear_icon_slot, . - clear_icon_slot
.endif

// Empties every used icon slot.
.ifndef FROM_C_clear_all_icon_slots
	.section .text.clear_all_icon_slots,"ax",@progbits
	.globl clear_all_icon_slots
	.type clear_all_icon_slots,@function
clear_all_icon_slots:
	push rbp
	mov rbp, rsp
	xor eax, eax
	lea rcx, [rip + overlay_data_488340]
	jmp .L11db3c
	nop
.L11db30:
	add rax, 32
	cmp rax, 1024
	je .L11db7a
.L11db3c:
	mov rdx, qword ptr [rax + rcx + 8]
	test rdx, rdx
	je .L11db30
	mov edx, dword ptr [rax + rcx]
	lea esi, [rdx + 1]
	mov dword ptr [rax + rcx], esi
	mov qword ptr [rax + rcx + 8], 0
	mov qword ptr [rax + rcx + 16], 0
	mov dword ptr [rax + rcx + 4], 0
	mov qword ptr [rax + rcx + 24], 0
	add edx, 2
	mov dword ptr [rax + rcx], edx
	jmp .L11db30
.L11db7a:
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size clear_all_icon_slots, . - clear_all_icon_slots
.endif
