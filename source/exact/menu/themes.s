// The exact code of menu/themes.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Returns the theme to draw with, after filtering.
.ifndef FROM_C_get_active_theme_id
	.section .text.get_active_theme_id,"ax",@progbits
	.globl get_active_theme_id
	.type get_active_theme_id,@function
get_active_theme_id:
	push rbp
	mov rbp, rsp
	call get_selected_theme_id
	mov edi, eax
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size get_active_theme_id, . - get_active_theme_id
.endif

// Replaces themes that may not be used with the default.
.ifndef FROM_C_filter_theme_id
	.section .text.filter_theme_id,"ax",@progbits
	.globl filter_theme_id
	.type filter_theme_id,@function
filter_theme_id:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call is_theme_excluded
	xor ecx, ecx
	test eax, eax
	mov eax, ebx
	cmovne eax, ecx
	cmp ebx, 32
	cmove eax, ecx
	cmp ebx, 55
	cmove eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size filter_theme_id, . - filter_theme_id
.endif

// Returns the chosen theme number and caches its validity.
.ifndef FROM_C_get_selected_theme_id
	.section .text.get_selected_theme_id,"ax",@progbits
	.globl get_selected_theme_id
	.type get_selected_theme_id,@function
get_selected_theme_id:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	jne .Le129d
	call get_theme_settings_block
	mov ebx, dword ptr [rax + 36]
.Le129d:
	xor eax, eax
	cmp dword ptr [rip + menu_sub_tab_index], 0
	setne al
	lea r14d, [rax + 2*rbx]
	mov eax, dword ptr [rip + theme_override_entry]
	test ax, ax
	jns .Le12cb
	mov ecx, eax
	shr ecx, 16
	cmp ecx, r14d
	jne .Le12cb
	and eax, 32767
	mov ebx, eax
	jmp .Le12f2
.Le12cb:
	mov esi, dword ptr [rip + menu_sub_tab_index]
	mov edi, ebx
	call is_theme_allowed
	test eax, eax
	cmove ebx, eax
	shl r14d, 16
	or r14d, ebx
	or r14d, 32768
	mov dword ptr [rip + theme_override_entry], r14d
.Le12f2:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_selected_theme_id, . - get_selected_theme_id
.endif

// Tells whether a theme number is 23 or 34.
.ifndef FROM_C_is_theme_excluded
	.section .text.is_theme_excluded,"ax",@progbits
	.globl is_theme_excluded
	.type is_theme_excluded,@function
is_theme_excluded:
	cmp edi, 23
	sete al
	cmp edi, 34
	sete cl
	or cl, al
	movzx eax, cl
	ret
	.size is_theme_excluded, . - is_theme_excluded
.endif

// Returns the shared theme settings block, filling in defaults first.
.ifndef FROM_C_get_theme_settings_block
	.section .text.get_theme_settings_block,"ax",@progbits
	.globl get_theme_settings_block
	.type get_theme_settings_block,@function
get_theme_settings_block:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 627065227264
	mov rbx, qword ptr [rax]
	test rbx, rbx
	jne .Le132c
	mov rbx, qword ptr [rip + long_2d4450]
	jmp .Le1333
.Le132c:
	add rbx, 61440
.Le1333:
	cmp dword ptr [rbx], 1296585812
	jne .Le1343
	cmp word ptr [rbx + 4], 468
	je .Le135c
.Le1343:
	lea rdi, [rbx + 8]
	push 1
	pop rsi
	call reset_theme_settings
	mov dword ptr [rbx + 4], 468
	mov dword ptr [rbx], 1296585812
.Le135c:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_theme_settings_block, . - get_theme_settings_block
.endif

// Checks that a theme number may be selected.
.ifndef FROM_C_is_theme_allowed
	.section .text.is_theme_allowed,"ax",@progbits
	.globl is_theme_allowed
	.type is_theme_allowed,@function
is_theme_allowed:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp edi, 62
	mov edx, edi
	setae al
	cmp edi, 3
	sete cl
	and edx, 61
	cmp edx, 20
	sete dl
	or cl, al
	xor ebx, ebx
	or cl, dl
	jne .Le13a7
	mov r14d, edi
	cmp edi, 49
	ja .Le13ae
	mov eax, r14d
	movabs rcx, 562949953423232
	bt rcx, rax
	jae .Le13ae
.Le13a7:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
.Le13ae:
	mov eax, r14d
	xor eax, 19
	or eax, esi
	je .Le13a7
	push 1
	pop rbx
	cmp r14d, 24
	jb .Le13a7
	mov edi, r14d
	call is_special_theme
	lea ecx, [r14 - 32]
	cmp ecx, 14
	setb cl
	or cl, al
	jne .Le13a7
	xor ebx, ebx
	cmp r14d, 48
	setae bl
	jmp .Le13a7
	.size is_theme_allowed, . - is_theme_allowed
.endif

// Writes the default values into the theme settings.
.ifndef FROM_C_reset_theme_settings
	.section .text.reset_theme_settings,"ax",@progbits
	.globl reset_theme_settings
	.type reset_theme_settings,@function
reset_theme_settings:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, esi
	mov rbx, rdi
	xor eax, eax
	lea rcx, [rip + themes_data_266580]
.Le13f8:
	cmp rax, 20
	je .Le140a
	mov edx, dword ptr [rax + rcx]
	mov dword ptr [rbx + rax], edx
	add rax, 4
	jmp .Le13f8
.Le140a:
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	vmovups xmmword ptr [rbx + 20], xmm0
	call load_theme_colors
	test r14d, r14d
	je .Le1430
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp soften_theme_alpha
.Le1430:
	pop rbx
	pop r14
	pop rbp
	ret
	.size reset_theme_settings, . - reset_theme_settings
.endif

// Copies the colors of a theme preset into the settings.
.ifndef FROM_C_load_theme_colors
	.section .text.load_theme_colors,"ax",@progbits
	.globl load_theme_colors
	.type load_theme_colors,@function
load_theme_colors:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, esi
	lea rbx, [rip + data_2665a0]
	mov r14, rdi
	mov r12d, edx
	xor r13d, r13d
	lea r15, [rip + themes_data_266760]
	movabs rdi, 439160406015
	mov r10d, 1509949440
	mov r11d, 671088640
	imul rax, rax, 40
	add rbx, rax
.Le1479:
	cmp r13, 39
	je .Le1509
	movzx eax, byte ptr [r13 + r15]
	bt rdi, r13
	jae .Le1494
	mov eax, dword ptr [rbx + 4*rax]
	jmp .Le14cd
.Le1494:
	cmp r13, 30
	jne .Le14c2
	mov edi, dword ptr [rbx + 16]
	mov esi, 9868950
	push 55
	pop rdx
	call mix_colors
	mov r11d, 671088640
	mov r10d, 1509949440
	movabs rdi, 439160406015
	jmp .Le14cd
.Le14c2:
	lea rcx, [rip + themes_data_240ce0]
	mov eax, dword ptr [rcx + 4*rax - 44]
.Le14cd:
	lea rcx, [r13 - 14]
	lea edx, [r13 - 27]
	test rcx, -3
	mov ecx, 1677721600
	cmove ecx, r10d
	cmp edx, 2
	cmovb ecx, r11d
	test r12d, r12d
	je .Le14fa
	movzx ecx, byte ptr [r14 + 4*r13 + 39]
	shl ecx, 24
.Le14fa:
	or ecx, eax
	mov dword ptr [r14 + 4*r13 + 36], ecx
	inc r13
	jmp .Le1479
.Le1509:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size load_theme_colors, . - load_theme_colors
.endif

// Lowers the opacity of two theme colors that use the default value.
.ifndef FROM_C_soften_theme_alpha
	.section .text.soften_theme_alpha,"ax",@progbits
	.globl soften_theme_alpha
	.type soften_theme_alpha,@function
soften_theme_alpha:
	mov eax, dword ptr [rdi + 44]
	mov ecx, eax
	and ecx, 4278190080
	cmp ecx, 1677721600
	jne .Le1538
	and eax, 16777215
	or eax, 587202560
	mov dword ptr [rdi + 44], eax
.Le1538:
	mov eax, dword ptr [rdi + 60]
	mov ecx, eax
	and ecx, 4278190080
	cmp ecx, 1677721600
	jne .Le1558
	and eax, 16777215
	or eax, 587202560
	mov dword ptr [rdi + 60], eax
.Le1558:
	mov dword ptr [rdi + 24], 1
	ret
	.size soften_theme_alpha, . - soften_theme_alpha
.endif

// Blends two RGB colors by a percentage.
.ifndef FROM_C_mix_colors
	.section .text.mix_colors,"ax",@progbits
	.globl mix_colors
	.type mix_colors,@function
mix_colors:
	push rbx
	mov r9d, 100
	mov ecx, edx
	xor r8d, r8d
	mov r11d, 255
	xor ebx, ebx
	mov r10d, r9d
	sub r10d, edx
.Le157a:
	cmp ebx, 24
	jae .Le15aa
	shrx edx, edi, ebx
	shrx eax, esi, ebx
	and edx, r11d
	and eax, r11d
	imul edx, r10d
	imul eax, ecx
	add eax, edx
	xor edx, edx
	div r9d
	shlx eax, eax, ebx
	add ebx, 8
	or r8d, eax
	jmp .Le157a
.Le15aa:
	mov eax, r8d
	pop rbx
	ret
	.size mix_colors, . - mix_colors
.endif

// Tells whether a theme number is 27, 30 or 51.
.ifndef FROM_C_is_special_theme
	.section .text.is_special_theme,"ax",@progbits
	.globl is_special_theme
	.type is_special_theme,@function
is_special_theme:
	push 1
	pop rax
	cmp edi, 27
	je .Le15c4
	cmp edi, 30
	je .Le15c4
	xor eax, eax
	cmp edi, 51
	sete al
.Le15c4:
	ret
	.size is_special_theme, . - is_special_theme
.endif

// Returns the RGB value at offset 68 of the current theme.
.ifndef FROM_C_get_theme_accent_color
	.section .text.get_theme_accent_color,"ax",@progbits
	.globl get_theme_accent_color
	.type get_theme_accent_color,@function
get_theme_accent_color:
	push rbp
	mov rbp, rsp
	call get_theme_settings_block
	mov ecx, 16777215
	and ecx, dword ptr [rax + 68]
	mov eax, ecx
	pop rbp
	ret
	.size get_theme_accent_color, . - get_theme_accent_color
.endif

// Returns a theme color, using the live preview value when editing it.
.ifndef FROM_C_get_color_pair
	.section .text.get_color_pair,"ax",@progbits
	.globl get_color_pair
	.type get_color_pair,@function
