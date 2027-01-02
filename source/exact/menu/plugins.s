// The exact code of menu/plugins.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Builds the page of third-party ASI and DLL mods and handles their switches.
.ifndef FROM_C_draw_thirdparty_mods_page
	.section .text.draw_thirdparty_mods_page,"ax",@progbits
	.globl draw_thirdparty_mods_page
	.type draw_thirdparty_mods_page,@function
draw_thirdparty_mods_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	cmp dword ptr [rip + plugins_int_2ff7b0], 0
	mov r15, qword ptr [rip + thirdparty_mods_data]
	je .L4b24d
	call get_loader_file_channel
	test rax, rax
	je .L4b275
	lea rdi, [rip + plugins_data_2ff7a8]
	lea rdx, [rbp - 64]
	lea rcx, [rbp - 60]
	mov rsi, rax
	call poll_loader_file_reply
	test eax, eax
	je .L4b885
	and dword ptr [rip + plugins_int_2ff7b0], 0
	mov ebx, eax
	cmp eax, -1
	je .L4b825
	mov r12d, dword ptr [rbp - 60]
	shr ebx, 31
	jmp .L4b27e
.L4b24d:
	xor r12d, r12d
.L4b250:
	cmp r12, 34
	je .L4b6f5
	mov eax, dword ptr [r15 + 4*r12 + 55188]
	cmp eax, dword ptr [r15 + 4*r12 + 55324]
	jne .L4b729
	inc r12
	jmp .L4b250
.L4b275:
	and dword ptr [rip + plugins_int_2ff7b0], 0
	mov bl, 1
.L4b27e:
	call get_monotonic_time_us
	mov qword ptr [rip + plugins_long_2ff7c0], rax
	lea eax, [r12 - 9857]
	cmp eax, 4294957567
	setb al
	or al, bl
	cmp al, 1
	jne .L4b2d8
	cmp dword ptr [rip + mods_page_selected_control], 33
	jg .L4b2bd
	lea rdi, [rip + aHelperNotAnswe]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L4b2bd:
	movzx edi, bl
	inc edi
.L4b2c2:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp reset_text_view
.L4b2d8:
	cmp dword ptr [rbp - 64], 0
	je .L4b2f2
	lea rdi, [rip + aFileError]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L4b2f2:
	and dword ptr [rip + text_view_page], 0
	call get_active_text_view
	mov rbx, qword ptr [rip + thirdparty_mods_data]
	mov r13, rax
	xor eax, eax
	mov edx, r12d
	mov ecx, dword ptr [rbx + 55184]
	mov rsi, rbx
	xor rcx, 1
	imul r15, rcx, 22664
	mov ecx, 22664
	lea r14, [rbx + r15 + 9856]
	mov rdi, r14
	rep stosb byte ptr es:[rdi], al
	mov rdi, r14
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xfb,0x4c,0xfb,0xff
.else
	.byte 0x67,0xe8,0xc4,0x4b,0xfb,0xff
.endif
	add r12d, -128
	mov cx, 304
	xor edx, edx
	mov eax, r12d
	div cx
	mov edx, dword ptr [r14 + 20]
	movzx ecx, ax
	cmp edx, ecx
	cmovb ecx, edx
	mov qword ptr [rbp - 112], rcx
	mov dword ptr [r14 + 20], ecx
	lea rcx, [rbx + r15 + 9984]
	mov qword ptr [rbp - 56], rbx
	mov qword ptr [rbp - 72], r15
	mov qword ptr [rbp - 96], rcx
	mov qword ptr [rbp - 80], r13
	sub r13, -128
	mov qword ptr [rbp - 88], r13
	push 96
	pop r12
	xor edi, edi
	mov qword ptr [rbp - 104], r14
.L4b38a:
	cmp rdi, qword ptr [rbp - 112]
	je .L4b445
	mov rsi, qword ptr [rbp - 96]
	imul rax, rdi, 304
	xor edx, edx
	mov qword ptr [rbp - 48], rdi
	mov r13, qword ptr [rbp - 88]
	mov byte ptr [rsi + rax + 295], dl
	mov byte ptr [rsi + rax + 95], dl
	lea r15, [rsi + rax]
	mov ecx, dword ptr [rsi + rax + 296]
	cmp ecx, 6
	cmovae ecx, edx
	mov dword ptr [rsi + rax + 296], ecx
	xor ecx, ecx
	cmp dword ptr [rsi + rax + 300], 0
	setne cl
	xor r14d, r14d
	mov dword ptr [rsi + rax + 300], ecx
	mov dword ptr [rbp + 4*rdi - 256], ecx
	mov rcx, qword ptr [rbp - 80]
	mov ebx, dword ptr [rcx + 20]
