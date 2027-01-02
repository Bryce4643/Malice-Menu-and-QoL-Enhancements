// The exact code of menu/menu_widgets.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Builds the text naming a two-button combination.
.ifndef FROM_C_build_button_hint_text
	.section .text.build_button_hint_text,"ax",@progbits
	.globl build_button_hint_text
	.type build_button_hint_text,@function
build_button_hint_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, dword ptr [rip + menu_open_first_button]
	mov r12d, dword ptr [rip + menu_open_second_button]
	mov rbx, rsi
	mov r15, rdi
	cmp r14d, 7
	setae al
	cmp r12d, 5
	setae cl
	xor esi, esi
	or cl, al
	cmovne r14d, esi
	cmovne r12d, esi
	test edx, edx
	je .L1501d6
	lea rdx, [rip + data_25d587]
	mov rdi, r15
	mov rsi, rbx
	call copy_utf8_string
	lea rdi, [rip + menu_widgets_data_278fe8]
	mov esi, r12d
	mov r15, rax
	call skip_to_nth_string
	mov rdi, r15
	mov rsi, rbx
	mov rdx, rax
	call copy_utf8_string
	lea rdx, [rip + aInputScript]
	mov rdi, rax
	mov rsi, rbx
	call copy_utf8_string
	lea rdi, [rip + aPadRight]
	mov esi, r14d
	mov r15, rax
	call skip_to_nth_string
	mov rdi, r15
	mov rsi, rbx
	mov rdx, rax
	call copy_utf8_string
	lea rdx, [rip + data_246b87]
	mov rdi, rax
	mov rsi, rbx
	jmp .L150228
.L1501d6:
	mov eax, r12d
	lea rcx, [rip + pointer_224640]
	mov rdi, qword ptr [rcx + 8*rax]
	call translate_text
	mov rdi, r15
	mov rsi, rbx
	mov rdx, rax
	call copy_utf8_string
	lea rdx, [rip + menu_widgets_data_2656bd]
	mov rdi, rax
	mov rsi, rbx
	call copy_utf8_string
	mov r15, rax
	mov eax, r14d
	lea rcx, [rip + pointer_224670]
	mov rdi, qword ptr [rcx + 8*rax]
	call translate_text
	mov rdi, r15
	mov rsi, rbx
	mov rdx, rax
.L150228:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp copy_utf8_string
	.size build_button_hint_text, . - build_button_hint_text
.endif

// Returns the current half of the double buffered text view.
.ifndef FROM_C_get_active_text_view
	.section .text.get_active_text_view,"ax",@progbits
	.globl get_active_text_view
	.type get_active_text_view,@function
get_active_text_view:
	mov rax, qword ptr [rip + thirdparty_mods_data]
	mov ecx, dword ptr [rax + 55184]
	imul rcx, rcx, 22664
	lea rax, [rax + rcx + 9856]
	ret
	.size get_active_text_view, . - get_active_text_view
.endif

// Returns a choice's label or hex color text.
.ifndef FROM_C_get_choice_label
	.section .text.get_choice_label,"ax",@progbits
	.globl get_choice_label
	.type get_choice_label,@function
get_choice_label:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea rdx, [rbp - 20]
	mov ebx, esi
	mov r14, rdi
	call get_choice_color
	cmp eax, 2
	jne .L1bbd85
	mov edi, dword ptr [rbp - 20]
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp format_hex_color_1b9a5a
.L1bbd85:
	mov rax, qword ptr [r14 + 40]
	movsxd rcx, ebx
	mov rdi, qword ptr [rax + 8*rcx]
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp translate_text
	.size get_choice_label, . - get_choice_label
.endif

// Returns the color of a choice in a color list.
.ifndef FROM_C_get_choice_color
	.section .text.get_choice_color,"ax",@progbits
	.globl get_choice_color
	.type get_choice_color,@function
get_choice_color:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xor r14d, r14d
	cmp byte ptr [rdi], 4
	jne .L1bbfbb
	mov rbx, rdx
	mov r15d, esi
	mov r12, rdi
	push -1
	pop rdi
	mov rsi, r12
	call get_color_list_kind
	lea ecx, [rax - 40]
	cmp ecx, 4
	ja .L1bbea7
	cmp eax, 44
	lea rdx, [rip + data_2bf210]
	lea rcx, [rip + data_2bf240]
	lea esi, [r15 - 15]
	cmove rcx, rdx
	cmp esi, -14
	jb .L1bbfbb
	cmp r15d, 1
	jne .L1bbed3
	mov eax, eax
	lea rcx, [rip + theme_color_slots]
	shl rax, 4
	add rcx, rax
	mov edx, dword ptr [rcx - 636]
	mov eax, dword ptr [rcx - 632]
	shl edx, 16
	shl eax, 8
	or eax, edx
	or eax, dword ptr [rcx - 628]
	jmp .L1bbecc
.L1bbea7:
	lea ecx, [rax - 12]
	cmp ecx, -11
	jb .L1bbfbb
	cmp r15d, dword ptr [r12 + 28]
	jne .L1bbef8
	mov ecx, eax
	lea rdx, [rip + theme_palette_colors]
	mov eax, 16777215
	and eax, dword ptr [rdx + 4*rcx - 4]
.L1bbecc:
	push 2
	jmp .L1bbfb7
.L1bbed3:
	mov eax, r15d
	lea rax, [rax + 2*rax]
	movzx edx, byte ptr [rcx + rax - 6]
	movzx esi, byte ptr [rcx + rax - 5]
	movzx eax, byte ptr [rcx + rax - 4]
	shl edx, 16
	shl esi, 8
	or esi, edx
	or eax, esi
	jmp .L1bbfb5
.L1bbef8:
	lea ecx, [rax - 1]
	cmp ecx, 3
	ja .L1bbf84
	lea rax, [rip + jpt_1BBF12]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	lea eax, [r15 - 1]
	cmp eax, 9
	jae .L1bbfbb
	movsxd rax, r15d
	lea rcx, [rip + data_272720]
	jmp .L1bbf44
	lea eax, [r15 - 1]
	cmp eax, 11
	jae .L1bbfbb
	movsxd rax, r15d
	lea rcx, [rip + data_272eb0]
.L1bbf44:
	lea rax, [rax + 2*rax]
.L1bbf48:
	lea rax, [rcx + rax - 3]
	test rax, rax
	jne .L1bbfa0
	jmp .L1bbfbb
	cmp r15d, 7
	ja .L1bbfbb
	mov eax, r15d
	lea rcx, [rip + data_242870]
	movzx eax, byte ptr [rax + rcx]
	jmp .L1bbf92
	cmp r15d, 6
	ja .L1bbfbb
	mov eax, r15d
	lea rcx, [rip + data_2bf270]
	shl rax, 4
	mov eax, dword ptr [rax + rcx + 8]
	jmp .L1bbfb5
.L1bbf84:
	cmp eax, 7
	ja .L1bbfc7
	cmp r15d, 9
	jae .L1bbfbb
	mov eax, r15d
.L1bbf92:
	lea rcx, [rax + 2*rax]
	lea rax, [rip + data_2798b0]
	add rax, rcx
.L1bbfa0:
	movzx ecx, byte ptr [rax]
	movzx edx, byte ptr [rax + 1]
	movzx eax, byte ptr [rax + 2]
	shl ecx, 16
	shl edx, 8
	or edx, ecx
	or eax, edx
.L1bbfb5:
	push 1
.L1bbfb7:
	pop r14
	mov dword ptr [rbx], eax
.L1bbfbb:
	mov eax, r14d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L1bbfc7:
	lea edx, [r15 - 1]
	movsxd rcx, r15d
	cmp eax, 10
	jne .L1bbfe8
	cmp edx, 4
	jae .L1bbfbb
	lea rax, [rcx + 2*rcx]
	lea rcx, [rip + data_27da0b]
	jmp .L1bbf48
.L1bbfe8:
	cmp edx, 4
	ja .L1bbfbb
	lea rax, [rcx + 2*rcx]
	lea rcx, [rip + data_27d658]
	jmp .L1bbf48
	.size get_choice_color, . - get_choice_color
.endif

// Identifies which color list a row edits.
.ifndef FROM_C_get_color_list_kind
	.section .text.get_color_list_kind,"ax",@progbits
	.globl get_color_list_kind
	.type get_color_list_kind,@function
get_color_list_kind:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, qword ptr [rsi + 16]
	cmp edi, 55
	je .L1bc021
	cmp edi, 54
	jne .L1bc061
	cmp byte ptr [rsi], 1
	jne .L1bc061
	mov ebx, dword ptr [rsi + 4]
	add ebx, 64
	jmp .L1bc104
.L1bc021:
	lea rcx, [rip + theme_color_edit_value]
	cmp rax, rcx
	je .L1bc0b2
	lea rcx, [rip + color_edit_alpha]
	cmp rax, rcx
	je .L1bc0b2
	lea rcx, [rip + color_edit_blue]
	cmp rax, rcx
	je .L1bc0b2
	lea rcx, [rip + color_edit_red]
	cmp rax, rcx
	je .L1bc0b2
	lea rcx, [rip + color_edit_green]
	cmp rax, rcx
	je .L1bc0b2
.L1bc061:
	test rax, rax
	je .L1bc0a9
	lea rcx, [rip + vehicle_paint_color_setting]
	cmp rax, rcx
	je .L1bc0db
	push -5
	pop rbx
	lea rcx, [rip + theme_color_slots]
.L1bc07c:
	test rbx, rbx
	je .L1bc0e0
	cmp rcx, rax
	je .L1bc0ad
	lea rdx, [rcx + 4]
	lea rsi, [rcx + 12]
	cmp rax, rdx
	setb dl
	cmp rax, rsi
	seta sil
	or sil, dl
	je .L1bc0ad
	inc rbx
	add rcx, 16
	jmp .L1bc07c
.L1bc0a9:
	xor ebx, ebx
	jmp .L1bc104
.L1bc0ad:
	add ebx, 45
	jmp .L1bc104
.L1bc0b2:
	mov ebx, dword ptr [rip + color_picker_target]
	add ebx, 64
	call get_theme_traits
	xor ecx, ecx
	test byte ptr [rax + 1], 1
	je .L1bc0d7
	xor ecx, ecx
	cmp dword ptr [rip + theme_color_edit_value], 0
	setne cl
	shl ecx, 6
.L1bc0d7:
	add ebx, ecx
	jmp .L1bc104
.L1bc0db:
	push 60
	pop rbx
	jmp .L1bc104
.L1bc0e0:
	push 1
	pop rcx
	xor ebx, ebx
	lea rdx, [rip + menu_widgets_pointer_23ee60]
	xor esi, esi
.L1bc0ee:
	cmp rsi, 88
	je .L1bc104
	cmp rax, qword ptr [rsi + rdx]
	je .L1bc102
	inc ecx
	add rsi, 8
	jmp .L1bc0ee
.L1bc102:
	mov ebx, ecx
.L1bc104:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_color_list_kind, . - get_color_list_kind
.endif

// Switches the text view buffer and empties it.
.ifndef FROM_C_reset_text_view
	.section .text.reset_text_view,"ax",@progbits
	.globl reset_text_view
	.type reset_text_view,@function
reset_text_view:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rsi, qword ptr [rip + thirdparty_mods_data]
	mov ebx, edi
	mov ecx, 136
	lea rdi, [rsi + 55188]
	add rsi, 55324
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	call get_active_text_view
	and dword ptr [rax + 9856], 0
	mov dword ptr [rip + text_view_page], ebx
	inc dword ptr [rip + game_native_call_count]
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size reset_text_view, . - reset_text_view
.endif

// Appends a line start to the text view.
.ifndef FROM_C_push_text_line_offset
	.section .text.push_text_line_offset,"ax",@progbits
	.globl push_text_line_offset
	.type push_text_line_offset,@function
push_text_line_offset:
	mov eax, dword ptr [rdi + 9856]
	cmp rax, 399
	ja .L1be2c9
	lea ecx, [rax + 1]
	mov dword ptr [rdi + 9856], ecx
	mov word ptr [rdi + 2*rax + 9864], si
.L1be2c9:
	ret
	.size push_text_line_offset, . - push_text_line_offset
.endif

// Word wraps text into the lines of the text view.
.ifndef FROM_C_wrap_text_into_view
	.section .text.wrap_text_into_view,"ax",@progbits
	.globl wrap_text_into_view
	.type wrap_text_into_view,@function
wrap_text_into_view:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov ecx, dword ptr [rip + text_view_line_width]
	mov al, byte ptr [rdx]
	mov rbx, rdx
	mov r15, rdi
	mov edx, 4294956632
	mov r14, rsi
	mov qword ptr [rbp - 64], rsi
	sub edx, r15d
	mov dword ptr [rbp - 44], edx
	mov qword ptr [rbp - 56], rcx
	add ecx, -4
	mov dword ptr [rbp - 48], ecx
.L1be308:
	test al, al
	je .L1be3ff
	mov r12d, dword ptr [r15 + 9860]
	lea eax, [r12 + 192]
	cmp eax, 12000
	ja .L1be3ff
	cmp dword ptr [r15 + 9856], 399
	ja .L1be3ff
	cmp byte ptr [r14], 0
	mov eax, dword ptr [rbp - 48]
	mov rdi, rbx
	mov r14d, eax
	cmove r14d, dword ptr [rbp - 56]
	lea esi, [r14 + 4]
	call find_line_break
	movsxd r13, eax
	cmp byte ptr [rbx + r13], 0
	je .L1be36e
	mov rdi, rbx
	mov esi, r14d
	call find_line_break
	movsxd r13, eax
.L1be36e:
	lea rdi, [rbp - 256]
	mov rsi, rbx
	mov rdx, r13
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xb6,0x1c,0xe4,0xff
.else
	.byte 0x67,0xe8,0x69,0x18,0xe4,0xff
.endif
	add r12d, 32768
	mov rdi, r15
	mov byte ptr [rbp + r13 - 256], 0
	mov esi, r12d
	call push_text_line_offset
	mov r14, qword ptr [rbp - 64]
	mov edi, dword ptr [r15 + 9860]
	lea rax, [r15 + 10664]
	add rdi, rax
	mov rsi, r14
	call append_string
	mov rdi, rax
	mov esi, 184
	lea rdx, [rbp - 256]
	mov r12, rax
	call copy_text_escaping_markup
	mov eax, r12d
	add eax, dword ptr [rbp - 44]
.L1be3d6:
	inc eax
	cmp byte ptr [r12], 0
	lea r12, [r12 + 1]
	jne .L1be3d6
	lea rbx, [rbx + r13 - 1]
	mov dword ptr [r15 + 9860], eax
.L1be3f0:
	mov al, byte ptr [rbx + 1]
	inc rbx
	cmp al, 32
	je .L1be3f0
	jmp .L1be308
.L1be3ff:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size wrap_text_into_view, . - wrap_text_into_view
.endif

// Returns how many bytes of text fit on a line, breaking at spaces.
.ifndef FROM_C_find_line_break
	.section .text.find_line_break,"ax",@progbits
	.globl find_line_break
	.type find_line_break,@function
find_line_break:
	push rbx
	xor eax, eax
	movabs rdx, 1
	xor ecx, ecx
.L1be420:
	mov r8d, eax
	mov r9b, byte ptr [rdi + r8]
	test r9b, r9b
	je .L1be474
	lea r11, [rdi + r8]
	mov rbx, rdx
.L1be433:
	cmp byte ptr [r11 + rbx], -65
	lea r10, [rbx + 1]
	jg .L1be447
	cmp rbx, 4
	mov rbx, r10
	jb .L1be433
.L1be447:
	cmp r9b, -32
	mov r11d, 0
	adc r11d, -2
	add esi, r11d
	js .L1be468
	cmp r9b, 32
	cmove ecx, eax
	lea eax, [r8 + r10 - 1]
	jmp .L1be420
.L1be468:
	test ecx, ecx
	cmove ecx, eax
	cmp r9b, 32
	cmovne eax, ecx
.L1be474:
	pop rbx
	ret
	.size find_line_break, . - find_line_break
.endif

// Unsure: passes minus one to a helper that resets a current choice.
.ifndef FROM_C_clear_picker_preview
	.section .text.clear_picker_preview,"ax",@progbits
	.globl clear_picker_preview
	.type clear_picker_preview,@function
clear_picker_preview:
	push -1
	pop rdi
	jmp refresh_object_pool_cache
	.size clear_picker_preview, . - clear_picker_preview
.endif

// Sets up the colour picker for a target and applies the picked colour to it.
.ifndef FROM_C_open_colour_picker
	.section .text.open_colour_picker,"ax",@progbits
	.globl open_colour_picker
	.type open_colour_picker,@function
open_colour_picker:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	test edi, edi
	je .L1cd29b
	mov ebx, dword ptr [rip + data_2f356c]
	movsxd rdi, dword ptr [rip + colour_picker_state]
	cmp rdi, 64
	jl .L1cd1de
	lea rsi, [rbp - 36]
	call get_picker_color_entry
	mov r14, rax
	call get_theme_settings_block
	cmp dword ptr [rip + int_2f350c], 0
	je .L1cd1bf
	mov r15, rax
	movsxd rax, dword ptr [rbp - 36]
	mov esi, dword ptr [rip + theme_accent_setting]
	mov edi, ebx
	add r15, 44
	lea r12, [r15 + 4*rax]
	call scale_hue_value
	mov rdi, r12
	mov esi, eax
	call set_color_keep_alpha
	cmp dword ptr [rip + int_2f350c], 0
	je .L1cd1bf
	mov edi, dword ptr [rip + data_2f355c]
	test edi, edi
	js .L1cd1bf
	call byte_to_percent
	movzx ecx, byte ptr [r14]
	mov byte ptr [r15 + 4*rcx + 3], al
.L1cd1bf:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 55
	jne .L1cd1cf
	call load_color_edit_channels
.L1cd1cf:
	movzx edi, byte ptr [r14 + 2]
	call start_theme_apply_delay
	jmp .L1cd272
.L1cd1de:
	cmp edi, 60
	jne .L1cd204
	mov eax, ebx
	or eax, 16777216
	mov dword ptr [rip + int_2ffdfc], eax
	mov dword ptr [rip + picker_vehicle_color_value], eax
	mov eax, dword ptr [rip + vehicle_paint_color_setting]
	mov dword ptr [rip + picker_color_owner], eax
	jmp .L1cd272
.L1cd204:
	cmp edi, 40
	jl .L1cd23d
	mov rcx, rdi
	lea rax, [rip + theme_color_slots]
	shl rcx, 4
	add rax, rcx
	push 16
	pop rcx
	xor edx, edx
.L1cd21f:
	cmp rdx, 3
	je .L1cd259
	shrx esi, ebx, ecx
	add ecx, -8
	movzx esi, sil
	mov dword ptr [rax + 4*rdx - 636], esi
	inc rdx
	jmp .L1cd21f
.L1cd23d:
	lea rax, [rip + theme_palette_colors]
	mov dword ptr [rax + 4*rdi - 4], ebx
	mov eax, dword ptr [rip + int_2f3508]
	mov rcx, qword ptr [rip + long_2f3518]
	mov dword ptr [rcx], eax
	jmp .L1cd272
.L1cd259:
	mov dword ptr [rax - 640], 1
	cmp edi, 44
	jne .L1cd272
	mov dword ptr [rip + is_colour_picker_open], 0
.L1cd272:
	mov r14d, dword ptr [rip + colour_picker_state]
	lea r15, [rbp - 44]
	mov esi, ebx
	mov rdi, r15
	call format_hex_color
	lea rdi, [rip + aColourPickerDI]
	mov esi, r14d
	mov rdx, r15
	xor eax, eax
	call write_log_line
.L1cd29b:
	mov dword ptr [rip + picked_timecycle_color], 0
	cmp dword ptr [rip + picker_edited_colour_slot], 0
	je .L1cd2d4
	xor eax, eax
	lea rsi, [rbp - 44]
	mov dword ptr [rip + picker_preview_colour_slot], eax
	mov dword ptr [rip + picker_edited_colour_slot], eax
	mov edi, dword ptr [rip + colour_picker_state]
	call get_picker_color_entry
	movzx edi, byte ptr [rax + 2]
	call request_menu_refresh
.L1cd2d4:
	mov dword ptr [rip + data_2f3538], 1
	mov dword ptr [rip + int_2f3500], 0
	mov eax, dword ptr [rip + colour_picker_held_buttons]
	mov dword ptr [rip + int_2f3524], eax
	mov dword ptr [rip + int_2f34f0], 0
	inc dword ptr [rip + game_script_call_count]
	inc dword ptr [rip + option_change_revision]
	inc dword ptr [rip + game_native_call_count]
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size open_colour_picker, . - open_colour_picker
.endif

// Returns one channel or HSV value of a colour as a whole number.
.ifndef FROM_C_get_color_channel_value
	.section .text.get_color_channel_value,"ax",@progbits
	.globl get_color_channel_value
	.type get_color_channel_value,@function
get_color_channel_value:
	cmp edx, 6
	ja .L1cd3bd
	mov ecx, edx
	lea r8, [rip + jpt_1CD388]
	mov eax, esi
	movsxd rcx, dword ptr [r8 + 4*rcx]
	add rcx, r8
	jmp rcx
	vmovss xmm0, dword ptr [rdi]
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vcvttss2si eax, xmm0
	ret
	vmovss xmm0, dword ptr [rdi + 4]
	jmp .L1cd3a7
	vmovss xmm0, dword ptr [rdi + 8]
.L1cd3a7:
	vmovss xmm1, dword ptr [rip + int_240a00]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x80,0x2d,0x07,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x85,0x2d,0x07,0x00
.endif
	vcvttss2si eax, xmm1
	ret
.L1cd3bd:
	shl edx, 3
	mov al, 40
	sub al, dl
	shrx eax, dword ptr [rdi + 12], eax
	movzx eax, al
	ret
	.size get_color_channel_value, . - get_color_channel_value
.endif

// Publishes the picker state and writes the picked colour into its target.
.ifndef FROM_C_commit_colour_picker_change
	.section .text.commit_colour_picker_change,"ax",@progbits
	.globl commit_colour_picker_change
	.type commit_colour_picker_change,@function
commit_colour_picker_change:
	mov ecx, dword ptr [rip + int_2f35d4]
	vmovups ymm0, ymmword ptr [rip + colour_picker_state]
	lea rax, [rip + int_2f34f0]
	not ecx
	and ecx, 1
	mov edx, ecx
	shl edx, 5
	vmovups ymmword ptr [rdx + rax + 164], ymm0
	mov dword ptr [rip + int_2f35d4], ecx
	cmp dword ptr [rip + int_2f350c], 0
	je .L1cd41f
	mov edi, dword ptr [rip + colour_picker_state]
	cmp edi, 63
	jg .L1cd423
	shl edi, 24
	or edi, dword ptr [rip + data_2f356c]
	mov dword ptr [rip + picked_timecycle_color], edi
.L1cd41f:
	vzeroupper
	ret
.L1cd423:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea rsi, [rbp - 44]
	vzeroupper
	call get_picker_color_entry
	mov rbx, rax
	call get_theme_settings_block
	mov r14d, dword ptr [rip + data_2f355c]
	mov r15, rax
	test r14d, r14d
	js .L1cd465
	mov edi, r14d
	call byte_to_percent
	mov r13d, dword ptr [rbp - 44]
	mov r12d, eax
	jmp .L1cd46f
.L1cd465:
	movsxd r13, dword ptr [rbp - 44]
	movzx r12d, byte ptr [r15 + 4*r13 + 47]
.L1cd46f:
	shl r12d, 24
	mov edi, dword ptr [rip + data_2f356c]
	mov esi, dword ptr [rip + theme_accent_setting]
	call scale_hue_value
	movzx ecx, byte ptr [rbx]
	mov edx, r12d
	cmp r13d, ecx
	je .L1cd49b
	movsxd rdx, r13d
	movzx edx, byte ptr [r15 + 4*rdx + 47]
	shl edx, 24
.L1cd49b:
	or edx, eax
	mov eax, ecx
	mov dword ptr [rip + menu_widgets_int_2f3a74], edx
	mov edx, 16777215
	and edx, dword ptr [r15 + 4*rax + 44]
	lea eax, [r13 + 1]
	or edx, r12d
	mov dword ptr [rip + menu_widgets_int_2f3a7c], edx
	mov dword ptr [rip + picker_edited_colour_slot], eax
	xor edx, edx
	lea eax, [rcx + 1]
	cmp r13d, ecx
	cmovne edx, eax
	sar r14d, 31
	andn eax, r14d, edx
	mov dword ptr [rip + picker_preview_colour_slot], eax
	movzx edi, byte ptr [rbx + 2]
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp request_menu_refresh
	.size commit_colour_picker_change, . - commit_colour_picker_change
.endif

// Looks up a picker target's table entry and its colour slot.
.ifndef FROM_C_get_picker_color_entry
	.section .text.get_picker_color_entry,"ax",@progbits
	.globl get_picker_color_entry
	.type get_picker_color_entry,@function
get_picker_color_entry:
	mov eax, edi
	lea rdx, [rip + data_27f5d0]
	and eax, 63
	lea rcx, [rax + 2*rax]
	lea rax, [rdx + rcx]
	movzx ecx, byte ptr [rdx + rcx]
	xor edx, edx
	cmp edi, 127
	setg dl
	add edx, ecx
	mov dword ptr [rsi], edx
	ret
	.size get_picker_color_entry, . - get_picker_color_entry
.endif

// Unsure: converts an angle up to 360 with a fixed factor helper.
.ifndef FROM_C_scale_hue_value
	.section .text.scale_hue_value,"ax",@progbits
	.globl scale_hue_value
	.type scale_hue_value,@function
scale_hue_value:
	mov eax, 360
	mov ecx, 360
	sub eax, esi
	cmovb eax, ecx
	push 29
	pop rdx
	mov esi, eax
	jmp rotate_color_hue
	.size scale_hue_value, . - scale_hue_value
.endif

// Unsure: writes a requested colour or slot number for two special pages.
.ifndef FROM_C_store_preview_color_request
	.section .text.store_preview_color_request,"ax",@progbits
	.globl store_preview_color_request
	.type store_preview_color_request,@function
store_preview_color_request:
	cmp edi, 163
	jne .L1cda2c
	mov rax, qword ptr [rip + plugin_shared_data]
	mov dword ptr [rax + 123120], 1
	ret
.L1cda2c:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call get_active_plugin_record
	mov eax, dword ptr [rax + 728]
	mov ecx, ebx
	shr ecx, 8
	mov edx, eax
	and edx, 16777215
	cmp ecx, edx
	movzx ecx, bl
	push 32
	pop rdx
	mov rsi, qword ptr [rip + plugin_shared_data]
	cmove edx, ecx
	mov dword ptr [rsi + 123124], edx
	mov dword ptr [rsi + 123128], eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size store_preview_color_request, . - store_preview_color_request
.endif

// Draws the help panel below the list, including pictures and the phone QR code.
.ifndef FROM_C_draw_description_panel
	.section .text.draw_description_panel,"ax",@progbits
	.globl draw_description_panel
	.type draw_description_panel,@function
draw_description_panel:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 632
	mov qword ptr [rbp - 88], rdi
	mov r15d, esi
	xor ebx, ebx
	mov r14d, dword ptr [rip + menu_page_number]
	movsxd r12, dword ptr [rip + selected_menu_row]
	mov qword ptr [rbp - 128], r14
	test esi, esi
	je .L1e97c9
	mov edi, r14d
	call is_special_menu_row_kind
	cmp r14d, 39
	sete cl
	and cl, al
	cmp cl, 1
	jne .L1e96f9
	test r12d, r12d
	js .L1e97c9
	movsxd rax, dword ptr [rip + selected_vehicle_category]
	lea rbx, [rip + data_267d60]
	imul rax, rax, 12
	movzx eax, word ptr [rax + rbx + 2]
	cmp r12d, eax
	jae .L1e975b
	mov rax, qword ptr [rip + vehicle_preview_table]
	movsxd rcx, dword ptr [rip + selected_vehicle_category]
	imul rcx, rcx, 12
	movzx ecx, word ptr [rcx + rbx]
	add ecx, r12d
	cmp qword ptr [rax + 8*rcx], 0
	jmp .L1e97c3
.L1e96f9:
	cmp r14d, 123
	sete cl
	and cl, al
	cmp cl, 1
	jne .L1e9714
	mov edi, r12d
	call get_vehicle_preview
	test rax, rax
	jmp .L1e9753
.L1e9714:
	cmp r14d, 113
	sete cl
	and cl, al
	cmp cl, 1
	jne .L1e98f5
	lea ebx, [r12 - 1]
	mov edi, ebx
	call get_favourite_vehicle_index
	test eax, eax
	js .L1e9927
	mov r14, qword ptr [rip + vehicle_preview_table]
	mov edi, ebx
	call get_favourite_vehicle_index
	cdqe
	cmp qword ptr [r14 + 8*rax], 0
	mov r14, qword ptr [rbp - 128]