get_color_pair:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	lea rsi, [rbp - 12]
	lea edi, [rbx + 40]
	call get_preview_color
	test eax, eax
	je .L1510bd
	mov ecx, dword ptr [rbp - 12]
	mov esi, 255
	mov edx, ecx
	mov eax, ecx
	and ecx, esi
	shr edx, 8
	shr eax, 16
	and edx, esi
	push 1
	pop rsi
	jmp .L1510da
.L1510bd:
	movsxd rcx, ebx
	lea rdi, [rip + theme_color_slots]
	shl rcx, 4
	mov esi, dword ptr [rcx + rdi]
	mov eax, dword ptr [rcx + rdi + 4]
	mov edx, dword ptr [rcx + rdi + 8]
	mov ecx, dword ptr [rcx + rdi + 12]
.L1510da:
	shl rax, 32
	shl rcx, 32
	mov edx, edx
	or rax, rsi
	or rdx, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_color_pair, . - get_color_pair
.endif

// Returns the color being edited for a given index.
.ifndef FROM_C_get_preview_color
	.section .text.get_preview_color,"ax",@progbits
	.globl get_preview_color
	.type get_preview_color,@function
get_preview_color:
	mov ecx, dword ptr [rip + picked_timecycle_color]
	xor eax, eax
	mov edx, ecx
	shr edx, 24
	cmp edx, edi
	jne .L15110d
	and ecx, 16777215
	mov dword ptr [rsi], ecx
	push 1
	pop rax
.L15110d:
	ret
	.size get_preview_color, . - get_preview_color
.endif

// Returns the RGB bytes for a color index.
.ifndef FROM_C_get_indexed_color
	.section .text.get_indexed_color,"ax",@progbits
	.globl get_indexed_color
	.type get_indexed_color,@function
get_indexed_color:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	cmp edi, 63
	jg .L15a13e
	movsxd rax, edi
	lea rbx, [rip + data_2798b0]
	lea rax, [rax + 2*rax]
	add rbx, rax
	jmp .L15a181
.L15a13e:
	add edi, -64
	lea r12, [rip + indexed_color_bytes]
	lea r14, [rbp - 36]
	lea r15, [rdi + 2*rdi]
	mov dword ptr [r14], 16777215
	lea rbx, [r12 + r15]
	push 1
	pop rsi
	mov rdx, r14
	call get_theme_color
	mov eax, dword ptr [r14]
	mov rdx, r15
	mov rsi, r12
	mov ecx, eax
	shr ecx, 16
	mov byte ptr [r12 + r15], cl
	mov byte ptr [rsi + rdx + 1], ah
	mov byte ptr [r12 + r15 + 2], al
.L15a181:
	mov rax, rbx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_indexed_color, . - get_indexed_color
.endif

// Returns a theme color, preferring the one being edited.
.ifndef FROM_C_get_theme_color
	.section .text.get_theme_color,"ax",@progbits
	.globl get_theme_color
	.type get_theme_color,@function
get_theme_color:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, edi
	mov r15d, esi
	mov rsi, rdx
	mov rbx, rdx
	lea edi, [r14 + 1]
	call get_preview_color
	mov ecx, eax
	push 1
	pop rax
	test ecx, ecx
	jne .L15a1d6
	test r15d, r15d
	je .L15a1d4
	mov ecx, r14d
	lea rdx, [rip + theme_palette_colors]
	mov esi, 16777215
	and esi, dword ptr [rdx + 4*rcx]
	mov dword ptr [rbx], esi
	jmp .L15a1d6
.L15a1d4:
	xor eax, eax
.L15a1d6:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_theme_color, . - get_theme_color
.endif

// Interpolates a colour from a seven step table by phase.
.ifndef FROM_C_get_cycling_color
	.section .text.get_cycling_color,"ax",@progbits
	.globl get_cycling_color
	.type get_cycling_color,@function
get_cycling_color:
	mov eax, edi
	mov r8d, 20
	xor esi, esi
	cdq
	idiv r8d
	cmp edi, 139
	jg .L1677f4
	push rbx
	mov ecx, edx
	cdqe
	lea rdx, [rip + themes_data_27a110]
	mov r10d, r8d
	xor esi, esi
	mov r11d, 255
	xor ebx, ebx
	mov edi, dword ptr [rdx + 4*rax]
	mov r9d, dword ptr [rdx + 4*rax + 4]
	sub r10d, ecx
.L1677c5:
	cmp ebx, 23
	ja .L1677f3
	shrx edx, edi, ebx
	shrx eax, r9d, ebx
	and edx, r11d
	and eax, r11d
	imul edx, r10d
	imul eax, ecx
	add eax, edx
	cdq
	idiv r8d
	shlx eax, eax, ebx
	add ebx, 8
	or esi, eax
	jmp .L1677c5
.L1677f3:
	pop rbx
.L1677f4:
	mov eax, esi
	ret
	.size get_cycling_color, . - get_cycling_color
.endif

// Returns a theme colour with its hue shifted by 30 degrees.
.ifndef FROM_C_get_shifted_accent_color
	.section .text.get_shifted_accent_color,"ax",@progbits
	.globl get_shifted_accent_color
	.type get_shifted_accent_color,@function
get_shifted_accent_color:
	push rbp
	mov rbp, rsp
	call get_theme_color_173f76
	xor esi, esi
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	jne .L173f61
	mov esi, dword ptr [rip + theme_accent_setting]
.L173f61:
	and eax, 16777215
	mov edi, eax
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size get_shifted_accent_color, . - get_shifted_accent_color
.endif

// Shifts a colour's hue by 30 degrees.
.ifndef FROM_C_shift_color_hue_30
	.section .text.shift_color_hue_30,"ax",@progbits
	.globl shift_color_hue_30
	.type shift_color_hue_30,@function
shift_color_hue_30:
	push 30
	pop rdx
	jmp rotate_color_hue
	.size shift_color_hue_30, . - shift_color_hue_30
.endif

// Returns a colour of the current theme by index, with overrides.
.ifndef FROM_C_get_theme_color_173f76
	.section .text.get_theme_color_173f76,"ax",@progbits
	.globl get_theme_color_173f76
	.type get_theme_color_173f76,@function
get_theme_color_173f76:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	mov ebx, edi
	je .L173fcc
	lea ecx, [rbx - 14]
	xor eax, eax
	cmp ecx, 4
	jb .L174001
	mov eax, 1677721600
	cmp ebx, 2
	jb .L173fbd
	lea ecx, [rbx - 27]
	mov eax, 671088640
	cmp ecx, 2
	jb .L173fbd
	mov eax, ebx
	mov ecx, 587202560
	and eax, -5
	cmp eax, 2
	mov eax, 1677721600
	cmove eax, ecx
.L173fbd:
	movsxd rcx, ebx
	lea rdx, [rip + themes_data_27cce0]
	or eax, dword ptr [rdx + 4*rcx]
	jmp .L174001
.L173fcc:
	call get_theme_settings_block
	movsxd rcx, ebx
	inc ebx
	mov eax, dword ptr [rax + 4*rcx + 44]
	mov ecx, dword ptr [rip + picker_edited_colour_slot]
	cmp ecx, ebx
	jne .L173fed
	lea rax, [rip + picker_edited_colour_slot]
	jmp .L173ffe
.L173fed:
	mov ecx, dword ptr [rip + picker_preview_colour_slot]
	cmp ecx, ebx
	jne .L174001
	lea rax, [rip + picker_preview_colour_slot]
.L173ffe:
	mov eax, dword ptr [rax + 4]
.L174001:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_theme_color_173f76, . - get_theme_color_173f76
.endif

// Rotates the hue of a packed colour by a given angle.
.ifndef FROM_C_rotate_color_hue
	.section .text.rotate_color_hue,"ax",@progbits
	.globl rotate_color_hue
	.type rotate_color_hue,@function
rotate_color_hue:
	lea eax, [rsi - 360]
	cmp eax, 4294966937
	jb .L17413a
	push rbx
	mov r9d, edi
	mov eax, 2064
	bextr r10d, edi, eax
	shr r9d, 8
	mov eax, 255
	and r9d, eax
	mov r11d, r10d
	and eax, edi
	sub r11d, r9d
	mov ebx, r9d
	mov ecx, r9d
	cmova ebx, r10d
	cmovb ecx, r10d
	cmp ebx, eax
	cmovbe ebx, eax
	cmp ecx, eax
	cmovae ecx, eax
	mov r8d, ebx
	sub r8d, ecx
	je .L174139
	cmp ebx, r10d
	jne .L174069
	sub r9d, eax
	jmp .L17407b
.L174069:
	cmp ebx, r9d
	jne .L174077
	sub eax, r10d
	lea r9d, [rax + 2*r8]
	jmp .L17407b
.L174077:
	lea r9d, [r11 + 4*r8]
.L17407b:
	imul esi, r8d
	mov r10d, 60
	add esi, edx
	mov eax, esi
	cdq
	idiv r10d
	imul edx, r8d, 6
	lea r10d, [r8 + r8]
	mov r11d, r10d
	mov ebx, r10d
	add eax, r9d
	mov esi, eax
	sar esi, 31
	and esi, edx
	add esi, eax
	xor eax, eax
	cmp esi, edx
	cmovl edx, eax
	sub esi, edx
	imul edx, r8d, -3
	add edx, esi
	mov r9d, edx
	neg r9d
	cmovs r9d, edx
	mov edx, r8d
	sub r9d, r8d
	cmp r9d, r8d
	cmovl edx, r9d
	test r9d, r9d
	mov r9d, esi
	cmovs edx, eax
	sub r9d, r10d
	add edx, ecx
	sub r11d, esi
	cmovl r11d, r9d
	mov r9d, r8d
	sub ebx, r11d
	lea r11d, [4*r8]
	cmp ebx, r8d
	cmovl r9d, ebx
	test ebx, ebx
	mov ebx, esi
	cmovs r9d, eax
	sub ebx, r11d
	add r9d, ecx
	sub r11d, esi
	cmovl r11d, ebx
	sub r10d, r11d
	cmp r10d, r8d
	cmovl r8d, r10d
	test r10d, r10d
	cmovs r8d, eax
	and edi, 4278190080
	shl r9d, 8
	shl edx, 16
	add r8d, ecx
	or edi, r8d
	or r9d, edi
	or r9d, edx
	mov edi, r9d
.L174139:
	pop rbx
.L17413a:
	mov eax, edi
	ret
	.size rotate_color_hue, . - rotate_color_hue
.endif

// Returns the built-in picture id of the current theme for a slot.
.ifndef FROM_C_get_theme_picture_id
	.section .text.get_theme_picture_id,"ax",@progbits
	.globl get_theme_picture_id
	.type get_theme_picture_id,@function
get_theme_picture_id:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test esi, esi
	jne .L1965d5
	mov eax, edi
	lea rcx, [rip + header_picture_load_states]
	mov ebx, edi
	cmp dword ptr [rcx + 4*rax], 0
	je .L1965dc
