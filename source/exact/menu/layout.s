// The exact code of menu/layout.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Scales a layout value and rounds it to a pixel.
.ifndef FROM_C_scale_to_screen_pixels
	.section .text.scale_to_screen_pixels,"ax",@progbits
	.globl scale_to_screen_pixels
	.type scale_to_screen_pixels,@function
scale_to_screen_pixels:
	vmovsd xmm1, qword ptr [rip + menu_pixel_scale]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x82,0x75,0x08,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x95,0x75,0x08,0x00
.endif
	vcvttpd2dq xmm0, xmm1
	vcvtdq2pd xmm0, xmm0
	ret
	.size scale_to_screen_pixels, . - scale_to_screen_pixels
.endif

// Returns width and height of a size preset.
.ifndef FROM_C_get_panel_preset_size
	.section .text.get_panel_preset_size,"ax",@progbits
	.globl get_panel_preset_size
	.type get_panel_preset_size,@function
get_panel_preset_size:
	mov eax, 224
	mov ecx, 224
	cmp edi, 5
	jg .L1bdfda
	movsxd rcx, edi
	lea r8, [rip + data_2c0c20]
	movsx eax, word ptr [r8 + 8*rcx]
	movsx ecx, word ptr [r8 + 8*rcx + 2]
.L1bdfda:
	mov dword ptr [rsi], eax
	mov dword ptr [rdx], ecx
	ret
	.size get_panel_preset_size, . - get_panel_preset_size
.endif

// Scales a layout value and returns an integer pixel.
.ifndef FROM_C_scale_to_pixel_int
	.section .text.scale_to_pixel_int,"ax",@progbits
	.globl scale_to_pixel_int
	.type scale_to_pixel_int,@function
scale_to_pixel_int:
	vmovsd xmm1, qword ptr [rip + menu_pixel_scale]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0xfb,0x53,0x08,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x0e,0x54,0x08,0x00
.endif
	vcvttsd2si eax, xmm1
	ret
	.size scale_to_pixel_int, . - scale_to_pixel_int
.endif

// Loads the layout file and applies the saved menu position.
.ifndef FROM_C_load_layout_config
	.section .text.load_layout_config,"ax",@progbits
	.globl load_layout_config
	.type load_layout_config,@function
load_layout_config:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 104
	movabs r14, 627065227364
	cmp dword ptr [r14 - 4], 844710220
	je .L1c506d
	call reset_shared_palette
	lea rsi, [rip + aDataLeonidaCon_2]
	push 1
	pop rdi
	lea rdx, [rbp - 116]
	push 76
	pop rcx
	call read_file_or_shared_copy
	cmp eax, 8
	jl .L1c501f
	mov ecx, dword ptr [rbp - 116]
	cmp ecx, 827933004
	je .L1c5000
	cmp ecx, 844710220
	jne .L1c501f
.L1c5000:
	mov eax, eax
	push 8
	pop rcx
.L1c5005:
	cmp rcx, 80
	je .L1c5031
	cmp rcx, rax
	ja .L1c5031
	mov edx, dword ptr [rbp + rcx - 120]
	mov dword ptr [r14 + rcx - 8], edx
	add rcx, 4
	jmp .L1c5005
.L1c501f:
	mov esi, eax
	lea rdi, [rip + aLayoutCfgNotUs]
	xor eax, eax
	call write_log_line
	jmp .L1c506d
.L1c5031:
	cmp dword ptr [rbp - 116], 827933004
	jne .L1c505a
	mov eax, dword ptr [r14 + 8]
	cmp eax, 18
	jne .L1c505a
	mov dword ptr [r14 + 8], 19
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 90
	mov dword ptr [rip + layout_save_due_at], eax
.L1c505a:
	call clamp_layout_settings
	lea rdi, [rip + aLayoutCfgLoade]
	xor eax, eax
	call write_log_line
.L1c506d:
	call get_theme_settings_block
	cmp word ptr [rax + 6], 0
	je .L1c53ae
	call is_shared_flag_set_in_classic
	vmovsd xmm0, qword ptr [rip + layout_long_3038e8]
	cmp dword ptr [rip + is_menu_open], 0
	mov ebx, eax
	vmovsd qword ptr [rbp - 32], xmm0
	je .L1c50dc
	cmp dword ptr [rip + layout_int_3038dc], 0
	jne .L1c50dc
	cmp dword ptr [r14 + 64], 0
	sete al
	test ebx, ebx
	setne cl
	or cl, al
	jne .L1c50dc
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rbp - 32]
	cmp eax, 51
	je .L1c50dc
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rbp - 32]
	cmp eax, 53
	je .L1c50dc
	mov dword ptr [rip + layout_int_3038e0], 266664
.L1c50dc:
	mov r15d, dword ptr [rip + layout_int_3038d8]
	test r15d, r15d
	je .L1c5128
.L1c50e8:
	mov eax, dword ptr [rip + is_menu_open]
	test ebx, ebx
	je .L1c5157
	xor ecx, ecx
	test eax, eax
	setne cl
	lea eax, [rcx + 2*rcx - 2]
	vcvtsi2sd xmm2, xmm15, eax
	mov eax, dword ptr [rip + frame_time_microseconds]
	vcvtsi2sd xmm1, xmm15, rax
	vdivsd xmm1, xmm1, qword ptr [rip + layout_long_244878]
	vfmadd213sd xmm1, xmm2, xmm0
.L1c5119:
	vxorpd xmm2, xmm2, xmm2
	vucomisd xmm2, xmm1
	jbe .L1c5196
	jmp .L1c51e8
.L1c5128:
	cmp dword ptr [rip + is_menu_open], 0
	je .L1c5181
	vmovsd xmm0, qword ptr [rip + long_244710]
	cmp dword ptr [rip + configured_rows_per_page], 0
	jle .L1c50e8
	mov eax, dword ptr [rip + configured_rows_per_page]
	cmp eax, 60
	jg .L1c50e8
	vcvtsi2sd xmm0, xmm15, dword ptr [rip + configured_rows_per_page]
	jmp .L1c50e8
.L1c5157:
	test eax, eax
	je .L1c518a
	vmovsd xmm1, qword ptr [rip + long_244710]
	cmp dword ptr [rip + configured_rows_per_page], 0
	jle .L1c518e
	mov eax, dword ptr [rip + configured_rows_per_page]
	cmp eax, 60
	jg .L1c518e
	vcvtsi2sd xmm1, xmm15, dword ptr [rip + configured_rows_per_page]
	jmp .L1c5119
.L1c5181:
	vxorpd xmm0, xmm0, xmm0
	jmp .L1c50e8
.L1c518a:
	vxorpd xmm1, xmm1, xmm1
.L1c518e:
	vmovsd qword ptr [rip + layout_long_3038e8], xmm1
.L1c5196:
	vmovsd xmm0, qword ptr [rip + long_244710]
	cmp dword ptr [rip + configured_rows_per_page], 0
	vmovapd xmm2, xmm1
	jle .L1c51be
	mov eax, dword ptr [rip + configured_rows_per_page]
	cmp eax, 60
	jg .L1c51be
	vcvtsi2sd xmm0, xmm15, dword ptr [rip + configured_rows_per_page]
.L1c51be:
	vucomisd xmm2, xmm0
	jbe .L1c51e8
	vmovsd xmm2, qword ptr [rip + long_244710]
	cmp dword ptr [rip + configured_rows_per_page], 0
	jle .L1c51e8
	mov eax, dword ptr [rip + configured_rows_per_page]
	cmp eax, 60
	jg .L1c51e8
	vcvtsi2sd xmm2, xmm15, dword ptr [rip + configured_rows_per_page]
.L1c51e8:
	vmovsd qword ptr [rip + layout_long_3038e8], xmm2
	vxorpd xmm0, xmm0, xmm0
	cmp dword ptr [rip + is_menu_open], 0
	sete al
	vucomisd xmm2, xmm0
	seta cl
	and cl, al
	movzx eax, cl
	mov dword ptr [rip + is_menu_hidden_by_layout], eax
	cmp dword ptr [rip + layout_save_due_at], 0
	je .L1c523b
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rip + layout_save_due_at]
	js .L1c523b
	call save_layout_file
	vmovsd xmm2, qword ptr [rip + layout_long_3038e8]
	mov r15d, dword ptr [rip + layout_int_3038d8]
.L1c523b:
	vmovsd qword ptr [rbp - 40], xmm2
	mov eax, dword ptr [rip + is_menu_open]
	mov dword ptr [rip + layout_int_3038dc], eax
	call hash_appearance_state
	vmovsd xmm0, qword ptr [rbp - 40]
	mov ebx, dword ptr [rip + layout_int_3038e0]
	cmp eax, r15d
	jne .L1c5272
	test ebx, ebx
	jne .L1c5272
	vucomisd xmm0, qword ptr [rbp - 32]
	jne .L1c5272
	jnp .L1c53ae
.L1c5272:
	test r15d, r15d
	je .L1c528e
	cmp eax, r15d
	je .L1c528e
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 45
	or eax, 1
	mov dword ptr [rip + layout_save_due_at], eax
.L1c528e:
	call clamp_layout_settings
	mov r15d, dword ptr [rip + layout_int_2cb9f8]
	call is_new_menu_style_active
	cmp r15d, eax
	je .L1c52b7
	call is_new_menu_style_active
	mov dword ptr [rip + layout_int_2cb9f8], eax
	push 31
	pop rdi
	call request_menu_refresh
.L1c52b7:
	xor eax, eax
	cmp ebx, dword ptr [rip + frame_time_microseconds]
	jle .L1c52c9
	mov eax, ebx
	sub eax, dword ptr [rip + frame_time_microseconds]
.L1c52c9:
	vmovsd xmm1, qword ptr [rbp - 40]
	mov dword ptr [rip + layout_int_3038e0], eax
	test ebx, ebx
	je .L1c531b
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + layout_long_244570]
	mov eax, dword ptr [r14 + 12]
	xor ecx, ecx
	cmp eax, 2
	setne cl
	lea eax, [rcx + rcx - 1]
	vmulsd xmm1, xmm0, xmm0
	vmulsd xmm0, xmm0, xmm1
	vcvtsi2sd xmm1, xmm15, eax
	vmulsd xmm0, xmm0, xmm1
	vmulsd xmm0, xmm0, qword ptr [rip + long_243808]
	vcvtsi2sd xmm1, xmm15, dword ptr [r14]
	vmulsd xmm0, xmm0, xmm1
	vxorpd xmm1, xmm1, xmm1
	jmp .L1c535f
.L1c531b:
	vmovsd xmm0, qword ptr [rip + long_244710]
	cmp dword ptr [rip + configured_rows_per_page], 0
	jle .L1c533f
	mov eax, dword ptr [rip + configured_rows_per_page]
	cmp eax, 60
	jg .L1c533f
	vcvtsi2sd xmm0, xmm15, dword ptr [rip + configured_rows_per_page]
.L1c533f:
	vdivsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + long_243370]
	mov eax, dword ptr [r14 + 12]
	vsubsd xmm0, xmm1, xmm0
	vmulsd xmm1, xmm0, xmm0
	vmulsd xmm1, xmm0, xmm1
	vxorpd xmm0, xmm0, xmm0
.L1c535f:
	call compute_menu_layout
	call hash_appearance_state
	mov dword ptr [rip + layout_int_3038d8], eax
	mov edi, dword ptr [rip + menu_page_number]
	call get_page_row_count
	mov ecx, dword ptr [rip + visible_rows_per_page]
	mov edx, dword ptr [rip + menu_scroll_top_index]
	cmp eax, ecx
	cmovl ecx, eax
	sub eax, ecx
	cmp edx, eax
	jle .L1c5397
	mov dword ptr [rip + menu_scroll_top_index], eax