.L1e9753:
	setne al
.L1e9756:
	movzx eax, al
	jmp .L1e97cb
.L1e975b:
	mov edi, dword ptr [rip + selected_vehicle_category]
	movsxd rax, dword ptr [rip + selected_vehicle_category]
	mov esi, r12d
	imul rax, rax, 12
	movzx eax, word ptr [rax + rbx + 2]
	sub esi, eax
	call find_nth_vehicle_in_category
	mov edi, eax
	call find_vehicle_index_for_category_entry
	test eax, eax
	js .L1e9962
	mov r14, qword ptr [rip + vehicle_preview_table]
	mov edi, dword ptr [rip + selected_vehicle_category]
	movsxd rax, dword ptr [rip + selected_vehicle_category]
	mov esi, r12d
	imul rax, rax, 12
	movzx eax, word ptr [rax + rbx + 2]
	sub esi, eax
	call find_nth_vehicle_in_category
	mov edi, eax
	call find_vehicle_index_for_category_entry
	cdqe
	cmp qword ptr [r14 + 8*rax], 0
	mov r14, qword ptr [rbp - 128]
.L1e97c3:
	setne al
.L1e97c6:
	movzx ebx, al
.L1e97c9:
	mov eax, ebx
.L1e97cb:
	mov dword ptr [rbp - 108], r15d
	test eax, eax
	je .L1e981f
	mov eax, r14d
	and eax, -2
	cmp eax, 216
	jne .L1e97f2
	test r12d, r12d
	js .L1e981f
	mov edi, r12d
	call get_mission_preview_key
	test rax, rax
	je .L1e981f
.L1e97f2:
	cmp r14d, 15
	je .L1e97fe
	cmp r14d, 18
	jne .L1e982b
.L1e97fe:
	lea rdx, [rbp - 144]
	mov edi, r14d
	mov esi, r12d
	call get_list_row_preview
	xor r13d, r13d
	mov ebx, 0
	test rax, rax
	jne .L1e9854
	jmp .L1e987c
.L1e981f:
	cmp r14d, 41
	sete r13b
	xor ebx, ebx
	jmp .L1e987c
.L1e982b:
	xor ebx, ebx
	mov r13d, 0
	cmp r14d, 41
	jne .L1e9854
	lea rsi, [rbp - 140]
	mov edi, r12d
	call get_wheel_preview
	mov r13b, 1
	test rax, rax
	je .L1e9969
.L1e9854:
	mov edi, r14d
	call is_row_in_listed_set
	test eax, eax
	je .L1e9879
	lea rsi, [rbp - 140]
	mov edi, r12d
	call get_row_item_preview
	xor ebx, ebx
	test rax, rax
	setne bl
	jmp .L1e987c
.L1e9879:
	push 1
	pop rbx
.L1e987c:
	cmp r14d, 15
	sete al
	cmp r14d, 217
	mov dword ptr [rbp - 64], eax
	mov al, 1
	sete dl
	mov dword ptr [rbp - 56], eax
	mov dword ptr [rbp - 96], edx
	mov dword ptr [rbp - 120], r13d
	cmp r14d, 48
	jbe .L1e98dd
.L1e98a2:
	lea eax, [r14 - 216]
	cmp eax, 9
	ja .L1e98bc
	mov ecx, 515
	bt ecx, eax
	jb .L1e9981
.L1e98bc:
	cmp r14d, 113
	je .L1e9981
	cmp r14d, 123
	je .L1e9981
	mov edi, r14d
	call is_row_in_listed_set
	jmp .L1e997e
.L1e98dd:
	mov eax, r14d
	movabs rcx, 284223756075008
	bt rcx, rax
	jae .L1e98a2
	jmp .L1e9981
.L1e98f5:
	cmp r14d, 48
	sete cl
	and cl, al
	cmp cl, 1
	jne .L1e992e
	test r12d, r12d
	js .L1e9927
	mov edi, dword ptr [rip + open_item_category]
	mov esi, r12d
	call get_category_item_1b5141
	mov edi, eax
	call get_loaded_model_index
	test eax, eax
	setns al
	jmp .L1e9756
.L1e9927:
	xor eax, eax
	jmp .L1e9756
.L1e992e:
	cmp r14d, 225
	sete cl
	and cl, al
	cmp cl, 1
	jne .L1e97cb
	lea rsi, [rbp - 144]
	mov edi, r12d
	call get_preview_for_wardrobe_item
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	setne al
	jmp .L1e97cb
.L1e9962:
	xor eax, eax
	jmp .L1e97c6
.L1e9969:
	mov al, 1
	mov dword ptr [rbp - 120], eax
	mov dword ptr [rbp - 96], 0
	mov dword ptr [rbp - 64], 0
	mov al, 1
.L1e997e:
	mov dword ptr [rbp - 56], eax
.L1e9981:
	xor edi, edi
	xor r13d, r13d
	call get_highlighted_preview_item
	xor ecx, ecx
	test rax, rax
	setne cl
	cmovne r13d, ebx
	cmp byte ptr [rbp - 56], 0
	mov dword ptr [rip + int_30d57c], ecx
	movsxd rcx, dword ptr [rip + selected_vehicle_category]
	cmove r13d, ebx
	cmp r13d, 1
	sbb eax, eax
	or eax, r14d
	push -1
	pop rbx
	cmp eax, 113
	jne .L1e99e6
	lea edi, [r12 - 1]
	call get_favourite_vehicle_index
.L1e99c7:
	cmp eax, 326
	ja .L1e9a1d
	mov ecx, eax
	lea rdx, [rip + data_2c4cb0]
	lea rcx, [rcx + 4*rcx]
	cmp byte ptr [rdx + rcx + 4], 1
	sbb ebx, ebx
	or ebx, eax
	jmp .L1e9a1d
.L1e99e6:
	test r12d, r12d
	js .L1e9a1d
	cmp eax, 39
	jne .L1e9a1d
	imul rax, rcx, 12
	lea rcx, [rip + data_267d60]
	movzx eax, word ptr [rax + rcx + 2]
	movsxd rdi, dword ptr [rip + selected_vehicle_category]
	cmp r12d, eax
	jae .L1e9c8d
	imul rax, rdi, 12
	movzx eax, word ptr [rax + rcx]
	add eax, r12d
	jmp .L1e99c7
.L1e9a1d:
	mov dword ptr [rip + int_2cc418], ebx
	test ebx, ebx
	jns .L1e9a6d
	cmp dword ptr [rip + int_318360], 0
	je .L1e9a6d
	lea rsi, [rip + data_318170]
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, qword ptr [rbp - 88]
	xor r8d, r8d
	call set_flash_property
	and dword ptr [rip + int_318360], 0
	and dword ptr [rip + int_31838c], 0
	mov ebx, dword ptr [rip + int_2cc418]
	vxorpd xmm0, xmm0, xmm0
	vmovupd xmmword ptr [rip + block_31837c], xmm0
.L1e9a6d:
	mov qword ptr [rbp - 80], r12
	test ebx, ebx
	js .L1e9aa4
	vmovsd xmm0, qword ptr [rip + long_244730]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 72], xmm0
	vmovsd xmm0, qword ptr [rip + long_244600]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 72]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0xfe,0x8e,0x05,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0xe7,0x8e,0x05,0x00
.endif
	jmp .L1e9aa8
.L1e9aa4:
	vxorpd xmm0, xmm0, xmm0
.L1e9aa8:
	movabs rcx, 627065233648
	mov r12d, r13d
	xor r14d, r14d
	lea rbx, [rip + data_25812e]
	vmovsd qword ptr [rbp - 48], xmm0
	lea rax, [rcx + 48]
	mov qword ptr [rbp - 416], rcx
	lea rsi, [rcx + 96]
	lea rdx, [rcx + 144]
	add rcx, 192
	mov qword ptr [rbp - 136], rax
	mov qword ptr [rbp - 408], rax
	mov qword ptr [rbp - 104], rsi
	mov qword ptr [rbp - 400], rsi
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 392], rdx
	mov qword ptr [rbp - 176], rcx
	mov qword ptr [rbp - 384], rcx
	push 2
	pop r15
.L1e9b17:
	cmp r14, 5
	je .L1e9b42
	mov rsi, qword ptr [rbp + 8*r14 - 416]
	cmp dword ptr [rsi + 24], 0
	je .L1e9b3d
	mov rdi, qword ptr [rbp - 88]
	mov rdx, rbx
	mov ecx, r15d
	mov r8, r12
	call set_flash_property
.L1e9b3d:
	inc r14
	jmp .L1e9b17
.L1e9b42:
	cmp qword ptr [rip + description_panel_object], 0
	je .L1e9b6e
	push 3
	pop rdi
	call get_picture_slot_buffer
	lea rsi, [rax + 64]
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, qword ptr [rbp - 88]
	mov r8, r12
	call set_flash_property
.L1e9b6e:
	mov r14, qword ptr [rbp - 128]
	test r13d, r13d
	je .L1e9c30
	movabs rax, 627065233648
	cmp dword ptr [rax + 216], 0
	je .L1e9c30
	cmp byte ptr [rbp - 56], 0
	je .L1e9c70
	mov edi, r14d
	call is_row_in_listed_set
	mov rbx, qword ptr [rbp - 80]
	test eax, eax
	je .L1e9d9e
.L1e9bb0:
	call get_bottom_free_position
	mov r15d, dword ptr [rbp - 96]
.L1e9bb9:
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	xor eax, eax
	mov byte ptr [rbp - 368], al
	mov byte ptr [rbp - 272], al
	vmovsd qword ptr [rbp - 56], xmm0
	test r15b, r15b
	je .L1e9d2d
	mov edi, 217
	lea rbx, [rbp - 176]
	call get_mission_page_title
	lea rdi, [rbp - 272]
	mov rsi, rbx
	mov rdx, rax
	call copy_utf8_string
	lea rbx, [rbp - 272]
.L1e9c04:
	movsxd rax, dword ptr [rip + selected_mission_index]
	lea rcx, [rip + data_278410]
	imul rax, rax, 24
	movzx eax, byte ptr [rax + rcx + 18]
	lea rcx, [rip + pointer_23d080]
	mov rdi, qword ptr [rcx + 8*rax]
.L1e9c26:
	call translate_text
	jmp .L1ea02a
.L1e9c30:
	mov rbx, qword ptr [rbp - 88]
	and qword ptr [rip + description_scroll_time], 0
	vxorpd xmm0, xmm0, xmm0
	xor esi, esi
	mov rdi, rbx
	call draw_preview_window_frame
	mov edi, r14d
	call get_visible_row_height_count
	mov esi, dword ptr [rbp - 108]
	mov rdi, rbx
	mov edx, eax
	add rsp, 632
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp draw_menu_panel_background
.L1e9c70:
	call get_active_theme_id
	mov r15, qword ptr [rbp - 80]
	cmp eax, 52
	jne .L1e9ca3
	vmovsd xmm0, qword ptr [rip + long_2436b0]
	call scale_to_screen_pixels
	jmp .L1e9cab
.L1e9c8d:
	mov esi, r12d
	sub esi, eax
	call find_nth_vehicle_in_category
	mov edi, eax
	call find_vehicle_index_for_category_entry
	jmp .L1e99c7
.L1e9ca3:
	vmovsd xmm0, qword ptr [rip + menu_panel_width]
.L1e9cab:
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	xor eax, eax
	mov byte ptr [rbp - 368], al
	mov byte ptr [rbp - 272], al
	vmovsd qword ptr [rbp - 56], xmm0
	cmp r14d, 155
	je .L1e9e3b
	cmp r14d, 10
	je .L1e9ddf
	cmp r14d, 7
	jne .L1e9e83
	mov edi, r15d
	call get_animation_entry
	lea rcx, [rip + data_280980]
	lea rsi, [rbp - 656]
	mov r13, rax
	movzx edi, word ptr [rcx + 2*r15]
	call lookup_animation_name
	test rax, rax
	je .L1e9f63
	cmp byte ptr [rax], 0
	je .L1ea5c3
	lea rdi, [rbp - 272]
	mov rsi, rax
	call copy_label_text
	jmp .L1ea5d3
.L1e9d2d:
	cmp r14d, 31
	jne .L1e9fcb
	push 31
	pop rdi
	call is_row_in_listed_set
	test eax, eax
	je .L1e9fcb
	mov rdx, qword ptr [rip + brand_group_start_offsets]
	movsxd rsi, dword ptr [rip + selected_brand_group]
	mov rcx, qword ptr [rip + sorted_item_indices]
	mov rax, qword ptr [rip + item_name_offsets]
	lea rdi, [rbp - 272]
	movzx edx, word ptr [rdx + 2*rsi]
	xor esi, esi
	add rbx, rdx
	mov rdx, qword ptr [rip + item_name_strings]
	movzx ecx, word ptr [rcx + 2*rbx]
	movsx rax, word ptr [rax + 2*rcx]
	add rdx, rax
	test rax, rax
	cmovns rsi, rdx
	call append_category_name
	lea rbx, [rbp - 272]
	jmp .L1ea022
.L1e9d9e:
	cmp byte ptr [rbp - 120], 0
	je .L1e9db1
	call is_special_wheel_category
	test eax, eax
	jne .L1e9bb0
.L1e9db1:
	cmp byte ptr [rbp - 64], 0
	mov r15d, dword ptr [rbp - 96]
	je .L1e9f12
	call get_active_theme_id
	cmp eax, 52
	jne .L1e9fa6
	vmovsd xmm0, qword ptr [rip + long_2436b0]
	call scale_to_screen_pixels
	jmp .L1e9fae
.L1e9ddf:
	imul r14, r15, 56
	lea rbx, [rip + pointer_23e040]
	lea rdi, [rbp - 272]
	mov rsi, qword ptr [r14 + rbx]
	call append_string
	lea eax, [r15 - 36]
	cmp eax, -3
	ja .L1e9f2e
	add rbx, r14
	lea rdi, [rbp - 368]
	movzx esi, word ptr [rbx + 24]
	call append_number
	lea rdi, [rip + aFrames30Fps]
	mov rbx, rax
	lea r15, [rbp - 272]
	call translate_text
	mov rdi, rbx
	mov rsi, r15
	jmp .L1ea034
.L1e9e3b:
	mov rax, qword ptr [rip + shared_helper_state]
	test rax, rax
	je .L1e9f50
	vmovupd xmm0, xmmword ptr [rax + 48460]
	lea rbx, [rbp - 176]
	vmovapd xmmword ptr [rbp - 368], xmm0
	cmp byte ptr [rbp - 368], 0
	je .L1ea5ad
	lea rdi, [rip + aScanWithYourPh]
	call translate_text
	mov rdx, rax
	jmp .L1ea5b4
.L1e9e83:
	lea rsi, [rbp - 656]
	mov edi, r15d
	call get_catalog_entry
	test rax, rax
	je .L1e9f8c
	add rax, 8
	lea rdi, [rbp - 272]
	mov rsi, rax
	call copy_label_text
	movzx esi, word ptr [rbp - 652]
	lea rdi, [rbp - 368]
	call append_number
	lea rsi, [rip + data_248a8d]
	mov rdi, rax
	call append_string
	movzx esi, word ptr [rbp - 650]
	mov rdi, rax
	call append_number
	lea rsi, [rip + data_26570f]
	mov rdi, rax
	call append_string
	movsxd rcx, dword ptr [rip + open_vehicle_list_id]
	lea rdx, [rip + data_23bfd0]
	mov rdi, rax
	imul rcx, rcx, 24
	mov rsi, qword ptr [rcx + rdx + 8]
	call append_string
	jmp .L1ea03c
.L1e9f12:
	vmovsd xmm0, qword ptr [rip + menu_panel_width]
	mov dword ptr [rbp - 64], 0
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	jmp .L1e9bb9
.L1e9f2e:
	cmp r15d, 34
	lea rax, [rip + data_252025]
	lea rdi, [rip + menu_widgets_data_256508]
	lea rbx, [rbp - 272]
	cmove rdi, rax
	jmp .L1e9c26
.L1e9f50:
	lea rdx, [rip + aDiscord]
	lea rbx, [rbp - 176]
	jmp .L1ea5b4
.L1e9f63:
	mov edi, dword ptr [rbp - 656]
	lea rbx, [rbp - 176]
	call get_data_status_text
	lea rdi, [rbp - 272]
	mov rsi, rbx
	mov rdx, rax
	call copy_utf8_string
	jmp .L1ea5d3
.L1e9f8c:
	lea rsi, [rbp - 176]
	lea rdx, [rip + data_25fea9]
	lea rdi, [rbp - 272]
	jmp .L1ea037
.L1e9fa6:
	vmovsd xmm0, qword ptr [rip + menu_panel_width]
.L1e9fae:
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	xor eax, eax
	mov byte ptr [rbp - 368], al
	mov byte ptr [rbp - 272], al
	mov al, 1
	vmovsd qword ptr [rbp - 56], xmm0
	mov dword ptr [rbp - 64], eax
.L1e9fcb:
	lea rdx, [rbp - 464]
	lea rcx, [rbp - 656]
	mov edi, r14d
	mov esi, ebx
	call get_menu_row
	test eax, eax
	je .L1ea00c
	mov rdi, qword ptr [rbp - 456]
	lea rbx, [rbp - 176]
	call translate_text
	lea rdi, [rbp - 272]
	mov rsi, rbx
	mov rdx, rax
	call copy_utf8_string
.L1ea00c:
	cmp byte ptr [rbp - 64], 0
	jne .L1ea03c
	lea rbx, [rbp - 272]
	test r15b, r15b
	jne .L1e9c04
.L1ea022:
	mov edi, r14d
	call get_page_title
.L1ea02a:
	lea rdi, [rbp - 368]
	mov rsi, rbx
.L1ea034:
	mov rdx, rax
.L1ea037:
	call copy_utf8_string
.L1ea03c:
	vmovsd xmm0, qword ptr [rip + description_scroll_time]
	vmovsd qword ptr [rbp - 160], xmm0
	vmovsd xmm0, qword ptr [rbp - 56]
	vaddsd xmm0, xmm0, qword ptr [rip + data_2cb650]
	vaddsd xmm0, xmm0, qword ptr [rip + menu_bottom_margin]
	vmovsd qword ptr [rbp - 152], xmm0
	vmovsd qword ptr [rip + description_scroll_time], xmm0
	call get_active_theme_id
	mov r14d, eax
	mov r12b, 1
	cmp eax, 52
	je .L1ea08d
	call get_active_theme_id
	cmp eax, 53
	sete r12b
.L1ea08d:
	call get_selected_theme_id
	mov edi, eax
	call get_effective_theme_index
	vmovsd xmm0, qword ptr [rbp - 56]
	mov r15d, eax
	movabs rax, 4602678818098903437
	xor ebx, ebx
	mov rdi, qword ptr [rbp - 88]
	bt rax, r15
	mov eax, r12d
	not al
	setb r13b
	movzx esi, al
	and esi, 1
	call draw_preview_window_frame
	vxorps xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 80], xmm0
	test r12b, 1
	jne .L1ea0e0
	vmovsd xmm0, qword ptr [rip + long_243370]
.L1ea0e0:
	vxorps xmm4, xmm4, xmm4
	test eax, eax
	jne .L1ea0ec
	vmovaps xmm4, xmm0
.L1ea0ec:
	vmovsd qword ptr [rbp - 48], xmm4
	cmp r14d, 52
	jne .L1ea10e
	vmovsd xmm0, qword ptr [rip + long_2426d8]
	call scale_to_screen_pixels
	vmovsd xmm4, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 80], xmm0
.L1ea10e:
	vmovsd xmm0, qword ptr [rip + menu_left_edge]
	vmovsd xmm1, qword ptr [rip + menu_footer_height]
	vmovsd xmm2, qword ptr [rip + menu_panel_width]
	vmovsd xmm3, qword ptr [rip + data_2cb650]
	mov rdi, qword ptr [rbp - 88]
	movabs rsi, 627065233648
	xor edx, edx
	call style_flash_text_box
	vmovsd xmm0, qword ptr [rip + menu_footer_height]
	test r12b, r12b
	jne .L1ea158
	vaddsd xmm0, xmm0, qword ptr [rip + data_2cb650]
.L1ea158:
	mov bl, r13b
	vmovsd qword ptr [rbp - 96], xmm0
	jne .L1ea169
	vmovsd xmm0, qword ptr [rbp - 56]
	jmp .L1ea171
.L1ea169:
	vmovsd xmm0, qword ptr [rip + description_scroll_time]
.L1ea171:
	vmovsd xmm2, qword ptr [rip + menu_left_edge]
	vmovsd xmm1, qword ptr [rip + menu_panel_width]
	vmovsd qword ptr [rbp - 64], xmm0
	vmovsd qword ptr [rbp - 168], xmm2
	vmovsd qword ptr [rbp - 120], xmm1
	push 27
	pop rdi
	call get_shifted_accent_color
	mov r13d, eax
	cmp r14d, 52
	je .L1ea1e7
	cmp dword ptr [rip + is_emote_wheel_open], 0
	je .L1ea1d0
	movabs rax, 627065233648
	cmp dword ptr [rax - 6224], 0
	je .L1ea1d0
	mov rax, qword ptr [GAME_A7DF5A0]
	cmp rax, GAME_90F0C10
	jne .L1ea1d9
.L1ea1d0:
	call get_active_theme_id
	test eax, eax
	je .L1ea1f1
.L1ea1d9:
	push 27
	pop rdi
	call get_theme_opacity
	vmovaps xmm4, xmm0
	jmp .L1ea1f9
.L1ea1e7:
	vmovsd xmm4, qword ptr [rip + long_244198]
	jmp .L1ea1f9
.L1ea1f1:
	vmovsd xmm4, qword ptr [rip + long_2438e8]
.L1ea1f9:
	vmovsd xmm0, qword ptr [rbp - 168]
	vmovsd xmm1, qword ptr [rbp - 96]
	vmovsd xmm2, qword ptr [rbp - 120]
	vmovsd xmm3, qword ptr [rbp - 64]
	lea r12d, [8*rbx + 12]
	mov rbx, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 104]
	mov edx, r13d
	mov rdi, rbx
	call style_flash_text_box
	vmovsd xmm1, qword ptr [rip + menu_footer_height]
	vmovsd xmm0, qword ptr [rip + menu_left_edge]
	vmovsd xmm2, qword ptr [rip + menu_panel_width]
	vmovsd xmm3, qword ptr [rip + menu_bottom_margin]
	vmovsd xmm4, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 72]
	mov rdi, rbx
	xor edx, edx
	vaddsd xmm1, xmm1, qword ptr [rip + data_2cb650]
	vaddsd xmm1, xmm1, qword ptr [rbp - 56]
	call style_flash_text_box
	cmp qword ptr [rip + description_panel_object], 0
	je .L1ea42e
	mov rcx, r15
	mov r15d, r12d
	push 1
	pop rax
	xor r13d, r13d
	cmp r14d, 52
	shlx r12, rax, rcx
	setne r13b
	push 2
	pop rdi
	call get_theme_font_index
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	xor ebx, ebx
	cmp eax, 3
	mov edi, eax
	sete bl
	vmovsd qword ptr [rbp - 48], xmm0
	call get_text_line_height
	vmovsd xmm1, qword ptr [rbp - 160]
	lea rax, [rip + menu_widgets_data_2425c0]
	vucomisd xmm1, qword ptr [rbp - 152]
	vmovsd xmm1, qword ptr [rax + 8*rbx]
	vmovsd qword ptr [rbp - 104], xmm0
	vmovsd qword ptr [rbp - 72], xmm1
	vmovsd xmm1, qword ptr [rbp - 48]
	jne .L1ea2e5
	jnp .L1ea301
.L1ea2e5:
	mov edx, dword ptr [rip + menu_widgets_int_3183a4]
	lea rdi, [rip + description_panel_object]
	xor esi, esi
	call clear_dirty_tiles
	vmovsd xmm1, qword ptr [rip + data_2cb650]
.L1ea301:
	vmovsd xmm0, qword ptr [rbp - 48]
	movabs rax, 4602678818098903437
	xor ebx, ebx
	vaddsd xmm0, xmm0, qword ptr [rbp - 56]
	test r12, rax
	lea r12, [rip + description_panel_object]
	mov rdi, r12
	setne bl
	vmovsd qword ptr [rbp - 48], xmm0
	vxorpd xmm0, xmm0, xmm0
	call begin_bitmap_drawing
	vmovsd xmm0, qword ptr [rip + long_243560]
	add ebx, ebx
	call scale_to_screen_pixels
	vmovsd xmm2, qword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rip + menu_panel_width]
	vmovsd xmm3, qword ptr [rip + data_2cb650]
	vmovsd xmm5, qword ptr [rbp - 72]
	mov rdi, r12
	lea rdx, [rbp - 272]
	mov esi, ebx
	mov ecx, r15d
	mov r8d, r13d
	mov r12d, r15d
	vsubsd xmm1, xmm1, xmm2
	vaddsd xmm4, xmm2, xmm0
	vxorpd xmm2, xmm2, xmm2
	vsubsd xmm1, xmm1, xmm0
	vmovapd xmm0, xmm4
	vmovsd xmm4, qword ptr [rbp - 104]
	call draw_software_text_line
	test eax, eax
	je .L1ea39c
	mov byte ptr [rbp - 272], 0
.L1ea39c:
	call blend_drawing_target
	vmovsd xmm1, qword ptr [rip + menu_bottom_margin]
	vmovsd xmm0, qword ptr [rbp - 48]
	lea rbx, [rip + description_panel_object]
	mov rdi, rbx
	call begin_bitmap_drawing
	vmovsd xmm0, qword ptr [rip + long_243560]
	call scale_to_screen_pixels
	vmovsd xmm3, qword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rip + menu_panel_width]
	vsubsd xmm1, xmm1, xmm3
	vaddsd xmm2, xmm3, xmm0
	vmovsd xmm3, qword ptr [rip + menu_bottom_margin]
	vsubsd xmm1, xmm1, xmm0
	vmovsd xmm0, qword ptr [rbp - 104]
	vmulsd xmm4, xmm0, qword ptr [rip + long_242770]
	push 1
	pop rsi
	vmovapd xmm0, xmm2
	vmovsd xmm2, qword ptr [rbp - 48]
	vmovsd xmm5, qword ptr [rbp - 72]
	lea rdx, [rbp - 368]
	mov rdi, rbx
	mov ecx, r12d
	mov r8d, r13d
	call draw_software_text_line
	test eax, eax
	je .L1ea429
	mov byte ptr [rbp - 368], 0
.L1ea429:
	call blend_drawing_target
.L1ea42e:
	vmovsd xmm1, qword ptr [rbp - 80]
	vmovsd xmm3, qword ptr [rip + long_243380]
	vmovsd xmm2, qword ptr [rip + menu_panel_width]
	cmp r14d, 52
	lea rax, [rip + aCenter]
	lea rbx, [rip + data_24b75c]
	vaddsd xmm0, xmm1, qword ptr [rip + menu_left_edge]
	cmovne rbx, rax
	vfmadd231sd xmm2, xmm1, xmm3
	vmovsd xmm1, qword ptr [rip + data_2cb650]
	vmovsd qword ptr [rbp - 104], xmm0
	vmovsd qword ptr [rbp - 72], xmm3
	vmovsd qword ptr [rbp - 64], xmm2
	vmovsd xmm2, qword ptr [rip + menu_footer_height]
	vmovsd qword ptr [rbp - 48], xmm2
	vmovsd qword ptr [rbp - 96], xmm1
	call get_theme_settings_block
	vmovsd xmm0, qword ptr [rip + menu_border_thickness]
	mov r15d, dword ptr [rax + 16]
	call scale_to_pixel_int
	lea rcx, [rbp - 272]
	mov rdx, rbx
	mov r8d, eax
	mov r9d, r12d
	mov qword ptr [rsp], rcx
	mov ecx, r15d
	vmovsd xmm0, qword ptr [rbp - 104]
	vmovsd xmm1, qword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rbp - 48]
	vmovsd xmm3, qword ptr [rbp - 96]
	mov r14, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 136]
	mov rdi, r14
	call draw_text_shrunk_to_fit
	vmovsd xmm1, qword ptr [rbp - 80]
	vaddsd xmm0, xmm1, qword ptr [rip + menu_left_edge]
	vmovsd qword ptr [rbp - 136], xmm0
	vmovsd xmm0, qword ptr [rbp - 72]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x92,0x11,0x0e,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x2b,0x0d,0x0e,0x00