.L1965d5:
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
.L1965dc:
	cmp dword ptr [rip + header_picture_index], 0
	je .L1965fa
.L1965e5:
	cmp dword ptr [rip + header_picture_index], 0
	je .L196615
	mov r14d, dword ptr [rip + header_picture_index]
	dec r14d
	jmp .L19661e
.L1965fa:
	movabs rax, 627065227400
	cmp dword ptr [rax], 0
	je .L1965d5
	test ebx, ebx
	je .L1965e5
	cmp dword ptr [rax + 8], 0
	je .L1965d5
	jmp .L1965e5
.L196615:
	call get_theme_settings_block
	mov r14d, dword ptr [rax + 36]
.L19661e:
	mov edi, r14d
	call is_picture_theme_index
	test eax, eax
	je .L1965d5
	add r14d, -35
	mov esi, ebx
	mov edi, r14d
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x0c,0x00,0x00,0x00
	.size get_theme_picture_id, . - get_theme_picture_id
.endif

// Tests whether a theme index is one of the eleven picture themes.
.ifndef FROM_C_is_picture_theme_index
	.section .text.is_picture_theme_index,"ax",@progbits
	.globl is_picture_theme_index
	.type is_picture_theme_index,@function
is_picture_theme_index:
	add edi, -35
	xor eax, eax
	cmp edi, 11
	setb al
	ret
	.size is_picture_theme_index, . - is_picture_theme_index
.endif

// Reads the picture id from the theme table by theme and slot.
.ifndef FROM_C_lookup_theme_picture_table
	.section .text.lookup_theme_picture_table,"ax",@progbits
	.globl lookup_theme_picture_table
	.type lookup_theme_picture_table,@function
lookup_theme_picture_table:
	xor eax, eax
	cmp edi, 10
	ja .L19665c
	lea eax, [rsi + 2*rdi]
	lea rcx, [rip + themes_data_27df00]
	mov eax, dword ptr [rcx + 4*rax]
.L19665c:
	ret
	.size lookup_theme_picture_table, . - lookup_theme_picture_table
.endif

// Tests whether the theme index is 0 or 55.
.ifndef FROM_C_is_video_theme_index
	.section .text.is_video_theme_index,"ax",@progbits
	.globl is_video_theme_index
	.type is_video_theme_index,@function
is_video_theme_index:
	test edi, edi
	sete al
	cmp edi, 55
	sete cl
	or cl, al
	movzx eax, cl
	ret
	.size is_video_theme_index, . - is_video_theme_index
.endif

// Returns the tab chosen on page 193 or -1.
.ifndef FROM_C_get_theme_tab_index
	.section .text.get_theme_tab_index,"ax",@progbits
	.globl get_theme_tab_index
	.type get_theme_tab_index,@function
get_theme_tab_index:
	mov ecx, dword ptr [rip + menu_tab_depth]
	dec ecx
	push -1
	pop rax
	cmp ecx, 7
	ja .L1b5cc9
	mov ecx, ecx
	lea rdx, [rip + held_key_codes]
	cmp dword ptr [rdx + 4*rcx], 193
	jne .L1b5cc9
	lea rax, [rip + menu_tab_page_stack]
	mov ecx, dword ptr [rax + 4*rcx]
	cmp ecx, 7
	push -1
	pop rax
	cmovb eax, ecx
.L1b5cc9:
	ret
	.size get_theme_tab_index, . - get_theme_tab_index
.endif

// Builds the list of rows the theme page shows for the current theme.
.ifndef FROM_C_build_theme_page_layout
	.section .text.build_theme_page_layout,"ax",@progbits
	.globl build_theme_page_layout
	.type build_theme_page_layout,@function
build_theme_page_layout:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	call get_theme_traits
	movzx r15d, byte ptr [rax + 1]
	mov byte ptr [rbx], 0
	test r15b, 1
	jne .L1b5cef
	push 1
	jmp .L1b5cf5
.L1b5cef:
	mov byte ptr [rbx + 1], 1
	push 2
.L1b5cf5:
	pop r12
	mov r14d, r12d
	mov word ptr [rbx + r14], 770
	mov byte ptr [rbx + r14 + 2], 4
	add r14, 3
	call get_theme_traits
	mov rdi, rax
	call theme_has_second_feature
	test eax, eax
	je .L1b5d28
	or r12d, 4
	mov byte ptr [rbx + r14], 5
	mov r14d, r12d
.L1b5d28:
	test r15b, 4
	je .L1b5d38
	mov eax, r14d
	inc r14d
	mov byte ptr [rbx + rax], 6
.L1b5d38:
	test r15b, 1
	je .L1b5d48
	mov eax, r14d
	inc r14d
	mov byte ptr [rbx + rax], 7
.L1b5d48:
	mov eax, r14d
	add r14d, 3
	mov word ptr [rbx + rax], 2312
	mov byte ptr [rbx + rax + 2], 10
	mov eax, r14d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size build_theme_page_layout, . - build_theme_page_layout
.endif

// Returns the trait bytes of the current theme.
.ifndef FROM_C_get_theme_traits
	.section .text.get_theme_traits,"ax",@progbits
	.globl get_theme_traits
	.type get_theme_traits,@function
get_theme_traits:
	mov eax, dword ptr [rip + color_picker_target]
	lea ecx, [rax - 1]
	push 1
	pop rdx
	shlx rsi, rdx, rax
	movabs rdi, 4299163713
	test rsi, rdi
	cmovne rax, rdx
	cmp ecx, 36
	cmovae rax, rdx
	lea rcx, [rax + 2*rax]
	lea rax, [rip + data_27f5d0]
	add rax, rcx
	ret
	.size get_theme_traits, . - get_theme_traits
.endif

// Unsure: checks a theme trait flag or a fallback condition.
.ifndef FROM_C_theme_has_second_feature
	.section .text.theme_has_second_feature,"ax",@progbits
	.globl theme_has_second_feature
	.type theme_has_second_feature,@function
theme_has_second_feature:
	test byte ptr [rdi + 1], 2
	jne .L1b5e3d
	xor eax, eax
	cmp byte ptr [rdi], 2
	.byte 0x0f,0x84,0x05,0x00,0x00,0x00
	ret
.L1b5e3d:
	push 1
	pop rax
	ret
	.size theme_has_second_feature, . - theme_has_second_feature
.endif

// Unsure: decides from the theme index whether a header option applies.
.ifndef FROM_C_theme_shows_header_option
	.section .text.theme_shows_header_option,"ax",@progbits
	.globl theme_shows_header_option
	.type theme_shows_header_option,@function
theme_shows_header_option:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call get_active_theme_id
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	mov r14d, eax
	push 1
	pop rbx
	je .L1b5e8a
.L1b5e5c:
	mov edi, r14d
	call is_special_theme
	test eax, eax
	jne .L1b5e9a
	call get_selected_theme_id
	mov edi, eax
	call is_theme_33_or_34
	cmp r14d, 52
	sete cl
	or cl, al
	jne .L1b5e9a
	xor ebx, ebx
	cmp r14d, 54
	sete bl
	jmp .L1b5e9a
.L1b5e8a:
	call get_selected_theme_id
	mov edi, eax
	call is_video_theme_index
	test eax, eax
	je .L1b5e5c
.L1b5e9a:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size theme_shows_header_option, . - theme_shows_header_option
.endif

// Tests whether the theme index is 33 or 34.
.ifndef FROM_C_is_theme_33_or_34
	.section .text.is_theme_33_or_34,"ax",@progbits
	.globl is_theme_33_or_34
	.type is_theme_33_or_34,@function
is_theme_33_or_34:
	add edi, -33
	xor eax, eax
	cmp edi, 2
	setb al
	ret
	.size is_theme_33_or_34, . - is_theme_33_or_34
.endif

// Returns the theme index, keeping 55 as is.
.ifndef FROM_C_get_effective_theme_index
	.section .text.get_effective_theme_index,"ax",@progbits
	.globl get_effective_theme_index
	.type get_effective_theme_index,@function
get_effective_theme_index:
	cmp edi, 55
	jne filter_theme_id
	push 55
	pop rax
	ret
	.size get_effective_theme_index, . - get_effective_theme_index
.endif

// Returns the preview or saved color value.
.ifndef FROM_C_get_current_color_value
	.section .text.get_current_color_value,"ax",@progbits
	.globl get_current_color_value
	.type get_current_color_value,@function
get_current_color_value:
	cmp dword ptr [rip + picker_vehicle_color_value], 0
	lea rax, [rip + picker_vehicle_color_value]
	lea rcx, [rip + picker_vehicle_color_extra]
	cmovne rcx, rax
	mov eax, dword ptr [rcx]
	test eax, eax
	je .L1bbd4c
	mov ecx, dword ptr [rip + picker_color_owner]
	cmp ecx, dword ptr [rip + vehicle_paint_color_setting]
	jne .L1bbd4c
	and eax, 16777215
	ret
.L1bbd4c:
	mov edi, dword ptr [rip + vehicle_paint_color_setting]
	jmp get_cycling_color
	.size get_current_color_value, . - get_current_color_value
.endif

// Tests whether the theme index is 57 or 61.
.ifndef FROM_C_is_theme_57_or_61
	.section .text.is_theme_57_or_61,"ax",@progbits
	.globl is_theme_57_or_61
	.type is_theme_57_or_61,@function
is_theme_57_or_61:
	and edi, -5
	xor eax, eax
	cmp edi, 57
	sete al
	ret
	.size is_theme_57_or_61, . - is_theme_57_or_61
.endif

// Returns which picture theme uses a picture id.
.ifndef FROM_C_find_theme_of_picture
	.section .text.find_theme_of_picture,"ax",@progbits
	.globl find_theme_of_picture
	.type find_theme_of_picture,@function
find_theme_of_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, esi
	mov r15d, edi
	push 1
	pop rbx
.L1bdba7:
	cmp ebx, 12
	je .L1bdbc5
	test r14d, r14d
	je .L1bdbc1
	lea edi, [rbx - 1]
	mov esi, r15d
	call lookup_theme_picture_table
	cmp r14d, eax
	je .L1bdbc7
.L1bdbc1:
	inc ebx
	jmp .L1bdba7
.L1bdbc5:
	xor ebx, ebx
.L1bdbc7:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_theme_of_picture, . - find_theme_of_picture
.endif

// Tests whether a theme is a video or picture theme.
.ifndef FROM_C_theme_has_picture
	.section .text.theme_has_picture,"ax",@progbits
	.globl theme_has_picture
	.type theme_has_picture,@function
theme_has_picture:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call is_video_theme_index
	test eax, eax
	je .L1c13f7
	push 1
	pop rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L1c13f7:
	mov edi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	jmp is_picture_theme_index
	.size theme_has_picture, . - theme_has_picture
