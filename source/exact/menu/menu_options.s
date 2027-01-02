// The exact code of menu/menu_options.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Carries out the action picked in the menu, such as loadouts, pets or parachute.
.ifndef FROM_C_run_queued_menu_action
	.section .text.run_queued_menu_action,"ax",@progbits
	.globl run_queued_menu_action
	.type run_queued_menu_action,@function
run_queued_menu_action:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 808
	mov r13d, dword ptr [rip + int_2ceafc]
	test r13d, r13d
	je .L98e65
	mov eax, r13d
	mov dword ptr [rip + int_2ceafc], 0
	sar eax, 8
	cmp eax, 8
	ja .L98e65
	push 3
	pop r14
	lea rcx, [rip + jpt_97131]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	cmp r13b, 1
	jne .L98e65
	xor ebx, ebx
	mov dword ptr [rip + ped_limit_option_count], ebx
	mov dword ptr [rip + is_wound_healing_blocked], ebx
	mov dword ptr [rip + ped_option_applied_value], ebx
	mov dword ptr [rip + is_ped_option_applied], ebx
	mov dword ptr [rip + menu_options_int_2f4940], ebx
	mov dword ptr [rip + int_2f4944], ebx
	mov dword ptr [rip + is_time_rewind_blocked], ebx
	mov dword ptr [rip + is_wound_healing_enabled], ebx
	mov dword ptr [rip + menu_options_int_2f4950], ebx
	mov dword ptr [rip + int_2f4954], ebx
	mov dword ptr [rip + menu_options_int_2f4958], ebx
	mov dword ptr [rip + menu_options_int_2f495c], ebx
	mov dword ptr [rip + menu_options_int_2f4960], ebx
	mov dword ptr [rip + menu_options_int_2f4964], ebx
	mov dword ptr [rip + menu_options_int_2f4968], ebx
	mov dword ptr [rip + menu_options_int_2f496c], ebx
	mov dword ptr [rip + is_ped_animation_speed_enabled], ebx
	mov dword ptr [rip + is_possession_blocked], ebx
	and dword ptr [rip + menu_options_int_2f4974], 0
	mov dword ptr [rip + menu_options_int_2f4978], ebx
	mov dword ptr [rip + menu_options_int_2f497c], ebx
	cmp dword ptr [rip + is_outfit_restore_pending], ebx
	je .L971d4
	call is_outfit_change_busy
	test eax, eax
	jne .L971d4
	call restore_previous_look
.L971d4:
	and dword ptr [rip + menu_options_int_2f49a0], 0
	and dword ptr [rip + menu_options_int_2f49a4], 0
	lea r14, [rip + portal_placement_data]
.L971e9:
	cmp ebx, 4
	je .L97496
	mov edi, ebx
	call delete_preview_object
	mov eax, ebx
	inc ebx
	and eax, 1
	mov byte ptr [rax + r14 + 64], 0
	jmp .L971e9
	movzx edi, r13b
	call handle_face_and_effect_action
	jmp .L98e65
	lea rdi, [rbp - 192]
	lea rsi, [rbp - 304]
	call get_player_position
	test eax, eax
	je .L98e65
	movzx r15d, r13b
	cmp r15b, 2
	je .L97876
	cmp r15d, 1
	jne .L97934
	lea rsi, [rbp - 192]
	push 3
	pop rdx
	mov edi, NATIVE_GET_VEHICLE_PED_IS_USING
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test rax, rax
	jne .L97292
	cmp dword ptr [rip + is_player_control_blocked], 0
	jne .L97292
	cmp dword ptr [rip + is_special_ped_state_active], 0
	jne .L97292
	cmp dword ptr [rip + int_2ee6c8], 0
	jne .L97292
	cmp dword ptr [rip + int_2ee6cc], 0
	je .L9f73a
.L97292:
	lea rbx, [rip + aRagdollOnFootW]
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
.L972a9:
	mov rdi, rbx
	vzeroupper
	call translate_text
	mov r14, rax
	jmp .L983a2
	movzx edi, r13b
	call finish_effect_action
	jmp .L98e65
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 80]
	vmovups ymmword ptr [rbp - 192], ymm0
	vzeroupper
	call get_player_position
	test eax, eax
	je .L98e65
	movzx r15d, r13b
	lea eax, [r15 - 1]
	cmp eax, 43
	ja .L98e65
	lea rcx, [rip + jpt_97310]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 528]
	call get_player_position
	test eax, eax
	je .L98e65
	movzx eax, r13b
	mov qword ptr [rbp - 64], 0
	add eax, -40
	mov dword ptr [rbp - 208], eax
	cmp eax, 3
	jne .L97c71
	lea rdi, [rbp - 336]
	push 1
	pop rsi
	call load_stored_entity_handle
	test rax, rax
	je .L97383
	lea rdi, [rbp - 304]
	mov rbx, rax
	call get_entity_from_handle
	cmp rbx, rax
	je .L97383
	mov rdi, rbx
	call is_tracked_menu_entity
	test eax, eax
	je .L98b6c
.L97383:
	lea rdi, [rip + aAimAtAPedFirst]
	jmp .L984d9
	vxorps xmm0, xmm0, xmm0
	movzx r12d, r13b
	vmovups ymmword ptr [rbp - 192], ymm0
	cmp r12d, 22
	jne .L97447
	cmp dword ptr [rip + is_weapon_effect_object_on], 0
	je .L97447
	mov dword ptr [rip + menu_options_long_2f4aec], 1
	jmp .L98e65
	cmp r13b, 2
	je .L9782c
	movzx eax, r13b
	cmp eax, 6
	je .L9780f
	cmp eax, 7
	jne .L98e65
	mov rax, qword ptr [rip + weapon_shared_state]
	xor ecx, ecx
	xor edx, edx
.L973f0:
	cmp rdx, 4
	je .L97858
	xor esi, esi
	cmp dword ptr [rax + 4*rdx + 56], 0
	setne sil
	inc rdx
	or ecx, esi
	jmp .L973f0
	cmp r13b, 3
	jne .L98e5b
	lea rdi, [rbp - 496]
	lea rsi, [rbp - 640]
	call get_player_position
	test eax, eax
	je .L9799b
	mov rax, qword ptr [rip + world_options_shared]
	mov dword ptr [rax + 1172], 10
	jmp .L98359
.L97447:
	xor edi, edi
	cmp r12d, 10
	lea rbx, [rbp - 640]
	setae dil
	mov rsi, rbx
	vzeroupper
	call get_current_or_last_vehicle
	mov rdi, rbx
	mov r15d, eax
	call get_entity_from_handle
	test rax, rax
	je .L9797f
	cmp r12d, 21
	je .L979a7
	test r15d, r15d
	jne .L979a7
	lea rdi, [rip + aLastCarIsTooFa]
	jmp .L97986
.L97496:
	cmp dword ptr [rip + is_scenario_on_ped_active], 0
	je .L974a4
	call end_scenario_on_ped
.L974a4:
	inc dword ptr [rip + game_native_call_count]
	xor eax, eax
	lea rcx, [rip + menu_slot_active_values]
.L974b3:
	cmp rax, 64
	je .L974c6
	mov dword ptr [rax + rcx], 0
	add rax, 4
	jmp .L974b3
.L974c6:
	xor eax, eax
	xor ecx, ecx
	mov dword ptr [rip + menu_options_int_2f4aa0], eax
	mov dword ptr [rip + menu_options_int_2f4aa4], eax
	mov dword ptr [rip + menu_options_int_2f4aa8], eax
	mov dword ptr [rip + menu_options_int_2f4aac], eax
	mov dword ptr [rip + menu_options_int_2f4ab0], eax
	mov dword ptr [rip + menu_options_int_2f4ab4], eax
	mov dword ptr [rip + menu_options_int_2f4ab8], eax
	mov dword ptr [rip + menu_options_int_2f4abc], eax
	mov dword ptr [rip + vehicle_part_flag_value], eax
	and dword ptr [rip + menu_options_int_2f4ac8], 0
	cmp dword ptr [rip + is_weapon_effect_object_on], eax
	setne cl
	mov dword ptr [rip + menu_options_long_2f4aec], ecx
	lea rcx, [rip + weapon_effect_toggles]
.L9751d:
	cmp rax, 76
	je .L97530
	mov dword ptr [rax + rcx], 0
	add rax, 4
	jmp .L9751d
.L97530:
	mov rax, qword ptr [rip + weapon_shared_state]
	lea rdi, [rbp - 496]
	lea rsi, [rbp - 640]
	and dword ptr [rax + 12], 0
	and dword ptr [rax + 44], 0
	and dword ptr [rax + 140], 0
	and dword ptr [rax + 36], 0
	call get_player_position
	test eax, eax
	je .L975ab
	mov r14d, 504
	lea rbx, [rbp - 496]
.L9756e:
	cmp r14, 600
	je .L975ab
	mov rdi, qword ptr [rip + weapon_shared_state]
	mov rax, qword ptr [rdi + r14 + 8]
	or rax, qword ptr [rdi + r14]
	je .L975a5
	add rdi, r14
	mov rsi, rbx
	call delete_entity_by_handle_15446a
	mov rax, qword ptr [rip + weapon_shared_state]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rax + r14], xmm0
.L975a5:
	add r14, 16
	jmp .L9756e
.L975ab:
	xor r14d, r14d
	mov dword ptr [rip + area_entity_option_a], r14d
	mov dword ptr [rip + area_option_first_state], r14d
	mov dword ptr [rip + area_option_second_state], r14d
	mov dword ptr [rip + world_option_master_switch], r14d
	mov dword ptr [rip + weather_option_pending], r14d
	mov dword ptr [rip + world_chaos_option_a], r14d
	mov dword ptr [rip + world_chaos_option_b], r14d
	mov dword ptr [rip + world_chaos_option_c], r14d
	mov dword ptr [rip + world_engine_saved_option], r14d
	mov rax, qword ptr [rip + world_options_shared]
	and dword ptr [rax + 1172], 0
	mov dword ptr [rip + weather_blend_percent], 100
	mov dword ptr [rip + int_2cea64], r14d
	call apply_world_engine_state
	lea rbx, [rbp - 496]
	xor edi, edi
	and dword ptr [rbx], 0
	mov rsi, rbx
	call apply_area_entity_options
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx], ymm0
	mov dword ptr [rip + particle_effect_mode], r14d
	mov dword ptr [rip + int_2f4b5c], r14d
	mov dword ptr [rip + vehicle_secondary_color_value], r14d
	mov dword ptr [rip + int_2f4b60], r14d
	mov dword ptr [rip + is_particle_switch_one_on], r14d
	mov dword ptr [rip + particle_color_mode], r14d
	mov dword ptr [rip + is_particle_option_attached], r14d
	mov dword ptr [rip + is_weapon_particle_effect_on], r14d
	mov dword ptr [rip + is_particle_switch_two_on], r14d
	mov dword ptr [rip + int_2f4b78], r14d
	mov dword ptr [rip + is_particle_switch_three_on], r14d
	mov dword ptr [rip + is_particle_switch_four_on], r14d
	mov dword ptr [rip + is_particle_switch_five_on], r14d
	mov dword ptr [rip + int_2f4b88], r14d
	mov rax, qword ptr [rip + tornado_effect_state]
	mov dword ptr [rax + 800], 1
	vzeroupper
	call update_spawned_particle_effects
	mov rax, qword ptr [rip + tornado_effect_state]
	cmp dword ptr [rax + 784], r14d
	je .L976c7
	push 7
	pop rdi
	call handle_face_and_effect_action
	mov rax, qword ptr [rip + tornado_effect_state]
.L976c7:
	cmp dword ptr [rax + 788], 0
	je .L97716
	lea rdi, [rbp - 192]
	call get_alive_player_target
	test rax, rax
	je .L97716
	vmovaps xmm0, xmmword ptr [rbp - 192]
	lea rsi, [rbp - 640]
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	push 3
	pop rdx
	mov edi, NATIVE_IS_PED_USING_ANY_SCENARIO
	mov rcx, rbx
	call call_native_guarded
	test byte ptr [rbx], 1
	je .L97716
	push 4
	pop rdi
	call handle_face_and_effect_action
.L97716:
	mov rax, qword ptr [rip + tornado_effect_state]
	xor ebx, ebx
	and dword ptr [rax + 788], 0
	mov dword ptr [rip + is_custom_camera_view_active], ebx
	mov dword ptr [rip + camera_first_view_state], ebx
	mov dword ptr [rip + camera_second_view_state], ebx
	mov dword ptr [rip + camera_third_view_state], ebx
	mov dword ptr [rip + is_spooner_camera_active], ebx
	inc dword ptr [rip + game_native_call_count]
	call finish_pending_load_scene
	call reset_gun_effect_state
	and dword ptr [rip + menu_options_int_2f4bec], 0
	mov dword ptr [rip + auto_drive_mode], ebx
	cmp dword ptr [rip + ped_spawn_request_state], ebx
	je .L9776e
	call cancel_ped_spawn
.L9776e:
	mov rax, qword ptr [rip + job_spawn_shared_state]
	mov dword ptr [rax + 8], 1
	push -1
	pop rdi
	call remove_job_entities_by_mask
	lea rdi, [rbp - 496]
	lea rsi, [rbp - 640]
	call get_player_position
	test eax, eax
	je .L98e65
	lea rdi, [rbp - 496]
	lea rsi, [rbp - 640]
	call update_auto_drive_task
	cmp byte ptr [rip + menu_options_byte_2f4bf8], 1
	jne .L977e8
	lea rsi, [rip + possess_original_ped]
	lea rdi, [rbp - 496]
	call are_handles_equal
	test eax, eax
	je .L977e8
	lea rdi, [rbp - 496]
	lea rsi, [rbp - 640]
	push 2
	pop rdx
	call possess_ped
.L977e8:
	xor ebx, ebx
	lea r14, [rbp - 496]
	mov byte ptr [rip + menu_options_byte_2f4bf8], 0
.L977f8:
	cmp ebx, 5
	je .L98e65
	mov edi, ebx
	mov rsi, r14
	call delete_job_slot_entity
	inc ebx
	jmp .L977f8
.L9780f:
	mov rax, qword ptr [rip + weapon_shared_state]
	cmp dword ptr [rax + 44], 0
	je .L97ab6
	lea rbx, [rip + aSaveLoadoutRes]
	jmp .L984c6
.L9782c:
	call give_parachute
	test eax, eax
	jne .L98359
	call get_player_inventory
	test rax, rax
	lea rax, [rip + aNoPlayerInvent]
	lea rdi, [rip + aYouAlreadyHave_0]
	cmove rdi, rax
	jmp .L984d9
.L97858:
	test ecx, ecx
	je .L97b68
	cmp dword ptr [rax + 44], 0
	je .L97bad
	lea rbx, [rip + aRestoreLoadout]
	jmp .L984c6
.L97876:
	mov ebx, dword ptr [rip + menu_options_int_2f4bfc]
	mov edi, GAME_D17DC10
	call read_game_global_pointer
	mov esi, dword ptr [GAME_D17DC18]
	test rax, rax
	setne cl
	cmp esi, 65536
	setb dl
	xor r14d, r14d
	and dl, cl
	cmp dl, 1
	jne .L983a2
	mov ecx, esi
	neg ebx
	xor edx, edx
	mov qword ptr [rbp - 208], r15
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 144], rbx
	mov qword ptr [rbp - 160], rcx
.L978c9:
	cmp rdx, rcx
	je .L97ecb
	mov r15, qword ptr [rax + 8*rdx]
	lea eax, [r14 + 64]
	lea r12d, [rbx + r14]
	xor ebx, ebx
	mov qword ptr [rbp - 64], rdx
	mov dword ptr [rbp - 128], eax
.L978e7:
	cmp ebx, 64
	je .L9790b
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L97910
	mov eax, r12d
	add eax, ebx
	je .L97a74
	mov r15, qword ptr [r15 + 16]
	inc ebx
	jmp .L978e7
.L9790b:
	mov eax, dword ptr [rbp - 128]
	jmp .L97916
.L97910:
	add r14d, ebx
	mov eax, r14d
.L97916:
	mov rdx, qword ptr [rbp - 64]
	mov r14d, eax
	mov rbx, qword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 160]
	inc rdx
	jmp .L978c9
.L97934:
	push 1
	pop rbx
.L97937:
	lea eax, [r15 - 3]
	cmp eax, 6
	ja .L98355
	lea rcx, [rip + jpt_97952]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rsi, [rbp - 192]
	push 2
	pop rdx
	mov edi, NATIVE_CLEAR_PED_BLOOD_DAMAGE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov dword ptr [rip + is_wound_healing_reset_requested], 1
	jmp .L98355
.L9797f:
	lea rdi, [rip + aGetInAVehicleF]
.L97986:
	vzeroupper
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .L98e65
.L9799b:
	lea rdi, [rip + aNoPlayerPositi]
	jmp .L984d9
.L979a7:
	lea rdi, [rbp - 192]
	mov dword ptr [rbp - 160], r12d
	mov qword ptr [rbp - 96], rax
	call get_player_ped
	movzx eax, r13b
	mov qword ptr [rbp - 208], rax
	dec eax
	cmp eax, 9
	ja .L9841e
	push 16
	pop rcx
	lea rdx, [rip + jpt_979E9]
	mov qword ptr [rbp - 64], rcx
	movsxd rax, dword ptr [rdx + 4*rax]
	add rax, rdx
	jmp rax
	push 7
	pop rcx
	mov eax, dword ptr [rip + menu_options_int_2f4c00]
	lea r15, [rip + menu_options_data_27d2d0]
	lea r14, [rbp - 640]
	vxorps xmm2, xmm2, xmm2
	vxorps xmm3, xmm3, xmm3
	mov rdi, r14
	cdq
	idiv ecx
	movsxd rax, edx
	imul rbx, rax, 20
	vmovss xmm0, dword ptr [rbx + r15]
	vmovss xmm1, dword ptr [rbx + r15 + 4]
	call spin_vehicle
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 23
	pop rax
	push 46
	pop rcx
	vmovaps xmm0, xmmword ptr [r14]
	cmove ecx, eax
	mov rax, qword ptr [rbx + r15 + 8]
	mov dword ptr [rip + menu_options_int_2f4ac8], ecx
	mov ecx, dword ptr [rbx + r15 + 16]
	vmovups xmmword ptr [rip + menu_options_block_2f4ad8], xmm0
	mov qword ptr [rip + menu_options_long_2f4acc], rax
	mov dword ptr [rip + menu_options_int_2f4ad4], ecx
	push 3
	pop rdi
	call play_ui_sound
	mov r12, qword ptr [rbp - 96]
	jmp .L98c74
.L97a74:
	mov eax, dword ptr [r15]
	test rax, rax
	je .L97ecb
	vmovaps xmm0, xmmword ptr [rbp - 192]
	lea rsi, [rbp - 496]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	and qword ptr [rsi + 24], 0
	mov qword ptr [rsi + 32], 1065353216
	push 5
	pop rdx
	mov edi, GAME_6C4A760
	call call_native_no_result_buffer
	jmp .L98359
.L97ab6:
	lea rdi, [rbp - 496]
	lea rsi, [rbp - 192]
	call get_player_position
	test eax, eax
	je .L98e65
	mov rbx, qword ptr [rip + weapon_shared_state]
	lea rdi, [rbp - 640]
	mov rax, qword ptr [rbx + 80]
	add rbx, 56
	mov qword ptr [rbp - 64], rax
	push 16
	pop r14
	mov rsi, rbx
	mov rdx, r14
	call memcpy
	mov rdi, rbx
	xor esi, esi
	mov rdx, r14
	xor r12d, r12d
	call memset
	lea r14, [rbp - 496]
	mov rdi, r14
	call get_model_hash_by_handle
	mov rcx, qword ptr [rip + weapon_shared_state]
	lea r13, [rip + data_26f930]
	mov qword ptr [rcx + 80], rax
	push 1
	pop r15
	xor ebx, ebx
.L97b31:
	cmp r12, 111
	je .L97b74
	mov esi, dword ptr [r13]
	mov rdi, r14
	call is_entity_query_true
	test eax, eax
	je .L97b5f
	mov rcx, qword ptr [rip + weapon_shared_state]
	mov edx, r12d
	shlx eax, r15d, r12d
	inc ebx
	shr edx, 5
	or dword ptr [rcx + 4*rdx + 56], eax
.L97b5f:
	inc r12
	add r13, 28
	jmp .L97b31
.L97b68:
	lea rbx, [rip + aRestoreLoadout_0]
	jmp .L984c6
.L97b74:
	test ebx, ebx
	je .L9849d
	lea r14, [rip + menu_options_data_2f4c30]
	lea rsi, [rip + menu_options_data_2f4c6f]
	lea rdx, [rip + aLoadoutSavedDW]
	mov ecx, ebx
	xor eax, eax
	mov rdi, r14
	call format_string
	mov rdi, r14
	mov byte ptr [rax], 0
	call set_game_text_translated
	jmp .L98359
.L97bad:
	lea rdi, [rbp - 496]
	lea rsi, [rbp - 192]
	call get_player_position
	test eax, eax
	je .L97ed9
	lea rdi, [rbp - 496]
	call get_model_hash_by_handle
	mov rcx, qword ptr [rip + weapon_shared_state]
	cmp rax, qword ptr [rcx + 80]
	jne .L97ed9
	mov qword ptr [rcx + 44], 1
	and dword ptr [rcx + 72], 0
	jmp .L98e65
	mov r12, r15
	push 100
	pop r15
	xor ebx, ebx
	lea rsi, [rbp - 192]
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_MAX_HEALTH
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edx, dword ptr [rip + menu_options_int_2cb5dc]
	mov rcx, rax
	cmp edx, 5
	jge .L982bb
	push 5
	pop r14
	jmp .L982d0
	mov eax, dword ptr [rip + menu_options_int_2f4974]
	cmp eax, 1
	adc eax, 0
	mov dword ptr [rip + menu_options_int_2f4974], eax
	jmp .L98355
	cmp dword ptr [rip + menu_options_int_2f4978], 0
	setne al
	cmp dword ptr [rip + menu_options_int_2f49a0], 0
	sete cl
	and cl, al
	movzx ebx, cl
	mov dword ptr [rip + menu_options_int_2f49a4], ebx
	jmp .L98355
.L97c71:
	mov qword ptr [rbp - 128], 0
.L97c79:
	mov eax, dword ptr [rbp - 208]
	xor ecx, ecx
	mov qword ptr [rbp - 160], r15
	cmp eax, 3
	sete cl
	cmp eax, 4
	setne al
	xor ebx, ebx
	mov qword ptr [rbp - 144], rcx
	neg al
	or al, 1
	mov byte ptr [rbp - 96], al
.L97ca4:
	cmp rbx, 768
	je .L97eb5
	mov r14, qword ptr [rip + menu_job_work_area]
	cmp byte ptr [r14 + rbx + 16], 3
	jne .L97e4f
	lea r12, [r14 + rbx]
	mov rdi, r12
	call get_entity_from_handle
	mov rdi, rax
	call is_ped_table_value_below_five
	test eax, eax
	je .L97e4f
	call has_free_task_slots
	test eax, eax
	je .L97e4f
	mov edi, NATIVE_CLEAR_PED_TASKS_ADVANCED
	mov rsi, r12
	lea rdx, [rip + data_27918c]
	push 7
	pop rcx
	xor r8d, r8d
	call call_native_with_format
	mov rdx, qword ptr [r14 + rbx]
	mov rcx, qword ptr [r14 + rbx + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_COMBAT_ABILITY
	push 3
	pop rsi
	mov r8, qword ptr [rbp - 128]
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [r14 + rbx]
	mov rcx, qword ptr [r14 + rbx + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_COMBAT_ATTRIBUTES
	push 4
	pop rsi
	push 5
	pop r8
	mov r15, qword ptr [rbp - 144]
	mov r9, r15
	call call_native_with_arguments
	mov rdx, qword ptr [r14 + rbx]
	mov rcx, qword ptr [r14 + rbx + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_COMBAT_ATTRIBUTES
	push 4
	pop rsi
	push 46
	pop r8
	mov r9, r15
	call call_native_with_arguments
	mov rax, qword ptr [rip + menu_job_work_area]
	mov cl, byte ptr [rbp - 96]
	mov byte ptr [rax + rbx + 19], cl
	cmp r13b, 42
	je .L97de5
	mov r15, qword ptr [rbp - 160]
	cmp r15d, 41
	je .L97db3
	cmp r15d, 40
	jne .L97e58
	mov rdi, r12
	lea rsi, [rbp - 304]
	call give_ped_position_task
	jmp .L97e45
.L97db3:
	mov rax, qword ptr [r14 + rbx]
	mov edi, NATIVE_TASK_STAND_STILL
	lea rsi, [rbp - 496]
	mov qword ptr [rbp - 496], rax
	mov rax, qword ptr [r14 + rbx + 8]
	mov qword ptr [rbp - 488], rax
	mov qword ptr [rbp - 480], 600000
	push 3
	jmp .L97e38
.L97de5:
	mov rax, qword ptr [r14 + rbx]
	vmovaps xmm0, xmmword ptr [rbp - 304]
	mov edi, NATIVE_TASK_GO_TO_ENTITY
	lea rsi, [rbp - 496]
	mov qword ptr [rbp - 496], rax
	mov rax, qword ptr [r14 + rbx + 8]
	mov qword ptr [rbp - 488], rax
	vmovaps xmmword ptr [rbp - 480], xmm0
	or qword ptr [rbp - 464], -1
	mov qword ptr [rbp - 456], 1069547520
	mov qword ptr [rbp - 448], 1077936128
	push 7
.L97e38:
	pop rdx
	lea rcx, [rbp - 640]
	call call_native_with_result
.L97e45:
	mov rax, qword ptr [rbp - 64]
	inc eax
	mov qword ptr [rbp - 64], rax
.L97e4f:
	add rbx, 24
	jmp .L97ca4
.L97e58:
	cmp dword ptr [rbp - 208], 3
	jne .L97e8a
	call has_free_task_slots
	test eax, eax
	je .L97e45
	mov edi, NATIVE_TASK_COMBAT_PED
	mov rsi, r12
	lea rdx, [rip + data_27d6f0]
	push 8
	pop rcx
	lea r8, [rbp - 336]
	call call_native_with_format
	jmp .L97e45
.L97e8a:
	mov edi, NATIVE_TASK_WANDER_WITH_FLAGS
	mov rsi, r12
	lea rdx, [rip + data_25d6d0]
	push 4
	pop rcx
	xor r8d, r8d
	call call_native_with_format
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
	mov dword ptr [rip + int_2f4834], eax
	jmp .L97e45
.L97eb5:
	cmp dword ptr [rbp - 64], 0
	jne .L98359
	lea rdi, [rip + aSpawnAPetFirst]
	jmp .L984d9
.L97ecb:
	mov r15, qword ptr [rbp - 208]
	xor ebx, ebx
	jmp .L97937
.L97ed9:
	lea rbx, [rip + aRestoreLoadout_1]
	jmp .L984c6
	mov r12, qword ptr [rbp - 96]
	mov rdi, r12
	call get_vehicle_seat_count
	cmp eax, 1
	ja .L985c0
	lea rdi, [rip + aNoOtherSeat]
	jmp .L98c67
	mov esi, dword ptr [rip + menu_options_int_2cb5ec]
	movabs rdi, 2089130321216327203
	jmp .L988dd
	mov rdi, qword ptr [rbp - 96]
	call get_vehicle_seat_count
	mov ebx, eax
	lea rsi, [rbp - 192]
	push 2
	pop rdx
	mov edi, NATIVE_GET_SEAT_PED_IS_USING
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r12, rax
	mov rax, qword ptr [rbp - 64]
	cmp ebx, 16
	mov dword ptr [rbp - 128], ebx
	cmovb eax, ebx
	mov qword ptr [rbp - 64], rax
	cmp r12d, -1
	jl .L9840a
	add r12d, 2
	push 1
	pop r15
.L97f68:
	cmp r15d, dword ptr [rbp - 64]
	jae .L9840a
	mov eax, r12d
	cdq
	idiv dword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 96]
	mov esi, edx
	mov ebx, edx
	call get_vehicle_seat_occupant
	inc r15d
	inc r12d
	cmp eax, 131071
	jne .L97f68
	lea rdi, [rbp - 192]
	vmovaps xmm1, xmmword ptr [rbp - 640]
	xor esi, esi
	add ebx, -1
	lea r14, [rbp - 496]
	vmovaps xmm0, xmmword ptr [rdi]
	setb sil
	movsxd rax, ebx
	vmovaps xmmword ptr [r14 + 16], xmm1
	vmovaps xmmword ptr [r14], xmm0
	mov qword ptr [r14 + 32], rax
	call set_ped_seat_config_flag
	push 5
	pop rdx
	mov edi, NATIVE_SET_PED_INTO_VEHICLE
	mov rsi, r14
	xor ecx, ecx
	call call_native_with_result
	jmp .L98359
	push 16
	pop rdi
	call take_button_press
	test eax, eax
	je .L98675
	lea rdi, [rip + aNoCharacterCha]
	jmp .L984d9
	mov eax, dword ptr [rip + menu_options_int_2f4c04]
	cdq
	idiv r14d
	mov rax, qword ptr [rbp - 96]
	mov r12d, edx
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_411310
	call rax
	xor ebx, ebx
	test rax, rax
	je .L98534
	mov r15, qword ptr [rax + 48]
	test r15, r15
	je .L98534
	mov eax, dword ptr [rax + 36]
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	mov rcx, qword ptr [rbp - 64]
	cmp eax, 16
	cmovl ecx, eax
	mov qword ptr [rbp - 64], rcx
	jmp .L9853f
	lea rdi, [rbp - 256]
	mov esi, 2072013518
	call is_entity_query_true
	test eax, eax
	je .L98830
.L9806f:
	cmp dword ptr [rip + animation_flag_choice], 0
	je .L989b9
	lea rdi, [rip + aAnimationsSetP]
	jmp .L97986
	cmp dword ptr [rip + guard_spawn_state], 0
	je .L98882
	lea rdi, [rip + aACloneIsStillL]
	jmp .L984d9
	lea rbx, [rbp - 192]
	lea rdi, [rbp - 256]
	mov rsi, rbx
	call get_ped_vehicle
	mov rdi, rbx
	call find_first_free_index
	test eax, eax
	js .L988bd
	cmp dword ptr [rip + menu_options_int_2f4c90], 0
	je .L98ad1
	mov eax, dword ptr [rip + menu_options_int_2f4c90]
	xor ecx, ecx
	cmp eax, 1
	sete cl
	lea rax, [rcx + rcx + 1]
	jmp .L98ad4
	mov byte ptr [rip + menu_options_byte_2f4bf8], 0
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 80]
	push 2
	pop rdx
	call possess_ped
	jmp .L98e65
	cmp dword ptr [rip + menu_options_int_2f4c90], 0
	je .L988c9
	mov eax, dword ptr [rip + menu_options_int_2f4c90]
	xor ecx, ecx
	cmp eax, 1
	sete cl
	lea rax, [rcx + rcx + 1]
	jmp .L988cc
	push 66
	pop rdi
	call remove_job_entities_by_mask
	cmp dword ptr [rip + ped_spawn_request_state], 0
	je .L98156
	mov eax, dword ptr [rip + ped_spawn_request_kind]
	cmp eax, 6
	je .L98151
	cmp eax, 1
	jne .L98156
.L98151:
	call cancel_ped_spawn
.L98156:
	mov rax, qword ptr [rip + job_spawn_shared_state]
	cmp dword ptr [rax], 0
	je .L988e4
	xor ecx, ecx
	cmp dword ptr [rax + 4], 0
	setne cl
	jmp .L988e6
	cmp dword ptr [rip + menu_options_int_2f4c90], 0
	je .L9890a
	mov eax, dword ptr [rip + menu_options_int_2f4c90]
	xor ecx, ecx
	cmp eax, 1
	sete cl
	lea rax, [rcx + rcx + 1]
	jmp .L9890d
	mov eax, dword ptr [rip + menu_options_int_2f4ca0]
	cmp eax, 15
	ja .L9865e
	movsxd rax, dword ptr [rip + menu_options_int_2f4ca0]
	jmp .L98660
	push 126
	pop rdi
	call remove_job_entities_by_mask
	cmp dword ptr [rip + ped_spawn_request_state], 0
	je .L981ca
	call cancel_ped_spawn
.L981ca:
	mov rax, qword ptr [rip + job_spawn_shared_state]
	xor ebx, ebx
	lea r14, [rbp - 256]
	mov dword ptr [rax + 8], 1
.L981e1:
	cmp ebx, 4
	je .L98e65
	mov edi, ebx
	mov rsi, r14
	call delete_job_slot_entity
	inc ebx
	jmp .L981e1
	mov eax, dword ptr [rip + menu_options_int_2f4c98]
	xor edx, edx
	lea ecx, [rax + 1]
	mov dword ptr [rip + menu_options_int_2f4c98], ecx
	div r14d
	cmp dword ptr [rip + ped_spawn_request_state], 0
	lea r14, [rip + aAPedIsStillLoa]
	je .L98922
.L98220:
	mov rdi, r14
	jmp .L984d9
	push 32
	pop rdi
	call remove_job_entities_by_mask
	cmp dword ptr [rip + ped_spawn_request_state], 0
	je .L98247
	cmp dword ptr [rip + ped_spawn_request_kind], 5
	jne .L98247
	call cancel_ped_spawn
.L98247:
	mov rax, qword ptr [rip + job_spawn_shared_state]
	cmp dword ptr [rax], 0
	je .L989a1
	xor ecx, ecx
	cmp dword ptr [rax + 4], 0
	sete cl
	jmp .L989a3
	xor ebx, ebx
	lea r14, [rip + job_slot_entity_handles]
.L9826e:
	cmp rbx, 768
	je .L983aa
	mov rdi, qword ptr [rip + menu_job_work_area]
	cmp byte ptr [rdi + rbx + 16], 5
	jne .L982b5
	add rdi, rbx
	call get_entity_from_handle
	mov rdi, rax
	call is_ped_table_value_below_five
	test eax, eax
	je .L982b5
	mov rdi, r14
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	jne .L98af4
.L982b5:
	add rbx, 24
	jmp .L9826e
.L982bb:
	mov eax, dword ptr [rip + menu_options_int_2cb5dc]
	mov r14d, r15d
	cmp eax, 100
	jg .L982d0
	mov r14d, dword ptr [rip + menu_options_int_2cb5dc]
.L982d0:
	vmovaps xmm0, xmmword ptr [rbp - 192]
	mov eax, r14d
	imul eax, ecx
	cdq
	vmovaps xmmword ptr [rbp - 496], xmm0
	idiv r15d
	vxorps xmm0, xmm0, xmm0
	mov r15, r12
	cdqe
	mov qword ptr [rbp - 480], rax
	vmovups ymmword ptr [rbp - 472], ymm0
	test ecx, ecx
	jle .L98355
	xor ebx, ebx
	lea rsi, [rbp - 192]
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_HEALTH_STATE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_int
	cmp eax, 4
	jg .L98355
	lea rdi, [rbp - 192]
	call refill_ped_model_stats
	push 1
	pop rbx
	cmp r14d, 99
	jg .L98355
	lea rsi, [rbp - 496]
	push 7
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEALTH
	call call_native_no_result_buffer
.L98355:
	test ebx, ebx
	je .L98369
.L98359:
	push 3
	pop rdi
	vzeroupper
	call play_ui_sound
	jmp .L98e65
.L98369:
	cmp r13b, 8
	je .L98393
	cmp r15d, 9
	jne .L9839f
	cmp dword ptr [rip + menu_options_int_2f4978], 0
	lea rax, [rip + aPsychokinesisI]
	lea rbx, [rip + aTheLastThrowIs]
	cmove rbx, rax
	jmp .L972a9
.L98393:
	lea rbx, [rip + aPlayerIsDead]
	jmp .L972a9
.L9839f:
	xor r14d, r14d
.L983a2:
	mov rdi, r14
	jmp .L98e5d
.L983aa:
	push 32
	pop rdi
	call remove_job_entities_by_mask
	cmp dword ptr [rip + ped_spawn_request_state], 0
	lea rbx, [rip + aAPedIsStillLoa]
	jne .L984d6
	vmovss xmm0, dword ptr [rip + int_23fe10]
	movabs rdi, -7579885362918189843
	lea rdx, [rbp - 256]
	lea rcx, [rbp - 80]
	vxorps xmm1, xmm1, xmm1
	xor esi, esi
	call spawn_item_ahead_on_ground
	test eax, eax
	je .L98e36
	movabs rdi, 5499580397290095684
	push 1
	pop rsi
	push 5
	jmp .L98ae7
.L9840a:
	lea rdi, [rip + aNoFreeSeat]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
.L9841e:
	mov eax, dword ptr [rip + menu_options_int_2f4c0c]
	and eax, 3
	cmp rax, 1
	sbb r14d, 0
	cmp r13b, 21
	je .L98512
	mov rcx, qword ptr [rbp - 208]
	mov r12, qword ptr [rbp - 96]
	cmp ecx, 17
	je .L984e6
	cmp ecx, 13
	jne .L98c7a
	push 1
	pop rcx
	test eax, eax
	push 12
	pop r13
	lea rdx, [rip + menu_options_data_244e00]
	cmove r13, rcx
	xor r15d, r15d
	lea r12, [rbp - 640]
	mov rbx, qword ptr [rdx + 8*rax]
.L98478:
	cmp r13, r15
	je .L98e65
	mov rdi, rbx
	mov rsi, r12
	mov edx, r14d
	mov rcx, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	inc r15
	jmp .L98478
.L9849d:
	mov rbx, qword ptr [rip + weapon_shared_state]
	lea rsi, [rbp - 640]
	lea rdi, [rbx + 56]
	push 16
	pop rdx
	call memcpy
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbx + 80], rax
	lea rbx, [rip + aSaveLoadoutNoW]
.L984c6:
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
.L984d6:
	mov rdi, rbx
.L984d9:
	call translate_text
	mov rdi, rax
	jmp .L98e5d
.L984e6:
	lea rbx, [rbp - 640]
	mov rdi, rbx
	call sync_player_vehicle_scale_state
	push 2
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_FIXED
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .L98e65
.L98512:
	mov r12, qword ptr [rbp - 96]
	mov r14, qword ptr [r12 + 32]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L989cc
	mov rbx, qword ptr [r14 + 96]
	jmp .L989ce
.L98534:
	xor r15d, r15d
	mov qword ptr [rbp - 64], 0
.L9853f:
	cmp r12d, 1
	mov eax, 0
	mov ecx, r12d
	adc eax, 4
	xor r12d, r12d
	cmp ecx, 1
	mov dword ptr [rbp - 128], eax
	movsxd rax, ecx
	sete r12b
	mov qword ptr [rbp - 144], rax
.L98565:
	cmp rbx, qword ptr [rbp - 64]
	je .L9841e
	imul rax, rbx, 192
	mov ecx, dword ptr [r15 + rax + 96]
	cmp dword ptr [rip + menu_options_int_2f4c08], 0
	je .L98594
	mov eax, dword ptr [rip + menu_options_int_2f4c08]
	inc rbx
	cmp rbx, rax
	jne .L98565
	jmp .L98597
.L98594:
	inc rbx
.L98597:
	mov rax, qword ptr [rbp - 144]
	lea rdx, [rip + menu_options_data_27d360]
	lea rsi, [rbp - 640]
	mov r8, r12
	xor r9d, r9d
	mov rdi, qword ptr [rdx + 8*rax]
	mov edx, dword ptr [rbp - 128]
	call call_native_int
	jmp .L98565
.L985c0:
	mov rdi, r12
	call is_entity_excluded_from_effects
	test eax, eax
	je .L98bb0
	call has_free_task_slots
	test eax, eax
	je .L98c60
	lea r14, [rbp - 192]
	push 2
	pop rdx
	mov edi, NATIVE_GET_SEAT_PED_IS_USING
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovaps xmm0, xmmword ptr [r14]
	vmovaps xmm1, xmmword ptr [rbp - 640]
	mov eax, eax
	mov ecx, 4294967295
	xor edx, edx
	xor esi, esi
	lea r15, [rbp - 496]
	mov rdi, r14
	cmp rax, rcx
	setne dl
	sete sil
	neg rdx
	vmovaps xmmword ptr [r15 + 16], xmm1
	vmovaps xmmword ptr [r15], xmm0
	mov qword ptr [r15 + 32], rdx
	call set_ped_seat_config_flag
	push 5
	pop rdx
	mov edi, GAME_6D425B0
	mov rsi, r15
	xor ecx, ecx
	call call_native_with_result
	push 3
	pop rdi
	call play_ui_sound
	jmp .L98c74
.L9865e:
	xor eax, eax
.L98660:
	lea rcx, [rip + menu_options_data_27d670]
	mov rdi, qword ptr [rcx + 8*rax]
	push 1
	pop rsi
	push 3
	jmp .L98ae7
.L98675:
	lea rdi, [rbp - 256]
	call get_entity_from_handle
	mov edi, GAME_E0ECE80
	mov rbx, rax
	call read_game_global_pointer
	vxorps xmm0, xmm0, xmm0
	xor r14d, r14d
	mov r15d, 0
	vmovaps xmmword ptr [rbp - 304], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 480], ymm0
	vmovups ymmword ptr [rbp - 496], ymm0
	vmovups ymmword ptr [rbp - 640], ymm0
	test rax, rax
	je .L986d4
	mov eax, dword ptr [rax + 12]
	mov r15d, 4096
	cmp eax, r15d
	cmovb r15d, eax
.L986d4:
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rbp - 76]
	vmovss xmm1, dword ptr [rip + int_24076c]
	mov qword ptr [rbp - 64], 0
	vmovss dword ptr [rbp - 144], xmm0
	vmovss dword ptr [rbp - 96], xmm2
	vmovss dword ptr [rbp - 128], xmm1
.L98700:
	cmp r15d, r14d
	je .L987d5
	mov edi, r14d
	vzeroupper
	call get_ped_by_pool_index
	mov r13, rax
	test rax, rax
	je .L98722
	mov r12, qword ptr [r13 + 32]
	jmp .L98725
.L98722:
	xor r12d, r12d
.L98725:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L98763
	cmp r13, rbx
	je .L98763
	cmp byte ptr [r13 + 48], 3
	jne .L98763
	cmp dword ptr [r12 + 612], 4138141302
	je .L98763
	mov rdi, r13
	call is_ped_table_value_below_five
	test eax, eax
	je .L98763
	mov rdi, r13
	call is_entity_type_state_three
	test eax, eax
	je .L98768
.L98763:
	inc r14d
	jmp .L98700
.L98768:
	mov rdi, r13
	call can_take_over_ped
	test eax, eax
	je .L98763
	mov rdi, r13
	call is_tracked_menu_entity
	test eax, eax
	jne .L98763
	mov rdi, r13
	lea rsi, [rbp - 336]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 332]
	vmovss xmm0, dword ptr [rbp - 336]
	mov rax, qword ptr [rbp - 64]
	vsubss xmm1, xmm1, dword ptr [rbp - 96]
	vsubss xmm0, xmm0, dword ptr [rbp - 144]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 128]
	vucomiss xmm0, xmm1
	vminss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 128], xmm0
	cmova rax, r13
	mov qword ptr [rbp - 64], rax
	jmp .L98763
.L987d5:
	mov rdi, qword ptr [rbp - 64]
	test rdi, rdi
	je .L98c2b
	lea rbx, [rbp - 304]
	mov rsi, rbx
	vzeroupper
	call get_entity_script_handle
	vmovaps xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 496]
	vmovups xmmword ptr [rsi + 8], xmm0
	push 6
	pop rdx
	lea rbx, [rbp - 640]
	mov edi, NATIVE_CHANGE_PLAYER_TO_PED
	mov rcx, rbx
	call call_native_with_result
	test byte ptr [rbx], 1
	jne .L98deb
	lea rdi, [rip + aTheGameRefused_4]
	jmp .L984d9
.L98830:
	mov eax, dword ptr [rip + menu_option_started_at]
	test eax, eax
	je .L98ab6
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov eax, 180
	push 90
	pop rdx
	cmove eax, edx
	cmp ecx, eax
	jae .L98ab6
	and dword ptr [rip + menu_option_started_at], 0
	mov edi, 2072013518
	xor esi, esi
	call get_ammo_to_add
	push 100
	pop rdi
	mov esi, eax
	call give_weapon_by_index
	jmp .L9806f
.L98882:
	mov eax, dword ptr [rip + menu_options_int_2f4c94]
	cmp eax, 1
	jne .L98bbc
	mov ebx, dword ptr [rip + bodyguard_formation_choice]
	mov dword ptr [rip + bodyguard_formation_choice], 0
	lea rdi, [rbp - 256]
	push 1
	pop rdx
	mov esi, edx
	call start_protection_detail_spawn
	mov dword ptr [rip + bodyguard_formation_choice], ebx
	jmp .L98e65
.L988bd:
	lea rdi, [rip + aSitInAVehicleW]
	jmp .L97986
.L988c9:
	push 5
	pop rax
.L988cc:
	lea rcx, [rip + data_279d70]
	mov rdi, qword ptr [rcx + 8*rax]
	mov esi, dword ptr [rip + menu_options_int_2cb5ec]
.L988dd:
	push 1
	jmp .L98ae7
.L988e4:
	xor ecx, ecx
.L988e6:
	push 1
	pop rbx
	or dword ptr [rax + 8], ecx
	lea r14, [rbp - 256]
.L988f3:
	cmp ebx, 4
	je .L98e65
	mov edi, ebx
	mov rsi, r14
	call delete_job_slot_entity
	inc ebx
	jmp .L988f3
.L9890a:
	push 5
	pop rax
.L9890d:
	lea rcx, [rip + data_279d70]
	mov rdi, qword ptr [rcx + 8*rax]
	push 1
	pop rsi
	push 2
	jmp .L98ae7
.L98922:
	mov ebx, edx
	movabs rax, -7579885362918189843
	movabs rdi, 8242143579227255310
	vxorps xmm1, xmm1, xmm1
	inc ebx
	cmp dword ptr [rip + menu_options_int_2f4c9c], 0
	cmove rdi, rax
	cmp dword ptr [rip + menu_options_int_2f4c9c], 0
	je .L9895a
	vmovss xmm1, dword ptr [rip + int_2403cc]
.L9895a:
	vmovss xmm0, dword ptr [rip + int_240264]
	lea rdx, [rbp - 256]
	lea rcx, [rbp - 80]
	mov esi, ebx
	call spawn_item_ahead_on_ground
	test eax, eax
	je .L98c37
	cmp dword ptr [rip + menu_options_int_2f4c90], 0
	je .L9f6f3
	mov eax, dword ptr [rip + menu_options_int_2f4c90]
	xor ecx, ecx
	cmp eax, 1
	sete cl
	lea rax, [rcx + rcx + 1]
	jmp .L9f6f6
.L989a1:
	xor ecx, ecx
.L989a3:
	or dword ptr [rax + 8], ecx
	lea rsi, [rbp - 256]
	xor edi, edi
	call delete_job_slot_entity
	jmp .L98e65
.L989b9:
	mov edi, 2850069370
	xor esi, esi
	xor edx, edx
	call start_animation_with_options
	jmp .L98e65
.L989cc:
	xor ebx, ebx
.L989ce:
	lea rax, [rip + data_2668f0]
	xor r14d, r14d
.L989d8:
	cmp r14, 327
	je .L989ef
	cmp qword ptr [rax], rbx
	je .L989f7
	inc r14
	add rax, 16
	jmp .L989d8
.L989ef:
	mov r15d, 327
	jmp .L989fa
.L989f7:
	mov r15d, r14d
.L989fa:
	test rbx, rbx
	je .L98a9d
	mov al, byte ptr [r12 + 250]
	add al, -15
	cmp al, -4
	ja .L98a9d
	lea eax, [r15 - 327]
	cmp eax, -9
	jae .L98a9d
	cmp dword ptr [rip + int_2ececc], 0
	je .L98a81
	lea rdi, [rip + current_vehicle_handle]
	call get_entity_from_handle
	test rax, rax
	je .L98a81
	lea rdi, [rip + aVehicleMenuDel]
	call translate_text
	cmp byte ptr [rip + menu_options_byte_2f4c24], 1
	jne .L9f722
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + menu_options_int_2f4c20]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov edx, 180
	push 90
	pop rsi
	cmove edx, esi
	cmp ecx, edx
	jae .L9f722
	mov byte ptr [rip + menu_options_byte_2f4c24], 0
.L98a81:
	cmp r14, 327
	jne .L9f70e
	lea rax, [rip + forced_weapon_hash]
	mov qword ptr [rax], rbx
	jmp .L9f715
.L98a9d:
	lea rdi, [rip + aCannotCloneThi]
	call translate_text
.L98aa9:
	mov rdi, rax
	call set_game_text_translated
	jmp .L98c7a
.L98ab6:
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rdi, [rip + aTennisAddsARac]
	or eax, 1
	mov dword ptr [rip + menu_option_started_at], eax
	jmp .L97986
.L98ad1:
	push 5
	pop rax
.L98ad4:
	lea rcx, [rip + data_279d70]
	mov rdi, qword ptr [rcx + 8*rax]
	mov esi, dword ptr [rip + menu_options_int_2cb5ec]
	push 4
.L98ae7:
	pop rdx
	xor ecx, ecx
.L98aea:
	call request_ped_spawn
	jmp .L98e65
.L98af4:
	lea r14, [rbp - 192]
	lea rdi, [rbp - 256]
	mov rsi, r14
	call get_ped_vehicle
	mov rdi, r14
	call get_entity_from_handle
	lea rdi, [rip + job_slot_entity_handles]
	mov r14, rax
	call get_entity_from_handle
	cmp r14, rax
	je .L98b4d
	lea rdi, [rip + job_slot_entity_handles]
	call get_entity_from_handle
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 76]
	lea rdi, [rbp - 256]
	mov rsi, rax
	xor edx, edx
	call warp_player_into_seat
.L98b4d:
	add rbx, qword ptr [rip + menu_job_work_area]
	lea rsi, [rip + job_slot_entity_handles]
	lea rdx, [rbp - 80]
	mov rdi, rbx
	call task_ped_to_aimed_point
	jmp .L98e65
.L98b6c:
	mov rdi, rbx
	call is_ped_table_value_below_five
	test eax, eax
	je .L97383
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + menu_options_int_2f4858]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov ecx, 900
	mov edx, 1800
	cmove edx, ecx
	cmp eax, edx
	ja .L97383
	push 2
	pop rax
	mov qword ptr [rbp - 128], rax
	jmp .L97c79
.L98bb0:
	lea rdi, [rip + aMissionCarNotT]
	jmp .L98c67
.L98bbc:
	xor r14d, r14d
	lea rbx, [rip + protection_detail_members]
	xor r15d, r15d
.L98bc9:
	cmp r15, 8
	je .L98bf0
	mov rdi, rbx
	call get_entity_from_handle
	xor ecx, ecx
	test rax, rax
	sete cl
	add rbx, 16
	shlx eax, ecx, r15d
	inc r15
	or r14d, eax
	jmp .L98bc9
.L98bf0:
	lea rdi, [rbp - 256]
	xor ebx, ebx
	push 1
	pop rdx
	xor esi, esi
	call start_protection_detail_spawn
	mov eax, dword ptr [rip + menu_options_int_2f4c94]
	mov ecx, dword ptr [rip + guard_spawn_state]
	inc r14d
	test ecx, ecx
	cmove r14d, ecx
	cmp eax, 2
	cmovne r14d, ebx
	mov dword ptr [rip + menu_options_int_2f4bec], r14d
	jmp .L98e65
.L98c2b:
	lea rdi, [rip + aNoAnimalWithin]
	jmp .L97986
.L98c37:
	cmp dword ptr [rip + ped_spawn_request_state], 0
	jne .L98220
	mov rax, qword ptr [rip + job_spawn_shared_state]
	cmp dword ptr [rax], 0
	je .L98e5b
	lea r14, [rip + aAVehicleIsStil]
	jmp .L98220
.L98c60:
	lea rdi, [rip + aBusyTryAgain_0]
.L98c67:
	call translate_text
	mov rdi, rax
	call set_game_text_translated
.L98c74:
	mov eax, dword ptr [rip + menu_options_int_2f4c0c]
.L98c7a:
	cmp dword ptr [rbp - 160], 22
	jne .L98e65
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 496]
	xor edi, edi
	vmovups ymmword ptr [rbp - 304], ymm0
	vzeroupper
	call get_current_or_last_vehicle
	test eax, eax
	je .L98cd4
	mov rax, qword ptr [rbp - 496]
	cmp rax, qword ptr [rbp - 640]
	jne .L98cd4
	mov rax, qword ptr [rbp - 488]
	cmp rax, qword ptr [rbp - 632]
	jne .L98cd4
	lea rdi, [rip + aGetOutOfItFirs]
	jmp .L97986
.L98cd4:
	mov rdi, r12
	call get_vehicle_kind
	lea rdi, [rip + aCarsBikesAndBo]
	cmp eax, 4
	ja .L97986
	push 22
	pop rcx
	bt ecx, eax
	jae .L97986
	mov rdi, r12
	xor esi, esi
	call get_vehicle_seat_occupant
	cmp eax, 131071
	jne .L98dba
	mov rdi, r12
	call is_entity_excluded_from_effects
	test eax, eax
	je .L98dc6
	vmovaps xmm1, xmmword ptr [rbp - 640]
	vmovaps xmm0, xmmword ptr [rip + menu_options_block_241050]
	lea rsi, [rbp - 336]
	movabs rbx, 5499580397290095684
	vmovups xmmword ptr [rip + weapon_effect_target], xmm1
	and qword ptr [rip + menu_options_long_2f4aec], 0
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_REQUEST_MODEL
	xor ecx, ecx
	call call_native_with_result
	mov eax, GAME_CODE_2EC0430
	mov rdi, rbx
	xor esi, esi
	call rax
	mov qword ptr [rip + weapon_effect_model_request], rax
	mov dword ptr [rip + menu_options_int_2f4b28], edx
	test eax, eax
	je .L98dd2
	vmovups ymm0, ymmword ptr [rbp - 304]
	lea rdi, [rip + weapon_effect_model_request]
	lea rdx, [rip + menu_options_data_2f4c10]
	mov eax, GAME_CODE_1D07E80
	xor esi, esi
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call rax
	mov dword ptr [rip + is_weapon_effect_object_on], 1
	jmp .L98359
.L98dba:
	lea rdi, [rip + aSomeoneIsDrivi]
	jmp .L97986
.L98dc6:
	lea rdi, [rip + aMissionCarNotT]
	jmp .L97986
.L98dd2:
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	mov rsi, rbx
	call call_native_one_argument
	lea rdi, [rip + aNoOutfitForThe]
	jmp .L984d9
.L98deb:
	mov rax, qword ptr [rip + data_2eeaa8]
	or rax, qword ptr [rip + possess_target_ped]
	jne .L98e0b
	vmovaps xmm0, xmmword ptr [rbp - 256]
	vmovaps xmmword ptr [rip + possess_target_ped], xmm0
.L98e0b:
	vmovaps xmm0, xmmword ptr [rbp - 304]
	mov byte ptr [rip + menu_options_byte_2f4bf8], 1
	vmovaps xmmword ptr [rip + possess_original_ped], xmm0
	push 3
	pop rdi
	call play_ui_sound
	lea rdi, [rip + aReturnToYourBo]
	jmp .L97986
.L98e36:
	cmp dword ptr [rip + ped_spawn_request_state], 0
	jne .L984d6
	mov rax, qword ptr [rip + job_spawn_shared_state]
	cmp dword ptr [rax], 0
	je .L98e5b
	lea rbx, [rip + aAVehicleIsStil]
	jmp .L984d6
.L98e5b:
	xor edi, edi
.L98e5d:
	vzeroupper
	call show_refusal_message
.L98e65:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + int_2f4860]
	cmp eax, 10
	ja .L98f28
	mov eax, dword ptr [rip + menu_frame_counter]
	push 5
	pop rcx
	xor edx, edx
	div ecx
	test edx, edx
	jne .L98f28
	vmovaps xmm0, xmmword ptr [rip + menu_options_block_2253b0]
	lea rsi, [rbp - 640]
	lea rbx, [rbp - 496]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + menu_cleared_entity], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_PLAYER_IS_FREE_AIMING_AT
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	test byte ptr [rbx], 1
	je .L98f28
	lea rdi, [rip + menu_cleared_entity]
	call get_entity_from_handle
	test rax, rax
	je .L98f28
	mov rcx, qword ptr [rip + menu_cleared_entity]
	mov rdx, qword ptr [rip + menu_options_data_2f4cc8]
	mov qword ptr [rip + long_2f4838], rcx
	mov qword ptr [rip + long_2f4840], rdx
	mov esi, dword ptr [rip + menu_frame_counter]
	cmp byte ptr [rax + 48], 3
	jne .L98f28
	mov qword ptr [rip + long_2f4848], rcx
	mov qword ptr [rip + long_2f4850], rdx
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + menu_options_int_2f4858], eax
.L98f28:
	test dword ptr [rip + game_blocking_state_flags], 5
	je .L98f3e
	xor edi, edi
	vzeroupper
	call update_wound_healing
.L98f3e:
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 224]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L9b049
	mov eax, dword ptr [rip + menu_frame_counter]
	xor ebx, ebx
	xor edx, edx
	push 30
	pop rcx
	div ecx
	xor r14d, r14d
	lea rsi, [rbp - 80]
	mov r13d, edx
	test edx, edx
	sete byte ptr [rbp - 96]
	push 3
	pop rdx
	mov edi, NATIVE_GET_VEHICLE_PED_IS_USING
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test rax, rax
	mov qword ptr [rbp - 208], rax
	sete byte ptr [rbp - 112]
	cmp byte ptr [rip + menu_options_byte_2f4cd0], 1
	jne .L9908e
	cmp dword ptr [rip + is_ped_option_applied], 0
	je .L98fc9
	lea rsi, [rip + menu_last_ped]
	lea rdi, [rbp - 80]
	call are_handles_equal
	test eax, eax
	jne .L9906f
.L98fc9:
	lea rdi, [rip + menu_last_ped]
	call get_entity_from_handle
	test rax, rax
	je .L99066
	lea rsi, [rip + menu_last_ped]
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_ON_FIRE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rbx, rax
	test r13d, r13d
	je .L99009
	mov eax, ebx
	and eax, 1
	jne .L9906f
.L99009:
	lea rsi, [rip + menu_last_ped]
	push 4
	pop rdx
	mov edi, NATIVE_STOP_ENTITY_FIRE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test bl, 1
	jne .L9906f
	lea rsi, [rip + menu_last_ped]
	lea rdi, [rbp - 80]
	call are_handles_equal
	test eax, eax
	jne .L99066
	lea rdi, [rip + menu_previous_ped]
	lea rsi, [rip + menu_last_ped]
	call are_handles_equal
	test eax, eax
	jne .L99066
	lea rdi, [rip + menu_last_ped]
	push 8
	pop rsi
	xor edx, edx
	call set_ped_damage_multiplier
.L99066:
	mov byte ptr [rip + menu_options_byte_2f4cd0], 0
	jmp .L9908c
.L9906f:
	cmp byte ptr [rip + menu_options_byte_2f4cd0], 1
	jne .L9908c
	lea rsi, [rip + menu_last_ped]
	lea rdi, [rbp - 80]
	call are_handles_equal
	mov ebx, eax
	jmp .L9908e
.L9908c:
	xor ebx, ebx
.L9908e:
	cmp dword ptr [rip + is_ped_option_applied], 0
	lea rsi, [rip + menu_previous_ped]
	lea rdi, [rbp - 80]
	mov qword ptr [rbp - 128], rbx
	setne al
	or al, bl
	movzx r15d, al
	call are_handles_equal
	test eax, eax
	jne .L99127
	xor ebx, ebx
	lea r14, [rip + menu_previous_ped]
	lea r12, [rip + menu_last_ped]
.L990c6:
	cmp ebx, 18
	je .L99110
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .L99110
	mov eax, dword ptr [rip + menu_options_int_2f4d00]
	bt eax, ebx
	jae .L9910c
	cmp ebx, 8
	jne .L99100
	test byte ptr [rip + menu_options_byte_2f4cd0], 1
	je .L99100
	mov rdi, r14
	mov rsi, r12
	call are_handles_equal
	test eax, eax
	jne .L9910c
.L99100:
	mov rdi, r14
	mov esi, ebx
	xor edx, edx
	call set_ped_damage_multiplier
.L9910c:
	inc ebx
	jmp .L990c6
.L99110:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	and dword ptr [rip + menu_options_int_2f4d00], 0
	xor r14d, r14d
	vmovaps xmmword ptr [rip + menu_previous_ped], xmm0
.L99127:
	and r15d, 1
	mov dword ptr [rbp - 64], r13d
	test r13d, r13d
	je .L99152
	cmp dword ptr [rip + is_invisibility_enabled], 0
	je .L99157
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 15
	pop rcx
	div ecx
	test edx, edx
	sete r12b
	jmp .L9915a
.L99152:
	mov r12b, 1
	jmp .L9915a
.L99157:
	xor r12d, r12d
.L9915a:
	push -1
	pop rax
	mov cl, byte ptr [rbp - 96]
	shl r15d, 8
	xor ebx, ebx
	mov dword ptr [rbp - 144], eax
	mov r14b, cl
	mov dword ptr [rbp - 96], r14d
	push 1
	pop r13
	lea r14, [rbp - 80]
.L9917b:
	cmp ebx, 18
	je .L991b5
	shlx eax, r13d, ebx
	and eax, dword ptr [rip + menu_options_int_2f4d00]
	shrx edx, r15d, ebx
	and edx, 1
	jne .L991a7
	test eax, eax
	je .L991a3
.L99199:
	mov rdi, r14
	mov esi, ebx
	call set_ped_damage_multiplier
.L991a3:
	inc ebx
	jmp .L9917b
.L991a7:
	test eax, eax
	sete al
	or al, r12b
	test al, 1
	jne .L99199
	jmp .L991a3
.L991b5:
	mov dword ptr [rip + menu_options_int_2f4d00], r15d
	lea rbx, [rbp - 80]
	lea rsi, [rip + menu_options_data_2f4d08]
	lea rcx, [rip + set_ped_config_flag_option]
	mov edi, dword ptr [rip + menu_options_int_2f4940]
	mov r15d, dword ptr [rbp - 96]
	mov rdx, rbx
	mov r8d, r15d
	call apply_toggle_to_ped
	mov edi, dword ptr [rip + menu_options_int_2f496c]
	lea rsi, [rip + menu_options_data_2f4d20]
	lea rcx, [rip + set_ped_float_option]
	push 1
	pop r8
	mov rdx, rbx
	call apply_toggle_to_ped
	mov edi, dword ptr [rip + menu_options_int_2f4968]
	lea rsi, [rip + menu_options_data_2f4d38]
	lea rcx, [rip + set_ped_bool_option]
	mov rdx, rbx
	mov r8d, r15d
	call apply_toggle_to_ped
	mov eax, dword ptr [rip + is_ped_animation_speed_enabled]
	mov r14b, byte ptr [rbp - 112]
	lea rsi, [rip + menu_options_data_2f4d50]
	lea rcx, [rip + set_ped_animation_speed_flag]
	mov rdx, rbx
	mov r8d, r15d
	cmp eax, 1
	sete al
	and al, r14b
	movzx edi, al
	call apply_toggle_to_ped
	mov eax, dword ptr [rip + is_ped_animation_speed_enabled]
	lea rsi, [rip + menu_options_data_2f4d68]
	lea rcx, [rip + set_ped_state_toggle]
	mov rdx, rbx
	mov r8d, r15d
	cmp eax, 2
	sete al
	and al, r14b
	movzx edi, al
	call apply_toggle_to_ped
	mov edi, dword ptr [rip + menu_options_int_2f4950]
	lea rsi, [rip + menu_options_data_2f4d80]
	lea rcx, [rip + set_ped_limit_value]
	mov rdx, rbx
	mov r8d, r15d
	call apply_toggle_to_ped
	mov rax, qword ptr [rip + menu_options_data_2f4a58]
	or rax, qword ptr [rip + scenario_restore_ped]
	je .L992f2
	cmp dword ptr [rip + is_dive_move_active], 0
	jne .L992f2
	cmp dword ptr [rip + int_2eeddc], 0
	jne .L992f2
	lea rdi, [rip + scenario_restore_ped]
	call get_entity_from_handle
	test rax, rax
	je .L992e6
	cmp dword ptr [rip + is_scenario_on_ped_active], 0
	jne .L992e6
	lea rdi, [rip + scenario_restore_ped]
	push 1
	pop rsi
	call set_ped_collision_state
.L992e6:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + scenario_restore_ped], xmm0
.L992f2:
	cmp dword ptr [rip + int_2f4944], 0
	mov eax, dword ptr [rip + int_2f1ed0]
	sete cl
	test eax, eax
	setne dl
	or dl, cl
	je .L99387
	test eax, eax
	je .L99447
	cmp dword ptr [rip + int_2f4944], 0
	je .L993cb
	lea rsi, [rip + scenario_last_checked_ped]
	lea rdi, [rbp - 80]
	call are_handles_equal
	test eax, eax
	je .L993cb
.L99338:
	cmp dword ptr [rip + int_2f4944], 0
	je .L99447
	cmp dword ptr [rip + is_dive_move_active], 0
	jne .L99447
	call get_zero_value
	cmp eax, dword ptr [rip + menu_options_int_2f1ed4]
	jne .L99447
	mov eax, dword ptr [rip + scenario_still_frame_count]
	inc eax
	mov dword ptr [rip + scenario_still_frame_count], eax
	cmp eax, 30
	jb .L99447
	and dword ptr [rip + scenario_still_frame_count], 0
	lea rsi, [rbp - 80]
	jmp .L993b3
.L99387:
	mov dword ptr [rip + int_2f1ed0], 1
	and dword ptr [rip + scenario_still_frame_count], 0
	call get_zero_value
	lea rsi, [rbp - 80]
	mov dword ptr [rip + menu_options_int_2f1ed4], eax
	vmovaps xmm0, xmmword ptr [rsi]
	vmovups xmmword ptr [rip + scenario_last_checked_ped], xmm0
.L993b3:
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .L99447
.L993cb:
	lea rdi, [rip + scenario_last_checked_ped]
	call get_entity_from_handle
	test rax, rax
	je .L99413
	call get_zero_value
	cmp eax, dword ptr [rip + menu_options_int_2f1ed4]
	je .L99413
	mov eax, dword ptr [rip + scenario_still_frame_count]
	mov ecx, 300
	mov edx, 600
	inc eax
	mov dword ptr [rip + scenario_still_frame_count], eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	cmove edx, ecx
	cmp eax, edx
	jbe .L9a582
.L99413:
	lea rdi, [rip + scenario_last_checked_ped]
	call get_entity_from_handle
	test rax, rax
	je .L99440
	lea rsi, [rip + scenario_last_checked_ped]
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L99440:
	and dword ptr [rip + int_2f1ed0], 0
.L99447:
	cmp dword ptr [rip + is_time_rewind_blocked], 0
	mov bl, byte ptr [rbp - 112]
	jne .L99460
	cmp dword ptr [rip + int_2f4954], 0
	setne bl
	and bl, byte ptr [rbp - 112]
.L99460:
	xor edx, edx
	cmp dword ptr [rip + is_menu_open], 0
	mov r15d, 0
	jne .L99485
	xor edx, edx
	cmp dword ptr [rip + is_spooner_camera_active], 0
	jne .L99485
	mov r15d, dword ptr [rip + pressed_pad_buttons]
	mov dl, 1
.L99485:
	mov r14d, r15d
	mov r13d, dword ptr [rip + is_scenario_on_ped_active]
	mov eax, ebx
	shl r14d, 21
	sar r14d, 31
	bt r15d, 11
	adc r14d, 0
	and al, dl
	cmp al, 1
	jne .L994be
	test r13d, r13d
	mov eax, 2048
	mov ecx, 3074
	cmove ecx, eax
	or dword ptr [rip + weapon_effect_flags], ecx
.L994be:
	mov r12d, dword ptr [rip + is_dive_move_active]
	test r13d, r13d
	je .L99502
	test r12d, r12d
	sete al
	and al, bl
	cmp al, 1
	jne .L9955d
	lea rsi, [rip + scenario_ped]
	lea rdi, [rbp - 80]
	mov dword ptr [rbp - 96], r14d
	mov r14d, r15d
	mov r15d, edx
	call are_handles_equal
	mov edx, r15d
	mov r15d, r14d
	mov r14d, dword ptr [rbp - 96]
	test eax, eax
	je .L9955d
.L99502:
	test r12d, r12d
	sete al
	and bl, al
	cmp bl, 1
	push 2
	pop r12
	jne .L99566
	test r13d, r13d
	sete al
	test r14d, r14d
	setle cl
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L99566
	and al, cl
	jne .L99566
	mov dword ptr [rbp - 96], edx
	test r13d, r13d
	je .L9a4f3
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	test edx, edx
	jne .L9a5f9
	lea rdi, [rbp - 80]
	xor esi, esi
	call set_ped_scenario_freeze
	jmp .L9a5f9
.L9955d:
	call end_scenario_on_ped
	push 2
	pop r12
.L99566:
	cmp qword ptr [rbp - 208], 0
	mov r14d, dword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 128]
	jne .L99863
	cmp dword ptr [rip + is_scenario_on_ped_active], 0
	jne .L99863
	cmp dword ptr [rip + ped_limit_option_count], 0
	jg .L9959f
	cmp dword ptr [rip + menu_options_int_2f4950], 0
	je .L99863
.L9959f:
	lea rsi, [rbp - 80]
	push 2
	pop rdx
	mov edi, GAME_6C393B0
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L99863
	cmp dword ptr [rip + ped_limit_option_count], 0
	jle .L997a7
	vmovaps xmm0, xmmword ptr [rbp - 80]
	lea rsi, [rbp - 192]
	lea rbx, [rbp - 640]
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	vmovsd xmm1, qword ptr [rbx]
	vmovss xmm2, dword ptr [rbx + 8]
	vmovshdup xmm3, xmm1
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmulss xmm0, xmm3, xmm3
	mov ecx, dword ptr [rip + ped_limit_option_count]
	mov eax, dword ptr [rip + is_frame_rate_high]
	vfmadd231ss xmm0, xmm1, xmm1
	vmovss xmm1, dword ptr [rip + int_240138]
	vfmadd231ss xmm0, xmm2, xmm2
	vsqrtss xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	ja .L997a7
	vcvtsi2ss xmm1, xmm15, ecx
	xor ecx, ecx
	test eax, eax
	lea rax, [rip + data_2438b8]
	vmovaps xmmword ptr [rbp - 384], xmm3
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 96], xmm2
	lea rsi, [rbp - 192]
	sete cl
	mov qword ptr [rsi + 16], 1
	vmulss xmm1, xmm1, dword ptr [rax + 4*rcx]
	vmulss xmm2, xmm0, xmm1
	vdivss xmm0, xmm3, xmm0
	vcmpltss xmm2, xmm3, xmm2
	vblendvps xmm0, xmm1, xmm0, xmm2
	vmovaps xmmword ptr [rbp - 272], xmm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_COORDS
	mov rcx, rbx
	call call_native_guarded
	vmovaps xmm3, xmmword ptr [rbp - 272]
	vbroadcastss xmm1, dword ptr [rip + int_23ff68]
	mov rax, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 256]
	vmovq xmm2, rax
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], rcx
	vmovdqa xmmword ptr [rbp - 368], xmm2
	vbroadcastss xmm0, xmm3
	vmulps xmm0, xmm0, xmmword ptr [rbp - 160]
	vfmadd213ps xmm1, xmm0, xmm2
	vmovss xmm2, dword ptr [rbp - 96]
	vmovd xmm0, ecx
	vmovlps qword ptr [rsi], xmm1
	vfmadd213ss xmm2, xmm3, xmm0
	vmovss dword ptr [rbp - 96], xmm2
	vmovss dword ptr [rsi + 8], xmm2
	push 19
	pop rdx
	lea rcx, [rbp - 80]
	lea r8, [rbp - 336]
	xor r9d, r9d
	call cast_ray
	test eax, eax
	jne .L997a7
	vmovaps xmm0, xmmword ptr [rbp - 80]
	lea rsi, [rbp - 496]
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vmovaps xmm2, xmmword ptr [rbp - 272]
	vmovaps xmmword ptr [rsi], xmm0
	vmovss xmm0, dword ptr [rip + int_2404fc]
	vmovups ymmword ptr [rsi + 32], ymm0
	vmovaps xmm0, xmmword ptr [rbp - 368]
	vfmadd213ss xmm1, xmm2, xmm0
	vmovshdup xmm0, xmm0
	vfmadd231ss xmm0, xmm2, dword ptr [rbp - 384]
	vmovss dword ptr [rsi + 16], xmm1
	vmovss xmm1, dword ptr [rbp - 96]
	vmovss dword ptr [rsi + 20], xmm0
	vmovss dword ptr [rsi + 24], xmm1
	and dword ptr [rsi + 28], 0
	push 8
	pop rdx
	lea rcx, [rbp - 640]
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	vzeroupper
	call call_native_guarded
.L997a7:
	cmp dword ptr [rip + menu_options_int_2f4950], 0
	je .L99863
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 192]
	vmovsd xmm0, qword ptr [rdi]
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovsd qword ptr [rsi], xmm0
	vmovss xmm0, dword ptr [rdi + 8]
	vmovss dword ptr [rbp - 160], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_240584]
	vmovss dword ptr [rsi + 8], xmm0
	push 1
	pop rdx
	lea rcx, [rbp - 80]
	lea r8, [rbp - 640]
	xor r9d, r9d
	call cast_ray
	test eax, eax
	jne .L99863
	vmovaps xmm0, xmmword ptr [rbp - 80]
	lea rsi, [rbp - 496]
	xor eax, eax
	lea rcx, [rip + menu_options_data_242fa0]
	vmovaps xmmword ptr [rsi], xmm0
	vmovss xmm0, dword ptr [rip + int_2404fc]
	vmovups ymmword ptr [rsi + 32], ymm0
	cmp dword ptr [rip + is_frame_rate_high], 0
	vmovss xmm0, dword ptr [rbp - 160]
	vmovaps xmm1, xmmword ptr [rbp - 96]
	sete al
	vsubss xmm0, xmm0, dword ptr [rcx + 4*rax]
	vmovlps qword ptr [rsi + 16], xmm1
	vmovss dword ptr [rsi + 24], xmm0
	and dword ptr [rsi + 28], 0
	push 8
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	vzeroupper
	call call_native_no_result_buffer
.L99863:
	test r14d, r14d
	sete al
	cmp dword ptr [rip + is_ped_option_applied], 0
	setne cl
	and al, byte ptr [rbp - 112]
	and al, cl
	cmp al, 1
	jne .L9990b
	mov al, byte ptr [rip + menu_options_byte_2f4cd0]
	not al
	or al, r15b
	test al, 1
	je .L9990b
	lea rsi, [rbp - 80]
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_ON_FIRE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L9990b
	lea rsi, [rbp - 80]
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_IN_WATER
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L9990b
	vmovaps xmm0, xmmword ptr [rbp - 80]
	lea rsi, [rbp - 640]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], 1065353216
	vmovups xmmword ptr [rsi + 24], xmm0
	push 5
	pop rdx
	mov edi, NATIVE_START_ENTITY_FIRE
	call call_native_no_result_buffer
	vmovaps xmm0, xmmword ptr [rbp - 80]
	mov byte ptr [rip + menu_options_byte_2f4cd0], 1
	vmovaps xmmword ptr [rip + menu_last_ped], xmm0
.L9990b:
	mov eax, dword ptr [rip + ped_option_applied_value]
	cmp eax, dword ptr [rip + menu_options_int_2f4d98]
	jne .L99938
	cmp dword ptr [rip + ped_option_applied_value], 0
	je .L999aa
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 60
	pop rcx
	div ecx
	cmp edx, 7
	jne .L999aa
.L99938:
	cmp dword ptr [rip + ped_option_applied_value], 0
	je .L99985
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + ped_option_applied_value]
	lea rbx, [rbp - 80]
	vmulss xmm0, xmm0, dword ptr [rip + menu_options_int_240588]
	vmovd ecx, xmm0
	push 3
	pop r14
	mov edi, GAME_6C464E0
	mov rsi, rbx
	mov edx, r14d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, GAME_6C46390
	mov ecx, 1065353216
	mov rsi, rbx
	mov edx, r14d
	jmp .L99993
.L99985:
	lea rsi, [rbp - 80]
	push 2
	pop rdx
	mov edi, GAME_6C3C380
	xor ecx, ecx
.L99993:
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov eax, dword ptr [rip + ped_option_applied_value]
	mov dword ptr [rip + menu_options_int_2f4d98], eax
.L999aa:
	cmp dword ptr [rip + is_wound_healing_blocked], 0
	je .L99a16
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 11
	jne .L99a16
	lea rbx, [rbp - 80]
	push 2
	pop r14
	mov edi, NATIVE_CLEAR_PED_BLOOD_DAMAGE
	mov rsi, rbx
	mov edx, r14d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 4
	pop rdx
	push 17
	pop rcx
	mov edi, NATIVE_CLEAR_PED_DAMAGE_DECAL_BY_ZONE
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, GAME_6C3C290
	mov rsi, rbx
	mov edx, r14d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L99a16:
	cmp dword ptr [rip + is_possession_blocked], 0
	je .L99a5c
	mov eax, dword ptr [rip + is_protection_detail_enabled]
	cmp dword ptr [rip + menu_options_int_2f4da0], 0
	je .L99b05
	test eax, eax
	jne .L99a69
	lea rsi, [rip + protected_guard_ped]
	lea rdi, [rbp - 80]
	call are_handles_equal
	test eax, eax
	je .L99ebe
	xor eax, eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne al
	jmp .L99ad7
.L99a5c:
	cmp dword ptr [rip + menu_options_int_2f4da0], 0
	je .L99b1d
.L99a69:
	xor ebx, ebx
.L99a6b:
	lea rdi, [rip + protected_guard_ped]
	call get_entity_from_handle
	test rax, rax
	je .L99abe
	cmp dword ptr [rip + is_protection_detail_enabled], 0
	je .L99aa2
	cmp dword ptr [rip + protection_target_player], 0
	jle .L99aa2
	lea rdi, [rip + protected_guard_ped]
	lea rsi, [rbp - 80]
	call are_handles_equal
	test eax, eax
	jne .L99abe
.L99aa2:
	lea rsi, [rip + protected_guard_ped]
	push 2
	pop rdx
	mov edi, NATIVE_RESET_ENTITY_ALPHA
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L99abe:
	and dword ptr [rip + menu_options_int_2f4da0], 0
	xor eax, eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne cl
	test bl, bl
	je .L99b51
	mov al, cl
.L99ad7:
	lea ecx, [rax + 4*rax + 5]
.L99adb:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	div ecx
	test edx, edx
	jne .L99b51
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	lea rsi, [rbp - 80]
	div ecx
	test al, 1
	jne .L99b25
	push 2
	pop rdx
	mov edi, NATIVE_RESET_ENTITY_ALPHA
	jmp .L99b2d
.L99b05:
	xor ecx, ecx
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne dl
	test eax, eax
	jne .L99b51
	mov cl, dl
	lea ecx, [rcx + 4*rcx + 5]
	jmp .L99adb
.L99b1d:
	mov eax, dword ptr [rip + is_frame_rate_high]
	jmp .L99b51
.L99b25:
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_ALPHA
.L99b2d:
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovaps xmm0, xmmword ptr [rbp - 80]
	mov dword ptr [rip + menu_options_int_2f4da0], 1
	vmovups xmmword ptr [rip + protected_guard_ped], xmm0
.L99b51:
	cmp dword ptr [rip + menu_options_int_2f4964], 0
	jle .L99bba
	mov eax, dword ptr [rip + menu_options_int_2f4964]
	cmp eax, 4
	jg .L99bba
	cmp dword ptr [rip + menu_options_int_2f4db8], 0
	jne .L99c02
	xor ebx, ebx
	lea r14, [rip + menu_options_int_2f4db8]
.L99b7b:
	cmp rbx, 2
	je .L99bf9
	vxorps xmm0, xmm0, xmm0
	mov edi, ebx
	xor esi, esi
	call read_stat_value_native
	vxorps xmm1, xmm1, xmm1
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	vcmpless xmm1, xmm1, xmm0
	vminss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmovss dword ptr [r14 + 4*rbx + 8], xmm0
	inc rbx
	jmp .L99b7b
.L99bba:
	cmp dword ptr [rip + menu_options_int_2f4db8], 0
	je .L99c65
	xor ebx, ebx
	lea r15, [rip + menu_options_int_2f4db8]
	push 1
	pop r14
.L99bd4:
	cmp rbx, 2
	je .L99bf0
	vmovss xmm0, dword ptr [r15 + 4*rbx + 8]
	mov edi, ebx
	mov esi, r14d
	call read_stat_value_native
	inc rbx
	jmp .L99bd4
.L99bf0:
	and dword ptr [rip + menu_options_int_2f4db8], 0
	jmp .L99c65
.L99bf9:
	cmp dword ptr [rip + menu_options_int_2f4db8], 0
	je .L99c22
.L99c02:
	mov eax, dword ptr [rip + menu_options_int_2f4dbc]
	cmp eax, dword ptr [rip + menu_options_int_2f4964]
	jne .L99c22
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 60
	pop rcx
	div ecx
	cmp edx, 21
	jne .L99c4f
.L99c22:
	xor ebx, ebx
	push 1
	pop r14
.L99c28:
	cmp ebx, 2
	je .L99c4f
	mov eax, dword ptr [rip + menu_options_int_2f4964]
	mov edi, ebx
	mov esi, r14d
	dec eax
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_240038]
	call read_stat_value_native
	inc ebx
	jmp .L99c28
.L99c4f:
	mov dword ptr [rip + menu_options_int_2f4db8], 1
	mov eax, dword ptr [rip + menu_options_int_2f4964]
	mov dword ptr [rip + menu_options_int_2f4dbc], eax
.L99c65:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 15
	pop rcx
	div ecx
	cmp edx, 4
	jne .L99ce2
	cmp dword ptr [rip + menu_options_int_2f4960], 0
	je .L99ccc
	lea r15, [rbp - 80]
	push 2
	pop rbx
	mov edi, NATIVE_GET_PED_HEALTH_STATE
	mov rsi, r15
	mov edx, ebx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rdi, r15
	mov r14, rax
	call get_model_hash_by_handle
	cmp r14d, 5
	jl .L99dab
	cmp dword ptr [rip + menu_options_int_2cb5f0], 0
	js .L99ce2
	and dword ptr [rip + menu_options_int_2f4de0], 0
	mov byte ptr [rip + menu_options_byte_2f4ddc], 1
	jmp .L99ce2
.L99ccc:
	or dword ptr [rip + menu_options_int_2cb5f0], -1
.L99cd3:
	and qword ptr [rip + menu_options_long_2f4de8], 0
.L99cdb:
	mov byte ptr [rip + menu_options_byte_2f4ddc], 0
.L99ce2:
	test dword ptr [rip + game_blocking_state_flags], 4
	jne .L99cf7
	lea rdi, [rbp - 80]
	call update_wound_healing
.L99cf7:
	mov r14d, dword ptr [rip + menu_options_int_2f4974]
	test r14d, r14d
	je .L9a0f7
	cmp dword ptr [rip + is_frame_rate_high], 0
	je .L99d1e
	mov eax, dword ptr [rip + menu_frame_counter]
	test al, 1
	jne .L9a0f7
.L99d1e:
	lea eax, [r14 + 1]
	mov dword ptr [rip + menu_options_int_2f4974], eax
	cmp r14d, 47
	jl .L99d3a
	and dword ptr [rip + menu_options_int_2f4974], 0
	jmp .L9a0f7
.L99d3a:
	dec r14d
	test r14b, 3
	setne al
	cmp r14d, 45
	setne cl
	test cl, al
	jne .L9a0f7
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	lea rbx, [rbp - 192]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov qword ptr [rbp - 64], rax
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call call_native_guarded
	mov rdi, rbx
	call get_entity_from_handle
	test r14d, r14d
	mov r12, rax
	setne al
	cmp r14d, 45
	setne cl
	je .L99ec5
	vxorps xmm0, xmm0, xmm0
	jmp .L99ecd
.L99dab:
	cmp byte ptr [rip + menu_options_byte_2f4ddc], 1
	jne .L99e71
	movsxd rbx, dword ptr [rip + menu_options_int_2cb5f0]
	mov rcx, qword ptr [rip + local_player_slot_table]
	mov r15d, dword ptr [rip + menu_options_int_2f4de0]
	imul rdx, rbx, 12
	cmp rax, qword ptr [rcx + rdx]
	sete al
	cmp r15d, 10
	setge cl
	or cl, al
	cmp cl, 1
	je .L99cd3
	push 16
	pop rdi
	call take_button_press
	test eax, eax
	jne .L99cdb
	test r14d, r14d
	jne .L99ce2
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .L99ce2
	mov eax, dword ptr [rip + model_change_stage]
	or eax, dword ptr [rip + pending_character_swap_steps]
	jne .L99ce2
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + menu_options_int_2f4df0]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 120
	pop rcx
	push 60
	pop rdx
	cmove ecx, edx
	cmp eax, ecx
	jb .L99ce2
	inc r15d
	mov dword ptr [rip + pending_outfit_menu_action], ebx
	mov dword ptr [rip + pending_character_swap_steps], 2
	mov dword ptr [rip + menu_options_int_2f4de0], r15d
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + menu_options_int_2f4df0], eax
	jmp .L99ce2
.L99e71:
	cmp rax, qword ptr [rip + menu_options_long_2f4de8]
	je .L99ce2
	or dword ptr [rip + menu_options_int_2cb5f0], -1
	mov qword ptr [rip + menu_options_long_2f4de8], rax
	test rax, rax
	je .L99ce2
	mov rcx, qword ptr [rip + local_player_slot_table]
	push 24
	pop rdx
.L99e9f:
	cmp rdx, 29904
	je .L99ce2
	cmp qword ptr [rcx + rdx], rax
	je .L9ebb8
	inc ebx
	add rdx, 12
	jmp .L99e9f
.L99ebe:
	mov bl, 1
	jmp .L99a6b
.L99ec5:
	vmovss xmm0, dword ptr [rip + int_2407e0]
.L99ecd:
	vmovss dword ptr [rbp - 544], xmm0
	test al, cl
	jne .L9a040
	vmovss xmm0, dword ptr [rbp - 224]
	vmovss dword ptr [rbp - 128], xmm0
	vmovss xmm0, dword ptr [rbp - 220]
	vmovss dword ptr [rbp - 96], xmm0
	push 10
	pop r15
	vmovss xmm0, dword ptr [rbp - 216]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	xor ebx, ebx
	vmovss dword ptr [rbp - 160], xmm0
	vmovaps xmmword ptr [rbp - 272], xmm1
.L99f1e:
	cmp ebx, 599
	ja .L9a040
	test r15d, r15d
	je .L9a040
	mov edi, ebx
	call get_ped_by_pool_index
	mov rsi, qword ptr [rbp - 64]
	mov rdi, rax
	mov rdx, r12
	mov r13, rax
	call is_ped_a_free_target
	test eax, eax
	je .L9a039
	mov rdi, r13
	lea rsi, [rbp - 496]
	call get_entity_coords_2d
	vmovss xmm2, dword ptr [rbp - 492]
	vmovss xmm3, dword ptr [rbp - 496]
	vsubss xmm1, xmm2, dword ptr [rbp - 96]
	vsubss xmm0, xmm3, dword ptr [rbp - 128]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_24013c]
	ja .L9a039
	vmovss xmm1, dword ptr [r13 + 120]
	vsubss xmm0, xmm1, dword ptr [rbp - 160]
	vandps xmm0, xmm0, xmmword ptr [rbp - 272]
	vucomiss xmm0, dword ptr [rip + int_23fd18]
	ja .L9a039
	mov rdi, r13
	lea r13, [rbp - 528]
	vmovss dword ptr [rbp - 560], xmm1
	vmovss dword ptr [rbp - 368], xmm3
	vmovss dword ptr [rbp - 384], xmm2
	mov rsi, r13
	call get_entity_script_handle
	mov rdi, r13
	lea rsi, [rbp - 304]
	call get_ped_vehicle
	mov rax, qword ptr [rbp - 296]
	or rax, qword ptr [rbp - 304]
	jne .L9a039
	vmovss xmm0, dword ptr [rbp - 368]
	vmovss xmm1, dword ptr [rbp - 560]
	vmovss xmm3, dword ptr [rbp - 544]
	vaddss xmm2, xmm1, dword ptr [rip + int_23ffc8]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff64]
	vmovss xmm1, dword ptr [rbp - 384]
	call add_explosion_at_position
	dec r15d
.L9a039:
	inc ebx
	jmp .L99f1e
.L9a040:
	vmovss xmm0, dword ptr [rip + int_23ffe0]
	xor ebx, ebx
	cmp r14d, 45
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 496]
	sete bl
	push 12
	pop rdx
	call collect_nearby_portal_entities
	lea rcx, [rip + menu_options_data_242690]
	xor r14d, r14d
	lea r15, [rbp - 336]
	vmovss xmm0, dword ptr [rcx + 4*rbx]
	mov ecx, eax
	lea rbx, [rbp - 256]
	sar ecx, 31
	andn r13d, ecx, eax
	vmovss dword ptr [rbp - 64], xmm0
	push 4
	pop r12
.L9a097:
	cmp r13, r14
	je .L9a0f3
	mov rdi, qword ptr [rbp + 8*r14 - 496]
	mov rsi, rbx
	call get_entity_script_handle
	mov edi, NATIVE_ACTIVATE_PHYSICS
	mov rsi, rbx
	push 2
	pop rdx
	mov rcx, r15
	call call_native_guarded
	vmovss xmm0, dword ptr [rbp - 64]
	and qword ptr [rbp - 240], 0
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, rbx
	mov edx, r12d
	mov rcx, r15
	vmovss dword ptr [rbp - 232], xmm0
	and dword ptr [rbp - 228], 0
	call call_native_guarded
	inc r14
	jmp .L9a097
.L9a0f3:
	push 2
	pop r12
.L9a0f7:
	cmp qword ptr [rbp - 208], 0
	setne al
	cmp dword ptr [rip + menu_options_int_2f4978], 0
	sete cl
	or cl, al
	je .L9a123
	and dword ptr [rip + menu_options_int_2f49a0], 0
	and dword ptr [rip + menu_options_int_2f49a4], 0
	jmp .L9a413
.L9a123:
	cmp dword ptr [rip + is_frame_rate_high], 0
	je .L9a13a
	mov eax, dword ptr [rip + menu_frame_counter]
	test al, 1
	jne .L9a413
.L9a13a:
	mov eax, dword ptr [rip + menu_options_int_2f49a0]
	test eax, eax
	je .L9a152
	dec eax
	mov dword ptr [rip + menu_options_int_2f49a0], eax
	jne .L9a413
.L9a152:
	vmovss xmm0, dword ptr [rbp - 216]
	mov eax, dword ptr [rip + menu_options_int_2f49a4]
	and dword ptr [rbp - 256], 0
	vaddss xmm1, xmm0, dword ptr [rip + int_2401d4]
	mov dword ptr [rbp - 96], eax
	vmovss dword ptr [rbp - 368], xmm1
	vmovsd xmm1, qword ptr [rbp - 224]
	vmovaps xmmword ptr [rbp - 128], xmm1
	test eax, eax
	je .L9a3be
	push 61
	pop rax
.L9a192:
	cmp dword ptr [rbp - 96], 0
	vmovss xmm0, dword ptr [rip + int_240784]
	mov dword ptr [rip + menu_options_int_2f49a0], eax
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 496]
	sete r15b
	and dword ptr [rip + menu_options_int_2f49a4], 0
	push 8
	pop rdx
	call collect_nearby_portal_entities
	vmovd xmm0, r15d
	mov ecx, eax
	xor r12d, r12d
	lea r15, [rbp - 336]
	sar ecx, 31
	andn ebx, ecx, eax
	vpbroadcastb xmm0, xmm0
	mov qword ptr [rbp - 560], rbx
	vpshufd xmm0, xmm0, 232
	vpslld xmm0, xmm0, 31
	vmovdqa xmmword ptr [rbp - 160], xmm0
.L9a1fc:
	cmp rbx, r12
	je .L9a40f
	mov r13, qword ptr [rbp + 8*r12 - 496]
	mov rsi, r15
	vmovss xmm0, dword ptr [r13 + 120]
	mov rdi, r13
	vmovss dword ptr [rbp - 64], xmm0
	call get_entity_coords_2d
	vmovsd xmm0, qword ptr [rbp - 336]
	vmovss xmm2, dword ptr [rip + int_2407dc]
	vsubps xmm0, xmm0, xmmword ptr [rbp - 128]
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm1, xmm1, xmm1
	vucomiss xmm2, xmm1
	ja .L9a3b6
	vbroadcastss xmm2, xmm1
	cmp dword ptr [rbp - 96], 0
	vdivps xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rip + int_23fe10]
	vsubss xmm1, xmm2, xmm1
	vmulss xmm1, xmm1, dword ptr [rip + int_23ff68]
	vshufps xmm2, xmm0, xmm0, 225
	vmulps xmm2, xmm2, xmmword ptr [rip + menu_options_block_2415e0]
	je .L9a28d
	vmovss xmm4, dword ptr [rip + int_23ffcc]
	jmp .L9a29e
.L9a28d:
	vmovss xmm3, dword ptr [rbp - 368]
	vsubss xmm3, xmm3, dword ptr [rbp - 64]
	vaddss xmm4, xmm3, xmm3
.L9a29e:
	vbroadcastss xmm3, dword ptr [rip + int_24014c]
	vbroadcastss xmm1, xmm1
	vfmadd213ps xmm1, xmm0, xmm2
	vmulps xmm3, xmm0, xmm3
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vblendvps xmm2, xmm3, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_240a00]
	vmulps xmm0, xmm2, xmm2
	vmovshdup xmm0, xmm0
	vfmadd231ss xmm0, xmm2, xmm2
	vfmadd231ss xmm0, xmm4, xmm4
	vsqrtss xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L9a3b6
	vmovss xmm1, dword ptr [rip + int_23fc14]
	cmp dword ptr [rbp - 96], 0
	mov rbx, r15
	vmovaps xmmword ptr [rbp - 64], xmm2
	sete al
	vucomiss xmm0, xmm1
	vdivss xmm0, xmm1, xmm0
	seta r15b
	and r15b, al
	vmovaps xmmword ptr [rbp - 384], xmm0
	je .L9a31f
	vmulss xmm4, xmm4, xmm0
.L9a31f:
	mov rdi, r13
	lea r13, [rbp - 192]
	vmovss dword ptr [rbp - 272], xmm4
	mov rsi, r13
	call get_entity_script_handle
	mov edi, NATIVE_ACTIVATE_PHYSICS
	mov rsi, r13
	push 2
	pop rdx
	lea r14, [rbp - 304]
	mov rcx, r14
	call call_native_guarded
	vbroadcastss xmm0, dword ptr [rbp - 384]
	vmovaps xmm2, xmmword ptr [rbp - 64]
	vmovd xmm1, r15d
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, r13
	vpbroadcastb xmm1, xmm1
	vpslld xmm1, xmm1, 31
	vmulps xmm0, xmm2, xmm0
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 272]
	vmovlps qword ptr [rbp - 176], xmm0
	vmovss dword ptr [rbp - 168], xmm1
	and dword ptr [rbp - 164], 0
	push 4
	pop rdx
	mov rcx, r14
	call call_native_guarded
	mov r15, rbx
	mov rbx, qword ptr [rbp - 560]
.L9a3b6:
	inc r12
	jmp .L9a1fc
.L9a3be:
	vaddss xmm2, xmm0, dword ptr [rip + int_23fd10]
	vmovaps xmm0, xmm1
	vmovshdup xmm1, xmm1
	lea rdi, [rbp - 256]
	call get_ground_height_at
	test eax, eax
	je .L9a40f
	vmovss xmm0, dword ptr [rbp - 256]
	vmovss xmm1, dword ptr [rbp - 368]
	xor eax, eax
	vaddss xmm0, xmm0, dword ptr [rip + int_2407dc]
	vucomiss xmm1, xmm0
	jbe .L9a192
	vmovss dword ptr [rbp - 368], xmm0
	jmp .L9a192
.L9a40f:
	push 2
	pop r12
.L9a413:
	mov ebx, dword ptr [rip + is_outfit_restore_pending]
	test ebx, ebx
	je .L9a43f
	cmp dword ptr [rip + kept_look_state], 0
	je .L9a43f
	call is_outfit_change_busy
	test eax, eax
	jne .L9a439
	mov dword ptr [rip + menu_options_int_2f497c], 0
.L9a439:
	mov ebx, dword ptr [rip + is_outfit_restore_pending]
.L9a43f:
	test ebx, ebx
	je .L9a461
	lea rsi, [rip + outfit_changed_ped]
	lea rdi, [rbp - 80]
	call are_handles_equal
	test eax, eax
	jne .L9a461
	mov dword ptr [rip + menu_options_int_2f497c], 0
.L9a461:
	cmp dword ptr [rip + menu_options_int_2f497c], 0
	jle .L9a479
	mov eax, dword ptr [rip + menu_options_int_2f497c]
	cmp eax, 4
	setl r14b
	jmp .L9a47c
.L9a479:
	xor r14d, r14d
.L9a47c:
	test ebx, ebx
	sete al
	or al, r14b
	test al, 1
	jne .L9a49a
	call is_outfit_change_busy
	test eax, eax
	jne .L9aaa3
	call restore_previous_look
.L9a49a:
	test r14b, r14b
	je .L9aaa3
	call is_outfit_change_busy
	test eax, eax
	jne .L9aaa3
	cmp dword ptr [rip + is_outfit_restore_pending], 0
	je .L9a52d
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + menu_options_int_2f4998]
	movsxd rcx, dword ptr [rip + menu_options_int_2f497c]
	lea rdx, [rip + menu_options_data_23fef4]
	movzx ecx, byte ptr [rcx + rdx]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 60
	pop rdx
	push 30
	pop rsi
	cmove edx, esi
	imul edx, ecx
	cmp eax, edx
	jae .L9a53d
	jmp .L9aaa3
.L9a4f3:
	lea rdi, [rbp - 80]
	call get_entity_from_handle
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .L9a594
	vmovss xmm0, dword ptr [rbx + 80]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbx + 84]
	call atan2_approx
	jmp .L9a59c
.L9a52d:
	push 30
	pop rdi
	call save_player_outfit_slot
	test eax, eax
	je .L9aa85
.L9a53d:
	push 1
	pop rcx
	vmovaps xmm0, xmmword ptr [rbp - 80]
	mov dword ptr [rip + is_outfit_restore_pending], ecx
	vmovups xmmword ptr [rip + outfit_changed_ped], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	and dword ptr [rip + stored_look_check_frames], 0
	mov dword ptr [rip + kept_look_state], ecx
	movabs rcx, -8589934590
	mov qword ptr [rip + outfit_request_countdown], rcx
	mov dword ptr [rip + menu_options_int_2f4998], eax
	jmp .L9aaa3
.L9a582:
	cmp dword ptr [rip + int_2f1ed0], 0
	jne .L99338
	jmp .L99447
.L9a594:
	vmovss xmm0, dword ptr [rip + int_2408bc]
.L9a59c:
	lea rbx, [rbp - 80]
	vmovss dword ptr [rip + menu_options_int_2f1ecc], xmm0
	mov dword ptr [rip + is_scenario_on_ped_active], 1
	and dword ptr [rip + idle_scenario_frame_count], 0
	xor esi, esi
	vmovaps xmm0, xmmword ptr [rbx]
	mov rdi, rbx
	vmovups xmmword ptr [rip + scenario_ped], xmm0
	call set_ped_collision_state
	mov rdi, rbx
	xor esi, esi
	call set_ped_scenario_freeze
	vmovsd xmm0, qword ptr [rbp - 224]
	vmovss xmm1, dword ptr [rbp - 216]
	vmovsd qword ptr [rip + scenario_start_position], xmm0
	vmovss dword ptr [rip + menu_options_int_2f1ec8], xmm1
.L9a5f9:
	inc dword ptr [rip + idle_scenario_frame_count]
	mov eax, dword ptr [rip + idle_scenario_state]
	or eax, dword ptr [rip + is_time_rewind_blocked]
	je .L9a623
	xor esi, esi
	cmp dword ptr [rip + is_time_rewind_blocked], 0
	lea rdi, [rbp - 80]
	setne sil
	call update_idle_scenario_animation
.L9a623:
	vmovsd xmm0, qword ptr [rbp - 224]
	vbroadcastss xmm2, dword ptr [rip + int_240984]
	vsubss xmm1, xmm0, dword ptr [rip + scenario_start_position]
	vandps xmm1, xmm1, xmm2
	vucomiss xmm1, dword ptr [rip + int_2401d4]
	ja .L9a682
	vmovshdup xmm1, xmm0
	vsubss xmm1, xmm1, dword ptr [rip + menu_options_data_2f1ec4]
	vandps xmm1, xmm1, xmm2
	vucomiss xmm1, dword ptr [rip + int_2401d4]
	ja .L9a682
	vmovss xmm1, dword ptr [rbp - 216]
	vsubss xmm1, xmm1, dword ptr [rip + menu_options_int_2f1ec8]
	vandps xmm1, xmm1, xmm2
	vucomiss xmm1, dword ptr [rip + int_2401d4]
	jbe .L9a69a
.L9a682:
	vmovss xmm1, dword ptr [rbp - 216]
	vmovlps qword ptr [rip + scenario_start_position], xmm0
	vmovss dword ptr [rip + menu_options_int_2f1ec8], xmm1
.L9a69a:
	lea rbx, [rbp - 640]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_FRAME_TIME
	xor esi, esi
	xor edx, edx
	vmovaps xmmword ptr [rbp - 160], xmm2
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call call_native_guarded
	vmovss xmm1, dword ptr [rbx]
	vmovss xmm6, dword ptr [rip + int_240460]
	vmovss xmm2, dword ptr [GAME_DC26980]
	vmovss xmm3, dword ptr [GAME_DC26984]
	vxorps xmm5, xmm5, xmm5
	vcmpless xmm0, xmm1, dword ptr [rip + int_240764]
	vmulss xmm4, xmm3, xmm3
	vblendvps xmm7, xmm6, xmm1, xmm0
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm8, xmm0, xmm1
	vmovss xmm1, dword ptr [GAME_DC26988]
	cmp byte ptr [rbp - 96], 0
	je .L9a755
	vpbroadcastd xmm5, dword ptr [rip + int_23fe18]
	vpbroadcastd xmm9, dword ptr [rip + int_23fe18]
	movzx eax, byte ptr [rip + left_stick_x]
	movzx ecx, byte ptr [rip + left_stick_y]
	vbroadcastss xmm10, dword ptr [rip + int_2403d8]
	vpinsrd xmm5, xmm5, eax, 0
	vpinsrd xmm9, xmm9, ecx, 1
	vpsubd xmm5, xmm5, xmm9
	vcvtdq2ps xmm5, xmm5
	vdivps xmm5, xmm5, xmm10
.L9a755:
	vblendvps xmm8, xmm6, xmm7, xmm8
	vandps xmm6, xmm5, xmmword ptr [rbp - 160]
	vbroadcastss xmm9, dword ptr [rip + int_240234]
	vfmadd231ss xmm4, xmm2, xmm2
	xor eax, eax
	test r15b, 2
	lea rcx, [rip + menu_options_data_243798]
	sete al
	vcmpltps xmm6, xmm6, xmm9
	vshufps xmm6, xmm6, xmm6, 80
	vmovmskpd edx, xmm6
	vxorps xmm6, xmm6, xmm6
	test dl, 1
	jne .L9a79d
	vmovaps xmm6, xmm5
.L9a79d:
	vsqrtss xmm4, xmm4, xmm4
	vbroadcastss xmm9, dword ptr [rcx + 4*rax]
	test dl, 2
	jne .L9a7b0
	vmovshdup xmm0, xmm5
.L9a7b0:
	vbroadcastss xmm5, dword ptr [rip + int_2402b4]
	vucomiss xmm4, dword ptr [rip + int_2403c8]
	vbroadcastss xmm4, xmm4
	vmovss xmm7, dword ptr [rip + int_23fd10]
	vmovaps xmmword ptr [rbp - 160], xmm9
	vmovaps xmmword ptr [rbp - 96], xmm8
	vmovaps xmmword ptr [rbp - 368], xmm5
	vxorps xmm5, xmm2, xmm5
	vinsertps xmm2, xmm2, xmm3, 16
	vinsertps xmm5, xmm3, xmm5, 16
	vbroadcastss xmm3, xmm0
	vdivps xmm4, xmm5, xmm4
	seta al
	and dword ptr [rbp - 336], 0
	vmovd xmm5, eax
	vpbroadcastb xmm5, xmm5
	vpslld xmm5, xmm5, 31
	vblendvps xmm4, xmm7, xmm4, xmm5
	vbroadcastss xmm5, xmm6
	vmulps xmm4, xmm4, xmm5
	vfmadd213ps xmm3, xmm2, xmm4
	vmulps xmm2, xmm9, xmm3
	vbroadcastss xmm3, xmm8
	vmulps xmm4, xmm3, xmm2
	vcvtsi2ss xmm2, xmm15, r14d
	vmovshdup xmm3, xmm4
	vmovaps xmmword ptr [rbp - 384], xmm4
	vmovaps xmmword ptr [rbp - 560], xmm3
	vfmadd213ss xmm1, xmm0, xmm2
	vmovss xmm2, dword ptr [rip + menu_options_int_2f1ec8]
	vmulss xmm0, xmm9, xmm1
	vmulss xmm1, xmm3, xmm3
	vfmadd231ss xmm1, xmm4, xmm4
	vmulss xmm5, xmm8, xmm0
	vmovaps xmm0, xmm5
	vfmadd213ss xmm0, xmm5, xmm1
	vmovss dword ptr [rbp - 272], xmm1
	vsqrtss xmm1, xmm0, xmm0
	vmovsd xmm0, qword ptr [rip + scenario_start_position]
	vucomiss xmm1, dword ptr [rip + int_240a60]
	jbe .L9a9a0
	vmovss xmm3, dword ptr [rip + int_23ff64]
	lea rsi, [rbp - 496]
	lea rdi, [rip + scenario_start_position]
	vdivss xmm1, xmm3, xmm1
	vaddss xmm1, xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm3, xmm1
	vfmadd231ss xmm2, xmm5, xmm1
	vfmadd213ps xmm3, xmm4, xmm0
	vmovlps qword ptr [rsi], xmm3
	vmovss dword ptr [rsi + 8], xmm2
	push 19
	pop rdx
	lea rcx, [rbp - 80]
	lea r8, [rbp - 304]
	xor r9d, r9d
	vmovss dword ptr [rbp - 544], xmm5
	call cast_ray
	vmovss xmm2, dword ptr [rip + menu_options_int_2f1ec8]
	test eax, eax
	je .L9a905
	vmovss xmm3, dword ptr [rbp - 544]
	jmp .L9a935
.L9a905:
	vmovss xmm3, dword ptr [rbp - 544]
	vmovsd xmm0, qword ptr [rip + scenario_start_position]
	vmovaps xmm1, xmmword ptr [rbp - 384]
	vaddps xmm0, xmm1, xmm0
	vaddss xmm2, xmm3, xmm2
	vmovlps qword ptr [rip + scenario_start_position], xmm0
	vmovss dword ptr [rip + menu_options_int_2f1ec8], xmm2
.L9a935:
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, xmm3
	jbe .L9a998
	cmp dword ptr [rip + idle_scenario_frame_count], 11
	jb .L9a998
	vaddss xmm2, xmm2, dword ptr [rip + int_240138]
	vmovss xmm0, dword ptr [rip + scenario_start_position]
	vmovss xmm1, dword ptr [rip + menu_options_data_2f1ec4]
	lea rdi, [rbp - 336]
	call get_ground_height_at
	vmovss xmm2, dword ptr [rip + menu_options_int_2f1ec8]
	test eax, eax
	je .L9a998
	vsubss xmm0, xmm2, dword ptr [rbp - 336]
	vmovss xmm1, dword ptr [rip + int_240840]
	vucomiss xmm1, xmm0
	jbe .L9a998
	call end_scenario_on_ped
	jmp .L99566
.L9a998:
	vmovsd xmm0, qword ptr [rip + scenario_start_position]
.L9a9a0:
	vmovaps xmm1, xmmword ptr [rbp - 80]
	lea rsi, [rbp - 496]
	vmovaps xmmword ptr [rsi], xmm1
	vmovss xmm1, dword ptr [rip + int_2404fc]
	vmovups ymmword ptr [rsi + 32], ymm1
	vmovlps qword ptr [rsi + 16], xmm0
	vmovss dword ptr [rsi + 24], xmm2
	and dword ptr [rsi + 28], 0
	push 8
	pop rdx
	lea rcx, [rbp - 640]
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	vzeroupper
	call call_native_guarded
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rbp - 272]
	vmulss xmm0, xmm1, dword ptr [rip + int_240694]
	vmulss xmm0, xmm1, xmm0
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vmulss xmm0, xmm0, xmm1
	vmulss xmm0, xmm1, xmm0
	vucomiss xmm2, xmm0
	jbe .L9aa38
	vmovaps xmm0, xmmword ptr [rbp - 384]
	vmovaps xmm1, xmmword ptr [rbp - 560]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 368]
	call atan2_approx
	vmovss dword ptr [rip + menu_options_int_2f1ecc], xmm0
	jmp .L9aa40
.L9aa38:
	vmovss xmm0, dword ptr [rip + menu_options_int_2f1ecc]
.L9aa40:
	vmovss xmm1, dword ptr [rip + int_240564]
	vucomiss xmm1, xmm0
	jbe .L99566
	vmovaps xmm1, xmmword ptr [rbp - 80]
	lea rsi, [rbp - 192]
	vmovaps xmmword ptr [rsi], xmm1
	and qword ptr [rsi + 16], 0
	vmovss dword ptr [rsi + 16], xmm0
	push 3
	pop rdx
	lea rcx, [rbp - 640]
	mov edi, NATIVE_SET_ENTITY_HEADING
	call call_native_guarded
	jmp .L99566
.L9aa85:
	lea rdi, [rip + aTheCurrentLook]
	mov dword ptr [rip + menu_options_int_2f497c], 0
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L9aaa3:
	lea rbx, [rip + menu_options_data_2f4a08]
	push -2
	pop r15
	lea r14, [rbp - 80]
.L9aab2:
	test r15, r15
	je .L9aae6
	lea rdi, [rbx - 64]
	call get_entity_from_handle
	test rax, rax
	je .L9aadd
	mov rdi, rbx
	mov rsi, r14
	call are_handles_equal
	test eax, eax
	jne .L9aadd
	lea edi, [r15 + 4]
	call delete_preview_object
.L9aadd:
	add rbx, 16
	inc r15
	jmp .L9aab2
.L9aae6:
	cmp dword ptr [rip + menu_options_int_2f4958], 0
	je .L9abf2
.L9aaf3:
	and qword ptr [rbp - 336], 0
	and dword ptr [rbp - 528], 0
	xor ebx, ebx
	test r12d, r12d
	movabs rax, 4575657221408423936
	lea r15, [rbp - 224]
	setne bl
	xor r14d, r14d
	mov qword ptr [rbp - 256], rax
.L9ab25:
	cmp r14, 2
	je .L9ab45
	mov edi, r14d
	mov esi, ebx
	mov rdx, r15
	call ensure_portal_object
	mov dword ptr [rbp + 4*r14 - 304], eax
	inc r14
	jmp .L9ab25
.L9ab45:
	test r12d, r12d
	je .L9ac1d
	vmovss xmm2, dword ptr [rbp - 216]
	vmovss xmm0, dword ptr [rbp - 224]
	vmovss xmm1, dword ptr [rbp - 220]
	lea rdi, [rbp - 528]
	vmovss dword ptr [rbp - 368], xmm2
	vaddss xmm2, xmm2, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 96], xmm0
	vmovss dword ptr [rbp - 160], xmm1
	call get_ground_height_at
	vmovss xmm0, dword ptr [rbp - 368]
	movzx ecx, byte ptr [rip + menu_options_byte_2cb5db]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vmovss dword ptr [rbp - 272], xmm0
	cmp r12d, ecx
	je .L9abca
	vmovss xmm0, dword ptr [rbp - 272]
	mov byte ptr [rip + menu_options_byte_2cb5db], r12b
	vmovss dword ptr [rip + portal_base_height], xmm0
.L9abca:
	cmp r12d, 1
	jne .L9b005
	cmp eax, 1
	jne .L9b01f
	vmovss xmm0, dword ptr [rbp - 528]
	vmovss dword ptr [rip + portal_base_height], xmm0
	jmp .L9bbca
.L9abf2:
	xor r12d, r12d
	cmp dword ptr [rip + menu_options_int_2f495c], 0
	jle .L9aaf3
	mov eax, dword ptr [rip + menu_options_int_2f495c]
	cmp eax, 2
	jg .L9aaf3
	mov r12d, dword ptr [rip + menu_options_int_2f495c]
	jmp .L9aaf3
.L9ac1d:
	mov byte ptr [rip + menu_options_byte_2cb5db], 0
.L9ac24:
	cmp dword ptr [rip + menu_options_int_2f4958], 0
	mov r14b, byte ptr [rbp - 112]
	setne al
	and al, r14b
	movzx esi, al
	push 2
	pop rdi
	lea rbx, [rbp - 224]
	mov rdx, rbx
	call ensure_portal_object
	cmp dword ptr [rip + int_2f4954], 0
	setne al
	and al, r14b
	movzx esi, al
	push 3
	pop rdi
	mov rdx, rbx
	call ensure_portal_object
	mov eax, dword ptr [rip + spooner_slot_cursor]
	mov r13d, dword ptr [rip + portal_object_slot_cursor]
	cmp eax, r13d
	jns .L9ac80
	mov r13d, eax
	mov dword ptr [rip + portal_object_slot_cursor], eax
.L9ac80:
	lea r14, [rip + preview_object_handles]
.L9ac87:
	mov ebx, dword ptr [rip + portal_object_index]
	test ebx, ebx
	je .L9afaf
	mov ecx, eax
	sub ecx, r13d
	je .L9afba
	cmp ecx, 32
	ja .L9afba
	mov r15d, r13d
	and r15d, 31
	shl r15d, 4
	add r15, qword ptr [rip + spawned_entity_handles]
	mov rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .L9afa1
	movsxd rbx, dword ptr [rip + portal_object_index]
	mov rdi, r15
	mov r12, rax
	call get_model_hash_by_handle
	cmp rax, qword ptr [rip + long_2f4a28]
	jne .L9afa1
	mov rdi, r12
	lea rsi, [rbp - 304]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 300]
	vmovss xmm0, dword ptr [rbp - 304]
	vmovss xmm2, dword ptr [rip + int_2403d0]
	vsubss xmm1, xmm1, dword ptr [rip + menu_options_data_2f4a40]
	vsubss xmm0, xmm0, dword ptr [rip + portal_object_position]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	jbe .L9afa1
	and dword ptr [rip + portal_object_index], 0
	mov r12d, ebx
	dec rbx
	mov rdi, r15
	mov rax, qword ptr [r15]
	mov rcx, rbx
	mov qword ptr [rbp - 64], rbx
	shl rcx, 4
	mov qword ptr [rcx + r14], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rcx + r14 + 8], rax
	call add_to_spawned_list
	xor ecx, ecx
	cmp r12d, 3
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r15
	setl cl
	push 3
	pop rbx
	mov edx, ebx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	cmp r12d, 2
	jg .L9aea5
	mov edi, NATIVE_SET_ENTITY_VISIBLE
	mov rsi, r15
	mov edx, ebx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rdi, r15
	call get_entity_from_handle
	mov r15d, 0
	test rax, rax
	je .L9adbe
	mov r15, qword ptr [rax + 32]
.L9adbe:
	mov rdi, r15
	call is_valid_pointer
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	je .L9ae94
	vmovsd xmm0, qword ptr [r15 + 48]
	vmovsd xmm1, qword ptr [r15 + 64]
	vsubps xmm2, xmm1, xmm0
	vucomiss xmm2, dword ptr [rip + int_23fd10]
	jbe .L9ae94
	vmovss xmm3, dword ptr [rip + int_2403cc]
	vucomiss xmm3, xmm2
	jbe .L9ae94
	vmovshdup xmm4, xmm2
	vucomiss xmm4, dword ptr [rip + int_23fd10]
	jbe .L9ae94
	vmovss xmm3, dword ptr [rip + int_2403cc]
	vucomiss xmm3, xmm4
	jbe .L9ae94
	vmovss xmm3, dword ptr [r15 + 72]
	vucomiss xmm3, dword ptr [rip + int_240764]
	jbe .L9ae94
	vmovss xmm5, dword ptr [rip + int_23fd18]
	vucomiss xmm5, xmm3
	jbe .L9ae94
	vucomiss xmm2, xmm4
	vshufps xmm5, xmm2, xmm2, 225
	vaddps xmm0, xmm1, xmm0
	seta al
	seta byte ptr [rip + byte_2cb5da]
	vmovd xmm4, eax
	vpbroadcastb xmm4, xmm4
	vpslld xmm4, xmm4, 31
	vblendvps xmm2, xmm5, xmm2, xmm4
	vbroadcastss xmm5, dword ptr [rip + int_240138]
	vmulps xmm2, xmm2, xmm5
	vmulps xmm0, xmm0, xmm5
	vmovlps qword ptr [rip + portal_saved_direction], xmm2
	vmovss dword ptr [rip + int_2cb5c8], xmm3
	vmovlps qword ptr [rip + portal_forward_vector], xmm0
.L9ae94:
	lea rax, [rip + portal_placement_data]
	mov byte ptr [rcx + rax + 64], 0
	jmp .L9afa1
.L9aea5:
	mov rcx, qword ptr [rbp - 64]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	mov r12d, ecx
	shl r12, 4
	vmovups xmm0, xmmword ptr [r12 + r14]
	lea r15, [r14 + r12]
	vmovaps xmmword ptr [rbp - 480], xmm1
	vmovaps xmmword ptr [rbp - 496], xmm0
	push 32
	pop rax
.L9aed2:
	and qword ptr [rbp + rax - 496], 0
	add rax, 8
	cmp rax, 112
	jne .L9aed2
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 192], ymm0
	push -1
	pop rax
	vmovsd xmm0, qword ptr [rip + long_2417c0]
	cmp ecx, 3
	jne .L9af2a
	mov edi, NATIVE_GET_ENTITY_BONE_INDEX_BY_NAME
	mov ecx, 725592405
	lea rsi, [rbp - 80]
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_int
	vmovss xmm0, dword ptr [rip + int_2407e8]
	cdqe
.L9af2a:
	mov qword ptr [rbp - 464], rax
	and dword ptr [rbp - 456], 0
	vmovlps qword ptr [rbp - 452], xmm0
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r15
	vmovups xmmword ptr [rbp - 444], xmm0
	and dword ptr [rbp - 428], 0
	mov qword ptr [rbp - 392], 2
	push 5
	pop rdx
	xor ecx, ecx
	push 1
	pop r8
	xor r9d, r9d
	vzeroupper
	call call_native_int
	mov edi, NATIVE_ATTACH_ENTITY_TO_ENTITY
	lea rsi, [rbp - 496]
	push 14
	pop rdx
	lea rcx, [rbp - 192]
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovups xmmword ptr [r12 + r14 + 64], xmm0
.L9afa1:
	mov eax, dword ptr [rip + spooner_slot_cursor]
	inc r13d
	jmp .L9ac87
.L9afaf:
	mov dword ptr [rip + portal_object_slot_cursor], eax
	jmp .L9b049
.L9afba:
	mov dword ptr [rip + portal_object_slot_cursor], eax
	mov eax, dword ptr [rip + int_2f4a34]
	inc eax
	mov dword ptr [rip + int_2f4a34], eax
	cmp eax, 901
	jb .L9b049
	and dword ptr [rip + portal_object_index], 0
	lea rdi, [rip + aTheObjectDidNo]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	cmp ebx, 2
	jg .L9b02e
	xor eax, eax
	mov dword ptr [rip + menu_options_int_2f4958], eax
	mov dword ptr [rip + menu_options_int_2f495c], eax
	jmp .L9b049
.L9b005:
	cmp dword ptr [rip + is_menu_open], 0
	je .L9bb0a
	vmovss xmm0, dword ptr [rip + portal_base_height]
	jmp .L9bb7c
.L9b01f:
	vmovss xmm0, dword ptr [rip + portal_base_height]
	xor eax, eax
	jmp .L9bbcd
.L9b02e:
	cmp ebx, 3
	lea rax, [rip + menu_options_int_2f4958]
	lea rcx, [rip + int_2f4954]
	cmove rcx, rax
	mov dword ptr [rcx], 0
.L9b049:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 256], ymm0
	cmp dword ptr [rip + menu_options_int_2f4a74], 0
	mov al, byte ptr [rip + menu_options_byte_2f4e0c]
	sete cl
	or cl, al
	test cl, 1
	je .L9b0b4
	cmp dword ptr [rip + menu_options_int_2f4a74], 0
	sete cl
	and cl, al
	cmp cl, 1
	jne .L9b0e7
	mov eax, dword ptr [rip + menu_options_int_2cae8c]
	cmp eax, 60
	jne .L9b094
	mov eax, dword ptr [rip + menu_options_int_2f4e10]
	mov dword ptr [rip + menu_options_int_2cae8c], eax
.L9b094:
	mov eax, dword ptr [rip + menu_options_int_2cae90]
	cmp eax, 40
	jne .L9b0ab
	mov eax, dword ptr [rip + menu_options_int_2f4e14]
	mov dword ptr [rip + menu_options_int_2cae90], eax
.L9b0ab:
	mov byte ptr [rip + menu_options_byte_2f4e0c], 0
	jmp .L9b0e7
.L9b0b4:
	mov byte ptr [rip + menu_options_byte_2f4e0c], 1
	mov eax, dword ptr [rip + menu_options_int_2cae8c]
	mov dword ptr [rip + menu_options_int_2f4e10], eax
	mov eax, dword ptr [rip + menu_options_int_2cae90]
	mov dword ptr [rip + menu_options_int_2f4e14], eax
	mov dword ptr [rip + menu_options_int_2cae8c], 60
	mov dword ptr [rip + menu_options_int_2cae90], 40
.L9b0e7:
	mov ecx, dword ptr [rip + menu_options_int_2f4aac]
	or ecx, dword ptr [rip + menu_options_int_2f4aa8]
	xor eax, eax
	or ecx, dword ptr [rip + menu_options_int_2f4aa4]
	or ecx, dword ptr [rip + menu_options_int_2f4aa0]
	or ecx, dword ptr [rip + menu_options_int_2f4abc]
	or ecx, dword ptr [rip + menu_options_int_2f4ab8]
	or ecx, dword ptr [rip + menu_options_int_2f4ab4]
	or ecx, dword ptr [rip + menu_options_int_2f4ab0]
	vmovdqu xmm0, xmmword ptr [rip + menu_options_block_2f4e34]
	vpbroadcastd ymm1, dword ptr [rip + spawn_offset_value_a]
	mov rdx, qword ptr [rip + menu_entity_table_two]
	vpinsrd xmm0, xmm0, dword ptr [rip + menu_options_int_2f4e4c], 1
	vpblendd ymm0, ymm0, ymm1, 16
	vpbroadcastd ymm1, dword ptr [rip + is_weapon_effect_object_on]
	vpblendd ymm0, ymm0, ymm1, 32
	vpbroadcastd ymm1, dword ptr [rip + menu_options_int_2f4e98]
	vpblendd ymm0, ymm0, ymm1, 64
	vpbroadcastd ymm1, dword ptr [rip + menu_options_int_2f4ac8]
	vpblendd ymm0, ymm0, ymm1, 128
.if GAME_VERSION == 1002
	.byte 0xc5,0xf9,0x70,0x0d,0xd9,0x9c,0x25,0x00,0xec
.else
	.byte 0xc5,0xf9,0x70,0x0d,0xa2,0x9b,0x25,0x00,0xec
.endif
	vpbroadcastq xmm1, xmm1
	vpblendd ymm0, ymm0, ymm1, 12
	vptest ymm0, ymm0
	setne al
	xor esi, esi
	or eax, ecx
	mov rcx, qword ptr [rip + menu_entity_table_one]
	push 1
	pop rdi
.L9b198:
	cmp rsi, 64
	je .L9b1e4
	lea r8, [rip + menu_slot_active_values]
	cmp dword ptr [rsi + r8], 0
	mov r8d, edi
	jne .L9b1db
	cmp qword ptr [rcx + 4*rsi], 0
	mov r8d, edi
	jne .L9b1db
	cmp qword ptr [rcx + 4*rsi + 8], 0
	mov r8d, edi
	jne .L9b1db
	cmp qword ptr [rdx + 4*rsi], 0
	mov r8d, edi
	jne .L9b1db
	xor r8d, r8d
	cmp qword ptr [rdx + 4*rsi + 8], 0
	setne r8b
.L9b1db:
	or eax, r8d
	add rsi, 4
	jmp .L9b198
.L9b1e4:
	lea rcx, [rip + menu_options_data_2f4fd4]
	xor esi, esi
.L9b1ed:
	mov rdx, rsi
	cmp rsi, 8
	je .L9b203
	cmp byte ptr [rcx], 0
	lea rsi, [rdx + 1]
	lea rcx, [rcx + 24]
	je .L9b1ed
.L9b203:
	cmp rdx, 8
	setb cl
	cmp qword ptr [rip + menu_options_long_2f5080], 0
	setne dl
	or dl, cl
	movzx ecx, dl
	or eax, ecx
	je .L9b252
	push 1
	pop rdi
	lea rsi, [rbp - 304]
	vzeroupper
	call get_current_or_last_vehicle
	xor ebx, ebx
	test eax, eax
	je .L9b265
	lea rdi, [rbp - 304]
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_excluded_from_effects
	mov ecx, eax
	mov qword ptr [rbp - 96], rcx
	jmp .L9b26f
.L9b252:
	and dword ptr [rip + menu_options_int_2f4df4], 0
	and dword ptr [rip + menu_options_long_2f4aec], 0
	jmp .L9d99a
.L9b265:
	mov al, 1
	mov qword ptr [rbp - 96], 0
.L9b26f:
	xor ecx, ecx
.L9b271:
	cmp rcx, 64
	je .L9b2a7
	lea rdx, [rip + menu_slot_active_values]
	cmp dword ptr [rcx + rdx], 0
	setne dl
	cmp rcx, 20
	setne sil
	cmp rcx, 40
	setne dil
	add rcx, 4
	and dil, sil
	and dil, dl
	movzx edx, dil
	or ebx, edx
	jmp .L9b271
.L9b2a7:
	test ebx, ebx
	sete cl
	or al, cl
	jne .L9b300
	mov rax, qword ptr [rip + menu_options_long_2f4eb0]
	cmp rax, qword ptr [rbp - 304]
	jne .L9b2d0
	mov rax, qword ptr [rip + menu_options_long_2f4eb8]
	cmp rax, qword ptr [rbp - 296]
	je .L9b300
.L9b2d0:
	lea rdi, [rip + aMissionCarVehi]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rax, qword ptr [rbp - 304]
	mov rcx, qword ptr [rbp - 296]
	mov qword ptr [rip + menu_options_long_2f4eb0], rax
	mov qword ptr [rip + menu_options_long_2f4eb8], rcx
.L9b300:
	xor r13d, r13d
	xor esi, esi
	xor r14d, r14d
.L9b308:
	cmp r14, 64
	je .L9b4bc
	mov rdi, qword ptr [rip + menu_entity_table_one]
	lea rax, [rip + menu_slot_active_values]
	mov r15, qword ptr [rip + menu_entity_table_two]
	mov r12d, dword ptr [r14 + rax]
	mov rax, qword ptr [rdi + 4*r14]
	test rax, rax
	jne .L9b33c
	cmp qword ptr [rdi + 4*r14 + 8], 0
	je .L9b37f
.L9b33c:
	test r12d, r12d
	je .L9b358
	cmp rax, qword ptr [rbp - 304]
	jne .L9b358
	mov rcx, qword ptr [rdi + 4*r14 + 8]
	cmp rcx, qword ptr [rbp - 296]
	je .L9b37f
.L9b358:
	cmp qword ptr [r15 + 4*r14], 0
	jne .L9b38e
	cmp qword ptr [r15 + 4*r14 + 8], 0
	jne .L9b37f
	mov qword ptr [r15 + 4*r14], rax
	vpxor xmm0, xmm0, xmm0
	mov rax, qword ptr [rdi + 4*r14 + 8]
	mov qword ptr [r15 + 4*r14 + 8], rax
	vmovdqu xmmword ptr [rdi + 4*r14], xmm0
.L9b37f:
	cmp qword ptr [r15 + 4*r14], 0
	jne .L9b38e
	cmp qword ptr [r15 + 4*r14 + 8], 0
	je .L9b3fd
.L9b38e:
	mov dword ptr [rbp - 144], r12d
	lea r12, [r15 + rsi]
	mov qword ptr [rbp - 128], rdi
	mov rbx, r13
	mov qword ptr [rbp - 64], rsi
	mov rdi, r12
	call get_entity_from_handle
	mov rdi, rax
	mov r13, rax
	call is_entity_vehicle
	test eax, eax
	je .L9b3e6
	mov r13, rbx
	mov rsi, r12
	xor edx, edx
	mov edi, r13d
	call apply_entity_option_toggle
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 128]
	mov r12d, dword ptr [rbp - 144]
.L9b3da:
	vpxor xmm0, xmm0, xmm0
	vmovdqu xmmword ptr [r15 + 4*r14], xmm0
	jmp .L9b3fd
.L9b3e6:
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 128]
	mov r12d, dword ptr [rbp - 144]
	test r13, r13
	mov r13, rbx
	je .L9b3da
.L9b3fd:
	mov rcx, qword ptr [rdi + 4*r14]
	mov al, 1
	test rcx, rcx
	jne .L9b411
	cmp qword ptr [rdi + 4*r14 + 8], 0
	setne al
.L9b411:
	cmp rcx, qword ptr [rbp - 304]
	jne .L9b42b
	mov rcx, qword ptr [rdi + 4*r14 + 8]
	cmp rcx, qword ptr [rbp - 296]
	sete cl
	jmp .L9b42d
.L9b42b:
	xor ecx, ecx
.L9b42d:
	test r12d, r12d
	setne dl
	and dl, byte ptr [rbp - 96]
	cmp dl, 1
	jne .L9b4ac
	test al, al
	je .L9b46f
	test cl, cl
	je .L9b4ac
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 60
	pop rcx
	push 30
	pop rdx
	cmove ecx, edx
	xor edx, edx
	div ecx
	cmp r13, rdx
	je .L9b46f
	lea rax, [rip + menu_options_data_2f4ec0]
	cmp r12d, dword ptr [r14 + rax]
	je .L9b4ac
.L9b46f:
	mov r15, rdi
	mov rbx, rsi
	mov edi, r13d
	lea rsi, [rbp - 304]
	mov edx, r12d
	call apply_entity_option_toggle
	mov rax, qword ptr [rbp - 304]
	mov rsi, rbx
	mov qword ptr [r15 + 4*r14], rax
	mov rax, qword ptr [rbp - 296]
	mov qword ptr [r15 + 4*r14 + 8], rax
	lea rax, [rip + menu_options_data_2f4ec0]
	mov dword ptr [r14 + rax], r12d
.L9b4ac:
	inc r13
	add r14, 4
	add rsi, 16
	jmp .L9b308
.L9b4bc:
	lea r13, [rbp - 256]
	lea rsi, [rbp - 776]
	mov rdi, r13
	call get_player_position
	test eax, eax
	je .L9d99a
	lea rbx, [rbp - 336]
	xor edi, edi
	mov qword ptr [rbp - 560], 0
	mov rsi, rbx
	call get_current_or_last_vehicle
	mov r15d, eax
	test eax, eax
	je .L9b512
	lea rdi, [rbp - 336]
	call get_entity_from_handle
	mov qword ptr [rbp - 144], rax
	jmp .L9b51d
.L9b512:
	mov qword ptr [rbp - 144], 0
.L9b51d:
	cmp dword ptr [rip + is_menu_open], 0
	jne .L9b53c
	cmp dword ptr [rip + is_spooner_camera_active], 0
	jne .L9b53c
	mov eax, dword ptr [rip + pressed_pad_buttons]
	mov qword ptr [rbp - 560], rax
.L9b53c:
	test r15d, r15d
	je .L9b54f
	lea rdi, [rbp - 336]
	call get_entity_speed
	jmp .L9b553
.L9b54f:
	vpxor xmm0, xmm0, xmm0
.L9b553:
	and dword ptr [rbp - 344], 0
	and qword ptr [rbp - 352], 0
	mov r12, qword ptr [rbp - 144]
	vmovd dword ptr [rbp - 544], xmm0
	test r12, r12
	je .L9b5cb
	lea r14, [rbp - 352]
	mov rdi, r12
	mov rsi, r14
	call get_entity_coords_2d
	vmovd xmm0, dword ptr [r12 + 120]
	lea rax, [r12 + 64]
	lea rcx, [r12 + 80]
	mov qword ptr [rbp - 680], rax
	lea rax, [r12 + 96]
	mov qword ptr [rbp - 272], rcx
	mov qword ptr [rbp - 688], rcx
	mov qword ptr [rbp - 368], rax
	vmovd dword ptr [r14 + 8], xmm0
	mov rax, qword ptr [r12 + 32]
	mov qword ptr [rbp - 96], rax
	jmp .L9b5fe
.L9b5cb:
	push 80
	pop rax
	mov qword ptr [rbp - 688], rax
	mov qword ptr [rbp - 368], 0
	mov qword ptr [rbp - 272], 0
	mov qword ptr [rbp - 680], 0
	mov qword ptr [rbp - 96], 0
.L9b5fe:
	mov ecx, 16640
	mov rax, qword ptr [rbp - 560]
	xor r14d, r14d
	and eax, ecx
	cmp eax, ecx
	mov ecx, dword ptr [rip + menu_options_int_2f4aac]
	sete r14b
	test r15d, r15d
	je .L9b65c
	test ecx, ecx
	je .L9b65c
	cmp eax, 16640
	jne .L9b65c
	cmp dword ptr [rip + menu_options_int_2f4e00], 0
	jne .L9b65c
	lea rsi, [rbp - 336]
	push 4
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_FORWARD_SPEED
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + menu_options_int_2f4df8], eax
.L9b65c:
	mov dword ptr [rip + menu_options_int_2f4e00], r14d
	mov eax, dword ptr [rip + menu_options_int_2f4a88]
	test r15d, r15d
	je .L9b78f
	test eax, eax
	je .L9b78f
	mov rax, qword ptr [rbp - 144]
	mov al, byte ptr [rax + 250]
	add al, -15
	cmp al, -4
	ja .L9b78f
	mov rdi, qword ptr [rbp - 144]
	call get_vehicle_kind
	cmp eax, 3
	je .L9b78f
	mov eax, dword ptr [rip + menu_options_int_2f4a88]
	cdq
	push 6
	pop rcx
	idiv ecx
	lea rcx, [rip + menu_options_data_27d704]
	lea rsi, [rbp - 496]
	lea r14, [rbp - 640]
	movsxd rax, edx
	movzx eax, byte ptr [rax + rcx]
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_2404e4]
	vmovss dword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 336]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsi + 16], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rcx, r14
	vzeroupper
	call call_native_with_result
	vmovsd xmm1, qword ptr [r14]
	vmovss xmm0, dword ptr [r14 + 8]
	vmovss xmm4, dword ptr [rbp - 64]
	mov eax, dword ptr [rip + is_frame_rate_high]
	vaddss xmm3, xmm4, dword ptr [rip + int_2402c0]
	vmulps xmm2, xmm1, xmm1
	vmovshdup xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm1
	vsqrtss xmm2, xmm2, xmm2
	vucomiss xmm2, xmm3
	jbe .L9b78f
	xor ecx, ecx
	test eax, eax
	lea rax, [rip + menu_options_data_243d88]
	lea rsi, [rbp - 496]
	sete cl
	vsubss xmm3, xmm2, dword ptr [rax + 4*rcx]
	vbroadcastss xmm2, xmm2
	vmaxss xmm3, xmm3, xmm4
	vbroadcastss xmm3, xmm3
	vmulps xmm1, xmm1, xmm3
	vdivps xmm1, xmm1, xmm2
	vinsertps xmm0, xmm1, xmm0, 40
	vmovaps xmmword ptr [rsi + 16], xmm0
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	xor ecx, ecx
	call call_native_with_result
.L9b78f:
	push -1
	pop rcx
	cmp dword ptr [rip + is_menu_open], 0
	jne .L9b7d1
	cmp dword ptr [rip + is_spooner_camera_active], 0
	jne .L9b7d1
	xor ecx, ecx
	test byte ptr [rbp - 560], 4
	je .L9b7d1
	call get_bound_button_mask
	mov ecx, dword ptr [rip + menu_chosen_index]
	and eax, dword ptr [rbp - 560]
	lea edx, [rcx + 1]
	test ecx, ecx
	push -1
	pop rsi
	cmovns esi, edx
	neg eax
	sbb ecx, ecx
	or ecx, esi
.L9b7d1:
	mov dword ptr [rip + menu_chosen_index], ecx
	mov eax, dword ptr [rip + menu_options_int_2f4aa8]
	cdq
	push 6
	pop rsi
	idiv esi
	mov rax, qword ptr [rbp - 144]
	mov rsi, qword ptr [rbp - 680]
	mov rdi, qword ptr [rbp - 272]
	vmovss xmm0, dword ptr [rbp - 544]
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rbp - 640], rax
	mov qword ptr [rbp - 632], rbx
	mov qword ptr [rbp - 624], r13
	mov qword ptr [rbp - 616], rsi
	mov rsi, qword ptr [rbp - 368]
	mov qword ptr [rbp - 608], rdi
	lea rdi, [rbp - 352]
	mov qword ptr [rbp - 600], rsi
	mov rsi, qword ptr [rbp - 96]
	mov qword ptr [rbp - 592], rdi
	mov qword ptr [rbp - 584], rsi
	vmovss dword ptr [rbp - 576], xmm0
	and dword ptr [rbp - 572], 0
	test edx, edx
	je .L9b87d
	xor eax, eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne al
	xor edx, edx
	lea eax, [rax + 4*rax + 5]
	cmp ecx, eax
	setg dl
	mov dword ptr [rbp - 100], edx
	jmp .L9b884
.L9b87d:
	mov dword ptr [rbp - 100], 0
.L9b884:
	mov rbx, qword ptr [rbp - 144]
	mov dword ptr [rbp - 384], r15d
	test rbx, rbx
	je .L9bac6
	mov rdi, qword ptr [rbp - 96]
	call is_valid_pointer
	mov r15, qword ptr [rbp - 112]
	test eax, eax
	je .L9bae2
	test r15d, r15d
	je .L9c066
	cmp r15d, 5
	jne .L9b8d5
	mov rdi, rbx
	call get_vehicle_kind
	mov edx, dword ptr [rbp - 100]
	xor ecx, ecx
	cmp eax, 3
	cmovne edx, ecx
	mov dword ptr [rbp - 100], edx
.L9b8d5:
	cmp qword ptr [rip + portal_effect_center], rbx
	je .L9c0c9
	mov rax, qword ptr [rbp - 144]
	mov rdx, qword ptr [rbp - 96]
	xor ecx, ecx
	lea rbx, [rbp - 528]
	lea r12, [rbp - 80]
	mov qword ptr [rip + portal_effect_center], rax
	vmovss xmm0, dword ptr [rdx + 56]
	vmovss xmm1, dword ptr [rdx + 72]
	vsubss xmm1, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x04,0x50,0x1a,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x45,0x53,0x1a,0x00
.endif
	vaddss xmm0, xmm0, dword ptr [rip + int_23fc18]
	vmovss dword ptr [rip + portal_effect_half_height], xmm1
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss dword ptr [rip + portal_effect_vertical_offset], xmm0
	vmovaps xmmword ptr [rbp - 160], xmm1
.L9b941:
	mov rax, qword ptr [rbp - 96]
	vmovss xmm0, dword ptr [rax + 64]
	cmp rcx, 5
	je .L9c098
	lea rax, [rip + menu_options_data_27d800]
	xor r15d, r15d
	mov r14, rcx
	mov qword ptr [rbp - 208], 0
	vmulss xmm0, xmm0, dword ptr [rax + 4*rcx]
	vmovss dword ptr [rip + portal_effect_radius], xmm0
.L9b979:
	cmp r15, 2
	je .L9baad
	vmovss xmm3, dword ptr [rip + portal_effect_radius]
	test r15, r15
	jne .L9b998
	vxorps xmm3, xmm3, xmmword ptr [rbp - 160]
.L9b998:
	mov rax, qword ptr [rbp - 96]
	vxorps xmm0, xmm0, xmm0
	vmovss xmm2, dword ptr [rip + portal_effect_half_height]
	vmovaps xmmword ptr [rbp - 128], xmm3
	mov r13, qword ptr [rbp - 144]
	mov rsi, rbx
	vmovaps xmmword ptr [rbp - 192], xmm0
	vmovaps xmm0, xmm3
	vmovss xmm3, dword ptr [rip + int_23ff64]
	vmovss xmm1, dword ptr [rax + 68]
	mov rdi, r13
	vmovss dword ptr [rbp - 64], xmm2
	call offset_point_by_portal_matrix
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovss xmm2, dword ptr [rbp - 64]
	vxorps xmm1, xmm1, xmm1
	vxorps xmm3, xmm3, xmm3
	mov rdi, r13
	mov rsi, r12
	call offset_point_by_portal_matrix
	call has_free_script_handle_slots
	test eax, eax
	je .L9baa2
	mov rdi, rbx
	mov rsi, r12
	push 2
	pop rdx
	lea r13, [rbp - 192]
	xor ecx, ecx
	lea r8, [rbp - 496]
	mov r9, r13
	call cast_ray
	test eax, eax
	je .L9baa2
	mov rdi, r13
	call get_entity_from_handle
	mov r13, qword ptr [rbp - 144]
	cmp rax, r13
	jne .L9baa2
	mov rax, qword ptr [rbp - 96]
	mov rdi, rbx
	lea rsi, [rbp - 496]
	vmovss xmm0, dword ptr [rax + 68]
	vmovss dword ptr [rbp - 64], xmm0
	call get_vector_distance
	vmovss xmm1, dword ptr [rip + int_23ff64]
	mov rdi, r13
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 128], xmm0
	call get_portal_scale
	vmovss xmm1, dword ptr [rbp - 128]
	lea rax, [rip + portal_effect_center]
	vdivss xmm0, xmm1, xmm0
	vaddss xmm0, xmm0, dword ptr [rbp - 64]
	vmovss dword ptr [rax + 4*r15 + 16], xmm0
	mov rax, qword ptr [rbp - 208]
	inc eax
	mov qword ptr [rbp - 208], rax
.L9baa2:
	inc r15
	mov rcx, r14
	jmp .L9b979
.L9baad:
	inc rcx
	cmp dword ptr [rbp - 208], 2
	mov r15, qword ptr [rbp - 112]
	jne .L9b941
	jmp .L9c0c9
.L9bac6:
	mov r15, qword ptr [rbp - 112]
	test r15d, r15d
	setne al
	mov dword ptr [rbp - 160], eax
.L9bad6:
	mov dword ptr [rbp - 100], 0
	jmp .L9c070
.L9bae2:
	test r15d, r15d
	je .L9c089
	cmp r15d, 5
	mov al, 1
	mov dword ptr [rbp - 100], 0
	sete byte ptr [rbp - 208]
	mov dword ptr [rbp - 160], eax
	jmp .L9c1c8
.L9bb0a:
	mov ecx, dword ptr [rip + is_spooner_camera_active]
	vmovss xmm0, dword ptr [rip + portal_base_height]
	cmp qword ptr [rbp - 208], 0
	jne .L9bb7c
	test ecx, ecx
	jne .L9bb7c
	xor ecx, ecx
	cmp dword ptr [rip + is_frame_rate_high], 0
	lea rdx, [rip + menu_options_data_2445f0]
	vxorps xmm2, xmm2, xmm2
	vxorps xmm3, xmm3, xmm3
	sete cl
	bt dword ptr [rip + pressed_pad_buttons], 11
	vmovss xmm1, dword ptr [rdx + 4*rcx]
	jae .L9bb54
	vmovaps xmm3, xmm1
.L9bb54:
	bt dword ptr [rip + pressed_pad_buttons], 10
	jae .L9bb62
	vmovaps xmm2, xmm1
.L9bb62:
	vsubss xmm1, xmm3, xmm2
	vaddss xmm0, xmm0, xmm1
	vmovss dword ptr [rip + portal_base_height], xmm0
	or dword ptr [rip + weapon_effect_flags], 3072
.L9bb7c:
	cmp eax, 2
	jne .L9bbca
	vmovss xmm1, dword ptr [rbp - 528]
	vucomiss xmm1, xmm0
	ja .L9bbbe
	vaddss xmm2, xmm0, dword ptr [rip + int_23ffc8]
	vucomiss xmm2, xmm1
	jbe .L9bbca
	vmovss xmm3, dword ptr [rbp - 272]
	vmovss xmm2, dword ptr [rip + int_240138]
	mov al, byte ptr [rbp - 112]
	vsubss xmm1, xmm3, xmm1
	vucomiss xmm2, xmm1
	vmovaps xmm1, xmm3
	jbe .L9bbcd
.L9bbbe:
	vmovaps xmm0, xmm1
	vmovss dword ptr [rip + portal_base_height], xmm1
.L9bbca:
	mov al, byte ptr [rbp - 112]
.L9bbcd:
	vaddss xmm1, xmm0, dword ptr [rip + int_23fd90]
	vmovss xmm0, dword ptr [rbp - 272]
	lea rsi, [rbp - 192]
	lea rbx, [rbp - 496]
	vucomiss xmm0, xmm1
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovss dword ptr [rbp - 384], xmm1
	seta r15b
	and r15b, al
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	vmovsd xmm0, qword ptr [rbx]
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm1, xmm1, xmm1
	vucomiss xmm1, dword ptr [rip + int_240138]
	jbe .L9bc5f
	vmovss xmm2, dword ptr [rip + int_240a00]
	vucomiss xmm2, xmm1
	jbe .L9bc5f
	vbroadcastss xmm1, xmm1
	vdivps xmm4, xmm0, xmm1
	jmp .L9bc72
.L9bc5f:
	lea rbx, [rbp - 256]
	mov rdi, rbx
	call get_player_facing_direction
	vmovsd xmm4, qword ptr [rbx]
.L9bc72:
	vmovss xmm0, dword ptr [rip + portal_saved_direction]
	vbroadcastss xmm5, dword ptr [rip + int_2402b4]
	vmovss xmm3, dword ptr [rip + int_23ff64]
	vmovss xmm1, dword ptr [rip + menu_options_data_2cb5c4]
	vmovaps xmmword ptr [rbp - 64], xmm4
	vmovshdup xmm4, xmm4
	vbroadcastss xmm7, dword ptr [rip + int_240984]
	vmovss xmm8, dword ptr [rip + int_2408bc]
	vmovss xmm9, dword ptr [rip + int_23fe84]
	mov ecx, r15d
	xor eax, eax
	lea r12, [rip + portal_placement_data]
	vmovaps xmmword ptr [rbp - 208], xmm4
	vmovss xmm4, dword ptr [rip + int_23ffc8]
	xor cl, 1
	vxorps xmm6, xmm0, xmm5
	vaddss xmm2, xmm0, xmm3
	vaddss xmm3, xmm1, xmm3
	vxorps xmm5, xmm1, xmm5
	vmovaps xmmword ptr [rbp - 560], xmm6
	vbroadcastss xmm6, dword ptr [rip + int_2402b4]
	vmovaps xmmword ptr [rbp - 544], xmm5
	vmovss dword ptr [rbp - 128], xmm4
.L9bd02:
	cmp rax, 2
	je .L9be3e
	cmp dword ptr [rbp + 4*rax - 304], 0
	je .L9be36
	cmp byte ptr [rax + r12 + 64], 0
	je .L9be36
	vmovss xmm4, dword ptr [rbp - 96]
	vmovss xmm12, dword ptr [r12 + 4*rax + 24]
	vmovss xmm10, dword ptr [r12 + 4*rax + 32]
	vsubss xmm14, xmm4, dword ptr [r12 + 4*rax]
	vmovss xmm4, dword ptr [rbp - 160]
	vsubss xmm11, xmm4, dword ptr [r12 + 4*rax + 8]
	vmulss xmm13, xmm11, xmm10
	vmulss xmm11, xmm11, xmm12
	vfmadd231ss xmm13, xmm14, xmm12
	vfmsub231ss xmm11, xmm10, xmm14
	vandps xmm15, xmm13, xmm7
	vandps xmm14, xmm11, xmm7
	vcmpltss xmm4, xmm15, xmm2
	vcmpltss xmm5, xmm14, xmm3
	vandps xmm4, xmm4, xmm5
	vmovd edx, xmm4
	and edx, 1
	vucomiss xmm15, xmm0
	mov dword ptr [rbp + 4*rax - 336], edx
	setae dl
	or dl, cl
	jne .L9be36
	vucomiss xmm14, xmm1
	jae .L9be36
	vmulss xmm15, xmm10, dword ptr [rbp - 208]
	vfmadd231ss xmm15, xmm12, dword ptr [rbp - 64]
	vucomiss xmm15, dword ptr [rip + int_2403c8]
	jbe .L9bdbe
	vsubss xmm4, xmm0, xmm13
	jmp .L9bdd7
.L9bdbe:
	vucomiss xmm9, xmm15
	vmovaps xmm14, xmm8
	jbe .L9bddc
	vmovaps xmm4, xmmword ptr [rbp - 560]
	vsubss xmm4, xmm4, xmm13
.L9bdd7:
	vdivss xmm14, xmm4, xmm15
.L9bddc:
	vxorps xmm4, xmm12, xmm6
	vmulss xmm4, xmm4, dword ptr [rbp - 208]
	vfmadd132ss xmm10, xmm4, dword ptr [rbp - 64]
	vucomiss xmm10, dword ptr [rip + int_2403c8]
	jbe .L9bdff
	vsubss xmm4, xmm1, xmm11
	jmp .L9be18
.L9bdff:
	vucomiss xmm9, xmm10
	vmovaps xmm12, xmm8
	jbe .L9be1d
	vmovaps xmm4, xmmword ptr [rbp - 544]
	vsubss xmm4, xmm4, xmm11
.L9be18:
	vdivss xmm12, xmm4, xmm10
.L9be1d:
	vmovss xmm5, dword ptr [rbp - 128]
	vminss xmm4, xmm14, xmm12
	mov dword ptr [rbp - 144], eax
	vmaxss xmm5, xmm4, xmm5
	vmovss dword ptr [rbp - 128], xmm5
.L9be36:
	inc rax
	jmp .L9bd02
.L9be3e:
	vmovss xmm0, dword ptr [rbp - 368]
	vmovaps xmm2, xmmword ptr [rbp - 64]
	lea rbx, [rip + preview_object_handles]
	xor r14d, r14d
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd88]
	vmovss dword ptr [rbp - 368], xmm0
.L9be65:
	cmp r14, 2
	je .L9ac24
	cmp dword ptr [rbp + 4*r14 - 304], 0
	je .L9c05a
	test r15b, r15b
	je .L9bee4
	cmp dword ptr [rbp + 4*r14 - 336], 0
	je .L9bf4b
	vmovss xmm0, dword ptr [r12 + 4*r14 + 16]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vsubss xmm0, xmm0, dword ptr [rip + portal_base_height]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm0, dword ptr [rip + int_2403c8]
	jbe .L9c05a
	vmovss xmm0, dword ptr [r12 + 4*r14]
	vmovss xmm1, dword ptr [r12 + 4*r14 + 8]
	vmovss xmm2, dword ptr [r12 + 4*r14 + 24]
	vmovss xmm3, dword ptr [r12 + 4*r14 + 32]
	mov edi, r14d
	call place_portal_beside_player
	jmp .L9c055
.L9bee4:
	cmp byte ptr [r14 + r12 + 64], 0
	je .L9c05a
	cmp dword ptr [rbp + 4*r14 - 336], 0
	je .L9bf11
	vmovss xmm0, dword ptr [rbp - 272]
	vucomiss xmm0, dword ptr [rbp - 384]
	ja .L9c05a
.L9bf11:
	vcvtsi2ss xmm2, xmm7, r14d
	vmovss xmm0, dword ptr [rip + int_2405d4]
	vmovss xmm1, dword ptr [rbp - 160]
	vxorps xmm3, xmm3, xmm3
	mov rdi, rbx
	mov byte ptr [r14 + r12 + 64], 0
	vfmadd213ss xmm2, xmm0, dword ptr [rbp - 368]
	vmovss xmm0, dword ptr [rbp - 96]
	call set_entity_position
	jmp .L9c055
.L9bf4b:
	cmp dword ptr [rbp - 144], 0
	js .L9bf67
	vmovss xmm0, dword ptr [rbp - 128]
	vucomiss xmm0, dword ptr [rip + int_2407dc]
	ja .L9c05a
.L9bf67:
	vmovss xmm5, dword ptr [rip + portal_saved_direction]
	cmp dword ptr [rbp - 144], 0
	vxorps xmm1, xmm1, xmm1
	vaddss xmm0, xmm5, dword ptr [rbp - 128]
	vaddss xmm0, xmm0, dword ptr [rip + int_2400c8]
	js .L9bf8d
	vmovaps xmm1, xmm0
.L9bf8d:
	vmovaps xmm3, xmmword ptr [rbp - 208]
	vmovaps xmm0, xmm1
	vfmadd213ss xmm0, xmm2, dword ptr [rbp - 96]
	cmp byte ptr [r14 + r12 + 64], 0
	vfmadd213ss xmm1, xmm3, dword ptr [rbp - 160]
	je .L9c01a
	vsubss xmm3, xmm1, dword ptr [r12 + 4*r14 + 8]
	vsubss xmm4, xmm0, dword ptr [r12 + 4*r14]
	vmulss xmm3, xmm3, xmm3
	vfmadd231ss xmm3, xmm4, xmm4
	vucomiss xmm3, dword ptr [rip + int_240038]
	ja .L9c01a
	vmovaps xmm3, xmmword ptr [rbp - 208]
	vmovss xmm4, dword ptr [rip + int_240990]
	vmulss xmm3, xmm3, dword ptr [r12 + 4*r14 + 32]
	vfmadd231ss xmm3, xmm2, dword ptr [r12 + 4*r14 + 24]
	vucomiss xmm4, xmm3
	ja .L9c01a
	vmovss xmm3, dword ptr [r12 + 4*r14 + 16]
	vbroadcastss xmm4, dword ptr [rip + int_240984]
	vsubss xmm3, xmm3, dword ptr [rip + portal_base_height]
	vandps xmm3, xmm3, xmm4
	vucomiss xmm3, dword ptr [rip + int_2403c8]
	jbe .L9c032
.L9c01a:
	vmovaps xmm3, xmmword ptr [rbp - 208]
	mov edi, r14d
	call place_portal_beside_player
	vmovss xmm5, dword ptr [rip + portal_saved_direction]
.L9c032:
	cmp dword ptr [rbp - 144], 0
	js .L9c040
	vmovss xmm5, dword ptr [rbp - 128]
.L9c040:
	mov eax, dword ptr [rbp - 144]
	vmovss dword ptr [rbp - 128], xmm5
	cmovs eax, r14d
	mov dword ptr [rbp - 144], eax
.L9c055:
	vmovaps xmm2, xmmword ptr [rbp - 64]
.L9c05a:
	inc r14
	add rbx, 16
	jmp .L9be65
.L9c066:
	mov dword ptr [rbp - 160], 0
.L9c070:
	cmp r15d, 5
	sete byte ptr [rbp - 208]
.L9c07b:
	test r15d, r15d
	jne .L9c18e
	jmp .L9c1c8
.L9c089:
	mov dword ptr [rbp - 160], 0
	jmp .L9bad6
.L9c098:
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc30]
	mov rax, qword ptr [rbp - 96]
	vmovss dword ptr [rip + portal_effect_radius], xmm0
	vmovss xmm0, dword ptr [rax + 68]
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd1c]
	vmovss dword ptr [rip + menu_options_int_2f50b4], xmm0
	vmovss dword ptr [rip + menu_options_int_2f50b0], xmm0
.L9c0c9:
	mov al, 1
	mov dword ptr [rbp - 160], eax
	cmp r15d, 5
	sete byte ptr [rbp - 208]
	jne .L9d57f
	cmp dword ptr [rbp - 100], 0
	mov rbx, qword ptr [rbp - 144]
	je .L9c07b
	lea rsi, [rbp - 528]
	vxorps xmm0, xmm0, xmm0
	vpxor xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	vxorps xmm3, xmm3, xmm3
	mov rdi, rbx
	call offset_point_by_portal_matrix
	lea rbx, [rbp - 80]
	lea rdi, [rbp - 640]
	vxorps xmm0, xmm0, xmm0
	xor esi, esi
	mov rdx, rbx
	call get_portal_exit_position
	vmovss xmm0, dword ptr [rbx + 8]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vmovss dword ptr [rbx + 8], xmm0
	call has_free_script_handle_slots
	test eax, eax
	push 1
	pop rax
	je .L9c16d
	lea rdi, [rbp - 528]
	lea rsi, [rbp - 80]
	push 19
	pop rdx
	lea rcx, [rbp - 336]
	lea r8, [rbp - 496]
	lea r9, [rbp - 192]
	call cast_ray
.L9c16d:
	mov rbx, qword ptr [rbp - 144]
	mov dword ptr [rip + menu_options_int_2f50c0], eax
	mov al, 1
	mov byte ptr [rbp - 208], 1
	mov dword ptr [rbp - 160], eax
	mov al, 1
	mov dword ptr [rbp - 100], eax
.L9c18e:
	test rbx, rbx
	je .L9c1c8
	mov rdi, qword ptr [rbp - 96]
	call is_valid_pointer
	test eax, eax
	je .L9c1c8
	cmp dword ptr [rip + is_menu_open], 0
	jne .L9c1c8
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .L9c1c8
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L9c1c8
	cmp dword ptr [rip + is_menu_shutting_down], 0
	je .L9f17c
.L9c1c8:
	mov rax, qword ptr [rip + portal_render_callback]
	lea rcx, [rip + draw_portal_effect]
	cmp rax, rcx
	jne .L9c1e0
	call clear_render_callback
.L9c1e0:
	and qword ptr [rip + is_glow_line_override_on], 0
.L9c1e8:
	cmp r15d, 3
	jne .L9c1ff
	lea rdi, [rbp - 256]
	call get_entity_from_handle
	mov rbx, rax
	jmp .L9c201
.L9c1ff:
	xor ebx, ebx
.L9c201:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L9c26b
	xor r14d, r14d
	call get_pool_used_size
	mov r15d, eax
.L9c218:
	cmp r15d, r14d
	je .L9c26b
	mov edi, r14d
	call get_pool_object_slot
	test rax, rax
	je .L9c266
	mov rdi, rax
	mov r12, rax
	call is_object_flag_live
	test eax, eax
	je .L9c266
	bt qword ptr [r12 + 32], 54
	jae .L9c266
	cmp dword ptr [r12 + 364], 535772349
	jne .L9c266
	mov eax, dword ptr [r12 + 44]
	cmp eax, dword ptr [rbx + 156]
	jne .L9c266
	and dword ptr [r12 + 692], 0
.L9c266:
	inc r14d
	jmp .L9c218
.L9c26b:
	movsxd rax, dword ptr [rbp - 112]
	lea rcx, [rip + data_27d740]
	lea rdi, [rip + menu_options_long_2f5080]
	mov qword ptr [rbp - 672], rax
	shl rax, 5
	mov rsi, qword ptr [rax + rcx + 24]
	lea rdx, [rcx + rax]
	mov qword ptr [rbp - 64], rdx
	mov qword ptr [rbp - 760], rsi
	call request_model_with_refcount
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	xor r15d, r15d
	vmovaps xmmword ptr [rbp - 128], xmm0
.L9c2b2:
	cmp r15, 8
	je .L9c6ce
	imul rax, r15, 24
	lea rcx, [rip + menu_hint_entry_table]
	cmp byte ptr [rax + rcx + 20], 0
	lea rbx, [rcx + rax]
	je .L9c30a
	cmp byte ptr [rbx + 8], 0
	je .L9c30a
	mov edi, dword ptr [rbx]
	call get_entity_by_script_index
	test rax, rax
	je .L9c30a
	mov r12, rax
	xor eax, eax
	cmp qword ptr [rbp - 144], 0
	mov r14b, 1
	je .L9c312
	cmp byte ptr [r12 + 48], 4
	jne .L9c312
	movzx eax, byte ptr [rbx + 21]
	cmp dword ptr [rbp - 112], eax
	sete al
	jmp .L9c312
.L9c30a:
	xor r14d, r14d
	xor r12d, r12d
	xor eax, eax
.L9c312:
	mov r13b, byte ptr [rbx + 22]
	add r13b, r14b
	mov byte ptr [rbx + 22], r13b
	test al, al
	je .L9c363
	mov rdi, qword ptr [r12 + 56]
	call is_valid_pointer
	test eax, eax
	jne .L9c379
	cmp r13b, 29
	ja .L9c379
	lea rbx, [rbp - 496]
	mov rdi, r12
	mov rsi, rbx
	call get_entity_script_handle
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	mov rdi, rbx
	push 1
	pop rsi
	call set_entity_velocity
	jmp .L9c6c6
.L9c363:
	test r14b, r14b
	je .L9c6a6
.L9c36c:
	mov rdi, r12
	call remove_entity_from_world
	jmp .L9c6a6
.L9c379:
	test r14b, r14b
	je .L9c6a6
	test eax, eax
	je .L9c36c
	vmovaps xmm0, xmmword ptr [rbp - 336]
	movsx r14d, byte ptr [rbx + 23]
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	lea rsi, [rbp - 528]
	vmovaps xmmword ptr [rbp - 528], xmm0
	and qword ptr [rbp - 512], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 192], ymm0
	push 3
	pop rdx
	lea rcx, [rbp - 192]
	vzeroupper
	call call_native_with_result
	vmovaps xmm0, xmmword ptr [rbp - 192]
	lea rdi, [rbp - 640]
	mov esi, r14d
	lea rdx, [rbp - 700]
	vmovaps xmmword ptr [rbp - 752], xmm0
	vmovss xmm0, dword ptr [rip + int_240980]
	call get_portal_exit_position
	mov rsi, qword ptr [rbp - 272]
	mov rdx, qword ptr [rbp - 368]
	lea r13, [rbp - 660]
	lea rcx, [rbp - 752]
	mov rdi, qword ptr [rbp - 112]
	mov r8, r13
	call get_portal_ring_point
	lea rdi, [rbp - 256]
	call get_entity_from_handle
	mov rdi, r13
	mov r14, rax
	mov qword ptr [rbp - 648], r12
	call get_vector_length
	mov rax, qword ptr [r12]
	cmp qword ptr [rax + 376], GAME_CODE_57A760
	jne .L9c36c
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovaps xmm7, xmm0
	vucomiss xmm1, xmm7
	ja .L9c36c
	vmovsd xmm0, qword ptr [rbp - 656]
	vmovss xmm1, dword ptr [rbp - 660]
	vmulss xmm2, xmm0, xmm0
	vmovshdup xmm3, xmm0
	vinsertps xmm6, xmm0, xmm0, 78
	vfmadd231ss xmm2, xmm1, xmm1
	vfmadd231ss xmm2, xmm3, xmm3
	vsqrtss xmm4, xmm2, xmm2
	vxorps xmm2, xmm1, xmmword ptr [rbp - 128]
	vmovlhps xmm2, xmm6, xmm2
	vaddss xmm5, xmm0, xmm4
	vinsertps xmm2, xmm2, xmm5, 48
	vmovaps xmmword ptr [rbp - 80], xmm2
	vmulss xmm2, xmm1, xmm1
	vfmadd231ss xmm2, xmm3, xmm3
	vmulss xmm3, xmm4, dword ptr [rip + int_240a60]
	vfmadd231ss xmm2, xmm5, xmm5
	vsqrtss xmm2, xmm2, xmm2
	vucomiss xmm3, xmm2
	jbe .L9c4df
	vmovss xmm2, dword ptr [rip + int_23fd10]
	mov dword ptr [rbp - 72], 1065353216
.L9c4df:
	vbroadcastss xmm4, xmm7
	vdivss xmm1, xmm1, xmm7
	vxorps xmm3, xmm3, xmm3
	xor eax, eax
	vdivps xmm0, xmm0, xmm4
	vmovss xmm1, xmm3, xmm1
	vshufps xmm0, xmm1, xmm0, 76
	vshufps xmm0, xmm0, xmm0, 120
	vmovaps xmmword ptr [rbp - 720], xmm0
.L9c508:
	cmp rax, 4
	je .L9c523
	vmovss xmm0, dword ptr [rbp + 4*rax - 80]
	vdivss xmm0, xmm0, xmm2
	vmovss dword ptr [rbp + 4*rax - 80], xmm0
	inc rax
	jmp .L9c508
.L9c523:
	lea r13, [rbp - 496]
	mov rdi, r12
	lea rsi, [rbp - 700]
	lea rdx, [rbp - 80]
	vmovaps xmmword ptr [rbp - 736], xmm7
	mov rcx, r13
	call build_world_matrix
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401050
	call rax
	mov rdi, r12
	mov rsi, r13
	push 1
	pop rcx
	mov edx, ecx
	mov r8d, ecx
	mov eax, GAME_CODE_57A760
	call rax
	mov rax, qword ptr [rbp - 64]
	vmovss xmm0, dword ptr [rip + int_2400c4]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	and dword ptr [rsp], 0
	lea rdi, [rbp - 648]
	mov r8, r14
	xor r9d, r9d
	mov edx, dword ptr [rax]
	mov esi, dword ptr [rax + 16]
	mov ecx, dword ptr [rax + 20]
	mov eax, GAME_CODE_23D50E0
	call rax
	mov rax, qword ptr [rbp - 648]
	test rax, rax
	je .L9c611
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_C68B50
	call rax
	test rax, rax
	je .L9c611
	mov rcx, qword ptr [rbp - 648]
	mov r14, rax
	mov eax, GAME_CODE_5480960
	mov edi, dword ptr [rcx + 156]
	call rax
	test rax, rax
	je .L9c622
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rip + int_2405d4]
	mov rdi, rax
	vmovups xmmword ptr [rsp], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 720]
	vmovaps xmm2, xmmword ptr [rbp - 736]
	push 1
	pop rdx
	mov esi, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov eax, GAME_CODE_4453040
	call rax
	jmp .L9c66b
.L9c611:
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401000
	call rax
	jmp .L9c6a6
.L9c622:
	vmovaps xmm0, xmmword ptr [rbp - 720]
	vmovss xmm1, dword ptr [rip + int_2405d4]
	vmovaps xmm2, xmmword ptr [rbp - 736]
	and dword ptr [rsp + 32], 0
	and qword ptr [rsp + 24], 0
	and dword ptr [rsp + 16], 0
	and qword ptr [rsp + 8], 0
	and dword ptr [rsp], 0
	mov rdi, r14
	xor esi, esi
	push 1
	pop rcx
	mov edx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov eax, GAME_CODE_4453430
	call rax
.L9c66b:
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401000
	call rax
	mov rdi, qword ptr [rbp - 648]
	lea r14, [rbp - 224]
	mov rsi, r14
	call get_entity_script_handle
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r14
	push 5
	pop rdx
	push 1
	pop rcx
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
.L9c6a6:
	cmp byte ptr [rbx + 20], 0
	je .L9c6c6
	cmp byte ptr [rbx + 8], 0
	jne .L9c6c2
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rbx + 16]
	cmp eax, 601
	jb .L9c6c6
.L9c6c2:
	mov byte ptr [rbx + 20], 0
.L9c6c6:
	inc r15
	jmp .L9c2b2
.L9c6ce:
	cmp qword ptr [rbp - 144], 0
	mov ecx, dword ptr [rbp - 160]
	je .L9c6e4
	mov eax, ecx
	xor al, 1
	je .L9c6ec
.L9c6e4:
	and qword ptr [rip + portal_effect_center], 0
.L9c6ec:
	mov r15d, dword ptr [rbp - 384]
	mov bl, byte ptr [rbp - 208]
	test byte ptr [rbp - 100], cl
	je .L9c748
	vmovss xmm0, dword ptr [GAME_EB9961C]
	vmovss xmm1, dword ptr [rip + menu_distance_value]
	mov rax, qword ptr [rbp - 64]
	xor r12d, r12d
	vxorps xmm2, xmm2, xmm2
	vsubss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vdivss xmm1, xmm1, dword ptr [rax + 4]
.L9c72b:
	vucomiss xmm2, xmm0
	jb .L9c754
	cmp r12d, 1
	ja .L9c754
	vaddss xmm0, xmm1, xmm0
	inc r12d
	vmovss dword ptr [rip + menu_distance_value], xmm0
	jmp .L9c72b
.L9c748:
	and dword ptr [rip + menu_distance_value], 0
	jmp .L9caa3
.L9c754:
	test r12d, r12d
	vxorps xmm1, xmm1, xmm1
	sete al
	cmp dword ptr [rbp - 112], 1
	vmaxss xmm0, xmm1, xmm0
	vmovss dword ptr [rip + menu_distance_value], xmm0
	sete cl
	or cl, al
	jne .L9c788
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 336]
	call force_portal_entities_opaque
.L9c788:
	vmovss xmm0, dword ptr [rip + int_240764]
	mov rdx, qword ptr [rbp - 112]
	mov eax, 2322928723
	mov ecx, 1706663517
	mov r13d, 2673974399
	cmp edx, 3
	cmove ecx, eax
	cmp edx, 1
	cmovne r13d, ecx
	je .L9c7cb
	vmovss xmm1, dword ptr [rip + int_23fd78]
	vfmadd231ss xmm1, xmm0, dword ptr [rbp - 544]
	vmovss dword ptr [rbp - 100], xmm1
	jmp .L9c7d8
.L9c7cb:
	vmovss xmm0, dword ptr [rip + int_23ff68]
	vmovss dword ptr [rbp - 100], xmm0
.L9c7d8:
	push 1
	pop rax
	mov rcx, qword ptr [rbp - 672]
	shlx rax, rax, rcx
	mov qword ptr [rbp - 160], rax
.L9c7ee:
	test r12d, r12d
	jle .L9caa3
	mov eax, dword ptr [rip + menu_options_int_2f509c]
	xor ecx, ecx
	and eax, 1
	cmp eax, 1
	mov eax, 0
	setae cl
	test bl, bl
	lea r14d, [rcx + rcx - 1]
	mov r15d, r14d
	cmovne r15d, eax
	test byte ptr [rbp - 160], 11
	je .L9c910
	vmovss xmm0, dword ptr [rbp - 100]
	lea rdi, [rbp - 640]
	mov esi, r15d
	lea rdx, [rbp - 192]
	call get_portal_exit_position
	vmovaps ymm0, ymmword ptr [rip + menu_options_block_244ec0]
	mov rax, qword ptr [rbp - 64]
	mov eax, dword ptr [rax]
	vmovups ymmword ptr [rbp - 480], ymm0
	vmovaps xmm0, xmmword ptr [rbp - 256]
	mov qword ptr [rbp - 448], rax
	vmovups xmmword ptr [rbp - 440], xmm0
	push 1
	pop rax
	vmovss xmm0, dword ptr [rbp - 184]
	vmovsd xmm1, qword ptr [rbp - 192]
	mov ecx, 3212836864
	mov qword ptr [rbp - 424], rax
	vmovss xmm2, dword ptr [rip + int_23fd88]
	vbroadcastss xmm3, dword ptr [rip + int_23fd88]
	mov edi, NATIVE_SHOOT_SINGLE_BULLET_BETWEEN_COORDS
	lea rsi, [rbp - 496]
	mov qword ptr [rbp - 416], rcx
	mov qword ptr [rbp - 408], rax
	mov rax, qword ptr [rbp - 272]
	vmovsd qword ptr [rbp - 496], xmm1
	vmovss dword ptr [rbp - 488], xmm0
	and dword ptr [rbp - 484], 0
	vmovsd xmm4, qword ptr [rax]
	vfmadd231ss xmm0, xmm2, dword ptr [rax + 8]
	vfmadd213ps xmm4, xmm3, xmm1
	vmovlps qword ptr [rbp - 480], xmm4
	vmovss dword ptr [rbp - 472], xmm0
	and dword ptr [rbp - 468], 0
	push 12
	pop rdx
	xor ecx, ecx
	vzeroupper
	call call_native_with_result
	jmp .L9c9c4
.L9c910:
	vmovss xmm0, dword ptr [rip + int_240980]
	lea rdi, [rbp - 640]
	mov esi, r15d
	lea rdx, [rbp - 192]
	call get_portal_exit_position
	cmp dword ptr [rip + menu_options_int_2f50c0], 0
	setne al
	test bl, al
	jne .L9ca95
	xor ebx, ebx
.L9c942:
	cmp rbx, 192
	je .L9ca95
	lea rax, [rip + menu_hint_entry_table]
	cmp byte ptr [rbx + rax + 20], 0
	je .L9c963
	add rbx, 24
	jmp .L9c942
.L9c963:
	call has_free_script_handle_slots
	test eax, eax
	je .L9ca95
	mov rsi, qword ptr [rbp - 760]
	lea rax, [rip + menu_hint_entry_table]
	lea rdi, [rbp - 192]
	lea rdx, [rax + rbx]
	call probe_for_ground_or_obstacle
	test eax, eax
	js .L9ca95
	lea rcx, [rip + menu_hint_entry_table]
	mov byte ptr [rbx + rcx + 20], 1
	mov byte ptr [rbx + rcx + 22], 0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rbx + rcx + 16], eax
	mov rax, qword ptr [rbp - 112]
	mov byte ptr [rbx + rcx + 21], al
	mov byte ptr [rbx + rcx + 23], r15b
	mov bl, byte ptr [rbp - 208]
.L9c9c4:
	vmovss xmm0, dword ptr [GAME_EB9961C]
	test bl, bl
	jne .L9ca80
	vmovss xmm1, dword ptr [rip + int_240764]
	mov esi, r14d
	lea r14, [rbp - 496]
	lea rdi, [rbp - 640]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 544]
	mov rdx, r14
	call get_portal_exit_position
	mov rax, qword ptr [rbp - 272]
	vmovss xmm1, dword ptr [rax + 4]
	vmovss xmm2, dword ptr [rax]
	vmovss xmm0, dword ptr [rax + 8]
	vmovss dword ptr [rbp - 720], xmm1
	vmulss xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 672], xmm2
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm1, xmm1, xmm1
	call atan2_approx
	vxorps xmm0, xmm0, xmmword ptr [rbp - 128]
	vmovss xmm1, dword ptr [rbp - 672]
	vmovaps xmmword ptr [rbp - 736], xmm0
	vmovss xmm0, dword ptr [rbp - 720]
	call atan2_approx
	vmovaps xmm1, xmmword ptr [rbp - 736]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovaps xmm2, xmm0
	vxorps xmm0, xmm0, xmm0
	mov edi, 3057138200
	mov esi, r13d
	mov rdx, r14
	call start_effect_when_loaded
.L9ca80:
	inc dword ptr [rip + menu_options_int_2f509c]
	mov r15d, dword ptr [rbp - 384]
	dec r12d
	jmp .L9c7ee
.L9ca95:
	and dword ptr [rip + menu_distance_value], 0
	mov r15d, dword ptr [rbp - 384]
.L9caa3:
	xor ebx, ebx
	test r15d, r15d
	je .L9cb0b
	cmp dword ptr [rip + is_menu_open], 0
	jne .L9caf4
	cmp dword ptr [rip + is_spooner_camera_active], 0
	jne .L9caf4
	xor eax, eax
	cmp dword ptr [rbp - 112], 0
	setne al
	xor ecx, ecx
	cmp dword ptr [rip + menu_options_int_2f4aa4], 0
	setne cl
	shl ecx, 10
	lea eax, [rcx + 4*rax]
	xor ecx, ecx
	cmp dword ptr [rip + menu_options_int_2f4ab8], 0
	setne cl
	or eax, dword ptr [rip + weapon_effect_flags]
	shl ecx, 11
	or eax, ecx
	mov dword ptr [rip + weapon_effect_flags], eax
.L9caf4:
	cmp dword ptr [rip + menu_options_int_2f4aa4], 0
	je .L9cb0b
	mov eax, 266
	bextr ebx, dword ptr [rbp - 560], eax
.L9cb0b:
	test ebx, ebx
	je .L9cb70
	cmp dword ptr [rip + menu_options_int_2f4e08], 0
	jne .L9cb70
	movzx eax, byte ptr [rip + left_stick_x]
	vmovss xmm1, dword ptr [rip + int_2403d8]
	mov ecx, 128
	lea rdi, [rbp - 336]
	add eax, -128
	vcvtsi2ss xmm0, xmm15, eax
	movzx eax, byte ptr [rip + left_stick_y]
	sub ecx, eax
	vdivss xmm0, xmm0, xmm1
	vmulss xmm2, xmm0, dword ptr [rip + int_2407dc]
	vcvtsi2ss xmm0, xmm15, ecx
	vdivss xmm0, xmm0, xmm1
	vxorps xmm1, xmm1, xmm1
	vmulss xmm3, xmm0, dword ptr [rip + int_24055c]
	vmovss xmm0, dword ptr [rip + int_24033c]
	call spin_vehicle
.L9cb70:
	mov dword ptr [rip + menu_options_int_2f4e08], ebx
	mov ecx, 267
	cmp dword ptr [rip + menu_options_int_2f4ab8], 0
	setne al
	bextr ecx, dword ptr [rbp - 560], ecx
	and cl, r15b
	and cl, al
	cmp cl, 1
	jne .L9cbcd
	mov eax, dword ptr [rip + menu_options_int_2f4ab8]
	cdq
	push 5
	pop rcx
	idiv ecx
	mov rbx, qword ptr [rbp - 144]
	mov esi, edx
	xor eax, eax
	cmp edx, 2
	sete cl
	and esi, -3
	cmp esi, 1
	je .L9cbde
	mov al, cl
	lea rsi, [rip + menu_options_data_242fa8]
	vmovss xmm0, dword ptr [rsi + 4*rax]
	jmp .L9cbe6
.L9cbcd:
	mov rbx, qword ptr [rbp - 144]
	test r15d, r15d
	jne .L9cc4a
	jmp .L9cc82
.L9cbde:
	vmovss xmm0, dword ptr [rip + int_24091c]
.L9cbe6:
	xor eax, eax
	xor ecx, ecx
	cmp edx, 3
	mov rsi, qword ptr [rbp - 680]
	vmovss xmm1, dword ptr [rip + int_24033c]
	vbroadcastss xmm2, dword ptr [rip + int_23fc0c]
	lea rdi, [rbp - 336]
	setl al
	cmovge rsi, qword ptr [rbp - 272]
	setge cl
	shl eax, 4
	vsubss xmm0, xmm0, dword ptr [rbx + rax + 72]
	lea rax, [rip + menu_options_data_243218]
	vmulss xmm0, xmm0, dword ptr [rax + 4*rcx]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23fc0c]
	vblendvps xmm0, xmm1, xmm2, xmm0
	push 1
	pop rdx
	call transform_velocity_through_portal
.L9cc4a:
	mov eax, dword ptr [rip + menu_options_int_2f4e98]
	or eax, dword ptr [rip + menu_options_int_2f4ab4]
	je .L9cc82
	cmp dword ptr [rip + menu_options_int_2f4ab4], 0
	vxorps xmm0, xmm0, xmm0
	je .L9cc6d
	vmovss xmm0, dword ptr [rip + int_2405d4]
.L9cc6d:
	mov rsi, qword ptr [rbp - 368]
	lea rdi, [rbp - 336]
	xor edx, edx
	call transform_velocity_through_portal
.L9cc82:
	cmp dword ptr [rip + menu_options_int_2f4ab4], 0
	mov edx, dword ptr [rip + menu_options_int_2f4ac8]
	setne al
	and al, r15b
	movzx eax, al
	mov dword ptr [rip + menu_options_int_2f4e98], eax
	test edx, edx
	je .L9cd6a
	test r15d, r15d
	je .L9cd63
	mov rax, qword ptr [rbp - 336]
	cmp rax, qword ptr [rip + menu_options_block_2f4ad8]
	jne .L9cd63
	mov rcx, qword ptr [rbp - 328]
	cmp rcx, qword ptr [rip + menu_options_data_2f4ae0]
	jne .L9cd63
	dec edx
	mov dword ptr [rip + menu_options_int_2f4ac8], edx
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 20
	pop rsi
	push 40
	pop rdi
	cmove edi, esi
	cmp edx, edi
	jae .L9cd6a
	vmovss xmm0, dword ptr [rip + menu_options_long_2f4acc]
	vmovss xmm1, dword ptr [rip + menu_options_data_2f4ad0]
	vmovss xmm2, dword ptr [rip + menu_options_int_2f4ad4]
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm0, xmm3
	jne .L9cd27
	jp .L9cd27
	vucomiss xmm1, xmm3
	jne .L9cd27
	jp .L9cd27
	vucomiss xmm2, xmm3
	jne .L9cd27
	jnp .L9cd6a
.L9cd27:
	mov qword ptr [rbp - 496], rax
	xor eax, eax
	mov qword ptr [rbp - 488], rcx
.L9cd37:
	cmp rax, 3
	je .L9eb1a
	vmulss xmm3, xmm1, dword ptr [rbx + 4*rax + 64]
	vfmadd231ss xmm3, xmm0, dword ptr [rbx + 4*rax + 80]
	vfmadd231ss xmm3, xmm2, dword ptr [rbx + 4*rax + 96]
	vmovss dword ptr [rbp + 4*rax - 192], xmm3
	inc rax
	jmp .L9cd37
.L9cd63:
	and dword ptr [rip + menu_options_int_2f4ac8], 0
.L9cd6a:
	cmp dword ptr [rip + menu_options_block_2f4e50], 0
	je .L9cf4c
	vmovss xmm0, dword ptr [rbp - 352]
	vmovss xmm1, dword ptr [rbp - 348]
	lea r14, [rbp - 192]
	vsubss xmm0, xmm0, dword ptr [rip + menu_saved_position_two]
	vsubss xmm1, xmm1, dword ptr [rip + menu_options_data_2f4e74]
	mov rdi, r14
	vmovss dword ptr [rbp - 64], xmm0
	vmovss dword ptr [rbp - 160], xmm1
	call get_waypoint_position
	mov r15d, dword ptr [rip + menu_options_int_2f4abc]
	vmovss xmm0, dword ptr [r14]
	vmovss xmm1, dword ptr [r14 + 4]
	cmp dword ptr [rip + menu_options_block_2f4e50], 1
	mov ebx, eax
	mov al, 1
	vsubss xmm2, xmm0, dword ptr [rip + menu_saved_position_two]
	vsubss xmm3, xmm1, dword ptr [rip + menu_options_data_2f4e74]
	jne .L9cec1
	vmovss xmm1, dword ptr [rbp - 348]
	vmovss xmm0, dword ptr [rbp - 352]
	vmovss xmm4, dword ptr [rip + int_2403d0]
	mov esi, 180
	mov r8d, 360
	mov edi, 360
	vsubss xmm1, xmm1, dword ptr [rip + menu_options_data_2f4e7c]
	vsubss xmm0, xmm0, dword ptr [rip + menu_options_data_2f4e78]
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov edx, dword ptr [rip + menu_options_data_2f4e58]
	sub ecx, edx
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov r9d, dword ptr [rip + menu_frame_counter]
	cmove r8d, esi
	vmulss xmm1, xmm1, xmm1
	cmp ecx, r8d
	seta r8b
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm4, xmm1
	seta cl
	sub r9d, edx
	and cl, r8b
	cmp dword ptr [rip + is_frame_rate_high], 0
	cmove edi, esi
	cmp r9d, edi
	jbe .L9ce74
	mov dword ptr [rip + menu_options_block_2f4e50], 2
.L9ce74:
	test cl, cl
	je .L9cec1
	lea rdi, [rip + aAutoDriveTheGa]
	vmovss dword ptr [rbp - 208], xmm2
	vmovss dword ptr [rbp - 112], xmm3
	call translate_text
	lea r14, [rip + menu_hint_text]
	lea rsi, [rip + menu_hint_entry_table]
	mov rdx, rax
	mov rdi, r14
	call expand_button_names_to_icons
	mov rdi, r14
	call set_game_text_translated
	vmovss xmm3, dword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rbp - 208]
	xor eax, eax
.L9cec1:
	test r15d, r15d
	setne cl
	and cl, al
	mov rax, qword ptr [rip + menu_saved_position_one]
	test byte ptr [rbp - 384], cl
	je .L9cfa7
	mov rcx, qword ptr [rip + menu_options_data_2f4e68]
	cmp qword ptr [rbp - 256], rax
	jne .L9cfae
	cmp qword ptr [rbp - 248], rcx
	jne .L9cfae
	test ebx, ebx
	je .L9cfae
	vmulss xmm0, xmm3, xmm3
	mov rbx, qword ptr [rbp - 144]
	vfmadd213ss xmm2, xmm2, xmm0
	vucomiss xmm2, dword ptr [rip + int_23ffe0]
	ja .L9cfb5
	vmovss xmm0, dword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rip + int_23ffe0]
	vmulss xmm0, xmm0, xmm0
	vfmadd213ss xmm1, xmm1, xmm0
	vucomiss xmm2, xmm1
	ja .L9cfb5
	jmp .L9d021
.L9cf4c:
	cmp dword ptr [rip + menu_options_int_2f4abc], 0
	je .L9d2c6
	test r15d, r15d
	je .L9d3da
	lea rsi, [rbp - 256]
	push 2
	pop rdx
	mov edi, NATIVE_GET_SEAT_PED_IS_USING
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	cmp eax, -1
	jne .L9d3e3
	lea rdi, [rbp - 192]
	call get_waypoint_position
	test eax, eax
	jne .L9d411
	lea rdi, [rip + aSetAWaypointFi]
	jmp .L9d3ea
.L9cfa7:
	mov rcx, qword ptr [rip + menu_options_data_2f4e68]
.L9cfae:
	mov rbx, qword ptr [rbp - 144]
.L9cfb5:
	vmovaps ymm0, ymmword ptr [rip + block_244a20]
	mov qword ptr [rbp - 496], rax
	mov qword ptr [rbp - 488], rcx
	lea rdi, [rip + menu_saved_position_one]
	vmovups ymmword ptr [rbp - 480], ymm0
	and qword ptr [rbp - 448], 0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L9d005
	lea rsi, [rbp - 496]
	push 7
	pop rdx
	mov edi, NATIVE_CLEAR_PED_TASKS_ADVANCED
	xor ecx, ecx
	call call_native_with_result
.L9d005:
	test r15d, r15d
	je .L9d01a
	mov dword ptr [rip + menu_options_int_2f4abc], 0
	inc dword ptr [rip + game_native_call_count]
.L9d01a:
	and dword ptr [rip + menu_options_block_2f4e50], 0
.L9d021:
	mov r15d, dword ptr [rbp - 384]
.L9d028:
	mov eax, dword ptr [rip + menu_options_int_2f4ab0]
	cmp eax, dword ptr [rip + spawn_offset_value_a]
	je .L9d17d
	mov r14d, dword ptr [rip + menu_options_int_2f4ab0]
	lea rdi, [rip + menu_spawned_entity]
	and r14d, 3
	call get_entity_from_handle
	test rax, rax
	je .L9d073
	lea rsi, [rip + menu_spawned_entity]
	push 4
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_DETACH_ENTITY
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
.L9d073:
	test r14d, r14d
	setne al
	test r15b, al
	je .L9d13e
	lea rdi, [rip + menu_spawned_entity]
	call get_entity_from_handle
	cmp rax, rbx
	jne .L9d09f
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + menu_spawned_entity], xmm0
.L9d09f:
	lea rdi, [rip + menu_spawned_entity]
	call get_entity_from_handle
	test rax, rax
	je .L9d325
.L9d0b4:
	lea rdi, [rip + menu_spawned_entity]
	call get_entity_from_handle
	test rax, rax
	je .L9d14c
	mov rdi, qword ptr [rbp - 96]
	call is_valid_pointer
	test eax, eax
	je .L9d14c
	mov rax, qword ptr [rbp - 96]
	vmovups xmm2, xmmword ptr [rip + menu_spawned_entity]
	vmovaps xmm3, xmmword ptr [rbp - 336]
	vmovss xmm1, dword ptr [rax + 68]
	vmovss xmm0, dword ptr [rax + 72]
	vmovaps xmmword ptr [rbp - 480], xmm3
	vmovaps xmmword ptr [rbp - 496], xmm2
	or qword ptr [rbp - 464], -1
	push 40
	pop rax
.L9d10f:
	and qword ptr [rbp + rax - 496], 0
	add rax, 8
	cmp rax, 112
	jne .L9d10f
	cmp r14d, 1
	jne .L9d58b
	vaddss xmm1, xmm1, dword ptr [rip + int_2407dc]
	vxorps xmm1, xmm1, xmmword ptr [rbp - 128]
	jmp .L9eb5b
.L9d13e:
	test r14d, r14d
	je .L9d160
	lea rdi, [rip + aGetInAVehicleF]
	jmp .L9d153
.L9d14c:
	lea rdi, [rip + aNoCarWithin20M]
.L9d153:
	call translate_text
	mov rdi, rax
	call set_game_text_translated
.L9d160:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + menu_spawned_entity], xmm0
	mov dword ptr [rip + menu_options_int_2f4ab0], 0
	and dword ptr [rip + spawn_offset_value_a], 0
.L9d17d:
	cmp dword ptr [rip + is_weapon_effect_object_on], 0
	je .L9d23d
	cmp dword ptr [rip + menu_options_long_2f4aec], 0
	lea rbx, [rip + aComeToMeCancel]
	je .L9d249
.L9d19e:
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call cancel_weapon_effect_state
	mov eax, dword ptr [rip + is_weapon_effect_object_on]
.L9d1b4:
	and dword ptr [rip + menu_options_long_2f4aec], 0
	test eax, eax
	je .L9d8b0
	cmp eax, 1
	jne .L9d5ed
	mov rax, qword ptr [rip + weapon_effect_model_request]
	lea rsi, [rbp - 192]
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 496]
	vmovups ymmword ptr [rbx], ymm0
	mov qword ptr [rsi], rax
	mov eax, dword ptr [rip + menu_options_int_2f4b28]
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	test byte ptr [rbx], 1
	je .L9d2d2
	movabs rsi, 5499580397290095684
	mov edi, NATIVE_HAS_MODEL_LOADED
	call call_native_one_argument
	test eax, eax
	je .L9d2d2
	mov dword ptr [rip + is_weapon_effect_object_on], 2
	jmp .L9d319
.L9d23d:
	and dword ptr [rip + menu_options_long_2f4aec], 0
	jmp .L9d8b0
.L9d249:
	lea rdi, [rip + weapon_effect_target]
	call get_entity_from_handle
	test rax, rax
	je .L9d293
	mov eax, dword ptr [rip + is_weapon_effect_object_on]
	cmp eax, 2
	jne .L9d1b4
	mov eax, dword ptr [rip + menu_options_data_2f4af0]
	mov ecx, 600
	mov edx, 1200
	inc eax
	mov dword ptr [rip + menu_options_data_2f4af0], eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	cmove edx, ecx
	cmp eax, edx
	jbe .L9d5e6
.L9d293:
	cmp dword ptr [rip + menu_options_long_2f4aec], 0
	jne .L9d19e
	lea rdi, [rip + weapon_effect_target]
	call get_entity_from_handle
	test rax, rax
	lea rax, [rip + aComeToMeTheCar]
	lea rbx, [rip + aComeToMeTimedO]
	cmove rbx, rax
	jmp .L9d19e
.L9d2c6:
	and dword ptr [rip + menu_options_data_2f4e5c], 0
	jmp .L9d028
.L9d2d2:
	mov eax, dword ptr [rip + menu_options_data_2f4af0]
	mov ecx, 300
	mov edx, 600
	inc eax
	mov dword ptr [rip + menu_options_data_2f4af0], eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	cmove edx, ecx
	cmp eax, edx
	jbe .L9d30c
	lea rdi, [rip + aComeToMeTheDri]
	call translate_text
	mov rdi, rax
	call cancel_weapon_effect_state
.L9d30c:
	cmp dword ptr [rip + is_weapon_effect_object_on], 2
	jne .L9d8b0
.L9d319:
	and dword ptr [rip + menu_options_data_2f4af0], 0
	jmp .L9d8b0
.L9d325:
	mov r8, qword ptr [rbp - 144]
	lea rdi, [rbp - 352]
	lea rsi, [rbp - 192]
	lea rcx, [rbp - 528]
	vxorps xmm0, xmm0, xmm0
	xor edx, edx
	xor r9d, r9d
	call find_nearest_vehicle
	test rax, rax
	je .L9d0b4
	mov rbx, rax
	mov al, byte ptr [rax + 250]
	add al, -12
	cmp al, 3
	jb .L9d0b4
	mov rdi, rbx
	call is_entity_excluded_from_effects
	test eax, eax
	je .L9d0b4
	mov rdi, rbx
	call is_entity_in_attached_list
	test eax, eax
	jne .L9d0b4
	vmovss xmm1, dword ptr [rbp - 188]
	vmovss xmm0, dword ptr [rbp - 192]
	vmovss xmm2, dword ptr [rip + int_23ffe0]
	vsubss xmm1, xmm1, dword ptr [rbp - 348]
	vsubss xmm0, xmm0, dword ptr [rbp - 352]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	jbe .L9d0b4
	lea rsi, [rip + menu_spawned_entity]
	mov rdi, rbx
	call get_entity_script_handle
	jmp .L9d0b4
.L9d3da:
	lea rdi, [rip + aGetInAVehicleF]
	jmp .L9d3ea
.L9d3e3:
	lea rdi, [rip + aOnlyFromTheDri]
.L9d3ea:
	call translate_text
	test rax, rax
	je .L9d411
	mov rdi, rax
	call set_game_text_translated
	mov dword ptr [rip + menu_options_int_2f4abc], 0
	inc dword ptr [rip + game_native_call_count]
	jmp .L9d028
.L9d411:
	mov eax, dword ptr [rip + menu_options_data_2f4e5c]
	test eax, eax
	je .L9d59e
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 30
	pop rax
	push 15
	pop rdx
	cmove eax, edx
	cmp ecx, eax
	jb .L9d028
	call has_free_task_slots
	test eax, eax
	je .L9d028
	vmovss xmm2, dword ptr [rbp - 344]
	vmovsd xmm0, qword ptr [rbp - 192]
	and dword ptr [rip + menu_options_data_2f4e5c], 0
	lea rbx, [rbp - 528]
	vaddss xmm2, xmm2, dword ptr [rip + int_23fd8c]
	mov rdi, rbx
	vmovshdup xmm1, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	call get_ground_height_at
	vmovaps xmm2, xmmword ptr [rbp - 256]
	vmovaps xmm3, xmmword ptr [rbp - 336]
	vmovss xmm0, dword ptr [rbx]
	vmovss xmm1, dword ptr [rbp - 344]
	vmovaps xmmword ptr [rbp - 480], xmm3
	vmovaps xmmword ptr [rbp - 496], xmm2
	push 32
	pop rcx
.L9d4b2:
	and qword ptr [rbp + rcx - 496], 0
	add rcx, 8
	cmp rcx, 104
	jne .L9d4b2
	cmp eax, 2
	je .L9d4ce
	vmovaps xmm0, xmm1
.L9d4ce:
	vmovaps xmm1, xmmword ptr [rbp - 64]
	lea rsi, [rbp - 496]
	vmovlps qword ptr [rsi + 32], xmm1
	vmovss dword ptr [rsi + 40], xmm0
	vmovaps ymm0, ymmword ptr [rip + menu_options_block_244e20]
	and dword ptr [rsi + 44], 0
	mov qword ptr [rsi + 80], 1092616192
	vmovups ymmword ptr [rsi + 48], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rsi + 88], xmm0
	push 13
	pop rdx
	mov edi, NATIVE_TASK_VEHICLE_DRIVE_TO_DESTINATION
	xor ecx, ecx
	vzeroupper
	call call_native_with_result
	mov dword ptr [rip + menu_options_block_2f4e50], 1
	lea rdi, [rip + aAutoDriveOnHan]
	mov eax, dword ptr [rip + menu_options_int_2f4abc]
	vmovaps xmm0, xmmword ptr [rbp - 256]
	mov dword ptr [rip + menu_options_data_2f4e54], eax
	vmovaps xmmword ptr [rip + menu_saved_position_one], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovhps xmm0, xmm0, qword ptr [rbp - 352]
	vmovaps xmmword ptr [rip + menu_saved_position_two], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + menu_options_data_2f4e58], eax
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rbx, qword ptr [rbp - 144]
	jmp .L9d028
.L9d57f:
	mov rbx, qword ptr [rbp - 144]
	jmp .L9c07b
.L9d58b:
	cmp r14d, 3
	je .L9eb53
	vxorps xmm1, xmm1, xmm1
	jmp .L9eb5b
.L9d59e:
	vmovaps xmm0, xmmword ptr [rbp - 256]
	vmovaps xmm1, xmmword ptr [rbp - 336]
	lea rsi, [rbp - 496]
	vmovaps xmmword ptr [rsi + 16], xmm1
	vmovaps xmmword ptr [rsi], xmm0
	or qword ptr [rsi + 32], -1
	push 5
	pop rdx
	mov edi, NATIVE_SET_PED_INTO_VEHICLE
	xor ecx, ecx
	call call_native_with_result
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
	mov dword ptr [rip + menu_options_data_2f4e5c], eax
	jmp .L9d028
.L9d5e6:
	and dword ptr [rip + menu_options_long_2f4aec], 0
.L9d5ed:
	mov edi, GAME_E0DBCB0
	movabs r14, 5499580397290095684
	call read_game_global_pointer
	lea rdi, [rip + weapon_effect_target]
	mov r15, rax
	call get_entity_from_handle
	mov rdi, r14
	mov rbx, rax
	call find_item_table_index
	mov r12d, eax
	mov eax, dword ptr [rip + is_weapon_effect_object_on]
	cmp eax, 2
	jne .L9d788
	call has_free_task_slots
	test eax, eax
	je .L9d782
	mov rdi, rbx
	call is_entity_vehicle
	test eax, eax
	je .L9d782
	test r15, r15
	setne al
	test r12d, r12d
	setne cl
	and cl, al
	cmp cl, 1
	jne .L9d87b
	mov rdi, rbx
	xor esi, esi
	call get_vehicle_seat_occupant
	cmp eax, 131071
	jne .L9d87b
	lea r13, [rbp - 192]
	mov rdi, rbx
	mov rsi, r13
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbx + 120]
	vbroadcastss xmm2, dword ptr [rip + int_2403f8]
	lea rcx, [rip + weapon_effect_model_request]
	mov rdx, r15
	mov edi, r12d
	mov rsi, r13
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	mov r15, rcx
	vmovss dword ptr [r13 + 8], xmm0
	vmovsd xmm0, qword ptr [rbx + 64]
	vmovsd xmm1, qword ptr [r13]
	vfmadd213ps xmm2, xmm0, xmm1
	vmovlps qword ptr [r13], xmm2
	call create_explosion
	mov rbx, rax
	mov eax, GAME_CODE_2EEE7D0
	mov rdi, r15
	call rax
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	mov rsi, r14
	call call_native_one_argument
	mov dword ptr [rip + is_weapon_effect_object_on], 3
	test rbx, rbx
	je .L9f3a8
	lea r14, [rip + weapon_effect_entity]
	mov rdi, rbx
	mov rsi, r14
	call get_entity_script_handle
	vmovups ymm0, ymmword ptr [rip + weapon_effect_entity]
	lea rsi, [rbp - 496]
	vmovups ymmword ptr [rsi], ymm0
	or qword ptr [rsi + 32], -1
	push 5
	pop rdx
	mov edi, NATIVE_SET_PED_INTO_VEHICLE
	xor ecx, ecx
	vzeroupper
	call call_native_with_result
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov rsi, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and dword ptr [rip + menu_options_data_2f4af0], 0
	mov eax, 4294966296
	add eax, dword ptr [rip + menu_frame_counter]
	mov r15d, dword ptr [rbp - 384]
	mov dword ptr [rip + menu_action_repeat_at], eax
	mov dword ptr [rip + menu_options_long_2f4b18], 1315859240
	jmp .L9d8b0
.L9d782:
	mov eax, dword ptr [rip + is_weapon_effect_object_on]
.L9d788:
	mov r15d, dword ptr [rbp - 384]
	cmp eax, 3
	jne .L9d8b0
	mov eax, dword ptr [rip + menu_options_data_2f4af0]
	inc eax
	mov dword ptr [rip + menu_options_data_2f4af0], eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 30
	pop rcx
	push 15
	pop rsi
	cmovne esi, ecx
	xor edx, edx
	div esi
	test edx, edx
	jne .L9d8b0
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 192]
	call get_ped_vehicle
	lea r14, [rbp - 528]
	mov rdi, rbx
	mov rsi, r14
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r14]
	vmovss xmm2, dword ptr [r14 + 4]
	vmovsd xmm1, qword ptr [rbp - 776]
	lea rdi, [rip + weapon_effect_entity]
	vmovss dword ptr [rbp - 128], xmm0
	vmovss dword ptr [rbp - 160], xmm2
	vmovaps xmmword ptr [rbp - 64], xmm1
	call get_entity_from_handle
	vmovaps xmm3, xmmword ptr [rbp - 64]
	test rax, rax
	je .L9d872
	vmovss xmm1, dword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rbp - 128]
	vmovshdup xmm0, xmm3
	vmovss xmm4, dword ptr [rip + int_240458]
	vsubss xmm1, xmm1, xmm0
	vsubss xmm2, xmm2, xmm3
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm4, xmm1
	ja .L9d872
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov eax, 2700
	mov ecx, 5400
	cmove ecx, eax
	cmp dword ptr [rip + menu_options_data_2f4af0], ecx
	jbe .L9efbe
.L9d872:
	xor edi, edi
	call cancel_weapon_effect_state
	jmp .L9d8b0
.L9d87b:
	mov rdi, rbx
	xor esi, esi
	call get_vehicle_seat_occupant
	cmp eax, 131071
	lea rax, [rip + aComeToMeNoDriv]
	lea rdi, [rip + aSomeoneIsDrivi]
	cmove rdi, rax
.L9d89c:
	call translate_text
	mov rdi, rax
	call cancel_weapon_effect_state
	mov r15d, dword ptr [rbp - 384]
.L9d8b0:
	mov eax, dword ptr [rip + menu_options_int_2f4aa0]
	push 45
	pop r14
	test r15d, r15d
	je .L9d8d0
	test eax, eax
	je .L9d8d0
	cmp dword ptr [rip + menu_options_int_2f4a64], 0
	je .L9db3e
.L9d8d0:
	cmp dword ptr [rip + is_frame_rate_high], 0
	je .L9d8e5
	test dword ptr [rip + menu_frame_counter], 1
	je .L9d930
.L9d8e5:
	mov eax, dword ptr [rip + menu_options_int_2f4aa0]
	vxorps xmm0, xmm0, xmm0
	test r15d, r15d
	je .L9d928
	test eax, eax
	je .L9d928
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + menu_options_int_2f4df8]
	xor ecx, ecx
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne cl
	lea ecx, [rcx + 2*rcx + 3]
	cmp eax, ecx
	ja .L9d920
	vmovss dword ptr [rbp - 544], xmm0
.L9d920:
	vmovss xmm0, dword ptr [rbp - 544]
.L9d928:
	vmovss dword ptr [rip + menu_options_int_2f4df4], xmm0
.L9d930:
	cmp dword ptr [rip + is_player_control_blocked], 0
	je .L9d951
	cmp dword ptr [rip + menu_options_block_2f4e34], 0
	je .L9d951
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
	mov dword ptr [rip + menu_options_block_2f4e34], eax
.L9d951:
	lea r15, [rip + menu_options_block_2f4e34]
	xor ebx, ebx
.L9d95a:
	cmp rbx, 2
	je .L9d99a
	mov eax, dword ptr [r15]
	test eax, eax
	je .L9d991
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L9d98a
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 90
	pop rax
	cmove eax, r14d
	cmp ecx, eax
	jle .L9d991
.L9d98a:
	mov edi, ebx
	call restore_entity_alpha
.L9d991:
	inc rbx
	add r15, 24
	jmp .L9d95a
.L9d99a:
	vzeroupper
	call update_weapon_effects
	call update_world_options
	call update_spawned_particle_effects
	call update_scripted_cameras
	vpxor xmm0, xmm0, xmm0
	movabs rax, 4575657221408423936
	vmovdqu ymmword ptr [rbp - 496], ymm0
	mov qword ptr [rbp - 336], rax
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L9d9fb
	cmp dword ptr [rip + menu_options_int_2f4be4], 0
	jne .L9df78
	mov dword ptr [rip + menu_options_int_2f4be4], 1
	vzeroupper
	call reset_gun_effect_state
	jmp .L9df78
.L9d9fb:
	and dword ptr [rip + menu_options_int_2f4be4], 0
	lea rdi, [rbp - 640]
	lea rsi, [rbp - 192]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L9df78
	lea rdi, [rbp - 336]
	call get_player_facing_direction
	lea rbx, [rbp - 496]
	lea rdi, [rbp - 640]
	mov rsi, rbx
	call get_ped_vehicle
	mov rdi, rbx
	call get_entity_from_handle
	lea rdi, [rip + data_2f4bc0]
	mov rbx, rax
	call get_entity_from_handle
	mov r14, rax
	mov eax, dword ptr [rip + menu_options_data_2f4bdc]
	test eax, eax
	je .L9dae0
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, eax
	js .L9dae0
	and dword ptr [rip + menu_options_data_2f4bdc], 0
	test r14, r14
	setne al
	cmp r14, rbx
	sete cl
	and cl, al
	cmp cl, 1
	jne .L9dae0
	lea rsi, [rbp - 640]
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_VISIBLE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L9dae0
	call release_gun_held_entity
	lea r15, [rip + aDisguiseHidMeT]
	mov dword ptr [rip + int_2f4be8], 0
	mov rdi, r15
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, r15
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L9dae0:
	mov rax, qword ptr [rip + menu_options_data_2f4bc8]
	or rax, qword ptr [rip + data_2f4bc0]
	cmp dword ptr [rip + int_2f4be8], 0
	je .L9db2b
	test rax, rax
	je .L9dc68
	test r14, r14
	je .L9db17
	test rbx, rbx
	je .L9dc86
	cmp rbx, r14
	je .L9dc86
.L9db17:
	call release_gun_held_entity
	mov dword ptr [rip + int_2f4be8], 0
	jmp .L9dd36
.L9db2b:
	test rax, rax
	je .L9dd36
	call release_gun_held_entity
	jmp .L9dd36
.L9db3e:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + menu_options_int_2f4dfc]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 90
	pop rcx
	cmove ecx, r14d
	cmp eax, ecx
	jbe .L9d8d0
	vmovss xmm0, dword ptr [rip + menu_options_int_2f4df4]
	vucomiss xmm0, dword ptr [rip + int_240a0c]
	jbe .L9d8d0
	vsubss xmm0, xmm0, dword ptr [rbp - 544]
	vucomiss xmm0, dword ptr [rip + int_23fe10]
	jbe .L9d8d0
	mov rdi, qword ptr [rbp - 96]
	call is_valid_pointer
	test eax, eax
	je .L9d8d0
	mov rax, qword ptr [rbp - 96]
	lea rbx, [rbp - 496]
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 336]
	vmovss xmm0, dword ptr [rax + 68]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff68]
	vmovaps xmmword ptr [rbp - 64], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + menu_options_int_2f4dfc], eax
	vzeroupper
	call force_portal_entities_opaque
	mov rcx, qword ptr [rbp - 688]
	mov rax, qword ptr [rbp - 144]
	vmovaps xmm3, xmmword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 352]
	vmovss xmm2, dword ptr [rcx]
	vmovss xmm0, dword ptr [rax + 88]
	vinsertps xmm2, xmm2, dword ptr [rax + 84], 16
	vfmadd213ss xmm0, xmm3, dword ptr [rbp - 344]
	vbroadcastss xmm3, xmm3
	vfmadd213ps xmm3, xmm2, xmm1
	vmovaps ymm1, ymmword ptr [rip + menu_options_block_244a40]
	vmovlps qword ptr [rbx], xmm3
	vmovss dword ptr [rbx + 8], xmm0
	and dword ptr [rbx + 12], 0
	vmovups ymmword ptr [rbx + 16], ymm1
	and qword ptr [rbx + 48], 0
	mov qword ptr [rbx + 56], 1065353216
	push 8
	pop rdx
	mov edi, NATIVE_ADD_EXPLOSION_WITH_USER_VFX
	mov rsi, rbx
	xor ecx, ecx
	vzeroupper
	call call_native_with_result
	jmp .L9d8d0
.L9dc68:
	test rbx, rbx
	je .L9dcf6
	vmovdqa xmm0, xmmword ptr [rbp - 496]
	vmovdqu xmmword ptr [rip + data_2f4bc0], xmm0
	jmp .L9dd36
.L9dc86:
	mov eax, dword ptr [rip + gun_effect_kind]
	mov ecx, dword ptr [rip + gun_effect_menu_choice]
	inc ecx
	cmp eax, ecx
	jne .L9dcbc
	cmp dword ptr [rip + gun_effect_stage], 4
	je .L9dcbc
	lea rdi, [rip + gun_held_entities]
	call get_entity_from_handle
	test rax, rax
	je .L9db17
	mov eax, dword ptr [rip + gun_effect_kind]
.L9dcbc:
	mov ecx, dword ptr [rip + gun_effect_menu_choice]
	inc ecx
	cmp eax, ecx
	jne .L9dd29
	mov eax, dword ptr [rip + int_2f4bd4]
	cmp eax, dword ptr [rip + carry_attach_mode]
	je .L9dd36
	lea rdi, [rip + gun_held_entities]
	call get_entity_from_handle
	test rax, rax
	je .L9dd36
	call attach_carried_entity
	test eax, eax
	je .L9db17
	jmp .L9dd36
.L9dcf6:
	lea rbx, [rip + aGetInAVehicle]
	mov dword ptr [rip + int_2f4be8], 0
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L9dd36
.L9dd29:
	cmp dword ptr [rip + gun_effect_stage], 0
	je .L9ef10
.L9dd36:
	mov eax, dword ptr [rip + spooner_slot_cursor]
	mov r13d, dword ptr [rip + gun_object_slot_cursor]
	cmp eax, r13d
	jns .L9dd51
	mov r13d, eax
	mov dword ptr [rip + gun_object_slot_cursor], eax
.L9dd51:
	mov r14d, r13d
	xor ebx, ebx
	neg r14d
.L9dd59:
	cmp dword ptr [rip + gun_effect_stage], 0
	je .L9de0f
	mov eax, dword ptr [rip + spooner_slot_cursor]
	cmp r13d, eax
	je .L9de09
	lea ecx, [r14 + rax]
	cmp ecx, 32
	ja .L9de09
	mov r15d, r13d
	and r15d, 31
	shl r15d, 4
	add r15, qword ptr [rip + spawned_entity_handles]
	mov rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .L9ddfe
	mov rdi, r15
	mov r12, rax
	call get_model_hash_by_handle
	cmp rax, qword ptr [rip + menu_options_long_2f4ba0]
	jne .L9ddfe
	mov rdi, r12
	lea rsi, [rbp - 256]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 252]
	vmovss xmm0, dword ptr [rbp - 256]
	vmovss xmm2, dword ptr [rip + int_2403d0]
	vsubss xmm1, xmm1, dword ptr [rip + menu_options_data_2f4bac]
	vsubss xmm0, xmm0, dword ptr [rip + menu_reference_position]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	jbe .L9ddfe
	mov rbx, r15
.L9ddfe:
	inc r13d
	dec r14d
	jmp .L9dd59
.L9de09:
	mov dword ptr [rip + gun_object_slot_cursor], eax
.L9de0f:
	test rbx, rbx
	je .L9df21
	and dword ptr [rip + gun_effect_stage], 0
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rax, qword ptr [rbx]
	mov qword ptr [rip + gun_held_entities], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rip + menu_options_data_2f4bb8], rax
	cmp dword ptr [rip + gun_effect_state_words], 0
	jne .L9decc
	xor ebx, ebx
	lea rsi, [rip + data_2f4bc0]
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_VISIBLE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L9decc
	lea rsi, [rbp - 640]
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_VISIBLE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L9dea0
	mov ebx, dword ptr [rip + menu_frame_counter]
	add ebx, 15
.L9dea0:
	mov dword ptr [rip + menu_options_data_2f4bdc], ebx
	lea rsi, [rip + data_2f4bc0]
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VISIBLE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov dword ptr [rip + gun_effect_state_words], 1
.L9decc:
	call attach_carried_entity
	test eax, eax
	je .L9df0b
	lea rbx, [rip + gun_held_entities]
	push 3
	pop r14
	push 1
	pop rcx
	mov edi, NATIVE_SET_ENTITY_VISIBLE
	mov rsi, rbx
	mov edx, r14d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rdi, rbx
	call add_to_spawned_list
	mov edi, r14d
	call play_ui_sound
	jmp .L9df21
.L9df0b:
	call release_gun_held_entity
	xor edi, edi
	mov dword ptr [rip + int_2f4be8], 0
	call show_refusal_message
.L9df21:
	cmp dword ptr [rip + gun_effect_stage], 0
	je .L9df78
	mov eax, dword ptr [rip + menu_options_int_2f4b98]
	mov ecx, 900
	mov edx, 1800
	inc eax
	mov dword ptr [rip + menu_options_int_2f4b98], eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	cmove edx, ecx
	cmp eax, edx
	jbe .L9df78
	and dword ptr [rip + gun_effect_stage], 0
	lea rdi, [rip + aThePropDidNotS]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	call release_gun_held_entity
	xor eax, eax
	mov dword ptr [rip + int_2f4be8], eax
.L9df78:
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 80]
	vmovdqu ymmword ptr [rbp - 336], ymm0
	vzeroupper
	call get_player_position
	test eax, eax
	je .L9e991
	mov edi, GAME_DC27180
	call read_game_global_pointer
	mov rbx, qword ptr [rip + job_spawn_shared_state]
	mov r12, rax
	mov eax, dword ptr [rbx]
	test eax, eax
	je .L9e016
	test r12, r12
	je .L9e011
	mov r8, qword ptr [r12 + 32]
	mov ecx, dword ptr [r12 + 12]
	test r8, r8
	sete dl
	cmp ecx, 1025
	setae sil
	or sil, dl
	jne .L9e011
	mov r9d, dword ptr [r12 + 8]
	cmp eax, 1
	jne .L9dfed
	cmp dword ptr [rbx + 8], 0
	jne .L9e011
.L9dfed:
	mov edx, dword ptr [rbx + 12]
	mov esi, 600
	mov edi, 1200
	inc edx
	mov dword ptr [rbx + 12], edx
	cmp dword ptr [rip + is_frame_rate_high], 0
	cmove edi, esi
	cmp edx, edi
	jbe .L9e182
.L9e011:
	call remove_bodyguard_group
.L9e016:
	mov eax, dword ptr [rip + ped_spawn_request_state]
	cmp eax, 3
	je .L9e086
	cmp eax, 2
	jne .L9e646
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rip + ped_spawn_model_request]
	mov ecx, dword ptr [rip + int_2eca90]
	push 2
	pop rsi
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	je .L9e153
	mov rsi, qword ptr [rip + ped_spawn_request_model]
	mov edi, NATIVE_HAS_MODEL_LOADED
	call call_native_one_argument
	test eax, eax
	je .L9e153
	mov dword ptr [rip + ped_spawn_request_state], 3
	and dword ptr [rip + ped_spawn_wait_count], 0
	jmp .L9e646
.L9e086:
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov rdi, qword ptr [rip + ped_spawn_request_model]
	mov rbx, rax
	call find_item_table_index
	mov r13d, eax
	call find_free_bodyguard_slot
	mov r12d, eax
	mov eax, dword ptr [rip + data_2eca70]
	cdq
	push 6
	pop rcx
	idiv ecx
	test rbx, rbx
	je .L9e641
	test r13d, r13d
	je .L9e641
	test r12d, r12d
	js .L9e641
	cmp dword ptr [rip + ped_spawn_request_target], 0
	jle .L9e641
	vmovsd xmm0, qword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rbx + 80]
	vbroadcastss xmm2, dword ptr [rip + int_2401d4]
	mov r15d, dword ptr [rip + ped_spawn_request_kind]
	vfmadd213ps xmm2, xmm1, xmm0
	vmovlps qword ptr [rbp - 528], xmm2
	vmovss xmm2, dword ptr [rbp - 72]
	vmovss dword ptr [rbp - 520], xmm2
	push -2
	pop rax
	lea esi, [r15 - 1]
	xor r14d, r14d
	mov dword ptr [rbp - 64], eax
	mov qword ptr [rbp - 128], rsi
	cmp esi, 8
	ja .L9e498
	lea rax, [rip + jpt_9E13A]
	movsxd rcx, dword ptr [rax + 4*rsi]
	add rcx, rax
	jmp rcx
	movsxd rax, dword ptr [rip + ped_spawn_request_variant]
	lea rdi, [rip + job_slot_entity_handles]
	shl rax, 4
	jmp .L9e360
.L9e153:
	mov eax, dword ptr [rip + ped_spawn_wait_count]
	mov ecx, 300
	mov edx, 600
	inc eax
	mov dword ptr [rip + ped_spawn_wait_count], eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	cmove edx, ecx
	cmp eax, edx
	jbe .L9e646
	jmp .L9e641
.L9e182:
	mov edx, ecx
	cmp eax, 1
	jne .L9e285
	and dword ptr [rip + menu_spawn_result_value], 0
	lea r13, [rip + menu_spawn_parameters]
	mov r15, rdx
	mov edx, 176
	xor esi, esi
	mov r14, r8
	mov rdi, r13
	call memset
	lea r12, [rip + menu_spawn_result_buffer]
	push 96
	pop rdx
	mov rdi, r12
	xor esi, esi
	call memset
	mov rax, qword ptr [rbx + 16]
	shl r15d, 2
	mov rsi, r14
	mov rdx, r15
	mov qword ptr [rip + menu_spawn_parameters], rax
	or dword ptr [rip + menu_options_int_2f536c], -1
	mov al, 1
	vmovss xmm0, dword ptr [rbx + 24]
	vmovss dword ptr [rip + menu_options_int_2f5370], xmm0
	vmovss xmm0, dword ptr [rbx + 28]
	vmovss dword ptr [rip + menu_options_int_2f5374], xmm0
	vmovss xmm0, dword ptr [rbx + 32]
	vmovss dword ptr [rip + menu_options_int_2f5378], xmm0
	vmovd xmm0, dword ptr [rbx + 36]
	add rbx, 40
	mov rdi, rbx
	vmovd dword ptr [rip + menu_options_int_2f5380], xmm0
	mov byte ptr [rip + menu_options_byte_2f538a], al
	mov byte ptr [rip + menu_options_byte_2f5395], al
	mov dword ptr [rip + menu_options_int_2f53a4], 1077936128
	call memcpy
	mov eax, GAME_CODE_71DD370
	mov rdi, r13
	mov rsi, r12
	lea rdx, [rip + menu_spawn_result_value]
	call rax
	mov ecx, dword ptr [rip + menu_spawn_result_value]
	cmp ecx, 1
	je .L9e016
	cmp eax, -1
	setne al
	cmp ecx, 5
	sete cl
	test al, cl
	je .L9e011
	mov rax, qword ptr [rip + job_spawn_shared_state]
	mov dword ptr [rax], 2
	and dword ptr [rax + 12], 0
	jmp .L9e016
.L9e285:
	xor r15d, r15d
	xor r14d, r14d
	mov qword ptr [rbp - 64], r8
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 144], r9
.L9e29a:
	cmp rdx, r14
	je .L9e016
	mov eax, dword ptr [r8 + 4*r14]
	mov ecx, eax
	not ecx
	test ecx, 131071
	jne .L9e324
	cmp eax, dword ptr [rbx + 4*r14 + 40]
	je .L9e324
	mov r13, qword ptr [r12]
	mov rax, qword ptr [r13 + r15 + 32]
	test rax, rax
	je .L9e324
	mov rax, qword ptr [rax + 96]
	cmp rax, qword ptr [rbx + 16]
	jne .L9e324
	add r13, r15
	lea rsi, [rbp - 496]
	mov rdi, r13
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 492]
	vmovss xmm0, dword ptr [rbp - 496]
	mov r9, qword ptr [rbp - 144]
	mov rdx, qword ptr [rbp - 128]
	mov r8, qword ptr [rbp - 64]
	vsubss xmm1, xmm1, dword ptr [rbx + 28]
	vsubss xmm0, xmm0, dword ptr [rbx + 24]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_24076c]
	jbe .L9f44a
.L9e324:
	inc r14
	add r15, r9
	jmp .L9e29a
	mov eax, dword ptr [rip + int_2ecab8]
	mov rcx, qword ptr [rip + long_2ecab0]
	mov dword ptr [rbp - 520], eax
	mov qword ptr [rbp - 528], rcx
	jmp .L9e495
	movsxd rax, dword ptr [rip + ped_spawn_request_variant]
	lea rdi, [rip + convoy_car_records]
	shl rax, 6
.L9e360:
	add rdi, rax
	call get_entity_from_handle
	mov rdi, rax
	mov r14, rax
	call is_entity_vehicle
	test eax, eax
	je .L9e3ba
	lea rsi, [rbp - 528]
	mov rdi, r14
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r14 + 120]
	mov eax, dword ptr [rip + data_2eca70]
	lea rcx, [rbp - 528]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	dec eax
	cmp r15d, 6
	vmovss dword ptr [rcx + 8], xmm0
	push -1
	pop rcx
	cmove ecx, eax
	mov dword ptr [rbp - 64], ecx
	jmp .L9e498
.L9e3ba:
	test r14, r14
	jne .L9e3cf
	mov rax, qword ptr [rip + job_spawn_shared_state]
	cmp dword ptr [rax], 0
	je .L9e641
.L9e3cf:
	mov eax, dword ptr [rip + ped_spawn_wait_count]
	mov ecx, 600
	mov edx, 1200
	inc eax
	mov dword ptr [rip + ped_spawn_wait_count], eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	cmove edx, ecx
	cmp eax, edx
	jae .L9e641
	jmp .L9e646
	lea r14, [rbp - 304]
	lea rdi, [rbp - 256]
	mov rsi, r14
	call get_ped_vehicle
	mov rdi, r14
	call find_first_free_index
	mov dword ptr [rbp - 64], eax
	cmp eax, -2
	jg .L9e495
	jmp .L9e641
	movsxd rax, edx
	lea rcx, [rip + menu_options_data_27e3f9]
	vaddss xmm2, xmm2, dword ptr [rip + int_24014c]
	lea rdi, [rbp - 224]
	movzx eax, word ptr [rcx + 2*rax]
	vmovd xmm1, eax
	vpmovsxbd xmm1, xmm1
	vcvtdq2ps xmm1, xmm1
	vaddps xmm0, xmm0, xmm1
	vmovshdup xmm1, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm0
	call get_ground_height_at
	cmp eax, 2
	jne .L9e495
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vmovlps qword ptr [rbp - 528], xmm0
	vmovss xmm0, dword ptr [rbp - 224]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 520], xmm0
.L9e495:
	xor r14d, r14d
.L9e498:
	lea rcx, [rip + ped_spawn_model_request]
	lea rsi, [rbp - 528]
	mov edi, r13d
	mov rdx, rbx
	call create_explosion
	test rax, rax
	je .L9e641
	mov r13, rax
	mov eax, r12d
	mov rbx, qword ptr [rip + menu_job_work_area]
	imul r12, rax, 24
	mov rdi, r13
	add rbx, r12
	mov rsi, rbx
	call get_entity_script_handle
	mov rax, qword ptr [rip + menu_job_work_area]
	mov byte ptr [rax + r12 + 16], r15b
	mov cl, byte ptr [rip + ped_spawn_request_variant]
	mov byte ptr [rax + r12 + 17], cl
	mov ecx, dword ptr [rbp - 64]
	mov byte ptr [rax + r12 + 18], cl
	mov byte ptr [rax + r12 + 19], -1
	vmovq xmm0, qword ptr [rip + ped_spawn_request_target]
	vpaddd xmm0, xmm0, xmmword ptr [rip + menu_options_block_242420]
	vmovq qword ptr [rip + ped_spawn_request_target], xmm0
	cmp r15d, 6
	jg .L9e5fc
	cmp r15d, 3
	je .L9e5fc
	cmp r15d, 5
	je .L9e5fc
	mov r12, qword ptr [r13 + 32]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L9e5fc
	cmp dword ptr [r12 + 612], 4138141302
	jne .L9e5fc
	mov rax, qword ptr [rip + bodyguard_handle_list]
	vmovups ymm0, ymmword ptr [rax]
	vmovups ymm1, ymmword ptr [rax + 32]
	vmovups ymm2, ymmword ptr [rax + 64]
	vmovups ymmword ptr [rbp - 496], ymm0
	vmovups ymmword ptr [rbp - 464], ymm1
	vmovups ymmword ptr [rbp - 432], ymm2
	mov rcx, qword ptr [rax + 96]
	mov qword ptr [rbp - 400], rcx
	mov rcx, qword ptr [rbx]
	mov qword ptr [rax], rcx
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [rax + 8], rcx
	cmp dword ptr [rip + menu_options_int_2cb704], 0
	je .L9e5cb
	movsxd rax, dword ptr [rip + menu_options_int_2cb704]
	lea rcx, [rip + data_271470]
	xor edi, edi
	mov esi, dword ptr [rcx + 4*rax]
	vzeroupper
	call give_guard_weapon
	mov rax, qword ptr [rip + bodyguard_handle_list]
.L9e5cb:
	mov rcx, qword ptr [rbp - 400]
	mov qword ptr [rax + 96], rcx
	vmovdqu ymm0, ymmword ptr [rbp - 496]
	vmovups ymm1, ymmword ptr [rbp - 464]
	vmovups ymm2, ymmword ptr [rbp - 432]
	vmovups ymmword ptr [rax + 64], ymm2
	vmovups ymmword ptr [rax + 32], ymm1
	vmovdqu ymmword ptr [rax], ymm0
.L9e5fc:
	test r14, r14
	je .L9eaee
	lea r12, [rbp - 304]
	mov rdi, r14
	mov rsi, r12
	vzeroupper
	call get_entity_script_handle
	mov edx, dword ptr [rbp - 64]
	mov rdi, rbx
	mov rsi, r12
	call call_two_point_native
	mov rcx, qword ptr [rbp - 128]
	cmp ecx, 8
	ja .L9e646
	lea rax, [rip + jpt_9E63F]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
.L9e641:
	call cancel_ped_spawn
.L9e646:
	cmp dword ptr [rip + int_2ecc5c], 0
	je .L9e666
	mov eax, dword ptr [rip + menu_frame_counter]
	xor ebx, ebx
	xor edx, edx
	push 30
	pop rcx
	div ecx
	test edx, edx
	je .L9e93f
.L9e666:
	cmp dword ptr [rip + menu_options_int_2f4bec], 0
	je .L9e712
	cmp dword ptr [rip + guard_spawn_state], 0
	jne .L9e712
	lea rbx, [rip + protection_detail_members]
	xor r12d, r12d
	mov r13d, 255
	lea r14, [rbp - 256]
	push 1
	pop r15
.L9e69b:
	cmp r12, 8
	je .L9e70b
	mov eax, dword ptr [rip + menu_options_int_2f4bec]
	add eax, r13d
	bt eax, r12d
	jae .L9e702
	mov rdi, rbx
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L9e702
	call find_free_bodyguard_slot
	test eax, eax
	js .L9e702
	mov eax, eax
	mov rcx, qword ptr [rbx]
	mov rdx, qword ptr [rip + menu_job_work_area]
	vpxor xmm0, xmm0, xmm0
	mov rsi, r14
	imul rax, rax, 24
	mov qword ptr [rdx + rax], rcx
	lea rdi, [rdx + rax]
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [rdx + rax + 8], rcx
	mov byte ptr [rdx + rax + 16], 1
	mov edx, r15d
	vmovdqa xmmword ptr [rbx], xmm0
	call setup_bodyguard_attributes
.L9e702:
	inc r12
	add rbx, 16
	jmp .L9e69b
.L9e70b:
	and dword ptr [rip + menu_options_int_2f4bec], 0
.L9e712:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 15
	jne .L9e8cd
	lea r14, [rbp - 640]
	lea rdi, [rbp - 256]
	mov rsi, r14
	vzeroupper
	call get_ped_vehicle
	mov rax, qword ptr [r14 + 8]
	xor r13d, r13d
	or rax, qword ptr [r14]
	setne r13b
	xor r12d, r12d
	push 1
	pop rcx
	push 2
	pop rdx
.L9e758:
	cmp r12, 768
	je .L9e8cd
	mov r15, qword ptr [rip + menu_job_work_area]
	vmovdqa xmm0, xmmword ptr [rbp - 256]
	mov r14d, edx
	mov rax, qword ptr [r15 + r12]
	mov qword ptr [rbp - 496], rax
	mov rax, qword ptr [r15 + r12 + 8]
	mov qword ptr [rbp - 488], rax
	vmovdqa xmmword ptr [rbp - 480], xmm0
	and qword ptr [rbp - 464], 0
	mov qword ptr [rbp - 456], 1097859072
	mov al, byte ptr [r15 + r12 + 17]
	shlx ebx, ecx, eax
	and ebx, dword ptr [rip + job_slot_model_bits]
	cmove r14d, r13d
	cmp byte ptr [r15 + r12 + 16], 6
	jne .L9e7cd
	cmp byte ptr [r15 + r12 + 18], -1
	je .L9e7d3
.L9e7cd:
	add r12, 24
	jmp .L9e758
.L9e7d3:
	add r15, r12
	mov rdi, r15
	call get_entity_from_handle
	mov rdi, rax
	call is_ped_table_value_below_five
	push 2
	pop rdx
	push 1
	pop rcx
	test eax, eax
	je .L9e7cd
	test ebx, ebx
	jne .L9e823
	test r13b, r13b
	je .L9e823
	mov rdi, r15
	lea rsi, [rbp - 192]
	call get_ped_vehicle
	push 2
	pop rdx
	push 1
	pop rcx
	mov rax, qword ptr [rbp - 184]
	xor r14d, r14d
	or rax, qword ptr [rbp - 192]
	setne r14b
.L9e823:
	mov rax, qword ptr [rip + menu_job_work_area]
	movsx eax, byte ptr [rax + r12 + 19]
	cmp r14d, eax
	je .L9e7cd
	call has_free_task_slots
	push 2
	pop rdx
	push 1
	pop rcx
	test eax, eax
	je .L9e7cd
	mov rax, qword ptr [rip + menu_job_work_area]
	mov byte ptr [rax + r12 + 19], r14b
	test r14d, r14d
	je .L9e86b
	cmp r14d, 2
	jne .L9e8a7
	mov edi, GAME_6D1EC00
	lea rsi, [rbp - 496]
	push 6
	jmp .L9e8b5
.L9e86b:
	call has_free_task_slots
	push 2
	pop rdx
	push 1
	pop rcx
	test eax, eax
	je .L9e7cd
	lea rdx, [rip + data_27d6f0]
	mov edi, NATIVE_TASK_COMBAT_PED
	mov rsi, r15
	push 8
	pop rcx
	lea r8, [rbp - 256]
	call call_native_with_format
	push 2
	pop rdx
	push 1
	pop rcx
	jmp .L9e7cd
.L9e8a7:
	mov edi, GAME_6D26760
	lea rsi, [rbp - 496]
	push 5
.L9e8b5:
	pop rdx
	lea rcx, [rbp - 336]
	call call_native_with_result
	push 1
	pop rcx
	push 2
	pop rdx
	jmp .L9e7cd
.L9e8cd:
	cmp byte ptr [rip + is_ped_sent_to_point], 1
	jne .L9e97e
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + ped_task_started_at]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 60
	pop rcx
	push 30
	pop rdx
	cmove ecx, edx
	cmp eax, ecx
	jb .L9e97e
	xor ebx, ebx
	xor r15d, r15d
.L9e903:
	cmp rbx, 768
	je .L9e96b
	mov rdi, qword ptr [rip + menu_job_work_area]
	cmp byte ptr [rdi + rbx + 16], 5
	jne .L9e935
	add rdi, rbx
	vzeroupper
	call get_entity_from_handle
	mov rdi, rax
	call is_ped_table_value_below_five
	test eax, eax
	jne .L9e9c5
.L9e935:
	add r15, -24
	add rbx, 24
	jmp .L9e903
.L9e93f:
	lea r14, [rbp - 256]
.L9e946:
	cmp ebx, 5
	je .L9e666
	mov eax, dword ptr [rip + int_2ecc5c]
	bt eax, ebx
	jae .L9e967
	mov edi, ebx
	mov rsi, r14
	vzeroupper
	call delete_job_slot_entity
.L9e967:
	inc ebx
	jmp .L9e946
.L9e96b:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + ped_task_started_at], eax
.L9e977:
	mov byte ptr [rip + is_ped_sent_to_point], 0
.L9e97e:
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 80]
	vzeroupper
	call update_auto_drive_task
.L9e991:
	mov eax, dword ptr [rip + weapon_effect_flags]
	mov dword ptr [rip + queued_pad_action], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + queued_vehicle_action_at], eax
	mov dword ptr [rip + weapon_effect_flags], 0
	add rsp, 808
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9e9c5:
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rdi, [rip + job_slot_entity_handles]
	mov dword ptr [rip + ped_task_started_at], eax
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	je .L9e977
	lea rdi, [rbp - 496]
	call get_waypoint_position
	test eax, eax
	je .L9e977
	lea rbx, [rip + job_slot_entity_handles]
	mov rdi, rbx
	call get_entity_from_handle
	lea r14, [rbp - 640]
	mov rdi, rax
	mov rsi, r14
	call get_entity_coords_2d
	mov rdi, rbx
	call get_entity_speed
	vmovss xmm1, dword ptr [rbp - 492]
	vmovdqa xmm2, xmm0
	vmovss xmm0, dword ptr [rbp - 496]
	vmovss xmm5, dword ptr [rip + int_24076c]
	vsubss xmm4, xmm1, dword ptr [r14 + 4]
	vsubss xmm3, xmm0, dword ptr [r14]
	vmulss xmm4, xmm4, xmm4
	vfmadd231ss xmm4, xmm3, xmm3
	vucomiss xmm5, xmm4
	ja .L9e977
	xor ecx, ecx
	vucomiss xmm2, dword ptr [rip + int_2405d4]
	movzx eax, byte ptr [rip + menu_options_byte_2f4cb2]
	vmovss xmm3, dword ptr [rip + int_2401d4]
	cmova eax, ecx
	mov byte ptr [rip + menu_options_byte_2f4cb2], al
	mov al, byte ptr [rip + ped_task_result_flag]
	inc al
	vucomiss xmm3, xmm2
	movzx eax, al
	cmovbe eax, ecx
	cmp byte ptr [rip + byte_2f4cb3], 0
	mov byte ptr [rip + ped_task_result_flag], al
	jne .L9f100
	vmovss xmm2, dword ptr [rip + int_24023c]
	lea rdi, [rbp - 192]
	vmovss dword ptr [rbp - 64], xmm4
	call get_ground_height_at
	cmp eax, 2
	jne .L9f0f5
	lea rdi, [rip + aChauffeurWaypo]
	xor eax, eax
	call write_log_line
	mov rdi, qword ptr [rip + menu_job_work_area]
	lea rsi, [rip + job_slot_entity_handles]
	lea rdx, [rbp - 80]
	jmp .L9f4b6
.L9eaee:
	mov rcx, qword ptr [rbp - 128]
	cmp ecx, 8
	ja .L9e646
	lea rax, [rip + jpt_9EB09]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	lea rsi, [rbp - 256]
	push 1
	pop rdx
	jmp .L9ee52
.L9eb1a:
	vmovss xmm0, dword ptr [rbp - 184]
	vmovsd xmm1, qword ptr [rbp - 192]
	lea rsi, [rbp - 496]
	vmovsd qword ptr [rsi + 16], xmm1
	vmovss dword ptr [rsi + 24], xmm0
	and dword ptr [rsi + 28], 0
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	xor ecx, ecx
	call call_native_with_result
	jmp .L9cd6a
.L9eb53:
	vaddss xmm1, xmm1, dword ptr [rip + int_2407dc]
.L9eb5b:
	cmp r14d, 2
	je .L9eb6b
	vmovss xmm0, dword ptr [rip + int_23ff64]
	jmp .L9eb73
.L9eb6b:
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffdc]
.L9eb73:
	lea rsi, [rbp - 496]
	and dword ptr [rsi + 40], 0
	vmovss dword ptr [rsi + 44], xmm1
	vmovss dword ptr [rsi + 48], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rsi + 52], xmm0
	and dword ptr [rsi + 68], 0
	mov qword ptr [rsi + 104], 2
	push 14
	pop rdx
	mov edi, NATIVE_ATTACH_ENTITY_TO_ENTITY
	xor ecx, ecx
	call call_native_with_result
	mov dword ptr [rip + spawn_offset_value_a], r14d
	jmp .L9d17d
.L9ebb8:
	mov dword ptr [rip + menu_options_int_2cb5f0], ebx
	jmp .L99ce2
	mov rdi, rbx
	vzeroupper
	call set_ped_hostile_attributes
	vmovdqa xmm0, xmmword ptr [rbp - 256]
	vmovdqa xmmword ptr [rbp - 496], xmm0
	vpxor xmm0, xmm0, xmm0
	vmovdqa xmmword ptr [rbp - 480], xmm0
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 640], ymm0
	vzeroupper
	call is_model_loaded
	test eax, eax
	je .L9ec53
	lea r14, [rbp - 496]
	push 2
	pop rdx
	lea r15, [rbp - 640]
	mov edi, NATIVE_GET_PED_GROUP_INDEX
	mov rsi, r14
	mov rcx, r15
	call call_native_with_result
	mov rax, qword ptr [rbx]
	vmovdqa xmm0, xmmword ptr [r15]
	mov qword ptr [r14], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [r14 + 8], rax
	vmovdqa xmmword ptr [r14 + 16], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 192]
	mov edi, NATIVE_SET_PED_AS_GROUP_MEMBER
	mov rsi, r14
	call call_native_with_result
.L9ec53:
	call has_free_task_slots
	test eax, eax
	je .L9e646
	lea rsi, [rbp - 256]
	mov rdi, rbx
	call give_ped_position_task
	jmp .L9e646
	vpxor xmm0, xmm0, xmm0
	mov rdi, rbx
	vmovdqu ymmword ptr [rbp - 448], ymm0
	mov rax, qword ptr [rbx]
	mov qword ptr [rbp - 496], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbp - 488], rax
	vzeroupper
	call set_ped_hostile_attributes
	xor r12d, r12d
	lea r13, [rip + data_2447e8]
	push 4
	pop r14
	push 1
	pop r15
.L9ecb2:
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	cmp r12, 8
	je .L9ecde
	movzx r8d, byte ptr [r12 + r13]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_COMBAT_ATTRIBUTES
	mov esi, r14d
	mov r9, r15
	call call_native_with_arguments
	inc r12
	jmp .L9ecb2
.L9ecde:
	and qword ptr [rsp], 0
	push 3
	pop r14
	push 1
	pop r15
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov esi, r14d
	mov r8, r15
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov esi, r14d
	mov r8, r15
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	push 4
	pop rsi
	mov edi, GAME_6B32640
	mov r8d, 1114636288
	xor r9d, r9d
	call call_native_with_arguments
	vmovq xmm1, qword ptr [rbp - 528]
	vmovd xmm0, dword ptr [rbp - 520]
	vmovq qword ptr [rbp - 480], xmm1
	vmovd dword ptr [rbp - 472], xmm0
	and dword ptr [rbp - 468], 0
	mov qword ptr [rbp - 464], 1114636288
	or qword ptr [rbp - 456], -1
	call has_free_task_slots
	test eax, eax
	je .L9e646
	lea rsi, [rbp - 496]
	push 10
	pop rdx
	lea rcx, [rbp - 640]
	mov edi, GAME_6D32350
	call call_native_with_result
	jmp .L9e646
	mov rdi, rbx
	vzeroupper
	call set_ped_hostile_attributes
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	push 3
	pop rsi
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	jmp .L9ef03
	vmovaps xmm0, xmmword ptr [rbp - 256]
	lea r15, [rbp - 496]
	mov rdi, rbx
	vmovaps xmmword ptr [r15], xmm0
	vzeroupper
	call set_ped_hostile_attributes
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	push 3
	pop rsi
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	xor r9d, r9d
	call call_native_with_arguments
	vmovd xmm0, dword ptr [rbp - 528]
	vmovd xmm1, dword ptr [rbp - 524]
	mov rdi, r15
	mov rsi, r14
	xor edx, edx
	call warp_player_into_seat
	lea rsi, [rbp - 304]
	lea rdx, [rbp - 80]
	mov rdi, rbx
	call task_ped_to_aimed_point
	jmp .L9e646
	xor edx, edx
	cmp dword ptr [rbp - 64], -1
	lea rsi, [rbp - 256]
	setne dl
.L9ee52:
	mov rdi, rbx
	vzeroupper
	call setup_bodyguard_attributes
	jmp .L9e646
	mov rdi, rbx
	vzeroupper
	call set_ped_hostile_attributes
	mov rdi, rbx
	call set_ped_hostile_flags
	movsxd rax, dword ptr [rip + ped_spawn_request_variant]
	mov rcx, qword ptr [rbx]
	lea rdx, [rip + convoy_car_records]
	shl rax, 6
	mov qword ptr [rax + rdx + 16], rcx
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [rax + rdx + 24], rcx
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + convoy_option_used_at], eax
	mov rdx, qword ptr [rbx]
	and qword ptr [rsp], 0
	push 3
	pop r14
	mov edi, GAME_6C3EC50
	mov r8d, 1065353216
	mov esi, r14d
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	mov edi, GAME_6C52CF0
	mov r8d, 1065353216
	mov esi, r14d
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	movsxd r8, dword ptr [rip + bodyguard_weapon_hash]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov esi, r14d
.L9ef03:
	xor r9d, r9d
	call call_native_with_arguments
	jmp .L9e646
.L9ef10:
	call delete_gun_attached_object
	vmovsd xmm0, qword ptr [rbp - 192]
	vmovsd xmm1, qword ptr [rbp - 336]
	vbroadcastss xmm2, dword ptr [rip + int_23fc94]
	vfmadd213ps xmm2, xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 184]
	vaddss xmm0, xmm0, dword ptr [rip + int_24084c]
	vmovlps qword ptr [rbp - 304], xmm2
	vmovss dword ptr [rbp - 296], xmm0
	movsxd rax, dword ptr [rip + gun_effect_menu_choice]
	cmp dword ptr [rip + gun_effect_stage], 0
	je .L9f3b4
.L9ef67:
	mov eax, dword ptr [rip + gun_effect_wait_count]
	mov ecx, 300
	mov edx, 600
	inc eax
	mov dword ptr [rip + gun_effect_wait_count], eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	cmove edx, ecx
	cmp eax, edx
	jb .L9dd36
	and dword ptr [rip + gun_effect_wait_count], 0
	lea rdi, [rip + aSpawnQueueFull]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	call release_gun_held_entity
	xor eax, eax
	mov dword ptr [rip + int_2f4be8], eax
	jmp .L9dd36
.L9efbe:
	mov rax, qword ptr [rbp - 192]
	cmp rax, qword ptr [rip + weapon_effect_target]
	jne .L9efe2
	mov rax, qword ptr [rbp - 184]
	cmp rax, qword ptr [rip + menu_options_data_2f4b10]
	je .L9d872
.L9efe2:
	vsubss xmm0, xmm0, dword ptr [rip + menu_options_data_2f4b1c]
	vsubss xmm1, xmm3, dword ptr [rip + menu_options_long_2f4b18]
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vucomiss xmm0, dword ptr [rip + int_240784]
	jbe .L9d8b0
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + menu_action_repeat_at]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov ecx, 180
	push 90
	pop rdx
	cmove ecx, edx
	cmp eax, ecx
	jbe .L9d8b0
	mov rdi, rbx
	call is_entity_vehicle
	test eax, eax
	je .L9d8b0
	lea rdi, [rip + weapon_effect_entity]
	call get_entity_from_handle
	mov rdi, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L9d8b0
	call has_free_task_slots
	test eax, eax
	je .L9d8b0
	vmovss xmm0, dword ptr [rbp - 768]
	vmovups ymm1, ymmword ptr [rip + weapon_effect_entity]
	vmovups ymmword ptr [rbp - 496], ymm1
	push 32
	pop rax
.L9f083:
	and qword ptr [rbp + rax - 496], 0
	add rax, 8
	cmp rax, 72
	jne .L9f083
	vmovaps xmm1, xmmword ptr [rbp - 64]
	lea rsi, [rbp - 496]
	vinsertps xmm0, xmm1, xmm0, 40
	vmovaps xmmword ptr [rsi + 32], xmm0
	mov qword ptr [rsi + 48], 1097859072
	mov qword ptr [rsi + 56], 1065091
	mov qword ptr [rsi + 64], 1090519040
	push 9
	pop rdx
	mov edi, GAME_6D33F10
	xor ecx, ecx
	vzeroupper
	call call_native_with_result
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovlps qword ptr [rip + menu_options_long_2f4b18], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + menu_action_repeat_at], eax
	jmp .L9d8b0
.L9f0f5:
	vmovss xmm4, dword ptr [rbp - 64]
	mov al, byte ptr [rip + ped_task_result_flag]
.L9f100:
	cmp al, 3
	jb .L9e97e
	vmovss dword ptr [rbp - 64], xmm4
	call has_free_task_slots
	vmovss xmm0, dword ptr [rbp - 64]
	test eax, eax
	je .L9e97e
	vsqrtss xmm0, xmm0, xmm0
	mov al, byte ptr [rip + menu_options_byte_2f4cb2]
	inc al
	mov byte ptr [rip + menu_options_byte_2f4cb2], al
	vcvttss2si esi, xmm0
	cmp al, 5
	jb .L9f45f
	lea rdi, [rip + aChauffeurStuck]
	xor eax, eax
	mov byte ptr [rip + is_ped_sent_to_point], 0
	call write_log_line
	jmp .L9e97e
	mov edx, dword ptr [rbp - 64]
	lea rsi, [rbp - 304]
	mov rdi, rbx
	vzeroupper
	call call_two_point_native
	mov rdi, rbx
	vzeroupper
	call set_ped_hostile_attributes
	jmp .L9e646
.L9f17c:
	cmp byte ptr [rbp - 208], 0
	je .L9f196
	mov rdi, rbx
	call get_vehicle_kind
	cmp eax, 3
	jne .L9f578
.L9f196:
	vmovaps xmm0, xmmword ptr [rbp - 336]
	vmovaps xmmword ptr [rbp - 192], xmm0
	and qword ptr [rbp - 176], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 496], ymm0
	cmp qword ptr [rip + portal_effect_entity], rbx
	jne .L9f1cc
	cmp dword ptr [rip + portal_effect_color_choice], r15d
	je .L9f1e4
.L9f1cc:
	and qword ptr [rip + is_glow_line_override_on], 0
	vmovups ymmword ptr [rip + menu_options_block_2f5110], ymm0
	vmovups ymmword ptr [rip + portal_effect_points], ymm0
.L9f1e4:
	mov dword ptr [rip + portal_effect_color_choice], r15d
	mov qword ptr [rip + portal_effect_entity], rbx
	push 52
	pop rax
	shrx rax, rax, r15
	and eax, 1
	cmp byte ptr [rbp - 208], 0
	push 2
	pop rcx
	cmove ecx, eax
	vmovss xmm1, dword ptr [rip + int_23fc90]
	lea rsi, [rbp - 192]
	mov dword ptr [rip + portal_effect_line_style], ecx
	vmovss xmm0, dword ptr [GAME_EB9961C]
	vaddss xmm0, xmm0, dword ptr [rip + portal_effect_animation_phase]
	vcmpltss xmm1, xmm1, xmm0
	vandnps xmm0, xmm1, xmm0
	vmovss dword ptr [rip + portal_effect_animation_phase], xmm0
	push 3
	pop rbx
	lea r14, [rbp - 496]
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov edx, ebx
	mov rcx, r14
	vzeroupper
	call call_native_with_result
	mov rax, qword ptr [r14]
	mov ecx, dword ptr [r14 + 8]
	mov qword ptr [rip + portal_effect_normal], rax
	mov dword ptr [rip + menu_options_int_2f50e8], ecx
	mov r14d, dword ptr [rip + portal_effect_line_style]
	test r14d, r14d
	je .L9f4fe
	mov rsi, qword ptr [rbp - 272]
	mov rdx, qword ptr [rbp - 368]
	lea rcx, [rip + portal_effect_normal]
	lea r8, [rbp - 752]
	mov edi, r15d
	call get_portal_ring_point
	cmp r14d, 2
	jne .L9f584
	lea rdi, [rbp - 640]
	lea rdx, [rbp - 224]
	vxorps xmm0, xmm0, xmm0
	xor esi, esi
	call get_portal_exit_position
.L9f2c8:
	lea r14, [rbp - 224]
	lea r15, [rbp - 752]
	lea r12, [rbp - 700]
	lea r13, [rbp - 660]
.L9f2e4:
	sub ebx, 1
	jb .L9f6d7
	call has_free_script_handle_slots
	test eax, eax
	je .L9f6d7
	vmovss xmm0, dword ptr [rip + int_23fe0c]
	cmp dword ptr [rip + portal_effect_line_style], 1
	je .L9f30f
	vxorps xmm0, xmm0, xmm0
.L9f30f:
	vcvtsi2ss xmm2, xmm15, dword ptr [rip + menu_options_data_2f5134]
	vmovss xmm1, dword ptr [rip + int_240234]
	mov rdi, r14
	mov rsi, r15
	mov rdx, r12
	vmovss dword ptr [rbp - 128], xmm0
	vmulss xmm1, xmm2, xmm1
	vmovss dword ptr [rbp - 64], xmm1
	call predict_ballistic_point
	vmovss xmm0, dword ptr [rbp - 64]
	mov rdi, r14
	mov rsi, r15
	mov rdx, r13
	vaddss xmm1, xmm0, dword ptr [rip + int_240234]
	vmovss xmm0, dword ptr [rbp - 128]
	call predict_ballistic_point
	mov rdi, r12
	mov rsi, r13
	push 31
	pop rdx
	lea rcx, [rbp - 336]
	lea r8, [rbp - 80]
	lea r9, [rbp - 528]
	call cast_ray
	test eax, eax
	jne .L9f64d
	mov eax, dword ptr [rip + menu_options_data_2f5134]
	lea ecx, [rax + 1]
	mov dword ptr [rip + menu_options_data_2f5134], ecx
	cmp eax, 23
	jl .L9f2e4
	and qword ptr [rip + is_glow_line_override_on], 0
	jmp .L9f2e4
.L9f3a8:
	lea rdi, [rip + aComeToMeTheDri_0]
	jmp .L9d89c
.L9f3b4:
	lea rcx, [rip + menu_options_data_27e3ed]
	lea r8, [rip + data_2792d0]
	lea rsi, [rbp - 304]
	vmovaps xmmword ptr [rbp - 64], xmm2
	movzx eax, byte ptr [rax + rcx]
	lea rcx, [rip + data_279520]
	shl eax, 4
	lea rdx, [rcx + rax]
	mov rbx, qword ptr [rax + rcx]
	xor ecx, ecx
	movzx eax, word ptr [rdx + 8]
	xor edx, edx
	mov rdi, rbx
	add r8, rax
	call queue_object_spawn
	vmovaps xmm0, xmmword ptr [rbp - 64]
	test eax, eax
	je .L9ef67
	mov eax, dword ptr [rip + spooner_slot_cursor]
	mov dword ptr [rip + gun_effect_stage], 4
	mov qword ptr [rip + menu_options_long_2f4ba0], rbx
	mov dword ptr [rip + gun_object_slot_cursor], eax
	and dword ptr [rip + menu_options_int_2f4b98], 0
	vmovlps qword ptr [rip + menu_reference_position], xmm0
	and dword ptr [rip + gun_effect_wait_count], 0
	mov eax, dword ptr [rip + gun_effect_menu_choice]
	inc eax
	mov dword ptr [rip + gun_effect_kind], eax
	jmp .L9dd36
.L9f44a:
	cmp dword ptr [rbx + 8], 0
	je .L9f4c3
	mov eax, GAME_CODE_2CCA6B0
	mov rdi, r13
	call rax
	jmp .L9f4f4
.L9f45f:
	movzx edx, al
	lea rdi, [rip + aChauffeurStuck_0]
	xor eax, eax
	call write_log_line
	lea rbx, [rip + job_slot_entity_handles]
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_HANDBRAKE
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 5
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
	mov rsi, rbx
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
	mov rdi, qword ptr [rip + menu_job_work_area]
	lea rdx, [rbp - 80]
	mov rsi, rbx
.L9f4b6:
	sub rdi, r15
	call task_ped_to_aimed_point
	jmp .L9e97e
.L9f4c3:
	movsxd rsi, dword ptr [rbx + 4]
	lea rbx, [rip + job_slot_entity_handles]
	mov rdi, r13
	shl rsi, 4
	add rsi, rbx
	call get_entity_script_handle
	mov rax, qword ptr [rip + job_spawn_shared_state]
	movsxd rdi, dword ptr [rax + 4]
	shl rdi, 4
	add rdi, rbx
	call remember_spawned_car_keys
.L9f4f4:
	call clear_invalid_global
	jmp .L9e011
.L9f4fe:
	call has_free_script_handle_slots
	test eax, eax
	je .L9f6d7
	mov r15d, dword ptr [rip + menu_options_int_2f50d0]
	lea rdi, [rbp - 640]
	lea rdx, [rbp - 224]
	vxorps xmm0, xmm0, xmm0
	lea eax, [r15 + 1]
	mov dword ptr [rip + menu_options_int_2f50d0], eax
	xor eax, eax
	and r15, 1
	setne al
	lea esi, [rax + rax - 1]
	call get_portal_exit_position
	vmovss xmm0, dword ptr [rip + int_240664]
	mov rcx, qword ptr [rbp - 272]
	xor eax, eax
.L9f551:
	cmp rax, 3
	je .L9f5e9
	vmovss xmm1, dword ptr [rcx + 4*rax]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 224]
	vmovss dword ptr [rbp + 4*rax - 660], xmm1
	inc rax
	jmp .L9f551
.L9f578:
	mov byte ptr [rbp - 208], 1
	jmp .L9c1c8
.L9f584:
	vmovss xmm1, dword ptr [rip + menu_options_int_2f50b0]
	vmovss xmm2, dword ptr [rip + portal_effect_half_height]
	vmovss xmm3, dword ptr [rip + int_240980]
	mov rdi, qword ptr [rbp - 144]
	lea rsi, [rbp - 224]
	vxorps xmm0, xmm0, xmm0
	call offset_point_by_portal_matrix
	xor eax, eax
.L9f5b5:
	cmp rax, 3
	je .L9f2c8
	vmovss xmm0, dword ptr [rbp + 4*rax - 752]
	vmovss xmm1, dword ptr [GAME_EB9961C]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 224]
	vmovss dword ptr [rbp + 4*rax - 224], xmm1
	inc rax
	jmp .L9f5b5
.L9f5e9:
	lea rbx, [rbp - 224]
	lea rsi, [rbp - 660]
	push 31
	pop rdx
	lea r14, [rbp - 80]
	lea rcx, [rbp - 336]
	lea r9, [rbp - 528]
	mov rdi, rbx
	mov r8, r14
	call cast_ray
	shl r15d, 5
	lea rcx, [rip + portal_effect_color_choice]
	mov rdi, rbx
	mov rsi, r14
	lea r15, [r15 + rcx + 60]
	mov dword ptr [r15 - 20], eax
	call get_vector_distance
	mov rax, qword ptr [r14]
	mov ecx, dword ptr [r14 + 8]
	vmovss dword ptr [r15 - 16], xmm0
	mov qword ptr [r15 - 12], rax
	mov dword ptr [r15 - 4], ecx
	jmp .L9f6c3
.L9f64d:
	lea rbx, [rbp - 700]
	lea r14, [rbp - 80]
	mov rdi, rbx
	mov rsi, r14
	call get_vector_distance
	vmulss xmm0, xmm0, dword ptr [rip + int_240234]
	lea rsi, [rbp - 660]
	mov rdi, rbx
	vmovss dword ptr [rbp - 128], xmm0
	call get_vector_distance
	vaddss xmm0, xmm0, dword ptr [rip + int_240a60]
	vmovss xmm1, dword ptr [rbp - 128]
	mov rax, qword ptr [r14]
	mov ecx, dword ptr [r14 + 8]
	lea r15, [rip + data_2f5148]
	vdivss xmm0, xmm1, xmm0
	vaddss xmm0, xmm0, dword ptr [rbp - 64]
	vmovss dword ptr [rip + int_2f5138], xmm0
	mov qword ptr [rip + is_glow_line_override_on], 1
	mov qword ptr [rip + menu_options_long_2f513c], rax
	mov dword ptr [rip + menu_options_int_2f5144], ecx
.L9f6c3:
	mov eax, dword ptr [rip + raycast_hit_position_z]
	mov rcx, qword ptr [rip + raycast_hit_position_xy]
	mov dword ptr [r15 + 8], eax
	mov qword ptr [r15], rcx
.L9f6d7:
	mov esi, dword ptr [GAME_EB99614]
	lea rdi, [rip + draw_portal_effect]
	call set_render_callback
	mov r15, qword ptr [rbp - 112]
	jmp .L9c1e8
.L9f6f3:
	push 5
	pop rax
.L9f6f6:
	lea rcx, [rip + data_279d70]
	mov rdi, qword ptr [rcx + 8*rax]
	push 2
	pop rsi
	push 6
	pop rdx
	mov ecx, ebx
	jmp .L98aea
.L9f70e:
	mov dword ptr [rip + ped_model_picker_choice], r15d
.L9f715:
	push 3
	pop rdi
	call play_ui_sound
	jmp .L98c7a
.L9f722:
	mov byte ptr [rip + menu_options_byte_2f4c24], 1
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + menu_options_int_2f4c20], ecx
	jmp .L98aa9
.L9f73a:
	vmovss xmm0, dword ptr [rbp - 296]
	vmovss xmm1, dword ptr [rbp - 300]
	vxorps xmm3, xmm3, xmm3
	vaddss xmm2, xmm0, dword ptr [rip + int_23ffc8]
	vaddss xmm0, xmm0, dword ptr [rip + int_240474]
	vmovss dword ptr [rbp - 64], xmm0
	vmovsd xmm0, qword ptr [rbp - 304]
	vaddps xmm0, xmm0, xmmword ptr [rip + menu_options_block_242410]
	vmovaps xmmword ptr [rbp - 128], xmm0
	call add_explosion_at_position
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovss xmm2, dword ptr [rbp - 64]
	vmovaps ymm1, ymmword ptr [rip + menu_options_block_245380]
	lea rsi, [rbp - 496]
	vmovlps qword ptr [rsi], xmm0
	vmovss dword ptr [rsi + 8], xmm2
	and dword ptr [rsi + 12], 0
	vmovups ymmword ptr [rsi + 16], ymm1
	mov qword ptr [rsi + 48], 1
	and qword ptr [rsi + 56], 0
	push 8
	pop rdx
	lea rcx, [rbp - 640]
	mov edi, NATIVE_ADD_EXPLOSION_WITH_USER_VFX
	vzeroupper
	call call_native_guarded
	jmp .L98359
	.size run_queued_menu_action, . - run_queued_menu_action
.endif

// Tells whether an option's value counts as on, not Off or Game.
.ifndef FROM_C_is_setting_value_on
	.section .text.is_setting_value_on,"ax",@progbits
	.globl is_setting_value_on
	.type is_setting_value_on,@function
is_setting_value_on:
	mov dl, byte ptr [rdi]
	xor ecx, ecx
	cmp dl, 4
	jne .Ladc26
	mov rax, qword ptr [rdi + 40]
	test rax, rax
	je .Ladc24
	mov rcx, qword ptr [rax]
	jmp .Ladc26
.Ladc24:
	xor ecx, ecx
.Ladc26:
	cmp qword ptr [rdi + 16], 0
	je .Ladc71
	push 1
	pop rax
	cmp dl, 2
	jne .Ladc36
.Ladc35:
	ret
.Ladc36:
	test rcx, rcx
	je .Ladc71
	movzx edx, byte ptr [rcx]
	cmp edx, 71
	je .Ladc56
	cmp edx, 79
	jne .Ladc71
	cmp byte ptr [rcx + 1], 102
	jne .Ladc71
	cmp byte ptr [rcx + 2], 102
	je .Ladc35
	jmp .Ladc71
.Ladc56:
	cmp byte ptr [rcx + 1], 97
	jne .Ladc71
	cmp byte ptr [rcx + 2], 109
	mov eax, 0
	jne .Ladc35
	xor eax, eax
	cmp byte ptr [rcx + 3], 101
	sete al
	ret
.Ladc71:
	xor eax, eax
	ret
	.size is_setting_value_on, . - is_setting_value_on
.endif

// Returns the position of the nth saved item of a kind.
.ifndef FROM_C_find_nth_saved_item
	.section .text.find_nth_saved_item,"ax",@progbits
	.globl find_nth_saved_item
	.type find_nth_saved_item,@function
find_nth_saved_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, esi
	mov r14d, edi
	call get_saved_item_count
	mov r12, qword ptr [rip + favorite_vehicle_list]
	mov r15d, eax
	xor r13d, r13d
	add r12, 16
.Lea8e4:
	test ebx, ebx
	js .Lea90a
	cmp r13, r15
	jae .Lea90a
	mov rdi, r12
	mov esi, r14d
	call is_saved_item_of_kind
	test eax, eax
	je .Lea901
	sub ebx, 1
	jb .Lea90f
.Lea901:
	inc r13
	add r12, 32
	jmp .Lea8e4
.Lea90a:
	push -1
	pop rax
	jmp .Lea912
.Lea90f:
	mov eax, r13d
.Lea912:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_nth_saved_item, . - find_nth_saved_item
.endif

// Returns the number of saved items, at most 200.
.ifndef FROM_C_get_saved_item_count
	.section .text.get_saved_item_count,"ax",@progbits
	.globl get_saved_item_count
	.type get_saved_item_count,@function
get_saved_item_count:
	cmp dword ptr [rip + are_favorites_loaded], 0
	je .Lea995
	mov rax, qword ptr [rip + favorite_vehicle_list]
	mov ecx, 200
	mov eax, dword ptr [rax + 8]
	cmp ax, 200
	cmovb ecx, eax
	movzx eax, cx
	ret
.Lea995:
	xor eax, eax
	ret
	.size get_saved_item_count, . - get_saved_item_count
.endif

// Checks the kind of a saved item and that its model is allowed.
.ifndef FROM_C_is_saved_item_of_kind
	.section .text.is_saved_item_of_kind,"ax",@progbits
	.globl is_saved_item_of_kind
	.type is_saved_item_of_kind,@function
is_saved_item_of_kind:
	mov eax, dword ptr [rdi + 8]
	mov ecx, eax
	shr eax, 28
	and ecx, 4034920448
	cmp ecx, 1350565888
	push 6
	pop rcx
	cmovne ecx, eax
	xor eax, eax
	cmp ecx, esi
	jne .Lea9d1
	cmp esi, 3
	je .Lea9c1
	test esi, esi
	jne .Lea9d2
.Lea9c1:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rdi]
	call is_model_allowed
	xor eax, 1
	pop rbp
.Lea9d1:
	ret
.Lea9d2:
	push 1
	pop rax
	ret
	.size is_saved_item_of_kind, . - is_saved_item_of_kind
.endif

// Returns the hash behind a row number of a dynamic list.
.ifndef FROM_C_get_list_item_hash
	.section .text.get_list_item_hash,"ax",@progbits
	.globl get_list_item_hash
	.type get_list_item_hash,@function
get_list_item_hash:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	cmp edi, 3004
	jl .Lf8bf9
	add ebx, 4294964292
	call get_saved_item_count
	cmp ebx, eax
	jae .Lf8c1e
	mov rax, qword ptr [rip + favorite_vehicle_list]
	mov ecx, ebx
	shl rcx, 5
	mov rax, qword ptr [rax + rcx + 16]
	jmp .Lf8c20
.Lf8bf9:
	cmp ebx, 2492
	jl .Lf8c1e
	add ebx, 4294964804
	cmp ebx, dword ptr [rip + spawn_file_entry_state]
	jge .Lf8c1e
	mov rax, qword ptr [rip + long_2e1db8]
	mov ecx, ebx
	mov rax, qword ptr [rax + 8*rcx]
	jmp .Lf8c20
.Lf8c1e:
	xor eax, eax
.Lf8c20:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_list_item_hash, . - get_list_item_hash
.endif

// Finds an option's table index by its key, with a small cache.
.ifndef FROM_C_find_option_index_by_key
	.section .text.find_option_index_by_key,"ax",@progbits
	.globl find_option_index_by_key
	.type find_option_index_by_key,@function
find_option_index_by_key:
	movzx ecx, dil
	lea rdx, [rip + menu_options_data_2e1b90]
	mov eax, ecx
	movzx eax, word ptr [rdx + 2*rax]
	mov rsi, qword ptr [rip + local_player_slot_table]
	imul r8, rax, 12
	cmp qword ptr [rsi + r8], rdi
	je .Lfcf95
	xor r8d, r8d
	push -1
	pop rax
.Lfcf76:
	cmp r8, 2492
	je .Lfcf95
	cmp qword ptr [rsi], rdi
	je .Lfcf8d
	inc r8
	add rsi, 12
	jmp .Lfcf76
.Lfcf8d:
	mov eax, r8d
	mov word ptr [rdx + 2*rcx], r8w
.Lfcf95:
	ret
	.size find_option_index_by_key, . - find_option_index_by_key
.endif

// Adds an option to the favorites list or removes it.
.ifndef FROM_C_toggle_favorite_entry
	.section .text.toggle_favorite_entry,"ax",@progbits
	.globl toggle_favorite_entry
	.type toggle_favorite_entry,@function
toggle_favorite_entry:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movsxd rcx, edi
	mov rax, qword ptr [rip + local_player_slot_table]
	imul rcx, rcx, 12
	mov rbx, qword ptr [rax + rcx]
	mov rdi, rbx
	call is_model_allowed
	test eax, eax
	je .Lfe1e8
.Lfe1e4:
	xor eax, eax
	jmp .Lfe257
.Lfe1e8:
	mov rdi, rbx
	call find_favorite_slot
	mov rcx, qword ptr [rip + outfit_config_data]
	xor edx, edx
.Lfe1f9:
	cmp rdx, 230
	je .Lfe212
	cmp qword ptr [rcx + 8*rdx + 512], 0
	je .Lfe218
	inc rdx
	jmp .Lfe1f9
.Lfe212:
	test eax, eax
	js .Lfe1e4
	jmp .Lfe21c
.Lfe218:
	test eax, eax
	js .Lfe246
.Lfe21c:
	mov edx, eax
	lea rdx, [rcx + 8*rdx + 520]
.Lfe226:
	cmp eax, 228
	jg .Lfe23c
	mov rsi, qword ptr [rdx]
	inc eax
	mov qword ptr [rdx - 8], rsi
	add rdx, 8
	jmp .Lfe226
.Lfe23c:
	and qword ptr [rcx + 2344], 0
	jmp .Lfe24e
.Lfe246:
	mov qword ptr [rcx + 8*rdx + 512], rbx
.Lfe24e:
	inc dword ptr [rip + game_native_call_count]
	push 1
	pop rax
.Lfe257:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size toggle_favorite_entry, . - toggle_favorite_entry
.endif

// Builds a catalog entry's display name with gender tag in a rotating buffer.
.ifndef FROM_C_get_catalog_entry_name
	.section .text.get_catalog_entry_name,"ax",@progbits
	.globl get_catalog_entry_name
	.type get_catalog_entry_name,@function
get_catalog_entry_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, dword ptr [rip + menu_options_int_2e2864]
	lea ecx, [rax + 1]
	and eax, 3
	imul rax, rax, 85
	mov dword ptr [rip + menu_options_int_2e2864], ecx
	lea rcx, [rip + catalog_entry_name_buffer]
	lea r14, [rcx + rax]
	mov byte ptr [rax + rcx], 0
	cmp edi, 2491
	ja .Lfee77
	mov ebx, edi
	push 4
	pop rsi
	mov rdi, r14
	mov edx, ebx
	call copy_catalog_label
	test eax, eax
	je .Lfee77
	mov edi, ebx
	call get_catalog_gender_code
	mov rdi, r14
	mov esi, eax
	call append_gender_tag
.Lfee77:
	mov rax, r14
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_catalog_entry_name, . - get_catalog_entry_name
.endif

// Copies the game label of a catalog entry, or a built-in fallback text.
.ifndef FROM_C_copy_catalog_label
	.section .text.copy_catalog_label,"ax",@progbits
	.globl copy_catalog_label
	.type copy_catalog_label,@function
copy_catalog_label:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rax, [rbp - 28]
	mov rbx, rdi
	mov r15d, esi
	mov edi, esi
	mov esi, edx
	mov rdx, rax
	call get_data_table_record
	mov r14, rax
	test rax, rax
	je .Lfef8c
	mov eax, r15d
	lea rcx, [rip + data_268180]
	imul rax, rax, 10
	movzx esi, byte ptr [rax + rcx + 6]
	add rsi, r14
	jmp .Lfef97
.Lfef8c:
	mov edi, dword ptr [rbp - 28]
	call get_data_status_text
	mov rsi, rax
.Lfef97:
	xor r15d, r15d
	test r14, r14
	mov rdi, rbx
	setne r15b
	call copy_label_text
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_catalog_label, . - copy_catalog_label
.endif

// Returns the two bit gender code of a catalog entry.
.ifndef FROM_C_get_catalog_gender_code
	.section .text.get_catalog_gender_code,"ax",@progbits
	.globl get_catalog_gender_code
	.type get_catalog_gender_code,@function
get_catalog_gender_code:
	mov rax, qword ptr [rip + menu_options_long_2d16d8]
	mov ecx, edi
	add edi, edi
	shr ecx, 2
	and dil, 6
	movzx eax, byte ptr [rax + rcx]
	lea rcx, [rip + menu_options_data_240654]
	shrx eax, eax, edi
	and eax, 3
	movsx eax, byte ptr [rax + rcx]
	ret
	.size get_catalog_gender_code, . - get_catalog_gender_code
.endif

// Returns the favorites slot holding a key, or -1.
.ifndef FROM_C_find_favorite_slot
	.section .text.find_favorite_slot,"ax",@progbits
	.globl find_favorite_slot
	.type find_favorite_slot,@function
find_favorite_slot:
	push -1
	pop rax
	test rdi, rdi
	je .Lff816
	mov rdx, qword ptr [rip + outfit_config_data]
	xor ecx, ecx
.Lff7f4:
	cmp rcx, 230
	je .Lff816
	mov rsi, qword ptr [rdx + 8*rcx + 512]
	test rsi, rsi
	je .Lff816
	cmp rsi, rdi
	je .Lff814
	inc rcx
	jmp .Lff7f4
.Lff814:
	mov eax, ecx
.Lff816:
	ret
	.size find_favorite_slot, . - find_favorite_slot
.endif

// Finds the option table index of a ped's model.
.ifndef FROM_C_find_catalog_index_of_ped
	.section .text.find_catalog_index_of_ped,"ax",@progbits
	.globl find_catalog_index_of_ped
	.type find_catalog_index_of_ped,@function
find_catalog_index_of_ped:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi + 32]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Lffe09
	mov rcx, qword ptr [rbx + 96]
	jmp .Lffe0b
.Lffe09:
	xor ecx, ecx
.Lffe0b:
	push 1
	pop rax
	mov rdx, qword ptr [rip + local_player_slot_table]
	xor esi, esi
.Lffe17:
	cmp rsi, 29904
	je .Lffe2e
	cmp qword ptr [rdx + rsi], rcx
	je .Lffe33
	inc eax
	add rsi, 12
	jmp .Lffe17
.Lffe2e:
	mov eax, 2493
.Lffe33:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size find_catalog_index_of_ped, . - find_catalog_index_of_ped
.endif

// Returns a text from a string table by entry index.
.ifndef FROM_C_get_catalog_group_text
	.section .text.get_catalog_group_text,"ax",@progbits
	.globl get_catalog_group_text
	.type get_catalog_group_text,@function
get_catalog_group_text:
	movsxd rax, edi
	lea rcx, [rip + data_2668f0]
	shl rax, 4
	movzx ecx, word ptr [rax + rcx + 14]
	lea rax, [rip + data_26eb50]
	add rax, rcx
	ret
	.size get_catalog_group_text, . - get_catalog_group_text
.endif

// Returns the text explaining why an action cannot run now.
.ifndef FROM_C_get_blocked_reason_text
	.section .text.get_blocked_reason_text,"ax",@progbits
	.globl get_blocked_reason_text
	.type get_blocked_reason_text,@function
get_blocked_reason_text:
	test dil, 1
	jne .L16250a
	test dil, 4
	jne .L162516
	test dil, 2
	jne .L162522
	test dil, 16
	jne .L16252e
	test dil, 64
	jne .L16253a
	test dil, 8
	lea rax, [rip + aNoControl]
	lea rdi, [rip + aScreenFaded]
	cmove rdi, rax
	jmp translate_text
.L16250a:
	lea rdi, [rip + aNoPlayer_0]
	jmp translate_text
.L162516:
	lea rdi, [rip + aLoading_0]
	jmp translate_text
.L162522:
	lea rdi, [rip + aPaused_0]
	jmp translate_text
.L16252e:
	lea rdi, [rip + aSwitching]
	jmp translate_text
.L16253a:
	lea rdi, [rip + aPlayerDead]
	jmp translate_text
	.size get_blocked_reason_text, . - get_blocked_reason_text
.endif

// Unsure: calls a native for one action and plays the menu response.
.ifndef FROM_C_finish_effect_action
	.section .text.finish_effect_action,"ax",@progbits
	.globl finish_effect_action
	.type finish_effect_action,@function
finish_effect_action:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 32], ymm0
	cmp edi, 20
	jne .L1888e0
	lea rcx, [rbp - 32]
	mov edi, NATIVE_SKIP_RADIO_FORWARD
	xor esi, esi
	xor edx, edx
	vzeroupper
	call call_native_guarded
.L1888e0:
	push 3
	pop rdi
	vzeroupper
	call play_ui_sound
	add rsp, 32
	pop rbp
	ret
	.size finish_effect_action, . - finish_effect_action
.endif

// Unsure: tests whether a row kind belongs to a fixed set.
.ifndef FROM_C_is_special_menu_row_kind
	.section .text.is_special_menu_row_kind,"ax",@progbits
	.globl is_special_menu_row_kind
	.type is_special_menu_row_kind,@function
is_special_menu_row_kind:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, edi
	push 1
	pop rbx
	cmp edi, 48
	ja .L1961b0
	mov eax, r14d
	movabs rcx, 284223756076672
	bt rcx, rax
	jb .L1961f5
.L1961b0:
	lea eax, [r14 - 216]
	cmp eax, 9
	ja .L1961c6
	mov ecx, 515
	bt ecx, eax
	jb .L1961f5
.L1961c6:
	cmp r14d, 113
	je .L1961f5
	cmp r14d, 123
	je .L1961f5
	mov edi, r14d
	call is_row_in_listed_set
	test eax, eax
	jne .L1961f5
	xor ebx, ebx
	cmp r14d, 155
	jne .L1961f5
	push 1
	pop rdi
	pop rbx
	pop r14
	pop rbp
	jmp is_picture_feature_enabled
.L1961f5:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_special_menu_row_kind, . - is_special_menu_row_kind
.endif

// Unsure: checks whether the selected row's hash is in a fixed list for certain row kinds.
.ifndef FROM_C_is_row_in_listed_set
	.section .text.is_row_in_listed_set,"ax",@progbits
	.globl is_row_in_listed_set
	.type is_row_in_listed_set,@function
is_row_in_listed_set:
	lea eax, [rdi - 23]
	cmp eax, 45
	ja .L1962a0
	movabs rcx, 35184372089089
	bt rcx, rax
	jb .L1962aa
.L1962a0:
	xor eax, eax
	cmp edi, 255
	jne .L1962d9
.L1962aa:
	mov ecx, dword ptr [rip + open_submenu_index]
	mov rax, qword ptr [rip + item_info_records]
	xor edx, edx
	lea rsi, [rip + menu_options_data_27dba0]
	imul rcx, rcx, 20
	mov ecx, dword ptr [rax + rcx]
	push 1
	pop rax
.L1962ca:
	cmp rdx, 48
	je .L1962da
	cmp dword ptr [rdx + rsi], ecx
	lea rdx, [rdx + 4]
	jne .L1962ca
.L1962d9:
	ret
.L1962da:
	mov edx, 203
	lea rsi, [rip + menu_options_data_27dbd0]
	xor edi, edi
.L1962e8:
	cmp edi, edx
	jae .L19630d
	lea r8d, [rdx + rdi]
	shr r8d
	mov r9d, dword ptr [rsi + 4*r8]
	cmp r9d, ecx
	je .L1962d9
	cmp r9d, ecx
	lea r10d, [r8 + 1]
	cmovb edi, r10d
	cmovae edx, r8d
	jmp .L1962e8
.L19630d:
	xor eax, eax
	ret
	.size is_row_in_listed_set, . - is_row_in_listed_set
.endif

// Unsure: walks 51 listed toggles and returns a matching active one or a count.
.ifndef FROM_C_find_active_toggle_entry
	.section .text.find_active_toggle_entry,"ax",@progbits
	.globl find_active_toggle_entry
	.type find_active_toggle_entry,@function
find_active_toggle_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	cmp dword ptr [rip + first_person_option_choice], 0
	mov dword ptr [rbp - 44], edi
	je .L19683e
	push -1
	pop rcx
	xor eax, eax
	lea rdx, [rip + menu_options_data_225430]
	push 1
	pop rsi
	movabs r10, 4406905946145
	movabs r8, 136330582409166
	lea r9, [rip + int_2edeec]
	xor r14d, r14d
	mov r12d, ecx
	xor r15d, r15d
.L1967a3:
	cmp dword ptr [rip + int_2ede38], 0
	sete r13b
	cmp rax, 47
	setae bl
	or bl, r13b
	jne .L196836
	bt r10, rax
	jae .L1967c5
	mov r12d, eax
	jmp .L19682a
.L1967c5:
	shlx r13, rsi, rax
	test r13, r8
	je .L196805
	mov r13, qword ptr [rdx]
	cmp r13, r9
	je .L196805
	lea r11, [rip + player_size_percent]
	cmp r13, r11
	je .L196805
	lea r11, [rip + int_2edee8]
	cmp r13, r11
	je .L196805
	mov r13, qword ptr [rip + active_toggle_bits]
	mov edi, dword ptr [rbp - 44]
	mov r11d, r15d
	inc r15d
	bt r13, r11
	jae .L19682a
.L196805:
	test r12d, r12d
	js .L19681a
	lea r13d, [r14 + 1]
	cmp r14d, edi
	mov r14d, r13d
	je .L196922
.L19681a:
	cmp r14d, edi
	lea r14d, [r14 + 1]
	je .L19691c
	mov r12d, ecx
.L19682a:
	inc rax
	add rdx, 48
	jmp .L1967a3
.L196836:
	mov r13d, r14d
	jmp .L196922
.L19683e:
	xor ebx, ebx
	push 1
	pop r14
	movabs r13, 2181361272061886
	movabs r15, 70438541623361
	lea r12, [rip + menu_options_data_27e3b0]
	mov qword ptr [rbp - 56], 0
.L196867:
	cmp rbx, 51
	je .L1968f3
	bt r13, rbx
	jae .L196883
	movsx edi, byte ptr [rbx + r12]
	call is_toggle_active
	jmp .L196885
.L196883:
	xor eax, eax
.L196885:
	push 1
	pop rcx
	mov rdx, rbx
	shlx rbx, rcx, rbx
	mov qword ptr [rbp - 64], r14
	lea rcx, [rdx + 1]
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 80], rcx
.L1968a0:
	test rbx, r15
	je .L1968c4
	cmp r14, 50
	ja .L1968c4
	bt r13, r14
	jae .L1968c4
	test eax, eax
	jne .L1968c4
	movsx edi, byte ptr [r14 + r12]
	call is_toggle_active
	inc r14
	jmp .L1968a0
.L1968c4:
	test eax, eax
	je .L1968e0
	mov rcx, qword ptr [rbp - 56]
	mov edi, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 64]
	lea eax, [rcx + 1]
	cmp ecx, edi
	je .L1968fb
	mov qword ptr [rbp - 56], rax
	jmp .L1968e7
.L1968e0:
	mov edi, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 64]
.L1968e7:
	mov rbx, qword ptr [rbp - 80]
	inc r14
	jmp .L196867
.L1968f3:
	mov rsi, qword ptr [rbp - 56]
	mov cl, 1
	jmp .L19690d
.L1968fb:
	mov rdx, qword ptr [rbp - 72]
	mov esi, eax
	cmp rdx, 51
	movsx edx, byte ptr [rdx + r12]
	setae cl
.L19690d:
	test edi, edi
	push -99
	pop rax
	cmovs eax, esi
	test cl, cl
	cmove eax, edx
	jmp .L196931
.L19691c:
	mov r13d, r14d
	mov r12d, eax
.L196922:
	test edi, edi
	push -99
	pop rax
	cmovs eax, r13d
	test bl, bl
	cmove eax, r12d
.L196931:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_active_toggle_entry, . - find_active_toggle_entry
.endif

// Tells whether the option with this id is currently switched on.
.ifndef FROM_C_is_toggle_active
	.section .text.is_toggle_active,"ax",@progbits
	.globl is_toggle_active
	.type is_toggle_active,@function
is_toggle_active:
	cmp edi, 63
	jne .L19694c
	mov eax, dword ptr [rip + int_2ede38]
	ret
.L19694c:
	jbe .L19695b
	shrx rax, qword ptr [rip + active_toggle_bits], rdi
	and eax, 1
	ret
.L19695b:
	mov eax, edi
	lea rcx, [rip + wardrobe_slot_counts]
	mov ecx, dword ptr [rcx + 4*rax]
	xor eax, eax
	cmp ecx, 2
	setge al
	ret
	.size is_toggle_active, . - is_toggle_active
.endif

// Returns why an option cannot be used, or nothing.
.ifndef FROM_C_get_option_unavailable_reason
	.section .text.get_option_unavailable_reason,"ax",@progbits
	.globl get_option_unavailable_reason
	.type get_option_unavailable_reason,@function
get_option_unavailable_reason:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 627065227316
	mov eax, dword ptr [rax]
	test al, al
	js .L1b65db
	xor eax, eax
	jmp .L1b6694
.L1b65db:
	mov rbx, rdi
	lea rax, [rip + is_display_bit5_on]
	cmp rdi, rax
	je .L1b6602
	lea rax, [rip + is_display_bit6_on]
	cmp rbx, rax
	jne .L1b660b
.if GAME_VERSION == 1002
	lea rax, [rip + menu_options_data_257819]
.else
	lea rax, [rip + data_25aa6f_v3]
.endif
	jmp .L1b6694
.L1b6602:
	call are_display_hooks_installed
	test eax, eax
	je .L1b6684
.L1b660b:
	lea rax, [rip + display_option_first_setting]
	cmp rbx, rax
	je .L1b6664
	lea rax, [rip + display_option_second_setting]
	cmp rbx, rax
	je .L1b6664
	lea rax, [rip + is_outfit_protection_enabled]
	cmp rbx, rax
	je .L1b668d
	lea rsi, [rip + is_video_flag_bit20_enabled]
	xor eax, eax
	lea rdx, [rip + menu_options_data_2ceb18]
	lea rdi, [rip + menu_options_data_257819]
	lea rcx, [rip + is_display_bit7_on]
	cmp rbx, rsi
	cmove rax, rdi
	cmp rbx, rdx
	cmove rax, rdi
	cmp rbx, rcx
	cmove rax, rdi
	jmp .L1b6694
.L1b6664:
	call are_display_hooks_installed
	test eax, eax
	je .L1b6684
	xor eax, eax
	cmp byte ptr [GAME_E4E7650], 0
	lea rcx, [rip + aPs5ProOnly]
	cmove rax, rcx
	jmp .L1b6694
.L1b6684:
	lea rax, [rip + data_258212]
	jmp .L1b6694
.L1b668d:
	lea rax, [rip + aModelSwapDoesI]
.L1b6694:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_option_unavailable_reason, . - get_option_unavailable_reason
.endif

// Returns whether one of three graphics options should be active.
.ifndef FROM_C_is_display_option_on
	.section .text.is_display_option_on,"ax",@progbits
	.globl is_display_option_on
	.type is_display_option_on,@function
is_display_option_on:
	test edi, edi
	je .L1b9c9c
	cmp byte ptr [GAME_E4E7650], 0
	je .L1b9ca7
	cmp edi, 1
	jne .L1b9cae
	mov eax, dword ptr [rip + display_option_first_setting]
	cmp eax, 1
	jmp .L1b9cb7
.L1b9c9c:
	mov edi, dword ptr [rip + is_display_bit5_on]
	.byte 0xe9,0x41,0x00,0x00,0x00
.L1b9ca7:
	xor edi, edi
	.byte 0xe9,0x3a,0x00,0x00,0x00
.L1b9cae:
	mov eax, dword ptr [rip + display_option_second_setting]
	cmp eax, 2
.L1b9cb7:
	sete al
	movzx edi, al
	.byte 0xe9,0x26,0x00,0x00,0x00
	.size is_display_option_on, . - is_display_option_on
.endif

// Keeps a set of saved float settings and the game memory fields they override in step.
.ifndef FROM_C_sync_saved_float_values
	.section .text.sync_saved_float_values,"ax",@progbits
	.globl sync_saved_float_values
	.type sync_saved_float_values,@function
sync_saved_float_values:
.if GAME_VERSION == 1002
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	imul esi, ecx
	mov ebx, r9d
	xor r12d, r12d
	mov qword ptr [rbp - 48], r8
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 64], rdi
	mov dword ptr [rbp - 52], ecx
	mov qword ptr [rbp - 80], rsi
.L1c8dfb:
	cmp r12, qword ptr [rbp - 80]
	je .L1c8ee0
	test ebx, ebx
	jne .L1c8e1a
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax + 96]
	bt eax, r12d
	jae .L1c8ed8
.L1c8e1a:
	mov eax, r12d
	xor edx, edx
	xor r13d, r13d
	div dword ptr [rbp - 52]
	mov rcx, qword ptr [rbp - 64]
	mov edi, dword ptr [rcx + 4*rax]
	mov rax, qword ptr [rbp - 72]
	movzx r15d, word ptr [rax + 2*rdx]
	call find_registry_entry_by_hash
	test rax, rax
	je .L1c8e4a
	cmp qword ptr [rax + 40], 0
	mov r13d, dword ptr [rax + 4]
	je .L1c8e4f
.L1c8e4a:
	xor r14d, r14d
	jmp .L1c8e53
.L1c8e4f:
	mov r14, qword ptr [rax + 8]
.L1c8e53:
	mov rdi, r14
	call is_valid_pointer
	cmp r13d, 65
	setb cl
	and cl, al
	cmp cl, 1
	jne .L1c8ed8
	mov eax, r13d
	xor edx, edx
	imul rcx, rax, 12
	add rcx, 12
.L1c8e76:
	lea rax, [rdx + 12]
	cmp rcx, rax
	je .L1c8ed8
	cmp dword ptr [r14 + rdx], r15d
	mov rdx, rax
	jne .L1c8e76
	test ebx, ebx
	je .L1c8ebc
	vmovss xmm0, dword ptr [r14 + rax - 8]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L1c8e9f
	jnp .L1c8ed8
.L1c8e9f:
	mov rdx, qword ptr [rbp - 48]
	vmovss dword ptr [rdx + 4*r12], xmm0
	push 1
	pop rcx
	shlx ecx, ecx, r12d
	or dword ptr [rdx + 96], ecx
	and dword ptr [r14 + rax - 8], 0
	jmp .L1c8ed8
.L1c8ebc:
	mov rdx, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [rdx + 4*r12]
	vmovss dword ptr [r14 + rax - 8], xmm0
	push -2
	pop rax
	mov ecx, r12d
	rol eax, cl
	and dword ptr [rdx + 96], eax
.L1c8ed8:
	inc r12
	jmp .L1c8dfb
.L1c8ee0:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.else
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	imul esi, ecx
	xor r12d, r12d
	mov dword ptr [rbp - 44], r9d
	mov qword ptr [rbp - 56], r8
	mov qword ptr [rbp - 80], rdx
	mov qword ptr [rbp - 72], rdi
	mov dword ptr [rbp - 60], ecx
	mov qword ptr [rbp - 88], rsi
.Lv3_1c9249:
	cmp r12, qword ptr [rbp - 88]
	je .Lv3_1c9357
	cmp dword ptr [rbp - 44], 0
	jne .Lv3_1c926a
	mov rax, qword ptr [rbp - 56]
	mov eax, dword ptr [rax + 96]
	bt eax, r12d
	jae .Lv3_1c934f
.Lv3_1c926a:
	mov eax, r12d
	xor edx, edx
	div dword ptr [rbp - 60]
	mov rcx, qword ptr [rbp - 80]
	movzx r13d, word ptr [rcx + 2*rdx]
	push 5
	pop r15
	cmp r13d, 645
	ja .Lv3_1c92a1
	push 4
	pop r15
	cmp r13w, 95
	ja .Lv3_1c92a1
	xor ecx, ecx
	cmp r13w, 93
	setae cl
	lea r15d, [rcx + 2*rcx]
.Lv3_1c92a1:
	mov rcx, qword ptr [rbp - 72]
	mov edi, dword ptr [rcx + 4*rax]
	call find_registry_entry_by_hash
	test rax, rax
	je .Lv3_1c92c2
	cmp qword ptr [rax + 40], 0
	mov ebx, dword ptr [rax + 4]
	jne .Lv3_1c92c4
	mov r14, qword ptr [rax + 8]
	jmp .Lv3_1c92c7
.Lv3_1c92c2:
	xor ebx, ebx
.Lv3_1c92c4:
	xor r14d, r14d
.Lv3_1c92c7:
	mov rdi, r14
	call is_valid_pointer
	cmp ebx, 65
	setb cl
	and cl, al
	cmp cl, 1
	jne .Lv3_1c934f
	mov eax, ebx
	add r15d, r13d
	xor edx, edx
	imul rcx, rax, 12
	add rcx, 12
.Lv3_1c92eb:
	lea rax, [rdx + 12]
	cmp rcx, rax
	je .Lv3_1c934f
	cmp dword ptr [r14 + rdx], r15d
	mov rdx, rax
	jne .Lv3_1c92eb
	cmp dword ptr [rbp - 44], 0
	je .Lv3_1c9333
	vmovss xmm0, dword ptr [r14 + rax - 8]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .Lv3_1c9316
	jnp .Lv3_1c934f
.Lv3_1c9316:
	mov rdx, qword ptr [rbp - 56]
	vmovss dword ptr [rdx + 4*r12], xmm0
	push 1
	pop rcx
	shlx ecx, ecx, r12d
	or dword ptr [rdx + 96], ecx
	and dword ptr [r14 + rax - 8], 0
	jmp .Lv3_1c934f
.Lv3_1c9333:
	mov rdx, qword ptr [rbp - 56]
	vmovss xmm0, dword ptr [rdx + 4*r12]
	vmovss dword ptr [r14 + rax - 8], xmm0
	push -2
	pop rax
	mov ecx, r12d
	rol eax, cl
	and dword ptr [rdx + 96], eax
.Lv3_1c934f:
	inc r12
	jmp .Lv3_1c9249
.Lv3_1c9357:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.endif
	.size sync_saved_float_values, . - sync_saved_float_values
.endif

// Runs the pressed option, with refusal messages and logging of the action.
.ifndef FROM_C_activate_menu_option
	.section .text.activate_menu_option,"ax",@progbits
	.globl activate_menu_option
	.type activate_menu_option,@function
activate_menu_option:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 8]
	test rdi, rdi
	je .L1cb005
	call translate_text
	mov rdx, rax
	jmp .L1cb00c
.L1cb005:
	lea rdx, [rip + data_265828]
.L1cb00c:
	lea rdi, [rip + byte_2d43dc]
	lea rsi, [rip + refusal_message_count]
	call copy_utf8_string
	cmp dword ptr [rip + integrity_failure_code], 0
	je .L1cb04d
	lea rdi, [rip + aThisCopyOfLeon_0]
.L1cb02f:
	call translate_text
.L1cb034:
	mov rdi, rax
.L1cb037:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	jmp show_refusal_message
.L1cb04d:
	mov esi, dword ptr [rip + menu_page_number]
	mov rdx, qword ptr [rbx + 8]
	mov ecx, dword ptr [rbx + 4]
	mov rax, qword ptr [rbx + 16]
	test rax, rax
	je .L1cb068
	mov r8d, dword ptr [rax]
	jmp .L1cb06b
.L1cb068:
	xor r8d, r8d
.L1cb06b:
	lea rdi, [rip + aActPDSADVD]
	xor eax, eax
	call write_log_line
	movzx eax, byte ptr [rbx + 2]
	lea ecx, [rax - 30]
	cmp ecx, 56
	ja .L1cb0b5
	movabs rdx, 1147890140315649
	bt rdx, rcx
	jb .L1cb0bd
	cmp rcx, 56
	jne .L1cb0b5
	mov r14d, dword ptr [rbx + 4]
	cmp r14d, 3
	je .L1cb2c6
	cmp r14d, 6
	je .L1cb2c6
	jmp .L1cb0e4
.L1cb0b5:
	lea edx, [rax - 1]
	cmp edx, 5
	jae .L1cb0e4
.L1cb0bd:
	lea edx, [rax - 1]
	cmp edx, 95
	ja .L1cbec1
	lea rsi, [rip + jpt_1CB0D7]
	movsxd rdx, dword ptr [rsi + 4*rdx]
	add rdx, rsi
	jmp rdx
	mov dword ptr [rip + vehicle_menu_offset_choice], ecx
	jmp .L1cc2b2
.L1cb0e4:
	cmp dword ptr [rip + game_blocking_state_flags], 0
	je .L1cb0bd
	mov edx, dword ptr [rip + menu_frame_counter]
	sub edx, dword ptr [rip + menu_open_changed_frame]
	cmp edx, 59
	ja .L1cb0bd
	mov edi, dword ptr [rip + game_blocking_state_flags]
	call get_blocked_reason_text
	mov rdi, rax
	call show_refusal_message
	movzx esi, byte ptr [rbx + 2]
	mov edx, dword ptr [rip + game_blocking_state_flags]
	push 5
	pop rdi
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp log_bad_pointer_guard
	mov dword ptr [rip + picked_option_value], eax
	jmp .L1cc2b2
	mov esi, dword ptr [rbx + 4]
	xor edi, edi
	cmp eax, 14
	lea rdx, [rbp - 52]
	sete dil
	or edi, 2
	call get_data_table_record
	test rax, rax
	je .L1cbae7
	vmovups xmm0, xmmword ptr [rax]
	vmovaps xmmword ptr [rip + block_2e0ee0], xmm0
	mov rax, qword ptr [rax + 16]
	and dword ptr [rip + menu_options_int_2e0ef0], 0
	mov qword ptr [rip + menu_options_long_2e0ef4], rax
	and dword ptr [rip + menu_options_int_2e0efc], 0
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + int_2e0ecc], eax
	movzx eax, byte ptr [rbx + 2]
	mov dword ptr [rip + picked_option_value], eax
	jmp .L1cc2b2
	mov al, byte ptr [rbx + 4]
	push 1
	pop rcx
	shlx eax, ecx, eax
	or dword ptr [rip + portal_shot_request_bits], eax
	jmp .L1cc2b2
	mov ebx, dword ptr [rbx + 4]
	mov edx, dword ptr [rip + camera_step_setting]
	lea rdi, [rip + menu_options_data_2c406c]
	push 8
	pop rsi
	cmp ebx, 1
	jne .L1cbb43
	push 1
	pop rcx
	call find_stepped_list_value
	cmp eax, dword ptr [rip + camera_step_setting]
	jne .L1cbdf1
	lea rdi, [rip + aAlreadyAtTheHi]
	jmp .L1cb02f
	cmp dword ptr [rbx + 4], 2
	jne .L1cbb6b
	mov dword ptr [rip + int_2eddc0], 1
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	inc eax
	mov dword ptr [rip + int_2e23d8], eax
	jmp .L1cc2b2
	mov edi, dword ptr [rbx + 4]
	test edi, edi
	js .L1cbe0a
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp jump_to_search_result
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L1cbec1
	mov dword ptr [rip + has_integrity_block_override], 1
	mov eax, dword ptr [rip + menu_frame_counter]
	inc eax
	mov dword ptr [rip + integrity_block_frame], eax
	jmp .L1cbec1
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + storm_chase_request], eax
	jmp .L1cc2b2
	mov dword ptr [rip + int_2f1e78], 1
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	mov ecx, eax
	and ecx, -2
	cmp ecx, 60
	jne .L1cbb7a
	mov dword ptr [rip + vehicle_menu_entry_argument], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + pending_ped_action], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + int_2ee614], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	inc eax
	mov dword ptr [rip + int_2f2408], eax
	jmp .L1cc2b2
	mov r14d, dword ptr [rbx + 4]
.L1cb2c6:
	call get_helper_status_block
	test rax, rax
	je .L1cb309
	cmp r14d, 8
	setne al
	cmp r14d, 16
	setl cl
	test al, cl
	jne .L1cb315
	call is_overlay_blocking_screen
	test eax, eax
	jne .L1cb2fd
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .L1cb2fd
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L1cb331
.L1cb2fd:
	lea rdi, [rip + aPlayInStoryMod]
	jmp .L1cb02f
.L1cb309:
	lea rdi, [rip + aUpdateLeonidal_0]
	jmp .L1cb02f
.L1cb315:
	cmp r14d, 1
	jne .L1cb331
	mov rax, qword ptr [rip + plugin_shared_data]
	mov dword ptr [rax + 123120], 1
	jmp .L1cc2b2
.L1cb331:
	mov rbx, qword ptr [rip + plugin_shared_data]
	mov r15d, dword ptr [rbx + 123128]
	cmp r14d, 8
	jne .L1cbb10
	cmp dword ptr [rip + is_menu_open], 0
	je .L1cc2b2
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 164
	jne .L1cc2b2
	call get_active_plugin_record
	cmp r15d, dword ptr [rax + 728]
	jne .L1cc2b2
	mov ecx, dword ptr [rbx + 123124]
	cmp ecx, dword ptr [rax + 732]
	jae .L1cc2b2
	imul rdx, rcx, 360
	cmp dword ptr [rax + rdx + 988], 4
	jne .L1cc2b2
	mov r15d, dword ptr [rax + 4*rcx + 272]
	test r15d, r15d
	jne .L1cbb16
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	cmp rax, 9
	ja .L1cc2b2
	imul rax, rax, 24
	lea rcx, [rip + data_222860]
	mov eax, dword ptr [rax + rcx]
	jmp .L1cbf83
	mov dword ptr [rip + int_2ecd74], 1
	jmp .L1cc2b2
	call save_layout_file
	call get_theme_settings_block
	mov rdi, rax
	call save_theme_file
	jmp .L1cbec1
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + int_2fffdc], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + spooner_action_cooldown], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	inc eax
	mov dword ptr [rip + int_2deac0], eax
	jmp .L1cc2b2
	mov dword ptr [rip + int_2ece38], 1
	jmp .L1cc2b2
	mov eax, dword ptr [rip + menu_tab_depth]
	mov edi, dword ptr [rbx + 4]
	lea rsi, [rip + held_key_codes]
	xor edx, edx
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
.L1cb453:
	cmp rcx, rdx
	je .L1cbc83
	cmp dword ptr [rsi], 66
	je .L1cbc81
	inc rdx
	add rsi, 4
	jmp .L1cb453
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + chaos_option_request], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	cmp eax, 40
	jne .L1cbb87
	mov dword ptr [rip + int_2fff48], 1
	jmp .L1cc2b2
	mov edi, dword ptr [rbx + 4]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp queue_menu_command
	mov dword ptr [rip + chaos_weapon_choice], 1
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	inc eax
	mov dword ptr [rip + int_2f9158], eax
	jmp .L1cc2b2
	mov dword ptr [rip + int_2f3b08], 1
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + int_2ed2e0], eax
	jmp .L1cc2b2
	mov dword ptr [rip + int_2effa0], 1
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	cmp eax, 1
	adc eax, 0
	mov dword ptr [rip + vehicle_paint_menu_choice], eax
	jmp .L1cc2b2
	mov rax, qword ptr [rip + model_entry_table]
	movsxd rcx, dword ptr [rbx + 4]
	mov eax, dword ptr [rax + 8*rcx]
	mov dword ptr [rip + int_2efd98], eax
	jmp .L1cc2b2
	movsxd rax, dword ptr [rbx + 4]
	lea rcx, [rip + data_281620]
	mov edi, dword ptr [rcx + 4*rax]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp play_frontend_sound
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + int_2f1780], eax
	jmp .L1cc2b2
	mov ebx, dword ptr [rbx + 4]
	call get_theme_settings_block
	movsxd rcx, dword ptr [rip + open_picture_setting_index]
	mov dword ptr [rax + 4*rcx + 8], ebx
	push 8
	pop rdi
	call start_theme_apply_delay
	jmp .L1cbe03
	xor eax, eax
	lea rcx, [rip + menu_options_data_2c4050]
	lea rdx, [rip + menu_options_data_2cb840]
.L1cb584:
	cmp rax, 28
	je .L1cbebb
	mov esi, dword ptr [rax + rcx]
	mov dword ptr [rax + rdx], esi
	add rax, 4
	jmp .L1cb584
	movsxd rax, dword ptr [rbx + 4]
	cmp rax, 255
	jle .L1cbb9b
	mov rcx, rax
	lea rdx, [rip + data_270560]
	shl rcx, 4
	mov ecx, dword ptr [rcx + rdx - 4092]
	mov dword ptr [rip + int_2f1798], ecx
	lea rcx, [rip + data_281ff0]
	movzx eax, byte ptr [rax + rcx - 256]
	jmp .L1cbba5
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + int_2ecd90], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + vehicle_menu_option_value], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	mov ecx, 4294966296
	cmp rax, rcx
	jne .L1cbbb2
	mov r14, qword ptr [rip + wardrobe_group_data]
	lea r15, [rip + wardrobe_entry_values]
	xor r12d, r12d
	add r14, 44
	push 1
	pop rbx
.L1cb61e:
	movsxd rax, dword ptr [rip + wardrobe_entry_count]
	cmp r12, rax
	jge .L1cbc1c
	cmp dword ptr [r14 - 8], 0
	je .L1cb655
	cmp dword ptr [r14 - 4], 0
	jne .L1cb655
	cmp dword ptr [r14], 7
	jne .L1cb655
	movsxd rax, dword ptr [r15]
	mov edi, dword ptr [r14 - 44]
	mov edx, ebx
	mov esi, dword ptr [r14 + 4*rax - 40]
	call update_recent_list
.L1cb655:
	inc r12
	add r14, 48
	add r15, 4
	jmp .L1cb61e
	mov eax, dword ptr [rip + model_list_kind]
	cmp eax, 3
	jne .L1cbc2b
	cmp dword ptr [rip + dress_target_mode], 0
	je .L1cc013
	mov eax, dword ptr [rip + open_theme_part_index]
	mov dword ptr [rip + int_2e2b6c], eax
	mov edi, dword ptr [rbx + 4]
	call get_highlighted_preset_hash
	mov qword ptr [rip + pending_dress_item], rax
	jmp .L1cc2b2
	mov ebx, dword ptr [rbx + 4]
	test ebx, ebx
	js .L1cbe28
	mov eax, 772
	mov ecx, ebx
	bextr eax, ebx, eax
	and ecx, 2147483407
	cmp ecx, 2
	je .L1cbfc9
	cmp ecx, 1
	jne .L1cbfee
	mov dword ptr [rip + int_2f3048], eax
	jmp .L1cc2b2
	mov dword ptr [rip + pee_action_request], 1
	jmp .L1cc2b2
	push 3
	pop rdi
	call play_ui_sound
	mov edi, dword ptr [rbx + 4]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp post_sound_or_event_code
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + ped_option_apply_delay], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + int_2ebe70], eax
	jmp .L1cc2b2
	mov dword ptr [rip + int_2efff4], 1
	jmp .L1cc2b2
	movsxd rax, dword ptr [rip + label_group_id]
	lea rcx, [rip + pointer_23c930]
	imul rax, rax, 24
	mov rax, qword ptr [rax + rcx]
	movsxd rcx, dword ptr [rbx + 4]
	mov eax, dword ptr [rax + 8*rcx + 4]
	mov dword ptr [rip + selected_chaos_effect], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	test eax, eax
	je .L1cbeb6
	cmp eax, 2
	jne .L1cbeda
	mov dword ptr [rip + vehicle_size_percent], 100
	mov dword ptr [rip + int_2d8fb8], 1
	jmp .L1cbebb
	movsxd rax, dword ptr [rbx + 4]
	lea rcx, [rip + pointer_224fc0]
	shl rax, 4
	mov eax, dword ptr [rax + rcx + 8]
	mov dword ptr [rip + chaos_weapon_choice], eax
	jmp .L1cc2b2
	mov ecx, dword ptr [rip + menu_tab_depth]
	mov eax, dword ptr [rbx + 4]
	lea rdi, [rip + held_key_codes]
	xor esi, esi
	mov edx, ecx
	sar edx, 31
	andn edx, edx, ecx
.L1cb7c0:
	cmp rdx, rsi
	je .L1cbd12
	cmp dword ptr [rdi], 159
	je .L1cbd10
	inc rsi
	add rdi, 4
	jmp .L1cb7c0
	mov eax, dword ptr [rbx + 4]
	cmp eax, 1
	jne .L1cbad2
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + last_option_press_frame]
	cmp ecx, 120
	jb .L1cbad2
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rdi, [rip + aPressReplayAga]
	mov dword ptr [rip + last_option_press_frame], eax
	call translate_text
	mov rdi, rax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_game_text_translated
	mov dword ptr [rip + selected_chaos_effect], 1
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + int_2edb64], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	cmp eax, -4
	je .L1cb861
	cmp eax, -1
	jne .L1cb87a
	mov dword ptr [rip + int_2ede48], 1
.L1cb861:
	mov dword ptr [rip + is_outfit_pose_enabled], 0
	push 1
	pop rcx
	mov dword ptr [rip + int_2ca1f0], ecx
	mov dword ptr [rip + int_2ca1f4], ecx
.L1cb87a:
	mov dword ptr [rip + pending_preview_item], eax
	jmp .L1cbec1
	mov dword ptr [rip + int_2e2ac4], 1
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + pending_ped_effect_action], eax
	jmp .L1cc2b2
	movsxd rax, dword ptr [rbx + 4]
	test rax, rax
	js .L1cc2b2
	cmp eax, dword ptr [rip + catalog_list_mode]
	jge .L1cc2b2
	mov rcx, qword ptr [rip + position_record_list]
	shl rax, 4
	vmovss xmm0, dword ptr [rcx + rax + 4]
	vmovss dword ptr [rip + int_2e0ed0], xmm0
	vmovss xmm0, dword ptr [rcx + rax + 8]
	vmovss dword ptr [rip + int_2e0ed4], xmm0
	vmovss xmm0, dword ptr [rcx + rax + 12]
	vmovss dword ptr [rip + int_2e0ed8], xmm0
	mov dword ptr [rip + picked_option_value], 56
	jmp .L1cc2b2
	mov rax, qword ptr [rip + collectibles_data]
	test rax, rax
	je .L1cbe75
	mov ecx, dword ptr [rbx + 4]
	test ecx, ecx
	js .L1cbd61
	movzx edx, word ptr [rax + 12]
	cmp ecx, edx
	jae .L1cbd61
	imul rdx, rcx, 20
	mov r9b, 1
	movzx esi, word ptr [rax + rdx + 44]
	movzx edx, word ptr [rax + rdx + 46]
	add rdx, rsi
	jmp .L1cbd6a
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + int_2e2dfc], eax
	jmp .L1cc2b2
	mov rdi, rbx
	call handle_theme_option
	jmp .L1cbe03
	call reset_shared_palette
	call get_theme_settings_block
	mov edi, dword ptr [rax + 36]
	call push_theme_colors_to_shared
	jmp .L1cbe03
	mov dword ptr [rip + vehicle_part_save_state], 1
	jmp .L1cc2b2
	mov ecx, dword ptr [rbx + 4]
	test ecx, ecx
	js .L1cb994
	cmp dword ptr [rip + int_2f68c8], 0
	je .L1cbf8e
.L1cb994:
	cmp ecx, dword ptr [rip + teleport_entry_count]
	jge .L1cbaf3
	mov eax, ecx
	shl eax, 8
	or eax, 12
	test ecx, ecx
	push 10
	pop rdx
	cmovns edx, eax
	xor eax, eax
	lock
	cmpxchg dword ptr [rip + teleport_file_request], edx
	jne .L1cbaf3
	test ecx, ecx
	jle .L1cbec1
	mov eax, dword ptr [rip + teleport_entry_count]
	dec eax
	cmp ecx, eax
	jne .L1cbec1
	jmp .L1cc205
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + int_2ceafc], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + convoy_spawn_request], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	inc eax
	mov dword ptr [rip + int_2ee278], eax
	jmp .L1cc2b2
	mov dword ptr [rip + int_2effec], 1
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	add eax, 2
	mov dword ptr [rip + int_2ebc6c], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	inc eax
	mov dword ptr [rip + int_2ed2e4], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	add eax, 2
	mov dword ptr [rip + int_2e23cc], eax
	jmp .L1cc2b2
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + radio_action_request], eax
	jmp .L1cc2b2
	cmp byte ptr [GAME_D05CEC0], 0
	je .L1cbe8e
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + int_303568], eax
	jmp .L1cc2b2
	mov edi, dword ptr [rbx + 4]
	test edi, edi
	js .L1cbe9a
	call find_media_entry_by_name
	test rax, rax
	je .L1cbef6
	cmp dword ptr [rip + is_map_teleport_pending], 0
	jne .L1cbef6
	push 2
	pop rcx
	vmovups ymm0, ymmword ptr [rax]
	vmovups ymm1, ymmword ptr [rax + 32]
	vmovups ymmword ptr [rip + block_2ca290], ymm1
	vmovups ymmword ptr [rip + block_2ca270], ymm0
	jmp .L1cbe9d
	mov rax, qword ptr [rbx + 16]
	test rax, rax
	je .L1cbea8
	mov eax, dword ptr [rax]
	add eax, 3
	jmp .L1cbeab
.L1cbad2:
	mov dword ptr [rip + last_option_press_frame], 2147483648
	mov dword ptr [rip + int_2ebde0], eax
	jmp .L1cc2b2
.L1cbae7:
	lea rdi, [rip + aThisPlaceSData]
	jmp .L1cb02f
.L1cbaf3:
	cmp ecx, dword ptr [rip + teleport_entry_count]
	lea rax, [rip + aBusyWithAnothe]
	lea rdi, [rip + aTheFileListIsO]
	cmovl rdi, rax
	jmp .L1cb02f
.L1cbb10:
	mov ecx, dword ptr [rbx + 123124]
.L1cbb16:
	shl r15, 32
	shl ecx, 8
	mov edx, r14d
	xor eax, eax
	or rcx, r15
	or rdx, rcx
	lock
	cmpxchg qword ptr [rbx + 123048], rdx
	je .L1cc2b2
	lea rdi, [rip + aPleaseWaitForT]
	jmp .L1cb02f
.L1cbb43:
	push -1
	pop rcx
	call find_stepped_list_value
	test ebx, ebx
	je .L1cc009
	cmp eax, dword ptr [rip + camera_step_setting]
	jne .L1cbdf1
	lea rdi, [rip + aAlreadyAtTheLo]
	jmp .L1cb02f
.L1cbb6b:
	mov dword ptr [rip + int_2edd74], 1
	jmp .L1cc2b2
.L1cbb7a:
	inc eax
	mov dword ptr [rip + vehicle_drive_option_choice], eax
	jmp .L1cc2b2
.L1cbb87:
	jle .L1cbf3c
	add eax, -40
	mov dword ptr [rip + int_2fffd4], eax
	jmp .L1cc2b2
.L1cbb9b:
	mov dword ptr [rip + int_2f1798], 0
.L1cbba5:
	inc eax
	mov dword ptr [rip + int_2f177c], eax
	jmp .L1cc2b2
.L1cbbb2:
	cmp eax, -2
	jg .L1cbf5f
	mov ecx, 4294967294
	sub rcx, rax
	cmp ecx, dword ptr [rip + wardrobe_entry_count]
	jge .L1cbfa3
	mov r14, qword ptr [rip + wardrobe_group_data]
	imul r15, rcx, 48
	lea rdx, [rip + wardrobe_entry_values]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	xor edx, edx
	lea rax, [r14 + r15]
	cmp dword ptr [r14 + r15 + 40], 0
	mov edi, dword ptr [r14 + r15]
	mov ebx, dword ptr [rax + 4*rcx + 4]
	sete dl
	mov esi, ebx
	call update_recent_list
	mov eax, dword ptr [r14 + r15 + 40]
	test eax, eax
	cmove ebx, eax
	mov dword ptr [rip + chosen_variant_value], ebx
	mov eax, dword ptr [r14 + r15]
	jmp .L1cbf83
.L1cbc1c:
	mov dword ptr [rip + menu_command_code], 14
	jmp .L1cc2b2
.L1cbc2b:
	mov rcx, qword ptr [rip + model_group_entries]
	test rcx, rcx
	je .L1cc2b2
	mov edx, dword ptr [rbx + 4]
	test edx, edx
	js .L1cc2b2
	cmp edx, dword ptr [rip + model_group_entry_count]
	jge .L1cc2b2
	shl edx, 5
	test eax, eax
	lea rsi, [rip + soft_swap_reload_stage]
	mov ecx, dword ptr [rcx + rdx]
	lea rdx, [rip + soft_swap_stage]
	cmove rsi, rdx
	cmp eax, 2
	lea rax, [rip + soft_swap_wait_stage]
	cmovne rax, rsi
	mov dword ptr [rax], ecx
	jmp .L1cc2b2
.L1cbc81:
	mov ecx, edx
.L1cbc83:
	cmp ecx, eax
	sete cl
	cmp edi, 2492
	setae dl
	or dl, cl
	je .L1cbcec
	lea rcx, [rip + held_key_codes]
.L1cbc9c:
	test eax, eax
	jle .L1cbcbd
	cmp dword ptr [rcx + 4*rax - 4], 231
	lea rdx, [rax - 1]
	mov rax, rdx
	jne .L1cbc9c
	cmp edi, 2491
	jbe .L1cc038
.L1cbcbd:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 79
	jne .L1cbf10
	cmp dword ptr [rip + wardrobe_filter_setting], 0
	je .L1cbf10
	cmp edi, 2492
	jb .L1cc120
	xor edi, edi
	jmp .L1cb037
.L1cbcec:
	imul rcx, rdi, 12
	mov rax, qword ptr [rip + local_player_slot_table]
	xor edx, edx
	mov rsi, qword ptr [rax + rcx]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp open_model_picker
.L1cbd10:
	mov edx, esi
.L1cbd12:
	cmp edx, ecx
	sete dl
	cmp eax, 327
	setae sil
	or sil, dl
	je .L1cbd54
	lea rdx, [rip + held_key_codes]
.L1cbd2c:
	test ecx, ecx
	jle .L1cbd49
	cmp dword ptr [rdx + 4*rcx - 4], 234
	lea rcx, [rcx - 1]
	jne .L1cbd2c
	cmp eax, 326
	jbe .L1cc0ae
.L1cbd49:
	mov dword ptr [rip + ped_model_picker_choice], eax
	jmp .L1cc2b2
.L1cbd54:
	inc eax
	mov dword ptr [rip + convoy_option_choice], eax
	jmp .L1cc2b2
.L1cbd61:
	movzx edx, word ptr [rax + 14]
	xor esi, esi
	xor r9d, r9d
.L1cbd6a:
	mov r8, qword ptr [rip + collectibles_item_table]
	xor edi, edi
	cmp ecx, -1
	mov r10, rsi
	sete dil
.L1cbd7d:
	cmp r10, rdx
	setb r11b
	test r9b, r11b
	je .L1cbd9d
	xor r11d, r11d
	cmp dword ptr [r8 + 4*r10], 0
	sete r11b
	inc r10
	or edi, r11d
	jmp .L1cbd7d
.L1cbd9d:
	mov r9d, esi
	shl r9d, 5
	lea r9, [r9 + rax + 52]
.L1cbda9:
	cmp rsi, rdx
	jae .L1cbebb
	mov r10d, edi
	cmp ecx, -3
	jne .L1cbde4
	movzx r10d, word ptr [rax + 12]
	imul r11, r10, 20
	cmp word ptr [r9 + r11 + 6], 0
	je .L1cbde1
	mov ebx, dword ptr [r8 + 4*rsi + 512]
	xor r10d, r10d
	cmp ebx, dword ptr [r9 + r11]
	setl r10b
	jmp .L1cbde4
.L1cbde1:
	xor r10d, r10d
.L1cbde4:
	mov dword ptr [r8 + 4*rsi], r10d
	inc rsi
	add r9, 32
	jmp .L1cbda9
.L1cbdf1:
	mov dword ptr [rip + camera_step_setting], eax
	inc dword ptr [rip + game_script_call_count]
	inc dword ptr [rip + option_change_revision]
.L1cbe03:
	push 5
	jmp .L1cbec3
.L1cbe0a:
	call restore_saved_menu_position
	mov dword ptr [rip + int_2f3800], 1
	mov dword ptr [rip + int_2f37f8], 1
	jmp .L1cc2b2
.L1cbe28:
	mov eax, dword ptr [rip + menu_page_number]
	mov ecx, ebx
	neg ecx
	jo .L1cbe4e
	cmp eax, 186
	jne .L1cbe4e
	mov rdx, qword ptr [rip + spawn_queue_state]
	xor eax, eax
	lock
	cmpxchg dword ptr [rdx + 12076], ecx
	je .L1cbec1
.L1cbe4e:
	mov eax, dword ptr [rip + menu_page_number]
	xor edi, edi
	neg ebx
	jo .L1cb037
	cmp eax, 186
	jne .L1cb037
	lea rdi, [rip + aAMapIsStillUnl]
	jmp .L1cb02f
.L1cbe75:
	cmp dword ptr [rip + int_2f43e8], 0
	je .L1cc027
	lea rdi, [rip + aDataFileDiffer]
	jmp .L1cb02f
.L1cbe8e:
	lea rdi, [rip + aNoMissionIsRun]
	jmp .L1cb02f
.L1cbe9a:
	push 1
	pop rcx
.L1cbe9d:
	mov dword ptr [rip + int_2ebc84], ecx
	jmp .L1cc2b2
.L1cbea8:
	mov eax, dword ptr [rbx + 4]
.L1cbeab:
	mov dword ptr [rip + int_2f2f70], eax
	jmp .L1cc2b2
.L1cbeb6:
	call reset_handling_sliders
.L1cbebb:
	inc dword ptr [rip + game_native_call_count]
.L1cbec1:
	push 3
.L1cbec3:
	pop rdi
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	jmp play_ui_sound
.L1cbeda:
	xor eax, eax
	lea rcx, [rip + vehicle_slider_values]
.L1cbee3:
	cmp rax, 80
	je .L1cbebb
	mov dword ptr [rax + rcx], 0
	add rax, 4
	jmp .L1cbee3
.L1cbef6:
	test rax, rax
	lea rax, [rip + aTheListIsNotLo]
	lea rdi, [rip + aStillReadingTh]
	cmove rdi, rax
	jmp .L1cb02f
.L1cbf10:
	cmp edi, 2492
	jl .L1cbf27
	call get_list_item_hash
	mov qword ptr [rip + long_2e0f10], rax
	push -2
	pop rdi
.L1cbf27:
	mov dword ptr [rip + pending_outfit_menu_action], edi
	mov dword ptr [rip + pending_character_swap_steps], 2
	jmp .L1cc2b2
.L1cbf3c:
	lea edi, [rax - 20]
	cmp edi, 1
	ja .L1cbf54
	call is_entry_currently_chosen
	test eax, eax
	push 2
	pop rcx
	push 12
	pop rax
	cmove eax, ecx
.L1cbf54:
	mov dword ptr [rip + menu_command_code], eax
	jmp .L1cc2b2
.L1cbf5f:
	test eax, eax
	js .L1cbfa3
	mov edx, dword ptr [rip + selected_item_category]
	lea rsi, [rip + category_model_starts]
	mov rcx, qword ptr [rip + model_entry_table]
	cdqe
	movsxd rdx, dword ptr [rsi + 4*rdx]
	add rax, rdx
	mov eax, dword ptr [rcx + 8*rax]
.L1cbf83:
	mov dword ptr [rip + outfit_apply_stage], eax
	jmp .L1cc2b2
.L1cbf8e:
	mov dword ptr [rip + int_2e0e18], ecx
	mov dword ptr [rip + picked_option_value], 65
	jmp .L1cc2b2
.L1cbfa3:
	mov ecx, dword ptr [rip + open_submenu_index]
	mov rax, qword ptr [rip + item_info_records]
	imul rcx, rcx, 20
	cmp dword ptr [rax + rcx], 1412956220
	jne .L1cc0c3
	push 1
	pop rax
	jmp .L1cc0cc
.L1cbfc9:
	mov ebx, dword ptr [rip + spawn_file_delete_step]
	test ebx, ebx
	je .L1cc0f7
	mov eax, dword ptr [rip + spawn_file_slot_cursor]
	mov dword ptr [rip + spawn_file_slot_cursor], eax
	mov eax, dword ptr [rip + spawn_file_delete_step]
	jmp .L1cc101
.L1cbfee:
	cmp ebx, 255
	ja .L1cc0d7
	mov dword ptr [rip + spawn_file_state], 0
	jmp .L1cbec1
.L1cc009:
	call reset_camera_settings
	jmp .L1cbec1
.L1cc013:
	mov edi, dword ptr [rbx + 4]
	call get_highlighted_preset_hash
	mov qword ptr [rip + selected_preview_item], rax
	jmp .L1cc2b2
.L1cc027:
	lea rdi, [rip + aImap]
	call get_data_file_status_text
	jmp .L1cb034
.L1cc038:
	mov eax, edx
	lea rcx, [rip + menu_tab_page_stack]
	vxorps xmm0, xmm0, xmm0
	mov eax, dword ptr [rcx + 4*rax]
	vmovaps xmmword ptr [rip + chosen_nearby_ped_handle], xmm0
	sub eax, 2
	jl .L1cc075
	cmp eax, dword ptr [rip + nearby_ped_count]
	jge .L1cc075
	mov eax, eax
	mov rcx, qword ptr [rip + nearby_ped_list]
	imul rax, rax, 24
	cmp byte ptr [rcx + rax + 20], 0
	je .L1cc292
.L1cc075:
	cmp dword ptr [rip + nearby_ped_filter], 0
	jne .L1cc2aa
	cmp dword ptr [rip + picked_entity_count], 0
	jne .L1cc2aa
	lea rbx, [rip + aSelectPedsFirs]
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
	jmp .L1cb02f
.L1cc0ae:
	mov dword ptr [rip + pending_ped_option_action], eax
	mov dword ptr [rip + chosen_ped_voice_index], 538
	jmp .L1cc2b2
.L1cc0c3:
	add rax, rcx
	movzx eax, byte ptr [rax + 18]
	inc eax
.L1cc0cc:
	mov dword ptr [rip + pending_character_choice], eax
	jmp .L1cc2b2
.L1cc0d7:
	mov r14d, dword ptr [rip + spawn_file_page_id]
	mov eax, dword ptr [rip + menu_page_number]
	push 2
	pop rcx
	mov dl, 1
	mov dword ptr [rbp - 44], ecx
	cmp eax, 186
	jne .L1cc14a
	push 4
	jmp .L1cc15d
.L1cc0f7:
	mov dword ptr [rip + spawn_file_slot_cursor], 0
.L1cc101:
	lea rdi, [rip + aAnExportIsAlre]
	mov dword ptr [rip + spawn_file_delete_step], eax
	call translate_text
	test ebx, ebx
	jne .L1cb034
	jmp .L1cbec1
.L1cc120:
	mov eax, dword ptr [rip + wardrobe_filter_setting]
	cmp eax, 1
	jne .L1cc22d
	or edi, 2097152
	mov dword ptr [rip + int_2ed4a4], 1
	mov dword ptr [rip + int_2ed2e0], edi
	jmp .L1cbec1
.L1cc14a:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 187
	jne .L1cc24f
	push 5
.L1cc15d:
	pop r13
.L1cc15f:
	mov eax, r13d
	mov ecx, r14d
	lea r12d, [rbx - 256]
	and eax, -2
	xor ecx, 1
	xor eax, 4
	or ecx, eax
	lea eax, [r13 - 1]
	sete r15b
	cmp eax, 4
	ja .L1cc1b2
	mov eax, dword ptr [rip + spawn_file_state]
	cmp eax, r13d
	jne .L1cc1b2
	cmp r12d, dword ptr [rip + spawn_file_progress_count]
	jae .L1cc1b2
	cmp r13d, 4
	jb .L1cc2c4
	mov rax, qword ptr [rip + spawn_queue_state]
	cmp dword ptr [rax], 0
	je .L1cc2c4
.L1cc1b2:
	cmp r13d, 4
	jl .L1cc1cd
	mov rax, qword ptr [rip + spawn_queue_state]
	cmp dword ptr [rax], 0
	je .L1cc1cd
	lea rdi, [rip + aSpawnsStillLoa]
	jmp .L1cc1d4
.L1cc1cd:
	lea rdi, [rip + aTheFileListIsO]
.L1cc1d4:
	call translate_text
	mov rdi, rax
	xor ecx, ecx
.L1cc1de:
	cmp r14d, dword ptr [rbp - 44]
	sete al
	test r12d, r12d
	setne dl
	and al, cl
	and al, dl
	cmp al, 1
	jne .L1cc220
	add ebx, 4294967041
	cmp ebx, dword ptr [rip + spawn_file_progress_count]
	jne .L1cbec1
.L1cc205:
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + selected_menu_row]
	dec esi
	vzeroupper
	call set_page_selection_keep_scroll
	jmp .L1cbec1
.L1cc220:
	test ecx, ecx
	je .L1cb037
	jmp .L1cbec1
.L1cc22d:
	imul rcx, rdi, 12
	mov rax, qword ptr [rip + local_player_slot_table]
	xor edx, edx
	mov rsi, qword ptr [rax + rcx]
	call open_model_picker
	mov dword ptr [rip + pending_ped_effect_action], 6
	jmp .L1cc2b2
.L1cc24f:
	mov eax, dword ptr [rip + menu_page_number]
	lea r13d, [rax - 244]
	cmp r13d, 1
	jne .L1cc273
	push 4
	pop rax
	mov dword ptr [rbp - 44], eax
	push 1
	pop r13
	xor edx, edx
	jmp .L1cc15f
.L1cc273:
	add eax, 4294967049
	cmp eax, 2
	jb .L1cc28b
	xor eax, eax
	cmp r13d, 5
	sete al
	inc eax
	mov dword ptr [rbp - 44], eax
.L1cc28b:
	mov dl, 1
	jmp .L1cc15f
.L1cc292:
	add rcx, rax
	mov rax, qword ptr [rcx]
	mov qword ptr [rip + chosen_nearby_ped_handle], rax
	mov rax, qword ptr [rcx + 8]
	mov qword ptr [rip + menu_options_data_2e2f58], rax
.L1cc2aa:
	inc edi
	mov dword ptr [rip + pending_ped_row_action], edi
.L1cc2b2:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L1cc2c4:
	lea rdi, [rip + aBusyWithAnothe]
	mov dword ptr [rbp - 48], edx
	call translate_text
	mov rdi, rax
	test r15b, r15b
	je .L1cc38d
	xor ecx, ecx
	cmp dword ptr [rip + spawn_file_operation], 0
	jne .L1cc1de
	cmp dword ptr [rip + spawn_file_load_step], 0
	jne .L1cc1de
	cmp dword ptr [rip + int_2f3040], 0
	jne .L1cc1de
	cmp dword ptr [rip + spawn_file_delete_step], 0
	jne .L1cc1de
	cmp dword ptr [rip + int_2f3048], 0
	jne .L1cc1de
	mov edx, r12d
	mov rax, qword ptr [rip + spawn_file_list_data]
	imul rdx, rdx, 88
	movzx esi, byte ptr [rax + rdx + 2235]
	cmp r13d, esi
	jne .L1cc1de
	vmovups ymm0, ymmword ptr [rax + rdx + 2152]
	vmovups ymm1, ymmword ptr [rax + rdx + 2184]
	vmovups ymm2, ymmword ptr [rax + rdx + 2208]
	vmovups ymmword ptr [rip + data_2f2fe8], ymm2
	vmovups ymmword ptr [rip + spawn_file_entry_record], ymm1
	vmovups ymmword ptr [rip + spawn_file_name_text], ymm0
	mov dword ptr [rip + spawn_file_chosen_slot], r13d
	mov dword ptr [rip + spawn_file_operation], 1
	push 1
	pop rcx
	jmp .L1cc1de
.L1cc38d:
	cmp r14d, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 48]
	sete al
	or cl, al
	jne .L1cc3b0
	cmp dword ptr [rip + spawn_file_load_step], 0
	jne .L1cc3b0
	mov eax, dword ptr [rip + menu_page_open_count]
	mov dword ptr [rip + spawn_file_menu_generation], eax
.L1cc3b0:
	xor ecx, ecx
	cmp dword ptr [rip + spawn_file_operation], 0
	jne .L1cc1de
	mov edx, r12d
	mov rax, qword ptr [rip + spawn_file_list_data]
	imul rdx, rdx, 88
	movzx eax, byte ptr [rax + rdx + 2235]
	cmp r13d, eax
	jne .L1cc1de
	xor eax, eax
	cmp r14d, dword ptr [rbp - 44]
	mov ecx, r14d
	mov edx, r12d
	sete al
	shl r13d, 8
	shl ecx, 12
	shl edx, 16
	lea eax, [r13 + 2*rax]
	lea eax, [rcx + rax + 14]
	xor ecx, ecx
	or edx, eax
	xor eax, eax
	lock
	cmpxchg dword ptr [rip + spawn_file_load_step], edx
	sete cl
	jmp .L1cc1de
	.size activate_menu_option, . - activate_menu_option
.endif

// Steps an option's value up or down within limits and logs it.
.ifndef FROM_C_change_option_value
	.section .text.change_option_value,"ax",@progbits
	.globl change_option_value
	.type change_option_value,@function
change_option_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov al, byte ptr [rdi]
	mov r13, qword ptr [rdi + 16]
	mov r12d, edx
	mov r14d, esi
	mov rbx, rdi
	lea ecx, [rax - 3]
	cmp cl, 1
	ja .L1cc5d3
	mov qword ptr [rip + edited_option_value_pointer], r13
	cmp al, 4
	jne .L1cc5a8
	mov rax, qword ptr [rbx + 40]
	jmp .L1cc5aa
.L1cc5a8:
	xor eax, eax
.L1cc5aa:
	mov qword ptr [rip + edited_option_callback], rax
	xor eax, eax
	lea rcx, [rip + data_3031a0]
.L1cc5ba:
	cmp rax, 47
	je .L1cc5d1
	mov rdx, qword ptr [rbx + 8]
	mov dl, byte ptr [rdx + rax]
	mov byte ptr [rax + rcx], dl
	inc rax
	test dl, dl
	jne .L1cc5ba
.L1cc5d1:
	mov al, byte ptr [rbx]
.L1cc5d3:
	cmp al, 4
	je .L1cc67b
	movzx eax, al
	cmp eax, 3
	je .L1cc65e
	cmp eax, 2
	jne .L1cc927
	xor dword ptr [r13], 1
	cmp dword ptr [r13], 0
	je .L1cc62a
	lea rax, [rip + random_outfit_first_option]
	cmp r13, rax
	je .L1cc610
	lea rcx, [rip + random_outfit_second_option]
	cmp r13, rcx
	jne .L1cc62a
.L1cc610:
	cmp r13, rax
	lea rcx, [rip + random_outfit_second_option]
	cmovne rcx, rax
	mov dword ptr [rcx], 0
	inc dword ptr [rip + game_native_call_count]
.L1cc62a:
	mov esi, dword ptr [rip + menu_page_number]
	mov rdx, qword ptr [rbx + 8]
	cmp dword ptr [r13], 0
	lea rax, [rip + data_255a86]
	lea rcx, [rip + menu_options_data_25d963]
	lea rdi, [rip + aSetPDSS]
	cmove rcx, rax
	xor eax, eax
	call write_log_line
	jmp .L1cc71f
.L1cc65e:
	movsxd r15, dword ptr [r13]
	test r14d, r14d
	js .L1cc6a3
	je .L1cc6ad
	cmp r15d, dword ptr [rbx + 28]
	jl .L1cc6ad
	lea rdi, [rip + aAlreadyAtTheHi]
	jmp .L1cc8d4
.L1cc67b:
	mov eax, dword ptr [r13]
	add eax, r14d
	js .L1cc718
	mov ecx, dword ptr [r13]
	xor eax, eax
	add ecx, r14d
	cmp ecx, dword ptr [rbx + 28]
	jg .L1cc71b
	add r14d, dword ptr [r13]
	mov eax, r14d
	jmp .L1cc71b
.L1cc6a3:
	cmp r15d, dword ptr [rbx + 24]
	jle .L1cc8cd
.L1cc6ad:
	lea rax, [rip + camera_step_setting]
	cmp r13, rax
	je .L1cc8b6
	mov eax, dword ptr [rbx + 32]
	mov rdi, rbx
	mov dword ptr [rbp - 44], eax
	mov eax, dword ptr [rbx + 24]
	mov dword ptr [rbp - 52], eax
	mov eax, dword ptr [rbx + 28]
	mov dword ptr [rbp - 48], eax
	call is_slider_with_marker
	test eax, eax
	je .L1cc8ef
	mov eax, dword ptr [rbx + 40]
	cmp r15d, eax
	setne dl
	test r14d, r14d
	setle cl
	or cl, dl
	test r12d, r12d
	je .L1cc6fd
	test cl, cl
	je .L1cc927
.L1cc6fd:
	cmp r15d, eax
	setle dl
	test dl, cl
	je .L1cc8fa
	mov edx, dword ptr [rbp - 52]
	mov ecx, dword ptr [rbp - 44]
	mov esi, eax
	jmp .L1cc902
.L1cc718:
	mov eax, dword ptr [rbx + 28]
.L1cc71b:
	mov dword ptr [r13], eax
.L1cc71f:
	lea rax, [rip + cloud_amount_setting]
	cmp r13, rax
	je .L1cc7f6
	lea rax, [rip + cloud_height_setting]
	cmp r13, rax
	jne .L1cc748
	cmp dword ptr [rip + weather_override_mode], 0
	je .L1cc7f6
.L1cc748:
	lea rdx, [rip + int_2cb814]
	lea rsi, [rip + int_2cabc8]
	xor eax, eax
	lea rcx, [rip + theme_color_slots]
	xor rdx, r13
	xor rsi, r13
.L1cc765:
	cmp rax, 80
	je .L1cc872
	mov r8d, dword ptr [rax + rcx]
	lea rdi, [rcx + rax]
	add r8d, -2
	cmp rdi, r13
	sete r9b
	cmp r8d, 13
	setb r10b
	and r10b, r9b
	cmp r10b, 1
	je .L1cc876
	lea r8, [rax + rcx + 4]
	lea r9, [rax + rcx + 8]
	cmp r8, r13
	sete r8b
	cmp r9, r13
	sete r9b
	or r9b, r8b
	lea r8, [rax + rcx + 12]
	cmp r8, r13
	sete r8b
	or r8b, r9b
	cmp r8b, 1
	jne .L1cc7d0
	mov r8d, dword ptr [rdi]
	cmp r8d, 1
	jne .L1cc802
.L1cc7d0:
	mov r8, rax
	xor r8, 16
	or r8, rdx
	je .L1cc7e8
	mov r8, rax
	xor r8, 64
	or r8, rsi
	jne .L1cc7ed
.L1cc7e8:
	cmp dword ptr [rdi], 0
	je .L1cc802
.L1cc7ed:
	add rax, 16
	jmp .L1cc765
.L1cc7f6:
	mov dword ptr [rip + weather_override_mode], 2
	jmp .L1cc809
.L1cc802:
	mov dword ptr [rax + rcx], 1
.L1cc809:
	xor eax, eax
.L1cc80b:
	cmp dword ptr [rip + is_colour_picker_open], 0
	je .L1cc83a
	cmp dword ptr [rip + menu_options_int_2cac10], 0
	je .L1cc83a
	lea rax, [rip + is_colour_picker_open]
	lea rcx, [rip + menu_options_int_2cac10]
	cmp r13, rax
	cmovne rcx, rax
	mov dword ptr [rcx], 0
	jmp .L1cc850
.L1cc83a:
	test al, al
	je .L1cc850
	mov edi, dword ptr [rip + menu_page_number]
	mov rsi, rbx
	call get_color_list_kind
	test eax, eax
	je .L1cc856
.L1cc850:
	inc dword ptr [rip + option_change_revision]
.L1cc856:
	inc dword ptr [rip + game_script_call_count]
	push 5
	pop rdi
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp play_ui_sound
.L1cc872:
	mov al, 1
	jmp .L1cc80b
.L1cc876:
	mov edx, r8d
	cmp rax, 64
	lea rsi, [rip + data_2bf210]
	lea rdi, [rip + data_2bf240]
	lea rax, [rax + rcx + 4]
	cmove rdi, rsi
	lea rdx, [rdx + 2*rdx]
	xor ecx, ecx
	add rdx, rdi
.L1cc89d:
	cmp rcx, 3
	je .L1cc809
	movzx esi, byte ptr [rdx + rcx]
	inc rcx
	mov dword ptr [rax], esi
	add rax, 4
	jmp .L1cc89d
.L1cc8b6:
	lea rdi, [rip + menu_options_data_2c4080]
	push 20
	pop rsi
	mov edx, r15d
	mov ecx, r14d
	call find_stepped_list_value
	jmp .L1cc922
.L1cc8cd:
	lea rdi, [rip + aAlreadyAtTheLo]
.L1cc8d4:
	call translate_text
	mov rdi, rax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp show_refusal_message
.L1cc8ef:
	mov edx, dword ptr [rbp - 52]
	mov esi, dword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 44]
	jmp .L1cc902
.L1cc8fa:
	mov ecx, dword ptr [rbx + 44]
	mov esi, dword ptr [rbp - 48]
	mov edx, eax
.L1cc902:
	movsxd rax, r14d
	movsxd rcx, ecx
	imul rcx, rax
	movsxd rax, edx
	movsxd rdx, esi
	add rcx, r15
	cmp rcx, rdx
	cmovl rdx, rcx
	cmp rcx, rax
	cmovge eax, edx
.L1cc922:
	cmp eax, r15d
	jne .L1cc936
.L1cc927:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1cc936:
	mov dword ptr [r13], eax
	jmp .L1cc71f
	.size change_option_value, . - change_option_value
.endif

// Checks whether a list entry's stored id equals the active one.
.ifndef FROM_C_is_entry_currently_chosen
	.section .text.is_entry_currently_chosen,"ax",@progbits
	.globl is_entry_currently_chosen
	.type is_entry_currently_chosen,@function
is_entry_currently_chosen:
	cmp dword ptr [rip + chosen_entry_hash], 0
	je .L1cdb12
	movsxd rax, edi
	mov ecx, dword ptr [rip + chosen_entry_hash]
	mov rdx, qword ptr [rip + local_player_slot_table]
	imul rsi, rax, 12
	xor eax, eax
	cmp ecx, dword ptr [rdx + rsi + 8]
	sete al
	ret
.L1cdb12:
	xor eax, eax
	ret
	.size is_entry_currently_chosen, . - is_entry_currently_chosen
.endif

// Unsure: sets a pending request value, or toggles a flag for code -4.
.ifndef FROM_C_queue_menu_command
	.section .text.queue_menu_command,"ax",@progbits
	.globl queue_menu_command
	.type queue_menu_command,@function
queue_menu_command:
	cmp edi, -4
	jne .L1cdb60
	xor eax, eax
	cmp dword ptr [rip + is_emote_group_mode_on], 0
	sete al
	mov dword ptr [rip + is_emote_group_mode_on], eax
	inc dword ptr [rip + game_native_call_count]
	ret
.L1cdb60:
	test edi, edi
	sets al
	cmp edi, -5
	setne cl
	test al, cl
	jne .L1cdb7f
	mov dword ptr [rip + is_emote_file_loaded], 1
	inc dword ptr [rip + game_native_call_count]
.L1cdb7f:
	mov eax, edi
	not eax
	shr eax, 31
	add eax, edi
	mov dword ptr [rip + queued_menu_command], eax
	ret
	.size queue_menu_command, . - queue_menu_command
.endif

// Scans a byte list in a direction for the next value past the current one.
.ifndef FROM_C_find_stepped_list_value
	.section .text.find_stepped_list_value,"ax",@progbits
	.globl find_stepped_list_value
	.type find_stepped_list_value,@function
find_stepped_list_value:
	xor r8d, r8d
	lea eax, [rsi - 1]
	test ecx, ecx
	cmovle r8d, eax
.L1cdd86:
	cmp r8d, esi
	jae .L1cdda5
	mov eax, r8d
	movzx eax, byte ptr [rdi + rax]
	test ecx, ecx
	jle .L1cdd9c
	cmp edx, eax
	jl .L1cdda7
	jmp .L1cdda0
.L1cdd9c:
	cmp edx, eax
	jg .L1cdda7
.L1cdda0:
	add r8d, ecx
	jmp .L1cdd86
.L1cdda5:
	mov eax, edx
.L1cdda7:
	ret
	.size find_stepped_list_value, . - find_stepped_list_value
.endif

// Says whether a number option has a default value strictly inside its range.
.ifndef FROM_C_is_slider_with_marker
	.section .text.is_slider_with_marker,"ax",@progbits
	.globl is_slider_with_marker
	.type is_slider_with_marker,@function
is_slider_with_marker:
	xor eax, eax
	cmp byte ptr [rdi], 3
	jne .L1cde03
	cmp dword ptr [rdi + 44], 0
	jle .L1cde03
	mov ecx, dword ptr [rdi + 40]
	cmp dword ptr [rdi + 24], ecx
	jge .L1cde03
	xor eax, eax
	cmp ecx, dword ptr [rdi + 28]
	setl al
.L1cde03:
	ret
	.size is_slider_with_marker, . - is_slider_with_marker
.endif

// Returns the first and last value of an option's list of choices.
.ifndef FROM_C_get_choice_range
	.section .text.get_choice_range,"ax",@progbits
	.globl get_choice_range
	.type get_choice_range,@function
get_choice_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xor r15d, r15d
	add edi, -54
	cmp edi, 5
	ja .L1fe374
	lea rax, [rip + jpt_1FE291]
	mov rbx, rcx
	mov r14, rdx
	movsxd rcx, dword ptr [rax + 4*rdi]
	add rcx, rax
	jmp rcx
	cmp byte ptr [rsi], 1
	jne .L1fe374
	mov eax, dword ptr [rsi + 4]
	jmp .L1fe2f1
	cmp byte ptr [rsi], 0
	jne .L1fe374
	movzx eax, byte ptr [rsi + 4]
	lea rcx, [rip + data_2c1720]
	mov eax, dword ptr [rcx + 4*rax]
	mov dword ptr [rbx], eax
	mov dword ptr [r14], eax
	jmp .L1fe370
	cmp byte ptr [rsi], 5
	jne .L1fe374
	call get_theme_traits
	lea rcx, [rip + data_27f5d0]
	sub rax, rcx
	push 3
	pop rcx
	cqo
	idiv rcx
	jmp .L1fe2f1
	cmp byte ptr [rsi], 0
	jne .L1fe374
	movzx eax, byte ptr [rsi + 4]
.L1fe2f1:
	cmp eax, 36
	ja .L1fe374
	movabs rcx, 4299163713
	bt rcx, rax
	jb .L1fe374
	mov ecx, eax
	lea rdx, [rip + data_27f5d0]
	lea rcx, [rcx + 2*rcx]
	movzx r15d, byte ptr [rdx + rcx]
	push 1
	pop rcx
	mov edi, r15d
	shlx r12, rcx, rax
	call get_shifted_accent_color
	movabs rcx, 124548478776
	mov dword ptr [r14], eax
	test r12, rcx
	jne .L1fe36e
	inc r15d
	mov edi, r15d
	call get_shifted_accent_color
	jmp .L1fe36e
	cmp byte ptr [rsi], 0
	jne .L1fe374
	movzx eax, byte ptr [rsi + 4]
	lea rcx, [rip + data_2665a0]
	imul rax, rax, 40
	mov eax, dword ptr [rax + rcx + 8]
	mov dword ptr [r14], eax
	movzx eax, byte ptr [rsi + 4]
	imul rax, rax, 40
	mov eax, dword ptr [rax + rcx + 12]
.L1fe36e:
	mov dword ptr [rbx], eax
.L1fe370:
	push 1
	pop r15
.L1fe374:
	mov eax, r15d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_choice_range, . - get_choice_range
.endif