.L1c5397:
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + selected_menu_row]
	call set_page_selection_keep_scroll
	inc dword ptr [rip + game_native_call_count]
.L1c53ae:
	add rsp, 104
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size load_layout_config, . - load_layout_config
.endif

// Returns how many rows of a page fit in the list, capped by the layout limit.
.ifndef FROM_C_get_visible_row_count
	.section .text.get_visible_row_count,"ax",@progbits
	.globl get_visible_row_count
	.type get_visible_row_count,@function
get_visible_row_count:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_row_count_for_page
	mov ecx, dword ptr [rip + visible_rows_per_page]
	cmp ecx, 20
	jl .L1ccb86
	cmp ebx, 16
	je .L1ccb83
	cmp ebx, 7
	jne .L1ccb86
.L1ccb83:
	push 19
	pop rcx
.L1ccb86:
	cmp eax, ecx
	cmovl ecx, eax
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_visible_row_count, . - get_visible_row_count
.endif

// Unsure: says whether a page number belongs to a fixed set of special pages.
.ifndef FROM_C_is_wide_preview_page
	.section .text.is_wide_preview_page,"ax",@progbits
	.globl is_wide_preview_page
	.type is_wide_preview_page,@function
is_wide_preview_page:
	push 1
	pop rax
	lea ecx, [rdi - 20]
	cmp ecx, 57
	ja .L1cd09d
	movabs rdx, 216172782142095553
	bt rdx, rcx
	jb .L1cd0c2
.L1cd09d:
	lea ecx, [rdi - 214]
	cmp ecx, 37
	ja .L1cd0b8
	movabs rdx, 137439084545
	bt rdx, rcx
	jb .L1cd0c2
.L1cd0b8:
	cmp edi, 95
	je .L1cd0c2
	cmp edi, 98
	jne .L1cd0c3
.L1cd0c2:
	ret
.L1cd0c3:
	xor eax, eax
	cmp edi, 150
	sete al
	ret
	.size is_wide_preview_page, . - is_wide_preview_page
.endif

// Says whether the alternative menu layout is in use and not disabled.
.ifndef FROM_C_is_new_menu_style_active
	.section .text.is_new_menu_style_active,"ax",@progbits
	.globl is_new_menu_style_active
	.type is_new_menu_style_active,@function
is_new_menu_style_active:
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	.byte 0x0f,0x84,0x03,0x00,0x00,0x00
	xor eax, eax
	ret
	.size is_new_menu_style_active, . - is_new_menu_style_active
.endif

// Says whether the selected theme preset calls for the alternative layout.
.ifndef FROM_C_does_theme_use_new_style
	.section .text.does_theme_use_new_style,"ax",@progbits
	.globl does_theme_use_new_style
	.type does_theme_use_new_style,@function
does_theme_use_new_style:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call get_theme_settings_block
	cmp dword ptr [rax + 36], 55
	jne .L1cd0f5
	push 1
	pop rbx
	jmp .L1cd11f
.L1cd0f5:
	movabs rax, 627065227432
	xor ebx, ebx
	cmp dword ptr [rax], 0
	je .L1cd11f
	call get_theme_settings_block
	cmp dword ptr [rax + 36], 32
	je .L1cd11f
	call get_theme_settings_block
	xor ebx, ebx
	cmp dword ptr [rax + 36], 56
	setne bl
.L1cd11f:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size does_theme_use_new_style, . - does_theme_use_new_style
.endif

// Forces each layout setting into its allowed range.
.ifndef FROM_C_clamp_layout_settings
	.section .text.clamp_layout_settings,"ax",@progbits
	.globl clamp_layout_settings
	.type clamp_layout_settings,@function
clamp_layout_settings:
	lea rax, [rip + layout_data_22909c]
	xor ecx, ecx
	push 1
	pop rdx
	mov esi, 2099329
	push 1
	pop rdi
.L1ce10d:
	cmp rcx, 22
	je .L1ce160
	bt rsi, rcx
	jb .L1ce157
	shlx r8, rdx, rcx
	test r8w, 1662
	je .L1ce12c
	mov r8d, dword ptr [rax - 4]
	jmp .L1ce12f
.L1ce12c:
	xor r8d, r8d
.L1ce12f:
	lea r10d, [rcx - 12]
	mov r9d, edi
	cmp r10d, 9
	jb .L1ce13f
	mov r9d, dword ptr [rax]
.L1ce13f:
	mov r10, qword ptr [rax - 12]
	mov r11d, dword ptr [r10]
	cmp r11d, r9d
	cmovl r9d, r11d
	cmp r11d, r8d
	cmovl r9d, r8d
	mov dword ptr [r10], r9d
.L1ce157:
	inc rcx
	add rax, 48
	jmp .L1ce10d
.L1ce160:
	ret
	.size clamp_layout_settings, . - clamp_layout_settings
.endif

// Computes sizes and positions of the menu from theme and settings and says if they changed.
.ifndef FROM_C_compute_menu_layout
	.section .text.compute_menu_layout,"ax",@progbits
	.globl compute_menu_layout
	.type compute_menu_layout,@function
compute_menu_layout:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 552
	movabs rbx, 627065227364
	xor eax, eax
	vmovsd qword ptr [rbp - 448], xmm1
	vmovsd qword ptr [rbp - 248], xmm0
.L1ce191:
	cmp rax, 18
	je .L1ce1a6
	mov ecx, dword ptr [rbx + 4*rax]
	mov dword ptr [rbp + 4*rax - 544], ecx
	inc rax
	jmp .L1ce191
.L1ce1a6:
	call get_selected_theme_id
	mov edi, eax
	call get_effective_theme_index
	movsxd r14, eax
	lea r12, [rip + data_2bee30]
	mov rax, r14
	shl rax, 4
	add r12, rax
	call get_theme_settings_block
	mov eax, dword ptr [rax + 36]
	cmp eax, 56
	mov qword ptr [rbp - 160], rax
	setb byte ptr [rbp - 320]
	call is_new_menu_style_active
	mov r13d, eax
	mov eax, dword ptr [rbp - 544]
	vmovsd xmm4, qword ptr [rip + long_2436a0]
	mov ecx, dword ptr [rbp - 540]
	mov r15d, dword ptr [rbp - 516]
	mov qword ptr [rbp - 72], r12
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm1, xmm0, qword ptr [rip + long_2436a8]
	mov dword ptr [rbp - 356], eax
	mov eax, dword ptr [rbp - 500]
	mov dword ptr [rbp - 352], ecx
	vcvtsi2sd xmm0, xmm15, ecx
	mov dword ptr [rbp - 44], eax
	vfmadd213sd xmm0, xmm1, xmm4
	vcvttpd2dq xmm0, xmm0
	vcvtsi2sd xmm3, xmm15, r15d
	vcvtdq2pd xmm2, xmm0
	vmovapd xmm0, xmm1
	vfmadd213sd xmm0, xmm3, xmm4
	vmovsd qword ptr [rbp - 264], xmm3
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	vmovapd xmmword ptr [rbp - 224], xmm0
	test eax, eax
	je .L1ce27f
	movzx eax, byte ptr [r12 + 3]
	vcvtsi2sd xmm0, xmm15, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x2b,0x54,0x07,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x14,0x54,0x07,0x00
.endif
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm3, xmm0
	jmp .L1ce283
.L1ce27f:
	vxorpd xmm3, xmm3, xmm3
.L1ce283:
	mov eax, dword ptr [rbp - 520]
	mov ecx, dword ptr [rbp - 512]
	mov dword ptr [rbp - 164], eax
	mov dword ptr [rbp - 360], ecx
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	vmovapd xmmword ptr [rbp - 64], xmm1
	vmovaps xmmword ptr [rbp - 336], xmm2
	jne .L1ce30d
	vmovapd xmmword ptr [rbp - 96], xmm3
	call get_selected_theme_id
	mov edi, eax
	call is_video_theme_index
	vmovapd xmm3, xmmword ptr [rbp - 96]
	test eax, eax
	je .L1ce2cf
	vxorpd xmm3, xmm3, xmm3
.L1ce2cf:
	vmovapd xmm0, xmmword ptr [rbp - 336]
	cmp dword ptr [rbp - 44], 0
	je .L1ce308
	vmovapd xmm1, xmmword ptr [rbp - 64]
	test eax, eax
	je .L1ce30d
	vmulsd xmm0, xmm0, qword ptr [rip + long_2435b0]
	vdivsd xmm0, xmm0, qword ptr [rip + long_243f20]
	vaddsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm3, xmm0
	jmp .L1ce30d
.L1ce308:
	vmovapd xmm1, xmmword ptr [rbp - 64]
.L1ce30d:
	mov dword ptr [rbp - 168], r15d
	push 1
	pop rax
	vmovapd xmm0, xmmword ptr [rbp - 224]
	mov rdx, qword ptr [rbp - 72]
	movabs rcx, 74309384053447045
	shlx rax, rax, r14
	bt rcx, r14
	jb .L1ce351
	movzx ecx, byte ptr [rdx + 4]
	vcvtsi2sd xmm0, xmm15, ecx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x57,0x53,0x07,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x40,0x53,0x07,0x00
.endif
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
.L1ce351:
	movzx r14d, byte ptr [rdx]
	movzx r15d, word ptr [rdx + 6]
	movabs rcx, 4566650022153150453
	vmovapd xmmword ptr [rbp - 304], xmm0
	vmovapd xmmword ptr [rbp - 96], xmm3
	test rax, rcx
	je .L1ce38d
	test r13d, r13d
	je .L1ce395
	call get_active_theme_id
	xor ecx, ecx
	cmp eax, 17
	sete cl
	mov dword ptr [rbp - 76], ecx
	jmp .L1ce39c
.L1ce38d:
	push 1
	pop rax
	mov dword ptr [rbp - 76], eax
	jmp .L1ce39c
.L1ce395:
	mov dword ptr [rbp - 76], 0
.L1ce39c:
	vcvtsi2sd xmm0, xmm15, r15d
	vmovapd xmmword ptr [rbp - 240], xmm0
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov r15d, dword ptr [rbp - 168]
	cmp r15d, 54
	jl .L1ce3c9
	vmovapd xmm1, xmm0
	jmp .L1ce3d9
.L1ce3c9:
	vmovsd xmm1, qword ptr [rbp - 264]
	vdivsd xmm1, xmm1, qword ptr [rip + long_244228]
.L1ce3d9:
	vmovapd xmm2, xmmword ptr [rbp - 64]
	vmovapd xmm3, xmmword ptr [rbp - 240]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa9,0x1d,0xb1,0x52,0x07,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa9,0x1d,0x9a,0x52,0x07,0x00
.endif
	vcvtsi2sd xmm2, xmm15, r14d
	cmp eax, 6
	je .L1ce3fd
	vmovapd xmm1, xmm0
.L1ce3fd:
	vmulsd xmm0, xmm1, xmm2
	vcvttpd2dq xmm1, xmm3
	vmovsd qword ptr [rbp - 256], xmm0
	vmovapd xmmword ptr [rbp - 240], xmm1
	call get_active_theme_id
	cmp eax, 11
	jne .L1ce445
	vmovsd xmm0, qword ptr [rbp - 264]
	vmovsd xmm1, qword ptr [rbp - 256]
	vmulsd xmm0, xmm0, qword ptr [rip + long_243b48]
	vucomisd xmm1, xmm0
	jbe .L1ce445
	vmovsd qword ptr [rbp - 256], xmm0