.endif

// Loads and saves the theme file and follows the loader's requests.
.ifndef FROM_C_sync_theme_config
	.section .text.sync_theme_config,"ax",@progbits
	.globl sync_theme_config
	.type sync_theme_config,@function
sync_theme_config:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 552
	call get_theme_settings_block
	mov r14, rax
	mov rbx, rax
	movzx eax, word ptr [rax + 6]
	cmp r14, qword ptr [rip + themes_long_3038f8]
	je .L1c54b2
	mov qword ptr [rip + themes_long_3038f8], rbx
	test ax, ax
	je .L1c54c2
.L1c53f9:
	call hash_appearance_state
	mov r13d, dword ptr [rbx + 36]
	mov esi, dword ptr [rip + menu_sub_tab_index]
	mov r15d, eax
	lea r12, [r14 + 8]
	mov edi, r13d
	call is_theme_allowed
	test eax, eax
	je .L1c5590
	test r13d, r13d
	jne .L1c542e
	cmp dword ptr [rbx + 32], 0
	je .L1c55ca
.L1c542e:
	mov edi, r13d
	call is_picture_theme_index
	movabs rcx, 627065227364
	test eax, eax
	je .L1c5451
	cmp byte ptr [rbx + 210], 73
	jne .L1c55b7
.L1c5451:
	cmp r13d, 5
	je .L1c5742
	cmp r13d, 16
	je .L1c56ff
	cmp r13d, 21
	je .L1c5629
	cmp r13d, 34
	je .L1c56db
	cmp r13d, 50
	je .L1c5695
	cmp r13d, 48
	jne .L1c589a
	cmp byte ptr [rbx + 210], 77
	je .L1c589a
	push 1
	pop rsi
	mov rdi, r12
	call apply_preset_color_overrides
	push 48
	pop rdi
	call migrate_old_palette_values
	jmp .L1c5892
.L1c54b2:
	test ax, ax
	jne .L1c58d4
	mov qword ptr [rip + themes_long_3038f8], rbx
.L1c54c2:
	lea r15, [rbp - 592]
	lea rsi, [rip + aDataLeonidaCon_3]
	xor edi, edi
	mov ecx, 536
	mov rdx, r15
	call read_file_or_shared_copy
	movzx r15d, word ptr [r15 + 6]
	mov r12d, eax
	not eax
	mov word ptr [rbx + 6], 1
	shr eax, 31
	mov ecx, r12d
	xor ecx, -1
	lea eax, [rax + 2*rax + 2]
	push 1
	pop rcx
	cmovne ecx, eax
	lea rdi, [rip + aThemeFileD]
	mov esi, r12d
	xor eax, eax
	mov dword ptr [rip + theme_save_state], ecx
	call write_log_line
	cmp r12d, 12
	jl .L1c53f9
	cmp dword ptr [rbp - 592], 826823756
	jne .L1c53f9
	cmp word ptr [rbp - 588], 1
	setne al
	add r12d, -12
	cmp r15d, r12d
	seta cl
	or cl, al
	jne .L1c53f9
	lea r12, [rbp - 580]
	mov esi, r15d
	mov rdi, r12
	call compute_fnv1a_checksum
	cmp eax, dword ptr [r12 - 4]
	jne .L1c53f9
	mov eax, 460
	cmp r15d, eax
	cmovb eax, r15d
	xor ecx, ecx
.L1c557b:
	cmp rax, rcx
	je .L1c55d7
	mov dl, byte ptr [rbp + rcx - 580]
	mov byte ptr [rbx + rcx + 8], dl
	inc rcx
	jmp .L1c557b
.L1c5590:
	lea rdi, [rip + aThemeSavedGuiD]
	mov esi, r13d
	xor eax, eax
	call write_log_line
	mov rdi, r12
	xor esi, esi
	call apply_gui_preset_values
	xor edi, edi
.L1c55ad:
	call push_theme_colors_to_shared
	jmp .L1c5892
.L1c55b7:
	mov dword ptr [rcx + 36], 1
	mov byte ptr [rbx + 210], 73
	jmp .L1c5892
.L1c55ca:
	mov rdi, r12
	call soften_theme_alpha
	jmp .L1c5892
.L1c55d7:
	push 2
	pop rax
.L1c55da:
	cmp rax, 7
	je .L1c55f2
	cmp dword ptr [rbx + 4*rax], 31
	jb .L1c55ed
	mov dword ptr [rbx + 4*rax], 30
.L1c55ed:
	inc rax
	jmp .L1c55da
.L1c55f2:
	push 11
	pop rax
.L1c55f5:
	cmp rax, 50
	je .L1c561a
	mov ecx, dword ptr [rbx + 4*rax]
	cmp ecx, 1694498816
	jb .L1c5615
	and ecx, 16777215
	or ecx, 1677721600
	mov dword ptr [rbx + 4*rax], ecx
.L1c5615:
	inc rax
	jmp .L1c55f5
.L1c561a:
	mov dword ptr [rip + theme_save_state], 3
	jmp .L1c53f9
.L1c5629:
	cmp byte ptr [rbx + 210], 72
	je .L1c589a
	lea r13, [r14 + 44]
	xor eax, eax
	lea rcx, [rip + themes_data_2c4148]
	mov edx, 16777215
	xor esi, esi
.L1c564a:
	cmp rax, 14
	je .L1c577d
	mov edi, eax
	and edi, 14
	cmp edi, 2
	je .L1c5668
	cmp eax, 13
	je .L1c5668
	cmp eax, 10
	jne .L1c568c
.L1c5668:
	movsxd rdi, dword ptr [rcx - 8]
	xor r8d, r8d
	mov edi, dword ptr [r13 + 4*rdi]
	and edi, edx
	cmp edi, dword ptr [rcx]
	sete r8b
	xor r9d, r9d
	cmp edi, dword ptr [rcx - 4]
	sete r9b
	add esi, r8d
	sub esi, r9d
.L1c568c:
	inc rax
	add rcx, 12
	jmp .L1c564a
.L1c5695:
	movzx eax, byte ptr [rbx + 210]
	cmp eax, 79
	je .L1c56ce
	cmp eax, 80
	je .L1c589a
	cmp dword ptr [r12], 12
	jne .L1c56b9
	mov dword ptr [r12], 25
.L1c56b9:
	cmp dword ptr [rbx + 20], 14
	jne .L1c56c6
	mov dword ptr [rbx + 20], 26
.L1c56c6:
	push 50
	pop rdi
	call migrate_old_palette_values
.L1c56ce:
	mov rdi, r12
	call migrate_old_theme_colors
	jmp .L1c5892
.L1c56db:
	cmp byte ptr [rbx + 210], 86
	je .L1c589a
	push 34
	pop r13
	mov rdi, r12
	mov esi, r13d
	call apply_gui_preset_values
	mov edi, r13d
	jmp .L1c55ad
.L1c56ff:
	cmp byte ptr [rbx + 210], 75
	je .L1c589a
	xor eax, eax
	lea rdx, [rip + themes_data_2c40a0]
	lea rsi, [rip + data_2c17d0]
.L1c571c:
	cmp rax, 156
	je .L1c581c
	mov edi, dword ptr [rbx + rax + 44]
	cmp edi, dword ptr [rax + rdx]
	jne .L1c573c
	mov edi, dword ptr [rax + rsi + 2340]
	mov dword ptr [rbx + rax + 44], edi
.L1c573c:
	add rax, 4
	jmp .L1c571c
.L1c5742:
	cmp byte ptr [rbx + 210], 67
	je .L1c589a
	xor eax, eax
	lea rcx, [rip + data_2c17d0]
.L1c5758:
	cmp rax, 5
	jae .L1c588b
	cmp dword ptr [rbx + 4*rax + 44], 1342177280
	jne .L1c5777
	mov edx, dword ptr [rcx + 4*rax + 624]
	mov dword ptr [rbx + 4*rax + 44], edx
.L1c5777:
	add rax, 4
	jmp .L1c5758
.L1c577d:
	xor eax, eax
	test esi, esi
	mov dword ptr [rbp - 44], r15d
	lea rdi, [rip + themes_data_2c4140]
	mov r8d, 16777215
	mov qword ptr [rbp - 56], r14
	setg al
	xor r15d, r15d
	lea r12, [4*rax + 4]
.L1c57a4:
	cmp r15, 168
	je .L1c57f9
	cmp byte ptr [rbx + 210], 71
	je .L1c57f3
	movsxd rax, dword ptr [r15 + rdi]
	lea rdx, [r12 + r15]
	mov ecx, dword ptr [r13 + 4*rax]
	and ecx, r8d
	cmp ecx, dword ptr [rdi + rdx]
	jne .L1c57f3
	lea rcx, [rip + data_2c17d0]
	mov r14, rdi
	lea rdi, [r13 + 4*rax]
	mov esi, dword ptr [rcx + 4*rax + 3120]
	call set_color_keep_alpha
	mov rdi, r14
	mov r14, qword ptr [rbp - 56]
	mov r8d, 16777215
.L1c57f3:
	add r15, 12
	jmp .L1c57a4
.L1c57f9:
	cmp dword ptr [rbx + 152], 1023410176
	jne .L1c580f
	mov dword ptr [rbx + 152], 1593835520
.L1c580f:
	mov r15d, dword ptr [rbp - 44]
	mov byte ptr [rbx + 210], 72
	jmp .L1c5892
.L1c581c:
	xor eax, eax
	lea rdx, [rip + themes_data_2c3d00]
.L1c5825:
	cmp rax, 5
	je .L1c5844
	movzx esi, byte ptr [rax + rdx + 80]
	cmp dword ptr [r12 + 4*rax], esi
	jne .L1c583f
	movzx esi, byte ptr [rax + rdx + 75]
	mov dword ptr [r12 + 4*rax], esi
.L1c583f:
	inc rax
	jmp .L1c5825
.L1c5844:
	xor eax, eax
	lea rdx, [rip + themes_data_2401cc]
	lea rsi, [rip + data_2c0380]
.L1c5854:
	cmp rax, 4
	je .L1c5882
	movzx edi, byte ptr [rax + rdx]
	mov r8d, dword ptr [rcx + 4*rdi]
	movsx r9d, word ptr [rsi + 2*rdi + 576]
	cmp r8d, r9d
	jne .L1c587d
	movsx r8d, word ptr [rsi + 2*rdi + 540]
	mov dword ptr [rcx + 4*rdi], r8d
.L1c587d:
	inc rax
	jmp .L1c5854
.L1c5882:
	mov byte ptr [rbx + 210], 75
	jmp .L1c5892
.L1c588b:
	mov byte ptr [rbx + 210], 67