.endif
	vmovsd xmm1, qword ptr [rip + menu_bottom_margin]
	vmovsd qword ptr [rbp - 72], xmm0
	vmovsd xmm0, qword ptr [rip + menu_footer_height]
	vaddsd xmm0, xmm0, qword ptr [rip + data_2cb650]
	vaddsd xmm0, xmm0, qword ptr [rbp - 56]
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd qword ptr [rbp - 80], xmm1
	call get_theme_settings_block
	vmovsd xmm0, qword ptr [rip + long_2437b8]
	mov r15d, dword ptr [rax + 12]
	call scale_to_pixel_int
	lea rcx, [rbp - 368]
	mov rdi, r14
	mov rdx, rbx
	mov r8d, eax
	mov r9d, r12d
	mov qword ptr [rsp], rcx
	mov ecx, r15d
	vmovsd xmm0, qword ptr [rbp - 136]
	vmovsd xmm1, qword ptr [rbp - 72]
	vmovsd xmm2, qword ptr [rbp - 56]
	vmovsd xmm3, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 176]
	call draw_text_shrunk_to_fit
	mov rdi, qword ptr [rbp - 128]
	call get_visible_row_height_count
	mov esi, dword ptr [rbp - 108]
	mov rdi, r14
	mov edx, eax
	call draw_menu_panel_background
	add rsp, 632
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1ea5ad:
	lea rdx, [rip + aDiscord]
.L1ea5b4:
	lea rdi, [rbp - 272]
	mov rsi, rbx
	jmp .L1ea037
.L1ea5c3:
	mov esi, dword ptr [r13]
	lea rdi, [rbp - 272]
	call append_hex_number
.L1ea5d3:
	lea rdi, [rip + aId]
	lea rbx, [rbp - 283]
	call translate_text
	lea rdi, [rbp - 368]
	mov rsi, rbx
	mov rdx, rax
	call copy_utf8_string
	mov esi, dword ptr [r13]
	mov rdi, rax
	call append_hex_number
	cmp dword ptr [r13 + 4], 0
	jne .L1ea03c
	lea rdi, [rip + aGfxBlipNoTextu]
	lea rbx, [rbp - 272]
	jmp .L1e9c26
	.size draw_description_panel, . - draw_description_panel
.endif

// Unsure: draws small Enable or Disable boxes beside grid style pages.
.ifndef FROM_C_draw_status_badges
	.section .text.draw_status_badges,"ax",@progbits
	.globl draw_status_badges
	.type draw_status_badges,@function
draw_status_badges:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1112
	mov ebx, esi
	mov qword ptr [rbp - 80], rdi
	call get_active_theme_id
	mov dword ptr [rbp - 68], eax
	test ebx, ebx
	je .L1f2891
	mov edi, eax
	call is_grid_page_kind
	test eax, eax
	je .L1f2891
	call is_new_menu_style_active
	test eax, eax
	sete r14b
	jmp .L1f2894
.L1f2891:
	xor r14d, r14d
.L1f2894:
	test r14b, r14b
	jne .L1f28a6
	cmp dword ptr [rip + menu_widgets_int_31d6b8], 0
	je .L1f3276
.L1f28a6:
	movabs r13, 627065227408
	movzx ebx, r14b
	mov rax, qword ptr [r13 + 1912]
	cmp qword ptr [rip + menu_widgets_long_31d620], rax
	je .L1f28ff
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rip + menu_widgets_long_31d620], rax
	vmovupd ymmword ptr [rip + menu_widgets_block_31d628], ymm0
	vmovupd ymmword ptr [rip + menu_widgets_block_31d658], ymm0
	vmovupd ymmword ptr [rip + menu_widgets_block_31d688], ymm0
	vmovupd ymmword ptr [rip + menu_widgets_data_31d638], ymm0
	vmovupd ymmword ptr [rip + menu_widgets_data_31d668], ymm0
	vmovupd ymmword ptr [rip + menu_widgets_data_31d698], ymm0
.L1f28ff:
	mov dword ptr [rip + menu_widgets_int_31d6b8], ebx
	test ebx, ebx
	je .L1f2949
	mov edi, dword ptr [rbp - 68]
	vzeroupper
	call is_theme_57_or_61
	test eax, eax
	je .L1f2949
	cmp dword ptr [r13], 0
	mov eax, dword ptr [rip + menu_widgets_data_31d6a0]
	setne r15b
	test eax, eax
	sete cl
	and cl, r15b
	cmp cl, 1
	jne .L1f2952
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rip + menu_widgets_block_31d688]
	call call_flash_on_stage
	mov r15b, 1
	jmp .L1f294c
.L1f2949:
	xor r15d, r15d
.L1f294c:
	mov eax, dword ptr [rip + menu_widgets_data_31d6a0]
.L1f2952:
	test eax, eax
	je .L1f2977
	movzx r8d, r15b
	lea rsi, [rip + menu_widgets_block_31d688]
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, qword ptr [rbp - 80]
	vzeroupper
	call set_flash_property
.L1f2977:
	mov eax, dword ptr [rip + menu_widgets_data_31d640]
	test eax, eax
	sete cl
	and r14b, cl
	cmp r14b, 1
	jne .L1f29bc
	cmp dword ptr [r13 + 6120], 0
	je .L1f29e0
	mov rdi, qword ptr [rbp - 80]
	lea rcx, [r13 + 6096]
	lea rsi, [rip + menu_widgets_block_31d628]
	lea rdx, [rip + menu_widgets_block_31d658]
	vzeroupper
	call ensure_shape_layer
	mov eax, dword ptr [rip + menu_widgets_data_31d640]
.L1f29bc:
	test eax, eax
	je .L1f29e0
	mov r8d, ebx
	lea rsi, [rip + menu_widgets_block_31d628]
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, qword ptr [rbp - 80]
	vzeroupper
	call set_flash_property
.L1f29e0:
	test ebx, ebx
	je .L1f3276
	mov edi, dword ptr [rip + menu_page_number]
	vzeroupper
	call get_visible_row_height_count
	cmp dword ptr [rip + menu_widgets_data_31d6a0], 0
	mov r12d, eax
	setne al
	and r15b, al
	cmp r15b, 1
	jne .L1f2c8d
	mov dword ptr [rbp - 100], r12d
	mov byte ptr [rbp - 960], 0
	lea rdx, [rbp - 216]
	lea rcx, [rbp - 1152]
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + selected_menu_row]
	call get_menu_row
	mov ebx, dword ptr [rbp - 68]
	test eax, eax
	je .L1f2b0a
	mov rdi, qword ptr [rbp - 208]
	lea r12, [rbp - 560]
	call translate_text
	mov r13, rax
	mov al, byte ptr [rbp - 216]
	mov rcx, qword ptr [rbp - 200]
	cmp al, 2
	sete dl
	test rcx, rcx
	setne sil
	and sil, dl
	cmp sil, 1
	jne .L1f2acb
	cmp dword ptr [rcx], 0
	lea rax, [rip + aEnable]
	lea rdi, [rip + aDisable]
	cmove rdi, rax
	call translate_text
	lea rdi, [rbp - 960]
	mov rsi, r12
	mov rdx, rax
	call append_plain_text
	lea rdx, [rip + data_265711]
	mov rdi, rax
	mov rsi, r12
	call append_plain_text
	mov rdi, rax
	mov rsi, r12
	mov rdx, r13
	call append_plain_text
	jmp .L1f2aef
.L1f2acb:
	cmp al, 4
	jne .L1f2ad9
	cmp qword ptr [rbp - 176], 0
	je .L1f2aef
.L1f2ad9:
	lea rdi, [rbp - 960]
	lea rdx, [rbp - 216]
	mov rsi, r12
	call build_option_help_values
.L1f2aef:
	cmp byte ptr [rbp - 960], 0
	jne .L1f2b0a
	lea rdi, [rbp - 960]
	mov rsi, r12
	mov rdx, r13
	call append_plain_text
.L1f2b0a:
	lea rax, [rbp - 144]
	and dword ptr [rax], 0
	xor eax, eax
	cmp ebx, 61
	sete al
	push 74
	pop rcx
	push 40
	pop rbx
	cmove ebx, ecx
	xor eax, 31
	vcvtsi2sd xmm0, xmm15, eax
	call scale_to_pixel_int
	vcvtsi2sd xmm0, xmm15, ebx
	mov r12d, eax
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rbp - 64], xmm0
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd xmm0, qword ptr [rip + long_2445e8]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 56]
	lea rax, [rbp - 960]
	lea r15, [rbp - 168]
	mov qword ptr [r15], rax
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 56], xmm0
	push 34
	pop rdi
	call get_shifted_accent_color
	mov edi, eax
	call format_hex_color_1b9a5a
	lea rbx, [rbp - 225]
	mov rsi, rax
	mov rdi, rbx
	call append_string
	vmovsd xmm0, qword ptr [rbp - 56]
	lea rax, [rbp - 240]
	vaddsd xmm0, xmm0, qword ptr [rip + long_243f70]
	sub rsp, 8
	lea r13, [rip + menu_widgets_block_31d688]
	lea r10, [rbp - 560]
	push 1
	pop r9
	mov r14, qword ptr [rbp - 80]
	mov rsi, r13
	mov edx, r12d
	mov rcx, r15
	lea r8, [rbp - 144]
	mov rdi, r14
	push rax
	push r10
	mov r15, r10
	push rbx
	call wrap_next_text_line
	add rsp, 32
	vmovsd xmm0, qword ptr [rbp - 64]
	mov ebx, dword ptr [rbp - 100]
	vaddsd xmm0, xmm0, qword ptr [rip + screen_stage_width]
	mov edi, ebx
	vmovsd qword ptr [rbp - 64], xmm0
	call get_row_top_position
	vaddsd xmm0, xmm0, qword ptr [rip + menu_stage_scale]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_2438d8]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_243b40]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 128], xmm0
	call get_theme_settings_block
	mov ecx, dword ptr [rax + 16]
	sub rsp, 8
	lea rdx, [rip + data_24b75c]
	push 23
	pop r9
	vmovsd xmm0, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 56]
	vmovsd xmm2, qword ptr [rbp - 48]
	vmovsd xmm3, qword ptr [rbp - 128]
	mov r8d, r12d
	mov r12d, ebx
	mov rdi, r14
	mov rsi, r13
	push r15
	call draw_text_shrunk_to_fit
	pop rax
	pop rcx
	movabs r13, 627065227408
.L1f2c8d:
	cmp dword ptr [rip + menu_widgets_data_31d670], 0
	je .L1f3276
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rip + menu_widgets_block_31d658]
	lea rdx, [rip + data_250b2d]
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	mov ebx, dword ptr [rbp - 68]
	cmp ebx, 59
	jne .L1f2ef5
	cmp dword ptr [r13 + 4], 0
	vmovsd xmm0, qword ptr [rip + long_2437a0]
	setne al
	cmp r12d, 2
	setge cl
	and cl, al
	vmovsd qword ptr [rbp - 128], xmm0
	cmp cl, 1
	jne .L1f2f02
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_244818]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 96], xmm0
	vmovsd xmm0, qword ptr [rip + menu_first_row_position]
	vmovsd qword ptr [rbp - 88], xmm0
	vmovsd xmm0, qword ptr [rip + menu_widgets_long_243d28]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 120], xmm0
	vcvtsi2sd xmm0, xmm15, r12d
	vmovsd qword ptr [rbp - 152], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd xmm0, qword ptr [rip + long_242e90]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 152]
	vfmsub231sd xmm0, xmm1, qword ptr [rbp - 56]
	vmovsd qword ptr [rbp - 112], xmm0
	vmovsd xmm0, qword ptr [rip + long_243560]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 64], xmm0
	mov edi, dword ptr [rip + menu_page_number]
	call get_page_row_count
	vmovsd xmm0, qword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rbp - 112]
	mov r14d, eax
	vaddsd xmm0, xmm0, xmm0
	vucomisd xmm2, xmm0
	seta dl
	sub r14d, r12d
	setg cl
	and cl, dl
	cmp cl, 1
	jne .L1f2f02
	vmovsd xmm2, qword ptr [rbp - 96]
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	mov dword ptr [rbp - 140], eax
	mov dword ptr [rbp - 100], r12d
	vaddsd xmm2, xmm2, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 48], xmm2
	vmovsd xmm2, qword ptr [rbp - 120]
	vaddsd xmm2, xmm2, qword ptr [rbp - 88]
	vmovsd qword ptr [rbp - 136], xmm2
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 56], xmm0
	push 20
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm1, qword ptr [rip + long_2430e0]
	vmovsd xmm0, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 80]
	lea rbx, [rip + menu_widgets_block_31d658]
	mov edx, eax
	mov rsi, rbx
	call set_line_style
	vmovsd xmm2, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 136]
	vsubsd xmm0, xmm1, xmm2
	vmovsd qword ptr [rbp - 96], xmm0
	vaddsd xmm0, xmm1, qword ptr [rbp - 112]
	vmovsd xmm1, qword ptr [rbp - 48]
	vsubsd xmm3, xmm1, xmm2
	vaddsd xmm1, xmm1, xmm2
	vaddsd xmm0, xmm2, xmm0
	vmovsd qword ptr [rbp - 88], xmm3
	vmovsd qword ptr [rbp - 120], xmm1
	vmovsd qword ptr [rbp - 160], xmm0
	push -1
	pop r15
	vmovsd xmm2, qword ptr [rip + long_242880]
	lea r13, [rbp - 960]
	push 3
	pop r12
.L1f2e63:
	cmp r15d, 2
	jge .L1f328b
	vmovsd xmm0, qword ptr [rbp - 96]
	test r15d, r15d
	js .L1f2e7f
	vmovsd xmm0, qword ptr [rbp - 160]
.L1f2e7f:
	vmovsd xmm1, qword ptr [rbp - 88]
	vmovsd xmm3, qword ptr [rbp - 48]
	vmovsd xmm4, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 80]
	mov rsi, rbx
	mov rdx, r13
	mov ecx, r12d
	vmovsd qword ptr [rbp - 56], xmm2
	vmovsd qword ptr [rbp - 960], xmm1
	vmovsd qword ptr [rbp - 952], xmm0
	vmovsd qword ptr [rbp - 944], xmm3
	vmovsd xmm3, qword ptr [rbp - 120]
	vfmadd213sd xmm4, xmm2, xmm0
	vmovsd qword ptr [rbp - 936], xmm4
	vmovsd qword ptr [rbp - 928], xmm3
	vmovsd qword ptr [rbp - 920], xmm0
	call trace_polygon
	vmovsd xmm2, qword ptr [rbp - 56]
	add r15d, 2
	vaddsd xmm2, xmm2, qword ptr [rip + long_242ad0]
	jmp .L1f2e63
.L1f2ef5:
	vmovsd xmm0, qword ptr [rip + long_243918]
	vmovsd qword ptr [rbp - 128], xmm0
.L1f2f02:
	cmp ebx, 61
	push 37
	pop rax
	push 25
	pop rcx
	cmove ecx, eax
	mov dword ptr [rbp - 96], ecx
	cmp ebx, 57
	jne .L1f2f23
	vmovsd xmm0, qword ptr [rip + long_243568]
	vmovsd qword ptr [rbp - 128], xmm0
.L1f2f23:
	mov ecx, dword ptr [rbp - 68]
	mov eax, r12d
	vxorpd xmm0, xmm0, xmm0
	xor r15d, r15d
	sar eax, 31
	vmovsd qword ptr [rbp - 56], xmm0
	andn r14d, eax, r12d
	or ecx, 4
	mov dword ptr [rbp - 120], ecx
.L1f2f43:
	cmp r14d, r15d
	je .L1f3276
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + menu_scroll_top_index]
	lea rdx, [rbp - 1152]
	lea rcx, [rbp - 960]
	add esi, r15d
	call get_menu_row
	test eax, eax
	je .L1f325c
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	vmovsd xmm1, qword ptr [rip + menu_first_row_position]
	cmp dword ptr [rbp - 68], 57
	mov edi, r15d
	vfmadd231sd xmm1, xmm0, qword ptr [rbp - 56]
	sete bl
	vmovsd qword ptr [rbp - 64], xmm0
	vmovsd qword ptr [rbp - 48], xmm1
	call get_style_offset
	vmovsd xmm1, qword ptr [rbp - 48]
	vsubsd xmm0, xmm1, xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + list_scroll_animation_offset]
	vmovsd xmm1, qword ptr [rbp - 64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xdc,0x06,0x05,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xc5,0x06,0x05,0x00
.endif
	vmovsd qword ptr [rbp - 64], xmm0
	mov r12d, dword ptr [rip + menu_scroll_top_index]
	mov r13d, dword ptr [rip + selected_menu_row]
	mov al, byte ptr [rbp - 1152]
	add r12d, r15d
	cmp al, 6
	sete cl
	and cl, bl
	cmp cl, 1
	jne .L1f30ad
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	mov edi, r15d
	vaddsd xmm0, xmm0, qword ptr [rip + menu_side_padding]
	vmovsd qword ptr [rbp - 48], xmm0
	call get_row_label_object
	mov rdi, qword ptr [rbp - 80]
	mov rsi, rax
	lea rdx, [rip + aTextwidth]
	call get_flash_number_member
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_243ee0]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rip + menu_right_edge]
	vucomisd xmm1, xmm0
	jbe .L1f30a7
	push 8
	pop rdi
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd qword ptr [rbp - 88], xmm1
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rbp - 88]
	mov ebx, eax
	vsubsd xmm0, xmm0, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 88], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovapd xmm4, xmm0
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rbp - 64]
	vmovsd xmm3, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rip + menu_widgets_block_31d658]
	mov edx, ebx
	call draw_filled_rect
.L1f30a7:
	mov al, byte ptr [rbp - 1152]
.L1f30ad:
	cmp al, 1
	jne .L1f325c
	mov ebx, r14d
	mov r14d, dword ptr [rbp - 68]
	cmp r14d, 59
	push 37
	pop rax
	mov edi, eax
	cmovne edi, dword ptr [rbp - 96]
	cmp r12d, r13d
	cmovne edi, eax
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rip + menu_right_edge]
	mov r12d, eax
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 48]
	vsubsd xmm5, xmm1, xmm0
	vmovsd xmm1, qword ptr [rbp - 128]
	vmulsd xmm6, xmm1, qword ptr [rip + data_2cb650]
	cmp r14d, 59
	jne .L1f3134
	vmovsd xmm0, qword ptr [rip + long_2446f8]
	vmovsd qword ptr [rbp - 48], xmm5
	vmovsd qword ptr [rbp - 88], xmm6
	call scale_to_screen_pixels
	vmovsd xmm5, qword ptr [rbp - 48]
	vmovsd xmm6, qword ptr [rbp - 88]
	vsubsd xmm5, xmm5, xmm0
	jmp .L1f31b2
.L1f3134:
	cmp dword ptr [rbp - 120], 61
	jne .L1f31b2
	vmovapd xmm0, xmm5
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xc9,0xb9,0x05,0x61,0x00,0x05,0x00
.else
	.byte 0xc4,0xe2,0xc9,0xb9,0x05,0x4a,0x00,0x05,0x00
.endif
	vmovsd xmm2, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rip + menu_widgets_block_31d658]
	mov edx, r12d
	lea rcx, [rbp - 560]
	vsubsd xmm1, xmm2, xmm6
	vmovsd qword ptr [rbp - 560], xmm0
	vmovsd qword ptr [rbp - 552], xmm1
	vmovsd qword ptr [rbp - 544], xmm5
	vmovsd qword ptr [rbp - 536], xmm2
	vmovsd qword ptr [rbp - 528], xmm0
	vaddsd xmm0, xmm2, xmm6
	vmovsd qword ptr [rbp - 520], xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	push 3
	pop r8
	call fill_polygon
	mov r14d, ebx
	jmp .L1f325c
.L1f31b2:
	vmulsd xmm0, xmm6, qword ptr [rip + long_244848]
	vmovsd xmm4, qword ptr [rbp - 64]
	vsubsd xmm1, xmm5, xmm6
	mov rdi, qword ptr [rbp - 80]
	mov r14d, ebx
	lea rsi, [rip + menu_widgets_block_31d658]
	mov edx, r12d
	lea rcx, [rbp - 560]
	vsubsd xmm3, xmm4, xmm6
	vsubsd xmm2, xmm1, xmm0
	vsubsd xmm0, xmm5, xmm0
	vmovsd qword ptr [rbp - 560], xmm2
	vmovsd qword ptr [rbp - 552], xmm3
	vmovsd qword ptr [rbp - 544], xmm1
	vmovsd qword ptr [rbp - 536], xmm3
	vaddsd xmm3, xmm4, xmm6
	vmovsd qword ptr [rbp - 528], xmm5
	vmovsd qword ptr [rbp - 520], xmm4
	vmovsd qword ptr [rbp - 512], xmm1
	vmovsd qword ptr [rbp - 504], xmm3
	vmovsd qword ptr [rbp - 496], xmm2
	vmovsd qword ptr [rbp - 488], xmm3
	vmovsd qword ptr [rbp - 480], xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rbp - 472], xmm4
	push 6
	pop r8
	call fill_polygon
.L1f325c:
	vmovsd xmm0, qword ptr [rbp - 56]
	inc r15d
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rbp - 56], xmm0
	jmp .L1f2f43
.L1f3276:
	add rsp, 1112
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L1f328b:
	vmovsd xmm0, qword ptr [rip + long_2439f0]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 56], xmm0
	push 10
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm1, qword ptr [rip + long_244720]
	vmovsd xmm0, qword ptr [rbp - 56]
	mov r12, qword ptr [rbp - 80]
	lea r13, [rip + menu_widgets_block_31d658]
	mov edx, eax
	mov rsi, r13
	mov rdi, r12
	call set_line_style
	vmovsd xmm4, qword ptr [rbp - 64]
	vmovsd xmm0, qword ptr [rip + menu_widgets_long_243448]
	vmovsd xmm1, qword ptr [rbp - 136]
	vmovsd xmm3, qword ptr [rbp - 112]
	mov rdi, r12
	mov rsi, r13
	vfmadd213sd xmm0, xmm4, qword ptr [rbp - 48]
	vmulsd xmm2, xmm4, qword ptr [rip + long_243758]
	call add_round_rect_to_shape
	vxorpd xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov rdi, r12
	mov rsi, r13
	xor edx, edx
	call set_line_style
	push 28
	pop rbx
	mov edi, ebx
	call get_shifted_accent_color
	mov edi, ebx
	mov r15d, eax
	call get_theme_opacity
	vmovsd xmm1, qword ptr [rip + long_2436a0]
	vmovsd xmm3, qword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rbp - 136]
	vmovsd xmm4, qword ptr [rbp - 112]
	mov rdi, r12
	mov rsi, r13
	mov edx, r15d
	vfnmadd213sd xmm1, xmm3, qword ptr [rbp - 48]
	call draw_pill
	vmovsd xmm0, qword ptr [rbp - 112]
	vsubsd xmm0, xmm0, qword ptr [rbp - 64]
	vmovsd qword ptr [rbp - 56], xmm0
	vmulsd xmm0, xmm0, qword ptr [rbp - 152]
	vcvtsi2sd xmm1, xmm15, dword ptr [rbp - 140]
	vdivsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rbp - 96], xmm0
	push 11
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm4, qword ptr [rbp - 96]
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm3, qword ptr [rbp - 64]
	vmovsd xmm5, qword ptr [rip + long_2436a0]
	vmovsd xmm1, qword ptr [rbp - 48]
	mov rdi, r12
	mov rsi, r13
	mov edx, eax
	vfmadd213sd xmm5, xmm3, qword ptr [rbp - 136]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0x9e,0x02,0x05,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0x87,0x02,0x05,0x00
.endif
	vmulsd xmm3, xmm3, qword ptr [rip + long_243638]
	vsubsd xmm0, xmm0, xmm4
	vcvtsi2sd xmm2, xmm15, dword ptr [rip + menu_scroll_top_index]
	vmulsd xmm0, xmm0, xmm2
	vcvtsi2sd xmm2, xmm15, r14d
	vdivsd xmm0, xmm0, xmm2
	vaddsd xmm2, xmm5, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_pill
	mov ebx, dword ptr [rbp - 68]
	mov r12d, dword ptr [rbp - 100]
	jmp .L1f2f02
	.size draw_status_badges, . - draw_status_badges
.endif

// Draws list pages as cards with pictures, loading and unloading their images.
.ifndef FROM_C_draw_picture_grid
	.section .text.draw_picture_grid,"ax",@progbits
	.globl draw_picture_grid
	.type draw_picture_grid,@function
draw_picture_grid:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 520
	movabs r14, 627065227408
	mov r15, qword ptr [r14 - 144]
	test r15, r15
	je .L1f4368
	movabs rax, 3552864306453825095
	cmp qword ptr [r15], rax
	jne .L1f4368
	mov r13, rdi
	mov edi, dword ptr [rip + menu_page_number]
	mov eax, dword ptr [rip + menu_scroll_top_index]
	mov ebx, esi
	mov qword ptr [rbp - 224], rax
	mov dword ptr [rbp - 92], edi
	call get_visible_row_height_count
	vxorpd xmm0, xmm0, xmm0
	mov dword ptr [rbp - 60], eax
	mov qword ptr [rbp - 88], r15
	vmovupd ymmword ptr [rbp - 310], ymm0
	vmovupd ymmword ptr [rbp - 320], ymm0
	vmovupd ymmword ptr [rbp - 352], ymm0
	test ebx, ebx
	je .L1f34da
	vzeroupper
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f34e5
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	mov ebx, dword ptr [rbp - 60]
	jne .L1f34e8
	cmp dword ptr [r14 + 20], 0
	je .L1f34e8
	lea rax, [rip + clock_gettime_function]
	cmp qword ptr [rax], 0
	setne al
	mov dword ptr [rbp - 132], eax
	jmp .L1f34f2
.L1f34da:
	xor eax, eax
	push -1
	pop r14
	jmp .L1f3f75
.L1f34e5:
	mov ebx, dword ptr [rbp - 60]
.L1f34e8:
	mov dword ptr [rbp - 132], 0
.L1f34f2:
	call get_selected_theme_id
	mov edi, eax
	call is_grid_page_kind
	test eax, eax
	jne .L1f352a
	call get_selected_theme_id
	cmp eax, 34
	je .L1f352a
	call get_selected_theme_id
	mov edi, eax
	call is_picture_theme_index
	test eax, eax
	jne .L1f352a
	call get_selected_theme_id
	cmp eax, 50
	jne .L1f4427
.L1f352a:
	xor edi, edi
	call is_theme_effect_enabled
	test eax, eax
	jne .L1f3545
	push 1
	pop rdi
	call is_theme_effect_enabled
	test eax, eax
	je .L1f370e
.L1f3545:
	call is_new_menu_style_active
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	mov r14d, eax
	vmovsd qword ptr [rbp - 48], xmm0
	test eax, eax
	je .L1f3625
	call get_selected_theme_id
	vmovsd xmm0, qword ptr [rip + long_243228]
	vmovsd xmm1, qword ptr [rip + long_2440e8]
	cmp eax, 55
	je .L1f3580
	vmovapd xmm0, xmm1
.L1f3580:
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 48]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 48], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 80], xmm0
	call get_selected_theme_id
	vmovsd xmm1, qword ptr [rip + long_243228]
	cmp eax, 55
	je .L1f35d0
	vmovsd xmm1, qword ptr [rip + long_2440e8]
.L1f35d0:
	vmovsd xmm0, qword ptr [rbp - 48]
	vsubsd xmm0, xmm0, qword ptr [rbp - 80]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovaps xmm0, xmm1
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd qword ptr [rbp - 56], xmm1
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f3611
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f437a
.L1f3611:
	vmovsd xmm0, qword ptr [rip + menu_row_height]
.L1f3619:
	vmovsd xmm2, qword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rbp - 56]
	jmp .L1f363d
.L1f3625:
	vmovsd xmm2, qword ptr [rip + screen_stage_height]
	vmovsd xmm1, qword ptr [rip + data_2cb630]
	vmovsd xmm0, qword ptr [rip + menu_row_height]
.L1f363d:
	vmovsd xmm4, qword ptr [rip + menu_content_width]
	lea rdx, [r15 + 544]
	vaddsd xmm3, xmm0, xmm4
	push 1
	pop rsi
	vmovsd xmm0, qword ptr [rbp - 48]
	mov rdi, r13
	vmovsd qword ptr [rbp - 80], xmm2
	call draw_clip_mask
	lea rbx, [r15 + 592]
	test r14d, r14d
	je .L1f36d7
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f3688
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f438c
.L1f3688:
	vmovsd xmm0, qword ptr [rip + menu_first_row_position]
.L1f3690:
	vmovsd qword ptr [rbp - 56], xmm0
	call get_drawn_row_count
	vmovsd xmm1, qword ptr [rbp - 56]
	vcvtsi2sd xmm0, xmm15, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0xa4,0x7f,0x0d,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x3d,0x7b,0x0d,0x00