.L4b3f1:
	cmp rbx, r14
	je .L4b435
	mov rdi, r15
	mov rsi, r13
	mov rdx, r12
	call memcmp
	test eax, eax
	je .L4b414
	inc r14
	add r13, 304
	jmp .L4b3f1
.L4b414:
	mov rcx, qword ptr [rbp - 56]
	mov eax, dword ptr [rcx + 4*r14 + 55188]
	cmp eax, dword ptr [rcx + 4*r14 + 55324]
	je .L4b435
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [rbp + 4*rcx - 256], eax
.L4b435:
	mov rdi, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 104]
	inc rdi
	jmp .L4b38a
.L4b445:
	vmovsd xmm0, qword ptr [rip + menu_side_padding]
	vmovsd xmm1, qword ptr [rip + long_243380]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0xc2,0x01,0x28,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x9b,0x00,0x28,0x00
.endif
	vmovsd xmm0, qword ptr [rip + menu_border_thickness]
	vmovsd qword ptr [rbp - 48], xmm1
	call scale_to_pixel_int
	vcvtsi2sd xmm0, xmm15, eax
	vmulsd xmm0, xmm0, qword ptr [rip + plugins_long_2447f8]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rip + long_243d80]
	vdivsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + long_2445e8]
	vucomisd xmm1, xmm0
	vminsd xmm0, xmm2, xmm0
	vcvttsd2si eax, xmm0
	push 20
	pop rcx
	cmovbe ecx, eax
	mov dword ptr [rip + text_view_line_width], ecx
	push 32
	pop rsi
	mov rdi, r14
	call push_text_line_offset
	cmp dword ptr [r14 + 20], 0
	je .L4b4ca
	push 33
	pop rsi
	mov rdi, r14
	call push_text_line_offset
.L4b4ca:
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 72]
	xor r13d, r13d
	lea rbx, [rip + aItClosedTheGam]
	lea r15, [rip + plugins_data_26570c]
	lea r12, [rcx + rax + 10080]
.L4b4eb:
	mov eax, dword ptr [r14 + 20]
	cmp r13, rax
	jae .L4b53a
	mov rdi, r14
	mov esi, r13d
	call push_text_line_offset
	cmp dword ptr [r12 + 200], 4
	jne .L4b520
	mov rdi, rbx
	call translate_text
	mov rdi, r14
	mov rsi, r15
	mov rdx, rax
	call wrap_text_into_view
.L4b520:
	mov rdi, r14
	mov rsi, r15
	mov rdx, r12
	call wrap_text_into_view
	inc r13
	add r12, 304
	jmp .L4b4eb
.L4b53a:
	cmp dword ptr [r14 + 24], 0
	je .L4b550
	push 34
	pop rsi
	mov rdi, r14
	call push_text_line_offset
	mov eax, dword ptr [r14 + 20]
.L4b550:
	mov rbx, qword ptr [rbp - 56]
	test eax, eax
	jne .L4b576
	lea rdi, [rip + aNoModsYetCopyO]
	call translate_text
	lea rsi, [rip + data_265828]
	mov rdi, r14
	mov rdx, rax
	call wrap_text_into_view
.L4b576:
	cmp dword ptr [r14 + 4], 0
	je .L4b588
	push 35
	pop rsi
	mov rdi, r14
	call push_text_line_offset
.L4b588:
	push 36
	pop rsi
	mov rdi, r14
	call push_text_line_offset
	cmp dword ptr [r14 + 8], 0
	je .L4b5b8
	lea rdi, [rip + aItEndsWhenYouC]
	call translate_text
	lea rsi, [rip + plugins_data_26570c]
	mov rdi, r14
	mov rdx, rax
	call wrap_text_into_view