.L1c5892:
	push 31
	pop rdi
	call start_theme_apply_delay
.L1c589a:
	call hash_appearance_state
	cmp eax, r15d
	je .L1c58b6
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 45
	or eax, 1
	mov dword ptr [rip + layout_save_due_at], eax
.L1c58b6:
	mov eax, dword ptr [rbx + 28]
	xor ecx, ecx
	cmp eax, 361
	cmovb ecx, eax
	mov dword ptr [rbx + 28], ecx
	mov dword ptr [rip + theme_accent_setting], ecx
	push 31
	pop rdi
	call request_menu_refresh
.L1c58d4:
	mov eax, dword ptr [rbx + 28]
	cmp eax, dword ptr [rip + theme_accent_setting]
	je .L1c58f0
	mov eax, dword ptr [rip + theme_accent_setting]
	mov dword ptr [rbx + 28], eax
	push 31
	pop rdi
	call start_theme_apply_delay
.L1c58f0:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 55
	jne .L1c59db
	cmp dword ptr [rip + is_menu_open], 0
	je .L1c59db
	call get_theme_traits
	mov r15, rax
	call get_theme_color_slot
	movzx r12d, byte ptr [r15]
	mov ecx, dword ptr [rip + color_edit_red]
	mov esi, dword ptr [rip + color_edit_green]
	shl ecx, 16
	shl esi, 8
	or esi, ecx
	or esi, dword ptr [rip + color_edit_blue]
	mov ecx, dword ptr [rip + themes_int_303218]
	cmp ecx, dword ptr [rip + theme_color_edit_value]
	jne .L1c59c1
	mov eax, eax
	xor r13d, r13d
	lea rdi, [r14 + 4*rax + 44]
	mov eax, 16777215
	and eax, dword ptr [rdi]
	cmp eax, esi
	je .L1c5963
	push 1
	pop r13
	call set_color_keep_alpha
.L1c5963:
	mov rdi, r15
	call theme_has_second_feature
	test eax, eax
	je .L1c599c
	add r14, 44
	mov eax, dword ptr [r14 + 4*r12]
	mov ecx, eax
	shr ecx, 24
	cmp ecx, dword ptr [rip + color_edit_alpha]
	je .L1c599c
	mov ecx, dword ptr [rip + color_edit_alpha]
	and eax, 16777215
	shl ecx, 24
	or eax, ecx
	mov dword ptr [r14 + 4*r12], eax
	push 1
	pop r13
.L1c599c:
	test byte ptr [r15 + 1], 4
	je .L1c59ba
	mov eax, dword ptr [rbx + 40]
	movzx ecx, byte ptr [r15]
	shrx edx, eax, ecx
	and edx, 1
	cmp edx, dword ptr [rip + theme_flag_edit_value]
	jne .L1c59cb
.L1c59ba:
	test r13d, r13d
	jne .L1c59d1
	jmp .L1c59db
.L1c59c1:
	call load_color_edit_channels
	jmp .L1c5ab2
.L1c59cb:
	btc eax, ecx
	mov dword ptr [rbx + 40], eax
.L1c59d1:
	movzx edi, byte ptr [r15 + 2]
	call start_theme_apply_delay
.L1c59db:
	mov eax, dword ptr [rip + theme_save_state]
	cmp eax, 7
	jne .L1c5a4e
	call get_old_loader_block
	test rax, rax
	je .L1c5a04
	mov ecx, dword ptr [rax + 56]
	cmp ecx, dword ptr [rax + 48]
	jne .L1c5a12
	mov ecx, dword ptr [rax + 72]
	shr ecx, 31
	lea ecx, [rcx + rcx + 4]
	jmp .L1c5a26
.L1c5a04:
	mov dword ptr [rip + theme_save_state], 1
	xor esi, esi
	jmp .L1c5a2f
.L1c5a12:
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rax + 4]
	cmp ecx, 300
	jb .L1c5a4e
	push 8
	pop rcx
.L1c5a26:
	mov dword ptr [rip + theme_save_state], ecx
	mov esi, dword ptr [rax + 72]
.L1c5a2f:
	lea rdi, [rip + aThemeSaveAckD]
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 53
	jne .L1c5a4e
	inc dword ptr [rip + game_native_call_count]
.L1c5a4e:
	cmp dword ptr [rip + int_2f6d44], 0
	je .L1c5a78
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + int_2f6d44]
	cmp eax, 91
	jl .L1c5a78
	mov dword ptr [rip + int_2f6d44], 0
	inc dword ptr [rip + game_native_call_count]
.L1c5a78:
	cmp dword ptr [rip + theme_apply_due_at], 0
	je .L1c5ab2
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rip + theme_apply_due_at]
	js .L1c5ab2
	mov rdi, rbx
	mov dword ptr [rip + theme_apply_due_at], 0
	call save_theme_file
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 53
	jne .L1c5ab2
	inc dword ptr [rip + game_native_call_count]
.L1c5ab2:
	add rsp, 552
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sync_theme_config, . - sync_theme_config
.endif

// Acts on theme page options: presets, reset, colour changes and Photo Mode.
.ifndef FROM_C_handle_theme_option
	.section .text.handle_theme_option,"ax",@progbits
	.globl handle_theme_option
	.type handle_theme_option,@function
handle_theme_option:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 472
	mov r15, rdi
	call get_theme_settings_block
	mov r14, rax
	call get_theme_traits
	mov edx, dword ptr [r15 + 4]
	mov rbx, rax
	mov eax, edx
	sar eax, 8
	lea ecx, [rax - 1]
	cmp ecx, 9
	ja .L1c993b
	lea rsi, [rip + jpt_1C965B]
	movzx r13d, byte ptr [rbx]
	mov r12b, byte ptr [rbx + 1]
	lea rdi, [r14 + 8]
	movzx r15d, dl
	movsxd rcx, dword ptr [rsi + 4*rcx]
	add rcx, rsi
	jmp rcx
	xor ecx, ecx
	cmp eax, 9
	sete cl
	xor ecx, 3
	jmp .L1c9875
	mov esi, dword ptr [r14 + 36]
	lea rdi, [rbp - 500]
	call apply_gui_preset_values
	lea eax, [4*r13]
	mov ecx, dword ptr [rbp + rax - 464]
	mov dword ptr [r14 + rax + 44], ecx
	test r12b, 1
	je .L1c96ab
	lea eax, [4*r13]
	mov ecx, dword ptr [rbp + rax - 460]
	mov dword ptr [r14 + rax + 48], ecx
.L1c96ab:
	test byte ptr [rbx + 1], 4
	je .L1c9932
	push 1
	pop rax
	mov ecx, dword ptr [r14 + 40]
	shlx eax, eax, r13d
	and eax, dword ptr [rbp - 468]
	btr ecx, r13d
	or eax, ecx
	mov dword ptr [r14 + 40], eax
	jmp .L1c9932
	cmp r15d, 32
	jne .L1c96e9
	cmp dword ptr [rip + is_theme_editing_ready], 0
	je .L1c98fb
.L1c96e9:
	cmp r15d, dword ptr [r14 + 36]
	je .L1c9711
	mov edi, r15d
	call theme_has_picture
	test eax, eax
	je .L1c9711
	call can_capture_photo_theme
	test eax, eax
	je .L1c9711
	cmp dword ptr [rip + is_theme_picture_change_pending], 0
	je .L1c9951
.L1c9711:
	mov edi, r15d
	call apply_theme_gui_preset
	jmp .L1c993b
	movabs rax, 4299163713
	bt rax, r15
	jb .L1c98e9
	mov eax, r15d
	push 1
	pop rcx
	lea rax, [rax + 2*rax]
	lea rdx, [rip + data_27f5d0]
	shlx rcx, rcx, r15
	mov r15, r14
	movzx eax, byte ptr [rdx + rax]
	movabs rdx, 124548478776
	add r15, 44
	test rcx, rdx
	setne cl
	test r12b, 1
	sete dl
	mov r14d, dword ptr [r14 + 4*rax + 44]
	or dl, cl
	je .L1c9911
	call get_theme_color_slot
	mov eax, eax
	mov esi, r14d
	lea rdi, [r15 + 4*rax]
	jmp .L1c992d
	test r12b, 1
	je .L1c98e9
	mov esi, dword ptr [r14 + 4*r13 + 48]
	mov r12d, dword ptr [r14 + 4*r13 + 44]
	lea rdi, [r14 + 4*r13 + 44]
	lea r15, [r14 + 4*r13 + 48]
	call set_color_keep_alpha
	mov rdi, r15
	jmp .L1c992a
	push 1
	pop rdx
	mov esi, r15d
	call load_theme_colors
	cmp r15d, 10
	jne .L1c9890
	xor eax, eax
	lea rcx, [rip + theme_custom_colors]
	lea rdx, [rip + header_picture_load_states]
	lea rsi, [rip + theme_second_values]
.L1c97e1:
	cmp rax, 8
	je .L1c98a0
	mov dword ptr [rax + rcx], 2142403185
	mov dword ptr [rax + rdx], 2
	mov dword ptr [rax + rsi], 1
	add rax, 4
	jmp .L1c97e1
	call get_theme_color_slot
	lea rcx, [rip + data_2c1720]
	mov eax, eax
	mov esi, dword ptr [rcx + 4*r15]
	lea rdi, [r14 + 4*rax + 44]
	jmp .L1c992d
	cmp dword ptr [rip + int_2f6d44], 0
	je .L1c98d4
	xor ebx, ebx
	mov dword ptr [rip + int_2f6d44], ebx
	mov esi, dword ptr [r14 + 36]
	call apply_gui_preset_values
	lea rax, [rip + header_picture_load_states]
	lea rcx, [rip + theme_toggle_values]
	lea rdx, [rip + theme_second_values]
	xor esi, esi
	mov dword ptr [rip + theme_accent_setting], ebx
.L1c985d:
	cmp rsi, 8
	je .L1c9880
	mov dword ptr [rsi + rax], ebx
	mov dword ptr [rsi + rcx], ebx
	mov dword ptr [rsi + rdx], ebx
	add rsi, 4
	jmp .L1c985d
	push 1
	pop rcx
.L1c9875:
	mov dword ptr [rip + config_theme_value], ecx
	jmp .L1c993b
.L1c9880:
	lea rdi, [rip + aThemeReset]
	xor eax, eax
	call write_log_line
	jmp .L1c98cf
.L1c9890:
	xor eax, eax
	mov dword ptr [rip + int_2f5304], eax
	mov dword ptr [rip + header_picture_load_states], eax
	jmp .L1c98af
.L1c98a0:
	push 2
	pop rax
	mov dword ptr [rip + themes_int_2f6a40], eax
	mov dword ptr [rip + theme_toggle_values], eax