.L1ce445:
	vcvtdq2pd xmm0, qword ptr [rbp - 240]
	vmovapd xmmword ptr [rbp - 464], xmm0
	call get_active_theme_id
	mov dword ptr [rbp - 348], eax
	call get_active_theme_id
	xor eax, 57
	or eax, r13d
	jne .L1ce48e
	cmp dword ptr [rip + menu_page_number], 0
	vmovapd xmm0, xmmword ptr [rbp - 224]
	je .L1ce486
	vmovapd xmm0, xmmword ptr [rbp - 304]
.L1ce486:
	vmovapd xmmword ptr [rbp - 304], xmm0
.L1ce48e:
	call get_active_theme_id
	mov dword ptr [rbp - 80], r13d
	cmp eax, 48
	jne .L1ce4b4
	vmovapd xmm0, xmmword ptr [rbp - 304]
	vaddsd xmm0, xmm0, qword ptr [rbp - 464]
	vmovapd xmmword ptr [rbp - 304], xmm0
.L1ce4b4:
	call get_active_theme_id
	mov r12d, eax
	call get_active_theme_id
	vmovapd xmm0, xmmword ptr [rbp - 64]
	mov r13d, eax
	vmulsd xmm0, xmm0, qword ptr [rip + long_2434f8]
	vmovsd qword ptr [rbp - 144], xmm0
	cmp r15d, 76
	je .L1ce4e7
	vmovapd xmm0, xmmword ptr [rbp - 224]
.L1ce4e7:
	vmovsd qword ptr [rbp - 240], xmm0
	call get_active_theme_id
	vmovsd xmm1, qword ptr [rbp - 240]
	vmovaps xmm3, xmmword ptr [rbp - 96]
	mov r14d, eax
	vmovapd xmm0, xmm1
	vmovaps xmm2, xmm3
	cmp r12d, 52
	setne byte ptr [rbp - 288]
	je .L1ce529
	vmovapd xmm0, xmmword ptr [rbp - 224]
	vmovsd xmm2, qword ptr [rbp - 144]
.L1ce529:
	mov eax, r14d
	mov ecx, r15d
	xor eax, 51
	xor ecx, 72
	cmp r13d, 33
	je .L1ce543
	vmovapd xmm1, xmm0
	vmovaps xmm2, xmm3
.L1ce543:
	vmovapd xmm0, xmmword ptr [rbp - 64]
	or eax, ecx
	jne .L1ce554
	vmulsd xmm1, xmm0, qword ptr [rip + layout_long_243de8]
.L1ce554:
	cmp dword ptr [rbp - 44], 0
	vmovsd qword ptr [rbp - 240], xmm1
	jne .L1ce566
	vmovaps xmm2, xmm3
.L1ce566:
	vcvtsi2sd xmm0, xmm15, dword ptr [rbp - 164]
	vmovsd qword ptr [rbp - 224], xmm2
	vmovapd xmmword ptr [rbp - 96], xmm0
	call get_active_theme_id
	mov ecx, r15d
	mov r13d, eax
	xor eax, 54
	xor ecx, 62
	or ecx, eax
	je .L1ce597
	vmovapd xmm1, xmmword ptr [rbp - 64]
	jmp .L1ce5ac
.L1ce597:
	vmovapd xmm1, xmmword ptr [rbp - 64]
	vmulsd xmm0, xmm1, qword ptr [rip + long_243cb8]
	vmovsd qword ptr [rbp - 240], xmm0
.L1ce5ac:
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	vmovapd xmm3, xmmword ptr [rbp - 96]
	vmovsd xmm2, qword ptr [rbp - 224]
	cmp dword ptr [rbp - 80], 0
	vfmadd213sd xmm3, xmm1, xmm0
	je .L1ce5f9
	vxorpd xmm0, xmm0, xmm0
	vucomisd xmm2, xmm0
	jbe .L1ce5f9
	vmovsd xmm0, qword ptr [rip + long_244128]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0xb9,0x50,0x07,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0xa2,0x50,0x07,0x00
.endif
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	vucomisd xmm0, xmm2
	jbe .L1ce5f9
	vmovapd xmm2, xmm0
.L1ce5f9:
	vcvttpd2dq xmm0, xmm3
	vmovsd qword ptr [rbp - 224], xmm2
	cmp r12d, 52
	jne .L1ce615
	vmovsd xmm4, qword ptr [rip + long_243cc0]
	jmp .L1ce638
.L1ce615:
	vmovapd xmmword ptr [rbp - 96], xmm0
	call get_active_theme_id
	xor ecx, ecx
	cmp eax, 50
	lea rax, [rip + layout_data_241720]
	vmovapd xmm0, xmmword ptr [rbp - 96]
	sete cl
	vmovsd xmm4, qword ptr [rax + 8*rcx]
.L1ce638:
	vcvtdq2pd xmm0, xmm0
	movabs r15, 40532405236269056
	vmovaps xmmword ptr [rbp - 96], xmm0
	cmp r12d, 52
	jne .L1ce65b
	vmovsd xmm5, qword ptr [rip + long_2443e0]
	jmp .L1ce684
.L1ce65b:
	vmovapd xmmword ptr [rbp - 144], xmm4
	call get_active_theme_id
	xor ecx, ecx
	cmp eax, 50
	lea rax, [rip + layout_data_241450]
	vmovapd xmm4, xmmword ptr [rbp - 144]
	sete cl
	vmovsd xmm5, qword ptr [rax + 8*rcx]
.L1ce684:
	vmovapd xmm2, xmmword ptr [rbp - 64]
	vmovapd xmm0, xmmword ptr [rbp - 304]
	mov rax, qword ptr [rbp - 160]
	shrx r15, r15, rax
	cmp r12d, 52
	jne .L1ce6ad
	vmovsd xmm3, qword ptr [rip + long_2430f0]
	jmp .L1ce6b9
.L1ce6ad:
	mov rax, qword ptr [rbp - 72]
	movzx eax, byte ptr [rax + 2]
	vcvtsi2sd xmm3, xmm15, eax
.L1ce6b9:
	vaddsd xmm0, xmm0, qword ptr [rbp - 96]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa9,0x25,0xd9,0x4f,0x07,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa9,0x25,0xc2,0x4f,0x07,0x00
.endif
	vmovapd xmmword ptr [rbp - 128], xmm3
	vaddsd xmm0, xmm0, qword ptr [rbp - 224]
	vaddsd xmm0, xmm0, qword ptr [rbp - 464]
	cmp r14d, 51
	jne .L1ce6f9
	xor eax, eax
	cmp dword ptr [rbp - 44], 0
	lea rcx, [rip + layout_data_241850]
	sete al
	vmovsd xmm1, qword ptr [rcx + 8*rax]
	jmp .L1ce70d
.L1ce6f9:
	cmp r13d, 54
	je .L1ce705
	vxorpd xmm1, xmm1, xmm1
	jmp .L1ce71e
.L1ce705:
	vmovsd xmm1, qword ptr [rip + layout_long_2426f8]
.L1ce70d:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa9,0x0d,0x8a,0x4f,0x07,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa9,0x0d,0x73,0x4f,0x07,0x00
.endif
	vcvttpd2dq xmm1, xmm1
	vcvtdq2pd xmm1, xmm1
.L1ce71e:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa9,0x2d,0x79,0x4f,0x07,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa9,0x2d,0x62,0x4f,0x07,0x00
.endif
	vaddsd xmm0, xmm0, xmm1
	mov rdi, qword ptr [rbp - 160]
	vmovsd qword ptr [rbp - 112], xmm0
	vcvttpd2dq xmm0, xmm4
	vmovapd xmmword ptr [rbp - 144], xmm0
	vmovapd xmmword ptr [rbp - 192], xmm5
	call is_theme_57_or_61
	test eax, eax
	jne .L1ce764
	vmovsd xmm5, qword ptr [rbp - 112]
	vmovapd xmm1, xmmword ptr [rbp - 64]
	vmovapd xmm3, xmm5
	jmp .L1ce78b
.L1ce764:
	vmovsd xmm0, qword ptr [rip + long_2429d8]
	vmovapd xmm1, xmmword ptr [rbp - 64]
	vmovsd xmm5, qword ptr [rbp - 112]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x21,0x4f,0x07,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x0a,0x4f,0x07,0x00
.endif
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	vaddsd xmm3, xmm5, xmm0
.L1ce78b:
	vcvtdq2pd xmm0, qword ptr [rbp - 144]
	vmovapd xmm4, xmmword ptr [rbp - 128]
	vmovsd xmm2, qword ptr [rip + long_2436a0]
	mov al, byte ptr [rbp - 320]
	and al, r15b
	cmp dword ptr [rbp - 44], 0
	mov r15d, eax
	vfmadd213sd xmm4, xmm1, xmm2
	vmovaps xmmword ptr [rbp - 144], xmm0
	vcvttpd2dq xmm0, xmmword ptr [rbp - 192]
	jne .L1ce7cb
	vmovapd xmm3, xmm5
.L1ce7cb:
	vmovsd qword ptr [rbp - 192], xmm3
	vmovsd xmm3, qword ptr [rip + long_2436b0]
	vmovsd xmm2, qword ptr [rip + long_2436a0]
	vcvtdq2pd xmm0, xmm0
	vmovaps xmmword ptr [rbp - 320], xmm0
	vcvttpd2dq xmm0, xmm4
	vmovapd xmmword ptr [rbp - 112], xmm0
	vfmadd213sd xmm3, xmm1, xmm2
	vmovapd xmmword ptr [rbp - 128], xmm3
	call get_active_theme_id
	mov r14d, eax
	test r15b, r15b
	jne .L1ce819
	vmovsd xmm8, qword ptr [rip + long_243cc8]
	jmp .L1ce821
.L1ce819:
	vmovsd xmm8, qword ptr [rip + long_243c48]
.L1ce821:
	vmovapd xmm2, xmmword ptr [rbp - 320]
	vcvttpd2dq xmm1, xmmword ptr [rbp - 128]
	vmovsd xmm10, qword ptr [rip + long_244228]
	vmovapd xmm0, xmmword ptr [rbp - 336]
	vaddsd xmm5, xmm2, qword ptr [rbp - 144]
	vcvtdq2pd xmm2, qword ptr [rbp - 112]
	vmovapd xmm3, xmm10
	jne .L1ce859
	vmovsd xmm3, qword ptr [rip + layout_long_243400]
.L1ce859:
	cmp dword ptr [rbp - 160], 53
	vcvtdq2pd xmm4, xmm1
	vaddsd xmm1, xmm5, xmm2
	je .L1ce86e
	vmovapd xmm10, xmm3
.L1ce86e:
	vaddsd xmm9, xmm1, xmm4
	vmovsd qword ptr [rbp - 384], xmm5
	vmovapd xmmword ptr [rbp - 160], xmm4
	vmovsd qword ptr [rbp - 128], xmm8
	cmp r13d, 54
	jne .L1ce99b
	cmp dword ptr [rbp - 508], 0
	je .L1ce99b
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vmovsd qword ptr [rbp - 208], xmm10
	vmovsd qword ptr [rbp - 112], xmm9
	call min_of_two_ratios
	vmovsd xmm2, qword ptr [rip + long_244010]
	vmovsd xmm1, qword ptr [rip + long_2427b0]
	vmovsd xmm8, qword ptr [rbp - 128]
	vmovapd xmm5, xmmword ptr [rbp - 64]
	mov r15d, dword ptr [rbp - 532]
	vxorpd xmm4, xmm4, xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x15,0x8d,0x4a,0x07,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x15,0x76,0x4a,0x07,0x00