.L4b5b8:
	push 37
	pop rsi
	mov rdi, r14
	call push_text_line_offset
	lea rdi, [rip + aCopyItsAsiOrDl]
	call translate_text
	lea r15, [rip + data_265828]
	mov rdi, r14
	mov rdx, rax
	mov rsi, r15
	call wrap_text_into_view
	lea rdx, [rip + aDataLeonidaMod]
	mov rdi, r14
	mov rsi, r15
	call wrap_text_into_view
	lea rdx, [rip + aDataLeonidaMod_0]
	mov rdi, r14
	mov rsi, r15
	call wrap_text_into_view
	lea rdi, [rip + aChangesNeedARe]
	call translate_text
	mov rdi, r14
	mov rsi, r15
	mov rdx, rax
	call wrap_text_into_view
	mov rsi, qword ptr [rbp - 80]
	mov edx, 22664
	mov rdi, r14
	call memcmp
	test eax, eax
	je .L4b653
	mov rax, qword ptr [rip + thirdparty_mods_data]
	mov ecx, dword ptr [rax + 55184]
	xor ecx, 1
	mov dword ptr [rax + 55184], ecx
	inc dword ptr [rip + game_native_call_count]
.L4b653:
	mov rax, qword ptr [rbp - 72]
	xor ecx, ecx
	lea rax, [rax + rbx + 10284]
.L4b661:
	cmp rcx, 32
	je .L4b6a2
	mov edi, dword ptr [r14 + 20]
	xor edx, edx
	mov esi, 0
	cmp rcx, rdi
	jae .L4b67e
	mov esi, dword ptr [rbp + 4*rcx - 256]
.L4b67e:
	mov dword ptr [rbx + 4*rcx + 55188], esi
	mov esi, dword ptr [r14 + 20]
	cmp rcx, rsi
	jae .L4b690
	mov edx, dword ptr [rax]
.L4b690:
	mov dword ptr [rbx + 4*rcx + 55324], edx
	inc rcx
	add rax, 304
	jmp .L4b661
.L4b6a2:
	vmovq xmm0, qword ptr [r14 + 12]
	vpbroadcastd xmm2, dword ptr [rip + int_2404fc]
	vxorpd xmm1, xmm1, xmm1
	xor eax, eax
	vpcmpeqd xmm0, xmm0, xmm1
	vpandn xmm0, xmm0, xmm2
	vmovq qword ptr [rbp - 120], xmm0
.L4b6c4:
	cmp rax, 2
	je .L4b885
	mov ecx, dword ptr [rbp + 4*rax - 120]
	mov edx, dword ptr [rbx + 4*rax + 55316]
	cmp edx, dword ptr [rbx + 4*rax + 55452]
	jne .L4b6e9
	mov dword ptr [rbx + 4*rax + 55316], ecx
.L4b6e9:
	mov dword ptr [rbx + 4*rax + 55452], ecx
	inc rax
	jmp .L4b6c4
.L4b6f5:
	cmp dword ptr [rip + is_menu_open], 0
	je .L4b885
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 210
	jne .L4b885
	push 34
	pop r12
	cmp dword ptr [rip + is_mods_page_refresh_needed], 0
	je .L4b864
.L4b724:
	xor r13d, r13d
	jmp .L4b731
.L4b729:
	cmp r12, 34
	setb r13b
.L4b731:
	call get_loader_file_channel
	test rax, rax
	je .L4b83d
	mov rbx, rax
	mov ecx, r12d
	xor eax, eax
	mov qword ptr [rbp - 48], rcx
	test r13b, r13b
	je .L4b762
	mov rcx, qword ptr [rbp - 48]
	xor eax, eax
	cmp dword ptr [r15 + 4*rcx + 55188], 0
	setne al
.L4b762:
	mov r14, qword ptr [rip + thirdparty_mods_data]
	vxorpd xmm0, xmm0, xmm0
	mov dword ptr [r14 + 28], eax
	vmovupd ymmword ptr [r14 + 32], ymm0
	vmovupd ymmword ptr [r14 + 64], ymm0
	vmovupd ymmword ptr [r14 + 96], ymm0
	cmp r12d, 31
	ja .L4b7c6
	vzeroupper
	call get_active_text_view
	imul rcx, qword ptr [rbp - 48], 304
	vmovupd ymm0, ymmword ptr [rax + rcx + 128]
	vmovupd ymm1, ymmword ptr [rax + rcx + 160]
	vmovupd ymm2, ymmword ptr [rax + rcx + 192]
	lea rax, [r14 + 32]
	vmovupd ymmword ptr [rax], ymm0
	vmovupd ymmword ptr [rax + 32], ymm1
	vmovupd ymmword ptr [rax + 64], ymm2