.L1c98af:
	lea rdi, [rip + aLeonidaDefault_0]
	mov esi, r15d
	call skip_to_nth_string
	mov rsi, rax
	lea rdi, [rip + aThemePresetS]
	xor eax, eax
	call write_log_line
.L1c98cf:
	push 31
	pop rdi
	jmp .L1c9936
.L1c98d4:
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
	mov dword ptr [rip + int_2f6d44], eax
	inc dword ptr [rip + game_native_call_count]
.L1c98e9:
	add rsp, 472
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1c98fb:
	lea rdi, [rip + aOpenPhotoStudi_1]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L1c993b
.L1c9911:
	mov r12d, dword ptr [r15 + 4*rax + 4]
	mov r13d, r13d
	mov esi, r14d
	lea rdi, [r15 + 4*r13]
	call set_color_keep_alpha
	lea rdi, [r15 + 4*r13 + 4]
.L1c992a:
	mov esi, r12d
.L1c992d:
	call set_color_keep_alpha
.L1c9932:
	movzx edi, byte ptr [rbx + 2]
.L1c9936:
	call start_theme_apply_delay
.L1c993b:
	add rsp, 472
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp load_color_edit_channels
.L1c9951:
	lea eax, [r15 + 1]
	mov dword ptr [rip + header_picture_index], eax
	mov dword ptr [rip + theme_picture_requested_index], eax
	jmp .L1c993b
	.size handle_theme_option, . - handle_theme_option
.endif

// Sets a frame stamp 45 frames ahead for the theme change.
.ifndef FROM_C_start_theme_apply_delay
	.section .text.start_theme_apply_delay,"ax",@progbits
	.globl start_theme_apply_delay
	.type start_theme_apply_delay,@function
start_theme_apply_delay:
	push rbp
	mov rbp, rsp
	call request_menu_refresh
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 45
	or eax, 1
	mov dword ptr [rip + theme_apply_due_at], eax
	pop rbp
	ret
	.size start_theme_apply_delay, . - start_theme_apply_delay
.endif

// Says whether the game photo state allows opening Photo Mode now.
.ifndef FROM_C_can_capture_photo_theme
	.section .text.can_capture_photo_theme,"ax",@progbits
	.globl can_capture_photo_theme
	.type can_capture_photo_theme,@function
can_capture_photo_theme:
	push rbp
	mov rbp, rsp
	call get_helper_media_block
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	je .L1ccbf1
	cmp dword ptr [rcx + 4], 0
	je .L1ccbf1
	cmp byte ptr [rip + byte_2f532c], 0
	jne .L1ccbf1
	cmp dword ptr [rip + header_picture_override], 0
	jne .L1ccbf1
	cmp dword ptr [rip + header_picture_load_states], 0
	jne .L1ccbf1
	xor eax, eax
	cmp dword ptr [rip + int_2f5304], 0
	sete al
.L1ccbf1:
	pop rbp
	ret
	.size can_capture_photo_theme, . - can_capture_photo_theme
.endif

// Applies a chosen GUI preset to the theme, pushes its colours and logs it.
.ifndef FROM_C_apply_theme_gui_preset
	.section .text.apply_theme_gui_preset,"ax",@progbits
	.globl apply_theme_gui_preset
	.type apply_theme_gui_preset,@function
apply_theme_gui_preset:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	call get_theme_settings_block
	lea rdi, [rax + 8]
	mov esi, ebx
	mov r14, rax
	call apply_gui_preset_values
	mov eax, dword ptr [rip + theme_accent_setting]
	mov dword ptr [r14 + 28], eax
	mov edi, dword ptr [r14 + 36]
	call push_theme_colors_to_shared
	xor eax, eax
	mov dword ptr [rip + is_theme_picture_change_pending], 1
	lea rdi, [rip + aThemeGuiD]
	mov esi, ebx
	mov dword ptr [rip + header_picture_index], eax
	mov dword ptr [rip + theme_picture_requested_index], eax
	xor eax, eax
	call write_log_line
	push 31
	pop rdi
	pop rbx
	pop r14
	pop rbp
	jmp start_theme_apply_delay
	.size apply_theme_gui_preset, . - apply_theme_gui_preset
.endif

// Replaces the RGB part of a colour and keeps its alpha.
.ifndef FROM_C_set_color_keep_alpha
	.section .text.set_color_keep_alpha,"ax",@progbits
	.globl set_color_keep_alpha
	.type set_color_keep_alpha,@function
set_color_keep_alpha:
	movzx eax, byte ptr [rdi + 3]
	and esi, 16777215
	shl eax, 24
	or esi, eax
	mov dword ptr [rdi], esi
	ret
	.size set_color_keep_alpha, . - set_color_keep_alpha
.endif

// Returns which theme colour slot is being edited.
.ifndef FROM_C_get_theme_color_slot
	.section .text.get_theme_color_slot,"ax",@progbits
	.globl get_theme_color_slot
	.type get_theme_color_slot,@function
get_theme_color_slot:
	push rbp
	mov rbp, rsp
	call get_theme_traits
	mov rcx, rax
	movzx edx, byte ptr [rax]
	xor eax, eax
	test byte ptr [rcx + 1], 1
	je .L1ccc8b
	xor eax, eax
	cmp dword ptr [rip + theme_color_edit_value], 0
	setne al
.L1ccc8b:
	add eax, edx
	pop rbp
	ret
	.size get_theme_color_slot, . - get_theme_color_slot
.endif

// Fills the theme structure with the values of the chosen GUI preset.
.ifndef FROM_C_apply_gui_preset_values
	.section .text.apply_gui_preset_values,"ax",@progbits
	.globl apply_gui_preset_values
	.type apply_gui_preset_values,@function
apply_gui_preset_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov edi, esi
	mov r14d, esi
	call is_video_theme_index
	mov rdi, rbx
	mov esi, eax
	call reset_theme_settings
	cmp r14d, 23
	je .L1ccceb
	cmp r14d, 32
	je .L1ccceb
	cmp r14d, 55
	jne .L1ccd13
	mov dword ptr [rbx + 8], 12
	mov dword ptr [rbx + 16], 13
	mov edi, dword ptr [rbx + 60]
	push 35
	pop rdx
	mov esi, 16777215
	call mix_colors
	or eax, 1677721600
	mov dword ptr [rbx + 168], eax
.L1ccceb:
	mov dword ptr [rbx + 28], r14d
.L1cccef:
	mov r15d, r14d
	cmp r14d, 55
	ja .L1ccd1a
	movabs rax, 36028801322319872
	bt rax, r15
	jae .L1ccd1a
.L1ccd08:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L1ccd13:
	test r14d, r14d
	jg .L1cccef
	jmp .L1ccd08
.L1ccd1a:
	mov esi, dword ptr [rip + menu_sub_tab_index]
	mov edi, r14d
	call is_theme_allowed
	test eax, eax
	je .L1ccd08
	imul rcx, r15, 156
	lea rax, [rip + data_2c17d0]
	add rax, rcx
	push -39
	pop rcx
.L1ccd40:
	test rcx, rcx
	je .L1ccd54
	mov edx, dword ptr [rax + 4*rcx]
	mov dword ptr [rbx + 4*rcx + 192], edx
	inc rcx
	jmp .L1ccd40
.L1ccd54:
	lea rcx, [r15 + 4*r15]
	lea rax, [rip + themes_data_2c3d00]
	add rax, rcx
	xor ecx, ecx
.L1ccd64:
	cmp rcx, 5
	je .L1ccd7d
	cmp byte ptr [rax - 5], 0
	je .L1ccd7d
	movzx edx, byte ptr [rax + rcx - 5]
	mov dword ptr [rbx + 4*rcx], edx
	inc rcx
	jmp .L1ccd64
.L1ccd7d:
	lea rax, [rip + themes_data_2c3e40]
	mov eax, dword ptr [rax + 4*r15 - 4]
	mov dword ptr [rbx + 32], eax
	mov dword ptr [rbx + 28], r14d
	cmp r14d, 50
	je .L1cce0c
	cmp r14d, 48
	je .L1ccdc2
	cmp r14d, 40
	jne .L1cce28
	push 19
	pop rax
.L1ccda9:
	cmp rax, 22
	je .L1ccdbd
	cmp rax, 26
	je .L1cce28
	mov dword ptr [rbx + 4*rax + 36], 1692982990
.L1ccdbd:
	inc rax
	jmp .L1ccda9
.L1ccdc2:
	push 28
	pop rax
.L1ccdc5:
	cmp rax, 34
	je .L1ccdd7
	mov dword ptr [rbx + 4*rax], 1679235099
	inc rax
	jmp .L1ccdc5
.L1ccdd7:
	movabs rax, 7205868020904977259
	movabs rcx, 7249559142652732105
	mov rdi, rbx
	xor esi, esi
	mov dword ptr [rbx + 124], 1684235115
	mov qword ptr [rbx + 132], rax
	mov qword ptr [rbx + 180], rcx
	call apply_preset_color_overrides
	jmp .L1cce28
.L1cce0c:
	movabs rcx, 6636352256356002494
	mov rdi, rbx
	or eax, 1
	mov qword ptr [rbx + 36], rcx
	mov dword ptr [rbx + 32], eax
	call migrate_old_theme_colors
.L1cce28:
	mov edi, r14d
	call is_picture_theme_index
	test eax, eax
	je .L1cce3b
	mov byte ptr [rbx + 202], 73
.L1cce3b:
	cmp r14d, 5
	je .L1cce63
	cmp r14d, 16
	je .L1cce5b
	cmp r14d, 21
	je .L1cce5f
	cmp r14d, 34
	jne .L1ccd08
	mov al, 86
	jmp .L1cce65
.L1cce5b:
	mov al, 75
	jmp .L1cce65
.L1cce5f:
	mov al, 72
	jmp .L1cce65
.L1cce63:
	mov al, 67
.L1cce65:
	mov byte ptr [rbx + 202], al
	jmp .L1ccd08
	.size apply_gui_preset_values, . - apply_gui_preset_values
.endif

// Splits the edited theme colour into the slider values shown on the page.
.ifndef FROM_C_load_color_edit_channels
	.section .text.load_color_edit_channels,"ax",@progbits
	.globl load_color_edit_channels
	.type load_color_edit_channels,@function
load_color_edit_channels:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call get_theme_traits
	mov r14, rax
	call get_theme_settings_block
	mov rbx, rax
	call get_theme_color_slot
	mov eax, eax
	mov ecx, 2064
	mov edx, 255
	mov eax, dword ptr [rbx + 4*rax + 44]
	bextr ecx, eax, ecx
	mov dword ptr [rip + color_edit_red], ecx
	mov ecx, eax
	and eax, edx
	shr ecx, 8
	and ecx, edx
	mov dword ptr [rip + color_edit_green], ecx
	mov dword ptr [rip + color_edit_blue], eax
	movzx eax, byte ptr [r14]
	movzx ecx, byte ptr [rbx + 4*rax + 47]
	mov dword ptr [rip + color_edit_alpha], ecx
	xor ecx, ecx
	test byte ptr [r14 + 1], 4
	je .L1ccedd
	shrx ecx, dword ptr [rbx + 40], eax
	and ecx, 1