.endif
	vfmsub213sd xmm1, xmm0, qword ptr [rbp - 96]
	vaddsd xmm1, xmm1, qword ptr [rip + long_242ba0]
	vcvttpd2dq xmm0, xmm2
	vcvtdq2pd xmm3, xmm0
	vaddsd xmm0, xmm3, qword ptr [rip + long_2430f0]
	vcvttpd2dq xmm1, xmm1
	vcvtdq2pd xmm1, xmm1
	vsubsd xmm2, xmm0, xmm8
	vcmpltsd xmm0, xmm8, xmm0
	vandpd xmm6, xmm0, xmm2
	vxorpd xmm2, xmm2, xmm2
	cmp r15d, 2
	jne .L1ce96f
	vmovsd xmm4, qword ptr [rip + long_244730]
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	mov rax, qword ptr [rbp - 72]
	movzx eax, byte ptr [rax + 2]
	vfmadd213sd xmm4, xmm5, xmm0
	vcvttpd2dq xmm4, xmm4
	vcvtdq2pd xmm4, xmm4
	vaddsd xmm3, xmm4, xmm3
	vcvtsi2sd xmm4, xmm15, eax
	vsubsd xmm3, xmm3, qword ptr [rbp - 320]
	vfmadd213sd xmm4, xmm5, xmm0
	vsubsd xmm3, xmm3, qword ptr [rbp - 144]
	vcvttpd2dq xmm4, xmm4
	vcvtdq2pd xmm4, xmm4
	vsubsd xmm4, xmm3, xmm4
.L1ce96f:
	vmovsd xmm9, qword ptr [rbp - 112]
	vmaxsd xmm0, xmm4, xmm2
	vmovsd xmm10, qword ptr [rbp - 208]
	vmovsd qword ptr [rbp - 376], xmm0
	vaddsd xmm9, xmm9, xmm0
	vmovapd xmm0, xmmword ptr [rbp - 336]
	vmaxsd xmm1, xmm1, xmm10
	jmp .L1ce9bb
.L1ce99b:
	vmovapd xmm5, xmmword ptr [rbp - 64]
	mov r15d, dword ptr [rbp - 532]
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm6, xmm6, xmm6
	vmovsd qword ptr [rbp - 376], xmm1
	vmovapd xmm1, xmm10
.L1ce9bb:
	vcvtsi2sd xmm2, xmm15, dword ptr [rbp - 524]
	xor r14d, 53
	xor eax, eax
	cmp r12d, 52
	lea rcx, [rip + layout_data_241730]
	vmovsd xmm4, qword ptr [rip + long_2436a0]
	vmovsd xmm7, qword ptr [rbp - 240]
	mov dword ptr [rbp - 344], r12d
	sete al
	vaddsd xmm2, xmm2, qword ptr [rip + layout_long_244278]
	vmaxsd xmm3, xmm1, xmm2
	vmovsd xmm2, qword ptr [rcx + 8*rax]
	mov ecx, dword ptr [rbp - 536]
	mov edx, ecx
	xor edx, 19
	or edx, r14d
	or edx, dword ptr [rbp - 492]
	vfmadd132sd xmm2, xmm4, xmm5
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd1,0xb9,0x25,0x97,0x3c,0x07,0x00
.else
	.byte 0xc4,0xe2,0xd1,0xb9,0x25,0x80,0x3c,0x07,0x00
.endif
	vmovsd xmm5, qword ptr [rbp - 192]
	sete dl
	cmp qword ptr [rip + menu_bitmap_object], 0
	vcvttpd2dq xmm2, xmm2
	setne sil
	vcvtdq2pd xmm2, xmm2
	and sil, dl
	movzx edx, sil
	add ecx, edx
	vaddsd xmm2, xmm7, xmm2
	vcvttpd2dq xmm4, xmm4
	vcvtdq2pd xmm4, xmm4
	vmovapd xmmword ptr [rbp - 592], xmm4
	vaddsd xmm4, xmm2, xmm4
	vmovsd xmm2, qword ptr [rip + long_242e68]
	vsubsd xmm2, xmm2, xmm10
	vsubsd xmm4, xmm2, xmm4
	vminsd xmm3, xmm4, xmm3
	vsubsd xmm4, xmm2, xmm3
	vsubsd xmm4, xmm4, xmm5
	vdivsd xmm4, xmm4, xmm7
	vcvttsd2si eax, xmm4
	cmp ecx, eax
	cmovge ecx, eax
	add edx, 19
	cmp ecx, 2
	push 1
	pop r12
	cmovge r12d, ecx
	cmp ecx, edx
	cmovg r12d, edx
	vcvtsi2sd xmm4, xmm15, r12d
	vfmadd213sd xmm4, xmm7, xmm5
	vsubsd xmm2, xmm2, xmm4
	vminsd xmm2, xmm2, xmm3
	vmaxsd xmm5, xmm1, xmm2
	cmp r13d, 54
	jne .L1ceac3
	vcvttpd2dq xmm1, xmm5
	vcvtdq2pd xmm5, xmm1
.L1ceac3:
	cmp byte ptr [rbp - 288], 0
	mov r13d, dword ptr [rbp - 80]
	vxorpd xmm2, xmm2, xmm2
	vxorpd xmm1, xmm1, xmm1
	jne .L1ceae0
	vmovsd xmm1, qword ptr [rbp - 384]
.L1ceae0:
	vxorpd xmm7, xmm7, xmm7
	cmp r15d, 2
	je .L1ceaee
	vmovapd xmm7, xmm1
.L1ceaee:
	vsubsd xmm9, xmm9, xmm7
	jne .L1ceafe
	vmovsd xmm1, qword ptr [rip + layout_long_244668]
	jmp .L1ceb32
.L1ceafe:
	cmp r15d, 1
	jne .L1ceb22
	vmovsd xmm1, qword ptr [rip + long_2438d0]
	vsubsd xmm1, xmm1, xmm0
	vmulsd xmm1, xmm1, qword ptr [rip + long_2436a0]
	vcvttpd2dq xmm1, xmm1
	vcvtdq2pd xmm1, xmm1
	jmp .L1ceb2e
.L1ceb22:
	vmovsd xmm1, qword ptr [rip + layout_long_2427b8]
	vsubsd xmm1, xmm1, xmm0
.L1ceb2e:
	vmovapd xmm2, xmm9
.L1ceb32:
	vcvtsi2sd xmm3, xmm15, dword ptr [rbp - 528]
	vaddsd xmm3, xmm1, xmm3
	vaddsd xmm4, xmm3, xmm0
	vaddsd xmm0, xmm6, xmm7
	vmovapd xmm6, xmm9
	cmp r15d, 2
	je .L1ceb54
	vmovapd xmm6, xmm0
.L1ceb54:
	vmovsd qword ptr [rbp - 472], xmm0
	vsubsd xmm0, xmm3, xmm2
	vaddsd xmm2, xmm6, xmm4
	vmovsd xmm4, qword ptr [rip + long_2438d0]
	vmovsd qword ptr [rbp - 368], xmm6
	vsubsd xmm6, xmm4, xmm8
	vsubsd xmm4, xmm2, xmm6
	vucomisd xmm2, xmm6
	vcmpltsd xmm2, xmm6, xmm2
	vmovsd qword ptr [rbp - 192], xmm6
	vandpd xmm2, xmm2, xmm4
	vsubsd xmm2, xmm3, xmm2
	jbe .L1ceb9c
	vsubsd xmm0, xmm0, xmm4
.L1ceb9c:
	vsubsd xmm3, xmm8, xmm0
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	vcmpltsd xmm0, xmm0, xmm8
	vaddsd xmm3, xmm2, xmm3
	vblendvpd xmm2, xmm2, xmm3, xmm0
	jne .L1cebd3
	vsubsd xmm0, xmm2, xmm1
	vaddsd xmm1, xmm5, qword ptr [rip + layout_long_243810]
	vcvttsd2si eax, xmm0
	mov dword ptr [rbx + 16], eax
	vcvttsd2si eax, xmm1
	mov dword ptr [rbx + 20], eax
.L1cebd3:
	vmovsd qword ptr [rbp - 112], xmm9
	vmovapd xmmword ptr [rbp - 288], xmm2
	vmovsd qword ptr [rbp - 392], xmm7
	vmovapd xmmword ptr [rbp - 560], xmm5
	test r13d, r13d
	je .L1cec51
	call get_selected_theme_id
	mov r14d, eax
	call get_selected_theme_id
	vpbroadcastd xmm1, dword ptr [rip + layout_int_23ffc0]
	vmovd xmm0, r14d
	vmovddup xmm3, qword ptr [rbp - 64]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0x83,0x4a,0x07,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0x6c,0x4a,0x07,0x00
.endif
	vpinsrd xmm0, xmm0, eax, 1
	vpcmpeqd xmm0, xmm0, xmm1
	vmovapd xmm1, xmmword ptr [rip + layout_block_241f60]
	vpmovsxdq xmm0, xmm0
	vblendvpd xmm0, xmm1, xmmword ptr [rip + layout_block_2419c0], xmm0
	vfmadd231pd xmm2, xmm0, xmm3
	vcvttpd2dq xmm0, xmm2
	vcvtdq2pd xmm0, xmm0
	vhaddpd xmm0, xmm0, xmm0
	jmp .L1cec55
.L1cec51:
	vxorpd xmm0, xmm0, xmm0
.L1cec55:
	vmovapd xmmword ptr [rbp - 208], xmm0
	call get_selected_theme_id
	xor ebx, ebx
	cmp eax, 55
	jne .L1cecb8
	mov eax, dword ptr [rip + is_menu_in_alternate_style]
	vmovapd xmm6, xmmword ptr [rbp - 336]
	vmovapd xmm7, xmmword ptr [rbp - 160]
	vmovapd xmm4, xmmword ptr [rbp - 288]
	vmovsd xmm8, qword ptr [rbp - 128]
	vmovsd xmm9, qword ptr [rbp - 112]
	cmp r15d, 2
	je .L1cf35e
	vmovapd xmm5, xmmword ptr [rbp - 64]
	vmovapd xmm10, xmmword ptr [rbp - 208]
	test eax, eax
	jne .L1cece7
	cmp dword ptr [rbp - 496], 0
	sete bl
	jmp .L1cece7
.L1cecb8:
	vmovapd xmm5, xmmword ptr [rbp - 64]
	vmovapd xmm6, xmmword ptr [rbp - 336]
	vmovapd xmm7, xmmword ptr [rbp - 160]
	vmovapd xmm4, xmmword ptr [rbp - 288]
	vmovsd xmm8, qword ptr [rbp - 128]
	vmovsd xmm9, qword ptr [rbp - 112]
.L1cecdf:
	vmovapd xmm10, xmmword ptr [rbp - 208]
.L1cece7:
	test r13d, r13d
	je .L1cee0d
	vmovapd xmm0, xmm10
	cmp r15d, 2
	je .L1ced16
	cmp r15d, 1
	je .L1ced06
	vxorpd xmm0, xmm0, xmm0
	jmp .L1ced16
.L1ced06:
	vmulsd xmm0, xmm10, qword ptr [rip + long_2436a0]
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
.L1ced16:
	vmovapd xmm1, xmm9
	test bl, bl
	je .L1ceda9
	vmovapd xmmword ptr [rbp - 576], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	vmovapd xmm5, xmmword ptr [rbp - 64]
	vmovapd xmm7, xmmword ptr [rbp - 160]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd1,0xa9,0x05,0x47,0x49,0x07,0x00
.else
	.byte 0xc4,0xe2,0xd1,0xa9,0x05,0x30,0x49,0x07,0x00
.endif
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	vaddsd xmm1, xmm7, xmm0
	vmovapd xmm0, xmm1
	cmp r15d, 2
	je .L1ced77
	vmovsd xmm0, qword ptr [rbp - 472]