.endif
	vmovsd qword ptr [rbp - 56], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f36c8
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f43de
.L1f36c8:
	vmovsd xmm0, qword ptr [rip + menu_row_top_offset]
.L1f36d0:
	vaddsd xmm0, xmm0, qword ptr [rbp - 56]
	jmp .L1f36df
.L1f36d7:
	mov edi, dword ptr [rbp - 60]
	call get_row_top_position
.L1f36df:
	vmovsd xmm2, qword ptr [rbp - 80]
	vmovsd xmm4, qword ptr [rip + menu_content_width]
	vaddsd xmm3, xmm4, qword ptr [rip + menu_stage_scale]
	vsubsd xmm1, xmm0, xmm4
	push 4
	pop rsi
	vmovsd xmm0, qword ptr [rbp - 48]
	mov rdi, r13
	mov rdx, rbx
.L1f3706:
	call draw_clip_mask
	mov ebx, dword ptr [rbp - 60]
.L1f370e:
	lea rax, [r15 + 5032]
	lea rdx, [r15 + 496]
	lea rcx, [r15 + 1216]
	xor r15d, r15d
	xor r14d, r14d
	mov qword ptr [rbp - 104], r13
	mov dword ptr [rbp - 136], 0
	mov qword ptr [rbp - 200], rax
	mov qword ptr [rbp - 192], rdx
	mov qword ptr [rbp - 208], rcx
.L1f374c:
	mov edi, ebx
	push 19
	pop rsi
	call get_scrolling_row_count
	cdqe
	cmp r15, rax
	jge .L1f3f64
	mov edi, r15d
	mov esi, ebx
	call get_wrapped_row_index
	mov r12d, eax
	mov rax, qword ptr [rbp - 224]
	mov edi, dword ptr [rbp - 92]
	lea rdx, [rbp - 272]
	lea rcx, [rbp - 560]
	lea esi, [r12 + rax]
	mov dword ptr [rbp - 56], esi
	call get_menu_row
	test eax, eax
	je .L1f3f17
	vcvtsi2sd xmm1, xmm15, r12d
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	mov edi, r12d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x8d,0x7e,0x0d,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x26,0x7a,0x0d,0x00
.endif
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd qword ptr [rbp - 80], xmm1
	call get_style_offset
	vmovsd xmm1, qword ptr [rbp - 80]
	mov eax, r12d
	cmp r15, rax
	mov al, byte ptr [rbp - 272]
	cmove ebx, r15d
	vsubsd xmm0, xmm1, xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + list_scroll_animation_offset]
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm0, qword ptr [rbp - 48]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vmovsd qword ptr [rbp - 48], xmm0
	cmp al, 2
	jne .L1f386d
	call get_active_theme_id
	cmp eax, 33
	jne .L1f381a
	cmp qword ptr [rip + menu_bitmap_target], 0
	je .L1f381a
.L1f3812:
	mov ebx, dword ptr [rbp - 60]
	jmp .L1f3f17
.L1f381a:
	mov al, byte ptr [rbp - 272]
	cmp al, 2
	jne .L1f386d
	call get_selected_theme_id
	mov edi, eax
	call get_theme_style_flag
	test eax, eax
	je .L1f384b
	call get_row_slot_count
	cmp ebx, eax
	jge .L1f3867
	mov edi, ebx
	call get_row_flag_address
	cmp byte ptr [rax], -1
	jne .L1f3812
	jmp .L1f3867
.L1f384b:
	call get_selected_theme_id
	mov edi, eax
	call get_effective_theme_index
	movabs rcx, 2127950814132296589
	bt rcx, rax
	jae .L1f3812
.L1f3867:
	mov al, byte ptr [rbp - 272]
.L1f386d:
	mov ebx, dword ptr [rbp - 60]
	cmp al, 1
	jne .L1f38bf
	call get_selected_theme_id
	mov edi, eax
	call get_effective_theme_index
	movabs rcx, 2127950814132296589
	bt rcx, rax
	jae .L1f3f17
	call get_active_theme_id
	cmp eax, 12
	je .L1f3f17
	call get_active_theme_id
	mov edi, eax
	call is_grid_page_kind
	test eax, eax
	je .L1f38bf
	call is_new_menu_style_active
	test eax, eax
	je .L1f3f17
.L1f38bf:
	vmovsd xmm0, qword ptr [rbp - 48]
	movzx eax, byte ptr [rbp - 272]
	vaddsd xmm0, xmm0, qword ptr [rbp - 80]
	vmovsd qword ptr [rbp - 48], xmm0
	cmp eax, 1
	je .L1f3a8a
	cmp eax, 2
	jne .L1f3abc
	mov rax, qword ptr [rbp - 256]
	mov eax, dword ptr [rax]
	mov dword ptr [rbp - 80], eax
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f3d71
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	mov edi, dword ptr [rbp - 80]
	jne .L1f3d74
	imul rax, r15, 48
	mov rcx, qword ptr [rbp - 88]
	cmp dword ptr [rcx + rax + 2152], 0
	je .L1f3d74
	imul rax, r15, 104
	mov rcx, qword ptr [rbp - 200]
	bts r14d, r15d
	cmp dword ptr [rcx + rax + 24], 0
	lea r13, [rcx + rax]
	mov qword ptr [rbp - 152], r13
	je .L1f3b66
.L1f394c:
	cmp dword ptr [r13 + 72], 0
	lea rcx, [r13 + 48]
	jne .L1f397a
	mov rdi, qword ptr [rbp - 104]
	mov rsi, r13
	lea rdx, [rip + data_24ec6d]
	lea rcx, [r13 + 48]
	call get_flash_member
	lea rcx, [r13 + 48]
	test eax, eax
	je .L1f3d71
.L1f397a:
	mov qword ptr [rbp - 128], rcx
	push 34
	pop rdi
	call get_shifted_accent_color
	mov dword ptr [rbp - 140], eax
	or eax, 16777216
	mov rcx, r13
	cmp dword ptr [r13 + 96], eax
	je .L1f3c85
	mov rdi, qword ptr [rbp - 104]
	mov rsi, qword ptr [rbp - 128]
	lea rdx, [rip + data_250b2d]
	xor ecx, ecx
	xor r8d, r8d
	mov dword ptr [rbp - 180], eax
	call invoke_flash_method
	push 10
	pop rax
	mov r13d, eax
	mov ebx, eax
.L1f39c5:
	sub ebx, 1
	jb .L1f3bb5
	vcvtsi2sd xmm0, xmm15, eax
	vmulsd xmm1, xmm0, qword ptr [rip + long_243568]
	vmovsd xmm0, qword ptr [rip + menu_widgets_long_244380]
	mov edi, dword ptr [rbp - 140]
	mov esi, 16777215
	mov edx, r13d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0xb7,0xf0,0x04,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0xa0,0xf0,0x04,0x00
.endif
	vmovsd qword ptr [rbp - 216], xmm1
	vmovapd xmmword ptr [rbp - 176], xmm0
	vmovsd xmm0, qword ptr [rip + menu_widgets_long_2446b0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x16,0x0d,0x05,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0xff,0x0c,0x05,0x00
.endif
	vmovapd xmmword ptr [rbp - 368], xmm0
	call mix_colors
	vmovsd xmm0, qword ptr [rip + long_243370]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0x89,0xfc,0x04,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0x72,0xfc,0x04,0x00
.endif
	vmovapd xmm3, xmmword ptr [rbp - 176]
	vmovapd xmm4, xmmword ptr [rbp - 368]
	mov rdi, qword ptr [rbp - 104]
	mov rsi, qword ptr [rbp - 128]
	mov edx, eax
	vsubsd xmm1, xmm0, qword ptr [rbp - 216]
	vmulsd xmm0, xmm1, qword ptr [rip + long_2443e8]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0xee,0xf5,0x04,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0xd7,0xf5,0x04,0x00
.endif
	vxorpd xmm1, xmm3, xmm2
	vxorpd xmm2, xmm4, xmm2
	vaddsd xmm3, xmm3, xmm3
	vaddsd xmm4, xmm4, xmm4
	call draw_pill
	add r13d, 2
	mov eax, ebx
	jmp .L1f39c5
.L1f3a8a:
	mov eax, dword ptr [rbp - 56]
	cmp eax, dword ptr [rip + selected_menu_row]
	jne .L1f3ab2
	call get_selected_theme_id
	mov edi, eax
	call is_picture_grid_kind
	test eax, eax
	jne .L1f3f17
	cmp byte ptr [rbp - 272], 1
	jne .L1f3abc
.L1f3ab2:
	call get_active_theme_id
	cmp eax, 11
	jne .L1f3b38
.L1f3abc:
	cmp dword ptr [rbp - 92], 2
	jne .L1f3f17
	call get_theme_settings_block
	movsxd rcx, dword ptr [rip + open_picture_setting_index]
	mov edx, dword ptr [rbp - 56]
	cmp edx, dword ptr [rax + 4*rcx + 8]
	jne .L1f3f17
	call get_active_theme_id
	cmp eax, 53
	je .L1f3f17
	vmovsd xmm3, qword ptr [rip + data_2cb668]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm0, qword ptr [rip + menu_right_edge]
	vmovsd xmm2, qword ptr [rip + long_244720]
	mov rdi, qword ptr [rbp - 104]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0x89,0xf6,0x04,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0x72,0xf6,0x04,0x00
.endif
	vfnmadd231sd xmm0, xmm3, xmm2
	vmulsd xmm2, xmm3, xmm2
	push 57
	pop r13
	mov esi, r13d
	push 1
	pop rdx
	vmovapd xmm3, xmm2
	call place_glow_sprite
	jmp .L1f3edb
.L1f3b38:
	vmovsd xmm3, qword ptr [rip + data_2cb668]
	vmovsd xmm0, qword ptr [rip + menu_right_edge]
	vmovsd xmm1, qword ptr [rbp - 48]
	lea r13d, [r15 + 38]
	vmulsd xmm2, xmm3, qword ptr [rip + long_2436a0]
	vsubsd xmm0, xmm0, xmm2
	vsubsd xmm1, xmm1, xmm2
	jmp .L1f3ec7
.L1f3b66:
	mov rsi, r13
	mov r13, qword ptr [rbp - 104]
	lea rdx, [rip + aFlashDisplaySh]
	mov rdi, r13
	call create_flash_object
	test eax, eax
	je .L1f3d71
	mov rdi, r13
	mov r13, qword ptr [rbp - 152]
	mov rsi, qword ptr [rbp - 192]
	lea rdx, [rip + aAddchild]
	mov rcx, r13
	push 1
	pop r8
	call invoke_flash_method
	test eax, eax
	jne .L1f394c
	jmp .L1f3d71
.L1f3bb5:
	mov ebx, dword ptr [rbp - 140]
	mov esi, 16777215
	mov edi, ebx
	push 45
	pop rdx
	call mix_colors
	vmovsd xmm0, qword ptr [rip + long_2430f8]
	vmovsd xmm1, qword ptr [rip + long_244550]
	vmovsd xmm2, qword ptr [rip + long_244828]
	vmovsd xmm3, qword ptr [rip + long_243c88]
	vmovsd xmm4, qword ptr [rip + long_242ab0]
	mov rdi, qword ptr [rbp - 104]
	mov rsi, qword ptr [rbp - 128]
	mov edx, eax
	call draw_pill
	mov edi, ebx
	mov esi, 16777215
	push 77
	pop rdx
	call mix_colors
	mov dword ptr [rbp - 176], eax
	push 22
	pop rax
	mov ebx, eax
	push 44
	pop rax
	mov r13d, eax
.L1f3c21:
	cmp ebx, 14
	je .L1f3c72
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0x92,0xfa,0x04,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0x7b,0xfa,0x04,0x00
.endif
	vcvtsi2sd xmm0, xmm15, ebx
	lea eax, [rbx - 12]
	mov rdi, qword ptr [rbp - 104]
	mov rsi, qword ptr [rbp - 128]
	mov edx, dword ptr [rbp - 176]
	vcvtsi2sd xmm2, xmm15, eax
	lea eax, [r13 - 24]
	vcvtsi2sd xmm4, xmm15, eax
	vxorpd xmm1, xmm0, xmm3
	vxorpd xmm2, xmm2, xmm3
	vcvtsi2sd xmm3, xmm15, r13d
	vmovsd xmm0, qword ptr [rip + long_2442f8]
	call draw_pill
	add r13d, -4
	add ebx, -2
	jmp .L1f3c21
.L1f3c72:
	mov rcx, qword ptr [rbp - 152]
	mov eax, dword ptr [rbp - 180]
	mov ebx, dword ptr [rbp - 60]
	mov dword ptr [rcx + 96], eax
.L1f3c85:
	vmovsd xmm0, qword ptr [rip + long_244308]
	mov r13, qword ptr [rbp - 104]
	mov rsi, rcx
	lea rdx, [rip + data_248a8d]
	vmulsd xmm1, xmm0, qword ptr [rip + data_2cb668]
	vmovsd xmm0, qword ptr [rip + menu_right_edge]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xcc,0xf6,0x04,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xb5,0xf6,0x04,0x00
.endif
	mov rdi, r13
	vmovapd xmmword ptr [rbp - 128], xmm1
	vmovq r8, xmm0
	push 5
	pop rcx
	call set_flash_property
	vmovq xmm0, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 152]
	mov rdi, r13
	lea rdx, [rip + data_2476bd]
	vmovq r8, xmm0
	push 5
	pop rcx
	call set_flash_property
	vmovsd xmm1, qword ptr [rip + long_244730]
	vmovapd xmm0, xmmword ptr [rbp - 128]
	mov rdi, r13
	mov r13, qword ptr [rbp - 152]
	lea rdx, [rip + aScalex]
	mov rsi, r13
	vdivsd xmm0, xmm0, xmm1
	vmovq r8, xmm0
	push 5
	pop rcx
	call set_flash_property
	vmovsd xmm1, qword ptr [rip + data_2cb650]
	vmovapd xmm3, xmmword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 104]
	mov rsi, r13
	lea rdx, [rip + aScaley]
	vmulsd xmm2, xmm1, qword ptr [rip + long_2436a0]
	vdivsd xmm1, xmm1, qword ptr [rip + menu_widgets_long_242820]
	vmulsd xmm0, xmm3, qword ptr [rip + menu_widgets_long_243d30]
	vcmpltsd xmm0, xmm2, xmm0
	vblendvpd xmm0, xmm3, xmm1, xmm0
	vdivsd xmm0, xmm0, qword ptr [rip + long_244730]
	vmovq r8, xmm0
	push 5
	pop rcx
	call set_flash_property
.L1f3d71:
	mov edi, dword ptr [rbp - 80]
.L1f3d74:
	cmp byte ptr [rbp - 132], 0
	je .L1f3e41
	mov rax, qword ptr [rbp - 88]
	cmp byte ptr [rax + r15 + 4787], 0
	je .L1f3e41
	cmp byte ptr [rax + r15 + 4768], 0
	je .L1f3e41
	imul r13, r15, 40
	mov rbx, qword ptr [rbp - 104]
	lea rax, [rip + grid_item_records]
	add r13, rax
	test edi, edi
	push 10
	pop rax
	mov ecx, dword ptr [rip + grid_item_count]
	cmove eax, edi
	bt ecx, r15d
	mov rcx, qword ptr [rbp - 256]
	jae .L1f3df9
	cmp qword ptr [r13], rcx
	jne .L1f3df9
	mov edx, dword ptr [rbp - 92]
	cmp dword ptr [r13 + 8], edx
	jne .L1f3df9
	mov edx, dword ptr [rbp - 56]
	cmp dword ptr [r13 + 12], edx
	jne .L1f3df9
	mov edx, dword ptr [rbp - 56]
	cmp edx, dword ptr [rip + selected_menu_row]
	je .L1f3dfd
	cmp dword ptr [r13 + 20], eax
	je .L1f3dfd
.L1f3df9:
	mov dword ptr [r13 + 16], eax
.L1f3dfd:
	push 1
	pop rdx
	mov esi, dword ptr [rbp - 136]
	mov r8d, dword ptr [rbp - 92]
	mov qword ptr [r13], rcx
	shlx edx, edx, r15d
	bts esi, r15d
	mov dword ptr [r13 + 8], r8d
	mov dword ptr [rbp - 136], esi
	mov esi, dword ptr [rbp - 56]
	mov dword ptr [r13 + 12], esi
	mov dword ptr [r13 + 20], eax
	cmp dword ptr [r13 + 16], eax
	jne .L1f3f1f
	not edx
	mov ebx, dword ptr [rbp - 60]
	and dword ptr [rip + grid_visible_item_bits], edx
.L1f3e41:
	bt r14d, r15d
	jae .L1f3e6c
	test edi, edi
	je .L1f3e55
	mov edi, r12d
	call get_row_fade_alpha
	jmp .L1f3e59
.L1f3e55:
	vxorpd xmm0, xmm0, xmm0
.L1f3e59:
	mov rdi, qword ptr [rbp - 104]
	mov rsi, qword ptr [rbp - 88]
	mov edx, r15d
	call set_layer_alpha
	mov edi, dword ptr [rbp - 80]
.L1f3e6c:
	test edi, edi
	push 19
	pop rax
	vmovsd xmm0, qword ptr [rip + data_2cb668]
	cmovne edi, eax
	add edi, r15d
	mov r13d, edi
	vmovsd qword ptr [rbp - 80], xmm0
	call get_active_theme_id
	xor ecx, ecx
	cmp eax, 19
	vmovsd xmm3, qword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rbp - 48]
	lea rax, [rip + menu_widgets_data_241af0]
	vmovsd xmm0, qword ptr [rip + menu_right_edge]
	sete cl
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0x42,0xff,0x04,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0x2b,0xff,0x04,0x00
.endif
	vmulsd xmm2, xmm3, qword ptr [rax + 8*rcx]
	vmulsd xmm3, xmm3, qword ptr [rip + long_2430e0]
	vsubsd xmm0, xmm0, xmm2
.L1f3ec7:
	mov rdi, qword ptr [rbp - 104]
	mov esi, r13d
	push 1
	pop rdx
	call place_glow_sprite
	test r13d, r13d
	js .L1f3f17
.L1f3edb:
	mov eax, r13d
	mov edi, r12d
	imul rbx, rax, 48
	add rbx, qword ptr [rbp - 208]
	mov byte ptr [rbp + rax - 352], 1
	call get_row_fade_alpha
	mov rsi, rbx
	mov ebx, dword ptr [rbp - 60]
	mov rdi, qword ptr [rbp - 104]
	vmovq r8, xmm0
	lea rdx, [rip + aAlpha]
	push 5
	pop rcx
	call set_flash_property
.L1f3f17:
	inc r15
	jmp .L1f374c
.L1f3f1f:
	vmovsd xmm0, qword ptr [rbp - 48]
	or dword ptr [rip + grid_visible_item_bits], edx
	mov edi, r12d
	vmovsd qword ptr [r13 + 24], xmm0
	call get_row_fade_alpha
	mov rsi, qword ptr [rbp - 88]
	mov rdi, rbx
	mov edx, r15d
	vmovsd qword ptr [r13 + 32], xmm0
	call draw_fading_glow_pair
	mov al, 1
	mov byte ptr [rbp + r15 - 333], al
	mov byte ptr [rbp + r15 - 352], al
	jmp .L1f3812
.L1f3f64:
	mov r15, qword ptr [rbp - 88]
	mov eax, dword ptr [rbp - 136]
	mov r13, qword ptr [rbp - 104]
	not r14d
.L1f3f75:
	mov dword ptr [rip + grid_item_count], eax
	and dword ptr [rip + grid_visible_item_bits], eax
	and r14d, dword ptr [r15 + 7008]
.L1f3f88:
	test r14d, r14d
	je .L1f3fab
	tzcnt edx, r14d
	vxorpd xmm0, xmm0, xmm0
	mov rdi, r13
	mov rsi, r15
	vzeroupper
	call set_layer_alpha
	blsr r14d, r14d
	jmp .L1f3f88
.L1f3fab:
	cmp dword ptr [rip + custom_station_id], 0
	jne .L1f3fd6
	cmp dword ptr [rip + second_custom_station_id], 0
	jne .L1f3fd6
	cmp dword ptr [rip + is_custom_radio_enabled], 0
	jne .L1f3fd6
	vzeroupper
	call has_free_loading_slot
	test eax, eax
	je .L1f45f6
.L1f3fd6:
	vzeroupper
	call is_art_slot_available
	mov r14d, eax
.L1f3fe1:
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	vxorpd xmm1, xmm1, xmm1
	mov rax, qword ptr [rip + screen_stage_width]
	xor edi, edi
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x41,0x76,0x0d,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0xda,0x71,0x0d,0x00
.endif
	mov qword ptr [rbp - 80], rax
	vmovsd qword ptr [rbp - 48], xmm1
	call get_style_offset
	vmovsd xmm1, qword ptr [rbp - 48]
	cmp dword ptr [r15 + 4928], 1196247363
	vsubsd xmm0, xmm1, xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + list_scroll_animation_offset]
	vmovsd qword ptr [rbp - 48], xmm0
	je .L1f4053
	mov rax, qword ptr [rbp - 88]
	lea r15, [rax + 4928]
	push 104
	pop rdx
	mov rdi, r15
	xor esi, esi
	call memset
	mov dword ptr [r15], 1196247363
	mov r15, qword ptr [rbp - 88]
.L1f4053:
	mov al, byte ptr [rip + menu_widgets_byte_31d6bd]
	mov rbx, r13
	xor al, 1
	and al, r14b
	cmp al, 1
	jne .L1f40ec
	test byte ptr [r15 + 4932], 1
	je .L1f40ec
	cmp dword ptr [r15 + 5008], 0
	je .L1f40ec
	mov rcx, qword ptr [rbp - 88]
	mov rax, qword ptr [rbp - 88]
	mov dl, 1
	lea r8, [rip + aImg01936745588]
	mov byte ptr [rip + menu_widgets_byte_31d6bd], dl
	mov byte ptr [rcx + 4932], dl
	mov rcx, qword ptr [rbp - 88]
	lea r15, [rax + 4984]
	lea rdx, [rip + aUrl]
	lea r12, [rcx + 4936]
	push 6
	pop rcx
	mov rdi, rbx
	mov rsi, r12
	call set_flash_property
	lea rdx, [rip + data_25a855]
	push 1
	pop r8
	mov rsi, r15
	mov r15, qword ptr [rbp - 88]
	mov rdi, rbx
	mov rcx, r12
	call invoke_flash_method
	lea rdi, [rip + aCimgReloadInTh]
	xor eax, eax
	call write_log_line
.L1f40ec:
	mov r15b, byte ptr [r15 + 4932]
	mov ecx, r14d
	test r15b, r15b
	setne al
	xor cl, 1
	or cl, al
	jne .L1f41e4
	mov rax, qword ptr [GAME_A7DF5A0]
	xor r15d, r15d
	mov r12d, 0
	cmp rax, GAME_90F0C10
	je .L1f428e
	mov dword ptr [rbp - 92], r14d
	mov r14, qword ptr [rbp - 88]
	mov r13, rbx
	lea rcx, [rip + aImg01936745588]
	mov rdi, r13
	lea rax, [r14 + 4936]
	lea r12, [r14 + 4984]
	mov rsi, rax
	mov rdx, r12
	mov rbx, rax
	call create_picture_loader
	test eax, eax
	je .L1f41b7
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, r13
	mov rsi, r12
	xor r8d, r8d
	call set_flash_property
	movabs rsi, 627065227408
	lea rdx, [rip + aAddchild]
	add rsi, 1928
	push 1
	pop r15
	mov rdi, r13
	mov rcx, r12
	mov r8d, r15d
	call invoke_flash_method
	mov r14, qword ptr [rbp - 88]
	lea rdx, [rip + data_25a855]
	mov rdi, r13
	mov rsi, r12
	mov rcx, rbx
	mov r8d, r15d
	call invoke_flash_method
.L1f41b7:
	mov byte ptr [r14 + 4932], 1
	lea rdi, [rip + aCimgLoaderU]
	xor eax, eax
	mov rbx, r13
	mov esi, dword ptr [r14 + 5008]
	call write_log_line
	mov r15b, byte ptr [r14 + 4932]
	mov r14d, dword ptr [rbp - 92]
	jmp .L1f41e9
.L1f41e4:
	test r14b, r14b
	je .L1f41ef
.L1f41e9:
	test r15b, 2
	jne .L1f41f7
.L1f41ef:
	xor r12d, r12d
	jmp .L1f428e
.L1f41f7:
	mov dword ptr [rbp - 92], r14d
	mov r14, qword ptr [rbp - 88]
	lea rdx, [rip + data_248a8d]
	lea r15, [r14 + 4984]
	push 5
	pop r12
	mov r8, qword ptr [rbp - 80]
	mov rdi, rbx
	mov rsi, r15
	mov ecx, r12d
	call set_flash_property
	vmovq xmm0, qword ptr [rbp - 48]
	lea rdx, [rip + data_2476bd]
	mov rdi, rbx
	mov rsi, r15
	mov ecx, r12d
	vmovq r8, xmm0
	call set_flash_property
	lea rdx, [rip + aScalex]
	movabs r8, 4580160821035794432
	mov rdi, rbx
	mov rsi, r15
	mov ecx, r12d
	call set_flash_property
	lea rdx, [rip + aScaley]
	mov rdi, rbx
	mov rsi, r15
	mov ecx, r12d
	movabs r8, 4580160821035794432
	call set_flash_property
	mov r15b, byte ptr [r14 + 4932]
	mov r14d, dword ptr [rbp - 92]
	mov r12b, 1
.L1f428e:
	test r15b, 4
	sete al
	test r15b, 2
	je .L1f42e1
	xor al, r12b
	jne .L1f42e1
	mov r13d, r14d
	mov r14, qword ptr [rbp - 88]
	movzx r15d, r12b
	lea rdx, [rip + data_25812e]
	lea rsi, [r14 + 4984]
	push 2
	pop rcx
	mov rdi, rbx
	mov r8, r15
	call set_flash_property
	mov al, byte ptr [r14 + 4932]
	shl r15b, 2
	and al, -5
	or r15b, al
	mov byte ptr [r14 + 4932], r15b
	mov r14d, r13d
.L1f42e1:
	mov r13, rbx
	mov byte ptr [rip + is_preview_panel_requested], r12b
	test r15b, 2
	je .L1f4329
	mov rsi, qword ptr [rbp - 88]
	movabs rax, 4581421828931458171
	movabs r8, 4607182418800017408
	lea rdx, [rip + aAlpha]
	add rsi, 4984
	test r14b, r14b
	cmovne r8, rax
	push 5
	pop rcx
	mov rdi, r13
	call set_flash_property
.L1f4329:
	test r14b, r14b
	je .L1f4335
	mov byte ptr [rip + is_preview_panel_requested], 0
.L1f4335:
	xor ebx, ebx
.L1f4337:
	cmp rbx, 74
	je .L1f4368
	cmp byte ptr [rbp + rbx - 352], 0
	jne .L1f4363
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	vxorpd xmm3, xmm3, xmm3
	mov rdi, r13
	mov esi, ebx
	xor edx, edx
	call place_glow_sprite
.L1f4363:
	inc rbx
	jmp .L1f4337
.L1f4368:
	add rsp, 520
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1f437a:
	vmovsd xmm0, qword ptr [rip + long_242ac0]
	call scale_to_screen_pixels
	jmp .L1f3619
.L1f438c:
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f43a3
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f45fe
.L1f43a3:
	vmovsd xmm0, qword ptr [rip + menu_top_position]
.L1f43ab:
	vmovsd qword ptr [rbp - 56], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f43c7
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f4634
.L1f43c7:
	call get_active_theme_id
	cmp eax, 48
	jne .L1f43e7
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	jmp .L1f4641
.L1f43de:
	vxorpd xmm0, xmm0, xmm0
	jmp .L1f36d0
.L1f43e7:
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rip + menu_header_height]
	cmp eax, 51
	jne .L1f4641
	vmovsd qword ptr [rbp - 128], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 128]
	vsubsd xmm1, xmm1, xmm0
	vmovsd qword ptr [rbp - 128], xmm1
	vmovsd xmm0, qword ptr [rbp - 128]
	jmp .L1f4641
.L1f4427:
	vmovsd xmm0, qword ptr [rip + menu_row_height]
	vmulsd xmm0, xmm0, qword ptr [rip + long_243050]
	vmovsd qword ptr [rbp - 80], xmm0
	call get_selected_theme_id
	vmovsd xmm1, qword ptr [rbp - 80]
	mov ebx, eax
	mov rax, r14
	mov r14b, 1
	cmp dword ptr [rax - 8], 0
	jne .L1f447b
	cmp ebx, 48
	ja .L1f492e
	mov eax, ebx
	movabs rcx, 281479271677953
	bt rcx, rax
	jae .L1f492e