.L1ccedd:
	mov dword ptr [rip + theme_flag_edit_value], ecx
	mov eax, dword ptr [rip + theme_color_edit_value]
	mov dword ptr [rip + themes_int_303218], eax
	inc dword ptr [rip + game_native_call_count]
	pop rbx
	pop r14
	pop rbp
	ret
	.size load_color_edit_channels, . - load_color_edit_channels
.endif

// Writes the preset's colour table into the shared memory palette.
.ifndef FROM_C_push_theme_colors_to_shared
	.section .text.push_theme_colors_to_shared,"ax",@progbits
	.globl push_theme_colors_to_shared
	.type push_theme_colors_to_shared,@function
push_theme_colors_to_shared:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test edi, edi
	mov ecx, edi
	mov ebx, edi
	lea r13, [rip + themes_data_2c12b0]
	lea r14, [rip + themes_data_2c1780]
	movabs r15, 627065227364
	setg al
	cmp edi, 32
	setne dl
	imul rcx, rcx, 36
	xor r12d, r12d
	and dl, al
	lea rax, [rip + data_2c0380]
	mov byte ptr [rbp - 41], dl
	add rax, rcx
	mov qword ptr [rbp - 56], rax
.L1ccf5a:
	cmp r12, 17
	je .L1ccf9e
	cmp r12, 18
	je .L1ccfab
	mov edi, ebx
	call is_theme_excluded
	test eax, eax
	je .L1ccf76
	mov eax, dword ptr [r14]
	jmp .L1ccf9a
.L1ccf76:
	cmp byte ptr [rbp - 41], 0
	je .L1ccf96
	mov edi, ebx
	push 1
	pop rsi
	call is_theme_allowed
	test eax, eax
	je .L1ccf96
	mov rax, qword ptr [rbp - 56]
	movsx eax, word ptr [rax + 2*r12 - 36]
	jmp .L1ccf9a
.L1ccf96:
	mov eax, dword ptr [r13]
.L1ccf9a:
	mov dword ptr [r15 + 4*r12], eax
.L1ccf9e:
	inc r12
	add r13, 4
	add r14, 4
	jmp .L1ccf5a
.L1ccfab:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size push_theme_colors_to_shared, . - push_theme_colors_to_shared
.endif

// Replaces old default colour values in a loaded theme with newer ones.
.ifndef FROM_C_migrate_old_theme_colors
	.section .text.migrate_old_theme_colors,"ax",@progbits
	.globl migrate_old_theme_colors
	.type migrate_old_theme_colors,@function
migrate_old_theme_colors:
	cmp dword ptr [rdi + 52], 1678970157
	jne .L1ccff4
	cmp dword ptr [rdi + 56], 1678970157
	jne .L1ccff4
	mov ecx, dword ptr [rdi + 36]
	mov esi, 16777215
	and esi, dword ptr [rdi + 40]
	mov eax, dword ptr [rdi + 32]
	mov edx, ecx
	and edx, 4278190080
	or esi, edx
	mov dword ptr [rdi + 52], esi
	mov dword ptr [rdi + 56], ecx
	test al, 1
	je .L1ccff4
	or eax, 16
	mov dword ptr [rdi + 32], eax
.L1ccff4:
	cmp dword ptr [rdi + 60], 1683096497
	jne .L1cd004
	mov dword ptr [rdi + 60], 592577457
.L1cd004:
	cmp dword ptr [rdi + 148], 671088640
	jne .L1cd01a
	mov dword ptr [rdi + 148], 1511591735
.L1cd01a:
	mov byte ptr [rdi + 202], 80
	ret
	.size migrate_old_theme_colors, . - migrate_old_theme_colors
.endif

// Overwrites theme colours from a preset table, optionally only those still at default.
.ifndef FROM_C_apply_preset_color_overrides
	.section .text.apply_preset_color_overrides,"ax",@progbits
	.globl apply_preset_color_overrides
	.type apply_preset_color_overrides,@function
apply_preset_color_overrides:
	push 8
	pop rax
	lea rcx, [rip + themes_data_2c3f40]
.L1cd02c:
	cmp rax, 224
	je .L1cd058
	movzx edx, byte ptr [rax + rcx - 8]
	test esi, esi
	je .L1cd049
	mov r8d, dword ptr [rdi + 4*rdx + 36]
	cmp r8d, dword ptr [rax + rcx - 4]
	jne .L1cd052
.L1cd049:
	mov r8d, dword ptr [rax + rcx]
	mov dword ptr [rdi + 4*rdx + 36], r8d
.L1cd052:
	add rax, 12
	jmp .L1cd02c
.L1cd058:
	test esi, esi
	je .L1cd07a
	mov eax, dword ptr [rdi + 144]
	cmp eax, 1693643511
	je .L1cd070
	cmp eax, 1691801824
	jne .L1cd07a
.L1cd070:
	mov dword ptr [rdi + 144], 1688315829
.L1cd07a:
	mov byte ptr [rdi + 202], 77
	ret
	.size apply_preset_color_overrides, . - apply_preset_color_overrides
.endif

// Writes the default colour table and marker into shared memory.
.ifndef FROM_C_reset_shared_palette
	.section .text.reset_shared_palette,"ax",@progbits
	.globl reset_shared_palette
	.type reset_shared_palette,@function
reset_shared_palette:
	movabs rax, 627065227360
	xor ecx, ecx
	lea rdx, [rip + themes_data_2c12b0]
.L1cdb28:
	cmp rcx, 72
	je .L1cdb3b
	mov esi, dword ptr [rcx + rdx]
	mov dword ptr [rax + rcx + 4], esi
	add rcx, 4
	jmp .L1cdb28
.L1cdb3b:
	mov dword ptr [rax], 844710220
	ret
	.size reset_shared_palette, . - reset_shared_palette
.endif

// Saves the theme with header and checksum to theme.cfg.
.ifndef FROM_C_save_theme_file
	.section .text.save_theme_file,"ax",@progbits
	.globl save_theme_file
	.type save_theme_file,@function
save_theme_file:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 472
	push 12
	pop rax
.L1cdc65:
	cmp rax, 472
	je .L1cdc7d
	mov cl, byte ptr [rdi + rax - 4]
	mov byte ptr [rbp + rax - 480], cl
	inc rax
	jmp .L1cdc65
.L1cdc7d:
	lea rbx, [rbp - 468]
	movabs rax, 129478494408692812
	mov esi, 460
	mov rdi, rbx
	mov qword ptr [rbx - 12], rax
	call compute_fnv1a_checksum
	lea rsi, [rip + aDataLeonidaCon_3]
	lea rdx, [rbp - 480]
	xor edi, edi
	mov ecx, 472
	mov dword ptr [rbx - 4], eax
	call save_file_or_queue
	cmp eax, -1
	je .L1cdcca
	cmp eax, 1
	jne .L1cdccf
	push 7
	jmp .L1cdccc
.L1cdcca:
	push 1
.L1cdccc:
	pop rcx
	jmp .L1cdcd8
.L1cdccf:
	mov ecx, eax
	shr ecx, 31
	lea ecx, [rcx + rcx + 4]
.L1cdcd8:
	mov esi, eax
	lea rdi, [rip + aThemeSaveD]
	xor eax, eax
	mov dword ptr [rip + theme_save_state], ecx
	call write_log_line
	add rsp, 472
	pop rbx
	pop rbp
	ret
	.size save_theme_file, . - save_theme_file
.endif

// Replaces outdated colours in the shared palette for certain presets.
.ifndef FROM_C_migrate_old_palette_values
	.section .text.migrate_old_palette_values,"ax",@progbits
	.globl migrate_old_palette_values
	.type migrate_old_palette_values,@function
migrate_old_palette_values:
	movabs rax, 627065227372
	mov ecx, dword ptr [rax + 16]
	cmp ecx, 190
	jne .L1cf41b
	mov ecx, edi
	lea rdx, [rip + data_2c0380]
	imul rcx, rcx, 36
	movsx ecx, word ptr [rcx + rdx - 24]
	mov dword ptr [rax + 16], ecx
.L1cf41b:
	cmp edi, 48
	je .L1cf42d
	cmp edi, 50
	jne .L1cf45f
	mov dword ptr [rax + 32], 1
	ret
.L1cf42d:
	mov dword ptr [rax + 28], 0
	mov ecx, dword ptr [rax]
	cmp ecx, 19
	jne .L1cf441
	mov dword ptr [rax], 15
.L1cf441:
	mov ecx, dword ptr [rax + 20]
	cmp ecx, 56
	jne .L1cf450
	mov dword ptr [rax + 20], 72
.L1cf450:
	mov ecx, dword ptr [rax + 24]
	cmp ecx, 15
	jne .L1cf45f
	mov dword ptr [rax + 24], 16
.L1cf45f:
	ret
	.size migrate_old_palette_values, . - migrate_old_palette_values
.endif

// Unsure: says whether a picture effect applies for a slot under the current theme.
.ifndef FROM_C_is_theme_effect_enabled
	.section .text.is_theme_effect_enabled,"ax",@progbits
	.globl is_theme_effect_enabled
	.type is_theme_effect_enabled,@function
is_theme_effect_enabled:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, edi
	lea rcx, [rip + header_picture_load_states]
	mov eax, dword ptr [rcx + 4*rax]
	push 1
	pop rbx
	cmp eax, 1
	je .L1f5eff
	mov r14d, edi
	call is_picture_feature_enabled
	test eax, eax
	je .L1f5efd
	test r14d, r14d
	je .L1f5eff
	xor ebx, ebx
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	sete bl
	jmp .L1f5eff
.L1f5efd:
	xor ebx, ebx
.L1f5eff:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_theme_effect_enabled, . - is_theme_effect_enabled
.endif

// Returns the theme's opacity byte divided by 100.
.ifndef FROM_C_get_theme_opacity
	.section .text.get_theme_opacity,"ax",@progbits
	.globl get_theme_opacity
	.type get_theme_opacity,@function
get_theme_opacity:
	push rbp
	mov rbp, rsp
	call get_theme_color_173f76
	shr eax, 24
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + long_2436a8]
	pop rbp
	ret
	.size get_theme_opacity, . - get_theme_opacity
.endif

// Stores two neighbouring theme colours for later blending.
.ifndef FROM_C_load_gradient_colors
	.section .text.load_gradient_colors,"ax",@progbits
	.globl load_gradient_colors
	.type load_gradient_colors,@function