.L1ced77:
	vmovsd qword ptr [rbp - 368], xmm0
	vmovapd xmm6, xmmword ptr [rbp - 336]
	vmovapd xmm4, xmmword ptr [rbp - 288]
	vmovsd xmm8, qword ptr [rbp - 128]
	vmovsd xmm9, qword ptr [rbp - 112]
	vmovapd xmm10, xmmword ptr [rbp - 208]
	vmovapd xmm0, xmmword ptr [rbp - 576]
.L1ceda9:
	vaddsd xmm0, xmm4, xmm0
	vmovapd xmm2, xmm0
	cmp r15d, 2
	je .L1cedbb
	vsubsd xmm2, xmm0, xmm1
.L1cedbb:
	vsubsd xmm1, xmm2, xmm10
	vaddsd xmm2, xmm0, xmm6
	vaddsd xmm2, xmm2, qword ptr [rbp - 368]
	vmovsd xmm3, qword ptr [rbp - 192]
	vsubsd xmm4, xmm2, xmm3
	vucomisd xmm2, xmm3
	vsubsd xmm3, xmm1, xmm4
	jbe .L1cede6
	vsubsd xmm0, xmm0, xmm4
.L1cede6:
	vmovsd xmm4, qword ptr [rbp - 192]
	vcmpltsd xmm2, xmm4, xmm2
	vblendvpd xmm1, xmm1, xmm3, xmm2
	vsubsd xmm2, xmm8, xmm1
	vcmpltsd xmm1, xmm1, xmm8
	vaddsd xmm2, xmm0, xmm2
	vblendvpd xmm4, xmm0, xmm2, xmm1
.L1cee0d:
	mov rax, qword ptr [rbp - 72]
	cmp dword ptr [rbp - 344], 52
	movzx eax, byte ptr [rax + 2]
	vcvtsi2sd xmm0, xmm15, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd1,0xa9,0x05,0x77,0x48,0x07,0x00
.else
	.byte 0xc4,0xe2,0xd1,0xa9,0x05,0x60,0x48,0x07,0x00
.endif
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	vmovapd xmmword ptr [rbp - 128], xmm0
	jne .L1ceef4
	cmp r15d, 2
	jne .L1cee64
	vaddsd xmm0, xmm4, xmm6
	vaddsd xmm0, xmm0, qword ptr [rbp - 320]
	vmovsd xmm1, qword ptr [rbp - 192]
	vaddsd xmm0, xmm0, qword ptr [rbp - 144]
	vsubsd xmm1, xmm1, xmm0
	jmp .L1cee6e
.L1cee64:
	vsubsd xmm0, xmm4, xmm10
	vsubsd xmm1, xmm0, xmm8
.L1cee6e:
	vmovsd xmm0, qword ptr [rip + long_243c70]
	vsubsd xmm2, xmm1, xmm7
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd1,0xa9,0x05,0x1d,0x48,0x07,0x00
.else
	.byte 0xc4,0xe2,0xd1,0xa9,0x05,0x06,0x48,0x07,0x00
.endif
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	vucomisd xmm2, xmm0
	ja .L1ceeae
	vmovsd xmm0, qword ptr [rip + long_2430f0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd1,0xa9,0x05,0xfe,0x47,0x07,0x00
.else
	.byte 0xc4,0xe2,0xd1,0xa9,0x05,0xe7,0x47,0x07,0x00
.endif
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	vmaxsd xmm0, xmm0, xmm2
.L1ceeae:
	vmovsd xmm2, qword ptr [rip + layout_long_242be8]
	vsubsd xmm1, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd1,0xa9,0x15,0xdd,0x47,0x07,0x00
.else
	.byte 0xc4,0xe2,0xd1,0xa9,0x15,0xc6,0x47,0x07,0x00
.endif
	vmaxsd xmm3, xmm1, xmm7
	vcvttpd2dq xmm2, xmm2
	vcvtdq2pd xmm2, xmm2
	vcmpltsd xmm1, xmm2, xmm1
	vblendvpd xmm7, xmm3, xmm2, xmm1
	vmovsd xmm2, qword ptr [rbp - 384]
	vaddsd xmm1, xmm0, xmm7
	cmp r15d, 2
	je .L1ceef0
	vxorpd xmm2, xmm2, xmm2
.L1ceef0:
	vaddsd xmm9, xmm2, xmm1
.L1ceef4:
	vaddsd xmm1, xmm4, qword ptr [rbp - 248]
	cmp r15d, 2
	jne .L1cef18
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0xb6,0x47,0x07,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0x9f,0x47,0x07,0x00
.endif
	vaddsd xmm2, xmm4, xmm6
	vaddsd xmm2, xmm9, xmm2
	vxorpd xmm2, xmm2, xmm3
	jmp .L1cef2c
.L1cef18:
	vmovsd xmm2, qword ptr [rip + long_2438d0]
	vsubsd xmm2, xmm2, xmm4
	vaddsd xmm2, xmm9, xmm2
	vaddsd xmm2, xmm10, xmm2
.L1cef2c:
	vfmadd132sd xmm2, xmm1, qword ptr [rbp - 448]
	vaddsd xmm1, xmm2, xmm6
	vmovsd qword ptr [rbp - 112], xmm1
	vaddsd xmm1, xmm1, qword ptr [rbp - 320]
	vmovapd xmmword ptr [rbp - 208], xmm1
	cmp r15d, 2
	je .L1cef69
	vsubsd xmm1, xmm2, qword ptr [rbp - 320]
	vsubsd xmm1, xmm1, qword ptr [rbp - 144]
	vsubsd xmm1, xmm1, xmm10
.L1cef69:
	vaddsd xmm3, xmm0, qword ptr [rbp - 376]
	mov r14d, dword ptr [rbp - 168]
	mov r15d, dword ptr [rbp - 360]
	vmovapd xmmword ptr [rbp - 288], xmm4
	vmovapd xmmword ptr [rbp - 448], xmm1
	vmovsd qword ptr [rbp - 344], xmm3
	je .L1cefa3
	vsubsd xmm0, xmm1, xmm3
	vsubsd xmm0, xmm0, xmm7
	jmp .L1cefaf
.L1cefa3:
	vaddsd xmm0, xmm1, qword ptr [rbp - 144]
	vaddsd xmm0, xmm3, xmm0
.L1cefaf:
	vsubsd xmm1, xmm2, xmm10
	vmovapd xmmword ptr [rbp - 160], xmm7
	vmovapd xmmword ptr [rbp - 192], xmm2
	vmovsd qword ptr [rbp - 248], xmm1
	test bl, bl
	je .L1cf013
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	vmovapd xmm1, xmmword ptr [rbp - 64]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0xa9,0x46,0x07,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x92,0x46,0x07,0x00
.endif
	vmovsd xmm1, qword ptr [rbp - 248]
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	vsubsd xmm0, xmm1, xmm0
	vsubsd xmm0, xmm0, qword ptr [rbp - 160]
.L1cf013:
	mov eax, dword ptr [rbp - 356]
	vmovsd qword ptr [rbp - 72], xmm0
	mov dword ptr [rbp - 432], eax
	mov eax, dword ptr [rbp - 352]
	mov dword ptr [rbp - 428], eax
	mov eax, dword ptr [rbp - 164]
	mov dword ptr [rbp - 424], eax
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbp - 420], r14d
	mov dword ptr [rbp - 416], r15d
	mov dword ptr [rbp - 412], eax
	call get_selected_theme_id
	mov dword ptr [rbp - 408], eax
	mov eax, r13d
	mov ebx, 2166136261
	xor ecx, ecx
	mov dword ptr [rbp - 404], r13d
	add rax, 7
.L1cf073:
	cmp rax, rcx
	je .L1cf08a
	xor ebx, dword ptr [rbp + 4*rcx - 432]
	inc rcx
	imul ebx, ebx, 16777619
	jmp .L1cf073
.L1cf08a:
	call get_active_theme_id
	xor eax, 57
	or eax, r13d
	jne .L1cf0a8
	mov eax, ebx
	xor eax, 1073741824
	cmp dword ptr [rip + menu_page_number], 0
	cmove ebx, eax
.L1cf0a8:
	vmovsd xmm4, qword ptr [rbp - 392]
	vmovapd xmm11, xmmword ptr [rbp - 64]
	vmovapd xmm12, xmmword ptr [rbp - 304]
	vmovapd xmm13, xmmword ptr [rbp - 160]
	vmovapd xmm14, xmmword ptr [rbp - 560]
	vmovapd xmm15, xmmword ptr [rbp - 288]
	vmovsd xmm0, qword ptr [rbp - 72]
	vxorpd xmm2, xmm2, xmm2
	vucomisd xmm4, xmm2
	jbe .L1cf0f9
	vmovsd xmm0, qword ptr [rbp - 248]
	vsubsd xmm0, xmm0, qword ptr [rbp - 344]
	vsubsd xmm0, xmm0, xmm13
.L1cf0f9:
	vmovsd qword ptr [rbp - 72], xmm0
	vsubsd xmm0, xmm0, qword ptr [rbp - 192]
	vcmpltsd xmm3, xmm14, qword ptr [rip + long_2440f8]
	vaddsd xmm0, xmm15, xmm0
	vcmpltsd xmm1, xmm0, qword ptr [rip + layout_long_244790]
	vandpd xmm1, xmm3, xmm1
	vmovd eax, xmm1
	test al, 1
	jne .L1cf12e
	vmovapd xmm0, xmm14
	jmp .L1cf14d
.L1cf12e:
	vmovsd xmm1, qword ptr [rip + layout_long_242ee8]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0xba,0x4f,0x07,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0xa3,0x4f,0x07,0x00
.endif
	vaddsd xmm0, xmm13, xmm0
	vcmpltsd xmm0, xmm1, xmm0
	vblendvpd xmm0, xmm14, xmm3, xmm0
.L1cf14d:
	vmovsd xmm3, qword ptr [rbp - 256]
	cmp r14d, 76
	jl .L1cf161
	vmovapd xmm1, xmm3
	jmp .L1cf175
.L1cf161:
	vmovsd xmm1, qword ptr [rbp - 264]
	vdivsd xmm1, xmm1, qword ptr [rip + long_2429c0]
	vmulsd xmm1, xmm1, xmm3
.L1cf175:
	cmp dword ptr [rbp - 348], 13
	vcmpltsd xmm2, xmm2, xmm4
	je .L1cf187
	vmovapd xmm1, xmm3
.L1cf187:
	vmovapd xmm3, xmmword ptr [rbp - 448]
	vaddsd xmm7, xmm14, qword ptr [rbp - 96]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x35,0x04,0x45,0x07,0x00
.else
	.byte 0xc5,0xfb,0x12,0x35,0xed,0x44,0x07,0x00
.endif
	vmovsd xmm9, qword ptr [rip + long_243d80]
	vmovddup xmm5, xmm11
	vblendvpd xmm4, xmm3, xmmword ptr [rbp - 208], xmm2
	vmovapd xmm2, xmmword ptr [rip + layout_block_2422f0]
	vmovsd xmm3, qword ptr [rbp - 112]
	vsubsd xmm3, xmm3, qword ptr [rbp - 128]
	vfmadd213pd xmm2, xmm5, xmm6
	vaddsd xmm8, xmm12, xmm7
	cmp r14d, 56
	jge .L1cf1e9
	vmovsd xmm10, qword ptr [rbp - 264]
	vdivsd xmm10, xmm10, qword ptr [rip + long_2438e0]
	vmulsd xmm9, xmm10, xmm9