.L1f4473:
	xor r14d, r14d
.L1f4476:
	vmovsd xmm1, qword ptr [rbp - 80]
.L1f447b:
	vmulsd xmm0, xmm1, qword ptr [rip + menu_widgets_long_242f60]
	vmulsd xmm2, xmm1, qword ptr [rip + long_2442c0]
	xor ebx, ebx
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd qword ptr [rbp - 128], xmm2
.L1f4497:
	test rbx, rbx
	je .L1f44bd
	cmp rbx, 2
	je .L1f4510
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vaddsd xmm0, xmm0, qword ptr [rip + screen_stage_height]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x35,0xee,0x04,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x1e,0xee,0x04,0x00
.endif
	jmp .L1f44c5
.L1f44bd:
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
.L1f44c5:
	xor edi, edi
	vmovsd qword ptr [rbp - 48], xmm0
	call is_theme_effect_enabled
	vmovsd xmm1, qword ptr [rip + data_2cb630]
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rbp - 56]
	vmovsd xmm3, qword ptr [rbp - 128]
	test eax, eax
	lea esi, [rbx + 70]
	mov rdi, r13
	sete al
	and al, r14b
	movzx edx, al
	call place_glow_sprite
	vmovsd xmm1, qword ptr [rbp - 80]
	mov byte ptr [rbp + rbx - 282], 1
	inc rbx
	jmp .L1f4497
.L1f4510:
	call is_new_menu_style_active
	test eax, eax
	je .L1f464b
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f4534
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f464b
.L1f4534:
	xor edi, edi
	call is_picture_feature_enabled
	lea rbx, [r15 + 544]
	test eax, eax
	je .L1f4652
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 48], xmm0
	call get_selected_theme_id
	vmovsd xmm0, qword ptr [rip + long_243228]
	vmovsd xmm1, qword ptr [rip + long_2440e8]
	cmp eax, 55
	je .L1f4575
	vmovapd xmm0, xmm1
.L1f4575:
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 48]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 80], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd qword ptr [rbp - 48], xmm1
	call get_selected_theme_id
	vmovsd xmm0, qword ptr [rip + long_243228]
	cmp eax, 55
	je .L1f45d2
	vmovsd xmm0, qword ptr [rip + long_2440e8]
.L1f45d2:
	vmovsd xmm1, qword ptr [rbp - 80]
	vsubsd xmm1, xmm1, qword ptr [rbp - 56]
	vmovsd qword ptr [rbp - 80], xmm1
	call scale_to_screen_pixels
	vmovaps xmm2, xmm0
	vmovsd xmm0, qword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rbp - 48]
	jmp .L1f466a
.L1f45f6:
	xor r14d, r14d
	jmp .L1f3fe1
.L1f45fe:
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rbp - 56], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f4622
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f491c
.L1f4622:
	vmovsd xmm0, qword ptr [rip + menu_row_height]
.L1f462a:
	vaddsd xmm0, xmm0, qword ptr [rbp - 56]
	jmp .L1f43ab
.L1f4634:
	vmovsd xmm0, qword ptr [rip + long_2436b8]
	call scale_to_screen_pixels
.L1f4641:
	vaddsd xmm0, xmm0, qword ptr [rbp - 56]
	jmp .L1f3690
.L1f464b:
	lea rbx, [r15 + 544]
.L1f4652:
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd xmm1, qword ptr [rip + data_2cb630]
	vmovsd xmm2, qword ptr [rip + screen_stage_height]
.L1f466a:
	vmovsd xmm4, qword ptr [rip + menu_content_width]
	vaddsd xmm3, xmm4, qword ptr [rip + menu_row_height]
	push 1
	pop rsi
	mov rdi, r13
	mov rdx, rbx
	call draw_clip_mask
	mov edi, dword ptr [rbp - 60]
	call get_row_top_position
	vmovsd xmm3, qword ptr [rip + menu_stage_scale]
	vmovaps xmm1, xmm0
	vmovsd qword ptr [rbp - 48], xmm0
	vaddsd xmm2, xmm3, xmm3
	vmovapd xmmword ptr [rbp - 80], xmm2
	test r14b, r14b
	je .L1f4722
	movabs r14, 627065227408
	xor ebx, ebx
	mov edx, 0
	cmp dword ptr [r14], 0
	je .L1f46e7
	push 1
	pop rdi
	vmovsd qword ptr [rbp - 56], xmm3
	call is_theme_effect_enabled
	vmovsd xmm3, qword ptr [rbp - 56]
	vmovapd xmm2, xmmword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rbp - 48]
	mov edx, eax
	xor edx, 1
.L1f46e7:
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vaddsd xmm0, xmm0, qword ptr [rip + screen_stage_height]
	vsubsd xmm0, xmm0, xmm2
	push 72
	pop rsi
	mov rdi, r13
	call place_glow_sprite
	mov byte ptr [rbp - 280], 1
	cmp dword ptr [r14], 0
	je .L1f474c
	push 1
	pop rdi
	call is_theme_effect_enabled
	mov ebx, eax
	xor ebx, 1
	jmp .L1f474c
.L1f4722:
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vaddsd xmm0, xmm0, qword ptr [rip + screen_stage_height]
	vsubsd xmm0, xmm0, xmm2
	push 72
	pop rsi
	mov rdi, r13
	xor edx, edx
	xor ebx, ebx
	call place_glow_sprite
	mov byte ptr [rbp - 280], 1
.L1f474c:
	vmovapd xmm2, xmmword ptr [rbp - 80]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0x67,0xef,0x04,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0x50,0xef,0x04,0x00
.endif
	vmovsd xmm3, qword ptr [rip + menu_stage_scale]
	vaddsd xmm0, xmm2, qword ptr [rip + screen_stage_width]
	vxorpd xmm2, xmm2, xmm1
	push 73
	pop rsi
	vmovsd xmm1, qword ptr [rbp - 48]
	mov rdi, r13
	mov edx, ebx
	call place_glow_sprite
	mov byte ptr [rbp - 279], 1
	call is_new_menu_style_active
	test eax, eax
	je .L1f48da
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f47aa
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f48da
.L1f47aa:
	push 1
	pop rdi
	call is_picture_feature_enabled
	lea rbx, [r15 + 592]
	test eax, eax
	je .L1f48e1
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 48], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea r14, [rip + data_242090]
	sete cl
	vmovsd xmm0, qword ptr [r14 + 8*rcx]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 56], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 80], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f482c
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f495a
.L1f482c:
	vmovsd xmm0, qword ptr [rip + menu_first_row_position]
.L1f4834:
	vmovsd qword ptr [rbp - 128], xmm0
	vmovsd xmm0, qword ptr [rbp - 48]
	vsubsd xmm0, xmm0, qword ptr [rbp - 56]
	vmovsd qword ptr [rbp - 48], xmm0
	call get_drawn_row_count
	vmovsd xmm1, qword ptr [rbp - 128]
	vcvtsi2sd xmm0, xmm15, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0xf1,0x6d,0x0d,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x8a,0x69,0x0d,0x00
.endif
	vmovsd qword ptr [rbp - 56], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f487b
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f49ac
.L1f487b:
	vmovsd xmm0, qword ptr [rip + menu_row_top_offset]
.L1f4883:
	vaddsd xmm0, xmm0, qword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rip + menu_content_width]
	vsubsd xmm1, xmm1, qword ptr [rbp - 80]
	vmovsd qword ptr [rbp - 80], xmm2
	vsubsd xmm0, xmm0, xmm2
	vmovsd qword ptr [rbp - 48], xmm1
	vmovsd qword ptr [rbp - 56], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	sete cl
	vmovsd xmm0, qword ptr [r14 + 8*rcx]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 56]
	vmovsd xmm5, qword ptr [rbp - 48]
	vmovsd xmm4, qword ptr [rbp - 80]
	vmovapd xmm2, xmm0
	jmp .L1f4902
.L1f48da:
	lea rbx, [r15 + 592]
.L1f48e1:
	vmovsd xmm4, qword ptr [rip + menu_content_width]
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm5, qword ptr [rip + screen_stage_width]
	vmovsd xmm2, qword ptr [rip + screen_stage_height]
	vsubsd xmm1, xmm0, xmm4
.L1f4902:
	vaddsd xmm3, xmm4, qword ptr [rip + menu_stage_scale]
	push 4
	pop rsi
	mov rdi, r13
	mov rdx, rbx
	vmovaps xmm0, xmm5
	jmp .L1f3706
.L1f491c:
	vmovsd xmm0, qword ptr [rip + long_242ac0]
	call scale_to_screen_pixels
	jmp .L1f462a
.L1f492e:
	mov edi, ebx
	call is_theme_excluded
	test eax, eax
	jne .L1f4473
	movsxd rax, ebx
	lea rcx, [rip + data_2c0380]
	imul rax, rax, 36
	cmp word ptr [rax + rcx - 18], 0
	sete r14b
	jmp .L1f4476
.L1f495a:
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f4971
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f49fa
.L1f4971:
	vmovsd xmm0, qword ptr [rip + menu_top_position]
.L1f4979:
	vmovsd qword ptr [rbp - 128], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f4995
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f4a30
.L1f4995:
	call get_active_theme_id
	cmp eax, 48
	jne .L1f49b5
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	jmp .L1f4a3d
.L1f49ac:
	vxorpd xmm0, xmm0, xmm0
	jmp .L1f4883
.L1f49b5:
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rip + menu_header_height]
	cmp eax, 51
	jne .L1f4a3d
	vmovsd qword ptr [rbp - 176], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 176]
	vsubsd xmm1, xmm1, xmm0
	vmovsd qword ptr [rbp - 176], xmm1
	vmovsd xmm0, qword ptr [rbp - 176]
	jmp .L1f4a3d
.L1f49fa:
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rbp - 128], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1f4a1a
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1f4a47
.L1f4a1a:
	vmovsd xmm0, qword ptr [rip + menu_row_height]
.L1f4a22:
	vaddsd xmm0, xmm0, qword ptr [rbp - 128]
	mov r15, qword ptr [rbp - 88]
	jmp .L1f4979
.L1f4a30:
	vmovsd xmm0, qword ptr [rip + long_2436b8]
	call scale_to_screen_pixels
.L1f4a3d:
	vaddsd xmm0, xmm0, qword ptr [rbp - 128]
	jmp .L1f4834
.L1f4a47:
	vmovsd xmm0, qword ptr [rip + long_242ac0]
	call scale_to_screen_pixels
	jmp .L1f4a22
	.size draw_picture_grid, . - draw_picture_grid
.endif

// Picks which preview panel to draw for the current page kind.
.ifndef FROM_C_draw_preview_for_page_kind
	.section .text.draw_preview_for_page_kind,"ax",@progbits
	.globl draw_preview_for_page_kind
	.type draw_preview_for_page_kind,@function
draw_preview_for_page_kind:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	movabs r15, 627065227416
	call get_active_theme_id
	mov r14d, eax
	cmp eax, 54
	je .L1f4a85
	call get_active_theme_id
	cmp eax, 52
	jne .L1f4ad0
.L1f4a85:
	cmp dword ptr [r15 + 8032], 0
	je .L1f4aca
	push 1
	pop rsi
	mov rdi, rbx
	call draw_scrollbar
	mov edi, dword ptr [rip + menu_page_number]
	cmp r14d, 54
	lea rax, [rip + draw_alternate_side_panel]
	lea r12, [rip + draw_side_scroll_indicator]
	cmove r12, rax
	call get_visible_row_height_count
	lea rsi, [r15 + 8008]
	mov rdi, rbx
	mov edx, eax
	call r12
.L1f4aca:
	cmp r14d, 54
	je .L1f4ada
.L1f4ad0:
	call get_active_theme_id
	cmp eax, 15
	jne .L1f4af3
.L1f4ada:
	cmp dword ptr [r15], 0
	je .L1f4b06
.L1f4ae0:
	push 1
	pop rsi
	mov rdi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x1c,0x00,0x00,0x00
.L1f4af3:
	call get_active_theme_id
	cmp eax, 52
	jne .L1f4b06
	cmp dword ptr [rip + menu_page_number], 0
	je .L1f4ae0
.L1f4b06:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_preview_for_page_kind, . - draw_preview_for_page_kind
.endif

// Creates and draws the side preview panel with shapes and picture loaders.
.ifndef FROM_C_draw_preview_panel
	.section .text.draw_preview_panel,"ax",@progbits
	.globl draw_preview_panel
	.type draw_preview_panel,@function
draw_preview_panel:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 456
	mov dword ptr [rbp - 56], esi
	mov qword ptr [rbp - 72], rdi
	movabs rax, 627065227264
	cmp qword ptr [rax], 0
	je .L1f566d
	mov r12d, 40960
	add r12, qword ptr [rax]
	je .L1f566d
	movabs rbx, 3554272819386208082
	mov qword ptr [rbp - 144], r12
	cmp qword ptr [r12], rbx
	jne .L1f5473
	movabs rcx, 627065227264
	mov rax, qword ptr [r12 + 8]
	cmp rax, qword ptr [rcx + 2056]
	jne .L1f5473
	cmp dword ptr [r12 + 40], 0
	je .L1f566d
.L1f4b90:
	mov rbx, qword ptr [rbp - 72]
	mov r13d, dword ptr [rbp - 56]
	mov rdi, rbx
	mov esi, r13d
	call update_row_spinners
	vxorpd xmm0, xmm0, xmm0
	lea rsi, [r12 + 160]
	lea rdx, [rip + data_250b2d]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	vmovupd ymmword ptr [rbp - 304], ymm0
	and qword ptr [rbp - 274], 0
	mov qword ptr [rbp - 184], rsi
	vzeroupper
	call invoke_flash_method
	mov r14d, dword ptr [rip + menu_page_number]
	mov eax, dword ptr [rip + menu_scroll_top_index]
	mov r15d, 0
	mov dword ptr [rbp - 168], eax
	test r13d, r13d
	je .L1f4c0f
	cmp dword ptr [rip + is_flash_menu_ready], 0
	je .L1f4c0f
	mov edi, r14d
	call get_visible_row_height_count
	mov r15d, eax
.L1f4c0f:
	mov edi, r14d
	mov qword ptr [rbp - 80], r14
	call get_page_row_count
	mov dword ptr [rbp - 156], eax
	lea rdx, [r12 + 208]
	lea rcx, [r12 + 64]
	lea rax, [r12 + 5680]
	xor r14d, r14d
	mov dword ptr [rbp - 164], r15d
	mov qword ptr [rbp - 200], rax
	mov qword ptr [rbp - 208], rdx
	mov qword ptr [rbp - 216], rcx
.L1f4c55:
	mov edi, r15d
	push 19
	pop rsi
	call get_scrolling_row_count
	cmp r14d, eax
	jge .L1f5605
	mov edi, r14d
	mov esi, r15d
	call get_wrapped_row_index
	mov r15d, eax
	add r15d, dword ptr [rbp - 168]
	js .L1f50bb
	cmp r15d, dword ptr [rbp - 156]
	jge .L1f50bb
	mov r13d, eax
	mov dword ptr [rbp - 160], r14d
	call get_active_theme_id
	cmp eax, 15
	je .L1f4caf
	call get_active_theme_id
	cmp eax, 54
	jne .L1f4cbb
.L1f4caf:
	push 25
	pop rdi
	cmp r15d, dword ptr [rip + selected_menu_row]
	je .L1f4cbe
.L1f4cbb:
	push 38
	pop rdi
.L1f4cbe:
	call get_shifted_accent_color
	mov r12, qword ptr [rbp - 80]
	and dword ptr [rbp - 128], 0
	lea r14, [rbp - 264]
	mov esi, r15d
	lea rcx, [rbp - 496]
	mov dword ptr [rbp - 56], eax
	mov rdx, r14
	mov edi, r12d
	call get_menu_row
	mov dword ptr [rbp - 64], 0
	mov byte ptr [rbp - 41], 1
	test eax, eax
	je .L1f4d0c
	mov edi, r12d
	mov rsi, r14
	call is_row_using_toggle_art
	test eax, eax
	je .L1f518e
.L1f4d0c:
	mov eax, r15d
	xor edx, edx
	push 19
	pop rcx
	vmovsd xmm0, qword ptr [rip + long_242e60]
	div ecx
	mov dword ptr [rbp - 152], edx
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rip + data_2cb650]
	vmovsd qword ptr [rbp - 112], xmm0
	vmovsd qword ptr [rbp - 56], xmm1
	call get_active_theme_id
	vcvtsi2sd xmm1, xmm15, r13d
	vmovsd xmm0, qword ptr [rbp - 56]
	xor r14d, r14d
	cmp eax, 52
	mov edi, r13d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0xe4,0x68,0x0d,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x7d,0x64,0x0d,0x00
.endif
	sete r12b
	vmovsd qword ptr [rbp - 88], xmm1
	call get_style_offset
	vmovsd xmm1, qword ptr [rbp - 88]
	cmp dword ptr [rbp - 64], 4
	vsubsd xmm0, xmm1, xmm0
	vaddsd xmm2, xmm0, qword ptr [rip + list_scroll_animation_offset]
	vmovsd xmm0, qword ptr [rbp - 112]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vmovsd qword ptr [rbp - 136], xmm0
	jae .L1f4dc9
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 88], xmm2
	vmovsd qword ptr [rbp - 104], xmm0
	call get_active_theme_id
	cmp eax, 52
	jne .L1f4de3
	vmovsd xmm0, qword ptr [rip + long_243900]
	call scale_to_screen_pixels
	vmovsd xmm2, qword ptr [rbp - 88]
	jmp .L1f4e4c
.L1f4dc9:
	vmovsd xmm0, qword ptr [rip + long_2435c8]
	vmulsd xmm0, xmm0, qword ptr [rip + data_2cb668]
	vaddsd xmm0, xmm0, qword ptr [rip + menu_right_edge]
	jmp .L1f4e51
.L1f4de3:
	vmovsd xmm0, qword ptr [rip + menu_side_padding]
	vmovsd qword ptr [rbp - 96], xmm0
	vmovsd xmm0, qword ptr [rip + long_242e60]
	call scale_to_screen_pixels
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vmovsd qword ptr [rbp - 192], xmm0
	call get_selected_theme_id
	vxorpd xmm0, xmm0, xmm0
	cmp eax, 55
	jne .L1f4e36
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	vmovsd xmm2, qword ptr [rbp - 88]
	jne .L1f4e3b
	vmovsd xmm0, qword ptr [rip + long_2437c8]
	call scale_to_screen_pixels
.L1f4e36:
	vmovsd xmm2, qword ptr [rbp - 88]
.L1f4e3b:
	vmovsd xmm1, qword ptr [rbp - 192]
	vaddsd xmm1, xmm1, qword ptr [rbp - 96]
	vaddsd xmm0, xmm1, xmm0
.L1f4e4c:
	vaddsd xmm0, xmm0, qword ptr [rbp - 104]
.L1f4e51:
	vmovsd qword ptr [rbp - 96], xmm0
	mov r14b, r12b
	lea rax, [rip + data_242150]
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rbp - 136]
	vmulsd xmm0, xmm0, qword ptr [rax + 8*r14]
	vmaxsd xmm0, xmm1, xmm0
	vaddsd xmm0, xmm2, xmm0
	vmovsd qword ptr [rbp - 104], xmm0
	vsubsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rbp - 88], xmm0
	vmovsd qword ptr [rbp - 488], xmm0
	vmovsd xmm0, qword ptr [rbp - 112]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2437b0]
	vmovsd qword ptr [rbp - 480], xmm0
	vmovsd qword ptr [rbp - 472], xmm0
	call is_smooth_highlight_enabled
	test eax, eax
	je .L1f4ecf
	mov edi, r13d
	call get_row_fade_alpha
	mov r14, qword ptr [rbp - 144]
	mov r12, qword ptr [rbp - 184]
	jmp .L1f4f0a
.L1f4ecf:
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rip + long_243370]
	xor eax, 52
	or eax, dword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 144]
	mov r12, qword ptr [rbp - 184]
	jne .L1f4f0a
	xor eax, eax
	cmp r15d, dword ptr [rip + selected_menu_row]
	lea rcx, [rip + data_241d60]
	sete al
	vmovsd xmm0, qword ptr [rcx + 8*rax]
.L1f4f0a:
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd qword ptr [rbp - 464], xmm0
	call get_active_theme_id
	mov r15d, dword ptr [rbp - 64]
	xor eax, 48
	mov ecx, r15d
	xor ecx, 1
	or ecx, eax
	sete al
	and al, byte ptr [rbp - 41]
	cmp al, 1
	jne .L1f4fae
	cmp dword ptr [r14 + 184], 0
	je .L1f508e
	vmovsd xmm0, qword ptr [rbp - 96]
	vmovsd xmm2, qword ptr [rbp - 104]
	vmovsd xmm3, qword ptr [rbp - 112]
	mov edx, dword ptr [rbp - 148]
	mov rdi, rbx
	mov rsi, r12
	vsubsd xmm1, xmm0, qword ptr [rbp - 136]
	vmovsd xmm0, qword ptr [rbp - 56]
	call draw_colored_square_dot
	vmulsd xmm1, xmm0, qword ptr [rip + long_2436a0]
	vmovsd xmm2, qword ptr [rbp - 104]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2437b0]
	vmovsd qword ptr [rbp - 136], xmm1
	vsubsd xmm1, xmm2, xmm1
	vmovsd qword ptr [rbp - 488], xmm1
	vmovsd qword ptr [rbp - 472], xmm0
	vmovsd qword ptr [rbp - 480], xmm0
	jmp .L1f508e
.L1f4fae:
	cmp r15d, 2
	mov r15d, 0
	jne .L1f508a
	vmovsd xmm0, qword ptr [rbp - 112]
	xor r14d, r14d
	vmulsd xmm0, xmm0, qword ptr [rip + menu_widgets_long_242c18]
	vmovsd qword ptr [rbp - 112], xmm0
	vmovsd xmm0, qword ptr [rbp - 96]
	vsubsd xmm0, xmm0, qword ptr [rbp - 136]
	vmovsd qword ptr [rbp - 104], xmm0
.L1f4fe5:
	cmp r14, 14
	je .L1f508a
	cmp r14, 5
	ja .L1f5015
	lea rdx, [rip + menu_widgets_data_2c5c80]
	movzx esi, byte ptr [rdx + 4*r14]
	movzx eax, byte ptr [rdx + 4*r14 + 1]
	movzx ecx, byte ptr [rdx + 4*r14 + 2]
	movzx edi, byte ptr [rdx + 4*r14 + 3]
	jmp .L1f5038
.L1f5015:
	lea eax, [r14 - 6]
	lea ecx, [r14 - 10]
	cmp eax, 4
	cmovb ecx, eax
	push 44
	pop rax
	push 59
	pop rdx
	cmovae eax, edx
	imul ecx, ecx, 20
	lea edi, [rax + 10]
	lea esi, [rcx + 27]
	add ecx, 41
.L1f5038:
	mov edx, dword ptr [rbp - 172]
	vmovsd xmm4, qword ptr [rbp - 112]
	test r14, r14
	vcvtsi2sd xmm1, xmm15, esi
	vcvtsi2sd xmm2, xmm15, eax
	vfmadd213sd xmm1, xmm4, qword ptr [rbp - 104]
	vfmadd213sd xmm2, xmm4, qword ptr [rbp - 88]
	cmove edx, r15d
	sub ecx, esi
	sub edi, eax
	mov rsi, r12
	vcvtsi2sd xmm0, xmm15, ecx
	vmulsd xmm3, xmm4, xmm0
	vcvtsi2sd xmm0, xmm15, edi
	mov rdi, rbx
	vmulsd xmm4, xmm4, xmm0
	vmovsd xmm0, qword ptr [rbp - 56]
	call draw_filled_rect
	inc r14
	jmp .L1f4fe5
.L1f508a:
	mov r15d, dword ptr [rbp - 64]
.L1f508e:
	vmovsd xmm0, qword ptr [rbp - 96]
	vsubsd xmm0, xmm0, qword ptr [rbp - 136]
	vmovsd qword ptr [rbp - 496], xmm0
	test r15b, 1
	jne .L1f50ca
.L1f50a9:
	mov rbx, qword ptr [rbp - 72]
	mov r12, qword ptr [rbp - 144]
	mov r14d, dword ptr [rbp - 160]
.L1f50bb:
	mov r15d, dword ptr [rbp - 164]
	inc r14d
	jmp .L1f4c55
.L1f50ca:
	mov eax, dword ptr [rbp - 152]
	mov rcx, qword ptr [rbp - 200]
	xor r14d, r14d
	xor r12d, r12d
	imul rbx, rax, 96
	add rbx, qword ptr [rbp - 144]
	lea r15, [rcx + 8*rax]
	lea rax, [rbp + 2*rax - 304]
	mov qword ptr [rbp - 56], rax
.L1f50f8:
	cmp r14, 96
	je .L1f50a9
	mov r13d, dword ptr [rbp + 8*r12 - 128]
	test r13d, r13d
	je .L1f517e
	cmp dword ptr [rbx + r14 + 232], 0
	je .L1f517e
	cmp dword ptr [rbp - 64], 1
	mov edi, dword ptr [rbp + 8*r12 - 124]
	sete al
	cmp r14, 48
	sete cl
	and cl, al
	and cl, byte ptr [rbp - 41]
	movzx esi, cl
	call pack_color_argument
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 216]
	lea r10, [rbp - 496]
	lea rdx, [rbx + r14 + 208]
	lea rcx, [rbx + r14 + 3856]
	lea r8, [rbx + r14 + 2032]
	mov r9, r15
	push r10
	push rax
	push r13
	lea rax, [r15 + 152]
	push rax
	call update_tinted_picture
	add rsp, 32
	mov rcx, qword ptr [rbp - 56]
	mov byte ptr [rcx + r12], al
.L1f517e:
	inc r12
	add r14, 48
	add r15, 4
	jmp .L1f50f8
.L1f518e:
	mov r14d, dword ptr [rbp - 228]
	cmp r14d, 14630035
	jne .L1f51bc
	mov edi, r12d
	lea rsi, [rbp - 264]
	call is_row_with_color_preview
	test eax, eax
	jne .L1f4d0c
	mov r14d, dword ptr [rbp - 228]
.L1f51bc:
	mov r12b, byte ptr [rbp - 264]
	test r14d, r14d
	je .L1f51e6
	cmp r12b, 1
	jne .L1f51e6
	cmp byte ptr [rbp - 263], 105
	jne .L1f51e6
	cmp byte ptr [rip + is_preview_panel_requested], 0
	jne .L1f4d0c
	jmp .L1f51eb
.L1f51e6:
	test r14d, r14d
	je .L1f5228
.L1f51eb:
	movabs rax, 627065227264
	cmp dword ptr [rax + 152], 0
	je .L1f4d0c
	cmp r14d, 3625356968
	sete al
	test r12b, r12b
	sete cl
	test al, cl
	je .L1f5247
	mov ecx, dword ptr [rbp - 148]
	mov esi, dword ptr [rbp - 56]
	xor eax, eax
	push 2
	jmp .L1f5455
.L1f5228:
	mov rax, qword ptr [rbp - 80]
	cmp eax, 7
	jne .L1f52d0
	mov edi, r15d
	call get_animation_entry
	mov edx, 16777215
	jmp .L1f532d
.L1f5247:
	mov edi, r14d
	call find_hash_table_entry
	mov dword ptr [rbp - 64], 0
	test rax, rax
	je .L1f4d0c
	mov ecx, dword ptr [rax + 4]
	test ecx, ecx
	je .L1f4d0c
	mov eax, dword ptr [rax + 8]
	test eax, eax
	je .L1f5357
	mov rdx, qword ptr [rbp - 80]
	add edx, -126
	cmp edx, 2
	jb .L1f52a1
	mov rdx, qword ptr [rbp - 80]
	cmp edx, 27
	je .L1f53a7
	cmp edx, 51
	je .L1f5365
	cmp dword ptr [rbp - 80], 50
	jne .L1f53d5
.L1f52a1:
	xor edx, edx
	cmp r14d, 2533729099
	mov esi, 0
	mov dword ptr [rbp - 128], eax
	sete dl
	inc edx
	cmp r14d, 1330455290
	cmove edx, esi
	lea rsi, [rip + menu_widgets_data_2c5c68]
	mov esi, dword ptr [rsi + 4*rdx]
	jmp .L1f5449
.L1f52d0:
	cmp eax, 16
	sete al
	test r12b, r12b
	sete cl
	and cl, al
	cmp cl, 1
	jne .L1f4d0c
	call get_picture_shared_block
	movsxd rcx, dword ptr [rbp - 260]
	mov r14, rax
	imul rbx, rcx, 40
	mov edi, dword ptr [r14 + rbx + 20]
	call find_hash_table_entry
	test rax, rax
	je .L1f539e
	movzx ecx, byte ptr [r14 + rbx + 24]
	movzx esi, byte ptr [r14 + rbx + 25]
	movzx edx, byte ptr [r14 + rbx + 26]
	mov rbx, qword ptr [rbp - 72]
	shl ecx, 16
	shl esi, 8
	or esi, ecx
	or edx, esi