.L4b7c6:
	xor ecx, ecx
	cmp r12d, 33
	movzx eax, r13b
	lea rdi, [rip + plugins_data_2ff7a8]
	mov rsi, rbx
	mov r8d, 9856
	sete cl
	xor r9d, r9d
	lea edx, [rax + rcx + 31]
	mov rcx, r14
	vzeroupper
	call send_loader_file_request
	test eax, eax
	je .L4b885
	mov dword ptr [rip + is_mods_page_refresh_needed], 0
	mov dword ptr [rip + mods_page_selected_control], r12d
	test r13b, r13b
	je .L4b885
	mov eax, dword ptr [r14 + 28]
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r15 + 4*rcx + 55324], eax
	jmp .L4b885
.L4b825:
	movsxd rax, dword ptr [rip + mods_page_selected_control]
	cmp rax, 33
	jg .L4b858
	xor byte ptr [r15 + 4*rax + 55324], 1
	jmp .L4b885
.L4b83d:
	mov dword ptr [rip + is_mods_page_refresh_needed], 0
	cmp dword ptr [rip + text_view_page], 1
	je .L4b885
	push 1
	pop rdi
	jmp .L4b2c2
.L4b858:
	mov dword ptr [rip + is_mods_page_refresh_needed], 1
	jmp .L4b885
.L4b864:
	cmp dword ptr [rip + text_view_page], 0
	jne .L4b885
	call get_monotonic_time_us
	sub rax, qword ptr [rip + plugins_long_2ff7c0]
	cmp rax, 2000000
	jae .L4b724
.L4b885:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_thirdparty_mods_page, . - draw_thirdparty_mods_page
.endif

// Counts the rows of the two plugin pages.
.ifndef FROM_C_count_plugin_page_rows
	.section .text.count_plugin_page_rows,"ax",@progbits
	.globl count_plugin_page_rows
	.type count_plugin_page_rows,@function
count_plugin_page_rows:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, edi
	call get_active_plugin_record
	mov rbx, rax
	cmp r14d, 164
	je .L1b4c70
	xor eax, eax
	cmp r14d, 163
	jne .L1b4d41
	mov eax, dword ptr [rbx + 732]
	lea ecx, [rax + 2]
	test eax, eax
	push 3
	pop r14
	cmovne r14d, ecx
	cmp dword ptr [rbx + 740], 1
	mov rdi, rbx
	sbb r14d, -1
	call has_plugin_choices
	lea eax, [r14 + 2*rax]
	jmp .L1b4d41
.L1b4c70:
	mov rdi, rbx
	call get_selected_plugin_control
	test rax, rax
	je .L1b4caa
	cmp dword ptr [rax + 144], 4
	mov r14, rax
	jne .L1b4cb2
	push -1
	pop rdx
	mov rdi, rbx
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp build_plugin_permission_row
.L1b4caa:
	push 1
	pop rax
	jmp .L1b4d41
.L1b4cb2:
	mov rax, r14
	mov ecx, 360
	mov r13d, dword ptr [rbx + 268]
	mov rdi, r14
	xor esi, esi
	sub rax, rbx
	add rax, -844
	cqo
	idiv rcx
	xor edx, edx
	mov r12, rax
	call split_text_into_lines
	lea rdi, [r14 + 64]
	xor esi, esi
	xor edx, edx
	mov r15d, eax
	call split_text_into_lines
	bt r13d, r12d
	mov r12d, 232
	adc r15d, 3
	add r15d, eax
.L1b4cff:
	cmp r12, 360
	je .L1b4d1e
	lea rdi, [r14 + r12]
	xor esi, esi
	xor edx, edx
	call split_text_into_lines
	add r15d, eax
	add r12, 64
	jmp .L1b4cff
.L1b4d1e:
	mov eax, dword ptr [r14 + 148]
.L1b4d25:
	test eax, eax
	je .L1b4d33
	inc r15d
	blsr eax, eax
	jmp .L1b4d25
.L1b4d33:
	mov rdi, rbx
	mov rsi, r14
	call get_plugin_control_flags
	add eax, r15d
.L1b4d41:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size count_plugin_page_rows, . - count_plugin_page_rows
.endif

// Returns the currently published plugin record.
.ifndef FROM_C_get_active_plugin_record
	.section .text.get_active_plugin_record,"ax",@progbits
	.globl get_active_plugin_record
	.type get_active_plugin_record,@function
