// The exact code of menu/menu_header.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Checks that the header picture for a slot exists and has an acceptable size.
.ifndef FROM_C_is_header_picture_usable
	.section .text.is_header_picture_usable,"ax",@progbits
	.globl is_header_picture_usable
	.type is_header_picture_usable,@function
is_header_picture_usable:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rax, qword ptr [rip + picture_loader_shared]
	mov ebx, edi
	mov r13d, edi
	test rax, rax
	je .L196434
	mov rax, qword ptr [rip + picture_loader_shared]
	imul rcx, r13, 28
	lea r12, [rax + rcx + 4120]
	jmp .L196437
.L196434:
	xor r12d, r12d
.L196437:
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L19644f
	test ebx, ebx
	mov eax, 1212336161
	mov r15d, 609500599
	jmp .L19647d
.L19644f:
	cmp dword ptr [rip + header_picture_index], 0
	je .L196461
	mov edi, ebx
	call is_theme_video_wanted
	jmp .L196468
.L196461:
	mov edi, ebx
	call is_current_theme_video_ready
.L196468:
	test eax, eax
	je .L196592
	test ebx, ebx
	mov eax, 3685898903
	mov r15d, 3737825729
.L19647d:
	cmove r15d, eax
.L196481:
	xor r14d, r14d
	mov eax, 0
	mov ecx, dword ptr [rip + header_picture_override]
	cmp ecx, dword ptr [rip + is_menu_in_alternate_style]
	je .L1964cc
	cmp dword ptr [rip + header_picture_override], 0
	je .L1964ae
	test ebx, ebx
	mov ecx, 1212336161
	mov eax, 609500599
	jmp .L1964c9
.L1964ae:
	mov edi, ebx
	call is_theme_video_wanted
	test eax, eax
	je .L1965a7
	test ebx, ebx
	mov ecx, 3685898903
	mov eax, 3737825729
.L1964c9:
	cmove eax, ecx
.L1964cc:
	test r12, r12
	je .L196580
	test r15d, r15d
	je .L1964e6
	mov ecx, dword ptr [r12 + 8]
	cmp ecx, r15d
	jne .L1964f6
	jmp .L196507
.L1964e6:
	lea rcx, [rip + header_picture_load_states]
	mov ecx, dword ptr [rcx + 4*r13]
	cmp ecx, 2
	je .L196507
.L1964f6:
	test eax, eax
	je .L196580
	mov ecx, dword ptr [r12 + 8]
	cmp ecx, eax
	jne .L196580
.L196507:
	mov rax, qword ptr [rip + picture_loader_shared]
	mov eax, dword ptr [rax + 4096]
	cmp eax, 1398032464
	jne .L196580
	mov eax, dword ptr [r12]
	cmp eax, 2
	jne .L196580
	cmp dword ptr [r12 + 12], 0
	je .L196580
	cmp word ptr [r12 + 16], 0
	je .L196580
	cmp word ptr [r12 + 18], 0
	je .L196580
	movzx eax, word ptr [r12 + 16]
	cmp ax, 2048
	ja .L196580
	movzx eax, word ptr [r12 + 18]
	cmp ax, 2048
	ja .L196580
	movzx eax, word ptr [r12 + 16]
	movzx ecx, word ptr [r12 + 18]
	imul ecx, eax
	xor eax, eax
	shl ecx, 2
	test ebx, ebx
	sete al
	xor r14d, r14d
	shl eax, 19
	or eax, 327680
	cmp ecx, eax
	setbe r14b
.L196580:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L196592:
	mov esi, dword ptr [rip + is_menu_in_alternate_style]
	mov edi, ebx
	call get_theme_picture_id
	mov r15d, eax
	jmp .L196481
.L1965a7:
	mov esi, dword ptr [rip + header_picture_override]
	mov edi, ebx
	call get_theme_picture_id
	jmp .L1964cc
	.size is_header_picture_usable, . - is_header_picture_usable
.endif

// Unsure: checks whether the video header applies for the theme and slot.
.ifndef FROM_C_is_theme_video_wanted
	.section .text.is_theme_video_wanted,"ax",@progbits
	.globl is_theme_video_wanted
	.type is_theme_video_wanted,@function
is_theme_video_wanted:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	cmp dword ptr [rip + header_picture_override], 0
	je .L196676
.L19666f:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
.L196676:
	cmp dword ptr [rip + header_picture_index], 0
	mov r14d, edi
	je .L19668c
	mov edi, dword ptr [rip + header_picture_index]
	dec edi
	jmp .L196693
.L19668c:
	call get_selected_theme_id
	mov edi, eax
.L196693:
	call is_video_theme_index
	test eax, eax
	je .L19666f
	mov eax, r14d
	lea rcx, [rip + header_picture_load_states]
	cmp dword ptr [rcx + 4*rax], 0
	jne .L19666f
	cmp dword ptr [rip + header_picture_index], 0
	je .L1966ba
	push 1
	pop rbx
	jmp .L19666f
.L1966ba:
	mov edi, r14d
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x57,0x00,0x00,0x00
	.size is_theme_video_wanted, . - is_theme_video_wanted
.endif

// Checks that the current theme uses video and the video is ready for the slot.
.ifndef FROM_C_is_current_theme_video_ready
	.section .text.is_current_theme_video_ready,"ax",@progbits
	.globl is_current_theme_video_ready
	.type is_current_theme_video_ready,@function
is_current_theme_video_ready:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1966de
.L1966d5:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L1966de:
	mov ebx, edi
	call get_selected_theme_id
	mov edi, eax
	call is_video_theme_index
	test eax, eax
	je .L1966d5
	mov eax, ebx
	lea rcx, [rip + header_picture_load_states]
	cmp dword ptr [rcx + 4*rax], 0
	jne .L1966d5
	mov edi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	.byte 0xe9,0x11,0x00,0x00,0x00
	.size is_current_theme_video_ready, . - is_current_theme_video_ready
.endif

// Checks the shared memory counters to see the header video can be shown.
.ifndef FROM_C_has_enough_video_frames
	.section .text.has_enough_video_frames,"ax",@progbits
	.globl has_enough_video_frames
	.type has_enough_video_frames,@function
has_enough_video_frames:
	movabs rcx, 627065227368
	xor eax, eax
	cmp dword ptr [rcx + 32], 0
	je .L19674e
	cmp dword ptr [rcx + 40], 0
	je .L19674e
	test edi, edi
	je .L19673d
	push 1
	pop rax
	ret
.L19673d:
	cmp dword ptr [rcx + 36], 0
	je .L19674e
	imul edx, dword ptr [rcx + 20], 6
	xor eax, eax
	cmp edx, dword ptr [rcx]
	setge al
.L19674e:
	ret
	.size has_enough_video_frames, . - has_enough_video_frames
.endif

// Appends the name of a game font to a text.
.ifndef FROM_C_append_font_name
	.section .text.append_font_name,"ax",@progbits
	.globl append_font_name
	.type append_font_name,@function
append_font_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, esi
	mov rbx, rdi
	lea eax, [r14 - 7]
	cmp eax, 23
	ja .L1b6f53
	lea rcx, [rip + jpt_1B6E90]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rsi, [rip + aArtDecoGamerBo]
	jmp .L1b6f47
	lea rsi, [rip + aArtDecoCondens]
	jmp .L1b6f47
	lea rsi, [rip + aPricedownItali]
	jmp .L1b6f47
	lea rsi, [rip + aMachinePro]
	jmp .L1b6f47
	lea rsi, [rip + aRobinProRegula]
	jmp .L1b6f47
	lea rsi, [rip + aArtDecoCurrenc]
	jmp .L1b6f47
	lea rsi, [rip + aArtDecoRegular]
	jmp .L1b6f47
	lea rsi, [rip + aArtDecoHeavy]
	jmp .L1b6f47
	lea rsi, [rip + aGtaSubtract]
	jmp .L1b6f47
	lea rsi, [rip + aRobinProBold]
	jmp .L1b6f47
	lea rsi, [rip + aArtDecoBold]
	jmp .L1b6f47
	lea rsi, [rip + aArtDecoMono]
	jmp .L1b6f47
	lea rsi, [rip + aArtDecoMonoBol]
	jmp .L1b6f47
	lea rsi, [rip + aRageItalic]
	jmp .L1b6f47
	lea rsi, [rip + aArtDecoRegular_0]
	jmp .L1b6f47
	lea rsi, [rip + aFuturaBook]
	jmp .L1b6f47
	lea rsi, [rip + aPricedown]
	jmp .L1b6f47
	lea rsi, [rip + aArtDecoBoldIi]
	jmp .L1b6f47
	lea rsi, [rip + aArtDecoRegular_1]
.L1b6f47:
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp append_string
.L1b6f53:
	lea rdi, [rip + aGameFont]
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call append_string
	mov rdi, rax
	mov esi, r14d
	pop rbx
	pop r14
	pop rbp
	jmp append_number
	.size append_font_name, . - append_font_name
.endif

// Returns the translated title of a page.
.ifndef FROM_C_get_page_title
	.section .text.get_page_title,"ax",@progbits
	.globl get_page_title
	.type get_page_title,@function
get_page_title:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	lea eax, [rdi - 9]
	cmp eax, 100
	ja .L1b8e46
	lea rcx, [rip + jpt_1B8E11]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov eax, dword ptr [rip + menu_page_subgroup]
	cmp edi, 70
	sete cl
	test eax, eax
	setns dl
	and dl, cl
	cmp dl, 1
	jne .L1b93e5
	mov eax, eax
	cmp eax, 5
	jne .L1b960c
	lea rdi, [rip + aPairedAnimatio]
	jmp .L1b96e8
.L1b8e46:
	lea eax, [rdi - 193]
	cmp eax, 31
	ja .L1b8e77
	lea rcx, [rip + jpt_1B8E5F]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov eax, edi
	lea rcx, [rip + pointer_23d310]
	mov rdi, qword ptr [rcx + 8*rax - 1600]
	jmp .L1b96e8
.L1b8e77:
	lea eax, [rdi - 123]
	cmp eax, 6
	jbe .L1b8f10
	lea eax, [rdi - 252]
	cmp eax, 3
	jbe .L1b8f3b
	cmp edi, 2
	je .L1b956c
	cmp edi, 142
	je .L1b9553
	cmp edi, 168
	je .L1b94ec
	cmp edi, 176
	je .L1b952e
	cmp edi, 188
	jne .L1b8fbc
	mov eax, dword ptr [rip + selected_list_entry]
	cmp edi, 188
	sete cl
	test eax, eax
	sets dl
	or dl, cl
	cmp dl, 1
	jne .L1b94b6
	mov eax, dword ptr [rip + channel_filter_kind]
	cmp edi, 188
	jne .L1b9638
	test eax, eax
	je .L1b96cf
	lea rdi, [rip + aCustomVideosEx]
	jmp .L1b96e8
.L1b8f10:
	lea rcx, [rip + jpt_1B8F1E]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	movsxd rax, dword ptr [rip + open_model_list_id]
	lea rcx, [rip + pointer_23be60]
	imul rax, rax, 24
	mov rdi, qword ptr [rax + rcx]
	jmp .L1b96e8
.L1b8f3b:
	lea rcx, [rip + jpt_1B8F49]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rdi, [rip + aOutfitPresets]
	jmp .L1b919b
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp get_mission_page_title
	movsxd rax, dword ptr [rip + selected_brand_group]
	movsxd rcx, dword ptr [rip + selected_item_group]
	add rax, rax
	add rcx, rcx
	add rax, qword ptr [rip + brand_group_name_ids]
	add rcx, qword ptr [rip + item_name_offsets]
	cmp edi, 31
	cmove rcx, rax
	movsx rax, word ptr [rcx]
	test rax, rax
	js .L1b8feb
	mov rdx, qword ptr [rip + item_name_strings]
	test rdx, rdx
	je .L1b8feb
	lea rbx, [rip + menu_header_data_2f6ad0]
	add rdx, rax
	push 64
	pop rsi
	mov rdi, rbx
	call copy_text_escaping_markup
	jmp .L1b971c
.L1b8fbc:
	cmp edi, 255
	ja .L1b8fdf
	mov eax, edi
	lea rcx, [rip + pointer_2381d0]
	imul rax, rax, 24
	mov rdi, qword ptr [rax + rcx + 16]
	test rdi, rdi
	jne .L1b96e8
.L1b8fdf:
	lea rdi, [rip + aMainMenu]
	jmp .L1b96e8
.L1b8feb:
	lea rdi, [rip + aOther]
	jmp .L1b96e8
	mov edi, dword ptr [rip + open_costume_category]
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp get_costume_category_name
	mov edi, dword ptr [rip + open_vehicle_class]
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp get_vehicle_class_name
	lea rdi, [rip + aSaveLoad]
	jmp .L1b96e8
	lea rdi, [rip + aTvMenu]
	jmp .L1b96e8
	call get_theme_tab_index
	test eax, eax
	js .L1b9658
	mov eax, eax
	lea rcx, [rip + pointer_23d950]
	jmp .L1b94e3
	movsxd rax, dword ptr [rip + first_person_group_id]
	jmp .L1b9163
	lea rdi, [rip + aAllObjects]
	jmp .L1b96e8
	lea rdi, [rip + aManageEntityDa]
	jmp .L1b96e8
	lea rdi, [rip + aPresets]
	jmp .L1b96e8
	lea rdi, [rip + aRadioMenu]
	jmp .L1b96e8
	lea rdi, [rip + aColors]
	jmp .L1b96e8
	lea rdi, [rip + aPalette]
	jmp .L1b96e8
	lea rdi, [rip + aCopyFrom]
	jmp .L1b96e8
	lea rdi, [rip + aPedsAnimals]
	jmp .L1b96e8
	lea rdi, [rip + aStations]
	jmp .L1b96e8
	movsxd rax, dword ptr [rip + selected_vehicle_category]
	lea rcx, [rip + data_267d60]
	lea rdi, [rip + data_26eb50]
	imul rax, rax, 12
	mov eax, dword ptr [rax + rcx + 4]
	add rdi, rax
	mov eax, dword ptr [rip + selected_vehicle_category]
	jmp .L1b938c
	lea rdi, [rip + menu_header_data_24c3cd]
	jmp .L1b96e8
	lea rdi, [rip + aTheme_0]
	jmp .L1b96e8
	mov eax, dword ptr [rip + open_submenu_index]
	imul rdi, rax, 20
	add rdi, qword ptr [rip + item_info_records]
	call get_item_category_name
	mov rdi, rax
	jmp .L1b93bb
	lea rdi, [rip + aManualPlacemen]
	jmp .L1b96e8
	movsxd rax, dword ptr [rip + option_list_page_id]
	lea rcx, [rip + data_280940]
	lea rdi, [rip + data_27f670]
	movzx eax, word ptr [rcx + 2*rax]
	add rdi, rax
	mov eax, dword ptr [rip + option_list_page_id]
	jmp .L1b938c
	movsxd rax, dword ptr [rip + open_submenu_kind]
.L1b9163:
	lea rcx, [rip + data_280850]
	lea rdi, [rip + aHair]
	mov eax, dword ptr [rcx + 4*rax]
	add rdi, rax
	jmp .L1b96e8
	lea rdi, [rip + aSettingsMenu]
	jmp .L1b96e8
	lea rdi, [rip + aLayout]
	jmp .L1b96e8
	lea rdi, [rip + aWardrobeMenu]
.L1b919b:
	call translate_text
	mov rdi, rax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp get_bodyguard_page_title
	movsxd rax, dword ptr [rip + vehicle_part_page_id]
	lea rcx, [rip + data_23e820]
	shl rax, 4
	mov rdi, qword ptr [rax + rcx + 8]
	jmp .L1b96e8
	mov eax, dword ptr [rip + model_list_kind]
	lea rcx, [rip + aReadyOutfits]
	lea rdx, [rip + aTheirReadyOutf]
	lea rdi, [rip + aGameReadyOutfi]
	test eax, eax
	cmove rdx, rcx
	cmp eax, 3
	cmovne rdi, rdx
	call translate_text
	mov esi, dword ptr [rip + open_theme_part_index]
	jmp .L1b93d1
	movsxd rax, dword ptr [rip + label_group_id]
	lea rcx, [rip + pointer_23c930]
	imul rax, rax, 24
	mov rdi, qword ptr [rax + rcx + 16]
	jmp .L1b96e8
	mov eax, dword ptr [rip + open_item_category]
	cmp eax, 13
	jg .L1b95a6
	movsxd rax, dword ptr [rip + open_item_category]
	lea rcx, [rip + data_2729b0]
	lea rdi, [rip + data_27c1a0]
	imul rax, rax, 12
	mov eax, dword ptr [rax + rcx + 4]
	add rdi, rax
	mov eax, dword ptr [rip + open_item_category]
	jmp .L1b938c
	movsxd rax, dword ptr [rip + open_vehicle_list_id]
	lea rcx, [rip + data_23bfd0]
	imul rax, rax, 24
	mov rbx, qword ptr [rax + rcx + 8]
	jmp .L1b971c
	cmp dword ptr [rip + weapon_editor_target_kind], 0
	je .L1b929a
	mov eax, dword ptr [rip + weapon_editor_target_kind]
	cmp eax, 1
	jne .L1b967f
	lea rdi, [rip + menu_header_data_259e43]
	jmp .L1b96e8
.L1b929a:
	mov eax, dword ptr [rip + selected_list_owner_id]
	cmp edi, 101
	setne cl
	test eax, eax
	sets dl
	or dl, cl
	jne .L1b930e
	mov r12, qword ptr [rip + weapon_editor_data]
	mov r15d, eax
	cmp r15d, dword ptr [r12 + 48]
	jge .L1b930e
	shl r15, 5
	mov rdi, qword ptr [r12 + r15 + 72]
	call translate_text
	lea rbx, [rip + page_title_buffer]
	lea rsi, [rip + menu_header_data_2f6b68]
	mov rdx, rax
	mov rdi, rbx
	call copy_utf8_string
	mov r14, rax
	movzx eax, byte ptr [r12 + r15 + 82]
	cmp eax, 1
	je .L1b96f5
	cmp eax, 2
	jne .L1b9706
	lea rdi, [rip + aFinish]
	jmp .L1b96fc
.L1b930e:
	lea rdi, [rip + aWeaponEditor]
	jmp .L1b96e8
	movsxd rax, dword ptr [rip + selected_first_table_list]
	lea rcx, [rip + data_27fd30]
	lea rdi, [rip + data_27f670]
	movzx eax, word ptr [rcx + 2*rax]
	add rdi, rax
	mov eax, dword ptr [rip + selected_first_table_list]
	jmp .L1b938c
	cmp dword ptr [rip + current_menu_page], 2
	mov eax, dword ptr [rip + selected_catalog_category]
	setne cl
	test eax, eax
	sets dl
	or dl, cl
	cmp dl, 1
	jne .L1b95b2
	lea rdi, [rip + aObjects]
	jmp .L1b96e8
	movsxd rax, dword ptr [rip + selected_second_table_list]
	lea rcx, [rip + data_27fda0]
	lea rdi, [rip + data_27f670]
	movzx eax, word ptr [rcx + 2*rax]
	add rdi, rax
	mov eax, dword ptr [rip + selected_second_table_list]
.L1b938c:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp translate_text
	mov eax, dword ptr [rip + open_menu_page_id]
	cmp eax, -2
	jg .L1b95ec
	lea rdi, [rip + aPaint]
	jmp .L1b96e8
	lea rdi, [rip + aOther]
.L1b93bb:
	call translate_text
	mov ecx, dword ptr [rip + selected_item_category]
	lea rdx, [rip + aMf]
	movsx esi, byte ptr [rcx + rdx]
.L1b93d1:
	mov rdi, rax
	call format_title_with_suffix
	lea rbx, [rip + title_suffix_buffer]
	jmp .L1b971c
.L1b93e5:
	cmp edi, 71
	jne .L1b961f
	lea rbx, [rip + data_2c9c80]
	jmp .L1b971c
	mov eax, dword ptr [rip + open_entry_type]
	push 3
	pop rcx
	cdq
	idiv ecx
	lea rcx, [rip + pointer_23d2d0]
	movsxd rax, edx
	jmp .L1b94e3
	call get_radio_station_list
	mov esi, dword ptr [rip + radio_list_cache_id]
	mov rdi, rax
	call get_station_by_index
	mov rdi, rax
	call get_station_name_hash
	mov edi, eax
	call find_or_queue_cached_entry
	test rax, rax
	je .L1b9664
	lea rbx, [rip + menu_header_data_2f6b70]
	mov rsi, rax
	mov rdi, rbx
	call append_string
	jmp .L1b971c
	lea rdi, [rip + aEditEntity]
	jmp .L1b96e8
	call get_theme_traits
	lea rcx, [rip + data_27f5d0]
	sub rax, rcx
	push 3
	pop rcx
	cqo
	lea rdi, [rip + aHeader_0]
	idiv rcx
	mov esi, eax
	jmp .L1b958d
	lea rdi, [rip + aAttachment]
	jmp .L1b96e8
	movsxd rax, dword ptr [rip + edited_weapon_index]
	lea rcx, [rip + text_26ea10]
	imul rax, rax, 12
	mov edi, dword ptr [rax + rcx]
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp get_weapon_name
.L1b94b6:
	lea rbx, [rip + menu_header_data_2f6ba0]
	mov edi, eax
	mov rsi, rbx
	call get_channel_category_color
	jmp .L1b971c
	mov eax, dword ptr [rip + selected_media_folder]
	cmp rax, 10
	ja .L1b964c
	lea rcx, [rip + pointer_23cfe0]
.L1b94e3:
	mov rdi, qword ptr [rcx + 8*rax]
	jmp .L1b96e8
.L1b94ec:
	mov rax, qword ptr [rip + collectibles_data]
	lea rdi, [rip + a100List]
	test rax, rax
	je .L1b96e8
	mov ecx, dword ptr [rip + collectibles_category_index]
	movzx edx, word ptr [rax + 12]
	cmp ecx, edx
	jge .L1b96e8
	movsxd rcx, dword ptr [rip + collectibles_category_index]
	mov rdi, rax
	imul rcx, rcx, 20
	mov esi, dword ptr [rax + rcx + 28]
	call get_asset_data_entry
	jmp .L1b9592
.L1b952e:
	call is_contracts_page_context
	test eax, eax
	je .L1b966d
	lea rdi, [rip + menu_header_data_24c82a]
	jmp .L1b96e8
	lea rdi, [rip + aAllHiddenMapSe]
	jmp .L1b96e8
.L1b9553:
	cmp dword ptr [rip + title_page_variant], 0
	je .L1b9676
	lea rdi, [rip + aFooterPicture]
	jmp .L1b96e8
.L1b956c:
	cmp dword ptr [rip + open_picture_setting_index], 0
	js .L1b959a
	mov eax, dword ptr [rip + open_picture_setting_index]
	cmp eax, 4
	jg .L1b959a
	mov esi, dword ptr [rip + open_picture_setting_index]
	lea rdi, [rip + aTitleFont]
.L1b958d:
	call skip_to_nth_string
.L1b9592:
	mov rdi, rax
	jmp .L1b96e8
.L1b959a:
	lea rdi, [rip + aFont_0]
	jmp .L1b96e8
.L1b95a6:
	lea rdi, [rip + aHiddenWeapons]
	jmp .L1b96e8
.L1b95b2:
	mov rcx, qword ptr [rip + spooner_catalog_categories]
	mov eax, eax
	lea rbx, [rip + menu_header_block_2f6b20]
	shl rax, 5
	vmovups xmm0, xmmword ptr [rcx + rax + 8]
	vmovaps xmmword ptr [rip + menu_header_block_2f6b20], xmm0
	mov rax, qword ptr [rcx + rax + 24]
	mov qword ptr [rip + menu_header_long_2f6b30], rax
	mov byte ptr [rip + menu_header_byte_2f6b38], 0
	jmp .L1b971c
.L1b95ec:
	cmp dword ptr [rip + open_menu_page_id], 0
	js .L1b96bd
	mov edi, dword ptr [rip + open_menu_page_id]
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp get_rim_category_name
.L1b960c:
	lea rcx, [rip + menu_header_data_281fa0]
	movsxd rdi, dword ptr [rcx + 4*rax]
	add rdi, rcx
	jmp .L1b96e8
.L1b961f:
	cmp byte ptr [rip + has_custom_page_title], 0
	je .L1b96c6
	lea rbx, [rip + has_custom_page_title]
	jmp .L1b971c
.L1b9638:
	test eax, eax
	je .L1b96d8
	lea rdi, [rip + aAllVideos]
	jmp .L1b96e8
.L1b964c:
	lea rdi, [rip + aHiddenMapSets]
	jmp .L1b96e8
.L1b9658:
	lea rdi, [rip + aGui]
	jmp .L1b96e8
.L1b9664:
	lea rdi, [rip + aSongs]
	jmp .L1b96e8
.L1b966d:
	lea rdi, [rip + aStormChaser]
	jmp .L1b96e8
.L1b9676:
	lea rdi, [rip + aHeaderPicture]
	jmp .L1b96e8
.L1b967f:
	cmp dword ptr [rip + weapon_editor_player_choice], 0
	je .L1b96e1
	lea rdi, [rip + aBodyguard_0]
	call translate_text
	lea rbx, [rip + page_title_buffer]
	lea rsi, [rip + menu_header_data_2f6b64]
	mov rdx, rax
	mov rdi, rbx
	call copy_utf8_string
	mov esi, dword ptr [rip + weapon_editor_player_choice]
	mov rdi, rax
	call append_number
	jmp .L1b971c
.L1b96bd:
	lea rdi, [rip + aStyles]
	jmp .L1b96e8
.L1b96c6:
	lea rdi, [rip + aAnimations]
	jmp .L1b96e8
.L1b96cf:
	lea rdi, [rip + aM3uChannels]
	jmp .L1b96e8
.L1b96d8:
	lea rdi, [rip + aAllChannels]
	jmp .L1b96e8
.L1b96e1:
	lea rdi, [rip + aAllBodyguards]
.L1b96e8:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp translate_text
.L1b96f5:
	lea rdi, [rip + menu_header_data_24fac9]
.L1b96fc:
	call translate_text
	mov rdx, rax
	jmp .L1b970d
.L1b9706:
	lea rdx, [rip + data_265828]
.L1b970d:
	lea rsi, [rip + menu_header_data_2f6b68]
	mov rdi, r14
	call copy_utf8_string
.L1b971c:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_page_title, . - get_page_title
.endif

// Builds a title from text and a number suffix.
.ifndef FROM_C_format_title_with_suffix
	.section .text.format_title_with_suffix,"ax",@progbits
	.globl format_title_with_suffix
	.type format_title_with_suffix,@function
format_title_with_suffix:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea r14, [rip + title_suffix_buffer]
	mov ebx, esi
	mov rdx, rdi
	lea rsi, [rip + menu_header_data_2f6c48]
	mov rdi, r14
	call copy_utf8_string
	mov rdi, r14
	mov esi, ebx
	pop rbx
	pop r14
	pop rbp
	jmp append_gender_tag
	.size format_title_with_suffix, . - format_title_with_suffix
.endif

// Validates the shared header video's size and format.
.ifndef FROM_C_is_shared_video_frame_valid
	.section .text.is_shared_video_frame_valid,"ax",@progbits
	.globl is_shared_video_frame_valid
	.type is_shared_video_frame_valid,@function
is_shared_video_frame_valid:
	mov rcx, qword ptr [rip + picture_loader_shared]
	xor eax, eax
	test rcx, rcx
	je .L1bc7e2
	mov rdx, qword ptr [rip + picture_loader_shared]
	mov esi, edi
	mov r9, qword ptr [rip + picture_loader_shared]
	movzx r8d, word ptr [rdx + 2*rsi + 6160]
	movzx ecx, word ptr [rdx + 2*rsi + 6164]
	mov r10d, dword ptr [rdx + 6144]
	cmp r10d, 1145656904
	jne .L1bc7e2
	mov r10d, dword ptr [rdx + 6148]
	cmp r10d, 3
	jb .L1bc7e2
	mov r10d, dword ptr [rdx + 6148]
	cmp r10d, 8
	ja .L1bc7e2
	cmp dword ptr [rdx + 4*rsi + 6176], 0
	je .L1bc7e2
	test r8w, r8w
	je .L1bc7e2
	test cx, cx
	je .L1bc7e2
	mov r10d, r8d
	and r10d, 1
	jne .L1bc7e2
	mov r10d, ecx
	and r10d, 1
	jne .L1bc7e2
	imul r10, rsi, 28
	lea r9, [r9 + r10 + 4120]
	cmp r8w, word ptr [r9 + 16]
	jne .L1bc7e2
	cmp cx, word ptr [r9 + 18]
	jne .L1bc7e2
	imul ecx, r8d
	mov r9d, dword ptr [rdx + 4*rsi + 6168]
	lea r8d, [rcx + 2*rcx]
	shr r8d
	cmp r9d, r8d
	jb .L1bc7e2
	mov esi, dword ptr [rdx + 4*rsi + 6168]
	mov r8d, dword ptr [rdx + 6148]
	xor edx, edx
	imul r8, rsi
	test edi, edi
	sete dl
	shl edx, 19
	or edx, 327680
	cmp r8, rdx
	ja .L1bc7e2
	shl ecx, 2
	xor eax, eax
	cmp ecx, edx
	setbe al
.L1bc7e2:
	ret
	.size is_shared_video_frame_valid, . - is_shared_video_frame_valid
.endif

// Picks the frame to show from the elapsed time.
.ifndef FROM_C_select_video_frame
	.section .text.select_video_frame,"ax",@progbits
	.globl select_video_frame
	.type select_video_frame,@function
select_video_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, qword ptr [rip + picture_loader_shared]
	xor edx, edx
	mov r12d, dword ptr [r15 + 72]
	mov r14, qword ptr [rip + picture_loader_shared]
	mov ebx, r12d
	add r14, 6144
	shr ebx
	inc ebx
	test r12b, 1
	je .L1bc836
	mov rdi, qword ptr [rip + long_2fe5d8]
	mov rsi, qword ptr [r15 + 64]
	mov rax, qword ptr [rip + picture_loader_shared]
	mov rdx, qword ptr [rax + 6152]
	call get_frame_from_ticks
	mov edx, eax
.L1bc836:
	mov rdi, r14
	mov esi, ebx
	call find_newest_ready_buffer
	test r12b, 1
	je .L1bc88b
	test eax, eax
	jns .L1bc88b
	mov r14, qword ptr [rip + picture_loader_shared]
	add r14, 6144
	call read_cpu_timestamp
	mov rsi, qword ptr [r15 + 64]
	mov rcx, qword ptr [rip + picture_loader_shared]
	mov rdi, rax
	mov rdx, qword ptr [rcx + 6152]
	call get_frame_from_ticks
	mov rdi, r14
	mov esi, ebx
	mov edx, eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp find_newest_ready_buffer
.L1bc88b:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size select_video_frame, . - select_video_frame
.endif

// Returns the hue shift to apply to a header picture.
.ifndef FROM_C_get_header_hue_shift
	.section .text.get_header_hue_shift,"ax",@progbits
	.globl get_header_hue_shift
	.type get_header_hue_shift,@function
get_header_hue_shift:
	xor eax, eax
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1bc8a0
.L1bc89f:
	ret
.L1bc8a0:
	cmp edi, 609500599
	je .L1bc89f
	cmp edi, 1212336161
	je .L1bc89f
	mov eax, dword ptr [rip + theme_accent_setting]
	ret
	.size get_header_hue_shift, . - get_header_hue_shift
.endif

// Converts a planar video frame into RGBA pixels with hue shift.
.ifndef FROM_C_convert_video_frame_to_rgba
	.section .text.convert_video_frame_to_rgba,"ax",@progbits
	.globl convert_video_frame_to_rgba
	.type convert_video_frame_to_rgba,@function
convert_video_frame_to_rgba:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 576
	mov r9, qword ptr [rip + picture_loader_shared]
	mov r10d, ecx
	mov ecx, edi
	vpbroadcastw ymm2, word ptr [rip + menu_header_short_244924]
	vpbroadcastw ymm1, word ptr [rip + menu_header_short_244926]
	mov r11, qword ptr [rip + picture_loader_shared]
	vmovd xmm0, r8d
	lea r13, [rdx + 32]
	vpbroadcastd ymm0, xmm0
	imul esi, dword ptr [r9 + 4*rcx + 6168]
	movzx r12d, word ptr [r9 + 2*rcx + 6160]
	mov ebx, r12d
	lea rax, [rsi + 868352]
	add rsi, 16384
	test edi, edi
	movzx edi, word ptr [r9 + 2*rcx + 6164]
	vmovdqa ymmword ptr [rsp + 512], ymm2
	vmovdqa ymmword ptr [rsp + 480], ymm1
	vbroadcastss ymm2, dword ptr [rip + menu_header_int_2400b0]
	vbroadcastss ymm1, dword ptr [rip + int_23fe18]
	mov qword ptr [rsp + 120], r8
	vmovdqa ymmword ptr [rsp + 256], ymm0
	mov qword ptr [rsp + 96], rdx
	mov qword ptr [rsp + 24], rdx
	mov qword ptr [rsp + 88], r10
	cmovne rsi, rax
	cmp r12d, 16
	setae al
	shr ebx
	lea r15, [rsi + r11]
	mov qword ptr [rsp + 16], rbx
	mov qword ptr [rsp + 72], r15
	mov ecx, edi
	mov qword ptr [rsp + 104], rdi
	shr edi
	imul ecx, r12d
	imul edi, ebx
	test r12b, 1
	sete bl
	and bl, al
	vmovaps ymmword ptr [rsp + 448], ymm2
	vmovaps ymmword ptr [rsp + 416], ymm1
	vbroadcastss ymm2, dword ptr [rip + menu_header_int_240010]
	vbroadcastss ymm1, dword ptr [rip + menu_header_int_24029c]
	lea r9, [r15 + rcx]
	add r11, rcx
	xor bl, 1
	mov qword ptr [rsp + 56], rdi
	lea rcx, [r9 + rdi]
	add r11, rsi
	mov byte ptr [rsp + 11], bl
	xor esi, esi
	mov ebx, 255
	mov qword ptr [rsp + 64], r9
	mov qword ptr [rsp + 48], rcx
	lea ecx, [r8 - 1]
	mov qword ptr [rsp + 80], r11
	mov dword ptr [rsp + 12], ecx
	vmovaps ymmword ptr [rsp + 384], ymm2
	vmovaps ymmword ptr [rsp + 352], ymm1
	vpbroadcastd ymm2, dword ptr [rip + menu_header_int_240538]
	vpbroadcastw ymm1, word ptr [rip + menu_header_short_244928]
	vmovdqa ymmword ptr [rsp + 320], ymm2
	vmovdqa ymmword ptr [rsp + 288], ymm1
.L1bca37:
	cmp rsi, qword ptr [rsp + 104]
	je .L1bd386
	mov rax, qword ptr [rsp + 16]
	mov edi, esi
	mov rdx, rsi
	mov rcx, rsi
	mov r8d, dword ptr [rsp + 12]
	xor r14d, r14d
	mov qword ptr [rsp + 112], rsi
	shr rdx
	shr edi
	imul rcx, r12
	add rcx, qword ptr [rsp + 72]
	imul rdx, rax
	imul rdi, rax
	mov rax, qword ptr [rsp + 64]
	add rdx, qword ptr [rsp + 80]
	add rax, rdi
	add rdi, qword ptr [rsp + 48]
	mov qword ptr [rsp + 32], rax
	mov rax, rsi
	imul rax, r10
	add rax, qword ptr [rsp + 96]
	mov qword ptr [rsp + 40], rdi
	mov rdi, qword ptr [rsp + 56]
.L1bca9f:
	lea rsi, [r14 + 16]
	cmp rsi, r12
	ja .L1bce9d
	vmovq xmm1, qword ptr [rdx + rdi]
	vmovq xmm0, qword ptr [rdx]
	vpmovzxbw ymm2, xmmword ptr [r15 + r14]
	vmovdqa ymm3, ymmword ptr [rsp + 480]
	vmovdqa ymm5, ymmword ptr [rsp + 448]
	vmovdqa ymm6, ymmword ptr [rsp + 416]
	vmovdqa ymm7, ymmword ptr [rsp + 384]
	vmovdqa ymm8, ymmword ptr [rsp + 352]
	vpaddw ymm2, ymm2, ymmword ptr [rsp + 512]
	vpunpcklbw xmm1, xmm1, xmm1
	vpunpcklbw xmm0, xmm0, xmm0
	vpmovzxbw ymm1, xmm1
	vpmovzxbw ymm0, xmm0
	vpaddw ymm1, ymm1, ymm3
	vpaddw ymm0, ymm0, ymm3
	vpunpcklwd ymm3, ymm2, ymm1
	vpunpckhwd ymm1, ymm2, ymm1
	vpunpcklwd ymm4, ymm2, ymm0
	vpunpckhwd ymm0, ymm2, ymm0
	vpmaddwd ymm2, ymm3, ymm5
	vpmaddwd ymm5, ymm1, ymm5
	vpmaddwd ymm3, ymm3, ymm7
	vpmaddwd ymm1, ymm1, ymm7
	vpaddd ymm2, ymm2, ymm6
	vpaddd ymm5, ymm5, ymm6
	vpsrad ymm2, ymm2, 8
	vpsrad ymm5, ymm5, 8
	vpackssdw ymm2, ymm2, ymm5
	vpmaddwd ymm5, ymm8, ymm4
	vpaddd ymm3, ymm3, ymm5
	vpmaddwd ymm5, ymm8, ymm0
	vpaddd ymm3, ymm3, ymm6
	vpsrad ymm3, ymm3, 8
	vpaddd ymm1, ymm1, ymm5
	vmovdqa ymm5, ymmword ptr [rsp + 320]
	vpaddd ymm1, ymm1, ymm6
	vpsrad ymm1, ymm1, 8
	vpackssdw ymm1, ymm3, ymm1
	vpackuswb ymm1, ymm1, ymmword ptr [rsp + 288]
	vpmaddwd ymm3, ymm4, ymm5
	vpmaddwd ymm0, ymm0, ymm5
	vpbroadcastq ymm4, qword ptr [rip + menu_header_long_242b28]
	vpaddd ymm3, ymm3, ymm6
	vpaddd ymm0, ymm0, ymm6
	vpsrad ymm3, ymm3, 8
	vpsrad ymm0, ymm0, 8
	vpackssdw ymm0, ymm3, ymm0
	vpbroadcastq ymm3, qword ptr [rip + menu_header_long_243018]
	vpackuswb ymm0, ymm2, ymm0
	vpshufb ymm2, ymm0, ymm3
	vpshufb ymm3, ymm1, ymm3
	vpshufb ymm0, ymm0, ymm4
	vpshufb ymm1, ymm1, ymm4
	vpunpcklbw ymm2, ymm2, ymm3
	vpunpcklbw ymm1, ymm0, ymm1
	vperm2i128 ymm7, ymm2, ymm1, 49
	vinserti128 ymm5, ymm2, xmm1, 1
	cmp r8d, 358
	ja .L1bce83
	vpbroadcastd ymm4, dword ptr [rip + int_23fcfc]
	vmovdqa ymm14, ymmword ptr [rip + block_244f40]
	vmovdqa ymm1, ymmword ptr [rip + block_244de0]
	vmovdqa ymmword ptr [rsp + 192], ymm7
	vpand ymm6, ymm5, ymm4
	vpshufb ymm8, ymm5, ymm14
	vpshufb ymm9, ymm5, ymm1
	vpmaxud ymm2, ymm6, ymm8
	vpsubd ymm11, ymm6, ymm8
	vpsubd ymm12, ymm9, ymm6
	vpmaxud ymm10, ymm2, ymm9
	vpminud ymm2, ymm6, ymm8
	vpminud ymm2, ymm2, ymm9
	vpcmpeqd ymm13, ymm10, ymm8
	vpsubd ymm8, ymm8, ymm9
	vpcmpeqd ymm6, ymm10, ymm6
	vpsubd ymm3, ymm10, ymm2
	vmovdqa ymmword ptr [rsp + 224], ymm2
	vpaddd ymm2, ymm3, ymm3
	vpslld ymm0, ymm3, 2
	vpaddd ymm11, ymm11, ymm0
	vpaddd ymm12, ymm12, ymm2
	vblendvps ymm11, ymm11, ymm12, ymm13
	vpand ymm12, ymm7, ymm4
	vpshufb ymm13, ymm7, ymm1
	vblendvps ymm6, ymm11, ymm8, ymm6
	vpshufb ymm11, ymm7, ymm14
	vpsubd ymm10, ymm13, ymm12
	vpmaxud ymm4, ymm12, ymm11
	vmovaps ymmword ptr [rsp + 128], ymm6
	vpsubd ymm15, ymm12, ymm11
	vpmaxud ymm14, ymm4, ymm13
	vpminud ymm4, ymm12, ymm11
	vpminud ymm9, ymm4, ymm13
	vmovdqa ymm4, ymmword ptr [rsp + 256]
	vpcmpeqd ymm7, ymm14, ymm11
	vpcmpeqd ymm12, ymm14, ymm12
	vpsubd ymm6, ymm14, ymm9
	vpslld ymm1, ymm6, 2
	vpaddd ymm8, ymm6, ymm6
	vpaddd ymm15, ymm15, ymm1
	vpaddd ymm10, ymm10, ymm8
	vmovdqa ymmword ptr [rsp + 160], ymm1
	vmovdqa ymm1, ymm5
	vmovdqa ymm5, ymmword ptr [rsp + 224]
	vblendvps ymm7, ymm15, ymm10, ymm7
	vpsubd ymm10, ymm11, ymm13
	vpbroadcastd ymm13, dword ptr [rip + menu_header_int_23ff58]
	vpbroadcastd ymm11, dword ptr [rip + menu_header_int_2403b4]
	vblendvps ymm12, ymm7, ymm10, ymm12
	vpmulld ymm14, ymm3, ymm4
	vpaddd ymm7, ymm14, ymm13
	vpbroadcastd ymm14, dword ptr [rip + menu_header_int_23fe68]
	vpmaddwd ymm10, ymm11, ymm3
	vpsrld ymm7, ymm7, 2
	vpmulld ymm7, ymm7, ymm14
	vpsrld ymm7, ymm7, 19
	vpaddd ymm7, ymm7, ymmword ptr [rsp + 128]
	vpsrad ymm15, ymm7, 31
	vpand ymm15, ymm15, ymm10
	vpaddd ymm7, ymm15, ymm7
	vpcmpgtd ymm15, ymm10, ymm7
	vpandn ymm10, ymm15, ymm10
	vpsubd ymm7, ymm7, ymm10
	vpbroadcastd ymm10, dword ptr [rip + menu_header_int_240b48]
	vpsubd ymm0, ymm7, ymm0
	vpabsd ymm0, ymm0
	vpsubd ymm0, ymm2, ymm0
	vpmaddwd ymm15, ymm10, ymm3
	vpaddd ymm15, ymm15, ymm7
	vpsubd ymm7, ymm7, ymm2
	vpabsd ymm7, ymm7
	vpsubd ymm7, ymm2, ymm7
	vpabsd ymm2, ymm15
	vpxor xmm15, xmm15, xmm15
	vpsubd ymm2, ymm2, ymm3
	vpmaxsd ymm7, ymm7, ymm15
	vpmaxsd ymm0, ymm0, ymm15
	vpmaxsd ymm2, ymm2, ymm15
	vpminsd ymm7, ymm7, ymm3
	vpminsd ymm0, ymm0, ymm3
	vpminsd ymm2, ymm2, ymm3
	vpaddd ymm0, ymm0, ymm5
	vpaddd ymm7, ymm7, ymm5
	vpaddd ymm3, ymm2, ymm5
	vpbroadcastd ymm2, dword ptr [rip + int_240220]
	vpslld ymm0, ymm0, 16
	vpand ymm5, ymm1, ymm2
	vpand ymm1, ymm2, ymmword ptr [rsp + 192]
	vpor ymm3, ymm5, ymm3
	vpslld ymm5, ymm7, 8
	vpor ymm0, ymm5, ymm0
	vpor ymm5, ymm3, ymm0
	vpmulld ymm0, ymm6, ymm4
	vpmaddwd ymm3, ymm11, ymm6
	vpaddd ymm0, ymm13, ymm0
	vpsrld ymm0, ymm0, 2
	vpmulld ymm0, ymm0, ymm14
	vpsrld ymm0, ymm0, 19
	vpaddd ymm0, ymm12, ymm0
	vpsrad ymm7, ymm0, 31
	vpand ymm7, ymm7, ymm3
	vpaddd ymm0, ymm7, ymm0
	vpcmpgtd ymm7, ymm3, ymm0
	vpandn ymm3, ymm7, ymm3
	vpsubd ymm0, ymm0, ymm3
	vpsubd ymm7, ymm0, ymmword ptr [rsp + 160]
	vpmaddwd ymm3, ymm10, ymm6
	vpaddd ymm3, ymm0, ymm3
	vpsubd ymm0, ymm0, ymm8
	vpabsd ymm0, ymm0
	vpabsd ymm3, ymm3
	vpsubd ymm0, ymm8, ymm0
	vpsubd ymm3, ymm3, ymm6
	vpmaxsd ymm3, ymm3, ymm15
	vpmaxsd ymm0, ymm0, ymm15
	vpabsd ymm7, ymm7
	vpminsd ymm3, ymm3, ymm6
	vpminsd ymm0, ymm0, ymm6
	vpsubd ymm7, ymm8, ymm7
	vpaddd ymm0, ymm9, ymm0
	vpaddd ymm3, ymm9, ymm3
	vpmaxsd ymm7, ymm7, ymm15
	vpslld ymm0, ymm0, 8
	vpor ymm1, ymm1, ymm3
	vpminsd ymm6, ymm7, ymm6
	vpaddd ymm4, ymm9, ymm6
	vpslld ymm2, ymm4, 16
	vpor ymm0, ymm0, ymm2
	vpor ymm7, ymm1, ymm0
.L1bce83:
	vmovdqu ymmword ptr [r13 + 4*r14 - 32], ymm5
	vmovdqu ymmword ptr [r13 + 4*r14], ymm7
	add rdx, 8
	mov r14, rsi
	jmp .L1bca9f
.L1bce9d:
	cmp r12d, r14d
	setbe dl
	or dl, byte ptr [rsp + 11]
	jne .L1bd360
	mov rdx, qword ptr [rsp + 16]
	mov rdi, qword ptr [rsp + 40]
	mov rsi, qword ptr [rsp + 32]
	vpmovzxbw ymm2, xmmword ptr [rcx + r12 - 16]
	vmovdqa ymm3, ymmword ptr [rsp + 480]
	vmovdqa ymm5, ymmword ptr [rsp + 448]
	vmovdqa ymm6, ymmword ptr [rsp + 416]
	vmovdqa ymm7, ymmword ptr [rsp + 384]
	vmovdqa ymm8, ymmword ptr [rsp + 352]
	vpaddw ymm2, ymm2, ymmword ptr [rsp + 512]
	vmovq xmm1, qword ptr [rdi + rdx - 8]
	vmovq xmm0, qword ptr [rsi + rdx - 8]
	vpunpcklbw xmm1, xmm1, xmm1
	vpunpcklbw xmm0, xmm0, xmm0
	vpmovzxbw ymm1, xmm1
	vpmovzxbw ymm0, xmm0
	vpaddw ymm1, ymm1, ymm3
	vpaddw ymm0, ymm0, ymm3
	vpunpcklwd ymm3, ymm2, ymm1
	vpunpckhwd ymm1, ymm2, ymm1
	vpunpcklwd ymm4, ymm2, ymm0
	vpunpckhwd ymm0, ymm2, ymm0
	vpmaddwd ymm2, ymm3, ymm5
	vpmaddwd ymm5, ymm1, ymm5
	vpmaddwd ymm3, ymm3, ymm7
	vpmaddwd ymm1, ymm1, ymm7
	vpaddd ymm2, ymm2, ymm6
	vpaddd ymm5, ymm5, ymm6
	vpsrad ymm2, ymm2, 8
	vpsrad ymm5, ymm5, 8
	vpackssdw ymm2, ymm2, ymm5
	vpmaddwd ymm5, ymm8, ymm4
	vpaddd ymm3, ymm3, ymm5
	vpmaddwd ymm5, ymm8, ymm0
	vpaddd ymm3, ymm3, ymm6
	vpsrad ymm3, ymm3, 8
	vpaddd ymm1, ymm1, ymm5
	vmovdqa ymm5, ymmword ptr [rsp + 320]
	vpaddd ymm1, ymm1, ymm6
	vpsrad ymm1, ymm1, 8
	vpackssdw ymm1, ymm3, ymm1
	vpackuswb ymm1, ymm1, ymmword ptr [rsp + 288]
	vpmaddwd ymm3, ymm4, ymm5
	vpmaddwd ymm0, ymm0, ymm5
	vpbroadcastq ymm4, qword ptr [rip + menu_header_long_242b28]
	vpaddd ymm3, ymm3, ymm6
	vpaddd ymm0, ymm0, ymm6
	vpsrad ymm3, ymm3, 8
	vpsrad ymm0, ymm0, 8
	vpackssdw ymm0, ymm3, ymm0
	vpbroadcastq ymm3, qword ptr [rip + menu_header_long_243018]
	vpackuswb ymm0, ymm2, ymm0
	vpshufb ymm2, ymm0, ymm3
	vpshufb ymm3, ymm1, ymm3
	vpshufb ymm0, ymm0, ymm4
	vpshufb ymm1, ymm1, ymm4
	vpunpcklbw ymm2, ymm2, ymm3
	vpunpcklbw ymm1, ymm0, ymm1
	vperm2i128 ymm7, ymm2, ymm1, 49
	vinserti128 ymm5, ymm2, xmm1, 1
	cmp r8d, 358
	ja .L1bd297
	vpbroadcastd ymm4, dword ptr [rip + int_23fcfc]
	vmovdqa ymm14, ymmword ptr [rip + block_244f40]
	vmovdqa ymm1, ymmword ptr [rip + block_244de0]
	vmovdqa ymmword ptr [rsp + 192], ymm7
	vpand ymm6, ymm5, ymm4
	vpshufb ymm8, ymm5, ymm14
	vpshufb ymm9, ymm5, ymm1
	vpmaxud ymm2, ymm6, ymm8
	vpsubd ymm11, ymm6, ymm8
	vpsubd ymm12, ymm9, ymm6
	vpmaxud ymm10, ymm2, ymm9
	vpminud ymm2, ymm6, ymm8
	vpminud ymm2, ymm2, ymm9
	vpcmpeqd ymm13, ymm10, ymm8
	vpsubd ymm8, ymm8, ymm9
	vpcmpeqd ymm6, ymm10, ymm6
	vpsubd ymm3, ymm10, ymm2
	vmovdqa ymmword ptr [rsp + 224], ymm2
	vpaddd ymm2, ymm3, ymm3
	vpslld ymm0, ymm3, 2
	vpaddd ymm11, ymm11, ymm0
	vpaddd ymm12, ymm12, ymm2
	vblendvps ymm11, ymm11, ymm12, ymm13
	vpand ymm12, ymm7, ymm4
	vpshufb ymm13, ymm7, ymm1
	vblendvps ymm6, ymm11, ymm8, ymm6
	vpshufb ymm11, ymm7, ymm14
	vpsubd ymm10, ymm13, ymm12
	vpmaxud ymm4, ymm12, ymm11
	vmovaps ymmword ptr [rsp + 128], ymm6
	vpsubd ymm15, ymm12, ymm11
	vpmaxud ymm14, ymm4, ymm13
	vpminud ymm4, ymm12, ymm11
	vpminud ymm9, ymm4, ymm13
	vmovdqa ymm4, ymmword ptr [rsp + 256]
	vpcmpeqd ymm7, ymm14, ymm11
	vpcmpeqd ymm12, ymm14, ymm12
	vpsubd ymm6, ymm14, ymm9
	vpslld ymm1, ymm6, 2
	vpaddd ymm8, ymm6, ymm6
	vpaddd ymm15, ymm15, ymm1
	vpaddd ymm10, ymm10, ymm8
	vmovdqa ymmword ptr [rsp + 160], ymm1
	vmovdqa ymm1, ymm5
	vmovdqa ymm5, ymmword ptr [rsp + 224]
	vblendvps ymm7, ymm15, ymm10, ymm7
	vpsubd ymm10, ymm11, ymm13
	vpbroadcastd ymm13, dword ptr [rip + menu_header_int_23ff58]
	vpbroadcastd ymm11, dword ptr [rip + menu_header_int_2403b4]
	vblendvps ymm12, ymm7, ymm10, ymm12
	vpmulld ymm14, ymm3, ymm4
	vpaddd ymm7, ymm14, ymm13
	vpbroadcastd ymm14, dword ptr [rip + menu_header_int_23fe68]
	vpmaddwd ymm10, ymm11, ymm3
	vpsrld ymm7, ymm7, 2
	vpmulld ymm7, ymm7, ymm14
	vpsrld ymm7, ymm7, 19
	vpaddd ymm7, ymm7, ymmword ptr [rsp + 128]
	vpsrad ymm15, ymm7, 31
	vpand ymm15, ymm15, ymm10
	vpaddd ymm7, ymm15, ymm7
	vpcmpgtd ymm15, ymm10, ymm7
	vpandn ymm10, ymm15, ymm10
	vpsubd ymm7, ymm7, ymm10
	vpbroadcastd ymm10, dword ptr [rip + menu_header_int_240b48]
	vpsubd ymm0, ymm7, ymm0
	vpabsd ymm0, ymm0
	vpsubd ymm0, ymm2, ymm0
	vpmaddwd ymm15, ymm10, ymm3
	vpaddd ymm15, ymm15, ymm7
	vpsubd ymm7, ymm7, ymm2
	vpabsd ymm7, ymm7
	vpsubd ymm7, ymm2, ymm7
	vpabsd ymm2, ymm15
	vpxor xmm15, xmm15, xmm15
	vpsubd ymm2, ymm2, ymm3
	vpmaxsd ymm7, ymm7, ymm15
	vpmaxsd ymm0, ymm0, ymm15
	vpmaxsd ymm2, ymm2, ymm15
	vpminsd ymm7, ymm7, ymm3
	vpminsd ymm0, ymm0, ymm3
	vpminsd ymm2, ymm2, ymm3
	vpaddd ymm0, ymm0, ymm5
	vpaddd ymm7, ymm7, ymm5
	vpaddd ymm3, ymm2, ymm5
	vpbroadcastd ymm2, dword ptr [rip + int_240220]
	vpslld ymm0, ymm0, 16
	vpand ymm5, ymm1, ymm2
	vpand ymm1, ymm2, ymmword ptr [rsp + 192]
	vpor ymm3, ymm5, ymm3
	vpslld ymm5, ymm7, 8
	vpor ymm0, ymm5, ymm0
	vpor ymm5, ymm3, ymm0
	vpmulld ymm0, ymm6, ymm4
	vpmaddwd ymm3, ymm11, ymm6
	vpaddd ymm0, ymm13, ymm0
	vpsrld ymm0, ymm0, 2
	vpmulld ymm0, ymm0, ymm14
	vpsrld ymm0, ymm0, 19
	vpaddd ymm0, ymm12, ymm0
	vpsrad ymm7, ymm0, 31
	vpand ymm7, ymm7, ymm3
	vpaddd ymm0, ymm7, ymm0
	vpcmpgtd ymm7, ymm3, ymm0
	vpandn ymm3, ymm7, ymm3
	vpsubd ymm0, ymm0, ymm3
	vpsubd ymm7, ymm0, ymmword ptr [rsp + 160]
	vpmaddwd ymm3, ymm10, ymm6
	vpaddd ymm3, ymm0, ymm3
	vpsubd ymm0, ymm0, ymm8
	vpabsd ymm0, ymm0
	vpabsd ymm3, ymm3
	vpsubd ymm0, ymm8, ymm0
	vpsubd ymm3, ymm3, ymm6
	vpmaxsd ymm3, ymm3, ymm15
	vpmaxsd ymm0, ymm0, ymm15
	vpabsd ymm7, ymm7
	vpminsd ymm3, ymm3, ymm6
	vpminsd ymm0, ymm0, ymm6
	vpsubd ymm7, ymm8, ymm7
	vpaddd ymm0, ymm9, ymm0
	vpaddd ymm3, ymm9, ymm3
	vpmaxsd ymm7, ymm7, ymm15
	vpslld ymm0, ymm0, 8
	vpor ymm1, ymm1, ymm3
	vpminsd ymm6, ymm7, ymm6
	vpaddd ymm4, ymm9, ymm6
	vpslld ymm2, ymm4, 16
	vpor ymm0, ymm0, ymm2
	vpor ymm7, ymm1, ymm0
.L1bd297:
	mov r14, r12
	vmovdqu ymmword ptr [rax + 4*r12 - 64], ymm5
	vmovdqu ymmword ptr [rax + 4*r12 - 32], ymm7
	jmp .L1bd360
.L1bd2ad:
	mov rax, qword ptr [rsp + 32]
	mov rsi, qword ptr [rsp + 40]
	mov rdx, r14
	movzx ecx, byte ptr [r15 + r14]
	shr rdx
	movzx eax, byte ptr [rax + rdx]
	movzx edx, byte ptr [rsi + rdx]
	imul ecx, ecx, 298
	add edx, -128
	add eax, -128
	imul esi, edx, 459
	lea esi, [rsi + rcx - 4640]
	mov edi, esi
	sar esi, 31
	sar edi, 8
	andn esi, esi, edi
	cmp esi, ebx
	cmovge esi, ebx
	imul edi, eax, -55
	imul edx, edx, 4294967160
	lea edi, [rdi + rcx - 4640]
	add edx, edi
	mov edi, edx
	sar edx, 31
	sar edi, 8
	andn edx, edx, edi
	cmp edx, ebx
	cmovge edx, ebx
	imul eax, eax, 541
	shl edx, 8
	or edx, esi
	mov rsi, qword ptr [rsp + 120]
	lea eax, [rax + rcx - 4640]
	mov ecx, eax
	sar eax, 31
	sar ecx, 8
	andn eax, eax, ecx
	cmp eax, ebx
	cmovge eax, ebx
	shl eax, 16
	lea edi, [rax + rdx - 16777216]
	vzeroupper
	call shift_pixel_hue
	mov rcx, qword ptr [rsp + 24]
	mov dword ptr [rcx + 4*r14], eax
	inc r14
.L1bd360:
	cmp r14, r12
	jb .L1bd2ad
	mov r10, qword ptr [rsp + 88]
	mov rsi, qword ptr [rsp + 112]
	add r15, r12
	add qword ptr [rsp + 24], r10
	inc rsi
	add r13, r10
	jmp .L1bca37
.L1bd386:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size convert_video_frame_to_rgba, . - convert_video_frame_to_rgba
.endif

// Scales the header or footer picture into its texture.
.ifndef FROM_C_render_header_picture
	.section .text.render_header_picture,"ax",@progbits
	.globl render_header_picture
	.type render_header_picture,@function
render_header_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -64
	sub rsp, 640
	mov dword ptr [rsp + 4], r8d
	mov dword ptr [rsp], ecx
	mov qword ptr [rsp + 72], rdx
	mov qword ptr [rsp + 64], rsi
	test edi, edi
	mov eax, 16384
	mov r12d, 868352
	mov r15d, r9d
	mov r14d, edi
	mov rbx, qword ptr [rip + picture_loader_shared]
	cmove r12, rax
	call is_theme_picture_override_on
	test eax, eax
	je .L1bd3f6
	mov edi, r14d
	mov esi, r15d
	call find_theme_of_picture
	jmp .L1bd3f8
.L1bd3f6:
	xor eax, eax
.L1bd3f8:
	mov ecx, dword ptr [rip + header_picture_index]
	cmp ecx, 2
	jl .L1bd41c
	movsxd rcx, dword ptr [rip + header_picture_index]
	lea rdx, [rip + data_2c0380]
	imul rcx, rcx, 36
	movsx ecx, word ptr [rcx + rdx - 70]
	jmp .L1bd428
.L1bd41c:
	movabs rcx, 627065227368
	mov ecx, dword ptr [rcx]
.L1bd428:
	lea rdi, [rbx + r12]
	mov qword ptr [rsp + 80], rdi
	test eax, eax
	je .L1bd8cb
	mov esi, dword ptr [rsp]
	mov eax, eax
	vmovsd xmm2, qword ptr [rip + long_2436a0]
	vmovsd xmm3, qword ptr [rip + long_2436a8]
	xor r9d, r9d
	imul rax, rax, 10
	imul edx, esi, 420
	vcvtsi2sd xmm0, xmm15, edx
	xor edx, edx
	vcvtsi2sd xmm1, xmm15, ecx
	lea rcx, [rip + menu_header_data_2c0310]
	add rcx, rax
	mov eax, r14d
	lea rax, [rax + 4*rax]
	vdivsd xmm0, xmm0, xmm1
	lea r8, [rcx + rax - 10]
	mov cx, 5
	movzx eax, byte ptr [r8]
	vaddsd xmm0, xmm0, xmm2
	vcvtsi2sd xmm1, xmm15, eax
	movzx eax, byte ptr [r8 + 1]
	vcvttsd2si r12d, xmm0
	vdivsd xmm3, xmm3, xmm1
	imul eax, esi
	vcvtsi2sd xmm1, xmm15, eax
	vdivsd xmm4, xmm1, qword ptr [rip + long_2443d0]
	mov eax, esi
	vcvttpd2dq xmm0, xmm0
	div cx
	vcvtdq2pd xmm0, xmm0
	vmulsd xmm1, xmm0, xmm2
	vcvtsi2sd xmm0, xmm15, esi
	movzx r10d, ax
	lea eax, [8*r12]
	vfmadd213sd xmm1, xmm3, xmm4
	vfnmadd231sd xmm1, xmm0, xmm2
	push 100
	pop rcx
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0xa7,0x5e,0x08,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0xba,0x5e,0x08,0x00
.endif
	cdq
	mov ebx, 16711935
	mov r14, rdi
	idiv ecx
	mov edx, dword ptr [rsp + 4]
	mov ecx, esi
	lea eax, [rax + rax + 2]
	mov qword ptr [rsp + 176], r10
	vmovsd qword ptr [rsp + 16], xmm3
	vmovsd qword ptr [rsp + 136], xmm4
	mov qword ptr [rsp + 152], r12
	mov qword ptr [rsp + 104], r8
	mov qword ptr [rsp + 96], rcx
	lea ecx, [r10 + r10]
	mov dword ptr [rsp + 8], eax
	movsxd rax, r12d
	mov dword ptr [rsp + 60], ecx
	lea rcx, [rdi + 8*r10]
	mov qword ptr [rsp + 144], rax
	mov qword ptr [rsp + 88], rcx
	lea ecx, [r12 + 2]
	cmp esi, ecx
	cmovl ecx, esi
	mov eax, ecx
	vandpd xmm1, xmm1, xmm2
	sar eax, 31
	vmovapd xmmword ptr [rsp + 304], xmm1
	vcvtsi2sd xmm1, xmm15, edx
	vsubsd xmm0, xmm0, xmm4
	andn eax, eax, ecx
	mov qword ptr [rsp + 256], rax
	mov eax, edx
	mov qword ptr [rsp + 112], rax
	vmovsd qword ptr [rsp + 24], xmm1
	vmulsd xmm1, xmm3, qword ptr [rip + long_2437a0]
	vmovsd qword ptr [rsp + 128], xmm0
	vmovsd qword ptr [rsp + 192], xmm1
.L1bd597:
	cmp r9, qword ptr [rsp + 112]
	je .L1bdb82
	mov al, byte ptr [r8 + 2]
	test al, al
	je .L1bd5bf
	vcvtsi2sd xmm0, xmm15, r9d
	vaddsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vmulsd xmm3, xmm0, qword ptr [rsp + 16]
	jmp .L1bd5df
.L1bd5bf:
	mov ecx, dword ptr [rsp + 4]
	sub ecx, r9d
	vcvtsi2sd xmm0, xmm15, ecx
	vaddsd xmm3, xmm0, qword ptr [rip + long_2435c8]
	vmovsd xmm0, qword ptr [rsp + 24]
	vfnmadd132sd xmm3, xmm0, qword ptr [rsp + 16]
.L1bd5df:
	vmovapd xmm0, xmm3
	test al, al
	je .L1bd5f1
	vmovsd xmm0, qword ptr [rsp + 24]
	vsubsd xmm0, xmm0, xmm3
.L1bd5f1:
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a8]
	movzx eax, byte ptr [r8 + 3]
	xor edx, edx
	vdivsd xmm0, xmm0, qword ptr [rsp + 24]
	vcvtsi2sd xmm1, xmm15, eax
	vucomisd xmm1, xmm0
	jae .L1bd63e
	movzx ecx, byte ptr [r8 + 4]
	mov edx, 256
	vcvtsi2sd xmm2, xmm15, ecx
	vucomisd xmm0, xmm2
	jae .L1bd63e
	vsubsd xmm0, xmm0, xmm1
	vmulsd xmm0, xmm0, qword ptr [rip + long_2433c8]
	sub ecx, eax
	vcvtsi2sd xmm1, xmm15, ecx
	vdivsd xmm0, xmm0, xmm1
	vcvttsd2si edx, xmm0
.L1bd63e:
	mov rax, r9
	imul rax, qword ptr [rsp + 72]
	vsubsd xmm0, xmm3, qword ptr [rsp + 192]
	mov r13, qword ptr [rsp + 96]
	mov r15d, dword ptr [rsp + 4]
	mov rcx, qword ptr [rsp + 88]
	mov dword ptr [rsp + 40], edx
	mov qword ptr [rsp + 120], r9
	vmovsd qword ptr [rsp + 224], xmm3
	add rax, qword ptr [rsp + 64]
	mov edi, r15d
	mov qword ptr [rsp + 32], rax
	mov rax, r9
	imul rax, r13
	lea rax, [rcx + 4*rax]
	mov qword ptr [rsp + 184], rax
	call clamp_to_index
	vmovsd xmm0, qword ptr [rsp + 224]
	cdqe
	mov edi, r15d
	vaddsd xmm0, xmm0, qword ptr [rsp + 192]
	imul rax, r13
	lea rax, [r14 + 4*rax]
	mov qword ptr [rsp + 168], rax
	call clamp_to_index
	cdqe
	xor r8d, r8d
	imul rax, r13
	lea rax, [r14 + 4*rax]
	mov qword ptr [rsp + 160], rax
.L1bd6d7:
	cmp r8, qword ptr [rsp + 256]
	je .L1bd8b9
	mov edi, dword ptr [rsp + 60]
	lea rcx, [r8 + r8]
	mov eax, r8d
	xor edx, edx
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	mov esi, ecx
	sub esi, r12d
	div edi
	mov eax, esi
	neg eax
	cmovs eax, esi
	mov esi, edx
	not esi
	add esi, edi
	cmp edx, dword ptr [rsp + 176]
	cmovb esi, edx
	vucomisd xmm0, qword ptr [rsp + 304]
	movsxd rdx, esi
	mov rsi, qword ptr [rsp + 184]
	mov r15d, dword ptr [rsi + 4*rdx]
	mov edx, dword ptr [rsp + 40]
	mov r13d, edx
	ja .L1bd74d
	mov r13d, edx
	cmp eax, dword ptr [rsp + 8]
	jge .L1bd74d
	imul eax, edx
	cdq
	idiv dword ptr [rsp + 8]
	mov r13d, eax
.L1bd74d:
	mov qword ptr [rsp + 224], r8
	test r13d, r13d
	je .L1bd895
	cmp rcx, qword ptr [rsp + 144]
	jge .L1bd787
	vcvtsi2sd xmm0, xmm15, r8d
	vaddsd xmm1, xmm0, qword ptr [rip + long_2436a0]
	vmovsd xmm0, qword ptr [rsp + 136]
	vfmadd132sd xmm1, xmm0, qword ptr [rsp + 16]
	jmp .L1bd7a9
.L1bd787:
	mov eax, r12d
	sub eax, r8d
	vcvtsi2sd xmm0, xmm15, eax
	vaddsd xmm1, xmm0, qword ptr [rip + long_2435c8]
	vmovsd xmm0, qword ptr [rsp + 128]
	vfnmadd132sd xmm1, xmm0, qword ptr [rsp + 16]
.L1bd7a9:
	vsubsd xmm0, xmm1, qword ptr [rsp + 192]
	mov r14d, dword ptr [rsp]
	vmovsd qword ptr [rsp + 48], xmm1
	mov edi, r14d
	call clamp_to_index
	vmovsd xmm0, qword ptr [rsp + 48]
	mov edi, r14d
	mov r12d, eax
	vaddsd xmm0, xmm0, qword ptr [rsp + 192]
	call clamp_to_index
	mov rsi, qword ptr [rsp + 168]
	movsxd rcx, r12d
	cdqe
	mov r14, qword ptr [rsp + 80]
	mov edx, dword ptr [rsi + 4*rcx]
	mov dword ptr [rsp + 320], edx
	mov edx, dword ptr [rsi + 4*rax]
	mov dword ptr [rsp + 324], edx
	mov rdx, qword ptr [rsp + 160]
	mov ecx, dword ptr [rdx + 4*rcx]
	mov dword ptr [rsp + 328], ecx
	mov ecx, 131074
	mov eax, dword ptr [rdx + 4*rax]
	xor edx, edx
	mov dword ptr [rsp + 332], eax
	mov eax, 131074
.L1bd82c:
	cmp rdx, 4
	je .L1bd84b
	mov esi, dword ptr [rsp + 4*rdx + 320]
	inc rdx
	mov edi, esi
	shr esi, 8
	and edi, ebx
	and esi, ebx
	add eax, edi
	add ecx, esi
	jmp .L1bd82c
.L1bd84b:
	mov esi, r15d
	mov edx, 256
	shr eax, 2
	shr ecx, 2
	shr r15d, 8
	mov r12, qword ptr [rsp + 152]
	and eax, ebx
	sub edx, r13d
	and esi, ebx
	and ecx, ebx
	and r15d, ebx
	imul esi, edx
	imul eax, r13d
	imul r15d, edx
	imul ecx, r13d
	add eax, esi
	add ecx, r15d
	shr eax, 8
	and ecx, 4278255360
	and eax, ebx
	or ecx, eax
	mov r15d, ecx
.L1bd895:
	mov esi, dword ptr [rbp + 16]
	mov edi, r15d
	call shift_pixel_hue
	mov rcx, qword ptr [rsp + 32]
	mov r8, qword ptr [rsp + 224]
	mov dword ptr [rcx + 4*r8], eax
	inc r8
	jmp .L1bd6d7
.L1bd8b9:
	mov r9, qword ptr [rsp + 120]
	mov r8, qword ptr [rsp + 104]
	inc r9
	jmp .L1bd597
.L1bd8cb:
	vpbroadcastd ymm0, dword ptr [rip + int_2404fc]
	vpbroadcastd ymm1, dword ptr [rip + int_23fcfc]
	vpbroadcastd ymm2, dword ptr [rip + int_240220]
	mov eax, dword ptr [rsp + 4]
	xor ecx, ecx
	mov qword ptr [rsp + 8], 0
	mov qword ptr [rsp + 32], rax
	lea rax, [r12 + rbx + 3]
	mov qword ptr [rsp + 48], rax
	vmovdqa ymmword ptr [rsp + 192], ymm2
	vmovdqa ymmword ptr [rsp + 224], ymm0
	vmovdqa ymmword ptr [rsp + 256], ymm1
.L1bd91f:
	cmp rcx, qword ptr [rsp + 32]
	je .L1bdb82
	mov rbx, qword ptr [rsp + 72]
	mov eax, dword ptr [rsp]
	xor r15d, r15d
	mov qword ptr [rsp + 40], rcx
	imul rbx, rcx
	add rbx, qword ptr [rsp + 64]
	mov r13d, eax
	imul r13d, ecx
.L1bd94a:
	mov eax, dword ptr [rsp]
	mov r14d, eax
	sub r14d, r15d
	jbe .L1bdb68
	lea esi, [r15 + r13]
	shl esi, 2
	add rsi, rdi
	cmp r14d, 64
	push 64
	pop rax
	cmovae r14d, eax
	mov rax, qword ptr [rsp + 8]
	xor ecx, ecx
	xor edx, edx
	add eax, r15d
	shl eax, 2
	add rax, qword ptr [rsp + 48]
.L1bd982:
	cmp r14, rdx
	je .L1bd998
	xor edi, edi
	cmp byte ptr [rax + 4*rdx], -1
	setne dil
	inc rdx
	or ecx, edi
	jmp .L1bd982
.L1bd998:
	mov r12d, r15d
	test ecx, ecx
	je .L1bdb46
	mov ecx, dword ptr [rbp + 16]
	lea rdi, [rsp + 320]
	mov edx, r14d
	vzeroupper
	call copy_row_with_hue_shift
	vbroadcastss ymm12, dword ptr [rip + int_240660]
	vmovdqa ymm13, ymmword ptr [rsp + 256]
	vbroadcastss ymm14, dword ptr [rip + int_240138]
	vmovdqa ymm15, ymmword ptr [rip + block_244f40]
	xor eax, eax
.L1bd9de:
	cmp rax, r14
	jae .L1bdb27
	vmovdqa ymm2, ymmword ptr [rsp + 4*rax + 320]
	vmovdqa ymm3, ymmword ptr [rsp + 4*rax + 352]
	vmovdqa ymm5, ymmword ptr [rsp + 224]
	vmovdqa ymm11, ymmword ptr [rip + block_244de0]
	vpsrld ymm0, ymm2, 24
	vpsrld ymm1, ymm3, 24
	vpshufb ymm9, ymm3, ymm15
	vpmaxud ymm4, ymm0, ymm5
	vpmaxud ymm5, ymm1, ymm5
	vcvtdq2ps ymm10, ymm9
	vpshufb ymm9, ymm2, ymm11
	vcvtdq2ps ymm4, ymm4
	vcvtdq2ps ymm5, ymm5
	vcvtdq2ps ymm9, ymm9
	vdivps ymm7, ymm12, ymm4
	vdivps ymm6, ymm12, ymm5
	vpand ymm4, ymm13, ymm2
	vpand ymm5, ymm13, ymm3
	vcvtdq2ps ymm4, ymm4
	vcvtdq2ps ymm8, ymm5
	vpshufb ymm5, ymm2, ymm15
	vcvtdq2ps ymm5, ymm5
	vfmadd213ps ymm4, ymm7, ymm14
	vfmadd213ps ymm8, ymm6, ymm14
	vfmadd213ps ymm5, ymm7, ymm14
	vfmadd213ps ymm9, ymm7, ymm14
	vpshufb ymm7, ymm3, ymm11
	vmovdqa ymm11, ymmword ptr [rsp + 192]
	vfmadd213ps ymm10, ymm6, ymm14
	vcvtdq2ps ymm7, ymm7
	vfmadd213ps ymm7, ymm6, ymm14
	vcvttps2dq ymm4, ymm4
	vcvttps2dq ymm6, ymm8
	vpand ymm2, ymm11, ymm2
	vpand ymm3, ymm11, ymm3
	vpminsd ymm4, ymm4, ymm13
	vpminsd ymm6, ymm6, ymm13
	vpor ymm2, ymm4, ymm2
	vcvttps2dq ymm4, ymm5
	vpor ymm3, ymm6, ymm3
	vcvttps2dq ymm6, ymm10
	vpminsd ymm4, ymm4, ymm13
	vpminsd ymm6, ymm6, ymm13
	vpslld ymm4, ymm4, 8
	vpslld ymm6, ymm6, 8
	vpor ymm2, ymm2, ymm4
	vcvttps2dq ymm4, ymm9
	vpor ymm3, ymm3, ymm6
	vcvttps2dq ymm6, ymm7
	vpminsd ymm4, ymm4, ymm13
	vpminsd ymm6, ymm6, ymm13
	vpslld ymm4, ymm4, 16
	vpslld ymm6, ymm6, 16
	vpor ymm2, ymm2, ymm4
	vpxor xmm4, xmm4, xmm4
	vpor ymm3, ymm3, ymm6
	vpcmpgtd ymm1, ymm1, ymm4
	vpcmpgtd ymm0, ymm0, ymm4
	vpand ymm1, ymm1, ymm3
	vpand ymm0, ymm0, ymm2
	vmovdqa ymmword ptr [rsp + 4*rax + 320], ymm0
	vmovdqa ymmword ptr [rsp + 4*rax + 352], ymm1
	add rax, 16
	jmp .L1bd9de
.L1bdb27:
	lea rdi, [rbx + 4*r12]
	lea edx, [4*r14]
	lea rsi, [rsp + 320]
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xf3,0x24,0xe4,0xff
.else
	.byte 0x67,0xe8,0xa6,0x20,0xe4,0xff
.endif
	jmp .L1bdb58
.L1bdb46:
	mov ecx, dword ptr [rbp + 16]
	lea rdi, [rbx + 4*r12]
	mov edx, r14d
	vzeroupper
	call copy_row_with_hue_shift
.L1bdb58:
	mov rdi, qword ptr [rsp + 80]
	add r14d, r15d
	mov r15d, r14d
	jmp .L1bd94a
.L1bdb68:
	mov rax, qword ptr [rsp + 8]
	add eax, dword ptr [rsp]
	mov rcx, qword ptr [rsp + 40]
	inc rcx
	mov qword ptr [rsp + 8], rax
	jmp .L1bd91f
.L1bdb82:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size render_header_picture, . - render_header_picture
.endif

// Picks the newest complete buffer of a given generation.
.ifndef FROM_C_find_newest_ready_buffer
	.section .text.find_newest_ready_buffer,"ax",@progbits
	.globl find_newest_ready_buffer
	.type find_newest_ready_buffer,@function
find_newest_ready_buffer:
	lea rcx, [rdi + 40]
	lea r8, [rdi + 48]
	push -1
	pop rax
	xor r9d, r9d
.L1bdbe2:
	mov r10d, dword ptr [rdi + 4]
	cmp r9, r10
	jae .L1bdc37
	cmp r9, 8
	jae .L1bdc37
	mov r10d, dword ptr [r8 - 8]
	test r10d, r10d
	sete r11b
	or r10b, r11b
	test r10b, 1
	jne .L1bdc2e
	mov r10d, dword ptr [r8 - 4]
	cmp r10d, esi
	jne .L1bdc2e
	mov r10d, dword ptr [r8]
	cmp r10d, edx
	ja .L1bdc2e
	test eax, eax
	js .L1bdc2b
	mov r11d, eax
	mov r10d, dword ptr [r8]
	shl r11, 4
	cmp r10d, dword ptr [rcx + r11 + 8]
	jbe .L1bdc2e
.L1bdc2b:
	mov eax, r9d
.L1bdc2e:
	inc r9
	add r8, 16
	jmp .L1bdbe2
.L1bdc37:
	ret
	.size find_newest_ready_buffer, . - find_newest_ready_buffer
.endif

// Converts elapsed ticks to a frame number at 30 per second.
.ifndef FROM_C_get_frame_from_ticks
	.section .text.get_frame_from_ticks,"ax",@progbits
	.globl get_frame_from_ticks
	.type get_frame_from_ticks,@function
get_frame_from_ticks:
	test rdx, rdx
	mov rcx, rdx
	sete dl
	sub rdi, rsi
	setbe sil
	xor eax, eax
	or sil, dl
	jne .L1bdc58
	imul rax, rdi, 30
	xor edx, edx
	div rcx
.L1bdc58:
	ret
	.size get_frame_from_ticks, . - get_frame_from_ticks
.endif

// Applies the hue shift to one pixel, keeping alpha.
.ifndef FROM_C_shift_pixel_hue
	.section .text.shift_pixel_hue,"ax",@progbits
	.globl shift_pixel_hue
	.type shift_pixel_hue,@function
shift_pixel_hue:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	lea eax, [rsi - 360]
	cmp eax, 4294966937
	jb .L1bdc87
	mov edi, ebx
	and ebx, 4278190080
	bswap edi
	shr edi, 8
	call shift_color_hue_30
	bswap eax
	shr eax, 8
	or ebx, eax
.L1bdc87:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size shift_pixel_hue, . - shift_pixel_hue
.endif

// Checks whether a custom picture may replace the theme's one.
.ifndef FROM_C_is_theme_picture_override_on
	.section .text.is_theme_picture_override_on,"ax",@progbits
	.globl is_theme_picture_override_on
	.type is_theme_picture_override_on,@function
is_theme_picture_override_on:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 627065227432
	xor ebx, ebx
	cmp dword ptr [rax], 0
	je .L1bdcee
	cmp dword ptr [rip + header_picture_index], 0
	je .L1bdcba
	mov eax, dword ptr [rip + header_picture_index]
	dec eax
	jmp .L1bdcc2
.L1bdcba:
	call get_theme_settings_block
	mov eax, dword ptr [rax + 36]
.L1bdcc2:
	cmp eax, 56
	je .L1bdcee
	call get_theme_settings_block
	cmp dword ptr [rax + 36], 32
	je .L1bdcee
	cmp dword ptr [rip + header_picture_index], 0
	je .L1bdce0
	push 1
	pop rbx
	jmp .L1bdcee
.L1bdce0:
	call get_theme_settings_block
	xor ebx, ebx
	cmp dword ptr [rax + 36], 55
	setne bl
.L1bdcee:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_theme_picture_override_on, . - is_theme_picture_override_on
.endif

// Copies a pixel row, shifting the hue when needed.
.ifndef FROM_C_copy_row_with_hue_shift
	.section .text.copy_row_with_hue_shift,"ax",@progbits
	.globl copy_row_with_hue_shift
	.type copy_row_with_hue_shift,@function
copy_row_with_hue_shift:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 96
	mov ebx, ecx
	mov r14, rsi
	lea eax, [rbx - 360]
	cmp eax, 4294966937
	jae .L1bdd38
	shl edx, 2
	mov rsi, r14
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp memcpy
	nop
.L1bdd38:
	vpbroadcastd ymm1, dword ptr [rip + int_23fcfc]
	vpbroadcastd ymm5, dword ptr [rip + menu_header_int_23ff58]
	vpbroadcastd ymm6, dword ptr [rip + menu_header_int_23fe68]
	vmovd xmm0, ebx
	mov eax, edx
	xor esi, esi
	vpxor xmm7, xmm7, xmm7
	vpbroadcastd ymm0, xmm0
	vmovdqa ymmword ptr [rsp + 32], ymm0
	mov qword ptr [rsp + 24], rax
	xor eax, eax
.L1bdd71:
	lea ecx, [rsi + 8]
	cmp ecx, edx
	ja .L1bdeb1
	mov esi, eax
	add eax, 32
	vmovdqu ymm10, ymmword ptr [r14 + rsi]
	vpshufb ymm2, ymm10, ymmword ptr [rip + block_244f40]
	vpshufb ymm3, ymm10, ymmword ptr [rip + block_244de0]
	vpand ymm15, ymm10, ymm1
	vpmaxud ymm11, ymm15, ymm2
	vpsubd ymm8, ymm15, ymm2
	vpsubd ymm9, ymm3, ymm15
	vpmaxud ymm4, ymm11, ymm3
	vpminud ymm11, ymm15, ymm2
	vpminud ymm11, ymm11, ymm3
	vpcmpeqd ymm0, ymm4, ymm2
	vpsubd ymm2, ymm2, ymm3
	vpcmpeqd ymm3, ymm15, ymm4
	vpsubd ymm12, ymm4, ymm11
	vpand ymm4, ymm10, ymmword ptr [rip + menu_header_block_2449c0]
	vpaddd ymm13, ymm12, ymm12
	vpslld ymm14, ymm12, 2
	vpaddd ymm8, ymm8, ymm14
	vpaddd ymm9, ymm9, ymm13
	vblendvps ymm0, ymm8, ymm9, ymm0
	vblendvps ymm0, ymm0, ymm2, ymm3
	vpmulld ymm3, ymm12, ymmword ptr [rsp + 32]
	vpmaddwd ymm2, ymm12, ymmword ptr [rip + menu_header_block_244bc0]
	vpaddd ymm3, ymm3, ymm5
	vpsrld ymm3, ymm3, 2
	vpmulld ymm3, ymm3, ymm6
	vpsrld ymm3, ymm3, 19
	vpaddd ymm0, ymm3, ymm0
	vpsrad ymm3, ymm0, 31
	vpand ymm3, ymm3, ymm2
	vpaddd ymm0, ymm3, ymm0
	vpcmpgtd ymm3, ymm2, ymm0
	vpandn ymm2, ymm3, ymm2
	vpsubd ymm0, ymm0, ymm2
	vpmaddwd ymm2, ymm12, ymmword ptr [rip + menu_header_block_245400]
	vpsubd ymm3, ymm0, ymm14
	vpabsd ymm3, ymm3
	vpsubd ymm3, ymm13, ymm3
	vpmaxsd ymm3, ymm3, ymm7
	vpminsd ymm3, ymm3, ymm12
	vpaddd ymm3, ymm11, ymm3
	vpslld ymm3, ymm3, 16
	vpaddd ymm2, ymm0, ymm2
	vpsubd ymm0, ymm0, ymm13
	vpabsd ymm0, ymm0
	vpabsd ymm2, ymm2
	vpsubd ymm0, ymm13, ymm0
	vpsubd ymm2, ymm2, ymm12
	vpmaxsd ymm0, ymm0, ymm7
	vpmaxsd ymm2, ymm2, ymm7
	vpminsd ymm0, ymm0, ymm12
	vpminsd ymm2, ymm2, ymm12
	vpaddd ymm0, ymm11, ymm0
	vpaddd ymm2, ymm11, ymm2
	vpslld ymm0, ymm0, 8
	vpor ymm2, ymm4, ymm2
	vpor ymm0, ymm0, ymm3
	vpor ymm0, ymm2, ymm0
	vmovdqu ymmword ptr [rdi + rsi], ymm0
	mov esi, ecx
	jmp .L1bdd71
.L1bdeb1:
	mov r13d, esi
	mov qword ptr [rsp + 32], rdi
	lea r15, [4*r13]
.L1bdec1:
	cmp r13, qword ptr [rsp + 24]
	jae .L1bdeef
	mov r12d, r15d
	mov esi, ebx
	and r12d, -4
	mov edi, dword ptr [r14 + r12]
	vzeroupper
	call shift_pixel_hue
	mov rcx, qword ptr [rsp + 32]
	inc r13
	add r15, 4
	mov dword ptr [rcx + r12], eax
	jmp .L1bdec1
.L1bdeef:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size copy_row_with_hue_shift, . - copy_row_with_hue_shift
.endif

// Checks the video header is ready and enabled for a slot.
.ifndef FROM_C_is_video_header_enabled
	.section .text.is_video_header_enabled,"ax",@progbits
	.globl is_video_header_enabled
	.type is_video_header_enabled,@function
is_video_header_enabled:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call is_current_theme_video_ready
	test eax, eax
	je .L1c1422
	mov edi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	jmp is_picture_feature_enabled
.L1c1422:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_video_header_enabled, . - is_video_header_enabled
.endif

// Draws the header background as several colour gradient bands.
.ifndef FROM_C_draw_header_gradient_bands
	.section .text.draw_header_gradient_bands,"ax",@progbits
	.globl draw_header_gradient_bands
	.type draw_header_gradient_bands,@function
draw_header_gradient_bands:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov r14, rsi
	vmovsd qword ptr [rbp - 48], xmm1
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 104], rdi
	push 7
	pop rdi
	call get_shifted_accent_color
	mov r15d, eax
	push 6
	pop rdi
	call get_theme_color_173f76
	mov dword ptr [rbp - 52], r15d
	cmp eax, 1677858934
	jne .L201310
	push 7
	pop rdi
	call get_theme_color_173f76
	cmp eax, 1677886718
	jne .L201310
	mov esi, dword ptr [rip + theme_accent_setting]
	mov edi, 89841
	call shift_color_hue_30
	jmp .L20132a
.L201310:
	push 6
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rip + menu_header_long_243f98]
	mov edi, eax
	mov esi, r15d
	call blend_colors
.L20132a:
	vmovapd xmm0, xmmword ptr [rbp - 96]
	mov r12d, eax
	vmulsd xmm0, xmm0, qword ptr [rip + long_243718]
	vcvttsd2si r15d, xmm0
	mov r13d, r15d
	inc r13d
	sete bl
	or bl, byte ptr [rip + byte_30fefc]
	push 6
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rip + long_242b98]
	mov edi, eax
	xor esi, esi
	mov dword ptr [rip + accent_color_primary], eax
	call blend_colors
	vxorpd xmm0, xmm0, xmm0
	mov dword ptr [rip + accent_color_secondary], eax
	test bl, 1
	mov rbx, r14
	vmovsd qword ptr [rbp - 64], xmm0
	mov r14, qword ptr [rbp - 104]
	jne .L2013bf
	not r15d
	vmovsd xmm4, qword ptr [rip + long_243370]
	vxorps xmm1, xmm1, xmm1
	vxorps xmm5, xmm5, xmm5
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	vcvtsi2sd xmm0, xmm15, r15d
	vcvtsi2sd xmm2, xmm15, r13d
	vmovsd qword ptr [rbp - 64], xmm2
	vmovsd xmm3, qword ptr [rbp - 48]
	vmovaps xmm6, xmm4
	call draw_gradient_box
.L2013bf:
	vmovddup xmm0, qword ptr [rbp - 96]
	vmulpd xmm0, xmm0, xmmword ptr [rip + menu_header_block_241b00]
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	push 6
	pop rdi
	call load_gradient_colors
	vpermilpd xmm2, xmmword ptr [rbp - 80], 1
	vmovsd xmm4, qword ptr [rip + long_243370]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm5, xmm5, xmm5
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	mov dword ptr [rip + accent_color_primary], r12d
	vmovapd xmmword ptr [rbp - 128], xmm2
	vmovaps xmm6, xmm4
	vmovsd xmm3, qword ptr [rbp - 48]
	call draw_gradient_box
	vmovapd xmm0, xmmword ptr [rbp - 80]
	vmovapd xmm3, xmmword ptr [rbp - 128]
	vmovsd xmm4, qword ptr [rip + long_243370]
	mov r15d, dword ptr [rbp - 52]
	vxorps xmm1, xmm1, xmm1
	vxorps xmm5, xmm5, xmm5
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	mov dword ptr [rip + accent_color_secondary], r12d
	mov dword ptr [rip + accent_color_primary], r15d
	vsubsd xmm2, xmm0, xmm3
	vmovapd xmm0, xmm3
	vmovsd xmm3, qword ptr [rbp - 48]
	vmovaps xmm6, xmm4
	call draw_gradient_box
	vmovapd xmm0, xmmword ptr [rbp - 80]
	vmovapd xmm1, xmmword ptr [rbp - 96]
	vmovsd xmm4, qword ptr [rip + long_243370]
	vmovsd xmm3, qword ptr [rbp - 48]
	mov dword ptr [rip + accent_color_secondary], r15d
	vxorps xmm5, xmm5, xmm5
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	vsubsd xmm1, xmm1, xmm0
	vaddsd xmm2, xmm1, qword ptr [rbp - 64]
	vmovaps xmm6, xmm4
	vxorpd xmm1, xmm1, xmm1
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp draw_gradient_box
	.size draw_header_gradient_bands, . - draw_header_gradient_bands
.endif

// Draws a text with shadow or outline, shrinking it until it fits the width.
.ifndef FROM_C_draw_fitted_title_text
	.section .text.draw_fitted_title_text,"ax",@progbits
	.globl draw_fitted_title_text
	.type draw_fitted_title_text,@function
draw_fitted_title_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1000
	mov qword ptr [rbp - 72], rdi
	mov edi, r9d
	mov r13d, r9d
	mov ebx, r8d
	vmovsd qword ptr [rbp - 56], xmm2
	vmovsd qword ptr [rbp - 64], xmm1
	vmovsd qword ptr [rbp - 112], xmm0
	mov r12d, ecx
	mov qword ptr [rbp - 104], rdx
	mov r14d, esi
	call get_shifted_accent_color
	mov dword ptr [rbp - 44], eax
	call get_selected_theme_id
	cmp eax, 55
	jne .L201748
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	jne .L201748
	test r14d, r14d
	je .L201733
	cmp r14d, 15
	sete al
	cmp r13d, 25
	sete cl
	or cl, al
	jne .L201748
	push 22
	pop rdx
	mov edi, dword ptr [rbp - 44]
	xor esi, esi
	jmp .L201740
.L201733:
	call get_light_accent_color
	push 48
	pop rdx
	mov esi, dword ptr [rbp - 44]
	mov edi, eax
.L201740:
	call mix_colors
	mov dword ptr [rbp - 44], eax
.L201748:
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rbp - 64]
	mov eax, r12d
	lea rdx, [rip + picture_flash_values]
	lea r12, [rbp - 1024]
	vaddsd xmm0, xmm0, qword ptr [rip + menu_header_long_242928]
	vaddsd xmm2, xmm1, qword ptr [rip + long_242ae0]
	mov qword ptr [rbp - 96], rax
	movsxd rax, r14d
	xor r14d, r14d
	imul rcx, rax, 48
	imul rax, rax, 24
	lea r13, [rcx + rdx + 1824]
	lea rcx, [rip + overlay_atlas_textures]
	lea rax, [rax + rcx + 208]
	mov qword ptr [rbp - 88], rax
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd qword ptr [rbp - 80], xmm2
.L2017aa:
	cmp r14d, 2
	je .L201861
	call get_theme_settings_block
	mov rcx, qword ptr [rbp - 96]
	mov edi, dword ptr [rbp - 44]
	mov r15d, dword ptr [rax + 4*rcx + 8]
	call format_hex_color_1b9a5a
	mov rcx, qword ptr [rbp + 16]
	mov rdx, qword ptr [rbp - 104]
	mov rdi, r12
	lea rsi, [rbp - 136]
	mov r8d, ebx
	mov r9, rax
	mov qword ptr [rsp], rcx
	mov ecx, r15d
	call build_html_text
	vmovsd xmm0, qword ptr [rbp - 112]
	vmovsd xmm1, qword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rbp - 56]
	vmovsd xmm3, qword ptr [rip + long_243b40]
	mov rdi, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 88]
	mov rsi, r13
	mov rcx, r12
	call update_cached_text_field
	vxorpd xmm0, xmm0, xmm0
	test r14d, r14d
	jne .L20183e
	mov rdi, qword ptr [rbp - 72]
	mov rsi, r13
	lea rdx, [rip + aTextwidth]
	movabs rcx, 627065229480
	call read_flash_number_member
.L20183e:
	vmovsd xmm2, qword ptr [rbp - 80]
	vucomisd xmm2, xmm0
	jae .L201861
	vcvtsi2sd xmm1, xmm15, ebx
	inc r14d
	vmulsd xmm1, xmm2, xmm1
	vdivsd xmm0, xmm1, xmm0
	vcvttsd2si ebx, xmm0
	jmp .L2017aa
.L201861:
	add rsp, 1000
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_fitted_title_text, . - draw_fitted_title_text
.endif

// Unsure: paints small shapes into one of two header bitmaps.
.ifndef FROM_C_paint_header_bitmap_shapes
	.section .text.paint_header_bitmap_shapes,"ax",@progbits
	.globl paint_header_bitmap_shapes
	.type paint_header_bitmap_shapes,@function
paint_header_bitmap_shapes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov rax, qword ptr [rip + long_31c4e8]
	mov dword ptr [rbp - 72], esi
	mov dword ptr [rbp - 44], edi
	test rax, rax
	je .L20d590
	vmovsd xmm5, qword ptr [rip + menu_bitmap_scale]
	vmovapd xmm7, xmm1
	cmp dword ptr [rbp - 44], 0
	lea rcx, [rax + 4608]
	vmovsd qword ptr [rbp - 64], xmm2
	cmovne rcx, rax
	mov qword ptr [rbp - 176], rcx
	vmulsd xmm1, xmm2, xmm5
	vmulsd xmm8, xmm0, xmm5
	vmulsd xmm0, xmm1, qword ptr [rip + long_243650]
	push 40
	pop rax
	push 96
	pop r12
	cmove r12d, eax
	je .L20d319
	vmovsd xmm3, qword ptr [rip + menu_header_long_243d48]
	vmulsd xmm6, xmm8, qword ptr [rip + long_2427f8]
	vmovsd xmm2, qword ptr [rip + menu_header_long_243e58]
	vmovaps xmmword ptr [rbp - 128], xmm3
	vmovsd xmm3, qword ptr [rip + menu_header_long_242e38]
	push 2
	jmp .L20d341
.L20d319:
	vmovsd xmm2, qword ptr [rip + long_2436a0]
	vfnmadd213sd xmm3, xmm5, xmm8
	vmulsd xmm4, xmm0, xmm2
	vsubsd xmm6, xmm3, xmm4
	vxorpd xmm3, xmm3, xmm3
	vmovapd xmmword ptr [rbp - 128], xmm3
	vmovsd xmm3, qword ptr [rip + long_2445e8]
	push 17
.L20d341:
	pop rax
	cmp dword ptr [rbp - 44], 0
	vmovsd qword ptr [rbp - 88], xmm3
	vmovapd xmm3, xmm0
	mov dword ptr [rbp - 48], eax
	je .L20d35c
	vmulsd xmm3, xmm8, qword ptr [rip + menu_header_long_242830]
.L20d35c:
	vmovapd xmm4, xmm0
	je .L20d36a
	vmulsd xmm4, xmm1, qword ptr [rip + menu_header_long_243d50]
.L20d36a:
	vmulsd xmm2, xmm1, xmm2
	vcvtsi2sd xmm1, xmm15, r12d
	vmovsd qword ptr [rbp - 96], xmm6
	vmovsd qword ptr [rbp - 112], xmm8
	je .L20d389
	vmulsd xmm0, xmm8, qword ptr [rip + long_242b90]
	jmp .L20d392
.L20d389:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xc9,0x99,0x05,0x36,0x62,0x03,0x00
.else
	.byte 0xc4,0xe2,0xc9,0x99,0x05,0x1f,0x62,0x03,0x00
.endif
.L20d392:
	vdivsd xmm3, xmm1, xmm3
	vdivsd xmm1, xmm1, xmm4
	vfmadd213sd xmm5, xmm7, xmm2
	mov r15d, dword ptr [rip + header_bitmap_height]
	lea r13, [rip + menu_bitmap_target]
	vmovsd qword ptr [rbp - 56], xmm7
	mov edi, r15d
	vmovsd qword ptr [rbp - 168], xmm5
	vmovsd qword ptr [rbp - 80], xmm3
	vmovsd qword ptr [rbp - 160], xmm1
	call round_and_clamp
	vmovsd xmm0, qword ptr [rbp - 112]
	mov edi, r15d
	mov ebx, eax
	call round_and_clamp
	vmovsd xmm0, qword ptr [rbp - 56]
	mov rdi, r13
	mov r14d, eax
	call scale_and_clip_row
	vmovsd xmm0, qword ptr [rbp - 56]
	mov rdi, r13
	mov r15d, eax
	vaddsd xmm0, xmm0, qword ptr [rbp - 64]
	call scale_and_clip_row
	mov rdi, r13
	mov esi, ebx
	mov edx, r14d
	mov ecx, r15d
	mov r8d, eax
	mov dword ptr [rbp - 68], eax
	call mark_dirty_tiles
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0x9f,0x62,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0x88,0x62,0x03,0x00
.endif
	vmovapd xmm3, xmmword ptr [rbp - 128]
	vmovsd xmm5, qword ptr [rbp - 80]
	vmovsd xmm7, qword ptr [rip + long_2436a0]
	vmovsd xmm2, qword ptr [rbp - 96]
	vmovsd xmm4, qword ptr [rbp - 88]
	mov eax, r12d
	movsxd r14, r14d
	shr eax
	vcvtsi2sd xmm0, xmm15, eax
	movsxd rax, ebx
	mov qword ptr [rbp - 144], rax
	lea rax, [4*rax]
	mov qword ptr [rbp - 136], rax
	vmovsd qword ptr [rbp - 152], xmm0
	vxorpd xmm6, xmm3, xmm1
	vmovapd xmmword ptr [rbp - 112], xmm6
.L20d473:
	cmp r15d, dword ptr [rbp - 68]
	jge .L20d590
	vcvtsi2sd xmm0, xmm15, r15d
	mov r13, qword ptr [rbp - 136]
	mov rbx, qword ptr [rbp - 144]
	vaddsd xmm0, xmm0, xmm7
	vsubsd xmm0, xmm0, qword ptr [rbp - 168]
	vmulsd xmm8, xmm0, qword ptr [rbp - 160]
	vaddsd xmm9, xmm8, qword ptr [rbp - 152]
	vmovsd qword ptr [rbp - 56], xmm8
	vmovsd qword ptr [rbp - 64], xmm9
.L20d4b6:
	cmp rbx, r14
	jge .L20d588
	vcvtsi2sd xmm0, xmm15, ebx
	vaddsd xmm0, xmm0, xmm7
	vsubsd xmm0, xmm0, xmm2
	vmulsd xmm0, xmm5, xmm0
	vaddsd xmm1, xmm4, xmm0
	vfmadd231sd xmm1, xmm3, xmm8
	vcvttsd2si eax, xmm1
	cmp r12d, eax
	jbe .L20d57c
	vfmadd213sd xmm0, xmm6, xmm9
	vcvttsd2si ecx, xmm0
	cmp r12d, ecx
	jbe .L20d57c
	imul ecx, r12d
	mov rdx, qword ptr [rbp - 176]
	add ecx, eax
	shl eax, 2
	shr ecx
	not al
	movzx ecx, byte ptr [rdx + rcx]
	and al, 4
	shrx ecx, ecx, eax
	and ecx, 15
	imul ecx, dword ptr [rbp - 48]
	cmp dword ptr [rbp - 44], 0
	je .L20d52f
	movzx eax, cl
	mov dl, 5
	div dl
	movzx eax, al
	add ecx, eax
.L20d52f:
	test ecx, ecx
	je .L20d57c
	mov edi, dword ptr [rip + int_30e840]
	mov esi, dword ptr [rbp - 72]
	mov edx, ecx
	imul edi, r15d
	add rdi, qword ptr [rip + menu_bitmap_target]
	add rdi, r13
	call blend_pixel_over
	vmovsd xmm9, qword ptr [rbp - 64]
	vmovsd xmm8, qword ptr [rbp - 56]
	vmovsd xmm7, qword ptr [rip + long_2436a0]
	vmovapd xmm6, xmmword ptr [rbp - 112]
	vmovsd xmm5, qword ptr [rbp - 80]
	vmovsd xmm4, qword ptr [rbp - 88]
	vmovapd xmm3, xmmword ptr [rbp - 128]
	vmovsd xmm2, qword ptr [rbp - 96]
.L20d57c:
	inc rbx
	add r13, 4
	jmp .L20d4b6
.L20d588:
	inc r15d
	jmp .L20d473
.L20d590:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size paint_header_bitmap_shapes, . - paint_header_bitmap_shapes
.endif

// Returns the title word shown for a theme.
.ifndef FROM_C_get_theme_brand_name
	.section .text.get_theme_brand_name,"ax",@progbits
	.globl get_theme_brand_name
	.type get_theme_brand_name,@function
get_theme_brand_name:
	test esi, esi
	jne .L20e0bf
	push 1
	pop rax
	shlx rax, rax, rdi
	movabs rcx, 4602678819172645005
	and rcx, rax
	jne .L20e0bf
	xor eax, eax
	ret
.L20e0bf:
	lea eax, [rdi - 12]
	cmp eax, 9
	jbe .L20e0eb
	lea eax, [rdi - 51]
	cmp eax, 3
	jbe .L20e103
	cmp edi, 33
	je .L20e133
	cmp edi, 5
	je .L20e13b
	cmp edi, 27
	je .L20e143
	cmp edi, 1
	jne .L20e123
	lea rax, [rip + aSerendipity]
	ret
.L20e0eb:
	lea rcx, [rip + jpt_20E0F9]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rax, [rip + aLeonida]
	ret
.L20e103:
	lea rcx, [rip + jpt_20E111]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rax, [rip + aVelora]
	ret
	lea rax, [rip + data_265828]
	ret
.L20e123:
	lea rax, [rip + data_25d459]
	ret
	lea rax, [rip + aILeonidaI]
	ret
.L20e133:
	lea rax, [rip + aSemjaseS]
	ret
.L20e13b:
	lea rax, [rip + aConsoleTrainer]
	ret
.L20e143:
	lea rax, [rip + aLugia]
	ret
	lea rax, [rip + aExpulsion]
	ret
	.size get_theme_brand_name, . - get_theme_brand_name
.endif

// Sizes, clears and places one of the drawing bitmaps.
.ifndef FROM_C_prepare_header_bitmap
	.section .text.prepare_header_bitmap,"ax",@progbits
	.globl prepare_header_bitmap
	.type prepare_header_bitmap,@function
prepare_header_bitmap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov r14d, esi
	lea r15, [rip + gradient_bitmap_cache]
	mov rbx, rdi
	vxorpd xmm4, xmm4, xmm4
	imul rax, r14, 112
	mov rdi, qword ptr [rax + r15]
	test rdi, rdi
	sete cl
	vucomisd xmm4, xmm2
	setae dl
	or dl, cl
	je .L20e532
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L20e532:
	add r15, rax
	lea rax, [rip + data_2bf2e0]
	vmovsd qword ptr [rbp - 40], xmm1
	vmovsd qword ptr [rbp - 32], xmm0
	movzx ecx, word ptr [rax + 4*r14 + 16]
	add r14, 4
	vmovsd qword ptr [r15 + 64], xmm0
	vmovsd qword ptr [r15 + 72], xmm1
	vmovsd qword ptr [r15 + 80], xmm2
	vmovsd qword ptr [r15 + 88], xmm3
	vcvtsi2sd xmm4, xmm15, ecx
	cmp esi, 5
	je .L20e576
	cmp esi, 2
	jne .L20e586
.L20e576:
	vucomisd xmm4, xmm2
	jbe .L20e586
	vmovsd xmm0, qword ptr [rip + long_243370]
	jmp .L20e58a
.L20e586:
	vdivsd xmm0, xmm4, xmm2
.L20e58a:
	movzx edx, word ptr [rax + 4*r14 + 2]
	vmovsd qword ptr [r15 + 96], xmm0
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0xd2,0x4d,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0xbb,0x4d,0x03,0x00
.endif
	movabs rcx, 4607182418800017408
	xor esi, esi
	mov qword ptr [r15 + 104], rcx
	and dword ptr [r15 + 16], 0
	vcvtsi2sd xmm0, xmm15, edx
	mov dword ptr [r15 + 20], edx
	vdivsd xmm1, xmm0, xmm3
	vcmpltsd xmm0, xmm0, xmm3
	vblendvpd xmm0, xmm2, xmm1, xmm0
	vmovlpd qword ptr [r15 + 24], xmm0
	imul edx, dword ptr [r15 + 8]
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x25,0x1a,0xdf,0xff
.else
	.byte 0x67,0xe8,0xae,0x15,0xdf,0xff
.endif
	mov edi, r14d
	call get_picture_slot_buffer
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 40]
	mov rdi, rbx
	mov rsi, rax
	vdivsd xmm2, xmm0, qword ptr [r15 + 96]
	vdivsd xmm3, xmm0, qword ptr [r15 + 24]
	vmovsd xmm0, qword ptr [rbp - 32]
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp set_object_placement
	.size prepare_header_bitmap, . - prepare_header_bitmap
.endif

// Draws the shading strip over the header using fixed alpha curves.
.ifndef FROM_C_draw_header_shade
	.section .text.draw_header_shade,"ax",@progbits
	.globl draw_header_shade
	.type draw_header_shade,@function
draw_header_shade:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14, rdi
	xor edi, edi
	vmovsd qword ptr [rbp - 40], xmm1
	vmovsd qword ptr [rbp - 32], xmm0
	mov rbx, rsi
	call load_gradient_colors
	xor edi, edi
	call get_theme_opacity
	vmovsd qword ptr [rbp - 24], xmm0
	call get_theme_settings_block
	vmovsd xmm1, qword ptr [rbp - 32]
	vmovsd xmm2, qword ptr [rbp - 40]
	vmovsd xmm3, qword ptr [rbp - 24]
	mov edx, dword ptr [rax + 40]
	lea rcx, [rip + menu_header_data_2c55a0]
	lea r8, [rip + menu_header_data_2c55c0]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r14
	mov rsi, rbx
	and edx, 1
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	jmp draw_soft_shadow_edge
	.size draw_header_shade, . - draw_header_shade
.endif

// Unsure: draws gradient filled letter polygons for the title logo.
.ifndef FROM_C_draw_header_wordmark
	.section .text.draw_header_wordmark,"ax",@progbits
	.globl draw_header_wordmark
	.type draw_header_wordmark,@function
draw_header_wordmark:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 608
	vdivsd xmm2, xmm1, qword ptr [rip + long_2426c8]
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd xmm4, qword ptr [rip + long_2436a0]
	vmovsd xmm0, qword ptr [rip + long_243560]
	vmovsd qword ptr [rsp + 24], xmm1
	vbroadcastsd ymm1, qword ptr [rip + long_2436a0]
	mov r14, rdi
	xor edi, edi
	mov dword ptr [rsp + 56], ecx
	mov dword ptr [rsp + 60], edx
	mov rbx, rsi
	xor r13d, r13d
	vmulsd xmm3, xmm2, qword ptr [rip + menu_header_long_2431e0]
	vfmadd213sd xmm0, xmm2, xmm4
	vmovapd xmmword ptr [rsp + 128], xmm2
	vmovsd qword ptr [rsp + 120], xmm3
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	vmovaps xmmword ptr [rsp + 144], xmm0
	vbroadcastsd ymm0, xmm2
	vmovapd xmm2, xmmword ptr [rip + menu_header_block_2424a0]
	vfmadd213pd xmm2, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xfd,0xb8,0x0d,0x3d,0x6e,0x03,0x00
.else
	.byte 0xc4,0xe2,0xfd,0xb8,0x0d,0x26,0x6e,0x03,0x00
.endif
	vcvttpd2dq xmm2, xmm2
	vcvtdq2pd xmm2, xmm2
	vmovaps xmmword ptr [rsp + 80], xmm2
	vcvttpd2dq xmm0, ymm1
	vcvtdq2pd ymm0, xmm0
	vmovaps ymmword ptr [rsp + 160], ymm0
	vmulsd xmm0, xmm3, xmm4
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	vcvttsd2si eax, xmm0
	add eax, eax
	vcvtsi2sd xmm0, xmm15, eax
	vmovsd qword ptr [rsp + 48], xmm0
	vzeroupper
	call load_gradient_colors
	xor edi, edi
	call get_theme_opacity
	vcmpltsd xmm0, xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rip + long_242ad0]
	vmovsd xmm4, qword ptr [rsp + 32]
	vmovsd xmm5, qword ptr [rsp + 24]
	mov rdi, r14
	mov rsi, rbx
	vandnpd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rsp + 48]
	vmovapd xmmword ptr [rsp + 64], xmm0
	vsubsd xmm3, xmm1, xmm0
	vmovsd xmm0, qword ptr [rip + long_243380]
	vxorpd xmm1, xmm1, xmm1
	vmovsd qword ptr [rsp + 104], xmm3
	vfmadd213sd xmm0, xmm3, xmm4
	vmovapd xmm2, xmm0
	vmovsd qword ptr [rsp + 112], xmm0
	vxorpd xmm0, xmm0, xmm0
	vmovsd qword ptr [rsp + 40], xmm0
	vmovapd xmm0, xmm3
	vmovaps xmm3, xmmword ptr [rsp + 144]
	call draw_header_gradient_piece
	vpermilpd xmm0, xmmword ptr [rsp + 160], 1
	vmovapd xmm3, xmmword ptr [rsp + 80]
	vmovsd xmm4, qword ptr [rsp + 32]
	vmovsd xmm2, qword ptr [rip + long_243380]
	vmovsd xmm5, qword ptr [rsp + 24]
	mov rdi, r14
	mov rsi, rbx
	vsubsd xmm0, xmm0, qword ptr [rsp + 64]
	vshufpd xmm1, xmm3, xmm3, 1
	vhsubpd xmm3, xmm3, xmm3
	vfmadd213sd xmm2, xmm0, xmm4
	call draw_header_gradient_piece
	vmovsd xmm5, qword ptr [rsp + 24]
	vmovapd ymm1, ymmword ptr [rsp + 160]
	vmovsd xmm0, qword ptr [rsp + 104]
	vmovsd xmm2, qword ptr [rsp + 112]
	vmovsd xmm4, qword ptr [rsp + 32]
	mov rdi, r14
	mov rsi, rbx
	mov qword ptr [rsp + 64], r14
	mov qword ptr [rsp + 80], rbx
	vsubsd xmm3, xmm5, xmm1
	vzeroupper
	call draw_header_gradient_piece
	lea r14, [rsp + 304]
	lea rbx, [rip + menu_header_data_2c55e0]
.L20e871:
	cmp r13d, 2
	je .L20ea28
	vmovsd xmm3, qword ptr [rsp + 24]
	xor eax, eax
	vxorpd xmm0, xmm0, xmm0
	test r13d, r13d
	sete cl
	je .L20e895
	vmovsd xmm0, qword ptr [rsp + 32]
.L20e895:
	vmovsd xmm2, qword ptr [rsp + 48]
	mov al, cl
	lea eax, [rax + rax - 1]
	vcvtsi2sd xmm1, xmm15, eax
	vfmadd213sd xmm2, xmm1, xmm0
	vmovsd qword ptr [rsp + 288], xmm2
	and qword ptr [rsp + 296], 0
	push 1
	pop r15
	vmovsd xmm4, qword ptr [rsp + 120]
	mov rax, r14
	xor ecx, ecx
.L20e8cb:
	cmp rcx, 5
	je .L20e8fe
	vcvtss2sd xmm2, xmm15, dword ptr [rbx + 8*rcx]
	inc r15d
	vmulsd xmm2, xmm1, xmm2
	vfmadd213sd xmm2, xmm4, xmm0
	vmovsd qword ptr [rax], xmm2
	vcvtss2sd xmm2, xmm15, dword ptr [rbx + 8*rcx + 4]
	inc rcx
	vmulsd xmm2, xmm4, xmm2
	vmovsd qword ptr [rax + 8], xmm2
	add rax, 16
	jmp .L20e8cb
.L20e8fe:
	push 8
	pop rcx
	push 4
	pop rdx
.L20e904:
	test edx, edx
	js .L20e93a
	mov esi, ecx
	dec edx
	add ecx, -2
	inc r15d
	vcvtss2sd xmm2, xmm15, dword ptr [rbx + 4*rsi]
	vcvtss2sd xmm5, xmm15, dword ptr [rbx + 4*rsi + 4]
	vmulsd xmm2, xmm1, xmm2
	vfnmadd213sd xmm5, xmm4, xmm3
	vfmadd213sd xmm2, xmm4, xmm0
	vmovsd qword ptr [rax], xmm2
	vmovsd qword ptr [rax + 8], xmm5
	add rax, 16
	jmp .L20e904
.L20e93a:
	vmovsd xmm4, qword ptr [rsp + 48]
	vmovaps ymm2, ymmword ptr [rsp + 160]
	xor ecx, ecx
	vmovsd qword ptr [rsp + 208], xmm4
	vmovsd qword ptr [rsp + 216], xmm3
	vmovsd qword ptr [rsp + 224], xmm4
	vmovups ymmword ptr [rsp + 232], ymm2
	vmovapd xmm2, xmmword ptr [rsp + 144]
	vmovsd qword ptr [rsp + 264], xmm2
	vmovsd qword ptr [rsp + 272], xmm4
	vmovsd qword ptr [rsp + 280], xmm2
.L20e993:
	cmp rcx, 80
	je .L20e9c4
	vmovsd xmm2, qword ptr [rsp + rcx + 208]
	vmovsd xmm3, qword ptr [rsp + rcx + 216]
	inc r15d
	vfmadd213sd xmm2, xmm1, xmm0
	vmovsd qword ptr [rax + rcx], xmm2
	vmovsd qword ptr [rax + rcx + 8], xmm3
	add rcx, 16
	jmp .L20e993
.L20e9c4:
	vzeroupper
	call get_theme_settings_block
	vmovsd xmm0, qword ptr [rsp + 40]
	test byte ptr [rax + 40], 1
	je .L20e9e0
	vmovsd xmm0, qword ptr [rip + long_2436a0]
.L20e9e0:
	call sample_theme_gradient
	xor edi, edi
	mov r12d, eax
	call get_theme_opacity
	mov rdi, qword ptr [rsp + 64]
	mov rsi, qword ptr [rsp + 80]
	mov edx, r12d
	lea rcx, [rsp + 288]
	mov r8d, r15d
	call fill_polygon
	vmovsd xmm0, qword ptr [rsp + 40]
	inc r13d
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rsp + 40], xmm0
	jmp .L20e871
.L20ea28:
	vmovsd xmm0, qword ptr [rsp + 32]
	vmovsd xmm1, qword ptr [rsp + 24]
	cmp dword ptr [rsp + 60], 0
	je .L20eb7c
	call min_of_two_ratios
	cmp dword ptr [rsp + 56], 0
	je .L20ea68
	vmovapd xmm3, xmm0
	vmovsd xmm0, qword ptr [rip + menu_header_long_2444d0]
	vmovsd xmm1, qword ptr [rsp + 32]
	vmovapd xmm2, xmmword ptr [rsp + 128]
	jmp .L20ea98
.L20ea68:
	vmovsd xmm0, qword ptr [rip + long_242698]
	vmovapd xmm2, xmmword ptr [rsp + 128]
	vmovsd xmm1, qword ptr [rsp + 32]
	vfmadd213sd xmm0, xmm2, xmm1
	vdivsd xmm0, xmm0, qword ptr [rip + long_244748]
	vminsd xmm3, xmm0, xmm2
	vmovsd xmm0, qword ptr [rip + long_2436a0]
.L20ea98:
	vmulsd xmm4, xmm3, qword ptr [rip + menu_header_long_242e40]
	vmovsd qword ptr [rsp + 48], xmm3
	vfmadd231sd xmm4, xmm1, xmm0
	vsubsd xmm0, xmm2, xmm3
	vmovsd qword ptr [rsp + 24], xmm0
	vmovsd qword ptr [rsp + 40], xmm4
	call get_theme_settings_block
	vmovsd xmm1, qword ptr [rsp + 40]
	test byte ptr [rax + 40], 1
	je .L20ead6
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	jmp .L20eaeb
.L20ead6:
	vmovsd xmm0, qword ptr [rip + menu_header_long_2444d8]
	vfmadd132sd xmm0, xmm1, qword ptr [rsp + 48]
	vdivsd xmm0, xmm0, qword ptr [rsp + 32]
.L20eaeb:
	vmovsd xmm1, qword ptr [rsp + 24]
	vmulsd xmm1, xmm1, qword ptr [rip + menu_header_long_243d58]
	vmovsd qword ptr [rsp + 24], xmm1
	call sample_theme_gradient
	mov r15d, eax
	push 12
	pop rdi
	call load_gradient_colors
	mov r12, qword ptr [rip + menu_header_long_2d17a0]
	xor ebx, ebx
	lea r14, [rip + menu_header_data_2c5608]
.L20eb1f:
	vmovsd xmm0, qword ptr [rsp + 40]
	mov edx, r15d
	cmp rbx, 3
	je .L20eb4d
	cmp rbx, 6
	je .L20eb7c
	vcvtsi2sd xmm0, xmm15, ebx
	vdivsd xmm0, xmm0, qword ptr [rip + long_243570]
	call sample_theme_gradient
	vmovsd xmm0, qword ptr [rsp + 40]
	mov edx, eax
.L20eb4d:
	vmovsd xmm1, qword ptr [rsp + 24]
	vmovsd xmm2, qword ptr [rsp + 48]
	movzx r13d, byte ptr [rbx + r14]
	mov rdi, qword ptr [rsp + 64]
	mov rsi, qword ptr [rsp + 80]
	mov rcx, r12
	mov r8d, r13d
	call fill_scaled_polygon
	inc rbx
	lea r12, [r12 + 4*r13]
	jmp .L20eb1f
.L20eb7c:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_header_wordmark, . - draw_header_wordmark
.endif

// Unsure: draws layered polygons forming a decorative header picture.
.ifndef FROM_C_draw_header_scene_logo
	.section .text.draw_header_scene_logo,"ax",@progbits
	.globl draw_header_scene_logo
	.type draw_header_scene_logo,@function
draw_header_scene_logo:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	vmovsd qword ptr [rbp - 72], xmm2
	vmovsd qword ptr [rbp - 64], xmm1
	vmovsd qword ptr [rbp - 56], xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vmovsd xmm1, qword ptr [rip + menu_row_height]
	mov rbx, rdx
	mov r15, rsi
	mov r14, rdi
	xor r12d, r12d
	vxorpd xmm2, xmm2, xmm2
	lea r13, [rip + menu_header_data_241c00]
	vmulsd xmm3, xmm1, qword ptr [rip + long_243b48]
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd qword ptr [rbp - 88], xmm1
	vmovsd xmm1, qword ptr [rip + menu_stage_scale]
	vmovsd qword ptr [rbp - 104], xmm3
	vmovsd qword ptr [rbp - 96], xmm1
.L20ebf6:
	cmp r12d, 11
	je .L20ec87
	vmovsd xmm1, qword ptr [rip + long_244618]
	xor eax, eax
	test r12b, 1
	vmovsd qword ptr [rbp - 48], xmm2
	vmovsd xmm4, qword ptr [rip + long_244830]
	vxorpd xmm5, xmm5, xmm5
	mov rdi, r14
	mov rsi, r15
	mov edx, 13625576
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa9,0x0d,0x05,0x4b,0x03,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa9,0x0d,0xee,0x4a,0x03,0x00
.endif
	sete al
	vmovsd xmm2, qword ptr [rbp - 56]
	vmovsd xmm6, qword ptr [rbp - 104]
	xor ecx, ecx
	vmovsd xmm0, qword ptr [r13 + 8*rax]
	mov eax, r12d
	and eax, 2
	vmulsd xmm3, xmm2, xmm1
	vcvtsi2sd xmm1, xmm15, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd9,0xa9,0x0d,0x18,0x58,0x03,0x00
.else
	.byte 0xc4,0xe2,0xd9,0xa9,0x0d,0x01,0x58,0x03,0x00
.endif
	vmulsd xmm4, xmm2, xmm1
	vmovsd xmm1, qword ptr [rbp - 80]
	vxorpd xmm2, xmm2, xmm2
	call draw_quad
	vmovsd xmm2, qword ptr [rbp - 48]
	inc r12d
	vaddsd xmm2, xmm2, qword ptr [rip + long_243370]
	jmp .L20ebf6
.L20ec87:
	vxorpd xmm1, xmm1, xmm1
	push 8
	pop r12
.L20ec8f:
	sub r12d, 1
	jb .L20ed4c
	vmovsd xmm3, qword ptr [rip + long_244308]
	vmovsd xmm2, qword ptr [rbp - 56]
	vmovsd qword ptr [rbp - 48], xmm1
	vmovsd xmm4, qword ptr [rip + long_2446f0]
	vmovsd xmm7, qword ptr [rip + long_244318]
	mov rdi, r14
	mov rsi, r15
	mov edx, 8376528
	xor ecx, ecx
	vmovsd xmm6, qword ptr [rbp - 88]
	vmovapd xmm0, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xee,0x58,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xd7,0x58,0x03,0x00
.endif
	vmovsd xmm1, qword ptr [rip + menu_header_long_242a78]
	vfmadd132sd xmm1, xmm4, qword ptr [rbp - 48]
	vmulsd xmm0, xmm2, xmm0
	vmulsd xmm5, xmm2, xmm1
	vmovapd xmm2, xmm3
	vmovsd xmm3, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 80]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xb9,0x15,0x71,0x57,0x03,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xb9,0x15,0x5a,0x57,0x03,0x00
.endif
	vaddsd xmm4, xmm0, xmm0
	vsubsd xmm3, xmm5, xmm0
	vmovsd xmm0, qword ptr [rip + menu_header_long_243c10]
	vfmadd132sd xmm0, xmm7, qword ptr [rbp - 48]
	vsubsd xmm1, xmm1, xmm5
	vaddsd xmm5, xmm5, xmm5
	vmulsd xmm2, xmm6, xmm2
	vmulsd xmm6, xmm6, xmm0
	vmovsd xmm0, qword ptr [rip + long_243e10]
	call draw_quad
	vmovsd xmm1, qword ptr [rbp - 48]
	vaddsd xmm1, xmm1, qword ptr [rip + long_243370]
	jmp .L20ec8f
.L20ed4c:
	vmovsd xmm0, qword ptr [rbp - 88]
	vmulsd xmm3, xmm0, qword ptr [rip + long_2436a0]
	push 6
	pop rdx
	vmovsd xmm2, qword ptr [rbp - 56]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r14
	mov rsi, r15
	call draw_header_sparkles
	vmovsd xmm0, qword ptr [rip + long_243570]
	call scale_to_screen_pixels
	vmovapd xmm6, xmm0
	vmovsd xmm0, qword ptr [rbp - 88]
	vmovsd xmm4, qword ptr [rbp - 56]
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm3, xmm3, xmm3
	mov rdi, r14
	mov rsi, r15
	mov edx, 16119285
	xor ecx, ecx
	vsubsd xmm2, xmm0, xmm6
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovaps xmm5, xmm4
	call draw_quad
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	call scale_to_screen_pixels
	vmovsd xmm4, qword ptr [rbp - 56]
	vmovaps xmm6, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm2, qword ptr [rbp - 64]
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm3, xmm3, xmm3
	mov rdi, r14
	mov rsi, rbx
	mov edx, 16777215
	xor ecx, ecx
	vmovaps xmm5, xmm4
	call draw_quad
	vmovsd xmm1, qword ptr [rbp - 72]
	vxorpd xmm0, xmm0, xmm0
	vucomisd xmm0, xmm1
	jae .L20eeed
	vmovsd xmm0, qword ptr [rbp - 96]
	vmulsd xmm3, xmm0, qword ptr [rip + long_2430e0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0xd5,0x4f,0x03,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0xbe,0x4f,0x03,0x00
.endif
	vmulsd xmm2, xmm3, qword ptr [rip + long_242710]
	vmovsd qword ptr [rbp - 56], xmm3
	vmovsd qword ptr [rbp - 48], xmm2
	vmovsd qword ptr [rbp - 72], xmm1
	vmovsd xmm1, qword ptr [rbp - 64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x70,0x45,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x59,0x45,0x03,0x00
.endif
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	vmovsd qword ptr [rbp - 64], xmm1
	call scale_to_screen_pixels
	vaddsd xmm2, xmm0, qword ptr [rbp - 64]
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, r14
	mov rsi, rbx
	mov edx, 9945211
	xor ecx, ecx
	vmovsd qword ptr [rbp - 80], xmm2
	vmovsd xmm6, qword ptr [rbp - 56]
	vmovsd xmm4, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 72]
	vmulsd xmm3, xmm6, qword ptr [rip + long_2433b8]
	vmovaps xmm5, xmm4
	call draw_quad
	vmovsd xmm1, qword ptr [rbp - 56]
	vmovsd xmm6, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, rbx
	mov edx, 5542573
	xor ecx, ecx
	vaddsd xmm0, xmm1, qword ptr [rbp - 80]
	vmulsd xmm4, xmm1, qword ptr [rip + long_2430e0]
	vmulsd xmm3, xmm6, qword ptr [rip + long_2433b8]
	vmovsd xmm1, qword ptr [rbp - 72]
	vsubsd xmm2, xmm0, xmm6
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovapd xmm5, xmm4
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp draw_quad
.L20eeed:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_header_scene_logo, . - draw_header_scene_logo
.endif

// Draws a piece of a gradient with offsets matching the whole.
.ifndef FROM_C_draw_header_gradient_piece
	.section .text.draw_header_gradient_piece,"ax",@progbits
	.globl draw_header_gradient_piece
	.type draw_header_gradient_piece,@function
draw_header_gradient_piece:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	vmovsd qword ptr [rbp - 56], xmm5
	vmovsd qword ptr [rbp - 48], xmm4
	vmovsd qword ptr [rbp - 72], xmm3
	vmovsd qword ptr [rbp - 64], xmm2
	vmovsd qword ptr [rbp - 40], xmm1
	vmovsd qword ptr [rbp - 32], xmm0
	mov rbx, rsi
	mov r15, rdi
	call get_theme_settings_block
	mov r14d, dword ptr [rax + 40]
	xor edi, edi
	call get_theme_opacity
	vmovaps xmm4, xmm0
	and r14d, 1
	je .L20ef61
	vmovsd xmm7, qword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rbp - 40]
	vmovsd xmm0, qword ptr [rbp - 32]
	vmovsd xmm8, qword ptr [rbp - 48]
	vdivsd xmm5, xmm1, xmm7
	jmp .L20ef7a
.L20ef61:
	vmovsd xmm8, qword ptr [rbp - 48]
	vmovsd xmm0, qword ptr [rbp - 32]
	vmovsd xmm1, qword ptr [rbp - 40]
	vmovsd xmm7, qword ptr [rbp - 56]
	vdivsd xmm5, xmm0, xmm8
.L20ef7a:
	vmovsd xmm3, qword ptr [rbp - 72]
	vmovsd xmm2, qword ptr [rbp - 64]
	je .L20ef90
	vaddsd xmm6, xmm1, xmm3
	vdivsd xmm6, xmm6, xmm7
	jmp .L20ef99
.L20ef90:
	vaddsd xmm6, xmm0, xmm2
	vdivsd xmm6, xmm6, xmm8
.L20ef99:
	mov rdi, r15
	mov rsi, rbx
	mov edx, r14d
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp draw_gradient_fallback
	.size draw_header_gradient_piece, . - draw_header_gradient_piece
.endif

// Draws the header art, frame and theme decorations of the menu.
.ifndef FROM_C_draw_header_and_frame
	.section .text.draw_header_and_frame,"ax",@progbits
	.globl draw_header_and_frame
	.type draw_header_and_frame,@function
draw_header_and_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 960
	mov qword ptr [rsp + 144], rcx
	mov qword ptr [rsp + 72], rdx
	mov r12d, esi
	mov r14, rdi
	movabs r15, 627065235424
	call get_active_theme_id
	mov dword ptr [rsp + 172], eax
	mov ebx, eax
	mov edi, dword ptr [rip + menu_page_number]
	call get_visible_row_height_count
	and ebx, -2
	mov r13d, eax
	mov dword ptr [rsp + 176], r12d
	cmp ebx, 16
	mov dword ptr [rsp + 120], ebx
	sete al
	test r12d, r12d
	setne cl
	and cl, al
	mov byte ptr [rsp + 183], cl
	cmp cl, 1
	jne .L210d14
	mov eax, dword ptr [rip + menu_header_int_31c8c0]
	cmp eax, dword ptr [rip + menu_layout_generation]
	jne .L210d39
	vmovsd xmm0, qword ptr [rip + menu_header_long_31c8a0]
	xor ebx, ebx
	vucomisd xmm0, qword ptr [rip + menu_layout_revision_value]
	jne .L210d3b
	jp .L210d3b
	cmp dword ptr [rip + menu_header_int_31c8b8], r13d
	jne .L210d3b
	xor eax, eax
	cmp dword ptr [r15 - 7996], 0
	setne al
	cmp dword ptr [rip + menu_header_int_31c8bc], eax
	sete bl
	jmp .L210d3b
.L210d14:
	mov eax, dword ptr [rip + menu_header_int_31c8c8]
	mov ecx, dword ptr [rip + int_30d580]
	mov dword ptr [rip + menu_header_int_31c8c8], ecx
	cmp ebx, 16
	jne .L210d31
	mov bl, 1
	cmp eax, ecx
	je .L210d3b
.L210d31:
	and qword ptr [rip + menu_header_long_31c8a0], 0
.L210d39:
	xor ebx, ebx
.L210d3b:
	cmp dword ptr [rip + menu_header_int_31c8c4], 0
	je .L210d52
	call get_selected_theme_id
	mov edi, eax
	call is_theme_33_or_34
	jmp .L210d54
.L210d52:
	xor eax, eax
.L210d54:
	or bl, al
	call get_selected_theme_id
	mov edi, eax
	call is_theme_33_or_34
	mov dword ptr [rip + menu_header_int_31c8c4], eax
	test bl, 1
	je .L210d72
	xor r12d, r12d
	jmp .L210d7f
.L210d72:
	mov rdi, r14
	xor esi, esi
	call get_effect_shape_layer
	mov r12, rax
.L210d7f:
	cmp dword ptr [rsp + 176], 0
	mov ebx, dword ptr [rsp + 172]
	setne al
	test r12, r12
	setne cl
	and cl, al
	cmp ebx, 48
	sete al
	mov byte ptr [rsp + 256], cl
	and al, cl
	mov byte ptr [rsp + 88], al
	cmp al, 1
	jne .L210dc2
	push 1
	pop rsi
	mov rdi, r14
	call get_effect_shape_layer
	mov qword ptr [rsp + 40], rax
	jmp .L210dcb
.L210dc2:
	mov qword ptr [rsp + 40], 0
.L210dcb:
	cmp qword ptr [r15 - 8160], 0
	mov qword ptr [rsp + 80], r14
	mov qword ptr [rsp + 184], r13
	mov qword ptr [rsp + 32], r12
	je .L210e9c
	mov rcx, qword ptr [r15 - 8160]
	lea rax, [rcx + 32448]
	add rcx, 31744
	mov qword ptr [rsp + 240], rcx
	je .L210eb8
	push 2
	pop rbx
	mov r13, rax
	lea r15, [rip + data_25812e]
	push 2
	pop r12
	mov r14d, dword ptr [rsp + 176]
	mov qword ptr [rsp + 248], rax
.L210e2f:
	sub rbx, 1
	jb .L210e6e
	cmp dword ptr [r13 + 24], 0
	je .L210e68
	test r14d, r14d
	je .L210e52
	call get_selected_theme_id
	mov edi, eax
	call does_page_kind_need_layer
	mov r8d, eax
	jmp .L210e55
.L210e52:
	xor r8d, r8d
.L210e55:
	mov rdi, qword ptr [rsp + 80]
	mov rsi, r13
	mov rdx, r15
	mov ecx, r12d
	call set_flash_property
.L210e68:
	add r13, 48
	jmp .L210e2f
.L210e6e:
	mov r14, qword ptr [rsp + 80]
	mov r13, qword ptr [rsp + 184]
	mov ebx, dword ptr [rsp + 172]
	mov rax, qword ptr [rsp + 248]
	mov r12, qword ptr [rsp + 32]
	mov dword ptr [rsp + 220], 0
	jmp .L210ecd
.L210e9c:
	mov al, 1
	mov qword ptr [rsp + 240], 0
	mov dword ptr [rsp + 220], eax
	mov eax, 704
	jmp .L210ecd
.L210eb8:
	mov cl, 1
	mov qword ptr [rsp + 240], 0
	mov dword ptr [rsp + 220], ecx
.L210ecd:
	mov r15b, byte ptr [rsp + 256]
	mov qword ptr [rsp + 248], rax
	test r15b, r15b
	je .L210f06
	mov edi, ebx
	call is_grid_page_kind
	test eax, eax
	je .L210f06
	call is_new_menu_style_active
	test eax, eax
	jne .L210f06
	mov rdi, r14
	mov rsi, r12
	mov edx, ebx
	mov ecx, r13d
	call draw_theme_header_art
.L210f06:
	mov esi, dword ptr [rsp + 176]
	mov rdi, r14
	call draw_status_badges
	cmp ebx, 56
	sete al
	and al, r15b
	cmp al, 1
	jne .L211005
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rsp]
	vmovsd qword ptr [rsp + 48], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm0, qword ptr [rip + long_243230]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rsp + 24], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 96], xmm0
	push 1
	pop rbx
	vmovsd xmm0, qword ptr [rip + long_243370]
	push 8
	pop r15
	vmovsd qword ptr [rsp], xmm0
.L210f9b:
	cmp ebx, r13d
	jge .L211005
	mov edi, r15d
	call get_shifted_accent_color
	mov edi, r15d
	mov r12d, eax
	call get_theme_opacity
	vmovsd xmm1, qword ptr [rip + data_2cb650]
	vmovsd xmm2, qword ptr [rsp]
	vmovsd xmm4, qword ptr [rsp + 96]
	vmovsd xmm3, qword ptr [rsp + 24]
	mov rsi, qword ptr [rsp + 32]
	mov rdi, r14
	mov edx, r12d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa9,0x0d,0x60,0xa6,0x0b,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa9,0x0d,0xf9,0xa1,0x0b,0x00
.endif
	vsubsd xmm2, xmm1, xmm4
	vmovsd xmm1, qword ptr [rsp + 48]
	call draw_filled_rect
	vmovsd xmm0, qword ptr [rsp]
	inc ebx
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rsp], xmm0
	jmp .L210f9b
.L211005:
	mov r14d, dword ptr [rsp + 176]
	mov r15, qword ptr [rip + menu_effect_objects]
	test r14d, r14d
	setne r13b
	cmp dword ptr [rsp + 172], 50
	sete bl
	test r15, r15
	je .L21141f
	movabs rax, 627065235424
	mov rsi, qword ptr [r15 + 8]
	mov rax, qword ptr [rax - 6104]
	test rsi, rsi
	je .L211098
	cmp qword ptr [rsi], rax
	jne .L211093
	add rsi, 8
	push 16
	pop rcx
	mov r14, qword ptr [rsp + 80]
	xor edx, edx
	mov rdi, r14
	call hide_object_range
	mov esi, 776
	add rsi, qword ptr [r15 + 8]
	push 10
	pop rcx
	mov rdi, r14
	mov r14d, dword ptr [rsp + 176]
	xor edx, edx
	call hide_object_range
	movabs rax, 627065235424
	mov rax, qword ptr [rax - 6104]
.L211093:
	and qword ptr [r15 + 8], 0
.L211098:
	mov rsi, qword ptr [r15 + 4312]
	test rsi, rsi
	je .L21115c
	cmp qword ptr [rsi], rax
	jne .L211143
	add rsi, 16
	push 23
	pop rcx
	mov r14, qword ptr [rsp + 80]
	xor edx, edx
	mov rdi, r14
	call hide_object_range
	mov esi, 1120
	add rsi, qword ptr [r15 + 4312]
	push 19
	pop rcx
	mov rdi, r14
	xor edx, edx
	call hide_object_range
	mov esi, 4000
	add rsi, qword ptr [r15 + 4312]
	push 1
	pop r12
	mov rdi, r14
	xor edx, edx
	mov ecx, r12d
	call hide_object_range
	mov esi, 3856
	add rsi, qword ptr [r15 + 4312]
	mov rdi, r14
	mov r14d, dword ptr [rsp + 176]
	xor edx, edx
	mov ecx, r12d
	call hide_object_range
	cmp dword ptr [r15 + 4632], 0
	je .L211143
	mov esi, 4320
	add rsi, qword ptr [r15 + 4312]
	push 1
	pop rcx
	mov rdi, qword ptr [rsp + 80]
	xor edx, edx
	call hide_object_range
.L211143:
	and qword ptr [r15 + 4312], 0
	movabs rax, 627065235424
	mov rax, qword ptr [rax - 6104]
.L21115c:
	and r13b, bl
	cmp qword ptr [r15], rax
	je .L2111b0
	movabs rax, 3622666802092853068
	cmp qword ptr [r15 + 4640], rax
	jne .L21118d
	cmp qword ptr [r15 + 4752], 0
	je .L21118d
	mov rdi, qword ptr [r15 + 4752]
	call call_object_method_24
.L21118d:
	mov edx, 4792
	mov rdi, r15
	xor esi, esi
	call memset
	movabs rax, 627065235424
	mov rax, qword ptr [rax - 6104]
	mov qword ptr [r15], rax
.L2111b0:
	push -1
	pop r12
	mov rbx, qword ptr [rsp + 32]
	test rbx, rbx
	setne al
	and r13b, al
	cmp r13b, 1
	jne .L21123b
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	mov rdi, qword ptr [rsp + 184]
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rsp + 24], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rsp + 48], xmm0
	call get_row_top_position
	vmovsd xmm2, qword ptr [rip + menu_stage_scale]
	vmovsd xmm1, qword ptr [rsp + 24]
	xor edx, edx
	mov rdi, qword ptr [rsp + 80]
	mov rsi, rbx
	vaddsd xmm0, xmm0, xmm2
	vsubsd xmm3, xmm0, xmm1
	vxorpd xmm0, xmm0, xmm0
	vucomisd xmm2, xmm0
	vmovsd xmm0, qword ptr [rsp]
	vmovsd xmm2, qword ptr [rsp + 48]
	seta dl
	call draw_panel_frame
	jmp .L211240
.L21123b:
	test r14d, r14d
	je .L211299
.L211240:
	call is_new_menu_style_active
	test eax, eax
	je .L211299
	call get_current_tab_index
	cmp byte ptr [rip + is_header_frame_drawn], 1
	mov r12d, eax
	mov al, 1
	jne .L21129b
	cmp dword ptr [r15 + 4248], 0
	je .L21129b
	cmp r12d, dword ptr [rip + menu_header_int_31c8cc]
	jne .L21129b
	call get_selected_theme_id
	cmp eax, 55
	jne .L21141f
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	jne .L21141f
	mov rdi, qword ptr [rsp + 80]
	call draw_tab_strip
	jmp .L21141f
.L211299:
	xor eax, eax
.L21129b:
	mov byte ptr [rip + is_header_frame_drawn], 1
	mov dword ptr [rip + menu_header_int_31c8cc], r12d
	vxorpd xmm0, xmm0, xmm0
	mov r12d, dword ptr [r15 + 4248]
	mov r14d, dword ptr [r15 + 4252]
	mov r13d, dword ptr [r15 + 4256]
	and dword ptr [r15 + 4256], 0
	and qword ptr [r15 + 4248], 0
	vmovupd ymmword ptr [rsp + 448], ymm0
	vmovupd ymmword ptr [rsp + 432], ymm0
	vmovupd ymmword ptr [rsp + 400], ymm0
	test al, al
	je .L211328
	mov rdi, qword ptr [rsp + 80]
	lea rdx, [rsp + 400]
	mov rsi, r15
	vzeroupper
	call draw_menu_chrome
	call get_selected_theme_id
	cmp eax, 55
	jne .L211341
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	jne .L211341
	mov rdi, qword ptr [rsp + 80]
	call draw_tab_strip
	jmp .L211341
.L211328:
	lea rsi, [r15 + 4320]
	push 1
	pop rcx
	mov rdi, qword ptr [rsp + 80]
	xor edx, edx
	vzeroupper
	call hide_object_range
.L211341:
	mov edx, dword ptr [r15 + 4248]
	test edx, edx
	jne .L211354
	and dword ptr [r15 + 4264], 0
.L211354:
	cmp dword ptr [r15 + 3880], 0
	je .L211389
	xor r8d, r8d
	test edx, edx
	lea rdx, [rip + data_25812e]
	lea rsi, [r15 + 3856]
	setg r8b
	push 2
	pop rcx
	mov rdi, qword ptr [rsp + 80]
	call set_flash_property
	mov edx, dword ptr [r15 + 4248]
.L211389:
	cmp dword ptr [r15 + 4024], 0
	je .L2113c3
	xor r8d, r8d
	test edx, edx
	lea rdx, [rip + data_25812e]
	lea rsi, [r15 + 4000]
	setg r8b
	push 2
	pop rcx
	mov rbx, qword ptr [rsp + 80]
	mov rdi, rbx
	call set_flash_property
	mov edx, dword ptr [r15 + 4248]
	jmp .L2113c8
.L2113c3:
	mov rbx, qword ptr [rsp + 80]
.L2113c8:
	lea rsi, [r15 + 16]
	mov rdi, rbx
	mov ecx, r12d
	call hide_object_range
	mov edx, dword ptr [r15 + 4256]
	lea rsi, [r15 + 928]
	mov rdi, rbx
	mov ecx, r13d
	call hide_object_range
	mov edx, dword ptr [r15 + 4252]
	add r15, 1120
	mov rdi, rbx
	mov ecx, r14d
	mov rsi, r15
	call hide_object_range
	push 103
	pop rsi
	lea rdx, [rsp + 400]
	mov rdi, rbx
	call hide_unused_button_glyphs
.L21141f:
	cmp byte ptr [rsp + 88], 0
	mov r14, qword ptr [rsp + 32]
	je .L211974
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	mov r15, qword ptr [rsp + 40]
	mov rax, qword ptr [rsp + 72]
	mov rcx, qword ptr [rsp + 144]
	test r15, r15
	mov qword ptr [rsp + 400], rax
	mov qword ptr [rsp + 408], rcx
	cmove r15, r14
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_2446f8]
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 24], xmm0
	vmovsd xmm1, qword ptr [rip + screen_stage_width]
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	mov r14, qword ptr [rsp + 184]
	mov edi, r14d
	vmovsd qword ptr [rsp + 88], xmm0
	vaddsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rsp], xmm1
	vmovsd qword ptr [rsp + 96], xmm0
	call get_row_top_position
	vsubsd xmm0, xmm0, qword ptr [rip + menu_row_top_offset]
	vmovsd qword ptr [rsp + 224], xmm0
	vmovsd xmm0, qword ptr [rip + long_243230]
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 192], xmm0
	call is_default_accent_color
	vmovsd xmm0, qword ptr [rip + menu_top_position]
	vmovsd xmm3, qword ptr [rsp + 48]
	vmovsd xmm2, qword ptr [rsp + 88]
	mov rbx, qword ptr [rsp + 80]
	mov rsi, r15
	mov dword ptr [rsp + 112], eax
	mov rdi, rbx
	vsubsd xmm1, xmm0, xmm3
	vmovsd xmm0, qword ptr [rsp]
	call draw_accent_bar
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd xmm1, qword ptr [rip + menu_top_position]
	vmovsd qword ptr [rsp + 88], xmm0
	vmovsd qword ptr [rsp + 144], xmm1
	call get_active_theme_id
	cmp eax, 48
	jne .L211543
	vmovsd xmm6, qword ptr [rip + data_2cb650]
	jmp .L211578
.L211543:
	call get_active_theme_id
	vmovsd xmm6, qword ptr [rip + menu_header_height]
	cmp eax, 51
	jne .L211578
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	vmovsd qword ptr [rsp + 288], xmm6
	call scale_to_screen_pixels
	vmovsd xmm6, qword ptr [rsp + 288]
	vsubsd xmm6, xmm6, xmm0
.L211578:
	vmovsd xmm2, qword ptr [rsp + 24]
	vmovsd xmm1, qword ptr [rsp]
	vmovsd xmm4, qword ptr [rsp + 96]
	vmovsd xmm5, qword ptr [rsp + 144]
	vmovsd xmm3, qword ptr [rsp + 48]
	vmovsd xmm0, qword ptr [rsp + 88]
	mov rax, qword ptr [rsp + 72]
	mov rdi, rbx
	mov rsi, r15
	shr rax, 32
	mov qword ptr [rsp + 208], rax
	vaddsd xmm1, xmm2, xmm1
	vaddsd xmm5, xmm5, xmm6
	vmovsd qword ptr [rsp + 336], xmm1
	vsubsd xmm1, xmm4, xmm2
	vmovsd xmm2, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rsp + 200], xmm1
	vsubsd xmm1, xmm5, xmm3
	call draw_accent_bar
	vmovsd xmm0, qword ptr [rip + menu_stage_scale]
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jbe .L211631
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	mov edi, r14d
	vmovsd qword ptr [rsp], xmm0
	call get_row_top_position
	vmovapd xmm1, xmm0
	vmovsd xmm2, qword ptr [rip + screen_stage_height]
	vmovsd xmm0, qword ptr [rsp]
	vmovsd xmm3, qword ptr [rsp + 48]
	mov rdi, rbx
	mov rsi, r15
	call draw_accent_bar
	vxorpd xmm1, xmm1, xmm1
.L211631:
	vmovsd xmm0, qword ptr [rip + list_scroll_animation_offset]
	xor r12d, r12d
	mov qword ptr [rsp + 40], r15
	vucomisd xmm0, xmm1
	seta r12b
	xor eax, eax
	neg r12d
	vucomisd xmm1, xmm0
	vmovsd xmm0, qword ptr [rsp + 200]
	vsubsd xmm0, xmm0, qword ptr [rsp + 336]
	seta al
	add eax, r14d
	mov r14d, eax
	vmovsd qword ptr [rsp + 352], xmm0
	vmovsd xmm0, qword ptr [rsp + 48]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	vmovapd xmmword ptr [rsp + 96], xmm0
.L211692:
	cmp r12d, r14d
	jge .L21196f
	mov rax, qword ptr [rsp + 72]
	mov r13d, r12d
	lea r15d, [r13 + 1]
	mov r12d, r15d
	bt eax, r15d
	jb .L211692
	lea ebx, [r13 + 2]
	mov ecx, r15d
.L2116b7:
	lea esi, [rbx - 1]
	cmp esi, r14d
	jge .L2116e6
	mov rax, qword ptr [rsp + 72]
	bt eax, ebx
	jb .L2116eb
	lea rdi, [rsp + 400]
	mov r12d, ecx
	call is_every_fifth_row
	inc ebx
	lea ecx, [r12 + 1]
	test eax, eax
	je .L2116b7
	jmp .L2116ee
.L2116e6:
	mov r12d, r14d
	jmp .L2116ee
.L2116eb:
	mov r12d, esi
.L2116ee:
	vmovsd xmm0, qword ptr [rip + menu_first_row_position]
	mov edi, r13d
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	vmovsd qword ptr [rsp + 24], xmm0
	call get_style_offset
	vmovsd xmm1, qword ptr [rip + list_scroll_animation_offset]
	lea rdi, [rsp + 400]
	mov esi, r13d
	vmovsd qword ptr [rsp + 144], xmm0
	vmovsd qword ptr [rsp + 88], xmm1
	call is_every_fifth_row
	vxorpd xmm0, xmm0, xmm0
	test eax, eax
	je .L211749
	vmovsd xmm0, qword ptr [rsp + 192]
.L211749:
	mov edi, r12d
	vmovsd qword ptr [rsp + 288], xmm0
	call get_style_offset
	lea rdi, [rsp + 400]
	mov esi, r12d
	vmovsd qword ptr [rsp + 136], xmm0
	call is_every_fifth_row
	vxorpd xmm5, xmm5, xmm5
	test eax, eax
	je .L211784
	vmovsd xmm5, qword ptr [rsp + 192]
.L211784:
	vmovsd xmm3, qword ptr [rsp]
	vmovsd xmm2, qword ptr [rsp + 24]
	vcvtsi2sd xmm0, xmm15, r13d
	vmovsd xmm4, qword ptr [rsp + 88]
	vfmadd213sd xmm0, xmm2, xmm3
	vsubsd xmm0, xmm0, qword ptr [rsp + 144]
	vaddsd xmm0, xmm0, xmm4
	vaddsd xmm0, xmm0, qword ptr [rsp + 288]
	vcvtsi2sd xmm1, xmm15, r12d
	vmaxsd xmm0, xmm3, xmm0
	vmovsd qword ptr [rsp + 24], xmm0
	vfmadd213sd xmm1, xmm2, xmm3
	vsubsd xmm1, xmm1, qword ptr [rsp + 136]
	vmovsd xmm2, qword ptr [rsp + 224]
	vaddsd xmm1, xmm4, xmm1
	vsubsd xmm1, xmm1, xmm5
	vminsd xmm1, xmm2, xmm1
	vucomisd xmm0, xmm1
	vmovsd qword ptr [rsp + 88], xmm1
	jae .L211692
	cmp dword ptr [rsp + 112], 0
	mov rbx, qword ptr [rsp + 80]
	je .L211867
	vmovsd xmm0, qword ptr [rip + long_2436e0]
	call scale_to_screen_pixels
	vmovsd xmm2, qword ptr [rsp + 88]
	vmovsd xmm3, qword ptr [rsp + 24]
	vaddsd xmm1, xmm0, xmm0
	mov rsi, qword ptr [rsp + 32]
	mov rdi, rbx
	mov edx, 16777215
	vsubsd xmm4, xmm2, xmm3
	vmulsd xmm2, xmm4, qword ptr [rip + long_2436a0]
	vcmpltsd xmm1, xmm4, xmm1
	vblendvpd xmm5, xmm0, xmm2, xmm1
	vmovapd xmm2, xmm3
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rsp + 336]
	vmovsd xmm3, qword ptr [rsp + 352]
	call draw_filled_round_rect
.L211867:
	mov r13, qword ptr [rsp + 40]
.L21186c:
	cmp r15d, r12d
	jge .L211692
	vmovsd xmm1, qword ptr [rip + data_2cb650]
	vcvtsi2sd xmm0, xmm15, r15d
	mov edi, r15d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0xb2,0x9d,0x0b,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x4b,0x99,0x0b,0x00
.endif
	vmovsd qword ptr [rsp], xmm1
	call get_style_offset
	vmovsd xmm1, qword ptr [rsp]
	vmovsd xmm2, qword ptr [rsp + 48]
	vsubsd xmm0, xmm1, xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + list_scroll_animation_offset]
	vsubsd xmm1, xmm0, qword ptr [rsp + 96]
	vmovsd xmm0, qword ptr [rsp + 24]
	vucomisd xmm0, xmm1
	jae .L211967
	vaddsd xmm0, xmm2, xmm1
	vucomisd xmm0, qword ptr [rsp + 88]
	jae .L211967
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	mov rcx, qword ptr [rsp + 208]
	lea eax, [r15 + 1]
	vaddsd xmm3, xmm0, qword ptr [rip + menu_side_padding]
	movzx eax, al
	bt ecx, eax
	jae .L211945
	vmovsd xmm0, qword ptr [rip + long_242e60]
	vmovsd qword ptr [rsp], xmm1
	vmovsd qword ptr [rsp + 144], xmm3
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 288], xmm0
	vmovsd xmm0, qword ptr [rip + long_2438d8]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rsp + 288]
	vmovsd xmm3, qword ptr [rsp + 144]
	vmovsd xmm1, qword ptr [rsp]
	vaddsd xmm3, xmm3, xmm0
.L211945:
	vmovsd xmm0, qword ptr [rsp + 200]
	mov rdi, rbx
	mov rsi, r13
	vsubsd xmm2, xmm0, xmm3
	vmovapd xmm0, xmm3
	vmovsd xmm3, qword ptr [rsp + 48]
	call draw_accent_bar
.L211967:
	inc r15d
	jmp .L21186c
.L21196f:
	mov r14, qword ptr [rsp + 32]
.L211974:
	mov ebx, dword ptr [rsp + 172]
	mov cl, byte ptr [rsp + 256]
	mov r13, qword ptr [rsp + 80]
	mov r15, qword ptr [rsp + 248]
	cmp ebx, 51
	sete al
	and al, cl
	cmp al, 1
	jne .L211a06
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	mov rdi, qword ptr [rsp + 184]
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rsp + 48], xmm0
	call get_row_top_position
	vaddsd xmm0, xmm0, qword ptr [rip + menu_stage_scale]
	vmovsd xmm1, qword ptr [rip + menu_row_height]
	vsubsd xmm0, xmm0, qword ptr [rsp]
	vmovsd qword ptr [rsp + 96], xmm1
	vmovsd qword ptr [rsp + 24], xmm0
	call get_active_theme_id
	cmp eax, 48
	jne .L211a2e
	vmovsd xmm5, qword ptr [rip + data_2cb650]
	jmp .L211a5d
.L211a06:
	cmp ebx, 19
	sete al
	and al, cl
	cmp al, 1
	jne .L211b51
	mov rdi, r13
	mov rsi, r14
	mov rdx, qword ptr [rsp + 184]
	call draw_tab_icon_rail
	jmp .L213cd3
.L211a2e:
	call get_active_theme_id
	vmovsd xmm5, qword ptr [rip + menu_header_height]
	cmp eax, 51
	jne .L211a5d
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	vmovsd qword ptr [rsp + 72], xmm5
	call scale_to_screen_pixels
	vmovsd xmm5, qword ptr [rsp + 72]
	vsubsd xmm5, xmm5, xmm0
.L211a5d:
	vmovsd xmm4, qword ptr [rsp + 96]
	vmovsd xmm0, qword ptr [rsp + 32]
	vmovsd xmm1, qword ptr [rsp]
	vmovsd xmm2, qword ptr [rsp + 48]
	vmovsd xmm3, qword ptr [rsp + 24]
	mov rdi, r13
	mov rsi, r14
	vaddsd xmm5, xmm4, xmm5
	call draw_bracket_frame
	call is_start_panel_shown
	test eax, eax
	je .L213cd3
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rsp], xmm0
	mov edi, dword ptr [rip + menu_page_number]
	call get_visible_row_height_count
	mov edi, eax
	call get_row_top_position
	vaddsd xmm0, xmm0, qword ptr [rip + menu_stage_scale]
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd xmm0, qword ptr [rip + long_243578]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rsp + 32]
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rsp + 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_243b40]
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 24], xmm0
	call is_start_panel_shown
	vxorpd xmm0, xmm0, xmm0
	test eax, eax
	je .L211b2a
	movabs rax, 627065235424
	cmp dword ptr [rax - 8016], 0
	je .L211b2a
	vmovsd xmm0, qword ptr [rip + long_244518]
	call scale_to_screen_pixels
.L211b2a:
	vaddsd xmm3, xmm0, qword ptr [rsp + 24]
	vmovsd xmm0, qword ptr [rsp]
	vmovsd xmm1, qword ptr [rsp + 32]
	vmovsd xmm2, qword ptr [rsp + 48]
	mov rdi, r13
	mov rsi, r14
	call draw_key_box
	jmp .L213cd3
.L211b51:
	cmp ebx, 13
	sete al
	and al, cl
	cmp al, 1
	jne .L211b75
	mov rdi, r13
	mov rsi, r14
	mov rdx, qword ptr [rsp + 184]
	call draw_side_rail_decoration
	jmp .L213cd3
.L211b75:
	cmp dword ptr [rsp + 120], 16
	setne al
	xor cl, 1
	or cl, al
	jne .L213cd3
	call get_active_theme_id
	cmp eax, 16
	jne .L211c72
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd xmm1, qword ptr [rip + screen_stage_height]
	mov rdi, r13
	mov rsi, r14
	call draw_pixel_icon_row
	call is_new_menu_style_active
	test eax, eax
	je .L211c5b
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rsp], xmm0
	call get_selected_theme_id
	vmovsd xmm0, qword ptr [rip + long_243228]
	vmovsd xmm1, qword ptr [rip + long_2440e8]
	cmp eax, 55
	je .L211be9
	vmovapd xmm0, xmm1
.L211be9:
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rsp], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rsp], xmm0
	call get_selected_theme_id
	vmovsd xmm0, qword ptr [rip + long_243228]
	cmp eax, 55
	je .L211c42
	vmovsd xmm0, qword ptr [rip + long_2440e8]
.L211c42:
	call scale_to_screen_pixels
	vmovapd xmm1, xmm0
	vmovsd xmm0, qword ptr [rsp]
	mov rdi, r13
	mov rsi, r14
	call draw_pixel_icon_row
.L211c5b:
	mov rbx, qword ptr [rsp + 184]
	mov rdi, r13
	mov esi, ebx
	call draw_footer_button_icons
	jmp .L213c6e
.L211c72:
	call is_new_menu_style_active
	vmovsd xmm2, qword ptr [rip + screen_stage_width]
	mov dword ptr [rsp + 216], eax
	vmovapd xmm0, xmm2
	test eax, eax
	je .L211ced
	vmovsd qword ptr [rsp], xmm2
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_242090]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rsp + 48], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp + 48]
	vmovsd xmm2, qword ptr [rsp]
	vsubsd xmm0, xmm1, xmm0
.L211ced:
	vmovapd xmm1, xmm0
	vmovsd qword ptr [rsp + 112], xmm0
	vaddsd xmm0, xmm2, qword ptr [rip + screen_stage_height]
	mov rdi, qword ptr [rsp + 184]
	vsubsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rsp + 24], xmm0
	vaddsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rsp + 120], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rsp + 136], xmm0
	call get_row_top_position
	vaddsd xmm0, xmm0, qword ptr [rip + menu_stage_scale]
	vmovsd qword ptr [rsp + 128], xmm0
	vmovsd xmm0, qword ptr [rip + long_2427d0]
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 232], xmm0
	call get_width_scale
	vmovsd qword ptr [rsp + 280], xmm0
	vmovsd xmm0, qword ptr [rip + menu_content_width]
	vaddsd xmm0, xmm0, xmm0
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm0, qword ptr [rip + long_2438f8]
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 192], xmm0
	vmovsd xmm0, qword ptr [rip + long_243230]
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_2438d8]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rip + long_243370]
	mov rdi, r13
	mov rsi, r14
	mov edx, 1444105
	call set_line_style
	vmovsd xmm0, qword ptr [rsp + 112]
	lea r15, [rsp + 400]
	vsubsd xmm0, xmm0, qword ptr [rsp + 192]
	mov rdi, r15
	vmovsd qword ptr [rsp + 352], xmm0
	call set_flash_number
	vmovsd xmm0, qword ptr [rsp + 136]
	lea rdi, [rsp + 448]
	vsubsd xmm0, xmm0, qword ptr [rsp + 192]
	vmovsd qword ptr [rsp + 40], xmm0
	call set_flash_number
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	vmovsd xmm1, qword ptr [rsp + 24]
	lea rdi, [rsp + 496]
	vfmadd132sd xmm0, xmm1, qword ptr [rsp + 192]
	call set_flash_number
	vmovsd xmm0, qword ptr [rsp + 128]
	lea rdi, [rsp + 544]
	vsubsd xmm1, xmm0, qword ptr [rsp + 136]
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	vfmadd132sd xmm0, xmm1, qword ptr [rsp + 192]
	vmovsd qword ptr [rsp + 96], xmm1
	call set_flash_number
	vmovsd xmm1, qword ptr [rip + long_242ad0]
	vmovsd xmm0, qword ptr [rsp]
	lea rdi, [rsp + 592]
	vfmadd132sd xmm1, xmm0, qword ptr [rsp + 192]
	vmovapd xmm0, xmm1
	vmovsd qword ptr [rsp + 72], xmm1
	call set_flash_number
	vmovsd xmm0, qword ptr [rsp + 72]
	lea rdi, [rsp + 640]
	call set_flash_number
	lea rbx, [rip + aDrawroundrect]
	push 6
	pop r12
	mov rdi, r13
	mov rsi, r14
	mov rdx, rbx
	mov rcx, r15
	mov r8d, r12d
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rsp + 48]
	vmovsd xmm1, qword ptr [rip + long_243370]
	mov rdi, r13
	mov rsi, r14
	mov edx, 16775408
	call set_line_style
	mov rdi, r13
	mov rsi, r14
	mov rdx, rbx
	mov rcx, r15
	mov r8d, r12d
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rip + long_243370]
	mov rdi, r13
	mov rsi, r14
	mov edx, 14857534
	call set_line_style
	vmovsd xmm0, qword ptr [rip + long_243b58]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp + 112]
	mov rdi, r15
	vsubsd xmm0, xmm1, xmm0
	call set_flash_number
	vmovsd xmm0, qword ptr [rip + long_243b58]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp + 136]
	lea rdi, [rsp + 448]
	vsubsd xmm0, xmm1, xmm0
	call set_flash_number
	vmovsd xmm0, qword ptr [rip + long_2439f0]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rsp + 24]
	lea rdi, [rsp + 496]
	call set_flash_number
	vmovsd xmm0, qword ptr [rip + long_2439f0]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rsp + 96]
	lea rdi, [rsp + 544]
	call set_flash_number
	vmovsd xmm0, qword ptr [rip + long_2439f0]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rsp]
	lea rdi, [rsp + 592]
	call set_flash_number
	vmovsd xmm0, qword ptr [rip + long_2439f0]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rsp]
	lea rdi, [rsp + 640]
	call set_flash_number
	mov rdi, r13
	mov rsi, r14
	mov rdx, rbx
	mov rcx, r15
	mov r8d, r12d
	call invoke_flash_method
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r13
	mov rsi, r14
	xor edx, edx
	call set_line_style
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, r13
	mov rsi, r14
	mov edx, 14163504
	call begin_shape_fill
	vmovsd xmm0, qword ptr [rip + long_242ab0]
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 200], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ba0]
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 144], xmm0
	vmovsd xmm0, qword ptr [rsp + 48]
	vmovsd xmm1, qword ptr [rsp + 192]
	xor eax, eax
	lea rbx, [rip + aMoveto]
	lea r14, [rip + aLineto]
	vmulsd xmm5, xmm0, qword ptr [rip + long_243da8]
	vaddsd xmm2, xmm1, qword ptr [rsp + 128]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vaddsd xmm1, xmm1, qword ptr [rsp + 120]
	vmovsd qword ptr [rsp + 256], xmm0
	vmovsd qword ptr [rsp + 224], xmm2
	vmovsd qword ptr [rsp + 336], xmm1
	push 2
	pop r12
	vmovsd qword ptr [rsp + 208], xmm5
.L2120bc:
	cmp eax, 4
	je .L2122d2
	vmovsd xmm0, qword ptr [rsp + 112]
	test al, 1
	je .L2120d8
	vmovsd xmm0, qword ptr [rsp + 136]
.L2120d8:
	vmovsd xmm1, qword ptr [rsp + 120]
	je .L2120e9
	vmovsd xmm1, qword ptr [rsp + 128]
.L2120e9:
	vmovsd xmm2, qword ptr [rsp + 40]
	test eax, eax
	je .L212118
	vmovsd xmm2, qword ptr [rsp + 224]
	cmp eax, 2
	je .L212118
	vmovsd xmm2, qword ptr [rsp + 336]
	cmp eax, 1
	je .L212118
	vmovsd xmm2, qword ptr [rsp + 352]
.L212118:
	vmovsd xmm3, qword ptr [rip + menu_content_width]
	vmovsd xmm4, qword ptr [rsp + 192]
	test al, 1
	mov qword ptr [rsp + 72], rax
	sete al
	vaddsd xmm0, xmm0, xmm3
	vaddsd xmm6, xmm4, xmm0
	vsubsd xmm0, xmm1, xmm3
	vsubsd xmm0, xmm0, xmm4
	vmovsd qword ptr [rsp + 88], xmm0
	vmovsd xmm0, qword ptr [rsp + 256]
	vaddsd xmm3, xmm0, xmm2
	vsubsd xmm1, xmm2, xmm0
	vmovd xmm0, eax
	vpbroadcastb xmm0, xmm0
	vmovapd xmmword ptr [rsp + 96], xmm1
	vmovapd xmmword ptr [rsp], xmm3
	vpslld xmm0, xmm0, 31
	vpmovsxdq ymm0, xmm0
	vmovdqa ymmword ptr [rsp + 288], ymm0
.L212181:
	vaddsd xmm0, xmm6, qword ptr [rsp + 144]
	vmovsd xmm2, qword ptr [rsp + 88]
	vaddsd xmm1, xmm5, xmm0
	vucomisd xmm2, xmm1
	jbe .L2122c6
	test byte ptr [rsp + 72], 1
	vmovapd xmm2, xmm6
	je .L2121b3
	vmovapd xmm2, xmmword ptr [rsp + 96]
	vmovapd xmm3, xmm6
.L2121b3:
	vaddsd xmm4, xmm5, xmm6
	vmovsd qword ptr [rsp + 48], xmm6
	je .L2121d0
	vmovapd xmm7, xmmword ptr [rsp]
	vmovapd xmm6, xmmword ptr [rsp + 96]
	vmovapd xmm5, xmm7
	jmp .L2121e3
.L2121d0:
	vmovapd xmm6, xmmword ptr [rsp + 96]
	vmovapd xmm7, xmmword ptr [rsp]
	vmovapd xmm5, xmm4
	vmovapd xmm4, xmm6
.L2121e3:
	vunpcklpd xmm1, xmm7, xmm1
	vmovapd ymm7, ymmword ptr [rsp + 288]
	vbroadcastsd ymm6, xmm6
	vbroadcastsd ymm0, xmm0
	xor r13d, r13d
	vmovsd qword ptr [rsp + 688], xmm2
	vmovsd qword ptr [rsp + 696], xmm3
	vblendpd ymm1, ymm1, ymm6, 4
	vblendpd ymm0, ymm1, ymm0, 8
	vpermpd ymm1, ymm0, 147
	vblendvpd ymm0, ymm1, ymm0, ymm7
	vpermpd ymm0, ymm0, 147
	vmovupd ymmword ptr [rsp + 704], ymm0
	vmovsd qword ptr [rsp + 736], xmm5
	vmovsd qword ptr [rsp + 744], xmm4
.L212248:
	cmp r13, 64
	je .L21229f
	vmovsd xmm0, qword ptr [rsp + r13 + 688]
	mov rdi, r15
	vzeroupper
	call set_flash_number
	vmovsd xmm0, qword ptr [rsp + r13 + 696]
	lea rdi, [rsp + 448]
	call set_flash_number
	mov rdi, qword ptr [rsp + 80]
	mov rsi, qword ptr [rsp + 32]
	test r13, r13
	mov rdx, r14
	mov rcx, r15
	mov r8d, r12d
	cmove rdx, rbx
	call invoke_flash_method
	add r13, 16
	jmp .L212248
.L21229f:
	vmovsd xmm6, qword ptr [rsp + 48]
	vmovsd xmm5, qword ptr [rsp + 208]
	vmovapd xmm3, xmmword ptr [rsp]
	mov r13, qword ptr [rsp + 80]
	vaddsd xmm6, xmm6, qword ptr [rsp + 200]
	jmp .L212181
.L2122c6:
	mov rax, qword ptr [rsp + 72]
	inc eax
	jmp .L2120bc
.L2122d2:
	mov r12, qword ptr [rsp + 32]
	lea rdx, [rip + aEndfill]
	mov rdi, r13
	xor ecx, ecx
	xor r8d, r8d
	xor ebx, ebx
	mov rsi, r12
	vzeroupper
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rsp + 24]
	mov r13b, 16
	vdivsd xmm0, xmm0, qword ptr [rip + long_242ba0]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2427d0]
	vmovsd qword ptr [rsp + 72], xmm0
	vxorpd xmm0, xmm0, xmm0
.L212316:
	movzx eax, bl
	mov cl, 3
	div cl
	cmp ebx, 9
	je .L2123fb
	vmovsd qword ptr [rsp], xmm0
	movzx eax, al
	mov r14d, r13d
	mov r15d, 15660287
	vmovsd xmm0, qword ptr [rsp]
	imul ecx, eax, 21
	imul eax, eax, -3
	vaddsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	sub r14b, cl
	movzx r12d, al
	test bl, 1
	mov eax, 16777215
	vmulsd xmm0, xmm0, qword ptr [rsp + 24]
	cmove r15d, eax
	vdivsd xmm0, xmm0, qword ptr [rip + long_242ba0]
	vaddsd xmm0, xmm0, qword ptr [rsp + 112]
	vmovsd qword ptr [rsp + 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vaddsd xmm1, xmm0, qword ptr [rsp + 224]
	add r12d, ebx
	movsx eax, r12b
	mov r12, qword ptr [rsp + 32]
	vcvtsi2sd xmm2, xmm15, eax
	movsx eax, r14b
	vfmadd213sd xmm2, xmm0, xmm1
	vcvtsi2sd xmm0, xmm15, eax
	vmovsd qword ptr [rsp + 96], xmm2
	call scale_to_screen_pixels
	vmovapd xmm4, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rsp + 48]
	vmovsd xmm2, qword ptr [rsp + 96]
	vmovsd xmm3, qword ptr [rsp + 72]
	mov rdi, qword ptr [rsp + 80]
	mov rsi, r12
	mov edx, r15d
	call draw_filled_ellipse
	vmovsd xmm0, qword ptr [rsp]
	inc ebx
	add r13b, 7
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	jmp .L212316
.L2123fb:
	vmovsd xmm0, qword ptr [rip + menu_content_width]
	vmovsd xmm1, qword ptr [rip + long_2430e0]
	vfmadd213sd xmm1, xmm0, qword ptr [rsp + 112]
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	vmovsd qword ptr [rsp + 48], xmm1
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp + 136]
	vsubsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rsp]
	vmovsd qword ptr [rsp + 96], xmm0
	vmovsd xmm0, qword ptr [rsp + 24]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0xe7,0x05,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0xd0,0x05,0x03,0x00
.endif
	vmovsd xmm0, qword ptr [rip + long_242ba0]
	vmovsd qword ptr [rsp], xmm1
	call scale_to_screen_pixels
	vmovapd xmm4, xmm0
	vmovsd xmm0, qword ptr [rip + long_243e50]
	vmovsd xmm1, qword ptr [rsp + 48]
	vmovsd xmm2, qword ptr [rsp + 96]
	vmovsd xmm3, qword ptr [rsp]
	mov r13, qword ptr [rsp + 80]
	mov rsi, r12
	mov edx, 16777215
	mov rdi, r13
	call draw_filled_rect
	vxorps xmm1, xmm1, xmm1
	xor r12d, r12d
	mov r14b, 3
	xor r15d, r15d
.L2124a2:
	movzx eax, r15b
	div r14b
	movzx ebx, ah
	cmp r12d, 56
	je .L2125c4
	vmovsd xmm3, qword ptr [rip + menu_content_width]
	vmovsd xmm2, qword ptr [rip + long_243380]
	vmovsd qword ptr [rsp + 48], xmm1
	vaddsd xmm0, xmm3, qword ptr [rsp + 112]
	vfmadd213sd xmm3, xmm2, qword ptr [rsp + 24]
	vmovsd xmm1, qword ptr [rsp + 48]
	vmovsd xmm2, qword ptr [rip + long_2438d8]
	vaddsd xmm1, xmm1, qword ptr [rip + long_2436a0]
	vmulsd xmm1, xmm1, xmm3
	vmovsd qword ptr [rsp + 72], xmm3
	vdivsd xmm1, xmm1, xmm2
	vaddsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rsp + 96], xmm0
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rsp + 136]
	movsx eax, bl
	vmovsd qword ptr [rsp + 88], xmm0
	vcvtsi2sd xmm0, xmm15, eax
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp]
	mov eax, r12d
	vfmadd213sd xmm1, xmm0, qword ptr [rsp + 88]
	vmovsd xmm0, qword ptr [rsp + 72]
	and eax, 4
	vdivsd xmm0, xmm0, qword ptr [rip + long_2438d8]
	add eax, 12
	vmovsd qword ptr [rsp], xmm1
	vmulsd xmm0, xmm0, qword ptr [rip + long_243598]
	vmovsd qword ptr [rsp + 72], xmm0
	vcvtsi2sd xmm0, xmm15, eax
	call scale_to_screen_pixels
	vmovapd xmm4, xmm0
	vmovsd xmm0, qword ptr [rip + long_243e50]
	vmovsd xmm1, qword ptr [rsp + 96]
	vmovsd xmm2, qword ptr [rsp]
	vmovsd xmm3, qword ptr [rsp + 72]
	mov rsi, qword ptr [rsp + 32]
	mov rdi, r13
	mov edx, 16777215
	call draw_filled_ellipse
	vmovsd xmm1, qword ptr [rsp + 48]
	inc r15b
	add r12d, 4
	vaddsd xmm1, xmm1, qword ptr [rip + long_243370]
	jmp .L2124a2
.L2125c4:
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rip + long_243370]
	mov r15, qword ptr [rsp + 32]
	mov rdi, r13
	mov edx, 1060892
	mov rsi, r15
	call set_line_style
	xor ebx, ebx
	push 1
	pop r12
.L2125f4:
	test ebx, ebx
	je .L21263f
	cmp ebx, 2
	je .L21274f
	mov rdi, qword ptr [rsp + 184]
	call get_row_top_position
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp]
	vsubsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + long_243370]
	vmovsd qword ptr [rsp + 96], xmm0
	vmovsd qword ptr [rsp + 48], xmm1
	jmp .L212676
.L21263f:
	call get_width_scale
	vmovsd qword ptr [rsp + 48], xmm0
	vmovsd xmm0, qword ptr [rip + menu_top_position]
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm0, qword ptr [rip + long_243ee0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp]
	vfnmadd132sd xmm0, xmm1, qword ptr [rsp + 48]
	vmovsd qword ptr [rsp + 96], xmm0
.L212676:
	vxorpd xmm0, xmm0, xmm0
	mov r14d, r12d
	vmovsd qword ptr [rsp + 72], xmm0
.L212683:
	cmp r14d, 49
	je .L212748
	vmovsd xmm2, qword ptr [rsp + 24]
	vmovsd xmm3, qword ptr [rsp + 72]
	vmovsd xmm1, qword ptr [rip + long_243c88]
	vmovsd xmm4, qword ptr [rsp + 112]
	vmulsd xmm0, xmm2, xmm3
	vaddsd xmm3, xmm3, qword ptr [rip + long_243370]
	vdivsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rsp + 72], xmm3
	vaddsd xmm0, xmm4, xmm0
	vcvtsi2sd xmm3, xmm15, r14d
	vmovsd qword ptr [rsp + 88], xmm0
	vmulsd xmm3, xmm2, xmm3
	vdivsd xmm1, xmm3, xmm1
	vmovsd xmm3, qword ptr [rsp + 96]
	vaddsd xmm1, xmm4, xmm1
	vmovsd qword ptr [rsp], xmm1
	vmovapd xmm1, xmm4
	vmovsd xmm4, qword ptr [rsp + 48]
	call compute_wave_offset
	vmovsd qword ptr [rsp + 144], xmm0
	vmovsd xmm0, qword ptr [rsp]
	vmovsd xmm1, qword ptr [rsp + 112]
	vmovsd xmm2, qword ptr [rsp + 24]
	vmovsd xmm3, qword ptr [rsp + 96]
	vmovsd xmm4, qword ptr [rsp + 48]
	call compute_wave_offset
	vmovapd xmm3, xmm0
	vmovsd xmm0, qword ptr [rsp + 88]
	vmovsd xmm1, qword ptr [rsp + 144]
	vmovsd xmm2, qword ptr [rsp]
	mov rdi, r13
	mov rsi, r15
	call draw_line
	inc r14d
	jmp .L212683
.L212748:
	inc ebx
	jmp .L2125f4
.L21274f:
	vxorps xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r13
	mov rsi, r15
	xor edx, edx
	call set_line_style
	vmovsd xmm0, qword ptr [rsp + 280]
	cmp dword ptr [rsp + 216], 0
	vmulsd xmm0, xmm0, qword ptr [rsp + 232]
	vmovsd qword ptr [rsp + 144], xmm0
	je .L2127d3
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_242090]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmulsd xmm3, xmm0, qword ptr [rip + long_2436a0]
	vmovsd xmm1, qword ptr [rip + menu_chrome_height]
	vmovsd xmm4, qword ptr [rip + long_243ad8]
	vxorpd xmm2, xmm2, xmm2
	vcmpltsd xmm2, xmm2, xmm1
	vblendvpd xmm3, xmm3, xmm1, xmm2
	jmp .L21286c
.L2127d3:
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	movabs rbx, 627065235424
	lea rdx, [rip + aTextwidth]
	mov rdi, r13
	lea rcx, [rbx - 5944]
	lea rsi, [rbx - 5896]
	vmovsd qword ptr [rsp], xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vmovapd xmmword ptr [rsp + 48], xmm0
	call get_flash_member
	vmovsd xmm4, qword ptr [rip + menu_header_long_2430a0]
	test eax, eax
	je .L212861
	cmp dword ptr [rbx - 5920], 5
	jne .L212861
	vmovsd xmm1, qword ptr [rbx - 5912]
	vxorpd xmm3, xmm3, xmm3
	vcmpltsd xmm2, xmm1, qword ptr [rip + screen_stage_height]
	vcmpltsd xmm3, xmm3, xmm1
	vandpd xmm2, xmm3, xmm2
	vmovd eax, xmm2
	test al, 1
	jne .L212856
	vmovapd xmm1, xmmword ptr [rsp + 48]
.L212856:
	vmovsd xmm0, qword ptr [rsp]
	vmovapd xmm3, xmm1
	jmp .L21286c
.L212861:
	vmovsd xmm0, qword ptr [rsp]
	vmovapd xmm3, xmmword ptr [rsp + 48]
.L21286c:
	vmovsd xmm2, qword ptr [rip + long_2436a0]
	vsubsd xmm1, xmm0, xmm3
	vmovsd xmm0, qword ptr [rip + menu_row_height]
	lea rcx, [rip + menu_header_data_2c59b0]
	vmulsd xmm1, xmm1, xmm2
	vmovsd xmm2, qword ptr [rip + long_243918]
	vaddsd xmm1, xmm1, qword ptr [rsp + 112]
	vfmadd213sd xmm2, xmm0, qword ptr [rsp + 136]
	vdivsd xmm0, xmm0, qword ptr [rip + long_244138]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0xc4,0x1b,0x03,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0xad,0x1b,0x03,0x00
.endif
	vmovsd qword ptr [rsp], xmm2
	vmovsd qword ptr [rsp + 48], xmm1
	vmulsd xmm3, xmm4, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rsp + 96], xmm3
	push 6
	pop r8
	mov rdi, r13
	mov rsi, r15
	mov edx, 14163504
	vmovaps xmm4, xmm0
	call fill_table_polygon
	lea rcx, [rip + menu_header_data_2c59e0]
	push 4
	pop r8
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rsp + 48]
	vmovsd xmm2, qword ptr [rsp]
	vmovsd xmm3, qword ptr [rsp + 96]
	mov rdi, r13
	mov rsi, r15
	mov edx, 10489888
	vmovaps xmm4, xmm0
	call fill_table_polygon
	vmovsd xmm0, qword ptr [rsp + 96]
	vmovsd xmm2, qword ptr [rip + long_243560]
	vmovsd xmm1, qword ptr [rsp + 48]
	mov rdi, r13
	mov rsi, r15
	mov edx, 16777215
	vfmadd213sd xmm2, xmm0, qword ptr [rsp]
	vmulsd xmm3, xmm0, qword ptr [rip + long_242c98]
	vmulsd xmm4, xmm0, qword ptr [rip + long_2438d8]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_ellipse
	vmovsd xmm0, qword ptr [rsp + 96]
	vmovsd xmm1, qword ptr [rsp + 48]
	vmovsd xmm2, qword ptr [rsp]
	mov rdi, r13
	mov rsi, r15
	mov edx, 16777215
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x50,0x0d,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x39,0x0d,0x03,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x4f,0x01,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x38,0x01,0x03,0x00
.endif
	vmulsd xmm3, xmm0, qword ptr [rip + long_2438f8]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	vmovsd xmm3, qword ptr [rip + long_242fe8]
	vmovsd xmm2, qword ptr [rsp + 136]
	vmovsd xmm1, qword ptr [rsp + 112]
	xor ebx, ebx
	lea r15, [rsp + 688]
	vmulsd xmm0, xmm0, qword ptr [rsp + 24]
	vfmadd132sd xmm3, xmm2, qword ptr [rsp + 144]
	vaddsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rsp + 72], xmm3
	vmovsd qword ptr [rsp + 96], xmm0
	vmovapd xmm0, xmm1
	push 10
	pop r12
.L2129f7:
	cmp ebx, 2
	je .L212af4
	xor eax, eax
	test ebx, ebx
	vmovsd xmm0, qword ptr [rsp + 144]
	lea rcx, [rip + menu_header_data_242520]
	lea r14, [rsp + 696]
	sete al
	xor r13d, r13d
	vmulsd xmm0, xmm0, qword ptr [rcx + 8*rax]
	vmovsd qword ptr [rsp + 24], xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + long_242e98]
	vmovsd qword ptr [rsp + 88], xmm0
.L212a3b:
	cmp r13, 10
	je .L212ab8
	vcvtsi2sd xmm1, xmm15, r13d
	vmovsd xmm0, qword ptr [rip + menu_header_long_2448e8]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0xe9,0xfd,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0xd2,0xfd,0x02,0x00
.endif
	vmovsd xmm0, qword ptr [rsp + 24]
	test r13b, 1
	je .L212a69
	vmovsd xmm0, qword ptr [rsp + 88]
.L212a69:
	vmovsd qword ptr [rsp], xmm0
	vaddsd xmm0, xmm1, qword ptr [rip + long_243cd0]
	vmovsd qword ptr [rsp + 48], xmm1
	call compute_sine
	vmovsd xmm1, qword ptr [rsp]
	vfmadd213sd xmm0, xmm1, qword ptr [rsp + 96]
	vmovsd qword ptr [r14 - 8], xmm0
	vmovsd xmm0, qword ptr [rsp + 48]
	call compute_sine
	vmovsd xmm1, qword ptr [rsp]
	inc r13
	vfmadd213sd xmm0, xmm1, qword ptr [rsp + 72]
	vmovsd qword ptr [r14], xmm0
	add r14, 16
	jmp .L212a3b
.L212ab8:
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov r13, qword ptr [rsp + 80]
	mov rsi, qword ptr [rsp + 32]
	test ebx, ebx
	mov edx, 16774064
	mov eax, 16041282
	mov rcx, r15
	mov r8d, r12d
	cmove edx, eax
	mov rdi, r13
	call fill_polygon
	vmovsd xmm0, qword ptr [rsp + 112]
	inc ebx
	jmp .L2129f7
.L212af4:
	vmovsd xmm1, qword ptr [rip + long_2429a0]
	vmovsd xmm3, qword ptr [rsp + 144]
	lea rcx, [rip + menu_header_data_2c5a00]
	vfmadd213sd xmm1, xmm3, xmm0
	vmovsd xmm0, qword ptr [rip + long_2437a8]
	vfmadd213sd xmm0, xmm3, qword ptr [rsp + 136]
	vmovsd qword ptr [rsp], xmm1
	vmovapd xmm2, xmm0
	vmovsd qword ptr [rsp + 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	push 9
	pop r8
	mov r14, qword ptr [rsp + 32]
	mov rdi, r13
	mov edx, 14262811
	vmovaps xmm4, xmm0
	mov rsi, r14
	call fill_table_polygon
	vmovsd xmm0, qword ptr [rip + long_242770]
	lea rcx, [rip + menu_header_data_2c5a50]
	push 4
	pop r8
	vmovsd xmm1, qword ptr [rsp]
	vmovsd xmm2, qword ptr [rsp + 48]
	vmovsd xmm3, qword ptr [rsp + 144]
	vmovsd xmm4, qword ptr [rip + long_243370]
	mov rdi, r13
	mov rsi, r14
	mov edx, 16769162
	call fill_table_polygon
	vmovsd xmm0, qword ptr [rsp + 144]
	vmovsd xmm2, qword ptr [rip + long_2445e8]
	vmovsd xmm1, qword ptr [rsp]
	mov rdi, r13
	mov rsi, r14
	mov edx, 9067018
	vfmadd213sd xmm2, xmm0, qword ptr [rsp + 48]
	vmulsd xmm4, xmm0, qword ptr [rip + long_243230]
	vmulsd xmm3, xmm0, qword ptr [rip + long_244128]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rsp + 96], xmm4
	call draw_filled_ellipse
	vmovsd xmm0, qword ptr [rsp + 144]
	vmovsd xmm2, qword ptr [rip + long_2437a8]
	vmovsd xmm1, qword ptr [rsp]
	mov rdi, r13
	mov rsi, r14
	mov edx, 6964232
	vfmadd213sd xmm2, xmm0, qword ptr [rsp + 48]
	vmulsd xmm3, xmm0, qword ptr [rip + long_242890]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_circle
	vmovsd xmm1, qword ptr [rsp + 48]
	vmovsd xmm2, qword ptr [rsp + 144]
	vmovsd xmm0, qword ptr [rsp]
	mov rdi, r13
	mov rsi, r14
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0x7f,0x09,0x03,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0x68,0x09,0x03,0x00
.endif
	call draw_header_mascot
	vmovsd xmm0, qword ptr [rsp + 144]
	vmovsd xmm1, qword ptr [rip + long_242e80]
	vmovsd xmm2, qword ptr [rsp + 136]
	mov rdi, r13
	mov rsi, r14
	mov edx, 2001978
	vfmadd213sd xmm1, xmm0, qword ptr [rsp + 120]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x35,0xfa,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x1e,0xfa,0x02,0x00
.endif
	vmulsd xmm3, xmm0, qword ptr [rip + long_243f28]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rsp + 48], xmm3
	vmovsd qword ptr [rsp], xmm1
	vmovsd qword ptr [rsp + 136], xmm2
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rsp + 144]
	vmulsd xmm0, xmm0, qword ptr [rip + long_244420]
	vmovsd qword ptr [rsp + 24], xmm0
	push -20
	pop rbx
.L212cbe:
	cmp ebx, 30
	je .L212d2d
	vcvtsi2sd xmm0, xmm15, ebx
	vmulsd xmm0, xmm0, qword ptr [rsp + 144]
	vmovsd xmm2, qword ptr [rsp + 48]
	vmovsd xmm4, qword ptr [rsp + 24]
	mov rdi, r13
	mov rsi, r14
	mov edx, 6081354
	vmulsd xmm1, xmm0, xmm0
	vfmsub231sd xmm1, xmm2, xmm2
	vsqrtsd xmm2, xmm1, xmm1
	vaddsd xmm3, xmm2, xmm2
	vaddsd xmm2, xmm0, qword ptr [rsp + 136]
	vmulsd xmm0, xmm3, qword ptr [rip + long_242788]
	vxorpd xmm3, xmm3, xmm3
	vcmpltsd xmm1, xmm3, xmm1
	vandpd xmm3, xmm1, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rsp]
	call draw_filled_ellipse
	add ebx, 10
	jmp .L212cbe
.L212d2d:
	vmovsd xmm0, qword ptr [rsp + 144]
	vmovsd xmm1, qword ptr [rip + long_242bf8]
	vmovsd xmm2, qword ptr [rip + long_242fe8]
	mov rdi, r13
	mov rsi, r14
	mov edx, 16777215
	vfmadd213sd xmm1, xmm0, qword ptr [rsp]
	vfmadd213sd xmm2, xmm0, qword ptr [rsp + 136]
	vmulsd xmm3, xmm0, qword ptr [rip + long_243570]
	vmovsd xmm0, qword ptr [rip + long_242d78]
	call draw_filled_circle
	vmovsd xmm2, qword ptr [rsp + 136]
	vmovsd xmm0, qword ptr [rsp + 144]
	vmovsd xmm1, qword ptr [rip + menu_header_long_2431f0]
	vmovsd xmm4, qword ptr [rsp + 96]
	mov rdi, r13
	mov rsi, r14
	mov edx, 14857534
	vsubsd xmm3, xmm2, qword ptr [rsp + 48]
	vmovsd xmm2, qword ptr [rip + long_242ae0]
	vfmadd213sd xmm1, xmm0, qword ptr [rsp]
	vmovsd qword ptr [rsp + 48], xmm3
	vfmadd213sd xmm2, xmm0, xmm3
	vmulsd xmm3, xmm0, qword ptr [rip + long_2438d8]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_rect
	vmovsd xmm2, qword ptr [rsp + 144]
	vmovsd xmm1, qword ptr [rsp + 48]
	vmovsd xmm0, qword ptr [rsp]
	mov rdi, r13
	mov rsi, r14
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0x30,0x1a,0x03,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0x19,0x1a,0x03,0x00
.endif
	call draw_header_mascot
	vmovsd xmm0, qword ptr [rip + long_2427d0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rip + menu_stage_scale]
	vxorpd xmm2, xmm2, xmm2
	vmovapd xmm5, xmm0
	vucomisd xmm1, xmm2
	jne .L212e22
	jnp .L212e33
.L212e22:
	vmovsd xmm3, qword ptr [rsp + 120]
	vmovsd xmm0, qword ptr [rsp + 128]
	jmp .L212e94
.L212e33:
	vmulsd xmm5, xmm5, qword ptr [rip + long_242d78]
	vmovsd xmm0, qword ptr [rip + long_2445e8]
	vmovsd qword ptr [rsp + 40], xmm5
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp + 112]
	vsubsd xmm1, xmm1, xmm0
	vmovsd qword ptr [rsp + 112], xmm1
	vmovsd xmm1, qword ptr [rsp + 120]
	vaddsd xmm1, xmm1, xmm0
	vmovsd xmm0, qword ptr [rip + long_244730]
	vmovsd qword ptr [rsp + 120], xmm1
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp + 128]
	vmovsd xmm3, qword ptr [rsp + 120]
	vmovsd xmm5, qword ptr [rsp + 40]
	vaddsd xmm0, xmm1, xmm0
.L212e94:
	vmovsd xmm1, qword ptr [rsp + 112]
	vmovsd xmm2, qword ptr [rip + long_242890]
	vmovsd qword ptr [rsp + 120], xmm3
	vmovsd qword ptr [rsp + 112], xmm1
	xor ecx, ecx
	vfmadd213sd xmm2, xmm5, xmm3
	vmovsd xmm3, qword ptr [rip + long_242ae0]
	vmovsd qword ptr [rsp + 376], xmm2
	vfmadd213sd xmm3, xmm5, xmm1
	vmovsd xmm1, qword ptr [rip + long_243570]
	vmovsd qword ptr [rsp + 280], xmm3
	vmulsd xmm3, xmm5, qword ptr [rip + menu_header_long_242e48]
	vfmadd213sd xmm1, xmm5, xmm0
	vmovsd qword ptr [rsp + 224], xmm1
	vmulsd xmm1, xmm5, qword ptr [rip + long_2445e8]
	vmovsd qword ptr [rsp + 232], xmm3
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0xb5,0x07,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0x9e,0x07,0x03,0x00
.endif
	vmovsd qword ptr [rsp + 192], xmm1
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0x54,0x04,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0x3d,0x04,0x03,0x00
.endif
	vmovapd xmmword ptr [rsp + 384], xmm3
	vmovaps xmmword ptr [rsp + 352], xmm1
	push 12
	pop r15
	mov r13, qword ptr [rsp + 80]
	mov r12, qword ptr [rsp + 32]
	vmovsd qword ptr [rsp + 128], xmm0
	vmovsd qword ptr [rsp + 40], xmm5
	jmp .L213212
.L212f50:
	vmovsd xmm0, qword ptr [rsp + 280]
	xor eax, eax
	mov edx, 1993522
	mov esi, 1728044
	mov dword ptr [rsp + 216], ecx
	vmovsd qword ptr [rsp + 136], xmm0
	test ecx, ecx
	sete cl
	cmove edx, esi
	je .L212f91
	vmovsd xmm0, qword ptr [rsp + 376]
	vmovsd qword ptr [rsp + 136], xmm0
.L212f91:
	mov al, cl
	vmovsd xmm1, qword ptr [rip + long_243370]
	mov rdi, qword ptr [rsp + 80]
	mov rsi, qword ptr [rsp + 32]
	lea eax, [rax + rax - 1]
	vcvtsi2sd xmm0, xmm15, eax
	vmovapd xmmword ptr [rsp + 256], xmm0
	vmovsd xmm0, qword ptr [rsp + 232]
	call set_line_style
	vmovaps xmm0, xmmword ptr [rsp + 256]
	xor ebx, ebx
	vxorps xmm0, xmm0, xmmword ptr [rsp + 384]
	vmovaps xmmword ptr [rsp + 336], xmm0
.L212fe1:
	cmp ebx, 2
	je .L2131e1
	xor r14d, r14d
	test ebx, ebx
	lea rax, [rip + menu_header_data_240ec0]
	sete r14b
	shl r14d, 3
	vmovsd xmm0, qword ptr [r14 + rax]
	vmovsd qword ptr [rsp], xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + long_243cd0]
	call compute_sine
	vmulsd xmm0, xmm0, qword ptr [rsp + 256]
	vmovsd qword ptr [rsp + 72], xmm0
	vmovsd xmm0, qword ptr [rsp]
	call compute_sine
	vxorpd xmm1, xmm1, xmm1
	vcmpneqsd xmm1, xmm1, qword ptr [rip + menu_stage_scale]
	vmovapd xmm4, xmm0
	vmovsd xmm0, qword ptr [rsp + 40]
	lea rax, [rip + menu_header_data_2418b0]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0x9b,0x16,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0x84,0x16,0x03,0x00
.endif
	vmovsd xmm6, qword ptr [rsp + 72]
	vmovsd xmm3, qword ptr [rip + long_242a58]
	vmulsd xmm0, xmm0, qword ptr [r14 + rax]
	mov r14d, r15d
	vblendvpd xmm1, xmm2, xmmword ptr [rsp + 352], xmm1
	vmovsd xmm2, qword ptr [rip + long_2436a0]
	vmulsd xmm0, xmm0, xmm1
	vmulsd xmm1, xmm6, xmm0
	vmulsd xmm0, xmm4, xmm0
	vmovsd qword ptr [rsp + 288], xmm0
	vmovsd qword ptr [rsp + 144], xmm1
	vmulsd xmm0, xmm4, xmm3
	vmulsd xmm1, xmm0, qword ptr [rsp + 256]
	vmulsd xmm5, xmm1, qword ptr [rsp + 336]
	vmulsd xmm1, xmm6, xmm3
	vmovapd xmm3, xmm2
	vfmadd213sd xmm3, xmm4, xmm1
	vfmsub213sd xmm4, xmm2, xmm1
	vmovsd qword ptr [rsp + 208], xmm3
	vmovsd qword ptr [rsp + 88], xmm4
	vfmadd231sd xmm5, xmm6, xmm2
	vfmadd213sd xmm6, xmm2, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rsp + 200], xmm5
	vmovsd qword ptr [rsp + 72], xmm6
.L2130f5:
	sub r14d, 1
	jb .L2131da
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm1, qword ptr [rip + long_244730]
	mov rdi, r13
	mov rsi, r12
	vmovsd xmm0, qword ptr [rsp]
	vmulsd xmm0, xmm0, qword ptr [rsp + 144]
	vdivsd xmm0, xmm0, xmm1
	vaddsd xmm4, xmm0, qword ptr [rsp + 136]
	vmovsd xmm0, qword ptr [rsp]
	vmulsd xmm0, xmm0, qword ptr [rsp + 288]
	vmovsd qword ptr [rsp + 96], xmm4
	vdivsd xmm0, xmm0, xmm1
	vaddsd xmm1, xmm0, qword ptr [rsp + 224]
	vmovsd xmm0, qword ptr [rsp]
	vdivsd xmm0, xmm0, qword ptr [rip + long_2443f8]
	vmovsd qword ptr [rsp + 24], xmm1
	vaddsd xmm0, xmm0, qword ptr [rip + long_243618]
	vmulsd xmm3, xmm0, qword ptr [rsp + 192]
	vmovapd xmm0, xmm4
	vmovapd xmm2, xmm3
	vmovsd qword ptr [rsp + 48], xmm3
	vfmadd132sd xmm2, xmm4, qword ptr [rsp + 200]
	vfmadd132sd xmm3, xmm1, qword ptr [rsp + 208]
	call draw_line
	vmovsd xmm3, qword ptr [rsp + 48]
	vmovsd xmm0, qword ptr [rsp + 96]
	vmovsd xmm1, qword ptr [rsp + 24]
	mov rdi, r13
	mov rsi, r12
	vmovapd xmm2, xmm3
	vfmadd132sd xmm2, xmm0, qword ptr [rsp + 72]
	vfmadd132sd xmm3, xmm1, qword ptr [rsp + 88]
	call draw_line
	vmovsd xmm0, qword ptr [rsp]
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	jmp .L2130f5
.L2131da:
	inc ebx
	jmp .L212fe1
.L2131e1:
	mov rdi, qword ptr [rsp + 80]
	mov rsi, qword ptr [rsp + 32]
	vxorps xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	xor edx, edx
	call set_line_style
	vmovsd xmm0, qword ptr [rsp + 128]
	vmovsd xmm5, qword ptr [rsp + 40]
	mov ecx, dword ptr [rsp + 216]
	inc ecx
.L213212:
	cmp ecx, 2
	jne .L212f50
	vmovsd xmm2, qword ptr [rip + long_243380]
	vmulsd xmm4, xmm5, qword ptr [rip + long_2436e0]
	vmulsd xmm3, xmm5, qword ptr [rip + menu_header_long_242848]
	mov r13, qword ptr [rsp + 80]
	mov r14, qword ptr [rsp + 32]
	mov edx, 9061650
	vfmadd213sd xmm2, xmm5, qword ptr [rsp + 112]
	mov rdi, r13
	mov rsi, r14
	vmovsd qword ptr [rsp + 288], xmm4
	vmovapd xmm1, xmm2
	vmovsd qword ptr [rsp], xmm2
	vmovsd xmm2, qword ptr [rip + long_244130]
	vfmadd213sd xmm2, xmm5, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rsp + 48], xmm2
	vaddsd xmm2, xmm5, xmm2
	call draw_filled_ellipse
	vmovsd xmm0, qword ptr [rsp + 40]
	vmovsd xmm1, qword ptr [rsp]
	vmovsd xmm2, qword ptr [rsp + 48]
	mov rdi, r13
	mov rsi, r14
	mov edx, 11887901
	vmulsd xmm4, xmm0, qword ptr [rip + long_244710]
	vmulsd xmm3, xmm0, qword ptr [rip + long_243c48]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rsp + 24], xmm4
	call draw_filled_ellipse
	vmovsd xmm0, qword ptr [rsp + 40]
	vmovsd xmm1, qword ptr [rip + long_242fe8]
	vmovsd xmm2, qword ptr [rip + long_2437a8]
	vmovsd xmm3, qword ptr [rsp + 24]
	mov rdi, r13
	mov rsi, r14
	mov edx, 11887901
	vfmadd213sd xmm2, xmm0, qword ptr [rsp + 48]
	vfmadd213sd xmm1, xmm0, qword ptr [rsp]
	vmulsd xmm4, xmm0, qword ptr [rip + long_243900]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rsp + 144], xmm4
	vmovsd qword ptr [rsp + 96], xmm2
	call draw_filled_ellipse
	vmovsd xmm1, qword ptr [rip + long_243560]
	vmovsd xmm0, qword ptr [rsp + 40]
	vmovsd xmm2, qword ptr [rsp + 96]
	vmovsd xmm3, qword ptr [rsp + 24]
	vmovsd xmm4, qword ptr [rsp + 144]
	mov rdi, r13
	mov rsi, r14
	mov edx, 11887901
	vfmadd213sd xmm1, xmm0, qword ptr [rsp]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_ellipse
	vmovsd xmm0, qword ptr [rsp + 40]
	vmovsd xmm1, qword ptr [rip + long_243d80]
	vmovsd xmm2, qword ptr [rip + long_242890]
	mov rdi, r13
	mov rsi, r14
	mov edx, 11887901
	vfmadd213sd xmm2, xmm0, qword ptr [rsp + 48]
	vmulsd xmm3, xmm0, qword ptr [rip + long_243580]
	vmulsd xmm4, xmm0, xmm1
	vmovsd qword ptr [rsp + 72], xmm1
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rsp]
	call draw_filled_ellipse
	vmovsd xmm2, qword ptr [rip + long_244130]
	vmovsd xmm0, qword ptr [rsp + 40]
	vmovsd xmm1, qword ptr [rsp]
	vmovsd xmm3, qword ptr [rsp + 24]
	mov rdi, r13
	mov rsi, r14
	mov edx, 11887901
	vfmadd213sd xmm2, xmm0, qword ptr [rsp + 48]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rsp + 40]
	vmovsd xmm1, qword ptr [rip + long_243f70]
	vmovsd xmm2, qword ptr [rip + long_2435c0]
	mov rdi, r13
	mov rsi, r14
	mov edx, 14124346
	vfmadd213sd xmm1, xmm0, qword ptr [rsp]
	vfmadd213sd xmm2, xmm0, qword ptr [rsp + 48]
	vmulsd xmm3, xmm0, qword ptr [rip + long_242890]
	vmovsd xmm0, qword ptr [rip + long_242d78]
	vmovsd qword ptr [rsp + 88], xmm3
	vmovsd qword ptr [rsp + 200], xmm1
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rsp + 232]
	vmovsd xmm1, qword ptr [rip + long_243370]
	mov rdi, r13
	mov rsi, r14
	mov edx, 16777215
	call set_line_style
	vmovsd xmm0, qword ptr [rsp + 72]
	vmovsd xmm1, qword ptr [rsp + 40]
	vfmadd213sd xmm0, xmm1, qword ptr [rsp + 48]
	vmovsd qword ptr [rsp + 72], xmm0
	push -1
	pop rbx
	push -25
	pop rax
	push -3
	pop r15
	push -22
	pop r12
.L21347b:
	cmp ebx, 1
	jg .L21355b
	vmovsd xmm1, qword ptr [rsp + 40]
	xor r13d, r13d
	mov r14d, eax
	mov dword ptr [rsp + 96], r12d
	mov dword ptr [rsp + 24], eax
.L213499:
	cmp r13d, 3
	je .L213503
	vmovsd xmm4, qword ptr [rsp]
	vcvtsi2sd xmm0, xmm15, r12d
	vmovsd xmm5, qword ptr [rsp + 48]
	mov eax, r13d
	mov rdi, qword ptr [rsp + 80]
	mov rsi, qword ptr [rsp + 32]
	and eax, 1
	lea eax, [8*rax - 4]
	vfmadd213sd xmm0, xmm1, xmm4
	vmovsd xmm1, qword ptr [rsp + 40]
	vcvtsi2sd xmm3, xmm15, eax
	vcvtsi2sd xmm2, xmm15, r14d
	vfmadd132sd xmm2, xmm4, qword ptr [rsp + 40]
	vfnmadd213sd xmm1, xmm3, xmm5
	vfmadd132sd xmm3, xmm5, qword ptr [rsp + 40]
	call draw_line
	vmovsd xmm1, qword ptr [rsp + 40]
	inc r13d
	add r14d, r15d
	add r12d, r15d
	jmp .L213499
.L213503:
	vmovsd xmm3, qword ptr [rsp]
	imul eax, ebx, 6
	mov r13, qword ptr [rsp + 80]
	mov r14, qword ptr [rsp + 32]
	vcvtsi2sd xmm0, xmm15, eax
	imul eax, ebx, 14
	mov rdi, r13
	mov rsi, r14
	vfmadd213sd xmm0, xmm1, xmm3
	vcvtsi2sd xmm2, xmm15, eax
	vfmadd213sd xmm2, xmm1, xmm3
	vmovsd xmm1, qword ptr [rsp + 72]
	vmovapd xmm3, xmm1
	call draw_line
	mov eax, dword ptr [rsp + 24]
	mov r12d, dword ptr [rsp + 96]
	add ebx, 2
	add r15d, 6
	add eax, 50
	add r12d, 44
	jmp .L21347b
.L21355b:
	vmovsd xmm0, qword ptr [rip + long_242ae0]
	vmovsd xmm4, qword ptr [rsp + 40]
	vmovsd xmm2, qword ptr [rsp]
	vmovsd xmm1, qword ptr [rip + long_243d40]
	vmovsd xmm5, qword ptr [rsp + 48]
	vmovsd xmm3, qword ptr [rip + long_2443f8]
	mov rdi, r13
	mov rsi, r14
	vfmadd213sd xmm1, xmm4, xmm5
	vfmadd213sd xmm3, xmm4, xmm5
	vfmadd213sd xmm0, xmm4, xmm2
	vmovsd qword ptr [rsp + 24], xmm1
	vmovsd qword ptr [rsp + 96], xmm3
	call draw_line
	vmovsd xmm2, qword ptr [rip + long_242890]
	vmovsd xmm0, qword ptr [rsp]
	vmovsd xmm1, qword ptr [rsp + 96]
	vmovsd xmm3, qword ptr [rsp + 24]
	mov rdi, r13
	mov rsi, r14
	vfmadd132sd xmm2, xmm0, qword ptr [rsp + 40]
	call draw_line
	vxorpd xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov rdi, r13
	mov rsi, r14
	xor edx, edx
	xor ebx, ebx
	call set_line_style
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, r13
	mov rsi, r14
	mov edx, 16777215
	call begin_shape_fill
	vmovsd xmm1, qword ptr [rip + long_242ad0]
	vmovsd xmm0, qword ptr [rsp + 40]
	vfmadd213sd xmm1, xmm0, qword ptr [rsp + 48]
	vmulsd xmm0, xmm0, qword ptr [rip + long_244440]
	vmovsd qword ptr [rsp + 24], xmm0
	vmovsd qword ptr [rsp + 96], xmm1
.L21362d:
	cmp ebx, 27
	je .L21365e
	vcvtsi2sd xmm1, xmm15, ebx
	vmovsd xmm0, qword ptr [rsp + 96]
	vmovsd xmm2, qword ptr [rsp + 24]
	mov rdi, r13
	mov rsi, r14
	vfmadd132sd xmm1, xmm0, qword ptr [rsp + 40]
	vmovsd xmm0, qword ptr [rsp]
	call add_circle_to_shape
	add ebx, 9
	jmp .L21362d
.L21365e:
	lea r15, [rip + aEndfill]
	mov rdi, r13
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, r13
	mov rsi, r14
	mov edx, 2757640
	call begin_shape_fill
	vmovsd xmm0, qword ptr [rsp + 40]
	vmovsd xmm1, qword ptr [rip + menu_header_long_2439c8]
	mov rdi, r13
	mov rsi, r14
	vfmadd213sd xmm1, xmm0, qword ptr [rsp + 48]
	vmulsd xmm2, xmm0, qword ptr [rip + long_243808]
	vmovsd xmm0, qword ptr [rsp + 200]
	vmovsd qword ptr [rsp + 72], xmm2
	vmovsd qword ptr [rsp + 96], xmm1
	call add_circle_to_shape
	vmovsd xmm0, qword ptr [rip + long_243570]
	vmovsd xmm1, qword ptr [rsp + 40]
	vmovsd xmm2, qword ptr [rsp + 72]
	mov rdi, r13
	mov rsi, r14
	vfmadd213sd xmm0, xmm1, qword ptr [rsp]
	vmovsd xmm1, qword ptr [rsp + 96]
	call add_circle_to_shape
	mov rdi, r13
	mov rsi, r14
	mov rdx, r15
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	vmovsd xmm3, qword ptr [rsp + 40]
	vmovsd xmm2, qword ptr [rsp + 48]
	lea r15, [rip + menu_header_data_2c5a70]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xb9,0x15,0x59,0x09,0x03,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xb9,0x15,0x42,0x09,0x03,0x00
.endif
	vmovsd qword ptr [rsp + 48], xmm2
	push 3
	pop r12
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rsp]
	mov rsi, qword ptr [rsp + 32]
	mov rdi, r13
	mov edx, 14163504
	mov rcx, r15
	mov r8d, r12d
	vmovaps xmm4, xmm0
	call fill_table_polygon
	vmovsd xmm4, qword ptr [rip + long_242880]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rsp]
	vmovsd xmm2, qword ptr [rsp + 48]
	vmovsd xmm3, qword ptr [rsp + 40]
	mov rsi, qword ptr [rsp + 32]
	mov rdi, r13
	mov edx, 14163504
	mov rcx, r15
	mov r8d, r12d
	call fill_table_polygon
	vmovsd xmm1, qword ptr [rsp + 112]
	vmovsd xmm3, qword ptr [rsp + 40]
	vmovsd xmm2, qword ptr [rip + long_242ad0]
	lea r15, [rip + menu_header_data_2c5a90]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0xc9,0x05,0x03,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0xb2,0x05,0x03,0x00
.endif
	vfmadd213sd xmm2, xmm3, qword ptr [rsp + 128]
	vmovsd qword ptr [rsp + 112], xmm1
	vmovsd qword ptr [rsp], xmm2
	push 10
	pop r12
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rsi, qword ptr [rsp + 32]
	mov rdi, r13
	mov edx, 1337646
	mov rcx, r15
	mov r8d, r12d
	vmovaps xmm4, xmm0
	call fill_table_polygon
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rsp + 112]
	vmovsd xmm2, qword ptr [rsp]
	vmovsd xmm3, qword ptr [rsp + 40]
	vmovsd xmm4, qword ptr [rip + long_242880]
	mov rsi, qword ptr [rsp + 32]
	mov r8d, r12d
	mov r12, qword ptr [rsp + 32]
	mov rdi, r13
	mov edx, 1801528
	mov rcx, r15
	call fill_table_polygon
	push -7
	pop rbx
	push 7
	pop r14
	push 1
	pop r15
.L21383d:
	cmp ebx, 14
	je .L213889
	vcvtsi2sd xmm1, xmm15, ebx
	vmovsd xmm0, qword ptr [rsp + 40]
	test ebx, ebx
	mov eax, r15d
	vmovsd xmm3, qword ptr [rsp + 88]
	mov rdi, r13
	mov rsi, r12
	mov edx, 14163504
	cmove eax, r14d
	vfmadd213sd xmm1, xmm0, qword ptr [rsp + 112]
	vcvtsi2sd xmm2, xmm15, eax
	vfnmadd213sd xmm2, xmm0, qword ptr [rsp]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_circle
	add ebx, 7
	jmp .L21383d
.L213889:
	vmovsd xmm0, qword ptr [rsp + 40]
	vmovsd xmm1, qword ptr [rsp + 112]
	vmovsd xmm2, qword ptr [rsp]
	mov rdi, r13
	mov rsi, r12
	mov edx, 16777215
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x4a,0xf3,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x33,0xf3,0x02,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0xc9,0xf5,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0xb2,0xf5,0x02,0x00
.endif
	vmulsd xmm3, xmm0, qword ptr [rip + long_2447a0]
	vmovsd xmm0, qword ptr [rip + long_2430e0]
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rsp + 40]
	vmovsd xmm1, qword ptr [rsp + 120]
	vmovsd xmm2, qword ptr [rsp + 128]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x96,0xfa,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x7f,0xfa,0x02,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x8d,0xf5,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x76,0xf5,0x02,0x00
.endif
	vmovsd xmm0, qword ptr [rip + long_2439f0]
	vmovsd qword ptr [rsp + 120], xmm1
	vmovsd qword ptr [rsp + 128], xmm2
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rip + long_243370]
	mov rdi, r13
	mov rsi, r12
	mov edx, 5913114
	call set_line_style
	vmovsd xmm5, qword ptr [rsp + 40]
	vmovsd xmm2, qword ptr [rip + long_243ff0]
	vmovsd xmm4, qword ptr [rsp + 128]
	vmovsd xmm0, qword ptr [rip + long_243a20]
	vmovsd xmm3, qword ptr [rsp + 120]
	mov rdi, r13
	mov rsi, r12
	vfmadd213sd xmm2, xmm5, xmm4
	vfmadd213sd xmm0, xmm5, xmm3
	vmovapd xmm1, xmm2
	vmovsd qword ptr [rsp + 48], xmm2
	vmovsd xmm2, qword ptr [rip + long_242908]
	vfmadd213sd xmm2, xmm5, xmm3
	vmovsd xmm3, qword ptr [rip + long_243240]
	vfmadd213sd xmm3, xmm5, xmm4
	call draw_line
	vmovsd xmm0, qword ptr [rip + long_2445e8]
	vmovsd xmm1, qword ptr [rsp + 120]
	vmovsd xmm4, qword ptr [rsp + 40]
	vmovsd xmm2, qword ptr [rip + long_242e60]
	vmovsd xmm3, qword ptr [rip + long_243730]
	mov rdi, r13
	mov rsi, r12
	vfmadd213sd xmm3, xmm4, qword ptr [rsp + 128]
	vfmadd213sd xmm0, xmm4, xmm1
	vfmadd213sd xmm2, xmm4, xmm1
	vmovsd xmm1, qword ptr [rsp + 48]
	vmovsd qword ptr [rsp], xmm3
	call draw_line
	vxorpd xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov rdi, r13
	mov rsi, r12
	xor edx, edx
	xor ebx, ebx
	call set_line_style
	vmovsd xmm0, qword ptr [rsp + 40]
	vmovsd xmm1, qword ptr [rsp + 120]
	vmovsd xmm2, qword ptr [rsp + 128]
	mov rdi, r13
	mov rsi, r12
	mov edx, 16054527
	vmulsd xmm3, xmm0, qword ptr [rip + long_2446f8]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rsp + 40]
	vmovsd xmm2, qword ptr [rip + long_2427a0]
	vmovsd xmm1, qword ptr [rsp + 120]
	mov rdi, r13
	mov rsi, r12
	mov edx, 16054527
	vfmadd213sd xmm2, xmm0, qword ptr [rsp + 128]
	vmulsd xmm3, xmm0, qword ptr [rip + long_244528]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rsp + 40]
	vmovsd xmm1, qword ptr [rip + long_243560]
	vmovsd xmm2, qword ptr [rip + long_243230]
	mov rdi, r13
	mov rsi, r12
	mov edx, 13227754
	vfmadd213sd xmm1, xmm0, qword ptr [rsp + 120]
	vfmadd213sd xmm2, xmm0, qword ptr [rsp + 128]
	vmulsd xmm3, xmm0, qword ptr [rip + long_2438d8]
	vmovsd xmm0, qword ptr [rip + long_2430e0]
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, r13
	mov rsi, r12
	mov edx, 1118481
	call begin_shape_fill
	vmovsd xmm0, qword ptr [rip + long_242ae0]
	vmovsd xmm1, qword ptr [rsp + 40]
	vmovsd xmm2, qword ptr [rsp + 24]
	mov rdi, r13
	mov rsi, r12
	vfmadd213sd xmm0, xmm1, qword ptr [rsp + 120]
	vmovsd xmm1, qword ptr [rsp]
	call add_circle_to_shape
	vmovsd xmm0, qword ptr [rip + long_242890]
	vmovsd xmm1, qword ptr [rsp + 40]
	vmovsd xmm2, qword ptr [rsp + 24]
	mov rdi, r13
	mov rsi, r12
	vfmadd213sd xmm0, xmm1, qword ptr [rsp + 120]
	vmovsd xmm1, qword ptr [rsp]
	call add_circle_to_shape
	vmovsd xmm1, qword ptr [rip + long_244828]
	vmovsd xmm0, qword ptr [rsp + 40]
	mov r15, qword ptr [rsp + 248]
	vfmadd213sd xmm1, xmm0, qword ptr [rsp + 128]
	vmovsd qword ptr [rsp], xmm1
.L213b37:
	cmp ebx, 30
	je .L213b68
	vcvtsi2sd xmm1, xmm15, ebx
	vmovsd xmm0, qword ptr [rsp]
	vmovsd xmm2, qword ptr [rsp + 24]
	mov rdi, r13
	mov rsi, r12
	vfmadd132sd xmm1, xmm0, qword ptr [rsp + 40]
	vmovsd xmm0, qword ptr [rsp + 120]
	call add_circle_to_shape
	add ebx, 10
	jmp .L213b37
.L213b68:
	lea rdx, [rip + aEndfill]
	mov rdi, r13
	mov rsi, r12
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	vmovsd xmm3, qword ptr [rsp + 40]
	vmovsd xmm2, qword ptr [rip + menu_header_long_242928]
	vmovsd xmm0, qword ptr [rip + long_243370]
	lea rcx, [rip + menu_header_data_2c5ae0]
	vfmadd213sd xmm2, xmm3, qword ptr [rsp + 128]
	vaddsd xmm1, xmm3, qword ptr [rsp + 120]
	push 3
	pop r8
	mov rdi, r13
	mov rsi, r12
	mov edx, 15763996
	vmovaps xmm4, xmm0
	call fill_table_polygon
	vmovsd xmm0, qword ptr [rsp + 40]
	vmovsd xmm1, qword ptr [rip + long_244548]
	vmovsd xmm2, qword ptr [rip + long_2435c0]
	vmovsd xmm3, qword ptr [rsp + 144]
	mov rdi, r13
	mov rsi, r12
	mov edx, 13112362
	vfmadd213sd xmm1, xmm0, qword ptr [rsp + 120]
	vfmadd213sd xmm2, xmm0, qword ptr [rsp + 128]
	vmulsd xmm4, xmm0, qword ptr [rip + long_2438f8]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rsp], xmm4
	call draw_filled_rect
	vmovsd xmm1, qword ptr [rsp + 120]
	vmovsd xmm0, qword ptr [rsp + 40]
	vmovsd xmm2, qword ptr [rsp + 128]
	vmovsd xmm3, qword ptr [rsp]
	vmovsd xmm4, qword ptr [rsp + 288]
	mov rdi, r13
	mov rsi, r12
	mov edx, 10489888
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0xe0,0xf5,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0xc9,0xf5,0x02,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0xd7,0x04,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0xc0,0x04,0x03,0x00
.endif
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_rect
	mov rbx, qword ptr [rsp + 184]
.L213c6e:
	vmovsd xmm0, qword ptr [rip + menu_layout_revision_value]
	mov dword ptr [rip + menu_header_int_31c8b8], ebx
	movabs rcx, 627065235424
	xor eax, eax
	vmovsd qword ptr [rip + menu_header_long_31c8a0], xmm0
	cmp dword ptr [rcx - 7996], 0
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd xmm1, qword ptr [rip + data_2cb630]
	mov ebx, dword ptr [rsp + 172]
	setne al
	mov dword ptr [rip + menu_header_int_31c8bc], eax
	mov eax, dword ptr [rip + menu_layout_generation]
	vmovsd qword ptr [rip + menu_header_long_31c8a8], xmm0
	vmovsd qword ptr [rip + menu_header_long_31c8b0], xmm1
	mov dword ptr [rip + menu_header_int_31c8c0], eax
.L213cd3:
	cmp byte ptr [rsp + 220], 0
	jne .L213db5
	mov rcx, qword ptr [rsp + 240]
	movabs rax, 5932731931963049800
	cmp qword ptr [rcx], rax
	jne .L213db5
	mov rax, qword ptr [rsp + 240]
	cmp dword ptr [rax + 728], 0
	je .L213db5
	cmp byte ptr [rsp + 183], 0
	je .L213d5d
	vmovsd xmm0, qword ptr [rip + menu_header_long_31c8a0]
	vmovsd xmm1, qword ptr [rip + menu_layout_revision_value]
	xor eax, eax
	vcmpeqsd xmm2, xmm0, xmm1
	vmovq rbx, xmm2
	and ebx, 1
	vucomisd xmm0, xmm1
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vsubsd xmm0, xmm0, qword ptr [rip + menu_header_long_31c8a8]
	vmovq r8, xmm0
	cmovne r8, rax
	cmovp r8, rax
	jmp .L213d62
.L213d5d:
	xor ebx, ebx
	xor r8d, r8d
.L213d62:
	lea rdx, [rip + data_248a8d]
	push 5
	pop r14
	mov rdi, r13
	mov rsi, r15
	mov ecx, r14d
	call set_flash_property
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	xor r8d, r8d
	test bl, bl
	lea rdx, [rip + data_2476bd]
	mov rdi, r13
	mov rsi, r15
	mov ecx, r14d
	vsubsd xmm0, xmm0, qword ptr [rip + menu_header_long_31c8b0]
	vmovq rax, xmm0
	cmovne r8, rax
	call set_flash_property
	mov ebx, dword ptr [rsp + 172]
.L213db5:
	call get_scrollbar_objects
	mov r14, rax
	test rax, rax
	je .L213dfc
	cmp dword ptr [r14 + 224], 0
	je .L213dfc
	cmp dword ptr [rsp + 176], 0
	lea rsi, [r14 + 200]
	lea rdx, [rip + data_25812e]
	setne al
	cmp ebx, 11
	sete cl
	and cl, al
	movzx r8d, cl
	push 2
	pop rcx
	mov rdi, r13
	call set_flash_property
.L213dfc:
	cmp dword ptr [rsp + 176], 0
	je .L213f40
	movabs rax, 627065235424
	cmp dword ptr [rax + 24], 0
	je .L213f40
	cmp ebx, 12
	je .L213ec2
	mov eax, ebx
	movabs r15, 627065235424
	mov r12, qword ptr [rsp + 184]
	cmp ebx, 11
	mov rbx, qword ptr [rsp + 80]
	jne .L213f4f
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd xmm1, qword ptr [rip + menu_first_row_position]
	vmovsd xmm2, qword ptr [rip + screen_stage_height]
	vmovsd xmm3, qword ptr [rip + data_2cb650]
	lea edx, [r12 + 2*r12]
	mov rdi, rbx
	mov rsi, r15
	call draw_header_sparkles
	test r14, r14
	je .L214356
	lea rsi, [r14 + 200]
	add r14, 248
	lea rcx, [r15 - 48]
	mov rdi, rbx
	mov rdx, r14
	call ensure_shape_layer
	test eax, eax
	je .L214356
	lea rdx, [rip + data_250b2d]
	mov rdi, rbx
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	jmp .L214359
.L213ec2:
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	mov rdi, qword ptr [rsp + 184]
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rsp + 48], xmm0
	call get_row_top_position
	vaddsd xmm0, xmm0, qword ptr [rip + menu_stage_scale]
	vsubsd xmm0, xmm0, qword ptr [rsp]
	vmovsd qword ptr [rsp + 24], xmm0
	call is_new_menu_style_active
	vmovsd xmm0, qword ptr [rsp + 32]
	vmovsd xmm1, qword ptr [rsp]
	vmovsd xmm2, qword ptr [rsp + 48]
	vmovsd xmm3, qword ptr [rsp + 24]
	mov rdi, qword ptr [rsp + 80]
	xor eax, 1
	movabs rsi, 627065235424
	mov edx, eax
	call draw_dashed_outline
.L213f40:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L213f4f:
	cmp eax, 18
	jne .L214580
	cmp qword ptr [rip + menu_bitmap_target], 0
	jne .L214580
	mov eax, r12d
	vxorpd xmm0, xmm0, xmm0
	lea rbx, [rsp + 784]
	xor r13d, r13d
	lea r14, [rip + aLinestyle]
	sar eax, 31
	vmovsd qword ptr [rsp], xmm0
	andn r15d, eax, r12d
	lea r12, [rsp + 888]
	mov dword ptr [rsp + 144], r15d
.L213f9c:
	cmp r15d, r13d
	je .L213f40
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + menu_scroll_top_index]
	mov rdx, r12
	lea rcx, [rsp + 400]
	add esi, r13d
	call get_menu_row
	test eax, eax
	je .L21433c
	cmp byte ptr [rsp + 888], 2
	jne .L21433c
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	vmovsd xmm1, qword ptr [rip + menu_first_row_position]
	mov edi, r13d
	mov qword ptr [rsp + 72], r13
	vfmadd231sd xmm1, xmm0, qword ptr [rsp]
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd qword ptr [rsp + 48], xmm1
	call get_style_offset
	vmovsd xmm1, qword ptr [rsp + 48]
	vsubsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rsp + 32]
	vaddsd xmm0, xmm0, qword ptr [rip + list_scroll_animation_offset]
	vmulsd xmm1, xmm1, qword ptr [rip + long_2436a0]
	vaddsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rsp + 48], xmm0
	vmovsd xmm0, qword ptr [rip + menu_right_edge]
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd xmm0, qword ptr [rip + long_2448b8]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp + 32]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd xmm0, qword ptr [rip + long_2432e0]
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 96], xmm0
	vmovsd xmm0, qword ptr [rip + long_243c08]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp + 48]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rsp + 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_242cb8]
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 24], xmm0
	vmovsd xmm0, qword ptr [rip + long_2439f0]
	call scale_to_screen_pixels
	mov r13, r14
	lea r14, [rsp + 688]
	mov rdi, r14
	call set_flash_number
	push 35
	pop rdi
	call get_shifted_accent_color
	mov eax, eax
	lea r12, [rsp + 736]
	vcvtsi2sd xmm0, xmm15, rax
	mov rdi, r12
	call set_flash_number
	vmovsd xmm0, qword ptr [rip + long_2436c8]
	mov rdi, rbx
	call set_flash_number
	mov rax, rbx
	mov rbx, qword ptr [rsp + 80]
	mov rdx, r13
	movabs rsi, 627065235424
	mov rcx, r14
	mov r13, rax
	mov rdi, rbx
	push 3
	pop r15
	mov r8d, r15d
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rsp + 32]
	mov rdi, r14
	call set_flash_number
	vmovsd xmm0, qword ptr [rsp + 48]
	mov rdi, r12
	call set_flash_number
	vmovsd xmm0, qword ptr [rsp + 96]
	mov rdi, r13
	call set_flash_number
	vmovsd xmm0, qword ptr [rsp + 24]
	lea rdi, [rsp + 832]
	call set_flash_number
	mov rdi, rbx
	movabs rsi, 627065235424
	lea rdx, [rip + aDrawrect]
	mov rcx, r14
	push 4
	pop r8
	call invoke_flash_method
	mov rax, qword ptr [rsp + 904]
	cmp dword ptr [rax], 0
	je .L214303
	vmovsd xmm0, qword ptr [rsp + 96]
	vmovsd qword ptr [rsp + 88], xmm0
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	call scale_to_screen_pixels
	mov rdi, r14
	call set_flash_number
	push 34
	pop rdi
	call get_shifted_accent_color
	mov eax, eax
	mov rdi, r12
	vcvtsi2sd xmm0, xmm15, rax
	call set_flash_number
	vmovsd xmm0, qword ptr [rip + long_2436c8]
	mov rdi, r13
	call set_flash_number
	mov rdi, rbx
	movabs rsi, 627065235424
	lea rdx, [rip + aLinestyle]
	mov rcx, r14
	mov r8d, r15d
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rip + long_2433b8]
	vmovsd xmm1, qword ptr [rsp + 96]
	mov rdi, r14
	vfmadd213sd xmm1, xmm0, qword ptr [rsp + 32]
	vmovapd xmm0, xmm1
	call set_flash_number
	vmovsd xmm0, qword ptr [rsp + 48]
	vmovsd xmm1, qword ptr [rsp + 24]
	mov rdi, r12
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xd4,0xee,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xbd,0xee,0x02,0x00
.endif
	call set_flash_number
	mov rdi, rbx
	movabs rsi, 627065235424
	lea rdx, [rip + aMoveto]
	mov rcx, r14
	push 2
	pop r8
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rsp + 32]
	vmovsd xmm1, qword ptr [rsp + 88]
	mov rdi, r14
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x37,0xec,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x20,0xec,0x02,0x00
.endif
	call set_flash_number
	vmovsd xmm0, qword ptr [rip + long_2436c8]
	vmovsd xmm1, qword ptr [rsp + 24]
	mov rdi, r12
	vfmadd213sd xmm0, xmm1, qword ptr [rsp + 48]
	call set_flash_number
	mov rdi, rbx
	movabs rsi, 627065235424
	lea rdx, [rip + aLineto]
	mov rcx, r14
	push 2
	pop r15
	mov r8d, r15d
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rsp + 88]
	vmovsd xmm1, qword ptr [rsp + 32]
	mov rdi, r14
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x12,0xe9,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0xfb,0xe8,0x02,0x00
.endif
	vmovapd xmm0, xmm1
	call set_flash_number
	vmovsd xmm0, qword ptr [rsp + 24]
	vmovsd xmm1, qword ptr [rsp + 48]
	mov rdi, r12
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0xd9,0xf0,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0xc2,0xf0,0x02,0x00
.endif
	call set_flash_number
	mov rdi, rbx
	movabs rsi, 627065235424
	lea rdx, [rip + aLineto]
	mov rcx, r14
	mov r8d, r15d
	call invoke_flash_method
.L214303:
	lea r14, [rip + aLinestyle]
	mov rdi, rbx
	movabs rsi, 627065235424
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r14
	call invoke_flash_method
	mov rbx, r13
	mov r15d, dword ptr [rsp + 144]
	mov r13, qword ptr [rsp + 72]
	lea r12, [rsp + 888]
.L21433c:
	vmovsd xmm0, qword ptr [rsp]
	inc r13d
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rsp], xmm0
	jmp .L213f9c
.L214356:
	mov r14, r15
.L214359:
	push 37
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rip + long_2437b8]
	mov dword ptr [rsp + 208], eax
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 72], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vaddsd xmm0, xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp]
	vsubsd xmm0, xmm1, xmm0
	vsubsd xmm0, xmm0, qword ptr [rsp + 72]
	vmovsd qword ptr [rsp + 88], xmm0
	vmovsd xmm0, qword ptr [rip + long_243560]
	call scale_to_screen_pixels
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0xf9,0xf2,0x02,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0xe2,0xf2,0x02,0x00
.endif
	vmovapd xmmword ptr [rsp + 144], xmm0
	mov eax, r12d
	lea r15, [rsp + 688]
	lea r13, [rsp + 400]
	sar eax, 31
	andn ebx, eax, r12d
	xor r12d, r12d
	vxorpd xmm1, xmm0, xmm1
	vaddsd xmm0, xmm0, xmm0
	vmovapd xmmword ptr [rsp + 288], xmm1
	vmovsd qword ptr [rsp + 200], xmm0
	vxorpd xmm0, xmm0, xmm0
	vmovsd qword ptr [rsp], xmm0
.L214411:
	cmp ebx, r12d
	je .L213f40
	vmovsd xmm0, qword ptr [rip + menu_first_row_position]
	mov edi, r12d
	vmovsd qword ptr [rsp + 48], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	vmovsd qword ptr [rsp + 32], xmm0
	call get_style_offset
	vmovsd xmm1, qword ptr [rip + list_scroll_animation_offset]
	vmovsd qword ptr [rsp + 96], xmm0
	mov rdx, r15
	mov rcx, r13
	vmovsd qword ptr [rsp + 24], xmm1
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + menu_scroll_top_index]
	add esi, r12d
	call get_menu_row
	test eax, eax
	je .L214566
	cmp byte ptr [rsp + 688], 1
	jne .L214566
	vmovsd xmm1, qword ptr [rsp + 32]
	vmovsd xmm0, qword ptr [rsp + 48]
	vmovsd xmm2, qword ptr [rsp + 88]
	vmovapd xmm3, xmmword ptr [rsp + 288]
	vmovsd xmm4, qword ptr [rsp + 200]
	vmovsd xmm6, qword ptr [rsp + 72]
	mov r13, qword ptr [rsp + 80]
	mov r15d, ebx
	mov rsi, r14
	mov rbx, r14
	mov r14d, dword ptr [rsp + 208]
	vxorpd xmm5, xmm5, xmm5
	vfmadd231sd xmm0, xmm1, qword ptr [rsp]
	vmulsd xmm1, xmm1, qword ptr [rip + long_2436a0]
	mov rdi, r13
	mov edx, r14d
	vsubsd xmm0, xmm0, qword ptr [rsp + 96]
	vaddsd xmm0, xmm0, qword ptr [rsp + 24]
	vaddsd xmm1, xmm1, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rsp + 32], xmm1
	push 1
	pop rcx
	call draw_quad
	vmovsd xmm0, qword ptr [rip + long_242d78]
	mov edi, r14d
	mov esi, 666160
	mov r14, rbx
	mov ebx, r15d
	call blend_colors
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rsp + 32]
	vmovsd xmm2, qword ptr [rsp + 88]
	vmovapd xmm4, xmmword ptr [rsp + 144]
	vmovsd xmm6, qword ptr [rsp + 72]
	mov rdi, r13
	lea r13, [rsp + 400]
	lea r15, [rsp + 688]
	vxorpd xmm3, xmm3, xmm3
	vxorpd xmm5, xmm5, xmm5
	mov rsi, r14
	mov edx, eax
	push 1
	pop rcx
	call draw_quad
.L214566:
	vmovsd xmm0, qword ptr [rsp]
	inc r12d
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rsp], xmm0
	jmp .L214411
.L214580:
	mov eax, dword ptr [rsp + 172]
	cmp eax, 1
	je .L214631
	cmp eax, 14
	je .L2145c8
	cmp eax, 54
	je .L21461e
	cmp eax, 52
	jne .L213f40
	mov rdi, qword ptr [rsp + 80]
	movabs rsi, 627065235424
	mov rdx, qword ptr [rsp + 184]
	call draw_side_scroll_indicator
	jmp .L213f40
.L2145c8:
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	mov edi, r12d
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rsp + 48], xmm0
	call get_row_top_position
	vmovapd xmm3, xmm0
	vmovsd xmm0, qword ptr [rsp]
	vmovsd xmm1, qword ptr [rsp + 32]
	vmovsd xmm2, qword ptr [rsp + 48]
	mov rdi, rbx
	mov rsi, r15
	call draw_divider_lines
	jmp .L213f40
.L21461e:
	mov rdi, rbx
	mov rsi, r15
	mov edx, r12d
	call draw_alternate_side_panel
	jmp .L213f40
.L214631:
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	mov edi, r12d
	vmovsd qword ptr [rsp], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rsp + 48], xmm0
	call get_row_top_position
	vmovapd xmm3, xmm0
	vmovsd xmm0, qword ptr [rsp]
	vmovsd xmm1, qword ptr [rsp + 32]
	vmovsd xmm2, qword ptr [rsp + 48]
	mov rdi, rbx
	mov rsi, r15
	call draw_side_bars
	jmp .L213f40
	.size draw_header_and_frame, . - draw_header_and_frame
.endif

// Draws the header artwork of specific theme kinds.
.ifndef FROM_C_draw_theme_header_art
	.section .text.draw_theme_header_art,"ax",@progbits
	.globl draw_theme_header_art
	.type draw_theme_header_art,@function
draw_theme_header_art:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 608
	mov r14, rdi
	mov edi, ecx
	mov r12d, edx
	mov r13, rsi
	movabs rbx, 627065227408
	call get_row_top_position
	vmovsd qword ptr [rsp + 128], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rsp + 208], xmm0
	vmovups xmm0, xmmword ptr [rip + screen_stage_width]
	vmovaps xmmword ptr [rsp + 112], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rsp + 64], xmm0
	push 14
	pop r15
	mov edi, r15d
	call get_theme_opacity
	mov edi, r15d
	vmovsd qword ptr [rsp + 24], xmm0
	mov r15, rbx
	call get_shifted_accent_color
	mov ebx, eax
	push 15
	pop rdi
	call get_shifted_accent_color
	mov dword ptr [rsp + 88], eax
	cmp dword ptr [r15 - 8], 0
	je .L214cc0
	xor edi, edi
	call is_theme_effect_enabled
	vmovsd xmm1, qword ptr [rsp + 24]
	test eax, eax
	vxorpd xmm0, xmm0, xmm0
	sete al
	vucomisd xmm1, xmm0
	seta cl
	and cl, al
	mov dword ptr [rsp + 140], ecx
	jmp .L214ccb
.L214cc0:
	mov dword ptr [rsp + 140], 0
.L214ccb:
	mov dword ptr [rsp + 60], ebx
	vmovapd xmm0, xmmword ptr [rsp + 112]
	mov qword ptr [rsp + 200], r12
	cmp r12d, 57
	jne .L215309
	vmovsd xmm1, qword ptr [rsp + 208]
	vmovsd xmm2, qword ptr [rip + menu_row_height]
	vmovsd xmm3, qword ptr [rip + menu_stage_scale]
	vaddsd xmm0, xmm0, xmm1
	vmulsd xmm1, xmm1, qword ptr [rip + long_2431d0]
	vmovsd qword ptr [rsp + 16], xmm0
	vmulsd xmm0, xmm2, qword ptr [rip + long_2437a0]
	vmovsd qword ptr [rsp + 32], xmm2
	vmovsd qword ptr [rsp + 144], xmm1
	vminsd xmm0, xmm1, xmm0
	vmulsd xmm1, xmm3, qword ptr [rip + long_2436a0]
	vmovsd qword ptr [rsp + 96], xmm0
	vmovsd qword ptr [rsp + 224], xmm3
	vmovsd qword ptr [rsp + 176], xmm1
	push 12
	pop rdi
	call get_shifted_accent_color
	cmp byte ptr [rsp + 140], 0
	mov r12d, eax
	je .L214f72
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	vmovapd xmm2, xmmword ptr [rsp + 112]
	vmovsd xmm5, qword ptr [rsp + 208]
	vmovsd xmm4, qword ptr [rsp + 16]
	vmovsd xmm1, qword ptr [rsp + 96]
	vmovsd xmm3, qword ptr [rsp + 64]
	lea rcx, [rsp + 272]
	vfmadd213sd xmm0, xmm5, xmm2
	vmovsd qword ptr [rcx], xmm0
	vsubsd xmm0, xmm4, xmm1
	vmovsd qword ptr [rcx + 8], xmm3
	vmovsd qword ptr [rcx + 16], xmm0
	vaddsd xmm0, xmm3, xmm1
	vmovsd xmm1, qword ptr [rip + menu_header_long_242970]
	vmovsd qword ptr [rcx + 24], xmm3
	vmovsd qword ptr [rcx + 32], xmm4
	vmovsd qword ptr [rcx + 40], xmm0
	vaddsd xmm0, xmm3, qword ptr [rsp + 32]
	vmovsd qword ptr [rcx + 48], xmm4
	vfmadd213sd xmm1, xmm5, xmm2
	vmovsd qword ptr [rcx + 56], xmm0
	vmovsd qword ptr [rcx + 64], xmm1
	vmovsd qword ptr [rcx + 72], xmm0
	vmovsd xmm0, qword ptr [rsp + 24]
	vmulsd xmm0, xmm0, qword ptr [rip + long_244530]
	push 5
	pop r8
	mov edx, dword ptr [rsp + 88]
	mov rdi, r14
	mov rsi, r13
	call fill_polygon
	vmovsd xmm2, qword ptr [rsp + 208]
	vmovsd xmm3, qword ptr [rsp + 32]
	mov rdi, r14
	mov rsi, r13
	mov edx, r12d
	vmulsd xmm0, xmm2, qword ptr [rip + menu_header_long_242850]
	vmulsd xmm1, xmm3, qword ptr [rip + long_243518]
	vminsd xmm1, xmm0, xmm1
	vmovsd xmm0, qword ptr [rip + menu_header_long_243660]
	vmovsd qword ptr [rsp + 48], xmm1
	vfmadd213sd xmm0, xmm2, qword ptr [rsp + 16]
	vmovsd qword ptr [rsp + 88], xmm0
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	vfmadd213sd xmm0, xmm3, qword ptr [rsp + 64]
	vmovsd qword ptr [rsp + 168], xmm0
	vmulsd xmm0, xmm1, qword ptr [rip + long_243ac0]
	vmovsd xmm1, qword ptr [rsp + 24]
	vmulsd xmm1, xmm1, qword ptr [rip + long_2439a0]
	call set_line_style
	vmovsd xmm1, qword ptr [rip + long_2436a0]
	vmovsd xmm2, qword ptr [rsp + 48]
	vxorpd xmm4, xmm4, xmm4
	mov rdi, r14
	mov rsi, r13
	vmovapd xmm0, xmm1
	vfnmadd213sd xmm0, xmm2, qword ptr [rsp + 88]
	vfnmadd213sd xmm1, xmm2, qword ptr [rsp + 168]
	vmovapd xmm3, xmm2
	call add_round_rect_to_shape
	vmovsd xmm0, qword ptr [rsp + 48]
	vmovsd xmm1, qword ptr [rsp + 24]
	mov rdi, r14
	mov rsi, r13
	mov edx, r12d
	vmulsd xmm0, xmm0, qword ptr [rip + menu_header_long_243f80]
	call set_line_style
	vmovsd xmm1, qword ptr [rip + long_2440a0]
	vmovsd xmm2, qword ptr [rsp + 48]
	mov rdi, r14
	mov rsi, r13
	vmovapd xmm0, xmm1
	vfnmadd213sd xmm0, xmm2, qword ptr [rsp + 88]
	vfnmadd213sd xmm1, xmm2, qword ptr [rsp + 168]
	vmulsd xmm2, xmm2, qword ptr [rip + menu_header_long_243b08]
	call add_circle_to_shape
	vmovsd xmm1, qword ptr [rip + long_242f20]
	vmovsd xmm5, qword ptr [rsp + 48]
	vmovsd xmm4, qword ptr [rsp + 168]
	vmovsd xmm3, qword ptr [rip + long_244618]
	vmovsd xmm2, qword ptr [rsp + 88]
	mov rdi, r14
	mov rsi, r13
	vmovapd xmm0, xmm1
	vfmadd213sd xmm1, xmm5, xmm4
	vfmadd231sd xmm4, xmm5, xmm3
	vfmadd213sd xmm0, xmm5, xmm2
	vfmadd231sd xmm2, xmm5, xmm3
	vmovapd xmm3, xmm4
	call draw_line
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r14
	mov rsi, r13
	xor edx, edx
	call set_line_style
.L214f72:
	vmovsd xmm0, qword ptr [rsp + 224]
	vaddsd xmm1, xmm0, qword ptr [rsp + 128]
	vmovsd xmm0, qword ptr [rsp + 144]
	vminsd xmm2, xmm0, qword ptr [rsp + 176]
	cmp dword ptr [rip + menu_page_number], 0
	vmovsd qword ptr [rsp + 88], xmm1
	vmovsd qword ptr [rsp + 48], xmm2
	jne .L2150db
	cmp dword ptr [rip + is_theme_header_art_shown], 0
	je .L2150db
	vmovsd xmm0, qword ptr [rip + long_2439b0]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rsp + 112]
	vmovsd xmm1, qword ptr [rip + long_2431f8]
	vmovsd qword ptr [rsp + 224], xmm0
	vmovsd xmm0, qword ptr [rip + menu_header_height]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x47,0x66,0x0b,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0xe0,0x61,0x0b,0x00
.endif
	vmulsd xmm0, xmm0, qword ptr [rip + long_244450]
	vmovsd qword ptr [rsp + 144], xmm1
	vmovsd qword ptr [rsp + 176], xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + long_242ba8]
	vmovsd qword ptr [rsp + 168], xmm0
	push 37
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm1, qword ptr [rip + long_243370]
	vmovsd xmm0, qword ptr [rsp + 168]
	mov rdi, r14
	mov rsi, r13
	mov edx, eax
	call set_line_style
	vmovsd xmm0, qword ptr [rsp + 224]
	vmovsd xmm1, qword ptr [rsp + 144]
	vmovsd xmm2, qword ptr [rsp + 176]
	mov rdi, r14
	mov rsi, r13
	call add_circle_to_shape
	vmovsd xmm1, qword ptr [rip + long_244318]
	vmovsd xmm5, qword ptr [rsp + 176]
	vmovsd xmm4, qword ptr [rsp + 144]
	vmovsd xmm3, qword ptr [rip + menu_header_long_2447d8]
	vmovsd xmm2, qword ptr [rsp + 224]
	mov rdi, r14
	mov rsi, r13
	vmovapd xmm0, xmm1
	vfmadd213sd xmm1, xmm5, xmm4
	vfmadd231sd xmm4, xmm5, xmm3
	vfmadd213sd xmm0, xmm5, xmm2
	vfmadd231sd xmm2, xmm5, xmm3
	vmovapd xmm3, xmm4
	call draw_line
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r14
	mov rsi, r13
	xor edx, edx
	call set_line_style
	vmovsd xmm2, qword ptr [rsp + 48]
	vmovsd xmm1, qword ptr [rsp + 88]
.L2150db:
	vmovsd xmm4, qword ptr [rsp + 16]
	vmovsd xmm0, qword ptr [rsp + 96]
	vmovapd xmm5, xmmword ptr [rsp + 112]
	lea r15, [rsp + 272]
	vsubsd xmm3, xmm4, xmm0
	vmovapd xmmword ptr [r15], xmm5
	vmovsd qword ptr [rsp + 224], xmm3
	vmovsd qword ptr [r15 + 16], xmm3
	vmovsd xmm3, qword ptr [rsp + 64]
	vaddsd xmm0, xmm3, xmm0
	vmovsd qword ptr [r15 + 24], xmm3
	vmovsd qword ptr [r15 + 32], xmm4
	vmovsd qword ptr [r15 + 40], xmm0
	vmovsd qword ptr [rsp + 96], xmm0
	vaddsd xmm0, xmm5, xmm2
	vmovsd qword ptr [r15 + 48], xmm4
	vmovsd qword ptr [r15 + 56], xmm1
	vmovsd qword ptr [r15 + 64], xmm0
	vmovsd qword ptr [rsp + 144], xmm0
	vsubsd xmm0, xmm1, xmm2
	vmovsd qword ptr [r15 + 72], xmm1
	vmovsd qword ptr [r15 + 80], xmm5
	vmovsd qword ptr [r15 + 88], xmm0
	vmovsd qword ptr [rsp + 176], xmm0
	vmovsd xmm0, qword ptr [rip + long_2437d0]
	vmovapd xmmword ptr [r15 + 96], xmm5
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp + 24]
	mov edx, dword ptr [rsp + 60]
	mov rdi, r14
	mov rsi, r13
	vmulsd xmm1, xmm1, qword ptr [rip + long_243be0]
	call set_line_style
	push 7
	pop rcx
	mov rdi, r14
	mov rsi, r13
	mov rdx, r15
	call trace_polygon
	vmovsd xmm0, qword ptr [rip + long_2437d0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rip + long_242b98]
	mov rdi, r14
	mov rsi, r13
	mov edx, r12d
	call set_line_style
	vmovsd xmm0, qword ptr [rsp + 64]
	vmovsd xmm2, qword ptr [rsp + 16]
	mov rdi, r14
	mov rsi, r13
	vaddsd xmm1, xmm0, qword ptr [rsp + 32]
	vmovaps xmm0, xmmword ptr [rsp + 112]
	vmovapd xmm3, xmm1
	vmovsd qword ptr [rsp + 32], xmm1
	call draw_line
	vmovsd xmm0, qword ptr [rip + menu_stage_scale]
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jbe .L215234
	vmovsd xmm1, qword ptr [rsp + 128]
	vmovapd xmm0, xmmword ptr [rsp + 112]
	vmovsd xmm2, qword ptr [rsp + 16]
	mov rdi, r14
	mov rsi, r13
	vmovapd xmm3, xmm1
	call draw_line
.L215234:
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp + 24]
	mov ebx, dword ptr [rsp + 60]
	mov rdi, r14
	mov rsi, r13
	mov edx, ebx
	call set_line_style
	vmovsd xmm2, qword ptr [rsp + 208]
	vmovapd xmm0, xmmword ptr [rsp + 112]
	vmovsd xmm1, qword ptr [rsp + 32]
	mov rdi, r14
	mov rsi, r13
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0x99,0x15,0x3c,0xee,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0x99,0x15,0x25,0xee,0x02,0x00
.endif
	vmovaps xmm3, xmm1
	call draw_line
	vmovsd xmm0, qword ptr [rsp + 224]
	vmovsd xmm1, qword ptr [rsp + 64]
	vmovsd xmm2, qword ptr [rsp + 16]
	vmovsd xmm3, qword ptr [rsp + 96]
	mov rdi, r14
	mov rsi, r13
	call draw_line
	vmovsd xmm0, qword ptr [rsp + 48]
	vxorpd xmm1, xmm1, xmm1
	mov r12, qword ptr [rsp + 200]
	vucomisd xmm0, xmm1
	jbe .L2152ec
	vmovapd xmm0, xmmword ptr [rsp + 112]
	vmovsd xmm1, qword ptr [rsp + 176]
	vmovsd xmm2, qword ptr [rsp + 144]
	vmovsd xmm3, qword ptr [rsp + 88]
	mov rdi, r14
	mov rsi, r13
	call draw_line
.L2152ec:
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r14
	mov rsi, r13
	xor edx, edx
	xor r15d, r15d
	call set_line_style
	jmp .L2162f1
.L215309:
	mov eax, r12d
	mov qword ptr [rsp + 16], r13
	and eax, -2
	cmp eax, 58
	jne .L215cf4
	xor eax, eax
	cmp r12d, 58
	vmovsd xmm1, qword ptr [rsp + 24]
	lea rcx, [rip + menu_header_data_241950]
	vmovsd xmm0, qword ptr [rsp + 128]
	sete al
	vmulsd xmm2, xmm1, qword ptr [rip + long_2429e0]
	vaddsd xmm0, xmm0, qword ptr [rip + menu_stage_scale]
	vmulsd xmm1, xmm1, qword ptr [rcx + 8*rax]
	vmovsd qword ptr [rsp + 48], xmm2
	vmovsd qword ptr [rsp + 96], xmm1
	vsubsd xmm0, xmm0, qword ptr [rsp + 64]
	vmovsd qword ptr [rsp + 224], xmm0
	push 3
	pop r15
.L215370:
	test r15d, r15d
	js .L21541e
	vcvtsi2sd xmm0, xmm15, r15d
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd xmm0, qword ptr [rip + long_2439f0]
	call scale_to_screen_pixels
	vmovsd xmm3, qword ptr [rsp + 32]
	vmovsd xmm1, qword ptr [rsp + 96]
	sub r15d, 1
	vmulsd xmm2, xmm0, xmm3
	jb .L2153b5
	vmovsd xmm1, qword ptr [rsp + 48]
	vaddsd xmm0, xmm2, xmm2
	vdivsd xmm1, xmm1, xmm3
.L2153b5:
	mov rdi, r14
	mov rsi, r13
	mov edx, ebx
	vmovsd qword ptr [rsp + 32], xmm2
	call set_line_style
	vmovsd xmm3, qword ptr [rip + long_242ad0]
	vmovapd xmm0, xmmword ptr [rsp + 112]
	vmovsd xmm4, qword ptr [rsp + 32]
	vmovsd xmm1, qword ptr [rsp + 64]
	mov rdi, r14
	mov rsi, r13
	vmovapd xmm2, xmm3
	vsubsd xmm0, xmm0, xmm4
	vsubsd xmm1, xmm1, xmm4
	vfmadd213sd xmm2, xmm4, qword ptr [rsp + 208]
	vfmadd213sd xmm3, xmm4, qword ptr [rsp + 224]
	vaddsd xmm4, xmm4, qword ptr [rip + menu_content_width]
	vaddsd xmm4, xmm4, xmm4
	call add_round_rect_to_shape
	jmp .L215370
.L21541e:
	cmp r12d, 58
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r14
	mov rsi, r13
	sete bl
	xor edx, edx
	call set_line_style
	test byte ptr [rsp + 140], bl
	je .L21583f
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd xmm1, qword ptr [rip + menu_row_height]
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rsp + 96], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rsp + 224], xmm0
	vmovsd qword ptr [rsp + 64], xmm1
	vmulsd xmm0, xmm0, qword ptr [rip + menu_header_long_2445d0]
	vmulsd xmm1, xmm1, qword ptr [rip + long_243408]
	vminsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rsp + 144], xmm0
	push 12
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rsp + 24]
	mov rdi, r14
	mov rsi, r13
	mov edx, eax
	vmulsd xmm0, xmm0, qword ptr [rip + long_2440b0]
	call begin_shape_fill
	push 1
	pop r12
	xor r13d, r13d
	lea r15, [rip + menu_header_data_2c56b0]
	xor ebx, ebx
.L2154d2:
	movzx eax, r13b
	mov cl, 3
	div cl
	cmp r12, 43
	je .L215552
	movzx eax, al
	xor ecx, ecx
	vmovsd xmm2, qword ptr [rip + long_2429a8]
	mov rsi, qword ptr [rsp + 16]
	mov rdi, r14
	lea eax, [rax + 2*rax]
	add al, bl
	movzx eax, byte ptr [r12 + r15 - 1]
	sete cl
	vcvtsi2sd xmm0, xmm15, eax
	vmulsd xmm0, xmm0, qword ptr [rsp + 224]
	movzx eax, byte ptr [r12 + r15]
	vfmadd213sd xmm0, xmm2, qword ptr [rsp + 32]
	vcvtsi2sd xmm1, xmm15, eax
	vmulsd xmm1, xmm1, qword ptr [rsp + 64]
	lea rax, [rip + menu_header_data_241fc0]
	vfmadd213sd xmm1, xmm2, qword ptr [rsp + 96]
	vmovsd xmm2, qword ptr [rsp + 144]
	vmulsd xmm2, xmm2, qword ptr [rax + 8*rcx]
	call add_circle_to_shape
	add r12, 2
	dec bl
	inc r13b
	jmp .L2154d2
.L215552:
	mov r13, qword ptr [rsp + 16]
	lea rdx, [rip + aEndfill]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rsi, r13
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rip + menu_header_long_2448f0]
	vmovsd xmm1, qword ptr [rsp + 32]
	vmovsd xmm2, qword ptr [rsp + 64]
	vmovsd xmm3, qword ptr [rsp + 24]
	mov ebx, dword ptr [rsp + 60]
	mov rdi, r14
	mov rsi, r13
	vfmadd132sd xmm0, xmm1, qword ptr [rsp + 224]
	vmovsd xmm1, qword ptr [rip + menu_header_long_2446c8]
	vfmadd213sd xmm1, xmm2, qword ptr [rsp + 96]
	vmovsd xmm2, qword ptr [rsp + 144]
	mov edx, ebx
	call draw_cloud_shape
	vmovsd xmm0, qword ptr [rip + menu_header_long_242968]
	vmovsd xmm1, qword ptr [rsp + 32]
	vmovsd xmm2, qword ptr [rsp + 64]
	vmovsd xmm3, qword ptr [rsp + 24]
	mov edx, dword ptr [rsp + 88]
	mov rdi, r14
	mov rsi, r13
	vfmadd132sd xmm0, xmm1, qword ptr [rsp + 224]
	vmovsd xmm1, qword ptr [rip + long_243038]
	vfmadd213sd xmm1, xmm2, qword ptr [rsp + 96]
	vmovsd xmm2, qword ptr [rsp + 144]
	vmulsd xmm2, xmm2, qword ptr [rip + long_243b48]
	call draw_cloud_shape
	vmovsd xmm1, qword ptr [rsp + 224]
	vmovsd xmm0, qword ptr [rsp + 32]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x0a,0xef,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xf3,0xee,0x02,0x00
.endif
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd xmm0, qword ptr [rsp + 96]
	vmovsd xmm1, qword ptr [rsp + 64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xcf,0xdc,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xb8,0xdc,0x02,0x00
.endif
	vmovsd qword ptr [rsp + 96], xmm0
	vmovsd xmm0, qword ptr [rsp + 144]
	vmulsd xmm0, xmm0, qword ptr [rip + long_242d78]
	vmovapd xmmword ptr [rsp + 64], xmm0
	push 23
	pop rsi
	mov edi, ebx
	call shift_color_hue_30
	mov r12d, eax
	push 3
	pop rax
	mov ebx, eax
.L215670:
	sub ebx, 1
	jb .L2156b8
	vcvtsi2sd xmm1, xmm15, eax
	vmovsd xmm0, qword ptr [rsp + 48]
	vmovsd xmm2, qword ptr [rip + long_243e48]
	mov rdi, r14
	mov rsi, r13
	mov edx, r12d
	vdivsd xmm0, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa9,0x0d,0xd3,0xdc,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa9,0x0d,0xbc,0xdc,0x02,0x00
.endif
	vmovsd xmm2, qword ptr [rsp + 96]
	vmulsd xmm3, xmm1, qword ptr [rsp + 64]
	vmovsd xmm1, qword ptr [rsp + 32]
	call draw_filled_circle
	mov eax, ebx
	jmp .L215670
.L2156b8:
	vmovsd xmm0, qword ptr [rsp + 24]
	vmovsd xmm1, qword ptr [rsp + 32]
	vmovsd xmm2, qword ptr [rsp + 96]
	vmovaps xmm3, xmmword ptr [rsp + 64]
	mov edx, dword ptr [rsp + 88]
	mov rdi, r14
	mov rsi, r13
	call draw_filled_circle
	vmovapd xmm1, xmmword ptr [rsp + 64]
	vmovsd xmm0, qword ptr [rsp + 96]
	xor ecx, ecx
	vsubsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rsp + 48], xmm0
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0xc1,0xdf,0x02,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0xaa,0xdf,0x02,0x00
.endif
	vxorpd xmm0, xmm1, xmm0
	vmovapd xmmword ptr [rsp + 224], xmm0
	vxorpd xmm0, xmm0, xmm0
	push 16
	pop rax
	mov rbx, qword ptr [rsp + 16]
.L215718:
	test eax, eax
	je .L21583f
	vaddsd xmm1, xmm0, qword ptr [rip + long_243370]
	vmovsd xmm2, qword ptr [rip + long_243220]
	lea r13d, [rax - 1]
	cmp ecx, 8
	lea r15d, [rcx + 1]
	mov edx, r13d
	cmovb eax, ecx
	cmovb edx, r15d
	vmovsd qword ptr [rsp + 96], xmm1
	vmulsd xmm1, xmm0, qword ptr [rsp + 64]
	vfmadd213sd xmm1, xmm2, qword ptr [rsp + 48]
	vmovsd xmm2, qword ptr [rip + long_2435d8]
	vmovapd xmm3, xmm1
	vfmadd231sd xmm3, xmm2, qword ptr [rsp + 224]
	vmovapd xmm2, xmm1
	test ecx, ecx
	je .L21577a
	vmovapd xmm2, xmm3
.L21577a:
	vdivsd xmm0, xmm0, qword ptr [rip + long_244710]
	vmovapd xmm5, xmmword ptr [rsp + 64]
	lea rcx, [rip + menu_header_data_2c56e0]
	vmovsd xmm6, qword ptr [rsp + 32]
	mov esi, dword ptr [rsp + 88]
	mov edi, r12d
	vmulsd xmm3, xmm5, qword ptr [rcx + 8*rax]
	vmulsd xmm4, xmm5, qword ptr [rcx + 8*rdx]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd1,0xb9,0x0d,0x71,0xda,0x02,0x00
.else
	.byte 0xc4,0xe2,0xd1,0xb9,0x0d,0x5a,0xda,0x02,0x00
.endif
	vsubsd xmm5, xmm6, xmm3
	vaddsd xmm3, xmm6, xmm3
	vmovsd qword ptr [rsp + 272], xmm5
	vmovsd qword ptr [rsp + 280], xmm2
	vmovsd qword ptr [rsp + 288], xmm3
	vaddsd xmm5, xmm6, xmm4
	vsubsd xmm3, xmm6, xmm4
	vmovsd qword ptr [rsp + 296], xmm2
	vmovsd qword ptr [rsp + 304], xmm5
	vmovsd qword ptr [rsp + 312], xmm1
	vmovsd qword ptr [rsp + 320], xmm3
	vmovsd qword ptr [rsp + 328], xmm1
	call blend_colors
	vmovsd xmm0, qword ptr [rsp + 24]
	lea rcx, [rsp + 272]
	mov rdi, r14
	mov rsi, rbx
	mov edx, eax
	push 4
	pop r8
	call fill_polygon
	vmovsd xmm0, qword ptr [rsp + 96]
	mov eax, r13d
	mov r13, rbx
	mov ecx, r15d
	jmp .L215718
.L21583f:
	mov r12, qword ptr [rsp + 200]
	cmp r12d, 58
	jne .L215859
	mov ebx, dword ptr [rsp + 60]
	xor r15d, r15d
	jmp .L2162f1
.L215859:
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd xmm2, qword ptr [rip + menu_top_position]
	vmovsd xmm1, qword ptr [rip + screen_stage_height]
	mov rdi, r14
	mov rsi, r13
	vmovsd qword ptr [rsp + 48], xmm0
	vmovsd xmm0, qword ptr [rip + menu_header_height]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x12,0xde,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0xfb,0xdd,0x02,0x00
.endif
	vmulsd xmm0, xmm0, qword ptr [rip + menu_header_long_244320]
	vmovsd qword ptr [rsp + 64], xmm2
	vmovsd qword ptr [rsp + 224], xmm1
	vmulsd xmm1, xmm1, qword ptr [rip + menu_header_long_2441c8]
	vminsd xmm0, xmm0, xmm1
	vmovapd xmmword ptr [rsp + 96], xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + long_2441b0]
	vmovsd xmm1, qword ptr [rsp + 24]
	mov edx, dword ptr [rsp + 88]
	vmulsd xmm1, xmm1, qword ptr [rip + long_2430f8]
	call set_line_style
	vmovsd xmm1, qword ptr [rsp + 64]
	vmovapd xmm2, xmmword ptr [rsp + 96]
	vmovsd xmm3, qword ptr [rip + long_242880]
	lea r12, [rsp + 272]
	vsubsd xmm0, xmm1, xmm2
	vmovsd qword ptr [rsp + 144], xmm0
	vaddsd xmm0, xmm1, xmm2
	vmulsd xmm1, xmm2, qword ptr [rip + long_244318]
	vmovsd qword ptr [rsp + 176], xmm0
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0xa4,0xdd,0x02,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0x8d,0xdd,0x02,0x00
.endif
	vxorpd xmm0, xmm2, xmm0
	vmovapd xmmword ptr [rsp + 560], xmm0
	vmovsd qword ptr [rsp + 168], xmm1
	push 5
	pop r13
	push -1
	pop r15
	mov rbx, qword ptr [rsp + 16]
.L21593f:
	cmp r15d, 2
	jge .L215b55
	test r15d, r15d
	jns .L215961
	movabs rax, 627065227408
	cmp dword ptr [rax], 0
	je .L215b44
.L215961:
	vmovsd xmm4, qword ptr [rip + long_2436a0]
	vmovsd xmm2, qword ptr [rsp + 224]
	vmovapd xmm1, xmmword ptr [rsp + 96]
	mov rdi, r14
	mov rsi, rbx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xb9,0x25,0x61,0xeb,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xb9,0x25,0x4a,0xeb,0x02,0x00
.endif
	vfmadd213sd xmm4, xmm2, qword ptr [rsp + 48]
	vsubsd xmm0, xmm4, xmm1
	vaddsd xmm2, xmm1, xmm4
	vmovsd qword ptr [rsp + 264], xmm0
	vmovsd qword ptr [rsp + 256], xmm2
	vmovsd qword ptr [rsp + 32], xmm3
	vmovsd xmm1, qword ptr [rsp + 144]
	vmovsd xmm3, qword ptr [rsp + 176]
	call draw_line
	vmovsd xmm0, qword ptr [rsp + 264]
	vmovsd xmm1, qword ptr [rsp + 176]
	vmovsd xmm2, qword ptr [rsp + 256]
	vmovsd xmm3, qword ptr [rsp + 144]
	mov rdi, r14
	mov rsi, rbx
	call draw_line
	vmovsd xmm1, qword ptr [rip + long_2436a0]
	vmovsd xmm0, qword ptr [rip + long_242ba8]
	mov rdi, r14
	mov rsi, rbx
	vmovapd xmm2, xmm1
	vfmadd231sd xmm2, xmm0, qword ptr [rsp + 32]
	vmovsd xmm0, qword ptr [rsp + 224]
	vfmadd213sd xmm2, xmm0, qword ptr [rsp + 48]
	vmovapd xmm0, xmm1
	vmovsd qword ptr [rsp + 256], xmm2
	vfmadd132sd xmm0, xmm2, qword ptr [rsp + 560]
	vmovsd xmm1, qword ptr [rsp + 64]
	vmovsd xmm2, qword ptr [rsp + 168]
	call add_circle_to_shape
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	vmovsd xmm1, qword ptr [rsp + 256]
	vmovsd xmm2, qword ptr [rsp + 168]
	mov rdi, r14
	mov rsi, rbx
	vfmadd231sd xmm1, xmm0, qword ptr [rsp + 96]
	vmovapd xmm0, xmm1
	vmovsd xmm1, qword ptr [rsp + 64]
	call add_circle_to_shape
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	vmovsd xmm1, qword ptr [rip + menu_header_long_2430b0]
	vmovapd xmm2, xmmword ptr [rsp + 96]
	vmovsd xmm4, qword ptr [rsp + 64]
	vmovsd xmm3, qword ptr [rsp + 144]
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	mov ecx, r13d
	vfmadd231sd xmm0, xmm1, qword ptr [rsp + 32]
	vmovsd xmm1, qword ptr [rsp + 224]
	vfmadd213sd xmm0, xmm1, qword ptr [rsp + 48]
	vsubsd xmm1, xmm0, xmm2
	vaddsd xmm2, xmm2, xmm0
	vmovsd qword ptr [rsp + 272], xmm1
	vmovsd qword ptr [rsp + 280], xmm4
	vmovsd qword ptr [rsp + 288], xmm0
	vmovsd qword ptr [rsp + 296], xmm3
	vmovsd qword ptr [rsp + 304], xmm2
	vmovsd xmm2, qword ptr [rsp + 176]
	vmovsd qword ptr [rsp + 312], xmm4
	vmovsd qword ptr [rsp + 320], xmm0
	vmovsd qword ptr [rsp + 328], xmm2
	vmovsd qword ptr [rsp + 336], xmm1
	vmovsd qword ptr [rsp + 344], xmm4
	call trace_polygon
	vmovsd xmm3, qword ptr [rsp + 32]
.L215b44:
	vaddsd xmm3, xmm3, qword ptr [rip + long_242ad0]
	add r15d, 2
	jmp .L21593f
.L215b55:
	mov r13, qword ptr [rsp + 16]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r14
	xor edx, edx
	mov rsi, r13
	call set_line_style
	vmovsd xmm1, qword ptr [rip + menu_first_row_position]
	vmovsd xmm0, qword ptr [rsp + 128]
	vxorpd xmm3, xmm3, xmm3
	mov ebx, dword ptr [rsp + 60]
	vsubsd xmm2, xmm0, xmm1
	vucomisd xmm2, xmm3
	jbe .L215be6
	vmovsd xmm4, qword ptr [rip + long_2436a0]
	vmovsd xmm3, qword ptr [rsp + 224]
	mov rdi, r14
	mov rsi, r13
	mov edx, ebx
	vmovapd xmm0, xmm4
	vfmadd213sd xmm0, xmm3, qword ptr [rsp + 48]
	vfmadd231sd xmm1, xmm2, xmm4
	vmulsd xmm3, xmm3, qword ptr [rip + menu_header_long_2443a0]
	vmulsd xmm2, xmm2, qword ptr [rip + menu_header_long_243318]
	vminsd xmm2, xmm3, xmm2
	vmovsd xmm3, qword ptr [rsp + 24]
	vmulsd xmm3, xmm3, qword ptr [rip + menu_header_long_243d68]
	call draw_emblem_polygons
	vxorpd xmm3, xmm3, xmm3
.L215be6:
	vmovsd xmm0, qword ptr [rip + menu_stage_scale]
	mov r12, qword ptr [rsp + 200]
	movabs r15, 627065227408
	vucomisd xmm0, xmm3
	jbe .L215cf4
	push 1
	pop rdi
	call is_theme_effect_enabled
	test eax, eax
	jne .L215cf4
	vmovsd xmm0, qword ptr [rsp + 24]
	vmovsd xmm1, qword ptr [rip + menu_header_long_2441d0]
	vmulsd xmm0, xmm0, qword ptr [rip + long_243be0]
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd xmm0, qword ptr [rsp + 224]
	vfmadd213sd xmm1, xmm0, qword ptr [rsp + 48]
	vmulsd xmm0, xmm0, qword ptr [rip + menu_header_long_242f80]
	vmovsd qword ptr [rsp + 96], xmm1
	vmovsd qword ptr [rsp + 64], xmm0
	vmovsd xmm0, qword ptr [rip + long_2437d0]
	call scale_to_screen_pixels
	vmovapd xmm4, xmm0
	vmovsd xmm0, qword ptr [rsp + 32]
	vmovsd xmm1, qword ptr [rsp + 96]
	vmovsd xmm2, qword ptr [rsp + 128]
	vmovsd xmm3, qword ptr [rsp + 64]
	mov rdi, r14
	mov rsi, r13
	mov edx, ebx
	call draw_filled_rect
	vmovsd xmm0, qword ptr [rsp + 224]
	vaddsd xmm0, xmm0, qword ptr [rsp + 48]
	vmovsd qword ptr [rsp + 32], xmm0
	vmovsd xmm0, qword ptr [rip + long_243b80]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp + 32]
	vmovsd xmm2, qword ptr [rip + menu_stage_scale]
	vmovsd xmm3, qword ptr [rsp + 24]
	mov rdi, r14
	mov rsi, r13
	mov edx, ebx
	vsubsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + menu_header_long_242b60]
	vfmadd213sd xmm1, xmm2, qword ptr [rsp + 128]
	vmulsd xmm2, xmm2, qword ptr [rip + menu_header_long_243540]
	call draw_emblem_polygons
.L215cf4:
	cmp r12d, 60
	jne .L215f0d
	call is_plain_header_color
	test eax, eax
	je .L215e98
	vmovsd xmm1, qword ptr [rip + screen_stage_height]
	vmovsd xmm0, qword ptr [rip + menu_row_height]
	vunpcklpd xmm2, xmm1, xmm0
	vmulpd xmm2, xmm2, xmmword ptr [rip + menu_header_block_241490]
	vdivpd xmm2, xmm2, xmmword ptr [rip + menu_header_block_241d80]
	vshufpd xmm3, xmm2, xmm2, 1
	vminsd xmm2, xmm2, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0x3f,0xcd,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0x28,0xcd,0x02,0x00
.endif
	vmovsd xmm3, qword ptr [rip + long_2436a0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x1d,0xd6,0x58,0x0b,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x1d,0x6f,0x54,0x0b,0x00
.endif
	vmovsd xmm1, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rsp + 64], xmm3
	cmp dword ptr [r15 - 4], 0
	je .L215d71
	vmovsd xmm3, qword ptr [rip + long_242700]
	jmp .L215d86
.L215d71:
	xor eax, eax
	cmp dword ptr [r15], 0
	lea rcx, [rip + menu_header_data_240c10]
	sete al
	vmovsd xmm3, qword ptr [rcx + 8*rax]
.L215d86:
	push 1
	pop r12
	vfmadd213sd xmm3, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xb9,0x1d,0x48,0xe7,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xb9,0x1d,0x31,0xe7,0x02,0x00
.endif
	vmovsd qword ptr [rsp + 32], xmm2
	vmovsd qword ptr [rsp + 96], xmm3
	push 12
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, r14
	mov rsi, r13
	mov edx, eax
	call begin_shape_fill
	xor r13d, r13d
	lea r15, [rip + menu_header_data_2c5730]
	lea rbx, [rsp + 272]
.L215dd3:
	cmp r13, 10
	je .L215e70
	imul rcx, r13, 28
	vmovsd xmm1, qword ptr [rsp + 32]
	vmovsd xmm2, qword ptr [rsp + 64]
	vmovsd xmm3, qword ptr [rsp + 96]
	mov rdi, r12
	xor r8d, r8d
	movsx rdx, byte ptr [rcx + r15]
	lea rax, [r15 + rcx]
	lea ecx, [rdx + 1]
	mov esi, ecx
	sar esi, 31
	andn esi, esi, ecx
.L215e0f:
	cmp rsi, r8
	je .L215e58
	cmp rdx, r8
	mov r9, rdi
	cmove r9, r12
	inc r8
	movsx r10d, byte ptr [rax + r9]
	movsx r9d, byte ptr [rax + r9 + 1]
	vcvtsi2sd xmm0, xmm15, r10d
	vfmadd213sd xmm0, xmm1, xmm2
	vmovsd qword ptr [rsp + 8*rdi + 264], xmm0
	vcvtsi2sd xmm0, xmm15, r9d
	vfmadd213sd xmm0, xmm1, xmm3
	vmovsd qword ptr [rsp + 8*rdi + 272], xmm0
	add rdi, 2
	jmp .L215e0f
.L215e58:
	mov rsi, qword ptr [rsp + 16]
	mov rdi, r14
	mov rdx, rbx
	call trace_polygon
	inc r13
	jmp .L215dd3
.L215e70:
	mov r13, qword ptr [rsp + 16]
	lea rdx, [rip + aEndfill]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rsi, r13
	call invoke_flash_method
	mov ebx, dword ptr [rsp + 60]
	mov r12, qword ptr [rsp + 200]
.L215e98:
	vmovsd xmm0, qword ptr [rip + menu_first_row_position]
	vmovsd xmm1, qword ptr [rsp + 128]
	vmovapd xmm4, xmmword ptr [rsp + 112]
	vucomisd xmm1, xmm0
	jbe .L215f0d
	vmovsd xmm3, qword ptr [rsp + 128]
	vmovsd xmm2, qword ptr [rip + long_2436a0]
	vmovsd xmm5, qword ptr [rsp + 208]
	mov edx, dword ptr [rsp + 88]
	mov rdi, r14
	mov rsi, r13
	vaddsd xmm1, xmm3, xmm0
	vsubsd xmm0, xmm3, xmm0
	vfmadd231sd xmm4, xmm5, xmm2
	vmulsd xmm1, xmm1, xmm2
	vminsd xmm0, xmm5, xmm0
	vmulsd xmm2, xmm0, qword ptr [rip + menu_header_long_244388]
	vmovsd xmm0, qword ptr [rsp + 24]
	vmulsd xmm3, xmm0, qword ptr [rip + long_242d68]
	vmovapd xmm0, xmm4
	call draw_emblem_polygons
.L215f0d:
	mov eax, dword ptr [rsp + 140]
	cmp r12d, 61
	sete r15b
	and al, r15b
	cmp al, 1
	jne .L2162f1
	movabs rax, 627065227408
	mov r15b, 1
	cmp dword ptr [rax], 0
	je .L2162f1
	push 3
	pop r15
	vmovsd xmm0, qword ptr [rip + menu_row_height]
	vmovsd xmm1, qword ptr [rip + screen_stage_height]
	vmovapd xmm3, xmmword ptr [rip + menu_header_block_241e70]
	mov edi, ebx
	vunpcklpd xmm2, xmm1, xmm0
	vunpcklpd xmm0, xmm0, xmm1
	vdivpd xmm0, xmm0, xmmword ptr [rip + menu_header_block_241770]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa8,0x1d,0xb4,0x56,0x0b,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa8,0x1d,0x4d,0x52,0x0b,0x00
.endif
	vmovapd xmmword ptr [rsp + 112], xmm3
	vshufpd xmm1, xmm0, xmm0, 1
	vminsd xmm0, xmm0, xmm1
	vmovapd xmmword ptr [rsp + 32], xmm0
	vmovsd xmm0, qword ptr [rip + long_2440b0]
	mov esi, dword ptr [rsp + 88]
	call blend_colors
	vmovsd xmm0, qword ptr [rsp + 24]
	mov r12d, eax
	vmulsd xmm1, xmm0, qword ptr [rip + long_242cb0]
	vmovsd qword ptr [rsp + 64], xmm1
	vpermilpd xmm1, xmmword ptr [rsp + 112], 1
	vmovapd xmmword ptr [rsp + 176], xmm1
	vmovapd xmm2, xmmword ptr [rsp + 32]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0xff,0xca,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0xe8,0xca,0x02,0x00
.endif
	vmovapd xmmword ptr [rsp + 208], xmm1
	push 7
	pop r13
	mov ebx, r15d
.L215fe1:
	sub ebx, 1
	jb .L216040
	vcvtsi2sd xmm1, xmm15, r15d
	vmovsd xmm0, qword ptr [rsp + 64]
	vmovsd xmm4, qword ptr [rip + long_243370]
	vmovapd xmm2, xmmword ptr [rsp + 208]
	mov rsi, qword ptr [rsp + 16]
	mov rdi, r14
	mov edx, r12d
	lea rcx, [rip + menu_header_data_2c58b0]
	mov r8d, r13d
	vdivsd xmm0, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd9,0x99,0x0d,0xd4,0xe2,0x02,0x00
.else
	.byte 0xc4,0xe2,0xd9,0x99,0x0d,0xbd,0xe2,0x02,0x00
.endif
	vmulsd xmm3, xmm1, qword ptr [rsp + 32]
	vmovapd xmm1, xmmword ptr [rsp + 112]
	call fill_table_polygon
	vmovsd xmm0, qword ptr [rsp + 24]
	mov r15d, ebx
	jmp .L215fe1
.L216040:
	lea rcx, [rip + menu_header_data_2c58b0]
	push 7
	pop r8
	vmovaps xmm1, xmmword ptr [rsp + 112]
	vmovaps xmm2, xmmword ptr [rsp + 176]
	vmovaps xmm3, xmmword ptr [rsp + 32]
	vmovsd xmm4, qword ptr [rip + long_243370]
	mov rsi, qword ptr [rsp + 16]
	mov rdi, r14
	mov edx, r12d
	call fill_table_polygon
	vmovsd xmm0, qword ptr [rip + long_242d80]
	vmovapd xmm2, xmmword ptr [rsp + 32]
	vmovsd xmm1, qword ptr [rip + long_244818]
	vfmadd213sd xmm0, xmm2, qword ptr [rsp + 176]
	vfmadd213sd xmm1, xmm2, xmm0
	vmovsd qword ptr [rsp + 96], xmm0
	vbroadcastsd ymm0, xmm2
	vmovsd qword ptr [rsp + 48], xmm1
	vmovapd ymmword ptr [rsp + 224], ymm0
	vxorpd xmm0, xmm0, xmm0
	push 8
	pop r15
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0xf9,0xd5,0x02,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0xe2,0xd5,0x02,0x00
.endif
	vmovaps xmmword ptr [rsp + 144], xmm1
	push 4
	pop r13
	mov rbx, qword ptr [rsp + 16]
.L2160d9:
	sub r15d, 1
	jb .L21628b
	vmulsd xmm2, xmm0, qword ptr [rip + long_243220]
	vmovsd qword ptr [rsp + 64], xmm0
	vmovsd xmm0, qword ptr [rip + long_2426b0]
	vmovsd xmm1, qword ptr [rip + long_242e28]
	mov esi, r12d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa9,0x05,0x63,0xd4,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa9,0x05,0x4c,0xd4,0x02,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa9,0x0d,0x3a,0xcd,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa9,0x0d,0x23,0xcd,0x02,0x00
.endif
	vxorpd xmm3, xmm0, xmmword ptr [rsp + 144]
	vmovsd qword ptr [rsp + 208], xmm2
	vmovapd xmm0, xmm2
	vmovapd xmm5, xmmword ptr [rsp + 32]
	mov edi, dword ptr [rsp + 60]
	vunpcklpd xmm4, xmm3, xmm1
	vmovapd ymm3, ymmword ptr [rsp + 224]
	vfmadd213pd xmm4, xmm3, xmmword ptr [rsp + 112]
	vinsertf128 ymm1, ymm4, xmm4, 1
	vmovapd xmm2, xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd1,0xb9,0x15,0x83,0xdd,0x02,0x00
.else
	.byte 0xc4,0xe2,0xd1,0xb9,0x15,0x6c,0xdd,0x02,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe5,0xb8,0x0d,0xda,0xf1,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe5,0xb8,0x0d,0xc3,0xf1,0x02,0x00
.endif
	vmovapd xmmword ptr [rsp + 272], xmm4
	vmovsd qword ptr [rsp + 288], xmm2
	vmovhpd qword ptr [rsp + 296], xmm4
	vmovupd ymmword ptr [rsp + 304], ymm1
	vzeroupper
	call blend_colors
	vmovsd xmm0, qword ptr [rsp + 24]
	mov rdi, r14
	mov rsi, rbx
	mov edx, eax
	lea rcx, [rsp + 272]
	mov r8d, r13d
	call fill_polygon
	vmovsd xmm4, qword ptr [rip + menu_header_long_242848]
	vmovsd xmm0, qword ptr [rsp + 208]
	vmovapd xmm3, xmmword ptr [rsp + 32]
	vmovsd xmm2, qword ptr [rsp + 96]
	mov esi, dword ptr [rsp + 88]
	mov edi, r12d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x25,0x43,0xd8,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x25,0x2c,0xd8,0x02,0x00
.endif
	vfmadd213sd xmm4, xmm3, qword ptr [rsp + 112]
	vmovapd xmm1, xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0xb7,0xce,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0xa0,0xce,0x02,0x00
.endif
	vmovsd qword ptr [rsp + 496], xmm4
	vmovsd qword ptr [rsp + 504], xmm2
	vmovsd qword ptr [rsp + 512], xmm1
	vmovapd xmm1, xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0x0f,0xda,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xb9,0x0d,0xf8,0xd9,0x02,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xb9,0x25,0x0e,0xd8,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xb9,0x25,0xf7,0xd7,0x02,0x00
.endif
	vmovsd qword ptr [rsp + 520], xmm2
	vmovsd xmm2, qword ptr [rsp + 48]
	vmovsd qword ptr [rsp + 528], xmm1
	vmovsd qword ptr [rsp + 536], xmm2
	vmovsd qword ptr [rsp + 544], xmm4
	vmovsd qword ptr [rsp + 552], xmm2
	call blend_colors
	vmovsd xmm0, qword ptr [rsp + 24]
	mov rdi, r14
	mov rsi, rbx
	mov edx, eax
	lea rcx, [rsp + 496]
	mov r8d, r13d
	call fill_polygon
	vmovsd xmm0, qword ptr [rsp + 64]
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	jmp .L2160d9
.L21628b:
	vmovsd xmm0, qword ptr [rip + long_244318]
	mov esi, dword ptr [rsp + 88]
	mov edi, r12d
	vzeroupper
	call blend_colors
	vmovsd xmm4, qword ptr [rip + long_243370]
	lea rcx, [rip + menu_header_data_2c58f0]
	push 4
	pop r8
	vmovsd xmm0, qword ptr [rsp + 24]
	vmovaps xmm1, xmmword ptr [rsp + 112]
	vmovaps xmm2, xmmword ptr [rsp + 176]
	vmovaps xmm3, xmmword ptr [rsp + 32]
	mov r13, qword ptr [rsp + 16]
	mov rdi, r14
	mov edx, eax
	mov rsi, r13
	call fill_table_polygon
	mov ebx, dword ptr [rsp + 60]
	mov r12, qword ptr [rsp + 200]
	mov r15b, 1
.L2162f1:
	movabs rax, 627065227408
	cmp dword ptr [rax], 0
	je .L216769
	lea eax, [r12 - 57]
	cmp eax, 1
	ja .L2164c6
	push 1
	pop rdi
	call is_theme_effect_enabled
	test eax, eax
	jne .L2164c6
	mov dword ptr [rsp + 96], r15d
	vmovsd xmm0, qword ptr [rip + menu_stage_scale]
	vmovsd xmm1, qword ptr [rip + long_2436a0]
	vmovsd xmm3, qword ptr [rip + screen_stage_height]
	xor eax, eax
	cmp r12d, 57
	lea rcx, [rip + menu_header_data_2419e0]
	vmovsd xmm2, qword ptr [rsp + 128]
	sete al
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x1d,0xc7,0x52,0x0b,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x1d,0x60,0x4e,0x0b,0x00
.endif
	shl eax, 3
	vfmadd231sd xmm2, xmm0, xmm1
	vmulsd xmm0, xmm0, qword ptr [rip + long_2437a0]
	vmulsd xmm1, xmm0, qword ptr [rax + rcx]
	lea rcx, [rip + menu_header_data_2424b0]
	vmovsd qword ptr [rsp + 32], xmm2
	vmovsd qword ptr [rsp + 24], xmm3
	vmovsd qword ptr [rsp + 16], xmm1
	vmovsd qword ptr [rsp + 112], xmm0
	vmulsd xmm0, xmm0, qword ptr [rax + rcx]
	vmovsd qword ptr [rsp + 64], xmm0
	push 22
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm1, qword ptr [rip + long_243440]
	vmovsd xmm0, qword ptr [rsp + 64]
	mov rdi, r14
	mov rsi, r13
	mov edx, eax
	call set_line_style
	vmovsd xmm1, qword ptr [rsp + 24]
	vmovsd xmm2, qword ptr [rsp + 16]
	vsubsd xmm0, xmm1, xmm2
	vaddsd xmm2, xmm2, xmm1
	vmovsd qword ptr [rsp + 64], xmm0
	vmovsd qword ptr [rsp + 208], xmm2
	push -1
	pop rbx
	vmovsd xmm1, qword ptr [rip + long_242880]
	lea r15, [rsp + 272]
	push 3
	pop r12
.L2163fd:
	cmp ebx, 1
	jg .L2164a0
	vmovsd xmm2, qword ptr [rsp + 32]
	vmulsd xmm4, xmm1, qword ptr [rsp + 112]
	vmovsd xmm0, qword ptr [rsp + 64]
	vmovsd qword ptr [rsp + 16], xmm1
	mov rdi, r14
	mov rsi, r13
	mov rdx, r15
	mov ecx, r12d
	vmovsd xmm3, qword ptr [rsp + 24]
	vmovapd xmm1, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd9,0xb9,0x0d,0x63,0xd3,0x02,0x00
.else
	.byte 0xc4,0xe2,0xd9,0xb9,0x0d,0x4c,0xd3,0x02,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0x99,0x25,0x8a,0xcf,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe9,0x99,0x25,0x73,0xcf,0x02,0x00
.endif
	vmovsd xmm2, qword ptr [rsp + 208]
	vmovsd qword ptr [rsp + 272], xmm0
	vmovsd qword ptr [rsp + 280], xmm1
	vmovsd qword ptr [rsp + 288], xmm3
	vmovsd qword ptr [rsp + 296], xmm4
	vmovsd qword ptr [rsp + 304], xmm2
	vmovsd qword ptr [rsp + 312], xmm1
	call trace_polygon
	vmovsd xmm1, qword ptr [rsp + 16]
	add ebx, 2
	vaddsd xmm1, xmm1, qword ptr [rip + long_242ad0]
	jmp .L2163fd
.L2164a0:
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r14
	mov rsi, r13
	xor edx, edx
	call set_line_style
	mov ebx, dword ptr [rsp + 60]
	mov r12, qword ptr [rsp + 200]
	mov r15d, dword ptr [rsp + 96]
.L2164c6:
	or r12d, 4
	cmp r12d, 61
	jne .L216769
	vmovsd xmm0, qword ptr [rsp + 128]
	vaddsd xmm0, xmm0, qword ptr [rip + menu_stage_scale]
	vmovsd qword ptr [rsp + 16], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rsp + 112], xmm0
	vmovsd xmm0, qword ptr [rip + long_2438d8]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rsp + 16]
	vmovsd qword ptr [rsp + 16], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rsp + 64], xmm0
	vmovsd xmm0, qword ptr [rip + long_243b40]
	call scale_to_screen_pixels
	vmovsd qword ptr [rsp + 32], xmm0
	mov r12d, r15d
	push 27
	pop r15
	mov edi, r15d
	call get_theme_opacity
	mov edi, r15d
	vmovsd qword ptr [rsp + 24], xmm0
	mov r15d, r12d
	call get_shifted_accent_color
	test r15b, r15b
	jne .L216564
	vmovsd xmm4, qword ptr [rsp + 32]
	vxorpd xmm5, xmm5, xmm5
	jmp .L216572
.L216564:
	vmovsd xmm4, qword ptr [rsp + 32]
	vmulsd xmm5, xmm4, qword ptr [rip + long_243280]
.L216572:
	vmovsd xmm0, qword ptr [rsp + 24]
	vmovsd xmm1, qword ptr [rsp + 112]
	vmovsd xmm2, qword ptr [rsp + 16]
	vmovsd xmm3, qword ptr [rsp + 64]
	mov rdi, r14
	mov rsi, r13
	mov edx, eax
	call draw_filled_round_rect
	test r15b, r15b
	je .L216778
	vmovsd xmm0, qword ptr [rip + long_243900]
	call scale_to_screen_pixels
	vaddsd xmm9, xmm0, qword ptr [rsp + 112]
	vmovsd xmm0, qword ptr [rsp + 32]
	vmovsd xmm6, qword ptr [rsp + 16]
	vmovsd xmm1, qword ptr [rip + long_242938]
	vmovsd xmm4, qword ptr [rip + menu_header_long_243e68]
	vmovsd xmm3, qword ptr [rip + long_2444a0]
	vmovsd xmm10, qword ptr [rip + long_2441b0]
	vmovsd xmm7, qword ptr [rip + long_243180]
	lea r15, [rsp + 272]
	mov rdi, r14
	mov rsi, r13
	mov edx, ebx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x35,0xa0,0xd0,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x35,0x89,0xd0,0x02,0x00
.endif
	vmulsd xmm8, xmm0, qword ptr [rip + menu_header_long_243320]
	vmovapd xmm2, xmm1
	vmovapd xmm5, xmm4
	vmovsd qword ptr [r15], xmm9
	vfmadd213sd xmm2, xmm8, xmm9
	vfmadd213sd xmm5, xmm8, xmm9
	vfnmadd213sd xmm4, xmm8, xmm9
	vfnmadd213sd xmm1, xmm8, xmm9
	vfmadd213sd xmm3, xmm8, xmm6
	vfmadd213sd xmm10, xmm8, xmm6
	vfmadd213sd xmm7, xmm8, xmm6
	vmovsd qword ptr [rsp + 16], xmm6
	vsubsd xmm0, xmm6, xmm8
	vaddsd xmm6, xmm8, xmm6
	vmovsd qword ptr [rsp + 112], xmm9
	vmovsd qword ptr [rsp + 32], xmm8
	vmovsd qword ptr [r15 + 8], xmm0
	vmovsd qword ptr [r15 + 16], xmm2
	vmovsd qword ptr [r15 + 24], xmm3
	vmovsd qword ptr [r15 + 32], xmm2
	vmovsd qword ptr [r15 + 40], xmm10
	vmovsd qword ptr [r15 + 48], xmm5
	vmovsd qword ptr [r15 + 56], xmm7
	vmovsd qword ptr [r15 + 64], xmm9
	vmovsd qword ptr [r15 + 72], xmm6
	vmovsd qword ptr [r15 + 80], xmm4
	vmovsd qword ptr [r15 + 88], xmm7
	vmovsd qword ptr [r15 + 96], xmm1
	vmovsd qword ptr [r15 + 104], xmm10
	vmovsd qword ptr [r15 + 112], xmm1
	vmovsd qword ptr [r15 + 120], xmm3
	vmovsd qword ptr [r15 + 128], xmm9
	vmovsd qword ptr [r15 + 136], xmm0
	vmulsd xmm0, xmm8, qword ptr [rip + long_2429e0]
	vmovsd xmm1, qword ptr [rsp + 24]
	call set_line_style
	push 9
	pop rcx
	mov rdi, r14
	mov rsi, r13
	mov rdx, r15
	call trace_polygon
	vmovsd xmm1, qword ptr [rip + menu_header_long_243668]
	vmovsd xmm0, qword ptr [rsp + 16]
	vmovsd xmm2, qword ptr [rsp + 32]
	vmovsd xmm3, qword ptr [rip + long_242e98]
	mov rdi, r14
	mov rsi, r13
	vfmadd213sd xmm1, xmm2, xmm0
	vfmadd213sd xmm3, xmm2, xmm0
	vmovsd xmm0, qword ptr [rsp + 112]
	vmovaps xmm2, xmm0
	call draw_line
	vxorps xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r14
	mov rsi, r13
	xor edx, edx
	call set_line_style
	vmovsd xmm0, qword ptr [rsp + 32]
	vmovsd xmm2, qword ptr [rsp + 16]
	vmovsd xmm1, qword ptr [rsp + 112]
	mov rdi, r14
	mov rsi, r13
	mov edx, ebx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x32,0xc8,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x1b,0xc8,0x02,0x00
.endif
	vmulsd xmm3, xmm0, qword ptr [rip + menu_header_long_2441d8]
	vmovsd xmm0, qword ptr [rsp + 24]
	call draw_filled_circle
.L216769:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L216778:
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rsp + 24]
	mov rdi, r14
	mov rsi, r13
	mov edx, ebx
	vmulsd xmm1, xmm1, qword ptr [rip + long_2439a0]
	call set_line_style
	vmovsd xmm0, qword ptr [rsp + 112]
	vmovsd xmm1, qword ptr [rsp + 16]
	vmovsd xmm2, qword ptr [rsp + 64]
	vmovsd xmm3, qword ptr [rsp + 32]
	vxorpd xmm4, xmm4, xmm4
	mov rdi, r14
	mov rsi, r13
	call add_round_rect_to_shape
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov rdi, r14
	mov rsi, r13
	xor edx, edx
	call set_line_style
	vmovsd xmm0, qword ptr [rip + long_244528]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rsp + 112]
	vmovsd qword ptr [rsp + 112], xmm0
	vmovsd xmm0, qword ptr [rsp + 16]
	vmovsd xmm1, qword ptr [rsp + 32]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xa6,0xd9,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x8f,0xd9,0x02,0x00
.endif
	vmovsd qword ptr [rsp + 16], xmm0
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	call scale_to_screen_pixels
	vmovaps xmm3, xmm0
	vmovsd xmm0, qword ptr [rsp + 32]
	vmovsd xmm1, qword ptr [rsp + 112]
	vmovsd xmm2, qword ptr [rsp + 16]
	mov rdi, r14
	mov rsi, r13
	mov edx, ebx
	vmulsd xmm4, xmm0, qword ptr [rip + long_2437e8]
	vmovsd xmm0, qword ptr [rsp + 24]
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp draw_filled_rect
	.size draw_theme_header_art, . - draw_theme_header_art
.endif

// Unsure: draws a side column with a highlighted square and labels.
.ifndef FROM_C_draw_tab_icon_rail
	.section .text.draw_tab_icon_rail,"ax",@progbits
	.globl draw_tab_icon_rail
	.type draw_tab_icon_rail,@function
draw_tab_icon_rail:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 360
	vmovsd xmm0, qword ptr [rip + menu_content_width]
	mov r15d, edx
	mov rbx, rsi
	mov r14, rdi
	vmovsd qword ptr [rbp - 64], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 48], xmm0
	call get_side_margin_width
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rip + data_2cb630]
	vaddsd xmm3, xmm1, qword ptr [rip + screen_stage_height]
	vsubsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + menu_top_position]
	vmovsd qword ptr [rbp - 48], xmm2
	vmovsd qword ptr [rbp - 104], xmm0
	vmovsd qword ptr [rbp - 56], xmm3
	vmovsd qword ptr [rbp - 144], xmm1
	call get_active_theme_id
	cmp eax, 48
	jne .L2168e9
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	vmovsd qword ptr [rbp - 80], xmm0
	jmp .L21691b
.L2168e9:
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rip + menu_header_height]
	vmovsd qword ptr [rbp - 80], xmm0
	cmp eax, 51
	jne .L21691b
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 80]
	vsubsd xmm1, xmm1, xmm0
	vmovsd qword ptr [rbp - 80], xmm1
.L21691b:
	vmovsd xmm0, qword ptr [rbp - 56]
	mov edi, r15d
	mov dword ptr [rbp - 108], r15d
	vsubsd xmm0, xmm0, qword ptr [rbp - 104]
	vmovsd qword ptr [rbp - 56], xmm0
	call get_row_top_position
	vmovsd qword ptr [rbp - 120], xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + menu_stage_scale]
	vsubsd xmm0, xmm0, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 88], xmm0
	vmovsd xmm0, qword ptr [rip + long_2438f8]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 96], xmm0
	vmovsd xmm0, qword ptr [rip + long_243230]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 152], xmm0
	vmovsd xmm0, qword ptr [rbp - 96]
	vdivsd xmm0, xmm0, qword ptr [rip + long_2439f0]
	vmovsd qword ptr [rbp - 72], xmm0
	push 6
	pop r12
	push 10
	pop r15
.L21698e:
	test r12d, r12d
	js .L216a0d
	mov edi, r15d
	call get_shifted_accent_color
	vmovsd xmm5, qword ptr [rbp - 72]
	vcvtsi2sd xmm1, xmm15, r12d
	sub r12d, 1
	jb .L2169b0
	vmulsd xmm5, xmm1, qword ptr [rbp - 96]
.L2169b0:
	vmovsd xmm0, qword ptr [rip + long_244308]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0x2f,0xdb,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0x18,0xdb,0x02,0x00
.endif
	vmovsd xmm0, qword ptr [rip + long_2438e8]
	jb .L2169cf
	vmovapd xmm0, xmm1
.L2169cf:
	vmovsd xmm4, qword ptr [rip + long_242ad0]
	vmovsd xmm1, qword ptr [rbp - 104]
	vmovsd xmm2, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, rbx
	mov edx, eax
	vmovapd xmm3, xmm4
	vfmadd213sd xmm3, xmm5, qword ptr [rbp - 56]
	vfmadd213sd xmm4, xmm5, qword ptr [rbp - 88]
	vsubsd xmm1, xmm1, xmm5
	vsubsd xmm2, xmm2, xmm5
	vaddsd xmm5, xmm5, qword ptr [rbp - 64]
	call draw_filled_round_rect
	jmp .L21698e
.L216a0d:
	vmovsd xmm0, qword ptr [rbp - 80]
	vaddsd xmm0, xmm0, qword ptr [rbp - 144]
	vmovsd qword ptr [rbp - 80], xmm0
	push 4
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 104]
	vmovsd xmm2, qword ptr [rbp - 48]
	vmovsd xmm3, qword ptr [rbp - 56]
	vmovsd xmm4, qword ptr [rbp - 88]
	vmovsd xmm5, qword ptr [rbp - 64]
	mov rdi, r14
	mov rsi, rbx
	mov edx, eax
	call draw_filled_round_rect
	xor edi, edi
	xor r13d, r13d
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rbp - 80]
	vmovsd xmm2, qword ptr [rbp - 48]
	vmovsd xmm5, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 104]
	vmovsd xmm3, qword ptr [rbp - 56]
	mov rdi, r14
	mov rsi, rbx
	mov edx, eax
	vsubsd xmm4, xmm0, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd1,0xb9,0x25,0x43,0xc0,0x02,0x00
.else
	.byte 0xc4,0xe2,0xd1,0xb9,0x25,0x2c,0xc0,0x02,0x00
.endif
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_round_rect
	vmovsd xmm1, qword ptr [rbp - 80]
	vsubsd xmm0, xmm1, qword ptr [rbp - 72]
	vmovsd qword ptr [rbp - 144], xmm0
	vmovsd xmm0, qword ptr [rbp - 120]
	vsubsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rbp - 64], xmm0
	vdivsd xmm0, xmm0, qword ptr [rip + long_243d80]
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rbp - 88], xmm0
	vxorpd xmm0, xmm0, xmm0
	push 8
	pop r15
.L216ad7:
	cmp r13d, 42
	je .L216b9d
	vmovsd qword ptr [rbp - 48], xmm0
	cmp r13d, 39
	ja .L216b40
	push 27
	pop rdi
	call get_shifted_accent_color
	mov r12d, eax
	push 4
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rip + long_243d80]
	mov edi, r12d
	mov esi, eax
	vaddsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vdivsd xmm0, xmm0, xmm1
	call blend_colors
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm4, qword ptr [rbp - 88]
	vmulsd xmm0, xmm0, qword ptr [rbp - 64]
	vdivsd xmm0, xmm0, qword ptr [rip + long_243d80]
	vaddsd xmm2, xmm0, qword ptr [rbp - 80]
	jmp .L216b65
.L216b40:
	mov edi, r15d
	call get_shifted_accent_color
	cmp r13d, 40
	je .L216b58
	vmovsd xmm2, qword ptr [rbp - 144]
	jmp .L216b60
.L216b58:
	vmovsd xmm2, qword ptr [rip + menu_top_position]
.L216b60:
	vmovsd xmm4, qword ptr [rbp - 72]
.L216b65:
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 104]
	vmovsd xmm3, qword ptr [rbp - 56]
	vxorpd xmm5, xmm5, xmm5
	mov rdi, r14
	mov rsi, rbx
	mov edx, eax
	call draw_filled_round_rect
	vmovsd xmm0, qword ptr [rbp - 48]
	inc r13d
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	jmp .L216ad7
.L216b9d:
	lea rdx, [rip + aTextwidth]
	movabs rsi, 627065230736
	mov rdi, r14
	call get_flash_number_member
	vmovsd xmm2, qword ptr [rbp - 96]
	vmovapd xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0xd8,0xbd,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0xc1,0xbd,0x02,0x00
.endif
	vmovsd qword ptr [rbp - 48], xmm1
	push 29
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	mov r15d, eax
	vsubsd xmm0, xmm0, qword ptr [rbp - 48]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vaddsd xmm0, xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd xmm0, qword ptr [rbp - 96]
	vaddsd xmm0, xmm0, qword ptr [rip + menu_top_position]
	vmovsd qword ptr [rbp - 72], xmm0
	call get_active_theme_id
	cmp eax, 48
	jne .L216c20
	vmovsd xmm4, qword ptr [rip + data_2cb650]
	jmp .L216c4d
.L216c20:
	call get_active_theme_id
	vmovsd xmm4, qword ptr [rip + menu_header_height]
	cmp eax, 51
	jne .L216c4d
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	vmovsd qword ptr [rbp - 64], xmm4
	call scale_to_screen_pixels
	vmovsd xmm4, qword ptr [rbp - 64]
	vsubsd xmm4, xmm4, xmm0
.L216c4d:
	vmovsd xmm5, qword ptr [rbp - 96]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 56]
	vmovsd xmm2, qword ptr [rbp - 72]
	vmovsd xmm3, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, rbx
	mov edx, r15d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd1,0xb9,0x25,0x05,0xc7,0x02,0x00
.else
	.byte 0xc4,0xe2,0xd1,0xb9,0x25,0xee,0xc6,0x02,0x00
.endif
	call draw_filled_round_rect
	vmovsd xmm0, qword ptr [rbp - 152]
	mov ecx, dword ptr [rbp - 108]
	xor r15d, r15d
	lea r13, [rbp - 200]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vcvttsd2si eax, xmm0
	vcvttpd2dq xmm0, xmm0
	vcvtdq2pd xmm0, xmm0
	add eax, eax
	vmovapd xmmword ptr [rbp - 144], xmm0
	vcvtsi2sd xmm0, xmm15, eax
	mov eax, ecx
	sar eax, 31
	andn r12d, eax, ecx
	vmovsd qword ptr [rbp - 120], xmm0
	vxorpd xmm0, xmm0, xmm0
	mov dword ptr [rbp - 108], r12d
	vmovsd qword ptr [rbp - 48], xmm0
.L216cd3:
	cmp r12d, r15d
	je .L216eb5
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + menu_scroll_top_index]
	mov rdx, r13
	lea rcx, [rbp - 400]
	add esi, r15d
	call get_menu_row
	test eax, eax
	je .L216e9b
	cmp byte ptr [rbp - 200], 6
	je .L216e9b
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	vmovsd xmm1, qword ptr [rip + menu_first_row_position]
	mov edi, r15d
	vfmadd231sd xmm1, xmm0, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd qword ptr [rbp - 72], xmm1
	call get_style_offset
	vmovsd xmm1, qword ptr [rbp - 72]
	vsubsd xmm0, xmm1, xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + list_scroll_animation_offset]
	vaddsd xmm0, xmm0, qword ptr [rbp - 144]
	vmovsd qword ptr [rbp - 72], xmm0
	vmovsd xmm0, qword ptr [rbp - 56]
	vsubsd xmm0, xmm0, qword ptr [rbp - 120]
	vmovsd qword ptr [rbp - 56], xmm0
	push 28
	pop r13
	mov edi, r13d
	call get_shifted_accent_color
	mov edi, r13d
	mov r12d, eax
	call get_theme_opacity
	vmovsd qword ptr [rbp - 64], xmm0
	vmovsd xmm0, qword ptr [rbp - 152]
	vmovsd xmm2, qword ptr [rip + screen_stage_height]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0xe7,0xc5,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0xd0,0xc5,0x02,0x00
.endif
	vaddsd xmm1, xmm0, qword ptr [rip + screen_stage_width]
	vmovsd xmm0, qword ptr [rip + long_2430f0]
	vmovsd qword ptr [rbp - 88], xmm1
	vmovsd qword ptr [rbp - 80], xmm2
	call scale_to_screen_pixels
	vmovapd xmm5, xmm0
	vmovsd xmm0, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 88]
	vmovsd xmm2, qword ptr [rbp - 72]
	vmovsd xmm3, qword ptr [rbp - 80]
	vmovsd xmm4, qword ptr [rbp - 56]
	mov edx, r12d
	mov r12d, dword ptr [rbp - 108]
	mov rdi, r14
	mov rsi, rbx
	lea r13, [rbp - 200]
	call draw_filled_round_rect
	vmovsd xmm0, qword ptr [rip + menu_right_edge]
	vmovsd xmm1, qword ptr [rip + data_2cb6c0]
	mov edi, r15d
	vmovsd qword ptr [rbp - 64], xmm0
	vmovsd qword ptr [rbp - 88], xmm1
	call get_row_value_object
	mov rdi, r14
	mov rsi, rax
	lea rdx, [rip + aTextwidth]
	call get_flash_number_member
	cmp byte ptr [rbp - 200], 4
	jne .L216e9b
	vmovsd xmm1, qword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rbp - 88]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0xca,0xbd,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0xb3,0xbd,0x02,0x00
.endif
	vmovsd xmm2, qword ptr [rip + long_243380]
	vsubsd xmm1, xmm1, xmm0
	vfmadd231sd xmm1, xmm2, qword ptr [rbp - 96]
	vmovsd qword ptr [rbp - 64], xmm1
	push 11
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm5, qword ptr [rbp - 96]
	vmovsd xmm1, qword ptr [rbp - 64]
	vmovsd xmm4, qword ptr [rbp - 56]
	mov rdi, r14
	mov rsi, rbx
	mov edx, eax
	vaddsd xmm0, xmm5, qword ptr [rip + menu_right_edge]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd1,0xb9,0x25,0xfb,0xc4,0x02,0x00
.else
	.byte 0xc4,0xe2,0xd1,0xb9,0x25,0xe4,0xc4,0x02,0x00
.endif
	vaddsd xmm2, xmm5, qword ptr [rbp - 72]
	vsubsd xmm3, xmm0, xmm1
	vmovsd xmm0, qword ptr [rip + menu_header_long_243670]
	call draw_filled_round_rect
.L216e9b:
	vmovsd xmm0, qword ptr [rbp - 48]
	inc r15d
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rbp - 48], xmm0
	jmp .L216cd3
.L216eb5:
	call get_row_height
	vmovsd qword ptr [rbp - 48], xmm0
	call get_row_text_size
	vmovsd xmm1, qword ptr [rbp - 48]
	vmulsd xmm0, xmm0, qword ptr [rip + long_243758]
	vmulsd xmm1, xmm1, qword ptr [rip + long_2438e8]
	vucomisd xmm1, xmm0
	jbe .L216eec
	call get_row_text_size
	vmulsd xmm1, xmm0, qword ptr [rip + long_243758]
.L216eec:
	vmovsd qword ptr [rbp - 56], xmm1
	call is_new_menu_style_active
	test eax, eax
	jne .L216f9e
	cmp dword ptr [rip + menu_tab_depth], 0
	je .L216f9e
	cmp dword ptr [rip + held_key_codes], 0
	jne .L216f9e
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vucomisd xmm0, qword ptr [rbp - 104]
	jbe .L216f9e
	push 29
	pop rdi
	vmovsd qword ptr [rbp - 72], xmm0
	call get_shifted_accent_color
	vmovsd xmm1, qword ptr [rbp - 104]
	vmovsd xmm0, qword ptr [rbp - 72]
	vmovsd xmm3, qword ptr [rbp - 56]
	vmovsd xmm2, qword ptr [rip + long_2436a0]
	vmovsd xmm4, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, rbx
	mov edx, eax
	vdivsd xmm5, xmm3, qword ptr [rip + long_243570]
	vsubsd xmm0, xmm0, xmm1
	vsubsd xmm0, xmm0, xmm3
	vmulsd xmm0, xmm0, xmm2
	vaddsd xmm1, xmm1, xmm0
	vcvtsi2sd xmm0, xmm15, dword ptr [rip + menu_tab_page_stack]
	vaddsd xmm0, xmm0, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd9,0xa9,0x05,0xb3,0x46,0x0b,0x00
.else
	.byte 0xc4,0xe2,0xd9,0xa9,0x05,0x4c,0x42,0x0b,0x00
.endif
	vmulsd xmm2, xmm3, xmm2
	vmovapd xmm4, xmm3
	vsubsd xmm2, xmm0, xmm2
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_round_rect
.L216f9e:
	add rsp, 360
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_tab_icon_rail, . - draw_tab_icon_rail
.endif

// Draws theme decorations beside the list at the selected row.
.ifndef FROM_C_draw_side_rail_decoration
	.section .text.draw_side_rail_decoration,"ax",@progbits
	.globl draw_side_rail_decoration
	.type draw_side_rail_decoration,@function
draw_side_rail_decoration:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 408
	vmovsd xmm0, qword ptr [rip + menu_row_height]
	mov r14, rdi
	mov edi, edx
	mov r15d, edx
	mov rbx, rsi
	vmovsd qword ptr [rbp - 72], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rbp - 144], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 48], xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rbp - 104], xmm0
	call get_row_top_position
	vaddsd xmm0, xmm0, qword ptr [rip + menu_stage_scale]
	vmovsd qword ptr [rbp - 120], xmm0
	vmovsd xmm0, qword ptr [rip + long_243f28]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm0, qword ptr [rip + long_242c90]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 144]
	vmovsd qword ptr [rbp - 168], xmm0
	vsubsd xmm1, xmm1, xmm0
	vaddsd xmm0, xmm0, qword ptr [rbp - 120]
	vmovsd qword ptr [rbp - 88], xmm1
	vmovsd qword ptr [rbp - 64], xmm0
	call is_new_menu_style_active
	mov dword ptr [rbp - 92], eax
	mov dword ptr [rbp - 124], r15d
	test eax, eax
	je .L2170bf
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_242090]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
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
	vmovsd xmm1, qword ptr [rbp - 48]
	vsubsd xmm2, xmm1, xmm0
	jmp .L2170c4
.L2170bf:
	vmovsd xmm2, qword ptr [rbp - 48]
.L2170c4:
	vmovsd xmm0, qword ptr [rbp - 72]
	vmovsd xmm1, qword ptr [rbp - 80]
	xor r15d, r15d
	vdivsd xmm0, xmm0, qword ptr [rip + long_242de8]
	vmovsd qword ptr [rbp - 136], xmm0
	vmovsd xmm0, qword ptr [rbp - 64]
	vsubsd xmm0, xmm0, qword ptr [rbp - 88]
	vmovsd qword ptr [rbp - 176], xmm0
	vsubsd xmm0, xmm2, xmm1
	vmovsd qword ptr [rbp - 152], xmm0
	vmovsd xmm0, qword ptr [rbp - 104]
	vsubsd xmm0, xmm0, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xbf,0xb9,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0xa8,0xb9,0x02,0x00
.endif
	vmovsd qword ptr [rbp - 160], xmm0
	vxorpd xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 64], xmm0
.L217122:
	cmp r15d, 8
	je .L21736a
	vmovsd xmm2, qword ptr [rip + long_2436a0]
	vmovsd xmm3, qword ptr [rbp - 64]
	vmovsd xmm4, qword ptr [rbp - 176]
	vmovsd xmm5, qword ptr [rip + long_243220]
	lea r12d, [r15 + 1]
	mov edi, 1315865
	mov esi, 9079434
	vaddsd xmm0, xmm3, xmm2
	vmulsd xmm1, xmm4, xmm3
	vmovsd xmm3, qword ptr [rbp - 88]
	vmulsd xmm1, xmm1, xmm5
	vmulsd xmm0, xmm0, xmm5
	vaddsd xmm1, xmm3, xmm1
	vmovsd qword ptr [rbp - 48], xmm1
	vcvtsi2sd xmm1, xmm15, r12d
	vmulsd xmm1, xmm4, xmm1
	vmulsd xmm1, xmm1, xmm5
	vaddsd xmm1, xmm3, xmm1
	vmovsd xmm3, qword ptr [rip + long_243568]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x1d,0x89,0xd5,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x1d,0x72,0xd5,0x02,0x00
.endif
	vmulsd xmm0, xmm0, xmm2
	vmovsd qword ptr [rbp - 56], xmm1
	vmovsd qword ptr [rbp - 72], xmm3
	call blend_colors
	vmovsd xmm0, qword ptr [rbp - 144]
	vmovsd xmm1, qword ptr [rbp - 152]
	vmovsd xmm3, qword ptr [rbp - 80]
	mov rdi, r14
	mov rsi, rbx
	mov edx, eax
	mov r13d, eax
	vmaxsd xmm2, xmm0, qword ptr [rbp - 48]
	vmovsd xmm0, qword ptr [rbp - 120]
	vminsd xmm0, xmm0, qword ptr [rbp - 56]
	vmovsd qword ptr [rbp - 48], xmm2
	vsubsd xmm4, xmm0, xmm2
	vmovsd xmm0, qword ptr [rbp - 72]
	vmovsd qword ptr [rbp - 56], xmm4
	call draw_filled_rect
	vmovsd xmm0, qword ptr [rbp - 64]
	cmp dword ptr [rbp - 92], 0
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rbp - 64], xmm0
	je .L2172f6
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 112], xmm0
	call get_selected_theme_id
	vmovsd xmm0, qword ptr [rip + long_243228]
	cmp eax, 55
	je .L217234
	vmovsd xmm0, qword ptr [rip + long_2440e8]
.L217234:
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 200], xmm0
	call get_selected_theme_id
	vmovsd xmm0, qword ptr [rip + long_244528]
	cmp eax, 55
	je .L21725b
	vmovsd xmm0, qword ptr [rip + long_2445e8]
.L21725b:
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 192], xmm0
	call get_selected_theme_id
	vmovsd xmm0, qword ptr [rip + long_243228]
	cmp eax, 55
	je .L217282
	vmovsd xmm0, qword ptr [rip + long_2440e8]
.L217282:
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 184], xmm0
	call get_selected_theme_id
	vmovsd xmm0, qword ptr [rip + long_244528]
	cmp eax, 55
	je .L2172a9
	vmovsd xmm0, qword ptr [rip + long_2445e8]
.L2172a9:
	vmovsd xmm1, qword ptr [rbp - 112]
	vsubsd xmm1, xmm1, qword ptr [rbp - 200]
	vsubsd xmm1, xmm1, qword ptr [rbp - 192]
	vaddsd xmm1, xmm1, qword ptr [rbp - 184]
	vmovsd qword ptr [rbp - 112], xmm1
	call scale_to_screen_pixels
	vmovaps xmm3, xmm0
	vmovsd xmm0, qword ptr [rbp - 72]
	vmovsd xmm1, qword ptr [rbp - 112]
	vmovsd xmm2, qword ptr [rbp - 48]
	vmovsd xmm4, qword ptr [rbp - 56]
	mov rdi, r14
	mov rsi, rbx
	mov edx, r13d
	call draw_filled_rect
.L2172f6:
	vmovsd xmm0, qword ptr [rbp - 72]
	vmovsd xmm1, qword ptr [rbp - 104]
	vmovsd xmm2, qword ptr [rbp - 48]
	vmovsd xmm3, qword ptr [rbp - 80]
	vmovsd xmm4, qword ptr [rbp - 56]
	mov rdi, r14
	mov rsi, rbx
	mov edx, r13d
	call draw_filled_rect
	test r15d, r15d
	je .L217328
	cmp r15d, 7
	jne .L217362
.L217328:
	vmovsd xmm2, qword ptr [rbp - 88]
	test r15d, r15d
	je .L217337
	vmovsd xmm2, qword ptr [rbp - 120]
.L217337:
	vmovsd xmm0, qword ptr [rbp - 72]
	vmovsd xmm1, qword ptr [rbp - 152]
	vmovsd xmm3, qword ptr [rbp - 160]
	vmovsd xmm4, qword ptr [rbp - 168]
	mov rdi, r14
	mov rsi, rbx
	mov edx, r13d
	call draw_filled_rect
.L217362:
	mov r15d, r12d
	jmp .L217122
.L21736a:
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	mov r15d, dword ptr [rbp - 124]
	mov edi, r15d
	vmovsd qword ptr [rbp - 72], xmm0
	vmovsd xmm0, qword ptr [rip + screen_stage_height]
	vmovsd qword ptr [rbp - 64], xmm0
	call get_row_top_position
	vmovapd xmm3, xmm0
	vmovsd xmm0, qword ptr [rbp - 72]
	vmovsd xmm1, qword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rbp - 136]
	mov rdi, r14
	mov rsi, rbx
	call draw_console_bezel
	cmp dword ptr [rbp - 92], 0
	je .L2174ec
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 72], xmm0
	call get_selected_theme_id
	vmovsd xmm0, qword ptr [rip + long_243228]
	vmovsd xmm1, qword ptr [rip + long_2440e8]
	cmp eax, 55
	je .L2173e6
	vmovaps xmm0, xmm1
.L2173e6:
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 48], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 64], xmm0
	call get_selected_theme_id
	vmovsd xmm1, qword ptr [rip + long_243228]
	cmp eax, 55
	je .L21742d
	vmovsd xmm1, qword ptr [rip + long_2440e8]
.L21742d:
	vmovsd xmm0, qword ptr [rbp - 72]
	vsubsd xmm0, xmm0, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovapd xmm0, xmm1
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 72], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L217461
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L2176f8
.L217461:
	vmovsd xmm0, qword ptr [rip + menu_first_row_position]
.L217469:
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd xmm0, qword ptr [rbp - 48]
	vsubsd xmm0, xmm0, qword ptr [rbp - 64]
	vmovsd qword ptr [rbp - 64], xmm0
	vmovsd xmm0, qword ptr [rbp - 136]
	vmulsd xmm0, xmm0, qword ptr [rip + long_243b48]
	vmovsd qword ptr [rbp - 48], xmm0
	call get_drawn_row_count
	vmovsd xmm1, qword ptr [rbp - 56]
	vcvtsi2sd xmm0, xmm15, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0xa7,0x41,0x0b,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x40,0x3d,0x0b,0x00
.endif
	vmovsd qword ptr [rbp - 56], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L2174c5
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L217746
.L2174c5:
	vmovsd xmm0, qword ptr [rip + menu_row_top_offset]
.L2174cd:
	vaddsd xmm3, xmm0, qword ptr [rbp - 56]
	vmovsd xmm0, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 72]
	vmovsd xmm2, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, rbx
	call draw_console_bezel
.L2174ec:
	mov eax, r15d
	vxorpd xmm0, xmm0, xmm0
	lea r12, [rbp - 248]
	sar eax, 31
	vmovsd qword ptr [rbp - 72], xmm0
	andn r13d, eax, r15d
	xor r15d, r15d
	mov dword ptr [rbp - 88], r13d
.L21750e:
	cmp r13d, r15d
	je .L2176e6
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + menu_scroll_top_index]
	mov rdx, r12
	lea rcx, [rbp - 448]
	add esi, r15d
	call get_menu_row
	test eax, eax
	je .L2176cc
	cmp byte ptr [rbp - 248], 2
	jne .L2176cc
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	vmovsd xmm1, qword ptr [rip + menu_first_row_position]
	mov edi, r15d
	vfmadd231sd xmm1, xmm0, qword ptr [rbp - 72]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd qword ptr [rbp - 64], xmm1
	call get_style_offset
	vmovsd xmm1, qword ptr [rbp - 64]
	vsubsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + long_2436a0]
	vaddsd xmm0, xmm0, qword ptr [rip + list_scroll_animation_offset]
	vmulsd xmm1, xmm1, qword ptr [rbp - 48]
	vaddsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 64], xmm0
	vmovsd xmm0, qword ptr [rip + long_244228]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 48]
	vmulsd xmm1, xmm1, qword ptr [rip + long_242a58]
	vminsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 48], xmm0
	push 32
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rip + long_243198]
	mov r13, r12
	mov r12d, eax
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 104]
	vsubsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rbp - 64]
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	vmulsd xmm0, xmm0, qword ptr [rbp - 48]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm0, qword ptr [rip + menu_header_long_242a88]
	call scale_to_screen_pixels
	vmovaps xmm3, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 56]
	vmovsd xmm2, qword ptr [rbp - 80]
	vmovsd xmm4, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, rbx
	mov edx, r12d
	call draw_filled_rect
	push 33
	pop rdi
	call get_shifted_accent_color
	mov rdx, qword ptr [rbp - 232]
	xor ecx, ecx
	mov r12d, eax
	lea rax, [rip + menu_header_data_240df0]
	cmp dword ptr [rdx], 0
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 104]
	vsubsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd xmm0, qword ptr [rbp - 64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x1e,0xbb,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x07,0xbb,0x02,0x00
.endif
	vmovsd qword ptr [rbp - 64], xmm0
	vmovsd xmm0, qword ptr [rip + menu_header_long_242c50]
	call scale_to_screen_pixels
	vmovapd xmm3, xmm0
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 56]
	vmovsd xmm2, qword ptr [rbp - 64]
	mov edx, r12d
	mov r12, r13
	mov r13d, dword ptr [rbp - 88]
	mov rdi, r14
	mov rsi, rbx
	vmulsd xmm4, xmm0, qword ptr [rip + long_244720]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_rect
.L2176cc:
	vmovsd xmm0, qword ptr [rbp - 72]
	inc r15d
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rbp - 72], xmm0
	jmp .L21750e
.L2176e6:
	add rsp, 408
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L2176f8:
	call get_selected_theme_id
	cmp eax, 55
	jne .L21770b
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L217788
.L21770b:
	vmovsd xmm0, qword ptr [rip + menu_top_position]
.L217713:
	vmovsd qword ptr [rbp - 56], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L21772f
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L2177ba
.L21772f:
	call get_active_theme_id
	cmp eax, 48
	jne .L21774f
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	jmp .L2177c7
.L217746:
	vxorpd xmm0, xmm0, xmm0
	jmp .L2174cd
.L21774f:
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rip + menu_header_height]
	cmp eax, 51
	jne .L2177c7
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 80]
	vsubsd xmm1, xmm1, xmm0
	vmovsd qword ptr [rbp - 80], xmm1
	vmovsd xmm0, qword ptr [rbp - 80]
	jmp .L2177c7
.L217788:
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rbp - 56], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L2177a8
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L2177d1
.L2177a8:
	vmovsd xmm0, qword ptr [rip + menu_row_height]
.L2177b0:
	vaddsd xmm0, xmm0, qword ptr [rbp - 56]
	jmp .L217713
.L2177ba:
	vmovsd xmm0, qword ptr [rip + long_2436b8]
	call scale_to_screen_pixels
.L2177c7:
	vaddsd xmm0, xmm0, qword ptr [rbp - 56]
	jmp .L217469
.L2177d1:
	vmovsd xmm0, qword ptr [rip + long_242ac0]
	call scale_to_screen_pixels
	jmp .L2177b0
	.size draw_side_rail_decoration, . - draw_side_rail_decoration
.endif

// Draws an emblem from two fixed point tables.
.ifndef FROM_C_draw_emblem_polygons
	.section .text.draw_emblem_polygons,"ax",@progbits
	.globl draw_emblem_polygons
	.type draw_emblem_polygons,@function
draw_emblem_polygons:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	vmovsd xmm4, qword ptr [rip + long_243370]
	vmovsd qword ptr [rbp - 48], xmm3
	vmovaps xmm5, xmm3
	vmovsd qword ptr [rbp - 56], xmm2
	vmovaps xmm3, xmm2
	vmovsd qword ptr [rbp - 40], xmm1
	vmovaps xmm2, xmm1
	mov ebx, edx
	vmovaps xmm1, xmm0
	vmovsd qword ptr [rbp - 32], xmm0
	mov r14, rsi
	mov r15, rdi
	lea rcx, [rip + menu_header_data_2c5850]
	push 8
	pop r8
	vmovaps xmm0, xmm5
	call fill_table_polygon
	lea rcx, [rip + menu_header_data_2c5890]
	push 4
	pop r8
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 32]
	vmovsd xmm2, qword ptr [rbp - 40]
	vmovsd xmm3, qword ptr [rbp - 56]
	vmovsd xmm4, qword ptr [rip + long_243370]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp fill_table_polygon
	.size draw_emblem_polygons, . - draw_emblem_polygons
.endif

// Draws a cloud from three circles and a rounded base.
.ifndef FROM_C_draw_cloud_shape
	.section .text.draw_cloud_shape,"ax",@progbits
	.globl draw_cloud_shape
	.type draw_cloud_shape,@function
draw_cloud_shape:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	vmovsd qword ptr [rbp - 56], xmm3
	vmovsd qword ptr [rbp - 32], xmm2
	vmovsd qword ptr [rbp - 40], xmm1
	vmovapd xmm4, xmm1
	vmovsd xmm1, qword ptr [rip + menu_header_long_242b68]
	vmovapd xmm5, xmm2
	vmovapd xmm2, xmm0
	vmovsd qword ptr [rbp - 48], xmm0
	vmulsd xmm0, xmm3, qword ptr [rip + long_243918]
	vmulsd xmm3, xmm5, qword ptr [rip + menu_header_long_242b70]
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	vfmadd213sd xmm1, xmm5, xmm2
	vmovsd xmm2, qword ptr [rip + long_243bc8]
	vfmadd213sd xmm2, xmm5, xmm4
	vmulsd xmm4, xmm5, qword ptr [rip + long_242e98]
	call draw_pill
	vmovsd xmm0, qword ptr [rbp - 32]
	vmovsd xmm1, qword ptr [rip + menu_header_long_242b78]
	vmovsd xmm2, qword ptr [rip + menu_header_long_243328]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	vfmadd213sd xmm1, xmm0, qword ptr [rbp - 48]
	vfmadd213sd xmm2, xmm0, qword ptr [rbp - 40]
	vmulsd xmm3, xmm0, qword ptr [rip + long_2437a0]
	vmovsd xmm0, qword ptr [rbp - 56]
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rbp - 32]
	vmovsd xmm1, qword ptr [rip + long_243bc8]
	vmovsd xmm2, qword ptr [rip + menu_header_long_242d60]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	vfmadd213sd xmm1, xmm0, qword ptr [rbp - 48]
	vfmadd213sd xmm2, xmm0, qword ptr [rbp - 40]
	vmulsd xmm3, xmm0, qword ptr [rip + long_242728]
	vmovsd xmm0, qword ptr [rbp - 56]
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rbp - 32]
	vmovsd xmm1, qword ptr [rip + long_243280]
	vmovsd xmm2, qword ptr [rip + menu_header_long_2440c0]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	vmulsd xmm3, xmm0, qword ptr [rip + long_242700]
	vfmadd213sd xmm1, xmm0, qword ptr [rbp - 48]
	vfmadd213sd xmm2, xmm0, qword ptr [rbp - 40]
	vmovsd qword ptr [rbp - 64], xmm3
	vmovsd xmm0, qword ptr [rbp - 56]
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rbp - 32]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rbp - 40]
	vmovsd xmm4, qword ptr [rbp - 64]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0xb3,0xc2,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x9c,0xc2,0x02,0x00
.endif
	vmulsd xmm5, xmm0, qword ptr [rip + long_243918]
	vsubsd xmm1, xmm1, xmm0
	vaddsd xmm3, xmm0, xmm0
	vmovsd xmm0, qword ptr [rbp - 56]
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp draw_filled_round_rect
	.size draw_cloud_shape, . - draw_cloud_shape
.endif

// Unsure: draws the row of tab marks near the header.
.ifndef FROM_C_draw_tab_strip
	.section .text.draw_tab_strip,"ax",@progbits
	.globl draw_tab_strip
	.type draw_tab_strip,@function
draw_tab_strip:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	movabs rax, 627065235424
	cmp dword ptr [rax + 24], 0
	je .L2189be
	vmovsd xmm0, qword ptr [rip + tab_strip_offset]
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jne .L218768
	jnp .L2189be
.L218768:
	mov rbx, rdi
	call is_tab_bar_page
	test eax, eax
	je .L2189be
	call get_selected_theme_id
	cmp eax, 55
	jne .L21878b
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L2187fc
.L21878b:
	vmovsd xmm0, qword ptr [rip + menu_top_position]
.L218793:
	vmovsd qword ptr [rbp - 48], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L2187af
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L218832
.L2187af:
	call get_active_theme_id
	cmp eax, 48
	jne .L2187c3
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	jmp .L21883f
.L2187c3:
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rip + menu_header_height]
	cmp eax, 51
	jne .L21883f
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 56]
	vsubsd xmm1, xmm1, xmm0
	vmovsd qword ptr [rbp - 56], xmm1
	vmovsd xmm0, qword ptr [rbp - 56]
	jmp .L21883f
.L2187fc:
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rbp - 48], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L218820
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L2189cd
.L218820:
	vmovsd xmm0, qword ptr [rip + menu_row_height]
.L218828:
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	jmp .L218793
.L218832:
	vmovsd xmm0, qword ptr [rip + long_2436b8]
	call scale_to_screen_pixels
.L21883f:
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm0, qword ptr [rip + long_243230]
	call scale_to_screen_pixels
	xor r14d, r14d
	lea r15, [rip + data_242090]
	lea r12, [rbp - 144]
	vmovsd qword ptr [rbp - 72], xmm0
	push 3
	pop r13
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x40,0xae,0x02,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0x29,0xae,0x02,0x00
.endif
	vmovapd xmmword ptr [rbp - 160], xmm0
.L218888:
	cmp r14d, 2
	je .L2189be
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 48], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	sete cl
	vmovsd xmm0, qword ptr [r15 + 8*rcx]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 56], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 88], xmm0
	test r14d, r14d
	je .L218920
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	sete cl
	vmovsd xmm0, qword ptr [r15 + 8*rcx]
	call scale_to_screen_pixels
	vsubsd xmm0, xmm0, qword ptr [rip + tab_strip_offset]
	vmovsd qword ptr [rbp - 64], xmm0
	vmovsd xmm0, qword ptr [rip + long_242890]
	call scale_to_screen_pixels
	vxorpd xmm0, xmm0, xmmword ptr [rbp - 160]
	jmp .L21893a
.L218920:
	vmovsd xmm0, qword ptr [rip + tab_strip_offset]
	vmovsd qword ptr [rbp - 64], xmm0
	vmovsd xmm0, qword ptr [rip + long_242890]
	call scale_to_screen_pixels
.L21893a:
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm3, qword ptr [rbp - 80]
	vmovsd xmm4, qword ptr [rbp - 72]
	vsubsd xmm1, xmm1, qword ptr [rbp - 56]
	vsubsd xmm1, xmm1, qword ptr [rbp - 88]
	vaddsd xmm1, xmm1, qword ptr [rbp - 64]
	vaddsd xmm5, xmm3, xmm0
	vsubsd xmm0, xmm3, xmm0
	vsubsd xmm2, xmm1, xmm4
	vmovsd qword ptr [rbp - 144], xmm2
	vmovsd qword ptr [rbp - 136], xmm5
	vmovsd qword ptr [rbp - 128], xmm1
	vaddsd xmm1, xmm4, xmm1
	vmovsd qword ptr [rbp - 120], xmm0
	vmovsd qword ptr [rbp - 112], xmm1
	vmovsd qword ptr [rbp - 104], xmm5
	push 20
	pop rdi
	call get_shifted_accent_color
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, rbx
	movabs rsi, 627065235424
	mov edx, eax
	mov rcx, r12
	mov r8d, r13d
	call fill_polygon
	inc r14d
	jmp .L218888
.L2189be:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L2189cd:
	vmovsd xmm0, qword ptr [rip + long_242ac0]
	call scale_to_screen_pixels
	jmp .L218828
	.size draw_tab_strip, . - draw_tab_strip
.endif

// Draws a gold pixel icon beside the title.
.ifndef FROM_C_draw_title_star
	.section .text.draw_title_star,"ax",@progbits
	.globl draw_title_star
	.type draw_title_star,@function
draw_title_star:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	vmovsd qword ptr [rbp - 32], xmm1
	vmovsd qword ptr [rbp - 24], xmm0
	vmulsd xmm0, xmm1, qword ptr [rip + long_244378]
	vmovsd xmm1, qword ptr [rip + data_2cb668]
	mov edx, 16772052
	mov rbx, rsi
	mov r14, rdi
	vmulsd xmm1, xmm1, qword ptr [rip + menu_header_long_243880]
	vminsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 40], xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	call begin_shape_fill
	vmovsd xmm0, qword ptr [rbp - 24]
	vmovsd xmm2, qword ptr [rbp - 40]
	mov rdi, r14
	mov rsi, rbx
	vsubsd xmm1, xmm0, qword ptr [rip + menu_side_padding]
	vmovsd xmm0, qword ptr [rip + data_2cb668]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0xf2,0x5d,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0xdb,0x5d,0x02,0x00
.endif
	vmovsd xmm1, qword ptr [rbp - 32]
	vmulsd xmm1, xmm1, qword ptr [rip + long_2436a0]
	call draw_round_pixel_icon
	lea rdx, [rip + aEndfill]
	mov rdi, r14
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	jmp invoke_flash_method
	.size draw_title_star, . - draw_title_star
.endif

// Draws the emblem beside the title for particular themes.
.ifndef FROM_C_draw_theme_title_emblem
	.section .text.draw_theme_title_emblem,"ax",@progbits
	.globl draw_theme_title_emblem
	.type draw_theme_title_emblem,@function
draw_theme_title_emblem:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 440
	vmovsd xmm2, qword ptr [rip + data_2cb668]
	vmulsd xmm3, xmm1, qword ptr [rip + long_244308]
	vmulsd xmm4, xmm2, qword ptr [rip + long_2446f0]
	vminsd xmm4, xmm3, xmm4
	vxorpd xmm3, xmm3, xmm3
	vucomisd xmm3, xmm4
	vmovapd xmmword ptr [rbp - 64], xmm4
	jae .L21d5b7
	vsubsd xmm4, xmm0, qword ptr [rip + menu_side_padding]
	vmovapd xmm0, xmmword ptr [rbp - 64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xb9,0x25,0x40,0x64,0x02,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xb9,0x25,0x29,0x64,0x02,0x00
.endif
	vucomisd xmm0, xmm4
	ja .L21d5b7
	vmulsd xmm5, xmm1, qword ptr [rip + long_2436a0]
	mov ebx, edx
	mov r13, rsi
	mov r14, rdi
	vmovapd xmmword ptr [rbp - 96], xmm4
	vmovapd xmmword ptr [rbp - 128], xmm5
	cmp edx, 40
	jne .L21d0a1
	vmovapd xmm0, xmmword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rip + long_243dc0]
	mov rdi, r14
	mov rsi, r13
	mov edx, 15389603
	vmovapd xmm1, xmm4
	vmulsd xmm3, xmm0, qword ptr [rip + long_2436c8]
	vfmadd213sd xmm2, xmm0, xmm5
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_circle
	vmovapd xmm0, xmmword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rip + long_242d78]
	vmovaps xmm1, xmmword ptr [rbp - 96]
	mov rdi, r14
	mov rsi, r13
	mov edx, 15389603
	vfmadd213sd xmm2, xmm0, qword ptr [rbp - 128]
	vmulsd xmm3, xmm0, qword ptr [rip + long_2438e8]
	vmulsd xmm4, xmm0, qword ptr [rip + long_243da8]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_ellipse
	vmovapd xmm2, xmmword ptr [rbp - 128]
	vmovsd xmm0, qword ptr [rip + menu_header_long_2444f0]
	vmovapd xmm1, xmmword ptr [rbp - 64]
	vfmadd213sd xmm0, xmm1, xmm2
	vmovsd qword ptr [rbp - 160], xmm0
	vmulsd xmm0, xmm1, qword ptr [rip + long_244618]
	vmovsd qword ptr [rbp - 72], xmm0
	vmovsd xmm0, qword ptr [rip + long_242770]
	vfmadd213sd xmm0, xmm1, xmm2
	vmovsd qword ptr [rbp - 104], xmm0
	vmulsd xmm0, xmm1, qword ptr [rip + long_243718]
	vmovsd qword ptr [rbp - 136], xmm0
	vmulsd xmm0, xmm1, qword ptr [rip + long_244308]
	vmovsd qword ptr [rbp - 176], xmm0
	push -1
	pop rbx
	vmovsd xmm0, qword ptr [rip + long_242880]
.L21cffc:
	cmp ebx, 2
	jge .L21d0d4
	vmulsd xmm1, xmm0, qword ptr [rip + long_244018]
	vmovapd xmm2, xmmword ptr [rbp - 96]
	mov rdi, r14
	mov rsi, r13
	mov edx, 3676425
	vfmadd132sd xmm1, xmm2, qword ptr [rbp - 64]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm2, qword ptr [rbp - 160]
	vmovsd xmm3, qword ptr [rbp - 72]
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rip + long_243b38]
	vmovsd xmm2, qword ptr [rbp - 104]
	vmovsd xmm3, qword ptr [rbp - 136]
	vmovsd xmm4, qword ptr [rbp - 176]
	mov rdi, r14
	mov rsi, r13
	mov edx, 3676425
	vmulsd xmm1, xmm0, qword ptr [rbp - 48]
	vmovapd xmm0, xmmword ptr [rbp - 96]
	vfmadd132sd xmm1, xmm0, qword ptr [rbp - 64]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_ellipse
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovapd xmm2, xmmword ptr [rbp - 128]
	add ebx, 2
	vaddsd xmm0, xmm0, qword ptr [rip + long_242ad0]
	jmp .L21cffc
.L21d0a1:
	vmovapd xmm1, xmmword ptr [rbp - 64]
	lea eax, [rbx - 36]
	cmp eax, 9
	ja .L21d66d
	lea rcx, [rip + jpt_21D0C0]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	cmp ebx, 41
	je .L21d36f
	vmovapd xmm2, xmm1
	jmp .L21d37b
.L21d0d4:
	vmovapd xmm0, xmmword ptr [rbp - 64]
	vmovapd xmm1, xmmword ptr [rbp - 96]
	mov rdi, r14
	mov rsi, r13
	mov edx, 3676425
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x26,0x6f,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x0f,0x6f,0x02,0x00
.endif
	vmulsd xmm3, xmm0, qword ptr [rip + long_242cb0]
.L21d0fa:
	vmovsd xmm0, qword ptr [rip + long_243370]
.L21d102:
	add rsp, 440
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	jmp draw_filled_circle
	vmovsd xmm0, qword ptr [rip + long_243370]
	cmp ebx, 43
	mov eax, 16761968
	mov edx, 16775657
	vmovapd xmm3, xmm1
	mov rdi, r14
	mov rsi, r13
	vmovapd xmm1, xmm4
	vmovapd xmm2, xmm5
	mov qword ptr [rbp - 136], rbx
	mov qword ptr [rbp - 104], r13
	cmove edx, eax
	call draw_filled_circle
	vmovapd xmm1, xmmword ptr [rbp - 64]
	vmovapd xmm4, xmmword ptr [rbp - 128]
	vmovapd xmm2, xmmword ptr [rbp - 96]
	vxorpd xmm3, xmm3, xmm3
	vmulsd xmm0, xmm1, qword ptr [rip + long_243b38]
	vmovddup xmm5, xmm1
	vunpcklpd xmm6, xmm2, xmm4
	vmovsd qword ptr [rbp - 216], xmm0
	vmovapd xmmword ptr [rbp - 176], xmm5
	vunpcklpd xmm5, xmm4, xmm2
	vmovapd xmmword ptr [rbp - 192], xmm6
	vmovapd xmmword ptr [rbp - 208], xmm5
	push 8
	pop r13
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0xf0,0x59,0x02,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0xd9,0x59,0x02,0x00
.endif
	xor r15d, r15d
	xor ebx, ebx
	vmovapd xmmword ptr [rbp - 240], xmm1
.L21d1b5:
	movzx eax, r15b
	mov cl, 3
	div cl
	sub r13d, 1
	jb .L21d322
	vmulsd xmm0, xmm3, qword ptr [rip + menu_header_long_242e58]
	vmovsd qword ptr [rbp - 48], xmm3
	mov r12d, eax
	vmovsd qword ptr [rbp - 72], xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + long_243cd0]
	vzeroupper
	call compute_sine
	vmovapd xmmword ptr [rbp - 160], xmm0
	vmovsd xmm0, qword ptr [rbp - 72]
	call compute_sine
	vmovapd xmm1, xmmword ptr [rbp - 160]
	cmp dword ptr [rbp - 136], 43
	vunpcklpd xmm0, xmm1, xmm0
	vmulpd xmm5, xmm0, xmmword ptr [rbp - 176]
	jne .L21d28a
	vmovapd xmm2, xmmword ptr [rbp - 96]
	vmovapd xmm4, xmmword ptr [rbp - 128]
	vmovsd xmm0, qword ptr [rip + long_243370]
	movzx eax, r12b
	lea eax, [rax + 2*rax]
	add al, bl
	je .L21d30f
	vmovsd xmm3, qword ptr [rip + long_243630]
	mov rsi, qword ptr [rbp - 104]
	mov rdi, r14
	mov edx, 6564118
	vmovapd xmm1, xmm3
	vfmadd213sd xmm1, xmm5, xmm2
	vshufpd xmm2, xmm5, xmm5, 1
	vfmadd213sd xmm2, xmm3, xmm4
	vmovsd xmm3, qword ptr [rbp - 216]
	vzeroupper
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovapd xmm4, xmmword ptr [rbp - 128]
	vmovapd xmm2, xmmword ptr [rbp - 96]
	jmp .L21d30f
.L21d28a:
	vmovapd xmm2, xmmword ptr [rbp - 240]
	vpermpd ymm1, ymm5, 17
	mov rsi, qword ptr [rbp - 104]
	mov rdi, r14
	mov edx, 16742144
	lea rcx, [rbp - 432]
	vfmadd213pd xmm2, xmm1, xmmword ptr [rbp - 208]
	vshufpd xmm2, xmm2, xmm2, 1
	vmovapd xmmword ptr [rbp - 432], xmm2
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0x7f,0x68,0x02,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0x68,0x68,0x02,0x00
.endif
	vfmadd213pd xmm2, xmm5, xmmword ptr [rbp - 192]
	vinsertf128 ymm0, ymm2, xmm2, 1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf5,0xb8,0x05,0x1f,0x82,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf5,0xb8,0x05,0x08,0x82,0x02,0x00
.endif
	vmovupd ymmword ptr [rbp - 416], ymm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	push 3
	pop r8
	vzeroupper
	call fill_polygon
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovapd xmm2, xmmword ptr [rbp - 96]
	vmovapd xmm4, xmmword ptr [rbp - 128]
.L21d30f:
	vmovsd xmm3, qword ptr [rbp - 48]
	dec bl
	inc r15b
	vaddsd xmm3, xmm3, xmm0
	jmp .L21d1b5
.L21d322:
	cmp dword ptr [rbp - 136], 43
	mov rsi, qword ptr [rbp - 104]
	jne .L21d5b7
	vmovapd xmm0, xmmword ptr [rbp - 64]
	mov rdi, r14
	mov edx, 6564118
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x47,0x57,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x30,0x57,0x02,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x25,0xc6,0x63,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x25,0xaf,0x63,0x02,0x00
.endif
	vmulsd xmm3, xmm0, qword ptr [rip + long_2433b8]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovapd xmm1, xmm2
	vmovapd xmm2, xmm4
	jmp .L21d102
.L21d36f:
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x49,0x63,0x02,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0x32,0x63,0x02,0x00
.endif
	vxorpd xmm2, xmm1, xmm0
.L21d37b:
	vmovsd xmm0, qword ptr [rip + menu_header_long_243678]
	lea r12, [rbp - 432]
	vmovapd xmm3, xmm1
	mov rdi, r14
	mov rsi, r13
	mov edx, 16775657
	vfmadd213sd xmm0, xmm1, xmm4
	vmovsd xmm1, qword ptr [rip + long_243738]
	vmovsd qword ptr [r12], xmm0
	vmovsd xmm0, qword ptr [rip + long_244478]
	vfmadd213sd xmm1, xmm2, xmm5
	vfmadd213sd xmm0, xmm2, xmm5
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd1,0x99,0x15,0x51,0x72,0x02,0x00
.else
	.byte 0xc4,0xe2,0xd1,0x99,0x15,0x3a,0x72,0x02,0x00
.endif
	vmovsd qword ptr [r12 + 8], xmm0
	vmovsd qword ptr [r12 + 16], xmm4
	vmovsd qword ptr [r12 + 24], xmm1
	vmovsd xmm1, qword ptr [rip + long_243650]
	vfmadd213sd xmm1, xmm3, xmm4
	vmulsd xmm3, xmm3, qword ptr [rip + long_2440f0]
	vmovsd qword ptr [r12 + 32], xmm1
	vmovsd qword ptr [r12 + 40], xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovapd xmm1, xmm4
	call draw_filled_circle
	push 3
	pop r8
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, r14
	mov rsi, r13
	mov edx, 16775657
	mov rcx, r12
	call fill_polygon
	cmp ebx, 41
	jne .L21d5b7
	vmovapd xmm0, xmmword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rip + menu_header_long_242860]
	vmovaps xmm1, xmmword ptr [rbp - 96]
	mov rdi, r14
	mov rsi, r13
	mov edx, 15537474
	vfmadd213sd xmm2, xmm0, qword ptr [rbp - 128]
	vmulsd xmm3, xmm0, qword ptr [rip + long_242b90]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rip + menu_header_long_242b78]
	vmovapd xmm1, xmmword ptr [rbp - 64]
	vmovapd xmm3, xmmword ptr [rbp - 96]
	lea rcx, [rbp - 480]
	vmovapd xmm2, xmmword ptr [rbp - 128]
	vfmadd213sd xmm0, xmm1, xmm3
	vmovsd qword ptr [rcx], xmm0
	vmovsd xmm0, qword ptr [rip + long_243da8]
	vmovsd qword ptr [rcx + 8], xmm2
	vmovsd qword ptr [rcx + 16], xmm3
	vfmadd213sd xmm0, xmm1, xmm2
	vmovsd qword ptr [rcx + 24], xmm0
	vmovsd xmm0, qword ptr [rip + long_244848]
	vfmadd213sd xmm0, xmm1, xmm3
	vmovsd qword ptr [rcx + 32], xmm0
	vmovsd qword ptr [rcx + 40], xmm2
	push 3
	pop r8
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, r14
	mov rsi, r13
	mov edx, 15537474
	call fill_polygon
	vmovapd xmm0, xmmword ptr [rbp - 64]
	vmulsd xmm0, xmm0, qword ptr [rip + long_243528]
	vmovsd qword ptr [rbp - 160], xmm0
	push -1
	pop rbx
	vmovsd xmm1, qword ptr [rip + long_242880]
	vmovsd xmm0, qword ptr [rip + long_243370]
	lea r15, [rip + menu_header_data_241030]
.L21d515:
	cmp ebx, 2
	je .L21d577
	vmovsd qword ptr [rbp - 48], xmm1
	vmovsd xmm1, qword ptr [rip + long_244308]
	xor eax, eax
	test ebx, ebx
	mov rdi, r14
	mov rsi, r13
	mov edx, 16771507
	vmulsd xmm1, xmm1, qword ptr [rbp - 48]
	sete al
	vmovapd xmm3, xmmword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [r15 + 8*rax]
	vfmadd213sd xmm2, xmm3, qword ptr [rbp - 128]
	vfmadd213sd xmm1, xmm3, qword ptr [rbp - 96]
	vmovsd xmm3, qword ptr [rbp - 160]
	call draw_filled_circle
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm0, qword ptr [rip + long_243370]
	inc ebx
	vaddsd xmm1, xmm1, xmm0
	jmp .L21d515
.L21d577:
	vmovapd xmm0, xmmword ptr [rbp - 64]
	vmovapd xmm2, xmmword ptr [rbp - 128]
	vmovapd xmm1, xmmword ptr [rbp - 96]
	mov rdi, r14
	mov rsi, r13
	mov edx, 9293658
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x46,0x6c,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x2f,0x6c,0x02,0x00
.endif
	vmulsd xmm3, xmm0, qword ptr [rip + menu_header_long_243b18]
	vmulsd xmm4, xmm0, qword ptr [rip + long_242e98]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_ellipse
.L21d5b7:
	add rsp, 440
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	vmulsd xmm0, xmm1, qword ptr [rip + long_242b90]
	vmovsd qword ptr [rbp - 160], xmm0
	vmulsd xmm0, xmm1, qword ptr [rip + long_242e98]
	vmovsd qword ptr [rbp - 72], xmm0
	push -1
	pop rbx
	vmovsd xmm0, qword ptr [rip + long_242880]
.L21d5f4:
	cmp ebx, 2
	je .L21d5b7
	vmulsd xmm1, xmm0, qword ptr [rip + long_244720]
	vmovsd qword ptr [rbp - 48], xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + menu_header_long_243fb8]
	vmovsd xmm2, qword ptr [rip + menu_header_long_243e70]
	test ebx, ebx
	je .L21d61e
	vmovapd xmm2, xmm0
.L21d61e:
	vmovapd xmm0, xmmword ptr [rbp - 64]
	vmovsd xmm3, qword ptr [rbp - 160]
	mov rdi, r14
	mov rsi, r13
	mov edx, 16763102
	vfmadd213sd xmm1, xmm0, xmm4
	vfmadd213sd xmm2, xmm0, xmm5
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm4, qword ptr [rbp - 72]
	call draw_filled_ellipse
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovapd xmm5, xmmword ptr [rbp - 128]
	vmovapd xmm4, xmmword ptr [rbp - 96]
	inc ebx
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	jmp .L21d5f4
.L21d66d:
	xor eax, eax
	cmp ebx, 42
	sete al
	xor eax, 5
	cmp ebx, 39
	push 6
	pop rcx
	cmove eax, ecx
	vcvtsi2sd xmm0, xmm15, eax
	mov qword ptr [rbp - 176], rax
	vmovsd qword ptr [rbp - 192], xmm0
	ja .L21d82f
	mov eax, ebx
	movabs rsi, 721554505728
	mov rdx, rcx
	bt rsi, rax
	jae .L21d82f
	mov qword ptr [rbp - 104], r13
	mov qword ptr [rbp - 136], rbx
	cmp ebx, 39
	lea rax, [rip + menu_header_data_2c5920]
	lea rbx, [rip + menu_header_data_2c5910]
	cmove rbx, rax
	push 12
	pop rax
	cmove edx, eax
	mov eax, 16777215
	mov r12d, 16769768
	vxorpd xmm0, xmm0, xmm0
	cmove r12d, eax
	lea r15d, [rdx + rdx]
	xor r13d, r13d
	mov qword ptr [rbp - 208], rdx
.L21d6fa:
	cmp r13d, dword ptr [rbp - 176]
	je .L21d7f2
	vmovsd qword ptr [rbp - 48], xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + menu_header_long_243e78]
	vdivsd xmm0, xmm0, qword ptr [rbp - 192]
	vmovsd qword ptr [rbp - 160], xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + long_243cd0]
	call compute_sine
	vmulsd xmm0, xmm0, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rip + long_2429a8]
	vmulsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rbp - 72], xmm0
	vmovsd xmm0, qword ptr [rbp - 160]
	call compute_sine
	vmulsd xmm0, xmm0, qword ptr [rbp - 64]
	vmovsd xmm6, qword ptr [rbp - 72]
	vmovapd xmm4, xmmword ptr [rbp - 96]
	vmovapd xmm5, xmmword ptr [rbp - 128]
	xor eax, eax
	vmulsd xmm0, xmm0, qword ptr [rip + long_2429a8]
.L21d772:
	cmp r15, rax
	je .L21d7b8
	movsx ecx, byte ptr [rbx + rax]
	vmovapd xmm2, xmm6
	vcvtsi2sd xmm1, xmm15, ecx
	movsx ecx, byte ptr [rbx + rax + 1]
	vfmadd213sd xmm2, xmm1, xmm4
	vfmadd213sd xmm1, xmm0, xmm5
	vcvtsi2sd xmm3, xmm15, ecx
	vfmadd231sd xmm2, xmm3, xmm0
	vfnmadd231sd xmm1, xmm6, xmm3
	vmovsd qword ptr [rbp + 8*rax - 432], xmm2
	vmovsd qword ptr [rbp + 8*rax - 424], xmm1
	add rax, 2
	jmp .L21d772
.L21d7b8:
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rsi, qword ptr [rbp - 104]
	mov rdi, r14
	mov edx, r12d
	lea rcx, [rbp - 432]
	mov r8, qword ptr [rbp - 208]
	call fill_polygon
	vmovsd xmm0, qword ptr [rbp - 48]
	inc r13d
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	jmp .L21d6fa
.L21d7f2:
	vmovapd xmm1, xmmword ptr [rbp - 96]
	vmovapd xmm2, xmmword ptr [rbp - 128]
	mov rax, qword ptr [rbp - 136]
	mov rsi, qword ptr [rbp - 104]
	cmp eax, 35
	je .L21d815
	cmp eax, 37
	jne .L21d5b7
.L21d815:
	vmovapd xmm0, xmmword ptr [rbp - 64]
	mov rdi, r14
	mov edx, 16755277
	vmulsd xmm3, xmm0, qword ptr [rip + long_2428f0]
	jmp .L21d0fa
.L21d82f:
	vmulsd xmm0, xmm1, qword ptr [rip + long_242ba8]
	mov rax, qword ptr [rbp - 176]
	mov r12, rbx
	lea rbx, [rbp - 424]
	xor r15d, r15d
	add eax, eax
	mov qword ptr [rbp - 176], rax
	vmovsd qword ptr [rbp - 72], xmm0
.L21d859:
	cmp qword ptr [rbp - 176], r15
	je .L21d8d6
	vcvtsi2sd xmm0, xmm15, r15d
	vmulsd xmm0, xmm0, qword ptr [rip + long_243a68]
	test r15b, 1
	je .L21d87a
	vmovsd xmm1, qword ptr [rbp - 72]
.L21d87a:
	vmovsd qword ptr [rbp - 48], xmm1
	vdivsd xmm0, xmm0, qword ptr [rbp - 192]
	vmovsd qword ptr [rbp - 160], xmm0
	call compute_sine
	vmovsd xmm1, qword ptr [rbp - 48]
	vfmadd213sd xmm0, xmm1, qword ptr [rbp - 96]
	vmovsd qword ptr [rbx - 8], xmm0
	vmovsd xmm0, qword ptr [rbp - 160]
	vaddsd xmm0, xmm0, qword ptr [rip + long_243cd0]
	call compute_sine
	vmovsd xmm1, qword ptr [rbp - 48]
	inc r15
	vfnmadd213sd xmm0, xmm1, qword ptr [rbp - 128]
	vmovapd xmm1, xmmword ptr [rbp - 64]
	vmovsd qword ptr [rbx], xmm0
	add rbx, 16
	jmp .L21d859
.L21d8d6:
	vmovsd xmm0, qword ptr [rip + long_243370]
	lea rcx, [rbp - 432]
	mov rdi, r14
	mov rsi, r13
	mov edx, 16775657
	mov r8, qword ptr [rbp - 176]
	call fill_polygon
	cmp r12d, 38
	jne .L21d5b7
	vmovapd xmm0, xmmword ptr [rbp - 64]
	vmovapd xmm1, xmmword ptr [rbp - 96]
	vmovapd xmm2, xmmword ptr [rbp - 128]
	mov rdi, r14
	mov rsi, r13
	mov edx, 35984
	vmulsd xmm3, xmm0, qword ptr [rip + long_243b38]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_circle
	jmp .L21d5b7
	.size draw_theme_title_emblem, . - draw_theme_title_emblem
.endif

// Draws layered rectangles forming a device style frame.
.ifndef FROM_C_draw_console_bezel
	.section .text.draw_console_bezel,"ax",@progbits
	.globl draw_console_bezel
	.type draw_console_bezel,@function
draw_console_bezel:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 80
	vmovsd xmm4, qword ptr [rip + long_244558]
	vmovsd qword ptr [rbp - 104], xmm3
	mov rbx, rsi
	mov r14, rdi
	vmulsd xmm3, xmm2, xmm4
	vdivsd xmm4, xmm1, xmm4
	vcmpltsd xmm3, xmm1, xmm3
	vblendvpd xmm2, xmm2, xmm4, xmm3
	vmovapd xmmword ptr [rbp - 80], xmm2
	vmovsd xmm2, qword ptr [rip + menu_row_height]
	vdivsd xmm2, xmm2, qword ptr [rip + long_242de8]
	vmovsd qword ptr [rbp - 56], xmm2
	vmovsd qword ptr [rbp - 96], xmm1
	vmulsd xmm1, xmm1, qword ptr [rip + long_2436a0]
	vmovsd qword ptr [rbp - 88], xmm0
	vaddsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd qword ptr [rbp - 40], xmm1
	push 6
	pop r15
	mov edi, r15d
	call get_shifted_accent_color
	mov edi, r15d
	mov r12d, eax
	call get_theme_opacity
	vmovsd xmm1, qword ptr [rip + menu_header_long_243b20]
	vmovapd xmm3, xmmword ptr [rbp - 80]
	vmovsd xmm2, qword ptr [rip + menu_header_long_243470]
	vmovsd xmm4, qword ptr [rbp - 56]
	mov rdi, r14
	mov rsi, rbx
	mov edx, r12d
	vfmadd213sd xmm1, xmm3, qword ptr [rbp - 48]
	vfmadd213sd xmm2, xmm4, qword ptr [rbp - 40]
	vmulsd xmm3, xmm3, qword ptr [rip + menu_header_long_2440d0]
	vmulsd xmm4, xmm4, qword ptr [rip + menu_header_long_243348]
	call draw_filled_rect
	xor r15d, r15d
	lea r12, [rip + menu_header_data_2c5970]
.L21e31f:
	cmp r15, 64
	je .L21e37c
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + r12]
	vcvtss2sd xmm2, xmm15, dword ptr [r15 + r12 + 4]
	vcvtss2sd xmm0, xmm15, dword ptr [r15 + r12 + 8]
	vmovapd xmm3, xmmword ptr [rbp - 80]
	vmovsd xmm4, qword ptr [rbp - 56]
	mov rdi, r14
	mov rsi, rbx
	mov edx, 15000804
	vfmadd213sd xmm1, xmm3, qword ptr [rbp - 48]
	vfmadd213sd xmm2, xmm4, qword ptr [rbp - 40]
	vmulsd xmm3, xmm3, xmm0
	vcvtss2sd xmm0, xmm15, dword ptr [r15 + r12 + 12]
	vmulsd xmm4, xmm4, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_rect
	add r15, 16
	jmp .L21e31f
.L21e37c:
	push 8
	pop rdi
	call get_shifted_accent_color
	vmovapd xmm0, xmmword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rbp - 40]
	vmovsd xmm4, qword ptr [rbp - 56]
	mov rdi, r14
	mov rsi, rbx
	mov edx, eax
	mov r15d, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd9,0xb9,0x15,0xec,0x46,0x02,0x00
.else
	.byte 0xc4,0xe2,0xd9,0xb9,0x15,0xd5,0x46,0x02,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x2b,0x64,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x14,0x64,0x02,0x00
.endif
	vmulsd xmm3, xmm0, qword ptr [rip + menu_header_long_243548]
	vmulsd xmm4, xmm4, qword ptr [rip + long_244588]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_rect
	vmovsd xmm0, qword ptr [rip + long_243600]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 40], xmm0
	vaddsd xmm0, xmm0, qword ptr [rbp - 88]
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm0, qword ptr [rip + menu_top_position]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_243618]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 48]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd xmm0, qword ptr [rip + long_243380]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm1, qword ptr [rbp - 40]
	vfmadd213sd xmm1, xmm0, qword ptr [rbp - 96]
	vmovsd xmm0, qword ptr [rip + menu_header_long_242e48]
	vmovsd qword ptr [rbp - 40], xmm1
	call scale_to_screen_pixels
	vmovaps xmm4, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 80]
	vmovsd xmm2, qword ptr [rbp - 56]
	vmovsd xmm3, qword ptr [rbp - 40]
	mov rdi, r14
	mov rsi, rbx
	mov edx, r15d
	call draw_filled_rect
	vmovsd xmm0, qword ptr [rip + long_243600]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 56], xmm0
	vaddsd xmm0, xmm0, qword ptr [rbp - 88]
	vmovsd qword ptr [rbp - 40], xmm0
	vmovsd xmm0, qword ptr [rip + long_243618]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 104]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 56]
	vfmadd213sd xmm0, xmm1, qword ptr [rbp - 96]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + menu_header_long_242e48]
	call scale_to_screen_pixels
	vmovaps xmm4, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 40]
	vmovsd xmm2, qword ptr [rbp - 80]
	vmovsd xmm3, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, rbx
	mov edx, r15d
	add rsp, 80
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp draw_filled_rect
	.size draw_console_bezel, . - draw_console_bezel
.endif

// Draws a line of fifteen alternating gold pixel icons.
.ifndef FROM_C_draw_pixel_icon_row
	.section .text.draw_pixel_icon_row,"ax",@progbits
	.globl draw_pixel_icon_row
	.type draw_pixel_icon_row,@function
draw_pixel_icon_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	vmovsd qword ptr [rbp - 40], xmm0
	vmovsd xmm0, qword ptr [rip + menu_row_height]
	vmovsd qword ptr [rbp - 48], xmm1
	vmulsd xmm1, xmm1, qword ptr [rip + long_2439e0]
	mov edx, 16772052
	mov rbx, rsi
	mov r14, rdi
	vmulsd xmm0, xmm0, qword ptr [rip + long_243c18]
	vminsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 32], xmm0
	vmovsd xmm0, qword ptr [rip + long_242788]
	call begin_shape_fill
	push 1
	pop r15
.L21e54b:
	cmp r15d, 16
	je .L21e5aa
	vcvtsi2sd xmm0, xmm15, r15d
	vmulsd xmm0, xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rip + menu_row_height]
	vmovsd xmm2, qword ptr [rip + menu_header_long_243c38]
	lea eax, [r15 - 1]
	mov rdi, r14
	mov rsi, rbx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa9,0x0d,0xb2,0xd0,0x0a,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa9,0x0d,0x4b,0xcc,0x0a,0x00
.endif
	vmulsd xmm0, xmm0, qword ptr [rip + long_244360]
	vaddsd xmm0, xmm0, qword ptr [rbp - 40]
	test al, 1
	jne .L21e59b
	vmovsd xmm2, qword ptr [rbp - 32]
	call draw_round_pixel_icon
	jmp .L21e5a5
.L21e59b:
	vmovsd xmm2, qword ptr [rbp - 32]
	call draw_small_pixel_icon
.L21e5a5:
	inc r15d
	jmp .L21e54b
.L21e5aa:
	lea rdx, [rip + aEndfill]
	mov rdi, r14
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp invoke_flash_method
	.size draw_pixel_icon_row, . - draw_pixel_icon_row
.endif

// Unsure: draws a small figure from polygons, ellipses and a circle.
.ifndef FROM_C_draw_header_mascot
	.section .text.draw_header_mascot,"ax",@progbits
	.globl draw_header_mascot
	.type draw_header_mascot,@function
draw_header_mascot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	vmovsd qword ptr [rbp - 40], xmm2
	vmovaps xmm3, xmm2
	vmovsd qword ptr [rbp - 80], xmm1
	vmovaps xmm2, xmm1
	vmovaps xmm1, xmm0
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rbx, rsi
	mov r14, rdi
	lea r15, [rip + menu_header_data_2c5b00]
	push 4
	pop r12
	mov edx, 10358558
	vmovaps xmm4, xmm0
	mov rcx, r15
	mov r8d, r12d
	call fill_table_polygon
	vmovsd xmm4, qword ptr [rip + long_242880]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rbp - 80]
	vmovsd xmm3, qword ptr [rbp - 40]
	mov rdi, r14
	mov rsi, rbx
	mov edx, 10358558
	mov rcx, r15
	mov r8d, r12d
	call fill_table_polygon
	vmovsd xmm0, qword ptr [rbp - 40]
	vmovsd xmm1, qword ptr [rip + menu_header_long_243e88]
	vmovsd xmm2, qword ptr [rip + long_243f70]
	mov rdi, r14
	mov rsi, rbx
	mov edx, 14163504
	vfmadd213sd xmm1, xmm0, qword ptr [rbp - 48]
	vfmadd213sd xmm2, xmm0, qword ptr [rbp - 80]
	vmulsd xmm3, xmm0, qword ptr [rip + long_243ee0]
	vmulsd xmm4, xmm0, qword ptr [rip + long_2438d8]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rbp - 72], xmm2
	vmovsd qword ptr [rbp - 56], xmm3
	vmovsd qword ptr [rbp - 64], xmm4
	call draw_filled_ellipse
	vmovsd xmm1, qword ptr [rip + long_242d80]
	vmovsd xmm0, qword ptr [rbp - 40]
	vmovsd xmm2, qword ptr [rbp - 72]
	vmovsd xmm3, qword ptr [rbp - 56]
	vmovsd xmm4, qword ptr [rbp - 64]
	mov rdi, r14
	mov rsi, rbx
	mov edx, 14163504
	vfmadd213sd xmm1, xmm0, qword ptr [rbp - 48]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_ellipse
	vmovsd xmm0, qword ptr [rbp - 40]
	vmovsd xmm1, qword ptr [rip + long_242fe8]
	mov rdi, r14
	mov rsi, rbx
	mov edx, 9046808
	vmulsd xmm3, xmm0, qword ptr [rip + long_243560]
	vmulsd xmm4, xmm0, qword ptr [rip + long_243570]
	vfmadd213sd xmm1, xmm0, qword ptr [rbp - 48]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rbp - 64], xmm3
	vmovsd qword ptr [rbp - 56], xmm4
	vmovsd xmm2, qword ptr [rbp - 72]
	call draw_filled_ellipse
	vmovsd xmm0, qword ptr [rbp - 40]
	vmovsd xmm1, qword ptr [rip + long_243560]
	vmovsd xmm2, qword ptr [rbp - 72]
	vmovsd xmm3, qword ptr [rbp - 64]
	vmovsd xmm4, qword ptr [rbp - 56]
	mov rdi, r14
	mov rsi, rbx
	mov edx, 9046808
	vfmadd213sd xmm1, xmm0, qword ptr [rbp - 48]
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_ellipse
	vmovsd xmm2, qword ptr [rbp - 80]
	vmovsd xmm0, qword ptr [rbp - 40]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm3, qword ptr [rbp - 56]
	mov rdi, r14
	mov rsi, rbx
	mov edx, 15217215
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0xeb,0x46,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0xd4,0x46,0x02,0x00
.endif
	vmovsd xmm0, qword ptr [rip + long_243370]
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp draw_filled_circle
	.size draw_header_mascot, . - draw_header_mascot
.endif