.L1f532d:
	mov ecx, dword ptr [rax + 4]
	test ecx, ecx
	je .L1f4d0c
	mov eax, dword ptr [rax + 8]
	mov esi, 16777215
	test eax, eax
	mov dword ptr [rbp - 128], eax
	mov dword ptr [rbp - 124], edx
	mov dword ptr [rbp - 120], ecx
	cmovne edx, esi
	mov esi, edx
	push 5
	jmp .L1f5455
.L1f5357:
	mov rdx, qword ptr [rbp - 80]
	cmp edx, 27
	je .L1f53a7
	cmp edx, 51
	jne .L1f53d5
.L1f5365:
	cmp r12b, 4
	mov esi, 14168122
	mov edx, 2136525
	mov r8d, 14168122
	mov edi, 8947848
	mov dword ptr [rbp - 128], eax
	cmove esi, edx
	cmp r14d, 3973728181
	cmovne esi, r8d
	cmp r14d, 2908479311
	cmove esi, edi
	jmp .L1f5449
.L1f539e:
	mov rbx, qword ptr [rbp - 72]
	jmp .L1f4d0c
.L1f53a7:
	cmp r14d, 3961557169
	je .L1f53b9
	cmp r14d, 2326320663
	jne .L1f53d5
.L1f53b9:
	and dword ptr [rbp - 128], 0
	cmp r14d, 2326320663
	mov esi, 14168122
	mov eax, 3983450
	cmove esi, eax
	xor eax, eax
	jmp .L1f5449
.L1f53d5:
	test r12b, r12b
	sete dl
	cmp byte ptr [rbp - 262], 19
	sete al
	cmp dword ptr [rbp - 260], -1
	sete sil
	and sil, al
	xor eax, eax
	test sil, dl
	je .L1f5401
	mov esi, 16753951
	jmp .L1f5449
.L1f5401:
	cmp r14d, 2326320663
	jne .L1f5411
	mov esi, 3983450
	jmp .L1f5449
.L1f5411:
	mov esi, r14d
	mov rdx, qword ptr [rbp - 80]
	xor edx, 233
	xor esi, 2334953135
	or esi, edx
	jne .L1f542f
	mov esi, 16765500
	jmp .L1f5449
.L1f542f:
	mov edi, dword ptr [rbp - 56]
	test r12b, r12b
	mov edx, 16762940
	mov esi, edi
	cmove esi, edx
	cmp r14d, 14630035
	cmovne esi, edi
.L1f5449:
	mov dword ptr [rbp - 124], 16777215
	mov dword ptr [rbp - 120], ecx
	push 1
.L1f5455:
	pop rdx
	test eax, eax
	mov dword ptr [rbp - 64], edx
	mov dword ptr [rbp - 172], esi
	mov dword ptr [rbp - 116], esi
	mov dword ptr [rbp - 148], ecx
	sete byte ptr [rbp - 41]
	jmp .L1f4d0c
.L1f5473:
	mov edx, 6024
	mov rdi, r12
	xor esi, esi
	call memset
	mov qword ptr [r12], rbx
	movabs rax, 627065227264
	lea r14, [r12 + 16]
	mov rax, qword ptr [rax + 2056]
	mov qword ptr [r12 + 8], rax
	push 16
	pop rbx
.L1f54a4:
	cmp rbx, 5680
	je .L1f54bc
	lea rdi, [r12 + rbx]
	call clear_flash_value
	add rbx, 48
	jmp .L1f54a4
.L1f54bc:
	mov rdi, qword ptr [rbp - 72]
	lea rdx, [rip + aFlashDisplaySp]
	mov r13d, GAME_CODE_214F9B0
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 64], r14
	call r13
	test al, al
	je .L1f566d
	movabs rax, 627065227264
	lea rdx, [rip + aAddchild]
	lea rsi, [rax + 2072]
	push 1
	pop r8
	mov r15, r12
	mov r12, qword ptr [rbp - 72]
	mov r14, qword ptr [rbp - 64]
	mov rdi, r12
	mov rcx, r14
	call invoke_flash_method
	lea rsi, [r15 + 64]
	lea rdx, [rip + aFlashNetUrlreq]
	mov rdi, r12
	call create_flash_object
	lea rsi, [r15 + 112]
	lea rdx, [rip + aFlashDisplaySh]
	mov rdi, r12
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	xor ebx, ebx
	call r13
	test al, al
	je .L1f5581
	lea r13, [r15 + 112]
	lea rcx, [r15 + 160]
	lea rdx, [rip + data_24ec6d]
	mov rdi, r12
	mov rsi, r13
	call get_flash_member
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r12
	mov rsi, r14
	mov rcx, r13
	call invoke_flash_method
.L1f5581:
	lea r14, [r15 + 208]
	mov r12, r15
	mov r15, qword ptr [rbp - 72]
	lea r13, [rip + aFlashDisplayLo]
.L1f5596:
	cmp ebx, 38
	je .L1f4b90
	mov eax, ebx
	mov ecx, ebx
	mov rdi, r15
	mov rdx, r13
	shr eax
	and ecx, 1
	imul rax, rax, 96
	imul r12, rcx, 48
	add rax, r14
	add r12, rax
	mov rsi, r12
	call create_flash_object
	test eax, eax
	je .L1f55fa
	mov rdi, r15
	mov rsi, r12
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	xor r8d, r8d
	call set_flash_property
	mov rsi, qword ptr [rbp - 64]
	mov rdi, r15
	lea rdx, [rip + aAddchild]
	mov rcx, r12
	push 1
	pop r8
	call invoke_flash_method
.L1f55fa:
	mov r12, qword ptr [rbp - 144]
	inc ebx
	jmp .L1f5596
.L1f5605:
	add r12, 5984
	xor ebx, ebx
	lea r14, [rip + data_25812e]
	push 2
	pop r15
.L1f5619:
	cmp ebx, 38
	je .L1f566d
	mov edx, ebx
	mov eax, ebx
	and edx, -2
	and eax, 1
	lea rcx, [r12 + rdx]
	lea rdx, [rbp + rdx - 304]
	mov dl, byte ptr [rax + rdx]
	cmp byte ptr [rax + rcx], dl
	je .L1f5669
	mov esi, ebx
	movzx r8d, dl
	mov rdi, qword ptr [rbp - 72]
	mov rdx, r14
	shr esi
	mov byte ptr [rcx + rax], r8b
	imul rcx, rsi, 96
	add rcx, qword ptr [rbp - 208]
	imul rsi, rax, 48
	add rsi, rcx
	mov ecx, r15d
	call set_flash_property
.L1f5669:
	inc ebx
	jmp .L1f5619
.L1f566d:
	add rsp, 456
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_preview_panel, . - draw_preview_panel
.endif

// Unsure: says whether a side panel should show on the start page for kind 51.
.ifndef FROM_C_is_start_panel_shown
	.section .text.is_start_panel_shown,"ax",@progbits
	.globl is_start_panel_shown
	.type is_start_panel_shown,@function
is_start_panel_shown:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call get_active_theme_id
	mov ecx, eax
	xor eax, eax
	cmp ecx, 51
	jne .L1fa303
	movabs rcx, 627065227404
	push 1
	pop rbx
	cmp dword ptr [rcx + 4], 0
	je .L1fa301
	cmp dword ptr [rcx], 0
	je .L1fa303
	cmp dword ptr [rip + menu_page_number], 0
	jne .L1fa303
	call is_new_menu_style_active
	mov ecx, eax
	mov eax, ebx
	test ecx, ecx
	jne .L1fa303
	mov ecx, dword ptr [rip + start_panel_state]
	xor eax, eax
	cmp ecx, 1
	setne al
	jmp .L1fa303
.L1fa301:
	mov eax, ebx
.L1fa303:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_start_panel_shown, . - is_start_panel_shown
.endif

// Unsure: says whether a side panel should show on the start page for kind 54.
.ifndef FROM_C_is_home_panel_shown
	.section .text.is_home_panel_shown,"ax",@progbits
	.globl is_home_panel_shown
	.type is_home_panel_shown,@function
is_home_panel_shown:
	push rbp
	mov rbp, rsp
	call get_active_theme_id
	mov ecx, eax
	xor eax, eax
	cmp ecx, 54
	jne .L1fa325
	cmp dword ptr [rip + menu_page_number], 0
	je .L1fa327
.L1fa325:
	pop rbp
	ret
.L1fa327:
	call is_new_menu_style_active
	mov ecx, eax
	push 1
	pop rax
	test ecx, ecx
	je .L1fa325
	movabs rcx, 627065227404
	cmp dword ptr [rcx + 4], 0
	je .L1fa325
	xor eax, eax
	cmp dword ptr [rcx], 0
	setne al
	jmp .L1fa325
	.size is_home_panel_shown, . - is_home_panel_shown
.endif

// Unsure: measures sample text to work out box height and space width for blanks.
.ifndef FROM_C_init_marquee_metrics
	.section .text.init_marquee_metrics,"ax",@progbits
	.globl init_marquee_metrics
	.type init_marquee_metrics,@function
init_marquee_metrics:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	and qword ptr [rdi + 24], 0
	mov r14, rdx
	mov r15, rsi
	mov rbx, rdi
	vmovsd qword ptr [rbp - 48], xmm0
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rbp - 48]
	vmulsd xmm0, xmm0, qword ptr [rip + long_242b90]
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	vmovaps xmmword ptr [rbp - 48], xmm0
	vmovlps qword ptr [rbx], xmm0
	vmovsd xmm0, qword ptr [rip + long_242890]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rip + long_243588]
	vminsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbx + 8], xmm0
	call get_active_theme_id
	xor ecx, ecx
	cmp eax, 52
	mov rdi, r15
	mov rsi, r14
	setne cl
	lea edx, [rcx + rcx + 36]
	lea rcx, [rip + aXX]
	call measure_text_width_1fcc18
	vmovsd qword ptr [rbp - 32], xmm0
	call get_active_theme_id
	xor ecx, ecx
	cmp eax, 52
	mov rdi, r15
	mov rsi, r14
	setne cl
	lea edx, [rcx + rcx + 36]
	lea rcx, [rip + aXx]
	call measure_text_width_1fcc18
	vmovsd xmm1, qword ptr [rbp - 32]
	vsubsd xmm0, xmm1, xmm0
	vdivsd xmm0, xmm0, qword ptr [rip + long_243560]
	vucomisd xmm0, qword ptr [rip + long_243370]
	ja .L1fc604
	call get_active_theme_id
	xor ecx, ecx
	cmp eax, 52
	setne cl
	lea eax, [rcx + rcx + 36]
	vcvtsi2sd xmm0, xmm15, eax
	vmulsd xmm0, xmm0, qword ptr [rip + long_2437a0]
.L1fc604:
	vmovsd qword ptr [rbp - 32], xmm0
	vmovsd qword ptr [rbx + 16], xmm0
	vmovsd xmm0, qword ptr [rip + long_243560]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	vdivsd xmm0, xmm0, qword ptr [rbp - 32]
	vcvttsd2si eax, xmm0
	inc eax
	mov dword ptr [rbx + 24], eax
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size init_marquee_metrics, . - init_marquee_metrics
.endif

// Composes the description text of an option's choices or its number range.
.ifndef FROM_C_build_option_help_values
	.section .text.build_option_help_values,"ax",@progbits
	.globl build_option_help_values
	.type build_option_help_values,@function
build_option_help_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	and dword ptr [rbp - 44], 0
	mov byte ptr [rdi], 0
	mov r14, rdx
	mov rbx, rsi
	mov r15, rdi
	movzx eax, byte ptr [rdx]
	cmp eax, 1
	je .L1fdb63
	cmp eax, 4
	je .L1fda96
	cmp eax, 2
	jne .L1fdc3f
	lea rdi, [rip + aOff_0]
	call translate_text
	mov rdx, qword ptr [r14 + 16]
	xor ecx, ecx
	lea r12, [rbp - 44]
	mov rdi, r15
	mov rsi, rbx
	mov r8, r12
	cmp dword ptr [rdx], 0
	mov rdx, rax
	sete cl
	call append_list_item
	lea rdi, [rip + aOn_0]
	mov r15, rax
	call translate_text
	mov rdx, qword ptr [r14 + 16]
	xor ecx, ecx
	mov rdi, r15
	mov rsi, rbx
	mov r8, r12
	cmp dword ptr [rdx], 0
	mov rdx, rax
	setne cl
	call append_list_item
	jmp .L1fdd51
.L1fda96:
	mov rax, qword ptr [r14 + 16]
	xor r12d, r12d
	mov eax, dword ptr [rax]
	mov qword ptr [rbp - 72], rbx
	mov qword ptr [rbp - 56], r15
	mov qword ptr [rbp - 80], rax
	test eax, eax
	js .L1fdab7
	cmp eax, dword ptr [r14 + 28]
	cmovle r12d, eax
.L1fdab7:
	push 90
	pop r15
	xor ebx, ebx
.L1fdabd:
	mov r13, r12
	sub r12, 1
	jb .L1fdb0b
	mov rax, qword ptr [r14 + 40]
	mov rdi, qword ptr [rax + 8*r12]
	test rdi, rdi
	je .L1fdadd
	call translate_text
	mov rdi, rax
	jmp .L1fdadf
.L1fdadd:
	xor edi, edi
.L1fdadf:
	call get_string_length
	sub r15d, eax
	add r15d, -2
	test r15d, r15d
	jg .L1fdabd
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 72]
	lea rdx, [rip + text_2656a1]
	call append_plain_text
	mov ebx, r13d
	mov qword ptr [rbp - 56], rax
.L1fdb0b:
	mov r15, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 56]
	xor eax, eax
	lea r12, [rbp - 44]
.L1fdb19:
	cmp dword ptr [r14 + 28], ebx
	jl .L1fdd51
	cmp eax, 63
	jg .L1fdd51
	mov rcx, qword ptr [r14 + 40]
	mov rdi, qword ptr [rcx + 8*rbx]
	test rdi, rdi
	je .L1fdb5e
	call translate_text
	xor ecx, ecx
	cmp qword ptr [rbp - 80], rbx
	mov rdi, r13
	mov rsi, r15
	mov rdx, rax
	mov r8, r12
	sete cl
	call append_list_item
	mov r13, rax
	mov eax, dword ptr [rbp - 44]
.L1fdb5e:
	inc rbx
	jmp .L1fdb19
.L1fdb63:
	mov edi, dword ptr [rip + menu_page_number]
	lea rdx, [rbp - 60]
	lea rcx, [rbp - 48]
	mov rsi, r14
	call get_choice_range
	test eax, eax
	je .L1fdc3c
	mov r12d, dword ptr [rbp - 60]
	cmp r12d, dword ptr [rbp - 48]
	je .L1fdd51
	lea rdi, [rip + menu_widgets_data_24a6ee]
	call translate_text
	mov rdi, r15
	mov rsi, rbx
	mov rdx, rax
	call append_plain_text
	lea r15, [rip + data_265711]
	mov rdi, rax
	mov rsi, rbx
	mov rdx, r15
	call append_plain_text
	lea r14, [rbp - 88]
	mov esi, r12d
	mov r13, rax
	mov rdi, r14
	call format_hex_color
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r14
	call append_plain_text
	lea rdx, [rip + data_2656b9]
	mov rdi, rax
	mov rsi, rbx
	call append_plain_text
	lea rdi, [rip + menu_widgets_data_259166]
	mov r12, rax
	call translate_text
	mov rdi, r12
	mov rsi, rbx
	mov rdx, rax
	call append_plain_text
	mov rdi, rax
	mov rsi, rbx
	mov rdx, r15
	call append_plain_text
	mov esi, dword ptr [rbp - 48]
	mov rdi, r14
	mov r15, rax
	call format_hex_color
	mov rdi, r15
	mov rsi, rbx
	mov rdx, r14
	call append_plain_text
	jmp .L1fdd51
.L1fdc3c:
	mov al, byte ptr [r14]
.L1fdc3f:
	cmp al, 3
	jne .L1fdd00
	lea rcx, [rip + vehicle_paint_color_setting]
	cmp qword ptr [r14 + 16], rcx
	je .L1fdd00
	mov edx, dword ptr [r14 + 24]
	movzx ecx, byte ptr [r14 + 3]
	mov rdi, r15
	mov rsi, rbx
	call append_formatted_number
	lea rdx, [rip + menu_widgets_text_2656a6]
	mov rdi, rax
	mov rsi, rbx
	call append_plain_text
	mov edx, dword ptr [r14 + 28]
	movzx ecx, byte ptr [r14 + 3]
	mov rdi, rax
	mov rsi, rbx
	call append_formatted_number
	cmp dword ptr [r14 + 32], 0
	jle .L1fdd51
	lea rdx, [rip + data_2656b9]
	mov rdi, rax
	mov rsi, rbx
	call append_plain_text
	lea rdi, [rip + aStep_0]
	mov r15, rax
	call translate_text
	mov rdi, r15
	mov rsi, rbx
	mov rdx, rax
	call append_plain_text
	lea rdx, [rip + data_265711]
	mov rdi, rax
	mov rsi, rbx
	call append_plain_text
	mov edx, dword ptr [r14 + 32]
	movzx ecx, byte ptr [r14 + 3]
	mov rdi, rax
	mov rsi, rbx
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp append_formatted_number
.L1fdd00:
	mov rdi, qword ptr [r14 + 40]
	test rdi, rdi
	je .L1fdd10
	cmp qword ptr [r14 + 16], 0
	je .L1fdd60
.L1fdd10:
	cmp al, 1
	jne .L1fdd51
	movzx r14d, byte ptr [r14 + 1]
	mov edi, r14d
	call does_page_have_static_rows
	test eax, eax
	je .L1fdd51
	mov edi, r14d
	call get_page_row_count
	and dword ptr [rsp], 0
	lea rcx, [rbp - 44]
	mov qword ptr [rsp + 8], rcx
	push -1
	pop r9
	mov rdi, r15
	mov rsi, rbx
	mov edx, r14d
	xor ecx, ecx
	mov r8d, eax
	call append_page_row_names
.L1fdd51:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1fdd60:
	call translate_text
	mov rdi, rax
	call is_real_label
	test eax, eax
	je .L1fdd96
	mov rdi, qword ptr [r14 + 40]
	call translate_text
	mov rdi, r15
	mov rsi, rbx
	mov rdx, rax
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp append_plain_text
.L1fdd96:
	mov al, byte ptr [r14]
	jmp .L1fdd10
	.size build_option_help_values, . - build_option_help_values
.endif

// Cuts the next line that fits from a long description.
.ifndef FROM_C_wrap_next_text_line
	.section .text.wrap_next_text_line,"ax",@progbits
	.globl wrap_next_text_line
	.type wrap_next_text_line,@function
wrap_next_text_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rax, qword ptr [rbp + 32]
	mov r12, qword ptr [rbp + 24]
	mov r14, qword ptr [rcx]
	mov qword ptr [rbp - 64], r8
	mov dword ptr [rbp - 52], edx
	mov qword ptr [rbp - 88], rsi
	mov qword ptr [rbp - 80], rdi
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 104], rax
.L1fddd1:
	mov r13, r14
	inc r14
	cmp byte ptr [r13], 32
	je .L1fddd1
	test r9d, r9d
	lea rax, [rip + data_25fea8]
	lea rcx, [rip + data_265828]
	mov r15, r13
	mov dword ptr [rbp - 48], r9d
	cmovne rcx, rax
	xor ebx, ebx
	mov qword ptr [rbp - 112], rcx
.L1fde00:
	cmp rbx, 150
	je .L1fde17
	cmp byte ptr [r15], 0
	je .L1fde17
	inc rbx
	inc r15
	jmp .L1fde00
.L1fde17:
	vmovsd qword ptr [rbp - 96], xmm0
.L1fde1c:
	cmp byte ptr [r15], 0
	je .L1fde38
	mov rdi, r13
	mov esi, ebx
	call is_bad_line_cut
	test eax, eax
	je .L1fde38
	dec rbx
	dec r15
	jmp .L1fde1c
.L1fde38:
	mov rax, qword ptr [rbp - 72]
	mov byte ptr [r12], 0
	mov qword ptr [rax], r13
	test rbx, rbx
	je .L1fdf0d
	mov rdi, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 88]
	mov edx, dword ptr [rbp - 52]
	lea r9, [rip + data_265828]
	mov rcx, r13
	mov r8d, ebx
	call measure_text_without_marks
	vmovsd xmm2, qword ptr [rbp - 96]
	cmp byte ptr [r15], 0
	setne al
	vucomisd xmm0, xmm2
	seta cl
	or cl, al
	mov byte ptr [rbp - 41], cl
	je .L1fdf70
	mov r15d, dword ptr [rbp - 48]
	vucomisd xmm0, xmm2
	jbe .L1fdeaf
	vcvtsi2sd xmm1, xmm15, ebx
	vmulsd xmm1, xmm2, xmm1
	vdivsd xmm0, xmm1, xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + long_243ad8]
	vcvttsd2si eax, xmm0
	cmp eax, ebx
	cmovl ebx, eax
.L1fdeaf:
	mov eax, ebx
.L1fdeb1:
	test eax, eax
	jle .L1fdec7
	movzx ecx, byte ptr [r14 + rax - 1]
	test cl, -33
	je .L1fdedc
	dec rax
	jmp .L1fdeb1
.L1fdec5:
	dec ebx
.L1fdec7:
	cmp ebx, 2
	jl .L1fdf19
	mov rdi, r13
	mov esi, ebx
	call is_bad_line_cut
	test eax, eax
	je .L1fdee4
	jmp .L1fdec5
.L1fdedc:
	cmp rax, 1
	je .L1fdf14
	mov ebx, eax
.L1fdee4:
	mov rdi, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 88]
	mov edx, dword ptr [rbp - 52]
	mov r9, qword ptr [rbp - 112]
	mov rcx, r13
	mov r8d, ebx
	call measure_text_without_marks
	vmovsd xmm1, qword ptr [rbp - 96]
	vucomisd xmm1, xmm0
	jae .L1fdf19
	dec ebx
	jmp .L1fdeaf
.L1fdf0d:
	xor eax, eax
	jmp .L1fe092
.L1fdf14:
	push 1
	pop rax
	mov ebx, eax
.L1fdf19:
	lea eax, [rbx + rbx]
	push 3
	pop rcx
	cdq
	idiv ecx
	mov ecx, eax
	push 2
	pop rsi
	mov eax, ebx
	movsxd rcx, ecx
	cdq
	idiv esi
	movsxd rdx, ebx
	mov esi, ebx
	dec rdx
	cdqe
.L1fdf39:
	test r15d, r15d
	je .L1fdf50
	cmp rdx, rax
	jle .L1fdf70
	mov dil, byte ptr [r14 + rdx - 1]
	cmp dil, 1
	je .L1fdf70
	jmp .L1fdf5a
.L1fdf50:
	cmp rdx, rcx
	jle .L1fdf70
	mov dil, byte ptr [r14 + rdx - 1]
.L1fdf5a:
	cmp dil, 44
	jne .L1fdf67
	cmp byte ptr [r14 + rdx], 32
	je .L1fdf6e
.L1fdf67:
	dec esi
	dec rdx
	jmp .L1fdf39
.L1fdf6e:
	mov ebx, esi
.L1fdf70:
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [rax], 0
	je .L1fdfa6
	lea rsi, [rip + data_2651d9]
	mov rdi, r12
	call append_string
	mov rsi, qword ptr [rbp + 16]
	mov rdi, rax
	call append_string
	lea rsi, [rip + data_25e3e8]
	mov rdi, rax
	call append_string
	mov r12, rax
.L1fdfa6:
	add qword ptr [rbp - 104], -48
	movsxd rbx, ebx
	xor r15d, r15d
.L1fdfb1:
	cmp r15, rbx
	jge .L1fe02c
	cmp r12, qword ptr [rbp - 104]
	jae .L1fe02c
	movzx eax, byte ptr [r14 + r15 - 1]
	cmp eax, 2
	je .L1fe005
	cmp eax, 1
	jne .L1fe020
	mov rdi, r12
	lea rsi, [rip + data_2651d9]
	call append_string
	mov rsi, qword ptr [rbp + 16]
	mov rdi, rax
	call append_string
	mov rdi, rax
	lea rsi, [rip + data_25e3e8]
	call append_string
	mov rcx, qword ptr [rbp - 64]
	mov r12, rax
	mov dword ptr [rcx], 1
	jmp .L1fe027
.L1fe005:
	mov rdi, r12
	lea rsi, [rip + data_25e1b2]
	call append_string
	mov rcx, qword ptr [rbp - 64]
	mov r12, rax
	and dword ptr [rcx], 0
	jmp .L1fe027
.L1fe020:
	mov byte ptr [r12], al
	inc r12
.L1fe027:
	inc r15
	jmp .L1fdfb1
.L1fe02c:
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [rax], 0
	je .L1fe047
	lea rsi, [rip + data_25e1b2]
	mov rdi, r12
	call append_string
	mov r12, rax
.L1fe047:
	mov eax, dword ptr [rbp - 48]
	mov r14b, byte ptr [rbp - 41]
	test eax, eax
	mov ecx, r14d
	sete al
	xor cl, 1
	or cl, al
	jne .L1fe07d
	xor eax, eax
	cmp byte ptr [r13 + rbx - 1], 44
	lea rsi, [rip + data_25fea8]
	mov rdi, r12
	setne al
	add rsi, rax
	call append_string
	mov r12, rax
.L1fe07d:
	mov rax, qword ptr [rbp - 72]
	add r13, rbx
	mov byte ptr [r12], 0
	mov qword ptr [rax], r13
	movzx eax, r14b
	inc eax
.L1fe092:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size wrap_next_text_line, . - wrap_next_text_line
.endif

// Appends a comma separated item, optionally marked as highlighted.
.ifndef FROM_C_append_list_item
	.section .text.append_list_item,"ax",@progbits
	.globl append_list_item
	.type append_list_item,@function
append_list_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, dword ptr [r8]
	mov r14d, ecx
	mov r15, rdx
	mov rbx, rsi
	lea ecx, [rax + 1]
	mov dword ptr [r8], ecx
	test eax, eax
	je .L1fe202
	lea rdx, [rip + data_2656b9]
	mov rsi, rbx
	call append_plain_text
	mov rdi, rax
.L1fe202:
	test r14d, r14d
	lea rcx, [rbx - 2]
	setne al
	cmp rdi, rcx
	setb cl
	and cl, al
	cmp cl, 1
	jne .L1fe21f
	mov byte ptr [rdi], 1
	inc rdi
.L1fe21f:
	mov eax, r14d
	mov rsi, rbx
	mov rdx, r15
	sub rsi, rax
	call append_plain_text
	test r14d, r14d
	je .L1fe245
	dec rbx
	cmp rax, rbx
	jae .L1fe245
	mov word ptr [rax], 2
	inc rax
.L1fe245:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size append_list_item, . - append_list_item
.endif

// Formats a value and appends it to the text.
.ifndef FROM_C_append_formatted_number
	.section .text.append_formatted_number,"ax",@progbits
	.globl append_formatted_number
	.type append_formatted_number,@function
append_formatted_number:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	lea r15, [rbp - 48]
	mov rbx, rsi
	mov r14, rdi
	mov esi, edx
	mov edx, ecx
	mov rdi, r15
	call format_fixed_point
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r15
	call append_plain_text
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size append_formatted_number, . - append_formatted_number
.endif

// Appends the names of a page's selectable rows to a description.
.ifndef FROM_C_append_page_row_names
	.section .text.append_page_row_names,"ax",@progbits
	.globl append_page_row_names
	.type append_page_row_names,@function
append_page_row_names:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	mov rbx, qword ptr [rbp + 24]
	mov dword ptr [rbp - 52], r9d
	mov r15d, r8d
	mov r12d, ecx
	mov r13d, edx
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 48], rdi
	call get_thread_text_buffer
	lea r14, [rbp - 112]
	mov dword ptr [rax], 1
.L1fe46a:
	cmp r12d, r15d
	jge .L1fe4e8
	cmp dword ptr [rbx], 15
	jg .L1fe4f2
	mov edi, r13d
	mov esi, r12d
	mov rdx, r14
	lea rcx, [rbp - 304]
	call get_page_row
	test eax, eax
	je .L1fe4e3
	mov rdi, r14
	call is_option_selectable
	test eax, eax
	je .L1fe4e3
	cmp dword ptr [rbp + 16], 0
	je .L1fe4a5
	cmp byte ptr [rbp - 112], 1
	jne .L1fe4e3