get_active_plugin_record:
	mov rax, qword ptr [rip + plugin_shared_data]
	mov ecx, dword ptr [rax + 123112]
	add rax, 41012
	imul rcx, rcx, 41012
	add rax, rcx
	ret
	.size get_active_plugin_record, . - get_active_plugin_record
.endif

// Checks a plugin record has between 1 and 16 choices.
.ifndef FROM_C_has_plugin_choices
	.section .text.has_plugin_choices,"ax",@progbits
	.globl has_plugin_choices
	.type has_plugin_choices,@function
has_plugin_choices:
	xor eax, eax
	cmp dword ptr [rdi], 827675468
	jne .L1b51fe
	mov ecx, dword ptr [rdi + 736]
	test ecx, ecx
	je .L1b51fe
	xor eax, eax
	cmp ecx, 17
	setb al
.L1b51fe:
	ret
	.size has_plugin_choices, . - has_plugin_choices
.endif

// Returns the selected control of a plugin if indices are valid.
.ifndef FROM_C_get_selected_plugin_control
	.section .text.get_selected_plugin_control,"ax",@progbits
	.globl get_selected_plugin_control
	.type get_selected_plugin_control,@function
get_selected_plugin_control:
	mov rcx, qword ptr [rip + plugin_shared_data]
	mov eax, dword ptr [rcx + 123124]
	cmp eax, dword ptr [rdi + 732]
	jae .L1b5232
	mov ecx, dword ptr [rcx + 123128]
	cmp ecx, dword ptr [rdi + 728]
	jne .L1b5232
	imul rax, rax, 360
	lea rax, [rdi + rax + 844]
	ret
.L1b5232:
	xor eax, eax
	ret
	.size get_selected_plugin_control, . - get_selected_plugin_control
.endif

// Fills one row of the plugin permission prompt.
.ifndef FROM_C_build_plugin_permission_row
	.section .text.build_plugin_permission_row,"ax",@progbits
	.globl build_plugin_permission_row
	.type build_plugin_permission_row,@function
build_plugin_permission_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rax, rsi
	mov rbx, rcx
	mov rcx, rsi
	mov r14d, edx
	mov esi, 360
	mov r15, rdi
	sub rax, rdi
	add rax, -844
	cqo
	idiv rsi
	test rbx, rbx
	sete sil
	test r14d, r14d
	setne dl
	or dl, sil
	mov qword ptr [rbp - 56], rax
	je .L1b52a1
	test rbx, rbx
	sete al
	cmp r14d, 1
	setne dl
	or dl, al
	jne .L1b52c2
	lea rax, [rip + aRequestedPermi]
	mov qword ptr [rbx + 8], rax
	mov eax, 2334953135
	jmp .L1b52bf
.L1b52a1:
	lea rax, [rip + aCancel_0]
	mov byte ptr [rbx], 0
	mov qword ptr [rbx + 8], rax
	mov byte ptr [rbx + 2], 86
	mov dword ptr [rbx + 4], 3
	mov eax, 3373502643
.L1b52bf:
	mov dword ptr [rbx + 36], eax
.L1b52c2:
	test rbx, rbx
	mov esi, r14d
	mov rdi, rcx
	mov rdx, r8
	mov qword ptr [rbp - 48], r8
	setne r13b
	sub esi, 2
	setge r12b
	call split_text_into_lines
	add eax, 2
	and r12b, r13b
	cmp r14d, eax
	setl cl
	and cl, r12b
	cmp cl, 1
	jne .L1b52fe
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rbx + 8], rcx
.L1b52fe:
	mov ecx, dword ptr [rbp - 56]
	push 8
	pop rdx
	lea rsi, [rip + plugins_data_23bce0]
.L1b530b:
	cmp rdx, 392
	je .L1b5345
	mov edi, dword ptr [rdx + rsi - 8]
	test dword ptr [r15 + 4*rcx + 400], edi
	je .L1b533f
	test rbx, rbx
	sete dil
	cmp r14d, eax
	setne r8b
	or r8b, dil
	jne .L1b533d
	mov rdi, qword ptr [rdx + rsi]
	mov qword ptr [rbx + 8], rdi
.L1b533d:
	inc eax
.L1b533f:
	add rdx, 16
	jmp .L1b530b