.L1cf1e9:
	vcvtsi2sd xmm10, xmm11, r15d
	vmovsd qword ptr [rip + menu_pixel_scale], xmm11
	mov eax, ebx
	vcvttpd2dq xmm2, xmm2
	vunpcklpd xmm9, xmm10, xmm9
	vcvtdq2pd xmm2, xmm2
	vdivpd xmm2, xmm2, xmmword ptr [rip + layout_block_2425b0]
	vfmadd213pd xmm5, xmm9, xmm6
	vmovaps xmm6, xmmword ptr [rbp - 336]
	vcvttpd2dq xmm5, xmm5
	vmovsd qword ptr [rip + screen_stage_height], xmm6
	vmovaps xmm6, xmmword ptr [rbp - 192]
	vcvtdq2pd xmm5, xmm5
	vmovsd qword ptr [rip + screen_stage_width], xmm6
	vmovsd qword ptr [rip + data_2cb630], xmm14
	vmovsd qword ptr [rip + menu_top_position], xmm7
	vmovsd qword ptr [rip + menu_first_row_position], xmm8
	vmovaps xmm6, xmmword ptr [rbp - 96]
	vmovsd xmm8, qword ptr [rbp - 240]
	vmovsd xmm7, qword ptr [rbp - 224]
	vmovsd qword ptr [rip + menu_row_height], xmm6
	vmovsd qword ptr [rip + data_2cb650], xmm8
	vmovsd qword ptr [rip + menu_stage_scale], xmm7
	vmovups xmmword ptr [rip + menu_content_width], xmm5
	vmovlpd qword ptr [rip + list_right_margin], xmm4
	vmovsd xmm4, qword ptr [rbp - 72]
	vmovsd qword ptr [rip + menu_left_edge], xmm4
	vcvtsi2sd xmm4, xmm11, rax
	vaddsd xmm4, xmm4, qword ptr [rip + long_243370]
	mov eax, dword ptr [rbp - 76]
	vmovsd qword ptr [rip + menu_layout_revision_value], xmm4
	vmovaps xmm4, xmmword ptr [rbp - 128]
	vmovsd qword ptr [rip + menu_side_padding], xmm4
	vmovsd qword ptr [rip + menu_right_edge], xmm3
	vmovaps xmm3, xmmword ptr [rbp - 144]
	vmovsd qword ptr [rip + menu_panel_width], xmm13
	vmovsd qword ptr [rip + panel_side_width], xmm3
	vmovaps xmm3, xmmword ptr [rbp - 320]
	vmovsd qword ptr [rip + layout_long_2cb6a8], xmm3
	vmovaps xmm3, xmmword ptr [rbp - 592]
	vmovsd qword ptr [rip + menu_bottom_margin], xmm3
	vmovupd xmmword ptr [rip + menu_scale_factors], xmm2
	mov dword ptr [rip + visible_rows_per_page], r12d
	vmovsd qword ptr [rip + menu_border_thickness], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 464]
	vmovsd qword ptr [rip + menu_header_height], xmm12
	vmovsd qword ptr [rip + menu_row_top_offset], xmm1
	mov dword ptr [rip + layout_int_2cb6e8], eax
	vmovsd qword ptr [rip + long_2cb6f0], xmm15
	vmovsd qword ptr [rip + menu_footer_height], xmm0
	lock
	or dword ptr [rsp - 64], 0
	add rsp, 552
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1cf35e:
	vmovapd xmm5, xmmword ptr [rbp - 64]
	jmp .L1cecdf
	.size compute_menu_layout, . - compute_menu_layout
.endif

// Returns the number of rows shown, rounding up an animated row count.
.ifndef FROM_C_get_visible_row_height_count
	.section .text.get_visible_row_height_count,"ax",@progbits
	.globl get_visible_row_height_count
	.type get_visible_row_height_count,@function
get_visible_row_height_count:
	push rbp
	mov rbp, rsp
	call get_visible_row_count
	vcvtsi2sd xmm1, xmm15, eax
	vmovsd xmm0, qword ptr [rip + menu_visible_height]
	vucomisd xmm0, xmm1
	jae .L1cf490
	vroundsd xmm1, xmm0, xmm0, 11
	xor eax, eax
	vcvttsd2si ecx, xmm0
	vucomisd xmm0, xmm1
	seta al
	add eax, ecx
.L1cf490:
	pop rbp
	ret
	.size get_visible_row_height_count, . - get_visible_row_height_count
.endif

// Divides the list height by the number of rows.
.ifndef FROM_C_get_row_height
	.section .text.get_row_height,"ax",@progbits
	.globl get_row_height
	.type get_row_height,@function
get_row_height:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	xor edi, edi
	call get_row_top_position
	vsubsd xmm0, xmm0, qword ptr [rip + menu_top_position]
	xor edi, edi
	vmovsd qword ptr [rbp - 8], xmm0
	call get_page_row_count
	vmovsd xmm1, qword ptr [rbp - 8]
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm1, xmm0
	add rsp, 16
	pop rbp
	ret
	.size get_row_height, . - get_row_height
.endif

// Returns 0.72 of the row height, at least a scaled 44.
.ifndef FROM_C_get_row_text_size
	.section .text.get_row_text_size,"ax",@progbits
	.globl get_row_text_size
	.type get_row_text_size,@function
get_row_text_size:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	call get_row_height
	vmulsd xmm0, xmm0, qword ptr [rip + long_243b48]
	vmovsd qword ptr [rbp - 8], xmm0
	vmovsd xmm0, qword ptr [rip + long_242e60]
	call scale_to_screen_pixels
	vucomisd xmm0, qword ptr [rbp - 8]
	jbe .L1cf503
	call get_row_height
	vmulsd xmm0, xmm0, qword ptr [rip + long_243b48]
.L1cf503:
	add rsp, 16
	pop rbp
	ret
	.size get_row_text_size, . - get_row_text_size
.endif

// Returns a scaled margin width that depends on menu style and page.
.ifndef FROM_C_get_side_margin_width
	.section .text.get_side_margin_width,"ax",@progbits
	.globl get_side_margin_width
	.type get_side_margin_width,@function
get_side_margin_width:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	call is_new_menu_style_active
	test eax, eax
	je .L1cf562
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_242090]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 8], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rbp - 8]
	jmp .L1cf575
.L1cf562:
	mov edi, dword ptr [rip + menu_page_number]
	call is_special_menu_row_kind
	vxorpd xmm0, xmm0, xmm0
	test eax, eax
	je .L1cf57b
.L1cf575:
	add rsp, 16
	pop rbp
	ret
.L1cf57b:
	vmovsd xmm0, qword ptr [rip + long_2429c0]
	add rsp, 16
	pop rbp
	jmp scale_to_screen_pixels
	.size get_side_margin_width, . - get_side_margin_width
.endif

// Returns one entry of a layout offset table when the style with id 55 is active.
.ifndef FROM_C_get_style_offset
	.section .text.get_style_offset,"ax",@progbits
	.globl get_style_offset
	.type get_style_offset,@function
get_style_offset:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_selected_theme_id
	vxorps xmm0, xmm0, xmm0
	cmp eax, 55
	jne .L1cf5fb
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	jne .L1cf5fb
	inc ebx
	cmp ebx, 22
	ja .L1cf5fb
	mov eax, ebx
	lea rcx, [rip + row_style_offsets]
	vcvtss2sd xmm0, xmm15, dword ptr [rcx + 4*rax]
.L1cf5fb:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_style_offset, . - get_style_offset
.endif

// Returns the lower of a panel position and the screen limit 2106.
.ifndef FROM_C_get_bottom_free_position
	.section .text.get_bottom_free_position,"ax",@progbits
	.globl get_bottom_free_position
	.type get_bottom_free_position,@function
get_bottom_free_position:
	vmovsd xmm0, qword ptr [rip + long_243c50]
	vmovsd xmm1, qword ptr [rip + menu_footer_height]
	vmovsd xmm2, qword ptr [rip + menu_panel_width]
	vsubsd xmm0, xmm0, qword ptr [rip + menu_bottom_margin]
	vaddsd xmm1, xmm1, qword ptr [rip + data_2cb650]
	vsubsd xmm0, xmm0, xmm1
	vminsd xmm0, xmm2, xmm0
	ret
	.size get_bottom_free_position, . - get_bottom_free_position
.endif

// Unsure: returns a scaled size of 0 to 4 that depends on the theme kind.
.ifndef FROM_C_get_style_corner_radius
	.section .text.get_style_corner_radius,"ax",@progbits
	.globl get_style_corner_radius
	.type get_style_corner_radius,@function
get_style_corner_radius:
	push rbp
	mov rbp, rsp
	call get_active_theme_id
	cmp eax, 51
	je .L1cf6be
	cmp eax, 50
	je .L1cf6b4
	cmp eax, 1
	jne .L1cf6cc
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	jmp .L1cf6c6
.L1cf6b4:
	vmovsd xmm0, qword ptr [rip + long_2439f0]
	jmp .L1cf6c6
.L1cf6be:
	vmovsd xmm0, qword ptr [rip + long_243370]
.L1cf6c6:
	pop rbp
	jmp scale_to_screen_pixels
.L1cf6cc:
	cmp eax, 12
	je .L1cf6d7
	vxorps xmm0, xmm0, xmm0
	jmp .L1cf6df
.L1cf6d7:
	vmovsd xmm0, qword ptr [rip + long_243370]
.L1cf6df:
	pop rbp
	ret
	.size get_style_corner_radius, . - get_style_corner_radius
.endif

// Returns the vertical position of a row index or of the animated highlight.
.ifndef FROM_C_get_row_top_position
	.section .text.get_row_top_position,"ax",@progbits
	.globl get_row_top_position
	.type get_row_top_position,@function
get_row_top_position:
	vmovsd xmm0, qword ptr [rip + menu_first_row_position]
	cmp dword ptr [rip + layout_int_2cb6e8], 0
	je .L1cf9f6
	vcvtsi2sd xmm1, xmm15, dword ptr [rip + visible_rows_per_page]
	jmp .L1cfa11
.L1cf9f6:
	vmovsd xmm1, qword ptr [rip + menu_visible_height]
	vcvtsi2sd xmm2, xmm15, edi
	vcmpltsd xmm3, xmm1, qword ptr [rip + long_243298]
	vblendvpd xmm1, xmm2, xmm1, xmm3
.L1cfa11:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x36,0xbc,0x0f,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xcf,0xb7,0x0f,0x00
.endif
	vaddsd xmm0, xmm0, qword ptr [rip + menu_row_top_offset]
	ret
	.size get_row_top_position, . - get_row_top_position
.endif

// Unsure: maps two coordinates through the stored stage origin and scale.
.ifndef FROM_C_convert_screen_to_stage
	.section .text.convert_screen_to_stage,"ax",@progbits
	.globl convert_screen_to_stage
	.type convert_screen_to_stage,@function
convert_screen_to_stage:
	vmovaps xmm4, xmm2
	vmovaps xmm3, xmm1
	vmovaps xmm1, xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd xmm2, qword ptr [rip + screen_stage_height]
	jmp style_flash_text_box
	.size convert_screen_to_stage, . - convert_screen_to_stage
.endif

// Says whether a page kind lies in the range 57 to 61.
.ifndef FROM_C_is_grid_page_kind
	.section .text.is_grid_page_kind,"ax",@progbits
	.globl is_grid_page_kind
	.type is_grid_page_kind,@function
is_grid_page_kind:
	add edi, -57
	xor eax, eax
	cmp edi, 5
	setb al
	ret
	.size is_grid_page_kind, . - is_grid_page_kind
.endif

// Says whether a page kind is 14, 15, 34 or 56.
.ifndef FROM_C_is_picture_grid_kind
	.section .text.is_picture_grid_kind,"ax",@progbits
	.globl is_picture_grid_kind
	.type is_picture_grid_kind,@function