.L1fe4a5:
	mov rdi, qword ptr [rbp - 104]
	call translate_text
	mov rdi, rax
	call is_real_label
	test eax, eax
	je .L1fe4e3
	mov rdi, qword ptr [rbp - 104]
	call translate_text
	xor ecx, ecx
	cmp dword ptr [rbp - 52], r12d
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 64]
	mov rdx, rax
	mov r8, rbx
	sete cl
	call append_list_item
	mov qword ptr [rbp - 48], rax
.L1fe4e3:
	inc r12d
	jmp .L1fe46a
.L1fe4e8:
	call get_thread_text_buffer
	and dword ptr [rax], 0
	jmp .L1fe50e
.L1fe4f2:
	call get_thread_text_buffer
	and dword ptr [rax], 0
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 64]
	lea rdx, [rip + menu_widgets_text_25fe7b]
	call append_plain_text
.L1fe50e:
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size append_page_row_names, . - append_page_row_names
.endif

// Removes highlight marks from a text and measures its width.
.ifndef FROM_C_measure_text_without_marks
	.section .text.measure_text_without_marks,"ax",@progbits
	.globl measure_text_without_marks
	.type measure_text_without_marks,@function
measure_text_without_marks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 168
	mov eax, r8d
	mov ebx, edx
	mov r15, rdi
	mov r14, rsi
	lea rdi, [rbp - 192]
	xor edx, edx
	sar eax, 31
	andn eax, eax, r8d
.L1fe585:
	cmp rax, rdx
	je .L1fe5a3
	mov sil, byte ptr [rcx + rdx]
	lea r8d, [rsi - 1]
	cmp r8b, 2
	jb .L1fe59e
	mov byte ptr [rdi], sil
	inc rdi
.L1fe59e:
	inc rdx
	jmp .L1fe585
.L1fe5a3:
	mov rsi, r9
	call append_string
	lea rcx, [rbp - 192]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	call measure_text_width_1fcc18
	add rsp, 168
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size measure_text_without_marks, . - measure_text_without_marks
.endif

// Draws twenty colour rectangles forming a gradient strip.
.ifndef FROM_C_draw_hue_gradient_strip
	.section .text.draw_hue_gradient_strip,"ax",@progbits
	.globl draw_hue_gradient_strip
	.type draw_hue_gradient_strip,@function
draw_hue_gradient_strip:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	vmovsd qword ptr [rbp - 40], xmm0
	mov rbx, rsi
	mov r14, rdi
	vxorpd xmm0, xmm0, xmm0
	xor r15d, r15d
	vmovsd qword ptr [rbp - 56], xmm2
	vmovsd qword ptr [rbp - 48], xmm1
.L204e04:
	cmp r15d, 15200
	je .L204e70
	vmovsd qword ptr [rbp - 32], xmm0
	mov edi, 12153243
	vmovsd xmm0, qword ptr [rbp - 32]
	vdivsd xmm0, xmm0, qword ptr [rip + long_244528]
	call blend_color_toward_accent
	vcvtsi2sd xmm0, xmm15, r15d
	vdivsd xmm1, xmm0, qword ptr [rip + long_2445e8]
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm2, qword ptr [rbp - 40]
	vmovsd xmm3, qword ptr [rip + long_2426d8]
	vmovsd xmm4, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, rbx
	mov edx, eax
	call draw_filled_rect
	vmovsd xmm0, qword ptr [rbp - 32]
	add r15d, 760
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	jmp .L204e04
.L204e70:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_hue_gradient_strip, . - draw_hue_gradient_strip
.endif

// Unsure: says whether a side panel object exists for page kind 54.
.ifndef FROM_C_is_side_panel_active
	.section .text.is_side_panel_active,"ax",@progbits
	.globl is_side_panel_active
	.type is_side_panel_active,@function
is_side_panel_active:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call get_active_theme_id
	xor ebx, ebx
	cmp eax, 54
	jne .L20cf6d
	movabs rax, 627065227400
	cmp dword ptr [rax], 0
	je .L20cf6d
	xor edi, edi
	xor ebx, ebx
	call is_picture_feature_enabled
	test eax, eax
	jne .L20cf6d
	xor ebx, ebx
	cmp qword ptr [rip + long_31c4c0], 0
	setne bl
.L20cf6d:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_side_panel_active, . - is_side_panel_active
.endif

// Builds and scrolls a formatted multi line text panel with images.
.ifndef FROM_C_draw_rich_text_panel
	.section .text.draw_rich_text_panel,"ax",@progbits
	.globl draw_rich_text_panel
	.type draw_rich_text_panel,@function
draw_rich_text_panel:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 376
	mov dword ptr [rbp - 48], esi
	mov r12, qword ptr [rip + menu_bitmap_object]
	mov r14, rdi
	lea rsi, [rbp - 216]
	mov r15d, dword ptr [rip + menu_page_number]
	lea rbx, [r12 + 8]
	mov edi, r15d
	call get_page_note_rows
	mov edi, r15d
	mov dword ptr [rbp - 80], eax
	mov dword ptr [rbp - 100], r15d
	call count_page_options
	mov dword ptr [rbp - 164], eax
	test r12, r12
	mov rcx, rbx
	cmove rcx, r12
	mov qword ptr [rbp - 136], rcx
	je .L210c43
	mov qword ptr [rbp - 64], r14
	movabs r14, 3554563060692173650
	movabs r15, 627065229320
	mov qword ptr [rbp - 88], r12
	cmp qword ptr [rbx], r14
	jne .L20fee9
	mov rax, qword ptr [r12 + 16]
	cmp rax, qword ptr [r15]
	jne .L20fee9
	cmp dword ptr [r12 + 96], 0
	jne .L2100ac
	jmp .L210c43
.L20fee9:
	mov edx, 4768
	mov rdi, rbx
	xor esi, esi
	call memset
	mov qword ptr [r12 + 8], r14
	mov rax, qword ptr [r15]
	lea r15, [r12 + 24]
	mov qword ptr [r12 + 16], rax
	push 24
	pop rbx
.L20ff0d:
	cmp rbx, 4536
	je .L20ff25
	lea rdi, [r12 + rbx]
	call clear_flash_value
	add rbx, 48
	jmp .L20ff0d
.L20ff25:
	mov r14, qword ptr [rbp - 64]
	lea rdx, [rip + aFlashDisplaySp]
	mov ebx, GAME_CODE_214F9B0
	mov rsi, r15
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov rdi, r14
	call rbx
	test al, al
	je .L210c43
	movabs rax, 627065229320
	lea rdx, [rip + aAddchild]
	lea rsi, [rax + 16]
	push 1
	pop r8
	mov rdi, r14
	mov rcx, r15
	mov r13, r15
	call invoke_flash_method
	lea rsi, [r12 + 120]
	lea rdx, [rip + aFlashGeomRecta]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rbx
	lea rsi, [r12 + 168]
	lea rdx, [rip + aFlashNetUrlreq]
	mov rdi, r14
	call create_flash_object
	mov rbx, qword ptr [rbp - 64]
	mov r12d, 216
	lea r14, [rip + aFlashDisplayLo]
.L20ffb5:
	cmp r12, 1656
	je .L21000f
	mov rax, qword ptr [rbp - 88]
	mov rdi, rbx
	mov rdx, r14
	lea r15, [rax + r12]
	mov rsi, r15
	call create_flash_object
	test eax, eax
	je .L210009
	mov rdi, rbx
	mov rsi, r15
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	xor r8d, r8d
	call set_flash_property
	mov rdi, rbx
	mov rsi, r13
	lea rdx, [rip + aAddchild]
	mov rcx, r15
	push 1
	pop r8
	call invoke_flash_method
.L210009:
	add r12, 48
	jmp .L20ffb5
.L21000f:
	mov rax, qword ptr [rbp - 136]
	mov r14, qword ptr [rbp - 64]
	mov rsi, r13
	lea r15, [rax + 64]
	movabs rax, 627065229320
	mov rdi, r14
	lea rcx, [rax + 160]
	mov rdx, r15
	call create_flash_text_field
	mov r12, qword ptr [rbp - 88]
	test eax, eax
	je .L210c43
	lea rdx, [rip + aMultiline]
	push 2
	pop rbx
	push 1
	pop r13
	mov rdi, r14
	mov rsi, r15
	mov ecx, ebx
	mov r8, r13
	call set_flash_property
	lea rdx, [rip + aWordwrap]
	mov rdi, r14
	mov rsi, r15
	mov ecx, ebx
	mov r8, r13
	call set_flash_property
	lea rdx, [rip + aSelectable]
	mov rdi, r14
	mov rsi, r15
	mov ecx, ebx
	xor r8d, r8d
	call set_flash_property
	lea rdx, [rip + data_25812e]
	mov rdi, r14
	mov rsi, r15
	mov ecx, ebx
	mov r8, r13
	call set_flash_property
.L2100ac:
	vmovsd xmm0, qword ptr [rip + menu_side_padding]
	vmovsd xmm2, qword ptr [rip + long_243380]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x15,0x5b,0xb5,0x0b,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x15,0xf4,0xb0,0x0b,0x00
.endif
	vaddsd xmm1, xmm0, qword ptr [rip + screen_stage_width]
	vmovsd xmm0, qword ptr [rip + long_243560]
	vmovsd qword ptr [rbp - 208], xmm1
	vmovsd qword ptr [rbp - 200], xmm2
	call scale_to_screen_pixels
	cmp dword ptr [rbp - 48], 0
	mov r15d, dword ptr [rbp - 80]
	mov edi, dword ptr [rbp - 100]
	vmovsd qword ptr [rbp - 112], xmm0
	sete al
	test r15d, r15d
	sete r14b
	or r14b, al
	jne .L210ad5
	mov eax, dword ptr [rip + menu_widgets_int_31c894]
	cmp eax, dword ptr [rip + game_native_call_count]
	jne .L210127
	cmp dword ptr [rip + menu_widgets_int_2cd2b8], edi
	je .L210ad5
.L210127:
	mov byte ptr [rbp - 49], r14b
	push 1
	pop r14
	mov eax, dword ptr [rip + game_native_call_count]
	mov dword ptr [rip + menu_widgets_int_2cd2b8], edi
	mov dword ptr [rip + menu_widgets_int_31c894], eax
	mov ebx, dword ptr [rip + is_video_theme_playing]
	call get_selected_theme_id
	mov edi, eax
	call get_effective_theme_index
	lea rcx, [r12 + 72]
	mov qword ptr [rbp - 120], rcx
	shlx rcx, r14, rax
	test ebx, ebx
	je .L210174
	mov edx, ecx
	and edx, 8210
	je .L210174
	push 3
	pop rdx
	jmp .L210196
.L210174:
	xor edx, edx
	cmp eax, 53
	movabs rax, 49258120787470239
	sete dl
	add edx, edx
	test rcx, rax
	push 2
	pop rax
	cmove edx, eax
	test ebx, ebx
	cmove edx, eax
.L210196:
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 120]
	call apply_text_filter
	mov rax, qword ptr [rbp - 216]
	xor ebx, ebx
	mov qword ptr [rbp - 144], rax
	cmp dword ptr [rip + is_flash_menu_ready], 0
	je .L2101d2
	movabs rax, 627065229320
	cmp dword ptr [rax - 1904], 0
	setne al
	jmp .L2101d4
.L2101d2:
	xor eax, eax
.L2101d4:
	mov r12, qword ptr [rip + menu_html_text_buffer]
	lea rcx, [r12 + 7104]
	mov qword ptr [rbp - 48], rcx
	mov ecx, r15d
	mov qword ptr [rbp - 152], rcx
	push -1
	pop rcx
	xor al, 1
	xor edx, edx
	mov dword ptr [rbp - 80], ecx
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 128], rax
.L210207:
	cmp rdx, qword ptr [rbp - 152]
	je .L2106cc
	mov rax, qword ptr [rbp - 144]
	mov qword ptr [rbp - 160], rdx
	mov rdi, qword ptr [rax + 8*rdx]
	test rdi, rdi
	je .L210235
	call translate_text
	mov r14, rax
	jmp .L210238
.L210235:
	xor r14d, r14d
.L210238:
	mov eax, dword ptr [rbp - 80]
	shl rax, 4
	mov qword ptr [rbp - 192], rax
.L210246:
	test r14, r14
	je .L2106bd
	movzx eax, byte ptr [r14]
	test eax, eax
	je .L2106bd
	cmp r12, qword ptr [rbp - 48]
	jae .L2106bd
	test ebx, ebx
	je .L2103c0
	lea r15, [r14 + 1]
	cmp al, 123
	mov r13d, 0
	cmove r13, r15
	jne .L2102ae
	mov rdx, r14
	not rdx
	add rdx, r13
	push 8
	pop rcx
.L21028b:
	movzx esi, byte ptr [r13]
	test esi, esi
	je .L210313
	cmp esi, 125
	je .L210322
	cmp rdx, 11
	jg .L210313
	dec rcx
	inc r13
	inc rdx
	jmp .L21028b
.L2102ae:
	cmp eax, 62
	je .L210372
	cmp eax, 38
	je .L21035a
	cmp eax, 60
	je .L210366
	cmp eax, 10
	jne .L210313
	mov rdi, r12
	lea rsi, [rip + data_25e280]
	call append_string
	xor ebx, ebx
	cmp dword ptr [rbp - 80], 0
	mov r12, rax
	mov r14, r15
	js .L210246
	mov eax, r12d
	sub eax, dword ptr [rip + menu_html_text_buffer]
	mov rcx, qword ptr [rip + long_31c898]
	mov rdx, qword ptr [rbp - 192]
	mov r14, r15
	mov word ptr [rcx + rdx + 2], ax
	jmp .L210246
.L210313:
	mov byte ptr [r12], al
	mov byte ptr [r12 + 1], 0
	inc r12
	jmp .L210384
.L210322:
	movzx eax, byte ptr [r15]
	cmp eax, 118
	je .L210391
	cmp eax, 97
	je .L210391
	cmp eax, 99
	je .L210415
	cmp eax, 115
	je .L210455
	cmp eax, 47
	jne .L21053b
	mov rdi, r12
	lea rsi, [rip + data_25e1b2]
	jmp .L210533
.L21035a:
	mov rdi, r12
	lea rsi, [rip + aAmp]
	jmp .L21037c
.L210366:
	mov rdi, r12
	lea rsi, [rip + aLt]
	jmp .L21037c
.L210372:
	mov rdi, r12
	lea rsi, [rip + data_25e3fe]
.L21037c:
	call append_string
	mov r12, rax
.L210384:
	mov r14, r15
.L210387:
	push 1
	pop rax
	mov ebx, eax
	jmp .L210246
.L210391:
	cmp rcx, 7
	jne .L210407
	mov rdi, r12
	lea rsi, [rip + data_2651d9]
	call append_string
	cmp byte ptr [r15], 118
	mov rbx, rax
	jne .L210500
	push 24
	pop rdi
	call get_shifted_accent_color
	jmp .L210517
.L2103c0:
	push 38
	pop rdi
	call get_shifted_accent_color
	mov dl, byte ptr [r14]
	mov cl, byte ptr [r14 + 1]
	mov rbx, qword ptr [rbp - 96]
	mov r13d, eax
	cmp cl, 32
	jne .L2104a9
	movzx ecx, dl
	xor r15d, r15d
	cmp ecx, 35
	je .L210557
	cmp ecx, 45
	je .L21054d
	cmp ecx, 62
	jne .L210569
	push 2
	jmp .L210559
.L210407:
	cmp eax, 115
	je .L210455
	cmp eax, 99
	jne .L21053b
.L210415:
	cmp byte ptr [r14 + 2], 58
	sete al
	test rcx, rcx
	sete cl
	and cl, al
	cmp cl, 1
	jne .L21053b
	mov rdi, r12
	lea rsi, [rip + aFontColor_0]
	call append_string
	mov ecx, dword ptr [r14 + 3]
	lea rdi, [rax + 6]
	mov dword ptr [rax], ecx
	movzx ecx, word ptr [r14 + 7]
	mov word ptr [rax + 4], cx
	jmp .L21052c
.L210455:
	cmp byte ptr [r14 + 2], 58
	jne .L21053b
	add r14, 3
	xor r15d, r15d
.L210467:
	cmp r14, r13
	jae .L21047e
	movsx ecx, byte ptr [r14]
	imul eax, r15d, 10
	inc r14
	lea r15d, [rax + rcx - 48]
	jmp .L210467
.L21047e:
	mov rdi, r12
	lea rsi, [rip + aFontSize]
	call append_string
	vcvtsi2sd xmm0, xmm15, r15d
	mov rbx, rax
	call scale_to_pixel_int
	mov rdi, rbx
	mov esi, eax
	call append_number
	jmp .L210529
.L2104a9:
	cmp dl, 45
	je .L21069c
	xor dl, 123
	xor cl, 105
	xor r15d, r15d
	or cl, dl
	jne .L210546
	cmp byte ptr [r14 + 2], 58
	jne .L210546
	lea r15, [r14 + 3]
	xor ebx, ebx
.L2104d0:
	movzx eax, byte ptr [r15 + rbx]
	test eax, eax
	je .L210570
	cmp eax, 125
	je .L210570
	cmp al, 58
	je .L210570
	cmp rbx, 46
	ja .L210570
	mov byte ptr [rbp + rbx - 416], al
	inc rbx
	jmp .L2104d0
.L210500:
	push 6
	pop rdi
	call get_shifted_accent_color
	mov edi, eax
	mov esi, 16777215
	push 35
	pop rdx
	call mix_colors
.L210517:
	mov edi, eax
	call format_hex_color_1b9a5a
	mov rdi, rbx
	mov rsi, rax
	call append_string
.L210529:
	mov rdi, rax
.L21052c:
	lea rsi, [rip + data_25e3e8]
.L210533:
	call append_string
	mov r12, rax
.L21053b:
	inc r13
	mov r14, r13
	jmp .L210387
.L210546:
	xor eax, eax
	jmp .L2105fb
.L21054d:
	mov r15d, 1618655526
	xor ecx, ecx
	jmp .L21055a
.L210557:
	push 1
.L210559:
	pop rcx
.L21055a:
	mov eax, r15d
	add r14, 2
	mov r15d, ecx
	jmp .L2105fb
.L210569:
	xor eax, eax
	jmp .L2105fe
.L210570:
	xor edi, edi
	lea rsi, [rip + aBlip]
	mov byte ptr [rbp + rbx - 416], 0
	call update_joaat_hash
	mov edi, eax
	lea rsi, [rbp - 416]
	call update_joaat_hash
	mov edi, eax
	call finish_joaat_hash
	mov cl, byte ptr [r15 + rbx]
	cmp cl, 58
	jne .L2105da
	lea r8, [r14 + rbx + 4]
	xor r13d, r13d
	xor ecx, ecx
.L2105ae:
	cmp rcx, 6
	je .L2105df
	movsx edx, byte ptr [r8 + rcx]
	shl r13d, 4
	or edx, 32
	mov esi, edx
	lea edi, [rdx - 48]
	add edx, -87
	cmp sil, 97
	cmovl edx, edi
	inc rcx
	or edx, r13d
	mov r13d, edx
	jmp .L2105ae
.L2105da:
	add r15, rbx
	jmp .L2105e7
.L2105df:
	lea r15, [r14 + rbx + 10]
	mov cl, byte ptr [r15]
.L2105e7:
	mov rbx, qword ptr [rbp - 96]
	xor r14d, r14d
	cmp cl, 125
	sete r14b
	add r14, r15
	xor r15d, r15d
.L2105fb:
	mov dl, byte ptr [r14]
.L2105fe:
	cmp dl, 10
	jne .L21062a
	mov rdi, r12
	push 3
	pop rsi
	call build_panel_paragraph_tag
	mov rdi, rax
	lea rsi, [rip + aFontP]
	call append_string
	mov r12, rax
	inc r14
	xor ebx, ebx
	jmp .L210246
.L21062a:
	test eax, eax
	sete cl
	or cl, byte ptr [rbp - 128]
	jne .L21069f
	mov edi, eax
	mov dword ptr [rbp - 192], eax
	call find_hash_table_entry
	test rax, rax
	je .L21069f
	mov eax, dword ptr [rax + 4]
	test eax, eax
	setne cl
	cmp ebx, 30
	setl dl
	and dl, cl
	cmp dl, 1
	jne .L21069f
	mov ecx, dword ptr [rip + menu_html_text_buffer]
	mov edx, r12d
	movsxd rsi, ebx
	mov dword ptr [rbp - 80], ebx
	shl rsi, 4
	sub edx, ecx
	cmp dword ptr [rbp - 192], 1618655526
	mov rcx, qword ptr [rip + long_31c898]
	mov word ptr [rcx + rsi], dx
	mov dword ptr [rcx + rsi + 4], eax
	lea eax, [rbx + 1]
	mov dword ptr [rcx + rsi + 8], r13d
	mov qword ptr [rbp - 96], rax
	sete byte ptr [rcx + rsi + 12]
	jmp .L2106a5
.L21069c:
	xor r15d, r15d
.L21069f:
	push -1
	pop rax
	mov dword ptr [rbp - 80], eax
.L2106a5:
	mov rdi, r12
	mov esi, r15d
	call build_panel_paragraph_tag
	mov r12, rax
	push 1
	pop rax
	mov ebx, eax
	jmp .L210238
.L2106bd:
	mov rdx, qword ptr [rbp - 160]
	inc rdx
	jmp .L210207
.L2106cc:
	test ebx, ebx
	je .L2106fe
	lea rsi, [rip + data_25e280]
	mov rdi, r12
	call append_string
	cmp dword ptr [rbp - 80], 0
	js .L2106fe
	mov edx, dword ptr [rbp - 80]
	sub eax, dword ptr [rip + menu_html_text_buffer]
	mov rcx, qword ptr [rip + long_31c898]
	shl rdx, 4
	mov word ptr [rcx + rdx + 2], ax
.L2106fe:
	cmp dword ptr [rbp - 96], 0
	vxorpd xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 48], xmm0
	je .L210731
	vmovsd xmm0, qword ptr [rip + long_242e60]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm0, qword ptr [rip + long_2438d8]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rbp - 80]
.L210731:
	vmovsd qword ptr [rbp - 80], xmm0
	vmovq r8, xmm0
	lea rdx, [rip + data_248a8d]
	push 5
	pop rbx
	mov r15, qword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 120]
	mov ecx, ebx
	mov rdi, r15
	mov rsi, r12
	call set_flash_property
	vmovq xmm0, qword ptr [rbp - 112]
	lea rdx, [rip + data_2476bd]
	mov rdi, r15
	mov rsi, r12
	mov ecx, ebx
	vmovq r8, xmm0
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 200]
	lea rdx, [rip + data_25497f]
	mov rdi, r15
	mov rsi, r12
	mov ecx, ebx
	vsubsd xmm0, xmm0, qword ptr [rbp - 80]
	vmovq r8, xmm0
	call set_flash_property
	lea rbx, [rbp - 416]
	xor esi, esi
	xor r14d, r14d
	mov rdi, rbx
	call build_panel_paragraph_tag
	lea rsi, [rip + aXFontP]
	mov rdi, rax
	call append_string
	lea rdx, [rip + aHtmltext]
	push 6
	pop rcx
	mov rdi, r15
	mov rsi, r12
	mov r8, rbx
	call set_flash_property
	lea rdx, [rip + aTextheight]
	mov rdi, r15
	mov rsi, r12
	call get_flash_number_member
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + long_243b58]
	mov rax, qword ptr [rbp - 88]
	movsxd rbx, dword ptr [rbp - 96]
	lea rcx, [rax + 168]
	lea r12, [rax + 3096]
	mov qword ptr [rbp - 128], rcx
	vmovsd qword ptr [rbp - 152], xmm0
	vmovsd xmm0, qword ptr [rbp - 112]
	vaddsd xmm0, xmm0, qword ptr [rip + long_242ad0]
	vmovsd qword ptr [rbp - 144], xmm0
	push -1
	pop r13
	xor r15d, r15d
	mov qword ptr [rbp - 96], rbx
.L21083a:
	cmp r14, 120
	je .L210a1c
	cmp r15, rbx
	jge .L210888
	mov rcx, qword ptr [rip + long_31c898]
	movzx eax, word ptr [rcx + 4*r14 + 2]
	test ax, ax
	je .L210888
	movzx edx, word ptr [rcx + 4*r14]
	cmp r13d, edx
	je .L210899
	test edx, edx
	je .L210890
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 136]
	call measure_text_height_prefix
	mov rax, qword ptr [rip + long_31c898]
	movzx eax, word ptr [rax + 4*r14 + 2]
	jmp .L210894
.L210888:
	xor r8d, r8d
	jmp .L2109f1
.L210890:
	vxorpd xmm0, xmm0, xmm0
.L210894:
	vmovsd qword ptr [rbp - 48], xmm0
.L210899:
	mov rbx, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 136]
	movzx r13d, ax
	mov edx, r13d
	mov rdi, rbx
	call measure_text_height_prefix
	vmovsd qword ptr [rbp - 160], xmm0
	vsubsd xmm0, xmm0, qword ptr [rbp - 48]
	vmovapd xmm2, xmmword ptr [rbp - 80]
	vcmpltsd xmm1, xmm0, qword ptr [rbp - 152]
	vblendvpd xmm0, xmm2, xmm0, xmm1
	vmovapd xmmword ptr [rbp - 192], xmm0
	vmovsd xmm0, qword ptr [rip + long_242e60]
	call scale_to_screen_pixels
	mov rax, qword ptr [rip + long_31c898]
	xor ecx, ecx
	vmovsd xmm2, qword ptr [rbp - 48]
	vmovsd xmm4, qword ptr [rip + long_2436a0]
	vminsd xmm1, xmm0, qword ptr [rbp - 80]
	lea rdx, [rip + menu_widgets_data_241fb0]
	mov rdi, qword ptr [rbp - 88]
	mov esi, 16777216
	lea r8, [r12 - 1440]
	vaddsd xmm2, xmm2, qword ptr [rbp - 144]
	vmulsd xmm3, xmm4, qword ptr [rbp - 192]
	cmp byte ptr [rax + 4*r14 + 12], 0
	lea r9, [rdi + r14 + 4536]
	lea r10, [rdi + r14 + 4656]
	mov rdi, rbx
	lea rbx, [rbp - 256]
	vmulsd xmm0, xmm0, xmm4
	sete cl
	vmulsd xmm1, xmm1, qword ptr [rdx + 8*rcx]
	movabs rcx, 4607182418800017408
	lea rdx, [r12 - 2880]
	vaddsd xmm2, xmm2, xmm3
	vmulsd xmm3, xmm1, xmm4
	vmulsd xmm1, xmm1, qword ptr [rip + long_2437b0]
	vsubsd xmm0, xmm0, xmm3
	vsubsd xmm2, xmm2, xmm3
	vmovsd qword ptr [rbp - 256], xmm0
	vmovsd qword ptr [rbp - 248], xmm2
	vmovsd qword ptr [rbp - 240], xmm1
	vmovsd qword ptr [rbp - 232], xmm1
	mov qword ptr [rbp - 224], rcx
	mov rcx, r12
	mov r11d, dword ptr [rax + 4*r14 + 4]
	mov eax, dword ptr [rax + 4*r14 + 8]
	or eax, esi
	mov rsi, qword ptr [rbp - 128]
	push rbx
	push rax
	push r11
	push r10
	call update_tinted_picture
	add rsp, 32
	test eax, eax
	jne .L2109dd
	mov ecx, dword ptr [rip + game_native_call_count]
	not ecx
	mov dword ptr [rip + menu_widgets_int_31c894], ecx
.L2109dd:
	vmovsd xmm0, qword ptr [rbp - 160]
	mov rbx, qword ptr [rbp - 96]
	mov r8d, eax
	vmovsd qword ptr [rbp - 48], xmm0
.L2109f1:
	mov rdi, qword ptr [rbp - 64]
	lea rsi, [r12 - 2880]
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	call set_flash_property
	inc r15
	add r14, 4
	add r12, 48
	jmp .L21083a
.L210a1c:
	mov r8, qword ptr [rip + menu_html_text_buffer]
	lea rdx, [rip + aHtmltext]
	push 6
	pop rcx
	mov rbx, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 120]
	mov rdi, rbx
	mov rsi, r14
	call set_flash_property
	lea rdx, [rip + aTextheight]
	mov rdi, rbx
	mov rsi, r14
	call get_flash_number_member
	vaddsd xmm2, xmm0, qword ptr [rbp - 112]
	vmovsd qword ptr [rbp - 48], xmm0
	lea rdx, [rip + data_24b5b3]
	vmovq r8, xmm2
	push 5
	pop rcx
	mov rdi, rbx
	mov rsi, r14
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 112]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x47,0x20,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x30,0x20,0x03,0x00
.endif
	vdivsd xmm0, xmm0, qword ptr [rip + data_2cb650]
	mov ecx, dword ptr [rip + rich_text_rows_per_page]
	mov edi, dword ptr [rbp - 100]
	vaddsd xmm0, xmm0, qword ptr [rip + long_2432c8]
	vcvttsd2si eax, xmm0
	cmp ecx, eax
	jne .L210ab2
	cmp edi, dword ptr [rip + text_panel_page_id]
	je .L210acd