.L1b5345:
	test rbx, rbx
	sete cl
	cmp r14d, eax
	setne dl
	or dl, cl
	jne .L1b5375
	lea rcx, [rip + aAllowAndStart]
	mov byte ptr [rbx], 0
	mov qword ptr [rbx + 8], rcx
	mov byte ptr [rbx + 2], 86
	mov dword ptr [rbx + 4], 8
	mov dword ptr [rbx + 36], 2326320663
.L1b5375:
	inc eax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_plugin_permission_row, . - build_plugin_permission_row
.endif

// Returns an extra flag value for certain plugin control types.
.ifndef FROM_C_get_plugin_control_flags
	.section .text.get_plugin_control_flags,"ax",@progbits
	.globl get_plugin_control_flags
	.type get_plugin_control_flags,@function
get_plugin_control_flags:
	mov ecx, dword ptr [rsi + 144]
	xor eax, eax
	cmp ecx, 3
	je .L1b5468
	cmp ecx, 1
	jne .L1b5493
	push rbp
	mov rbp, rsp
	call has_plugin_choices
	shl eax, 2
	pop rbp
	ret
.L1b5468:
	cmp dword ptr [rdi], 827675468
	jne .L1b5493
	sub rsi, rdi
	add rsi, -844
	push 45
	pop rcx
	mov rax, rsi
	cqo
	idiv rcx
	mov rcx, rax
	xor eax, eax
	cmp word ptr [rdi + rcx + 10], 0
	setne al
.L1b5493:
	ret
	.size get_plugin_control_flags, . - get_plugin_control_flags
.endif

// Finds, creates or removes the lnLua4uHUD sprite for plugin drawings.
.ifndef FROM_C_setup_lua_hud_layer
	.section .text.setup_lua_hud_layer,"ax",@progbits
	.globl setup_lua_hud_layer
	.type setup_lua_hud_layer,@function
setup_lua_hud_layer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	vmovaps ymm0, ymmword ptr [rip + block_2450c0]
	lea r13, [rbp - 88]
	lea rbx, [rip + lua_hud_layer_value]
	mov r14, rdi
	lea rax, [rip + aLnlua4uhud]
	mov r12d, edx
	mov r15d, esi
	mov rdi, rbx
	vmovups ymmword ptr [r13], ymm0
	and qword ptr [r13 + 40], 0
	mov qword ptr [r13 + 32], rax
	vzeroupper
	call clear_flash_value
	movabs rax, 627065229336
	lea rcx, [rip + aGetchildbyname]
	mov rsi, qword ptr [rax + 32]
	push 1
	pop r9
	mov eax, GAME_CODE_21516D0
	mov rdi, r14
	mov rdx, rbx
	mov r8, r13
	call rax
	push 1
	pop rbx
	test al, al
	je .L204bac
	lea rdi, [rip + lua_hud_layer_value]
	call is_flash_object_valid
	test eax, eax
	je .L204bac
	mov eax, dword ptr [rip + plugins_int_311fa0]
	and eax, 63
	cmp eax, 10
	jne .L204bac
	test r15d, r15d
	sete al
	test r12d, r12d
	setne cl
	test al, cl
	je .L204b61
	mov r13d, ebx
	jmp .L204c8d
.L204b61:
	xor r13d, r13d
	lea rsi, [rip + lua_hud_layer_value]
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, r14
	xor r8d, r8d
	call set_flash_property
	lea rdx, [rip + aRemovechild]
	push 1
	pop r8
	mov rdi, r14
	movabs rsi, 627065229336
	lea rcx, [rip + lua_hud_layer_value]
	call invoke_flash_method
	test eax, eax
	je .L204c8d
.L204bac:
	lea rdi, [rip + lua_hud_layer_value]
	call release_flash_value
	test r15d, r15d
	jne .L204bd3
	test r12d, r12d
	je .L204bd3
	cmp dword ptr [rip + lua_hud_child_count], 0
	je .L204bd3
.L204bcb:
	xor r13d, r13d
	jmp .L204c8d
