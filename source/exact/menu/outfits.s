// The exact code of menu/outfits.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Saves and puts back each character's clothes and head, with fallbacks.
.ifndef FROM_C_keep_stored_character_look
	.section .text.keep_stored_character_look,"ax",@progbits
	.globl keep_stored_character_look
	.type keep_stored_character_look,@function
keep_stored_character_look:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 312
	movabs r14, 627065227504
	mov eax, dword ptr [r14 + 1344]
	cmp eax, dword ptr [rip + outfits_int_2e2644]
	je .L4b8df
	mov esi, dword ptr [r14 + 1344]
	lea rdi, [rip + aStoredLookAWri]
	xor eax, eax
	mov dword ptr [rip + outfits_int_2e2644], esi
	call write_log_line
.L4b8df:
	test dword ptr [rip + game_blocking_state_flags], 5
	je .L4b955
	mov rdx, qword ptr [rip + saved_item_sets]
	lea rax, [rip + outfits_data_2e2658]
	lea rcx, [rip + character_swap_records]
	xor esi, esi
	lea rdi, [rip + data_2440e0]
	xor r8d, r8d
.L4b90c:
	cmp r8, 8
	je .L4c1d3
	test dword ptr [rip + game_blocking_state_flags], 4
	je .L4c1d3
	and qword ptr [rax - 8], 0
	and dword ptr [rax], 0
	and dword ptr [rdx], 0
	cmp dword ptr [rcx], esi
	je .L4b93d
	mov r9d, dword ptr [r8 + rdi]
	mov dword ptr [r14 + r8], r9d
.L4b93d:
	add rax, 12
	add rdx, 2044
	add rcx, 152
	add r8, 4
	jmp .L4b90c
.L4b955:
	mov eax, dword ptr [r14]
	or eax, dword ptr [r14 + 4]
	jne .L4b96b
	call is_character_change_running
	test eax, eax
	je .L4c1c3
.L4b96b:
	lea r12, [rbp - 240]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 80]
	vmovaps xmmword ptr [r12 + 16], xmm0
	vxorps xmm0, xmm0, xmm0
	mov rdi, r12
	vmovups ymmword ptr [rbp - 320], ymm0
	vzeroupper
	call get_player_position
	test eax, eax
	jne .L4b9a8
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 240], xmm0
.L4b9a8:
	lea rbx, [rbp - 320]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	lea r15, [rbp - 224]
	mov rcx, rbx
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [rbx]
	vmovaps xmmword ptr [r15], xmm0
	push 4
	pop r13
	xor ebx, ebx
.L4b9d6:
	cmp rbx, 2
	je .L4c1d3
	mov edi, ebx
	mov rsi, r12
	call get_ped_body_state
	mov qword ptr [rbp - 48], rbx
	mov dword ptr [rbp - 104], eax
	test eax, eax
	je .L4ba06
	mov rdx, r12
	cmp eax, 1
	je .L4ba49
	xor esi, esi
	xor edi, edi
	mov rdx, r12
	jmp .L4ba75
.L4ba06:
	mov edi, ebx
	lea rbx, [rbp - 224]
	mov rsi, rbx
	call get_ped_body_state
	mov rdx, rbx
	mov rbx, qword ptr [rbp - 48]
	cmp eax, 1
	je .L4ba49
	test eax, eax
	jne .L4ba6a
	imul rax, rbx, 152
	lea rcx, [rip + character_swap_records]
	xor esi, esi
	mov dil, 1
	lea rdx, [rbp - 224]
	cmp dword ptr [rax + rcx], 0
	jne .L4ba75
	jmp .L4ba83
.L4ba49:
	imul rax, rbx, 12
	lea rcx, [rip + item_retry_records]
	mov sil, 1
	cmp byte ptr [rax + rcx + 1], 0
	je .L4ba63
	mov dil, 1
	jmp .L4ba75
.L4ba63:
	xor eax, eax
	mov dil, 1
	jmp .L4ba7f
.L4ba6a:
	xor esi, esi
	xor edi, edi
	lea rdx, [rbp - 224]
.L4ba75:
	lea rax, [rip + data_2440e0]
	mov eax, dword ptr [rax + 4*rbx]
.L4ba7f:
	mov dword ptr [r14 + 4*rbx], eax
.L4ba83:
	mov qword ptr [rbp - 88], rdx
	test dword ptr [rip + player_state_flags], 16
	jne .L4bd2e
	mov rbx, qword ptr [rbp - 48]
	mov dword ptr [rbp - 200], edi
	mov dword ptr [rbp - 56], esi
	mov esi, 1035335258
	mov edi, ebx
	call find_ped_appearance_record
	mov rdi, rax
	lea rsi, [rbp - 256]
	mov qword ptr [rbp - 112], rax
	call get_request_item_array
	movsxd r8, dword ptr [rbp - 256]
	mov r15, rax
	mov qword ptr [rbp - 96], r13
	mov qword ptr [rbp - 64], r8
	test r8, r8
	je .L4bb11
	mov rsi, qword ptr [rip + saved_item_sets]
	imul rax, rbx, 2044
	cmp r8d, dword ptr [rsi + rax]
	jne .L4bb11
	add rsi, rax
	lea rdx, [8*r8]
	mov rdi, r15
	add rsi, 4
	call memcmp
	mov r8, qword ptr [rbp - 64]
	test eax, eax
	sete dil
	jmp .L4bb13
.L4bb11:
	xor edi, edi
.L4bb13:
	mov esi, dword ptr [rbp - 56]
	mov eax, esi
	or al, dil
	jne .L4bc3b
	cmp dword ptr [r14 + 4*rbx], 0
	je .L4bc3b
	imul rax, rbx, 2044
	mov r13, qword ptr [rip + saved_item_sets]
	mov qword ptr [rbp - 328], rax
	mov eax, dword ptr [r13 + rax]
	mov dword ptr [rbp - 248], eax
	test eax, eax
	je .L4bc3b
	xor r14d, r14d
	test r8d, r8d
	je .L4bbc6
	mov ecx, dword ptr [rbp - 248]
	add r13, qword ptr [rbp - 96]
	xor r12d, r12d
	mov dword ptr [rbp - 252], edi
	mov eax, ecx
	sar eax, 31
	andn ebx, eax, ecx
.L4bb79:
	cmp rbx, r12
	je .L4bb9a
	mov edx, dword ptr [r13 + 8*r12]
	mov rdi, r15
	mov esi, r8d
	call do_pairs_contain_item
	mov r8, qword ptr [rbp - 64]
	add r14d, eax
	inc r12
	jmp .L4bb79
.L4bb9a:
	mov esi, dword ptr [rbp - 56]
	mov edi, dword ptr [rbp - 252]
	add r14d, r14d
	cmp r14d, dword ptr [rbp - 248]
	jge .L4bbd6
	mov rbx, qword ptr [rbp - 48]
	xor r14d, r14d
	lea r9, [rip + aTheStoryHadWri]
	lea r12, [rbp - 240]
	jmp .L4bbcd
.L4bbc6:
	lea r9, [rip + aTheStoryHadWri]
.L4bbcd:
	lea rdx, [rip + item_retry_records]
	jmp .L4bc14
.L4bbd6:
	mov rbx, qword ptr [rbp - 48]
	lea rdx, [rip + item_retry_records]
	mov ecx, dword ptr [rip + menu_frame_counter]
	lea r12, [rbp - 240]
	imul rax, rbx, 12
	sub ecx, dword ptr [rax + rdx + 8]
	cmp ecx, 299
	ja .L4bc0a
	add rax, rdx
	mov r14b, byte ptr [rax + 2]
	inc r14b
	jmp .L4bc0d
.L4bc0a:
	xor r14d, r14d
.L4bc0d:
	lea r9, [rip + aAScriptHadChan]
.L4bc14:
	imul rax, rbx, 12
	mov byte ptr [rax + rdx + 2], r14b
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + rdx + 8], ecx
	cmp r14b, 2
	movabs r14, 627065227504
	jbe .L4bd41
.L4bc3b:
	cmp qword ptr [rbp - 112], 0
	je .L4bd22
	mov r13, qword ptr [rbp - 96]
	test r8d, r8d
	sete al
	test byte ptr [rbp - 200], al
	jne .L4bd2e
	test dil, dil
	jne .L4bcd7
	mov ebx, esi
	movzx ecx, sil
	mov rsi, r15
	mov edx, r8d
	mov rdi, qword ptr [rbp - 48]
	xor bl, 1
	mov dword ptr [rbp - 112], ecx
	call does_outfit_cover_body
	test eax, eax
	setns cl
	or cl, bl
	jne .L4bc96
	mov rdi, qword ptr [rbp - 88]
	call get_entity_from_handle
	mov rdi, rax
	call get_ped_head_item
.L4bc96:
	test eax, eax
	je .L4bd8a
	imul rax, qword ptr [rbp - 48], 2044
	mov rcx, qword ptr [rip + saved_item_sets]
	mov r12, qword ptr [rbp - 64]
	mov rsi, r15
	mov rdx, r12
	shl rdx, 3
	lea rbx, [rcx + rax + 4]
	mov rdi, rbx
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x6e,0x43,0xfb,0xff
.else
	.byte 0x67,0xe8,0x37,0x42,0xfb,0xff
.endif
	mov esi, dword ptr [rbp - 56]
	mov dword ptr [rbx - 4], r12d
	lea r12, [rbp - 240]
.L4bcd7:
	imul rbx, qword ptr [rbp - 48], 12
	lea rax, [rip + item_retry_records]
	and dword ptr [rbx + rax + 4], 0
	cmp byte ptr [rbx + rax + 1], 0
	sete al
	xor sil, 1
	or sil, al
	jne .L4bd2e
	mov rdi, qword ptr [rbp - 88]
	lea rax, [rip + item_retry_records]
	add rbx, rax
	call get_entity_from_handle
	mov rdi, rax
	call get_ped_head_item
	test eax, eax
	je .L4bfea
	mov byte ptr [rbx + 1], 0
	jmp .L4bd2e
.L4bd22:
	mov dword ptr [r14 + 4*rbx], 0
	mov r13, qword ptr [rbp - 96]
.L4bd2e:
	mov rbx, qword ptr [rbp - 48]
	add r13, 2044
	inc rbx
	jmp .L4b9d6
.L4bd41:
	mov rsi, qword ptr [rbp - 112]
	mov edi, ebx
	mov r15, r9
	call apply_saved_items_to_ped
	mov r13, qword ptr [rbp - 96]
	test eax, eax
	je .L4bd2e
	imul rsi, qword ptr [rbp - 48], 6
	mov rdi, qword ptr [rip + saved_item_sets]
	mov rcx, qword ptr [rbp - 328]
	lea rax, [rip + aLucia_1]
	mov edx, dword ptr [rdi + rcx]
	lea rdi, [rip + aStoredLookSSPu]
	mov rcx, r15
.L4bd7e:
	add rsi, rax
	xor eax, eax
	call write_log_line
	jmp .L4bd2e
.L4bd8a:
	imul r15, qword ptr [rbp - 48], 12
	lea rcx, [rip + item_retry_records]
	mov eax, dword ptr [r15 + rcx + 4]
	test eax, eax
	jne .L4bda8
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
.L4bda8:
	add r15, rcx
	mov dword ptr [r15 + 4], eax
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 45
	mov ecx, dword ptr [rbp - 56]
	jl .L4bd2e
	cmp byte ptr [r15], 3
	ja .L4bd2e
	cmp dword ptr [rip + is_redress_pending], 0
	jne .L4bd2e
	cmp dword ptr [rip + data_2d152c], 0
	jne .L4bd2e
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L4bd2e
	cmp dword ptr [rip + model_change_stage], 0
	jne .L4bd2e
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L4bd2e
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .L4bd2e
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .L4bd2e
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	jne .L4bd2e
	mov eax, dword ptr [rip + outfit_request_countdown]
	or eax, dword ptr [rip + outfit_apply_stage]
	jne .L4bd2e
	cmp dword ptr [rip + menu_command_code], 0
	jne .L4bd2e
	test cl, cl
	je .L4bebb
	mov rdi, qword ptr [rbp - 88]
	call get_entity_from_handle
	mov rdi, rax
	call get_ped_head_item
	test eax, eax
	je .L4bebb
	mov rbx, qword ptr [rbp - 48]
	mov dword ptr [r14 + 4*rbx], 0
	mov edi, ebx
	mov rsi, qword ptr [rbp - 88]
	call apply_body_type_request
	mov edi, ebx
	mov esi, 1035335258
	call find_ped_appearance_record
	mov rdi, rax
	lea rsi, [rbp - 124]
	call get_request_item_array
	mov edx, dword ptr [rbp - 124]
	mov edi, ebx
	mov rsi, rax
	push 1
	pop rcx
	call does_outfit_cover_body
	lea rbx, [rip + aWhatIsWorn]
	test eax, eax
	jne .L4c197
.L4bebb:
	mov r14, qword ptr [rbp - 48]
	mov rax, qword ptr [rip + saved_item_sets]
	imul rcx, r14, 2044
	mov edi, r14d
	lea rsi, [rax + rcx + 4]
	mov qword ptr [rbp - 56], rcx
	mov ecx, dword ptr [rbp - 112]
	mov edx, dword ptr [rsi - 4]
	call does_outfit_cover_body
	lea rbx, [rip + aTheLastGoodLoo]
	test eax, eax
	jne .L4c168
	mov edi, r14d
	mov esi, 332131669
	call find_ped_appearance_record
	mov edx, dword ptr [rbp - 112]
	mov edi, r14d
	mov rsi, rax
	call filter_usable_outfit_items
	lea rbx, [rip + aTheSecondLook]
	test eax, eax
	jne .L4c168
	vmovups ymm0, ymmword ptr [rip + outfits_block_244b80]
	lea rax, [rip + data_2440e0]
	and dword ptr [rbp - 260], 0
	lea rsi, [rbp - 288]
	mov edi, NATIVE_GET_DEFAULT_OUTFIT_COLLECTION_FOR_PERSCHAR
	mov eax, dword ptr [rax + 4*r14]
	mov qword ptr [rbp - 288], rax
	lea rax, [rbp - 260]
	mov qword ptr [rbp - 280], 1035335258
	mov qword ptr [rbp - 272], rax
	vmovups ymmword ptr [rbp - 192], ymm0
	push 3
	pop rdx
	lea rcx, [rbp - 192]
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rbp - 192]
	movzx esi, ax
	cmp rsi, 191
	ja .L4c0db
	mov edx, dword ptr [rbp - 112]
	shl esi, 7
	mov rdi, qword ptr [rbp - 48]
	add rsi, GAME_B506570
	call filter_usable_outfit_items
	mov r14d, eax
	mov eax, dword ptr [rbp - 192]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	lea rsi, [rbp - 288]
	mov qword ptr [rbp - 288], rax
	push 1
	pop rdx
	lea rcx, [rbp - 192]
	call call_native_guarded
	lea rbx, [rip + aTheGameSDefaul]
	test r14d, r14d
	je .L4c0ff
	jmp .L4c164
.L4bfea:
	cmp dword ptr [rbp - 104], 0
	mov rsi, qword ptr [rbp - 64]
	je .L4bd2e
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rbx + 8]
	cmp eax, 61
	jb .L4bd2e
	cmp dword ptr [rip + is_redress_pending], 0
	jne .L4bd2e
	cmp dword ptr [rip + data_2d152c], 0
	jne .L4bd2e
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L4bd2e
	cmp dword ptr [rip + model_change_stage], 0
	jne .L4bd2e
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L4bd2e
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .L4bd2e
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .L4bd2e
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	jne .L4bd2e
	mov eax, dword ptr [rip + outfit_request_countdown]
	or eax, dword ptr [rip + outfit_apply_stage]
	jne .L4bd2e
	cmp dword ptr [rip + menu_command_code], 0
	jne .L4bd2e
	imul rcx, qword ptr [rbp - 48], 2044
	mov rax, qword ptr [rip + saved_item_sets]
	lea rdi, [rax + rcx + 4]
	push 2
	pop rdx
	xor ecx, ecx
	push 1
	pop r8
	call load_outfit_items
	test eax, eax
	je .L4bd2e
	mov al, byte ptr [rbx + 1]
	mov rdi, r12
	inc al
	and al, 3
	mov byte ptr [rbx + 1], al
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rbx + 8], eax
	call redress_ped_from_records
	jmp .L4bd2e
.L4c0db:
	mov eax, eax
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	lea rsi, [rbp - 288]
	mov qword ptr [rbp - 288], rax
	push 1
	pop rdx
	lea rcx, [rbp - 192]
	call call_native_guarded
.L4c0ff:
	mov rbx, qword ptr [rbp - 48]
	mov esi, 1035335258
	mov edi, ebx
	call find_ped_appearance_record
	mov edx, dword ptr [rbp - 112]
	mov edi, ebx
	mov rsi, rax
	call filter_usable_outfit_items
	mov rax, qword ptr [rip + saved_item_sets]
	mov rdi, qword ptr [rbp - 56]
	mov esi, 254
	mov edx, dword ptr [rax + rdi]
	lea rcx, [rax + rdi]
	cmp edx, 255
	cmove edx, esi
	lea rsi, [rip + outfits_data_243788]
	mov esi, dword ptr [rsi + 4*rbx]
	movsxd rdx, edx
	lea rbx, [rip + aTheRestAndTheO]
	lea r8d, [rdx + 1]
	mov dword ptr [rcx + 8*rdx + 4], esi
	mov dword ptr [rax + rdi], r8d
	mov dword ptr [rcx + 8*rdx + 8], 1155669136
.L4c164:
	mov r14, qword ptr [rbp - 48]
.L4c168:
	mov edi, r14d
	mov esi, 1035335258
	call find_ped_appearance_record
	mov edi, r14d
	mov rsi, rax
	call apply_saved_items_to_ped
	test eax, eax
	lea rcx, [rip + aNothingItCould]
	movabs r14, 627065227504
	cmove rbx, rcx
.L4c197:
	imul rsi, qword ptr [rbp - 48], 6
	inc byte ptr [r15]
	mov byte ptr [r15 + 1], 1
	and qword ptr [r15 + 4], 0
	lea rax, [rip + aLucia_1]
	mov rdx, qword ptr [rbp - 64]
	lea rdi, [rip + aStoredLookSSHa]
	mov rcx, rbx
	jmp .L4bd7e
.L4c1c3:
	test dword ptr [rip + menu_frame_counter], 15
	je .L4b96b
.L4c1d3:
	call get_loader_file_channel
	cmp byte ptr [rip + outfits_byte_2e2670], 0
	je .L4c220
	mov ecx, dword ptr [rip + outfit_file_request]
	test ecx, ecx
	je .L4c2e1
	test rax, rax
	je .L4c27a
	mov ecx, dword ptr [rax + 12]
	cmp ecx, dword ptr [rax + 8]
	jne .L4c261
	cmp dword ptr [rip + outfit_file_request], 1
	mov ecx, dword ptr [rax + 32]
	jne .L4c2b9
	test ecx, ecx
	je .L4d949
	push -1
	pop rdi
	jmp .L4d94c
.L4c220:
	mov byte ptr [rip + outfits_byte_2e2670], 1
	test rax, rax
	je .L4c23e
	push 1
	pop rsi
	mov rdi, rax
	xor edx, edx
	call post_outfit_file_request
	jmp .L4c2e1
.L4c23e:
	call get_old_loader_block
	test rax, rax
	je .L4c298
	lea rdi, [rip + aLoaderUpdateNe]
	call translate_text
	mov rdi, rax
	call set_outfit_status_text
	jmp .L4c2e1
.L4c261:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + int_2e2674]
	cmp eax, 301
	jl .L4c2e1
	mov ecx, dword ptr [rip + outfit_file_request]
.L4c27a:
	cmp ecx, 1
	jne .L4c28f
	mov rdi, qword ptr [rip + outfit_config_data]
	mov ecx, 768
	xor eax, eax
	rep stosd dword ptr es:[rdi], eax
.L4c28f:
	lea rdi, [rip + aHelperNotAnswe]
	jmp .L4c2cd
.L4c298:
	mov rsi, qword ptr [rip + outfit_config_data]
	lea rdi, [rip + aDataLeonidaCon]
	mov edx, 16384
	call read_file_into_buffer
	mov edi, eax
	call load_outfit_presets_data
	jmp .L4c2e1
.L4c2b9:
	test ecx, ecx
	lea rax, [rip + data_259566]
	lea rdi, [rip + aWriteError]
	cmove rdi, rax
.L4c2cd:
	call translate_text
	mov rdi, rax
	call set_outfit_status_text
.L4c2da:
	and dword ptr [rip + outfit_file_request], 0
.L4c2e1:
	movsxd rax, dword ptr [rip + selected_outfit_slot]
	lea ecx, [rax - 31]
	cmp ecx, -30
	jb .L4c3aa
	mov rdx, qword ptr [rip + outfit_config_data]
	dec rax
	mov rdi, rax
	mov r12d, eax
	shl rdi, 4
	mov esi, dword ptr [rdx + 8]
	movzx ecx, word ptr [rdx + rdi + 26]
	lea r14, [rdx + 16]
	shl esi, 8
	add ecx, esi
	imul rsi, r12, 24
	xor ecx, dword ptr [rdx + rdi + 16]
	lea rbx, [rdx + rsi + 2352]
	mov rdx, rbx
.L4c32c:
	movzx esi, byte ptr [rdx]
	test esi, esi
	je .L4c33d
	imul ecx, ecx, 31
	inc rdx
	add ecx, esi
	jmp .L4c32c
.L4c33d:
	cmp eax, dword ptr [rip + applied_outfit_slot_index]
	jne .L4c34d
	cmp ecx, dword ptr [rip + outfit_status_text_size]
	je .L4c3aa
.L4c34d:
	mov dword ptr [rip + applied_outfit_slot_index], eax
	mov dword ptr [rip + outfit_status_text_size], ecx
	shl r12, 4
	cmp word ptr [r14 + r12 + 10], 0
	je .L4c382
	add r14, r12
	mov rdi, qword ptr [r14]
	call is_model_allowed
	test eax, eax
	je .L4cafe
	lea rdi, [rip + aModelUnavailab]
	jmp .L4c389
.L4c382:
	lea rdi, [rip + data_246c27]
.L4c389:
	call translate_text
	lea rdi, [rip + outfit_status_markup]
	lea rsi, [rip + outfits_data_2e270c]
.L4c39c:
	mov rdx, rax
.L4c39f:
	call copy_utf8_string
	inc dword ptr [rip + game_native_call_count]
.L4c3aa:
	cmp dword ptr [rip + outfit_file_request], 0
	movabs rbx, 627065227504
	jne .L4c3cf
	mov eax, dword ptr [rip + outfit_request_countdown]
	or eax, dword ptr [rip + menu_command_code]
	je .L4c51a
.L4c3cf:
	cmp byte ptr [rip + outfits_byte_2e2868], 0
	jne .L4c5b2
	mov byte ptr [rip + outfits_byte_2e2868], 1
	call get_swapped_model_name
	mov qword ptr [rbp - 48], rax
	mov rax, qword ptr [rbx - 32]
	shr rax, 32
	cmp eax, 827348819
	jne .L4c45d
	mov rcx, qword ptr [rbx - 24]
	mov rdx, qword ptr [rip + local_player_slot_table]
	xor eax, eax
	movabs r8, 6005323603703234560
	cmp rcx, qword ptr [rdx + 12]
	mov rcx, qword ptr [rbx - 8]
	movabs rdx, 1095216660480
	sete al
	shl rcx, 32
	xor esi, esi
	and rcx, rdx
	mov rdx, qword ptr [rbx - 32]
	mov rdi, qword ptr [rbx - 16]
	shl eax, 4
	mov qword ptr [rbx - 8], rsi
	mov qword ptr [rbx - 16], rsi
	mov qword ptr [rbx - 24], rsi
	mov qword ptr [rbx - 32], rsi
	mov edx, edx
	or rdx, rcx
	or r8, rdx
	mov qword ptr [rbx + rax - 32], r8
	mov qword ptr [rbx + rax - 24], rdi
.L4c45d:
	add rbx, -32
	xor r14d, r14d
	xor eax, eax
.L4c466:
	cmp r14, 24
	je .L4c4fd
	mov rcx, qword ptr [rbx]
	shr rcx, 40
	cmp ecx, 5461810
	jne .L4c4f0
	mov rdi, qword ptr [rbx + 8]
	call find_item_table_value
	mov rcx, qword ptr [rip + local_player_slot_table]
	mov r15, qword ptr [rcx + r14]
	mov r12, qword ptr [rbx + 8]
	mov r13, qword ptr [rbx]
	test rax, rax
	je .L4c4ad
	mov edi, dword ptr [rax]
	xor esi, esi
	call get_table_object_by_index
	mov rcx, rax
	jmp .L4c4af
.L4c4ad:
	xor ecx, ecx
.L4c4af:
	mov rdi, r15
	mov rsi, r12
	mov edx, r13d
	call restore_soft_swap_model_map
	movabs rax, 1095216660480
	test qword ptr [rbx], rax
	je .L4c4e4
	mov rax, qword ptr [rbx]
	lea rdi, [rip + aSoftSwapUndoDV]
	shr rax, 32
	movzx esi, al
	xor eax, eax
	call write_log_line
.L4c4e4:
	xor eax, eax
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx], rax
	push 1
	pop rax
.L4c4f0:
	add rbx, 16
	add r14, 12
	jmp .L4c466
.L4c4fd:
	test eax, eax
	je .L4c553
	lea rdi, [rip + aOffEarlierSwap]
	call translate_text
	mov rdi, rax
	call set_soft_swap_status
	jmp .L4c5b2
.L4c51a:
	mov edx, dword ptr [rip + selected_menu_row]
	mov ecx, dword ptr [rip + menu_page_number]
	cmp ecx, 62
	mov eax, edx
	sete sil
	cmp edx, 19
	setb dil
	and dil, sil
	cmp dil, 1
	jne .L4cabc
	imul rcx, rax, 48
	lea rax, [rip + outfits_data_222d00]
	jmp .L4cb53
.L4c553:
	mov rbx, qword ptr [rbp - 48]
	test rbx, rbx
	je .L4c5b2
	lea rdi, [rip + aOffViPatch]
	call translate_text
	lea r14, [rip + soft_swap_status_size]
	lea rdi, [rip + soft_swap_status_text]
	mov rdx, rax
	mov rsi, r14
	call copy_utf8_string
	mov rdi, rax
	mov rsi, r14
	mov rdx, rbx
	call copy_utf8_string
	lea rdi, [rip + aReplacesLucia]
	mov rbx, rax
	call translate_text
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	call copy_utf8_string
	inc dword ptr [rip + game_native_call_count]
.L4c5b2:
	push -1
	pop r13
	lea r15, [rip + character_swap_records]
	lea rbx, [rip + aSoftSwapMenuRe]
	xor r14d, r14d
.L4c5c7:
	cmp r14, 2
	je .L4c5fa
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L4c5fa
	cmp dword ptr [r15], 0
	je .L4c5ee
	mov rdi, rbx
	xor eax, eax
	call write_log_line
	mov edi, r14d
	call undo_soft_character_swap
.L4c5ee:
	inc r14
	add r15, 152
	jmp .L4c5c7
.L4c5fa:
	xor ebx, ebx
.L4c5fc:
	cmp ebx, 2
	je .L4c619
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L4c619
	mov dword ptr [rip + active_outfit_base_slot], ebx
	call release_outfit_base
	inc ebx
	jmp .L4c5fc
.L4c619:
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L4c6c6
	xor ebx, ebx
	xor r14d, r14d
.L4c62b:
	cmp r14, 256
	je .L4c666
	mov rax, qword ptr [rip + appearance_pack_table]
	mov rdi, qword ptr [rax + r14 + 8]
	test rdi, rdi
	je .L4c660
	xor esi, esi
	call request_model_asset
	mov rax, qword ptr [rip + appearance_pack_table]
	inc ebx
	and qword ptr [rax + r14 + 8], 0
	and dword ptr [rax + r14], 0
.L4c660:
	add r14, 16
	jmp .L4c62b
.L4c666:
	lea r14, [rip + data_2dfc20]
	xor r15d, r15d
.L4c670:
	cmp r15, 2
	je .L4c6a4
	xor r12d, r12d
.L4c679:
	cmp r12, 12
	je .L4c69b
	mov rdi, qword ptr [r14 + 8*r12]
	test rdi, rdi
	je .L4c696
	xor esi, esi
	call request_model_asset
	and qword ptr [r14 + 8*r12], 0
	inc ebx
.L4c696:
	inc r12
	jmp .L4c679
.L4c69b:
	inc r15
	add r14, 96
	jmp .L4c670
.L4c6a4:
	test ebx, ebx
	je .L4c6b8
	lea rdi, [rip + aItemLoadDHeldO]
	mov esi, ebx
	xor eax, eax
	call write_log_line
.L4c6b8:
	mov rdi, qword ptr [rip + outfit_load_work_area]
	push 112
	pop rcx
	xor eax, eax
	rep stosd dword ptr es:[rdi], eax
.L4c6c6:
	mov r14, qword ptr [rip + pending_outfit_item]
	and dword ptr [rip + active_outfit_base_slot], 0
	mov qword ptr [rbp - 320], r14
	test r14, r14
	jne .L4c6ea
	cmp qword ptr [rip + selected_preview_item], 0
	je .L4c72e
.L4c6ea:
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L4c70c
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .L4c70c
	push 16
	pop rdi
	call take_button_press
	test eax, eax
	je .L4ccf9
.L4c70c:
	mov qword ptr [rip + selected_preview_item], 0
.L4c717:
	test r14, r14
	je .L4c726
	mov rdi, r14
	xor esi, esi
	call request_model_asset
.L4c726:
	and qword ptr [rip + pending_outfit_item], 0
.L4c72e:
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 124]
	call get_player_position
	test eax, eax
	je .L4c82d
	mov rax, qword ptr [rbp - 80]
	cmp rax, qword ptr [rip + outfits_long_2e28a0]
	jne .L4c7d9
	mov rcx, qword ptr [rbp - 72]
	cmp rcx, qword ptr [rip + outfits_long_2e28a8]
	jne .L4c7d9
	cmp dword ptr [rip + outfits_int_2e28b4], 0
	movabs r14, 627065227504
	je .L4caf2
	mov eax, dword ptr [rip + soft_swap_status_size]
	test eax, eax
	js .L4cd87
	test dword ptr [rip + menu_frame_counter], 3
	jne .L4c879
	imul rdx, rax, 28
	lea rcx, [rip + data_26f930]
	add rcx, rdx
	lea rdx, [rip + outfit_missing_part_bits]
.L4c7ab:
	cmp eax, 110
	jg .L4caf2
	mov esi, eax
	mov edi, eax
	shr esi, 3
	and edi, 7
	movzx esi, byte ptr [rsi + rdx]
	bt esi, edi
	jb .L4d9ba
	inc eax
	add rcx, 28
	mov dword ptr [rip + soft_swap_status_size], eax
	jmp .L4c7ab
.L4c7d9:
	cmp dword ptr [rip + outfits_int_2e28b4], 0
	movabs r14, 627065227504
	je .L4c849
	cmp rax, qword ptr [rip + previous_player_ped_handle]
	jne .L4c849
	mov rcx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rip + data_2d1610]
	xor esi, esi
	mov qword ptr [rip + outfits_long_2e28a0], rax
	cmp rcx, rdx
	mov qword ptr [rip + outfits_long_2e28a8], rcx
	setne sil
	and dword ptr [rip + outfit_part_check_index], 0
	neg esi
	mov dword ptr [rip + soft_swap_status_size], esi
	cmp rcx, rdx
	jne .L4c869
	jmp .L4c879
.L4c82d:
	test dword ptr [rip + game_blocking_state_flags], 5
	je .L4ca4e
	xor edi, edi
	call soft_swap_character
	jmp .L4ca4e
.L4c849:
	mov rcx, qword ptr [rbp - 72]
	and dword ptr [rip + outfit_part_check_index], 0
	or dword ptr [rip + soft_swap_status_size], -1
	mov qword ptr [rip + outfits_long_2e28a0], rax
	mov qword ptr [rip + outfits_long_2e28a8], rcx
.L4c869:
	and qword ptr [rip + outfits_data_2e2896], 0
	and qword ptr [rip + outfit_missing_part_bits], 0
.L4c879:
	movsxd rax, dword ptr [rip + previous_outfit_protection]
	test rax, rax
	je .L4c8be
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L4c896
	cmp eax, dword ptr [rip + is_outfit_protection_enabled]
	je .L4c8be
.L4c896:
	shl rax, 4
	lea rcx, [rip + outfits_data_244c80]
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	mov rsi, qword ptr [rax + rcx - 16]
	call call_native_one_argument
	and dword ptr [rip + previous_outfit_protection], 0
	and dword ptr [rip + outfits_int_2e2ab4], 0
.L4c8be:
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L4c94b
	mov ebx, dword ptr [rip + is_look_keeping_requested]
	test ebx, ebx
	je .L4c8f3
	cmp dword ptr [rip + character_swap_records], 0
	jne .L4c8f3
	xor ebx, ebx
	mov dword ptr [rip + is_outfit_protection_enabled], ebx
	and dword ptr [rip + is_look_keeping_requested], 0
	inc dword ptr [rip + game_script_call_count]
.L4c8f3:
	mov rax, r14
	mov r14d, dword ptr [r14 - 172]
	mov eax, dword ptr [rax - 188]
	test al, al
	js .L4c944
	call get_swapped_model_name
	test rax, rax
	je .L4c91a
	and r14d, 1536
	je .L4c944
.L4c91a:
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .L4c944
	mov r14d, dword ptr [rip + is_outfit_protection_enabled]
	cmp r14d, ebx
	je .L4c944
	test ebx, ebx
	jne .L4db48
	cmp dword ptr [rip + character_swap_records], 0
	je .L4db48
.L4c944:
	and dword ptr [rip + outfits_int_2e2ab4], 0
.L4c94b:
	lea rbx, [rbp - 80]
	mov rdi, rbx
	call soft_swap_character
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L4c96a
	mov rcx, qword ptr [rax + 32]
	jmp .L4c96c
.L4c96a:
	xor ecx, ecx
.L4c96c:
	cmp dword ptr [rip + int_2e0010], 0
	je .L4ca31
	mov edx, dword ptr [rip + menu_frame_counter]
	test rax, rax
	je .L4ca4e
	sub edx, dword ptr [rip + outfits_int_2d1910]
	cmp edx, 60
	jb .L4ca4e
	test rcx, rcx
	je .L4ca4e
	cmp dword ptr [rip + data_2d152c], 0
	jne .L4ca4e
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L4ca4e
	cmp dword ptr [rip + model_change_stage], 0
	jne .L4ca4e
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L4ca4e
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .L4ca4e
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .L4ca4e
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	jne .L4ca4e
	mov edx, dword ptr [rip + outfit_request_countdown]
	or edx, dword ptr [rip + outfit_apply_stage]
	jne .L4ca4e
	mov edx, dword ptr [rip + menu_frame_counter]
	lea rsi, [rip + character_swap_records]
	mov dword ptr [rip + outfits_int_2d1910], edx
	xor edx, edx
.L4ca0e:
	cmp rdx, 304
	je .L4ddf0
	cmp dword ptr [rdx + rsi], 0
	je .L4ca28
	cmp qword ptr [rdx + rsi + 120], rcx
	je .L4ca4e
.L4ca28:
	add rdx, 152
	jmp .L4ca0e
.L4ca31:
	mov rax, qword ptr [rip + swap_slot_table]
	and qword ptr [rip + stored_look_object], 0
	and dword ptr [rax + 4616], 0
	and dword ptr [rax + 4624], 0
.L4ca4e:
	cmp dword ptr [rip + data_2d152c], 0
	je .L4ca69
.L4ca57:
	add rsp, 312
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4ca69:
	movsxd rbx, dword ptr [rip + pending_menu_row_action]
	test rbx, rbx
	je .L4ce21
	cmp dword ptr [rip + outfit_file_request], 0
	jne .L4ce21
	mov dword ptr [rip + pending_menu_row_action], 0
	cmp ebx, 2492
	jg .L4cae6
	dec rbx
	mov edi, ebx
	call toggle_favorite_entry
	test eax, eax
	je .L4cdec
	call save_outfits_config
	push 5
	pop rdi
	call play_ui_sound
	jmp .L4ce21
.L4cabc:
	cmp ecx, 196
	movsxd rdx, edx
	sete sil
	cmp edx, 2
	setb dil
	and dil, sil
	cmp dil, 1
	jne .L4cb2a
	imul rcx, rax, 48
	lea rax, [rip + outfits_data_223090]
	jmp .L4cb53
.L4cae6:
	lea rdi, [rip + aModelUnavailab]
	jmp .L4ce14
.L4caf2:
	or dword ptr [rip + soft_swap_status_size], -1
	jmp .L4c879
.L4cafe:
	mov rdi, qword ptr [r14]
	mov rax, qword ptr [rip + local_player_slot_table]
	xor r14d, r14d
.L4cb0b:
	cmp r14, 2492
	je .L4cf1a
	cmp qword ptr [rax], rdi
	je .L4d617
	inc r14
	add rax, 12
	jmp .L4cb0b
.L4cb2a:
	cmp eax, 2
	setb sil
	cmp ecx, 197
	sete dil
	and dil, sil
	cmp dil, 1
	jne .L4d88c
	imul rcx, rax, 48
	lea rax, [rip + outfits_data_2230f0]
.L4cb53:
	add rax, rcx
.L4cb56:
	push -1
	pop r14
	cmp dword ptr [rip + is_menu_open], 0
	je .L4cb79
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L4cb79
	cmp dword ptr [rip + game_blocking_state_flags], 0
	je .L4d96a
.L4cb79:
	cmp r14d, dword ptr [rip + held_model_requests]
	jne .L4cb8e
	cmp dword ptr [rip + is_stored_look_applied], 0
	setne al
	jmp .L4cbaf
.L4cb8e:
	call release_held_model_requests
	mov dword ptr [rip + held_model_requests], r14d
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + outfits_int_2ca144], eax
	and dword ptr [rip + is_stored_look_applied], 0
	xor eax, eax
.L4cbaf:
	test r14d, r14d
	js .L4c3cf
	test al, al
	jne .L4c3cf
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + outfits_int_2ca144]
	xor ecx, ecx
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne cl
	lea ecx, [4*rcx + 4]
	cmp eax, ecx
	jb .L4c3cf
	mov rax, qword ptr [rip + outfit_config_data]
	mov ecx, r14d
	mov dword ptr [rbp - 48], r14d
	xor r14d, r14d
	lea rbx, [rip + held_model_requests]
	shl rcx, 4
	movzx edx, word ptr [rax + rcx + 24]
	movzx r15d, word ptr [rax + rcx + 26]
	lea r13, [rax + 8*rdx + 3072]
.L4cc16:
	mov edx, dword ptr [rip + data_2ca13c]
	cmp r14, r15
	jae .L4cd5d
	cmp r14, 254
	ja .L4cd5d
	cmp edx, 11
	jg .L4cd5d
	and qword ptr [rbp - 192], 0
	mov edi, dword ptr [r13 + 8*r14]
	mov eax, edi
	and eax, 4294966272
	cmp eax, 4042326016
	je .L4ccf1
	call does_clothing_item_exist
	test eax, eax
	jne .L4ccf1
	mov edi, dword ptr [r13 + 8*r14]
	lea rsi, [rbp - 192]
	xor edx, edx
	call get_outfit_data_record
	test eax, eax
	js .L4cd78
	mov eax, dword ptr [rip + data_2ca13c]
	mov r12, qword ptr [rbp - 192]
	xor edx, edx
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
.L4cc9b:
	cmp rcx, rdx
	je .L4ccae
	cmp qword ptr [rbx + 8*rdx + 16], r12
	je .L4ccac
	inc rdx
	jmp .L4cc9b
.L4ccac:
	mov ecx, edx
.L4ccae:
	test r12, r12
	sete dl
	cmp ecx, eax
	setne al
	or al, dl
	jne .L4ccf1
	mov rdi, r12
	shr rdi, 32
	call is_model_allowed
	test eax, eax
	jne .L4ccf1
	mov rdi, r12
	push 1
	pop rsi
	call request_model_asset
	test eax, eax
	je .L4ccf1
	movsxd rax, dword ptr [rip + data_2ca13c]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_2ca13c], ecx
	mov qword ptr [rbx + 8*rax + 16], r12
.L4ccf1:
	inc r14
	jmp .L4cc16
.L4ccf9:
	cmp dword ptr [rip + data_2d152c], 0
	jne .L4c72e
	test r14, r14
	je .L4db29
	mov rax, qword ptr [rip + selected_preview_item]
	cmp rax, r14
	jne .L4cd26
	mov qword ptr [rip + selected_preview_item], 0
.L4cd26:
	cmp qword ptr [rip + selected_preview_item], 0
	je .L4dbeb
	mov rdi, r14
	xor esi, esi
	call request_model_asset
	and qword ptr [rbp - 320], 0
	and qword ptr [rip + pending_outfit_item], 0
	cmp dword ptr [rip + data_2d152c], 0
	setne al
	jmp .L4db2b
.L4cd5d:
	mov esi, dword ptr [rbp - 48]
	lea rdi, [rip + aPresetPrefetch]
	xor eax, eax
	mov dword ptr [rip + is_stored_look_applied], 1
	call write_log_line
.L4cd78:
	movabs rbx, 627065227504
	jmp .L4c3cf
.L4cd87:
	movsxd rax, dword ptr [rip + outfit_part_check_index]
	lea rdi, [rbp - 80]
	imul rcx, rax, 28
	mov ebx, eax
	lea rax, [rip + data_26f930]
	and bl, 7
	mov esi, dword ptr [rcx + rax]
	call is_entity_query_true
	mov ecx, dword ptr [rip + outfit_part_check_index]
	lea rsi, [rip + outfit_missing_part_bits]
	mov edx, ecx
	sar edx, 3
	movsxd rdx, edx
	movzx edi, byte ptr [rdx + rsi]
	mov r8d, edi
	bts edi, ebx
	btr r8d, ebx
	test eax, eax
	cmove edi, r8d
	inc ecx
	mov byte ptr [rdx + rsi], dil
	push 111
	pop rsi
	mov eax, ecx
	cdq
	idiv esi
	mov dword ptr [rip + outfit_part_check_index], edx
	jmp .L4c879
.L4cdec:
	mov rax, qword ptr [rip + local_player_slot_table]
	imul rcx, rbx, 12
	mov rdi, qword ptr [rax + rcx]
	call is_model_allowed
	test eax, eax
	lea rax, [rip + aFavoritesAreFu]
	lea rdi, [rip + aModelUnavailab]
	cmove rdi, rax
.L4ce14:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L4ce21:
	cmp dword ptr [rip + queued_outfit_file_request], 0
	je .L4ceb6
	cmp dword ptr [rip + outfit_file_request], 0
	jne .L4ceb6
	movsxd rsi, dword ptr [rip + queued_outfit_file_request]
	mov dword ptr [rip + queued_outfit_file_request], 0
	mov rcx, qword ptr [rip + outfit_config_data]
	lea rax, [rsi - 1]
	mov rdx, rax
	shl rdx, 4
	cmp word ptr [rcx + rdx + 26], 0
	je .L4cea2
	imul rax, rax, 24
	lea rdi, [rip + aOutfitsSlotDNa]
	lea rdx, [rcx + rax + 2352]
	mov rax, qword ptr [rip + outfits_long_2e2620]
	mov qword ptr [rdx + 16], rax
	xor eax, eax
	vmovaps xmm0, xmmword ptr [rip + block_2e2610]
	vmovups xmmword ptr [rdx], xmm0
	call write_log_line
	call save_outfits_config
	push 3
	pop rdi
	call play_ui_sound
	jmp .L4ceb6
.L4cea2:
	lea rdi, [rip + aSlotEmpty]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L4ceb6:
	mov ecx, dword ptr [rip + data_2d16b4]
	mov eax, dword ptr [rip + outfit_request_countdown]
	test ecx, ecx
	je .L4d171
	mov edx, dword ptr [rip + menu_frame_counter]
	cmp edx, ecx
	setae cl
	test eax, eax
	sete dl
	and dl, cl
	cmp dl, 1
	jne .L4d171
	movsxd rbx, dword ptr [rip + outfit_retry_schedule]
	lea r14, [rbx - 1]
	cmp rbx, 32
	jl .L4cf05
	cmp r14d, 31
	jne .L4cf3c
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .L4cf52
.L4cf05:
	mov rax, qword ptr [rip + outfit_config_data]
	mov rcx, r14
	shl rcx, 4
	lea rax, [rax + rcx + 16]
	jmp .L4cf52
.L4cf1a:
	lea r14, [rbp - 192]
	mov qword ptr [r14], 63
	call get_target_ped_gender
	mov rdi, r14
	mov esi, eax
	call append_gender_tag
	jmp .L4d63f
.L4cf3c:
	imul rax, rbx, 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 67848]
.L4cf52:
	mov rsi, qword ptr [rip + worn_item_buffer]
	movzx r15d, word ptr [rax + 10]
	lea rdi, [rip + worn_items_source]
	call read_worn_items
	mov qword ptr [rbp - 56], r14
	cmp ebx, 32
	jl .L4cf82
	cmp r14d, 31
	jne .L4cf9f
	mov rbx, qword ptr [rip + captured_outfit_buffer]
	jmp .L4cfb5
.L4cf82:
	mov rdx, qword ptr [rip + outfit_config_data]
	movsxd rcx, r14d
	shl rcx, 4
	movzx ecx, word ptr [rdx + rcx + 24]
	lea rbx, [rdx + 8*rcx + 3072]
	jmp .L4cfb9
.L4cf9f:
	imul rdx, rbx, 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rbx, [rcx + rdx - 67848]
.L4cfb5:
	add rbx, 16
.L4cfb9:
	and qword ptr [rip + outfit_retry_schedule], 0
	movsxd r14, eax
	mov r9d, 1155669136
	xor r12d, r12d
	xor r8d, r8d
	xor edi, edi
	xor r13d, r13d
	mov dword ptr [rbp - 88], eax
.L4cfd8:
	cmp r12, r15
	je .L4d0c1
	mov ecx, dword ptr [rbx + 8*r12 + 4]
	mov esi, dword ptr [rbx + 8*r12]
	test ecx, ecx
	mov eax, ecx
	mov edx, esi
	cmove eax, r9d
	and edx, 4294966272
	cmp edx, 4042326016
	je .L4d0b9
	mov r10, rdi
	mov rdi, qword ptr [rip + worn_item_buffer]
	mov r11, r8
	xor edx, edx
	xor r8d, r8d
.L4d018:
	cmp r8, r14
	jge .L4d051
	test edx, edx
	jne .L4d051
	cmp dword ptr [rdi], esi
	jne .L4d040
	test ecx, ecx
	sete dl
	cmp dword ptr [rdi + 4], eax
	sete r9b
	or r9b, dl
	movzx r9d, r9b
	push 2
	pop rdx
	sub edx, r9d
	jmp .L4d048
.L4d040:
	xor edx, edx
	cmp dword ptr [rdi + 12], esi
	sete dl
.L4d048:
	inc r8
	add rdi, 16
	jmp .L4d018
.L4d051:
	inc r13d
	cmp edx, 1
	mov rdi, r10
	mov r8, r11
	adc edi, 0
	xor ecx, ecx
	cmp edx, 2
	sete cl
	add r8d, ecx
	cmp edx, 1
	je .L4d0b3
	lea ecx, [rdi + r8]
	cmp ecx, 9
	jge .L4d0b3
	test edx, edx
	mov edx, eax
	lea rcx, [rip + aWornInAnotherV]
	lea rax, [rip + aNotWorn]
	mov qword ptr [rbp - 48], rdi
	lea rdi, [rip + aPresetCheckXXS]
	mov dword ptr [rbp - 64], r13d
	mov r13, r8
	cmove rcx, rax
	xor eax, eax
	call write_log_line
	mov r8, r13
	mov rdi, qword ptr [rbp - 48]
	mov r13d, dword ptr [rbp - 64]
.L4d0b3:
	mov r9d, 1155669136
.L4d0b9:
	inc r12
	jmp .L4cfd8
.L4d0c1:
	mov qword ptr [rbp - 64], r8
	mov r8d, dword ptr [rbp - 88]
	mov rax, qword ptr [rip + worn_item_buffer]
	mov rsi, qword ptr [rbp - 56]
	xor edx, edx
	xor r14d, r14d
	mov qword ptr [rbp - 48], rdi
	mov ecx, r8d
	sar ecx, 31
	andn ecx, ecx, r8d
.L4d0e8:
	cmp rdx, rcx
	je .L4d13f
	mov rdi, rdx
	mov r9b, 1
	xor r12d, r12d
	shl rdi, 4
	add rdi, rax
.L4d0fd:
	test r9b, 1
	je .L4d130
	cmp r12, r15
	jae .L4d130
	mov r9d, dword ptr [rbx + 8*r12]
	cmp r9d, dword ptr [rdi]
	jne .L4d116
	xor r9d, r9d
	jmp .L4d12b
.L4d116:
	mov r10d, dword ptr [rdi + 12]
	test r10d, r10d
	sete r11b
	cmp r9d, r10d
	setne r9b
	or r9b, r11b
.L4d12b:
	inc r12
	jmp .L4d0fd
.L4d130:
	movzx edi, r9b
	inc rdx
	and edi, 1
	add r14d, edi
	jmp .L4d0e8
.L4d13f:
	mov rax, qword ptr [rbp - 64]
	mov rdx, qword ptr [rip + worn_items_source]
	lea rdi, [rip + aPresetCheckSlo]
	mov ecx, r13d
	mov r9, qword ptr [rbp - 48]
	mov dword ptr [rsp + 8], r14d
	mov dword ptr [rsp], eax
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + outfit_request_countdown]
	push -1
	pop r13
.L4d171:
	dec eax
	cmp eax, 3
	ja .L4d310
	lea rcx, [rip + jpt_4D18A]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov eax, dword ptr [rip + stored_look_check_frames]
	inc eax
	mov dword ptr [rip + stored_look_check_frames], eax
	cmp eax, 901
	jb .L4d5ca
	lea rdi, [rip + aTheModelChange]
	jmp .L4d4e5
	mov rax, qword ptr [rip + captured_outfit_block]
	lea rsi, [rbp - 288]
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 240]
	vmovups ymmword ptr [rbx], ymm0
	mov qword ptr [rsi], rax
	mov eax, dword ptr [rip + outfits_data_2d1670]
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	test byte ptr [rbx], 1
	jne .L4d4f2
	mov eax, dword ptr [rip + stored_look_check_frames]
	mov bl, 1
	inc eax
	mov dword ptr [rip + stored_look_check_frames], eax
	cmp eax, 301
	jae .L4da76
	jmp .L4ca57
	vmovups xmm0, xmmword ptr [rip + outfit_target_ped_handle]
	and dword ptr [rip + outfit_request_countdown], 0
	lea rdi, [rbp - 192]
	vmovaps xmmword ptr [rdi], xmm0
	call get_entity_from_handle
	test rax, rax
	je .L4d255
	mov esi, dword ptr [rip + pending_ready_outfit_index]
	lea rdi, [rbp - 192]
	call apply_outfit_to_ped
	test eax, eax
	jne .L4ca57
.L4d255:
	cmp dword ptr [rip + pending_ready_outfit_index], -7
	jne .L4d265
	and dword ptr [rip + data_2d1654], 0
.L4d265:
	and qword ptr [rip + kept_look_state], 0
	lea rdi, [rbp - 192]
	call get_entity_from_handle
	test rax, rax
	je .L4d956
	xor edi, edi
	jmp .L4ee33
	mov eax, dword ptr [rip + stored_look_check_frames]
	inc eax
	mov dword ptr [rip + stored_look_check_frames], eax
	cmp eax, 10
	jb .L4ca57
	cmp eax, 299
	ja .L4d2d8
	cmp dword ptr [rip + data_2d1654], 0
	js .L4d2d8
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 124]
	call get_player_position
	test eax, eax
	je .L4d2d8
	mov edi, dword ptr [rip + data_2d1654]
	lea rsi, [rbp - 80]
	call submit_appearance_request
	test eax, eax
	je .L4ca57
.L4d2d8:
	and dword ptr [rip + outfit_request_countdown], 0
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 124]
	call get_player_position
	test eax, eax
	je .L4ee27
	mov esi, dword ptr [rip + data_2d1654]
	lea rdi, [rbp - 80]
.L4d2fe:
	call apply_outfit_to_ped
	test eax, eax
	jne .L4ca57
	jmp .L4ee27
.L4d310:
	push 30
	pop r12
	lea rax, [rip + character_swap_records]
	xor ecx, ecx
	lea rdx, [rip + applied_swap_models]
	lea rsi, [rip + swap_slot_saved_models]
	xor edi, edi
.L4d32d:
	cmp rdi, 2
	je .L4d3a7
	mov r9d, dword ptr [rcx + rdx]
	mov r8d, dword ptr [rcx + rsi]
	cmp r9d, r8d
	je .L4d349
	cmp dword ptr [rip + menu_command_code], 0
	je .L4d371
.L4d349:
	cmp dword ptr [rip + menu_command_code], 0
	jne .L4d398
	mov r9d, dword ptr [rcx + rdx]
	cmp r9d, r8d
	jne .L4d398
	mov r9d, dword ptr [rcx + rdx]
	mov r8d, dword ptr [rax]
	cmp r9d, r8d
	je .L4d398
	mov dword ptr [rcx + rsi], r8d
	mov dword ptr [rcx + rdx], r8d
	jmp .L4d398
.L4d371:
	mov r8d, dword ptr [rcx + rdx]
	mov r9d, 0
	mov dword ptr [rcx + rsi], r8d
	mov r8d, dword ptr [rcx + rdx]
	cmp r8d, 1
	adc r9d, 9
	mov dword ptr [rip + menu_command_code], r9d
	mov dword ptr [rip + outfits_int_2e2630], edi
.L4d398:
	inc rdi
	add rcx, 4
	add rax, 152
	jmp .L4d32d
.L4d3a7:
	cmp dword ptr [rip + menu_command_code], 0
	je .L4d696
.L4d3b4:
	mov r15d, dword ptr [rip + menu_command_code]
	cmp r15d, 5
	je .L4d3d4
	mov eax, r15d
	and eax, -4
	cmp eax, 16
	jne .L4d90c
	push 31
	pop r12
.L4d3d4:
	lea ebx, [r15 - 17]
	mov r13d, r12d
.L4d3db:
	test r15d, r15d
	je .L4ca57
	cmp dword ptr [rip + outfit_file_request], 0
	jne .L4ca57
	lea eax, [r15 - 30]
	cmp eax, 3
	ja .L4d407
	call choose_dress_target_ped
	test eax, eax
	jne .L4ca57
.L4d407:
	mov r14d, r13d
	mov dword ptr [rip + menu_command_code], 0
	cmp r15d, 16
	push 12
	pop r13
	push 2
	pop rax
	cmove r13d, eax
	mov ecx, dword ptr [rip + model_change_stage]
	mov r8d, dword ptr [rip + outfit_change_busy_state]
	mov r9d, dword ptr [rip + pending_character_swap_steps]
	mov eax, dword ptr [rip + outfit_apply_stage]
	cmp r14d, 31
	lea rdi, [rip + aOutfitsReqDSlo]
	mov edx, r14d
	cmovne r13d, r15d
	mov esi, r13d
	mov qword ptr [rsp], rax
	xor eax, eax
	call write_log_line
	cmp r14d, 34
	ja .L4d48b
	cmp dword ptr [rip + model_change_stage], 0
	jne .L4d48b
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L4d48b
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L4d48b
	cmp dword ptr [rip + outfit_apply_stage], 0
	je .L4dd94
.L4d48b:
	lea rdi, [rip + aOutfitsReqDRef]
	mov esi, r13d
	xor eax, eax
	call write_log_line
	add r13d, -9
	cmp r13d, 1
	ja .L4d4ba
	lea rdi, [rip + aBusyTryAgain]
	call translate_text
	mov rdi, rax
	call set_soft_swap_status
.L4d4ba:
	mov eax, dword ptr [rip + outfit_change_busy_state]
	or eax, dword ptr [rip + model_change_stage]
	jne .L4d4de
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L4d4de
	cmp dword ptr [rip + outfit_apply_stage], 0
	je .L4ee27
.L4d4de:
	lea rdi, [rip + aBusyAModelOrOu]
.L4d4e5:
	call translate_text
	mov rbx, rax
	jmp .L4ee29
.L4d4f2:
	lea rdi, [rip + outfit_target_ped_handle]
	call get_entity_from_handle
	mov bl, 1
	test rax, rax
	je .L4da76
	cmp dword ptr [rip + data_2d1654], -7
	jne .L4d526
	lea rdi, [rip + outfit_target_ped_handle]
	call apply_pending_ready_outfit
	test eax, eax
	je .L4da76
.L4d526:
	vmovups xmm0, xmmword ptr [rip + outfit_target_ped_handle]
	mov rax, qword ptr [rip + captured_outfit_block]
	lea rsi, [rbp - 192]
	lea rbx, [rbp - 320]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	mov eax, dword ptr [rip + outfits_data_2d1670]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx], ymm0
	mov qword ptr [rsi + 24], rax
	and qword ptr [rsi + 32], 0
	push 5
	pop rdx
	mov edi, NATIVE_APPLY_INVENTORY_ITEM_TO_PED
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov r14d, dword ptr [rbx]
	test r14b, 1
	je .L4d593
	cmp dword ptr [rip + outfits_data_2d168c], 0
	je .L4d593
	lea rdi, [rbp - 192]
	call find_same_look_peer
.L4d593:
	test r14b, 1
	je .L4d5b1
	cmp dword ptr [rip + outfit_retry_schedule], 0
	je .L4d5b1
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 30
	mov dword ptr [rip + data_2d16b4], eax
.L4d5b1:
	cmp dword ptr [rip + kept_look_state], 0
	je .L4da51
	test r14b, 1
	sete bl
	jmp .L4da76
.L4d5ca:
	mov eax, dword ptr [rip + model_change_stage]
	or eax, dword ptr [rip + pending_character_swap_steps]
	jne .L4ca57
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 124]
	call get_player_position
	test eax, eax
	je .L4ee27
	movsxd rax, dword ptr [rip + data_2d1654]
	cmp rax, 31
	jl .L4db33
	cmp eax, 31
	jne .L4dc98
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .L4dcae
.L4d617:
	lea r15, [rbp - 192]
	mov qword ptr [r15], 63
	call get_target_ped_gender
	mov rdi, r15
	mov esi, eax
	call append_gender_tag
	mov edi, r14d
	call get_catalog_entry_name
	mov r14, rax
.L4d63f:
	cmp byte ptr [r14], 46
	jne .L4d64c
	or dword ptr [rip + applied_outfit_slot_index], -1
.L4d64c:
	cmp byte ptr [rbx], 0
	je .L4d8b2
	lea rdi, [rip + outfit_status_markup]
	push 28
	pop rsi
	mov rdx, rbx
	call copy_text_escaping_markup
	lea rdi, [rip + outfits_data_2e26bf]
.L4d66e:
	cmp byte ptr [rdi + 1], 0
	lea rdi, [rdi + 1]
	jne .L4d66e
	lea rsi, [rip + text_2655f9]
	call append_string
	lea rsi, [rip + outfits_data_2e270c]
	mov rdi, rax
	mov rdx, r14
	jmp .L4c39f
.L4d696:
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 124]
	call get_player_position
	test eax, eax
	je .L4d3b4
	mov rax, qword ptr [rip + nearby_ped_snapshot]
	cmp dword ptr [rax + 1288], 0
	jne .L4d6c8
	cmp dword ptr [rip + outfits_int_2e2ac8], 0
	je .L4dcd8
.L4d6c8:
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rax + 1296]
	cmp ecx, 4
	jb .L4d3b4
	cmp dword ptr [rip + model_change_stage], 0
	jne .L4d3b4
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L4d3b4
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L4d3b4
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .L4d3b4
	call has_free_task_slots
	test eax, eax
	je .L4d3b4
	mov rax, qword ptr [rip + nearby_ped_snapshot]
	movsxd rdx, dword ptr [rax + 1284]
	cmp edx, dword ptr [rax + 1280]
	jge .L4e013
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 192]
	shl rdx, 4
	lea rbx, [rbp - 320]
	mov edi, NATIVE_GET_PARTNER_PED
	vmovups ymmword ptr [rcx], ymm0
	mov rsi, qword ptr [rax + rdx]
	mov qword ptr [rbx], rsi
	xor esi, esi
	mov rax, qword ptr [rax + rdx + 8]
	xor edx, edx
	vmovups ymmword ptr [rbp - 240], ymm0
	mov qword ptr [rbx + 8], rax
	vzeroupper
	call call_native_guarded
	mov rdi, rbx
	call get_entity_from_handle
	mov rbx, rax
	mov rax, qword ptr [rip + nearby_ped_snapshot]
	movsxd rcx, dword ptr [rax + 1284]
	lea edx, [rcx + 1]
	mov dword ptr [rax + 1284], edx
	test rbx, rbx
	je .L4d3b4
	mov r14d, dword ptr [rax + 4*rcx + 1024]
	cmp dword ptr [rbx + 156], r14d
	jne .L4d3b4
	lea rdi, [rbp - 80]
	call get_entity_from_handle
	lea rdi, [rbp - 192]
	mov r15, rax
	call get_entity_from_handle
	mov rdi, rbx
	mov rsi, r15
	mov rdx, rax
	call is_ped_new_and_eligible
	test eax, eax
	je .L4d3b4
	vmovaps xmm0, xmmword ptr [rbp - 320]
	lea rsi, [rbp - 288]
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	lea rbx, [rbp - 240]
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	mov rcx, rbx
	call call_native_guarded
	mov edi, dword ptr [rbx]
	call get_player_info_byte
	mov edx, dword ptr [rip + outfits_int_2e2ad8]
	mov rcx, qword ptr [rip + long_2e2ad0]
	lea esi, [rdx + 1]
	movzx edx, dl
	mov dword ptr [rip + outfits_int_2e2ad8], esi
	mov dword ptr [rcx + 4*rdx], r14d
	cmp dword ptr [rbx], 1862763509
	je .L4d3b4
	dec al
	cmp al, 2
	jb .L4d3b4
	lea rdi, [rbp - 320]
	push -1
	pop rsi
	call apply_outfit_to_ped
	test eax, eax
	je .L4d3b4
	mov rax, qword ptr [rip + nearby_ped_snapshot]
	mov dword ptr [rip + kept_look_state], 1
	inc dword ptr [rax + 1292]
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 1296], ecx
	jmp .L4ca57
.L4d88c:
	imul rsi, rdx, 48
	lea rax, [rip + outfits_data_223150]
	add rax, rsi
	xor esi, esi
	cmp edx, 11
	cmovae rax, rsi
	cmp ecx, 252
	cmovne rax, rsi
	jmp .L4cb56
.L4d8b2:
	lea rdi, [rip + outfit_status_markup]
	lea rsi, [rip + outfits_data_2e26f4]
	mov rdx, r14
	call copy_utf8_string
	mov rcx, qword ptr [rip + outfit_config_data]
	xor esi, esi
	mov edi, 4294966272
	lea rdx, [rcx + r12 + 16]
	movzx ebx, word ptr [rdx + 10]
.L4d8df:
	cmp ebx, esi
	je .L4da0c
	movzx r8d, word ptr [rdx + 8]
	add r8, rsi
	mov r8d, dword ptr [rcx + 8*r8 + 3072]
	and r8d, edi
	cmp r8d, 4042326016
	je .L4da0a
	inc rsi
	jmp .L4d8df
.L4d90c:
	mov eax, dword ptr [rip + selected_outfit_slot]
	cmp r15d, 34
	jne .L4da43
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 124]
	call get_player_position
	push 17
	pop rbx
	test eax, eax
	je .L4d3db
	lea rdi, [rbp - 80]
	call get_protagonist_index_fccd6
	mov r13d, eax
	or r13d, 32
	jmp .L4d3db
.L4d949:
	mov edi, dword ptr [rax + 28]
.L4d94c:
	call load_outfit_presets_data
	jmp .L4c2da
.L4d956:
	lea rdi, [rip + aThePedIsGone]
	call translate_text
	mov rdi, rax
	jmp .L4ee33
.L4d96a:
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L4cb79
	test rax, rax
	je .L4cb79
	cmp byte ptr [rax + 2], 52
	jne .L4dba0
	mov ecx, dword ptr [rax + 4]
	cmp ecx, 30
	ja .L4dba0
	mov edx, 1076887556
	bt edx, ecx
	jae .L4dba0
	mov ecx, dword ptr [rip + selected_outfit_slot]
	dec ecx
	cmp ecx, 29
	ja .L4cb79
	jmp .L4dbcd
.L4d9ba:
	mov esi, dword ptr [rcx]
	lea rdi, [rbp - 80]
	call is_entity_query_true
	test eax, eax
	jne .L4d9ff
	mov ebx, dword ptr [rip + soft_swap_status_size]
	mov esi, 250
	mov edi, ebx
	call give_weapon_by_index
	test eax, eax
	lea rax, [rip + data_25de59]
	lea rdx, [rip + outfits_data_252be3]
	lea rdi, [rip + aKeepWeaponsRow]
	mov esi, ebx
	cmove rdx, rax
	xor eax, eax
	call write_log_line
.L4d9ff:
	inc dword ptr [rip + soft_swap_status_size]
	jmp .L4c879
.L4da0a:
	mov ebx, esi
.L4da0c:
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov esi, ebx
	call append_number
	lea rdi, [rip + outfits_data_2613c9]
	mov rbx, rax
	call translate_text
	lea rsi, [rip + outfits_data_2e270c]
	mov rdi, rbx
	jmp .L4c39c
.L4da43:
	dec eax
	lea ebx, [r15 - 17]
	mov r13d, eax
	jmp .L4d3db
.L4da51:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov bl, 1
	mov dword ptr [rip + last_look_change_frame], eax
	test r14b, 1
	je .L4da76
	mov eax, dword ptr [rip + menu_frame_counter]
	xor ebx, ebx
	add eax, 45
	mov dword ptr [rip + outfit_settle_until_frame], eax
.L4da76:
	mov eax, dword ptr [rip + captured_outfit_header]
	lea rsi, [rbp - 288]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	lea rcx, [rbp - 240]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	call call_native_guarded
	and dword ptr [rip + outfit_request_countdown], 0
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 26
	jne .L4dabb
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 10
	mov dword ptr [rip + outfit_refresh_at_frame], eax
.L4dabb:
	mov eax, dword ptr [rip + menu_page_number]
	xor ecx, ecx
	cmp eax, 27
	sete cl
	or dword ptr [rip + wardrobe_rebuild_flags], ecx
	cmp dword ptr [rip + data_2d1654], -6
	jne .L4daf1
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 45
	mov dword ptr [rip + outfit_settle_until_frame], eax
	mov dword ptr [rip + int_2e2ac4], 1
.L4daf1:
	cmp dword ptr [rip + kept_look_state], 0
	jne .L4db83
	test bl, bl
	je .L4db1f
	cmp dword ptr [rip + stored_look_check_frames], 301
	jb .L4db7c
	lea rdi, [rip + aTheOutfitDidNo]
	call translate_text
	mov rdi, rax
	jmp .L4db7e
.L4db1f:
	push 3
	pop rdi
	call play_ui_sound
	jmp .L4db83
.L4db29:
	xor eax, eax
.L4db2b:
	xor r14d, r14d
	jmp .L4dbed
.L4db33:
	mov rcx, qword ptr [rip + outfit_config_data]
	shl rax, 4
	lea rax, [rcx + rax + 16]
	jmp .L4dcae
.L4db48:
	test ebx, ebx
	je .L4dce5
	xor edi, edi
	call undo_soft_character_swap
	and dword ptr [rip + is_look_keeping_requested], 0
.L4db5e:
	cmp dword ptr [rip + is_menu_open], 0
	je .L4c94b
	lea rdi, [rip + soft_swap_status_text]
	call set_game_text_translated
	jmp .L4c94b
.L4db7c:
	xor edi, edi
.L4db7e:
	call show_refusal_message
.L4db83:
	cmp dword ptr [rip + data_2d1654], -7
	jne .L4db93
	and dword ptr [rip + data_2d1654], 0
.L4db93:
	and qword ptr [rip + kept_look_state], 0
	jmp .L4ca57
.L4dba0:
	mov ecx, dword ptr [rip + selected_outfit_slot]
	cmp byte ptr [rax], 3
	jne .L4cb79
	lea rdx, [rip + selected_outfit_slot]
	dec ecx
	cmp qword ptr [rax + 16], rdx
	sete al
	cmp ecx, 30
	setb dl
	test al, dl
	je .L4cb79
.L4dbcd:
	mov rax, qword ptr [rip + outfit_config_data]
	mov edx, ecx
	shl rdx, 4
	cmp word ptr [rax + rdx + 26], 1
	sbb r14d, r14d
	or r14d, ecx
	jmp .L4cb79
.L4dbeb:
	xor eax, eax
.L4dbed:
	cmp dword ptr [rip + outfit_change_busy_state], 0
	setne cl
	or cl, al
	mov eax, dword ptr [rip + model_change_stage]
	test eax, eax
	setne dl
	or dl, cl
	jne .L4dc30
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L4dc30
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .L4dc30
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .L4dc30
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	je .L4e2a2
.L4dc30:
	test r14, r14
	je .L4dc61
.L4dc35:
	lea rbx, [rip + aNoCompatibleCl]
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L4c717
.L4dc61:
	or eax, dword ptr [rip + pending_character_swap_steps]
	jne .L4dc88
	cmp dword ptr [rip + menu_command_code], 0
	jne .L4dc88
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .L4dc88
	cmp dword ptr [rip + pending_character_choice], 0
	je .L4c72e
.L4dc88:
	mov qword ptr [rip + selected_preview_item], 0
	jmp .L4c72e
.L4dc98:
	imul rax, rax, 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 65792]
.L4dcae:
	mov rsi, qword ptr [rax]
	lea rdi, [rbp - 80]
	call is_model_of_protagonist
	test eax, eax
	je .L4ee27
	mov dword ptr [rip + outfit_request_countdown], 2
	and dword ptr [rip + stored_look_check_frames], 0
	jmp .L4ca57
.L4dcd8:
	and qword ptr [rax + 1280], 0
	jmp .L4d3b4
.L4dce5:
	movsxd r15, r14d
	lea rax, [rip + outfits_data_244c80]
	shl r15, 4
	mov qword ptr [rbp - 48], rax
	mov rbx, qword ptr [r15 + rax - 16]
	mov eax, dword ptr [rip + outfits_int_2e2ab4]
	mov qword ptr [rbp - 320], rbx
	and qword ptr [rbp - 312], 0
	test eax, eax
	jne .L4dd1e
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
.L4dd1e:
	mov dword ptr [rip + outfits_int_2e2ab4], eax
	mov dword ptr [rip + previous_outfit_protection], r14d
	test dword ptr [rip + menu_frame_counter], 15
	jne .L4dd52
	lea rsi, [rbp - 320]
	push 2
	pop rdx
	lea rcx, [rbp - 240]
	mov edi, NATIVE_REQUEST_MODEL
	call call_native_guarded
.L4dd52:
	mov rdi, rbx
	mov qword ptr [rbp - 56], rbx
	call find_item_table_index
	mov rcx, qword ptr [rip + local_player_slot_table]
	mov ebx, eax
	mov rdi, qword ptr [rcx]
	call find_item_table_value
	mov r13d, dword ptr [GAME_EB58068]
	mov r12, rax
	test ebx, ebx
	je .L4de3c
	push 1
	pop rsi
	mov edi, ebx
	call get_table_object_by_index
	mov rcx, rax
	jmp .L4de3e
.L4dd94:
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 124]
	mov r12d, r14d
	call get_player_position
	test eax, eax
	je .L4d48b
	mov eax, r12d
	mov r14d, r13d
	mov qword ptr [rbp - 48], rax
	cmp r13d, 34
	ja .L4e229
	movabs rax, 18253615140
	bt rax, r14
	jae .L4e229
	cmp r12d, 31
	jb .L4dff4
	jne .L4e1ea
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .L4e201
.L4ddf0:
	cmp qword ptr [rip + stored_look_object], rcx
	je .L4de15
	mov rdx, qword ptr [rip + swap_slot_table]
	mov qword ptr [rip + stored_look_object], rcx
	and dword ptr [rdx + 4616], 0
	and dword ptr [rdx + 4624], 0
.L4de15:
	mov rcx, qword ptr [rbp - 80]
	cmp qword ptr [rip + outfits_long_2d18f8], rcx
	jne .L4df87
	mov rdx, qword ptr [rbp - 72]
	cmp qword ptr [rip + outfits_long_2d1900], rdx
	jne .L4df8b
	jmp .L4dfa7
.L4de3c:
	xor ecx, ecx
.L4de3e:
	mov qword ptr [rbp - 88], r12
	test r12, r12
	je .L4de5d
	mov edi, dword ptr [r12]
	xor esi, esi
	mov rbx, rcx
	call get_table_object_by_index
	mov rcx, rbx
	mov rbx, rax
	jmp .L4de5f
.L4de5d:
	xor ebx, ebx
.L4de5f:
	mov qword ptr [rbp - 96], rcx
	test rcx, rcx
	je .L4de9f
	add qword ptr [rbp - 48], r15
	xor r12d, r12d
.L4de6f:
	mov rdi, rbx
	call get_protagonist_index
	test eax, eax
	je .L4df10
	cmp r13d, 131071
	ja .L4de9f
	cmp r12d, r13d
	jae .L4de9f
	mov edi, r12d
	xor esi, esi
	call get_table_object_by_index
	mov rbx, rax
	inc r12d
	jmp .L4de6f
.L4de9f:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + outfits_int_2e2ab4]
	cmp eax, 601
	push -1
	pop r13
	jl .L4c94b
	mov rsi, qword ptr [rbp - 56]
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	call call_native_one_argument
	xor eax, eax
	and dword ptr [rip + outfits_int_2e2ab4], 0
	and dword ptr [rip + previous_outfit_protection], 0
	lea rbx, [rip + aModelUnavailab]
	mov dword ptr [rip + is_outfit_protection_enabled], eax
	mov rdi, rbx
	inc dword ptr [rip + game_script_call_count]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L4c94b
.L4df10:
	xor edi, edi
	mov esi, 1035335258
	call get_ped_wardrobe_container
	test rax, rax
	je .L4e055
	mov dword ptr [rbp - 104], r14d
	mov r12, rax
	mov r8d, 340684515
	xor r13d, r13d
	xor r14d, r14d
	mov qword ptr [rbp - 64], rbx
.L4df3c:
	mov eax, dword ptr [r12 + 76]
	cmp r14, rax
	jae .L4e00d
	mov rax, qword ptr [r12 + 80]
	mov ecx, r13d
	and ecx, -2
	mov r15d, dword ptr [rax + 4*rcx]
	mov rcx, qword ptr [rbp - 48]
	cmp r15d, dword ptr [rcx - 8]
	je .L4df7e
	mov edi, r15d
	mov ebx, r8d
	call get_item_category_hash
	mov r8d, ebx
	mov rbx, qword ptr [rbp - 64]
	cmp eax, 931844364
	cmove r8d, r15d
.L4df7e:
	inc r14
	add r13, 2
	jmp .L4df3c
.L4df87:
	mov rdx, qword ptr [rbp - 72]
.L4df8b:
	mov qword ptr [rip + outfits_long_2d18f8], rcx
	mov qword ptr [rip + outfits_long_2d1900], rdx
	and dword ptr [rip + outfits_int_2d18e4], 0
	and dword ptr [rip + outfits_int_2d1920], 0
.L4dfa7:
	lea rcx, [rbp - 240]
	lea rbx, [rbp - 192]
	mov rdi, rax
	xor esi, esi
	xor edx, edx
	xor r8d, r8d
	xor r9d, r9d
	and dword ptr [rcx], 0
	mov qword ptr [rsp + 8], rcx
	xor ecx, ecx
	mov qword ptr [rsp], rbx
	call compare_worn_items
	and dword ptr [rsp], 0
	mov ecx, dword ptr [rbx]
	push 2
	pop rdi
	lea rsi, [rbp - 80]
	mov edx, eax
	xor r8d, r8d
	xor r9d, r9d
	call keep_character_look
	jmp .L4ca4e
.L4dff4:
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rip + outfit_config_data]
	shl rcx, 4
	lea rax, [rax + rcx + 16]
	jmp .L4e201
.L4e00d:
	mov r14d, dword ptr [rbp - 104]
	jmp .L4e05b
.L4e013:
	cmp dword ptr [rax + 1288], 0
	je .L4e4fd
	mov esi, dword ptr [rax + 1292]
	lea rdi, [rip + aStripNearbyDSt]
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + nearby_ped_snapshot]
	cmp dword ptr [rax + 1292], 0
	je .L4e561
	push 3
	pop rdi
	call play_ui_sound
	jmp .L4e575
.L4e055:
	mov r8d, 340684515
.L4e05b:
	mov r15, qword ptr [rbp - 96]
	and dword ptr [rip + outfits_int_2e2ab4], 0
	and dword ptr [rip + previous_outfit_protection], 0
	mov rsi, qword ptr [rbp - 56]
	xor edi, edi
	mov rcx, rbx
	mov dword ptr [rip + is_look_keeping_requested], r14d
	mov rdx, r15
	call apply_soft_character_swap
	mov rdi, qword ptr [rip + soft_swap_voice_records]
	push 20
	pop r8
	mov rsi, rbx
	mov rdx, r15
	mov ecx, 368
	call patch_voice_info_field
	mov esi, dword ptr [rip + saved_body_slot]
	xor edi, edi
	call apply_saved_body_values
	mov eax, dword ptr [rip + outfits_int_2d17dc]
	mov rcx, qword ptr [rbp - 88]
	lea rdi, [rbp - 80]
	mov dword ptr [rcx], eax
	call get_entity_from_handle
	test rax, rax
	push -1
	pop r13
	je .L4db5e
	mov r14, rax
	cmp qword ptr [rax + 32], r15
	jne .L4db5e
	mov edi, dword ptr [r14 + 156]
	mov eax, GAME_CODE_23FAE10
	call rax
	test rax, rax
	je .L4db5e
	cmp qword ptr [rax + 48], 0
	mov r12, rax
	jne .L4db5e
	mov eax, GAME_CODE_6227E20
	mov edi, 3495461279
	call rax
	test eax, eax
	je .L4e861
	mov ebx, eax
	lea r15, [rbp - 80]
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_HEALTH
	mov rsi, r15
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r13, rax
	mov edi, NATIVE_GET_PED_MAX_HEALTH
	mov rsi, r15
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r15, rax
	mov eax, GAME_CODE_440FA90
	mov rdi, r12
	mov esi, ebx
	call rax
	push 1
	pop rsi
	mov eax, GAME_CODE_2AE6490
	mov rdi, r14
	call rax
	cmp r13d, r15d
	jge .L4e1b0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	movsxd rax, r13d
	vmovaps xmmword ptr [rbp - 192], xmm0
	mov qword ptr [rbp - 176], rax
	push 24
	pop rax
.L4e189:
	and qword ptr [rbp + rax - 192], 0
	add rax, 8
	cmp rax, 56
	jne .L4e189
	lea rsi, [rbp - 192]
	push 7
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEALTH
	call call_native_no_result_buffer
.L4e1b0:
	mov ebx, ebx
	lea rsi, [rbp - 80]
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_MAX_HEALTH
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov ecx, eax
	lea rdi, [rip + aSoftSwapLuciaM]
	mov rsi, rbx
	mov edx, r15d
	xor eax, eax
	call write_log_line
	push -1
	pop r13
	jmp .L4db5e
.L4e1ea:
	imul rax, qword ptr [rbp - 48], 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 65792]
.L4e201:
	mov rdi, qword ptr [rax]
	call is_model_allowed
	test eax, eax
	je .L4e229
	lea rdi, [rip + aModelUnavailab]
.L4e214:
	call translate_text
	mov rdi, rax
	mov rbx, rax
	call set_game_text_translated
	jmp .L4ee29
.L4e229:
	lea eax, [r13 - 9]
	cmp eax, 1
	ja .L4e264
	mov ebx, dword ptr [rip + outfits_int_2e2630]
	cmp r13d, 9
	jne .L4e384
	lea rdi, [rbp - 80]
	call get_entity_from_handle
	mov qword ptr [rbp - 248], rax
	test rax, rax
	je .L4e58f
	mov r14, qword ptr [rax + 32]
	jmp .L4e592
.L4e264:
	cmp r13d, 11
	jne .L4e390
	lea rdi, [rbp - 80]
	call collect_nearby_peds_snapshot
	mov rax, qword ptr [rip + nearby_ped_snapshot]
	lea rdi, [rip + aStripNearbyDOf]
	mov qword ptr [rax + 1288], 1
	mov esi, dword ptr [rax + 1280]
	xor eax, eax
	call write_log_line
	jmp .L4ca57
.L4e2a2:
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .L4dc30
	cmp dword ptr [rip + outfit_request_countdown], 0
	jne .L4dc30
	cmp dword ptr [rip + outfit_file_request], 0
	jne .L4dc30
	cmp dword ptr [rip + menu_command_code], 0
	jne .L4dc30
	cmp dword ptr [rip + pending_character_choice], 0
	jne .L4dc30
	test byte ptr [rip + is_model_change_locked], 1
	jne .L4dc30
	cmp dword ptr [rip + is_redress_pending], 0
	jne .L4dc30
	mov ebx, r13d
	test r14, r14
	je .L4e8ce
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + outfits_int_2e2888]
	cmp eax, 899
	ja .L4e932
	lea rdi, [rbp - 192]
	lea rsi, [rbp - 240]
	call get_player_position
	test eax, eax
	je .L4e932
	mov rax, qword ptr [rbp - 192]
	cmp rax, qword ptr [rip + outfits_long_2e2870]
	jne .L4e932
	mov rax, qword ptr [rbp - 184]
	cmp rax, qword ptr [rip + outfits_long_2e2878]
	jne .L4e932
	lea rdi, [rbp - 192]
	call get_ped_model_key
	mov r13d, ebx
	cmp rax, qword ptr [rip + outfits_long_2e2880]
	jne .L4dc35
	jmp .L4f030
.L4e384:
	mov edi, ebx
	call undo_soft_character_swap
	jmp .L4ed22
.L4e390:
	cmp r13d, 13
	ja .L4e77c
	mov eax, 8576
	bt eax, r13d
	jae .L4e77c
	lea rdi, [rbp - 80]
	call get_entity_from_handle
	mov edi, GAME_B4F6398
	mov rbx, rax
	call read_game_global_pointer
	mov edi, GAME_E0ECE80
	mov qword ptr [rbp - 64], rax
	call read_game_global_pointer
	xor r12d, r12d
	mov r14d, 0
	test rax, rax
	je .L4e3eb
	mov eax, dword ptr [rax + 12]
	mov r14d, 4096
	cmp eax, r14d
	cmovb r14d, eax
.L4e3eb:
	vmovss xmm1, dword ptr [rbp - 120]
	vmovss xmm0, dword ptr [rbp - 124]
	vmovss xmm2, dword ptr [rip + int_24076c]
	mov qword ptr [rbp - 48], 0
	vmovss dword ptr [rbp - 96], xmm1
	vmovss xmm1, dword ptr [rbp - 116]
	vmovss dword ptr [rbp - 88], xmm0
	vmovss dword ptr [rbp - 56], xmm2
	vmovss dword ptr [rbp - 104], xmm1
.L4e41e:
	cmp r14d, r12d
	je .L4e520
	mov edi, r12d
	call get_ped_by_pool_index
	test rax, rax
	je .L4e4f5
	mov r15, rax
	mov rax, qword ptr [rax + 32]
	test rax, rax
	je .L4e4f5
	cmp r15, rbx
	je .L4e4f5
	cmp byte ptr [r15 + 48], 3
	jne .L4e4f5
	cmp dword ptr [rax + 612], 4138141302
	jne .L4e4f5
	mov rdi, r15
	call is_ped_safe_to_use
	test eax, eax
	je .L4e4f5
	cmp qword ptr [rbp - 64], 0
	je .L4e495
	mov eax, dword ptr [r15 + 156]
	mov rcx, qword ptr [rbp - 64]
	and eax, 131071
	cmp byte ptr [rcx + rax], 4
	ja .L4e4f5
.L4e495:
	mov rdi, r15
	lea rsi, [rbp - 192]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 188]
	vmovss xmm0, dword ptr [rbp - 192]
	vmovss xmm2, dword ptr [r15 + 120]
	mov rax, qword ptr [rbp - 48]
	vsubss xmm1, xmm1, dword ptr [rbp - 96]
	vsubss xmm0, xmm0, dword ptr [rbp - 88]
	vsubss xmm2, xmm2, dword ptr [rbp - 104]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 56]
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm0, xmm1
	vminss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 56], xmm0
	cmova rax, r15
	mov qword ptr [rbp - 48], rax
.L4e4f5:
	inc r12d
	jmp .L4e41e
.L4e4fd:
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rax + 1300]
	cmp ecx, 30
	jb .L4d3b4
	lea rdi, [rbp - 80]
	call collect_nearby_peds_snapshot
	jmp .L4d3b4
.L4e520:
	mov rdi, qword ptr [rbp - 48]
	test rdi, rdi
	je .L4ee27
	lea rbx, [rbp - 192]
	xor r14d, r14d
	cmp r13d, 13
	mov rsi, rbx
	setne r14b
	call get_entity_script_handle
	neg r14d
	or r14d, -5
	cmp r13d, 7
	push -2
	pop rsi
	cmovne esi, r14d
	mov rdi, rbx
	jmp .L4d2fe
.L4e561:
	lea rdi, [rip + aNoPedWasStripp]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L4e575:
	mov rax, qword ptr [rip + nearby_ped_snapshot]
	and dword ptr [rax + 1288], 0
	and dword ptr [rax + 1280], 0
	jmp .L4d3b4
.L4e58f:
	xor r14d, r14d
.L4e592:
	mov rdi, r14
	call is_valid_pointer
	mov qword ptr [rbp - 56], rbx
	mov qword ptr [rbp - 64], r14
	mov dword ptr [rbp - 112], eax
	test eax, eax
	je .L4e5b3
	mov rax, qword ptr [r14 + 96]
	mov qword ptr [rbp - 48], rax
	jmp .L4e5bb
.L4e5b3:
	mov qword ptr [rbp - 48], 0
.L4e5bb:
	lea r14, [rbp - 192]
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 240]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	xor r15d, r15d
	vmovaps xmmword ptr [rbx], xmm0
	vxorps xmm0, xmm0, xmm0
	mov rcx, r14
	vmovups ymmword ptr [r14], ymm0
	vzeroupper
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [r14]
	lea rdi, [rip + new_player_ped_handle]
	vmovaps xmmword ptr [rbx], xmm0
	call get_entity_from_handle
	mov rdi, rbx
	mov r14, rax
	call get_entity_from_handle
	mov r13, rax
	test r14, r14
	je .L4e61d
	mov r15, qword ptr [r14 + 32]
.L4e61d:
	test r13, r13
	je .L4e628
	mov rbx, qword ptr [r13 + 32]
	jmp .L4e62a
.L4e628:
	xor ebx, ebx
.L4e62a:
	mov rdi, r15
	call get_protagonist_index
	mov rdi, rbx
	mov r15d, eax
	call get_protagonist_index
	mov rcx, qword ptr [rbp - 56]
	xor r12d, r12d
	mov dword ptr [rbp - 104], eax
	mov dword ptr [rbp - 96], r15d
	cmp eax, ecx
	mov rax, qword ptr [rip + local_player_slot_table]
	cmovne r13, r12
	cmp r15d, ecx
	cmove r13, r14
	mov r14, rcx
	imul rcx, rcx, 12
	mov qword ptr [rbp - 200], r13
	mov rdi, qword ptr [rax + rcx]
	mov r15, rdi
	call find_item_table_value
	mov r13, qword ptr [rbp - 48]
	mov qword ptr [rbp - 88], rax
	test r13, r13
	je .L4e691
	mov rdi, r13
	call find_item_table_value
	mov r12, rax
.L4e691:
	call get_swapped_model_name
	imul rbx, r14, 152
	mov r14, rax
	mov eax, dword ptr [rbp - 104]
	mov rcx, qword ptr [rip + new_player_ped_handle]
	mov r9, qword ptr [rbp - 240]
	mov rdx, qword ptr [rbp - 64]
	mov r8d, dword ptr [rbp - 96]
	lea rdi, [rip + aSoftSwapPlayer]
	mov rsi, r13
	mov dword ptr [rsp], eax
	xor eax, eax
	call write_log_line
	mov rcx, qword ptr [rbp - 88]
	test r14, r14
	lea r8, [rip + outfits_data_251747]
	lea rdi, [rip + aSoftSwapProtag]
	mov rsi, r15
	mov rdx, r12
	mov qword ptr [rbp - 96], r14
	cmovne r8, r14
	xor eax, eax
	call write_log_line
	lea rax, [rip + character_swap_records]
	mov qword ptr [rbp - 104], rax
	lea rax, [rip + character_swap_records]
	cmp dword ptr [rbx + rax], 0
	je .L4e71b
	lea r12, [rip + aAlreadyOnSwitc]
	jmp .L4e7f1
.L4e71b:
	test r13, r13
	sete al
	cmp dword ptr [rbp - 112], 0
	sete cl
	or cl, al
	jne .L4e7ea
	mov rdi, qword ptr [rbp - 48]
	mov r14, rbx
	mov rbx, r12
	call is_model_allowed
	lea r12, [rip + aModelUnavailab]
	test eax, eax
	jne .L4e7f1
	mov rax, qword ptr [rbp - 64]
	mov edi, dword ptr [rax + 104]
	call is_model_allowed
	test eax, eax
	jne .L4e7f1
	mov rdi, qword ptr [rbp - 64]
	call get_protagonist_index
	test eax, eax
	js .L4ec6c
	lea r12, [rip + aChangeModelFir]
	jmp .L4e7f1
.L4e77c:
	lea eax, [r13 - 30]
	cmp eax, 3
	ja .L4e823
	lea rdi, [rbp - 192]
	lea rsi, [rbp - 240]
	call get_outfit_target_ped
	test eax, eax
	je .L4e8a1
	cmp r13d, 30
	jne .L4e946
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rip + outfit_config_data]
	shl rdx, 4
	cmp word ptr [rax + rdx + 26], 0
	je .L4e8ab
	lea rax, [rax + rdx + 16]
	lea rdi, [rbp - 192]
	mov rsi, qword ptr [rax]
	call is_model_of_protagonist
	test eax, eax
	je .L4e8ab
	jmp .L4ea2f
.L4e7ea:
	lea r12, [rip + outfits_data_259e1b]
.L4e7f1:
	mov rdi, r12
	call translate_text
	test rax, rax
	je .L4ed22
	mov rbx, rax
	mov rsi, rax
	lea rdi, [rip + aSoftSwapRefuse]
	xor eax, eax
	call write_log_line
	mov rdi, rbx
	call set_soft_swap_status
	jmp .L4ee29
.L4e823:
	cmp r13d, 12
	jne .L4e874
	mov r13d, r12d
	mov eax, ebx
	vxorps xmm0, xmm0, xmm0
	xor r14d, r14d
	xor r13d, 31
	xor eax, 1
	vmovups ymmword ptr [rbp - 192], ymm0
	or eax, r13d
	jne .L4e959
	push -1
	pop rdi
	vzeroupper
	call get_bodyguard_handle
	mov qword ptr [rbp - 56], rax
	jmp .L4e961
.L4e861:
	lea rdi, [rip + aSoftSwapLuciaM_0]
	xor eax, eax
	call write_log_line
	jmp .L4db5e
.L4e874:
	cmp r13d, 34
	ja .L4ea7d
	mov eax, 49232
	bt rax, r14
	jae .L4ea55
.L4e88d:
	call save_default_player_outfit
	cmp r13d, 5
	jne .L4edff
	jmp .L4eef7
.L4e8a1:
	cmp r13d, 30
	jne .L4e93a
.L4e8ab:
	lea rdi, [rbp - 192]
	lea rsi, [rbp - 240]
	call get_outfit_target_ped
	test eax, eax
	je .L4e93a
	lea rdi, [rip + aPickASlotSaved]
	jmp .L4e214
.L4e8ce:
	mov r14, qword ptr [rip + selected_preview_item]
	lea rdi, [rip + outfits_long_2e2870]
	lea rsi, [rbp - 240]
	mov qword ptr [rip + selected_preview_item], 0
	call get_player_position
	test eax, eax
	je .L4e92f
	lea rdi, [rip + outfits_long_2e2870]
	call get_ped_model_key
	mov qword ptr [rip + outfits_long_2e2880], rax
	test rax, rax
	je .L4e92f
	mov rdi, rax
	call is_model_allowed
	test eax, eax
	jne .L4e92f
	mov rdi, r14
	shr rdi, 32
	call is_model_allowed
	test eax, eax
	je .L4ee4d
.L4e92f:
	xor r14d, r14d
.L4e932:
	mov r13d, ebx
	jmp .L4dc35
.L4e93a:
	lea rdi, [rip + aNobodyToDressH]
	jmp .L4e214
.L4e946:
	cmp r13d, 31
	jne .L4ea21
	push -1
	pop r12
	jmp .L4ea2f
.L4e959:
	mov qword ptr [rbp - 56], 0
.L4e961:
	cmp dword ptr [rip + animation_target_limit], 0
	jle .L4e993
	mov eax, dword ptr [rip + animation_target_limit]
	mov r14d, 0
	mov dword ptr [rbp - 64], 0
	cmp eax, 50
	jg .L4e99a
	mov r14d, dword ptr [rip + animation_target_limit]
	mov al, 1
	mov dword ptr [rbp - 64], eax
	dec r14d
	jmp .L4e99a
.L4e993:
	mov dword ptr [rbp - 64], 0
.L4e99a:
	xor ebx, 2
	or r13d, ebx
	mov r13, qword ptr [rbp - 56]
	sete bl
.L4e9a7:
	test bl, bl
	je .L4e9fa
	push 50
	pop rax
	cmp byte ptr [rbp - 64], 0
	je .L4e9ba
	mov eax, dword ptr [rip + animation_target_limit]
.L4e9ba:
	cmp r14d, eax
	jge .L4ea09
	test r13, r13
	jne .L4ea09
	mov edi, r14d
	vzeroupper
	call get_bodyguard_slot
	mov rcx, qword ptr [rip + captured_outfit_buffer]
	mov rdi, rax
	mov rsi, qword ptr [rcx]
	call is_model_of_protagonist
	test eax, eax
	je .L4e9f2
	mov edi, r14d
	call get_bodyguard_slot
	mov r13, rax
	jmp .L4e9f5
.L4e9f2:
	xor r13d, r13d
.L4e9f5:
	inc r14d
	jmp .L4e9a7
.L4e9fa:
	mov r13, qword ptr [rbp - 56]
	test r13, r13
	sete al
	jmp .L4eb00
.L4ea09:
	test r13, r13
	je .L4ead5
	cmp r15d, 18
	jl .L4eb12
	jmp .L4eb4d
.L4ea21:
	xor eax, eax
	cmp r13d, 32
	sete al
	lea r12d, [rax + 2*rax - 5]
.L4ea2f:
	lea rdi, [rbp - 192]
	mov esi, r12d
	call apply_outfit_to_ped
	test eax, eax
	je .L4ee27
	mov dword ptr [rip + outfits_data_2d168c], 1
	jmp .L4ca57
.L4ea55:
	cmp r14, 5
	je .L4eab9
	cmp r14, 34
	jne .L4ea7d
	cmp r12d, 31
	jb .L4ed9e
	jne .L4eeb9
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .L4eed0
.L4ea7d:
	cmp r13d, 3
	je .L4ea93
	cmp r13d, 2
	je .L4eab9
	cmp r13d, 1
	jne .L4edff
.L4ea93:
	mov byte ptr [rip + has_preset_slot_pairs], 0
	cmp r13d, 1
	jne .L4ecd2
	mov edi, r12d
	call save_player_outfit_slot
	test eax, eax
	jne .L4ed1d
	jmp .L4ed85
.L4eab9:
	cmp r12d, 31
	jb .L4ed2f
	jne .L4edc3
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .L4edda
.L4ead5:
	cmp byte ptr [rbp - 64], 0
	lea rax, [rip + aThisGuardIsAno]
	lea rdi, [rip + aNoBodyguardOfT]
	cmovne rdi, rax
	vzeroupper
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov al, 1
	xor r13d, r13d
.L4eb00:
	cmp r12d, 31
	setne cl
	cmp r15d, 18
	setl dl
	or dl, cl
	je .L4eb49
.L4eb12:
	lea rcx, [rbp - 192]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	vzeroupper
	call call_native_guarded
	cmp r12d, 31
	jae .L4eb7f
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rip + outfit_config_data]
	xor r15d, r15d
	shl rcx, 4
	lea rax, [rax + rcx + 16]
	jmp .L4eba8
.L4eb49:
	test al, al
	jne .L4eb7f
.L4eb4d:
	mov rdi, r13
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L4eb7f
	mov rdi, r13
	call get_entity_from_handle
	mov rdi, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L4eb7f
	vmovups xmm0, xmmword ptr [r13]
	vmovaps xmmword ptr [rbp - 192], xmm0
.L4eb7f:
	cmp r12d, 31
	jne .L4eb8e
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .L4eba5
.L4eb8e:
	imul rax, qword ptr [rbp - 48], 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 65792]
.L4eba5:
	mov r15b, 1
.L4eba8:
	lea rdi, [rbp - 192]
	mov rbx, qword ptr [rax]
	mov r14, qword ptr [rdi]
	vzeroupper
	call get_ped_model_key
	mov r8, rax
	lea rdi, [rip + aOutfitsSlotDMo]
	mov esi, r12d
	mov rdx, rbx
	mov rcx, r14
	xor eax, eax
	call write_log_line
	test r15b, r15b
	je .L4ebeb
	cmp r12d, 31
	jne .L4ec01
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .L4ec18
.L4ebeb:
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rip + outfit_config_data]
	shl rcx, 4
	lea rax, [rax + rcx + 16]
	jmp .L4ec18
.L4ec01:
	imul rax, qword ptr [rbp - 48], 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 65792]
.L4ec18:
	cmp word ptr [rax + 10], 0
	je .L4ee27
	lea rdi, [rbp - 192]
	call get_entity_from_handle
	test rax, rax
	je .L4ee27
	test r15b, r15b
	je .L4ec53
	cmp r12d, 31
	jne .L4ed48
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .L4ed5f
.L4ec53:
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rip + outfit_config_data]
	shl rcx, 4
	lea rax, [rax + rcx + 16]
	jmp .L4ed5f
.L4ec6c:
	mov rax, qword ptr [rbp - 56]
	lea rcx, [rip + character_swap_records]
	xor rax, 1
	imul rax, rax, 152
	add rax, rcx
	cmp dword ptr [rax], 0
	je .L4ec98
	mov rcx, qword ptr [rbp - 64]
	cmp qword ptr [rax + 120], rcx
	je .L4ee79
.L4ec98:
	mov rax, qword ptr [rip + local_player_slot_table]
	mov rcx, qword ptr [rbp - 48]
	cmp rcx, qword ptr [rax]
	je .L4ecb6
	mov rcx, qword ptr [rbp - 48]
	cmp rcx, qword ptr [rax + 12]
	jne .L4ee95
.L4ecb6:
	cmp qword ptr [rbp - 96], 0
	lea rax, [rip + aThisBodyIsViPa]
	lea r12, [rip + aBodyRenamedRes]
	cmovne r12, rax
	jmp .L4e7f1
.L4ecd2:
	mov edi, r12d
	xor esi, esi
	xor edx, edx
	call write_preset_slot_pairs
	test eax, eax
	je .L4ed85
	cmp r13d, 3
	sete al
	cmp r12d, 30
	setb cl
	and cl, al
	cmp cl, 1
	jne .L4ed1d
	imul rcx, qword ptr [rbp - 48], 24
	mov rax, qword ptr [rip + outfit_config_data]
	vxorps xmm0, xmm0, xmm0
	and qword ptr [rax + rcx + 2368], 0
	vmovups xmmword ptr [rax + rcx + 2352], xmm0
.L4ed1d:
	call save_outfits_config
.L4ed22:
	push 3
	pop rdi
	call play_ui_sound
	jmp .L4ca57
.L4ed2f:
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rip + outfit_config_data]
	shl rcx, 4
	lea rax, [rax + rcx + 16]
	jmp .L4edda
.L4ed48:
	imul rax, qword ptr [rbp - 48], 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 65792]
.L4ed5f:
	mov rsi, qword ptr [rax]
	lea rdi, [rbp - 192]
	call is_model_of_protagonist
	test eax, eax
	je .L4ee27
	lea rdi, [rbp - 192]
	mov esi, r12d
	jmp .L4d2fe
.L4ed85:
	cmp byte ptr [rip + has_preset_slot_pairs], 1
	jne .L4ee27
	lea rdi, [rip + aPresetsFileFul]
	jmp .L4d4e5
.L4ed9e:
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rip + outfit_config_data]
	shl rcx, 4
	cmp word ptr [rax + rcx + 26], 0
	je .L4efed
	lea rax, [rax + rcx + 16]
	jmp .L4eedb
.L4edc3:
	imul rax, qword ptr [rbp - 48], 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 65792]
.L4edda:
	cmp word ptr [rax + 10], 0
	je .L4ee27
	cmp r13d, 2
	je .L4e88d
	cmp r13d, 5
	je .L4eef7
	cmp r13d, 4
	je .L4e88d
.L4edff:
	push 30
	pop rdi
	call save_player_outfit_slot
	cmp r13d, 4
	je .L4ee3d
	cmp r13d, 15
	je .L4ee41
	cmp r13d, 14
	je .L4ee45
	cmp r13d, 6
	jne .L4eef7
	push -2
	jmp .L4ee47
.L4ee27:
	xor ebx, ebx
.L4ee29:
	and dword ptr [rip + outfit_request_countdown], 0
	mov rdi, rbx
.L4ee33:
	call show_refusal_message
	jmp .L4ca57
.L4ee3d:
	push -1
	jmp .L4ee47
.L4ee41:
	push -6
	jmp .L4ee47
.L4ee45:
	push -5
.L4ee47:
	pop rax
	jmp .L4eefa
.L4ee4d:
	cmp qword ptr [rip + outfits_data_2de958], 0
	je .L4eff9
	cmp qword ptr [rip + preview_outfit_request], r14
	jne .L4eff9
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + preview_outfit_request], xmm0
	jmp .L4f00c
.L4ee79:
	cmp qword ptr [rbp - 56], 0
	lea rax, [rip + aThisModelAlrea]
	lea r12, [rip + aThisModelAlrea_0]
.L4ee8c:
	cmove r12, rax
	jmp .L4e7f1
.L4ee95:
	cmp qword ptr [rbp - 96], 0
	setne al
	cmp qword ptr [rbp - 56], 0
	sete cl
	test cl, al
	je .L4f147
	lea r12, [rip + aViPatchAlready]
	jmp .L4e7f1
.L4eeb9:
	imul rax, qword ptr [rbp - 48], 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 65792]
.L4eed0:
	cmp word ptr [rax + 10], 0
	je .L4efed
.L4eedb:
	mov rsi, qword ptr [rax]
	lea rdi, [rbp - 80]
	call is_model_of_protagonist
	test eax, eax
	je .L4efed
	push 30
	pop rdi
	call save_player_outfit_slot
.L4eef7:
	mov eax, r12d
.L4eefa:
	mov dword ptr [rip + data_2d1654], eax
	and dword ptr [rip + stored_look_check_frames], 0
	mov dword ptr [rip + outfit_request_countdown], 2
	test eax, eax
	js .L4ca57
	cmp r12d, 31
	jb .L4ef2a
	jne .L4ef40
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .L4ef57
.L4ef2a:
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rip + outfit_config_data]
	shl rcx, 4
	lea rax, [rax + rcx + 16]
	jmp .L4ef57
.L4ef40:
	imul rax, qword ptr [rbp - 48], 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 65792]
.L4ef57:
	mov rsi, qword ptr [rax]
	lea rdi, [rbp - 80]
	call is_model_of_protagonist
	test eax, eax
	jne .L4ca57
	mov rsi, qword ptr [rbp - 48]
	mov rdi, qword ptr [rip + outfit_preset_records]
	mov rdx, qword ptr [rip + outfit_config_data]
	mov rax, qword ptr [rip + local_player_slot_table]
	imul rcx, rsi, 2056
	shl rsi, 4
	cmp r12d, 31
	lea rdx, [rdx + rsi + 16]
	lea rcx, [rdi + rcx - 65792]
	cmove rcx, qword ptr [rip + captured_outfit_buffer]
	cmovb rcx, rdx
	xor ebx, ebx
	xor edx, edx
	mov rcx, qword ptr [rcx]
.L4efb3:
	cmp rdx, 2492
	je .L4ee29
	cmp qword ptr [rax], rcx
	je .L4efce
	inc rdx
	add rax, 12
	jmp .L4efb3
.L4efce:
	mov dword ptr [rip + pending_outfit_menu_action], edx
	mov dword ptr [rip + pending_character_swap_steps], 2
	mov dword ptr [rip + outfit_request_countdown], 1
	jmp .L4ca57
.L4efed:
	lea rdi, [rip + aNothingToReset]
	jmp .L4e214
.L4eff9:
	push 1
	pop rsi
	mov rdi, r14
	call request_model_asset
	test eax, eax
	je .L4e92f
.L4f00c:
	mov qword ptr [rbp - 320], r14
	mov qword ptr [rip + pending_outfit_item], r14
	mov r13d, ebx
	mov eax, dword ptr [rip + menu_frame_counter]
	and dword ptr [rip + outfits_int_2e288c], 0
	mov dword ptr [rip + outfits_int_2e2888], eax
.L4f030:
	mov rdi, r14
	call is_asset_loaded
	test eax, eax
	je .L4c72e
	lea rsi, [rip + outfits_long_2e2870]
	mov rdi, r14
	call apply_ready_outfit_to_ped
	test eax, eax
	je .L4f0a7
.L4f053:
	call save_default_player_outfit
	push 30
	pop rdi
	call save_player_outfit_slot
	test eax, eax
	je .L4e932
	lea rdi, [rip + outfits_long_2e2870]
	push -7
	pop rsi
	push 1
	pop rdx
	call apply_outfit_request
	test eax, eax
	je .L4e932
	lea rsi, [rbp - 320]
	push 1
	pop rcx
	xor edi, edi
	mov edx, ecx
	call hold_outfit_assets
	mov r13d, ebx
	mov dword ptr [rip + data_2d1654], 4294967289
	jmp .L4c717
.L4f0a7:
	mov eax, dword ptr [rip + outfits_int_2e288c]
	mov r13d, ebx
	inc eax
	mov dword ptr [rip + outfits_int_2e288c], eax
	cmp eax, 60
	jb .L4c72e
	lea rsi, [rip + outfits_long_2e2870]
	mov rdi, r14
	mov byte ptr [rip + are_required_items_checked], 1
	call apply_ready_outfit_to_ped
	mov r12d, dword ptr [rip + missing_required_item]
	mov r13d, dword ptr [rip + outfits_int_2e1114]
	mov dword ptr [rbp - 48], eax
	mov byte ptr [rip + are_required_items_checked], 0
	mov r15d, r14d
	mov edi, r12d
	call find_item_definition
	movzx r9d, byte ptr [GAME_E95FB30]
	xor r8d, r8d
	test rax, rax
	lea rdi, [rip + aReadyOutfitXPi]
	mov rsi, r15
	mov rdx, r12
	mov rcx, r13
	setne r8b
	xor eax, eax
	call write_log_line
	cmp dword ptr [rbp - 48], 0
	je .L4e932
	mov rax, qword ptr [rip + ready_outfit_data]
	cmp dword ptr [rax + 2040], 2
	jl .L4e932
	jmp .L4f053
.L4f147:
	cmp qword ptr [rbp - 200], 0
	je .L4f1d6
	cmp qword ptr [rbp - 88], 0
	lea r12, [rip + aModelNotInTheG]
	je .L4e7f1
	test rbx, rbx
	je .L4e7f1
	mov rax, qword ptr [rbp - 88]
	add qword ptr [rbp - 104], r14
	xor esi, esi
	mov edi, dword ptr [rax]
	call get_table_object_by_index
	mov rbx, rax
	test rax, rax
	jne .L4f194
	mov rax, qword ptr [rbp - 200]
	mov rbx, qword ptr [rax + 32]
.L4f194:
	mov rdi, qword ptr [rbp - 200]
	call get_ped_head_item
	mov rsi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 64]
	mov rcx, rbx
	mov r8d, eax
	mov rdi, qword ptr [rbp - 56]
	call apply_soft_character_swap
	mov rdi, qword ptr [rbp - 248]
	call get_ped_head_item
	mov rdx, qword ptr [rbp - 104]
	xor ecx, ecx
	test eax, eax
	setne cl
	mov dword ptr [rdx + 84], ecx
	jmp .L4ed22
.L4f1d6:
	cmp qword ptr [rbp - 56], 0
	lea rax, [rip + aLuciaNotFoundC]
	lea r12, [rip + aJasonNotFoundC]
	jmp .L4ee8c
	.size keep_stored_character_look, . - keep_stored_character_look
.endif

// Releases the pending model request and clears the change state.
.ifndef FROM_C_cancel_model_change
	.section .text.cancel_model_change,"ax",@progbits
	.globl cancel_model_change
	.type cancel_model_change,@function
cancel_model_change:
	push rbp
	mov rbp, rsp
	call delete_old_player_ped
	cmp qword ptr [rip + preloaded_model_request], 0
	je .Le985e
	lea rdi, [rip + preloaded_model_request]
	mov eax, GAME_CODE_2EEE7D0
	call rax
.Le985e:
	lea rdi, [rip + new_model_request]
	call release_script_resource
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + preloaded_model_request], xmm0
	and qword ptr [rip + model_change_target_hash], 0
	and qword ptr [rip + requested_model_hash], 0
	and dword ptr [rip + model_change_result], 0
	and qword ptr [rip + model_change_stage], 0
	and qword ptr [rip + model_change_wait_state], 0
	pop rbp
	ret
	.size cancel_model_change, . - cancel_model_change
.endif

// Releases one of the three preloaded model slots.
.ifndef FROM_C_drop_preloaded_model
	.section .text.drop_preloaded_model,"ax",@progbits
	.globl drop_preloaded_model
	.type drop_preloaded_model,@function
drop_preloaded_model:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movsxd rax, edi
	lea rcx, [rip + preloaded_model_list]
	imul rax, rax, 40
	cmp qword ptr [rax + rcx + 16], 0
	lea rbx, [rcx + rax]
	je .Le98cb
	lea rdi, [rax + rcx + 16]
	mov eax, GAME_CODE_2EEE7D0
	call rax
.Le98cb:
	mov rdi, rbx
	call release_script_resource
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + 16], xmm0
	and qword ptr [rbx + 32], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size drop_preloaded_model, . - drop_preloaded_model
.endif

// Removes the former ped after a model change if nothing else uses it.
.ifndef FROM_C_delete_old_player_ped
	.section .text.delete_old_player_ped,"ax",@progbits
	.globl delete_old_player_ped
	.type delete_old_player_ped,@function
delete_old_player_ped:
	cmp qword ptr [rip + old_player_ped_to_delete], 0
	je .Le999a
	mov eax, dword ptr [rip + game_blocking_state_flags]
	test al, 1
	jne .Le999a
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	test rax, rax
	je .Le9996
	lea rdi, [rip + old_player_ped_handle]
	mov r14, rax
	call get_entity_from_handle
	cmp rax, r14
	je .Le998e
	mov rbx, rax
	cmp rax, qword ptr [rip + old_player_ped_to_delete]
	jne .Le998e
	lea rdi, [rip + target_player_ped_handle]
	call get_entity_from_handle
	cmp rbx, rax
	je .Le998e
	lea rdi, [rip + previous_player_ped_handle]
	call get_entity_from_handle
	cmp rbx, rax
	je .Le998e
	lea rdi, [rip + new_player_ped_handle]
	call get_entity_from_handle
	cmp rbx, rax
	je .Le998e
	lea rdi, [rip + old_player_ped_handle]
	call get_model_hash_by_handle
	cmp rax, qword ptr [rip + outfits_long_2d15b0]
	jne .Le998e
	lea rdi, [rip + old_player_ped_handle]
	call delete_entity_by_handle
.Le998e:
	and qword ptr [rip + old_player_ped_to_delete], 0
.Le9996:
	pop rbx
	pop r14
	pop rbp
.Le999a:
	ret
	.size delete_old_player_ped, . - delete_old_player_ped
.endif

// Releases the request held for the current preview.
.ifndef FROM_C_clear_preview_request
	.section .text.clear_preview_request,"ax",@progbits
	.globl clear_preview_request
	.type clear_preview_request,@function
clear_preview_request:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + outfits_data_2de960], 0
	je .Le9c93
	lea rdi, [rip + outfits_data_2de960]
	mov eax, GAME_CODE_2EEE7D0
	call rax
.Le9c93:
	mov rdi, qword ptr [rip + outfits_data_2de958]
	test rdi, rdi
	je .Le9ca6
	xor esi, esi
	call request_model_asset
.Le9ca6:
	and qword ptr [rip + preview_request_serial_value], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + preview_outfit_request], ymm0
	pop rbp
	vzeroupper
	ret
	.size clear_preview_request, . - clear_preview_request
.endif

// Starts and hands over the loading for the highlighted preview.
.ifndef FROM_C_update_preview_request
	.section .text.update_preview_request,"ax",@progbits
	.globl update_preview_request
	.type update_preview_request,@function
update_preview_request:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rip + preview_request]
	call is_preview_still_wanted
	test eax, eax
	je .Le9d0c
	cmp qword ptr [rip + preview_outfit_request], 0
	jne .Le9d0c
	mov rcx, qword ptr [rip + preview_loading_item]
	mov rax, qword ptr [rip + preview_request]
	test rcx, rcx
	je .Le9d8e
	and qword ptr [rip + preview_loading_item], 0
	mov qword ptr [rip + preview_outfit_request], rax
	mov qword ptr [rip + outfits_data_2de958], rcx
	jmp .Le9d13
.Le9d0c:
	mov rax, qword ptr [rip + preview_request]
.Le9d13:
	mov rcx, rax
	shr rcx, 32
	add rcx, -3
	cmp rcx, 1
	ja .Le9d3a
	cmp qword ptr [rip + preview_item_pair], rax
	jne .Le9d32
	call reset_preview_state
.Le9d32:
	and qword ptr [rip + preview_request], 0
.Le9d3a:
	call take_over_next_preview
	mov rax, qword ptr [rip + outfit_kit_count_pointer]
	lea rdi, [rip + preview_model_request]
	and dword ptr [rax], 0
	call release_asset_request
	lea rdi, [rip + preview_asset_request]
	call release_asset_request
	mov rdi, qword ptr [rip + preview_loading_item]
	test rdi, rdi
	je .Le9d74
	xor esi, esi
	call request_model_asset
.Le9d74:
	vmovss xmm0, dword ptr [rip + int_2404fc]
	and qword ptr [rip + preview_loading_item], 0
	vmovups xmmword ptr [rip + outfits_block_2d1528], xmm0
	pop rbp
	ret
.Le9d8e:
	mov rcx, rax
	shr rcx, 32
	cmp ecx, 1
	jne .Le9d13
	cmp qword ptr [rip + preview_model_request], 0
	je .Le9d13
	vmovups xmm0, xmmword ptr [rip + preview_model_request]
	mov ecx, dword ptr [rip + outfits_int_2d1524]
	and qword ptr [rip + preview_model_request], 0
	mov qword ptr [rip + preview_outfit_request], rax
	vmovaps xmmword ptr [rip + outfits_data_2de960], xmm0
	mov dword ptr [rip + preview_request_serial_value], ecx
	jmp .Le9d13
	.size update_preview_request, . - update_preview_request
.endif

// Checks that the previewed item is still the highlighted one.
.ifndef FROM_C_is_preview_still_wanted
	.section .text.is_preview_still_wanted,"ax",@progbits
	.globl is_preview_still_wanted
	.type is_preview_still_wanted,@function
is_preview_still_wanted:
	test rdi, rdi
	je .Le9e35
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .Le9e35
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .Le9e35
	mov eax, dword ptr [rip + model_change_stage]
	or eax, dword ptr [rip + pending_character_swap_steps]
	je .Le9e3b
.Le9e35:
	xor eax, eax
.Le9e37:
	movzx eax, al
	ret
.Le9e3b:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	push 16
	pop rdi
	call take_button_press
	test eax, eax
	je .Le9e5a
.Le9e50:
	xor eax, eax
.Le9e52:
	add rsp, 8
	pop rbx
	pop rbp
	jmp .Le9e37
.Le9e5a:
	mov rax, rbx
	shr rax, 32
	lea ecx, [rax - 3]
	cmp ecx, 2
	jb .Le9e50
	test eax, eax
	je .Le9e7c
	cmp eax, 1
	jne .Le9e90
	mov eax, dword ptr [rip + soft_swap_stage]
	cmp eax, ebx
	jmp .Le9e9a
.Le9e7c:
	cmp dword ptr [rip + dress_target_mode], 0
	jne .Le9e50
	mov eax, dword ptr [rip + outfit_apply_stage]
	cmp rbx, rax
	jmp .Le9e9a
.Le9e90:
	mov rax, qword ptr [rip + selected_preview_item]
	cmp rax, rbx
.Le9e9a:
	sete al
	jmp .Le9e52
	.size is_preview_still_wanted, . - is_preview_still_wanted
.endif

// Clears the preview request state.
.ifndef FROM_C_reset_preview_state
	.section .text.reset_preview_state,"ax",@progbits
	.globl reset_preview_state
	.type reset_preview_state,@function
reset_preview_state:
	cmp dword ptr [rip + data_2d152c], 0
	je .Le9ecf
	mov rax, qword ptr [rip + previewed_item_key]
	or rax, qword ptr [rip + outfits_data_2de980]
	je .Le9ecf
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 19
	jne .Le9ecf
	mov eax, dword ptr [rip + preview_variant_wanted]
	mov dword ptr [rip + preview_variant_setting], eax
.Le9ecf:
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
	and qword ptr [rip + previewed_item_key], 0
	vmovups xmmword ptr [rip + preview_item_pair], xmm0
	mov dword ptr [rip + has_preview_variants], eax
	and dword ptr [rip + outfits_int_2de9b4], 0
	cmp dword ptr [rip + preview_stage], eax
	je .Le9f0a
	mov dword ptr [rip + preview_stage], 0
	inc dword ptr [rip + game_native_call_count]
.Le9f0a:
	ret
	.size reset_preview_state, . - reset_preview_state
.endif

// Moves the waiting preview request into the active slot.
.ifndef FROM_C_take_over_next_preview
	.section .text.take_over_next_preview,"ax",@progbits
	.globl take_over_next_preview
	.type take_over_next_preview,@function
take_over_next_preview:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + outfits_data_2d1548], 0
	je .Le9f60
	mov rdi, qword ptr [rip + next_preview_request]
	call is_preview_still_wanted
	test eax, eax
	je .Le9f4d
	cmp qword ptr [rip + preview_outfit_request], 0
	jne .Le9f4d
	vmovaps xmm0, xmmword ptr [rip + next_preview_request]
	and qword ptr [rip + outfits_data_2d1548], 0
	vmovaps xmmword ptr [rip + preview_outfit_request], xmm0
	jmp .Le9f60
.Le9f4d:
	mov rdi, qword ptr [rip + outfits_data_2d1548]
	test rdi, rdi
	je .Le9f60
	xor esi, esi
	call request_model_asset
.Le9f60:
	lea rdi, [rip + outfits_data_2d1550]
	call release_asset_request
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + active_preview_state], ymm0
	vmovups ymmword ptr [rip + next_preview_request], ymm0
	pop rbp
	vzeroupper
	ret
	.size take_over_next_preview, . - take_over_next_preview
.endif

// Looks up a hash in a game item table and returns its value address.
.ifndef FROM_C_find_item_table_value
	.section .text.find_item_table_value,"ax",@progbits
	.globl find_item_table_value
	.type find_item_table_value,@function
find_item_table_value:
	mov ecx, dword ptr [GAME_E961804]
	test rcx, rcx
	je .Lebe3c
	mov rax, rdi
	xor edx, edx
	div rcx
	imul rsi, rdx, 88
	mov rdx, qword ptr [rsi + GAME_E961810]
	mov rcx, qword ptr [rsi + GAME_E961820]
	xor eax, eax
	test rdx, rdx
	setne r8b
	test rcx, rcx
	setne r9b
	and r9b, r8b
	cmp r9b, 1
	jne .Lebe3b
	mov esi, dword ptr [rsi + GAME_E96180C]
	xor eax, eax
	xor r8d, r8d
	shl rsi, 2
.Lebe24:
	cmp rsi, r8
	je .Lebe3b
	lea r9, [r8 + 4]
	cmp qword ptr [rdx + 2*r8], rdi
	mov r8, r9
	jne .Lebe24
	lea rax, [rcx + r9 - 4]
.Lebe3b:
	ret
.Lebe3c:
	xor eax, eax
	ret
	.size find_item_table_value, . - find_item_table_value
.endif

// Returns an object from a game table if its slot is in use.
.ifndef FROM_C_get_table_object_by_index
	.section .text.get_table_object_by_index,"ax",@progbits
	.globl get_table_object_by_index
	.type get_table_object_by_index,@function
get_table_object_by_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edi
	mov r12d, edi
	mov r13d, 4194303
	mov edi, GAME_EB58078
	mov r15d, esi
	and r12d, r13d
	call read_game_global_pointer
	mov edi, GAME_EB58058
	mov r14, rax
	call read_game_global_pointer
	cmp r12d, r13d
	setne cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Lebecb
	test r15d, r15d
	je .Lebea5
	test r14, r14
	je .Lebecb
	mov ecx, r12d
	and ebx, 7
	shr ecx, 3
	movzx ecx, byte ptr [r14 + rcx]
	bt ecx, ebx
	jae .Lebecb
.Lebea5:
	mov edx, dword ptr [GAME_EB58060]
	mov ecx, r12d
	imul rdx, rcx
	mov rbx, qword ptr [rax + rdx]
	mov rdi, rbx
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmovne rax, rbx
	jmp .Lebecd
.Lebecb:
	xor eax, eax
.Lebecd:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_table_object_by_index, . - get_table_object_by_index
.endif

// Returns the hash of the ped's worn item of one category.
.ifndef FROM_C_get_ped_head_item
	.section .text.get_ped_head_item,"ax",@progbits
	.globl get_ped_head_item
	.type get_ped_head_item,@function
get_ped_head_item:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	mov r14d, 360
	test rdi, rdi
	je .Lebfa9
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_985520
	call rax
	mov r8d, 0
	test rax, rax
	je .Lebfac
	mov r8d, dword ptr [rax + 352]
	xor edi, edi
	cmp r8d, 255
	ja .Lec010
	add rax, 360
	mov r14, rax
	jmp .Lebfac
.Lebfa9:
	xor r8d, r8d
.Lebfac:
	push 3
	pop r9
	xor ecx, ecx
.Lebfb2:
	mov eax, ecx
	xor edx, edx
	xor edi, edi
	div r9d
	cmp r8d, ecx
	je .Lec010
	mov esi, eax
	mov eax, ecx
	xor edx, edx
	div r9d
	shl eax, 3
	mov rax, qword ptr [r14 + rax]
	test rax, rax
	je .Lec007
	imul edx, esi, 120
	mov esi, ebx
	sub esi, edx
	mov esi, esi
	mov rdx, qword ptr [rax + rsi]
	mov rax, qword ptr [rax + rsi + 8]
	test rdx, rdx
	setne sil
	test rax, rax
	setne dil
	and dil, sil
	cmp dil, 1
	jne .Lec007
	cmp dword ptr [rdx + 84], 931844364
	je .Lec00e
.Lec007:
	inc ecx
	add ebx, 40
	jmp .Lebfb2
.Lec00e:
	mov edi, dword ptr [rax]
.Lec010:
	mov eax, edi
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_ped_head_item, . - get_ped_head_item
.endif

// Returns the outfit list and count of a model.
.ifndef FROM_C_get_ready_outfit_list
	.section .text.get_ready_outfit_list,"ax",@progbits
	.globl get_ready_outfit_list
	.type get_ready_outfit_list,@function
get_ready_outfit_list:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_model_outfit_entry
	test rax, rax
	je .Lec035
	mov ecx, dword ptr [rax + 12]
	mov dword ptr [rbx], ecx
	mov rax, qword ptr [rax + 16]
	jmp .Lec037
.Lec035:
	xor eax, eax
.Lec037:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ready_outfit_list, . - get_ready_outfit_list
.endif

// Walks a ped's worn items and compares them with stored lists.
.ifndef FROM_C_compare_worn_items
	.section .text.compare_worn_items,"ax",@progbits
	.globl compare_worn_items
	.type compare_worn_items,@function
compare_worn_items:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov edi, dword ptr [rdi + 156]
	mov r13, qword ptr [rbp + 16]
	mov eax, GAME_CODE_985520
	mov rbx, r9
	mov dword ptr [rbp - 44], r8d
	mov r14, rcx
	mov r15d, edx
	mov r12, rsi
	call rax
	mov rcx, rax
	xor esi, esi
	mov r8d, 0
	mov dword ptr [r13], 2166136261
	test rax, rax
	je .Lec08c
	mov r8d, dword ptr [rcx + 352]
.Lec08c:
	mov eax, dword ptr [rbp - 44]
	mov r10d, 4096
	mov r9, qword ptr [rbp + 24]
	cmp r15d, r10d
	cmovae r15d, r10d
	cmp eax, r10d
	cmovb r10d, eax
	shl r15d, 5
	shl r10d, 5
	push 3
	pop rdi
	mov dword ptr [rbp - 44], 0
.Lec0b9:
	cmp r8d, 255
	ja .Lec17a
	cmp esi, r8d
	jae .Lec17a
	mov eax, esi
	xor edx, edx
	div edi
	shl eax, 3
	mov rax, qword ptr [rcx + rax + 360]
	test rax, rax
	je .Lec151
	mov edx, edx
	imul rdx, rdx, 40
	mov rdx, qword ptr [rax + rdx + 8]
	test rdx, rdx
	je .Lec151
	mov r11, qword ptr [rbp + 16]
	mov r13d, dword ptr [rdx]
	mov eax, dword ptr [rdx + 16]
	xor r13d, dword ptr [r11]
	imul r13d, r13d, 16777619
	mov dword ptr [r11], r13d
	xor r13d, dword ptr [rdx + 4]
	imul edx, r13d, 16777619
	mov dword ptr [r11], edx
	test r12, r12
	je .Lec12a
	test eax, eax
	je .Lec12a
	cmp eax, 1121846900
	jne .Lec158
.Lec12a:
	inc dword ptr [rbp - 44]
	test r14, r14
	je .Lec151
	test eax, eax
	je .Lec151
	xor edx, edx
.Lec138:
	cmp r10, rdx
	je .Lec151
	cmp dword ptr [r14 + rdx + 4], eax
	jne .Lec14b
	mov r13d, dword ptr [r14 + rdx]
	mov dword ptr [rbx], r13d
.Lec14b:
	add rdx, 32
	jmp .Lec138
.Lec151:
	inc esi
	jmp .Lec0b9
.Lec158:
	xor edx, edx
.Lec15a:
	cmp r15, rdx
	je .Lec12a
	cmp dword ptr [r9], 0
	jne .Lec12a
	xor r13d, r13d
	cmp dword ptr [r12 + rdx + 4], eax
	sete r13b
	add rdx, 32
	mov dword ptr [r9], r13d
	jmp .Lec15a
.Lec17a:
	mov eax, dword ptr [rbp - 44]
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size compare_worn_items, . - compare_worn_items
.endif

// Looks up a model in the game's outfit hash table.
.ifndef FROM_C_find_model_outfit_entry
	.section .text.find_model_outfit_entry,"ax",@progbits
	.globl find_model_outfit_entry
	.type find_model_outfit_entry,@function
find_model_outfit_entry:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_B50C730
	call read_game_global_pointer
	test rax, rax
	je .Led4a7
	mov ecx, dword ptr [rax]
	mov rdx, qword ptr [rax + 8]
	jmp .Led4ab
.Led4a7:
	xor ecx, ecx
	xor edx, edx
.Led4ab:
	mov esi, ecx
	add esi, -1
	setb al
	test ebx, ebx
	setne dil
	and dil, al
	test rdx, rdx
	setne al
	and al, dil
	cmp al, 1
	jne .Led4ed
	xor eax, eax
	mov edi, ebx
.Led4cd:
	sub ecx, 1
	jb .Led4f7
	and edi, esi
	mov r8d, edi
	imul r8, r8, 24
	mov r9d, dword ptr [rdx + r8]
	test r9d, r9d
	je .Led4f7
	cmp r9d, ebx
	je .Led4f1
	inc edi
	jmp .Led4cd
.Led4ed:
	xor eax, eax
	jmp .Led4f7
.Led4f1:
	add rdx, r8
	mov rax, rdx
.Led4f7:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size find_model_outfit_entry, . - find_model_outfit_entry
.endif

// Loads a list of clothing items and waits until they are in.
.ifndef FROM_C_load_outfit_items
	.section .text.load_outfit_items,"ax",@progbits
	.globl load_outfit_items
	.type load_outfit_items,@function
load_outfit_items:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r10d, ecx
	mov r9d, 256
	mov r11, qword ptr [rip + outfit_load_work_area]
	mov r14d, edx
	mov dword ptr [rbp - 84], esi
	mov dword ptr [rbp - 88], edx
	mov qword ptr [rbp - 64], rdi
	xor r10d, 2166136261
	cmp esi, r9d
	cmovl r9d, esi
	shl r14, 2
	mov eax, r9d
	mov dword ptr [rbp - 44], r9d
	sar eax, 31
	andn eax, eax, r9d
	mov qword ptr [rbp - 96], rax
.Led551:
	sub rax, 1
	jb .Led566
	xor r10d, dword ptr [rdi]
	add rdi, r14
	imul r10d, r10d, 16777619
	jmp .Led551
.Led566:
	mov eax, ecx
	mov dword ptr [rbp - 80], ecx
	mov dword ptr [rbp - 76], r8d
	imul rax, rax, 224
	add r11, rax
	mov eax, r8d
	imul rax, rax, 112
	cmp r10d, dword ptr [rip + outfits_int_2dfae0]
	je .Led5e0
	mov dword ptr [rip + outfits_int_2dfae0], r10d
	vxorps xmm0, xmm0, xmm0
	mov ecx, dword ptr [rip + menu_frame_counter]
	vmovups ymmword ptr [rip + outfits_block_2df9e0], ymm0
	vmovups ymmword ptr [rip + outfits_block_2dfa00], ymm0
	vmovups ymmword ptr [rip + outfits_block_2dfa20], ymm0
	vmovups ymmword ptr [rip + outfits_block_2dfa40], ymm0
	vmovups ymmword ptr [rip + outfits_block_2dfa60], ymm0
	vmovups ymmword ptr [rip + outfits_block_2dfa80], ymm0
	vmovups ymmword ptr [rip + outfits_block_2dfaa0], ymm0
	vmovups ymmword ptr [rip + outfits_block_2dfac0], ymm0
	mov dword ptr [rip + outfits_int_2dfae4], ecx
.Led5e0:
	add r11, rax
	mov rax, qword ptr [rbp - 96]
	xor edx, edx
	lea r13, [rip + outfits_block_2df9e0]
	mov dword ptr [rbp - 72], r10d
	mov qword ptr [rbp - 56], r11
	lea rcx, [8*rax]
	push 1
	pop rax
	mov rbx, qword ptr [rbp - 64]
	xor r15d, r15d
	mov dword ptr [rbp - 68], eax
	mov qword ptr [rbp - 104], rcx
.Led611:
	cmp rcx, r15
	je .Led66a
	cmp byte ptr [r13], 0
	jne .Led65e
	mov rsi, qword ptr [rip + outfit_item_data_base]
	mov edi, dword ptr [rbx]
	mov r12, r14
	mov r14, rdx
	xor edx, edx
	add rsi, r15
	vzeroupper
	call get_outfit_data_record
	test eax, eax
	sete cl
	add cl, cl
	test eax, eax
	movzx ecx, cl
	push 1
	pop rdx
	cmovg ecx, edx
	mov rdx, r14
	shr eax, 31
	mov r14, r12
	mov byte ptr [r13], cl
	mov rcx, qword ptr [rbp - 104]
	add edx, eax
.Led65e:
	inc r13
	add rbx, r14
	add r15, 8
	jmp .Led611
.Led66a:
	test edx, edx
	je .Led686
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + outfits_int_2dfae4]
	xor r12d, r12d
	cmp eax, 60
	jb .Ledac6
.Led686:
	mov r13, qword ptr [rbp - 64]
	xor ebx, ebx
	xor r15d, r15d
	xor r12d, r12d
.Led692:
	cmp qword ptr [rbp - 96], r15
	je .Led704
	mov edi, dword ptr [r13]
	vzeroupper
	call does_clothing_item_exist
	lea rcx, [rip + outfits_block_2df9e0]
	mov cl, byte ptr [r15 + rcx]
	cmp cl, 1
	jne .Led6c1
	mov rdx, qword ptr [rip + outfit_item_data_base]
	mov rdx, qword ptr [rdx + 8*r15]
	jmp .Led6c3
.Led6c1:
	xor edx, edx
.Led6c3:
	mov rsi, qword ptr [rip + outfit_item_record_list]
	cmp cl, 1
	sete cl
	test rdx, rdx
	mov qword ptr [rsi + 8*r15], rdx
	setne dl
	test eax, eax
	sete sil
	and al, cl
	lea rcx, [rip + outfit_load_item_flags]
	add r13, r14
	and sil, dl
	mov byte ptr [r15 + rcx], al
	movzx eax, al
	inc r15
	movzx edx, sil
	add r12d, eax
	add ebx, edx
	jmp .Led692
.Led704:
	mov r13, qword ptr [rbp - 56]
	cmp byte ptr [r13 + 8], 0
	je .Led753
	mov eax, dword ptr [rbp - 72]
	cmp dword ptr [r13], eax
	jne .Led753
	mov r12d, dword ptr [rip + menu_frame_counter]
	mov r14d, dword ptr [r13 + 4]
	xor r15d, r15d
.Led726:
	movzx eax, byte ptr [r13 + 10]
	cmp r15, rax
	jae .Led979
	cmp dword ptr [rbp - 68], 0
	je .Led979
	mov rdi, qword ptr [r13 + 8*r15 + 16]
	vzeroupper
	call is_asset_loaded
	mov dword ptr [rbp - 68], eax
	inc r15
	jmp .Led726
.Led753:
	mov r15d, dword ptr [rbp - 80]
	test r12d, r12d
	je .Led852
	mov rdi, qword ptr [rip + outfit_asset_need_header]
	mov r13, qword ptr [rip + long_2dfb00]
	mov rdx, qword ptr [rbp - 64]
	xor ecx, ecx
	lea rax, [rdi + 12]
.Led778:
	cmp qword ptr [rbp - 96], rcx
	je .Led7ae
	and qword ptr [r13 + 8*rcx], 0
	lea rsi, [rip + outfit_load_item_flags]
	cmp byte ptr [rcx + rsi], 0
	je .Led795
	mov esi, dword ptr [rdx]
	jmp .Led797
.Led795:
	xor esi, esi
.Led797:
	mov dword ptr [rax - 12], esi
	and dword ptr [rax], 0
	and qword ptr [rax - 8], 0
	inc rcx
	add rax, 16
	add rdx, r14
	jmp .Led778
.Led7ae:
	mov r14d, dword ptr [rbp - 44]
	mov rdx, qword ptr [rip + outfit_asset_need_list]
	mov rcx, qword ptr [rip + long_2dfb18]
	mov esi, r14d
	vzeroupper
	call collect_item_asset_needs
	mov rdi, qword ptr [rip + outfit_asset_need_list]
	mov esi, r14d
	mov rdx, r13
	call resolve_item_variants
	mov rdi, qword ptr [rip + outfit_asset_need_header]
	mov rdx, qword ptr [rip + outfit_asset_need_list]
	xor eax, eax
	mov rcx, rdi
	mov rsi, rdx
.Led7f3:
	cmp rax, qword ptr [rbp - 96]
	je .Led829
	mov r8, qword ptr [r13 + 8*rax]
	xor r9d, r9d
.Led801:
	cmp r9, 4
	je .Led81c
	xor r10d, r10d
	test r8, r8
	jne .Led813
	mov r10d, dword ptr [rsi + 4*r9]
.Led813:
	mov dword ptr [rcx + 4*r9], r10d
	inc r9
	jmp .Led801
.Led81c:
	inc rax
	add rsi, 16
	add rcx, 16
	jmp .Led7f3
.Led829:
	mov r14d, dword ptr [rbp - 44]
	mov rcx, qword ptr [rip + long_2dfb18]
	mov esi, r14d
	call collect_item_asset_needs
	mov rdi, qword ptr [rip + outfit_asset_need_list]
	mov esi, r14d
	mov rdx, r13
	call resolve_item_variants
	mov r13, qword ptr [rbp - 56]
.Led852:
	cmp dword ptr [rbp - 84], 0
	mov byte ptr [r13 + 10], 0
	lea r13, [r13 + 16]
	jle .Led9e5
	mov esi, dword ptr [rbp - 44]
	xor edi, edi
	xor r15d, r15d
	xor r14d, r14d
.Led870:
	cmp r14d, 2
	jae .Led96b
	movsxd rax, r15d
	lea rcx, [rip + outfit_load_item_flags]
	cmp byte ptr [rax + rcx], 0
	je .Led8a4
	mov rcx, qword ptr [rip + long_2dfb00]
	mov r12, qword ptr [rcx + 8*rax]
	test r12, r12
	je .Led8db
	test r14d, r14d
	jne .Led8eb
	jmp .Led92c
.Led8a4:
	mov rcx, qword ptr [rip + outfit_item_record_list]
	mov r12, qword ptr [rcx + 8*rax]
	test r14d, r14d
	je .Led943
	mov eax, r15d
	imul eax, dword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 64]
	cdqe
	mov edi, dword ptr [rcx + 4*rax]
	vzeroupper
	call does_clothing_item_exist
	mov esi, dword ptr [rbp - 44]
	xor edi, edi
	test eax, eax
	jne .Led8eb
	jmp .Led92c
.Led8db:
	test r14d, r14d
	je .Led92c
	mov rcx, qword ptr [rip + outfit_item_record_list]
	mov r12, qword ptr [rcx + 8*rax]
.Led8eb:
	mov rax, qword ptr [rbp - 56]
	xor ecx, ecx
	movzx eax, byte ptr [rax + 10]
.Led8f5:
	cmp rax, rcx
	je .Led906
	cmp qword ptr [r13 + 8*rcx], r12
	je .Led90a
	inc rcx
	jmp .Led8f5
.Led906:
	mov cl, 1
	jmp .Led910
.Led90a:
	cmp rax, rcx
	sete cl
.Led910:
	test r12, r12
	je .Led92c
	cmp al, 11
	ja .Led92c
	test cl, cl
	je .Led92c
	mov rdx, qword ptr [rbp - 56]
	lea ecx, [rax + 1]
	mov byte ptr [rdx + 10], cl
	mov qword ptr [rdx + 8*rax + 16], r12
.Led92c:
	inc r15d
	xor eax, eax
	cmp r15d, esi
	setge al
	cmovge r15d, edi
	add r14d, eax
	jmp .Led870
.Led943:
	test r12, r12
	je .Led92c
	mov eax, r15d
	imul eax, dword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 64]
	cdqe
	mov edi, dword ptr [rcx + 4*rax]
	vzeroupper
	call does_clothing_item_exist
	mov esi, dword ptr [rbp - 44]
	xor edi, edi
	test eax, eax
	je .Led8eb
	jmp .Led92c
.Led96b:
	mov rax, qword ptr [rbp - 56]
	mov r15d, dword ptr [rbp - 80]
	movzx edx, byte ptr [rax + 10]
	jmp .Led9e7
.Led979:
	cmp dword ptr [rbp - 68], 0
	setne al
	sub r12d, r14d
	cmp r12d, 46
	setae dl
	test ebx, ebx
	je .Leda93
	cmp r12d, 150
	ja .Leda93
	and al, dl
	jne .Leda93
	cmp byte ptr [r13 + 9], 0
	sete al
	cmp r12d, 16
	setae cl
	xor r12d, r12d
	and cl, al
	cmp cl, 1
	jne .Ledac6
	lea rdi, [rip + aLoadingOutfit]
	mov byte ptr [r13 + 9], 1
	vzeroupper
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .Ledac6
.Led9e5:
	xor edx, edx
.Led9e7:
	mov ecx, dword ptr [rbp - 76]
	mov edi, r15d
	mov rsi, r13
	vzeroupper
	call hold_outfit_assets
	cmp dword ptr [rbp - 84], 1
	jne .Leda40
	test r15d, r15d
	jne .Leda40
	cmp dword ptr [rbp - 76], 0
	je .Leda40
	mov rax, qword ptr [rbp - 56]
	mov al, byte ptr [rax + 10]
	cmp al, 1
	jne .Leda47
	mov rax, qword ptr [rbp - 64]
	mov edi, dword ptr [rax]
	call get_item_category_hash
	mov edi, eax
	call get_category_layer_value
	test eax, eax
	je .Leda40
	mov rax, qword ptr [rbp - 64]
	mov edi, dword ptr [rax]
	call get_item_category_hash
	mov rsi, qword ptr [r13]
	mov edi, eax
	call pin_appearance_pack
.Leda40:
	mov rax, qword ptr [rbp - 56]
	mov al, byte ptr [rax + 10]
.Leda47:
	test al, al
	je .Leda68
	mov r9, qword ptr [r13]
	mov edx, dword ptr [rbp - 44]
	movzx ecx, al
	lea rdi, [rip + aItemLoadDOfDIt]
	mov esi, ebx
	mov r8d, r15d
	xor eax, eax
	call write_log_line
.Leda68:
	test ebx, ebx
	je .Leda89
	mov rcx, qword ptr [rbp - 56]
	mov eax, dword ptr [rbp - 72]
	xor r12d, r12d
	mov dword ptr [rcx], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rcx + 4], eax
	mov word ptr [rcx + 8], 1
	jmp .Ledac6
.Leda89:
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rax + 8], 0
	jmp .Ledac2
.Leda93:
	test ebx, ebx
	lea rax, [rip + data_247418]
	lea rsi, [rip + aDressingAnyway]
	lea rdi, [rip + aItemLoadSAfter]
	mov edx, r12d
	mov ecx, ebx
	cmove rsi, rax
	xor eax, eax
	vzeroupper
	call write_log_line
	mov byte ptr [r13 + 8], 0
.Ledac2:
	push 1
	pop r12
.Ledac6:
	mov eax, r12d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size load_outfit_items, . - load_outfit_items
.endif

// Tells whether a handle differs from the player's ped.
.ifndef FROM_C_is_not_player_ped
	.section .text.is_not_player_ped,"ax",@progbits
	.globl is_not_player_ped
	.type is_not_player_ped,@function
is_not_player_ped:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	lea rdi, [rbp - 32]
	lea rsi, [rbp - 44]
	call get_player_position
	mov ecx, eax
	push 1
	pop rax
	test ecx, ecx
	je .Ledb13
	mov rcx, qword ptr [rbp - 32]
	cmp rcx, qword ptr [rbx]
	jne .Ledb13
	mov rcx, qword ptr [rbp - 24]
	xor eax, eax
	cmp rcx, qword ptr [rbx + 8]
	setne al
.Ledb13:
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size is_not_player_ped, . - is_not_player_ped
.endif

// Returns the wear category 2 to 6 of an item.
.ifndef FROM_C_get_item_slot_category
	.section .text.get_item_slot_category,"ax",@progbits
	.globl get_item_slot_category
	.type get_item_slot_category,@function
get_item_slot_category:
	push rbp
	mov rbp, rsp
	call find_item_info_record
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	je .Ledb45
	test byte ptr [rcx + 19], 1
	jne .Ledb45
	movzx eax, byte ptr [rcx + 18]
	xor edx, edx
	lea ecx, [rax - 2]
	cmp cl, 5
	cmovb edx, eax
	movzx eax, dl
.Ledb45:
	pop rbp
	ret
	.size get_item_slot_category, . - get_item_slot_category
.endif

// Returns the category hash of a clothing item.
.ifndef FROM_C_get_item_category_hash
	.section .text.get_item_category_hash,"ax",@progbits
	.globl get_item_category_hash
	.type get_item_category_hash,@function
get_item_category_hash:
	push rbp
	mov rbp, rsp
	mov esi, edi
	mov eax, GAME_CODE_82DEB0
	mov edi, GAME_E95FB08
	call rax
	test rax, rax
	je .Ledb63
	mov eax, dword ptr [rax + 24]
	jmp .Ledb65
.Ledb63:
	xor eax, eax
.Ledb65:
	pop rbp
	ret
	.size get_item_category_hash, . - get_item_category_hash
.endif

// Looks up a byte for a category in the game's table.
.ifndef FROM_C_get_category_layer_value
	.section .text.get_category_layer_value,"ax",@progbits
	.globl get_category_layer_value
	.type get_category_layer_value,@function
get_category_layer_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_E95FC38
	call read_game_global_pointer
	movzx edx, word ptr [GAME_E95FC40]
	mov rcx, rax
	xor eax, eax
	xor esi, esi
.Ledb88:
	test rcx, rcx
	je .Ledba1
	cmp esi, edx
	jae .Ledba1
	cmp dword ptr [rcx], ebx
	je .Ledb9d
	inc esi
	add rcx, 40
	jmp .Ledb88
.Ledb9d:
	movzx eax, byte ptr [rcx + 32]
.Ledba1:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_category_layer_value, . - get_category_layer_value
.endif

// Applies an outfit to a ped without extra options.
.ifndef FROM_C_apply_outfit_to_ped
	.section .text.apply_outfit_to_ped,"ax",@progbits
	.globl apply_outfit_to_ped
	.type apply_outfit_to_ped,@function
apply_outfit_to_ped:
	xor edx, edx
	jmp apply_outfit_request
	.size apply_outfit_to_ped, . - apply_outfit_to_ped
.endif

// Checks that the game knows an item hash.
.ifndef FROM_C_does_clothing_item_exist
	.section .text.does_clothing_item_exist,"ax",@progbits
	.globl does_clothing_item_exist
	.type does_clothing_item_exist,@function
does_clothing_item_exist:
	push rbp
	mov rbp, rsp
	mov esi, edi
	mov eax, GAME_CODE_82DEB0
	mov edi, GAME_E95FB08
	call rax
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.size does_clothing_item_exist, . - does_clothing_item_exist
.endif

// Matches chosen items to the model's variants.
.ifndef FROM_C_resolve_item_variants
	.section .text.resolve_item_variants,"ax",@progbits
	.globl resolve_item_variants
	.type resolve_item_variants,@function
resolve_item_variants:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 72], rdi
	mov edi, GAME_B50C730
	mov rbx, rdx
	mov r12d, esi
	call read_game_global_pointer
	test rax, rax
	je .Lee1df
	mov r14, qword ptr [rax + 8]
	jmp .Lee1e2
.Lee1df:
	xor r14d, r14d
.Lee1e2:
	mov ecx, r12d
	lea r15, [rip + item_variant_choices]
	sar ecx, 31
	andn r13d, ecx, r12d
	xor ecx, ecx
.Lee1f6:
	cmp r13, rcx
	je .Lee205
	mov byte ptr [rcx + r15], 4
	inc rcx
	jmp .Lee1f6
.Lee205:
	xor r12d, r12d
	mov ecx, 0
	test rax, rax
	je .Lee214
	mov ecx, dword ptr [rax]
.Lee214:
	mov dword ptr [rbp - 52], ecx
.Lee217:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	mov eax, dword ptr [rbp - 52]
	je .Lee2fb
	cmp eax, 65536
	ja .Lee2fb
	cmp r12d, eax
	jae .Lee2fb
	mov qword ptr [rbp - 64], r14
	mov r14d, dword ptr [r14]
	mov qword ptr [rbp - 80], r12
	test r14d, r14d
	je .Lee27b
	mov rax, qword ptr [rbp - 64]
	mov r12, qword ptr [rax + 16]
	mov eax, dword ptr [rax + 12]
	cmp eax, 4096
	mov rdi, r12
	mov dword ptr [rbp - 48], eax
	setae byte ptr [rbp - 41]
	call is_valid_pointer
	test eax, eax
	mov r11, qword ptr [rbp - 72]
	sete al
	or al, byte ptr [rbp - 41]
	je .Lee28c
.Lee27b:
	mov r12, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 64]
	inc r12d
	add r14, 24
	jmp .Lee217
.Lee28c:
	mov eax, dword ptr [rbp - 48]
	shl r14, 32
	xor ecx, ecx
.Lee295:
	cmp rcx, rax
	je .Lee27b
	mov edx, ecx
	mov rsi, r11
	xor edi, edi
	shl edx, 5
.Lee2a4:
	cmp rdi, r13
	je .Lee2f6
	mov r9b, byte ptr [rdi + r15]
	xor r8d, r8d
.Lee2b0:
	movzx r10d, r9b
	cmp r8, r10
	jae .Lee2ed
	mov r10d, dword ptr [rsi + 4*r8]
	test r10d, r10d
	je .Lee2ed
	cmp r9b, 4
	jne .Lee2cf
	cmp qword ptr [rbx + 8*rdi], 0
	jne .Lee2ed
.Lee2cf:
	cmp dword ptr [r12 + rdx + 4], r10d
	jne .Lee2e8
	mov r9d, dword ptr [r12 + rdx]
	or r9, r14
	mov qword ptr [rbx + 8*rdi], r9
	mov r9d, r8d
	mov byte ptr [rdi + r15], r8b
.Lee2e8:
	inc r8
	jmp .Lee2b0
.Lee2ed:
	inc rdi
	add rsi, 16
	jmp .Lee2a4
.Lee2f6:
	inc rcx
	jmp .Lee295
.Lee2fb:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size resolve_item_variants, . - resolve_item_variants
.endif

// Finds an item's record in a table of 515 entries.
.ifndef FROM_C_find_item_info_record
	.section .text.find_item_info_record,"ax",@progbits
	.globl find_item_info_record
	.type find_item_info_record,@function
find_item_info_record:
	test edi, edi
	je .Lee3a4
	mov rcx, qword ptr [rip + item_info_records]
	mov edx, 516
	add rcx, -20
.Lee392:
	dec rdx
	je .Lee3a4
	lea rax, [rcx + 20]
	cmp dword ptr [rcx + 20], edi
	mov rcx, rax
	jne .Lee392
	ret
.Lee3a4:
	xor eax, eax
	ret
	.size find_item_info_record, . - find_item_info_record
.endif

// Dresses a ped with a ready outfit, preset or stored list of items.
.ifndef FROM_C_apply_outfit_request
	.section .text.apply_outfit_request,"ax",@progbits
	.globl apply_outfit_request
	.type apply_outfit_request,@function
apply_outfit_request:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	vxorps xmm0, xmm0, xmm0
	mov ebx, edx
	mov r15d, esi
	mov r12, rdi
	vmovups ymmword ptr [rbp - 208], ymm0
	vzeroupper
	call get_entity_from_handle
	mov r13, rax
	cmp r15d, -7
	jne .Lee41a
	mov rdi, r12
	call apply_pending_ready_outfit
	test eax, eax
	je .Lef392
	test ebx, ebx
	jne .Lee41a
	mov rdi, qword ptr [rip + ready_outfit_data]
	mov esi, dword ptr [rdi + 2040]
	push 2
	pop rdx
	push 1
	pop r14
	xor ecx, ecx
	mov r8d, r14d
	call load_outfit_items
	test eax, eax
	je .Leea47
.Lee41a:
	test r15d, r15d
	mov dword ptr [rbp - 44], r15d
	setns al
	cmp r15d, -3
	sete cl
	or cl, al
	mov eax, r15d
	mov qword ptr [rbp - 128], rax
	je .Lee44f
	mov r14d, ebx
	test r15d, r15d
	js .Lee464
	cmp r15d, 31
	jb .Lee483
	jne .Lee4a1
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .Lee4b7
.Lee44f:
	and dword ptr [rip + has_outfit_config_changed], 0
	test r13, r13
	jne .Lee555
	jmp .Lee5db
.Lee464:
	mov ecx, dword ptr [rip + outfit_apply_slot]
	mov rax, qword ptr [rip + swap_slot_table]
	imul rcx, rcx, 2308
	lea rbx, [rax + rcx + 12]
	mov r15d, dword ptr [rbx - 12]
	jmp .Lee4c0
.Lee483:
	mov rcx, qword ptr [rip + outfit_config_data]
	shl rax, 4
	lea rax, [rcx + rax + 16]
	movzx edx, word ptr [rax + 8]
	lea rbx, [rcx + 8*rdx + 3072]
	jmp .Lee4bb
.Lee4a1:
	imul rax, rax, 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 65792]
.Lee4b7:
	lea rbx, [rax + 16]
.Lee4bb:
	movzx r15d, word ptr [rax + 10]
.Lee4c0:
	mov rdi, r12
	call is_not_player_ped
	push 2
	pop rdx
	mov rdi, rbx
	mov esi, r15d
	mov ecx, eax
	xor r8d, r8d
	call load_outfit_items
	test eax, eax
	je .Lee513
	mov r15d, dword ptr [rbp - 44]
	test r15d, r15d
	sets al
	test r13, r13
	sete cl
	or cl, al
	jne .Lee542
	mov edi, r15d
	mov rsi, r12
	call submit_appearance_request
	xor ecx, ecx
	test eax, eax
	mov ebx, r14d
	setg cl
	mov dword ptr [rbp - 120], ecx
	mov dword ptr [rip + has_outfit_config_changed], ecx
	jmp .Lee55c
.Lee513:
	mov dword ptr [rip + outfit_request_countdown], 4
	mov ecx, dword ptr [rbp - 44]
	mov rax, qword ptr [r12]
	mov qword ptr [rip + outfit_target_ped_handle], rax
	mov rax, qword ptr [r12 + 8]
	mov dword ptr [rip + pending_ready_outfit_index], ecx
	mov qword ptr [rip + data_2d1680], rax
	jmp .Lef36c
.Lee542:
	and dword ptr [rip + has_outfit_config_changed], 0
	test r13, r13
	je .Lee5db
	mov ebx, r14d
.Lee555:
	mov dword ptr [rbp - 120], 0
.Lee55c:
	mov rdi, r12
	call capture_ped_appearance
	and dword ptr [rip + has_outfit_config_changed], 0
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	js .Lef394
	mov rax, qword ptr [r12]
	mov qword ptr [rbp - 144], r12
	mov qword ptr [rbp - 168], r13
	mov dword ptr [rbp - 68], ebx
	mov qword ptr [rip + outfit_target_ped_handle], rax
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rip + data_2d1680], rax
	cmp r15d, -6
	jne .Lee768
	mov rsi, qword ptr [rip + ped_appearance_data]
	mov dword ptr [rbp - 152], ecx
	push 1
	pop rdx
	mov rdi, r12
	call restore_stored_outfit_base
	mov r15, qword ptr [rip + ped_appearance_data]
	mov rdi, r12
	call get_entity_from_handle
	test rax, rax
	je .Lee5e7
	mov rbx, qword ptr [rax + 32]
	jmp .Lee5e9
.Lee5db:
	and dword ptr [rip + has_outfit_config_changed], 0
	jmp .Lef392
.Lee5e7:
	xor ebx, ebx
.Lee5e9:
	xor r14d, r14d
	cmp dword ptr [r15 + 108], 0
	je .Lee5fd
	mov rax, qword ptr [r15 + 112]
	mov qword ptr [rbp - 64], rax
	jmp .Lee605
.Lee5fd:
	mov qword ptr [rbp - 64], 0
.Lee605:
	and dword ptr [rbp - 240], 0
	mov r15d, dword ptr [rbp - 44]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Lee633
	mov edi, dword ptr [rbx + 104]
	lea rbx, [rbp - 240]
	mov rsi, rbx
	call get_ready_outfit_list
	mov r14d, dword ptr [rbx]
	jmp .Lee635
.Lee633:
	xor eax, eax
.Lee635:
	and dword ptr [rip + body_item_count], 0
	lea rcx, [rbp - 96]
	mov r12d, r14d
	mov dword ptr [rcx], 32
	lea rcx, [rax + 4]
	mov qword ptr [rbp - 104], rcx
	push 32
	pop rbx
	xor ecx, ecx
	xor r13d, r13d
	mov r14, rax
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 136], rax
.Lee66b:
	cmp r13d, 1
	ja .Lee72f
	test ecx, ecx
	jne .Lee72f
	mov rdi, r14
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	je .Lee727
	cmp r12d, 320
	ja .Lee727
	mov rax, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 104]
	xor r15d, r15d
	mov ecx, eax
.Lee6a9:
	cmp r15, r12
	jae .Lee71c
	test ecx, ecx
	jne .Lee71c
	test ebx, ebx
	je .Lee71c
	test r13d, r13d
	je .Lee6e1
.Lee6bb:
	mov edi, dword ptr [r14]
	xor esi, esi
	lea rdx, [rbp - 96]
	call collect_body_items
	mov eax, dword ptr [rip + body_item_count]
	mov ebx, dword ptr [rbp - 96]
	mov ecx, eax
	mov qword ptr [rbp - 56], rax
.Lee6d8:
	inc r15
	add r14, 32
	jmp .Lee6a9
.Lee6e1:
	mov dword ptr [rbp - 112], ebx
	mov ebx, r13d
	mov r13, r12
	mov r12, qword ptr [rbp - 64]
	mov rdi, r12
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	je .Lee711
	mov eax, dword ptr [r14 - 4]
	cmp eax, dword ptr [r12]
	mov r12, r13
	mov r13d, ebx
	mov ebx, dword ptr [rbp - 112]
	je .Lee6bb
	jmp .Lee6d8
.Lee711:
	mov r12, r13
	mov r13d, ebx
	mov ebx, dword ptr [rbp - 112]
	jmp .Lee6d8
.Lee71c:
	mov r15d, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 136]
.Lee727:
	inc r13d
	jmp .Lee66b
.Lee72f:
	mov r14, qword ptr [rbp - 64]
	mov ebx, ecx
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lee746
	mov edx, dword ptr [r14]
	jmp .Lee748
.Lee746:
	xor edx, edx
.Lee748:
	mov r12, qword ptr [rbp - 144]
	mov esi, ebx
	lea rdi, [rip + aResetBodyDStep]
	xor eax, eax
	call write_log_line
	mov ebx, dword ptr [rbp - 68]
	mov ecx, dword ptr [rbp - 152]
.Lee768:
	cmp r15d, -5
	jne .Lee86c
	mov rsi, qword ptr [rip + worn_item_buffer]
	mov rdi, r12
	call read_worn_items
	mov rbx, qword ptr [rip + worn_item_buffer]
	mov r14, qword ptr [rip + outfit_removed_kit_list]
	movsxd r12, eax
	xor r15d, r15d
	xor r13d, r13d
	add rbx, 8
.Lee79c:
	cmp r13, r12
	jge .Lee7d3
	cmp r15d, 64
	jge .Lee7d3
	mov edi, dword ptr [rbx]
	call find_item_info_record
	test rax, rax
	je .Lee7ca
	cmp byte ptr [rax + 18], 7
	jne .Lee7ca
	mov eax, dword ptr [rbx - 8]
	movsxd rcx, r15d
	inc r15d
	mov dword ptr [r14 + 4*rcx + 1532], eax
.Lee7ca:
	inc r13
	add rbx, 16
	jmp .Lee79c
.Lee7d3:
	mov eax, r15d
	mov r12, qword ptr [rbp - 144]
	xor r14d, r14d
	sar eax, 31
	andn ebx, eax, r15d
	mov r15d, dword ptr [rbp - 44]
.Lee7ec:
	cmp rbx, r14
	je .Lee813
	mov rax, qword ptr [rip + outfit_removed_kit_list]
	mov esi, dword ptr [rip + captured_outfit_header]
	mov rdi, r12
	mov edx, dword ptr [rax + 4*r14 + 1532]
	call remove_outfit_kit
	inc r14
	jmp .Lee7ec
.Lee813:
	mov rax, qword ptr [rip + ped_appearance_data]
	mov ebx, dword ptr [rbp - 68]
	mov edx, dword ptr [rax + 76]
	mov rcx, qword ptr [rax + 80]
	mov eax, 255
	cmp edx, eax
	cmovl eax, edx
	test rcx, rcx
	je .Lee862
	mov rdx, qword ptr [rip + outfit_work_buffer]
	mov esi, eax
	xor edi, edi
	sar esi, 31
	andn esi, esi, eax
.Lee846:
	cmp rsi, rdi
	je .Lee862
	mov r8d, dword ptr [rcx + 8*rdi]
	mov dword ptr [rdx + 8*rdi], r8d
	mov r8d, dword ptr [rcx + 8*rdi + 4]
	mov dword ptr [rdx + 8*rdi + 4], r8d
	inc rdi
	jmp .Lee846
.Lee862:
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
.Lee86c:
	cmp r15d, -7
	jne .Lee889
	mov rdi, r12
	mov esi, ebx
	call remove_conflicting_kits
	test eax, eax
	jne .Lef2ea
	jmp .Lef371
.Lee889:
	mov eax, ecx
	mov qword ptr [rbp - 152], rax
	cmp r15d, -2
	jne .Lee944
	xor eax, eax
	xor r15d, r15d
.Lee8a1:
	movsxd r14, eax
	mov qword ptr [rbp - 104], rax
	cmp r15, qword ptr [rbp - 152]
	je .Lee97c
	mov rax, qword ptr [rip + outfit_work_buffer]
	mov edi, dword ptr [rax + 8*r15]
	call get_item_category_hash
	mov edi, eax
	mov ebx, eax
	call find_item_info_record
	mov rcx, qword ptr [rip + outfit_removed_kit_list]
	xor esi, esi
	xor edx, edx
.Lee8d9:
	cmp rsi, r14
	jge .Lee8f2
	test dl, 1
	jne .Lee8f2
	cmp dword ptr [rcx + 4*rsi + 1020], ebx
	sete dl
	inc rsi
	jmp .Lee8d9
.Lee8f2:
	test rax, rax
	je .Lee938
	test byte ptr [rax + 19], 1
	jne .Lee938
	mov al, byte ptr [rax + 18]
	cmp al, 7
	jae .Lee910
	mov rdi, qword ptr [rbp - 104]
	cmp edi, 64
	setge al
	jmp .Lee923
.Lee910:
	mov rdi, qword ptr [rbp - 104]
	cmp al, 8
	setne al
	cmp edi, 64
	setge sil
	or dl, sil
.Lee923:
	or dl, al
	test dl, 1
	jne .Lee938
	inc edi
	mov dword ptr [rcx + 4*r14 + 1020], ebx
	mov qword ptr [rbp - 104], rdi
.Lee938:
	mov rax, qword ptr [rbp - 104]
	inc r15
	jmp .Lee8a1
.Lee944:
	mov ecx, dword ptr [rbp - 120]
	cmp r15d, -3
	sete al
	or al, cl
	test al, 1
	je .Leea7a
	test cl, cl
	je .Leed8b
	cmp r15d, 31
	jl .Leede0
	jne .Leefdd
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .Leeff4
.Lee97c:
	mov rbx, qword ptr [rbp - 104]
	mov r12, qword ptr [rip + outfit_removed_kit_list]
	xor r13d, r13d
	mov qword ptr [rbp - 56], r14
	mov r15d, ebx
.Lee991:
	movsxd rax, r15d
	mov qword ptr [rbp - 120], rax
	cmp r13, 2
	ja .Leea26
	cmp r15d, 63
	jg .Leea26
	lea r14, [r13 + 3]
	mov al, 1
	xor ebx, ebx
.Lee9b0:
	cmp rbx, qword ptr [rbp - 56]
	jge .Lee9df
	test al, 1
	je .Lee9df
	mov edi, dword ptr [r12 + 4*rbx + 1020]
	call find_item_info_record
	test rax, rax
	je .Lee9d8
	movzx eax, byte ptr [rax + 18]
	cmp r14, rax
	setne al
	jmp .Lee9da
.Lee9d8:
	mov al, 1
.Lee9da:
	inc rbx
	jmp .Lee9b0
.Lee9df:
	test al, 1
	je .Leea1a
	mov rbx, qword ptr [rbp - 104]
	cmp r13, 1
	jne .Lee9fe
	push 2
	pop rdi
	call get_random_below
	mov ecx, 2440237480
	test eax, eax
	jne .Leea09
.Lee9fe:
	lea rax, [rip + outfits_data_268378]
	mov ecx, dword ptr [rax + 4*r13]
.Leea09:
	mov rax, qword ptr [rbp - 120]
	inc r15d
	mov dword ptr [r12 + 4*rax + 1020], ecx
	jmp .Leea1e
.Leea1a:
	mov rbx, qword ptr [rbp - 104]
.Leea1e:
	inc r13
	jmp .Lee991
.Leea26:
	mov rax, qword ptr [rbp - 168]
	mov rax, qword ptr [rax + 32]
	test rax, rax
	je .Leeaa3
	xor ecx, ecx
	test byte ptr [rax + 660], 4
	sete cl
	mov dword ptr [rbp - 68], ecx
	jmp .Leeaa9
.Leea47:
	mov dword ptr [rip + outfit_request_countdown], 4
	mov rax, qword ptr [r12]
	mov qword ptr [rip + outfit_target_ped_handle], rax
	mov rax, qword ptr [r12 + 8]
	mov dword ptr [rip + pending_ready_outfit_index], 4294967289
	mov qword ptr [rip + data_2d1680], rax
	mov eax, r14d
	jmp .Lef394
.Leea7a:
	mov rax, qword ptr [rbp - 128]
	test r15d, r15d
	js .Leedad
	cmp r15d, 31
	jb .Leedc2
	jne .Leee0b
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .Leee21
.Leeaa3:
	push 1
	pop rax
	mov dword ptr [rbp - 68], eax
.Leeaa9:
	mov rax, qword ptr [GAME_E95FB18]
	mov rdx, qword ptr [GAME_E95FB28]
	xor ecx, ecx
	lea rsi, [rip + random_outfit_choices]
	mov qword ptr [rbp - 136], rax
	mov eax, dword ptr [GAME_E95FB20]
	mov dword ptr [rbp - 156], eax
	mov eax, r15d
	sar eax, 31
	andn r15d, eax, r15d
	mov eax, r15d
	add eax, eax
.Leeae6:
	cmp rax, rcx
	je .Leeaff
	and word ptr [rcx + rsi], 0
	and dword ptr [r12 + 2*rcx + 1276], 0
	add rcx, 2
	jmp .Leeae6
.Leeaff:
	mov eax, dword ptr [rip + outfit_random_state]
	mov ecx, 625341585
	test eax, eax
	cmovne ecx, eax
	imul eax, dword ptr [rip + menu_frame_counter], 2654435761
	xor eax, ecx
	cmp qword ptr [rbp - 136], 0
	mov dword ptr [rip + outfit_random_state], eax
	sete al
	cmp dword ptr [rbp - 156], 65537
	setae cl
	or cl, al
	jne .Leec41
	xor eax, eax
.Leeb43:
	test rdx, rdx
	je .Leec41
	cmp eax, dword ptr [rbp - 156]
	jae .Leec41
	xor r14d, r14d
	mov qword ptr [rbp - 168], rax
	mov qword ptr [rbp - 64], rdx
.Leeb66:
	cmp r14, 16
	je .Leec28
	cmp byte ptr [rdx + r14], 0
	js .Leec20
	imul rax, r14, 12
	mov qword ptr [rbp - 112], rax
	mov eax, dword ptr [rdx + rax + 20]
	imul rbx, rax, 88
	add rbx, qword ptr [rbp - 136]
	xor eax, eax
.Leeb94:
	cmp r15, rax
	je .Leec20
	mov edi, dword ptr [rbx + 24]
	lea r13, [rax + 1]
	cmp edi, dword ptr [r12 + 4*rax + 1020]
	mov rax, r13
	jne .Leeb94
	call find_item_info_record
	mov rdx, qword ptr [rbp - 64]
	test rax, rax
	je .Leebc5
	test byte ptr [rax + 19], 4
	jne .Leebd6
.Leebc5:
	mov rdi, rbx
	call classify_item_tags
	mov rdx, qword ptr [rbp - 64]
	cmp eax, dword ptr [rbp - 68]
	jne .Leec20
.Leebd6:
	mov rax, qword ptr [rbp - 112]
	mov edi, dword ptr [rdx + rax + 16]
	call is_hash_in_sorted_list
	mov rdx, qword ptr [rbp - 64]
	test eax, eax
	jne .Leec20
	lea rcx, [rip + random_outfit_choices]
	movzx eax, word ptr [rcx + 2*r13 - 2]
	inc eax
	movzx edi, ax
	mov word ptr [rcx + 2*r13 - 2], ax
	call get_random_below
	mov rdx, qword ptr [rbp - 64]
	test eax, eax
	jne .Leec20
	mov rax, qword ptr [rbp - 112]
	mov eax, dword ptr [rdx + rax + 16]
	mov dword ptr [r12 + 4*r13 + 1272], eax
.Leec20:
	inc r14
	jmp .Leeb66
.Leec28:
	mov rax, qword ptr [rbp - 168]
	mov rbx, qword ptr [rbp - 104]
	add rdx, 208
	inc eax
	jmp .Leeb43
.Leec41:
	mov eax, ebx
	xor r14d, r14d
	lea r12, [rbp - 208]
	sar eax, 31
	andn ebx, eax, ebx
.Leec55:
	cmp r14, qword ptr [rbp - 152]
	je .Leed1f
	mov rax, qword ptr [rip + outfit_work_buffer]
	mov edi, dword ptr [rax + 8*r14]
	call get_item_category_hash
	mov r13d, eax
	xor r15d, r15d
.Leec78:
	cmp rbx, r15
	je .Leed17
	mov rax, qword ptr [rip + outfit_removed_kit_list]
	cmp dword ptr [rax + 4*r15 + 1020], r13d
	jne .Leed0f
	mov eax, dword ptr [rax + 4*r15 + 1276]
	test rax, rax
	je .Leed0f
	mov rcx, qword ptr [rip + outfit_work_buffer]
	cmp eax, dword ptr [rcx + 8*r14]
	je .Leed0f
	mov ecx, dword ptr [rip + captured_outfit_header]
	and qword ptr [rbp - 208], 0
	mov edi, NATIVE_INSERT_OUTFIT_COLLECTION_ITEM
	lea rsi, [rbp - 96]
	mov qword ptr [rbp - 96], rcx
	movabs rcx, 4963561144116576256
	or rax, rcx
	mov qword ptr [rbp - 88], rax
	push 2
	pop rdx
	mov rcx, r12
	call call_native_guarded
	test byte ptr [rbp - 208], 1
	je .Leed0f
	mov rax, qword ptr [rip + outfit_work_buffer]
	mov edi, NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM
	lea rsi, [rbp - 96]
	mov eax, dword ptr [rax + 8*r14]
	mov qword ptr [rbp - 88], rax
	push 2
	pop rdx
	mov rcx, r12
	call call_native_guarded
.Leed0f:
	inc r15
	jmp .Leec78
.Leed17:
	inc r14
	jmp .Leec55
.Leed1f:
	lea rbx, [rbp - 96]
	push 2
	pop r15
	mov r14, qword ptr [rbp - 56]
	lea r12, [rbp - 208]
.Leed32:
	cmp r14, qword ptr [rbp - 120]
	jge .Lef1dc
	mov rax, qword ptr [rip + outfit_removed_kit_list]
	mov eax, dword ptr [rax + 4*r14 + 1276]
	test rax, rax
	je .Leed86
	mov ecx, dword ptr [rip + captured_outfit_header]
	and qword ptr [rbp - 208], 0
	movabs rsi, 4963561144116576256
	mov edi, NATIVE_INSERT_OUTFIT_COLLECTION_ITEM
	mov edx, r15d
	or rax, rsi
	mov rsi, rbx
	mov qword ptr [rbp - 96], rcx
	mov rcx, r12
	mov qword ptr [rbp - 88], rax
	call call_native_guarded
.Leed86:
	inc r14
	jmp .Leed32
.Leed8b:
	mov ecx, dword ptr [rip + outfit_apply_slot]
	mov rax, qword ptr [rip + swap_slot_table]
	imul rcx, rcx, 2308
	lea r14, [rax + rcx + 12]
	mov ebx, dword ptr [r14 - 12]
	jmp .Lef008
.Leedad:
	cmp r15d, -6
	jne .Leee04
	mov ecx, dword ptr [rip + body_item_count]
	lea r14, [rip + body_item_pairs]
	jmp .Leee29
.Leedc2:
	mov rcx, qword ptr [rip + outfit_config_data]
	shl rax, 4
	lea rax, [rcx + rax + 16]
	movzx edx, word ptr [rax + 8]
	lea r14, [rcx + 8*rdx + 3072]
	jmp .Leee25
.Leede0:
	mov rcx, qword ptr [rip + outfit_config_data]
	movsxd rax, r15d
	shl rax, 4
	lea rax, [rcx + rax + 16]
	movzx edx, word ptr [rax + 8]
	lea r14, [rcx + 8*rdx + 3072]
	jmp .Leeff8
.Leee04:
	xor r14d, r14d
	xor ecx, ecx
	jmp .Leee29
.Leee0b:
	imul rax, rax, 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 65792]
.Leee21:
	lea r14, [rax + 16]
.Leee25:
	movzx ecx, word ptr [rax + 10]
.Leee29:
	mov eax, ecx
	xor r12d, r12d
	xor r15d, r15d
	mov dword ptr [rbp - 56], ecx
	sar eax, 31
	andn ebx, eax, ecx
.Leee3c:
	movsxd r13, r12d
	cmp rbx, r15
	je .Leeeb8
	mov eax, dword ptr [r14 + 8*r15]
	mov ecx, eax
	and ecx, 4294966272
	cmp ecx, 4042326016
	je .Leeeb3
	mov ecx, dword ptr [rip + captured_outfit_header]
	mov edi, NATIVE_INSERT_OUTFIT_COLLECTION_ITEM
	lea rsi, [rbp - 96]
	mov qword ptr [rbp - 96], rcx
	mov ecx, dword ptr [r14 + 8*r15 + 4]
	and qword ptr [rbp - 208], 0
	shl rcx, 32
	or rcx, rax
	mov qword ptr [rbp - 88], rcx
	push 2
	pop rdx
	lea rcx, [rbp - 208]
	call call_native_guarded
	test byte ptr [rbp - 208], 1
	je .Leeeb3
	mov edi, dword ptr [r14 + 8*r15]
	call get_item_category_hash
	mov rcx, qword ptr [rip + outfit_removed_kit_list]
	lea r12d, [r13 + 1]
	mov dword ptr [rcx + 4*r13], eax
.Leeeb3:
	inc r15
	jmp .Leee3c
.Leeeb8:
	movsxd r12, dword ptr [rbp - 56]
	xor ecx, ecx
	mov qword ptr [rbp - 112], r13
.Leeec2:
	cmp rcx, qword ptr [rbp - 152]
	je .Lef1dc
	mov rax, qword ptr [rip + outfit_work_buffer]
	cmp dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 56], rcx
	mov r15d, dword ptr [rax + 8*rcx]
	setns r13b
	mov edi, r15d
	call get_item_category_hash
	test eax, eax
	mov ebx, eax
	setne cl
	xor eax, eax
	or cl, r13b
	mov r13, qword ptr [rbp - 112]
.Leeefe:
	cmp rax, r12
	jge .Leef14
	test cl, 1
	je .Leef14
	cmp dword ptr [r14 + 8*rax], r15d
	setne cl
	inc rax
	jmp .Leeefe
.Leef14:
	push 1
	pop rax
	test cl, 1
	je .Leef4b
	mov edi, ebx
	call get_category_layer_value
	test eax, eax
	je .Leef49
	mov rcx, qword ptr [rip + outfit_removed_kit_list]
	xor edx, edx
	push 1
	pop rax
.Leef33:
	cmp rdx, r13
	jge .Leef4b
	test eax, eax
	je .Leef4b
	xor eax, eax
	cmp dword ptr [rcx + 4*rdx], ebx
	setne al
	inc rdx
	jmp .Leef33
.Leef49:
	xor eax, eax
.Leef4b:
	mov ecx, dword ptr [rbp - 44]
	cmp ecx, -5
	jne .Leef67
	mov edi, ebx
	call find_item_info_record
	test rax, rax
	je .Leefd1
	cmp byte ptr [rax + 18], 7
	je .Leefab
	jmp .Leefd1
.Leef67:
	cmp ecx, -6
	jne .Leef8f
	mov edi, ebx
	call is_listed_body_item
	xor eax, 1
	xor ecx, ecx
.Leef78:
	cmp rcx, r12
	jge .Leef8f
	test eax, eax
	jne .Leef8f
	xor eax, eax
	cmp dword ptr [r14 + 8*rcx], r15d
	sete al
	inc rcx
	jmp .Leef78
.Leef8f:
	test eax, eax
	jne .Leefd1
	cmp dword ptr [rbp - 44], -4
	jb .Leefab
	mov edi, ebx
	call find_item_info_record
	test rax, rax
	je .Leefd1
	test byte ptr [rax + 19], 1
	jne .Leefd1
.Leefab:
	mov eax, dword ptr [rip + captured_outfit_header]
	mov edi, NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM
	lea rsi, [rbp - 96]
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 88], r15
	push 2
	pop rdx
	lea rcx, [rbp - 208]
	call call_native_guarded
.Leefd1:
	mov rcx, qword ptr [rbp - 56]
	inc rcx
	jmp .Leeec2
.Leefdd:
	imul rax, qword ptr [rbp - 128], 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 65792]
.Leeff4:
	lea r14, [rax + 16]
.Leeff8:
	mov rdi, qword ptr [rip + ped_appearance_data]
	movzx ebx, word ptr [rax + 10]
	call copy_base_outfit_requests
.Lef008:
	mov rax, qword ptr [rip + ped_appearance_data]
	xor r12d, r12d
	mov dword ptr [rbp - 64], ebx
	mov qword ptr [rbp - 56], r14
	and dword ptr [rax + 76], 0
	mov eax, ebx
	sar eax, 31
	andn ecx, eax, ebx
	mov qword ptr [rbp - 112], rcx
.Lef02b:
	cmp r12, rcx
	je .Lef17d
	mov ebx, dword ptr [r14 + 8*r12]
	mov eax, ebx
	and eax, 4294966272
	cmp eax, 4042326016
	je .Lef150
	mov r14d, dword ptr [r14 + 8*r12 + 4]
	cmp r15d, 31
	jne .Lef0e3
	test r14d, r14d
	mov eax, 1155669136
	mov r15d, GAME_E95FB08
	cmove r14d, eax
.Lef06b:
	mov r13, r15
	add r15, 48
	cmp r15, GAME_E95FB98
	je .Lef0e8
	mov rdi, r13
	mov esi, ebx
	mov eax, GAME_CODE_82DEB0
	call rax
	test rax, rax
	je .Lef06b
	xor r15d, r15d
.Lef08f:
	test rax, rax
	je .Lef158
	cmp r15d, 7
	ja .Lef158
	mov ecx, dword ptr [rax + 12]
	cmp ecx, 63
	ja .Lef0c9
	mov rdx, qword ptr [rax + 16]
	xor esi, esi
.Lef0b0:
	test rdx, rdx
	je .Lef0c9
	cmp esi, ecx
	jae .Lef0c9
	cmp dword ptr [rdx], r14d
	je .Lef12a
	inc esi
	add rdx, 184
	jmp .Lef0b0
.Lef0c9:
	mov esi, dword ptr [rax + 4]
	test esi, esi
	je .Lef0dc
	mov rdi, r13
	mov eax, GAME_CODE_82DEB0
	call rax
	jmp .Lef0de
.Lef0dc:
	xor eax, eax
.Lef0de:
	inc r15d
	jmp .Lef08f
.Lef0e3:
	mov r13d, r14d
	jmp .Lef131
.Lef0e8:
	mov eax, dword ptr [rip + captured_outfit_header]
	mov rcx, qword ptr [rbp - 56]
	shl r14, 32
	mov edi, NATIVE_INSERT_OUTFIT_COLLECTION_ITEM
	lea rsi, [rbp - 96]
	mov qword ptr [rbp - 96], rax
	mov eax, dword ptr [rcx + 8*r12]
	or r14, rax
	mov qword ptr [rbp - 88], r14
	mov r14, rcx
	push 2
	pop rdx
	lea rcx, [rbp - 208]
	call call_native_guarded
	mov r15d, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 112]
	jmp .Lef150
.Lef12a:
	mov r13d, r14d
.Lef12d:
	mov r15d, dword ptr [rbp - 44]
.Lef131:
	mov r14, qword ptr [rbp - 56]
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov edx, r13d
	mov esi, dword ptr [r14 + 8*r12]
	call append_item_to_list
	mov rcx, qword ptr [rbp - 112]
	test eax, eax
	je .Lef17d
.Lef150:
	inc r12
	jmp .Lef02b
.Lef158:
	mov r13d, 1155669136
	cmp r14d, 1155669136
	je .Lef12d
	mov edx, r14d
	lea rdi, [rip + aXmlOutfitXVari]
	mov rsi, rbx
	xor eax, eax
	call write_log_line
	jmp .Lef12d
.Lef17d:
	mov rax, qword ptr [rip + ped_appearance_data]
	mov ecx, dword ptr [rax + 108]
	test ecx, ecx
	je .Lef1b2
	cmp byte ptr [rbp - 120], 0
	lea rdx, [rip + outfits_data_24ba1e]
	lea rsi, [rip + aSoftSwap]
	mov rax, qword ptr [rax + 112]
	cmovne rsi, rdx
	mov edx, dword ptr [rbp - 64]
	test rax, rax
	je .Lef1cb
	mov r8, qword ptr [rax]
	jmp .Lef1ce
.Lef1b2:
	cmp byte ptr [rbp - 120], 0
	mov edx, dword ptr [rbp - 64]
	lea rax, [rip + outfits_data_24ba1e]
	lea rsi, [rip + aSoftSwap]
	cmovne rsi, rax
.Lef1cb:
	xor r8d, r8d
.Lef1ce:
	lea rdi, [rip + aSDressDStoredI]
	xor eax, eax
	call write_log_line
.Lef1dc:
	mov r15d, dword ptr [rbp - 44]
	test r15d, r15d
	js .Lef1fd
	mov r12, qword ptr [rbp - 144]
	cmp r15d, 31
	jb .Lef242
	jne .Lef258
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .Lef26f
.Lef1fd:
	mov r12, qword ptr [rbp - 144]
	cmp r15d, -3
	jne .Lef2ea
	mov ecx, dword ptr [rip + outfit_apply_slot]
	mov rax, qword ptr [rip + swap_slot_table]
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov esi, dword ptr [rip + captured_outfit_header]
	imul rcx, rcx, 2308
	lea rdx, [rax + rcx + 2052]
	mov ecx, dword ptr [rdx - 2048]
	jmp .Lef2e5
.Lef242:
	mov rcx, qword ptr [rbp - 128]
	mov rax, qword ptr [rip + outfit_config_data]
	shl rcx, 4
	lea rax, [rax + rcx + 16]
	jmp .Lef26f
.Lef258:
	imul rax, qword ptr [rbp - 128], 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 65792]
.Lef26f:
	mov rbx, qword ptr [rax]
	lea rdi, [rip + outfit_target_ped_handle]
	call get_ped_model_key
	cmp rbx, rax
	jne .Lef2ea
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov esi, dword ptr [rip + captured_outfit_header]
	cmp r15d, 31
	jb .Lef2a5
	mov rax, qword ptr [rbp - 128]
	jne .Lef2c7
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .Lef2dd
.Lef2a5:
	mov rax, qword ptr [rbp - 128]
	mov rcx, qword ptr [rip + outfit_config_data]
	shl rax, 4
	lea rax, [rcx + rax + 16]
	movzx edx, word ptr [rax + 8]
	lea rdx, [rcx + 8*rdx + 3072]
	jmp .Lef2e1
.Lef2c7:
	imul rax, rax, 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 65792]
.Lef2dd:
	lea rdx, [rax + 16]
.Lef2e1:
	movzx ecx, word ptr [rax + 10]
.Lef2e5:
	call restore_outfit_tag_maps
.Lef2ea:
	mov edi, dword ptr [rip + captured_outfit_header]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	push 6
	pop rsi
	mov eax, GAME_CODE_6048470
	vzeroupper
	call rax
	test al, al
	je .Lef371
	mov rax, qword ptr [rip + ped_appearance_data]
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [rip + captured_outfit_block], xmm0
	mov dword ptr [rip + outfit_request_countdown], 3
	and dword ptr [rip + stored_look_check_frames], 0
	test r15d, r15d
	push -1
	pop rax
	cmovns eax, r15d
	inc eax
	mov dword ptr [rip + outfit_retry_schedule], eax
	and dword ptr [rip + data_2d16b4], 0
	mov rax, qword ptr [r12]
	mov qword ptr [rip + worn_items_source], rax
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rip + outfits_long_2d16c0], rax
.Lef36c:
	push 1
	pop rax
	jmp .Lef394
.Lef371:
	mov eax, dword ptr [rip + captured_outfit_header]
	lea rsi, [rbp - 96]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	lea rcx, [rbp - 208]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	call call_native_guarded
.Lef392:
	xor eax, eax
.Lef394:
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_outfit_request, . - apply_outfit_request
.endif

// Applies the waiting outfit again if the ped is still the right one.
.ifndef FROM_C_apply_pending_ready_outfit
	.section .text.apply_pending_ready_outfit,"ax",@progbits
	.globl apply_pending_ready_outfit
	.type apply_pending_ready_outfit,@function
apply_pending_ready_outfit:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rax, qword ptr [rip + ready_outfit_data]
	mov r14, rdi
	cmp dword ptr [rax + 2048], 0
	je .Lef3ee
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .Lef426
	mov rdi, r14
.Lef3d4:
	call get_ped_model_key
	mov rcx, qword ptr [rip + ready_outfit_data]
	xor ebx, ebx
	cmp rax, qword ptr [rcx + 2056]
	sete bl
	jmp .Lef428
.Lef3ee:
	push 16
	pop rdi
	call take_button_press
	xor ebx, ebx
	test eax, eax
	jne .Lef428
	lea rdi, [rbp - 32]
	lea rsi, [rbp - 44]
	call get_player_position
	test eax, eax
	je .Lef428
	mov rax, qword ptr [rbp - 32]
	cmp rax, qword ptr [r14]
	jne .Lef428
	mov rax, qword ptr [rbp - 24]
	cmp rax, qword ptr [r14 + 8]
	jne .Lef428
	lea rdi, [rbp - 32]
	jmp .Lef3d4
.Lef426:
	xor ebx, ebx
.Lef428:
	mov eax, ebx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size apply_pending_ready_outfit, . - apply_pending_ready_outfit
.endif

// Builds an appearance request from a list and hands it on.
.ifndef FROM_C_submit_appearance_request
	.section .text.submit_appearance_request,"ax",@progbits
	.globl submit_appearance_request
	.type submit_appearance_request,@function
submit_appearance_request:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r15d, edi
	mov rdi, rsi
	mov rbx, rsi
	call get_entity_from_handle
	test rax, rax
	je .Lef45d
	mov r14, qword ptr [rax + 32]
	jmp .Lef460
.Lef45d:
	xor r14d, r14d
.Lef460:
	cmp r15d, 35
	jl .Lef495
	mov eax, r15d
	mov rcx, qword ptr [rip + outfit_base_records]
	mov rsi, rbx
	imul rax, rax, 160
	lea rdi, [rcx + rax - 5584]
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp hold_outfit_base
.Lef495:
	movsxd r12, r15d
	mov r13d, r15d
	cmp r15d, 31
	jl .Lef4ac
	jne .Lef4c1
	mov rax, qword ptr [rip + captured_outfit_buffer]
	jmp .Lef4d7
.Lef4ac:
	mov rax, qword ptr [rip + outfit_config_data]
	mov rcx, r12
	shl rcx, 4
	lea rax, [rax + rcx + 16]
	jmp .Lef4d7
.Lef4c1:
	imul rax, r13, 2056
	mov rcx, qword ptr [rip + outfit_preset_records]
	lea rax, [rcx + rax - 65792]
.Lef4d7:
	cmp dword ptr [rax + 12], 0
	je .Lef502
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lef502
	mov rdi, rbx
	call get_ped_model_key
	cmp r15d, 31
	jl .Lef508
	jne .Lef51d
	mov rcx, qword ptr [rip + captured_outfit_buffer]
	jmp .Lef533
.Lef502:
	xor edx, edx
	xor eax, eax
	jmp .Lef540
.Lef508:
	mov rcx, qword ptr [rip + outfit_config_data]
	mov rdx, r12
	shl rdx, 4
	lea rcx, [rcx + rdx + 16]
	jmp .Lef533
.Lef51d:
	imul rcx, r13, 2056
	mov rdx, qword ptr [rip + outfit_preset_records]
	lea rcx, [rdx + rcx - 65792]
.Lef533:
	mov esi, dword ptr [rcx + 12]
	mov ecx, GAME_CODE_2EC0430
	mov rdi, rax
	call rcx
.Lef540:
	cmp r15d, 31
	jl .Lef551
	jne .Lef563
	mov rsi, qword ptr [rip + captured_outfit_buffer]
	jmp .Lef579
.Lef551:
	mov rcx, qword ptr [rip + outfit_config_data]
	shl r12, 4
	lea rsi, [rcx + r12 + 16]
	jmp .Lef579
.Lef563:
	imul rcx, r13, 2056
	mov rsi, qword ptr [rip + outfit_preset_records]
	lea rsi, [rsi + rcx - 65792]
.Lef579:
	push -1
	pop rcx
	test rax, rax
	je .Lef5c4
	cmp dword ptr [rsi + 12], eax
	jne .Lef5c4
	mov rsi, rax
	shr rsi, 32
	cmp dword ptr [r14 + 104], esi
	jne .Lef5c4
	lea rdi, [rbp - 112]
	vxorps xmm0, xmm0, xmm0
	mov rsi, rbx
	mov qword ptr [rdi], 1
	vmovups ymmword ptr [rdi + 24], ymm0
	vmovups ymmword ptr [rdi + 40], ymm0
	mov qword ptr [rdi + 8], rax
	mov dword ptr [rdi + 16], edx
	and dword ptr [rdi + 20], 0
	vzeroupper
	call hold_outfit_base
	mov ecx, eax
.Lef5c4:
	mov eax, ecx
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size submit_appearance_request, . - submit_appearance_request
.endif

// Reads a ped's current items into a list through a new request.
.ifndef FROM_C_capture_ped_appearance
	.section .text.capture_ped_appearance,"ax",@progbits
	.globl capture_ped_appearance
	.type capture_ped_appearance,@function
capture_ped_appearance:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	lea rbx, [rbp - 64]
	mov r14, rdi
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rbx]
	mov dword ptr [rip + captured_outfit_header], eax
	push -1
	pop rbx
	cmp ax, -1
	je .Lef6ec
	movzx ecx, ax
	lea r15, [rbp - 64]
	lea rsi, [rbp - 96]
	mov eax, eax
	shl ecx, 7
	add rcx, GAME_B506570
	mov qword ptr [rip + ped_appearance_data], rcx
	vmovups xmm0, xmmword ptr [r14]
	and qword ptr [r15], 0
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	mov edi, NATIVE_COPY_PED_OUTFIT_TO_COLLECTION
	mov rcx, r15
	call call_native_guarded
	test byte ptr [r15], 1
	mov dl, 1
	je .Lef677
	mov esi, dword ptr [rip + captured_outfit_header]
	mov rdi, r14
	call capture_and_repair_outfit
	test byte ptr [rbp - 64], 1
	sete dl
.Lef677:
	mov rax, qword ptr [rip + ped_appearance_data]
	mov rcx, qword ptr [rax + 80]
	mov eax, dword ptr [rax + 76]
	test rcx, rcx
	sete sil
	or sil, dl
	lea edx, [rax - 256]
	cmp edx, 4294967041
	setb dl
	or dl, sil
	je .Lef6c3
	mov eax, dword ptr [rip + captured_outfit_header]
	lea rsi, [rbp - 96]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	call call_native_guarded
	jmp .Lef6ec
.Lef6c3:
	mov rsi, qword ptr [rip + outfit_work_buffer]
	mov edx, eax
	xor edi, edi
.Lef6ce:
	cmp rdx, rdi
	je .Lef6ea
	mov r8d, dword ptr [rcx + 8*rdi]
	mov dword ptr [rsi + 8*rdi], r8d
	mov r8d, dword ptr [rcx + 8*rdi + 4]
	mov dword ptr [rsi + 8*rdi + 4], r8d
	inc rdi
	jmp .Lef6ce
.Lef6ea:
	mov ebx, eax
.Lef6ec:
	mov eax, ebx
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size capture_ped_appearance, . - capture_ped_appearance
.endif

// Puts a model's stored base outfit back.
.ifndef FROM_C_restore_stored_outfit_base
	.section .text.restore_stored_outfit_base,"ax",@progbits
	.globl restore_stored_outfit_base
	.type restore_stored_outfit_base,@function
restore_stored_outfit_base:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13d, edx
	mov r14, rsi
	mov r15, rdi
	call get_entity_from_handle
	xor ebx, ebx
	test rax, rax
	je .Lef725
	mov r12, qword ptr [rax + 32]
	jmp .Lef728
.Lef725:
	xor r12d, r12d
.Lef728:
	mov rdi, r15
	call get_model_hash_by_handle
	mov rdi, r12
	mov qword ptr [rbp - 48], rax
	call is_valid_pointer
	test eax, eax
	je .Lef745
	mov ebx, dword ptr [r12 + 104]
.Lef745:
	mov rax, r14
	mov r14d, dword ptr [r14 + 108]
	mov qword ptr [rbp - 64], rax
	test r14d, r14d
	je .Lef75b
	mov r12, qword ptr [rax + 112]
	jmp .Lef75e
.Lef75b:
	xor r12d, r12d
.Lef75e:
	mov rdi, r15
	call select_outfit_base_slot
	cmp dword ptr [rip + has_outfit_config_changed], 0
	je .Lef77e
.Lef76f:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lef77e:
	mov r15d, ebx
	push 1
	pop rbx
	test r12, r12
	je .Lef7d5
	test r15d, r15d
	je .Lef7d5
	mov eax, dword ptr [r12 + 4]
	mov rsi, qword ptr [rbp - 48]
	cmp eax, r15d
	je .Lef7d9
	mov rcx, qword ptr [rip + local_player_slot_table]
	cmp eax, dword ptr [rcx + 8]
	je .Lef7ad
	cmp eax, dword ptr [rcx + 20]
	jne .Lef7d9
.Lef7ad:
	mov r13, rsi
	mov rsi, qword ptr [r12]
	mov edx, dword ptr [r12 + 8]
	lea rdi, [rip + aOutfitBaseXXIs]
	mov rcx, r15
	xor eax, eax
	xor r14d, r14d
	call write_log_line
	mov rsi, r13
	mov r13d, ebx
	jmp .Lef7d9
.Lef7d5:
	mov rsi, qword ptr [rbp - 48]
.Lef7d9:
	test r14d, r14d
	lea rdx, [rip + outfit_base_slots]
	setne al
	test r13d, r13d
	sete cl
	or cl, al
	jne .Lef809
	mov eax, dword ptr [rip + active_outfit_base_slot]
	imul rax, rax, 96
	cmp dword ptr [rax + rdx + 8], 0
	je .Lef810
	add rax, rdx
	cmp qword ptr [rax], r15
	jne .Lef810
.Lef809:
	xor edi, edi
	xor r13d, r13d
	jmp .Lef830
.Lef810:
	mov eax, GAME_CODE_2EC0430
	mov rdi, rsi
	mov r13, rsi
	xor esi, esi
	mov rbx, rdx
	call rax
	mov rsi, r13
	mov edi, edx
	mov r13, rax
	mov rdx, rbx
	push 1
	pop rbx
.Lef830:
	mov rax, qword ptr [rip + local_player_slot_table]
	cmp rsi, qword ptr [rax]
	je .Lef842
	cmp rsi, qword ptr [rax + 12]
	jne .Lef851
.Lef842:
	mov rax, r13
	shr rax, 32
	cmp r15d, eax
	je .Lef851
	xor r13d, r13d
.Lef851:
	mov eax, dword ptr [rip + active_outfit_base_slot]
	test r14d, r14d
	jne .Lef868
	mov ecx, r13d
	test rcx, rcx
	je .Lef8fd
.Lef868:
	imul rcx, rax, 96
	cmp qword ptr [rcx + rdx], r15
	je .Lef895
	mov rbx, rsi
	mov qword ptr [rbp - 56], rdi
	call release_outfit_base
	mov rdi, qword ptr [rbp - 56]
	mov rsi, rbx
	lea rdx, [rip + outfit_base_slots]
	push 1
	pop rbx
	mov eax, dword ptr [rip + active_outfit_base_slot]
.Lef895:
	imul rax, rax, 96
	cmp r14d, 4
	push 4
	pop rcx
	cmovb ecx, r14d
	test r14d, r14d
	mov qword ptr [rax + rdx], r15
	cmovne ebx, ecx
	mov dword ptr [rax + rdx + 8], ebx
	mov rbx, rdx
	je .Lef8ca
	lea rdi, [rax + rdx + 16]
	imul edx, ecx, 12
	mov rsi, r12
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x6f,0x07,0xf1,0xff
.else
	.byte 0x67,0xe8,0x4a,0x05,0xf1,0xff
.endif
	jmp .Lef8e6
.Lef8ca:
	add rax, rdx
	mov qword ptr [rax + 16], r13
	mov dword ptr [rax + 24], edi
	and dword ptr [rax + 28], 0
	lea rdi, [rip + aOutfitBaseNone]
	xor eax, eax
	call write_log_line
.Lef8e6:
	call keep_outfit_base_loaded
	test r14d, r14d
	jne .Lef76f
	mov eax, dword ptr [rip + active_outfit_base_slot]
	mov rdx, rbx
.Lef8fd:
	mov eax, eax
	imul rax, rax, 96
	cmp dword ptr [rax + rdx + 8], 0
	je .Lef76f
	add rax, rdx
	cmp qword ptr [rax], r15
	jne .Lef76f
	mov rdi, qword ptr [rbp - 64]
	mov rbx, rdx
	call copy_base_outfit_requests
	mov eax, dword ptr [rip + active_outfit_base_slot]
	mov rdx, qword ptr [rbp - 48]
	lea rdi, [rip + aOutfitBaseDReq]
	imul rax, rax, 96
	mov esi, dword ptr [rax + rbx + 8]
	mov rcx, qword ptr [rax + rbx + 16]
	mov r8d, dword ptr [rax + rbx + 24]
	xor eax, eax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size restore_stored_outfit_base, . - restore_stored_outfit_base
.endif

// Copies the list of items a ped wears.
.ifndef FROM_C_read_worn_items
	.section .text.read_worn_items,"ax",@progbits
	.globl read_worn_items
	.type read_worn_items,@function
read_worn_items:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	call get_entity_from_handle
	xor r14d, r14d
	test rax, rax
	je .Lef993
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_985520
	call rax
	test rax, rax
	je .Lef993
	mov r9d, dword ptr [rax + 352]
	mov rcx, rax
	jmp .Lef998
.Lef993:
	xor ecx, ecx
	xor r9d, r9d
.Lef998:
	push 3
	pop r10
	xor edi, edi
	xor esi, esi
.Lef9a0:
	mov eax, edi
	xor edx, edx
	div r10d
	cmp r9d, 255
	ja .Lefa35
	cmp edi, r9d
	jae .Lefa35
	cmp esi, 256
	jge .Lefa35
	mov r8d, eax
	mov eax, edi
	xor edx, edx
	div r10d
	shl eax, 3
	mov rdx, qword ptr [rcx + rax + 360]
	test rdx, rdx
	je .Lefa2a
	imul eax, r8d, 120
	mov r8d, r14d
	sub r8d, eax
	mov r8d, r8d
	mov rax, qword ptr [rdx + r8 + 8]
	test rax, rax
	je .Lefa2a
	mov r11d, dword ptr [rax]
	mov r8, qword ptr [rdx + r8]
	movsxd rdx, esi
	shl rdx, 4
	mov dword ptr [rbx + rdx], r11d
	mov r11d, dword ptr [rax + 4]
	mov dword ptr [rbx + rdx + 4], r11d
	test r8, r8
	je .Lefa18
	mov r8d, dword ptr [r8 + 84]
	jmp .Lefa1b
.Lefa18:
	xor r8d, r8d
.Lefa1b:
	add rdx, rbx
	inc esi
	mov dword ptr [rdx + 8], r8d
	mov eax, dword ptr [rax + 16]
	mov dword ptr [rdx + 12], eax
.Lefa2a:
	inc edi
	add r14d, 40
	jmp .Lef9a0
.Lefa35:
	mov eax, esi
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_worn_items, . - read_worn_items
.endif

// Takes apart a kit item and puts back its single pieces.
.ifndef FROM_C_remove_outfit_kit
	.section .text.remove_outfit_kit,"ax",@progbits
	.globl remove_outfit_kit
	.type remove_outfit_kit,@function
remove_outfit_kit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov r12d, esi
	mov rsi, qword ptr [rip + worn_item_buffer]
	mov ebx, edx
	call read_worn_items
	mov r13d, eax
	mov rax, qword ptr [rip + worn_item_buffer]
	xor r14d, r14d
	xor edx, edx
	movsxd rcx, r13d
.Lefa70:
	cmp rdx, rcx
	jge .Lefa8e
	test r14d, r14d
	jne .Lefa8e
	xor r14d, r14d
	cmp dword ptr [rax], ebx
	jne .Lefa85
	mov r14d, dword ptr [rax + 12]
.Lefa85:
	inc rdx
	add rax, 16
	jmp .Lefa70
.Lefa8e:
	test r14d, r14d
	je .Lefab0
	movzx r15d, r12w
	mov esi, ebx
	shl r15d, 7
	add r15, GAME_B506570
	mov rdi, r15
	call does_list_contain_item
	test eax, eax
	je .Lefabf
.Lefab0:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lefabf:
	mov rdi, r15
	mov esi, r14d
	call does_list_contain_item
	test eax, eax
	je .Lefab0
	mov eax, r12d
	lea rsi, [rbp - 96]
	vxorps xmm0, xmm0, xmm0
	lea r12, [rbp - 128]
	mov qword ptr [rbp - 48], r15
	mov qword ptr [rsi], rax
	mov eax, r14d
	vmovups ymmword ptr [r12], ymm0
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	mov edi, NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM
	mov rcx, r12
	vzeroupper
	call call_native_guarded
	test byte ptr [r12], 1
	je .Lefab0
	mov eax, r13d
	mov rdi, qword ptr [rbp - 48]
	mov qword ptr [rbp - 56], 0
	sar eax, 31
	andn r12d, eax, r13d
	xor r13d, r13d
	shl r12, 4
	mov qword ptr [rbp - 64], r12
.Lefb31:
	cmp r12, r13
	je .Lefbce
	mov r15, qword ptr [rip + worn_item_buffer]
	cmp dword ptr [r15 + r13 + 12], r14d
	jne .Lefbc5
	mov r12d, dword ptr [r15 + r13]
	mov esi, r12d
	call does_list_contain_item
	test eax, eax
	je .Lefb62
	mov rdi, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 64]
	jmp .Lefbc5
.Lefb62:
	mov eax, dword ptr [r15 + r13 + 4]
	and qword ptr [rbp - 128], 0
	mov edi, NATIVE_INSERT_OUTFIT_COLLECTION_ITEM
	lea rsi, [rbp - 96]
	shl rax, 32
	or rax, r12
	mov qword ptr [rbp - 88], rax
	push 2
	pop rdx
	lea rcx, [rbp - 128]
	call call_native_guarded
	test byte ptr [rbp - 128], 1
	mov rdi, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 64]
	jne .Lefbbb
	mov rax, qword ptr [rip + worn_item_buffer]
	mov rdi, qword ptr [rbp - 48]
	mov esi, dword ptr [rax + r13]
	mov edx, dword ptr [rax + r13 + 4]
	call append_item_to_list
	mov rdi, qword ptr [rbp - 48]
	test eax, eax
	je .Lefbce
.Lefbbb:
	mov rax, qword ptr [rbp - 56]
	inc eax
	mov qword ptr [rbp - 56], rax
.Lefbc5:
	add r13, 16
	jmp .Lefb31
.Lefbce:
	mov rsi, qword ptr [rbp - 72]
	mov ecx, ebx
	lea rdi, [rip + aOutfitUnkitKit]
	xor eax, eax
	mov rdx, qword ptr [rbp - 56]
	call write_log_line
	jmp .Lefab0
	.size remove_outfit_kit, . - remove_outfit_kit
.endif

// Removes kits that collide with the items being put on.
.ifndef FROM_C_remove_conflicting_kits
	.section .text.remove_conflicting_kits,"ax",@progbits
	.globl remove_conflicting_kits
	.type remove_conflicting_kits,@function
remove_conflicting_kits:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov dword ptr [rbp - 60], esi
	mov rsi, qword ptr [rip + worn_item_buffer]
	mov r12, qword ptr [rip + ready_outfit_data]
	mov qword ptr [rbp - 56], rdi
	call read_worn_items
	mov ecx, eax
	xor r13d, r13d
	sar ecx, 31
	andn r15d, ecx, eax
	mov qword ptr [rbp - 88], r15
	shl r15, 4
.Lefc2b:
	cmp r15, r13
	je .Lefc79
	mov r14, qword ptr [rip + worn_item_buffer]
	mov ebx, dword ptr [r14 + r13 + 12]
	test ebx, ebx
	je .Lefc73
	mov edi, dword ptr [r14 + r13 + 8]
	call get_item_slot_category
	test eax, eax
	je .Lefc73
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov esi, ebx
	call does_list_contain_item
	test eax, eax
	je .Lefc73
	mov esi, dword ptr [rip + captured_outfit_header]
	mov edx, dword ptr [r14 + r13]
	mov rdi, qword ptr [rbp - 56]
	call remove_outfit_kit
.Lefc73:
	add r13, 16
	jmp .Lefc2b
.Lefc79:
	mov eax, dword ptr [rip + captured_outfit_header]
	lea rcx, [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	xor r15d, r15d
	mov qword ptr [rbp - 56], 0
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rcx], rax
	and qword ptr [rcx + 8], 0
	lea rax, [rbp - 128]
	vmovups ymmword ptr [rax], ymm0
.Lefca9:
	movsxd rax, dword ptr [r12 + 2040]
	cmp r15, rax
	jge .Lefd7f
	mov r13d, dword ptr [r12 + 8*r15]
	mov edi, r13d
	vzeroupper
	call get_item_category_hash
	mov edi, eax
	mov ebx, eax
	call get_item_slot_category
	test eax, eax
	je .Lefd77
	mov r14d, eax
	mov rax, qword ptr [rbp - 56]
	mov edi, NATIVE_INSERT_OUTFIT_COLLECTION_ITEM
	lea rsi, [rbp - 80]
	bts eax, r14d
	mov qword ptr [rbp - 56], rax
	mov eax, dword ptr [r12 + 8*r15 + 4]
	and qword ptr [rbp - 128], 0
	shl rax, 32
	or rax, r13
	mov qword ptr [rbp - 72], rax
	push 2
	pop rdx
	lea rcx, [rbp - 128]
	call call_native_guarded
	test byte ptr [rbp - 128], 1
	jne .Lefd2f
	cmp dword ptr [r12 + 2044], 0
	jne .Lefe4e
	and dword ptr [r12 + 8*r15], 0
	jmp .Lefd77
.Lefd2f:
	push 1
	pop rax
	mov ecx, dword ptr [rbp - 44]
	shlx eax, eax, r14d
	or ecx, eax
	cmp dword ptr [r12 + 2044], 0
	mov eax, ecx
	je .Lefd74
	cmp ebx, 2424853167
	je .Lefd71
	cmp ebx, 2894245227
	je .Lefd71
	cmp ebx, 3764877471
	je .Lefd71
	cmp ebx, 1500363448
	je .Lefd71
	cmp ebx, 530786418
	jne .Lefd74
.Lefd71:
	or eax, 16
.Lefd74:
	mov dword ptr [rbp - 44], eax
.Lefd77:
	inc r15
	jmp .Lefca9
.Lefd7f:
	mov ecx, dword ptr [rbp - 44]
	test ecx, ecx
	je .Lefe4e
	mov r13, qword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 60]
	mov eax, ecx
	and eax, 24
	not r13d
	and r13d, 68
	test eax, eax
	cmove r13d, eax
	test edx, edx
	cmove r13d, edx
	xor r15d, r15d
	or r13d, ecx
.Lefdaf:
	cmp r15, qword ptr [rbp - 88]
	je .Lefe52
	mov rax, qword ptr [rip + worn_item_buffer]
	mov rcx, r15
	shl rcx, 4
	mov ebx, dword ptr [rax + rcx + 8]
	mov r14d, dword ptr [rax + rcx]
	mov edi, ebx
	vzeroupper
	call get_item_slot_category
	bt r13d, eax
	jae .Lefe46
	mov edi, ebx
	call get_category_layer_value
	test eax, eax
	jne .Lefe46
	cmp dword ptr [rbp - 60], 0
	je .Lefdfd
	mov edi, ebx
	call find_item_info_record
	test byte ptr [rax + 19], 2
	jne .Lefe46
.Lefdfd:
	mov eax, dword ptr [r12 + 2040]
	xor edx, edx
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	xor ecx, ecx
.Lefe13:
	cmp rax, rdx
	je .Lefe29
	xor esi, esi
	cmp dword ptr [r12 + 8*rdx], r14d
	sete sil
	inc rdx
	or ecx, esi
	jmp .Lefe13
.Lefe29:
	test ecx, ecx
	jne .Lefe46
	mov qword ptr [rbp - 72], r14
	mov edi, NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM
	lea rsi, [rbp - 80]
	push 2
	pop rdx
	lea rcx, [rbp - 128]
	call call_native_guarded
.Lefe46:
	inc r15
	jmp .Lefdaf
.Lefe4e:
	xor eax, eax
	jmp .Lefe55
.Lefe52:
	push 1
	pop rax
.Lefe55:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size remove_conflicting_kits, . - remove_conflicting_kits
.endif

// Gives a record its own copy of the base outfit list.
.ifndef FROM_C_copy_base_outfit_requests
	.section .text.copy_base_outfit_requests,"ax",@progbits
	.globl copy_base_outfit_requests
	.type copy_base_outfit_requests,@function
copy_base_outfit_requests:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov eax, dword ptr [rip + active_outfit_base_slot]
	lea r15, [rip + outfit_base_slots]
	mov rbx, rdi
	imul rax, rax, 96
	mov eax, dword ptr [rax + r15 + 8]
	imul rdi, rax, 12
	push 4
	pop rsi
	mov eax, GAME_CODE_9D0100
	call rax
	test rax, rax
	je .Leff17
	mov r12d, dword ptr [rip + active_outfit_base_slot]
	mov r14, rax
	mov rdi, r14
	imul rax, r12, 96
	lea rsi, [rax + r15 + 16]
	imul edx, dword ptr [rsi - 8], 12
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x4a,0x01,0xf1,0xff
.else
	.byte 0x67,0xe8,0x25,0xff,0xf0,0xff
.endif
	mov rdi, qword ptr [rbx + 112]
	test rdi, rdi
	je .Leff04
	mov eax, GAME_CODE_7A4CA0
	call rax
	mov r12d, dword ptr [rip + active_outfit_base_slot]
.Leff04:
	imul rax, r12, 96
	mov qword ptr [rbx + 112], r14
	mov eax, dword ptr [rax + r15 + 8]
	mov dword ptr [rbx + 108], eax
	mov dword ptr [rbx + 104], eax
.Leff17:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_base_outfit_requests, . - copy_base_outfit_requests
.endif

// Adds an item pair to a growable list.
.ifndef FROM_C_append_item_to_list
	.section .text.append_item_to_list,"ax",@progbits
	.globl append_item_to_list
	.type append_item_to_list,@function
append_item_to_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14d, dword ptr [rdi + 76]
	cmp r14d, dword ptr [rdi + 72]
	mov r12, qword ptr [rdi + 80]
	mov rbx, rdi
	setae al
	test r12, r12
	sete cl
	or cl, al
	jne .Leff56
	lea r15d, [r14 + r14]
	mov r13, r12
	jmp .Leffba
.Leff56:
	lea r15d, [r14 + 8]
	mov dword ptr [rbp - 44], esi
	mov dword ptr [rbp - 48], edx
	lea rdi, [8*r15]
	push 4
	pop rsi
	mov eax, GAME_CODE_9D0100
	call rax
	test rax, rax
	je .Leffe0
	mov qword ptr [rbp - 56], r15
	mov r13, rax
	lea r15d, [r14 + r14]
	test r12, r12
	je .Leffa9
	mov eax, r15d
	xor ecx, ecx
.Leff8c:
	cmp rax, rcx
	je .Leff9f
	mov edx, dword ptr [r12 + 4*rcx]
	mov dword ptr [r13 + 4*rcx], edx
	inc rcx
	jmp .Leff8c
.Leff9f:
	mov eax, GAME_CODE_7A4CA0
	mov rdi, r12
	call rax
.Leffa9:
	mov rax, qword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 48]
	mov esi, dword ptr [rbp - 44]
	mov qword ptr [rbx + 80], r13
	mov dword ptr [rbx + 72], eax
.Leffba:
	mov eax, r15d
	inc r14d
	mov dword ptr [r13 + 4*rax], esi
	mov dword ptr [r13 + 4*rax + 4], edx
	mov dword ptr [rbx + 76], r14d
	push 1
	pop rax
.Leffd1:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Leffe0:
	xor eax, eax
	jmp .Leffd1
	.size append_item_to_list, . - append_item_to_list
.endif

// Tells whether a category is in a fixed list of 39.
.ifndef FROM_C_is_listed_body_item
	.section .text.is_listed_body_item,"ax",@progbits
	.globl is_listed_body_item
	.type is_listed_body_item,@function
is_listed_body_item:
	xor eax, eax
	test edi, edi
	je .Lf000a
	lea rdx, [rip + outfits_data_268390]
	push 1
	pop rcx
	xor esi, esi
.Lefff6:
	cmp rsi, 156
	je .Lf000a
	cmp dword ptr [rsi + rdx], edi
	lea rsi, [rsi + 4]
	jne .Lefff6
	mov eax, ecx
.Lf000a:
	ret
	.size is_listed_body_item, . - is_listed_body_item
.endif

// Returns the key under which a ped's outfit is stored.
.ifndef FROM_C_get_ped_model_key
	.section .text.get_ped_model_key,"ax",@progbits
	.globl get_ped_model_key
	.type get_ped_model_key,@function
get_ped_model_key:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call get_entity_from_handle
	test rax, rax
	je .Lf0025
	mov r14, qword ptr [rax + 32]
	jmp .Lf0028
.Lf0025:
	xor r14d, r14d
.Lf0028:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lf0065
	mov eax, dword ptr [r14 + 104]
	test eax, eax
	je .Lf0065
	mov rcx, qword ptr [rip + local_player_slot_table]
	push -12
	pop rdx
.Lf0046:
	lea rsi, [rdx + 12]
	cmp rsi, 29904
	je .Lf0065
	cmp dword ptr [rcx + rdx + 20], eax
	mov rdx, rsi
	jne .Lf0046
	mov rax, qword ptr [rcx + rsi]
	pop rbx
	pop r14
	pop rbp
	ret
.Lf0065:
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp get_model_hash_by_handle
	.size get_ped_model_key, . - get_ped_model_key
.endif

// Writes the stored tag maps back into an appearance.
.ifndef FROM_C_restore_outfit_tag_maps
	.section .text.restore_outfit_tag_maps,"ax",@progbits
	.globl restore_outfit_tag_maps
	.type restore_outfit_tag_maps,@function
restore_outfit_tag_maps:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, qword ptr [rip + outfit_work_buffer]
	movsxd rax, ecx
	mov r15, rdx
	mov r13d, ecx
	xor r11d, r11d
	mov dword ptr [rbp - 52], esi
	mov qword ptr [rbp - 48], rdi
	mov edx, eax
	sar edx, 31
	andn r12d, edx, eax
	mov edx, 4294966272
.Lf00ab:
	cmp r12, r11
	je .Lf00c6
	mov esi, dword ptr [r15 + 8*r11]
	and esi, edx
	cmp esi, 4042326016
	je .Lf00c3
	inc r11
	jmp .Lf00ab
.Lf00c3:
	mov r12d, r11d
.Lf00c6:
	lea rdx, [r15 + 8]
	mov esi, r12d
.Lf00cd:
	cmp esi, r13d
	jge .Lf0128
	movsxd r9, esi
	mov r8d, dword ptr [r15 + 8*r9]
	cmp r8d, 4042326529
	jne .Lf00e6
	inc esi
	jmp .Lf00cd
.Lf00e6:
	mov edi, r8d
	and edi, 4294966784
	cmp edi, 4042326016
	jne .Lf0128
	movzx edi, r8b
	lea edi, [rsi + rdi + 1]
	cmp edi, r13d
	jg .Lf0128
	lea r9, [rdx + 8*r9]
	movzx r8d, r8b
	xor r10d, r10d
.Lf010f:
	cmp r8, r10
	je .Lf0124
	cmp dword ptr [r9 + 8*r10], 4042326528
	lea r10, [r10 + 1]
	je .Lf010f
	jmp .Lf0128
.Lf0124:
	mov esi, edi
	jmp .Lf00cd
.Lf0128:
	cmp r12d, r13d
	je .Lf0207
	cmp esi, r13d
	jne .Lf0207
	mov rdx, qword ptr [rbp - 48]
	mov al, 1
	xor esi, esi
	mov edi, 4042326529
	and word ptr [rdx + 40], 0
	mov byte ptr [rdx + 24], al
	and word ptr [rdx + 64], 0
	mov byte ptr [rdx + 48], al
	push 1
	pop r8
.Lf015b:
	cmp r12d, r13d
	jge .Lf022b
	mov ebx, r12d
	mov eax, dword ptr [r15 + 8*rbx]
	cmp rax, rdi
	jne .Lf018a
	mov eax, dword ptr [r15 + 8*rbx + 4]
	mov edx, eax
	not edx
	test edx, 2139095040
	je .Lf01ed
	mov rdx, qword ptr [rbp - 48]
	mov dword ptr [rdx + 92], eax
	jmp .Lf01ed
.Lf018a:
	mov qword ptr [rbp - 64], rsi
	lea edx, [r12 + 1]
	lea rsi, [r15 + 4]
	movzx r8d, al
	lea rdx, [rsi + 8*rdx]
	xor esi, esi
.Lf01a1:
	cmp r8, rsi
	je .Lf01b2
	mov edi, dword ptr [rdx + 8*rsi]
	mov dword ptr [r14 + 4*rsi], edi
	inc rsi
	jmp .Lf01a1
.Lf01b2:
	mov dword ptr [rbp - 80], r8d
	mov dword ptr [rbp - 76], r8d
	mov qword ptr [rbp - 72], r14
	bt eax, 8
	mov eax, GAME_6034F60
	mov edx, GAME_6034DC0
	lea rsi, [rbp - 80]
	cmovae rax, rdx
	mov edi, dword ptr [r15 + 8*rbx + 4]
	mov edx, dword ptr [rbp - 52]
	call rax
	mov rsi, qword ptr [rbp - 64]
	mov edi, 4042326529
	inc esi
	push 1
	pop r8
.Lf01ed:
	mov eax, dword ptr [r15 + 8*rbx]
	movzx edx, al
	inc edx
	cmp eax, 4042326529
	cmove edx, r8d
	add r12d, edx
	jmp .Lf015b
.Lf0207:
	cmp r11, rax
	jge .Lf0245
	lea rdi, [rip + aOutfitTagsMalf]
	mov edx, r13d
	xor eax, eax
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.Lf022b:
	mov rax, qword ptr [rbp - 48]
	lea rdi, [rip + aOutfitTagsDMap]
	movzx edx, word ptr [rax + 40]
	movzx ecx, word ptr [rax + 64]
	xor eax, eax
	call write_log_line
.Lf0245:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_outfit_tag_maps, . - restore_outfit_tag_maps
.endif

// Stores a base outfit request and asks whether it is loaded.
.ifndef FROM_C_hold_outfit_base
	.section .text.hold_outfit_base,"ax",@progbits
	.globl hold_outfit_base
	.type hold_outfit_base,@function
hold_outfit_base:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov rbx, rdi
	mov rdi, rsi
	mov r14, rsi
	call get_entity_from_handle
	test rax, rax
	je .Lf027c
	mov r15, qword ptr [rax + 32]
	jmp .Lf027f
.Lf027c:
	xor r15d, r15d
.Lf027f:
	push -1
	pop r12
	cmp dword ptr [rbx], 0
	je .Lf0329
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Lf0329
	mov rdi, r14
	call select_outfit_base_slot
	mov ecx, dword ptr [rip + active_outfit_base_slot]
	mov eax, dword ptr [r15 + 104]
	lea r14, [rip + outfit_base_slots]
	imul rcx, rcx, 96
	mov qword ptr [rcx + r14], rax
	mov eax, dword ptr [rbx]
	mov dword ptr [rcx + r14 + 8], eax
	vmovups ymm0, ymmword ptr [rbx + 8]
	vmovups ymm1, ymmword ptr [rbx + 40]
	vmovups ymmword ptr [rcx + r14 + 16], ymm0
	vmovups ymmword ptr [rcx + r14 + 48], ymm1
	vzeroupper
	call keep_outfit_base_loaded
	mov eax, dword ptr [rip + active_outfit_base_slot]
	lea rsi, [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 80]
	vmovups ymmword ptr [rbx], ymm0
	imul rax, rax, 96
	mov rcx, qword ptr [rax + r14 + 80]
	mov eax, dword ptr [rax + r14 + 88]
	mov qword ptr [rsi], rcx
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov r12d, dword ptr [rbx]
	and r12d, 1
.Lf0329:
	mov eax, r12d
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size hold_outfit_base, . - hold_outfit_base
.endif

// Chooses the base outfit slot for the player or another ped.
.ifndef FROM_C_select_outfit_base_slot
	.section .text.select_outfit_base_slot,"ax",@progbits
	.globl select_outfit_base_slot
	.type select_outfit_base_slot,@function
select_outfit_base_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 104
	call get_entity_from_handle
	mov rbx, rax
	xor r15d, r15d
	test rax, rax
	je .Lf035c
	mov r14, qword ptr [rbx + 32]
	jmp .Lf035f
.Lf035c:
	xor r14d, r14d
.Lf035f:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lf036f
	mov r15d, dword ptr [r14 + 104]
.Lf036f:
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	test r15d, r15d
	je .Lf0452
	xor ecx, ecx
	cmp rbx, rax
	mov edx, r15d
	setne cl
	imul rsi, rcx, 96
	lea rcx, [rip + outfit_base_slots]
	cmp qword ptr [rsi + rcx], rdx
	je .Lf0452
	xor esi, esi
	cmp rbx, rax
	sete sil
	imul rsi, rsi, 96
	cmp qword ptr [rsi + rcx], rdx
	jne .Lf0452
	vmovups ymm3, ymmword ptr [rip + outfits_block_2dfef0]
	vmovups ymm2, ymmword ptr [rip + outfit_base_slots]
	vmovups ymm1, ymmword ptr [rip + outfits_block_2dfeb0]
	vmovups ymm0, ymmword ptr [rip + outfits_block_2dfed0]
	vmovups ymmword ptr [rip + outfit_base_slots], ymm3
	vmovups ymmword ptr [rbp - 64], ymm0
	vmovups ymmword ptr [rbp - 96], ymm1
	vmovups ymmword ptr [rbp - 128], ymm2
	vmovups ymm3, ymmword ptr [rip + outfits_block_2dff10]
	vmovups ymmword ptr [rip + outfits_block_2dfeb0], ymm3
	vmovups ymm3, ymmword ptr [rip + outfits_block_2dff30]
	vmovups ymmword ptr [rip + outfits_block_2dfed0], ymm3
	vmovups ymmword ptr [rip + outfits_block_2dff30], ymm0
	vmovsd xmm0, qword ptr [rip + outfit_base_load_frames]
	vmovups ymmword ptr [rip + outfits_block_2dfef0], ymm2
	vmovups ymmword ptr [rip + outfits_block_2dff10], ymm1
	vshufps xmm0, xmm0, xmm0, 225
	vmovlps qword ptr [rip + outfit_base_load_frames], xmm0
	vmovsd xmm0, qword ptr [rip + outfit_base_slot_values]
	vshufps xmm0, xmm0, xmm0, 225
	vmovlps qword ptr [rip + outfit_base_slot_values], xmm0
.Lf0452:
	xor ecx, ecx
	cmp rbx, rax
	setne cl
	mov dword ptr [rip + active_outfit_base_slot], ecx
	add rsp, 104
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size select_outfit_base_slot, . - select_outfit_base_slot
.endif

// Requests the stored base outfit so it stays in memory.
.ifndef FROM_C_keep_outfit_base_loaded
	.section .text.keep_outfit_base_loaded,"ax",@progbits
	.globl keep_outfit_base_loaded
	.type keep_outfit_base_loaded,@function
keep_outfit_base_loaded:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 112
	mov eax, dword ptr [rip + active_outfit_base_slot]
	lea rbx, [rip + outfit_base_slots]
	imul rcx, rax, 96
	mov r14d, dword ptr [rcx + rbx + 12]
	lea rax, [rbx + rcx]
	test r14d, r14d
	je .Lf04ae
	mov rcx, qword ptr [rax + 80]
	cmp rcx, qword ptr [rax + 16]
	jne .Lf04ae
	mov ecx, dword ptr [rax + 88]
	cmp ecx, dword ptr [rax + 24]
	je .Lf054f
.Lf04ae:
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rax + 80]
	lea rdx, [rip + outfits_data_2dff70]
	xor esi, esi
	vmovups ymmword ptr [rbp - 64], ymm0
	vmovups xmm0, xmmword ptr [rax + 80]
	vmovaps xmmword ptr [rbp - 32], xmm0
	vmovaps xmm0, xmmword ptr [rax + 16]
	vmovaps xmmword ptr [rax + 80], xmm0
	mov dword ptr [rax + 12], 1
	mov eax, GAME_CODE_1D07E80
	vmovups ymm0, ymmword ptr [rbp - 64]
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call rax
	mov eax, dword ptr [rip + active_outfit_base_slot]
	lea rcx, [rip + outfit_base_slot_values]
	lea rdx, [rip + outfit_base_load_frames]
	and dword ptr [rcx + 4*rax], 0
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rdx + 4*rax], ecx
	test r14d, r14d
	je .Lf0530
	lea rdi, [rbp - 32]
	mov eax, GAME_CODE_2EEE7D0
	call rax
	mov eax, dword ptr [rip + active_outfit_base_slot]
.Lf0530:
	imul rax, rax, 96
	lea rdi, [rip + aOutfitBaseHold]
	mov rcx, qword ptr [rax + rbx]
	mov rsi, qword ptr [rax + rbx + 80]
	mov edx, dword ptr [rax + rbx + 88]
	xor eax, eax
	call write_log_line
.Lf054f:
	add rsp, 112
	pop rbx
	pop r14
	pop rbp
	ret
	.size keep_outfit_base_loaded, . - keep_outfit_base_loaded
.endif

// Records worn items and adds back the pieces that went missing.
.ifndef FROM_C_capture_and_repair_outfit
	.section .text.capture_and_repair_outfit,"ax",@progbits
	.globl capture_and_repair_outfit
	.type capture_and_repair_outfit,@function
capture_and_repair_outfit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r14d, esi
	mov r13, rdi
	movzx ebx, r14w
	shl ebx, 7
	add rbx, GAME_B506570
	call get_entity_from_handle
	mov r12, rax
	mov al, 1
	mov dword ptr [rbp - 44], eax
	test r12, r12
	je .Lf05be
	mov edi, dword ptr [r12 + 156]
	mov eax, GAME_CODE_985520
	call rax
	test rax, rax
	je .Lf05be
	mov qword ptr [rbp - 56], rax
	mov eax, dword ptr [rax + 352]
	xor edx, edx
	cmp eax, dword ptr [rbx + 76]
	mov dword ptr [rbp - 44], 0
	seta dl
	jmp .Lf05c8
.Lf05be:
	mov qword ptr [rbp - 56], 0
	xor edx, edx
.Lf05c8:
	mov rsi, rbx
	test r12, r12
	mov rdi, r13
	setne bl
	mov qword ptr [rbp - 64], rsi
	call restore_stored_outfit_base
	mov rdi, r13
	call find_ped_outfit_slot
	test eax, eax
	setns cl
	and cl, bl
	cmp cl, 1
	jne .Lf0643
	mov rsi, qword ptr [r12 + 32]
	mov ecx, dword ptr [rip + active_outfit_base_slot]
	imul rdx, rcx, 96
	mov esi, dword ptr [rsi + 104]
	lea rcx, [rip + outfit_base_slots]
	cmp qword ptr [rdx + rcx], rsi
	jne .Lf0643
	add rcx, rdx
	mov eax, eax
	mov rsi, qword ptr [rip + outfit_base_records]
	mov edx, dword ptr [rcx + 8]
	imul rax, rax, 160
	mov dword ptr [rsi + rax + 88], edx
	vmovups ymm0, ymmword ptr [rcx + 16]
	vmovups ymm1, ymmword ptr [rcx + 48]
	vmovups ymmword ptr [rsi + rax + 96], ymm0
	vmovups ymmword ptr [rsi + rax + 128], ymm1
.Lf0643:
	cmp byte ptr [rbp - 44], 0
	je .Lf065e
	mov rbx, qword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 56]
	xor r13d, r13d
	lea rax, [rbx + 76]
	mov qword ptr [rbp - 80], rax
	jmp .Lf0683
.Lf065e:
	mov r12, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 64]
	mov r13d, dword ptr [r12 + 352]
	lea rax, [rbx + 76]
	mov qword ptr [rbp - 80], rax
	cmp r13d, 255
	ja .Lf07d5
.Lf0683:
	mov eax, r14d
	mov dword ptr [rbp - 68], r13d
	mov qword ptr [rbp - 96], rax
	xor eax, eax
.Lf0690:
	cmp eax, r13d
	je .Lf07cf
	xor edx, edx
	mov dword ptr [rbp - 72], eax
	push 3
	pop rcx
	div ecx
	shl eax, 3
	mov rax, qword ptr [r12 + rax + 360]
	test rax, rax
	je .Lf07c5
	mov ecx, edx
	imul rdx, rcx, 40
	mov rcx, qword ptr [rax + rdx]
	test rcx, rcx
	je .Lf07c5
	mov r14, qword ptr [rax + rdx + 8]
	mov eax, dword ptr [rcx + 84]
	test r14, r14
	setne cl
	test eax, eax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Lf07c5
	mov r15d, dword ptr [rbx + 76]
	mov rbx, qword ptr [rbx + 80]
	mov eax, eax
	xor r12d, r12d
	xor r13d, r13d
	xor ecx, ecx
	mov qword ptr [rbp - 88], rax
.Lf06fe:
	test rbx, rbx
	je .Lf0736
	cmp r13, r15
	jae .Lf0736
	test ecx, ecx
	jne .Lf0736
	mov eax, r12d
	and eax, -2
	mov edi, dword ptr [rbx + 4*rax]
	push 1
	pop rcx
	cmp edi, dword ptr [r14]
	je .Lf072d
	vzeroupper
	call get_item_category_hash
	xor ecx, ecx
	cmp eax, dword ptr [rbp - 88]
	sete cl
.Lf072d:
	inc r13
	add r12, 2
	jmp .Lf06fe
.Lf0736:
	mov rbx, qword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 56]
	mov r13d, dword ptr [rbp - 68]
	test ecx, ecx
	jne .Lf07c5
	cmp r15d, 254
	ja .Lf07c5
	mov rax, qword ptr [rbp - 96]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_INSERT_OUTFIT_COLLECTION_ITEM
	lea rsi, [rbp - 112]
	mov qword ptr [rbp - 112], rax
	mov rax, qword ptr [r14]
	vmovups ymmword ptr [rbp - 144], ymm0
	mov qword ptr [rbp - 104], rax
	push 2
	pop rdx
	lea rcx, [rbp - 144]
	vzeroupper
	call call_native_guarded
	mov r8d, dword ptr [rbp - 144]
	mov esi, dword ptr [r14]
	mov edx, dword ptr [r14 + 4]
	mov rcx, qword ptr [rbp - 88]
	lea rdi, [rip + aOutfitRepairXX]
	xor eax, eax
	and r8d, 1
	call write_log_line
	test byte ptr [rbp - 144], 1
	jne .Lf07c5
	mov esi, dword ptr [r14]
	mov edx, dword ptr [r14 + 4]
	mov rdi, rbx
	call append_item_to_list
	test eax, eax
	je .Lf07f4
.Lf07c5:
	mov eax, dword ptr [rbp - 72]
	inc eax
	jmp .Lf0690
.Lf07cf:
	cmp byte ptr [rbp - 44], 0
	jne .Lf07f4
.Lf07d5:
	mov rax, qword ptr [rbp - 80]
	mov esi, dword ptr [r12 + 352]
	lea rdi, [rip + aOutfitCaptureW]
	mov edx, dword ptr [rax]
	xor eax, eax
	vzeroupper
	call write_log_line
.Lf07f4:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size capture_and_repair_outfit, . - capture_and_repair_outfit
.endif

// Finds a ped among 128 outfit records.
.ifndef FROM_C_find_ped_outfit_slot
	.section .text.find_ped_outfit_slot,"ax",@progbits
	.globl find_ped_outfit_slot
	.type find_ped_outfit_slot,@function
find_ped_outfit_slot:
	mov rcx, qword ptr [rip + outfit_base_records]
	mov rdx, qword ptr [rdi]
	xor esi, esi
	add rcx, 8
	push -1
	pop rax
.Lf0819:
	cmp rsi, 128
	je .Lf083f
	cmp qword ptr [rcx - 8], rdx
	jne .Lf0831
	mov r8, qword ptr [rcx]
	cmp r8, qword ptr [rdi + 8]
	je .Lf083d
.Lf0831:
	inc rsi
	add rcx, 160
	jmp .Lf0819
.Lf083d:
	mov eax, esi
.Lf083f:
	ret
	.size find_ped_outfit_slot, . - find_ped_outfit_slot
.endif

// Releases the held base outfit.
.ifndef FROM_C_release_outfit_base
	.section .text.release_outfit_base,"ax",@progbits
	.globl release_outfit_base
	.type release_outfit_base,@function
release_outfit_base:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov eax, dword ptr [rip + active_outfit_base_slot]
	lea rbx, [rip + outfit_base_slots]
	imul rdi, rax, 96
	cmp dword ptr [rdi + rbx + 12], 0
	je .Lf087b
	add rdi, rbx
	mov eax, GAME_CODE_2EEE7D0
	add rdi, 80
	call rax
	mov eax, dword ptr [rip + active_outfit_base_slot]
	imul rax, rax, 96
	and dword ptr [rax + rbx + 12], 0
.Lf087b:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size release_outfit_base, . - release_outfit_base
.endif

// Gathers body items from an item and its children.
.ifndef FROM_C_collect_body_items
	.section .text.collect_body_items,"ax",@progbits
	.globl collect_body_items
	.type collect_body_items,@function
collect_body_items:
.Lf0882:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdx
	xor r14d, r14d
	mov dword ptr [rbp - 44], esi
	cmp esi, 4
	jg .Lf08bb
	mov eax, dword ptr [rbx]
	test eax, eax
	je .Lf08bb
	dec eax
	mov dword ptr [rbx], eax
	call find_item_definition
	test rax, rax
	je .Lf08bb
	mov r12, qword ptr [rax + 64]
	mov r15, rax
	jmp .Lf08c1
.Lf08bb:
	xor r15d, r15d
	xor r12d, r12d
.Lf08c1:
	mov rdi, r12
	and rdi, -5
	call is_valid_pointer
	test eax, eax
	je .Lf08e2
	mov r14d, dword ptr [r15 + 60]
	cmp r14d, 255
	ja .Lf0965
.Lf08e2:
	inc dword ptr [rbp - 44]
	mov r13d, r14d
	xor r14d, r14d
.Lf08eb:
	cmp r13d, r14d
	je .Lf0965
	cmp dword ptr [rbx], 0
	je .Lf0965
	mov edi, dword ptr [r12 + 8*r14]
	call get_item_category_hash
	mov edi, eax
	mov r15d, eax
	call is_listed_body_item
	mov ecx, dword ptr [rip + body_item_count]
	cmp ecx, 39
	setl dl
	and dl, al
	cmp dl, 1
	jne .Lf093f
	mov edx, dword ptr [r12 + 8*r14]
	movsxd rax, ecx
	lea rsi, [rip + body_item_pairs]
	inc ecx
	mov dword ptr [rsi + 8*rax], edx
	mov edx, dword ptr [r12 + 8*r14 + 4]
	mov dword ptr [rip + body_item_count], ecx
	mov dword ptr [rsi + 8*rax + 4], edx
	jmp .Lf0960
.Lf093f:
	test r15d, r15d
	jne .Lf0960
	mov edi, dword ptr [r12 + 8*r14]
	call does_clothing_item_exist
	test eax, eax
	jne .Lf0960
	mov edi, dword ptr [r12 + 8*r14]
	mov esi, dword ptr [rbp - 44]
	mov rdx, rbx
	call .Lf0882
.Lf0960:
	inc r14
	jmp .Lf08eb
.Lf0965:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size collect_body_items, . - collect_body_items
.endif

// Finds an item's definition in the game's catalogue.
.ifndef FROM_C_find_item_definition
	.section .text.find_item_definition,"ax",@progbits
	.globl find_item_definition
	.type find_item_definition,@function
find_item_definition:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edi
	mov edi, GAME_E95FB70
	call read_game_global_pointer
	test ebx, ebx
	je .Lf0a47
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	je .Lf0a47
	mov r14, qword ptr [r15 + 16]
	mov r12d, dword ptr [r15 + 24]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lf0a47
	mov r15, qword ptr [r15 + 32]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	sete cl
	cmp r12d, 65537
	setae dl
	xor eax, eax
	or dl, cl
	jne .Lf0a49
	mov ecx, r12d
	lea rdx, [r15 + 20]
	mov esi, 208
	xor edi, edi
	shl ecx, 4
.Lf09f0:
	cmp edi, r12d
	je .Lf0a49
	mov r8, rdx
	xor r9d, r9d
.Lf09fb:
	cmp r9, 16
	je .Lf0a1f
	cmp byte ptr [r15 + r9], 0
	js .Lf0a16
	cmp dword ptr [r8 - 4], ebx
	jne .Lf0a16
	mov r10d, dword ptr [r8]
	cmp r10d, ecx
	jb .Lf0a29
.Lf0a16:
	inc r9
	add r8, 12
	jmp .Lf09fb
.Lf0a1f:
	inc edi
	add r15, rsi
	add rdx, rsi
	jmp .Lf09f0
.Lf0a29:
	imul rax, r10, 80
	add r14, rax
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lf0a47
	xor eax, eax
	cmp dword ptr [r14], ebx
	cmove rax, r14
	jmp .Lf0a49
.Lf0a47:
	xor eax, eax
.Lf0a49:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_item_definition, . - find_item_definition
.endif

// Checks whether an item list holds a hash.
.ifndef FROM_C_does_list_contain_item
	.section .text.does_list_contain_item,"ax",@progbits
	.globl does_list_contain_item
	.type does_list_contain_item,@function
does_list_contain_item:
	mov rcx, qword ptr [rdi + 80]
	mov edx, dword ptr [rdi + 76]
	test rcx, rcx
	sete dil
	cmp edx, 256
	setae r8b
	xor eax, eax
	or r8b, dil
	jne .Lf0a98
	mov eax, edx
	lea rdx, [rax + rax + 2]
	xor eax, eax
	push 1
	pop rdi
	xor r8d, r8d
.Lf0a80:
	lea r9, [r8 + 2]
	cmp rdx, r9
	je .Lf0a98
	and r8d, -2
	cmp dword ptr [rcx + 4*r8], esi
	mov r8, r9
	jne .Lf0a80
	mov eax, edi
.Lf0a98:
	ret
	.size does_list_contain_item, . - does_list_contain_item
.endif

// Returns a class from the tags of a clothing item.
.ifndef FROM_C_classify_item_tags
	.section .text.classify_item_tags,"ax",@progbits
	.globl classify_item_tags
	.type classify_item_tags,@function
classify_item_tags:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 12]
	mov esi, 978821372
	mov rdx, rbx
	call find_item_property
	mov rcx, rax
	mov eax, dword ptr [rbx]
	cmp eax, 32
	push 32
	pop rsi
	cmovb esi, eax
	xor eax, eax
	push 1
	pop rdi
	xor r8d, r8d
	xor edx, edx
.Lf0ac8:
	test rcx, rcx
	je .Lf0b2d
	cmp r8, rsi
	jae .Lf0b2d
	mov r10d, dword ptr [rcx + 4*r8]
	mov r9d, edi
	cmp r10d, 472588819
	je .Lf0afc
	mov r9d, edi
	cmp r10d, 1774163193
	je .Lf0afc
	xor r9d, r9d
	cmp r10d, 3968083663
	sete r9b
.Lf0afc:
	mov r11d, edi
	cmp r10d, 1544281375
	je .Lf0b22
	mov r11d, edi
	cmp r10d, 1830115867
	je .Lf0b22
	xor r11d, r11d
	cmp r10d, 1477457102
	sete r11b
.Lf0b22:
	or edx, r9d
	or eax, r11d
	inc r8
	jmp .Lf0ac8
.Lf0b2d:
	test edx, edx
	sete cl
	test eax, eax
	setne sil
	and sil, cl
	movzx ecx, sil
	push 2
	pop rsi
	sub esi, ecx
	test eax, eax
	cmovne eax, esi
	test edx, edx
	cmove eax, esi
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size classify_item_tags, . - classify_item_tags
.endif

// Binary search for a hash in a sorted list of 152.
.ifndef FROM_C_is_hash_in_sorted_list
	.section .text.is_hash_in_sorted_list,"ax",@progbits
	.globl is_hash_in_sorted_list
	.type is_hash_in_sorted_list,@function
is_hash_in_sorted_list:
	mov rsi, qword ptr [rip + outfits_long_2d16f0]
	mov ecx, 152
	xor eax, eax
	push 1
	pop rdx
	xor r8d, r8d
.Lf0b69:
	cmp r8d, ecx
	jae .Lf0b91
	lea r9d, [rcx + r8]
	shr r9d
	mov r10d, dword ptr [rsi + 4*r9]
	cmp r10d, edi
	je .Lf0b8f
	cmp r10d, edi
	lea r11d, [r9 + 1]
	cmovb r8d, r11d
	cmovae ecx, r9d
	jmp .Lf0b69
.Lf0b8f:
	mov eax, edx
.Lf0b91:
	ret
	.size is_hash_in_sorted_list, . - is_hash_in_sorted_list
.endif

// Looks up a property of an item and its parents.
.ifndef FROM_C_find_item_property
	.section .text.find_item_property,"ax",@progbits
	.globl find_item_property
	.type find_item_property,@function
find_item_property:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdx
	mov r14d, esi
	mov rax, rdi
	xor r15d, r15d
	mov r12d, GAME_CODE_82DEB0
.Lf0baf:
	test rax, rax
	je .Lf0c08
	cmp r15d, 7
	ja .Lf0c08
	mov rcx, qword ptr [rax + 48]
	movzx edx, word ptr [rax + 56]
	xor esi, esi
.Lf0bc4:
	test rcx, rcx
	je .Lf0be1
	cmp esi, edx
	jae .Lf0be1
	cmp dword ptr [rcx], r14d
	jne .Lf0bd9
	mov edi, dword ptr [rcx + 12]
	test edi, edi
	jne .Lf0bf9
.Lf0bd9:
	inc esi
	add rcx, 24
	jmp .Lf0bc4
.Lf0be1:
	mov esi, dword ptr [rax + 4]
	test esi, esi
	je .Lf0bf2
	mov edi, GAME_E95FB08
	call r12
	jmp .Lf0bf4
.Lf0bf2:
	xor eax, eax
.Lf0bf4:
	inc r15d
	jmp .Lf0baf
.Lf0bf9:
	mov dword ptr [rbx], edi
	mov rax, qword ptr [rcx + 16]
.Lf0bff:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lf0c08:
	and dword ptr [rbx], 0
	xor eax, eax
	jmp .Lf0bff
	.size find_item_property, . - find_item_property
.endif

// Stores the tag maps of an appearance as pairs.
.ifndef FROM_C_save_outfit_tag_maps
	.section .text.save_outfit_tag_maps,"ax",@progbits
	.globl save_outfit_tag_maps
	.type save_outfit_tag_maps,@function
save_outfit_tag_maps:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r9, qword ptr [rip + outfit_work_buffer]
	mov eax, esi
	xor esi, esi
	mov r8d, eax
	mov dword ptr [rbp - 44], eax
.Lf0c73:
	cmp rsi, 2
	je .Lf0d67
	imul rcx, rsi, 24
	mov r14d, esi
	mov rax, rdi
	xor r15d, r15d
	shl r14d, 8
	or r14d, 4042326016
	mov r10, qword ptr [rdi + rcx + 32]
	movzx r11d, word ptr [rdi + rcx + 40]
	lea rdi, [r9 + 12]
.Lf0ca4:
	test r10, r10
	je .Lf0d3c
	cmp r15d, r11d
	jae .Lf0d3c
	mov edx, dword ptr [r10]
	mov ecx, dword ptr [r10 + 12]
	mov r12, qword ptr [r10 + 16]
	test rsi, rsi
	je .Lf0cce
	cmp edx, 2693733170
	je .Lf0d30
.Lf0cce:
	cmp ecx, 255
	ja .Lf0d47
	test rcx, rcx
	sete r13b
	test r12, r12
	setne bl
	or bl, r13b
	cmp bl, 1
	jne .Lf0d47
	lea ebx, [r8 + rcx + 2]
	cmp ebx, 255
	jg .Lf0d47
	mov ebx, ecx
	movsxd r13, r8d
	or ebx, r14d
	mov dword ptr [r9 + 8*r13], ebx
	mov dword ptr [r9 + 8*r13 + 4], edx
	lea r13, [rdi + 8*r13]
	xor edx, edx
.Lf0d0f:
	cmp rcx, rdx
	je .Lf0d2b
	mov dword ptr [r13 + 8*rdx - 4], 4042326528
	mov ebx, dword ptr [r12 + 4*rdx]
	mov dword ptr [r13 + 8*rdx], ebx
	inc rdx
	jmp .Lf0d0f
.Lf0d2b:
	lea r8d, [r8 + rdx + 1]
.Lf0d30:
	inc r15d
	add r10, 24
	jmp .Lf0ca4
.Lf0d3c:
	inc rsi
	mov rdi, rax
	jmp .Lf0c73
.Lf0d47:
	lea rdi, [rip + aOutfitTagsMapD]
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rbp - 44]
.Lf0d58:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf0d67:
	mov eax, dword ptr [rbp - 44]
	cmp r8d, 254
	jg .Lf0d58
	movsxd rcx, r8d
	inc r8d
	mov dword ptr [r9 + 8*rcx], 4042326529
	mov eax, r8d
	mov edx, dword ptr [rdi + 92]
	mov dword ptr [r9 + 8*rcx + 4], edx
	jmp .Lf0d58
	.size save_outfit_tag_maps, . - save_outfit_tag_maps
.endif

// Checks whether a pair list holds an item.
.ifndef FROM_C_do_pairs_contain_item
	.section .text.do_pairs_contain_item,"ax",@progbits
	.globl do_pairs_contain_item
	.type do_pairs_contain_item,@function
do_pairs_contain_item:
	mov eax, esi
	sar eax, 31
	andn ecx, eax, esi
	xor eax, eax
	push 1
	pop rsi
	xor r8d, r8d
.Lf0da0:
	cmp rcx, r8
	je .Lf0db1
	cmp dword ptr [rdi + 8*r8], edx
	lea r8, [r8 + 1]
	jne .Lf0da0
	mov eax, esi
.Lf0db1:
	ret
	.size do_pairs_contain_item, . - do_pairs_contain_item
.endif

// Returns the game's clothing container of a ped.
.ifndef FROM_C_get_ped_wardrobe_container
	.section .text.get_ped_wardrobe_container,"ax",@progbits
	.globl get_ped_wardrobe_container
	.type get_ped_wardrobe_container,@function
get_ped_wardrobe_container:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	vmovups ymm0, ymmword ptr [rip + outfits_block_244b80]
	test edi, edi
	mov eax, 3495461279
	mov ecx, 120274932
	lea rbx, [rbp - 64]
	cmove rcx, rax
	lea rax, [rbp - 32]
	mov qword ptr [rax], rcx
	mov ecx, esi
	mov qword ptr [rax + 8], rcx
	vmovups ymmword ptr [rbx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_HANDLE_OF_PERSCHAR_OUTFIT
	mov rsi, rax
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	movzx ecx, word ptr [rbx]
	cmp rcx, 191
	ja .Lf0e2e
	shl ecx, 7
	add rcx, GAME_B506570
	cmp qword ptr [rcx + 80], 0
	je .Lf0e2e
	mov edx, dword ptr [rcx + 76]
	xor eax, eax
	dec edx
	cmp edx, 255
	cmovb rax, rcx
	jmp .Lf0e30
.Lf0e2e:
	xor eax, eax
.Lf0e30:
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size get_ped_wardrobe_container, . - get_ped_wardrobe_container
.endif

// Runs model changes, outfit dressing and their previews each frame.
.ifndef FROM_C_update_model_and_outfit_changer
	.section .text.update_model_and_outfit_changer,"ax",@progbits
	.globl update_model_and_outfit_changer
	.type update_model_and_outfit_changer,@function
update_model_and_outfit_changer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1160
	xor ebx, ebx
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .Lf19de
	mov eax, dword ptr [rip + random_outfit_first_option]
	xor ecx, ecx
	cmp dword ptr [rip + random_outfit_second_option], 0
	setne cl
	cmp dword ptr [rip + outfit_capture_mode], 1
	lea esi, [rcx + rcx]
	sete dl
	and cl, dl
	movzx ebx, cl
	inc ebx
	test eax, eax
	cmove ebx, esi
.Lf19de:
	cmp dword ptr [rip + random_outfit_first_option], 0
	je .Lf1a11
	cmp dword ptr [rip + random_outfit_second_option], 0
	je .Lf1a11
	cmp ebx, 2
	lea rax, [rip + random_outfit_first_option]
	lea rcx, [rip + random_outfit_second_option]
	cmove rcx, rax
	mov dword ptr [rcx], 0
	inc dword ptr [rip + game_native_call_count]
.Lf1a11:
	test ebx, ebx
	jne .Lf1a2b
	cmp dword ptr [rip + outfit_capture_mode], 0
	jne .Lf1a2b
	cmp dword ptr [rip + int_2ceb7c], 0
	je .Lf2030
.Lf1a2b:
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	cmp dword ptr [rip + int_2ceb7c], 0
	mov r14, rax
	je .Lf1a6a
	lea rdi, [rip + outfits_block_2e0fd0]
	call get_entity_from_handle
	cmp dword ptr [rip + int_2ceb7c], 0
	je .Lf1a6a
	cmp rax, r14
	sete cl
	test rax, rax
	setne dl
	test cl, dl
	je .Lf1f70
.Lf1a6a:
	and qword ptr [rbp - 208], 0
	vxorps xmm0, xmm0, xmm0
	xor r12d, r12d
	vxorps xmm8, xmm8, xmm8
	mov dword ptr [rbp - 48], ebx
	vmovaps xmmword ptr [rbp - 224], xmm0
	test ebx, ebx
	je .Lf1a9a
	cmp dword ptr [rip + game_blocking_state_flags], 0
	je .Lf1dff
.Lf1a9a:
	vxorps xmm0, xmm0, xmm0
	xor r13d, r13d
.Lf1aa1:
	vmovaps xmmword ptr [rbp - 112], xmm0
	test r13d, r13d
	jne .Lf1ad3
	cmp qword ptr [rip + outfits_long_2e0f20], 0
	jne .Lf1ad3
	cmp qword ptr [rip + outfits_long_2e0f58], 0
	jne .Lf1ad3
	cmp qword ptr [rip + outfits_long_2e0f90], 0
	mov r15d, 0
	je .Lf1fd3
.Lf1ad3:
	vmovaps xmmword ptr [rbp - 80], xmm8
	push 40
	pop rsi
	mov rdi, r14
	call read_pointer_at_offset
	mov rdi, rax
	mov esi, 336
	call read_pointer_at_offset
	mov r14, rax
	lea rbx, [rbp - 1112]
	xor r15d, r15d
.Lf1afd:
	cmp r15, 3
	je .Lf1b1d
	mov rdi, r14
	mov esi, r15d
	call find_nested_ped_data
	mov qword ptr [rbx - 8], rax
	mov dword ptr [rbx], edx
	inc r15
	add rbx, 16
	jmp .Lf1afd
.Lf1b1d:
	and qword ptr [rbp - 576], 0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 88], r13d
	vmovaps xmmword ptr [rbp - 592], xmm0
	push 1
	pop r13
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vmovaps xmm8, xmmword ptr [rbp - 80]
	xor r12d, r12d
	vxorps xmm3, xmm3, xmm3
	xor ebx, ebx
	vmovaps xmmword ptr [rbp - 64], xmm0
.Lf1b55:
	cmp rbx, 3
	je .Lf1c7e
	vmovss xmm0, dword ptr [rbp + 4*rbx - 224]
	vucomiss xmm0, xmm3
	jne .Lf1b74
	jnp .Lf1c76
.Lf1b74:
	mov rax, rbx
	imul rdx, rbx, 56
	lea rcx, [rip + outfits_long_2e0f20]
	shl rax, 4
	mov r14, qword ptr [rbp + rax - 1120]
	mov r15d, dword ptr [rbp + rax - 1112]
	add rdx, rcx
	mov rdi, r14
	mov esi, r15d
	call find_keyed_record
	mov qword ptr [rbp + 8*rbx - 592], rax
	test rax, rax
	je .Lf1bbf
	vmovaps xmm8, xmmword ptr [rbp - 80]
	vxorps xmm3, xmm3, xmm3
	jmp .Lf1c76
.Lf1bbf:
	vmovss xmm0, dword ptr [rip + int_2401d4]
	vmovaps xmm8, xmmword ptr [rbp - 80]
	shl r15, 5
	xor ecx, ecx
	xor eax, eax
	vxorps xmm3, xmm3, xmm3
.Lf1bd8:
	cmp r15, rcx
	je .Lf1c67
	mov edx, ecx
	and edx, -32
	vmovss xmm1, dword ptr [r14 + rdx + 4]
	vucomiss xmm1, xmm3
	jne .Lf1c1d
	jp .Lf1c1d
	add rdx, r14
	vmovss xmm1, dword ptr [rdx + 8]
	vucomiss xmm1, xmm3
	jne .Lf1c1d
	jp .Lf1c1d
	vmovss xmm1, dword ptr [rdx + 12]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vandps xmm1, xmm1, xmmword ptr [rbp - 64]
	vucomiss xmm2, xmm1
	jae .Lf1c23
.Lf1c1d:
	add rcx, 32
	jmp .Lf1bd8
.Lf1c23:
	vmovss xmm2, dword ptr [rdx + 16]
	vucomiss xmm2, xmm3
	jb .Lf1c1d
	vmovss xmm4, dword ptr [rip + int_2401d4]
	vucomiss xmm4, xmm2
	jb .Lf1c1d
	vmovss xmm2, dword ptr [rdx + 20]
	vucomiss xmm2, xmm3
	jb .Lf1c1d
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vucomiss xmm4, xmm2
	jb .Lf1c1d
	vmulss xmm1, xmm1, xmm2
	vucomiss xmm0, xmm1
	vminss xmm0, xmm1, xmm0
	cmova rax, rdx
	jmp .Lf1c1d
.Lf1c67:
	test rax, rax
	mov qword ptr [rbp + 8*rbx - 592], rax
	cmove r13d, r12d
.Lf1c76:
	inc rbx
	jmp .Lf1b55
.Lf1c7e:
	xor ebx, ebx
	xor r12d, r12d
.Lf1c83:
	cmp r12, 168
	je .Lf1d84
	lea rax, [rip + outfits_long_2e0f20]
	lea rdx, [rax + r12]
	test r13d, r13d
	je .Lf1d58
	mov r14, qword ptr [rbp + 2*rbx - 592]
	test r14, r14
	je .Lf1d58
	mov rdi, qword ptr [rbp + 4*rbx - 1120]
	mov esi, dword ptr [rbp + 4*rbx - 1112]
	call find_keyed_record
	test rax, rax
	jne .Lf1cee
	lea rcx, [rip + outfits_long_2e0f20]
	mov qword ptr [r12 + rcx], r14
	vmovups xmm0, xmmword ptr [r14]
	vmovups xmmword ptr [r12 + rcx + 8], xmm0
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [r12 + rcx + 24], rax
.Lf1cee:
	vmovss xmm0, dword ptr [rbp + rbx - 224]
	vmovss xmm1, dword ptr [rbp + rbx - 212]
	lea rax, [rip + outfits_long_2e0f20]
	mov rdi, r14
	lea r15, [r12 + rax + 32]
	and dword ptr [r15], 0
	mov rsi, r15
	vmovss dword ptr [r15 + 4], xmm0
	and dword ptr [r15 + 8], 0
	vmovss dword ptr [r15 + 12], xmm1
	vbroadcastss xmm1, dword ptr [rip + int_23fd10]
	vmovlps qword ptr [r15 + 16], xmm1
	call are_keys_equal
	vmovaps xmm8, xmmword ptr [rbp - 80]
	test eax, eax
	jne .Lf1d77
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [r14 + 16], rax
	vmovups xmm0, xmmword ptr [r15]
	vmovups xmmword ptr [r14], xmm0
	jmp .Lf1d77
.Lf1d58:
	cmp qword ptr [rdx], 0
	je .Lf1d77
	mov rdi, qword ptr [rbp + 4*rbx - 1120]
	mov esi, dword ptr [rbp + 4*rbx - 1112]
	call restore_saved_entry
	vmovaps xmm8, xmmword ptr [rbp - 80]
.Lf1d77:
	add r12, 56
	add rbx, 4
	jmp .Lf1c83
.Lf1d84:
	mov rax, qword ptr [rip + outfits_long_2e0f58]
	or rax, qword ptr [rip + outfits_long_2e0f20]
	xor r12d, r12d
	or rax, qword ptr [rip + outfits_long_2e0f90]
	setne r12b
	test r13d, r13d
	je .Lf1fcc
	xor r15d, r15d
	cmp dword ptr [rbp - 88], 0
	mov ebx, dword ptr [rbp - 48]
	mov dword ptr [rip + int_2ceb7c], r12d
	je .Lf1fda
	vxorps xmm0, xmm0, xmm0
	vcmpneqss xmm2, xmm0, dword ptr [rbp - 112]
	vcmpneqss xmm1, xmm8, xmm0
	vorps xmm1, xmm2, xmm1
	vmovss xmm2, dword ptr [rbp - 216]
	vmovd eax, xmm1
	vucomiss xmm2, xmm0
	setp cl
	setne dl
	or dl, cl
	or dl, al
	movzx eax, dl
	and eax, 1
	push 2
	pop r15
	sub r15d, eax
	jmp .Lf1fda
.Lf1dff:
	mov rdi, r14
	call get_protagonist_slot_choice
	test eax, eax
	js .Lf247b
	mov eax, dword ptr [rip + preview_stage]
	vxorps xmm8, xmm8, xmm8
	cmp eax, 2
	jne .Lf2536
.Lf1e23:
	lea r15, [rbp - 592]
	mov rdi, r14
	mov rsi, r15
	call get_entity_script_handle
	mov rsi, qword ptr [rip + worn_item_buffer]
	mov rdi, r15
	call read_worn_items
	mov rcx, qword ptr [rip + worn_item_buffer]
	and qword ptr [rbp - 208], 0
	and qword ptr [rbp - 1104], 0
	mov edx, eax
	vxorps xmm0, xmm0, xmm0
	mov r13d, 4294966296
	lea rsi, [rip + outfits_data_26866e]
	lea rdi, [rip + outfits_data_268460]
	lea r8, [rip + outfits_data_268780]
	sar edx, 31
	vmovaps xmmword ptr [rbp - 224], xmm0
	vmovaps xmmword ptr [rbp - 1120], xmm0
	andn eax, edx, eax
	xor edx, edx
.Lf1e96:
	cmp rdx, rax
	je .Lf248c
	mov r10, rdx
	shl r10, 4
	cmp dword ptr [rcx + r10 + 8], 729783240
	mov r9d, dword ptr [rcx + r10]
	jne .Lf1edf
	xor r11d, r11d
	mov r10, rsi
.Lf1ebb:
	cmp r11, 524
	je .Lf1f68
	add r10, 2
	cmp r9d, dword ptr [r11 + rdi]
	lea r11, [r11 + 4]
	jne .Lf1ebb
	movsx r13d, word ptr [r10]
	jmp .Lf1f68
.Lf1edf:
	add r10, rcx
	cmp dword ptr [r10 + 4], 1155669136
	jne .Lf1f68
	mov r11d, 1700
	xor r10d, r10d
.Lf1ef5:
	mov r15d, r11d
	sub r15d, r10d
	jbe .Lf1f65
	shr r15d
	lea ebx, [r15 + r10]
	cmp dword ptr [r8 + 8*rbx], r9d
	jb .Lf1f11
	mov r11d, ebx
	jne .Lf1ef5
	jmp .Lf1f18
.Lf1f11:
	lea r10d, [r15 + r10 + 1]
	jne .Lf1ef5
.Lf1f18:
	lea r9, [r8 + 8*rbx]
	xor r11d, r11d
	mov r10b, byte ptr [r9 + 7]
	cmp r10b, 4
	sete r11b
	cmp r10b, 5
	push 2
	pop r10
	cmove r11d, r10d
	mov r10, qword ptr [rbp + 8*r11 - 1120]
	test r10, r10
	sete bl
	cmp r10, r9
	sete r15b
	or r15b, bl
	mov ebx, dword ptr [rbp - 48]
	cmovne r10, r9
	mov qword ptr [rbp + 8*r11 - 1120], r10
	jne .Lf1f68
	jmp .Lf66bd
.Lf1f65:
	mov ebx, dword ptr [rbp - 48]
.Lf1f68:
	inc rdx
	jmp .Lf1e96
.Lf1f70:
	push 40
	pop rsi
	mov rdi, rax
	call read_pointer_at_offset
	mov rdi, rax
	mov esi, 336
	call read_pointer_at_offset
	mov r15, rax
	lea r12, [rip + outfits_long_2e0f20]
	xor r13d, r13d
.Lf1f95:
	cmp r13, 3
	je .Lf1a6a
	cmp qword ptr [r12], 0
	je .Lf1fc3
	mov rdi, r15
	mov esi, r13d
	call find_nested_ped_data
	mov esi, edx
	mov rdi, rax
	mov rdx, r12
	call restore_saved_entry
	and qword ptr [r12], 0
.Lf1fc3:
	inc r13
	add r12, 56
	jmp .Lf1f95
.Lf1fcc:
	push -1
	pop r15
	mov ebx, dword ptr [rbp - 48]
.Lf1fd3:
	mov dword ptr [rip + int_2ceb7c], r12d
.Lf1fda:
	cmp dword ptr [rip + outfits_int_2e0fcc], r15d
	jne .Lf1feb
	cmp dword ptr [rip + outfit_capture_mode], ebx
	je .Lf2030
.Lf1feb:
	vmovss xmm0, dword ptr [rip + int_240a04]
	lea rdi, [rip + aSkinMatchDStat]
	mov esi, ebx
	mov edx, r15d
	xor eax, eax
	vmulss xmm1, xmm0, dword ptr [rbp - 112]
	vmulss xmm2, xmm8, xmm0
	vmulss xmm0, xmm0, dword ptr [rbp - 216]
	vcvttss2si ecx, xmm1
	vcvttss2si r8d, xmm2
	vcvttss2si r9d, xmm0
	call write_log_line
	mov dword ptr [rip + outfits_int_2e0fcc], r15d
	mov dword ptr [rip + outfit_capture_mode], ebx
.Lf2030:
	cmp qword ptr [rip + old_player_ped_to_delete], 0
	je .Lf2048
	cmp dword ptr [rip + model_change_stage], 0
	jne .Lf2048
	call delete_old_player_ped
.Lf2048:
	push 1
	pop rcx
	cmp dword ptr [rip + integrity_block_frame], 0
	je .Lf206e
	xor eax, eax
	mov dword ptr [rip + is_model_changer_camera_on], eax
	mov dword ptr [rip + is_outfit_pose_enabled], eax
	mov dword ptr [rip + int_2ca1f0], ecx
	mov dword ptr [rip + int_2ca1f4], ecx
.Lf206e:
	mov rdi, qword ptr [rip + preview_outfit_request]
	test rdi, rdi
	je .Lf2088
	call is_preview_still_wanted
	test eax, eax
	jne .Lf2088
	call clear_preview_request
.Lf2088:
	mov rax, qword ptr [rip + preview_item_pair]
	mov rdx, qword ptr [rip + preview_request]
	mov rcx, qword ptr [rip + previewed_item_key]
	or rdx, rax
	or rdx, rcx
	jne .Lf20b2
	cmp dword ptr [rip + pending_preview_item], 0
	je .Lf21f5
.Lf20b2:
	mov rsi, qword ptr [rip + pending_outfit_item]
	or rsi, qword ptr [rip + selected_preview_item]
	mov dl, 1
	jne .Lf20d1
	cmp dword ptr [rip + pending_character_choice], 0
	je .Lf2288
.Lf20d1:
	mov sil, 1
	mov bl, 1
.Lf20d6:
	mov dword ptr [rbp - 48], esi
.Lf20d9:
	test rcx, rcx
	movzx edx, dl
	setne cl
	test rax, rax
	mov dword ptr [rbp - 80], edx
	setne al
	cmp dword ptr [rip + data_2d16b4], 0
	mov esi, dword ptr [rip + menu_page_number]
	setne r13b
	cmp dword ptr [rip + is_menu_open], 0
	mov qword ptr [rbp - 64], rsi
	lea esi, [rsi - 157]
	mov r15d, dword ptr [rip + pending_preview_item]
	setne dl
	cmp esi, 2
	setb r12b
	or al, cl
	and r12b, dl
	test r15d, r15d
	setne cl
	or cl, al
	or cl, r12b
	cmp cl, 1
	jne .Lf265f
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov rdi, rax
	mov qword ptr [rbp - 112], rax
	call get_protagonist_slot_choice
	mov ecx, dword ptr [rip + outfit_changer_model_group]
	mov r14d, eax
	cmp ecx, r14d
	je .Lf2196
	cmp r15d, -3
	jne .Lf216e
	xor r15d, r15d
	mov dword ptr [rip + pending_preview_item], 0
.Lf216e:
	cmp r14d, 1
	je .Lf2189
	mov eax, dword ptr [rip + int_2ca1f4]
	cmp eax, 8
	jl .Lf2189
	mov dword ptr [rip + int_2ca1f4], 1
.Lf2189:
	mov dword ptr [rip + outfit_changer_model_group], r14d
	inc dword ptr [rip + game_native_call_count]
.Lf2196:
	test r15d, r15d
	je .Lf2334
	mov dword ptr [rip + pending_preview_item], 0
	cmp r15d, -4
	jne .Lf2337
	mov rax, qword ptr [rip + outfits_data_2de980]
	mov rcx, qword ptr [rip + previewed_item_key]
	movabs rdx, -4294967296
	movabs rsi, 17179869184
	and rax, rdx
	cmp rax, rsi
	sete al
	and rcx, rdx
	cmp rcx, rsi
	sete cl
	or cl, al
	movzx r15d, cl
	neg r15d
	jmp .Lf2337
.Lf21f5:
	cmp dword ptr [rip + is_menu_open], 0
	je .Lf2abb
	mov edx, dword ptr [rip + menu_page_number]
	cmp edx, 157
	je .Lf20b2
	mov edx, dword ptr [rip + menu_page_number]
	cmp edx, 158
	je .Lf20b2
	mov edx, dword ptr [rip + menu_page_number]
	cmp edx, 20
	je .Lf20b2
	mov edx, dword ptr [rip + menu_page_number]
	cmp edx, 120
	je .Lf20b2
	mov edx, dword ptr [rip + menu_page_number]
	cmp edx, 31
	je .Lf20b2
	mov edx, dword ptr [rip + menu_page_number]
	cmp edx, 255
	je .Lf20b2
	mov edx, dword ptr [rip + menu_page_number]
	cmp edx, 68
	je .Lf20b2
	mov edx, dword ptr [rip + menu_page_number]
	cmp edx, 23
	je .Lf20b2
	jmp .Lf2abb
.Lf2288:
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .Lf20d1
	cmp dword ptr [rip + model_change_stage], 0
	jne .Lf20d1
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .Lf20d1
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .Lf20d1
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .Lf20d1
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	jne .Lf20d1
	mov esi, dword ptr [rip + outfit_request_countdown]
	or esi, dword ptr [rip + menu_command_code]
	jne .Lf20d1
	test dword ptr [rip + player_state_flags], 16
	jne .Lf20d1
	xor ebx, ebx
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .Lf79ab
	test byte ptr [rip + is_model_change_locked], 1
	jne .Lf79ab
	mov esi, dword ptr [rip + is_redress_pending]
	test esi, esi
	setne dil
	or esi, dword ptr [rip + outfit_settle_until_frame]
	je .Lf8081
	mov dword ptr [rbp - 48], edi
	jmp .Lf8092
.Lf2334:
	xor r15d, r15d
.Lf2337:
	mov rax, qword ptr [rip + preview_item_pair]
	test rax, rax
	je .Lf2364
	mov rcx, qword ptr [rbp - 112]
	cmp qword ptr [rip + preview_applied_ped], rcx
	jne .Lf235f
	xor ecx, ecx
	cmp eax, 546
	setae cl
	cmp r14d, ecx
	je .Lf236d
.Lf235f:
	call reset_preview_state
.Lf2364:
	test r14d, r14d
	js .Lf265a
.Lf236d:
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .Lf265a
	cmp r15d, -1
	je .Lf265a
	cmp dword ptr [rip + is_menu_open], 0
	je .Lf23cc
	cmp dword ptr [rbp - 64], 62
	ja .Lf23aa
	mov eax, dword ptr [rbp - 64]
	movabs rcx, 4611686018566848512
	bt rcx, rax
	jb .Lf265a
.Lf23aa:
	mov rax, qword ptr [rbp - 64]
	add eax, 4294967083
	cmp eax, 32
	ja .Lf23cc
	movabs rcx, 4563402753
	bt rcx, rax
	jb .Lf265a
.Lf23cc:
	cmp dword ptr [rip + game_blocking_state_flags], 0
	je .Lf2561
	mov eax, dword ptr [rip + game_blocking_state_flags]
	cmp eax, 2
	je .Lf23f3
	mov eax, dword ptr [rip + game_blocking_state_flags]
	cmp eax, 34
	jne .Lf265a
.Lf23f3:
	or r15d, dword ptr [rbp - 80]
	jne .Lf265a
	mov eax, dword ptr [rip + preview_stage]
	cmp eax, 3
	jne .Lf265a
	mov r14, qword ptr [rip + outfits_data_2de980]
	test r14, r14
	je .Lf265a
	cmp qword ptr [rip + preview_item_pair], r14
	jne .Lf265a
	mov eax, dword ptr [rip + preview_built_variant]
	cmp eax, dword ptr [rip + preview_variant_setting]
	jne .Lf265a
	cmp dword ptr [rip + data_2d152c], 0
	je .Lf265a
	cmp dword ptr [rip + data_2d1530], 0
	jne .Lf265a
	cmp qword ptr [rip + preview_request], r14
	jne .Lf265a
	cmp dword ptr [rip + data_2d1578], 0
	mov al, 1
	mov cl, 1
	mov rbx, r14
	jne .Lf265a
	jmp .Lf7ef9
.Lf247b:
	vxorps xmm0, xmm0, xmm0
	xor r13d, r13d
	vxorps xmm8, xmm8, xmm8
	jmp .Lf1aa1
.Lf248c:
	mov rdx, qword ptr [rbp - 1120]
	mov rsi, qword ptr [rbp - 1112]
	mov r15, qword ptr [rbp - 1104]
	mov dword ptr [rbp - 64], r13d
	vxorps xmm8, xmm8, xmm8
	test rdx, rdx
	setne al
	test rsi, rsi
	setne cl
	and cl, al
	test r15, r15
	setne al
	xor r13d, r13d
	and al, cl
	cmp al, 1
	jne .Lf66c5
	mov eax, dword ptr [rdx]
	cmp eax, 340684515
	je .Lf66c5
	vxorps xmm0, xmm0, xmm0
	cmp eax, 536499420
	je .Lf66c9
	cmp ebx, 1
	jne .Lf67df
	mov r13, rsi
	mov rdi, rsi
	mov rsi, rdx
	mov rbx, rdx
	call compute_skin_brightness_correction
	mov rdi, r15
	mov rsi, rbx
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovss dword ptr [rbp - 220], xmm0
	mov r15, rbx
	call compute_skin_brightness_correction
	vmovaps xmm8, xmmword ptr [rbp - 80]
	vmovaps xmm10, xmm0
	vmovss dword ptr [rbp - 216], xmm0
	vxorps xmm0, xmm0, xmm0
	jmp .Lf67ff
.Lf2536:
	mov eax, dword ptr [rip + preview_stage]
	cmp eax, 3
	jne .Lf1a9a
	cmp dword ptr [rip + has_preview_variants], 0
	vxorps xmm0, xmm0, xmm0
	mov r13d, 0
	jne .Lf1aa1
	jmp .Lf1e23
.Lf2561:
	cmp qword ptr [rip + previewed_item_key], 0
	je .Lf2650
	test r15d, r15d
	jne .Lf264b
	or bl, r13b
	movzx eax, bl
	or eax, dword ptr [rip + dress_target_mode]
	jne .Lf264b
	cmp dword ptr [rip + outfit_apply_stage], 0
	je .Lf25b8
	mov eax, dword ptr [rip + outfit_apply_stage]
	xor ecx, ecx
	lea rdx, [rip + outfits_data_268460]
.Lf25a2:
	cmp rcx, 524
	je .Lf264b
	cmp eax, dword ptr [rcx + rdx]
	lea rcx, [rcx + 4]
	jne .Lf25a2
.Lf25b8:
	mov rax, qword ptr [rbp - 112]
	cmp qword ptr [rip + preview_applied_ped], rax
	jne .Lf264b
	lea rdi, [rip + preview_ped_handle]
	call get_entity_from_handle
	cmp rax, qword ptr [rbp - 112]
	jne .Lf264b
	mov rax, qword ptr [rip + previewed_item_key]
	xor ecx, ecx
	cmp eax, 546
	setae cl
	cmp r14d, ecx
	jne .Lf264b
	cmp dword ptr [rbp - 80], 0
	jne .Lf265f
	cmp dword ptr [rip + data_2d152c], 0
	jne .Lf265f
	cmp dword ptr [rbp - 64], 19
	jne .Lf2614
	mov ecx, dword ptr [rip + preview_variant_wanted]
	cmp ecx, dword ptr [rip + preview_variant_setting]
	jne .Lf265f
.Lf2614:
	mov qword ptr [rip + outfits_data_2de980], rax
	mov qword ptr [rip + preview_item_pair], rax
	and qword ptr [rip + previewed_item_key], 0
	mov eax, dword ptr [rip + preview_variant_setting]
	mov dword ptr [rip + preview_built_variant], eax
	mov dword ptr [rip + preview_stage], 1
	inc dword ptr [rip + game_native_call_count]
	jmp .Lf2fe0
.Lf264b:
	call reset_preview_state
.Lf2650:
	cmp dword ptr [rbp - 80], 0
	je .Lf2fe0
.Lf265a:
	call reset_preview_state
.Lf265f:
	call get_highlighted_model
	mov rbx, rax
.Lf2667:
	mov rax, rbx
	movabs rcx, -4294967296
	movabs rdx, 4294967296
	and rax, rcx
	cmp rax, rdx
	jne .Lf269a
	call check_worn_outfit_kits
	test rax, rax
	je .Lf269a
	call check_worn_outfit_kits
	mov ebx, ebx
	or rbx, rax
.Lf269a:
	cmp dword ptr [rbp - 80], 0
	je .Lf26a5
	xor r13d, r13d
	jmp .Lf26c4
.Lf26a5:
	cmp dword ptr [rip + is_model_changer_camera_on], 0
	mov r13b, 1
	jne .Lf26c4
	mov rax, rbx
	shr rax, 32
	add rax, -3
	cmp rax, 2
	setb r13b
.Lf26c4:
	cmp qword ptr [rip + preview_asset_request], 0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 1120], xmm0
	je .Lf2760
	lea rdi, [rip + preview_ped_handle]
	call get_entity_from_handle
	test rax, rax
	je .Lf2748
	lea rdi, [rip + preview_ped_handle]
	mov r14, rax
	call get_model_hash_by_handle
	cmp rax, qword ptr [rip + preview_ped_model_hash]
	jne .Lf2748
	lea r15, [rbp - 1120]
	mov rdi, r14
	mov rsi, r15
	call read_ped_head_values
	mov r15, qword ptr [r15]
	test eax, eax
	mov eax, dword ptr [rip + data_2d152c]
	setne cl
	test r15, r15
	setne dl
	test cl, dl
	jne .Lf276c
	test eax, eax
	je .Lf2756
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	cmp r14, rax
	je .Lf6903
.Lf2748:
	cmp dword ptr [rip + data_2d152c], 0
	je .Lf2756
	call reset_preview_state
.Lf2756:
	call update_preview_request
	jmp .Lf2abb
.Lf2760:
	mov eax, dword ptr [rip + data_2d152c]
	xor r15d, r15d
	xor r14d, r14d
.Lf276c:
	test eax, eax
	je .Lf29b1
	cmp dword ptr [rip + data_2d1530], 0
	sete r12b
	and r12b, r13b
	cmp dword ptr [rip + data_2d1578], 2
	jne .Lf286e
	cmp r15, qword ptr [rip + outfits_data_2d1550]
	jne .Lf283f
	lea rdi, [rip + preview_model_request]
	call release_asset_request
	mov rdi, qword ptr [rip + preview_loading_item]
	test rdi, rdi
	je .Lf27bb
	xor esi, esi
	call request_model_asset
.Lf27bb:
	vmovaps xmm0, xmmword ptr [rip + outfits_data_2d1550]
	mov rax, qword ptr [rip + active_preview_state]
	mov rsi, qword ptr [rip + outfits_data_2d1548]
	mov rdx, qword ptr [rip + next_preview_request]
	mov qword ptr [rip + outfits_long_2d1518], rax
	vmovups xmmword ptr [rip + preview_model_request], xmm0
	mov qword ptr [rip + preview_loading_item], rsi
	mov qword ptr [rip + preview_request], rdx
	shr rdx, 32
	mov ecx, dword ptr [rip + menu_frame_counter]
	add rdx, -3
	mov dword ptr [rip + preview_started_frame], ecx
	cmp rdx, 1
	ja .Lf2829
	mov eax, dword ptr [rip + outfits_data_2d1574]
	mov rcx, qword ptr [rip + outfits_data_2d156c]
	mov dword ptr [rip + outfits_int_2de9a0], eax
	mov qword ptr [rip + preview_outfit_data], rcx
.Lf2829:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + active_preview_state], ymm0
	vmovups ymmword ptr [rip + next_preview_request], ymm0
	jmp .Lf286e
.Lf283f:
	cmp r15, qword ptr [rip + preview_model_request]
	jne .Lf285d
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + outfits_data_2d1568]
	cmp eax, 24
	jb .Lf6903
.Lf285d:
	mov rax, qword ptr [rip + next_preview_request]
	xor r12d, r12d
	mov qword ptr [rip + outfits_long_2d14e8], rax
.Lf286e:
	cmp r15, qword ptr [rip + preview_model_request]
	jne .Lf2954
	cmp rbx, qword ptr [rip + preview_request]
	sete al
	and al, r13b
	cmp al, 1
	jne .Lf28ab
	cmp dword ptr [rip + data_2d1530], 0
	jne .Lf28ab
	mov edi, GAME_E0DBCB0
	vzeroupper
	call read_game_global_pointer
	cmp r14, rax
	je .Lf2de3
.Lf28ab:
	test r12b, r12b
	je .Lf291b
	test rbx, rbx
	je .Lf291b
	mov r13, rbx
	shr r13, 32
	cmp r13, 4
	ja .Lf291b
	push 25
	pop rax
	bt eax, r13d
	jae .Lf291b
	mov rcx, qword ptr [rip + preview_request]
	shr rcx, 32
	cmp rcx, 4
	ja .Lf291b
	bt eax, ecx
	jae .Lf291b
	mov rax, qword ptr [rip + outfit_kit_count_pointer]
	cmp dword ptr [rax], 0
	je .Lf291b
	add r13, -3
	cmp r13, 2
	jb .Lf2905
	mov edi, ebx
	vzeroupper
	call is_model_available
	test eax, eax
	jne .Lf291b
.Lf2905:
	mov edi, GAME_E0DBCB0
	vzeroupper
	call read_game_global_pointer
	cmp r14, rax
	je .Lf69b3
.Lf291b:
	cmp qword ptr [rip + outfits_data_2de980], 0
	setne al
	and r12b, al
	cmp r12b, 1
	jne .Lf6890
	mov rax, rbx
	shr rax, 32
	jne .Lf6890
	mov qword ptr [rip + outfits_long_2d14e8], rbx
	vzeroupper
	call take_over_next_preview
	jmp .Lf2abb
.Lf2954:
	mov eax, dword ptr [rip + data_2d1530]
	test eax, eax
	jne .Lf297d
	cmp r15, qword ptr [rip + preview_shown_item]
	jne .Lf297d
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + preview_started_frame]
	cmp eax, 24
	jae .Lf2981
	jmp .Lf6903
.Lf297d:
	test eax, eax
	jne .Lf2989
.Lf2981:
	vzeroupper
	call reset_preview_state
.Lf2989:
	vzeroupper
	call update_preview_request
	mov rax, rbx
	shr rax, 32
	cmp rax, 3
	je .Lf29a3
	cmp eax, 4
	jne .Lf29b1
.Lf29a3:
	cmp qword ptr [rip + preview_item_pair], 0
	je .Lf2abb
.Lf29b1:
	mov rcx, qword ptr [rip + preview_request]
	mov edx, dword ptr [rbp - 48]
	cmp rbx, rcx
	setne al
	or dl, al
	jne .Lf2a36
	mov rax, qword ptr [rip + preview_asset_request]
	test rax, rax
	sete dl
	or dl, r13b
	je .Lf2a36
	test rbx, rbx
	je .Lf2abb
	cmp dword ptr [rip + outfits_block_2d1528], 0
	jne .Lf2abb
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + preview_started_frame]
	mov r12, rbx
	shr r12, 32
	cmp ecx, 900
	jbe .Lf2ec9
.Lf2a0c:
	add r12, -3
	cmp r12, 1
	ja .Lf2756
.Lf2a1a:
	mov rdi, rbx
	call queue_next_preview
	test eax, eax
	jne .Lf2756
	xor edi, edi
	call show_refusal_message
	jmp .Lf2756
.Lf2a36:
	xor r14d, r14d
	test rbx, rbx
	je .Lf2a7d
	mov rax, qword ptr [rip + pending_outfit_item]
	push 1
	pop r14
	or rax, qword ptr [rip + selected_preview_item]
	jne .Lf2a7d
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .Lf2a7d
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .Lf2a7d
	cmp dword ptr [rip + outfits_block_2d1528], 0
	mov r14d, 0
	je .Lf2a7d
	xor r14d, r14d
	cmp rbx, rcx
	sete r14b
.Lf2a7d:
	mov rax, qword ptr [rip + preview_model_request]
	or rax, qword ptr [rip + preview_loading_item]
	je .Lf2a92
	call update_preview_request
.Lf2a92:
	mov qword ptr [rip + preview_request], rbx
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + preview_started_frame], eax
	and qword ptr [rip + outfits_data_2d1534], 0
	and dword ptr [rip + outfits_int_2d1524], 0
	mov dword ptr [rip + outfits_block_2d1528], r14d
.Lf2abb:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 592], ymm0
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 62
	je .Lf2aec
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 196
	je .Lf2aec
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 197
	jne .Lf2b60
.Lf2aec:
	test dword ptr [rip + menu_frame_counter], 15
	je .Lf2b01
	cmp dword ptr [rip + chosen_entry_hash], 0
	jne .Lf2b60
.Lf2b01:
	lea r14, [rbp - 592]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	xor ebx, ebx
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .Lf2b2f
	mov rbx, qword ptr [rax + 32]
.Lf2b2f:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Lf2b4e
	mov eax, dword ptr [rbx + 104]
	mov rdi, rbx
	mov dword ptr [rip + chosen_entry_hash], eax
	call get_ped_gender_letter
	jmp .Lf2b5a
.Lf2b4e:
	mov dword ptr [rip + chosen_entry_hash], 0
	xor eax, eax
.Lf2b5a:
	mov dword ptr [rip + outfits_int_2e1144], eax
.Lf2b60:
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .Lf2b70
	and dword ptr [rip + is_look_reapply_allowed], 0
.Lf2b70:
	mov eax, dword ptr [rip + outfit_change_busy_state]
	test eax, eax
	je .Lf2bc2
	cmp dword ptr [rip + outfits_int_2e1134], 0
	jne .Lf2bc2
	mov eax, dword ptr [rip + soft_swap_stage]
	cmp eax, dword ptr [rip + outfits_block_2d15c8]
	jne .Lf2bbc
	lea rdi, [rip + changer_ped_handle]
	vzeroupper
	call get_entity_from_handle
	mov edi, GAME_E0DBCB0
	mov rbx, rax
	call read_game_global_pointer
	cmp rbx, rax
	jne .Lf2bbc
	mov dword ptr [rip + soft_swap_stage], 0
.Lf2bbc:
	mov eax, dword ptr [rip + outfit_change_busy_state]
.Lf2bc2:
	mov bl, 1
	test eax, eax
	je .Lf2bfa
	cmp dword ptr [rip + integrity_block_frame], 0
	je .Lf2beb
.Lf2bd1:
	lea rdi, [rip + outfits_block_2d15c8]
	mov eax, GAME_CODE_2EEE7D0
	vzeroupper
	call rax
	and dword ptr [rip + outfit_change_busy_state], 0
	jmp .Lf2bfa
.Lf2beb:
	cmp dword ptr [rip + outfits_int_2e1134], 0
	je .Lf2c82
.Lf2bf8:
	xor ebx, ebx
.Lf2bfa:
	cmp dword ptr [rip + integrity_block_frame], 0
	je .Lf2c1c
	xor eax, eax
	mov dword ptr [rip + soft_swap_wait_stage], eax
	mov dword ptr [rip + soft_swap_reload_stage], eax
	mov dword ptr [rip + soft_swap_stage], eax
	jmp .Lf32ac
.Lf2c1c:
	test bl, bl
	je .Lf30d2
	cmp dword ptr [rip + soft_swap_stage], 0
	je .Lf2c69
	cmp dword ptr [rip + is_look_reapply_allowed], 0
	jne .Lf2c69
	push 16
	pop rdi
	vzeroupper
	call take_button_press
	test eax, eax
	jne .Lf2c69
	call check_worn_outfit_kits
	test rax, rax
	je .Lf2c69
	mov ecx, dword ptr [rip + soft_swap_stage]
	or rax, rcx
	mov qword ptr [rip + selected_preview_item], rax
	mov dword ptr [rip + soft_swap_stage], 0
.Lf2c69:
	cmp dword ptr [rip + soft_swap_stage], 0
	lea r14, [rip + soft_swap_reload_stage]
	je .Lf2c94
	lea rax, [rip + soft_swap_stage]
	jmp .Lf2ca4
.Lf2c82:
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .Lf2bd1
	jmp .Lf2bf8
.Lf2c94:
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	mov rax, r14
	je .Lf2ea0
.Lf2ca4:
	mov ebx, dword ptr [rax]
	test ebx, ebx
	je .Lf32ac
	mov ecx, dword ptr [rip + soft_swap_stage]
	xor eax, eax
	test ecx, ecx
	sete al
	mov dword ptr [rip + outfits_int_2e1134], eax
	je .Lf2cd5
	and dword ptr [rip + is_look_reapply_allowed], 0
	lea r14, [rip + soft_swap_stage]
	xor eax, eax
	jmp .Lf2cec
.Lf2cd5:
	xor eax, eax
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	lea rdx, [rip + soft_swap_wait_stage]
	sete al
	cmove r14, rdx
.Lf2cec:
	test ecx, ecx
	mov dword ptr [rip + outfits_int_2e1130], eax
	mov dword ptr [r14], 0
	setne cl
	or cl, al
	test cl, 1
	jne .Lf2d3c
	lea r14, [rbp - 592]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, r14
	vmovaps xmmword ptr [r14], xmm0
	vzeroupper
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [r14]
	mov eax, dword ptr [rip + outfits_int_2e1130]
	vmovaps xmmword ptr [rip + changer_ped_handle], xmm0
.Lf2d3c:
	test eax, eax
	je .Lf2d5c
	lea rdi, [rip + changer_ped_handle]
	lea rsi, [rbp - 336]
	vzeroupper
	call get_outfit_target_ped
.Lf2d56:
	test eax, eax
	jne .Lf2d7d
	jmp .Lf2dd7
.Lf2d5c:
	cmp dword ptr [rip + outfits_int_2e1134], 0
	je .Lf3045
	lea rdi, [rip + changer_ped_handle]
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .Lf2dd7
.Lf2d7d:
	lea rdi, [rip + changer_ped_handle]
	call get_model_hash_by_handle
	test rax, rax
	je .Lf2dd7
	lea rdi, [rip + changer_ped_handle]
	call get_model_hash_by_handle
	mov ecx, GAME_CODE_2EC0430
	mov rdi, rax
	mov esi, ebx
	call rcx
	mov qword ptr [rip + outfits_block_2d15c8], rax
	mov dword ptr [rip + outfits_data_2d15d0], edx
	test eax, eax
	je .Lf2dcb
	shr rax, 32
	mov rdi, rax
	call is_model_allowed
	test eax, eax
	je .Lf3060
.Lf2dcb:
	lea rdi, [rip + aThisOutfitIsNo]
	jmp .Lf329f
.Lf2dd7:
	lea rdi, [rip + aNoPedToDress]
	jmp .Lf329f
.Lf2de3:
	call take_over_next_preview
	mov rax, rbx
	shr rax, 32
	add rax, -3
	cmp rax, 1
	ja .Lf2abb
	mov eax, dword ptr [rip + preview_stage]
	cmp eax, 1
	jne .Lf2abb
	mov rsi, qword ptr [rip + worn_item_buffer]
	lea rdi, [rip + preview_ped_handle]
	call read_worn_items
	mov rdx, qword ptr [rip + preview_request]
	movabs rsi, -4294967296
	mov rcx, qword ptr [rip + worn_item_buffer]
	lea rdi, [rip + preview_item_pair]
	xor r8d, r8d
	movabs r12, 17179869184
	and rdx, rsi
	mov esi, eax
	sar esi, 31
	andn eax, esi, eax
	xor esi, esi
.Lf2e5a:
	cmp rsi, rax
	je .Lf4bea
	mov r10, rsi
	xor r11d, r11d
	shl r10, 4
	lea r9, [rcx + r10]
	mov r10d, dword ptr [rcx + r10]
.Lf2e75:
	cmp r11, 3
	je .Lf2e9b
	cmp r10d, dword ptr [rdi + 4*r11 + 32]
	jne .Lf2e96
	cmp rdx, r12
	jne .Lf2e92
	mov r15d, dword ptr [r9 + 4]
	cmp r15d, dword ptr [rdi + 4*r11 + 44]
	jne .Lf2e96
.Lf2e92:
	bts r8d, r11d
.Lf2e96:
	inc r11
	jmp .Lf2e75
.Lf2e9b:
	inc rsi
	jmp .Lf2e5a
.Lf2ea0:
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	je .Lf32ac
	vzeroupper
	call choose_dress_target_ped
	test eax, eax
	jne .Lf32ac
	lea rax, [rip + soft_swap_wait_stage]
	jmp .Lf2ca4
.Lf2ec9:
	xor edi, edi
	test r12, r12
	cmove edi, ebx
	cmp dword ptr [rip + outfits_data_2d1534], 0
	mov dword ptr [rbp - 80], edi
	je .Lf64d9
.Lf2ee1:
	cmp qword ptr [rip + preview_model_request], 0
	je .Lf2f2d
	test rax, rax
	jne .Lf2f2d
	lea rdi, [rip + preview_ped_handle]
	call get_model_hash_by_handle
	cmp rax, qword ptr [rip + preview_ped_model_hash]
	jne .Lf2a0c
	lea rdi, [rip + preview_ped_handle]
	call get_entity_from_handle
	mov edi, GAME_E0DBCB0
	mov qword ptr [rbp - 64], rax
	call read_game_global_pointer
	cmp qword ptr [rbp - 64], rax
	jne .Lf2a0c
.Lf2f2d:
	mov ecx, dword ptr [rip + menu_frame_counter]
	test r13b, r13b
	je .Lf6ace
	sub ecx, dword ptr [rip + preview_started_frame]
	cmp ecx, 9
	ja .Lf2f5f
	lea eax, [r12 - 3]
	cmp eax, 2
	jb .Lf2abb
	cmp r12d, 1
	je .Lf6ad8
.Lf2f5f:
	cmp qword ptr [rip + preview_asset_request], 0
	je .Lf77a3
.Lf2f6d:
	cmp r15, qword ptr [rip + preview_shown_item]
	jne .Lf2a0c
	mov edi, GAME_E0DBCB0
	mov r15d, ecx
	call read_game_global_pointer
	cmp r14, rax
	jne .Lf2a0c
	cmp r15d, 10
	jb .Lf2abb
	vmovups xmm0, xmmword ptr [rip + preview_model_request]
	lea rdi, [rip + preview_asset_request]
	vmovaps xmmword ptr [rbp - 224], xmm0
	call is_appearance_asset_ready
	test eax, eax
	je .Lf2abb
	cmp r12d, 1
	jne .Lf8217
	lea rsi, [rip + outfits_int_2d1524]
	lea rdi, [rbp - 224]
	call wait_for_asset_variant
	jmp .Lf8223
.Lf2fe0:
	mov eax, r15d
	mov rcx, qword ptr [rbp - 64]
	xor ecx, 157
	xor edx, edx
	movabs rbx, 17179869184
	xor eax, -3
	or ecx, eax
	movabs rax, 12884901888
	sete sil
	jne .Lf7c8d
	mov rdi, qword ptr [rip + outfits_data_2de980]
	xor ecx, ecx
	test rdi, rdi
	je .Lf67be
	movabs r8, -4294967296
	and rdi, r8
	cmp rdi, rbx
	je .Lf67be
	push -3
	pop r15
	xor edx, edx
	jmp .Lf7cd1
.Lf3045:
	lea rdi, [rip + changer_ped_handle]
	lea rsi, [rbp - 336]
	vzeroupper
	call get_player_position
	jmp .Lf2d56
.Lf3060:
	cmp dword ptr [rip + outfits_int_2e1134], 0
	jne .Lf3070
	mov byte ptr [rip + outfits_data_2d15d2], 15
.Lf3070:
	and dword ptr [rip + outfits_int_2e1138], 0
	mov rax, qword ptr [rip + outfits_data_2de960]
	cmp rax, qword ptr [rip + outfits_block_2d15c8]
	jne .Lf30b3
	mov eax, dword ptr [rip + outfits_data_2de968]
	cmp eax, dword ptr [rip + outfits_data_2d15d0]
	jne .Lf30b3
	mov eax, dword ptr [rip + preview_request_serial_value]
	and qword ptr [rip + preview_outfit_request], 0
	and qword ptr [rip + outfits_data_2de960], 0
	mov dword ptr [rip + outfits_int_2e1138], eax
	jmp .Lf30c7
.Lf30b3:
	lea rdi, [rip + outfits_block_2d15c8]
	call start_asset_request
	test eax, eax
	je .Lf3298
.Lf30c7:
	mov qword ptr [rip + outfit_change_busy_state], 1
.Lf30d2:
	vmovups xmm0, xmmword ptr [rip + outfits_block_2d15c8]
	lea rdi, [rbp - 288]
	lea rsi, [rip + outfits_int_2e1138]
	vmovaps xmmword ptr [rdi], xmm0
	vzeroupper
	call wait_for_asset_variant
	mov r14d, eax
	test eax, eax
	je .Lf31f1
	lea rdi, [rip + changer_ped_handle]
	call get_entity_from_handle
	lea rbx, [rip + aApplyRefused]
	test rax, rax
	je .Lf3234
	vmovaps xmm0, xmmword ptr [rip + changer_ped_handle]
	mov rax, qword ptr [rbp - 288]
	mov r14d, dword ptr [rbp - 280]
	lea rsi, [rbp - 1120]
	lea r15, [rbp - 224]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	mov qword ptr [rsi + 24], r14
	and qword ptr [rsi + 32], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r15], ymm0
	push 5
	pop rdx
	mov edi, NATIVE_APPLY_INVENTORY_ITEM_TO_PED
	mov rcx, r15
	vzeroupper
	call call_native_guarded
	mov r12, qword ptr [r15]
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + last_look_change_frame], eax
	test r12b, 1
	je .Lf3196
	cmp dword ptr [rip + outfits_int_2e1130], 0
	je .Lf3196
	lea rdi, [rbp - 1120]
	call find_same_look_peer
.Lf3196:
	mov esi, dword ptr [rip + outfits_block_2d15c8]
	mov ecx, dword ptr [rip + outfits_data_2d15dc]
	test r12b, 1
	lea rdx, [rip + data_252677]
	lea rdi, [rip + aReadyOutfitXSA]
	mov r8, r14
	lea r15, [rip + outfits_block_2d15c8]
	cmove rdx, rbx
	xor eax, eax
	call write_log_line
	mov eax, GAME_CODE_2EEE7D0
	mov rdi, r15
	call rax
	and dword ptr [rip + outfit_change_busy_state], 0
	test r12b, 1
	je .Lf3275
	push 3
	pop rdi
	call play_ui_sound
	jmp .Lf32ac
.Lf31f1:
	mov ecx, dword ptr [rip + outfits_data_2d15dc]
	lea rbx, [rip + data_25a66e]
	inc ecx
	mov dword ptr [rip + outfits_data_2d15dc], ecx
	cmp ecx, 901
	jb .Lf3217
	cmp dword ptr [rip + outfits_int_2e1138], 0
	je .Lf323a
.Lf3217:
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .Lf322d
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	je .Lf66de
.Lf322d:
	cmp ecx, 30
	ja .Lf323a
	jmp .Lf32ac
.Lf3234:
	mov ecx, dword ptr [rip + outfits_data_2d15dc]
.Lf323a:
	mov esi, dword ptr [rip + outfits_block_2d15c8]
	mov r8d, dword ptr [rbp - 280]
	lea rdi, [rip + aReadyOutfitXSA]
	mov rdx, rbx
	xor eax, eax
	lea r15, [rip + outfits_block_2d15c8]
	call write_log_line
	mov eax, GAME_CODE_2EEE7D0
	mov rdi, r15
	call rax
	and dword ptr [rip + outfit_change_busy_state], 0
	test r14d, r14d
	je .Lf3298
.Lf3275:
	lea rdi, [rip + changer_ped_handle]
	call get_entity_from_handle
	test rax, rax
	lea rax, [rip + aThePedIsGone]
	lea rdi, [rip + aTheGameRefused_5]
	cmove rdi, rax
	jmp .Lf329f
.Lf3298:
	lea rdi, [rip + aTheOutfitDidNo_0]
.Lf329f:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.Lf32ac:
	cmp dword ptr [rip + is_redress_pending], 1
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 336], ymm0
	vmovups ymmword ptr [rbp - 224], ymm0
	jne .Lf33f4
	mov rax, qword ptr [rip + redress_item_record]
	lea rsi, [rbp - 1120]
	mov qword ptr [rsi], rax
	mov eax, dword ptr [rip + outfits_data_2df898]
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	lea rbx, [rbp - 224]
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rbx]
	test al, 1
	jne .Lf3323
	mov ecx, dword ptr [rip + redress_wait_frames]
	inc ecx
	mov dword ptr [rip + redress_wait_frames], ecx
	cmp ecx, 301
	jb .Lf33f4
.Lf3323:
	vmovups xmm0, xmmword ptr [rip + redress_ped_handle]
	mov rcx, qword ptr [rip + redress_item_record]
	and qword ptr [rbp - 560], 0
	vmovaps xmmword ptr [rbp - 592], xmm0
	mov qword ptr [rbp - 576], rcx
	mov ecx, dword ptr [rip + outfits_data_2df898]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 288], ymm0
	mov qword ptr [rbp - 568], rcx
	test al, 1
	jne .Lf336f
	lea rsi, [rip + data_25de59]
	jmp .Lf33b2
.Lf336f:
	lea rsi, [rbp - 592]
	push 5
	pop rdx
	lea rbx, [rbp - 288]
	mov edi, NATIVE_APPLY_INVENTORY_ITEM_TO_PED
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rbx]
	lea rsi, [rip + outfits_data_25a2c9]
	lea rcx, [rip + data_25de59]
	test al, 1
	cmove rsi, rcx
	test byte ptr [rbp - 224], 1
	cmove rsi, rcx
.Lf33b2:
	mov edx, dword ptr [rip + redress_wait_frames]
	lea rdi, [rip + aWdbgRedressSDF]
	xor eax, eax
	vzeroupper
	call write_log_line
	mov eax, dword ptr [rip + redress_item_id]
	lea rsi, [rbp - 1120]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	lea rcx, [rbp - 224]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	call call_native_guarded
	and dword ptr [rip + is_redress_pending], 0
.Lf33f4:
	mov eax, dword ptr [rip + outfit_change_retry_count]
	cmp eax, 2
	jl .Lf3463
	lea rdi, [rbp - 592]
	lea rsi, [rbp - 224]
	vzeroupper
	call get_player_position
	test eax, eax
	je .Lf3463
	mov r14d, dword ptr [rip + outfit_change_retry_count]
	mov dword ptr [rip + outfit_change_retry_count], 0
	cmp r14d, 6
	jne .Lf35ec
	lea rbx, [rbp - 592]
	mov rdi, rbx
	call get_model_hash_by_handle
	mov rdi, rax
	call get_protagonist_model_key
	xor edi, edi
	cmp eax, 120274932
	mov rsi, rbx
	sete dil
	call apply_body_type_request
	jmp .Lf3961
.Lf3463:
	mov eax, dword ptr [rip + outfit_retry_at_frame]
	test eax, eax
	je .Lf34a2
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, eax
	js .Lf34a2
	xor r15d, r15d
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .Lf34a5
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .Lf34a5
	cmp dword ptr [rip + model_change_stage], 0
	jne .Lf34a5
	cmp dword ptr [rip + soft_swap_stage], 0
	sete r15b
	jmp .Lf34a5
.Lf34a2:
	xor r15d, r15d
.Lf34a5:
	cmp dword ptr [rip + outfit_change_retry_count], 0
	setne al
	or al, r15b
	test al, 1
	jne .Lf34d9
	cmp dword ptr [rip + outfits_int_2cd4c0], 0
	je .Lf3961
	mov eax, dword ptr [rip + menu_frame_counter]
	push 30
	pop rcx
	xor edx, edx
	div ecx
	cmp edx, 17
	jne .Lf3961
.Lf34d9:
	lea rdi, [rbp - 592]
	lea rsi, [rbp - 224]
	vzeroupper
	call get_player_position
	test eax, eax
	je .Lf3961
	mov rsi, qword ptr [rip + worn_items_before]
	lea rdi, [rbp - 592]
	call read_ped_worn_items
	mov rsi, qword ptr [rip + worn_items_before]
	mov ebx, eax
	xor r14d, r14d
	xor ecx, ecx
.Lf3518:
	cmp rbx, rcx
	je .Lf3532
	imul edx, r14d, 31
	imul r14d, dword ptr [rsi + 8*rcx + 4], 7
	add edx, dword ptr [rsi + 8*rcx]
	inc rcx
	add r14d, edx
	jmp .Lf3518
.Lf3532:
	test eax, eax
	je .Lf3623
	cmp r14d, dword ptr [rip + outfits_int_2e14e8]
	je .Lf3623
	mov dword ptr [rbp - 80], eax
	lea rdi, [rip + aWdbgChangeDIte]
	mov rsi, rbx
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + outfits_int_2e14e4]
	xor r15d, r15d
.Lf3564:
	mov rdi, qword ptr [rip + worn_items_after]
	cmp r15, rbx
	je .Lf3664
	mov rcx, qword ptr [rip + worn_items_before]
	mov edx, eax
	mov r8b, 1
	xor esi, esi
.Lf3582:
	cmp rsi, rdx
	jae .Lf35ad
	test r8b, 1
	je .Lf35ad
	mov r8b, 1
	mov r9d, dword ptr [rdi + 8*rsi]
	cmp r9d, dword ptr [rcx + 8*r15]
	jne .Lf35a8
	mov r8d, dword ptr [rdi + 8*rsi + 4]
	cmp r8d, dword ptr [rcx + 8*r15 + 4]
	setne r8b
.Lf35a8:
	inc rsi
	jmp .Lf3582
.Lf35ad:
	test eax, eax
	setne dl
	test dl, r8b
	je .Lf35e4
	mov r12d, dword ptr [rcx + 8*r15]
	mov r13d, dword ptr [rcx + 8*r15 + 4]
	mov edi, r12d
	call get_item_category_hash
	mov ecx, eax
	lea rdi, [rip + aWdbgXXCatX]
	mov rsi, r12
	mov rdx, r13
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + outfits_int_2e14e4]
.Lf35e4:
	inc r15
	jmp .Lf3564
.Lf35ec:
	mov eax, r14d
	and eax, -2
	cmp eax, 4
	jne .Lf3719
	cmp dword ptr [rip + is_redress_pending], 0
	jne .Lf3961
	cmp r14d, 4
	jne .Lf394f
	lea rdi, [rbp - 592]
	call redress_ped_from_records
	jmp .Lf3961
.Lf3623:
	test r15b, r15b
	jne .Lf3635
	cmp dword ptr [rip + outfit_change_retry_count], 0
	je .Lf3961
.Lf3635:
	and dword ptr [rip + outfit_retry_at_frame], 0
	lea rdi, [rbp - 592]
	mov dword ptr [rip + outfit_change_retry_count], 0
	call get_entity_from_handle
	test rax, rax
	je .Lf3772
	mov r14, qword ptr [rax + 32]
	jmp .Lf3775
.Lf3664:
	xor r15d, r15d
.Lf3667:
	mov ecx, eax
	cmp r15, rcx
	jae .Lf36e3
	mov rcx, qword ptr [rip + worn_items_before]
	mov sil, 1
	xor edx, edx
.Lf367a:
	cmp rdx, rbx
	jae .Lf36a4
	test sil, 1
	je .Lf36a4
	mov sil, 1
	mov r8d, dword ptr [rdi + 8*r15]
	cmp r8d, dword ptr [rcx + 8*rdx]
	jne .Lf369f
	mov esi, dword ptr [rdi + 8*r15 + 4]
	cmp esi, dword ptr [rcx + 8*rdx + 4]
	setne sil
.Lf369f:
	inc rdx
	jmp .Lf367a
.Lf36a4:
	test sil, 1
	je .Lf36de
	mov r12d, dword ptr [rdi + 8*r15]
	mov r13d, dword ptr [rdi + 8*r15 + 4]
	mov edi, r12d
	call get_item_category_hash
	mov ecx, eax
	lea rdi, [rip + aWdbgXXCatX_0]
	mov rsi, r12
	mov rdx, r13
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + outfits_int_2e14e4]
	mov rdi, qword ptr [rip + worn_items_after]
.Lf36de:
	inc r15
	jmp .Lf3667
.Lf36e3:
	mov ebx, dword ptr [rbp - 80]
	mov rsi, qword ptr [rip + worn_items_before]
	mov edx, ebx
	shl edx, 3
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x3f,0xc9,0xf0,0xff
.else
	.byte 0x67,0xe8,0x1a,0xc7,0xf0,0xff
.endif
	mov dword ptr [rip + outfits_int_2e14e4], ebx
	mov dword ptr [rip + outfits_int_2e14e8], r14d
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 90
	mov dword ptr [rip + outfit_retry_at_frame], eax
	jmp .Lf3961
.Lf3719:
	mov rsi, qword ptr [rip + worn_items_before]
	lea rdi, [rbp - 592]
	call read_ped_worn_items
	mov ebx, eax
	cmp r14d, 2
	jne .Lf37c3
	mov rdi, qword ptr [rip + worn_items_copy]
	mov rsi, qword ptr [rip + worn_items_before]
	mov r14d, eax
	shl eax, 3
	mov rdx, rax
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xe2,0xc8,0xf0,0xff
.else
	.byte 0x67,0xe8,0xbd,0xc6,0xf0,0xff
.endif
	mov dword ptr [rip + worn_items_copy_count], r14d
	lea rdi, [rip + aWdbgSnapStored]
	mov rsi, rbx
.Lf3766:
	xor eax, eax
	call write_log_line
	jmp .Lf3961
.Lf3772:
	xor r14d, r14d
.Lf3775:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lf37b0
	mov r14, qword ptr [r14 + 96]
	movabs rax, 7715711471892928598
	cmp r14, rax
	je .Lf37a3
	movabs rax, -292211827658082467
	cmp r14, rax
	jne .Lf37b0
.Lf37a3:
	call is_character_change_running
	test eax, eax
	je .Lf38f3
.Lf37b0:
	lea rdi, [rip + aWdbgAuditSkipp]
	xor eax, eax
	call write_log_line
	jmp .Lf3961
.Lf37c3:
	xor r14d, r14d
	xor r13d, r13d
.Lf37c9:
	mov eax, dword ptr [rip + worn_items_copy_count]
	cmp r14, rbx
	je .Lf3846
	mov rdx, qword ptr [rip + worn_items_copy]
	mov rcx, qword ptr [rip + worn_items_before]
	mov dil, 1
	xor esi, esi
.Lf37e7:
	cmp rsi, rax
	jae .Lf3811
	test dil, 1
	je .Lf3811
	mov dil, 1
	mov r8d, dword ptr [rdx + 8*rsi]
	cmp r8d, dword ptr [rcx + 8*r14]
	jne .Lf380c
	mov edi, dword ptr [rdx + 8*rsi + 4]
	cmp edi, dword ptr [rcx + 8*r14 + 4]
	setne dil
.Lf380c:
	inc rsi
	jmp .Lf37e7
.Lf3811:
	test dil, 1
	je .Lf3841
	mov r15d, dword ptr [rcx + 8*r14]
	mov r12d, dword ptr [rcx + 8*r14 + 4]
	inc r13d
	mov edi, r15d
	call get_item_category_hash
	mov ecx, eax
	lea rdi, [rip + aWdbgSnapXXCatX]
	mov rsi, r15
	mov rdx, r12
	xor eax, eax
	call write_log_line
.Lf3841:
	inc r14
	jmp .Lf37c9
.Lf3846:
	xor r14d, r14d
.Lf3849:
	mov ecx, eax
	cmp r14, rcx
	jae .Lf38c8
	mov rcx, qword ptr [rip + worn_items_copy]
	mov rdx, qword ptr [rip + worn_items_before]
	mov dil, 1
	xor esi, esi
.Lf3863:
	cmp rsi, rbx
	jae .Lf388d
	test dil, 1
	je .Lf388d
	mov dil, 1
	mov r8d, dword ptr [rcx + 8*r14]
	cmp r8d, dword ptr [rdx + 8*rsi]
	jne .Lf3888
	mov edi, dword ptr [rcx + 8*r14 + 4]
	cmp edi, dword ptr [rdx + 8*rsi + 4]
	setne dil
.Lf3888:
	inc rsi
	jmp .Lf3863
.Lf388d:
	test dil, 1
	je .Lf38c3
	mov r15d, dword ptr [rcx + 8*r14]
	mov r12d, dword ptr [rcx + 8*r14 + 4]
	inc r13d
	mov edi, r15d
	call get_item_category_hash
	mov ecx, eax
	lea rdi, [rip + aWdbgSnapXXCatX_0]
	mov rsi, r15
	mov rdx, r12
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + worn_items_copy_count]
.Lf38c3:
	inc r14
	jmp .Lf3849
.Lf38c8:
	test r13d, r13d
	lea rax, [rip + outfits_data_2573f4]
	lea rsi, [rip + aDiff]
	movsxd r8, r13d
	lea rdi, [rip + aWdbgSnapSDNowD]
	mov rdx, rbx
.Lf38e6:
	cmove rsi, rax
	xor eax, eax
	call write_log_line
	jmp .Lf3961
.Lf38f3:
	mov rdi, r14
	call get_protagonist_model_key
	lea r14, [rbp - 336]
	mov eax, eax
	lea rsi, [rbp - 1120]
	and qword ptr [r14], 0
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], 1035335258
	push 2
	pop rdx
	mov edi, NATIVE_GET_HANDLE_OF_PERSCHAR_OUTFIT
	mov rcx, r14
	call call_native_guarded
	mov rax, qword ptr [r14]
	mov ecx, eax
	and ecx, 65472
	cmp ecx, 192
	jb .Lf4a43
	mov esi, eax
	lea rdi, [rip + aWdbgAuditNoLoo]
	jmp .Lf3766
.Lf394f:
	mov esi, dword ptr [rip + outfits_int_2cec4c]
	lea rdi, [rbp - 592]
	call request_remove_clothing_item
.Lf3961:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 336], ymm0
	mov edx, dword ptr [rip + item_index_built_version]
	mov eax, dword ptr [rip + item_index_build_state]
	cmp eax, 2
	jne .Lf41bd
	cmp edx, dword ptr [rip + item_index_version]
	jne .Lf41bd
	cmp dword ptr [rip + outfits_int_2ca1fc], edx
	jne .Lf415d
.Lf399a:
	mov eax, dword ptr [rip + outfits_int_2e157c]
	add eax, dword ptr [rip + outfits_int_2e1570]
	mov r14d, 1024
	lea rbx, [rbp - 1120]
	mov dword ptr [rbp - 356], edx
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	cmp eax, r14d
	cmovl r14d, eax
	xor r15d, r15d
	push 1
	pop r12
	xor r13d, r13d
.Lf39d4:
	cmp r13, r14
	je .Lf3a4d
	mov rax, qword ptr [rip + item_name_offsets]
	cmp word ptr [rax + 2*r13], -2
	jne .Lf3a48
	mov rax, qword ptr [rip + long_2e1580]
	mov rsi, rbx
	mov edi, dword ptr [rax + 4*r13]
	vzeroupper
	call get_item_label_text
	cmp dword ptr [rbp - 1120], 1
	mov ecx, r12d
	je .Lf3a45
	xor esi, esi
.Lf3a0c:
	test rax, rax
	je .Lf3a22
	cmp rsi, 79
	ja .Lf3a22
	cmp byte ptr [rax + rsi], 0
	je .Lf3a22
	inc rsi
	jmp .Lf3a0c
.Lf3a22:
	mov rdi, rax
	call push_item_name_string
	mov rcx, qword ptr [rip + item_name_offsets]
	mov word ptr [rcx + 2*r13], ax
	mov ecx, r15d
	mov rax, qword ptr [rip + sorted_item_indices]
	mov word ptr [rax + 2*r13], r13w
.Lf3a45:
	mov r15d, ecx
.Lf3a48:
	inc r13
	jmp .Lf39d4
.Lf3a4d:
	mov eax, dword ptr [rbp - 356]
	test r15d, r15d
	jne .Lf41bd
	cmp eax, dword ptr [rip + item_index_version]
	jne .Lf41bd
	xor ebx, ebx
	xor r12d, r12d
	mov dword ptr [rbp - 124], 0
.Lf3a74:
	cmp rbx, 3
	je .Lf418b
	lea rax, [rip + name_sort_bucket_starts]
	lea r8, [rip + name_sort_bucket_counts]
	mov r14d, 1024
	mov r13d, dword ptr [rax + 4*rbx]
	mov eax, dword ptr [r8 + 4*rbx]
	lea ecx, [rax + r13]
	sub r14d, r13d
	mov edi, r13d
	cmp ecx, 1025
	cmovl r14d, eax
	xor edx, edx
	mov esi, r14d
	vzeroupper
	call sort_item_indices_by_name
	mov edi, r13d
	mov esi, r14d
	xor edx, edx
	call count_grouped_item_variants
	mov r15d, eax
	mov qword ptr [rbp - 136], rbx
	mov edi, r13d
	mov esi, r14d
	push 1
	pop rbx
	mov edx, ebx
	call sort_item_indices_by_name
	mov edi, r13d
	mov esi, r14d
	mov edx, ebx
	call count_grouped_item_variants
	lea ecx, [r15 + 4*r15]
	mov r15, qword ptr [rbp - 136]
	shl eax, 2
	xor edx, edx
	mov dword ptr [rbp - 120], ecx
	cmp eax, ecx
	mov dword ptr [rbp - 240], eax
	lea rax, [rip + data_2e1588]
	setg dl
	mov dword ptr [rbp - 112], edx
	mov dword ptr [rax + 4*r15], edx
	jg .Lf3b2a
	mov edi, r13d
	mov esi, r14d
	xor edx, edx
	call sort_item_indices_by_name
.Lf3b2a:
	mov ecx, dword ptr [rbp - 124]
	lea rax, [rip + category_name_offsets]
	lea edx, [r14 + r13]
	mov dword ptr [rax + 4*r15], r12d
	lea rax, [rip + category_sorted_starts]
	mov dword ptr [rbp - 304], edx
	mov dword ptr [rax + 4*r15], ecx
	movsxd rax, edx
	lea ecx, [r14 + r13 - 1]
	mov qword ptr [rbp - 80], rax
	mov dword ptr [rbp - 152], ecx
.Lf3b5f:
	movsxd rax, r12d
	mov ecx, r13d
	mov dword ptr [rbp - 156], r12d
	mov qword ptr [rbp - 344], rax
	cmp r13d, dword ptr [rbp - 304]
	jge .Lf3ee5
	mov r15, qword ptr [rip + sorted_item_indices]
	movsxd rax, ecx
	mov rdx, qword ptr [rip + item_name_offsets]
	mov rdi, qword ptr [rip + item_name_strings]
	mov rbx, rax
	movzx r14d, word ptr [r15 + 2*rax]
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 48], rdi
	cmp word ptr [rdx + 2*r14], 0
	js .Lf3eee
	test rdi, rdi
	je .Lf3eee
	lea r12, [rbx + 1]
	mov r13d, ecx
	mov dword ptr [rbp - 64], ecx
.Lf3bc7:
	cmp r12, qword ptr [rbp - 80]
	jge .Lf3bed
	movzx esi, word ptr [r15 + 2*r12]
	mov edx, dword ptr [rbp - 112]
	mov edi, r14d
	call do_items_share_base_name
	inc r13d
	inc r12
	test eax, eax
	jne .Lf3bc7
	lea ecx, [r13 - 1]
	jmp .Lf3bfc
.Lf3bed:
	mov eax, dword ptr [rbp - 304]
	mov ecx, dword ptr [rbp - 152]
	mov r13d, eax
.Lf3bfc:
	mov edx, r13d
	sub edx, dword ptr [rbp - 64]
	mov rax, qword ptr [rip + item_group_sizes]
	mov r12d, dword ptr [rbp - 156]
	movsxd rcx, ecx
	mov r14, rbx
	cmp edx, 3
	jl .Lf3e2f
	cmp r12d, 1024
	jge .Lf3e2f
	xor esi, esi
	mov rdi, r14
.Lf3c31:
	cmp rdi, rcx
	jg .Lf3c45
	movzx r8d, word ptr [r15 + 2*rdi]
	inc rdi
	add si, word ptr [rax + 2*r8]
	jmp .Lf3c31
.Lf3c45:
	mov rax, qword ptr [rip + brand_group_start_offsets]
	mov rcx, qword ptr [rbp - 344]
	mov edi, dword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 48]
	mov word ptr [rax + 2*rcx], di
	mov rax, qword ptr [rip + brand_group_sizes]
	mov word ptr [rax + 2*rcx], dx
	mov rdx, qword ptr [rbp - 88]
	mov rax, qword ptr [rip + item_group_fill_counts]
	mov word ptr [rax + 2*rcx], si
	mov ecx, 0
	mov esi, dword ptr [rbp - 112]
	movzx eax, word ptr [r15 + 2*r14]
	movzx ebx, word ptr [rdx + 2*rax]
	movsxd rax, r13d
	movzx eax, word ptr [r15 + 2*rax - 2]
	lea r14, [r12 + rbx]
	test bx, bx
	movzx r15d, word ptr [rdx + 2*rax]
	mov rdi, r14
	cmovs rdi, rcx
	mov qword ptr [rbp - 64], rdi
	mov eax, r15d
	add r15, r12
	test ax, ax
	mov rdx, r15
	cmovs rdx, rcx
	lea rcx, [rbp - 592]
	mov qword ptr [rbp - 88], rdx
	lea rdx, [rbp - 1120]
	call split_name_number_suffix
	mov eax, dword ptr [rbp - 120]
	cmp dword ptr [rbp - 240], eax
	jle .Lf3d22
	movsxd rcx, dword ptr [rbp - 1120]
	movsxd rsi, dword ptr [rbp - 592]
	mov r15, qword ptr [rbp - 136]
	xor eax, eax
	lea rdi, [r12 + rcx]
	mov r12d, dword ptr [rbp - 156]
	mov rdx, rsi
	add rdx, rcx
	add rdi, rbx
.Lf3d06:
	lea r8, [rcx + rax]
	cmp r8, rdx
	jge .Lf3e09
	cmp byte ptr [rdi + rax], 32
	je .Lf3ded
	inc rax
	jmp .Lf3d06
.Lf3d22:
	mov ebx, dword ptr [rbp - 592]
	mov rdi, qword ptr [rbp - 64]
	xor r12d, r12d
	mov qword ptr [rbp - 48], r15
.Lf3d33:
	movzx r15d, byte ptr [rdi + r12]
	test r15d, r15d
	je .Lf3d72
	mov rax, qword ptr [rbp - 64]
	lea rdi, [rax + r12]
	mov rax, qword ptr [rbp - 88]
	lea rsi, [rax + r12]
	push 1
	pop rdx
	call compare_text_ignoring_case
	mov rdi, qword ptr [rbp - 64]
	test eax, eax
	jne .Lf3d72
	cmp r12d, ebx
	mov eax, ebx
	cmovg eax, r12d
	cmp r15d, 32
	cmove ebx, eax
	inc r12
	jmp .Lf3d33
.Lf3d72:
	cmp ebx, r12d
	jge .Lf3db1
	cmp r15d, 44
	ja .Lf3db1
	mov eax, r15d
	movabs rcx, 17596481011713
	bt rcx, rax
	jae .Lf3db1
	mov rax, qword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 136]
	movzx eax, byte ptr [rax + r12]
	cmp rax, 44
	ja .Lf3db8
	bt rcx, rax
	jae .Lf3db8
	mov ebx, r12d
	jmp .Lf3db8
.Lf3db1:
	mov r15, qword ptr [rbp - 136]
.Lf3db8:
	mov r12d, dword ptr [rbp - 156]
.Lf3dbf:
	mov esi, ebx
	test ebx, ebx
	jle .Lf3e10
	mov eax, esi
.Lf3dc7:
	test eax, eax
	jle .Lf3dd9
	mov ecx, eax
	cmp byte ptr [r14 + rcx - 1], 32
	je .Lf3ddb
	dec eax
	jmp .Lf3dc7
.Lf3dd9:
	xor eax, eax
.Lf3ddb:
	mov ebx, eax
	sub ebx, 1
	jb .Lf3e10
	mov ecx, esi
	sub ecx, eax
	cmp ecx, 3
	jl .Lf3dbf
	jmp .Lf3e10
.Lf3ded:
	cmp eax, 2
	jg .Lf3e09
	mov rdx, qword ptr [rbp - 48]
	add rcx, rbx
	add rdx, rcx
	lea rdi, [rax + rdx + 1]
	not eax
	add eax, esi
	mov esi, eax
	jmp .Lf3e10
.Lf3e09:
	mov rdi, qword ptr [rbp - 64]
	add rdi, rcx
.Lf3e10:
	call push_item_name_string
	mov rcx, qword ptr [rip + brand_group_name_ids]
	mov rdx, qword ptr [rbp - 344]
	inc r12d
	mov word ptr [rcx + 2*rdx], ax
	jmp .Lf3b5f
.Lf3e2f:
	mov rdx, qword ptr [rip + brand_group_start_offsets]
	mov rsi, qword ptr [rip + brand_group_sizes]
	mov rdi, qword ptr [rip + item_group_fill_counts]
	mov r8, qword ptr [rip + brand_group_name_ids]
	mov r9, qword ptr [rip + item_group_start_offsets]
	mov r10, qword ptr [rip + category_item_order]
	mov qword ptr [rbp - 64], rdx
.Lf3e5d:
	cmp r14, rcx
	jg .Lf3ed9
	movzx r11d, word ptr [r15 + 2*r14]
	mov rdx, r14
	cmp word ptr [rax + 2*r11], 1
	sete bl
	cmp r12d, 1024
	setge r14b
	or r14b, bl
	cmp r14b, 1
	jne .Lf3ea1
	mov r14d, dword ptr [rbp - 124]
	movzx r11d, word ptr [r9 + 2*r11]
	movsxd rbx, r14d
	inc r14d
	mov dword ptr [rbp - 124], r14d
	mov word ptr [r10 + 2*rbx], r11w
	jmp .Lf3ed1
.Lf3ea1:
	mov r14, qword ptr [rbp - 64]
	movsxd rbx, r12d
	add r11d, r11d
	inc r12d
	mov word ptr [r14 + 2*rbx], dx
	mov word ptr [rsi + 2*rbx], 1
	movzx r14d, word ptr [rax + r11]
	mov word ptr [rdi + 2*rbx], r14w
	mov r14, qword ptr [rbp - 88]
	movzx r11d, word ptr [r14 + r11]
	mov word ptr [r8 + 2*rbx], r11w
.Lf3ed1:
	inc rdx
	mov r14, rdx
	jmp .Lf3e5d
.Lf3ed9:
	mov r15, qword ptr [rbp - 136]
	jmp .Lf3b5f
.Lf3ee5:
	mov rdi, qword ptr [rip + item_name_strings]
	jmp .Lf3f54
.Lf3eee:
	mov rax, qword ptr [rip + item_group_sizes]
	mov rcx, qword ptr [rip + item_group_start_offsets]
	mov rdx, qword ptr [rip + category_item_order]
.Lf3f03:
	cmp rbx, qword ptr [rbp - 80]
	je .Lf3f4d
	movsxd rdi, dword ptr [rbp - 124]
	xor esi, esi
	lea r8, [rdx + 2*rdi]
.Lf3f13:
	movzx r9d, word ptr [r15 + 2*rbx]
	movzx r10d, word ptr [rax + 2*r9]
	cmp esi, r10d
	jae .Lf3f41
	lea r10, [rdi + rsi]
	cmp r10, 2560
	jge .Lf3f41
	movzx r9d, word ptr [rcx + 2*r9]
	add r9d, esi
	mov word ptr [r8 + 2*rsi], r9w
	inc rsi
	jmp .Lf3f13
.Lf3f41:
	add dword ptr [rbp - 124], esi
	mov rdi, qword ptr [rbp - 48]
	inc rbx
	jmp .Lf3f03
.Lf3f4d:
	mov r15, qword ptr [rbp - 136]
.Lf3f54:
	lea rax, [rip + category_name_offsets]
	mov r10, qword ptr [rip + item_group_fill_counts]
	mov r13, qword ptr [rip + brand_group_start_offsets]
	mov r9, qword ptr [rip + brand_group_sizes]
	mov r11, qword ptr [rip + brand_group_name_ids]
	mov qword ptr [rbp - 48], rdi
	mov ecx, dword ptr [rax + 4*r15]
	mov eax, r12d
	mov qword ptr [rbp - 304], r10
	sub eax, ecx
	mov qword ptr [rbp - 600], rcx
	mov edx, eax
	mov dword ptr [rbp - 388], eax
.Lf3f9a:
	mov eax, edx
	mov ecx, edx
	cdq
	push 2
	pop rsi
	idiv esi
	inc ecx
	cmp ecx, 2
	jbe .Lf4121
	mov edx, eax
	mov rax, qword ptr [rbp - 600]
	mov qword ptr [rbp - 112], rdx
	lea r14d, [rdx + rax]
	movsxd rcx, r14d
	mov dword ptr [rbp - 88], r14d
.Lf3fc7:
	cmp rcx, qword ptr [rbp - 344]
	jge .Lf4115
	movzx esi, word ptr [r13 + 2*rcx]
	movzx ebx, word ptr [r9 + 2*rcx]
	movzx r8d, word ptr [r10 + 2*rcx]
	mov qword ptr [rbp - 240], rcx
	mov r15d, 0
	mov r12d, eax
	mov dword ptr [rbp - 120], eax
	mov word ptr [rbp - 152], si
	movzx esi, word ptr [r11 + 2*rcx]
	mov word ptr [rbp - 144], bx
	mov word ptr [rbp - 92], r8w
	mov ecx, esi
	add rsi, rdi
	test cx, cx
	mov word ptr [rbp - 352], cx
	mov qword ptr [rbp - 80], rsi
	cmovns r15, rsi
	mov qword ptr [rbp - 64], r15
.Lf402a:
	lea ebx, [rdx + r12]
	cmp ebx, r14d
	jl .Lf40d0
	movsxd r12, r12d
	test rdi, rdi
	movsx rsi, word ptr [r11 + 2*r12]
	setne cl
	test rsi, rsi
	setns al
	and al, cl
	test r15, r15
	je .Lf408e
	test al, al
	je .Lf408e
	add rsi, rdi
	mov rdi, qword ptr [rbp - 80]
	push -1
	pop rdx
	mov r15, r9
	mov r14, r11
	call compare_text_ignoring_case
	mov r11, r14
	mov r9, r15
	mov rdx, qword ptr [rbp - 112]
	mov r14d, dword ptr [rbp - 88]
	mov r10, qword ptr [rbp - 304]
	mov r15, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 48]
	test eax, eax
	js .Lf409b
	jmp .Lf40d0
.Lf408e:
	test r15, r15
	sete cl
	or cl, al
	test cl, 1
	jne .Lf40d0
.Lf409b:
	movzx eax, word ptr [r13 + 2*r12]
	movsxd rcx, ebx
	mov word ptr [r13 + 2*rcx], ax
	movzx eax, word ptr [r9 + 2*r12]
	mov word ptr [r9 + 2*rcx], ax
	movzx eax, word ptr [r10 + 2*r12]
	mov word ptr [r10 + 2*rcx], ax
	movzx eax, word ptr [r11 + 2*r12]
	sub r12d, edx
	mov word ptr [r11 + 2*rcx], ax
	jmp .Lf402a
.Lf40d0:
	movzx ecx, word ptr [rbp - 152]
	movsxd rax, ebx
	mov word ptr [r13 + 2*rax], cx
	movzx ecx, word ptr [rbp - 144]
	mov word ptr [r9 + 2*rax], cx
	movzx ecx, word ptr [rbp - 92]
	mov word ptr [r10 + 2*rax], cx
	movzx ecx, word ptr [rbp - 352]
	mov word ptr [r11 + 2*rax], cx
	mov rcx, qword ptr [rbp - 240]
	mov eax, dword ptr [rbp - 120]
	inc rcx
	inc eax
	jmp .Lf3fc7
.Lf4115:
	mov r12d, dword ptr [rbp - 156]
	jmp .Lf3f9a
.Lf4121:
	mov rbx, qword ptr [rbp - 136]
	mov ecx, dword ptr [rbp - 388]
	lea rax, [rip + category_first_values]
	lea rdx, [rip + category_sorted_starts]
	mov dword ptr [rax + 4*rbx], ecx
	mov eax, dword ptr [rbp - 124]
	sub eax, dword ptr [rdx + 4*rbx]
	lea rcx, [rip + category_sorted_counts]
	mov dword ptr [rcx + 4*rbx], eax
	mov eax, dword ptr [rbp - 356]
	inc rbx
	jmp .Lf3a74
.Lf415d:
	and dword ptr [rip + item_name_string_used], 0
	mov rax, qword ptr [rip + item_name_offsets]
	xor ecx, ecx
	mov dword ptr [rip + outfits_int_2ca1fc], edx
.Lf4173:
	cmp rcx, 1024
	je .Lf399a
	mov word ptr [rax + 2*rcx], 65534
	inc rcx
	jmp .Lf4173
.Lf418b:
	cmp eax, dword ptr [rip + item_index_version]
	jne .Lf41bd
	mov rax, qword ptr [rip + category_count_work_buffer]
	mov ecx, dword ptr [rip + int_2e15b8]
	mov qword ptr [rip + category_model_counts], rax
	mov dword ptr [rip + int_2e10f0], ecx
	mov dword ptr [rip + item_index_build_state], 0
	inc dword ptr [rip + game_native_call_count]
.Lf41bd:
	cmp dword ptr [rip + data_2d152c], 0
	je .Lf41e7
	mov rax, qword ptr [rip + preview_request]
	cmp rax, qword ptr [rip + outfits_data_2de980]
	jne .Lf4325
	cmp dword ptr [rip + data_2d1578], 2
	je .Lf4325
.Lf41e7:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + outfits_int_2e1650]
	cmp eax, 15
	jb .Lf4325
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rdi, [rbp - 1120]
	lea rsi, [rbp - 592]
	mov dword ptr [rip + outfits_int_2e1650], eax
	vzeroupper
	call get_player_position
	test eax, eax
	je .Lf425e
	lea rdi, [rbp - 1120]
	call get_model_hash_by_handle
	cmp rax, qword ptr [rip + listed_ped_model_hash]
	je .Lf425e
	lea rdi, [rbp - 1120]
	call get_model_hash_by_handle
	mov qword ptr [rip + listed_ped_model_hash], rax
	xor ecx, ecx
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 18
	sete cl
	add dword ptr [rip + game_native_call_count], ecx
.Lf425e:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 23
	je .Lf429b
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 31
	je .Lf429b
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 255
	je .Lf429b
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 68
	je .Lf429b
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 120
	jne .Lf4325
.Lf429b:
	lea rdi, [rbp - 1120]
	lea rsi, [rbp - 592]
	call get_outfit_target_ped
	xor ebx, ebx
	mov ecx, 0
	test eax, eax
	je .Lf42d6
	mov rsi, qword ptr [rip + worn_item_buffer]
	lea rdi, [rbp - 1120]
	call read_worn_items
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
.Lf42d6:
	mov rax, qword ptr [rip + long_2e10f8]
	mov rdx, qword ptr [rip + worn_item_buffer]
	mov esi, ecx
	xor edi, edi
	shl rsi, 2
.Lf42ec:
	cmp rsi, rdi
	je .Lf430d
	mov r8d, dword ptr [rdx + 4*rdi]
	xor r9d, r9d
	cmp dword ptr [rax + rdi], r8d
	mov dword ptr [rax + rdi], r8d
	setne r9b
	add rdi, 4
	or ebx, r9d
	jmp .Lf42ec
.Lf430d:
	cmp ecx, dword ptr [rip + current_body_type]
	jne .Lf4319
	test ebx, ebx
	je .Lf4325
.Lf4319:
	inc dword ptr [rip + game_native_call_count]
	mov dword ptr [rip + current_body_type], ecx
.Lf4325:
	mov eax, dword ptr [rip + pending_name_request_count]
	test eax, eax
	je .Lf441c
	cmp eax, 32
	push 32
	pop r15
	cmovb r15d, eax
	xor r12d, r12d
	lea rbx, [rbp - 1120]
	xor r13d, r13d
.Lf434b:
	cmp r13, r15
	je .Lf4407
	lea rax, [rip + pending_name_requests]
	mov rdi, rbx
	mov r14d, dword ptr [rax + 4*r13]
	mov byte ptr [rbp - 1120], 0
	mov dword ptr [rip + is_item_name_incomplete], 0
	mov esi, r14d
	vzeroupper
	call build_clothing_item_name
	cmp dword ptr [rip + is_item_name_incomplete], 0
	mov cl, byte ptr [rbp - 1120]
	sete al
	test cl, cl
	setne dl
	and dl, al
	cmp dl, 1
	jne .Lf43ff
	mov eax, dword ptr [rip + outfits_int_2e1644]
	lea edx, [rax + 1]
	mov dword ptr [rip + outfits_int_2e1644], edx
	xor edx, edx
	push 96
	pop rsi
	div esi
	mov rsi, qword ptr [rip + item_name_cache]
	shl edx, 6
	lea rax, [rsi + rdx]
	mov dword ptr [rsi + rdx], 0
	xor edx, edx
.Lf43c7:
	test cl, cl
	je .Lf43e1
	cmp rdx, 59
	jae .Lf43e1
	mov byte ptr [rax + rdx + 4], cl
	mov cl, byte ptr [rbp + rdx - 1119]
	inc rdx
	jmp .Lf43c7
.Lf43e1:
	test edx, edx
	jle .Lf43f2
	mov ecx, edx
	dec edx
	cmp byte ptr [rax + rcx + 3], -64
	jl .Lf43e1
	jmp .Lf43f4
.Lf43f2:
	xor ecx, ecx
.Lf43f4:
	inc r12d
	mov byte ptr [rax + rcx + 4], 0
	mov dword ptr [rax], r14d
.Lf43ff:
	inc r13
	jmp .Lf434b
.Lf4407:
	mov dword ptr [rip + pending_name_request_count], 0
	test r12d, r12d
	je .Lf441c
	inc dword ptr [rip + game_native_call_count]
.Lf441c:
	cmp byte ptr [rip + is_model_change_locked], 0
	je .Lf4488
.Lf4425:
	mov rax, qword ptr [rip + requested_item_key]
	lea rsi, [rbp - 288]
	lea rbx, [rbp - 336]
	and qword ptr [rbx], 0
	mov qword ptr [rsi], rax
	mov eax, dword ptr [rip + outfits_data_2e1528]
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	test byte ptr [rbx], 1
	jne .Lf4578
	mov eax, dword ptr [rip + outfits_int_2e1514]
	mov r14b, 1
	inc eax
	mov dword ptr [rip + outfits_int_2e1514], eax
	cmp eax, 301
	jae .Lf46c0
	jmp .Lf4c28
.Lf4488:
	mov r13d, dword ptr [rip + outfit_apply_stage]
	xor r12d, r12d
	mov dword ptr [rbp - 360], r13d
	test r13, r13
	jne .Lf44a5
	mov r12d, dword ptr [rip + pending_character_choice]
.Lf44a5:
	mov eax, r13d
	or eax, r12d
	je .Lf4c28
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .Lf4c28
	cmp dword ptr [rip + model_change_stage], 0
	jne .Lf4c28
	test r13d, r13d
	je .Lf4644
	mov rbx, qword ptr [rip + outfits_data_2de958]
	mov dword ptr [rbp - 592], r13d
	mov qword ptr [rbp - 1120], rbx
	cmp dword ptr [rip + dress_target_mode], 0
	jne .Lf4619
	test rbx, rbx
	je .Lf4619
	cmp qword ptr [rip + preview_outfit_request], r13
	jne .Lf4619
	mov edi, r13d
	vzeroupper
	call does_clothing_item_exist
	test eax, eax
	je .Lf4619
	mov rdi, rbx
	call is_asset_loaded
	test eax, eax
	je .Lf4619
	lea rsi, [rbp - 1120]
	push 1
	pop rcx
	xor edi, edi
	mov edx, ecx
	call hold_outfit_assets
	mov rax, qword ptr [rip + outfit_load_work_area]
	mov edi, r13d
	mov byte ptr [rax + 120], 0
	call get_item_category_hash
	mov edi, eax
	mov r14d, eax
	call get_category_layer_value
	test eax, eax
	je .Lf456e
	mov edi, r14d
	mov rsi, rbx
	call pin_appearance_pack
.Lf456e:
	call clear_preview_request
	jmp .Lf4644
.Lf4578:
	lea rdi, [rip + requested_item_ped]
	call get_entity_from_handle
	test rax, rax
	je .Lf46bd
	vmovups xmm0, xmmword ptr [rip + requested_item_ped]
	mov rax, qword ptr [rip + requested_item_key]
	lea rbx, [rbp - 1120]
	lea r14, [rbp - 592]
	vmovaps xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], rax
	mov eax, dword ptr [rip + outfits_data_2e1528]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14], ymm0
	mov qword ptr [rbx + 24], rax
	and qword ptr [rbx + 32], 0
	push 5
	pop rdx
	mov edi, NATIVE_APPLY_INVENTORY_ITEM_TO_PED
	mov rsi, rbx
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rip + menu_frame_counter]
	mov r14b, byte ptr [r14]
	mov rdi, rbx
	mov dword ptr [rip + last_look_change_frame], eax
	call find_same_look_peer
	test r14b, 1
	sete r14b
	je .Lf46c0
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 45
	mov dword ptr [rip + outfit_settle_until_frame], eax
	jmp .Lf46c0
.Lf4619:
	xor ecx, ecx
	cmp dword ptr [rip + dress_target_mode], 0
	lea rdi, [rbp - 592]
	setne cl
	push 1
	pop rdx
	mov esi, edx
	mov r8d, edx
	vzeroupper
	call load_outfit_items
	test eax, eax
	je .Lf4c28
.Lf4644:
	vzeroupper
	call choose_dress_target_ped
	test eax, eax
	jne .Lf4c28
	mov r14d, dword ptr [rip + chosen_variant_value]
	xor eax, eax
	lea rdi, [rbp - 384]
	lea rsi, [rbp - 1132]
	mov dword ptr [rip + outfit_apply_stage], eax
	mov dword ptr [rip + chosen_variant_value], eax
	mov dword ptr [rip + pending_character_choice], eax
	call get_outfit_target_ped
	test eax, eax
	je .Lf4767
	lea rdi, [rbp - 360]
	lea rsi, [rbp - 392]
	call get_look_item_list
	mov r15, rax
	test r12d, r12d
	je .Lf4773
	mov qword ptr [rbp - 344], r15
	lea r15d, [r12 - 1]
	mov ebx, r12d
	jmp .Lf4796
.Lf46bd:
	mov r14b, 1
.Lf46c0:
	test byte ptr [rbp - 336], 1
	jne .Lf46d2
	lea rdi, [rip + aTheOutfitDidNo_0]
	jmp .Lf46f3
.Lf46d2:
	lea rdi, [rip + requested_item_ped]
	call get_entity_from_handle
	test rax, rax
	lea rax, [rip + aThePedIsGone]
	lea rdi, [rip + aTheGameRefused_5]
	cmove rdi, rax
.Lf46f3:
	call translate_text
	mov rbx, rax
	mov eax, dword ptr [rip + requested_item_hash]
	lea rsi, [rbp - 288]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	lea rcx, [rbp - 336]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	call call_native_guarded
	mov byte ptr [rip + is_model_change_locked], 0
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 26
	je .Lf473e
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 214
	jne .Lf474d
.Lf473e:
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 10
	mov dword ptr [rip + outfit_refresh_at_frame], eax
.Lf474d:
	test r14b, r14b
	je .Lf475a
	mov rdi, rbx
	jmp .Lf4c23
.Lf475a:
	push 3
	pop rdi
	call play_ui_sound
	jmp .Lf4c28
.Lf4767:
	lea rdi, [rip + aNoPedToDress]
	jmp .Lf4c18
.Lf4773:
	mov edi, dword ptr [r15]
	call get_item_category_hash
	test eax, eax
	je .Lf4c11
	mov edi, eax
	mov ebx, eax
	mov qword ptr [rbp - 344], r15
	call get_item_slot_unless_special
	mov r15d, eax
.Lf4796:
	mov ecx, ebx
	lea rdi, [rip + aWdWearXVarXCat]
	mov rsi, r13
	mov rdx, r14
	xor eax, eax
	mov dword ptr [rbp - 152], ebx
	xor ebx, ebx
	call write_log_line
	movsxd rax, r15d
	imul rcx, rax, 208
	add rcx, qword ptr [rip + long_2e1548]
	cmp eax, 11
	cmovb rbx, rcx
	mov qword ptr [rbp - 88], rcx
	mov qword ptr [rbp - 64], rbx
	test r12d, r12d
	je .Lf4803
	cmp qword ptr [rbp - 64], 0
	je .Lf4844
	mov rax, qword ptr [rbp - 88]
	cmp dword ptr [rax + 4], 0
	je .Lf4844
	mov rax, qword ptr [rbp - 88]
	lea rdi, [rbp - 384]
	mov rbx, qword ptr [rax + 8]
	call get_model_hash_by_handle
	cmp rbx, rax
	jne .Lf4844
.Lf4803:
	cmp dword ptr [rip + dress_target_mode], 0
	jne .Lf4811
	call save_default_player_outfit
.Lf4811:
	lea rbx, [rbp - 336]
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	call call_native_guarded
	mov rax, qword ptr [rbx]
	mov dword ptr [rip + requested_item_hash], eax
	cmp ax, -1
	jne .Lf4860
	lea rdi, [rip + aNoFreeOutfitHa]
	jmp .Lf4c18
.Lf4844:
	lea rdi, [rip + aNothingToUndoH]
	call translate_text
	mov rdi, rax
	mov r14, rax
	call set_game_text_translated
	jmp .Lf4c20
.Lf4860:
	vmovaps xmm0, xmmword ptr [rbp - 384]
	and qword ptr [rbx], 0
	movzx ecx, ax
	lea rsi, [rbp - 288]
	mov eax, eax
	shl ecx, 7
	add rcx, GAME_B506570
	mov qword ptr [rip + requested_item_data], rcx
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	mov edi, NATIVE_COPY_PED_OUTFIT_TO_COLLECTION
	mov rcx, rbx
	call call_native_guarded
	test byte ptr [rbx], 1
	je .Lf4bbe
	mov esi, dword ptr [rip + requested_item_hash]
	lea rdi, [rbp - 384]
	call capture_and_repair_outfit
	mov rax, qword ptr [rbp - 336]
	and rax, 1
	sete cl
	test r13d, r13d
	sete dl
	or dl, cl
	jne .Lf48f3
	mov esi, dword ptr [rip + requested_item_hash]
	lea rdi, [rbp - 384]
	mov edx, r13d
	call remove_incompatible_items
	mov rax, qword ptr [rbp - 336]
	and eax, 1
.Lf48f3:
	test rax, rax
	je .Lf4bbe
	mov rax, qword ptr [rip + requested_item_data]
	mov qword ptr [rbp - 352], r14
	xor r14d, r14d
	xor edx, edx
	mov dword ptr [rbp - 92], r15d
	mov dword ptr [rbp - 80], 0
	mov qword ptr [rbp - 144], 0
	mov qword ptr [rbp - 240], r12
	mov ecx, dword ptr [rax + 76]
	mov rdi, qword ptr [rax + 80]
	mov qword ptr [rbp - 120], rcx
.Lf4937:
	mov eax, dword ptr [rbp - 80]
	mov qword ptr [rbp - 304], rax
	test rdi, rdi
	je .Lf6c70
	cmp ecx, 255
	ja .Lf6c70
	cmp rdx, rcx
	jae .Lf6c70
	cmp qword ptr [rbp - 64], 0
	mov qword ptr [rbp - 48], r14
	mov r15, rdi
	mov qword ptr [rbp - 112], rdx
	setne r12b
	and r14d, -2
	mov edi, dword ptr [rdi + 4*r14]
	call get_item_category_hash
	cmp dword ptr [rbp - 80], 24
	mov ebx, eax
	setb al
	and al, r12b
	cmp al, 1
	jne .Lf49be
	mov edi, ebx
	call get_item_slot_unless_special
	mov r12, qword ptr [rbp - 240]
	cmp eax, dword ptr [rbp - 92]
	jne .Lf49c5
	mov rax, qword ptr [r15 + 4*r14]
	mov rcx, qword ptr [rbp - 304]
	inc dword ptr [rbp - 80]
	mov rdi, r15
	mov qword ptr [rbp + 8*rcx - 592], rax
	jmp .Lf49c8
.Lf49be:
	mov r12, qword ptr [rbp - 240]
.Lf49c5:
	mov rdi, r15
.Lf49c8:
	test r12d, r12d
	jne .Lf4a08
	cmp qword ptr [rbp - 352], 0
	je .Lf4a20
	cmp ebx, dword ptr [rbp - 152]
	mov rdx, qword ptr [rbp - 144]
	sete al
	cmp edx, 16
	setl cl
	test al, cl
	je .Lf4a08
.Lf49f1:
	mov eax, dword ptr [rdi + 4*r14]
	movsxd rcx, edx
	inc edx
	mov qword ptr [rbp - 144], rdx
	mov dword ptr [rbp + 4*rcx - 224], eax
.Lf4a08:
	mov r14, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 120]
	inc rdx
	add r14, 2
	jmp .Lf4937
.Lf4a20:
	mov edi, ebx
	mov esi, r13d
	call is_category_allowed_for_model
	mov rdx, qword ptr [rbp - 144]
	mov rdi, r15
	cmp edx, 16
	setl cl
	and cl, al
	cmp cl, 1
	je .Lf49f1
	jmp .Lf4a08
.Lf4a43:
	movzx eax, ax
	mov ecx, 0
	shl eax, 7
	mov r13, qword ptr [rax + GAME_B5065C0]
	test r13, r13
	je .Lf4a63
	mov ecx, GAME_B506570
	mov ecx, dword ptr [rcx + rax + 76]
.Lf4a63:
	mov r14d, ecx
	xor r15d, r15d
	mov dword ptr [rbp - 64], 0
	mov dword ptr [rbp - 48], 0
.Lf4a77:
	cmp r15, rbx
	je .Lf4b0d
	mov rax, qword ptr [rip + worn_items_before]
	mov edi, dword ptr [rax + 8*r15]
	call get_item_category_hash
	test eax, eax
	je .Lf4b05
	mov edi, eax
	mov r12d, eax
	call get_category_layer_value
	test eax, eax
	je .Lf4b05
	mov rax, qword ptr [rip + worn_items_before]
	mov sil, 1
	xor ecx, ecx
	xor edx, edx
.Lf4ab0:
	cmp r14d, 255
	ja .Lf4adf
	cmp rdx, r14
	jae .Lf4adf
	test sil, 1
	je .Lf4adf
	mov esi, ecx
	and esi, -2
	mov esi, dword ptr [r13 + 4*rsi]
	cmp esi, dword ptr [rax + 8*r15]
	setne sil
	inc rdx
	add rcx, 2
	jmp .Lf4ab0
.Lf4adf:
	inc dword ptr [rbp - 48]
	test sil, 1
	je .Lf4b05
	inc dword ptr [rbp - 64]
	mov esi, dword ptr [rax + 8*r15]
	mov edx, dword ptr [rax + 8*r15 + 4]
	mov ecx, r12d
	lea rdi, [rip + aWdbgAuditWornO]
	xor eax, eax
	call write_log_line
.Lf4b05:
	inc r15
	jmp .Lf4a77
.Lf4b0d:
	xor eax, eax
.Lf4b0f:
	cmp r14d, 255
	ja .Lf4b96
	cmp rax, r14
	jae .Lf4b96
	lea r15d, [rax + rax]
	mov qword ptr [rbp - 80], rax
	mov edi, dword ptr [r13 + 4*r15]
	call get_item_category_hash
	mov rcx, qword ptr [rip + worn_items_before]
	mov r12d, eax
	mov al, 1
	xor edx, edx
.Lf4b3d:
	cmp rdx, rbx
	jae .Lf4b56
	test al, 1
	je .Lf4b56
	mov eax, dword ptr [rcx + 8*rdx]
	cmp eax, dword ptr [r13 + 4*r15]
	setne al
	inc rdx
	jmp .Lf4b3d
.Lf4b56:
	test r12d, r12d
	setne cl
	test al, cl
	je .Lf4b8a
	mov edi, r12d
	call get_category_layer_value
	test eax, eax
	je .Lf4b8a
	inc dword ptr [rbp - 64]
	mov esi, dword ptr [r13 + 4*r15]
	mov edx, dword ptr [r13 + 4*r15 + 4]
	mov ecx, r12d
	lea rdi, [rip + aWdbgAuditSlotO]
	xor eax, eax
	call write_log_line
.Lf4b8a:
	mov rax, qword ptr [rbp - 80]
	inc rax
	jmp .Lf4b0f
.Lf4b96:
	mov ecx, dword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 48]
	lea rax, [rip + data_25414b]
	lea rsi, [rip + aFail]
	lea rdi, [rip + aWdbgAuditSDApp]
	test ecx, ecx
	mov r8d, ecx
	mov rcx, r14
	jmp .Lf38e6
.Lf4bbe:
	xor r14d, r14d
.Lf4bc1:
	mov eax, dword ptr [rip + requested_item_hash]
	lea rsi, [rbp - 288]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	lea rcx, [rbp - 336]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	vzeroupper
	call call_native_guarded
	jmp .Lf4c20
.Lf4bea:
	cmp r8d, 7
	jne .Lf6856
	xor eax, eax
	cmp dword ptr [rip + outfits_int_2de9b4], 1
	adc eax, 2
	mov dword ptr [rip + preview_stage], eax
	inc dword ptr [rip + game_native_call_count]
	jmp .Lf2abb
.Lf4c11:
	lea rdi, [rip + aUnknownItemCat]
.Lf4c18:
	call translate_text
	mov r14, rax
.Lf4c20:
	mov rdi, r14
.Lf4c23:
	call show_refusal_message
.Lf4c28:
	mov eax, dword ptr [rip + outfit_refresh_at_frame]
	test eax, eax
	je .Lf4c67
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, eax
	js .Lf4c67
	and dword ptr [rip + outfit_refresh_at_frame], 0
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 26
	push 1
	pop rcx
	je .Lf4c61
	mov eax, dword ptr [rip + menu_page_number]
	xor ecx, ecx
	cmp eax, 214
	sete cl
.Lf4c61:
	mov dword ptr [rip + wardrobe_refresh_state], ecx
.Lf4c67:
	cmp dword ptr [rip + wardrobe_refresh_state], 0
	lea r8, [rip + wardrobe_entry_offsets]
	je .Lf52a8
	xor eax, eax
	lea rdi, [rbp - 1120]
	lea rsi, [rbp - 592]
	mov dword ptr [rip + wardrobe_refresh_state], eax
	mov dword ptr [rip + wardrobe_entry_count], eax
	vzeroupper
	call get_outfit_target_ped
	test eax, eax
	je .Lf531f
	mov rax, qword ptr [rip + recent_item_list]
	mov rcx, qword ptr [rbp - 1120]
	cmp qword ptr [rax], rcx
	je .Lf4cc1
	mov qword ptr [rax], rcx
	and dword ptr [rax + 8], 0
.Lf4cc1:
	push -1
	pop rax
	mov rsi, qword ptr [rip + worn_item_buffer]
	lea rdi, [rbp - 1120]
	mov dword ptr [rbp - 92], eax
	call read_worn_items
	mov rcx, qword ptr [rip + recent_item_list]
	movsxd r14, eax
	xor r15d, r15d
	xor r10d, r10d
.Lf4cea:
	movsxd rax, dword ptr [rcx + 8]
	movsxd rdx, r10d
	mov qword ptr [rbp - 112], rdx
	add rax, r14
	cmp r15, rax
	jge .Lf4e74
	cmp r10d, 48
	jge .Lf4e74
	mov rdx, qword ptr [rip + worn_item_buffer]
	mov r13, r15
	mov r12, r15
	xor r11d, r11d
	shl r13, 4
	sub r12, r14
	lea rsi, [rcx + 8*r12 + 12]
	setge dil
	lea rax, [rdx + r13]
	cmovl rsi, rax
	mov ebx, dword ptr [rsi]
	jl .Lf4d6d
	mov byte ptr [rbp - 64], dil
	mov edi, ebx
	mov qword ptr [rbp - 80], r12
	mov r12, r13
	mov r13d, r10d
	call get_item_category_hash
	mov r10d, r13d
	mov r13, r12
	mov dil, byte ptr [rbp - 64]
	mov r12, qword ptr [rbp - 80]
	mov rcx, qword ptr [rip + recent_item_list]
	mov rdx, qword ptr [rip + worn_item_buffer]
	xor r11d, r11d
	jmp .Lf4d70
.Lf4d6d:
	mov eax, dword ptr [rax + 8]
.Lf4d70:
	mov r11b, dil
	xor esi, esi
	mov rdi, rdx
	xor r8d, r8d
.Lf4d7b:
	cmp r15, r14
	jl .Lf4d9a
	cmp r8, r14
	jge .Lf4d9a
	test esi, esi
	jne .Lf4d9a
	xor esi, esi
	cmp dword ptr [rdi], ebx
	sete sil
	inc r8
	add rdi, 16
	jmp .Lf4d7b
.Lf4d9a:
	test esi, esi
	mov rsi, qword ptr [rip + wardrobe_source_data]
	setne r8b
	xor r9d, r9d
	lea rdi, [rsi + 4]
.Lf4dae:
	cmp r9, qword ptr [rbp - 112]
	jge .Lf4dc9
	test r8b, 1
	jne .Lf4dc9
	cmp dword ptr [rdi], ebx
	sete r8b
	inc r9
	add rdi, 16
	jmp .Lf4dae
.Lf4dc9:
	mov r9, qword ptr [rip + item_info_records]
	xor edi, edi
.Lf4dd2:
	cmp rdi, 515
	je .Lf4e6c
	cmp dword ptr [r9], eax
	je .Lf4ded
	inc rdi
	add r9, 20
	jmp .Lf4dd2
.Lf4ded:
	test r8b, 1
	jne .Lf4e6c
	test byte ptr [r9 + 19], 1
	jne .Lf4e6c
	mov r8, qword ptr [rbp - 112]
	inc r10d
	mov rax, r8
	shl r8, 4
	shl rax, 32
	add r8, rsi
.Lf4e0f:
	sub qword ptr [rbp - 112], 1
	jb .Lf4e45
	mov r9d, dword ptr [r8 - 16]
	cmp r9d, edi
	jbe .Lf4e45
	mov dword ptr [r8], r9d
	mov r9, qword ptr [r8 - 12]
	mov qword ptr [r8 + 4], r9
	mov r9d, dword ptr [r8 - 4]
	mov dword ptr [r8 + 12], r9d
	movabs r9, -4294967296
	add r8, -16
	add rax, r9
	jmp .Lf4e0f
.Lf4e45:
	sar rax, 28
	cmp r15, r14
	lea r8, [rcx + 8*r12 + 16]
	lea rdx, [rdx + r13 + 4]
	mov dword ptr [rsi + rax], edi
	mov dword ptr [rsi + rax + 4], ebx
	cmovge rdx, r8
	mov edx, dword ptr [rdx]
	mov dword ptr [rsi + rax + 8], edx
	mov dword ptr [rsi + rax + 12], r11d
.Lf4e6c:
	inc r15
	jmp .Lf4cea
.Lf4e74:
	mov r13d, GAME_CODE_82DEB0
	lea rbx, [rip + a0123456789abcd_1]
	xor ecx, ecx
	xor r15d, r15d
	lea rdi, [rip + wardrobe_entry_offsets]
.Lf4e8d:
	cmp rcx, qword ptr [rbp - 112]
	jge .Lf5318
	cmp r15d, 47
	jg .Lf5318
	mov rax, qword ptr [rip + wardrobe_source_data]
	mov qword ptr [rbp - 144], rcx
	shl rcx, 4
	mov r8, qword ptr [rip + item_info_records]
	mov edx, dword ptr [rax + rcx]
	mov esi, dword ptr [rax + rcx + 4]
	mov qword ptr [rbp - 152], r8
	mov dword ptr [rbp - 240], esi
	mov esi, dword ptr [rax + rcx + 8]
	mov eax, dword ptr [rax + rcx + 12]
	imul r14, rdx, 20
	mov dword ptr [rbp - 120], eax
	movzx eax, byte ptr [r8 + r14 + 18]
	mov dword ptr [rbp - 88], esi
	cmp dword ptr [rbp - 92], eax
	je .Lf4f27
	cmp r15d, 46
	jg .Lf5312
	movsxd rdx, r15d
	mov rcx, qword ptr [rip + wardrobe_group_data]
	inc r15d
	imul rsi, rdx, 48
	and dword ptr [rcx + rsi], 0
	and qword ptr [rcx + rsi + 36], 0
	mov dword ptr [rcx + rsi + 44], eax
	lea rcx, [rip + wardrobe_entry_values]
	and dword ptr [rcx + 4*rdx], 0
	xor ecx, ecx
	mov dword ptr [rdi + 4*rdx], ecx
	mov dword ptr [rbp - 92], eax
.Lf4f27:
	cmp dword ptr [rbp - 120], 0
	je .Lf4f31
	xor eax, eax
	jmp .Lf4f3f
.Lf4f31:
	mov esi, dword ptr [rbp - 240]
	mov edi, GAME_E95FB08
	call r13
.Lf4f3f:
	movsxd r15, r15d
	add qword ptr [rbp - 152], r14
	xor r14d, r14d
	imul rcx, r15, 48
	mov qword ptr [rbp - 64], r15
	xor r15d, r15d
	mov qword ptr [rbp - 80], rcx
.Lf4f5b:
	test rax, rax
	je .Lf4ffd
	cmp r15d, 8
	jae .Lf4ffd
	mov rsi, qword ptr [rip + wardrobe_group_data]
	add rsi, qword ptr [rbp - 80]
	mov rcx, qword ptr [rax + 16]
	mov edx, dword ptr [rax + 12]
	xor edi, edi
.Lf4f82:
	test rcx, rcx
	je .Lf4fe2
	cmp edx, 63
	ja .Lf4fe2
	cmp edi, edx
	jae .Lf4fe2
	cmp r14d, 7
	jg .Lf4fe2
	mov r8d, r14d
	xor r9d, r9d
	xor r10d, r10d
	sar r8d, 31
	andn r8d, r8d, r14d
.Lf4fa8:
	cmp r8, r10
	je .Lf4fc4
	mov r11d, dword ptr [rsi + 4*r10 + 4]
	xor r12d, r12d
	cmp r11d, dword ptr [rcx]
	sete r12b
	inc r10
	or r9d, r12d
	jmp .Lf4fa8
.Lf4fc4:
	test r9d, r9d
	jne .Lf4fd7
	mov r8d, dword ptr [rcx]
	movsxd r9, r14d
	inc r14d
	mov dword ptr [rsi + 4*r9 + 4], r8d
.Lf4fd7:
	inc edi
	add rcx, 184
	jmp .Lf4f82
.Lf4fe2:
	mov esi, dword ptr [rax + 4]
	test esi, esi
	je .Lf4ff3
	mov edi, GAME_E95FB08
	call r13
	jmp .Lf4ff5
.Lf4ff3:
	xor eax, eax
.Lf4ff5:
	inc r15d
	jmp .Lf4f5b
.Lf4ffd:
	cmp r14d, 2
	jge .Lf5023
	mov eax, dword ptr [rbp - 88]
	mov rsi, qword ptr [rip + wardrobe_group_data]
	mov rdx, qword ptr [rbp - 80]
	mov ecx, 1155669136
	test eax, eax
	cmove eax, ecx
	mov dword ptr [rsi + rdx + 4], eax
	push 1
	pop r14
.Lf5023:
	imul rdi, qword ptr [rbp - 64], 160
	mov eax, r14d
	xor r12d, r12d
	xor r13d, r13d
	mov qword ptr [rbp - 304], rax
.Lf503b:
	cmp r14d, 2
	jb .Lf5181
	cmp r13, qword ptr [rbp - 304]
	jae .Lf5181
	mov rax, qword ptr [rip + wardrobe_group_data]
	add rax, qword ptr [rbp - 80]
	mov qword ptr [rbp - 48], rdi
	lea rsi, [rbp - 224]
	mov edi, dword ptr [rax + 4*r13 + 4]
	call get_shop_item_label
	imul rdx, qword ptr [rbp - 64], 160
	mov rcx, qword ptr [rip + long_2e1858]
	imul r15, r13, 20
	add rdx, rcx
	add r15, rdx
	test rax, rax
	mov edx, dword ptr [rip + wardrobe_page_age]
	sete sil
	cmp dword ptr [rbp - 224], 1
	sete dil
	cmp edx, 3
	setb r8b
	and r8b, dil
	and r8b, sil
	cmp r8b, 1
	jne .Lf50cf
	inc edx
	mov dword ptr [rip + wardrobe_page_age], edx
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 15
	mov dword ptr [rip + outfit_refresh_at_frame], eax
	jmp .Lf50f5
.Lf50cf:
	test rax, rax
	je .Lf50f5
	mov rdi, qword ptr [rbp - 48]
	xor edx, edx
	add rcx, rdi
.Lf50dd:
	mov sil, byte ptr [rax + rdx]
	test sil, sil
	je .Lf5147
	cmp rdx, 18
	ja .Lf5147
	mov byte ptr [rcx + rdx], sil
	inc rdx
	jmp .Lf50dd
.Lf50f5:
	lea rdi, [rip + aVariant]
	call translate_text
	mov rdi, r15
	lea rsi, [r15 + 15]
	mov rdx, rax
	call copy_utf8_string
	mov rcx, qword ptr [rip + wardrobe_group_data]
	mov rdx, qword ptr [rbp - 80]
	add rdx, rcx
	push 12
	pop rsi
.Lf5121:
	test esi, esi
	js .Lf513e
	shrx edi, dword ptr [rdx + 4*r13 + 4], esi
	add esi, -4
	and edi, 15
	mov dil, byte ptr [rdi + rbx]
	mov byte ptr [rax], dil
	inc rax
	jmp .Lf5121
.Lf513e:
	mov rdi, qword ptr [rbp - 48]
	mov byte ptr [rax], 0
	jmp .Lf5152
.Lf5147:
	mov byte ptr [rdx + rcx], 0
	mov rcx, qword ptr [rip + wardrobe_group_data]
.Lf5152:
	mov rax, qword ptr [rbp - 64]
	add rcx, qword ptr [rbp - 80]
	mov edx, dword ptr [rbp - 88]
	shl rax, 6
	add rax, qword ptr [rip + long_2e1868]
	mov qword ptr [rax + 8*r13], r15
	cmp dword ptr [rcx + 4*r13 + 4], edx
	cmove r12d, r13d
	inc r13
	add rdi, 20
	jmp .Lf503b
.Lf5181:
	mov r15d, dword ptr [rbp - 120]
	mov rcx, qword ptr [rip + wardrobe_group_data]
	mov edx, dword ptr [rbp - 240]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 152]
	xor eax, eax
	mov qword ptr [rbp - 48], r12
	mov dword ptr [rcx + rsi], edx
	mov dword ptr [rcx + rsi + 36], r14d
	mov dword ptr [rcx + rsi + 40], r15d
	test r15d, r15d
	movzx edx, byte ptr [rdi + 18]
	sete al
	imul r13, qword ptr [rbp - 64], 96
	mov dword ptr [rcx + rsi + 44], edx
	mov r14, qword ptr [rip + wardrobe_name_table]
	lea rcx, [r14 + r13]
	lea r12, [rcx + 8*rax + 13]
	call get_item_category_name
	mov rdi, rax
	call translate_text
	lea rdi, [r14 + r13]
	mov rsi, r12
	mov rdx, rax
	call copy_utf8_string
	mov r12, rax
	lea rdx, [rip + data_2655e6]
	test r15d, r15d
	je .Lf520d
	lea rdi, [rip + aOff]
	call translate_text
	mov rdx, rax
.Lf520d:
	lea rsi, [r14 + r13 + 23]
	mov rdi, r12
	call copy_utf8_string
	mov dword ptr [rip + is_item_name_incomplete], 0
	mov rdi, rax
	mov esi, dword ptr [rbp - 240]
	call build_clothing_item_name
	cmp dword ptr [rip + is_item_name_incomplete], 0
	setne al
	cmp dword ptr [rip + outfit_refresh_at_frame], 0
	sete cl
	and cl, al
	mov eax, dword ptr [rip + wardrobe_page_age]
	cmp eax, 3
	setb dl
	and dl, cl
	cmp dl, 1
	jne .Lf5272
	inc eax
	mov dword ptr [rip + wardrobe_page_age], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 15
	mov dword ptr [rip + outfit_refresh_at_frame], eax
.Lf5272:
	mov r15, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + wardrobe_entry_values]
	lea rdi, [rip + wardrobe_entry_offsets]
	mov r13d, GAME_CODE_82DEB0
	mov dword ptr [rax + 4*r15], ecx
	mov dword ptr [rdi + 4*r15], ecx
	inc r15d
	mov rcx, qword ptr [rbp - 144]
	inc rcx
	jmp .Lf4e8d
.Lf52a8:
	mov rax, qword ptr [rip + wardrobe_group_data]
	xor ecx, ecx
	lea rdx, [rip + wardrobe_entry_values]
	xor esi, esi
.Lf52ba:
	mov edi, dword ptr [rip + menu_page_number]
	cmp edi, 26
	je .Lf52d3
	mov edi, dword ptr [rip + menu_page_number]
	cmp edi, 214
	jne .Lf5325
.Lf52d3:
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .Lf5325
	movsxd rdi, dword ptr [rip + wardrobe_entry_count]
	cmp rsi, rdi
	jge .Lf5325
	mov edi, dword ptr [rcx + r8]
	cmp edi, dword ptr [rcx + rdx]
	je .Lf5305
	cmp dword ptr [rcx + r8], 0
	js .Lf5305
	mov edi, dword ptr [rcx + r8]
	cmp edi, dword ptr [rax + 36]
	jl .Lf5d9b
.Lf5305:
	inc rsi
	add rcx, 4
	add rax, 48
	jmp .Lf52ba
.Lf5312:
	push 47
	pop rax
	mov r15d, eax
.Lf5318:
	mov dword ptr [rip + wardrobe_entry_count], r15d
.Lf531f:
	inc dword ptr [rip + game_native_call_count]
.Lf5325:
	mov eax, dword ptr [rip + outfit_settle_until_frame]
	test eax, eax
	je .Lf53b4
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, eax
	js .Lf53b4
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .Lf53b4
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .Lf53b4
	cmp dword ptr [rip + model_change_stage], 0
	jne .Lf53b4
	and dword ptr [rip + outfit_settle_until_frame], 0
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 336]
	lea rsi, [rbp - 384]
	vmovups ymmword ptr [rbp - 288], ymm0
	vzeroupper
	call get_player_position
	test eax, eax
	je .Lf53b4
	cmp qword ptr [rip + previous_player_ped_handle], 0
	jne .Lf53b4
	cmp qword ptr [rip + data_2d1610], 0
	jne .Lf53b4
	call is_character_change_running
	test eax, eax
	je .Lf5e14
	lea rdi, [rip + aLookNotCommitt]
	xor eax, eax
	call write_log_line
.Lf53b4:
	cmp dword ptr [rip + wardrobe_rebuild_flags], 0
	lea rbx, [rip + wardrobe_slot_values]
	lea r11, [rip + outfits_data_2e1920]
	je .Lf53f2
	vxorps xmm0, xmm0, xmm0
	mov edi, GAME_E0DBCB0
	vmovups ymmword ptr [rbp - 592], ymm0
	vzeroupper
	call read_game_global_pointer
	mov rbx, rax
	test rax, rax
	je .Lf5464
	mov r13, qword ptr [rbx + 32]
	jmp .Lf5467
.Lf53f2:
	xor ecx, ecx
	lea rdx, [rip + wardrobe_slot_counts]
	xor eax, eax
	xor esi, esi
.Lf53ff:
	mov edi, dword ptr [rip + menu_page_number]
	cmp edi, 27
	jne .Lf558f
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .Lf558f
	cmp rsi, 38
	ja .Lf558f
	xor r9d, r9d
	test rcx, rcx
	mov edi, dword ptr [rcx + rbx]
	sete r9b
	cmp edi, dword ptr [rcx + r11]
	mov r8d, edi
	setne r10b
	sub r8d, r9d
	setns r9b
	and r9b, r10b
	cmp r9b, 1
	jne .Lf5457
	cmp r8d, dword ptr [rcx + rdx]
	jl .Lf5aaa
.Lf5457:
	inc rsi
	sub rax, -128
	add rcx, 4
	jmp .Lf53ff
.Lf5464:
	xor r13d, r13d
.Lf5467:
	mov r8, qword ptr [GAME_E95FB18]
	mov r15, qword ptr [GAME_E95FB28]
	test r13, r13
	mov r14d, dword ptr [GAME_E95FB20]
	sete al
	test r8, r8
	sete cl
	or cl, al
	test r15, r15
	sete al
	cmp r14d, 65537
	setae dl
	or dl, al
	or dl, cl
	jne .Lf555a
	lea rdi, [rbp - 288]
	lea rsi, [rbp - 336]
	mov qword ptr [rbp - 64], r8
	call get_player_position
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	je .Lf555a
	mov eax, r14d
	lea rdi, [rbp - 1120]
	lea rsi, [rip + wardrobe_work_vector]
	mov qword ptr [rdi], rbx
	mov qword ptr [rdi + 8], r13
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rdi + 24], r15
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rdi + 32], rax
	push 40
	pop rdx
	call memcmp
	test eax, eax
	je .Lf5700
	vmovups ymm0, ymmword ptr [rbp - 1120]
	mov rax, qword ptr [rbp - 1088]
	and dword ptr [rip + outfits_int_2e1b0c], 0
	mov qword ptr [rip + outfits_long_2e1b30], rax
	vmovups ymmword ptr [rip + wardrobe_work_vector], ymm0
.Lf5527:
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
	vmovups ymmword ptr [rip + outfits_data_2e1aec], ymm0
	vmovups ymmword ptr [rip + outfits_block_2e1ad0], ymm0
	vmovups ymmword ptr [rip + outfits_block_2e1ab0], ymm0
	vmovups ymmword ptr [rip + outfits_block_2e1a90], ymm0
	vmovups ymmword ptr [rip + outfits_block_2e1a70], ymm0
	jmp .Lf570e
.Lf555a:
	xor eax, eax
	lea rcx, [rip + wardrobe_slot_counts]
.Lf5563:
	cmp rax, 156
	je .Lf5578
	mov dword ptr [rax + rcx], 0
	add rax, 4
	jmp .Lf5563
.Lf5578:
	and dword ptr [rip + outfits_int_2e1b0c], 0
.Lf557f:
	mov dword ptr [rip + wardrobe_rebuild_flags], 0
	inc dword ptr [rip + game_native_call_count]
.Lf558f:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 19
	jne .Lf55f4
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .Lf55fb
	cmp dword ptr [rip + is_redress_pending], 0
	jne .Lf55fb
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .Lf55fb
	cmp dword ptr [rip + model_change_stage], 0
	jne .Lf55fb
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 288]
	vzeroupper
	call get_player_position
	test eax, eax
	je .Lf55fb
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	test rax, rax
	je .Lf5ae3
	mov rbx, qword ptr [rax + 32]
	jmp .Lf5ae5
.Lf55f4:
	mov byte ptr [rip + outfits_byte_2e1b4c], 0
.Lf55fb:
	cmp byte ptr [rip + outfits_byte_2e0f00], 0
	movabs r14, 627065227440
	jne .Lf5eb1
	mov byte ptr [rip + outfits_byte_2e0f00], 1
	lea rdi, [rbp - 592]
	lea rbx, [rbp - 224]
	mov rax, qword ptr [r14]
	mov qword ptr [rdi], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rdi + 8], rax
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [rbx], rax
	mov rax, qword ptr [r14 + 24]
	mov qword ptr [rbx + 8], rax
	vzeroupper
	call get_model_hash_by_handle
	mov rdi, rbx
	mov r15, rax
	call get_model_hash_by_handle
	mov r12, rax
	mov rax, qword ptr [rip + local_player_slot_table]
	cmp r15, qword ptr [rax]
	je .Lf566c
	cmp r15, qword ptr [rax + 12]
	jne .Lf5681
.Lf566c:
	vmovaps xmm0, xmmword ptr [rbp - 592]
	vmovups xmmword ptr [rip + new_player_ped_handle], xmm0
	jmp .Lf5e68
.Lf5681:
	mov qword ptr [rbp - 64], r15
	lea r15, [rbp - 1120]
	vxorps xmm0, xmm0, xmm0
	lea r14, [rbp - 288]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	xor ebx, ebx
	vmovaps xmmword ptr [r14], xmm0
	vxorps xmm0, xmm0, xmm0
	mov rcx, r15
	vmovups ymmword ptr [r15], ymm0
	vzeroupper
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [r15]
	mov edi, GAME_E0DBCB0
	vmovaps xmmword ptr [r14], xmm0
	call read_game_global_pointer
	mov rdi, r14
	mov r15, rax
	call get_entity_from_handle
	mov qword ptr [rbp - 80], rax
	test r15, r15
	je .Lf56e7
	mov rbx, qword ptr [r15 + 32]
.Lf56e7:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Lf5cdb
	mov rax, qword ptr [rbx + 96]
	jmp .Lf5cdd
.Lf5700:
	mov eax, dword ptr [rip + outfits_int_2e1b0c]
	test eax, eax
	je .Lf5527
.Lf570e:
	test byte ptr [r13 + 660], 4
	mov ecx, 1830115867
	mov edx, 472588819
	mov r8, qword ptr [rbp - 64]
	lea r13, [rip + outfits_data_268390]
	lea r9, [rip + outfits_block_2e1a70]
	cmove edx, ecx
	mov rcx, qword ptr [rbp - 48]
	shr ecx, 2
	lea ecx, [rcx + rax + 1]
	mov dword ptr [rbp - 88], edx
	mov dword ptr [rbp - 112], ecx
	mov ecx, eax
	imul rcx, rcx, 208
	add r15, rcx
.Lf5752:
	cmp eax, dword ptr [rbp - 48]
	jae .Lf5853
	cmp eax, dword ptr [rbp - 112]
	jae .Lf5853
	xor ebx, ebx
	mov qword ptr [rbp - 80], r15
.Lf576a:
	cmp rbx, 16
	je .Lf5839
	cmp byte ptr [r15 + rbx], 0
	js .Lf5831
	imul r14, rbx, 12
	xor r12d, r12d
	xor ecx, ecx
	mov eax, dword ptr [r15 + r14 + 20]
	imul rdi, rax, 88
	add rdi, r8
	mov eax, dword ptr [rdi + 24]
	and dword ptr [rbp - 384], 0
.Lf579e:
	cmp rcx, 156
	je .Lf5831
	cmp eax, dword ptr [rcx + r13]
	je .Lf57be
	add rcx, 4
	add r12, 256
	jmp .Lf579e
.Lf57be:
	test rcx, rcx
	je .Lf57ec
	mov edx, dword ptr [rcx + r9]
	cmp edx, 32
	jge .Lf5831
	add rcx, r9
.Lf57cf:
	movsxd rsi, edx
	mov rax, qword ptr [r15 + r14 + 16]
	inc edx
	shl rsi, 3
	add rsi, qword ptr [rip + long_2e1b38]
	mov dword ptr [rcx], edx
	mov qword ptr [r12 + rsi], rax
	jmp .Lf5831
.Lf57ec:
	mov esi, 4195841688
	lea rdx, [rbp - 384]
	mov r15, r9
	vzeroupper
	call find_item_property
	mov r9, r15
	mov r15, qword ptr [rbp - 80]
	mov r8, qword ptr [rbp - 64]
	mov edx, dword ptr [rip + outfits_block_2e1a70]
	cmp edx, 32
	jge .Lf5831
	test rax, rax
	je .Lf5831
	cmp dword ptr [rbp - 384], 0
	je .Lf5831
	mov esi, dword ptr [rbp - 88]
	mov rcx, r9
	cmp dword ptr [rax], esi
	je .Lf57cf
.Lf5831:
	inc rbx
	jmp .Lf576a
.Lf5839:
	mov eax, dword ptr [rip + outfits_int_2e1b0c]
	add r15, 208
	inc eax
	mov dword ptr [rip + outfits_int_2e1b0c], eax
	jmp .Lf5752
.Lf5853:
	cmp eax, dword ptr [rbp - 48]
	jb .Lf558f
	mov rax, qword ptr [rip + long_2e1b38]
	and dword ptr [rip + outfits_int_2e1b0c], 0
	mov rcx, qword ptr [rip + wardrobe_action_table]
	mov rdx, qword ptr [rip + long_2e1b40]
	mov rsi, qword ptr [rip + item_info_records]
	xor r10d, r10d
	lea rbx, [rip + aHair]
	lea r11, [rax + 8]
	mov qword ptr [rbp - 64], rax
	push 20
	pop r15
.Lf5895:
	cmp r10, 39
	je .Lf599d
	mov r8, r10
	lea rax, [rip + outfits_block_2e1a70]
	mov qword ptr [rbp - 80], r11
	shl r8, 8
	add r8, qword ptr [rbp - 64]
	movsxd r9, dword ptr [rax + 4*r10]
	mov rax, r11
	push 1
	pop r11
.Lf58c0:
	cmp r11, r9
	jge .Lf58f4
	mov r14, qword ptr [r8 + 8*r11]
	xor r12d, r12d
.Lf58cc:
	mov rdi, r11
	add rdi, r12
	je .Lf58e7
	mov rdi, qword ptr [rax + 8*r12 - 8]
	cmp rdi, r14
	jbe .Lf58e7
	mov qword ptr [rax + 8*r12], rdi
	dec r12
	jmp .Lf58cc
.Lf58e7:
	mov qword ptr [rax + 8*r12], r14
	inc r11
	add rax, 8
	jmp .Lf58c0
.Lf58f4:
	mov eax, r9d
	sar eax, 31
	andn r14d, eax, r9d
	push 19
	pop r11
	xor eax, eax
.Lf5905:
	cmp r14, rax
	je .Lf594b
	test r10, r10
	je .Lf5927
	cmp r9d, 21
	jne .Lf592c
	lea r12d, [rax - 11]
	cmp rax, 10
	cmove r12d, r15d
	cmovb r12d, r11d
	jmp .Lf5939
.Lf5927:
	mov r12d, eax
	jmp .Lf5939
.Lf592c:
	test rax, rax
	mov r12d, eax
	cmove r12d, r9d
	dec r12d
.Lf5939:
	movsxd rdi, r12d
	dec r11d
	mov edi, dword ptr [r8 + 8*rdi]
	mov dword ptr [rcx + 4*rax], edi
	inc rax
	jmp .Lf5905
.Lf594b:
	lea rax, [rip + outfits_data_2e1920]
	or dword ptr [rax + 4*r10], -1
	and qword ptr [rdx + 8*r10], 0
	mov eax, dword ptr [r13 + 4*r10]
	push 8
	pop r8
	mov r11, qword ptr [rbp - 80]
.Lf5969:
	cmp r8, 10308
	je .Lf598a
	cmp dword ptr [rsi + r8 - 8], eax
	jne .Lf5984
	mov edi, dword ptr [rsi + r8]
	add rdi, rbx
	mov qword ptr [rdx + 8*r10], rdi
.Lf5984:
	add r8, 20
	jmp .Lf5969
.Lf598a:
	inc r10
	add r11, 256
	sub rcx, -128
	jmp .Lf5895
.Lf599d:
	lea rbx, [rbp - 592]
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	xor r15d, r15d
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rbx]
	lea r12, [rip + outfits_data_2e1920]
	lea r13, [rip + outfits_block_2e1a70]
	cmp ax, -1
	je .Lf5c88
	vmovaps xmm0, xmmword ptr [rbp - 288]
	lea rcx, [rbp - 592]
	movzx r14d, ax
	lea rsi, [rbp - 224]
	mov ebx, eax
	and qword ptr [rcx], 0
	shl r14d, 7
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rbx
	push 3
	pop rdx
	mov edi, NATIVE_COPY_PED_OUTFIT_TO_COLLECTION
	call call_native_guarded
	mov edx, dword ptr [r14 + GAME_B5065BC]
	cmp edx, 255
	ja .Lf5c6a
	mov rax, qword ptr [rbp - 592]
	and eax, 1
	je .Lf5c6a
	mov rax, qword ptr [r14 + GAME_B5065C0]
	test rax, rax
	je .Lf5c6a
	mov rcx, qword ptr [rip + wardrobe_action_table]
	mov edx, edx
	xor esi, esi
.Lf5a4d:
	cmp rsi, rdx
	je .Lf5c6a
	mov rdi, rcx
	xor r8d, r8d
.Lf5a5c:
	cmp r8, 39
	je .Lf5aa5
	mov r10d, dword ptr [r13 + 4*r8]
	xor r9d, r9d
	test r8, r8
	sete r9b
	mov r11d, r10d
	sar r11d, 31
	andn r10d, r11d, r10d
	xor r11d, r11d
.Lf5a80:
	cmp r10, r11
	je .Lf5a9c
	mov r14d, dword ptr [rdi + 4*r11]
	cmp r14d, dword ptr [rax + 8*rsi]
	jne .Lf5a97
	lea r14d, [r9 + r11]
	mov dword ptr [r12 + 4*r8], r14d
.Lf5a97:
	inc r11
	jmp .Lf5a80
.Lf5a9c:
	inc r8
	sub rdi, -128
	jmp .Lf5a5c
.Lf5aa5:
	inc rsi
	jmp .Lf5a4d
.Lf5aaa:
	mov dword ptr [rcx + r11], edi
	mov ecx, r8d
	mov dword ptr [rip + chosen_variant_value], 1155669136
	shl rcx, 2
	add rcx, qword ptr [rip + wardrobe_action_table]
	mov eax, dword ptr [rax + rcx]
	mov dword ptr [rip + outfit_apply_stage], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 45
	mov dword ptr [rip + outfit_settle_until_frame], eax
	jmp .Lf558f
.Lf5ae3:
	xor ebx, ebx
.Lf5ae5:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Lf5af7
	mov r14, qword ptr [rbx + 96]
	jmp .Lf5afa
.Lf5af7:
	xor r14d, r14d
.Lf5afa:
	cmp byte ptr [rip + outfits_byte_2e1b4c], 0
	je .Lf5b75
	mov ecx, dword ptr [rip + preview_variant_setting]
	movsxd rax, dword ptr [rip + preview_variant_wanted]
	cmp ecx, eax
	je .Lf55fb
	cmp dword ptr [rip + preview_stage], 0
	jne .Lf55fb
	mov ecx, dword ptr [rip + preview_variant_setting]
	mov dword ptr [rip + preview_variant_wanted], ecx
	test ecx, ecx
	jne .Lf5b43
	mov ecx, dword ptr [rip + outfits_int_2e1b48]
	test ecx, ecx
	je .Lf6fe3
.Lf5b43:
	mov dword ptr [rip + chosen_variant_value], 1155669136
	movsxd rax, ecx
	lea rdx, [rip + outfits_data_268460]
	mov eax, dword ptr [rdx + 4*rax - 4]
	mov dword ptr [rip + outfit_apply_stage], eax
.Lf5b61:
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 45
	mov dword ptr [rip + outfit_settle_until_frame], eax
	jmp .Lf55fb
.Lf5b75:
	lea rbx, [rbp - 1120]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	mov byte ptr [rip + outfits_byte_2e1b4c], 1
	xor r15d, r15d
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call call_native_guarded
	mov r13, qword ptr [rbx]
	cmp r13w, -1
	je .Lf5ddb
	vmovaps xmm0, xmmword ptr [rbp - 224]
	and qword ptr [rbx], 0
	lea rsi, [rbp - 592]
	mov r12d, r13d
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], r12
	push 3
	pop rdx
	mov edi, NATIVE_COPY_PED_OUTFIT_TO_COLLECTION
	mov rcx, rbx
	call call_native_guarded
	xor r15d, r15d
	test byte ptr [rbx], 1
	je .Lf5dbd
	movzx ecx, r13w
	shl ecx, 7
	mov rax, qword ptr [rcx + GAME_B5065C0]
	test rax, rax
	je .Lf5dbd
	mov ecx, dword ptr [rcx + GAME_B5065BC]
	xor r15d, r15d
	lea rdx, [rip + outfits_data_268460]
	xor esi, esi
.Lf5c13:
	cmp ecx, 255
	ja .Lf5dbd
	cmp rsi, rcx
	jae .Lf5dbd
	test r15d, r15d
	jne .Lf5dbd
	lea edi, [rsi + rsi]
	xor r15d, r15d
	mov r8, rdx
	xor r9d, r9d
.Lf5c3d:
	cmp r9, 130
	ja .Lf5c65
	test r15d, r15d
	jne .Lf5c65
	mov r10d, dword ptr [r8]
	inc r9
	cmp r10d, dword ptr [rax + 4*rdi]
	mov r15d, 0
	cmove r15d, r9d
	add r8, 4
	jmp .Lf5c3d
.Lf5c65:
	inc rsi
	jmp .Lf5c13
.Lf5c6a:
	lea rsi, [rbp - 224]
	mov qword ptr [rsi], rbx
	push 1
	pop rdx
	lea rcx, [rbp - 592]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	call call_native_guarded
.Lf5c88:
	push 1
	pop rax
	lea rcx, [rip + wardrobe_slot_counts]
	lea rdi, [rip + wardrobe_slot_values]
	push 10
	pop rsi
.Lf5c9c:
	cmp r15, 156
	je .Lf557f
	mov edx, dword ptr [r15 + r12]
	test edx, edx
	jns .Lf5cc9
	mov edx, eax
	test r15, r15
	je .Lf5cc5
	cmp dword ptr [r15 + r13], 21
	mov edx, 0
	cmove edx, esi
.Lf5cc5:
	mov dword ptr [r15 + r12], edx
.Lf5cc9:
	mov dword ptr [r15 + rdi], edx
	mov edx, dword ptr [r15 + r13]
	mov dword ptr [r15 + rcx], edx
	add r15, 4
	jmp .Lf5c9c
.Lf5cdb:
	xor eax, eax
.Lf5cdd:
	mov rcx, qword ptr [rip + local_player_slot_table]
	mov qword ptr [rbp - 48], r12
	cmp rax, qword ptr [rcx]
	je .Lf5cf3
	cmp rax, qword ptr [rcx + 12]
	jne .Lf5cf6
.Lf5cf3:
	xor r15d, r15d
.Lf5cf6:
	mov edi, GAME_E0ECE80
	call read_game_global_pointer
	test rax, rax
	mov r12d, 0
	setne cl
	test r15, r15
	setne dl
	xor r13d, r13d
	and dl, cl
	cmp dl, 1
	jne .Lf5d90
	mov eax, dword ptr [rax + 12]
	mov r12d, 4096
	cmp eax, r12d
	cmovb r12d, eax
	jmp .Lf5d90
.Lf5d2e:
	mov edi, r13d
	call get_ped_by_pool_index
	mov rbx, rax
	test rax, rax
	je .Lf5d44
	mov r14, qword ptr [rbx + 32]
	jmp .Lf5d47
.Lf5d44:
	xor r14d, r14d
.Lf5d47:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lf5d59
	mov rax, qword ptr [r14 + 96]
	jmp .Lf5d5b
.Lf5d59:
	xor eax, eax
.Lf5d5b:
	test rbx, rbx
	je .Lf5d8d
	cmp rbx, r15
	je .Lf5d8d
	cmp rbx, qword ptr [rbp - 80]
	je .Lf5d8d
	mov rcx, qword ptr [rip + local_player_slot_table]
	cmp rax, qword ptr [rcx]
	je .Lf5d7d
	cmp rax, qword ptr [rcx + 12]
	jne .Lf5d8d
.Lf5d7d:
	mov rdi, rbx
	call get_story_character_kind
	test eax, eax
	je .Lf5e32
.Lf5d8d:
	inc r13d
.Lf5d90:
	cmp r12d, r13d
	je .Lf5e56
	jmp .Lf5d2e
.Lf5d9b:
	mov esi, dword ptr [rcx + r8]
	mov dword ptr [rcx + rdx], esi
	movsxd rcx, dword ptr [rcx + r8]
	mov ecx, dword ptr [rax + 4*rcx + 4]
	mov dword ptr [rip + chosen_variant_value], ecx
	mov eax, dword ptr [rax]
	mov dword ptr [rip + outfit_apply_stage], eax
	jmp .Lf5325
.Lf5dbd:
	lea rsi, [rbp - 592]
	mov qword ptr [rsi], r12
	push 1
	pop rdx
	lea rcx, [rbp - 1120]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	call call_native_guarded
.Lf5ddb:
	cmp r14, qword ptr [rip + outfits_long_2e1b50]
	jne .Lf5df3
	xor eax, eax
	cmp r15d, dword ptr [rip + outfits_int_2e1b48]
	cmovne eax, r15d
	jmp .Lf5e03
.Lf5df3:
	xor eax, eax
	mov qword ptr [rip + outfits_long_2e1b50], r14
	mov dword ptr [rip + outfits_int_2e1b48], r15d
.Lf5e03:
	mov dword ptr [rip + preview_variant_setting], eax
	mov dword ptr [rip + preview_variant_wanted], eax
	jmp .Lf55fb
.Lf5e14:
	lea rdi, [rbp - 336]
	call get_entity_from_handle
	test rax, rax
	je .Lf610c
	mov rbx, qword ptr [rax + 32]
	jmp .Lf610e
.Lf5e32:
	lea rsi, [rip + new_player_ped_handle]
	mov rdi, rbx
	call get_entity_script_handle
	mov rsi, qword ptr [rip + new_player_ped_handle]
	lea rdi, [rip + aModelStateProt]
	xor eax, eax
	call write_log_line
.Lf5e56:
	mov r15, qword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 48]
	movabs r14, 627065227440
.Lf5e68:
	test r12, r12
	je .Lf5e8f
	mov rax, qword ptr [rip + local_player_slot_table]
	cmp r12, qword ptr [rax]
	je .Lf5e8f
	cmp r12, qword ptr [rax + 12]
	je .Lf5e8f
	vmovaps xmm0, xmmword ptr [rbp - 224]
	vmovups xmmword ptr [rip + previous_player_ped_handle], xmm0
.Lf5e8f:
	mov rsi, qword ptr [rbp - 592]
	mov rcx, qword ptr [rbp - 224]
	lea rdi, [rip + aModelStateKept]
	mov rdx, r15
	mov r8, r12
	xor eax, eax
	call write_log_line
.Lf5eb1:
	mov rax, qword ptr [rip + new_player_ped_handle]
	mov qword ptr [r14], rax
	mov rax, qword ptr [rip + outfits_data_2d1600]
	mov qword ptr [r14 + 8], rax
	mov rax, qword ptr [rip + previous_player_ped_handle]
	mov qword ptr [r14 + 16], rax
	mov rax, qword ptr [rip + data_2d1610]
	mov qword ptr [r14 + 24], rax
	mov eax, dword ptr [rip + ped_takeover_until_frame]
	test eax, eax
	je .Lf5f38
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 1120], ymm0
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, eax
	jns .Lf5f31
	cmp dword ptr [rip + pressed_pad_buttons], 0
	jne .Lf5f31
	mov al, byte ptr [rip + left_stick_x]
	cmp al, 100
	jb .Lf5f31
	mov al, byte ptr [rip + left_stick_x]
	cmp al, -100
	ja .Lf5f31
	mov al, byte ptr [rip + left_stick_y]
	cmp al, 100
	jb .Lf5f31
	mov al, byte ptr [rip + left_stick_y]
	cmp al, -99
	jb .Lf6532
.Lf5f31:
	and dword ptr [rip + ped_takeover_until_frame], 0
.Lf5f38:
	mov ebx, dword ptr [rip + pending_character_swap_steps]
	mov eax, dword ptr [rip + model_change_stage]
	or eax, ebx
	je .Lf5f9c
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .Lf5f64
	push 16
	pop rdi
	vzeroupper
	call take_button_press
	test eax, eax
	je .Lf6014
.Lf5f64:
	mov dword ptr [rip + pending_character_swap_steps], 0
	vzeroupper
	call cancel_model_change
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .Lf7b29
	lea rdi, [rip + aNoModelChangeI]
.Lf5f8a:
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .Lf7b29
.Lf5f9c:
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + selected_menu_row]
	cmp dword ptr [rip + is_menu_open], 0
	je .Lf79ca
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .Lf79ca
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .Lf79ca
	cmp dword ptr [rip + integrity_block_frame], 0
	setne al
	test esi, esi
	sets cl
	or cl, al
	jne .Lf79ca
	cmp edi, 115
	je .Lf65e5
	cmp edi, 79
	je .Lf65ca
	cmp edi, 18
	jne .Lf664d
	mov edi, dword ptr [rip + option_list_page_id]
	vzeroupper
	call map_row_to_option_index
	jmp .Lf65ed
.Lf6014:
	mov r13d, dword ptr [rip + model_change_stage]
	test r13d, r13d
	setne al
	test ebx, ebx
	sete cl
	or cl, al
	je .Lf609c
	cmp r13d, 4
	je .Lf6c04
	cmp r13d, 1
	jne .Lf7b29
.Lf603e:
	lea rdi, [rbp - 1120]
	call wait_for_model_and_outfit
	test eax, eax
	je .Lf7b29
	test r13d, r13d
	je .Lf606d
	cmp dword ptr [rip + outfits_int_2d1588], 0
	jne .Lf606d
	call can_switch_player_model
	test eax, eax
	je .Lf7b29
.Lf606d:
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov rdi, qword ptr [rip + requested_model_hash]
	mov rbx, rax
	call find_item_table_index
	cmp dword ptr [rip + outfits_int_2d1588], 0
	je .Lf6b0f
	vxorps xmm0, xmm0, xmm0
	jmp .Lf6b17
.Lf609c:
	mov r14d, dword ptr [rip + pending_outfit_menu_action]
	mov r15, qword ptr [rip + long_2e0f10]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rip + player_saved_position]
	lea rdi, [rbp - 592]
	mov dword ptr [rip + pending_character_swap_steps], 0
	vmovaps xmmword ptr [rbp - 224], xmm0
	call get_player_position
	test eax, eax
	je .Lf641d
	lea r12, [rbp - 224]
	lea rdi, [rbp - 592]
	mov rsi, r12
	call get_ped_vehicle
	mov rax, qword ptr [r12 + 8]
	or rax, qword ptr [r12]
	je .Lf6431
	lea rbx, [rip + aGetOutOfTheVeh]
	jmp .Lf6424
.Lf610c:
	xor ebx, ebx
.Lf610e:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Lf53b4
	mov rdi, qword ptr [rbx + 96]
	movabs rax, 7715711471892928598
	cmp rdi, rax
	je .Lf6144
	movabs rax, -292211827658082467
	cmp rdi, rax
	jne .Lf53b4
.Lf6144:
	call get_protagonist_model_key
	test eax, eax
	je .Lf53b4
	mov r15d, eax
	cmp eax, 120274932
	lea rax, [rip + data_251d57]
	lea rcx, [rip + data_25d36b]
	lea r13, [rbp - 288]
	cmove rcx, rax
	xor ebx, ebx
	mov qword ptr [rbp - 240], r15
	mov qword ptr [rbp - 304], rcx
.Lf6182:
	cmp ebx, 2
	je .Lf53b4
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	mov rcx, r13
	call call_native_guarded
	mov r14, qword ptr [rbp - 288]
	cmp r14w, -1
	je .Lf53b4
	vmovaps xmm0, xmmword ptr [rbp - 336]
	and qword ptr [rbp - 288], 0
	lea r12, [rbp - 224]
	mov eax, r14d
	mov dword ptr [rbp - 88], ebx
	mov edi, NATIVE_COPY_APPEARANCE_OF_PED_TO_OUTFIT_COLLECTION
	mov qword ptr [rbp - 48], rax
	mov rsi, r12
	vmovaps xmmword ptr [rbp - 224], xmm0
	mov qword ptr [rbp - 208], rax
	push 3
	pop rdx
	mov rcx, r13
	call call_native_guarded
	mov rax, qword ptr [rbp - 288]
	xor ebx, ebx
	and rax, 1
	mov qword ptr [rbp - 112], rax
	je .Lf6341
	movzx eax, r14w
	mov ecx, GAME_B506570
	mov rsi, qword ptr [rip + worn_item_buffer]
	lea rdi, [rbp - 336]
	shl eax, 7
	mov r13, qword ptr [rcx + rax + 80]
	mov r12d, dword ptr [rcx + rax + 76]
	call read_worn_items
	mov rbx, qword ptr [rbp - 48]
	mov ecx, eax
	xor r15d, r15d
	sar ecx, 31
	andn eax, ecx, eax
	mov qword ptr [rbp - 80], rax
.Lf6246:
	cmp r15, qword ptr [rbp - 80]
	je .Lf62ec
	mov rax, qword ptr [rip + worn_item_buffer]
	mov r14, r15
	shl r14, 4
	mov edi, dword ptr [rax + r14 + 8]
	call get_category_layer_value
	test eax, eax
	je .Lf62e4
	add r14, qword ptr [rip + worn_item_buffer]
	test r13, r13
	je .Lf62af
	mov dl, 1
	xor eax, eax
	xor ecx, ecx
.Lf627e:
	cmp r12d, 255
	ja .Lf62aa
	cmp rcx, r12
	jae .Lf62aa
	test dl, 1
	je .Lf62aa
	mov edx, eax
	and edx, -2
	mov edx, dword ptr [r13 + 4*rdx]
	cmp edx, dword ptr [r14]
	setne dl
	inc rcx
	add rax, 2
	jmp .Lf627e
.Lf62aa:
	test dl, 1
	je .Lf62e4
.Lf62af:
	mov ebx, dword ptr [r14]
	mov eax, dword ptr [r14 + 4]
	mov r14d, dword ptr [r14 + 8]
	mov edi, ebx
	mov qword ptr [rbp - 64], rax
	call does_clothing_item_exist
	mov rdx, qword ptr [rbp - 64]
	mov rsi, rbx
	mov rbx, qword ptr [rbp - 48]
	mov r8d, eax
	lea rdi, [rip + aLookCommitDrop]
	mov rcx, r14
	xor eax, eax
	call write_log_line
.Lf62e4:
	inc r15
	jmp .Lf6246
.Lf62ec:
	mov rax, qword ptr [rbp - 240]
	and qword ptr [rbp - 288], 0
	lea r12, [rbp - 224]
	mov edi, NATIVE_COPY_OUTFIT_COLLECTION_TO_PERSCHAR_OUTFIT
	mov rsi, r12
	mov r15, rax
	mov qword ptr [rbp - 224], rax
	mov qword ptr [rbp - 216], rbx
	mov qword ptr [rbp - 208], 1035335258
	push 3
	pop rdx
	lea r13, [rbp - 288]
	mov rcx, r13
	call call_native_guarded
	mov ebx, dword ptr [rbp - 288]
	and ebx, 1
.Lf6341:
	mov rax, qword ptr [rbp - 48]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	mov rsi, r12
	mov qword ptr [rbp - 224], rax
	push 1
	pop rdx
	mov rcx, r13
	call call_native_guarded
	mov r14, qword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 304]
	mov ecx, ebx
	lea rdi, [rip + aBodyShapeLookC]
	xor eax, eax
	mov rdx, r14
	call write_log_line
	test ebx, ebx
	jne .Lf7007
	mov ebx, dword ptr [rbp - 88]
	test r14, r14
	je .Lf53b4
	and qword ptr [rbp - 288], 0
	mov qword ptr [rbp - 224], r15
	mov qword ptr [rbp - 216], 1035335258
	mov edi, NATIVE_GET_HANDLE_OF_PERSCHAR_OUTFIT
	lea rsi, [rbp - 224]
	push 2
	pop rdx
	mov rcx, r13
	call call_native_guarded
	cmp dword ptr [rbp - 288], -1
	jne .Lf53b4
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	mov rcx, r13
	call call_native_guarded
	mov eax, dword ptr [rbp - 288]
	mov qword ptr [rbp - 224], r15
	mov edi, GAME_6BB19B0
	lea rsi, [rbp - 224]
	mov qword ptr [rbp - 216], rax
	mov qword ptr [rbp - 208], 1035335258
	push 3
	pop rdx
	mov rcx, r13
	call call_native_guarded
	inc ebx
	jmp .Lf6182
.Lf641d:
	lea rbx, [rip + aNoPlayerPed]
.Lf6424:
	call cancel_model_change
	mov rdi, rbx
	jmp .Lf5f8a
.Lf6431:
	vmovaps xmm0, xmmword ptr [rbp - 592]
	lea r12, [rbp - 1120]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, r12
	vmovups xmmword ptr [rip + target_player_ped_handle], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 288], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r12], ymm0
	vzeroupper
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [r12]
	vmovaps xmmword ptr [rbp - 288], xmm0
	cmp ebx, 3
	jne .Lf6683
	lea r12, [rbp - 336]
	movabs rax, 4575657221408423936
	mov rdi, r12
	mov qword ptr [r12], rax
	call get_player_facing_direction
	vmovsd xmm0, qword ptr [r12]
	vmovsd xmm1, qword ptr [rip + player_saved_position]
	vbroadcastss xmm2, dword ptr [rip + int_2407dc]
	vfmadd213ps xmm2, xmm0, xmm1
	vmovlps qword ptr [rip + player_saved_position], xmm2
	mov dword ptr [rip + outfits_int_2d1588], 1
	jmp .Lf66a3
.Lf64d9:
	mov rax, rbx
	shr rax, 33
	je .Lf6c94
	lea rax, [r12 - 3]
	cmp rax, 1
	ja .Lf720f
	lea rsi, [rip + preview_outfit_data]
	lea rdx, [rip + preview_loading_item]
	mov rdi, rbx
	call resolve_item_from_data
	xor ecx, ecx
	test eax, eax
	sete cl
	add ecx, ecx
	test eax, eax
	push 1
	pop rax
	cmovns eax, ecx
	test eax, eax
	je .Lf7239
	cmp eax, 2
	je .Lf2a1a
	jmp .Lf2abb
.Lf6532:
	test dword ptr [rip + menu_frame_counter], 7
	jne .Lf5f38
	lea rdi, [rbp - 288]
	lea rsi, [rbp - 336]
	vzeroupper
	call get_player_position
	test eax, eax
	je .Lf5f38
	vmovaps xmm1, xmmword ptr [rbp - 288]
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 592]
	lea rsi, [rbp - 1120]
	vmovups ymmword ptr [rbx], ymm0
	vmovups ymmword ptr [rbp - 224], ymm0
	vmovaps xmmword ptr [rsi], xmm1
	push 3
	pop rdx
	mov edi, NATIVE_GET_VEHICLE_PED_IS_USING
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rbx + 8]
	or rax, qword ptr [rbx]
	jne .Lf5f38
	lea rsi, [rbp - 1120]
	push 4
	pop rdx
	lea rcx, [rbp - 224]
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	call call_native_guarded
	jmp .Lf5f38
.Lf65ca:
	cmp dword ptr [rip + wardrobe_filter_setting], 0
	sete al
	cmp esi, 2
	setae cl
	and cl, al
	cmp cl, 1
	jne .Lf79ca
.Lf65e5:
	vzeroupper
	call get_list_row_target
.Lf65ed:
	mov ebx, eax
.Lf65ef:
	cmp ebx, 2
	jl .Lf79ca
	push 16
	pop rdi
	vzeroupper
	call take_button_press
	mov ecx, dword ptr [rip + menu_tab_depth]
	cmp ecx, 9
	setae dl
	or dl, al
	jne .Lf79ca
	mov eax, ecx
	xor ecx, ecx
	lea rdx, [rip + held_key_codes]
	shl rax, 2
.Lf6626:
	cmp rax, rcx
	je .Lf724f
	mov esi, dword ptr [rcx + rdx]
	cmp esi, 66
	je .Lf79ca
	cmp esi, 231
	je .Lf79ca
	add rcx, 4
	jmp .Lf6626
.Lf664d:
	cmp edi, 248
	sete al
	cmp esi, 4096
	setb cl
	and cl, al
	cmp cl, 1
	jne .Lf79ca
	mov rax, qword ptr [rip + saved_list_header]
	cmp esi, dword ptr [rax]
	jge .Lf79ca
	movzx ebx, word ptr [rax + 2*rsi + 8]
	jmp .Lf65ef
.Lf6683:
	and dword ptr [rip + outfits_int_2d1588], 0
	cmp ebx, 1
	jne .Lf66a3
	lea rdi, [rbp - 288]
	call get_model_hash_by_handle
	mov r15, rax
	jmp .Lf78e5
.Lf66a3:
	cmp r14d, 2491
	ja .Lf66fa
	mov rax, qword ptr [rip + local_player_slot_table]
	imul rcx, r14, 12
	mov r15, qword ptr [rax + rcx]
	jmp .Lf670b
.Lf66bd:
	xor r13d, r13d
	vxorps xmm8, xmm8, xmm8
.Lf66c5:
	vxorps xmm0, xmm0, xmm0
.Lf66c9:
	vmovaps xmm1, xmmword ptr [rbp - 592]
	vmovaps xmmword ptr [rip + outfits_block_2e0fd0], xmm1
	jmp .Lf1aa1
.Lf66de:
	mov eax, dword ptr [rip + soft_swap_wait_stage]
	cmp ecx, 31
	jb .Lf32ac
	test eax, eax
	jne .Lf323a
	jmp .Lf32ac
.Lf66fa:
	cmp r14d, -2
	je .Lf670b
	mov edi, r14d
	call get_list_item_hash
	mov r15, rax
.Lf670b:
	cmp ebx, 4
	jne .Lf78e5
	lea rdi, [rbp - 592]
	call get_model_hash_by_handle
	mov rcx, qword ptr [rip + local_player_slot_table]
	mov r12b, 1
	cmp rax, qword ptr [rcx]
	je .Lf674a
	lea rdi, [rbp - 592]
	call get_model_hash_by_handle
	mov rcx, qword ptr [rip + local_player_slot_table]
	cmp rax, qword ptr [rcx + 12]
	sete r12b
.Lf674a:
	lea rdi, [rip + new_player_ped_handle]
	call get_entity_from_handle
	test rax, rax
	je .Lf6fbf
	test r12b, r12b
	je .Lf6fbf
	lea rdi, [rbp - 288]
	call get_entity_from_handle
	test rax, rax
	je .Lf6fc8
	lea rdi, [rip + new_player_ped_handle]
	call get_model_hash_by_handle
	lea rdi, [rbp - 288]
	mov r15, rax
	call get_model_hash_by_handle
	cmp r15, rax
	jne .Lf6fc8
.Lf67a1:
	test r12b, r12b
	je .Lf7887
	lea rdi, [rbp - 592]
	call get_model_hash_by_handle
	mov r15, rax
	jmp .Lf78b2
.Lf67be:
	mov r8d, dword ptr [rip + int_2ca1f4]
	mov edi, dword ptr [rip + int_2ca1f0]
	cmp r14d, 1
	jbe .Lf70ad
	xor edx, edx
	xor r15d, r15d
	jmp .Lf7cd1
.Lf67df:
	mov rdi, rdx
	mov r15, rdx
	mov r13, rsi
	call compute_skin_brightness_correction
	vxorps xmm8, xmm8, xmm8
	vxorps xmm10, xmm10, xmm10
	vmovss dword ptr [rbp - 224], xmm0
.Lf67ff:
	xor ebx, ebx
	cmp dword ptr [rbp - 48], 1
	mov edi, dword ptr [rbp - 64]
	vxorps xmm9, xmm9, xmm9
	sete bl
	shl ebx, 2
	vmovss xmm3, dword ptr [rbp + rbx - 224]
	vucomiss xmm3, xmm9
	jne .Lf6829
	jnp .Lf6cff
.Lf6829:
	mov rdx, r13
	cmp edi, 4294966296
	jne .Lf6d0a
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	jbe .Lf7285
	vmulss xmm0, xmm0, dword ptr [rip + int_23fcb4]
	mov ebx, dword ptr [rbp - 48]
	jmp .Lf72cc
.Lf6856:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + preview_started_frame]
	cmp eax, 60
	jb .Lf6903
	mov rdi, rbx
	call queue_next_preview
	test eax, eax
	jne .Lf6890
	call reset_preview_state
	lea rdi, [rip + aTheFaceDidNotS]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.Lf6890:
	cmp dword ptr [rip + data_2d1530], 0
	je .Lf68aa
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + preview_started_frame]
	cmp eax, 12
	jb .Lf6903
.Lf68aa:
	mov rsi, qword ptr [rip + preview_asset_request]
	mov edx, dword ptr [rip + outfits_int_2d14f8]
	mov rdi, r14
	vzeroupper
	call forward_game_yes_no_check
	test eax, eax
	je .Lf6903
	cmp dword ptr [rip + data_2d1530], 0
	jne .Lf68e4
	mov rsi, qword ptr [rip + preview_request]
	lea rdi, [rip + aWdTryXOffOwnLo]
	xor eax, eax
	call write_log_line
.Lf68e4:
	mov dword ptr [rip + data_2d1530], 1
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + preview_started_frame], eax
	cmp dword ptr [rip + outfits_int_2d1504], 0
	je .Lf692b
.Lf6903:
	cmp dword ptr [rip + model_change_stage], 0
	jne .Lf7b29
	cmp qword ptr [rip + model_change_target_hash], 0
	je .Lf7b29
.Lf691e:
	vzeroupper
	call cancel_model_change
	jmp .Lf7b29
.Lf692b:
	mov rdi, qword ptr [rip + preview_request]
	call is_preview_still_wanted
	test eax, eax
	je .Lf6903
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	cmp r14, rax
	jne .Lf6903
	lea rdi, [rip + preview_ped_handle]
	call get_entity_from_handle
	cmp rax, r14
	jne .Lf6903
	lea rdi, [rip + preview_ped_handle]
	call get_model_hash_by_handle
	cmp rax, qword ptr [rip + preview_ped_model_hash]
	jne .Lf6903
	lea rsi, [rbp - 1120]
	mov rdi, r14
	call read_ped_head_values
	cmp eax, 1
	jne .Lf6903
	mov rax, qword ptr [rbp - 1120]
	cmp rax, qword ptr [rip + preview_asset_request]
	jne .Lf6903
	mov eax, dword ptr [rbp - 1112]
	cmp eax, dword ptr [rip + outfits_int_2d14f8]
	je .Lf2756
	jmp .Lf6903
.Lf69b3:
	cmp qword ptr [rip + next_preview_request], rbx
	jne .Lf70ce
	mov r15d, dword ptr [rip + menu_frame_counter]
	sub r15d, dword ptr [rip + outfits_data_2d1568]
	cmp r15d, 300
	ja .Lf291b
	cmp dword ptr [rip + data_2d1578], 0
	je .Lf8099
.Lf69e8:
	push 16
	pop rax
	mov rcx, qword ptr [rip + outfits_data_2de980]
	cmp qword ptr [rip + preview_request], rcx
	push 10
	pop rdx
	cmovne eax, edx
	cmp rbx, rcx
	je .Lf6a0d
	cmp r15d, eax
	jb .Lf70e6
.Lf6a0d:
	mov rdi, qword ptr [rip + outfits_data_2d1548]
	test rdi, rdi
	je .Lf6a26
	call is_asset_loaded
	test eax, eax
	je .Lf70e6
.Lf6a26:
	cmp dword ptr [rip + outfits_data_2d1564], 0
	jne .Lf6a46
	lea rdi, [rip + outfits_data_2d1550]
	mov rsi, rbx
	call build_model_change_outfit
	test eax, eax
	je .Lf291b
.Lf6a46:
	lea rdi, [rip + outfits_data_2d1550]
	call is_appearance_asset_ready
	test eax, eax
	je .Lf70e6
	mov rsi, qword ptr [rip + outfits_data_2d1550]
	mov edx, dword ptr [rip + outfits_data_2d1558]
	mov rdi, r14
	call forward_game_yes_no_check
	test eax, eax
	je .Lf291b
	lea rdi, [rip + aWdTryXOverTheL]
	mov rsi, rbx
	mov edx, r15d
	xor eax, eax
	call write_log_line
	mov dword ptr [rip + data_2d1578], 2
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp qword ptr [rip + outfits_data_2de980], 0
	mov dword ptr [rip + outfits_data_2d1568], eax
	je .Lf70e6
	cmp r13, 2
	jb .Lf70e6
	mov dword ptr [rip + preview_stage], 1
	inc dword ptr [rip + game_native_call_count]
	jmp .Lf70e6
.Lf6ace:
	cmp r12d, 1
	jne .Lf2abb
.Lf6ad8:
	cmp dword ptr [rip + outfits_int_2d1538], 0
	jne .Lf2abb
	vmovups xmm0, xmmword ptr [rip + preview_model_request]
	lea rdi, [rbp - 592]
	lea rsi, [rip + outfits_int_2d1524]
	vmovaps xmmword ptr [rdi], xmm0
	call wait_for_asset_variant
	mov dword ptr [rip + outfits_int_2d1538], eax
	jmp .Lf2abb
.Lf6b0f:
	vmovss xmm0, dword ptr [rip + int_23ff68]
.Lf6b17:
	vaddss xmm0, xmm0, dword ptr [rip + player_saved_position]
	vmovsd xmm1, qword ptr [rip + data_2d1634]
	test eax, eax
	setne cl
	test rbx, rbx
	setne dl
	and dl, cl
	vmovss dword ptr [rbp - 224], xmm0
	vmovsd qword ptr [rbp - 220], xmm1
	cmp dl, 1
	jne .Lf6c4c
	lea rsi, [rbp - 224]
	lea rcx, [rbp - 1120]
	mov edi, eax
	mov rdx, rbx
	call create_explosion
	test rax, rax
	je .Lf6c4c
	movzx esi, byte ptr [rbp - 1110]
	mov edx, dword ptr [rip + model_change_wait_state]
	mov ecx, dword ptr [rip + model_change_result]
	mov rbx, rax
	lea rdi, [rip + aModelDetailXAf]
	xor eax, eax
	call write_log_line
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 592]
	mov rdi, rbx
	vmovaps xmmword ptr [rsi], xmm0
	call get_entity_script_handle
	cmp dword ptr [rip + outfits_int_2d1588], 0
	jne .Lf7964
	mov rax, qword ptr [rbp - 592]
	mov rcx, qword ptr [rbp - 584]
	mov rdx, rax
	or rdx, rcx
	je .Lf8074
	mov qword ptr [rip + old_player_ped_to_delete], rbx
	mov rdx, qword ptr [rip + requested_model_hash]
	mov qword ptr [rip + outfits_long_2d15b0], rdx
	mov qword ptr [rip + old_player_ped_handle], rax
	mov qword ptr [rip + outfits_long_2d15f0], rcx
	mov dword ptr [rip + model_change_stage], 4
	and dword ptr [rip + model_change_wait_state], 0
.Lf6c04:
	lea rdi, [rip + old_player_ped_handle]
	call get_entity_from_handle
	test rax, rax
	je .Lf6fa6
	mov rbx, rax
	cmp rax, qword ptr [rip + old_player_ped_to_delete]
	jne .Lf6fa6
	mov rdi, rbx
	call can_take_over_ped
	mov ecx, dword ptr [rip + model_change_wait_state]
	test eax, eax
	je .Lf6f2b
	test ecx, ecx
	jne .Lf6f3f
	jmp .Lf6f86
.Lf6c4c:
	mov eax, dword ptr [rip + outfits_data_2d1584]
	lea ecx, [rax + 1]
	mov dword ptr [rip + outfits_data_2d1584], ecx
	cmp eax, 10
	jl .Lf7b29
.Lf6c64:
	lea rdi, [rip + aCouldNotCreate]
	jmp .Lf6fad
.Lf6c70:
	test r13d, r13d
	sete al
	cmp dword ptr [rbp - 352], 0
	setne cl
	or cl, al
	je .Lf70f8
	mov dword ptr [rbp - 48], 0
	jmp .Lf7110
.Lf6c94:
	test edi, edi
	je .Lf7495
	lea rsi, [rbp - 592]
	xor edx, edx
	and qword ptr [rsi], 0
	call get_outfit_data_record
	test eax, eax
	js .Lf2abb
	mov rcx, qword ptr [rbp - 592]
	test rcx, rcx
	je .Lf6cf3
	mov qword ptr [rbp - 64], rcx
	mov rdi, qword ptr [rbp - 64]
	shr rdi, 32
	call is_model_allowed
	test eax, eax
	jne .Lf2a0c
	push 1
	pop rsi
	mov rdi, qword ptr [rbp - 64]
	call request_model_asset
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	je .Lf2a0c
.Lf6cf3:
	mov qword ptr [rip + preview_loading_item], rcx
	jmp .Lf7239
.Lf6cff:
	mov ebx, dword ptr [rbp - 48]
	mov rdx, r13
	jmp .Lf733d
.Lf6d0a:
	vcvtsi2ss xmm0, xmm15, edi
	vmulss xmm11, xmm0, dword ptr [rip + int_240a60]
	vmovss xmm12, dword ptr [rip + outfits_int_2405a0]
	vbroadcastss xmm13, dword ptr [rip + outfits_int_23fd38]
	vmovss xmm4, dword ptr [rip + int_2405e4]
	vbroadcastss xmm15, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_2406b8]
	vcmpltss xmm1, xmm11, dword ptr [rip + outfits_int_23fd38]
	vminss xmm0, xmm12, xmm11
	vblendvps xmm14, xmm0, xmm13, xmm1
	vucomiss xmm14, xmm4
	vcmpltss xmm1, xmm14, xmm4
	vblendvps xmm1, xmm2, xmm15, xmm1
	jbe .Lf6df2
	vmovss xmm0, dword ptr [rip + int_240568]
	vucomiss xmm0, xmm14
	jbe .Lf6df2
	vmovaps xmmword ptr [rbp - 80], xmm8
	mov r13, rdx
	vmovaps xmmword ptr [rbp - 112], xmm10
	vmovss dword ptr [rbp - 88], xmm11
	vmovaps xmmword ptr [rbp - 304], xmm14
	vmovss dword ptr [rbp - 240], xmm3
	call get_tone_blend_weight
	vmovss xmm1, dword ptr [rip + int_240498]
	vbroadcastss xmm15, dword ptr [rip + int_23fd10]
	vmovss xmm3, dword ptr [rbp - 240]
	vmovaps xmm14, xmmword ptr [rbp - 304]
	vbroadcastss xmm13, dword ptr [rip + outfits_int_23fd38]
	vmovss xmm12, dword ptr [rip + outfits_int_2405a0]
	vmovss xmm11, dword ptr [rbp - 88]
	vmovaps xmm10, xmmword ptr [rbp - 112]
	vmovaps xmm8, xmmword ptr [rbp - 80]
	vxorps xmm9, xmm9, xmm9
	mov rdx, r13
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x36,0x9c,0x14,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x89,0x9e,0x14,0x00
.endif
.Lf6df2:
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vaddss xmm5, xmm14, dword ptr [rip + int_2400e4]
	vmulss xmm2, xmm3, xmm1
	vsubss xmm3, xmm12, xmm14
	xor eax, eax
	cmp dword ptr [rbp - 48], 1
	setne cl
	vxorps xmm4, xmm2, xmm0
	vcmpltss xmm6, xmm4, xmm2
	vucomiss xmm2, xmm4
	vblendvps xmm5, xmm5, xmm3, xmm6
	vbroadcastss xmm6, dword ptr [rip + int_240984]
	vandps xmm6, xmm2, xmm6
	vdivss xmm7, xmm5, xmm6
	vcmpltss xmm6, xmm5, xmm6
	vblendvps xmm6, xmm15, xmm7, xmm6
	vmovss xmm15, dword ptr [rip + int_240138]
	vfmadd213ss xmm15, xmm6, xmm15
	vmulss xmm6, xmm6, xmm6
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x01,0xad,0x35,0xb2,0x8e,0x14,0x00
.else
	.byte 0xc4,0xe2,0x01,0xad,0x35,0x0d,0x91,0x14,0x00
.endif
	vmulss xmm4, xmm6, xmm4
	ja .Lf6e68
	vxorps xmm3, xmm5, xmm0
.Lf6e68:
	vxorps xmm0, xmm0, xmm0
	mov al, cl
	vcmpltss xmm5, xmm0, xmm6
	vblendvps xmm2, xmm2, xmm3, xmm5
	vsubss xmm3, xmm10, xmm8
	vmovss dword ptr [rbp + rbx - 224], xmm2
	vmovss dword ptr [rbp + 4*rax - 224], xmm4
	vmovss xmm2, dword ptr [rip + int_240afc]
	vbroadcastss xmm4, dword ptr [rip + int_23ff28]
	mov ebx, dword ptr [rbp - 48]
	xor eax, eax
	vmulss xmm1, xmm3, xmm1
	vaddss xmm1, xmm1, dword ptr [rbp - 220]
	vmovss xmm3, dword ptr [rip + int_23ff28]
	vmovss dword ptr [rbp - 216], xmm1
	vmovss xmm1, dword ptr [rip + outfits_int_23fd38]
.Lf6eca:
	cmp rax, 3
	je .Lf6f16
	vmovss xmm5, dword ptr [rbp + 4*rax - 224]
	vucomiss xmm5, xmm0
	jne .Lf6ee1
	jnp .Lf6f11
.Lf6ee1:
	vaddss xmm5, xmm14, xmm5
	vminss xmm6, xmm12, xmm5
	vcmpltss xmm5, xmm5, xmm1
	vblendvps xmm5, xmm6, xmm13, xmm5
	vsubss xmm5, xmm5, xmm11
	vminss xmm6, xmm2, xmm5
	vcmpltss xmm5, xmm5, xmm3
	vblendvps xmm5, xmm6, xmm4, xmm5
	vmovss dword ptr [rbp + 4*rax - 224], xmm5
.Lf6f11:
	inc rax
	jmp .Lf6eca
.Lf6f16:
	vmovss xmm0, dword ptr [rbp - 224]
	vmovss xmm8, dword ptr [rbp - 220]
	jmp .Lf733d
.Lf6f2b:
	inc ecx
	mov dword ptr [rip + model_change_wait_state], ecx
	cmp ecx, 150
	jb .Lf7b29
.Lf6f3f:
	call can_switch_player_model
	test eax, eax
	je .Lf7b29
	mov r14, qword ptr [rip + old_player_ped_handle]
	mov rdi, rbx
	call can_take_over_ped
	mov ecx, dword ptr [rip + model_change_wait_state]
	test eax, eax
	lea rax, [rip + aStillIncomplet]
	lea rdx, [rip + outfits_data_256258]
	lea rdi, [rip + aModelPedXSAfte]
	mov rsi, r14
	cmove rdx, rax
	xor eax, eax
	call write_log_line
.Lf6f86:
	lea rdi, [rip + old_player_ped_handle]
	push 1
	pop rsi
	call take_over_ped
	test eax, eax
	je .Lf6fa6
	and qword ptr [rip + old_player_ped_to_delete], 0
	jmp .Lf691e
.Lf6fa6:
	lea rdi, [rip + aTheGameRefused_6]
.Lf6fad:
	call translate_text
	mov rdi, rax
	call abort_model_change
	jmp .Lf7b29
.Lf6fbf:
	test rax, rax
	je .Lf67a1
.Lf6fc8:
	lea rdi, [rip + new_player_ped_handle]
	call get_model_hash_by_handle
	mov r15, rax
	lea r12, [rip + data_24a864]
	jmp .Lf78c5
.Lf6fe3:
	test eax, eax
	je .Lf5b61
	lea rcx, [rip + outfits_data_268460]
	lea rdi, [rbp - 224]
	mov esi, dword ptr [rcx + 4*rax - 4]
	call request_remove_clothing_item
	jmp .Lf55fb
.Lf7007:
	lea rsi, [rbp - 1120]
	mov r14d, 2636536077
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 592]
	mov r12, r15
	mov qword ptr [rsi], r15
	and qword ptr [rsi + 8], 0
	vmovups ymmword ptr [rbx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_ACTIVE_PERSCHAR_OUTFIT_HASH
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov esi, dword ptr [rbx]
	cmp rsi, r14
	jne .Lf753b
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	call call_native_guarded
	mov rax, qword ptr [rbx]
	cmp ax, -1
	je .Lf53b4
	vmovaps xmm0, xmmword ptr [rbp - 336]
	and qword ptr [rbx], 0
	mov r15d, eax
	lea rsi, [rbp - 1120]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], r15
	push 3
	pop rdx
	mov edi, GAME_6BB4460
	mov rcx, rbx
	call call_native_guarded
	mov rbx, qword ptr [rbx]
	and rbx, 1
	jne .Lf8107
	xor r14d, r14d
	jmp .Lf813b
.Lf70ad:
	dec r8d
	lea ecx, [r14 + 7]
	cmp r8d, ecx
	jae .Lf70c4
	dec edi
	cmp edi, 1
	jbe .Lf7c6b
.Lf70c4:
	xor edx, edx
	xor r15d, r15d
	jmp .Lf7ccf
.Lf70ce:
	call take_over_next_preview
	mov qword ptr [rip + next_preview_request], rbx
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + outfits_data_2d1568], eax
.Lf70e6:
	cmp dword ptr [rip + data_2d1578], 2
	jne .Lf2abb
	jmp .Lf6903
.Lf70f8:
	mov rax, qword ptr [rip + requested_item_data]
	mov esi, dword ptr [rax + 76]
	push 2
	pop rdx
	mov ecx, r13d
	call do_outfit_items_match
	mov dword ptr [rbp - 48], eax
.Lf7110:
	mov eax, dword ptr [rbp - 392]
	mov r13d, dword ptr [rbp - 152]
	mov r14d, dword ptr [rbp - 92]
	cmp eax, 2
	setge cl
	cmp r13d, 2253063086
	sete bl
	xor r15d, r15d
	test r12d, r12d
	jne .Lf754e
	cmp byte ptr [rbp - 48], 0
	mov r12, qword ptr [rbp - 144]
	je .Lf7555
	and bl, cl
	movzx ecx, bl
	sub eax, ecx
	mov edx, eax
	sar edx, 31
	andn r12d, edx, eax
	mov rdx, qword ptr [rbp - 344]
	lea rax, [rdx + 4*rcx]
	xor ecx, ecx
.Lf716c:
	cmp r12, rcx
	je .Lf7180
	mov edx, dword ptr [rax + 4*rcx]
	mov dword ptr [rbp + 4*rcx - 224], edx
	inc rcx
	jmp .Lf716c
.Lf7180:
	mov edi, r13d
	call get_category_layer_value
	test eax, eax
	je .Lf7207
	cmp r14d, 8
	ja .Lf80db
	mov eax, 386
	bt eax, r14d
	jae .Lf80db
	mov rax, qword ptr [rip + item_info_records]
	mov ecx, 516
	xor r15d, r15d
	add rax, -20
.Lf71b8:
	dec rcx
	je .Lf7555
	lea rdi, [rax + 20]
	cmp dword ptr [rax + 20], r13d
	mov rax, rdi
	jne .Lf71b8
	call get_item_category_name
	add rax, -7
	push -1
	pop rcx
.Lf71da:
	inc rcx
	cmp byte ptr [rax + 7], 0
	lea rax, [rax + 1]
	jne .Lf71da
	cmp rcx, 6
	jl .Lf7207
	lea rsi, [rip + outfits_data_24faea]
	push 6
	pop rdx
	mov rdi, rax
	call memcmp
	test eax, eax
	je .Lf80db
.Lf7207:
	xor r15d, r15d
	jmp .Lf7555
.Lf720f:
	mov rdi, r12
	call is_model_allowed
	test eax, eax
	jne .Lf2a0c
	push 1
	pop rsi
	mov rdi, rbx
	call request_model_asset
	test eax, eax
	je .Lf2a0c
	mov qword ptr [rip + preview_loading_item], rbx
.Lf7239:
	mov dword ptr [rip + outfits_data_2d1534], 1
	mov rax, qword ptr [rip + preview_asset_request]
	jmp .Lf2ee1
.Lf724f:
	cmp ebx, 2491
	jg .Lf79b3
	mov eax, ebx
	mov r14, qword ptr [rip + local_player_slot_table]
	imul rbx, rax, 12
	mov edi, dword ptr [r14 + rbx + 8]
	call is_model_allowed
	test eax, eax
	jne .Lf79ca
	add r14, rbx
	mov r14, qword ptr [r14]
	jmp .Lf79bd
.Lf7285:
	mov ebx, dword ptr [rbp - 48]
	vucomiss xmm0, xmm1
	jbe .Lf72d4
	vmulss xmm3, xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rip + int_240858]
	vxorps xmm2, xmm2, xmm2
	vmovaps xmm4, xmm0
	vminss xmm1, xmm1, xmm3
	vcmpltss xmm0, xmm3, xmm2
	vandnps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_240afc]
	vaddss xmm0, xmm4, xmm0
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
.Lf72cc:
	vmovss dword ptr [rbp - 224], xmm0
.Lf72d4:
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm8
	jbe .Lf733d
	vmovss xmm0, dword ptr [rip + outfits_int_23fcb8]
	vmovss xmm2, dword ptr [rip + int_240afc]
	vbroadcastss xmm3, dword ptr [rip + int_23ff28]
	vmaxss xmm4, xmm0, xmm8
	vmulss xmm0, xmm8, dword ptr [rip + int_24084c]
	vsubss xmm1, xmm4, xmm8
	vmovaps xmm8, xmm4
	vaddss xmm1, xmm10, xmm1
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23ff28]
	vmovss dword ptr [rbp - 224], xmm0
	vblendvps xmm1, xmm2, xmm3, xmm1
	vmovss dword ptr [rbp - 216], xmm1
	vmovss dword ptr [rbp - 220], xmm4
.Lf733d:
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vandps xmm3, xmm0, xmm1
	vandps xmm1, xmm8, xmm1
	vaddss xmm2, xmm1, xmm3
	push 1
	pop r13
	vucomiss xmm2, xmm9
	jbe .Lf66c9
	mov rdi, rdx
	vmovaps xmmword ptr [rbp - 304], xmm1
	vmovaps xmmword ptr [rbp - 80], xmm8
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovss dword ptr [rbp - 88], xmm2
	vmovaps xmmword ptr [rbp - 240], xmm3
	call get_green_share_of_color
	mov rdi, r15
	vmovss dword ptr [rbp - 120], xmm0
	call get_green_share_of_color
	vmovss xmm1, dword ptr [rbp - 120]
	vmovaps xmm8, xmmword ptr [rbp - 80]
	vsubss xmm0, xmm1, xmm0
	vmulss xmm1, xmm0, dword ptr [rip + int_23ffcc]
	vsubss xmm0, xmm8, dword ptr [rbp - 112]
	vmulss xmm3, xmm1, dword ptr [rip + int_2407e0]
	vmulss xmm2, xmm0, xmm1
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm8, xmm0
	vcmpltss xmm2, xmm2, xmm0
	vblendvps xmm1, xmm1, xmm3, xmm2
	vmovss xmm2, dword ptr [rip + int_240764]
	vbroadcastss xmm3, dword ptr [rip + int_2407e4]
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_2407e4]
	vblendvps xmm4, xmm2, xmm3, xmm1
	vmovss xmm3, dword ptr [rbp - 88]
	vmovaps xmm2, xmmword ptr [rbp - 240]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vdivss xmm2, xmm2, xmm3
	vxorps xmm1, xmm4, xmm1
	vmulss xmm1, xmm2, xmm1
	vmovss dword ptr [rbp - 212], xmm1
	jbe .Lf746b
	vucomiss xmm4, xmm0
	jbe .Lf746b
	mov edi, dword ptr [rbp - 64]
	vmovaps xmmword ptr [rbp - 64], xmm4
	call get_tone_blend_weight
	vmovss xmm1, dword ptr [rip + int_23ff68]
	vmovss xmm3, dword ptr [rbp - 88]
	vmovaps xmm8, xmmword ptr [rbp - 80]
	vxorps xmm2, xmm2, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xbf,0x88,0x14,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x1a,0x8b,0x14,0x00
.endif
	vmulss xmm0, xmm1, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rip + int_240afc]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm4, xmm0, xmm1
.Lf746b:
	vmovaps xmm0, xmmword ptr [rbp - 304]
	vdivss xmm0, xmm0, xmm3
	vmulss xmm0, xmm0, xmm4
	vmovss dword ptr [rbp - 204], xmm0
	vmovss dword ptr [rbp - 208], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 112]
	jmp .Lf66c9
.Lf7495:
	lea rdi, [rip + preview_ped_handle]
	lea rsi, [rbp - 592]
	call get_player_position
	test eax, eax
	je .Lf2a0c
	lea rdi, [rip + preview_ped_handle]
	call get_model_hash_by_handle
	mov qword ptr [rip + preview_ped_model_hash], rax
	test rax, rax
	je .Lf2a0c
	mov rdi, rax
	call is_model_allowed
	test eax, eax
	jne .Lf2a0c
	mov rdi, qword ptr [rip + preview_ped_model_hash]
	mov eax, GAME_CODE_2EC0430
	mov esi, ebx
	call rax
	mov dword ptr [rbp - 48], edx
	test eax, eax
	je .Lf2a0c
	mov rdi, rax
	mov qword ptr [rbp - 64], rax
	shr rdi, 32
	call is_model_allowed
	mov rsi, qword ptr [rbp - 64]
	test eax, eax
	jne .Lf2a0c
	mov edx, dword ptr [rbp - 48]
	lea rdi, [rip + preview_model_request]
	and edx, 4278255615
	or edx, 983040
	call request_asset_into_record
	test eax, eax
	je .Lf2a0c
	jmp .Lf7239
.Lf753b:
	lea rdi, [rip + aOutfitClothesN]
	xor eax, eax
	call write_log_line
	jmp .Lf53b4
.Lf754e:
	mov r12, qword ptr [rbp - 144]
.Lf7555:
	mov eax, r12d
	lea rbx, [rbp - 288]
	mov qword ptr [rbp - 112], r15
	sar eax, 31
	andn r14d, eax, r12d
	xor r12d, r12d
	push 2
	pop r15
	lea r13, [rbp - 336]
.Lf7579:
	cmp r14, r12
	je .Lf75b2
	mov eax, dword ptr [rip + requested_item_hash]
	mov edi, NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM
	mov rsi, rbx
	mov edx, r15d
	mov rcx, r13
	mov qword ptr [rbp - 288], rax
	mov eax, dword ptr [rbp + 4*r12 - 224]
	mov qword ptr [rbp - 280], rax
	call call_native_guarded
	inc r12
	jmp .Lf7579
.Lf75b2:
	cmp dword ptr [rbp - 240], 0
	je .Lf76a8
	xor r14d, r14d
	lea rbx, [rbp - 288]
	push 2
	pop r15
	mov r13, qword ptr [rbp - 304]
	lea r12, [rbp - 336]
.Lf75db:
	cmp r13, r14
	je .Lf7614
	mov eax, dword ptr [rip + requested_item_hash]
	mov edi, NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM
	mov rsi, rbx
	mov edx, r15d
	mov rcx, r12
	mov qword ptr [rbp - 288], rax
	mov eax, dword ptr [rbp + 8*r14 - 592]
	mov qword ptr [rbp - 280], rax
	call call_native_guarded
	inc r14
	jmp .Lf75db
.Lf7614:
	xor r14d, r14d
	movabs r13, 4963561144116576256
	lea rbx, [rbp - 288]
	push 2
	pop r15
	lea r12, [rbp - 336]
.Lf7633:
	mov rax, qword ptr [rbp - 88]
	mov ecx, dword ptr [rax]
	cmp r14, rcx
	jae .Lf7687
	mov eax, dword ptr [rip + requested_item_hash]
	mov rcx, qword ptr [rbp - 64]
	mov edi, NATIVE_INSERT_OUTFIT_COLLECTION_ITEM
	mov rsi, rbx
	mov qword ptr [rbp - 288], rax
	mov eax, dword ptr [rcx + 8*r14 + 16]
	mov ecx, dword ptr [rcx + 8*r14 + 20]
	mov edx, ecx
	shl rcx, 32
	test edx, edx
	mov edx, r15d
	cmove rcx, r13
	or rcx, rax
	mov qword ptr [rbp - 280], rcx
	mov rcx, r12
	call call_native_guarded
	inc r14
	jmp .Lf7633
.Lf7687:
	mov esi, dword ptr [rbp - 92]
	mov edx, dword ptr [rbp - 80]
	lea rdi, [rip + aWdUndoGroupDDO]
	xor eax, eax
	call write_log_line
	mov qword ptr [rbp - 336], 1
	jmp .Lf76b2
.Lf76a8:
	cmp byte ptr [rbp - 48], 0
	je .Lf7b3e
.Lf76b2:
	mov rax, qword ptr [rbp - 336]
	mov r14, qword ptr [rbp - 112]
	and rax, 1
	je .Lf7709
	cmp qword ptr [rbp - 64], 0
	je .Lf7709
	mov rbx, qword ptr [rbp - 88]
	mov eax, dword ptr [rbp - 80]
	lea rdi, [rbp - 384]
	mov dword ptr [rbx], eax
	mov dword ptr [rbx + 4], 1
	call get_model_hash_by_handle
	mov qword ptr [rbx + 8], rax
	add rbx, 16
	lea rsi, [rbp - 592]
	mov ecx, 192
	mov rdi, rbx
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov rax, qword ptr [rbp - 336]
	and eax, 1
.Lf7709:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 1120], ymm0
	test rax, rax
	je .Lf4bc1
	vmovups ymm0, ymmword ptr [rbp - 1120]
	mov edi, dword ptr [rip + requested_item_hash]
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	push 6
	pop rsi
	mov eax, GAME_CODE_6048470
	vzeroupper
	call rax
	test al, al
	je .Lf4bc1
	mov rax, qword ptr [rip + requested_item_data]
	vmovaps xmm1, xmmword ptr [rbp - 384]
	lea rdi, [rip + aWdReqHXKeyXX]
	vmovups xmm0, xmmword ptr [rax]
	xor eax, eax
	vmovups xmmword ptr [rip + requested_item_key], xmm0
	vmovups xmmword ptr [rip + requested_item_ped], xmm1
	mov esi, dword ptr [rip + requested_item_hash]
	mov rdx, qword ptr [rip + requested_item_key]
	mov ecx, dword ptr [rip + outfits_data_2e1528]
	call write_log_line
	and dword ptr [rip + outfits_int_2e1514], 0
	mov byte ptr [rip + is_model_change_locked], 1
	jmp .Lf4425
.Lf77a3:
	mov rdi, qword ptr [rip + preview_loading_item]
	test rdi, rdi
	je .Lf77c2
	mov r14d, ecx
	call is_asset_loaded
	mov ecx, r14d
	test eax, eax
	je .Lf2abb
.Lf77c2:
	lea rdi, [rip + preview_ped_handle]
	lea rsi, [rbp - 592]
	mov r13d, ecx
	call get_player_position
	test eax, eax
	je .Lf2a0c
	lea rdi, [rip + preview_ped_handle]
	call get_model_hash_by_handle
	mov qword ptr [rip + preview_ped_model_hash], rax
	test rax, rax
	je .Lf2a0c
	lea rdi, [rip + preview_ped_handle]
	call get_entity_from_handle
	test rax, rax
	je .Lf2a0c
	lea r15, [rbp - 1120]
	mov rdi, rax
	mov r14, rax
	mov rsi, r15
	call read_ped_head_values
	mov r15, qword ptr [r15]
	test eax, eax
	mov dword ptr [rbp - 64], eax
	setne al
	test r15, r15
	setne cl
	and cl, al
	cmp cl, 1
	jne .Lf2a0c
	mov rax, rbx
	mov qword ptr [rip + preview_shown_item], r15
	shr rax, 33
	je .Lf8298
	lea rax, [r12 - 3]
	cmp rax, 2
	jb .Lf7878
	lea rsi, [rip + preview_ped_handle]
	mov rdi, rbx
	call apply_ready_outfit_to_ped
	test eax, eax
	je .Lf2a0c
.Lf7878:
	lea rdi, [rip + preview_model_request]
	mov rsi, rbx
	jmp .Lf82d8
.Lf7887:
	mov r15, qword ptr [rip + target_ped_model_hash]
	test r15, r15
	jne .Lf78b2
	lea rdi, [rbp - 288]
	call get_model_hash_by_handle
	mov rcx, qword ptr [rip + local_player_slot_table]
	mov r15, qword ptr [rcx]
	cmp rax, r15
	jne .Lf78b2
	mov r15, qword ptr [rcx + 12]
.Lf78b2:
	vxorps xmm0, xmm0, xmm0
	lea r12, [rip + data_256c94]
	vmovups xmmword ptr [rip + new_player_ped_handle], xmm0
.Lf78c5:
	lea rdi, [rbp - 288]
	call get_model_hash_by_handle
	mov rdx, rax
	lea rdi, [rip + aBackToMyCharac]
	mov rsi, r12
	xor eax, eax
	call write_log_line
.Lf78e5:
	lea rdi, [rip + aModelReqDIdxDM]
	mov esi, ebx
	mov edx, r14d
	mov rcx, r15
	xor eax, eax
	call write_log_line
	mov rdi, r15
	call is_model_allowed
	test eax, eax
	je .Lf7918
.Lf7907:
	call cancel_model_change
	lea rdi, [rip + aModelUnavailab]
	jmp .Lf5f8a
.Lf7918:
	and ebx, -2
	cmp ebx, 2
	sete al
	cmp r14d, 2492
	setb cl
	and cl, al
	cmp cl, 1
	jne .Lf794a
	mov rax, qword ptr [rip + local_player_slot_table]
	imul rcx, r14, 12
	mov edi, dword ptr [rax + rcx + 8]
	call is_model_allowed
	test eax, eax
	jne .Lf7907
.Lf794a:
	test r15, r15
	je .Lf801a
	lea rdi, [rbp - 592]
	call get_model_hash_by_handle
	cmp r15, rax
	jne .Lf7976
.Lf7964:
	call cancel_model_change
	push 3
	pop rdi
	call play_ui_sound
	jmp .Lf7b29
.Lf7976:
	lea rdi, [rbp - 288]
	call get_model_hash_by_handle
	cmp r15, rax
	jne .Lf7fc0
	call cancel_model_change
	lea rdi, [rbp - 288]
	xor esi, esi
	call take_over_ped
	test eax, eax
	jne .Lf7b29
	jmp .Lf8172
.Lf79ab:
	mov sil, 1
	jmp .Lf20d6
.Lf79b3:
	mov edi, ebx
	call get_list_item_hash
	mov r14, rax
.Lf79bd:
	cmp r14, qword ptr [rip + listed_ped_model_hash]
	jne .Lf7fab
.Lf79ca:
	xor ebx, ebx
.Lf79cc:
	cmp rbx, qword ptr [rip + model_change_target_hash]
	je .Lf7a9d
	cmp dword ptr [rip + model_change_result], 1
	jne .Lf7a82
	cmp dword ptr [rip + model_change_stage], 0
	jne .Lf7a82
	cmp qword ptr [rip + old_player_ped_to_delete], 0
	jne .Lf7a82
	cmp qword ptr [rip + preloaded_model_request], 0
	je .Lf7a82
	push 2
	pop rdi
	vzeroupper
	call drop_preloaded_model
	push 80
	pop rax
	lea rcx, [rip + preloaded_model_list]
.Lf7a20:
	test rax, rax
	je .Lf7a40
	mov rdx, qword ptr [rax + rcx - 8]
	mov qword ptr [rax + rcx + 32], rdx
	vmovups ymm0, ymmword ptr [rax + rcx - 40]
	vmovups ymmword ptr [rax + rcx], ymm0
	add rax, -40
	jmp .Lf7a20
.Lf7a40:
	vmovups xmm0, xmmword ptr [rip + new_model_request]
	mov rax, qword ptr [rip + requested_model_hash]
	vmovaps xmmword ptr [rip + preloaded_model_list], xmm0
	vmovups xmm0, xmmword ptr [rip + preloaded_model_request]
	vmovaps xmmword ptr [rip + outfits_block_2de8e0], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rip + outfits_long_2de8f0], rax
	vmovups xmmword ptr [rip + new_model_request], xmm0
	vmovups xmmword ptr [rip + preloaded_model_request], xmm0
.Lf7a82:
	vzeroupper
	call cancel_model_change
	mov qword ptr [rip + model_change_target_hash], rbx
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + model_change_started_frame], eax
.Lf7a9d:
	test rbx, rbx
	je .Lf7b29
	cmp dword ptr [rip + model_change_result], 0
	jne .Lf7b29
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + model_change_started_frame]
	xor ecx, ecx
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne cl
	lea ecx, [rcx + rcx + 2]
	cmp eax, ecx
	jb .Lf7b29
	cmp qword ptr [rip + requested_model_hash], 0
	je .Lf7af8
.Lf7ad9:
	lea rdi, [rbp - 1120]
	vzeroupper
	call wait_for_model_and_outfit
	test eax, eax
	je .Lf7b29
	mov dword ptr [rip + model_change_result], 1
	jmp .Lf7b29
.Lf7af8:
	mov rdi, rbx
	vzeroupper
	call is_valid_ped_model
	test eax, eax
	je .Lf7b22
	mov qword ptr [rip + requested_model_hash], rbx
	cmp qword ptr [rip + preloaded_model_request], 0
	jne .Lf7ad9
	mov rdi, rbx
	call take_preloaded_model
	jmp .Lf7ad9
.Lf7b22:
	or dword ptr [rip + model_change_result], -1
.Lf7b29:
	add rsp, 1160
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Lf7b3e:
	mov rcx, qword ptr [rip + requested_item_data]
	mov r8, qword ptr [rbp - 352]
	mov rbx, qword ptr [rbp - 112]
	xor r14d, r14d
	mov rax, qword ptr [rcx + 80]
	mov ecx, dword ptr [rcx + 76]
.Lf7b5a:
	test rax, rax
	je .Lf7b83
	cmp ecx, 255
	ja .Lf7b83
	cmp r14, rcx
	jae .Lf7b83
	cmp r14, 64
	jae .Lf7b83
	mov rdx, qword ptr [rax + 8*r14]
	mov qword ptr [rbp + 8*r14 - 1120], rdx
	inc r14
	jmp .Lf7b5a
.Lf7b83:
	mov esi, dword ptr [rbp - 360]
	mov edi, dword ptr [rip + requested_item_hash]
	test r8d, r8d
	mov edx, 1155669136
	cmovne rdx, r8
	mov qword ptr [rbp - 48], rsi
	call are_model_components_ready
	mov ecx, eax
	mov qword ptr [rbp - 336], rcx
	test eax, eax
	jne .Lf7bc0
	lea rdi, [rip + aTheGameRefused_5]
	call translate_text
	mov rbx, rax
.Lf7bc0:
	mov rax, qword ptr [rip + requested_item_data]
	xor r15d, r15d
	mov qword ptr [rbp - 112], rbx
	mov r13, qword ptr [rax + 80]
.Lf7bd2:
	cmp r14, r15
	je .Lf76b2
	test r13, r13
	je .Lf7c28
	mov rax, qword ptr [rip + requested_item_data]
	mov sil, 1
	xor ecx, ecx
	xor edx, edx
	mov eax, dword ptr [rax + 76]
.Lf7bf1:
	cmp eax, 255
	ja .Lf7c22
	cmp rdx, rax
	jae .Lf7c22
	test sil, 1
	je .Lf7c22
	mov esi, ecx
	and esi, -2
	mov esi, dword ptr [r13 + 4*rsi]
	cmp esi, dword ptr [rbp + 8*r15 - 1120]
	setne sil
	inc rdx
	add rcx, 2
	jmp .Lf7bf1
.Lf7c22:
	test sil, 1
	je .Lf7c63
.Lf7c28:
	mov ebx, dword ptr [rbp + 8*r15 - 1120]
	mov edi, ebx
	call get_item_category_hash
	mov edi, ebx
	mov r12d, eax
	call get_item_category_hash
	mov edi, eax
	call get_category_layer_value
	mov rsi, qword ptr [rbp - 48]
	mov r8d, eax
	lea rdi, [rip + aWdAddXDroppedX]
	mov rdx, rbx
	mov rcx, r12
	xor eax, eax
	call write_log_line
.Lf7c63:
	inc r15
	jmp .Lf7bd2
.Lf7c6b:
	mov ecx, r14d
	mov r8d, r8d
	lea r9, [rip + data_26bca0]
	imul rcx, rcx, 96
	imul r8, r8, 12
	add r9, rcx
	mov ecx, edi
	add r8, r9
	movzx r15d, word ptr [r8 + 2*rcx]
.Lf7c8d:
	lea ecx, [r15 - 1]
	cmp ecx, 1394
	setb cl
	and cl, r12b
	cmp cl, 1
	jne .Lf7ccd
	xor edi, edi
	cmp r15d, 546
	mov dl, sil
	mov esi, r15d
	setae dil
	shl rdx, 32
	xor ecx, ecx
	or rsi, rdx
	add rsi, rax
	cmp r14d, edi
	sete dl
	cmove rcx, rsi
	jmp .Lf7cd1
.Lf7ccd:
	xor edx, edx
.Lf7ccf:
	xor ecx, ecx
.Lf7cd1:
	test rcx, rcx
	sete sil
	cmp dword ptr [rbp - 64], 158
	sete dil
	and dil, r12b
	and dil, sil
	cmp dil, 1
	jne .Lf7d2b
	cmp dword ptr [rip + is_model_changer_camera_on], 0
	je .Lf7d34
	mov ecx, dword ptr [rip + selected_menu_row]
	test r14d, r14d
	mov esi, 545
	mov edi, 849
	cmove edi, esi
	cmp ecx, edi
	jae .Lf7d34
	test r14d, r14d
	push 1
	pop rsi
	mov ecx, 546
	cmove ecx, esi
	add ecx, dword ptr [rip + selected_menu_row]
	or rcx, rax
	jmp .Lf7d30
.Lf7d2b:
	test rcx, rcx
	je .Lf7d34
.Lf7d30:
	xor eax, eax
	jmp .Lf7d40
.Lf7d34:
	and qword ptr [rip + queued_preview_item], 0
	mov al, 1
	xor ecx, ecx
.Lf7d40:
	mov rsi, qword ptr [rip + preview_item_pair]
	test dl, dl
	je .Lf7d82
	cmp rsi, rcx
	jne .Lf7db3
	cmp dword ptr [rip + outfits_int_2de9b4], 0
	je .Lf7db3
	mov qword ptr [rip + outfits_data_2de980], rcx
	and dword ptr [rip + outfits_int_2de9b4], 0
	mov eax, dword ptr [rip + preview_stage]
	cmp eax, 2
	jne .Lf7e04
	mov dword ptr [rip + preview_stage], 3
	jmp .Lf7dfe
.Lf7d82:
	mov rdi, qword ptr [rip + queued_preview_item]
	cmp rsi, rcx
	sete r8b
	or r8b, al
	cmp rcx, rdi
	sete r9b
	or r9b, r8b
	je .Lf7db3
	cmp rsi, rcx
	je .Lf7e04
	xor ecx, ecx
	test al, al
	cmovne rdi, rcx
	call queue_next_preview
	jmp .Lf7e04
.Lf7db3:
	mov rax, rcx
	test dl, dl
	jne .Lf7dc1
	mov rax, qword ptr [rip + outfits_data_2de980]
.Lf7dc1:
	mov qword ptr [rip + outfits_data_2de980], rax
	xor edx, edx
	cmp rcx, rax
	mov rax, qword ptr [rbp - 112]
	mov qword ptr [rip + preview_item_pair], rcx
	setne dl
	mov dword ptr [rip + outfits_int_2de9b4], edx
	mov qword ptr [rip + preview_applied_ped], rax
	mov eax, dword ptr [rip + preview_variant_setting]
	mov dword ptr [rip + preview_built_variant], eax
	mov dword ptr [rip + preview_stage], 1
.Lf7dfe:
	inc dword ptr [rip + game_native_call_count]
.Lf7e04:
	cmp r15d, -2
	jne .Lf7e4c
	mov eax, dword ptr [rip + preview_stage]
	cmp eax, 2
	jne .Lf7e4c
	cmp dword ptr [rip + data_2d152c], 0
	je .Lf7e4c
	cmp dword ptr [rip + data_2d1530], 0
	jne .Lf7e4c
	mov rax, qword ptr [rip + preview_item_pair]
	mov qword ptr [rip + outfits_data_2de980], rax
	and dword ptr [rip + outfits_int_2de9b4], 0
	mov dword ptr [rip + preview_stage], 3
	inc dword ptr [rip + game_native_call_count]
.Lf7e4c:
	mov rax, qword ptr [rip + outfits_data_2de980]
	movabs rdx, -4294967296
	mov rcx, rax
	and rcx, rdx
	xor edx, edx
	cmp rcx, rbx
	sete dl
	mov dword ptr [rip + has_preview_variants], edx
	cmp dword ptr [rbp - 64], 19
	jne .Lf7ea0
	cmp dword ptr [rip + dress_target_mode], 0
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Lf7ea0
	mov ecx, dword ptr [rip + preview_built_variant]
	cmp ecx, dword ptr [rip + preview_variant_setting]
	jne .Lf7f7c
.Lf7ea0:
	test r12b, r12b
	je .Lf7eb5
.Lf7ea5:
	mov eax, dword ptr [rip + preview_built_variant]
	cmp eax, dword ptr [rip + preview_variant_setting]
	jne .Lf7ec9
	jmp .Lf7ece
.Lf7eb5:
	mov ecx, dword ptr [rip + preview_stage]
	cmp ecx, 3
	je .Lf7ea5
	cmp qword ptr [rip + preview_item_pair], rax
	je .Lf7ea5
.Lf7ec9:
	call reset_preview_state
.Lf7ece:
	mov rbx, qword ptr [rip + preview_item_pair]
	test rbx, rbx
	je .Lf265f
	cmp dword ptr [rip + data_2d152c], 0
	mov r14, qword ptr [rip + outfits_data_2de980]
	setne cl
	cmp dword ptr [rip + data_2d1530], 0
	sete al
.Lf7ef9:
	cmp rbx, r14
	jne .Lf2667
	test cl, cl
	je .Lf2667
	test al, al
	je .Lf2667
	cmp dword ptr [rip + is_model_changer_camera_on], 0
	je .Lf7f74
	mov eax, dword ptr [rip + preview_stage]
	cmp eax, 3
	je .Lf7f33
	mov rax, qword ptr [rip + preview_request]
	shr rax, 32
	jne .Lf7f74
.Lf7f33:
	call get_highlighted_model
	mov rbx, rax
	cmp rax, qword ptr [rip + outfits_long_2d14e8]
	je .Lf7f4e
	and qword ptr [rip + outfits_long_2d14e8], 0
	xor eax, eax
.Lf7f4e:
	lea rcx, [rbx - 1]
	mov edx, 4294967294
	cmp rcx, rdx
	seta cl
	test rax, rax
	setne al
	or al, cl
	jne .Lf7f74
	mov edi, ebx
	call is_model_available
	test eax, eax
	cmove r14, rbx
.Lf7f74:
	mov rbx, r14
	jmp .Lf2667
.Lf7f7c:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rip + previewed_item_key], rax
	vmovups xmmword ptr [rip + preview_item_pair], xmm0
	and dword ptr [rip + outfits_int_2de9b4], 0
	mov dword ptr [rip + preview_stage], 0
	inc dword ptr [rip + game_native_call_count]
	jmp .Lf7ece
.Lf7fab:
	mov rdi, r14
	call is_model_allowed
	xor ebx, ebx
	test eax, eax
	cmove rbx, r14
	jmp .Lf79cc
.Lf7fc0:
	lea rdi, [rip + new_player_ped_handle]
	call get_model_hash_by_handle
	cmp r15, rax
	jne .Lf801a
	lea rdi, [rip + new_player_ped_handle]
	call get_entity_from_handle
	test rax, rax
	je .Lf801a
	call cancel_model_change
	vmovups xmm0, xmmword ptr [rip + new_player_ped_handle]
	lea rdi, [rbp - 336]
	xor esi, esi
	vmovaps xmmword ptr [rdi], xmm0
	call take_over_ped
	test eax, eax
	je .Lf8172
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + new_player_ped_handle], xmm0
	jmp .Lf7b29
.Lf801a:
	mov rdi, r15
	call is_valid_ped_model
	test eax, eax
	je .Lf8063
	cmp r15, qword ptr [rip + requested_model_hash]
	je .Lf8034
	call cancel_model_change
.Lf8034:
	cmp qword ptr [rip + preloaded_model_request], 0
	jne .Lf8046
	mov rdi, r15
	call take_preloaded_model
.Lf8046:
	mov qword ptr [rip + requested_model_hash], r15
	mov dword ptr [rip + model_change_stage], 1
	and dword ptr [rip + model_change_wait_state], 0
	jmp .Lf603e
.Lf8063:
	call cancel_model_change
	lea rdi, [rip + aNotAValidPedMo]
	jmp .Lf5f8a
.Lf8074:
	mov rdi, rbx
	call remove_entity_from_world
	jmp .Lf6c64
.Lf8081:
	cmp dword ptr [rip + data_2d16b4], 0
	mov dword ptr [rbp - 48], 0
	setne dl
.Lf8092:
	xor ebx, ebx
	jmp .Lf20d9
.Lf8099:
	and qword ptr [rbp - 592], 0
	cmp r13, 1
	ja .Lf81bc
	lea rsi, [rip + outfits_data_2d156c]
	lea rdx, [rbp - 592]
	mov rdi, rbx
	call resolve_item_from_data
	test eax, eax
	js .Lf70e6
	je .Lf291b
	mov rcx, qword ptr [rbp - 592]
	jmp .Lf8282
.Lf80db:
	push 4
	pop rcx
	lea rax, [rip + data_222860]
	xor r15d, r15d
.Lf80e8:
	lea rdx, [rcx + 24]
	cmp rdx, 268
	je .Lf817e
	cmp dword ptr [rcx + rax], r13d
	mov rcx, rdx
	jne .Lf80e8
	jmp .Lf7555
.Lf8107:
	lea rsi, [rbp - 1120]
	mov qword ptr [rsi], r12
	mov qword ptr [rsi + 8], r15
	mov qword ptr [rsi + 16], r14
	lea r14, [rbp - 592]
	and qword ptr [r14], 0
	push 3
	pop rdx
	mov edi, NATIVE_COPY_OUTFIT_COLLECTION_TO_PERSCHAR_OUTFIT
	mov rcx, r14
	call call_native_guarded
	mov r14, qword ptr [r14]
	and r14d, 1
.Lf813b:
	lea rsi, [rbp - 1120]
	mov qword ptr [rsi], r15
	push 1
	pop rdx
	lea rcx, [rbp - 592]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	call call_native_guarded
	lea rdi, [rip + aOutfitClothesC]
	mov rsi, rbx
	mov rdx, r14
	xor eax, eax
	call write_log_line
	jmp .Lf53b4
.Lf8172:
	lea rdi, [rip + aTheGameRefused_6]
	jmp .Lf5f8a
.Lf817e:
	cmp r13d, 1412956220
	sete al
	xor r15d, r15d
	or al, bl
	test al, 1
	jne .Lf7555
	lea rdi, [rip + aThisPartCannot]
	call translate_text
	mov rdi, rax
	mov r15, rax
	call set_game_text_translated
	and qword ptr [rbp - 336], 0
	xor r12d, r12d
	jmp .Lf7555
.Lf81bc:
	lea rsi, [rbp - 592]
	mov edi, ebx
	xor edx, edx
	call get_outfit_data_record
	test eax, eax
	js .Lf70e6
	mov rax, qword ptr [rbp - 592]
	test rax, rax
	je .Lf8280
	mov qword ptr [rbp - 80], rax
	mov rdi, qword ptr [rbp - 80]
	shr rdi, 32
	call is_model_allowed
	test eax, eax
	jne .Lf291b
	push 1
	pop rsi
	mov rdi, qword ptr [rbp - 80]
	call request_model_asset
	mov rcx, qword ptr [rbp - 80]
	test eax, eax
	je .Lf291b
	jmp .Lf8282
.Lf8217:
	lea rdi, [rbp - 224]
	call is_appearance_asset_ready
.Lf8223:
	test eax, eax
	je .Lf2abb
	mov rsi, qword ptr [rbp - 224]
	mov edx, dword ptr [rbp - 216]
	mov rdi, r14
	call forward_game_yes_no_check
	test eax, eax
	je .Lf2a0c
	mov edx, dword ptr [rip + menu_frame_counter]
	sub edx, dword ptr [rip + preview_started_frame]
	lea rdi, [rip + aWdTryXOnDFrame]
	mov rsi, rbx
	xor eax, eax
	call write_log_line
	mov dword ptr [rip + data_2d152c], 1
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + preview_started_frame], eax
	jmp .Lf2abb
.Lf8280:
	xor ecx, ecx
.Lf8282:
	mov qword ptr [rip + outfits_data_2d1548], rcx
	mov dword ptr [rip + data_2d1578], 1
	jmp .Lf69e8
.Lf8298:
	cmp dword ptr [rbp - 80], 0
	je .Lf82e7
	mov rsi, qword ptr [rip + worn_item_buffer]
	lea rdi, [rip + preview_ped_handle]
	mov qword ptr [rbp - 48], rsi
	call read_worn_items
	push 4
	pop rdx
	mov rdi, qword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 80]
	mov esi, eax
	call do_outfit_items_match
	test eax, eax
	jne .Lf2a0c
	mov esi, dword ptr [rbp - 80]
	lea rdi, [rip + preview_model_request]
.Lf82d8:
	call build_model_change_outfit
	test eax, eax
	je .Lf2a0c
	jmp .Lf82f4
.Lf82e7:
	cmp qword ptr [rip + preview_model_request], r15
	je .Lf2a0c
.Lf82f4:
	cmp dword ptr [rbp - 64], 1
	jne .Lf8323
	lea rdi, [rbp - 1120]
	call is_appearance_asset_ready
	test eax, eax
	je .Lf8323
	mov edx, dword ptr [rbp - 1112]
	lea rdi, [rip + preview_asset_request]
	mov rsi, r15
	call request_asset_into_record
	test eax, eax
	jne .Lf8339
.Lf8323:
	lea rdi, [rip + preview_asset_request]
	xor esi, esi
	call build_model_change_outfit
	test eax, eax
	je .Lf2a0c
.Lf8339:
	lea rax, [r12 - 3]
	cmp rax, 1
	jbe .Lf2abb
	cmp r13d, 10
	jae .Lf8356
.Lf834e:
	mov ecx, r13d
	jmp .Lf2f6d
.Lf8356:
	lea rdi, [rip + preview_ped_handle]
	call get_entity_from_handle
	cmp rax, r14
	jne .Lf2a0c
	lea rdi, [rip + preview_ped_handle]
	call get_model_hash_by_handle
	cmp rax, qword ptr [rip + preview_ped_model_hash]
	jne .Lf2a0c
	lea rsi, [rbp - 1120]
	mov rdi, r14
	call read_ped_head_values
	test eax, eax
	je .Lf2a0c
	mov r15, qword ptr [rbp - 1120]
	jmp .Lf834e
	.size update_model_and_outfit_changer, . - update_model_and_outfit_changer
.endif

// Checks that a hash is an allowed ped model.
.ifndef FROM_C_is_valid_ped_model
	.section .text.is_valid_ped_model,"ax",@progbits
	.globl is_valid_ped_model
	.type is_valid_ped_model,@function
is_valid_ped_model:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .Lf8e5b
	mov rbx, rdi
	call is_model_allowed
	test eax, eax
	je .Lf8e64
.Lf8e5b:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lf8e64:
	mov edi, NATIVE_IS_MODEL_VALID
	mov rsi, rbx
	call call_native_one_argument
	test eax, eax
	je .Lf8e5b
	mov edi, NATIVE_IS_MODEL_A_PED
	mov rsi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp call_native_one_argument
	.size is_valid_ped_model, . - is_valid_ped_model
.endif

// Takes a model out of the three preloaded slots.
.ifndef FROM_C_take_preloaded_model
	.section .text.take_preloaded_model,"ax",@progbits
	.globl take_preloaded_model
	.type take_preloaded_model,@function
take_preloaded_model:
	lea rax, [rip + preloaded_model_list]
	xor ecx, ecx
.Lf8e91:
	cmp rcx, 3
	je .Lf8ef1
	test rdi, rdi
	je .Lf8ea2
	cmp qword ptr [rax + 32], rdi
	je .Lf8eab
.Lf8ea2:
	inc rcx
	add rax, 40
	jmp .Lf8e91
.Lf8eab:
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmm1, xmmword ptr [rax + 16]
	vmovups xmmword ptr [rip + new_model_request], xmm0
	vmovups xmmword ptr [rip + preloaded_model_request], xmm1
.Lf8ec4:
	cmp rcx, 1
	ja .Lf8ee4
	mov rdx, qword ptr [rax + 72]
	inc rcx
	mov qword ptr [rax + 32], rdx
	vmovups ymm0, ymmword ptr [rax + 40]
	vmovups ymmword ptr [rax], ymm0
	add rax, 40
	jmp .Lf8ec4
.Lf8ee4:
	and qword ptr [rax + 32], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rax], ymm0
.Lf8ef1:
	vzeroupper
	ret
	.size take_preloaded_model, . - take_preloaded_model
.endif

// Waits for a chosen model and its outfit to load, with a timeout.
.ifndef FROM_C_wait_for_model_and_outfit
	.section .text.wait_for_model_and_outfit,"ax",@progbits
	.globl wait_for_model_and_outfit
	.type wait_for_model_and_outfit,@function
wait_for_model_and_outfit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rsi, qword ptr [rip + requested_model_hash]
	mov rbx, rdi
	mov edi, NATIVE_HAS_MODEL_LOADED
	call call_native_one_argument
	cmp qword ptr [rip + preloaded_model_request], 0
	mov r14d, eax
	je .Lf8f59
.Lf8f25:
	test r14d, r14d
	je .Lf8fd3
	vmovups xmm0, xmmword ptr [rip + preloaded_model_request]
	lea rsi, [rip + outfits_data_2d1594]
	mov rdi, rbx
	vmovups xmmword ptr [rbx], xmm0
	call wait_for_asset_variant
	test eax, eax
	je .Lf900c
	push 1
	pop rbx
	jmp .Lf90a8
.Lf8f59:
	mov eax, dword ptr [rip + model_change_wait_state]
	test r14d, r14d
	sete cl
	test eax, eax
	setne dl
	test cl, dl
	jne .Lf8fd9
	mov rdi, qword ptr [rip + requested_model_hash]
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 48], xmm0
	call find_item_table_index
	test eax, eax
	je .Lf9046
	mov rdi, qword ptr [rip + requested_model_hash]
	mov eax, GAME_CODE_2EC0430
	xor esi, esi
	call rax
	mov ecx, edx
	mov r12, rax
	mov r15d, edx
	mov qword ptr [rbp - 48], rax
	and ecx, 15
	cmp ecx, 4
	jne .Lf904c
	mov rdi, r12
	shr rdi, 32
	call is_model_allowed
	test eax, eax
	je .Lf904c
	lea rdi, [rip + aModelUnavailab]
	jmp .Lf9099
.Lf8fd3:
	mov eax, dword ptr [rip + model_change_wait_state]
.Lf8fd9:
	inc eax
	mov dword ptr [rip + model_change_wait_state], eax
	cmp eax, 301
	jb .Lf8ff4
	lea rdi, [rip + aTheModelDidNot_0]
	jmp .Lf9099
.Lf8ff4:
	mov rsi, qword ptr [rip + requested_model_hash]
	lea rdi, [rip + new_model_request]
	call request_model_with_refcount
	jmp .Lf90a6
.Lf900c:
	mov eax, dword ptr [rip + model_change_wait_state]
	xor ebx, ebx
	inc eax
	mov dword ptr [rip + model_change_wait_state], eax
	cmp eax, 301
	jb .Lf90a8
	cmp dword ptr [rip + outfits_data_2d1594], 0
	jne .Lf90a8
	lea rdi, [rip + aTheOutfitDidNo_1]
	call translate_text
	mov rdi, rax
	call abort_model_change
	jmp .Lf90a8
.Lf9046:
	xor r15d, r15d
	xor r12d, r12d
.Lf904c:
	and r15d, 4278255615
	or r15d, 983040
	mov dword ptr [rbp - 40], r15d
	test r12d, r12d
	je .Lf9089
	lea rdi, [rbp - 48]
	call start_asset_request
	test eax, eax
	je .Lf9089
	vmovaps xmm0, xmmword ptr [rbp - 48]
	vmovups xmmword ptr [rip + preloaded_model_request], xmm0
	and dword ptr [rip + model_change_wait_state], 0
	jmp .Lf8f25
.Lf9089:
	test r14d, r14d
	je .Lf8f25
	lea rdi, [rip + aThisModelHasNo]
.Lf9099:
	call translate_text
	mov rdi, rax
	call abort_model_change
.Lf90a6:
	xor ebx, ebx
.Lf90a8:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size wait_for_model_and_outfit, . - wait_for_model_and_outfit
.endif

// Refuses a model switch that is not possible now.
.ifndef FROM_C_can_switch_player_model
	.section .text.can_switch_player_model,"ax",@progbits
	.globl can_switch_player_model
	.type can_switch_player_model,@function
can_switch_player_model:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	lea rsi, [rip + player_saved_position]
	lea rdi, [rbp - 16]
	call get_player_position
	lea rdi, [rip + aTheGameRefused_6]
	test eax, eax
	je .Lf910d
	mov rax, qword ptr [rbp - 16]
	cmp rax, qword ptr [rip + target_player_ped_handle]
	jne .Lf910d
	mov rax, qword ptr [rbp - 8]
	cmp rax, qword ptr [rip + outfits_data_2d1620]
	jne .Lf910d
	lea rdi, [rbp - 16]
	lea rsi, [rbp - 32]
	call get_ped_vehicle
	test rax, rax
	je .Lf9122
	lea rdi, [rip + aGetOutOfTheVeh]
.Lf910d:
	call translate_text
	mov rdi, rax
	call abort_model_change
	xor eax, eax
.Lf911c:
	add rsp, 32
	pop rbp
	ret
.Lf9122:
	push 1
	pop rax
	jmp .Lf911c
	.size can_switch_player_model, . - can_switch_player_model
.endif

// Returns the index stored for a hash in an item table.
.ifndef FROM_C_find_item_table_index
	.section .text.find_item_table_index,"ax",@progbits
	.globl find_item_table_index
	.type find_item_table_index,@function
find_item_table_index:
	mov ecx, dword ptr [GAME_E961804]
	test rcx, rcx
	je .Lf91af
	mov rax, rdi
	xor edx, edx
	div rcx
	imul r9, rdx, 88
	mov r8, qword ptr [r9 + GAME_E961810]
	mov rsi, qword ptr [r9 + GAME_E961820]
	xor eax, eax
	test r8, r8
	setne cl
	test rsi, rsi
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Lf91b1
	mov ecx, dword ptr [r9 + GAME_E96182C]
	mov rdx, qword ptr [r9 + GAME_E961830]
	mov r9d, dword ptr [r9 + GAME_E96180C]
	xor eax, eax
	xor r10d, r10d
.Lf917c:
	cmp r9, r10
	je .Lf91b1
	lea r11, [r10 + 1]
	cmp qword ptr [r8 + 8*r10], rdi
	mov r10, r11
	jne .Lf917c
	mov esi, dword ptr [rsi + 4*r11 - 4]
	test rdx, rdx
	je .Lf91b2
	xor eax, eax
.Lf919a:
	cmp rcx, rax
	je .Lf91b2
	mov edi, dword ptr [rdx + 4*rax]
	inc rax
	xor edi, esi
	test edi, 4194303
	jne .Lf919a
.Lf91af:
	xor eax, eax
.Lf91b1:
	ret
.Lf91b2:
	mov ecx, 4194303
	xor eax, eax
	and esi, ecx
	cmp esi, ecx
	cmovne eax, esi
	ret
	.size find_item_table_index, . - find_item_table_index
.endif

// Cancels a model change and shows why.
.ifndef FROM_C_abort_model_change
	.section .text.abort_model_change,"ax",@progbits
	.globl abort_model_change
	.type abort_model_change,@function
abort_model_change:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, qword ptr [rip + requested_model_hash]
	mov r15d, dword ptr [rip + model_change_stage]
	mov rbx, rdi
	call cancel_model_change
	or dword ptr [rip + model_change_result], -1
	mov qword ptr [rip + model_change_target_hash], r14
	test r15d, r15d
	je .Lf937c
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp show_refusal_message
.Lf937c:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size abort_model_change, . - abort_model_change
.endif

// Writes a saved value back into its record.
.ifndef FROM_C_restore_saved_entry
	.section .text.restore_saved_entry,"ax",@progbits
	.globl restore_saved_entry
	.type restore_saved_entry,@function
restore_saved_entry:
	test esi, esi
	je .Lf9437
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdx
	call find_keyed_record
	test rax, rax
	je .Lf942d
	mov rcx, qword ptr [rbx + 24]
	mov qword ptr [rax + 16], rcx
	vmovups xmm0, xmmword ptr [rbx + 8]
	vmovups xmmword ptr [rax], xmm0
.Lf942d:
	and qword ptr [rbx], 0
	add rsp, 8
	pop rbx
	pop rbp
.Lf9437:
	ret
	.size restore_saved_entry, . - restore_saved_entry
.endif

// Returns the model of the highlighted row in the model lists.
.ifndef FROM_C_get_highlighted_model
	.section .text.get_highlighted_model,"ax",@progbits
	.globl get_highlighted_model
	.type get_highlighted_model,@function
get_highlighted_model:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + menu_page_number]
	mov edi, dword ptr [rip + selected_menu_row]
	cmp dword ptr [rip + is_menu_open], 0
	je .Lf975b
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .Lf975b
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .Lf975b
	cmp dword ptr [rip + is_game_input_blocked], 0
	setne cl
	test edi, edi
	sets dl
	or dl, cl
	jne .Lf975b
	mov ecx, dword ptr [rip + model_list_kind]
	mov edx, eax
	xor edx, 20
	mov esi, ecx
	xor esi, 3
	or esi, edx
	jne .Lf975f
	cmp dword ptr [rip + dress_target_mode], 0
	je .Lf97bc
.Lf975b:
	xor eax, eax
.Lf975d:
	pop rbp
	ret
.Lf975f:
	cmp eax, 20
	jne .Lf978b
	xor eax, eax
	test ecx, ecx
	jne .Lf975d
	mov rcx, qword ptr [rip + model_group_entries]
	test rcx, rcx
	je .Lf975d
	cmp edi, dword ptr [rip + model_group_entry_count]
	jge .Lf975d
	shl edi, 5
	mov eax, dword ptr [rcx + rdi]
	bts rax, 32
	jmp .Lf975d
.Lf978b:
	mov ecx, dword ptr [rip + dress_target_mode]
	cmp eax, 120
	jne .Lf97c2
	test ecx, ecx
	lea ecx, [rdi - 1]
	sete al
	cmp ecx, 10
	setb cl
	and cl, al
	cmp cl, 1
	jne .Lf975b
	imul rax, rdi, 24
	lea rcx, [rip + data_222860]
	mov eax, dword ptr [rax + rcx - 24]
	jmp .Lf975d
.Lf97bc:
	pop rbp
	jmp get_highlighted_preset_hash
.Lf97c2:
	test ecx, ecx
	jne .Lf975b
	call map_row_to_model_index
	test eax, eax
	js .Lf975b
	mov rcx, qword ptr [rip + model_entry_table]
	mov eax, eax
	mov eax, dword ptr [rcx + 8*rax]
	jmp .Lf975d
	.size get_highlighted_model, . - get_highlighted_model
.endif

// Checks that a model or all of its group is in the loaded list.
.ifndef FROM_C_is_model_available
	.section .text.is_model_available,"ax",@progbits
	.globl is_model_available
	.type is_model_available,@function
is_model_available:
.Lf97dd:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, edi
	call find_model_group_record
	test rax, rax
	je .Lf981d
	mov cl, byte ptr [rax + 13]
	mov rbx, rax
	cmp cl, 2
	jb .Lf981d
	xor r14d, r14d
.Lf97ff:
	movzx eax, cl
	cmp r14, rax
	jae .Lf9858
	mov edi, dword ptr [rbx + 4*r14 + 16]
	call .Lf97dd
	mov cl, byte ptr [rbx + 13]
	test eax, eax
	je .Lf9858
	inc r14
	jmp .Lf97ff
.Lf981d:
	mov eax, dword ptr [rip + current_body_type]
	mov rcx, qword ptr [rip + long_2e10f8]
	mov edx, eax
	sar edx, 31
	andn eax, edx, eax
	mov edx, 256
	cmp eax, edx
	cmovl edx, eax
	xor eax, eax
	push 1
	pop rsi
	xor edi, edi
.Lf9845:
	cmp rdx, rdi
	je .Lf9863
	cmp dword ptr [rcx + 4*rdi], r14d
	lea rdi, [rdi + 1]
	jne .Lf9845
	mov eax, esi
	jmp .Lf9863
.Lf9858:
	movzx ecx, cl
	xor eax, eax
	cmp rcx, r14
	sete al
.Lf9863:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_model_available, . - is_model_available
.endif

// Unsure: rechecks the worn kits when the ped's appearance changes.
.ifndef FROM_C_check_worn_outfit_kits
	.section .text.check_worn_outfit_kits,"ax",@progbits
	.globl check_worn_outfit_kits
	.type check_worn_outfit_kits,@function
check_worn_outfit_kits:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 140]
	call get_player_position
	test eax, eax
	je .Lf98a4
	lea rdi, [rbp - 80]
	call get_entity_from_handle
	test rax, rax
	je .Lf98a4
	mov r14, qword ptr [rax + 32]
	mov rbx, rax
	jmp .Lf98a9
.Lf98a4:
	xor ebx, ebx
	xor r14d, r14d
.Lf98a9:
	cmp dword ptr [rip + data_2d152c], 0
	je .Lf98cb
.Lf98b2:
	mov rbx, qword ptr [rip + outfits_long_2e1108]
.Lf98b9:
	mov rax, rbx
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf98cb:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lf98b2
	lea rsi, [rbp - 96]
	mov rdi, rbx
	call read_ped_head_values
	test eax, eax
	je .Lf98b2
	mov rax, qword ptr [rbp - 96]
	cmp rax, qword ptr [rip + outfits_long_2e1100]
	je .Lf98b2
	mov ebx, dword ptr [r14 + 104]
	mov qword ptr [rip + outfits_long_2e1100], rax
	shr rax, 32
	cmp eax, ebx
	je .Lf9a72
	mov rdi, r14
	call get_protagonist_index
	test eax, eax
	jns .Lf9a72
	xor r12d, r12d
	cmp dword ptr [r14 + 612], 4138141302
	jne .Lf9a72
	and dword ptr [rbp - 52], 0
	lea r14, [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 48], 32
	mov rdi, r14
	vmovups ymmword ptr [rbp - 128], ymm0
	vzeroupper
	call select_outfit_base_slot
	mov rsi, qword ptr [rip + worn_item_buffer]
	mov rdi, r14
	call read_worn_items
	mov ecx, dword ptr [rip + active_outfit_base_slot]
	mov dword ptr [rbp - 44], eax
	lea rax, [rip + outfit_base_slots]
	imul rcx, rcx, 96
	cmp dword ptr [rcx + rax + 8], 0
	je .Lf999e
	add rcx, rax
	cmp qword ptr [rcx], rbx
	jne .Lf999b
	lea r13, [rbp - 52]
	mov edi, ebx
	mov rsi, r13
	call get_ready_outfit_list
	mov r12d, dword ptr [r13]
	mov r15, rax
	jmp .Lf99a1
.Lf999b:
	xor r12d, r12d
.Lf999e:
	xor r15d, r15d
.Lf99a1:
	mov rdi, r15
	call is_valid_pointer
	cmp r12d, 321
	mov r14d, r12d
	lea rsi, [rip + outfit_base_slots]
	setb r13b
	add r15, 4
	xor r12d, r12d
	and r13b, al
	xor eax, eax
.Lf99ca:
	cmp r12, r14
	setb cl
	test r13b, cl
	je .Lf9a0e
	mov edx, dword ptr [rip + active_outfit_base_slot]
	mov ecx, dword ptr [r15 - 4]
	imul rdx, rdx, 96
	cmp ecx, dword ptr [rdx + rsi + 16]
	jne .Lf9a05
	mov edi, dword ptr [r15]
	mov esi, dword ptr [rbp - 44]
	lea rdx, [rbp - 128]
	xor ecx, ecx
	lea r8, [rbp - 48]
	call has_items_without_slot
	lea rsi, [rip + outfit_base_slots]
.Lf9a05:
	inc r12
	add r15, 32
	jmp .Lf99ca
.Lf9a0e:
	test eax, eax
	je .Lf9a18
.Lf9a12:
	shl rbx, 32
	jmp .Lf9a74
.Lf9a18:
	mov ecx, dword ptr [rbp - 44]
	mov eax, ecx
	sar eax, 31
	andn r14d, eax, ecx
	push 8
	pop r15
	xor r12d, r12d
.Lf9a2c:
	cmp r14, r12
	je .Lf9a72
	mov eax, r12d
	shr eax, 5
	mov eax, dword ptr [rbp + 4*rax - 128]
	bt eax, r12d
	jb .Lf9a69
	mov rax, qword ptr [rip + worn_item_buffer]
	mov edi, dword ptr [rax + r15]
	call get_category_layer_value
	test eax, eax
	je .Lf9a69
	mov rax, qword ptr [rip + worn_item_buffer]
	mov edi, dword ptr [rax + r15]
	call get_item_slot_category
	test eax, eax
	je .Lf9a12
.Lf9a69:
	inc r12
	add r15, 16
	jmp .Lf9a2c
.Lf9a72:
	xor ebx, ebx
.Lf9a74:
	mov qword ptr [rip + outfits_long_2e1108], rbx
	jmp .Lf98b9
	.size check_worn_outfit_kits, . - check_worn_outfit_kits
.endif

// Sets the next item to preview.
.ifndef FROM_C_queue_next_preview
	.section .text.queue_next_preview,"ax",@progbits
	.globl queue_next_preview
	.type queue_next_preview,@function
queue_next_preview:
	cmp dword ptr [rip + outfits_int_2de9b4], 0
	je .Lf9b49
	mov qword ptr [rip + queued_preview_item], rdi
	mov rax, qword ptr [rip + outfits_data_2de980]
	test rax, rax
	je .Lf9b4c
	mov qword ptr [rip + preview_item_pair], rax
	and dword ptr [rip + outfits_int_2de9b4], 0
	mov dword ptr [rip + preview_stage], 1
	inc dword ptr [rip + game_native_call_count]
	push 1
	pop rax
	ret
.Lf9b49:
	xor eax, eax
	ret
.Lf9b4c:
	push rbp
	mov rbp, rsp
	call reset_preview_state
	push 1
	pop rax
	pop rbp
	ret
	.size queue_next_preview, . - queue_next_preview
.endif

// Unsure: forwards to one game function and returns yes or no.
.ifndef FROM_C_forward_game_yes_no_check
	.section .text.forward_game_yes_no_check,"ax",@progbits
	.globl forward_game_yes_no_check
	.type forward_game_yes_no_check,@function
forward_game_yes_no_check:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 120
	mov r15, rdi
	vxorps xmm0, xmm0, xmm0
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	mov ebx, edx
	mov r14, rsi
	vmovups ymmword ptr [rbp - 64], ymm0
	vzeroupper
	call rax
	vmovups ymm0, ymmword ptr [rbp - 64]
	vmovups ymmword ptr [rsp + 40], ymm0
	vmovups ymmword ptr [rsp + 8], ymm0
	and qword ptr [rsp], 0
	push 2
	pop rcx
	mov eax, GAME_CODE_1F5C5E0
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call rax
	movzx ebx, al
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	mov eax, ebx
	add rsp, 120
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size forward_game_yes_no_check, . - forward_game_yes_no_check
.endif

// Puts a model's ready outfit on a ped.
.ifndef FROM_C_apply_ready_outfit_to_ped
	.section .text.apply_ready_outfit_to_ped,"ax",@progbits
	.globl apply_ready_outfit_to_ped
	.type apply_ready_outfit_to_ped,@function
apply_ready_outfit_to_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 64], rdi
	mov rdi, rsi
	mov r14, rsi
	call get_entity_from_handle
	mov r12, rax
	xor ebx, ebx
	test rax, rax
	je .Lf9ea8
	mov r15, qword ptr [r12 + 32]
	jmp .Lf9eab
.Lf9ea8:
	xor r15d, r15d
.Lf9eab:
	and dword ptr [rbp - 56], 0
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	cmp r12, rax
	mov rdi, r15
	mov r13, rax
	mov dword ptr [rbp - 48], 0
	setne byte ptr [rbp - 41]
	call is_valid_pointer
	test eax, eax
	je .Lf9f17
	mov rdi, r12
	call is_ped_safe_to_use
	test eax, eax
	je .Lf9f17
	cmp dword ptr [r15 + 612], 4138141302
	jne .Lf9f17
	mov r15, qword ptr [rbp - 64]
	shr r15, 32
	mov rdi, r15
	call is_model_allowed
	test eax, eax
	jne .Lf9f17
	mov rdi, r14
	call get_ped_model_key
	mov rdi, rax
	call is_model_allowed
	test eax, eax
	je .Lf9f28
.Lf9f17:
	mov eax, ebx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf9f28:
	cmp r12, r13
	je .Lf9f8e
.Lf9f2d:
	lea r13, [rbp - 56]
	mov edi, r15d
	mov rsi, r13
	call get_ready_outfit_list
	mov ecx, dword ptr [r13]
	mov r12, rax
	mov dword ptr [rbp - 52], ecx
	cmp ecx, 320
	ja .Lf9f17
	mov cl, byte ptr [rbp - 41]
	mov r15, r12
	mov eax, dword ptr [rbp - 48]
	xor ebx, ebx
	xor r13d, r13d
	add r15, 4
	mov al, cl
	mov dword ptr [rbp - 48], eax
.Lf9f65:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Lf9f17
	cmp r13d, dword ptr [rbp - 52]
	jae .Lf9f17
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [r15 - 4], eax
	je .Lf9fa0
	inc r13d
	add r15, 32
	add r12, 32
	jmp .Lf9f65
.Lf9f8e:
	push 16
	pop rdi
	call take_button_press
	test eax, eax
	jne .Lf9f17
	jmp .Lf9f2d
.Lf9fa0:
	and dword ptr [rip + missing_required_item], 0
	lea r12, [rbp - 68]
	mov rdi, r14
	mov dword ptr [r12], 32
	call get_ped_model_key
	mov rcx, qword ptr [rip + ready_outfit_data]
	xor esi, esi
	mov rdx, r12
	xor ebx, ebx
	mov qword ptr [rcx + 2056], rax
	mov eax, dword ptr [rbp - 48]
	and qword ptr [rcx + 2040], 0
	mov dword ptr [rcx + 2048], eax
	mov edi, dword ptr [r15]
	call are_required_items_present
	test eax, eax
	je .Lf9f17
	mov rax, qword ptr [rip + ready_outfit_data]
	cmp dword ptr [rax + 2040], 0
	je .Lf9f17
	mov rdi, r14
	call apply_pending_ready_outfit
	mov ebx, eax
	jmp .Lf9f17
	.size apply_ready_outfit_to_ped, . - apply_ready_outfit_to_ped
.endif

// Prepares the appearance for a model about to be worn.
.ifndef FROM_C_build_model_change_outfit
	.section .text.build_model_change_outfit,"ax",@progbits
	.globl build_model_change_outfit
	.type build_model_change_outfit,@function
build_model_change_outfit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov r14, rdi
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + preview_ped_handle]
	mov r12, rsi
	vmovups ymmword ptr [rbp - 96], ymm0
	vzeroupper
	call capture_ped_appearance
	xor ebx, ebx
	test eax, eax
	js .Lfa34d
	mov rcx, r14
	mov r14d, dword ptr [rip + captured_outfit_header]
	mov r13d, eax
	mov r15d, r12d
	mov qword ptr [rbp - 48], rcx
	mov dword ptr [rcx + 16], r14d
	mov dword ptr [rcx + 20], 1
	cmp dword ptr [rip + data_2d152c], 0
	je .Lfa169
	mov rax, qword ptr [rip + ped_appearance_data]
	xor ebx, ebx
	and dword ptr [rax + 76], 0
	mov rdx, qword ptr [rip + outfit_kit_count_pointer]
.Lfa090:
	movsxd rcx, dword ptr [rdx]
	cmp rbx, rcx
	jge .Lfa0ce
	mov esi, dword ptr [rdx + 8*rbx + 8]
	mov eax, esi
	and eax, 4294966272
	cmp eax, 4042326016
	je .Lfa0c9
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov edx, dword ptr [rdx + 8*rbx + 12]
	call append_item_to_list
	test eax, eax
	je .Lfa34b
	mov rdx, qword ptr [rip + outfit_kit_count_pointer]
.Lfa0c9:
	inc rbx
	jmp .Lfa090
.Lfa0ce:
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov esi, dword ptr [rip + captured_outfit_header]
	add rdx, 8
	call restore_outfit_tag_maps
	mov rsi, qword ptr [rip + outfit_kit_count_pointer]
	mov rdi, qword ptr [rip + outfit_work_buffer]
	movsxd r13, dword ptr [rsi]
	add rsi, 8
	mov rdx, r13
	shl rdx, 3
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x31,0x5f,0xf0,0xff
.else
	.byte 0x67,0xe8,0x0c,0x5d,0xf0,0xff
.endif
	mov rax, qword ptr [rip + outfits_data_2de980]
	mov rdx, r12
	mov ebx, 0
	test rax, rax
	sete cl
	shr rdx, 32
	setne dl
	or dl, cl
	jne .Lfa204
	shr rax, 32
	xor esi, esi
	lea rdi, [rip + preview_outfit_data]
	cmp eax, 4
	sete sil
	call strip_face_kits
	test eax, eax
	je .Lfa34b
	mov rax, qword ptr [rip + ped_appearance_data]
	mov rdi, qword ptr [rip + outfit_work_buffer]
	movsxd r13, dword ptr [rax + 76]
	mov rsi, qword ptr [rax + 80]
	mov rdx, r13
	jmp .Lfa1fa
.Lfa169:
	test r15d, r15d
	mov rcx, r12
	sete al
	shr rcx, 32
	setne cl
	or cl, al
	jne .Lfa204
	mov edi, r15d
	call find_model_group_record
	test rax, rax
	je .Lfa1d0
	lea rdi, [rip + preview_ped_handle]
	mov esi, r14d
	mov edx, r15d
	call remove_incompatible_items
	mov rax, qword ptr [rip + ped_appearance_data]
	movsxd r13, dword ptr [rax + 76]
	cmp r13, 255
	jg .Lfa34d
	mov rdi, qword ptr [rip + outfit_work_buffer]
	mov rsi, qword ptr [rax + 80]
	mov rdx, r13
	shl rdx, 3
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x67,0x5e,0xf0,0xff
.else
	.byte 0x67,0xe8,0x42,0x5c,0xf0,0xff
.endif
.Lfa1d0:
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov esi, r13d
	call save_outfit_tag_maps
	mov rdi, qword ptr [rip + outfit_kit_count_pointer]
	movsxd rdx, eax
	mov dword ptr [rdi], eax
	and dword ptr [rdi + 4], 0
	add rdi, 8
	mov rsi, qword ptr [rip + outfit_work_buffer]
.Lfa1fa:
	shl rdx, 3
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x33,0x5e,0xf0,0xff
.else
	.byte 0x67,0xe8,0x0e,0x5c,0xf0,0xff
.endif
.Lfa204:
	shr r12, 32
	lea eax, [r12 - 3]
	cmp eax, 2
	jae .Lfa23f
	cmp dword ptr [rip + data_2d152c], 0
	lea rax, [rip + preview_outfit_data]
	lea rdi, [rip + outfits_data_2d156c]
	cmove rdi, rax
	xor esi, esi
	cmp r12d, 4
	sete sil
	call strip_face_kits
	jmp .Lfa2e3
.Lfa23f:
	test r12d, r12d
	jne .Lfa2d4
	test r15d, r15d
	je .Lfa2e7
	mov eax, dword ptr [rip + captured_outfit_header]
	lea rcx, [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	lea r14, [rbp - 128]
	xor r12d, r12d
	vmovups ymmword ptr [r14], ymm0
	mov qword ptr [rcx], rax
	and qword ptr [rcx + 8], 0
	mov eax, r13d
	sar eax, 31
	andn ebx, eax, r13d
	push 2
	pop r13
.Lfa282:
	cmp rbx, r12
	je .Lfa32c
	mov rax, qword ptr [rip + outfit_work_buffer]
	mov edi, dword ptr [rax + 8*r12]
	vzeroupper
	call get_item_category_hash
	mov edi, eax
	mov esi, r15d
	call is_category_allowed_for_model
	test eax, eax
	je .Lfa2cf
	mov rax, qword ptr [rip + outfit_work_buffer]
	mov edi, NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM
	lea rsi, [rbp - 64]
	mov edx, r13d
	mov rcx, r14
	mov eax, dword ptr [rax + 8*r12]
	mov qword ptr [rbp - 56], rax
	call call_native_guarded
.Lfa2cf:
	inc r12
	jmp .Lfa282
.Lfa2d4:
	lea rdi, [rip + preview_ped_handle]
	push 1
	pop rsi
	call remove_conflicting_kits
.Lfa2e3:
	test eax, eax
	je .Lfa34d
.Lfa2e7:
	vmovups ymm0, ymmword ptr [rbp - 96]
	mov edi, dword ptr [rip + captured_outfit_header]
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	push 6
	pop rsi
	mov eax, GAME_CODE_6048470
	vzeroupper
	call rax
	test al, al
	je .Lfa34d
	mov rax, qword ptr [rip + ped_appearance_data]
	xor ebx, ebx
	vmovups xmm0, xmmword ptr [rax]
	mov rax, qword ptr [rbp - 48]
	vmovups xmmword ptr [rax], xmm0
	cmp qword ptr [rax], 0
	setne bl
	jmp .Lfa34d
.Lfa32c:
	mov edi, dword ptr [rip + captured_outfit_header]
	mov edx, 1155669136
	mov esi, r15d
	vzeroupper
	call are_model_components_ready
	mov ebx, 0
	test eax, eax
	jne .Lfa2e7
.Lfa34b:
	xor ebx, ebx
.Lfa34d:
	mov eax, ebx
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_model_change_outfit, . - build_model_change_outfit
.endif

// Checks that a list of items fits a model group.
.ifndef FROM_C_do_outfit_items_match
	.section .text.do_outfit_items_match,"ax",@progbits
	.globl do_outfit_items_match
	.type do_outfit_items_match,@function
do_outfit_items_match:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	lea r14, [rbp - 76]
	mov dword ptr [rbp - 64], esi
	mov r15, rdi
	lea rdi, [rbp - 80]
	mov ebx, edx
	mov dword ptr [rbp - 56], ecx
	mov rsi, r14
	mov dword ptr [rdi], ecx
	call get_look_item_list
	mov edi, dword ptr [rax]
	mov r12, rax
	call get_item_category_hash
	mov ecx, dword ptr [r14]
	mov dword ptr [rbp - 60], eax
	mov eax, ebx
	xor esi, esi
	xor r13d, r13d
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 72], rax
	mov eax, ecx
	mov dword ptr [rbp - 52], ecx
	sar eax, 31
	andn ebx, eax, ecx
.Lfa3be:
	test r15, r15
	je .Lfa424
	cmp r13d, dword ptr [rbp - 64]
	jge .Lfa424
	xor r14d, r14d
	xor eax, eax
.Lfa3ce:
	cmp rbx, rax
	je .Lfa3e7
	mov ecx, dword ptr [r15]
	xor edx, edx
	cmp ecx, dword ptr [r12 + 4*rax]
	sete dl
	inc rax
	or r14d, edx
	jmp .Lfa3ce
.Lfa3e7:
	xor edi, edi
	test r14d, r14d
	jne .Lfa3fe
	mov edi, dword ptr [r15]
	mov dword ptr [rbp - 44], esi
	call get_item_category_hash
	mov esi, dword ptr [rbp - 44]
	mov edi, eax
.Lfa3fe:
	cmp edi, dword ptr [rbp - 60]
	je .Lfa414
	mov dword ptr [rbp - 44], esi
	mov esi, dword ptr [rbp - 56]
	call is_category_allowed_for_model
	mov esi, dword ptr [rbp - 44]
	or dword ptr [rbp - 48], eax
.Lfa414:
	mov rax, qword ptr [rbp - 72]
	add esi, r14d
	inc r13d
	lea r15, [r15 + 4*rax]
	jmp .Lfa3be
.Lfa424:
	xor esi, dword ptr [rbp - 52]
	xor eax, eax
	or esi, dword ptr [rbp - 48]
	sete al
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size do_outfit_items_match, . - do_outfit_items_match
.endif

// Returns the hash of the highlighted ready outfit.
.ifndef FROM_C_get_highlighted_preset_hash
	.section .text.get_highlighted_preset_hash,"ax",@progbits
	.globl get_highlighted_preset_hash
	.type get_highlighted_preset_hash,@function
get_highlighted_preset_hash:
	xor eax, eax
	cmp dword ptr [rip + model_list_kind], 3
	jne .Lfa500
	cmp qword ptr [rip + model_group_entries], 0
	je .Lfa500
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, edi
	cmp edi, dword ptr [rip + model_group_entry_count]
	jae .Lfa4f8
	lea rsi, [rbp - 20]
	mov edi, dword ptr [rip + ready_outfit_list_id]
	and dword ptr [rsi], 0
	call get_ready_outfit_list
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .Lfa4dd
	mov ecx, dword ptr [rbp - 20]
	xor eax, eax
	cmp ecx, 320
	ja .Lfa4f8
	cmp ecx, dword ptr [rip + int_2e100c]
	jne .Lfa4f8
	xor eax, eax
	lea rdx, [rip + ready_outfit_list_id]
	xor esi, esi
.Lfa4b5:
	cmp ecx, esi
	je .Lfa4f8
	mov edi, esi
	mov r8d, esi
	shr edi, 2
	and r8d, 3
	movzx edi, byte ptr [rdi + rdx + 8]
	bt edi, r8d
	jae .Lfa4d5
	sub ebx, 1
	jb .Lfa4e1
.Lfa4d5:
	inc esi
	add r14, 32
	jmp .Lfa4b5
.Lfa4dd:
	xor eax, eax
	jmp .Lfa4f8
.Lfa4e1:
	mov eax, dword ptr [rip + ready_outfit_list_id]
	mov ecx, dword ptr [r14]
	shl rax, 32
	or rax, rcx
	test rcx, rcx
	cmove rax, rcx
.Lfa4f8:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
.Lfa500:
	ret
	.size get_highlighted_preset_hash, . - get_highlighted_preset_hash
.endif

// Turns a menu row into an index of the model list.
.ifndef FROM_C_map_row_to_model_index
	.section .text.map_row_to_model_index,"ax",@progbits
	.globl map_row_to_model_index
	.type map_row_to_model_index,@function
map_row_to_model_index:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, dword ptr [rip + menu_page_number]
	mov r14d, dword ptr [rip + selected_item_category]
	mov ecx, dword ptr [rip + selected_item_group]
	mov edx, dword ptr [rip + item_index_build_state]
	push -1
	pop rbx
	test edi, edi
	js .Lfa683
	test edx, edx
	jne .Lfa683
	cmp eax, 255
	sete dl
	cmp ecx, 1024
	setb sil
	and sil, dl
	cmp sil, 1
	jne .Lfa56d
	mov rdx, qword ptr [rip + item_group_sizes]
	movzx edx, word ptr [rdx + 2*rcx]
	cmp edi, edx
	jae .Lfa56d
	mov rax, qword ptr [rip + item_group_start_offsets]
	movzx eax, word ptr [rax + 2*rcx]
	add edi, eax
	jmp .Lfa5c0
.Lfa56d:
	mov ecx, dword ptr [rip + selected_brand_group]
	cmp eax, 31
	sete dl
	cmp ecx, 1024
	setb sil
	and sil, dl
	cmp sil, 1
	jne .Lfa5ec
	mov eax, ecx
	mov rcx, qword ptr [rip + brand_group_sizes]
	movzx ecx, word ptr [rcx + 2*rax]
	cmp edi, ecx
	jae .Lfa683
	mov rdx, qword ptr [rip + brand_group_start_offsets]
	mov rcx, qword ptr [rip + sorted_item_indices]
	movzx eax, word ptr [rdx + 2*rax]
	add edi, eax
	movzx edi, word ptr [rcx + 2*rdi]
.Lfa5b9:
	call find_available_model_in_group
	mov edi, eax
.Lfa5c0:
	cmp edi, 2559
	ja .Lfa683
	lea rax, [rip + category_model_starts]
	mov ecx, edi
	lea rdx, [rip + category_model_counts]
	sub ecx, dword ptr [rax + 4*r14]
	cmp ecx, dword ptr [rdx + 4*r14]
	cmovb ebx, edi
	jmp .Lfa683
.Lfa5ec:
	cmp eax, 23
	setne cl
	test edi, edi
	sete dl
	or dl, cl
	jne .Lfa644
	lea rax, [rip + category_first_values]
	mov eax, dword ptr [rax + 4*r14]
	cmp edi, eax
	jg .Lfa659
	lea rax, [rip + category_name_offsets]
	mov rcx, qword ptr [rip + brand_group_sizes]
	mov eax, dword ptr [rax + 4*r14]
	lea eax, [rdi + rax - 1]
	cdqe
	cmp word ptr [rcx + 2*rax], 1
	jne .Lfa683
	mov rdx, qword ptr [rip + brand_group_start_offsets]
	mov rcx, qword ptr [rip + sorted_item_indices]
	movzx eax, word ptr [rdx + 2*rax]
	movzx edi, word ptr [rcx + 2*rax]
	jmp .Lfa5b9
.Lfa644:
	cmp eax, 68
	je .Lfa663
	cmp eax, 23
	jne .Lfa683
	lea rax, [rip + category_first_values]
	mov eax, dword ptr [rax + 4*r14]
.Lfa659:
	test edi, edi
	je .Lfa683
	test eax, eax
	jne .Lfa683
	dec edi
.Lfa663:
	lea rax, [rip + category_sorted_counts]
	cmp edi, dword ptr [rax + 4*r14]
	jge .Lfa683
	lea rax, [rip + category_sorted_starts]
	add edi, dword ptr [rax + 4*r14]
	cmp edi, 2559
	jbe .Lfa68a
.Lfa683:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
.Lfa68a:
	mov rax, qword ptr [rip + category_item_order]
	mov ecx, edi
	movzx edi, word ptr [rax + 2*rcx]
	jmp .Lfa5c0
	.size map_row_to_model_index, . - map_row_to_model_index
.endif

// Returns the first usable model of a group.
.ifndef FROM_C_find_available_model_in_group
	.section .text.find_available_model_in_group,"ax",@progbits
	.globl find_available_model_in_group
	.type find_available_model_in_group,@function
find_available_model_in_group:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rax, qword ptr [rip + item_group_start_offsets]
	mov r14d, edi
	mov r15, qword ptr [rip + item_group_sizes]
	xor r13d, r13d
	movzx ebx, word ptr [rax + 2*r14]
	lea r12d, [8*rbx]
	add r12, qword ptr [rip + model_entry_table]
.Lfa6d2:
	movzx eax, word ptr [r15 + 2*r14]
	cmp r13, rax
	jae .Lfa6f1
	mov edi, dword ptr [r12 + 8*r13]
	call is_model_available
	inc r13
	test eax, eax
	je .Lfa6d2
	lea ebx, [rbx + r13 - 1]
.Lfa6f1:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_available_model_in_group, . - find_available_model_in_group
.endif

// Looks up a model in a table of 57 groups.
.ifndef FROM_C_find_model_group_record
	.section .text.find_model_group_record,"ax",@progbits
	.globl find_model_group_record
	.type find_model_group_record,@function
find_model_group_record:
	xor eax, eax
	lea rcx, [rip + data_26bd60]
	xor edx, edx
.Lfa70d:
	lea rsi, [rdx + 32]
	cmp rsi, 1856
	je .Lfa727
	cmp dword ptr [rdx + rcx], edi
	mov rdx, rsi
	jne .Lfa70d
	lea rax, [rsi + rcx - 32]
.Lfa727:
	ret
	.size find_model_group_record, . - find_model_group_record
.endif

// Searches an item's children for one with no wear category.
.ifndef FROM_C_has_items_without_slot
	.section .text.has_items_without_slot,"ax",@progbits
	.globl has_items_without_slot
	.type has_items_without_slot,@function
has_items_without_slot:
.Lfa767:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	xor r12d, r12d
	mov qword ptr [rbp - 72], rdx
	mov dword ptr [rbp - 48], esi
	mov dword ptr [rbp - 52], ecx
	mov qword ptr [rbp - 80], r8
	cmp ecx, 4
	jg .Lfa7ad
	mov eax, dword ptr [r8]
	test eax, eax
	je .Lfa7ad
	dec eax
	mov dword ptr [r8], eax
	call find_item_definition
	test rax, rax
	je .Lfa7ad
	mov r14, qword ptr [rax + 64]
	mov rbx, rax
	jmp .Lfa7b2
.Lfa7ad:
	xor ebx, ebx
	xor r14d, r14d
.Lfa7b2:
	mov rdi, r14
	and rdi, -5
	call is_valid_pointer
	test eax, eax
	je .Lfa7c6
	mov r12d, dword ptr [rbx + 60]
.Lfa7c6:
	mov ecx, dword ptr [rbp - 48]
	inc dword ptr [rbp - 52]
	xor r15d, r15d
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 64], r12
	mov eax, ecx
	sar eax, 31
	andn r13d, eax, ecx
.Lfa7e4:
	cmp r12d, 255
	ja .Lfa8a8
	cmp r15d, r12d
	jae .Lfa8a8
	mov edi, dword ptr [r14]
	call get_item_category_hash
	mov rcx, qword ptr [rip + worn_item_buffer]
	mov ebx, eax
	xor eax, eax
	xor r12d, r12d
	add rcx, 8
.Lfa814:
	cmp r13, rax
	je .Lfa834
	mov edx, dword ptr [rcx - 8]
	cmp edx, dword ptr [r14]
	je .Lfa86b
	xor edx, edx
	cmp dword ptr [rcx], ebx
	sete dl
	inc rax
	add rcx, 16
	or r12d, edx
	jmp .Lfa814
.Lfa834:
	test ebx, ebx
	jne .Lfa844
	mov edi, dword ptr [r14]
	call does_clothing_item_exist
	test eax, eax
	je .Lfa88d
.Lfa844:
	test r12d, r12d
	jne .Lfa87d
	mov edi, ebx
	call get_category_layer_value
	mov r12, qword ptr [rbp - 64]
	test eax, eax
	je .Lfa881
	mov edi, ebx
	call get_item_slot_category
	xor ecx, ecx
	test eax, eax
	sete cl
	or dword ptr [rbp - 44], ecx
	jmp .Lfa881
.Lfa86b:
	push 1
	pop rcx
	mov rdx, qword ptr [rbp - 72]
	shlx ecx, ecx, eax
	shr eax, 5
	or dword ptr [rdx + 4*rax], ecx
.Lfa87d:
	mov r12, qword ptr [rbp - 64]
.Lfa881:
	inc r15d
	add r14, 8
	jmp .Lfa7e4
.Lfa88d:
	mov edi, dword ptr [r14]
	mov esi, dword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 72]
	mov ecx, dword ptr [rbp - 52]
	mov r8, qword ptr [rbp - 80]
	call .Lfa767
	or dword ptr [rbp - 44], eax
	jmp .Lfa87d
.Lfa8a8:
	mov eax, dword ptr [rbp - 44]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size has_items_without_slot, . - has_items_without_slot
.endif

// Checks recursively that all needed parts of an item are held.
.ifndef FROM_C_are_required_items_present
	.section .text.are_required_items_present,"ax",@progbits
	.globl are_required_items_present
	.type are_required_items_present,@function
are_required_items_present:
.Lfa8ba:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	xor r12d, r12d
	cmp esi, 4
	ja .Lfa9fc
	mov eax, dword ptr [rdx]
	mov r14, rdx
	test eax, eax
	je .Lfa9fc
	dec eax
	mov r15d, esi
	mov ebx, edi
	mov dword ptr [r14], eax
	call find_item_definition
	test rax, rax
	je .Lfa9fc
	mov r13, qword ptr [rax + 64]
	mov dword ptr [rbp - 48], ebx
	mov ebx, dword ptr [rax + 60]
	mov rdi, r13
	and rdi, -5
	call is_valid_pointer
	test eax, eax
	lea ecx, [rbx - 256]
	sete al
	cmp ecx, 4294967041
	setb cl
	or cl, al
	jne .Lfa9fc
	mov qword ptr [rbp - 56], r14
	mov r14, qword ptr [rip + ready_outfit_data]
	mov eax, r15d
	mov r15d, ebx
	xor ebx, ebx
	inc eax
	mov dword ptr [rbp - 44], eax
.Lfa946:
	cmp r15d, ebx
	je .Lfa9f2
	mov edi, dword ptr [r13 + 8*rbx]
	call get_item_category_hash
	mov edi, eax
	mov r12d, eax
	call get_item_slot_category
	test eax, eax
	je .Lfa99c
	movsxd rax, dword ptr [r14 + 2040]
	cmp rax, 254
	jg .Lfa9f2
	mov ecx, dword ptr [r13 + 8*rbx]
	mov dword ptr [r14 + 8*rax], ecx
	movsxd rcx, dword ptr [r14 + 2040]
	mov eax, dword ptr [r13 + 8*rbx + 4]
	lea edx, [rcx + 1]
	mov dword ptr [r14 + 2040], edx
	mov dword ptr [r14 + 8*rcx + 4], eax
	jmp .Lfa9ea
.Lfa99c:
	test r12d, r12d
	jne .Lfa9ea
	mov edi, dword ptr [r13 + 8*rbx]
	call does_clothing_item_exist
	test eax, eax
	jne .Lfa9ea
	mov edi, dword ptr [r13 + 8*rbx]
	mov esi, dword ptr [rbp - 44]
	mov rdx, qword ptr [rbp - 56]
	call .Lfa8ba
	test eax, eax
	jne .Lfa9ea
	cmp dword ptr [rip + missing_required_item], 0
	jne .Lfa9e1
	mov eax, dword ptr [r13 + 8*rbx]
	mov ecx, dword ptr [rbp - 48]
	mov dword ptr [rip + missing_required_item], eax
	mov dword ptr [rip + outfits_int_2e1114], ecx
.Lfa9e1:
	cmp byte ptr [rip + are_required_items_checked], 1
	jne .Lfa9f2
.Lfa9ea:
	inc rbx
	jmp .Lfa946
.Lfa9f2:
	xor r12d, r12d
	cmp ebx, r15d
	setae r12b
.Lfa9fc:
	mov eax, r12d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size are_required_items_present, . - are_required_items_present
.endif

// Takes off items that do not fit the new model group.
.ifndef FROM_C_remove_incompatible_items
	.section .text.remove_incompatible_items,"ax",@progbits
	.globl remove_incompatible_items
	.type remove_incompatible_items,@function
remove_incompatible_items:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdi
	mov edi, edx
	mov ebx, edx
	mov r14d, esi
	call find_model_group_record
	mov rsi, qword ptr [rip + worn_item_buffer]
	mov rdi, r15
	mov qword ptr [rbp - 48], rax
	call read_worn_items
	mov ecx, eax
	xor r12d, r12d
	sar ecx, 31
	andn r13d, ecx, eax
	shl r13, 4
.Lfaf43:
	cmp r13, r12
	je .Lfaf92
	mov rax, qword ptr [rip + worn_item_buffer]
	cmp dword ptr [rax + r12 + 12], 0
	je .Lfaf8c
	mov edx, ebx
	cmp dword ptr [rax + r12], ebx
	je .Lfaf81
	cmp qword ptr [rbp - 48], 0
	je .Lfaf8c
	mov edi, dword ptr [rax + r12 + 8]
	mov esi, ebx
	call is_category_allowed_for_model
	test eax, eax
	je .Lfaf8c
	mov rax, qword ptr [rip + worn_item_buffer]
	mov edx, dword ptr [rax + r12]
.Lfaf81:
	mov rdi, r15
	mov esi, r14d
	call remove_outfit_kit
.Lfaf8c:
	add r12, 16
	jmp .Lfaf43
.Lfaf92:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_incompatible_items, . - remove_incompatible_items
.endif

// Checks whether an item category belongs to a model group.
.ifndef FROM_C_is_category_allowed_for_model
	.section .text.is_category_allowed_for_model,"ax",@progbits
	.globl is_category_allowed_for_model
	.type is_category_allowed_for_model,@function
is_category_allowed_for_model:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov ebx, edi
	lea rdi, [rbp - 52]
	lea r12, [rbp - 48]
	mov dword ptr [rbp - 44], esi
	mov dword ptr [rdi], esi
	mov rsi, r12
	call get_look_item_list
	movsxd r12, dword ptr [r12]
	mov r14, rax
	xor r13d, r13d
	xor r15d, r15d
.Lfafd6:
	test ebx, ebx
	je .Lfaff7
	cmp r15, r12
	jge .Lfaff7
	mov edi, dword ptr [r14 + 4*r15]
	call get_item_category_hash
	xor ecx, ecx
	cmp eax, ebx
	sete cl
	inc r15
	or r13d, ecx
	jmp .Lfafd6
.Lfaff7:
	push 1
	pop r12
	test r13d, r13d
	je .Lfb012
.Lfb000:
	mov eax, r12d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lfb012:
	mov edi, ebx
	call is_special_hash_of_five
	test eax, eax
	je .Lfb03d
	mov edi, dword ptr [rbp - 44]
	call find_model_group_record
	test rax, rax
	je .Lfb03d
	mov edi, dword ptr [r14]
	call get_item_category_hash
	mov edi, eax
	call is_special_hash_of_five
	test eax, eax
	jne .Lfb000
.Lfb03d:
	xor r12d, r12d
	cmp ebx, 1412956220
	jne .Lfb000
	mov edi, dword ptr [r14]
	call get_item_category_hash
	xor r12d, r12d
	cmp eax, 2253063086
	sete r12b
	jmp .Lfb000
	.size is_category_allowed_for_model, . - is_category_allowed_for_model
.endif

// Returns the item array and count of a looked-up ped appearance record.
.ifndef FROM_C_get_look_item_list
	.section .text.get_look_item_list,"ax",@progbits
	.globl get_look_item_list
	.type get_look_item_list,@function
get_look_item_list:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov edi, dword ptr [rdi]
	mov r14, rsi
	call find_model_group_record
	test rax, rax
	je .Lfb131
	movzx edx, byte ptr [rax + 13]
	jmp .Lfb134
.Lfb131:
	push 1
	pop rdx
.Lfb134:
	lea rcx, [rax + 16]
	test rax, rax
	mov dword ptr [r14], edx
	cmove rcx, rbx
	mov rax, rcx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_look_item_list, . - get_look_item_list
.endif

// Unsure: tests whether a value is one of five fixed hashes.
.ifndef FROM_C_is_special_hash_of_five
	.section .text.is_special_hash_of_five,"ax",@progbits
	.globl is_special_hash_of_five
	.type is_special_hash_of_five,@function
is_special_hash_of_five:
	push 1
	pop rax
	cmp edi, 4136882049
	je .Lfb178
	cmp edi, 437907077
	je .Lfb178
	cmp edi, 1154642079
	je .Lfb178
	cmp edi, 1510936434
	je .Lfb178
	xor eax, eax
	cmp edi, 312230673
	sete al
.Lfb178:
	ret
	.size is_special_hash_of_five, . - is_special_hash_of_five
.endif

// Picks the ped to dress and, for listed peds, copies look slots and checks the request window.
.ifndef FROM_C_choose_dress_target_ped
	.section .text.choose_dress_target_ped,"ax",@progbits
	.globl choose_dress_target_ped
	.type choose_dress_target_ped,@function
choose_dress_target_ped:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	xor ebx, ebx
	cmp dword ptr [rip + dress_target_mode], 0
	je .Lfb252
	lea rdi, [rbp - 32]
	lea rsi, [rbp - 44]
	call get_outfit_target_ped
	test eax, eax
	je .Lfb252
	mov eax, dword ptr [rip + dress_queue_position]
	push 1
	pop rbx
	or eax, dword ptr [rip + outfit_request_countdown]
	jne .Lfb252
	cmp qword ptr [rip + pending_dress_item], 0
	jne .Lfb252
	xor ebx, ebx
	push 1
	pop r14
.Lfb20a:
	mov eax, dword ptr [rip + dress_target_mode]
	cmp eax, 2
	jne .Lfb239
	cmp dword ptr [rip + dress_bodyguard_number], 0
	jne .Lfb239
	cmp ebx, 50
	jae .Lfb239
	mov edi, ebx
	call get_bodyguard_slot
	mov rdi, rax
	mov esi, r14d
	call reserve_look_record_slot
	inc ebx
	jmp .Lfb20a
.Lfb239:
	lea rbx, [rbp - 32]
	push 1
	pop rsi
	mov rdi, rbx
	call reserve_look_record_slot
	mov rdi, rbx
	call is_look_record_still_fresh
	mov ebx, eax
.Lfb252:
	mov eax, ebx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size choose_dress_target_ped, . - choose_dress_target_ped
.endif

// Returns the handle of the ped the outfit menu acts on: player, bodyguard or aimed ped.
.ifndef FROM_C_get_outfit_target_ped
	.section .text.get_outfit_target_ped,"ax",@progbits
	.globl get_outfit_target_ped
	.type get_outfit_target_ped,@function
get_outfit_target_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov eax, dword ptr [rip + dress_target_mode]
	mov rbx, rsi
	mov r14, rdi
	cmp eax, 3
	jne .Lfb282
	lea r15, [rip + dress_target_ped_handle]
	jmp .Lfb2ac
.Lfb282:
	mov eax, dword ptr [rip + dress_target_mode]
	cmp eax, 2
	jne .Lfb29c
	mov edi, dword ptr [rip + dress_bodyguard_number]
	dec edi
	call get_bodyguard_slot
	jmp .Lfb2a4
.Lfb29c:
	push -1
	pop rdi
	call get_bodyguard_handle
.Lfb2a4:
	mov r15, rax
	test rax, rax
	je .Lfb2ed
.Lfb2ac:
	mov rdi, r15
	call get_entity_from_handle
	cmp dword ptr [rip + dress_target_mode], 0
	je .Lfb305
	xor r12d, r12d
	test rax, rax
	je .Lfb2f9
	mov rdi, rax
	call is_ped_safe_to_use
	test eax, eax
	je .Lfb2f9
	mov rax, qword ptr [r15]
	mov qword ptr [r14], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [r14 + 8], rax
	and dword ptr [rbx + 8], 0
	and qword ptr [rbx], 0
	push 1
	pop r12
	jmp .Lfb2f9
.Lfb2ed:
	xor r12d, r12d
	cmp dword ptr [rip + dress_target_mode], 0
	je .Lfb305
.Lfb2f9:
	mov eax, r12d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lfb305:
	mov rdi, r14
	mov rsi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp get_player_position
	.size get_outfit_target_ped, . - get_outfit_target_ped
.endif

// Finds another listed ped of the same model and copies its saved look record to the target.
.ifndef FROM_C_find_same_look_peer
	.section .text.find_same_look_peer,"ax",@progbits
	.globl find_same_look_peer
	.type find_same_look_peer,@function
find_same_look_peer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	vmovups xmm0, xmmword ptr [rdi]
	lea r14, [rbp - 64]
	mov rbx, rdi
	xor r15d, r15d
	vmovaps xmmword ptr [r14], xmm0
.Lfb33c:
	mov eax, dword ptr [rip + dress_target_mode]
	cmp eax, 2
	jne .Lfb43d
	cmp dword ptr [rip + dress_bodyguard_number], 0
	jne .Lfb43d
	cmp r15d, 50
	jae .Lfb43d
	mov edi, r15d
	vzeroupper
	call get_bodyguard_slot
	mov r12, rax
	mov rax, qword ptr [rax]
	cmp rax, qword ptr [rbp - 64]
	jne .Lfb388
	mov rax, qword ptr [r12 + 8]
	cmp rax, qword ptr [rbp - 56]
	je .Lfb435
.Lfb388:
	mov rdi, r12
	call get_entity_from_handle
	test rax, rax
	je .Lfb435
	mov rdi, r12
	call get_model_hash_by_handle
	mov rdi, r14
	mov r13, rax
	call get_model_hash_by_handle
	cmp r13, rax
	jne .Lfb435
	mov rax, qword ptr [r12]
	mov edi, NATIVE_APPLY_INVENTORY_ITEM_TO_PED
	mov rsi, rbx
	mov qword ptr [rbx], rax
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rbx + 8], rax
	push 5
	pop rdx
	lea rcx, [rbp - 96]
	call call_native_guarded
	mov rdi, r12
	call find_ped_outfit_slot
	mov rdi, r14
	mov r12d, eax
	call find_ped_outfit_slot
	mov ecx, r12d
	or ecx, eax
	js .Lfb435
	mov eax, eax
	mov rcx, qword ptr [rip + outfit_base_records]
	mov edx, r12d
	imul rax, rax, 160
	imul rdx, rdx, 160
	mov rsi, qword ptr [rcx + rax + 152]
	mov qword ptr [rcx + rdx + 152], rsi
	vmovups ymm0, ymmword ptr [rcx + rax + 88]
	vmovups ymm1, ymmword ptr [rcx + rax + 120]
	vmovups ymmword ptr [rcx + rdx + 120], ymm1
	vmovups ymmword ptr [rcx + rdx + 88], ymm0
.Lfb435:
	inc r15d
	jmp .Lfb33c
.Lfb43d:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size find_same_look_peer, . - find_same_look_peer
.endif

// Finds or creates a ped's saved look record slot, recycling the oldest of 128.
.ifndef FROM_C_reserve_look_record_slot
	.section .text.reserve_look_record_slot,"ax",@progbits
	.globl reserve_look_record_slot
	.type reserve_look_record_slot,@function
reserve_look_record_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, esi
	mov rbx, rdi
	call find_ped_outfit_slot
	test eax, eax
	js .Lfb478
	mov r14d, eax
	add r14d, 35
	jmp .Lfb5bc
.Lfb478:
	mov rdi, rbx
	call get_entity_from_handle
	test r15d, r15d
	mov r15, rax
	setne cl
	cmp dword ptr [rip + outfit_request_countdown], 0
	sete al
	test r15, r15
	setne dl
	and dl, cl
	and dl, al
	push -1
	pop r14
	cmp dl, 1
	jne .Lfb5bc
	mov rdi, r15
	call is_ped_safe_to_use
	test eax, eax
	je .Lfb5bc
	xor r12d, r12d
	xor r13d, r13d
.Lfb4c0:
	cmp r12, 128
	je .Lfb4e9
	mov rdi, qword ptr [rip + outfit_base_records]
	add rdi, r13
	call get_entity_from_handle
	test rax, rax
	je .Lfb503
	inc r12
	add r13, 160
	jmp .Lfb4c0
.Lfb4e9:
	mov eax, dword ptr [rip + look_record_next_slot]
	mov esi, 128
	lea ecx, [rax + 1]
	cdq
	mov dword ptr [rip + look_record_next_slot], ecx
	idiv esi
	mov r12d, edx
.Lfb503:
	movsxd r12, r12d
	mov rax, qword ptr [rip + outfit_base_records]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	imul r13, r12, 160
	add r12d, 35
	mov esi, r12d
	vmovups xmmword ptr [rax + r13], xmm0
	call store_outfit_preset_slot
	test eax, eax
	je .Lfb5bc
	mov eax, dword ptr [rip + active_outfit_base_slot]
	mov rcx, qword ptr [r15 + 32]
	lea rsi, [rip + outfit_base_slots]
	imul rdx, rax, 96
	mov edi, dword ptr [rcx + 104]
	xor ecx, ecx
	lea rax, [rsi + rdx]
	cmp qword ptr [rdx + rsi], rdi
	jne .Lfb55c
	mov ecx, dword ptr [rax + 8]
.Lfb55c:
	mov rdx, qword ptr [rip + outfit_base_records]
	mov r14d, r12d
	mov dword ptr [rdx + r13 + 16], ecx
	vmovups ymm0, ymmword ptr [rax + 16]
	vmovups ymm1, ymmword ptr [rax + 48]
	vmovups ymmword ptr [rdx + r13 + 24], ymm0
	vmovups ymmword ptr [rdx + r13 + 56], ymm1
	vmovups ymm0, ymmword ptr [rdx + r13 + 16]
	vmovups ymmword ptr [rdx + r13 + 88], ymm0
	vmovups ymm0, ymmword ptr [rdx + r13 + 48]
	vmovups ymmword ptr [rdx + r13 + 120], ymm0
	mov rax, qword ptr [rdx + r13 + 80]
	mov qword ptr [rdx + r13 + 152], rax
	mov rax, qword ptr [rbx]
	mov qword ptr [rdx + r13], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rdx + r13 + 8], rax
.Lfb5bc:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size reserve_look_record_slot, . - reserve_look_record_slot
.endif

// Tells whether a ped's look record stayed unchanged for less than 300 frames.
.ifndef FROM_C_is_look_record_still_fresh
	.section .text.is_look_record_still_fresh,"ax",@progbits
	.globl is_look_record_still_fresh
	.type is_look_record_still_fresh,@function
is_look_record_still_fresh:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call find_ped_outfit_slot
	test eax, eax
	js .Lfb604
	mov eax, eax
	mov rcx, qword ptr [rip + outfit_base_records]
	mov rsi, rbx
	imul rax, rax, 160
	lea rdi, [rcx + rax + 88]
	call hold_outfit_base
	test eax, eax
	je .Lfb610
.Lfb604:
	and qword ptr [rip + last_look_record_key], 0
	xor eax, eax
	jmp .Lfb66b
.Lfb610:
	mov rax, qword ptr [rbx + 8]
	xor rax, qword ptr [rbx]
	cmp qword ptr [rip + last_look_record_key], rax
	jne .Lfb631
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + outfits_int_2e14b4]
	cmp ecx, 30
	jbe .Lfb646
.Lfb631:
	mov qword ptr [rip + last_look_record_key], rax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + outfits_int_2e14b0], eax
	jmp .Lfb64c
.Lfb646:
	mov eax, dword ptr [rip + outfits_int_2e14b0]
.Lfb64c:
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + outfits_int_2e14b4], ecx
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	xor eax, eax
	cmp ecx, 300
	setb al
.Lfb66b:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_look_record_still_fresh, . - is_look_record_still_fresh
.endif

// Builds an appearance request with one gender body item and applies it to a ped.
.ifndef FROM_C_apply_body_type_request
	.section .text.apply_body_type_request,"ax",@progbits
	.globl apply_body_type_request
	.type apply_body_type_request,@function
apply_body_type_request:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	lea r15, [rbp - 80]
	mov r14, rsi
	mov ebx, edi
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	mov rcx, r15
	vmovups ymmword ptr [r15], ymm0
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [r15]
	cmp ax, -1
	je .Lfba0b
	vmovups xmm0, xmmword ptr [r14]
	lea r14, [rbp - 112]
	mov r13d, eax
	vmovaps xmmword ptr [r14], xmm0
	mov qword ptr [r14 + 16], r13
	push 3
	pop r15
	lea r12, [rbp - 80]
	mov edi, NATIVE_COPY_APPEARANCE_OF_PED_TO_OUTFIT_COLLECTION
	mov rsi, r14
	mov edx, r15d
	mov rcx, r12
	call call_native_guarded
	mov eax, ebx
	lea rcx, [rip + data_2440e0]
	mov edi, NATIVE_COPY_OUTFIT_COLLECTION_TO_PERSCHAR_OUTFIT
	mov rsi, r14
	mov edx, r15d
	mov eax, dword ptr [rcx + 4*rax]
	mov rcx, r12
	mov qword ptr [r14], rax
	mov qword ptr [r14 + 8], r13
	mov qword ptr [r14 + 16], 1035335258
	call call_native_guarded
	mov qword ptr [r14], r13
	push 1
	pop rdx
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	mov rsi, r14
	mov rcx, r12
	call call_native_guarded
.Lfba0b:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_body_type_request, . - apply_body_type_request
.endif

// Returns the protagonist key matching the player or a given model hash.
.ifndef FROM_C_get_protagonist_model_key
	.section .text.get_protagonist_model_key,"ax",@progbits
	.globl get_protagonist_model_key
	.type get_protagonist_model_key,@function
get_protagonist_model_key:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, NATIVE_GET_PLAYER_INDEX
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	lea rsi, [rbp - 16]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	mov edi, NATIVE_VI_GET_PLAYER_CHARACTER_HASH
	call call_native_no_result_buffer
	cmp eax, 3495461279
	je .Lfba7f
	cmp eax, 120274932
	je .Lfba7f
	movabs rcx, 7715711471892928598
	xor eax, eax
	mov edx, 3495461279
	cmp rbx, rcx
	cmovne edx, eax
	movabs rax, -292211827658082467
	cmp rbx, rax
	mov eax, 120274932
	cmovne eax, edx
.Lfba7f:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_protagonist_model_key, . - get_protagonist_model_key
.endif

// Rebuilds a ped's clothes from the game's records with a new appearance request.
.ifndef FROM_C_redress_ped_from_records
	.section .text.redress_ped_from_records,"ax",@progbits
	.globl redress_ped_from_records
	.type redress_ped_from_records,@function
redress_ped_from_records:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 160], rdi
	vmovups ymmword ptr [rbp - 112], ymm0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .Lfbabd
	mov r14, qword ptr [rax + 32]
	jmp .Lfbac0
.Lfbabd:
	xor r14d, r14d
.Lfbac0:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lfbad2
	mov rdi, qword ptr [r14 + 96]
	jmp .Lfbad4
.Lfbad2:
	xor edi, edi
.Lfbad4:
	call get_protagonist_model_key
	mov r14d, eax
	lea rsi, [rbp - 144]
	movabs rcx, 4446731076142258445
	mov qword ptr [rsi], r14
	and qword ptr [rsi + 8], 0
	mov qword ptr [rbp - 72], rcx
	push 2
	pop rdx
	lea rbx, [rbp - 112]
	mov edi, NATIVE_GET_ACTIVE_PERSCHAR_OUTFIT_HASH
	mov rcx, rbx
	call call_native_guarded
	mov eax, dword ptr [rbx]
	test eax, eax
	je .Lfbb16
	mov dword ptr [rbp - 72], eax
.Lfbb16:
	lea r15, [rbp - 112]
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	xor ebx, ebx
	and qword ptr [r15], 0
	mov rcx, r15
	call call_native_guarded
	mov rax, qword ptr [r15]
	cmp ax, -1
	je .Lfbcef
	mov qword ptr [rbp - 152], rax
	mov eax, eax
	xor r15d, r15d
	mov qword ptr [rbp - 48], r14
	mov qword ptr [rbp - 64], rax
.Lfbb52:
	cmp r15, 2
	je .Lfbc3a
	mov eax, dword ptr [rbp + 4*r15 - 72]
	and qword ptr [rbp - 112], 0
	mov qword ptr [rbp - 144], r14
	mov edi, NATIVE_GET_HANDLE_OF_PERSCHAR_OUTFIT
	lea rsi, [rbp - 144]
	mov qword ptr [rbp - 136], rax
	push 2
	pop rdx
	lea rcx, [rbp - 112]
	call call_native_guarded
	mov rax, qword ptr [rbp - 112]
	mov ecx, eax
	and ecx, 65472
	cmp ecx, 191
	ja .Lfbc32
	movzx eax, ax
	mov ecx, GAME_B506570
	mov qword ptr [rbp - 56], r15
	shl eax, 7
	mov r15, qword ptr [rcx + rax + 80]
	mov r12d, dword ptr [rcx + rax + 76]
	push 1
	pop rax
	mov r13d, eax
	xor r14d, r14d
.Lfbbc6:
	test r15, r15
	je .Lfbc2a
	cmp r12d, 255
	ja .Lfbc2a
	cmp r14, r12
	jae .Lfbc2a
	mov rax, qword ptr [rbp - 64]
	mov ecx, r13d
	mov edi, NATIVE_INSERT_OUTFIT_COLLECTION_ITEM
	lea rsi, [rbp - 144]
	mov qword ptr [rbp - 144], rax
	lea eax, [r13 - 1]
	mov ecx, dword ptr [r15 + 4*rcx]
	mov eax, dword ptr [r15 + 4*rax]
	shl rcx, 32
	or rcx, rax
	mov qword ptr [rbp - 136], rcx
	push 2
	pop rdx
	lea rcx, [rbp - 112]
	call call_native_guarded
	mov eax, dword ptr [rbp - 112]
	inc r14
	add r13d, 2
	and eax, 1
	add ebx, eax
	jmp .Lfbbc6
.Lfbc2a:
	mov r14, qword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 56]
.Lfbc32:
	inc r15
	jmp .Lfbb52
.Lfbc3a:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	push 6
	pop rsi
	mov r14, qword ptr [rbp - 152]
	mov eax, GAME_CODE_6048470
	mov edi, r14d
	vzeroupper
	call rax
	test al, al
	je .Lfbcc2
	movzx eax, r14w
	mov dword ptr [rip + redress_item_id], r14d
	mov ecx, GAME_B506570
	mov esi, ebx
	lea rdi, [rip + aWdbgRedressFro]
	shl eax, 7
	vmovups xmm0, xmmword ptr [rcx + rax]
	mov rax, qword ptr [rbp - 160]
	vmovups xmmword ptr [rip + redress_item_record], xmm0
	vmovups xmm0, xmmword ptr [rax]
	xor eax, eax
	vmovups xmmword ptr [rip + redress_ped_handle], xmm0
	and dword ptr [rip + redress_wait_frames], 0
	mov dword ptr [rip + is_redress_pending], 1
	call write_log_line
	jmp .Lfbcef
.Lfbcc2:
	mov rax, qword ptr [rbp - 64]
	lea rsi, [rbp - 144]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	call call_native_guarded
	lea rdi, [rip + aWdbgRedressReq]
	xor eax, eax
	call write_log_line
.Lfbcef:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size redress_ped_from_records, . - redress_ped_from_records
.endif

// Builds an appearance request that removes one clothing item from a ped.
.ifndef FROM_C_request_remove_clothing_item
	.section .text.request_remove_clothing_item,"ax",@progbits
	.globl request_remove_clothing_item
	.type request_remove_clothing_item,@function
request_remove_clothing_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	lea r14, [rbp - 80]
	mov r15d, esi
	mov rbx, rdi
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	mov rcx, r14
	vmovups ymmword ptr [r14], ymm0
	vzeroupper
	call call_native_guarded
	mov r14, qword ptr [r14]
	cmp r14w, -1
	je .Lfbe78
	vmovups xmm0, xmmword ptr [rbx]
	lea r12, [rbp - 80]
	lea rsi, [rbp - 112]
	mov r13d, r14d
	and qword ptr [r12], 0
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], r13
	push 3
	pop rdx
	mov edi, NATIVE_COPY_PED_OUTFIT_TO_COLLECTION
	mov rcx, r12
	call call_native_guarded
	test byte ptr [r12], 1
	je .Lfbd88
	mov rdi, rbx
	mov esi, r14d
	call capture_and_repair_outfit
.Lfbd88:
	and qword ptr [r12], 0
	lea rsi, [rbp - 112]
	mov r15d, r15d
	mov qword ptr [rsi], r13
	mov qword ptr [rsi + 8], r15
	push 2
	pop rdx
	mov edi, NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM
	mov rcx, r12
	call call_native_guarded
	mov r12, qword ptr [r12]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 144], ymm0
	and r12, 1
	je .Lfbe49
	vmovups ymm0, ymmword ptr [rbp - 144]
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	push 6
	pop rsi
	mov eax, GAME_CODE_6048470
	mov edi, r14d
	vzeroupper
	call rax
	test al, al
	je .Lfbe49
	movzx eax, r14w
	mov dword ptr [rip + redress_item_id], r14d
	lea rdi, [rip + aWdbgRemoveXReq]
	mov rsi, r15
	shl eax, 7
	vmovups xmm0, xmmword ptr [rax + GAME_B506570]
	vmovups xmmword ptr [rip + redress_item_record], xmm0
	vmovups xmm0, xmmword ptr [rbx]
	vmovups xmmword ptr [rip + redress_ped_handle], xmm0
	and dword ptr [rip + redress_wait_frames], 0
	mov dword ptr [rip + is_redress_pending], 1
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 60
	mov dword ptr [rip + outfit_settle_until_frame], eax
	xor eax, eax
	call write_log_line
	jmp .Lfbe78
.Lfbe49:
	lea rsi, [rbp - 112]
	mov qword ptr [rsi], r13
	push 1
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	vzeroupper
	call call_native_guarded
	lea rdi, [rip + aWdbgRemoveXFai]
	mov rsi, r15
	mov rdx, r12
	xor eax, eax
	call write_log_line
.Lfbe78:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size request_remove_clothing_item, . - request_remove_clothing_item
.endif

// Merges a ped's look into a temporary request and copies out its item pairs.
.ifndef FROM_C_read_ped_worn_items
	.section .text.read_ped_worn_items,"ax",@progbits
	.globl read_ped_worn_items
	.type read_ped_worn_items,@function
read_ped_worn_items:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	lea r12, [rbp - 64]
	mov rbx, rsi
	mov r15, rdi
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	xor r14d, r14d
	mov rcx, r12
	vmovups ymmword ptr [r12], ymm0
	vzeroupper
	call call_native_guarded
	mov r12, qword ptr [r12]
	cmp r12w, -1
	je .Lfbf67
	vmovups xmm0, xmmword ptr [r15]
	lea r14, [rbp - 64]
	lea rsi, [rbp - 96]
	mov r15d, r12d
	and qword ptr [r14], 0
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], r15
	push 3
	pop rdx
	mov edi, NATIVE_COPY_PED_OUTFIT_TO_COLLECTION
	mov rcx, r14
	call call_native_guarded
	movzx ecx, r12w
	shl ecx, 7
	mov rax, qword ptr [rcx + GAME_B5065C0]
	mov ecx, dword ptr [rcx + GAME_B5065BC]
	test rax, rax
	setne dl
	and dl, byte ptr [r14]
	xor r14d, r14d
.Lfbf1f:
	cmp ecx, 256
	setb sil
	cmp r14, rcx
	setb dil
	and dil, sil
	test dl, dil
	je .Lfbf4f
	mov esi, dword ptr [rax + 8*r14]
	mov dword ptr [rbx + 8*r14], esi
	mov esi, dword ptr [rax + 8*r14 + 4]
	mov dword ptr [rbx + 8*r14 + 4], esi
	inc r14
	jmp .Lfbf1f
.Lfbf4f:
	lea rsi, [rbp - 96]
	mov qword ptr [rsi], r15
	push 1
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	call call_native_guarded
.Lfbf67:
	mov eax, r14d
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size read_ped_worn_items, . - read_ped_worn_items
.endif

// Looks up an item's slot except for one special item hash, which gives zero.
.ifndef FROM_C_get_item_slot_unless_special
	.section .text.get_item_slot_unless_special,"ax",@progbits
	.globl get_item_slot_unless_special
	.type get_item_slot_unless_special,@function
get_item_slot_unless_special:
	cmp edi, 1412956220
	jne find_category_slot_index
	xor eax, eax
	ret
	.size get_item_slot_unless_special, . - get_item_slot_unless_special
.endif

// Looks up an item's text label and returns a pointer to it.
.ifndef FROM_C_get_item_label_text
	.section .text.get_item_label_text,"ax",@progbits
	.globl get_item_label_text
	.type get_item_label_text,@function
get_item_label_text:
	mov rdx, rsi
	mov dword ptr [rsi], 2
	test edi, edi
	je .Lfc021
	push rbp
	mov rbp, rsp
	mov esi, edi
	push 13
	pop rdi
	call get_data_table_record
	mov rcx, rax
	add rax, 4
	test rcx, rcx
	cmove rax, rcx
	pop rbp
	ret
.Lfc021:
	xor eax, eax
	ret
	.size get_item_label_text, . - get_item_label_text
.endif

// Merge sorts an array of item indices by their names.
.ifndef FROM_C_sort_item_indices_by_name
	.section .text.sort_item_indices_by_name,"ax",@progbits
	.globl sort_item_indices_by_name
	.type sort_item_indices_by_name,@function
sort_item_indices_by_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov r9d, esi
	mov rsi, qword ptr [rip + sorted_item_indices]
	mov r8, qword ptr [rip + item_name_strings]
	mov qword ptr [rbp - 96], rdi
	mov dword ptr [rbp - 52], edx
	lea eax, [r9 + rdi]
	mov rdi, qword ptr [rip + item_name_offsets]
	cdqe
	mov qword ptr [rbp - 104], rax
	mov qword ptr [rbp - 136], rsi
	mov qword ptr [rbp - 120], r8
	mov qword ptr [rbp - 128], rdi
.Lfc0e9:
	mov eax, r9d
	mov ecx, r9d
	cdq
	push 2
	pop r9
	idiv r9d
	inc ecx
	cmp ecx, 2
	jbe .Lfc279
	mov r9d, eax
	mov rax, qword ptr [rbp - 96]
	mov qword ptr [rbp - 144], r9
	lea r10d, [r9 + rax]
	movsxd rcx, r10d
	mov dword ptr [rbp - 56], r10d
.Lfc11b:
	cmp rcx, qword ptr [rbp - 104]
	jge .Lfc0e9
	mov qword ptr [rbp - 112], rcx
	movzx ecx, word ptr [rsi + 2*rcx]
	mov ebx, eax
	mov dword ptr [rbp - 48], eax
	movzx r11d, cx
	mov word ptr [rbp - 42], cx
	mov qword ptr [rbp - 80], r11
.Lfc13a:
	lea r12d, [r9 + rbx]
	cmp r12d, r10d
	jl .Lfc25d
	movsxd rcx, ebx
	movsx r13, word ptr [rdi + 2*r11]
	test r8, r8
	movzx r15d, word ptr [rsi + 2*rcx]
	setne al
	test r13, r13
	setns cl
	movzx edx, r15w
	movsx r14, word ptr [rdi + 2*rdx]
	mov qword ptr [rbp - 88], rdx
	test r14, r14
	setns dl
	and cl, al
	and dl, al
	cmp cl, 1
	jne .Lfc237
	test dl, dl
	je .Lfc237
	mov qword ptr [rbp - 152], rbx
	mov ebx, dword ptr [rbp - 52]
	add r13, r8
	lea rdx, [rbp - 72]
	lea rcx, [rbp - 68]
	mov word ptr [rbp - 44], r15w
	add r14, r8
	mov rdi, r13
	mov esi, ebx
	call split_name_number_suffix
	mov rdi, r14
	mov esi, ebx
	lea rdx, [rbp - 64]
	lea rcx, [rbp - 60]
	call split_name_number_suffix
	movsxd rdi, dword ptr [rbp - 72]
	movsxd rsi, dword ptr [rbp - 64]
	mov r15d, dword ptr [rbp - 60]
	mov ebx, dword ptr [rbp - 68]
	add rdi, r13
	add rsi, r14
	cmp ebx, r15d
	mov edx, r15d
	cmovl edx, ebx
	call compare_text_ignoring_case
	test eax, eax
	jne .Lfc20b
	sub ebx, r15d
	mov eax, ebx
	jne .Lfc20b
	mov rdi, r13
	mov rsi, r14
	push -1
	pop rdx
	call compare_text_ignoring_case
	mov ecx, eax
	mov rax, qword ptr [rbp - 80]
	sub eax, dword ptr [rbp - 88]
	test ecx, ecx
	cmovne eax, ecx
.Lfc20b:
	movzx r15d, word ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 136]
	mov rdi, qword ptr [rbp - 128]
	mov r8, qword ptr [rbp - 120]
	mov r9, qword ptr [rbp - 144]
	mov r10d, dword ptr [rbp - 56]
	mov r11, qword ptr [rbp - 80]
	mov rbx, qword ptr [rbp - 152]
	jmp .Lfc249
.Lfc237:
	mov eax, r11d
	sub eax, dword ptr [rbp - 88]
	test dl, dl
	push 1
	pop rdx
	cmovne eax, edx
	test cl, cl
	jne .Lfc24d
.Lfc249:
	test eax, eax
	jns .Lfc25d
.Lfc24d:
	movsxd rax, r12d
	sub ebx, r9d
	mov word ptr [rsi + 2*rax], r15w
	jmp .Lfc13a
.Lfc25d:
	movzx ecx, word ptr [rbp - 42]
	movsxd rax, r12d
	mov word ptr [rsi + 2*rax], cx
	mov rcx, qword ptr [rbp - 112]
	mov eax, dword ptr [rbp - 48]
	inc rcx
	inc eax
	jmp .Lfc11b
.Lfc279:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sort_item_indices_by_name, . - sort_item_indices_by_name
.endif

// Counts items in a sorted range that belong to groups of three or more with the same base name.
.ifndef FROM_C_count_grouped_item_variants
	.section .text.count_grouped_item_variants,"ax",@progbits
	.globl count_grouped_item_variants
	.type count_grouped_item_variants,@function
count_grouped_item_variants:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, qword ptr [rip + sorted_item_indices]
	add esi, edi
	mov r12d, edi
	xor eax, eax
	mov dword ptr [rbp - 56], edx
	movsxd r14, esi
	mov dword ptr [rbp - 44], esi
.Lfc2b0:
	cmp r12d, dword ptr [rbp - 44]
	jge .Lfc307
	movsxd r15, r12d
	mov dword ptr [rbp - 52], eax
	mov dword ptr [rbp - 48], r12d
	lea rbx, [r15 + 1]
.Lfc2c4:
	cmp rbx, r14
	jge .Lfc2e9
	movzx edi, word ptr [r13 + 2*r15]
	movzx esi, word ptr [r13 + 2*rbx]
	mov edx, dword ptr [rbp - 56]
	call do_items_share_base_name
	inc r12d
	inc rbx
	test eax, eax
	jne .Lfc2c4
	jmp .Lfc2ed
.Lfc2e9:
	mov r12d, dword ptr [rbp - 44]
.Lfc2ed:
	mov eax, r12d
	sub eax, dword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 52]
	mov ecx, 0
	cmp eax, 3
	cmovl eax, ecx
	add edx, eax
	mov eax, edx
	jmp .Lfc2b0
.Lfc307:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size count_grouped_item_variants, . - count_grouped_item_variants
.endif

// Tells whether two item names match apart from their number suffix.
.ifndef FROM_C_do_items_share_base_name
	.section .text.do_items_share_base_name,"ax",@progbits
	.globl do_items_share_base_name
	.type do_items_share_base_name,@function
do_items_share_base_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rcx, qword ptr [rip + item_name_offsets]
	mov r15d, edx
	mov eax, edi
	mov edx, esi
	movzx ebx, word ptr [rcx + 2*rax]
	mov rax, qword ptr [rip + item_name_strings]
	movzx ecx, word ptr [rcx + 2*rdx]
	test rax, rax
	mov esi, ebx
	setne dl
	or si, cx
	setns sil
	xor r14d, r14d
	and sil, dl
	cmp sil, 1
	jne .Lfc3c1
	add rbx, rax
	lea r13, [rbp - 56]
	movzx r12d, cx
	lea rdx, [rbp - 52]
	mov esi, r15d
	mov rdi, rbx
	mov rcx, r13
	add r12, rax
	call split_name_number_suffix
	lea rdx, [rbp - 48]
	lea rcx, [rbp - 44]
	mov rdi, r12
	mov esi, r15d
	call split_name_number_suffix
	mov edx, dword ptr [r13]
	test edx, edx
	je .Lfc3c1
	cmp edx, dword ptr [rbp - 44]
	jne .Lfc3c1
	movsxd rax, dword ptr [rbp - 52]
	add rbx, rax
	movsxd rax, dword ptr [rbp - 48]
	mov rdi, rbx
	add r12, rax
	mov rsi, r12
	call compare_text_ignoring_case
	xor r14d, r14d
	test eax, eax
	sete r14b
.Lfc3c1:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size do_items_share_base_name, . - do_items_share_base_name
.endif

// Splits a name into base length and trailing number.
.ifndef FROM_C_split_name_number_suffix
	.section .text.split_name_number_suffix,"ax",@progbits
	.globl split_name_number_suffix
	.type split_name_number_suffix,@function
split_name_number_suffix:
	xor r8d, r8d
.Lfc428:
	movzx eax, byte ptr [rdi + r8]
	test eax, eax
	je .Lfc44e
	cmp eax, 44
	je .Lfc44e
	add al, -58
	cmp al, -11
	ja .Lfc44e
	inc r8
	jmp .Lfc428
.Lfc441:
	mov eax, r8d
	cmp byte ptr [rdi + rax - 1], 32
	jne .Lfc457
	dec r8d
.Lfc44e:
	test r8d, r8d
	jg .Lfc441
	xor eax, eax
	jmp .Lfc45a
.Lfc457:
	mov eax, r8d
.Lfc45a:
	test esi, esi
	je .Lfc493
	xor esi, esi
	xor r9d, r9d
	mov r8d, eax
.Lfc466:
	test r8d, r8d
	jle .Lfc4cf
	mov r10d, r8d
	mov r11b, byte ptr [rdi + r10 - 1]
	lea r10d, [r9 + 1]
	cmp r11b, 32
	jne .Lfc483
	cmp r10d, 2
	je .Lfc4cc
.Lfc483:
	cmp r11b, 32
	cmovne r10d, r9d
	dec r8d
	mov r9d, r10d
	jmp .Lfc466
.Lfc493:
	mov eax, r8d
	xor esi, esi
	sar eax, 31
	andn eax, eax, r8d
	xor r8d, r8d
.Lfc4a3:
	cmp rax, rsi
	je .Lfc4d7
	mov r10b, byte ptr [rdi + rsi]
	lea r9d, [r8 + 1]
	cmp r10b, 32
	jne .Lfc4bc
	cmp r9d, 2
	je .Lfc4d5
.Lfc4bc:
	cmp r10b, 32
	cmovne r9d, r8d
	inc rsi
	mov r8d, r9d
	jmp .Lfc4a3
.Lfc4cc:
	mov esi, r8d
.Lfc4cf:
	sub eax, esi
	mov dword ptr [rdx], esi
	jmp .Lfc4da
.Lfc4d5:
	mov eax, esi
.Lfc4d7:
	and dword ptr [rdx], 0
.Lfc4da:
	mov dword ptr [rcx], eax
	ret
	.size split_name_number_suffix, . - split_name_number_suffix
.endif

// Composes the menu name of a clothing item, with a hex fallback when it has no label.
.ifndef FROM_C_build_clothing_item_name
	.section .text.build_clothing_item_name,"ax",@progbits
	.globl build_clothing_item_name
	.type build_clothing_item_name,@function
build_clothing_item_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14d, esi
	mov rbx, rdi
	lea rsi, [rbp - 56]
	mov edi, r14d
	call find_item_name_hash
	mov edi, eax
	mov r15d, eax
	call get_clean_item_text
	test rax, rax
	je .Lfc57a
	push 40
	pop rsi
	mov rdi, rbx
	mov rdx, rax
	call copy_text_escaping_markup
	mov edi, dword ptr [rbp - 56]
	test edi, edi
	je .Lfc76d
	cmp edi, r15d
	je .Lfc76d
	call get_clean_item_text
	test rax, rax
	je .Lfc76d
	mov r14, rax
	dec rbx
.Lfc545:
	cmp byte ptr [rbx + 1], 0
	lea rbx, [rbx + 1]
	jne .Lfc545
	lea rsi, [rip + text_2656ab]
	mov rdi, rbx
	call append_string
	push 30
	pop rsi
	mov rdi, rax
	mov rdx, r14
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp copy_text_escaping_markup
.Lfc57a:
	cmp dword ptr [rip + is_item_name_incomplete], 0
	je .Lfc5a0
	lea rsi, [rip + data_25fea9]
	mov rdi, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp append_string
.Lfc5a0:
	lea r12, [rbp - 52]
	xor edi, edi
	mov esi, r14d
	mov rdx, r12
	call get_data_table_record
	mov r15, rax
	xor eax, eax
	cmp dword ptr [r12], 1
	sete al
	or dword ptr [rip + is_item_name_incomplete], eax
	test r15, r15
	je .Lfc609
	mov edi, dword ptr [r15 + 4]
	call get_clean_item_text
	test rax, rax
	je .Lfc5ea
	push 40
	pop rsi
	mov rdi, rbx
	mov rdx, rax
	call copy_text_escaping_markup
	jmp .Lfc76d
.Lfc5ea:
	cmp byte ptr [r15 + 8], 0
	je .Lfc609
	add r15, 8
	lea rsi, [rbx + 41]
	mov rdi, rbx
	mov rdx, r15
	call copy_utf8_string
	jmp .Lfc76d
.Lfc609:
	cmp dword ptr [rip + is_item_name_incomplete], 0
	je .Lfc626
	lea rsi, [rip + data_25fea9]
	mov rdi, rbx
	call append_string
	jmp .Lfc76d
.Lfc626:
	mov eax, GAME_CODE_82DEB0
	mov edi, GAME_E95FB08
	mov esi, r14d
	mov dword ptr [rbp - 48], r14d
	call rax
	lea rcx, [rbx + 68]
	mov r13, rax
	lea r15, [rip + outfits_data_26c48c]
	xor r14d, r14d
	mov r12, rbx
	mov qword ptr [rbp - 64], rcx
.Lfc651:
	test r13, r13
	je .Lfc6b4
	cmp r14, 3
	jae .Lfc6b4
	mov esi, dword ptr [r15]
	mov rdi, r13
	lea rdx, [rbp - 44]
	call find_item_property
	test rax, rax
	je .Lfc6ab
	cmp dword ptr [rbp - 44], 0
	je .Lfc6ab
	mov edi, dword ptr [rax]
	lea rsi, [rbp - 52]
	call get_shop_item_label
	test rax, rax
	je .Lfc6ab
	mov rdi, r12
	lea rsi, [rbx + 68]
	mov rdx, rax
	call copy_utf8_string
	mov rdi, rax
	lea rsi, [rbx + 69]
	lea rdx, [rip + data_265711]
	call copy_utf8_string
	mov r12, rax
.Lfc6ab:
	inc r14
	add r15, 4
	jmp .Lfc651
.Lfc6b4:
	mov r14d, dword ptr [rbp - 48]
	cmp r12, rbx
	jne .Lfc743
	mov edi, r14d
	call get_item_category_hash
	mov edi, eax
	call find_item_info_record
	and dword ptr [rbp - 44], 0
	mov r15, rax
	xor eax, eax
	test r15, r15
	jne .Lfc6ec
	lea rdx, [rbp - 44]
	mov edi, r14d
	xor esi, esi
	call get_outfit_data_record
.Lfc6ec:
	mov ecx, eax
	shr ecx, 31
	or dword ptr [rip + is_item_name_incomplete], ecx
	test eax, eax
	jle .Lfc715
	mov eax, dword ptr [rbp - 44]
	and eax, 16383
	cmp eax, 514
	ja .Lfc715
	imul r15, rax, 20
	add r15, qword ptr [rip + item_info_records]
.Lfc715:
	test r15, r15
	je .Lfc77c
	mov rdi, r15
	call get_item_category_name
	mov rsi, qword ptr [rbp - 64]
	mov rdi, rbx
	mov rdx, rax
	call copy_utf8_string
	lea rsi, [rip + data_265711]
	mov rdi, rax
	call append_string
	mov r12, rax
.Lfc743:
	push 12
	pop rax
	lea rcx, [rip + a0123456789abcd_1]
.Lfc74d:
	test eax, eax
	js .Lfc768
	shrx edx, r14d, eax
	add eax, -4
	and edx, 15
	mov dl, byte ptr [rdx + rcx]
	mov byte ptr [r12], dl
	inc r12
	jmp .Lfc74d
.Lfc768:
	mov byte ptr [r12], 0
.Lfc76d:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lfc77c:
	lea rdi, [rip + aItem]
	lea r15, [rbx + 63]
	call translate_text
	mov rdi, rbx
	mov rsi, r15
	mov rdx, rax
	call copy_utf8_string
	mov rdi, rax
	mov esi, r14d
	call append_hex_number
	jmp .Lfc76d
	.size build_clothing_item_name, . - build_clothing_item_name
.endif

// Searches the game's item table for an item's name and tint label hashes.
.ifndef FROM_C_find_item_name_hash
	.section .text.find_item_name_hash,"ax",@progbits
	.globl find_item_name_hash
	.type find_item_name_hash,@function
find_item_name_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rsi
	mov ebx, edi
	push -1
	pop r15
	lea r12, [rip + outfits_data_26c4a0]
.Lfc7c2:
	mov edi, GAME_E0EDB10
	call read_game_global_pointer
	test rax, rax
	je .Lfc7ec
	mov rcx, qword ptr [rax + 272]
	and dword ptr [r14], 0
	test rcx, rcx
	je .Lfc7f0
	movzx eax, word ptr [rax + 280]
	dec eax
	jmp .Lfc7f5
.Lfc7ec:
	and dword ptr [r14], 0
.Lfc7f0:
	xor ecx, ecx
	mov eax, r15d
.Lfc7f5:
	xor edx, edx
.Lfc7f7:
	cmp edx, eax
	jg .Lfc81e
	lea esi, [rdx + rax]
	sar esi
	movsxd rdi, esi
	imul rdi, rdi, 48
	mov r8d, dword ptr [rcx + rdi]
	cmp r8d, ebx
	je .Lfc83e
	ja .Lfc818
	inc esi
	mov edx, esi
	jmp .Lfc7f7
.Lfc818:
	dec esi
	mov eax, esi
	jmp .Lfc7f7
.Lfc81e:
	xor eax, eax
.Lfc820:
	cmp rax, 48
	je .Lfc8ae
	lea rcx, [rax + 1]
	cmp dword ptr [r12 + 8*rax], ebx
	mov rax, rcx
	jne .Lfc820
	mov ebx, dword ptr [r12 + 8*rcx - 4]
	jmp .Lfc7c2
.Lfc83e:
	mov rax, qword ptr [rcx + rdi + 16]
	movzx ecx, word ptr [rcx + rdi + 24]
	cmp cx, 16
	push 16
	pop rdx
	cmovb edx, ecx
	xor r15d, r15d
	movzx ecx, dx
	xor edx, edx
.Lfc85a:
	test rax, rax
	je .Lfc896
	cmp edx, ecx
	jae .Lfc896
	cmp word ptr [rax + 16], 0
	je .Lfc88e
	mov esi, dword ptr [rax]
	cmp esi, 1930979378
	je .Lfc885
	cmp esi, 506634683
	jne .Lfc88e
	mov rsi, qword ptr [rax + 8]
	mov r15d, dword ptr [rsi]
	jmp .Lfc88e
.Lfc885:
	mov rsi, qword ptr [rax + 8]
	mov esi, dword ptr [rsi]
	mov dword ptr [r14], esi
.Lfc88e:
	inc edx
	add rax, 24
	jmp .Lfc85a
.Lfc896:
	mov edi, ebx
	call find_model_group_record
	test rax, rax
	je .Lfc8a9
	mov eax, dword ptr [rax + 8]
	test eax, eax
	jne .Lfc8b0
.Lfc8a9:
	mov eax, r15d
	jmp .Lfc8b0
.Lfc8ae:
	xor eax, eax
.Lfc8b0:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_item_name_hash, . - find_item_name_hash
.endif

// Returns an item label's text with case markup removed and applied.
.ifndef FROM_C_get_clean_item_text
	.section .text.get_clean_item_text,"ax",@progbits
	.globl get_clean_item_text
	.type get_clean_item_text,@function
get_clean_item_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	cmp edi, 3631609193
	jne .Lfc8de
	lea r13, [rip + aTopKnotHairTie]
	jmp .Lfc9ee
.Lfc8de:
	lea rbx, [rbp - 52]
	mov rsi, rbx
	call get_item_label_text
	mov r15, rax
	xor eax, eax
	cmp dword ptr [rbx], 1
	sete al
	or dword ptr [rip + is_item_name_incomplete], eax
	test r15, r15
	je .Lfc9eb
	push -12
	pop r13
	xor ebx, ebx
	mov r14, r15
.Lfc90d:
	cmp rbx, 59
	je .Lfc9e6
	movzx eax, byte ptr [r15 + rbx]
	cmp eax, 126
	je .Lfc92b
	test eax, eax
	je .Lfc9e6
	jmp .Lfc942
.Lfc92b:
	lea rdi, [r15 + rbx]
	lea rsi, [rip + aCaseLower]
	push 12
	pop rdx
	call compare_text_ignoring_case
	test eax, eax
	je .Lfc94d
.Lfc942:
	inc rbx
	inc r14
	dec r13
	jmp .Lfc90d
.Lfc94d:
	xor r12d, r12d
.Lfc950:
	lea rax, [rbx + r12]
	cmp rax, 68
	je .Lfc942
	movzx eax, byte ptr [r14 + r12 + 12]
	test eax, eax
	je .Lfc96e
	cmp eax, 126
	je .Lfc96e
	inc r12
	jmp .Lfc950
.Lfc96e:
	mov rax, r12
	sub rax, r13
	mov qword ptr [rbp - 48], rax
	cmp rax, 70
	ja .Lfc942
	lea rdi, [r14 + r12 + 12]
	lea rsi, [rip + aCaseEnd]
	push 10
	pop rdx
	call compare_text_ignoring_case
	test eax, eax
	jne .Lfc942
	lea r13, [rip + cleaned_item_text]
	mov rsi, r15
	mov rdx, rbx
	mov rdi, r13
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x8b,0x36,0xf0,0xff
.else
	.byte 0x67,0xe8,0x66,0x34,0xf0,0xff
.endif
	lea rax, [r14 + r12 + 22]
	push 58
	pop rcx
	mov r8, qword ptr [rbp - 48]
	sub ecx, r12d
.Lfc9bb:
	lea rdx, [rbx + 12]
	cmp rdx, r8
	jae .Lfca00
	movzx edx, byte ptr [r15 + rbx + 12]
	lea esi, [rdx - 65]
	lea edi, [rdx + 32]
	cmp sil, 26
	movzx esi, dil
	cmovae esi, edx
	inc ecx
	mov byte ptr [rbx + r13], sil
	inc rbx
	jmp .Lfc9bb
.Lfc9e6:
	mov r13, r15
	jmp .Lfc9ee
.Lfc9eb:
	xor r13d, r13d
.Lfc9ee:
	mov rax, r13
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lfca00:
	mov ecx, ecx
.Lfca02:
	cmp rcx, rbx
	je .Lfca1b
	mov dl, byte ptr [rax]
	test dl, dl
	je .Lfca19
	mov byte ptr [rbx + r13], dl
	inc rbx
	inc rax
	jmp .Lfca02
.Lfca19:
	mov ecx, ebx
.Lfca1b:
	mov byte ptr [rcx + r13], 0
	jmp .Lfc9ee
	.size get_clean_item_text, . - get_clean_item_text
.endif

// Looks up a label of type 8 for an item and returns its text.
.ifndef FROM_C_get_shop_item_label
	.section .text.get_shop_item_label,"ax",@progbits
	.globl get_shop_item_label
	.type get_shop_item_label,@function
get_shop_item_label:
	push rbp
	mov rbp, rsp
	mov rdx, rsi
	mov esi, edi
	push 8
	pop rdi
	call get_data_table_record
	lea rcx, [rax + 4]
	test rax, rax
	cmovne rax, rcx
	pop rbp
	ret
	.size get_shop_item_label, . - get_shop_item_label
.endif

// Returns the category name of an item entry, or a default Hair-based one.
.ifndef FROM_C_get_item_category_name
	.section .text.get_item_category_name,"ax",@progbits
	.globl get_item_category_name
	.type get_item_category_name,@function
get_item_category_name:
	mov rax, qword ptr [rip + item_info_records]
	xor esi, esi
	lea rcx, [rip + outfits_text_26c640]
.Lfcc7b:
	lea rdx, [rsi + 28]
	cmp rdx, 1092
	je .Lfcca1
	movzx esi, word ptr [rsi + rcx]
	imul r8, rsi, 20
	mov rsi, rdx
	add r8, rax
	cmp r8, rdi
	jne .Lfcc7b
	lea rax, [rdx + rcx - 26]
	ret
.Lfcca1:
	mov ecx, dword ptr [rdi + 8]
	lea rax, [rip + aHair]
	add rax, rcx
	ret
	.size get_item_category_name, . - get_item_category_name
.endif

// Finds a category hash in the category table and returns its slot byte.
.ifndef FROM_C_find_category_slot_index
	.section .text.find_category_slot_index,"ax",@progbits
	.globl find_category_slot_index
	.type find_category_slot_index,@function
find_category_slot_index:
	mov rcx, qword ptr [rip + item_info_records]
	xor edx, edx
	push -1
	pop rax
.Lfccbb:
	lea rsi, [rdx + 20]
	cmp rsi, 10320
	je .Lfccd5
	cmp dword ptr [rcx + rdx], edi
	mov rdx, rsi
	jne .Lfccbb
	movzx eax, byte ptr [rcx + rsi - 2]
.Lfccd5:
	ret
	.size find_category_slot_index, . - find_category_slot_index
.endif

// Returns 0, 1 or 2 by which protagonist model the ped is.
.ifndef FROM_C_get_protagonist_index_fccd6
	.section .text.get_protagonist_index_fccd6,"ax",@progbits
	.globl get_protagonist_index_fccd6
	.type get_protagonist_index_fccd6,@function
get_protagonist_index_fccd6:
	push rbp
	mov rbp, rsp
	call get_ped_model_key
	movabs rcx, -292211827658082467
	xor edx, edx
	movabs rsi, 7715711471892928598
	cmp rax, rcx
	setne dl
	xor ecx, ecx
	inc edx
	cmp rax, rsi
	cmovne ecx, edx
	mov eax, ecx
	pop rbp
	ret
	.size get_protagonist_index_fccd6, . - get_protagonist_index_fccd6
.endif

// Tells whether a saved key matches the ped's protagonist or model.
.ifndef FROM_C_is_model_of_protagonist
	.section .text.is_model_of_protagonist,"ax",@progbits
	.globl is_model_of_protagonist
	.type is_model_of_protagonist,@function
is_model_of_protagonist:
	test rsi, rsi
	je .Lfe322
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call get_ped_model_key
	cmp rbx, rax
	jne .Lfe325
	push 1
	pop rax
	jmp .Lfe338
.Lfe322:
	xor eax, eax
	ret
.Lfe325:
	mov rdi, r14
	call get_model_hash_by_handle
	mov rcx, rax
	xor eax, eax
	cmp rbx, rcx
	sete al
.Lfe338:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_model_of_protagonist, . - is_model_of_protagonist
.endif

// Tells whether a ped already has the chosen gender's model or body.
.ifndef FROM_C_get_ped_body_state
	.section .text.get_ped_body_state,"ax",@progbits
	.globl get_ped_body_state
	.type get_ped_body_state,@function
get_ped_body_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	mov rdi, rsi
	call get_entity_from_handle
	test rax, rax
	je .Lfe58b
	mov edi, dword ptr [rax + 156]
	mov r15, rax
	mov eax, GAME_CODE_4226D0
	call rax
	test rax, rax
	je .Lfe593
	mov r14, qword ptr [rax + 88]
	jmp .Lfe596
.Lfe58b:
	xor r14d, r14d
	xor r15d, r15d
	jmp .Lfe5a5
.Lfe593:
	xor r14d, r14d
.Lfe596:
	mov rdi, qword ptr [r15 + 32]
	call get_protagonist_index
	cmp eax, ebx
	sete r15b
.Lfe5a5:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lfe5d0
	mov ecx, dword ptr [r14]
	movzx eax, r15b
	mov edx, ebx
	lea rsi, [rip + data_2440e0]
	push 2
	pop rdi
	sub edi, eax
	xor eax, eax
	cmp ecx, dword ptr [rsi + 4*rdx]
	cmove eax, edi
	jmp .Lfe5d4
.Lfe5d0:
	movzx eax, r15b
.Lfe5d4:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_ped_body_state, . - get_ped_body_state
.endif

// Looks up a ped's appearance request for a body item and returns its record.
.ifndef FROM_C_find_ped_appearance_record
	.section .text.find_ped_appearance_record,"ax",@progbits
	.globl find_ped_appearance_record
	.type find_ped_appearance_record,@function
find_ped_appearance_record:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	vmovups ymm0, ymmword ptr [rip + outfits_block_244b80]
	mov eax, edi
	lea rcx, [rip + data_2440e0]
	lea rbx, [rbp - 64]
	mov ecx, dword ptr [rcx + 4*rax]
	lea rax, [rbp - 32]
	mov qword ptr [rax], rcx
	mov ecx, esi
	mov qword ptr [rax + 8], rcx
	vmovups ymmword ptr [rbx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_HANDLE_OF_PERSCHAR_OUTFIT
	mov rsi, rax
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rbx]
	movzx ecx, ax
	cmp rcx, 191
	ja .Lfe657
	shl ecx, 7
	shr eax, 16
	add rcx, GAME_B506570
	movzx edx, word ptr [rcx + 120]
	cmp eax, edx
	jne .Lfe657
	xor eax, eax
	cmp byte ptr [rcx + 122], 0
	cmovne rax, rcx
	jmp .Lfe659
.Lfe657:
	xor eax, eax
.Lfe659:
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size find_ped_appearance_record, . - find_ped_appearance_record
.endif

// Returns the item array and count of an appearance request record.
.ifndef FROM_C_get_request_item_array
	.section .text.get_request_item_array,"ax",@progbits
	.globl get_request_item_array
	.type get_request_item_array,@function
get_request_item_array:
	test rdi, rdi
	je .Lfe67e
	mov rax, qword ptr [rdi + 80]
	test rax, rax
	je .Lfe67e
	mov edx, dword ptr [rdi + 76]
	xor ecx, ecx
	cmp edx, 256
	cmovb ecx, edx
	jmp .Lfe682
.Lfe67e:
	xor eax, eax
	xor ecx, ecx
.Lfe682:
	mov dword ptr [rsi], ecx
	ret
	.size get_request_item_array, . - get_request_item_array
.endif

// Fills an appearance request from saved items and applies it to a ped.
.ifndef FROM_C_apply_saved_items_to_ped
	.section .text.apply_saved_items_to_ped,"ax",@progbits
	.globl apply_saved_items_to_ped
	.type apply_saved_items_to_ped,@function
apply_saved_items_to_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	vmovups ymm0, ymmword ptr [rip + outfits_block_244b80]
	mov r15, rsi
	mov ebx, edi
	vmovups ymmword ptr [rbp - 96], ymm0
	test rsi, rsi
	je .Lfe6c5
	cmp byte ptr [r15 + 123], 1
	jne .Lfe6c5
	cmp byte ptr [r15 + 124], 0
	jne .Lfe6c5
	cmp byte ptr [r15 + 125], 1
	mov r14, r15
	jne .Lfe6fc
.Lfe6c5:
	lea r14, [rbp - 96]
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	xor r12d, r12d
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	movzx r14d, word ptr [r14]
	cmp r14, 191
	ja .Lfe7fc
	shl r14d, 7
	add r14, GAME_B506570
.Lfe6fc:
	mov eax, GAME_CODE_401050
	mov edi, GAME_B4F8B50
	vzeroupper
	call rax
	mov eax, ebx
	and dword ptr [r14 + 76], 0
	mov dword ptr [rbp - 44], ebx
	xor r13d, r13d
	imul r12, rax, 2044
	mov qword ptr [rbp - 56], rax
	lea rbx, [r12 + 8]
.Lfe728:
	mov rax, qword ptr [rip + saved_item_sets]
	movsxd rcx, dword ptr [rax + r12]
	cmp r13, rcx
	jge .Lfe753
	add rax, rbx
	mov rdi, r14
	mov esi, dword ptr [rax + 8*r13 - 4]
	mov edx, dword ptr [rax + 8*r13]
	call append_item_to_list
	inc r13
	test eax, eax
	jne .Lfe728
.Lfe753:
	mov eax, GAME_CODE_401000
	mov edi, GAME_B4F8B50
	call rax
	cmp r14, r15
	je .Lfe7f8
	mov r15, qword ptr [rbp - 56]
	lea rcx, [rbp - 96]
	movabs rax, 627065227504
	lea rdx, [rip + data_2440e0]
	lea r12, [rbp - 128]
	mov ebx, dword ptr [rcx]
	mov r13d, dword ptr [rax + 4*r15]
	mov dword ptr [rax + 4*r15], 0
	mov eax, dword ptr [rdx + 4*r15]
	mov qword ptr [r12], rax
	mov qword ptr [r12 + 8], rbx
	mov qword ptr [r12 + 16], 1035335258
	push 3
	pop rdx
	mov edi, NATIVE_COPY_OUTFIT_COLLECTION_TO_PERSCHAR_OUTFIT
	mov rsi, r12
	call call_native_guarded
	mov qword ptr [r12], rbx
	push 1
	pop rdx
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	mov rsi, r12
	lea rcx, [rbp - 96]
	call call_native_guarded
	movabs rax, 627065227504
	mov esi, 1035335258
	mov dword ptr [rax + 4*r15], r13d
	mov edi, dword ptr [rbp - 44]
	call find_ped_appearance_record
	xor r12d, r12d
	cmp rax, r14
	sete r12b
	jmp .Lfe7fc
.Lfe7f8:
	push 1
	pop r12
.Lfe7fc:
	mov eax, r12d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_saved_items_to_ped, . - apply_saved_items_to_ped
.endif

// Checks whether an item list contains what the body type needs to be fully dressed.
.ifndef FROM_C_does_outfit_cover_body
	.section .text.does_outfit_cover_body,"ax",@progbits
	.globl does_outfit_cover_body
	.type does_outfit_cover_body,@function
does_outfit_cover_body:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, edi
	mov edi, edx
	mov r14, rsi
	mov dword ptr [rbp - 44], ecx
	xor esi, esi
	sar edi, 31
	andn ecx, edi, edx
	lea rdi, [rip + outfits_data_243788]
	push 1
	pop r15
.Lfe83b:
	cmp rcx, rsi
	je .Lfe85f
	mov r8d, dword ptr [r14 + 8*rsi]
	inc rsi
	cmp r8d, dword ptr [rdi + 4*rax]
	jne .Lfe83b
.Lfe84d:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lfe85f:
	movsxd r13, edx
	xor r15d, r15d
	xor ebx, ebx
.Lfe867:
	cmp rbx, r13
	jge .Lfe84d
	test r15d, r15d
	jg .Lfe84d
	mov r12d, dword ptr [r14 + 8*rbx]
	mov edi, r12d
	call get_item_category_key
	cmp eax, 931844364
	jne .Lfe8b3
	cmp r12d, 3882805708
	je .Lfe899
	push 1
	pop rcx
	cmp r12d, 3661738414
	jne .Lfe8bb
.Lfe899:
	cmp dword ptr [rbp - 44], 0
	je .Lfe8ae
	mov edi, r12d
	call get_item_category_hash
	push 1
	pop rcx
	test eax, eax
	jne .Lfe8bb
.Lfe8ae:
	mov ecx, r15d
	jmp .Lfe8bb
.Lfe8b3:
	cmp eax, 1
	sbb ecx, ecx
	or ecx, r15d
.Lfe8bb:
	inc rbx
	mov r15d, ecx
	jmp .Lfe867
	.size does_outfit_cover_body, . - does_outfit_cover_body
.endif

// Returns the category hash of a clothing item.
.ifndef FROM_C_get_item_category_key
	.section .text.get_item_category_key,"ax",@progbits
	.globl get_item_category_key
	.type get_item_category_key,@function
get_item_category_key:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14d, edi
	call get_item_category_hash
	mov ebx, eax
	test eax, eax
	jne .Lfe913
	lea rdx, [rbp - 20]
	mov edi, r14d
	xor esi, esi
	xor ebx, ebx
	call get_outfit_data_record
	cmp eax, 1
	jne .Lfe913
	mov eax, dword ptr [rbp - 20]
	and eax, 16383
	cmp eax, 514
	ja .Lfe910
	mov rcx, qword ptr [rip + item_info_records]
	imul rax, rax, 20
	mov ebx, dword ptr [rcx + rax]
	jmp .Lfe913
.Lfe910:
	push 1
	pop rbx
.Lfe913:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_item_category_key, . - get_item_category_key
.endif

// Copies the usable items of a request into a preset and checks it covers the body.
.ifndef FROM_C_filter_usable_outfit_items
	.section .text.filter_usable_outfit_items,"ax",@progbits
	.globl filter_usable_outfit_items
	.type filter_usable_outfit_items,@function
filter_usable_outfit_items:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea r12, [rbp - 48]
	mov r14d, edi
	mov rdi, rsi
	mov dword ptr [rbp - 44], edx
	mov rsi, r12
	call get_request_item_array
	mov r15, rax
	mov eax, r14d
	xor ebx, ebx
	imul r13, rax, 2044
	mov rax, qword ptr [rip + saved_item_sets]
	and dword ptr [rax + r13], 0
	mov eax, dword ptr [r12]
	mov ecx, eax
	sar ecx, 31
	andn r12d, ecx, eax
.Lfe96a:
	cmp r12, rbx
	je .Lfe9b4
	mov edi, dword ptr [r15 + 8*rbx]
	call get_item_category_key
	cmp eax, 2
	jb .Lfe988
	mov edi, eax
	call get_category_layer_value
	test eax, eax
	je .Lfe9af
.Lfe988:
	mov rcx, qword ptr [rip + saved_item_sets]
	mov eax, dword ptr [r15 + 8*rbx]
	movsxd rsi, dword ptr [rcx + r13]
	lea rdx, [rcx + r13]
	mov dword ptr [rdx + 8*rsi + 4], eax
	lea edi, [rsi + 1]
	mov eax, dword ptr [r15 + 8*rbx + 4]
	mov dword ptr [rcx + r13], edi
	mov dword ptr [rdx + 8*rsi + 8], eax
.Lfe9af:
	inc rbx
	jmp .Lfe96a
.Lfe9b4:
	mov rax, qword ptr [rip + saved_item_sets]
	mov ecx, dword ptr [rbp - 44]
	mov edi, r14d
	lea rsi, [rax + r13 + 4]
	mov edx, dword ptr [rsi - 4]
	call does_outfit_cover_body
	xor ecx, ecx
	test eax, eax
	setne cl
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size filter_usable_outfit_items, . - filter_usable_outfit_items
.endif

// Checks that clothes of another ped can be worn and starts copying them.
.ifndef FROM_C_start_copy_outfit_from_ped
	.section .text.start_copy_outfit_from_ped,"ax",@progbits
	.globl start_copy_outfit_from_ped
	.type start_copy_outfit_from_ped,@function
start_copy_outfit_from_ped:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	cmp dword ptr [rip + data_2d152c], 0
	jne .L10020c
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L10020c
	cmp dword ptr [rip + model_change_stage], 0
	jne .L10020c
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L10020c
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .L10020c
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .L10020c
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	je .L10023c
.L10020c:
	lea rbx, [rip + aOutfitUnavaila]
.L100213:
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
.L100226:
	call translate_text
	mov rdi, rax
	call show_refusal_message
	xor eax, eax
.L100235:
	add rsp, 40
	pop rbx
	pop rbp
	ret
.L10023c:
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .L10020c
	cmp dword ptr [rip + outfit_request_countdown], 0
	jne .L10020c
	cmp dword ptr [rip + outfit_file_request], 0
	jne .L10020c
	cmp dword ptr [rip + menu_command_code], 0
	jne .L10020c
	mov rax, qword ptr [rip + outfit_change_queue]
	mov ecx, dword ptr [rax + 1028]
	cmp ecx, dword ptr [rax + 1024]
	jl .L10020c
	mov rbx, rdi
	lea rdi, [rbp - 32]
	lea rsi, [rbp - 44]
	call get_player_position
	test eax, eax
	je .L10020c
	push 16
	pop rdi
	call take_button_press
	test eax, eax
	jne .L10020c
	lea rsi, [rbp - 32]
	mov rdi, rbx
	call merge_compatible_clothes
	test eax, eax
	je .L1002cf
	call count_already_worn_items
	mov rcx, qword ptr [rip + ready_outfit_data]
	mov dword ptr [rip + int_2e2b68], eax
	cmp eax, dword ptr [rcx + 2040]
	jne .L1002db
	lea rbx, [rip + aYouAlreadyWear]
	jmp .L100213
.L1002cf:
	lea rbx, [rip + aNoCompatibleCl]
	jmp .L100213
.L1002db:
	call save_default_player_outfit
	push 30
	pop rdi
	call save_player_outfit_slot
	test eax, eax
	je .L10030e
	lea rdi, [rbp - 32]
	push -7
	pop rsi
	call apply_outfit_to_ped
	test eax, eax
	je .L10030e
	mov dword ptr [rip + data_2d1654], 4294967289
	push 1
	pop rax
	jmp .L100235
.L10030e:
	lea rdi, [rip + aTheOutfitCopyF]
	jmp .L100226
	.size start_copy_outfit_from_ped, . - start_copy_outfit_from_ped
.endif

// Collects the target ped or all listed peds and dresses them in a look.
.ifndef FROM_C_start_dressing_peds
	.section .text.start_dressing_peds,"ax",@progbits
	.globl start_dressing_peds
	.type start_dressing_peds,@function
start_dressing_peds:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	cmp dword ptr [rip + dress_queue_position], 0
	mov rbx, rdi
	je .L10033a
	xor edi, edi
	call finish_dressing_peds
.L10033a:
	mov qword ptr [rip + peds_to_dress], rbx
	vmovd xmm0, dword ptr [rip + int_2e2b6c]
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2e1490], eax
	and qword ptr [rip + dress_queue_progress], 0
	vpslldq xmm0, xmm0, 12
	vmovdqu xmmword ptr [rip + dress_queue_position], xmm0
	mov eax, dword ptr [rip + dress_target_mode]
	cmp eax, 2
	jne .L10037e
	cmp dword ptr [rip + dress_bodyguard_number], 0
	je .L1003b9
.L10037e:
	cmp dword ptr [rip + dress_target_mode], 0
	je .L100423
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 60]
	call get_outfit_target_ped
	test eax, eax
	je .L100423
	vmovdqa xmm0, xmmword ptr [rbp - 48]
	vmovdqu xmmword ptr [rip + outfits_block_2e1158], xmm0
	mov dword ptr [rip + dress_queue_position], 1
	jmp .L10042c
.L1003b9:
	xor r14d, r14d
	lea r15, [rip + peds_to_dress]
.L1003c3:
	cmp r14d, 50
	je .L100423
	mov edi, r14d
	call get_bodyguard_slot
	mov rdi, rax
	call get_entity_from_handle
	test rax, rax
	je .L10041e
	mov edi, r14d
	call get_bodyguard_slot
	movsxd rcx, dword ptr [rip + dress_queue_position]
	mov rax, qword ptr [rax]
	mov edi, r14d
	shl rcx, 4
	mov qword ptr [rcx + r15 + 8], rax
	call get_bodyguard_slot
	movsxd rcx, dword ptr [rip + dress_queue_position]
	mov rax, qword ptr [rax + 8]
	lea edx, [rcx + 1]
	shl rcx, 4
	mov dword ptr [rip + dress_queue_position], edx
	mov qword ptr [rcx + r15 + 16], rax
.L10041e:
	inc r14d
	jmp .L1003c3
.L100423:
	cmp dword ptr [rip + dress_queue_position], 0
	je .L100441
.L10042c:
	test rbx, rbx
	je .L100476
	mov rdi, rbx
	shr rdi, 32
	call is_model_allowed
	test eax, eax
	je .L100467
.L100441:
	and qword ptr [rip + peds_to_dress], 0
	lea rdi, [rip + aNoPedToDress]
	call translate_text
	mov rdi, rax
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp finish_dressing_peds
.L100467:
	push 1
	pop rsi
	mov rdi, rbx
	call request_model_asset
	test eax, eax
	je .L100441
.L100476:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size start_dressing_peds, . - start_dressing_peds
.endif

// Builds the list of another ped's clothes that fit the target's build.
.ifndef FROM_C_merge_compatible_clothes
	.section .text.merge_compatible_clothes,"ax",@progbits
	.globl merge_compatible_clothes
	.type merge_compatible_clothes,@function
merge_compatible_clothes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, rsi
	mov rbx, rdi
	call get_entity_from_handle
	mov rdi, r15
	mov r12, rax
	call get_entity_from_handle
	mov r13, rax
	test r12, r12
	sete al
	test r13, r13
	sete cl
	or cl, al
	cmp r12, r13
	sete al
	xor r14d, r14d
	or al, cl
	jne .L10068f
	mov rdi, r12
	call is_ped_safe_to_use
	test eax, eax
	je .L10068f
	mov rdi, r13
	call is_ped_safe_to_use
	test eax, eax
	je .L10068f
	mov r12, qword ptr [r12 + 32]
	mov r13, qword ptr [r13 + 32]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L10068f
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L10068f
	cmp dword ptr [r12 + 612], 4138141302
	jne .L10068f
	cmp dword ptr [r13 + 612], 4138141302
	jne .L10068f
	mov rdi, rbx
	call get_ped_model_key
	mov rdi, rax
	call is_model_allowed
	test eax, eax
	jne .L10068f
	mov rdi, r15
	call get_ped_model_key
	mov rdi, rax
	call is_model_allowed
	test eax, eax
	jne .L10068f
	xor eax, eax
	test byte ptr [r13 + 660], 4
	mov r12, qword ptr [rip + ready_outfit_data]
	mov rdi, r15
	sete al
	mov dword ptr [rbp - 44], eax
	call get_ped_model_key
	mov qword ptr [r12 + 2056], rax
	and dword ptr [r12 + 2048], 0
	and qword ptr [r12 + 2040], 0
	mov rdi, rbx
	mov rsi, qword ptr [rip + worn_item_buffer]
	call read_worn_items
	mov ecx, eax
	xor r13d, r13d
	sar ecx, 31
	andn eax, ecx, eax
	shl rax, 4
	mov qword ptr [rbp - 56], rax
.L1005c3:
	cmp qword ptr [rbp - 56], r13
	je .L10066f
	cmp dword ptr [r12 + 2040], 255
	jge .L10066f
	mov rax, qword ptr [rip + worn_item_buffer]
	mov ebx, dword ptr [rax + r13]
	test ebx, ebx
	je .L100666
	mov r14d, dword ptr [rax + r13 + 8]
	mov edi, r14d
	call get_item_slot_category
	test eax, eax
	je .L100666
	mov edi, GAME_E95FB08
	mov esi, ebx
	mov eax, GAME_CODE_82DEB0
	call rax
	test rax, rax
	je .L100666
	mov r15, rax
	cmp dword ptr [rax + 24], r14d
	jne .L100666
	mov edi, r14d
	call find_item_info_record
	test byte ptr [rax + 19], 4
	jne .L100636
	mov rdi, r15
	call classify_item_tags
	cmp eax, dword ptr [rbp - 44]
	jne .L100666
.L100636:
	movsxd rax, dword ptr [r12 + 2040]
	mov dword ptr [r12 + 8*rax], ebx
	mov rax, qword ptr [rip + worn_item_buffer]
	movsxd rcx, dword ptr [r12 + 2040]
	mov eax, dword ptr [rax + r13 + 4]
	lea edx, [rcx + 1]
	mov dword ptr [r12 + 2040], edx
	mov dword ptr [r12 + 8*rcx + 4], eax
.L100666:
	add r13, 16
	jmp .L1005c3
.L10066f:
	cmp qword ptr [r12 + 2056], 0
	je .L10068c
	xor r14d, r14d
	cmp dword ptr [r12 + 2040], 0
	setne r14b
	jmp .L10068f
.L10068c:
	xor r14d, r14d
.L10068f:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size merge_compatible_clothes, . - merge_compatible_clothes
.endif

// Counts how many of the chosen items the player already wears.
.ifndef FROM_C_count_already_worn_items
	.section .text.count_already_worn_items,"ax",@progbits
	.globl count_already_worn_items
	.type count_already_worn_items,@function
count_already_worn_items:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	lea rdi, [rbp - 32]
	lea rsi, [rbp - 44]
	call get_player_position
	xor ebx, ebx
	test eax, eax
	je .L1006d9
	mov rsi, qword ptr [rip + worn_item_buffer]
	lea rdi, [rbp - 32]
	call read_worn_items
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	jmp .L1006db
.L1006d9:
	xor eax, eax
.L1006db:
	mov rcx, qword ptr [rip + ready_outfit_data]
	mov rdx, qword ptr [rip + worn_item_buffer]
	xor esi, esi
.L1006eb:
	cmp rsi, rax
	je .L100735
	mov r8d, dword ptr [rcx + 2040]
	mov rdi, rsi
	shl rdi, 4
	add rdi, rdx
	mov r9d, r8d
	sar r9d, 31
	andn r8d, r9d, r8d
	xor r9d, r9d
.L100710:
	cmp r8, r9
	je .L100730
	mov r11d, dword ptr [rdi]
	xor r10d, r10d
	test r11d, r11d
	je .L100728
	cmp r11d, dword ptr [rcx + 8*r9]
	sete r10b
.L100728:
	add ebx, r10d
	inc r9
	jmp .L100710
.L100730:
	inc rsi
	jmp .L1006eb
.L100735:
	mov eax, ebx
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size count_already_worn_items, . - count_already_worn_items
.endif

// Logs and reports how many peds got the look.
.ifndef FROM_C_finish_dressing_peds
	.section .text.finish_dressing_peds,"ax",@progbits
	.globl finish_dressing_peds
	.type finish_dressing_peds,@function
finish_dressing_peds:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rip + peds_to_dress]
	test rdi, rdi
	je .L100786
	cmp dword ptr [rip + data_2e1480], 0
	je .L100776
	lea rsi, [rip + peds_to_dress]
	push 1
	pop rcx
	mov edi, ecx
	mov edx, ecx
	call hold_outfit_assets
	mov rdi, qword ptr [rip + peds_to_dress]
.L100776:
	xor esi, esi
	call request_model_asset
	mov rsi, qword ptr [rip + peds_to_dress]
	jmp .L100788
.L100786:
	xor esi, esi
.L100788:
	mov edx, dword ptr [rip + data_2e1480]
	mov ecx, dword ptr [rip + dress_queue_position]
	mov r8d, dword ptr [rip + dress_queue_progress]
	mov r9d, dword ptr [rip + data_2e148c]
	lea rdi, [rip + aPoLookXDOfDDre]
	xor eax, eax
	call write_log_line
	cmp dword ptr [rip + data_2e1480], 0
	je .L10080f
	mov eax, dword ptr [rip + data_2e148c]
	mov ecx, dword ptr [rip + dress_queue_progress]
	or ecx, eax
	je .L100805
	cmp dword ptr [rip + data_2e1484], 77
	lea rcx, [rip + aOnlyTheMenWere]
	lea rdx, [rip + aOnlyTheWomenWe]
	lea rdi, [rip + aItDidNotFitEve]
	cmove rdx, rcx
	test eax, eax
	cmove rdi, rdx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	cmp dword ptr [rip + data_2e1480], 0
	je .L10080f
.L100805:
	push 3
	pop rdi
	call play_ui_sound
	jmp .L100824
.L10080f:
	test rbx, rbx
	je .L100824
	mov rdi, rbx
	call set_game_text_translated
	mov rdi, rbx
	call show_refusal_message
.L100824:
	and dword ptr [rip + dress_queue_position], 0
	and qword ptr [rip + peds_to_dress], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size finish_dressing_peds, . - finish_dressing_peds
.endif

// Returns the record of an appearance request handle after validating it.
.ifndef FROM_C_get_appearance_request_record
	.section .text.get_appearance_request_record,"ax",@progbits
	.globl get_appearance_request_record
	.type get_appearance_request_record,@function
get_appearance_request_record:
	movzx ecx, di
	cmp ecx, dword ptr [GAME_B50656C]
	jae .L12c664
	shl ecx, 7
	shr edi, 16
	xor eax, eax
	movzx edx, word ptr [rcx + GAME_B5065E8]
	add rcx, GAME_B506570
	cmp edi, edx
	cmove rax, rcx
	ret
.L12c664:
	xor eax, eax
	ret
	.size get_appearance_request_record, . - get_appearance_request_record
.endif

// Unsure: thunk to an outfit helper.
.ifndef FROM_C_thunk_outfit_helper
	.section .text.thunk_outfit_helper,"ax",@progbits
	.globl thunk_outfit_helper
	.type thunk_outfit_helper,@function
thunk_outfit_helper:
	jmp does_clothing_item_exist
	.size thunk_outfit_helper, . - thunk_outfit_helper
.endif

// Unsure: sets a request flag only when no other action is running.
.ifndef FROM_C_request_outfit_change_if_idle
	.section .text.request_outfit_change_if_idle,"ax",@progbits
	.globl request_outfit_change_if_idle
	.type request_outfit_change_if_idle,@function
request_outfit_change_if_idle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	cmp dword ptr [rip + data_2d152c], 0
	jne .L1647e7
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L1647e7
	cmp dword ptr [rip + model_change_stage], 0
	jne .L1647e7
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L1647e7
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .L1647e7
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .L1647e7
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	je .L1647ee
.L1647e7:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
.L1647ee:
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .L1647e7
	cmp dword ptr [rip + outfit_request_countdown], 0
	jne .L1647e7
	cmp dword ptr [rip + outfit_file_request], 0
	jne .L1647e7
	cmp dword ptr [rip + menu_command_code], 0
	jne .L1647e7
	mov rax, qword ptr [rip + outfit_change_queue]
	mov ecx, dword ptr [rax + 1028]
	cmp ecx, dword ptr [rax + 1024]
	jl .L1647e7
	mov r14, rdi
	call has_free_task_slots
	test eax, eax
	je .L1647e7
	push -1
	pop rsi
	mov rdi, r14
	call apply_outfit_to_ped
	test eax, eax
	je .L1647e7
	mov dword ptr [rip + kept_look_state], 1
	push 1
	pop rbx
	jmp .L1647e7
	.size request_outfit_change_if_idle, . - request_outfit_change_if_idle
.endif

// Checks whether any look change is still pending.
.ifndef FROM_C_is_outfit_change_busy
	.section .text.is_outfit_change_busy,"ax",@progbits
	.globl is_outfit_change_busy
	.type is_outfit_change_busy,@function
is_outfit_change_busy:
	cmp dword ptr [rip + menu_command_code], 0
	push 1
	pop rax
	jne .L18d9e2
	cmp dword ptr [rip + outfit_file_request], 0
	jne .L18d9e2
	cmp dword ptr [rip + outfit_request_countdown], 0
	jne .L18d9e2
	cmp dword ptr [rip + model_change_stage], 0
	jne .L18d9e2
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L18d9e2
	cmp dword ptr [rip + pending_character_swap_steps], 0
	je .L18d9e3
.L18d9e2:
	ret
.L18d9e3:
	xor eax, eax
	cmp dword ptr [rip + outfit_apply_stage], 0
	setne al
	ret
	.size is_outfit_change_busy, . - is_outfit_change_busy
.endif

// Puts the saved look back, or says it cannot.
.ifndef FROM_C_restore_previous_look
	.section .text.restore_previous_look,"ax",@progbits
	.globl restore_previous_look
	.type restore_previous_look,@function
restore_previous_look:
	push rbp
	mov rbp, rsp
	and dword ptr [rip + is_outfit_restore_pending], 0
	and dword ptr [rip + kept_look_state], 0
	lea rdi, [rip + outfit_changed_ped]
	call get_entity_from_handle
	test rax, rax
	je .L18da50
	mov rax, qword ptr [rip + outfit_config_data]
	cmp word ptr [rax + 506], 0
	je .L18da50
	mov rsi, qword ptr [rax + 496]
	lea rdi, [rip + outfit_changed_ped]
	call is_model_of_protagonist
	test eax, eax
	je .L18da50
	lea rdi, [rip + outfit_changed_ped]
	push 30
	pop rsi
	call apply_outfit_to_ped
	test eax, eax
	je .L18da50
	pop rbp
	ret
.L18da50:
	lea rdi, [rip + aTheOldLookCann]
	call translate_text
	mov rdi, rax
	pop rbp
	jmp show_refusal_message
	.size restore_previous_look, . - restore_previous_look
.endif

// Appends an outfit's name or a numbered fallback.
.ifndef FROM_C_append_outfit_name
	.section .text.append_outfit_name,"ax",@progbits
	.globl append_outfit_name
	.type append_outfit_name,@function
append_outfit_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, edx
	mov r14, rdi
	push 1
	pop rdi
	lea rdx, [rbp - 20]
	call get_data_table_record
	test rax, rax
	je .L1b7081
	add rax, 8
	mov rdi, r14
	mov rsi, rax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp copy_label_text
.L1b7081:
	mov edi, dword ptr [rbp - 20]
	cmp edi, 2
	jne .L1b70b4
	lea rdi, [rip + aOutfit]
	call translate_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	inc ebx
	mov rdi, rax
	mov esi, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp append_number
.L1b70b4:
	call get_data_status_text
	mov rdi, r14
	mov rsi, rax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp append_string
	.size append_outfit_name, . - append_outfit_name
.endif

// Returns the translated costume category name.
.ifndef FROM_C_get_costume_category_name
	.section .text.get_costume_category_name,"ax",@progbits
	.globl get_costume_category_name
	.type get_costume_category_name,@function
get_costume_category_name:
	cmp edi, 20
	je .L1b97b7
	test edi, edi
	jne .L1b97c3
	lea rdi, [rip + aCostumes]
	jmp translate_text
.L1b97b7:
	lea rdi, [rip + aMoreCharacters]
	jmp translate_text
.L1b97c3:
	movsxd rax, edi
	lea rcx, [rip + data_281fd0]
	lea rdi, [rip + data_27f670]
	movzx eax, byte ptr [rax + rcx]
	lea rcx, [rip + data_280940]
	movzx eax, word ptr [rcx + 2*rax]
	add rdi, rax
	jmp translate_text
	.size get_costume_category_name, . - get_costume_category_name
.endif

// Maps a flat list index to a category item id.
.ifndef FROM_C_get_wardrobe_item_by_index
	.section .text.get_wardrobe_item_by_index,"ax",@progbits
	.globl get_wardrobe_item_by_index
	.type get_wardrobe_item_by_index,@function
get_wardrobe_item_by_index:
	push rbp
	push r14
	push rbx
	xor ecx, ecx
	mov eax, 4294967295
	lea rdx, [rip + data_2729b0]
	lea rsi, [rip + data_281ff0]
	xor r10d, r10d
.L1b98e3:
	cmp rcx, 14
	je .L1b9989
	test edi, edi
	je .L1b9993
	imul r9, rcx, 12
	dec edi
	movzx r8d, word ptr [r9 + rdx]
	movzx r9d, word ptr [r9 + rdx + 2]
	add r9d, r8d
.L1b9909:
	cmp r8d, r9d
	jae .L1b9979
	test edi, edi
	je .L1b998e
	movsxd r10, r10d
	mov r11d, 128
	cmp r10d, 129
	cmovge r11d, r10d
.L1b9926:
	cmp r10, 127
	jg .L1b993e
	movzx ebx, byte ptr [r10 + rsi]
	cmp r8d, ebx
	jbe .L1b993b
	inc r10
	jmp .L1b9926
.L1b993b:
	mov r11d, r10d
.L1b993e:
	movsxd r14, r11d
	mov r10d, 128
	lea ebx, [rdi - 1]
	cmp r14d, 129
	cmovge r10d, r14d
.L1b9955:
	cmp r14, 127
	jg .L1b9972
	movzx ebp, byte ptr [r14 + rsi]
	cmp r8d, ebp
	jne .L1b996f
	sub ebx, 1
	jb .L1b9981
	inc r14
	jmp .L1b9955
.L1b996f:
	mov r10d, r14d
.L1b9972:
	inc r8d
	mov edi, ebx
	jmp .L1b9909
.L1b9979:
	inc rcx
	jmp .L1b98e3
.L1b9981:
	lea eax, [r11 + rdi + 255]
.L1b9989:
	pop rbx
	pop r14
	pop rbp
	ret
.L1b998e:
	mov eax, r8d
	jmp .L1b9989
.L1b9993:
	or ecx, 512
	mov eax, ecx
	jmp .L1b9989
	.size get_wardrobe_item_by_index, . - get_wardrobe_item_by_index
.endif