is_picture_grid_kind:
	cmp edi, 34
	ja .L1f3413
	mov eax, edi
	movabs rcx, 17179918336
	bt rcx, rax
	jae .L1f3413
	push 1
	pop rax
	ret
.L1f3413:
	xor eax, eax
	cmp edi, 56
	sete al
	ret
	.size is_picture_grid_kind, . - is_picture_grid_kind
.endif

// Returns how many rows fit for the current style, at least one.
.ifndef FROM_C_get_drawn_row_count
	.section .text.get_drawn_row_count,"ax",@progbits
	.globl get_drawn_row_count
	.type get_drawn_row_count,@function
get_drawn_row_count:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f712e
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f71eb
.L1f712e:
	mov ebx, dword ptr [rip + visible_rows_per_page]
.L1f7134:
	call get_selected_theme_id
	mov r14d, ebx
	cmp eax, 55
	jne .L1f71b1
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	mov r14d, ebx
	jne .L1f71b1
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f7164
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f71f9
.L1f7164:
	vmovsd xmm0, qword ptr [rip + menu_first_row_position]
.L1f716c:
	vmovsd xmm1, qword ptr [rip + long_243c50]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 24], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f7194
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f724b
.L1f7194:
	vmovsd xmm0, qword ptr [rip + menu_stage_scale]
.L1f719c:
	vmovsd xmm1, qword ptr [rbp - 24]
	vsubsd xmm0, xmm1, xmm0
	vdivsd xmm0, xmm0, qword ptr [rip + data_2cb650]
	vcvttsd2si r14d, xmm0
.L1f71b1:
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f71d1
	cmp r14d, 17
	push 17
	pop rax
	cmovl eax, r14d
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	cmove r14d, eax
.L1f71d1:
	cmp r14d, 2
	push 1
	pop rax
	cmovge eax, r14d
	cmp ebx, r14d
	cmovl eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L1f71eb:
	xor edi, edi
	call get_page_row_count
	mov ebx, eax
	jmp .L1f7134
.L1f71f9:
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f7210
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f7296
.L1f7210:
	vmovsd xmm0, qword ptr [rip + menu_top_position]
.L1f7218:
	vmovsd qword ptr [rbp - 24], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f7234
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f72c8
.L1f7234:
	call get_active_theme_id
	cmp eax, 48
	jne .L1f725d
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	jmp .L1f72d5
.L1f724b:
	vmovsd xmm0, qword ptr [rip + long_2426a0]
	call scale_to_screen_pixels
	jmp .L1f719c
.L1f725d:
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rip + menu_header_height]
	cmp eax, 51
	jne .L1f72d5
	vmovsd qword ptr [rbp - 32], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 32]
	vsubsd xmm1, xmm1, xmm0
	vmovsd qword ptr [rbp - 32], xmm1
	vmovsd xmm0, qword ptr [rbp - 32]
	jmp .L1f72d5
.L1f7296:
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rbp - 24], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f72b6
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f72df
.L1f72b6:
	vmovsd xmm0, qword ptr [rip + menu_row_height]
.L1f72be:
	vaddsd xmm0, xmm0, qword ptr [rbp - 24]
	jmp .L1f7218
.L1f72c8:
	vmovsd xmm0, qword ptr [rip + long_2436b8]
	call scale_to_screen_pixels
.L1f72d5:
	vaddsd xmm0, xmm0, qword ptr [rbp - 24]
	jmp .L1f716c
.L1f72df:
	vmovsd xmm0, qword ptr [rip + long_242ac0]
	call scale_to_screen_pixels
	jmp .L1f72be
	.size get_drawn_row_count, . - get_drawn_row_count
.endif

// Returns menu width over a reference width, at most 1.
.ifndef FROM_C_get_width_scale
	.section .text.get_width_scale,"ax",@progbits
	.globl get_width_scale
	.type get_width_scale,@function
get_width_scale:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovsd xmm0, qword ptr [rip + menu_row_height]
	vmovsd qword ptr [rbp - 8], xmm0
	vmovsd xmm0, qword ptr [rip + long_244138]
	call scale_to_screen_pixels
	vmovsd xmm2, qword ptr [rbp - 8]
	vdivsd xmm1, xmm2, xmm0
	vcmpltsd xmm0, xmm2, xmm0
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0x3d,0xbd,0x04,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0x26,0xbd,0x04,0x00
.endif
	vblendvpd xmm0, xmm2, xmm1, xmm0
	add rsp, 16
	pop rbp
	ret
	.size get_width_scale, . - get_width_scale
.endif

// Says whether a page kind uses the extra drawing layer.
.ifndef FROM_C_does_page_kind_need_layer
	.section .text.does_page_kind_need_layer,"ax",@progbits
	.globl does_page_kind_need_layer
	.type does_page_kind_need_layer,@function
does_page_kind_need_layer:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call is_grid_page_kind
	test eax, eax
	jne .L1f7a33
	cmp ebx, 56
	ja .L1f7a3d
	mov eax, ebx
	movabs rcx, 74309393852145664
	bt rcx, rax
	jae .L1f7a3d
.L1f7a33:
	push 1
	pop rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L1f7a3d:
	mov edi, ebx
	call is_theme_33_or_34
	mov ecx, ebx
	and ecx, -2
	cmp ecx, 16
	je .L1f7a33
	test eax, eax
	jne .L1f7a33
	mov edi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size does_page_kind_need_layer, . - does_page_kind_need_layer
.endif

// Says whether a page kind is 48 or 50.
.ifndef FROM_C_is_card_page_kind
	.section .text.is_card_page_kind,"ax",@progbits
	.globl is_card_page_kind
	.type is_card_page_kind,@function
is_card_page_kind:
	and edi, -3
	xor eax, eax
	cmp edi, 48
	sete al
	ret
	.size is_card_page_kind, . - is_card_page_kind
.endif

// Returns the right limit of the list, narrowed for page kind 19.
.ifndef FROM_C_get_list_right_edge
	.section .text.get_list_right_edge,"ax",@progbits
	.globl get_list_right_edge
	.type get_list_right_edge,@function
get_list_right_edge:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	call get_active_theme_id
	vmovsd xmm1, qword ptr [rip + list_right_margin]
	cmp eax, 19
	jne .L1f8d9e
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vucomisd xmm0, xmm1
	jbe .L1f8d9e
	vmovsd qword ptr [rbp - 8], xmm1
	call is_new_menu_style_active
	test eax, eax
	je .L1f8d90
	vmovsd xmm1, qword ptr [rbp - 8]
	jmp .L1f8d9e
.L1f8d90:
	call get_side_margin_width
	vmovsd xmm1, qword ptr [rbp - 8]
	vsubsd xmm1, xmm1, xmm0
.L1f8d9e:
	vmovapd xmm0, xmm1
	add rsp, 16
	pop rbp
	ret
	.size get_list_right_edge, . - get_list_right_edge
.endif

// Returns the highlight position relative to the list top.
.ifndef FROM_C_get_highlight_offset_in_list
	.section .text.get_highlight_offset_in_list,"ax",@progbits
	.globl get_highlight_offset_in_list
	.type get_highlight_offset_in_list,@function
get_highlight_offset_in_list:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	call get_row_top_position
	vsubsd xmm0, xmm0, qword ptr [rip + menu_row_top_offset]
	vsubsd xmm0, xmm0, qword ptr [rip + menu_first_row_position]
	vmovsd qword ptr [rbp - 8], xmm0
	vmovsd xmm0, qword ptr [rip + long_244730]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 8]
	vsubsd xmm0, xmm1, xmm0
	add rsp, 16
	pop rbp
	ret
	.size get_highlight_offset_in_list, . - get_highlight_offset_in_list
.endif

// Returns a corner radius limited by the box size and scaled 16.
.ifndef FROM_C_get_corner_radius
	.section .text.get_corner_radius,"ax",@progbits
	.globl get_corner_radius
	.type get_corner_radius,@function
get_corner_radius:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovsd qword ptr [rbp - 8], xmm0
	vmovsd xmm0, qword ptr [rip + long_2430f0]
	vmovsd qword ptr [rbp - 16], xmm1
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rip + long_244018]
	vmulsd xmm2, xmm1, qword ptr [rbp - 8]
	vmulsd xmm1, xmm1, qword ptr [rbp - 16]
	vminsd xmm0, xmm2, xmm0
	vminsd xmm0, xmm1, xmm0
	add rsp, 16
	pop rbp
	ret
	.size get_corner_radius, . - get_corner_radius
.endif

// Unsure: returns 9.7 percent of a length for page kind 51.
.ifndef FROM_C_get_header_extra_height
	.section .text.get_header_extra_height,"ax",@progbits
	.globl get_header_extra_height
	.type get_header_extra_height,@function
get_header_extra_height:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovsd qword ptr [rbp - 8], xmm0
	call get_active_theme_id
	cmp eax, 51
	je .L1fa36c
	vxorpd xmm0, xmm0, xmm0
	jmp .L1fa379
.L1fa36c:
	vmovsd xmm0, qword ptr [rbp - 8]
	vmulsd xmm0, xmm0, qword ptr [rip + layout_long_2446c0]
.L1fa379:
	add rsp, 16
	pop rbp
	ret
	.size get_header_extra_height, . - get_header_extra_height
.endif

// Converts a shaped text's width to a given size.
.ifndef FROM_C_scale_text_width
	.section .text.scale_text_width,"ax",@progbits
	.globl scale_text_width
	.type scale_text_width,@function
scale_text_width:
	vcvtsi2sd xmm1, xmm15, dword ptr [rdi + 960]
	vmulsd xmm0, xmm0, xmm1
	vmulsd xmm0, xmm0, qword ptr [rip + long_243050]
	ret
	.size scale_text_width, . - scale_text_width
.endif

// Computes the horizontal limits for a side panel.
.ifndef FROM_C_get_panel_side_bounds
	.section .text.get_panel_side_bounds,"ax",@progbits
	.globl get_panel_side_bounds
	.type get_panel_side_bounds,@function
get_panel_side_bounds:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rdx
	mov r14, rsi
	mov r15d, edi
	call get_active_theme_id
	cmp eax, 19
	jne .L1ffdbc
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 32], xmm0
	call get_side_margin_width
	vmovsd xmm1, qword ptr [rbp - 32]
	vsubsd xmm0, xmm1, xmm0
	jmp .L1ffe30
.L1ffdbc:
	call is_new_menu_style_active
	vmovsd xmm1, qword ptr [rip + screen_stage_width]
	test eax, eax
	je .L1ffe2c
	vmovsd qword ptr [rbp - 32], xmm1
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_242090]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 32]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 40], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd xmm2, qword ptr [rbp - 40]
	vmovsd xmm1, qword ptr [rbp - 32]
	vsubsd xmm0, xmm2, xmm0
	jmp .L1ffe30
.L1ffe2c:
	vmovapd xmm0, xmm1
.L1ffe30:
	vmovsd qword ptr [r14], xmm0
	vaddsd xmm0, xmm1, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rbx], xmm0
	call get_active_theme_id
	cmp eax, 13
	jne .L1ffe7b
	vmovsd xmm0, qword ptr [rip + long_243f28]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [r14]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [r14], xmm0
	vmovsd xmm0, qword ptr [rip + long_243f28]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rbx]
	vmovsd qword ptr [rbx], xmm0
.L1ffe7b:
	test r15d, r15d
	je .L1ffeaa
	vmovsd xmm0, qword ptr [rip + list_right_margin]
	vmovsd xmm1, qword ptr [r14]
	vucomisd xmm1, xmm0
	jbe .L1ffe98
	vmovsd qword ptr [r14], xmm0