.L204bd3:
	and dword ptr [rip + lua_hud_child_count], 0
	mov r13d, ebx
	test r12d, r12d
	je .L204c8d
	lea rsi, [rip + lua_hud_layer_value]
	lea rdx, [rip + aFlashDisplaySp]
	mov rdi, r14
	call create_flash_object
	test eax, eax
	je .L204bcb
	lea rdi, [rip + lua_hud_layer_value]
	call is_flash_object_valid
	mov r13d, 0
	test eax, eax
	je .L204c8d
	lea r15, [rip + lua_hud_layer_value]
	lea rdx, [rip + data_257559]
	lea r8, [rip + aLnlua4uhud]
	push 6
	pop rcx
	mov rdi, r14
	mov rsi, r15
	call set_flash_property
	lea rdx, [rip + aMouseenabled]
	push 2
	pop rbx
	mov rdi, r14
	mov rsi, r15
	mov ecx, ebx
	xor r8d, r8d
	call set_flash_property
	lea rdx, [rip + aMousechildren]
	mov rdi, r14
	mov rsi, r15
	mov ecx, ebx
	xor r8d, r8d
	call set_flash_property
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r14
	movabs rsi, 627065229336
	mov rcx, r15
	call invoke_flash_method
	mov r13d, eax
.L204c8d:
	mov eax, r13d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size setup_lua_hud_layer, . - setup_lua_hud_layer
.endif

// Removes children of the plugin HUD sprite above a given count.
.ifndef FROM_C_trim_lua_hud_children
	.section .text.trim_lua_hud_children,"ax",@progbits
	.globl trim_lua_hud_children
	.type trim_lua_hud_children,@function
trim_lua_hud_children:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov edx, dword ptr [rip + lua_hud_child_count]
	mov r14d, esi
	mov r15, rdi
	lea rbx, [rip + lua_hud_layer_value]
	lea r13, [rip + lua_hud_removed_child]
.L204cc7:
	cmp edx, r14d
	jbe .L204d1d
	dec edx
	mov rdi, r15
	mov rsi, rbx
	mov rcx, r13
	call get_flash_child_at
	test eax, eax
	je .L204d22
	mov r12, rbx
	mov rdi, r15
	mov rsi, rbx
	lea rdx, [rip + aRemovechild]
	mov rcx, r13
	push 1
	pop r8
	call invoke_flash_method
	mov rdi, r13
	mov ebx, eax
	call release_flash_value
	test ebx, ebx
	je .L204d2e
	mov edx, dword ptr [rip + lua_hud_child_count]
	mov rbx, r12
	dec edx
	mov dword ptr [rip + lua_hud_child_count], edx
	jmp .L204cc7
.L204d1d:
	push 1
	pop rax
	jmp .L204d30
.L204d22:
	lea rdi, [rip + lua_hud_removed_child]
	call release_flash_value
.L204d2e:
	xor eax, eax
.L204d30:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size trim_lua_hud_children, . - trim_lua_hud_children
.endif

// Cleans a text to 63 characters and puts it in a text field.
.ifndef FROM_C_set_plugin_text
	.section .text.set_plugin_text,"ax",@progbits
	.globl set_plugin_text
	.type set_plugin_text,@function
set_plugin_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 376
	mov r15, r8
	mov r12d, ecx
	mov r13, rdx
	xor eax, eax
	vmovsd qword ptr [rbp - 80], xmm2
	vmovsd qword ptr [rbp - 72], xmm1
	vmovsd qword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 48], rdi
	push 32
	pop rcx
	movabs rdx, 5764607797912141824
.L204ebe:
	movzx esi, byte ptr [r9 + rax]
	test esi, esi
	je .L204ef4
	cmp rax, 62
	ja .L204ef4
	cmp esi, 62
	ja .L204ede
	mov r8d, esi
	mov dil, 32
	bt rdx, r8
	jb .L204ee7
.L204ede:
	cmp sil, 33
	cmovb esi, ecx
	mov edi, esi
.L204ee7:
	mov byte ptr [rbp + rax - 144], dil
	inc rax
	jmp .L204ebe
.L204ef4:
	mov byte ptr [rbp + rax - 144], 0
	lea rbx, [rbp - 156]
	call get_theme_settings_block
	mov ecx, dword ptr [rax + 16]
	lea r14, [rbp - 400]
	lea rax, [rbp - 144]
	mov rsi, rbx
	mov rdx, r13
	mov r8d, r12d
	mov r9, r15
	mov rdi, r14
	mov qword ptr [rsp], rax
	call build_html_text
	vmovsd xmm0, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 72]
	vmovsd xmm3, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	vxorps xmm2, xmm2, xmm2
	mov rdx, r14
	call set_text_field
	add rsp, 376
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_plugin_text, . - set_plugin_text
.endif
