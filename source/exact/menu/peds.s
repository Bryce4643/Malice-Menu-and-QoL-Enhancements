// The exact code of menu/peds.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Runs the options that act on nearby or selected peds each frame.
.ifndef FROM_C_update_ped_options
	.section .text.update_ped_options,"ax",@progbits
	.globl update_ped_options
	.type update_ped_options,@function
update_ped_options:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1960
	xor ebx, ebx
.L4f204:
	mov eax, dword ptr [rip + picked_entity_count]
	cmp ebx, 63
	jg .L4f26a
	cmp ebx, eax
	jge .L4f26a
	mov rdi, qword ptr [rip + picked_entity_list]
	movsxd r14, ebx
	shl r14, 4
	add rdi, r14
	call get_entity_from_handle
	test rax, rax
	jne .L4f266
	mov rax, qword ptr [rip + picked_entity_list]
	movsxd rcx, dword ptr [rip + picked_entity_count]
	dec ebx
	shl rcx, 4
	mov rcx, qword ptr [rax + rcx - 16]
	mov qword ptr [rax + r14], rcx
	movsxd rcx, dword ptr [rip + picked_entity_count]
	shl rcx, 4
	mov rcx, qword ptr [rax + rcx - 8]
	mov qword ptr [rax + r14 + 8], rcx
	dec dword ptr [rip + picked_entity_count]
.L4f266:
	inc ebx
	jmp .L4f204
.L4f26a:
	mov r15d, dword ptr [rip + pending_ped_action]
	lea eax, [r15 - 3]
	cmp eax, 124
	ja .L4f2a3
	cmp dword ptr [rip + nearby_ped_filter], 0
	je .L4f2ac
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + peds_int_2e2b40]
	cmp ecx, 9
	jb .L4f2ac
	mov dword ptr [rip + nearby_list_refresh_flags], 1
	jmp .L4f4f8
.L4f2a3:
	test r15d, r15d
	je .L4f4f8
.L4f2ac:
	mov dword ptr [rip + pending_ped_action], 0
	cmp r15d, 2
	je .L4f337
	cmp r15d, 1
	jne .L4f346
	mov rbx, qword ptr [rip + nearby_ped_list]
	mov r14, qword ptr [rip + picked_entity_list]
	xor r15d, r15d
.L4f2d7:
	movsxd rax, dword ptr [rip + nearby_ped_count]
	cmp r15, rax
	jge .L4f4f2
	mov eax, dword ptr [rip + picked_entity_count]
	cmp eax, 63
	jg .L4f4f2
	mov rdi, rbx
	call find_picked_vehicle_index
	test eax, eax
	jns .L4f32e
	mov rax, qword ptr [rbx]
	movsxd rcx, dword ptr [rip + picked_entity_count]
	shl rcx, 4
	mov qword ptr [r14 + rcx], rax
	mov rax, qword ptr [rbx + 8]
	movsxd rcx, dword ptr [rip + picked_entity_count]
	shl rcx, 4
	mov qword ptr [r14 + rcx + 8], rax
	inc dword ptr [rip + picked_entity_count]
.L4f32e:
	inc r15
	add rbx, 24
	jmp .L4f2d7
.L4f337:
	mov dword ptr [rip + picked_entity_count], 0
	jmp .L4f4f2
.L4f346:
	cmp r15d, 256
	jl .L4f384
	mov ecx, 256
	add ecx, dword ptr [rip + nearby_ped_count]
	cmp r15d, ecx
	jge .L4f384
	mov rax, qword ptr [rip + nearby_ped_list]
	imul rcx, r15, 24
	lea rdi, [rax + rcx - 6144]
	call toggle_picked_entity
.L4f377:
	push 3
	pop rdi
	call play_ui_sound
	jmp .L4f4f2
.L4f384:
	mov ecx, r15d
	and ecx, 4294966784
	cmp ecx, 1024
	je .L4f3a9
	cmp ecx, 512
	jne .L4f3b5
	mov dword ptr [rip + chosen_ped_voice_index], r15d
	jmp .L4f4f2
.L4f3a9:
	mov dword ptr [rip + chosen_ped_style_index], r15d
	jmp .L4f4f2
.L4f3b5:
	cmp r15d, 132
	je .L4f436
	cmp r15d, 129
	jne .L4f442
	mov rax, qword ptr [rip + picked_entity_list]
	mov edi, GAME_B4F6398
	lea r14, [rbp - 1856]
	vmovups xmm0, xmmword ptr [rax]
	vmovaps xmmword ptr [r14], xmm0
	call read_game_global_pointer
	mov rdi, r14
	mov rbx, rax
	call get_entity_from_handle
	mov ecx, dword ptr [rip + picked_entity_count]
	cmp ecx, 1
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L4f42a
	test rbx, rbx
	je .L4f4e6
	mov eax, dword ptr [rax + 156]
	and eax, 131071
	cmp byte ptr [rbx + rax], 5
	jb .L4f4e6
.L4f42a:
	lea rbx, [rip + aSelectOneLivin]
	jmp .L4f4c4
.L4f436:
	xor edi, edi
	call start_dressing_peds
	jmp .L4f4f2
.L4f442:
	mov ecx, r15d
	and ecx, -2
	cmp ecx, 130
	jne .L4f48f
	cmp r15d, 130
	jne .L52a7f
	mov eax, dword ptr [rip + picked_entity_count]
	cmp eax, 1
	jne .L56eb1
	lea rax, [rip + picked_entity_list]
.L4f473:
	mov rbx, qword ptr [rax]
	test rbx, rbx
	je .L56ebe
	mov rdi, rbx
	call get_entity_from_handle
	mov r15, rax
	jmp .L56ec3
.L4f48f:
	cmp r15d, 128
	jne .L52a96
	mov eax, dword ptr [rip + picked_entity_count]
	cmp eax, 1
	jne .L4f4bd
	mov rdi, qword ptr [rip + picked_entity_list]
	xor esi, esi
	call remember_ped_scale_target
	test eax, eax
	jne .L4f377
.L4f4bd:
	lea rbx, [rip + aSelectOneEligi]
.L4f4c4:
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
.L4f4d7:
	call translate_text
	mov rdi, rax
.L4f4df:
	call show_refusal_message
	jmp .L4f4f2
.L4f4e6:
	lea rdi, [rbp - 1856]
	call start_copy_outfit_from_ped
.L4f4f2:
	inc dword ptr [rip + game_native_call_count]
.L4f4f8:
	mov eax, dword ptr [rip + ped_action_wait_frames]
	xor r13d, r13d
	lea r14, [rbp - 240]
	lea r12, [rbp - 624]
	mov dword ptr [rbp - 64], eax
.L4f512:
	cmp r13d, eax
	jge .L4f74c
	movsxd rcx, r13d
	mov rax, qword ptr [rip + ped_record_table]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	mov rsi, r14
	imul r15, rcx, 40
	mov rcx, qword ptr [rax + r15 + 8]
	mov qword ptr [rbp - 240], rcx
	mov eax, dword ptr [rax + r15 + 16]
	vmovups ymmword ptr [rbp - 624], ymm0
	mov qword ptr [rbp - 232], rax
	push 2
	pop rdx
	mov rcx, r12
	vzeroupper
	call call_native_guarded
	mov rcx, qword ptr [rip + ped_record_table]
	test byte ptr [rbp - 624], 1
	lea rdi, [rcx + r15]
	jne .L4f598
	mov eax, dword ptr [rdi + 4]
	inc eax
	mov dword ptr [rdi + 4], eax
	cmp eax, 300
	ja .L4f6f9
	mov eax, dword ptr [rip + ped_action_wait_frames]
	inc r13d
	jmp .L4f512
.L4f598:
	add rdi, 24
	call get_entity_from_handle
	mov rcx, qword ptr [rip + ped_record_table]
	test rax, rax
	je .L4f6f9
	mov rax, qword ptr [rcx + r15 + 24]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_APPLY_INVENTORY_ITEM_TO_PED
	lea rsi, [rbp - 1856]
	mov qword ptr [rbp - 1856], rax
	mov rax, qword ptr [rcx + r15 + 32]
	mov qword ptr [rbp - 1848], rax
	mov rax, qword ptr [rcx + r15 + 8]
	mov qword ptr [rbp - 1840], rax
	mov eax, dword ptr [rcx + r15 + 16]
	vmovups ymmword ptr [rbp - 752], ymm0
	mov qword ptr [rbp - 1832], rax
	and qword ptr [rbp - 1824], 0
	push 5
	pop rdx
	lea rcx, [rbp - 752]
	vzeroupper
	call call_native_guarded
	test byte ptr [rbp - 752], 1
	push 1
	pop rax
	jne .L4f6b7
	cmp qword ptr [rip + peds_to_dress], 0
	je .L4f6a8
	mov rax, qword ptr [rip + ped_record_table]
	mov rsi, qword ptr [rip + worn_item_buffer]
	lea rdi, [rax + r15 + 24]
	call read_worn_items
	mov rdx, qword ptr [rip + ready_outfit_data]
	mov rsi, qword ptr [rip + worn_item_buffer]
	cdqe
	xor r9d, r9d
	movsxd rcx, dword ptr [rdx + 2040]
	mov edi, ecx
	sar edi, 31
	andn edi, edi, ecx
.L4f669:
	cmp r9, rdi
	je .L4f6ac
	mov r8, r9
	mov r9d, dword ptr [rdx + 8*r9]
	mov r11, rsi
	test r9d, r9d
	sete r10b
	xor ebx, ebx
.L4f681:
	cmp rbx, rax
	jge .L4f69c
	test r10b, 1
	jne .L4f69c
	cmp dword ptr [r11], r9d
	sete r10b
	inc rbx
	add r11, 16
	jmp .L4f681
.L4f69c:
	lea r9, [r8 + 1]
	test r10b, 1
	jne .L4f669
	jmp .L4f6af
.L4f6a8:
	xor eax, eax
	jmp .L4f6b7
.L4f6ac:
	mov r8, rdi
.L4f6af:
	xor eax, eax
	cmp r8, rcx
	setge al
.L4f6b7:
	mov rcx, qword ptr [rip + outfit_change_queue]
	mov edx, 1036
	add rcx, rdx
	cmp dword ptr [rip + dress_queue_position], 0
	lea rdx, [rip + data_2e1480]
	cmovne rcx, rdx
	add dword ptr [rcx], eax
	cmp dword ptr [rip + outfit_retry_schedule], 0
	je .L4f6f2
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 30
	mov dword ptr [rip + data_2d16b4], eax
.L4f6f2:
	mov rcx, qword ptr [rip + ped_record_table]
.L4f6f9:
	mov eax, dword ptr [rcx + r15]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	mov rsi, r14
	mov qword ptr [rbp - 240], rax
	push 1
	pop rdx
	mov rcx, r12
	call call_native_guarded
	movsxd rax, dword ptr [rip + ped_action_wait_frames]
	mov rcx, qword ptr [rip + ped_record_table]
	dec rax
	imul rdx, rax, 40
	mov dword ptr [rip + ped_action_wait_frames], eax
	mov rsi, qword ptr [rcx + rdx + 32]
	mov qword ptr [rcx + r15 + 32], rsi
	vmovups ymm0, ymmword ptr [rcx + rdx]
	vmovups ymmword ptr [rcx + r15], ymm0
	jmp .L4f512
.L4f74c:
	cmp dword ptr [rbp - 64], 0
	je .L4f7bf
	test eax, eax
	jne .L4f7bf
	mov rax, qword ptr [rip + outfit_change_queue]
	mov edx, dword ptr [rax + 1024]
	cmp dword ptr [rax + 1028], edx
	jl .L4f7bf
	cmp dword ptr [rip + dress_queue_position], 0
	jne .L4f7bf
	mov ecx, dword ptr [rax + 1032]
	mov esi, dword ptr [rax + 1036]
	lea rdi, [rip + aPoDOfDPedsDres]
	xor eax, eax
	vzeroupper
	call write_log_line
	mov rax, qword ptr [rip + outfit_change_queue]
	cmp dword ptr [rax + 1036], 0
	je .L4f7ab
	push 3
	pop rdi
	call play_ui_sound
	jmp .L4f7bf
.L4f7ab:
	lea rdi, [rip + aNoPedWasDresse]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L4f7bf:
	mov rax, qword ptr [rip + outfit_change_queue]
	xor ecx, ecx
	cmp dword ptr [rax + 1032], -2
	setne cl
	lea r15d, [rcx + rcx + 1]
.L4f7d7:
	test r15d, r15d
	jle .L4f987
	mov rax, qword ptr [rip + outfit_change_queue]
	mov ecx, dword ptr [rax + 1028]
	cmp ecx, dword ptr [rax + 1024]
	jge .L4f987
	cmp dword ptr [rip + ped_action_wait_frames], 16
	je .L4f987
	cmp dword ptr [rip + data_2d152c], 0
	jne .L4f987
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L4f987
	cmp dword ptr [rip + model_change_stage], 0
	jne .L4f987
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L4f987
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .L4f987
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .L4f987
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	jne .L4f987
	mov eax, dword ptr [rip + outfit_request_countdown]
	or eax, dword ptr [rip + outfit_apply_stage]
	jne .L4f987
	mov eax, dword ptr [rip + dress_queue_position]
	or eax, dword ptr [rip + menu_command_code]
	jne .L4f987
	vzeroupper
	call has_free_task_slots
	test eax, eax
	je .L4f987
	mov rax, qword ptr [rip + outfit_change_queue]
	movsxd rbx, dword ptr [rax + 1028]
	lea ecx, [rbx + 1]
	shl rbx, 4
	add rbx, rax
	mov dword ptr [rax + 1028], ecx
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L4f97f
	mov rdi, rax
	mov r14, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L4f8de
	mov rdi, rbx
	push 1
	pop rsi
	call reserve_look_record_slot
.L4f8de:
	mov rdi, r14
	call is_ped_safe_to_use
	test eax, eax
	je .L4f97f
	mov rax, qword ptr [rip + outfit_change_queue]
	mov rdi, rbx
	mov esi, dword ptr [rax + 1032]
	call apply_outfit_to_ped
	test eax, eax
	je .L4f97f
	cmp dword ptr [rip + outfit_request_countdown], 3
	jne .L4f968
	movsxd rcx, dword ptr [rip + ped_action_wait_frames]
	mov eax, dword ptr [rip + captured_outfit_header]
	mov rsi, qword ptr [rip + ped_record_table]
	imul rdx, rcx, 40
	mov dword ptr [rsi + rdx], eax
	vmovups xmm0, xmmword ptr [rip + captured_outfit_block]
	vmovups xmmword ptr [rsi + rdx + 8], xmm0
	and dword ptr [rsi + rdx + 4], 0
	mov rax, qword ptr [rbx]
	mov qword ptr [rsi + rdx + 24], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rsi + rdx + 32], rax
	and dword ptr [rip + outfit_request_countdown], 0
	and dword ptr [rip + kept_look_state], 0
	lea eax, [rcx + 1]
	mov dword ptr [rip + ped_action_wait_frames], eax
	jmp .L4f97f
.L4f968:
	mov rax, qword ptr [rip + outfit_change_queue]
	mov dword ptr [rip + kept_look_state], 1
	inc dword ptr [rax + 1036]
.L4f97f:
	dec r15d
	jmp .L4f7d7
.L4f987:
	mov rdi, qword ptr [rip + pending_dress_item]
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L4fabe
	mov qword ptr [rip + pending_dress_item], 0
	cmp dword ptr [rip + dress_queue_position], 0
	je .L4f9b9
	xor edi, edi
.L4f9b1:
	vzeroupper
	call finish_dressing_peds
.L4f9b9:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 624], ymm0
	vmovups ymmword ptr [rbp - 752], ymm0
	movsxd rdx, dword ptr [rip + pending_ped_row_action]
	mov rax, qword ptr [rip + player_ped_data_pointer]
	mov ecx, dword ptr [rax]
	test rdx, rdx
	setne sil
	test ecx, ecx
	sete dil
	and dil, sil
	cmp dil, 1
	jne .L4fa4e
	mov dword ptr [rip + pending_ped_row_action], 0
	imul rdx, rdx, 12
	lea rdi, [rip + chosen_nearby_ped_handle]
	vxorps xmm0, xmm0, xmm0
	mov rcx, qword ptr [rip + local_player_slot_table]
	mov rcx, qword ptr [rcx + rdx - 12]
	mov qword ptr [rax + 24], rcx
	vmovups xmmword ptr [rax + 4], xmm0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L4fdfb
	vmovaps xmm0, xmmword ptr [rip + chosen_nearby_ped_handle]
	mov rbx, qword ptr [rip + player_ped_data_pointer]
	vmovups xmmword ptr [rbx + 48], xmm0
	push 1
	pop rax
	jmp .L4fe14
.L4fa4e:
	cmp ecx, 1
	jne .L4fd29
	mov rcx, qword ptr [rax + 32]
	lea rsi, [rbp - 1856]
	mov qword ptr [rsi], rcx
	mov eax, dword ptr [rax + 40]
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	lea rbx, [rbp - 624]
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	test byte ptr [rbx], 1
	je .L4fef7
	mov rax, qword ptr [rip + player_ped_data_pointer]
	mov edi, NATIVE_HAS_MODEL_LOADED
	mov rsi, qword ptr [rax + 24]
	call call_native_one_argument
	test eax, eax
	je .L4fef7
	mov rax, qword ptr [rip + player_ped_data_pointer]
	mov dword ptr [rax], 2
	jmp .L4ff2c
.L4fabe:
	test rdi, rdi
	je .L4fad6
	mov qword ptr [rip + pending_dress_item], 0
	vzeroupper
	call start_dressing_peds
.L4fad6:
	cmp dword ptr [rip + dress_queue_position], 0
	je .L4f9b9
	cmp dword ptr [rip + ped_action_wait_frames], 0
	jne .L4f9b9
	cmp dword ptr [rip + data_2d152c], 0
	jne .L4f9b9
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L4f9b9
	cmp dword ptr [rip + model_change_stage], 0
	jne .L4f9b9
	test byte ptr [rip + is_model_change_locked], 1
	jne .L4f9b9
	cmp dword ptr [rip + is_redress_pending], 0
	jne .L4f9b9
	cmp dword ptr [rip + outfit_request_countdown], 0
	jne .L4f9b9
	vzeroupper
	call has_free_task_slots
	test eax, eax
	je .L4f9b9
	mov eax, dword ptr [rip + peds_data_2e147c]
	test eax, eax
	jne .L4fb5f
	and dword ptr [rip + data_2e1480], 0
.L4fb5f:
	cmp eax, dword ptr [rip + dress_queue_position]
	jge .L51c65
	mov rdi, qword ptr [rip + peds_to_dress]
	test rdi, rdi
	je .L4fb8a
	call is_asset_loaded
	test eax, eax
	je .L529ed
	mov eax, dword ptr [rip + peds_data_2e147c]
.L4fb8a:
	cdqe
	lea rcx, [rip + peds_to_dress]
	shl rax, 4
	lea rbx, [rax + rcx + 8]
	mov rdi, rbx
	call get_entity_from_handle
	xor r14d, r14d
	test rax, rax
	je .L576ee
	mov rdi, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L576ee
	xor r14d, r14d
	cmp qword ptr [rip + peds_to_dress], 0
	mov esi, 0
	je .L4fbf4
	mov rdi, rbx
	call get_entity_ped_gender
	cmp eax, dword ptr [rip + data_2e1484]
	jne .L52a68
	xor esi, esi
	cmp qword ptr [rip + peds_to_dress], 0
	setne sil
.L4fbf4:
	mov rdi, rbx
	call reserve_look_record_slot
	test eax, eax
	mov r15d, eax
	mov rax, qword ptr [rip + peds_to_dress]
	setns cl
	test rax, rax
	setne dl
	or dl, cl
	cmp dl, 1
	jne .L576ee
	test rax, rax
	jne .L4fc66
	movsxd rcx, r15d
	mov rax, qword ptr [rip + outfit_base_records]
	imul rcx, rcx, 160
	mov rdx, qword ptr [rax + rcx - 5520]
	mov qword ptr [rax + rcx - 5448], rdx
	vmovups ymm0, ymmword ptr [rax + rcx - 5584]
	vmovups ymm1, ymmword ptr [rax + rcx - 5552]
	vmovups ymmword ptr [rax + rcx - 5480], ymm1
	vmovups ymmword ptr [rax + rcx - 5512], ymm0
.L4fc66:
	mov rdi, rbx
	vzeroupper
	call is_look_record_still_fresh
	test eax, eax
	jne .L4f9b9
	mov rdi, qword ptr [rip + peds_to_dress]
	test rdi, rdi
	je .L570ef
	mov rsi, rbx
	call apply_ready_outfit_to_ped
	test eax, eax
	je .L576ee
	lea rax, [rbp - 1856]
	and dword ptr [rbp - 624], 0
	mov rsi, qword ptr [rip + worn_item_buffer]
	mov rdi, rbx
	and dword ptr [rax], 0
	call read_worn_items
	movsxd r12, eax
	push 8
	pop r13
	xor r14d, r14d
	xor r15d, r15d
.L4fcc6:
	cmp r15, r12
	jge .L57011
	test r14, r14
	jne .L57011
	mov rax, qword ptr [rip + worn_item_buffer]
	mov ecx, dword ptr [rax + r13]
	cmp ecx, 1150442493
	je .L4fcf3
	cmp ecx, 941036317
	jne .L4fd1d
.L4fcf3:
	mov esi, dword ptr [rax + r13 - 8]
	mov edi, GAME_E95FB08
	mov eax, GAME_CODE_82DEB0
	call rax
	mov rdi, rax
	mov esi, 978821372
	lea rdx, [rbp - 1856]
	call find_item_property
	mov r14, rax
	jmp .L4fd20
.L4fd1d:
	xor r14d, r14d
.L4fd20:
	inc r15
	add r13, 16
	jmp .L4fcc6
.L4fd29:
	xor r12d, r12d
	lea rbx, [rbp - 1856]
	push 5
	pop r14
	lea r15, [rbp - 240]
.L4fd3e:
	cmp ecx, 2
	jne .L4ff2c
	cmp r12d, 7
	ja .L4ff2c
	movsxd rcx, dword ptr [rax + 4]
	cmp ecx, dword ptr [rax + 8]
	jge .L4ff0e
	lea edx, [rcx + 1]
	shl rcx, 4
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rax + 4], edx
	lea rdi, [rax + rcx + 48]
	mov rcx, qword ptr [rdi]
	mov qword ptr [rbp - 1856], rcx
	mov rcx, qword ptr [rdi + 8]
	mov qword ptr [rbp - 1848], rcx
	mov rcx, qword ptr [rax + 32]
	mov qword ptr [rbp - 1840], rcx
	mov eax, dword ptr [rax + 40]
	vmovups ymmword ptr [rbp - 240], ymm0
	mov qword ptr [rbp - 1832], rax
	and qword ptr [rbp - 1824], 0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L4fdea
	mov rdi, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L4fdea
	mov edi, NATIVE_APPLY_INVENTORY_ITEM_TO_PED
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r15
	call call_native_guarded
	mov eax, dword ptr [rbp - 240]
	mov rcx, qword ptr [rip + player_ped_data_pointer]
	and eax, 1
	add dword ptr [rcx + 12], eax
.L4fdea:
	mov rax, qword ptr [rip + player_ped_data_pointer]
	inc r12d
	mov ecx, dword ptr [rax]
	jmp .L4fd3e
.L4fdfb:
	mov rdi, qword ptr [rip + player_ped_data_pointer]
	xor esi, esi
	add rdi, 48
	call get_nearby_ped_handles
	mov rbx, qword ptr [rip + player_ped_data_pointer]
.L4fe14:
	mov dword ptr [rbx + 8], eax
	mov eax, GAME_CODE_2EC0430
	xor esi, esi
	mov rdi, qword ptr [rbx + 24]
	call rax
	mov qword ptr [rbx + 32], rax
	mov dword ptr [rbx + 40], edx
	mov rbx, qword ptr [rip + player_ped_data_pointer]
	cmp dword ptr [rbx + 8], 0
	je .L4feb2
	mov rdi, qword ptr [rbx + 24]
	call find_item_table_index
	test eax, eax
	je .L4feb2
	cmp dword ptr [rbx + 32], 0
	je .L4feb2
	mov rax, qword ptr [rbx + 24]
	lea rsi, [rbp - 1856]
	mov qword ptr [rsi], rax
	and qword ptr [rsi + 8], 0
	push 2
	pop rdx
	lea rcx, [rbp - 624]
	mov edi, NATIVE_REQUEST_MODEL
	call call_native_guarded
	vmovups ymm0, ymmword ptr [rbp - 752]
	mov rdi, qword ptr [rip + player_ped_data_pointer]
	lea rdx, [rip + peds_data_2e2f30]
	mov eax, GAME_CODE_1D07E80
	xor esi, esi
	add rdi, 32
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call rax
	mov rax, qword ptr [rip + player_ped_data_pointer]
	mov dword ptr [rax], 1
	jmp .L4ff2c
.L4feb2:
	mov rsi, qword ptr [rbx + 24]
	mov edx, dword ptr [rbx + 8]
	mov rcx, qword ptr [rbx + 32]
	lea rdi, [rip + aPoChangeModelX]
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + player_ped_data_pointer]
	cmp dword ptr [rax + 8], 0
	je .L4ff18
	mov rdi, qword ptr [rax + 24]
	call find_item_table_index
	test eax, eax
	lea rax, [rip + aNotAPedModel]
	lea rdi, [rip + aThisModelHasNo]
	cmove rdi, rax
	jmp .L4ff1f
.L4fef7:
	mov rax, qword ptr [rip + player_ped_data_pointer]
	mov ecx, dword ptr [rax + 16]
	inc ecx
	mov dword ptr [rax + 16], ecx
	cmp ecx, 301
	jb .L4ff2c
.L4ff0e:
	vzeroupper
	call finish_model_change_on_peds
	jmp .L4ff2c
.L4ff18:
	lea rdi, [rip + aSelectPedsFirs]
.L4ff1f:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L4ff2c:
	cmp byte ptr [rip + walk_copy_state_bytes], 0
	je .L4ff46
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L4ffbd
.L4ff3e:
	vzeroupper
	call restore_copied_walk_style
.L4ff46:
	cmp dword ptr [rip + walk_copy_scheduled_value], 0
	je .L50040
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rip + int_2ceaf0]
	js .L50040
	lea rdi, [rip + walk_style_source_ped]
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L4fff5
	mov ecx, dword ptr [rip + walk_copy_scheduled_value]
	lea rbx, [rip + walk_style_source_ped]
	push 3
	pop r14
	mov edi, GAME_6C5DA80
	mov rsi, rbx
	mov edx, r14d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, GAME_6C62160
	mov ecx, 3496992350
	mov rsi, rbx
	mov edx, r14d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .L4fff7
.L4ffbd:
	lea rdi, [rbp - 1856]
	vzeroupper
	call get_player_ped
	test rax, rax
	je .L4ff46
	lea rsi, [rip + walk_style_source_ped]
	lea rdi, [rbp - 1856]
	call are_handles_equal
	test eax, eax
	je .L4ff3e
	jmp .L4ff46
.L4fff5:
	xor eax, eax
.L4fff7:
	mov esi, dword ptr [rip + walk_copy_scheduled_value]
	lea r8, [rip + peds_data_2546d1]
	lea rdx, [rip + data_24caa3]
	cmp eax, esi
	sete cl
	cmp byte ptr [rip + is_walk_copy_requested], 0
	setne dil
	cmove rdx, r8
	and dil, cl
	mov ecx, eax
	xor eax, eax
	mov byte ptr [rip + data_2ceaf5], dil
	lea rdi, [rip + aWalkCopyTypeXS]
	call write_log_line
	and dword ptr [rip + walk_copy_scheduled_value], 0
.L50040:
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 832]
	vzeroupper
	call get_player_position
	mov dword ptr [rbp - 252], eax
	test eax, eax
	je .L50075
	lea rdi, [rbp - 304]
	call get_entity_from_handle
	mov qword ptr [rbp - 248], rax
	jmp .L50080
.L50075:
	mov qword ptr [rbp - 248], 0
.L50080:
	push -1
	pop rax
	push 8
	pop rcx
	movabs r13, 5204221111037853696
	mov qword ptr [rbp - 312], rcx
	push 4
	pop rcx
	xor edx, edx
	mov dword ptr [rbp - 344], ecx
.L500a2:
	cmp rdx, 7
	je .L50f76
	lea rcx, [rip + peds_pointer_224460]
	mov qword ptr [rbp - 192], rdx
	mov rcx, qword ptr [rcx + 8*rdx]
	cmp dword ptr [rcx], 0
	je .L500d0
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L507ab
.L500d0:
	mov dword ptr [rbp - 264], eax
	mov rax, qword ptr [rbp - 192]
	xor ebx, ebx
	mov dword ptr [rbp - 368], 0
	imul r14, rax, 1032
	mov eax, eax
	mov qword ptr [rbp - 768], rax
	mov qword ptr [rbp - 128], r14
.L500fd:
	mov rdi, qword ptr [rip + ped_queue_table]
	movsxd rdx, dword ptr [rdi + r14 + 1024]
	cmp rbx, rdx
	jge .L50727
	mov qword ptr [rbp - 112], rbx
	add rdi, r14
	shl rbx, 4
	add rdi, rbx
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L5071b
	cmp dword ptr [rbp - 192], 6
	ja .L5071b
	mov rax, qword ptr [rbp - 768]
	mov r15, qword ptr [rip + ped_queue_table]
	lea rcx, [rip + jpt_50167]
	movsxd rax, dword ptr [rcx + 4*rax]
	add r15, r14
	add r15, rbx
	mov qword ptr [rbp - 96], r15
	add rax, rcx
	jmp rax
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r15
	push 3
	jmp .L50674
	xor r12d, r12d
.L5017b:
	cmp r12, 50
	je .L5071b
	imul rax, r12, 104
	mov rbx, qword ptr [rip + bodyguard_handle_list]
	mov rsi, r15
	add rbx, rax
	mov qword ptr [rbp - 80], rax
	mov rdi, rbx
	vzeroupper
	call are_handles_equal
	test eax, eax
	je .L50517
	mov eax, dword ptr [rip + ped_process_count]
	mov r14, qword ptr [rip + ped_saved_value_list]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 64], r12
	vmovups ymmword ptr [rbp - 624], ymm0
	mov ecx, eax
	sar ecx, 31
	andn r12d, ecx, eax
	push 16
	pop r15
	xor r13d, r13d
.L501db:
	cmp r12, r13
	je .L50501
	mov rdi, r14
	mov rsi, rbx
	vzeroupper
	call are_handles_equal
	test eax, eax
	jne .L50203
	inc r13
	add r15, 48
	add r14, 48
	jmp .L501db
.L50203:
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L5049d
	mov r14, qword ptr [rip + ped_saved_value_list]
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	push 3
	pop r12
	mov esi, r12d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_REMOVE_PED_FROM_GROUP
	push 2
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	mov r8d, dword ptr [r14 + r15]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH
	mov esi, r12d
	xor r9d, r9d
	call call_native_with_arguments
	xor r12d, r12d
.L50280:
	cmp r12, 13
	je .L502df
	mov rax, qword ptr [rbx]
	mov edi, NATIVE_SET_PED_COMBAT_ATTRIBUTES
	lea rsi, [rbp - 752]
	mov qword ptr [rbp - 752], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbp - 744], rax
	lea rax, [rip + peds_data_27144e]
	movzx eax, byte ptr [r12 + rax]
	mov qword ptr [rbp - 736], rax
	shrx eax, dword ptr [r14 + r15 + 4], r12d
	and eax, 1
	mov qword ptr [rbp - 728], rax
	push 4
	pop rdx
	lea rcx, [rbp - 624]
	call call_native_guarded
	inc r12
	jmp .L50280
.L502df:
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	mov r8d, dword ptr [r14 + r15 + 12]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_COMBAT_ABILITY
	push 3
	pop r12
	mov esi, r12d
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	mov r8d, dword ptr [r14 + r15 + 16]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_COMBAT_RANGE
	mov esi, r12d
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	mov r8d, dword ptr [r14 + r15 + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_COMBAT_MOVEMENT
	mov esi, r12d
	xor r9d, r9d
	call call_native_with_arguments
	mov r8d, dword ptr [r14 + r15 + 24]
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	cmp r8d, 100
	push 100
	pop rax
	cmovae r8d, eax
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_ACCURACY
	mov esi, r12d
	xor r9d, r9d
	call call_native_with_arguments
	mov rax, qword ptr [rbx]
	mov edi, NATIVE_SET_COMBAT_FLOAT
	lea rsi, [rbp - 240]
	mov qword ptr [rbp - 240], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbp - 232], rax
	mov qword ptr [rbp - 224], 8
	mov eax, dword ptr [r14 + r15 + 20]
	mov qword ptr [rbp - 216], rax
	push 4
	pop rdx
	lea rcx, [rbp - 624]
	call call_native_guarded
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	movzx r8d, byte ptr [r14 + r15 + 28]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov esi, r12d
	xor r9d, r9d
	call call_native_with_arguments
	movzx r9d, byte ptr [r14 + r15 + 29]
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	mov r8d, 222
	and r9d, 1
	push 4
	pop rsi
	call call_native_with_arguments
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	movzx eax, byte ptr [r14 + r15 + 29]
	and qword ptr [rsp], 0
	mov esi, 257
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	bextr r9d, eax, esi
	push 4
	pop rsi
	push 69
	pop r8
	call call_native_with_arguments
	mov rdi, rbx
	lea rsi, [rbp - 752]
	call get_ped_vehicle
	test rax, rax
	je .L5048c
	call has_free_task_slots
	test eax, eax
	je .L5048c
	mov rax, qword ptr [rbx]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_TASK_LEAVE_ANY_VEHICLE
	lea rsi, [rbp - 176]
	mov qword ptr [rbp - 176], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbp - 168], rax
	vmovaps xmmword ptr [rbp - 160], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 624]
	call call_native_guarded
	jmp .L5049d
.L5048c:
	call has_free_task_slots
	test eax, eax
	je .L5049d
	mov rdi, rbx
	call call_entity_task_native
.L5049d:
	mov rdi, qword ptr [rbp - 64]
	call release_guard_blip
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov rcx, qword ptr [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	and qword ptr [rax + rcx + 96], 0
	vmovups ymmword ptr [rax + rcx + 64], ymm0
	vmovups ymmword ptr [rax + rcx + 32], ymm0
	vmovups ymmword ptr [rax + rcx], ymm0
	imul rcx, r13, 48
	movsxd rdx, dword ptr [rip + ped_process_count]
	mov rax, qword ptr [rip + ped_saved_value_list]
	dec rdx
	mov dword ptr [rip + ped_process_count], edx
	imul rdx, rdx, 48
	vmovups ymm0, ymmword ptr [rax + rdx]
	vmovups ymm1, ymmword ptr [rax + rdx + 16]
	vmovups ymmword ptr [rax + rcx + 16], ymm1
	vmovups ymmword ptr [rax + rcx], ymm0
.L50501:
	mov r14, qword ptr [rbp - 128]
	mov r15, qword ptr [rbp - 96]
	mov r12, qword ptr [rbp - 64]
	movabs r13, 5204221111037853696
.L50517:
	inc r12
	jmp .L5017b
	mov edi, NATIVE_SET_ENTITY_VISIBLE
	mov rsi, r15
	push 3
	pop rdx
	push 1
	pop rcx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rdi, r15
	call get_entity_from_handle
	mov ebx, 0
	test rax, rax
	je .L50557
	mov rdi, rax
	mov eax, GAME_CODE_1A42400
	call rax
	mov rbx, rax
.L50557:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L506fc
	mov r12, qword ptr [rbx + 80]
	mov r15d, dword ptr [rbx + 72]
	cmp r15, 65
	mov rdi, r12
	setb r14b
	call is_valid_pointer
	and al, r14b
	xor r14d, r14d
	xor ecx, ecx
.L50587:
	cmp rcx, r15
	setb dl
	and dl, al
	cmp dl, 1
	jne .L506b2
	xor edx, edx
.L5059a:
	cmp rdx, 15
	ja .L505d3
	cmp r14d, 16
	jge .L505d3
	cmp byte ptr [r12 + rdx], 0
	js .L505ce
	cmp dword ptr [r12 + 8*rdx + 20], 1211702151
	jne .L505ce
	mov esi, dword ptr [r12 + 8*rdx + 16]
	movsxd rdi, r14d
	inc r14d
	or rsi, r13
	mov qword ptr [rbp + 8*rdi - 624], rsi
.L505ce:
	inc rdx
	jmp .L5059a
.L505d3:
	inc rcx
	add r12, 144
	jmp .L50587
	call has_free_task_slots
	test eax, eax
	je .L50687
	mov rdi, r15
	call call_entity_task_native
	jmp .L5071b
	mov rdi, r15
	call find_held_entity_index
	test eax, eax
	js .L5071b
	mov eax, eax
	mov rcx, qword ptr [rip + held_entity_states]
	imul rax, rax, 24
	and byte ptr [rcx + rax + 21], -5
	jmp .L5071b
	mov rax, qword ptr [r15]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 624], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rbp - 616], rax
	vmovaps xmmword ptr [rbp - 608], xmm0
	call has_free_task_slots
	test eax, eax
	je .L50687
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	lea rsi, [rbp - 624]
	push 4
	pop rdx
	lea rcx, [rbp - 752]
	call call_native_guarded
	jmp .L5071b
	mov edi, NATIVE_SET_PED_DRUNKNESS
	mov rsi, r15
	push 4
.L50674:
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .L5071b
.L50687:
	mov rax, qword ptr [rip + ped_queue_table]
	mov edx, dword ptr [rbp - 368]
	add rax, r14
	movsxd rcx, edx
	inc edx
	vmovups xmm0, xmmword ptr [rbx + rax]
	shl rcx, 4
	mov dword ptr [rbp - 368], edx
	vmovups xmmword ptr [rcx + rax], xmm0
	jmp .L5071b
.L506b2:
	mov eax, r14d
	add rbx, 16
	xor r12d, r12d
	sar eax, 31
	andn r15d, eax, r14d
.L506c4:
	cmp r15, r12
	je .L506e3
	mov rdx, qword ptr [rbp + 8*r12 - 624]
	mov rdi, rbx
	push 3
	pop rsi
	mov eax, GAME_CODE_3AD2390
	call rax
	inc r12
	jmp .L506c4
.L506e3:
	movsxd rsi, r14d
	lea rdi, [rip + aUnhideDKeys]
	xor eax, eax
	call write_log_line
	mov r14, qword ptr [rbp - 128]
	mov r15, qword ptr [rbp - 96]
.L506fc:
	mov rdx, qword ptr [r15]
	mov rcx, qword ptr [r15 + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_RESET_ENTITY_ALPHA
	push 2
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L5071b:
	mov rbx, qword ptr [rbp - 112]
	inc rbx
	jmp .L500fd
.L50727:
	test edx, edx
	sete al
	cmp dword ptr [rbp - 368], 0
	setne cl
	or cl, al
	jne .L50759
	lea rdi, [rip + aPmToggleDOffOn]
	xor eax, eax
	mov rsi, qword ptr [rbp - 192]
	vzeroupper
	call write_log_line
	mov rdi, qword ptr [rip + ped_queue_table]
.L50759:
	mov ecx, dword ptr [rbp - 368]
	test ecx, ecx
	mov dword ptr [rdi + r14 + 1024], ecx
	setne al
	and dword ptr [rdi + r14 + 1028], 0
	cmp qword ptr [rbp - 192], 4
	setne cl
	or cl, al
	jne .L5078b
	and dword ptr [rip + ped_process_count], 0
.L5078b:
	mov eax, dword ptr [rbp - 264]
.L50791:
	mov rdx, qword ptr [rbp - 192]
	add qword ptr [rbp - 312], 1032
	inc rdx
	jmp .L500a2
.L507ab:
	mov r8, qword ptr [rbp - 192]
	mov r15d, eax
	mov rdi, qword ptr [rip + ped_queue_table]
	imul rax, r8, 1032
	cmp dword ptr [rbp - 252], 0
	mov ecx, dword ptr [rdi + rax + 1028]
	mov qword ptr [rbp - 80], rax
	mov dword ptr [rdi + rax + 1028], 1
	je .L50807
	imul eax, r8d, 7
	add eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rsi
	div esi
	test edx, edx
	sete al
	cmp r8, 4
	setne dl
	test dl, al
	jne .L5080c
	test ecx, ecx
	je .L5080c
.L50807:
	mov eax, r15d
	jmp .L50791
.L5080c:
	mov r12, qword ptr [rbp - 192]
	mov r13, qword ptr [rbp - 80]
	xor ebx, ebx
.L50819:
	cmp ebx, dword ptr [rdi + r13 + 1024]
	jge .L50871
	movsxd r14, ebx
	add rdi, r13
	shl r14, 4
	add rdi, r14
	vzeroupper
	call get_entity_from_handle
	mov rdi, qword ptr [rip + ped_queue_table]
	test rax, rax
	jne .L5086d
	movsxd rcx, dword ptr [rdi + r13 + 1024]
	lea rax, [rdi + r13]
	dec ebx
	lea edx, [rcx - 1]
	shl rcx, 4
	mov dword ptr [rdi + r13 + 1024], edx
	vmovups xmm0, xmmword ptr [rcx + rax - 16]
	vmovups xmmword ptr [r14 + rax], xmm0
.L5086d:
	inc ebx
	jmp .L50819
.L50871:
	mov eax, r15d
	test r15d, r15d
	jns .L5088a
	lea rdi, [rbp - 1856]
	xor esi, esi
	vzeroupper
	call get_nearby_ped_handles
.L5088a:
	xor ecx, ecx
	cmp r12, 3
	mov dword ptr [rbp - 264], eax
	sete cl
	add dword ptr [rip + processed_ped_type_count], ecx
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
	mov qword ptr [rbp - 96], rcx
	xor ecx, ecx
.L508af:
	cmp rcx, qword ptr [rbp - 96]
	je .L50f67
	mov rax, rcx
	mov r14, r13
	mov qword ptr [rbp - 64], rcx
	shl rax, 4
	lea r13, [rbp + rax - 1856]
	mov rdi, r13
	vzeroupper
	call get_entity_from_handle
	mov rcx, qword ptr [rip + ped_queue_table]
	mov rbx, rax
	xor r12d, r12d
	mov eax, dword ptr [rcx + r14 + 1024]
	add rcx, qword ptr [rbp - 312]
	mov edx, eax
	sar edx, 31
	andn r14d, edx, eax
	shl r14, 4
.L50904:
	cmp r14, r12
	setne r15b
	je .L50928
	mov rdx, qword ptr [rcx + r12 - 8]
	cmp rdx, qword ptr [r13]
	jne .L50922
	mov rdx, qword ptr [rcx + r12]
	cmp rdx, qword ptr [r13 + 8]
	je .L5094a
.L50922:
	add r12, 16
	jmp .L50904
.L50928:
	test rbx, rbx
	je .L50d1a
	cmp rbx, qword ptr [rbp - 248]
	je .L50d1a
	xor edx, edx
	cmp eax, 63
	jle .L50963
	jmp .L50d1a
.L5094a:
	test rbx, rbx
	je .L50d1a
	push 1
	pop rdx
	cmp rbx, qword ptr [rbp - 248]
	je .L50d1a
.L50963:
	mov esi, dword ptr [rip + processed_ped_type_count]
	mov rax, qword ptr [rbp - 192]
	cmp eax, 6
	ja .L50a3b
	mov eax, eax
	lea rcx, [rip + jpt_50989]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r13
	push 3
	pop rdx
	push 1
	pop rcx
	jmp .L509d5
	cmp r14, r12
	je .L509c8
	and qword ptr [rsp], 0
	mov rdx, qword ptr [r13]
	mov rcx, qword ptr [r13 + 8]
	mov edi, NATIVE_IS_ENTITY_VISIBLE
	push 2
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	je .L50d1a
.L509c8:
	mov edi, NATIVE_SET_ENTITY_VISIBLE
	mov rsi, r13
	push 3
	pop rdx
	xor ecx, ecx
.L509d5:
	xor r8d, r8d
.L509d8:
	xor r9d, r9d
	call call_native_int
.L509e0:
	push 1
	pop rax
	jmp .L50cd4
	mov r14d, edx
	mov edi, GAME_6C38F80
	mov rsi, r13
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovd xmm0, eax
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	ja .L50c05
	mov rdi, rbx
	call is_entity_owned_by_online
	test eax, eax
	jne .L50c05
	mov edi, NATIVE_SET_PED_DRUNKNESS
	mov r8d, 1065353216
	mov rsi, r13
	push 4
	pop rdx
	push 1
	pop rcx
	jmp .L509d8
.L50a3b:
	mov dword ptr [rbp - 368], esi
	mov rdi, rbx
	lea rsi, [rbp - 176]
	mov dword ptr [rbp - 112], edx
	call get_entity_coords_2d
	mov rdi, qword ptr [rbp - 248]
	lea rsi, [rbp - 800]
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbp - 176]
	vmovss xmm1, dword ptr [rbp - 172]
	mov rdi, rbx
	vsubss xmm0, xmm0, dword ptr [rbp - 800]
	vsubss xmm1, xmm1, dword ptr [rbp - 796]
	vmovss dword ptr [rbp - 128], xmm0
	vmovss dword ptr [rbp - 768], xmm1
	call is_ped_safe_to_use
	test eax, eax
	je .L50cd1
	call has_free_task_slots
	test eax, eax
	je .L50cd1
	mov rdi, r13
	lea rsi, [rbp - 240]
	call get_ped_vehicle
	vmovss xmm3, dword ptr [rbp - 128]
	test rax, rax
	mov eax, dword ptr [rbp - 112]
	jne .L50cd4
	vmovss xmm0, dword ptr [rbp - 768]
	vmulss xmm0, xmm0, xmm0
	vfmadd213ss xmm3, xmm3, xmm0
	cmp r14, r12
	je .L50b0f
	mov eax, dword ptr [rbp - 368]
	cdq
	push 3
	pop rcx
	idiv ecx
	push 1
	pop rax
	test edx, edx
	jne .L50cd4
	vmovss xmm0, dword ptr [rip + int_240040]
	vucomiss xmm0, xmm3
	ja .L50cd4
.L50b0f:
	vmovss xmm0, dword ptr [rip + int_23ff6c]
	vbroadcastss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_2401d4]
	mov edi, NATIVE_TASK_GO_TO_ENTITY
	lea rsi, [rbp - 624]
	vcmpltss xmm0, xmm0, xmm3
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss xmm1, dword ptr [rip + int_23ffe0]
	vbroadcastss xmm2, dword ptr [rip + int_2407dc]
	vcmpltss xmm1, xmm1, xmm3
	vblendvps xmm0, xmm0, xmm2, xmm1
	vmovaps xmm2, xmmword ptr [r13]
	vmovaps xmm1, xmmword ptr [rbp - 304]
	vextractps eax, xmm0, 0
	vmovaps xmmword ptr [rbp - 608], xmm1
	vmovaps xmmword ptr [rbp - 624], xmm2
	or qword ptr [rbp - 592], -1
	mov qword ptr [rbp - 584], 1073741824
	mov qword ptr [rbp - 576], rax
	push 7
	pop rdx
	lea rcx, [rbp - 752]
	call call_native_guarded
	jmp .L509e0
	mov rdi, r13
	mov r14d, edx
	call find_held_entity_index
	test eax, eax
	js .L50bd5
	mov eax, eax
	mov rcx, qword ptr [rip + held_entity_states]
	imul rax, rax, 24
	test byte ptr [rcx + rax + 21], 4
	jne .L509e0
.L50bd5:
	mov rsi, qword ptr [rbp - 248]
	mov rdi, rbx
	call is_foreign_live_ped
	test eax, eax
	je .L50c05
	mov rdi, r13
	push 4
	pop rsi
	call hold_entity_state
	mov rdi, r13
	call find_held_entity_index
	not eax
	shr eax, 31
	jmp .L50cd4
.L50c05:
	mov eax, r14d
	jmp .L50cd4
	cmp r14, r12
	jne .L50d1a
	mov rdi, rbx
	call find_marked_ped_index
	test eax, eax
	js .L50c29
	mov edi, eax
	call release_guard_record
.L50c29:
	xor r15d, r15d
	xor r12d, r12d
.L50c2f:
	cmp r12, 50
	je .L50d1a
	mov rdi, qword ptr [rip + bodyguard_handle_list]
	add rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .L50d30
	inc r12
	add r15, 104
	jmp .L50c2f
	cmp r14, r12
	jne .L50d1a
	mov rdi, rbx
	call is_ped_safe_to_use
	test eax, eax
	je .L50d1a
	call has_free_task_slots
	test eax, eax
	je .L50d1a
	mov rdi, r13
	lea rsi, [rbp - 240]
	call get_ped_vehicle
	test rax, rax
	jne .L50d1a
	vmovaps xmm0, xmmword ptr [r13]
	mov edi, GAME_6D19D80
	lea rsi, [rbp - 624]
	vmovaps xmmword ptr [rbp - 624], xmm0
	or qword ptr [rbp - 608], -1
	push 3
	pop rdx
	lea rcx, [rbp - 752]
	call call_native_guarded
	xor r15d, r15d
	jmp .L509e0
.L50cd1:
	mov eax, dword ptr [rbp - 112]
.L50cd4:
	test r15b, r15b
	jne .L50d1a
	test eax, eax
	je .L50d1a
	mov rax, qword ptr [rip + ped_queue_table]
	mov rcx, qword ptr [rbp - 80]
	movsxd rcx, dword ptr [rax + rcx + 1024]
	cmp rcx, 63
	jg .L50d1a
	add rax, qword ptr [rbp - 80]
	mov rdx, qword ptr [r13]
	mov rsi, rcx
	inc ecx
	shl rsi, 4
	mov qword ptr [rax + rsi], rdx
	mov rdx, qword ptr [r13 + 8]
	mov dword ptr [rax + 1024], ecx
	mov qword ptr [rax + rsi + 8], rdx
.L50d1a:
	mov rcx, qword ptr [rbp - 64]
	mov eax, dword ptr [rbp - 264]
	mov r13, qword ptr [rbp - 80]
	inc rcx
	jmp .L508af
.L50d30:
	mov rdi, rbx
	call is_entity_type_state_three
	test eax, eax
	jne .L50d1a
	mov rdi, rbx
	call get_story_character_kind
	test eax, eax
	jne .L50d1a
	mov rdi, rbx
	call is_ped_safe_to_use
	test eax, eax
	je .L50d1a
	mov rdi, rbx
	call is_ped_mission_population
	test eax, eax
	jne .L50d1a
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_73A3C0
	call rax
	mov edi, dword ptr [rbx + 156]
	mov r14, rax
	mov eax, GAME_CODE_AC5720
	call rax
	vmovaps xmm0, xmmword ptr [r13]
	mov rbx, qword ptr [r13]
	mov rdi, r14
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 128], r14
	vmovaps xmmword ptr [rbp - 176], xmm0
	and qword ptr [rbp - 160], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 624], ymm0
	vzeroupper
	call is_valid_pointer
	test eax, eax
	mov eax, dword ptr [rip + ped_process_count]
	sete cl
	cmp eax, 50
	setge dl
	or dl, cl
	cmp dl, 1
	je .L50d1a
	cdqe
	mov rcx, qword ptr [rip + ped_saved_value_list]
	mov rdi, qword ptr [rbp - 128]
	imul rax, rax, 48
	mov qword ptr [rcx + rax], rbx
	mov rbx, qword ptr [rbp - 112]
	lea r14, [rcx + rax]
	mov rdx, qword ptr [r13 + 8]
	mov qword ptr [rcx + rax + 8], rdx
	and dword ptr [rcx + rax + 20], 0
	xor eax, eax
	xor ecx, ecx
.L50e01:
	cmp rcx, 13
	je .L50e34
	lea rdx, [rip + peds_data_27144e]
	movzx edx, byte ptr [rcx + rdx]
	mov esi, edx
	shr esi, 5
	shrx edx, dword ptr [rdi + 4*rsi + 5576], edx
	and edx, 1
	shlx edx, edx, ecx
	inc rcx
	or eax, edx
	mov dword ptr [r14 + 20], eax
	jmp .L50e01
.L50e34:
	mov eax, dword ptr [rdi + 5552]
	vmovss xmm1, dword ptr [rip + int_240138]
	mov dword ptr [r14 + 24], eax
	mov eax, dword ptr [rdi + 5604]
	mov dword ptr [r14 + 28], eax
	mov eax, dword ptr [rdi + 5608]
	mov dword ptr [r14 + 32], eax
	mov eax, dword ptr [rdi + 5704]
	mov dword ptr [r14 + 36], eax
	vmovss xmm0, dword ptr [rdi + 5936]
	mov rdi, rbx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x88,0xfb,0x1e,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xc9,0xfe,0x1e,0x00
.endif
	vcvttss2si rax, xmm0
	mov dword ptr [r14 + 40], eax
	call is_valid_pointer
	test eax, eax
	je .L50e94
	mov al, byte ptr [rbx + 16]
	shr al, 4
	and al, 1
	jmp .L50e96
.L50e94:
	xor eax, eax
.L50e96:
	lea rbx, [rbp - 176]
	mov byte ptr [r14 + 44], al
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	mov rsi, rbx
	push 2
	pop rdx
	lea rcx, [rbp - 624]
	call call_native_guarded
	mov eax, dword ptr [rbp - 624]
	mov edi, NATIVE_GET_PED_CONFIG_FLAG
	mov rsi, rbx
	mov dword ptr [r14 + 16], eax
	mov qword ptr [rbp - 160], 222
	push 3
	pop rdx
	lea rbx, [rbp - 624]
	mov rcx, rbx
	call call_native_guarded
	mov al, byte ptr [rbp - 624]
	mov edi, NATIVE_GET_PED_CONFIG_FLAG
	lea rsi, [rbp - 176]
	and al, 1
	mov byte ptr [r14 + 45], al
	and qword ptr [rbp - 624], 0
	mov qword ptr [rbp - 160], 69
	push 3
	pop rdx
	mov rcx, rbx
	call call_native_guarded
	mov al, byte ptr [rbp - 624]
	mov edi, r12d
	lea rsi, [rbp - 304]
	add al, al
	and al, 2
	or byte ptr [r14 + 45], al
	inc dword ptr [rip + ped_process_count]
	mov rax, qword ptr [r13]
	mov rcx, qword ptr [rip + bodyguard_handle_list]
	mov qword ptr [rcx + r15], rax
	mov rax, qword ptr [r13 + 8]
	mov qword ptr [rcx + r15 + 8], rax
	push 1
	pop rbx
	mov edx, ebx
	call equip_bodyguard
	xor r15d, r15d
	mov eax, ebx
	jmp .L50cd4
.L50f67:
	movabs r13, 5204221111037853696
	jmp .L50791
.L50f76:
	cmp dword ptr [rip + peds_int_2e2de4], 0
	je .L50f8b
	cmp dword ptr [rip + integrity_block_frame], 0
	sete al
	jmp .L50f8d
.L50f8b:
	xor eax, eax
.L50f8d:
	movzx eax, al
	cmp dword ptr [rip + peds_int_2e2de0], eax
	je .L50fea
	mov dword ptr [rip + peds_int_2e2de0], eax
	test eax, eax
	je .L50fd0
	and dword ptr [rip + peds_int_2e2dd8], 0
	mov dword ptr [rip + peds_int_2e2ddc], 0
	push 7
	pop rcx
	push 1
	pop r8
	mov edi, 2713680979
	xor esi, esi
	xor edx, edx
	xor r9d, r9d
	vzeroupper
	call request_animation_play
	jmp .L50fea
.L50fd0:
	cmp dword ptr [rip + animation_request_kind], 7
	jne .L50fea
	cmp dword ptr [rip + animation_request_state], 0
	je .L50fea
	vzeroupper
	call stop_running_animations
.L50fea:
	mov ecx, dword ptr [rip + peds_int_2e2dd8]
	mov eax, dword ptr [rip + peds_int_2e2ddc]
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L51030
	mov dword ptr [rip + peds_int_2e2ddc], 0
	test ecx, ecx
	je .L51074
	and dword ptr [rip + peds_int_2e2dd8], 0
.L51014:
	cmp dword ptr [rip + animation_request_kind], 7
	jne .L51074
	cmp dword ptr [rip + animation_request_state], 0
	je .L51074
	vzeroupper
	call stop_running_animations
	jmp .L51074
.L51030:
	cmp eax, ecx
	je .L51074
	mov dword ptr [rip + peds_int_2e2dd8], eax
	test eax, eax
	jle .L51014
	and dword ptr [rip + peds_int_2e2de0], 0
	mov dword ptr [rip + peds_int_2e2de4], 0
	cmp eax, 10
	jae .L51014
	lea rcx, [rip + peds_data_271490]
	mov edi, dword ptr [rcx + 4*rax]
	push 7
	pop rcx
	push 1
	pop r8
	xor esi, esi
	xor edx, edx
	xor r9d, r9d
	vzeroupper
	call request_animation_play
.L51074:
	mov eax, dword ptr [rip + first_ped_timer_count]
	xor r12d, r12d
.L5107d:
	cmp r12d, eax
	jge .L511f4
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov r14, qword ptr [rip + first_timed_ped_list]
	movsxd r13, r12d
	shl r13, 5
	cmp ecx, dword ptr [r14 + r13 + 20]
	js .L511ec
	add r14, r13
	mov rax, qword ptr [r14]
	mov qword ptr [rbp - 1856], rax
	vmovsd xmm0, qword ptr [r14 + 8]
	vmovss xmm1, dword ptr [r14 + 16]
	vmovlhps xmm0, xmm0, xmm1
	vmovups ymmword ptr [rbp - 1848], ymm0
	push 40
	pop rax
.L510cd:
	and qword ptr [rbp + rax - 1856], 0
	add rax, 8
	cmp rax, 64
	jne .L510cd
	vxorps xmm0, xmm0, xmm0
	mov rdi, r14
	vmovups ymmword ptr [rbp - 624], ymm0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L511c0
	lea rbx, [rbp - 1856]
	mov edi, NATIVE_HAS_PED_GOT_WEAPON
	mov rsi, rbx
	push 5
	pop rdx
	lea r15, [rbp - 624]
	mov rcx, r15
	call call_native_guarded
	test byte ptr [rbp - 624], 1
	jne .L5115c
	mov rcx, qword ptr [rip + first_timed_ped_list]
	mov eax, dword ptr [rip + first_ped_timer_count]
	mov dl, byte ptr [rcx + r13 + 24]
	inc dl
	mov byte ptr [rcx + r13 + 24], dl
	cmp dl, 12
	jae .L511c0
	mov edx, dword ptr [rip + menu_frame_counter]
	add rcx, r13
	add edx, 3
	mov dword ptr [rcx + 20], edx
	jmp .L511ec
.L5115c:
	mov edi, NATIVE_SET_ALLOW_ANY_WEAPON_DROP
	mov rsi, r14
	push 3
	pop rdx
	push 1
	pop rcx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovaps ymm0, ymmword ptr [rip + block_244d80]
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	mov rsi, rbx
	vmovups ymmword ptr [rbp - 1832], ymm0
	and qword ptr [rbp - 1800], 0
	push 8
	pop rdx
	mov rcx, r15
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rip + first_timed_ped_list]
	mov rdx, qword ptr [r14]
	lea rdi, [rip + aPmWeaponXDrawn]
	mov esi, dword ptr [rax + r13 + 16]
	xor eax, eax
	call write_log_line
.L511c0:
	movsxd rax, dword ptr [rip + first_ped_timer_count]
	mov rcx, qword ptr [rip + first_timed_ped_list]
	dec r12d
	dec rax
	mov rdx, rax
	mov dword ptr [rip + first_ped_timer_count], eax
	shl rdx, 5
	vmovups ymm0, ymmword ptr [rcx + rdx]
	vmovups ymmword ptr [rcx + r13], ymm0
.L511ec:
	inc r12d
	jmp .L5107d
.L511f4:
	cmp dword ptr [rip + second_ped_timer_count], 0
	je .L513b7
	vzeroupper
	call has_free_task_slots
	test eax, eax
	je .L513b7
	mov eax, dword ptr [rip + second_ped_timer_count]
	xor r15d, r15d
.L5121a:
	cmp r15d, eax
	jge .L513b7
	cmp dword ptr [rbp - 344], 0
	je .L513b7
	movsxd rdx, r15d
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov r14, qword ptr [rip + second_timed_ped_list]
	imul r13, rdx, 24
	cmp ecx, dword ptr [r14 + r13 + 16]
	js .L5130c
	add r14, r13
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .L512d9
	mov rdx, qword ptr [r14]
	mov rcx, qword ptr [r14 + 8]
	and qword ptr [rsp], 0
	mov r12, rax
	mov edi, NATIVE_GET_PED_HEALTH_STATE
	push 2
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rbx, rax
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	mov rsi, r14
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, eax
	mov qword ptr [rbp - 64], rax
	call get_player_info_byte
	mov qword ptr [rbp - 80], rbx
	cmp ebx, 4
	jg .L512d9
	mov rcx, qword ptr [rip + second_timed_ped_list]
	cmp byte ptr [rcx + r13 + 20], 2
	ja .L512d9
	mov rdi, r12
	mov ebx, eax
	call is_ped_safe_to_use
	test eax, eax
	je .L512d9
	mov rdi, r12
	call is_entity_type_state_three
	test eax, eax
	je .L51314
.L512d9:
	movsxd rax, dword ptr [rip + second_ped_timer_count]
	mov rcx, qword ptr [rip + second_timed_ped_list]
	dec r15d
	dec rax
	imul rdx, rax, 24
	mov dword ptr [rip + second_ped_timer_count], eax
	mov rsi, qword ptr [rcx + rdx + 16]
	mov qword ptr [rcx + r13 + 16], rsi
	vmovups xmm0, xmmword ptr [rcx + rdx]
	vmovups xmmword ptr [rcx + r13], xmm0
.L5130c:
	inc r15d
	jmp .L5121a
.L51314:
	mov rdi, r12
	call get_story_character_kind
	cmp dword ptr [rbp - 64], 1862763509
	je .L512d9
	test eax, eax
	jne .L512d9
	dec bl
	cmp bl, 1
	jbe .L512d9
	mov rax, qword ptr [r14]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_SET_ENTITY_HEALTH
	lea rsi, [rbp - 1856]
	mov qword ptr [rbp - 1856], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rbp - 1848], rax
	vmovups ymmword ptr [rbp - 1840], ymm0
	and qword ptr [rbp - 1808], 0
	push 7
	pop rdx
	lea rcx, [rbp - 624]
	vzeroupper
	call call_native_guarded
	mov rsi, qword ptr [r14]
	movsxd rdx, dword ptr [rbp - 80]
	lea rdi, [rip + aPmKillXStateDA]
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + second_timed_ped_list]
	inc byte ptr [rax + r13 + 20]
	mov ecx, dword ptr [rip + menu_frame_counter]
	dec dword ptr [rbp - 344]
	add ecx, 20
	mov dword ptr [rax + r13 + 16], ecx
	mov eax, dword ptr [rip + second_ped_timer_count]
	jmp .L5130c
.L513b7:
	mov rax, qword ptr [rip + peds_data_2e31a8]
	or rax, qword ptr [rip + delayed_task_ped_handle]
	je .L514b5
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rip + int_2e31b0]
	js .L514b5
	vzeroupper
	call has_free_task_slots
	test eax, eax
	je .L514b5
	lea rdi, [rip + delayed_task_ped_handle]
	call get_entity_from_handle
	mov r14, rax
	test rax, rax
	je .L5142c
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rip + delayed_task_ped_handle]
	mov rcx, qword ptr [rip + peds_data_2e31a8]
	push 2
	pop rsi
	mov edi, NATIVE_GET_PED_HEALTH_STATE
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rbx, rax
	jmp .L5142f
.L5142c:
	push 6
	pop rbx
.L5142f:
	cmp ebx, 4
	jg .L514a9
	cmp byte ptr [rip + byte_2e31b4], 2
	ja .L514a9
	mov rdi, r14
	call is_ped_safe_to_use
	test eax, eax
	je .L514a9
	vmovaps xmm0, xmmword ptr [rip + delayed_task_ped_handle]
	lea rsi, [rbp - 1856]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rsi + 16], ymm0
	and qword ptr [rsi + 48], 0
	push 7
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEALTH
	vzeroupper
	call call_native_no_result_buffer
	mov rsi, qword ptr [rip + delayed_task_ped_handle]
	movsxd rdx, ebx
	lea rdi, [rip + aSePedKillXStat]
	xor eax, eax
	call write_log_line
	inc byte ptr [rip + byte_2e31b4]
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 20
	mov dword ptr [rip + int_2e31b0], eax
	jmp .L514b5
.L514a9:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + delayed_task_ped_handle], xmm0
.L514b5:
	mov rax, qword ptr [rip + ped_parameter_copy_buffer]
	cmp dword ptr [rax + 1028], 0
	je .L516e6
	cmp dword ptr [rip + chaos_ped_behaviour_mode], 0
	jne .L516e6
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, dword ptr [rax + 1036]
	js .L516e6
	mov edi, GAME_B4F6398
	vzeroupper
	call read_game_global_pointer
	mov r15, rax
	mov rax, qword ptr [rip + ped_parameter_copy_buffer]
	xor ebx, ebx
	xor r13d, r13d
	xor r14d, r14d
	mov r12d, dword ptr [rax + 1028]
	add r12d, -3
.L51512:
	movsxd r8, dword ptr [rax + 1024]
	cmp r14, r8
	jge .L515be
	cmp r12d, 1
	jbe .L515be
	add rax, r13
	mov rdi, rax
	call get_entity_from_handle
	test rax, rax
	je .L515ab
	test r15, r15
	je .L51553
	mov eax, dword ptr [rax + 156]
	and eax, 131071
	cmp byte ptr [r15 + rax], 4
	ja .L515ab
.L51553:
	mov rsi, qword ptr [rip + ped_parameter_copy_buffer]
	cmp dword ptr [rsi + 1028], 5
	jne .L51586
	add rsi, r13
	mov edi, NATIVE_IS_ENTITY_ON_FIRE
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L515ab
	mov rsi, qword ptr [rip + ped_parameter_copy_buffer]
.L51586:
	mov rax, qword ptr [rsi + r13]
	mov rcx, qword ptr [rip + zombie_ped_list]
	movsxd rbx, ebx
	mov rdx, rbx
	inc ebx
	shl rdx, 4
	mov qword ptr [rcx + rdx], rax
	mov rax, qword ptr [rsi + r13 + 8]
	mov qword ptr [rcx + rdx + 8], rax
.L515ab:
	mov rax, qword ptr [rip + ped_parameter_copy_buffer]
	inc r14
	add r13, 16
	jmp .L51512
.L515be:
	cmp r12d, 2
	jae .L515e8
	cmp dword ptr [rax + 1032], 0
	jne .L515e8
	mov rdi, qword ptr [rip + zombie_ped_list]
	mov ecx, 1024
	mov rsi, rax
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov r8d, dword ptr [rax + 1024]
	mov ebx, r8d
.L515e8:
	mov edx, dword ptr [rax + 1032]
	test ebx, ebx
	mov esi, dword ptr [rax + 1028]
	sete cl
	cmp edx, 4
	setge dil
	or dil, cl
	je .L51628
	lea rdi, [rip + aPmNearbyActDDR]
	mov ecx, ebx
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + ped_parameter_copy_buffer]
	and dword ptr [rax + 1028], 0
	jmp .L516e6
.L51628:
	cmp esi, 1
	jne .L516a1
	mov rcx, qword ptr [rip + zombie_ped_list]
	mov rdi, qword ptr [rip + second_timed_ped_list]
	mov r8d, ebx
	sar r8d, 31
	andn r8d, r8d, ebx
	cmp r8d, 64
	push 64
	pop r9
	cmovge r8d, r9d
	add rcx, 8
	imul r8, r8, 24
	push 1
	pop r9
	xor r10d, r10d
.L51662:
	cmp r8, r10
	je .L516a1
	mov r11, qword ptr [rcx - 8]
	mov qword ptr [rdi + r10], r11
	mov r11, qword ptr [rcx]
	add rcx, 16
	mov qword ptr [rdi + r10 + 8], r11
	mov r11d, dword ptr [rip + menu_frame_counter]
	add r11d, 30
	mov dword ptr [rdi + r10 + 16], r11d
	mov byte ptr [rdi + r10 + 20], 0
	mov dword ptr [rip + second_ped_timer_count], r9d
	add r10, 24
	inc r9d
	jmp .L51662
.L516a1:
	inc edx
	xor ecx, ecx
	mov dword ptr [rax + 1032], edx
	mov dword ptr [rip + zombie_ped_count], ebx
	mov dword ptr [rip + chaos_ped_behaviour_mode], esi
	mov byte ptr [rip + peds_byte_2e31c8], cl
	mov byte ptr [rip + peds_byte_2e31c4], cl
	and dword ptr [rip + peds_int_2e31c0], 0
	and dword ptr [rip + peds_int_2e31bc], 0
	mov byte ptr [rip + peds_byte_2e31d0], cl
	mov ecx, dword ptr [rip + menu_frame_counter]
	add ecx, 60
	mov dword ptr [rax + 1036], ecx
.L516e6:
	mov rbx, qword ptr [rip + queued_ped_handles]
	mov ecx, dword ptr [rbx + 1024]
	test ecx, ecx
	je .L51854
	cmp dword ptr [rbx + 1028], ecx
	jge .L51756
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rbx + 1120]
	js .L51854
	mov eax, dword ptr [rbx + 1032]
	push 4
	pop r13
	cmp eax, 18
	je .L51ca6
	cmp eax, 19
	je .L51c9e
	cmp eax, 26
	jne .L51ca2
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 3
	pop rcx
	div ecx
	test edx, edx
	jne .L51854
	push 1
	jmp .L51ca4
.L51756:
	mov eax, ecx
	xor esi, esi
	sar eax, 31
	andn edx, eax, ecx
	xor eax, eax
.L51764:
	cmp rdx, rsi
	je .L5177e
	xor edi, edi
	cmp byte ptr [rbx + rsi + 1052], 3
	sete dil
	inc rsi
	add eax, edi
	jmp .L51764
.L5177e:
	test eax, eax
	je .L517b6
	mov edx, dword ptr [rbx + 1040]
	cmp edx, 2
	jg .L517b6
	inc edx
	mov dword ptr [rbx + 1040], edx
	and dword ptr [rbx + 1028], 0
	mov ecx, dword ptr [rip + menu_frame_counter]
	add ecx, 30
	mov dword ptr [rbx + 1120], ecx
	add dword ptr [rbx + 1044], eax
	jmp .L51854
.L517b6:
	mov esi, dword ptr [rbx + 1032]
	mov edx, dword ptr [rbx + 1036]
	mov r8d, dword ptr [rbx + 1044]
	mov r9d, dword ptr [rbx + 1048]
	mov dword ptr [rsp], eax
	lea rdi, [rip + aPmActionDOnDOf]
	xor eax, eax
	vzeroupper
	call write_log_line
	mov rax, qword ptr [rip + queued_ped_handles]
	cmp dword ptr [rax + 1032], 28
	jne .L51818
	cmp dword ptr [rax + 1036], 0
	je .L51818
	lea rdi, [rip + aPoliceCalledIt]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rax, qword ptr [rip + queued_ped_handles]
.L51818:
	cmp dword ptr [rax + 1036], 0
	je .L5182b
	push 3
	pop rdi
	call play_ui_sound
	jmp .L5183f
.L5182b:
	lea rdi, [rip + aNoPedTookTheAc]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L5183f:
	inc dword ptr [rip + game_native_call_count]
	mov rax, qword ptr [rip + queued_ped_handles]
	and qword ptr [rax + 1024], 0
.L51854:
	mov rdi, qword ptr [rip + current_ped_job_state]
	mov eax, dword ptr [rdi]
	cmp eax, 2
	je .L518c1
	cmp eax, 1
	jne .L519e4
	cmp dword ptr [GAME_C7757FC], 0
	je .L519e4
	and dword ptr [rdi], 0
	mov eax, dword ptr [GAME_C7757FC]
	cmp eax, 1
	jne .L519e4
	mov eax, GAME_C775810
.L51891:
	mov cl, byte ptr [rax]
	inc rax
	cmp cl, 32
	je .L51891
	xor edx, edx
	lea rsi, [rip + custom_plate_text]
.L518a4:
	test cl, cl
	je .L51957
	cmp rdx, 7
	ja .L51957
	mov byte ptr [rdx + rsi], cl
	mov cl, byte ptr [rax + rdx]
	inc rdx
	jmp .L518a4
.L518c1:
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rdi + 4]
	js .L519e4
	xor ebx, ebx
	push 8
	pop r13
	xor r14d, r14d
.L518d9:
	movsxd rcx, dword ptr [rdi + 1032]
	cmp r14, rcx
	jge .L5192c
	add rdi, r13
	vzeroupper
	call get_entity_from_handle
	xor r15d, r15d
	test rax, rax
	je .L51919
	mov rdi, rax
	mov r12, rax
	call is_entity_vehicle
	test eax, eax
	je .L51919
	mov rdi, r12
	lea rsi, [rip + custom_plate_text]
	call set_number_plate_text
	mov r15d, eax
.L51919:
	mov rdi, qword ptr [rip + current_ped_job_state]
	add ebx, r15d
	inc r14
	add r13, 16
	jmp .L518d9
.L5192c:
	lea rdi, [rip + aViPlateSOnDOfD]
	lea rsi, [rip + custom_plate_text]
	mov edx, ebx
	xor eax, eax
	vzeroupper
	call write_log_line
	test ebx, ebx
	je .L519c6
	push 3
	pop rdi
	call play_ui_sound
	jmp .L519da
.L51957:
	add rdi, 8
	mov byte ptr [rdx + rsi], 0
	vzeroupper
	call get_nearby_vehicle_handles
	mov rsi, qword ptr [rip + current_ped_job_state]
	mov dword ptr [rsi + 1032], eax
	push 8
	pop r14
	xor r15d, r15d
	push 2
	pop rbx
.L5197e:
	cdqe
	cmp r15, rax
	jge .L519b2
	add rsi, r14
	mov edi, NATIVE_RESET_VEHICLE_NUMBER_PLATE_TEXT
	mov edx, ebx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rsi, qword ptr [rip + current_ped_job_state]
	inc r15
	add r14, 16
	mov eax, dword ptr [rsi + 1032]
	jmp .L5197e
.L519b2:
	mov dword ptr [rsi], 2
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 8
	mov dword ptr [rsi + 4], eax
	jmp .L519e4
.L519c6:
	lea rdi, [rip + aNoPlateCouldBe]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L519da:
	mov rax, qword ptr [rip + current_ped_job_state]
	and dword ptr [rax], 0
.L519e4:
	cmp dword ptr [rip + has_fearless_list_changed], 0
	je .L51a01
	mov dword ptr [rip + has_fearless_list_changed], 0
	mov dword ptr [rip + is_first_ped_list_dirty], 1
.L51a01:
	mov r14d, dword ptr [rip + chosen_ped_voice_index]
	test r14, r14
	je .L52b3f
	mov dword ptr [rip + chosen_ped_voice_index], 0
	cmp r14d, 767
	jne .L51a39
	mov dword ptr [rip + nearby_vehicle_count], 0
	inc dword ptr [rip + game_native_call_count]
	jmp .L52b3f
.L51a39:
	lea eax, [r14 - 765]
	cmp eax, 1
	ja .L51af6
	xor ebx, ebx
	xor r15d, r15d
	xor r13d, r13d
.L51a51:
	movsxd rax, dword ptr [rip + picked_vehicle_count]
	cmp r13, rax
	jge .L51b63
	mov rdi, qword ptr [rip + nearby_vehicle_list]
	add rdi, r15
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L51aea
	mov rdi, rax
	mov r12, rax
	call is_entity_type_state_three
	test eax, eax
	je .L51aea
	cmp r14d, 765
	je .L51aa1
	mov rdi, r12
	xor esi, esi
	call get_vehicle_seat_occupant
	cmp eax, 131071
	jne .L51aea
.L51aa1:
	mov rax, qword ptr [rip + nearby_vehicle_list]
	lea rdx, [rbp - 624]
	mov edi, NATIVE_SET_VEHICLE_AS_NO_LONGER_NEEDED
	lea rsi, [rbp - 752]
	mov rcx, qword ptr [rax + r15]
	mov qword ptr [rbp - 624], rcx
	mov rax, qword ptr [rax + r15 + 8]
	mov qword ptr [rbp - 752], rdx
	mov qword ptr [rbp - 616], rax
	push 1
	pop rdx
	lea rcx, [rbp - 1856]
	call call_native_guarded
	inc ebx
.L51aea:
	inc r13
	add r15, 24
	jmp .L51a51
.L51af6:
	cmp r14d, 768
	jl .L51b7b
	mov eax, 768
	add eax, dword ptr [rip + picked_vehicle_count]
	cmp r14d, eax
	jge .L51c0f
	mov rbx, qword ptr [rip + nearby_vehicle_list]
	imul r14, r14, 24
	lea rdi, [rbx + r14 - 18432]
	vzeroupper
	call find_nearby_vehicle_index
	movsxd rcx, dword ptr [rip + nearby_vehicle_count]
	test eax, eax
	js .L529a5
	mov rdx, qword ptr [rip + picked_vehicle_handles]
	dec rcx
	mov eax, eax
	mov rsi, rcx
	shl rax, 4
	shl rsi, 4
	vmovups xmm0, xmmword ptr [rdx + rsi]
	vmovups xmmword ptr [rdx + rax], xmm0
	jmp .L529d4
.L51b63:
	lea rdi, [rip + aViReleasedDEmp]
	mov esi, ebx
	xor eax, eax
	vzeroupper
	call write_log_line
	jmp .L52b3f
.L51b7b:
	cmp r14d, 545
	jne .L51c0f
	lea rdi, [rbp - 1856]
	vzeroupper
	call get_nearby_vehicle_handles
	test eax, eax
	je .L52969
	mov rax, qword ptr [rip + current_ped_job_state]
	mov cl, byte ptr [rip + is_vehicle_task_running]
	mov eax, dword ptr [rax]
	test eax, eax
	jne .L52b17
	test cl, 1
	jne .L52b17
	cmp dword ptr [rip + is_ped_control_taken], 0
	jne .L52b17
	cmp dword ptr [GAME_C7757FC], 0
	je .L52a76
	lea rdi, [rip + aPlateText8Lett]
	call translate_text
	lea rsi, [rip + custom_plate_text]
	mov rdi, rax
	call show_two_line_text
	mov rcx, qword ptr [rip + current_ped_job_state]
	test eax, eax
	je .L52b0f
	mov dword ptr [rcx], 1
	jmp .L52b3f
.L51c0f:
	mov eax, r14d
	and eax, -64
	cmp eax, 512
	jne .L52b3f
	mov rax, qword ptr [rip + ped_order_queue]
	cmp dword ptr [rax + 1032], 26
	jne .L52905
	mov ecx, dword ptr [rax + 1028]
	cmp ecx, dword ptr [rax + 1024]
	jge .L52905
	lea rbx, [rip + aChangingModels]
	mov rdi, rbx
	vzeroupper
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .L5299d
.L51c65:
	cmp qword ptr [rip + peds_to_dress], 0
	lea rax, [rip + aNothingToReset]
	lea rcx, [rip + aNoCompatibleCl]
	lea rdi, [rip + aNotCutForThisB]
	cmove rcx, rax
	cmp dword ptr [rip + data_2e148c], 0
	cmove rdi, rcx
.L51c91:
	call translate_text
	mov rdi, rax
	jmp .L4f9b1
.L51c9e:
	push 6
	jmp .L51ca4
.L51ca2:
	push 8
.L51ca4:
	pop r13
.L51ca6:
	push 1
	pop r14
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	mov eax, 3496992350
	lea r12, [rbp - 304]
	add rax, -200662622
	mov qword ptr [rbp - 80], rax
	vmovaps xmmword ptr [rbp - 64], xmm0
.L51cce:
	test r13d, r13d
	jle .L51854
	movsxd r15, dword ptr [rbx + 1028]
	cmp r15d, dword ptr [rbx + 1024]
	jge .L51854
	xor eax, eax
	cmp dword ptr [rbx + 1040], 0
	movzx ecx, byte ptr [rbx + r15 + 1052]
	setne al
	lea eax, [rax + 2*rax]
	cmp eax, ecx
	je .L51d13
	inc r15d
	mov dword ptr [rbx + 1028], r15d
	jmp .L51cce
.L51d13:
	mov rax, r15
	shl rax, 4
	add rbx, rax
	mov rdi, rbx
	vzeroupper
	call get_entity_from_handle
	mov dil, 2
	test rax, rax
	je .L51e54
	mov qword ptr [rbp - 96], rax
	mov rax, qword ptr [rip + queued_ped_handles]
	mov rsi, r12
	lea r12, [rbp - 176]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r12
	mov r14d, dword ptr [rax + 1032]
	vmovups ymmword ptr [rbp - 752], ymm0
	vzeroupper
	call get_player_position
	xor edx, edx
	test eax, eax
	je .L51e36
	mov rdi, r12
	call get_entity_from_handle
	mov rsi, qword ptr [rbp - 96]
	cmp rsi, rax
	je .L51e46
	lea eax, [r14 - 6]
	lea r12, [rbp - 304]
	mov dil, 2
	cmp eax, 22
	ja .L524f2
	lea rcx, [rip + jpt_51DAD]
	xor edx, edx
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov rdi, rsi
	call is_ped_safe_to_use
	test eax, eax
	je .L528b6
	call has_free_task_slots
	test eax, eax
	je .L528b6
	lea rax, [rbp - 1840]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rax + 48], ymm0
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax], ymm0
	mov rax, qword ptr [rbx]
	mov qword ptr [rbp - 1856], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbp - 1848], rax
	cmp r14d, 26
	jne .L51e5b
	mov eax, r15d
	cdq
	push 3
	pop rcx
	idiv ecx
	lea rcx, [rip + peds_data_2714cc]
	mov edi, NATIVE_PLAY_PAIN
	vxorps xmm0, xmm0, xmm0
	movsxd rax, edx
	movzx eax, byte ptr [rax + rcx]
	mov qword ptr [rbp - 1840], rax
	vmovups xmmword ptr [rbp - 1832], xmm0
	push 5
	jmp .L52616
.L51e36:
	push 1
	pop r14
	lea r12, [rbp - 304]
	jmp .L52634
.L51e46:
	push 1
	pop r14
	lea r12, [rbp - 304]
	mov dil, 2
.L51e54:
	xor edx, edx
	jmp .L52637
.L51e5b:
	mov rdi, rbx
	lea rsi, [rbp - 624]
	vzeroupper
	call get_ped_vehicle
	test rax, rax
	jne .L51e7a
	mov rdi, rbx
	call call_entity_task_native
.L51e7a:
	lea eax, [r14 - 20]
	cmp eax, 4
	ja .L524fb
	lea rcx, [rip + jpt_51E95]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov eax, r15d
	cdq
	push 3
	pop rcx
	vmovaps ymm0, ymmword ptr [rip + block_244f80]
	idiv ecx
	lea rcx, [rip + peds_data_2714c0]
	mov edi, NATIVE_TASK_START_SCENARIO_IN_PLACE_HASH
	movsxd rax, edx
	mov eax, dword ptr [rcx + 4*rax]
	mov qword ptr [rbp - 1840], rax
	vmovups ymmword ptr [rbp - 1832], ymm0
	and qword ptr [rbp - 1800], 0
	push 8
	jmp .L52616
	mov rdi, rsi
	call is_entity_type_state_three
	mov rsi, qword ptr [rbp - 96]
	xor edx, edx
	mov dil, 2
	test eax, eax
	push 1
	pop r14
	jne .L52637
	mov rdi, rbx
	call revive_picked_ped
	jmp .L52199
	cmp dword ptr [rip + ped_spawn_group_size], 0
	push 1
	pop rax
	jle .L51f20
	mov ecx, dword ptr [rip + ped_spawn_group_size]
	cmp ecx, 6
	jg .L51f20
	movsxd rax, dword ptr [rip + ped_spawn_group_size]
.L51f20:
	lea rcx, [rip + data_271470]
	mov rdi, rbx
	mov esi, dword ptr [rcx + 4*rax]
	mov dword ptr [rbp - 96], esi
	call give_ped_weapon_by_hash
	test eax, eax
	push 1
	pop r14
	mov dil, 2
	mov edx, 0
	je .L52637
	movsxd rax, dword ptr [rip + first_ped_timer_count]
	mov edx, r14d
	cmp rax, 63
	jg .L52637
	mov rcx, qword ptr [rbx]
	mov rdx, qword ptr [rip + first_timed_ped_list]
	mov rsi, rax
	inc eax
	shl rsi, 5
	mov qword ptr [rdx + rsi], rcx
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [rdx + rsi + 8], rcx
	mov ecx, dword ptr [rbp - 96]
	mov dword ptr [rdx + rsi + 16], ecx
	mov ecx, dword ptr [rip + menu_frame_counter]
	add ecx, 15
	mov dword ptr [rdx + rsi + 20], ecx
	mov dword ptr [rip + first_ped_timer_count], eax
	mov byte ptr [rdx + rsi + 24], 0
	mov edx, r14d
	jmp .L52637
	mov rdi, rbx
	mov edx, 1269650476
	lea rcx, [rbp - 176]
	xor r8d, r8d
	call drop_object_on_target
	mov edx, eax
	jmp .L525af
	mov rax, qword ptr [rbx]
	vmovaps ymm0, ymmword ptr [rip + block_244b40]
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	lea rsi, [rbp - 1856]
	mov qword ptr [rbp - 1856], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbp - 1848], rax
	vmovups ymmword ptr [rbp - 1840], ymm0
	mov qword ptr [rbp - 1808], 1
	and qword ptr [rbp - 1800], 0
	push 8
	pop rdx
	lea rcx, [rbp - 752]
	vzeroupper
	call call_native_guarded
	push 1
	pop r14
.L5201c:
	cmp r14, 4
	je .L5262d
	mov rax, qword ptr [rbx]
	mov edi, NATIVE_REMOVE_ALL_PED_WEAPONS_OF_CATEGORY
	lea rsi, [rbp - 624]
	mov qword ptr [rbp - 624], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbp - 616], rax
	mov qword ptr [rbp - 608], r14
	and qword ptr [rbp - 600], 0
	push 4
	pop rdx
	lea rcx, [rbp - 752]
	call call_native_guarded
	inc r14
	jmp .L5201c
	call has_free_task_slots
	test eax, eax
	je .L528b6
	mov rdi, rbx
	call call_entity_task_native
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, rbx
	push 3
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vcvtsi2ss xmm0, xmm15, r15d
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc04]
	mov rax, qword ptr [rip + queued_ped_handles]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	mov eax, dword ptr [rax + 1024]
	test eax, eax
	je .L520c1
	vcvtsi2ss xmm1, xmm15, eax
.L520c1:
	vdivss xmm0, xmm0, xmm1
	vaddss xmm0, xmm0, dword ptr [rip + peds_int_23fefc]
	vmovss dword ptr [rbp - 96], xmm0
	call cos_approx
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovaps xmm2, xmm0
	vmulss xmm1, xmm0, xmm0
	vmovss xmm4, dword ptr [rbp - 96]
	lea rdi, [rbp - 1856]
	vfnmadd213ss xmm2, xmm0, xmm3
	vcmpltss xmm1, xmm1, xmm3
	vxorps xmm3, xmm3, xmm3
	vcmpltss xmm3, xmm4, xmm3
	vsqrtss xmm2, xmm2, xmm2
	vandps xmm1, xmm1, xmm2
	vxorps xmm2, xmm1, xmmword ptr [rbp - 64]
	vblendvps xmm1, xmm1, xmm2, xmm3
	vmovups xmm2, xmmword ptr [rbx]
	vaddss xmm3, xmm4, dword ptr [rip + peds_int_23fc1c]
	vmovaps xmmword ptr [rbp - 1856], xmm2
	vmovss xmm2, dword ptr [rip + int_2401d4]
	vfmadd213ss xmm0, xmm2, dword ptr [rbp - 304]
	vfmadd213ss xmm1, xmm2, dword ptr [rbp - 300]
	vmovss xmm2, dword ptr [rbp - 296]
	call set_entity_position
	jmp .L5262d
	mov rax, qword ptr [rip + queued_ped_handles]
	mov ecx, dword ptr [rax + 1024]
	cmp ecx, 2
	push 1
	pop r14
	jl .L52637
	test r15d, r15d
	mov rdi, rbx
	mov edx, 3812690889
	mov r8d, 67108864
	cmovne ecx, r15d
	movsxd rcx, ecx
	shl rcx, 4
	lea rcx, [rax + rcx - 16]
	call drop_object_on_target
.L52199:
	mov edx, eax
	jmp .L525b3
	mov rdi, rbx
	call find_saved_flags_index
	mov rdi, rbx
	mov r14d, eax
	call get_vehicle_game_value
	test rax, rax
	je .L52218
	mov rdi, rbx
	call is_entity_on_native_check
	cmp eax, -1
	je .L52218
	and qword ptr [rsp], 0
	movsxd rdx, eax
	mov edi, GAME_6BBEF90
	push 1
	pop rsi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov dword ptr [rbp - 96], eax
	call call_native_with_arguments
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_CLEAR_PLAYER_WANTED_LEVEL
	push 2
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [rbx]
	mov esi, dword ptr [rbp - 96]
	lea rdi, [rip + aPmCalmLawIncid]
	xor eax, eax
	call write_log_line
.L52218:
	mov ecx, r14d
	test r14d, r14d
	lea r14, [rbp - 1856]
	js .L52478
	mov rax, qword ptr [rbx]
	mov ecx, ecx
	mov rdx, qword ptr [rip + saved_ped_flag_list]
	mov edi, NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH
	mov rsi, r14
	imul rcx, rcx, 24
	mov qword ptr [rbp - 1856], rax
	mov rax, qword ptr [rbx + 8]
	mov r12, rcx
	mov qword ptr [rbp - 1848], rax
	mov eax, dword ptr [rdx + rcx + 16]
	mov qword ptr [rbp - 1840], rax
	push 3
	pop rdx
	lea rcx, [rbp - 752]
	call call_native_guarded
	xor r14d, r14d
.L52275:
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	cmp r14, 7
	je .L52413
	lea rax, [rip + peds_data_2714b8]
	mov edi, NATIVE_SET_PED_COMBAT_ATTRIBUTES
	movzx r8d, byte ptr [r14 + rax]
	mov rax, qword ptr [rip + saved_ped_flag_list]
	movzx eax, word ptr [rax + r12 + 20]
	and qword ptr [rsp], 0
	shrx r9d, eax, r14d
	and r9d, 1
	push 4
	pop rsi
	call call_native_with_arguments
	inc r14
	jmp .L52275
	mov rdi, rsi
	mov r14, rsi
	call is_entity_type_state_three
	lea rdx, [rip + peds_data_252190]
	test eax, eax
	jne .L5231a
	mov rdi, r14
	call get_story_character_kind
	lea rdx, [rip + data_24caa3]
	test eax, eax
	jne .L5231a
	mov rdi, r14
	call is_entity_in_attach_list
	lea rdx, [rip + aZombie]
	test eax, eax
	jne .L5231a
	mov rdi, rbx
	lea rsi, [rbp - 1856]
	call get_ped_vehicle
	lea rdx, [rip + aSeated]
	test rax, rax
	je .L52674
.L5231a:
	mov rsi, qword ptr [rbx]
	lea rdi, [rip + aPmDeleteXSkipp]
	xor eax, eax
	xor ebx, ebx
	call write_log_line
	push 1
	pop r14
.L52331:
	mov dil, 2
	mov edx, ebx
	jmp .L52637
	mov r14, qword ptr [rsi + 32]
	mov rdi, rsi
	call is_ped_safe_to_use
	test eax, eax
	je .L528b6
	lea rdx, [rip + aMoreThan6APres]
	cmp r15d, 5
	jg .L523f7
	lea rdx, [rip + aNotAHuman]
	test r14, r14
	je .L523f7
	cmp dword ptr [r14 + 612], 4138141302
	lea rdx, [rip + aNotAHuman]
	jne .L523f7
	mov rdi, qword ptr [rbp - 96]
	call is_entity_type_state_three
	test eax, eax
	je .L523a5
	mov rdi, rbx
	call get_vehicle_game_value
	lea rdx, [rip + aMissionPed]
	test rax, rax
	je .L523f7
.L523a5:
	mov rdi, qword ptr [rbp - 96]
	call get_story_character_kind
	lea rdx, [rip + aOurGuardClone]
	test eax, eax
	jne .L523f7
	mov rdi, qword ptr [rbp - 96]
	call is_ped_mission_population
	lea rdx, [rip + peds_data_25a90a]
	test eax, eax
	jne .L523f7
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	mov rsi, rbx
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	lea rdx, [rip + aCompanion]
	cmp eax, 1862763509
	jne .L52688
.L523f7:
	mov rsi, qword ptr [rbx]
	lea rdi, [rip + aPmCopsPedXSkip]
	xor eax, eax
	call write_log_line
	xor edx, edx
.L5240a:
	push 1
	pop r14
	jmp .L52634
.L52413:
	mov rax, qword ptr [rip + saved_ped_flag_list]
	mov edi, NATIVE_SET_PED_COMBAT_ATTRIBUTES
	movzx r9d, word ptr [rax + r12 + 20]
	and qword ptr [rsp], 0
	shr r9d, 15
	push 4
	pop rsi
	push 8
	pop r8
	call call_native_with_arguments
	movsxd rcx, dword ptr [rip + saved_ped_flag_count]
	mov rax, qword ptr [rip + saved_ped_flag_list]
	lea r14, [rbp - 1856]
	dec rcx
	mov dword ptr [rip + saved_ped_flag_count], ecx
	imul rcx, rcx, 24
	vmovups xmm0, xmmword ptr [rax + rcx]
	vmovups xmmword ptr [rax + r12], xmm0
	mov rcx, qword ptr [rax + rcx + 16]
	mov qword ptr [rax + r12 + 16], rcx
	lea r12, [rbp - 304]
.L52478:
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	push 3
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rax, qword ptr [rbx]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 624], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbp - 616], rax
	vmovaps xmmword ptr [rbp - 608], xmm0
	call has_free_task_slots
	push -1
	pop rdx
	test eax, eax
	je .L525af
	mov rdi, rbx
	mov rsi, r14
	call get_ped_vehicle
	test rax, rax
	je .L52591
	mov rdi, rbx
	call call_entity_task_native
	jmp .L525ac
	push 1
	pop r14
	jmp .L52637
.L524f2:
	push 1
	pop r14
	jmp .L51e54
.L524fb:
	cmp r14d, 6
	jne .L52557
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	push 3
	pop rsi
	push 1
	pop r8
	xor r9d, r9d
	call call_native_with_arguments
	cmp r14d, 20
	je .L525ec
	cmp r14d, 6
	jne .L52557
	vmovaps xmm0, xmmword ptr [rbp - 176]
	mov edi, NATIVE_TASK_FLEE_PED
	vmovaps xmmword ptr [rbp - 1840], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 1824], xmm0
	jmp .L52614
.L52557:
	vmovaps xmm0, xmmword ptr [rbp - 176]
	mov edi, NATIVE_TASK_GO_TO_ENTITY
	vmovaps xmmword ptr [rbp - 1840], xmm0
	or qword ptr [rbp - 1824], -1
	mov qword ptr [rbp - 1816], 1073741824
	mov qword ptr [rbp - 1808], 1077936128
	push 7
	jmp .L52616
.L52591:
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	lea rsi, [rbp - 624]
	push 4
	pop rdx
	lea rcx, [rbp - 752]
	call call_native_guarded
.L525ac:
	push 1
	pop rdx
.L525af:
	push 1
	pop r14
.L525b3:
	mov dil, 2
	test edx, edx
	jns .L52637
	jmp .L528ba
	mov rax, qword ptr [rbp - 80]
	mov edi, NATIVE_TASK_WANDER_WITH_FLAGS
	mov qword ptr [rbp - 1840], rax
	and qword ptr [rbp - 1832], 0
	push 4
	jmp .L52616
	or qword ptr [rbp - 1840], -1
	mov edi, GAME_6D19D80
	push 3
	jmp .L52616
.L525ec:
	vmovaps xmm0, xmmword ptr [rbp - 176]
	mov qword ptr [rbp - 1840], 10000
	mov edi, NATIVE_TASK_COWER
	vmovups xmmword ptr [rbp - 1832], xmm0
	and qword ptr [rbp - 1816], 0
.L52614:
	push 6
.L52616:
	pop rdx
	lea rsi, [rbp - 1856]
	lea rcx, [rbp - 752]
	vzeroupper
	call call_native_guarded
.L5262d:
	push 1
	pop r14
	mov edx, r14d
.L52634:
	mov dil, 2
.L52637:
	mov rbx, qword ptr [rip + queued_ped_handles]
	dec r13d
	xor eax, eax
	xor ecx, ecx
	inc dword ptr [rbx + 1028]
	test edx, edx
	movzx edx, dil
	cmovg edx, r14d
	setg al
	sete cl
	mov byte ptr [rbx + r15 + 1052], dl
	add dword ptr [rbx + 1036], eax
	add dword ptr [rbx + 1048], ecx
	jmp .L51cce
.L52674:
	mov rdi, r14
	call get_ped_vehicle_entity
	push 1
	pop r14
	mov ebx, r14d
	jmp .L52331
.L52688:
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	mov rsi, rbx
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rdi, qword ptr [rbp - 96]
	lea rsi, [rbp - 240]
	mov r12, rax
	vmovss xmm0, dword ptr [rdi + 120]
	vmovlps qword ptr [rbp - 232], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 1728], ymm0
	vmovups ymmword ptr [rbp - 1856], ymm0
	vmovups ymmword ptr [rbp - 1824], ymm0
	vmovups ymmword ptr [rbp - 1792], ymm0
	vmovups ymmword ptr [rbp - 1760], ymm0
	vmovups ymmword ptr [rbp - 1712], ymm0
	vzeroupper
	call get_entity_coords_2d
	vmovaps xmm0, xmmword ptr [rbp - 240]
	lea rax, [rbp - 1840]
	vmovaps xmm1, xmmword ptr [rbp - 176]
	mov dl, 1
	lea rcx, [rbp - 1856]
	mov edi, GAME_6BB9660
	lea rsi, [rbp - 832]
	vmovups xmmword ptr [rax + 8], xmm0
	mov dword ptr [rbp - 1816], 538673694
	vmovups xmm0, xmmword ptr [rbx]
	mov qword ptr [rbp - 832], rcx
	vmovups xmmword ptr [rax + 28], xmm0
	vmovups xmmword ptr [rax + 44], xmm1
	mov dword ptr [rbp - 1716], 2
	mov byte ptr [rbp - 1699], dl
	mov byte ptr [rbp - 1702], dl
	mov byte ptr [rbp - 1705], dl
	mov byte ptr [rbp - 1710], dl
	push 1
	pop rdx
	call call_native_no_result_buffer
	mov rax, qword ptr [rbx]
	vmovaps ymm0, ymmword ptr [rip + peds_block_245520]
	vmovaps xmm1, xmmword ptr [rbp - 240]
	mov edi, GAME_6BBD120
	lea rsi, [rbp - 624]
	mov qword ptr [rbp - 624], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbp - 616], rax
	vmovups ymmword ptr [rbp - 592], ymm0
	and qword ptr [rbp - 560], 0
	lea rax, [rbp - 608]
	vmovaps xmmword ptr [rax], xmm1
	push 9
	pop rdx
	vzeroupper
	call call_native_no_result_buffer
	mov r14, rax
	cmp r14d, -1
	je .L5281a
	mov eax, dword ptr [GAME_CF25DE4]
	cmp eax, 2
	jl .L527fd
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_WANTED_LEVEL_FOR_PED
	push 3
	pop rsi
	push 2
	pop r8
	xor r9d, r9d
	call call_native_with_arguments
.L527fd:
	and qword ptr [rsp], 0
	movsxd rdx, r14d
	mov edi, GAME_6BBA030
	push 1
	pop rsi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L5281a:
	mov rdi, rbx
	call get_vehicle_game_value
	mov qword ptr [rbp - 112], rax
	cmp r14d, -1
	je .L52840
	mov rsi, qword ptr [rbp - 96]
	mov rdi, rbx
	mov edx, r12d
	mov ecx, 3109012280
	call make_ped_fearless
.L52840:
	mov rdx, qword ptr [rbx]
	push -1
	pop r9
	cmp qword ptr [rbp - 112], 0
	mov r8d, r9d
	je .L52863
	mov rax, qword ptr [rbp - 112]
	mov r9d, dword ptr [rax + 24312]
	mov r8d, dword ptr [rax + 24316]
.L52863:
	mov esi, 538673694
	lea rdi, [rip + aPmCopsCrimeXRe]
	mov ecx, r14d
	xor eax, eax
	call write_log_line
	lea r12, [rbp - 304]
	cmp r14d, -1
	je .L528f7
	mov rax, qword ptr [rip + queued_ped_handles]
	cmp dword ptr [rax + 1040], 2
	jg .L528f7
	mov eax, dword ptr [GAME_CF25DE4]
	cmp qword ptr [rbp - 112], 0
	je .L528f7
	cmp eax, 2
	jl .L528f7
	mov rax, qword ptr [rbp - 112]
	cmp dword ptr [rax + 24316], 2
	jge .L528f7
.L528b6:
	push 1
	pop r14
.L528ba:
	call has_free_task_slots
	mov dil, 3
	test eax, eax
	je .L528ce
	push -1
	pop rdx
	jmp .L52637
.L528ce:
	mov rax, qword ptr [rip + queued_ped_handles]
	mov ecx, dword ptr [rax + 1116]
	inc ecx
	mov dword ptr [rax + 1116], ecx
	push -1
	pop rdx
	cmp ecx, 300
	jb .L51854
	jmp .L52637
.L528f7:
	xor edx, edx
	cmp r14d, -1
	setne dl
	jmp .L5240a
.L52905:
	lea rdi, [rbp - 1856]
	vzeroupper
	call get_nearby_vehicle_handles
	test eax, eax
	je .L52969
	cmp r14d, 516
	ja .L52a10
	mov rdx, qword ptr [rip + ped_scan_result_buffer]
	lea rsi, [rbp - 1856]
	mov ecx, 1024
	add r14d, 4294966790
	mov rdi, rdx
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov dword ptr [rdx + 1024], eax
	and dword ptr [rdx + 1028], 0
	mov dword ptr [rdx + 1032], r14d
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rdx + 1036], eax
	jmp .L52b3f
.L52969:
	cmp dword ptr [rip + nearby_vehicle_filter], 0
	lea rbx, [rip + aNoVehiclesNear]
	lea r14, [rip + aSelectVehicles]
	mov rdi, rbx
	cmove rdi, r14
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	cmp dword ptr [rip + nearby_vehicle_filter], 0
	cmove rbx, r14
.L5299d:
	mov rdi, rbx
	jmp .L52b32
.L529a5:
	cmp ecx, 63
	jg .L529da
	add rbx, r14
	mov rdx, qword ptr [rip + picked_vehicle_handles]
	mov rsi, rcx
	inc ecx
	mov rax, qword ptr [rbx - 18432]
	shl rsi, 4
	mov qword ptr [rdx + rsi], rax
	mov rax, qword ptr [rbx - 18424]
	mov qword ptr [rdx + rsi + 8], rax
.L529d4:
	mov dword ptr [rip + nearby_vehicle_count], ecx
.L529da:
	inc dword ptr [rip + game_native_call_count]
	push 3
	pop rdi
	call play_ui_sound
	jmp .L52b3f
.L529ed:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + int_2e1490]
	cmp eax, 901
	jb .L4f9b9
	lea rdi, [rip + aTheOutfitDidNo_0]
	jmp .L51c91
.L52a10:
	cmp r14, 538
	je .L52a2d
	cmp r14d, 548
	jne .L52ac6
	or dword ptr [rip + pending_ped_option_action], -1
.L52a2d:
	mov rdx, qword ptr [rip + ped_order_queue]
	lea rsi, [rbp - 1856]
	mov ecx, 1024
	vmovsd xmm0, qword ptr [rip + peds_long_2420b0]
	mov rdi, rdx
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov dword ptr [rdx + 1024], eax
	vmovups xmmword ptr [rdx + 1028], xmm0
	and qword ptr [rip + peds_long_2e3420], 0
	jmp .L52b3f
.L52a68:
	inc dword ptr [rip + dress_queue_progress]
.L52a6e:
	xor r14d, r14d
	jmp .L576ee
.L52a76:
	xor ecx, ecx
	xor eax, eax
	jmp .L52b17
.L52a7f:
	cmp byte ptr [rip + walk_copy_state_bytes], 0
	je .L56f6e
	call restore_copied_walk_style
	jmp .L4f377
.L52a96:
	lea ebx, [r15 - 32]
	cmp ebx, 95
	ja .L56eec
	cmp dword ptr [rip + peds_int_2ca890], 0
	je .L570cf
	mov eax, ebx
	and eax, 126
	cmp eax, 18
	jne .L571e2
	push 1
	pop rsi
	jmp .L571eb
.L52ac6:
	mov rdx, qword ptr [rip + ped_order_queue]
	lea rsi, [rbp - 1856]
	mov ecx, 1024
	add r14d, 4294966784
	vmovd xmm0, r14d
	vpshufb xmm0, xmm0, xmmword ptr [rip + peds_block_240c50]
	mov rdi, rdx
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov dword ptr [rdx + 1024], eax
	vmovdqu xmmword ptr [rdx + 1028], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rdx + 1044], eax
	jmp .L52b3f
.L52b0f:
	mov eax, dword ptr [rcx]
	mov cl, byte ptr [rip + is_vehicle_task_running]
.L52b17:
	lea rdx, [rip + aAPlateIsStillB]
	lea rdi, [rip + aTheGameSKeyboa]
	test cl, 1
	cmovne rdi, rdx
	test eax, eax
	cmovne rdi, rdx
.L52b32:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L52b3f:
	xor ebx, ebx
.L52b41:
	mov eax, dword ptr [rip + nearby_vehicle_count]
	cmp ebx, 63
	jg .L52baa
	cmp ebx, eax
	jge .L52baa
	mov rdi, qword ptr [rip + picked_vehicle_handles]
	movsxd r14, ebx
	shl r14, 4
	add rdi, r14
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	jne .L52ba6
	mov rax, qword ptr [rip + picked_vehicle_handles]
	movsxd rcx, dword ptr [rip + nearby_vehicle_count]
	dec ebx
	shl rcx, 4
	mov rcx, qword ptr [rax + rcx - 16]
	mov qword ptr [rax + r14], rcx
	movsxd rcx, dword ptr [rip + nearby_vehicle_count]
	shl rcx, 4
	mov rcx, qword ptr [rax + rcx - 8]
	mov qword ptr [rax + r14 + 8], rcx
	dec dword ptr [rip + nearby_vehicle_count]
.L52ba6:
	inc ebx
	jmp .L52b41
.L52baa:
	mov rdi, qword ptr [rip + ped_scan_result_buffer]
	mov eax, dword ptr [rdi + 1032]
	test eax, eax
	je .L52cce
	cmp dword ptr [rip + chaos_ped_behaviour_mode], 0
	jne .L52cce
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, dword ptr [rdi + 1036]
	js .L52cce
	cmp eax, 10
	push 8
	pop rbx
	push 64
	pop rcx
	cmove ebx, ecx
	cmp eax, 7
	cmove ebx, ecx
	mov ecx, dword ptr [rdi + 1028]
	xor r14d, r14d
.L52bf9:
	mov edx, dword ptr [rdi + 1024]
	cmp ecx, edx
	jge .L52c61
	cmp r14d, ebx
	jge .L52c61
	movsxd rax, ecx
	shl rax, 4
	add rdi, rax
	vzeroupper
	call get_entity_from_handle
	mov rdi, qword ptr [rip + ped_scan_result_buffer]
	movsxd rcx, dword ptr [rdi + 1028]
	test rax, rax
	je .L52c57
	mov rax, rcx
	mov rsi, qword ptr [rip + zombie_ped_list]
	movsxd r8, r14d
	inc r14d
	shl rax, 4
	shl r8, 4
	mov rdx, qword ptr [rdi + rax]
	mov qword ptr [rsi + r8], rdx
	mov rax, qword ptr [rdi + rax + 8]
	mov qword ptr [rsi + r8 + 8], rax
.L52c57:
	inc ecx
	mov dword ptr [rdi + 1028], ecx
	jmp .L52bf9
.L52c61:
	test r14d, r14d
	je .L52ca9
	mov dword ptr [rip + zombie_ped_count], r14d
	mov eax, dword ptr [rdi + 1032]
	and dword ptr [rip + peds_int_2e31c0], 0
	and dword ptr [rip + peds_int_2e31bc], 0
	mov dword ptr [rip + chaos_ped_behaviour_mode], eax
	xor eax, eax
	mov byte ptr [rip + peds_byte_2e31c8], al
	mov byte ptr [rip + peds_byte_2e31c4], al
	mov byte ptr [rip + peds_byte_2e31d0], al
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rdi + 1036], eax
	jmp .L52cce
.L52ca9:
	mov esi, dword ptr [rdi + 1032]
	lea rdi, [rip + aViNearbyActDDo]
	xor eax, eax
	vzeroupper
	call write_log_line
	mov rax, qword ptr [rip + ped_scan_result_buffer]
	and dword ptr [rax + 1032], 0
.L52cce:
	mov rax, qword ptr [rip + ped_order_queue]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 832], ymm0
	cmp dword ptr [rax + 1032], 26
	jne .L5338b
	mov ecx, dword ptr [rax + 1028]
	cmp ecx, dword ptr [rax + 1024]
	jge .L5338b
	lea rdi, [rbp - 1936]
	lea rsi, [rbp - 1916]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L5338b
	mov rax, qword ptr [rip + ped_order_queue]
	movsxd rbx, dword ptr [rax + 1028]
	shl rbx, 4
	add rbx, rax
	mov rdi, rbx
	call get_entity_from_handle
	cmp dword ptr [rip + peds_long_2e3420], 0
	je .L52e0d
	mov rcx, qword ptr [rip + data_2e3488]
	mov rax, qword ptr [rip + current_vehicle_handle]
	mov rdx, rcx
	or rdx, rax
	je .L52d81
	mov rdx, qword ptr [rip + previous_target_handle]
	mov rsi, qword ptr [rip + peds_data_2e3438]
	mov rdi, rax
	mov r8, rcx
	xor rdi, rdx
	xor r8, rsi
	or r8, rdi
	jne .L52e6f
.L52d81:
	mov eax, dword ptr [rip + convoy_change_value]
	cmp eax, dword ptr [rip + peds_int_2e3464]
	jne .L52da6
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + peds_int_2e3460]
	cmp eax, 600
	jbe .L52feb
.L52da6:
	and dword ptr [rip + peds_long_2e3420], 0
	mov rax, qword ptr [rip + ped_order_queue]
	mov ecx, dword ptr [rip + ped_scan_round_counter]
	lea esi, [rcx + 1]
	mov dword ptr [rip + ped_scan_round_counter], esi
	movsxd rdx, dword ptr [rax + 1024]
	cmp ecx, 3
	jl .L52fa9
	sub edx, dword ptr [rax + 1028]
	lea rdi, [rip + aViTheSpawnerRe]
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + ped_order_queue]
	mov ecx, dword ptr [rax + 1024]
	mov edx, ecx
	sub edx, dword ptr [rax + 1028]
	add dword ptr [rax + 1040], edx
	mov dword ptr [rax + 1028], ecx
	jmp .L532eb
.L52e0d:
	mov r15, rax
	test rax, rax
	je .L52fdc
	mov rdi, r15
	call is_entity_vehicle
	test eax, eax
	je .L52e38
	mov rdi, r15
	mov rsi, rbx
	call is_dead_ped_unlisted
	test eax, eax
	je .L56dcb
.L52e38:
	mov r14, qword ptr [rbx]
	mov rdi, r15
	call is_entity_vehicle
	test eax, eax
	je .L53360
	mov rdi, r15
	mov rsi, rbx
	call is_dead_ped_unlisted
	test eax, eax
	lea rax, [rip + aPlayerInside]
	lea rdx, [rip + peds_data_252190]
	cmove rdx, rax
	jmp .L53367
.L52e6f:
	and dword ptr [rip + int_2e34b0], 0
	and dword ptr [rip + int_2e34b4], 0
	lea rdi, [rip + selected_task_ped_handle]
	mov qword ptr [rbp - 336], rax
	mov qword ptr [rip + current_vehicle_handle], rdx
	mov qword ptr [rbp - 328], rcx
	mov qword ptr [rip + data_2e3488], rsi
	mov qword ptr [rip + follow_target_handle], rdx
	mov qword ptr [rip + long_2e34a8], rsi
	call get_entity_from_handle
	test rax, rax
	je .L5326a
	lea rdi, [rbp - 336]
	mov r14, rax
	call get_entity_from_handle
	test rax, rax
	je .L5326a
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	vmovups xmm0, xmmword ptr [rip + selected_task_ped_handle]
	mov r13, rax
	xor r12d, r12d
	mov dword ptr [rbp - 64], 0
	vmovaps xmmword ptr [rbp - 800], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 784], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 1904], ymm0
.L52f13:
	cmp r12d, 16
	je .L52ff7
	mov rdi, r14
	mov esi, r12d
	vzeroupper
	call get_vehicle_seat_occupant
	cmp eax, 131071
	je .L52fa1
	mov edi, eax
	call get_ped_by_pool_index
	test rax, rax
	je .L52fa1
	mov rbx, rax
	test r13, r13
	je .L52f59
	mov eax, dword ptr [rbx + 156]
	and eax, 131071
	cmp byte ptr [r13 + rax], 4
	ja .L52fa1
.L52f59:
	movsxd rax, dword ptr [rbp - 64]
	mov r15, r13
	mov rdi, rbx
	mov qword ptr [rbp - 80], rax
	shl rax, 4
	lea r13, [rbp + rax - 1856]
	mov rsi, r13
	call get_entity_script_handle
	mov rdi, r13
	mov r13, r15
	call get_entity_from_handle
	cmp rax, rbx
	jne .L52fa1
	mov rdx, qword ptr [rbp - 80]
	lea eax, [r12 - 1]
	lea ecx, [rdx + 1]
	mov dword ptr [rbp + 4*rdx - 624], eax
	mov dword ptr [rbp - 64], ecx
.L52fa1:
	inc r12d
	jmp .L52f13
.L52fa9:
	cmp edx, 63
	jg .L532f2
	mov rcx, qword ptr [rbx]
	mov rsi, rdx
	inc edx
	shl rsi, 4
	mov qword ptr [rax + rsi], rcx
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [rax + rsi + 8], rcx
	mov dword ptr [rax + 1024], edx
	inc dword ptr [rax + 1028]
	jmp .L532f2
.L52fdc:
	mov r14, qword ptr [rbx]
	lea rdx, [rip + data_256e2f]
	jmp .L53367
.L52feb:
	mov rax, qword ptr [rip + ped_order_queue]
	jmp .L532f2
.L52ff7:
	lea rsi, [rbp - 800]
	push 3
	pop rdx
	lea rcx, [rbp - 1904]
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	vzeroupper
	call call_native_guarded
	vmovss xmm0, dword ptr [r14 + 120]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [r14 + 80]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [r14 + 84]
	call atan2_approx
	lea rbx, [rbp - 1864]
	mov rdi, r14
	vmovss dword ptr [rbp - 96], xmm0
	mov rsi, rbx
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss xmm4, dword ptr [rbx]
	vmovss xmm1, dword ptr [rbx + 4]
	lea rdi, [rip + selected_task_ped_handle]
	vxorps xmm3, xmm3, xmm3
	vaddss xmm2, xmm0, dword ptr [rip + int_2400d4]
	vmovaps xmm0, xmm4
	vmovss dword ptr [rbp - 112], xmm4
	vmovss dword ptr [rbp - 128], xmm1
	call set_entity_position
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 128]
	vmovss xmm3, dword ptr [rbp - 96]
	lea rbx, [rbp - 336]
	vaddss xmm2, xmm0, dword ptr [rip + int_240234]
	vmovss xmm0, dword ptr [rbp - 112]
	mov rdi, rbx
	call set_entity_position
	vmovaps xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 240]
	lea rbx, [rbp - 176]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x7d,0x0c,0x0d,0x90,0x1f,0x1f,0x00,0xf0
.else
	.byte 0xc4,0xe3,0x7d,0x0c,0x0d,0xb9,0x22,0x1f,0x00,0xf0
.endif
	vmovaps xmmword ptr [rbx], xmm0
	vmovups ymmword ptr [rsi], ymm1
	and qword ptr [rsi + 32], 0
	push 1
	pop rax
	mov qword ptr [rbx + 16], rax
	mov qword ptr [rbx + 24], rax
	and qword ptr [rbx + 32], 0
	push 5
	pop r14
	lea r15, [rbp - 832]
	mov edi, NATIVE_SET_VEHICLE_ON_GROUND_PROPERLY
	mov edx, r14d
	mov rcx, r15
	vzeroupper
	call call_native_guarded
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r15
	call call_native_guarded
	mov ecx, dword ptr [rbp - 64]
	xor ebx, ebx
	lea r12, [rbp - 304]
	mov eax, ecx
	sar eax, 31
	andn r13d, eax, ecx
	shl r13, 2
.L53138:
	cmp r13, rbx
	je .L531f2
	vmovaps xmm0, xmmword ptr [rbp + 4*rbx - 1856]
	vmovaps xmm1, xmmword ptr [rbp - 336]
	movsxd r14, dword ptr [rbp + rbx - 624]
	mov edi, NATIVE_SET_PED_INTO_VEHICLE
	mov rsi, r12
	vmovaps xmmword ptr [rbp - 288], xmm1
	vmovaps xmmword ptr [rbp - 304], xmm0
	mov qword ptr [rbp - 272], r14
	push 5
	pop rdx
	mov rcx, r15
	call call_native_guarded
	cmp r14, -1
	jne .L531e9
	call has_free_task_slots
	test eax, eax
	je .L531e9
	vmovaps xmm0, xmmword ptr [rbp + 4*rbx - 1856]
	vmovaps xmm1, xmmword ptr [rbp - 336]
	mov edi, NATIVE_TASK_VEHICLE_DRIVE_WANDER
	lea rsi, [rbp - 752]
	vmovaps xmmword ptr [rbp - 736], xmm1
	vmovaps xmmword ptr [rbp - 752], xmm0
	mov qword ptr [rbp - 720], 1101004800
	mov qword ptr [rbp - 712], 1065091
	and qword ptr [rbp - 704], 0
	push 7
	pop rdx
	mov rcx, r15
	call call_native_guarded
.L531e9:
	add rbx, 4
	jmp .L53138
.L531f2:
	lea rbx, [rbp - 336]
	vmovaps xmm1, xmmword ptr [rbp - 1904]
	lea rsi, [rbp - 752]
	vmovaps xmm0, xmmword ptr [rbx]
	vmovaps xmmword ptr [rsi + 16], xmm1
	vmovaps xmmword ptr [rsi], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 832]
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	call call_native_guarded
	mov rdi, rbx
	call call_entity_cleanup_native
	lea rdi, [rip + selected_task_ped_handle]
	call get_entity_from_handle
	test rax, rax
	je .L53259
	mov rdi, rax
	mov rbx, rax
	call are_vehicle_seats_clear
	test eax, eax
	je .L53259
	mov rdi, rbx
	call remove_entity_from_world
.L53259:
	mov esi, dword ptr [rbp - 64]
	lea rdi, [rip + aViModelChanged]
	xor eax, eax
	call write_log_line
.L5326a:
	mov edx, dword ptr [rip + remembered_ped_count]
	mov rax, qword ptr [rbp - 336]
	mov rcx, qword ptr [rip + remembered_ped_handles]
	lea rdi, [rip + selected_task_ped_handle]
	lea esi, [rdx + 1]
	and edx, 63
	shl edx, 4
	mov dword ptr [rip + remembered_ped_count], esi
	mov qword ptr [rcx + rdx], rax
	mov rax, qword ptr [rbp - 328]
	mov qword ptr [rcx + rdx + 8], rax
	call find_nearby_vehicle_index
	test eax, eax
	js .L532d1
	mov rcx, qword ptr [rbp - 336]
	mov rdx, qword ptr [rip + picked_vehicle_handles]
	mov eax, eax
	shl rax, 4
	mov qword ptr [rdx + rax], rcx
	mov rcx, qword ptr [rbp - 328]
	mov qword ptr [rdx + rax + 8], rcx
.L532d1:
	mov rax, qword ptr [rip + ped_order_queue]
	inc dword ptr [rax + 1036]
	inc dword ptr [rax + 1028]
	and dword ptr [rip + peds_long_2e3420], 0
.L532eb:
	and dword ptr [rip + ped_scan_round_counter], 0
.L532f2:
	mov edx, dword ptr [rax + 1024]
	cmp dword ptr [rax + 1028], edx
	jl .L5338b
	mov esi, dword ptr [rax + 1036]
	lea rdi, [rip + aViChangedDOfD]
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + ped_order_queue]
	cmp dword ptr [rax + 1036], 0
	je .L53332
	push 3
	pop rdi
	call play_ui_sound
	jmp .L53346
.L53332:
	lea rdi, [rip + aNoCarCouldBeCh]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L53346:
	mov rax, qword ptr [rip + ped_order_queue]
	and dword ptr [rax + 1024], 0
	mov dword ptr [rip + is_first_ped_list_dirty], 1
	jmp .L5338b
.L53360:
	lea rdx, [rip + peds_data_250a8e]
.L53367:
	lea rdi, [rip + aViModelChangeS]
	mov rsi, r14
	xor eax, eax
	call write_log_line
.L53378:
	mov rax, qword ptr [rip + ped_order_queue]
	inc dword ptr [rax + 1040]
	inc dword ptr [rax + 1028]
.L5338b:
	push -1
	pop rbx
	xor r14d, r14d
	lea rsi, [rip + peds_data_2e34d0]
	xor r12d, r12d
.L5339b:
	cmp r12, 20
	je .L5363e
	lea rax, [rip + peds_pointer_2244a0]
	mov rax, qword ptr [rax + 8*r12]
	cmp dword ptr [rax], 0
	je .L533be
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L53426
.L533be:
	mov dword ptr [rbp - 80], ebx
	imul rbx, r12, 2056
	mov r13, r14
	xor r15d, r15d
.L533ce:
	mov rsi, qword ptr [rip + effect_entity_lists]
	movsxd rax, dword ptr [rsi + rbx + 2048]
	cmp r15, rax
	jge .L533fb
	add rsi, r14
	mov edi, r12d
	xor edx, edx
	vzeroupper
	call apply_toggle_to_entity
	inc r15
	add r14, 16
	jmp .L533ce
.L533fb:
	add rsi, rbx
	mov r14, r13
	and dword ptr [rsi + 2048], 0
	lea rsi, [rip + peds_data_2e34d0]
	mov byte ptr [r12 + rsi], 0
.L53414:
	mov ebx, dword ptr [rbp - 80]
.L53417:
	inc r12
	add r14, 2056
	jmp .L5339b
.L53426:
	mov al, byte ptr [r12 + rsi]
	cmp r12, 5
	jne .L5345a
	mov ecx, dword ptr [rip + ped_toggle_choice]
	mov byte ptr [r12 + rsi], 1
	cmp ecx, dword ptr [rip + peds_int_2e34e4]
	je .L5345f
	mov qword ptr [rbp - 96], r14
	mov eax, dword ptr [rip + ped_toggle_choice]
	mov dword ptr [rip + peds_int_2e34e4], eax
	mov al, 1
	mov dword ptr [rbp - 64], eax
	jmp .L5349a
.L5345a:
	mov byte ptr [r12 + rsi], 1
.L5345f:
	test al, al
	je .L5348f
	lea eax, [r12 + 2*r12]
	add eax, dword ptr [rip + menu_frame_counter]
	cmp r12, 4
	push 30
	pop rcx
	push 10
	pop rdx
	cmove ecx, edx
	xor edx, edx
	div ecx
	test edx, edx
	jne .L53417
	mov dword ptr [rbp - 64], 0
	mov qword ptr [rbp - 96], r14
	jmp .L5349a
.L5348f:
	mov qword ptr [rbp - 96], r14
	mov dword ptr [rbp - 64], 0
.L5349a:
	xor eax, eax
	cmp r12, 10
	sete al
	imul r15, r12, 2056
	xor r14d, r14d
	add dword ptr [rip + peds_int_2e34e8], eax
.L534b3:
	mov rdi, qword ptr [rip + effect_entity_lists]
	cmp r14d, dword ptr [rdi + r15 + 2048]
	jge .L53515
	movsxd r13, r14d
	add rdi, r15
	shl r13, 4
	add rdi, r13
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	jne .L53510
	mov rax, qword ptr [rip + effect_entity_lists]
	dec r14d
	movsxd rdx, dword ptr [rax + r15 + 2048]
	lea rcx, [rax + r15]
	lea esi, [rdx - 1]
	shl rdx, 4
	mov dword ptr [rax + r15 + 2048], esi
	vmovups xmm0, xmmword ptr [rdx + rcx - 16]
	vmovups xmmword ptr [r13 + rcx], xmm0
.L53510:
	inc r14d
	jmp .L534b3
.L53515:
	lea r14, [rbp - 1856]
	test ebx, ebx
	jns .L5352d
	mov rdi, r14
	vzeroupper
	call get_nearby_vehicle_handles
	mov ebx, eax
.L5352d:
	test r12b, 27
	mov dword ptr [rbp - 80], ebx
	sete cl
	cmp r12, 1
	sete dl
	or dl, cl
	or dl, byte ptr [rbp - 64]
	mov ecx, ebx
	sar ecx, 31
	andn ebx, ecx, ebx
	mov byte ptr [rbp - 64], dl
.L53550:
	sub rbx, 1
	jb .L5362e
	mov edi, r12d
	mov rsi, r14
	vzeroupper
	call is_entity_in_effect_list
	mov r13d, eax
	test eax, eax
	jne .L53585
	mov rax, qword ptr [rip + effect_entity_lists]
	cmp dword ptr [rax + r15 + 2048], 127
	jg .L53625
.L53585:
	cmp byte ptr [rbp - 64], 0
	je .L535d6
.L5358b:
	mov edi, r12d
	mov rsi, r14
	push 1
	pop rdx
	call apply_toggle_to_entity
	test r13d, r13d
	jne .L53625
	mov rcx, qword ptr [rip + effect_entity_lists]
	mov rax, qword ptr [r14]
	movsxd rsi, dword ptr [rcx + r15 + 2048]
	lea rdx, [rcx + r15]
	lea edi, [rsi + 1]
	shl rsi, 4
	mov qword ptr [rsi + rdx], rax
	mov rax, qword ptr [r14 + 8]
	mov dword ptr [rcx + r15 + 2048], edi
	mov qword ptr [rsi + rdx + 8], rax
	jmp .L53625
.L535d6:
	cmp r12, 10
	jne .L535f1
	mov eax, dword ptr [rip + peds_int_2e34e8]
	xor ecx, ecx
	xor edx, edx
	push 3
	pop rsi
	div esi
	test edx, edx
	je .L5358b
	jmp .L53614
.L535f1:
	cmp r12, 9
	jne .L53612
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	xor edx, edx
	push 60
	pop rcx
	div ecx
	test edx, edx
	sete cl
	jmp .L53614
.L53612:
	xor ecx, ecx
.L53614:
	test r13d, r13d
	je .L5358b
	test cl, cl
	jne .L5358b
.L53625:
	add r14, 16
	jmp .L53550
.L5362e:
	mov r14, qword ptr [rbp - 96]
	lea rsi, [rip + peds_data_2e34d0]
	jmp .L53414
.L5363e:
	xor ebx, ebx
.L53640:
	cmp ebx, 8
	je .L540cd
	mov r15, qword ptr [rip + ped_order_queue]
	mov ecx, dword ptr [r15 + 1024]
	test ecx, ecx
	je .L540cd
	cmp dword ptr [r15 + 1032], 26
	je .L540cd
	movsxd rax, dword ptr [r15 + 1028]
	cmp eax, ecx
	jge .L540cd
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, dword ptr [r15 + 1044]
	js .L540cd
	shl rax, 4
	add r15, rax
	mov rdi, r15
	vzeroupper
	call get_entity_from_handle
	mov r12, rax
	mov rax, qword ptr [rip + ped_order_queue]
	test r12, r12
	je .L537fc
	mov dword ptr [rbp - 64], ebx
	mov r14d, dword ptr [rax + 1028]
	mov ebx, dword ptr [rax + 1032]
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 240]
	lea rsi, [rbp - 176]
	vmovups ymmword ptr [rbp - 752], ymm0
	vzeroupper
	call get_player_position
	push -1
	pop rcx
	mov r13d, ecx
	test eax, eax
	je .L54015
	mov rdi, r12
	call is_entity_vehicle
	test eax, eax
	jne .L53720
	xor r13d, r13d
	cmp ebx, 35
	ja .L54015
	movabs rax, 51539804160
	bt rax, rbx
	jae .L54015
.L53720:
	xor r13d, r13d
	lea eax, [rbx - 5]
	cmp eax, 36
	ja .L54015
	lea rcx, [rip + jpt_5373D]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rax, [rip + peds_data_2714cf]
	movzx r14d, byte ptr [rbx + rax - 5]
	push 1
	pop r12
	mov edi, r12d
	mov rsi, r15
	call is_entity_in_effect_list
	test eax, eax
	jne .L5376a
	mov rdi, r15
	call is_locked_target_entity
	mov r12d, eax
.L5376a:
	mov rdi, r15
	mov esi, r14d
	mov edx, r12d
	call apply_vehicle_action
	mov rax, qword ptr [r15]
	vmovss xmm1, dword ptr [rip + int_2404fc]
	vmovaps xmm2, xmmword ptr [rip + peds_block_2413e0]
	xor ecx, ecx
	mov qword ptr [rbp - 1856], rax
	vmovq xmm0, qword ptr [r15 + 8]
	vmovups xmmword ptr [rbp - 1832], xmm1
	vmovq xmm1, rax
	vmovaps xmmword ptr [rbp - 608], xmm2
	vpunpcklqdq xmm1, xmm1, xmm0
	vmovdqa xmmword ptr [rbp - 624], xmm1
	mov qword ptr [rbp - 592], 1
	cmp rbx, 8
	sete cl
	vmovd xmm2, ecx
	vpunpcklqdq xmm0, xmm0, xmm2
	vmovdqu xmmword ptr [rbp - 1848], xmm0
	jne .L53804
	lea rsi, [rbp - 624]
	push 5
	pop rdx
	lea rcx, [rbp - 752]
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
	call call_native_guarded
	jmp .L5380c
.L537fc:
	xor r13d, r13d
	jmp .L5401f
.L53804:
	and ebx, -3
	cmp ebx, 5
	jne .L53827
.L5380c:
	lea rsi, [rbp - 1856]
	push 3
	pop rdx
	lea rcx, [rbp - 752]
	mov edi, NATIVE_SET_VEHICLE_UNDRIVEABLE
	call call_native_guarded
.L53827:
	push 1
	pop r13
	jmp .L54015
	vmovss xmm0, dword ptr [r12 + 80]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [r12 + 84]
	call atan2_approx
	vmulss xmm2, xmm0, dword ptr [rip + int_240344]
	and dword ptr [rbp - 624], 0
	cmp rbx, 34
	je .L53b89
	vmovaps xmm0, xmm2
	jmp .L53b91
	lea rsi, [rbp - 624]
	mov rdi, r12
	call get_vehicle_driver_ped
	test rax, rax
	je .L54015
	call has_free_task_slots
	push -1
	pop rcx
	mov r13d, ecx
	test eax, eax
	je .L54015
	cmp ebx, 30
	jne .L53f88
	vmovaps xmm0, xmmword ptr [rbp - 624]
	lea rsi, [rbp - 1856]
	vmovaps xmmword ptr [rsi], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 240]
	mov rax, qword ptr [r15]
	mov qword ptr [rsi + 16], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rsi + 24], rax
	vmovaps xmmword ptr [rsi + 32], xmm0
	mov qword ptr [rsi + 48], 1097859072
	mov qword ptr [rsi + 56], 9453847
	mov qword ptr [rsi + 64], 1086324736
	push 9
	pop rdx
	lea rcx, [rbp - 752]
	mov edi, NATIVE_TASK_VEHICLE_GO_TO_ENTITY
	jmp .L53fe0
	xor esi, esi
	cmp ebx, 22
	mov rdi, r15
	setne sil
	inc esi
	call upgrade_vehicle_mods
	jmp .L53f6d
	mov rdi, r12
	xor esi, esi
	xor r13d, r13d
	call get_vehicle_seat_occupant
	cmp eax, 131071
	je .L54015
	mov edi, eax
	mov r14d, eax
	call get_ped_by_pool_index
	test rax, rax
	je .L54015
	mov edi, GAME_E0DBCB0
	mov r15, rax
	call read_game_global_pointer
	cmp r15, rax
	je .L54015
	mov rdi, r15
	call is_entity_type_state_three
	test eax, eax
	jne .L54015
	mov rdi, r12
	mov esi, r14d
	call teleport_beside_vehicle
	jmp .L5400f
	push 4
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_STOP_ENTITY_FIRE
	mov rsi, r15
	mov r8, rcx
	jmp .L53d7c
	vmovss xmm0, dword ptr [rip + int_2403cc]
	jmp .L53d55
	mov rax, qword ptr [r15]
	mov qword ptr [rbp - 1856], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rbp - 1848], rax
	cmp dword ptr [rip + peds_int_2e34fc], 0
	js .L53eef
	mov eax, dword ptr [rip + peds_int_2e34fc]
	cmp eax, 3
	jg .L53eef
	movsxd rax, dword ptr [rip + peds_int_2e34fc]
	jmp .L53ef1
	mov rdi, r12
	mov rsi, r15
	call is_dead_ped_unlisted
	test eax, eax
	jne .L54015
	mov rdi, r12
	call are_vehicle_seats_clear
	test eax, eax
	je .L54015
	mov rdi, r12
	call remove_entity_from_world
	jmp .L5400f
	call has_free_task_slots
	push -1
	pop rcx
	mov r13d, ecx
	test eax, eax
	je .L54015
	push 3
	pop rdx
	mov edi, GAME_6D36C40
	jmp .L53d74
	push 2
	pop rdx
	mov edi, NATIVE_RESET_VEHICLE_NUMBER_PLATE_TEXT
	jmp .L53d74
	mov rax, qword ptr [rip + ped_order_queue]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov eax, dword ptr [rax + 1024]
	test eax, eax
	je .L53a54
	vcvtsi2ss xmm0, xmm15, eax
.L53a54:
	vcvtsi2ss xmm1, xmm15, r14d
	vmulss xmm1, xmm1, dword ptr [rip + int_23fc04]
	vdivss xmm0, xmm1, xmm0
	vaddss xmm0, xmm0, dword ptr [rip + peds_int_23fefc]
	vmovss dword ptr [rbp - 80], xmm0
	call cos_approx
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovaps xmm2, xmm0
	vmulss xmm1, xmm0, xmm0
	vmovss xmm4, dword ptr [rbp - 80]
	lea rdi, [rbp - 624]
	lea r14, [rbp - 1856]
	vfnmadd213ss xmm2, xmm0, xmm3
	vcmpltss xmm1, xmm1, xmm3
	vxorps xmm3, xmm3, xmm3
	vcmpltss xmm3, xmm4, xmm3
	vsqrtss xmm2, xmm2, xmm2
	vandps xmm1, xmm1, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vxorps xmm2, xmm1, xmm2
	vblendvps xmm1, xmm1, xmm2, xmm3
	vmovups xmm2, xmmword ptr [r15]
	vaddss xmm3, xmm4, dword ptr [rip + int_240148]
	vmovaps xmmword ptr [rdi], xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x6d,0x0c,0x15,0x7d,0x15,0x1f,0x00,0xf0
.else
	.byte 0xc4,0xe3,0x6d,0x0c,0x15,0xa6,0x18,0x1f,0x00,0xf0
.endif
	vmovups ymmword ptr [r14], ymm2
	vmovss xmm2, dword ptr [rip + int_23ffcc]
	and qword ptr [r14 + 32], 0
	vfmadd213ss xmm0, xmm2, dword ptr [rbp - 176]
	vfmadd213ss xmm1, xmm2, dword ptr [rbp - 172]
	vmovss xmm2, dword ptr [rbp - 168]
	vaddss xmm2, xmm2, dword ptr [rip + int_240138]
	vzeroupper
	call set_entity_position
	push 5
	pop rdx
	lea rcx, [rbp - 752]
	mov edi, NATIVE_SET_VEHICLE_ON_GROUND_PROPERLY
	jmp .L53ccf
	xor r14d, r14d
.L53b36:
	cmp r14, 8
	je .L5400f
	push 3
	pop rdx
	mov edi, GAME_6D9B0C0
	mov rsi, r15
	mov rcx, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	inc r14
	jmp .L53b36
	xor r14d, r14d
.L53b61:
	cmp r14, 8
	je .L5400f
	push 3
	pop rdx
	mov edi, GAME_6D921C0
	mov rsi, r15
	mov rcx, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	inc r14
	jmp .L53b61
.L53b89:
	vaddss xmm0, xmm2, dword ptr [rip + int_23fe98]
.L53b91:
	cmp rbx, 35
	je .L53b9d
	vxorps xmm1, xmm1, xmm1
	jmp .L53ba5
.L53b9d:
	vmovss xmm1, dword ptr [rip + int_240664]
.L53ba5:
	vmovss dword ptr [rbp - 620], xmm1
	vmovss dword ptr [rbp - 616], xmm0
	jne .L53c0a
	lea r14, [rbp - 304]
	mov rdi, r12
	vmovss dword ptr [rbp - 80], xmm2
	mov rsi, r14
	call get_entity_coords_2d
	vmovups xmm0, xmmword ptr [r15]
	vmovss xmm3, dword ptr [rbp - 80]
	lea rdi, [rbp - 1856]
	vmovss xmm1, dword ptr [r14 + 4]
	vdivss xmm3, xmm3, dword ptr [rip + int_240344]
	vmovaps xmmword ptr [rdi], xmm0
	vmovss xmm0, dword ptr [r14]
	vmovss xmm2, dword ptr [r12 + 120]
	vaddss xmm2, xmm2, dword ptr [rip + int_23ff68]
	call set_entity_position
.L53c0a:
	lea rsi, [rbp - 624]
	mov rdi, r15
	call set_entity_rotation_radians
	jmp .L5400f
	push 2
	pop rdx
	lea rcx, [rbp - 752]
	mov edi, NATIVE_RESET_ALL_VEHICLE_DIRT
	mov rsi, r15
	jmp .L53f26
	vmovss xmm0, dword ptr [rip + int_23fc14]
	jmp .L53d55
	lea rsi, [rbp - 624]
	mov rdi, r12
	call get_vehicle_driver_ped
	test rax, rax
	je .L54015
	call has_free_task_slots
	push -1
	pop rcx
	mov r13d, ecx
	test eax, eax
	je .L54015
	vmovaps xmm0, xmmword ptr [rbp - 624]
	vmovaps xmm1, xmmword ptr [rbp - 240]
	mov rdx, qword ptr [rbp - 624]
	mov rcx, qword ptr [rbp - 616]
	and qword ptr [rsp], 0
	lea r14, [rbp - 1856]
	vmovaps xmmword ptr [r14], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [r14 + 16], xmm1
	vmovaps xmmword ptr [r14 + 32], xmm0
	push 3
	pop rsi
	push 1
	pop r8
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	xor r9d, r9d
	call call_native_with_arguments
	push 6
	pop rdx
	lea rcx, [rbp - 752]
	mov edi, NATIVE_TASK_FLEE_PED
.L53ccf:
	mov rsi, r14
	jmp .L53f26
	lea rsi, [rbp - 624]
	mov rdi, r12
	call get_vehicle_driver_ped
	test rax, rax
	je .L54015
	call has_free_task_slots
	push -1
	pop rcx
	mov r13d, ecx
	test eax, eax
	je .L54015
	vmovaps xmm0, xmmword ptr [rbp - 624]
	lea rsi, [rbp - 1856]
	vmovaps xmmword ptr [rsi], xmm0
	mov rax, qword ptr [r15]
	mov qword ptr [rsi + 16], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rsi + 24], rax
	mov qword ptr [rsi + 32], 1106247680
	mov qword ptr [rsi + 40], 1065091
	and qword ptr [rsi + 48], 0
	push 7
	pop rdx
	lea rcx, [rbp - 752]
	mov edi, NATIVE_TASK_VEHICLE_DRIVE_WANDER
	call call_native_guarded
	vmovss xmm0, dword ptr [rip + int_23ffcc]
.L53d55:
	mov rdi, r15
	call boost_vehicle_forward
	jmp .L5400f
	push 2
	pop rdx
	mov edi, GAME_6D94AE0
	jmp .L53d74
	push 4
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_FORWARD_SPEED
.L53d74:
	mov rsi, r15
	xor ecx, ecx
	xor r8d, r8d
.L53d7c:
	xor r9d, r9d
	call call_native_int
	jmp .L5400f
	mov rdi, r15
	call launch_entity_upward
	jmp .L5400f
	xor r13d, r13d
	cmp dword ptr [rip + peds_int_2e34f8], 0
	js .L53f30
	mov eax, dword ptr [rip + peds_int_2e34f8]
	cmp eax, 11
	jg .L53f30
	movsxd rax, dword ptr [rip + peds_int_2e34f8]
	jmp .L53f32
	lea r14, [rbp - 624]
	mov rdi, r12
	mov rsi, r14
	call get_entity_coords_2d
	vmovsd xmm0, qword ptr [r14]
	vmovss xmm3, dword ptr [rip + int_24003c]
	xor r13d, r13d
	vsubss xmm2, xmm0, dword ptr [rbp - 176]
	vmovshdup xmm1, xmm0
	vsubss xmm1, xmm1, dword ptr [rbp - 172]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm3, xmm1
	ja .L54015
	vmovaps xmm1, xmmword ptr [rbp - 240]
	lea rsi, [rbp - 1856]
	vmovaps xmmword ptr [rsi], xmm1
	vmovaps ymm1, ymmword ptr [rip + peds_block_2451e0]
	vmovups ymmword ptr [rsi + 32], ymm1
	mov qword ptr [rsi + 64], 1036831949
	vmovss xmm1, dword ptr [r12 + 120]
	vmovlps qword ptr [rsi + 16], xmm0
	vaddss xmm1, xmm1, dword ptr [rip + int_2407e0]
	vmovss dword ptr [rsi + 24], xmm1
	and dword ptr [rsi + 28], 0
	push 9
	pop rdx
	lea rcx, [rbp - 752]
	mov edi, NATIVE_ADD_OWNED_EXPLOSION
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + ped_order_queue]
	add eax, 4
	mov dword ptr [rcx + 1044], eax
	jmp .L53827
	mov rax, qword ptr [r15]
	vmovss xmm2, dword ptr [rip + int_2403d0]
	lea r14, [rbp - 1856]
	mov qword ptr [r14], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [r14 + 8], rax
	push 1
	pop r13
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov rdi, r15
	mov esi, r13d
	call set_entity_velocity
	vmovsd xmm0, qword ptr [r12 + 80]
	vbroadcastss xmm1, dword ptr [rip + int_2403d0]
	vmulps xmm0, xmm0, xmm1
	vmovq xmm0, xmm0
	vmovdqa xmmword ptr [r14 + 16], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 752]
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	mov rsi, r14
	call call_native_guarded
	jmp .L54015
.L53eef:
	xor eax, eax
.L53ef1:
	lea rcx, [rip + peds_data_2401c8]
	lea rsi, [rbp - 1856]
	movzx eax, byte ptr [rax + rcx]
	mov qword ptr [rsi + 16], rax
	mov qword ptr [rsi + 24], 1
	mov qword ptr [rsi + 32], 1148846080
	push 5
	pop rdx
	lea rcx, [rbp - 752]
	mov edi, NATIVE_SET_VEHICLE_TYRE_BURST
.L53f26:
	call call_native_guarded
	jmp .L5400f
.L53f30:
	xor eax, eax
.L53f32:
	lea rcx, [rip + peds_data_2714e0]
	xor edi, edi
	mov ecx, dword ptr [rcx + 4*rax]
	mov eax, 255
	mov edx, ecx
	mov esi, ecx
	and ecx, eax
	shr edx, 8
	shr esi, 16
	and edx, eax
	call find_closest_paint_token
	test eax, eax
	je .L54015
	push 2
	pop rcx
	mov rdi, r15
	mov esi, eax
	xor edx, edx
	call apply_vehicle_recipe_token
.L53f6d:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + ped_order_queue]
	add eax, 3
	mov dword ptr [rcx + 1044], eax
	jmp .L5400f
.L53f88:
	vmovaps xmm0, xmmword ptr [rbp - 624]
	lea rsi, [rbp - 1856]
	vmovaps ymm1, ymmword ptr [rip + peds_block_245480]
	vmovaps xmmword ptr [rsi], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 240]
	mov rax, qword ptr [r15]
	mov qword ptr [rsi + 16], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rsi + 24], rax
	vmovaps xmmword ptr [rsi + 32], xmm0
	vmovups ymmword ptr [rsi + 48], ymm1
	mov qword ptr [rsi + 80], 1101004800
	and qword ptr [rsi + 88], 0
	push 12
	pop rdx
	lea rcx, [rbp - 752]
	mov edi, GAME_6D3FB50
.L53fe0:
	vzeroupper
	call call_native_guarded
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 624]
	mov rcx, qword ptr [rbp - 616]
	push 3
	pop rsi
	push 1
	pop r8
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	xor r9d, r9d
	call call_native_with_arguments
.L5400f:
	push 1
	pop rax
	mov r13d, eax
.L54015:
	mov rax, qword ptr [rip + ped_order_queue]
	mov ebx, dword ptr [rbp - 64]
.L5401f:
	mov edx, dword ptr [rax + 1028]
	vpbroadcastd xmm0, dword ptr [rip + int_2404fc]
	vmovd xmm1, r13d
	mov ecx, dword ptr [rax + 1024]
	vpshufb xmm1, xmm1, xmmword ptr [rip + peds_block_240c50]
	inc edx
	mov dword ptr [rax + 1028], edx
	vmovq xmm2, qword ptr [rax + 1036]
	vpinsrd xmm0, xmm0, r13d, 0
	vpcmpgtd xmm0, xmm0, xmm1
	vpsubd xmm0, xmm2, xmm0
	vmovq qword ptr [rax + 1036], xmm0
	cmp edx, ecx
	jl .L540c6
	mov esi, dword ptr [rax + 1032]
	vmovd edx, xmm0
	lea rdi, [rip + aViActionDOnDOf]
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + ped_order_queue]
	cmp dword ptr [rax + 1036], 0
	je .L5409e
	push 3
	pop rdi
	call play_ui_sound
	jmp .L540b2
.L5409e:
	lea rdi, [rip + aItWorkedOnNone]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L540b2:
	mov rax, qword ptr [rip + ped_order_queue]
	and dword ptr [rax + 1024], 0
	inc dword ptr [rip + game_native_call_count]
.L540c6:
	inc ebx
	jmp .L53640
.L540cd:
	cmp dword ptr [rip + is_menu_open], 0
	je .L540f5
	mov eax, dword ptr [rip + menu_page_number]
	mov cl, 1
	cmp eax, 233
	je .L540f7
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 234
	sete cl
	jmp .L540f7
.L540f5:
	xor ecx, ecx
.L540f7:
	cmp dword ptr [rip + nearby_vehicle_filter], 0
	mov dword ptr [rbp - 252], ecx
	je .L5418d
	mov eax, dword ptr [rip + peds_int_2e32e8]
	or eax, dword ptr [rip + peds_int_2e32ec]
	or eax, dword ptr [rip + peds_int_2e32f0]
	or eax, dword ptr [rip + is_driving_ped_vehicle]
	or eax, dword ptr [rip + peds_int_2e32f8]
	or eax, dword ptr [rip + ped_toggle_choice]
	or eax, dword ptr [rip + peds_int_2e3300]
	or eax, dword ptr [rip + peds_int_2e3304]
	or eax, dword ptr [rip + peds_int_2e3308]
	or eax, dword ptr [rip + peds_int_2e330c]
	or eax, dword ptr [rip + peds_int_2e3310]
	or eax, dword ptr [rip + peds_int_2e3314]
	or eax, dword ptr [rip + peds_int_2e3318]
	or eax, dword ptr [rip + peds_int_2e331c]
	or eax, dword ptr [rip + peds_int_2e3320]
	or eax, dword ptr [rip + peds_int_2e3324]
	or eax, dword ptr [rip + peds_int_2e3328]
	or eax, dword ptr [rip + peds_int_2e332c]
	or eax, dword ptr [rip + is_passenger_ride_active]
	or eax, dword ptr [rip + peds_int_2e3334]
	setne al
	mov dword ptr [rbp - 316], eax
	jmp .L54197
.L5418d:
	mov dword ptr [rbp - 316], 0
.L54197:
	lea rdi, [rbp - 752]
	lea rsi, [rbp - 240]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L5463f
	mov r14, qword ptr [rip + effect_entity_lists]
	xor r15d, r15d
	xor r12d, r12d
	lea rbx, [r14 + 22616]
.L541c9:
	movsxd rax, dword ptr [r14 + 24664]
	cmp r15, rax
	jge .L54210
	mov eax, dword ptr [rip + menu_frame_counter]
	mov ecx, dword ptr [rip + is_frame_rate_high]
	cmp ecx, 1
	mov ecx, 0
	adc cl, 1
	shlx edi, eax, ecx
	add edi, r12d
	call get_squared_rainbow_color
	mov rdi, rbx
	mov esi, eax
	call mark_vehicle_custom_record
	inc r15
	add rbx, 16
	sub r12d, -128
	jmp .L541c9
.L54210:
	movsxd rcx, dword ptr [rip + peds_int_2e3318]
	mov qword ptr [rbp - 312], rcx
	test rcx, rcx
	jle .L54482
	mov rax, qword ptr [rbp - 312]
	lea rcx, [rip + data_272720]
	xor r15d, r15d
	lea rax, [rax + 2*rax]
	lea rdx, [rcx + rax]
	lea rax, [rcx + rax - 3]
	mov qword ptr [rbp - 248], rdx
	mov qword ptr [rbp - 344], rax
	push 7
	pop r12
	lea r13, [rbp - 624]
.L5425e:
	movsxd rax, dword ptr [r14 + 26720]
	cmp r15, rax
	jge .L54482
	mov rax, r15
	shl rax, 4
	lea rdi, [r14 + rax + 24672]
	call get_entity_from_handle
	mov rbx, rax
	test rax, rax
	je .L54290
	mov r14, qword ptr [rbx + 32]
	jmp .L54293
.L54290:
	xor r14d, r14d
.L54293:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L54473
	cmp dword ptr [rbp - 312], 10
	mov qword ptr [rbp - 80], r14
	mov qword ptr [rbp - 264], r15
	jb .L542de
	mov eax, dword ptr [rip + menu_frame_counter]
	mov ecx, r15d
	lea r14, [rbp - 304]
	shl ecx, 7
	mov rsi, r14
	lea edi, [rcx + 4*rax]
	call convert_hue_to_rgb
	movzx eax, word ptr [rbp - 303]
	jmp .L542f0
.L542de:
	mov rax, qword ptr [rbp - 248]
	mov r14, qword ptr [rbp - 344]
	movzx eax, word ptr [rax - 2]
.L542f0:
	vmovd xmm0, eax
	vmovdqa xmmword ptr [rbp - 192], xmm0
	movzx r14d, byte ptr [r14]
	mov rdi, rbx
	lea rsi, [rbp - 176]
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbx + 120]
	mov rax, qword ptr [rbp - 80]
	xor r15d, r15d
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd1c]
	vmulss xmm1, xmm0, dword ptr [rax + 64]
	vmovss xmm0, dword ptr [rip + int_23ffdc]
	vmulss xmm2, xmm0, dword ptr [rax + 68]
	vmovss xmm0, dword ptr [rip + int_240764]
	vaddss xmm0, xmm0, dword ptr [rax + 56]
	vmovaps xmmword ptr [rbp - 768], xmm1
	vmovaps xmmword ptr [rbp - 80], xmm2
	vmovss dword ptr [rbp - 96], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm1, xmm0
	vxorps xmm0, xmm2, xmm0
	vmovsd xmm2, qword ptr [rbp - 176]
	vmovaps xmmword ptr [rbp - 112], xmm1
	vpmovzxbq xmm1, word ptr [rbp - 192]
	vmovaps xmmword ptr [rbp - 368], xmm0
	vmovaps xmmword ptr [rbp - 128], xmm2
	vmovdqa xmmword ptr [rbp - 192], xmm1
	jmp .L54462
.L5439a:
	vmovaps xmm0, xmmword ptr [rbp - 112]
	test r15d, r15d
	je .L543ac
	vmovaps xmm0, xmmword ptr [rbp - 768]
.L543ac:
	vmovaps xmm1, xmmword ptr [rbp - 80]
	cmp r15d, 3
	je .L543bf
	vmovaps xmm1, xmmword ptr [rbp - 368]
.L543bf:
	cmp r15d, 2
	jb .L543cb
	vxorps xmm0, xmm0, xmm0
	jmp .L543cf
.L543cb:
	vxorps xmm1, xmm1, xmm1
.L543cf:
	vmovss xmm3, dword ptr [rbp - 64]
	vbroadcastss xmm2, xmm0
	mov edi, NATIVE_DRAW_LIGHT_WITH_RANGE
	lea rsi, [rbp - 1856]
	mov edx, r12d
	mov rcx, r13
	vfmadd132ss xmm0, xmm3, dword ptr [rbx + 72]
	vmovsd xmm3, qword ptr [rbx + 64]
	vfmadd213ps xmm3, xmm2, xmmword ptr [rbp - 128]
	vmovsd xmm2, qword ptr [rbx + 80]
	vfmadd231ss xmm0, xmm1, dword ptr [rbx + 88]
	vbroadcastss xmm1, xmm1
	vaddss xmm0, xmm0, dword ptr [rbp - 96]
	vfmadd213ps xmm1, xmm2, xmm3
	vmovlps qword ptr [rbp - 1856], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 192]
	vmovss dword ptr [rbp - 1848], xmm0
	and dword ptr [rbp - 1844], 0
	mov qword ptr [rbp - 1840], r14
	vmovups xmmword ptr [rbp - 1832], xmm1
	mov qword ptr [rbp - 1816], 1080033280
	mov qword ptr [rbp - 1808], 1086324736
	call call_native_guarded
	inc r15d
.L54462:
	cmp r15d, 4
	jne .L5439a
	mov r15, qword ptr [rbp - 264]
.L54473:
	mov r14, qword ptr [rip + effect_entity_lists]
	inc r15
	jmp .L5425e
.L54482:
	mov r14d, 28784
	xor r13d, r13d
	push 5
	pop rbx
	push 4
	pop r15
	lea r12, [rbp - 624]
.L54499:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	div ebx
	test edx, edx
	jne .L54525
	mov rax, qword ptr [rip + effect_entity_lists]
	movsxd rcx, dword ptr [rax + 30832]
	cmp r13, rcx
	jge .L54525
	mov rcx, qword ptr [rax + r14]
	lea rdi, [rax + r14]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 1856], rcx
	mov rax, qword ptr [rax + r14 + 8]
	mov qword ptr [rbp - 1848], rax
	vmovaps xmmword ptr [rbp - 1840], xmm0
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	je .L54519
	vmovaps xmm0, xmmword ptr [rip + peds_block_241cc0]
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	lea rsi, [rbp - 1856]
	mov edx, r15d
	mov rcx, r12
	vmovaps xmmword ptr [rbp - 1840], xmm0
	call call_native_guarded
.L54519:
	inc r13
	add r14, 16
	jmp .L54499
.L54525:
	vmovss xmm0, dword ptr [rbp - 240]
	vmovss xmm2, dword ptr [rbp - 236]
	vmovss xmm1, dword ptr [rbp - 232]
	mov r12d, 30840
	xor r13d, r13d
	lea rbx, [rbp - 1856]
	vmovss dword ptr [rbp - 64], xmm0
	vmovss dword ptr [rbp - 80], xmm2
	vmovss dword ptr [rbp - 96], xmm1
	push 1
	pop r15
.L54560:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 3
	pop rcx
	div ecx
	test edx, edx
	jne .L5463f
	mov rdi, qword ptr [rip + effect_entity_lists]
	movsxd rax, dword ptr [rdi + 32888]
	cmp r13, rax
	jge .L5463f
	add rdi, r12
	call get_entity_from_handle
	test rax, rax
	je .L54633
	mov rdi, rax
	mov r14, rax
	call is_entity_vehicle
	test eax, eax
	je .L54633
	mov rdi, r14
	mov rsi, rbx
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rbp - 96]
	vsubss xmm1, xmm1, dword ptr [rbp - 1852]
	vsubss xmm0, xmm0, dword ptr [rbp - 1856]
	vsubss xmm2, xmm2, dword ptr [r14 + 120]
	vmulss xmm3, xmm1, xmm1
	vfmadd231ss xmm3, xmm0, xmm0
	vfmadd231ss xmm3, xmm2, xmm2
	vsqrtss xmm3, xmm3, xmm3
	vucomiss xmm3, dword ptr [rip + int_23fe10]
	jbe .L54633
	vdivss xmm2, xmm2, xmm3
	vmovss xmm4, dword ptr [rip + int_23fc10]
	vdivss xmm0, xmm0, xmm3
	vdivss xmm1, xmm1, xmm3
	mov rdi, qword ptr [rip + effect_entity_lists]
	mov esi, r15d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xa9,0x15,0xed,0xb6,0x1e,0x00
.else
	.byte 0xc4,0xe2,0x59,0xa9,0x15,0x36,0xba,0x1e,0x00
.endif
	add rdi, r12
	vmulss xmm0, xmm0, xmm4
	vmulss xmm1, xmm1, xmm4
	call set_entity_velocity
.L54633:
	inc r13
	add r12, 16
	jmp .L54560
.L5463f:
	mov eax, dword ptr [rip + ped_health_setting]
	mov ecx, dword ptr [rbp - 252]
	or cl, byte ptr [rbp - 316]
	cmp eax, dword ptr [rip + peds_int_2e3338]
	jne .L5466f
	test cl, 1
	je .L54687
	test dword ptr [rip + menu_frame_counter], 63
	jne .L54687
	push 1
	pop rax
	jmp .L54675
.L5466f:
	movzx eax, cl
	and eax, 1
.L54675:
	mov ecx, dword ptr [rip + ped_health_setting]
	mov dword ptr [rip + peds_int_2e3338], ecx
	or dword ptr [rip + is_first_ped_list_dirty], eax
.L54687:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 736], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 240], ymm0
	cmp dword ptr [rip + is_first_ped_list_dirty], 0
	je .L54a79
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 304]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L54a79
	mov edi, GAME_DC27180
	call read_game_global_pointer
	mov qword ptr [rbp - 64], rax
	test rax, rax
	je .L546f0
	mov rcx, qword ptr [rax + 32]
	test rcx, rcx
	je .L546f0
	mov r14d, dword ptr [rax + 12]
	mov qword ptr [rbp - 80], rcx
	jmp .L546fb
.L546f0:
	mov qword ptr [rbp - 80], 0
	xor r14d, r14d
.L546fb:
	lea r15, [rbp - 752]
	lea rdi, [rbp - 176]
	mov rsi, r15
	call get_ped_vehicle
	lea rcx, [rbp - 240]
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	xor r12d, r12d
	call call_native_guarded
	mov rdi, r15
	call get_entity_from_handle
	mov ecx, dword ptr [rip + ped_health_setting]
	mov r10, rax
	cmp ecx, 999
	jle .L5474c
	vmovss xmm0, dword ptr [rip + int_240998]
	jmp .L5476d
.L5474c:
	mov eax, dword ptr [rip + ped_health_setting]
	cmp eax, 10
	jl .L54765
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + ped_health_setting]
	vmulss xmm0, xmm0, xmm0
	jmp .L5476d
.L54765:
	vmovss xmm0, dword ptr [rip + int_23fe14]
.L5476d:
	vmovss xmm1, dword ptr [rbp - 304]
	vmovss xmm2, dword ptr [rbp - 300]
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 80]
	mov r15d, r14d
	xor ebx, ebx
	vmovss dword ptr [rbp - 112], xmm0
	mov qword ptr [rbp - 96], r10
	vmovss dword ptr [rbp - 128], xmm1
	vmovss xmm1, dword ptr [rbp - 296]
	vmovss dword ptr [rbp - 192], xmm2
	vmovss dword ptr [rbp - 768], xmm1
.L547b0:
	cmp r14d, 4096
	ja .L5490c
	cmp rbx, r15
	jae .L5490c
	mov eax, dword ptr [r9 + 4*rbx]
	not eax
	test eax, 131071
	jne .L5485e
	mov r13, qword ptr [r8]
	test r13, r13
	je .L5485e
	mov eax, dword ptr [r8 + 8]
	imul rax, rbx
	add r13, rax
	cmp r13, r10
	je .L5485e
	cmp byte ptr [r13 + 48], 2
	jne .L5485e
	mov rdi, qword ptr [r13 + 56]
	call is_valid_pointer
	test eax, eax
	je .L54852
	mov rdi, r13
	lea rsi, [rbp - 832]
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbp - 832]
	vmovss xmm2, dword ptr [r13 + 120]
	vsubss xmm1, xmm0, dword ptr [rbp - 128]
	vmovss xmm0, dword ptr [rbp - 828]
	vsubss xmm2, xmm2, dword ptr [rbp - 768]
	vsubss xmm0, xmm0, dword ptr [rbp - 192]
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vfmadd231ss xmm0, xmm2, xmm2
	vucomiss xmm0, dword ptr [rbp - 112]
	jbe .L5486c
.L54852:
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 80]
	mov r10, qword ptr [rbp - 96]
.L5485e:
	mov eax, r12d
.L54861:
	inc rbx
	mov r12d, eax
	jmp .L547b0
.L5486c:
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 80]
	mov r10, qword ptr [rbp - 96]
	cmp r12d, 64
	jne .L5488b
	vucomiss xmm0, dword ptr [rbp - 372]
	push 64
	pop rax
	jae .L54861
.L5488b:
	xor eax, eax
	cmp r12d, 64
	setl al
	push 63
	pop rcx
	cmovl ecx, r12d
	add eax, r12d
	movsxd rdx, ecx
	mov rcx, rdx
	mov rsi, rdx
	shl rcx, 32
.L548ab:
	sub rsi, 1
	jb .L548eb
	vmovss xmm1, dword ptr [rbp + 4*rsi - 624]
	vucomiss xmm1, xmm0
	jbe .L548eb
	mov rdi, qword ptr [rbp + 8*rsi - 1856]
	vmovss dword ptr [rbp + 4*rdx - 624], xmm1
	mov qword ptr [rbp + 8*rdx - 1856], rdi
	movabs rdi, -4294967296
	mov rdx, rsi
	add rcx, rdi
	jmp .L548ab
.L548eb:
	mov rdx, rcx
	sar rcx, 30
	sar rdx, 29
	vmovss dword ptr [rbp + rcx - 624], xmm0
	mov qword ptr [rbp + rdx - 1856], r13
	jmp .L54861
.L5490c:
	mov eax, r12d
	xor r14d, r14d
	sar eax, 31
	andn eax, eax, r12d
	mov qword ptr [rbp - 112], rax
	push -1
	pop r13
	xor r15d, r15d
.L54925:
	cmp r15, qword ptr [rbp - 112]
	je .L54a35
	movsxd rax, r14d
	mov qword ptr [rbp - 64], r15
	mov r15, qword ptr [rbp + 8*r15 - 1856]
	mov rsi, qword ptr [rip + nearby_vehicle_list]
	imul rbx, rax, 24
	mov rdi, r15
	add rsi, rbx
	call get_entity_script_handle
	mov r12, qword ptr [rip + nearby_vehicle_list]
	mov rax, qword ptr [r12 + rbx + 8]
	or rax, qword ptr [r12 + rbx]
	je .L54980
	mov qword ptr [rbp - 80], r14
	mov r14, qword ptr [r15 + 32]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L54989
	mov rax, qword ptr [r14 + 96]
	jmp .L5498b
.L54980:
	mov r15, qword ptr [rbp - 64]
	jmp .L54a2d
.L54989:
	xor eax, eax
.L5498b:
	add r12, rbx
	lea rcx, [rip + data_2668f0]
	xor edx, edx
	mov esi, r13d
.L5499a:
	test rax, rax
	je .L549be
	cmp rdx, 326
	ja .L549be
	test esi, esi
	jns .L549be
	cmp qword ptr [rcx], rax
	mov esi, r13d
	cmove esi, edx
	inc rdx
	add rcx, 16
	jmp .L5499a
.L549be:
	mov qword ptr [rbp - 96], rbx
	mov rbx, r15
	mov r15, qword ptr [rbp - 64]
	mov word ptr [r12 + 16], si
	xor esi, esi
	mov rdi, rbx
	vsqrtss xmm0, xmm15, dword ptr [rbp + 4*r15 - 624]
	vcvttss2si eax, xmm0
	mov word ptr [r12 + 18], ax
	call get_vehicle_seat_occupant
	mov r14, qword ptr [rip + nearby_vehicle_list]
	mov r12, qword ptr [rbp - 96]
	cmp eax, 131071
	mov rdi, rbx
	setne byte ptr [r14 + r12 + 20]
	call is_entity_type_state_three
	mov rdi, rbx
	mov byte ptr [r14 + r12 + 21], al
	call is_entity_vehicle
	mov r14, qword ptr [rbp - 80]
	mov rcx, qword ptr [rip + nearby_vehicle_list]
	xor al, 1
	inc r14d
	mov byte ptr [rcx + r12 + 22], al
.L54a2d:
	inc r15
	jmp .L54925
.L54a35:
	cmp r14d, dword ptr [rip + picked_vehicle_count]
	je .L54a55
	mov edx, dword ptr [rip + ped_health_setting]
	lea rdi, [rip + aViDNearbyVehic]
	mov esi, r14d
	xor eax, eax
	call write_log_line
.L54a55:
	mov dword ptr [rip + int_2e35e0], r14d
	mov dword ptr [rip + picked_vehicle_count], r14d
	mov dword ptr [rip + is_first_ped_list_dirty], 0
	mov eax, dword ptr [rip + menu_frame_counter]
	inc dword ptr [rip + game_native_call_count]
.L54a79:
	cmp dword ptr [rip + has_object_list_changed], 0
	je .L54a96
	mov dword ptr [rip + has_object_list_changed], 0
	mov dword ptr [rip + is_second_ped_list_dirty], 1
.L54a96:
	mov ebx, dword ptr [rip + chosen_ped_style_index]
	test rbx, rbx
	je .L54c98
	mov dword ptr [rip + chosen_ped_style_index], 0
	cmp ebx, 1279
	jne .L54acc
	mov dword ptr [rip + listed_object_count], 0
	inc dword ptr [rip + game_native_call_count]
	jmp .L54c98
.L54acc:
	cmp ebx, 1280
	jl .L54b33
	mov eax, 1280
	add eax, dword ptr [rip + listed_saved_object_count]
	cmp ebx, eax
	jge .L54b33
	mov r14, qword ptr [rip + listed_object_records]
	imul rbx, rbx, 40
	lea rdi, [r14 + rbx - 51200]
	vzeroupper
	call find_listed_object_index
	movsxd rcx, dword ptr [rip + listed_object_count]
	test eax, eax
	js .L54c55
	mov rdx, qword ptr [rip + listed_object_handles]
	dec rcx
	mov eax, eax
	mov rsi, rcx
	shl rax, 4
	shl rsi, 4
	vmovups xmm0, xmmword ptr [rdx + rsi]
	vmovups xmmword ptr [rdx + rax], xmm0
	jmp .L54c84
.L54b33:
	mov eax, ebx
	and eax, -64
	cmp eax, 1024
	jne .L54c98
	lea rdi, [rbp - 1856]
	vzeroupper
	call get_listed_object_handles
	mov esi, dword ptr [rip + peds_int_2e3654]
	cmp rbx, 1038
	sete cl
	test esi, esi
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L54c14
	xor r14d, r14d
	push 1
	pop r15
	push 5
	pop r12
	push 3
	pop r13
	xor ebx, ebx
.L54b83:
	movsxd rax, esi
	cmp rbx, rax
	jge .L54c34
	mov rdi, qword ptr [rip + targeted_ped_handles]
	add rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .L54c02
	mov rsi, qword ptr [rip + targeted_ped_handles]
	mov edi, NATIVE_DETACH_ENTITY
	add rsi, r14
	push 4
	pop rdx
	mov rcx, r15
	mov r8, r15
	xor r9d, r9d
	call call_native_int
	mov rsi, qword ptr [rip + targeted_ped_handles]
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov edx, r12d
	mov rcx, r15
	mov r8, r15
	xor r9d, r9d
	add rsi, r14
	call call_native_int
	mov rsi, qword ptr [rip + targeted_ped_handles]
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov edx, r13d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	add rsi, r14
	call call_native_int
.L54c02:
	mov esi, dword ptr [rip + peds_int_2e3654]
	inc rbx
	add r14, 16
	jmp .L54b83
.L54c14:
	cmp rbx, 1043
	je .L56d2a
	cmp ebx, 1051
	jne .L56d79
	call draw_queued_marker_lines
	jmp .L54c90
.L54c34:
	lea rdi, [rip + aOiDroppedDCarr]
	xor eax, eax
	call write_log_line
	and dword ptr [rip + peds_int_2e3654], 0
	mov dword ptr [rip + is_second_ped_list_dirty], 1
	jmp .L54c90
.L54c55:
	cmp ecx, 63
	jg .L54c8a
	add r14, rbx
	mov rdx, qword ptr [rip + listed_object_handles]
	mov rsi, rcx
	inc ecx
	mov rax, qword ptr [r14 - 51200]
	shl rsi, 4
	mov qword ptr [rdx + rsi], rax
	mov rax, qword ptr [r14 - 51192]
	mov qword ptr [rdx + rsi + 8], rax
.L54c84:
	mov dword ptr [rip + listed_object_count], ecx
.L54c8a:
	inc dword ptr [rip + game_native_call_count]
.L54c90:
	push 3
	pop rdi
	call play_ui_sound
.L54c98:
	xor ebx, ebx
.L54c9a:
	mov eax, dword ptr [rip + listed_object_count]
	cmp ebx, 63
	jg .L54d03
	cmp ebx, eax
	jge .L54d03
	mov rdi, qword ptr [rip + listed_object_handles]
	movsxd r14, ebx
	shl r14, 4
	add rdi, r14
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	jne .L54cff
	mov rax, qword ptr [rip + listed_object_handles]
	movsxd rcx, dword ptr [rip + listed_object_count]
	dec ebx
	shl rcx, 4
	mov rcx, qword ptr [rax + rcx - 16]
	mov qword ptr [rax + r14], rcx
	movsxd rcx, dword ptr [rip + listed_object_count]
	shl rcx, 4
	mov rcx, qword ptr [rax + rcx - 8]
	mov qword ptr [rax + r14 + 8], rcx
	dec dword ptr [rip + listed_object_count]
.L54cff:
	inc ebx
	jmp .L54c9a
.L54d03:
	push -1
	pop rax
	mov dword ptr [rbp - 112], eax
	push 8
	pop rax
	xor r14d, r14d
	xor r13d, r13d
	mov qword ptr [rbp - 80], rax
.L54d16:
	cmp r13, 13
	je .L54f52
	lea rax, [rip + peds_pointer_224540]
	mov rax, qword ptr [rax + 8*r13]
	cmp dword ptr [rax], 0
	je .L54d39
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L54db5
.L54d39:
	imul rbx, r13, 2056
	mov r12, r14
	xor r15d, r15d
.L54d46:
	mov rdi, qword ptr [rip + ped_group_lists]
	movsxd rax, dword ptr [rdi + rbx + 2048]
	cmp r15, rax
	jge .L54d87
	add rdi, r14
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L54d7e
	mov rsi, qword ptr [rip + ped_group_lists]
	mov edi, r13d
	xor edx, edx
	add rsi, r14
	call apply_toggle_to_object
.L54d7e:
	inc r15
	add r14, 16
	jmp .L54d46
.L54d87:
	add rdi, rbx
	lea rax, [rip + ped_slot_flags]
	mov r14, r12
	and dword ptr [rdi + 2048], 0
	mov byte ptr [r13 + rax], 0
.L54da1:
	mov eax, 2056
	inc r13
	add qword ptr [rbp - 80], rax
	add r14, rax
	jmp .L54d16
.L54db5:
	lea rax, [rip + ped_slot_flags]
	cmp byte ptr [r13 + rax], 0
	mov byte ptr [r13 + rax], 1
	je .L54de0
	lea eax, [r13 + 2*r13]
	add eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	test edx, edx
	jne .L54da1
.L54de0:
	imul rbx, r13, 2056
	mov qword ptr [rbp - 128], r14
	xor r14d, r14d
.L54dee:
	mov rdi, qword ptr [rip + ped_group_lists]
	cmp r14d, dword ptr [rdi + rbx + 2048]
	jge .L54e4e
	movsxd r15, r14d
	add rdi, rbx
	shl r15, 4
	add rdi, r15
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	jne .L54e49
	mov rax, qword ptr [rip + ped_group_lists]
	dec r14d
	movsxd rdx, dword ptr [rax + rbx + 2048]
	lea rcx, [rax + rbx]
	lea esi, [rdx - 1]
	shl rdx, 4
	mov dword ptr [rax + rbx + 2048], esi
	vmovups xmm0, xmmword ptr [rdx + rcx - 16]
	vmovups xmmword ptr [r15 + rcx], xmm0
.L54e49:
	inc r14d
	jmp .L54dee
.L54e4e:
	mov eax, dword ptr [rbp - 112]
	test eax, eax
	jns .L54e64
	lea rdi, [rbp - 1856]
	vzeroupper
	call get_listed_object_handles
.L54e64:
	mov ecx, eax
	xor r14d, r14d
	mov dword ptr [rbp - 112], eax
	mov qword ptr [rbp - 64], r13
	mov qword ptr [rbp - 96], rbx
	sar ecx, 31
	andn r8d, ecx, eax
.L54e7c:
	cmp r14, r8
	je .L54f49
	mov rcx, qword ptr [rip + ped_group_lists]
	mov rax, r14
	xor r15d, r15d
	shl rax, 4
	lea r12, [rbp + rax - 1856]
	mov eax, dword ptr [rcx + rbx + 2048]
	add rcx, qword ptr [rbp - 80]
	mov edx, eax
	sar edx, 31
	andn r13d, edx, eax
	shl r13, 4
.L54eb7:
	cmp r13, r15
	je .L54ed8
	mov rdx, qword ptr [rcx + r15 - 8]
	cmp rdx, qword ptr [r12]
	jne .L54ed2
	mov rdx, qword ptr [rcx + r15]
	cmp rdx, qword ptr [r12 + 8]
	je .L54edf
.L54ed2:
	add r15, 16
	jmp .L54eb7
.L54ed8:
	cmp eax, 127
	jle .L54ee5
	jmp .L54f3d
.L54edf:
	test byte ptr [rbp - 64], 11
	jne .L54f3d
.L54ee5:
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r12
	push 1
	pop rdx
	mov rbx, r8
	vzeroupper
	call apply_toggle_to_object
	mov r8, rbx
	mov rbx, qword ptr [rbp - 96]
	cmp r13, r15
	jne .L54f3d
	test eax, eax
	je .L54f3d
	mov rcx, qword ptr [rip + ped_group_lists]
	mov rax, qword ptr [r12]
	movsxd rsi, dword ptr [rcx + rbx + 2048]
	lea rdx, [rcx + rbx]
	lea edi, [rsi + 1]
	shl rsi, 4
	mov qword ptr [rsi + rdx], rax
	mov rax, qword ptr [r12 + 8]
	mov dword ptr [rcx + rbx + 2048], edi
	mov qword ptr [rsi + rdx + 8], rax
.L54f3d:
	mov r13, qword ptr [rbp - 64]
	inc r14
	jmp .L54e7c
.L54f49:
	mov r14, qword ptr [rbp - 128]
	jmp .L54da1
.L54f52:
	lea rdi, [rbp - 240]
	lea rsi, [rbp - 176]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L553e0
	mov eax, dword ptr [rip + peds_int_2e36a8]
	mov r13d, 1536
	mov ebx, 255
	lea r15, [rip + jpt_54FFA]
	xor r12d, r12d
.L54f8b:
	test dword ptr [rip + menu_frame_counter], 3
	jne .L550d0
	cmp r12d, eax
	jge .L550d0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov ecx, r12d
	xor edx, edx
	movsxd r14, r12d
	shl ecx, 7
	shl r14, 4
	lea eax, [rcx + 4*rax]
	div r13d
	mov rsi, qword ptr [rip + ped_order_list]
	mov ecx, edx
	movzx eax, dl
	shr ecx, 8
	mov r8, qword ptr [rsi + r14]
	lea rdi, [rsi + r14]
	mov qword ptr [rbp - 624], r8
	mov rsi, qword ptr [rsi + r14 + 8]
	mov qword ptr [rbp - 616], rsi
	cmp ecx, 5
	ja .L5500b
	movsxd r8, dword ptr [r15 + 4*rcx]
	mov esi, 255
	add r8, r15
	jmp r8
	mov esi, eax
	xor esi, 255
	jmp .L5500d
	mov esi, eax
	jmp .L5500d
.L5500b:
	xor esi, esi
.L5500d:
	lea r8d, [rcx - 1]
	mov r9d, eax
	mov r10d, ecx
	mov r11d, 0
	cmp r8d, 2
	mov r8d, eax
	cmovb r8d, ebx
	xor r9d, ebx
	sub r10d, 3
	cmove r11d, r9d
	cmp edx, 768
	lea edx, [rcx - 2]
	cmovb r11d, r8d
	cmp r10d, 2
	cmovb eax, ebx
	cmp ecx, 5
	mov ecx, esi
	mov esi, 0
	cmovne r9d, esi
	cmp edx, 3
	mov qword ptr [rbp - 608], rcx
	mov qword ptr [rbp - 600], r11
	cmovb r9d, eax
	mov qword ptr [rbp - 592], r9
	call get_entity_from_handle
	test rax, rax
	je .L550a4
	mov edi, GAME_6B83D80
	lea rsi, [rbp - 624]
	push 5
	pop rdx
	lea rcx, [rbp - 752]
	call call_native_guarded
	mov eax, dword ptr [rip + peds_int_2e36a8]
	inc r12d
	jmp .L54f8b
.L550a4:
	movsxd rdx, dword ptr [rip + peds_int_2e36a8]
	mov rcx, qword ptr [rip + ped_order_list]
	lea eax, [rdx - 1]
	shl rdx, 4
	mov dword ptr [rip + peds_int_2e36a8], eax
	vmovups xmm0, xmmword ptr [rcx + rdx - 16]
	vmovups xmmword ptr [rcx + r14], xmm0
	jmp .L54f8b
.L550d0:
	mov r12d, 12336
	xor r13d, r13d
	lea rbx, [rbp - 624]
	push 4
	pop r14
	lea r15, [rbp - 752]
.L550eb:
	mov rax, qword ptr [rip + ped_group_lists]
	movsxd rcx, dword ptr [rax + 14384]
	cmp r13, rcx
	jge .L5515b
	mov rcx, qword ptr [rax + r12]
	lea rdi, [rax + r12]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 624], rcx
	mov rax, qword ptr [rax + r12 + 8]
	mov qword ptr [rbp - 616], rax
	vmovaps xmmword ptr [rbp - 608], xmm0
	call get_entity_from_handle
	test rax, rax
	je .L55152
	vmovaps xmm0, xmmword ptr [rip + peds_block_2420c0]
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r15
	vmovaps xmmword ptr [rbp - 608], xmm0
	call call_native_guarded
.L55152:
	inc r13
	add r12, 16
	jmp .L550eb
.L5515b:
	vmovss xmm0, dword ptr [rbp - 176]
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rbp - 172]
	vmovss dword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rbp - 168]
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss dword ptr [rbp - 112], xmm0
	push 7
	pop r12
	mov qword ptr [rbp - 64], 0
.L55196:
	cmp r12, 9
	ja .L552f7
	imul rbx, r12, 2056
	mov r15d, 14392
	xor r13d, r13d
.L551b0:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 3
	pop rcx
	div ecx
	test edx, edx
	jne .L552e6
	mov rdi, qword ptr [rip + ped_group_lists]
	movsxd rax, dword ptr [rdi + rbx + 2048]
	cmp r13, rax
	jge .L552e6
	add rdi, qword ptr [rbp - 64]
	add rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .L552da
	mov rdi, rax
	lea rsi, [rbp - 624]
	mov r14, rax
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 96]
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rbp - 112]
	vsubss xmm1, xmm1, dword ptr [rbp - 620]
	vsubss xmm0, xmm0, dword ptr [rbp - 624]
	vsubss xmm2, xmm2, dword ptr [r14 + 120]
	vmulss xmm3, xmm1, xmm1
	vfmadd231ss xmm3, xmm0, xmm0
	vsqrtss xmm3, xmm3, xmm3
	vaddss xmm3, xmm3, dword ptr [rip + int_2403c8]
	cmp r12, 7
	jne .L55283
	vucomiss xmm3, dword ptr [rip + int_2407dc]
	jbe .L55283
	vdivss xmm0, xmm0, xmm3
	vdivss xmm1, xmm1, xmm3
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovss xmm4, dword ptr [rip + int_240a0c]
	mov rdi, qword ptr [rip + ped_group_lists]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x15,0x5e,0xaf,0x1e,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x15,0xa3,0xb2,0x1e,0x00
.endif
	add rdi, r15
	vmulss xmm0, xmm0, xmm4
	vmulss xmm1, xmm1, xmm4
	jmp .L552d2
.L55283:
	cmp r12, 9
	jne .L552da
	vdivss xmm4, xmm0, xmm3
	vaddss xmm5, xmm3, dword ptr [rip + int_23fc0c]
	vdivss xmm1, xmm1, xmm3
	vmovss xmm3, dword ptr [rip + int_23fe10]
	vmulss xmm2, xmm2, dword ptr [rip + int_2407dc]
	mov rax, qword ptr [rip + ped_group_lists]
	lea rdi, [rax + r15 + 4112]
	vmulss xmm0, xmm4, xmm5
	vaddss xmm0, xmm0, xmm0
	vfnmadd231ss xmm0, xmm1, xmm3
	vmulss xmm1, xmm1, xmm5
	vaddss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm3, xmm4
.L552d2:
	push 1
	pop rsi
	call set_entity_velocity
.L552da:
	inc r13
	add r15, 16
	jmp .L551b0
.L552e6:
	add qword ptr [rbp - 64], 4112
	add r12, 2
	jmp .L55196
.L552f7:
	mov eax, dword ptr [rip + selected_ped_outfit_number]
	lea ecx, [rax - 1]
	cmp ecx, 8
	ja .L553e0
	lea rax, [rax + 2*rax]
	lea rbx, [rip + data_272720]
	mov r14d, 16448
	xor r15d, r15d
	lea r12, [rbp - 752]
	add rbx, rax
.L55327:
	mov rdi, qword ptr [rip + ped_group_lists]
	movsxd rax, dword ptr [rdi + 18496]
	cmp r15, rax
	jge .L553e0
	add rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .L553d4
	mov rdi, rax
	lea rsi, [rbp - 304]
	mov r13, rax
	call get_entity_coords_2d
	vmovsd xmm1, qword ptr [rbp - 304]
	vmovss xmm0, dword ptr [rip + int_240138]
	movzx eax, byte ptr [rbx - 1]
	mov edi, NATIVE_DRAW_LIGHT_WITH_RANGE
	lea rsi, [rbp - 624]
	vaddss xmm0, xmm0, dword ptr [r13 + 120]
	vmovsd qword ptr [rbp - 624], xmm1
	vpmovzxbq xmm1, word ptr [rbx - 3]
	vmovss dword ptr [rbp - 616], xmm0
	and dword ptr [rbp - 612], 0
	vmovdqa xmmword ptr [rbp - 608], xmm1
	mov qword ptr [rbp - 592], rax
	mov qword ptr [rbp - 584], 1082130432
	mov qword ptr [rbp - 576], 1090519040
	push 7
	pop rdx
	mov rcx, r12
	call call_native_guarded
.L553d4:
	inc r15
	add r14, 16
	jmp .L55327
.L553e0:
	xor r13d, r13d
.L553e3:
	cmp r13d, 8
	je .L560b8
	mov r12, qword ptr [rip + object_scan_result_buffer]
	mov ecx, dword ptr [r12 + 1024]
	test ecx, ecx
	je .L560b8
	movsxd rax, dword ptr [r12 + 1028]
	cmp eax, ecx
	jge .L560b8
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, dword ptr [r12 + 1044]
	js .L560b8
	shl rax, 4
	add r12, rax
	mov rdi, r12
	call get_entity_from_handle
	mov r14, rax
	mov rax, qword ptr [rip + object_scan_result_buffer]
	test r14, r14
	je .L554b7
	mov ecx, dword ptr [rax + 1028]
	mov ebx, dword ptr [rax + 1032]
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 752]
	lea rsi, [rbp - 240]
	vmovups ymmword ptr [rbp - 624], ymm0
	mov dword ptr [rbp - 80], ecx
	vzeroupper
	call get_player_position
	xor r15d, r15d
	test eax, eax
	je .L55ffe
	mov rdi, r12
	mov dword ptr [rbp - 64], r13d
	call get_saved_object_flags
	movzx edi, al
	mov dword ptr [rbp - 96], eax
	call get_collision_flag_from_state
	mov r13d, eax
	test eax, eax
	je .L554d7
	mov eax, ebx
	and eax, -4
	cmp eax, 4
	jne .L554bf
.L554aa:
	mov rdi, r12
	mov rsi, r14
	call release_held_object
	jmp .L554d7
.L554b7:
	xor r15d, r15d
	jmp .L56005
.L554bf:
	lea eax, [rbx - 9]
	cmp eax, 5
	setb al
	cmp ebx, 12
	setne cl
	cmp ebx, 23
	je .L554aa
	and cl, al
	jne .L554aa
.L554d7:
	mov rdi, r14
	lea rsi, [rbp - 176]
	call get_entity_coords_2d
	vmovss xmm2, dword ptr [r14 + 120]
	vmovss dword ptr [rbp - 168], xmm2
	cmp ebx, 29
	ja .L55d5c
	vmovsd xmm3, qword ptr [rbp - 176]
	vmovsd xmm1, qword ptr [rbp - 240]
	mov eax, ebx
	lea rcx, [rip + jpt_5552E]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	vsubps xmm4, xmm3, xmm1
	vmovshdup xmm5, xmm4
	vmulss xmm0, xmm5, xmm5
	vfmadd231ss xmm0, xmm4, xmm4
	jmp rax
	test r13d, r13d
	mov r13d, dword ptr [rbp - 64]
	je .L55ffe
	cmp ebx, 5
	je .L55df9
	cmp ebx, 4
	jne .L55e2b
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 9
	pop rsi
	div esi
	mov eax, dword ptr [rip + menu_frame_counter]
	vmovss xmm2, dword ptr [rip + int_23fd74]
	mov ecx, edx
	xor edx, edx
	add ecx, -4
	vcvtsi2ss xmm0, xmm15, ecx
	div esi
	xor edx, edx
	div esi
	add edx, -4
	vcvtsi2ss xmm1, xmm15, edx
	jmp .L55e25
	test r13d, r13d
	je .L55c8f
	lea r14, [rbp - 1856]
	mov rdi, r12
	mov rsi, r14
	call get_entity_rotation_degrees
	xor eax, eax
	cmp ebx, 10
	lea rcx, [rip + peds_data_243790]
	mov rdi, r12
	mov rsi, r14
	sete al
	shl eax, 2
	vmovss xmm0, dword ptr [rax + rcx]
	vaddss xmm0, xmm0, dword ptr [rax + r14 + 4]
	vmovss dword ptr [rax + r14 + 4], xmm0
	call set_entity_rotation_radians
	jmp .L55d58
	vmovss xmm1, dword ptr [rip + int_24003c]
	mov r13d, dword ptr [rbp - 64]
	vucomiss xmm1, xmm0
	jbe .L555f6
	cmp dword ptr [rip + is_player_control_blocked], 0
	je .L55ffe
.L555f6:
	vaddss xmm1, xmm2, dword ptr [rip + int_2402c0]
	vmovaps xmm0, xmmword ptr [rbp - 752]
	xor eax, eax
	xor ecx, ecx
	test ebx, ebx
	lea rsi, [rbp - 1856]
	sete al
	setne cl
	shl eax, 24
	add ecx, ecx
	add rax, 1036831949
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 32], rcx
	mov qword ptr [rsi + 40], 1065353216
	mov qword ptr [rsi + 48], 1
	and qword ptr [rsi + 56], 0
	mov qword ptr [rsi + 64], rax
	vmovlps qword ptr [rsi + 16], xmm3
	vmovss dword ptr [rsi + 24], xmm1
	and dword ptr [rsi + 28], 0
	push 9
	pop rdx
	lea rcx, [rbp - 624]
	mov edi, NATIVE_ADD_OWNED_EXPLOSION
	call call_native_guarded
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + object_scan_result_buffer]
	add eax, 4
	mov dword ptr [rcx + 1044], eax
	jmp .L55ffa
	mov rdi, r12
	vmovaps xmmword ptr [rbp - 128], xmm3
	vmovaps xmmword ptr [rbp - 112], xmm2
	call get_model_hash_by_handle
	mov qword ptr [rbp - 1840], 1109393408
	and qword ptr [rbp - 1824], 0
	test rax, rax
	mov rbx, rax
	mov eax, dword ptr [rip + marker_line_count]
	mov r13d, dword ptr [rbp - 64]
	mov qword ptr [rbp - 1816], 1
	sete cl
	cmp eax, 8
	setge dl
	xor r15d, r15d
	or dl, cl
	jne .L55ffe
	mov ecx, eax
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vmovaps xmm2, xmmword ptr [rbp - 128]
	sar ecx, 31
	andn eax, ecx, eax
	xor ecx, ecx
	imul rax, rax, 24
	add rax, 24
.L556f4:
	lea rdx, [rcx + 24]
	cmp rax, rdx
	je .L55f9d
	lea rsi, [rip + peds_data_2e36c0]
	cmp qword ptr [rcx + rsi + 16], rbx
	mov rcx, rdx
	je .L55ffa
	jmp .L556f4
	test r13d, r13d
	mov r13d, dword ptr [rbp - 64]
	je .L55ffe
	mov rax, qword ptr [r12]
	lea rsi, [rbp - 1856]
	vsqrtss xmm0, xmm0, xmm0
	mov qword ptr [rsi], rax
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rsi + 8], rax
	push 1
	pop rax
	vaddss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vmovaps ymm1, ymmword ptr [rip + block_244a20]
	mov qword ptr [rsi + 16], rax
	vmovups ymmword ptr [rsi + 56], ymm1
	vbroadcastss xmm1, dword ptr [rip + int_23fd10]
	mov qword ptr [rsi + 88], rax
	and qword ptr [rsi + 96], 0
	vbroadcastss xmm0, xmm0
	vdivps xmm0, xmm4, xmm0
	vmovsd xmm0, xmm1, xmm0
	vmulps xmm0, xmm0, xmmword ptr [rip + peds_block_240e20]
	vmovaps xmm1, xmmword ptr [rip + peds_block_241150]
	vmovups xmmword ptr [rsi + 24], xmm0
	vmovups xmmword ptr [rsi + 40], xmm1
	push 13
	pop rdx
	lea rcx, [rbp - 624]
	mov edi, NATIVE_APPLY_FORCE_TO_ENTITY
	jmp .L55efa
	lea rsi, [rbp - 304]
	mov rdi, r14
	call get_ped_task_info_value
	vmovaps xmm0, xmmword ptr [rbp - 752]
	mov ecx, eax
	mov qword ptr [rbp - 1856], rcx
	vmovups xmmword ptr [rbp - 1848], xmm0
	push 1
	pop rcx
	mov qword ptr [rbp - 1832], rcx
	mov qword ptr [rbp - 1824], rcx
	test eax, eax
	je .L55c8f
	lea rsi, [rbp - 1856]
	push 5
	pop rdx
	lea rcx, [rbp - 624]
	mov edi, GAME_6D04050
	call call_native_guarded
	jmp .L55d58
	push 3
	pop rcx
	cmp dword ptr [rip + ped_order_choice], 0
	js .L55f07
	mov eax, dword ptr [rip + ped_order_choice]
	mov r13d, dword ptr [rbp - 64]
	cmp eax, 3
	jg .L55f0b
	movsxd rcx, dword ptr [rip + ped_order_choice]
	jmp .L55f0b
	test r13d, r13d
	mov r13d, dword ptr [rbp - 64]
	je .L55ffe
	lea r8, [rip + peds_data_272700]
	lea rsi, [rbp - 752]
	push 1
	pop r15
	mov rdi, r12
	mov edx, r15d
	xor ecx, ecx
	xor r9d, r9d
	call attach_entity_to_target
	movsxd rax, dword ptr [rip + peds_int_2e3654]
	cmp rax, 63
	jg .L55ffe
	mov rcx, qword ptr [r12]
	mov rdx, qword ptr [rip + targeted_ped_handles]
	mov rsi, rax
	inc eax
	shl rsi, 4
	mov qword ptr [rdx + rsi], rcx
	mov rcx, qword ptr [r12 + 8]
	mov dword ptr [rip + peds_int_2e3654], eax
	mov qword ptr [rdx + rsi + 8], rcx
	jmp .L55ffe
	mov r13d, dword ptr [rbp - 64]
	xor ebx, ebx
	xor r14d, r14d
.L558af:
	movsxd rax, dword ptr [rip + listed_saved_object_count]
	cmp r14, rax
	jge .L55ffa
	mov rax, qword ptr [rip + listed_object_records]
	mov rcx, qword ptr [rax + rbx]
	cmp rcx, qword ptr [r12]
	jne .L5592b
	mov rcx, qword ptr [rax + rbx + 8]
	cmp rcx, qword ptr [r12 + 8]
	jne .L5592b
	mov rsi, qword ptr [rip + ped_door_value]
	lea rcx, [rip + ped_door_keys]
	lea rdx, [rip + ped_door_values]
	mov qword ptr [rbp - 1856], rcx
	mov qword ptr [rbp - 1848], 32
	mov qword ptr [rbp - 1840], rsi
	mov qword ptr [rbp - 1832], rdx
	vmovups ymm0, ymmword ptr [rbp - 1856]
	mov rdi, qword ptr [rax + rbx + 24]
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call freeze_entity_once
.L5592b:
	inc r14
	add rbx, 40
	jmp .L558af
	mov ecx, dword ptr [rbp - 96]
	test r13d, r13d
	sete al
	and ecx, 4
	shr ecx, 2
	or cl, al
	jne .L55d5c
	mov rdi, r12
	call get_model_hash_by_handle
	mov r13d, dword ptr [rbp - 64]
	test rax, rax
	je .L55ffe
	lea rdi, [rip + aCopy]
	mov rbx, rax
	call translate_text
	lea rdx, [rbp - 176]
	mov rdi, rbx
	mov rsi, r12
	xor ecx, ecx
	mov r8, rax
	call queue_spawn_with_parent
	xor r15d, r15d
	test eax, eax
	setne r15b
	jmp .L55ffe
	cmp dword ptr [rbp - 80], 0
	jne .L55d58
	lea rbx, [rbp - 1856]
	vmovshdup xmm0, xmm3
	lea rdi, [rbp - 752]
	vmovaps xmmword ptr [rbp - 112], xmm2
	vmovaps xmmword ptr [rbp - 128], xmm3
	mov rsi, rbx
	vmovaps xmmword ptr [rbp - 80], xmm0
	call get_vehicle_or_self_entity
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovss xmm3, dword ptr [rip + int_2408bc]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	mov rdi, rbx
	vaddss xmm2, xmm0, dword ptr [rip + int_23ff68]
	vmovaps xmm0, xmmword ptr [rbp - 128]
	call set_entity_position
	jmp .L55d58
	push 4
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_STOP_ENTITY_FIRE
	mov rsi, r12
	mov r8, rcx
	jmp .L55d50
	push 2
	pop rdx
	mov edi, NATIVE_FIX_OBJECT_FRAGMENT
	jmp .L55bc2
	mov r15, qword ptr [r14 + 56]
	mov rdi, r15
	call is_valid_pointer
	xor ebx, ebx
	test eax, eax
	je .L55f26
	mov r15, qword ptr [r15 + 408]
	jmp .L55f29
	test r13d, r13d
	mov r13d, dword ptr [rbp - 64]
	jne .L55b75
	jmp .L55ffe
	test byte ptr [rbp - 96], 2
	mov r13d, dword ptr [rbp - 64]
	jne .L55ffe
	mov rax, qword ptr [r12]
	lea rsi, [rbp - 1856]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi], rax
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rsi + 8], rax
	vmovups ymmword ptr [rsi + 16], ymm0
	and qword ptr [rsi + 48], 0
	push 7
	pop rdx
	lea rcx, [rbp - 624]
	mov edi, NATIVE_SET_ENTITY_HEALTH
	jmp .L55efa
	test r13d, r13d
	mov r13d, dword ptr [rbp - 64]
	je .L55ffe
	mov rax, qword ptr [rip + object_scan_result_buffer]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovaps xmmword ptr [rbp - 96], xmm1
	mov eax, dword ptr [rax + 1024]
	test eax, eax
	je .L55ac3
	vcvtsi2ss xmm0, xmm15, eax
.L55ac3:
	vcvtsi2ss xmm1, xmm15, dword ptr [rbp - 80]
	vmulss xmm1, xmm1, dword ptr [rip + int_23fc04]
	vdivss xmm0, xmm1, xmm0
	vaddss xmm0, xmm0, dword ptr [rip + peds_int_23fefc]
	vmovss dword ptr [rbp - 80], xmm0
	call cos_approx
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovaps xmm2, xmm0
	vmulss xmm1, xmm0, xmm0
	vmovss xmm4, dword ptr [rbp - 80]
	lea rcx, [rbp - 1856]
	vfnmadd213ss xmm2, xmm0, xmm3
	vcmpltss xmm1, xmm1, xmm3
	vxorps xmm3, xmm3, xmm3
	vcmpltss xmm3, xmm4, xmm3
	vsqrtss xmm2, xmm2, xmm2
	vandps xmm1, xmm1, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vxorps xmm2, xmm1, xmm2
	vblendvps xmm1, xmm1, xmm2, xmm3
	vbroadcastss xmm2, dword ptr [rip + int_23fd78]
	vinsertps xmm0, xmm0, xmm1, 16
	vfmadd213ps xmm2, xmm0, xmmword ptr [rbp - 96]
	vmovss xmm0, dword ptr [rbp - 232]
	vaddss xmm0, xmm0, dword ptr [rip + int_2407e0]
	vmovlps qword ptr [rcx], xmm2
	vmovss dword ptr [rcx + 8], xmm0
	push 8
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, r12
	xor r9d, r9d
	call call_native_with_position
.L55b75:
	mov rdi, r12
	mov rsi, r14
	call detach_entity_from_ped
	jmp .L55ffa
	push 4
	pop rdx
	push 1
	pop rbx
	mov edi, NATIVE_DETACH_ENTITY
	mov rsi, r12
	mov rcx, rbx
	mov r8, rbx
	xor r9d, r9d
	call call_native_int
	push 5
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r12
	mov rcx, rbx
	mov r8, rbx
	xor r9d, r9d
	call call_native_int
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
.L55bc2:
	mov rsi, r12
	xor ecx, ecx
	jmp .L55d4d
	mov rdi, r14
	call release_entity_scale_slots
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov rdi, r14
	call set_matrix_scale
	jmp .L55d58
	test byte ptr [rbp - 96], 2
	mov r13d, dword ptr [rbp - 64]
	jne .L55ffe
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + peds_int_2ca8bc]
	vmovss xmm1, dword ptr [rip + int_240a00]
	mov rdi, r14
	mov rsi, r12
	vdivss xmm0, xmm0, xmm1
	call hook_entity_scale
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + peds_int_2ca8bc]
	mov rdi, r14
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	call set_matrix_scale
	jmp .L55ffa
	mov rax, qword ptr [r12]
	test byte ptr [rbp - 96], 32
	mov qword ptr [rbp - 1856], rax
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rbp - 1848], rax
	jne .L55e4f
	test r13d, r13d
	je .L55c8f
	lea rdi, [rbp - 1856]
	lea rbx, [rbp - 304]
	mov qword ptr [rbx], rdi
	call does_entity_need_control
	push 1
	pop r15
	lea rcx, [rbp - 624]
	mov edi, NATIVE_DELETE_OBJECT
	mov rsi, rbx
	mov edx, r15d
	call call_native_guarded
	jmp .L55d5c
.L55c8f:
	xor r15d, r15d
	jmp .L55d5c
	test byte ptr [rbp - 96], 30
	mov r13d, dword ptr [rbp - 64]
	jne .L55ffe
	push 3
	pop rbx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r12
	mov edx, ebx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vmovaps xmmword ptr [rbp - 96], xmm4
	vmovaps xmmword ptr [rbp - 80], xmm5
	call call_native_int
	push 1
	pop rcx
	mov edi, NATIVE_SET_ENTITY_DYNAMIC
	mov rsi, r12
	mov edx, ebx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm1, dword ptr [rbp - 96]
	vmulss xmm1, xmm1, dword ptr [rbp - 80]
	jmp .L55e25
	mov rdx, qword ptr [r12]
	mov rcx, qword ptr [r12 + 8]
	and qword ptr [rsp], 0
	xor ebx, ebx
	push 2
	pop rsi
	mov edi, GAME_6C18860
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rcx, rax
	mov edx, 3496992350
	shl rcx, 32
	lea rcx, [rcx + rdx + 797974946]
	sar rcx, 32
	cmp eax, 15
	cmovge rcx, rbx
	push 3
	pop rdx
	mov edi, NATIVE_SET_OBJECT_TINT_INDEX
	mov rsi, r12
.L55d4d:
	xor r8d, r8d
.L55d50:
	xor r9d, r9d
	call call_native_int
.L55d58:
	push 1
	pop r15
.L55d5c:
	mov r13d, dword ptr [rbp - 64]
	jmp .L55ffe
	mov rax, qword ptr [rip + ped_order_list]
	movsxd rcx, dword ptr [rip + peds_int_2e36a8]
	lea rsi, [rax + 8]
	push -1
	pop rdx
	mov r13d, dword ptr [rbp - 64]
	xor edi, edi
.L55d80:
	cmp rdi, rcx
	jge .L55daf
	test edx, edx
	jns .L55daf
	mov rdx, qword ptr [rsi - 8]
	cmp rdx, qword ptr [r12]
	jne .L55da3
	mov rdx, qword ptr [rsi]
	cmp rdx, qword ptr [r12 + 8]
	push -1
	pop rdx
	cmove edx, edi
	jmp .L55da6
.L55da3:
	push -1
	pop rdx
.L55da6:
	inc rdi
	add rsi, 16
	jmp .L55d80
.L55daf:
	mov esi, dword ptr [rip + peds_int_2ca8b8]
	cmp esi, 9
	jle .L55e63
	push 1
	pop r15
	cmp ecx, 63
	jg .L55ffe
	test edx, edx
	jns .L55ffe
	mov rdx, qword ptr [r12]
	mov rsi, rcx
	inc ecx
	shl rsi, 4
	mov qword ptr [rax + rsi], rdx
	mov rdx, qword ptr [r12 + 8]
	mov dword ptr [rip + peds_int_2e36a8], ecx
	mov qword ptr [rax + rsi + 8], rdx
	jmp .L55ffe
.L55df9:
	vsqrtss xmm0, xmm0, xmm0
	vmovss xmm2, dword ptr [rip + int_240670]
	vaddss xmm1, xmm0, dword ptr [rip + int_2403c8]
	vdivss xmm0, xmm4, xmm1
	vdivss xmm1, xmm5, xmm1
	vmulss xmm0, xmm0, xmm2
	vmulss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rip + int_24033c]
.L55e25:
	push 1
	pop r15
	jmp .L55e3f
.L55e2b:
	vmovss xmm2, dword ptr [rip + int_23fe10]
	push 1
	pop r15
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
.L55e3f:
	mov rdi, r12
	mov esi, r15d
	call set_entity_velocity
	jmp .L55ffe
.L55e4f:
	lea rdi, [rbp - 1856]
	push 4
	pop rsi
	call delete_tracked_entity
	jmp .L55d58
.L55e63:
	test edx, edx
	js .L55e94
	mov rsi, rcx
	mov edx, edx
	dec rcx
	shl rsi, 4
	shl rdx, 4
	mov rsi, qword ptr [rax + rsi - 16]
	mov qword ptr [rax + rdx], rsi
	mov dword ptr [rip + peds_int_2e36a8], ecx
	shl rcx, 4
	mov rcx, qword ptr [rax + rcx + 8]
	mov qword ptr [rax + rdx + 8], rcx
.L55e94:
	push 5
	pop rax
	cmp dword ptr [rip + peds_int_2ca8b8], 0
	jle .L55eb5
	mov ecx, dword ptr [rip + peds_int_2ca8b8]
	cmp ecx, 9
	jg .L55eb5
	movsxd rax, dword ptr [rip + peds_int_2ca8b8]
	dec rax
.L55eb5:
	mov rcx, qword ptr [r12]
	lea rsi, [rbp - 1856]
	lea rax, [rax + 2*rax]
	mov qword ptr [rsi], rcx
	mov rcx, qword ptr [r12 + 8]
	mov qword ptr [rsi + 8], rcx
	lea rcx, [rip + data_272720]
	vpmovzxbq xmm0, word ptr [rcx + rax]
	movzx eax, byte ptr [rcx + rax + 2]
	vmovdqa xmmword ptr [rsi + 16], xmm0
	mov qword ptr [rsi + 32], rax
	push 5
	pop rdx
	lea rcx, [rbp - 624]
	mov edi, GAME_6B83D80
.L55efa:
	vzeroupper
	call call_native_guarded
	jmp .L55ffa
.L55f07:
	mov r13d, dword ptr [rbp - 64]
.L55f0b:
	push 3
	pop rdx
	mov edi, GAME_6B69C30
	mov rsi, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .L55ffa
.L55f26:
	xor r15d, r15d
.L55f29:
	mov r13d, dword ptr [rbp - 64]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L55f3e
	movzx ebx, word ptr [r15 + 54]
.L55f3e:
	xor r15d, r15d
	test byte ptr [r14 + 176], 16
	je .L55ffe
	test byte ptr [rbp - 96], 2
	jne .L55ffe
	test ebx, ebx
	je .L55ffe
	mov eax, ebx
	cmp rax, 9
	push 9
	pop r14
	cmovb r14, rax
	neg r14
	push 1
	pop rbx
.L55f75:
	lea rax, [r14 + rbx]
	cmp rax, 1
	je .L55ffa
	push 3
	pop rdx
	mov edi, GAME_6C1BAA0
	mov rsi, r12
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	inc rbx
	jmp .L55f75
.L55f9d:
	lea rsi, [rbp - 1856]
	vinsertps xmm0, xmm2, xmm1, 40
	mov qword ptr [rsi + 24], rbx
	vmovaps xmmword ptr [rsi], xmm0
	push 6
	pop rdx
	lea rcx, [rbp - 624]
	mov edi, GAME_6B5CEF0
	call call_native_guarded
	movsxd rax, dword ptr [rip + marker_line_count]
	vmovaps xmm0, xmmword ptr [rbp - 128]
	lea rdx, [rip + peds_data_2e36c0]
	imul rcx, rax, 24
	inc eax
	mov dword ptr [rip + marker_line_count], eax
	vmovlps qword ptr [rcx + rdx], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovss dword ptr [rcx + rdx + 8], xmm0
	mov qword ptr [rcx + rdx + 16], rbx
.L55ffa:
	push 1
	pop r15
.L55ffe:
	mov rax, qword ptr [rip + object_scan_result_buffer]
.L56005:
	mov esi, dword ptr [rax + 1028]
	mov ecx, dword ptr [rax + 1024]
	inc esi
	mov dword ptr [rax + 1028], esi
	mov edx, dword ptr [rax + 1036]
	add edx, r15d
	xor r15d, 1
	mov dword ptr [rax + 1036], edx
	add dword ptr [rax + 1040], r15d
	cmp esi, ecx
	jl .L560b0
	mov esi, dword ptr [rax + 1032]
	lea rdi, [rip + aOiActionDOnDOf]
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + object_scan_result_buffer]
	cmp dword ptr [rax + 1036], 0
	je .L56065
	push 3
	pop rdi
	call play_ui_sound
	jmp .L56092
.L56065:
	cmp dword ptr [rax + 1032], 1
	jg .L5607e
	cmp dword ptr [rip + is_player_control_blocked], 0
	lea rdi, [rip + aTooCloseTheBla]
	je .L56085
.L5607e:
	lea rdi, [rip + aNoObjectTookTh]
.L56085:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L56092:
	mov rax, qword ptr [rip + object_scan_result_buffer]
	and dword ptr [rax + 1024], 0
	inc dword ptr [rip + game_native_call_count]
	mov dword ptr [rip + is_second_ped_list_dirty], 1
.L560b0:
	inc r13d
	jmp .L553e3
.L560b8:
	cmp dword ptr [rip + is_menu_open], 0
	je .L560e0
	mov eax, dword ptr [rip + menu_page_number]
	mov bl, 1
	cmp eax, 244
	je .L560e2
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 189
	sete bl
	jmp .L560e2
.L560e0:
	xor ebx, ebx
.L560e2:
	cmp dword ptr [rip + nearby_object_filter], 0
	je .L5613f
	mov eax, dword ptr [rip + peds_int_2e3618]
	or eax, dword ptr [rip + peds_int_2e361c]
	or eax, dword ptr [rip + peds_int_2e3620]
	or eax, dword ptr [rip + peds_int_2e3624]
	or eax, dword ptr [rip + peds_int_2e3628]
	or eax, dword ptr [rip + peds_int_2e362c]
	or eax, dword ptr [rip + peds_int_2e3630]
	or eax, dword ptr [rip + peds_int_2e3634]
	or eax, dword ptr [rip + selected_ped_outfit_number]
	or eax, dword ptr [rip + peds_int_2e363c]
	or eax, dword ptr [rip + peds_int_2e3640]
	or eax, dword ptr [rip + peds_int_2e3644]
	or eax, dword ptr [rip + peds_int_2e3648]
	setne r14b
	jmp .L56142
.L5613f:
	xor r14d, r14d
.L56142:
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L56159
	cmp dword ptr [rip + marker_line_count], 0
	je .L56159
	call draw_queued_marker_lines
.L56159:
	or bl, r14b
	mov eax, dword ptr [rip + ped_armor_setting]
	cmp eax, dword ptr [rip + peds_int_2e3650]
	jne .L5618a
	test bl, 1
	movabs rbx, -4294967296
	je .L561ac
	test dword ptr [rip + menu_frame_counter], 63
	jne .L561ac
	push 1
	pop rax
	jmp .L5619a
.L5618a:
	movzx eax, bl
	movabs rbx, -4294967296
	and eax, 1
.L5619a:
	mov ecx, dword ptr [rip + ped_armor_setting]
	mov dword ptr [rip + peds_int_2e3650], ecx
	or dword ptr [rip + is_second_ped_list_dirty], eax
.L561ac:
	cmp dword ptr [rip + is_second_ped_list_dirty], 0
	je .L565e8
	lea rdi, [rbp - 240]
	lea rsi, [rbp - 176]
	call get_player_position
	test eax, eax
	je .L565e8
	mov edi, GAME_EB99520
	call read_game_global_pointer
	mov r14, rax
	test rax, rax
	je .L561ec
	mov rdi, qword ptr [r14 + 32]
	jmp .L561ee
.L561ec:
	xor edi, edi
.L561ee:
	mov qword ptr [rbp - 80], rdi
	call is_valid_pointer
	test eax, eax
	je .L56201
	mov r15d, dword ptr [r14 + 12]
	jmp .L56209
.L56201:
	xor r15d, r15d
	test r14, r14
	je .L56251
.L56209:
	lea eax, [r15 - 32768]
	cmp eax, 4294934529
	jb .L56251
	cmp dword ptr [r14 + 8], 272
	jne .L56251
	mov rax, qword ptr [r14]
	mov edi, GAME_DC27178
	mov qword ptr [rbp - 64], rax
	call read_game_global_pointer
	xor ecx, ecx
	test rax, rax
	je .L56260
	mov rdx, qword ptr [rax + 32]
	test rdx, rdx
	je .L56260
	mov edi, dword ptr [rax + 12]
	mov esi, 256
	cmp edi, esi
	cmovb esi, edi
	jmp .L56264
.L56251:
	mov dword ptr [rip + is_second_ped_list_dirty], 0
	jmp .L565e8
.L56260:
	xor edx, edx
	xor esi, esi
.L56264:
	xor edi, edi
.L56266:
	movsxd r14, ecx
	cmp rdi, rsi
	jae .L562a6
	cmp ecx, 16
	jge .L562a6
	mov r8d, dword ptr [rdx + 4*rdi]
	not r8d
	test r8d, 131071
	jne .L562a1
	mov r9d, dword ptr [rax + 8]
	mov r8, qword ptr [rax]
	inc ecx
	imul r9, rdi
	mov r8, qword ptr [r8 + r9 + 8]
	and r8, -16
	mov qword ptr [rbp + 8*r14 - 752], r8
.L562a1:
	inc rdi
	jmp .L56266
.L562a6:
	mov eax, dword ptr [rip + ped_armor_setting]
	cmp eax, 999
	jle .L562c1
	vmovss xmm0, dword ptr [rip + int_240998]
	mov rcx, qword ptr [rbp - 80]
	jmp .L562e6
.L562c1:
	mov eax, dword ptr [rip + ped_armor_setting]
	mov rcx, qword ptr [rbp - 80]
	cmp eax, 5
	jl .L562de
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + ped_armor_setting]
	vmulss xmm0, xmm0, xmm0
	jmp .L562e6
.L562de:
	vmovss xmm0, dword ptr [rip + int_24076c]
.L562e6:
	vmovss dword ptr [rbp - 96], xmm0
	mov r15d, r15d
	xor ebx, ebx
	xor r13d, r13d
.L562f3:
	cmp r13, r15
	je .L5645a
	mov eax, dword ptr [rcx + 4*r13]
	not eax
	test eax, 131071
	jne .L563c7
	imul r12, r13, 272
	add r12, qword ptr [rbp - 64]
	cmp byte ptr [r12 + 48], 4
	jne .L563c7
	mov rdi, qword ptr [r12 + 32]
	call is_valid_pointer
	test eax, eax
	je .L56434
	mov rdi, r12
	lea rsi, [rbp - 176]
	lea rdx, [rbp - 304]
	call get_squared_distance_to_entity
	vucomiss xmm0, dword ptr [rbp - 96]
	ja .L56434
	vmovss xmm2, dword ptr [rip + int_240038]
	vmovaps xmm1, xmm0
	mov rcx, qword ptr [rbp - 80]
	vucomiss xmm2, xmm1
	ja .L563c7
	cmp ebx, 64
	jne .L5637f
	vucomiss xmm1, dword ptr [rbp - 372]
	push 64
	pop rax
	jae .L563c9
.L5637f:
	mov edi, dword ptr [r12 + 156]
	mov eax, GAME_CODE_417710
	vmovss dword ptr [rbp - 112], xmm1
	call rax
	test rax, rax
	je .L563a5
	cmp byte ptr [rax + 332], 0
	jne .L56434
.L563a5:
	vmovss xmm1, dword ptr [rbp - 112]
	mov al, 1
	xor ecx, ecx
.L563ae:
	cmp rcx, r14
	jge .L563d3
	test al, 1
	je .L563d3
	cmp qword ptr [rbp + 8*rcx - 752], r12
	setne al
	inc rcx
	jmp .L563ae
.L563c7:
	mov eax, ebx
.L563c9:
	inc r13
	mov ebx, eax
	jmp .L562f3
.L563d3:
	test al, 1
	je .L56434
	xor eax, eax
	cmp ebx, 64
	setl al
	push 63
	pop rcx
	cmovl ecx, ebx
	add eax, ebx
	movabs r8, -4294967296
	movsxd rdx, ecx
	mov rcx, rdx
	mov rsi, rdx
	shl rcx, 32
.L563fe:
	sub rsi, 1
	jb .L5643c
	vmovss xmm0, dword ptr [rbp + 4*rsi - 624]
	vucomiss xmm0, xmm1
	jbe .L5643c
	mov rdi, qword ptr [rbp + 8*rsi - 1856]
	vmovss dword ptr [rbp + 4*rdx - 624], xmm0
	add rcx, r8
	mov qword ptr [rbp + 8*rdx - 1856], rdi
	mov rdx, rsi
	jmp .L563fe
.L56434:
	mov eax, ebx
.L56436:
	mov rcx, qword ptr [rbp - 80]
	jmp .L563c9
.L5643c:
	mov rdx, rcx
	sar rcx, 30
	sar rdx, 29
	vmovss dword ptr [rbp + rcx - 624], xmm1
	mov qword ptr [rbp + rdx - 1856], r12
	jmp .L56436
.L5645a:
	mov eax, ebx
	xor r13d, r13d
	sar eax, 31
	andn eax, eax, ebx
	xor ebx, ebx
	mov qword ptr [rbp - 96], rax
.L5646d:
	cmp qword ptr [rbp - 96], rbx
	je .L565a0
	mov r12, qword ptr [rbp + 8*rbx - 1856]
	movsxd rcx, r13d
	mov r14, qword ptr [rip + listed_object_records]
	mov qword ptr [rbp - 64], r13
	imul r15, rcx, 40
	mov eax, dword ptr [r12 + 156]
	mov rdi, r12
	lea r13, [r14 + r15]
	mov rsi, r13
	mov dword ptr [rbp - 80], eax
	call get_entity_script_handle
	mov rax, qword ptr [r14 + r15 + 8]
	or rax, qword ptr [r14 + r15]
	je .L564c3
	mov rdi, r13
	call get_entity_from_handle
	cmp rax, r12
	je .L564cc
.L564c3:
	mov r13, qword ptr [rbp - 64]
	jmp .L56598
.L564cc:
	mov rdi, r12
	call can_control_entity
	mov rdi, r12
	mov r14d, eax
	call is_entity_type_state_three
	movzx ecx, byte ptr [r12 + 176]
	mov edi, dword ptr [rbp - 80]
	lea eax, [r14 + 2*rax]
	and ecx, 16
	lea r14d, [rax + 4*rcx]
	mov eax, GAME_CODE_7DBE80
	call rax
	xor ecx, ecx
	test rax, rax
	mov rdi, r13
	lea rsi, [rbp - 832]
	setne cl
	lea eax, [r14 + 4*rcx]
	mov dword ptr [rbp - 80], eax
	call find_tracked_entity_slot
	test eax, eax
	mov rdi, r12
	lea rsi, [rbp - 800]
	setns al
	cmp dword ptr [rbp - 832], 1
	sete cl
	and cl, al
	movzx r13d, cl
	shl r13d, 5
	call get_ped_task_info_value
	xor r14d, r14d
	test eax, eax
	mov rdi, r12
	setne r14b
	shl r14d, 4
	or r14d, r13d
	or r14d, dword ptr [rbp - 80]
	call find_archetype_by_name
	mov rcx, qword ptr [rip + listed_object_records]
	mov r13, qword ptr [rbp - 64]
	mov qword ptr [rcx + r15 + 24], rax
	inc r13d
	mov rax, qword ptr [r12 + 32]
	mov rax, qword ptr [rax + 96]
	mov qword ptr [rcx + r15 + 16], rax
	vsqrtss xmm0, xmm15, dword ptr [rbp + 4*rbx - 624]
	vcvttss2si eax, xmm0
	mov word ptr [rcx + r15 + 32], ax
	mov byte ptr [rcx + r15 + 34], r14b
.L56598:
	inc rbx
	jmp .L5646d
.L565a0:
	cmp r13d, dword ptr [rip + listed_saved_object_count]
	je .L565c0
	mov edx, dword ptr [rip + ped_armor_setting]
	lea rdi, [rip + aOiDNearbyObjec]
	mov esi, r13d
	xor eax, eax
	call write_log_line
.L565c0:
	mov dword ptr [rip + int_2e39fc], r13d
	mov dword ptr [rip + listed_saved_object_count], r13d
	mov dword ptr [rip + is_second_ped_list_dirty], 0
	movabs rbx, -4294967296
	inc dword ptr [rip + game_native_call_count]
.L565e8:
	cmp dword ptr [rip + is_menu_open], 0
	je .L5663b
	mov ecx, dword ptr [rip + menu_page_number]
	mov al, 1
	cmp ecx, 251
	je .L5663d
	mov ecx, dword ptr [rip + menu_page_number]
	cmp ecx, 230
	je .L5663d
	mov ecx, dword ptr [rip + menu_page_number]
	cmp ecx, 231
	je .L5663d
	mov ecx, dword ptr [rip + menu_page_number]
	cmp ecx, 232
	je .L5663d
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 229
	sete al
	jmp .L5663d
.L5663b:
	xor eax, eax
.L5663d:
	movzx eax, al
	mov ecx, dword ptr [rip + zombie_count_setting]
	cmp ecx, dword ptr [rip + peds_int_2e2b00]
	jne .L5665e
	test eax, eax
	je .L56670
	test dword ptr [rip + menu_frame_counter], 63
	jne .L56670
.L5665e:
	mov ecx, dword ptr [rip + zombie_count_setting]
	mov dword ptr [rip + peds_int_2e2b00], ecx
	or dword ptr [rip + nearby_list_refresh_flags], eax
.L56670:
	cmp dword ptr [rip + nearby_ped_filter], 0
	je .L566cc
	mov eax, dword ptr [rip + peds_int_2e2b08]
	or eax, dword ptr [rip + peds_int_2e2b0c]
	or eax, dword ptr [rip + peds_int_2e2b10]
	or eax, dword ptr [rip + peds_int_2e2b14]
	or eax, dword ptr [rip + peds_int_2e2b18]
	or eax, dword ptr [rip + peds_int_2e2b1c]
	or eax, dword ptr [rip + peds_int_2e2b20]
	je .L566cc
	cmp dword ptr [rip + is_menu_open], 0
	jne .L566c4
	test dword ptr [rip + menu_frame_counter], 63
	jne .L566c4
	mov dword ptr [rip + nearby_list_refresh_flags], 1
.L566c4:
	mov eax, dword ptr [rip + is_menu_open]
	jmp .L566e2
.L566cc:
	cmp dword ptr [rip + is_menu_open], 0
	jne .L566e2
	cmp dword ptr [rip + nearby_list_refresh_flags], 0
	je .L56d18
.L566e2:
	cmp dword ptr [rip + is_menu_open], 0
	je .L56865
	test dword ptr [rip + menu_frame_counter], 7
	je .L56741
.L566fb:
	test dword ptr [rip + menu_frame_counter], 7
	jne .L56794
	mov edi, dword ptr [rip + selected_ped_model_number]
	dec edi
	cmp edi, 49
	ja .L56779
	mov rax, qword ptr [rip + ped_model_usage_table]
	mov ecx, edi
	movsx ebx, word ptr [rax + 2*rcx]
	test ebx, ebx
	je .L56779
	call get_bodyguard_slot
	lea rdi, [rip + peds_data_2ca860]
	mov esi, ebx
	mov rdx, rax
	call build_ped_display_name
	jmp .L56794
.L56741:
	xor ebx, ebx
.L56743:
	cmp rbx, 50
	je .L566fb
	mov edi, ebx
	call get_bodyguard_slot
	mov rdi, rax
	call get_entity_from_handle
	test rax, rax
	je .L56767
	mov rdi, rax
	call find_catalog_index_of_ped
	jmp .L56769
.L56767:
	xor eax, eax
.L56769:
	mov rcx, qword ptr [rip + ped_model_usage_table]
	mov word ptr [rcx + 2*rbx], ax
	inc rbx
	jmp .L56743
.L56779:
	lea rdi, [rip + aNoGuard]
	call translate_text
	lea rdi, [rip + peds_data_2ca860]
	mov rsi, rax
	call append_string
.L56794:
	cmp dword ptr [rip + dress_target_mode], 0
	je .L567cb
	lea rdi, [rbp - 832]
	lea rsi, [rbp - 800]
	call get_outfit_target_ped
	test eax, eax
	je .L567cb
	lea rdi, [rbp - 832]
	call get_entity_from_handle
	test rax, rax
	je .L567cb
	mov rbx, qword ptr [rax + 32]
	jmp .L567cd
.L567cb:
	xor ebx, ebx
.L567cd:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L567ec
	mov eax, dword ptr [rbx + 104]
	mov rdi, rbx
	mov dword ptr [rip + chosen_bodyguard_model], eax
	call get_ped_gender_letter
	jmp .L567f8
.L567ec:
	mov dword ptr [rip + chosen_bodyguard_model], 0
	xor eax, eax
.L567f8:
	mov dword ptr [rip + peds_int_2e1148], eax
	xor ebx, ebx
	mov r14d, dword ptr [rip + peds_int_2e1148]
.L56807:
	mov eax, dword ptr [rip + dress_target_mode]
	cmp eax, 2
	jne .L56845
	cmp dword ptr [rip + dress_bodyguard_number], 0
	jne .L56845
	cmp ebx, 50
	jae .L56845
	mov edi, ebx
	call get_bodyguard_slot
	mov rdi, rax
	call get_entity_ped_gender
	cmp eax, r14d
	mov ecx, 0
	cmove ecx, r14d
	test eax, eax
	cmovne r14d, ecx
	inc ebx
	jmp .L56807
.L56845:
	movabs rbx, -4294967296
	cmp r14d, dword ptr [rip + animation_category_choice]
	je .L56865
	mov dword ptr [rip + animation_category_choice], r14d
	inc dword ptr [rip + game_native_call_count]
.L56865:
	cmp dword ptr [rip + nearby_list_refresh_flags], 0
	je .L56d18
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 800]
	call get_player_position
	test eax, eax
	je .L56d18
	lea rdi, [rbp - 304]
	call get_entity_from_handle
	mov edi, GAME_B4F6398
	mov qword ptr [rbp - 80], rax
	call read_game_global_pointer
	mov edi, GAME_E0ECE80
	mov qword ptr [rbp - 96], rax
	call read_game_global_pointer
	xor r12d, r12d
	mov r14d, 0
	test rax, rax
	je .L568d3
	mov eax, dword ptr [rax + 12]
	mov r14d, 4096
	cmp eax, r14d
	cmovb r14d, eax
.L568d3:
	vmovss xmm0, dword ptr [rbp - 800]
	vmovss xmm2, dword ptr [rbp - 796]
	vmovss xmm1, dword ptr [rbp - 792]
	mov dword ptr [rbp - 64], 0
	vmovss dword ptr [rbp - 112], xmm0
	vmovss dword ptr [rbp - 128], xmm2
	vmovss dword ptr [rbp - 192], xmm1
.L56904:
	cmp r12d, r14d
	je .L56b37
	mov edi, r12d
	call get_ped_by_pool_index
	mov r13, rax
	test rax, rax
	je .L56923
	mov r15, qword ptr [r13 + 32]
	jmp .L56926
.L56923:
	xor r15d, r15d
.L56926:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L56a61
	cmp r13, qword ptr [rbp - 80]
	je .L56a61
	cmp dword ptr [r15 + 612], 4138141302
	jne .L56a61
	mov rdi, r13
	call is_ped_safe_to_use
	test eax, eax
	je .L56a61
	mov r15, qword ptr [rbp - 96]
	test r15, r15
	setne al
	cmp dword ptr [rip + peds_int_2ca890], 0
	sete cl
	and cl, al
	cmp cl, 1
	jne .L56993
	mov eax, dword ptr [r13 + 156]
	and eax, 131071
	cmp byte ptr [r15 + rax], 4
	ja .L56a61
.L56993:
	mov rdi, r13
	lea rsi, [rbp - 240]
	call get_entity_coords_2d
	test r15, r15
	je .L569bd
	mov eax, dword ptr [r13 + 156]
	and eax, 131071
	cmp byte ptr [r15 + rax], 5
	setae al
	jmp .L569bf
.L569bd:
	xor eax, eax
.L569bf:
	vmovss xmm0, dword ptr [rbp - 240]
	vmovss xmm1, dword ptr [rbp - 236]
	vmovss xmm2, dword ptr [r13 + 120]
	vmovss xmm3, dword ptr [rip + int_2408bc]
	mov ecx, dword ptr [rip + zombie_count_setting]
	cmp ecx, 999
	jg .L56a06
	vmovss xmm3, dword ptr [rip + int_240238]
	mov ecx, dword ptr [rip + zombie_count_setting]
	cmp ecx, 5
	jl .L56a06
	vcvtsi2ss xmm3, xmm15, dword ptr [rip + zombie_count_setting]
.L56a06:
	vmovss xmm4, dword ptr [rip + int_2408bc]
	mov ecx, dword ptr [rip + zombie_count_setting]
	cmp ecx, 999
	jg .L56a37
	vmovss xmm4, dword ptr [rip + int_240238]
	mov ecx, dword ptr [rip + zombie_count_setting]
	cmp ecx, 5
	jl .L56a37
	vcvtsi2ss xmm4, xmm15, dword ptr [rip + zombie_count_setting]
.L56a37:
	vsubss xmm5, xmm0, dword ptr [rbp - 112]
	vsubss xmm0, xmm1, dword ptr [rbp - 128]
	vsubss xmm1, xmm2, dword ptr [rbp - 192]
	vmulss xmm3, xmm3, xmm4
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm5, xmm5
	vfmadd231ss xmm0, xmm1, xmm1
	vucomiss xmm0, xmm3
	jbe .L56a6f
.L56a61:
	mov ecx, dword ptr [rbp - 64]
.L56a64:
	inc r12d
	mov dword ptr [rbp - 64], ecx
	jmp .L56904
.L56a6f:
	cmp dword ptr [rbp - 64], 64
	jne .L56a90
	cmp al, byte ptr [rbp - 689]
	jb .L56a90
	push 64
	pop rcx
	jne .L56a64
	vmovss xmm1, dword ptr [rbp - 372]
	vucomiss xmm1, xmm0
	jbe .L56a64
.L56a90:
	mov esi, dword ptr [rbp - 64]
	xor ecx, ecx
	cmp esi, 64
	setl cl
	push 63
	pop rdx
	cmovl edx, esi
	add ecx, esi
	movsxd rsi, edx
	mov rdx, rsi
	mov rdi, rsi
	shl rdx, 32
.L56ab0:
	sub rdi, 1
	jb .L56b08
	mov r8b, byte ptr [rbp + rsi - 753]
	cmp al, r8b
	jae .L56ace
	vmovss xmm1, dword ptr [rbp + 4*rdi - 624]
	jmp .L56adf
.L56ace:
	jne .L56b08
	vmovss xmm1, dword ptr [rbp + 4*rdi - 624]
	vucomiss xmm1, xmm0
	jbe .L56b08
.L56adf:
	mov r9, qword ptr [rbp + 8*rdi - 1856]
	vmovss dword ptr [rbp + 4*rsi - 624], xmm1
	mov byte ptr [rbp + rsi - 752], r8b
	add rdx, rbx
	mov qword ptr [rbp + 8*rsi - 1856], r9
	mov rsi, rdi
	jmp .L56ab0
.L56b08:
	mov rsi, rdx
	mov rdi, rdx
	sar rdx, 30
	sar rsi, 32
	sar rdi, 29
	vmovss dword ptr [rbp + rdx - 624], xmm0
	mov qword ptr [rbp + rdi - 1856], r13
	mov byte ptr [rbp + rsi - 752], al
	jmp .L56a64
.L56b37:
	lea rdi, [rbp - 240]
	lea rsi, [rbp - 800]
	call setup_camera_aim_ray
	mov ecx, dword ptr [rbp - 64]
	mov eax, ecx
	sar eax, 31
	andn eax, eax, ecx
	mov qword ptr [rbp - 80], rax
	push -1
	pop rax
	vmovss xmm0, dword ptr [rip + peds_int_2400d8]
	xor r14d, r14d
	xor ebx, ebx
	mov dword ptr [rbp - 112], eax
	vmovss dword ptr [rbp - 96], xmm0
.L56b73:
	cmp qword ptr [rbp - 80], rbx
	je .L56c29
	movsxd rax, r14d
	mov r12, qword ptr [rbp + 8*rbx - 1856]
	mov rsi, qword ptr [rip + nearby_ped_list]
	imul r15, rax, 24
	mov rdi, r12
	add rsi, r15
	call get_entity_script_handle
	mov r13, qword ptr [rip + nearby_ped_list]
	mov rax, qword ptr [r13 + r15 + 8]
	or rax, qword ptr [r13 + r15]
	je .L56c21
	mov rdi, r12
	add r13, r15
	call find_catalog_index_of_ped
	mov word ptr [r13 + 16], ax
	lea rdi, [rbp - 240]
	mov rsi, r12
	vsqrtss xmm0, xmm15, dword ptr [rbp + 4*rbx - 624]
	vcvttss2si eax, xmm0
	mov word ptr [r13 + 18], ax
	mov al, byte ptr [rbp + rbx - 752]
	mov byte ptr [r13 + 20], al
	mov byte ptr [r13 + 21], 0
	call score_entity_in_view
	vucomiss xmm0, dword ptr [rbp - 96]
	jbe .L56c1e
	mov rdi, r13
	vmovss dword ptr [rbp - 128], xmm0
	call is_entity_visible_native
	test eax, eax
	je .L56c14
	vmovss xmm0, dword ptr [rbp - 128]
	vmovss dword ptr [rbp - 96], xmm0
.L56c14:
	mov eax, dword ptr [rbp - 112]
	cmovne eax, r14d
	mov dword ptr [rbp - 112], eax
.L56c1e:
	inc r14d
.L56c21:
	inc rbx
	jmp .L56b73
.L56c29:
	mov ecx, dword ptr [rbp - 112]
	test ecx, ecx
	js .L56cad
	mov ecx, ecx
	mov rax, qword ptr [rip + nearby_ped_list]
	imul rsi, rcx, 24
	vmovups xmm0, xmmword ptr [rax + rsi]
	lea rdx, [rax + rsi]
	vmovaps xmmword ptr [rbp - 176], xmm0
	mov rsi, qword ptr [rax + rsi + 16]
	mov qword ptr [rbp - 160], rsi
.L56c5a:
	test rcx, rcx
	jle .L56c79
	mov rsi, qword ptr [rdx - 8]
	dec rcx
	mov qword ptr [rdx + 16], rsi
	vmovups xmm0, xmmword ptr [rdx - 24]
	vmovups xmmword ptr [rdx], xmm0
	add rdx, -24
	jmp .L56c5a
.L56c79:
	mov rcx, qword ptr [rbp - 160]
	mov qword ptr [rax + 16], rcx
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovups xmmword ptr [rax], xmm0
	mov byte ptr [rax + 21], 1
	mov rsi, qword ptr [rax]
	cmp rsi, qword ptr [rip + peds_long_2e2b38]
	je .L56cd2
	mov qword ptr [rip + peds_long_2e2b38], rsi
	movsx edx, word ptr [rax + 18]
	jmp .L56cc4
.L56cad:
	cmp qword ptr [rip + peds_long_2e2b38], 0
	je .L56cd2
	and qword ptr [rip + peds_long_2e2b38], 0
	push -1
	pop rdx
	xor esi, esi
.L56cc4:
	lea rdi, [rip + aPoInViewXDM]
	xor eax, eax
	call write_log_line
.L56cd2:
	cmp r14d, dword ptr [rip + nearby_ped_count]
	je .L56cf5
	mov ecx, dword ptr [rip + zombie_count_setting]
	mov edx, dword ptr [rbp - 64]
	lea rdi, [rip + aPoDNearbyPedsO]
	mov esi, r14d
	xor eax, eax
	call write_log_line
.L56cf5:
	mov dword ptr [rip + nearby_ped_count], r14d
	mov dword ptr [rip + nearby_list_refresh_flags], 0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + peds_int_2e2b40], eax
	inc dword ptr [rip + game_native_call_count]
.L56d18:
	add rsp, 1960
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L56d2a:
	mov rdx, qword ptr [rip + ped_door_value]
	lea rax, [rip + ped_door_keys]
	lea rcx, [rip + ped_door_values]
	mov qword ptr [rbp - 624], rax
	mov qword ptr [rbp - 616], 32
	mov qword ptr [rbp - 608], rdx
	mov qword ptr [rbp - 600], rcx
	vmovups ymm0, ymmword ptr [rbp - 624]
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call release_deleted_entity_states
	jmp .L54c90
.L56d79:
	test eax, eax
	je .L56e7b
	mov rdx, qword ptr [rip + object_scan_result_buffer]
	lea rsi, [rbp - 1856]
	mov ecx, 1024
	add ebx, 4294966272
	vmovd xmm0, ebx
	vpshufb xmm0, xmm0, xmmword ptr [rip + peds_block_240c50]
	mov rdi, rdx
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov dword ptr [rdx + 1024], eax
	vmovdqu xmmword ptr [rdx + 1028], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rdx + 1044], eax
	jmp .L54c98
.L56dcb:
	mov rdi, r15
	call are_vehicle_seats_clear
	test eax, eax
	je .L52e38
	cmp dword ptr [rip + ped_model_picker_choice], 0
	jns .L5338b
	lea rax, [rip + forced_weapon_hash]
	cmp qword ptr [rax], 0
	jne .L5338b
	mov r14d, dword ptr [rip + pending_ped_option_action]
	test r14d, r14d
	push -1
	pop rcx
	cmovs r14d, ecx
	xor esi, esi
	mov edi, 327
	lea r8, [rip + data_2668f0]
	xor r9d, r9d
.L56e1b:
	cmp r9d, 63
	ja .L570ff
	test r14d, r14d
	jns .L570ff
	imul r10d, dword ptr [rip + menu_frame_counter], 2654435761
	xor edx, edx
	mov r14d, ecx
	shr r10d, 7
	lea eax, [rsi + r10]
	div edi
	imul eax, eax, 327
	sub r10d, eax
	add r10d, esi
	cmp r10d, 177
	ja .L56e73
	mov eax, r10d
	shl rax, 4
	mov al, byte ptr [rax + r8 + 13]
	and al, 63
	neg al
	sbb r14d, r14d
	or r14d, r10d
.L56e73:
	inc r9d
	add esi, 97
	jmp .L56e1b
.L56e7b:
	cmp dword ptr [rip + nearby_object_filter], 0
	lea rax, [rip + aSelectObjectsF]
	lea rdi, [rip + aNoObjectsNearb]
	cmove rdi, rax
	call translate_text
	mov rdi, rax
	mov rbx, rax
	call set_game_text_translated
	mov rdi, rbx
	call show_refusal_message
	jmp .L54c98
.L56eb1:
	cmp dword ptr [rip + picked_entity_count], 0
	je .L570d6
.L56ebe:
	xor ebx, ebx
	xor r15d, r15d
.L56ec3:
	lea rdi, [rbp - 1856]
	call get_player_ped
	test rax, rax
	je .L56f7a
	lea rdi, [rbp - 1856]
	call get_entity_from_handle
	mov r14, rax
	jmp .L56f7d
.L56eec:
	cmp eax, 2
	ja .L4f4f2
	mov rdi, qword ptr [rip + outfit_change_queue]
	xor eax, eax
	and dword ptr [rdi + 1036], 0
	and qword ptr [rdi + 1024], 0
	cmp r15d, 4
	sete al
	cmp r15d, 3
	lea eax, [rax + 2*rax - 5]
	push -1
	pop rcx
	cmovne ecx, eax
	xor esi, esi
	xor ebx, ebx
	mov dword ptr [rdi + 1032], ecx
	call get_nearby_ped_handles
	mov rcx, qword ptr [rip + outfit_change_queue]
	mov dword ptr [rcx + 1024], eax
	and dword ptr [rcx + 1036], 0
	cmp dword ptr [rip + is_apply_to_all_peds], ebx
	je .L56f5a
	cmp dword ptr [rip + menu_command_code], 0
	je .L573d1
.L56f5a:
	test eax, eax
	jne .L4f4f2
	lea rbx, [rip + aSelectPedsFirs]
	jmp .L4f4c4
.L56f6e:
	lea rdi, [rip + aNothingToReset]
	jmp .L4f4d7
.L56f7a:
	xor r14d, r14d
.L56f7d:
	test r15, r15
	je .L56fb4
	and dword ptr [rbp - 752], 0
	lea rsi, [rbp - 624]
	mov rdi, r15
	call get_ped_anim_set_field
	mov r12, rax
	test r14, r14
	je .L56fd4
	lea rsi, [rbp - 752]
	mov rdi, r14
	call get_ped_anim_set_field
	mov r15, rax
	jmp .L56fd7
.L56fb4:
	mov eax, dword ptr [rip + picked_entity_count]
	lea rcx, [rip + aSelectOneLivin]
	lea rdi, [rip + aNoPedsNearby]
	cmp eax, 2
	cmovge rdi, rcx
	jmp .L4f4d7
.L56fd4:
	xor r15d, r15d
.L56fd7:
	mov ecx, dword ptr [rbp - 624]
	test rcx, rcx
	je .L56ff7
	mov rsi, qword ptr [rbx]
	test r12, r12
	je .L5724b
	mov eax, dword ptr [r12]
	mov r12d, ecx
	jmp .L5700a
.L56ff7:
	test r12, r12
	je .L57252
	mov eax, dword ptr [r12]
	mov rsi, qword ptr [rbx]
	mov r12d, eax
.L5700a:
	mov edx, eax
	jmp .L5725a
.L57011:
	test r14, r14
	je .L576dd
	mov r12d, dword ptr [rbp - 1856]
	xor r13d, r13d
	xor r15d, r15d
.L57027:
	mov rax, qword ptr [rip + ready_outfit_data]
	movsxd rcx, dword ptr [rax + 2040]
	cmp r15, rcx
	jge .L576cd
	mov edi, dword ptr [rax + 8*r15]
	call get_item_category_hash
	cmp eax, 1500363448
	je .L576dd
	mov edi, eax
	call get_item_slot_category
	add eax, -3
	cmp eax, 1
	ja .L570c7
	mov rax, qword ptr [rip + ready_outfit_data]
	mov edi, GAME_E95FB08
	mov esi, dword ptr [rax + 8*r15]
	mov eax, GAME_CODE_82DEB0
	call rax
	mov rdi, rax
	mov esi, 978821372
	lea rdx, [rbp - 624]
	call find_item_property
	test rax, rax
	je .L570bc
	mov ecx, dword ptr [rbp - 624]
	xor edx, edx
.L57099:
	cmp rdx, rcx
	je .L570bc
	xor esi, esi
.L570a0:
	cmp r12, rsi
	je .L570b7
	mov edi, dword ptr [rax + 4*rdx]
	cmp edi, dword ptr [r14 + 4*rsi]
	lea rsi, [rsi + 1]
	jne .L570a0
	jmp .L576dd
.L570b7:
	inc rdx
	jmp .L57099
.L570bc:
	xor ecx, ecx
	test rax, rax
	setne cl
	or r13d, ecx
.L570c7:
	inc r15
	jmp .L57027
.L570cf:
	xor esi, esi
	jmp .L571eb
.L570d6:
	cmp dword ptr [rip + nearby_ped_count], 0
	je .L56ebe
	lea rax, [rip + nearby_ped_list]
	jmp .L4f473
.L570ef:
	mov rdi, rbx
	mov esi, r15d
	call apply_outfit_to_ped
	jmp .L576eb
.L570ff:
	test r14d, r14d
	js .L53378
	lea r12, [rbp - 1856]
	mov rdi, r15
	mov rsi, r12
	call get_entity_coords_2d
	vmovsd xmm0, qword ptr [r12]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovsd qword ptr [rip + follow_anchor_position_xy], xmm0
	vmovss xmm0, dword ptr [r15 + 120]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffd8]
	vmovss dword ptr [rip + follow_anchor_position_z], xmm0
	vmovss xmm0, dword ptr [r15 + 80]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [r15 + 84]
	call atan2_approx
	vmovss dword ptr [rip + follow_anchor_heading], xmm0
	mov byte ptr [rip + is_spawn_request_busy], 1
	vmovaps xmm0, xmmword ptr [rip + current_vehicle_handle]
	mov rax, qword ptr [rbx]
	mov qword ptr [rip + selected_task_ped_handle], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rip + peds_data_2e3448], rax
	vmovups xmmword ptr [rip + previous_target_handle], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + peds_int_2e3460], eax
	push 1
	pop rax
	mov ecx, dword ptr [rip + convoy_change_value]
	mov dword ptr [rip + peds_long_2e3420], eax
	mov dword ptr [rip + is_spawn_request_pending], eax
	mov edi, r14d
	mov dword ptr [rip + peds_int_2e3464], ecx
	mov dword ptr [rip + ped_model_picker_choice], r14d
	mov rbx, qword ptr [rbx]
	call get_catalog_group_text
	mov rdx, rax
	lea rdi, [rip + aViModelXS]
	mov rsi, rbx
	xor eax, eax
	call write_log_line
	jmp .L5338b
.L571e2:
	xor esi, esi
	cmp ebx, 16
	sete sil
.L571eb:
	lea rdi, [rbp - 1856]
	call get_nearby_ped_handles
	cmp dword ptr [rip + is_apply_to_all_peds], 0
	mov r14d, eax
	je .L57244
	lea rdi, [rbp - 240]
	lea rsi, [rbp - 176]
	call get_player_position
	test eax, eax
	je .L57244
	xor eax, eax
	cmp ebx, 5
	ja .L5737b
	lea rcx, [rip + jpt_57233]
	movsxd rdx, dword ptr [rcx + 4*rbx]
	add rdx, rcx
	jmp rdx
	mov dword ptr [rip + pending_ped_effect_action], 5
	jmp .L574c0
.L57244:
	xor eax, eax
	jmp .L574d2
.L5724b:
	xor edx, edx
	mov r12d, ecx
	jmp .L5725a
.L57252:
	mov rsi, qword ptr [rbx]
	xor r12d, r12d
	xor edx, edx
.L5725a:
	mov r8, qword ptr [rbp - 1856]
	mov qword ptr [rbp - 64], r14
	test r15, r15
	je .L5726f
	mov r9d, dword ptr [r15]
	jmp .L57272
.L5726f:
	xor r9d, r9d
.L57272:
	mov eax, dword ptr [rbp - 752]
	test r15, r15
	lea rdi, [rip + aWalkCopyPedXSe]
	sete r13b
	test rax, rax
	mov qword ptr [rsp], rax
	setne r14b
	xor eax, eax
	call write_log_line
	test r12d, r12d
	sete al
	or al, r13b
	or al, r14b
	jne .L572b2
	push 16
	pop rdi
	call take_button_press
	test eax, eax
	je .L572be
.L572b2:
	lea rdi, [rip + aNotPossibleRig]
	jmp .L4f4d7
.L572be:
	cmp byte ptr [rip + walk_copy_state_bytes], 0
	je .L572ec
	lea rsi, [rip + walk_style_source_ped]
	lea rdi, [rbp - 1856]
	call are_handles_equal
	test eax, eax
	jne .L5732d
	call restore_copied_walk_style
	cmp byte ptr [rip + walk_copy_state_bytes], 0
	jne .L5732d
.L572ec:
	lea rsi, [rbp - 1856]
	vmovaps xmm0, xmmword ptr [rsi]
	vmovaps xmmword ptr [rip + walk_style_source_ped], xmm0
	mov eax, dword ptr [r15]
	mov dword ptr [rip + copied_walk_anim_set], eax
	mov byte ptr [rip + walk_copy_state_bytes], 1
	push 3
	pop rdx
	mov edi, GAME_6C62160
	mov ecx, 3496992350
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov dword ptr [rip + int_2ceae8], eax
.L5732d:
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r15
	mov edx, r12d
	mov dword ptr [rip + walk_style_original_model], r12d
	call set_ped_anim_set
	push 3
	pop rdx
	mov edi, GAME_6C62160
	mov ecx, 3496992350
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test eax, eax
	jne .L5736f
	cmp byte ptr [rip + data_2ceaf5], 0
	je .L4f377
.L5736f:
	mov edi, eax
	call schedule_walk_copy_update
	jmp .L4f377
.L5737b:
	cmp r15d, 47
	je .L574b6
	cmp r15d, 55
	je .L574c0
	cmp r15d, 58
	jne .L574d2
	vmovaps xmm0, xmmword ptr [rbp - 240]
	lea rsi, [rbp - 624]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], 7
	vmovups xmmword ptr [rsi + 24], xmm0
	push 5
	pop rdx
	lea rcx, [rbp - 752]
	mov edi, NATIVE_PLAY_PAIN
	jmp .L57494
.L573d1:
	push 4
	pop rax
	xor ecx, ecx
	cmp r15d, 4
	lea rdi, [rip + aPoMeTooOutfitR]
	setne cl
	cmp r15d, 3
	lea ecx, [8*rcx + 6]
	cmove ecx, eax
	xor eax, eax
	mov dword ptr [rip + menu_command_code], ecx
	mov esi, dword ptr [rip + menu_command_code]
	call write_log_line
	jmp .L4f4f2
	vmovaps xmm0, xmmword ptr [rbp - 240]
	vmovaps ymm3, ymmword ptr [rip + block_244ae0]
	vmovss xmm2, dword ptr [rbp - 168]
	vmovsd xmm1, qword ptr [rbp - 176]
	lea rsi, [rbp - 624]
	vmovaps xmmword ptr [rsi], xmm0
	vmovups ymmword ptr [rsi + 32], ymm3
	mov qword ptr [rsi + 64], 1053609165
	vmovsd qword ptr [rsi + 16], xmm1
	vmovss dword ptr [rsi + 24], xmm2
	and dword ptr [rsi + 28], 0
	push 9
	pop rdx
	lea rcx, [rbp - 752]
	mov edi, NATIVE_ADD_OWNED_EXPLOSION
	jmp .L57494
	vmovaps xmm0, xmmword ptr [rbp - 240]
	lea rsi, [rbp - 624]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], 1065353216
	vmovups xmmword ptr [rsi + 24], xmm0
	push 5
	pop rdx
	lea rcx, [rbp - 752]
	mov edi, NATIVE_START_ENTITY_FIRE
.L57494:
	vzeroupper
	call call_native_guarded
	jmp .L574c0
	mov dword ptr [rip + int_2ceafc], 257
	jmp .L574c0
	mov dword ptr [rip + int_2e2dfc], 40
	jmp .L574c0
.L574b6:
	mov dword ptr [rip + ped_option_apply_delay], 10
.L574c0:
	lea rdi, [rip + aPmActDOnMe]
	mov esi, ebx
	xor eax, eax
	call write_log_line
	mov al, 1
.L574d2:
	test r14d, r14d
	setne cl
	cmp ebx, 23
	sete dl
	and dl, al
	or dl, cl
	je .L5753d
	cmp ebx, 6
	setae al
	cmp ebx, 3
	sete cl
	or cl, al
	je .L5755e
	cmp ebx, 12
	jne .L575a9
	cmp dword ptr [rip + animation_request_kind], 7
	jne .L575a9
	cmp dword ptr [rip + animation_request_state], 0
	je .L575a9
	call stop_running_animations
	xor eax, eax
	and dword ptr [rip + peds_int_2e2dd8], 0
	mov dword ptr [rip + peds_int_2e2ddc], eax
	and dword ptr [rip + peds_int_2e2de0], 0
	mov dword ptr [rip + peds_int_2e2de4], eax
	jmp .L575f1
.L5753d:
	test al, al
	jne .L4f377
	cmp dword ptr [rip + is_apply_to_all_peds], 0
	je .L57684
	lea rdi, [rip + aNotPossibleOnY]
	jmp .L5769d
.L5755e:
	mov rax, qword ptr [rip + ped_parameter_copy_buffer]
	lea rsi, [rbp - 1856]
	mov ecx, 1024
	mov edx, ebx
	lea r8, [rip + peds_data_271448]
	mov rdi, rax
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov dword ptr [rax + 1024], r14d
	movsx ecx, byte ptr [rdx + r8]
	mov dword ptr [rax + 1028], ecx
	and dword ptr [rax + 1032], 0
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 1036], ecx
	jmp .L4f4f2
.L575a9:
	cmp r15d, 47
	je .L576be
	cmp r15d, 55
	jne .L575f1
	xor eax, eax
	and dword ptr [rip + peds_int_2e2dd8], 0
	mov dword ptr [rip + peds_int_2e2ddc], eax
	and dword ptr [rip + peds_int_2e2de0], 0
	mov dword ptr [rip + peds_int_2e2de4], eax
	push 7
	pop rcx
	mov edi, 4123703219
	xor esi, esi
	xor edx, edx
	xor r8d, r8d
	xor r9d, r9d
	call request_animation_play
	jmp .L4f4f2
.L575f1:
	mov rax, qword ptr [rip + queued_ped_handles]
	mov ecx, dword ptr [rax + 1024]
	test ecx, ecx
	je .L57627
	mov edx, dword ptr [rax + 1028]
	cmp edx, ecx
	jge .L57627
	mov esi, dword ptr [rax + 1032]
	lea rdi, [rip + aPmActionDRepla]
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + queued_ped_handles]
.L57627:
	lea rsi, [rbp - 1856]
	mov ecx, 1024
	mov rdi, rax
	vxorps xmm0, xmm0, xmm0
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov dword ptr [rax + 1024], r14d
	vmovups xmmword ptr [rax + 1036], xmm0
	vxorps xmm0, xmm0, xmm0
	and dword ptr [rax + 1028], 0
	mov dword ptr [rax + 1032], ebx
	and dword ptr [rax + 1116], 0
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 1120], ecx
	vmovups ymmword ptr [rax + 1052], ymm0
	vmovups ymmword ptr [rax + 1084], ymm0
	jmp .L4f4f2
.L57684:
	cmp dword ptr [rip + nearby_ped_filter], 0
	lea rax, [rip + aSelectPedsFirs]
	lea rdi, [rip + aNoPedsNearby]
	cmove rdi, rax
.L5769d:
	call translate_text
	test rax, rax
	je .L4f377
	mov rdi, rax
	mov rbx, rax
	call set_game_text_translated
	mov rdi, rbx
	jmp .L4f4df
.L576be:
	mov dword ptr [rip + ped_option_apply_delay], 10
	jmp .L4f4f2
.L576cd:
	test r13d, r13d
	je .L576dd
	inc dword ptr [rip + data_2e148c]
	jmp .L52a6e
.L576dd:
	push -7
	pop rsi
	push 1
	pop rdx
	mov rdi, rbx
	call apply_outfit_request
.L576eb:
	mov r14d, eax
.L576ee:
	inc dword ptr [rip + peds_data_2e147c]
	test r14d, r14d
	je .L4f9b9
	cmp dword ptr [rip + outfit_request_countdown], 3
	jne .L57759
	mov eax, dword ptr [rip + captured_outfit_header]
	mov rcx, qword ptr [rip + ped_record_table]
	mov dword ptr [rcx], eax
	vmovups xmm0, xmmword ptr [rip + captured_outfit_block]
	vmovups xmmword ptr [rcx + 8], xmm0
	and dword ptr [rcx + 4], 0
	mov rax, qword ptr [rip + outfit_target_ped_handle]
	mov qword ptr [rcx + 24], rax
	mov rax, qword ptr [rip + data_2d1680]
	mov qword ptr [rcx + 32], rax
	and dword ptr [rip + outfit_request_countdown], 0
	and dword ptr [rip + kept_look_state], 0
	mov dword ptr [rip + ped_action_wait_frames], 1
	jmp .L4f9b9
.L57759:
	inc dword ptr [rip + data_2e1480]
	mov dword ptr [rip + kept_look_state], 1
	jmp .L4f9b9
	.size update_ped_options, . - update_ped_options
.endif

// Runs ped actions such as custom guard models, revive, suicide and animal forms.
.ifndef FROM_C_update_ped_model_actions
	.section .text.update_ped_model_actions,"ax",@progbits
	.globl update_ped_model_actions
	.type update_ped_model_actions,@function
update_ped_model_actions:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1048
	mov eax, dword ptr [rip + pending_ped_effect_action]
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 240]
	mov dword ptr [rbp - 104], eax
	call get_player_position
	test eax, eax
	je .L78d2d
	mov dword ptr [rip + pending_ped_effect_action], 0
	cmp byte ptr [rip + peds_byte_2ee764], 0
	jne .L73bdf
	mov byte ptr [rip + peds_byte_2ee764], 1
	lea rdi, [rbp - 96]
	push 3
	pop rsi
	xor edx, edx
	call sweep_protection_detail
.L73bdf:
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L73c11
	mov eax, dword ptr [rip + peds_int_2ee768]
	cmp eax, dword ptr [rip + integrity_block_frame]
	je .L73c11
	mov eax, dword ptr [rip + integrity_block_frame]
	lea rdi, [rbp - 96]
	mov dword ptr [rip + peds_int_2ee768], eax
	push 3
	pop rsi
	push 1
	pop rdx
	call sweep_protection_detail
.L73c11:
	cmp dword ptr [rip + int_2ed2d0], 0
	mov al, 1
	jne .L73c33
	cmp dword ptr [rip + resize_ride_state], 0
	je .L73c31
	cmp dword ptr [rip + ped_size_option], 0
	setne al
	jmp .L73c33
.L73c31:
	xor eax, eax
.L73c33:
	xor r14d, r14d
	cmp dword ptr [rip + integrity_block_frame], 0
	mov r15d, 0
	jne .L73c53
	cmp dword ptr [rip + is_protection_detail_enabled], 0
	setne r15b
	or r15b, al
.L73c53:
	test al, al
	jne .L73c78
	cmp dword ptr [rip + protection_target_player], 0
	js .L73c78
	mov eax, dword ptr [rip + protection_target_player]
	cmp eax, 100
	jle .L73c71
	push 100
	pop r14
	jmp .L73c78
.L73c71:
	mov r14d, dword ptr [rip + protection_target_player]
.L73c78:
	cmp dword ptr [rip + peds_int_2ee838], 0
	je .L73cfe
	test r15b, 1
	je .L73cbb
	lea rsi, [rip + swapped_player_ped]
	lea rdi, [rbp - 96]
	call are_handles_equal
	test eax, eax
	je .L73cbb
	cmp dword ptr [rip + peds_int_2ee83c], r14d
	jne .L73d08
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 9
	je .L73d08
	jmp .L73e46
.L73cbb:
	lea rdi, [rip + swapped_player_ped]
	call get_entity_from_handle
	test rax, rax
	je .L73ce7
	cmp byte ptr [rax + 48], 3
	mov rbx, rax
	jne .L73ce7
	mov rdi, rbx
	call restore_visibility_after_swap
	mov rdi, rbx
	xor esi, esi
	call update_possessed_ped_state
.L73ce7:
	and qword ptr [rip + possession_state], 0
	and dword ptr [rip + peds_int_2ee838], 0
	and qword ptr [rip + swap_hidden_state], 0
.L73cfe:
	test r15b, 1
	je .L73e46
.L73d08:
	lea rdi, [rbp - 96]
	call get_entity_from_handle
	test rax, rax
	je .L73e46
	cmp byte ptr [rax + 48], 3
	mov rbx, rax
	jne .L73e46
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov rdi, rbx
	mov dword ptr [rip + peds_int_2ee838], 1
	mov dword ptr [rip + peds_int_2ee83c], r14d
	vmovaps xmmword ptr [rip + swapped_player_ped], xmm0
	test r14d, r14d
	je .L73d8f
	call restore_visibility_after_swap
	lea rsi, [rbp - 96]
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_VISIBLE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L73e46
	imul eax, r14d, 255
	push 100
	pop rcx
	cdq
	mov rdi, rbx
	idiv ecx
	mov esi, eax
	call update_possessed_ped_state
	jmp .L73e46
.L73d8f:
	xor esi, esi
	call update_possessed_ped_state
	lea rsi, [rip + swapped_player_ped]
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_VISIBLE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L73e46
	mov eax, GAME_CODE_1A42400
	mov rdi, rbx
	call rax
	test rax, rax
	je .L73dfb
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .L73e46
	cmp dword ptr [rbx + 76], 0
	jne .L73e46
	and dword ptr [rip + possession_state], 0
	call get_zero_value
	mov ecx, eax
	movabs rax, 5204221111037853696
	or rax, rcx
	jmp .L73e07
.L73dfb:
	xor eax, eax
	mov dword ptr [rip + possession_state], 1
.L73e07:
	mov qword ptr [rip + swap_hidden_state], rax
	lea rsi, [rip + swapped_player_ped]
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VISIBLE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	movsxd rsi, dword ptr [rip + possession_state]
	mov rdx, qword ptr [rip + swap_hidden_state]
	lea rdi, [rip + aInvisibleHideD]
	xor eax, eax
	call write_log_line
.L73e46:
	cmp dword ptr [rip + peds_int_2eddfc], 0
	mov bl, 1
	jne .L73e5b
	cmp dword ptr [rip + is_protection_detail_enabled], 0
	setne bl
.L73e5b:
	push 1
	pop rsi
	mov cl, byte ptr [rip + byte_2ee878]
	mov eax, ebx
	xor al, 1
	mov edx, eax
	or dl, cl
	test dl, 1
	je .L73ead
	and al, cl
	cmp al, 1
	jne .L73f57
	cmp dword ptr [rip + is_model_option_one_disabled], 0
	je .L73e8e
	mov dword ptr [rip + is_model_option_one_enabled], 0
.L73e8e:
	cmp dword ptr [rip + is_model_option_two_disabled], 0
	je .L73ea1
	mov dword ptr [rip + is_model_option_two_enabled], 0
.L73ea1:
	mov byte ptr [rip + byte_2ee878], 0
	jmp .L73f2d
.L73ead:
	mov byte ptr [rip + byte_2ee878], 1
	xor eax, eax
	cmp dword ptr [rip + is_model_option_one_enabled], 0
	sete al
	mov dword ptr [rip + is_model_option_one_disabled], eax
	xor eax, eax
	cmp dword ptr [rip + is_model_option_two_enabled], 0
	sete al
	mov dword ptr [rip + is_model_option_two_disabled], eax
	mov dword ptr [rip + is_model_option_one_enabled], esi
	mov dword ptr [rip + is_model_option_two_enabled], esi
.L73ee4:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 13
	jne .L73f2d
	cmp dword ptr [rip + ped_option_apply_delay], 0
	jne .L73f2d
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	push 2
	pop rsi
	mov edi, NATIVE_GET_PLAYER_WANTED_LEVEL
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test eax, eax
	jle .L73f2d
	mov dword ptr [rip + ped_option_apply_delay], 2
.L73f2d:
	cmp dword ptr [rip + peds_int_2ee858], 0
	je .L74012
	test bl, bl
	je .L73f68
	lea rsi, [rip + last_flagged_player_ped]
	lea rdi, [rbp - 96]
	call are_handles_equal
	test eax, eax
	je .L73f68
	jmp .L740ad
.L73f57:
	test bl, bl
	jne .L73ee4
	cmp dword ptr [rip + peds_int_2ee858], 0
	je .L7416b
.L73f68:
	lea rdi, [rip + last_flagged_player_ped]
	call get_entity_from_handle
	test rax, rax
	je .L7400b
	cmp dword ptr [rip + int_2eddf8], 0
	jne .L73fac
	call return_zero
	cmp eax, dword ptr [rip + peds_int_2ee860]
	je .L73fac
	mov eax, dword ptr [rip + peds_int_2ee864]
	inc eax
	mov dword ptr [rip + peds_int_2ee864], eax
	cmp eax, 301
	jb .L7416b
.L73fac:
	cmp dword ptr [rip + peds_int_2ee85c], 0
	je .L73fdc
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rip + last_flagged_player_ped]
	mov rcx, qword ptr [rip + peds_data_2ee870]
	push 4
	pop rsi
	push 57
	pop r8
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	xor r9d, r9d
	call call_native_with_arguments
.L73fdc:
	cmp dword ptr [rip + int_2eddf8], 0
	jne .L7400b
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rip + last_flagged_player_ped]
	mov rcx, qword ptr [rip + peds_data_2ee870]
	push 3
	pop rsi
	mov edi, NATIVE_SET_EVERYONE_IGNORE_PLAYER
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L7400b:
	and dword ptr [rip + peds_int_2ee858], 0
.L74012:
	test bl, bl
	je .L7416b
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov dword ptr [rip + peds_int_2ee858], 1
	vmovups xmmword ptr [rip + last_flagged_player_ped], xmm0
	call return_zero
	mov dword ptr [rip + peds_int_2ee860], eax
	and dword ptr [rip + peds_int_2ee864], 0
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	push 3
	pop rbx
	push 57
	pop r8
	mov edi, NATIVE_GET_PED_CONFIG_FLAG
	mov esi, ebx
	xor r9d, r9d
	call call_native_with_arguments
	and qword ptr [rsp], 0
	not eax
	and eax, 1
	mov dword ptr [rip + peds_int_2ee85c], eax
	push 1
	pop rsi
	mov edi, NATIVE_REMOVE_ALL_SHOCKING_EVENTS
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	push 1
	pop r8
	mov edi, NATIVE_SET_EVERYONE_IGNORE_PLAYER
	mov esi, ebx
	xor r9d, r9d
	call call_native_with_arguments
.L740ad:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 7
	jne .L74118
	cmp dword ptr [rip + peds_int_2ee85c], 0
	je .L740ea
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	push 4
	pop rsi
	push 57
	pop r8
	push 1
	pop r9
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	call call_native_with_arguments
.L740ea:
	call return_zero
	cmp eax, dword ptr [rip + peds_int_2ee860]
	jne .L74118
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	push 3
	pop rsi
	push 1
	pop r8
	mov edi, NATIVE_SET_EVERYONE_IGNORE_PLAYER
	xor r9d, r9d
	call call_native_with_arguments
.L74118:
	and qword ptr [rsp], 0
	mov edi, NATIVE_SUPPRESS_SHOCKING_EVENTS_NEXT_FRAME
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	and qword ptr [rsp], 0
	mov edi, NATIVE_SUPPRESS_AGITATION_EVENTS_NEXT_FRAME
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	and qword ptr [rsp], 0
	push 1
	pop rsi
	push 1
	pop rdx
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS_FOR_AMBIENT_PEDS_THIS_FRAME
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L7416b:
	xor r15d, r15d
	cmp dword ptr [rip + peds_int_2eddfc], 0
	mov r12d, 0
	jne .L74188
	cmp dword ptr [rip + is_protection_detail_enabled], 0
	sete r12b
.L74188:
	vmovsd xmm0, qword ptr [rbp - 240]
	lea r14, [rbp - 1024]
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovshdup xmm0, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
.L741a5:
	cmp r15d, dword ptr [rip + tracked_ped_count]
	jge .L74283
	mov rdi, qword ptr [rip + tracked_ped_list]
	movsxd r13, r15d
	shl r13, 5
	add rdi, r13
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L74258
	mov rbx, qword ptr [rip + tracked_ped_list]
	cmp rax, qword ptr [rbx + r13 + 16]
	jne .L74258
	add rbx, r13
	mov ecx, dword ptr [rax + 156]
	cmp ecx, dword ptr [rbx + 24]
	jne .L74258
	mov rdi, rax
	mov rsi, r14
	call get_entity_coords_2d
	test r12b, r12b
	jne .L74239
	vmovss xmm1, dword ptr [rbp - 1020]
	vmovss xmm0, dword ptr [rbp - 1024]
	vmovss xmm2, dword ptr [rip + int_240688]
	vsubss xmm1, xmm1, dword ptr [rbp - 80]
	vsubss xmm0, xmm0, dword ptr [rbp - 64]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	jbe .L74239
	inc r15d
	jmp .L741a5
.L74239:
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	push 3
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L74258:
	movsxd rcx, dword ptr [rip + tracked_ped_count]
	mov rax, qword ptr [rip + tracked_ped_list]
	dec rcx
	mov dword ptr [rip + tracked_ped_count], ecx
	shl rcx, 5
	vmovups ymm0, ymmword ptr [rax + rcx]
	vmovups ymmword ptr [rax + r13], ymm0
	jmp .L741a5
.L74283:
	test r12b, r12b
	jne .L74452
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 10
	pop rcx
	div ecx
	cmp edx, 5
	jne .L74452
	mov edi, GAME_E0DBCB0
	vzeroupper
	call read_game_global_pointer
	mov edi, GAME_E0ECE80
	mov rbx, rax
	call read_game_global_pointer
	mov r12, rax
	xor r15d, r15d
.L742c2:
	cmp r15, 5200
	je .L742e7
	mov rdi, qword ptr [rip + bodyguard_handle_list]
	add rdi, r15
	call get_entity_from_handle
	mov qword ptr [r14], rax
	add r15, 104
	add r14, 8
	jmp .L742c2
.L742e7:
	xor r14d, r14d
	mov r15d, 0
	test r12, r12
	je .L74307
	mov eax, dword ptr [r12 + 12]
	mov r15d, 4096
	cmp eax, r15d
	cmovb r15d, eax
.L74307:
	cmp r14d, r15d
	jae .L74452
	cmp dword ptr [rip + tracked_ped_count], 48
	jge .L74452
	mov edi, r14d
	call get_ped_by_pool_index
	mov r12, rax
	xor eax, eax
	xor ecx, ecx
.L7432c:
	cmp rax, 49
	ja .L7434c
	test r12, r12
	je .L7434c
	test cl, 1
	jne .L7434c
	cmp qword ptr [rbp + 8*rax - 1024], r12
	sete cl
	inc rax
	jmp .L7432c
.L7434c:
	test r12, r12
	sete al
	or al, cl
	test al, 1
	jne .L7444a
	cmp r12, rbx
	je .L7444a
	cmp byte ptr [r12 + 48], 3
	jne .L7444a
	mov rdi, r12
	lea rsi, [rbp - 560]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 556]
	vmovss xmm0, dword ptr [rbp - 560]
	vsubss xmm1, xmm1, dword ptr [rbp - 80]
	vsubss xmm0, xmm0, dword ptr [rbp - 64]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_240784]
	ja .L7444a
	mov edi, dword ptr [r12 + 156]
	mov eax, GAME_CODE_AC5720
	call rax
	mov rdi, rax
	mov r13, rax
	call is_valid_pointer
	test eax, eax
	je .L7444a
	test byte ptr [r13 + 16], 16
	jne .L7444a
	movsxd r13, dword ptr [rip + tracked_ped_count]
	mov rax, qword ptr [rip + tracked_ped_list]
	mov rdi, r12
	shl r13, 5
	mov qword ptr [rbp - 128], rax
	lea rsi, [rax + r13]
	call get_entity_script_handle
	movsxd rcx, dword ptr [rip + tracked_ped_count]
	mov rax, qword ptr [rip + tracked_ped_list]
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	lea edx, [rcx + 1]
	shl rcx, 5
	mov qword ptr [rax + rcx + 16], r12
	mov esi, dword ptr [r12 + 156]
	mov dword ptr [rax + rcx + 24], esi
	mov rcx, qword ptr [rbp - 128]
	mov dword ptr [rip + tracked_ped_count], edx
	mov rdx, qword ptr [rcx + r13]
	mov rcx, qword ptr [rcx + r13 + 8]
	and qword ptr [rsp], 0
	push 3
	pop rsi
	push 1
	pop r8
	xor r9d, r9d
	call call_native_with_arguments
.L7444a:
	inc r14d
	jmp .L74307
.L74452:
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 560]
	vmovups ymmword ptr [rbp - 272], ymm0
	vzeroupper
	call get_ped_vehicle
	cmp dword ptr [rip + peds_int_2ee890], 0
	je .L7449c
	xor ebx, ebx
	cmp dword ptr [rip + is_map_switch_streaming], 0
	jne .L7449e
	cmp qword ptr [rbp - 560], 0
	jne .L7449e
	cmp qword ptr [rbp - 552], 0
	sete bl
	jmp .L7449e
.L7449c:
	xor ebx, ebx
.L7449e:
	cmp dword ptr [rip + is_player_model_hidden], 0
	je .L744e5
	test bl, bl
	je .L744bf
	lea rsi, [rip + peds_block_2ee8a8]
	lea rdi, [rbp - 96]
	call are_handles_equal
	test eax, eax
	jne .L7451f
.L744bf:
	lea rdi, [rip + peds_block_2ee8a8]
	call get_entity_from_handle
	test rax, rax
	je .L744de
	lea rdi, [rip + peds_block_2ee8a8]
	xor esi, esi
	call freeze_ped_without_collision
.L744de:
	and dword ptr [rip + is_player_model_hidden], 0
.L744e5:
	test bl, bl
	je .L747cc
	lea rbx, [rbp - 96]
	push 1
	pop rsi
	mov rdi, rbx
	call freeze_ped_without_collision
	vmovaps xmm0, xmmword ptr [rbx]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	mov dword ptr [rip + is_player_model_hidden], 1
	vmovups xmmword ptr [rip + peds_block_2ee8a8], xmm0
	vmovlps qword ptr [rip + ped_action_last_position], xmm1
.L7451f:
	lea rdi, [rbp - 96]
	call get_entity_from_handle
	test rax, rax
	je .L74553
	test byte ptr [rax + 49], 4
	jne .L74553
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	push 4
	pop rsi
	mov edi, NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L74553:
	cmp dword ptr [rip + teleport_state], 0
	jne .L747cc
	vmovss xmm0, dword ptr [rbp - 232]
	and qword ptr [rsp], 0
	mov edi, NATIVE_GET_FRAME_TIME
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	xor r14d, r14d
	vmovss dword ptr [rbp - 128], xmm0
	call call_native_with_arguments
	mov edi, 1301263553
	mov rbx, rax
	call read_control_axis_deadzoned
	mov edi, 4255658384
	vmovaps xmmword ptr [rbp - 224], xmm0
	call read_control_axis_deadzoned
	vmovaps xmm6, xmmword ptr [rbp - 224]
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm6, xmm3
	jne .L745ca
	jp .L745ca
	vucomiss xmm0, xmm3
	jne .L745ca
	jnp .L74701
.L745ca:
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovaps xmm2, xmmword ptr [rbp - 64]
	vmovss xmm4, dword ptr [rip + int_240044]
	vsubss xmm1, xmm1, dword ptr [rip + peds_data_2ee8bc]
	vsubss xmm2, xmm2, dword ptr [rip + ped_action_last_position]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm4, xmm1
	jbe .L746a6
	vmovd xmm1, ebx
	vcmpless xmm2, xmm1, dword ptr [rip + int_240764]
	vcmpltss xmm3, xmm3, xmm1
	vandps xmm2, xmm3, xmm2
	vmovss xmm3, dword ptr [GAME_DC26980]
	vmovss xmm4, dword ptr [GAME_DC26984]
	vmovd eax, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vmulss xmm5, xmm4, xmm4
	vxorps xmm0, xmm0, xmm2
	vxorps xmm2, xmm6, xmm2
	vinsertps xmm2, xmm6, xmm2, 28
	vfmadd231ss xmm5, xmm3, xmm3
	vinsertps xmm3, xmm3, xmm4, 16
	vsqrtss xmm5, xmm5, xmm5
	vbroadcastss xmm0, xmm0
	vucomiss xmm5, dword ptr [rip + int_2403c8]
	vbroadcastss xmm4, xmm5
	vmovsd xmm5, qword ptr [rip + block_242250]
	vdivps xmm3, xmm3, xmm4
	seta cl
	vmovd xmm4, ecx
	vpbroadcastb xmm4, xmm4
	vpslld xmm4, xmm4, 31
	vblendvps xmm3, xmm5, xmm3, xmm4
	vshufps xmm4, xmm3, xmm3, 225
	vmulps xmm2, xmm2, xmm4
	vfmadd213ps xmm0, xmm3, xmm2
	test al, 1
	jne .L746ab
	vmovss xmm1, dword ptr [rip + int_24046c]
	jmp .L746b3
.L746a6:
	xor r14d, r14d
	jmp .L74701
.L746ab:
	vmulss xmm1, xmm1, dword ptr [rip + int_2405d4]
.L746b3:
	vmovaps xmm2, xmmword ptr [rbp - 64]
	vbroadcastss xmm1, xmm1
	vfmadd231ps xmm2, xmm0, xmm1
	vmovshdup xmm1, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm2
	call compute_atan2
	vmovaps xmm1, xmmword ptr [rbp - 96]
	lea rsi, [rbp - 1024]
	vmovaps xmmword ptr [rsi], xmm1
	and qword ptr [rsi + 16], 0
	vmovss dword ptr [rsi + 16], xmm0
	push 3
	pop rdx
	lea rcx, [rbp - 272]
	mov edi, NATIVE_SET_ENTITY_HEADING
	call call_native_guarded
	mov r14b, 1
.L74701:
	vmovss xmm0, dword ptr [rbp - 128]
	lea rdi, [rbp - 176]
	vaddss xmm2, xmm0, dword ptr [rip + int_23fd90]
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovshdup xmm1, xmm0
	call get_ground_height_at
	vmovss xmm2, dword ptr [rbp - 128]
	vmovaps xmm0, xmm2
	cmp eax, 2
	jne .L7474d
	vmovss xmm0, dword ptr [rbp - 176]
	vaddss xmm1, xmm2, dword ptr [rip + int_24022c]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vmaxss xmm0, xmm1, xmm0
.L7474d:
	vmovss xmm3, dword ptr [rip + int_240864]
	vsubss xmm1, xmm0, xmm2
	vsubss xmm2, xmm2, xmm0
	vcmpltss xmm2, xmm3, xmm2
	vcmpltss xmm1, xmm3, xmm1
	vorps xmm1, xmm1, xmm2
	vmovd eax, xmm1
	or r14b, al
	test r14b, 1
	je .L747bf
	vmovaps xmm1, xmmword ptr [rbp - 96]
	lea rsi, [rbp - 1024]
	vmovaps xmm2, xmmword ptr [rbp - 64]
	vmovaps xmmword ptr [rsi], xmm1
	vmovss xmm1, dword ptr [rip + int_2404fc]
	vmovups ymmword ptr [rsi + 32], ymm1
	vmovlps qword ptr [rsi + 16], xmm2
	vmovss dword ptr [rsi + 24], xmm0
	and dword ptr [rsi + 28], 0
	push 8
	pop rdx
	lea rcx, [rbp - 272]
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	vzeroupper
	call call_native_guarded
.L747bf:
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovlps qword ptr [rip + ped_action_last_position], xmm0
.L747cc:
	mov ecx, dword ptr [rbp - 104]
	mov eax, dword ptr [rip + ghost_mode_stage]
	xor ecx, 5
	or ecx, eax
	je .L747e5
	test eax, eax
	jne .L7481c
	jmp .L74925
.L747e5:
	mov eax, dword ptr [rip + is_player_control_blocked]
	mov dword ptr [rip + saved_invincibility_switch], eax
	mov eax, dword ptr [rip + is_invisibility_enabled]
	mov dword ptr [rip + saved_invisibility_switch], eax
	xor eax, eax
	mov dword ptr [rip + is_invisibility_enabled], eax
	mov dword ptr [rip + is_player_control_blocked], eax
	mov dword ptr [rip + ghost_mode_stage], 1
	and dword ptr [rip + ghost_mode_frame_count], 0
.L7481c:
	mov rcx, qword ptr [rbp - 88]
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 96]
	push 2
	pop rbx
	mov edi, NATIVE_GET_PED_HEALTH_STATE
	mov esi, ebx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov r14, rax
	mov eax, dword ptr [rip + ghost_mode_frame_count]
	mov ecx, dword ptr [rip + ghost_mode_stage]
	inc eax
	cmp ecx, 1
	sete dl
	cmp eax, 2
	mov dword ptr [rip + ghost_mode_frame_count], eax
	setae sil
	and sil, dl
	cmp sil, 1
	jne .L748c6
	cmp r14d, 4
	jg .L748b3
	vmovaps xmm0, xmmword ptr [rbp - 96]
	lea rsi, [rbp - 1024]
	lea rcx, [rbp - 560]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rsi + 16], ymm0
	and qword ptr [rsi + 48], 0
	vmovups ymmword ptr [rcx], ymm0
	push 7
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEALTH
	vzeroupper
	call call_native_guarded
	cmp dword ptr [rip + ghost_mode_frame_count], 31
	jb .L74925
.L748b3:
	movsxd rsi, r14d
	lea rdi, [rip + aSuicideStateD]
	xor eax, eax
	call write_log_line
	jmp .L7491f
.L748c6:
	cmp ecx, 2
	jne .L74925
	test r14d, r14d
	sete cl
	cmp eax, 91
	setae dl
	test cl, dl
	jne .L748ef
	imul ecx, dword ptr [rip + script_time_offset_level], 900
	add ecx, 1800
	cmp eax, ecx
	jbe .L74925
.L748ef:
	mov eax, dword ptr [rip + saved_invincibility_switch]
	xor ecx, ecx
	or eax, dword ptr [rip + is_player_control_blocked]
	setne cl
	mov dword ptr [rip + is_player_control_blocked], ecx
	xor ecx, ecx
	mov eax, dword ptr [rip + saved_invisibility_switch]
	or eax, dword ptr [rip + is_invisibility_enabled]
	setne cl
	xor ebx, ebx
	mov dword ptr [rip + is_invisibility_enabled], ecx
.L7491f:
	mov dword ptr [rip + ghost_mode_stage], ebx
.L74925:
	cmp dword ptr [rbp - 104], 12
	mov al, byte ptr [rip + is_ped_action_allowed_flag]
	jne .L7497d
	cmp dword ptr [rip + is_ped_control_taken], 0
	setne cl
	or al, cl
	test al, 1
	jne .L74a23
	cmp dword ptr [GAME_C7757FC], 0
	je .L74a23
	lea rdi, [rip + aBodyguardModel]
	call translate_text
	mov rdi, rax
	xor esi, esi
	call show_two_line_text
	test eax, eax
	je .L74a23
	mov byte ptr [rip + is_ped_action_allowed_flag], 1
	jmp .L74e2e
.L7497d:
	test al, 1
	je .L74aa0
	cmp dword ptr [GAME_C7757FC], 0
	je .L74aa0
	mov byte ptr [rip + is_ped_action_allowed_flag], 0
	mov eax, dword ptr [GAME_C7757FC]
	cmp eax, 1
	jne .L74aa0
	push -1
	pop rax
	mov edx, GAME_C775810
.L749b2:
	mov sil, byte ptr [rdx]
	inc rdx
	cmp sil, 32
	je .L749b2
	xor ecx, ecx
.L749c0:
	test sil, sil
	je .L749e6
	cmp rcx, 39
	jae .L749e6
	mov byte ptr [rbp + rcx - 1024], sil
	mov sil, byte ptr [rdx + rcx]
	inc rcx
	jmp .L749c0
.L749dc:
	cmp byte ptr [rbp + rdx - 1025], 32
	jne .L749ef
.L749e6:
	mov rdx, rcx
	sub rcx, 1
	jae .L749dc
.L749ef:
	mov byte ptr [rbp + rdx - 1024], 0
	and qword ptr [rbp - 560], 0
	cmp byte ptr [rbp - 1024], 0
	je .L74a2f
	lea rbx, [rbp - 560]
	lea rdi, [rbp - 1024]
	mov rsi, rbx
	call resolve_typed_model
	mov rsi, qword ptr [rbx]
	jmp .L74a31
.L74a23:
	lea rdi, [rip + aTheGameSKeyboa]
	jmp .L74e21
.L74a2f:
	xor esi, esi
.L74a31:
	test eax, eax
	setns cl
	test rsi, rsi
	setne dl
	or dl, cl
	cmp dl, 1
	jne .L74a68
	test eax, eax
	js .L74a58
	mov edx, eax
	mov rcx, qword ptr [rip + local_player_slot_table]
	imul rdx, rdx, 12
	mov rsi, qword ptr [rcx + rdx]
.L74a58:
	lea rdx, [rbp - 1024]
	mov edi, eax
	call open_model_picker
	jmp .L74aa0
.L74a68:
	lea rbx, [rbp - 1024]
	lea rdi, [rip + aGuardModelNoMa]
	xor eax, eax
	mov rsi, rbx
	call write_log_line
	lea rdi, [rip + aNothingMatches]
	call translate_text
	mov rsi, rax
	lea rdi, [rip + aSS]
	mov rdx, rbx
	xor eax, eax
	call notify_formatted
.L74aa0:
	cmp dword ptr [rbp - 104], 11
	jne .L74e2e
	lea r15, [rbp - 272]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	xor ebx, ebx
	vmovups ymmword ptr [r15], ymm0
	vxorps xmm0, xmm0, xmm0
	mov rcx, r15
	vmovaps xmmword ptr [rbp - 176], xmm0
	vzeroupper
	call call_native_guarded
	lea rdi, [rbp - 96]
	call get_entity_from_handle
	mov rdi, r15
	mov r14, rax
	call get_entity_from_handle
	mov edi, GAME_E0ECE80
	mov qword ptr [rbp - 64], rax
	call read_game_global_pointer
	mov edi, GAME_B4F6398
	mov r13, rax
	call read_game_global_pointer
	mov r12, rax
	mov r15d, 0
	test r13, r13
	je .L74b2a
	mov eax, dword ptr [r13 + 12]
	mov r15d, 4096
	cmp eax, r15d
	cmovb r15d, eax
.L74b2a:
	vmovss xmm1, dword ptr [rbp - 236]
	vmovss xmm0, dword ptr [rbp - 240]
	vmovss xmm2, dword ptr [rip + int_240a00]
	mov qword ptr [rbp - 80], 0
	vmovss dword ptr [rbp - 288], xmm1
	vmovss xmm1, dword ptr [rbp - 232]
	vmovss dword ptr [rbp - 224], xmm0
	vmovss dword ptr [rbp - 128], xmm2
	vmovss dword ptr [rbp - 352], xmm1
.L74b6f:
	test r12, r12
	je .L74c6e
	cmp ebx, r15d
	jae .L74c6e
	mov edi, ebx
	call get_ped_by_pool_index
	mov r13, rax
	test rax, rax
	je .L74b96
	mov rax, qword ptr [r13 + 32]
	jmp .L74b98
.L74b96:
	xor eax, eax
.L74b98:
	test rax, rax
	je .L74c67
	cmp r13, r14
	je .L74c67
	cmp r13, qword ptr [rbp - 64]
	je .L74c67
	cmp byte ptr [r13 + 48], 3
	jne .L74c67
	cmp dword ptr [rax + 612], 4138141302
	jne .L74c67
	mov eax, dword ptr [r13 + 156]
	and eax, 131071
	cmp byte ptr [r12 + rax], 5
	jb .L74c67
	mov rdi, r13
	call is_entity_type_state_three
	test eax, eax
	jne .L74c67
	mov rdi, r13
	call is_ped_safe_to_use
	test eax, eax
	je .L74c67
	mov rdi, r13
	lea rsi, [rbp - 1024]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 1020]
	vmovss xmm0, dword ptr [rbp - 1024]
	vmovss xmm2, dword ptr [r13 + 120]
	mov rax, qword ptr [rbp - 80]
	vsubss xmm1, xmm1, dword ptr [rbp - 288]
	vsubss xmm0, xmm0, dword ptr [rbp - 224]
	vsubss xmm2, xmm2, dword ptr [rbp - 352]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 128]
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm0, xmm1
	vminss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 128], xmm0
	cmova rax, r13
	mov qword ptr [rbp - 80], rax
.L74c67:
	inc ebx
	jmp .L74b6f
.L74c6e:
	mov rdi, qword ptr [rbp - 80]
	test rdi, rdi
	je .L74c8f
	lea rbx, [rbp - 176]
	mov rsi, rbx
	call get_entity_script_handle
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	jmp .L74c93
.L74c8f:
	xor ecx, ecx
	xor edx, edx
.L74c93:
	mov rax, rdx
	or rax, rcx
	je .L74e00
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_GET_PED_HEALTH_STATE
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rbx, rax
	cmp ebx, 5
	jl .L74e03
	call has_free_task_slots
	test eax, eax
	je .L760f4
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 176]
	mov rcx, qword ptr [rbp - 168]
	push 2
	pop r14
	mov edi, NATIVE_RESURRECT_PED
	mov esi, r14d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [rbp - 176]
	mov rcx, qword ptr [rbp - 168]
	and qword ptr [rsp], 0
	mov edi, NATIVE_GET_PED_MAX_HEALTH
	mov esi, r14d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	vmovaps ymm1, ymmword ptr [rip + block_244a20]
	mov rcx, qword ptr [rbp - 176]
	mov rdx, qword ptr [rbp - 168]
	lea r12, [rbp - 560]
	test eax, eax
	movsxd r15, eax
	mov eax, 200
	lea rsi, [rbp - 1024]
	vxorps xmm0, xmm0, xmm0
	cmovg rax, r15
	mov qword ptr [r12], rcx
	mov qword ptr [r12 + 8], rdx
	mov qword ptr [rsi], rcx
	mov qword ptr [rsi + 8], rdx
	mov qword ptr [rsi + 16], rax
	vmovups ymmword ptr [rsi + 24], ymm0
	vmovups ymmword ptr [r12 + 16], ymm1
	and qword ptr [r12 + 48], 0
	push 7
	pop r13
	lea r14, [rbp - 272]
	mov edi, NATIVE_SET_ENTITY_HEALTH
	mov edx, r13d
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	mov edi, NATIVE_CLEAR_PED_TASKS_ADVANCED
	mov rsi, r12
	mov edx, r13d
	mov rcx, r14
	call call_native_guarded
	and qword ptr [rsp], 0
	mov r14, qword ptr [rbp - 176]
	mov rcx, qword ptr [rbp - 168]
	and ebx, 2147483647
	mov edi, NATIVE_GET_PED_HEALTH_STATE
	push 2
	pop rsi
	mov rdx, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rcx, rax
	lea rdi, [rip + aReviveXStateDD]
	mov rsi, r14
	mov rdx, rbx
	mov r8, r15
	xor eax, eax
	call write_log_line
	push 3
	pop rdi
	call play_ui_sound
	jmp .L74e2e
.L74e00:
	push -1
	pop rbx
.L74e03:
	movsxd rbx, ebx
	lea r14, [rip + aNobodyDeadWith]
.L74e0d:
	lea rdi, [rip + aReviveNobodyDe]
	mov rsi, rbx
	xor eax, eax
	call write_log_line
	mov rdi, r14
.L74e21:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L74e2e:
	lea rdi, [rbp - 96]
	call get_entity_from_handle
	test rax, rax
	je .L74e42
	mov rbx, qword ptr [rax + 32]
	jmp .L74e44
.L74e42:
	xor ebx, ebx
.L74e44:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L74e5c
	cmp dword ptr [rbx + 612], 4138141302
	jne .L74e68
.L74e5c:
	mov dword ptr [rbp - 224], 0
	jmp .L74e78
.L74e68:
	cmp dword ptr [rip + peds_int_2cb060], 0
	setne al
	mov dword ptr [rbp - 224], eax
.L74e78:
	lea rdi, [rbp - 96]
	call get_entity_from_handle
	mov r12, rax
	xor eax, eax
	test r12, r12
	je .L74e92
	mov r13, qword ptr [r12 + 32]
	jmp .L74e95
.L74e92:
	xor r13d, r13d
.L74e95:
	mov ecx, dword ptr [rip + pressed_pad_buttons]
	mov ebx, 512
	lea rdi, [rip + peds_data_2cec60]
	and ecx, ebx
	cmp dword ptr [rip + is_menu_open], 0
	mov esi, dword ptr [rip + peds_int_2ee8e4]
	mov edx, dword ptr [rip + peds_int_2ee8e0]
	mov dword ptr [rip + peds_int_2ee8e4], ecx
	cmove eax, ecx
	mov dword ptr [rip + peds_int_2ee8e0], eax
	cmp dword ptr [rdi], 0
	je .L74ee2
	mov dword ptr [rdi], 0
	mov dword ptr [rbp - 288], 512
	jmp .L74ef2
.L74ee2:
	andn eax, edx, eax
	andn ebx, esi, ecx
	mov dword ptr [rbp - 288], eax
.L74ef2:
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L74f07
	mov ecx, dword ptr [r13 + 612]
	jmp .L74f09
.L74f07:
	xor ecx, ecx
.L74f09:
	cmp ecx, 4138141302
	mov r15d, ecx
	setne r14b
	and r14b, al
	movzx eax, r14b
	mov dword ptr [rbp - 64], eax
	cmp dword ptr [rip + peds_int_2cb0a0], eax
	je .L74f4b
	mov dword ptr [rip + peds_int_2cb0a0], eax
	mov r8d, eax
	lea rdi, [rip + aAnimalCheckPed]
	mov rsi, r12
	mov rdx, r13
	mov rcx, r15
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rbp - 64]
.L74f4b:
	mov qword ptr [rbp - 128], r12
	mov qword ptr [rbp - 80], r13
	test eax, eax
	je .L750a6
	cmp r13, qword ptr [rip + peds_long_2ee8f0]
	je .L750a6
	mov rcx, r13
	mov r13d, dword ptr [rip + animal_attack_step_count]
	xor r12d, r12d
	lea eax, [r13 + 1]
	mov dword ptr [rip + animal_attack_step_count], eax
	mov rax, qword ptr [rcx + 96]
	mov rcx, qword ptr [rip + local_player_slot_table]
.L74f8a:
	cmp r12, 2492
	je .L74fa1
	cmp qword ptr [rcx], rax
	je .L74fbf
	inc r12
	add rcx, 12
	jmp .L74f8a
.L74fa1:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 975], ymm0
	vmovups ymmword ptr [rbp - 992], ymm0
	vmovups ymmword ptr [rbp - 1024], ymm0
	jmp .L75007
.L74fbf:
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 1024]
	vmovups ymmword ptr [rdi + 49], ymm0
	vmovups ymmword ptr [rdi + 32], ymm0
	vmovups ymmword ptr [rdi], ymm0
	push 4
	pop rsi
	mov edx, r12d
	vzeroupper
	call copy_catalog_label
	test eax, eax
	jne .L75007
	cmp r13d, 89
	ja .L75000
	or dword ptr [rip + animal_attack_chosen_index], -1
	mov r13, qword ptr [rbp - 80]
	jmp .L750a6
.L75000:
	mov byte ptr [rbp - 1024], 0
.L75007:
	push 11
	pop rax
	push 1
	pop rcx
	lea rdx, [rip + peds_pointer_224ae0]
	lea rsi, [rbp - 1024]
.L7501b:
	test eax, eax
	js .L7505f
	mov r8d, eax
	mov r9, rsi
	shl r8, 4
	lea rdi, [rdx + r8]
	mov r8, qword ptr [r8 + rdx]
.L75031:
	cmp byte ptr [r9], 0
	je .L7505b
	xor r10d, r10d
.L7503a:
	mov r11b, byte ptr [r8 + r10]
	test r11b, r11b
	je .L75058
	mov r13b, byte ptr [r9 + r10]
	inc r10
	or r13b, 32
	cmp r13b, r11b
	je .L7503a
	inc r9
	jmp .L75031
.L75058:
	mov ecx, dword ptr [rdi + 8]
.L7505b:
	dec eax
	jmp .L7501b
.L7505f:
	movsxd r13, ecx
	lea rax, [rip + peds_pointer_224ab0]
	lea rdi, [rip + aAnimalKindMode]
	lea rdx, [rbp - 1024]
	mov rsi, r12
	mov rcx, qword ptr [rax + 8*r13]
	xor eax, eax
	vzeroupper
	call write_log_line
	mov dword ptr [rip + animal_attack_chosen_index], r13d
	test r13d, r13d
	mov r13, qword ptr [rbp - 80]
	js .L750a6
	and dword ptr [rip + animal_attack_step_count], 0
	mov qword ptr [rip + peds_long_2ee8f0], r13
.L750a6:
	mov r12d, ebx
	test ebx, ebx
	je .L750fb
	test r14b, r14b
	je .L750fb
	movsxd r15, dword ptr [rip + peds_int_2cb060]
	mov r13d, dword ptr [rip + is_menu_open]
	mov ebx, dword ptr [rip + is_game_input_blocked]
	movsxd r14, dword ptr [rip + animal_attack_state]
	call has_free_task_slots
	mov rcx, r13
	mov r13, qword ptr [rbp - 80]
	mov eax, eax
	lea rdi, [rip + aAnimalPressXTo]
	mov rsi, r12
	mov rdx, r15
	mov r8, rbx
	mov r9, r14
	mov qword ptr [rsp], rax
	xor eax, eax
	call write_log_line
	jmp .L75132
.L750fb:
	test ebx, ebx
	je .L75132
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + peds_int_2ee8e8]
	cmp eax, 901
	jb .L75132
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rdi, [rip + aAnimalPressXIg]
	mov rsi, r12
	mov rdx, r15
	mov dword ptr [rip + peds_int_2ee8e8], eax
	xor eax, eax
	call write_log_line
.L75132:
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	lea rdi, [rip + animal_attacker_ped]
	mov r15, rax
	call get_entity_from_handle
	test rax, rax
	vxorps xmm0, xmm0, xmm0
	setne cl
	test r15, r15
	vmovups ymmword ptr [rbp - 272], ymm0
	setne sil
	xor edx, edx
	and sil, cl
	mov ecx, 0
	cmp sil, 1
	jne .L75188
	mov ecx, dword ptr [rax + 156]
	and ecx, 131071
	cmp byte ptr [r15 + rcx], 5
	setae cl
.L75188:
	mov esi, dword ptr [rip + animal_attack_state]
	test esi, esi
	je .L75302
	cmp dword ptr [rbp - 64], 0
	je .L751b3
	cmp dword ptr [rip + is_menu_open], 0
	je .L751bc
	test rax, rax
	jne .L751e3
	lea rdi, [rip + data_256e2f]
	jmp .L75219
.L751b3:
	lea rdi, [rip + aNotAnAnimal]
	jmp .L75219
.L751bc:
	test rax, rax
	lea r8, [rip + data_256e2f]
	lea rdi, [rip + peds_data_253da2]
	setne al
	bt dword ptr [rip + pressed_pad_buttons], 13
	setae dl
	cmovae rdi, r8
	test dl, al
	je .L75219
.L751e3:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + animal_attack_started_at]
	cmp eax, 240
	jbe .L751ff
	lea rdi, [rip + a8S]
	jmp .L75219
.L751ff:
	cmp esi, 3
	mov edx, esi
	setge al
	xor cl, 1
	or cl, al
	jne .L75302
	lea rdi, [rip + aTargetDown]
.L75219:
	vzeroupper
	call translate_text
	test rax, rax
	je .L752fc
	lea rdi, [rbp - 96]
	mov rsi, rax
.L75231:
	call end_animal_attack
.L75236:
	mov ebx, dword ptr [rip + peds_long_2ee770]
	mov r15b, byte ptr [rip + peds_int_2ee778]
	mov r14b, byte ptr [rip + peds_data_2ee779]
	cmp dword ptr [rip + peds_int_2ee780], 0
	je .L7525c
	cmp dword ptr [rip + is_menu_open], 0
	je .L752db
.L7525c:
	and qword ptr [rip + peds_long_2ee770], 0
	and dword ptr [rip + peds_int_2ee778], 0
.L7526b:
	mov eax, dword ptr [rbp - 104]
	and eax, -2
	cmp eax, 14
	jne .L756a8
	lea rdi, [rbp - 96]
	vzeroupper
	call get_entity_from_handle
	mov edi, GAME_E0ECE80
	mov rbx, rax
	call read_game_global_pointer
	xor r14d, r14d
	test rbx, rbx
	je .L7558d
	mov rdi, rbx
	mov r12, rax
	call get_ped_model_type_byte
	mov r15d, eax
	test r12, r12
	setne al
	test r15d, r15d
	setns cl
	and cl, al
	cmp cl, 1
	jne .L75591
	mov eax, dword ptr [r12 + 12]
	mov r13d, 4096
	cmp eax, r13d
	cmovb r13d, eax
	jmp .L75594
.L752db:
	mov eax, dword ptr [rip + pressed_pad_buttons]
	mov ecx, dword ptr [rip + peds_int_2ee784]
	cmp ecx, 10
	ja .L75826
	movsxd rcx, dword ptr [rip + peds_int_2ee784]
	jmp .L75828
.L752fc:
	mov edx, dword ptr [rip + animal_attack_state]
.L75302:
	xor eax, eax
	cmp dword ptr [rip + peds_int_2ee908], 0
	movsxd rcx, dword ptr [rip + animal_attack_type]
	lea rsi, [rip + data_279cb0]
	setne al
	shl rcx, 5
	mov r12d, dword ptr [rcx + rsi]
	lea r14, [rsi + rcx]
	lea rax, [8*rax + 4]
	cmp edx, 1
	jne .L754a6
	vmovss xmm0, dword ptr [r14 + 20]
	lea rbx, [rbp - 336]
	lea rdi, [rip + animal_attacker_ped]
	mov r13, rax
	mov rsi, rbx
	vmovaps xmmword ptr [rbp - 80], xmm0
	vzeroupper
	call get_entity_coords
	vmovsd xmm0, qword ptr [rbx]
	vmovsd xmm2, qword ptr [rbp - 240]
	cmp dword ptr [rip + peds_int_2ee90c], 0
	vsubps xmm0, xmm0, xmm2
	vmovshdup xmm1, xmm0
	vmulss xmm3, xmm1, xmm1
	vfmadd231ss xmm3, xmm0, xmm0
	vsqrtss xmm3, xmm3, xmm3
	vaddss xmm3, xmm3, dword ptr [rip + int_240a60]
	vmovaps xmmword ptr [rbp - 64], xmm3
	je .L75713
	mov r14d, dword ptr [rip + menu_frame_counter]
	sub r14d, dword ptr [rip + animal_attack_started_at]
	xor edx, edx
	mov eax, r14d
	push 15
	pop rcx
	div ecx
	vmovaps xmm0, xmmword ptr [rbp - 80]
	mov ebx, r14d
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff64]
	test edx, edx
	jne .L7540e
	vmovss dword ptr [rbp - 80], xmm0
	vmulss xmm0, xmm3, dword ptr [rip + int_23fd18]
	lea rdi, [rip + aAnimalChargeFr]
	mov rsi, rbx
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_240254]
	mov rcx, rax
	sar rcx, 63
	vcvttss2si rdx, xmm0
	and rdx, rcx
	or rdx, rax
	xor eax, eax
	call write_log_line
	vmovss xmm0, dword ptr [rbp - 80]
	vmovaps xmm3, xmmword ptr [rbp - 64]
.L7540e:
	vucomiss xmm0, xmm3
	setb al
	cmp r14d, 121
	setb cl
	test al, cl
	jne .L75236
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	push 4
	pop rsi
	mov edi, NATIVE_CLEAR_PED_TASKS
	xor r8d, r8d
	xor r9d, r9d
	vmovss dword ptr [rbp - 80], xmm0
	call call_native_with_arguments
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 80]
	and dword ptr [rip + peds_int_2ee90c], 0
	lea rax, [rip + aAnimalChargeRe]
	lea rdi, [rip + aAnimalChargeDD]
	mov rdx, rbx
	vucomiss xmm1, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd18]
	cmovae rdi, rax
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_240254]
	mov rcx, rax
	sar rcx, 63
	vcvttss2si rsi, xmm0
	and rsi, rcx
	or rsi, rax
	xor eax, eax
	call write_log_line
	jmp .L75236
.L754a6:
	jle .L756be
	mov ebx, dword ptr [r14 + rax]
	mov qword ptr [rbp - 128], r14
	lea r14, [rbp - 96]
	mov esi, r12d
	mov qword ptr [rbp - 80], rax
	mov rdi, r14
	mov edx, ebx
	vzeroupper
	call get_animation_progress
	vmovss dword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [r14]
	lea rsi, [rbp - 1024]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], r12
	mov qword ptr [rsi + 24], rbx
	lea rbx, [rbp - 560]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 32], 1
	vmovups ymmword ptr [rbx], ymm0
	push 5
	pop rdx
	mov edi, NATIVE_IS_ENTITY_PLAYING_ANIM
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov r14, qword ptr [rbx]
	mov ebx, dword ptr [rip + menu_frame_counter]
	sub ebx, dword ptr [rip + animal_attack_step_started_at]
	push 10
	pop rcx
	mov eax, ebx
	cdq
	idiv ecx
	test edx, edx
	jne .L76120
	vmovss xmm0, dword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 128]
	mov rcx, qword ptr [rbp - 80]
	mov r13d, r14d
	movsxd r15, ebx
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	and r13d, 1
	mov edx, dword ptr [rsi + rcx + 4]
	vcvttss2si eax, xmm0
	movsxd r9, eax
	test edx, edx
	je .L76106
	mov esi, r12d
	lea rdi, [rip + animal_attacker_ped]
	mov r12, r9
	call get_animation_progress
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	mov r9, r12
	vcvttss2si eax, xmm0
	movsxd r8, eax
	jmp .L76109
.L7558d:
	push -1
	pop r15
.L75591:
	xor r13d, r13d
.L75594:
	mov dword ptr [rbp - 64], 0
.L7559b:
	cmp r13d, r14d
	je .L75659
	mov edi, r14d
	call get_ped_by_pool_index
	test rax, rax
	je .L755e6
	mov r12, rax
	cmp rax, rbx
	je .L755e6
	cmp byte ptr [r12 + 48], 3
	jne .L755e6
	mov rdi, r12
	call is_ped_safe_to_use
	test eax, eax
	je .L755e6
	mov rdi, r12
	call get_ped_model_type_byte
	cmp eax, r15d
	jne .L755e6
	mov rdi, r12
	call get_story_character_kind
	test eax, eax
	je .L755eb
.L755e6:
	inc r14d
	jmp .L7559b
.L755eb:
	cmp dword ptr [rbp - 104], 15
	jne .L75617
	mov rdi, r12
	lea rsi, [rbp - 96]
	call is_ped_free_to_target
	test eax, eax
	jne .L755e6
	mov rdi, r12
	call is_entity_type_state_three
	test eax, eax
	jne .L755e6
	mov rdi, r12
	call remove_entity_from_world
	jmp .L75654
.L75617:
	mov rdi, r12
	lea rsi, [rbp - 1024]
	call get_entity_script_handle
	mov rcx, qword ptr [rbp - 1016]
	mov rdx, qword ptr [rbp - 1024]
	mov rax, rcx
	or rax, rdx
	je .L755e6
	and qword ptr [rsp], 0
	mov edi, NATIVE_REMOVE_PED_FROM_GROUP
	push 2
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L75654:
	inc dword ptr [rbp - 64]
	jmp .L755e6
.L75659:
	cmp dword ptr [rbp - 104], 15
	mov ebx, dword ptr [rbp - 64]
	lea rax, [rip + data_25970d]
	lea rsi, [rip + aDisbanded]
	movsxd rcx, r15d
	lea rdi, [rip + aCompanionsSDGr]
	movsxd rdx, ebx
	cmove rsi, rax
	xor eax, eax
	call write_log_line
	test ebx, ebx
	je .L75694
	push 3
	pop rdi
	call play_ui_sound
	jmp .L756a8
.L75694:
	lea rdi, [rip + aNoCompanions]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L756a8:
	mov ecx, dword ptr [rbp - 104]
	mov eax, ecx
	cmp ecx, 8
	jne .L7589d
	push 8
	pop rax
	jmp .L758aa
.L756be:
	mov eax, dword ptr [rip + peds_int_2cb060]
	cmp dword ptr [rbp - 64], 0
	je .L75236
	test eax, eax
	je .L75236
	cmp dword ptr [rbp - 288], 0
	je .L75236
	vzeroupper
	call has_free_task_slots
	test eax, eax
	je .L75236
	cmp qword ptr [rip + peds_long_2ee8f0], r13
	je .L7621c
	lea rdi, [rip + aAnimalAttackMo]
.L75707:
	xor eax, eax
	call write_log_line
	jmp .L75236
.L75713:
	vmovaps xmmword ptr [rbp - 352], xmm2
	vmovaps xmmword ptr [rbp - 480], xmm1
	vmovaps xmmword ptr [rbp - 288], xmm0
	call compute_atan2
	vbroadcastss xmm1, dword ptr [rbp - 64]
	vmovaps xmm2, xmmword ptr [rbp - 288]
	lea rsi, [rbp - 560]
	vmovss dword ptr [rbp - 384], xmm0
	vdivps xmm1, xmm2, xmm1
	vmovaps xmm2, xmmword ptr [rbp - 96]
	vmovaps xmmword ptr [rsi], xmm2
	and qword ptr [rsi + 16], 0
	vmovss dword ptr [rsi + 16], xmm0
	vmovaps xmmword ptr [rbp - 400], xmm1
	push 3
	pop rdx
	lea rcx, [rbp - 272]
	mov edi, NATIVE_SET_ENTITY_HEADING
	call call_native_guarded
	mov edi, NATIVE_HAS_ANIM_DICT_LOADED
	mov rsi, r12
	call call_native_one_argument
	mov ebx, dword ptr [r14 + r13 + 4]
	xor ecx, ecx
	lea rdx, [rip + peds_data_242998]
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	test rbx, rbx
	sete cl
	vaddss xmm0, xmm0, dword ptr [rdx + 4*rcx]
	vucomiss xmm1, xmm0
	jbe .L75eae
	vsubss xmm0, xmm1, xmm0
	vmovaps xmm1, xmmword ptr [rbp - 96]
	lea rsi, [rbp - 1024]
	vminss xmm0, xmm0, dword ptr [rip + int_2407e0]
	vmovaps xmmword ptr [rsi], xmm1
	vmovss xmm1, dword ptr [rip + int_2404fc]
	vbroadcastss xmm0, xmm0
	vmovups ymmword ptr [rsi + 32], ymm1
	vmovaps xmm1, xmmword ptr [rbp - 400]
	vfmadd213ps xmm0, xmm1, xmmword ptr [rbp - 352]
	vmovss xmm1, dword ptr [rbp - 232]
	vmovlhps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rsi + 16], xmm0
	push 8
	pop rdx
	lea rcx, [rbp - 272]
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	vzeroupper
	call call_native_guarded
	jmp .L75236
.L75826:
	xor ecx, ecx
.L75828:
	lea rdx, [rip + data_279c90]
	xor esi, esi
	lea rdi, [rip + peds_long_2ee770]
	movzx ecx, word ptr [rdx + 2*rcx]
	mov edx, dword ptr [rip + menu_frame_counter]
	test eax, ecx
	setne sil
	vzeroupper
	call detect_tap_or_hold
	test eax, eax
	je .L75d88
	cmp byte ptr [rbp - 224], 0
	jne .L7526b
	cmp dword ptr [rip + game_blocking_state_flags], 0
	push 10
	pop rax
	je .L7589d
	mov esi, dword ptr [rip + game_blocking_state_flags]
	lea rdi, [rip + aPossessHoldRef]
	xor eax, eax
	call write_log_line
	mov edi, dword ptr [rip + game_blocking_state_flags]
	call get_blocked_reason_text
	mov rdi, rax
	call show_refusal_message
	jmp .L7526b
.L7589d:
	cmp dword ptr [rip + ped_animation_choice], 0
	je .L759b7
.L758aa:
	mov dword ptr [rbp - 480], eax
	mov eax, dword ptr [rip + ped_animation_choice]
	lea ecx, [rax - 1]
	cmp ecx, 110
	ja .L758d0
	imul rax, rax, 28
	lea rcx, [rip + data_26f930]
	lea rax, [rax + rcx - 28]
	jmp .L758f1
.L758d0:
	mov eax, dword ptr [rip + bodyguard_count_limit]
	cmp eax, 6
	jg .L758e4
	movsxd rax, dword ptr [rip + bodyguard_count_limit]
	jmp .L758e6
.L758e4:
	xor eax, eax
.L758e6:
	lea rcx, [rip + data_271470]
	lea rax, [rcx + 4*rax]
.L758f1:
	mov ebx, dword ptr [rax]
	xor r14d, r14d
	xor r13d, r13d
	xor r12d, r12d
	mov dword ptr [rip + ped_animation_choice], 0
.L75906:
	cmp r14, 49
	ja .L7596b
	test ebx, ebx
	je .L7596b
	mov rdi, qword ptr [rip + bodyguard_handle_list]
	add rdi, r13
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L75939
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_1EDFF60
	call rax
	mov r15, rax
	jmp .L7593c
.L75939:
	xor r15d, r15d
.L7593c:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L75962
	mov rdi, qword ptr [r15 + 24]
	call is_valid_pointer
	test eax, eax
	je .L75962
	mov edi, r14d
	mov esi, ebx
	call give_guard_weapon
	inc r12d
.L75962:
	inc r14
	add r13, 104
	jmp .L75906
.L7596b:
	movsxd r14, r12d
	lea rdi, [rip + aGuardsGivenWea]
	mov rsi, rbx
	xor eax, eax
	mov rdx, r14
	vzeroupper
	call write_log_line
	test r14d, r14d
	je .L75994
	push 3
	pop rdi
	call play_ui_sound
	jmp .L759b1
.L75994:
	test rbx, rbx
	je .L759aa
	lea rdi, [rip + aNoBodyguardsTo]
	call translate_text
	mov rdi, rax
	jmp .L759ac
.L759aa:
	xor edi, edi
.L759ac:
	call show_refusal_message
.L759b1:
	mov eax, dword ptr [rbp - 480]
.L759b7:
	mov dword ptr [rbp - 480], eax
	cmp eax, 3
	je .L75a94
	cmp eax, 6
	je .L75a94
	cmp eax, 9
	jne .L75ad3
	xor r13d, r13d
	push 3
	pop rbx
	lea r14, [rbp - 1024]
	push 7
	pop r15
	lea r12, [rbp - 560]
.L759f0:
	cmp r13, 5200
	je .L75a8a
	mov rdi, qword ptr [rip + bodyguard_handle_list]
	add rdi, r13
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L75a7b
	mov rax, qword ptr [rip + bodyguard_handle_list]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov esi, ebx
	xor r8d, r8d
	xor r9d, r9d
	mov rdx, qword ptr [rax + r13]
	mov qword ptr [rbp - 1024], rdx
	mov rcx, qword ptr [rax + r13 + 8]
	and qword ptr [rsp], 0
	vmovups ymmword ptr [rbp - 560], ymm0
	mov qword ptr [rbp - 1016], rcx
	vmovups ymmword ptr [rbp - 1008], ymm0
	and qword ptr [rbp - 976], 0
	vzeroupper
	call call_native_with_arguments
	mov edi, NATIVE_SET_ENTITY_HEALTH
	mov rsi, r14
	mov edx, r15d
	mov rcx, r12
	call call_native_guarded
.L75a7b:
	mov eax, dword ptr [rbp - 480]
	add r13, 104
	jmp .L759f0
.L75a8a:
	cmp eax, 3
	je .L75a94
	cmp eax, 6
	jne .L75ad3
.L75a94:
	xor esi, esi
	push 1
	pop rdx
	cmp eax, 6
	sete sil
	jne .L75ac1
	cmp dword ptr [rip + peds_int_2cb064], 0
	jle .L75ac1
	mov eax, dword ptr [rip + peds_int_2cb064]
	cmp eax, 50
	jle .L75abb
	push 50
	pop rdx
	jmp .L75ac1
.L75abb:
	mov edx, dword ptr [rip + peds_int_2cb064]
.L75ac1:
	lea rdi, [rbp - 96]
	vzeroupper
	call start_protection_detail_spawn
	mov eax, dword ptr [rbp - 480]
.L75ad3:
	cmp eax, 4
	push 8
	pop rcx
	push 50
	pop r13
	mov r15, r13
	lea rbx, [rip + protection_detail_members]
	cmove r15, rcx
	xor r14d, r14d
.L75aee:
	cmp r15, r14
	je .L75b29
	cmp eax, 4
	je .L75afd
	cmp eax, 7
	jne .L75b33
.L75afd:
	cmp eax, 4
	jne .L75b0f
	mov rdi, rbx
	vzeroupper
	call delete_spawned_entity
	jmp .L75b1a
.L75b0f:
	mov edi, r14d
	vzeroupper
	call remove_guard_slot
.L75b1a:
	mov eax, dword ptr [rbp - 480]
	inc r14
	add rbx, 16
	jmp .L75aee
.L75b29:
	cmp eax, 4
	je .L75b9a
	cmp eax, 7
	je .L75b9a
.L75b33:
	cmp eax, 16
	jne .L75bbc
	mov ebx, dword ptr [rip + selected_ped_model_number]
	lea eax, [rbx - 51]
	cmp eax, -50
	jb .L75b81
	dec ebx
	mov r14d, ebx
	imul rdi, r14, 104
	add rdi, qword ptr [rip + bodyguard_handle_list]
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L75b81
	lea rdi, [rip + aGuardDDeletedI]
	mov rsi, r14
	xor eax, eax
	call write_log_line
	mov edi, ebx
	call remove_guard_slot
	jmp .L75bb4
.L75b81:
	lea rdi, [rip + aNoBodyguardWit]
	vzeroupper
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L75bbc
.L75b9a:
	xor esi, esi
	cmp eax, 4
	lea rdi, [rbp - 96]
	setne sil
	inc esi
	push 1
	pop rdx
	vzeroupper
	call sweep_protection_detail
.L75bb4:
	push 3
	pop rdi
	call play_ui_sound
.L75bbc:
	mov eax, dword ptr [rip + guard_spawn_state]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 1024], ymm0
	lea ecx, [rax - 1]
	cmp ecx, 1
	ja .L75c3c
	mov rax, qword ptr [rip + guard_model_request]
	lea rsi, [rbp - 560]
	mov qword ptr [rsi], rax
	mov eax, dword ptr [rip + data_2ee9f8]
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	lea rbx, [rbp - 1024]
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	test byte ptr [rbx], 1
	je .L75cc5
	mov rsi, qword ptr [rip + guard_model_hash]
	mov edi, NATIVE_HAS_MODEL_LOADED
	call call_native_one_argument
	test eax, eax
	je .L75cc5
	mov dword ptr [rip + guard_spawn_state], 3
	jmp .L76682
.L75c3c:
	cmp eax, 3
	jne .L76682
	mov edi, GAME_E0DBCB0
	vzeroupper
	call read_game_global_pointer
	lea rbx, [rip + protection_detail_members]
	xor r15d, r15d
	xor r14d, r14d
	xor r12d, r12d
	mov qword ptr [rbp - 104], rax
.L75c66:
	mov eax, dword ptr [rip + guard_spawn_type]
	mov rcx, r13
	test eax, eax
	push 8
	pop rdx
	cmove rcx, rdx
	cmp r12, rcx
	jae .L75ce3
	test r15, r15
	jne .L75ce3
	mov rdi, qword ptr [rip + bodyguard_handle_list]
	add rdi, r14
	test eax, eax
	cmove rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L75ca1
	xor r15d, r15d
	jmp .L75cb8
.L75ca1:
	cmp dword ptr [rip + guard_spawn_type], 0
	mov r15, rbx
	je .L75cb8
	imul r15, r12, 104
	add r15, qword ptr [rip + bodyguard_handle_list]
.L75cb8:
	inc r12
	add r14, 104
	add rbx, 16
	jmp .L75c66
.L75cc5:
	mov eax, dword ptr [rip + guard_spawn_wait_frames]
	inc eax
	mov dword ptr [rip + guard_spawn_wait_frames], eax
	cmp eax, 301
	jae .L7667b
	jmp .L76682
.L75ce3:
	mov rdi, qword ptr [rip + guard_model_hash]
	test r15, r15
	sete bl
	call find_item_table_index
	mov r8, qword ptr [rbp - 104]
	mov edi, eax
	test r8, r8
	sete cl
	or cl, bl
	test eax, eax
	mov eax, dword ptr [rip + guards_left_to_spawn]
	sete dl
	test eax, eax
	setle sil
	or sil, cl
	or sil, dl
	je .L75d29
	xor edi, edi
	test eax, eax
	setle dil
	jmp .L7667d
.L75d29:
	movsxd rcx, dword ptr [rip + spawned_guard_count]
	lea eax, [rcx - 8]
	cdq
	push 7
	pop rsi
	idiv esi
	vmovss xmm2, dword ptr [rip + int_23ff68]
	vmovss xmm3, dword ptr [r8 + 80]
	vmovss xmm4, dword ptr [rbp - 240]
	add edx, -3
	vcvtsi2ss xmm0, xmm15, edx
	vmulss xmm0, xmm0, xmm2
	vcvtsi2ss xmm1, xmm15, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xad,0x0d,0xb1,0xa9,0x1c,0x00
.else
	.byte 0xc4,0xe2,0x69,0xad,0x0d,0xf2,0xac,0x1c,0x00
.endif
	vmovss xmm2, dword ptr [r8 + 64]
	lea rax, [rip + peds_data_279db0]
	cmp rcx, 8
	jge .L75de9
	vfmadd132ss xmm2, xmm4, dword ptr [rax + 8*rcx]
	vmovss xmm4, dword ptr [rax + 8*rcx + 4]
	jmp .L75df2
.L75d88:
	test r15b, r15b
	je .L7526b
	test r14b, r14b
	jne .L7526b
	cmp byte ptr [rip + peds_int_2ee778], 0
	jne .L7526b
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + peds_int_2ee77c]
	cmp eax, 31
	jb .L7526b
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rdi, [rip + aPossessHoldLet]
	mov dword ptr [rip + peds_int_2ee77c], eax
	mov esi, dword ptr [rip + menu_frame_counter]
	sub esi, ebx
	add esi, -4
	push 15
	pop rdx
	xor eax, eax
	call write_log_line
	jmp .L7526b
.L75de9:
	vfmadd213ss xmm2, xmm0, xmm4
	vmovaps xmm4, xmm1
.L75df2:
	vfmadd231ss xmm2, xmm3, xmm4
	vmovss xmm4, dword ptr [r8 + 68]
	vmovss xmm3, dword ptr [r8 + 84]
	vmovss dword ptr [rbp - 560], xmm2
	vmovss xmm2, dword ptr [rbp - 236]
	cmp ecx, 8
	jge .L75e2a
	vfmadd231ss xmm2, xmm4, dword ptr [rax + 8*rcx]
	vmovss xmm1, dword ptr [rax + 8*rcx + 4]
	vmovaps xmm0, xmm2
	jmp .L75e2f
.L75e2a:
	vfmadd213ss xmm0, xmm4, xmm2
.L75e2f:
	vfmadd231ss xmm0, xmm3, xmm1
	vmovss xmm1, dword ptr [rbp - 232]
	lea rsi, [rbp - 560]
	lea rcx, [rip + guard_model_request]
	mov rdx, r8
	vmovss dword ptr [rsi + 4], xmm0
	vmovss dword ptr [rsi + 8], xmm1
	call create_explosion
	test rax, rax
	je .L7667b
	mov rdi, rax
	mov rsi, r15
	call get_entity_script_handle
	inc dword ptr [rip + spawned_guard_count]
	dec dword ptr [rip + guards_left_to_spawn]
	cmp dword ptr [rip + guard_spawn_type], 0
	je .L76087
	sub r15, qword ptr [rip + bodyguard_handle_list]
	push 104
	pop rcx
	mov rax, r15
	xor edx, edx
	lea rsi, [rbp - 96]
	div rcx
	push 1
	pop rdx
	mov edi, eax
	call equip_bodyguard
	jmp .L7608f
.L75eae:
	test eax, eax
	je .L761f1
	mov rsi, r13
	test rbx, rbx
	je .L75fec
	vmovss xmm0, dword ptr [rip + int_2404fc]
	cmp dword ptr [rip + peds_int_2ee908], 0
	mov rax, qword ptr [rip + animal_attacker_ped]
	mov rcx, qword ptr [rip + peds_data_2ee920]
	mov qword ptr [rbp - 128], r14
	mov qword ptr [rbp - 176], rax
	mov qword ptr [rbp - 168], rcx
	mov qword ptr [rbp - 1024], rax
	mov qword ptr [rbp - 1016], rcx
	mov qword ptr [rbp - 160], 1
	vmovups ymmword ptr [rbp - 992], ymm0
	jne .L75f3d
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm1, xmmword ptr [rbp - 288]
	vxorps xmm1, xmm1, xmmword ptr [rbp - 480]
	vzeroupper
	call compute_atan2
	vmovss dword ptr [rbp - 384], xmm0
.L75f3d:
	lea rsi, [rbp - 176]
	push 3
	pop r14
	lea r15, [rbp - 272]
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov edx, r14d
	mov rcx, r15
	vzeroupper
	call call_native_guarded
	vbroadcastss xmm0, dword ptr [rbp - 80]
	vmovaps xmm1, xmmword ptr [rbp - 400]
	lea rsi, [rbp - 1024]
	vfmadd213ps xmm0, xmm1, xmmword ptr [rbp - 352]
	vmovss xmm1, dword ptr [rbp - 328]
	vmovlhps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rsi + 16], xmm0
	push 8
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rcx, r15
	call call_native_guarded
	vmovups xmm0, xmmword ptr [rip + animal_attacker_ped]
	vmovss xmm1, dword ptr [rbp - 384]
	lea rsi, [rbp - 560]
	mov edi, NATIVE_SET_ENTITY_HEADING
	mov edx, r14d
	mov rcx, r15
	vmovaps xmmword ptr [rsi], xmm0
	vmovss dword ptr [rsi + 16], xmm1
	call call_native_guarded
	push 2
	pop rcx
	lea rdi, [rip + animal_attacker_ped]
	mov esi, r12d
	mov edx, ebx
	call play_animation_default
	mov r14, qword ptr [rbp - 128]
	mov rsi, r13
.L75fec:
	mov r14d, dword ptr [r14 + rsi]
	lea rdi, [rbp - 96]
	mov esi, r12d
	xor ecx, ecx
	mov edx, r14d
	call play_animation_default
	mov dword ptr [rip + animal_attack_state], 2
	lea rcx, [rip + peds_pointer_224ab0]
	lea r9, [rip + data_2547e2]
	lea rdi, [rip + aAnimalClipsXXO]
	mov rsi, r12
	mov eax, dword ptr [rip + menu_frame_counter]
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd18]
	mov dword ptr [rip + animal_attack_step_started_at], eax
	movsxd rax, dword ptr [rip + animal_attack_type]
	cmp dword ptr [rip + peds_int_2ee908], 0
	mov r8, qword ptr [rcx + 8*rax]
	lea rax, [rip + data_24ab90]
	cmove r9, rax
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_240254]
	mov rcx, rax
	sar rcx, 63
	vcvttss2si rdx, xmm0
	and rdx, rcx
	mov rcx, rbx
	or rdx, rax
	mov qword ptr [rsp], rdx
	mov rdx, r14
	jmp .L76570
.L76087:
	mov rdi, r15
	call set_ped_hostile_flags
.L7608f:
	cmp dword ptr [rip + guard_spawn_type], 0
	je .L76682
	cmp dword ptr [rip + int_2eea10], 0
	je .L76682
	cmp dword ptr [rip + is_guard_spawn_in_flight], 0
	jne .L76682
	cmp dword ptr [rip + guards_left_to_spawn], 0
	jle .L76682
	lea rdi, [rip + guard_model_request]
	mov eax, GAME_CODE_2EEE7D0
	call rax
	call pick_guard_outfit
	test eax, eax
	je .L76671
	mov dword ptr [rip + guard_spawn_state], 2
	and dword ptr [rip + guard_spawn_wait_frames], 0
	jmp .L76682
.L760f4:
	and ebx, 2147483647
	lea r14, [rip + aTheGameSTaskPo]
	jmp .L74e0d
.L76106:
	xor r8d, r8d
.L76109:
	lea rdi, [rip + aAnimalClipFram]
	mov rsi, r15
	mov rdx, r9
	mov rcx, r13
	xor eax, eax
	call write_log_line
.L76120:
	mov eax, dword ptr [rip + animal_attack_state]
	cmp eax, 2
	setne cl
	cmp ebx, 6
	setl dl
	or dl, cl
	jne .L76645
	movsxd rax, dword ptr [rip + animal_attack_type]
	lea rcx, [rip + data_279cb0]
	vmovss xmm0, dword ptr [rbp - 64]
	shl rax, 5
	vucomiss xmm0, dword ptr [rax + rcx + 24]
	setb al
	cmp ebx, 31
	setb cl
	and cl, al
	push 2
	pop rax
	test cl, r14b
	jne .L76645
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov rax, qword ptr [rip + animal_attacker_ped]
	mov rcx, qword ptr [rip + peds_data_2ee920]
	lea rsi, [rbp - 176]
	mov qword ptr [rbp - 1024], rax
	mov qword ptr [rbp - 1016], rcx
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], rcx
	vmovups xmmword ptr [rbp - 1000], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbp - 984], xmm0
	push 2
	pop rdx
	lea r15, [rbp - 272]
	mov edi, NATIVE_GET_ENTITY_HEALTH
	mov rcx, r15
	call call_native_guarded
	mov r13, qword ptr [r15]
	mov eax, dword ptr [rip + animal_attack_type]
	cmp eax, 5
	je .L761de
	test eax, eax
	jne .L7657c
.L761de:
	push -3
	pop rcx
	mov eax, r13d
	cdq
	idiv ecx
	add eax, r13d
	cdqe
	jmp .L7657e
.L761f1:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + animal_attack_started_at]
	cmp eax, 60
	jne .L75236
	lea rdi, [rip + aAnimalAttackDi]
	mov rsi, r12
	xor eax, eax
	call write_log_line
	jmp .L75236
.L7621c:
	mov rax, qword ptr [rbp - 128]
	mov edi, GAME_E0ECE80
	vmovss xmm0, dword ptr [rax + 80]
	vmovss xmm1, dword ptr [rax + 84]
	vmovss dword ptr [rbp - 352], xmm0
	vmovss dword ptr [rbp - 400], xmm1
	call read_game_global_pointer
	lea rdi, [rip + new_player_ped_handle]
	mov r12, rax
	call get_entity_from_handle
	lea rdi, [rip + target_player_ped_handle]
	mov r14, rax
	call get_entity_from_handle
	xor r13d, r13d
	mov ebx, 0
	mov qword ptr [rbp - 64], rax
	test r12, r12
	je .L76282
	mov eax, dword ptr [r12 + 12]
	mov ebx, 4096
	cmp eax, ebx
	cmovb ebx, eax
.L76282:
	vmovss xmm0, dword ptr [rbp - 240]
	vmovss xmm2, dword ptr [rbp - 236]
	vmovss xmm1, dword ptr [rip + int_23fc24]
	mov qword ptr [rbp - 288], 0
	vmovss dword ptr [rbp - 384], xmm0
	vmovss dword ptr [rbp - 480], xmm2
	vmovss dword ptr [rbp - 80], xmm1
.L762ba:
	cmp ebx, r13d
	je .L763d9
	mov edi, r13d
	call get_ped_by_pool_index
	test rax, rax
	je .L763d1
	mov r12, rax
	cmp rax, qword ptr [rbp - 128]
	je .L763d1
	cmp r12, r14
	je .L763d1
	cmp r12, qword ptr [rbp - 64]
	je .L763d1
	cmp byte ptr [r12 + 48], 3
	jne .L763d1
	test r15, r15
	je .L7631d
	mov eax, dword ptr [r12 + 156]
	and eax, 131071
	cmp byte ptr [r15 + rax], 4
	ja .L763d1
.L7631d:
	mov rdi, r12
	lea rsi, [rbp - 1024]
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbp - 1024]
	vsubss xmm1, xmm0, dword ptr [rbp - 384]
	vmovss xmm0, dword ptr [rbp - 1020]
	vsubss xmm0, xmm0, dword ptr [rbp - 480]
	vmulss xmm2, xmm0, xmm0
	vmulss xmm0, xmm0, dword ptr [rbp - 400]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp - 352]
	vfmadd231ss xmm2, xmm1, xmm1
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L76382
	vmulss xmm1, xmm2, dword ptr [rip + int_240038]
	vmulss xmm0, xmm0, xmm0
	vucomiss xmm0, xmm1
	ja .L7638a
.L76382:
	vmulss xmm2, xmm2, dword ptr [rip + int_24033c]
.L7638a:
	vmovss xmm0, dword ptr [rbp - 80]
	vucomiss xmm0, xmm2
	jbe .L763d1
	mov rdi, r12
	lea rsi, [rbp - 96]
	vmovss dword ptr [rbp - 196], xmm2
	call is_ped_free_to_target
	vmovss xmm0, dword ptr [rbp - 196]
	test eax, eax
	mov rax, qword ptr [rbp - 288]
	cmove rax, r12
	mov qword ptr [rbp - 288], rax
	je .L763cc
	vmovss xmm0, dword ptr [rbp - 80]
.L763cc:
	vmovss dword ptr [rbp - 80], xmm0
.L763d1:
	inc r13d
	jmp .L762ba
.L763d9:
	mov r14, qword ptr [rbp - 288]
	test r14, r14
	je .L78d8d
	lea rsi, [rip + animal_attacker_ped]
	mov rdi, r14
	call get_entity_script_handle
	lea rbx, [rbp - 336]
	mov rdi, r14
	mov rsi, rbx
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbx + 4]
	vmovss xmm0, dword ptr [rbx]
	xor eax, eax
	vsubss xmm1, xmm1, dword ptr [rbp - 236]
	vsubss xmm0, xmm0, dword ptr [rbp - 240]
	vmulss xmm1, xmm1, dword ptr [r14 + 84]
	vfmadd231ss xmm1, xmm0, dword ptr [r14 + 80]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	seta al
	mov dword ptr [rip + peds_int_2ee908], eax
	movsxd rax, dword ptr [rip + animal_attack_chosen_index]
	mov dword ptr [rip + animal_attack_type], eax
	push 1
	pop rbx
	mov dword ptr [rip + animal_attack_state], ebx
	shl rax, 5
	lea r14, [rip + data_279cb0]
	mov edi, NATIVE_REQUEST_ANIM_DICT
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov esi, dword ptr [rax + r14]
	mov dword ptr [rip + animal_attack_started_at], ecx
	call call_native_one_argument
	mov dword ptr [rip + peds_int_2ee90c], ebx
	vmovaps xmm0, xmmword ptr [rbp - 96]
	lea rsi, [rbp - 1024]
	vmovups xmm1, xmmword ptr [rip + animal_attacker_ped]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsi + 16], xmm1
	vmovaps xmmword ptr [rsi + 32], xmm0
	push 6
	pop rdx
	lea rcx, [rbp - 272]
	mov edi, NATIVE_TASK_COMBAT_ANIMAL_CHARGE_PED
	call call_native_guarded
	vmovups xmm0, xmmword ptr [rip + animal_attacker_ped]
	lea rsi, [rbp - 176]
	lea rbx, [rbp - 560]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_HEALTH
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	movsxd rsi, dword ptr [rbx]
	lea rdi, [rip + aAnimalChargeGi]
	xor eax, eax
	call write_log_line
	vsqrtss xmm0, xmm15, dword ptr [rbp - 80]
	mov rsi, qword ptr [rip + animal_attacker_ped]
	lea r9, [rip + aFromBehind]
	lea rdi, [rip + aAnimalAttackXA]
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd18]
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_240254]
	mov rcx, rax
	sar rcx, 63
	vcvttss2si rdx, xmm0
	and rdx, rcx
	lea rcx, [rip + peds_pointer_224ab0]
	or rdx, rax
	movsxd rax, dword ptr [rip + animal_attack_chosen_index]
	mov rcx, qword ptr [rcx + 8*rax]
	shl rax, 5
	cmp dword ptr [rip + peds_int_2ee908], 0
	mov r8d, dword ptr [rax + r14]
	lea rax, [rip + aFromTheFront]
	cmove r9, rax
.L76570:
	xor eax, eax
	call write_log_line
	jmp .L75236
.L7657c:
	xor eax, eax
.L7657e:
	mov rcx, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 128]
	mov qword ptr [rbp - 1008], rax
	cmp dword ptr [rdx + rcx + 4], 0
	jne .L765ec
	vmovups xmm0, xmmword ptr [rip + animal_attacker_ped]
	lea rsi, [rbp - 560]
	lea r15, [rip + animal_attacker_ped]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsi + 16], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 272]
	mov edi, NATIVE_CLEAR_PED_TASKS
	call call_native_guarded
	lea r12, [rbp - 336]
	mov rdi, r15
	mov rsi, r12
	call get_entity_coords
	lea rsi, [rbp - 240]
	mov rdi, r12
	call add_explosion_toward_target
.L765ec:
	lea r15, [rbp - 1024]
	push 7
	pop rdx
	lea rcx, [rbp - 272]
	mov edi, NATIVE_SET_ENTITY_HEALTH
	mov rsi, r15
	call call_native_guarded
	vmovss xmm0, dword ptr [rbp - 64]
	mov r8, qword ptr [r15 + 16]
	mov esi, ebx
	movsxd rcx, r13d
	lea rdi, [rip + aAnimalBiteAtFr]
	mov dword ptr [rip + animal_attack_state], 3
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	vcvttss2si eax, xmm0
	movsxd rdx, eax
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + animal_attack_state]
.L76645:
	cmp ebx, 6
	jl .L75236
	cmp eax, 3
	jne .L75236
	and r14d, 1
	jne .L75236
	lea rsi, [rip + aClipOver]
	lea rdi, [rbp - 96]
	jmp .L75231
.L76671:
	mov dword ptr [rip + guard_spawn_state], 1
.L7667b:
	xor edi, edi
.L7667d:
	call finish_protection_detail_spawn
.L76682:
	vxorps xmm0, xmm0, xmm0
	mov edi, GAME_B4F6398
	lea rbx, [rbp - 144]
	vmovups ymmword ptr [rbp - 272], ymm0
	mov eax, dword ptr [rip + bodyguard_weapon_hash]
	mov dword ptr [rbp - 596], eax
	mov eax, dword ptr [rip + peds_int_2cb0a4]
	mov dword ptr [rbp - 592], eax
	mov eax, dword ptr [rip + bodyguard_model_hash]
	mov dword ptr [rbp - 588], eax
	mov eax, dword ptr [rip + peds_int_2cb0a8]
	mov dword ptr [rbp - 584], eax
	mov eax, dword ptr [rip + bodyguard_weapon_hash]
	mov dword ptr [rip + peds_int_2cb0a4], eax
	mov eax, dword ptr [rip + bodyguard_model_hash]
	vmovaps xmm0, xmmword ptr [rip + guard_spawned_ped]
	mov dword ptr [rip + peds_int_2cb0a8], eax
	vmovaps xmmword ptr [rbx], xmm0
	vzeroupper
	call read_game_global_pointer
	mov rdi, rbx
	mov r15, rax
	call get_entity_from_handle
	test rax, rax
	setne cl
	test r15, r15
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L7673a
	mov eax, dword ptr [rax + 156]
	and eax, 131071
	cmp byte ptr [r15 + rax], 5
	jb .L7673a
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovaps xmmword ptr [rip + guard_spawned_ped], xmm0
.L7673a:
	mov rsi, qword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 136]
	or rax, rsi
	je .L76782
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + peds_int_2eea30]
	cmp eax, 451
	jb .L76782
	lea rdi, [rip + aGuardsTargetXE]
	xor eax, eax
	call write_log_line
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovaps xmmword ptr [rip + guard_spawned_ped], xmm0
.L76782:
	mov al, 1
	xor ebx, ebx
	xor r14d, r14d
.L76789:
	cmp r14, 49
	ja .L767b1
	test al, 1
	je .L767b1
	mov rdi, qword ptr [rip + bodyguard_handle_list]
	add rdi, rbx
	call get_entity_from_handle
	test rax, rax
	sete al
	inc r14
	add rbx, 104
	jmp .L76789
.L767b1:
	xor r12d, r12d
	test al, 1
	jne .L76b6e
	cmp dword ptr [rip + int_2cb0ac], 0
	je .L768aa
	mov eax, dword ptr [rip + menu_frame_counter]
	xor r12d, r12d
	push 10
	pop rcx
	xor edx, edx
	div ecx
	cmp edx, 3
	jne .L768ad
	lea rsi, [rbp - 560]
	vxorps xmm0, xmm0, xmm0
	lea rax, [rip + peds_block_2eea40]
	and qword ptr [rsi], 0
	vmovaps xmmword ptr [rip + peds_block_2eea40], xmm0
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	lea rbx, [rbp - 272]
	mov edi, NATIVE_GET_ENTITY_PLAYER_IS_FREE_AIMING_AT
	mov rcx, rbx
	call call_native_guarded
	test byte ptr [rbx], 1
	je .L768ad
	lea rdi, [rip + peds_block_2eea40]
	call get_entity_from_handle
	test rax, rax
	je .L768ad
	cmp byte ptr [rax + 48], 3
	mov rbx, rax
	jne .L768ad
	lea rsi, [rbp - 96]
	mov rdi, rbx
	call is_ped_free_to_target
	test eax, eax
	jne .L768ad
	test r15, r15
	je .L76865
	mov eax, dword ptr [rbx + 156]
	and eax, 131071
	cmp byte ptr [r15 + rax], 4
	ja .L768ad
.L76865:
	cmp dword ptr [rip + int_2eea80], 0
	je .L76894
	mov rbx, qword ptr [rip + guard_shared_state]
	cmp byte ptr [rbx + 225], 0
	je .L78d99
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rbx + 20]
	cmp eax, 30
	jae .L78d99
.L76894:
	vmovaps xmm0, xmmword ptr [rip + peds_block_2eea40]
	vmovaps xmmword ptr [rbp - 144], xmm0
	push 1
	pop r12
	jmp .L768ad
.L768aa:
	xor r12d, r12d
.L768ad:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor r13d, r13d
	xor edx, edx
	push 15
	pop rcx
	div ecx
	cmp edx, 8
	jne .L76b6e
	mov qword ptr [rbp - 80], r15
	lea r15, [rbp - 1024]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, r15
	vmovups ymmword ptr [r15], ymm0
	vzeroupper
	call call_native_guarded
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov edi, GAME_E0ECE80
	mov r14, rax
	call read_game_global_pointer
	mov rdi, r15
	mov rbx, rax
	call get_entity_from_handle
	mov qword ptr [rbp - 104], rax
	mov dword ptr [rbp - 288], r12d
	test r14, r14
	je .L76944
	lea rsi, [rbp - 336]
	mov rdi, r14
	call get_entity_coords_2d
	test rbx, rbx
	je .L76944
	mov eax, dword ptr [rbx + 12]
	mov r13d, 4096
	cmp eax, r13d
	cmovb r13d, eax
.L76944:
	vmovss xmm0, dword ptr [rbp - 336]
	vmovss xmm2, dword ptr [rbp - 332]
	vmovss xmm1, dword ptr [rip + int_240a08]
	mov r15, qword ptr [rbp - 80]
	xor r12d, r12d
	vmovss dword ptr [rbp - 128], xmm0
	vmovss dword ptr [rbp - 224], xmm2
	vmovss dword ptr [rbp - 64], xmm1
.L76975:
	cmp r12d, r13d
	je .L76b67
	mov edi, r12d
	call get_ped_by_pool_index
	test rax, rax
	je .L769af
	mov rbx, rax
	cmp rax, r14
	je .L769af
	cmp rbx, qword ptr [rbp - 104]
	je .L769af
	cmp byte ptr [rbx + 48], 3
	jne .L769af
	mov rdi, rbx
	lea rsi, [rbp - 96]
	call is_ped_free_to_target
	test eax, eax
	je .L769b4
.L769af:
	inc r12d
	jmp .L76975
.L769b4:
	test r15, r15
	je .L769cb
	mov eax, dword ptr [rbx + 156]
	and eax, 131071
	cmp byte ptr [r15 + rax], 4
	ja .L769af
.L769cb:
	mov rdi, rbx
	lea rsi, [rbp - 360]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 356]
	vmovss xmm0, dword ptr [rbp - 360]
	vsubss xmm1, xmm1, dword ptr [rbp - 224]
	vsubss xmm0, xmm0, dword ptr [rbp - 128]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rbp - 64]
	jae .L769af
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	lea rsi, [rbp - 176]
	vmovss dword ptr [rbp - 352], xmm1
	vmovaps xmmword ptr [rbp - 176], xmm0
	call get_entity_script_handle
	mov rbx, qword ptr [rip + bodyguard_handle_list]
	xor eax, eax
	xor r15d, r15d
.L76a36:
	cmp r15, 49
	ja .L76a58
	test eax, eax
	jne .L76a58
	lea rdi, [rbp - 176]
	mov rsi, rbx
	call are_handles_equal
	inc r15
	add rbx, 104
	jmp .L76a36
.L76a58:
	test eax, eax
	je .L76a65
.L76a5c:
	mov r15, qword ptr [rbp - 80]
	jmp .L769af
.L76a65:
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovaps xmm1, xmmword ptr [rbp - 96]
	mov edi, NATIVE_IS_PED_IN_COMBAT
	lea rsi, [rbp - 560]
	vmovaps xmmword ptr [rbp - 560], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 544], xmm1
	vmovaps xmmword ptr [rbp - 528], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 272]
	call call_native_guarded
	test byte ptr [rbp - 272], 1
	push 1
	pop rax
	mov r15, qword ptr [rbp - 80]
	jne .L76b3f
	cmp dword ptr [rip + int_2cb0ac], 0
	je .L769af
	mov rbx, qword ptr [rip + long_2eea50]
	xor eax, eax
	xor r15d, r15d
.L76ad6:
	cmp r15, 15
	ja .L76af8
	test eax, eax
	jne .L76af8
	lea rdi, [rbp - 176]
	mov rsi, rbx
	call are_handles_equal
	inc r15
	add rbx, 16
	jmp .L76ad6
.L76af8:
	test eax, eax
	jne .L76a5c
	mov edi, NATIVE_HAS_ENTITY_BEEN_DAMAGED_BY_ENTITY
	lea rsi, [rbp - 560]
	push 6
	pop rdx
	lea rcx, [rbp - 272]
	call call_native_guarded
	cmp dword ptr [rbp - 288], 0
	mov eax, dword ptr [rbp - 272]
	mov r15, qword ptr [rbp - 80]
	sete cl
	and cl, al
	cmp cl, 1
	jne .L769af
	add eax, eax
	and eax, 2
.L76b3f:
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovss xmm1, dword ptr [rbp - 352]
	mov dword ptr [rbp - 288], eax
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovss dword ptr [rbp - 64], xmm1
	jmp .L769af
.L76b67:
	mov r12d, dword ptr [rbp - 288]
.L76b6e:
	mov rax, qword ptr [rbp - 136]
	or rax, qword ptr [rbp - 144]
	je .L76c33
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 1024]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	vmovups ymmword ptr [rcx], ymm0
	vzeroupper
	call call_native_guarded
	lea rdi, [rbp - 144]
	call get_entity_from_handle
	test rax, rax
	je .L76c1c
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 136]
	mov rbx, rax
	push 2
	pop rsi
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	lea rdi, [rbp - 1024]
	mov r14, rax
	call get_entity_from_handle
	cmp rbx, rax
	je .L76c04
	lea rsi, [rbp - 96]
	mov rdi, rbx
	call is_ped_free_to_target
	test eax, eax
	je .L78d6e
.L76c04:
	mov rsi, qword ptr [rbp - 144]
	mov edx, r14d
	lea rdi, [rip + aGuardsXIsAFrie]
	xor eax, eax
	call write_log_line
.L76c1c:
	vxorps xmm0, xmm0, xmm0
	xor r12d, r12d
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovaps xmmword ptr [rip + guard_spawned_ped], xmm0
.L76c33:
	cmp r12d, 2
	je .L76c4e
	test r12d, r12d
	jne .L76c84
	mov rbx, qword ptr [rbp - 144]
	mov r14, qword ptr [rbp - 136]
	jmp .L76cad
.L76c4e:
	mov edx, dword ptr [rip + peds_int_2eea58]
	mov rax, qword ptr [rbp - 144]
	mov rcx, qword ptr [rip + long_2eea50]
	mov esi, edx
	inc edx
	and esi, 15
	shl esi, 4
	mov qword ptr [rcx + rsi], rax
	mov r14, qword ptr [rbp - 136]
	mov qword ptr [rcx + rsi + 8], r14
	mov dword ptr [rip + peds_int_2eea58], edx
	jmp .L76c8b
.L76c84:
	mov r14, qword ptr [rbp - 136]
.L76c8b:
	mov rbx, qword ptr [rbp - 144]
	mov rax, rbx
	or rax, r14
	je .L76ca8
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + peds_int_2eea30], eax
	jmp .L76cad
.L76ca8:
	xor r14d, r14d
	xor ebx, ebx
.L76cad:
	mov rax, rbx
	or rax, r14
	je .L76cd3
	lea rsi, [rip + guard_spawned_ped]
	lea rdi, [rbp - 144]
	vzeroupper
	call are_handles_equal
	test eax, eax
	je .L78d3f
.L76cd3:
	mov dword ptr [rbp - 292], 0
.L76cdd:
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 176]
	lea rdi, [rbp - 96]
	vmovaps xmmword ptr [rsi + 16], xmm0
	vzeroupper
	call get_ped_vehicle
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov qword ptr [rbp - 440], rax
	mov eax, dword ptr [rip + ped_action_saved_choice]
	mov byte ptr [rbp - 196], 1
	cmp eax, dword ptr [rip + peds_int_2cb0b0]
	jne .L76d32
	mov eax, dword ptr [rip + peds_int_2cb0b8]
	cmp eax, dword ptr [rip + peds_int_2cb0b4]
	setne byte ptr [rbp - 196]
.L76d32:
	mov eax, dword ptr [rip + ped_action_saved_choice]
	xor ebx, ebx
	xor r14d, r14d
	mov dword ptr [rip + peds_int_2cb0b0], eax
	mov eax, dword ptr [rip + peds_int_2cb0b8]
	mov dword ptr [rip + peds_int_2cb0b4], eax
.L76d4f:
	cmp r14, 5200
	je .L76d74
	mov rdi, qword ptr [rip + bodyguard_handle_list]
	add rdi, r14
	call get_entity_from_handle
	cmp rax, 1
	sbb ebx, -1
	add r14, 104
	jmp .L76d4f
.L76d74:
	vmovss xmm0, dword ptr [rip + int_23ff68]
	mov eax, ebx
	mov ecx, ebx
	sub eax, 1
	adc ecx, 0
	cmp ebx, 9
	jb .L76d97
	vcvtsi2ss xmm0, xmm15, ebx
	vmulss xmm0, xmm0, dword ptr [rip + int_23fea0]
.L76d97:
	vmovss dword ptr [rbp - 484], xmm0
	vcvtsi2ss xmm0, xmm15, ecx
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	mov r14, qword ptr [rbp - 440]
	lea rbx, [rbp - 176]
	mov qword ptr [rbp - 128], 0
	test r14, r14
	vmovss dword ptr [rbp - 580], xmm0
	vcvtsi2ss xmm0, xmm15, eax
	sete byte ptr [rbp - 109]
	xor ecx, ecx
	xor r12d, r12d
	vmovaps xmmword ptr [rbp - 1040], xmm1
	vxorps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 1072], xmm0
.L76dee:
	cmp r12, 50
	je .L788f6
	imul r15, r12, 104
	mov rdi, qword ptr [rip + bodyguard_handle_list]
	mov qword ptr [rbp - 104], rcx
	add rdi, r15
	mov qword ptr [rbp - 80], rdi
	call get_entity_from_handle
	mov qword ptr [rbp - 288], rax
	test rax, rax
	je .L76ed5
	vmovss xmm0, dword ptr [rip + int_23fd10]
	cmp dword ptr [rip + peds_int_2cb0b8], 0
	jle .L76e4f
	vmovss xmm0, dword ptr [rip + int_23fe10]
	mov eax, dword ptr [rip + peds_int_2cb0b8]
	cmp eax, 8
	jg .L76e4f
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + peds_int_2cb0b8]
.L76e4f:
	mov rdi, qword ptr [rbp - 128]
	mov eax, edi
	lea esi, [rdi + 1]
	cdq
	push 2
	pop rcx
	idiv ecx
	lea rdx, [rip + data_2438c0]
	mov ecx, eax
	xor eax, eax
	test dil, 1
	sete al
	vmovss xmm1, dword ptr [rdx + 4*rax]
	mov eax, dword ptr [rip + ped_action_saved_choice]
	mov dword ptr [rbp - 352], esi
	dec eax
	cmp eax, 4
	ja .L76fcb
	inc ecx
	vcvtsi2ss xmm2, xmm15, ecx
	lea rcx, [rip + jpt_76EA4]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	vmulss xmm1, xmm1, xmm2
	jmp rax
	vcvtsi2ss xmm1, xmm15, dword ptr [rbp - 128]
	vmovaps xmm2, xmmword ptr [rbp - 1072]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0x7c,0x92,0x1c,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0xc1,0x95,0x1c,0x00
.endif
	vmulss xmm1, xmm1, xmm0
	vxorps xmm0, xmm0, xmmword ptr [rbp - 1040]
	vmovaps xmmword ptr [rbp - 400], xmm1
	jmp .L77007
.L76ed5:
	mov rax, qword ptr [rbp - 128]
	jmp .L78593
	vmulss xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 400], xmm0
	vxorps xmm0, xmm0, xmm0
	jmp .L77007
	vmulss xmm1, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 400], xmm1
	vxorps xmm1, xmm2, xmmword ptr [rbp - 1040]
	vmulss xmm0, xmm0, xmm1
	jmp .L77007
	vcvtsi2ss xmm1, xmm15, dword ptr [rbp - 128]
	vmulss xmm0, xmm0, dword ptr [rbp - 484]
	vmovss xmm2, dword ptr [rip + int_240844]
	vmovss xmm5, dword ptr [rip + int_240258]
	vbroadcastss xmm3, dword ptr [rip + int_24055c]
	vmulss xmm1, xmm1, dword ptr [rip + int_23fc04]
	vdivss xmm1, xmm1, dword ptr [rbp - 580]
	vmovss dword ptr [rbp - 64], xmm0
	vaddss xmm0, xmm1, dword ptr [rip + int_240700]
	vcmpltss xmm2, xmm2, xmm1
	vblendvps xmm4, xmm1, xmm0, xmm2
	vbroadcastss xmm1, dword ptr [rip + int_23fd10]
	vcmpltss xmm0, xmm5, xmm4
	vmovaps xmmword ptr [rbp - 224], xmm4
	vblendvps xmm0, xmm3, xmm1, xmm0
	vfmadd213ss xmm0, xmm5, xmm4
	call cos_approx
	vmulss xmm0, xmm0, dword ptr [rbp - 64]
	vmovaps xmmword ptr [rbp - 400], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 224]
	call cos_approx
	vmulss xmm0, xmm0, dword ptr [rbp - 64]
	jmp .L77007
	vcvtsi2ss xmm1, xmm15, esi
	vxorps xmm1, xmm1, xmmword ptr [rbp - 1040]
	vmulss xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 384], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 400], xmm0
	jmp .L7700f
.L76fcb:
	vmulss xmm0, xmm1, dword ptr [rip + int_23ff68]
	mov rax, qword ptr [rbp - 128]
	cdq
	push 4
	pop rsi
	idiv esi
	inc eax
	vcvtsi2ss xmm1, xmm15, eax
	mov eax, ecx
	cdq
	push 2
	pop rcx
	vmulss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd6c]
	idiv ecx
	vmovaps xmmword ptr [rbp - 400], xmm0
	vcvtsi2ss xmm0, xmm15, edx
	vsubss xmm0, xmm1, xmm0
.L77007:
	vmovaps xmmword ptr [rbp - 384], xmm0
.L7700f:
	mov rdi, qword ptr [rbp - 80]
	call is_playing_menu_animation
	mov qword ptr [rbp - 64], r15
	test eax, eax
	je .L77754
.L77024:
	mov rax, qword ptr [rip + bodyguard_handle_list]
	and dword ptr [rax + r15 + 36], 0
	mov r15b, 1
.L77034:
	cmp byte ptr [rbp - 196], 0
	je .L77057
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + bodyguard_handle_list]
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [rcx + rdx + 40], eax
	and dword ptr [rcx + rdx + 20], 0
.L77057:
	mov qword ptr [rbp - 224], r12
	cmp dword ptr [rip + bodyguard_model_hash], 0
	sete al
	or al, r15b
	je .L776b4
.L77071:
	cmp dword ptr [rip + bodyguard_model_hash], 0
	mov ecx, r15d
	mov r12, qword ptr [rip + bodyguard_handle_list]
	sete al
	or cl, byte ptr [rbp - 109]
	or cl, al
	test cl, 1
	jne .L77380
	cmp qword ptr [rbp - 144], 0
	jne .L77380
	cmp qword ptr [rbp - 136], 0
	jne .L77380
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rbp - 64]
	cmp eax, dword ptr [r12 + rcx + 48]
	je .L77380
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, dword ptr [rbp - 224]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	test edx, edx
	jne .L77380
	and dword ptr [rbp - 488], 0
	mov rdi, qword ptr [rbp - 288]
	lea rsi, [rbp - 336]
	call get_entity_coords_2d
	mov rdi, r14
	lea rsi, [rbp - 360]
	call get_entity_coords_2d
	vmovss xmm3, dword ptr [rbp - 360]
	vmovss xmm0, dword ptr [rbp - 336]
	vmovss xmm2, dword ptr [rbp - 356]
	vmovss xmm1, dword ptr [rbp - 332]
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rbp - 1024]
	lea rax, [rbp - 1008]
	vsubss xmm0, xmm0, xmm3
	vmovss dword ptr [rbp - 576], xmm3
	vmovss dword ptr [rbp - 464], xmm2
	vmovss dword ptr [rbp - 432], xmm0
	vsubss xmm0, xmm1, xmm2
	vmovss dword ptr [rbp - 416], xmm0
	vmovss xmm0, dword ptr [r14 + 80]
	vmovss dword ptr [rbp - 192], xmm0
	vmovss xmm0, dword ptr [r14 + 84]
	vmovss dword ptr [rbp - 108], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rax], xmm0
	call get_ped_vehicle
	vmovss xmm0, dword ptr [rbp - 108]
	vmovss xmm1, dword ptr [rbp - 192]
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vmovss xmm1, dword ptr [rbp - 432]
	vsqrtss xmm0, xmm0, xmm0
	vaddss xmm2, xmm0, dword ptr [rip + int_240a60]
	vmovss xmm0, dword ptr [rbp - 416]
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vucomiss xmm0, dword ptr [rip + int_2407f4]
	jbe .L77379
	mov rax, qword ptr [rbp - 168]
	or rax, qword ptr [rbp - 176]
	je .L77225
	lea rdi, [rbp - 1024]
	mov rsi, rbx
	vmovss dword ptr [rbp - 432], xmm0
	vmovss dword ptr [rbp - 416], xmm2
	call are_handles_equal
	vmovss xmm2, dword ptr [rbp - 416]
	vmovss xmm0, dword ptr [rbp - 432]
	test eax, eax
	jne .L77379
	cmp dword ptr [rip + int_2eea74], 0
	jne .L77379
.L77225:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + bodyguard_handle_list]
	mov rdx, qword ptr [rbp - 64]
	sub eax, dword ptr [rcx + rdx + 52]
	cmp eax, 151
	jb .L77379
	vmovss xmm1, dword ptr [rbp - 192]
	vmovss dword ptr [rbp - 432], xmm0
	vmovss xmm0, dword ptr [rip + int_2402c8]
	lea rdi, [rbp - 488]
	vdivss xmm3, xmm1, xmm2
	vmovss xmm1, dword ptr [rbp - 108]
	vfnmadd213ss xmm3, xmm0, dword ptr [rbp - 576]
	vdivss xmm1, xmm1, xmm2
	vfnmadd213ss xmm1, xmm0, dword ptr [rbp - 464]
	vmovss xmm0, dword ptr [rip + int_24014c]
	vaddss xmm2, xmm0, dword ptr [r14 + 120]
	vmovaps xmm0, xmm3
	vmovss dword ptr [rbp - 416], xmm3
	vmovss dword ptr [rbp - 464], xmm1
	call get_ground_height_at
	cmp eax, 2
	jne .L77379
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rbp - 108]
	vaddss xmm0, xmm0, dword ptr [rbp - 488]
	vmovss dword ptr [rbp - 576], xmm0
	vmovss xmm0, dword ptr [rbp - 192]
	call compute_atan2
	vmovaps xmm3, xmm0
	vmovss xmm0, dword ptr [rbp - 416]
	vmovss xmm1, dword ptr [rbp - 464]
	vmovss xmm2, dword ptr [rbp - 576]
	mov rdi, qword ptr [rbp - 80]
	call set_entity_position
	cmp dword ptr [rip + menu_frame_counter], 0
	push 1
	pop rax
	je .L77317
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, -120
.L77317:
	mov rcx, qword ptr [rip + bodyguard_handle_list]
	mov rdx, qword ptr [rbp - 64]
	lea rdi, [rip + aGuardDDMBehind]
	mov dword ptr [rcx + rdx + 52], eax
	and dword ptr [rcx + rdx + 44], 0
	mov eax, dword ptr [rip + menu_frame_counter]
	vsqrtss xmm0, xmm15, dword ptr [rbp - 432]
	mov rsi, qword ptr [rbp - 224]
	add eax, 15
	mov dword ptr [rcx + rdx + 40], eax
	and dword ptr [rcx + rdx + 36], 0
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_240254]
	mov rcx, rax
	sar rcx, 63
	vcvttss2si rdx, xmm0
	and rdx, rcx
	or rdx, rax
	xor eax, eax
	call write_log_line
.L77379:
	mov r12, qword ptr [rip + bodyguard_handle_list]
.L77380:
	test r14, r14
	not r15b
	setne al
	cmp dword ptr [rip + bodyguard_model_hash], 0
	setne cl
	and r15b, al
	and r15b, cl
	cmp r15b, 1
	jne .L7774b
	vmovsd xmm0, qword ptr [r14 + 80]
	mov rdi, qword ptr [rbp - 288]
	lea rsi, [rbp - 336]
	vmovaps xmmword ptr [rbp - 192], xmm0
	call get_entity_coords_2d
	mov rdi, r14
	lea rsi, [rbp - 360]
	call get_entity_coords_2d
	vmovaps xmm1, xmmword ptr [rbp - 192]
	vmovsd xmm2, qword ptr [rip + block_242250]
	vmulps xmm0, xmm1, xmm1
	vmovshdup xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + int_2403c8]
	vbroadcastss xmm0, xmm0
	vdivps xmm0, xmm1, xmm0
	seta al
	vmovd xmm1, eax
	vpbroadcastb xmm1, xmm1
	vpslld xmm1, xmm1, 31
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmovshdup xmm1, xmm0
	vmovaps xmmword ptr [rbp - 192], xmm0
	vmovaps xmmword ptr [rbp - 432], xmm1
	call compute_atan2
	vmovsd xmm6, qword ptr [rbp - 336]
	mov r15, qword ptr [rbp - 64]
	vmovss dword ptr [rbp - 108], xmm0
	vmovsd xmm4, qword ptr [rbp - 360]
	vsubss xmm0, xmm6, dword ptr [r12 + r15 + 76]
	lea rax, [r12 + r15]
	vmovshdup xmm3, xmm6
	vsubss xmm1, xmm3, dword ptr [r12 + r15 + 80]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_240674]
	jbe .L77485
	vmovlps qword ptr [rax + 76], xmm6
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 48], ecx
.L77485:
	mov rcx, qword ptr [rbp - 136]
	or rcx, qword ptr [rbp - 144]
	vmovshdup xmm5, xmm4
	or rcx, qword ptr [rbp - 176]
	or rcx, qword ptr [rbp - 168]
	sete cl
	cmp dword ptr [rax + 20], 2
	jne .L774d3
	vsubss xmm1, xmm5, dword ptr [rax + 92]
	vsubss xmm0, xmm4, dword ptr [rax + 88]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_240688]
	jbe .L774d3
	and dword ptr [rax + 20], 0
	and dword ptr [rax + 44], 0
.L774d3:
	vmovaps xmm2, xmmword ptr [rbp - 192]
	vmovaps xmm1, xmmword ptr [rbp - 432]
	vxorps xmm0, xmm2, xmmword ptr [rbp - 1040]
	vinsertps xmm0, xmm1, xmm0, 16
	vbroadcastss xmm1, dword ptr [rbp - 400]
	vfmadd213ps xmm1, xmm0, xmm4
	vbroadcastss xmm0, dword ptr [rbp - 384]
	vfmadd213ps xmm0, xmm2, xmm1
	vmovshdup xmm1, xmm0
	vmovaps xmmword ptr [rbp - 432], xmm0
	vsubss xmm0, xmm6, xmm0
	vmovaps xmmword ptr [rbp - 576], xmm1
	vsubss xmm1, xmm3, xmm1
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss dword ptr [rbp - 192], xmm1
	test cl, cl
	je .L7765c
	cmp dword ptr [rip + ped_action_saved_choice], 0
	je .L7765c
	vmovss xmm0, dword ptr [rbp - 192]
	vucomiss xmm0, dword ptr [rip + int_240a00]
	jbe .L7765c
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rax + 48]
	cmp ecx, 151
	jb .L7765c
	vmovaps xmmword ptr [rbp - 624], xmm3
	vmovss xmm2, dword ptr [r14 + 120]
	vmovaps xmm0, xmmword ptr [rbp - 432]
	vmovaps xmm1, xmmword ptr [rbp - 576]
	vmovss xmm3, dword ptr [rbp - 108]
	mov rdi, qword ptr [rbp - 80]
	vmovaps xmmword ptr [rbp - 416], xmm4
	vmovaps xmmword ptr [rbp - 464], xmm5
	vmovaps xmmword ptr [rbp - 1056], xmm6
	call set_entity_position
	vmovaps xmm0, xmmword ptr [rbp - 432]
	mov rax, qword ptr [rip + bodyguard_handle_list]
	lea rdi, [rip + aGuardDStuckDMO]
	vmovlps qword ptr [rax + r15 + 76], xmm0
	and dword ptr [rax + r15 + 36], 0
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + r15 + 48], ecx
	mov ecx, dword ptr [rip + menu_frame_counter]
	vsqrtss xmm0, xmm15, dword ptr [rbp - 192]
	mov rsi, qword ptr [rbp - 224]
	add ecx, 30
	mov dword ptr [rax + r15 + 40], ecx
	and dword ptr [rax + r15 + 24], 0
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_240254]
	mov rcx, rax
	sar rcx, 63
	vcvttss2si rdx, xmm0
	and rdx, rcx
	or rdx, rax
	xor eax, eax
	call write_log_line
	vmovaps xmm3, xmmword ptr [rbp - 624]
	vmovaps xmm6, xmmword ptr [rbp - 1056]
	vmovaps xmm5, xmmword ptr [rbp - 464]
	vmovaps xmm4, xmmword ptr [rbp - 416]
	mov r12, qword ptr [rip + bodyguard_handle_list]
.L7765c:
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [r12 + r15 + 40]
	js .L7806e
	add r12, r15
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp dword ptr [rip + ped_action_saved_choice], 0
	push 30
	pop rcx
	push 90
	pop rdx
	cmove ecx, edx
	vmovss xmm0, dword ptr [rbp - 108]
	add ecx, eax
	mov dword ptr [r12 + 40], ecx
	vsubss xmm0, xmm0, dword ptr [r12 + 84]
	vucomiss xmm0, dword ptr [rip + int_240844]
	jbe .L778c2
	vaddss xmm0, xmm0, dword ptr [rip + int_240700]
	jmp .L778d9
.L776b4:
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rbp - 336]
	lea rax, [rbp - 320]
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rax], xmm0
	call get_ped_vehicle
	mov rax, qword ptr [rbp - 168]
	or rax, qword ptr [rbp - 176]
	je .L7780e
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L7780e
	mov rdi, rbx
	lea rsi, [rip + driven_guard_entity]
	mov r12, rax
	call are_handles_equal
	test eax, eax
	jne .L77bec
	vmovaps xmm0, xmmword ptr [rbp - 176]
	mov rax, qword ptr [rip + bodyguard_handle_list]
	vmovaps xmmword ptr [rip + driven_guard_entity], xmm0
	push 52
	pop rcx
.L7772c:
	cmp rcx, 5252
	je .L77be5
	mov dword ptr [rax + rcx - 24], 4294967294
	and dword ptr [rax + rcx], 0
	add rcx, 104
	jmp .L7772c
.L7774b:
	mov r15, qword ptr [rbp - 64]
	jmp .L78075
.L77754:
	mov rax, qword ptr [rip + guard_shared_state]
	cmp byte ptr [rax + 224], 0
	je .L77773
	cmp byte ptr [rax + r12 + 226], 0
	jne .L77024
.L77773:
	mov rdi, qword ptr [rip + bodyguard_handle_list]
	add rdi, r15
	call is_handle_registered
	test eax, eax
	jne .L77024
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + int_2ee284]
	cmp eax, 599
	ja .L77bdd
	mov rcx, qword ptr [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_IS_PED_RUNNING_TASK_ITEM_INTERACTION
	lea rsi, [rbp - 336]
	mov rax, qword ptr [rcx]
	mov qword ptr [rbp - 336], rax
	mov rax, qword ptr [rcx + 8]
	vmovups ymmword ptr [rbp - 1024], ymm0
	mov qword ptr [rbp - 328], rax
	mov qword ptr [rbp - 320], 1
	push 3
	pop rdx
	lea rcx, [rbp - 1024]
	vzeroupper
	call call_native_guarded
	cmp byte ptr [rbp - 1024], 0
	je .L77bdd
	mov rax, qword ptr [rip + bodyguard_handle_list]
	and dword ptr [rax + r15 + 44], 0
	jmp .L77024
.L7780e:
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov rcx, qword ptr [rbp - 64]
	cmp dword ptr [rax + rcx + 28], -2
	je .L778bb
	mov rax, qword ptr [rbp - 328]
	or rax, qword ptr [rbp - 336]
	je .L778bb
	call has_free_task_slots
	test eax, eax
	je .L778bb
	mov rcx, qword ptr [rbp - 80]
	mov edi, NATIVE_TASK_LEAVE_ANY_VEHICLE
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 1024]
	mov rax, qword ptr [rcx]
	mov qword ptr [rbp - 1024], rax
	mov rax, qword ptr [rcx + 8]
	mov qword ptr [rbp - 1016], rax
	vmovaps xmmword ptr [rbp - 1008], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 272]
	call call_native_guarded
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov rdx, qword ptr [rbp - 64]
	lea rdi, [rip + aGuardDLeaveVeh]
	mov dword ptr [rax + rdx + 28], 4294967294
	mov ecx, dword ptr [rip + menu_frame_counter]
	add ecx, 60
	mov dword ptr [rax + rdx + 40], ecx
.L778a8:
	mov rsi, qword ptr [rbp - 224]
	xor eax, eax
	call write_log_line
	jmp .L77071
.L778bb:
	xor ebx, ebx
	jmp .L77c9d
.L778c2:
	vaddss xmm1, xmm0, dword ptr [rip + int_23fc04]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_240560]
	vblendvps xmm0, xmm0, xmm1, xmm2
.L778d9:
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm0, dword ptr [rip + int_240568]
	ja .L77936
	vmovaps xmm1, xmmword ptr [rbp - 576]
	vmovaps xmm0, xmmword ptr [rbp - 432]
	vsubss xmm1, xmm1, dword ptr [r12 + 72]
	vsubss xmm0, xmm0, dword ptr [r12 + 68]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_23fd10]
	ja .L77936
	mov eax, dword ptr [rip + menu_frame_counter]
	mov ecx, dword ptr [r12 + 44]
	sub eax, ecx
	cmp eax, 91
	setae al
	jmp .L7793d
.L77936:
	mov ecx, dword ptr [r12 + 44]
	mov al, 1
.L7793d:
	vsubss xmm1, xmm3, xmm5
	vsubss xmm0, xmm6, xmm4
	mov r12, qword ptr [rbp - 224]
	mov bl, 1
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss dword ptr [rbp - 624], xmm1
	test ecx, ecx
	je .L7799f
	cmp dword ptr [rip + ped_action_saved_choice], 0
	je .L7798c
	cmp byte ptr [rbp - 196], 0
	jne .L7799f
	vmovss xmm0, dword ptr [rbp - 192]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	seta bl
	and bl, al
	jmp .L7799f
.L7798c:
	vmovss xmm0, dword ptr [rbp - 624]
	vucomiss xmm0, dword ptr [rip + int_23fc24]
	seta bl
.L7799f:
	mov rax, qword ptr [rbp - 136]
	or rax, qword ptr [rbp - 144]
	vmovaps xmmword ptr [rbp - 416], xmm4
	vmovaps xmmword ptr [rbp - 464], xmm5
	vmovaps xmmword ptr [rbp - 1056], xmm6
	je .L779eb
	mov edi, r12d
	call is_guard_too_far
	vmovaps xmm5, xmmword ptr [rbp - 464]
	vmovaps xmm4, xmmword ptr [rbp - 416]
	push 1
	pop r15
	test eax, eax
	je .L77b65
.L779eb:
	mov rax, qword ptr [rbp - 168]
	xor r15d, r15d
	or rax, qword ptr [rbp - 176]
	sete al
	and bl, al
	cmp bl, 1
	jne .L77b5e
	call has_free_task_slots
	vmovaps xmm5, xmmword ptr [rbp - 464]
	vmovaps xmm4, xmmword ptr [rbp - 416]
	push 4
	pop r15
	test eax, eax
	je .L77b65
	cmp dword ptr [rip + ped_action_saved_choice], 0
	vmovss xmm0, dword ptr [rbp - 624]
	je .L77a44
	vmovss xmm0, dword ptr [rbp - 192]
.L77a44:
	vmovss xmm1, dword ptr [rip + int_23ff6c]
	vbroadcastss xmm2, dword ptr [rip + int_2401d4]
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	vmovss xmm4, dword ptr [rip + int_23ffe0]
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov r15, qword ptr [rbp - 64]
	mov ecx, dword ptr [rax + r15 + 20]
	vcmpltss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm4, xmm0
	vblendvps xmm1, xmm3, xmm2, xmm1
	vbroadcastss xmm3, dword ptr [rip + int_2407dc]
	vblendvps xmm0, xmm1, xmm3, xmm0
	vmovd eax, xmm0
	cmp ecx, 2
	je .L77d07
	lea rbx, [rbp - 176]
	test ecx, ecx
	jne .L77d99
	mov rdx, qword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov rcx, qword ptr [rdx]
	mov qword ptr [rbp - 1024], rcx
	mov rcx, qword ptr [rdx + 8]
	mov qword ptr [rbp - 1016], rcx
	vmovaps xmmword ptr [rbp - 1008], xmm0
	push 32
	pop rcx
.L77ada:
	and qword ptr [rbp + rcx - 1024], 0
	add rcx, 8
	cmp rcx, 112
	jne .L77ada
	vmovaps xmm0, xmmword ptr [rbp - 400]
	mov ecx, 1073741824
	mov edi, NATIVE_TASK_FOLLOW_TO_OFFSET_OF_ENTITY
	lea rsi, [rbp - 1024]
	vmovss dword ptr [rbp - 992], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 384]
	vmovss dword ptr [rbp - 988], xmm0
	and qword ptr [rbp - 984], 0
	mov qword ptr [rbp - 976], rax
	or qword ptr [rbp - 968], -1
	mov eax, 1053609165
	cmp dword ptr [rip + ped_action_saved_choice], 0
	cmove rax, rcx
	mov qword ptr [rbp - 960], rax
	mov qword ptr [rbp - 952], 1
	push 14
	jmp .L77de7
.L77b5e:
	mov r15b, al
	or r15d, 2
.L77b65:
	test r12, r12
	jne .L77cfb
	lea rbx, [rbp - 176]
	cmp r15d, 3
	je .L77f3b
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 90
	pop rcx
	div ecx
	cmp edx, 29
	ja .L77f3b
	cmp r15d, 2
	lea rsi, [rip + aTaskPoolFull]
	lea rax, [rip + aPlayerInVehicl]
	lea rdi, [rip + aGuardsFollowSk]
	cmove rsi, rax
	cmp r15d, 1
	lea rax, [rip + aCombatTarget]
	cmove rsi, rax
	xor eax, eax
	call write_log_line
	vmovaps xmm5, xmmword ptr [rbp - 464]
	vmovaps xmm4, xmmword ptr [rbp - 416]
	jmp .L77f3b
.L77bdd:
	xor r15d, r15d
	jmp .L77034
.L77be5:
	and dword ptr [rip + ped_action_done_bits], 0
.L77bec:
	lea rdi, [rbp - 336]
	mov rsi, rbx
	call are_handles_equal
	mov bl, 1
	test eax, eax
	jne .L77c9d
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + bodyguard_handle_list]
	mov rdx, qword ptr [rbp - 64]
	sub eax, dword ptr [rcx + rdx + 52]
	cmp eax, 76
	jb .L77c9d
	call has_free_task_slots
	test eax, eax
	je .L77c9d
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov rcx, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 176]
	xor r13d, r13d
	mov edi, NATIVE_GET_VEHICLE_MAX_NUMBER_OF_PASSENGERS
	mov eax, dword ptr [rax + rcx + 28]
	mov rcx, qword ptr [rbp - 168]
	and qword ptr [rsp], 0
	mov qword ptr [rbp - 192], rax
	push 2
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rdi, r12
	mov rbx, rax
	call get_vehicle_seat_count
	mov rcx, rbx
	lea rbx, [rbp - 176]
	test ecx, ecx
	js .L785ac
	cmp eax, ecx
	jbe .L785a7
	cmp ecx, 15
	push 15
	pop rax
	cmovae ecx, eax
	mov r13d, ecx
	jmp .L785ac
.L77c9d:
	test bl, bl
	lea rbx, [rbp - 176]
	jne .L77071
	cmp qword ptr [rbp - 336], 0
	jne .L77071
	cmp qword ptr [rbp - 328], 0
	jne .L77071
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov rcx, qword ptr [rbp - 64]
	cmp dword ptr [rax + rcx + 28], -2
	je .L77071
	add rax, qword ptr [rbp - 64]
	mov dword ptr [rax + 28], 4294967294
	and dword ptr [rax + 44], 0
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 40], ecx
	jmp .L77071
.L77cfb:
	lea rbx, [rbp - 176]
	jmp .L77f3b
.L77d07:
	mov rdx, qword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov rcx, qword ptr [rdx]
	mov qword ptr [rbp - 1024], rcx
	mov rcx, qword ptr [rdx + 8]
	mov qword ptr [rbp - 1016], rcx
	vmovaps xmmword ptr [rbp - 1008], xmm0
	push 32
	pop rcx
	lea rbx, [rbp - 176]
.L77d37:
	and qword ptr [rbp + rcx - 1024], 0
	add rcx, 8
	cmp rcx, 72
	jne .L77d37
	vmovaps xmm0, xmmword ptr [rbp - 400]
	mov edi, NATIVE_TASK_GO_STRAIGHT_TO_COORD_RELATIVE_TO_ENTITY
	lea rsi, [rbp - 1024]
	vmovss dword ptr [rbp - 992], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 384]
	vmovss dword ptr [rbp - 988], xmm0
	and qword ptr [rbp - 984], 0
	mov qword ptr [rbp - 976], rax
	or qword ptr [rbp - 968], -1
	and qword ptr [rbp - 960], 0
	push 9
	jmp .L77de7
.L77d99:
	mov rdx, qword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov edi, NATIVE_TASK_GO_TO_ENTITY
	lea rsi, [rbp - 1024]
	mov rcx, qword ptr [rdx]
	mov qword ptr [rbp - 1024], rcx
	mov rcx, qword ptr [rdx + 8]
	mov qword ptr [rbp - 1016], rcx
	vmovaps xmmword ptr [rbp - 1008], xmm0
	or qword ptr [rbp - 992], -1
	mov qword ptr [rbp - 984], 1077936128
	mov qword ptr [rbp - 976], rax
	push 7
.L77de7:
	pop rdx
	lea rcx, [rbp - 272]
	call call_native_guarded
	vmovss xmm0, dword ptr [rbp - 624]
	vmovaps xmm1, xmmword ptr [rbp - 1056]
	vucomiss xmm0, dword ptr [rip + int_24003c]
	ja .L77e22
	vmovss xmm0, dword ptr [rbp - 192]
	xor eax, eax
	vucomiss xmm0, dword ptr [rip + int_24003c]
	jbe .L77e34
.L77e22:
	cmp dword ptr [rip + menu_frame_counter], 0
	push 1
	pop rax
	je .L77e34
	mov eax, dword ptr [rip + menu_frame_counter]
.L77e34:
	vunpcklpd xmm0, xmm1, xmmword ptr [rbp - 432]
	mov rcx, qword ptr [rip + bodyguard_handle_list]
	vmovss xmm1, dword ptr [rip + int_240254]
	lea rdx, [rip + aGoto]
	vmovss xmm2, dword ptr [rip + int_23fd18]
	mov dword ptr [rcx + r15 + 36], eax
	vmovups xmmword ptr [rcx + r15 + 60], xmm0
	vmovss xmm0, dword ptr [rbp - 108]
	vmovss dword ptr [rcx + r15 + 84], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	vsqrtss xmm0, xmm15, dword ptr [rbp - 624]
	mov dword ptr [rcx + r15 + 44], eax
	and dword ptr [rcx + r15 + 24], 0
	mov eax, dword ptr [rcx + r15 + 20]
	lea rcx, [rip + peds_data_24b9e5]
	test eax, eax
	cmove rdx, rcx
	cmp eax, 2
	lea rax, [rip + peds_data_24b5c8]
	cmove rdx, rax
	xor r15d, r15d
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, xmm1
	vcvttss2si rcx, xmm0
	vmulss xmm0, xmm2, dword ptr [rbp - 400]
	mov rsi, rax
	sar rsi, 63
	and rcx, rsi
	or rcx, rax
	vcvttss2si r8, xmm0
	vmulss xmm0, xmm2, dword ptr [rbp - 384]
	vcvttss2si r9, xmm0
	vsqrtss xmm0, xmm15, dword ptr [rbp - 192]
	vmulss xmm0, xmm0, xmm2
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, xmm1
	vcvttss2si rdi, xmm0
	mov rsi, rax
	sar rsi, 63
	and rdi, rsi
	mov rsi, r12
	or rdi, rax
	movsxd rax, dword ptr [rip + ped_action_saved_choice]
	mov qword ptr [rsp], rdi
	lea rdi, [rip + aGuardDFollowSD]
	mov qword ptr [rsp + 8], rax
	xor eax, eax
	call write_log_line
	vmovaps xmm4, xmmword ptr [rbp - 416]
	vmovaps xmm5, xmmword ptr [rbp - 464]
.L77f3b:
	vsubss xmm0, xmm4, dword ptr [rip + peds_int_2eea78]
	vsubss xmm1, xmm5, dword ptr [rip + peds_int_2eea7c]
	cmp dword ptr [rbp - 128], 0
	jne .L77f61
	vmovss dword ptr [rip + peds_int_2eea78], xmm4
	vmovss dword ptr [rip + peds_int_2eea7c], xmm5
.L77f61:
	cmp r15d, 3
	mov r15, qword ptr [rbp - 64]
	jne .L7806e
	cmp dword ptr [rip + ped_action_saved_choice], 0
	je .L7806e
	mov rax, qword ptr [rip + bodyguard_handle_list]
	cmp dword ptr [rax + r15 + 24], 0
	jne .L7806e
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vucomiss xmm2, dword ptr [rbp - 192]
	jbe .L7806e
	vmulss xmm1, xmm1, xmm1
	vmovss xmm2, dword ptr [rip + int_240af0]
	vfmadd213ss xmm0, xmm0, xmm1
	vucomiss xmm2, xmm0
	jbe .L7806e
	call has_free_task_slots
	vmovaps xmm1, xmmword ptr [rbp - 464]
	vmovaps xmm0, xmmword ptr [rbp - 416]
	test eax, eax
	je .L7806e
	mov eax, dword ptr [rip + ped_action_saved_choice]
	cmp eax, 4
	jne .L7800a
	vmovaps xmm2, xmmword ptr [rbp - 432]
	vsubss xmm0, xmm2, xmm0
	vmovaps xmm2, xmmword ptr [rbp - 576]
	vsubss xmm1, xmm2, xmm1
	call compute_atan2
	vmovss dword ptr [rbp - 108], xmm0
.L7800a:
	mov rcx, qword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rbp - 108]
	mov edi, NATIVE_TASK_ACHIEVE_HEADING
	lea rsi, [rbp - 1024]
	mov rax, qword ptr [rcx]
	mov qword ptr [rbp - 1024], rax
	mov rax, qword ptr [rcx + 8]
	mov qword ptr [rbp - 1016], rax
	and qword ptr [rbp - 1008], 0
	mov qword ptr [rbp - 1000], 1000
	vmovss dword ptr [rbp - 1008], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 272]
	call call_native_guarded
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov dword ptr [rax + r15 + 24], 1
.L7806e:
	mov r12, qword ptr [rip + bodyguard_handle_list]
.L78075:
	mov eax, dword ptr [r12 + r15 + 36]
	mov r12, qword ptr [rbp - 224]
	test eax, eax
	je .L7825e
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 30
	jb .L7825e
	mov r14, qword ptr [rbp - 288]
	mov eax, GAME_CODE_4788D0
	mov edi, dword ptr [r14 + 156]
	call rax
	mov rdi, r14
	lea rsi, [rbp - 1024]
	mov r15, rax
	call get_entity_coords_2d
	test r15, r15
	je .L780d7
	mov edx, dword ptr [r15 + 296]
	movzx ecx, byte ptr [r15 + 300]
	jmp .L780dc
.L780d7:
	xor edx, edx
	push 99
	pop rcx
.L780dc:
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov r15, qword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 1020]
	vmovss xmm0, dword ptr [rbp - 1024]
	lea rdi, [rip + aGuardDAfter1SC]
	vsubss xmm1, xmm1, dword ptr [rax + r15 + 64]
	vsubss xmm0, xmm0, dword ptr [rax + r15 + 60]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmovss dword ptr [rbp - 128], xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd18]
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_240254]
	mov rsi, rax
	sar rsi, 63
	vcvttss2si r8, xmm0
	and r8, rsi
	mov rsi, r12
	or r8, rax
	xor eax, eax
	call write_log_line
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rbp - 128]
	vucomiss xmm0, xmm1
	vmovaps xmm0, xmm1
	jbe .L7819a
	mov r14, qword ptr [rip + bodyguard_handle_list]
	mov eax, dword ptr [r14 + r15 + 20]
	cmp eax, 2
	jne .L781b4
	add r14, r15
	lea rdi, [rip + aGuardDGoStraig]
	mov rsi, r12
	xor eax, eax
	and dword ptr [r14 + 20], 0
	and dword ptr [r14 + 44], 0
	call write_log_line
	jmp .L7824a
.L7819a:
	vucomiss xmm0, dword ptr [rip + int_240a0c]
	jbe .L7824a
	mov r14, qword ptr [rip + bodyguard_handle_list]
	mov eax, dword ptr [r14 + r15 + 20]
.L781b4:
	cmp eax, 1
	jg .L7824a
	add r14, r15
	cmp qword ptr [rbp - 440], 0
	setne cl
	inc eax
	vucomiss xmm0, dword ptr [rip + int_240a0c]
	push 2
	pop rdx
	cmova eax, edx
	mov dword ptr [r14 + 20], eax
	and dword ptr [r14 + 44], 0
	cmp eax, 2
	sete dl
	and dl, cl
	cmp dl, 1
	jne .L7820a
	mov rdi, qword ptr [rbp - 440]
	lea rsi, [r14 + 88]
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbp - 128]
	mov eax, dword ptr [r14 + 20]
.L7820a:
	vucomiss xmm0, dword ptr [rip + int_240a0c]
	lea rdx, [rip + aTaskDidNotMove]
	lea rcx, [rip + aWarpedByTheNav]
	lea rdi, [rip + aGuardDSUsingS]
	mov rsi, r12
	cmova rdx, rcx
	cmp eax, 2
	lea rcx, [rip + aGoToEntity]
	lea rax, [rip + aGoStraight]
	cmove rcx, rax
	xor eax, eax
	call write_log_line
.L7824a:
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov r14, qword ptr [rbp - 440]
	and dword ptr [rax + r15 + 36], 0
.L7825e:
	mov eax, dword ptr [rbp - 584]
	cmp dword ptr [rbp - 588], eax
	je .L78362
	cmp dword ptr [rip + bodyguard_model_hash], 0
	je .L7833f
	call is_model_loaded
	test eax, eax
	je .L7833f
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 336]
	mov edi, NATIVE_GET_PED_GROUP_INDEX
	vmovups ymmword ptr [rbp - 1024], ymm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov rsi, rbx
	vmovaps xmmword ptr [rbp - 336], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 320], xmm0
	push 2
	pop rdx
	lea rcx, [rbp - 1024]
	vzeroupper
	call call_native_guarded
	mov r15, qword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rbp - 1024]
	mov rsi, rbx
	mov edi, NATIVE_SET_PED_AS_GROUP_MEMBER
	lea rbx, [rbp - 176]
	mov rax, qword ptr [r15]
	mov qword ptr [rbp - 336], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rbp - 328], rax
	vmovaps xmmword ptr [rbp - 320], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 272]
	call call_native_guarded
	mov rdx, qword ptr [r15]
	mov rcx, qword ptr [r15 + 8]
	mov r15, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 1024]
	mov r9, qword ptr [rbp - 1016]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_CAN_TELEPORT_TO_GROUP_LEADER
	push 5
	pop rsi
	jmp .L7835d
.L7833f:
	mov rax, qword ptr [rbp - 80]
	mov edi, NATIVE_REMOVE_PED_FROM_GROUP
	mov rdx, qword ptr [rax]
	mov rcx, qword ptr [rax + 8]
	and qword ptr [rsp], 0
	push 2
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
.L7835d:
	call call_native_with_arguments
.L78362:
	mov rcx, qword ptr [rip + bodyguard_handle_list]
	mov eax, dword ptr [rbp - 592]
	mov r15d, dword ptr [rcx + r15 + 32]
	cmp dword ptr [rbp - 596], eax
	jne .L78393
	imul eax, r12d, 7
	add eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	mov esi, 150
	div esi
	test edx, edx
	jne .L783c1
.L78393:
	mov rax, qword ptr [rbp - 80]
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov rdx, qword ptr [rax]
	mov rcx, qword ptr [rax + 8]
	movsxd r8, dword ptr [rip + bodyguard_weapon_hash]
	and qword ptr [rsp], 0
	push 3
	pop rsi
	xor r9d, r9d
	call call_native_with_arguments
	mov rcx, qword ptr [rip + bodyguard_handle_list]
.L783c1:
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [rcx + rax + 16], 1
	jne .L78485
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	add eax, r12d
	push 15
	pop rcx
	div ecx
	test edx, edx
	jne .L78485
	test r15d, r15d
	je .L78485
	mov rcx, qword ptr [rbp - 80]
	vmovd xmm0, r15d
	mov edi, NATIVE_HAS_PED_GOT_WEAPON
	lea rsi, [rbp - 560]
	mov rax, qword ptr [rcx]
	mov qword ptr [rbp - 560], rax
	vmovq xmm1, qword ptr [rcx + 8]
	vpunpcklqdq xmm0, xmm1, xmm0
	vmovdqu ymmword ptr [rbp - 552], ymm0
	push 5
	pop rdx
	lea rcx, [rbp - 272]
	vzeroupper
	call call_native_guarded
	test byte ptr [rbp - 272], 1
	je .L78485
	vmovaps ymm0, ymmword ptr [rip + block_244d80]
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	lea rsi, [rbp - 560]
	vmovups ymmword ptr [rbp - 536], ymm0
	and qword ptr [rbp - 504], 0
	push 8
	pop rdx
	lea rcx, [rbp - 272]
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rax + rcx + 16], 2
.L78485:
	cmp byte ptr [rbp - 292], 0
	je .L78562
.L78492:
	call has_free_task_slots
	test eax, eax
	je .L7858d
	mov edi, r12d
	call is_guard_too_far
	test eax, eax
	jne .L7858d
	mov rcx, qword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rbp - 144]
	mov edi, NATIVE_IS_PED_IN_COMBAT
	lea rsi, [rbp - 560]
	mov rax, qword ptr [rcx]
	mov qword ptr [rbp - 560], rax
	mov rax, qword ptr [rcx + 8]
	mov qword ptr [rbp - 552], rax
	vmovaps xmmword ptr [rbp - 544], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 272]
	call call_native_guarded
	cmp byte ptr [rbp - 292], 0
	jne .L78509
	test byte ptr [rbp - 272], 1
	jne .L7858d
.L78509:
	mov rcx, qword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vmovaps ymm1, ymmword ptr [rip + block_245120]
	mov edi, NATIVE_TASK_COMBAT_PED
	lea rsi, [rbp - 1024]
	mov rax, qword ptr [rcx]
	mov qword ptr [rbp - 1024], rax
	mov rax, qword ptr [rcx + 8]
	mov qword ptr [rbp - 1016], rax
	vmovaps xmmword ptr [rbp - 1008], xmm0
	vmovups ymmword ptr [rbp - 992], ymm1
	push 8
	pop rdx
	lea rcx, [rbp - 272]
	vzeroupper
	call call_native_guarded
	jmp .L7858d
.L78562:
	imul eax, r12d, 37
	add eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	mov ecx, 300
	div ecx
	test edx, edx
	jne .L7858d
	mov rax, qword ptr [rbp - 136]
	or rax, qword ptr [rbp - 144]
	jne .L78492
.L7858d:
	mov eax, dword ptr [rbp - 352]
.L78593:
	mov rcx, qword ptr [rbp - 104]
	inc r12
	mov qword ptr [rbp - 128], rax
	add rcx, 104
	jmp .L76dee
.L785a7:
	dec eax
	mov r13d, eax
.L785ac:
	mov rax, qword ptr [rbp - 192]
	mov rsi, qword ptr [rbp - 224]
	test eax, eax
	js .L785f5
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov rcx, qword ptr [rbp - 64]
	cmp byte ptr [rax + rcx + 100], 4
	jbe .L785fc
	push 1
	pop rax
	mov rdx, qword ptr [rbp - 192]
	lea rdi, [rip + aGuardDGaveUpSe]
	shlx eax, eax, edx
	or dword ptr [rip + ped_action_done_bits], eax
	xor eax, eax
	call write_log_line
	jmp .L78636
.L785f5:
	cmp eax, r13d
	jge .L78636
	jmp .L78639
.L785fc:
	mov r8, qword ptr [rbp - 192]
	cmp r8d, r13d
	jge .L78636
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 176]
	mov rcx, qword ptr [rbp - 168]
	mov edi, NATIVE_IS_VEHICLE_SEAT_FREE
	push 3
	pop rsi
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	mov rax, qword ptr [rbp - 192]
	jne .L78639
.L78636:
	push -2
	pop rax
.L78639:
	mov rsi, qword ptr [rbp - 104]
	movsxd rcx, r13d
	xor r12d, r12d
	mov qword ptr [rbp - 192], rcx
.L7864a:
	mov r13, rax
	test eax, eax
	jns .L7871a
	cmp r12, qword ptr [rbp - 192]
	jge .L7871a
	mov eax, dword ptr [rip + ped_action_done_bits]
	bt eax, r12d
	jae .L78672
	xor eax, eax
	jmp .L7869e
.L78672:
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 176]
	mov rcx, qword ptr [rbp - 168]
	mov edi, NATIVE_IS_VEHICLE_SEAT_FREE
	push 3
	pop rsi
	mov r8, r12
	xor r9d, r9d
	call call_native_with_arguments
	mov rsi, qword ptr [rbp - 104]
	and al, 1
.L7869e:
	xor r14d, r14d
	xor ebx, ebx
.L786a3:
	cmp rbx, 49
	ja .L786e0
	test al, 1
	je .L786e0
	mov al, 1
	cmp rsi, r14
	je .L786d7
	mov rdi, qword ptr [rip + bodyguard_handle_list]
	mov ecx, dword ptr [rdi + r14 + 28]
	cmp r12, rcx
	jne .L786d7
	add rdi, r14
	call get_entity_from_handle
	mov rsi, qword ptr [rbp - 104]
	test rax, rax
	sete al
.L786d7:
	inc rbx
	add r14, 104
	jmp .L786a3
.L786e0:
	test al, 1
	mov rax, r13
	je .L78704
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + bodyguard_handle_list]
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [rcx + rdx + 56], eax
	mov eax, r12d
	mov byte ptr [rcx + rdx + 100], 0
.L78704:
	mov r14, qword ptr [rbp - 440]
	inc r12
	lea rbx, [rbp - 176]
	jmp .L7864a
.L7871a:
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rax + rcx + 28], r13d
	cmp dword ptr [rip + menu_frame_counter], 0
	push 1
	pop rcx
	je .L7873c
	mov ecx, dword ptr [rip + menu_frame_counter]
.L7873c:
	add rax, qword ptr [rbp - 64]
	mov dword ptr [rax + 52], ecx
	test r13d, r13d
	js .L787c4
	mov cl, byte ptr [rax + 100]
	mov r12d, r13d
	inc cl
	mov byte ptr [rax + 100], cl
	cmp cl, 5
	jb .L78832
	mov rcx, qword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rbp - 176]
	mov edi, NATIVE_SET_PED_INTO_VEHICLE
	lea rsi, [rbp - 1024]
	mov rax, qword ptr [rcx]
	mov qword ptr [rbp - 1024], rax
	mov rax, qword ptr [rcx + 8]
	mov qword ptr [rbp - 1016], rax
	vmovaps xmmword ptr [rbp - 1008], xmm0
	mov qword ptr [rbp - 992], r12
	push 5
	pop rdx
	lea rcx, [rbp - 272]
	call call_native_guarded
	mov rsi, qword ptr [rbp - 224]
	lea rdi, [rip + aGuardDPlacedIn]
	mov rdx, r12
	xor eax, eax
	call write_log_line
	jmp .L77071
.L787c4:
	mov rcx, qword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rbp - 176]
	mov edi, NATIVE_TASK_GO_TO_ENTITY
	lea rsi, [rbp - 1024]
	mov rax, qword ptr [rcx]
	mov qword ptr [rbp - 1024], rax
	mov rax, qword ptr [rcx + 8]
	mov qword ptr [rbp - 1016], rax
	vmovaps xmmword ptr [rbp - 1008], xmm0
	or qword ptr [rbp - 992], -1
	mov qword ptr [rbp - 984], 1082130432
	mov qword ptr [rbp - 976], 1077936128
	push 7
	pop rdx
	lea rcx, [rbp - 272]
	call call_native_guarded
	lea rdi, [rip + aGuardDNoFreeSe]
	jmp .L778a8
.L78832:
	mov rsi, qword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rbp - 176]
	mov edi, NATIVE_IS_PED_GETTING_INTO_A_VEHICLE
	mov rax, qword ptr [rsi]
	mov qword ptr [rbp - 1024], rax
	mov rax, qword ptr [rsi + 8]
	mov qword ptr [rbp - 1016], rax
	vmovaps xmmword ptr [rbp - 1008], xmm0
	or qword ptr [rbp - 992], -1
	mov qword ptr [rbp - 984], r12
	mov qword ptr [rbp - 976], 1073741824
	mov qword ptr [rbp - 968], 1
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L77071
	mov rdi, rbx
	call get_entity_speed
	vmovss xmm1, dword ptr [rip + int_2407dc]
	vucomiss xmm1, xmm0
	jbe .L77071
	mov edi, NATIVE_TASK_ENTER_VEHICLE
	lea rsi, [rbp - 1024]
	push 8
	pop rdx
	lea rcx, [rbp - 272]
	call call_native_guarded
	mov rsi, qword ptr [rbp - 224]
	mov rcx, qword ptr [rbp - 192]
	lea rdi, [rip + aGuardDEnterVeh]
	mov rdx, r12
	xor eax, eax
	call write_log_line
	jmp .L77071
.L788f6:
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	and qword ptr [rsp], 0
	mov edi, NATIVE_GET_FRAME_TIME
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 104], rax
	call call_native_with_arguments
	vmovd xmm0, eax
	vcmpless xmm1, xmm0, dword ptr [rip + int_240764]
	vmovss xmm2, dword ptr [rip + int_240460]
	vxorps xmm3, xmm3, xmm3
	vblendvps xmm1, xmm2, xmm0, xmm1
	vcmpltss xmm0, xmm3, xmm0
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm0
	push 3
	pop rbx
	xor r13d, r13d
	xor r14d, r14d
	xor r15d, r15d
.L7895a:
	cmp r14, 5200
	je .L78d17
	mov rdi, qword ptr [rip + bodyguard_handle_list]
	add rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .L78b36
	cmp qword ptr [rbp - 104], 0
	mov r12, rax
	je .L789a4
	mov eax, dword ptr [r12 + 156]
	mov rcx, qword ptr [rbp - 104]
	and eax, 131071
	cmp byte ptr [rcx + rax], 5
	jae .L78b36
.L789a4:
	vxorps xmm0, xmm0, xmm0
	mov rdi, r12
	lea rsi, [rbp - 336]
	vmovups ymmword ptr [rbp - 992], ymm0
	vmovups ymmword ptr [rbp - 1024], ymm0
	vmovups ymmword ptr [rbp - 560], ymm0
	vzeroupper
	call get_entity_coords_2d
	mov rdx, qword ptr [rip + bodyguard_handle_list]
	vmovss xmm3, dword ptr [r12 + 120]
	mov rax, qword ptr [rip + long_2eea90]
	mov ecx, dword ptr [rdx + r14 + 96]
	test ecx, ecx
	je .L78b56
	cmp byte ptr [rax + r13 + 24], 0
	jne .L78cfc
	vmovss xmm0, dword ptr [rax + r13]
	vmovsd xmm4, qword ptr [rbp - 336]
	vucomiss xmm4, xmm0
	jne .L78a2d
	jp .L78a2d
	vmovss xmm1, dword ptr [rax + r13 + 4]
	vmovshdup xmm2, xmm4
	vucomiss xmm2, xmm1
	jne .L78a2d
	jnp .L78d0c
.L78a2d:
	mov rax, qword ptr [rdx + r14]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	lea rsi, [rbp - 176]
	lea rcx, [rbp - 272]
	vmovaps xmmword ptr [rbp - 64], xmm3
	vmovaps xmmword ptr [rbp - 80], xmm4
	mov qword ptr [rbp - 176], rax
	mov rax, qword ptr [rdx + r14 + 8]
	mov edx, ebx
	vmovups ymmword ptr [rbp - 272], ymm0
	mov qword ptr [rbp - 168], rax
	and qword ptr [rbp - 160], 0
	vzeroupper
	call call_native_guarded
	vmovaps xmm1, xmmword ptr [rbp - 80]
	mov rax, qword ptr [rip + long_2eea90]
	vmovsd xmm0, qword ptr [rbp - 272]
	vmovlps qword ptr [rax + r13], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vmovss dword ptr [rax + r13 + 8], xmm1
	vmovsd qword ptr [rax + r13 + 12], xmm0
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + r13 + 20], ecx
	mov rcx, qword ptr [rip + bodyguard_handle_list]
	vmovsd xmm0, qword ptr [rax + r13]
	mov ecx, dword ptr [rcx + r14 + 96]
.L78ac9:
	mov edx, dword ptr [rip + menu_frame_counter]
	sub edx, dword ptr [rax + r13 + 20]
	mov ecx, ecx
	vmovss xmm2, dword ptr [rip + int_240138]
	mov edi, NATIVE_SET_BLIP_COORDS
	lea rsi, [rbp - 1024]
	mov qword ptr [rbp - 1024], rcx
	lea rcx, [rbp - 560]
	vmovsd xmm3, qword ptr [rax + r13 + 12]
	vcvtsi2ss xmm1, xmm15, rdx
	vmulss xmm1, xmm1, dword ptr [rbp - 128]
	mov edx, ebx
	vminss xmm1, xmm2, xmm1
	vbroadcastss xmm1, xmm1
	vfmadd213ps xmm1, xmm3, xmm0
	vmovss xmm0, dword ptr [rax + r13 + 8]
	vmovlhps xmm0, xmm1, xmm0
	vmovups xmmword ptr [rbp - 1016], xmm0
	call call_native_guarded
	jmp .L78cfc
.L78b36:
	mov rax, qword ptr [rip + bodyguard_handle_list]
	cmp dword ptr [rax + r14 + 96], 0
	je .L78cfc
	mov edi, r15d
	call release_guard_blip
	jmp .L78cfc
.L78b56:
	mov byte ptr [rax + r13 + 24], 0
	vmovaps xmmword ptr [rbp - 64], xmm3
	cmp byte ptr [rip + peds_byte_2eea98], 0
	jne .L78c2e
	mov ecx, 4205537449
	mov edi, NATIVE_BLIP_ADD_FOR_ENTITY
	lea rsi, [rbp - 1024]
	mov qword ptr [rbp - 1024], rcx
	mov rax, qword ptr [rdx + r14]
	mov qword ptr [rbp - 1016], rax
	mov rax, qword ptr [rdx + r14 + 8]
	mov qword ptr [rbp - 1008], rax
	mov qword ptr [rbp - 1000], rcx
	push 8
	pop rdx
	lea rcx, [rbp - 560]
	call call_native_guarded
	mov rax, qword ptr [rbp - 560]
	mov rcx, qword ptr [rip + bodyguard_handle_list]
	mov dword ptr [rcx + r14 + 96], eax
	test rax, rax
	mov rcx, qword ptr [rip + long_2eea90]
	setne byte ptr [rcx + r13 + 24]
	test eax, eax
	jne .L78be1
	mov byte ptr [rip + peds_byte_2eea98], 1
.L78be1:
	mov edx, eax
	lea rdi, [rip + aGuardDEntityBl]
	mov rsi, r15
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + bodyguard_handle_list]
	vmovaps xmm3, xmmword ptr [rbp - 64]
	mov eax, dword ptr [rax + r14 + 96]
	test rax, rax
	je .L78c2e
	vmovsd xmm0, qword ptr [rbp - 336]
	mov qword ptr [rbp - 272], rax
	mov qword ptr [rbp - 264], 524617372
	vmovaps xmmword ptr [rbp - 80], xmm0
	jmp .L78cb8
.L78c2e:
	vmovsd xmm0, qword ptr [rbp - 336]
	mov eax, 4205537449
	mov edi, NATIVE_BLIP_ADD_FOR_COORDS
	lea rsi, [rbp - 1024]
	mov edx, ebx
	lea rcx, [rbp - 560]
	mov qword ptr [rbp - 1024], rax
	vmovaps xmmword ptr [rbp - 80], xmm0
	vinsertps xmm0, xmm0, xmm3, 40
	vmovups xmmword ptr [rbp - 1016], xmm0
	call call_native_guarded
	mov rax, qword ptr [rbp - 560]
	mov rcx, qword ptr [rip + bodyguard_handle_list]
	lea rdi, [rip + aGuardDCoordsBl]
	mov rsi, r15
	mov edx, eax
	mov dword ptr [rcx + r14 + 96], eax
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov eax, dword ptr [rax + r14 + 96]
	mov qword ptr [rbp - 272], rax
	mov qword ptr [rbp - 264], 524617372
	test rax, rax
	je .L78cd3
.L78cb8:
	mov edi, NATIVE_BLIP_SET_TEXT_BY_HASH
	lea rsi, [rbp - 272]
	push 2
	pop rdx
	lea rcx, [rbp - 560]
	call call_native_guarded
.L78cd3:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	mov rax, qword ptr [rip + long_2eea90]
	vmovlps qword ptr [rax + r13], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovss dword ptr [rax + r13 + 8], xmm0
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + r13 + 20], ecx
.L78cfc:
	inc r15
	add r14, 104
	add r13, 28
	jmp .L7895a
.L78d0c:
	vinsertps xmm0, xmm0, xmm1, 16
	jmp .L78ac9
.L78d17:
	mov edx, dword ptr [rbp - 480]
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 240]
	call possess_ped
.L78d2d:
	add rsp, 1048
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L78d3f:
	movsxd rdx, r12d
	lea rdi, [rip + aGuardsAttackXB]
	mov rsi, rbx
	xor eax, eax
	mov qword ptr [rip + guard_spawned_ped], rbx
	mov qword ptr [rip + data_2eea28], r14
	call write_log_line
	mov al, 1
	mov dword ptr [rbp - 292], eax
	jmp .L76cdd
.L78d6e:
	cmp r14d, 1862763509
	je .L76c04
	cmp r14d, 2756243228
	je .L76c04
	jmp .L76c33
.L78d8d:
	lea rdi, [rip + aAnimalAttackNo]
	jmp .L75707
.L78d99:
	lea rdi, [rip + peds_block_2eea40]
	mov rsi, rbx
	call are_handles_equal
	test eax, eax
	jne .L78dc0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 244], ymm0
	vmovups ymmword ptr [rbx + 226], ymm0
.L78dc0:
	mov rax, qword ptr [rip + peds_block_2eea40]
	mov qword ptr [rbx], rax
	mov rax, qword ptr [rip + peds_data_2eea48]
	mov qword ptr [rbx + 8], rax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rbx + 16], eax
	mov byte ptr [rbx + 224], 1
	jmp .L768ad
	.size update_ped_model_actions, . - update_ped_model_actions
.endif

// Runs area actions on nearby targets such as zombie cleanup, fire and chaos.
.ifndef FROM_C_update_world_chaos_options
	.section .text.update_world_chaos_options,"ax",@progbits
	.globl update_world_chaos_options
	.type update_world_chaos_options,@function
update_world_chaos_options:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1496
	mov eax, dword ptr [rip + chaos_option_request]
	cmp eax, 17
	jne .L7c19d
	mov dword ptr [rip + chaos_option_request], 0
	call reset_zombie_counters
	inc dword ptr [rip + option_change_revision]
.L7c19d:
	mov eax, dword ptr [rip + chaos_option_request]
	cmp eax, 18
	jne .L7c1bd
	mov dword ptr [rip + chaos_option_request], 0
	call reset_zombie_settings
	inc dword ptr [rip + option_change_revision]
.L7c1bd:
	mov eax, dword ptr [rip + chaos_option_request]
	cmp eax, 19
	jne .L7c1dd
	mov dword ptr [rip + chaos_option_request], 0
	call clear_zombie_switches
	inc dword ptr [rip + option_change_revision]
.L7c1dd:
	lea r14, [rbp - 80]
	lea rdi, [rbp - 432]
	mov rsi, r14
	call get_player_position
	vmovss xmm0, dword ptr [r14 + 8]
	mov ebx, eax
	vmovss dword ptr [rbp - 48], xmm0
	test eax, eax
	jne .L7c209
	vmovss xmm0, dword ptr [rip + int_23ffc8]
.L7c209:
	vmovss dword ptr [rip + int_2ef05c], xmm0
	call update_timecycle_and_clouds
	cmp dword ptr [rip + peds_int_2ef098], 0
	je .L7c2bf
	mov eax, dword ptr [rip + chaos_next_run_at]
	test eax, eax
	je .L7c23b
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, eax
	js .L7c35c
.L7c23b:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov edx, dword ptr [rip + peds_int_2cb194]
	mov ecx, 150
	cmp edx, 5
	jl .L7c258
	imul ecx, dword ptr [rip + peds_int_2cb194], 30
.L7c258:
	add ecx, eax
	mov rax, qword ptr [rip + chaos_shared_block]
	mov dword ptr [rip + chaos_next_run_at], ecx
	test rax, rax
	je .L7c27a
	mov dword ptr [rax], 0
	and qword ptr [rip + chaos_shared_block], 0
.L7c27a:
	push 12
	pop rdi
	call get_random_below_1049e0
	mov ecx, eax
	lea r13, [rip + peds_pointer_224ea0]
	imul rcx, rcx, 24
	add r13, rcx
	cmp eax, 11
	jne .L7c2fc
	push 14
	pop rdi
	call get_random_below_1049e0
	mov eax, eax
	lea rcx, [rip + pointer_224fc0]
	shl rax, 4
	mov eax, dword ptr [rax + rcx + 8]
	mov dword ptr [rip + chaos_weapon_choice], eax
	mov byte ptr [rip + peds_byte_2ef08c], 1
	jmp .L7c312
.L7c2bf:
	mov rax, qword ptr [rip + chaos_shared_block]
	test rax, rax
	je .L7c2d9
	mov dword ptr [rax], 0
	and qword ptr [rip + chaos_shared_block], 0
.L7c2d9:
	cmp byte ptr [rip + peds_byte_2ef08c], 1
	jne .L7c2f3
	mov dword ptr [rip + chaos_weapon_choice], 1
	mov byte ptr [rip + peds_byte_2ef08c], 0
.L7c2f3:
	and dword ptr [rip + chaos_next_run_at], 0
	jmp .L7c35c
.L7c2fc:
	mov rax, qword ptr [r13]
	cmp dword ptr [rax], 0
	jne .L7c35c
	mov ecx, dword ptr [r13 + 8]
	mov qword ptr [rip + chaos_shared_block], rax
	mov dword ptr [rax], ecx
.L7c312:
	lea rdi, [rip + aChaos]
	call translate_text
	lea r14, [rip + peds_data_2ef0a0]
	lea r15, [rip + chaos_status_text]
	mov rdx, rax
	mov rdi, r14
	mov rsi, r15
	call copy_utf8_string
	mov rdi, qword ptr [r13 + 16]
	mov r12, rax
	call translate_text
	mov rdi, r12
	mov rsi, r15
	mov rdx, rax
	call copy_utf8_string
	mov rdi, r14
	call set_game_text_translated
.L7c35c:
	mov ecx, dword ptr [rip + zombie_count_setting]
	mov eax, 200
	cmp ecx, 200
	jg .L7c375
	mov eax, dword ptr [rip + zombie_count_setting]
.L7c375:
	mov dword ptr [rip + peds_int_2cb170], eax
	mov eax, dword ptr [rip + chaos_option_request]
	test ebx, ebx
	je .L80347
	cmp eax, 4
	je .L7c429
	cmp eax, 3
	jne .L7c4ae
	xor eax, eax
	xor ecx, ecx
	mov dword ptr [rip + chaos_option_request], eax
	cmp dword ptr [rip + peds_int_2cb174], eax
	setne cl
	xor edx, edx
	cmp dword ptr [rip + peds_int_2cb178], eax
	setne dl
	lea ecx, [rcx + 2*rdx]
	xor edx, edx
	cmp dword ptr [rip + peds_int_2ef060], eax
	setne dl
	lea ecx, [rcx + 4*rdx]
	xor edx, edx
	cmp dword ptr [rip + peds_int_2ef064], eax
	setne dl
	and dword ptr [rip + int_2df840], 0
	shl edx, 3
	or edx, ecx
	mov dword ptr [rip + chaos_option_mask], edx
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + peds_int_2cb17c]
	mov byte ptr [rip + byte_2df844], 0
	vmovss dword ptr [rip + chaos_option_radius], xmm0
	push 60
	pop rcx
	cmove ecx, eax
	mov dword ptr [rip + chaos_option_wait_frames], ecx
	jne .L7c5bc
	lea rdi, [rip + aNothingSelecte]
.L7c417:
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L7c5bc
.L7c429:
	mov dword ptr [rip + chaos_option_request], 0
	cmp dword ptr [rip + teleport_state], 0
	je .L7c458
	and dword ptr [rip + teleport_state], 0
	lea rcx, [rbp - 1536]
	mov edi, NATIVE_CLEAR_FOCUS
	xor esi, esi
	xor edx, edx
	call call_native_guarded
.L7c458:
	lea rbx, [rbp - 416]
	lea rdi, [rbp - 432]
	mov rsi, rbx
	call get_vehicle_or_self_entity
	vcvtsi2ss xmm2, xmm15, dword ptr [rip + peds_int_2cb180]
	vmovss xmm3, dword ptr [rbp - 48]
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 76]
	mov rdi, rbx
	vaddss xmm3, xmm3, dword ptr [rip + int_2400c4]
	vmaxss xmm2, xmm2, xmm3
	vmovss xmm3, dword ptr [rip + int_2408bc]
	call set_entity_position
.L7c4a1:
	push 3
	pop rdi
	call play_ui_sound
	jmp .L7c5bc
.L7c4ae:
	lea ecx, [rax - 15]
	cmp ecx, -10
	mov ecx, dword ptr [rip + chaos_ped_behaviour_mode]
	setb dl
	test ecx, ecx
	setne sil
	or sil, dl
	je .L7c553
	mov edx, eax
	xor edx, 15
	or edx, ecx
	je .L7c586
	cmp eax, 16
	jne .L7c5bc
	mov dword ptr [rip + chaos_option_request], 0
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 320]
	and dword ptr [rbp - 224], 0
	vmovups ymmword ptr [rbp - 416], ymm0
	vzeroupper
	call get_waypoint_position
	test eax, eax
	je .L805f8
	vmovsd xmm3, qword ptr [rbp - 320]
	vmovss xmm4, dword ptr [rip + int_23fe14]
	vsubss xmm0, xmm3, dword ptr [rbp - 80]
	vmovshdup xmm2, xmm3
	vsubss xmm1, xmm2, dword ptr [rbp - 76]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm4, xmm1
	jbe .L80617
	lea rbx, [rip + aTheWaypointIsT]
	jmp .L805ff
.L7c553:
	xor ecx, ecx
	add eax, -4
	mov dword ptr [rip + chaos_option_request], ecx
	mov dword ptr [rip + chaos_ped_behaviour_mode], eax
	mov byte ptr [rip + peds_byte_2e31d0], cl
	mov byte ptr [rip + peds_byte_2e31c8], cl
	mov byte ptr [rip + peds_byte_2e31c4], cl
	and dword ptr [rip + peds_int_2e31bc], 0
	and dword ptr [rip + peds_int_2e31c0], 0
	jmp .L7c5bc
.L7c586:
	xor eax, eax
	mov dword ptr [rip + chaos_option_request], eax
	mov dword ptr [rip + chaos_ped_behaviour_mode], 7
	mov byte ptr [rip + peds_byte_2e31c4], 1
	mov dword ptr [rip + peds_int_2e31c0], 1
	mov byte ptr [rip + peds_byte_2e31c8], al
	mov byte ptr [rip + peds_byte_2e31d0], al
	and dword ptr [rip + peds_int_2e31bc], 0
.L7c5bc:
	movsxd r14, dword ptr [rip + chaos_status_text]
	test r14, r14
	je .L7c78a
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rip + chaos_wait_until]
	js .L7c78a
	cmp r14d, 7
	jl .L7c5f0
	and dword ptr [rip + chaos_status_text], 0
	jmp .L7c78a
.L7c5f0:
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + chaos_loop_index]
	lea rax, [r14 - 1]
	lea rdx, [rip + peds_data_279f20]
	vmovss xmm2, dword ptr [rip + int_240700]
	imul rcx, rax, 12
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc04]
	mov ebx, dword ptr [rcx + rdx + 4]
	lea r15, [rdx + rcx]
	vcvtsi2ss xmm1, xmm15, ebx
	vdivss xmm1, xmm0, xmm1
	vcvtsi2ss xmm0, xmm15, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x4c,0x43,0x1c,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x8d,0x46,0x1c,0x00
.endif
	vmovss xmm1, dword ptr [rip + peds_int_23fc1c]
.L7c63c:
	vucomiss xmm0, xmm1
	jbe .L7c648
	vaddss xmm0, xmm0, xmm2
	jmp .L7c63c
.L7c648:
	vaddss xmm1, xmm0, dword ptr [rip + int_23fca8]
	vaddss xmm2, xmm1, dword ptr [rip + int_23fc04]
	vcmpltss xmm3, xmm1, dword ptr [rip + peds_int_23fefc]
	vblendvps xmm1, xmm1, xmm2, xmm3
	vmovss xmm3, dword ptr [rip + chaos_saved_choice]
	vmovss xmm2, dword ptr [r15]
	vmovaps xmmword ptr [rbp - 144], xmm1
	vmovss dword ptr [rbp - 112], xmm3
	vmovss dword ptr [rbp - 64], xmm2
	call cos_approx
	vmovss xmm1, dword ptr [rbp - 112]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 64]
	vmovss dword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rip + peds_int_2ef0dc]
	vmovss dword ptr [rbp - 176], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 144]
	call cos_approx
	vmovss xmm1, dword ptr [rbp - 176]
	and dword ptr [rbp - 1524], 0
	and qword ptr [rbp - 1512], 0
	and qword ptr [rbp - 1488], 0
	add r14d, -5
	xor eax, eax
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 64]
	cmp r14d, 2
	jb .L7c6ef
	vxorps xmm1, xmm1, xmm1
	jmp .L7c6f7
.L7c6ef:
	vmovss xmm1, dword ptr [rip + int_240138]
.L7c6f7:
	vaddss xmm1, xmm1, dword ptr [rip + peds_int_2ef0e0]
	vmovss xmm2, dword ptr [rbp - 112]
	movsxd rcx, dword ptr [r15 + 8]
	lea rsi, [rbp - 1536]
	vmovss dword ptr [rsi], xmm2
	vmovss dword ptr [rsi + 4], xmm0
	vmovss dword ptr [rsi + 8], xmm1
	mov qword ptr [rsi + 16], rcx
	mov ecx, 1084227584
	cmovb rcx, rax
	mov eax, 1053609165
	mov qword ptr [rsi + 32], rcx
	mov ecx, 1073741824
	mov qword ptr [rsi + 40], 1
	cmovb rcx, rax
	mov qword ptr [rsi + 56], rcx
	push 8
	pop rdx
	lea rcx, [rbp - 416]
	mov edi, NATIVE_ADD_EXPLOSION_WITH_USER_VFX
	call call_native_guarded
	mov eax, dword ptr [rip + chaos_loop_index]
	inc eax
	mov dword ptr [rip + chaos_loop_index], eax
	cmp eax, ebx
	jl .L7c78a
	and dword ptr [rip + chaos_loop_index], 0
	inc dword ptr [rip + chaos_status_text]
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 8
	mov dword ptr [rip + chaos_wait_until], eax
.L7c78a:
	cmp byte ptr [rip + peds_byte_2e31c8], 1
	jne .L7c79c
	cmp dword ptr [rip + peds_int_2ef06c], 0
	je .L7c80e
.L7c79c:
	cmp dword ptr [rip + peds_int_2ef06c], 0
	je .L7c82a
	cmp dword ptr [rip + chaos_ped_behaviour_mode], 0
	jne .L7c82a
	cmp dword ptr [rip + chaos_option_request], 0
	jne .L7c82a
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .L7c82a
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + peds_int_2ef068]
	cmp eax, 91
	jb .L7c82a
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rcx, [rip + peds_byte_2e31d0]
	mov dl, 1
	mov dword ptr [rip + chaos_ped_behaviour_mode], 7
	mov byte ptr [rip + peds_byte_2e31c4], 1
	mov dword ptr [rip + peds_int_2e31c0], 1
	mov dword ptr [rip + peds_int_2ef068], eax
	lea rax, [rip + peds_int_2e31bc]
	jmp .L7c81e
.L7c80e:
	lea rax, [rip + chaos_ped_behaviour_mode]
	lea rcx, [rip + peds_byte_2e31c4]
	xor edx, edx
.L7c81e:
	and dword ptr [rax], 0
	mov byte ptr [rip + peds_byte_2e31c8], dl
	mov byte ptr [rcx], 0
.L7c82a:
	cmp dword ptr [rip + int_2df834], 0
	je .L7c932
	and dword ptr [rip + chaos_retry_at], 0
	mov ecx, 300
	xor edx, edx
	mov eax, dword ptr [rip + menu_frame_counter]
	div ecx
	cmp edx, 150
	jne .L7c85a
	call delete_leftover_zombies
.L7c85a:
	cmp byte ptr [rip + peds_byte_2ef0e8], 0
	jne .L7c896
	and dword ptr [rip + int_2df840], 0
	mov al, 1
	mov dword ptr [rip + chaos_option_wait_frames], 60
	mov dword ptr [rip + chaos_option_mask], 2
	mov dword ptr [rip + chaos_option_radius], 1125515264
	mov byte ptr [rip + peds_byte_2ef0e8], al
	mov byte ptr [rip + byte_2df844], al
.L7c896:
	push 30
	pop r14
	push 4
	pop rdi
	call take_button_press
	test eax, eax
	jne .L7c8e8
	lea rbx, [rbp - 1536]
	mov r12d, r14d
	and qword ptr [rbx], 0
	push 1
	pop r14
	lea r15, [rbp - 224]
	mov edi, NATIVE_SET_PED_DENSITY_MULTIPLIER_THIS_FRAME
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r15
	call call_native_guarded
	mov edx, r14d
	mov edi, NATIVE_SET_SCENARIO_PED_DENSITY_MULTIPLIER_THIS_FRAME
	mov rsi, rbx
	mov rcx, r15
	mov r14d, r12d
	call call_native_guarded
.L7c8e8:
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	mov rbx, rax
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	mov dword ptr [rbp - 144], r14d
	div r14d
	test edx, edx
	je .L7c9db
.L7c90f:
	cmp dword ptr [rip + peds_int_2cb198], 0
	jle .L7cb83
	mov eax, dword ptr [rip + peds_int_2cb198]
	cmp eax, 48
	jle .L7cb89
	push 48
	jmp .L7cb85
.L7c932:
	cmp byte ptr [rip + peds_byte_2ef0e8], 1
	jne .L7cc6f
	push 40
	pop r14
	lea rbx, [rbp - 1536]
	xor r15d, r15d
.L7c94d:
	mov rax, qword ptr [rip + zombie_mode_state]
	movsxd rcx, dword ptr [rax + 12]
	cmp r15, rcx
	jge .L7cc77
	mov rcx, qword ptr [rax + r14]
	mov rdi, rbx
	mov qword ptr [rbp - 1536], rcx
	mov rax, qword ptr [rax + r14 + 8]
	mov qword ptr [rbp - 1528], rax
	call get_entity_from_handle
	mov rdi, rbx
	mov r12, rax
	call delete_entity_by_handle
	push -1
	pop r13
	test r12, r12
	je .L7c99f
	mov rdi, r12
	call has_entity_component_bit
	mov r13d, eax
.L7c99f:
	mov rdi, qword ptr [rip + zombie_mode_state]
	add rdi, r14
	call get_entity_from_handle
	xor r8d, r8d
	test rax, rax
	lea rdi, [rip + aZombieDXDelete]
	mov esi, r15d
	mov rdx, r12
	mov ecx, r13d
	sete r8b
	xor eax, eax
	call write_log_line
	inc r15
	add r14, 16
	jmp .L7c94d
.L7c9db:
	mov rax, qword ptr [rip + zombie_mode_state]
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rbp - 76]
	vmovaps xmm1, xmmword ptr [rbp - 432]
	mov r14d, dword ptr [rax + 12]
	vmovss dword ptr [rbp - 64], xmm0
	vmovss dword ptr [rbp - 112], xmm2
	vmovaps xmmword ptr [rbp - 176], xmm1
.L7ca0a:
	test r14d, r14d
	jle .L7c90f
	dec r14
	mov rax, qword ptr [rip + zombie_mode_state]
	mov r15d, r14d
	mov r12, r15
	shl r12, 4
	lea rdi, [rax + r12 + 40]
	call get_entity_from_handle
	test rax, rax
	je .L7cac9
	mov rdi, rax
	lea rsi, [rbp - 320]
	mov r13, rax
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbp - 320]
	vmovss xmm1, dword ptr [rbp - 316]
	test rbx, rbx
	je .L7ca9a
	mov eax, dword ptr [r13 + 156]
	and eax, 131071
	mov al, byte ptr [rbx + rax]
	add al, -5
	cmp al, 1
	ja .L7ca9a
	mov rax, qword ptr [rip + zombie_mode_state]
	mov cl, 1
	cmp dword ptr [rax + 4*r15 + 808], 0
	jne .L7ca9c
	mov edx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 4*r15 + 808], edx
	jmp .L7ca9c
.L7ca9a:
	xor ecx, ecx
.L7ca9c:
	vsubss xmm1, xmm1, dword ptr [rbp - 112]
	vsubss xmm0, xmm0, dword ptr [rbp - 64]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_2407f4]
	jbe .L7cad8
.L7cab9:
	mov edi, r14d
	push 1
	pop rsi
	call remove_zombie_from_list
	jmp .L7ca0a
.L7cac9:
	mov edi, r14d
	xor esi, esi
	call remove_zombie_from_list
	jmp .L7ca0a
.L7cad8:
	mov eax, dword ptr [rip + menu_frame_counter]
	test cl, cl
	je .L7cafe
	mov rcx, qword ptr [rip + zombie_mode_state]
	sub eax, dword ptr [rcx + 4*r15 + 808]
	cmp eax, 601
	jb .L7ca0a
	jmp .L7cab9
.L7cafe:
	xor edx, edx
	push 120
	pop rcx
	div ecx
	test edx, edx
	jne .L7ca0a
	call has_free_task_slots
	test eax, eax
	je .L7ca0a
	mov rax, qword ptr [rip + zombie_mode_state]
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovaps ymm1, ymmword ptr [rip + block_245120]
	lea rdi, [rax + r12 + 40]
	mov rax, qword ptr [rdi]
	mov qword ptr [rbp - 416], rax
	mov rax, qword ptr [rdi + 8]
	mov qword ptr [rbp - 408], rax
	vmovaps xmmword ptr [rbp - 400], xmm0
	vmovups ymmword ptr [rbp - 384], ymm1
	vzeroupper
	call apply_zombie_ped_settings
	mov edi, NATIVE_TASK_COMBAT_PED
	lea rsi, [rbp - 416]
	push 8
	pop rdx
	lea rcx, [rbp - 224]
	call call_native_guarded
	jmp .L7ca0a
.L7cb83:
	push 1
.L7cb85:
	pop r15
	jmp .L7cb90
.L7cb89:
	mov r15d, dword ptr [rip + peds_int_2cb198]
.L7cb90:
	cmp dword ptr [rip + peds_int_2ef0f0], 0
	js .L7cbb1
	mov eax, dword ptr [rip + peds_int_2ef0f0]
	cmp eax, 2
	jle .L7cbb6
	push 2
	pop r14
	mov dword ptr [rbp - 144], r14d
	jmp .L7cbdc
.L7cbb1:
	xor r14d, r14d
	jmp .L7cbdc
.L7cbb6:
	mov r14d, dword ptr [rip + peds_int_2ef0f0]
	xor eax, eax
	cmp r14d, 1
	sete al
	test r14d, r14d
	lea eax, [8*rax + 2]
	push 30
	pop rcx
	cmovne ecx, eax
	mov dword ptr [rbp - 144], ecx
.L7cbdc:
	mov rax, qword ptr [rip + zombie_mode_state]
	mov ecx, dword ptr [rax]
	cmp ecx, 3
	je .L7cd10
	movsxd rdx, dword ptr [rax + 4]
	lea rsi, [rip + peds_data_279f70]
	mov rbx, qword ptr [rsi + 8*rdx]
	cmp ecx, 1
	je .L7cccd
	test ecx, ecx
	jne .L7cd65
	cmp dword ptr [rax + 12], r15d
	jge .L7d354
	mov eax, dword ptr [rip + menu_frame_counter]
	mov ecx, dword ptr [rbp - 144]
	xor edx, edx
	div ecx
	shr ecx
	cmp edx, ecx
	jne .L7d354
	lea rsi, [rbp - 1536]
	mov qword ptr [rsi], rbx
	and qword ptr [rsi + 8], 0
	push 2
	pop rdx
	lea rcx, [rbp - 224]
	mov edi, NATIVE_REQUEST_MODEL
	call call_native_guarded
	mov rax, qword ptr [rip + zombie_mode_state]
	mov dword ptr [rax], 1
	and dword ptr [rax + 16], 0
	and dword ptr [rax + 8], 0
	jmp .L7d354
.L7cc6f:
	mov eax, dword ptr [rip + chaos_retry_at]
	jmp .L7cc96
.L7cc77:
	and dword ptr [rax + 12], 0
	call advance_zombie_update_phase
	mov byte ptr [rip + peds_byte_2ef0e8], 0
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 15
	mov dword ptr [rip + chaos_retry_at], eax
.L7cc96:
	test eax, eax
	je .L7d354
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, eax
	js .L7d354
	call delete_leftover_zombies
	mov esi, eax
	lea rdi, [rip + aZombieSweepDRe]
	xor eax, eax
	call write_log_line
	and dword ptr [rip + chaos_retry_at], 0
	jmp .L7d354
.L7cccd:
	mov edi, NATIVE_HAS_MODEL_LOADED
	mov rsi, rbx
	call call_native_one_argument
	mov r14, qword ptr [rip + zombie_mode_state]
	test eax, eax
	je .L7d282
	mov eax, dword ptr [r14 + 4]
	test eax, eax
	je .L7d29c
	xor r15d, r15d
	cmp eax, 1
	jne .L7d2b1
	push 10
	pop rdi
	lea r15, [rip + peds_data_279fe0]
	jmp .L7d2a6
.L7cd10:
	mov rcx, qword ptr [rax + 24]
	lea rsi, [rbp - 1536]
	mov qword ptr [rsi], rcx
	mov eax, dword ptr [rax + 32]
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	lea rbx, [rbp - 224]
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	mov rcx, rbx
	call call_native_guarded
	test byte ptr [rbx], 1
	mov rax, qword ptr [rip + zombie_mode_state]
	jne .L7d233
	mov ecx, dword ptr [rax + 16]
	inc ecx
	mov dword ptr [rax + 16], ecx
	cmp ecx, 301
	jae .L7d34f
	jmp .L7d354
.L7cd65:
	push 6
	pop rax
	shlx eax, eax, r14d
	mov edi, GAME_E0DBCB0
	mov dword ptr [rbp - 120], eax
	call read_game_global_pointer
	mov rdi, rbx
	mov qword ptr [rbp - 112], rax
	call find_item_table_index
	mov dword ptr [rbp - 64], eax
	cmp r14d, -1
	push -2
	pop rax
	vmovss xmm0, dword ptr [rbp - 48]
	cmovge eax, r14d
	xor edx, edx
	lea r13, [rbp - 416]
	lea r12, [rbp - 320]
	vaddss xmm0, xmm0, dword ptr [rip + int_24014c]
	add eax, 2
	mov dword ptr [rbp - 88], eax
	vmovss dword ptr [rbp - 184], xmm0
	push 4
	pop r14
	mov dword ptr [rbp - 152], r15d
.L7cdca:
	cmp edx, dword ptr [rbp - 88]
	je .L7d245
	mov rax, qword ptr [rip + zombie_mode_state]
	cmp dword ptr [rax + 12], r15d
	jge .L7d245
	mov ecx, dword ptr [rbp - 120]
	cmp dword ptr [rax + 8], ecx
	jge .L7d245
	cmp qword ptr [rbp - 112], 0
	je .L7d245
	cmp dword ptr [rbp - 64], 0
	je .L7d245
	mov edi, 201
	mov qword ptr [rbp - 176], rdx
	call get_random_below_1049e0
	mov edi, 201
	mov ebx, eax
	call get_random_below_1049e0
	mov r15d, eax
	push 16
	pop rdi
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm3, dword ptr [rip + int_23fd10]
	and dword ptr [rbp - 512], 0
	vmovss xmm4, dword ptr [rip + int_23fd10]
	lea rdi, [rbp - 512]
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, dword ptr [rip + int_2402c8]
	mov eax, r15d
	vcvtsi2ss xmm1, xmm15, rax
	mov eax, ebx
	vcvtsi2ss xmm2, xmm15, rax
	vinsertps xmm1, xmm2, xmm1, 16
	vbroadcastss xmm2, dword ptr [rip + int_24057c]
	vaddps xmm1, xmm1, xmm2
	vmulps xmm2, xmm1, xmm1
	vmovshdup xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm1
	vsqrtss xmm2, xmm2, xmm2
	vbroadcastss xmm0, xmm0
	vucomiss xmm3, xmm2
	vmaxss xmm2, xmm3, xmm2
	seta al
	vmovd xmm3, eax
	vpbroadcastb xmm3, xmm3
	vpslld xmm3, xmm3, 31
	vblendvps xmm1, xmm1, xmm4, xmm3
	vmovsd xmm3, qword ptr [rbp - 80]
	vmulps xmm0, xmm0, xmm1
	vbroadcastss xmm1, xmm2
	vmovss xmm2, dword ptr [rbp - 184]
	vdivps xmm0, xmm0, xmm1
	vaddps xmm0, xmm3, xmm0
	vmovshdup xmm1, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm0
	call get_ground_height_at
	cmp eax, 2
	jne .L7d23e
	vmovaps xmm0, xmmword ptr [rbp - 144]
	mov rcx, qword ptr [rip + zombie_mode_state]
	mov edi, dword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 112]
	lea rsi, [rbp - 464]
	add rcx, 24
	vmovlps qword ptr [rbp - 464], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vaddss xmm0, xmm0, dword ptr [rbp - 512]
	vmovss dword ptr [rbp - 456], xmm0
	call create_explosion
	test rax, rax
	je .L7d23e
	mov rcx, qword ptr [rip + zombie_mode_state]
	mov rdi, rax
	movsxd rdx, dword ptr [rcx + 12]
	shl rdx, 4
	lea rbx, [rcx + rdx + 40]
	mov rsi, rbx
	call get_entity_script_handle
	mov rax, qword ptr [rip + zombie_mode_state]
	mov edi, NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH
	mov rsi, r13
	movsxd rcx, dword ptr [rax + 12]
	lea edx, [rcx + 1]
	mov dword ptr [rax + 12], edx
	and dword ptr [rax + 4*rcx + 808], 0
	inc dword ptr [rax + 8]
	mov rdx, qword ptr [rbx]
	mov r15d, dword ptr [rax + 4]
	mov qword ptr [rbp - 416], rdx
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbp - 408], rax
	mov qword ptr [rbp - 400], 15908834
	and qword ptr [rbp - 392], 0
	push 3
	pop rdx
	mov rcx, r12
	call call_native_guarded
	mov eax, 1241501659
	cmp r15d, 2
	je .L7cfd4
	mov eax, dword ptr [rip + peds_int_2ef110]
	mov ecx, 1241501659
	cmp eax, 2
	mov eax, 3034486046
	cmove rax, rcx
.L7cfd4:
	mov qword ptr [rbp - 400], rax
	mov edi, NATIVE_SET_PED_BRAWLING_STYLE
	mov rsi, r13
	push 3
	pop rdx
	mov rcx, r12
	call call_native_guarded
	mov rdi, rbx
	mov qword ptr [rbp - 144], rbx
	call apply_zombie_ped_settings
	xor r15d, r15d
	lea rbx, [rip + peds_data_27a008]
.L7d007:
	cmp r15, 10
	je .L7d053
	lea rdx, [rip + peds_data_27a00f]
	xor ecx, ecx
	cmp r15, 7
	lea rax, [rbx + r15]
	mov edi, NATIVE_SET_PED_COMBAT_ATTRIBUTES
	mov rsi, r13
	lea rdx, [r15 + rdx - 7]
	setb cl
	cmovb rdx, rax
	movzx eax, byte ptr [rdx]
	mov edx, r14d
	mov qword ptr [rbp - 400], rax
	mov qword ptr [rbp - 392], rcx
	mov rcx, r12
	call call_native_guarded
	inc r15
	jmp .L7d007
.L7d053:
	mov qword ptr [rbp - 400], 2
	mov edi, NATIVE_SET_PED_COMBAT_MOVEMENT
	mov rsi, r13
	push 3
	pop rbx
	mov edx, ebx
	mov rcx, r12
	call call_native_guarded
	mov qword ptr [rbp - 400], 8
	and qword ptr [rbp - 392], 0
	mov edi, NATIVE_SET_COMBAT_FLOAT
	mov rsi, r13
	mov edx, r14d
	mov rcx, r12
	call call_native_guarded
	push 1
	pop r15
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov rsi, r13
	mov edx, ebx
	mov rcx, r12
	mov qword ptr [rbp - 400], r15
	call call_native_guarded
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	mov rsi, r13
	mov edx, r14d
	mov rcx, r12
	mov qword ptr [rbp - 400], 169
	mov qword ptr [rbp - 392], r15
	call call_native_guarded
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	mov rsi, r13
	mov edx, r14d
	mov rcx, r12
	mov qword ptr [rbp - 400], 197
	mov qword ptr [rbp - 392], r15
	call call_native_guarded
	cmp dword ptr [rip + peds_int_2ef110], 0
	je .L7d1bf
	mov edi, NATIVE_SET_PED_COMBAT_ABILITY
	mov rsi, r13
	mov edx, ebx
	mov rcx, r12
	mov qword ptr [rbp - 400], 2
	call call_native_guarded
	mov eax, dword ptr [rip + peds_int_2ef110]
	xor ecx, ecx
	mov edi, NATIVE_SET_PED_MIN_MOVE_BLEND_RATIO
	mov rsi, r13
	mov edx, ebx
	cmp eax, 1
	setne cl
	shl ecx, 22
	or rcx, 1073741824
	mov qword ptr [rbp - 400], rcx
	mov rcx, r12
	call call_native_guarded
	mov edx, ebx
	mov edi, NATIVE_SET_PED_MAX_MOVE_BLEND_RATIO
	mov rsi, r13
	mov rcx, r12
	lea rbx, [rip + data_27a012]
	call call_native_guarded
	xor r15d, r15d
.L7d177:
	cmp r15, 9
	je .L7d1bf
	movzx eax, byte ptr [r15 + rbx]
	mov ecx, 1056964608
	mov edi, NATIVE_SET_PED_DAMAGE_TYPE_MODIFIER
	mov rsi, r13
	mov edx, r14d
	mov qword ptr [rbp - 400], rax
	mov eax, dword ptr [rip + peds_int_2ef110]
	cmp eax, 1
	mov eax, 1051260355
	cmove rax, rcx
	mov rcx, r12
	mov qword ptr [rbp - 392], rax
	call call_native_guarded
	inc r15
	jmp .L7d177
.L7d1bf:
	call has_free_task_slots
	test eax, eax
	je .L7d21e
	mov rcx, qword ptr [rbp - 144]
	vmovaps xmm0, xmmword ptr [rbp - 432]
	vmovaps ymm1, ymmword ptr [rip + block_245120]
	mov edi, NATIVE_TASK_COMBAT_PED
	mov rsi, r13
	mov rax, qword ptr [rcx]
	mov qword ptr [rbp - 416], rax
	mov rax, qword ptr [rcx + 8]
	mov qword ptr [rbp - 408], rax
	vmovaps xmmword ptr [rbp - 400], xmm0
	vmovups ymmword ptr [rbp - 384], ymm1
	push 8
	pop rdx
	lea rcx, [rbp - 224]
	vzeroupper
	call call_native_guarded
.L7d21e:
	mov rdx, qword ptr [rbp - 176]
	mov r15d, dword ptr [rbp - 152]
	inc edx
	jmp .L7cdca
.L7d233:
	mov dword ptr [rax], 2
	jmp .L7d354
.L7d23e:
	mov r15d, dword ptr [rbp - 152]
.L7d245:
	mov rax, qword ptr [rip + zombie_mode_state]
	cmp dword ptr [rax + 12], r15d
	jge .L7d34f
	mov ecx, dword ptr [rbp - 120]
	cmp dword ptr [rax + 8], ecx
	jge .L7d34f
	cmp dword ptr [rbp - 64], 0
	je .L7d34f
	mov ecx, dword ptr [rax + 16]
	inc ecx
	mov dword ptr [rax + 16], ecx
	cmp ecx, 121
	jae .L7d34f
	jmp .L7d354
.L7d282:
	mov eax, dword ptr [r14 + 16]
	inc eax
	mov dword ptr [r14 + 16], eax
	cmp eax, 301
	jb .L7d354
	jmp .L7d34f
.L7d29c:
	lea r15, [rip + peds_data_279f90]
	push 17
	pop rdi
.L7d2a6:
	call get_random_below_1049e0
	mov eax, eax
	mov r15d, dword ptr [r15 + 4*rax]
.L7d2b1:
	mov r12d, GAME_CODE_2EC0430
	mov rdi, rbx
	mov esi, r15d
	call r12
	mov qword ptr [r14 + 24], rax
	mov dword ptr [r14 + 32], edx
	mov r14, qword ptr [rip + zombie_mode_state]
	mov eax, dword ptr [r14 + 24]
	test rax, rax
	setne cl
	test r15d, r15d
	sete dl
	or dl, cl
	jne .L7d2fe
	mov rdi, rbx
	xor esi, esi
	call r12
	mov qword ptr [r14 + 24], rax
	mov dword ptr [r14 + 32], edx
	mov r14, qword ptr [rip + zombie_mode_state]
	mov eax, dword ptr [r14 + 24]
.L7d2fe:
	test rax, rax
	je .L7d34f
	vxorps xmm0, xmm0, xmm0
	add r14, 24
	vmovups ymmword ptr [rbp - 416], ymm0
	sub rsp, 64
	lea rdx, [rip + peds_data_2ef100]
	mov eax, GAME_CODE_1D07E80
	mov rdi, r14
	xor esi, esi
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call rax
	add rsp, 64
	mov rax, qword ptr [rip + zombie_mode_state]
	mov dword ptr [rax], 3
	and dword ptr [rax + 16], 0
	jmp .L7d354
.L7d34f:
	call advance_zombie_update_phase
.L7d354:
	mov eax, dword ptr [rip + chaos_option_wait_frames]
	test eax, eax
	je .L7d9cd
	vmovss xmm0, dword ptr [rip + chaos_option_radius]
	lea r12, [rbp - 1536]
	dec eax
	lea r15, [rbp - 416]
	lea r14, [rbp - 320]
	lea rdi, [rbp - 432]
	mov rsi, r12
	mov dword ptr [rip + chaos_option_wait_frames], eax
	vmovss dword ptr [rbp - 112], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [r12 + 16], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r15], ymm0
	vmovups ymmword ptr [r14], ymm0
	vzeroupper
	call get_ped_vehicle
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	mov rcx, r15
	mov qword ptr [rbp - 176], 0
	call call_native_guarded
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, r14
	call call_native_guarded
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov rdi, r12
	mov qword ptr [rbp - 64], rax
	call get_entity_from_handle
	mov rdi, r15
	mov r13, rax
	call get_entity_from_handle
	mov rdi, r14
	mov r15, rax
	call get_entity_from_handle
	mov edi, GAME_DC27180
	mov r14, rax
	call read_game_global_pointer
	mov qword ptr [rbp - 144], r14
	test rax, rax
	je .L7d43a
	mov rsi, qword ptr [rax + 32]
	test rsi, rsi
	push 6
	pop rcx
	je .L7d443
	mov ebx, dword ptr [rax + 12]
	jmp .L7d447
.L7d43a:
	xor esi, esi
	xor ebx, ebx
	push 6
	pop rcx
	jmp .L7d447
.L7d443:
	xor esi, esi
	xor ebx, ebx
.L7d447:
	vmovss xmm0, dword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 76]
	xor r14d, r14d
	mov qword ptr [rbp - 120], rax
	mov qword ptr [rbp - 88], rsi
	vmulss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 184], xmm2
	vmovss dword ptr [rbp - 336], xmm1
	vmovss dword ptr [rbp - 152], xmm0
.L7d47d:
	mov edx, dword ptr [rip + chaos_option_mask]
	test dl, 1
	je .L7d5fb
	cmp r14, rbx
	jae .L7d5fb
	test ecx, ecx
	je .L7d5fb
	mov edx, dword ptr [rsi + 4*r14]
	not edx
	test edx, 131071
	jne .L7d550
	mov r12d, dword ptr [rax + 8]
	imul r12, r14
	add r12, qword ptr [rax]
	cmp byte ptr [r12 + 48], 2
	jne .L7d550
	cmp r12, r13
	je .L7d550
	cmp r12, r15
	je .L7d550
	mov dword ptr [rbp - 112], ecx
	mov rdi, r12
	push 1
	pop rsi
	call is_entity_population_type
	test eax, eax
	je .L7d545
	mov rdi, r12
	call is_entity_owned_by_online
	test eax, eax
	jne .L7d545
	mov rdi, r12
	lea rsi, [rbp - 224]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 220]
	vmovss xmm0, dword ptr [rbp - 224]
	vmovss xmm2, dword ptr [r12 + 120]
	vsubss xmm1, xmm1, dword ptr [rbp - 336]
	vsubss xmm0, xmm0, dword ptr [rbp - 184]
	vsubss xmm2, xmm2, dword ptr [rbp - 48]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm1, dword ptr [rbp - 152]
	jbe .L7d558
.L7d545:
	mov ecx, dword ptr [rbp - 112]
.L7d548:
	mov rax, qword ptr [rbp - 120]
	mov rsi, qword ptr [rbp - 88]
.L7d550:
	inc r14
	jmp .L7d47d
.L7d558:
	mov qword ptr [rbp - 288], r15
	mov qword ptr [rbp - 264], r13
	mov r13b, 1
	xor r15d, r15d
.L7d56c:
	cmp r15d, 15
	ja .L7d5be
	test r13b, 1
	je .L7d5be
	mov rdi, r12
	mov esi, r15d
	call get_vehicle_seat_occupant
	mov r13b, 1
	cmp eax, 131071
	je .L7d5b9
	mov edi, eax
	call get_ped_by_pool_index
	test rax, rax
	je .L7d5b9
	xor r13d, r13d
	cmp rax, qword ptr [rbp - 64]
	je .L7d5b9
	cmp rax, qword ptr [rbp - 144]
	je .L7d5b9
	mov rdi, rax
	push 1
	pop rsi
	call is_entity_population_type
	mov r13d, eax
.L7d5b9:
	inc r15d
	jmp .L7d56c
.L7d5be:
	test r13b, 1
	je .L7d5e5
	mov rdi, r12
	mov eax, GAME_CODE_2CCA6B0
	call rax
	mov rax, qword ptr [rbp - 176]
	mov ecx, dword ptr [rbp - 112]
	dec ecx
	inc eax
	mov qword ptr [rbp - 176], rax
	jmp .L7d5e8
.L7d5e5:
	mov ecx, dword ptr [rbp - 112]
.L7d5e8:
	mov r13, qword ptr [rbp - 264]
	mov r15, qword ptr [rbp - 288]
	jmp .L7d548
.L7d5fb:
	push 6
	pop rax
	mov r14, qword ptr [rbp - 144]
	xor r12d, r12d
	lea rbx, [rbp - 224]
	lea r13, [rbp - 464]
	mov dword ptr [rbp - 112], eax
.L7d619:
	test dl, 6
	je .L7d7f1
	cmp r12d, 599
	ja .L7d7f1
	cmp dword ptr [rbp - 112], 0
	je .L7d7f1
	mov eax, dword ptr [rip + peds_int_2df84c]
	xor edx, edx
	mov esi, 600
	lea ecx, [rax + 1]
	mov dword ptr [rip + peds_int_2df84c], ecx
	div esi
	mov edi, edx
	call get_ped_by_pool_index
	test rax, rax
	mov r15, rax
	sete al
	cmp r15, qword ptr [rbp - 64]
	sete cl
	or cl, al
	cmp r15, r14
	sete al
	or al, cl
	jne .L7d6a2
	cmp byte ptr [r15 + 48], 3
	jne .L7d6a2
	mov rdi, r15
	push 2
	pop rsi
	call is_entity_population_type
	test eax, eax
	je .L7d6a2
	mov rdi, r15
	call is_entity_in_attach_list
	test eax, eax
	jne .L7d6a2
	mov rdi, r15
	call is_entity_owned_by_online
	test eax, eax
	je .L7d6b0
.L7d6a2:
	mov edx, dword ptr [rip + chaos_option_mask]
	inc r12d
	jmp .L7d619
.L7d6b0:
	mov rax, qword ptr [r15 + 32]
	push 4
	pop rcx
	test rax, rax
	je .L7d6cf
	xor ecx, ecx
	cmp dword ptr [rax + 612], 4138141302
	setne cl
	lea ecx, [rcx + rcx + 2]
.L7d6cf:
	test dword ptr [rip + chaos_option_mask], ecx
	je .L7d6a2
	mov rdi, r15
	lea rsi, [rbp - 256]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 252]
	vmovss xmm0, dword ptr [rbp - 256]
	vmovss xmm2, dword ptr [r15 + 120]
	vsubss xmm1, xmm1, dword ptr [rbp - 336]
	vsubss xmm0, xmm0, dword ptr [rbp - 184]
	vsubss xmm2, xmm2, dword ptr [rbp - 48]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm1, dword ptr [rbp - 152]
	ja .L7d6a2
	vxorps xmm0, xmm0, xmm0
	mov rdi, r15
	lea rsi, [rbp - 512]
	vmovaps xmmword ptr [rbp - 512], xmm0
	call get_entity_script_handle
	vmovaps xmm0, xmmword ptr [rbp - 512]
	mov edi, NATIVE_GET_VEHICLE_PED_IS_USING
	mov rsi, rbx
	vmovaps xmmword ptr [rbp - 224], xmm0
	and qword ptr [rbp - 208], 0
	push 3
	pop rdx
	mov rcx, r13
	call call_native_guarded
	mov rax, qword ptr [rbp - 456]
	or rax, qword ptr [rbp - 464]
	je .L7d796
	lea rbx, [rbp - 224]
	lea r13, [rbp - 464]
	jmp .L7d6a2
.L7d796:
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	lea rsi, [rbp - 224]
	push 2
	pop rdx
	lea rcx, [rbp - 464]
	call call_native_guarded
	cmp dword ptr [rbp - 464], 1862763509
	je .L7d6a2
	mov rdi, r15
	call has_entity_component_bit
	test eax, eax
	jne .L7d6a2
	mov rdi, r15
	call get_ped_vehicle_entity
	mov rax, qword ptr [rbp - 176]
	dec dword ptr [rbp - 112]
	inc eax
	mov qword ptr [rbp - 176], rax
	jmp .L7d6a2
.L7d7f1:
	mov edi, GAME_EB99520
	call read_game_global_pointer
	mov rbx, rax
	xor r13d, r13d
	test rax, rax
	je .L7d815
	mov rsi, qword ptr [rbx + 32]
	test rsi, rsi
	je .L7d815
	mov r12d, dword ptr [rbx + 12]
	jmp .L7d81a
.L7d815:
	xor esi, esi
	xor r12d, r12d
.L7d81a:
	push 6
	pop r14
	mov qword ptr [rbp - 64], rsi
.L7d822:
	test byte ptr [rip + chaos_option_mask], 8
	je .L7d96d
	cmp r13d, r12d
	jae .L7d96d
	test r14d, r14d
	je .L7d96d
	mov eax, dword ptr [rip + peds_int_2df850]
	xor edx, edx
	lea ecx, [rax + 1]
	mov dword ptr [rip + peds_int_2df850], ecx
	div r12d
	mov eax, dword ptr [rsi + 4*rdx]
	not eax
	test eax, 131071
	jne .L7d965
	mov r15d, dword ptr [rbx + 8]
	imul r15, rdx
	add r15, qword ptr [rbx]
	cmp byte ptr [r15 + 48], 4
	jne .L7d965
	mov rdi, r15
	call can_control_entity
	test eax, eax
	je .L7d961
	mov rdi, r15
	lea rsi, [rbp - 472]
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbp - 472]
	vmovss xmm1, dword ptr [rbp - 468]
	vsubss xmm2, xmm0, dword ptr [rbp - 184]
	vsubss xmm0, xmm1, dword ptr [rbp - 336]
	vmovss xmm1, dword ptr [r15 + 120]
	vsubss xmm1, xmm1, dword ptr [rbp - 48]
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm2, xmm2
	vfmadd231ss xmm0, xmm1, xmm1
	vucomiss xmm0, dword ptr [rbp - 152]
	ja .L7d961
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	ja .L7d961
	mov rdi, r15
	lea r15, [rbp - 512]
	vxorps xmm0, xmm0, xmm0
	mov rsi, r15
	vmovaps xmmword ptr [rbp - 512], xmm0
	call get_entity_script_handle
	mov rdi, r15
	call does_entity_need_control
	vmovaps xmm0, xmmword ptr [rbp - 512]
	lea rax, [rbp - 256]
	mov edi, NATIVE_DELETE_OBJECT
	lea rsi, [rbp - 224]
	mov qword ptr [rbp - 224], rax
	vmovaps xmmword ptr [rbp - 256], xmm0
	push 1
	pop rdx
	lea rcx, [rbp - 464]
	call call_native_guarded
	mov rax, qword ptr [rbp - 176]
	dec r14d
	inc eax
	mov qword ptr [rbp - 176], rax
.L7d961:
	mov rsi, qword ptr [rbp - 64]
.L7d965:
	inc r13d
	jmp .L7d822
.L7d96d:
	mov eax, dword ptr [rip + int_2df840]
	mov rdx, qword ptr [rbp - 176]
	mov ecx, dword ptr [rip + chaos_option_wait_frames]
	add eax, edx
	mov dword ptr [rip + int_2df840], eax
	test ecx, ecx
	je .L7d99b
	test edx, edx
	setne dl
	cmp ecx, 45
	setge cl
	or cl, dl
	jne .L7d9cd
.L7d99b:
	and dword ptr [rip + chaos_option_wait_frames], 0
	cmp byte ptr [rip + byte_2df844], 0
	jne .L7d9cd
	test eax, eax
	je .L7d9b9
	push 3
	pop rdi
	call play_ui_sound
	jmp .L7d9cd
.L7d9b9:
	lea rdi, [rip + aNothingToClear]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L7d9cd:
	mov rdi, qword ptr [rip + body_prop_slots]
	xor r15d, r15d
.L7d9d7:
	cmp r15, 384
	je .L7dafa
	cmp qword ptr [rdi + r15], 0
	jne .L7d9f3
	cmp qword ptr [rdi + r15 + 8], 0
	je .L7da03
.L7d9f3:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rdi + r15 + 16]
	cmp eax, 10
	jae .L7da09
.L7da03:
	add r15, 24
	jmp .L7d9d7
.L7da09:
	add rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .L7dae9
	cmp byte ptr [rax + 48], 3
	mov rbx, rax
	jne .L7dae9
	mov rax, qword ptr [rip + body_prop_slots]
	lea rsi, [rbp - 1536]
	mov rcx, qword ptr [rax + r15]
	mov qword ptr [rsi], rcx
	mov rax, qword ptr [rax + r15 + 8]
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	lea r14, [rbp - 416]
	mov edi, NATIVE_IS_ENTITY_ON_FIRE
	mov rcx, r14
	call call_native_guarded
	mov rax, qword ptr [rip + body_prop_slots]
	mov r14, qword ptr [r14]
	lea rdi, [rip + aFunFireXOnFire]
	mov rsi, qword ptr [rax + r15]
	mov edx, r14d
	xor eax, eax
	and edx, 1
	call write_log_line
	test r14b, 1
	jne .L7dae9
	lea r14, [rbp - 320]
	mov rdi, rbx
	mov rsi, r14
	call get_entity_coords_2d
	vmovsd xmm1, qword ptr [r14]
	vmovss xmm0, dword ptr [rbx + 120]
	lea rsi, [rbp - 1536]
	vaddss xmm0, xmm0, dword ptr [rip + int_24084c]
	vmovsd qword ptr [rsi + 16], xmm1
	vmovaps ymm1, ymmword ptr [rip + peds_block_2451e0]
	vmovss dword ptr [rsi + 24], xmm0
	and dword ptr [rsi + 28], 0
	vmovups ymmword ptr [rsi + 32], ymm1
	mov qword ptr [rsi + 64], 1036831949
	push 9
	pop rdx
	lea rcx, [rbp - 416]
	mov edi, NATIVE_ADD_OWNED_EXPLOSION
	vzeroupper
	call call_native_guarded
.L7dae9:
	mov rax, qword ptr [rip + body_prop_slots]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rax + r15], xmm0
.L7dafa:
	mov eax, dword ptr [rip + chaos_ped_behaviour_mode]
	xor edx, edx
	mov ecx, eax
	xor ecx, 7
	or ecx, dword ptr [rip + is_zombie_mode_on]
	sete dl
	mov dword ptr [rip + is_target_filter_special], edx
	test eax, eax
	je .L7eb25
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	lea rbx, [rbp - 320]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov r14, rax
	mov qword ptr [rbp - 176], 0
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vmovups ymmword ptr [rbp - 464], ymm0
	vmovups ymmword ptr [rbp - 512], ymm0
	vzeroupper
	call call_native_guarded
	mov rdi, rbx
	call get_entity_from_handle
	mov ebx, dword ptr [rip + chaos_ped_behaviour_mode]
	mov edi, GAME_DC27180
	mov r13b, 100
	mov qword ptr [rbp - 112], rax
	cmp ebx, 7
	mov ecx, ebx
	setb byte ptr [rbp - 188]
	shr r13b, cl
	call read_game_global_pointer
	mov qword ptr [rbp - 272], rax
	mov eax, 0
	mov qword ptr [rbp - 88], r14
	mov qword ptr [rbp - 64], rbx
	mov qword ptr [rbp - 120], rax
	cmp ebx, 6
	setge r15b
	jl .L7dc09
	lea r14, [rbp - 464]
	lea rdi, [rbp - 432]
	mov rsi, r14
	call get_ped_vehicle
	lea r12, [rbp - 512]
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	mov rcx, r12
	call call_native_guarded
	mov rdi, r14
	mov r14, qword ptr [rbp - 88]
	call get_entity_from_handle
	mov rdi, r12
	mov qword ptr [rbp - 120], rax
	call get_entity_from_handle
	mov rbx, qword ptr [rbp - 64]
	mov qword ptr [rbp - 176], rax
.L7dc09:
	cmp ebx, 9
	ja .L7dc36
	push 22
	pop rax
	bt eax, ebx
	jb .L7dc2c
	mov eax, 832
	bt eax, ebx
	jae .L7dc36
	vmovss xmm1, dword ptr [rip + int_240a00]
	mov cl, 1
	jmp .L7dc4c
.L7dc2c:
	vmovss xmm1, dword ptr [rip + int_23fd88]
	jmp .L7dc4a
.L7dc36:
	xor eax, eax
	cmp ebx, 5
	lea rcx, [rip + peds_data_243390]
	sete al
	vmovss xmm1, dword ptr [rcx + 4*rax]
.L7dc4a:
	xor ecx, ecx
.L7dc4c:
	and byte ptr [rbp - 188], r13b
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + peds_int_2cb170]
	mov eax, dword ptr [rip + zombie_ped_count]
	vucomiss xmm0, xmm1
	seta dl
	test eax, eax
	setne sil
	or sil, dl
	jne .L7dc7b
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + peds_int_2cb170]
.L7dc7b:
	xor edx, edx
	mov dl, r15b
	mov dword ptr [rbp - 288], edx
	mov dl, byte ptr [rbp - 188]
	xor dl, 1
	movzx edx, dl
	shl edx, 4
	add edx, 16
	test cl, cl
	push 8
	pop rcx
	cmovne edx, ecx
	cmp byte ptr [rip + peds_byte_2e31d0], 0
	mov rbx, qword ptr [rbp - 64]
	mov dword ptr [rbp - 48], edx
	jne .L7e1ed
	mov byte ptr [rip + peds_byte_2e31d0], 1
	cmp ebx, 6
	vxorps xmm0, xmm0, xmm0
	mov edx, dword ptr [rip + menu_frame_counter]
	mov rsi, qword ptr [rbp - 272]
	setge cl
	and dword ptr [rip + peds_int_2ef118], 0
	and dword ptr [rip + peds_int_2ef11c], 0
	vmovups ymmword ptr [rip + chaos_ped_counters], ymm0
	vmovups ymmword ptr [rip + peds_data_2ef134], ymm0
	test rsi, rsi
	mov dword ptr [rip + peds_int_2e31cc], edx
	setne dl
	test cl, dl
	je .L7dd15
	mov rdx, qword ptr [rsi + 32]
	mov qword ptr [rbp - 280], rdx
	test rdx, rdx
	je .L7dd30
	mov ebx, dword ptr [rsi + 12]
	jmp .L7dd3d
.L7dd15:
	xor edx, edx
	cmp ebx, 6
	mov ebx, 600
	mov ecx, 0
	mov qword ptr [rbp - 280], rcx
	cmovge ebx, edx
	jmp .L7dd3d
.L7dd30:
	mov qword ptr [rbp - 280], 0
	xor ebx, ebx
.L7dd3d:
	vmovss xmm2, dword ptr [rbp - 80]
	vmovss xmm3, dword ptr [rbp - 76]
	vmulss xmm0, xmm1, xmm1
	xor r15d, r15d
	lea r12, [rbp - 1536]
	xor r14d, r14d
	xor ecx, ecx
	vmovss dword ptr [rbp - 144], xmm1
	vmovss dword ptr [rbp - 152], xmm0
	vmovss dword ptr [rbp - 184], xmm2
	vmovss xmm2, dword ptr [rbp - 72]
	vmovss dword ptr [rbp - 336], xmm3
	vmovss dword ptr [rbp - 264], xmm2
.L7dd87:
	movsxd rdx, eax
	cmp r15, rdx
	jge .L7dea7
	cmp ecx, 64
	jge .L7dea7
	mov rdi, qword ptr [rip + zombie_ped_list]
	add rdi, r14
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L7de87
	mov rsi, qword ptr [rbp - 64]
	mov r13, rax
	mov rdi, rax
	cmp esi, 6
	jl .L7dde0
	mov rdx, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 112]
	mov r8, qword ptr [rbp - 120]
	mov r9, qword ptr [rbp - 176]
	call can_zombie_attack_target
	jmp .L7ddfa
.L7dde0:
	mov rdx, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 112]
	mov r8, qword ptr [rbp - 120]
	mov r9, qword ptr [rbp - 176]
	xor esi, esi
	call is_ped_allowed_target
.L7ddfa:
	test eax, eax
	je .L7de87
	mov rdi, r13
	mov rsi, r12
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbp - 1536]
	vmovss xmm1, dword ptr [rbp - 1532]
	vsubss xmm2, xmm0, dword ptr [rbp - 184]
	vsubss xmm0, xmm1, dword ptr [rbp - 336]
	vmovss xmm1, dword ptr [r13 + 120]
	vsubss xmm1, xmm1, dword ptr [rbp - 264]
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm2, xmm2
	vmovss xmm2, dword ptr [rbp - 152]
	vfmadd231ss xmm0, xmm1, xmm1
	vucomiss xmm2, xmm0
	jb .L7de87
	movsxd rcx, dword ptr [rip + peds_int_2ef11c]
	mov rax, qword ptr [rip + chaos_position_owner_list]
	lea edx, [rcx + 1]
	shl rcx, 4
	mov qword ptr [rax + rcx], r13
	mov esi, dword ptr [r13 + 156]
	mov dword ptr [rax + rcx + 8], esi
	mov dword ptr [rip + peds_int_2ef11c], edx
	vmovss dword ptr [rax + rcx + 12], xmm0
.L7de87:
	vmovss xmm1, dword ptr [rbp - 144]
	mov eax, dword ptr [rip + zombie_ped_count]
	mov ecx, dword ptr [rip + peds_int_2ef11c]
	inc r15
	add r14, 16
	jmp .L7dd87
.L7dea7:
	xor ecx, ecx
	test eax, eax
	setg cl
	mov dword ptr [rip + is_zombie_mode_on], ecx
	je .L7dec9
	and dword ptr [rip + zombie_ped_count], 0
	mov r14, qword ptr [rbp - 88]
	mov rbx, qword ptr [rbp - 64]
	xor eax, eax
	jmp .L7dedf
.L7dec9:
	mov eax, ebx
	mov r14, qword ptr [rbp - 88]
	cmp ebx, 4096
	mov rbx, qword ptr [rbp - 64]
	ja .L7e14e
.L7dedf:
	mov r15d, eax
	xor r13d, r13d
.L7dee5:
	cmp r13, r15
	je .L7e14e
	cmp ebx, 6
	jl .L7df1b
	mov rax, qword ptr [rbp - 280]
	mov eax, dword ptr [rax + 4*r13]
	not eax
	test eax, 131071
	jne .L7df2b
	mov rax, qword ptr [rbp - 272]
	mov r12d, dword ptr [rax + 8]
	imul r12, r13
	add r12, qword ptr [rax]
	jmp .L7df2e
.L7df1b:
	mov edi, r13d
	vzeroupper
	call get_ped_by_pool_index
	mov r12, rax
	jmp .L7df2e
.L7df2b:
	xor r12d, r12d
.L7df2e:
	test r12, r12
	sete al
	cmp r12, r14
	sete cl
	or cl, al
	cmp r12, qword ptr [rbp - 112]
	sete al
	or al, cl
	jne .L7e13a
	mov rdi, r12
	lea rsi, [rbp - 1536]
	vzeroupper
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 1532]
	vmovss xmm0, dword ptr [rbp - 1536]
	vmovss xmm2, dword ptr [r12 + 120]
	vsubss xmm1, xmm1, dword ptr [rbp - 336]
	vsubss xmm0, xmm0, dword ptr [rbp - 184]
	vsubss xmm2, xmm2, dword ptr [rbp - 264]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm1, dword ptr [rbp - 152]
	ja .L7e13a
	inc dword ptr [rip + chaos_ped_counters]
	cmp dword ptr [rbp - 64], 6
	vmovss dword ptr [rbp - 192], xmm1
	jl .L7e007
	cmp byte ptr [r12 + 48], 2
	jne .L7e074
	mov rdi, r12
	call get_ped_exclusion_reason
	push 5
	pop rcx
	test eax, eax
	je .L7dfe1
	mov rdi, r12
	call get_ped_exclusion_reason
	mov ecx, eax
.L7dfe1:
	lea rax, [rip + chaos_ped_counters]
	inc dword ptr [rax + 4*rcx]
	mov eax, GAME_CODE_9F3320
	mov edi, dword ptr [r12 + 156]
	call rax
	cmp rax, 1
	adc dword ptr [rip + peds_data_2ef130], 0
	jmp .L7e074
.L7e007:
	mov r14d, dword ptr [r12 + 156]
	mov rdi, r12
	call is_entity_a_bodyguard
	mov rdi, r12
	mov esi, eax
	call get_ped_protection_reason
	test eax, eax
	push 5
	pop rcx
	cmove eax, ecx
	lea rdx, [rip + chaos_ped_counters]
	inc dword ptr [rdx + 4*rax]
	mov rdi, qword ptr [r12 + 56]
	call is_valid_pointer
	xor eax, 1
	mov edi, r14d
	add dword ptr [rip + peds_data_2ef138], eax
	mov eax, GAME_CODE_6864E0
	call rax
	cmp rax, 1
	mov edi, r14d
	mov r14, qword ptr [rbp - 88]
	mov eax, GAME_CODE_897140
	adc dword ptr [rip + peds_data_2ef13c], 0
	call rax
	cmp rax, 1
	adc dword ptr [rip + peds_int_2ef140], 0
.L7e074:
	mov esi, dword ptr [rbp - 288]
	mov rcx, qword ptr [rbp - 112]
	mov r8, qword ptr [rbp - 120]
	mov r9, qword ptr [rbp - 176]
	mov rdi, r12
	mov rdx, r14
	call is_ped_allowed_target
	vmovss xmm1, dword ptr [rbp - 192]
	test eax, eax
	je .L7e13a
	movsxd rcx, dword ptr [rip + peds_int_2ef11c]
	cmp rcx, 64
	jne .L7e0c7
	mov rax, qword ptr [rip + chaos_position_owner_list]
	vucomiss xmm1, dword ptr [rax + 1020]
	push 63
	pop rax
	jb .L7e0db
	jmp .L7e13a
.L7e0c7:
	push 63
	pop rax
	cmp ecx, 63
	jg .L7e0db
	lea eax, [rcx + 1]
	mov dword ptr [rip + peds_int_2ef11c], eax
	mov rax, rcx
.L7e0db:
	mov rcx, qword ptr [rip + chaos_position_owner_list]
	mov rsi, rax
	mov rdx, rax
	shl rsi, 4
	shl rdx, 32
	add rsi, rcx
.L7e0f3:
	sub rax, 1
	jb .L7e120
	vmovss xmm0, dword ptr [rsi - 4]
	vucomiss xmm0, xmm1
	jbe .L7e120
	vmovups xmm0, xmmword ptr [rsi - 16]
	movabs rdi, -4294967296
	add rdx, rdi
	vmovups xmmword ptr [rsi], xmm0
	add rsi, -16
	jmp .L7e0f3
.L7e120:
	sar rdx, 28
	mov qword ptr [rcx + rdx], r12
	mov eax, dword ptr [r12 + 156]
	mov dword ptr [rcx + rdx + 8], eax
	vmovss dword ptr [rcx + rdx + 12], xmm1
.L7e13a:
	vmovss xmm1, dword ptr [rbp - 144]
	mov rbx, qword ptr [rbp - 64]
	inc r13
	jmp .L7dee5
.L7e14e:
	cmp byte ptr [rip + peds_byte_2e31c8], 0
	jne .L7e1ed
	mov edx, dword ptr [rip + peds_int_2ef11c]
	mov r8d, dword ptr [rip + chaos_ped_counters]
	vcvttss2si ecx, xmm1
	lea rdi, [rip + aFunActDDInDMSe]
	mov esi, ebx
	xor eax, eax
	vzeroupper
	call write_log_line
	mov esi, dword ptr [rip + peds_data_2ef124]
	mov edx, dword ptr [rip + peds_data_2ef128]
	mov ecx, dword ptr [rip + peds_data_2ef12c]
	mov r8d, dword ptr [rip + peds_data_2ef130]
	mov r9d, dword ptr [rip + peds_data_2ef134]
	cmp ebx, 6
	jl .L7e1b4
	lea rdi, [rip + aFunVwhyNophysD]
	xor eax, eax
	call write_log_line
	jmp .L7e1e9
.L7e1b4:
	mov r14d, dword ptr [rip + peds_int_2ef140]
	mov r10d, dword ptr [rip + peds_data_2ef138]
	mov r11d, dword ptr [rip + peds_data_2ef13c]
	sub rsp, 8
	lea rdi, [rip + aFunWhyTypeDPer]
	xor eax, eax
	push r14
	mov r14, qword ptr [rbp - 88]
	push r11
	push r10
	call write_log_line
	add rsp, 32
.L7e1e9:
	mov rbx, qword ptr [rbp - 64]
.L7e1ed:
	xor eax, eax
	cmp ebx, 3
	sete al
	cmp dword ptr [rip + is_zombie_mode_on], 0
	lea eax, [4*rax + 4]
	push 2
	pop r12
	cmove eax, r12d
	mov dword ptr [rbp - 228], eax
	vzeroupper
	call has_free_task_slots
	test eax, eax
	je .L7e24e
	cmp byte ptr [rbp - 188], 0
	je .L7e257
	test dword ptr [rip + menu_frame_counter], 3
	je .L7e282
	cmp dword ptr [rip + is_zombie_mode_on], 0
	setne al
	cmp dword ptr [rip + peds_int_2ef118], 0
	sete cl
	and cl, al
	movzx r12d, cl
	jmp .L7e286
.L7e24e:
	mov rcx, qword ptr [rbp - 64]
	xor r12d, r12d
	jmp .L7e28a
.L7e257:
	mov eax, dword ptr [rip + is_zombie_mode_on]
	test eax, eax
	push 8
	pop rcx
	cmovne r12d, ecx
	mov rcx, qword ptr [rbp - 64]
	cmp ecx, 3
	je .L7e28a
	test eax, eax
	je .L7e28a
	xor eax, eax
	cmp ecx, 1
	sete al
	lea r12d, [rax + rax + 2]
	jmp .L7e28a
.L7e282:
	push 1
	pop r12
.L7e286:
	mov rcx, qword ptr [rbp - 64]
.L7e28a:
	mov eax, dword ptr [rip + peds_int_2ef118]
	lea r15, [rbp - 256]
	add ecx, -3
	mov qword ptr [rbp - 264], rcx
.L7e2a1:
	mov ecx, dword ptr [rip + peds_int_2ef11c]
	mov edx, dword ptr [rip + peds_int_2e31bc]
	cmp eax, ecx
	jge .L7ea3f
	test r12d, r12d
	je .L7ea3f
	cmp edx, dword ptr [rbp - 48]
	jge .L7ea3f
	mov rcx, qword ptr [rip + chaos_position_owner_list]
	cdqe
	shl rax, 4
	mov r13, qword ptr [rcx + rax]
	mov edx, dword ptr [r13 + 156]
	cmp edx, dword ptr [rcx + rax + 8]
	jne .L7e426
	mov rsi, qword ptr [rbp - 64]
	mov rbx, r15
	cmp esi, 6
	jl .L7e31a
	cmp dword ptr [rip + is_zombie_mode_on], 0
	je .L7e31a
	mov rcx, qword ptr [rbp - 112]
	mov r8, qword ptr [rbp - 120]
	mov r9, qword ptr [rbp - 176]
	mov rdi, r13
	mov rdx, r14
	call can_zombie_attack_target
	jmp .L7e33a
.L7e31a:
	mov esi, dword ptr [rbp - 288]
	mov rcx, qword ptr [rbp - 112]
	mov r8, qword ptr [rbp - 120]
	mov r9, qword ptr [rbp - 176]
	mov rdi, r13
	mov rdx, r14
	call is_ped_allowed_target
.L7e33a:
	mov r15, rbx
	test eax, eax
	je .L7e426
	vmovss xmm0, dword ptr [r13 + 120]
	mov rdi, r13
	lea rsi, [rbp - 472]
	vmovss dword ptr [rbp - 336], xmm0
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rbp - 76]
	vmovsd xmm1, qword ptr [rbp - 472]
	mov rdi, r13
	mov rsi, r15
	lea rdx, [rbp - 228]
	vmovss dword ptr [rbp - 184], xmm0
	vmovss dword ptr [rbp - 152], xmm2
	vmovaps xmmword ptr [rbp - 144], xmm1
	call get_entity_handle_limited
	test eax, eax
	je .L7e42e
	mov rdi, r15
	call get_entity_from_handle
	cmp rax, r13
	jne .L7e43b
	mov rcx, qword ptr [rbp - 64]
	cmp ecx, 5
	jg .L7e4b0
	cmp ecx, 3
	je .L7e457
	cmp ecx, 4
	je .L7e3db
	cmp dword ptr [rip + is_zombie_mode_on], 0
	jne .L7e457
.L7e3db:
	vmovaps xmm0, xmmword ptr [rbp - 256]
	mov edi, NATIVE_GET_VEHICLE_PED_IS_USING
	lea rsi, [rbp - 1536]
	vmovaps xmmword ptr [rbp - 1536], xmm0
	and qword ptr [rbp - 1520], 0
	push 3
	pop rdx
	lea rcx, [rbp - 224]
	call call_native_guarded
	mov rax, qword ptr [rbp - 216]
	or rax, qword ptr [rbp - 224]
	je .L7e457
	inc dword ptr [rip + peds_int_2ef14c]
	jmp .L7e441
.L7e426:
	inc dword ptr [rip + chaos_ped_total_count]
	jmp .L7e444
.L7e42e:
	cmp dword ptr [rbp - 228], 0
	je .L7ea2d
.L7e43b:
	inc dword ptr [rip + peds_int_2ef148]
.L7e441:
	mov r15, rbx
.L7e444:
	mov eax, dword ptr [rip + peds_int_2ef118]
	inc eax
	mov dword ptr [rip + peds_int_2ef118], eax
	jmp .L7e2a1
.L7e457:
	vmovaps xmm0, xmmword ptr [rbp - 256]
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	lea rsi, [rbp - 1536]
	vmovaps xmmword ptr [rbp - 1536], xmm0
	push 2
	pop rdx
	lea rcx, [rbp - 224]
	call call_native_guarded
	mov r14d, dword ptr [rbp - 224]
	mov edi, r14d
	call get_player_info_byte
	mov rcx, qword ptr [rbp - 64]
	cmp r14d, 1862763509
	mov r14, qword ptr [rbp - 88]
	je .L7e630
	add al, -3
	cmp al, -2
	jae .L7e630
.L7e4b0:
	vmovaps xmm2, xmmword ptr [rbp - 144]
	mov r15, rbx
	vmovshdup xmm1, xmm2
	cmp ecx, 2
	je .L7e504
	cmp ecx, 1
	jne .L7e59c
	vmovaps xmm0, xmmword ptr [rbp - 256]
	mov edi, NATIVE_SET_ENTITY_HEALTH
	lea rsi, [rbp - 416]
	vmovaps xmmword ptr [rbp - 416], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 400], ymm0
	and qword ptr [rbp - 368], 0
	push 7
	jmp .L7e587
.L7e504:
	vsubss xmm1, xmm1, dword ptr [rbp - 152]
	vsubss xmm0, xmm2, dword ptr [rbp - 184]
	vmovss xmm3, dword ptr [rip + int_23ff6c]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm3, xmm1
	ja .L7e444
	vmovaps xmm0, xmmword ptr [rbp - 432]
	vmovaps ymm1, ymmword ptr [rip + block_244ae0]
	mov edi, NATIVE_ADD_OWNED_EXPLOSION
	lea rsi, [rbp - 1536]
	vmovaps xmmword ptr [rbp - 1536], xmm0
	vmovlps qword ptr [rbp - 1520], xmm2
	vmovss xmm2, dword ptr [rbp - 336]
	vmovss dword ptr [rbp - 1512], xmm2
	and dword ptr [rbp - 1508], 0
	vmovups ymmword ptr [rbp - 1504], ymm1
	mov qword ptr [rbp - 1472], 1053609165
.L7e585:
	push 9
.L7e587:
	pop rdx
	lea rcx, [rbp - 224]
	vzeroupper
	call call_native_guarded
	jmp .L7e622
.L7e59c:
	cmp ecx, 5
	jne .L7e63f
	vmovaps xmm0, xmmword ptr [rbp - 256]
	mov edi, NATIVE_START_ENTITY_FIRE
	lea rsi, [rbp - 1536]
	vmovaps xmmword ptr [rbp - 1536], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 1520], 1065353216
	vmovups xmmword ptr [rbp - 1512], xmm0
	push 5
	pop rdx
	lea rcx, [rbp - 224]
	call call_native_guarded
	mov eax, dword ptr [rip + peds_int_2e31bc]
	cdq
	push 16
	pop rcx
	idiv ecx
	mov rax, qword ptr [rbp - 256]
	mov rcx, qword ptr [rip + body_prop_slots]
	movsxd rdx, edx
	imul rdx, rdx, 24
	mov qword ptr [rcx + rdx], rax
	mov rax, qword ptr [rbp - 248]
	mov qword ptr [rcx + rdx + 8], rax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rcx + rdx + 16], eax
.L7e622:
	inc dword ptr [rip + peds_int_2e31bc]
	dec r12d
	jmp .L7e441
.L7e630:
	add dword ptr [rip + peds_int_2ef14c], 65536
	jmp .L7e441
.L7e63f:
	mov rax, qword ptr [rbp - 264]
	cmp eax, 6
	ja .L7e8c6
	lea rcx, [rip + jpt_7E65D]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	vmovaps xmm3, xmmword ptr [rbp - 256]
	vmovss xmm0, dword ptr [rbp - 72]
	mov eax, dword ptr [rip + peds_int_2e31c0]
	vmovaps ymm2, ymmword ptr [rip + peds_block_244fa0]
	lea r14, [rbp - 1536]
	mov edi, NATIVE_CLEAR_PED_TASKS_ADVANCED
	mov rsi, r14
	mov dword ptr [rbp - 272], eax
	mov eax, dword ptr [rip + peds_int_2e31bc]
	vmovaps xmmword ptr [rbp - 1536], xmm3
	and qword ptr [rbp - 1520], 0
	vmovss dword ptr [rbp - 280], xmm0
	mov dword ptr [rbp - 192], eax
	vmovups ymmword ptr [rbp - 1512], ymm2
	push 7
	pop rdx
	lea r15, [rbp - 224]
	vmovaps xmmword ptr [rbp - 336], xmm1
	mov rcx, r15
	vzeroupper
	call call_native_guarded
	and qword ptr [rbp - 1520], 0
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r14
	push 3
	pop rdx
	mov rcx, r15
	call call_native_guarded
	vmovaps xmm1, xmmword ptr [rbp - 336]
	mov r14d, dword ptr [rip + changed_ped_flag_count]
.L7e702:
	test r14d, r14d
	jle .L7e7ac
	dec r14
	mov rax, qword ptr [rip + changed_ped_flag_list]
	mov ecx, r14d
	imul rcx, rcx, 24
	cmp qword ptr [rax + rcx], r13
	jne .L7e702
	mov edi, r14d
	call restore_changed_entity_flags
	vmovaps xmm1, xmmword ptr [rbp - 336]
	jmp .L7e702
	vmovaps xmm0, xmmword ptr [rbp - 256]
	mov edi, NATIVE_EXPLODE_VEHICLE
	lea rsi, [rbp - 416]
	vmovaps xmmword ptr [rbp - 416], xmm0
	vmovss xmm0, dword ptr [rip + int_2404fc]
	vmovups ymmword ptr [rbp - 400], ymm0
	push 6
	jmp .L7e587
	vmovaps xmm0, xmmword ptr [rbp - 256]
	mov edi, GAME_4EF2620
	lea rsi, [rbp - 416]
	vmovaps xmmword ptr [rbp - 416], xmm0
	vmovaps ymm0, ymmword ptr [rip + peds_block_244b60]
	vmovups ymmword ptr [rbp - 400], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 368], xmm0
	and qword ptr [rbp - 352], 0
	jmp .L7e585
.L7e7ac:
	xor r13d, r13d
	cmp dword ptr [rbp - 272], 0
	mov eax, dword ptr [rbp - 192]
	cdq
	sete r15b
	push 8
	pop rcx
	idiv ecx
	cmp dword ptr [rip + peds_int_2e31c0], 0
	mov rdi, rbx
	mov r14d, edx
	jne .L7e822
	push 9
	pop rdi
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm1, dword ptr [rip + int_23fc0c]
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, dword ptr [rbp - 184]
	vaddss xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 144], xmm0
	push 9
	pop rdi
	call get_random_below_1049e0
	mov eax, eax
	mov rdi, rbx
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, dword ptr [rbp - 152]
	vaddss xmm1, xmm0, dword ptr [rip + int_23fc0c]
.L7e822:
	mov r13b, r15b
	lea rax, [rip + peds_data_243fc8]
	vmovss xmm0, dword ptr [rbp - 280]
	vmovss xmm3, dword ptr [rip + int_2408bc]
	shl r13d, 2
	vaddss xmm0, xmm0, dword ptr [r13 + rax]
	lea rax, [rip + peds_data_2446e0]
	vcvtsi2ss xmm2, xmm15, r14d
	vfmadd132ss xmm2, xmm0, dword ptr [r13 + rax]
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vmovss dword ptr [rbp - 152], xmm2
	call set_entity_position
	mov eax, dword ptr [rip + peds_int_2e31bc]
	cdq
	push 32
	pop rcx
	idiv ecx
	mov rax, qword ptr [rbp - 256]
	mov rcx, qword ptr [rip + chaos_position_list]
	vmovss xmm0, dword ptr [rbp - 152]
	movsxd rdx, edx
	shl rdx, 5
	mov qword ptr [rcx + rdx], rax
	mov rax, qword ptr [rbp - 248]
	mov qword ptr [rcx + rdx + 8], rax
	vmovss dword ptr [rcx + rdx + 16], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov r14, qword ptr [rbp - 88]
	mov dword ptr [rcx + rdx + 20], eax
	mov byte ptr [rcx + rdx + 24], 0
	jmp .L7e622
.L7e8c6:
	mov edi, NATIVE_START_VEHICLE_ALARM
	mov rsi, r15
	push 2
	jmp .L7e587
	mov rdi, r13
	mov rsi, r15
	mov edx, 3000
	call play_clip_on_ped
	test eax, eax
	jne .L7e622
	inc dword ptr [rip + peds_int_2ef150]
	jmp .L7e441
	push 9
	pop r14
	mov edi, r14d
	call get_random_below_1049e0
	vmovss xmm1, dword ptr [rip + int_23fc0c]
	mov eax, eax
	mov edi, r14d
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 144], xmm0
	call get_random_below_1049e0
	mov eax, eax
	xor r14d, r14d
	cmp dword ptr [rip + peds_int_2e31c0], 0
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, dword ptr [rip + int_23fc0c]
	sete r14b
	vmovss dword ptr [rbp - 152], xmm0
	push 20
	pop rdi
	push 10
	pop rax
	cmove edi, eax
	call get_random_below_1049e0
	mov eax, eax
	lea rcx, [rip + peds_data_242688]
	vmovss xmm1, dword ptr [rbp - 152]
	mov rdi, r15
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm2, xmm0, dword ptr [rcx + 4*r14]
	vmovss xmm0, dword ptr [rbp - 144]
	mov r14, qword ptr [rbp - 88]
	push 1
	pop rsi
	call set_entity_velocity
	jmp .L7e622
	vmovaps xmm0, xmmword ptr [rbp - 256]
	vmovaps xmmword ptr [rbp - 1536], xmm0
	and qword ptr [rbp - 1520], 0
	push 1
	pop rax
	lea r15, [rbp - 1536]
	mov qword ptr [rbp - 1512], rax
	mov qword ptr [rbp - 1504], rax
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
	mov rsi, r15
	push 5
	pop rdx
	lea rcx, [rbp - 224]
	call call_native_guarded
	and qword ptr [rbp - 1520], 0
	mov edi, NATIVE_SET_VEHICLE_ENGINE_HEALTH
	mov rsi, r15
	push 3
	pop rdx
	lea rcx, [rbp - 224]
	call call_native_guarded
	mov edi, dword ptr [r13 + 156]
	mov eax, GAME_CODE_4029D0
	call rax
	test rax, rax
	je .L7e622
	mov edi, NATIVE_SET_VEHICLE_UNDRIVEABLE
	lea rsi, [rbp - 1536]
	mov qword ptr [rbp - 1520], 1
	push 3
	jmp .L7e587
.L7ea2d:
	mov eax, dword ptr [rip + peds_int_2ef118]
	mov ecx, dword ptr [rip + peds_int_2ef11c]
	mov edx, dword ptr [rip + peds_int_2e31bc]
.L7ea3f:
	cmp eax, ecx
	jge .L7ea5f
	cmp edx, dword ptr [rbp - 48]
	jge .L7ea5f
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + peds_int_2e31cc]
	cmp eax, 601
	jb .L7eb25
.L7ea5f:
	cmp byte ptr [rip + peds_byte_2e31c8], 0
	jne .L7eaa3
	mov r10d, dword ptr [rip + peds_int_2ef14c]
	mov r11d, dword ptr [rip + peds_int_2ef150]
	mov ecx, dword ptr [rip + chaos_ped_total_count]
	mov r8d, dword ptr [rip + peds_int_2ef148]
	mov rsi, qword ptr [rbp - 64]
	lea rdi, [rip + aFunActDDoneDCh]
	xor eax, eax
	movzx r9d, r10w
	shr r10d, 16
	push r11
	push r10
	call write_log_line
	pop rax
	pop rcx
.L7eaa3:
	cmp byte ptr [rip + peds_byte_2e31c4], 1
	jne .L7ead9
	mov eax, dword ptr [rip + peds_int_2e31bc]
	lea rbx, [rip + peds_int_2e31bc]
	mov dword ptr [rip + chaos_ped_behaviour_mode], 3
	add dword ptr [rip + peds_int_2e31c0], eax
	xor eax, eax
	mov byte ptr [rip + peds_byte_2e31c4], al
	mov byte ptr [rip + peds_byte_2e31d0], al
	jmp .L7eb22
.L7ead9:
	cmp byte ptr [rip + peds_byte_2e31c8], 0
	je .L7eaeb
	lea rbx, [rip + chaos_ped_behaviour_mode]
	jmp .L7eb22
.L7eaeb:
	cmp dword ptr [rip + peds_int_2e31bc], 0
	lea rbx, [rip + chaos_ped_behaviour_mode]
	jne .L7eb1a
	cmp dword ptr [rip + peds_int_2e31c0], 2
	jge .L7eb1a
	lea rdi, [rip + aNoNearbyTarget]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L7eb22
.L7eb1a:
	push 3
	pop rdi
	call play_ui_sound
.L7eb22:
	and dword ptr [rbx], 0
.L7eb25:
	push 2
	pop r14
	xor r13d, r13d
	push 1
	pop rbx
	push 3
	pop rax
	xor r12d, r12d
	mov dword ptr [rbp - 112], eax
.L7eb38:
	cmp r12, 31
	ja .L7ed39
	test r14d, r14d
	je .L7ed39
	mov r15d, dword ptr [rip + menu_frame_counter]
	mov rax, qword ptr [rip + chaos_position_list]
	mov ecx, ebx
	movzx edx, byte ptr [rax + r13 + 24]
	test edx, edx
	je .L7eb75
	cmp edx, 1
	jne .L7eb6f
	push 30
	pop rcx
	jmp .L7eb75
.L7eb6f:
	imul ecx, edx, 20
	add ecx, 30
.L7eb75:
	lea rdi, [rax + r13]
	sub r15d, dword ptr [rax + r13 + 20]
	cmp qword ptr [rdi], 0
	jne .L7eb8c
	cmp qword ptr [rax + r13 + 8], 0
	je .L7ebd5
.L7eb8c:
	cmp r15d, ecx
	jb .L7ebd5
	mov dword ptr [rbp - 64], r14d
	mov r14d, ebx
	call get_entity_from_handle
	test rax, rax
	je .L7ebbd
	cmp byte ptr [rax + 48], 3
	mov rbx, rax
	setne al
	cmp r15d, 301
	setae cl
	or cl, al
	cmp cl, 1
	jne .L7ebe1
.L7ebbd:
	mov rax, qword ptr [rip + chaos_position_list]
.L7ebc4:
	mov ebx, r14d
	mov r14d, dword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rax + r13], xmm0
.L7ebd5:
	inc r12
	add r13, 32
	jmp .L7eb38
.L7ebe1:
	mov rax, qword ptr [rip + chaos_position_list]
	mov cl, byte ptr [rax + r13 + 24]
	inc cl
	mov byte ptr [rax + r13 + 24], cl
	mov rdx, qword ptr [rax + r13]
	vmovss xmm1, dword ptr [rbx + 120]
	mov qword ptr [rbp - 1536], rdx
	mov rdx, qword ptr [rax + r13 + 8]
	mov qword ptr [rbp - 1528], rdx
	cmp r15d, 2
	jb .L7ec69
	vmovss xmm0, dword ptr [rip + int_24055c]
	vaddss xmm0, xmm0, dword ptr [rax + r13 + 16]
	vucomiss xmm0, xmm1
	ja .L7ebc4
	vmovss dword ptr [rbp - 48], xmm1
	mov edi, NATIVE_IS_PED_RAGDOLL
	lea rsi, [rbp - 1536]
	push 2
	pop rdx
	lea rcx, [rbp - 416]
	call call_native_guarded
	test byte ptr [rbp - 416], 1
	mov rax, qword ptr [rip + chaos_position_list]
	jne .L7ebc4
	vmovss xmm1, dword ptr [rbp - 48]
	mov cl, byte ptr [rax + r13 + 24]
.L7ec69:
	vmovss dword ptr [rbp - 48], xmm1
	cmp cl, 3
	jb .L7eccb
	vmovaps xmm0, xmmword ptr [rbp - 1536]
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	lea rsi, [rbp - 320]
	vmovaps xmmword ptr [rbp - 224], xmm0
	and qword ptr [rbp - 208], 0
	vmovups ymmword ptr [rbp - 320], ymm0
	push 4
	pop rdx
	lea r15, [rbp - 416]
	mov rcx, r15
	vzeroupper
	call call_native_guarded
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	lea rsi, [rbp - 224]
	push 3
	pop rdx
	mov rcx, r15
	call call_native_guarded
.L7eccb:
	mov rdi, rbx
	lea rsi, [rbp - 320]
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rip + int_23ff64]
	vmovss xmm2, dword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rbp - 316]
	vxorps xmm3, xmm3, xmm3
	vaddss xmm0, xmm0, dword ptr [rbp - 320]
	vaddss xmm2, xmm2, dword ptr [rip + int_23ffc8]
	call add_explosion_at_position
	vmovss xmm2, dword ptr [rip + int_23fc0c]
	mov rdi, qword ptr [rip + chaos_position_list]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov esi, r14d
	mov ebx, r14d
	add rdi, r13
	call set_entity_velocity
	mov r14d, dword ptr [rbp - 64]
	dec r14d
	jmp .L7ebd5
.L7ed39:
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + peds_int_2cb170]
	cmp dword ptr [rip + peds_int_2ef178], 0
	je .L7edc6
	vmovss dword ptr [rbp - 64], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_2402c8]
	mov ebx, dword ptr [rip + changed_ped_flag_count]
	vmovss dword ptr [rbp - 48], xmm0
	push 10
	pop r14
	lea r15, [rbp - 80]
.L7ed6a:
	test ebx, ebx
	jle .L7f353
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	div r14d
	test edx, edx
	jne .L7f353
	dec rbx
	mov rax, qword ptr [rip + changed_ped_flag_list]
	mov ecx, ebx
	imul rcx, rcx, 24
	mov rdi, qword ptr [rax + rcx]
	mov edx, dword ptr [rdi + 156]
	cmp edx, dword ptr [rax + rcx + 8]
	jne .L7edb6
	vmovss xmm0, dword ptr [rbp - 48]
	mov rsi, r15
	call is_entity_within_radius
	test eax, eax
	jne .L7ed6a
.L7edb6:
	mov edi, ebx
	call restore_changed_entity_flags
	jmp .L7ed6a
.L7edbf:
	dec edi
	call restore_changed_entity_flags
.L7edc6:
	mov edi, dword ptr [rip + changed_ped_flag_count]
	test edi, edi
	jne .L7edbf
.L7edd0:
	vmovaps xmm0, xmmword ptr [rbp - 432]
	mov r14, qword ptr [rbp - 432]
	mov rbx, qword ptr [rbp - 424]
	lea rdi, [rbp - 228]
	lea rsi, [rbp - 476]
	vmovups ymmword ptr [rbp - 416], ymm0
	vzeroupper
	call random_direction_2d
	mov r12d, dword ptr [rip + intimacy_route_choice]
	mov eax, dword ptr [rip + chaos_last_mode_value]
	mov r15d, 941657225
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 1536], ymm0
	test r12d, r12d
	cmove r15d, r12d
	cmp r15d, eax
	sete cl
	test eax, eax
	sete al
	or al, cl
	jne .L7ee5e
	lea rsi, [rbp - 320]
	mov qword ptr [rsi], 1
	push 1
	pop rdx
	lea rcx, [rbp - 1536]
	mov edi, NATIVE_STOP_GAMEPLAY_CAM_SHAKING
	vzeroupper
	call call_native_guarded
.L7ee5e:
	test r12d, r12d
	je .L7eee7
	cmp dword ptr [rip + chaos_last_mode_value], 941657225
	jne .L7ee81
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rip + peds_int_2ef1a8]
	js .L7eee7
.L7ee81:
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rcx, [rbp - 1536]
	mov edi, NATIVE_IS_GAMEPLAY_CAM_SHAKING
	xor esi, esi
	xor edx, edx
	add eax, 30
	mov dword ptr [rip + peds_int_2ef1a8], eax
	vzeroupper
	call call_native_guarded
	cmp dword ptr [rip + chaos_last_mode_value], 941657225
	jne .L7eebd
	test byte ptr [rbp - 1536], 1
	jne .L7eee7
.L7eebd:
	lea rsi, [rbp - 320]
	mov qword ptr [rsi], 941657225
	mov qword ptr [rsi + 8], 1065353216
	push 2
	pop rdx
	lea rcx, [rbp - 1536]
	mov edi, NATIVE_SHAKE_GAMEPLAY_CAM
	call call_native_guarded
.L7eee7:
	mov dword ptr [rip + chaos_last_mode_value], r15d
	mov eax, dword ptr [rip + intimacy_route_choice]
	mov ecx, dword ptr [rip + chaos_last_intimacy_choice]
	cmp eax, ecx
	jne .L7ef1d
	test eax, eax
	je .L7f028
	mov eax, dword ptr [rip + menu_frame_counter]
	mov esi, 150
	xor edx, edx
	div esi
	test edx, edx
	jne .L7efa3
.L7ef1d:
	mov eax, dword ptr [rip + intimacy_route_choice]
	cmp eax, ecx
	je .L7ef50
	cmp dword ptr [rip + intimacy_route_choice], 0
	push 1
	pop rax
	mov ecx, 2456516466
	cmove ecx, eax
	mov eax, 180
	mov dword ptr [rip + selected_chaos_effect], ecx
	add eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + chaos_intimacy_next_at], eax
.L7ef50:
	movsxd rax, dword ptr [rip + intimacy_route_choice]
	mov ecx, 1065353216
	lea rsi, [rbp - 416]
	mov qword ptr [rsi], r14
	mov qword ptr [rsi + 8], rbx
	test rax, rax
	mov dword ptr [rip + chaos_last_intimacy_choice], eax
	mov qword ptr [rsi + 16], rax
	cmove rcx, rax
	mov qword ptr [rsi + 24], rcx
	push 4
	pop rdx
	lea rcx, [rbp - 320]
	mov edi, NATIVE_SET_PED_DRUNKNESS
	vzeroupper
	call call_native_guarded
	cmp dword ptr [rip + chaos_last_intimacy_choice], 0
	je .L7f028
.L7efa3:
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rip + chaos_intimacy_next_at]
	js .L7f028
	lea rbx, [rbp - 1536]
	lea rdi, [rbp - 432]
	mov rsi, rbx
	vzeroupper
	call get_ped_vehicle
	mov rax, qword ptr [rbx + 8]
	or rax, qword ptr [rbx]
	jne .L7f00d
	vmovss xmm0, dword ptr [rbp - 228]
	vmovss xmm2, dword ptr [rip + int_24099c]
	vmovss xmm1, dword ptr [rbp - 476]
	vxorps xmm3, xmm3, xmm3
	vfmadd213ss xmm0, xmm2, dword ptr [rbp - 80]
	vfmadd213ss xmm1, xmm2, dword ptr [rbp - 76]
	vmovss xmm2, dword ptr [rbp - 72]
	vaddss xmm2, xmm2, dword ptr [rip + int_23ffc8]
	call add_explosion_at_position
.L7f00d:
	mov ebx, dword ptr [rip + menu_frame_counter]
	push 120
	pop rdi
	call get_random_below_1049e0
	lea eax, [rbx + rax + 180]
	mov dword ptr [rip + chaos_intimacy_next_at], eax
.L7f028:
	cmp dword ptr [rip + peds_int_2ef18c], 0
	je .L7f0cb
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 12
	pop rcx
	div ecx
	cmp edx, 6
	jne .L7f0cb
	push 50
	pop rdi
	vzeroupper
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm1, dword ptr [rbp - 228]
	vmovss xmm2, dword ptr [rbp - 476]
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, dword ptr [rip + int_24014c]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp - 80]
	vfmadd213ss xmm2, xmm0, dword ptr [rbp - 76]
	vmovss xmm0, dword ptr [rbp - 72]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff6c]
	vmovss dword ptr [rbp - 48], xmm0
	vmovss dword ptr [rbp - 64], xmm1
	vmovss dword ptr [rbp - 112], xmm2
	push 20
	pop rdi
	call get_random_below_1049e0
	mov eax, eax
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm2, xmm0, dword ptr [rbp - 48]
	push 21
	pop rdi
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 112]
	vxorps xmm3, xmm3, xmm3
	vxorps xmm4, xmm4, xmm4
	call add_zombie_explosion
.L7f0cb:
	xor ebx, ebx
	push 20
	pop r14
	lea r13, [rip + chaos_tracked_ped_records]
	push 2
	pop r15
.L7f0dc:
	cmp r14, 164
	je .L7f216
	mov r12, qword ptr [r14 + r13 - 20]
	test r12, r12
	je .L7f209
	mov eax, dword ptr [r12 + 156]
	cmp eax, dword ptr [r14 + r13 - 12]
	jne .L7f203
	cmp byte ptr [r12 + 48], 4
	jne .L7f203
	vmovss xmm0, dword ptr [rip + int_24071c]
	vmovss xmm1, dword ptr [r12 + 120]
	mov eax, dword ptr [rip + menu_frame_counter]
	xor ecx, ecx
	vaddss xmm0, xmm0, dword ptr [r14 + r13 - 4]
	vucomiss xmm1, xmm0
	jbe .L7f140
	mov ecx, dword ptr [r14 + r13]
	inc ecx
.L7f140:
	sub eax, dword ptr [r14 + r13 - 8]
	mov dword ptr [r14 + r13], ecx
	vmovss dword ptr [r14 + r13 - 4], xmm1
	cmp dword ptr [rip + peds_int_2ef240], 0
	je .L7f177
	cmp eax, 300
	ja .L7f177
	cmp eax, 11
	setae dl
	cmp ecx, 3
	setge cl
	and cl, dl
	cmp cl, 1
	jne .L7f212
.L7f177:
	cmp dword ptr [rip + peds_int_2ef240], 0
	je .L7f1f8
	cmp eax, 300
	ja .L7f1f8
	mov rdi, r12
	lea rsi, [rbp - 1536]
	vmovss dword ptr [rbp - 64], xmm1
	vzeroupper
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbp - 1536]
	vmovss xmm1, dword ptr [rbp - 1532]
	vmovss xmm2, dword ptr [rbp - 64]
	vmovss dword ptr [rbp - 112], xmm0
	vmovss dword ptr [rbp - 48], xmm1
	push 5
	pop rdi
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovss xmm4, dword ptr [rip + int_23ff64]
	call add_zombie_explosion
	vmovss xmm0, dword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rbp - 64]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vxorps xmm4, xmm4, xmm4
	mov edi, r15d
	call add_zombie_explosion
.L7f1f8:
	mov rdi, r12
	vzeroupper
	call remove_entity_from_world
.L7f203:
	and qword ptr [r14 + r13 - 20], 0
.L7f209:
	add r14, 24
	jmp .L7f0dc
.L7f212:
	inc ebx
	jmp .L7f209
.L7f216:
	cmp dword ptr [rip + peds_int_2ef240], 0
	je .L7f9bf
	mov eax, dword ptr [rip + chaos_phase_started_at]
	cmp ebx, 5
	jg .L7f7d5
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 46
	jb .L7f7d5
	lea r14, [rbp - 464]
	lea rbx, [rbp - 512]
	mov rdi, r14
	mov rsi, rbx
	vzeroupper
	call random_direction_2d
	lea r15, [rbp - 256]
	lea r12, [rbp - 472]
	mov rdi, r15
	mov rsi, r12
	call random_direction_2d
	push 26
	pop rdi
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm1, dword ptr [r15]
	vmovss xmm3, dword ptr [rip + int_240238]
	vmovss xmm4, dword ptr [r14]
	vmovss xmm2, dword ptr [r12]
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd18]
	xor eax, eax
	vfmadd213ss xmm1, xmm0, dword ptr [rbp - 80]
	vfmadd213ss xmm2, xmm0, dword ptr [rbp - 76]
	vmovss xmm0, dword ptr [rbp - 72]
	vaddss xmm5, xmm0, dword ptr [rip + int_2402dc]
	vsubss xmm0, xmm0, xmm5
	vfmadd132ss xmm4, xmm1, xmm3
	vfmadd132ss xmm3, xmm2, dword ptr [rbx]
	vsubss xmm1, xmm1, xmm4
	vmovss dword ptr [rbp - 1536], xmm4
	vmovss dword ptr [rbp - 224], xmm1
	vsubss xmm2, xmm2, xmm3
	vmovss dword ptr [rbp - 1532], xmm3
	vmovss dword ptr [rbp - 1528], xmm5
	vmovss dword ptr [rbp - 220], xmm2
	vmulss xmm2, xmm2, xmm2
	vmovss dword ptr [rbp - 216], xmm0
	vfmadd231ss xmm2, xmm1, xmm1
	vmovss xmm1, dword ptr [rip + int_2402d4]
	vfmadd231ss xmm2, xmm0, xmm0
	vsqrtss xmm0, xmm2, xmm2
	vaddss xmm0, xmm0, dword ptr [rip + int_2403c8]
.L7f32a:
	cmp rax, 3
	je .L7f781
	vmovss xmm2, dword ptr [rbp + 4*rax - 224]
	vdivss xmm2, xmm2, xmm0
	vmulss xmm2, xmm2, xmm1
	vmovss dword ptr [rbp + 4*rax - 224], xmm2
	inc rax
	jmp .L7f32a
.L7f353:
	lea rbx, [rbp - 1536]
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 432]
	mov rsi, rbx
	vmovaps xmmword ptr [rbx + 16], xmm0
	call get_ped_vehicle
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov rdi, rbx
	mov r15, rax
	call get_entity_from_handle
	xor r12d, r12d
	lea r14, [rbp - 80]
	mov qword ptr [rbp - 144], rax
.L7f395:
	cmp r12d, 599
	ja .L7f41b
	cmp dword ptr [rip + changed_ped_flag_count], 96
	jge .L7f41b
	mov edi, r12d
	call get_ped_by_pool_index
	test rax, rax
	je .L7f413
	mov r13, rax
	cmp rax, r15
	je .L7f413
	cmp byte ptr [r13 + 48], 3
	jne .L7f413
	vmovss xmm0, dword ptr [rbp - 64]
	mov rdi, r13
	mov rsi, r14
	call is_entity_within_radius
	test eax, eax
	je .L7f413
	xor ebx, ebx
.L7f3d9:
	cmp rbx, 1024
	je .L7f40b
	mov rdi, qword ptr [rip + chaos_position_list]
	cmp qword ptr [rdi + rbx], 0
	jne .L7f3f8
	cmp qword ptr [rdi + rbx + 8], 0
	je .L7f405
.L7f3f8:
	add rdi, rbx
	call get_entity_from_handle
	cmp rax, r13
	je .L7f413
.L7f405:
	add rbx, 32
	jmp .L7f3d9
.L7f40b:
	mov rdi, r13
	call set_tracked_entity_flags
.L7f413:
	inc r12d
	jmp .L7f395
.L7f41b:
	mov edi, GAME_DC27180
	call read_game_global_pointer
	mov edi, GAME_EB99520
	mov r12, rax
	call read_game_global_pointer
	test r12, r12
	je .L7f43e
	mov rbx, qword ptr [r12 + 32]
	jmp .L7f440
.L7f43e:
	xor ebx, ebx
.L7f440:
	test rax, rax
	je .L7f44f
	mov rcx, qword ptr [rax + 32]
	mov qword ptr [rbp - 48], rcx
	jmp .L7f457
.L7f44f:
	mov qword ptr [rbp - 48], 0
.L7f457:
	mov qword ptr [rbp - 176], rax
	test rbx, rbx
	je .L7f46a
	mov r14d, dword ptr [r12 + 12]
	jmp .L7f46d
.L7f46a:
	xor r14d, r14d
.L7f46d:
	xor r15d, r15d
.L7f470:
	mov ecx, dword ptr [rip + changed_ped_flag_count]
	cmp r15, r14
	jae .L7f4d8
	cmp ecx, 96
	jge .L7f4d8
	mov eax, dword ptr [rbx + 4*r15]
	not eax
	test eax, 131071
	jne .L7f4d3
	mov r13d, dword ptr [r12 + 8]
	imul r13, r15
	add r13, qword ptr [r12]
	cmp byte ptr [r13 + 48], 2
	jne .L7f4d3
	cmp r13, qword ptr [rbp - 144]
	je .L7f4d3
	vmovss xmm0, dword ptr [rbp - 64]
	mov rdi, r13
	lea rsi, [rbp - 80]
	call is_entity_within_radius
	test eax, eax
	je .L7f4d3
	mov rdi, r13
	call get_ped_exclusion_reason
	test eax, eax
	jne .L7f4d3
	mov rdi, r13
	call set_tracked_entity_flags
.L7f4d3:
	inc r15
	jmp .L7f470
.L7f4d8:
	cmp qword ptr [rbp - 48], 0
	je .L7f570
	mov r15, qword ptr [rbp - 176]
	mov ebx, dword ptr [r15 + 12]
	test ebx, ebx
	je .L7f570
	mov r13d, ebx
	xor r14d, r14d
	shr r13d, 2
.L7f4fc:
	cmp r14d, r13d
	ja .L7f570
	cmp ecx, 96
	jge .L7f570
	mov eax, dword ptr [rip + peds_int_2ef17c]
	xor edx, edx
	lea ecx, [rax + 1]
	mov dword ptr [rip + peds_int_2ef17c], ecx
	div ebx
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax + 4*rdx]
	not eax
	test eax, 131071
	jne .L7f565
	mov r12d, dword ptr [r15 + 8]
	imul r12, rdx
	add r12, qword ptr [r15]
	cmp byte ptr [r12 + 48], 4
	jne .L7f565
	mov rdi, r12
	call can_control_entity
	test eax, eax
	je .L7f565
	vmovss xmm0, dword ptr [rbp - 64]
	mov rdi, r12
	lea rsi, [rbp - 80]
	call is_entity_within_radius
	test eax, eax
	je .L7f565
	mov rdi, r12
	call set_tracked_entity_flags
.L7f565:
	mov ecx, dword ptr [rip + changed_ped_flag_count]
	inc r14d
	jmp .L7f4fc
.L7f570:
	vmovss xmm0, dword ptr [rbp - 72]
	lea rbx, [rbp - 512]
	xor r14d, r14d
	vaddss xmm0, xmm0, dword ptr [rip + int_2405d4]
	mov dword ptr [rbx], 2
	vmovss dword ptr [rbp - 64], xmm0
	push 1
	pop rax
	vxorps xmm0, xmm0, xmm0
	lea r12, [rbp - 320]
	mov dword ptr [rbp - 144], eax
.L7f5a6:
	cmp r14d, ecx
	jge .L7edd0
	cmp dword ptr [rbp - 112], 0
	je .L7edd0
	mov eax, dword ptr [rip + peds_int_2ef180]
	lea edx, [rax + 1]
	mov dword ptr [rip + peds_int_2ef180], edx
	xor edx, edx
	div ecx
	mov rax, qword ptr [rip + changed_ped_flag_list]
	movsxd rcx, edx
	imul r13, rcx, 24
	mov r15, qword ptr [rax + r13]
	vmovups ymmword ptr [rbp - 416], ymm0
	mov ecx, dword ptr [r15 + 156]
	cmp ecx, dword ptr [rax + r13 + 8]
	jne .L7f768
	vmovss xmm1, dword ptr [r15 + 120]
	vucomiss xmm1, dword ptr [rbp - 64]
	ja .L7f768
	mov rdi, r15
	mov rsi, r12
	mov rdx, rbx
	vmovss dword ptr [rbp - 48], xmm1
	vzeroupper
	call get_entity_handle_limited
	test eax, eax
	je .L7f757
	mov rax, qword ptr [rip + changed_ped_flag_list]
	dec dword ptr [rbp - 112]
	cmp byte ptr [rax + r13 + 12], 3
	jne .L7f6ea
	vmovaps xmm0, xmmword ptr [rbp - 320]
	mov edi, NATIVE_IS_PED_RAGDOLL
	lea rsi, [rbp - 224]
	vmovaps xmmword ptr [rbp - 224], xmm0
	push 2
	pop rdx
	lea rcx, [rbp - 416]
	call call_native_guarded
	test byte ptr [rbp - 416], 1
	jne .L7f6ea
	cmp dword ptr [rbp - 144], 0
	je .L7f6de
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov rax, qword ptr [rip + changed_ped_flag_list]
	sub ecx, dword ptr [rax + r13 + 20]
	cmp ecx, 91
	jb .L7f776
	mov ecx, dword ptr [rip + menu_frame_counter]
	add rax, r13
	mov rdi, r15
	lea rsi, [rbp - 464]
	mov dword ptr [rax + 20], ecx
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rip + int_23ff64]
	vmovss xmm2, dword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rbp - 460]
	vxorps xmm3, xmm3, xmm3
	vaddss xmm0, xmm0, dword ptr [rbp - 464]
	vaddss xmm2, xmm2, dword ptr [rip + int_23ffc8]
	call add_explosion_at_position
.L7f6de:
	mov dword ptr [rbp - 144], 0
	jmp .L7f751
.L7f6ea:
	push 11
	pop r15
	mov edi, r15d
	call get_random_below_1049e0
	vmovss xmm1, dword ptr [rip + int_23ff7c]
	mov eax, eax
	vmovss xmm2, dword ptr [rip + int_240764]
	mov edi, r15d
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, xmm1
	vmulss xmm0, xmm0, xmm2
	vmovss dword ptr [rbp - 48], xmm0
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm2, dword ptr [rip + int_23ff68]
	mov rdi, r12
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff7c]
	vmulss xmm1, xmm0, dword ptr [rip + int_240764]
	vmovss xmm0, dword ptr [rbp - 48]
	push 1
	pop rsi
	call set_entity_velocity
.L7f751:
	vxorps xmm0, xmm0, xmm0
	jmp .L7f768
.L7f757:
	cmp dword ptr [rbp - 512], 0
	vxorps xmm0, xmm0, xmm0
	je .L7edd0
.L7f768:
	mov ecx, dword ptr [rip + changed_ped_flag_count]
	inc r14d
	jmp .L7f5a6
.L7f776:
	push 1
	pop rax
	mov dword ptr [rbp - 144], eax
	jmp .L7f751
.L7f781:
	push 4
	pop rdi
	call get_random_below_1049e0
	mov eax, eax
	lea rcx, [rip + peds_data_2452e0]
	lea rdi, [rip + aMeteor]
	mov rbx, qword ptr [rcx + 8*rax]
	call translate_text
	lea rsi, [rbp - 1536]
	lea rdx, [rbp - 224]
	mov rdi, rbx
	xor ecx, ecx
	mov r8, rax
	call queue_object_spawn
	test eax, eax
	je .L7f7cf
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + chaos_phase_started_at], eax
	jmp .L7f7d5
.L7f7cf:
	mov eax, dword ptr [rip + chaos_phase_started_at]
.L7f7d5:
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 150
	ja .L7f9bf
	mov edi, GAME_EB99520
	vzeroupper
	call read_game_global_pointer
	test rax, rax
	je .L7f9bf
	mov rsi, qword ptr [rax + 32]
	test rsi, rsi
	je .L7f9bf
	mov edi, dword ptr [rax + 12]
	lea ecx, [rdi - 65536]
	cmp ecx, 4294901761
	jb .L7f9bf
	mov rcx, qword ptr [rax]
	mov eax, dword ptr [rax + 8]
	mov ebx, dword ptr [rip + peds_int_2ef248]
	mov r8d, edi
	xor r14d, r14d
	mov qword ptr [rbp - 48], rsi
	mov qword ptr [rbp - 144], rdi
	shr r8d, 2
	inc r8d
	mov dword ptr [rbp - 176], r8d
	mov qword ptr [rbp - 64], rcx
	lea rcx, [rbp - 80]
	mov qword ptr [rbp - 112], rax
	vmovss xmm0, dword ptr [rcx + 8]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fc14]
	vmovss dword ptr [rbp - 120], xmm0
.L7f86a:
	cmp r14d, r8d
	je .L7f9b9
	mov eax, ebx
	xor edx, edx
	div edi
	mov r15d, edx
	mov eax, dword ptr [rsi + 4*r15]
	not eax
	test eax, 131071
	jne .L7f9af
	imul r15, qword ptr [rbp - 112]
	add r15, qword ptr [rbp - 64]
	cmp byte ptr [r15 + 48], 4
	jne .L7f9af
	mov r12, qword ptr [r15 + 32]
	mov rdi, r12
	call is_valid_pointer
	mov r8d, dword ptr [rbp - 176]
	mov rdi, qword ptr [rbp - 144]
	mov rsi, qword ptr [rbp - 48]
	test eax, eax
	je .L7f9af
	xor eax, eax
.L7f8c9:
	lea rcx, [rax + 24]
	cmp rcx, 168
	je .L7f8e4
	cmp qword ptr [rax + r13], r15
	mov rax, rcx
	jne .L7f8c9
	jmp .L7f9af
.L7f8e4:
	mov rax, qword ptr [r12 + 96]
	movabs rcx, -5073427267871474711
	cmp rax, rcx
	je .L7f929
	movabs rcx, -2612452000547071884
	cmp rax, rcx
	je .L7f929
	movabs rcx, 8617065336827190955
	cmp rax, rcx
	je .L7f929
	movabs rcx, 3730537662151568961
	cmp rax, rcx
	jne .L7f9af
.L7f929:
	vmovss xmm1, dword ptr [r15 + 120]
	vmovss xmm0, dword ptr [rbp - 120]
	vucomiss xmm0, xmm1
	ja .L7f9af
	vmovss xmm0, dword ptr [rip + int_23fd88]
	mov rdi, r15
	lea rsi, [rbp - 80]
	vmovss dword ptr [rbp - 88], xmm1
	call is_entity_within_radius
	vmovss xmm0, dword ptr [rbp - 88]
	mov r8d, dword ptr [rbp - 176]
	mov rdi, qword ptr [rbp - 144]
	mov rsi, qword ptr [rbp - 48]
	test eax, eax
	je .L7f9af
	xor ecx, ecx
.L7f970:
	lea rax, [rcx + 24]
	cmp rax, 168
	je .L7f9af
	cmp qword ptr [rcx + r13], 0
	mov rcx, rax
	jne .L7f970
	mov qword ptr [rax + r13 - 24], r15
	mov ecx, dword ptr [r15 + 156]
	mov dword ptr [rax + r13 - 16], ecx
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + r13 - 12], ecx
	vmovss dword ptr [rax + r13 - 8], xmm0
	and dword ptr [rax + r13 - 4], 0
.L7f9af:
	inc ebx
	inc r14d
	jmp .L7f86a
.L7f9b9:
	mov dword ptr [rip + peds_int_2ef248], ebx
.L7f9bf:
	cmp dword ptr [rip + peds_int_2ef190], 0
	je .L7fa96
	mov eax, dword ptr [rip + menu_frame_counter]
	push 45
	pop rcx
	xor edx, edx
	div ecx
	test edx, edx
	jne .L7fa96
	push 11
	pop rbx
	mov edi, ebx
	vzeroupper
	call get_random_below_1049e0
	mov edi, ebx
	mov r14d, eax
	call get_random_below_1049e0
	vmovsd xmm0, qword ptr [rbp - 80]
	mov eax, eax
	mov dword ptr [rbp - 216], 3212836864
	and qword ptr [rbp - 224], 0
	vcvtsi2ss xmm1, xmm15, rax
	mov eax, r14d
	vcvtsi2ss xmm2, xmm15, rax
	vinsertps xmm1, xmm2, xmm1, 16
	vbroadcastss xmm2, dword ptr [rip + int_23ff7c]
	vaddps xmm0, xmm0, xmm1
	vaddps xmm0, xmm0, xmm2
	vmovlps qword ptr [rbp - 1536], xmm0
	vmovss xmm0, dword ptr [rbp - 72]
	vaddss xmm0, xmm0, dword ptr [rip + int_240a0c]
	vmovss dword ptr [rbp - 1528], xmm0
	cmp dword ptr [rip + int_2cad60], 0
	jle .L7fa63
	mov ebx, dword ptr [rip + int_2cad60]
	jmp .L7fa68
.L7fa63:
	mov ebx, 1000
.L7fa68:
	lea rdi, [rip + aMoneyRain]
	call translate_text
	movabs rdi, -3707818444507414131
	lea rsi, [rbp - 1536]
	lea rdx, [rbp - 224]
	mov ecx, ebx
	mov r8, rax
	call queue_object_spawn
.L7fa96:
	xor r14d, r14d
	xor r15d, r15d
	xor r12d, r12d
.L7fa9f:
	cmp r12, 16
	je .L7fb7b
	mov rdi, qword ptr [rip + chaos_ped_pair_list]
	cmp qword ptr [rdi + r14], 0
	jne .L7fac3
	cmp qword ptr [rdi + r14 + 8], 0
	je .L7fb6b
.L7fac3:
	add rdi, r14
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L7fb14
	cmp byte ptr [rax + 48], 2
	jne .L7fb14
	cmp dword ptr [rip + is_zombie_spread_throttled], 0
	je .L7faef
	mov eax, dword ptr [rip + menu_frame_counter]
	xor eax, r12d
	test al, 7
	jne .L7fb2e
.L7faef:
	mov rdi, qword ptr [rip + chaos_ped_pair_list]
	add rdi, r14
	cmp dword ptr [rip + is_zombie_spread_throttled], 0
	je .L7fb27
	bt dword ptr [rip + menu_frame_counter], 3
	mov esi, 0
	adc esi, 1
	jmp .L7fb29
.L7fb14:
	mov rax, qword ptr [rip + chaos_ped_pair_list]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rax + r14], xmm0
	jmp .L7fb6b
.L7fb27:
	xor esi, esi
.L7fb29:
	call set_ped_movement_override
.L7fb2e:
	mov rbx, qword ptr [rip + chaos_ped_pair_list]
	cmp dword ptr [rip + is_zombie_spread_throttled], 0
	je .L7fb61
	mov eax, dword ptr [rip + menu_frame_counter]
	add rbx, r14
	shr eax, 4
	add eax, r15d
	imul edi, eax, 85
	call get_squared_rainbow_color
	mov rdi, rbx
	mov esi, eax
	call mark_vehicle_custom_record
	jmp .L7fb6b
.L7fb61:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + r14], xmm0
.L7fb6b:
	inc r12
	add r14, 16
	add r15d, 5
	jmp .L7fa9f
.L7fb7b:
	cmp dword ptr [rip + is_zombie_spread_throttled], 0
	je .L7fb99
	mov eax, dword ptr [rip + menu_frame_counter]
	push 10
	pop rcx
	xor edx, edx
	div ecx
	test edx, edx
	je .L802fb
.L7fb99:
	mov edi, GAME_DC27180
	vzeroupper
	call read_game_global_pointer
	mov edi, GAME_E0DBCB0
	mov r14, rax
	call read_game_global_pointer
	mov qword ptr [rbp - 64], rax
	test r14, r14
	je .L7fbcb
	mov rdx, qword ptr [r14 + 32]
	test rdx, rdx
	je .L7fbcb
	mov ebx, dword ptr [r14 + 12]
	jmp .L7fbcf
.L7fbcb:
	xor edx, edx
	xor ebx, ebx
.L7fbcf:
	cmp dword ptr [rip + peds_int_2ef250], 0
	je .L7fbe1
	test ebx, ebx
	jne .L7fbf8
	jmp .L7ffe0
.L7fbe1:
	cmp dword ptr [rip + peds_int_2ef254], 0
	setne al
	test ebx, ebx
	setne cl
	test al, cl
	je .L7ffe0
.L7fbf8:
	cmp ebx, 4097
	setb al
	cmp qword ptr [rbp - 64], 0
	setne cl
	and cl, al
	cmp cl, 1
	jne .L7ffe0
	lea r13, [rbp - 1536]
	vxorps xmm0, xmm0, xmm0
	lea r15, [rbp - 416]
	lea rax, [rbp - 320]
	lea rdi, [rbp - 432]
	mov qword ptr [rbp - 112], rdx
	vmovaps xmmword ptr [r13 + 16], xmm0
	vxorps xmm0, xmm0, xmm0
	mov rsi, r13
	vmovups ymmword ptr [r15], ymm0
	vmovups ymmword ptr [rax], ymm0
	vmovups ymmword ptr [rbp - 224], ymm0
	vzeroupper
	call get_ped_vehicle
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	mov rcx, r15
	xor r12d, r12d
	call call_native_guarded
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	lea rcx, [rbp - 320]
	call call_native_guarded
	mov rdi, r13
	call get_entity_from_handle
	lea rdi, [rbp - 416]
	mov r15, rax
	call get_entity_from_handle
	lea rdi, [rbp - 320]
	mov qword ptr [rbp - 152], rax
	call get_entity_from_handle
	mov qword ptr [rbp - 184], rax
	vxorps xmm0, xmm0, xmm0
	cmp dword ptr [rip + peds_int_2ef254], 0
	mov qword ptr [rbp - 88], r15
	vmovss dword ptr [rbp - 192], xmm0
	vmovss dword ptr [rbp - 272], xmm0
	vmovss dword ptr [rbp - 188], xmm0
	setne al
	test r15, r15
	setne cl
	and cl, al
	cmp cl, 1
	jne .L7fd48
	vmovaps xmm0, xmmword ptr [rbp - 1536]
	lea rsi, [rbp - 464]
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	push 3
	pop rdx
	lea r13, [rbp - 224]
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rcx, r13
	call call_native_guarded
	vmovss xmm0, dword ptr [r13]
	vmovss xmm2, dword ptr [r13 + 4]
	vmovss xmm1, dword ptr [r13 + 8]
	vmovss dword ptr [rbp - 188], xmm0
	vmovss dword ptr [rbp - 272], xmm2
	vmovss dword ptr [rbp - 192], xmm1
.L7fd48:
	vmovss xmm0, dword ptr [rbp - 80]
	lea rax, [rbp - 256]
	mov dword ptr [rax], 2
	vmovss dword ptr [rbp - 144], xmm0
	vmovss xmm0, dword ptr [rbp - 76]
	vmovss dword ptr [rbp - 176], xmm0
	push 6
	pop r15
	vmovss xmm0, dword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 112]
	mov qword ptr [rbp - 48], r14
	vmovss dword ptr [rbp - 120], xmm0
.L7fd85:
	cmp r12d, ebx
	jae .L7ffe0
	test r15d, r15d
	je .L7ffe0
	mov eax, dword ptr [rip + peds_int_2ef24c]
	xor edx, edx
	lea ecx, [rax + 1]
	mov dword ptr [rip + peds_int_2ef24c], ecx
	div ebx
	mov eax, dword ptr [rsi + 4*rdx]
	not eax
	test eax, 131071
	jne .L7fea7
	mov r13d, dword ptr [r14 + 8]
	imul r13, rdx
	add r13, qword ptr [r14]
	cmp byte ptr [r13 + 48], 2
	jne .L7fea7
	mov rdi, r13
	lea rsi, [rbp - 512]
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbp - 512]
	vsubss xmm3, xmm0, dword ptr [rbp - 144]
	vmovss xmm0, dword ptr [rbp - 508]
	vsubss xmm2, xmm0, dword ptr [rbp - 176]
	vmovss xmm0, dword ptr [r13 + 120]
	vsubss xmm1, xmm0, dword ptr [rbp - 120]
	vmovss xmm0, dword ptr [rip + int_24076c]
	cmp dword ptr [rip + peds_int_2ef254], 0
	setne al
	vmulss xmm4, xmm2, xmm2
	vfmadd231ss xmm4, xmm3, xmm3
	vfmadd231ss xmm4, xmm1, xmm1
	vucomiss xmm0, xmm4
	seta r14b
	and r14b, al
	jne .L7fe4e
	cmp dword ptr [rip + peds_int_2ef250], 0
	je .L7fe9f
	vmovss xmm0, dword ptr [rip + int_2407f4]
	vucomiss xmm0, xmm4
	jbe .L7fe9f
.L7fe4e:
	vmovss dword ptr [rbp - 280], xmm4
	vmovss dword ptr [rbp - 288], xmm3
	vmovss dword ptr [rbp - 264], xmm2
	vmovss dword ptr [rbp - 336], xmm1
	mov rdi, r13
	push 1
	pop rsi
	mov rdx, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 184]
	mov r8, qword ptr [rbp - 88]
	mov r9, qword ptr [rbp - 152]
	call is_ped_allowed_target
	test eax, eax
	je .L7fe9f
	mov rdi, r13
	call is_known_vehicle_model
	test eax, eax
	je .L7feaf
.L7fe9f:
	mov r14, qword ptr [rbp - 48]
.L7fea3:
	mov rsi, qword ptr [rbp - 112]
.L7fea7:
	inc r12d
	jmp .L7fd85
.L7feaf:
	test r14b, r14b
	jne .L7fec5
	mov rdi, r13
	xor esi, esi
	call get_vehicle_seat_occupant
	cmp eax, 131071
	je .L7fe9f
.L7fec5:
	mov rdi, r13
	lea rsi, [rbp - 464]
	lea rdx, [rbp - 256]
	call get_entity_handle_limited
	test eax, eax
	je .L7fe9f
	test r14b, r14b
	je .L7ff94
	vsqrtss xmm0, xmm15, dword ptr [rbp - 280]
	vmovss xmm1, dword ptr [rip + int_23ff6c]
	vxorps xmm3, xmm3, xmm3
	vmovss xmm4, dword ptr [rbp - 336]
	vmovss xmm6, dword ptr [rip + int_23fe10]
	vmovss xmm5, dword ptr [rip + int_23fd10]
	lea rdi, [rbp - 464]
	vaddss xmm2, xmm0, dword ptr [rip + int_2403c8]
	vaddss xmm0, xmm2, dword ptr [rip + int_23ff7c]
	vmulss xmm0, xmm0, dword ptr [rip + int_240034]
	vdivss xmm4, xmm4, xmm2
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm3
	vandnps xmm3, xmm0, xmm1
	vmovss xmm0, dword ptr [rbp - 288]
	vmovss xmm1, dword ptr [rbp - 264]
	vfnmadd213ss xmm4, xmm3, dword ptr [rbp - 192]
	vdivss xmm0, xmm0, xmm2
	vdivss xmm1, xmm1, xmm2
	vcmpltss xmm2, xmm6, xmm2
	vandps xmm2, xmm2, xmm5
	vfnmadd213ss xmm0, xmm3, dword ptr [rbp - 188]
	vfnmadd213ss xmm1, xmm3, dword ptr [rbp - 272]
	vaddss xmm2, xmm2, xmm4
	push 1
	pop rsi
	call set_entity_velocity
	dec r15d
	jmp .L7fe9f
.L7ff94:
	lea rdi, [rbp - 464]
	call get_entity_speed
	vucomiss xmm0, dword ptr [rip + int_2407dc]
	mov r14, qword ptr [rbp - 48]
	jbe .L7fea3
	vmovss xmm1, dword ptr [rip + int_2400c4]
	vucomiss xmm1, xmm0
	jbe .L7fea3
	vmovss xmm0, dword ptr [rip + int_2407dc]
	lea rdi, [rbp - 464]
	call boost_vehicle_forward
	dec r15d
	jmp .L7fea3
.L7ffe0:
	xor r13d, r13d
	cmp dword ptr [rip + wound_healing_mode], 0
	js .L7fffe
	mov eax, dword ptr [rip + wound_healing_mode]
	cmp eax, 2
	jg .L7fffe
	mov r13d, dword ptr [rip + wound_healing_mode]
.L7fffe:
	mov rax, qword ptr [rip + zombie_shared_counter]
	mov ecx, dword ptr [rax]
	cmp r13d, ecx
	je .L80097
	test ecx, ecx
	je .L8004b
	vmovss xmm0, dword ptr [rax + 4]
	vmovss dword ptr [GAME_DB733F4], xmm0
	vmovss xmm0, dword ptr [rax + 8]
	vmovss dword ptr [GAME_D1C6644], xmm0
	mov al, byte ptr [rax + 12]
	mov byte ptr [GAME_DB733F8], al
	mov rax, qword ptr [rip + zombie_shared_counter]
	mov al, byte ptr [rax + 13]
	mov byte ptr [GAME_DB733F9], al
.L8004b:
	xor ebx, ebx
	xor r14d, r14d
.L80050:
	cmp rbx, 32
	je .L8008d
	mov rax, qword ptr [rip + zombie_entry_list]
	cmp qword ptr [rax + r14], 0
	je .L80084
	mov edi, ebx
	call is_zombie_entry_valid
	test eax, eax
	je .L80078
	mov edi, ebx
	xor esi, esi
	call set_zombie_config_flags
.L80078:
	mov rax, qword ptr [rip + zombie_entry_list]
	and qword ptr [rax + r14], 0
.L80084:
	inc rbx
	add r14, 40
	jmp .L80050
.L8008d:
	mov rax, qword ptr [rip + zombie_shared_counter]
	mov dword ptr [rax], r13d
.L80097:
	test r13d, r13d
	je .L80347
	xor ecx, ecx
	cmp r13d, 1
	lea rdx, [rip + peds_data_242c88]
	vmovss xmm1, dword ptr [GAME_DB733F4]
	sete cl
	vmovss xmm0, dword ptr [rdx + 4*rcx]
	vucomiss xmm1, xmm0
	jne .L800f4
	jp .L800f4
	vmovss xmm1, dword ptr [GAME_D1C6644]
	vucomiss xmm1, xmm0
	jne .L800f4
	jp .L800f4
	mov cl, byte ptr [GAME_DB733F8]
	cmp r13d, 1
	sete dl
	cmp cl, dl
	jne .L800f4
	mov dl, byte ptr [GAME_DB733F9]
	cmp dl, cl
	je .L8014a
.L800f4:
	vmovss xmm1, dword ptr [GAME_DB733F4]
	cmp r13d, 1
	vmovss dword ptr [rax + 4], xmm1
	vmovss xmm1, dword ptr [GAME_D1C6644]
	vmovss dword ptr [rax + 8], xmm1
	mov cl, byte ptr [GAME_DB733F8]
	mov byte ptr [rax + 12], cl
	mov cl, byte ptr [GAME_DB733F9]
	mov byte ptr [rax + 13], cl
	vmovss dword ptr [GAME_D1C6644], xmm0
	vmovss dword ptr [GAME_DB733F4], xmm0
	sete byte ptr [GAME_DB733F9]
	sete byte ptr [GAME_DB733F8]
.L8014a:
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov edi, GAME_B4F6398
	mov qword ptr [rbp - 112], rax
	call read_game_global_pointer
	mov qword ptr [rbp - 120], rax
	cmp r13d, 1
	jne .L802b3
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 76]
	xor ebx, ebx
	vmovss dword ptr [rbp - 48], xmm0
	vmovss dword ptr [rbp - 144], xmm1
	push 4
	pop r14
	mov dword ptr [rbp - 64], r14d
.L80191:
	cmp ebx, 31
	ja .L802b3
	cmp dword ptr [rbp - 64], 0
	je .L802b3
	mov rax, qword ptr [rip + zombie_shared_counter]
	mov r12d, dword ptr [rax + 16]
	lea ecx, [r12 + 1]
	and r12d, 31
	mov dword ptr [rax + 16], ecx
	imul r15, r12, 40
	mov rax, qword ptr [rip + zombie_entry_list]
	cmp qword ptr [rax + r15], 0
	je .L802ac
	mov edi, r12d
	mov r14d, r13d
	call is_zombie_entry_valid
	mov r13, qword ptr [rip + zombie_entry_list]
	add r13, r15
	test eax, eax
	je .L80242
	mov rdi, qword ptr [r13]
	lea rsi, [rbp - 320]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 316]
	vmovss xmm0, dword ptr [rbp - 320]
	vsubss xmm1, xmm1, dword ptr [rbp - 144]
	vsubss xmm0, xmm0, dword ptr [rbp - 48]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_23fd70]
	jbe .L80249
	mov edi, r12d
	xor esi, esi
	call set_zombie_config_flags
	mov rax, qword ptr [rip + zombie_entry_list]
	and qword ptr [rax + r15], 0
	jmp .L802a9
.L80242:
	and qword ptr [r13], 0
	jmp .L802a9
.L80249:
	mov rax, qword ptr [r13 + 16]
	dec dword ptr [rbp - 64]
	lea r15, [rbp - 1536]
	mov edi, NATIVE_CLEAR_PED_BLOOD_DAMAGE
	mov rsi, r15
	mov qword ptr [rbp - 1536], rax
	mov rax, qword ptr [r13 + 24]
	mov qword ptr [rbp - 1528], rax
	mov qword ptr [rbp - 1520], 17
	and qword ptr [rbp - 1512], 0
	push 2
	pop rdx
	lea r12, [rbp - 416]
	mov rcx, r12
	call call_native_guarded
	mov edi, NATIVE_CLEAR_PED_DAMAGE_DECAL_BY_ZONE
	mov rsi, r15
	push 4
	pop rdx
	mov rcx, r12
	call call_native_guarded
.L802a9:
	mov r13d, r14d
.L802ac:
	inc ebx
	jmp .L80191
.L802b3:
	test dword ptr [rip + menu_frame_counter], 3
	jne .L80347
	mov dword ptr [rbp - 464], 1
	push -1
	pop rbx
	mov rax, qword ptr [rip + zombie_entry_list]
	xor ecx, ecx
	xor edx, edx
.L802db:
	cmp r13d, 1
	jne .L8032c
	cmp rdx, 31
	ja .L8032c
	test ebx, ebx
	jns .L8032c
	cmp rcx, qword ptr [rax]
	sbb ebx, ebx
	add rax, 40
	or ebx, edx
	inc rdx
	jmp .L802db
.L802fb:
	mov rax, qword ptr [rip + chaos_ped_pair_list]
	xor ecx, ecx
	add rax, 8
	push -1
	pop rdx
.L8030b:
	cmp rcx, 15
	ja .L80359
	test edx, edx
	jns .L80359
	cmp qword ptr [rax - 8], 0
	jne .L80323
	cmp qword ptr [rax], 0
	cmove edx, ecx
.L80323:
	inc rcx
	add rax, 16
	jmp .L8030b
.L8032c:
	test ebx, ebx
	sets dl
	xor eax, eax
	cmp r13d, 1
	sete cl
	cmp r13d, 2
	setne sil
	test sil, dl
	je .L80382
.L80347:
	add rsp, 1496
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L80359:
	mov dword ptr [rbp - 112], edx
	test edx, edx
	js .L8053a
	lea rdi, [rbp - 1536]
	vzeroupper
	call get_nearby_vehicle_handles
	mov ecx, eax
	sar ecx, 31
	andn r15d, ecx, eax
	jmp .L8053d
.L80382:
	vmovss xmm1, dword ptr [rbp - 80]
	mov al, cl
	lea rdx, [rip + peds_data_244510]
	vmovss xmm2, dword ptr [rbp - 76]
	xor r15d, r15d
	vmovss xmm0, dword ptr [rdx + 4*rax]
	vmovss dword ptr [rbp - 48], xmm1
	vmovss xmm1, dword ptr [rbp - 72]
	vmovss dword ptr [rbp - 144], xmm2
	vmovss dword ptr [rbp - 64], xmm0
	vmovss dword ptr [rbp - 176], xmm1
	push 1
	pop rax
	mov dword ptr [rbp - 88], eax
.L803c2:
	cmp r15d, 601
	je .L80347
	mov r14, qword ptr [rbp - 112]
	test r15d, r15d
	je .L803e4
	lea edi, [r15 - 1]
	call get_ped_by_pool_index
	mov r14, rax
.L803e4:
	test r14, r14
	je .L80532
	test r15d, r15d
	setne al
	cmp r14, qword ptr [rbp - 112]
	sete cl
	cmp byte ptr [r14 + 48], 3
	jne .L80532
	and al, cl
	jne .L80532
	mov r12d, dword ptr [r14 + 156]
	mov rdi, r14
	lea rsi, [rbp - 224]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 220]
	vmovss xmm0, dword ptr [rbp - 224]
	vmovss xmm2, dword ptr [r14 + 120]
	vsubss xmm1, xmm1, dword ptr [rbp - 144]
	vsubss xmm0, xmm0, dword ptr [rbp - 48]
	vsubss xmm2, xmm2, dword ptr [rbp - 176]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm1, dword ptr [rbp - 64]
	ja .L80532
	mov rdi, r14
	call is_ped_safe_to_use
	test eax, eax
	je .L80532
	cmp r13d, 2
	jne .L804a1
	cmp qword ptr [rbp - 120], 0
	je .L80532
	mov rcx, qword ptr [rbp - 120]
	mov eax, r12d
	and eax, 131071
	mov al, byte ptr [rcx + rax]
	add al, -5
	cmp al, 1
	ja .L80532
.L804a1:
	mov rcx, qword ptr [rip + zombie_entry_list]
	mov al, 1
	xor edx, edx
	add rcx, 8
.L804b0:
	cmp r13d, 1
	jne .L804d7
	cmp rdx, 31
	ja .L804d7
	test al, 1
	je .L804d7
	mov al, 1
	cmp qword ptr [rcx - 8], r14
	jne .L804ce
	cmp dword ptr [rcx], r12d
	setne al
.L804ce:
	inc rdx
	add rcx, 40
	jmp .L804b0
.L804d7:
	mov rcx, qword ptr [rip + zombie_shared_counter]
	xor edx, edx
.L804e0:
	cmp r13d, 2
	jne .L804fd
	cmp rdx, 63
	ja .L804fd
	test al, 1
	je .L804fd
	cmp dword ptr [rcx + 4*rdx + 20], r12d
	setne al
	inc rdx
	jmp .L804e0
.L804fd:
	test al, 1
	je .L80528
	mov rdi, r14
	lea rsi, [rbp - 320]
	lea rdx, [rbp - 464]
	call get_entity_handle_limited
	test eax, eax
	jne .L80707
	mov eax, dword ptr [rbp - 464]
	mov dword ptr [rbp - 88], eax
.L80528:
	cmp dword ptr [rbp - 88], 0
	je .L80347
.L80532:
	inc r15d
	jmp .L803c2
.L8053a:
	xor r15d, r15d
.L8053d:
	xor r12d, r12d
	mov qword ptr [rbp - 64], r15
.L80544:
	cmp r12, r15
	je .L7fb99
	mov rax, r12
	shl rax, 4
	lea rbx, [rbp + rax - 1536]
	mov rdi, rbx
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L805cc
	cmp byte ptr [rax + 48], 2
	mov r14, rax
	jne .L805cc
	mov rdi, r14
	call get_ped_exclusion_reason
	test eax, eax
	jne .L805cc
	mov al, 1
	xor r13d, r13d
	xor r15d, r15d
.L80589:
	cmp r15, 15
	ja .L805c4
	test al, 1
	je .L805c4
	mov rdi, qword ptr [rip + chaos_ped_pair_list]
	cmp qword ptr [rdi + r13], 0
	jne .L805a9
	cmp qword ptr [rdi + r13 + 8], 0
	je .L805c0
.L805a9:
	add rdi, r13
	call get_entity_from_handle
	cmp rax, r14
	setne al
.L805b7:
	inc r15
	add r13, 16
	jmp .L80589
.L805c0:
	mov al, 1
	jmp .L805b7
.L805c4:
	mov r15, qword ptr [rbp - 64]
	test al, 1
	jne .L805d4
.L805cc:
	inc r12
	jmp .L80544
.L805d4:
	movsxd rdx, dword ptr [rbp - 112]
	mov rax, qword ptr [rbx]
	mov rcx, qword ptr [rip + chaos_ped_pair_list]
	shl rdx, 4
	mov qword ptr [rcx + rdx], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rcx + rdx + 8], rax
	jmp .L7fb99
.L805f8:
	lea rbx, [rip + aSetAWaypointOn]
.L805ff:
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
	jmp .L7c417
.L80617:
	vmovss xmm0, dword ptr [rip + int_23fc90]
	lea rsi, [rbp - 1536]
	lea r14, [rbp - 224]
	vmovlhps xmm0, xmm3, xmm0
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], 1
	mov qword ptr [rsi + 24], r14
	push 4
	pop rdx
	lea rbx, [rbp - 416]
	mov edi, NATIVE_TEST_VERTICAL_PROBE_AGAINST_ALL_WATER
	vmovaps xmmword ptr [rbp - 64], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm3
	mov rcx, rbx
	call call_native_guarded
	vmovss xmm0, dword ptr [r14]
	vmovss xmm1, dword ptr [rip + int_24076c]
	vmovss xmm2, dword ptr [rip + int_2405d0]
	vmovaps xmm4, xmmword ptr [rbp - 112]
	vmovaps xmm3, xmmword ptr [rbp - 64]
	mov r8d, dword ptr [rbx]
	vcmpltps xmm1, xmm0, xmm1
	vcmpltps xmm2, xmm2, xmm0
	vmovss dword ptr [rip + chaos_saved_choice], xmm4
	vmovss dword ptr [rip + peds_int_2ef0dc], xmm3
	vandps xmm1, xmm2, xmm1
	vmovd eax, xmm1
	test al, 1
	jne .L806b1
	vmovss xmm0, dword ptr [rbp - 48]
	jmp .L806b9
.L806b1:
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
.L806b9:
	test r8d, r8d
	jne .L806c3
	vmovss xmm0, dword ptr [rbp - 48]
.L806c3:
	vmovss dword ptr [rip + peds_int_2ef0e0], xmm0
	mov dword ptr [rip + chaos_status_text], 1
	and dword ptr [rip + chaos_loop_index], 0
	vcvttss2si esi, xmm4
	vcvttss2si edx, xmm3
	vcvttss2si ecx, xmm0
	lea rdi, [rip + aNukeAtDDDGroun]
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + chaos_wait_until], eax
	xor eax, eax
	call write_log_line
	jmp .L7c4a1
.L80707:
	vmovaps xmm0, xmmword ptr [rbp - 320]
	mov rax, qword ptr [rbp - 320]
	vmovaps xmmword ptr [rbp - 1536], xmm0
	cmp r13d, 2
	jne .L80762
	lea rsi, [rbp - 1536]
	push 2
	pop rdx
	lea rcx, [rbp - 416]
	mov edi, NATIVE_ADD_BLOOD_POOLS_FOR_PED
	call call_native_guarded
	mov rax, qword ptr [rip + zombie_shared_counter]
	mov ecx, dword ptr [rax + 276]
	lea edx, [rcx + 1]
	and ecx, 63
	mov dword ptr [rax + 276], edx
	mov dword ptr [rax + 4*rcx + 20], r12d
	jmp .L80347
.L80762:
	movsxd rcx, ebx
	mov rdx, qword ptr [rip + zombie_entry_list]
	imul r13, rcx, 40
	mov qword ptr [rdx + r13], r14
	mov dword ptr [rdx + r13 + 8], r12d
	mov qword ptr [rdx + r13 + 16], rax
	xor r14d, r14d
	mov rax, qword ptr [rbp - 312]
	mov qword ptr [rdx + r13 + 24], rax
	mov byte ptr [rdx + r13 + 32], 0
	push 3
	pop r15
	lea r12, [rbp - 416]
.L8079e:
	cmp r14, 3
	je .L807ed
	lea rax, [rip + peds_data_27a028]
	mov edi, NATIVE_GET_PED_CONFIG_FLAG
	lea rsi, [rbp - 1536]
	mov edx, r15d
	mov rcx, r12
	movzx eax, byte ptr [r14 + rax]
	mov qword ptr [rbp - 1520], rax
	call call_native_guarded
	mov eax, dword ptr [rbp - 416]
	mov rcx, qword ptr [rip + zombie_entry_list]
	and eax, 1
	shlx rax, rax, r14
	inc r14
	or byte ptr [rcx + r13 + 32], al
	jmp .L8079e
.L807ed:
	push 1
	pop rsi
	mov edi, ebx
	call set_zombie_config_flags
	jmp .L80347
	.size update_world_chaos_options, . - update_world_chaos_options
.endif

// Unsure: tells whether an index into the selected ped list is valid.
.ifndef FROM_C_is_current_ped_marked
	.section .text.is_current_ped_marked,"ax",@progbits
	.globl is_current_ped_marked
	.type is_current_ped_marked,@function
is_current_ped_marked:
	push rbp
	mov rbp, rsp
	call find_marked_ped_index
	test eax, eax
	js .Le175e
	mov ecx, eax
	xor eax, eax
	cmp ecx, dword ptr [rip + marked_prop_count]
	setl al
	jmp .Le1760
.Le175e:
	xor eax, eax
.Le1760:
	pop rbp
	ret
	.size is_current_ped_marked, . - is_current_ped_marked
.endif

// Unsure: checks a per-ped byte in a game table.
.ifndef FROM_C_is_ped_table_value_below_five
	.section .text.is_ped_table_value_below_five,"ax",@progbits
	.globl is_ped_table_value_below_five
	.type is_ped_table_value_below_five,@function
is_ped_table_value_below_five:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	test rbx, rbx
	setne cl
	test rax, rax
	setne dl
	and dl, cl
	xor ecx, ecx
	cmp dl, 1
	jne .Le1948
	mov edx, dword ptr [rbx + 156]
	xor ecx, ecx
	and edx, 131071
	cmp byte ptr [rax + rdx], 5
	setb cl
.Le1948:
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_ped_table_value_below_five, . - is_ped_table_value_below_five
.endif

// Returns the index of a ped in the selected ped list.
.ifndef FROM_C_find_marked_ped_index
	.section .text.find_marked_ped_index,"ax",@progbits
	.globl find_marked_ped_index
	.type find_marked_ped_index,@function
find_marked_ped_index:
	push -1
	pop rax
	test rdi, rdi
	je .Le1e1c
	mov edx, dword ptr [rip + tracked_prop_count]
	mov rcx, qword ptr [rip + tracked_prop_list]
	mov esi, edx
	add rcx, 8272
	sar esi, 31
	andn edx, esi, edx
	xor esi, esi
.Le1e00:
	cmp rdx, rsi
	je .Le1e1c
	mov r8d, dword ptr [rcx]
	cmp r8d, dword ptr [rdi + 156]
	je .Le1e1a
	inc rsi
	add rcx, 72
	jmp .Le1e00
.Le1e1a:
	mov eax, esi
.Le1e1c:
	ret
	.size find_marked_ped_index, . - find_marked_ped_index
.endif

// Checks that a ped in a pool slot is safe and in the wanted state.
.ifndef FROM_C_is_pool_ped_usable
	.section .text.is_pool_ped_usable,"ax",@progbits
	.globl is_pool_ped_usable
	.type is_pool_ped_usable,@function
is_pool_ped_usable:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	call get_ped_by_pool_index
	xor ebx, ebx
	test rax, rax
	je .Le2850
	mov rdi, rax
	mov r14, rax
	call is_ped_safe_to_use
	test eax, eax
	je .Le2850
	mov rdi, r14
	call is_entity_owned_by_online
	test eax, eax
	jne .Le2850
	lea r15, [rbp - 48]
	mov rdi, r14
	mov rsi, r15
	call get_entity_script_handle
	mov rdi, r15
	call get_entity_from_handle
	cmp rax, r14
	jne .Le2850
	lea rsi, [rbp - 48]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_A_PLAYER
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rbx, rax
	not ebx
	and ebx, 1
.Le2850:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_pool_ped_usable, . - is_pool_ped_usable
.endif

// Tests a ped's state bits for being a usable target.
.ifndef FROM_C_are_ped_flags_eligible
	.section .text.are_ped_flags_eligible,"ax",@progbits
	.globl are_ped_flags_eligible
	.type are_ped_flags_eligible,@function
are_ped_flags_eligible:
	mov eax, dword ptr [rdi + 164]
	mov ecx, dword ptr [rdi + 160]
	not eax
	test ax, 32766
	setne al
	test cx, cx
	setns dl
	and dl, al
	xor eax, eax
	cmp dl, 1
	jne .Lf0ed0
	bt ecx, 16
	jb .Lf0ec4
	cmp ecx, 8126464
	mov eax, 273
	setb dl
	bextr eax, ecx, eax
	or al, dl
	jmp .Lf0ecd
.Lf0ec4:
	cmp ecx, 67108864
	setb al
.Lf0ecd:
	movzx eax, al
.Lf0ed0:
	ret
	.size are_ped_flags_eligible, . - are_ped_flags_eligible
.endif

// Checks that a usable ped is close to a point.
.ifndef FROM_C_is_ped_near_point
	.section .text.is_ped_near_point,"ax",@progbits
	.globl is_ped_near_point
	.type is_ped_near_point,@function
is_ped_near_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rcx
	mov r15, rdi
	call is_ped_a_free_target
	xor r14d, r14d
	test eax, eax
	je .Lf1001
	mov rdi, r15
	call is_ped_safe_to_use
	test eax, eax
	je .Lf1001
	mov rdi, r15
	call are_ped_flags_eligible
	test eax, eax
	je .Lf1001
	mov rdi, r15
	call get_entity_model_hash
	movabs rcx, -292211827658082467
	cmp rax, rcx
	je .Lf1001
	test rax, rax
	je .Lf1001
	movabs rcx, 7715711471892928598
	cmp rax, rcx
	je .Lf1001
	lea r14, [rbp - 32]
	mov rdi, r15
	mov rsi, r14
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [r14 + 4]
	vmovss xmm0, dword ptr [r14]
	vmovss xmm2, dword ptr [r15 + 120]
	vsubss xmm1, xmm1, dword ptr [rbx + 4]
	vsubss xmm0, xmm0, dword ptr [rbx]
	vsubss xmm2, xmm2, dword ptr [rbx + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmulss xmm0, xmm2, xmm2
	vcmpless xmm0, xmm0, dword ptr [rip + int_23ff6c]
	vfmadd231ss xmm1, xmm2, xmm2
	vcmpless xmm1, xmm1, dword ptr [rip + peds_int_240494]
	vandps xmm0, xmm1, xmm0
	vmovd r14d, xmm0
	and r14d, 1
.Lf1001:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_ped_near_point, . - is_ped_near_point
.endif

// Sets two ped config flags and returns what they now are.
.ifndef FROM_C_set_and_read_ped_flags
	.section .text.set_and_read_ped_flags,"ax",@progbits
	.globl set_and_read_ped_flags
	.type set_and_read_ped_flags,@function
set_and_read_ped_flags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	or edx, esi
	lea r13, [rip + peds_data_23feec]
	xor r15d, r15d
	lea rbx, [rbp - 96]
	xor r12d, r12d
	mov qword ptr [rbp - 56], rdi
	mov dword ptr [rbp - 48], esi
	mov dword ptr [rbp - 44], edx
.Lf103d:
	cmp r15, 2
	je .Lf10cb
	mov rax, qword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 44]
	lea r14, [rbp - 128]
	vmovups xmm0, xmmword ptr [rax]
	movzx eax, word ptr [r13]
	vmovaps xmmword ptr [rbp - 128], xmm0
	mov qword ptr [rbp - 112], rax
	shrx eax, dword ptr [rbp - 48], r15d
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 96], ymm0
	and eax, 1
	bt ecx, r15d
	mov qword ptr [rbp - 104], rax
	jae .Lf1096
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	mov rsi, r14
	push 4
	pop rdx
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
.Lf1096:
	and qword ptr [rbp - 96], 0
	mov edi, NATIVE_GET_PED_CONFIG_FLAG
	mov rsi, r14
	push 3
	pop rdx
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rbp - 96]
	add r13, 2
	and eax, 1
	shlx rax, rax, r15
	inc r15
	or r12b, al
	jmp .Lf103d
.Lf10cb:
	mov eax, r12d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_and_read_ped_flags, . - set_and_read_ped_flags
.endif

// Collects a ped's health related structures.
.ifndef FROM_C_get_ped_health_objects
	.section .text.get_ped_health_objects,"ax",@progbits
	.globl get_ped_health_objects
	.type get_ped_health_objects,@function
get_ped_health_objects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	and qword ptr [rdi + 32], 0
	vxorps xmm0, xmm0, xmm0
	mov rbx, rdi
	mov eax, GAME_CODE_11A4EB0
	mov r15d, esi
	vmovups ymmword ptr [rdi], ymm0
	mov edi, esi
	vzeroupper
	call rax
	mov r14, rax
	mov eax, GAME_CODE_9F3320
	mov edi, r15d
	call rax
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	je .Lf1140
	mov r15, qword ptr [r15 + 32]
	jmp .Lf1143
.Lf1140:
	xor r15d, r15d
.Lf1143:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lf1162
	mov qword ptr [rbx], r14
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [rbx + 16], rax
	mov rax, qword ptr [r14 + 24]
	mov qword ptr [rbx + 24], rax
.Lf1162:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Lf117c
	mov qword ptr [rbx + 8], r15
	mov eax, dword ptr [r15 + 180]
	mov dword ptr [rbx + 32], eax
.Lf117c:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_ped_health_objects, . - get_ped_health_objects
.endif

// Checks that a ped is a living ordinary bystander.
.ifndef FROM_C_is_ped_a_free_target
	.section .text.is_ped_a_free_target,"ax",@progbits
	.globl is_ped_a_free_target
	.type is_ped_a_free_target,@function
is_ped_a_free_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	sete al
	cmp rdi, rsi
	sete cl
	or cl, al
	cmp rdi, rdx
	sete al
	xor ebx, ebx
	or al, cl
	jne .Lf166d
	cmp byte ptr [rdi + 48], 3
	mov r14, rdi
	jne .Lf166d
	mov r15, qword ptr [r14 + 32]
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	test r15, r15
	je .Lf166d
	cmp dword ptr [r15 + 612], 4138141302
	jne .Lf166d
	test rax, rax
	je .Lf164b
	mov ecx, dword ptr [r14 + 156]
	and ecx, 131071
	mov al, byte ptr [rax + rcx]
	add al, -5
	cmp al, 2
	jb .Lf166d
.Lf164b:
	mov eax, 3670016
	and eax, dword ptr [r14 + 232]
	cmp eax, 1572864
	je .Lf166d
	mov rdi, r14
	call get_story_character_kind
	xor ebx, ebx
	test eax, eax
	sete bl
.Lf166d:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_ped_a_free_target, . - is_ped_a_free_target
.endif

// Returns whether and what kind of story character a ped is.
.ifndef FROM_C_get_story_character_kind
	.section .text.get_story_character_kind,"ax",@progbits
	.globl get_story_character_kind
	.type get_story_character_kind,@function
get_story_character_kind:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	test rdi, rdi
	je .Lf1699
	mov r14, rdi
	call is_ped_spawned_by_menu
	test eax, eax
	je .Lf169e
	push 4
	pop rbx
	jmp .Lf16f8
.Lf1699:
	xor r14d, r14d
	jmp .Lf16af
.Lf169e:
	mov edi, dword ptr [r14 + 156]
	mov eax, GAME_CODE_73A3C0
	call rax
	mov r14, rax
.Lf16af:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lf16f8
	xor eax, eax
	lea rcx, [rip + data_27c9f0]
.Lf16c4:
	cmp rax, 3
	je .Lf16e7
	movzx edx, byte ptr [rax + rcx]
	inc rax
	mov esi, edx
	shr esi, 5
	mov esi, dword ptr [r14 + 4*rsi + 5576]
	bt esi, edx
	jb .Lf16c4
	xor ebx, ebx
	jmp .Lf16f8
.Lf16e7:
	mov al, byte ptr [r14 + 5576]
	and al, -128
	cmp al, 1
	push 2
	pop rbx
	sbb ebx, 0
.Lf16f8:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_story_character_kind, . - get_story_character_kind
.endif

// Unsure: searches the menu's ped records for a ped.
.ifndef FROM_C_is_ped_spawned_by_menu
	.section .text.is_ped_spawned_by_menu,"ax",@progbits
	.globl is_ped_spawned_by_menu
	.type is_ped_spawned_by_menu,@function
is_ped_spawned_by_menu:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rdi
	lea rdi, [rip + block_2e0d20]
	push -1
	pop r15
	push 1
	pop rbx
.Lf171b:
	movsxd rax, dword ptr [rip + data_2e0dcc]
	inc r15
	cmp r15, rax
	jge .Lf173f
	mov rsi, r14
	lea r12, [rdi + 40]
	call does_ped_record_match
	mov rdi, r12
	test eax, eax
	je .Lf171b
	jmp .Lf1741
.Lf173f:
	xor ebx, ebx
.Lf1741:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size is_ped_spawned_by_menu, . - is_ped_spawned_by_menu
.endif

// Checks that a stored record still names the same ped.
.ifndef FROM_C_does_ped_record_match
	.section .text.does_ped_record_match,"ax",@progbits
	.globl does_ped_record_match
	.type does_ped_record_match,@function
does_ped_record_match:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor ebx, ebx
	cmp qword ptr [rdi], rsi
	je .Lf176a
.Lf175d:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lf176a:
	mov r14, rdi
	lea rdx, [rbp - 28]
	mov edi, GAME_E0ECE80
	mov r15, rsi
	call get_pool_handle_of_pointer
	test eax, eax
	je .Lf175d
	mov eax, dword ptr [rbp - 28]
	cmp eax, dword ptr [r14 + 24]
	jne .Lf175d
	cmp byte ptr [r15 + 48], 3
	jne .Lf175d
	mov eax, dword ptr [r15 + 156]
	xor ebx, ebx
	cmp eax, dword ptr [r14 + 28]
	sete bl
	jmp .Lf175d
	.size does_ped_record_match, . - does_ped_record_match
.endif

// Unsure: reads one value from a ped's sub-object.
.ifndef FROM_C_get_ped_weapon_value
	.section .text.get_ped_weapon_value,"ax",@progbits
	.globl get_ped_weapon_value
	.type get_ped_weapon_value,@function
get_ped_weapon_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	test rdi, rdi
	je .Lf17ca
	mov eax, GAME_CODE_1A42400
	call rax
	mov r14, rax
	jmp .Lf17cd
.Lf17ca:
	xor r14d, r14d
.Lf17cd:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lf17dd
	mov ebx, dword ptr [r14 + 40]
.Lf17dd:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_ped_weapon_value, . - get_ped_weapon_value
.endif

// Unsure: fills a parameter block and creates a game effect at a point.
.ifndef FROM_C_create_explosion
	.section .text.create_explosion,"ax",@progbits
	.globl create_explosion
	.type create_explosion,@function
create_explosion:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea rbx, [rip + explosion_script_parameters]
	mov r15, rdx
	mov r12, rsi
	mov r13d, edi
	mov edx, 1024
	xor esi, esi
	mov r14, rcx
	mov rdi, rbx
	call memset
	vmovups ymm0, ymmword ptr [r15 + 64]
	vmovups ymm1, ymmword ptr [r15 + 80]
	movabs rsi, 60129542143
	movabs rdx, -4294836225
	mov cl, 1
	mov rdi, rbx
	vmovups ymmword ptr [rip + peds_block_2e1dd0], ymm0
	vmovups ymmword ptr [rip + peds_data_2e1de0], ymm1
	vmovss xmm0, dword ptr [r12 + 8]
	vmovsd xmm1, qword ptr [r12]
	vmovsd qword ptr [rip + peds_long_2e1e00], xmm1
	vmovss dword ptr [rip + peds_int_2e1e08], xmm0
	and dword ptr [rip + peds_int_2e1e0c], 0
	mov dword ptr [rip + peds_int_2e1dcc], r13d
	vmovaps xmm0, xmmword ptr [rip + peds_block_241c90]
	mov rax, qword ptr [r14]
	mov qword ptr [rip + peds_long_2e1e14], rax
	mov eax, dword ptr [r14 + 8]
	mov dword ptr [rip + peds_int_2e1e1c], eax
	mov eax, GAME_CODE_57A8970
	mov qword ptr [rip + peds_long_2e1e38], rsi
	mov dword ptr [rip + peds_int_2e1e64], 16
	mov dword ptr [rip + peds_int_2e1ecc], 131071
	mov qword ptr [rip + peds_long_2e1ee8], rdx
	vmovups xmmword ptr [rip + peds_block_2e1f1c], xmm0
	mov word ptr [rip + explosion_script_parameters], 1
	mov dword ptr [rip + peds_int_2e1dc4], 7
	mov word ptr [rip + peds_short_2e1dc8], 6
	mov byte ptr [rip + peds_byte_2e1e20], 0
	mov byte ptr [rip + peds_byte_2e1e24], cl
	mov byte ptr [rip + peds_byte_2e1e29], cl
	vzeroupper
	call rax
	mov rbx, rax
	test rax, rax
	je .Lf92e6
	mov eax, GAME_CODE_23CD9A0
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	call rax
.Lf92e6:
	mov rdi, qword ptr [rip + peds_long_2e1ef0]
	test rdi, rdi
	je .Lf9300
	lea rsi, [rip + peds_long_2e1ef0]
	mov eax, GAME_CODE_1C32910
	call rax
.Lf9300:
	mov rdi, qword ptr [rip + peds_long_2e1ed0]
	cmp rdi, 1048577
	mov rcx, rdi
	setb al
	shr rcx, 39
	setne cl
	or cl, al
	jne .Lf9325
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 16]
.Lf9325:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_explosion, . - create_explosion
.endif

// Returns 'M' or 'F' for a human ped model by a flag bit, else zero.
.ifndef FROM_C_get_ped_gender_letter
	.section .text.get_ped_gender_letter,"ax",@progbits
	.globl get_ped_gender_letter
	.type get_ped_gender_letter,@function
get_ped_gender_letter:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov al, byte ptr [rdi + 153]
	xor ebx, ebx
	and al, 7
	cmp al, 6
	jne .Lfb1bb
	cmp dword ptr [rdi + 612], 4138141302
	mov r14, rdi
	jne .Lfb1bb
	mov rdi, qword ptr [r14 + 96]
	call is_model_allowed
	test eax, eax
	jne .Lfb1bb
	test byte ptr [r14 + 660], 4
	push 70
	pop rax
	push 77
	pop rbx
	cmove ebx, eax
.Lfb1bb:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_ped_gender_letter, . - get_ped_gender_letter
.endif

// Stores handles and ids of nearby peds that pass a filter.
.ifndef FROM_C_collect_nearby_peds_snapshot
	.section .text.collect_nearby_peds_snapshot,"ax",@progbits
	.globl collect_nearby_peds_snapshot
	.type collect_nearby_peds_snapshot,@function
collect_nearby_peds_snapshot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1064
	lea r14, [rbp - 80]
	mov rbx, rdi
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, r14
	vmovups ymmword ptr [r14], ymm0
	vzeroupper
	call call_native_guarded
	mov rdi, rbx
	call get_entity_from_handle
	mov rdi, r14
	mov rbx, rax
	call get_entity_from_handle
	mov r14, rax
	mov rax, qword ptr [rip + nearby_ped_snapshot]
	lea r15, [rbp - 1104]
	xor esi, esi
	mov rdi, r15
	and qword ptr [rax + 1280], 0
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 1300], ecx
	call get_nearby_ped_handles
	mov ecx, eax
	sar ecx, 31
	andn r13d, ecx, eax
.Lfe4da:
	sub r13, 1
	jb .Lfe545
	mov rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .Lfe53f
	mov rdi, rax
	mov rsi, rbx
	mov rdx, r14
	mov r12, rax
	call is_ped_new_and_eligible
	test eax, eax
	je .Lfe53f
	mov rcx, qword ptr [rip + nearby_ped_snapshot]
	mov rax, qword ptr [r15]
	movsxd rdx, dword ptr [rcx + 1280]
	mov rsi, rdx
	shl rsi, 4
	mov qword ptr [rcx + rsi], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rcx + rsi + 8], rax
	lea esi, [rdx + 1]
	mov eax, dword ptr [r12 + 156]
	mov dword ptr [rcx + 1280], esi
	mov dword ptr [rcx + 4*rdx + 1024], eax
.Lfe53f:
	add r15, 16
	jmp .Lfe4da
.Lfe545:
	add rsp, 1064
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size collect_nearby_peds_snapshot, . - collect_nearby_peds_snapshot
.endif

// Returns the gender letter of the currently targeted ped.
.ifndef FROM_C_get_target_ped_gender
	.section .text.get_target_ped_gender,"ax",@progbits
	.globl get_target_ped_gender
	.type get_target_ped_gender,@function
get_target_ped_gender:
	push rbp
	mov rbp, rsp
	call find_item_table_index
	test eax, eax
	je .Lfee1b
	push 1
	pop rsi
	mov edi, eax
	call get_table_object_by_index
	test rax, rax
	je .Lfee1b
	mov rdi, rax
	pop rbp
	jmp get_ped_gender_letter
.Lfee1b:
	xor eax, eax
	pop rbp
	ret
	.size get_target_ped_gender, . - get_target_ped_gender
.endif

// Tells whether a ped passes the filters and is not already listed.
.ifndef FROM_C_is_ped_new_and_eligible
	.section .text.is_ped_new_and_eligible,"ax",@progbits
	.globl is_ped_new_and_eligible
	.type is_ped_new_and_eligible,@function
is_ped_new_and_eligible:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, qword ptr [rdi + 32]
	mov rbx, rdi
	mov r15, rdx
	mov r12, rsi
	mov rdi, r13
	call is_valid_pointer
	xor r14d, r14d
	test eax, eax
	je .Lff9e4
	cmp dword ptr [r13 + 612], 4138141302
	jne .Lff9e4
	lea rdi, [rip + new_player_ped_handle]
	call get_entity_from_handle
	cmp rbx, rax
	je .Lff9e4
	mov rdi, rbx
	xor esi, esi
	mov rdx, r12
	mov rcx, r15
	xor r8d, r8d
	xor r9d, r9d
	xor r14d, r14d
	call is_ped_allowed_target
	test eax, eax
	je .Lff9e4
	mov rax, qword ptr [rip + long_2e2ad0]
	xor edx, edx
.Lff9bb:
	mov rcx, rdx
	cmp rdx, 256
	je .Lff9d6
	lea rdx, [rcx + 1]
	mov esi, dword ptr [rax + 4*rcx]
	cmp esi, dword ptr [rbx + 156]
	jne .Lff9bb
.Lff9d6:
	xor r14d, r14d
	cmp rcx, 256
	setae r14b
.Lff9e4:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_ped_new_and_eligible, . - is_ped_new_and_eligible
.endif

// Decides whether a ped or vehicle may be affected, excluding players and mission ones.
.ifndef FROM_C_is_ped_allowed_target
	.section .text.is_ped_allowed_target,"ax",@progbits
	.globl is_ped_allowed_target
	.type is_ped_allowed_target,@function
is_ped_allowed_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_B4F6398
	mov r13, r9
	mov r14, r8
	mov qword ptr [rbp - 48], rcx
	mov r15, rdx
	mov r12d, esi
	call read_game_global_pointer
	test r12d, r12d
	je .Lffb65
	xor r12d, r12d
	cmp rbx, r14
	je .Lffb8e
	cmp byte ptr [rbx + 48], 2
	jne .Lffb8e
	mov r14d, dword ptr [rip + is_target_filter_special]
	cmp rbx, r13
	setne al
	test r14d, r14d
	setne cl
	or cl, al
	cmp cl, 1
	jne .Lffb8e
	push 1
	pop rsi
	mov rdi, rbx
	call is_entity_population_type
	or eax, r14d
	je .Lffb8e
	mov rdi, rbx
	call get_ped_exclusion_reason
	test eax, eax
	jne .Lffb8e
	mov rdi, rbx
	call is_entity_owned_by_online
	test eax, eax
	jne .Lffb8e
	xor r13d, r13d
.Lffb1b:
	cmp r13d, 16
	je .Lffba0
	mov rdi, rbx
	mov esi, r13d
	call get_vehicle_seat_occupant
	cmp eax, 131071
	je .Lffb60
	mov edi, eax
	call get_ped_by_pool_index
	test rax, rax
	je .Lffb60
	xor r12d, r12d
	cmp rax, r15
	je .Lffb8e
	cmp rax, qword ptr [rbp - 48]
	je .Lffb8e
	mov rdi, rax
	push 1
	pop rsi
	call is_entity_population_type
	or eax, dword ptr [rip + is_target_filter_special]
	je .Lffb8e
.Lffb60:
	inc r13d
	jmp .Lffb1b
.Lffb65:
	xor r12d, r12d
	cmp rbx, r15
	je .Lffb8e
	cmp rbx, qword ptr [rbp - 48]
	je .Lffb8e
	mov rdi, rbx
	call is_entity_a_bodyguard
	mov rdi, rbx
	mov esi, eax
	call get_ped_protection_reason
	xor r12d, r12d
	test eax, eax
	sete r12b
.Lffb8e:
	mov eax, r12d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lffba0:
	push 1
	pop r12
	jmp .Lffb8e
	.size is_ped_allowed_target, . - is_ped_allowed_target
.endif

// Tests an entity's population type bits against a minimum and six.
.ifndef FROM_C_is_entity_population_type
	.section .text.is_entity_population_type,"ax",@progbits
	.globl is_entity_population_type
	.type is_entity_population_type,@function
is_entity_population_type:
	mov eax, dword ptr [rdi + 232]
	shr eax, 18
	and eax, 15
	cmp eax, esi
	setae cl
	cmp eax, 6
	setb al
	and al, cl
	movzx eax, al
	ret
	.size is_entity_population_type, . - is_entity_population_type
.endif

// Returns why a ped must be left alone, or zero.
.ifndef FROM_C_get_ped_exclusion_reason
	.section .text.get_ped_exclusion_reason,"ax",@progbits
	.globl get_ped_exclusion_reason
	.type get_ped_exclusion_reason,@function
get_ped_exclusion_reason:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, dword ptr [rdi + 156]
	mov rdi, qword ptr [rdi + 56]
	call is_valid_pointer
	test eax, eax
	je .Lffc00
	mov eax, GAME_CODE_897140
	mov edi, ebx
	call rax
	test rax, rax
	je .Lffc04
	mov eax, GAME_CODE_422430
	mov edi, ebx
	call rax
	xor ecx, ecx
	test rax, rax
	sete cl
	lea eax, [rcx + 2*rcx]
	jmp .Lffc07
.Lffc00:
	push 1
	jmp .Lffc06
.Lffc04:
	push 2
.Lffc06:
	pop rax
.Lffc07:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_exclusion_reason, . - get_ped_exclusion_reason
.endif

// Returns a code for why a ped is protected: owned, mission or dead.
.ifndef FROM_C_get_ped_protection_reason
	.section .text.get_ped_protection_reason,"ax",@progbits
	.globl get_ped_protection_reason
	.type get_ped_protection_reason,@function
get_ped_protection_reason:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_B4F6398
	mov r12d, esi
	call read_game_global_pointer
	cmp byte ptr [rbx + 48], 3
	jne .Lffc77
	mov r13d, dword ptr [rbx + 156]
	mov rdi, rbx
	mov r14, rax
	call is_entity_type_state_three
	push 2
	pop r15
	test r12d, r12d
	jne .Lffc51
	test eax, eax
	jne .Lffc7b
.Lffc51:
	mov rdi, rbx
	call is_entity_owned_by_online
	test eax, eax
	jne .Lffc7b
	test r14, r14
	je .Lffc8d
	and r13d, 131071
	mov al, byte ptr [r14 + r13]
	add al, -5
	cmp al, 2
	jae .Lffc8d
	push 3
	jmp .Lffc79
.Lffc77:
	push 1
.Lffc79:
	pop r15
.Lffc7b:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lffc8d:
	mov rdi, rbx
	call is_ped_safe_to_use
	xor r15d, r15d
	test eax, eax
	sete r15b
	shl r15d, 2
	jmp .Lffc7b
	.size get_ped_protection_reason, . - get_ped_protection_reason
.endif

// Copies handles of nearby peds from one of two scan lists.
.ifndef FROM_C_get_nearby_ped_handles
	.section .text.get_nearby_ped_handles,"ax",@progbits
	.globl get_nearby_ped_handles
	.type get_nearby_ped_handles,@function
get_nearby_ped_handles:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 64], rdi
	mov edi, GAME_B4F6398
	mov r15d, esi
	call read_game_global_pointer
	mov r13d, dword ptr [rip + nearby_ped_filter]
	lea rdx, [rip + picked_entity_count]
	lea rcx, [rip + nearby_ped_count]
	test r13d, r13d
	cmove rcx, rdx
	test r15d, r15d
	mov edx, dword ptr [rcx]
	sete cl
	test rax, rax
	mov qword ptr [rbp - 56], rax
	setne al
	and al, cl
	mov byte ptr [rbp - 41], al
	mov ecx, edx
	sar ecx, 31
	andn eax, ecx, edx
	cmp eax, 64
	push 64
	pop r14
	cmovl r14d, eax
	xor ebx, ebx
	xor r15d, r15d
.Lffd66:
	cmp rbx, r14
	je .Lffddb
	mov r12, rbx
	imul rax, rbx, 24
	add rax, qword ptr [rip + nearby_ped_list]
	shl r12, 4
	add r12, qword ptr [rip + picked_entity_list]
	test r13d, r13d
	cmovne r12, rax
	mov rdi, r12
	call get_entity_from_handle
	test rax, rax
	je .Lffdd6
	cmp byte ptr [rbp - 41], 0
	je .Lffdb3
	mov eax, dword ptr [rax + 156]
	mov rcx, qword ptr [rbp - 56]
	and eax, 131071
	cmp byte ptr [rcx + rax], 4
	ja .Lffdd6
.Lffdb3:
	mov rax, qword ptr [r12]
	mov rdx, qword ptr [rbp - 64]
	movsxd r15, r15d
	mov rcx, r15
	inc r15d
	shl rcx, 4
	mov qword ptr [rdx + rcx], rax
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rdx + rcx + 8], rax
.Lffdd6:
	inc rbx
	jmp .Lffd66
.Lffddb:
	mov eax, r15d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_nearby_ped_handles, . - get_nearby_ped_handles
.endif

// Builds a ped's name from catalog, model hash or a default, with gender tag.
.ifndef FROM_C_build_ped_display_name
	.section .text.build_ped_display_name,"ax",@progbits
	.globl build_ped_display_name
	.type build_ped_display_name,@function
build_ped_display_name:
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
	lea r13d, [r15 - 2493]
	cmp r13d, 4294964804
	setae al
	test rdx, rdx
	sete cl
	or cl, al
	jne .Lffe7c
	mov rdi, rdx
	call get_entity_from_handle
	test rax, rax
	je .Lffe7c
	mov r14, qword ptr [rax + 32]
	jmp .Lffe7f
.Lffe7c:
	xor r14d, r14d
.Lffe7f:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lffedf
	mov r12, qword ptr [r14 + 96]
	test r12, r12
	je .Lffedf
	lea rdi, [rip + aPed]
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_24780c]
	mov rdi, rax
	call append_string
	push 60
	pop rcx
	lea rdx, [rip + a0123456789abcd_1]
.Lffec4:
	test ecx, ecx
	js .Lffef6
	shrx rsi, r12, rcx
	add ecx, -4
	and esi, 15
	mov sil, byte ptr [rsi + rdx]
	mov byte ptr [rax], sil
	inc rax
	jmp .Lffec4
.Lffedf:
	cmp r13d, 4294964804
	jae .Lfff19
	lea rdi, [rip + aPed_1]
	call translate_text
	jmp .Lfff24
.Lffef6:
	mov rdi, r14
	mov byte ptr [rax], 0
	call get_ped_gender_letter
	mov rdi, rbx
	mov esi, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp append_gender_tag
.Lfff19:
	dec r15d
	mov edi, r15d
	call get_catalog_entry_name
.Lfff24:
	mov rdi, rbx
	mov rsi, rax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp append_string
	.size build_ped_display_name, . - build_ped_display_name
.endif

// Returns the gender letter of the ped behind a handle.
.ifndef FROM_C_get_entity_ped_gender
	.section .text.get_entity_ped_gender,"ax",@progbits
	.globl get_entity_ped_gender
	.type get_entity_ped_gender,@function
get_entity_ped_gender:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .Lfff58
	call get_entity_from_handle
	test rax, rax
	je .Lfff58
	mov rbx, qword ptr [rax + 32]
	jmp .Lfff5a
.Lfff58:
	xor ebx, ebx
.Lfff5a:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Lfff74
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp get_ped_gender_letter
.Lfff74:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_entity_ped_gender, . - get_entity_ped_gender
.endif

// Unsure: records an eligible ped in a small slot list for later processing.
.ifndef FROM_C_remember_ped_scale_target
	.section .text.remember_ped_scale_target,"ax",@progbits
	.globl remember_ped_scale_target
	.type remember_ped_scale_target,@function
remember_ped_scale_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r12, rdi
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 96]
	mov r13d, esi
	vmovups ymmword ptr [rbp - 128], ymm0
	vzeroupper
	call get_player_ped
	xor ebx, ebx
	test rax, rax
	je .L100b6b
	lea r15, [rbp - 128]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, r15
	call call_native_guarded
	mov r14, qword ptr [r15]
	mov r15, qword ptr [r15 + 8]
	mov rdi, r12
	mov qword ptr [rbp - 48], r12
	call get_entity_from_handle
	test rax, rax
	je .L100b61
	mov r12, rax
	mov rax, qword ptr [rax + 32]
	mov edi, GAME_B4F6398
	mov qword ptr [rbp - 56], rax
	call read_game_global_pointer
	cmp byte ptr [r12 + 48], 3
	jne .L100b6b
	mov rdi, r12
	mov qword ptr [rbp - 64], rax
	call is_ped_safe_to_use
	test eax, eax
	je .L100b6b
	mov rdi, qword ptr [rbp - 56]
	call is_valid_pointer
	test eax, eax
	je .L100b6b
	test r13d, r13d
	jne .L100a22
	mov rax, qword ptr [rbp - 56]
	cmp dword ptr [rax + 612], 4138141302
	jne .L100b6b
.L100a22:
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rcx]
	cmp rax, qword ptr [rbp - 96]
	jne .L100a3d
	mov rcx, qword ptr [rcx + 8]
	cmp rcx, qword ptr [rbp - 88]
	je .L100b6b
.L100a3d:
	cmp rax, r14
	jne .L100a50
	mov rax, qword ptr [rbp - 48]
	cmp qword ptr [rax + 8], r15
	je .L100b6b
.L100a50:
	mov rdi, r12
	call is_entity_type_state_three
	test eax, eax
	jne .L100b6b
	mov rdi, r12
	call get_story_character_kind
	test eax, eax
	jne .L100b6b
	mov rdi, r12
	call is_entity_in_attach_list
	test eax, eax
	jne .L100b6b
	mov rdi, r12
	call is_entity_owned_by_online
	test eax, eax
	jne .L100b6b
	mov rdi, r12
	call has_entity_component_bit
	test eax, eax
	jne .L100b6b
	mov rcx, qword ptr [rbp - 64]
	test rcx, rcx
	je .L100ac0
	mov eax, dword ptr [r12 + 156]
	and eax, 131071
	cmp byte ptr [rcx + rax], 4
	ja .L100b6b
.L100ac0:
	mov rax, qword ptr [rbp - 48]
	lea rsi, [rbp - 144]
	lea r12, [rbp - 176]
	vmovups xmm0, xmmword ptr [rax]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r12], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_A_PLAYER
	mov rcx, r12
	vzeroupper
	call call_native_guarded
	test byte ptr [r12], 1
	jne .L100b6b
	mov rax, qword ptr [rbp - 56]
	movabs rcx, -292211827658082467
	mov rax, qword ptr [rax + 96]
	cmp rax, rcx
	je .L100b6b
	movabs rcx, 7715711471892928598
	cmp rax, rcx
	je .L100b6b
	mov r12, qword ptr [rip + bodyguard_handles]
	test r12, r12
	je .L100b7f
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rcx]
	mov rcx, qword ptr [rcx + 8]
	mov rdx, rcx
	or rdx, rax
	je .L100b7f
	xor edx, edx
.L100b45:
	cmp rdx, 512
	je .L100b7f
	cmp qword ptr [r12 + rdx], rax
	jne .L100b5b
	cmp qword ptr [r12 + rdx + 8], rcx
	je .L100b6b
.L100b5b:
	add rdx, 16
	jmp .L100b45
.L100b61:
	mov edi, GAME_B4F6398
	call read_game_global_pointer
.L100b6b:
	mov eax, ebx
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L100b7f:
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rbp - 68]
	call find_tracked_entity_slot
	test eax, eax
	jns .L100b6b
	test r12, r12
	je .L100b6b
	mov eax, dword ptr [rip + scaled_bodyguard_mask]
	xor ebx, ebx
	push 1
	pop r14
	xor r15d, r15d
	xor r13d, r13d
.L100ba7:
	cmp r13, 64
	je .L100b6b
	bt eax, r15d
	jb .L100bbe
	mov rcx, qword ptr [r12 + 8*r13 + 8]
	or rcx, qword ptr [r12 + 8*r13]
	je .L100bc7
.L100bbe:
	add r13, 2
	inc r15d
	jmp .L100ba7
.L100bc7:
	push 2
	pop rdi
	push 1
	pop r12
	mov rdx, qword ptr [rbp - 48]
	mov esi, r15d
	mov ecx, r12d
	call get_spawned_entity_state
	test rax, rax
	je .L100b6b
	mov rdi, qword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	shlx ebx, r14d, r15d
	vmovups ymmword ptr [rax + 48], ymm0
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax], ymm0
	mov rcx, qword ptr [rdi]
	mov qword ptr [rax], rcx
	mov rcx, qword ptr [rdi + 8]
	mov qword ptr [rax + 8], rcx
	mov word ptr [rax + 59], 257
	mov word ptr [rax + 56], 100
	mov rax, qword ptr [rdi]
	mov rcx, qword ptr [rip + bodyguard_handles]
	mov qword ptr [rcx + 8*r13], rax
	mov rax, qword ptr [rdi + 8]
	mov qword ptr [rcx + 8*r13 + 8], rax
	or dword ptr [rip + scaled_bodyguard_mask], ebx
	mov eax, dword ptr [rip + scale_target_ring_position]
	sub r15d, eax
	and r15d, 31
	lea eax, [rax + r15 + 1]
	mov dword ptr [rip + scale_target_ring_position], eax
	vzeroupper
	call get_entity_from_handle
	mov rdi, rax
	call find_catalog_index_of_ped
	dec eax
	mov ecx, 65535
	not ebx
	cmp eax, 2492
	cmovb ecx, eax
	lea rax, [rip + spawned_ped_slot_ids]
	and dword ptr [rip + spawned_ped_first_mask], ebx
	and dword ptr [rip + spawned_ped_second_mask], ebx
	mov ebx, r12d
	mov word ptr [r13 + rax], cx
	inc dword ptr [rip + game_native_call_count]
	jmp .L100b6b
	.size remember_ped_scale_target, . - remember_ped_scale_target
.endif

// Releases the model and reports how many peds got it.
.ifndef FROM_C_finish_model_change_on_peds
	.section .text.finish_model_change_on_peds,"ax",@progbits
	.globl finish_model_change_on_peds
	.type finish_model_change_on_peds,@function
finish_model_change_on_peds:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + player_ped_data_pointer]
	cmp dword ptr [rax], 0
	jle .L1018a5
	mov rsi, qword ptr [rax + 24]
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	call call_native_one_argument
	mov rdi, qword ptr [rip + player_ped_data_pointer]
	mov eax, GAME_CODE_2EEE7D0
	add rdi, 32
	call rax
	mov rax, qword ptr [rip + player_ped_data_pointer]
.L1018a5:
	mov edx, dword ptr [rax + 8]
	mov esi, dword ptr [rax + 12]
	mov rcx, qword ptr [rax + 24]
	lea rdi, [rip + aPoDOfDPedsGotM]
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + player_ped_data_pointer]
	cmp dword ptr [rax + 12], 0
	je .L1018d4
	push 3
	pop rdi
	call play_ui_sound
	jmp .L1018e8
.L1018d4:
	lea rdi, [rip + aNoPedTookTheMo]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L1018e8:
	mov rax, qword ptr [rip + player_ped_data_pointer]
	and dword ptr [rax], 0
	inc dword ptr [rip + game_native_call_count]
	pop rbp
	ret
	.size finish_model_change_on_peds, . - finish_model_change_on_peds
.endif

// Tells whether an entity is a living ped other than the given one and not scripted.
.ifndef FROM_C_is_foreign_live_ped
	.section .text.is_foreign_live_ped,"ax",@progbits
	.globl is_foreign_live_ped
	.type is_foreign_live_ped,@function
is_foreign_live_ped:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	test rdi, rdi
	je .L101be9
	mov r14, rdi
	cmp rdi, rsi
	je .L101be9
	mov rdi, r14
	call is_ped_safe_to_use
	test eax, eax
	je .L101be9
	mov rdi, r14
	call is_ped_mission_population
	mov ebx, eax
	xor ebx, 1
.L101be9:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_foreign_live_ped, . - is_foreign_live_ped
.endif

// Tells whether an entity's pool flag marks it as mission owned.
.ifndef FROM_C_is_ped_mission_population
	.section .text.is_ped_mission_population,"ax",@progbits
	.globl is_ped_mission_population
	.type is_ped_mission_population,@function
is_ped_mission_population:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	test rax, rax
	je .L101d08
	mov edx, dword ptr [rbx + 156]
	xor ecx, ecx
	and edx, 131071
	cmp byte ptr [rax + rdx], 5
	setae cl
	jmp .L101d0a
.L101d08:
	xor ecx, ecx
.L101d0a:
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_ped_mission_population, . - is_ped_mission_population
.endif

// Tells whether an entity's pool flag is four or higher.
.ifndef FROM_C_is_entity_script_owned
	.section .text.is_entity_script_owned,"ax",@progbits
	.globl is_entity_script_owned
	.type is_entity_script_owned,@function
is_entity_script_owned:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	test rax, rax
	je .L102267
	mov edx, dword ptr [rbx + 156]
	xor ecx, ecx
	and edx, 131071
	cmp byte ptr [rax + rdx], 4
	setae cl
	jmp .L102269
.L102267:
	xor ecx, ecx
.L102269:
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_entity_script_owned, . - is_entity_script_owned
.endif

// Finds a handle in the list of entities with saved ped flags.
.ifndef FROM_C_find_saved_flags_index
	.section .text.find_saved_flags_index,"ax",@progbits
	.globl find_saved_flags_index
	.type find_saved_flags_index,@function
find_saved_flags_index:
	mov eax, dword ptr [rip + saved_ped_flag_count]
	mov rcx, qword ptr [rip + saved_ped_flag_list]
	xor esi, esi
	mov edx, eax
	add rcx, 8
	sar edx, 31
	andn edx, edx, eax
	push -1
	pop rax
.L102795:
	cmp rdx, rsi
	je .L1027b7
	mov r8, qword ptr [rcx - 8]
	cmp r8, qword ptr [rdi]
	jne .L1027ac
	mov r8, qword ptr [rcx]
	cmp r8, qword ptr [rdi + 8]
	je .L1027b5
.L1027ac:
	inc rsi
	add rcx, 24
	jmp .L102795
.L1027b5:
	mov eax, esi
.L1027b7:
	ret
	.size find_saved_flags_index, . - find_saved_flags_index
.endif

// Saves a ped's flags and relationship, then sets combat attributes.
.ifndef FROM_C_make_ped_fearless
	.section .text.make_ped_fearless,"ax",@progbits
	.globl make_ped_fearless
	.type make_ped_fearless,@function
make_ped_fearless:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14d, ecx
	mov r15d, edx
	mov r12, rsi
	mov rbx, rdi
	call find_saved_flags_index
	test eax, eax
	jns .L10287f
	cmp dword ptr [rip + saved_ped_flag_count], 48
	jge .L10287f
	mov dword ptr [rbp - 44], r15d
	mov dword ptr [rbp - 48], r14d
	push 8
	pop rsi
	mov rdi, r12
	call get_ped_config_flag
	mov r13d, eax
	xor r15d, r15d
	lea r14, [rip + peds_data_2714b8]
	shl r13d, 15
.L10285f:
	cmp r15, 7
	je .L102885
	movzx esi, byte ptr [r15 + r14]
	mov rdi, r12
	call get_ped_config_flag
	shlx eax, eax, r15d
	inc r15
	or r13d, eax
	jmp .L10285f
.L10287f:
	mov rcx, qword ptr [rbx + 8]
	jmp .L1028c0
.L102885:
	movsxd rdx, dword ptr [rip + saved_ped_flag_count]
	mov rax, qword ptr [rbx]
	mov rdi, qword ptr [rip + saved_ped_flag_list]
	mov r14d, dword ptr [rbp - 48]
	imul rsi, rdx, 24
	inc edx
	mov qword ptr [rdi + rsi], rax
	mov eax, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [rdi + rsi + 8], rcx
	mov dword ptr [rdi + rsi + 16], eax
	mov dword ptr [rip + saved_ped_flag_count], edx
	mov word ptr [rdi + rsi + 20], r13w
.L1028c0:
	mov rdx, qword ptr [rbx]
	and qword ptr [rsp], 0
	xor r12d, r12d
	mov r8d, r14d
	push 3
	pop rsi
	mov edi, NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH
	xor r9d, r9d
	call call_native_with_arguments
	lea r13, [rip + peds_data_2714b8]
	push 4
	pop r14
	push 1
	pop r15
.L1028ed:
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	cmp r12, 7
	je .L102919
	movzx r8d, byte ptr [r12 + r13]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_COMBAT_ATTRIBUTES
	mov esi, r14d
	mov r9, r15
	call call_native_with_arguments
	inc r12
	jmp .L1028ed
.L102919:
	and qword ptr [rsp], 0
	push 4
	pop rsi
	push 8
	pop r8
	mov edi, NATIVE_SET_PED_COMBAT_ATTRIBUTES
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size make_ped_fearless, . - make_ped_fearless
.endif

// Revives a dead or downed ped and logs the state change.
.ifndef FROM_C_revive_picked_ped
	.section .text.revive_picked_ped,"ax",@progbits
	.globl revive_picked_ped
	.type revive_picked_ped,@function
revive_picked_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 184
	mov r15, rsi
	mov rbx, rdi
	call has_free_task_slots
	test eax, eax
	je .L102a9c
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_GET_PED_HEALTH_STATE
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov r14, rax
	cmp r14d, 4
	jl .L1029f3
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_RESURRECT_PED
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	cmp r14d, 4
	jne .L1029f3
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_WAS_PED_KNOCKED_OUT
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	je .L1029f3
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_REMOVE_KNOCKED_OUT_STATE
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L1029f3:
	mov rdi, r15
	call is_ped_safe_to_use
	test eax, eax
	je .L102aa0
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_GET_PED_MAX_HEALTH
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	vmovups xmm0, xmmword ptr [rbx]
	test eax, eax
	lea rsi, [rbp - 192]
	cdqe
	mov ecx, 200
	cmovg rcx, rax
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], rcx
	vmovups ymmword ptr [rsi + 24], ymm0
	push 7
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_SET_ENTITY_HEALTH
	vzeroupper
	call call_native_guarded
	cmp r14d, 4
	jl .L102b00
	vmovups xmm0, xmmword ptr [rbx]
	sete al
	lea rsi, [rbp - 128]
	mov rdi, rbx
	movzx eax, al
	vmovaps xmmword ptr [rbp - 64], xmm0
	and qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 40], rax
	call get_ped_vehicle
	test rax, rax
	je .L102aab
	mov rdi, rbx
	call call_entity_task_native
	jmp .L102ac0
.L102a9c:
	push -1
	jmp .L102b02
.L102aa0:
	xor eax, eax
	cmp r14d, 5
	setge al
	jmp .L102b03
.L102aab:
	lea rsi, [rbp - 64]
	push 4
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	call call_native_guarded
.L102ac0:
	mov r15, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	and r14d, 2147483647
	push 2
	pop rsi
	mov edi, NATIVE_GET_PED_HEALTH_STATE
	mov rdx, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rcx, rax
	lea rdi, [rip + aPmReviveXState]
	mov rsi, r15
	mov rdx, r14
	xor eax, eax
	call write_log_line
.L102b00:
	push 1
.L102b02:
	pop rax
.L102b03:
	add rsp, 184
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size revive_picked_ped, . - revive_picked_ped
.endif

// Returns the vehicle of a ped other than the player, else the input.
.ifndef FROM_C_get_ped_vehicle_entity
	.section .text.get_ped_vehicle_entity,"ax",@progbits
	.globl get_ped_vehicle_entity
	.type get_ped_vehicle_entity,@function
get_ped_vehicle_entity:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	test rbx, rbx
	je .L102b42
	cmp rbx, rax
	je .L102b42
	cmp byte ptr [rbx + 48], 3
	jne .L102b42
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp remove_entity_from_world
.L102b42:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_vehicle_entity, . - get_ped_vehicle_entity
.endif

// Reads one bit of a ped's flag array.
.ifndef FROM_C_get_ped_config_flag
	.section .text.get_ped_config_flag,"ax",@progbits
	.globl get_ped_config_flag
	.type get_ped_config_flag,@function
get_ped_config_flag:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_73A3C0
	mov ebx, esi
	call rax
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .L102b82
	mov eax, ebx
	shr ebx, 5
	shrx eax, dword ptr [r14 + 4*rbx + 5576], eax
	and eax, 1
	jmp .L102b84
.L102b82:
	xor eax, eax
.L102b84:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_ped_config_flag, . - get_ped_config_flag
.endif

// Tells whether a dead entity is not yet in a remembered list.
.ifndef FROM_C_is_dead_ped_unlisted
	.section .text.is_dead_ped_unlisted,"ax",@progbits
	.globl is_dead_ped_unlisted
	.type is_dead_ped_unlisted,@function
is_dead_ped_unlisted:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call is_entity_type_state_three
	test eax, eax
	je .L102e16
	mov rdi, rbx
	call is_handle_in_remembered_list
	xor eax, 1
	jmp .L102e18
.L102e16:
	xor eax, eax
.L102e18:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_dead_ped_unlisted, . - is_dead_ped_unlisted
.endif

// Tells whether a handle is in a list of up to 64.
.ifndef FROM_C_is_handle_in_remembered_list
	.section .text.is_handle_in_remembered_list,"ax",@progbits
	.globl is_handle_in_remembered_list
	.type is_handle_in_remembered_list,@function
is_handle_in_remembered_list:
	mov eax, dword ptr [rip + remembered_ped_count]
	cmp eax, 64
	push 64
	pop rcx
	mov rdx, qword ptr [rip + remembered_ped_handles]
	cmovb ecx, eax
	xor eax, eax
	shl ecx, 4
	push 1
	pop rsi
	xor r8d, r8d
.L102f4f:
	cmp rcx, r8
	je .L102f70
	mov r9, qword ptr [rdx + r8]
	cmp r9, qword ptr [rdi]
	jne .L102f68
	mov r9, qword ptr [rdx + r8 + 8]
	cmp r9, qword ptr [rdi + 8]
	je .L102f6e
.L102f68:
	add r8, 16
	jmp .L102f4f
.L102f6e:
	mov eax, esi
.L102f70:
	ret
	.size is_handle_in_remembered_list, . - is_handle_in_remembered_list
.endif

// Sets or clears invincibility in the way that suits the entity type.
.ifndef FROM_C_set_entity_invincible
	.section .text.set_entity_invincible,"ax",@progbits
	.globl set_entity_invincible
	.type set_entity_invincible,@function
set_entity_invincible:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, edx
	test rdi, rdi
	je .L1033ad
	cmp byte ptr [rdi + 48], 3
	mov rbx, rdi
	jne .L1033cc
.L1033ad:
	xor ecx, ecx
	test r14d, r14d
	setne cl
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VISIBLE
	xor r8d, r8d
	xor r9d, r9d
	pop rbx
	pop r14
	pop rbp
	jmp call_native_int
.L1033cc:
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov rax, qword ptr [rbx]
	xor edx, edx
	test r14d, r14d
	setne dl
	push 2
	pop rsi
	mov rdi, rbx
	xor ecx, ecx
	call qword ptr [rax + 488]
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_8493B0
	call rax
	test rax, rax
	je .L103419
	cmp dword ptr [rax + 84], 0
	je .L103419
	mov eax, GAME_CODE_C24F40
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	call rax
.L103419:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	pop rbx
	pop r14
	pop rbp
	jmp rax
	.size set_entity_invincible, . - set_entity_invincible
.endif

// Unsure: sets or resets a pair of movement values on a ped.
.ifndef FROM_C_set_ped_movement_override
	.section .text.set_ped_movement_override,"ax",@progbits
	.globl set_ped_movement_override
	.type set_ped_movement_override,@function
set_ped_movement_override:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	test esi, esi
	je .L10354d
	movsxd rcx, esi
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_LIGHTS
	mov rsi, rbx
	jmp .L10357c
.L10354d:
	push 5
	pop r14
	mov edi, NATIVE_CLEAR_NAMED_VEHICLE_CONTROL_INPUT
	mov ecx, 3332556018
	mov rsi, rbx
	mov edx, r14d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_CLEAR_NAMED_VEHICLE_CONTROL_INPUT
	mov ecx, 1054707548
	mov rsi, rbx
	mov edx, r14d
.L10357c:
	xor r8d, r8d
	xor r9d, r9d
	pop rbx
	pop r14
	pop rbp
	jmp call_native_int
	.size set_ped_movement_override, . - set_ped_movement_override
.endif

// Returns a value and type code from a ped's current intelligence object.
.ifndef FROM_C_get_ped_task_info_value
	.section .text.get_ped_task_info_value,"ax",@progbits
	.globl get_ped_task_info_value
	.type get_ped_task_info_value,@function
get_ped_task_info_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_7D79C0
	mov rbx, rsi
	call rax
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	xor r15d, r15d
	test eax, eax
	je .L105b31
	mov r14, qword ptr [r14 + 16]
	jmp .L105b34
.L105b31:
	xor r14d, r14d
.L105b34:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L105bac
	mov rax, qword ptr [r14]
	mov r15d, 180
	cmp rax, GAME_A4F5F68
	je .L105b70
	cmp rax, GAME_A4F6EB8
	je .L105b65
	cmp rax, GAME_A6DF878
	jne .L105bba
	push 1
	jmp .L105b72
.L105b65:
	push 4
	pop rax
	mov r15d, 184
	jmp .L105b73
.L105b70:
	push 4
.L105b72:
	pop rax
.L105b73:
	mov dword ptr [rbx], eax
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov edi, dword ptr [GAME_C96BE08]
	mov rsi, qword ptr [GAME_C96BE10]
	add r14, r15
	mov eax, GAME_CODE_41A5490
	mov rdx, r14
	call rax
	mov r15d, eax
.L105ba0:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
.L105bac:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L105bba:
	xor ecx, ecx
	cmp rax, GAME_A4F5CE8
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	sete cl
	shl ecx, 3
	mov dword ptr [rbx], ecx
	call rax
	xor r15d, r15d
	cmp dword ptr [rbx], 8
	jne .L105ba0
	mov r15d, dword ptr [r14 + 236]
	jmp .L105ba0
	.size get_ped_task_info_value, . - get_ped_task_info_value
.endif

// Unsure: returns a validated pointer from a component of a type 4 object.
.ifndef FROM_C_get_ped_task_data
	.section .text.get_ped_task_data,"ax",@progbits
	.globl get_ped_task_data
	.type get_ped_task_data,@function
get_ped_task_data:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L134d97
	cmp byte ptr [rdi + 48], 4
	mov rsi, rdi
	jne .L134d97
	mov edi, GAME_CODE_7975A0
	call get_entity_component_checked
	test rax, rax
	je .L134d97
	mov rbx, qword ptr [rax + 7944]
	jmp .L134d99
.L134d97:
	xor ebx, ebx
.L134d99:
	mov rdi, rbx
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_task_data, . - get_ped_task_data
.endif

// Unsure: reads one of two values from a ped component.
.ifndef FROM_C_get_ped_component_value
	.section .text.get_ped_component_value,"ax",@progbits
	.globl get_ped_component_value
	.type get_ped_component_value,@function
get_ped_component_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	mov rsi, rdi
	mov edi, GAME_CODE_411500
	call get_entity_component_checked
	xor r14d, r14d
	test rax, rax
	je .L136203
	mov r15, qword ptr [rax + 7856]
	jmp .L136206
.L136203:
	xor r15d, r15d
.L136206:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L136221
	xor eax, eax
	test ebx, ebx
	sete al
	mov r14d, dword ptr [r15 + 4*rax + 180]
.L136221:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_ped_component_value, . - get_ped_component_value
.endif

// Returns a ped's validated component 12.
.ifndef FROM_C_get_ped_motion_component_13bc89
	.section .text.get_ped_motion_component_13bc89,"ax",@progbits
	.globl get_ped_motion_component_13bc89
	.type get_ped_motion_component_13bc89,@function
get_ped_motion_component_13bc89:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call is_entity_vehicle
	test eax, eax
	je .L13bcab
	push 12
	pop rsi
	mov rdi, rbx
	call get_entity_extension
	mov rbx, rax
	jmp .L13bcad
.L13bcab:
	xor ebx, ebx
.L13bcad:
	mov rdi, rbx
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_motion_component_13bc89, . - get_ped_motion_component_13bc89
.endif

// Returns bit 2 of a flag byte in a ped's component 18.
.ifndef FROM_C_get_ped_component_flag
	.section .text.get_ped_component_flag,"ax",@progbits
	.globl get_ped_component_flag
	.type get_ped_component_flag,@function
get_ped_component_flag:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	call is_entity_vehicle
	xor ebx, ebx
	test eax, eax
	je .L13bd18
	push 18
	pop rsi
	mov rdi, r14
	call get_entity_extension
	mov r14, rax
	jmp .L13bd1b
.L13bd18:
	xor r14d, r14d
.L13bd1b:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L13bd36
	movzx eax, byte ptr [r14 + 16]
	mov ecx, 258
	bextr ebx, eax, ecx
.L13bd36:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_ped_component_flag, . - get_ped_component_flag
.endif

// Checks whether the ped's state byte is 1, 5 or 6.
.ifndef FROM_C_is_ped_motion_state_kind
	.section .text.is_ped_motion_state_kind,"ax",@progbits
	.globl is_ped_motion_state_kind
	.type is_ped_motion_state_kind,@function
is_ped_motion_state_kind:
	mov cl, byte ptr [rdi + 250]
	xor eax, eax
	cmp cl, 7
	setb al
	push 98
	pop rdx
	shrx ecx, edx, ecx
	and eax, ecx
	ret
	.size is_ped_motion_state_kind, . - is_ped_motion_state_kind
.endif

// Copies up to ten entries from a ped's component 50.
.ifndef FROM_C_copy_ped_task_list
	.section .text.copy_ped_task_list,"ax",@progbits
	.globl copy_ped_task_list
	.type copy_ped_task_list,@function
copy_ped_task_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r12, rdi
	call is_entity_vehicle
	xor r14d, r14d
	test eax, eax
	je .L13be11
	push 50
	pop rsi
	mov rdi, r12
	call get_entity_extension
	mov r15, rax
	jmp .L13be14
.L13be11:
	xor r15d, r15d
.L13be14:
	mov rdi, r15
	mov rsi, r12
	call are_vehicle_wheels_consistent
	test eax, eax
	je .L13be35
	mov eax, dword ptr [r15 + 148]
	cmp eax, 10
	push 10
	pop r14
	cmovl r14d, eax
.L13be35:
	mov eax, r14d
	xor ecx, ecx
	sar eax, 31
	andn eax, eax, r14d
.L13be42:
	cmp rax, rcx
	je .L13be5b
	mov rdx, qword ptr [r15 + 152]
	mov rdx, qword ptr [rdx + 8*rcx]
	mov qword ptr [rbx + 8*rcx], rdx
	inc rcx
	jmp .L13be42
.L13be5b:
	mov eax, r14d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_ped_task_list, . - copy_ped_task_list
.endif

// Checks whether a vehicle can be read from the ped.
.ifndef FROM_C_is_ped_in_vehicle
	.section .text.is_ped_in_vehicle,"ax",@progbits
	.globl is_ped_in_vehicle
	.type is_ped_in_vehicle,@function
is_ped_in_vehicle:
	push rbp
	mov rbp, rsp
	call get_ped_vehicle
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.size is_ped_in_vehicle, . - is_ped_in_vehicle
.endif

// Checks whether a vehicle can be read from the entity.
.ifndef FROM_C_is_entity_in_vehicle
	.section .text.is_entity_in_vehicle,"ax",@progbits
	.globl is_entity_in_vehicle
	.type is_entity_in_vehicle,@function
is_entity_in_vehicle:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rsi, [rbp - 16]
	call get_ped_vehicle
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	add rsp, 16
	pop rbp
	ret
	.size is_entity_in_vehicle, . - is_entity_in_vehicle
.endif

// Starts loading a model for a new ped, one at a time.
.ifndef FROM_C_request_ped_spawn
	.section .text.request_ped_spawn,"ax",@progbits
	.globl request_ped_spawn
	.type request_ped_spawn,@function
request_ped_spawn:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	cmp dword ptr [rip + ped_spawn_request_state], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 48], ymm0
	je .L153664
	lea rdi, [rip + aAPedIsStillLoa]
	vzeroupper
	call translate_text
	mov rdi, rax
	call show_refusal_message
	xor ebx, ebx
	jmp .L153715
.L153664:
	mov dword ptr [rip + ped_spawn_request_target], esi
	and dword ptr [rip + data_2eca70], 0
	and dword ptr [rip + ped_spawn_wait_count], 0
	and qword ptr [rsp], 0
	xor ebx, ebx
	mov qword ptr [rip + ped_spawn_request_model], rdi
	mov dword ptr [rip + ped_spawn_request_kind], edx
	mov dword ptr [rip + ped_spawn_request_variant], ecx
	mov r14, rdi
	mov dword ptr [rip + ped_spawn_request_state], 1
	push 2
	pop rsi
	mov edi, NATIVE_REQUEST_MODEL
	mov rdx, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_with_arguments
	mov eax, GAME_CODE_2EC0430
	mov rdi, r14
	xor esi, esi
	call rax
	mov qword ptr [rip + ped_spawn_model_request], rax
	mov dword ptr [rip + int_2eca90], edx
	test eax, eax
	je .L153710
	vmovups ymm0, ymmword ptr [rbp - 48]
	lea rdi, [rip + ped_spawn_model_request]
	lea rdx, [rip + peds_data_2ecaa0]
	mov eax, GAME_CODE_1D07E80
	xor esi, esi
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call rax
	mov dword ptr [rip + ped_spawn_request_state], 2
	push 1
	pop rbx
	jmp .L153715
.L153710:
	call cancel_ped_spawn
.L153715:
	mov eax, ebx
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
	.size request_ped_spawn, . - request_ped_spawn
.endif

// Unsure: checks an entity is a ped and passes a second test.
.ifndef FROM_C_is_ped_ready_for_task
	.section .text.is_ped_ready_for_task,"ax",@progbits
	.globl is_ped_ready_for_task
	.type is_ped_ready_for_task,@function
is_ped_ready_for_task:
	push rbp
	mov rbp, rsp
	call get_entity_from_handle
	test rax, rax
	je .L153942
	mov rdi, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L153942
	pop rbp
	jmp has_free_task_slots
.L153942:
	xor eax, eax
	pop rbp
	ret
	.size is_ped_ready_for_task, . - is_ped_ready_for_task
.endif

// Releases the pending model request and reports a failure.
.ifndef FROM_C_cancel_ped_spawn
	.section .text.cancel_ped_spawn,"ax",@progbits
	.globl cancel_ped_spawn
	.type cancel_ped_spawn,@function
cancel_ped_spawn:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + ped_spawn_request_state]
	cmp eax, 2
	jl .L153969
	lea rdi, [rip + ped_spawn_model_request]
	mov eax, GAME_CODE_2EEE7D0
	call rax
	mov eax, dword ptr [rip + ped_spawn_request_state]
.L153969:
	test eax, eax
	je .L15397e
	mov rsi, qword ptr [rip + ped_spawn_request_model]
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	call call_native_one_argument
.L15397e:
	cmp dword ptr [rip + data_2eca70], 0
	je .L153991
	push 3
	pop rdi
	call play_ui_sound
	jmp .L1539ae
.L153991:
	cmp dword ptr [rip + ped_spawn_request_kind], 6
	jg .L1539ae
	lea rdi, [rip + aNoPedWasSpawne]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L1539ae:
	and dword ptr [rip + ped_spawn_request_state], 0
	pop rbp
	ret
	.size cancel_ped_spawn, . - cancel_ped_spawn
.endif

// Unsure: passes a fixed packed value to a ped native.
.ifndef FROM_C_set_ped_packed_value
	.section .text.set_ped_packed_value,"ax",@progbits
	.globl set_ped_packed_value
	.type set_ped_packed_value,@function
set_ped_packed_value:
	movabs rcx, 4296096211499
	mov rax, rdi
	mov qword ptr [rip + peds_long_2ecca0], rcx
	mov dword ptr [rip + peds_int_2ecca8], esi
	cmp dword ptr [rip + is_special_ped_state_active], 0
	je .L1545b0
	cmp dword ptr [rip + int_2eaa98], 0
	je .L1545cd
.L1545b0:
	lea rcx, [rip + peds_long_2ecca0]
	push 3
	pop rdx
	mov edi, NATIVE_REQUEST_RAGDOLL_FOR_PED
	mov rsi, rax
	xor r8d, r8d
	xor r9d, r9d
	jmp call_native_int
.L1545cd:
	ret
	.size set_ped_packed_value, . - set_ped_packed_value
.endif

// Waits for the requested ped model to load, retrying or giving up.
.ifndef FROM_C_poll_preview_model
	.section .text.poll_preview_model,"ax",@progbits
	.globl poll_preview_model
	.type poll_preview_model,@function
poll_preview_model:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 120
	mov eax, dword ptr [rip + ped_preview_load_state]
	cmp eax, 2
	je .L156180
	cmp eax, 1
	jne .L1561e2
	mov rsi, qword ptr [rip + ped_preview_model_hash]
	mov edi, NATIVE_HAS_MODEL_LOADED
	call call_native_one_argument
	test eax, eax
	je .L1561e9
	mov rdi, qword ptr [rip + ped_preview_model_hash]
	mov eax, GAME_CODE_2EC0430
	xor esi, esi
	call rax
	mov qword ptr [rip + ped_preview_model_request], rax
	mov dword ptr [rip + peds_int_2ed490], edx
	test eax, eax
	je .L1561fe
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + ped_preview_model_request]
	lea rdx, [rip + peds_data_2ed5c0]
	mov eax, GAME_CODE_1D07E80
	xor esi, esi
	vmovups ymmword ptr [rbp - 64], ymm0
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call rax
	mov dword ptr [rip + ped_preview_load_state], 2
	and dword ptr [rip + ped_preview_wait_frames], 0
	jmp .L1561e2
.L156180:
	mov rax, qword ptr [rip + ped_preview_model_request]
	lea rsi, [rbp - 32]
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 64]
	vmovups ymmword ptr [rbx], ymm0
	mov qword ptr [rsi], rax
	mov eax, dword ptr [rip + peds_int_2ed490]
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	test byte ptr [rbx], 1
	jne .L1561d8
	mov eax, dword ptr [rip + ped_preview_wait_frames]
	inc eax
	mov dword ptr [rip + ped_preview_wait_frames], eax
	cmp eax, 301
	jb .L1561e2
	call drop_pending_ped_spawn
	jmp .L1561e2
.L1561d8:
	mov dword ptr [rip + ped_preview_load_state], 3
.L1561e2:
	add rsp, 120
	pop rbx
	pop rbp
	ret
.L1561e9:
	mov eax, dword ptr [rip + ped_preview_wait_frames]
	inc eax
	mov dword ptr [rip + ped_preview_wait_frames], eax
	cmp eax, 301
	jb .L156209
.L1561fe:
	add rsp, 120
	pop rbx
	pop rbp
	jmp drop_pending_ped_spawn
.L156209:
	mov cx, 30
	xor edx, edx
	div cx
	test dx, dx
	jne .L1561e2
	mov rax, qword ptr [rip + ped_preview_model_hash]
	lea rsi, [rbp - 32]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 64]
	vmovups ymmword ptr [rcx], ymm0
	mov qword ptr [rsi], rax
	and qword ptr [rsi + 8], 0
	push 2
	pop rdx
	mov edi, NATIVE_REQUEST_MODEL
	vzeroupper
	call call_native_guarded
	jmp .L1561e2
	.size poll_preview_model, . - poll_preview_model
.endif

// Releases the spawned peds selected by a bit mask.
.ifndef FROM_C_remove_spawned_peds_by_mask
	.section .text.remove_spawned_peds_by_mask,"ax",@progbits
	.globl remove_spawned_peds_by_mask
	.type remove_spawned_peds_by_mask,@function
remove_spawned_peds_by_mask:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edi
	xor r15d, r15d
	push 3
	pop r14
	xor r12d, r12d
.L15649c:
	cmp r12, 32
	je .L1564c3
	bt ebx, r12d
	jae .L1564ba
	mov rdi, qword ptr [rip + bodyguard_handles]
	mov esi, r14d
	add rdi, r15
	call delete_tracked_entity
.L1564ba:
	inc r12
	add r15, 16
	jmp .L15649c
.L1564c3:
	not ebx
	and dword ptr [rip + spawned_ped_first_mask], ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_spawned_peds_by_mask, . - remove_spawned_peds_by_mask
.endif

// Picks a random model from a group and requests it.
.ifndef FROM_C_request_random_ped_of_group
	.section .text.request_random_ped_of_group,"ax",@progbits
	.globl request_random_ped_of_group
	.type request_random_ped_of_group,@function
request_random_ped_of_group:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xor r12d, r12d
	cmp edi, 7
	lea rcx, [rip + text_26ea10]
	mov r15, qword ptr [rip + local_player_slot_table]
	cmovb r12d, edi
	imul rax, r12, 12
	movzx r14d, word ptr [rax + rcx + 30]
	movzx ebx, word ptr [rax + rcx + 28]
	mov edi, r14d
	call get_random_below_1049e0
	cdqe
	mov edi, r14d
	add rax, rbx
	imul rax, rax, 12
	mov r15, qword ptr [r15 + rax]
	call get_random_below_1049e0
	add ebx, eax
	mov rdi, r15
	mov esi, ebx
	call request_ped_spawn_model
	mov dword ptr [rip + data_2ed46c], r12d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size request_random_ped_of_group, . - request_random_ped_of_group
.endif

// Requests a ped model and records the pending spawn.
.ifndef FROM_C_request_ped_spawn_model
	.section .text.request_ped_spawn_model,"ax",@progbits
	.globl request_ped_spawn_model
	.type request_ped_spawn_model,@function
request_ped_spawn_model:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov ebx, esi
	mov r14, rdi
	call drop_pending_ped_spawn
	mov rdi, r14
	call is_model_allowed
	test eax, eax
	jne .L1566fd
	lea rsi, [rbp - 32]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 64]
	mov qword ptr [rsi], r14
	and qword ptr [rsi + 8], 0
	vmovups ymmword ptr [rcx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_REQUEST_MODEL
	vzeroupper
	call call_native_guarded
	movabs rax, -4294967295
	mov qword ptr [rip + ped_preview_model_hash], r14
	mov dword ptr [rip + peds_int_2ed470], ebx
	mov qword ptr [rip + ped_preview_load_state], rax
	and qword ptr [rip + ped_preview_wait_frames], 0
.L1566fd:
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.size request_ped_spawn_model, . - request_ped_spawn_model
.endif

// Creates the loaded ped near the player and stores it.
.ifndef FROM_C_create_requested_ped
	.section .text.create_requested_ped,"ax",@progbits
	.globl create_requested_ped
	.type create_requested_ped,@function
create_requested_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov edx, dword ptr [rip + scale_target_ring_position]
	mov r14d, esi
	mov r15, rdi
	mov rdi, qword ptr [rip + bodyguard_handles]
	mov esi, dword ptr [rip + scaled_bodyguard_mask]
	and edx, 31
	call find_free_bit_slot
	test eax, eax
	js .L156879
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	xor ebx, ebx
	cmp dword ptr [rip + ped_preview_load_state], 3
	mov r12d, 0
	jne .L156858
	mov rdi, qword ptr [rip + ped_preview_model_hash]
	mov r13, rax
	call find_item_table_index
	test eax, eax
	mov r12d, eax
	setne al
	test r13, r13
	setne cl
	and cl, al
	cmp cl, 1
	jne .L156858
	lea rcx, [rip + ped_preview_model_request]
	mov edi, r12d
	mov rsi, r15
	mov rdx, r13
	call create_explosion
	test rax, rax
	je .L156858
	lea r12, [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rax
	mov r15, rax
	mov rsi, r12
	vmovaps xmmword ptr [r12], xmm0
	call get_entity_script_handle
	mov rdi, qword ptr [rip + bodyguard_handles]
	lea rsi, [rip + scale_target_ring_position]
	push 1
	pop rbx
	mov rdx, r12
	mov ecx, ebx
	call store_placed_entity
	cmp eax, -1
	je .L156871
	movzx ecx, word ptr [rip + peds_int_2ed470]
	mov edx, dword ptr [rip + spawned_ped_first_mask]
	mov edi, dword ptr [rip + spawned_ped_second_mask]
	mov r9d, eax
	lea r10, [rip + spawned_ped_slot_ids]
	mov esi, edx
	mov r8d, edi
	btr edx, eax
	btr edi, eax
	mov word ptr [r10 + 2*r9], cx
	bts esi, eax
	bts r8d, eax
	cmp dword ptr [rip + int_2ed4a4], 0
	cmovne edi, r8d
	mov dword ptr [rip + spawned_ped_second_mask], edi
	test r14d, r14d
	cmovne edx, esi
	mov dword ptr [rip + spawned_ped_first_mask], edx
	jne .L156850
	mov rdx, qword ptr [rip + ped_preview_model_hash]
	lea rdi, [rip + aSppMadeXModelX]
	mov rsi, r15
	xor eax, eax
	call write_log_line
.L156850:
	inc dword ptr [rip + data_2ed478]
	jmp .L15687b
.L156858:
	mov edx, dword ptr [rip + ped_preview_load_state]
	lea rdi, [rip + aSppCreateRefus]
	mov esi, r12d
	xor eax, eax
	call write_log_line
	jmp .L15687b
.L156871:
	mov rdi, r15
	call remove_entity_from_world
.L156879:
	xor ebx, ebx
.L15687b:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_requested_ped, . - create_requested_ped
.endif

// Cancels a pending ped spawn and releases its model.
.ifndef FROM_C_drop_pending_ped_spawn
	.section .text.drop_pending_ped_spawn,"ax",@progbits
	.globl drop_pending_ped_spawn
	.type drop_pending_ped_spawn,@function
drop_pending_ped_spawn:
	push rbp
	mov rbp, rsp
	mov edx, dword ptr [rip + ped_preview_load_state]
	test edx, edx
	je .L1568c0
	cmp edx, 3
	je .L1568c0
	mov rsi, qword ptr [rip + ped_preview_model_hash]
	mov ecx, dword ptr [rip + ped_preview_wait_frames]
	lea rdi, [rip + aSppModelXDropp]
	xor eax, eax
	call write_log_line
	mov edx, dword ptr [rip + ped_preview_load_state]
.L1568c0:
	cmp edx, 2
	jl .L1568d3
	lea rdi, [rip + ped_preview_model_request]
	mov eax, GAME_CODE_2EEE7D0
	call rax
.L1568d3:
	mov rsi, qword ptr [rip + ped_preview_model_hash]
	test rsi, rsi
	je .L1568e9
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	call call_native_one_argument
.L1568e9:
	and dword ptr [rip + ped_preview_load_state], 0
	and qword ptr [rip + ped_preview_model_hash], 0
	pop rbp
	ret
	.size drop_pending_ped_spawn, . - drop_pending_ped_spawn
.endif

// Unsure: fetches an entry by hash from data attached to the ped model.
.ifndef FROM_C_get_ped_data_entry
	.section .text.get_ped_data_entry,"ax",@progbits
	.globl get_ped_data_entry
	.type get_ped_data_entry,@function
get_ped_data_entry:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, esi
	mov r14, rdi
	call is_valid_pointer
	test eax, eax
	je .L15eaf5
	mov edi, dword ptr [r14 + 156]
	mov eax, GAME_CODE_411360
	call rax
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .L15eaf9
	mov r14, qword ptr [r14 + 1640]
	jmp .L15eafc
.L15eaf5:
	xor eax, eax
	jmp .L15eb2d
.L15eaf9:
	xor r14d, r14d
.L15eafc:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L15eb19
	mov eax, GAME_CODE_20684D0
	mov rdi, r14
	mov esi, ebx
	call rax
	mov rbx, rax
	jmp .L15eb1b
.L15eb19:
	xor ebx, ebx
.L15eb1b:
	mov rdi, rbx
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmovne rax, rbx
.L15eb2d:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_ped_data_entry, . - get_ped_data_entry
.endif

// Returns the game data fetched for an entity's model, or zero.
.ifndef FROM_C_get_ped_movement_data
	.section .text.get_ped_movement_data,"ax",@progbits
	.globl get_ped_movement_data
	.type get_ped_movement_data,@function
get_ped_movement_data:
	test rdi, rdi
	je .L15f4fe
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_411500
	jmp rax
.L15f4fe:
	xor eax, eax
	ret
	.size get_ped_movement_data, . - get_ped_movement_data
.endif

// Unsure: reads one bit from data of the ped model's active entry.
.ifndef FROM_C_get_ped_weapon_state_flag
	.section .text.get_ped_weapon_state_flag,"ax",@progbits
	.globl get_ped_weapon_state_flag
	.type get_ped_weapon_state_flag,@function
get_ped_weapon_state_flag:
	push rbp
	mov rbp, rsp
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_8D3E50
	call rax
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	je .L161946
	mov rcx, qword ptr [rcx + 48]
	test rcx, rcx
	je .L161946
	movzx eax, byte ptr [GAME_C54EF60]
	xor esi, esi
	imul rax, rax, 6
	lea rdx, [rcx + rax + 24]
	xor eax, eax
.L161918:
	cmp rsi, 6
	je .L161946
	movzx edi, byte ptr [rdx + rsi]
	inc rsi
	cmp rdi, 30
	je .L161918
	mov rcx, qword ptr [rcx + 8*rdi + 160]
	test rcx, rcx
	je .L161946
	mov eax, 257
	bextr eax, dword ptr [rcx + 1452], eax
.L161946:
	pop rbp
	ret
	.size get_ped_weapon_state_flag, . - get_ped_weapon_state_flag
.endif

// Takes control of the selected, nearest or viewed ped.
.ifndef FROM_C_possess_ped
	.section .text.possess_ped,"ax",@progbits
	.globl possess_ped
	.type possess_ped,@function
possess_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	mov r12d, edx
	mov rbx, rsi
	mov r14, rdi
	cmp edx, 1
	je .L162830
	cmp r12d, 2
	je .L162861
	cmp r12d, 13
	je .L162830
	cmp r12d, 10
	jne .L162d4d
.L162830:
	push 16
	pop rdi
	call take_button_press
	test eax, eax
	je .L162861
	lea rdi, [rip + aNotAllowedInAV]
	call translate_text
	mov rdi, rax
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp show_refusal_message
.L162861:
	mov rdi, r14
	call get_entity_from_handle
	vxorps xmm0, xmm0, xmm0
	mov edi, GAME_B4F6398
	mov r15, rax
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 256], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 96], xmm0
	vzeroupper
	call read_game_global_pointer
	mov qword ptr [rbp - 104], rax
	mov eax, r12d
	mov qword ptr [rbp - 112], rax
	cmp r12d, 2
	jne .L1628f5
	lea rdi, [rip + possess_target_ped]
	call get_entity_from_handle
	test rax, rax
	je .L1628da
	lea rsi, [rip + possess_target_ped]
	mov rdi, r14
	mov rbx, rax
	call are_handles_equal
	test eax, eax
	je .L162cb8
.L1628da:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + possess_target_ped], xmm0
	mov dword ptr [rip + pending_character_swap_steps], 4
	jmp .L162d4d
.L1628f5:
	mov dword ptr [rbp - 72], r12d
	cmp r12d, 13
	jne .L16297a
	push -1
	pop rdi
	call get_bodyguard_handle
	lea r12, [rip + aNoPedSelected]
	test rax, rax
	je .L162d3d
	mov rdi, rax
	mov rbx, rax
	call get_entity_from_handle
	test rax, rax
	je .L162d31
	cmp rax, r15
	je .L162d31
	cmp byte ptr [rax + 48], 3
	mov rdx, qword ptr [rbp - 104]
	jne .L162d36
	test rdx, rdx
	je .L16295d
	mov ecx, dword ptr [rax + 156]
	and ecx, 131071
	cmp byte ptr [rdx + rcx], 4
	ja .L162d36
.L16295d:
	mov rdi, rax
	call can_take_over_ped
	test eax, eax
	je .L162d36
	vmovups xmm0, xmmword ptr [rbx]
	mov r12d, dword ptr [rbp - 72]
	jmp .L162ce0
.L16297a:
	lea r12, [rbp - 208]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	xor r15d, r15d
	mov rcx, r12
	call call_native_guarded
	mov rdi, r14
	mov qword ptr [rbp - 136], r14
	call get_entity_from_handle
	mov rdi, r12
	mov qword ptr [rbp - 160], rax
	call get_entity_from_handle
	mov edi, GAME_E0ECE80
	mov qword ptr [rbp - 152], rax
	call read_game_global_pointer
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + peds_int_2cb0c0]
	lea rdi, [rbp - 288]
	mov rsi, rbx
	mov r12, rax
	vmovss dword ptr [rbp - 44], xmm0
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + peds_int_2cb0c0]
	vmovss dword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 144], rbx
	call setup_camera_aim_ray
	mov dword ptr [rbp - 76], 0
	test r12, r12
	je .L162a15
	mov eax, dword ptr [r12 + 12]
	mov ecx, 4096
	cmp eax, ecx
	cmovb ecx, eax
	mov dword ptr [rbp - 76], ecx
.L162a15:
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rip + peds_int_2400d8]
	xor r13d, r13d
	xor r14d, r14d
	vmulss xmm0, xmm0, dword ptr [rbp - 44]
	vmovss dword ptr [rbp - 68], xmm1
	vmovaps xmm1, xmm0
	vmovss dword ptr [rbp - 120], xmm0
	vmovss dword ptr [rbp - 52], xmm0
	mov qword ptr [rbp - 64], 0
.L162a48:
	cmp r15d, dword ptr [rbp - 76]
	je .L162c3b
	mov edi, r15d
	vmovss dword ptr [rbp - 44], xmm1
	mov rbx, r13
	call get_ped_by_pool_index
	mov r12, rax
	test rax, rax
	je .L162a71
	mov r13, qword ptr [r12 + 32]
	jmp .L162a74
.L162a71:
	xor r13d, r13d
.L162a74:
	vmovss xmm0, dword ptr [rbp - 44]
	test r13, r13
	je .L162ab4
	cmp r12, qword ptr [rbp - 160]
	je .L162ab4
	cmp r12, qword ptr [rbp - 152]
	je .L162ab4
	cmp byte ptr [r12 + 48], 3
	jne .L162ab4
	mov rcx, qword ptr [rbp - 104]
	test rcx, rcx
	je .L162ac0
	mov eax, dword ptr [r12 + 156]
	and eax, 131071
	cmp byte ptr [rcx + rax], 4
	jbe .L162ac0
.L162ab4:
	vmovaps xmm1, xmm0
.L162ab8:
	mov r13, rbx
.L162abb:
	inc r15d
	jmp .L162a48
.L162ac0:
	mov rdi, r12
	call can_take_over_ped
	test eax, eax
	je .L162c31
	mov rdi, r12
	call is_entity_type_state_three
	test eax, eax
	je .L162b0b
	xor r13d, r13d
.L162adf:
	mov edi, r13d
	call get_bodyguard_handle
	test rax, rax
	je .L162c31
	mov rcx, qword ptr [rax + 8]
	or rcx, qword ptr [rax]
	je .L162b06
	mov rdi, rax
	call get_entity_from_handle
	cmp rax, r12
	je .L162b1c
.L162b06:
	inc r13d
	jmp .L162adf
.L162b0b:
	cmp dword ptr [r13 + 612], 4138141302
	jne .L162c31
.L162b1c:
	mov rdi, r12
	lea rsi, [rbp - 128]
	call get_entity_coords_2d
	mov rax, qword ptr [rbp - 144]
	vmovss xmm1, dword ptr [rbp - 124]
	vmovss xmm0, dword ptr [rbp - 128]
	vmovss xmm2, dword ptr [r12 + 120]
	vsubss xmm1, xmm1, dword ptr [rax + 4]
	vsubss xmm0, xmm0, dword ptr [rax]
	vsubss xmm2, xmm2, dword ptr [rax + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm1, dword ptr [rbp - 120]
	jae .L162c31
	lea rdi, [rbp - 288]
	mov rsi, r12
	vmovss dword ptr [rbp - 48], xmm1
	call score_entity_in_view
	vmovss xmm3, dword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rbp - 52]
	vmovss xmm2, dword ptr [rbp - 44]
	mov r13, rbx
	vucomiss xmm1, xmm3
	vmovss xmm1, dword ptr [rip + int_240138]
	vcmpltss xmm4, xmm3, xmm2
	cmova r14, r12
	vcmpltss xmm1, xmm1, xmm0
	vandps xmm1, xmm1, xmm4
	vmovd eax, xmm1
	vmovaps xmm1, xmm3
	test al, 1
	jne .L162bbb
	vmovaps xmm1, xmm2
.L162bbb:
	mov rax, qword ptr [rbp - 64]
	lea rbx, [rbp - 176]
	cmovne rax, r12
	mov qword ptr [rbp - 64], rax
	vucomiss xmm0, dword ptr [rbp - 68]
	jbe .L162c1e
	mov rdi, r12
	mov rsi, rbx
	vmovss dword ptr [rbp - 116], xmm0
	vmovss dword ptr [rbp - 44], xmm1
	call get_entity_script_handle
	mov rax, qword ptr [rbp - 168]
	or rax, qword ptr [rbp - 176]
	je .L162c14
	mov rdi, rbx
	call is_entity_visible_native
	test eax, eax
	je .L162c10
	vmovss xmm0, dword ptr [rbp - 116]
	vmovss dword ptr [rbp - 68], xmm0
.L162c10:
	cmovne r13, r12
.L162c14:
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss xmm3, dword ptr [rbp - 48]
.L162c1e:
	vmovss xmm0, dword ptr [rbp - 52]
	vminss xmm0, xmm3, xmm0
	vmovss dword ptr [rbp - 52], xmm0
	jmp .L162abb
.L162c31:
	vmovss xmm1, dword ptr [rbp - 44]
	jmp .L162ab8
.L162c3b:
	mov r12d, dword ptr [rbp - 72]
	mov r15, qword ptr [rbp - 112]
	mov rbx, r13
	test r13, r13
	jne .L162c6d
	mov rax, qword ptr [rbp - 64]
	mov rbx, rax
	test rax, rax
	jne .L162c6d
	cmp r12d, 1
	jne .L162e02
	test r14, r14
	je .L162e02
	mov rbx, r14
.L162c6d:
	cmp qword ptr [rbp - 64], 0
	lea rax, [rip + peds_data_24a46c]
	lea rcx, [rip + aNearestInTheVi]
	lea rdx, [rip + aInView]
	lea rdi, [rip + aPossessReqDS]
	mov rsi, r15
	cmove rcx, rax
	test r13, r13
	cmove rdx, rcx
	xor eax, eax
	call write_log_line
	lea rsi, [rbp - 96]
	mov rdi, rbx
	call get_entity_script_handle
	mov r14, qword ptr [rbp - 136]
	jmp .L162ce9
.L162cb8:
	cmp qword ptr [rbp - 104], 0
	je .L162cd8
	mov eax, dword ptr [rbx + 156]
	mov rcx, qword ptr [rbp - 104]
	and eax, 131071
	cmp byte ptr [rcx + rax], 5
	jae .L1628da
.L162cd8:
	vmovaps xmm0, xmmword ptr [rip + possess_target_ped]
.L162ce0:
	mov r15, qword ptr [rbp - 112]
	vmovaps xmmword ptr [rbp - 96], xmm0
.L162ce9:
	lea rdi, [rbp - 96]
	call get_entity_from_handle
	mov rdi, rax
	call can_take_over_ped
	test eax, eax
	je .L162d13
	lea rdi, [rbp - 96]
	call get_model_hash_by_handle
	mov rdi, rax
	call is_model_allowed
	test eax, eax
	je .L162d5f
.L162d13:
	mov rdx, qword ptr [rbp - 96]
	lea rdi, [rip + aPossessReqDPed]
	mov rsi, r15
	xor eax, eax
	call write_log_line
	lea rdi, [rip + aThisPedCanTBeP]
	jmp .L162d40
.L162d31:
	test rax, rax
	je .L162d3d
.L162d36:
	lea r12, [rip + aThisPedCanTBeP]
.L162d3d:
	mov rdi, r12
.L162d40:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L162d4d:
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L162d5f:
	vmovaps xmm0, xmmword ptr [rbp - 96]
	lea rsi, [rbp - 256]
	vmovups xmmword ptr [rsi + 8], xmm0
	push 6
	pop rdx
	lea rbx, [rbp - 208]
	mov edi, NATIVE_CHANGE_PLAYER_TO_PED
	mov rcx, rbx
	call call_native_guarded
	test byte ptr [rbx], 1
	jne .L162daa
	mov rdx, qword ptr [rbp - 96]
	lea rdi, [rip + aPossessReqDThe]
	mov rsi, r15
	xor eax, eax
	call write_log_line
	lea rdi, [rip + aTheGameRefused_8]
	jmp .L162d40
.L162daa:
	mov rsi, qword ptr [rbp - 96]
	lea rdi, [rip + aPossessXReqD]
	mov rdx, r15
	xor eax, eax
	call write_log_line
	cmp r12d, 2
	jne .L162dcb
	vxorps xmm0, xmm0, xmm0
	jmp .L162de0
.L162dcb:
	mov rax, qword ptr [rip + data_2eeaa8]
	or rax, qword ptr [rip + possess_target_ped]
	jne .L162de8
	vmovups xmm0, xmmword ptr [r14]
.L162de0:
	vmovaps xmmword ptr [rip + possess_target_ped], xmm0
.L162de8:
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmmword ptr [rip + possess_original_ped], xmm0
	push 3
	pop rdi
	call play_ui_sound
	jmp .L162d4d
.L162e02:
	movsxd rcx, dword ptr [rip + peds_int_2cb0c0]
	test r14, r14
	lea rax, [rip + aAtAll]
	lea rdx, [rip + aInView]
	lea rbx, [rip + aNobodyInViewWi]
	lea rdi, [rip + aPossessReqDNob]
	mov rsi, r15
	cmove rdx, rax
	lea rax, [rip + aNobodyWithin]
	cmove rbx, rax
	xor eax, eax
	call write_log_line
	mov rdi, rbx
	call translate_text
	mov edx, dword ptr [rip + peds_int_2cb0c0]
	mov rsi, rax
	lea rdi, [rip + aSDM]
	xor eax, eax
	call notify_formatted
	jmp .L162d4d
	.size possess_ped, . - possess_ped
.endif

// Unsure: toggles a native state on the possessed entity as its stance changes.
.ifndef FROM_C_update_possessed_ped_state
	.section .text.update_possessed_ped_state,"ax",@progbits
	.globl update_possessed_ped_state
	.type update_possessed_ped_state,@function
update_possessed_ped_state:
	mov eax, dword ptr [rip + peds_data_2ee844]
	or eax, esi
	je .L163051
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor r14d, r14d
	test byte ptr [rdi + 232], 64
	mov ebx, esi
	je .L162fca
	mov al, byte ptr [rdi + 53]
	and al, 16
	cmp al, 1
	push 2
	pop r14
	sbb r14d, 0
.L162fca:
	lea rsi, [rip + swapped_player_ped]
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_ALPHA
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov ecx, dword ptr [rip + peds_data_2ee844]
	movzx eax, al
	mov esi, r14d
	test ecx, ecx
	setne dl
	xor esi, 1
	xor ecx, eax
	or ecx, esi
	sete cl
	and cl, dl
	test ebx, ebx
	je .L163052
	test cl, cl
	jne .L16302a
	test eax, eax
	mov ecx, eax
	cmovne eax, r14d
	cmp dword ptr [rip + is_possession_blocked], 0
	cmove eax, r14d
	mov dword ptr [rip + possessed_ped_health_state], eax
	mov dword ptr [rip + peds_int_2ee848], ecx
.L16302a:
	movsxd rcx, ebx
	lea rsi, [rip + swapped_player_ped]
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_ALPHA
.L16303c:
	xor r8d, r8d
.L16303f:
	xor r9d, r9d
	call call_native_int
.L163047:
	mov dword ptr [rip + peds_data_2ee844], ebx
	pop rbx
	pop r14
	pop rbp
.L163051:
	ret
.L163052:
	test cl, cl
	je .L163047
	mov eax, dword ptr [rip + possessed_ped_health_state]
	test eax, eax
	je .L163082
	movsxd rcx, dword ptr [rip + peds_int_2ee848]
	xor r8d, r8d
	cmp eax, 2
	lea rsi, [rip + swapped_player_ped]
	sete r8b
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_ALPHA
	jmp .L16303f
.L163082:
	lea rsi, [rip + swapped_player_ped]
	push 2
	pop rdx
	mov edi, NATIVE_RESET_ENTITY_ALPHA
	xor ecx, ecx
	jmp .L16303c
	.size update_possessed_ped_state, . - update_possessed_ped_state
.endif

// Freezes or unfreezes an entity and sets its collision, restoring the old state.
.ifndef FROM_C_freeze_ped_without_collision
	.section .text.freeze_ped_without_collision,"ax",@progbits
	.globl freeze_ped_without_collision
	.type freeze_ped_without_collision,@function
freeze_ped_without_collision:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	mov r14, rdi
	call get_entity_from_handle
	mov r15, rax
	test ebx, ebx
	setne al
	test r15, r15
	setne cl
	and cl, al
	cmp cl, 1
	jne .L163114
	mov edi, dword ptr [r15 + 156]
	mov eax, GAME_CODE_4113B0
	call rax
	movzx ecx, byte ptr [r15 + 49]
	mov edx, 257
	bextr ecx, ecx, edx
	mov dword ptr [rip + peds_int_2ee89c], ecx
	test rax, rax
	je .L163120
	xor ecx, ecx
	test byte ptr [rax + 555], 16
	sete cl
	jmp .L163123
.L163114:
	mov eax, dword ptr [rip + peds_int_2ee89c]
	or eax, ebx
	jne .L163129
	jmp .L16314e
.L163120:
	push 1
	pop rcx
.L163123:
	mov dword ptr [rip + peds_int_2ee8a0], ecx
.L163129:
	xor r8d, r8d
	test ebx, ebx
	mov rdx, qword ptr [r14]
	mov rcx, qword ptr [r14 + 8]
	sete r8b
	and qword ptr [rsp], 0
	push 4
	pop rsi
	mov edi, NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION
	xor r9d, r9d
	call call_native_with_arguments
.L16314e:
	mov rdx, qword ptr [r14]
	mov rcx, qword ptr [r14 + 8]
	mov eax, 0
	test ebx, ebx
	jne .L163164
	mov eax, dword ptr [rip + peds_int_2ee8a0]
.L163164:
	and qword ptr [rsp], 0
	movsxd r8, eax
	push 3
	pop rsi
	mov edi, NATIVE_SET_PED_GRAVITY
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size freeze_ped_without_collision, . - freeze_ped_without_collision
.endif

// Checks a ped is not the player, protected or a special model.
.ifndef FROM_C_is_ped_free_to_target
	.section .text.is_ped_free_to_target,"ax",@progbits
	.globl is_ped_free_to_target
	.type is_ped_free_to_target,@function
is_ped_free_to_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	vxorps xmm0, xmm0, xmm0
	mov r15, rsi
	mov rbx, rdi
	vmovups ymmword ptr [rbp - 64], ymm0
	test rdi, rdi
	je .L16346b
	mov r14, qword ptr [rbx + 32]
	jmp .L16346e
.L16346b:
	xor r14d, r14d
.L16346e:
	mov rdi, r14
	vzeroupper
	call is_valid_pointer
	test eax, eax
	je .L163483
	mov r12, qword ptr [r14 + 96]
	jmp .L163486
.L163483:
	xor r12d, r12d
.L163486:
	push 1
	pop r14
	test rbx, rbx
	je .L1634a8
	mov rdi, r15
	call get_entity_from_handle
	cmp rbx, rax
	je .L1634a8
	mov rdi, rbx
	call get_story_character_kind
	test eax, eax
	je .L1634b8
.L1634a8:
	mov eax, r14d
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L1634b8:
	movabs rax, -292211827658082467
	cmp r12, rax
	je .L1634a8
	movabs rax, 7715711471892928598
	cmp r12, rax
	je .L1634a8
	lea r14, [rbp - 64]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, r14
	call call_native_guarded
	mov rdi, r14
	call get_entity_from_handle
	xor r14d, r14d
	cmp rbx, rax
	sete r14b
	jmp .L1634a8
	.size is_ped_free_to_target, . - is_ped_free_to_target
.endif

// Unsure: returns a byte from data of the entity's model, or -1.
.ifndef FROM_C_get_ped_model_type_byte
	.section .text.get_ped_model_type_byte,"ax",@progbits
	.globl get_ped_model_type_byte
	.type get_ped_model_type_byte,@function
get_ped_model_type_byte:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_9B45F0
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	mov ecx, eax
	push -1
	pop rax
	test ecx, ecx
	je .L16360a
	cmp dword ptr [rbx + 24], 0
	jle .L16360a
	movzx eax, byte ptr [rbx + 20]
.L16360a:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_model_type_byte, . - get_ped_model_type_byte
.endif

// Freezes, hides collision and stops an entity, or undoes it.
.ifndef FROM_C_set_ped_parked_state
	.section .text.set_ped_parked_state,"ax",@progbits
	.globl set_ped_parked_state
	.type set_ped_parked_state,@function
set_ped_parked_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	vmovups xmm0, xmmword ptr [rdi]
	mov r14d, edx
	mov r15, rdi
	mov ebx, esi
	vmovaps xmmword ptr [rbp - 64], xmm0
	and qword ptr [rbp - 40], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 96], ymm0
	test edx, edx
	je .L164212
	mov rdi, r15
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L16421d
	movzx eax, byte ptr [rax + 49]
	mov ecx, 257
	bextr eax, eax, ecx
	jmp .L164220
.L164212:
	cmp dword ptr [rip + peds_int_2eede0], 0
	jne .L164226
	jmp .L164237
.L16421d:
	push 1
	pop rax
.L164220:
	mov dword ptr [rip + peds_int_2eede0], eax
.L164226:
	mov esi, r14d
	mov rdi, r15
	xor esi, 1
	vzeroupper
	call set_entity_frozen_1642ec
.L164237:
	mov eax, r14d
	lea rsi, [rbp - 64]
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	vzeroupper
	call call_native_guarded
	mov rdi, r15
	call get_entity_from_handle
	test ebx, ebx
	setne cl
	test rax, rax
	setne dl
	and dl, cl
	mov cl, 1
	cmp dl, 1
	jne .L164285
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_4113B0
	call rax
	test rax, rax
	setne cl
.L164285:
	xor eax, eax
	test r14d, r14d
	jne .L164292
	mov eax, dword ptr [rip + int_2eee00]
.L164292:
	test cl, 1
	mov edi, NATIVE_SET_PED_GRAVITY
	mov ecx, NATIVE_SET_ENTITY_HAS_GRAVITY
	cdqe
	cmove rdi, rcx
	test ebx, ebx
	lea rbx, [rbp - 64]
	mov qword ptr [rbx + 16], rax
	cmove rdi, rcx
	push 3
	pop rdx
	lea r14, [rbp - 96]
	mov rsi, rbx
	mov rcx, r14
	call call_native_guarded
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbx + 16], xmm0
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, rbx
	mov rcx, r14
	call call_native_guarded
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_ped_parked_state, . - set_ped_parked_state
.endif

// Runs a range of state natives on a ped and reports if any is true.
.ifndef FROM_C_is_any_ped_state_active
	.section .text.is_any_ped_state_active,"ax",@progbits
	.globl is_any_ped_state_active
	.type is_any_ped_state_active,@function
is_any_ped_state_active:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12d, esi
	lea rax, [rip + peds_data_279e90]
	mov rbx, rdi
	mov r13d, edx
	xor r14d, r14d
	lea r15, [rax + 8*r12]
.L164a8c:
	cmp r12, r13
	jae .L164ab3
	mov rdi, qword ptr [r15]
	mov rsi, rbx
	push 3
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	or r14, rax
	inc r12
	add r15, 8
	jmp .L164a8c
.L164ab3:
	and r14d, 1
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_any_ped_state_active, . - is_any_ped_state_active
.endif

// Makes nearby peds react to the player peeing and may raise the wanted level.
.ifndef FROM_C_react_witnesses_to_peeing
	.section .text.react_witnesses_to_peeing,"ax",@progbits
	.globl react_witnesses_to_peeing
	.type react_witnesses_to_peeing,@function
react_witnesses_to_peeing:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 360
	lea rbx, [rbp - 384]
	mov dword ptr [rbp - 132], ecx
	mov qword ptr [rbp - 224], rdx
	mov qword ptr [rbp - 168], rsi
	mov qword ptr [rbp - 56], rdi
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call call_native_with_result
	mov rdi, rbx
	call get_entity_from_handle
	mov r13, rax
	push 3
	pop r14
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	xor r12d, r12d
	mov qword ptr [rbp - 72], rax
	vmovaps xmmword ptr [rbp - 320], xmm0
	vmovaps xmmword ptr [rbp - 336], xmm1
.L164b50:
	cmp r12d, 599
	ja .L1650f2
	test r14d, r14d
	je .L1650f2
	cmp byte ptr [rip + pee_witness_count], 23
	ja .L1650f2
	call has_free_task_slots
	test eax, eax
	je .L1650f2
	mov edi, r12d
	call get_ped_by_pool_index
	test rax, rax
	je .L164eb0
	mov rbx, rax
	cmp rax, r13
	je .L164bb3
	mov rsi, qword ptr [rbp - 168]
	mov rdi, rbx
	mov rdx, r13
	call is_ped_a_free_target
	test eax, eax
	je .L164eb0
.L164bb3:
	mov dword ptr [rbp - 44], r14d
	mov r14d, dword ptr [rbx + 156]
	movzx r15d, byte ptr [rip + pee_witness_count]
	xor eax, eax
	lea rcx, [rip + pee_action_frame_state]
.L164bcf:
	mov r13, rax
	cmp r15, rax
	je .L164be2
	lea rax, [r13 + 1]
	cmp dword ptr [rcx + 4*r13 + 12], r14d
	jne .L164bcf
.L164be2:
	mov rax, qword ptr [rbp - 224]
	mov rdi, rbx
	lea rsi, [rbp - 204]
	vmovsd xmm0, qword ptr [rax]
	vmovsd qword ptr [rbp - 192], xmm0
	vmovss xmm0, dword ptr [rip + int_23ff64]
	vaddss xmm0, xmm0, dword ptr [rax + 8]
	vmovss dword ptr [rbp - 184], xmm0
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rip + int_23ff64]
	xor eax, eax
	vaddss xmm0, xmm0, dword ptr [rbx + 120]
	vmovss dword ptr [rbp - 196], xmm0
.L164c30:
	cmp rax, 3
	je .L164c56
	vmovss xmm0, dword ptr [rbp + 4*rax - 204]
	vsubss xmm0, xmm0, dword ptr [rbp + 4*rax - 192]
	vmovss dword ptr [rbp + 4*rax - 216], xmm0
	inc rax
	jmp .L164c30
.L164c56:
	cmp r13, r15
	jb .L164d67
	vmovss xmm1, dword ptr [rbp - 212]
	vmovss xmm0, dword ptr [rbp - 216]
	vmovss xmm3, dword ptr [rbp - 208]
	mov r13, qword ptr [rbp - 72]
	vmulss xmm4, xmm1, xmm1
	vmovaps xmm2, xmm3
	vfmadd231ss xmm4, xmm0, xmm0
	vfmadd213ss xmm2, xmm3, xmm4
	vucomiss xmm2, dword ptr [rip + int_240934]
	ja .L164eac
	lea r15, [rbp - 128]
	mov rdi, rbx
	vmovaps xmmword ptr [rbp - 96], xmm3
	vmovaps xmmword ptr [rbp - 160], xmm2
	vmovaps xmmword ptr [rbp - 240], xmm1
	vmovss dword ptr [rbp - 60], xmm0
	vmovaps xmmword ptr [rbp - 112], xmm4
	mov rsi, r15
	call get_entity_script_handle
	mov rdi, r15
	lea rsi, [rbp - 352]
	call get_ped_vehicle
	mov rcx, qword ptr [rbp - 168]
	vmovaps xmm3, xmmword ptr [rbp - 112]
	mov r15, rax
	vmovss xmm2, dword ptr [rcx + 84]
	vmovss xmm0, dword ptr [rcx + 80]
	vmulss xmm1, xmm2, xmm2
	vfmadd231ss xmm1, xmm0, xmm0
	vinsertps xmm1, xmm3, xmm1, 16
	vsqrtps xmm1, xmm1
	vcmpltps xmm3, xmm1, xmmword ptr [rip + peds_block_240bb0]
	vshufps xmm3, xmm3, xmm3, 80
	vtestpd xmm3, xmm3
	je .L164d70
.L164d19:
	test r15, r15
	jne .L164eac
	vmovaps xmm0, xmmword ptr [rbp - 160]
	xor r8d, r8d
	vucomiss xmm0, dword ptr [rip + int_24033c]
	jbe .L164ddb
	lea rdi, [rbp - 192]
	lea rsi, [rbp - 204]
	push 1
	pop rdx
	mov rcx, qword ptr [rbp - 56]
	xor r8d, r8d
	xor r9d, r9d
	call cast_ray
	xor r8d, r8d
	test eax, eax
	je .L164ddb
	jmp .L164eac
.L164d67:
	mov r13, qword ptr [rbp - 72]
	jmp .L164eac
.L164d70:
	xor eax, eax
	test r15, r15
	lea rcx, [rip + peds_data_242a08]
	setne al
	vucomiss xmm1, dword ptr [rcx + 4*rax]
	ja .L164d19
	vmovaps xmm3, xmmword ptr [rbp - 96]
	vandps xmm3, xmm3, xmmword ptr [rbp - 336]
	vucomiss xmm3, dword ptr [rip + int_240354]
	ja .L164d19
	xor eax, eax
	test r15, r15
	vmulss xmm2, xmm2, dword ptr [rbp - 240]
	lea rcx, [rip + peds_data_244140]
	setne al
	vmulss xmm3, xmm1, dword ptr [rcx + 4*rax]
	vmovshdup xmm1, xmm1
	vfmadd132ss xmm0, xmm2, dword ptr [rbp - 60]
	vmulss xmm1, xmm3, xmm1
	vucomiss xmm0, xmm1
	push 1
	pop rax
	mov r8d, eax
	jb .L164d19
.L164ddb:
	mov rax, qword ptr [rbp - 56]
	vmovaps xmm0, xmmword ptr [rbp - 128]
	cmp rbx, r13
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	mov qword ptr [rbp - 96], r15
	lea rsi, [rbp - 128]
	sete byte ptr [rbp - 112]
	vmovups xmm1, xmmword ptr [rax]
	vmovaps xmmword ptr [rbp - 304], xmm0
	vmovaps xmmword ptr [rbp - 288], xmm1
	vmovaps ymm1, ymmword ptr [rip + block_244d60]
	vmovups ymmword ptr [rbp - 272], ymm1
	push 2
	pop rdx
	mov r15, r8
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_int
	mov rcx, rax
	imul eax, dword ptr [rbx + 156], 2654435761
	mov esi, dword ptr [rbp - 132]
	mov r8, r15
	xor edx, edx
	add eax, esi
	push 100
	pop rdi
	div edi
	cmp ecx, 2761840924
	sete al
	cmp ecx, 1862763509
	mov ecx, 0
	sete dil
	or dil, byte ptr [rbp - 112]
	mov r15d, edi
	xor r15b, 1
	test dil, dil
	cmovne r8d, ecx
	push 99
	pop rcx
	vmovaps xmm1, xmmword ptr [rbp - 160]
	cmovne edx, ecx
	and r15b, al
	cmp esi, 599
	ja .L164eb8
	test r15b, r15b
	je .L164eb8
	test r8d, r8d
	jne .L164eb8
	vmovss xmm0, dword ptr [rip + peds_int_240740]
	vucomiss xmm0, xmm1
	jbe .L164eb8
.L164eac:
	mov r14d, dword ptr [rbp - 44]
.L164eb0:
	inc r12d
	jmp .L164b50
.L164eb8:
	vmovss xmm0, dword ptr [rip + peds_int_240740]
	vucomiss xmm0, xmm1
	seta r13b
	cmp qword ptr [rbp - 96], 0
	setne al
	or al, dil
	jne .L164ef8
	mov dword ptr [rbp - 112], edi
	lea rdi, [rbp - 128]
	mov dword ptr [rbp - 160], edx
	mov qword ptr [rbp - 96], r8
	call call_entity_task_native
	mov r8, qword ptr [rbp - 96]
	mov edx, dword ptr [rbp - 160]
	mov edi, dword ptr [rbp - 112]
.L164ef8:
	or r13b, r8b
	and r15b, r13b
	test r8d, r8d
	je .L164f1d
	mov r13, qword ptr [rbp - 72]
	test r15b, r15b
	je .L164f80
	mov rdi, qword ptr [rbp - 56]
	push 2
	pop rsi
	call raise_wanted_to_minimum
	jmp .L164fa4
.L164f1d:
	mov r13, qword ptr [rbp - 72]
	cmp edx, 35
	setae al
	or al, r15b
	je .L164fb2
	cmp edx, 70
	setae al
	or al, r15b
	je .L1650a4
	test r15b, r15b
	je .L164f54
	mov ebx, edi
	mov rdi, qword ptr [rbp - 56]
	push 1
	pop rsi
	call raise_wanted_to_minimum
	mov edi, ebx
.L164f54:
	or dil, r15b
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 272], 5000
	xor dil, 1
	vmovups xmmword ptr [rbp - 264], xmm0
	mov ebx, edi
	mov edi, NATIVE_TASK_TURN_PED_TO_FACE_ENTITY
	push 7
	jmp .L1650b9
.L164f80:
	mov ebx, edx
	lea rdi, [rbp - 128]
	push 9
	pop rsi
	push 10
	pop rdx
	call is_any_ped_state_active
	test eax, eax
	push 35
	pop rax
	push 20
	pop rcx
	cmove eax, ecx
	cmp ebx, eax
	jae .L165041
.L164fa4:
	mov edi, NATIVE_TASK_COMBAT_PED
	xor ebx, ebx
	push 8
	jmp .L1650b9
.L164fb2:
	mov rdi, rbx
	lea rsi, [rbp - 176]
	mov r15d, edx
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbp - 176]
	cmp r15d, 22
	mov r15d, 2378983085
	mov eax, 4147470372
	cmovb r15d, eax
	vmovss dword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rbp - 172]
	vmovss dword ptr [rbp - 160], xmm0
	vmovss xmm0, dword ptr [rbx + 120]
	vmovss dword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 240]
	vxorps xmm1, xmm0, xmmword ptr [rbp - 320]
	vmovss xmm0, dword ptr [rbp - 60]
	call atan2_approx
	vmovaps xmm3, xmm0
	vmovss xmm0, dword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rbp - 96]
	lea rdi, [rbp - 128]
	mov esi, r15d
	call create_explosion_at
	mov bl, 1
	jmp .L1650c6
.L165041:
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 128]
	mov rcx, qword ptr [rbp - 120]
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	push 3
	pop rsi
	push 1
	pop r8
	xor r9d, r9d
	call call_native_with_arguments
	mov edi, NATIVE_TASK_FLEE_PED
	mov eax, 0
	cmp ebx, 54
	ja .L165093
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 288], 4500
	mov edi, NATIVE_TASK_COWER
	mov rax, qword ptr [rcx]
	mov qword ptr [rbp - 280], rax
	mov rax, qword ptr [rcx + 8]
.L165093:
	mov qword ptr [rbp - 272], rax
	and qword ptr [rbp - 264], 0
	jmp .L1650b5
.L1650a4:
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_TASK_FLEE_PED
	vmovaps xmmword ptr [rbp - 272], xmm0
.L1650b5:
	xor ebx, ebx
	push 6
.L1650b9:
	pop rdx
	lea rsi, [rbp - 304]
	call call_native_no_result_buffer
.L1650c6:
	movzx eax, byte ptr [rip + pee_witness_count]
	lea rdx, [rip + pee_action_frame_state]
	mov dword ptr [rdx + 4*rax + 12], r14d
	mov r14d, dword ptr [rbp - 44]
	lea ecx, [rax + 1]
	mov byte ptr [rip + pee_witness_count], cl
	mov byte ptr [rax + rdx + 112], bl
	dec r14d
	jmp .L164eb0
.L1650f2:
	add rsp, 360
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size react_witnesses_to_peeing, . - react_witnesses_to_peeing
.endif

// Returns bit 5 of a flag in the ped model data.
.ifndef FROM_C_get_ped_model_flag_five
	.section .text.get_ped_model_flag_five,"ax",@progbits
	.globl get_ped_model_flag_five
	.type get_ped_model_flag_five,@function
get_ped_model_flag_five:
	push rbp
	mov rbp, rsp
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_411560
	call rax
	test rax, rax
	je .L1653ef
	movzx eax, byte ptr [rax + 16]
	mov ecx, 261
	bextr eax, eax, ecx
	jmp .L1653f1
.L1653ef:
	xor eax, eax
.L1653f1:
	pop rbp
	ret
	.size get_ped_model_flag_five, . - get_ped_model_flag_five
.endif

// Clears zombie state values and sets one setting to 100.
.ifndef FROM_C_reset_zombie_counters
	.section .text.reset_zombie_counters,"ax",@progbits
	.globl reset_zombie_counters
	.type reset_zombie_counters,@function
reset_zombie_counters:
	xor eax, eax
	lea rcx, [rip + theme_color_slots]
.L165758:
	cmp rax, 64
	je .L16576b
	mov dword ptr [rax + rcx], 0
	add rax, 16
	jmp .L165758
.L16576b:
	xor eax, eax
	mov dword ptr [rip + int_2cb184], 100
	mov dword ptr [rip + int_2ef070], eax
	mov dword ptr [rip + int_2ef074], eax
	ret
	.size reset_zombie_counters, . - reset_zombie_counters
.endif

// Restores default zombie settings.
.ifndef FROM_C_reset_zombie_settings
	.section .text.reset_zombie_settings,"ax",@progbits
	.globl reset_zombie_settings
	.type reset_zombie_settings,@function
reset_zombie_settings:
	mov dword ptr [rip + weather_override_mode], 0
	mov dword ptr [rip + cloud_amount_setting], 200
	mov dword ptr [rip + cloud_height_setting], 190
	mov dword ptr [rip + timecycle_strength_percent], 100
	ret
	.size reset_zombie_settings, . - reset_zombie_settings
.endif

// Clears two zombie mode flags.
.ifndef FROM_C_clear_zombie_switches
	.section .text.clear_zombie_switches,"ax",@progbits
	.globl clear_zombie_switches
	.type clear_zombie_switches,@function
clear_zombie_switches:
	push rbp
	mov rbp, rsp
	call reset_zombie_settings
	xor eax, eax
	mov dword ptr [rip + peds_int_2cac00], eax
	mov dword ptr [rip + int_2ef07c], eax
	pop rbp
	ret
	.size clear_zombie_switches, . - clear_zombie_switches
.endif

// Resets a pending action and rotates the three step update phase.
.ifndef FROM_C_advance_zombie_update_phase
	.section .text.advance_zombie_update_phase,"ax",@progbits
	.globl advance_zombie_update_phase
	.type advance_zombie_update_phase,@function
advance_zombie_update_phase:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rip + zombie_mode_state]
	mov eax, dword ptr [rdi]
	cmp eax, 2
	jl .L1657ec
	add rdi, 24
	mov eax, GAME_CODE_2EEE7D0
	call rax
	mov rdi, qword ptr [rip + zombie_mode_state]
	mov eax, dword ptr [rdi]
.L1657ec:
	test eax, eax
	je .L165810
	movsxd rax, dword ptr [rdi + 4]
	lea rcx, [rip + peds_data_279f70]
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	mov rsi, qword ptr [rcx + 8*rax]
	call call_native_one_argument
	mov rdi, qword ptr [rip + zombie_mode_state]
.L165810:
	and dword ptr [rdi], 0
	mov eax, dword ptr [rdi + 4]
	inc eax
	push 3
	pop rcx
	cdq
	idiv ecx
	mov dword ptr [rdi + 4], edx
	pop rbp
	ret
	.size advance_zombie_update_phase, . - advance_zombie_update_phase
.endif

// Deletes pool peds with zombie models that are no longer tracked.
.ifndef FROM_C_delete_leftover_zombies
	.section .text.delete_leftover_zombies,"ax",@progbits
	.globl delete_leftover_zombies
	.type delete_leftover_zombies,@function
delete_leftover_zombies:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	lea r14, [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rbx, rax
	mov rcx, r14
	vmovups ymmword ptr [r14], ymm0
	vzeroupper
	call call_native_guarded
	mov rdi, r14
	call get_entity_from_handle
	mov r14, rax
	movabs r12, -3516211707136383544
	xor r13d, r13d
	mov dword ptr [rbp - 44], 0
.L165881:
	cmp r13d, 600
	je .L16591d
	mov edi, r13d
	call get_ped_by_pool_index
	test rax, rax
	je .L165915
	cmp byte ptr [rax + 48], 3
	mov r15, rax
	jne .L165915
	cmp r15, rbx
	je .L165915
	cmp r15, r14
	je .L165915
	mov rax, qword ptr [r15 + 32]
	test rax, rax
	je .L165915
	mov rax, qword ptr [rax + 96]
	cmp rax, r12
	je .L1658de
	movabs rcx, 5020245256195962016
	cmp rax, rcx
	je .L1658de
	movabs rcx, -306126015493176686
	cmp rax, rcx
	jne .L165915
.L1658de:
	mov rdi, r15
	call is_entity_in_attach_list
	test eax, eax
	jne .L165915
	mov rdi, r15
	call has_entity_component_bit
	test eax, eax
	jne .L165915
	lea rdi, [rip + aZombieXLeftPoo]
	mov rsi, r15
	mov edx, r13d
	xor eax, eax
	call write_log_line
	mov rdi, r15
	call get_ped_vehicle_entity
	inc dword ptr [rbp - 44]
.L165915:
	inc r13d
	jmp .L165881
.L16591d:
	mov eax, dword ptr [rbp - 44]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size delete_leftover_zombies, . - delete_leftover_zombies
.endif

// Removes an entry from the zombie list by swapping in the last one.
.ifndef FROM_C_remove_zombie_from_list
	.section .text.remove_zombie_from_list,"ax",@progbits
	.globl remove_zombie_from_list
	.type remove_zombie_from_list,@function
remove_zombie_from_list:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test esi, esi
	je .L16595d
	mov rax, qword ptr [rip + zombie_mode_state]
	mov ebx, edi
	mov rcx, rbx
	shl rcx, 4
	lea rdi, [rax + rcx + 40]
	call get_entity_from_handle
	mov rdi, rax
	call get_ped_vehicle_entity
	jmp .L16595f
.L16595d:
	mov ebx, edi
.L16595f:
	mov rax, qword ptr [rip + zombie_mode_state]
	mov rsi, rbx
	shl rsi, 4
	movsxd rcx, dword ptr [rax + 12]
	lea rdx, [rcx - 1]
	mov dword ptr [rax + 12], edx
	shl rdx, 4
	vmovups xmm0, xmmword ptr [rax + rdx + 40]
	vmovups xmmword ptr [rax + rsi + 40], xmm0
	mov ecx, dword ptr [rax + 4*rcx + 804]
	mov dword ptr [rax + 4*rbx + 808], ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size remove_zombie_from_list, . - remove_zombie_from_list
.endif

// Unsure: calls one native four times with different settings for a ped.
.ifndef FROM_C_apply_zombie_ped_settings
	.section .text.apply_zombie_ped_settings,"ax",@progbits
	.globl apply_zombie_ped_settings
	.type apply_zombie_ped_settings,@function
apply_zombie_ped_settings:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	vmovups xmm0, xmmword ptr [rdi]
	vmovaps ymm1, ymmword ptr [rip + block_244b40]
	lea rsi, [rbp - 176]
	mov rbx, rdi
	vmovaps xmmword ptr [rsi], xmm0
	vmovups ymmword ptr [rsi + 16], ymm1
	mov qword ptr [rsi + 48], 1
	and qword ptr [rsi + 56], 0
	push 8
	pop rdx
	lea r14, [rbp - 112]
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	push 1
	pop r13
	lea r15, [rbp - 80]
	push 4
	pop r12
.L165a00:
	cmp r13, 4
	je .L165a30
	vmovups xmm0, xmmword ptr [rbx]
	mov edi, NATIVE_REMOVE_ALL_PED_WEAPONS_OF_CATEGORY
	mov rsi, r15
	mov edx, r12d
	mov rcx, r14
	vmovaps xmmword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 64], r13
	and qword ptr [rbp - 56], 0
	call call_native_guarded
	inc r13
	jmp .L165a00
.L165a30:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_zombie_ped_settings, . - apply_zombie_ped_settings
.endif

// Checks a target vehicle or ped has no protected or excluded occupant.
.ifndef FROM_C_can_zombie_attack_target
	.section .text.can_zombie_attack_target,"ax",@progbits
	.globl can_zombie_attack_target
	.type can_zombie_attack_target,@function
can_zombie_attack_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, rdi
	mov edi, GAME_B4F6398
	mov r14, r9
	mov rbx, r8
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 56], rdx
	mov r13d, esi
	call read_game_global_pointer
	cmp byte ptr [r15 + 48], 2
	mov r12, rax
	jne .L165a8f
	mov rdi, r15
	call get_ped_exclusion_reason
	cmp byte ptr [r15 + 48], 2
	mov ecx, eax
	setne dl
	jmp .L165a94
.L165a8f:
	push 9
	pop rcx
	mov dl, 1
.L165a94:
	xor eax, eax
	cmp r15, r14
	je .L165b42
	cmp r15, rbx
	je .L165b42
	test dl, dl
	jne .L165b42
	cmp r13d, 10
	je .L165abc
	cmp r13d, 7
	jne .L165acb
.L165abc:
	mov r14, qword ptr [rbp - 48]
	test ecx, ecx
	je .L165ad3
	cmp ecx, 3
	je .L165ad3
	jmp .L165b42
.L165acb:
	mov r14, qword ptr [rbp - 48]
	test ecx, ecx
	jne .L165b42
.L165ad3:
	xor r13d, r13d
.L165ad6:
	cmp r13d, 16
	je .L165b39
	mov rdi, r15
	mov esi, r13d
	call get_vehicle_seat_occupant
	cmp eax, 131071
	je .L165b34
	test r12, r12
	mov edi, eax
	setne bl
	call get_ped_by_pool_index
	test rax, rax
	setne cl
	and cl, bl
	cmp cl, 1
	jne .L165b1e
	mov ecx, dword ptr [rax + 156]
	and ecx, 131071
	cmp byte ptr [r12 + rcx], 5
	setae cl
	jmp .L165b20
.L165b1e:
	xor ecx, ecx
.L165b20:
	test rax, rax
	je .L165b34
	test cl, cl
	jne .L165b34
	cmp rax, qword ptr [rbp - 56]
	je .L165b39
	cmp rax, r14
	je .L165b39
.L165b34:
	inc r13d
	jmp .L165ad6
.L165b39:
	xor eax, eax
	cmp r13d, 16
	setae al
.L165b42:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size can_zombie_attack_target, . - can_zombie_attack_target
.endif

// Undoes the flags and value set on a tracked entity and drops its record.
.ifndef FROM_C_restore_changed_entity_flags
	.section .text.restore_changed_entity_flags,"ax",@progbits
	.globl restore_changed_entity_flags
	.type restore_changed_entity_flags,@function
restore_changed_entity_flags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movsxd rcx, edi
	mov rax, qword ptr [rip + changed_ped_flag_list]
	imul r14, rcx, 24
	mov rdi, qword ptr [rax + r14]
	mov ebx, dword ptr [rdi + 156]
	cmp ebx, dword ptr [rax + r14 + 8]
	jne .L165c05
	mov r15b, byte ptr [rdi + 48]
	add rax, r14
	cmp r15b, byte ptr [rax + 12]
	jne .L165c05
	cmp r15b, 3
	jne .L165bb5
	mov eax, GAME_CODE_4113B0
	mov edi, ebx
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .L165c05
	and dword ptr [rbx + 552], 4026531839
	jmp .L165c05
.L165bb5:
	call get_physics_flags_pointer
	test rax, rax
	je .L165bc3
	and qword ptr [rax], -65
.L165bc3:
	cmp r15b, 2
	jne .L165bd7
	mov eax, GAME_CODE_574910
	mov edi, ebx
	call rax
	mov rbx, rax
	jmp .L165bd9
.L165bd7:
	xor ebx, ebx
.L165bd9:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L165c05
	mov rax, qword ptr [rip + changed_ped_flag_list]
	vxorps xmm1, xmm1, xmm1
	vmovss xmm0, dword ptr [rax + r14 + 16]
	vucomiss xmm0, xmm1
	jbe .L165c05
	vmovss dword ptr [rbx + 1080], xmm0
.L165c05:
	movsxd rcx, dword ptr [rip + changed_ped_flag_count]
	mov rax, qword ptr [rip + changed_ped_flag_list]
	dec rcx
	mov dword ptr [rip + changed_ped_flag_count], ecx
	imul rcx, rcx, 24
	mov rdx, qword ptr [rax + rcx + 16]
	mov qword ptr [rax + r14 + 16], rdx
	vmovups xmm0, xmmword ptr [rax + rcx]
	vmovups xmmword ptr [rax + r14], xmm0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_changed_entity_flags, . - restore_changed_entity_flags
.endif

// Sets flags on an entity and records them for later restore.
.ifndef FROM_C_set_tracked_entity_flags
	.section .text.set_tracked_entity_flags,"ax",@progbits
	.globl set_tracked_entity_flags
	.type set_tracked_entity_flags,@function
set_tracked_entity_flags:
	mov ecx, dword ptr [rip + changed_ped_flag_count]
	cmp ecx, 95
	jg .L165e0d
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov edx, ecx
	mov r14d, dword ptr [rdi + 156]
	mov r12b, byte ptr [rdi + 48]
	mov rax, qword ptr [rip + changed_ped_flag_list]
	mov rbx, rdi
	sar edx, 31
	andn ecx, edx, ecx
	xor edx, edx
	imul rcx, rcx, 24
.L165d15:
	cmp rcx, rdx
	je .L165d31
	cmp qword ptr [rax + rdx], rbx
	jne .L165d2b
	cmp dword ptr [rax + rdx + 8], r14d
	je .L165e05
.L165d2b:
	add rdx, 24
	jmp .L165d15
.L165d31:
	cmp r12b, 3
	jne .L165d7d
	mov eax, GAME_CODE_4113B0
	mov edi, r14d
	call rax
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	je .L165e05
	test byte ptr [r15 + 533], 16
	jne .L165e05
	test byte ptr [r15 + 555], 16
	jne .L165e05
	or dword ptr [r15 + 552], 268435456
	jmp .L165dcd
.L165d7d:
	mov rdi, rbx
	call get_physics_flags_pointer
	test rax, rax
	je .L165e05
	test byte ptr [rax], 64
	jne .L165e05
	or qword ptr [rax], 64
	cmp r12b, 2
	jne .L165da8
	mov eax, GAME_CODE_574910
	mov edi, r14d
	call rax
	mov r15, rax
	jmp .L165dab
.L165da8:
	xor r15d, r15d
.L165dab:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L165dcd
	vmovss xmm0, dword ptr [r15 + 1080]
	mov dword ptr [r15 + 1080], 0
	jmp .L165dd1
.L165dcd:
	vxorps xmm0, xmm0, xmm0
.L165dd1:
	movsxd rcx, dword ptr [rip + changed_ped_flag_count]
	mov rax, qword ptr [rip + changed_ped_flag_list]
	imul rdx, rcx, 24
	mov qword ptr [rax + rdx], rbx
	mov dword ptr [rax + rdx + 8], r14d
	mov byte ptr [rax + rdx + 12], r12b
	vmovss dword ptr [rax + rdx + 16], xmm0
	and dword ptr [rax + rdx + 20], 0
	lea eax, [rcx + 1]
	mov dword ptr [rip + changed_ped_flag_count], eax
.L165e05:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L165e0d:
	ret
	.size set_tracked_entity_flags, . - set_tracked_entity_flags
.endif

// Creates an explosion of a given type at a position.
.ifndef FROM_C_add_zombie_explosion
	.section .text.add_zombie_explosion,"ax",@progbits
	.globl add_zombie_explosion
	.type add_zombie_explosion,@function
add_zombie_explosion:
	push rbp
	mov rbp, rsp
	sub rsp, 96
	lea rsi, [rbp - 96]
	mov eax, edi
	vmovss dword ptr [rsi], xmm0
	vmovss dword ptr [rsi + 4], xmm1
	vmovss dword ptr [rsi + 8], xmm2
	and dword ptr [rsi + 12], 0
	mov qword ptr [rsi + 16], rax
	vmovd eax, xmm3
	and qword ptr [rsi + 24], 0
	mov qword ptr [rsi + 32], rax
	mov qword ptr [rsi + 40], 1
	and qword ptr [rsi + 48], 0
	vmovd eax, xmm4
	mov qword ptr [rsi + 56], rax
	push 8
	pop rdx
	lea rcx, [rbp - 32]
	mov edi, NATIVE_ADD_EXPLOSION_WITH_USER_VFX
	call call_native_guarded
	add rsp, 96
	pop rbp
	ret
	.size add_zombie_explosion, . - add_zombie_explosion
.endif

// Checks a zombie record still refers to the same entity.
.ifndef FROM_C_is_zombie_entry_valid
	.section .text.is_zombie_entry_valid,"ax",@progbits
	.globl is_zombie_entry_valid
	.type is_zombie_entry_valid,@function
is_zombie_entry_valid:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movsxd rcx, edi
	mov rax, qword ptr [rip + zombie_entry_list]
	imul rbx, rcx, 40
	lea rdi, [rax + rbx + 16]
	call get_entity_from_handle
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	je .L165eb1
	mov rdx, qword ptr [rip + zombie_entry_list]
	cmp rcx, qword ptr [rdx + rbx]
	jne .L165eb1
	add rdx, rbx
	mov ecx, dword ptr [rcx + 156]
	xor eax, eax
	cmp ecx, dword ptr [rdx + 8]
	sete al
.L165eb1:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_zombie_entry_valid, . - is_zombie_entry_valid
.endif

// Sets three ped config flags from the record or forces them.
.ifndef FROM_C_set_zombie_config_flags
	.section .text.set_zombie_config_flags,"ax",@progbits
	.globl set_zombie_config_flags
	.type set_zombie_config_flags,@function
set_zombie_config_flags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	movsxd rcx, edi
	mov rax, qword ptr [rip + zombie_entry_list]
	mov ebx, esi
	lea rsi, [rbp - 80]
	xor r13d, r13d
	imul rdx, rcx, 40
	mov rcx, qword ptr [rax + rdx + 16]
	mov qword ptr [rbp - 48], rdx
	mov qword ptr [rsi], rcx
	mov rax, qword ptr [rax + rdx + 24]
	mov qword ptr [rsi + 8], rax
	push 1
	pop r14
	push 4
	pop r15
	lea r12, [rbp - 112]
.L165f01:
	cmp r13, 3
	je .L165f54
	lea rax, [rip + peds_data_27a028]
	movzx eax, byte ptr [r13 + rax]
	mov qword ptr [rbp - 64], rax
	mov rax, r14
	test ebx, ebx
	jne .L165f37
	mov rax, qword ptr [rip + zombie_entry_list]
	mov rcx, qword ptr [rbp - 48]
	movzx eax, byte ptr [rax + rcx + 32]
	shrx eax, eax, r13d
	and eax, 1
.L165f37:
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	lea rsi, [rbp - 80]
	mov edx, r15d
	mov rcx, r12
	mov qword ptr [rbp - 56], rax
	call call_native_guarded
	inc r13
	jmp .L165f01
.L165f54:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_zombie_config_flags, . - set_zombie_config_flags
.endif

// Unsure: calls two natives on a ped with a given value.
.ifndef FROM_C_clear_and_set_ped_reaction
	.section .text.clear_and_set_ped_reaction,"ax",@progbits
	.globl clear_and_set_ped_reaction
	.type clear_and_set_ped_reaction,@function
clear_and_set_ped_reaction:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 96
	vmovups xmm0, xmmword ptr [rdi]
	lea rbx, [rbp - 128]
	mov r14d, edx
	mov r15d, esi
	vmovaps xmmword ptr [rbx], xmm0
	vmovss xmm0, dword ptr [rip + int_2404fc]
	vmovups ymmword ptr [rbx + 16], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbx + 48], xmm0
	push 3
	pop rdx
	lea r12, [rbp - 64]
	mov edi, NATIVE_SET_ALLOW_ANY_WEAPON_DROP
	mov rsi, rbx
	mov rcx, r12
	vzeroupper
	call call_native_guarded
	mov eax, r15d
	mov qword ptr [rbx + 16], rax
	push 1
	pop rax
	mov ecx, r14d
	mov qword ptr [rbx + 24], rax
	and qword ptr [rbx + 32], 0
	mov qword ptr [rbx + 40], rcx
	mov qword ptr [rbx + 48], rax
	and qword ptr [rbx + 56], 0
	push 8
	pop rdx
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	mov rsi, rbx
	mov rcx, r12
	call call_native_guarded
	add rsp, 96
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size clear_and_set_ped_reaction, . - clear_and_set_ped_reaction
.endif

// Returns false if any of eight state natives is true.
.ifndef FROM_C_is_ped_free_to_act
	.section .text.is_ped_free_to_act,"ax",@progbits
	.globl is_ped_free_to_act
	.type is_ped_free_to_act,@function
is_ped_free_to_act:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	xor r13d, r13d
	lea r14, [rip + peds_data_27b6b0]
	mov dword ptr [rbp - 44], esi
	push 2
	pop r12
.L16abe0:
	cmp r13, 64
	je .L16ac0b
	mov rdi, qword ptr [r13 + r14]
	mov rsi, rbx
	mov edx, r12d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	xor r15d, r15d
	call call_native_int
	add r13, 8
	test al, 1
	je .L16abe0
	jmp .L16ac39
.L16ac0b:
	cmp dword ptr [rbp - 44], 0
	je .L16ac17
	push 1
	pop r15
	jmp .L16ac39
.L16ac17:
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_GRAPPLE_STATE
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	xor r15d, r15d
	cmp eax, -1
	sete r15b
.L16ac39:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_ped_free_to_act, . - is_ped_free_to_act
.endif

// Unsure: returns the current 20 byte record of an array on the object.
.ifndef FROM_C_get_ped_current_record
	.section .text.get_ped_current_record,"ax",@progbits
	.globl get_ped_current_record
	.type get_ped_current_record,@function
get_ped_current_record:
	test byte ptr [rdi + 4539], 2
	jne .L16c158
	xor eax, eax
	ret
.L16c158:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, qword ptr [rdi + 808]
	mov r15d, dword ptr [rdi + 824]
	mov r14, rdi
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L16c197
	movzx eax, word ptr [r14 + 816]
	cmp r15d, eax
	jae .L16c197
	imul rax, r15, 20
	lea rax, [rbx + rax + 12]
	jmp .L16c199
.L16c197:
	xor eax, eax
.L16c199:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_ped_current_record, . - get_ped_current_record
.endif

// Returns the resolved ped only if it is alive.
.ifndef FROM_C_get_alive_player_target
	.section .text.get_alive_player_target,"ax",@progbits
	.globl get_alive_player_target
	.type get_alive_player_target,@function
get_alive_player_target:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_player_ped
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L18e740
	mov rdi, rax
	mov rbx, rax
	call is_ped_safe_to_use
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmovne rax, rbx
	jmp .L18e742
.L18e740:
	xor eax, eax
.L18e742:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_alive_player_target, . - get_alive_player_target
.endif

// Unsure: casts a ray and gives a task toward the hit point, warning when the task pool is full.
.ifndef FROM_C_task_ped_to_aimed_point
	.section .text.task_ped_to_aimed_point,"ax",@progbits
	.globl task_ped_to_aimed_point
	.type task_ped_to_aimed_point,@function
task_ped_to_aimed_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	vmovups xmm0, xmmword ptr [rdi]
	vmovups xmm1, xmmword ptr [rsi]
	mov r15, rdx
	mov rbx, rsi
	mov r14, rdi
	vmovaps xmmword ptr [rbp - 112], xmm1
	vmovaps xmmword ptr [rbp - 128], xmm0
	push 32
	pop rax
.L18f279:
	and qword ptr [rbp + rax - 128], 0
	add rax, 8
	cmp rax, 72
	jne .L18f279
	cmp dword ptr [rip + peds_int_2f4ca8], 0
	js .L18f29d
	mov eax, dword ptr [rip + peds_int_2f4ca8]
	cmp eax, 2
	jle .L18f2a2
.L18f29d:
	xor r12d, r12d
	jmp .L18f2a9
.L18f2a2:
	movsxd r12, dword ptr [rip + peds_int_2f4ca8]
.L18f2a9:
	lea rax, [rip + peds_data_27d6f5]
	movzx r13d, byte ptr [r12 + rax]
	call has_free_task_slots
	test eax, eax
	je .L18f352
	vcvtsi2ss xmm0, xmm15, r13d
	lea rdi, [rbp - 56]
	vmovss dword ptr [rbp - 44], xmm0
	call get_waypoint_position
	test eax, eax
	je .L18f374
	lea rdi, [rbp - 48]
	vmovss xmm2, dword ptr [rip + int_24023c]
	vmovss xmm0, dword ptr [rdi - 8]
	vmovss xmm1, dword ptr [rdi - 4]
	call get_ground_height_at
	cmp eax, 2
	sete byte ptr [rip + byte_2f4cb3]
	je .L18f30f
	vmovss xmm0, dword ptr [r15 + 8]
	vmovss dword ptr [rbp - 48], xmm0
.L18f30f:
	vmovss xmm1, dword ptr [rip + int_23fd18]
	vmovd xmm0, dword ptr [rbp - 44]
	lea rax, [rip + peds_data_27d6f8]
	lea rdx, [rbp - 56]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, dword ptr [rax + 4*r12]
	call task_ped_to_coords
	mov byte ptr [rip + is_ped_sent_to_point], 1
	mov eax, dword ptr [rip + menu_frame_counter]
	mov byte ptr [rip + ped_task_result_flag], 0
	mov dword ptr [rip + ped_task_started_at], eax
	jmp .L18f3b4
.L18f352:
	lea rdi, [rip + aGameTaskPoolIs]
	call translate_text
	mov rdi, rax
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp show_refusal_message
.L18f374:
	vmovd xmm0, dword ptr [rbp - 44]
	lea rsi, [rbp - 128]
	lea rdx, [rip + peds_data_27d6f8]
	vmovd eax, xmm0
	mov qword ptr [rsi + 32], rax
	mov eax, dword ptr [rdx + 4*r12]
	mov qword ptr [rsi + 40], rax
	and qword ptr [rsi + 48], 0
	push 7
	pop rdx
	lea rcx, [rbp - 160]
	mov edi, NATIVE_TASK_VEHICLE_DRIVE_WANDER
	call call_native_with_result
	mov byte ptr [rip + is_ped_sent_to_point], 0
.L18f3b4:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size task_ped_to_aimed_point, . - task_ped_to_aimed_point
.endif

// Unsure: issues a 14-argument task native with a position and fixed blend values.
.ifndef FROM_C_give_ped_position_task
	.section .text.give_ped_position_task,"ax",@progbits
	.globl give_ped_position_task
	.type give_ped_position_task,@function
give_ped_position_task:
	push rbp
	mov rbp, rsp
	sub rsp, 144
	vmovups xmm0, xmmword ptr [rdi]
	vmovups xmm1, xmmword ptr [rsi]
	vmovaps xmmword ptr [rbp - 96], xmm1
	vmovaps xmmword ptr [rbp - 112], xmm0
	push 32
	pop rax
.L18f3e3:
	and qword ptr [rbp + rax - 112], 0
	add rax, 8
	cmp rax, 112
	jne .L18f3e3
	vmovsd xmm0, qword ptr [rip + peds_long_241e00]
	vmovaps ymm1, ymmword ptr [rip + peds_block_245160]
	lea rsi, [rbp - 112]
	vmovaps xmmword ptr [rsi + 32], xmm0
	vmovups ymmword ptr [rsi + 48], ymm1
	push 14
	pop rdx
	lea rcx, [rbp - 144]
	mov edi, NATIVE_TASK_FOLLOW_TO_OFFSET_OF_ENTITY
	vzeroupper
	call call_native_with_result
	add rsp, 144
	pop rbp
	ret
	.size give_ped_position_task, . - give_ped_position_task
.endif

// Unsure: scales nearby entities by a percentage and restores them when off.
.ifndef FROM_C_update_ped_size_scaling
	.section .text.update_ped_size_scaling,"ax",@progbits
	.globl update_ped_size_scaling
	.type update_ped_size_scaling,@function
update_ped_size_scaling:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov qword ptr [rbp - 64], rdi
	test rdi, rdi
	jne .L192d1a
	cmp dword ptr [rip + peds_int_2f52b8], 0
	jne .L192d1a
.L192d0b:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L192d1a:
	xor eax, eax
	cmp qword ptr [rbp - 64], 0
	setne al
	mov dword ptr [rip + peds_int_2f52b8], eax
	mov eax, dword ptr [rip + ped_size_percent]
	cmp eax, 10
	jge .L192d3f
	vmovss xmm0, dword ptr [rip + peds_int_24011c]
	jmp .L192d64
.L192d3f:
	mov eax, dword ptr [rip + ped_size_percent]
	cmp eax, 100
	jle .L192d54
	vmovss xmm0, dword ptr [rip + int_23fd10]
	jmp .L192d64
.L192d54:
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + ped_size_percent]
	vmulss xmm0, xmm0, dword ptr [rip + int_2403c8]
.L192d64:
	cmp qword ptr [rbp - 64], 0
	je .L192dcc
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 13
	pop rcx
	push 26
	pop rsi
	cmove esi, ecx
	xor edx, edx
	vmovss xmm3, dword ptr [rip + int_23fd6c]
	vmovss xmm4, dword ptr [rip + int_2401d4]
	div esi
	vcvtsi2ss xmm2, xmm15, esi
	vcvtsi2ss xmm1, xmm15, edx
	vdivss xmm1, xmm1, xmm2
	vaddss xmm2, xmm1, xmm1
	vfmadd231ss xmm4, xmm1, xmm3
	vcmpltss xmm1, xmm1, dword ptr [rip + int_240138]
	vblendvps xmm1, xmm4, xmm2, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x1d,0x1a,0xda,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x1d,0x5b,0xda,0x0a,0x00
.endif
	vmulss xmm2, xmm1, xmm1
	vmulss xmm1, xmm2, xmm3
	jmp .L192dd0
.L192dcc:
	vxorps xmm1, xmm1, xmm1
.L192dd0:
	vmovss dword ptr [rbp - 48], xmm1
	vdivss xmm1, xmm0, dword ptr [rip + int_24055c]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	mov edi, GAME_DC27180
	vaddss xmm0, xmm0, xmm2
	vmovss dword ptr [rbp - 80], xmm0
	vaddss xmm1, xmm1, xmm2
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 56], xmm1
	vmovss dword ptr [rbp - 44], xmm0
	call read_game_global_pointer
	mov rbx, rax
	test rax, rax
	je .L192e18
	mov rdi, qword ptr [rbx + 32]
	jmp .L192e1a
.L192e18:
	xor edi, edi
.L192e1a:
	vmovss xmm1, dword ptr [rbp - 56]
	vmovss xmm2, dword ptr [rbp - 44]
	mov qword ptr [rbp - 120], rdi
	vfmadd132ss xmm2, xmm1, dword ptr [rbp - 48]
	vsubss xmm0, xmm1, dword ptr [rbp - 80]
	vmovss dword ptr [rbp - 96], xmm0
	vmovss dword ptr [rbp - 44], xmm2
	call is_valid_pointer
	mov qword ptr [rbp - 128], rbx
	test eax, eax
	je .L192e55
	cmp qword ptr [rbx], 0
	je .L192e55
	mov eax, dword ptr [rbx + 12]
	jmp .L192e57
.L192e55:
	xor eax, eax
.L192e57:
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rbp - 96]
	vmovss xmm4, dword ptr [rbp - 44]
	shl rax, 2
	xor ecx, ecx
	xor edx, edx
	vfmadd213ss xmm0, xmm1, dword ptr [rbp - 80]
	vaddss xmm2, xmm4, dword ptr [rip + int_23ffc8]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	mov qword ptr [rbp - 112], rax
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovss dword ptr [rbp - 100], xmm2
	vmovss dword ptr [rbp - 48], xmm0
.L192e9b:
	cmp rax, rdx
	je .L193185
	mov rax, qword ptr [rbp - 128]
	mov r12d, dword ptr [rax + 8]
	imul r12, rcx
	add r12, qword ptr [rax]
	mov rax, qword ptr [rbp - 120]
	mov eax, dword ptr [rax + rdx]
	not eax
	test eax, 131071
	jne .L192ecf
	cmp byte ptr [r12 + 48], 2
	sete r13b
	jmp .L192ed2
.L192ecf:
	xor r13d, r13d
.L192ed2:
	mov rax, qword ptr [rip + world_options_shared]
	mov r14d, ecx
	shr r14d, 3
	movzx ebx, byte ptr [rax + r14 + 1176]
	mov r15d, dword ptr [rip + peds_int_2f52bc]
	cmp rdx, 3072
	je .L193185
	mov eax, ecx
	mov qword ptr [rbp - 80], rdx
	mov qword ptr [rbp - 56], rcx
	and al, 7
	push 1
	pop rcx
	cmp qword ptr [rbp - 64], 0
	shlx eax, ecx, eax
	mov ecx, r13d
	mov dword ptr [rbp - 96], eax
	sete al
	xor cl, 1
	or cl, al
	jne .L192f72
	vmovss xmm0, dword ptr [rip + int_240238]
	mov rsi, qword ptr [rbp - 64]
	mov rdi, r12
	call is_entity_within_radius
	test eax, eax
	je .L192f72
	mov rdi, r12
	call is_entity_vehicle
	test eax, eax
	je .L192f72
	mov r13, qword ptr [r12 + 32]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L193017
	vmovss xmm0, dword ptr [r13 + 56]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 160]
	jmp .L19301b
.L192f72:
	vmovss xmm4, dword ptr [rbp - 44]
	mov eax, dword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 80]
	test eax, ebx
	je .L193175
	mov ebx, eax
	test r13b, r13b
	je .L193001
	vmovss xmm0, dword ptr [rip + int_23fd10]
	lea rdi, [r12 + 64]
	vmovaps xmm1, xmm0
	call scale_matrix_axes_193df3
	mov rdx, qword ptr [rbp - 80]
	mov rax, qword ptr [rip + world_options_shared]
	vmovss xmm0, dword ptr [rax + 4*rdx + 1696]
	vmovss dword ptr [r12 + 92], xmm0
	vmovss xmm0, dword ptr [rax + 4*rdx + 1700]
	vmovss dword ptr [r12 + 108], xmm0
	vmovss xmm0, dword ptr [r12 + 120]
	vucomiss xmm0, dword ptr [rax + 4*rdx + 1692]
	jne .L192ff6
	jp .L192ff6
	vmovss xmm0, dword ptr [rax + 4*rdx + 1688]
	vmovss dword ptr [r12 + 120], xmm0
.L192ff6:
	vmovss xmm4, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 56]
	jmp .L193008
.L193001:
	mov rax, qword ptr [rip + world_options_shared]
.L193008:
	not bl
	and byte ptr [rax + r14 + 1176], bl
	jmp .L193175
.L193017:
	vxorps xmm0, xmm0, xmm0
.L19301b:
	vmovss xmm2, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 80]
	lea rdi, [r12 + 64]
	vmovaps xmmword ptr [rbp - 144], xmm0
	test dword ptr [rbp - 96], ebx
	jne .L193068
	vmovss xmm0, dword ptr [r12 + 92]
	mov rax, qword ptr [rip + world_options_shared]
	vmovss dword ptr [rax + 4*rcx + 1696], xmm0
	vmovss xmm0, dword ptr [r12 + 108]
	vmovss dword ptr [rax + 4*rcx + 1700], xmm0
	mov ecx, dword ptr [rbp - 96]
	or byte ptr [rax + r14 + 1176], cl
.L193068:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovaps xmm0, xmm1
	test r15d, r15d
	je .L193082
	vmovss xmm0, dword ptr [rbp - 48]
	vmovaps xmm1, xmm2
.L193082:
	call scale_matrix_axes_193df3
	mov rax, qword ptr [rip + world_options_shared]
	mov rdx, qword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rax + 4*rdx + 1696]
	test r15d, r15d
	je .L1930b7
	vmovss dword ptr [r12 + 92], xmm0
	vmovss xmm4, dword ptr [rbp - 44]
	vmovss xmm0, dword ptr [rax + 4*rdx + 1700]
	jmp .L1930eb
.L1930b7:
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vmovss xmm4, dword ptr [rbp - 44]
	vaddss xmm0, xmm0, xmm2
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 48]
	vmovss dword ptr [r12 + 92], xmm0
	vaddss xmm0, xmm2, dword ptr [rax + 4*rdx + 1700]
	vfmadd213ss xmm0, xmm4, xmm1
.L1930eb:
	vmovss dword ptr [r12 + 108], xmm0
	mov rcx, qword ptr [rbp - 56]
	vmovss xmm0, dword ptr [r12 + 120]
	test dword ptr [rbp - 96], ebx
	je .L19310f
	vucomiss xmm0, dword ptr [rax + 4*rdx + 1692]
	jne .L19310f
	jnp .L19311a
.L19310f:
	vmovss dword ptr [rax + 4*rdx + 1688], xmm0
	jmp .L193123
.L19311a:
	vmovss xmm0, dword ptr [rax + 4*rdx + 1688]
.L193123:
	vmovss xmm1, dword ptr [r12 + 104]
	test r15d, r15d
	jne .L193133
	vmulss xmm1, xmm4, xmm1
.L193133:
	vmovss xmm2, dword ptr [rip + int_23fd78]
	vmovaps xmm5, xmmword ptr [rbp - 144]
	vxorps xmm3, xmm3, xmm3
	vminss xmm2, xmm2, xmm5
	vcmpltss xmm3, xmm5, xmm3
	vandnps xmm2, xmm3, xmm2
	vmulss xmm2, xmm2, dword ptr [rbp - 100]
	vmulss xmm1, xmm2, xmm1
	vdivss xmm1, xmm1, xmm4
	vaddss xmm0, xmm0, xmm1
	vmovss dword ptr [r12 + 120], xmm0
	vmovss dword ptr [rax + 4*rdx + 1692], xmm0
.L193175:
	mov rax, qword ptr [rbp - 112]
	inc rcx
	add rdx, 4
	jmp .L192e9b
.L193185:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm0, dword ptr [rbp - 48]
	mov ebx, 13984
	xor r14d, r14d
	vmaxss xmm0, xmm0, xmm1
	vmaxss xmm2, xmm4, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovss dword ptr [rbp - 56], xmm0
	vmovss dword ptr [rbp - 44], xmm2
	vmovaps xmmword ptr [rbp - 96], xmm1
.L1931ba:
	cmp r14, 600
	je .L192d0b
	mov edi, r14d
	call get_ped_by_pool_index
	test rax, rax
	je .L1931fb
	cmp byte ptr [rax + 48], 3
	mov r15, rax
	jne .L1931fb
	mov r12, qword ptr [rip + world_options_shared]
	mov eax, dword ptr [r15 + 156]
	cmp dword ptr [r12 + rbx - 8], eax
	jne .L193214
	vmovss xmm2, dword ptr [r12 + rbx - 4]
	jmp .L193250
.L1931fb:
	mov rax, qword ptr [rip + world_options_shared]
	and dword ptr [rax + rbx - 8], 0
	mov byte ptr [rax + rbx], 0
.L19320b:
	inc r14
	add rbx, 12
	jmp .L1931ba
.L193214:
	mov dword ptr [r12 + rbx - 8], eax
	mov byte ptr [r12 + rbx], 0
	vmovss xmm0, dword ptr [r15 + 92]
	vaddss xmm2, xmm0, dword ptr [rip + int_23fd10]
	vandps xmm1, xmm0, xmmword ptr [rbp - 96]
	vcmpeqss xmm0, xmm0, dword ptr [r15 + 108]
	vcmpltss xmm1, xmm1, dword ptr [rip + int_2407e0]
	vandps xmm1, xmm1, xmm2
	vandps xmm2, xmm0, xmm1
	vmovss dword ptr [r12 + rbx - 4], xmm2
.L193250:
	cmp qword ptr [rbp - 64], 0
	je .L1932bb
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm0
	jbe .L1932bb
	cmp r15, qword ptr [r12 + 368]
	je .L1932bb
	vmovss xmm0, dword ptr [rip + int_2403cc]
	mov rsi, qword ptr [rbp - 64]
	mov rdi, r15
	vmovaps xmmword ptr [rbp - 80], xmm2
	call is_entity_within_radius
	vmovaps xmm2, xmmword ptr [rbp - 80]
	test eax, eax
	je .L1932bb
	vmovss xmm0, dword ptr [rbp - 56]
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vfmadd213ss xmm0, xmm2, xmm1
	vfmadd132ss xmm2, xmm1, dword ptr [rbp - 44]
	vmovss dword ptr [r15 + 92], xmm0
	vmovss dword ptr [r15 + 108], xmm2
	mov byte ptr [r12 + rbx], 1
	jmp .L19320b
.L1932bb:
	cmp byte ptr [r12 + rbx], 0
	je .L19320b
	vaddss xmm0, xmm2, dword ptr [rip + int_23ffc8]
	vmovss dword ptr [r15 + 108], xmm0
	vmovss dword ptr [r15 + 92], xmm0
	mov byte ptr [r12 + rbx], 0
	jmp .L19320b
	.size update_ped_size_scaling, . - update_ped_size_scaling
.endif

// Scales the heads of nearby humans and restores them when switched off.
.ifndef FROM_C_update_big_heads
	.section .text.update_big_heads,"ax",@progbits
	.globl update_big_heads
	.type update_big_heads,@function
update_big_heads:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov al, byte ptr [rip + big_heads_applied_state]
	mov dword ptr [rbp - 44], edi
	test edi, edi
	jne .L193313
	test al, al
	jne .L193313
	cmp byte ptr [rip + peds_byte_2f52c1], 0
	je .L1936aa
.L193313:
	test al, al
	setne al
	cmp dword ptr [rbp - 44], 0
	sete cl
	or cl, al
	jne .L193346
	mov rax, qword ptr [rip + world_options_shared]
	and dword ptr [rax + 30776], 0
	and dword ptr [rip + big_heads_second_count], 0
	and dword ptr [rip + big_heads_first_count], 0
	mov byte ptr [rip + peds_byte_2f52c2], 0
.L193346:
	mov eax, dword ptr [rbp - 44]
	mov byte ptr [rip + big_heads_applied_state], al
	mov eax, dword ptr [rip + big_head_size_percent]
	cmp eax, 125
	jge .L193364
	vmovss xmm0, dword ptr [rip + int_23ff6c]
	jmp .L193388
.L193364:
	mov eax, dword ptr [rip + big_head_size_percent]
	cmp eax, 300
	jle .L19337b
	vmovss xmm0, dword ptr [rip + int_240554]
	jmp .L193388
.L19337b:
	mov eax, dword ptr [rip + big_head_size_percent]
	add eax, -100
	vcvtsi2ss xmm0, xmm15, eax
.L193388:
	vdivss xmm0, xmm0, dword ptr [rip + int_2403cc]
	cmp dword ptr [rbp - 44], 0
	vmovss dword ptr [rbp - 68], xmm0
	push 32
	pop rax
	mov ecx, 600
	mov dword ptr [rbp - 60], 0
	cmove eax, ecx
	xor r14d, r14d
	mov dword ptr [rbp - 72], eax
.L1933b1:
	cmp dword ptr [rbp - 72], r14d
	je .L193673
	cmp dword ptr [rbp - 44], 0
	mov r12d, r14d
	je .L1933e6
	mov rcx, qword ptr [rip + world_options_shared]
	mov esi, 600
	mov eax, dword ptr [rcx + 30776]
	lea edx, [rax + 1]
	mov dword ptr [rcx + 30776], edx
	xor edx, edx
	div esi
	mov r12d, edx
.L1933e6:
	mov edi, r12d
	call get_ped_by_pool_index
	mov r15, rax
	test rax, rax
	je .L193412
	cmp byte ptr [r15 + 48], 3
	jne .L193412
	mov eax, dword ptr [r15 + 156]
	mov qword ptr [rbp - 56], rax
	test eax, eax
	je .L193412
	mov r13, qword ptr [r15 + 32]
	jmp .L19341d
.L193412:
	mov qword ptr [rbp - 56], 0
	xor r13d, r13d
.L19341d:
	mov rbx, qword ptr [rip + world_options_shared]
	mov r12d, r12d
	shl r12, 4
	cmp byte ptr [rbx + r12 + 21188], 0
	je .L19344a
	mov rcx, qword ptr [rbp - 56]
	lea rax, [rbx + r12 + 21176]
	cmp dword ptr [rax], ecx
	je .L19344a
	mov byte ptr [rax + 12], 0
.L19344a:
	cmp dword ptr [rbp - 44], 0
	je .L193492
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L193492
	cmp dword ptr [r13 + 612], 4138141302
	jne .L193492
	cmp r15, qword ptr [rbx + 368]
	je .L193492
	cmp r15, qword ptr [rbx + 376]
	je .L193492
	mov rdi, r15
	call is_entity_owned_by_online
	test eax, eax
	je .L193668
	mov rbx, qword ptr [rip + world_options_shared]
.L193492:
	xor r13d, r13d
	cmp byte ptr [rbx + r12 + 21188], 0
	mov ebx, 0
	je .L193509
.L1934a5:
	mov rdi, r15
	call get_entity_weapon_object
	test rax, rax
	je .L193509
	mov rdi, rax
	mov esi, 2941703090
	mov r15, rax
	call find_float_parameter_by_hash
	test rax, rax
	je .L193509
	test bl, bl
	je .L193582
	mov rcx, qword ptr [rip + world_options_shared]
	vmovss xmm2, dword ptr [rax]
	cmp byte ptr [rcx + r12 + 21188], 0
	je .L1934fa
	lea rdx, [rcx + r12 + 21176]
	vucomiss xmm2, dword ptr [rdx + 8]
	jne .L1934fa
	jnp .L1935d2
.L1934fa:
	vmovss dword ptr [rcx + r12 + 21180], xmm2
	jmp .L1935dc
.L193509:
	mov rcx, qword ptr [rip + world_options_shared]
	add dword ptr [rip + big_heads_second_count], r13d
	movzx eax, byte ptr [rcx + r12 + 21188]
	add dword ptr [rbp - 60], eax
.L193523:
	cmp dword ptr [rbp - 44], 0
	je .L19357a
	mov eax, dword ptr [rcx + 30776]
	xor edx, edx
	mov ecx, 600
	div ecx
	test edx, edx
	jne .L19357a
	cmp byte ptr [rip + peds_byte_2f52c2], 0
	jne .L19356c
	mov esi, dword ptr [rip + big_heads_first_count]
	mov edx, dword ptr [rip + big_heads_second_count]
	mov ecx, dword ptr [rip + big_head_size_percent]
	lea rdi, [rip + aBigHeadsDPedsD]
	xor eax, eax
	call write_log_line
	mov byte ptr [rip + peds_byte_2f52c2], 1
.L19356c:
	and dword ptr [rip + big_heads_second_count], 0
	and dword ptr [rip + big_heads_first_count], 0
.L19357a:
	inc r14d
	jmp .L1933b1
.L193582:
	mov rcx, qword ptr [rip + world_options_shared]
	vmovss xmm0, dword ptr [rax]
	vucomiss xmm0, dword ptr [rcx + r12 + 21184]
	jne .L1935c4
	jp .L1935c4
	lea rax, [rcx + r12 + 21176]
	mov rdi, r15
	mov esi, 2941703090
	vmovss xmm0, dword ptr [rax + 4]
	mov eax, GAME_CODE_DCDC90
	call rax
	inc dword ptr [rip + big_heads_frame_count]
	mov rcx, qword ptr [rip + world_options_shared]
.L1935c4:
	mov byte ptr [rcx + r12 + 21188], 0
	jmp .L193523
.L1935d2:
	vmovss xmm2, dword ptr [rcx + r12 + 21180]
.L1935dc:
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vsubss xmm0, xmm2, dword ptr [rbp - 68]
	xor edx, edx
	vcmpltss xmm1, xmm1, xmm2
	vcmpltss xmm2, xmm2, dword ptr [rip + int_2401d4]
	vandps xmm1, xmm1, xmm2
	vmovd esi, xmm1
	and sil, 1
	mov byte ptr [rcx + r12 + 21188], sil
	je .L193647
	vmovss xmm1, dword ptr [rax]
	vucomiss xmm1, xmm0
	push 1
	pop rdx
	jne .L19361e
	jnp .L193647
.L19361e:
	mov rdi, r15
	mov esi, 2941703090
	mov eax, GAME_CODE_DCDC90
	vmovss dword ptr [rbp - 64], xmm0
	call rax
	mov rcx, qword ptr [rip + world_options_shared]
	vmovss xmm0, dword ptr [rbp - 64]
	movzx edx, byte ptr [rcx + r12 + 21188]
.L193647:
	mov rax, qword ptr [rbp - 56]
	mov dword ptr [rcx + r12 + 21176], eax
	vmovss dword ptr [rcx + r12 + 21184], xmm0
	add dword ptr [rip + big_heads_first_count], edx
	jmp .L193523
.L193668:
	mov bl, 1
	push 1
	pop r13
	jmp .L1934a5
.L193673:
	mov edx, dword ptr [rbp - 44]
	mov esi, dword ptr [rbp - 60]
	test edx, edx
	sete al
	test esi, esi
	setne cl
	and cl, al
	or edx, esi
	mov byte ptr [rip + peds_byte_2f52c1], cl
	jne .L1936aa
	mov esi, dword ptr [rip + big_heads_frame_count]
	lea rdi, [rip + aBigHeadsOffDHe]
	xor eax, eax
	call write_log_line
	and dword ptr [rip + big_heads_frame_count], 0
.L1936aa:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_big_heads, . - update_big_heads
.endif

// Unsure: periodically picks nearby peds or vehicles and pushes them or gives them velocity.
.ifndef FROM_C_update_world_chaos_peds
	.section .text.update_world_chaos_peds,"ax",@progbits
	.globl update_world_chaos_peds
	.type update_world_chaos_peds,@function
update_world_chaos_peds:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 64], rdi
	vmovups ymmword ptr [rbp - 256], ymm0
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 30
	pop rax
	push 60
	pop rbx
	cmove ebx, eax
	mov cl, 3
	xor r12d, r12d
	movzx eax, bl
	div cl
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne r14b
	cmp dword ptr [rip + world_chaos_option_c], 0
	mov r15d, eax
	je .L193724
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	div ebx
	test edx, edx
	je .L1938d4
.L193724:
	cmp dword ptr [rip + world_chaos_option_b], 0
	je .L193743
	mov eax, dword ptr [rip + menu_frame_counter]
	movzx ecx, r15b
	xor edx, edx
	div ecx
	test edx, edx
	je .L193a0c
.L193743:
	cmp dword ptr [rip + world_chaos_option_a], 0
	je .L193ad9
	mov r12b, r14b
	lea ecx, [8*r12 + 8]
	lea eax, [rcx - 1]
	test dword ptr [rip + menu_frame_counter], eax
	jne .L193ad9
	add ebx, ebx
	vxorps xmm0, xmm0, xmm0
	lea rax, [rbp - 224]
	xor r15d, r15d
	xor r14d, r14d
	mov qword ptr [rbp - 152], rcx
	vmovups ymmword ptr [rax], ymm0
.L193788:
	cmp r14d, 2
	je .L193ac2
	vmovss xmm1, dword ptr [rip + int_2403cc]
	mov rdi, qword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	vzeroupper
	call find_random_ped_in_ring
	test rax, rax
	je .L193ac2
	mov r13, rax
	cmp rax, r15
	je .L193ac2
	call has_free_task_slots
	test eax, eax
	je .L193ac2
	mov r12d, dword ptr [r13 + 156]
	mov rax, qword ptr [rip + world_options_shared]
	test r15, r15
	cmove r15, r13
	xor ecx, ecx
.L1937e3:
	cmp rcx, 16
	je .L193807
	cmp dword ptr [rax + 8*rcx + 12], r12d
	jne .L193802
	mov edx, dword ptr [rip + menu_frame_counter]
	sub edx, dword ptr [rax + 8*rcx + 16]
	cmp edx, ebx
	jb .L1938cc
.L193802:
	inc rcx
	jmp .L1937e3
.L193807:
	mov rdx, qword ptr [rbp - 72]
	mov rdi, r13
	lea rsi, [rbp - 112]
	call get_entity_handle_limited
	test eax, eax
	je .L1938cc
	lea rdi, [rbp - 112]
	call is_special_surface_at_point
	test eax, eax
	jne .L1938cc
	vmovaps xmm0, xmmword ptr [rbp - 112]
	mov edi, NATIVE_GET_VEHICLE_PED_IS_USING
	lea rsi, [rbp - 144]
	vmovaps xmmword ptr [rbp - 144], xmm0
	and qword ptr [rbp - 128], 0
	push 3
	pop rdx
	lea rcx, [rbp - 224]
	call call_native_with_result
	or rax, qword ptr [rbp - 216]
	jne .L1938cc
	mov edi, NATIVE_IS_PED_JUMPING
	lea rsi, [rbp - 144]
	push 2
	pop rdx
	lea rcx, [rbp - 224]
	call call_native_with_result
	test al, 1
	jne .L1938cc
	and qword ptr [rbp - 128], 0
	mov edi, NATIVE_TASK_JUMP
	lea rsi, [rbp - 144]
	push 3
	pop rdx
	lea rcx, [rbp - 224]
	call call_native_with_result
	mov rax, qword ptr [rip + world_options_shared]
	mov ecx, dword ptr [rax + 140]
	mov dword ptr [rax + 8*rcx + 12], r12d
	mov edx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 8*rcx + 16], edx
	inc ecx
	and ecx, 15
	mov dword ptr [rax + 140], ecx
.L1938cc:
	inc r14d
	jmp .L193788
.L1938d4:
	lea rdi, [rbp - 56]
	vzeroupper
	call get_waypoint_position
	test eax, eax
	je .L193724
	push 9
	pop rdi
	call get_random_below_1049e0
	mov r13d, eax
	push 9
	pop rdi
	call get_random_below_1049e0
	mov eax, eax
	vcvtsi2ss xmm0, xmm15, rax
	mov eax, r13d
	vcvtsi2ss xmm1, xmm15, rax
	mov rax, qword ptr [rbp - 64]
	vinsertps xmm0, xmm1, xmm0, 16
	vbroadcastss xmm1, dword ptr [rip + int_23fc0c]
	vaddps xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rbp - 56]
	vaddps xmm0, xmm1, xmm0
	vmovlps qword ptr [rbp - 56], xmm0
	vmovshdup xmm1, xmm0
	vsubss xmm3, xmm1, dword ptr [rax + 4]
	vsubss xmm2, xmm0, dword ptr [rax]
	vmulss xmm3, xmm3, xmm3
	vfmadd231ss xmm3, xmm2, xmm2
	vucomiss xmm3, dword ptr [rip + int_24076c]
	jbe .L193724
	vmovss xmm2, dword ptr [rip + int_23fc90]
	lea rdi, [rbp - 48]
	call get_ground_height_at
	cmp eax, 2
	jne .L193724
	vmovss xmm0, dword ptr [rip + int_23fc08]
	lea rdi, [rbp - 56]
	call is_area_clear_of_entities
	test eax, eax
	je .L193724
	vmovss xmm0, dword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 56]
	lea r13, [rbp - 336]
	vmovsd qword ptr [r13], xmm1
	vmovss dword ptr [r13 + 8], xmm0
	and dword ptr [r13 + 12], 0
	push 3
	pop rdi
	call get_random_below_1049e0
	mov eax, eax
	lea rcx, [rip + peds_data_27da08]
	movzx eax, byte ptr [rax + rcx]
	xor ecx, ecx
	mov qword ptr [r13 + 16], rax
	and qword ptr [r13 + 24], 0
	mov qword ptr [r13 + 32], 1065353216
	mov qword ptr [r13 + 40], 1
	mov eax, dword ptr [rip + world_chaos_option_c]
	cmp eax, 2
	sete cl
	mov qword ptr [r13 + 48], rcx
	mov qword ptr [r13 + 56], 1050253722
	push 8
	pop rdx
	lea rcx, [rbp - 256]
	mov edi, NATIVE_ADD_EXPLOSION_WITH_USER_VFX
	mov rsi, r13
	call call_native_with_result
	jmp .L193724
.L193a0c:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	vmovss xmm0, dword ptr [rip + int_23fc14]
	vmovss xmm1, dword ptr [rip + int_2407fc]
	div ecx
	test al, 1
	jne .L193aee
	mov rdi, qword ptr [rbp - 64]
	vzeroupper
	call find_next_entity_in_ring
	test rax, rax
	je .L193743
	lea r13, [rbp - 56]
	mov rdi, rax
	mov r15, rax
	mov rsi, r13
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r15 + 120]
	mov rdi, r13
	vmovss dword ptr [r13 + 8], xmm0
	vmovss xmm0, dword ptr [rip + int_240a0c]
	call is_area_clear_of_entities
	test eax, eax
	je .L193743
	mov rdx, qword ptr [rbp - 72]
	lea rsi, [rbp - 96]
	mov rdi, r15
	call get_entity_handle_limited
	test eax, eax
	je .L193743
	vmovaps xmm0, xmmword ptr [rbp - 96]
	lea rsi, [rbp - 224]
	vmovaps xmmword ptr [rsi], xmm0
	vmovss xmm0, dword ptr [rip + int_2404fc]
	vmovups ymmword ptr [rsi + 16], ymm0
	push 6
	pop rdx
	lea rcx, [rbp - 256]
	mov edi, NATIVE_EXPLODE_VEHICLE
	jmp .L193bcd
.L193ac2:
	mov rax, qword ptr [rbp - 152]
	lea eax, [rax + rax - 1]
	test dword ptr [rip + menu_frame_counter], eax
	je .L193bda
.L193ad9:
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L193aee:
	mov rdi, qword ptr [rbp - 64]
	vzeroupper
	call find_random_ped_in_ring
	test rax, rax
	je .L193743
	lea r13, [rbp - 56]
	mov rdi, rax
	mov r15, rax
	mov rsi, r13
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r15 + 120]
	mov rdi, r13
	vmovss dword ptr [r13 + 8], xmm0
	vmovss xmm0, dword ptr [rip + int_23fe10]
	call is_area_clear_of_entities
	test eax, eax
	je .L193743
	mov rdx, qword ptr [rbp - 72]
	lea rsi, [rbp - 96]
	mov rdi, r15
	call get_entity_handle_limited
	test eax, eax
	je .L193743
	lea rdi, [rbp - 96]
	call is_special_surface_at_point
	test eax, eax
	jne .L193743
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps ymm3, ymmword ptr [rip + block_2453e0]
	vmovss xmm2, dword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 56]
	lea r15, [rbp - 224]
	lea r13, [rbp - 256]
	mov edi, NATIVE_FORCE_LIGHTNING_FLASH
	xor esi, esi
	xor edx, edx
	mov rcx, r13
	vmovaps xmmword ptr [r15], xmm0
	vmovups ymmword ptr [r15 + 32], ymm3
	mov qword ptr [r15 + 64], 1058642330
	vmovsd qword ptr [r15 + 16], xmm1
	vmovss dword ptr [r15 + 24], xmm2
	and dword ptr [r15 + 28], 0
	vzeroupper
	call call_native_with_result
	push 9
	pop rdx
	mov edi, NATIVE_ADD_OWNED_EXPLOSION
	mov rsi, r15
	mov rcx, r13
.L193bcd:
	vzeroupper
	call call_native_with_result
	jmp .L193743
.L193bda:
	vmovss xmm1, dword ptr [rip + int_2403cc]
	mov rdi, qword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	vzeroupper
	call find_next_entity_in_ring
	test rax, rax
	je .L193ad9
	mov rdi, rax
	mov r14, rax
	call get_vehicle_kind
	dec eax
	cmp eax, 1
	ja .L193ad9
	lea r15, [rbp - 56]
	mov rdi, r14
	mov rsi, r15
	call get_entity_coords_2d
	vmovss xmm2, dword ptr [r14 + 120]
	lea rdi, [rbp - 112]
	vmovss dword ptr [r15 + 8], xmm2
	vaddss xmm2, xmm2, dword ptr [rip + int_23fd10]
	vmovss xmm0, dword ptr [r15]
	vmovss xmm1, dword ptr [r15 + 4]
	call get_ground_height_at
	cmp eax, 2
	jne .L193ad9
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rip + int_23ff68]
	vsubss xmm0, xmm0, dword ptr [rbp - 112]
	vucomiss xmm1, xmm0
	jbe .L193ad9
	mov rdx, qword ptr [rbp - 72]
	lea rsi, [rbp - 96]
	mov rdi, r14
	call get_entity_handle_limited
	test eax, eax
	je .L193ad9
	vmovaps xmm0, xmmword ptr [rbp - 96]
	lea rsi, [rbp - 144]
	lea rbx, [rbp - 224]
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rcx, rbx
	vzeroupper
	call call_native_with_result
	vmovss xmm2, dword ptr [rbx + 8]
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vandps xmm0, xmm2, xmm0
	vucomiss xmm0, dword ptr [rip + int_240138]
	jae .L193ad9
	vaddss xmm2, xmm2, dword ptr [rip + int_23ffcc]
	vmovss xmm0, dword ptr [rbp - 224]
	vmovss xmm1, dword ptr [rbp - 220]
	lea rdi, [rbp - 96]
	push 1
	pop rsi
	call set_entity_velocity
	jmp .L193ad9
	.size update_world_chaos_peds, . - update_world_chaos_peds
.endif

// Checks the ped and vehicle pools for entities occupying a radius around a point.
.ifndef FROM_C_is_area_clear_of_entities
	.section .text.is_area_clear_of_entities,"ax",@progbits
	.globl is_area_clear_of_entities
	.type is_area_clear_of_entities,@function
is_area_clear_of_entities:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	xor r14d, r14d
	vmovss dword ptr [rbp - 44], xmm0
	mov qword ptr [rbp - 72], rdi
	push 2
	pop r15
.L193e7c:
	cmp r14d, 600
	je .L193f27
	mov edi, r14d
	call get_ped_by_pool_index
	test rax, rax
	je .L193f1f
	cmp byte ptr [rax + 48], 3
	mov r12, rax
	jne .L193f1f
	vmovss xmm0, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 72]
	mov rdi, r12
	call is_entity_within_radius
	test eax, eax
	je .L193f1f
	mov rax, qword ptr [rip + world_options_shared]
	xor r13d, r13d
	cmp r12, qword ptr [rax + 368]
	je .L194070
	cmp r12, qword ptr [rax + 376]
	je .L194070
	mov rdi, r12
	call is_entity_type_state_three
	test eax, eax
	jne .L194070
	mov rdi, r12
	mov esi, r15d
	call is_entity_population_type
	test eax, eax
	je .L194070
	mov rdi, r12
	call get_story_character_kind
	test eax, eax
	jne .L194070
	mov rdi, r12
	call has_entity_component_bit
	test eax, eax
	jne .L194070
.L193f1f:
	inc r14d
	jmp .L193e7c
.L193f27:
	mov edi, GAME_DC27180
	call read_game_global_pointer
	mov qword ptr [rbp - 64], rax
	test rax, rax
	je .L193f4c
	mov rdx, qword ptr [rax + 32]
	mov qword ptr [rbp - 56], rdx
	test rdx, rdx
	je .L193f4c
	mov eax, dword ptr [rax + 12]
	jmp .L193f56
.L193f4c:
	mov qword ptr [rbp - 56], 0
	xor eax, eax
.L193f56:
	mov eax, eax
	xor r14d, r14d
	mov qword ptr [rbp - 80], rax
.L193f5f:
	mov rcx, qword ptr [rbp - 80]
	cmp ecx, 4097
	setae al
	cmp r14, rcx
	setae bl
	or bl, al
	jne .L19406c
	mov rax, qword ptr [rbp - 56]
	mov eax, dword ptr [rax + 4*r14]
	not eax
	test eax, 131071
	jne .L194064
	mov rax, qword ptr [rbp - 64]
	mov r12, qword ptr [rax]
	test r12, r12
	je .L194064
	mov rax, qword ptr [rbp - 64]
	mov eax, dword ptr [rax + 8]
	imul rax, r14
	add r12, rax
	cmp byte ptr [r12 + 48], 2
	jne .L194064
	vmovss xmm0, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 72]
	mov rdi, r12
	call is_entity_within_radius
	test eax, eax
	je .L194064
	mov rax, qword ptr [rip + world_options_shared]
	cmp r12, qword ptr [rax + 384]
	je .L19406c
	cmp r12, qword ptr [rax + 392]
	je .L19406c
	mov rdi, r12
	push 1
	pop rsi
	call is_entity_population_type
	test eax, eax
	je .L19406c
	xor r15d, r15d
.L194001:
	cmp r15d, 16
	je .L194064
	mov rdi, r12
	mov esi, r15d
	call get_vehicle_seat_occupant
	cmp eax, 131071
	je .L19405f
	mov edi, eax
	call get_ped_by_pool_index
	test rax, rax
	je .L19405f
	mov rbx, rax
	mov rax, qword ptr [rip + world_options_shared]
	xor r13d, r13d
	cmp rbx, qword ptr [rax + 368]
	je .L194070
	cmp rbx, qword ptr [rax + 376]
	je .L194070
	mov rdi, rbx
	push 1
	pop rsi
	call is_entity_population_type
	test eax, eax
	je .L194070
	mov rdi, rbx
	call get_story_character_kind
	test eax, eax
	jne .L194070
.L19405f:
	inc r15d
	jmp .L194001
.L194064:
	inc r14
	jmp .L193f5f
.L19406c:
	movzx r13d, bl
.L194070:
	mov eax, r13d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_area_clear_of_entities, . - is_area_clear_of_entities
.endif

// Cycles the ped pool for a suitable ped between two distances.
.ifndef FROM_C_find_random_ped_in_ring
	.section .text.find_random_ped_in_ring,"ax",@progbits
	.globl find_random_ped_in_ring
	.type find_random_ped_in_ring,@function
find_random_ped_in_ring:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, rdi
	mov r15d, 600
	mov r12d, 600
	vmovss dword ptr [rbp - 40], xmm1
	vmovss dword ptr [rbp - 36], xmm0
.L1940aa:
	sub r12d, 1
	jb .L194180
	mov rcx, qword ptr [rip + world_options_shared]
	mov eax, dword ptr [rcx + 164]
	lea edx, [rax + 1]
	mov dword ptr [rcx + 164], edx
	xor edx, edx
	div r15d
	mov edi, edx
	call get_ped_by_pool_index
	test rax, rax
	je .L1940aa
	cmp byte ptr [rax + 48], 3
	mov r14, rax
	jne .L1940aa
	mov rax, qword ptr [r14 + 32]
	test rax, rax
	je .L1940aa
	cmp dword ptr [rax + 612], 4138141302
	jne .L1940aa
	vmovss xmm0, dword ptr [rbp - 40]
	mov rdi, r14
	mov rsi, rbx
	call is_entity_within_radius
	test eax, eax
	je .L1940aa
	vmovss xmm0, dword ptr [rbp - 36]
	mov rdi, r14
	mov rsi, rbx
	call is_entity_within_radius
	test eax, eax
	jne .L1940aa
	mov rax, qword ptr [rip + world_options_shared]
	mov rdi, r14
	xor esi, esi
	xor r8d, r8d
	xor r9d, r9d
	mov rdx, qword ptr [rax + 368]
	mov rcx, qword ptr [rax + 376]
	call is_ped_allowed_target
	test eax, eax
	je .L1940aa
	mov rdi, r14
	call get_story_character_kind
	test eax, eax
	jne .L1940aa
	mov rdi, r14
	call has_entity_component_bit
	test eax, eax
	jne .L1940aa
	mov rdi, r14
	call is_entity_in_attach_list
	test eax, eax
	jne .L1940aa
	jmp .L194183
.L194180:
	xor r14d, r14d
.L194183:
	mov rax, r14
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_random_ped_in_ring, . - find_random_ped_in_ring
.endif

// Unsure: asks a native about a ped with a 16 byte argument and returns a bit.
.ifndef FROM_C_is_ped_in_queried_state
	.section .text.is_ped_in_queried_state,"ax",@progbits
	.globl is_ped_in_queried_state
	.type is_ped_in_queried_state,@function
is_ped_in_queried_state:
	mov rax, rdi
	test rsi, rsi
	je .L19a7d9
	mov rcx, qword ptr [rsi]
	mov r8, qword ptr [rsi + 8]
	jmp .L19a7de
.L19a7d9:
	xor ecx, ecx
	xor r8d, r8d
.L19a7de:
	push rbp
	mov rbp, rsp
	push 4
	pop rdx
	mov edi, NATIVE_IS_PED_IN_COMBAT
	mov rsi, rax
	xor r9d, r9d
	call call_native_int
	and eax, 1
	pop rbp
	ret
	.size is_ped_in_queried_state, . - is_ped_in_queried_state
.endif

// Checks whether the ped has task type 207.
.ifndef FROM_C_has_ped_task_207
	.section .text.has_ped_task_207,"ax",@progbits
	.globl has_ped_task_207
	.type has_ped_task_207,@function
has_ped_task_207:
	mov esi, 207
	jmp has_ped_task
	.size has_ped_task_207, . - has_ped_task_207
.endif

// Searches the ped's task list for a task type.
.ifndef FROM_C_has_ped_task
	.section .text.has_ped_task,"ax",@progbits
	.globl has_ped_task
	.type has_ped_task,@function
has_ped_task:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	mov rsi, rdi
	mov edi, GAME_CODE_411360
	call get_ped_component
	test rax, rax
	je .L19ad16
	mov edx, dword ptr [rax + 952]
	cmp edx, 26
	push 26
	pop rcx
	cmovl ecx, edx
	jmp .L19ad18
.L19ad16:
	xor ecx, ecx
.L19ad18:
	lea edx, [rcx + 1]
	lea rsi, [4*rcx - 4]
	push 1
	pop rcx
.L19ad26:
	dec edx
	test edx, edx
	jle .L19ad42
	lea rdi, [rsi - 4]
	and esi, -4
	cmp word ptr [rax + rsi + 850], bx
	mov rsi, rdi
	jne .L19ad26
	jmp .L19ad44
.L19ad42:
	xor ecx, ecx
.L19ad44:
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size has_ped_task, . - has_ped_task
.endif

// Unsure: returns a sub-object of a ped component when its flag is set.
.ifndef FROM_C_get_ped_motion_object
	.section .text.get_ped_motion_object,"ax",@progbits
	.globl get_ped_motion_object
	.type get_ped_motion_object,@function
get_ped_motion_object:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	mov edi, GAME_CODE_417710
	call get_ped_component
	test rax, rax
	je .L19ada7
	cmp byte ptr [rax + 332], 0
	je .L19ada7
	add rax, 16
	mov rdi, rax
	pop rbp
	jmp read_pointer_safely
.L19ada7:
	xor eax, eax
	pop rbp
	ret
	.size get_ped_motion_object, . - get_ped_motion_object
.endif

// Unsure: reads a value at offset 196 of a ped component.
.ifndef FROM_C_get_ped_component_value_1a491f
	.section .text.get_ped_component_value_1a491f,"ax",@progbits
	.globl get_ped_component_value_1a491f
	.type get_ped_component_value_1a491f,@function
get_ped_component_value_1a491f:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	mov edi, GAME_AC6080
	call get_ped_component
	test rax, rax
	je .L1a493d
	mov eax, dword ptr [rax + 196]
	jmp .L1a493f
.L1a493d:
	xor eax, eax
.L1a493f:
	pop rbp
	ret
	.size get_ped_component_value_1a491f, . - get_ped_component_value_1a491f
.endif

// Unsure: tests that a ped component's state nibble equals 6.
.ifndef FROM_C_is_ped_in_ragdoll_state
	.section .text.is_ped_in_ragdoll_state,"ax",@progbits
	.globl is_ped_in_ragdoll_state
	.type is_ped_in_ragdoll_state,@function
is_ped_in_ragdoll_state:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	mov edi, GAME_575EF0
	call get_ped_component
	test rax, rax
	je .L1a5386
	mov cl, byte ptr [rax + 1196]
	xor eax, eax
	and cl, 15
	cmp cl, 6
	sete al
	jmp .L1a5388
.L1a5386:
	xor eax, eax
.L1a5388:
	pop rbp
	ret
	.size is_ped_in_ragdoll_state, . - is_ped_in_ragdoll_state
.endif

// Returns an id from the ped's most recent wound entry.
.ifndef FROM_C_get_ped_latest_wound_id
	.section .text.get_ped_latest_wound_id,"ax",@progbits
	.globl get_ped_latest_wound_id
	.type get_ped_latest_wound_id,@function
get_ped_latest_wound_id:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call get_vehicle_type_data
	xor ebx, ebx
	test rax, rax
	je .L1a53b8
	mov esi, dword ptr [rax + 5140]
	test esi, esi
	je .L1a53b8
	dec esi
	mov rdi, rax
	call get_vehicle_part_definition
	test rax, rax
	je .L1a53b8
	mov ebx, dword ptr [rax + 96]
.L1a53b8:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_latest_wound_id, . - get_ped_latest_wound_id
.endif

// Only in the menu for game version 1.003.001.
.if GAME_VERSION == 1003
	.section .text.function_136458_v3,"ax",@progbits
	.globl function_136458_v3
	.type function_136458_v3,@function
function_136458_v3:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	mov edi, 210620112
	call read_game_global_pointer
	mov ebx, dword ptr [r14 + 72]
	mov r12d, dword ptr [r14 + 76]
	mov r13d, dword ptr [r14 + 28]
	mov r15, rax
	test ebx, ebx
	setne al
	test r12d, r12d
	setne cl
	and cl, al
	cmp cl, 1
	jne .Lv3_1365a6
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Lv3_1365a6
	mov r14, qword ptr [r15 + 296]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lv3_1365a6
	movzx edi, word ptr [r15 + 304]
	xor ecx, ecx
	mov dword ptr [rbp - 44], r13d
	push 2
	pop r13
	xor esi, esi
.Lv3_1364d3:
	cmp ecx, edi
	jge .Lv3_136504
	lea eax, [rdi + rcx]
	cdq
	idiv r13d
	mov edx, eax
	shl edx, 4
	mov r8d, dword ptr [r14 + rdx]
	cmp r8d, ebx
	jne .Lv3_1364f6
	movsxd rsi, edx
	mov edi, ecx
	add rsi, r14
	jmp .Lv3_1364d3
.Lv3_1364f6:
	cmp r8d, ebx
	lea edx, [rax + 1]
	cmovb ecx, edx
	cmovae edi, eax
	jmp .Lv3_1364d3
.Lv3_136504:
	test rsi, rsi
	je .Lv3_13650f
	mov r15, qword ptr [rsi + 8]
	jmp .Lv3_136512
.Lv3_13650f:
	xor r15d, r15d
.Lv3_136512:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Lv3_136569
	mov r14, qword ptr [r15 + 64]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lv3_136569
	movzx edi, word ptr [r15 + 72]
	xor esi, esi
	xor ecx, ecx
.Lv3_136537:
	cmp esi, edi
	jge .Lv3_13656f
	lea eax, [rdi + rsi]
	cdq
	idiv r13d
	imul r8d, eax, 72
	mov edx, dword ptr [r14 + r8]
	cmp edx, r12d
	je .Lv3_13655f
	cmp edx, r12d
	lea r8d, [rax + 1]
	cmovb esi, r8d
	cmovae edi, eax
	jmp .Lv3_136537
.Lv3_13655f:
	movsxd rcx, r8d
	mov edi, esi
	add rcx, r14
	jmp .Lv3_136537
.Lv3_136569:
	mov r13d, dword ptr [rbp - 44]
	jmp .Lv3_1365a6
.Lv3_13656f:
	test rcx, rcx
	je .Lv3_13657a
	mov r14, qword ptr [rcx + 24]
	jmp .Lv3_13657d
.Lv3_13657a:
	xor r14d, r14d
.Lv3_13657d:
	mov r13d, dword ptr [rbp - 44]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lv3_136593
	mov r14, qword ptr [r14 + 112]
	jmp .Lv3_136596
.Lv3_136593:
	xor r14d, r14d
.Lv3_136596:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lv3_1365a6
	mov r13d, dword ptr [r14 + 4]
.Lv3_1365a6:
	mov eax, r13d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.endif