.L1ffe98:
	vaddsd xmm0, xmm0, qword ptr [rip + panel_side_width]
	vucomisd xmm0, qword ptr [rbx]
	jbe .L1ffeaa
	vmovsd qword ptr [rbx], xmm0
.L1ffeaa:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_panel_side_bounds, . - get_panel_side_bounds
.endif

// Positions an object using the stored list top.
.ifndef FROM_C_place_at_list_top
	.section .text.place_at_list_top,"ax",@progbits
	.globl place_at_list_top
	.type place_at_list_top,@function
place_at_list_top:
	vmovaps xmm3, xmm2
	vmovaps xmm2, xmm1
	vmovsd xmm1, qword ptr [rip + data_2cb630]
	.byte 0xe9,0x22,0x00,0x00,0x00
	.size place_at_list_top, . - place_at_list_top
.endif

// Returns a scaled 4 for page kind 52.
.ifndef FROM_C_get_header_extra_gap
	.section .text.get_header_extra_gap,"ax",@progbits
	.globl get_header_extra_gap
	.type get_header_extra_gap,@function
get_header_extra_gap:
	push rbp
	mov rbp, rsp
	call get_active_theme_id
	cmp eax, 52
	jne .L20cfd8
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	pop rbp
	jmp scale_to_screen_pixels
.L20cfd8:
	vxorps xmm0, xmm0, xmm0
	pop rbp
	ret
	.size get_header_extra_gap, . - get_header_extra_gap
.endif

// Returns the width left after a fixed margin that depends on a number.
.ifndef FROM_C_get_title_max_width
	.section .text.get_title_max_width,"ax",@progbits
	.globl get_title_max_width
	.type get_title_max_width,@function
get_title_max_width:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	cmp edi, 100
	mov eax, 260
	mov ecx, 144
	cmovge ecx, eax
	vmovsd qword ptr [rbp - 8], xmm0
	vcvtsi2sd xmm0, xmm15, ecx
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 8]
	vsubsd xmm0, xmm1, xmm0
	add rsp, 16
	pop rbp
	ret
	.size get_title_max_width, . - get_title_max_width
.endif

// Unsure: clamps and rescales a header span to the menu width.
.ifndef FROM_C_center_header_span
	.section .text.center_header_span,"ax",@progbits
	.globl center_header_span
	.type center_header_span,@function
center_header_span:
	vmovsd xmm1, qword ptr [rsi]
	vmovsd xmm0, qword ptr [rip + menu_first_row_position]
	vminsd xmm1, xmm1, qword ptr [rdi]
	vsubsd xmm0, xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rsi], xmm1
	vmovsd xmm1, qword ptr [rdi]
	vdivsd xmm1, xmm1, xmm0
	vmulsd xmm1, xmm1, qword ptr [rdx]
	vmovsd qword ptr [rdx], xmm1
	vmovsd qword ptr [rdi], xmm0
	ret
	.size center_header_span, . - center_header_span
.endif

// Reduces a text scale when the text is wider than allowed.
.ifndef FROM_C_fit_text_scale
	.section .text.fit_text_scale,"ax",@progbits
	.globl fit_text_scale
	.type fit_text_scale,@function
fit_text_scale:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovsd qword ptr [rbp - 8], xmm0
	vmovapd xmm0, xmm1
	vmovapd xmmword ptr [rbp - 32], xmm1
	call scale_text_width
	vmulsd xmm0, xmm0, qword ptr [rip + long_244720]
	vmovsd xmm3, qword ptr [rbp - 8]
	vmovapd xmm2, xmmword ptr [rbp - 32]
	vdivsd xmm1, xmm3, xmm0
	vsqrtsd xmm1, xmm1, xmm1
	vcmpltsd xmm0, xmm3, xmm0
	vmulsd xmm1, xmm2, xmm1
	vblendvpd xmm0, xmm2, xmm1, xmm0
	add rsp, 32
	pop rbp
	ret
	.size fit_text_scale, . - fit_text_scale
.endif

// Says whether a page kind is 45, 49 or 60.
.ifndef FROM_C_is_list_without_dividers
	.section .text.is_list_without_dividers,"ax",@progbits
	.globl is_list_without_dividers
	.type is_list_without_dividers,@function
is_list_without_dividers:
	cmp edi, 60
	ja .L20f834
	mov eax, edi
	movabs rcx, 1152923841069056000
	bt rcx, rax
	jae .L20f834
	push 1
	pop rax
	ret
.L20f834:
	xor eax, eax
	cmp edi, 45
	sete al
	ret
	.size is_list_without_dividers, . - is_list_without_dividers
.endif

// Returns the text size used for the current page kind.
.ifndef FROM_C_get_text_line_height
	.section .text.get_text_line_height,"ax",@progbits
	.globl get_text_line_height
	.type get_text_line_height,@function
get_text_line_height:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_active_theme_id
	cmp eax, 18
	je .L21e177
	cmp eax, 54
	je .L21e153
	cmp eax, 53
	je .L21e165
	cmp eax, 51
	jne .L21e18a
	vmovsd xmm0, qword ptr [rip + menu_pixel_scale]
	vmulsd xmm0, xmm0, qword ptr [rip + long_243340]
	jmp .L21e1ab
.L21e153:
	vmovsd xmm0, qword ptr [rip + menu_pixel_scale]
	vmulsd xmm0, xmm0, qword ptr [rip + long_243888]
	jmp .L21e1ab
.L21e165:
	vmovsd xmm0, qword ptr [rip + menu_pixel_scale]
	vmulsd xmm0, xmm0, qword ptr [rip + long_242a50]
	jmp .L21e1ab
.L21e177:
	vmovsd xmm0, qword ptr [rip + long_243cc0]
	add rsp, 8
	pop rbx
	pop rbp
	jmp scale_to_screen_pixels
.L21e18a:
	vmovsd xmm0, qword ptr [rip + menu_border_thickness]
	call scale_to_screen_pixels
	xor eax, eax
	cmp ebx, 3
	lea rcx, [rip + data_241fd0]
	sete al
	vmulsd xmm0, xmm0, qword ptr [rcx + 8*rax]
.L21e1ab:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_text_line_height, . - get_text_line_height
.endif

// Returns where a row's value text should end.
.ifndef FROM_C_get_value_right_edge
	.section .text.get_value_right_edge,"ax",@progbits
	.globl get_value_right_edge
	.type get_value_right_edge,@function
get_value_right_edge:
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmovsd xmm1, qword ptr [rip + menu_pixel_scale]
	test edi, edi
	je .L21ea8a
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x30,0x50,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x19,0x50,0x02,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xb7,0x51,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xa0,0x51,0x02,0x00
.endif
	ret
.L21ea8a:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xf5,0x3e,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xde,0x3e,0x02,0x00
.endif
	ret
	.size get_value_right_edge, . - get_value_right_edge
.endif

// Returns extra space to leave right of a row for icons or previews.
.ifndef FROM_C_get_row_value_right_padding
	.section .text.get_row_value_right_padding,"ax",@progbits
	.globl get_row_value_right_padding
	.type get_row_value_right_padding,@function
get_row_value_right_padding:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov eax, dword ptr [rdi + 36]
	mov rbx, rdi
	test eax, eax
	je .L2202a1
	movabs rcx, 627065227416
	cmp dword ptr [rcx], 0
	setne r14b
	cmp eax, 14630035
	jne .L2202a4
	mov edi, dword ptr [rip + menu_page_number]
	mov rsi, rbx
	call is_row_with_color_preview
	vxorpd xmm0, xmm0, xmm0
	test eax, eax
	je .L2202a4
	jmp .L220322
.L2202a1:
	xor r14d, r14d
.L2202a4:
	call get_active_theme_id
	cmp eax, 52
	jne .L2202d1
	test r14b, r14b
	jne .L2202bc
	cmp byte ptr [rbx], 1
	vxorpd xmm0, xmm0, xmm0
	jne .L220322
.L2202bc:
	vmovsd xmm0, qword ptr [rip + long_244758]
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp scale_to_screen_pixels
.L2202d1:
	vxorpd xmm0, xmm0, xmm0
	test r14b, r14b
	je .L220322
	vmovsd xmm0, qword ptr [rip + long_242e60]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 24], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L220310
	xor eax, eax
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	lea rcx, [rip + layout_data_241250]
	sete al
	vmovsd xmm0, qword ptr [rcx + 8*rax]
	jmp .L220318
.L220310:
	vmovsd xmm0, qword ptr [rip + long_2438d8]
.L220318:
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rbp - 24]
.L220322:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_row_value_right_padding, . - get_row_value_right_padding
.endif

// Returns a row control's width according to its option kind.
.ifndef FROM_C_get_control_width
	.section .text.get_control_width,"ax",@progbits
	.globl get_control_width
	.type get_control_width,@function
get_control_width:
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	mov al, byte ptr [rdi]
	lea ecx, [rax - 3]
	cmp cl, 2
	jae .L220347
	vmovsd xmm1, qword ptr [rip + layout_long_2444f8]
	jmp .L220368
.L220347:
	cmp al, 2
	jne .L220355
	vmovsd xmm1, qword ptr [rip + layout_long_243350]
	jmp .L220368
.L220355:
	xor ecx, ecx
	cmp al, 1
	lea rax, [rip + layout_data_241c10]
	sete cl
	vmovsd xmm1, qword ptr [rax + 8*rcx]
.L220368:
	vdivsd xmm0, xmm0, qword ptr [rip + long_243cb8]
	vmulsd xmm0, xmm0, xmm1
	ret
	.size get_control_width, . - get_control_width
.endif

// Returns the width available for a value after the label.
.ifndef FROM_C_get_value_max_width
	.section .text.get_value_max_width,"ax",@progbits
	.globl get_value_max_width
	.type get_value_max_width,@function
get_value_max_width:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovsd qword ptr [rbp - 16], xmm0
	call get_text_column_right
	vcvtsi2sd xmm0, xmm15, eax
	vmovsd qword ptr [rbp - 8], xmm0
	vmovsd xmm0, qword ptr [rip + long_2429b8]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 8]
	vmovsd xmm2, qword ptr [rip + data_2cb650]
	vsubsd xmm0, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0x99,0x15,0x61,0x2a,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0x99,0x15,0x4a,0x2a,0x02,0x00
.endif
	vmovsd xmm0, qword ptr [rip + long_244730]
	vmovsd qword ptr [rbp - 8], xmm2
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 8]
	vsubsd xmm0, xmm1, xmm0
	vsubsd xmm0, xmm0, qword ptr [rbp - 16]
	vaddsd xmm0, xmm0, qword ptr [rip + long_242880]
	add rsp, 16
	pop rbp
	ret
	.size get_value_max_width, . - get_value_max_width
.endif

// Returns the right edge used for row text at an indent.
.ifndef FROM_C_get_text_column_right
	.section .text.get_text_column_right,"ax",@progbits
	.globl get_text_column_right
	.type get_text_column_right,@function
get_text_column_right:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovsd xmm1, qword ptr [rip + data_2cb6c0]
	vcvtsi2sd xmm0, xmm15, edi
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xad,0x0d,0xff,0xaf,0x0a,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xad,0x0d,0x98,0xab,0x0a,0x00
.endif
	vmovsd xmm0, qword ptr [rip + data_2cb650]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x76,0x27,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x5f,0x27,0x02,0x00
.endif
	vmovsd qword ptr [rbp - 8], xmm0
	vmovsd xmm0, qword ptr [rip + long_244730]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 8]
	vsubsd xmm0, xmm1, xmm0
	vcvttsd2si eax, xmm0
	add rsp, 16
	pop rbp
	ret
	.size get_text_column_right, . - get_text_column_right
.endif