.L210ab2:
	cmp eax, 2
	push 1
	pop rcx
	cmovge ecx, eax
	mov dword ptr [rip + rich_text_rows_per_page], ecx
	mov dword ptr [rip + text_panel_page_id], edi
	inc dword ptr [rip + game_native_call_count]
.L210acd:
	mov r12, qword ptr [rbp - 88]
	mov r14b, byte ptr [rbp - 49]
.L210ad5:
	vcvtsi2sd xmm0, xmm15, dword ptr [rip + menu_scroll_top_index]
	vmovsd xmm1, qword ptr [rip + data_2cb650]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xab,0x05,0x12,0x2e,0x0f,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xab,0x05,0x9b,0x29,0x0f,0x00
.endif
	vcvtsi2sd xmm2, xmm15, dword ptr [rbp - 164]
	vfmsub213sd xmm2, xmm1, xmm0
	vxorpd xmm0, xmm0, xmm0
	vmaxsd xmm0, xmm2, xmm0
	vmovsd qword ptr [rbp - 80], xmm2
	vmovsd qword ptr [rbp - 48], xmm0
	call get_visible_row_height_count
	vcvtsi2sd xmm1, xmm15, eax
	vmovsd xmm0, qword ptr [rbp - 48]
	mov ecx, r14d
	lea r15, [r12 + 24]
	lea rdx, [rip + data_25812e]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0x9b,0x0d,0x1d,0xab,0x0b,0x00
.else
	.byte 0xc4,0xe2,0xf9,0x9b,0x0d,0xb6,0xa6,0x0b,0x00
.endif
	not cl
	vxorpd xmm0, xmm0, xmm0
	vucomisd xmm1, xmm0
	vmovsd qword ptr [rbp - 88], xmm1
	seta al
	and cl, al
	movzx r8d, cl
	push 2
	pop rcx
	mov rbx, qword ptr [rbp - 64]
	mov rsi, r15
	mov rdi, rbx
	call set_flash_property
	vxorpd xmm0, xmm0, xmm0
	vucomisd xmm0, qword ptr [rbp - 88]
	setae al
	or al, r14b
	jne .L210c43
	vmovq xmm0, qword ptr [rbp - 208]
	mov r13, r12
	lea rdx, [rip + data_248a8d]
	vmovq r8, xmm0
	push 5
	pop r12
	mov rdi, rbx
	mov rsi, r15
	mov ecx, r12d
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 48]
	lea rdx, [rip + data_2476bd]
	mov rdi, rbx
	mov rsi, r15
	mov ecx, r12d
	vaddsd xmm0, xmm0, qword ptr [rip + menu_first_row_position]
	vmovq r8, xmm0
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rbp - 200]
	vmovsd xmm1, qword ptr [rbp - 88]
	and qword ptr [rbp - 416], 0
	add r13, 120
	xor ebx, ebx
	lea r14, [rip + pointer_23fb60]
	vsubsd xmm0, xmm0, qword ptr [rbp - 80]
	vmovsd qword ptr [rbp - 408], xmm0
	vmovsd qword ptr [rbp - 400], xmm2
	vmovsd qword ptr [rbp - 392], xmm1
.L210c06:
	cmp rbx, 32
	je .L210c2d
	mov rdx, qword ptr [rbx + r14]
	mov r8, qword ptr [rbp + rbx - 416]
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r13
	mov ecx, r12d
	call set_flash_property
	add rbx, 8
	jmp .L210c06
.L210c2d:
	mov rdi, qword ptr [rbp - 64]
	lea rdx, [rip + aScrollrect]
	mov rsi, r15
	mov rcx, r13
	call set_flash_member
.L210c43:
	add rsp, 376
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_rich_text_panel, . - draw_rich_text_panel
.endif

// Writes the HTML opening tag for one of three paragraph styles.
.ifndef FROM_C_build_panel_paragraph_tag
	.section .text.build_panel_paragraph_tag,"ax",@progbits
	.globl build_panel_paragraph_tag
	.type build_panel_paragraph_tag,@function
build_panel_paragraph_tag:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor r15d, r15d
	cmp esi, 1
	mov ebx, esi
	lea rax, [rip + aPAlignCenterFo_0]
	lea rsi, [rip + aPFontFaceFont]
	cmove rsi, rax
	setne r15b
	call append_string
	mov r14, rax
	call get_theme_settings_block
	mov esi, dword ptr [rax + 8*r15 + 8]
	mov rdi, r14
	call append_number
	lea rsi, [rip + menu_widgets_data_265241]
	mov rdi, rax
	call append_string
	mov r14, rax
	mov eax, ebx
	lea rcx, [rip + menu_widgets_data_240ae4]
	movsx eax, byte ptr [rax + rcx]
	vcvtsi2sd xmm0, xmm15, eax
	vaddsd xmm0, xmm0, qword ptr [rip + menu_border_thickness]
	call scale_to_pixel_int
	mov rdi, r14
	mov esi, eax
	call append_number
	lea rsi, [rip + data_265205]
	mov rdi, rax
	call append_string
	mov r14, rax
	cmp ebx, 1
	jne .L214b51
	push 26
	jmp .L214b6e
.L214b51:
	cmp ebx, 2
	jne .L214b6c
	push 24
	pop rdi
	call get_shifted_accent_color
	push 25
	pop rdx
	mov edi, eax
	xor esi, esi
	call mix_colors
	jmp .L214b74
.L214b6c:
	push 23
.L214b6e:
	pop rdi
	call get_shifted_accent_color
.L214b74:
	mov edi, eax
	call format_hex_color_1b9a5a
	mov rdi, r14
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_25e3e8]
	mov rdi, rax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp append_string
	.size build_panel_paragraph_tag, . - build_panel_paragraph_tag
.endif

// Measures the height of the text up to a given position.
.ifndef FROM_C_measure_text_height_prefix
	.section .text.measure_text_height_prefix,"ax",@progbits
	.globl measure_text_height_prefix
	.type measure_text_height_prefix,@function
measure_text_height_prefix:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r8, qword ptr [rip + menu_html_text_buffer]
	mov r15d, edx
	mov rbx, rsi
	mov r14, rdi
	lea rdx, [rip + aHtmltext]
	add rbx, 64
	mov r12b, byte ptr [r8 + r15]
	mov byte ptr [r8 + r15], 0
	push 6
	pop rcx
	mov rsi, rbx
	call set_flash_property
	mov rax, qword ptr [rip + menu_html_text_buffer]
	lea rdx, [rip + aTextheight]
	mov rdi, r14
	mov rsi, rbx
	mov byte ptr [rax + r15], r12b
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp get_flash_number_member
	.size measure_text_height_prefix, . - measure_text_height_prefix
.endif

// Draws a panel with coloured polygons for page kind 54.
.ifndef FROM_C_draw_alternate_side_panel
	.section .text.draw_alternate_side_panel,"ax",@progbits
	.globl draw_alternate_side_panel
	.type draw_alternate_side_panel,@function
draw_alternate_side_panel:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 360
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	mov dword ptr [rbp - 124], edx
	mov r14, rsi
	mov r15, rdi
	vdivsd xmm0, xmm0, qword ptr [rip + long_243cb8]
	vmovsd qword ptr [rbp - 88], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 64], xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rbp - 80], xmm0
	call is_home_panel_shown
	test eax, eax
	je .L217fb4
	push 4
	pop r12
	mov edi, r12d
	call get_shifted_accent_color
	mov edi, r12d
	mov ebx, eax
	call get_theme_opacity
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436c8]
	vmovsd qword ptr [rbp - 72], xmm0
	mov edi, dword ptr [rip + menu_page_number]
	call get_visible_row_height_count
	mov edi, eax
	call get_row_top_position
	vaddsd xmm0, xmm0, qword ptr [rip + menu_stage_scale]
	vmovsd qword ptr [rbp - 112], xmm0
	vmovsd xmm0, qword ptr [rip + long_2438d8]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rbp - 112]
	vmovsd qword ptr [rbp - 112], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rbp - 144], xmm0
	vmovsd xmm0, qword ptr [rip + long_2438e0]
	call scale_to_screen_pixels
	vmovaps xmm4, xmm0
	vmovsd xmm0, qword ptr [rbp - 72]
	vmovsd xmm1, qword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rbp - 112]
	vmovsd xmm3, qword ptr [rbp - 144]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	call draw_filled_rect
.L217fb4:
	vmovsd xmm2, qword ptr [rip + long_2436a0]
	vmovsd xmm0, qword ptr [rip + long_243428]
	vmovsd xmm1, qword ptr [rbp - 88]
	xor r12d, r12d
	vfmadd213sd xmm0, xmm1, xmm2
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm3, xmm0
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	vmovapd xmmword ptr [rbp - 112], xmm3
	vfmadd213sd xmm0, xmm1, xmm2
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm4, xmm0
	vmovsd xmm0, qword ptr [rip + long_2447a8]
	vmovapd xmmword ptr [rbp - 144], xmm4
	vfmadd213sd xmm0, xmm1, xmm2
	vmovsd xmm1, qword ptr [rbp - 80]
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	vsubsd xmm0, xmm1, xmm0
	vsubsd xmm1, xmm0, xmm3
	vmulsd xmm0, xmm3, xmm2
	vmovsd qword ptr [rbp - 152], xmm0
	vaddsd xmm0, xmm1, xmm3
	vmovsd qword ptr [rbp - 120], xmm1
	vsubsd xmm0, xmm0, xmm4
	vmovsd qword ptr [rbp - 160], xmm0
.L21803e:
	cmp r12d, dword ptr [rbp - 124]
	jge .L2182ed
	cmp qword ptr [rip + menu_bitmap_target], 0
	jne .L2182ed
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + menu_scroll_top_index]
	lea rdx, [rbp - 208]
	lea rcx, [rbp - 400]
	add esi, r12d
	call get_menu_row
	test eax, eax
	je .L2182e5
	mov ebx, dword ptr [rip + menu_scroll_top_index]
	mov r13d, dword ptr [rip + selected_menu_row]
	vcvtsi2sd xmm1, xmm15, r12d
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	mov edi, r12d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x9a,0x35,0x0b,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x33,0x31,0x0b,0x00
.endif
	add ebx, r12d
	vmovsd qword ptr [rbp - 64], xmm0
	vmovsd qword ptr [rbp - 72], xmm1
	call get_style_offset
	vmovsd xmm1, qword ptr [rbp - 72]
	movzx eax, byte ptr [rbp - 208]
	vsubsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rbp - 64]
	vaddsd xmm0, xmm0, qword ptr [rip + list_scroll_animation_offset]
	vmulsd xmm1, xmm1, qword ptr [rip + long_2436a0]
	vaddsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 64], xmm0
	cmp eax, 1
	je .L2181bc
	cmp eax, 2
	jne .L2181f9
	push 25
	pop rdi
	cmp ebx, r13d
	je .L218114
	mov rax, qword ptr [rbp - 192]
	mov edi, 0
	mov eax, dword ptr [rax]
	cmp eax, 1
	adc edi, 34
.L218114:
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 192]
	vsubsd xmm0, xmm0, qword ptr [rbp - 152]
	vaddsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	cmp dword ptr [rcx], 0
	vmovapd xmm4, xmmword ptr [rbp - 144]
	vmovapd xmm3, xmmword ptr [rbp - 112]
	je .L21814b
	vmovapd xmm4, xmm3
.L21814b:
	vcvttpd2dq xmm0, xmm0
	vmovsd xmm1, qword ptr [rbp - 120]
	mov rdi, r15
	mov rsi, r14
	mov edx, eax
	mov dword ptr [rbp - 72], eax
	vcvtdq2pd xmm2, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovapd xmmword ptr [rbp - 64], xmm2
	call draw_filled_rect
	mov rax, qword ptr [rbp - 192]
	cmp dword ptr [rax], 0
	je .L218257
	cmp ebx, r13d
	push 27
	pop rdi
	push 6
	pop rbx
	cmove edi, ebx
	call get_shifted_accent_color
	vmovapd xmm0, xmmword ptr [rbp - 64]
	mov rdi, r15
	mov rsi, r14
	mov edx, eax
	lea rcx, [rip + data_2c5b68]
	mov r8d, ebx
	vaddsd xmm1, xmm0, qword ptr [rbp - 152]
	vmovsd xmm0, qword ptr [rbp - 80]
	jmp .L2181ea
.L2181bc:
	cmp ebx, r13d
	push 37
	pop rdi
	push 25
	pop rax
	cmove edi, eax
	call get_shifted_accent_color
	mov rdi, r15
	mov rsi, r14
	mov edx, eax
	lea rcx, [rip + data_2c5b20]
	push 6
	pop r8
	vmovsd xmm0, qword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rbp - 64]
.L2181ea:
	vmovsd xmm2, qword ptr [rbp - 88]
	call fill_scaled_polygon
	jmp .L2182e5
.L2181f9:
	add al, -3
	cmp al, 1
	ja .L2182e5
	cmp ebx, r13d
	push 36
	pop r13
	push 25
	pop rax
	cmove r13d, eax
	xor ebx, ebx
.L218213:
	cmp rbx, 48
	je .L2182e5
	mov edi, r13d
	call get_shifted_accent_color
	lea rcx, [rip + data_2c5b20]
	mov rdi, r15
	mov rsi, r14
	mov edx, eax
	lea rcx, [rbx + rcx + 24]
	push 6
	pop r8
	vmovsd xmm0, qword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rbp - 88]
	call fill_scaled_polygon
	add rbx, 24
	jmp .L218213
.L218257:
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 120]
	vmovaps xmm2, xmmword ptr [rbp - 64]
	vmovaps xmm3, xmmword ptr [rbp - 144]
	vmovaps xmm4, xmmword ptr [rbp - 112]
	mov ebx, dword ptr [rbp - 72]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	call draw_filled_rect
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 160]
	vmovaps xmm2, xmmword ptr [rbp - 64]
	vmovaps xmm3, xmmword ptr [rbp - 144]
	vmovaps xmm4, xmmword ptr [rbp - 112]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	call draw_filled_rect
	vmovapd xmm3, xmmword ptr [rbp - 112]
	vmovapd xmm4, xmmword ptr [rbp - 144]
	vmovsd xmm1, qword ptr [rbp - 120]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	vaddsd xmm0, xmm3, qword ptr [rbp - 64]
	vsubsd xmm2, xmm0, xmm4
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_rect
.L2182e5:
	inc r12d
	jmp .L21803e
.L2182ed:
	add rsp, 360
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_alternate_side_panel, . - draw_alternate_side_panel
.endif

// Draws a small rounded square in one of seven colours.
.ifndef FROM_C_draw_colored_square_dot
	.section .text.draw_colored_square_dot,"ax",@progbits
	.globl draw_colored_square_dot
	.type draw_colored_square_dot,@function
draw_colored_square_dot:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovapd xmm4, xmm3
	vmovsd qword ptr [rbp - 8], xmm3
	mov eax, edx
	push 7
	pop rcx
	vmulsd xmm3, xmm3, qword ptr [rip + long_2435c8]
	vmulsd xmm5, xmm4, qword ptr [rip + long_2441b0]
	xor edx, edx
	div ecx
	lea rax, [rip + menu_widgets_data_2c5940]
	mov edx, dword ptr [rax + 4*rdx]
	vaddsd xmm2, xmm2, xmm3
	vmovapd xmm3, xmm4
	call draw_filled_round_rect
	vmovsd xmm0, qword ptr [rbp - 8]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2427f0]
	add rsp, 16
	pop rbp
	ret
	.size draw_colored_square_dot, . - draw_colored_square_dot
.endif

// Creates and draws the frame and mask of the preview window.
.ifndef FROM_C_draw_preview_window_frame
	.section .text.draw_preview_window_frame,"ax",@progbits
	.globl draw_preview_window_frame
	.type draw_preview_window_frame,@function
draw_preview_window_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	movabs r15, 627065227264
	xor r12d, r12d
	cmp qword ptr [r15], 0
	je .L21f370
	mov r14d, 31744
	add r14, qword ptr [r15]
	je .L21f370
	movabs rax, 5932731931963049800
	cmp qword ptr [r14], rax
	jne .L21f370
	mov rax, qword ptr [r14 + 8]
	cmp rax, qword ptr [r15 + 2056]
	jne .L21f370
	cmp dword ptr [r15 + 6552], 0
	je .L21f370
	cmp dword ptr [r14 + 536], 0
	mov r13d, esi
	mov rbx, rdi
	lea rsi, [r14 + 512]
	vmovsd qword ptr [rbp - 56], xmm0
	je .L21ed5c
.L21ed15:
	mov r8d, r13d
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, rbx
	call set_flash_property
	test r13d, r13d
	je .L21f370
	cmp dword ptr [r14 + 584], 0
	je .L21f370
	call get_active_theme_id
	mov dword ptr [rbp - 92], eax
	cmp eax, 50
	jne .L21ede6
	xor r12d, r12d
	mov al, 1
	jmp .L21ee14
.L21ed5c:
	test r13d, r13d
	je .L21f370
	lea rdx, [r14 + 560]
	mov rdi, rbx
	lea rsi, [r14 + 512]
	call ensure_flash_shape
	test eax, eax
	je .L21f370
	vmovapd ymm0, ymmword ptr [rip + block_245140]
	lea rdx, [rbp - 152]
	lea r8, [r15 + 6528]
	lea rcx, [rip + aGetchildindex]
	vmovupd ymmword ptr [rdx], ymm0
	vxorpd xmm0, xmm0, xmm0
	vmovupd xmmword ptr [rdx + 32], xmm0
	mov rsi, qword ptr [r15 + 2104]
	push 1
	pop r9
	mov eax, GAME_CODE_21516D0
	mov rdi, rbx
	vzeroupper
	call rax
	test al, al
	je .L21f214
	lea rdi, [rbp - 152]
	call get_flash_number
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	jmp .L21f218
.L21ede6:
	call get_selected_theme_id
	mov edi, eax
	call get_effective_theme_index
	push 1
	pop rcx
	shlx rax, rcx, rax
	movabs rdx, 9007200328484466
	xor r12d, r12d
	test rax, rdx
	sete r12b
	setne al
	add r12d, r12d
.L21ee14:
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rip + menu_bottom_margin]
	vaddsd xmm0, xmm0, qword ptr [rip + data_2cb650]
	vmovsd qword ptr [rbp - 48], xmm1
	vmovsd qword ptr [rbp - 64], xmm0
	test al, al
	je .L21ee40
	xor edi, edi
	call get_theme_opacity
	jmp .L21ee45
.L21ee40:
	call get_panel_opacity
.L21ee45:
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 72], xmm0
	vmovsd xmm2, qword ptr [rip + menu_layout_revision_value]
	mov edi, r12d
	vaddsd xmm0, xmm1, qword ptr [rbp - 64]
	vmovsd qword ptr [rbp - 64], xmm0
	vmovsd xmm0, qword ptr [rip + long_2439f0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x15,0x23,0xc8,0x0a,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x15,0xbc,0xc3,0x0a,0x00
.endif
	vmovsd xmm0, qword ptr [rbp - 56]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0xed,0x46,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0xd6,0x46,0x02,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x15,0x6c,0x4a,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x15,0x55,0x4a,0x02,0x00
.endif
	vmovsd qword ptr [rbp - 48], xmm2
	call get_shifted_accent_color
	mov eax, eax
	mov edi, r12d
	vcvtsi2sd xmm0, xmm15, rax
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	or edi, 1
	vmovsd qword ptr [rbp - 48], xmm0
	call get_shifted_accent_color
	mov eax, eax
	vmovsd xmm1, qword ptr [rbp - 48]
	vcvtsi2sd xmm0, xmm15, rax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x29,0x4b,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x12,0x4b,0x02,0x00
.endif
	vaddsd xmm0, xmm0, qword ptr [rbp - 72]
	vmovsd qword ptr [rbp - 48], xmm0
	call get_active_theme_id
	vmovsd xmm1, qword ptr [rbp - 48]
	vcvtsi2sd xmm0, xmm15, eax
	xor edi, edi
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x96,0x3e,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x7f,0x3e,0x02,0x00
.endif
	vmovsd qword ptr [rbp - 48], xmm0
	call get_shifted_accent_color
	mov eax, eax
	vmovsd xmm1, qword ptr [rbp - 48]
	vcvtsi2sd xmm0, xmm15, rax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x97,0x47,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x80,0x47,0x02,0x00
.endif
	vmovsd qword ptr [rbp - 48], xmm0
	call get_theme_settings_block
	shrx eax, dword ptr [rax + 40], r12d
	lea r13, [r14 + 512]
	add eax, eax
	and eax, 2
	vcvtsi2sd xmm0, xmm15, eax
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	imul eax, dword ptr [rip + int_30fef8], 9
	vcvtsi2sd xmm1, xmm15, rax
	vaddsd xmm0, xmm0, xmm1
	vucomisd xmm0, qword ptr [rip + menu_widgets_long_31cfc8]
	jne .L21ef4e
	jnp .L21f0a9
.L21ef4e:
	lea r15, [r14 + 560]
	lea rdx, [rip + data_250b2d]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	vmovsd qword ptr [rbp - 48], xmm0
	mov rsi, r15
	call invoke_flash_method
	vmovsd xmm2, qword ptr [rip + menu_panel_width]
	push 3
	pop rsi
	vmovsd xmm3, qword ptr [rbp - 64]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, rbx
	call prepare_header_bitmap
	mov edi, r12d
	call load_gradient_colors
	vmovsd xmm0, qword ptr [rip + menu_panel_width]
	vmovsd xmm1, qword ptr [rip + data_2cb650]
	vmovsd qword ptr [rbp - 88], xmm0
	vmovsd qword ptr [rbp - 80], xmm1
	call get_theme_settings_block
	vmovsd xmm6, qword ptr [rip + long_243370]
	vmovsd xmm2, qword ptr [rbp - 88]
	vmovsd xmm3, qword ptr [rbp - 80]
	vmovsd xmm4, qword ptr [rbp - 72]
	shrx edx, dword ptr [rax + 40], r12d
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm5, xmm5, xmm5
	mov rdi, rbx
	mov rsi, r15
	and edx, 1
	call draw_gradient_box
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm2, qword ptr [rip + menu_panel_width]
	vmovsd xmm1, qword ptr [rip + menu_bottom_margin]
	vaddsd xmm0, xmm0, qword ptr [rip + data_2cb650]
	vmovsd qword ptr [rbp - 80], xmm2
	vmovsd qword ptr [rbp - 104], xmm1
	vmovsd qword ptr [rbp - 88], xmm0
	call get_theme_settings_block
	vmovsd xmm1, qword ptr [rbp - 88]
	vmovsd xmm2, qword ptr [rbp - 80]
	vmovsd xmm3, qword ptr [rbp - 104]
	vmovsd xmm4, qword ptr [rbp - 72]
	vmovsd xmm6, qword ptr [rip + long_243370]
	shrx edx, dword ptr [rax + 40], r12d
	vxorpd xmm0, xmm0, xmm0
	vxorps xmm5, xmm5, xmm5
	mov rdi, rbx
	mov rsi, r15
	and edx, 1
	call draw_gradient_box
	vmovsd xmm1, qword ptr [rip + data_2cb650]
	vmovsd xmm0, qword ptr [rip + menu_panel_width]
	vmovsd xmm3, qword ptr [rbp - 64]
	mov rdi, rbx
	mov rsi, r15
	vaddsd xmm2, xmm1, qword ptr [rbp - 56]
	call draw_footer_decoration
	lea rdx, [rip + aAlpha]
	push 5
	pop rcx
	movabs r8, 4607182418800017408
	mov rdi, rbx
	mov rsi, r13
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd qword ptr [rip + menu_widgets_long_31cfc8], xmm0
.L21f0a9:
	mov r8, qword ptr [rip + menu_left_edge]
	lea rdx, [rip + data_248a8d]
	push 5
	pop r15
	mov rdi, rbx
	mov rsi, r13
	mov ecx, r15d
	call set_flash_property
	mov r8, qword ptr [rip + menu_footer_height]
	lea rdx, [rip + data_2476bd]
	mov rdi, rbx
	mov rsi, r13
	mov ecx, r15d
	call set_flash_property
	push 1
	pop r12
	cmp dword ptr [r14 + 680], 0
	je .L21f370
	add r14, 656
	lea rdx, [rip + data_250b2d]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rsi, r14
	call invoke_flash_method
	cmp dword ptr [rbp - 92], 50
	jne .L21f16e
	vmovsd xmm0, qword ptr [rip + menu_panel_width]
	vmovsd xmm1, qword ptr [rbp - 64]
	vmovsd qword ptr [rbp - 56], xmm0
	call get_corner_radius
	vmovaps xmm5, xmm0
	vmovsd xmm1, qword ptr [rip + menu_left_edge]
	vmovsd xmm2, qword ptr [rip + menu_footer_height]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm3, qword ptr [rbp - 56]
	vmovsd xmm4, qword ptr [rbp - 64]
	mov rdi, rbx
	mov rsi, r14
	xor edx, edx
	vmovaps xmm6, xmm5
	call fill_rounded_shape
	jmp .L21f370
.L21f16e:
	call get_active_theme_id
	vmovsd xmm1, qword ptr [rip + menu_left_edge]
	cmp eax, 51
	jne .L21f33e
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	vmovsd qword ptr [rbp - 56], xmm1
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 56]
	vmovsd xmm2, qword ptr [rip + menu_footer_height]
	vsubsd xmm1, xmm1, xmm0
	vsubsd xmm0, xmm2, xmm0
	vmovsd qword ptr [rbp - 72], xmm0
	vmovsd xmm0, qword ptr [rip + menu_panel_width]
	vmovsd qword ptr [rbp - 56], xmm1
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_242890]
	call scale_to_screen_pixels
	vaddsd xmm4, xmm0, qword ptr [rbp - 64]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 56]
	vmovsd xmm2, qword ptr [rbp - 72]
	vmovsd xmm3, qword ptr [rbp - 48]
	mov rdi, rbx
	mov rsi, r14
	xor edx, edx
	call draw_filled_rect
	jmp .L21f370
.L21f214:
	vxorpd xmm0, xmm0, xmm0
.L21f218:
	lea rax, [r14 + 512]
	lea rdi, [rbp - 208]
	vmovupd ymm1, ymmword ptr [rax]
	vmovupd ymm2, ymmword ptr [rax + 16]
	vmovupd ymmword ptr [rdi - 32], ymm2
	vmovupd ymmword ptr [rdi - 48], ymm1
	vzeroupper
	call set_flash_number
	add r15, 2072
	lea rdx, [rip + aAddchildat]
	lea rcx, [rbp - 256]
	push 2
	pop r8
	mov rdi, rbx
	mov rsi, r15
	call invoke_flash_method
	lea rdi, [r14 + 608]
	call clear_flash_value
	lea rdx, [rip + aFlashDisplaySh]
	mov eax, GAME_CODE_214F9B0
	mov rdi, rbx
	lea rsi, [r14 + 608]
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	test al, al
	je .L21f2f9
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, rbx
	mov rsi, r15
	lea rcx, [r14 + 608]
	call invoke_flash_method
	lea r15, [r14 + 656]
	mov rdi, r15
	call clear_flash_value
	lea rdx, [rip + data_24ec6d]
	mov rdi, rbx
	lea rsi, [r14 + 608]
	mov rcx, r15
	call get_flash_member
	lea rdx, [rip + aMask]
	mov rdi, rbx
	lea rsi, [r14 + 512]
	lea rcx, [r14 + 608]
	call set_flash_member
	jmp .L21f301
.L21f2f9:
	and dword ptr [r14 + 632], 0
.L21f301:
	and qword ptr [rip + menu_widgets_long_31cfc8], 0
	xor esi, esi
	lea rdi, [rip + aPreviewChromeS]
	cmp dword ptr [r14 + 584], 0
	setne sil
	xor edx, edx
	cmp dword ptr [r14 + 680], 0
	setne dl
	xor eax, eax
	call write_log_line
	lea rsi, [r14 + 512]
	jmp .L21ed15
.L21f33e:
	vmovsd xmm2, qword ptr [rip + menu_footer_height]
	vmovsd xmm3, qword ptr [rip + menu_panel_width]
	vmovsd xmm5, qword ptr [rip + menu_content_width]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm4, qword ptr [rbp - 64]
	mov rdi, rbx
	mov rsi, r14
	xor edx, edx
	call draw_filled_round_rect
.L21f370:
	mov eax, r12d
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_preview_window_frame, . - draw_preview_window_frame
.endif