load_gradient_colors:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_shifted_accent_color
	inc ebx
	mov dword ptr [rip + accent_color_secondary], eax
	mov edi, ebx
	call get_shifted_accent_color
	mov dword ptr [rip + accent_color_primary], eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size load_gradient_colors, . - load_gradient_colors
.endif

// Blends the two stored colours at a position from 0 to 1.
.ifndef FROM_C_sample_theme_gradient
	.section .text.sample_theme_gradient,"ax",@progbits
	.globl sample_theme_gradient
	.type sample_theme_gradient,@function
sample_theme_gradient:
	vmovsd xmm1, qword ptr [rip + long_243370]
	mov edi, dword ptr [rip + accent_color_secondary]
	mov esi, dword ptr [rip + accent_color_primary]
	vxorpd xmm2, xmm2, xmm2
	vminsd xmm1, xmm1, xmm0
	vcmpltsd xmm0, xmm0, xmm2
	vandnpd xmm0, xmm0, xmm1
	jmp blend_colors
	.size sample_theme_gradient, . - sample_theme_gradient
.endif

// Unsure: returns which built in font applies for a theme kind and role.
.ifndef FROM_C_get_theme_font_index
	.section .text.get_theme_font_index,"ax",@progbits
	.globl get_theme_font_index
	.type get_theme_font_index,@function
get_theme_font_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, edi
	call get_active_theme_id
	push -1
	pop rbx
	cmp qword ptr [rip + menu_bitmap_target], 0
	je .L1fce5d
	mov edi, eax
	mov r15d, eax
	call does_theme_kind_use_font
	test eax, eax
	je .L1fce5d
	call get_theme_settings_block
	movsxd rcx, r15d
	lea rsi, [rip + themes_data_2c3d00]
	mov edx, r14d
	lea rcx, [rcx + 4*rcx]
	add rsi, rcx
	movzx ecx, byte ptr [rdx + rsi - 5]
	cmp dword ptr [rax + 4*rdx + 8], ecx
	jne .L1fce5d
	xor r15d, 1
	xor r14d, 1
	or r14d, r15d
	jne .L1fce4c
	push 1
	jmp .L1fce5c
.L1fce4c:
	cmp ecx, 12
	je .L1fce5a
	cmp ecx, 19
	jne .L1fce6a
	push 2
	jmp .L1fce5c
.L1fce5a:
	push 3
.L1fce5c:
	pop rbx
.L1fce5d:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L1fce6a:
	xor ebx, ebx
	cmp ecx, 26
	sete bl
	jmp .L1fce5d
	.size get_theme_font_index, . - get_theme_font_index
.endif

// Says whether a theme kind draws with its own fonts.
.ifndef FROM_C_does_theme_kind_use_font
	.section .text.does_theme_kind_use_font,"ax",@progbits
	.globl does_theme_kind_use_font
	.type does_theme_kind_use_font,@function
does_theme_kind_use_font:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	push 1
	pop rbx
	cmp edi, 1
	je .L1fd192
	mov r14d, edi
	cmp edi, 6
	je .L1fd192
	mov edi, r14d
	call is_special_theme
	test eax, eax
	jne .L1fd192
	cmp r14d, 54
	ja .L1fd199
	mov eax, r14d
	movabs rcx, 31525205981528064
	bt rcx, rax
	jae .L1fd199
.L1fd192:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
.L1fd199:
	xor ebx, ebx
	cmp r14d, 18
	sete bl
	jmp .L1fd192
	.size does_theme_kind_use_font, . - does_theme_kind_use_font
.endif

// Returns the first of three theme colours that is bright enough, else white.
.ifndef FROM_C_pick_bright_theme_color
	.section .text.pick_bright_theme_color,"ax",@progbits
	.globl pick_bright_theme_color
	.type pick_bright_theme_color,@function
pick_bright_theme_color:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	xor r14d, r14d
	mov r15d, 2064
	mov r12d, 255
.L1fe777:
	cmp r14, 3
	je .L1fe7b9
	movzx edi, byte ptr [rbx + r14]
	call get_shifted_accent_color
	mov edx, eax
	mov esi, eax
	bextr ecx, eax, r15d
	inc r14
	shr edx, 8
	and esi, r12d
	imul ecx, ecx, 299
	and edx, r12d
	imul esi, esi, 114
	imul edx, edx, 587
	add esi, ecx
	add esi, edx
	cmp esi, 64000
	jb .L1fe777
	jmp .L1fe7be
.L1fe7b9:
	mov eax, 16777215
.L1fe7be:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size pick_bright_theme_color, . - pick_bright_theme_color
.endif

// Returns a theme opacity chosen by a setting.
.ifndef FROM_C_get_panel_opacity
	.section .text.get_panel_opacity,"ax",@progbits
	.globl get_panel_opacity
	.type get_panel_opacity,@function
get_panel_opacity:
	push rbp
	mov rbp, rsp
	call theme_shows_header_option
	lea edi, [rax + rax]
	pop rbp
	jmp get_theme_opacity
	.size get_panel_opacity, . - get_panel_opacity
.endif

// Returns a lightened version of theme colour six.
.ifndef FROM_C_get_light_accent_color
	.section .text.get_light_accent_color,"ax",@progbits
	.globl get_light_accent_color
	.type get_light_accent_color,@function
get_light_accent_color:
	push rbp
	mov rbp, rsp
	push 6
	pop rdi
	call get_shifted_accent_color
	push 24
	pop rdx
	mov edi, eax
	mov esi, 16777215
	pop rbp
	jmp mix_colors
	.size get_light_accent_color, . - get_light_accent_color
.endif

// Unsure: says whether the theme's two header colours are equal and effects off.
.ifndef FROM_C_is_plain_header_color
	.section .text.is_plain_header_color,"ax",@progbits
	.globl is_plain_header_color
	.type is_plain_header_color,@function
is_plain_header_color:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movabs rax, 627065227400
	cmp dword ptr [rax], 0
	je .L20e1cf
	xor edi, edi
	xor ebx, ebx
	call is_theme_effect_enabled
	test eax, eax
	jne .L20e1d1
	call get_theme_settings_block
	cmp dword ptr [rax + 8], 13
	jne .L20e1d1
	push 12
	pop rdi
	call get_shifted_accent_color
	mov r14d, eax
	push 13
	pop rdi
	call get_shifted_accent_color
	xor ebx, ebx
	cmp r14d, eax
	sete bl
	jmp .L20e1d1
.L20e1cf:
	xor ebx, ebx
.L20e1d1:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_plain_header_color, . - is_plain_header_color
.endif

// Returns one flag bit of the current theme's style record.
.ifndef FROM_C_get_theme_style_flag
	.section .text.get_theme_style_flag,"ax",@progbits
	.globl get_theme_style_flag
	.type get_theme_style_flag,@function
get_theme_style_flag:
	push rbp
	mov rbp, rsp
	call filter_theme_id
	cdqe
	lea rcx, [rip + data_2bee30]
	shl rax, 4
	movzx eax, byte ptr [rax + rcx + 10]
	and eax, 64
	pop rbp
	ret
	.size get_theme_style_flag, . - get_theme_style_flag
.endif

// Says whether theme colour 27 is one specific value.
.ifndef FROM_C_is_default_accent_color
	.section .text.is_default_accent_color,"ax",@progbits
	.globl is_default_accent_color
	.type is_default_accent_color,@function
is_default_accent_color:
	push rbp
	mov rbp, rsp
	push 27
	pop rdi
	call get_theme_color_173f76
	xor ecx, ecx
	cmp eax, 1688315829
	sete cl
	mov eax, ecx
	pop rbp
	ret
	.size is_default_accent_color, . - is_default_accent_color
.endif

// Unsure: adds flag bits to a colour value depending on page kind.
.ifndef FROM_C_pack_color_argument
	.section .text.pack_color_argument,"ax",@progbits
	.globl pack_color_argument
	.type pack_color_argument,@function
pack_color_argument:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, esi
	mov ebx, edi
	call get_active_theme_id
	xor r15d, r15d
	cmp eax, 14
	jne .L21e1fd
	mov r15d, 33554432
	test r14d, r14d
	je .L21e1fd
	push 38
	pop rdi
	call get_theme_color_173f76
	cmp eax, 1694498815
	je .L21e1fd
	push 38
	pop rdi
	call get_shifted_accent_color
	xor r15d, r15d
	cmp ebx, eax
	setne r15b
	shl r15d, 25
.L21e1fd:
	or ebx, r15d
	or ebx, 16777216
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size pack_color_argument, . - pack_color_argument
.endif

// Rebuilds a theme copy when the current preset changes.
.ifndef FROM_C_cache_theme_for_style
	.section .text.cache_theme_for_style,"ax",@progbits
	.globl cache_theme_for_style
	.type cache_theme_for_style,@function
cache_theme_for_style:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call get_selected_theme_id
	cmp eax, dword ptr [rip + themes_int_2cd2c4]
	je .L21f3ae
	lea rdi, [rip + gui_preset_values]
	mov esi, eax
	mov ebx, eax
	call apply_gui_preset_values
	mov dword ptr [rip + themes_int_2cd2c4], ebx
.L21f3ae:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size cache_theme_for_style, . - cache_theme_for_style
.endif

// Says whether a theme colour differs from the preset's default.
.ifndef FROM_C_is_theme_color_changed
	.section .text.is_theme_color_changed,"ax",@progbits
	.globl is_theme_color_changed
	.type is_theme_color_changed,@function
is_theme_color_changed:
	xor eax, eax
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L21f3c1
	ret
.L21f3c1:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_theme_color_173f76
	mov ecx, eax
	mov eax, ebx
	lea rdx, [rip + gui_preset_values]
	xor ecx, dword ptr [rdx + 4*rax + 36]
	xor eax, eax
	test ecx, 16777215
	setne al
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_theme_color_changed, . - is_theme_color_changed
.endif

// Returns the colour string used for a row's value.
.ifndef FROM_C_get_value_color_text
	.section .text.get_value_color_text,"ax",@progbits
	.globl get_value_color_text
	.type get_value_color_text,@function
get_value_color_text:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_selected_theme_id
	cmp eax, 55
	jne .L220577
	mov eax, dword ptr [rip + is_menu_in_alternate_style]
	or eax, ebx
	je .L220592
.L220577:
	cmp ebx, 1
	push 25
	pop rdi
	sbb edi, 0
	call get_shifted_accent_color
.L220585:
	mov edi, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp format_hex_color_1b9a5a
.L220592:
	push 24
	pop rdi
	call get_shifted_accent_color
	push 22
	pop rdx
	mov edi, eax
	xor esi, esi
	call mix_colors
	jmp .L220585
	.size get_value_color_text, . - get_value_color_text
.endif
