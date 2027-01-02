// The exact code of menu/menu_pages.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Counts the valid stored favorite entries.
.ifndef FROM_C_count_favorite_entries
	.section .text.count_favorite_entries,"ax",@progbits
	.globl count_favorite_entries
	.type count_favorite_entries,@function
count_favorite_entries:
	push -1
	pop rdi
	jmp find_nth_favorite_slot
	.size count_favorite_entries, . - count_favorite_entries
.endif

// Returns the slot of the nth valid favorite, or the count for -1.
.ifndef FROM_C_find_nth_favorite_slot
	.section .text.find_nth_favorite_slot,"ax",@progbits
	.globl find_nth_favorite_slot
	.type find_nth_favorite_slot,@function
find_nth_favorite_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12, qword ptr [rip + outfit_config_data]
	mov r14d, edi
	xor r15d, r15d
	xor ebx, ebx
.Lfcfb0:
	cmp r15, 230
	je .Lfcfdb
	mov rdi, qword ptr [r12 + 8*r15 + 512]
	test rdi, rdi
	je .Lfcfdb
	call is_model_allowed
	test eax, eax
	jne .Lfcfd6
	cmp ebx, r14d
	je .Lfcfef
	inc ebx
.Lfcfd6:
	inc r15
	jmp .Lfcfb0
.Lfcfdb:
	test r14d, r14d
	push -1
	pop rax
	cmovns ebx, eax
.Lfcfe4:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lfcfef:
	mov ebx, r15d
	jmp .Lfcfe4
	.size find_nth_favorite_slot, . - find_nth_favorite_slot
.endif

// Returns the first item index of the page being filled.
.ifndef FROM_C_get_cache_page_offset
	.section .text.get_cache_page_offset,"ax",@progbits
	.globl get_cache_page_offset
	.type get_cache_page_offset,@function
get_cache_page_offset:
	xor eax, eax
	mov ecx, dword ptr [rdi]
	cmp ecx, dword ptr [rdi + 24]
	jne .L14f6b9
	mov eax, dword ptr [rdi + 16]
	shl eax, 5
.L14f6b9:
	mov dword ptr [rdi + 12], eax
	ret
	.size get_cache_page_offset, . - get_cache_page_offset
.endif

// Counts the received items and marks the page as loaded.
.ifndef FROM_C_finish_cache_page
	.section .text.finish_cache_page,"ax",@progbits
	.globl finish_cache_page
	.type finish_cache_page,@function
finish_cache_page:
	mov eax, dword ptr [rdi]
	cmp eax, dword ptr [rdi + 24]
	jne .L14f6ed
	mov eax, dword ptr [rdi + 20]
	xor ecx, ecx
	xor edx, edx
.L14f6cb:
	cmp edx, eax
	jge .L14f6ed
	cmp esi, ecx
	jbe .L14f6ed
	mov r8d, dword ptr [rdi + 16]
	add ecx, 32
	add r8d, edx
	inc edx
	mov r9d, r8d
	and r9d, 1
	mov dword ptr [rdi + 4*r9 + 4], r8d
	jmp .L14f6cb
.L14f6ed:
	ret
	.size finish_cache_page, . - finish_cache_page
.endif

// Chooses which 32-item page of a list to fetch next.
.ifndef FROM_C_request_cache_page
	.section .text.request_cache_page,"ax",@progbits
	.globl request_cache_page
	.type request_cache_page,@function
request_cache_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, dword ptr [rdi]
	mov r15d, dword ptr [rdi + 12]
	or dword ptr [rdi + 12], -1
	mov r14, rcx
	mov ebx, edx
	mov r12d, esi
	mov r13, rdi
	cmp eax, esi
	je .L14f729
	mov dword ptr [r13], r12d
	or qword ptr [r13 + 4], -1
	mov eax, r15d
	sar eax, 31
	andn r15d, eax, r15d
.L14f729:
	test r15d, r15d
	sets al
	cmp r15d, ebx
	setge cl
	or cl, al
	jne .L14f74b
	mov rdi, r13
	mov esi, r12d
	mov edx, r15d
	call get_cached_item_index
	test eax, eax
	js .L14f75c
.L14f74b:
	xor eax, eax
.L14f74d:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14f75c:
	shr r15d, 5
	mov ecx, r15d
	and ecx, 1
	mov eax, ecx
	xor eax, 1
	mov edx, dword ptr [r13 + 4*rax + 4]
	test edx, edx
	js .L14f787
	lea esi, [r15 - 1]
	push 1
	pop rax
	cmp edx, esi
	je .L14f798
	lea esi, [r15 + 1]
	cmp edx, esi
	je .L14f798
.L14f787:
	or qword ptr [r13 + 4], -1
	and r15d, 67108862
	push 2
	pop rax
	xor ecx, ecx
.L14f798:
	mov ecx, ecx
	or dword ptr [r13 + 4*rcx + 4], -1
	mov dword ptr [r13 + 16], r15d
	shl r15d, 5
	mov dword ptr [r13 + 20], eax
	shl eax, 5
	mov dword ptr [r13 + 24], r12d
	sub ebx, r15d
	mov dword ptr [r14], r15d
	cmp ebx, eax
	cmovl eax, ebx
	jmp .L14f74d
	.size request_cache_page, . - request_cache_page
.endif

// Returns an item's position in the cache when its page is loaded.
.ifndef FROM_C_get_cached_item_index
	.section .text.get_cached_item_index,"ax",@progbits
	.globl get_cached_item_index
	.type get_cached_item_index,@function
get_cached_item_index:
	push -1
	pop rax
	test edx, edx
	js .L14f7e2
	cmp dword ptr [rdi], esi
	jne .L14f7e2
	mov eax, edx
	and edx, 63
	shr eax, 5
	mov ecx, eax
	and ecx, 1
	cmp dword ptr [rdi + 4*rcx + 4], eax
	push -1
	pop rax
	cmove eax, edx
.L14f7e2:
	ret
	.size get_cached_item_index, . - get_cached_item_index
.endif

// Sets up the list with the picked model's name or Any.
.ifndef FROM_C_open_model_picker
	.section .text.open_model_picker,"ax",@progbits
	.globl open_model_picker
	.type open_model_picker,@function
open_model_picker:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	vxorps xmm0, xmm0, xmm0
	mov rbx, rsi
	vmovups ymmword ptr [rbp - 63], ymm0
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	test rdx, rdx
	jne .L1632ae
	mov r14d, edi
	lea rdi, [rbp - 112]
	push 4
	pop rsi
	mov edx, r14d
	vzeroupper
	call copy_catalog_label
	test eax, eax
	je .L16329f
	mov edi, r14d
	call get_catalog_entry_name
	jmp .L1632ab
.L16329f:
	lea rdi, [rip + aPickedModel]
	call translate_text
.L1632ab:
	mov rdx, rax
.L1632ae:
	xor eax, eax
	lea rcx, [rip + aAnyPickBelow]
.L1632b7:
	mov sil, byte ptr [rdx + rax]
	test sil, sil
	je .L1632cf
	cmp rax, 42
	ja .L1632cf
	mov byte ptr [rax + rcx], sil
	inc rax
	jmp .L1632b7
.L1632cf:
	mov byte ptr [rax + rcx], 0
	cmp rax, 39
	ja .L1632f2
	mov rdi, rbx
	vzeroupper
	call get_target_ped_gender
	lea rdi, [rip + aAnyPickBelow]
	mov esi, eax
	call append_gender_tag
.L1632f2:
	mov qword ptr [rip + picked_guard_model], rbx
	mov dword ptr [rip + bodyguard_formation_choice], 6
	inc dword ptr [rip + game_native_call_count]
	push 3
	pop rdi
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	jmp play_ui_sound
	.size open_model_picker, . - open_model_picker
.endif

// Unsure: returns the record for the selected number from 1 to 30.
.ifndef FROM_C_get_selected_slot_record
	.section .text.get_selected_slot_record,"ax",@progbits
	.globl get_selected_slot_record
	.type get_selected_slot_record,@function
get_selected_slot_record:
	mov eax, dword ptr [rip + selected_outfit_slot]
	dec eax
	cmp eax, 29
	ja .L171a4b
	mov rcx, qword ptr [rip + outfit_config_data]
	mov edx, eax
	mov rsi, rdx
	shl rsi, 4
	cmp word ptr [rcx + rsi + 26], 0
	je .L171a4b
	mov dword ptr [rip + int_2cb3b0], eax
	imul rax, rdx, 24
	lea rax, [rcx + rax + 2352]
	ret
.L171a4b:
	xor eax, eax
	ret
	.size get_selected_slot_record, . - get_selected_slot_record
.endif

// Returns the number of rows on a page including padding for note rows.
.ifndef FROM_C_get_page_row_count
	.section .text.get_page_row_count,"ax",@progbits
	.globl get_page_row_count
	.type get_page_row_count,@function
get_page_row_count:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15d, edi
	call count_page_options
	mov edi, r15d
	mov ebx, eax
	call get_rows_per_page
	mov r12d, dword ptr [rip + visible_rows_per_page]
	mov edi, r15d
	xor esi, esi
	mov r14d, eax
	call get_page_note_rows
	test eax, eax
	je .L1aa463
	add r14d, ebx
	sub r14d, r12d
	mov eax, r14d
	sar eax, 31
	andn eax, eax, r14d
	lea ebx, [rbx + rax + 1]
.L1aa463:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_page_row_count, . - get_page_row_count
.endif

// Fills the label, type and value pointer of one row on a page.
.ifndef FROM_C_get_page_row
	.section .text.get_page_row,"ax",@progbits
	.globl get_page_row
	.type get_page_row,@function
get_page_row:
.L1aa46e:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 456
	xor r13d, r13d
	test esi, esi
	js .L1aa68a
	mov r14, rcx
	mov rbx, rdx
	mov r15d, esi
	mov r12d, edi
	call get_page_row_count
	cmp r15d, eax
	jge .L1aa68a
	mov edi, r12d
	xor esi, esi
	call get_page_note_rows
	push 1
	pop r13
	test eax, eax
	je .L1aa4c6
	mov edi, r12d
	call count_page_options
	cmp r15d, eax
	jge .L1aa528
.L1aa4c6:
	cmp r12d, 61
	setne al
	cmp r15d, 6
	setb cl
	or cl, al
	jne .L1aa50a
	lea r12d, [r15 - 6]
	call count_used_hotkeys
	cmp r12d, eax
	jle .L1aa548
	add r15d, -7
	sub r15d, eax
	jne .L1aa5f4
	mov byte ptr [rbx], 6
	and dword ptr [rbx + 1], 0
	and dword ptr [rbx + 4], 0
	lea rax, [rip + aAnimationsSqua]
	jmp .L1aa67d
.L1aa50a:
	mov edi, r15d
	cmp r12d, 147
	jne .L1aa5be
	test r15d, r15d
	jne .L1aa5d2
	jmp .L1aa737
.L1aa528:
	and word ptr [rbx], 0
	mov byte ptr [rbx + 2], 5
	and dword ptr [rbx + 3], 0
	lea rax, [rip + data_265828]
	vpxor xmm0, xmm0, xmm0
	mov byte ptr [rbx + 7], 0
	jmp .L1aa681
.L1aa548:
	test r12d, r12d
	je .L1aa66b
	vpmovsxbd xmm0, dword ptr [rip + menu_pages_int_240448]
	add r15d, -7
	lea rax, [rip + favourite_slot_values]
	lea rcx, [rip + aRowNotFound]
	mov qword ptr [rbx], 4
	lea rsi, [rbp - 448]
	lea rax, [rax + 4*r15]
	mov qword ptr [rbx + 8], rcx
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + pointer_23a100]
	vmovdqu xmmword ptr [rbx + 24], xmm0
	mov qword ptr [rbx + 40], rax
	lea rax, [rip + favourite_slot_targets]
	mov edi, dword ptr [rax + 4*r15]
	call does_hotkey_target_exist
	test eax, eax
	je .L1aa68a
	mov rax, qword ptr [rbp - 440]
	mov qword ptr [rbx + 8], rax
	jmp .L1aa68a
.L1aa5be:
	cmp r12d, 153
	sete al
	test r15d, r15d
	setne cl
	test al, cl
	je .L1aa60a
.L1aa5d2:
	mov edi, r12d
	mov esi, r15d
	mov rdx, rbx
	mov rcx, r14
	add rsp, 456
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp build_helper_setting_row
.L1aa5f4:
	call find_free_slot_of_six
	cmp r15d, eax
	jle .L1aa6a2
.L1aa602:
	xor r13d, r13d
	jmp .L1aa68a
.L1aa60a:
	cmp r12d, 176
	jne .L1aa6fe
	mov r13, r15
	mov r15, rbx
	mov rbx, r14
	mov r14, rdi
	call is_contracts_page_context
	mov rdi, r14
	mov r14, rbx
	mov rbx, r15
	mov r15, r13
	push 1
	pop r13
	cmp r15d, 12
	setb cl
	and cl, al
	cmp cl, 1
	jne .L1aa737
	imul rax, rdi, 48
	lea rcx, [rip + menu_pages_data_23cc70]
.L1aa655:
	vmovdqu ymm0, ymmword ptr [rax + rcx]
	vmovups ymm1, ymmword ptr [rax + rcx + 16]
	vmovups ymmword ptr [rbx + 16], ymm1
	vmovdqu ymmword ptr [rbx], ymm0
	jmp .L1aa68a
.L1aa66b:
	mov byte ptr [rbx], 6
	and dword ptr [rbx + 1], 0
	and dword ptr [rbx + 4], 0
	lea rax, [rip + aCustomSquareOn]
.L1aa67d:
	vpxor xmm0, xmm0, xmm0
.L1aa681:
	mov qword ptr [rbx + 8], rax
	vmovdqu ymmword ptr [rbx + 16], ymm0
.L1aa68a:
	mov eax, r13d
	add rsp, 456
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L1aa6a2:
	vpmovsxbd xmm0, dword ptr [rip + menu_pages_int_240448]
	lea eax, [r15 - 1]
	lea rcx, [rip + hotkey_slot_values]
	lea rdx, [rip + data_265828]
	lea rsi, [rip + saved_place_slots]
	mov qword ptr [rbx], 4
	mov rdi, r14
	cdqe
	mov qword ptr [rbx + 8], rdx
	lea rcx, [rcx + 4*rax]
	shl rax, 5
	mov qword ptr [rbx + 16], rcx
	add rsi, rax
	lea rcx, [rip + pointer_23a100]
	vmovdqu xmmword ptr [rbx + 24], xmm0
	mov qword ptr [rbx + 40], rcx
	call format_place_label
	mov qword ptr [rbx + 8], r14
	jmp .L1aa68a
.L1aa6fe:
	cmp r12d, 140
	setne al
	cmp r15d, 8
	setb cl
	or cl, al
	jne .L1aa737
	mov edi, 140
	mov esi, r15d
	mov rdx, rbx
	mov rcx, r14
	add rsp, 456
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp build_collectibles_row
.L1aa737:
	movsxd rax, r12d
	lea rcx, [rip + pointer_2381d0]
	imul rax, rax, 24
	mov rax, qword ptr [rax + rcx]
	test rax, rax
	je .L1aa7b8
	cmp r12d, 63
	setne cl
	cmp r15d, 25
	setb dl
	or dl, cl
	jne .L1aa771
	lea rcx, [rip + menu_pages_data_27f657]
	movzx r15d, byte ptr [rdi + rcx - 25]
	add r15d, 25
.L1aa771:
	mov ecx, r15d
	movabs r14, 627065227316
	imul rcx, rcx, 48
	vmovdqu ymm0, ymmword ptr [rax + rcx]
	vmovups ymm1, ymmword ptr [rax + rcx + 16]
	lea rax, [rip + is_frame_rate_high]
	vmovups ymmword ptr [rbx + 16], ymm1
	vmovdqu ymmword ptr [rbx], ymm0
	mov rdi, qword ptr [rbx + 16]
	cmp rdi, rax
	je .L1aa87f
	test rdi, rdi
	jne .L1aa88c
	jmp .L1aaa1a
.L1aa7b8:
	vpxor xmm0, xmm0, xmm0
	and dword ptr [rbx], 0
	mov dword ptr [rbx + 4], r15d
	mov qword ptr [rbx + 8], r14
	and qword ptr [rbx + 16], 0
	mov eax, r12d
	lea rcx, [rbx + 3]
	lea rdx, [rbx + 16]
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	and eax, -2
	cmp eax, 70
	jne .L1aa8bb
	cmp r12d, 71
	jne .L1aa951
	mov eax, dword ptr [rip + animation_play_state]
	cmp eax, 2
	jne .L1aaaaa
	test r15d, r15d
	je .L1aaad3
	lea eax, [r15 + 4095]
	mov word ptr [rbx + 2], 53
	dec r15d
	mov dword ptr [rbx + 4], eax
	mov qword ptr [rbx + 8], r14
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	mov rax, r15
	mov rsi, qword ptr [rip + animation_row_flags]
	shl rax, 5
	cmp byte ptr [rsi + rax], 0
	je .L1aae7f
	add rsi, rax
	mov rdi, r14
	call append_string
.L1aa858:
	mov edi, dword ptr [rbx + 4]
	call is_animation_entry_active
	test eax, eax
	je .L1ab474
	lea rax, [rip + aPlaying]
	mov qword ptr [rbx + 40], rax
	mov dword ptr [rbx + 36], 2326320663
	jmp .L1ab474
.L1aa87f:
	test dword ptr [r14], 130
	je .L1aa9e8
.L1aa88c:
	vzeroupper
	call get_option_unavailable_reason
	test rax, rax
	je .L1aaa1a
	mov qword ptr [rbx], 5
	and qword ptr [rbx + 16], 0
	vpxor xmm0, xmm0, xmm0
.L1aa8ad:
	vmovdqu xmmword ptr [rbx + 24], xmm0
.L1aa8b2:
	mov qword ptr [rbx + 40], rax
	jmp .L1aa68a
.L1aa8bb:
	cmp r12d, 194
	je .L1aaaff
	cmp r12d, 131
	je .L1aaa6b
	cmp r12d, 69
	jne .L1aab19
	test r15d, r15d
	je .L1aad67
	cmp dword ptr [rip + catalog_list_mode], 0
	je .L1aaee5
	mov rax, qword ptr [rip + position_record_list]
	dec r15d
	mov r13, r15
	shl r13, 4
	mov edi, dword ptr [rax + r13]
	call get_current_animation_name
	test rax, rax
	je .L1ab131
	xor ecx, ecx
	lea rdx, [rip + menu_pages_data_28174c]
.L1aa921:
	cmp rcx, 3
	je .L1aae37
	movsxd rdi, dword ptr [rdx + 4*rcx]
	xor esi, esi
.L1aa931:
	lea r8, [rdi + rsi]
	mov r8b, byte ptr [rdx + r8]
	test r8b, r8b
	je .L1aa949
	cmp byte ptr [rax + rsi], r8b
	jne .L1aa94c
	inc rsi
	jmp .L1aa931
.L1aa949:
	add rax, rsi
.L1aa94c:
	inc rcx
	jmp .L1aa921
.L1aa951:
	mov eax, dword ptr [rip + menu_page_subgroup]
	test eax, eax
	js .L1aab8a
	mov esi, eax
	xor ecx, ecx
	xor esi, 5
	sete dl
	or esi, r15d
	je .L1aaad3
	mov esi, r13d
	mov cl, dl
	xor r13d, r13d
	cmp r15d, ecx
	jb .L1aa68a
	mov ecx, ecx
	sub rdi, rcx
	cmp edi, dword ptr [rip + menu_subgroup_row_count]
	jge .L1aa68a
	lea rcx, [rip + menu_page_key_cache_id]
	mov r13d, esi
	movzx edx, byte ptr [rdi + rcx + 72]
	cmp eax, 5
	lea ecx, [rdx + 16]
	lea edi, [rdx + 2048]
	cmovne edi, ecx
	jne .L1ab311
	shl edx, 4
	lea rax, [rip + data_224d80]
	mov rax, qword ptr [rdx + rax + 8]
	mov word ptr [rbx + 2], 53
	mov dword ptr [rbx + 4], edi
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	jmp .L1ab33d
.L1aa9e8:
	test dword ptr [r14], 4
	lea rax, [rip + data_258212]
	lea rcx, [rip + aOtherFpsPatchO]
	mov qword ptr [rbx], 5
	vpxor xmm0, xmm0, xmm0
	cmove rcx, rax
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	mov qword ptr [rbx + 40], rcx
.L1aaa1a:
	mov eax, dword ptr [r14]
	test al, al
	jns .L1aa68a
	mov rax, qword ptr [rbx + 40]
	lea rcx, [rip + menu_pages_pointer_23b4d0]
	cmp rax, rcx
	je .L1aaa5f
	lea rcx, [rip + menu_pages_pointer_23b4f0]
	cmp rax, rcx
	je .L1aab7a
	lea rcx, [rip + menu_pages_pointer_23b530]
	cmp rax, rcx
	lea rcx, [rip + menu_pages_pointer_23c9d0]
	cmovne rcx, rax
	jmp .L1aab81
.L1aaa5f:
	lea rcx, [rip + menu_pages_pointer_23c990]
	jmp .L1aab81
.L1aaa6b:
	call get_emote_count
	cmp r15d, eax
	jae .L1aabd3
	mov edi, r15d
	mov rsi, r14
	call format_readable_name
	mov edx, dword ptr [rip + selected_time_effect_entry]
	mov r14, rax
	lea ecx, [r15 + 1]
	mov r12b, 87
	cmp edx, ecx
	jne .L1aad99
	lea rax, [rip + aPlaying]
	xor ecx, ecx
	jmp .L1aaf68
.L1aaaaa:
	test r15d, r15d
	je .L1aaad3
	test eax, eax
	lea rcx, [rip + menu_pages_pointer_23ceb0]
	cmovg eax, r13d
	cdqe
	mov rax, qword ptr [rcx + 8*rax + 16]
	mov qword ptr [rbx], 5
	mov qword ptr [rbx + 8], rax
	jmp .L1aaf09
.L1aaad3:
	lea rax, [rip + aStopAnimation]
	mov word ptr [rbx + 2], 53
	mov dword ptr [rbx + 4], 5
	mov qword ptr [rbx + 8], rax
.L1aaaeb:
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	jmp .L1aa68a
.L1aaaff:
	cmp r15d, 2
	ja .L1aabf5
	imul rax, rdi, 48
	lea rcx, [rip + menu_pages_data_23cf00]
	jmp .L1aa655
.L1aab19:
	mov qword ptr [rbp - 96], rcx
	lea eax, [r12 - 165]
	push 4
	pop r13
	cmp eax, -2
	jae .L1aac9d
	cmp r12d, 183
	je .L1aaf90
	lea rsi, [rbx + 1]
	cmp r12d, 210
	jne .L1aafec
	mov r12, rsi
	mov r13, rdi
	mov qword ptr [rbp - 72], rdx
	call get_active_text_view
	cmp r15d, dword ptr [rax + 9856]
	jae .L1ab275
	movzx ecx, word ptr [rax + 2*r13 + 9864]
	jmp .L1ab278
.L1aab7a:
	lea rcx, [rip + menu_pages_pointer_23c9b0]
.L1aab81:
	mov qword ptr [rbx + 40], rcx
	jmp .L1aa68a
.L1aab8a:
	mov qword ptr [rbp - 72], rdx
	call get_outfit_packs_block
	test rax, rax
	mov eax, dword ptr [rip + menu_page_scroll_offset]
	sete cl
	test eax, eax
	setne dl
	or dl, cl
	cmp dl, 1
	jne .L1aad24
	test eax, eax
	lea rax, [rip + aReadErrorSeeMe]
	lea rcx, [rip + aNeedsTheLoader_0]
	mov qword ptr [rbx], 5
	vpxor xmm0, xmm0, xmm0
	cmovne rcx, rax
	jmp .L1aaf05
.L1aabd3:
	cmp dword ptr [rip + is_emote_file_loaded], 0
	lea r14, [rip + aViEmotes]
	mov cl, 5
	je .L1aaf49
	lea rax, [rip + aLoading]
	jmp .L1aaf62
.L1aabf5:
	add r15d, -3
	cmp r15d, dword ptr [rip + teleport_entry_count]
	jge .L1aadba
	mov ecx, r15d
	mov rax, qword ptr [rip + teleport_file_data]
	imul r12, rcx, 80
	lea rdx, [rax + r12 + 112]
	push 96
	pop rsi
	mov rdi, r14
	call copy_text_escaping_markup
	mov byte ptr [rbx + 2], 65
	mov dword ptr [rbx + 4], r15d
	mov dword ptr [rbx + 36], 3666788941
	mov rax, qword ptr [rip + teleport_file_data]
	cmp byte ptr [rax + r12 + 144], 0
	je .L1aa68a
	lea rdi, [rip + menu_pages_data_2474d9]
	lea r15, [r14 + 96]
	add r14, 120
	call translate_text
	mov rdi, r15
	mov rsi, r14
	mov rdx, rax
	call copy_utf8_string
	lea rsi, [rip + data_265711]
	mov rdi, rax
	call append_string
	mov rcx, qword ptr [rip + teleport_file_data]
	lea rdx, [rcx + r12 + 144]
	push 70
	pop rsi
	mov rdi, rax
	call copy_text_escaping_markup
	mov qword ptr [rbx + 40], r15
	jmp .L1aa68a
.L1aac9d:
	call get_active_plugin_record
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241bb0]
	lea rcx, [rip + data_265828]
	mov qword ptr [rbx], 5
	mov qword ptr [rbx + 8], rcx
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	mov qword ptr [rbx + 40], rcx
	cmp r12d, 163
	jne .L1aadfb
	test r15d, r15d
	je .L1ab244
	cmp r15d, 1
	jne .L1ab361
	lea rcx, [rip + aStopAllScripts]
	mov byte ptr [rbx], 0
	mov qword ptr [rbx + 8], rcx
	mov byte ptr [rbx + 2], 86
	mov dword ptr [rbx + 4], 6
	mov dword ptr [rbx + 36], 3373502643
	mov esi, dword ptr [rax + 736]
	push 16
.L1aad12:
	pop rdx
	mov rdi, r14
	call append_count_fraction
.L1aad1b:
	mov qword ptr [rbx + 40], r14
	jmp .L1ab474
.L1aad24:
	cmp dword ptr [rip + data_2c9a8c], 0
	jle .L1aaf1a
	mov edi, r15d
	call find_entry_by_name
	test rax, rax
	je .L1aaf1a
	mov r12, rax
	xor edi, edi
.L1aad47:
	cmp rdi, 24
	je .L1ab0e5
	mov al, byte ptr [r12 + rdi + 8]
	test al, al
	je .L1ab0e5
	mov byte ptr [r14 + rdi], al
	inc rdi
	jmp .L1aad47
.L1aad67:
	vpmovsxbd xmm0, dword ptr [rip + menu_pages_int_2404cc]
	lea rax, [rip + aShow]
	mov qword ptr [rbx], 4
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + hotkey_toggle_value]
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + menu_pages_pointer_23ced0]
	jmp .L1aa8ad
.L1aad99:
	mov edi, r15d
	call has_entry_flag
	xor ecx, ecx
	test eax, eax
	lea rdx, [rip + aWalk]
	mov eax, 0
	cmovne rax, rdx
	jmp .L1aaf68
.L1aadba:
	mov esi, dword ptr [rip + teleport_entry_total]
	sub esi, dword ptr [rip + teleport_entry_count]
	add r14, 96
	mov rdi, r14
	call append_number
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_2422a0]
	lea rax, [rip + aMoreLocationsN]
	mov qword ptr [rbx], 5
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	jmp .L1ab71d
.L1aadfb:
	mov rdi, rax
	mov qword ptr [rbp - 72], rax
	call get_selected_plugin_control
	test rax, rax
	je .L1ab269
	cmp dword ptr [rax + 144], 4
	jne .L1ab3e5
	mov rdi, qword ptr [rbp - 72]
	mov rsi, rax
	mov edx, r15d
	mov rcx, rbx
	mov r8, r14
	call build_plugin_permission_row
	jmp .L1ab474
.L1aae37:
	xor ecx, ecx
.L1aae39:
	mov dl, byte ptr [rax + rcx]
	test dl, dl
	je .L1aae71
	cmp rcx, 40
	jae .L1aae71
	mov sil, 32
	cmp dl, 95
	je .L1aae68
	lea esi, [rdx - 97]
	lea edi, [rdx - 32]
	movzx edx, dl
	cmp sil, 26
	movzx esi, dil
	cmovae esi, edx
	test rcx, rcx
	cmovne esi, edx
.L1aae68:
	mov byte ptr [r14 + rcx], sil
	inc rcx
	jmp .L1aae39
.L1aae71:
	lea r12, [r14 + rcx]
	mov byte ptr [r14 + rcx], 0
	jmp .L1ab143
.L1aae7f:
	push 7
	pop r13
	push 28
	pop r12
.L1aae87:
	test r13d, r13d
	js .L1aa858
	lea rsi, [rip + data_265828]
	cmp r13d, 7
	jne .L1aaeac
	lea rdi, [rip + aClip0x]
	call translate_text
	mov rsi, rax
.L1aaeac:
	mov rdi, r14
	call append_string
	lea rcx, [rip + menu_page_key_cache_id]
	lea rdx, [rip + a0123456789abcd_0]
	lea r14, [rax + 1]
	dec r13d
	shrx ecx, dword ptr [rcx + 4*r15 + 536], r12d
	add r12d, -4
	and ecx, 15
	mov cl, byte ptr [rcx + rdx]
	mov byte ptr [rax], cl
	mov byte ptr [rax + 1], 0
	jmp .L1aae87
.L1aaee5:
	cmp dword ptr [rip + int_2f3ae0], 0
	lea rax, [rip + aLooking]
	lea rcx, [rip + aNoneOnTheMap]
	mov qword ptr [rbx], 5
	cmove rcx, rax
.L1aaf05:
	mov qword ptr [rbx + 8], rcx
.L1aaf09:
	and qword ptr [rbx + 16], 0
	lea rax, [rip + data_265828]
	jmp .L1aa8ad
.L1aaf1a:
	lea rax, [rbx + 3]
	and word ptr [rbx], 0
	mov byte ptr [rbx + 2], 5
	mov rcx, qword ptr [rbp - 72]
	lea rdx, [rip + data_25fea9]
	vpxor xmm0, xmm0, xmm0
	and dword ptr [rax], 0
	mov byte ptr [rax + 4], 0
	mov qword ptr [rbx + 8], rdx
	vmovdqu ymmword ptr [rcx], ymm0
	jmp .L1aa68a
.L1aaf49:
	cmp dword ptr [rip + emote_load_error_state], 0
	lea rdx, [rip + aEnableFirst]
	lea rax, [rip + aLoading]
	cmove rax, rdx
.L1aaf62:
	xor r12d, r12d
	xor r15d, r15d
.L1aaf68:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_2411d0]
	mov byte ptr [rbx], cl
	xor ecx, ecx
	mov byte ptr [rbx + 1], cl
	mov byte ptr [rbx + 2], r12b
	mov byte ptr [rbx + 3], cl
	mov dword ptr [rbx + 4], r15d
	mov qword ptr [rbx + 8], r14
	and qword ptr [rbx + 16], 0
	jmp .L1aa8ad
.L1aaf90:
	push 1
	pop r13
	test r15d, r15d
	je .L1ab47d
	lea r9d, [r15 - 2]
	mov edx, r15d
	xor r12d, r12d
	dec edx
	mov eax, r9d
	cmove eax, r12d
	push 7
	pop rcx
	cmovne ecx, edx
	lea rdx, [rip + stat_group_counters]
	xor esi, esi
.L1aafbf:
	cmp rax, rcx
	jae .L1ab20c
	mov edi, dword ptr [rdx + 8*rax + 4]
	test edi, edi
	je .L1aafde
	lea r8, [8*rax]
	mov r8d, dword ptr [r8 + rdx]
	jmp .L1aafe1
.L1aafde:
	xor r8d, r8d
.L1aafe1:
	add esi, r8d
	add r12d, edi
	inc rax
	jmp .L1aafbf
.L1aafec:
	cmp r12d, 120
	setne al
	cmp r15d, 11
	setae cl
	or cl, al
	je .L1ab2c4
	mov qword ptr [rbp - 112], rsi
	mov qword ptr [rbp - 80], rdi
	mov qword ptr [rbp - 72], rdx
	mov edi, r12d
	mov esi, r15d
	mov rdx, rbx
	mov rcx, r14
	call build_helper_setting_row
	test eax, eax
	jne .L1ab474
	mov edi, r12d
	mov qword ptr [rbp - 56], r15
	mov qword ptr [rbp - 48], rbx
	mov qword ptr [rbp - 64], r14
	call count_media_list_rows
	test eax, eax
	je .L1ab7d8
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rcx], 4587520
	mov dword ptr [rcx + 4], edx
	mov qword ptr [rcx + 8], rax
	and qword ptr [rcx + 16], 0
	vmovdqu xmmword ptr [rcx + 24], xmm0
	and qword ptr [rcx + 40], 0
	mov byte ptr [rax], 0
	mov eax, r12d
	xor eax, 253
	or eax, edx
	jne .L1ab9d6
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_240fb0]
	mov rcx, qword ptr [rbp - 48]
	movabs rax, -4290379776
	mov qword ptr [rcx], rax
	lea rax, [rip + aUnloadBack]
	mov qword ptr [rcx + 8], rax
	and qword ptr [rcx + 16], 0
	vmovdqu xmmword ptr [rcx + 24], xmm0
	and qword ptr [rcx + 40], 0
	cmp dword ptr [rip + map_switch_state], 0
	je .L1ab474
	lea rdx, [rip + block_2ca250]
	push 64
	pop rsi
	mov r14, qword ptr [rbp - 64]
.L1ab0d0:
	mov rdi, r14
	call copy_text_escaping_markup
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax + 40], r14
	jmp .L1ab474
.L1ab0e5:
	mov byte ptr [r14 + rdi], 0
	cmp dword ptr [r12 + 4], 0
	je .L1ab4a7
	add rdi, r14
	lea rsi, [rip + data_264f0c]
	call append_string
	mov esi, dword ptr [r12 + 4]
	mov rdi, rax
	call append_number
	lea rsi, [rip + data_264efd]
	mov rdi, rax
	call append_string
	cmp dword ptr [r12 + 4], 0
	sete al
	or al, 70
	jmp .L1ab4a9
.L1ab131:
	lea rsi, [rip + data_25fea9]
	mov rdi, r14
	call append_string
	mov r12, rax
.L1ab143:
	mov rax, qword ptr [rip + position_record_list]
	vmovss xmm0, dword ptr [rax + r13 + 4]
	vmovss xmm1, dword ptr [rax + r13 + 8]
	lea rcx, [rax + r13]
	mov qword ptr [rbp - 72], rcx
	call get_distance_squared_from_stored
	vsqrtss xmm0, xmm0, xmm0
	lea rsi, [rip + data_265710]
	mov rdi, r12
	vcvttss2si r14d, xmm0
	call append_string
	mov rdi, rax
	cmp r14d, 999
	jg .L1ab19c
	mov esi, r14d
	call append_number
	mov r14, rax
	lea rdi, [rip + data_2536a2]
	jmp .L1ab1e2
.L1ab19c:
	mov ecx, 1000
	mov eax, r14d
	xor edx, edx
	div ecx
	mov r14d, edx
	mov esi, eax
	call append_number
	lea rsi, [rip + data_25feb0]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov cx, 100
	mov eax, r14d
	xor edx, edx
	div cx
	movzx esi, ax
	call append_number
	mov r14, rax
	lea rdi, [rip + data_253276]
.L1ab1e2:
	push 1
	pop r13
	call translate_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	mov rax, qword ptr [rbp - 72]
	mov byte ptr [rbx + 2], 56
	mov dword ptr [rbx + 4], r15d
	mov eax, dword ptr [rax]
	mov dword ptr [rbx + 36], eax
	jmp .L1aa68a
.L1ab20c:
	mov dword ptr [rbp - 72], r9d
	mov byte ptr [r14], 0
	test r12d, r12d
	je .L1ab590
	mov rdi, r14
	call append_number
	lea rsi, [rip + text_2655f9]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov esi, r12d
	call append_number
	jmp .L1ab6b3
.L1ab244:
	lea rax, [rip + aRefreshList]
	mov byte ptr [rbx], 0
	mov qword ptr [rbx + 8], rax
	mov byte ptr [rbx + 2], 86
	mov dword ptr [rbx + 4], 1
	mov dword ptr [rbx + 36], 2031478856
	jmp .L1ab474
.L1ab269:
	lea rax, [rip + aListChangedCho]
	jmp .L1ab470
.L1ab275:
	push 32
	pop rcx
.L1ab278:
	lea rdx, [rip + data_265828]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbx], 5
	mov qword ptr [rbx + 8], rdx
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	mov qword ptr [rbx + 40], rdx
	cmp dword ptr [rax + 9856], 0
	je .L1ab448
	cmp ecx, 32768
	jb .L1ab539
	mov ecx, ecx
	lea rax, [rax + rcx - 22104]
	jmp .L1ab470
.L1ab2c4:
	call is_player_model_human
	mov cl, 5
	test eax, eax
	je .L1ab5f7
	test r15d, r15d
	je .L1ab726
	dec r15d
	lea rcx, [rip + data_222860]
	imul rax, r15, 24
	mov edi, dword ptr [rax + rcx]
	mov r14, qword ptr [rax + rcx + 8]
	call is_model_available
	test eax, eax
	mov eax, 1220578456
	mov esi, 2326320663
	mov dl, 91
	cmove esi, eax
	xor ecx, ecx
	xor eax, eax
	jmp .L1ab73b
.L1ab311:
	mov word ptr [rbx + 2], 53
	mov dword ptr [rbx + 4], edi
	mov qword ptr [rbx + 8], r14
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	mov rdi, r14
	mov esi, 192
	call copy_animation_label
	mov edi, dword ptr [rbx + 4]
.L1ab33d:
	call is_animation_entry_active
	test eax, eax
	je .L1aa68a
	lea rax, [rip + aPlaying]
	mov qword ptr [rbx + 40], rax
	mov dword ptr [rbx + 36], 2326320663
	jmp .L1aa68a
.L1ab361:
	mov r13d, dword ptr [rax + 732]
	lea r12d, [r15 - 2]
	mov qword ptr [rbp - 72], rax
	test r13d, r13d
	jne .L1ab385
	test r12d, r12d
	je .L1ab850
	add r15d, -3
	mov r12d, r15d
.L1ab385:
	cmp r12d, r13d
	jae .L1ab5b2
	mov eax, r12d
	mov rsi, qword ptr [rbp - 72]
	mov word ptr [rbx], 41985
	lea rdx, [rip + menu_pages_pointer_23cfa0]
	imul rax, rax, 360
	lea rcx, [rsi + rax + 844]
	mov qword ptr [rbx + 8], rcx
	mov ecx, dword ptr [rsi + 728]
	shl ecx, 8
	or ecx, r12d
	mov dword ptr [rbx + 4], ecx
	mov ecx, dword ptr [rsi + rax + 988]
	mov rcx, qword ptr [rdx + 8*rcx]
	mov qword ptr [rbx + 40], rcx
	cmp dword ptr [rsi + rax + 988], 3
	jne .L1ab474
	jmp .L1ab5eb
.L1ab3e5:
	mov rdx, qword ptr [rbp - 72]
	mov qword ptr [rbp - 96], rax
	mov esi, 360
	sub rax, rdx
	mov ecx, dword ptr [rdx + 268]
	add rax, -844
	cqo
	idiv rsi
	bt ecx, eax
	mov qword ptr [rbp - 56], rax
	jae .L1ab4cc
	mov edi, r12d
	call count_plugin_page_rows
	dec eax
	cmp r15d, eax
	jne .L1ab4cc
	lea rax, [rip + aStopAndForgetP]
	mov byte ptr [rbx], 0
	mov qword ptr [rbx + 8], rax
	mov byte ptr [rbx + 2], 86
	mov dword ptr [rbx + 4], 9
	mov dword ptr [rbx + 36], 3373502643
	jmp .L1ab474
.L1ab448:
	mov eax, dword ptr [rip + text_view_page]
	lea rcx, [rip + aReadingFolder]
	lea rdx, [rip + aHelperNotAnswe]
	test eax, eax
	cmove rdx, rcx
	cmp eax, 1
	lea rax, [rip + aUpdateLeonidal]
	cmovne rax, rdx
.L1ab470:
	mov qword ptr [rbx + 8], rax
.L1ab474:
	push 1
	pop r13
	jmp .L1aa68a
.L1ab47d:
	lea r14, [rip + menu_pages_pointer_23cfd0]
	mov eax, 2644294562
	lea rdi, [rip + int_2e2418]
	lea rcx, [rip + aCrossOnAType]
	xor edx, edx
	mov sil, 4
	xor r9d, r9d
	mov r8d, r13d
	jmp .L1ab6f2
.L1ab4a7:
	mov al, 71
.L1ab4a9:
	add r15d, dword ptr [rip + long_2c9a88]
	mov byte ptr [rbx], 1
	mov byte ptr [rbx + 1], al
	and word ptr [rbx + 2], 0
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rbx + 4], r15d
	mov qword ptr [rbx + 8], r14
	jmp .L1aaaeb
.L1ab4cc:
	cmp r15d, 1
	ja .L1ab60a
	mov rcx, qword ptr [rbp - 96]
	xor eax, eax
	lea rdx, [rip + aStartScript]
	mov esi, 2326320663
	lea rdi, [rip + aReloadScript]
	cmp dword ptr [rcx + 144], 1
	lea rcx, [rip + aStopScript]
	mov byte ptr [rbx], 0
	mov byte ptr [rbx + 2], 86
	cmove rdx, rcx
	mov ecx, 3373502643
	sete al
	cmove esi, ecx
	or eax, 2
	test r15d, r15d
	mov ecx, 1281439051
	cmove r13d, eax
	cmove rdi, rdx
	cmove ecx, esi
	mov dword ptr [rbx + 4], r13d
	mov qword ptr [rbx + 8], rdi
	mov dword ptr [rbx + 36], ecx
	jmp .L1ab474
.L1ab539:
	mov r15, r14
	cmp ecx, 31
	ja .L1ab64b
	mov ecx, ecx
	imul rsi, rcx, 304
	lea rdx, [rax + rsi + 128]
	mov eax, dword ptr [rax + rsi + 424]
	mov qword ptr [rbp - 72], rdx
	mov rdx, qword ptr [rip + thirdparty_mods_data]
	cmp dword ptr [rdx + 4*rcx + 55188], 0
	je .L1ab908
	xor r13d, r13d
	cmp eax, 1
	je .L1ab918
	cmp eax, 4
	jne .L1ab915
	jmp .L1ab918
.L1ab590:
	mov eax, r15d
	mov r12, r15
	and eax, 2147483646
	cmp eax, 2
	jne .L1ab69d
	call is_data_unavailable
	lea edi, [rax + rax + 1]
	jmp .L1ab6a0
.L1ab5b2:
	mov rax, qword ptr [rbp - 72]
	mov r15d, dword ptr [rax + 740]
	test r15d, r15d
	sete al
	cmp r12d, r13d
	setne cl
	or cl, al
	jne .L1ab769
	mov rdi, r14
	mov esi, r15d
	call append_number
	lea rax, [rip + aSkippedFiles]
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 40], r14
.L1ab5eb:
	mov dword ptr [rbx + 36], 2334953135
	jmp .L1ab474
.L1ab5f7:
	lea rax, [rip + data_265828]
	lea r14, [rip + aNothingForThis]
	jmp .L1ab734
.L1ab60a:
	mov qword ptr [rbp - 48], rbx
	mov byte ptr [r14], 0
	mov qword ptr [rbx + 8], r14
	mov r13, r14
	add r15d, -2
	xor edx, edx
	xor ecx, ecx
	mov rax, qword ptr [rbp - 96]
	mov eax, dword ptr [rax + 148]
.L1ab62b:
	cmp edx, 7
	je .L1ab7aa
	bt eax, edx
	jae .L1ab643
	sub r15d, 1
	jb .L1ab8b3
.L1ab643:
	inc edx
	add rcx, 4
	jmp .L1ab62b
.L1ab64b:
	lea edx, [rcx - 32]
	cmp edx, 4
	ja .L1abbef
	lea rsi, [rip + jpt_1AB665]
	movsxd rdx, dword ptr [rsi + 4*rdx]
	add rdx, rsi
	jmp rdx
	lea rcx, [rip + menu_pages_data_25098a]
	mov qword ptr [rbx + 8], rcx
	mov ecx, dword ptr [rax + 8]
	test ecx, ecx
	je .L1abc79
	mov rdx, qword ptr [rip + thirdparty_mods_data]
	cmp dword ptr [rdx + 55320], 0
	je .L1abc79
	lea rax, [rip + aStopsWithTheGa]
	jmp .L1ac17d
.L1ab69d:
	push 1
	pop rdi
.L1ab6a0:
	call get_data_status_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	mov r15, r12
.L1ab6b3:
	cmp r15d, 1
	jne .L1ab6cf
	mov eax, 695757307
	lea rcx, [rip + aFoundAllTypesH]
	xor edx, edx
	mov sil, 5
	xor r9d, r9d
	jmp .L1ab6ed
.L1ab6cf:
	mov r9d, dword ptr [rbp - 72]
	lea rdx, [rip + pointer_222c50]
	xor esi, esi
	movsxd rax, r9d
	imul rax, rax, 24
	mov rcx, qword ptr [rax + rdx]
	mov eax, dword ptr [rax + rdx + 8]
	mov dl, 88
.L1ab6ed:
	xor edi, edi
	xor r8d, r8d
.L1ab6f2:
	mov byte ptr [rbx], sil
	xor esi, esi
	mov byte ptr [rbx + 1], sil
	mov byte ptr [rbx + 2], dl
	mov byte ptr [rbx + 3], sil
	mov dword ptr [rbx + 4], r9d
	mov qword ptr [rbx + 8], rcx
	mov qword ptr [rbx + 16], rdi
	and dword ptr [rbx + 24], 0
	mov dword ptr [rbx + 28], r8d
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], eax
.L1ab71d:
	mov qword ptr [rbx + 40], r14
	jmp .L1aa68a
.L1ab726:
	lea rax, [rip + aWearTakeOff]
	lea r14, [rip + aCrossOnAScar]
.L1ab734:
	xor edx, edx
	xor r15d, r15d
	xor esi, esi
.L1ab73b:
	push 1
	pop r13
	mov byte ptr [rbx], cl
	xor ecx, ecx
	vpxor xmm0, xmm0, xmm0
	mov byte ptr [rbx + 1], cl
	mov byte ptr [rbx + 2], dl
	mov byte ptr [rbx + 3], cl
	mov dword ptr [rbx + 4], r15d
	mov qword ptr [rbx + 8], r14
	vmovdqu xmmword ptr [rbx + 16], xmm0
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], esi
	jmp .L1aa8b2
.L1ab769:
	mov rdi, qword ptr [rbp - 72]
	call has_plugin_choices
	test eax, eax
	je .L1ab474
	cmp r15d, 1
	sbb r13d, -1
	cmp r12d, r13d
	jne .L1abb47
	mov rcx, qword ptr [rbp - 72]
	lea rax, [rip + aTotalVmMemoryK]
	mov rdi, r14
	mov qword ptr [rbx + 8], rax
	mov esi, dword ptr [rcx + 4]
	call append_number
	jmp .L1aad1b
.L1ab7aa:
	xor ecx, ecx
	mov rdx, -160
.L1ab7b3:
	cmp ecx, 3
	je .L1ab87b
	shrx esi, eax, ecx
	test sil, sil
	jns .L1ab7d0
	sub r15d, 1
	jb .L1aba95
.L1ab7d0:
	inc ecx
	add rdx, -24
	jmp .L1ab7b3
.L1ab7d8:
	mov edi, r12d
	call count_mission_page_rows
	test eax, eax
	je .L1abe3a
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax], 0
	cmp r12d, 215
	je .L1abd43
	cmp r12d, 216
	jne .L1abdec
	mov esi, dword ptr [rip + selected_mission_category]
	xor r12d, r12d
	lea rdx, [rip + menu_pages_data_278414]
	lea rax, [rip + data_25fea9]
	push 111
	pop rcx
	xor r13d, r13d
	xor edi, edi
.L1ab828:
	cmp r13, 111
	je .L1ac03d
	movzx r8d, byte ptr [rdx + 14]
	cmp esi, r8d
	jne .L1ab847
	cmp edi, dword ptr [rbp - 56]
	je .L1ac220
	inc edi
.L1ab847:
	inc r13
	add rdx, 24
	jmp .L1ab828
.L1ab850:
	call get_helper_status_block
	test rax, rax
	je .L1abc6d
	mov rax, qword ptr [rbp - 72]
	cmp dword ptr [rax + 744], 0
	je .L1abd23
	lea rax, [rip + aCannotReadTheP]
	jmp .L1ab470
.L1ab87b:
	mov edi, 232
	mov r14, r13
.L1ab883:
	mov rax, qword ptr [rbp - 96]
	lea r12, [rdi + 64]
	cmp r12, 424
	je .L1abb03
	add rdi, rax
	mov esi, r15d
	mov rdx, r14
	call split_text_into_lines
	sub r15d, eax
	mov rdi, r12
	jns .L1ab883
	jmp .L1ab474
.L1ab8b3:
	mov rdi, qword ptr [rbp - 48]
	lea rax, [rip + menu_pages_data_281758]
	mov byte ptr [rdi], 0
	movsxd rsi, dword ptr [rcx + rax]
	add rsi, rax
	lea rax, [rip + menu_pages_data_281774]
	mov qword ptr [rdi + 8], rsi
	movsxd rsi, dword ptr [rcx + rax]
	add rsi, rax
	lea eax, [rdx + 16]
	mov qword ptr [rdi + 40], rsi
	mov byte ptr [rdi + 2], 86
	mov dword ptr [rdi + 4], eax
	mov eax, 4239529510
	cmp edx, 6
	ja .L1ab8fc
	lea rax, [rip + menu_pages_data_2c742c]
	mov eax, dword ptr [rcx + rax]
.L1ab8fc:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [rcx + 36], eax
	jmp .L1ab474
.L1ab908:
	push 1
	pop r13
	test eax, eax
	je .L1ab918
	cmp eax, 3
	je .L1ab918
.L1ab915:
	mov r13d, eax
.L1ab918:
	lea rax, [rdx + 4*rcx + 55188]
	mov qword ptr [rbp - 96], rax
	push 64
	pop rsi
	mov rdx, qword ptr [rbp - 72]
	mov rdi, r15
	call copy_text_escaping_markup
	lea rdi, [r15 - 1]
.L1ab937:
	cmp byte ptr [rdi + 1], 0
	lea rdi, [rdi + 1]
	jne .L1ab937
	cmp dword ptr [rip + text_view_line_width], 25
	jg .L1ab95a
	cmp r13d, 2
	je .L1ab95a
	cmp r13d, 5
	jne .L1abc65
.L1ab95a:
	lea rsi, [rip + menu_pages_text_264f0b]
	call append_string
	mov r13d, r13d
	lea rcx, [rip + menu_pages_data_281790]
	mov r12, rax
	lea r14, [r15 + 191]
	movsxd rdi, dword ptr [rcx + 4*r13]
	add rdi, rcx
	call translate_text
	mov rdi, r12
	mov rsi, r14
	mov rdx, rax
	call copy_utf8_string
	lea rsi, [rip + data_264efd]
	mov rdi, rax
	call append_string
.L1ab9a3:
	mov qword ptr [rbx + 8], r15
	lea rax, [rip + menu_pages_data_2817b0]
	mov rcx, qword ptr [rbp - 72]
	mov eax, dword ptr [rax + 4*r13]
	mov dword ptr [rbx + 36], eax
	cmp dword ptr [rcx + 296], 5
	je .L1ab474
	mov rax, qword ptr [rbp - 96]
	mov byte ptr [rbx], 2
.L1ab9cd:
	mov qword ptr [rbx + 16], rax
	jmp .L1ab474
.L1ab9d6:
	mov eax, dword ptr [rip + current_media_page_state]
	cmp eax, 2
	jne .L1abc27
	cmp r12d, 253
	jne .L1abd87
	mov r15, qword ptr [rbp - 56]
	movsxd r12, r15d
	lea eax, [r15 - 1]
	shl r12, 5
	cmp r15d, 12
	push 10
	pop rcx
	mov rbx, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 64]
	cmovb ecx, eax
	lea rdx, [rip + menu_pages_data_2817e0]
	movsxd rcx, ecx
	mov dword ptr [rbx], 65025
	mov dword ptr [rbx + 4], eax
	mov qword ptr [rbx + 8], r14
	and qword ptr [rbx + 16], 0
	lea rax, [rip + pointer_23cfe0]
	vmovd xmm0, dword ptr [rdx + 4*rcx]
	vpslldq xmm0, xmm0, 12
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	mov rdi, qword ptr [rax + 8*rcx]
	call translate_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov rcx, qword ptr [rip + media_list_table]
	mov rdi, rax
	mov esi, dword ptr [r12 + rcx - 28]
.L1aba7c:
	call append_number
.L1aba81:
	lea rsi, [rip + data_264efd]
.L1aba88:
	mov rdi, rax
.L1aba8b:
	call append_string
	jmp .L1ab474
.L1aba95:
	mov rdi, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 48]
	mov rax, rdi
	mov byte ptr [rsi], 0
	sub rax, rdx
	mov qword ptr [rsi + 8], rax
	lea eax, [rcx + 23]
	mov byte ptr [rsi + 2], 86
	mov dword ptr [rsi + 4], eax
	mov dword ptr [rsi + 36], 1281439051
	mov eax, dword ptr [rdi + 152]
	push 1
	pop r13
	bt eax, ecx
	jae .L1aa68a
	mov rdx, qword ptr [rbp - 96]
	shlx eax, r13d, ecx
	lea rcx, [rip + aOn_0]
	test dword ptr [rdx + 156], eax
	mov rdx, qword ptr [rbp - 48]
	lea rax, [rip + aOff_0]
	cmove rcx, rax
	mov qword ptr [rdx + 40], rcx
	mov dword ptr [rdx + 36], 2326320663
	jmp .L1aa68a
.L1abb03:
	mov rdi, rax
	mov esi, r15d
	mov rdx, r14
	call split_text_into_lines
	sub r15d, eax
	jne .L1abcc3
	mov rdx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 96]
	lea rax, [rip + aStatus]
	mov qword ptr [rdx + 8], rax
	mov eax, dword ptr [rcx + 144]
	lea rcx, [rip + menu_pages_pointer_23cfa0]
	mov rax, qword ptr [rcx + 8*rax]
	mov qword ptr [rdx + 40], rax
	jmp .L1ab474
.L1abb47:
	mov rcx, qword ptr [rbp - 72]
	lea rax, [rip + aSharedHud]
	mov qword ptr [rbx + 8], rax
	mov dword ptr [rbx + 36], 53787486
	mov esi, dword ptr [rcx + 12372]
	push 72
	jmp .L1aad12
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241810]
	mov eax, 55316
	add rax, qword ptr [rip + thirdparty_mods_data]
	lea rcx, [rip + aStartGoodloade]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rcx
.L1abb90:
	mov qword ptr [rbx + 16], rax
	jmp .L1ac9e5
	mov esi, dword ptr [rax + 24]
	mov rdi, r15
	call append_number
	lea rax, [rip + aMoreModsNotSho]
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 40], r15
	mov dword ptr [rbx + 36], 520479649
	jmp .L1ab474
	lea rcx, [rip + aStopGoodloader]
	mov qword ptr [rbx + 8], rcx
	mov dword ptr [rbx + 36], 839449466
	cmp dword ptr [rax + 8], 0
	je .L1abf47
	mov byte ptr [rbx], 2
	mov eax, 55320
	add rax, qword ptr [rip + thirdparty_mods_data]
	jmp .L1ab9cd
.L1abbef:
	cmp ecx, 33
	lea rax, [rip + aMods]
	lea rdx, [rip + aAddAMod]
	mov byte ptr [rbx], 6
	cmove rdx, rax
	and dword ptr [r12 + 3], 0
	and dword ptr [r12], 0
	mov qword ptr [rbx + 8], rdx
.L1abc16:
	mov rax, qword ptr [rbp - 72]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rax], ymm0
	jmp .L1ab474
.L1abc27:
	mov ecx, eax
	sar eax, 31
	neg ecx
	and eax, ecx
	lea rcx, [rip + menu_pages_data_2817c8]
.L1abc37:
	cdqe
	movsxd rax, dword ptr [rcx + 4*rax]
	mov rbx, qword ptr [rbp - 48]
	add rax, rcx
.L1abc44:
	mov qword ptr [rbx], 5
.L1abc4b:
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
.L1abc54:
	vmovdqu xmmword ptr [rbx + 24], xmm0
.L1abc59:
	lea rax, [rip + data_265828]
	jmp .L1ac885
.L1abc65:
	mov r13d, r13d
	jmp .L1ab9a3
.L1abc6d:
	lea rax, [rip + aUpdateLeonidal_0]
	jmp .L1ab470
.L1abc79:
	mov edx, dword ptr [rax + 20]
	xor edi, edi
	imul rsi, rdx, 304
	xor edx, edx
.L1abc87:
	cmp rsi, rdi
	je .L1abf21
	mov r8d, dword ptr [rax + rdi + 424]
	test r8d, r8d
	je .L1abca8
	cmp r8d, 2
	jne .L1abcba
	jmp .L1ac176
.L1abca8:
	xor r8d, r8d
	cmp dword ptr [rax + rdi + 428], 0
	setne r8b
	or edx, r8d
.L1abcba:
	add rdi, 304
	jmp .L1abc87
.L1abcc3:
	test r15d, r15d
	jle .L1ab474
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 96]
	lea r12d, [r15 - 1]
	call get_plugin_control_flags
	test eax, eax
	je .L1abced
	cmp r15d, eax
	jbe .L1ac3fb
	sub r12d, eax
.L1abced:
	mov rbx, qword ptr [rbp - 96]
	mov esi, r12d
	mov rdx, r13
	mov rdi, rbx
	add rdi, 64
	call split_text_into_lines
	cmp dword ptr [rbx + 144], 3
	mov rdx, qword ptr [rbp - 48]
	mov eax, 2334953135
	mov ecx, 2598010057
	cmove ecx, eax
	mov dword ptr [rdx + 36], ecx
	jmp .L1ab474
.L1abd23:
	mov rax, qword ptr [rip + plugin_shared_data]
	cmp dword ptr [rax + 123120], 0
	je .L1ac202
	lea rax, [rip + aReadingFolder]
	jmp .L1ab470
.L1abd43:
	cmp dword ptr [rbp - 56], 5
	ja .L1ac044
	mov r15, qword ptr [rbp - 56]
	xor eax, eax
	lea rcx, [rip + pointer_23d080]
	mov rbx, qword ptr [rbp - 48]
	inc r15d
	cmp r15d, 6
	cmovne eax, r15d
	mov rcx, qword ptr [rcx + 8*rax]
	mov dword ptr [rbx], 55297
	mov dword ptr [rbx + 4], eax
.L1abd76:
	mov qword ptr [rbx + 8], rcx
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241430]
	jmp .L1ac9e0
.L1abd87:
	cmp dword ptr [rbp - 56], 1000
	jb .L1ac0eb
	movsxd rcx, dword ptr [rip + selected_media_folder]
	mov rax, qword ptr [rip + media_list_table]
	mov r14, qword ptr [rbp - 64]
	mov esi, 4294966296
	shl rcx, 5
	add r14, 96
	add esi, dword ptr [rax + rcx + 4]
	mov rdi, r14
	call append_number
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aMoreNotShown]
.L1abdca:
	mov qword ptr [rbx], 5
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_2422a0]
.L1abdd9:
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	jmp .L1aad1b
.L1abdec:
	cmp dword ptr [rbp - 56], 7
	ja .L1abe3a
	mov rdx, qword ptr [rbp - 80]
	lea rcx, [rip + jpt_1ABE0B]
	movsxd rax, dword ptr [rip + selected_mission_index]
	movsxd rdx, dword ptr [rcx + 4*rdx]
	add rdx, rcx
	jmp rdx
	lea rcx, [rip + data_2ebcf0]
	mov rbx, qword ptr [rbp - 48]
	movzx eax, byte ptr [rax + rcx]
	lea rcx, [rip + menu_pages_pointer_23d040]
	mov rax, qword ptr [rcx + 8*rax]
	lea rcx, [rip + aOnThisSave]
	mov qword ptr [rbx], 5
	jmp .L1ac6bf
.L1abe3a:
	mov rax, qword ptr [rbp - 48]
	add rax, 2
	mov qword ptr [rbp - 128], rax
	lea eax, [r12 - 186]
	push 5
	pop r14
	cmp eax, 62
	ja .L1ac4d1
	movabs rcx, 4035225266123964419
	bt rcx, rax
	jae .L1ac18d
	lea eax, [r12 - 244]
	cmp r12d, 187
	mov rdx, qword ptr [rbp - 56]
	lea rcx, [rip + menu_pages_pointer_23c840]
	cmove eax, r14d
	cmp r12d, 186
	cmove eax, r13d
	movsxd r13, eax
	mov r15d, eax
	dec r13
	mov ebx, edx
	mov rax, r13
	shl rax, 4
	sub ebx, dword ptr [rax + rcx + 8]
	cmp r12d, 186
	jne .L1abf53
	test ebx, ebx
	js .L1abf53
	mov eax, dword ptr [rip + spawn_file_state]
	xor ecx, ecx
	cmp eax, 4
	jne .L1abeeb
	mov ecx, dword ptr [rip + spawn_file_progress_count]
	mov eax, dword ptr [rip + spawn_file_total_count]
	mov edx, dword ptr [rip + spawn_file_progress_count]
	cmp edx, eax
	adc ecx, 0
	cmp ebx, ecx
	jl .L1abf5b
.L1abeeb:
	push 8
	pop rax
	mov r13d, 1964
	add r13, qword ptr [rip + spawn_queue_state]
	sub ebx, ecx
.L1abefd:
	sub rax, 1
	jb .L1ac4d1
	mov ecx, dword ptr [r13 - 4]
	test ecx, ecx
	je .L1abf18
	sub ebx, 1
	jb .L1ac455
.L1abf18:
	add r13, 1264
	jmp .L1abefd
.L1abf21:
	test edx, edx
	lea rax, [rip + aRunning]
	lea rsi, [rip + aWaitingForTheN]
	cmove rsi, rax
	test ecx, ecx
	lea rax, [rip + aNotRunning]
	cmovne rax, rsi
	jmp .L1ac17d
.L1abf47:
	lea rax, [rip + aNotRunning]
	jmp .L1ac885
.L1abf53:
	test ebx, ebx
	js .L1ac2b4
.L1abf5b:
	mov rax, qword ptr [rip + spawn_file_list_data]
	test rax, rax
	je .L1ac1a7
	cmp r15d, dword ptr [rip + spawn_file_state]
	mov ecx, dword ptr [rip + spawn_file_progress_count]
	mov edx, dword ptr [rip + spawn_file_total_count]
	jne .L1ac1a7
	cmp ebx, ecx
	jb .L1abf96
	jne .L1ac1a7
	cmp edx, ecx
	jbe .L1ac1a7
.L1abf96:
	cmp ebx, dword ptr [rip + spawn_file_progress_count]
	jge .L1ac82a
	cmp ebx, 199
	ja .L1ac1a7
	mov ecx, ebx
	imul rcx, rcx, 88
	mov qword ptr [rbp - 120], rcx
	movzx ecx, byte ptr [rax + rcx + 2235]
	cmp r15d, ecx
	jne .L1ac1a7
	mov rcx, qword ptr [rbp - 120]
	lea rdx, [rax + rcx + 2152]
	push 92
	pop rsi
	mov rdi, qword ptr [rbp - 64]
	call copy_text_escaping_markup
	mov rcx, qword ptr [rbp - 48]
	mov eax, ebx
	or eax, 256
	mov byte ptr [rcx + 2], 66
	mov dword ptr [rcx + 4], eax
	lea rax, [rip + menu_pages_data_281820]
	mov eax, dword ptr [rax + 4*r13]
	mov dword ptr [rcx + 36], eax
	cmp r15d, 3
	je .L1ad023
	cmp r15d, 1
	jne .L1ad03c
	mov rax, qword ptr [rip + spawn_file_list_data]
	mov rcx, qword ptr [rbp - 120]
	mov rdi, qword ptr [rax + rcx + 2216]
	call get_target_ped_gender
	mov rdi, qword ptr [rbp - 64]
	mov esi, eax
	call append_gender_tag
	jmp .L1ad03c
.L1ac03d:
	xor edx, edx
	jmp .L1ac25a
.L1ac044:
	cmp dword ptr [rbp - 56], 8
	je .L1ac2dc
	cmp dword ptr [rbp - 56], 7
	je .L1ac636
	cmp dword ptr [rbp - 56], 6
	jne .L1ac30a
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_2422a0]
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + aReplayed]
	mov qword ptr [rcx], 5
	mov qword ptr [rcx + 8], rax
	lea rax, [rip + data_256c94]
	and qword ptr [rcx + 16], 0
	vmovdqu xmmword ptr [rcx + 24], xmm0
	mov qword ptr [rcx + 40], rax
	cmp dword ptr [rip + world_change_step_count], 0
	je .L1ab474
	movsxd rax, dword ptr [rip + world_change_active_id]
	lea r15, [rip + data_278410]
	imul rax, rax, 24
	mov edi, dword ptr [rax + r15 + 4]
	call find_or_queue_cached_entry
	test rax, rax
	je .L1ab474
	movsxd rax, dword ptr [rip + world_change_active_id]
	imul rax, rax, 24
	mov edi, dword ptr [rax + r15 + 4]
	call find_or_queue_cached_entry
	push 96
	pop rsi
	mov r14, qword ptr [rbp - 64]
	mov rdx, rax
	jmp .L1ab0d0
.L1ac0eb:
	mov rdi, qword ptr [rbp - 56]
	call find_media_entry_by_name
	test rax, rax
	je .L1ac559
	vmovdqu ymm0, ymmword ptr [rax + 32]
	mov r12, rax
	lea rdx, [rbp - 448]
	vmovdqu ymmword ptr [rdx], ymm0
	mov byte ptr [rdx + 32], 0
	push 96
	pop rsi
	mov rdi, qword ptr [rbp - 64]
	vzeroupper
	call copy_text_escaping_markup
	movzx eax, byte ptr [r12 + 30]
	xor ecx, ecx
	lea rsi, [rip + menu_pages_data_2817e0]
	mov rdx, qword ptr [rbp - 48]
	cmp al, 11
	cmovb ecx, eax
	movzx eax, cl
	mov eax, dword ptr [rsi + 4*rax]
	mov dword ptr [rdx + 36], eax
	cmp dword ptr [rip + map_switch_state], 0
	je .L1ab474
	mov rax, qword ptr [r12]
	cmp rax, qword ptr [rip + block_2ca230]
	jne .L1ab474
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + data_25a6bf]
	mov qword ptr [rcx + 40], rax
	jmp .L1ab474
.L1ac176:
	lea rax, [rip + aRunning]
.L1ac17d:
	mov qword ptr [rbx + 40], rax
	mov dword ptr [rbx + 36], 1549147611
	jmp .L1ab474
.L1ac18d:
	cmp rax, 62
	jne .L1ac4d1
	mov rax, qword ptr [rip + saved_list_header]
	cmp dword ptr [rax], 0
	jle .L1ac779
.L1ac1a7:
	cmp dword ptr [rbp - 56], 0
	setne byte ptr [rbp - 120]
.L1ac1af:
	cmp r12d, 129
	je .L1ac1c2
	cmp r12d, 125
	jne .L1ac59d
.L1ac1c2:
	movsxd rcx, dword ptr [rip + open_model_list_id]
	mov edx, dword ptr [rip + vehicle_list_range]
	lea rax, [rip + pointer_23be60]
	cmp r12d, 129
	jne .L1ac339
	imul rdx, rcx, 24
	movzx esi, word ptr [rdx + rax + 14]
	cmp dword ptr [rbp - 56], esi
	jae .L1ac59d
	add rdx, rax
	movzx r13d, word ptr [rdx + 12]
	jmp .L1ac34b
.L1ac202:
	cmp dword ptr [rax + 123116], 1
	lea rcx, [rip + aReadingFolder]
	lea rax, [rip + aNoScriptsInPlu]
	cmove rax, rcx
	jmp .L1ab470
.L1ac220:
	mov r15d, dword ptr [rdx]
	mov edi, r15d
	call find_or_queue_cached_entry
	mov edi, r15d
	mov r12, rax
	call lookup_name_override
	test eax, eax
	lea rcx, [rip + data_25fea9]
	lea rax, [rip + data_25e0d0]
	cmove rax, rcx
	lea rcx, [rip + data_2ebcf0]
	movzx edx, byte ptr [r13 + rcx]
	mov ecx, r13d
.L1ac25a:
	mov rdi, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241430]
	lea rsi, [rip + menu_pages_pointer_23d040]
	mov rdx, qword ptr [rsi + 8*rdx]
	mov dword ptr [rdi], 55553
	mov dword ptr [rdi + 4], ecx
	mov qword ptr [rdi + 8], rax
	and qword ptr [rdi + 16], 0
	vmovdqu xmmword ptr [rdi + 24], xmm0
	mov qword ptr [rdi + 40], rdx
	test r12, r12
	je .L1ab474
	push 96
	pop rsi
	mov r14, qword ptr [rbp - 64]
	mov rdx, r12
	mov rdi, r14
	call copy_text_escaping_markup
.L1ac2a7:
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax + 8], r14
	jmp .L1ab474
.L1ac2b4:
	add rcx, rax
	mov rax, qword ptr [rcx]
	imul rcx, qword ptr [rbp - 80], 48
.L1ac2bf:
	vmovdqu ymm0, ymmword ptr [rax + rcx]
	vmovups ymm1, ymmword ptr [rax + rcx + 16]
	mov rbx, qword ptr [rbp - 48]
.L1ac2ce:
	vmovups ymmword ptr [rbx + 16], ymm1
	vmovdqu ymmword ptr [rbx], ymm0
	jmp .L1ab474
.L1ac2dc:
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 8594587648
	lea rcx, [rip + menu_pages_data_2567db]
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rcx
	and qword ptr [rbx + 16], 0
.L1ac2fd:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_240fb0]
	jmp .L1ac9e5
.L1ac30a:
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + block_241f20]
	lea rax, [rip + aBackUpYourSave]
	mov qword ptr [rbx], 5
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
	lea rax, [rip + aTheGameAutosav]
	jmp .L1ac880
.L1ac339:
	mov esi, edx
	shr esi, 16
	cmp dword ptr [rbp - 56], esi
	jae .L1ac59d
	movzx r13d, dx
.L1ac34b:
	mov rsi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 64]
	imul rcx, rcx, 24
	add r13d, dword ptr [rbp - 56]
	mov qword ptr [rsi], 327680
	mov qword ptr [rsi + 8], rdx
	and qword ptr [rsi + 16], 0
	vmovd xmm0, dword ptr [rcx + rax + 8]
	mov edi, r13d
	vpslldq xmm0, xmm0, 12
	vmovdqu xmmword ptr [rsi + 24], xmm0
	and qword ptr [rsi + 40], 0
	lea rsi, [rbp - 448]
	call read_list_entry_row
	test eax, eax
	je .L1ab474
	movzx eax, word ptr [rbp - 448]
	cmp r12d, 129
	jne .L1ac803
	cmp eax, 327
	mov eax, dword ptr [rbp - 440]
	mov r13d, dword ptr [rbp - 444]
	setne cl
	test eax, eax
	sete dl
	or dl, cl
	mov ecx, 65535
	sub ecx, r13d
	setb sil
	or sil, dl
	cmp eax, ecx
	seta cl
	or cl, sil
	test cl, 1
	jne .L1ab474
	mov rcx, qword ptr [rbp - 48]
	shl eax, 16
	or r13d, eax
	mov word ptr [rcx], 32001
	jmp .L1ac81d
.L1ac3fb:
	mov rcx, qword ptr [rbp - 48]
	cmp eax, 1
	cmove r12d, eax
	mov qword ptr [rcx + 40], r13
	cmp r12d, 2
	je .L1ac920
	cmp r12d, 1
	je .L1ac8fb
	test r12d, r12d
	jne .L1ac96c
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + menu_pages_data_2644cc]
	mov rdi, r13
	mov edx, 16384
	mov qword ptr [rcx + 8], rax
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 56]
	movzx esi, word ptr [rax + 8*rcx + 8]
	call append_count_fraction
	jmp .L1ab474
.L1ac455:
	mov r15d, dword ptr [r13 - 4]
	mov rdi, qword ptr [rbp - 64]
	lea rsi, [rip + menu_pages_data_26517e]
	call append_string
	mov rdi, rax
	mov esi, r15d
	call append_number
	lea rsi, [rip + data_265711]
	mov rdi, rax
	call append_string
	push 80
	pop rsi
	mov rdi, rax
	mov rdx, r13
	call copy_text_escaping_markup
	test r15d, r15d
	je .L1ac4d1
	mov eax, dword ptr [r13 - 4]
	cmp r15d, eax
	jne .L1ac4d1
	mov rbx, qword ptr [rbp - 48]
	vmovaps xmm0, xmmword ptr [rip + menu_pages_block_240fb0]
	neg r15d
	lea rax, [rip + aUnloadMap]
	mov dword ptr [rbx], 4325376
	mov dword ptr [rbx + 4], r15d
.L1ac4bf:
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
	mov rax, qword ptr [rbp - 64]
	jmp .L1ac880
.L1ac4d1:
	cmp r12d, 79
	setne al
	cmp dword ptr [rbp - 56], 0
	setne cl
	or al, cl
	mov byte ptr [rbp - 120], cl
	je .L1ac524
	mov eax, r12d
	mov rcx, qword ptr [rbp - 56]
	xor ecx, 1
	xor eax, 79
	or ecx, eax
	jne .L1ac583
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + block_241f20]
	movabs rax, 180392034304
	lea rcx, [rip + aDeleteSpawnedP]
.L1ac518:
	mov qword ptr [rbx], rax
.L1ac51b:
	mov qword ptr [rbx + 8], rcx
	jmp .L1ac9e0
.L1ac524:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_242100]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aCrossOnAFavori]
	mov qword ptr [rbx], 4
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + wardrobe_filter_setting]
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + menu_pages_pointer_23d0b0]
	jmp .L1ac880
.L1ac559:
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	mov dword ptr [rbx], 4587520
	mov dword ptr [rbx + 4], eax
	lea rax, [rip + data_25fea9]
.L1ac571:
	mov qword ptr [rbx + 8], rax
.L1ac575:
	and qword ptr [rbx + 16], 0
.L1ac57a:
	vpxor xmm0, xmm0, xmm0
	jmp .L1ac9e5
.L1ac583:
	cmp r12d, 115
	jne .L1ac7a2
	push 3
	pop rdi
	call count_search_matches
	test eax, eax
	je .L1ac9f4
.L1ac59d:
	mov edi, r12d
	call count_special_page_rows
	test eax, eax
	je .L1aca26
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	and dword ptr [rcx], 0
	mov dword ptr [rcx + 4], eax
	mov qword ptr [rcx + 8], rdx
	and qword ptr [rcx + 16], 0
	vmovdqu xmmword ptr [rcx + 24], xmm0
	and qword ptr [rcx + 40], 0
	mov byte ptr [rdx], 0
	cmp r12d, 72
	je .L1ac6f8
	cmp r12d, 65
	jne .L1ac749
	lea rsi, [rbp - 448]
	mov rdi, qword ptr [rbp - 56]
	and qword ptr [rsi], 0
	call get_catalog_model_name
	test rax, rax
	je .L1ad7ac
	mov rbx, qword ptr [rbp - 48]
	mov byte ptr [rbx + 2], 54
	push 6
	pop rdi
	call count_search_matches
	xor ecx, ecx
	cmp dword ptr [rbp - 56], eax
	mov eax, 14630035
	cmovge eax, ecx
	mov dword ptr [rbx + 36], eax
	mov rsi, qword ptr [rbp - 448]
	jmp .L1ac740
.L1ac636:
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + block_241f20]
	lea rcx, [rip + aStatus]
	mov rax, qword ptr [rip + world_change_definition]
	jmp .L1ac870
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 4299620352
	lea rcx, [rip + aReplayPressTwi]
	mov qword ptr [rbx], rax
	jmp .L1abd76
	cmp dword ptr [rip + int_2cab28], eax
	jne .L1ac856
	mov rax, qword ptr [rip + world_change_definition]
	jmp .L1ac85d
	lea rcx, [rip + data_2ebd70]
	lea rdx, [rip + menu_pages_data_28180c]
	mov rbx, qword ptr [rbp - 48]
	movzx eax, byte ptr [rax + rcx]
	xor ecx, ecx
	cmp al, 5
	cmovb ecx, eax
	movzx eax, cl
	lea rcx, [rip + aWhoCanPlayIt]
	movsxd rax, dword ptr [rdx + 4*rax]
	mov qword ptr [rbx], 5
	add rax, rdx
.L1ac6bf:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241430]
	jmp .L1ac877
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aRestoreUndoesT]
	jmp .L1ac6e4
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNotMoneyItemsO]
.L1ac6e4:
	mov qword ptr [rbx], 5
	vmovdqa xmm0, xmmword ptr [rip + block_241f20]
	jmp .L1abc4b
.L1ac6f8:
	mov eax, dword ptr [rip + current_menu_page]
	cmp eax, 2
	jne .L1ac764
	mov rbx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 80]
	lea rsi, [rbp - 448]
	mov word ptr [rbx], 18689
	mov dword ptr [rbx + 36], 3868731164
	shl rcx, 5
	mov rax, qword ptr [rip + spooner_catalog_categories]
	vmovdqu xmm0, xmmword ptr [rax + rcx + 8]
	vmovdqa xmmword ptr [rsi], xmm0
	mov rax, qword ptr [rax + rcx + 24]
	mov qword ptr [rsi + 16], rax
	mov byte ptr [rsi + 24], 0
.L1ac740:
	mov rdi, qword ptr [rbp - 64]
	jmp .L1aba8b
.L1ac749:
	mov eax, dword ptr [rip + current_menu_page]
	cmp r12d, 73
	sete cl
	cmp eax, 2
	setne dl
	test cl, dl
	je .L1ac88e
.L1ac764:
	mov ecx, eax
	sar eax, 31
	neg ecx
	and eax, ecx
	lea rcx, [rip + menu_pages_data_281854]
	jmp .L1abc37
.L1ac779:
	cmp dword ptr [rax], 0
	lea rax, [rip + aReading_0]
	lea rcx, [rip + aNoModelsInThis]
	cmovs rcx, rax
.L1ac78e:
	mov rbx, qword ptr [rbp - 48]
.L1ac792:
	mov qword ptr [rbx], 5
	mov qword ptr [rbx + 8], rcx
	jmp .L1ae1ee
.L1ac7a2:
	mov eax, r12d
	xor eax, 113
	or eax, dword ptr [rbp - 56]
	je .L1ac9bc
	cmp r12d, 113
	jne .L1acc51
	mov rax, qword ptr [rbp - 56]
	lea edi, [rax - 1]
	call get_favourite_vehicle_index
	test eax, eax
	jns .L1ac59d
	push 1
	pop r13
	mov edi, r13d
	call count_search_matches
	mov rbx, qword ptr [rbp - 48]
	test eax, eax
	lea rax, [rip + aNoFavouritesYe]
	lea rcx, [rip + aVehicleNotInTh]
	vpxor xmm0, xmm0, xmm0
	cmove rcx, rax
	mov qword ptr [rbx], 5
	jmp .L1aaf05
.L1ac803:
	cmp eax, 326
	ja .L1ab474
	mov rax, qword ptr [rbp - 48]
	add r13d, 16
	add rax, 2
	mov byte ptr [rax], 77
.L1ac81d:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 4], r13d
	jmp .L1ab474
.L1ac82a:
	mov r14, qword ptr [rbp - 64]
	mov esi, dword ptr [rip + spawn_file_total_count]
	sub esi, dword ptr [rip + spawn_file_progress_count]
	add r14, 96
	mov rdi, r14
	call append_number
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aMoreFilesNotSh]
	jmp .L1abdca
.L1ac856:
	lea rax, [rip + data_25feb6]
.L1ac85d:
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + block_241f20]
	lea rcx, [rip + aStatus]
.L1ac870:
	mov qword ptr [rbx], 5
.L1ac877:
	mov qword ptr [rbx + 8], rcx
.L1ac87b:
	and qword ptr [rbx + 16], 0
.L1ac880:
	vmovdqu xmmword ptr [rbx + 24], xmm0
.L1ac885:
	mov qword ptr [rbx + 40], rax
	jmp .L1ab474
.L1ac88e:
	cmp r12d, 73
	jne .L1aca04
	mov rdi, qword ptr [rbp - 56]
	call get_table_record_by_key
	test rax, rax
	je .L1ace1a
	mov rcx, qword ptr [rax + 40]
	lea rsi, [rbp - 448]
	lea r12, [rbp - 256]
	mov rdi, r12
	mov qword ptr [rsi + 32], rcx
	vmovdqu ymm0, ymmword ptr [rax + 8]
	vmovdqu ymmword ptr [rsi], ymm0
	mov byte ptr [rsi + 40], 0
	vzeroupper
	call copy_object_short_name
	mov r15, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r12
	add r15d, 1048576
	mov byte ptr [rbx + 2], 55
	mov dword ptr [rbx + 4], r15d
	jmp .L1aba8b
.L1ac8fb:
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + aPeakMemoryKib]
	mov qword ptr [rcx + 8], rax
	mov dword ptr [rcx + 36], 2077545428
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 56]
	movzx esi, word ptr [rax + 8*rcx + 10]
	jmp .L1ac95f
.L1ac920:
	mov rsi, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 48]
	lea rax, [rip + aHudCommands]
	lea rcx, [rip + aHudSkipped]
	mov r8d, 2334953135
	cmp byte ptr [rsi + 8*rdi + 13], 0
	cmove rcx, rax
	mov eax, 53787486
	cmove r8d, eax
	mov qword ptr [rdx + 8], rcx
	mov dword ptr [rdx + 36], r8d
	movzx esi, byte ptr [rsi + 8*rdi + 12]
.L1ac95f:
	mov rdi, r13
.L1ac962:
	call append_number
	jmp .L1ab474
.L1ac96c:
	mov rdx, qword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 72]
	mov r14, qword ptr [rbp - 56]
	lea rax, [rip + aSkippedHudFram]
	mov ecx, 2334953135
	mov rdi, r13
	mov qword ptr [rdx + 8], rax
	mov eax, 4239529510
	movzx esi, word ptr [rbx + 8*r14 + 14]
	test esi, esi
	cmove ecx, eax
	mov dword ptr [rdx + 36], ecx
	call append_number
	cmp word ptr [rbx + 8*r14 + 14], -1
	jne .L1ab474
	lea rsi, [rip + text_25fec2]
	jmp .L1aba88
.L1ac9bc:
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 176097067008
	mov qword ptr [rbx], rax
	lea rax, [rip + aFavoriteCurren_0]
.L1ac9d4:
	mov qword ptr [rbx + 8], rax
.L1ac9d8:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_240fc0]
.L1ac9e0:
	and qword ptr [rbx + 16], 0
.L1ac9e5:
	vmovdqu xmmword ptr [rbx + 24], xmm0
.L1ac9ea:
	and qword ptr [rbx + 40], 0
	jmp .L1ab474
.L1ac9f4:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNoModelsYet]
	jmp .L1ae1e3
.L1aca04:
	lea eax, [r12 - 74]
	cmp eax, 3
	jbe .L1ace3f
	cmp r12d, 95
	je .L1ad427
	cmp r12d, 98
	je .L1ad31a
.L1aca26:
	cmp r12d, 121
	je .L1acb9d
	cmp r12d, 122
	je .L1acbf3
	cmp r12d, 123
	je .L1acacf
	cmp r12d, 150
	je .L1aca95
	cmp r12d, 161
	jne .L1acb24
	cmp dword ptr [rbp - 56], 2
	je .L1acec1
	cmp dword ptr [rbp - 56], 1
	je .L1ace9b
	cmp dword ptr [rbp - 56], 0
	jne .L1aceeb
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 17184653312
	mov qword ptr [rbx], rax
	lea rax, [rip + aStopAllAnimati]
	jmp .L1ac571
.L1aca95:
	cmp dword ptr [rip + nearby_ped_count], 0
	sete al
	cmp dword ptr [rbp - 56], 64
	setae cl
	or cl, al
	cmp cl, 1
	jne .L1accd6
	cmp dword ptr [rip + nearby_list_refresh_flags], 0
	lea rax, [rip + aNoPedsNearby]
	lea rcx, [rip + aLookingForPeds]
	cmove rcx, rax
	jmp .L1ac78e
.L1acacf:
	mov rdi, qword ptr [rbp - 56]
	call get_nth_class_vehicle
	test eax, eax
	js .L1ad7ac
	mov r14d, eax
	mov eax, eax
	lea rcx, [rip + data_2668f0]
	shl rax, 4
	mov r15d, dword ptr [rax + rcx + 8]
	lea r12, [rcx + rax]
	mov edi, r15d
	call get_vehicle_name_by_hash
	test rax, rax
	je .L1acd55
	cmp byte ptr [rax], 0
	je .L1acd55
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rax
	call append_string
	jmp .L1acd78
.L1acb24:
	lea eax, [r12 - 100]
	cmp eax, 7
	ja .L1aeb5e
	mov ecx, 131
	bt ecx, eax
	jae .L1aeb5e
	mov rax, qword ptr [rbp - 64]
	xor r13d, r13d
	mov byte ptr [rax], 0
	cmp r12d, 100
	jne .L1ad1be
	mov eax, dword ptr [rip + weapon_editor_target_kind]
	cmp eax, 2
	je .L1acb71
	xor r14d, r14d
	cmp dword ptr [rip + weapon_editor_target_kind], 0
	setne r14b
	shl r14d, 2
.L1acb71:
	cmp dword ptr [rbp - 56], r14d
	jae .L1acf77
	mov rax, qword ptr [rbp - 56]
	add eax, 5
	mov qword ptr [rbp - 56], rax
	mov eax, dword ptr [rip + weapon_editor_target_kind]
	cmp eax, 2
	jne .L1ad180
	push -5
	pop rax
	jmp .L1ad193
.L1acb9d:
	cmp dword ptr [rbp - 56], 4
	ja .L1acfad
	mov rcx, qword ptr [rbp - 80]
	lea rax, [rip + jpt_1ACBB9]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	cmp dword ptr [rip + handling_slider_state], 0
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241810]
	lea rax, [rip + aOn_0]
	lea rcx, [rip + data_265828]
	lea rdx, [rip + aCarSOwnHandlin]
	mov qword ptr [rbx], 5373952
	mov qword ptr [rbx + 8], rdx
	jmp .L1ae343
.L1acbf3:
	cmp dword ptr [rbp - 56], 0
	je .L1acd94
	mov edx, dword ptr [rip + int_2f66bc]
	lea rcx, [rip + data_265828]
	mov al, 5
	test edx, edx
	je .L1acf5e
	xor r14d, r14d
	lea rdi, [rip + aNoEngineSounds]
	lea rdx, [rip + vehicle_class_has_entries]
	xor r12d, r12d
.L1acc28:
	cmp r12, 24
	je .L1acf4f
	movzx r13d, byte ptr [r12 + rdx]
	test r13d, r13d
	je .L1acc4c
	mov rsi, qword ptr [rbp - 56]
	dec esi
	mov qword ptr [rbp - 56], rsi
	je .L1ad124
.L1acc4c:
	inc r12
	jmp .L1acc28
.L1acc51:
	mov eax, r12d
	xor eax, 114
	or eax, dword ptr [rbp - 56]
	je .L1acde5
	cmp r12d, 114
	jne .L1ad0b5
	mov rax, qword ptr [rbp - 56]
	lea esi, [rax - 1]
	push 2
	pop rdi
	call find_nth_saved_item
	test eax, eax
	js .L1ad517
	mov rcx, qword ptr [rip + favorite_vehicle_list]
	mov eax, eax
	mov rdi, qword ptr [rbp - 64]
	lea rsi, [rbp - 448]
	shl rax, 5
	vmovdqu ymm0, ymmword ptr [rcx + rax + 16]
	xor eax, eax
	vmovdqu ymmword ptr [rsi], ymm0
	mov byte ptr [rsi + 11], al
	mov byte ptr [rsi + 31], al
	vzeroupper
	call format_place_label
	mov r15, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
	add r15d, 65541
	mov byte ptr [rbx + 2], 53
	mov dword ptr [rbx + 4], r15d
	mov dword ptr [rbx + 36], 14630035
	jmp .L1ab474
.L1accd6:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241e30]
	mov rcx, qword ptr [rbp - 80]
	mov rbx, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 64]
	lea rax, [rip + data_2efc70]
	lea rax, [rax + 4*rcx]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rdi
	mov qword ptr [rbx + 16], rax
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	imul rbx, rcx, 24
	mov rdx, qword ptr [rip + nearby_ped_list]
	movsx esi, word ptr [rdx + rbx + 16]
	add rdx, rbx
	call build_ped_display_name
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov rcx, qword ptr [rip + nearby_ped_list]
	mov rdi, rax
	movsx esi, word ptr [rcx + rbx + 18]
	call append_number
	lea rsi, [rip + menu_pages_data_262524]
	jmp .L1aba88
.L1acd55:
	lea rdi, [rip + aVehicle]
	call translate_text
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rax
	call append_string
	mov rdi, rax
	mov esi, r15d
	call append_hex_number
.L1acd78:
	movzx r12d, byte ptr [r12 + 12]
	inc r14d
	mov dl, 84
	xor eax, eax
	xor esi, esi
.L1acd87:
	lea rcx, [rip + menu_pages_data_281950]
	mov edi, dword ptr [rcx + 4*r12]
	jmp .L1acdad
.L1acd94:
	lea rax, [rip + aRestoreEngineS]
	mov edi, 3222438373
	mov dl, 84
	xor esi, esi
	xor r14d, r14d
	mov qword ptr [rbp - 64], rax
	xor eax, eax
.L1acdad:
	xor ecx, ecx
.L1acdaf:
	mov rbx, qword ptr [rbp - 48]
	vpxor xmm0, xmm0, xmm0
	mov byte ptr [rbx], al
	mov byte ptr [rbx + 1], sil
	mov byte ptr [rbx + 2], dl
	mov rdx, qword ptr [rbp - 64]
	mov byte ptr [rbx + 3], 0
	mov dword ptr [rbx + 4], r14d
	mov qword ptr [rbx + 8], rdx
	vmovdqu xmmword ptr [rbx + 16], xmm0
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], edi
.L1acddc:
	mov qword ptr [rbx + 40], rcx
	jmp .L1ab474
.L1acde5:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241820]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + menu_pages_data_251240]
	mov qword ptr [rbx], 4
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + int_2cb930]
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + menu_pages_pointer_23d0d0]
	jmp .L1ac880
.L1ace1a:
	mov r15, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + data_25fea9]
	add r15d, 1048576
	mov dword ptr [rbx], 3604480
	mov dword ptr [rbx + 4], r15d
	jmp .L1ac571
.L1ace3f:
	lea rcx, [rip + jpt_1ACE4D]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	imul rdx, qword ptr [rbp - 80], 12
	mov rax, qword ptr [rbp - 48]
	lea rcx, [rip + text_26ea10]
	mov word ptr [rax], 19201
	mov edi, dword ptr [rdx + rcx]
	call get_weapon_name
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov rbx, rax
	push -1
	pop rsi
	mov rdi, qword ptr [rbp - 56]
.L1ace91:
	call map_row_to_option_index
	jmp .L1ae095
.L1ace9b:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aKeepEarlierAni]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + int_2ca894]
.L1aceb8:
	mov qword ptr [rbx + 16], rax
	jmp .L1ac57a
.L1acec1:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241f30]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aTargetGuard0Al]
	mov qword ptr [rbx], 3
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + animation_target_limit]
	jmp .L1abb90
.L1aceeb:
	mov rax, qword ptr [rbp - 56]
	add eax, -3
	cmp eax, dword ptr [rip + guard_list_row_count]
	jge .L1ad170
	mov r15, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	mov eax, eax
	imul rax, rax, 88
	add r15d, 61
	mov dword ptr [rbx], 4784128
	lea rsi, [rdi + 72]
	mov dword ptr [rbx + 4], r15d
	mov qword ptr [rbx + 8], rdi
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	mov rcx, qword ptr [rip + guard_list_rows]
	lea rdx, [rcx + rax + 16]
.L1acf45:
	call copy_utf8_string
	jmp .L1ab474
.L1acf4f:
	mov qword ptr [rbp - 64], rdi
	xor esi, esi
	xor edx, edx
	xor edi, edi
	jmp .L1acdaf
.L1acf5e:
	lea rdx, [rip + aReadingEngineS]
	xor esi, esi
	xor r14d, r14d
	xor edi, edi
	mov qword ptr [rbp - 64], rdx
	xor edx, edx
	jmp .L1acdaf
.L1acf77:
	mov eax, dword ptr [rip + weapon_editor_target_kind]
	cmp eax, 2
	jne .L1ad1aa
	push -5
	pop r13
	jmp .L1ad1be
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 112]
	mov byte ptr [rbx], 6
	and dword ptr [rax + 3], 0
	and dword ptr [rax], 0
	lea rax, [rip + menu_pages_data_24df2e]
	jmp .L1af22d
.L1acfad:
	mov rax, qword ptr [rbp - 56]
	lea r13d, [rax - 5]
	call count_fourth_list
	test eax, eax
	je .L1ad463
	call count_fourth_list
	jmp .L1ad466
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 4300341248
	mov qword ptr [rbx], rax
	lea rax, [rip + aRememberThisCa]
	jmp .L1ac9d4
	cmp dword ptr [rip + handling_vehicle_record_id], 0
	je .L1ad4bc
	mov edi, dword ptr [rip + handling_vehicle_record_id]
	call get_vehicle_name_by_hash
	jmp .L1ad4be
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 214753738752
	mov qword ptr [rbx], rax
	lea rax, [rip + aFavoriteThisCa]
	jmp .L1ac9d4
.L1ad023:
	cmp dword ptr [rip + spawn_file_page_id], 0
	jne .L1ad03c
	mov rax, qword ptr [rbp - 48]
	mov word ptr [rax], 63489
	mov byte ptr [rax + 2], 0
	mov dword ptr [rax + 4], ebx
.L1ad03c:
	mov rax, qword ptr [rip + spawn_file_list_data]
	mov rcx, qword ptr [rbp - 120]
	cmp byte ptr [rax + rcx + 2184], 0
	je .L1ab474
	mov r14, qword ptr [rbp - 64]
	lea rdi, [rip + menu_pages_data_2474d9]
	lea r15, [r14 + 96]
	add r14, 120
	call translate_text
	mov rdi, r15
	mov rsi, r14
	mov rdx, rax
	call copy_utf8_string
	lea rsi, [rip + data_265711]
	mov rdi, rax
	call append_string
	mov rcx, qword ptr [rip + spawn_file_list_data]
	mov rdx, qword ptr [rbp - 120]
	lea rdx, [rcx + rdx + 2184]
	push 70
	pop rsi
	mov rdi, rax
	call copy_text_escaping_markup
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax + 40], r15
	jmp .L1ab474
.L1ad0b5:
	cmp r12d, 124
	sete al
	cmp dword ptr [rbp - 56], 15
	setb cl
	and cl, al
	cmp cl, 1
	jne .L1ac1af
	imul rax, qword ptr [rbp - 80], 24
	mov r15, qword ptr [rbp - 56]
	mov edx, 285
	xor esi, esi
	lea rcx, [rip + pointer_23be60]
	mov rbx, qword ptr [rbp - 48]
	bt rdx, r15
	setae sil
	lea edx, [4*rsi + 125]
	mov rsi, qword ptr [rax + rcx]
	mov byte ptr [rbx], 1
	mov byte ptr [rbx + 1], dl
	and word ptr [rbx + 2], 0
	mov dword ptr [rbx + 4], r15d
	mov qword ptr [rbx + 8], rsi
	and qword ptr [rbx + 16], 0
	vmovd xmm0, dword ptr [rax + rcx + 8]
.L1ad11a:
	vpslldq xmm0, xmm0, 12
	jmp .L1ac9e5
.L1ad124:
	mov edi, r12d
	call get_vehicle_class_name
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov esi, r13d
	call append_number
	lea rsi, [rip + data_264efd]
	mov rdi, rax
	call append_string
	mov sil, 123
	mov al, 1
	xor edx, edx
	mov r14d, r12d
	jmp .L1acd87
.L1ad170:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNothingIsPlayi]
	jmp .L1ae1e3
.L1ad180:
	xor eax, eax
	cmp dword ptr [rip + weapon_editor_target_kind], 0
	sete al
	lea eax, [4*rax - 4]
.L1ad193:
	mov r15, qword ptr [rbp - 56]
	lea rcx, [rip + menu_pages_data_23d1e0]
	add r15d, eax
	imul rax, r15, 48
	jmp .L1ac2bf
.L1ad1aa:
	xor eax, eax
	cmp dword ptr [rip + weapon_editor_target_kind], 0
	sete al
	lea r13d, [4*rax - 4]
.L1ad1be:
	mov rbx, qword ptr [rip + weapon_editor_data]
	mov eax, dword ptr [rbx]
	cmp eax, 2
	jne .L1ad20d
	add r13d, dword ptr [rbp - 56]
	cmp r12d, 100
	jne .L1ad230
	lea rdi, [rbp - 448]
	call build_grouped_row_layout
	cmp r13d, eax
	jge .L1ad7ac
	movsxd rax, r13d
	movsx r14d, byte ptr [rbp + rax - 448]
	test r14d, r14d
	js .L1ae0e0
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 64]
	mov edx, r14d
	jmp .L1ad250
.L1ad20d:
	cmp r12d, 100
	jne .L1ad25a
	cmp eax, -2
	je .L1ad537
	test eax, eax
	jne .L1ad543
	lea rax, [rip + aReadingTheWeap]
	jmp .L1ae1df
.L1ad230:
	cmp r12d, 107
	jne .L1ad266
	mov edi, r13d
	call get_nth_entry_of_type
	test eax, eax
	js .L1ad7ac
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 64]
	mov edx, eax
.L1ad250:
	call build_mod_part_row
	jmp .L1ab474
.L1ad25a:
	lea rax, [rip + aWeaponChangedG]
	jmp .L1ae1df
.L1ad266:
	mov r15, qword ptr [rip + weapon_mod_option_list]
	cmp dword ptr [r15 + 4], 0
	je .L1ad527
	movsxd rax, dword ptr [rip + selected_list_owner_id]
	mov qword ptr [rbp - 104], rax
	cmp dword ptr [r15], eax
	jne .L1ad527
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 64]
	mov edx, r13d
	sub edx, dword ptr [r15 + 8]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rax], 3997696
	mov dword ptr [rax + 4], r13d
	mov qword ptr [rax + 8], rcx
	and qword ptr [rax + 16], 0
	lea rcx, [rip + data_265828]
	vmovdqu xmmword ptr [rax + 24], xmm0
	mov qword ptr [rax + 40], rcx
	mov dword ptr [rbp - 88], edx
	test edx, edx
	js .L1ae6b9
	mov eax, dword ptr [rbp - 88]
	cmp eax, dword ptr [r15 + 4]
	jge .L1aeb51
	mov r13d, dword ptr [rbp - 88]
	xor r14d, r14d
	mov rbx, r13
.L1ad2e4:
	sub r13, 1
	jb .L1aeaf1
	mov edi, dword ptr [r15 + 4*r13 + 12]
	call remap_component_hash
	mov edi, eax
	lea rsi, [rbp - 448]
	call find_component_definition
	mov r15, qword ptr [rip + weapon_mod_option_list]
	test eax, eax
	jne .L1aeaf5
	inc r14d
	jmp .L1ad2e4
.L1ad31a:
	cmp dword ptr [rbp - 56], 5
	jb .L1ad649
	push 64
	pop rax
	mov qword ptr [rbp - 88], rax
	mov rbx, qword ptr [rip + current_page_row_table]
	lea rcx, [rip + spawned_ped_slot_ids]
	xor r13d, r13d
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 104], rcx
	add eax, -5
.L1ad347:
	cmp r13, 512
	je .L1aca26
	mov rcx, qword ptr [rbx + r13 + 8]
	or rcx, qword ptr [rbx + r13]
	je .L1ad368
	sub eax, 1
	jb .L1ae4a4
.L1ad368:
	mov rcx, qword ptr [rbp - 88]
	add r13, 16
	inc ecx
	mov qword ptr [rbp - 88], rcx
	add qword ptr [rbp - 104], 2
	jmp .L1ad347
	mov edi, dword ptr [rip + edited_weapon_index]
	mov rsi, qword ptr [rbp - 56]
	call map_row_to_option_index
	test eax, eax
	js .L1ad7ac
	mov rbx, qword ptr [rbp - 48]
	mov ecx, eax
	mov edi, eax
	add ecx, 2097152
	mov byte ptr [rbx + 2], 55
	mov dword ptr [rbx + 4], ecx
	call get_catalog_entry_name
.L1ad3ae:
	mov rdi, qword ptr [rbp - 64]
.L1ad3b2:
	mov rsi, rax
	jmp .L1aba8b
	cmp dword ptr [rip + spawned_history_count], 0
	je .L1ae159
	mov rbx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 80]
	lea rax, [rip + spawned_history_entries]
	lea rcx, [rip + menu_pages_data_281840]
	mov rdi, qword ptr [rbp - 64]
	mov word ptr [rbx], 19713
	movzx esi, byte ptr [rax + 2*rdx]
	mov ecx, dword ptr [rcx + 4*rsi]
	mov dword ptr [rbx + 36], ecx
	movzx edx, byte ptr [rax + 2*rdx + 1]
	call format_spawned_entry_label
	jmp .L1ab474
	call get_page_condition_flags
	mov edi, eax
	mov rsi, qword ptr [rbp - 56]
	call get_nth_allowed_item
	test eax, eax
	js .L1ad7ac
	lea ecx, [rax - 40]
	mov qword ptr [rbp - 56], rcx
	cmp ecx, 19
	ja .L1ae298
.L1ad427:
	cmp dword ptr [rbp - 56], 7
	jb .L1ad55d
	mov r15, qword ptr [rbp - 56]
	add r15d, -7
	cmp r15d, 5
	ja .L1ae7f1
	lea rax, [rip + jpt_1AD451]
	movsxd rcx, dword ptr [rax + 4*r15]
	add rcx, rax
	jmp rcx
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aMoveWithCamera]
	jmp .L1ae2bf
.L1ad463:
	push 1
	pop rax
.L1ad466:
	cmp r13d, eax
	jge .L1ad4a5
	push 4
	pop rdi
	mov esi, r13d
	call find_nth_saved_item
	test eax, eax
	js .L1ad6cb
	mov r15d, eax
	mov rax, qword ptr [rip + favorite_vehicle_list]
	mov r12d, r15d
	shl r12, 5
	cmp byte ptr [rax + r12 + 28], 0
	je .L1ae2d6
	lea rsi, [rax + r12 + 28]
	jmp .L1ae2f9
.L1ad4a5:
	call count_fourth_list
	test eax, eax
	je .L1ad6db
	call count_fourth_list
	jmp .L1ad6de
.L1ad4bc:
	xor eax, eax
.L1ad4be:
	mov rdi, qword ptr [rbp - 64]
	test rax, rax
	lea rsi, [rip + data_265828]
	lea r15, [rip + data_25fea9]
	cmovne rsi, rax
	cmovne r15, rdi
	call append_string
	cmp dword ptr [rip + handling_vehicle_record_id], 0
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_242390]
	movabs rcx, 8595308544
	lea rax, [rip + data_256c94]
	mov qword ptr [rbx], rcx
	lea rcx, [rip + aUseRememberedH]
	cmovne rax, r15
	jmp .L1ac877
.L1ad517:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNoFavouritesYe_0]
	jmp .L1ae1e3
.L1ad527:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aReading_0]
	jmp .L1ae1e3
.L1ad537:
	lea rax, [rip + aNoSuchBodyguar]
	jmp .L1ae1df
.L1ad543:
	cmp dword ptr [rip + weapon_editor_target_kind], 0
	lea rcx, [rip + aHoldAGunToEdit]
	lea rax, [rip + aNoGunToEditInI]
	jmp .L1ae1db
.L1ad55d:
	cmp dword ptr [rbp - 56], 0
	je .L1ae3ef
	mov rax, qword ptr [rbp - 56]
	mov ecx, dword ptr [rip + settings_counter_value]
	lea esi, [rax - 1]
	push 2
	pop rax
	cmp dword ptr [rip + note_page_selection], 0
	js .L1ad592
	mov edx, dword ptr [rip + note_page_selection]
	cmp edx, 4
	jg .L1ad592
	movsxd rax, dword ptr [rip + note_page_selection]
.L1ad592:
	cmp dword ptr [rbp - 56], 4
	mov esi, esi
	lea r13, [rip + menu_pages_data_281864]
	mov rbx, qword ptr [rbp - 48]
	lea r8, [rip + menu_pages_data_281900]
	lea rdx, [rip + menu_pages_data_281920]
	mov r9d, 4284967296
	mov r10d, 180
	mov r12b, 2
	lea r15, [rip + menu_pages_pointer_23d140]
	movsxd r11, dword ptr [r13 + 4*rsi]
	cmovb rdx, r8
	mov r8d, 4294967116
	setb dil
	cmovb r8d, r9d
	mov r9d, 10000000
	cmovb r10d, r9d
	and dword ptr [rbx + 4], 0
	add dil, dil
	add r11, r13
	cmp ecx, 1999981
	sbb r12b, 0
	xor r14d, r14d
	cmp ecx, 666661
	lea rcx, [rip + menu_pages_data_281880]
	mov ecx, dword ptr [rcx + 4*rsi]
	mov rsi, qword ptr [r15 + 8*rsi]
	mov word ptr [rbx], 3
	mov byte ptr [rbx + 2], 0
	mov byte ptr [rbx + 3], dil
	movzx edi, r12b
	mov qword ptr [rbx + 8], r11
	cmovb edi, r14d
	mov qword ptr [rbx + 16], rsi
	mov dword ptr [rbx + 24], r8d
	mov dword ptr [rbx + 28], r10d
	shlx eax, dword ptr [rdx + 4*rax], edi
	mov dword ptr [rbx + 32], eax
	mov dword ptr [rbx + 36], ecx
	jmp .L1ac9ea
.L1ad649:
	cmp dword ptr [rbp - 56], 3
	ja .L1ae9be
	mov rcx, qword ptr [rbp - 80]
	lea rax, [rip + jpt_1AD665]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	mov ecx, dword ptr [rip + selected_object_page_flag]
	mov esi, dword ptr [rip + selected_object_page_flag]
	mov rbx, qword ptr [rbp - 48]
	xor edx, edx
	lea rax, [rip + selected_object_page_flag]
	mov r8d, 595080084
	lea rdi, [rip + aAttachTo]
	cmp ecx, 4
	mov qword ptr [rbx], 4
	mov qword ptr [rbx + 8], rdi
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + menu_pages_pointer_23d0e0]
	sete dl
	add edx, 3
	cmp esi, 3
	mov esi, 2968454036
	cmove esi, r8d
	and dword ptr [rbx + 24], 0
	mov dword ptr [rbx + 28], edx
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], esi
	jmp .L1ac885
.L1ad6cb:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNoneYetSquareO]
	jmp .L1ae1e3
.L1ad6db:
	push 1
	pop rax
.L1ad6de:
	cmp r13d, eax
	jne .L1ad701
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 112]
	mov byte ptr [rbx], 6
	and dword ptr [rax + 3], 0
	and dword ptr [rax], 0
	lea rax, [rip + aDriftCars]
	jmp .L1af22d
.L1ad701:
	not eax
	add r13d, eax
	cmp r13d, 5
	jg .L1ad7ac
	movsxd rax, r13d
	lea rcx, [rip + data_27b260]
	mov r15d, dword ptr [rcx + 4*rax]
	mov edi, r15d
	call get_vehicle_name_by_hash
	test rax, rax
	jne .L1ad737
	lea rdi, [rip + data_25fea9]
	call translate_text
.L1ad737:
	mov r14, qword ptr [rbp - 64]
	mov rsi, rax
	mov rdi, r14
	call append_string
	add r13d, 3
	push 4
	pop rdi
	mov esi, r15d
	xor edx, edx
	call find_favorite_index
	mov edi, dword ptr [rip + handling_slider_state]
	mov rbx, qword ptr [rbp - 48]
	test eax, eax
	mov eax, 14630035
	mov ecx, 2721654448
	lea rsi, [rip + aOn_0]
	lea rdx, [rip + data_265828]
	vpxor xmm0, xmm0, xmm0
	cmovns ecx, eax
	cmp edi, r15d
	mov dword ptr [rbx], 5373952
	mov dword ptr [rbx + 4], r13d
	mov qword ptr [rbx + 8], r14
	vmovdqu xmmword ptr [rbx + 16], xmm0
	cmove rdx, rsi
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], ecx
.L1ad7a3:
	mov qword ptr [rbx + 40], rdx
	jmp .L1ab474
.L1ad7ac:
	call get_radio_station_list
.L1ad7b1:
	lea eax, [r12 - 198]
	cmp eax, 2
	jb .L1ad7ff
	cmp r12d, 133
	je .L1ad9fa
	cmp r12d, 141
	je .L1ad8b9
	cmp r12d, 142
	je .L1ad919
	cmp r12d, 148
	je .L1ad958
	cmp r12d, 188
	jne .L1aee43
.L1ad7ff:
	call is_station_list_ready
	mov r14d, eax
	mov qword ptr [rbp - 104], 0
	test eax, eax
	je .L1ad81d
	call is_television_feed_alive
	mov r13d, eax
	jmp .L1ad820
.L1ad81d:
	xor r13d, r13d
.L1ad820:
	mov rax, qword ptr [rip + television_shared_data]
	mov qword ptr [rbp - 88], rax
	call get_television_shared_block
	mov rbx, rax
	test r13b, r13b
	je .L1ad846
	mov rax, qword ptr [rbp - 88]
	mov eax, dword ptr [rax + 4108]
	mov qword ptr [rbp - 104], rax
.L1ad846:
	mov eax, dword ptr [rip + television_station_index]
	mov dword ptr [rbp - 132], eax
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax], 0
	cmp r12d, 188
	je .L1ad9bb
	cmp r12d, 199
	jne .L1ada5a
	call get_station_count_1b5bcd
	mov r13d, dword ptr [rip + selected_list_entry]
	mov ebx, eax
	test r13d, r13d
	js .L1adb32
	xor r12d, r12d
.L1ad88d:
	cmp ebx, r12d
	je .L1adc30
	mov edi, r12d
	call get_screen_entry_count
	cmp eax, r13d
	jne .L1ad8b4
	mov rax, qword ptr [rbp - 56]
	sub eax, 1
	mov qword ptr [rbp - 56], rax
	jb .L1adb4f
.L1ad8b4:
	inc r12d
	jmp .L1ad88d
.L1ad8b9:
	mov rdx, qword ptr [rbp - 56]
	xor ecx, ecx
	xor r14d, r14d
	cmp edx, 5
	setb cl
	setae al
	lea ecx, [rcx + 4*rcx]
	lea ecx, [rdx + rcx - 5]
	cmp ecx, 3
	ja .L1ade24
	lea rdx, [rip + jpt_1AD8E9]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	xor eax, eax
	cmp dword ptr [rbp - 56], 5
	lea rcx, [rip + menu_pages_data_281a84]
	setae al
.L1ad8fb:
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
.L1ad902:
	mov rbx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 112]
	mov byte ptr [rbx], 6
	and dword ptr [rcx + 3], 0
	and dword ptr [rcx], 0
	jmp .L1af22d
.L1ad919:
	mov r13d, dword ptr [rip + title_page_variant]
	lea rcx, [rip + header_picture_load_states]
	and r13d, 1
	mov eax, r13d
	mov ebx, dword ptr [rcx + 4*rax]
	call is_helper_station_list_ready
	test eax, eax
	je .L1adc52
	mov rax, qword ptr [rip + picture_loader_shared]
	mov eax, dword ptr [rax + 4108]
	shl eax, 11
	and eax, 16773120
	jmp .L1adc54
.L1ad958:
	cmp qword ptr [rip + menu_image_hook_target], 0
	je .L1aee43
	mov rax, qword ptr [rip + menu_shared_list_data]
	mov rsi, qword ptr [rbp - 56]
	mov ecx, dword ptr [rax + 1504]
	mov edx, ecx
	sar edx, 31
	andn edx, edx, ecx
	xor ecx, ecx
.L1ad983:
	cmp rdx, rcx
	je .L1ade61
	test rcx, rcx
	je .L1ad9a3
	mov dil, byte ptr [rax + 4*rcx + 1024]
	cmp dil, byte ptr [rax + 4*rcx + 1020]
	je .L1ad9ac
.L1ad9a3:
	sub esi, 1
	jb .L1ade5a
.L1ad9ac:
	test esi, esi
	je .L1ade5c
	dec esi
	inc rcx
	jmp .L1ad983
.L1ad9bb:
	push 3
	pop rcx
	mov eax, dword ptr [rip + channel_filter_kind]
	cmp eax, 1
	sbb ecx, 0
	cmp dword ptr [rbp - 56], ecx
	jae .L1ada8e
	test eax, eax
	mov eax, 132
	mov ecx, 2118
	cmove ecx, eax
	mov rax, qword ptr [rbp - 56]
	lea eax, [4*rax]
	shrx edi, ecx, eax
	and edi, 14
	jmp .L1adaee
.L1ad9fa:
	cmp qword ptr [rip + menu_image_hook_target], 0
	je .L1aee43
	cmp dword ptr [rbp - 56], 0
	je .L1ae246
	mov rax, qword ptr [rbp - 56]
	lea ecx, [rax - 1]
	mov rax, qword ptr [rip + menu_search_data]
	cmp dword ptr [rax + 1516], 0
	je .L1ada38
	test ecx, ecx
	je .L1ae276
	mov rcx, qword ptr [rbp - 56]
	add ecx, -2
.L1ada38:
	mov edx, dword ptr [rax + 1508]
	test edx, edx
	je .L1ae229
	mov r15d, ecx
	sub r15d, 1
	jae .L1ae21f
	push -3
	jmp .L1ae471
.L1ada5a:
	cmp dword ptr [rbp - 56], 4
	jne .L1ada9c
	mov rbx, qword ptr [rbp - 48]
	xor eax, eax
	test r14d, r14d
	sete al
	lea eax, [rax + 4*rax]
	mov byte ptr [rbx], al
	mov word ptr [rbx + 1], 18432
	mov byte ptr [rbx + 3], 0
	mov dword ptr [rbx + 4], 2
	lea rax, [rip + aStop]
	jmp .L1ae1ea
.L1ada8e:
	cmp eax, 1
	mov rax, qword ptr [rbp - 56]
	mov edi, eax
	adc edi, 6
	jmp .L1adaee
.L1ada9c:
	mov rcx, qword ptr [rbp - 56]
	mov eax, ecx
	mov edi, ecx
	sub eax, 5
	jb .L1adaee
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rip + aM3uChannels]
	lea rdx, [rip + aCustomVideosEx]
	mov esi, 1795287611
	vpxor xmm0, xmm0, xmm0
	cmove rdx, rcx
	mov ecx, 53787486
	cmove esi, ecx
	mov dword ptr [rbx], 48129
.L1adad6:
	mov dword ptr [rbx + 4], eax
	mov qword ptr [rbx + 8], rdx
	vmovdqu xmmword ptr [rbx + 16], xmm0
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], esi
	jmp .L1ac9ea
.L1adaee:
	cmp edi, 8
	ja .L1adea5
	mov ecx, edi
	lea rdx, [rip + jpt_1ADB0E]
	mov rax, qword ptr [rbp - 104]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add eax, -3
	add rcx, rdx
	jmp rcx
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aCustomTv]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + tv_page_switch]
	jmp .L1aceb8
.L1adb32:
	call count_filtered_slots
	cmp dword ptr [rbp - 56], eax
	jae .L1adc30
	sub ebx, eax
	imul ebx, dword ptr [rip + channel_filter_kind]
	add ebx, dword ptr [rbp - 56]
	mov r12d, ebx
.L1adb4f:
	test r12d, r12d
	js .L1adc30
	mov esi, r12d
	lea rdi, [rbp - 256]
	shl esi, 6
	add esi, 2048
	push 64
	pop rdx
	mov ecx, dword ptr [rbp - 132]
	call read_station_data
	test eax, eax
	je .L1adc30
	mov rdi, qword ptr [rbp - 64]
	lea r15, [rbp - 256]
	mov esi, 192
	mov rdx, r15
	mov byte ptr [r15 + 51], 0
	call copy_printable_utf8
	mov rax, qword ptr [rbp - 88]
	mov ecx, dword ptr [rax + 20]
	mov dword ptr [rbp - 96], ecx
	mov ebx, dword ptr [rax + 4140]
	mov eax, dword ptr [rax + 24]
	mov r13b, byte ptr [r15 + 54]
	mov cl, byte ptr [r15 + 55]
	mov dword ptr [rbp - 56], eax
	add r13b, -3
	xor eax, eax
	test cl, 2
	mov byte ptr [rbp - 80], cl
	setne al
	cmp r13b, 2
	lea eax, [rax + 4*rax]
	push 5
	pop rcx
	cmovae ecx, eax
	movzx edi, word ptr [r15 + 52]
	lea rsi, [rbp - 192]
	mov dword ptr [rbp - 72], ecx
	mov r14d, dword ptr [rbp - 132]
	shl r14d, 12
	and r14d, 2147475456
	or r14d, r12d
	or r14d, 4096
	call get_channel_category_color
	cmp dword ptr [rbp - 96], r12d
	jne .L1ae37c
	xor ebx, dword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 104]
	xor ecx, 4
	or ecx, ebx
	jne .L1ae656
	lea rcx, [rip + aPlaying]
	jmp .L1ae685
.L1adc30:
	call get_station_count_1b5bcd
	test eax, eax
	lea rax, [rip + aNoChannels]
	lea rcx, [rip + data_25fea9]
.L1adc45:
	mov rbx, qword ptr [rbp - 48]
	cmove rcx, rax
	jmp .L1ac792
.L1adc52:
	xor eax, eax
.L1adc54:
	mov r12d, r13d
	shl r12d, 24
	or r12d, eax
	cmp dword ptr [rbp - 56], 2
	ja .L1adccb
	mov rdi, qword ptr [rbp - 80]
	lea rax, [rip + menu_pages_data_281a98]
	mov r15, qword ptr [rbp - 56]
	xor edx, edx
	lea rsi, [rip + aSelected]
	movsxd rcx, dword ptr [rax + 4*rdi]
	or r12d, r15d
	add rcx, rax
	cmp ebx, r15d
	lea rax, [rip + menu_pages_data_281a8c]
	cmovne rsi, rdx
	cmp r15d, 2
	cmove rsi, rdx
	mov rdx, qword ptr [rbp - 48]
	mov dword ptr [rdx], 4849664
	mov dword ptr [rdx + 4], r12d
	mov qword ptr [rdx + 8], rcx
	and qword ptr [rdx + 16], 0
	vmovd xmm0, dword ptr [rax + 4*rdi]
	vpslldq xmm0, xmm0, 12
	vmovdqu xmmword ptr [rdx + 24], xmm0
	mov qword ptr [rdx + 40], rsi
	jmp .L1ab474
.L1adccb:
	cmp dword ptr [rbp - 56], 3
	jne .L1adcef
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 112]
	mov byte ptr [rbx], 6
	and dword ptr [rax + 3], 0
	and dword ptr [rax], 0
	lea rax, [rip + aPictures]
	jmp .L1af22d
.L1adcef:
	mov rax, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 64]
	lea edi, [rax - 4]
	call read_helper_station_name
	test eax, eax
	je .L1ae1b8
	mov r15, qword ptr [rbp - 56]
	dec r15d
	or r12d, r15d
	cmp ebx, 2
	jne .L1ae356
	lea rcx, [rip + theme_custom_colors]
	cmp eax, dword ptr [rcx + 4*r13]
	lea rcx, [rip + aSelected]
	lea rax, [rip + data_265711]
	cmove rax, rcx
	jmp .L1ae35d
	xor r13d, r13d
	cmp dword ptr [rbp - 56], 5
	mov r14b, al
	lea rax, [rip + header_picture_load_states]
	setae r13b
	mov ecx, dword ptr [rax + 4*r13]
	cmp ecx, 2
	jne .L1ae169
	lea rax, [rip + data_25fea9]
	xor r12d, r12d
	lea r15, [rip + theme_custom_colors]
	mov qword ptr [rbp - 72], rax
.L1add73:
	call is_helper_station_list_ready
	test eax, eax
	je .L1ae189
	mov rax, qword ptr [rip + picture_loader_shared]
	cmp r12d, dword ptr [rax + 4112]
	jae .L1ae189
	mov rsi, qword ptr [rbp - 64]
	mov edi, r12d
	call read_helper_station_name
	inc r12d
	cmp eax, dword ptr [r15 + 4*r13]
	jne .L1add73
	mov rax, qword ptr [rbp - 64]
	jmp .L1ae185
	vpmovsxbd xmm0, dword ptr [rip + menu_pages_int_23fd4c]
	xor eax, eax
	cmp dword ptr [rbp - 56], 5
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rip + theme_toggle_values]
	mov qword ptr [rbx], 4
	setae al
	lea rax, [rcx + 4*rax]
	lea rcx, [rip + aPictureFit]
	mov qword ptr [rbx + 8], rcx
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + menu_pages_pointer_23d3b0]
	jmp .L1ac880
	xor eax, eax
	cmp dword ptr [rbp - 56], 5
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rip + theme_second_values]
	lea rdx, [rip + aUnderBlur]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rdx
	setae al
	lea rax, [rcx + 4*rax]
	jmp .L1aceb8
.L1ade24:
	call get_helper_media_block
	mov rcx, qword ptr [rip + picture_loader_shared]
	test rcx, rcx
	je .L1ae392
	xor ecx, ecx
	cmp dword ptr [rbp - 56], 5
	mov rdx, qword ptr [rip + picture_loader_shared]
	setae cl
	imul rcx, rcx, 28
	lea r12, [rdx + rcx + 4120]
	jmp .L1ae395
.L1ade5a:
	not ecx
.L1ade5c:
	cmp ecx, 120
	jne .L1ade71
.L1ade61:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNothingIsSwitc]
	jmp .L1ae1e3
.L1ade71:
	test ecx, ecx
	js .L1ae3c9
	mov ecx, ecx
	mov rdx, qword ptr [rbp - 48]
	movzx edi, byte ptr [rax + 4*rcx + 1024]
	movzx esi, word ptr [rax + 4*rcx + 1026]
	mov rcx, qword ptr [rbp - 64]
	call .L1aa46e
	test eax, eax
	je .L1aee43
	jmp .L1ab474
.L1adea5:
	add edi, -9
	call get_nth_filtered_slot
	test eax, eax
	js .L1aee43
	lea r15, [rbp - 192]
	mov edi, eax
	mov r13d, eax
	mov rsi, r15
	call get_channel_category_color
	mov rbx, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	mov rsi, r15
	mov dword ptr [rbx], 50945
	mov dword ptr [rbx + 4], r13d
	mov qword ptr [rbx + 8], rdi
	vmovdqu xmmword ptr [rbx + 16], xmm0
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], eax
	and qword ptr [rbx + 40], 0
	call append_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov ecx, r13d
	lea rdx, [rip + television_shared_data]
	mov rdi, rax
	movzx esi, word ptr [rdx + 2*rcx + 30]
	jmp .L1aba7c
	test rbx, rbx
	je .L1ae577
	cmp byte ptr [rip + byte_2f2edd], 0
	je .L1ae8aa
	lea rcx, [rip + aOutOfMemory_0]
	jmp .L1b0ecf
	xor ecx, ecx
.L1adf46:
	cmp rcx, 64
	je .L1ae09f
	cmp eax, 1
	ja .L1adf62
	mov rdx, qword ptr [rbp - 88]
	mov dl, byte ptr [rdx + rcx + 4220]
	jmp .L1adf64
.L1adf62:
	xor edx, edx
.L1adf64:
	mov byte ptr [rbp + rcx - 448], dl
	inc rcx
	jmp .L1adf46
	mov r15b, byte ptr [rip + is_tv_takeover_active]
	cmp eax, 2
	setb al
	cmp r15b, 2
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1ae424
	call get_television_hint
	jmp .L1ae426
	mov rbx, qword ptr [rbp - 48]
	xor eax, eax
	test r14d, r14d
	sete al
	lea eax, [rax + 4*rax]
	mov byte ptr [rbx], al
	mov word ptr [rbx + 1], 18432
	mov byte ptr [rbx + 3], 0
	mov dword ptr [rbx + 4], 1
	lea rax, [rip + aReloadPlaylist]
	jmp .L1ae1ea
	vpmovsxbd xmm0, dword ptr [rip + menu_pages_int_23fe64]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aMovie]
	mov qword ptr [rbx], 4718596
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + menu_pages_data_2f6a38]
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + menu_pages_pointer_23d360]
	jmp .L1ac880
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 112]
	mov byte ptr [rbx], 6
	and dword ptr [rax + 3], 0
	and dword ptr [rax], 0
	lea rax, [rip + aChannels]
	jmp .L1af22d
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_242470]
	mov rbx, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 64]
	movabs rax, -4294916351
	lea rdi, [rip + aAllVideos]
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], r14
	and qword ptr [rbx + 16], 0
	lea rax, [rip + aAllChannels]
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	lea rbx, [r14 + 176]
	cmp dword ptr [rip + channel_filter_kind], 0
	cmove rdi, rax
	call translate_text
	mov rdi, r14
	mov rsi, rbx
	mov rdx, rax
	call copy_utf8_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov rbx, rax
	call count_filtered_slots
.L1ae095:
	mov rdi, rbx
	mov esi, eax
	jmp .L1aba7c
.L1ae09f:
	mov rdi, qword ptr [rbp - 64]
	lea rdx, [rbp - 448]
	mov esi, 192
	mov byte ptr [rdx + 64], 0
	call copy_printable_utf8
	test rbx, rbx
	setne al
	test r14b, al
	je .L1ae1fc
	test dword ptr [rbx + 4], 1
	jne .L1ae1fc
	lea rax, [rip + aNeedsLoaderUpd]
	jmp .L1ae20f
.L1ae0e0:
	cmp r14b, -6
	je .L1ae5ae
	movzx eax, r14b
	cmp eax, 255
	jne .L1ae5d0
	mov rax, qword ptr [rip + page_entry_list]
	lea r15, [rip + data_26f930]
	xor r13d, r13d
	mov qword ptr [rbp - 88], rax
.L1ae10e:
	cmp r13, 111
	je .L1ae61b
	mov eax, dword ptr [r15]
	cmp eax, dword ptr [rbx + 4]
	jne .L1ae14b
	lea rax, [rip + page_row_marks]
	cmp byte ptr [r13 + rax], 0
	mov rsi, qword ptr [rbp - 88]
	jne .L1ae142
	movzx esi, word ptr [r15 + 22]
	lea rax, [rip + data_27c1a0]
	add rsi, rax
.L1ae142:
	mov rdi, qword ptr [rbp - 64]
	call append_string
.L1ae14b:
	add qword ptr [rbp - 88], 32
	inc r13
	add r15, 28
	jmp .L1ae10e
.L1ae159:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNothingSpawned_1]
	jmp .L1abc44
.L1ae169:
	cmp dword ptr [rax + 4*r13], 0
	lea rax, [rip + aGameDefault]
	lea rdi, [rip + aNone_0]
	cmove rdi, rax
	call translate_text
.L1ae185:
	mov qword ptr [rbp - 72], rax
.L1ae189:
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_242110]
	lea rax, [rip + aPicture]
	mov dword ptr [rbx], 36353
	mov dword ptr [rbx + 4], r14d
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
	mov rax, qword ptr [rbp - 72]
	jmp .L1ac880
.L1ae1b8:
	call get_helper_media_block
	test rax, rax
	je .L1ae736
	call is_helper_station_list_ready
	test eax, eax
	lea rcx, [rip + data_25fea9]
	lea rax, [rip + aNoPicturesInDa]
.L1ae1db:
	cmove rax, rcx
.L1ae1df:
	mov rbx, qword ptr [rbp - 48]
.L1ae1e3:
	mov qword ptr [rbx], 5
.L1ae1ea:
	mov qword ptr [rbx + 8], rax
.L1ae1ee:
	and qword ptr [rbx + 16], 0
	vpxor xmm0, xmm0, xmm0
	jmp .L1abc54
.L1ae1fc:
	mov r14, qword ptr [rbp - 64]
	lea rax, [rip + data_25feb6]
	cmp byte ptr [r14], 0
	cmovne rax, r14
.L1ae20f:
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rip + aStream]
	jmp .L1ae891
.L1ae21f:
	cmp ecx, edx
	jle .L1ae236
	sub r15d, edx
	mov ecx, r15d
.L1ae229:
	test ecx, ecx
	je .L1ae46f
	lea r15d, [rdx + rcx - 1]
.L1ae236:
	cmp r15d, -2
	je .L1ae276
	cmp r15d, -1
	jne .L1ae526
.L1ae246:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aResultsFor]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbx], 5
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	lea rax, [rip + data_2f6a60]
	jmp .L1ac885
.L1ae276:
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_240fd0]
	movabs rax, -4289658880
	lea rcx, [rip + aSearchThisList]
	jmp .L1ac518
.L1ae298:
	lea ecx, [rax - 60]
	cmp ecx, 5
	ja .L1ae6e3
	lea rdx, [rip + jpt_1AE2B2]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aCarryOnTheCros]
.L1ae2bf:
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + is_spooner_edit_button_down]
	jmp .L1ae80e
.L1ae2d6:
	lea rax, [rax + r12 + 16]
	mov edi, dword ptr [rax]
	call get_vehicle_name_by_hash
	mov rsi, rax
	test rax, rax
	jne .L1ae2f9
	lea rdi, [rip + data_25fea9]
	call translate_text
	mov rsi, rax
.L1ae2f9:
	mov r14, qword ptr [rbp - 64]
	mov rdi, r14
	call append_string
	mov eax, dword ptr [rip + handling_slider_state]
	mov rcx, qword ptr [rip + favorite_vehicle_list]
	add r15d, 100
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_240fc0]
	cmp eax, dword ptr [rcx + r12 + 16]
	lea rax, [rip + aOn_0]
	lea rcx, [rip + data_265828]
	mov dword ptr [rbx], 5373952
	mov dword ptr [rbx + 4], r15d
	mov qword ptr [rbx + 8], r14
.L1ae343:
	cmove rcx, rax
.L1ae347:
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	jmp .L1acddc
.L1ae356:
	lea rax, [rip + data_265711]
.L1ae35d:
	mov rbx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 64]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_242110]
	mov dword ptr [rbx], 4849664
	mov dword ptr [rbx + 4], r12d
	jmp .L1ac877
.L1ae37c:
	cmp r13b, 2
	jae .L1ae66f
	lea rcx, [rip + aUnsupported]
	jmp .L1ae685
.L1ae392:
	xor r12d, r12d
.L1ae395:
	test rax, rax
	je .L1ae3bd
	cmp dword ptr [rax + 4], 0
	je .L1ae583
	cmp byte ptr [rip + byte_2f532c], 0
	je .L1ae946
	lea rdi, [rip + aOutOfMemory_0]
	jmp .L1ae58a
.L1ae3bd:
	lea rdi, [rip + aNeedsLoaderUpd]
	jmp .L1ae58a
.L1ae3c9:
	not ecx
	movzx edi, byte ptr [rax + 4*rcx + 1024]
	call get_page_title
	mov rbx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 112]
	mov byte ptr [rbx], 6
	and dword ptr [rcx], 0
	and dword ptr [rcx + 3], 0
	jmp .L1af22d
.L1ae3ef:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241ac0]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aStepL1R1]
	mov qword ptr [rbx], 4
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + note_page_selection]
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + menu_pages_pointer_23d190]
	jmp .L1ac880
.L1ae424:
	xor eax, eax
.L1ae426:
	test r14d, r14d
	lea rcx, [rip + aTelevision]
	lea rdi, [rip + data_25feb6]
	sete dl
	test rax, rax
	cmovne rcx, rax
	lea rax, [rip + data_265828]
	setne sil
	cmove rax, rdi
	or sil, dl
	jne .L1ae88d
	cmp r15b, 2
	jne .L1ae877
	lea rax, [rip + aCustomTv]
	jmp .L1ae88d
.L1ae46f:
	push -4
.L1ae471:
	pop r15
.L1ae473:
	mov rbx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 112]
	cmp r15d, -3
	lea rax, [rip + aOnThisPage]
	lea rcx, [rip + aElsewhereInThe]
	cmove rcx, rax
	mov byte ptr [rbx], 6
	and dword ptr [rdx + 3], 0
	and dword ptr [rdx], 0
	mov qword ptr [rbx + 8], rcx
	jmp .L1abc16
.L1ae4a4:
	lea rdi, [rip + aAttachToPed]
	call translate_text
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rax
	call append_string
	mov rcx, qword ptr [rbp - 88]
	mov rdi, rax
	lea esi, [rcx - 63]
	call append_number
	add rbx, r13
	add r13, qword ptr [rip + bodyguard_handles]
	mov r15, rax
	mov rdi, rbx
	mov rsi, r13
	call is_same_handle
	test eax, eax
	je .L1ae742
	mov rax, qword ptr [rbp - 104]
	movsx r12d, word ptr [rax]
	test r12d, r12d
	js .L1ae742
	lea rsi, [rip + menu_pages_data_2652bd]
	mov rdi, r15
	call append_string
	mov edi, r12d
	mov r15, rax
	call get_catalog_entry_name
	mov rdi, r15
	mov rsi, rax
	call append_string
	jmp .L1ae755
.L1ae526:
	test r15d, r15d
	js .L1ae473
	cmp r15d, dword ptr [rax + 1504]
	jge .L1ab474
	mov ecx, r15d
	lea rdx, [rbp - 192]
	movzx r12d, byte ptr [rax + 4*rcx + 1024]
	movzx esi, word ptr [rax + 4*rcx + 1026]
	mov rcx, qword ptr [rbp - 64]
	mov edi, r12d
	call get_menu_row
	test eax, eax
	je .L1aff25
	mov rax, qword ptr [rbp - 184]
	jmp .L1aff47
.L1ae577:
	lea rcx, [rip + aNeedsLoaderUpd]
	jmp .L1b0ecf
.L1ae583:
	lea rdi, [rip + aNotAvailableNo_0]
.L1ae58a:
	call translate_text
.L1ae58f:
	mov qword ptr [rbp - 64], rax
.L1ae593:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aStatus]
	vpxor xmm0, xmm0, xmm0
.L1ae5a2:
	mov qword ptr [rbx], 5
	jmp .L1ac4bf
.L1ae5ae:
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_2410d0]
	movabs rax, -8585936896
	lea rcx, [rip + aResetLookToSto]
	jmp .L1ac518
.L1ae5d0:
	mov eax, r14d
	and eax, -2
	cmp eax, -8
	jne .L1aeaa3
	mov rbx, qword ptr [rbp - 48]
	mov eax, r14d
	lea rcx, [rip + aMaxOutBestPart]
	lea rdx, [rip + aMaxOutGold]
	mov esi, 2599861815
	vpxor xmm0, xmm0, xmm0
	or eax, 4
	cmp r14b, -7
	cmove rdx, rcx
	mov ecx, 1386679441
	cmove esi, ecx
	mov dword ptr [rbx], 3997696
	jmp .L1adad6
.L1ae61b:
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + aWeapon_0]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rcx], 5
	mov qword ptr [rcx + 8], rax
	and qword ptr [rcx + 16], 0
	mov rax, qword ptr [rbp - 64]
	vmovdqu xmmword ptr [rcx + 24], xmm0
	mov qword ptr [rcx + 40], rax
.L1ae647:
	cmp r14b, -9
	je .L1aeb5e
	jmp .L1ab474
.L1ae656:
	mov rcx, qword ptr [rbp - 104]
	lea rdx, [rip + aError]
	xor ecx, 5
	or ebx, ecx
	lea rcx, [rip + aOpening]
	jmp .L1ae681
.L1ae66f:
	test byte ptr [rbp - 80], 2
	lea rdx, [rip + data_265711]
	lea rcx, [rip + aOffline_0]
.L1ae681:
	cmove rcx, rdx
.L1ae685:
	mov rbx, qword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	mov byte ptr [rbx], dl
	mov word ptr [rbx + 1], 18432
	mov byte ptr [rbx + 3], 0
	mov dword ptr [rbx + 4], r14d
	mov qword ptr [rbx + 8], rsi
	vmovdqu xmmword ptr [rbx + 16], xmm0
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], eax
	jmp .L1acddc
.L1ae6b9:
	lea rdi, [rip + aNone_0]
	call translate_text
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rax
	call append_string
	mov rax, qword ptr [rbp - 104]
	shl rax, 5
	cmp dword ptr [rbx + rax + 60], 0
	jmp .L1aeb37
.L1ae6e3:
	cmp eax, 8
	je .L1aea69
	cmp eax, 1
	je .L1aea69
	test eax, eax
	jne .L1afba5
	mov r12d, dword ptr [rip + selected_spooner_list]
	mov r13d, dword ptr [rip + selected_spooner_index]
	mov edi, r12d
	mov esi, r13d
	call get_tracked_entity_slot
	mov r15, rax
	test r12d, r12d
	je .L1b036f
	mov rdi, qword ptr [rbp - 64]
	mov esi, r12d
	mov edx, r13d
	call format_spawned_entry_label
	jmp .L1b0387
.L1ae736:
	lea rax, [rip + aNeedsLoaderUpd]
	jmp .L1ae1df
.L1ae742:
	mov rdi, rbx
	call get_entity_ped_gender
	mov rdi, qword ptr [rbp - 64]
	mov esi, eax
	call append_gender_tag
.L1ae755:
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 64]
	vmovaps xmm0, xmmword ptr [rip + menu_pages_block_242210]
	mov dword ptr [rbx], 3604480
	mov dword ptr [rbx + 4], eax
	jmp .L1ac51b
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_240da0]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aDistanceM]
	mov qword ptr [rbx], 33554435
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + aim_offset_side_percent]
	jmp .L1abb90
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241710]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aRaiseM]
	mov qword ptr [rbx], 33554435
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + int_2ed870]
	jmp .L1abb90
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aStickToGround]
	lea rcx, [rip + int_2ed86c]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 16], rcx
	jmp .L1aea5c
.L1ae7f1:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aRotateWithCame]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + is_aim_offset_readout_on]
.L1ae80e:
	mov qword ptr [rbx + 16], rax
.L1ae812:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_2418f0]
	jmp .L1ac9e5
	mov rax, qword ptr [rbp - 64]
	lea r12, [rip + long_2ed860]
	xor r13d, r13d
	lea r15, [rip + menu_pages_text_2652cc]
.L1ae834:
	test r13, r13
	je .L1ae84a
	cmp r13, 3
	je .L1ae85f
	mov rdi, rax
	mov rsi, r15
	call append_string
.L1ae84a:
	mov esi, dword ptr [r12]
	mov rdi, rax
	call append_number
	inc r13
	add r12, 4
	jmp .L1ae834
.L1ae85f:
	mov rbx, qword ptr [rbp - 48]
	vmovaps xmm0, xmmword ptr [rip + menu_pages_block_2410c0]
	lea rax, [rip + aSizeCm]
	jmp .L1ae5a2
.L1ae877:
	cmp r15b, 1
	lea rdx, [rip + aGameChannel]
	lea rax, [rip + aNoneNearby]
	cmove rax, rdx
.L1ae88d:
	mov rbx, qword ptr [rbp - 48]
.L1ae891:
	mov qword ptr [rbx], 5
.L1ae898:
	mov qword ptr [rbx + 8], rcx
	and qword ptr [rbx + 16], 0
	vpxor xmm0, xmm0, xmm0
	jmp .L1ac880
.L1ae8aa:
	cmp dword ptr [rip + tv_page_switch], 0
	lea rsi, [rip + aWaitingForTheH]
	lea rcx, [rip + aOff_0]
	setne dl
	cmovne rcx, rsi
	and dl, r13b
	cmp dl, 1
	jne .L1b0ecf
	mov rdi, qword ptr [rbp - 104]
	mov esi, dword ptr [rip + television_station_count]
	cmp edi, 1
	setne cl
	test esi, esi
	setne dl
	cmp edi, 5
	sete dil
	and dil, dl
	cmp dil, 1
	jne .L1afe64
	mov rax, qword ptr [rbp - 88]
	mov eax, dword ptr [rax + 4112]
	cmp eax, 2
	jne .L1affc6
	mov rax, qword ptr [rbp - 88]
	cmp dword ptr [rax + 4116], 0
	jle .L1affc6
	mov rdi, qword ptr [rbp - 64]
	lea rsi, [rip + aHttp]
	call append_string
	mov rcx, qword ptr [rbp - 88]
	mov rdi, rax
	mov esi, dword ptr [rcx + 4116]
	call append_number
	jmp .L1b0ecd
.L1ae946:
	xor eax, eax
	cmp dword ptr [rbp - 56], 5
	lea rcx, [rip + header_picture_load_states]
	setae al
	mov ecx, dword ptr [rcx + 4*rax]
	cmp ecx, 2
	jne .L1af961
	test r12, r12
	je .L1af9c0
	mov rcx, qword ptr [rip + picture_loader_shared]
	mov ecx, dword ptr [rcx + 4096]
	cmp ecx, 1398032464
	jne .L1af9c0
	mov ecx, dword ptr [r12]
	cmp ecx, 3
	jne .L1b02cd
	lea rdx, [rip + theme_custom_colors]
	mov ecx, dword ptr [r12 + 8]
	cmp ecx, dword ptr [rdx + 4*rax]
	jne .L1b02cd
	mov eax, dword ptr [r12 + 4]
	cmp eax, 6
	ja .L1b0f8a
	movsxd rax, dword ptr [r12 + 4]
	jmp .L1b0f8c
.L1ae9be:
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_2410d0]
	movabs rax, 98787852288
	lea rcx, [rip + aRemoveSpoonerP]
	jmp .L1ac518
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_2422b0]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aBoneMeOrPed]
	mov qword ptr [rbx], 4
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + int_2ed6c4]
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + menu_pages_pointer_23d110]
	jmp .L1ac880
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aCollisionWhile]
	lea rcx, [rip + int_2ed6dc]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 16], rcx
	jmp .L1ac2fd
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 94492884992
	lea rcx, [rip + aDetach]
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rcx
	and qword ptr [rbx + 16], 0
.L1aea5c:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241d30]
	jmp .L1ac9e5
.L1aea69:
	cmp eax, 8
	lea rcx, [rip + aProperties]
	lea rdx, [rip + aMove]
	mov rbx, qword ptr [rbp - 48]
	cmove rdx, rcx
	cmp eax, 1
	lea rax, [rip + aActions]
	cmovne rax, rdx
	mov rdx, qword ptr [rbp - 112]
	mov byte ptr [rbx], 6
	and dword ptr [rdx + 3], 0
	and dword ptr [rdx], 0
	jmp .L1af22d
.L1aeaa3:
	cmp r14b, -4
	jb .L1ae647
	push -2
	pop rax
	sub eax, r14d
	lea rcx, [rip + pointer_23d2d0]
	mov rbx, qword ptr [rbp - 48]
	cmp r14b, -3
	mov edx, 2232273166
	mov esi, 2599861815
	vpxor xmm0, xmm0, xmm0
	mov rcx, qword ptr [rcx + 8*rax]
	cmove esi, edx
	cmp r14b, -2
	mov edx, 1076029628
	cmovne edx, esi
	mov dword ptr [rbx], 27393
	mov dword ptr [rbx + 4], eax
	jmp .L1afb42
.L1aeaf1:
	mov r14d, dword ptr [rbp - 88]
.L1aeaf5:
	mov r13, rbx
	mov esi, dword ptr [r15 + 4*rbx + 12]
	mov rbx, qword ptr [rbp - 104]
	mov rax, qword ptr [rip + weapon_editor_data]
	mov rdi, qword ptr [rbp - 64]
	inc r14d
	mov ecx, r14d
	shl rbx, 5
	lea rdx, [rax + rbx + 56]
	call format_part_name
	mov r15, qword ptr [rip + weapon_mod_option_list]
	mov rcx, qword ptr [rip + weapon_editor_data]
	mov eax, dword ptr [r15 + 4*r13 + 12]
	cmp eax, dword ptr [rcx + rbx + 60]
.L1aeb37:
	mov rdx, qword ptr [rbp - 48]
	lea rax, [rip + aCurrent]
	lea rcx, [rip + data_265828]
	cmove rcx, rax
	mov qword ptr [rdx + 40], rcx
.L1aeb51:
	mov eax, dword ptr [rbp - 88]
	cmp eax, dword ptr [r15 + 4]
	jl .L1ab474
.L1aeb5e:
	call get_radio_station_list
	mov rbx, rax
	lea eax, [r12 - 105]
	cmp eax, 4
	ja .L1aecfa
	push 25
	pop rcx
	bt ecx, eax
	jae .L1aecfa
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax], 0
.L1aeb87:
	cmp r12d, 109
	je .L1aec0c
	cmp r12d, 108
	jne .L1aec9b
	mov rax, qword ptr [rbp - 56]
	cmp eax, dword ptr [rip + radio_station_count]
	jge .L1aedd6
	mov rax, qword ptr [rbp - 80]
	lea r14, [rip + radio_station_order]
	mov rdi, rbx
	movzx r15d, byte ptr [rax + r14]
	mov esi, r15d
	call get_station_by_index
	test rax, rax
	je .L1aedd6
	mov rdi, rax
	mov r13, rax
	call get_station_kind_flags
	mov dword ptr [rbp - 72], eax
	mov r12d, dword ptr [rip + current_radio_station_index]
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [rip + radio_list_page_id], 0
	lea rsi, [rax + 192]
	je .L1af429
	mov rax, qword ptr [rip + radio_station_names]
	mov rcx, qword ptr [rbp - 80]
	mov rcx, qword ptr [rax + 8*rcx]
	jmp .L1af42b
.L1aec0c:
	mov rax, qword ptr [rbp - 56]
	cmp eax, dword ptr [rip + radio_track_count]
	jge .L1aedee
	mov r12, qword ptr [rbp - 80]
	mov r13, qword ptr [rip + station_track_table]
	shl r12, 4
	mov rsi, qword ptr [r13 + r12 + 8]
	add rsi, 12
	push 64
	pop rdx
	mov r14, qword ptr [rbp - 64]
	mov rdi, r14
	call sanitize_label_text
	mov rsi, qword ptr [r13 + r12 + 8]
	lea rbx, [r14 + 64]
	push 60
	pop rdx
	mov rdi, rbx
	call append_track_names
	mov r15, qword ptr [rbp - 56]
	mov rax, qword ptr [rip + station_track_table]
	vpxor xmm0, xmm0, xmm0
	add r15d, 4096
	mov rax, qword ptr [rax + r12 + 8]
	cmp rax, qword ptr [rip + current_radio_track_id]
	lea rax, [rip + aPlaying]
	cmovne rax, rbx
	mov rbx, qword ptr [rbp - 48]
	mov dword ptr [rbx], 4063232
	mov dword ptr [rbx + 4], r15d
.L1aec92:
	mov qword ptr [rbx + 8], r14
	jmp .L1ac87b
.L1aec9b:
	lea r13, [rbp - 448]
	mov edi, r12d
	mov rsi, r13
	call get_fixed_page_layout
	mov rcx, qword ptr [rbp - 56]
	cmp ecx, dword ptr [r13]
	jge .L1ad7b1
	mov rcx, qword ptr [rbp - 80]
	movsx r13d, byte ptr [rax + rcx]
	test r13d, r13d
	js .L1af206
	mov esi, dword ptr [rip + current_radio_station_index]
	mov rdi, rbx
	mov r14d, esi
	call get_station_by_index
	mov r15, rax
	test rax, rax
	je .L1af474
	mov rax, qword ptr [rip + current_radio_track_id]
	mov qword ptr [rbp - 104], rax
	jmp .L1af47c
.L1aecfa:
	lea eax, [r12 - 200]
	cmp eax, 5
	jae .L1ad7b1
	cmp dword ptr [rbp - 56], 11
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [rcx], 0
	setae al
	cmp r12d, 204
	sete cl
	and cl, al
	cmp cl, 1
	jne .L1aeb87
	mov rax, qword ptr [rbp - 56]
	lea r13d, [rax - 11]
	call get_custom_track_count
	cmp r13d, eax
	jae .L1aee43
	mov r14, qword ptr [rbp - 64]
	lea rbx, [r14 + 64]
	call get_media_track_block
	mov r15d, r13d
	mov rdi, rbx
	imul rcx, r15, 72
	mov esi, dword ptr [rax + rcx + 144]
	call append_number
	lea rax, [rip + venue_station_slots]
	xor ecx, ecx
	mov r12d, 256
	mov edi, r13d
	mov rsi, r14
	cmp dword ptr [rax + 4*r15], 0
	sete cl
	lea eax, [rcx + 4*rcx]
	lea rcx, [rip + data_2f2940]
	mov dword ptr [rbp - 72], eax
	add r12d, dword ptr [rcx + 4*r15]
	call get_track_title
	mov eax, dword ptr [rip + media_selected_item]
	mov r15, qword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 72]
	vpxor xmm0, xmm0, xmm0
	add r15d, -10
	cmp eax, r15d
	lea rax, [rip + aPlaying]
	cmovne rax, rbx
	mov rbx, qword ptr [rbp - 48]
	mov byte ptr [rbx], cl
	mov word ptr [rbx + 1], 15872
	mov byte ptr [rbx + 3], 0
	mov dword ptr [rbx + 4], r12d
	jmp .L1aec92
.L1aedd6:
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + aNoStations]
	mov qword ptr [rcx], 5
	mov qword ptr [rcx + 8], rax
	jmp .L1aee20
.L1aedee:
	mov eax, dword ptr [rip + radio_list_cache_id]
	lea rcx, [rip + aRadioIsOff]
	lea rdx, [rip + aNoSongsOnThisS]
	cmp eax, 255
	cmove rdx, rcx
	test eax, eax
	cmovs rdx, rcx
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rcx], 5
	mov qword ptr [rcx + 8], rdx
.L1aee20:
	and qword ptr [rcx + 16], 0
	cmp dword ptr [rbp - 56], 0
	vpxor xmm0, xmm0, xmm0
	lea rax, [rip + data_265828]
	vmovdqu xmmword ptr [rcx + 24], xmm0
	mov qword ptr [rcx + 40], rax
	je .L1ab474
.L1aee43:
	mov rdx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 64]
	mov edi, r12d
	mov rsi, qword ptr [rbp - 56]
	call build_collectibles_row
	test eax, eax
	jne .L1ab474
	cmp r12d, 250
	je .L1aeef6
	cmp r12d, 233
	je .L1aef13
	cmp r12d, 244
	je .L1aefae
	cmp r12d, 225
	jne .L1af049
	mov rdi, qword ptr [rbp - 56]
	call get_wardrobe_item_by_index
	mov r12d, eax
	and eax, 4294967040
	cmp eax, 256
	jne .L1af08a
	mov rbx, qword ptr [rbp - 48]
	mov eax, r12d
	lea rcx, [rip + data_281ff0]
	lea esi, [r12 - 256]
	movzx eax, byte ptr [rax + rcx - 256]
	lea rcx, [rip + data_2e2270]
	mov byte ptr [rbx + 2], 40
	mov dword ptr [rbx + 4], r12d
	cmp byte ptr [rsi + rcx], 0
	je .L1af406
	shl rsi, 5
	add rsi, qword ptr [rip + long_2e22f0]
	jmp .L1ac740
.L1aeef6:
	cmp dword ptr [rbp - 56], 0
	je .L1af236
	mov rdi, qword ptr [rbp - 56]
	dec edi
	call get_nth_used_index
	mov r15d, eax
	jmp .L1af23a
.L1aef13:
	cmp dword ptr [rbp - 56], 8
	ja .L1af0f9
	imul rax, qword ptr [rbp - 80], 48
	lea rcx, [rip + menu_pages_data_23dcc0]
	cmp dword ptr [rbp - 56], 8
	vmovdqu ymm0, ymmword ptr [rax + rcx]
	vmovups ymm1, ymmword ptr [rax + rcx + 16]
	mov rax, qword ptr [rbp - 48]
	vmovups ymmword ptr [rax + 16], ymm1
	vmovdqu ymmword ptr [rax], ymm0
	je .L1af58d
	cmp dword ptr [rbp - 56], 6
	jne .L1ab474
	lea rdi, [rip + aClearSelection]
	mov byte ptr [rip + menu_pages_byte_2f6ce0], 0
	lea r14, [rip + menu_pages_byte_2f6ce0]
	vzeroupper
	call translate_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov esi, dword ptr [rip + nearby_vehicle_count]
	mov rdi, rax
	call append_number
	lea rsi, [rip + data_264efd]
	mov rdi, rax
	call append_string
	jmp .L1ac2a7
.L1aefae:
	cmp dword ptr [rbp - 56], 8
	ja .L1af149
	imul rax, qword ptr [rbp - 80], 48
	lea rcx, [rip + menu_pages_data_23de70]
	cmp dword ptr [rbp - 56], 8
	vmovdqu ymm0, ymmword ptr [rax + rcx]
	vmovups ymm1, ymmword ptr [rax + rcx + 16]
	mov rax, qword ptr [rbp - 48]
	vmovups ymmword ptr [rax + 16], ymm1
	vmovdqu ymmword ptr [rax], ymm0
	je .L1af5ae
	cmp dword ptr [rbp - 56], 6
	jne .L1ab474
	lea rdi, [rip + aClearSelection]
	vzeroupper
	call translate_text
	lea r14, [rip + menu_pages_data_2f6d10]
	lea rsi, [rip + menu_pages_data_2f6d31]
	mov rdx, rax
	mov rdi, r14
	call copy_utf8_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov esi, dword ptr [rip + listed_object_count]
	mov rdi, rax
	call append_number
	lea rsi, [rip + data_264efd]
	mov rdi, rax
	call append_string
	jmp .L1af5c2
.L1af049:
	lea eax, [r12 - 2]
	cmp eax, 14
	jbe .L1af1dd
	lea eax, [r12 - 52]
	cmp eax, 8
	jae .L1af311
.L1af065:
	mov rdx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 56]
	mov edi, r12d
	add rsp, 456
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp build_settings_row
.L1af08a:
	cmp r12d, 512
	jl .L1af3ee
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 112]
	mov r14, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 72]
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rip + data_27c1a0]
	mov byte ptr [rbx], 6
	and dword ptr [rax + 3], 0
	and dword ptr [rax], 0
	mov eax, r12d
	mov qword ptr [rbx + 8], r14
	vmovdqu ymmword ptr [rcx], ymm0
	lea rcx, [rip + data_2729b0]
	lea rbx, [r14 + 184]
	imul rax, rax, 12
	mov eax, dword ptr [rax + rcx - 6140]
	add rdi, rax
	vzeroupper
	call translate_text
	mov rdi, r14
	mov rsi, rbx
.L1af0f1:
	mov rdx, rax
	jmp .L1acf45
.L1af0f9:
	cmp dword ptr [rip + picked_vehicle_count], 0
	je .L1af532
	imul rbx, qword ptr [rbp - 80], 24
	mov r12, qword ptr [rip + nearby_vehicle_list]
	movsx r13d, word ptr [r12 + rbx - 200]
	lea r14, [r12 + rbx]
	test r13d, r13d
	js .L1af742
	mov edi, r13d
	call get_catalog_group_text
	mov r15, rax
	shl r13d, 4
	lea rax, [rip + data_2668f0]
	movzx eax, byte ptr [r13 + rax + 12]
	jmp .L1af748
.L1af149:
	cmp dword ptr [rip + listed_saved_object_count], 0
	je .L1af54c
	mov rax, qword ptr [rbp - 56]
	mov r12, qword ptr [rbp - 64]
	xor edx, edx
	lea edi, [rax - 9]
	mov rax, qword ptr [rip + listed_object_records]
	mov rsi, r12
	imul r14, rdi, 40
	movzx ebx, byte ptr [rax + r14 + 34]
	call write_spooner_prop_name
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov r13, qword ptr [rip + listed_object_records]
	mov rdi, rax
	movsx esi, word ptr [r13 + r14 + 32]
	call append_number
	lea rsi, [rip + data_2536a2]
	mov rdi, rax
	call append_string
	mov r15, rax
	add r12, 192
	test bl, 2
	jne .L1af6c3
	mov edi, ebx
	call get_collision_flag_from_state
	test eax, eax
	je .L1afa11
	lea rdx, [rip + data_264efd]
	jmp .L1afa20
.L1af1dd:
	lea rcx, [rip + jpt_1AF1EB]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov rax, qword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 56]
	mov byte ptr [rax], 1
	call append_font_name
	jmp .L1ab474
.L1af206:
	mov rbx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 112]
	not r13b
	lea rcx, [rip + menu_pages_data_281a18]
	movzx eax, r13b
	movsxd rax, dword ptr [rcx + 4*rax]
	mov byte ptr [rbx], 6
	and dword ptr [rdx + 3], 0
	and dword ptr [rdx], 0
	add rax, rcx
.L1af22d:
	mov qword ptr [rbx + 8], rax
	jmp .L1abc16
.L1af236:
	push -1
	pop r15
.L1af23a:
	xor edi, edi
	call get_nth_used_index
	test eax, eax
	js .L1af2e1
	test r15d, r15d
	js .L1af510
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241e20]
	mov rbx, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 64]
	lea eax, [r15 + 17]
	lea rdi, [rip + aBodyguard_0]
	mov dword ptr [rbx], 5633
	mov dword ptr [rbx + 4], eax
	mov qword ptr [rbx + 8], r14
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	call translate_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	lea esi, [r15 + 1]
	mov rdi, rax
	call append_number
	lea rsi, [rip + data_2655e6]
	mov rdi, rax
	call append_string
	mov rdx, qword ptr [rip + ped_model_usage_table]
	mov ecx, r15d
	mov edi, r15d
	mov rbx, rax
	movsx r14d, word ptr [rdx + 2*rcx]
	call get_bodyguard_slot
	mov rdi, rbx
	mov esi, r14d
	mov rdx, rax
	call build_ped_display_name
	jmp .L1ab474
.L1af2e1:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNoBodyguards]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbx], 5
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	lea rax, [rip + aSpawnSomeFirst]
	jmp .L1ac885
.L1af311:
	lea eax, [r12 - 193]
	cmp eax, 58
	ja .L1af84f
	movabs rcx, 288230788468572160
	bt rcx, rax
	jae .L1af840
	mov edi, r12d
	call get_value_for_special_id
	mov r14d, dword ptr [rip + nearby_ped_filter]
	mov rcx, qword ptr [rbp - 56]
	mov r13d, ecx
	sub r13d, eax
	jae .L1af96d
	lea rdi, [rip + aClearSelection]
	mov byte ptr [rip + page_row_text_buffer], 0
	lea rbx, [rip + page_row_text_buffer]
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov esi, dword ptr [rip + picked_entity_count]
	mov rdi, rax
	call append_number
	lea rsi, [rip + data_264efd]
	mov rdi, rax
	call append_string
	cmp r12d, 230
	jne .L1aff91
	imul rax, qword ptr [rbp - 80], 48
	lea rcx, [rip + menu_pages_data_23d990]
	cmp dword ptr [rbp - 56], 10
	vmovdqu ymm0, ymmword ptr [rax + rcx]
	vmovups ymm1, ymmword ptr [rax + rcx + 16]
	mov rax, qword ptr [rbp - 48]
	vmovups ymmword ptr [rax + 16], ymm1
	vmovdqu ymmword ptr [rax], ymm0
	jne .L1b04e6
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax + 8], rbx
	jmp .L1ab474
.L1af3ee:
	test r12d, r12d
	js .L1b3086
	mov rbx, qword ptr [rbp - 48]
	mov eax, r12d
	mov byte ptr [rbx + 2], 40
	mov dword ptr [rbx + 4], r12d
.L1af406:
	mov esi, eax
	lea rax, [rip + page_row_marks]
	cmp byte ptr [rsi + rax], 0
	je .L1af6cf
	shl rsi, 5
	add rsi, qword ptr [rip + page_entry_list]
	jmp .L1af6e9
.L1af429:
	xor ecx, ecx
.L1af42b:
	mov rdi, qword ptr [rbp - 64]
	mov rdx, r13
	lea ebx, [r15 + 256]
	call format_station_name
	cmp r12d, r15d
	jne .L1af44f
	lea rcx, [rip + aPlaying]
	jmp .L1af5d1
.L1af44f:
	cmp dword ptr [rbp - 72], 1
	ja .L1af5ca
	cmp dword ptr [rbp - 72], 0
	lea rdx, [rip + data_265828]
	lea rcx, [rip + aLocked]
	cmove rcx, rdx
	jmp .L1af5d1
.L1af474:
	mov qword ptr [rbp - 104], 0
.L1af47c:
	movzx eax, r13b
	mov dword ptr [rbp - 88], eax
	mov eax, dword ptr [rip + is_radio_track_timer_on]
	cmp r13b, 2
	ja .L1af4c6
	test eax, eax
	je .L1af4c6
	mov ecx, dword ptr [rip + media_player_feature_bits]
	mov eax, r13d
	lea rdx, [rip + menu_pages_pointer_23d2f0]
	cmp dword ptr [rbp - 88], 0
	mov rax, qword ptr [rdx + 8*rax]
	je .L1af72d
	test cl, 2
	jne .L1af94a
	lea rcx, [rip + data_265828]
	jmp .L1af9f9
.L1af4c6:
	mov eax, dword ptr [rip + is_radio_paused_custom]
	cmp r13b, 2
	ja .L1af665
	test eax, eax
	je .L1af665
	mov eax, dword ptr [rip + media_player_state_bits]
	mov ecx, r13d
	lea rdx, [rip + menu_pages_pointer_23d2f0]
	cmp dword ptr [rbp - 88], 0
	mov r15, qword ptr [rdx + 8*rcx]
	je .L1af9cc
	test al, 2
	jne .L1afc23
	lea rax, [rip + data_265828]
	jmp .L1af9db
.L1af510:
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_242480]
	movabs rax, 68719482369
	lea rcx, [rip + aAllBodyguards]
	jmp .L1ac518
.L1af532:
	cmp dword ptr [rip + is_first_ped_list_dirty], 0
	lea rax, [rip + aNoVehiclesNear]
	lea rcx, [rip + aLookingForVehi]
	jmp .L1adc45
.L1af54c:
	cmp dword ptr [rip + is_second_ped_list_dirty], 0
	mov rdx, qword ptr [rbp - 48]
	lea rax, [rip + aNoObjectsNearb]
	lea rcx, [rip + aLookingForObje]
	vpxor xmm0, xmm0, xmm0
	lea r14, [rip + data_265828]
	mov qword ptr [rdx], 5
	cmove rcx, rax
	mov qword ptr [rdx + 8], rcx
	and qword ptr [rdx + 16], 0
	vmovdqu xmmword ptr [rdx + 24], xmm0
	push 40
	jmp .L1af5c4
.L1af58d:
	cmp dword ptr [rip + nearby_vehicle_filter], 0
	je .L1ab474
	lea rax, [rip + aNearbyVehicles]
.L1af5a1:
	mov rcx, qword ptr [rbp - 48]
.L1af5a5:
	mov qword ptr [rcx + 8], rax
	jmp .L1ab474
.L1af5ae:
	cmp dword ptr [rip + nearby_object_filter], 0
	je .L1ab474
	lea r14, [rip + aNearbyObjectsA]
.L1af5c2:
	push 8
.L1af5c4:
	pop rax
	jmp .L1afaae
.L1af5ca:
	lea rcx, [rip + aHidden_0]
.L1af5d1:
	mov rdx, qword ptr [rbp - 48]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rdx], 4063232
	mov dword ptr [rdx + 4], ebx
	mov qword ptr [rdx + 8], rax
	and qword ptr [rdx + 16], 0
	vmovdqu xmmword ptr [rdx + 24], xmm0
	mov qword ptr [rdx + 40], rcx
	mov eax, dword ptr [rip + radio_list_page_id]
	cmp eax, 2
	jne .L1af637
	mov r15, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
	mov rdi, r13
	add r15d, 512
	mov dword ptr [rbx + 4], r15d
	call get_station_name_hash
	cmp eax, dword ptr [rip + current_station_name_hash]
	lea rax, [rip + aSelected]
	lea rcx, [rip + data_265828]
	cmove rcx, rax
	jmp .L1acddc
.L1af637:
	cmp dword ptr [rip + radio_list_page_id], 0
	je .L1ab474
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 80]
	mov word ptr [rbx], 27905
	movzx eax, byte ptr [rax + r14]
	mov dword ptr [rbx + 4], eax
	mov dword ptr [rbx + 36], 1322370617
	jmp .L1ab474
.L1af665:
	cmp dword ptr [rbp - 88], 34
	ja .L1ad7b1
	mov eax, dword ptr [rbp - 88]
	lea rcx, [rip + jpt_1AF680]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea eax, [r13 - 80]
	add r13d, -24
	lea rcx, [rip + pointer_23d310]
	mov rbx, qword ptr [rbp - 48]
	lea rdx, [rip + menu_pages_data_281a20]
	mov rcx, qword ptr [rcx + 8*r13]
	mov byte ptr [rbx], 1
	mov byte ptr [rbx + 1], al
	and word ptr [rbx + 2], 0
	and dword ptr [rbx + 4], 0
	mov qword ptr [rbx + 8], rcx
	and qword ptr [rbx + 16], 0
	vmovd xmm0, dword ptr [rdx + 4*r13]
	jmp .L1ad11a
.L1af6c3:
	lea rdi, [rip + aMission_1]
	jmp .L1afa18
.L1af6cf:
	imul rax, rsi, 28
	lea rcx, [rip + data_26f930]
	lea rsi, [rip + data_27c1a0]
	movzx eax, word ptr [rax + rcx + 22]
	add rsi, rax
.L1af6e9:
	mov rdi, qword ptr [rbp - 64]
	call append_string
	cmp r12d, 256
	jl .L1ab474
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	lea rdi, [rip + menu_pages_data_24ae6d]
	mov rbx, rax
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call append_string
	jmp .L1aba81
.L1af72d:
	test cl, 1
	jne .L1af9e4
	lea rcx, [rip + aAirplayReceive]
	jmp .L1af9f9
.L1af742:
	xor r15d, r15d
	push 5
	pop rax
.L1af748:
	mov dword ptr [rbp - 72], eax
	mov r13d, 2334953135
	mov rax, qword ptr [rbp - 56]
	add eax, 759
	cmp byte ptr [r14 - 194], 0
	mov qword ptr [rbp - 56], rax
	jne .L1af79f
	cmp dword ptr [rip + nearby_vehicle_filter], 0
	mov r13d, 2326320663
	jne .L1af79f
	lea rdi, [r12 + rbx - 216]
	call find_nearby_vehicle_index
	test eax, eax
	jns .L1af79f
	mov ecx, dword ptr [rbp - 72]
	cmp ecx, 24
	push 5
	pop rax
	cmovb eax, ecx
	lea rdx, [rip + menu_pages_data_282070]
	mov r13d, dword ptr [rdx + 4*rax]
.L1af79f:
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rbx], 5177344
	mov dword ptr [rbx + 4], eax
	mov qword ptr [rbx + 8], rcx
	vmovdqu xmmword ptr [rbx + 16], xmm0
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], r13d
	and qword ptr [rbx + 40], 0
	test r15, r15
	jne .L1af7e2
	lea rdi, [rip + data_2580f7]
	call translate_text
	mov r15, rax
.L1af7e2:
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r15
	call append_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	movsx esi, word ptr [r14 - 198]
	mov rdi, rax
	call append_number
	cmp byte ptr [r14 - 194], 0
	mov rbx, rax
	je .L1af826
	lea rsi, [rip + aMFontColorFfd2]
	jmp .L1b0875
.L1af826:
	cmp byte ptr [r14 - 196], 0
	je .L1b086e
	lea rdi, [rip + aMDriven]
	jmp .L1b0864
.L1af840:
	mov ecx, 2147483649
	bt rcx, rax
	jb .L1af065
.L1af84f:
	lea eax, [r12 - 157]
	cmp eax, 1
	ja .L1b0099
	cmp r12d, 158
	jne .L1b05ee
	mov eax, dword ptr [rip + outfit_changer_model_group]
	xor ecx, ecx
	mov edx, 849
	mov r12d, 545
	cmp eax, 1
	cmovne edx, ecx
	test eax, eax
	cmove edx, r12d
	cmp dword ptr [rbp - 56], edx
	jae .L1b087d
	test eax, eax
	cmove r12d, eax
	add r12d, dword ptr [rbp - 56]
	push 17
	pop rdi
	lea rdx, [rbp - 448]
	mov esi, r12d
	call get_data_table_record
	test rax, rax
	je .L1b143c
	movzx r13d, word ptr [rax + 20]
	lea r15, [rip + aUnavailable]
	lea ecx, [r13 - 2492]
	cmp cx, 63046
	jb .L1b144a
	mov ecx, r13d
	mov rdx, qword ptr [rip + local_player_slot_table]
	imul rcx, rcx, 12
	mov edi, dword ptr [rdx + rcx + 8]
	cmp edi, dword ptr [rax]
	jne .L1b144a
	movzx ebx, word ptr [rax + 22]
	call is_model_allowed
	test eax, eax
	jne .L1b144a
	mov edi, r13d
	call get_catalog_entry_name
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rax
	call copy_label_text
	cmp bx, 2
	jb .L1af936
	lea rsi, [rip + menu_pages_data_26517d]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov esi, ebx
	call append_number
.L1af936:
	mov rax, qword ptr [rbp - 48]
	inc r12d
	mov byte ptr [rax + 2], 85
	mov dword ptr [rax + 4], r12d
	jmp .L1b2197
.L1af94a:
	cmp r13b, 1
	lea rdx, [rip + media_artist_text]
	lea rcx, [rip + media_title_text]
	jmp .L1af9f5
.L1af961:
	lea rax, [rip + data_25feb6]
	jmp .L1ae58f
.L1af96d:
	cmp dword ptr [rip + nearby_ped_count], 0
	je .L1b00eb
	mov eax, r13d
	mov r15, qword ptr [rip + nearby_ped_list]
	imul rbx, rax, 24
	lea rdi, [r15 + rbx]
	mov qword ptr [rbp - 56], rdi
	call find_picked_vehicle_index
	mov cl, byte ptr [r15 + rbx + 20]
	mov qword ptr [rbp - 96], rbx
	mov byte ptr [rbp - 72], cl
	cmp r12d, 230
	jne .L1b0405
	add r13d, 256
	mov cl, 79
	xor esi, esi
	xor edx, edx
	jmp .L1b07a1
.L1af9c0:
	lea rdi, [rip + aWaitingForTheH]
	jmp .L1ae58a
.L1af9cc:
	test al, 1
	jne .L1affe9
	lea rax, [rip + aLeonidaPlayerH]
.L1af9db:
	mov qword ptr [rbp - 64], rax
	jmp .L1b0007
.L1af9e4:
	test cl, 2
	lea rdx, [rip + aAirplayNothing]
	lea rcx, [rip + data_247688]
.L1af9f5:
	cmove rcx, rdx
.L1af9f9:
	mov rbx, qword ptr [rbp - 48]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbx], 5
	mov qword ptr [rbx + 8], rax
	jmp .L1ae347
.L1afa11:
	lea rdi, [rip + aFixed]
.L1afa18:
	call translate_text
	mov rdx, rax
.L1afa20:
	mov rdi, r15
	mov rsi, r12
	call copy_utf8_string
	mov rax, qword ptr [rbp - 56]
	mov r12d, 2326320663
	add eax, 1271
	mov qword ptr [rbp - 56], rax
	cmp dword ptr [rip + nearby_object_filter], 0
	jne .L1afa7e
	add r13, r14
	mov rdi, r13
	call find_listed_object_index
	test eax, eax
	jns .L1afa7e
	mov r12d, 3384586826
	test bl, 8
	jne .L1afa7e
	mov r12d, 320359723
	test bl, 16
	jne .L1afa7e
	test bl, 4
	mov eax, 1281439051
	mov r12d, 2983156588
	cmove r12d, eax
.L1afa7e:
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rax], 5177344
	mov dword ptr [rax + 4], ecx
	mov qword ptr [rax + 8], rdx
	vmovdqu xmmword ptr [rax + 16], xmm0
	and dword ptr [rax + 32], 0
	mov dword ptr [rax + 36], r12d
	push 40
	pop rax
	xor r14d, r14d
.L1afaae:
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rcx + rax], r14
	jmp .L1ab474
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241e10]
	movabs rax, 115967721472
	lea rcx, [rip + aPutBackWhereIt]
	jmp .L1ac518
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_242640]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aSeeThrough]
	mov qword ptr [rbx], 3
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + int_2ed6d8]
	jmp .L1abb90
	cmp dword ptr [rip + selected_spooner_list], 2
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aReleaseNpcToWo]
	lea rcx, [rip + aGiveItBackToTh]
	movabs rsi, 120262688768
	mov edi, 2934025955
	mov edx, 3961557169
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbx], rsi
	cmove rcx, rax
	cmove edx, edi
.L1afb42:
	mov qword ptr [rbx + 8], rcx
	vmovdqu xmmword ptr [rbx + 16], xmm0
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], edx
	jmp .L1ac9ea
	mov r14, qword ptr [rip + long_2ed720]
	mov eax, dword ptr [rip + selected_spooner_list]
	mov r15, r14
	shr r15, 32
	cmp eax, 2
	jne .L1b0023
	mov rdi, r14
	call find_favorite_slot
	lea r12, [rip + aRemoveFromFavo]
	test eax, eax
	jns .L1b0560
	xor edi, edi
	mov esi, r14d
	mov edx, r15d
	call find_favorite_index
	test eax, eax
	jns .L1b0560
	jmp .L1b0559
.L1afba5:
	cmp eax, 7
	ja .L1b004e
	lea ecx, [rax - 2]
	lea rsi, [rip + menu_pages_data_2818a8]
	lea rdx, [rip + menu_pages_data_2818e0]
	mov r8, qword ptr [rbp - 48]
	movsxd rdi, dword ptr [rsi + 4*rcx]
	mov edx, dword ptr [rdx + 4*rcx]
	mov dword ptr [r8], 3604480
	add rdi, rsi
	mov dword ptr [r8 + 4], edx
	lea rsi, [rip + menu_pages_data_2818c0]
	mov qword ptr [r8 + 8], rdi
	and qword ptr [r8 + 16], 0
	vmovd xmm0, dword ptr [rsi + 4*rcx]
	vpslldq xmm0, xmm0, 12
	vmovdqu xmmword ptr [r8 + 24], xmm0
	and qword ptr [r8 + 40], 0
	cmp eax, 4
	jne .L1ab474
	cmp dword ptr [rip + is_spooner_mode_on], 0
	je .L1ab474
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + aGoToIt]
	jmp .L1af5a5
.L1afc23:
	cmp r13b, 1
	lea rax, [rip + now_playing_text_one]
	lea rcx, [rip + now_playing_text_three]
.L1afc35:
	cmove rcx, rax
	mov qword ptr [rbp - 64], rcx
	jmp .L1b0007
	imul rax, qword ptr [rbp - 80], 24
	mov rcx, qword ptr [rbp - 56]
	lea r13, [rip + data_23bfd0]
	add r13, rax
	mov eax, 16910593
	bt rax, rcx
	jae .L1b0425
	mov rax, qword ptr [r13 + 8]
	jmp .L1ad902
	lea rsi, [rbp - 448]
	mov rdi, qword ptr [rbp - 56]
	call get_catalog_entry
	mov rcx, qword ptr [rbp - 128]
	mov byte ptr [rcx], 5
	test rax, rax
	je .L1b04c6
	mov rdi, qword ptr [rbp - 64]
	add rax, 8
	mov rsi, rax
	call copy_label_text
	lea rsi, [rip + data_265710]
	mov rdi, rax
	call append_string
	movzx esi, word ptr [rbp - 444]
	mov rdi, rax
	call append_number
	lea rsi, [rip + data_248a8d]
	mov rdi, rax
	call append_string
	movzx esi, word ptr [rbp - 442]
	mov rdi, rax
	jmp .L1ac962
	imul rdx, qword ptr [rbp - 80], 56
	mov rax, qword ptr [rbp - 128]
	lea rcx, [rip + pointer_23e040]
	mov byte ptr [rax], 5
	mov rsi, qword ptr [rdx + rcx]
	jmp .L1ac740
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 80]
	vpxor xmm0, xmm0, xmm0
	lea rdx, [rip + data_27fd30]
	lea rdi, [rip + data_27f670]
	lea r15, [rip + data_270d60]
	mov dword ptr [rbx], 3329
	jmp .L1afd8e
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rip + data_270d60]
	mov byte ptr [rbx + 2], 13
	movsxd rax, dword ptr [rip + selected_first_table_list]
	mov rdx, qword ptr [rbp - 56]
	imul rax, rax, 12
	movzx eax, word ptr [rax + rcx + 4]
	add edx, eax
	mov dword ptr [rbx + 4], edx
	push 2
.L1afd50:
	pop rsi
	mov rdi, qword ptr [rbp - 64]
	call append_item_name
	jmp .L1ab474
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 80]
	vpxor xmm0, xmm0, xmm0
	lea rdx, [rip + data_27fda0]
	lea rdi, [rip + data_27f670]
	lea r15, [rip + data_270fc0]
	mov dword ptr [rbx], 3841
.L1afd8e:
	mov dword ptr [rbx + 4], eax
	mov qword ptr [rbx + 8], r14
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	imul rbx, rcx, 12
	movzx eax, word ptr [rdx + 2*rcx]
	add rdi, rax
	call translate_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	movzx esi, word ptr [rbx + r15 + 6]
.L1afdd4:
	mov rdi, rax
	jmp .L1aba7c
	call get_picture_shared_block
	cmp dword ptr [rax + 8], 0
	je .L1b04d6
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rbx + 2], 15
	mov dword ptr [rbx + 4], eax
	call get_picture_shared_block
	imul r12, qword ptr [rbp - 80], 40
	lea rbx, [rax + r12 + 16]
	cmp dword ptr [rbx + 24], 0
	je .L1b022b
	call get_picture_shared_block
	mov rcx, qword ptr [rbp - 80]
	mov eax, dword ptr [rax + 4*rcx + 1296]
	cmp eax, dword ptr [rbx + 24]
	jne .L1b022b
	call get_picture_shared_block
	cmp byte ptr [rax + r12 + 656], 0
	je .L1b022b
	call get_picture_shared_block
	lea rax, [rax + r12 + 656]
	push 1
	pop rcx
	mov rdx, qword ptr [rbp - 56]
	shlx ecx, ecx, edx
	or dword ptr [rip + page_row_marked_bits], ecx
	jmp .L1ad3ae
.L1afe64:
	and cl, dl
	cmp eax, 2
	mov edx, ecx
	setae al
	xor dl, 1
	or dl, al
	jne .L1b0269
	cmp dword ptr [rbp - 104], 4
	mov r12, qword ptr [rbp - 64]
	lea rax, [rip + aPlaying]
	lea rdi, [rip + aOpening]
	lea r15, [r12 + 64]
	cmove rdi, rax
	call translate_text
	mov rdi, r12
	mov rsi, r15
	mov rdx, rax
	call copy_utf8_string
	lea rsi, [rip + data_2655e6]
	mov rdi, rax
	call append_string
	mov rcx, qword ptr [rbp - 88]
	mov r15, rax
	cmp dword ptr [rcx + 4136], 0
	js .L1b0ecd
	mov rax, qword ptr [rbp - 88]
	lea rdi, [rbp - 256]
	mov esi, dword ptr [rax + 4136]
	shl esi, 6
	add esi, 2048
	push 64
	pop rdx
	mov ecx, dword ptr [rbp - 132]
	call read_station_data
	test eax, eax
	je .L1b0ecd
	mov rax, qword ptr [rbp - 64]
	lea rdx, [rbp - 256]
	mov rdi, r15
	mov byte ptr [rdx + 51], 0
	mov esi, eax
	sub esi, r15d
	add esi, 192
	call copy_printable_utf8
	jmp .L1b0ecd
.L1aff25:
	vpxor xmm0, xmm0, xmm0
	lea rax, [rip + data_25e0d0]
	vmovdqu ymmword ptr [rbp - 176], ymm0
	and qword ptr [rbp - 192], 0
	mov qword ptr [rbp - 184], rax
.L1aff47:
	mov rsi, qword ptr [rbp - 64]
	cmp rax, rsi
	lea rbx, [rsi + 192]
	setae cl
	cmp rax, rbx
	setb dl
	and dl, cl
	mov rcx, rsi
	cmp dl, 1
	jne .L1b0108
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [rcx + 191]
.L1aff77:
	cmp rax, rdx
	jae .L1b0105
	cmp byte ptr [rax], 0
	lea rcx, [rax + 1]
	mov rax, rcx
	jne .L1aff77
	jmp .L1b0108
.L1aff91:
	cmp r12d, 231
	jne .L1b050a
	cmp dword ptr [rbp - 56], 0
	je .L1b0889
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 112]
	mov byte ptr [rbx], 6
	and dword ptr [rax + 3], 0
	and dword ptr [rax], 0
	lea rax, [rip + aOrOnePed]
	jmp .L1af22d
.L1affc6:
	mov rax, qword ptr [rbp - 88]
	mov eax, dword ptr [rax + 4112]
	cmp eax, 6
	ja .L1b0544
	mov rax, qword ptr [rbp - 88]
	movsxd rax, dword ptr [rax + 4112]
	jmp .L1b0546
.L1affe9:
	cmp dword ptr [rip + media_selected_item], 0
	je .L1b063e
	mov edi, dword ptr [rip + media_selected_item]
	mov rsi, qword ptr [rbp - 64]
	dec edi
	call get_track_title
.L1b0007:
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbx], 5
	mov qword ptr [rbx + 8], r15
	jmp .L1ac87b
.L1b0023:
	xor ecx, ecx
	cmp eax, 4
	mov esi, r14d
	mov edx, r15d
	setne cl
	lea edi, [rcx + 4*rcx + 1]
	call find_favorite_index
	test eax, eax
	js .L1b0559
	lea r12, [rip + aRemoveFromFavo]
	jmp .L1b0560
.L1b004e:
	cmp eax, 12
	ja .L1b057a
	cdqe
	lea rcx, [rip + menu_pages_data_281898]
	lea rsi, [rip + menu_pages_pointer_23d170]
	mov rbx, qword ptr [rbp - 48]
	movsxd rdx, dword ptr [rcx + 4*rax - 36]
	add rdx, rcx
	mov rcx, qword ptr [rsi + 8*rax - 72]
	mov qword ptr [rbx], 2
	lea rsi, [rip + menu_pages_data_241300]
	mov qword ptr [rbx + 8], rdx
	mov qword ptr [rbx + 16], rcx
	vmovd xmm0, dword ptr [rsi + 4*rax - 36]
	jmp .L1ad11a
.L1b0099:
	lea eax, [r12 - 40]
	cmp eax, 5
	ja .L1b0653
	lea rcx, [rip + jpt_1B00B5]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	cmp dword ptr [rbp - 56], 1
	jne .L1b157d
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241340]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aBulletproofArm]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + int_2f59e0]
	jmp .L1abb90
.L1b00eb:
	cmp dword ptr [rip + nearby_list_refresh_flags], 0
	lea rax, [rip + aNoPedsNearby]
	lea rcx, [rip + aLookingForPeds]
	jmp .L1adc45
.L1b0105:
	mov rcx, rax
.L1b0108:
	mov rdx, qword ptr [rbp - 64]
	mov esi, r12d
	lea rax, [rdx + 184]
	add rdx, 191
	cmp rcx, rax
	cmovbe rdx, rcx
	mov byte ptr [rdx], 0
	mov r14, rdx
	lea rdx, [rbp - 256]
	mov rdi, qword ptr [rip + menu_search_data]
	vzeroupper
	call build_parent_index_path
	mov r13d, eax
	cmp eax, 1
	jg .L1b015e
	mov edi, r12d
	call get_page_title
	mov rdi, r14
	mov rsi, rbx
	mov rdx, rax
	call copy_utf8_string
.L1b015e:
	movsxd r12, r13d
	xor r13d, r13d
	mov qword ptr [rbp - 72], r14
.L1b0168:
	mov rcx, r13
.L1b016b:
	lea r13, [rcx + 1]
	cmp r13, r12
	jge .L1b01ed
	mov edi, dword ptr [rbp + 4*rcx - 256]
	mov rax, qword ptr [rip + menu_search_data]
	movsxd rcx, dword ptr [rbp + 4*rcx - 252]
	lea rdx, [rbp - 496]
	movzx esi, word ptr [rax + 2*rcx + 512]
	lea rcx, [rbp - 448]
	call get_menu_row
	mov rcx, r13
	test eax, eax
	je .L1b016b
	cmp r13, 1
	je .L1b01c9
	mov rdi, qword ptr [rbp - 72]
	mov rsi, rbx
	lea rdx, [rip + menu_pages_text_265494]
	call copy_utf8_string
	mov qword ptr [rbp - 72], rax
.L1b01c9:
	mov rdi, qword ptr [rbp - 488]
	call translate_text
	mov rdi, qword ptr [rbp - 72]
	mov rsi, rbx
	mov rdx, rax
	call copy_utf8_string
	mov qword ptr [rbp - 72], rax
	jmp .L1b0168
.L1b01ed:
	mov ecx, dword ptr [rbp - 156]
	mov rax, qword ptr [rbp - 184]
	mov rbx, qword ptr [rbp - 48]
	mov edx, 2031478856
	vpxor xmm0, xmm0, xmm0
	test ecx, ecx
	mov dword ptr [rbx], 5308416
	mov dword ptr [rbx + 4], r15d
	mov qword ptr [rbx + 8], rax
	vmovdqu xmmword ptr [rbx + 16], xmm0
	cmovne edx, ecx
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], edx
	jmp .L1aad1b
.L1b022b:
	push -2
	pop rax
	mov rcx, qword ptr [rbp - 56]
	rol eax, cl
	and dword ptr [rip + page_row_marked_bits], eax
	mov edi, dword ptr [rbx + 4]
	call get_current_animation_name
	test rax, rax
	je .L1b0770
	cmp byte ptr [rax], 98
	jne .L1ad3ae
	xor ecx, ecx
	cmp byte ptr [rax + 4], 95
	sete cl
	lea rcx, [rcx + 4*rcx]
	add rax, rcx
	jmp .L1ad3ae
.L1b0269:
	test cl, cl
	je .L1b0632
	mov r13, qword ptr [rbp - 64]
	mov rdi, r13
	call append_number
	lea rdi, [rip + menu_pages_data_24da0d]
	mov r15, rax
	lea r12, [r13 + 80]
	call translate_text
	mov rdi, r15
	mov rsi, r12
	mov rdx, rax
	call copy_utf8_string
	mov rcx, qword ptr [rbp - 88]
	mov r15, rax
	lea r12, [r13 + 192]
	cmp dword ptr [rcx + 4132], 0
	je .L1b0ebb
	lea rdi, [rip + aListCut]
	call translate_text
	mov rdx, rax
	jmp .L1b0ec2
.L1b02cd:
	mov ecx, dword ptr [r12]
	cmp ecx, 2
	jne .L1b0538
	lea rdx, [rip + theme_custom_colors]
	mov ecx, dword ptr [r12 + 8]
	cmp ecx, dword ptr [rdx + 4*rax]
	jne .L1b0538
	movzx esi, word ptr [r12 + 20]
	mov rdi, qword ptr [rbp - 64]
	call append_number
	lea rsi, [rip + data_248a8d]
	mov rdi, rax
	call append_string
	movzx esi, word ptr [r12 + 22]
	mov rdi, rax
	call append_number
	mov ecx, dword ptr [r12 + 24]
	cmp ecx, 2
	jb .L1ae593
	lea rsi, [rip + data_2656b9]
	mov rdi, rax
	call append_string
	mov esi, dword ptr [r12 + 24]
	mov rdi, rax
	call append_number
	mov rcx, qword ptr [rbp - 64]
	lea rdi, [rip + menu_pages_data_24e3d4]
	mov r15, rax
	lea r12, [rcx + 64]
	call translate_text
	mov rdi, r15
	mov rsi, r12
	mov rdx, rax
	call copy_utf8_string
	jmp .L1ae593
.L1b036f:
	lea rdi, [rip + aEntity]
	call translate_text
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rax
	call append_string
.L1b0387:
	mov r12, qword ptr [rbp - 64]
.L1b038b:
	cmp byte ptr [r12], 0
	lea r12, [r12 + 1]
	jne .L1b038b
	mov esi, dword ptr [rip + int_2ed728]
	mov rdi, r12
	call append_hex_number
	movsxd rax, dword ptr [rip + selected_spooner_list]
	lea rcx, [rip + menu_pages_data_281840]
	mov eax, dword ptr [rcx + 4*rax]
	test r15, r15
	je .L1b03cf
	mov rcx, qword ptr [r15 + 8]
	or rcx, qword ptr [r15]
	lea rcx, [rip + data_256e2f]
	cmove r12, rcx
	jmp .L1b03d6
.L1b03cf:
	lea r12, [rip + data_256e2f]
.L1b03d6:
	mov rbx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 64]
	vmovd xmm0, eax
	vpslldq xmm0, xmm0, 12
	mov qword ptr [rbx], 5
	mov qword ptr [rbx + 8], rcx
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	mov qword ptr [rbx + 40], r12
	jmp .L1ab474
.L1b0405:
	cmp byte ptr [rbp - 72], 0
	je .L1b0781
	lea rdi, [rip + data_265828]
	xor edx, edx
	mov sil, 5
	xor ecx, ecx
	xor r13d, r13d
	jmp .L1b07a3
.L1b0425:
	push 1
	pop rax
	mov r15, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rbx], 2305
	mov dword ptr [rbx + 4], r15d
	mov qword ptr [rbx + 8], rdi
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	shlx r12, rax, r15
	mov rsi, qword ptr [r13 + 8]
	call append_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	movzx esi, word ptr [r13 + 18]
	mov rdi, rax
	call append_number
	lea rsi, [rip + data_264efd]
	mov rdi, rax
	call append_string
	mov rbx, rax
	movabs rcx, 18014398490723840
	test r12, rcx
	je .L1ab474
	mov r14, qword ptr [rbp - 64]
	lea rdi, [rip + aStreamed]
.L1b04af:
	add r14, 192
	call translate_text
	mov rdi, rbx
	mov rsi, r14
	jmp .L1af0f1
.L1b04c6:
	mov rdi, qword ptr [rbp - 64]
	lea rsi, [rip + data_25fea9]
	jmp .L1aba8b
.L1b04d6:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNoPersonalVehi]
	jmp .L1ae1e3
.L1b04e6:
	cmp dword ptr [rbp - 56], 15
	sete al
	test r14d, r14d
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1ab474
	lea rax, [rip + aNearbyPedsAllT]
	jmp .L1af5a1
.L1b050a:
	test dword ptr [rbp - 56], 4294967291
	jne .L1b08f2
	cmp dword ptr [rbp - 56], 0
	sete al
	test r14d, r14d
	setne cl
	test al, cl
	je .L1b0924
	lea rax, [rip + aOutfitForAllNe]
	jmp .L1b0933
.L1b0538:
	lea rdi, [rip + aLoading]
	jmp .L1ae58a
.L1b0544:
	xor eax, eax
.L1b0546:
	lea rdx, [rip + menu_pages_data_281a34]
	movsxd rcx, dword ptr [rdx + 4*rax]
	add rcx, rdx
	jmp .L1b0ecf
.L1b0559:
	lea r12, [rip + aSaveAsFavourit]
.L1b0560:
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 124557656064
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], r12
	jmp .L1ac9d8
.L1b057a:
	cmp eax, 15
	je .L1b0f9f
	cmp eax, 14
	je .L1b0fc2
	cmp eax, 13
	jne .L1b0fe2
	mov eax, dword ptr [rip + selected_spooner_list]
	mov rbx, qword ptr [rbp - 48]
	mov edi, 200
	mov ecx, 1000
	lea rsi, [rip + menu_pages_data_264d2f]
	lea rdx, [rip + aim_offset_vertical_percent]
	add eax, -2
	mov qword ptr [rbx], 3
	mov qword ptr [rbx + 8], rsi
	mov qword ptr [rbx + 16], rdx
	mov dword ptr [rbx + 24], 10
	test eax, 4294967293
	cmove ecx, edi
	mov dword ptr [rbx + 28], ecx
	movabs rcx, -1830670247313539062
.L1b05e5:
	mov qword ptr [rbx + 32], rcx
	jmp .L1ac9ea
.L1b05ee:
	cmp dword ptr [rbp - 56], 3
	ja .L1b124c
	mov rcx, qword ptr [rbp - 80]
	lea rax, [rip + jpt_1B060A]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + aWardrobeCam]
	lea rdx, [rip + camera_second_view_state]
	mov qword ptr [rcx], 2
	mov qword ptr [rcx + 8], rax
	mov qword ptr [rcx + 16], rdx
	jmp .L1b135c
.L1b0632:
	lea rcx, [rip + aPutM3uInModsTv]
	jmp .L1b0ecf
.L1b063e:
	test al, 2
	lea rax, [rip + aLeonidaPlayerN]
	lea rcx, [rip + aLeonidaPlayer]
	jmp .L1afc35
.L1b0653:
	cmp r12d, 20
	je .L1b136f
	cmp r12d, 24
	je .L1b0670
	cmp r12d, 128
	jne .L1b0ef5
.L1b0670:
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [rax], 1
	mov dword ptr [rax + 36], 159744639
	cmp r12d, 24
	jne .L1b13ec
	cmp dword ptr [rbp - 56], 1
	je .L1b19cb
	cmp dword ptr [rbp - 56], 0
	jne .L1b19fa
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aCurrentModel]
	mov qword ptr [rbx + 8], rax
	mov byte ptr [rbx + 1], 20
	xor eax, eax
	cmp dword ptr [rip + dress_target_mode], 0
	setne al
	shl eax, 2
	mov dword ptr [rbx + 4], eax
	jmp .L1ab474
	cmp qword ptr [rbp - 104], 0
	sete al
	cmp dword ptr [rbp - 88], 1
	setne cl
	or cl, al
	jne .L1b0e2a
	mov rax, qword ptr [rbp - 104]
	lea rsi, [rax + 12]
	push 64
	pop rdx
	mov rdi, qword ptr [rbp - 64]
	call sanitize_label_text
	jmp .L1b0e41
	cmp r13b, 31
	lea rax, [rip + radio_player_switch]
	lea rdx, [rip + radio_vehicle_switch]
	lea rdi, [rip + long_2f6a28]
	lea rcx, [rip + long_2f6a30]
	lea r15, [rbp - 256]
	cmove rcx, rdi
	cmove rdx, rax
	mov rdi, rbx
	mov r13, qword ptr [rcx]
	mov qword ptr [rbp - 72], rdx
	mov r14d, dword ptr [rdx]
	mov rdx, r15
	mov esi, r14d
	call pick_replacement_station
	mov r12d, dword ptr [r15]
	mov r15d, r14d
	sub r15d, r12d
	jle .L1b0e98
	cmp r15d, 2
	jg .L1b145e
	not r12d
	lea rcx, [rip + pointer_23d310]
	lea eax, [r14 + r12 + 3]
	cdqe
	mov rax, qword ptr [rcx + 8*rax]
	jmp .L1b17ca
.L1b0770:
	lea rdi, [rip + data_2580d0]
.L1b0777:
	call translate_text
	jmp .L1ad3ae
.L1b0781:
	add r13d, 256
	xor ecx, ecx
	xor edx, edx
	cmp r12d, 231
	mov sil, 1
	setne dl
	cmove r13d, ecx
	lea edx, [rdx + 4*rdx + 17]
.L1b07a1:
	xor edi, edi
.L1b07a3:
	mov rbx, qword ptr [rbp - 48]
	mov r8d, 3159870661
	mov r9d, 1392949774
	vpxor xmm0, xmm0, xmm0
	and dword ptr [rbx + 32], 0
	cmp byte ptr [rbp - 72], 0
	mov byte ptr [rbx], sil
	mov byte ptr [rbx + 1], dl
	mov rdx, qword ptr [rbp - 56]
	mov byte ptr [rbx + 2], cl
	mov byte ptr [rbx + 3], 0
	mov dword ptr [rbx + 4], r13d
	cmove r9d, r8d
	test r14d, r14d
	mov r14, qword ptr [rbp - 64]
	mov r8d, 2326320663
	cmovne r9d, r8d
	test eax, eax
	cmovns r9d, r8d
	mov qword ptr [rbx + 8], r14
	vmovdqu xmmword ptr [rbx + 16], xmm0
	mov qword ptr [rbx + 40], rdi
	mov dword ptr [rbx + 36], r9d
	mov rdi, r14
	movsx esi, word ptr [rdx + 16]
	call build_ped_display_name
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov r14, qword ptr [rip + nearby_ped_list]
	mov r15, qword ptr [rbp - 96]
	mov rdi, rax
	movsx esi, word ptr [r14 + r15 + 18]
	call append_number
	cmp byte ptr [r14 + r15 + 21], 0
	mov rbx, rax
	je .L1b0857
	cmp byte ptr [rbp - 72], 0
	lea rax, [rip + aMInView]
	lea rdi, [rip + aMDeadInView]
	cmove rdi, rax
	jmp .L1b0864
.L1b0857:
	cmp byte ptr [rbp - 72], 0
	je .L1b086e
	lea rdi, [rip + aMDead]
.L1b0864:
	call translate_text
	mov rsi, rax
	jmp .L1b0875
.L1b086e:
	lea rsi, [rip + menu_pages_data_262524]
.L1b0875:
	mov rdi, rbx
	jmp .L1aba8b
.L1b087d:
	lea r15, [rip + aStoryCharacter]
	jmp .L1b144a
.L1b0889:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_242480]
	test r14d, r14d
	mov r14, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aAllNearbyPeds]
	lea rdi, [rip + aSelectedPeds]
	cmove rax, r14
	mov qword ptr [rbx], 4353
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	call translate_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov esi, dword ptr [rip + picked_entity_count]
	jmp .L1afdd4
.L1b08f2:
	mov rcx, qword ptr [rbp - 80]
	mov r15, qword ptr [rbp - 56]
	lea rax, [rip + menu_pages_pointer_23dc90]
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241e20]
	mov rax, qword ptr [rax + 8*rcx]
	add r15d, 2
	mov dword ptr [rbx], 5177344
	mov dword ptr [rbx + 4], r15d
	jmp .L1b0fb9
.L1b0924:
	mov rcx, qword ptr [rbp - 80]
	lea rax, [rip + menu_pages_pointer_23dc90]
	mov rax, qword ptr [rax + 8*rcx]
.L1b0933:
	mov rdx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 112]
	test r14d, r14d
	vpxor xmm0, xmm0, xmm0
	setne cl
	mov byte ptr [rdx], 6
	and dword ptr [rsi + 3], 0
	and dword ptr [rsi], 0
	or byte ptr [rbp - 120], cl
	mov qword ptr [rdx + 8], rax
	lea rax, [rdx + 16]
	vmovdqu ymmword ptr [rax], ymm0
	jne .L1ab474
	cmp dword ptr [rip + picked_entity_count], 0
	jne .L1ab474
	cmp dword ptr [rip + is_apply_to_all_peds], 0
	jne .L1ab474
	lea rax, [rip + aSelectPedsInTh]
	jmp .L1af5a1
	test r15, r15
	je .L1b1554
	mov rdi, qword ptr [rbp - 64]
	mov rdx, r15
	xor ecx, ecx
	lea rsi, [rdi + 192]
	call format_station_name
	jmp .L1b156d
	mov r14, qword ptr [rbp - 64]
	xor edi, edi
	test r15, r15
	lea r12, [rbp - 256]
	lea r13, [rip + data_265828]
	lea rbx, [rip + text_2655f9]
	setne dil
	mov rsi, r12
	cmovne r13, r14
	call get_media_playback_position
	mov r15d, 1000
	cdq
	mov rdi, r14
	idiv r15d
	mov esi, eax
	call append_time_minutes_seconds
	mov rdi, rax
	mov rsi, rbx
	call append_string
	mov ecx, dword ptr [r12]
	mov rdi, rax
	xor edx, edx
	xor esi, esi
	mov eax, ecx
	div r15d
	test ecx, ecx
	cmovg esi, eax
	call append_time_minutes_seconds
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aTime]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbx], 5
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
.L1b0a38:
	mov qword ptr [rbx + 40], r13
	jmp .L1ab474
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 4299030528
	mov qword ptr [rbx], rax
	lea rax, [rip + aSkipTrack]
	jmp .L1ac571
	mov rcx, qword ptr [rbp - 48]
	movabs rax, 21478899712
	lea rdx, [rip + aForward30Secon]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rcx], rax
	mov qword ptr [rcx + 8], rdx
	and qword ptr [rcx + 16], 0
	vmovdqu xmmword ptr [rcx + 24], xmm0
	and qword ptr [rcx + 40], 0
	cmp dword ptr [rip + is_radio_track_timer_on], 0
	jne .L1b0aa3
	cmp dword ptr [rip + is_radio_paused_custom], 0
	je .L1ab474
.L1b0aa3:
	lea rax, [rip + aPreviousTrack]
	jmp .L1af5a1
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 8593997824
	mov qword ptr [rbx], rax
	lea rax, [rip + aNextStation]
	jmp .L1ac571
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 12888965120
	mov qword ptr [rbx], rax
	lea rax, [rip + aPreviousStatio]
	jmp .L1ac571
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_2425a0]
	lea rax, [rip + aStations]
	mov qword ptr [rbx], 27649
	jmp .L1b0fb9
	mov rbx, qword ptr [rbp - 48]
	movabs rax, -4294939391
	mov qword ptr [rbx], rax
	lea rax, [rip + aSongsOfThisSta]
	jmp .L1b0b3a
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 4294994945
	mov qword ptr [rbx], rax
	lea rax, [rip + aSongsOfAllStat]
.L1b0b3a:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_2411d0]
	jmp .L1b0fb9
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aRadioOnFootHea]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + radio_boost_setting]
	jmp .L1aceb8
	mov rbx, qword ptr [rbp - 48]
	test r15, r15
	lea rax, [rip + aRadioOff]
	lea rcx, [rip + aRadioOn]
	cmovne rcx, rax
	movabs rax, 17183932416
	mov qword ptr [rbx], rax
.L1b0b8f:
	mov qword ptr [rbx + 8], rcx
	jmp .L1ac575
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aAirplayStation_0]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + radio_menu_switch_one]
	jmp .L1aceb8
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 25773867008
	mov qword ptr [rbx], rax
	lea rax, [rip + aAirplayPlayPau]
	jmp .L1ac571
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aAirplayAutoPau]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + radio_menu_option_value]
	jmp .L1aceb8
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aLeonidaPlayerO]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + radio_page_option_value]
	jmp .L1aceb8
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 30068834304
	mov qword ptr [rbx], rax
	lea rax, [rip + aNextSong]
	jmp .L1ac571
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 34363801600
	mov qword ptr [rbx], rax
	lea rax, [rip + aPreviousSong]
	jmp .L1ac571
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 38658768896
	mov qword ptr [rbx], rax
	lea rax, [rip + aPlayPause]
	jmp .L1ac571
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aShuffle]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + int_2f2c28]
	jmp .L1aceb8
	call get_media_mailbox
	mov r12d, dword ptr [rip + media_player_state_bits]
	mov r15, rax
	test r12b, 2
	je .L1b0cf3
	cmp byte ptr [rip + now_playing_text_three], 0
	mov rdi, qword ptr [rbp - 64]
	je .L1b0cdc
	mov rdi, qword ptr [rbp - 64]
	lea rdx, [rip + now_playing_text_three]
	lea rsi, [rdi + 90]
	call copy_utf8_string
	lea rsi, [rip + text_2656ab]
	mov rdi, rax
	call append_string
	mov rdi, rax
.L1b0cdc:
	mov rax, qword ptr [rbp - 64]
	lea rdx, [rip + now_playing_text_one]
	lea rsi, [rax + 192]
	call copy_utf8_string
.L1b0cf3:
	test r12b, 1
	lea rcx, [rip + aHelperNotRunni]
	lea rax, [rip + aCopyMp3sToData]
	not r12d
	cmove rax, rcx
	test r12b, 3
	jne .L1b1bf5
	test r15, r15
	je .L1b0d26
	cmp dword ptr [r15 + 16], 0
	je .L1b1bee
.L1b0d26:
	mov rax, qword ptr [rbp - 64]
	jmp .L1b1bf5
	vpmovsxwd xmm0, qword ptr [rip + menu_pages_long_242db0]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aVolume]
	mov qword ptr [rbx], 3
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + menu_delay_setting]
	jmp .L1abb90
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aFolderStations]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + is_custom_radio_enabled]
	jmp .L1aceb8
	call get_media_track_block
	xor esi, esi
	test rax, rax
	je .L1b0d95
	mov ecx, dword ptr [rax]
	cmp ecx, 826430293
	jne .L1b0d95
	mov esi, dword ptr [rax + 8]
.L1b0d95:
	mov r14, qword ptr [rbp - 64]
	mov rdi, r14
	call append_number
	test dword ptr [rip + media_player_state_bits], 1
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aHelperNotRunni]
	movabs rcx, 55838638080
	mov qword ptr [rbx], rcx
	lea rcx, [rip + aRescanFolderSt]
	cmovne rax, r14
	jmp .L1ae898
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aRepeatOneSong]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + radio_shared_state_switch]
	jmp .L1aceb8
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_2422c0]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aSeekStepL2R2On]
	mov qword ptr [rbx], 4
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + int_2cb938]
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + menu_pages_pointer_23d340]
	jmp .L1ac880
.L1b0e2a:
	cmp qword ptr [rbp - 104], 0
	je .L1b0e41
	push 100
	pop rdx
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 104]
	call append_track_names
.L1b0e41:
	cmp r13b, 1
	lea rax, [rip + aTrack]
	lea rcx, [rip + aArtist]
	lea rsi, [rip + data_25feb6]
	lea rdx, [rip + data_265828]
	mov rbx, qword ptr [rbp - 48]
	vpxor xmm0, xmm0, xmm0
	cmove rcx, rax
	test r15, r15
	cmovne rdx, rsi
	cmp qword ptr [rbp - 104], 0
	mov qword ptr [rbx], 5
	mov qword ptr [rbx + 8], rcx
	cmovne rdx, qword ptr [rbp - 64]
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	jmp .L1ad7a3
.L1b0e98:
	test rax, rax
	je .L1b17c3
	mov rdi, qword ptr [rbp - 64]
	mov rdx, rax
	xor ecx, ecx
	lea rsi, [rdi + 192]
	call format_station_name
	jmp .L1b17ca
.L1b0ebb:
	lea rdx, [rip + data_265828]
.L1b0ec2:
	mov rdi, r15
	mov rsi, r12
	call copy_utf8_string
.L1b0ecd:
	xor ecx, ecx
.L1b0ecf:
	mov rbx, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 64]
	test rcx, rcx
	lea rax, [rip + aStatus]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbx], 5
	cmovne r14, rcx
	jmp .L1abdd9
.L1b0ef5:
	cmp r12d, 38
	setne al
	or al, byte ptr [rbp - 120]
	je .L1b147f
	mov ecx, r12d
	mov rax, qword ptr [rbp - 56]
	xor eax, 1
	xor ecx, 38
	or ecx, eax
	jne .L1b18fb
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 128]
	mov r14, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rip + aFavorites]
	mov word ptr [rbx], 28929
	and word ptr [rax + 4], 0
	and dword ptr [rax], 0
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rbx + 8], r14
	vmovdqu ymmword ptr [rax], ymm0
	vzeroupper
	call translate_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	mov rbx, rax
	push 1
	pop r13
	mov edi, r13d
	call count_search_matches
	mov rdi, rbx
	mov esi, eax
	call append_number
	lea rsi, [rip + data_264efd]
	mov rdi, rax
.L1b0f80:
	call append_string
	jmp .L1aa68a
.L1b0f8a:
	xor eax, eax
.L1b0f8c:
	lea rcx, [rip + menu_pages_data_281aa4]
	movsxd rdi, dword ptr [rcx + 4*rax]
	add rdi, rcx
	jmp .L1ae58a
.L1b0f9f:
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241700]
	lea rax, [rip + aAttachment]
	mov qword ptr [rbx], 25089
.L1b0fb9:
	mov qword ptr [rbx + 8], rax
	jmp .L1ac9e0
.L1b0fc2:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aManualPlacemen]
	mov qword ptr [rbx], 24321
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
	jmp .L1ae812
.L1b0fe2:
	lea ecx, [rax - 23]
	cmp ecx, 2
	ja .L1b1500
	mov ecx, ecx
	lea rdx, [rip + menu_pages_data_281934]
	mov rbx, qword ptr [rbp - 48]
	inc eax
	movsxd rsi, dword ptr [rdx + 4*rcx]
	mov dword ptr [rbx], 3604480
	mov dword ptr [rbx + 4], eax
	add rsi, rdx
	lea rdx, [rip + menu_pages_data_281940]
	mov qword ptr [rbx + 8], rsi
	and qword ptr [rbx + 16], 0
	vmovd xmm0, dword ptr [rdx + 4*rcx]
	jmp .L1ad11a
	cmp dword ptr [rip + livery_sticker_split_count], 0
	je .L1b1da6
	mov rax, qword ptr [rbp - 48]
	add rax, 2
	mov byte ptr [rax], 28
	cmp dword ptr [rip + int_2efe94], 0
	je .L1b1063
	mov rax, qword ptr [rip + model_entry_table]
	mov edx, dword ptr [rip + int_2efe94]
	mov rsi, qword ptr [rbp - 80]
	mov ecx, 2326320663
	cmp edx, dword ptr [rax + 8*rsi]
	je .L1b109e
.L1b1063:
	mov eax, dword ptr [rip + open_menu_page_id]
	cmp eax, 122
	ja .L1b10a5
	mov rax, qword ptr [rip + model_entry_table]
	mov rcx, qword ptr [rbp - 80]
	mov esi, dword ptr [rax + 8*rcx]
	movsxd rax, dword ptr [rip + open_menu_page_id]
	lea rcx, [rip + data_271590]
	mov edx, dword ptr [rcx + 8*rax]
	push 5
	pop rdi
	call find_favorite_index
	mov ecx, 14630035
	test eax, eax
	js .L1b10a5
.L1b109e:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 36], ecx
.L1b10a5:
	mov eax, dword ptr [rip + open_menu_page_id]
	cmp eax, -2
	jg .L1b1866
	mov rax, qword ptr [rip + model_entry_table]
	mov rcx, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 64]
	lea rbx, [rbp - 448]
	mov rdx, rbx
	mov r12, qword ptr [rax + 8*rcx]
	mov rdi, r14
	mov rsi, r12
	shr rsi, 32
	and esi, 16777215
	call append_font_color_tag
	mov r15, rax
	mov rax, r12
	lea rcx, [rip + menu_pages_data_2803d0]
	add r14, 183
	shr rax, 58
	and eax, 3
	movsxd rdi, dword ptr [rcx + 4*rax]
	add rdi, rcx
	call translate_text
	mov rdi, r15
	mov rsi, r14
	mov rdx, rax
	call copy_utf8_string
	shr r12, 60
	lea rcx, [rip + menu_pages_data_2803e0]
	mov r15, rax
	movsxd rdi, dword ptr [rcx + 4*r12]
	add rdi, rcx
	call translate_text
	mov rdi, r15
	mov rsi, r14
	mov rdx, rax
	call copy_utf8_string
	lea rsi, [rip + menu_pages_data_26517d]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov rsi, rbx
	jmp .L1aba8b
	cmp dword ptr [rip + vehicle_part_page_id], 0
	je .L1b175a
.L1b116a:
	mov eax, dword ptr [rip + vehicle_part_page_id]
	cmp eax, 2
	jne .L1b1a61
	cmp dword ptr [rbp - 56], 6
	ja .L1b1a56
	mov eax, dword ptr [rbp - 56]
	lea rcx, [rip + menu_pages_data_23cb10]
	mov rbx, qword ptr [rbp - 48]
	imul rax, rax, 48
	vmovdqu ymm0, ymmword ptr [rax + rcx]
	vmovups ymm1, ymmword ptr [rax + rcx + 16]
	vmovups ymmword ptr [rbx + 16], ymm1
	vmovdqu ymmword ptr [rbx], ymm0
	mov dword ptr [rbx + 36], 17554035
	jmp .L1ab474
	push -1
	pop rcx
	lea rax, [rip + vehicle_part_group_counts]
	xor r12d, r12d
.L1b11c2:
	cmp r12, 11
	je .L1b1da6
	xor edx, edx
	cmp dword ptr [rax], 0
	setg dl
	add ecx, edx
	cmp ecx, dword ptr [rbp - 56]
	jge .L1b1645
	inc r12
	add rax, 4
	jmp .L1b11c2
	cmp dword ptr [rbp - 56], 7
	jg .L1b15fc
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rip + pointer_224970]
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rip + data_27b4c0]
	mov rdx, rdi
	mov rax, rdi
	shl rdx, 5
	shl rax, 4
	mov rdx, qword ptr [rdx + rsi]
	lea rsi, [rip + vehicle_handling_slider_values]
	lea rsi, [rsi + 4*rdi]
	mov edi, dword ptr [rax + rcx + 8]
	mov qword ptr [rbx], 33554435
	mov qword ptr [rbx + 8], rdx
	mov qword ptr [rbx + 16], rsi
	mov rax, qword ptr [rax + rcx]
	mov qword ptr [rbx + 24], rax
	mov dword ptr [rbx + 32], edi
	and dword ptr [rbx + 36], 0
	jmp .L1ac9ea
.L1b124c:
	mov rax, qword ptr [rbp - 56]
	and eax, 2147483646
	cmp eax, 4
	jne .L1b16b9
	mov rcx, qword ptr [rip + active_toggle_bits]
	xor edx, edx
	lea rsi, [rip + aHeadScale]
	lea rax, [rip + aEarShape]
	shr rcx, 36
	cmp dword ptr [rbp - 56], 4
	setne dl
	cmove rax, rsi
	inc edx
	test edx, ecx
	je .L1b1c55
	xor ecx, ecx
	cmp dword ptr [rbp - 56], 4
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rip + data_2ede50]
	mov qword ptr [rsi], 3
	mov qword ptr [rsi + 8], rax
	sete cl
	xor ecx, 37
	lea rcx, [rdx + 4*rcx]
	mov qword ptr [rsi + 16], rcx
	movabs rcx, 429496729600
	mov qword ptr [rsi + 24], rcx
	mov dword ptr [rsi + 32], 5
.L1b12cd:
	and qword ptr [rsi + 40], 0
	jmp .L1b2197
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + aRightStick]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rcx], 5
	mov qword ptr [rcx + 8], rax
	and qword ptr [rcx + 16], 0
	lea rax, [rip + aOrbitZoom]
	vmovdqu xmmword ptr [rcx + 24], xmm0
	jmp .L1b2193
	mov rcx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241910]
	lea rax, [rip + aFacePresets]
	mov qword ptr [rcx], 40449
	mov qword ptr [rcx + 8], rax
	and qword ptr [rcx + 16], 0
	jmp .L1b1360
	mov eax, dword ptr [rip + preview_stage]
	cmp eax, 2
	jne .L1b16f8
	mov rcx, qword ptr [rbp - 48]
	movabs rax, -8584364032
	mov qword ptr [rcx], rax
	lea rax, [rip + aKeepFaceUntilO]
.L1b1353:
	mov qword ptr [rcx + 8], rax
	and qword ptr [rcx + 16], 0
.L1b135c:
	vpxor xmm0, xmm0, xmm0
.L1b1360:
	vmovdqu xmmword ptr [rcx + 24], xmm0
.L1b1365:
	and qword ptr [rcx + 40], 0
	jmp .L1b2197
.L1b136f:
	cmp dword ptr [rip + model_group_entry_count], 0
	je .L1b1843
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rbx + 2], 17
	mov dword ptr [rbx + 4], eax
	cmp dword ptr [rip + model_list_kind], 3
	jne .L1b1a3a
	mov rdi, qword ptr [rbp - 56]
	call get_highlighted_preset_hash
	mov rcx, rax
	shr rcx, 32
	cmp ecx, 741043634
	jne .L1b1c76
	cmp eax, 1167895363
	je .L1b22bd
	cmp eax, 3291481705
	je .L1b22c6
	cmp eax, 3443188709
	je .L1b22cf
	cmp eax, 2763437601
	jne .L1b1c76
	lea rdi, [rip + aFurry1]
	jmp .L1b22d6
.L1b13ec:
	mov rdi, qword ptr [rbp - 56]
	call get_category_list_entry
	test eax, eax
	js .L1b1853
	mov r12d, eax
	push 16
	pop rdi
	lea rdx, [rbp - 448]
	mov esi, eax
	call get_data_table_record
	test rax, rax
	je .L1b1bd3
	cmp dword ptr [rax], 741043634
	movzx r13d, word ptr [rax + 6]
	jne .L1b1c05
	lea rdi, [rip + aFurryNoPawsCla]
	call translate_text
	jmp .L1b1c19
.L1b143c:
	mov edi, dword ptr [rbp - 448]
	call get_data_status_text
	mov r15, rax
.L1b144a:
	mov rbx, qword ptr [rbp - 48]
	mov qword ptr [rbx], 5
	mov qword ptr [rbx + 8], r15
	jmp .L1ae1ee
.L1b145e:
	lea ebx, [r15 - 3]
	call get_custom_track_count
	cmp ebx, eax
	jae .L1b1791
	mov rsi, qword ptr [rbp - 64]
	mov edi, ebx
	call get_track_title
	jmp .L1b17ce
.L1b147f:
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 48]
	vpxor xmm0, xmm0, xmm0
	lea rdx, [rip + held_key_codes]
	lea rsi, [rip + aVehicleMenuOnl]
	add rax, 2
	mov word ptr [rcx], 31745
	and word ptr [rax + 4], 0
	and dword ptr [rax], 0
	lea rax, [rip + aGameReadyVehic]
	mov qword ptr [rcx + 8], rax
	lea rax, [rcx + 16]
	vmovdqu ymmword ptr [rax], ymm0
	mov eax, dword ptr [rip + menu_tab_depth]
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	xor ecx, ecx
	shl rax, 2
.L1b14d3:
	cmp rax, rcx
	je .L1ab474
	mov edi, dword ptr [rcx + rdx]
	cmp edi, 234
	je .L1b14ef
	cmp edi, 159
	jne .L1b14fa
.L1b14ef:
	mov rdi, qword ptr [rbp - 48]
	mov byte ptr [rdi], 5
	mov qword ptr [rdi + 40], rsi
.L1b14fa:
	add rcx, 4
	jmp .L1b14d3
.L1b1500:
	cmp eax, 26
	jne .L1b198d
	cmp dword ptr [rip + selected_spooner_list], 2
	jne .L1b198d
	cmp dword ptr [rip + has_selection_extra_rows], 0
	je .L1b1c8a
	mov esi, dword ptr [rip + has_selection_extra_rows]
	mov r14, qword ptr [rbp - 64]
	mov rdi, r14
	call append_hex_number
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241d20]
	lea rax, [rip + aScenarioId]
	mov qword ptr [rbx], 5
	jmp .L1abdd9
.L1b1554:
	cmp r14d, 255
	lea rcx, [rip + aRadioOff]
	lea rax, [rip + data_25fea9]
	cmove rax, rcx
.L1b156d:
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rip + aStation]
	jmp .L1ae891
.L1b157d:
	mov rcx, qword ptr [rbp - 56]
	setg al
	movzx eax, al
	sub ecx, eax
	lea rax, [rip + aStylesWholeCar]
	mov qword ptr [rbp - 56], rcx
	mov cl, 41
	je .L1b18e1
	push -1
	pop rsi
	xor edi, edi
	lea r8, [rip + vehicle_part_order]
	lea r9, [rip + data_271590]
	xor r10d, r10d
	xor r11d, r11d
	mov edx, esi
.L1b15b7:
	movsxd r14, dword ptr [rip + vehicle_part_order_count]
	test edx, edx
	jns .L1b18c7
	cmp r10, r14
	jge .L1b18c7
	movzx edx, byte ptr [r10 + r8]
	lea r12d, [rdi + 1]
	cmp r12d, dword ptr [rbp - 56]
	movzx r14d, byte ptr [r9 + 8*rdx + 6]
	mov edx, esi
	cmove edx, r14d
	bt r11d, r14d
	cmovae edi, r12d
	cmovb edx, esi
	bts r11d, r14d
	inc r10
	jmp .L1b15b7
.L1b15fc:
	cmp dword ptr [rbp - 56], 10
	je .L1b1d11
	cmp dword ptr [rbp - 56], 9
	je .L1b1d33
	cmp dword ptr [rbp - 56], 8
	jne .L1b1d55
	vpmovsxbd xmm0, dword ptr [rip + menu_pages_int_23fee4]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aTopSpeed]
	mov qword ptr [rbx], 327683
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + handling_loaded_model]
	jmp .L1abb90
.L1b1645:
	mov r15d, dword ptr [rax]
	test r15d, r15d
	je .L1b1da6
	mov rbx, qword ptr [rbp - 48]
	lea eax, [r12 + 1000]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rbx], 10497
	mov dword ptr [rbx + 4], eax
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	mov edi, dword ptr [rip + open_menu_page_id]
	call is_livery_slot
	test eax, eax
	je .L1b1e6f
	mov eax, dword ptr [rip + open_menu_page_id]
	cmp eax, 116
	jne .L1b1e9b
	cmp r12, 5
	jae .L1b1eb6
	lea rax, [rip + menu_pages_pointer_23eb20]
	jmp .L1b1ea8
.L1b16b9:
	mov rax, qword ptr [rbp - 56]
	add eax, -6
	cmp eax, 6
	ja .L1b1efd
	lea rcx, [rip + jpt_1B16D7]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241f40]
	lea rax, [rip + aScars]
	mov qword ptr [rbx], 30721
	jmp .L1b0fb9
.L1b16f8:
	cmp dword ptr [rip + has_preview_variants], 0
	lea rcx, [rip + aFacePreset]
	lea rdx, [rip + aEyes]
	lea rdi, [rip + aLoading]
	lea rsi, [rip + aOriginal]
	vpxor xmm0, xmm0, xmm0
	cmove rdx, rcx
	cmp eax, 1
	cmove rsi, rdi
	cmp eax, 3
	lea rax, [rip + aKept]
	cmovne rax, rsi
	mov rsi, qword ptr [rbp - 48]
	mov qword ptr [rsi], 5
	mov qword ptr [rsi + 8], rdx
	and qword ptr [rsi + 16], 0
	vmovdqu xmmword ptr [rsi + 24], xmm0
	mov qword ptr [rsi + 40], rax
	jmp .L1b2197
.L1b175a:
	cmp dword ptr [rip + vehicle_part_order_count], 0
	je .L1b116a
	cmp dword ptr [rbp - 56], 5
	ja .L1b1db6
	imul rax, qword ptr [rbp - 80], 48
	lea rcx, [rip + menu_pages_data_23c9f0]
	mov rbx, qword ptr [rbp - 48]
	vmovdqu ymm0, ymmword ptr [rax + rcx]
	vmovups ymm1, ymmword ptr [rax + rcx + 16]
	jmp .L1ac2ce
.L1b1791:
	sub r12d, r14d
	cmp r12d, -10
	jl .L1b17c3
	lea rdi, [rip + aFolderStation]
	call translate_text
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rax
	call append_string
	add r15d, -2
	mov rdi, rax
	mov esi, r15d
	call append_number
	jmp .L1b17ce
.L1b17c3:
	lea rax, [rip + data_25fea9]
.L1b17ca:
	mov qword ptr [rbp - 64], rax
.L1b17ce:
	mov rcx, qword ptr [rbp - 64]
	xor eax, eax
.L1b17d4:
	cmp rax, 35
	je .L1b17e4
	mov qword ptr [r13 + 8*rax], rcx
	inc rax
	jmp .L1b17d4
.L1b17e4:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_2410e0]
	cmp dword ptr [rbp - 88], 32
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 72]
	lea rax, [rip + aOff_0]
	mov qword ptr [r13], rax
	lea rax, [rip + aStationInEvery]
	mov qword ptr [rcx], 4
	mov qword ptr [rcx + 8], rax
	mov qword ptr [rcx + 16], rdx
	vmovdqu xmmword ptr [rcx + 24], xmm0
	mov qword ptr [rcx + 40], r13
	jne .L1ab474
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aShopClubMusic]
	mov qword ptr [rbx + 8], rax
	mov dword ptr [rbx + 36], 765492811
	jmp .L1ab474
.L1b1843:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNoOutfits]
	jmp .L1ae1e3
.L1b1853:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNoOutfits]
	mov byte ptr [rbx], 5
	jmp .L1b1be5
.L1b1866:
	cmp dword ptr [rip + open_menu_page_id], 0
	js .L1b1b74
	mov eax, dword ptr [rip + open_menu_page_id]
	cmp eax, 111
	jne .L1b1b74
	mov rax, qword ptr [rip + model_entry_table]
	mov rcx, qword ptr [rbp - 80]
	mov rax, qword ptr [rax + 8*rcx]
	mov rcx, qword ptr [rbp - 64]
	shr rax, 32
	mov qword ptr [rbp - 72], rcx
	cmp eax, 250
	ja .L1b1b7c
	lea rcx, [rip + menu_pages_data_280420]
	mov rdi, qword ptr [rbp - 64]
	lea rdx, [rbp - 256]
	mov esi, dword ptr [rcx + 4*rax]
	call append_font_color_tag
	jmp .L1b1b78
.L1b18c7:
	test edx, edx
	js .L1b18e1
	mov eax, edx
	lea rcx, [rip + data_23e820]
	shl rax, 4
	mov rax, qword ptr [rax + rcx + 8]
	mov cl, 43
	jmp .L1b18e4
.L1b18e1:
	push -1
	pop rdx
.L1b18e4:
	mov rbx, qword ptr [rbp - 48]
	mov byte ptr [rbx], 1
	mov byte ptr [rbx + 1], cl
	and word ptr [rbx + 2], 0
	mov dword ptr [rbx + 4], edx
	jmp .L1ac571
.L1b18fb:
	cmp r12d, 38
	jne .L1b1cac
	mov r15, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	lea r12, [rip + data_267d60]
	lea rdi, [rip + data_26eb50]
	add r15d, -2
	mov dword ptr [rbx], 9985
	mov dword ptr [rbx + 4], r15d
	mov qword ptr [rbx + 8], r14
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	movsxd rbx, r15d
	imul r15, rbx, 12
	mov eax, dword ptr [r15 + r12 + 4]
	add rdi, rax
	call translate_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	movzx r15d, word ptr [r15 + r12 + 2]
	mov edi, ebx
	mov r14, rax
	call get_category_member_position
	add r15d, eax
	mov rdi, r14
	jmp .L1b1ed8
.L1b198d:
	add eax, -16
	cmp eax, 6
	ja .L1b1c8a
	lea rcx, [rip + jpt_1B19A7]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241d20]
	movabs rax, 21474852609
	lea rcx, [rip + aAnimationsPlay]
	jmp .L1ac518
.L1b19cb:
	cmp dword ptr [rip + dress_target_mode], 0
	je .L1b1e79
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aResetOutfit]
	mov qword ptr [rbx + 8], rax
	mov byte ptr [rbx], 0
	mov byte ptr [rbx + 2], 79
	mov dword ptr [rbx + 4], 132
	jmp .L1ab474
.L1b19fa:
	mov rdi, qword ptr [rbp - 56]
	sub edi, 2
	lea rax, [rip + data_281fd0]
	mov rcx, qword ptr [rbp - 48]
	movzx eax, byte ptr [rdi + rax]
	mov byte ptr [rcx + 1], -128
	mov dword ptr [rcx + 4], edi
	je .L1b1a30
	cmp dword ptr [rbp - 56], 22
	je .L1b1a30
	lea rcx, [rip + menu_pages_data_281c00]
	mov rdx, qword ptr [rbp - 48]
	mov eax, dword ptr [rcx + 4*rax]
	mov dword ptr [rdx + 36], eax
.L1b1a30:
	call get_costume_category_name
	jmp .L1b22db
.L1b1a3a:
	mov rdx, qword ptr [rbp - 56]
	mov rax, qword ptr [rip + model_group_entries]
	mov rdi, qword ptr [rbp - 64]
	mov ecx, edx
	shl ecx, 5
	mov esi, dword ptr [rax + rcx]
	jmp .L1b1c80
.L1b1a56:
	mov rax, qword ptr [rbp - 56]
	add eax, -7
	mov qword ptr [rbp - 56], rax
.L1b1a61:
	mov eax, dword ptr [rip + vehicle_part_page_id]
	cmp eax, 7
	sete al
	cmp dword ptr [rbp - 56], 3
	setl cl
	and cl, al
	cmp cl, 1
	jne .L1b1aaf
	cmp dword ptr [rbp - 56], 2
	jl .L1b1c2a
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_240e80]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNoPlate]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + handling_file_row_value]
	jmp .L1abb90
.L1b1aaf:
	mov eax, dword ptr [rip + vehicle_part_page_id]
	mov r8, qword ptr [rbp - 56]
	xor ecx, ecx
	cmp eax, 7
	setne cl
	lea eax, [rcx + 2*rcx]
	lea eax, [r8 + rax - 3]
	push -1
	pop rcx
	xor edx, edx
	lea rsi, [rip + vehicle_part_order]
	lea r15, [rip + data_271590]
	xor edi, edi
	mov r14d, ecx
.L1b1ae1:
	movsxd r8, dword ptr [rip + vehicle_part_order_count]
	cmp rdi, r8
	jge .L1b1b20
	test r14d, r14d
	jns .L1b1b20
	movzx r14d, byte ptr [rdi + rsi]
	cmp edx, eax
	movzx r8d, byte ptr [r15 + 8*r14 + 6]
	mov r9d, dword ptr [rip + vehicle_part_page_id]
	cmovne r14d, ecx
	xor r10d, r10d
	cmp r9d, r8d
	sete r10b
	cmovne r14d, ecx
	inc rdi
	add edx, r10d
	jmp .L1b1ae1
.L1b1b20:
	test r14d, r14d
	js .L1b1d78
	mov r12b, 44
	je .L1b1b48
	mov edi, r14d
	call is_livery_slot
	test eax, eax
	jne .L1b1b48
	xor eax, eax
	cmp r14d, 84
	sete al
	lea r12d, [rax + 2*rax + 41]
.L1b1b48:
	mov rbx, qword ptr [rbp - 48]
	mov eax, r14d
	lea rcx, [rip + aRims]
	movzx eax, word ptr [r15 + 8*rax + 4]
	mov byte ptr [rbx], 1
	mov byte ptr [rbx + 1], r12b
	and word ptr [rbx + 2], 0
	mov dword ptr [rbx + 4], r14d
.L1b1b6c:
	add rcx, rax
	jmp .L1b0b8f
.L1b1b74:
	mov rax, qword ptr [rbp - 64]
.L1b1b78:
	mov qword ptr [rbp - 72], rax
.L1b1b7c:
	cmp dword ptr [rip + open_menu_page_id], 0
	js .L1b1dc6
	movsxd rax, dword ptr [rip + open_menu_page_id]
	lea rcx, [rip + data_271590]
	mov edi, dword ptr [rcx + 8*rax]
	call find_mod_group_info
	mov rsi, qword ptr [rip + model_entry_table]
	test rax, rax
	je .L1b1dcd
	mov rcx, qword ptr [rbp - 80]
	xor edx, edx
	mov r14, rax
	mov r13b, 1
	mov r12, qword ptr [rsi + 8*rcx]
	movzx ecx, byte ptr [rax + 5]
	shr r12, 32
	cmp r12, rcx
	cmova r12d, edx
	jmp .L1b1dd6
.L1b1bd3:
	mov rbx, qword ptr [rbp - 48]
	mov byte ptr [rbx], 5
	mov edi, dword ptr [rbp - 448]
	call get_data_status_text
.L1b1be5:
	mov qword ptr [rbx + 8], rax
	jmp .L1abc59
.L1b1bee:
	lea rax, [rip + aPaused]
.L1b1bf5:
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rip + aSong]
	jmp .L1ae891
.L1b1c05:
	movzx edi, word ptr [rax + 4]
	cmp di, 2491
	ja .L1b1f9f
	call get_catalog_entry_name
.L1b1c19:
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rax
	call copy_label_text
	jmp .L1b1fc5
.L1b1c2a:
	cmp dword ptr [rbp - 56], 0
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax], 4915200
	je .L1b2151
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aRandomPlate]
	mov dword ptr [rbx + 4], 2
	jmp .L1ac571
.L1b1c55:
	mov rcx, qword ptr [rbp - 48]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rcx], 5
	mov qword ptr [rcx + 8], rax
	vmovdqu xmmword ptr [rcx + 16], xmm0
	and dword ptr [rcx + 32], 0
	jmp .L1b218c
.L1b1c76:
	mov rdi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
	mov esi, eax
.L1b1c80:
	call append_outfit_name
	jmp .L1ab474
.L1b1c8a:
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241900]
	movabs rax, 4295031809
	lea rcx, [rip + aOutfitPresetsD]
	jmp .L1ac518
.L1b1cac:
	lea ecx, [r12 - 22]
	cmp ecx, 17
	ja .L1b2016
	lea rdx, [rip + jpt_1B1CC8]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	cmp dword ptr [rbp - 56], 0
	je .L1b2c94
	cmp dword ptr [rip + dress_target_mode], 0
	mov rdx, qword ptr [rbp - 56]
	setne al
	cmp edx, 3
	setge cl
	and cl, al
	movzx ecx, cl
	lea eax, [rdx + rcx - 1]
	cmp eax, 13
	jne .L1b2df8
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aSaveCurrentOut]
	mov qword ptr [rbx], 15873
	jmp .L1b2bc8
.L1b1d11:
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241bb0]
	movabs rax, 261998379008
	lea rcx, [rip + aLoadHandlingFr]
	jmp .L1ac518
.L1b1d33:
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241440]
	movabs rax, 257703411712
	lea rcx, [rip + aSaveHandlingTo]
	jmp .L1ac518
.L1b1d55:
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 96]
	and word ptr [rbx], 0
	mov byte ptr [rbx + 2], 30
	and dword ptr [rax], 0
	mov byte ptr [rax + 4], 0
	lea rax, [rip + aResetHandling]
	jmp .L1af22d
.L1b1d78:
	cmp dword ptr [rip + vehicle_part_page_id], 0
	jne .L1b1da6
	test eax, eax
	je .L1b1da6
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 128]
	mov word ptr [rbx], 28161
	and word ptr [rax + 4], 0
	and dword ptr [rax], 0
	lea rax, [rip + aRimSize]
	jmp .L1af22d
.L1b1da6:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNothingForThis_0]
	jmp .L1ae1e3
.L1b1db6:
	mov rax, qword ptr [rbp - 56]
	add eax, -6
	mov qword ptr [rbp - 56], rax
	jmp .L1b116a
.L1b1dc6:
	mov rsi, qword ptr [rip + model_entry_table]
.L1b1dcd:
	xor r13d, r13d
	xor r14d, r14d
	xor r12d, r12d
.L1b1dd6:
	mov rcx, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 72]
	mov esi, dword ptr [rsi + 8*rcx]
	call get_cached_item_name
	mov ebx, eax
	test r13b, r13b
	je .L1b1e2c
	test r12d, r12d
	jne .L1b1dfa
	test ebx, ebx
	jne .L1b2cd6
.L1b1dfa:
	add qword ptr [rbp - 64], 180
	mov al, byte ptr [r14 + 6]
	test r12d, r12d
	je .L1b22b8
	cmp al, 2
	jne .L1b22ec
	mov eax, r12d
	lea rcx, [rip + menu_pages_data_241a60]
	movsx r15d, byte ptr [rax + rcx - 1]
	jmp .L1b22fe
.L1b1e2c:
	test ebx, ebx
	jne .L1b2cd6
	mov eax, dword ptr [rip + open_menu_page_id]
	cmp eax, -1
	je .L1b2348
	cmp dword ptr [rip + selected_livery_slot], 0
	js .L1b1e5f
	mov edi, dword ptr [rip + open_menu_page_id]
	call is_livery_slot
	test eax, eax
	je .L1b2b17
.L1b1e5f:
	mov edi, dword ptr [rip + open_menu_page_id]
	call get_rim_category_name
	jmp .L1b2b22
.L1b1e6f:
	mov edi, r12d
	call get_table_label
	jmp .L1b1eb1
.L1b1e79:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aUndoLastChange]
	mov qword ptr [rbx + 8], rax
	mov byte ptr [rbx], 0
	mov byte ptr [rbx + 2], 52
	mov dword ptr [rbx + 4], 5
	jmp .L1ab474
.L1b1e9b:
	cmp r12, 8
	ja .L1b1eb6
	lea rax, [rip + menu_pages_pointer_23eb50]
.L1b1ea8:
	mov rdi, qword ptr [rax + 8*r12]
	call translate_text
.L1b1eb1:
	mov rsi, rax
	jmp .L1b1ebd
.L1b1eb6:
	lea rsi, [rip + data_25e0d0]
.L1b1ebd:
	mov rdi, qword ptr [rbp - 64]
	call append_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov rdi, rax
.L1b1ed8:
	mov esi, r15d
	jmp .L1aba7c
	mov rcx, qword ptr [rbp - 48]
	movabs rax, -4289396736
	mov qword ptr [rcx], rax
	lea rax, [rip + aResetFace]
	jmp .L1b1353
.L1b1efd:
	mov eax, dword ptr [rip + outfit_changer_model_group]
	cmp eax, 2
	jb .L1b21a7
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + aStoryCharacter]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rcx], 5
	mov qword ptr [rcx + 8], rax
	vmovdqu xmmword ptr [rcx + 16], xmm0
	and dword ptr [rcx + 32], 0
	lea rax, [rip + data_265828]
	jmp .L1b2193
	cmp dword ptr [rip + is_model_group_preview_on], 0
	je .L1b2168
	mov eax, dword ptr [rip + outfit_changer_model_group]
	cmp eax, 1
	ja .L1b2168
	vpmovsxbd xmm0, dword ptr [rip + menu_pages_int_24021c]
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + aEyeSize]
	mov qword ptr [rcx], 3
	mov qword ptr [rcx + 8], rax
	lea rax, [rip + is_outfit_pose_enabled]
	jmp .L1b23f8
	mov rcx, qword ptr [rbp - 48]
	movabs rax, -17174298624
	mov qword ptr [rcx], rax
	lea rax, [rip + aResetEyes]
	jmp .L1b1353
.L1b1f9f:
	lea rdi, [rip + aCharacter]
	call translate_text
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rax
	call copy_label_text
	mov rsi, qword ptr [rbp - 56]
	mov rdi, rax
	inc esi
	call append_number
.L1b1fc5:
	mov edi, r12d
	call get_entry_category
	mov rdi, qword ptr [rbp - 64]
	mov esi, eax
	call append_gender_tag
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov esi, r13d
	call append_number
	lea rsi, [rip + data_264efd]
	mov rdi, rax
	call append_string
	mov rbx, qword ptr [rbp - 48]
	add r12d, 16
	mov byte ptr [rbx + 1], 20
	mov dword ptr [rbx + 4], r12d
	jmp .L1ab474
.L1b2016:
	cmp r12d, 47
	je .L1b2916
	cmp r12d, 48
	je .L1b2976
	cmp r12d, 68
	je .L1b29b4
	cmp r12d, 113
	je .L1b2a34
	cmp r12d, 214
	je .L1b2aaf
	cmp r12d, 255
	jne .L1b2445
	mov rax, qword ptr [rip + item_group_sizes]
	movsxd r12, dword ptr [rip + selected_item_group]
	cmp word ptr [rax + 2*r12], 0
	je .L1b2b50
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + category_model_starts]
	mov byte ptr [rdi + 2], 19
	mov rbx, qword ptr [rip + item_group_start_offsets]
	mov ecx, dword ptr [rip + selected_item_category]
	movzx eax, word ptr [rbx + 2*r12]
	add eax, dword ptr [rbp - 56]
	mov esi, eax
	sub esi, dword ptr [rdx + 4*rcx]
	mov dword ptr [rdi + 4], esi
	mov r13, qword ptr [rip + model_entry_table]
	mov edi, dword ptr [r13 + 8*rax]
	call is_model_available
	test eax, eax
	je .L1b20be
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 36], 2326320663
.L1b20be:
	movzx eax, word ptr [rbx + 2*r12]
	mov r15, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 64]
	add r15d, eax
	mov esi, dword ptr [r13 + 8*r15]
	call request_item_display_name
	test eax, eax
	je .L1ab474
	mov rax, qword ptr [rip + item_name_offsets]
	mov rcx, qword ptr [rip + item_name_strings]
	movzx eax, word ptr [rax + 2*r12]
	test ax, ax
	sets dl
	test rcx, rcx
	sete sil
	or sil, dl
	jne .L1ab474
	add rcx, rax
	xor eax, eax
.L1b210e:
	mov rdx, qword ptr [rbp - 64]
	mov sil, byte ptr [rcx + rax]
	mov dl, byte ptr [rdx + rax]
	test sil, sil
	je .L1b370f
	test dl, dl
	je .L1ab474
	cmp sil, dl
	je .L1b214c
	or sil, 32
	lea edi, [rsi - 97]
	cmp dil, 25
	ja .L1ab474
	or dl, 32
	cmp sil, dl
	jne .L1ab474
.L1b214c:
	inc rax
	jmp .L1b210e
.L1b2151:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aPlateTextPs5Ke]
	mov dword ptr [rbx + 4], 1
	jmp .L1ac571
.L1b2168:
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + aEyeSize]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rcx], 5
	mov qword ptr [rcx + 8], rax
	and qword ptr [rcx + 16], 0
	vmovdqu xmmword ptr [rcx + 24], xmm0
.L1b218c:
	lea rax, [rip + aUnavailable]
.L1b2193:
	mov qword ptr [rcx + 40], rax
.L1b2197:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 36], 4215491435
	jmp .L1ab474
.L1b21a7:
	cmp dword ptr [rbp - 56], 9
	je .L1b23d2
	cmp dword ptr [rbp - 56], 8
	jne .L1b2401
	mov eax, dword ptr [rip + outfit_changer_model_group]
	push 1
	pop rcx
	cmp eax, ecx
	push 8
	pop rax
	mov rsi, qword ptr [rbp - 48]
	sbb eax, 0
	lea rdx, [rip + aEyeColor]
	lea rdi, [rip + int_2ca1f4]
	mov qword ptr [rsi], 3
	mov qword ptr [rsi + 8], rdx
	mov qword ptr [rsi + 16], rdi
	mov dword ptr [rsi + 24], ecx
	mov dword ptr [rsi + 28], eax
	mov dword ptr [rsi + 32], ecx
	jmp .L1b12cd
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241e20]
	movabs rax, 4294972929
	lea rcx, [rip + aOutfitChangerD]
	jmp .L1ac518
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241540]
	movabs rax, 4294992897
	lea rcx, [rip + aWeaponEditorIt]
	jmp .L1ac518
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_242200]
	movabs rax, 4294992641
	lea rcx, [rip + aConsumablesItU]
	jmp .L1ac518
	mov rbx, qword ptr [rbp - 48]
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241530]
	movabs rax, 55837851648
	lea rcx, [rip + aPossessThisPed]
	jmp .L1ac518
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241520]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aRelationship]
	mov qword ptr [rbx], 4
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + int_2ed718]
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + menu_pages_pointer_23d1c0]
	jmp .L1ac880
.L1b22b8:
	xor r15d, r15d
	jmp .L1b22fa
.L1b22bd:
	lea rdi, [rip + aFurry1Alternat]
	jmp .L1b22d6
.L1b22c6:
	lea rdi, [rip + aFurry2Wrap]
	jmp .L1b22d6
.L1b22cf:
	lea rdi, [rip + aFurry2]
.L1b22d6:
	call translate_text
.L1b22db:
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rax
	call copy_label_text
	jmp .L1ab474
.L1b22ec:
	xor r15d, r15d
	cmp r12d, 31
	adc r15d, 30
	sub r15d, r12d
.L1b22fa:
	test al, al
	je .L1b2359
.L1b22fe:
	mov rdi, qword ptr [rbp - 64]
	test r15d, r15d
	lea rax, [rip + text_25fec2]
	lea rsi, [rip + data_265828]
	cmovg rsi, rax
	call append_string
	mov rdi, rax
	mov esi, r15d
	call append_number
	cmp byte ptr [r14 + 6], 2
	lea rcx, [rip + data_265118]
	lea rsi, [rip + data_2534fa]
	mov rdi, rax
	cmove rsi, rcx
	call append_string
	jmp .L1b2381
.L1b2348:
	lea rdi, [rip + menu_pages_data_257a73]
	call translate_text
	jmp .L1b2b22
.L1b2359:
	mov rdi, qword ptr [rbp - 64]
	mov esi, r12d
	call append_number
	lea rsi, [rip + text_2655f9]
	mov rdi, rax
	call append_string
	movzx esi, byte ptr [r14 + 5]
	mov rdi, rax
	call append_number
.L1b2381:
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rcx + 40], rax
	test ebx, ebx
	jne .L1b2cd6
	test r12d, r12d
	je .L1b23c2
	cmp byte ptr [r14 + 6], 2
	jne .L1b23c2
	dec r12b
	mov ecx, 45709
	movzx eax, r12b
	bt ecx, eax
	jae .L1b2cbe
	lea rdi, [rip + aTurbo]
	jmp .L1b2cc5
.L1b23c2:
	mov edi, dword ptr [rip + open_menu_page_id]
	call get_rim_category_name
	jmp .L1b2cca
.L1b23d2:
	vpmovsxbd xmm0, dword ptr [rip + menu_pages_int_23fcf8]
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + aEyeType]
	mov qword ptr [rcx], 3
	mov qword ptr [rcx + 8], rax
	lea rax, [rip + int_2ca1f0]
.L1b23f8:
	mov qword ptr [rcx + 16], rax
	jmp .L1b1360
.L1b2401:
	cmp dword ptr [rip + preview_stage], 0
	je .L1b2417
	cmp dword ptr [rip + has_preview_variants], 0
	je .L1b2dc9
.L1b2417:
	mov rcx, qword ptr [rbp - 48]
	movabs rax, -12879331328
	lea rdx, [rip + aApplyEyes]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rcx], rax
	mov qword ptr [rcx + 8], rdx
	vmovdqu xmmword ptr [rcx + 16], xmm0
	and dword ptr [rcx + 32], 0
	jmp .L1b1365
.L1b2445:
	cmp r12d, 17
	setne cl
	or cl, byte ptr [rbp - 120]
	je .L1b2b60
	mov ecx, r12d
	xor ecx, 17
	or ecx, eax
	jne .L1b2e35
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 128]
	mov word ptr [rbx], 29441
	and word ptr [rax + 4], 0
	and dword ptr [rax], 0
	lea rax, [rip + aLast10Models]
	jmp .L1af22d
	cmp byte ptr [rbp - 120], 0
	je .L1b2bb0
	mov r12d, dword ptr [rip + selected_item_category]
	lea rax, [rip + category_model_counts]
	cmp dword ptr [rax + 4*r12], 0
	je .L1b2f70
	lea rcx, [rip + category_first_values]
	movsxd rax, dword ptr [rbp - 56]
	mov ecx, dword ptr [rcx + 4*r12]
	dec rax
	test ecx, ecx
	sete dl
	cmp eax, ecx
	setg sil
	or sil, dl
	cmp sil, 1
	jne .L1b2fa7
	lea rsi, [rip + category_sorted_starts]
	xor edx, edx
	test ecx, ecx
	mov rcx, qword ptr [rip + category_item_order]
	cmove edx, eax
	movsxd rsi, dword ptr [rsi + 4*r12]
	movsxd rax, edx
	mov rdx, qword ptr [rbp - 48]
	add rax, rsi
	movzx r15d, word ptr [rcx + 2*rax]
	mov byte ptr [rdx + 2], 19
	lea rax, [rip + category_model_starts]
	mov eax, dword ptr [rax + 4*r12]
	jmp .L1b29fb
	movsxd rax, dword ptr [rip + first_person_row_offset]
	movsxd rcx, dword ptr [rbp - 56]
	lea rdx, [rip + data_27df70]
	mov rbx, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	add rcx, rax
	movzx eax, word ptr [rdx + 2*rcx]
	imul rdi, rax, 20
	add rdi, qword ptr [rip + item_info_records]
	mov dword ptr [rbx], 5889
	mov dword ptr [rbx + 4], eax
	mov qword ptr [rbx + 8], r14
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	call get_item_category_name
	mov rdi, r14
	jmp .L1ad3b2
	cmp dword ptr [rip + dress_target_mode], 0
	jne .L1b2583
	cmp byte ptr [rbp - 120], 0
	je .L1b2f8a
	mov rax, qword ptr [rbp - 56]
	dec eax
	mov qword ptr [rbp - 56], rax
.L1b2583:
	cmp dword ptr [rip + wardrobe_entry_count], 0
	je .L1b2db9
	push -1
	pop rdi
	mov rsi, qword ptr [rbp - 56]
	call get_entry_by_group
	test eax, eax
	js .L1aa602
	mov eax, eax
	mov r15, qword ptr [rip + wardrobe_group_data]
	mov rbx, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	lea rcx, [rip + data_280850]
	lea rdi, [rip + aHair]
	imul r12, rax, 48
	mov eax, dword ptr [r15 + r12 + 44]
	mov dword ptr [rbx], 54785
	mov dword ptr [rbx + 4], eax
	mov qword ptr [rbx + 8], r14
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	lea rbx, [r14 + 176]
	movsxd rax, dword ptr [r15 + r12 + 44]
	mov eax, dword ptr [rcx + 4*rax]
	add rdi, rax
	call translate_text
	mov rdi, r14
	mov rsi, rbx
	mov rdx, rax
	call copy_utf8_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov edi, dword ptr [r15 + r12 + 44]
	mov rbx, rax
	push -1
	pop rsi
	call get_entry_by_group
	jmp .L1ae095
	cmp byte ptr [rbp - 120], 0
	je .L1b2bde
	cmp dword ptr [rbp - 56], 1
	jne .L1b2f1f
	mov rbx, qword ptr [rbp - 48]
	movabs rax, 64427917312
	mov qword ptr [rbx], rax
	lea rax, [rip + aResetBody]
	jmp .L1b2bc8
	movsxd rdx, dword ptr [rip + selected_brand_group]
	mov rcx, qword ptr [rip + brand_group_start_offsets]
	mov rax, qword ptr [rip + sorted_item_indices]
	mov qword ptr [rbp - 112], rdx
	movzx ecx, word ptr [rcx + 2*rdx]
	mov edx, dword ptr [rip + selected_item_category]
	mov r15, qword ptr [rbp - 56]
	add r15d, ecx
	movzx esi, word ptr [rax + 2*r15]
	mov rax, qword ptr [rip + item_group_sizes]
	movzx ecx, word ptr [rax + 2*rsi]
	mov qword ptr [rbp - 128], rax
	mov r12d, esi
	cmp cx, 1
	setne r13b
	xor eax, eax
	mov byte ptr [rbp - 96], r13b
	neg r13b
	mov qword ptr [rbp - 80], rdx
	mov qword ptr [rbp - 72], rsi
	mov word ptr [rbp - 56], cx
	cmp cx, 1
	push 19
	pop r15
	cmovne r15d, eax
	jne .L1b26f1
	mov rax, qword ptr [rip + item_group_start_offsets]
	mov rcx, qword ptr [rbp - 72]
	movzx r12d, word ptr [rax + 2*rcx]
	mov rcx, qword ptr [rbp - 80]
	lea rax, [rip + category_model_starts]
	sub r12d, dword ptr [rax + 4*rcx]
.L1b26f1:
	mov r14, qword ptr [rbp - 72]
	mov edi, r14d
	call has_available_group_item
	test eax, eax
	mov eax, 159744639
	mov ecx, 2326320663
	mov rbx, qword ptr [rbp - 48]
	vpxor xmm0, xmm0, xmm0
	cmove ecx, eax
	mov al, byte ptr [rbp - 96]
	mov byte ptr [rbx], al
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rbx + 1], r13b
	mov byte ptr [rbx + 2], r15b
	mov byte ptr [rbx + 3], 0
	mov dword ptr [rbx + 4], r12d
	mov qword ptr [rbx + 8], rax
	vmovdqu xmmword ptr [rbx + 16], xmm0
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], ecx
	and qword ptr [rbx + 40], 0
	mov rax, qword ptr [rip + item_name_offsets]
	mov rdx, qword ptr [rip + item_name_strings]
	movzx ecx, word ptr [rax + 2*r14]
	xor eax, eax
	mov qword ptr [rbp - 96], rdx
	lea rbx, [rdx + rcx]
	test cx, cx
	mov qword ptr [rbp - 120], rcx
	cmovns rax, rbx
	mov qword ptr [rbp - 48], rax
	test rax, rax
	je .L1b3ae3
	mov rax, qword ptr [rip + brand_group_name_ids]
	mov rcx, qword ptr [rbp - 112]
	movzx esi, word ptr [rax + 2*rcx]
	test si, si
	js .L1b3ae3
	cmp qword ptr [rbp - 96], 0
	je .L1b3ae3
	mov rcx, qword ptr [rbp - 80]
	lea rax, [rip + data_2e1588]
	add rsi, qword ptr [rbp - 96]
	movabs rdx, 4294967296
	xor r15d, r15d
	mov rdi, rdx
	mov eax, dword ptr [rax + 4*rcx]
.L1b27bc:
	mov rcx, r15
	mov r12, rdi
	inc r15
	add rdi, rdx
	cmp byte ptr [rbx + rcx], 0
	jne .L1b27bc
	movabs rdx, -4294967296
	xor r13d, r13d
.L1b27db:
	add r12, rdx
	cmp byte ptr [rsi + r13], 0
	lea r13, [r13 + 1]
	jne .L1b27db
	lea rdx, [r13 - 1]
	cmp rdx, rcx
	setae dil
	cmp rcx, 64
	setae cl
	or cl, dil
	jne .L1b361f
	mov ecx, dword ptr [rip + menu_pages_int_2f6e50]
	xor rcx, 1
	mov qword ptr [rbp - 80], rcx
	mov dword ptr [rip + menu_pages_int_2f6e50], ecx
	test eax, eax
	je .L1b360f
	lea rdi, [rbx + r15]
	sub rdi, r13
	call compare_text_ignoring_case
	test eax, eax
	jne .L1b361f
	sar r12, 32
	cmp byte ptr [rbx + r12 - 1], 32
	jne .L1b361f
	mov rax, qword ptr [rbp - 80]
	lea rcx, [rip + page_item_marked_bytes]
	sub r15, r13
	movsxd r13, r15d
	shl rax, 6
	mov qword ptr [rbp - 80], rax
	lea r12, [rcx + rax]
	mov eax, r15d
	mov rcx, qword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 96]
	lea rcx, [rcx + rdx - 1]
	movabs rdx, 53055731007488
.L1b287b:
	test eax, eax
	jle .L1b38f0
	movzx esi, byte ptr [rcx + rax]
	cmp rsi, 45
	ja .L1b38f9
	bt rdx, rsi
	jae .L1b38f9
	dec rax
	dec r13
	jmp .L1b287b
	mov rax, qword ptr [rbp - 128]
	lea rcx, [rip + pointer_23c930]
	mov byte ptr [rax], 23
	movsxd rax, dword ptr [rip + label_group_id]
	imul rax, rax, 24
	mov rax, qword ptr [rax + rcx]
	mov rcx, qword ptr [rbp - 80]
	mov edx, dword ptr [rax + 8*rcx]
	push 7
	pop rsi
	mov rdi, qword ptr [rbp - 64]
	call copy_catalog_label
	jmp .L1ab474
	movsxd rax, dword ptr [rip + selected_vehicle_category]
	imul rcx, rax, 12
	lea rax, [rip + data_267d60]
	movzx ecx, word ptr [rcx + rax + 2]
	movsxd rdi, dword ptr [rip + selected_vehicle_category]
	cmp dword ptr [rbp - 56], ecx
	jge .L1b2c13
	imul rcx, rdi, 12
	movzx eax, word ptr [rcx + rax]
	mov rcx, qword ptr [rbp - 56]
	add ecx, eax
	mov qword ptr [rbp - 56], rcx
	jmp .L1b2a43
.L1b2916:
	mov rbx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rbx], 12289
	mov dword ptr [rbx + 4], ecx
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	lea rbx, [rax + 184]
	cmp ecx, 13
	jg .L1b2c56
	imul rax, qword ptr [rbp - 80], 12
	lea rcx, [rip + data_2729b0]
	lea rdi, [rip + data_27c1a0]
	mov eax, dword ptr [rax + rcx + 4]
	add rdi, rax
	call translate_text
	jmp .L1b2c62
.L1b2976:
	mov edi, dword ptr [rip + open_item_category]
	mov rsi, qword ptr [rbp - 56]
	call get_category_item_1b5141
	mov rbx, qword ptr [rbp - 48]
	movsxd rsi, eax
	mov byte ptr [rbx + 2], 40
	mov dword ptr [rbx + 4], eax
	lea rax, [rip + page_row_marks]
	cmp byte ptr [rsi + rax], 0
	je .L1b2d8a
	shl rsi, 5
	add rsi, qword ptr [rip + page_entry_list]
	jmp .L1ac740
.L1b29b4:
	mov eax, dword ptr [rip + selected_item_category]
	lea rcx, [rip + category_sorted_counts]
	cmp dword ptr [rcx + 4*rax], 0
	je .L1b2b50
	lea rdx, [rip + category_sorted_starts]
	movsxd rsi, dword ptr [rbp - 56]
	mov rcx, qword ptr [rip + category_item_order]
	movsxd rdx, dword ptr [rdx + 4*rax]
	add rsi, rdx
	mov rdx, qword ptr [rbp - 48]
	movzx r15d, word ptr [rcx + 2*rsi]
	lea rcx, [rip + category_model_starts]
	mov byte ptr [rdx + 2], 19
	mov eax, dword ptr [rcx + 4*rax]
.L1b29fb:
	mov ecx, r15d
	sub ecx, eax
	mov dword ptr [rdx + 4], ecx
	mov r12, qword ptr [rip + model_entry_table]
	mov edi, dword ptr [r12 + 8*r15]
	call is_model_available
	test eax, eax
	je .L1b2a22
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 36], 2326320663
.L1b2a22:
	mov esi, dword ptr [r12 + 8*r15]
	mov rdi, qword ptr [rbp - 64]
	call request_item_display_name
	jmp .L1ab474
.L1b2a34:
	mov rdi, qword ptr [rbp - 56]
	dec edi
	call get_favourite_vehicle_index
	mov qword ptr [rbp - 56], rax
.L1b2a43:
	cmp dword ptr [rbp - 56], 326
	ja .L1aa602
	mov r15, qword ptr [rbp - 56]
	lea rcx, [rip + data_2668f0]
	lea r12, [rip + data_26eb50]
	mov eax, r15d
	shl rax, 4
	movzx edx, word ptr [rax + rcx + 14]
	add r12, rdx
	mov rdx, qword ptr [rbp - 48]
	mov byte ptr [rdx + 2], 25
	mov dword ptr [rdx + 4], r15d
	mov rsi, qword ptr [rax + rcx]
	mov rdx, rsi
	shr rdx, 32
	push 1
	pop r13
	mov edi, r13d
	call find_favorite_index
	test eax, eax
	js .L1b2aa3
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 36], 14630035
.L1b2aa3:
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r12
	jmp .L1b0f80
.L1b2aaf:
	mov rdi, qword ptr [rbp - 56]
	call get_unique_group_entry
	cmp eax, -1
	je .L1b2da9
	mov r15d, eax
	jge .L1b2eb6
	push -2
	pop r12
	sub r12d, r15d
	mov edi, r12d
	call get_group_name_length
	imul rsi, r12, 96
	mov r14, qword ptr [rbp - 64]
	add rsi, qword ptr [rip + wardrobe_name_table]
	movsxd r15, eax
	mov rdx, r15
	mov rdi, r14
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x40,0xd5,0xe4,0xff
.else
	.byte 0x67,0xe8,0xf3,0xd0,0xe4,0xff
.endif
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 112]
	mov byte ptr [r14 + r15], 0
	mov byte ptr [rbx], 6
	and dword ptr [rax + 3], 0
	and dword ptr [rax], 0
	mov qword ptr [rbx + 8], r14
	jmp .L1abc16
.L1b2b17:
	mov edi, dword ptr [rip + selected_livery_slot]
	call get_table_label
.L1b2b22:
	mov rdi, qword ptr [rbp - 72]
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_265711]
	mov rdi, rax
	call append_string
	mov rsi, qword ptr [rbp - 56]
	mov rdi, rax
	inc esi
	call append_number
	jmp .L1b2cd6
.L1b2b50:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNoItems]
	jmp .L1ae1e3
.L1b2b60:
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 128]
	mov r14, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rip + aFavorites]
	mov word ptr [rbx], 20225
	and word ptr [rax + 4], 0
	and dword ptr [rax], 0
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rbx + 8], r14
	vmovdqu ymmword ptr [rax], ymm0
	vzeroupper
	call translate_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	mov rbx, rax
	call count_two_list_entries
	jmp .L1ae095
.L1b2bb0:
	mov rbx, qword ptr [rbp - 48]
	movabs rax, -4293722112
	mov qword ptr [rbx], rax
	lea rax, [rip + aUndoLastChange]
.L1b2bc8:
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
.L1b2bd1:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241e40]
	jmp .L1ac9e5
.L1b2bde:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_2411e0]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + menu_pages_data_24d8c6]
	mov qword ptr [rbx], 4
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + first_person_option_choice]
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + menu_pages_pointer_23cc60]
	jmp .L1ac880
.L1b2c13:
	movsxd rcx, dword ptr [rip + selected_vehicle_category]
	mov rsi, qword ptr [rbp - 56]
	imul rcx, rcx, 12
	movzx eax, word ptr [rcx + rax + 2]
	sub esi, eax
	call find_nth_vehicle_in_category
	mov rbx, qword ptr [rbp - 48]
	mov byte ptr [rbx + 2], 77
	mov dword ptr [rbx + 4], eax
	test eax, eax
	js .L1ab474
	mov eax, eax
	lea rcx, [rip + menu_pages_data_28080c]
	movsxd rdi, dword ptr [rcx + 4*rax]
	add rdi, rcx
	jmp .L1b0777
.L1b2c56:
	lea rdi, [rip + aHiddenWeapons]
	call translate_text
.L1b2c62:
	mov rdi, qword ptr [rbp - 64]
	mov rdx, rax
	mov rsi, rbx
	call copy_utf8_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov rbx, rax
	push -1
	pop rsi
	mov rdi, qword ptr [rbp - 56]
	call get_category_item_1b5141
	jmp .L1ae095
.L1b2c94:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_242110]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aWardrobeCamRig]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + camera_second_view_state]
	jmp .L1abb90
.L1b2cbe:
	lea rdi, [rip + aSupercharger]
.L1b2cc5:
	call translate_text
.L1b2cca:
	mov rdi, qword ptr [rbp - 72]
	mov rsi, rax
	call append_string
.L1b2cd6:
	call get_thread_text_buffer
	cmp dword ptr [rax], 0
	jne .L1ab474
	mov eax, dword ptr [rip + menu_pages_int_2f6dc0]
	cmp eax, dword ptr [rip + menu_frame_counter]
	je .L1ab474
	cmp qword ptr [rip + long_2f6db8], 0
	je .L1ab474
	cmp dword ptr [rip + livery_sticker_split_count], 0
	jle .L1ab474
	mov eax, dword ptr [rip + menu_frame_counter]
	xor r15d, r15d
	lea rbx, [rbp - 448]
	mov dword ptr [rip + menu_pages_int_2f6dc0], eax
.L1b2d27:
	cmp r15d, dword ptr [rip + livery_sticker_split_count]
	jge .L1ab474
	cmp r15d, 63
	ja .L1ab474
	mov eax, dword ptr [rip + menu_pages_int_2f6dc4]
	mov rcx, qword ptr [rip + model_entry_table]
	lea edx, [rax + 1]
	mov dword ptr [rip + menu_pages_int_2f6dc4], edx
	xor edx, edx
	div dword ptr [rip + livery_sticker_split_count]
	mov r14d, dword ptr [rcx + 8*rdx]
	test r14d, r14d
	je .L1b2d85
	mov edi, r14d
	call get_name_cache_slot
	cmp dword ptr [rax], r14d
	je .L1b2d85
	mov rdi, rbx
	mov esi, r14d
	call get_cached_item_name
	test eax, eax
	js .L1ab474
.L1b2d85:
	inc r15d
	jmp .L1b2d27
.L1b2d8a:
	imul rax, rsi, 28
	lea rcx, [rip + data_26f930]
	lea rsi, [rip + data_27c1a0]
	movzx eax, word ptr [rax + rcx + 22]
	add rsi, rax
	jmp .L1ac740
.L1b2da9:
	push -1
	pop rdi
	call get_unique_group_entry
	test eax, eax
	jne .L1aa602
.L1b2db9:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNothingWorn]
	jmp .L1ae1e3
.L1b2dc9:
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + aApplyEyes]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rcx], 5
	mov qword ptr [rcx + 8], rax
	vmovdqu xmmword ptr [rcx + 16], xmm0
	and dword ptr [rcx + 32], 0
	lea rax, [rip + aResetFaceFirst]
	jmp .L1b2193
.L1b2df8:
	mov r15, qword ptr [rbp - 56]
	add r15d, ecx
	mov rcx, r15
	cmp r15d, 4
	jl .L1b300f
	mov rdx, rcx
	lea rax, [rip + data_280850]
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rip + aHair]
	add edx, -4
	mov eax, dword ptr [rax + 4*rdx]
	mov dword ptr [rbx], 6401
	mov dword ptr [rbx + 4], edx
	jmp .L1b1b6c
.L1b2e35:
	cmp r12d, 17
	jne .L1b303e
	mov r15, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	lea rcx, [rip + data_280940]
	lea rdi, [rip + data_27f670]
	lea r12d, [r15 - 2]
	mov dword ptr [rbx], 4609
	movsxd rax, r15d
	mov dword ptr [rbx + 4], r12d
	mov qword ptr [rbx + 8], r14
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	movzx eax, word ptr [rcx + 2*rax - 4]
	add rdi, rax
	call translate_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov rbx, rax
	push -1
	pop rsi
	mov edi, r12d
	jmp .L1ace91
.L1b2eb6:
	mov r13d, r15d
	mov rcx, qword ptr [rip + wardrobe_name_table]
	imul rdx, r13, 96
	lea rax, [rcx + rdx]
	lea rsi, [rcx + rdx + 2]
.L1b2ecd:
	movzx ecx, byte ptr [rsi - 2]
	test ecx, ecx
	je .L1b2edf
	cmp ecx, 58
	je .L1b2edf
	inc rsi
	jmp .L1b2ecd
.L1b2edf:
	mov rdi, qword ptr [rbp - 64]
	test cl, cl
	cmove rsi, rax
	call append_string
	mov rbx, rax
	imul rax, r13, 48
	mov rcx, qword ptr [rip + wardrobe_group_data]
	cmp dword ptr [rcx + rax + 40], 0
	lea r12, [rcx + rax]
	je .L1b359b
	lea rdi, [rip + aOff_1]
	call translate_text
	mov rsi, rax
	jmp .L1b35a2
.L1b2f1f:
	cmp dword ptr [rbp - 56], 3
	jg .L1b3576
	cmp dword ptr [rbp - 56], 2
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aKeptInYourSave]
	lea rcx, [rip + aUntilGameResta]
	mov esi, 2326320663
	mov edx, 3961557169
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbx], 5
	cmove rcx, rax
	cmove edx, esi
	mov qword ptr [rbx + 8], rcx
	vmovdqu xmmword ptr [rbx + 16], xmm0
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], edx
	jmp .L1abc59
.L1b2f70:
	cmp dword ptr [rip + item_index_build_state], 0
	lea rax, [rip + aNoItems]
	lea rcx, [rip + aLoading]
	jmp .L1adc45
.L1b2f8a:
	mov rbx, qword ptr [rbp - 48]
	movabs rax, -4294966050816
	mov qword ptr [rbx], rax
	lea rax, [rip + aRemoveAllTatto]
	jmp .L1ac571
.L1b2fa7:
	cmp eax, ecx
	jne .L1b3627
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241e40]
	mov rbx, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 64]
	lea rdi, [rip + aOther]
	mov qword ptr [rbx], 17409
	mov qword ptr [rbx + 8], r14
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	call translate_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	lea rcx, [rip + category_sorted_counts]
	mov esi, dword ptr [rcx + 4*r12]
	jmp .L1afdd4
.L1b300f:
	cmp ecx, 3
	jne .L1b36e6
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aPreviewOnMeBef]
	lea rcx, [rip + is_model_changer_camera_on]
	mov qword ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 16], rcx
	jmp .L1b2bd1
.L1b303e:
	cmp r12d, 7
	je .L1b391f
	cmp r12d, 15
	je .L1b3977
	cmp r12d, 18
	je .L1b39a6
	cmp r12d, 79
	je .L1b3075
	cmp r12d, 248
	je .L1b39cc
	cmp r12d, 115
	jne .L1b3086
.L1b3075:
	mov edi, r12d
	mov rsi, qword ptr [rbp - 56]
	call get_list_row_target
	jmp .L1b39b5
.L1b3086:
	mov rsi, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 64]
	inc esi
	mov byte ptr [rax], 2
	call append_number
	lea rsi, [rip + data_2656a8]
	mov rdi, rax
	call append_string
	mov rdx, qword ptr [rbp - 80]
	lea rcx, [rip + data_281620]
	mov esi, dword ptr [rcx + 4*rdx]
	cmp esi, 2178008224
	je .L1b331d
	cmp esi, 2371107135
	je .L1b3329
	cmp esi, 2465025801
	je .L1b3335
	cmp esi, 2558174472
	je .L1b3341
	cmp esi, 2643254728
	je .L1b334d
	cmp esi, 2740996276
	je .L1b3359
	cmp esi, 2761995475
	je .L1b3365
	cmp esi, 2959027176
	je .L1b3371
	cmp esi, 2977989335
	je .L1b337d
	cmp esi, 3098325063
	je .L1b3389
	cmp esi, 3280915412
	je .L1b3395
	cmp esi, 3374345388
	je .L1b33a1
	cmp esi, 3375416804
	je .L1b33ad
	cmp esi, 3385604183
	je .L1b33b9
	cmp esi, 3400609559
	je .L1b33c5
	cmp esi, 3629751265
	je .L1b33d1
	cmp esi, 4010876627
	je .L1b33dd
	cmp esi, 4025275531
	je .L1b33e9
	cmp esi, 4104558778
	je .L1b33f5
	cmp esi, 4155357698
	je .L1b3401
	cmp esi, 4197567397
	je .L1b340d
	cmp esi, 4224718636
	je .L1b3419
	cmp esi, 113293935
	je .L1b3425
	cmp esi, 2108608631
	je .L1b3431
	cmp esi, 219192465
	je .L1b343d
	cmp esi, 292844285
	je .L1b3449
	cmp esi, 562701252
	je .L1b3455
	cmp esi, 579900392
	je .L1b3461
	cmp esi, 621126512
	je .L1b346d
	cmp esi, 656157647
	je .L1b3479
	cmp esi, 746856861
	je .L1b3485
	cmp esi, 876650087
	je .L1b3491
	cmp esi, 927041140
	je .L1b349d
	cmp esi, 1135948583
	je .L1b34a9
	cmp esi, 1140653803
	je .L1b34b5
	cmp esi, 1157765999
	je .L1b34c1
	cmp esi, 1198351664
	je .L1b34cd
	cmp esi, 1214188175
	je .L1b34d9
	cmp esi, 1504888576
	je .L1b34e5
	cmp esi, 1578977188
	je .L1b34f1
	cmp esi, 1593096358
	je .L1b34fd
	cmp esi, 1681887630
	je .L1b3509
	cmp esi, 1693411401
	je .L1b3515
	cmp esi, 1753164621
	je .L1b3521
	cmp esi, 1757466542
	je .L1b352d
	cmp esi, 1891691317
	je .L1b3539
	cmp esi, 1954382231
	je .L1b3545
	cmp esi, 1959650502
	je .L1b3551
	cmp esi, 2067894043
	je .L1b355d
	cmp esi, 210601812
	jne .L1b3569
	lea rsi, [rip + aActivityComple]
	jmp .L1aba88
.L1b331d:
	lea rsi, [rip + aCheatHeal]
	jmp .L1aba88
.L1b3329:
	lea rsi, [rip + aArmorRemove]
	jmp .L1aba88
.L1b3335:
	lea rsi, [rip + aAchievement]
	jmp .L1aba88
.L1b3341:
	lea rsi, [rip + aActivityLose]
	jmp .L1aba88
.L1b334d:
	lea rsi, [rip + menu_pages_data_25644c]
	jmp .L1aba88
.L1b3359:
	lea rsi, [rip + aUpDown]
	jmp .L1aba88
.L1b3365:
	lea rsi, [rip + aNotificationNe]
	jmp .L1aba88
.L1b3371:
	lea rsi, [rip + aAreaStinger]
	jmp .L1aba88
.L1b337d:
	lea rsi, [rip + menu_pages_data_250060]
	jmp .L1aba88
.L1b3389:
	lea rsi, [rip + aHealthFullNoti]
	jmp .L1aba88
.L1b3395:
	lea rsi, [rip + aCheatCash]
	jmp .L1aba88
.L1b33a1:
	lea rsi, [rip + menu_pages_data_24fc49]
	jmp .L1aba88
.L1b33ad:
	lea rsi, [rip + aRestockNotific]
	jmp .L1aba88
.L1b33b9:
	lea rsi, [rip + aBagRemove]
	jmp .L1aba88
.L1b33c5:
	lea rsi, [rip + aNotificationBo]
	jmp .L1aba88
.L1b33d1:
	lea rsi, [rip + aCheatLaw]
	jmp .L1aba88
.L1b33dd:
	lea rsi, [rip + aScrollZoom]
	jmp .L1aba88
.L1b33e9:
	lea rsi, [rip + aCheatInventory]
	jmp .L1aba88
.L1b33f5:
	lea rsi, [rip + aCheatWorld]
	jmp .L1aba88
.L1b3401:
	lea rsi, [rip + aThreatIndicato]
	jmp .L1aba88
.L1b340d:
	lea rsi, [rip + aCheatGeneric]
	jmp .L1aba88
.L1b3419:
	lea rsi, [rip + aTrickShot]
	jmp .L1aba88
.L1b3425:
	lea rsi, [rip + aObjectiveCompl]
	jmp .L1aba88
.L1b3431:
	lea rsi, [rip + aAchievementSpe]
	jmp .L1aba88
.L1b343d:
	lea rsi, [rip + aToggleCharacte]
	jmp .L1aba88
.L1b3449:
	lea rsi, [rip + aActivityWin]
	jmp .L1aba88
.L1b3455:
	lea rsi, [rip + aCheatDeactivat]
	jmp .L1aba88
.L1b3461:
	lea rsi, [rip + aTollBoothPass]
	jmp .L1aba88
.L1b346d:
	lea rsi, [rip + aResume_0]
	jmp .L1aba88
.L1b3479:
	lea rsi, [rip + aCheatVehicle]
	jmp .L1aba88
.L1b3485:
	lea rsi, [rip + aNotificationPo]
	jmp .L1aba88
.L1b3491:
	lea rsi, [rip + aSellVehicle]
	jmp .L1aba88
.L1b349d:
	lea rsi, [rip + data_2547e2]
	jmp .L1aba88
.L1b34a9:
	lea rsi, [rip + aCheatPowerup]
	jmp .L1aba88
.L1b34b5:
	lea rsi, [rip + aCheatClock]
	jmp .L1aba88
.L1b34c1:
	lea rsi, [rip + menu_pages_data_24bc33]
	jmp .L1aba88
.L1b34cd:
	lea rsi, [rip + aHelpText]
	jmp .L1aba88
.L1b34d9:
	lea rsi, [rip + aCashCounter]
	jmp .L1aba88
.L1b34e5:
	lea rsi, [rip + aWeaponDiscover]
	jmp .L1aba88
.L1b34f1:
	lea rsi, [rip + aLeftRight]
	jmp .L1aba88
.L1b34fd:
	lea rsi, [rip + aBagStow]
	jmp .L1aba88
.L1b3509:
	lea rsi, [rip + aHealthIncremen]
	jmp .L1aba88
.L1b3515:
	lea rsi, [rip + aAnimalDiscover]
	jmp .L1aba88
.L1b3521:
	lea rsi, [rip + aVehicleDiscove]
	jmp .L1aba88
.L1b352d:
	lea rsi, [rip + aMissionChoice]
	jmp .L1aba88
.L1b3539:
	lea rsi, [rip + aCashTillOpen]
	jmp .L1aba88
.L1b3545:
	lea rsi, [rip + aChangeValue]
	jmp .L1aba88
.L1b3551:
	lea rsi, [rip + aNotificationBo_0]
	jmp .L1aba88
.L1b355d:
	lea rsi, [rip + aNotificationNe_0]
	jmp .L1aba88
.L1b3569:
	mov rdi, rax
	call append_hex_number
	jmp .L1ab474
.L1b3576:
	mov rdi, qword ptr [rbp - 56]
	add edi, -4
	call find_active_toggle_entry
	cmp eax, -99
	jne .L1b375d
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNothingForThis]
	jmp .L1ae1e3
.L1b359b:
	lea rsi, [rip + data_265828]
.L1b35a2:
	mov rdi, rbx
	call append_string
	mov eax, dword ptr [r12 + 36]
	cmp eax, 2
	jl .L1b35d0
	lea rcx, [rip + wardrobe_entry_offsets]
	dec eax
	mov dl, 4
	lea rcx, [rcx + 4*r13]
	shl r13, 6
	add r13, qword ptr [rip + long_2e1868]
	jmp .L1b35d9
.L1b35d0:
	xor edx, edx
	xor ecx, ecx
	xor eax, eax
	xor r13d, r13d
.L1b35d9:
	mov rbx, qword ptr [rbp - 48]
	mov byte ptr [rbx], dl
	mov word ptr [rbx + 1], 4864
	mov byte ptr [rbx + 3], 0
	push -2
	pop rdx
	mov rsi, qword ptr [rbp - 64]
	sub edx, r15d
	mov dword ptr [rbx + 4], edx
	mov qword ptr [rbx + 8], rsi
	mov qword ptr [rbx + 16], rcx
	and dword ptr [rbx + 24], 0
	mov dword ptr [rbx + 28], eax
	and qword ptr [rbx + 32], 0
	jmp .L1b0a38
.L1b360f:
	mov rdi, rbx
	call compare_text_ignoring_case
	test eax, eax
	je .L1b3835
.L1b361f:
	mov r12, rbx
	jmp .L1b3ae7
.L1b3627:
	lea rcx, [rip + category_name_offsets]
	mov r15, qword ptr [rip + brand_group_sizes]
	movsxd r12, dword ptr [rcx + 4*r12]
	add r12, rax
	cmp word ptr [r15 + 2*r12], 1
	jne .L1b37cb
	mov rcx, qword ptr [rip + brand_group_start_offsets]
	mov rax, qword ptr [rip + sorted_item_indices]
	movzx ecx, word ptr [rcx + 2*r12]
	movzx r15d, word ptr [rax + 2*rcx]
	mov edi, r15d
	call has_available_group_item
	mov rbx, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 64]
	test eax, eax
	mov eax, 159744639
	mov ecx, 2326320663
	vpxor xmm0, xmm0, xmm0
	cmove ecx, eax
	xor esi, esi
	mov dword ptr [rbx], 65281
	mov dword ptr [rbx + 4], r15d
	mov qword ptr [rbx + 8], rdi
	vmovdqu xmmword ptr [rbx + 16], xmm0
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], ecx
	and qword ptr [rbx + 40], 0
	mov rax, qword ptr [rip + brand_group_name_ids]
	mov rcx, qword ptr [rip + item_name_strings]
	movsx rax, word ptr [rax + 2*r12]
	add rcx, rax
	test rax, rax
	cmovns rsi, rcx
	call append_category_name
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov rcx, qword ptr [rip + item_group_sizes]
	movzx esi, word ptr [rcx + 2*r15]
	jmp .L1afdd4
.L1b36e6:
	test eax, eax
	je .L1b38c6
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 128]
	mov word ptr [rbx], 6657
	and word ptr [rax + 4], 0
	and dword ptr [rax], 0
	lea rax, [rip + aWornItemsCross]
	jmp .L1af22d
.L1b370f:
	movzx ecx, dl
	cmp ecx, 44
	je .L1b372c
	cmp ecx, 32
	je .L1b372c
	jmp .L1ab474
.L1b3721:
	mov rcx, qword ptr [rbp - 64]
	mov dl, byte ptr [rcx + rax + 1]
	inc rax
.L1b372c:
	movzx ecx, dl
	lea edx, [rcx - 44]
	cmp edx, 2
	jb .L1b3721
	cmp ecx, 32
	je .L1b3721
	test ecx, ecx
	je .L1ab474
.L1b3744:
	mov rdx, qword ptr [rbp - 64]
	mov cl, byte ptr [rdx + rax]
	mov byte ptr [rdx], cl
	inc rdx
	mov qword ptr [rbp - 64], rdx
	test cl, cl
	jne .L1b3744
	jmp .L1ab474
.L1b375d:
	mov ecx, dword ptr [rip + first_person_option_choice]
	cmp eax, 46
	ja .L1b387d
	test ecx, ecx
	je .L1b387d
	mov eax, eax
	lea rcx, [rip + menu_pages_data_225420]
	imul rax, rax, 48
	vmovdqu ymm0, ymmword ptr [rax + rcx]
	vmovups ymm1, ymmword ptr [rax + rcx + 16]
	mov rax, qword ptr [rbp - 48]
	vmovdqu ymmword ptr [rax], ymm0
	vmovups ymmword ptr [rax + 16], ymm1
	movzx eax, byte ptr [rax]
	test eax, eax
	je .L1b3b52
	cmp eax, 3
	jne .L1ab474
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax + 36], 0
	jne .L1ab474
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 36], 3961557169
	jmp .L1ab474
.L1b37cb:
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241e40]
	mov rbx, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 64]
	xor esi, esi
	mov dword ptr [rbx], 7937
	mov dword ptr [rbx + 4], r12d
	mov qword ptr [rbx + 8], rdi
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 40], 0
	mov rax, qword ptr [rip + brand_group_name_ids]
	mov rcx, qword ptr [rip + item_name_strings]
	movsx rax, word ptr [rax + 2*r12]
	add rcx, rax
	test rax, rax
	cmovns rsi, rcx
	call append_category_name
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	movzx esi, word ptr [r15 + 2*r12]
	jmp .L1afdd4
.L1b3835:
	mov rax, qword ptr [rbp - 48]
	mov r12, rbx
	cmp byte ptr [rax + r13 - 1], 32
	jne .L1b3ae7
	mov rax, qword ptr [rbp - 48]
	mov cl, 32
	lea r12, [rax + r13 - 1]
	movabs rax, 53055731007488
.L1b385d:
	cmp cl, 45
	ja .L1b3ae7
	movzx ecx, cl
	bt rax, rcx
	jae .L1b3ade
	mov cl, byte ptr [r12 + 1]
	inc r12
	jmp .L1b385d
.L1b387d:
	test eax, eax
	js .L1b3b1e
	cmp eax, 63
	jne .L1b3b62
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241830]
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aPlayerSize]
	mov qword ptr [rbx], 3
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + player_size_percent]
	mov qword ptr [rbx + 16], rax
	movabs rax, 107374182600
	jmp .L1ac880
.L1b38c6:
	cmp dword ptr [rip + dress_target_mode], 0
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [rax], 1
	je .L1b3b2c
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aOutfitPresets]
	mov word ptr [rbx + 1], 252
	jmp .L1b3b3d
.L1b38f0:
	test rax, rax
	je .L1b361f
.L1b38f9:
	mov rdi, r12
	mov rsi, rbx
	mov rdx, r13
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x2f,0xc7,0xe4,0xff
.else
	.byte 0x67,0xe8,0xe2,0xc2,0xe4,0xff
.endif
	mov rax, qword ptr [rbp - 80]
	lea rcx, [rip + page_item_marked_bytes]
	add rax, r13
	mov byte ptr [rcx + rax], 0
	jmp .L1b3ae7
.L1b391f:
	mov rdi, qword ptr [rbp - 56]
	call get_animation_entry
	mov rcx, qword ptr [rbp - 80]
	mov rbx, rax
	lea rax, [rip + data_280980]
	lea rsi, [rbp - 448]
	movzx edi, word ptr [rax + 2*rcx]
	call lookup_animation_name
	mov rcx, qword ptr [rbp - 128]
	mov byte ptr [rcx], 5
	test rax, rax
	je .L1b3b92
	cmp byte ptr [rax], 0
	jne .L1b22db
	mov edi, dword ptr [rbx + 4]
	test edi, edi
	je .L1b3c29
	call get_current_animation_name
	mov r15, rax
	jmp .L1b3c2c
.L1b3977:
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rip + data_270fc0]
	mov byte ptr [rbx + 2], 14
	movsxd rax, dword ptr [rip + selected_second_table_list]
	mov rdx, qword ptr [rbp - 56]
	imul rax, rax, 12
	movzx eax, word ptr [rax + rcx + 4]
	add edx, eax
	mov dword ptr [rbx + 4], edx
	push 3
	jmp .L1afd50
.L1b39a6:
	mov edi, dword ptr [rip + option_list_page_id]
	mov rsi, qword ptr [rbp - 56]
	call map_row_to_option_index
.L1b39b5:
	mov r15d, eax
	test eax, eax
	jns .L1b39e4
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aNoFavouritesYe_1]
	jmp .L1ae1e3
.L1b39cc:
	mov r15, qword ptr [rbp - 56]
	mov rax, qword ptr [rip + saved_list_header]
	and r15d, 4095
	movzx r15d, word ptr [rax + 2*r15 + 8]
.L1b39e4:
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [rax + 2], 16
	mov dword ptr [rax + 4], r15d
	cmp r15d, 2492
	jb .L1b3a91
	mov edi, r15d
	call get_list_item_hash
	mov rdx, rax
	xor edi, edi
	mov esi, eax
	shr rdx, 32
	call find_favorite_index
	test eax, eax
	js .L1b3a24
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 36], 14630035
.L1b3a24:
	mov edi, r15d
	call get_list_item_hash
	mov rdi, rax
	mov rbx, rax
	call get_favorite_custom_name
	test rax, rax
	jne .L1b3a6a
	cmp r15d, 3003
	ja .L1b3ba2
	cmp dword ptr [rip + spawn_file_entry_state], 1
	jne .L1b3ba2
	cmp byte ptr [rip + spawn_file_name], 0
	je .L1b3ba2
	lea rax, [rip + spawn_file_name]
.L1b3a6a:
	push 96
	pop rsi
	mov rdi, qword ptr [rbp - 64]
	mov rdx, rax
	call copy_text_escaping_markup
.L1b3a79:
	mov rdi, rbx
	call get_target_ped_gender
	mov rdi, qword ptr [rbp - 64]
	mov esi, eax
	call append_gender_tag
	jmp .L1ab474
.L1b3a91:
	mov ecx, r15d
	mov rax, qword ptr [rip + local_player_slot_table]
	imul rcx, rcx, 12
	mov r12, qword ptr [rax + rcx]
	mov rdi, r12
	call find_favorite_slot
	test eax, eax
	js .L1b3aba
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 36], 14630035
.L1b3aba:
	mov rax, qword ptr [rip + listed_ped_model_hash]
	cmp rax, r12
	jne .L1b3ad1
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 36], 2326320663
.L1b3ad1:
	mov edi, r15d
	call get_catalog_entry_name
	jmp .L1b22db
.L1b3ade:
	test rcx, rcx
	jne .L1b3ae7
.L1b3ae3:
	mov r12, qword ptr [rbp - 48]
.L1b3ae7:
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r12
	call append_category_name
	cmp word ptr [rbp - 56], 1
	je .L1ab474
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov rcx, qword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 72]
	movzx esi, word ptr [rcx + 2*rdx]
	jmp .L1afdd4
.L1b3b1e:
	not eax
	lea rcx, [rip + menu_pages_data_28087c]
	jmp .L1ad8fb
.L1b3b2c:
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rip + aGameReadyOutfi]
	mov word ptr [rbx + 1], 24
.L1b3b3d:
	mov byte ptr [rbx + 3], 0
	and dword ptr [rbx + 4], 0
	vmovdqa xmm0, xmmword ptr [rip + menu_pages_block_241900]
	jmp .L1b0fb9
.L1b3b52:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 36], 1701079207
	jmp .L1ab474
.L1b3b62:
	jbe .L1b3bf6
	lea ecx, [rax - 64]
	cmp eax, 70
	je .L1b3c9b
	cmp eax, 79
	je .L1b3ca4
	cmp eax, 92
	jne .L1b3cad
	lea rax, [rip + aBiceps]
	jmp .L1b3cb4
.L1b3b92:
	mov edi, dword ptr [rbp - 448]
	call get_data_status_text
	jmp .L1ad3ae
.L1b3ba2:
	lea rdi, [rip + aModel]
	call translate_text
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_24780c]
	mov rdi, rax
	call append_string
	push 60
	pop rcx
	lea rdx, [rip + a0123456789abcd_1]
.L1b3bd3:
	test ecx, ecx
	js .L1b3bee
	shrx rsi, rbx, rcx
	add ecx, -4
	and esi, 15
	mov sil, byte ptr [rsi + rdx]
	mov byte ptr [rax], sil
	inc rax
	jmp .L1b3bd3
.L1b3bee:
	mov byte ptr [rax], 0
	jmp .L1b3a79
.L1b3bf6:
	mov edi, eax
	lea rdx, [rip + menu_pages_data_280898]
	lea r8, [rip + wardrobe_slot_values]
	xor esi, esi
	movsxd rcx, dword ptr [rdx + 4*rdi]
	add rcx, rdx
	lea rdx, [r8 + 4*rdi]
	test eax, eax
	sete sil
	je .L1b3c6d
	lea rax, [rip + wardrobe_slot_counts]
	mov eax, dword ptr [rax + 4*rdi]
	dec eax
	jmp .L1b3c73
.L1b3c29:
	xor r15d, r15d
.L1b3c2c:
	mov esi, dword ptr [rbx]
	mov rdi, qword ptr [rbp - 64]
	call append_hex_number
	test r15, r15
	je .L1ab474
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov rsi, r15
	call append_string
	mov r14, qword ptr [rbp - 64]
	lea rdi, [rip + aVariant_0]
	mov rbx, rax
	jmp .L1b04af
.L1b3c6d:
	mov eax, dword ptr [rip + wardrobe_slot_counts]
.L1b3c73:
	mov rbx, qword ptr [rbp - 48]
	mov qword ptr [rbx], 3
	mov qword ptr [rbx + 8], rcx
	movabs rcx, -8455272906115514367
	mov qword ptr [rbx + 16], rdx
	mov dword ptr [rbx + 24], esi
	mov dword ptr [rbx + 28], eax
	jmp .L1b05e5
.L1b3c9b:
	lea rax, [rip + aCleavage]
	jmp .L1b3cb4
.L1b3ca4:
	lea rax, [rip + aHipWidth]
	jmp .L1b3cb4
.L1b3cad:
	lea rax, [rip + aTriceps]
.L1b3cb4:
	mov ecx, ecx
	lea rdx, [rip + data_2ede50]
	lea rsi, [rip + data_272ba0]
	mov rbx, qword ptr [rbp - 48]
	lea rdx, [rdx + 4*rcx]
	imul rcx, rcx, 12
	movsx ecx, byte ptr [rcx + rsi + 9]
	mov qword ptr [rbx], 3
	mov qword ptr [rbx + 8], rax
	movabs rax, 21474836630
	mov qword ptr [rbx + 16], rdx
	mov dword ptr [rbx + 24], ecx
	mov qword ptr [rbx + 28], rax
	mov dword ptr [rbx + 36], 3961557169
	jmp .L1ac9ea
	.size get_page_row, . - get_page_row
.endif

// Returns how many options a page has.
.ifndef FROM_C_count_page_options
	.section .text.count_page_options,"ax",@progbits
	.globl count_page_options
	.type count_page_options,@function
count_page_options:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	cmp edi, 131
	jne .L1b3d27
	call get_emote_count
.L1b3d1f:
	cmp eax, 1
	adc eax, 0
	jmp .L1b3d38
.L1b3d27:
	mov ebx, edi
	call count_plugin_page_rows
	test eax, eax
	je .L1b3d47
.L1b3d32:
	mov r14d, eax
.L1b3d35:
	mov eax, r14d
.L1b3d38:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1b3d47:
	cmp ebx, 120
	je .L1b3d72
	push 9
	pop r13
	cmp ebx, 183
	je .L1b3d6d
	cmp ebx, 210
	jne .L1b3d86
	call get_active_text_view
	mov eax, dword ptr [rax + 9856]
	jmp .L1b3d1f
.L1b3d6d:
	mov r14d, r13d
	jmp .L1b3d35
.L1b3d72:
	call is_player_model_human
	test eax, eax
	push 1
	pop rax
	push 11
	pop r14
.L1b3d80:
	cmove r14d, eax
	jmp .L1b3d35
.L1b3d86:
	push 1
	pop r15
	mov edi, ebx
	call get_helper_setting_index
	mov rdi, qword ptr [rip + shared_helper_state]
	mov esi, eax
	mov r14d, eax
	call get_weather_table_byte
	cmp r14d, 13
	ja .L1b3dd9
	cmp eax, 56
	push 56
	pop rcx
	cmovb ecx, eax
	test eax, eax
	cmove ecx, r15d
	xor eax, eax
	cmp ebx, 153
	sete al
	cmp ebx, 147
	lea r14d, [rax + 2*rax]
	cmove r14d, r15d
	add r14d, ecx
	jne .L1b3d35
.L1b3dd9:
	mov edi, ebx
	call count_media_list_rows
	test eax, eax
	jne .L1b3d32
	mov edi, ebx
	call count_mission_page_rows
	test eax, eax
	jne .L1b3d32
	push 12
	pop r12
	cmp ebx, 113
	je .L1b3e23
	cmp ebx, 176
	je .L1b3e7d
	cmp ebx, 115
	je .L1b3e40
	cmp ebx, 125
	je .L1b3e67
	cmp ebx, 129
	je .L1b3e4d
	cmp ebx, 114
	jne .L1b3e8e
	push 2
	pop r15
.L1b3e23:
	mov edi, r15d
	call count_search_matches
	mov r14d, eax
	cmp eax, 1
	adc r14d, 0
	inc r14d
	jne .L1b3d35
	jmp .L1b3e8e
.L1b3e40:
	push 3
	pop rdi
	call count_search_matches
	jmp .L1b3d1f
.L1b3e4d:
	movsxd rax, dword ptr [rip + open_model_list_id]
	lea rcx, [rip + pointer_23be60]
	imul rax, rax, 24
	movzx r14d, word ptr [rax + rcx + 14]
	jmp .L1b3e72
.L1b3e67:
	mov r14d, dword ptr [rip + vehicle_list_range]
	shr r14d, 16
.L1b3e72:
	test r14d, r14d
	jne .L1b3d35
	jmp .L1b3e8e
.L1b3e7d:
	call is_contracts_page_context
	test eax, eax
	je .L1b3e8e
	mov r14d, r12d
	jmp .L1b3d35
.L1b3e8e:
	mov edi, ebx
	call count_special_page_rows
	test eax, eax
	jne .L1b3d32
	cmp ebx, 121
	je .L1b3f48
	cmp ebx, 122
	je .L1b3eeb
	cmp ebx, 123
	je .L1b3f34
	cmp ebx, 150
	je .L1b3f1b
	cmp ebx, 161
	jne .L1b3f80
	cmp dword ptr [rip + guard_list_row_count], 0
	je .L1b3fd4
	mov r14d, dword ptr [rip + guard_list_row_count]
	add r14d, 3
	jne .L1b3d35
	jmp .L1b4048
.L1b3eeb:
	mov eax, dword ptr [rip + int_2f66bc]
	push 2
	pop r14
	test eax, eax
	je .L1b3d35
	push 1
	pop rax
	xor ecx, ecx
	lea rdx, [rip + vehicle_class_has_entries]
.L1b3f09:
	cmp rcx, 24
	je .L1b3f6c
	cmp byte ptr [rcx + rdx], 1
	sbb eax, -1
	inc rcx
	jmp .L1b3f09
.L1b3f1b:
	cmp dword ptr [rip + nearby_ped_count], 0
	je .L1b4898
	mov r14d, dword ptr [rip + nearby_ped_count]
	jmp .L1b403f
.L1b3f34:
	movsxd rax, dword ptr [rip + open_vehicle_class]
	lea rcx, [rip + vehicle_class_has_entries]
	movzx eax, byte ptr [rax + rcx]
	jmp .L1b3f75
.L1b3f48:
	call count_fourth_list
	test eax, eax
	je .L1b48d3
	call count_fourth_list
	mov r14d, eax
	add r14d, 12
	jne .L1b3d35
	jmp .L1b4048
.L1b3f6c:
	cmp eax, 1
	je .L1b3d35
.L1b3f75:
	mov r14d, eax
	test eax, eax
	jne .L1b3d35
.L1b3f80:
	cmp ebx, 100
	je .L1b3fdb
	cmp ebx, 101
	je .L1b3f93
	cmp ebx, 107
	jne .L1b4048
.L1b3f93:
	mov rax, qword ptr [rip + weapon_editor_data]
	push 1
	pop r14
	cmp dword ptr [rax], 2
	jne .L1b3d35
	cmp ebx, 101
	jne .L1b3fec
	mov rax, qword ptr [rip + weapon_mod_option_list]
	mov ecx, dword ptr [rax + 4]
	test ecx, ecx
	je .L1b3d35
	mov edx, dword ptr [rax]
	cmp edx, dword ptr [rip + selected_list_owner_id]
	jne .L1b3d35
	add ecx, dword ptr [rax + 8]
	mov r14d, ecx
	jmp .L1b403f
.L1b3fd4:
	push 4
	jmp .L1b48d5
.L1b3fdb:
	mov eax, dword ptr [rip + weapon_editor_target_kind]
	cmp eax, 2
	jne .L1b400c
	push 5
	pop r15
	jmp .L1b401e
.L1b3fec:
	push -1
	pop r14
.L1b3ff0:
	inc r14d
	mov edi, r14d
	call get_nth_entry_of_type
	test eax, eax
	jns .L1b3ff0
	cmp r14d, 1
	adc r14d, 0
	jmp .L1b3d35
.L1b400c:
	xor r15d, r15d
	cmp dword ptr [rip + weapon_editor_target_kind], 0
	setne r15b
	shl r15d, 2
.L1b401e:
	mov rax, qword ptr [rip + weapon_editor_data]
	cmp dword ptr [rax], 2
	jne .L1b4038
	lea rdi, [rbp - 96]
	call build_grouped_row_layout
	mov r14d, eax
	jmp .L1b403c
.L1b4038:
	push 1
	pop r14
.L1b403c:
	add r14d, r15d
.L1b403f:
	test r14d, r14d
	jne .L1b3d35
.L1b4048:
	mov edi, ebx
	call build_sorted_list
	lea rsi, [rbp - 96]
	mov edi, ebx
	call get_fixed_page_layout
	cmp ebx, 204
	jne .L1b4070
	call get_custom_track_count
	mov r14d, eax
	add r14d, dword ptr [rbp - 96]
	jmp .L1b4095
.L1b4070:
	cmp ebx, 108
	je .L1b4083
	cmp ebx, 109
	jne .L1b4091
	lea rax, [rip + radio_track_count]
	jmp .L1b408a
.L1b4083:
	lea rax, [rip + radio_station_count]
.L1b408a:
	mov eax, dword ptr [rax]
	jmp .L1b3d1f
.L1b4091:
	mov r14d, dword ptr [rbp - 96]
.L1b4095:
	test r14d, r14d
	jne .L1b3d35
	cmp ebx, 133
	je .L1b41b3
	cmp ebx, 141
	je .L1b47ae
	cmp ebx, 142
	je .L1b426f
	cmp ebx, 148
	je .L1b412c
	cmp ebx, 188
	je .L1b4186
	cmp ebx, 198
	je .L1b4a26
	cmp ebx, 199
	jne .L1b4204
	movsxd rbx, dword ptr [rip + selected_list_entry]
	test rbx, rbx
	js .L1b42de
	call get_station_count_1b5bcd
	test eax, eax
	setne al
	cmp ebx, 64
	setb cl
	and cl, al
	xor eax, eax
	cmp cl, 1
	jne .L1b3d1f
	lea rax, [rip + television_shared_data]
	movzx eax, word ptr [rax + 2*rbx + 30]
	jmp .L1b3d1f
.L1b412c:
	cmp qword ptr [rip + menu_image_hook_target], 0
	je .L1b440f
	mov rcx, qword ptr [rip + menu_shared_list_data]
	xor esi, esi
	mov eax, dword ptr [rcx + 1504]
	mov edx, eax
	sar edx, 31
	andn edx, edx, eax
	push 1
	pop rdi
.L1b4156:
	cmp rdx, rsi
	je .L1b3d1f
	mov r8d, edi
	test rsi, rsi
	je .L1b417e
	mov r9b, byte ptr [rcx + 4*rsi + 1024]
	xor r8d, r8d
	cmp r9b, byte ptr [rcx + 4*rsi + 1020]
	setne r8b
.L1b417e:
	add eax, r8d
	inc rsi
	jmp .L1b4156
.L1b4186:
	push -1
	pop rdi
	call get_nth_filtered_slot
	cmp dword ptr [rip + channel_filter_kind], 1
	push 3
	pop rcx
	sbb ecx, 0
	xor r14d, r14d
	cmp eax, 2
	cmovge r14d, eax
	add r14d, ecx
	jne .L1b3d35
	jmp .L1b440f
.L1b41b3:
	cmp qword ptr [rip + menu_image_hook_target], 0
	je .L1b440f
	mov rax, qword ptr [rip + menu_search_data]
	mov ecx, dword ptr [rax + 1508]
	lea edx, [rcx + 1]
	test ecx, ecx
	cmove edx, ecx
	cmp dword ptr [rax + 1516], 1
	mov eax, dword ptr [rax + 1504]
	sbb edx, 0
	xor esi, esi
	sub eax, ecx
	lea r14d, [rax + 1]
	cmovle r14d, esi
	add r14d, edx
	add r14d, 2
	jne .L1b3d35
	jmp .L1b440f
.L1b4204:
	lea eax, [rbx - 9]
	cmp eax, 9
	jbe .L1b42b1
	test ebx, ebx
	je .L1b4402
	cmp ebx, 27
	je .L1b4381
	cmp ebx, 79
	je .L1b43a5
	cmp ebx, 194
	je .L1b43c3
	mov rax, qword ptr [rip + collectibles_data]
	cmp ebx, 168
	je .L1b43e1
	cmp ebx, 140
	jne .L1b42e8
	mov r14d, r13d
	test rax, rax
	je .L1b3d35
	movzx r14d, word ptr [rax + 12]
	add r14d, 8
	jmp .L1b3d35
.L1b426f:
	call is_helper_station_list_ready
	push 5
	pop r14
	test eax, eax
	je .L1b3d35
	mov rax, qword ptr [rip + picture_loader_shared]
	cmp dword ptr [rax + 4112], 0
	je .L1b3d35
	mov rax, qword ptr [rip + picture_loader_shared]
	mov r14d, dword ptr [rax + 4112]
	add r14d, 4
	jne .L1b3d35
	jmp .L1b440f
.L1b42b1:
	lea rcx, [rip + jpt_1B42BF]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	movsxd rax, dword ptr [rip + open_vehicle_list_id]
	lea rcx, [rip + data_23bfd0]
	imul rax, rax, 24
	movzx r14d, word ptr [rax + rcx + 18]
	jmp .L1b3d35
.L1b42de:
	call count_filtered_slots
	jmp .L1b3d1f
.L1b42e8:
	lea eax, [rbx - 245]
	cmp eax, 4
	jae .L1b4427
	cmp ebx, 248
	jne .L1b44da
	mov rax, qword ptr [rip + saved_list_header]
	cmp dword ptr [rax], 0
	jle .L1b4898
	mov r14d, dword ptr [rax]
	jmp .L1b3d35
	movsxd rax, dword ptr [rip + selected_first_table_list]
	lea rcx, [rip + data_270d60]
	jmp .L1b4356
	call get_picture_shared_block
	cmp dword ptr [rax + 8], 0
	je .L1b4898
	call get_picture_shared_block
	mov r14d, dword ptr [rax + 8]
	jmp .L1b3d35
	movsxd rax, dword ptr [rip + selected_second_table_list]
	lea rcx, [rip + data_270fc0]
.L1b4356:
	imul rax, rax, 12
	movzx r14d, word ptr [rax + rcx + 6]
	jmp .L1b3d35
	mov edi, dword ptr [rip + option_list_page_id]
	push -1
	pop rsi
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp map_row_to_option_index
.L1b4381:
	push -1
	pop rdi
	call find_active_toggle_entry
	test eax, eax
	je .L1b48dc
	push -1
	pop rdi
	call find_active_toggle_entry
	mov r14d, eax
	add r14d, 4
	jmp .L1b3d35
.L1b43a5:
	call count_two_list_entries
	test eax, eax
	je .L1b4574
	call count_two_list_entries
	mov r14d, eax
	add r14d, 2
	jmp .L1b3d35
.L1b43c3:
	mov r14d, dword ptr [rip + teleport_entry_count]
	mov eax, dword ptr [rip + teleport_entry_total]
	mov ecx, dword ptr [rip + teleport_entry_count]
	cmp ecx, eax
	adc r14d, 3
	jmp .L1b3d35
.L1b43e1:
	test rax, rax
	je .L1b45a2
	mov ecx, dword ptr [rip + collectibles_category_index]
	cmp ecx, 99
	jne .L1b4582
	movzx eax, word ptr [rax + 16]
	jmp .L1b45a4
.L1b4402:
	cmp dword ptr [rip + menu_pages_int_2f6664], 0
	je .L1b457b
.L1b440f:
	movsxd rax, ebx
	lea rcx, [rip + pointer_2381d0]
.L1b4419:
	imul rax, rax, 24
	mov r14d, dword ptr [rax + rcx + 8]
	jmp .L1b3d35
.L1b4427:
	lea eax, [rbx - 20]
	cmp eax, 15
	jbe .L1b45b0
	lea eax, [rbx - 186]
	cmp eax, 2
	jb .L1b44da
	lea eax, [rbx - 230]
	cmp eax, 2
	jb .L1b45cb
	cmp ebx, 68
	je .L1b470f
	cmp ebx, 69
	je .L1b46dd
	cmp ebx, 128
	je .L1b4724
	cmp ebx, 158
	je .L1b474a
	cmp ebx, 214
	je .L1b476f
	cmp ebx, 233
	je .L1b4795
	cmp ebx, 244
	je .L1b46f6
	cmp ebx, 255
	je .L1b47b5
	cmp ebx, 251
	je .L1b45cb
	cmp ebx, 250
	jne .L1b45e4
	xor r14d, r14d
.L1b44c6:
	mov edi, r14d
	call get_nth_used_index
	inc r14d
	test eax, eax
	jns .L1b44c6
	jmp .L1b3d35
.L1b44da:
	lea eax, [rbx - 244]
	cmp ebx, 187
	push 5
	pop rdx
	cmovne edx, eax
	cmp ebx, 186
	push 4
	pop rcx
	cmovne ecx, edx
	lea rsi, [rip + menu_pages_pointer_23c840]
	xor eax, eax
	mov r14d, 0
	lea edx, [rcx - 1]
	shl rdx, 4
	mov edx, dword ptr [rdx + rsi + 8]
	cmp ebx, 186
	jne .L1b4547
	mov rdi, qword ptr [rip + spawn_queue_state]
	xor r14d, r14d
	mov esi, 1960
.L1b4529:
	cmp rsi, 12072
	je .L1b4547
	mov r8d, dword ptr [rdi + rsi]
	cmp r8d, 1
	sbb r14d, -1
	add rsi, 1264
	jmp .L1b4529
.L1b4547:
	mov esi, dword ptr [rip + spawn_file_state]
	add r14d, edx
	cmp esi, ecx
	jne .L1b4621
	mov eax, dword ptr [rip + spawn_file_progress_count]
	mov ecx, dword ptr [rip + spawn_file_total_count]
	mov edx, dword ptr [rip + spawn_file_progress_count]
	cmp edx, ecx
	adc eax, 0
	jmp .L1b4621
.L1b4574:
	push 3
	jmp .L1b48d5
.L1b457b:
	push 18
	jmp .L1b48d5
.L1b4582:
	mov ecx, dword ptr [rip + collectibles_category_index]
	movzx edx, word ptr [rax + 12]
	cmp ecx, edx
	jge .L1b45a2
	movsxd rcx, dword ptr [rip + collectibles_category_index]
	imul rcx, rcx, 20
	movzx eax, word ptr [rax + rcx + 46]
	jmp .L1b45a4
.L1b45a2:
	xor eax, eax
.L1b45a4:
	movzx r14d, ax
.L1b45a8:
	inc r14d
	jmp .L1b3d35
.L1b45b0:
	lea rcx, [rip + jpt_1B45BE]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov eax, dword ptr [rip + model_group_entry_count]
	jmp .L1b3d1f
.L1b45cb:
	mov edi, ebx
	call get_value_for_special_id
	cmp dword ptr [rip + nearby_ped_count], 0
	je .L1b461d
	mov r14d, dword ptr [rip + nearby_ped_count]
	jmp .L1b4621
.L1b45e4:
	mov eax, ebx
	and eax, -2
	cmp eax, 70
	jne .L1b47d7
	cmp ebx, 71
	jne .L1b4835
	cmp dword ptr [rip + animation_play_state], 2
	jne .L1b4819
	mov eax, dword ptr [rip + data_2c9c68]
	mov r14d, 256
	cmp eax, r14d
	cmovb r14d, eax
	jmp .L1b45a8
.L1b461d:
	push 1
	pop r14
.L1b4621:
	add r14d, eax
	jmp .L1b3d35
	xor eax, eax
	cmp dword ptr [rip + dress_target_mode], 0
	sete al
	lea r14d, [rax + rax + 13]
	jmp .L1b3d35
	mov eax, dword ptr [rip + selected_item_category]
	lea rcx, [rip + category_model_counts]
	cmp dword ptr [rcx + 4*rax], 0
	je .L1b4820
	lea rcx, [rip + category_first_values]
	lea rdx, [rip + category_sorted_counts]
	mov r14d, dword ptr [rcx + 4*rax]
	mov eax, dword ptr [rdx + 4*rax]
	test r14d, r14d
	je .L1b4859
	cmp eax, 1
	sbb r14d, -1
	jmp .L1b45a8
	mov r14d, dword ptr [rip + first_person_row_count]
	jmp .L1b3d35
	xor ebx, ebx
	cmp dword ptr [rip + dress_target_mode], 0
	sete bl
	cmp dword ptr [rip + wardrobe_entry_count], 0
	je .L1b4829
	push -1
	pop rdi
	mov esi, edi
	call get_entry_by_group
.L1b46af:
	mov r14d, eax
	jmp .L1b482d
	mov rax, qword ptr [rip + brand_group_sizes]
	movsxd rcx, dword ptr [rip + selected_brand_group]
	jmp .L1b47c3
	movsxd rax, dword ptr [rip + label_group_id]
	lea rcx, [rip + pointer_23c930]
	jmp .L1b4419
.L1b46dd:
	cmp dword ptr [rip + catalog_list_mode], 0
	je .L1b4819
	mov r14d, dword ptr [rip + catalog_list_mode]
	jmp .L1b45a8
.L1b46f6:
	cmp dword ptr [rip + listed_saved_object_count], 0
	je .L1b47ae
	mov r14d, dword ptr [rip + listed_saved_object_count]
	jmp .L1b47a5
.L1b470f:
	mov eax, dword ptr [rip + selected_item_category]
	lea rcx, [rip + category_sorted_counts]
	mov eax, dword ptr [rcx + 4*rax]
	jmp .L1b3d1f
.L1b4724:
	push -1
	pop rdi
	call get_category_list_entry
	test eax, eax
	je .L1b4898
	push -1
	pop rdi
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp get_category_list_entry
.L1b474a:
	mov eax, dword ptr [rip + outfit_changer_model_group]
	mov ecx, 849
	cmp eax, 1
	push 1
	pop rdx
	cmove edx, ecx
	test eax, eax
	mov r14d, 545
	cmovne r14d, edx
	jmp .L1b3d35
.L1b476f:
	push -1
	pop rdi
	call get_unique_group_entry
	test eax, eax
	je .L1b4898
	push -1
	pop rdi
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp get_unique_group_entry
.L1b4795:
	cmp dword ptr [rip + picked_vehicle_count], 0
	je .L1b47ae
	mov r14d, dword ptr [rip + picked_vehicle_count]
.L1b47a5:
	add r14d, 9
	jmp .L1b3d35
.L1b47ae:
	push 10
	jmp .L1b48d5
.L1b47b5:
	mov rax, qword ptr [rip + item_group_sizes]
	movsxd rcx, dword ptr [rip + selected_item_group]
.L1b47c3:
	movzx eax, word ptr [rax + 2*rcx]
	cmp ax, 1
	adc eax, 0
	movzx r14d, ax
	jmp .L1b3d35
.L1b47d7:
	cmp ebx, 48
	je .L1b4867
	cmp ebx, 41
	je .L1b4883
	cmp ebx, 39
	jne .L1b489c
	movsxd rax, dword ptr [rip + selected_vehicle_category]
	lea rcx, [rip + data_267d60]
	imul rax, rax, 12
	movzx ebx, word ptr [rax + rcx + 2]
	mov edi, dword ptr [rip + selected_vehicle_category]
	call get_category_member_position
	jmp .L1b46af
.L1b4819:
	push 2
	jmp .L1b48d5
.L1b4820:
	push 1
	pop r14
	jmp .L1b45a8
.L1b4829:
	push 1
	pop r14
.L1b482d:
	add r14d, ebx
	jmp .L1b3d35
.L1b4835:
	mov eax, dword ptr [rip + menu_page_subgroup]
	test eax, eax
	js .L1b48e0
	xor r14d, r14d
	cmp eax, 5
	sete r14b
	add r14d, dword ptr [rip + menu_subgroup_row_count]
	jmp .L1b3d35
.L1b4859:
	cmp eax, 1
	adc eax, 0
	mov r14d, eax
	jmp .L1b45a8
.L1b4867:
	mov edi, dword ptr [rip + open_item_category]
	push -1
	pop rsi
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp get_category_item_1b5141
.L1b4883:
	cmp dword ptr [rip + livery_sticker_split_count], 0
	je .L1b4898
	mov r14d, dword ptr [rip + livery_sticker_split_count]
	jmp .L1b3d35
.L1b4898:
	push 1
	jmp .L1b48d5
.L1b489c:
	lea eax, [rbx - 40]
	cmp eax, 21
	ja .L1b4910
	lea rcx, [rip + jpt_1B48B5]
	mov r14d, r12d
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
.L1b48b7:
	lea eax, [rbx - 52]
	cmp eax, 7
	ja .L1b48f4
	lea rcx, [rip + jpt_1B48CD]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	push 37
	jmp .L1b48d5
.L1b48d3:
	push 13
.L1b48d5:
	pop r14
	jmp .L1b3d35
.L1b48dc:
	push 5
	jmp .L1b48d5
.L1b48e0:
	mov ecx, dword ptr [rip + data_2c9a8c]
	cmp ecx, 2
	push 1
	pop rax
	cmovge eax, ecx
	jmp .L1b3d38
.L1b48f4:
	cmp ebx, 193
	je .L1b4a06
	cmp ebx, 224
	jne .L1b4a2d
	push 8
	jmp .L1b48d5
.L1b4910:
	cmp ebx, 193
	je .L1b48b7
	cmp ebx, 224
	jne .L1b440f
	jmp .L1b48b7
	xor r14d, r14d
	lea rax, [rip + vehicle_part_order]
	lea rcx, [rip + data_271590]
	push 1
	pop rdx
	xor esi, esi
	xor edi, edi
.L1b493e:
	movsxd r8, dword ptr [rip + vehicle_part_order_count]
	cmp rsi, r8
	jge .L1b497e
	movzx r8d, byte ptr [rsi + rax]
	movzx r8d, byte ptr [rcx + 8*r8 + 6]
	cmp ebx, 43
	jne .L1b4976
	mov r9d, dword ptr [rip + vehicle_part_page_id]
	cmp r9d, r8d
	jne .L1b4971
.L1b4966:
	shlx r8d, edx, r8d
	inc r14d
	or edi, r8d
.L1b4971:
	inc rsi
	jmp .L1b493e
.L1b4976:
	bt edi, r8d
	jae .L1b4966
	jmp .L1b4971
.L1b497e:
	cmp ebx, 43
	jne .L1b4aad
	mov eax, dword ptr [rip + vehicle_part_page_id]
	cmp eax, 2
	jne .L1b4a35
.L1b4996:
	add r14d, 7
	jmp .L1b3d35
	xor eax, eax
	lea rcx, [rip + vehicle_part_group_counts]
	xor edx, edx
.L1b49aa:
	cmp rdx, 44
	je .L1b49d8
	xor esi, esi
	cmp dword ptr [rdx + rcx], 0
	setg sil
	add rdx, 4
	add eax, esi
	jmp .L1b49aa
	call count_used_hotkeys
	mov ebx, eax
	call find_free_slot_of_six
	lea r14d, [rbx + rax + 8]
	jmp .L1b3d35
.L1b49d8:
	cmp eax, 1
	adc eax, 0
	jmp .L1b3d38
	push 9
	jmp .L1b48d5
	lea rdi, [rbp - 96]
	call build_theme_page_layout
	jmp .L1b3d32
	push 24
	jmp .L1b48d5
	push 11
	jmp .L1b48d5
.L1b4a06:
	call get_theme_tab_index
	test eax, eax
	js .L1b4a26
	mov ebx, dword ptr [rip + menu_sub_tab_index]
	cmp eax, 6
	jne .L1b4a49
	mov edi, ebx
	call build_available_item_list
	jmp .L1b3d32
.L1b4a26:
	push 7
	jmp .L1b48d5
.L1b4a2d:
	xor r14d, r14d
	jmp .L1b3d35
.L1b4a35:
	mov eax, dword ptr [rip + vehicle_part_page_id]
	cmp eax, 7
	jne .L1b4a92
	add r14d, 3
	jmp .L1b3d35
.L1b4a49:
	xor r14d, r14d
	cmp eax, 5
	ja .L1b3d35
	mov eax, eax
	lea r15, [rip + menu_pages_data_27f570]
	xor r14d, r14d
	xor r12d, r12d
	shl rax, 4
	add r15, rax
.L1b4a6b:
	cmp r12, 16
	je .L1b3d35
	movzx edi, byte ptr [r15 + r12]
	cmp edi, 62
	je .L1b3d35
	mov esi, ebx
	call is_theme_allowed
	add r14d, eax
	inc r12
	jmp .L1b4a6b
.L1b4a92:
	cmp dword ptr [rip + vehicle_part_page_id], 0
	sete al
	test r14d, r14d
	setne cl
	and cl, al
	cmp cl, 1
	je .L1b4996
.L1b4aad:
	cmp r14d, 1
	lea eax, [r14 + 2]
	adc r14d, 0
	cmp ebx, 40
	jmp .L1b3d80
	.size count_page_options, . - count_page_options
.endif

// Returns the number of visible rows for a page.
.ifndef FROM_C_get_rows_per_page
	.section .text.get_rows_per_page,"ax",@progbits
	.globl get_rows_per_page
	.type get_rows_per_page,@function
get_rows_per_page:
	cmp edi, dword ptr [rip + text_panel_page_id]
	jne .L1b4ad9
	cmp dword ptr [rip + rich_text_rows_per_page], 0
	jle .L1b4ad9
	mov eax, dword ptr [rip + rich_text_rows_per_page]
	ret
.L1b4ad9:
	mov eax, dword ptr [rip + visible_rows_per_page]
	ret
	.size get_rows_per_page, . - get_rows_per_page
.endif

// Returns a page's note lines, after checking the download notice was not altered.
.ifndef FROM_C_get_page_note_rows
	.section .text.get_page_note_rows,"ax",@progbits
	.globl get_page_note_rows
	.type get_page_note_rows,@function
get_page_note_rows:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	cmp edi, 243
	je .L1b4b2e
	cmp edi, 217
	jne .L1b4b25
	mov eax, dword ptr [rip + selected_mission_index]
	inc eax
	cmp dword ptr [rip + int_2ebd60], eax
	jne .L1b4b25
	mov rax, qword ptr [rip + long_2ebd68]
	lea rcx, [rip + menu_pages_pointer_2cb8d0]
	mov qword ptr [rip + menu_pages_long_2cb8e8], rax
	push 4
	jmp .L1b4c00
.L1b4b25:
	xor eax, eax
	xor ecx, ecx
	jmp .L1b4c01
.L1b4b2e:
	mov edx, dword ptr [rip + menu_pages_int_2cb8f8]
	lea rax, [rip + aThisCopyOfLeon]
	mov esi, 2166136261
	xor ecx, ecx
	mov qword ptr [rip + menu_pages_long_2f6860], rax
	lea rax, [rip + data_26581c]
	mov qword ptr [rip + menu_pages_long_2f6868], rax
	lea rax, [rip + menu_pages_pointer_2cb8f0]
.L1b4b5e:
	cmp rdx, rcx
	je .L1b4b75
	movzx edi, byte ptr [rcx + rax + 20]
	inc rcx
	xor esi, edi
	imul esi, esi, 16777619
	jmp .L1b4b5e
.L1b4b75:
	mov ecx, dword ptr [rip + menu_pages_int_2cb900]
	cmp esi, ecx
	je .L1b4be9
	mov rsi, qword ptr [rip + menu_pages_pointer_2cb8f0]
	mov dil, byte ptr [rip + menu_pages_byte_2cb8fc]
	mov r8b, byte ptr [rip + menu_pages_byte_2cb8fd]
	xor r9d, r9d
.L1b4b97:
	cmp rdx, r9
	je .L1b4bb0
	mov r10b, byte ptr [rsi + r9]
	xor r10b, dil
	add dil, r8b
	mov byte ptr [r9 + rax + 20], r10b
	inc r9
	jmp .L1b4b97
.L1b4bb0:
	mov esi, 2166136261
	xor edi, edi
	mov byte ptr [rdx + rax + 20], 0
.L1b4bbc:
	cmp rdx, rdi
	je .L1b4bd5
	movzx r8d, byte ptr [rdi + rax + 20]
	inc rdi
	xor esi, r8d
	imul esi, esi, 16777619
	jmp .L1b4bbc
.L1b4bd5:
	cmp esi, ecx
	je .L1b4be9
	inc edx
	lea rdi, [rip + menu_pages_data_2cb904]
	xor esi, esi
	call memset
.L1b4be9:
	lea rax, [rip + menu_pages_data_2cb904]
	lea rcx, [rip + menu_pages_long_2f6860]
	mov qword ptr [rip + menu_pages_long_2f6870], rax
	push 3
.L1b4c00:
	pop rax
.L1b4c01:
	test rbx, rbx
	je .L1b4c09
	mov qword ptr [rbx], rcx
.L1b4c09:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_page_note_rows, . - get_page_note_rows
.endif

// Returns row counts for a range of dynamic pages.
.ifndef FROM_C_count_special_page_rows
	.section .text.count_special_page_rows,"ax",@progbits
	.globl count_special_page_rows
	.type count_special_page_rows,@function
count_special_page_rows:
	push rbp
	mov rbp, rsp
	lea eax, [rdi - 65]
	cmp eax, 12
	ja .L1b4e23
	lea rcx, [rip + jpt_1B4E1B]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	pop rbp
	jmp pick_offset_after_49
.L1b4e23:
	cmp edi, 95
	je .L1b4ec3
	cmp edi, 98
	jne .L1b4e3f
	mov eax, dword ptr [rip + option_page_row_base]
	add eax, 5
	jmp .L1b4ee5
.L1b4e3f:
	xor eax, eax
	jmp .L1b4ee5
	push 26
	jmp .L1b4ee4
	cmp dword ptr [rip + current_menu_page], 2
	push 1
	pop rax
	jne .L1b4ee5
	mov ecx, dword ptr [rip + selected_catalog_category]
	test ecx, ecx
	js .L1b4ee5
	cmp ecx, dword ptr [rip + extra_catalog_category_count]
	jge .L1b4ee5
	mov rax, qword ptr [rip + spooner_catalog_categories]
	shl rcx, 5
	mov eax, dword ptr [rax + rcx + 4]
	jmp .L1b4ee5
	cmp dword ptr [rip + current_menu_page], 2
	jne .L1b4ede
	mov eax, dword ptr [rip + extra_catalog_category_count]
	jmp .L1b4ee5
	call get_page_condition_flags
	push -1
	pop rsi
	mov edi, eax
	pop rbp
	jmp get_nth_allowed_item
	call collect_spawned_history
	mov eax, dword ptr [rip + spawned_history_count]
	cmp eax, 1
	adc eax, 0
	jmp .L1b4ee5
	mov edi, dword ptr [rip + edited_weapon_index]
	push -1
	pop rsi
	pop rbp
	jmp map_row_to_option_index
.L1b4ec3:
	cmp dword ptr [rip + selected_spooner_list], 1
	jne .L1b4ee2
	cmp dword ptr [rip + selected_object_page_flag], 0
	push 13
	pop rcx
	push 7
	pop rax
	cmove eax, ecx
	jmp .L1b4ee5
.L1b4ede:
	push 1
	jmp .L1b4ee4
.L1b4ee2:
	push 7
.L1b4ee4:
	pop rax
.L1b4ee5:
	pop rbp
	ret
	.size count_special_page_rows, . - count_special_page_rows
.endif

// Adds the counts of two lists.
.ifndef FROM_C_count_two_list_entries
	.section .text.count_two_list_entries,"ax",@progbits
	.globl count_two_list_entries
	.type count_two_list_entries,@function
count_two_list_entries:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call count_favorite_entries
	xor edi, edi
	mov ebx, eax
	call count_search_matches
	add eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size count_two_list_entries, . - count_two_list_entries
.endif

// Returns the nth entry of the category that matches the filter, or the count.
.ifndef FROM_C_get_category_list_entry
	.section .text.get_category_list_entry,"ax",@progbits
	.globl get_category_list_entry
	.type get_category_list_entry,@function
get_category_list_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movsxd rax, dword ptr [rip + open_costume_category]
	lea rcx, [rip + menu_pages_data_27e970]
	xor r15d, r15d
	mov r14d, edi
	mov r13d, 0
	movzx ebx, word ptr [rcx + 2*rax]
	movzx r12d, word ptr [rcx + 2*rax + 2]
	cmp dword ptr [rip + dress_target_mode], 0
	je .L1b4f46
	mov r13d, dword ptr [rip + animation_category_choice]
.L1b4f46:
	cmp ebx, r12d
	jae .L1b4f68
	test r13d, r13d
	je .L1b4f5c
	mov edi, ebx
	call get_entry_category
	cmp eax, r13d
	jne .L1b4f64
.L1b4f5c:
	cmp r15d, r14d
	je .L1b4f75
	inc r15d
.L1b4f64:
	inc ebx
	jmp .L1b4f46
.L1b4f68:
	test r14d, r14d
	push -1
	pop rax
	cmovns r15d, eax
	mov ebx, r15d
.L1b4f75:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_category_list_entry, . - get_category_list_entry
.endif

// Returns the nth list entry belonging to a group, or the count.
.ifndef FROM_C_get_entry_by_group
	.section .text.get_entry_by_group,"ax",@progbits
	.globl get_entry_by_group
	.type get_entry_by_group,@function
get_entry_by_group:
	mov rcx, qword ptr [rip + wardrobe_group_data]
	xor edx, edx
	xor eax, eax
	add rcx, 44
.L1b4f95:
	movsxd r8, dword ptr [rip + wardrobe_entry_count]
	cmp rdx, r8
	jge .L1b4fc8
	mov r8d, dword ptr [rcx - 8]
	test edi, edi
	js .L1b4fb4
	test r8d, r8d
	je .L1b4fbf
	cmp dword ptr [rcx], edi
	je .L1b4fb9
	jmp .L1b4fbf
.L1b4fb4:
	test r8d, r8d
	jne .L1b4fbf
.L1b4fb9:
	cmp eax, esi
	je .L1b4fd1
	inc eax
.L1b4fbf:
	inc rdx
	add rcx, 48
	jmp .L1b4f95
.L1b4fc8:
	test esi, esi
	push -1
	pop rcx
	cmovns eax, ecx
	ret
.L1b4fd1:
	mov eax, edx
	ret
	.size get_entry_by_group, . - get_entry_by_group
.endif

// Returns the nth entry whose name prefix differs from the previous one.
.ifndef FROM_C_get_unique_group_entry
	.section .text.get_unique_group_entry,"ax",@progbits
	.globl get_unique_group_entry
	.type get_unique_group_entry,@function
get_unique_group_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, qword ptr [rip + wardrobe_group_data]
	mov ecx, dword ptr [rip + first_person_group_id]
	mov r12, qword ptr [rip + wardrobe_name_table]
	add r13, 44
	push -1
	pop r14
	xor r15d, r15d
	xor ebx, ebx
	mov qword ptr [rbp - 64], r12
	mov dword ptr [rbp - 44], edi
	mov dword ptr [rbp - 48], ecx
.L1b5010:
	movsxd rax, dword ptr [rip + wardrobe_entry_count]
	cmp r15, rax
	jge .L1b508d
	cmp dword ptr [r13 - 8], 0
	je .L1b507b
	cmp dword ptr [r13], ecx
	jne .L1b507b
	mov edi, r15d
	call get_group_name_length
	test r14d, r14d
	js .L1b5066
	mov edi, r14d
	mov dword ptr [rbp - 52], ebx
	mov ebx, eax
	call get_group_name_length
	mov ecx, ebx
	mov ebx, dword ptr [rbp - 52]
	cmp ecx, eax
	jne .L1b5066
	mov eax, r14d
	movsxd rdx, ecx
	mov rdi, r12
	imul rsi, rax, 96
	add rsi, qword ptr [rbp - 64]
	call memcmp
	test eax, eax
	je .L1b5088
.L1b5066:
	mov edi, dword ptr [rbp - 44]
	cmp ebx, edi
	je .L1b509c
	inc ebx
.L1b506f:
	mov ecx, dword ptr [rbp - 48]
	cmp ebx, edi
	je .L1b5097
	inc ebx
	mov r14d, r15d
.L1b507b:
	inc r15
	add r13, 48
	add r12, 96
	jmp .L1b5010
.L1b5088:
	mov edi, dword ptr [rbp - 44]
	jmp .L1b506f
.L1b508d:
	test edi, edi
	push -1
	pop rax
	cmovns ebx, eax
	jmp .L1b50a2
.L1b5097:
	mov ebx, r15d
	jmp .L1b50a2
.L1b509c:
	push -2
	pop rbx
	sub ebx, r15d
.L1b50a2:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_unique_group_entry, . - get_unique_group_entry
.endif

// Returns and caches the position of an item within its category.
.ifndef FROM_C_get_category_member_position
	.section .text.get_category_member_position,"ax",@progbits
	.globl get_category_member_position
	.type get_category_member_position,@function
get_category_member_position:
	xor eax, eax
	cmp edi, 23
	ja .L1b5140
	mov eax, edi
	lea rdx, [rip + menu_pages_data_2f6770]
	mov cl, byte ptr [rax + rdx]
	test cl, cl
	jne .L1b513b
	push rbp
	push r15
	push r14
	push rbx
	xor esi, esi
	mov cl, 1
	mov r8d, 14
	mov r9d, 16
	lea r10, [rip + jpt_1B510F]
	mov r11d, 13
	mov ebx, 17
	mov ebp, 19
.L1b50fb:
	lea r14d, [rsi - 8]
	cmp r14d, 8
	ja .L1b5121
	movsxd r15, dword ptr [r10 + 4*r14]
	mov r14d, r8d
	add r15, r10
	jmp r15
	mov r14d, r11d
	jmp .L1b5124
	mov r14d, ebp
	jmp .L1b5124
	mov r14d, ebx
	jmp .L1b5124
.L1b5121:
	mov r14d, r9d
.L1b5124:
	cmp r14d, edi
	sete r14b
	inc esi
	add cl, r14b
	jmp .L1b50fb
	mov byte ptr [rax + rdx], cl
	pop rbx
	pop r14
	pop r15
	pop rbp
.L1b513b:
	movzx eax, cl
	dec eax
.L1b5140:
	ret
	.size get_category_member_position, . - get_category_member_position
.endif

// Returns the nth item id of a category.
.ifndef FROM_C_get_category_item_1b5141
	.section .text.get_category_item_1b5141,"ax",@progbits
	.globl get_category_item_1b5141
	.type get_category_item_1b5141,@function
get_category_item_1b5141:
	cmp edi, 14
	jge .L1b516c
	movsxd rax, edi
	lea rdx, [rip + data_2729b0]
	imul rcx, rax, 12
	movzx eax, word ptr [rcx + rdx + 2]
	test esi, esi
	js .L1b516b
	cmp esi, eax
	jae .L1b519a
	add rdx, rcx
	movzx eax, word ptr [rdx]
	add esi, eax
	mov eax, esi
.L1b516b:
	ret
.L1b516c:
	xor ecx, ecx
	lea rdx, [rip + menu_pages_data_26f934]
	xor eax, eax
.L1b5177:
	cmp rcx, 111
	je .L1b5191
	cmp dword ptr [rdx], 0
	jne .L1b5188
	cmp eax, esi
	je .L1b519e
	inc eax
.L1b5188:
	inc rcx
	add rdx, 28
	jmp .L1b5177
.L1b5191:
	test esi, esi
	push -1
	pop rcx
	cmovns eax, ecx
	ret
.L1b519a:
	push -1
	pop rax
	ret
.L1b519e:
	mov eax, ecx
	ret
	.size get_category_item_1b5141, . - get_category_item_1b5141
.endif

// Returns the nth list item allowed by a bit mask, or the count.
.ifndef FROM_C_get_nth_allowed_item
	.section .text.get_nth_allowed_item,"ax",@progbits
	.globl get_nth_allowed_item
	.type get_nth_allowed_item,@function
get_nth_allowed_item:
	not edi
	xor edx, edx
	lea rax, [rip + menu_pages_data_27e8f0]
	xor ecx, ecx
.L1b569f:
	cmp rcx, 40
	je .L1b56c0
	movzx r8d, byte ptr [rax + 2*rcx + 1]
	test r8d, edi
	jne .L1b56bb
	lea r8d, [rdx + 1]
	cmp edx, esi
	je .L1b56c5
	mov edx, r8d
.L1b56bb:
	inc rcx
	jmp .L1b569f
.L1b56c0:
	mov r8d, edx
	jmp .L1b56c9
.L1b56c5:
	movzx edi, byte ptr [rax + 2*rcx]
.L1b56c9:
	test esi, esi
	push -1
	pop rax
	cmovs eax, r8d
	cmp rcx, 40
	cmovb eax, edi
	ret
	.size get_nth_allowed_item, . - get_nth_allowed_item
.endif

// Builds a bit mask of conditions that decide which rows show.
.ifndef FROM_C_get_page_condition_flags
	.section .text.get_page_condition_flags,"ax",@progbits
	.globl get_page_condition_flags
	.type get_page_condition_flags,@function
get_page_condition_flags:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, dword ptr [rip + selected_spooner_list]
	mov r14d, dword ptr [rip + is_spooner_mode_on]
	mov esi, dword ptr [rip + selected_spooner_index]
	mov edi, ebx
	call is_tracked_slot_used
	xor ecx, ecx
	mov edx, 0
	cmp ebx, 2
	jne .L1b5719
	xor edx, edx
	cmp dword ptr [rip + has_selection_extra_rows], 0
	setne dl
	shl edx, 3
	push 2
	pop rcx
.L1b5719:
	xor esi, esi
	test r14d, r14d
	setne sil
	or ecx, edx
	lea eax, [rsi + 4*rax]
	or ecx, eax
	mov eax, ecx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_page_condition_flags, . - get_page_condition_flags
.endif

// Returns the count of list number 4.
.ifndef FROM_C_count_fourth_list
	.section .text.count_fourth_list,"ax",@progbits
	.globl count_fourth_list
	.type count_fourth_list,@function
count_fourth_list:
	push 4
	pop rdi
	jmp count_search_matches
	.size count_fourth_list, . - count_fourth_list
.endif

// Builds a row order with headings grouped by entry type.
.ifndef FROM_C_build_grouped_row_layout
	.section .text.build_grouped_row_layout,"ax",@progbits
	.globl build_grouped_row_layout
	.type build_grouped_row_layout,@function
build_grouped_row_layout:
	push rbp
	push rbx
	mov byte ptr [rdi], -1
	mov edx, 1
	xor esi, esi
	xor r9d, r9d
	xor r8d, r8d
	mov rax, qword ptr [rip + weapon_editor_data]
	mov r10d, edx
	lea rcx, [rax + 82]
.L1b5758:
	movsxd rbx, dword ptr [rax + 48]
	movsxd r11, r10d
	cmp rsi, rbx
	jge .L1b57a1
	movzx ebx, byte ptr [rcx]
	cmp ebx, 3
	jne .L1b5770
	mov ebp, esi
	jmp .L1b5784
.L1b5770:
	bt r9d, ebx
	jb .L1b578c
	mov bpl, -2
	shlx r10d, edx, ebx
	or r9d, r10d
	sub bpl, bl
.L1b5784:
	lea r10d, [r11 + 1]
	mov byte ptr [rdi + r11], bpl
.L1b578c:
	xor r11d, r11d
	test ebx, ebx
	setne r11b
	inc rsi
	add rcx, 32
	or r8d, r11d
	jmp .L1b5758
.L1b57a1:
	test r8d, r8d
	je .L1b57af
	lea r10d, [r11 + 1]
	mov byte ptr [rdi + r11], -6
.L1b57af:
	movsxd rax, r10d
	mov word ptr [rdi + rax], 63737
	add eax, 2
	pop rbx
	pop rbp
	ret
	.size build_grouped_row_layout, . - build_grouped_row_layout
.endif

// Returns the index of the nth entry with the selected type.
.ifndef FROM_C_get_nth_entry_of_type
	.section .text.get_nth_entry_of_type,"ax",@progbits
	.globl get_nth_entry_of_type
	.type get_nth_entry_of_type,@function
get_nth_entry_of_type:
	mov rcx, qword ptr [rip + weapon_editor_data]
	mov edx, dword ptr [rip + open_entry_type]
	xor r8d, r8d
	mov eax, dword ptr [rcx + 48]
	add rcx, 82
	mov esi, eax
	sar esi, 31
	andn esi, esi, eax
	push -1
	pop rax
.L1b57e2:
	cmp rsi, r8
	je .L1b5801
	movzx r9d, byte ptr [rcx]
	cmp edx, r9d
	jne .L1b57f5
	sub edi, 1
	jb .L1b57fe
.L1b57f5:
	inc r8
	add rcx, 32
	jmp .L1b57e2
.L1b57fe:
	mov eax, r8d
.L1b5801:
	ret
	.size get_nth_entry_of_type, . - get_nth_entry_of_type
.endif

// Unsure: rebuilds the ordered index list for a page.
.ifndef FROM_C_build_sorted_list
	.section .text.build_sorted_list,"ax",@progbits
	.globl build_sorted_list
	.type build_sorted_list,@function
build_sorted_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12d, edi
	call get_radio_station_list
	mov qword ptr [rbp - 56], rax
	lea rax, [rip + sorted_list_source_id]
	lea rcx, [rip + current_radio_station_index]
	mov r14d, dword ptr [rip + radio_list_page_id]
	cmp dword ptr [rip + sorted_list_source_id], 0
	cmovns rcx, rax
	mov esi, dword ptr [rcx]
	cmp r12d, 108
	jne .L1b5976
	cmp r14d, dword ptr [rip + sorted_list_page_id]
	je .L1b5976
	and dword ptr [rip + radio_station_count], 0
	mov rdi, qword ptr [rbp - 56]
	mov dword ptr [rip + radio_list_cache_id], 4294967294
	call get_station_count
	xor ecx, ecx
	xor esi, esi
	mov dword ptr [rbp - 48], eax
	mov dword ptr [rbp - 44], r14d
.L1b587d:
	cmp esi, dword ptr [rbp - 48]
	jae .L1b5a2a
	cmp ecx, 144
	jge .L1b5a2a
	mov rdi, qword ptr [rbp - 56]
	test r14d, r14d
	mov dword ptr [rbp - 64], esi
	setne bl
	call get_station_by_index
	test rax, rax
	mov r13, rax
	setne al
	and al, bl
	cmp al, 1
	jne .L1b58cf
	mov rdi, r13
	push 1
	pop rsi
	call collect_station_tracks
	test eax, eax
	je .L1b58d4
	mov rax, qword ptr [rip + station_track_table]
	mov rbx, qword ptr [rax + 8]
	jmp .L1b58d6
.L1b58cf:
	test r13, r13
	je .L1b5903
.L1b58d4:
	xor ebx, ebx
.L1b58d6:
	mov rdi, r13
	call get_station_name_hash
	test eax, eax
	je .L1b58ef
	test r14d, r14d
	je .L1b58f3
	test rbx, rbx
	sete al
	jmp .L1b5907
.L1b58ef:
	mov al, 1
	jmp .L1b5907
.L1b58f3:
	mov rdi, r13
	call get_station_kind_flags
	cmp eax, 2
	setae al
	jmp .L1b5907
.L1b5903:
	mov al, 1
	xor ebx, ebx
.L1b5907:
	mov ecx, dword ptr [rip + radio_station_count]
	mov r12, qword ptr [rip + radio_station_names]
	xor r14d, r14d
	movsxd r15, ecx
	mov qword ptr [rbp - 72], rcx
.L1b591e:
	cmp r14, r15
	jge .L1b5940
	test al, 1
	jne .L1b5940
	mov rdi, r13
	call get_station_kind_flags
	cmp eax, 2
	jb .L1b5944
	cmp qword ptr [r12 + 8*r14], rbx
	sete al
	inc r14
	jmp .L1b591e
.L1b5940:
	test al, 1
	jne .L1b5964
.L1b5944:
	mov ecx, dword ptr [rbp - 64]
	lea eax, [r15 + 1]
	mov qword ptr [r12 + 8*r15], rbx
	mov qword ptr [rbp - 72], rax
	mov dword ptr [rip + radio_station_count], eax
	lea rax, [rip + radio_station_order]
	mov byte ptr [r15 + rax], cl
.L1b5964:
	mov esi, dword ptr [rbp - 64]
	mov r14d, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 72]
	inc esi
	jmp .L1b587d
.L1b5976:
	cmp r12d, 109
	jne .L1b5ad3
	cmp esi, dword ptr [rip + radio_list_cache_id]
	je .L1b5ad3
	mov rdi, qword ptr [rbp - 56]
	mov dword ptr [rbp - 48], esi
	call get_station_by_index
	mov rdi, rax
	mov esi, 200
	call collect_station_tracks
	mov r12, qword ptr [rip + station_track_table]
	mov dword ptr [rbp - 44], eax
	cdqe
	mov qword ptr [rbp - 56], rax
	push 1
	pop rbx
	push 16
	pop r14
.L1b59bc:
	cmp rbx, qword ptr [rbp - 56]
	jge .L1b5aad
	mov rax, rbx
	mov qword ptr [rbp - 64], r14
	shl rax, 4
	mov r13, qword ptr [r12 + rax + 8]
	mov rcx, qword ptr [r12 + rax]
	lea r15, [r13 + 12]
	mov qword ptr [rbp - 72], rcx
.L1b59e2:
	test r14, r14
	je .L1b5a10
	mov rdi, qword ptr [r12 + r14 - 8]
	mov rsi, r15
	add rdi, 12
	call compare_strings_63
	test eax, eax
	jle .L1b5a10
	lea rax, [r12 + r14 - 16]
	add r14, -16
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [rax + 16], xmm0
	jmp .L1b59e2
.L1b5a10:
	mov rax, qword ptr [rbp - 72]
	inc rbx
	mov qword ptr [r12 + r14], rax
	mov qword ptr [r12 + r14 + 8], r13
	mov r14, qword ptr [rbp - 64]
	add r14, 16
	jmp .L1b59bc
.L1b5a2a:
	cmp r14d, 2
	jne .L1b5acc
	mov rbx, qword ptr [rip + radio_station_names]
	mov eax, ecx
	xor r15d, r15d
	xor r13d, r13d
	sar eax, 31
	andn eax, eax, ecx
	mov qword ptr [rbp - 64], rax
.L1b5a4f:
	cmp qword ptr [rbp - 64], r13
	je .L1b5ac1
	lea rax, [rip + radio_station_order]
	mov rdi, qword ptr [rbp - 56]
	mov r12b, byte ptr [r13 + rax]
	movzx esi, r12b
	call get_station_by_index
	mov rdi, rax
	mov r14, rax
	call get_station_kind_flags
	cmp eax, 1
	ja .L1b5a8e
	mov rdi, r14
	call get_station_name_hash
	cmp eax, dword ptr [rip + custom_station_id]
	jne .L1b5aa8
.L1b5a8e:
	mov rax, qword ptr [rbx + 8*r13]
	movsxd rcx, r15d
	lea r15d, [rcx + 1]
	mov qword ptr [rbx + 8*rcx], rax
	lea rax, [rip + radio_station_order]
	mov byte ptr [rcx + rax], r12b
.L1b5aa8:
	inc r13
	jmp .L1b5a4f
.L1b5aad:
	mov eax, dword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 44]
	mov dword ptr [rip + radio_list_cache_id], eax
	mov dword ptr [rip + radio_track_count], ecx
	jmp .L1b5ad3
.L1b5ac1:
	mov r14d, dword ptr [rbp - 44]
	mov dword ptr [rip + radio_station_count], r15d
.L1b5acc:
	mov dword ptr [rip + sorted_list_page_id], r14d
.L1b5ad3:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_sorted_list, . - build_sorted_list
.endif

// Returns the fixed row layout table of a few pages.
.ifndef FROM_C_get_fixed_page_layout
	.section .text.get_fixed_page_layout,"ax",@progbits
	.globl get_fixed_page_layout
	.type get_fixed_page_layout,@function
get_fixed_page_layout:
	push 11
	pop rcx
	lea eax, [rdi - 200]
	cmp eax, 4
	ja .L1b5b09
	lea rdx, [rip + jpt_1B5AFE]
	movsxd rax, dword ptr [rdx + 4*rax]
	add rax, rdx
	jmp rax
	lea rax, [rip + menu_pages_data_27e94b]
	jmp .L1b5b2d
.L1b5b09:
	cmp edi, 105
	jne .L1b5b17
	lea rax, [rip + menu_pages_data_27e940]
	jmp .L1b5b46
.L1b5b17:
	xor ecx, ecx
	xor eax, eax
	jmp .L1b5b46
	lea rax, [rip + menu_pages_data_27e95c]
	jmp .L1b5b46
	lea rax, [rip + menu_pages_data_27e953]
.L1b5b2d:
	push 5
	jmp .L1b5b45
	lea rax, [rip + menu_pages_data_27e958]
	push 4
	jmp .L1b5b45
	lea rax, [rip + menu_pages_data_27e950]
	push 3
.L1b5b45:
	pop rcx
.L1b5b46:
	mov dword ptr [rsi], ecx
	ret
	.size get_fixed_page_layout, . - get_fixed_page_layout
.endif

// Returns the category of a list entry.
.ifndef FROM_C_get_entry_category
	.section .text.get_entry_category,"ax",@progbits
	.globl get_entry_category
	.type get_entry_category,@function
get_entry_category:
	cmp edi, 2415
	ja .L1b5c50
	add edi, 2492
	jmp get_catalog_gender_code
.L1b5c50:
	xor eax, eax
	ret
	.size get_entry_category, . - get_entry_category
.endif

// Returns the length of an entry's group prefix.
.ifndef FROM_C_get_group_name_length
	.section .text.get_group_name_length,"ax",@progbits
	.globl get_group_name_length
	.type get_group_name_length,@function
get_group_name_length:
	movsxd rcx, edi
	xor eax, eax
	imul rdx, rcx, 96
	add rdx, qword ptr [rip + wardrobe_name_table]
.L1b5c63:
	movzx esi, byte ptr [rdx + rax]
	test esi, esi
	je .L1b5c75
	cmp esi, 58
	je .L1b5c75
	inc rax
	jmp .L1b5c63
.L1b5c75:
	cmp rax, 6
	jbe .L1b5c93
	mov rdx, qword ptr [rip + wardrobe_group_data]
	imul rcx, rcx, 48
	lea esi, [rax - 6]
	cmp dword ptr [rdx + rcx + 40], 0
	cmove esi, eax
	mov eax, esi
.L1b5c93:
	ret
	.size get_group_name_length, . - get_group_name_length
.endif

// Builds and caches the list of usable items for one of two targets.
.ifndef FROM_C_build_available_item_list
	.section .text.build_available_item_list,"ax",@progbits
	.globl build_available_item_list
	.type build_available_item_list,@function
build_available_item_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor ebx, ebx
	test edi, edi
	lea r12, [rip + menu_pages_data_2f67b0]
	setne bl
	mov r14d, dword ptr [r12 + 4*rbx]
	test r14d, r14d
	jne .L1b5de1
	imul rax, rbx, 62
	lea rcx, [rip + menu_pages_data_2f67c0]
	lea r13, [rcx + rax]
	mov word ptr [rax + rcx], 5888
	mov byte ptr [rax + rcx + 2], 34
	push 1
	pop r15
	push 3
	pop r14
.L1b5dad:
	cmp r15d, 62
	je .L1b5ddd
	mov edi, r15d
	call is_theme_excluded
	test eax, eax
	jne .L1b5dd8
	mov edi, r15d
	mov esi, ebx
	call is_theme_allowed
	test eax, eax
	je .L1b5dd8
	movsxd rax, r14d
	inc r14d
	mov byte ptr [r13 + rax], r15b
.L1b5dd8:
	inc r15d
	jmp .L1b5dad
.L1b5ddd:
	mov dword ptr [r12 + 4*rbx], r14d
.L1b5de1:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_available_item_list, . - build_available_item_list
.endif

// Returns the entry at an index of the current catalog section.
.ifndef FROM_C_get_catalog_entry
	.section .text.get_catalog_entry,"ax",@progbits
	.globl get_catalog_entry
	.type get_catalog_entry,@function
get_catalog_entry:
	test edi, edi
	js .L1b6fd7
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movsxd rax, dword ptr [rip + open_vehicle_list_id]
	mov rbx, rsi
	mov esi, edi
	imul rcx, rax, 24
	lea rax, [rip + data_23bfd0]
	movzx ecx, word ptr [rcx + rax + 18]
	cmp edi, ecx
	jae .L1b6fce
	movsxd rcx, dword ptr [rip + open_vehicle_list_id]
	imul rcx, rcx, 24
	movzx eax, word ptr [rcx + rax + 16]
	add esi, eax
	push 6
	pop rdi
	lea rdx, [rbp - 12]
	call get_data_table_record
	test rax, rax
	je .L1b6fce
	mov rcx, qword ptr [rax]
	mov qword ptr [rbx], rcx
	jmp .L1b6fd0
.L1b6fce:
	xor eax, eax
.L1b6fd0:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L1b6fd7:
	xor eax, eax
	ret
	.size get_catalog_entry, . - get_catalog_entry
.endif

// Appends an item's own or default name to a text.
.ifndef FROM_C_append_item_name
	.section .text.append_item_name,"ax",@progbits
	.globl append_item_name
	.type append_item_name,@function
append_item_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea rax, [rbp - 20]
	mov rbx, rdi
	mov r14d, esi
	mov edi, esi
	mov esi, edx
	mov rdx, rax
	call get_data_table_record
	test rax, rax
	je .L1b702e
	mov ecx, r14d
	lea rdx, [rip + data_268180]
	mov rdi, rbx
	imul rcx, rcx, 10
	movzx ecx, byte ptr [rcx + rdx + 6]
	add rax, rcx
	mov rsi, rax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp copy_label_text
.L1b702e:
	mov edi, dword ptr [rbp - 20]
	call get_data_status_text
	mov rdi, rbx
	mov rsi, rax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp append_string
	.size append_item_name, . - append_item_name
.endif

// Returns the name for a hash, resolving and caching it.
.ifndef FROM_C_get_cached_item_name
	.section .text.get_cached_item_name,"ax",@progbits
	.globl get_cached_item_name
	.type get_cached_item_name,@function
get_cached_item_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, esi
	mov r15, rdi
	xor r14d, r14d
	mov r13b, 1
	mov byte ptr [rdi], 0
	test esi, esi
	je .L1b723e
	cmp qword ptr [rip + long_2f6db8], 0
	je .L1b723e
	mov edi, ebx
	call get_name_cache_slot
	test rax, rax
	je .L1b7236
	mov r14, rax
	mov eax, dword ptr [rax]
	cmp eax, ebx
	jne .L1b723b
	add r14, 4
	lea rsi, [r15 + 44]
	mov rdi, r15
	mov rdx, r14
	call copy_utf8_string
	push 1
	jmp .L1b731c
.L1b7236:
	xor r14d, r14d
	jmp .L1b723e
.L1b723b:
	xor r13d, r13d
.L1b723e:
	cmp dword ptr [rip + open_menu_page_id], 0
	js .L1b725f
	mov edi, ebx
	call find_vehicle_model_info
	test rax, rax
	je .L1b725f
	mov rdi, rax
	call find_part_definition
	mov edi, eax
	jmp .L1b7261
.L1b725f:
	xor edi, edi
.L1b7261:
	lea rsi, [rbp - 44]
	call get_item_label_text
	test rax, rax
	jne .L1b72ac
	cmp dword ptr [rip + open_menu_page_id], 0
	js .L1b72aa
	mov eax, dword ptr [rip + open_menu_page_id]
	cmp eax, 115
	jne .L1b72aa
	xor eax, eax
	lea rcx, [rip + menu_pages_data_23ebb0]
	xor edx, edx
.L1b728e:
	lea rsi, [rdx + 16]
	cmp rsi, 464
	je .L1b72ac
	cmp dword ptr [rdx + rcx], ebx
	mov rdx, rsi
	jne .L1b728e
	mov rax, qword ptr [rsi + rcx - 8]
	jmp .L1b72ac
.L1b72aa:
	xor eax, eax
.L1b72ac:
	mov ecx, dword ptr [rbp - 44]
	test rax, rax
	setne dl
	cmp ecx, 1
	sete sil
	or sil, dl
	je .L1b72d6
	test rax, rax
	je .L1b7306
	push 81
	pop rsi
	mov rdi, r15
	mov rdx, rax
	call copy_text_escaping_markup
	jmp .L1b7343
.L1b72d6:
	cmp dword ptr [rip + open_menu_page_id], 0
	js .L1b7320
	push 9
	pop rdi
	lea rdx, [rbp - 44]
	mov esi, ebx
	call get_data_table_record
	test rax, rax
	je .L1b7303
	add rax, 4
	mov rdi, r15
	mov rsi, rax
	call copy_label_text
	jmp .L1b7343
.L1b7303:
	mov ecx, dword ptr [rbp - 44]
.L1b7306:
	cmp ecx, 1
	jne .L1b7320
	lea rsi, [rip + data_25fea9]
	mov rdi, r15
	call append_string
	push -1
.L1b731c:
	pop r12
	jmp .L1b7394
.L1b7320:
	xor r12d, r12d
	cmp dword ptr [rip + open_menu_page_id], 0
	js .L1b7394
	mov edi, ebx
	call get_pattern_name
	test rax, rax
	je .L1b7394
	mov rdi, r15
	mov rsi, rax
	call append_string
.L1b7343:
	push 1
	pop r12
	test r13b, r13b
	jne .L1b7394
	call get_thread_text_buffer
	cmp dword ptr [rax], 0
	jne .L1b7394
	xor eax, eax
	mov dword ptr [r14], 0
.L1b735f:
	mov cl, byte ptr [r15 + rax]
	test cl, cl
	je .L1b7383
	cmp rax, 43
	jae .L1b7383
	mov byte ptr [r14 + rax + 4], cl
	inc rax
	jmp .L1b735f
.L1b7377:
	mov ecx, eax
	cmp byte ptr [r14 + rcx + 3], -65
	jg .L1b7389
	dec eax
.L1b7383:
	test eax, eax
	jg .L1b7377
	xor eax, eax
.L1b7389:
	mov eax, eax
	mov byte ptr [r14 + rax + 4], 0
	mov dword ptr [r14], ebx
.L1b7394:
	mov eax, r12d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_cached_item_name, . - get_cached_item_name
.endif

// Copies a known name or queues the hash to be resolved.
.ifndef FROM_C_request_item_display_name
	.section .text.request_item_display_name,"ax",@progbits
	.globl request_item_display_name
	.type request_item_display_name,@function
request_item_display_name:
	mov rcx, qword ptr [rip + item_name_cache]
	xor r8d, r8d
	lea rdx, [rcx + 4]
	push 1
	pop rax
.L1b73d5:
	cmp r8, 96
	je .L1b741f
	mov r9, r8
	shl r9, 6
	mov r10d, dword ptr [rcx + r9]
	cmp r10d, esi
	jne .L1b7416
	add r9, rcx
	xor r10d, r10d
.L1b73f1:
	cmp r10, 59
	je .L1b7409
	mov r11b, byte ptr [rdx + r10]
	test r11b, r11b
	je .L1b7409
	mov byte ptr [rdi + r10], r11b
	inc r10
	jmp .L1b73f1
.L1b7409:
	mov byte ptr [rdi + r10], 0
	mov r9d, dword ptr [r9]
	cmp r9d, esi
	je .L1b746a
.L1b7416:
	inc r8
	add rdx, 64
	jmp .L1b73d5
.L1b741f:
	mov byte ptr [rdi], 0
	inc dword ptr [rip + data_request_count]
	mov ecx, dword ptr [rip + pending_name_request_count]
	cmp ecx, 32
	push 32
	pop rax
	cmovb eax, ecx
	xor edi, edi
	lea rdx, [rip + pending_name_requests]
	shl eax, 2
.L1b7443:
	cmp rax, rdi
	je .L1b7458
	mov r8d, dword ptr [rdi + rdx]
	add rdi, 4
	cmp r8d, esi
	jne .L1b7443
	xor eax, eax
	ret
.L1b7458:
	xor eax, eax
	cmp ecx, 31
	ja .L1b746a
	mov dword ptr [rdx + 4*rcx], esi
	inc ecx
	mov dword ptr [rip + pending_name_request_count], ecx
.L1b746a:
	ret
	.size request_item_display_name, . - request_item_display_name
.endif

// Checks whether any item of a group exists in the game.
.ifndef FROM_C_has_available_group_item
	.section .text.has_available_group_item,"ax",@progbits
	.globl has_available_group_item
	.type has_available_group_item,@function
has_available_group_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, qword ptr [rip + item_group_sizes]
	mov r12, qword ptr [rip + model_entry_table]
	mov r13, qword ptr [rip + item_group_start_offsets]
	mov r15d, edi
	xor ebx, ebx
.L1b7493:
	movzx eax, word ptr [r14 + 2*r15]
	cmp ebx, eax
	jae .L1b74ba
	movzx eax, word ptr [r13 + 2*r15]
	add rax, rbx
	mov edi, dword ptr [r12 + 8*rax]
	call is_model_available
	inc rbx
	test eax, eax
	je .L1b7493
	push 1
	pop rax
	jmp .L1b74bc
.L1b74ba:
	xor eax, eax
.L1b74bc:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size has_available_group_item, . - has_available_group_item
.endif

// Appends the text before a slash, or Other.
.ifndef FROM_C_append_category_name
	.section .text.append_category_name,"ax",@progbits
	.globl append_category_name
	.type append_category_name,@function
append_category_name:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	test rsi, rsi
	je .L1b74fe
	mov rdx, rsi
	push 47
	pop rsi
	mov rdi, rbx
	call copy_text_escaping_markup
	dec rbx
.L1b74ea:
	cmp byte ptr [rbx + 1], 0
	lea rbx, [rbx + 1]
	jne .L1b74ea
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L1b74fe:
	lea rdi, [rip + aOther]
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	add rsp, 8
	pop rbx
	pop rbp
	jmp append_string
	.size append_category_name, . - append_category_name
.endif

// Translates an entry name or title cases it.
.ifndef FROM_C_format_readable_name
	.section .text.format_readable_name,"ax",@progbits
	.globl format_readable_name
	.type format_readable_name,@function
format_readable_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	call get_entry_name
	mov rdi, rax
	mov r14, rax
	call translate_text
	cmp rax, r14
	jne .L1b7a9a
	push 1
	pop rax
.L1b7a3b:
	mov cl, byte ptr [r14 + rax - 1]
	test cl, cl
	je .L1b7a5c
	js .L1b7a57
	add cl, -97
	cmp cl, 26
	jb .L1b7a57
	cmp eax, 48
	lea rax, [rax + 1]
	jne .L1b7a3b
.L1b7a57:
	mov rax, r14
	jmp .L1b7a9a
.L1b7a5c:
	xor ecx, ecx
.L1b7a5e:
	sub rax, 1
	jb .L1b7a97
	test rcx, rcx
	je .L1b7a8c
	mov dl, byte ptr [r14 + rcx]
	lea esi, [rdx - 65]
	cmp sil, 25
	ja .L1b7a8f
	lea esi, [rcx - 1]
	movzx edi, dl
	or dl, 32
	cmp byte ptr [r14 + rsi], 32
	movzx edx, dl
	cmove edx, edi
	jmp .L1b7a8f
.L1b7a8c:
	mov dl, byte ptr [r14]
.L1b7a8f:
	mov byte ptr [rbx + rcx], dl
	inc rcx
	jmp .L1b7a5e
.L1b7a97:
	mov rax, rbx
.L1b7a9a:
	pop rbx
	pop r14
	pop rbp
	ret
	.size format_readable_name, . - format_readable_name
.endif

// Tests flag bit 1 of a dynamic list entry.
.ifndef FROM_C_has_entry_flag
	.section .text.has_entry_flag,"ax",@progbits
	.globl has_entry_flag
	.type has_entry_flag,@function
has_entry_flag:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_emote_count
	mov ecx, eax
	xor eax, eax
	cmp ebx, ecx
	jae .L1b7ace
	mov rax, qword ptr [rip + emote_table]
	movsxd rcx, ebx
	mov edx, 257
	shl rcx, 7
	bextr eax, dword ptr [rax + rcx + 88], edx
.L1b7ace:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size has_entry_flag, . - has_entry_flag
.endif

// Returns the name of a dynamic list entry.
.ifndef FROM_C_get_entry_name
	.section .text.get_entry_name,"ax",@progbits
	.globl get_entry_name
	.type get_entry_name,@function
get_entry_name:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_emote_count
	movsxd rcx, ebx
	mov rdx, rcx
	shl rdx, 7
	cmp ecx, eax
	mov rax, qword ptr [rip + emote_table]
	lea rcx, [rax + rdx + 40]
	lea rax, [rip + data_265828]
	cmovb rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_entry_name, . - get_entry_name
.endif

// Gets a row and adjusts its flags for favorites and hotkeys.
.ifndef FROM_C_get_menu_row
	.section .text.get_menu_row,"ax",@progbits
	.globl get_menu_row
	.type get_menu_row,@function
get_menu_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdx
	mov r15d, esi
	mov r14d, edi
	call get_page_row
	test eax, eax
	je .L1b89c2
	mov cl, byte ptr [rbx]
	movsxd r12, r14d
	cmp cl, 1
	ja .L1b8c92
	cmp dword ptr [rbx + 36], 0
	jne .L1b8c92
	lea eax, [r14 - 12]
	cmp eax, 19
	jbe .L1b89c9
	lea eax, [r14 - 38]
	cmp eax, 9
	jbe .L1b89ee
	lea eax, [r14 - 70]
	cmp eax, 2
	jb .L1b8a28
	cmp r14d, 8
	je .L1b8b97
	cmp r14d, 63
	je .L1b8a28
	cmp r14d, 74
	je .L1b8ba1
	cmp r14d, 85
	jne .L1b8a62
	cmp byte ptr [rbx + 2], 57
	jne .L1b8a7e
	movzx eax, byte ptr [rbx + 4]
	mov ecx, 2298814965
	mov edx, 3650076476
	cmp eax, 6
	cmove edx, ecx
	cmp eax, 2
	mov eax, 4215491435
	cmovne eax, edx
	jmp .L1b8c8f
.L1b89c2:
	xor eax, eax
	jmp .L1b8d3e
.L1b89c9:
	lea rcx, [rip + jpt_1B89D7]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov eax, dword ptr [rip + open_submenu_kind]
.L1b89df:
	cmp rax, 10
	ja .L1b8c8d
	jmp .L1b8c22
.L1b89ee:
	lea rcx, [rip + jpt_1B89FC]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	xor eax, eax
	cmp dword ptr [rip + vehicle_part_page_id], 0
	js .L1b8c8f
	mov ecx, dword ptr [rip + vehicle_part_page_id]
	cmp ecx, 7
	jg .L1b8c8f
	movsxd rax, dword ptr [rip + vehicle_part_page_id]
	jmp .L1b8b72
.L1b8a28:
	cmp byte ptr [rbx + 2], 53
	jne .L1b8a3d
	cmp dword ptr [rbx + 4], 5
	mov eax, 3650076476
	je .L1b8c8f
.L1b8a3d:
	cmp r14d, 70
	jne .L1b8a62
	mov eax, dword ptr [rip + menu_page_subgroup]
	test cl, cl
	sete cl
	cmp eax, 9
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L1b8a6d
	mov eax, eax
	jmp .L1b8c37
.L1b8a62:
	mov eax, r14d
	and eax, -2
	cmp eax, 70
	jne .L1b8a7e
.L1b8a6d:
	mov eax, dword ptr [rip + animation_list_category]
	cmp rax, 13
	jbe .L1b8a95
	jmp .L1b8c8d
.L1b8a7e:
	cmp byte ptr [rbx + 1], 70
	jne .L1b8bba
	mov eax, dword ptr [rbx + 4]
	cmp rax, 13
	ja .L1b8c2b
.L1b8a95:
	lea rcx, [rip + menu_pages_data_281d20]
	jmp .L1b8c3e
	cmp dword ptr [rip + dress_target_mode], 0
	setne al
	cmp r15d, 3
	setge cl
	and cl, al
	movzx eax, cl
	add eax, r15d
	jle .L1b8c43
	cmp eax, 3
	ja .L1b8c79
	mov eax, eax
	lea rcx, [rip + menu_pages_data_281cdc]
	mov eax, dword ptr [rcx + 4*rax - 4]
	jmp .L1b8c8f
	cmp byte ptr [rbx + 1], -42
	jne .L1b8c1f
	mov eax, dword ptr [rbx + 4]
	jmp .L1b89df
	test r15d, r15d
	je .L1b8b4b
	cmp r15d, 1
	jne .L1b8c4a
	mov eax, 4239529510
	jmp .L1b8c8f
	cmp r15d, 25
	jg .L1b8c8d
	movsxd rax, r15d
	lea rcx, [rip + menu_pages_data_281b90]
	jmp .L1b8c3e
	cmp r15d, 49
	jg .L1b8c8d
	movsxd rax, r15d
	lea rcx, [rip + menu_pages_data_281ac0]
	jmp .L1b8c3e
	test r15d, r15d
	je .L1b8c5c
	cmp r15d, 1
	jne .L1b8c63
.L1b8b4b:
	mov eax, 14630035
	jmp .L1b8c8f
	cmp byte ptr [rbx + 1], 43
	mov eax, 2721654448
	jne .L1b8c8f
	movsxd rax, dword ptr [rbx + 4]
	cmp rax, 7
	jg .L1b8c8d
.L1b8b72:
	lea rcx, [rip + menu_pages_data_245580]
	jmp .L1b8c3e
	cmp r15d, 14
	jg .L1b8c8d
	movsxd rax, r15d
	lea rcx, [rip + menu_pages_data_281c70]
	jmp .L1b8c3e
.L1b8b97:
	mov eax, 2763205968
	jmp .L1b8c8f
.L1b8ba1:
	cmp r15d, 25
	jg .L1b8c8d
	movsxd rax, r15d
	lea rcx, [rip + menu_pages_data_281c00]
	jmp .L1b8c3e
.L1b8bba:
	imul rax, r12, 24
	lea rcx, [rip + pointer_2381d0]
	cmp qword ptr [rax + rcx], 0
	je .L1b8c8d
	mov rcx, qword ptr [rbx + 8]
	xor eax, eax
	lea rdx, [rip + menu_pages_pointer_23d3d0]
	xor esi, esi
.L1b8bdf:
	cmp rsi, 88
	je .L1b8c8f
	mov r8, rsi
	xor r9d, r9d
	shl r8, 4
	lea rdi, [rdx + r8]
	mov r8, qword ptr [r8 + rdx]
.L1b8bfb:
	mov r10b, byte ptr [r8 + r9]
	mov r11b, byte ptr [rcx + r9]
	test r10b, r10b
	je .L1b8c12
	cmp r10b, r11b
	jne .L1b8c12
	inc r9
	jmp .L1b8bfb
.L1b8c12:
	inc rsi
	cmp r10b, r11b
	jne .L1b8bdf
	mov eax, dword ptr [rdi + 8]
	jmp .L1b8c8f
.L1b8c1f:
	push 7
	pop rax
.L1b8c22:
	lea rcx, [rip + menu_pages_data_281cb0]
	jmp .L1b8c3e
.L1b8c2b:
	add eax, 4293918720
	cmp eax, 8
	ja .L1b8c8d
	mov eax, eax
.L1b8c37:
	lea rcx, [rip + menu_pages_data_281cf0]
.L1b8c3e:
	mov eax, dword ptr [rcx + 4*rax]
	jmp .L1b8c8f
.L1b8c43:
	mov eax, 1795287611
	jmp .L1b8c8f
.L1b8c4a:
	cmp r15d, 27
	jg .L1b8c8d
	movsxd rax, r15d
	lea rcx, [rip + menu_pages_data_281c00]
	jmp .L1b8c73
.L1b8c5c:
	mov eax, 2721654448
	jmp .L1b8c8f
.L1b8c63:
	cmp r15d, 25
	jg .L1b8c8d
	movsxd rax, r15d
	lea rcx, [rip + menu_pages_data_281950]
.L1b8c73:
	mov eax, dword ptr [rcx + 4*rax - 8]
	jmp .L1b8c8f
.L1b8c79:
	cmp eax, 14
	ja .L1b8c8d
	mov eax, eax
	lea rcx, [rip + menu_pages_data_281cb0]
	mov eax, dword ptr [rcx + 4*rax - 16]
	jmp .L1b8c8f
.L1b8c8d:
	xor eax, eax
.L1b8c8f:
	mov dword ptr [rbx + 36], eax
.L1b8c92:
	lea eax, [r14 - 126]
	cmp eax, 2
	jb .L1b8ca1
	cmp r14d, 50
	jne .L1b8d0b
.L1b8ca1:
	mov rcx, qword ptr [rbx + 16]
	lea rdx, [rip + data_2ee658]
	push 2
	pop rax
	cmp rcx, rdx
	je .L1b8cc0
	lea rdx, [rip + menu_pages_data_2ee65c]
	cmp rcx, rdx
	jne .L1b8cd8
.L1b8cc0:
	mov edx, dword ptr [rcx]
	lea rsi, [rip + menu_pages_data_242670]
	cmp edx, 4
	cmovae edx, eax
	movsxd rdx, edx
	mov edx, dword ptr [rsi + 4*rdx]
	mov dword ptr [rbx + 36], edx
.L1b8cd8:
	cmp r14d, 50
	lea rsi, [rip + int_2caf90]
	setne dl
	cmp rcx, rsi
	setne cl
	or cl, dl
	jne .L1b8d0b
	mov ecx, dword ptr [rip + int_2caf90]
	cmp ecx, 4
	cmovb eax, ecx
	lea rcx, [rip + menu_pages_data_241390]
	cdqe
	mov eax, dword ptr [rcx + 4*rax]
	mov dword ptr [rbx + 36], eax
.L1b8d0b:
	call get_active_theme_id
	cmp eax, 52
	setne cl
	test r14d, r14d
	sete dl
	push 1
	pop rax
	or dl, cl
	jne .L1b8d3e
	cmp byte ptr [rbx], 1
	je .L1b8d3e
	imul rcx, r12, 24
	lea rdx, [rip + pointer_2381d0]
	cmp qword ptr [rcx + rdx], 0
	je .L1b8d47
.L1b8d3a:
	and dword ptr [rbx + 36], 0
.L1b8d3e:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L1b8d47:
	mov ecx, dword ptr [rbx + 36]
	cmp ecx, 2326320663
	je .L1b8d3e
	cmp ecx, 14630035
	je .L1b8d3e
	mov edx, r14d
	mov esi, ecx
	xor edx, 27
	xor esi, 3961557169
	or esi, edx
	je .L1b8d3e
	mov edx, r14d
	xor ecx, 2334953135
	xor edx, 233
	or ecx, edx
	sete cl
	cmp r14d, 210
	je .L1b8d3e
	test cl, cl
	je .L1b8d3a
	jmp .L1b8d3e
	.size get_menu_row, . - get_menu_row
.endif

// Returns the nth usable item of a group.
.ifndef FROM_C_get_group_item_id
	.section .text.get_group_item_id,"ax",@progbits
	.globl get_group_item_id
	.type get_group_item_id,@function
get_group_item_id:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp edi, 7
	setae al
	test esi, esi
	sets cl
	or cl, al
	push -1
	pop r15
	jne .L1b9a48
	mov r14d, edx
	mov ebx, esi
	cmp edi, 6
	jne .L1b9a06
	mov edi, r14d
	call build_available_item_list
	cmp ebx, eax
	jge .L1b9a48
	mov edi, r14d
	call build_available_item_list
	xor r15d, r15d
	cmp ebx, eax
	jae .L1b9a48
	xor eax, eax
	test r14d, r14d
	lea rcx, [rip + menu_pages_data_2f67c0]
	setne al
	imul rax, rax, 62
	add rcx, rax
	mov eax, ebx
	movzx r15d, byte ptr [rax + rcx]
	jmp .L1b9a48
.L1b9a06:
	mov eax, edi
	lea r13, [rip + menu_pages_data_27f570]
	xor r12d, r12d
	shl rax, 4
	add r13, rax
.L1b9a19:
	cmp r12, 16
	je .L1b9a44
	movzx r15d, byte ptr [r13 + r12]
	cmp r15d, 62
	je .L1b9a44
	mov edi, r15d
	mov esi, r14d
	call is_theme_allowed
	test eax, eax
	je .L1b9a3f
	sub ebx, 1
	jb .L1b9a48
.L1b9a3f:
	inc r12
	jmp .L1b9a19
.L1b9a44:
	push -1
	pop r15
.L1b9a48:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_group_item_id, . - get_group_item_id
.endif

// Returns the cache slot for a hash.
.ifndef FROM_C_get_name_cache_slot
	.section .text.get_name_cache_slot,"ax",@progbits
	.globl get_name_cache_slot
	.type get_name_cache_slot,@function
get_name_cache_slot:
	imul eax, edi, 2654435761
	shr eax, 23
	imul rax, rax, 48
	add rax, qword ptr [rip + long_2f6db8]
	ret
	.size get_name_cache_slot, . - get_name_cache_slot
.endif

// Unsure: removes one of six saved entries, shifts the rest and saves.
.ifndef FROM_C_remove_favourite_slot
	.section .text.remove_favourite_slot,"ax",@progbits
	.globl remove_favourite_slot
	.type remove_favourite_slot,@function
remove_favourite_slot:
	movsxd rcx, edi
	lea rax, [rip + favourite_slot_targets]
	lea rdx, [rip + favourite_slot_values]
.L1cd7ea:
	cmp rcx, 4
	jg .L1cd803
	mov esi, dword ptr [rax + 4*rcx + 4]
	mov dword ptr [rax + 4*rcx], esi
	mov esi, dword ptr [rdx + 4*rcx + 4]
	mov dword ptr [rdx + 4*rcx], esi
	inc rcx
	jmp .L1cd7ea
.L1cd803:
	and dword ptr [rip + int_2f6854], 0
	mov dword ptr [rip + int_2f6894], 10
	inc dword ptr [rip + game_native_call_count]
	push 4
	pop rdi
	jmp play_ui_sound
	.size remove_favourite_slot, . - remove_favourite_slot
.endif

// Removes an entry from a 48 long list and optionally appends it again.
.ifndef FROM_C_update_recent_list
	.section .text.update_recent_list,"ax",@progbits
	.globl update_recent_list
	.type update_recent_list,@function
update_recent_list:
.L1cdb8f:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, qword ptr [rip + recent_item_list]
	mov ebx, esi
	mov r14d, edi
	mov eax, dword ptr [r15 + 8]
	movsxd rcx, eax
	mov esi, ecx
	sar esi, 31
	andn edi, esi, ecx
	xor esi, esi
.L1cdbb8:
	cmp rdi, rsi
	je .L1cdbe6
	cmp dword ptr [r15 + 8*rsi + 12], r14d
	je .L1cdbc9
	inc rsi
	jmp .L1cdbb8
.L1cdbc9:
	dec rcx
	mov dword ptr [r15 + 8], ecx
.L1cdbd0:
	cmp rsi, rcx
	jge .L1cdbe4
	mov rax, qword ptr [r15 + 8*rsi + 20]
	mov qword ptr [r15 + 8*rsi + 12], rax
	inc rsi
	jmp .L1cdbd0
.L1cdbe4:
	mov eax, ecx
.L1cdbe6:
	test edx, edx
	je .L1cdc10
	cmp eax, 48
	jne .L1cdc00
	mov edi, dword ptr [r15 + 12]
	xor esi, esi
	xor edx, edx
	call .L1cdb8f
	mov eax, dword ptr [r15 + 8]
.L1cdc00:
	cdqe
	mov dword ptr [r15 + 8*rax + 12], r14d
	mov dword ptr [r15 + 8*rax + 16], ebx
	inc dword ptr [r15 + 8]
.L1cdc10:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size update_recent_list, . - update_recent_list
.endif

// Says whether a page number is a normal page whose rows can be listed.
.ifndef FROM_C_does_page_have_static_rows
	.section .text.does_page_have_static_rows,"ax",@progbits
	.globl does_page_have_static_rows
	.type does_page_have_static_rows,@function
does_page_have_static_rows:
	push 1
	pop rax
	mov ecx, edi
	cmp edi, 191
	jne .L1fe3f4
.L1fe3c9:
	lea edx, [rdi - 52]
	cmp edx, 8
	setb dl
	cmp edi, 193
	sete sil
	cmp edi, 224
	sete r8b
	cmp edi, 55
	je .L1fe418
	or sil, r8b
	or sil, dl
	je .L1fe418
.L1fe3f3:
	ret
.L1fe3f4:
	imul rdx, rcx, 24
	lea rsi, [rip + pointer_2381d0]
	cmp qword ptr [rdx + rsi], 0
	jne .L1fe3f3
	lea edx, [rdi - 52]
	cmp edx, 2
	jb .L1fe3f3
	cmp edi, 224
	jne .L1fe3c9
	jmp .L1fe3f3
.L1fe418:
	imul rcx, rcx, 24
	lea rdx, [rip + pointer_2381d0]
	xor eax, eax
	cmp dword ptr [rcx + rdx + 8], 0
	setg al
	ret
	.size does_page_have_static_rows, . - does_page_have_static_rows
.endif

// Says whether a page number is one of a small set from 36 to 42.
.ifndef FROM_C_is_special_page_number
	.section .text.is_special_page_number,"ax",@progbits
	.globl is_special_page_number
	.type is_special_page_number,@function
is_special_page_number:
	lea ecx, [rdi - 36]
	mov dl, 71
	cmp ecx, 7
	setb al
	shr dl, cl
	and dl, al
	cmp edi, 40
	sete al
	or al, dl
	movzx eax, al
	ret
	.size is_special_page_number, . - is_special_page_number
.endif
